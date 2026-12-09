-- =============================================================================
-- AUDITORIA CxC - 13 DIAGNOSTICO DE SALDOS DE FACTURAS PPD (SOLO LECTURA)
--
-- Calcula el saldo de cada factura PPD vigente desde la BD y lo compara con el
-- saldo del cargo en CxC (mov_clientes_detalle). Sirve para revisar antes de
-- correr el 14_APLICAR_SALDOS.sql.
--
--   saldo_calculado (columna regla_saldo; @usar_insoluto_rep, por omision 1):
--     REP_INSOLUTO_0     solo con @usar_insoluto_rep = 1: tiene REP y el saldo
--                        insoluto del ultimo REP vigente es 0 -> saldo 0 (liquidada;
--                        la diferencia fue descuento sin NC)
--     TOTAL_MENOS_PAGOS  total - pagos de REP vigentes - NC con importe por factura
--
-- No modifica ninguna tabla: no hay UPDATE, INSERT ni DELETE. Solo crea tablas
-- TEMPORARY (tmp_s13..), que desaparecen al cerrar la sesion. Requiere el
-- permiso CREATE TEMPORARY TABLES. Ejecutar TODO el script de una vez.
--
-- UNIVERSO (misma regla con la que el sistema genera el cargo):
--   facturas_historico de la empresa, estatus 'T' (vigente; 'X' = cancelada),
--   tipo_cfdi 'NORMAL', tipo_comprobante distinto de E y P (Ingreso),
--   metodo_pago que empieza con 'PPD', uuid no vacio.
--   folio_factura ya trae la serie (ej. B00047178).
--
-- PAGOS DE REP: det_complemento_pagos de REP (tipo_comprobante 'P') con
--   estatus 'T'. dc.uuid = UUID de la factura, dc.importe_pago = ImpPagado.
--   OJO: solo cuenta los REP timbrados con este sistema. Un REP hecho en otro
--   sistema no esta en facturas_historico y la factura saldria con saldo.
--
-- NC: det_complemento_pagos de NC (tipo_comprobante 'E') con estatus 'T' y
--   tipo_relacion_cfdi 01 o 03. Importe que se resta de cada factura:
--     a) la NC tiene importes por renglon (importe_aplicado_cxc > 0): la suma
--        de los renglones de esa factura;
--     b) NC sin importes (capturada a mano) relacionada a UNA sola factura:
--        el total de la NC;
--     c) NC sin importes relacionada a VARIAS facturas: no se sabe cuanto toca
--        a cada una -> NO se resta; sale en nc_sin_importe (revisar a mano).
--   NC con otra relacion o sin tipo de relacion: no se resta; sale en
--   nc_otra_relacion.
--
-- CLASIFICACION (en este orden; tolerancia 0.01):
--   SALDO_NEGATIVO              saldo_calculado < 0 (se pago o acredito de mas)
--   NC_SIN_IMPORTE              NC sin importe por factura en varias facturas (no se
--                               sabe cuanto restar; con REP_INSOLUTO_0 no aplica)
--   SIN_CARGO                   no hay cargo activo en CxC para ese UUID
--   CUADRA                      saldo del cargo = saldo_calculado
--   DIFERENCIA_CON_ABONOS_CXC   no cuadra y el cargo ya tiene abonos en CxC
--   SALDO_CERO                  no cuadra, saldo_calculado = 0, sin abonos en CxC
--   DIFERENCIA_SIN_ABONOS_CXC   no cuadra, saldo_calculado > 0, sin abonos en CxC
--
-- Columna "revisar": avisos que no cambian la categoria pero conviene ver antes
-- del 14 (varios cargos, factura o REP por cancelar, NC sin importe, REP con
-- forma de pago 15/17, saldo insoluto del ultimo REP distinto, etc.).
--
-- Collations mezcladas: todo JOIN de texto entre tablas usa CONVERT(.. USING utf8mb4).
-- MariaDB 5.5 y 10.x: sin CTE, sin funciones de ventana, sin IF NOT EXISTS en
-- columnas; una tabla TEMPORARY se usa una sola vez por consulta. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas (cat_empresas con el RFC cambiado)
-- usar: SET @rfc := 'XIA190128J61';
SET @rfc := 'MOEL950228RS9';
SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @tol := 0.01;
-- 1 = si el ultimo REP vigente dice saldo insoluto 0, la factura queda en 0.
-- 0 = siempre total - pagos - NC (el insoluto lo capturaron los contadores).
SET @usar_insoluto_rep := 1;
SELECT @emp AS empresa_revisada, CURDATE() AS fecha_diagnostico;
SELECT COUNT(*) AS empresas_con_ese_rfc,
       IF( COUNT(*) = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc. NO CONTINUAR ***' ) AS revision_empresa
FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc;


-- -----------------------------------------------------------------------------
-- PASO 0. Columnas que usa este diagnostico. Si alguna sale FALTA, esa base no
-- tiene los pasos de ModEstructuraBD (entrar con el exe nuevo) y el script
-- marcara error.
-- -----------------------------------------------------------------------------
SELECT e.tabla, e.columna,
       IF( c.COLUMN_NAME IS NULL, 'FALTA', 'ok' ) AS existe
FROM (
          SELECT 'det_complemento_pagos' tabla, 'importe_pago' columna
UNION ALL SELECT 'det_complemento_pagos', 'num_parcialidad'
UNION ALL SELECT 'det_complemento_pagos', 'saldo_insoluto'
UNION ALL SELECT 'det_complemento_pagos', 'forma_pago'
UNION ALL SELECT 'det_complemento_pagos', 'importe_aplicado_cxc'
UNION ALL SELECT 'det_complemento_pagos', 'tipo_relacion_cfdi'
UNION ALL SELECT 'facturas_historico',    'tipo_cfdi'
UNION ALL SELECT 'facturas_historico',    'metodo_pago'
UNION ALL SELECT 'facturas_historico',    'por_cancelar'
UNION ALL SELECT 'mov_clientes_detalle',  'saldo_documento'
UNION ALL SELECT 'mov_clientes_detalle',  'id_fila_relacionada'
) e
LEFT JOIN information_schema.COLUMNS c
       ON c.TABLE_SCHEMA = DATABASE() AND c.TABLE_NAME = e.tabla AND c.COLUMN_NAME = e.columna
ORDER BY existe, e.tabla, e.columna;


-- -----------------------------------------------------------------------------
-- 1. Facturas del universo.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s13_fac;
CREATE TEMPORARY TABLE tmp_s13_fac AS
SELECT CONVERT( f.uuid USING utf8mb4 ) AS uuid_key,
       f.id_empresa, f.folio_factura, TRIM( f.folio_factura ) AS folio, f.fecha_factura, f.uuid,
       f.id_cliente, f.rfc_cliente, f.nom_cliente, f.forma_pago, f.dias_credito, f.id_vendedor,
       f.total, f.sumatoria, f.descuentos, f.iva,
       COALESCE( f.por_cancelar, 'N' ) AS por_cancelar
FROM facturas_historico f
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.estatus = 'T'
  AND UPPER( TRIM( f.tipo_cfdi ) ) = 'NORMAL'
  AND UPPER( TRIM( COALESCE( f.tipo_comprobante, '' ) ) ) NOT IN ( 'E', 'P' )
  AND UPPER( LEFT( TRIM( f.metodo_pago ), 3 ) ) = 'PPD'
  AND COALESCE( f.uuid, '' ) <> '';
ALTER TABLE tmp_s13_fac ADD INDEX ( uuid_key(36) );

-- UUID repetido en facturas_historico (no deberia pasar): se reporta.
SELECT '1. Facturas PPD vigentes' AS revision, COUNT(*) AS facturas,
       COUNT( DISTINCT uuid_key ) AS uuids_distintos, SUM( total ) AS importe
FROM tmp_s13_fac;


-- -----------------------------------------------------------------------------
-- 2. Pagos de REP vigentes por UUID de factura.
--    ultimo_saldo_insoluto: el del REP mas reciente (para comparar).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s13_rep;
CREATE TEMPORARY TABLE tmp_s13_rep AS
SELECT CONVERT( dc.uuid USING utf8mb4 ) AS uuid_key,
       SUM( COALESCE( dc.importe_pago, 0 ) ) AS pagos_rep,
       COUNT(*) AS parcialidades,
       MAX( COALESCE( dc.num_parcialidad, 0 ) ) AS ultima_parcialidad,
       MAX( dc.fecha_pago ) AS ultima_fecha_pago,
       GROUP_CONCAT( DISTINCT TRIM( r.folio_factura ) ORDER BY r.fecha_factura SEPARATOR ', ' ) AS folios_rep,
       SUBSTRING_INDEX( GROUP_CONCAT( COALESCE( dc.saldo_insoluto, 0 )
                        ORDER BY r.fecha_factura DESC, dc.num_parcialidad DESC SEPARATOR '|' ), '|', 1 ) AS ultimo_saldo_insoluto,
       SUM( CASE WHEN TRIM( COALESCE( dc.forma_pago, '' ) ) IN ( '15', '17' )
                 THEN COALESCE( dc.importe_pago, 0 ) ELSE 0 END ) AS pagos_rep_15_17,
       SUM( COALESCE( r.por_cancelar, 'N' ) = 'S' ) AS rep_por_cancelar
FROM det_complemento_pagos dc
JOIN facturas_historico r
  ON CONVERT( r.id_empresa USING utf8mb4 )    = CONVERT( dc.id_empresa USING utf8mb4 )
 AND CONVERT( r.folio_factura USING utf8mb4 ) = CONVERT( dc.folio_factura USING utf8mb4 )
 AND r.fecha_factura = dc.fecha_factura
 AND r.tipo_comprobante = 'P'
 AND r.estatus = 'T'
WHERE CONVERT( dc.id_empresa USING utf8mb4 ) = @emp
  AND COALESCE( dc.uuid, '' ) <> ''
GROUP BY CONVERT( dc.uuid USING utf8mb4 );
ALTER TABLE tmp_s13_rep ADD INDEX ( uuid_key(36) );


-- -----------------------------------------------------------------------------
-- 3. NC vigentes por UUID de factura.
--    3a. Datos por NC: total, suma de importes por renglon y facturas distintas.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s13_nc;
CREATE TEMPORARY TABLE tmp_s13_nc AS
SELECT CONVERT( n.folio_factura USING utf8mb4 ) AS folio_key, n.fecha_factura,
       n.total AS total_nc,
       COALESCE( n.por_cancelar, 'N' ) AS por_cancelar,
       SUM( COALESCE( dc.importe_aplicado_cxc, 0 ) ) AS aplicado_renglones,
       COUNT( DISTINCT CONVERT( dc.uuid USING utf8mb4 ) ) AS facturas_relacionadas
FROM facturas_historico n
JOIN det_complemento_pagos dc
  ON CONVERT( dc.id_empresa USING utf8mb4 )    = CONVERT( n.id_empresa USING utf8mb4 )
 AND CONVERT( dc.folio_factura USING utf8mb4 ) = CONVERT( n.folio_factura USING utf8mb4 )
 AND dc.fecha_factura = n.fecha_factura
WHERE CONVERT( n.id_empresa USING utf8mb4 ) = @emp
  AND n.tipo_comprobante = 'E'
  AND n.estatus = 'T'
  AND COALESCE( dc.uuid, '' ) <> ''
  AND TRIM( COALESCE( dc.tipo_relacion_cfdi, '' ) ) IN ( '01', '03' )
GROUP BY CONVERT( n.folio_factura USING utf8mb4 ), n.fecha_factura, n.total, n.por_cancelar;
ALTER TABLE tmp_s13_nc ADD INDEX ( folio_key(10), fecha_factura );

--    3b. Importe de cada NC por factura (reglas a, b, c del encabezado).
DROP TEMPORARY TABLE IF EXISTS tmp_s13_ncf;
CREATE TEMPORARY TABLE tmp_s13_ncf AS
SELECT CONVERT( dc.uuid USING utf8mb4 ) AS uuid_key,
       x.folio_key AS folio_nc,
       CASE WHEN x.aplicado_renglones > 0     THEN SUM( COALESCE( dc.importe_aplicado_cxc, 0 ) )
            WHEN x.facturas_relacionadas = 1  THEN x.total_nc
            ELSE NULL END AS importe_nc,
       x.por_cancelar
FROM det_complemento_pagos dc
JOIN tmp_s13_nc x
  ON x.folio_key = CONVERT( dc.folio_factura USING utf8mb4 )
 AND x.fecha_factura = dc.fecha_factura
WHERE CONVERT( dc.id_empresa USING utf8mb4 ) = @emp
  AND COALESCE( dc.uuid, '' ) <> ''
  AND TRIM( COALESCE( dc.tipo_relacion_cfdi, '' ) ) IN ( '01', '03' )
GROUP BY CONVERT( dc.uuid USING utf8mb4 ), x.folio_key, x.fecha_factura,
         x.aplicado_renglones, x.facturas_relacionadas, x.total_nc, x.por_cancelar;

DROP TEMPORARY TABLE IF EXISTS tmp_s13_ncs;
CREATE TEMPORARY TABLE tmp_s13_ncs AS
SELECT uuid_key,
       SUM( COALESCE( importe_nc, 0 ) ) AS nc_aplicadas,
       COUNT(*) AS num_nc,
       SUM( importe_nc IS NULL ) AS nc_sin_importe,
       SUM( por_cancelar = 'S' ) AS nc_por_cancelar,
       GROUP_CONCAT( DISTINCT folio_nc ORDER BY folio_nc SEPARATOR ', ' ) AS folios_nc
FROM tmp_s13_ncf
GROUP BY uuid_key;
ALTER TABLE tmp_s13_ncs ADD INDEX ( uuid_key(36) );

--    3c. NC vigentes con otra relacion o sin tipo (no se restan).
DROP TEMPORARY TABLE IF EXISTS tmp_s13_nco;
CREATE TEMPORARY TABLE tmp_s13_nco AS
SELECT CONVERT( dc.uuid USING utf8mb4 ) AS uuid_key,
       COUNT( DISTINCT CONVERT( n.folio_factura USING utf8mb4 ) ) AS nc_otra_relacion,
       GROUP_CONCAT( DISTINCT CONCAT( TRIM( n.folio_factura ), '(', COALESCE( NULLIF( TRIM( dc.tipo_relacion_cfdi ), '' ), 'sin tipo' ), ')' )
                     SEPARATOR ', ' ) AS folios_nc_otra
FROM facturas_historico n
JOIN det_complemento_pagos dc
  ON CONVERT( dc.id_empresa USING utf8mb4 )    = CONVERT( n.id_empresa USING utf8mb4 )
 AND CONVERT( dc.folio_factura USING utf8mb4 ) = CONVERT( n.folio_factura USING utf8mb4 )
 AND dc.fecha_factura = n.fecha_factura
WHERE CONVERT( n.id_empresa USING utf8mb4 ) = @emp
  AND n.tipo_comprobante = 'E'
  AND n.estatus = 'T'
  AND COALESCE( dc.uuid, '' ) <> ''
  AND TRIM( COALESCE( dc.tipo_relacion_cfdi, '' ) ) NOT IN ( '01', '03' )
GROUP BY CONVERT( dc.uuid USING utf8mb4 );
ALTER TABLE tmp_s13_nco ADD INDEX ( uuid_key(36) );


-- -----------------------------------------------------------------------------
-- 4. Cargo en CxC por UUID: cargos activos, saldo y abonos activos ligados.
--    Si hay mas de un cargo activo se suman y se marca en "revisar".
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s13_ab;
CREATE TEMPORARY TABLE tmp_s13_ab AS
SELECT a.id_fila_relacionada AS id_cargo,
       COUNT(*) AS abonos_cxc,
       SUM( a.importe_abono ) AS importe_abonos_cxc,
       GROUP_CONCAT( DISTINCT a.origen ORDER BY a.origen SEPARATOR ', ' ) AS origen_abonos
FROM mov_clientes_detalle a
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO'
  AND COALESCE( a.id_fila_relacionada, 0 ) > 0
GROUP BY a.id_fila_relacionada;
ALTER TABLE tmp_s13_ab ADD INDEX ( id_cargo );

-- Abonos activos SIN liga al cargo pero con el UUID de la factura (ver 00, rev. 4).
DROP TEMPORARY TABLE IF EXISTS tmp_s13_absl;
CREATE TEMPORARY TABLE tmp_s13_absl AS
SELECT CONVERT( COALESCE( NULLIF( a.uuid_relacionado, '' ), a.uuid ) USING utf8mb4 ) AS uuid_key,
       COUNT(*) AS abonos_sin_liga
FROM mov_clientes_detalle a
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO'
  AND COALESCE( a.id_fila_relacionada, 0 ) = 0
  AND COALESCE( NULLIF( a.uuid_relacionado, '' ), a.uuid, '' ) <> ''
GROUP BY CONVERT( COALESCE( NULLIF( a.uuid_relacionado, '' ), a.uuid ) USING utf8mb4 );
ALTER TABLE tmp_s13_absl ADD INDEX ( uuid_key(36) );

DROP TEMPORARY TABLE IF EXISTS tmp_s13_car;
CREATE TEMPORARY TABLE tmp_s13_car AS
SELECT CONVERT( c.uuid USING utf8mb4 ) AS uuid_key,
       COUNT(*) AS cargos_activos,
       MIN( c.id_fila ) AS id_cargo,
       GROUP_CONCAT( CAST( c.id_fila AS CHAR ) ORDER BY c.id_fila ) AS id_cargos,
       SUM( c.importe_cargo ) AS importe_cargo,
       SUM( c.saldo_documento ) AS saldo_cxc,
       GROUP_CONCAT( DISTINCT COALESCE( c.estatus, '(NULL)' ) ) AS estatus_cargo,
       SUM( COALESCE( b.abonos_cxc, 0 ) ) AS abonos_cxc,
       SUM( COALESCE( b.importe_abonos_cxc, 0 ) ) AS importe_abonos_cxc,
       GROUP_CONCAT( DISTINCT b.origen_abonos SEPARATOR ', ' ) AS origen_abonos
FROM mov_clientes_detalle c
LEFT JOIN tmp_s13_ab b ON b.id_cargo = c.id_fila
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO'
  AND COALESCE( c.uuid, '' ) <> ''
GROUP BY CONVERT( c.uuid USING utf8mb4 );
ALTER TABLE tmp_s13_car ADD INDEX ( uuid_key(36) );

-- Cargos CANCELADOS del UUID (importa para el 14: clave_movimiento unica).
DROP TEMPORARY TABLE IF EXISTS tmp_s13_carx;
CREATE TEMPORARY TABLE tmp_s13_carx AS
SELECT CONVERT( c.uuid USING utf8mb4 ) AS uuid_key, COUNT(*) AS cargos_cancelados
FROM mov_clientes_detalle c
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND c.estatus = 'CANCELADO'
  AND COALESCE( c.uuid, '' ) <> ''
GROUP BY CONVERT( c.uuid USING utf8mb4 );
ALTER TABLE tmp_s13_carx ADD INDEX ( uuid_key(36) );


-- -----------------------------------------------------------------------------
-- 5. Diagnostico por factura.
--    5a. Datos juntos y saldo calculado (regla_saldo):
--        REP_INSOLUTO_0    la factura tiene REP y el saldo insoluto del ultimo
--                          REP vigente es 0 -> saldo 0 (liquidada; si los pagos
--                          no suman el total, la diferencia fue descuento sin NC)
--        TOTAL_MENOS_PAGOS total - pagos de REP - NC con importe por factura
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s13a;
CREATE TEMPORARY TABLE tmp_s13a AS
SELECT f.uuid_key, f.id_empresa, f.folio_factura, f.folio, f.uuid, f.fecha_factura,
       f.id_cliente, f.rfc_cliente, f.nom_cliente, f.forma_pago, f.dias_credito, f.id_vendedor,
       f.total, f.sumatoria, f.descuentos, f.iva, f.por_cancelar,
       COALESCE( r.pagos_rep, 0 )          AS pagos_rep,
       COALESCE( r.parcialidades, 0 )      AS parcialidades,
       COALESCE( r.ultima_parcialidad, 0 ) AS ultima_parcialidad,
       COALESCE( r.folios_rep, '' )        AS folios_rep,
       r.ultima_fecha_pago,
       r.ultimo_saldo_insoluto + 0         AS ultimo_saldo_insoluto,
       COALESCE( r.pagos_rep_15_17, 0 )    AS pagos_rep_15_17,
       COALESCE( r.rep_por_cancelar, 0 )   AS rep_por_cancelar,
       COALESCE( n.nc_aplicadas, 0 )       AS nc_aplicadas,
       COALESCE( n.num_nc, 0 )             AS num_nc,
       COALESCE( n.nc_sin_importe, 0 )     AS nc_sin_importe,
       COALESCE( n.nc_por_cancelar, 0 )    AS nc_por_cancelar,
       COALESCE( n.folios_nc, '' )         AS folios_nc,
       COALESCE( o.folios_nc_otra, '' )    AS folios_nc_otra,
       IF( r.uuid_key IS NOT NULL AND ABS( r.ultimo_saldo_insoluto ) <= @tol, 1, 0 ) AS rep_insoluto_0,
       IF( @usar_insoluto_rep = 1 AND r.uuid_key IS NOT NULL AND ABS( r.ultimo_saldo_insoluto ) <= @tol,
           'REP_INSOLUTO_0', 'TOTAL_MENOS_PAGOS' ) AS regla_saldo,
       ROUND( f.total - COALESCE( r.pagos_rep, 0 ) - COALESCE( n.nc_aplicadas, 0 ), 2 ) AS total_menos_pagos,
       ROUND( IF( @usar_insoluto_rep = 1 AND r.uuid_key IS NOT NULL AND ABS( r.ultimo_saldo_insoluto ) <= @tol, 0,
                  f.total - COALESCE( r.pagos_rep, 0 ) - COALESCE( n.nc_aplicadas, 0 ) ), 2 ) AS saldo_calculado,
       IF( c.uuid_key IS NULL, 0, 1 )      AS tiene_cargo,
       COALESCE( c.cargos_activos, 0 )     AS cargos_activos,
       c.id_cargo, c.id_cargos, c.importe_cargo, c.saldo_cxc, c.estatus_cargo,
       COALESCE( c.abonos_cxc, 0 )         AS abonos_cxc,
       COALESCE( c.importe_abonos_cxc, 0 ) AS importe_abonos_cxc,
       COALESCE( c.origen_abonos, '' )     AS origen_abonos,
       COALESCE( x.cargos_cancelados, 0 )  AS cargos_cancelados,
       COALESCE( s.abonos_sin_liga, 0 )    AS abonos_sin_liga
FROM tmp_s13_fac f
LEFT JOIN tmp_s13_rep  r ON r.uuid_key = f.uuid_key
LEFT JOIN tmp_s13_ncs  n ON n.uuid_key = f.uuid_key
LEFT JOIN tmp_s13_nco  o ON o.uuid_key = f.uuid_key
LEFT JOIN tmp_s13_car  c ON c.uuid_key = f.uuid_key
LEFT JOIN tmp_s13_carx x ON x.uuid_key = f.uuid_key
LEFT JOIN tmp_s13_absl s ON s.uuid_key = f.uuid_key;

--    5b. Categoria y avisos.
DROP TEMPORARY TABLE IF EXISTS tmp_s13;
CREATE TEMPORARY TABLE tmp_s13 AS
SELECT a.*,
       ROUND( COALESCE( a.saldo_cxc, 0 ) - a.saldo_calculado, 2 ) AS diferencia,
       CASE
         WHEN a.saldo_calculado < -@tol                                   THEN 'SALDO_NEGATIVO'
         WHEN a.nc_sin_importe > 0 AND a.regla_saldo <> 'REP_INSOLUTO_0'  THEN 'NC_SIN_IMPORTE'
         WHEN a.tiene_cargo = 0                                           THEN 'SIN_CARGO'
         WHEN ABS( a.saldo_cxc - a.saldo_calculado ) <= @tol              THEN 'CUADRA'
         WHEN a.abonos_cxc > 0                                            THEN 'DIFERENCIA_CON_ABONOS_CXC'
         WHEN a.saldo_calculado <= @tol                                   THEN 'SALDO_CERO'
         ELSE 'DIFERENCIA_SIN_ABONOS_CXC'
       END AS categoria,
       TRIM( LEADING '; ' FROM CONCAT(
         IF( a.cargos_activos > 1, CONCAT( '; ', a.cargos_activos, ' CARGOS ACTIVOS (', a.id_cargos, ')' ), '' ),
         IF( a.tiene_cargo = 1 AND ABS( a.importe_cargo - a.total ) > @tol, '; IMPORTE DEL CARGO <> TOTAL', '' ),
         IF( a.tiene_cargo = 0 AND a.cargos_cancelados > 0, '; TIENE CARGO CANCELADO', '' ),
         IF( a.abonos_sin_liga > 0, CONCAT( '; ', a.abonos_sin_liga, ' ABONO(S) SIN LIGA AL CARGO' ), '' ),
         IF( a.por_cancelar = 'S', '; FACTURA POR CANCELAR', '' ),
         IF( a.rep_por_cancelar > 0, '; REP POR CANCELAR', '' ),
         IF( a.pagos_rep_15_17 > 0, '; REP CON FORMA 15/17 (POSIBLE NC PAGADA CON REP)', '' ),
         IF( a.nc_sin_importe > 0, '; NC SIN IMPORTE EN VARIAS FACTURAS (NO RESTADA)', '' ),
         IF( a.nc_por_cancelar > 0, '; NC POR CANCELAR', '' ),
         IF( a.folios_nc_otra <> '', CONCAT( '; NC CON OTRA RELACION (NO RESTADA): ', a.folios_nc_otra ), '' ),
         IF( a.rep_insoluto_0 = 1 AND ABS( a.total_menos_pagos ) > @tol,
             CONCAT( '; REP EN 0 CON DIFERENCIA DE ', a.total_menos_pagos, ' (DESCUENTO SIN NC)' ), '' ),
         IF( a.regla_saldo = 'TOTAL_MENOS_PAGOS' AND a.ultimo_saldo_insoluto IS NOT NULL AND a.num_nc = 0
             AND ABS( a.ultimo_saldo_insoluto - a.saldo_calculado ) > @tol,
             CONCAT( '; SALDO INSOLUTO DEL ULTIMO REP = ', a.ultimo_saldo_insoluto ), '' ),
         IF( a.ultima_parcialidad > 0 AND a.parcialidades <> a.ultima_parcialidad,
             '; NUMERO DE PARCIALIDAD NO CONSECUTIVO', '' )
       ) ) AS revisar
FROM tmp_s13a a;


-- =============================================================================
-- RESUMEN POR CATEGORIA (guardar para comparar antes / despues del 14)
--   Para el 14: SIN_CARGO solo con saldo_calculado > 0 crea cargo.
-- =============================================================================
SELECT categoria,
       COUNT(*)                       AS facturas,
       SUM( saldo_calculado > @tol )  AS con_saldo_calculado,
       SUM( revisar <> '' )           AS con_avisos,
       SUM( regla_saldo = 'REP_INSOLUTO_0' ) AS por_rep_insoluto_0,
       SUM( total )                   AS total_facturas,
       SUM( pagos_rep )               AS pagos_rep,
       SUM( nc_aplicadas )            AS nc_aplicadas,
       SUM( saldo_calculado )         AS saldo_calculado,
       SUM( COALESCE( saldo_cxc, 0 ) ) AS saldo_cxc,
       SUM( diferencia )              AS diferencia
FROM tmp_s13
GROUP BY categoria
ORDER BY FIELD( categoria, 'SIN_CARGO', 'DIFERENCIA_SIN_ABONOS_CXC', 'SALDO_CERO',
                'DIFERENCIA_CON_ABONOS_CXC', 'SALDO_NEGATIVO', 'NC_SIN_IMPORTE', 'CUADRA' );


-- =============================================================================
-- DETALLE (exportar a Excel). Primero lo que el 14 cambiaria, al final CUADRA.
-- =============================================================================
SELECT categoria, folio, uuid, fecha_factura, id_cliente, rfc_cliente, nom_cliente,
       total, pagos_rep, parcialidades, folios_rep, nc_aplicadas, num_nc, folios_nc,
       ultimo_saldo_insoluto, regla_saldo, saldo_calculado, id_cargo, importe_cargo, saldo_cxc, estatus_cargo,
       abonos_cxc, importe_abonos_cxc, origen_abonos, diferencia, revisar
FROM tmp_s13
ORDER BY FIELD( categoria, 'SIN_CARGO', 'DIFERENCIA_SIN_ABONOS_CXC', 'SALDO_CERO',
                'DIFERENCIA_CON_ABONOS_CXC', 'SALDO_NEGATIVO', 'NC_SIN_IMPORTE', 'CUADRA' ),
         nom_cliente, fecha_factura, folio;


-- =============================================================================
-- AVISOS: cuantas facturas tienen cada aviso (una factura puede tener varios).
-- =============================================================================
SELECT SUM( revisar LIKE '%CARGOS ACTIVOS%' )                AS varios_cargos_activos,
       SUM( revisar LIKE '%IMPORTE DEL CARGO <> TOTAL%' )    AS importe_cargo_distinto,
       SUM( revisar LIKE '%TIENE CARGO CANCELADO%' )         AS sin_cargo_con_cargo_cancelado,
       SUM( revisar LIKE '%SIN LIGA AL CARGO%' )             AS abonos_sin_liga,
       SUM( revisar LIKE '%FACTURA POR CANCELAR%' )          AS factura_por_cancelar,
       SUM( revisar LIKE '%REP POR CANCELAR%' )              AS rep_por_cancelar,
       SUM( revisar LIKE '%FORMA 15/17%' )                   AS rep_forma_15_17,
       SUM( revisar LIKE '%NC SIN IMPORTE%' )                AS nc_sin_importe,
       SUM( revisar LIKE '%NC POR CANCELAR%' )               AS nc_por_cancelar,
       SUM( revisar LIKE '%NC CON OTRA RELACION%' )          AS nc_otra_relacion,
       SUM( revisar LIKE '%SALDO INSOLUTO DEL ULTIMO REP%' ) AS saldo_insoluto_distinto,
       SUM( revisar LIKE '%DESCUENTO SIN NC%' )              AS rep_0_descuento_sin_nc,
       SUM( revisar LIKE '%PARCIALIDAD NO CONSECUTIVO%' )    AS parcialidad_no_consecutiva
FROM tmp_s13;


-- =============================================================================
-- CARTERA: calculada contra CxC (solo facturas PPD del universo).
-- =============================================================================
SELECT COUNT(*)                                                   AS facturas,
       SUM( IF( saldo_calculado > @tol, saldo_calculado, 0 ) )    AS cartera_calculada,
       SUM( COALESCE( saldo_cxc, 0 ) )                            AS cartera_cxc,
       SUM( IF( saldo_calculado > @tol, saldo_calculado, 0 ) ) - SUM( COALESCE( saldo_cxc, 0 ) ) AS diferencia
FROM tmp_s13;

SELECT id_cliente, MAX( nom_cliente ) AS cliente, MAX( rfc_cliente ) AS rfc,
       COUNT(*) AS facturas,
       SUM( IF( saldo_calculado > @tol, saldo_calculado, 0 ) ) AS saldo_calculado,
       SUM( COALESCE( saldo_cxc, 0 ) ) AS saldo_cxc,
       SUM( categoria <> 'CUADRA' ) AS no_cuadran
FROM tmp_s13
GROUP BY id_cliente
HAVING saldo_calculado > @tol OR saldo_cxc > @tol
ORDER BY saldo_calculado DESC;
