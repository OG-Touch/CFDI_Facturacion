-- =============================================================================
-- AUDITORIA CxC - 21 LISTA DE FACTURAS PPD SIN CARGO EN UN PERIODO (solo lectura)
--
-- Para los contadores: facturas PPD timbradas y vigentes del periodo que no
-- tienen cargo en CxC, con sus REP timbrados (si los hay), para que marquen
-- cuales siguen pendientes. Los folios marcados como pendientes se pasan al
-- script 01 (lista de folios).
--
-- Exportar el resultado 1 a Excel (HeidiSQL: clic derecho en la cuadricula ->
-- Exportar datos de la cuadricula). Los contadores ponen S en la columna N
-- (sigue_pendiente_s_n) y en la columna P esta formula, copiada hacia abajo:
--     =SI(N2="S","( '"&A2&"' ),","")
-- Esos renglones se pegan en la LISTA DE FOLIOS del 01.
-- No modifica nada. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas (cat_empresas con el RFC cambiado)
-- usar: SET @rfc := 'XIA190128J61';
SET @rfc := 'MOEL950228RS9';
SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @desde := '2026-11-01';
SET @hasta := CURDATE();
SELECT @emp AS empresa, @desde AS desde, @hasta AS hasta;
SELECT COUNT(*) AS empresas_con_ese_rfc,
       IF( COUNT(*) = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc. NO CONTINUAR ***' ) AS revision_empresa
FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc;


-- -----------------------------------------------------------------------------
-- REP timbrados por factura (UUID del documento relacionado).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c21_rep;
CREATE TEMPORARY TABLE tmp_c21_rep AS
SELECT CONVERT( dc.uuid USING utf8mb4 ) AS uuid_factura,
       COUNT( DISTINCT r.uuid ) AS reps,
       GROUP_CONCAT( DISTINCT CONCAT( TRIM( r.folio_factura ), ' (', r.fecha_factura, ')' )
                     ORDER BY r.fecha_factura SEPARATOR ', ' ) AS folios_rep,
       SUM( dc.importe_pago ) AS pagado_segun_rep,
       MIN( dc.saldo_insoluto ) AS ultimo_saldo_insoluto,
       SUM( CASE WHEN COALESCE( dc.id_pago_cxc, 0 ) > 0 THEN 1 ELSE 0 END ) AS renglones_ligados_cxc
FROM det_complemento_pagos dc
JOIN facturas_historico r
  ON CONVERT( r.id_empresa USING utf8mb4 )    = CONVERT( dc.id_empresa USING utf8mb4 )
 AND CONVERT( r.folio_factura USING utf8mb4 ) = CONVERT( dc.folio_factura USING utf8mb4 )
 AND r.fecha_factura = dc.fecha_factura
 AND r.tipo_comprobante = 'P'
 AND r.estatus = 'T'
WHERE CONVERT( dc.id_empresa USING utf8mb4 ) = @emp
GROUP BY CONVERT( dc.uuid USING utf8mb4 );


-- -----------------------------------------------------------------------------
-- 1. LISTA (exportar a Excel).
-- -----------------------------------------------------------------------------
SELECT f.folio_factura AS folio, f.fecha_factura AS fecha,
       f.id_cliente, f.nom_cliente AS cliente, f.rfc_cliente AS rfc,
       f.total, f.dias_credito,
       DATE_ADD( f.fecha_factura, INTERVAL COALESCE( f.dias_credito, 0 ) DAY ) AS vencimiento,
       IF( COALESCE( r.reps, 0 ) > 0, 'SI', 'NO' ) AS tiene_rep,
       COALESCE( r.folios_rep, '' ) AS folios_rep,
       COALESCE( r.pagado_segun_rep, 0 ) AS pagado_segun_rep,
       r.ultimo_saldo_insoluto,
       f.uuid,
       '' AS sigue_pendiente_s_n, '' AS observaciones_contador
FROM facturas_historico f
LEFT JOIN tmp_c21_rep r ON r.uuid_factura = CONVERT( f.uuid USING utf8mb4 )
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.fecha_factura BETWEEN @desde AND @hasta
  AND f.estatus = 'T'
  AND UPPER( TRIM( f.tipo_cfdi ) ) = 'NORMAL'
  AND UPPER( TRIM( COALESCE( f.tipo_comprobante, '' ) ) ) NOT IN ( 'E', 'P' )   -- NC y REP no llevan cargo
  AND UPPER( LEFT( TRIM( f.metodo_pago ), 3 ) ) = 'PPD'
  AND COALESCE( f.uuid, '' ) <> ''
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_detalle d
                   WHERE d.tipo_movimiento = 'CARGO'
                     AND CONVERT( d.id_empresa USING utf8mb4 ) = CONVERT( f.id_empresa USING utf8mb4 )
                     AND CONVERT( d.uuid USING utf8mb4 )       = CONVERT( f.uuid USING utf8mb4 ) )
ORDER BY f.fecha_factura, f.folio_factura;


-- -----------------------------------------------------------------------------
-- 2. Datos para investigar como se timbraron sin cargo (las posteriores al
--    11-nov): dias_credito NULL, id_cliente vacio, hora de timbrado, si se
--    grabo xml_pac (exe del 24-nov en adelante) y si hay otro cargo con el
--    mismo folio (UUID distinto).
-- -----------------------------------------------------------------------------
SELECT f.folio_factura, f.fecha_factura, f.fecha_timbrado,
       f.tipo_comprobante, f.tipo_cfdi, f.metodo_pago, f.forma_pago,
       IF( f.dias_credito IS NULL, 'NULL', f.dias_credito ) AS dias_credito,
       IF( COALESCE( f.id_cliente, '' ) = '', 'VACIO', f.id_cliente ) AS id_cliente,
       IF( f.xml_pac IS NULL, 'NO', 'SI' ) AS tiene_xml_pac,
       ( SELECT GROUP_CONCAT( CONCAT( d.id_fila, ' ', COALESCE( d.estatus, '' ), ' ', COALESCE( d.uuid, '' ) ) SEPARATOR '; ' )
         FROM mov_clientes_detalle d
         WHERE d.tipo_movimiento = 'CARGO'
           AND CONVERT( d.id_empresa USING utf8mb4 )    = CONVERT( f.id_empresa USING utf8mb4 )
           AND CONVERT( d.folio_factura USING utf8mb4 ) = CONVERT( f.folio_factura USING utf8mb4 ) ) AS cargos_con_ese_folio
FROM facturas_historico f
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.fecha_factura > '2026-11-11' AND f.fecha_factura <= @hasta
  AND f.estatus = 'T'
  AND UPPER( TRIM( f.tipo_cfdi ) ) = 'NORMAL'
  AND UPPER( TRIM( COALESCE( f.tipo_comprobante, '' ) ) ) NOT IN ( 'E', 'P' )   -- NC y REP no llevan cargo
  AND UPPER( LEFT( TRIM( f.metodo_pago ), 3 ) ) = 'PPD'
  AND COALESCE( f.uuid, '' ) <> ''
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_detalle d
                   WHERE d.tipo_movimiento = 'CARGO'
                     AND CONVERT( d.id_empresa USING utf8mb4 ) = CONVERT( f.id_empresa USING utf8mb4 )
                     AND CONVERT( d.uuid USING utf8mb4 )       = CONVERT( f.uuid USING utf8mb4 ) )
ORDER BY f.fecha_factura, f.folio_factura;
