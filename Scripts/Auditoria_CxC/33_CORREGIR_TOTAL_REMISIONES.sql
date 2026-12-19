-- =============================================================================
-- AUDITORIA CxC - 33 TOTAL DE REMISIONES DISTINTO A SUS ARTICULOS
--
-- La lista de Remisiones usa remisiones_historico.total y el PDF suma los
-- articulos (remisiones_detalle). Al capturar en varias PCs a la vez el total
-- se grababa en otra remision (corregido en el programa en de2c3dc,
-- 2026-12-05). Este script pone en el encabezado la suma de los articulos.
--
-- ACCION CORREGIR (todas estas condiciones):
--   no NC, no cancelada, sin cargo activo en CxC y sin estatus APLICADA;
--   un solo ticket de SIA en folio_venta;
--   la suma de los articulos es igual al total del ticket (total_venta, 0.01);
--   ningun articulo trae el numero de otro ticket (matricula_alumno);
--   el total del encabezado es distinto a esa suma.
-- ACCION REVISAR: las demas con diferencia. No se tocan; el RESULTADO 4 dice
--   de que ticket es cada articulo para saber si son de otra remision.
--
-- Cambia sumatoria, descuentos, iva y total de remisiones_historico (los
-- mismos campos e importes que graba el sistema al dar Aceptar). No toca
-- articulos, CxC, facturas ni SIA.
--
-- RESPALDO Y REVERSA: los valores anteriores quedan en cxc_bitacora_ajustes
--   (origen SCRIPT 33) con el lote del primer resultado: anotarlo.
--   33_REVERSA_TOTAL_REMISIONES.sql deshace un lote.
--
-- @aplicar = 0: vista previa, no cambia nada.
-- @aplicar = 1: aplica en una transaccion que queda ABIERTA: revisar y
--   ejecutar a mano COMMIT o ROLLBACK. Repetible.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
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

-- RESULTADO 1: lote y revision.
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
-- RESULTADO 2: resumen.
-- =============================================================================
SELECT accion, COUNT(*) AS remisiones, SUM( a_total ) AS total_lista, SUM( n_total ) AS total_articulos
FROM tmp_r33 GROUP BY accion ORDER BY accion;

-- =============================================================================
-- RESULTADO 3: detalle.
-- =============================================================================
SELECT accion, folio_key AS remision, fecha_remision, nom_cliente, folio_venta, estatus_cxc, folio_factura_rel,
       a_total AS total_lista, n_total AS total_nuevo, total_ticket,
       a_sumatoria, n_sumatoria, a_descuentos, n_descuentos, a_iva, n_iva, articulos, motivo
FROM tmp_r33
ORDER BY accion, fecha_remision, folio_key;

-- =============================================================================
-- RESULTADO 4: las de REVISAR, articulos e importe por ticket de origen.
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


-- =============================================================================
-- APLICAR (solo con @aplicar = 1). Transaccion ABIERTA al terminar.
-- =============================================================================
START TRANSACTION;

INSERT INTO cxc_bitacora_ajustes ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo,
       folio_factura, uuid, categoria, importe, saldo_anterior, estatus_anterior, saldo_nuevo,
       estatus_nuevo, usuario, observacion )
SELECT @emp, @lote, NOW(), 'SCRIPT 33', 'TOTAL_REMISION', 0, NULL,
       x.folio_key, '', 'REMISION', x.n_total, x.a_total, NULL, x.n_total,
       NULL, @usuario,
       CONCAT( 'FECHA_REMISION ', DATE_FORMAT( x.fecha_remision, '%Y-%m-%d' ),
               '|SUM=', COALESCE( x.a_sumatoria, 'NULL' ), '|DES=', COALESCE( x.a_descuentos, 'NULL' ),
               '|IVA=', COALESCE( x.a_iva, 'NULL' ), '|TOT=', COALESCE( x.a_total, 'NULL' ), '|' )
FROM tmp_r33 x
WHERE @aplicar = 1 AND x.accion = 'CORREGIR';

UPDATE tmp_r33 x
STRAIGHT_JOIN remisiones_historico r
   ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
  AND r.fecha_remision = x.fecha_remision
SET r.sumatoria  = x.n_sumatoria,
    r.descuentos = x.n_descuentos,
    r.iva        = x.n_iva,
    r.total      = x.n_total
WHERE @aplicar = 1
  AND x.accion = 'CORREGIR'
  AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp;

-- RESULTADO 5: con @aplicar = 1 las tres cantidades deben ser iguales.
SELECT IF( @aplicar = 1, 'APLICADO: REVISAR Y EJECUTAR COMMIT O ROLLBACK', 'VISTA PREVIA: NO SE CAMBIO NADA' ) AS resultado,
       @lote AS lote,
       SUM( x.accion = 'CORREGIR' ) AS a_corregir,
       SUM( x.accion = 'CORREGIR' AND ABS( ROUND( COALESCE( r.total, 0 ) - x.n_total, 2 ) ) < 0.01 ) AS ya_iguales,
       ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
         WHERE CONVERT( lote USING utf8mb4 ) = @lote AND origen = 'SCRIPT 33' ) AS en_bitacora
FROM tmp_r33 x
STRAIGHT_JOIN remisiones_historico r
   ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
  AND r.fecha_remision = x.fecha_remision
WHERE CONVERT( r.id_empresa USING utf8mb4 ) = @emp;

-- SIEMPRE terminar con uno de los dos, para no dejar bloqueos a los usuarios:
--   vista previa: ROLLBACK;     aplicado: revisar y COMMIT; (o ROLLBACK;)
