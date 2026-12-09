-- =============================================================================
-- 28 COMPARAR REPORTE DE VENTAS (REMISIONES) ANTES Y DESPUES (SOLO LECTURA)
--
-- El "Reporte de ventas" de Remisiones sumaba todo lo del periodo. Desde la
-- correccion:
--   - remisiones: sin canceladas (estatus X, C o CANCELADA, vigente X o
--     estatus_cxc CANCELADA); las NC de remision (devoluciones) RESTAN.
--   - facturas (opcion Facturas y Consolidado): solo tipo I timbradas (T) con
--     UUID; antes entraban tambien las canceladas y las que no se timbraron.
--
-- Mismo periodo y sin filtro de cliente ni vendedor (el reporte con todos).
-- Resultados:
--   1. Remisiones: antes, despues y de donde sale la diferencia.
--   2. Facturas: antes, despues y de donde sale la diferencia.
--   3. Consolidado (remisiones + facturas): antes y despues.
--   4. Detalle de lo que ya no suma (o que ahora resta).
-- No cambia nada. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc   := 'MOEL950228RS9';
SET @desde := '2026-11-01';
SET @hasta := '2026-11-30';

SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );


-- Clasificacion de cada remision del periodo.
DROP TEMPORARY TABLE IF EXISTS tmp_r28_rem;
CREATE TEMPORARY TABLE tmp_r28_rem AS
SELECT TRIM( r.folio_remision ) AS folio, r.fecha_remision AS fecha, r.nom_cliente AS cliente,
       COALESCE( r.tipo_comprobante, '' ) AS tipo, COALESCE( r.estatus, '' ) AS estatus,
       COALESCE( r.vigente, '' ) AS vigente, COALESCE( r.estatus_cxc, '' ) AS estatus_cxc,
       r.total AS total_antes,
       CASE
         WHEN COALESCE( r.estatus, '' ) IN ( 'X', 'C', 'CANCELADA' ) OR COALESCE( r.vigente, '' ) = 'X'
              OR COALESCE( r.estatus_cxc, '' ) = 'CANCELADA'
              THEN IF( COALESCE( r.tipo_comprobante, '' ) = 'NC', 'NC CANCELADA', 'REMISION CANCELADA' )
         WHEN COALESCE( r.tipo_comprobante, '' ) = 'NC' THEN 'NC (AHORA RESTA)'
         ELSE 'REMISION VIGENTE'
       END AS clase
FROM remisiones_historico r
WHERE CONVERT( r.id_empresa USING utf8mb4 ) = @emp
  AND r.fecha_remision >= @desde AND r.fecha_remision <= @hasta;

ALTER TABLE tmp_r28_rem ADD COLUMN total_despues DECIMAL(15,3) NULL;
UPDATE tmp_r28_rem
SET total_despues = CASE clase
                      WHEN 'REMISION VIGENTE' THEN total_antes
                      WHEN 'NC (AHORA RESTA)' THEN -ABS( total_antes )
                      ELSE 0
                    END;

-- Clasificacion de cada factura de ingreso del periodo.
DROP TEMPORARY TABLE IF EXISTS tmp_r28_fac;
CREATE TEMPORARY TABLE tmp_r28_fac AS
SELECT TRIM( f.folio_factura ) AS folio, f.fecha_factura AS fecha, f.nom_cliente AS cliente,
       COALESCE( f.estatus, '' ) AS estatus, COALESCE( f.uuid, '' ) AS uuid,
       f.total AS total_antes,
       CASE
         WHEN COALESCE( f.estatus, '' ) = 'T' AND COALESCE( f.uuid, '' ) <> '' THEN 'FACTURA TIMBRADA'
         WHEN COALESCE( f.estatus, '' ) = 'X' THEN 'FACTURA CANCELADA'
         WHEN COALESCE( f.estatus, '' ) = 'P' THEN 'FACTURA SIN TIMBRAR'
         ELSE CONCAT( 'FACTURA ESTATUS ', COALESCE( f.estatus, '' ), IF( COALESCE( f.uuid, '' ) = '', ' SIN UUID', '' ) )
       END AS clase
FROM facturas_historico f
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.tipo_comprobante = 'I'
  AND f.fecha_factura >= @desde AND f.fecha_factura <= @hasta;

ALTER TABLE tmp_r28_fac ADD COLUMN total_despues DECIMAL(15,3) NULL;
UPDATE tmp_r28_fac SET total_despues = IF( clase = 'FACTURA TIMBRADA', total_antes, 0 );


-- =============================================================================
-- RESULTADO 1: reporte de REMISIONES.
-- =============================================================================
SELECT clase, COUNT(*) AS documentos, SUM( total_antes ) AS total_antes, SUM( total_despues ) AS total_despues,
       SUM( total_despues ) - SUM( total_antes ) AS diferencia
FROM tmp_r28_rem
GROUP BY clase
ORDER BY FIELD( clase, 'REMISION VIGENTE', 'REMISION CANCELADA', 'NC (AHORA RESTA)', 'NC CANCELADA' );

SELECT 'REMISIONES' AS reporte, @desde AS desde, @hasta AS hasta, COUNT(*) AS documentos_antes,
       SUM( clase IN ( 'REMISION VIGENTE', 'NC (AHORA RESTA)' ) ) AS documentos_despues,
       SUM( total_antes ) AS total_antes, SUM( total_despues ) AS total_despues,
       SUM( total_despues ) - SUM( total_antes ) AS diferencia
FROM tmp_r28_rem;


-- =============================================================================
-- RESULTADO 2: reporte de FACTURAS.
-- =============================================================================
SELECT clase, COUNT(*) AS documentos, SUM( total_antes ) AS total_antes, SUM( total_despues ) AS total_despues,
       SUM( total_despues ) - SUM( total_antes ) AS diferencia
FROM tmp_r28_fac
GROUP BY clase
ORDER BY clase;

SELECT 'FACTURAS' AS reporte, @desde AS desde, @hasta AS hasta, COUNT(*) AS documentos_antes,
       SUM( clase = 'FACTURA TIMBRADA' ) AS documentos_despues,
       SUM( total_antes ) AS total_antes, SUM( total_despues ) AS total_despues,
       SUM( total_despues ) - SUM( total_antes ) AS diferencia
FROM tmp_r28_fac;


-- =============================================================================
-- RESULTADO 3: CONSOLIDADO (remisiones + facturas).
-- =============================================================================
SET @rem_antes   := ( SELECT COALESCE( SUM( total_antes ), 0 ) FROM tmp_r28_rem );
SET @rem_despues := ( SELECT COALESCE( SUM( total_despues ), 0 ) FROM tmp_r28_rem );
SET @fac_antes   := ( SELECT COALESCE( SUM( total_antes ), 0 ) FROM tmp_r28_fac );
SET @fac_despues := ( SELECT COALESCE( SUM( total_despues ), 0 ) FROM tmp_r28_fac );

SELECT 'CONSOLIDADO' AS reporte, @desde AS desde, @hasta AS hasta,
       @rem_antes + @fac_antes AS total_antes, @rem_despues + @fac_despues AS total_despues,
       ( @rem_despues + @fac_despues ) - ( @rem_antes + @fac_antes ) AS diferencia;


-- =============================================================================
-- RESULTADO 4: detalle de lo que cambia (ya no suma o ahora resta).
-- =============================================================================
SELECT 'REMISION' AS documento, clase, folio, fecha, cliente, estatus, vigente, estatus_cxc,
       total_antes, total_despues
FROM tmp_r28_rem
WHERE clase <> 'REMISION VIGENTE'
ORDER BY clase, fecha, folio;

SELECT 'FACTURA' AS documento, clase, folio, fecha, cliente, estatus, uuid, total_antes, total_despues
FROM tmp_r28_fac
WHERE clase <> 'FACTURA TIMBRADA'
ORDER BY clase, fecha, folio;
