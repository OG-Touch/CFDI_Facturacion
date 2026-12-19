-- =============================================================================
-- AUDITORIA CxC - 33 y 34 SOLO LECTURA (para correr en el servidor)
--
-- Misma revision que 33_CORREGIR_TOTAL_REMISIONES.sql y
-- 34_CORREGIR_CARGOS_REMISIONES.sql, SIN la parte que aplica: no cambia
-- ningun dato y no deja transaccion abierta. Solo usa tablas TEMPORARY de la
-- sesion. Se puede correr con usuarios trabajando.
-- Ejecutar TODO el script de una vez (F9). MariaDB 5.5 y 10.x. Sin acentos.
--
-- Resultados: 1 a 4 = totales de remisiones (33); 5 y 6 = cargos CxC (34).
-- =============================================================================


-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc     := 'MOEL950228RS9';
SET @desde   := '2026-01-01';   -- remisiones desde esta fecha (AAAA-MM-DD)
SET @aplicar := 0;

SET @desde_d := STR_TO_DATE( @desde, '%Y-%m-%d' );
SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @lote    := CONVERT( CONCAT( 'REM33-', DATE_FORMAT( NOW(), '%Y%m%d-%H%i%s' ) ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT33 ', CURRENT_USER() ), 30 );

SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @tablas   := ( SELECT COUNT(*) FROM information_schema.TABLES
                   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cxc_bitacora_ajustes' );
SET @aplicar  := IF( @aplicar = 1 AND @empresas = 1 AND @tablas = 1 AND @desde_d IS NOT NULL, 1, 0 );

-- (33) RESULTADO 1: lote y revision.
SELECT @lote AS lote, @emp AS empresa, @desde_d AS remisiones_desde,
       IF( @empresas = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc ***' ) AS revision_empresa,
       IF( @tablas = 1, 'OK', '*** FALTA cxc_bitacora_ajustes ***' ) AS revision_bitacora,
       IF( @aplicar = 1, 'SE APLICARA', 'SOLO VISTA PREVIA' ) AS modo;


-- -----------------------------------------------------------------------------
-- 1. Remisiones con cargo activo en CxC (quedan fuera).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r33_car;
CREATE TEMPORARY TABLE tmp_r33_car AS
SELECT DISTINCT CONVERT( CAST( TRIM( c.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key
FROM mov_clientes_detalle c
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND c.origen = 'REMISION'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO';
ALTER TABLE tmp_r33_car ADD INDEX ( folio_key );


-- -----------------------------------------------------------------------------
-- 2. Suma de los articulos por remision, con las cuentas del sistema
--    (CalculaTotal): sumatoria = cantidad x precio, total = suma de total.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r33_det;
CREATE TEMPORARY TABLE tmp_r33_det AS
SELECT CONVERT( CAST( TRIM( d.folio_remision ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       d.fecha_remision,
       COUNT(*) AS articulos,
       ROUND( SUM( COALESCE( d.cantidad, 0 ) * COALESCE( d.precio, 0 ) ), 2 ) AS n_sumatoria,
       ROUND( SUM( COALESCE( d.descuento, 0 ) ), 2 )   AS n_descuentos,
       ROUND( SUM( COALESCE( d.iva_importe, 0 ) ), 2 ) AS n_iva,
       ROUND( SUM( COALESCE( d.total, 0 ) ), 2 )       AS n_total,
       COUNT( DISTINCT IF( TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[1-9][0-9]*$',
                           CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ), NULL ) ) AS tickets,
       MAX( IF( TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[1-9][0-9]*$',
                CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ), NULL ) ) AS ticket_max
FROM remisiones_detalle d
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.fecha_remision >= @desde_d
GROUP BY 1, 2;
ALTER TABLE tmp_r33_det ADD INDEX ( folio_key, fecha_remision );


-- -----------------------------------------------------------------------------
-- 3. Remisiones con diferencia y su accion.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r33;
CREATE TEMPORARY TABLE tmp_r33 AS
SELECT t.*, IF( t.motivo = '', 'CORREGIR', 'REVISAR' ) AS accion
FROM (
   SELECT x.folio_key, x.fecha_remision, r.nom_cliente, r.folio_venta, r.estatus, r.estatus_cxc,
          r.folio_factura_rel,
          r.sumatoria AS a_sumatoria, r.descuentos AS a_descuentos, r.iva AS a_iva, r.total AS a_total,
          x.n_sumatoria, x.n_descuentos, x.n_iva, x.n_total,
          r.total_venta AS total_ticket, x.articulos, x.tickets,
          TRIM( LEADING '; ' FROM CONCAT(
            IF( COALESCE( r.estatus, '' ) IN ( 'X', 'C' ) OR COALESCE( r.estatus_cxc, '' ) = 'CANCELADA', '; CANCELADA', '' ),
            IF( COALESCE( r.estatus_cxc, '' ) = 'APLICADA' OR k.folio_key IS NOT NULL, '; APLICADA EN CXC', '' ),
            IF( TRIM( COALESCE( r.folio_venta, '' ) ) = '', '; SIN FOLIO DE VENTA', '' ),
            IF( TRIM( COALESCE( r.folio_venta, '' ) ) LIKE '%-%', '; VARIOS TICKETS', '' ),
            IF( ABS( ROUND( COALESCE( r.total_venta, 0 ) - x.n_total, 2 ) ) > 0.01, '; ARTICULOS DISTINTOS AL TICKET', '' ),
            IF( x.tickets > 1, '; TRAE ARTICULOS DE OTRO TICKET',
                IF( x.tickets = 1 AND TRIM( COALESCE( r.folio_venta, '' ) ) REGEXP '^[0-9]+$'
                    AND CAST( TRIM( r.folio_venta ) AS UNSIGNED ) <> x.ticket_max,
                    '; LOS ARTICULOS SON DE OTRO TICKET', '' ) )
          ) ) AS motivo
   FROM tmp_r33_det x
   STRAIGHT_JOIN remisiones_historico r
         ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
        AND r.fecha_remision = x.fecha_remision
   LEFT JOIN tmp_r33_car k ON k.folio_key = x.folio_key
   WHERE CONVERT( r.id_empresa USING utf8mb4 ) = @emp
     AND r.fecha_remision >= @desde_d
     AND COALESCE( r.tipo_comprobante, '' ) <> 'NC'
     AND ABS( ROUND( COALESCE( r.total, 0 ) - x.n_total, 2 ) ) > 0.05
) t;
ALTER TABLE tmp_r33 ADD INDEX ( folio_key, fecha_remision );


-- =============================================================================
-- (33) RESULTADO 2: resumen.
-- =============================================================================
SELECT accion, COUNT(*) AS remisiones, SUM( a_total ) AS total_lista, SUM( n_total ) AS total_articulos
FROM tmp_r33 GROUP BY accion ORDER BY accion;

-- =============================================================================
-- (33) RESULTADO 3: detalle.
-- =============================================================================
SELECT accion, folio_key AS remision, fecha_remision, nom_cliente, folio_venta, estatus_cxc, folio_factura_rel,
       a_total AS total_lista, n_total AS total_nuevo, total_ticket,
       a_sumatoria, n_sumatoria, a_descuentos, n_descuentos, a_iva, n_iva, articulos, motivo
FROM tmp_r33
ORDER BY accion, fecha_remision, folio_key;

-- =============================================================================
-- (33) RESULTADO 4: las de REVISAR, articulos e importe por ticket de origen.
-- =============================================================================
SELECT x.folio_key AS remision, x.fecha_remision, x.nom_cliente, x.folio_venta,
       d.matricula_alumno AS ticket_del_articulo, COUNT(*) AS articulos,
       ROUND( SUM( d.total ), 2 ) AS importe, x.a_total AS total_lista, x.total_ticket, x.motivo
FROM tmp_r33 x
STRAIGHT_JOIN remisiones_detalle d
      ON CONVERT( TRIM( d.folio_remision ) USING utf8mb4 ) = x.folio_key
     AND d.fecha_remision = x.fecha_remision
WHERE x.accion = 'REVISAR'
  AND CONVERT( d.id_empresa USING utf8mb4 ) = @emp
GROUP BY x.folio_key, x.fecha_remision, x.nom_cliente, x.folio_venta, d.matricula_alumno,
         x.a_total, x.total_ticket, x.motivo
ORDER BY x.fecha_remision, x.folio_key, MIN( d.matricula_alumno );




-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc     := 'MOEL950228RS9';
SET @aplicar := 0;

SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @lote    := CONVERT( CONCAT( 'CXC34-', DATE_FORMAT( NOW(), '%Y%m%d-%H%i%s' ) ) USING utf8mb4 );
SET @obs     := CONVERT( CONCAT( 'TOTAL CORREGIDO ', @lote, ' (script 34)' ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT34 ', CURRENT_USER() ), 30 );

SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @tablas   := ( SELECT COUNT(*) FROM information_schema.TABLES
                   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cxc_bitacora_ajustes' );
SET @aplicar  := IF( @aplicar = 1 AND @empresas = 1 AND @tablas = 1, 1, 0 );

-- (34) RESULTADO 1: lote y revision.
SELECT @lote AS lote, @emp AS empresa,
       IF( @empresas = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc ***' ) AS revision_empresa,
       IF( @tablas = 1, 'OK', '*** FALTA cxc_bitacora_ajustes ***' ) AS revision_bitacora,
       IF( @aplicar = 1, 'SE APLICARA', 'SOLO VISTA PREVIA' ) AS modo;


-- -----------------------------------------------------------------------------
-- 1. Cargos activos de remisiones.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r34_car;
CREATE TEMPORARY TABLE tmp_r34_car AS
SELECT CONVERT( CAST( TRIM( c.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       COUNT(*) AS n_cargos, MAX( c.id_fila ) AS id_cargo
FROM mov_clientes_detalle c
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO' AND c.origen = 'REMISION'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO'
GROUP BY 1;
ALTER TABLE tmp_r34_car ADD INDEX ( folio_key ), ADD INDEX ( id_cargo );

-- Abonos activos del cargo: por liga, o por folio si no tienen liga.
DROP TEMPORARY TABLE IF EXISTS tmp_r34_abo;
CREATE TEMPORARY TABLE tmp_r34_abo AS
SELECT k.id_cargo, a.id_fila AS id_abono, a.importe_abono, a.saldo_documento AS abo_saldo,
       a.estatus AS abo_estatus, a.origen AS abo_origen
FROM mov_clientes_detalle a
JOIN tmp_r34_car k
  ON k.id_cargo = a.id_fila_relacionada
  OR ( COALESCE( a.id_fila_relacionada, 0 ) = 0
       AND k.folio_key = CONVERT( TRIM( a.folio_factura ) USING utf8mb4 ) )
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO';
ALTER TABLE tmp_r34_abo ADD INDEX ( id_cargo );

DROP TEMPORARY TABLE IF EXISTS tmp_r34_sab;
CREATE TEMPORARY TABLE tmp_r34_sab AS
SELECT id_cargo, COUNT(*) AS n_abonos, SUM( importe_abono ) AS abonos,
       SUM( COALESCE( abo_origen, '' ) <> 'DEVOLUCION_REMISION' ) AS n_otros
FROM tmp_r34_abo GROUP BY id_cargo;
ALTER TABLE tmp_r34_sab ADD INDEX ( id_cargo );


-- -----------------------------------------------------------------------------
-- 2. Suma de los articulos de esas remisiones (cuentas de CalculaTotal).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r34_det;
CREATE TEMPORARY TABLE tmp_r34_det AS
SELECT k.folio_key, d.fecha_remision,
       ROUND( SUM( COALESCE( d.cantidad, 0 ) * COALESCE( d.precio, 0 ) ), 2 ) AS n_sumatoria,
       ROUND( SUM( COALESCE( d.descuento, 0 ) ), 2 )   AS n_descuentos,
       ROUND( SUM( COALESCE( d.iva_importe, 0 ) ), 2 ) AS n_iva,
       ROUND( SUM( COALESCE( d.total, 0 ) ), 2 )       AS n_total,
       COUNT( DISTINCT IF( TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[1-9][0-9]*$',
                           CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ), NULL ) ) AS tickets,
       MAX( IF( TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[1-9][0-9]*$',
                CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ), NULL ) ) AS ticket_max
FROM remisiones_detalle d
JOIN tmp_r34_car k ON k.folio_key = CONVERT( TRIM( d.folio_remision ) USING utf8mb4 )
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
GROUP BY 1, 2;
ALTER TABLE tmp_r34_det ADD INDEX ( folio_key, fecha_remision );


-- -----------------------------------------------------------------------------
-- 3. Cargos con diferencia y su accion.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r34;
CREATE TEMPORARY TABLE tmp_r34 AS
SELECT t.*, IF( t.motivo = '', 'CORREGIR', 'REVISAR' ) AS accion,
       ROUND( t.n_total - t.abonos, 2 ) AS n_saldo,
       CASE WHEN ROUND( t.n_total - t.abonos, 2 ) <= 0 THEN 'LIQUIDADA'
            WHEN t.abonos > 0 THEN 'PARCIAL' ELSE 'PENDIENTE' END AS n_estatus
FROM (
   SELECT x.folio_key, x.fecha_remision, r.nom_cliente, r.folio_venta, r.total_venta AS total_ticket,
          r.sumatoria AS h_sumatoria, r.descuentos AS h_descuentos, r.iva AS h_iva, r.total AS h_total,
          c.id_fila AS id_cargo, c.id_cliente, c.importe_cargo AS c_importe, c.total AS c_total,
          c.subtotal AS c_subtotal, c.descuento AS c_descuento, c.iva AS c_iva,
          c.saldo_documento AS c_saldo, c.estatus AS c_estatus,
          x.n_sumatoria, x.n_descuentos, x.n_iva, x.n_total,
          COALESCE( s.n_abonos, 0 ) AS n_abonos, COALESCE( s.abonos, 0 ) AS abonos,
          TRIM( LEADING '; ' FROM CONCAT(
            IF( k.n_cargos > 1, '; VARIOS CARGOS', '' ),
            IF( COALESCE( r.estatus, '' ) IN ( 'X', 'C' ) OR COALESCE( r.estatus_cxc, '' ) = 'CANCELADA', '; REMISION CANCELADA', '' ),
            IF( TRIM( COALESCE( r.folio_venta, '' ) ) = '', '; SIN FOLIO DE VENTA', '' ),
            IF( TRIM( COALESCE( r.folio_venta, '' ) ) LIKE '%-%', '; VARIOS TICKETS', '' ),
            IF( ABS( ROUND( COALESCE( r.total_venta, 0 ) - x.n_total, 2 ) ) > 0.01, '; ARTICULOS DISTINTOS AL TICKET', '' ),
            IF( x.tickets > 1, '; TRAE ARTICULOS DE OTRO TICKET',
                IF( x.tickets = 1 AND TRIM( COALESCE( r.folio_venta, '' ) ) REGEXP '^[0-9]+$'
                    AND CAST( TRIM( r.folio_venta ) AS UNSIGNED ) <> x.ticket_max,
                    '; LOS ARTICULOS SON DE OTRO TICKET', '' ) ),
            IF( COALESCE( s.n_otros, 0 ) > 0, '; TIENE PAGOS', '' ),
            IF( ABS( ROUND( c.importe_cargo - COALESCE( s.abonos, 0 ) - c.saldo_documento, 2 ) ) > 0.01,
                '; EL SALDO DE HOY NO CUADRA', '' ),
            IF( ROUND( x.n_total - COALESCE( s.abonos, 0 ), 2 ) < 0, '; SALDO NEGATIVO', '' )
          ) ) AS motivo
   FROM tmp_r34_det x
   JOIN tmp_r34_car k ON k.folio_key = x.folio_key
   JOIN mov_clientes_detalle c ON c.id_fila = k.id_cargo
   STRAIGHT_JOIN remisiones_historico r
         ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
        AND r.fecha_remision = x.fecha_remision
   LEFT JOIN tmp_r34_sab s ON s.id_cargo = k.id_cargo
   WHERE CONVERT( r.id_empresa USING utf8mb4 ) = @emp
     AND COALESCE( r.tipo_comprobante, '' ) <> 'NC'
     AND ( ABS( ROUND( c.importe_cargo - x.n_total, 2 ) ) > 0.05
        OR ABS( ROUND( COALESCE( r.total, 0 ) - x.n_total, 2 ) ) > 0.05 )
) t;
ALTER TABLE tmp_r34 ADD INDEX ( folio_key, fecha_remision ), ADD INDEX ( id_cargo );


-- =============================================================================
-- (34) RESULTADO 2: detalle.
-- =============================================================================
SELECT accion, folio_key AS remision, fecha_remision, nom_cliente, folio_venta, total_ticket,
       h_total AS total_lista, id_cargo, c_importe AS cargo_hoy, n_total AS cargo_nuevo,
       n_abonos, abonos, c_saldo AS saldo_hoy, n_saldo AS saldo_nuevo,
       c_estatus AS estatus_hoy, n_estatus AS estatus_nuevo, motivo
FROM tmp_r34
ORDER BY accion, fecha_remision, folio_key;



