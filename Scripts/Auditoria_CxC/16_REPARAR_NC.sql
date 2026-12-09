-- =============================================================================
-- AUDITORIA CxC - 16 REPARAR NOTAS DE CREDITO SIN ABONO EN CxC
--
-- Hasta el 3-dic-2026 al timbrar una nota de credito (NC) no se creaba su
-- abono en CxC (desde entonces lo crea AplicarNotaCreditoCxC al timbrar).
-- Este script crea el abono que falto, igual que esa funcion:
--   ABONO origen NOTA_CREDITO, clave NC|uuid de la NC|id del cargo, sin pago
--   (id_pago NULL) y num_parcialidad 0 (no genera REP ni cuenta como
--   parcialidad). Importe = lo aplicado a la factura (suma de
--   importe_aplicado_cxc de sus renglones; si no trae importes y relaciona una
--   sola factura, el total de la NC), hasta el saldo del cargo. El cargo baja
--   su saldo (LIQUIDADA si queda en 0, si no PARCIAL).
--
-- QUE NC ENTRAN (accion APLICAR):
--   tipo E, timbrada (T), no por cancelar, timbrada desde @desde, con
--   relacion 01 o 03 a una factura que tiene UN cargo activo origen FACTURA,
--   sin abono de esa NC y timbrada DESPUES de la fecha del cargo:
--     - cargo creado o ajustado por el script 14 (bitacora, lote no
--       revertido): NC posterior a esa corrida. Las anteriores ya las resto el
--       14 en el abono 'PAGO PREVIO A CXC' -> YA RESTADA POR EL 14.
--     - cargo del sistema: fecha de la NC >= fecha del cargo.
--
-- NO SE APLICA (se lista con el motivo):
--   varios cargos activos; cargo de MIGRACION / INTEGRACION (su saldo vino de
--   fuera); abono de esa NC cancelado (clave ocupada); NC sin importe para la
--   factura; cargo sin saldo; NC anterior a un cargo del sistema (el cargo se
--   creo despues con el total: revisar); NC anterior a la ultima corrida del
--   14 en un cargo que el 14 no toco (el 14 ya la vio: revisar); NC sin fecha
--   de timbrado.
--
-- UNA NC POR CARGO EN CADA CORRIDA (el saldo de la siguiente depende de
--   esta): si un cargo tiene varias, la mas antigua sale APLICAR y las demas
--   SIGUIENTE CORRIDA. Volver a correr el script hasta que no quede ninguna.
--
-- No toca REP, det_complemento_pagos ni facturas_historico.
-- RESPALDO Y REVERSA: cada cargo cambiado (saldo y estatus anteriores) y cada
--   abono creado quedan en cxc_bitacora_ajustes con el lote de esta corrida
--   (primer resultado: anotarlo). 16_REVERSA_NC.sql deshace un lote.
--
-- @aplicar = 0: vista previa, no cambia nada (terminar con ROLLBACK).
-- @aplicar = 1: aplica dentro de una transaccion que queda ABIERTA: revisar el
--   resultado y ejecutar a mano COMMIT o ROLLBACK. Repetible.
-- Ejecutar TODO el script de una vez (tablas TEMPORARY de la sesion).
-- MariaDB 5.5 y 10.x: sin CTE ni funciones de ventana; una tabla TEMPORARY se
-- usa una sola vez por consulta; indices con longitud (5.5 crea como TEXT las
-- columnas hechas con CONVERT); nada de DDL dentro de la transaccion.
-- Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar: SET @rfc := 'XIA190128J61';
SET @rfc     := 'MOEL950228RS9';
SET @desde   := '2026-11-29';   -- NC timbradas desde esta fecha (AAAA-MM-DD)
SET @aplicar := 0;

SET @tol     := 0.01;
SET @desde_d := STR_TO_DATE( @desde, '%Y-%m-%d' );
SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @lote    := CONVERT( CONCAT( 'NC16-', DATE_FORMAT( NOW(), '%Y%m%d-%H%i%s' ) ) USING utf8mb4 );
SET @obs     := CONVERT( CONCAT( 'REPARACION NC ', @lote, ' (script 16)' ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT16 ', CURRENT_USER() ), 30 );

SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @tablas   := ( SELECT COUNT(*) FROM information_schema.TABLES
                   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cxc_bitacora_ajustes' );
SET @aplicar  := IF( @aplicar = 1 AND @empresas = 1 AND @tablas = 1 AND @desde_d IS NOT NULL, 1, 0 );

-- Ultima corrida del 14 (lote no revertido).
SET @f14 := ( SELECT MAX( fecha ) FROM cxc_bitacora_ajustes
              WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
                AND origen = 'SCRIPT 14' AND revertido = 'N' );

SELECT @lote AS lote, @emp AS empresa, @desde_d AS nc_desde, @f14 AS ultima_corrida_14,
       IF( @empresas = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc ***' ) AS revision_empresa,
       IF( @tablas = 1, 'OK', '*** FALTA cxc_bitacora_ajustes (PASO 19 DE ModEstructuraBD) ***' ) AS revision_tablas,
       IF( @desde_d IS NULL, '*** @desde INVALIDA (AAAA-MM-DD) ***', 'OK' ) AS revision_fecha,
       IF( @aplicar = 1, 'SE APLICARA', 'SOLO VISTA PREVIA' ) AS modo;


-- -----------------------------------------------------------------------------
-- 1. NC vigentes timbradas desde @desde.
--    fecha_timbrado se guarda como texto ISO (2026-12-03T10:44:08).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s16_nc;
CREATE TEMPORARY TABLE tmp_s16_nc AS
SELECT CONVERT( n.folio_factura USING utf8mb4 ) AS folio_key, n.fecha_factura,
       TRIM( n.folio_factura ) AS folio_nc,
       CONVERT( UPPER( TRIM( n.uuid ) ) USING utf8mb4 ) AS uuid_nc,
       TRIM( COALESCE( n.forma_pago, '' ) ) AS forma_pago,
       n.total AS total_nc,
       COALESCE( STR_TO_DATE( REPLACE( LEFT( CAST( n.fecha_timbrado AS CHAR ), 19 ), 'T', ' ' ), '%Y-%m-%d %H:%i:%s' ),
                 CAST( n.fecha_factura AS DATETIME ) ) AS fecha_nc,
       IF( STR_TO_DATE( REPLACE( LEFT( CAST( n.fecha_timbrado AS CHAR ), 19 ), 'T', ' ' ), '%Y-%m-%d %H:%i:%s' ) IS NULL,
           1, 0 ) AS sin_fecha_timbrado
FROM facturas_historico n
WHERE CONVERT( n.id_empresa USING utf8mb4 ) = @emp
  AND n.tipo_comprobante = 'E'
  AND n.estatus = 'T'
  AND COALESCE( n.por_cancelar, 'N' ) <> 'S'
  AND COALESCE( n.uuid, '' ) <> ''
  AND COALESCE( STR_TO_DATE( REPLACE( LEFT( CAST( n.fecha_timbrado AS CHAR ), 19 ), 'T', ' ' ), '%Y-%m-%d %H:%i:%s' ),
                CAST( n.fecha_factura AS DATETIME ) ) >= @desde_d;
ALTER TABLE tmp_s16_nc ADD INDEX ( folio_key(10), fecha_factura );


-- -----------------------------------------------------------------------------
-- 2. Facturas relacionadas (01 / 03) y lo aplicado a cada una.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s16_rel;
CREATE TEMPORARY TABLE tmp_s16_rel AS
SELECT x.folio_key, x.fecha_factura,
       CONVERT( UPPER( TRIM( dc.uuid ) ) USING utf8mb4 ) AS uuid_fac,
       MAX( TRIM( dc.folio_interno ) ) AS folio_fac,
       SUM( COALESCE( dc.importe_aplicado_cxc, 0 ) ) AS importe_renglones
FROM tmp_s16_nc x
JOIN det_complemento_pagos dc
  ON CONVERT( dc.id_empresa USING utf8mb4 )    = @emp
 AND CONVERT( dc.folio_factura USING utf8mb4 ) = x.folio_key
 AND dc.fecha_factura = x.fecha_factura
WHERE COALESCE( dc.uuid, '' ) <> ''
  AND TRIM( COALESCE( dc.tipo_relacion_cfdi, '' ) ) IN ( '01', '03' )
GROUP BY x.folio_key, x.fecha_factura, CONVERT( UPPER( TRIM( dc.uuid ) ) USING utf8mb4 );
ALTER TABLE tmp_s16_rel ADD INDEX ( folio_key(10), fecha_factura );

-- Facturas por NC (regla: sin importes y una sola factura -> total de la NC).
DROP TEMPORARY TABLE IF EXISTS tmp_s16_cnt;
CREATE TEMPORARY TABLE tmp_s16_cnt AS
SELECT folio_key, fecha_factura, COUNT(*) AS facturas_en_nc
FROM tmp_s16_rel
GROUP BY folio_key, fecha_factura;
ALTER TABLE tmp_s16_cnt ADD INDEX ( folio_key(10), fecha_factura );


-- -----------------------------------------------------------------------------
-- 3. Cargo activo por UUID de factura y ultima corrida del 14 en ese cargo.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s16_car;
CREATE TEMPORARY TABLE tmp_s16_car AS
SELECT CONVERT( UPPER( TRIM( c.uuid ) ) USING utf8mb4 ) AS uuid_fac,
       COUNT(*) AS cargos_activos,
       MIN( c.id_fila ) AS id_cargo,
       SUM( c.saldo_documento ) AS saldo_cxc,
       MAX( c.importe_cargo ) AS importe_cargo,
       MAX( c.estatus ) AS estatus_cargo,
       MAX( TRIM( c.origen ) ) AS origen_cargo,
       MIN( c.fecha_movimiento ) AS fecha_mov_cargo,
       MAX( c.id_cliente ) AS id_cliente,
       MAX( c.nombre_cliente ) AS nombre_cliente
FROM mov_clientes_detalle c
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO'
  AND COALESCE( c.uuid, '' ) <> ''
GROUP BY CONVERT( UPPER( TRIM( c.uuid ) ) USING utf8mb4 );
ALTER TABLE tmp_s16_car ADD INDEX ( uuid_fac(36) );

DROP TEMPORARY TABLE IF EXISTS tmp_s16_b14;
CREATE TEMPORARY TABLE tmp_s16_b14 AS
SELECT id_cargo, MAX( fecha ) AS fecha_14
FROM cxc_bitacora_ajustes
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND origen = 'SCRIPT 14'
  AND revertido = 'N'
  AND accion IN ( 'CARGO_CREADO', 'CARGO_ACTUALIZADO' )
GROUP BY id_cargo;
ALTER TABLE tmp_s16_b14 ADD INDEX ( id_cargo );


-- -----------------------------------------------------------------------------
-- 4. Una fila por NC y factura: importe, cargo, fechas y abono de esa NC.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s16a;
CREATE TEMPORARY TABLE tmp_s16a AS
SELECT n.folio_nc, n.fecha_factura AS fecha_doc_nc, n.uuid_nc, n.forma_pago, n.total_nc,
       n.fecha_nc, n.sin_fecha_timbrado,
       r.uuid_fac, r.folio_fac, r.importe_renglones, k.facturas_en_nc,
       ROUND( IF( r.importe_renglones > 0, r.importe_renglones,
                  IF( k.facturas_en_nc = 1, n.total_nc, 0 ) ), 2 ) AS importe_nc,
       COALESCE( c.cargos_activos, 0 ) AS cargos_activos,
       c.id_cargo, c.saldo_cxc, c.importe_cargo, c.estatus_cargo, c.origen_cargo,
       c.fecha_mov_cargo, c.id_cliente, c.nombre_cliente,
       b.fecha_14,
       IF( b.fecha_14 IS NOT NULL, b.fecha_14, CAST( c.fecha_mov_cargo AS DATETIME ) ) AS fecha_cargo,
       ( SELECT MAX( COALESCE( d.estatus, '' ) ) FROM mov_clientes_detalle d
         WHERE CONVERT( d.clave_movimiento USING utf8mb4 ) = CONCAT( 'NC|', n.uuid_nc, '|', c.id_cargo ) ) AS estatus_abono_nc
FROM tmp_s16_rel r
JOIN tmp_s16_nc  n ON n.folio_key = r.folio_key AND n.fecha_factura = r.fecha_factura
JOIN tmp_s16_cnt k ON k.folio_key = r.folio_key AND k.fecha_factura = r.fecha_factura
LEFT JOIN tmp_s16_car c ON c.uuid_fac = r.uuid_fac
LEFT JOIN tmp_s16_b14 b ON b.id_cargo = c.id_cargo;

--    4b. Motivos y primera clasificacion.
DROP TEMPORARY TABLE IF EXISTS tmp_s16b;
CREATE TEMPORARY TABLE tmp_s16b AS
SELECT a.*,
       TRIM( LEADING '; ' FROM CONCAT(
         IF( a.cargos_activos > 1, CONCAT( '; ', a.cargos_activos, ' CARGOS ACTIVOS' ), '' ),
         IF( a.cargos_activos = 1 AND COALESCE( a.origen_cargo, '' ) <> 'FACTURA',
             CONCAT( '; CARGO DE ', COALESCE( a.origen_cargo, '(sin origen)' ), ' (SALDO DE FUERA)' ), '' ),
         IF( a.estatus_abono_nc = 'CANCELADO', '; ABONO DE ESTA NC CANCELADO (CLAVE OCUPADA)', '' ),
         IF( a.importe_nc <= 0, '; NC SIN IMPORTE PARA ESTA FACTURA', '' ),
         IF( a.cargos_activos = 1 AND COALESCE( a.saldo_cxc, 0 ) <= @tol, '; CARGO SIN SALDO', '' ),
         IF( a.sin_fecha_timbrado = 1, '; NC SIN FECHA DE TIMBRADO', '' ),
         IF( a.fecha_14 IS NULL AND DATE( a.fecha_nc ) < a.fecha_mov_cargo,
             '; NC ANTERIOR AL CARGO DEL SISTEMA (EL CARGO SE CREO CON EL TOTAL): REVISAR', '' ),
         IF( a.fecha_14 IS NULL AND @f14 IS NOT NULL AND a.fecha_nc < @f14,
             '; NC ANTERIOR A LA CORRIDA DEL 14 Y EL 14 NO AJUSTO ESTE CARGO: REVISAR', '' )
       ) ) AS motivo,
       CASE
         WHEN a.cargos_activos = 0                                          THEN 'SIN CARGO'
         WHEN a.estatus_abono_nc IS NOT NULL AND a.estatus_abono_nc <> 'CANCELADO' THEN 'YA APLICADA'
         WHEN a.fecha_14 IS NOT NULL AND a.fecha_nc <= a.fecha_14           THEN 'YA RESTADA POR EL 14'
         ELSE 'CANDIDATA'
       END AS clase
FROM tmp_s16a a;

--    4c. Candidatas (sin motivo); la mas antigua de cada cargo va primero.
DROP TEMPORARY TABLE IF EXISTS tmp_s16_pri;
CREATE TEMPORARY TABLE tmp_s16_pri AS
SELECT id_cargo,
       MIN( CONCAT( DATE_FORMAT( fecha_nc, '%Y%m%d%H%i%s' ), '|', folio_nc ) ) AS primera
FROM tmp_s16b
WHERE clase = 'CANDIDATA' AND motivo = ''
GROUP BY id_cargo;
ALTER TABLE tmp_s16_pri ADD INDEX ( id_cargo );

--    4d. Accion, abono y saldo despues.
DROP TEMPORARY TABLE IF EXISTS tmp_s16;
CREATE TEMPORARY TABLE tmp_s16 AS
SELECT b.*,
       CASE
         WHEN b.clase <> 'CANDIDATA'                                        THEN b.clase
         WHEN b.motivo <> ''                                                THEN 'NO SE APLICA'
         WHEN p.primera = CONCAT( DATE_FORMAT( b.fecha_nc, '%Y%m%d%H%i%s' ), '|', b.folio_nc ) THEN 'APLICAR'
         ELSE 'SIGUIENTE CORRIDA'
       END AS accion,
       ROUND( LEAST( b.importe_nc, GREATEST( COALESCE( b.saldo_cxc, 0 ), 0 ) ), 2 ) AS abono,
       IF( ABS( COALESCE( b.saldo_cxc, 0 ) - LEAST( b.importe_nc, GREATEST( COALESCE( b.saldo_cxc, 0 ), 0 ) ) ) < @tol, 0,
           ROUND( COALESCE( b.saldo_cxc, 0 ) - LEAST( b.importe_nc, GREATEST( COALESCE( b.saldo_cxc, 0 ), 0 ) ), 2 ) ) AS saldo_despues,
       IF( b.importe_nc > COALESCE( b.saldo_cxc, 0 ) + 0.005, 'NC MAYOR QUE EL SALDO: SE APLICA SOLO EL SALDO', '' ) AS revisar
FROM tmp_s16b b
LEFT JOIN tmp_s16_pri p ON p.id_cargo = b.id_cargo;
ALTER TABLE tmp_s16 ADD INDEX ( id_cargo );


-- =============================================================================
-- VISTA PREVIA
-- =============================================================================
SELECT accion, COUNT(*) AS nc_por_factura, COUNT( DISTINCT folio_nc ) AS nc,
       SUM( importe_nc ) AS importe_nc,
       SUM( IF( accion = 'APLICAR', abono, 0 ) ) AS abonos_a_crear
FROM tmp_s16
GROUP BY accion
ORDER BY FIELD( accion, 'APLICAR', 'SIGUIENTE CORRIDA', 'NO SE APLICA', 'YA RESTADA POR EL 14', 'YA APLICADA', 'SIN CARGO' );

-- Detalle (sin las NC de facturas sin cargo: PUE o sin CxC).
SELECT accion, folio_nc, fecha_nc, folio_fac AS factura, nombre_cliente,
       fecha_cargo, id_cargo, importe_cargo,
       saldo_cxc AS saldo_actual, importe_nc,
       IF( accion = 'APLICAR', abono, NULL ) AS abono,
       IF( accion = 'APLICAR', saldo_despues, NULL ) AS saldo_despues,
       IF( accion = 'APLICAR', IF( saldo_despues = 0, 'LIQUIDADA', 'PARCIAL' ), NULL ) AS estatus_despues,
       motivo, revisar
FROM tmp_s16
WHERE accion <> 'SIN CARGO'
ORDER BY FIELD( accion, 'APLICAR', 'SIGUIENTE CORRIDA', 'NO SE APLICA', 'YA RESTADA POR EL 14', 'YA APLICADA' ),
         nombre_cliente, fecha_nc, folio_nc;


-- =============================================================================
-- 5. APLICAR (solo con @aplicar = 1). Sin DDL desde aqui.
-- =============================================================================
START TRANSACTION;

-- 5a. Respaldo del cargo (saldo y estatus anteriores). Solo si el saldo no
--     cambio desde la vista previa y la NC sigue sin abono.
INSERT INTO cxc_bitacora_ajustes
       ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, folio_factura, uuid, categoria,
         importe, saldo_anterior, estatus_anterior, saldo_nuevo, estatus_nuevo, usuario, observacion )
SELECT c.id_empresa, @lote, NOW(), 'SCRIPT 16', 'CARGO_ACTUALIZADO', c.id_fila, c.id_fila, c.folio_factura, c.uuid,
       'NC_SIN_ABONO', t.abono, c.saldo_documento, c.estatus, t.saldo_despues,
       IF( t.saldo_despues = 0, 'LIQUIDADA', 'PARCIAL' ), @usuario,
       LEFT( CONCAT( 'NC ', t.folio_nc, ' ', t.uuid_nc ), 250 )
FROM tmp_s16 t
JOIN mov_clientes_detalle c ON c.id_fila = t.id_cargo
WHERE @aplicar = 1
  AND t.accion = 'APLICAR'
  AND t.abono > 0
  AND c.tipo_movimiento = 'CARGO'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO'
  AND ABS( c.saldo_documento - t.saldo_cxc ) < 0.005
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_detalle d
                   WHERE CONVERT( d.clave_movimiento USING utf8mb4 ) = CONCAT( 'NC|', t.uuid_nc, '|', c.id_fila ) );

-- 5b. Saldo nuevo del cargo.
UPDATE mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
SET c.saldo_documento = b.saldo_nuevo,
    c.estatus         = b.estatus_nuevo
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote
  AND b.accion = 'CARGO_ACTUALIZADO'
  AND c.tipo_movimiento = 'CARGO';
SELECT ROW_COUNT() AS cargos_actualizados;

-- 5c. Abono de la NC (sin pago ni complemento).
INSERT INTO mov_clientes_detalle
       ( clave_movimiento, id_empresa, id_cliente, rfc_cliente, nombre_cliente, folio_factura, uuid,
         fecha_factura, forma_pago, dias_credito, id_vendedor, fecha_movimiento, tipo_movimiento,
         origen, concepto, fecha_vencimiento, importe_cargo, importe_abono, saldo_documento,
         id_pago, id_fila_relacionada, uuid_relacionado, num_parcialidad, estatus,
         subtotal, descuento, iva, total, observaciones )
SELECT CONCAT( 'NC|', t.uuid_nc, '|', c.id_fila ), c.id_empresa, c.id_cliente, c.rfc_cliente, c.nombre_cliente,
       c.folio_factura, c.uuid, c.fecha_factura, t.forma_pago, c.dias_credito, c.id_vendedor,
       t.fecha_doc_nc, 'ABONO', 'NOTA_CREDITO', CONCAT( 'NOTA DE CREDITO ', t.folio_nc ),
       c.fecha_vencimiento, 0, b.importe, b.saldo_nuevo,
       NULL, c.id_fila, c.uuid, 0, b.estatus_nuevo,
       0, 0, 0, 0, @obs
FROM cxc_bitacora_ajustes b
JOIN mov_clientes_detalle c ON c.id_fila = b.id_fila
JOIN tmp_s16 t ON t.id_cargo = b.id_fila AND t.accion = 'APLICAR'
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote
  AND b.accion = 'CARGO_ACTUALIZADO';
SELECT ROW_COUNT() AS abonos_nc_creados;

-- 5d. Bitacora de los abonos creados.
INSERT INTO cxc_bitacora_ajustes
       ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, folio_factura, uuid, categoria,
         importe, saldo_anterior, estatus_anterior, saldo_nuevo, estatus_nuevo, usuario, observacion )
SELECT a.id_empresa, @lote, NOW(), 'SCRIPT 16', 'ABONO_CREADO', a.id_fila, a.id_fila_relacionada,
       a.folio_factura, a.uuid, 'NC_SIN_ABONO', a.importe_abono, NULL, NULL, a.saldo_documento, a.estatus, @usuario,
       LEFT( a.concepto, 250 )
FROM mov_clientes_detalle a
WHERE @aplicar = 1
  AND CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND CONVERT( a.observaciones USING utf8mb4 ) = @obs;


-- -----------------------------------------------------------------------------
-- 5e. Reconstruir el maestro (solo con @aplicar = 1).
-- -----------------------------------------------------------------------------
INSERT INTO mov_clientes_maestro
       ( id_empresa, id_cliente, rfc_cliente, nombre_cliente, limite_credito, dias_credito,
         cargos, abonos, saldo, saldo_vencido, fecha_actualizacion )
SELECT d.id_empresa, d.id_cliente, MAX( d.rfc_cliente ), MAX( d.nombre_cliente ), 0, 0,
       0, 0, 0, 0, NOW()
FROM mov_clientes_detalle d
WHERE @aplicar = 1
  AND CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_maestro m
                   WHERE CONVERT( m.id_empresa USING utf8mb4 ) = CONVERT( d.id_empresa USING utf8mb4 )
                     AND CONVERT( m.id_cliente USING utf8mb4 ) = CONVERT( d.id_cliente USING utf8mb4 ) )
GROUP BY d.id_empresa, d.id_cliente;

UPDATE mov_clientes_maestro m
LEFT JOIN ( SELECT id_empresa, id_cliente,
                   SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN importe_cargo   ELSE 0 END ) AS cargos,
                   SUM( CASE WHEN tipo_movimiento = 'ABONO' AND estatus <> 'CANCELADO' THEN importe_abono   ELSE 0 END ) AS abonos,
                   SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN saldo_documento ELSE 0 END ) AS saldo,
                   SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO'
                              AND saldo_documento > 0 AND fecha_vencimiento < CURDATE()
                             THEN saldo_documento ELSE 0 END ) AS saldo_vencido,
                   MAX( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN fecha_factura    END ) AS ultima_compra,
                   MAX( CASE WHEN tipo_movimiento = 'ABONO' AND estatus <> 'CANCELADO' THEN fecha_movimiento END ) AS ultimo_abono
            FROM mov_clientes_detalle
            WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
            GROUP BY id_empresa, id_cliente ) t
       ON CONVERT( t.id_empresa USING utf8mb4 ) = CONVERT( m.id_empresa USING utf8mb4 )
      AND CONVERT( t.id_cliente USING utf8mb4 ) = CONVERT( m.id_cliente USING utf8mb4 )
SET m.cargos              = COALESCE( t.cargos, 0 ),
    m.abonos              = COALESCE( t.abonos, 0 ),
    m.saldo               = COALESCE( t.saldo, 0 ),
    m.saldo_vencido       = COALESCE( t.saldo_vencido, 0 ),
    m.ultima_compra       = t.ultima_compra,
    m.ultimo_abono        = t.ultimo_abono,
    m.fecha_actualizacion = NOW()
WHERE @aplicar = 1
  AND CONVERT( m.id_empresa USING utf8mb4 ) = @emp;


-- =============================================================================
-- 6. RESULTADO
-- =============================================================================
SELECT @lote AS lote, accion, COUNT(*) AS movimientos, SUM( importe ) AS importe,
       SUM( saldo_anterior ) AS saldo_anterior, SUM( saldo_nuevo ) AS saldo_nuevo
FROM cxc_bitacora_ajustes
WHERE CONVERT( lote USING utf8mb4 ) = @lote
GROUP BY accion;

-- Cada NC aplicada en este lote.
SELECT b.folio_factura AS factura, b.observacion AS nc, b.saldo_anterior, b.importe AS abono,
       b.saldo_nuevo, b.estatus_nuevo
FROM cxc_bitacora_ajustes b
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote
  AND b.accion = 'CARGO_ACTUALIZADO'
ORDER BY b.folio_factura;

-- Previstas (APLICAR) que no se aplicaron (el saldo cambio desde la vista previa).
SELECT COUNT(*) AS previstas_no_aplicadas
FROM tmp_s16 t
WHERE @aplicar = 1
  AND t.accion = 'APLICAR'
  AND NOT EXISTS ( SELECT 1 FROM cxc_bitacora_ajustes b
                   WHERE CONVERT( b.lote USING utf8mb4 ) = @lote
                     AND b.accion = 'CARGO_ACTUALIZADO' AND b.id_fila = t.id_cargo );

-- Verificacion: cargos del lote con saldo <> importe_cargo - abonos activos
-- (debe salir 0; si el cargo ya no cuadraba antes, sale aqui tambien).
SELECT COUNT(*) AS cargos_del_lote_que_no_cuadran
FROM mov_clientes_detalle c
JOIN ( SELECT DISTINCT id_cargo FROM cxc_bitacora_ajustes
       WHERE CONVERT( lote USING utf8mb4 ) = @lote ) b ON b.id_cargo = c.id_fila
LEFT JOIN ( SELECT id_fila_relacionada, SUM( importe_abono ) AS abonado
            FROM mov_clientes_detalle
            WHERE tipo_movimiento = 'ABONO' AND COALESCE( estatus, '' ) <> 'CANCELADO'
              AND COALESCE( id_fila_relacionada, 0 ) > 0
            GROUP BY id_fila_relacionada ) s ON s.id_fila_relacionada = c.id_fila
WHERE ABS( c.saldo_documento - ( c.importe_cargo - COALESCE( s.abonado, 0 ) ) ) > 0.005;

-- Siempre terminar con UNO de los dos (con @aplicar = 0 usar ROLLBACK):
--   COMMIT;
--   ROLLBACK;
