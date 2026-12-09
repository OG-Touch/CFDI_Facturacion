-- =============================================================================
-- 29 DIAGNOSTICO FACTURAS NO TIMBRADAS (SOLO LECTURA)
--
-- Facturas de facturas_historico que nunca se timbraron: sin UUID y no
-- canceladas (estatus P u otro). Muchas quedaron por errores de las primeras
-- versiones o por intentos repetidos. Antes de descartarlas (estado
-- DESCARTADA, sin borrar) se revisa:
--   - si guardaron XML del PAC (xml_pac): posible timbrado sin UUID grabado;
--   - si tienen movimientos en CxC (cargo/abono con ese folio);
--   - el ticket de SIA de sus partidas (matricula_alumno): si ese ticket esta
--     en OTRA factura timbrada la venta si tiene CFDI; si no, la venta quedo
--     sin CFDI. La marca FACTURA="S" de SIA esta en el DBF (SIAMVENT), no en
--     MariaDB: se pone al IMPORTAR el ticket, asi que se debe suponer marcada.
--   - si parece duplicado de una factura timbrada (mismo cliente y total, a 3
--     dias o menos).
--
-- RESULTADOS:
--   1. Resumen por tipo y estatus (cuantas, de que fechas, importe).
--   2. Por mes.
--   3. Tickets: cuantas tienen ticket y que paso con el.
--   4. Detalle de cada factura con sus banderas.
-- No cambia nada: solo tablas TEMPORARY. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc := 'MOEL950228RS9';

SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );


-- -----------------------------------------------------------------------------
-- 1. Facturas no timbradas.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r29_nt;
CREATE TEMPORARY TABLE tmp_r29_nt AS
SELECT CONVERT( CAST( TRIM( f.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       TRIM( f.folio_factura ) AS folio, f.fecha_factura AS fecha,
       COALESCE( f.tipo_comprobante, '' ) AS tipo, COALESCE( f.estatus, '' ) AS estatus,
       COALESCE( f.metodo_pago, '' ) AS metodo_pago,
       CONVERT( TRIM( COALESCE( f.id_cliente, '' ) ) USING utf8mb4 ) AS id_cliente,
       f.nom_cliente AS cliente, f.total,
       TRIM( COALESCE( f.clave_caja, '' ) ) AS caja,
       COALESCE( LENGTH( f.xml_pac ), 0 ) AS bytes_xml_pac
FROM facturas_historico f
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND COALESCE( f.uuid, '' ) = ''
  AND COALESCE( f.estatus, '' ) <> 'X';
ALTER TABLE tmp_r29_nt ADD INDEX ( folio_key );

-- Copia para los duplicados (una tabla TEMPORARY por consulta).
DROP TEMPORARY TABLE IF EXISTS tmp_r29_nt2;
CREATE TEMPORARY TABLE tmp_r29_nt2 AS
SELECT folio_key, fecha, id_cliente, total FROM tmp_r29_nt;
ALTER TABLE tmp_r29_nt2 ADD INDEX ( id_cliente );


-- -----------------------------------------------------------------------------
-- 2. Tickets de SIA de sus partidas.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r29_tk;
CREATE TEMPORARY TABLE tmp_r29_tk AS
SELECT DISTINCT x.folio_key, CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) AS ticket
FROM facturas_detalle d
STRAIGHT_JOIN tmp_r29_nt x ON x.folio_key = CONVERT( TRIM( d.folio_factura ) USING utf8mb4 )
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[0-9]+$'
  AND CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) > 0;
ALTER TABLE tmp_r29_tk ADD INDEX ( ticket ), ADD INDEX ( folio_key );

-- Tickets de facturas timbradas vigentes (desde 60 dias antes de la mas antigua).
SET @desde := ( SELECT DATE_SUB( MIN( fecha ), INTERVAL 60 DAY ) FROM tmp_r29_nt );

DROP TEMPORARY TABLE IF EXISTS tmp_r29_ft;
CREATE TEMPORARY TABLE tmp_r29_ft AS
SELECT CONVERT( CAST( TRIM( f.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS factura_key,
       TRIM( f.folio_factura ) AS factura
FROM facturas_historico f
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.tipo_comprobante = 'I'
  AND f.estatus = 'T' AND COALESCE( f.uuid, '' ) <> ''
  AND f.fecha_factura >= @desde;
ALTER TABLE tmp_r29_ft ADD INDEX ( factura_key );

DROP TEMPORARY TABLE IF EXISTS tmp_r29_tft;
CREATE TEMPORARY TABLE tmp_r29_tft AS
SELECT DISTINCT x.factura, CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) AS ticket
FROM facturas_detalle d
STRAIGHT_JOIN tmp_r29_ft x ON x.factura_key = CONVERT( TRIM( d.folio_factura ) USING utf8mb4 )
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[0-9]+$'
  AND CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) > 0;
ALTER TABLE tmp_r29_tft ADD INDEX ( ticket );

-- Por factura no timbrada: sus tickets y en que factura timbrada estan.
DROP TEMPORARY TABLE IF EXISTS tmp_r29_tks;
CREATE TEMPORARY TABLE tmp_r29_tks AS
SELECT t.folio_key,
       COUNT( DISTINCT t.ticket ) AS tickets,
       GROUP_CONCAT( DISTINCT t.ticket ORDER BY t.ticket SEPARATOR '-' ) AS lista_tickets,
       COUNT( DISTINCT IF( ft.factura IS NULL, NULL, t.ticket ) ) AS tickets_en_timbrada,
       GROUP_CONCAT( DISTINCT ft.factura ORDER BY ft.factura SEPARATOR ' ' ) AS facturas_timbradas
FROM tmp_r29_tk t
LEFT JOIN tmp_r29_tft ft ON ft.ticket = t.ticket
GROUP BY t.folio_key;
ALTER TABLE tmp_r29_tks ADD INDEX ( folio_key );


-- -----------------------------------------------------------------------------
-- 3. CxC: movimientos con el folio de la factura (no de remision).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r29_cxc;
CREATE TEMPORARY TABLE tmp_r29_cxc AS
SELECT x.folio_key,
       SUM( c.tipo_movimiento = 'CARGO' ) AS cargos,
       SUM( c.tipo_movimiento = 'ABONO' ) AS abonos,
       SUM( COALESCE( c.estatus, '' ) <> 'CANCELADO' ) AS activos
FROM mov_clientes_detalle c
STRAIGHT_JOIN tmp_r29_nt x ON x.folio_key = CONVERT( TRIM( c.folio_factura ) USING utf8mb4 )
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND COALESCE( c.origen, '' ) <> 'REMISION'
GROUP BY x.folio_key;
ALTER TABLE tmp_r29_cxc ADD INDEX ( folio_key );


-- -----------------------------------------------------------------------------
-- 4. Posible duplicado de una factura timbrada: mismo cliente y total, +-3 dias.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r29_dup;
CREATE TEMPORARY TABLE tmp_r29_dup AS
SELECT n.folio_key, GROUP_CONCAT( DISTINCT TRIM( f.folio_factura ) ORDER BY f.folio_factura SEPARATOR ' ' ) AS igual_a
FROM tmp_r29_nt2 n
JOIN facturas_historico f
  ON CONVERT( TRIM( COALESCE( f.id_cliente, '' ) ) USING utf8mb4 ) = n.id_cliente
 AND ABS( f.total - n.total ) < 0.01
 AND f.fecha_factura BETWEEN DATE_SUB( n.fecha, INTERVAL 3 DAY ) AND DATE_ADD( n.fecha, INTERVAL 3 DAY )
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.fecha_factura >= @desde
  AND f.estatus = 'T' AND COALESCE( f.uuid, '' ) <> ''
  AND n.id_cliente <> ''
GROUP BY n.folio_key;
ALTER TABLE tmp_r29_dup ADD INDEX ( folio_key );


-- -----------------------------------------------------------------------------
-- 5. Detalle con banderas.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r29;
CREATE TEMPORARY TABLE tmp_r29 AS
SELECT n.folio, n.fecha, n.tipo, n.estatus, n.metodo_pago, n.cliente, n.total, n.caja,
       n.bytes_xml_pac,
       COALESCE( k.tickets, 0 ) AS tickets, k.lista_tickets,
       COALESCE( k.tickets_en_timbrada, 0 ) AS tickets_en_timbrada, k.facturas_timbradas,
       COALESCE( c.cargos, 0 ) AS cxc_cargos, COALESCE( c.abonos, 0 ) AS cxc_abonos,
       COALESCE( c.activos, 0 ) AS cxc_activos,
       d.igual_a AS posible_duplicado_de,
       CASE
         WHEN n.bytes_xml_pac > 0 THEN 'REVISAR: TIENE XML DEL PAC'
         WHEN COALESCE( c.activos, 0 ) > 0 THEN 'REVISAR: MOVIMIENTOS EN CXC'
         WHEN COALESCE( k.tickets, 0 ) = 0 THEN 'SIN TICKET'
         WHEN k.tickets_en_timbrada = k.tickets THEN 'TICKET YA FACTURADO EN OTRA'
         WHEN k.tickets_en_timbrada > 0 THEN 'TICKET FACTURADO EN PARTE'
         ELSE 'TICKET SIN CFDI'
       END AS situacion
FROM tmp_r29_nt n
LEFT JOIN tmp_r29_tks k ON k.folio_key = n.folio_key
LEFT JOIN tmp_r29_cxc c ON c.folio_key = n.folio_key
LEFT JOIN tmp_r29_dup d ON d.folio_key = n.folio_key;


-- =============================================================================
-- RESULTADO 1: resumen por tipo y estatus.
-- =============================================================================
SELECT tipo, estatus, COUNT(*) AS facturas, MIN( fecha ) AS desde, MAX( fecha ) AS hasta,
       SUM( total ) AS importe
FROM tmp_r29
GROUP BY tipo, estatus
ORDER BY tipo, estatus;


-- =============================================================================
-- RESULTADO 2: por mes.
-- =============================================================================
SELECT DATE_FORMAT( fecha, '%Y-%m' ) AS mes, COUNT(*) AS facturas, SUM( total ) AS importe,
       SUM( tickets > 0 ) AS con_ticket
FROM tmp_r29
GROUP BY DATE_FORMAT( fecha, '%Y-%m' )
ORDER BY 1;


-- =============================================================================
-- RESULTADO 3: situacion (ticket, CxC, XML del PAC).
--   TICKET YA FACTURADO EN OTRA : la venta si tiene CFDI (la marca de SIA esta bien).
--   TICKET SIN CFDI             : la venta quedo marcada en SIA sin CFDI.
--   TICKET FACTURADO EN PARTE   : algunos tickets si, otros no.
-- =============================================================================
SELECT situacion, COUNT(*) AS facturas, SUM( total ) AS importe,
       SUM( posible_duplicado_de IS NOT NULL ) AS posibles_duplicados,
       MIN( fecha ) AS desde, MAX( fecha ) AS hasta
FROM tmp_r29
GROUP BY situacion
ORDER BY FIELD( situacion, 'REVISAR: TIENE XML DEL PAC', 'REVISAR: MOVIMIENTOS EN CXC',
                'TICKET SIN CFDI', 'TICKET FACTURADO EN PARTE', 'TICKET YA FACTURADO EN OTRA', 'SIN TICKET' );


-- =============================================================================
-- RESULTADO 4: detalle.
-- =============================================================================
SELECT situacion, folio, fecha, tipo, estatus, metodo_pago, cliente, total, caja,
       lista_tickets, facturas_timbradas, posible_duplicado_de,
       bytes_xml_pac, cxc_cargos, cxc_abonos, cxc_activos
FROM tmp_r29
ORDER BY FIELD( situacion, 'REVISAR: TIENE XML DEL PAC', 'REVISAR: MOVIMIENTOS EN CXC',
                'TICKET SIN CFDI', 'TICKET FACTURADO EN PARTE', 'TICKET YA FACTURADO EN OTRA', 'SIN TICKET' ),
         fecha, folio;
