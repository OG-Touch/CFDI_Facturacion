-- =============================================================================
-- AUDITORIA CxC - 00 DIAGNOSTICO (SOLO LECTURA)
--
-- No modifica ninguna tabla: no hay UPDATE, INSERT ni DELETE. Solo crea tablas
-- TEMPORARY (tmp_d..), que existen mientras dura la sesion y desaparecen al
-- cerrarla. Requiere el permiso CREATE TEMPORARY TABLES.
--
-- USO
--   Ejecutar TODO el script de una vez (HeidiSQL "Ejecutar" o phpMyAdmin pestana
--   SQL) para que las tablas temporales vivan en la misma sesion.
--   Cada revision tiene un conteo y su detalle. Al final: RESUMEN de conteos y
--   CARTERA (total y por cliente) para comparar antes / despues.
--
-- REGLAS (iguales al sistema, ModCxCUtilidades.prg / BrwFacturasSIA.prg)
--   Movimiento activo     : estatus <> 'CANCELADO'  (un estatus NULL tampoco cuenta,
--                           igual que ActualizarMaestroCxC; ver revision 13)
--   Factura que lleva cargo: facturas_historico estatus 'T', tipo_cfdi 'NORMAL',
--                           tipo_comprobante distinto de E y P,
--                           metodo_pago que empieza con 'PPD', uuid no vacio
--   Abono -> cargo        : mov_clientes_detalle.id_fila_relacionada
--   Saldo del cargo       : importe_cargo - suma de abonos activos ligados
--   Pago -> REP           : det_complemento_pagos.id_pago_cxc (folio_factura y
--                           fecha_factura del REP) y mov_clientes_pagos.uuid_pago
--
-- Collations mezcladas: todo JOIN de texto entre tablas usa CONVERT(.. USING utf8mb4).
-- MariaDB 10.10. Sin acentos a proposito.
-- =============================================================================

-- Empresa a revisar: la de MOEL. Si sale NULL, poner el id_empresa a mano:
--   SET @emp := CONVERT('XXXXX' USING utf8mb4);
-- RFC de la empresa. En la COPIA de pruebas (cat_empresas con el RFC cambiado)
-- usar: SET @rfc := 'XIA190128J61';
SET @rfc := 'MOEL950228RS9';
SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SELECT @emp AS empresa_revisada, CURDATE() AS fecha_diagnostico;
SELECT COUNT(*) AS empresas_con_ese_rfc,
       IF( COUNT(*) = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc. NO CONTINUAR ***' ) AS revision_empresa
FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc;


-- -----------------------------------------------------------------------------
-- PASO 0. Columnas que usa este diagnostico. Si alguna sale FALTA, la revision
-- que la usa marcara error: es normal en una base que todavia no tiene los
-- pasos de ModEstructuraBD (se aplican al entrar con el exe nuevo).
-- -----------------------------------------------------------------------------
SELECT e.tabla, e.columna,
       IF( c.COLUMN_NAME IS NULL, 'FALTA', 'ok' ) AS existe
FROM (
          SELECT 'mov_clientes_detalle' tabla, 'tipo_movimiento' columna
UNION ALL SELECT 'mov_clientes_detalle', 'estatus'
UNION ALL SELECT 'mov_clientes_detalle', 'origen'
UNION ALL SELECT 'mov_clientes_detalle', 'saldo_documento'
UNION ALL SELECT 'mov_clientes_detalle', 'clave_movimiento'
UNION ALL SELECT 'mov_clientes_detalle', 'id_fila_relacionada'
UNION ALL SELECT 'mov_clientes_detalle', 'uuid_relacionado'
UNION ALL SELECT 'mov_clientes_detalle', 'id_pago'
UNION ALL SELECT 'mov_clientes_detalle', 'fecha_vencimiento'
UNION ALL SELECT 'mov_clientes_maestro', 'saldo_vencido'
UNION ALL SELECT 'mov_clientes_maestro', 'ultimo_abono'
UNION ALL SELECT 'mov_clientes_pagos',   'uuid_pago'
UNION ALL SELECT 'mov_clientes_pagos',   'fecha_timbrado'
UNION ALL SELECT 'mov_clientes_pagos',   'importe_pago'
UNION ALL SELECT 'det_complemento_pagos','id_pago_cxc'
UNION ALL SELECT 'facturas_historico',   'tipo_cfdi'
UNION ALL SELECT 'facturas_historico',   'metodo_pago'
UNION ALL SELECT 'facturas_historico',   'dias_credito'
UNION ALL SELECT 'facturas_historico',   'por_cancelar'
UNION ALL SELECT 'facturas_historico',   'cancel_motivo'
UNION ALL SELECT 'facturas_historico',   'fecha_timbrado'
) e
LEFT JOIN information_schema.COLUMNS c
       ON c.TABLE_SCHEMA = DATABASE() AND c.TABLE_NAME = e.tabla AND c.COLUMN_NAME = e.columna
ORDER BY existe, e.tabla, e.columna;


-- -----------------------------------------------------------------------------
-- PANORAMA: movimientos por tipo, origen y estatus.
-- -----------------------------------------------------------------------------
SELECT tipo_movimiento, origen, COALESCE( estatus, '(NULL)' ) AS estatus,
       COUNT(*) AS movimientos,
       SUM( importe_cargo ) AS importe_cargo, SUM( importe_abono ) AS importe_abono,
       SUM( saldo_documento ) AS saldo_documento
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
GROUP BY tipo_movimiento, origen, estatus
ORDER BY tipo_movimiento, origen, estatus;

SELECT COALESCE( estatus, '(NULL)' ) AS estatus_pago, COUNT(*) AS pagos, SUM( importe_pago ) AS importe
FROM mov_clientes_pagos
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
GROUP BY estatus;


-- -----------------------------------------------------------------------------
-- 1. Facturas PPD timbradas (T, vigentes) SIN cargo en mov_clientes_detalle.
--    (Un cargo CANCELADO cuenta como "tiene cargo": eso lo revisa la 2.)
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d01;
CREATE TEMPORARY TABLE tmp_d01 AS
SELECT f.folio_factura, f.fecha_factura, f.uuid, f.id_cliente, f.rfc_cliente, f.nom_cliente,
       f.total, f.metodo_pago, f.tipo_comprobante, f.dias_credito, f.por_cancelar
FROM facturas_historico f
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.estatus = 'T'
  AND UPPER( TRIM( f.tipo_cfdi ) ) = 'NORMAL'
  AND UPPER( TRIM( COALESCE( f.tipo_comprobante, '' ) ) ) NOT IN ( 'E', 'P' )   -- NC y REP no llevan cargo
  AND UPPER( LEFT( TRIM( f.metodo_pago ), 3 ) ) = 'PPD'
  AND COALESCE( f.uuid, '' ) <> ''
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_detalle d
                   WHERE d.tipo_movimiento = 'CARGO'
                     AND CONVERT( d.id_empresa USING utf8mb4 ) = CONVERT( f.id_empresa USING utf8mb4 )
                     AND CONVERT( d.uuid USING utf8mb4 )       = CONVERT( f.uuid USING utf8mb4 ) );

SELECT '1. Facturas PPD vigentes sin cargo' AS revision, COUNT(*) AS casos, SUM( total ) AS importe FROM tmp_d01;
SELECT * FROM tmp_d01 ORDER BY fecha_factura, folio_factura;


-- -----------------------------------------------------------------------------
-- 2. Cargos ACTIVOS de facturas CANCELADAS (X) en facturas_historico.
--    abonos_activos > 0: no se puede cancelar el cargo sin revisar (ver la 3).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d02;
CREATE TEMPORARY TABLE tmp_d02 AS
SELECT d.id_fila AS id_cargo, d.id_cliente, d.folio_factura, d.uuid, d.fecha_factura,
       d.importe_cargo, d.saldo_documento, d.estatus,
       ( SELECT COUNT(*) FROM mov_clientes_detalle a
         WHERE a.tipo_movimiento = 'ABONO' AND a.estatus <> 'CANCELADO'
           AND a.id_fila_relacionada = d.id_fila ) AS abonos_activos,
       f.estatus AS estatus_factura, f.cancel_motivo
FROM mov_clientes_detalle d
JOIN facturas_historico f
  ON CONVERT( f.id_empresa USING utf8mb4 ) = CONVERT( d.id_empresa USING utf8mb4 )
 AND CONVERT( f.uuid USING utf8mb4 )       = CONVERT( d.uuid USING utf8mb4 )
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.tipo_movimiento = 'CARGO'
  AND d.estatus <> 'CANCELADO'
  AND COALESCE( d.uuid, '' ) <> ''
  AND f.estatus = 'X';

SELECT '2. Cargos activos de facturas canceladas' AS revision, COUNT(*) AS casos,
       SUM( saldo_documento ) AS saldo, SUM( abonos_activos > 0 ) AS con_abonos FROM tmp_d02;
SELECT * FROM tmp_d02 ORDER BY fecha_factura, folio_factura;


-- -----------------------------------------------------------------------------
-- 3. Abonos ACTIVOS ligados a un cargo cancelado o a una factura cancelada.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d03;
CREATE TEMPORARY TABLE tmp_d03 AS
SELECT DISTINCT a.id_fila AS id_abono, a.id_pago, a.origen, a.id_cliente, a.folio_factura, a.uuid,
       a.importe_abono, a.fecha_movimiento, a.estatus,
       c.id_fila AS id_cargo, c.estatus AS estatus_cargo, f.estatus AS estatus_factura, f.cancel_motivo,
       IF( c.estatus = 'CANCELADO', 'CARGO CANCELADO', 'FACTURA CANCELADA' ) AS motivo
FROM mov_clientes_detalle a
LEFT JOIN mov_clientes_detalle c
       ON c.id_fila = a.id_fila_relacionada AND c.tipo_movimiento = 'CARGO'
LEFT JOIN facturas_historico f
       ON COALESCE( NULLIF( a.uuid_relacionado, '' ), a.uuid, '' ) <> ''
      AND CONVERT( f.id_empresa USING utf8mb4 ) = CONVERT( a.id_empresa USING utf8mb4 )
      AND CONVERT( f.uuid USING utf8mb4 ) = CONVERT( COALESCE( NULLIF( a.uuid_relacionado, '' ), a.uuid ) USING utf8mb4 )
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND a.estatus <> 'CANCELADO'
  AND ( c.estatus = 'CANCELADO' OR f.estatus = 'X' );

SELECT '3. Abonos activos en cargo/factura cancelada' AS revision, COUNT(*) AS casos,
       SUM( importe_abono ) AS importe FROM tmp_d03;
SELECT * FROM tmp_d03 ORDER BY id_cliente, folio_factura, id_abono;


-- -----------------------------------------------------------------------------
-- 4. Abonos ACTIVOS sin id_fila_relacionada, ligados a algo que no es su cargo,
--    o con uuid_relacionado distinto al uuid del cargo.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d04;
CREATE TEMPORARY TABLE tmp_d04 AS
SELECT a.id_fila AS id_abono, a.id_pago, a.origen, a.id_cliente, a.folio_factura, a.uuid,
       a.uuid_relacionado, a.id_fila_relacionada, a.importe_abono,
       c.id_fila AS id_cargo_ligado, c.uuid AS uuid_del_cargo,
       CASE WHEN COALESCE( a.id_fila_relacionada, 0 ) = 0 THEN 'SIN id_fila_relacionada'
            WHEN c.id_fila IS NULL                        THEN 'id_fila_relacionada NO EXISTE'
            WHEN c.tipo_movimiento <> 'CARGO'             THEN 'LIGADO A UN MOVIMIENTO QUE NO ES CARGO'
            WHEN c.id_cliente <> a.id_cliente             THEN 'CARGO DE OTRO CLIENTE'
            ELSE 'uuid_relacionado DISTINTO AL DEL CARGO' END AS problema
FROM mov_clientes_detalle a
LEFT JOIN mov_clientes_detalle c ON c.id_fila = a.id_fila_relacionada
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND a.estatus <> 'CANCELADO'
  AND (    COALESCE( a.id_fila_relacionada, 0 ) = 0
        OR c.id_fila IS NULL
        OR c.tipo_movimiento <> 'CARGO'
        OR c.id_cliente <> a.id_cliente
        OR COALESCE( a.uuid_relacionado, '' ) <> COALESCE( c.uuid, '' ) );

SELECT '4. Abonos sin liga o con uuid_relacionado distinto' AS revision, problema, COUNT(*) AS casos,
       SUM( importe_abono ) AS importe FROM tmp_d04 GROUP BY problema;
SELECT * FROM tmp_d04 ORDER BY problema, id_cliente, id_abono;


-- -----------------------------------------------------------------------------
-- 5. Cargos ACTIVOS cuyo saldo_documento <> importe_cargo - abonos activos ligados.
--    abonos_sin_liga > 0: el saldo no se puede corregir antes de la 4.
-- 5b. Cargos con estatus que no corresponde a su saldo (LIQUIDADA con saldo, o
--    abierto con saldo 0), saldo negativo o mayor que el importe.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d05;
CREATE TEMPORARY TABLE tmp_d05 AS
SELECT c.id_fila AS id_cargo, c.id_cliente, c.folio_factura, c.uuid, c.origen, c.estatus,
       c.importe_cargo, c.total, c.saldo_documento,
       COALESCE( s.abonado, 0 ) AS abonado_ligado,
       c.importe_cargo - COALESCE( s.abonado, 0 ) AS saldo_esperado,
       c.saldo_documento - ( c.importe_cargo - COALESCE( s.abonado, 0 ) ) AS diferencia,
       ( SELECT COUNT(*) FROM mov_clientes_detalle x
         WHERE x.tipo_movimiento = 'ABONO' AND x.estatus <> 'CANCELADO'
           AND COALESCE( x.id_fila_relacionada, 0 ) = 0
           AND x.id_empresa = c.id_empresa AND x.id_cliente = c.id_cliente
           AND (    ( COALESCE( c.uuid, '' ) <> '' AND x.uuid = c.uuid )
                 OR ( COALESCE( c.uuid, '' ) =  '' AND COALESCE( x.uuid, '' ) = '' AND x.folio_factura = c.folio_factura ) )
       ) AS abonos_sin_liga
FROM mov_clientes_detalle c
LEFT JOIN ( SELECT id_fila_relacionada, SUM( importe_abono ) AS abonado
            FROM mov_clientes_detalle
            WHERE tipo_movimiento = 'ABONO' AND estatus <> 'CANCELADO'
              AND COALESCE( id_fila_relacionada, 0 ) > 0
            GROUP BY id_fila_relacionada ) s
       ON s.id_fila_relacionada = c.id_fila
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND c.estatus <> 'CANCELADO'
  AND ABS( c.saldo_documento - ( c.importe_cargo - COALESCE( s.abonado, 0 ) ) ) > 0.005;

SELECT '5. Cargos con saldo_documento que no cuadra' AS revision, COUNT(*) AS casos,
       SUM( diferencia ) AS diferencia_total, SUM( abonos_sin_liga > 0 ) AS dependen_de_la_4 FROM tmp_d05;
SELECT * FROM tmp_d05 ORDER BY ABS( diferencia ) DESC;

DROP TEMPORARY TABLE IF EXISTS tmp_d05b;
CREATE TEMPORARY TABLE tmp_d05b AS
SELECT id_fila AS id_cargo, id_cliente, folio_factura, uuid, estatus, importe_cargo, saldo_documento,
       CASE WHEN saldo_documento < 0                                  THEN 'SALDO NEGATIVO'
            WHEN saldo_documento > importe_cargo + 0.005              THEN 'SALDO MAYOR QUE EL IMPORTE'
            WHEN saldo_documento <= 0.005 AND estatus NOT IN ( 'LIQUIDADA', 'LIQUIDADO' ) THEN 'SALDO 0 PERO ABIERTO'
            ELSE 'LIQUIDADA CON SALDO' END AS problema
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND tipo_movimiento = 'CARGO'
  AND estatus <> 'CANCELADO'
  AND (    saldo_documento < 0
        OR saldo_documento > importe_cargo + 0.005
        OR ( saldo_documento <= 0.005 AND estatus NOT IN ( 'LIQUIDADA', 'LIQUIDADO' ) )
        OR ( saldo_documento >  0.005 AND estatus IN ( 'LIQUIDADA', 'LIQUIDADO' ) ) );

SELECT '5b. Cargos con estatus que no corresponde al saldo' AS revision, problema, COUNT(*) AS casos
FROM tmp_d05b GROUP BY problema;
SELECT * FROM tmp_d05b ORDER BY problema, id_cliente;


-- -----------------------------------------------------------------------------
-- 6. mov_clientes_maestro que no cuadra con la suma del detalle por cliente
--    (misma regla que ActualizarMaestroCxC).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d06_det;
CREATE TEMPORARY TABLE tmp_d06_det AS
SELECT id_empresa, id_cliente,
       SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN importe_cargo   ELSE 0 END ) AS cargos,
       SUM( CASE WHEN tipo_movimiento = 'ABONO' AND estatus <> 'CANCELADO' THEN importe_abono   ELSE 0 END ) AS abonos,
       SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN saldo_documento ELSE 0 END ) AS saldo
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
GROUP BY id_empresa, id_cliente;

DROP TEMPORARY TABLE IF EXISTS tmp_d06;
CREATE TEMPORARY TABLE tmp_d06 AS
SELECT t.id_cliente, m.rfc_cliente, m.nombre_cliente,
       m.cargos AS maestro_cargos, t.cargos AS detalle_cargos,
       m.abonos AS maestro_abonos, t.abonos AS detalle_abonos,
       m.saldo  AS maestro_saldo,  t.saldo  AS detalle_saldo,
       IF( m.id_fila IS NULL, 'FALTA EN MAESTRO', 'NO CUADRA' ) AS problema
FROM tmp_d06_det t
LEFT JOIN mov_clientes_maestro m
       ON CONVERT( m.id_empresa USING utf8mb4 ) = CONVERT( t.id_empresa USING utf8mb4 )
      AND CONVERT( m.id_cliente USING utf8mb4 ) = CONVERT( t.id_cliente USING utf8mb4 )
WHERE m.id_fila IS NULL
   OR ABS( COALESCE( m.cargos, 0 ) - COALESCE( t.cargos, 0 ) ) > 0.005
   OR ABS( COALESCE( m.abonos, 0 ) - COALESCE( t.abonos, 0 ) ) > 0.005
   OR ABS( COALESCE( m.saldo,  0 ) - COALESCE( t.saldo,  0 ) ) > 0.005
UNION ALL
SELECT m.id_cliente, m.rfc_cliente, m.nombre_cliente, m.cargos, NULL, m.abonos, NULL, m.saldo, NULL,
       'EN MAESTRO SIN MOVIMIENTOS'
FROM mov_clientes_maestro m
WHERE CONVERT( m.id_empresa USING utf8mb4 ) = @emp
  AND ( COALESCE( m.cargos, 0 ) <> 0 OR COALESCE( m.abonos, 0 ) <> 0 OR COALESCE( m.saldo, 0 ) <> 0 )
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_detalle x
                   WHERE CONVERT( x.id_empresa USING utf8mb4 ) = CONVERT( m.id_empresa USING utf8mb4 )
                     AND CONVERT( x.id_cliente USING utf8mb4 ) = CONVERT( m.id_cliente USING utf8mb4 ) );

SELECT '6. Maestro que no cuadra con el detalle' AS revision, problema, COUNT(*) AS casos FROM tmp_d06 GROUP BY problema;
SELECT * FROM tmp_d06 ORDER BY problema, id_cliente;


-- -----------------------------------------------------------------------------
-- 7. Pagos en 'COMPLEMENTO GENERADO' cuyo REP ya esta timbrado (T).
--    reps_timbrados > 1: el pago esta en mas de un REP vigente (revisar a mano).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d07;
CREATE TEMPORARY TABLE tmp_d07 AS
SELECT p.id_pago, p.id_cliente, p.fecha_pago, p.importe_pago, p.estatus, p.uuid_pago,
       COUNT( DISTINCT f.uuid ) AS reps_timbrados,
       GROUP_CONCAT( DISTINCT f.folio_factura ) AS folio_rep,
       MIN( f.uuid ) AS uuid_rep, MIN( f.fecha_timbrado ) AS fecha_timbrado_rep
FROM mov_clientes_pagos p
JOIN det_complemento_pagos dc
  ON dc.id_pago_cxc = p.id_pago
 AND CONVERT( dc.id_empresa USING utf8mb4 ) = CONVERT( p.id_empresa USING utf8mb4 )
JOIN facturas_historico f
  ON CONVERT( f.id_empresa USING utf8mb4 )    = CONVERT( dc.id_empresa USING utf8mb4 )
 AND CONVERT( f.folio_factura USING utf8mb4 ) = CONVERT( dc.folio_factura USING utf8mb4 )
 AND f.fecha_factura = dc.fecha_factura
 AND f.tipo_comprobante = 'P'
 AND f.estatus = 'T'
WHERE CONVERT( p.id_empresa USING utf8mb4 ) = @emp
  AND p.estatus = 'COMPLEMENTO GENERADO'
GROUP BY p.id_pago, p.id_cliente, p.fecha_pago, p.importe_pago, p.estatus, p.uuid_pago;

SELECT '7. Pagos COMPLEMENTO GENERADO con REP timbrado' AS revision, COUNT(*) AS casos,
       SUM( importe_pago ) AS importe, SUM( reps_timbrados > 1 ) AS en_varios_rep FROM tmp_d07;
SELECT * FROM tmp_d07 ORDER BY fecha_pago, id_pago;


-- -----------------------------------------------------------------------------
-- 8. Pagos TIMBRADO cuyo REP esta CANCELADO (X) y que todavia tienen abonos
--    aplicados. cancel_motivo '01' = sustitucion: los abonos pasan al REP nuevo,
--    NO se revierten. NULL = cancelado con una version que no guardaba el motivo.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d08;
CREATE TEMPORARY TABLE tmp_d08 AS
SELECT p.id_pago, p.id_cliente, p.fecha_pago, p.importe_pago, p.estatus, p.uuid_pago,
       f.folio_factura AS folio_rep, f.cancel_motivo, f.cancel_folio_sustitucion,
       ( SELECT COUNT(*) FROM mov_clientes_detalle a
         WHERE a.tipo_movimiento = 'ABONO' AND a.estatus <> 'CANCELADO'
           AND a.id_pago = p.id_pago AND a.id_empresa = p.id_empresa ) AS abonos_activos,
       ( SELECT COALESCE( SUM( a.importe_abono ), 0 ) FROM mov_clientes_detalle a
         WHERE a.tipo_movimiento = 'ABONO' AND a.estatus <> 'CANCELADO'
           AND a.id_pago = p.id_pago AND a.id_empresa = p.id_empresa ) AS importe_aplicado
FROM mov_clientes_pagos p
JOIN facturas_historico f
  ON CONVERT( f.id_empresa USING utf8mb4 ) = CONVERT( p.id_empresa USING utf8mb4 )
 AND CONVERT( f.uuid USING utf8mb4 )       = CONVERT( p.uuid_pago USING utf8mb4 )
WHERE CONVERT( p.id_empresa USING utf8mb4 ) = @emp
  AND p.estatus = 'TIMBRADO'
  AND COALESCE( p.uuid_pago, '' ) <> ''
  AND f.estatus = 'X'
HAVING abonos_activos > 0;

SELECT '8. Pagos TIMBRADO con REP cancelado y abonos aplicados' AS revision,
       COALESCE( cancel_motivo, '(sin motivo)' ) AS motivo, COUNT(*) AS casos, SUM( importe_aplicado ) AS importe
FROM tmp_d08 GROUP BY cancel_motivo;
SELECT * FROM tmp_d08 ORDER BY fecha_pago, id_pago;


-- -----------------------------------------------------------------------------
-- 9. REP timbrados (P, T) sin pago en mov_clientes_pagos (hechos fuera de CxC).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d09;
CREATE TEMPORARY TABLE tmp_d09 AS
SELECT f.folio_factura AS folio_rep, f.fecha_factura, f.uuid, f.id_cliente, f.rfc_cliente,
       f.nom_cliente, f.fecha_timbrado
FROM facturas_historico f
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.tipo_comprobante = 'P'
  AND f.estatus = 'T'
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_pagos p
                   WHERE CONVERT( p.id_empresa USING utf8mb4 ) = CONVERT( f.id_empresa USING utf8mb4 )
                     AND CONVERT( p.uuid_pago USING utf8mb4 )  = CONVERT( f.uuid USING utf8mb4 ) )
  AND NOT EXISTS ( SELECT 1 FROM det_complemento_pagos dc
                   WHERE CONVERT( dc.id_empresa USING utf8mb4 )    = CONVERT( f.id_empresa USING utf8mb4 )
                     AND CONVERT( dc.folio_factura USING utf8mb4 ) = CONVERT( f.folio_factura USING utf8mb4 )
                     AND dc.fecha_factura = f.fecha_factura
                     AND COALESCE( dc.id_pago_cxc, 0 ) > 0 );

SELECT '9. REP timbrados sin pago en CxC' AS revision, COUNT(*) AS casos FROM tmp_d09;
SELECT * FROM tmp_d09 ORDER BY fecha_factura, folio_rep;


-- -----------------------------------------------------------------------------
-- 10. clave_movimiento duplicadas (y movimientos sin clave).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d10;
CREATE TEMPORARY TABLE tmp_d10 AS
SELECT clave_movimiento, COUNT(*) AS veces,
       GROUP_CONCAT( id_fila ORDER BY id_fila ) AS id_filas,
       GROUP_CONCAT( DISTINCT COALESCE( estatus, '(NULL)' ) ) AS estatus
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND COALESCE( clave_movimiento, '' ) <> ''
GROUP BY clave_movimiento
HAVING COUNT(*) > 1;

SELECT '10. clave_movimiento duplicada' AS revision, COUNT(*) AS claves, SUM( veces ) AS movimientos FROM tmp_d10;
SELECT * FROM tmp_d10 ORDER BY veces DESC, clave_movimiento;
SELECT '10b. Movimientos sin clave_movimiento' AS revision, tipo_movimiento, origen, COUNT(*) AS casos
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND COALESCE( clave_movimiento, '' ) = ''
GROUP BY tipo_movimiento, origen;
-- Indice unico (si existe, no puede haber duplicados):
SELECT INDEX_NAME, NON_UNIQUE, GROUP_CONCAT( COLUMN_NAME ORDER BY SEQ_IN_INDEX ) AS columnas
FROM information_schema.STATISTICS
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'mov_clientes_detalle'
GROUP BY INDEX_NAME, NON_UNIQUE;


-- -----------------------------------------------------------------------------
-- 11. Facturas PPD con dias_credito 0/NULL, y cargos activos sin fecha de
--     vencimiento o con dias_credito 0/NULL.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d11a;
CREATE TEMPORARY TABLE tmp_d11a AS
SELECT f.folio_factura, f.fecha_factura, f.uuid, f.id_cliente, f.nom_cliente, f.total, f.dias_credito, f.estatus
FROM facturas_historico f
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.estatus = 'T'
  AND UPPER( TRIM( f.tipo_cfdi ) ) = 'NORMAL'
  AND UPPER( TRIM( COALESCE( f.tipo_comprobante, '' ) ) ) NOT IN ( 'E', 'P' )   -- NC y REP no llevan cargo
  AND UPPER( LEFT( TRIM( f.metodo_pago ), 3 ) ) = 'PPD'
  AND COALESCE( f.dias_credito, 0 ) = 0;

DROP TEMPORARY TABLE IF EXISTS tmp_d11b;
CREATE TEMPORARY TABLE tmp_d11b AS
SELECT id_fila AS id_cargo, id_cliente, folio_factura, uuid, fecha_factura, dias_credito,
       fecha_vencimiento, saldo_documento, estatus,
       CASE WHEN fecha_vencimiento IS NULL THEN 'SIN fecha_vencimiento' ELSE 'dias_credito 0/NULL' END AS problema
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND tipo_movimiento = 'CARGO'
  AND estatus <> 'CANCELADO'
  AND ( fecha_vencimiento IS NULL OR COALESCE( dias_credito, 0 ) = 0 );

SELECT '11a. Facturas PPD vigentes con dias_credito 0/NULL' AS revision, COUNT(*) AS casos FROM tmp_d11a;
SELECT * FROM tmp_d11a ORDER BY fecha_factura;
SELECT '11b. Cargos activos sin vencimiento o con dias_credito 0' AS revision, problema, COUNT(*) AS casos,
       SUM( saldo_documento ) AS saldo FROM tmp_d11b GROUP BY problema;
SELECT * FROM tmp_d11b ORDER BY problema, fecha_factura;


-- -----------------------------------------------------------------------------
-- 12. Clientes con cargos y RFC sospechoso: 'GML...', igual al codigo de
--     cliente, o con largo distinto de 12/13. rfc_catalogo = cat_clientes.nif.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d12;
CREATE TEMPORARY TABLE tmp_d12 AS
SELECT d.id_cliente, d.rfc_cliente,
       ( SELECT MAX( cc.nif ) FROM cat_clientes cc
         WHERE CONVERT( cc.id_cliente USING utf8mb4 ) = CONVERT( d.id_cliente USING utf8mb4 ) ) AS rfc_catalogo,
       CASE WHEN UPPER( TRIM( d.rfc_cliente ) ) LIKE 'GML%'       THEN 'RFC GML'
            WHEN TRIM( d.rfc_cliente ) = TRIM( d.id_cliente )      THEN 'RFC = CODIGO DE CLIENTE'
            ELSE 'LARGO DE RFC INVALIDO' END AS problema,
       COUNT(*) AS cargos,
       SUM( CASE WHEN d.estatus <> 'CANCELADO' THEN d.saldo_documento ELSE 0 END ) AS saldo
FROM mov_clientes_detalle d
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.tipo_movimiento = 'CARGO'
  AND (    UPPER( TRIM( d.rfc_cliente ) ) LIKE 'GML%'
        OR TRIM( d.rfc_cliente ) = TRIM( d.id_cliente )
        OR CHAR_LENGTH( TRIM( d.rfc_cliente ) ) NOT IN ( 12, 13 ) )
GROUP BY d.id_cliente, d.rfc_cliente;

SELECT '12. Clientes con cargos y RFC sospechoso' AS revision, problema, COUNT(*) AS clientes, SUM( saldo ) AS saldo
FROM tmp_d12 GROUP BY problema;
SELECT * FROM tmp_d12 ORDER BY problema, id_cliente;


-- -----------------------------------------------------------------------------
-- 13. (adicional) Movimientos con estatus NULL o vacio. El sistema NO los suma
--     ( estatus <> 'CANCELADO' es falso con NULL ): no cuentan en el saldo.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_d13;
CREATE TEMPORARY TABLE tmp_d13 AS
SELECT id_fila, tipo_movimiento, origen, id_cliente, folio_factura, uuid,
       importe_cargo, importe_abono, saldo_documento, estatus
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND COALESCE( TRIM( estatus ), '' ) = '';

SELECT '13. Movimientos con estatus NULL o vacio' AS revision, COUNT(*) AS casos FROM tmp_d13;
SELECT * FROM tmp_d13 ORDER BY id_fila;


-- =============================================================================
-- RESUMEN
-- =============================================================================
          SELECT '01 Facturas PPD vigentes sin cargo'               AS revision, COUNT(*) AS casos FROM tmp_d01
UNION ALL SELECT '02 Cargos activos de facturas canceladas',        COUNT(*) FROM tmp_d02
UNION ALL SELECT '03 Abonos activos en cargo/factura cancelada',    COUNT(*) FROM tmp_d03
UNION ALL SELECT '04 Abonos sin liga / uuid_relacionado distinto',  COUNT(*) FROM tmp_d04
UNION ALL SELECT '05 Cargos con saldo que no cuadra',               COUNT(*) FROM tmp_d05
UNION ALL SELECT '05b Cargos con estatus que no corresponde',       COUNT(*) FROM tmp_d05b
UNION ALL SELECT '06 Maestro que no cuadra',                        COUNT(*) FROM tmp_d06
UNION ALL SELECT '07 Pagos COMPLEMENTO GENERADO con REP timbrado',  COUNT(*) FROM tmp_d07
UNION ALL SELECT '08 Pagos TIMBRADO con REP cancelado y abonos',    COUNT(*) FROM tmp_d08
UNION ALL SELECT '09 REP timbrados sin pago en CxC',                COUNT(*) FROM tmp_d09
UNION ALL SELECT '10 clave_movimiento duplicada',                   COUNT(*) FROM tmp_d10
UNION ALL SELECT '11a Facturas PPD con dias_credito 0',             COUNT(*) FROM tmp_d11a
UNION ALL SELECT '11b Cargos sin vencimiento / dias_credito 0',     COUNT(*) FROM tmp_d11b
UNION ALL SELECT '12 Clientes con RFC sospechoso',                  COUNT(*) FROM tmp_d12
UNION ALL SELECT '13 Movimientos con estatus NULL',                 COUNT(*) FROM tmp_d13;


-- =============================================================================
-- CARTERA (guardar este resultado para comparar antes / despues)
-- =============================================================================
SELECT 'DETALLE (cargos activos)' AS fuente,
       COUNT( DISTINCT id_cliente ) AS clientes,
       SUM( saldo_documento ) AS cartera,
       SUM( CASE WHEN saldo_documento > 0 AND fecha_vencimiento < CURDATE() THEN saldo_documento ELSE 0 END ) AS vencido
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO'
UNION ALL
SELECT 'MAESTRO', COUNT(*), SUM( saldo ), SUM( saldo_vencido )
FROM mov_clientes_maestro
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp;

SELECT d.id_cliente,
       MAX( d.nombre_cliente ) AS nombre_cliente,
       MAX( d.rfc_cliente )    AS rfc_cliente,
       COUNT(*)                AS cargos_abiertos,
       SUM( d.saldo_documento ) AS saldo_detalle,
       SUM( CASE WHEN d.fecha_vencimiento < CURDATE() THEN d.saldo_documento ELSE 0 END ) AS vencido,
       ( SELECT MAX( m.saldo ) FROM mov_clientes_maestro m
         WHERE CONVERT( m.id_empresa USING utf8mb4 ) = CONVERT( d.id_empresa USING utf8mb4 )
           AND CONVERT( m.id_cliente USING utf8mb4 ) = CONVERT( d.id_cliente USING utf8mb4 ) ) AS saldo_maestro
FROM mov_clientes_detalle d
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.tipo_movimiento = 'CARGO' AND d.estatus <> 'CANCELADO' AND d.saldo_documento > 0.005
GROUP BY d.id_empresa, d.id_cliente
ORDER BY saldo_detalle DESC;
