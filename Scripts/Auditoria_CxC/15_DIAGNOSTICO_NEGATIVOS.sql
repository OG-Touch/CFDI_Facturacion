-- =============================================================================
-- AUDITORIA CxC - 15 DIAGNOSTICO DE FACTURAS CON SALDO NEGATIVO (SOLO LECTURA)
--
-- Facturas PPD vigentes con total - pagos de REP - NC < 0 (las SALDO_NEGATIVO
-- del 13 con @usar_insoluto_rep = 0). Busca por que se pago de mas:
--   RENGLON_REPETIDO          la factura aparece mas de una vez en el MISMO REP
--   PARCIALIDAD_REPETIDA      el mismo numero de parcialidad en dos o mas REP
--                             vigentes (UUID distintos)
--   MISMO_PAGO_EN_VARIOS_REP  misma fecha de pago e importe en dos o mas REP
--                             vigentes (REP rehecho sin cancelar el anterior)
--   SALDO_ANTERIOR_REPETIDO   dos o mas REP vigentes parten del mismo saldo
--                             anterior (otra senal de REP duplicado)
--   NC_DESPUES_DE_PAGADA      los REP no pasan del total; lo que sobra es NC
--                             (NC sobre factura ya pagada, o NC pagada con REP
--                             forma 15/17)
--   PAGOS_MAYORES_SIN_DUPLICADO  los REP pasan del total y no se encontro
--                             duplicado: revisar a mano
-- importe_duplicado: lo que sobra por REP con la misma fecha de pago e
-- importe (o renglones repetidos). saldo_sin_duplicado = saldo quitando ese
-- importe; duplicado_explica_saldo = SI si coincide con el saldo insoluto del
-- ultimo REP (o con 0 si no lo hay): quitar el REP duplicado lo resuelve.
--
-- Tambien se listan todos los renglones de REP de esas facturas (resultado 3)
-- para revisarlas una por una.
--
-- Solo crea tablas TEMPORARY. Ejecutar TODO el script de una vez.
-- MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar: SET @rfc := 'XIA190128J61';
SET @rfc := 'MOEL950228RS9';
SET @tol := 0.01;
SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SELECT @emp AS empresa, CURDATE() AS fecha_diagnostico;
SELECT COUNT(*) AS empresas_con_ese_rfc,
       IF( COUNT(*) = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc. NO CONTINUAR ***' ) AS revision_empresa
FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc;


-- -----------------------------------------------------------------------------
-- 1. Facturas del universo.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_n15_fac;
CREATE TEMPORARY TABLE tmp_n15_fac AS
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
ALTER TABLE tmp_n15_fac ADD INDEX ( uuid_key(36) );

-- UUID repetido en facturas_historico (no deberia pasar): se reporta.
SELECT '1. Facturas PPD vigentes' AS revision, COUNT(*) AS facturas,
       COUNT( DISTINCT uuid_key ) AS uuids_distintos, SUM( total ) AS importe
FROM tmp_n15_fac;


-- -----------------------------------------------------------------------------
-- 2. Pagos de REP vigentes por UUID de factura.
--    ultimo_saldo_insoluto: el del REP mas reciente (para comparar).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_n15_rep;
CREATE TEMPORARY TABLE tmp_n15_rep AS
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
ALTER TABLE tmp_n15_rep ADD INDEX ( uuid_key(36) );


-- -----------------------------------------------------------------------------
-- 3. NC vigentes por UUID de factura.
--    3a. Datos por NC: total, suma de importes por renglon y facturas distintas.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_n15_nc;
CREATE TEMPORARY TABLE tmp_n15_nc AS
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
ALTER TABLE tmp_n15_nc ADD INDEX ( folio_key(10), fecha_factura );

--    3b. Importe de cada NC por factura (reglas a, b, c del encabezado).
DROP TEMPORARY TABLE IF EXISTS tmp_n15_ncf;
CREATE TEMPORARY TABLE tmp_n15_ncf AS
SELECT CONVERT( dc.uuid USING utf8mb4 ) AS uuid_key,
       x.folio_key AS folio_nc,
       CASE WHEN x.aplicado_renglones > 0     THEN SUM( COALESCE( dc.importe_aplicado_cxc, 0 ) )
            WHEN x.facturas_relacionadas = 1  THEN x.total_nc
            ELSE NULL END AS importe_nc,
       x.por_cancelar
FROM det_complemento_pagos dc
JOIN tmp_n15_nc x
  ON x.folio_key = CONVERT( dc.folio_factura USING utf8mb4 )
 AND x.fecha_factura = dc.fecha_factura
WHERE CONVERT( dc.id_empresa USING utf8mb4 ) = @emp
  AND COALESCE( dc.uuid, '' ) <> ''
  AND TRIM( COALESCE( dc.tipo_relacion_cfdi, '' ) ) IN ( '01', '03' )
GROUP BY CONVERT( dc.uuid USING utf8mb4 ), x.folio_key, x.fecha_factura,
         x.aplicado_renglones, x.facturas_relacionadas, x.total_nc, x.por_cancelar;

DROP TEMPORARY TABLE IF EXISTS tmp_n15_ncs;
CREATE TEMPORARY TABLE tmp_n15_ncs AS
SELECT uuid_key,
       SUM( COALESCE( importe_nc, 0 ) ) AS nc_aplicadas,
       COUNT(*) AS num_nc,
       SUM( importe_nc IS NULL ) AS nc_sin_importe,
       SUM( por_cancelar = 'S' ) AS nc_por_cancelar,
       GROUP_CONCAT( DISTINCT folio_nc ORDER BY folio_nc SEPARATOR ', ' ) AS folios_nc
FROM tmp_n15_ncf
GROUP BY uuid_key;
ALTER TABLE tmp_n15_ncs ADD INDEX ( uuid_key(36) );

--    3c. NC vigentes con otra relacion o sin tipo (no se restan).
DROP TEMPORARY TABLE IF EXISTS tmp_n15_nco;
CREATE TEMPORARY TABLE tmp_n15_nco AS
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
ALTER TABLE tmp_n15_nco ADD INDEX ( uuid_key(36) );




-- -----------------------------------------------------------------------------
-- 4. Facturas con saldo negativo.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_n15_neg;
CREATE TEMPORARY TABLE tmp_n15_neg AS
SELECT f.uuid_key, f.folio, f.uuid, f.fecha_factura, f.id_cliente, f.nom_cliente, f.total,
       COALESCE( r.pagos_rep, 0 )     AS pagos_rep,
       COALESCE( r.parcialidades, 0 ) AS renglones_rep,
       COALESCE( r.folios_rep, '' )   AS folios_rep,
       r.ultimo_saldo_insoluto + 0    AS ultimo_saldo_insoluto,
       COALESCE( r.pagos_rep_15_17, 0 ) AS pagos_rep_15_17,
       COALESCE( n.nc_aplicadas, 0 )  AS nc_aplicadas,
       COALESCE( n.folios_nc, '' )    AS folios_nc,
       ROUND( f.total - COALESCE( r.pagos_rep, 0 ) - COALESCE( n.nc_aplicadas, 0 ), 2 ) AS saldo_calculado
FROM tmp_n15_fac f
LEFT JOIN tmp_n15_rep r ON r.uuid_key = f.uuid_key
LEFT JOIN tmp_n15_ncs n ON n.uuid_key = f.uuid_key
WHERE f.total - COALESCE( r.pagos_rep, 0 ) - COALESCE( n.nc_aplicadas, 0 ) < -@tol;
ALTER TABLE tmp_n15_neg ADD INDEX ( uuid_key(36) );

-- Renglones de REP vigentes de esas facturas.
DROP TEMPORARY TABLE IF EXISTS tmp_n15_det;
CREATE TEMPORARY TABLE tmp_n15_det AS
SELECT CONVERT( dc.uuid USING utf8mb4 ) AS uuid_key,
       TRIM( r.folio_factura ) AS folio_rep, r.fecha_factura AS fecha_rep,
       CONVERT( r.uuid USING utf8mb4 ) AS uuid_rep, r.fecha_timbrado,
       COALESCE( r.por_cancelar, 'N' ) AS rep_por_cancelar,
       dc.num_parcialidad, dc.fecha_pago, dc.forma_pago,
       ROUND( COALESCE( dc.saldo_anterior, 0 ), 2 ) AS saldo_anterior,
       ROUND( COALESCE( dc.importe_pago, 0 ), 2 )   AS importe_pago,
       ROUND( COALESCE( dc.saldo_insoluto, 0 ), 2 ) AS saldo_insoluto,
       dc.id_pago_cxc
FROM det_complemento_pagos dc
JOIN facturas_historico r
  ON CONVERT( r.id_empresa USING utf8mb4 )    = CONVERT( dc.id_empresa USING utf8mb4 )
 AND CONVERT( r.folio_factura USING utf8mb4 ) = CONVERT( dc.folio_factura USING utf8mb4 )
 AND r.fecha_factura = dc.fecha_factura
 AND r.tipo_comprobante = 'P'
 AND r.estatus = 'T'
JOIN tmp_n15_neg g ON g.uuid_key = CONVERT( dc.uuid USING utf8mb4 )
WHERE CONVERT( dc.id_empresa USING utf8mb4 ) = @emp;
ALTER TABLE tmp_n15_det ADD INDEX ( uuid_key(36) );

-- a) Misma factura mas de una vez en el mismo REP.
DROP TEMPORARY TABLE IF EXISTS tmp_n15_a;
CREATE TEMPORARY TABLE tmp_n15_a AS
SELECT uuid_key, COUNT(*) AS grupos, SUM( exceso ) AS importe
FROM ( SELECT uuid_key, uuid_rep, SUM( importe_pago ) - MAX( importe_pago ) AS exceso
       FROM tmp_n15_det GROUP BY uuid_key, uuid_rep HAVING COUNT(*) > 1 ) x
GROUP BY uuid_key;

-- b) Misma parcialidad en varios REP.
DROP TEMPORARY TABLE IF EXISTS tmp_n15_b;
CREATE TEMPORARY TABLE tmp_n15_b AS
SELECT uuid_key, COUNT(*) AS grupos,
       GROUP_CONCAT( CONCAT( 'P', num_parcialidad, ': ', reps ) SEPARATOR ' | ' ) AS detalle
FROM ( SELECT uuid_key, num_parcialidad,
              GROUP_CONCAT( DISTINCT folio_rep ORDER BY fecha_rep SEPARATOR ', ' ) AS reps
       FROM tmp_n15_det
       WHERE COALESCE( num_parcialidad, 0 ) > 0
       GROUP BY uuid_key, num_parcialidad HAVING COUNT( DISTINCT uuid_rep ) > 1 ) x
GROUP BY uuid_key;

-- c) Mismo pago (fecha e importe) en varios REP: importe duplicado.
DROP TEMPORARY TABLE IF EXISTS tmp_n15_c;
CREATE TEMPORARY TABLE tmp_n15_c AS
SELECT uuid_key, COUNT(*) AS grupos, SUM( exceso ) AS importe,
       GROUP_CONCAT( CONCAT( fecha_pago, ' $', importe_pago, ': ', reps ) SEPARATOR ' | ' ) AS detalle
FROM ( SELECT uuid_key, fecha_pago, importe_pago,
              ( COUNT( DISTINCT uuid_rep ) - 1 ) * importe_pago AS exceso,
              GROUP_CONCAT( DISTINCT folio_rep ORDER BY fecha_rep SEPARATOR ', ' ) AS reps
       FROM tmp_n15_det
       GROUP BY uuid_key, fecha_pago, importe_pago HAVING COUNT( DISTINCT uuid_rep ) > 1 ) x
GROUP BY uuid_key;

-- d) Mismo saldo anterior en varios REP.
DROP TEMPORARY TABLE IF EXISTS tmp_n15_d;
CREATE TEMPORARY TABLE tmp_n15_d AS
SELECT uuid_key, COUNT(*) AS grupos,
       GROUP_CONCAT( CONCAT( 'ant ', saldo_anterior, ': ', reps ) SEPARATOR ' | ' ) AS detalle
FROM ( SELECT uuid_key, saldo_anterior,
              GROUP_CONCAT( DISTINCT folio_rep ORDER BY fecha_rep SEPARATOR ', ' ) AS reps
       FROM tmp_n15_det
       WHERE saldo_anterior > 0
       GROUP BY uuid_key, saldo_anterior HAVING COUNT( DISTINCT uuid_rep ) > 1 ) x
GROUP BY uuid_key;

-- Diagnostico por factura.
DROP TEMPORARY TABLE IF EXISTS tmp_n15;
CREATE TEMPORARY TABLE tmp_n15 AS
SELECT g.*,
       -g.saldo_calculado AS exceso,
       ROUND( COALESCE( a.importe, 0 ) + COALESCE( c.importe, 0 ), 2 ) AS importe_duplicado,
       CASE
         WHEN a.uuid_key IS NOT NULL                    THEN 'RENGLON_REPETIDO'
         WHEN b.uuid_key IS NOT NULL                    THEN 'PARCIALIDAD_REPETIDA'
         WHEN c.uuid_key IS NOT NULL                    THEN 'MISMO_PAGO_EN_VARIOS_REP'
         WHEN d.uuid_key IS NOT NULL                    THEN 'SALDO_ANTERIOR_REPETIDO'
         WHEN g.pagos_rep <= g.total + @tol             THEN 'NC_DESPUES_DE_PAGADA'
         ELSE 'PAGOS_MAYORES_SIN_DUPLICADO'
       END AS causa,
       ROUND( g.saldo_calculado + COALESCE( a.importe, 0 ) + COALESCE( c.importe, 0 ), 2 ) AS saldo_sin_duplicado,
       IF( COALESCE( a.importe, 0 ) + COALESCE( c.importe, 0 ) > 0
           AND ABS( g.saldo_calculado + COALESCE( a.importe, 0 ) + COALESCE( c.importe, 0 )
                    - COALESCE( g.ultimo_saldo_insoluto, 0 ) ) <= @tol, 'SI', 'NO' ) AS duplicado_explica_saldo,
       TRIM( LEADING '; ' FROM CONCAT(
         IF( a.uuid_key IS NOT NULL, CONCAT( '; RENGLON REPETIDO EN ', a.grupos, ' REP' ), '' ),
         IF( b.uuid_key IS NOT NULL, CONCAT( '; PARCIALIDAD REPETIDA ', b.detalle ), '' ),
         IF( c.uuid_key IS NOT NULL, CONCAT( '; MISMO PAGO ', c.detalle ), '' ),
         IF( d.uuid_key IS NOT NULL, CONCAT( '; MISMO SALDO ANTERIOR ', d.detalle ), '' ),
         IF( g.nc_aplicadas > 0, CONCAT( '; NC ', g.folios_nc, ' POR ', g.nc_aplicadas ), '' ),
         IF( g.pagos_rep_15_17 > 0, CONCAT( '; REP FORMA 15/17 POR ', g.pagos_rep_15_17 ), '' ),
         IF( g.ultimo_saldo_insoluto IS NOT NULL AND ABS( g.ultimo_saldo_insoluto ) <= @tol,
             '; ULTIMO REP CON INSOLUTO 0 (CON @usar_insoluto_rep = 1 QUEDA EN 0)', '' )
       ) ) AS detalle
FROM tmp_n15_neg g
LEFT JOIN tmp_n15_a a ON a.uuid_key = g.uuid_key
LEFT JOIN tmp_n15_b b ON b.uuid_key = g.uuid_key
LEFT JOIN tmp_n15_c c ON c.uuid_key = g.uuid_key
LEFT JOIN tmp_n15_d d ON d.uuid_key = g.uuid_key;


-- =============================================================================
-- 1. RESUMEN POR CAUSA (una factura cuenta en la primera causa que cumple).
-- =============================================================================
SELECT causa, COUNT(*) AS facturas, SUM( exceso ) AS exceso,
       SUM( importe_duplicado ) AS importe_duplicado,
       SUM( duplicado_explica_saldo = 'SI' ) AS explicadas_por_duplicado,
       SUM( ultimo_saldo_insoluto IS NOT NULL AND ABS( ultimo_saldo_insoluto ) <= @tol ) AS con_ultimo_rep_en_0
FROM tmp_n15
GROUP BY causa
ORDER BY facturas DESC;


-- =============================================================================
-- 2. DETALLE POR FACTURA.
-- =============================================================================
SELECT causa, folio, uuid, fecha_factura, id_cliente, nom_cliente, total, pagos_rep,
       renglones_rep, folios_rep, nc_aplicadas, saldo_calculado, exceso, importe_duplicado,
       saldo_sin_duplicado, ultimo_saldo_insoluto, duplicado_explica_saldo, detalle
FROM tmp_n15
ORDER BY causa, nom_cliente, fecha_factura, folio;


-- =============================================================================
-- 3. RENGLONES DE REP DE ESAS FACTURAS (para revisar una por una).
--    Mismo uuid_rep dos veces = renglon repetido en el mismo REP.
-- =============================================================================
SELECT g.folio, g.total, d.folio_rep, d.fecha_rep, d.uuid_rep, d.fecha_timbrado, d.rep_por_cancelar,
       d.num_parcialidad, d.fecha_pago, d.forma_pago, d.saldo_anterior, d.importe_pago,
       d.saldo_insoluto, d.id_pago_cxc
FROM tmp_n15_det d
JOIN tmp_n15_neg g ON g.uuid_key = d.uuid_key
ORDER BY g.nom_cliente, g.folio, d.fecha_rep, d.num_parcialidad, d.folio_rep;
