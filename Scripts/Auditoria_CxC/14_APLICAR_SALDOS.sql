-- =============================================================================
-- AUDITORIA CxC - 14 APLICAR SALDOS DE FACTURAS PPD (CORTE DE SALDOS MOEL)
--
-- Aplica el diagnostico del 13 (el calculo es el mismo, copiado aqui). Correr
-- y revisar el 13 antes. Requiere el paso 19 de ModEstructuraBD (tablas
-- cxc_bitacora_ajustes y cxc_historico_sin_rep): entrar una vez al sistema con
-- el exe nuevo; si faltan, el script solo hace la vista previa.
--
-- PARAMETROS (abajo):
--   @fecha_corte        facturas desde esta fecha entran a CxC.
--   @usar_insoluto_rep  1 = si el ultimo REP vigente dice saldo insoluto 0 la
--                       factura queda en 0; 0 = siempre total - pagos - NC.
--   @aplicar            0 = solo vista previa; 1 = aplicar.
--
-- QUE HACE (categoria del 13 -> accion):
--   SIN_CARGO, fecha >= corte, saldo > 0   -> CREAR_CARGO
--       Cargo igual que GenerarCargoCxC (clave FACTURA|uuid, origen FACTURA,
--       importe = total). Si ya hubo pagos (REP, NC o descuento), ademas un
--       ABONO 'PAGO PREVIO A CXC' por total - saldo, sin pago ni complemento,
--       con num_parcialidad = parcialidades de sus REP: el siguiente pago que
--       se capture en Abonos toma la parcialidad siguiente y su REP sale con
--       ImpSaldoAnt = saldo calculado.
--   SIN_CARGO, fecha >= corte, saldo 0     -> nada (pagada; no necesita cargo)
--   SIN_CARGO, fecha < corte               -> HISTORICO_SIN_REP
--       No crea cargo: se guarda en cxc_historico_sin_rep (consulta).
--   SALDO_CERO, DIFERENCIA_SIN_ABONOS_CXC  -> AJUSTAR_SALDO
--       ABONO 'PAGO PREVIO A CXC' por importe_cargo - saldo calculado y el
--       cargo queda con el saldo calculado (LIQUIDADA si es 0, si no PARCIAL).
--   CUADRA                                 -> nada
--   SALDO_NEGATIVO, DIFERENCIA_CON_ABONOS_CXC, NC_SIN_IMPORTE -> solo listar
--
-- POR QUE UN ABONO Y NO SOLO CAMBIAR saldo_documento: en CxC el saldo debe ser
--   importe_cargo - abonos. El estado de cuenta al corte, documentos abiertos y
--   el script 05 lo calculan asi; si solo se cambiara saldo_documento, ahi la
--   factura volveria a salir con el total. El abono ademas guarda la
--   parcialidad para el siguiente REP. Abonos sin id_pago no generan REP.
--
-- NO SE APLICA (se lista con el motivo): varios cargos activos, cargo cancelado
--   con la misma clave, factura por cancelar, sin id_cliente, abonos sin liga
--   al cargo, importe del cargo distinto al total, saldo calculado mayor que el
--   importe del cargo, o el saldo del cargo cambio entre la vista previa y la
--   aplicacion.
--
-- RESPALDO Y REVERSA: cada cargo y abono creado y cada saldo cambiado (con el
--   saldo y estatus anteriores) queda en cxc_bitacora_ajustes con el lote de
--   esta corrida (primer resultado: anotarlo). 14_REVERSA_SALDOS.sql deshace
--   un lote completo.
--
-- Con @aplicar = 1 la transaccion queda ABIERTA: revisar el resultado final y
-- ejecutar a mano COMMIT o ROLLBACK. Repetible: lo aplicado queda en CUADRA.
-- Ejecutar TODO el script de una vez (tablas TEMPORARY de la sesion).
-- MariaDB 5.5 y 10.x: sin CTE ni funciones de ventana; una tabla TEMPORARY se
-- usa una sola vez por consulta; nada de DDL dentro de la transaccion.
-- Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar: SET @rfc := 'XIA190128J61';
SET @rfc               := 'MOEL950228RS9';
SET @fecha_corte       := '2026-09-01';   -- AAAA-MM-DD (confirmar con la contadora)
SET @usar_insoluto_rep := 1;
SET @aplicar           := 0;

SET @tol     := 0.01;
SET @corte   := STR_TO_DATE( @fecha_corte, '%Y-%m-%d' );
SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @lote    := CONVERT( CONCAT( 'SALDOS14-', DATE_FORMAT( NOW(), '%Y%m%d-%H%i%s' ) ) USING utf8mb4 );
SET @obs     := CONVERT( CONCAT( 'CORTE DE SALDOS ', @lote, ' (script 14)' ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT14 ', CURRENT_USER() ), 30 );

SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @tablas   := ( SELECT COUNT(*) FROM information_schema.TABLES
                   WHERE TABLE_SCHEMA = DATABASE()
                     AND TABLE_NAME IN ( 'cxc_bitacora_ajustes', 'cxc_historico_sin_rep' ) );
SET @aplicar  := IF( @aplicar = 1 AND @empresas = 1 AND @tablas = 2 AND @corte IS NOT NULL, 1, 0 );

SELECT @lote AS lote, @emp AS empresa, @corte AS fecha_corte, @usar_insoluto_rep AS usar_insoluto_rep,
       IF( @empresas = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc ***' ) AS revision_empresa,
       IF( @tablas = 2, 'OK', '*** FALTA EL PASO 19 DE ModEstructuraBD: ENTRAR AL SISTEMA CON EL EXE NUEVO ***' ) AS revision_tablas,
       IF( @corte IS NULL, '*** @fecha_corte INVALIDA (AAAA-MM-DD) ***', 'OK' ) AS revision_fecha,
       IF( @aplicar = 1, 'SE APLICARA', 'SOLO VISTA PREVIA' ) AS modo;


-- -----------------------------------------------------------------------------
-- PASO 0. Columnas que usa el script. Si alguna sale FALTA, no continuar.
-- -----------------------------------------------------------------------------
SELECT e.tabla, e.columna,
       IF( c.COLUMN_NAME IS NULL, 'FALTA', 'ok' ) AS existe
FROM (
          SELECT 'det_complemento_pagos' tabla, 'importe_pago' columna
UNION ALL SELECT 'det_complemento_pagos', 'num_parcialidad'
UNION ALL SELECT 'det_complemento_pagos', 'saldo_insoluto'
UNION ALL SELECT 'det_complemento_pagos', 'fecha_pago'
UNION ALL SELECT 'det_complemento_pagos', 'forma_pago'
UNION ALL SELECT 'det_complemento_pagos', 'importe_aplicado_cxc'
UNION ALL SELECT 'det_complemento_pagos', 'tipo_relacion_cfdi'
UNION ALL SELECT 'facturas_historico',    'tipo_cfdi'
UNION ALL SELECT 'facturas_historico',    'metodo_pago'
UNION ALL SELECT 'facturas_historico',    'por_cancelar'
UNION ALL SELECT 'mov_clientes_detalle',  'saldo_documento'
UNION ALL SELECT 'mov_clientes_detalle',  'id_fila_relacionada'
UNION ALL SELECT 'mov_clientes_detalle',  'uuid_relacionado'
UNION ALL SELECT 'mov_clientes_detalle',  'num_parcialidad'
UNION ALL SELECT 'mov_clientes_detalle',  'observaciones'
) e
LEFT JOIN information_schema.COLUMNS c
       ON c.TABLE_SCHEMA = DATABASE() AND c.TABLE_NAME = e.tabla AND c.COLUMN_NAME = e.columna
ORDER BY existe, e.tabla, e.columna;


-- -----------------------------------------------------------------------------
-- 1. Facturas del universo.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s14_fac;
CREATE TEMPORARY TABLE tmp_s14_fac AS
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
ALTER TABLE tmp_s14_fac ADD INDEX ( uuid_key(36) );

-- UUID repetido en facturas_historico (no deberia pasar): se reporta.
SELECT '1. Facturas PPD vigentes' AS revision, COUNT(*) AS facturas,
       COUNT( DISTINCT uuid_key ) AS uuids_distintos, SUM( total ) AS importe
FROM tmp_s14_fac;


-- -----------------------------------------------------------------------------
-- 2. Pagos de REP vigentes por UUID de factura.
--    ultimo_saldo_insoluto: el del REP mas reciente (para comparar).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s14_rep;
CREATE TEMPORARY TABLE tmp_s14_rep AS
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
ALTER TABLE tmp_s14_rep ADD INDEX ( uuid_key(36) );


-- -----------------------------------------------------------------------------
-- 3. NC vigentes por UUID de factura.
--    3a. Datos por NC: total, suma de importes por renglon y facturas distintas.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s14_nc;
CREATE TEMPORARY TABLE tmp_s14_nc AS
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
ALTER TABLE tmp_s14_nc ADD INDEX ( folio_key(10), fecha_factura );

--    3b. Importe de cada NC por factura (reglas a, b, c del encabezado).
DROP TEMPORARY TABLE IF EXISTS tmp_s14_ncf;
CREATE TEMPORARY TABLE tmp_s14_ncf AS
SELECT CONVERT( dc.uuid USING utf8mb4 ) AS uuid_key,
       x.folio_key AS folio_nc,
       CASE WHEN x.aplicado_renglones > 0     THEN SUM( COALESCE( dc.importe_aplicado_cxc, 0 ) )
            WHEN x.facturas_relacionadas = 1  THEN x.total_nc
            ELSE NULL END AS importe_nc,
       x.por_cancelar
FROM det_complemento_pagos dc
JOIN tmp_s14_nc x
  ON x.folio_key = CONVERT( dc.folio_factura USING utf8mb4 )
 AND x.fecha_factura = dc.fecha_factura
WHERE CONVERT( dc.id_empresa USING utf8mb4 ) = @emp
  AND COALESCE( dc.uuid, '' ) <> ''
  AND TRIM( COALESCE( dc.tipo_relacion_cfdi, '' ) ) IN ( '01', '03' )
GROUP BY CONVERT( dc.uuid USING utf8mb4 ), x.folio_key, x.fecha_factura,
         x.aplicado_renglones, x.facturas_relacionadas, x.total_nc, x.por_cancelar;

DROP TEMPORARY TABLE IF EXISTS tmp_s14_ncs;
CREATE TEMPORARY TABLE tmp_s14_ncs AS
SELECT uuid_key,
       SUM( COALESCE( importe_nc, 0 ) ) AS nc_aplicadas,
       COUNT(*) AS num_nc,
       SUM( importe_nc IS NULL ) AS nc_sin_importe,
       SUM( por_cancelar = 'S' ) AS nc_por_cancelar,
       GROUP_CONCAT( DISTINCT folio_nc ORDER BY folio_nc SEPARATOR ', ' ) AS folios_nc
FROM tmp_s14_ncf
GROUP BY uuid_key;
ALTER TABLE tmp_s14_ncs ADD INDEX ( uuid_key(36) );

--    3c. NC vigentes con otra relacion o sin tipo (no se restan).
DROP TEMPORARY TABLE IF EXISTS tmp_s14_nco;
CREATE TEMPORARY TABLE tmp_s14_nco AS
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
ALTER TABLE tmp_s14_nco ADD INDEX ( uuid_key(36) );


-- -----------------------------------------------------------------------------
-- 4. Cargo en CxC por UUID: cargos activos, saldo y abonos activos ligados.
--    Si hay mas de un cargo activo se suman y se marca en "revisar".
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s14_ab;
CREATE TEMPORARY TABLE tmp_s14_ab AS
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
ALTER TABLE tmp_s14_ab ADD INDEX ( id_cargo );

-- Abonos activos SIN liga al cargo pero con el UUID de la factura (ver 00, rev. 4).
DROP TEMPORARY TABLE IF EXISTS tmp_s14_absl;
CREATE TEMPORARY TABLE tmp_s14_absl AS
SELECT CONVERT( COALESCE( NULLIF( a.uuid_relacionado, '' ), a.uuid ) USING utf8mb4 ) AS uuid_key,
       COUNT(*) AS abonos_sin_liga
FROM mov_clientes_detalle a
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO'
  AND COALESCE( a.id_fila_relacionada, 0 ) = 0
  AND COALESCE( NULLIF( a.uuid_relacionado, '' ), a.uuid, '' ) <> ''
GROUP BY CONVERT( COALESCE( NULLIF( a.uuid_relacionado, '' ), a.uuid ) USING utf8mb4 );
ALTER TABLE tmp_s14_absl ADD INDEX ( uuid_key(36) );

DROP TEMPORARY TABLE IF EXISTS tmp_s14_car;
CREATE TEMPORARY TABLE tmp_s14_car AS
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
LEFT JOIN tmp_s14_ab b ON b.id_cargo = c.id_fila
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO'
  AND COALESCE( c.uuid, '' ) <> ''
GROUP BY CONVERT( c.uuid USING utf8mb4 );
ALTER TABLE tmp_s14_car ADD INDEX ( uuid_key(36) );

-- Cargos CANCELADOS del UUID (importa para el 14: clave_movimiento unica).
DROP TEMPORARY TABLE IF EXISTS tmp_s14_carx;
CREATE TEMPORARY TABLE tmp_s14_carx AS
SELECT CONVERT( c.uuid USING utf8mb4 ) AS uuid_key, COUNT(*) AS cargos_cancelados
FROM mov_clientes_detalle c
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND c.estatus = 'CANCELADO'
  AND COALESCE( c.uuid, '' ) <> ''
GROUP BY CONVERT( c.uuid USING utf8mb4 );
ALTER TABLE tmp_s14_carx ADD INDEX ( uuid_key(36) );


-- -----------------------------------------------------------------------------
-- 5. Diagnostico por factura.
--    5a. Datos juntos y saldo calculado (regla_saldo):
--        REP_INSOLUTO_0    la factura tiene REP y el saldo insoluto del ultimo
--                          REP vigente es 0 -> saldo 0 (liquidada; si los pagos
--                          no suman el total, la diferencia fue descuento sin NC)
--        TOTAL_MENOS_PAGOS total - pagos de REP - NC con importe por factura
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s14a;
CREATE TEMPORARY TABLE tmp_s14a AS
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
FROM tmp_s14_fac f
LEFT JOIN tmp_s14_rep  r ON r.uuid_key = f.uuid_key
LEFT JOIN tmp_s14_ncs  n ON n.uuid_key = f.uuid_key
LEFT JOIN tmp_s14_nco  o ON o.uuid_key = f.uuid_key
LEFT JOIN tmp_s14_car  c ON c.uuid_key = f.uuid_key
LEFT JOIN tmp_s14_carx x ON x.uuid_key = f.uuid_key
LEFT JOIN tmp_s14_absl s ON s.uuid_key = f.uuid_key;

--    5b. Categoria y avisos.
DROP TEMPORARY TABLE IF EXISTS tmp_s14;
CREATE TEMPORARY TABLE tmp_s14 AS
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
FROM tmp_s14a a;


-- -----------------------------------------------------------------------------
-- 6. Accion por factura.
--    6a. Motivos para NO aplicar.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s14b;
CREATE TEMPORARY TABLE tmp_s14b AS
SELECT t.*,
       TRIM( LEADING '; ' FROM CONCAT(
         IF( t.categoria = 'SIN_CARGO' AND t.cargos_cancelados > 0,
             '; TIENE CARGO CANCELADO (CLAVE FACTURA|UUID OCUPADA)', '' ),
         IF( t.categoria = 'SIN_CARGO' AND COALESCE( TRIM( t.id_cliente ), '' ) = '', '; SIN id_cliente', '' ),
         IF( t.categoria IN ( 'SALDO_CERO', 'DIFERENCIA_SIN_ABONOS_CXC' ) AND t.cargos_activos > 1,
             '; VARIOS CARGOS ACTIVOS', '' ),
         IF( t.categoria IN ( 'SALDO_CERO', 'DIFERENCIA_SIN_ABONOS_CXC' ) AND t.saldo_calculado > t.importe_cargo + @tol,
             '; SALDO CALCULADO MAYOR QUE EL IMPORTE DEL CARGO', '' ),
         IF( t.categoria IN ( 'SALDO_CERO', 'DIFERENCIA_SIN_ABONOS_CXC' ) AND ABS( t.importe_cargo - t.total ) > @tol,
             '; IMPORTE DEL CARGO DISTINTO AL TOTAL DE LA FACTURA', '' ),
         IF( t.por_cancelar = 'S', '; FACTURA POR CANCELAR', '' ),
         IF( t.abonos_sin_liga > 0, '; ABONOS SIN LIGA AL CARGO (VER 00 REV. 4 Y 04)', '' )
       ) ) AS motivo_no_aplica
FROM tmp_s14 t;

--    6b. Accion, saldo nuevo e importe del abono de pagos previos.
DROP TEMPORARY TABLE IF EXISTS tmp_s14c;
CREATE TEMPORARY TABLE tmp_s14c AS
SELECT b.*,
       CASE
         WHEN b.categoria = 'SIN_CARGO' AND b.fecha_factura < @corte          THEN 'HISTORICO_SIN_REP'
         WHEN b.categoria = 'SIN_CARGO' AND b.saldo_calculado <= @tol         THEN 'NADA'
         WHEN b.categoria IN ( 'SIN_CARGO', 'SALDO_CERO', 'DIFERENCIA_SIN_ABONOS_CXC' )
              AND b.motivo_no_aplica <> ''                                     THEN 'NO SE APLICA'
         WHEN b.categoria = 'SIN_CARGO'                                        THEN 'CREAR_CARGO'
         WHEN b.categoria IN ( 'SALDO_CERO', 'DIFERENCIA_SIN_ABONOS_CXC' )     THEN 'AJUSTAR_SALDO'
         WHEN b.categoria = 'CUADRA'                                           THEN 'NADA'
         ELSE 'SOLO LISTAR'
       END AS accion,
       IF( ABS( b.saldo_calculado ) <= @tol, 0, b.saldo_calculado ) AS saldo_nuevo,
       ROUND( IF( b.categoria = 'SIN_CARGO', b.total, COALESCE( b.importe_cargo, 0 ) )
              - IF( ABS( b.saldo_calculado ) <= @tol, 0, b.saldo_calculado ), 2 ) AS importe_previo,
       CASE
         WHEN ABS( b.saldo_calculado ) <= @tol THEN 'LIQUIDADA'
         WHEN IF( b.categoria = 'SIN_CARGO', b.total, COALESCE( b.importe_cargo, 0 ) ) - b.saldo_calculado > @tol
              THEN 'PARCIAL'
         ELSE 'PENDIENTE'
       END AS estatus_nuevo,
       GREATEST( b.parcialidades, b.ultima_parcialidad ) AS parcialidades_previas
FROM tmp_s14b b;
ALTER TABLE tmp_s14c ADD INDEX ( uuid_key(36) );


-- =============================================================================
-- VISTA PREVIA
-- =============================================================================
SELECT categoria, accion, COUNT(*) AS facturas,
       SUM( total ) AS total, SUM( saldo_calculado ) AS saldo_calculado,
       SUM( COALESCE( saldo_cxc, 0 ) ) AS saldo_cxc, SUM( IF( accion IN ( 'CREAR_CARGO', 'AJUSTAR_SALDO' ), importe_previo, 0 ) ) AS abono_pagos_previos
FROM tmp_s14c
GROUP BY categoria, accion
ORDER BY FIELD( accion, 'CREAR_CARGO', 'AJUSTAR_SALDO', 'HISTORICO_SIN_REP', 'NO SE APLICA', 'SOLO LISTAR', 'NADA' ),
         categoria;

-- Lo que se aplica (CREAR_CARGO / AJUSTAR_SALDO) y lo que va al historico.
SELECT accion, categoria, folio, uuid, fecha_factura, id_cliente, nom_cliente, total,
       pagos_rep, parcialidades_previas, nc_aplicadas, regla_saldo, saldo_calculado,
       id_cargo, importe_cargo, saldo_cxc, importe_previo AS abono_pagos_previos,
       saldo_nuevo, estatus_nuevo, revisar
FROM tmp_s14c
WHERE accion IN ( 'CREAR_CARGO', 'AJUSTAR_SALDO', 'HISTORICO_SIN_REP' )
ORDER BY FIELD( accion, 'CREAR_CARGO', 'AJUSTAR_SALDO', 'HISTORICO_SIN_REP' ), nom_cliente, fecha_factura, folio;

-- No se aplica (con motivo) y solo listar (SALDO_NEGATIVO, CON ABONOS, NC SIN IMPORTE).
SELECT accion, categoria, IF( accion = 'NO SE APLICA', motivo_no_aplica, '' ) AS motivo,
       folio, uuid, fecha_factura, id_cliente, nom_cliente, total, pagos_rep, nc_aplicadas,
       saldo_calculado, id_cargo, saldo_cxc, abonos_cxc, importe_abonos_cxc, diferencia, revisar
FROM tmp_s14c
WHERE accion IN ( 'NO SE APLICA', 'SOLO LISTAR' )
ORDER BY accion, categoria, nom_cliente, fecha_factura, folio;

-- Facturas >= corte cuyo saldo cambia segun @usar_insoluto_rep (ultimo REP con
-- insoluto 0 pero total - pagos - NC distinto de 0).
SELECT @usar_insoluto_rep AS usar_insoluto_rep_actual,
       COUNT(*) AS facturas_que_cambian,
       SUM( total_menos_pagos > @tol )  AS quedan_con_saldo_si_es_0,
       SUM( total_menos_pagos < -@tol ) AS quedan_negativas_si_es_0,
       SUM( total_menos_pagos )         AS diferencia_de_saldo
FROM tmp_s14c
WHERE fecha_factura >= @corte
  AND rep_insoluto_0 = 1
  AND ABS( total_menos_pagos ) > @tol;


-- =============================================================================
-- 7. APLICAR (solo con @aplicar = 1). Sin DDL desde aqui.
-- =============================================================================
START TRANSACTION;

-- 7a. Cargos nuevos.
INSERT INTO mov_clientes_detalle
       ( clave_movimiento, id_empresa, id_cliente, rfc_cliente, nombre_cliente, folio_factura, uuid,
         fecha_factura, forma_pago, dias_credito, id_vendedor, fecha_movimiento, tipo_movimiento,
         origen, concepto, fecha_vencimiento, importe_cargo, importe_abono, saldo_documento,
         subtotal, descuento, iva, total, estatus, observaciones )
SELECT CONCAT( 'FACTURA|', t.uuid ), t.id_empresa, t.id_cliente, t.rfc_cliente, t.nom_cliente, t.folio_factura, t.uuid,
       t.fecha_factura, t.forma_pago, COALESCE( t.dias_credito, 0 ), t.id_vendedor, t.fecha_factura, 'CARGO',
       'FACTURA', CONCAT( 'FACTURA ', t.folio ),
       DATE_ADD( t.fecha_factura, INTERVAL COALESCE( t.dias_credito, 0 ) DAY ),
       t.total, 0, t.saldo_nuevo,
       t.sumatoria, t.descuentos, t.iva, t.total, t.estatus_nuevo, @obs
FROM tmp_s14c t
WHERE @aplicar = 1
  AND t.accion = 'CREAR_CARGO'
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_detalle d
                   WHERE CONVERT( d.clave_movimiento USING utf8mb4 ) = CONVERT( CONCAT( 'FACTURA|', t.uuid ) USING utf8mb4 ) );
SELECT ROW_COUNT() AS cargos_creados;

INSERT INTO cxc_bitacora_ajustes
       ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, folio_factura, uuid, categoria,
         importe, saldo_anterior, estatus_anterior, saldo_nuevo, estatus_nuevo, usuario, observacion )
SELECT d.id_empresa, @lote, NOW(), 'SCRIPT 14', 'CARGO_CREADO', d.id_fila, d.id_fila, d.folio_factura, d.uuid,
       'SIN_CARGO', d.importe_cargo, NULL, NULL, d.saldo_documento, d.estatus, @usuario,
       CONCAT( 'corte ', @corte, ', usar_insoluto_rep ', @usar_insoluto_rep )
FROM mov_clientes_detalle d
WHERE @aplicar = 1
  AND CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.tipo_movimiento = 'CARGO'
  AND CONVERT( d.observaciones USING utf8mb4 ) = @obs;

-- 7b. Cargos existentes: respaldo (saldo y estatus anteriores) y luego el cambio.
--     Solo si el saldo no cambio desde la vista previa.
INSERT INTO cxc_bitacora_ajustes
       ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, folio_factura, uuid, categoria,
         importe, saldo_anterior, estatus_anterior, saldo_nuevo, estatus_nuevo, usuario, observacion )
SELECT c.id_empresa, @lote, NOW(), 'SCRIPT 14', 'CARGO_ACTUALIZADO', c.id_fila, c.id_fila, c.folio_factura, c.uuid,
       t.categoria, t.importe_previo, c.saldo_documento, c.estatus, t.saldo_nuevo, t.estatus_nuevo, @usuario,
       CONCAT( 'corte ', @corte, ', usar_insoluto_rep ', @usar_insoluto_rep )
FROM tmp_s14c t
JOIN mov_clientes_detalle c ON c.id_fila = t.id_cargo
WHERE @aplicar = 1
  AND t.accion = 'AJUSTAR_SALDO'
  AND c.tipo_movimiento = 'CARGO'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO'
  AND ABS( c.saldo_documento - t.saldo_cxc ) < 0.005;

UPDATE mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
SET c.saldo_documento = b.saldo_nuevo,
    c.estatus         = b.estatus_nuevo
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote
  AND b.accion = 'CARGO_ACTUALIZADO'
  AND c.tipo_movimiento = 'CARGO';
SELECT ROW_COUNT() AS cargos_ajustados;

-- 7c. Abono de pagos previos (REP / NC / descuento), sin pago ni complemento.
INSERT INTO mov_clientes_detalle
       ( clave_movimiento, id_empresa, id_cliente, rfc_cliente, nombre_cliente, folio_factura, uuid,
         fecha_factura, forma_pago, dias_credito, id_vendedor, fecha_movimiento, tipo_movimiento,
         origen, concepto, fecha_vencimiento, importe_cargo, importe_abono, saldo_documento,
         id_pago, id_fila_relacionada, uuid_relacionado, num_parcialidad, estatus,
         subtotal, descuento, iva, total, observaciones )
SELECT CONCAT( 'SALDOPREVIO|', c.id_fila ), c.id_empresa, c.id_cliente, c.rfc_cliente, c.nombre_cliente,
       c.folio_factura, c.uuid, c.fecha_factura, c.forma_pago, c.dias_credito, c.id_vendedor,
       COALESCE( t.ultima_fecha_pago, t.fecha_factura ), 'ABONO', 'PAGO PREVIO A CXC',
       CONCAT( 'PAGOS PREVIOS A CXC (REP/NC) FACTURA ', t.folio ),
       c.fecha_vencimiento, 0, t.importe_previo, t.saldo_nuevo,
       NULL, c.id_fila, c.uuid, t.parcialidades_previas, IF( t.saldo_nuevo = 0, 'LIQUIDADA', 'PARCIAL' ),
       0, 0, 0, 0, @obs
FROM tmp_s14c t
JOIN cxc_bitacora_ajustes b
  ON CONVERT( b.lote USING utf8mb4 ) = @lote
 AND b.accion IN ( 'CARGO_CREADO', 'CARGO_ACTUALIZADO' )
 AND CONVERT( b.uuid USING utf8mb4 ) = t.uuid_key
JOIN mov_clientes_detalle c ON c.id_fila = b.id_fila
WHERE @aplicar = 1
  AND t.accion IN ( 'CREAR_CARGO', 'AJUSTAR_SALDO' )
  AND t.importe_previo > @tol
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_detalle d
                   WHERE CONVERT( d.clave_movimiento USING utf8mb4 ) = CONVERT( CONCAT( 'SALDOPREVIO|', c.id_fila ) USING utf8mb4 ) );
SELECT ROW_COUNT() AS abonos_pagos_previos;

INSERT INTO cxc_bitacora_ajustes
       ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, folio_factura, uuid, categoria,
         importe, saldo_anterior, estatus_anterior, saldo_nuevo, estatus_nuevo, usuario, observacion )
SELECT a.id_empresa, @lote, NOW(), 'SCRIPT 14', 'ABONO_CREADO', a.id_fila, a.id_fila_relacionada,
       a.folio_factura, a.uuid, NULL, a.importe_abono, NULL, NULL, a.saldo_documento, a.estatus, @usuario,
       CONCAT( 'parcialidad previa ', a.num_parcialidad )
FROM mov_clientes_detalle a
WHERE @aplicar = 1
  AND CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND CONVERT( a.observaciones USING utf8mb4 ) = @obs;

-- 7d. Facturas anteriores al corte sin cargo: solo consulta. Si ya estaba (otra
--     corrida) se actualiza, salvo que ya se haya agregado a CxC.
INSERT INTO cxc_historico_sin_rep
       ( id_empresa, folio_factura, uuid, fecha_factura, id_cliente, rfc_cliente, nom_cliente,
         total, pagos_rep, nc_aplicadas, saldo_calculado, parcialidades, fecha_corte, lote, fecha_registro )
SELECT t.id_empresa, t.folio, t.uuid, t.fecha_factura, t.id_cliente, t.rfc_cliente, t.nom_cliente,
       t.total, t.pagos_rep, t.nc_aplicadas, t.saldo_nuevo, t.parcialidades_previas, @corte, @lote, NOW()
FROM tmp_s14c t
WHERE @aplicar = 1
  AND t.accion = 'HISTORICO_SIN_REP'
ON DUPLICATE KEY UPDATE
  cxc_historico_sin_rep.pagos_rep       = IF( cxc_historico_sin_rep.id_cargo_cxc IS NULL, VALUES( pagos_rep ),       cxc_historico_sin_rep.pagos_rep ),
  cxc_historico_sin_rep.nc_aplicadas    = IF( cxc_historico_sin_rep.id_cargo_cxc IS NULL, VALUES( nc_aplicadas ),    cxc_historico_sin_rep.nc_aplicadas ),
  cxc_historico_sin_rep.saldo_calculado = IF( cxc_historico_sin_rep.id_cargo_cxc IS NULL, VALUES( saldo_calculado ), cxc_historico_sin_rep.saldo_calculado ),
  cxc_historico_sin_rep.parcialidades   = IF( cxc_historico_sin_rep.id_cargo_cxc IS NULL, VALUES( parcialidades ),   cxc_historico_sin_rep.parcialidades ),
  cxc_historico_sin_rep.fecha_corte     = IF( cxc_historico_sin_rep.id_cargo_cxc IS NULL, VALUES( fecha_corte ),     cxc_historico_sin_rep.fecha_corte ),
  cxc_historico_sin_rep.lote            = IF( cxc_historico_sin_rep.id_cargo_cxc IS NULL, VALUES( lote ),            cxc_historico_sin_rep.lote ),
  cxc_historico_sin_rep.fecha_registro  = IF( cxc_historico_sin_rep.id_cargo_cxc IS NULL, VALUES( fecha_registro ),  cxc_historico_sin_rep.fecha_registro );
SELECT ROW_COUNT() AS historico_insertados_o_actualizados;


-- -----------------------------------------------------------------------------
-- 7e. Reconstruir el maestro.
-- -----------------------------------------------------------------------------
-- >>> RECONSTRUIR MAESTRO (inicio del bloque) ---------------------------------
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
-- <<< RECONSTRUIR MAESTRO (fin del bloque) ------------------------------------


-- =============================================================================
-- 8. RESULTADO Y CONTEO FINAL
-- =============================================================================
-- Lo que se hizo en este lote.
SELECT @lote AS lote, accion, COUNT(*) AS movimientos, SUM( importe ) AS importe,
       SUM( saldo_anterior ) AS saldo_anterior, SUM( saldo_nuevo ) AS saldo_nuevo
FROM cxc_bitacora_ajustes
WHERE CONVERT( lote USING utf8mb4 ) = @lote
GROUP BY accion;

-- Por categoria: facturas previstas y facturas aplicadas.
SELECT t.categoria, t.accion, COUNT(*) AS facturas,
       SUM( a.uuid_key IS NOT NULL ) AS aplicadas,
       SUM( t.accion IN ( 'CREAR_CARGO', 'AJUSTAR_SALDO' ) AND a.uuid_key IS NULL ) AS previstas_no_aplicadas
FROM tmp_s14c t
LEFT JOIN ( SELECT DISTINCT CONVERT( uuid USING utf8mb4 ) AS uuid_key
            FROM cxc_bitacora_ajustes
            WHERE CONVERT( lote USING utf8mb4 ) = @lote
              AND accion IN ( 'CARGO_CREADO', 'CARGO_ACTUALIZADO' ) ) a
       ON a.uuid_key = t.uuid_key
GROUP BY t.categoria, t.accion
ORDER BY FIELD( t.accion, 'CREAR_CARGO', 'AJUSTAR_SALDO', 'HISTORICO_SIN_REP', 'NO SE APLICA', 'SOLO LISTAR', 'NADA' ),
         t.categoria;

-- Facturas >= corte que cambian segun @usar_insoluto_rep (repetido aqui para el reporte).
SELECT @usar_insoluto_rep AS usar_insoluto_rep, @corte AS fecha_corte,
       COUNT(*) AS facturas_que_cambian_segun_el_parametro,
       SUM( total_menos_pagos ) AS diferencia_de_saldo
FROM tmp_s14c
WHERE fecha_factura >= @corte
  AND rep_insoluto_0 = 1
  AND ABS( total_menos_pagos ) > @tol;

-- Verificacion: cargos del lote con saldo <> importe_cargo - abonos activos (debe salir 0).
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

-- Con @aplicar = 1: revisar y ejecutar a mano UNO de los dos (anotar el lote):
--   COMMIT;
--   ROLLBACK;
