-- =============================================================================
-- AUDITORIA CxC - 23 EXPORTAR FACTURAS CON SALDO PARA LA CARGA INICIAL DE PAGOS
--                  (solo lectura)
--
-- Lista los cargos activos con saldo (facturas y remisiones) para que los
-- contadores marquen cuales ya estaban pagadas antes de usar CxC. Lo que
-- marquen se carga con 24_carga_inicial_pagos.sql.
--
-- Uso:
--   1. Ejecutar y exportar el resultado 1 a Excel
--      (HeidiSQL: clic derecho en la cuadricula -> Exportar datos de la
--      cuadricula -> Excel / CSV).
--   2. Los contadores llenan las columnas N a R:
--        N pagada_s_n     S = ya estaba pagada (total o parcial)
--        O fecha_pago     fecha del pago (AAAA-MM-DD o DD/MM/AAAA)
--        P forma_pago     clave SAT de 2 digitos: 01 efectivo, 02 cheque,
--                         03 transferencia, 04 tarjeta de credito, 28 debito...
--                         (no 99)
--        Q importe_pagado sin comas, punto decimal. Si hubo varios pagos,
--                         copiar el renglon una vez por pago.
--        R observaciones  libre
--   3. En la columna S poner esta formula y copiarla hacia abajo (Excel en
--      espanol):
--        =SI(N2="S","( '"&A2&"', '"&TEXTO(O2,"aaaa-mm-dd")&"', '"&TEXTO(P2,"00")&"', "&TEXTO(Q2,"0.00")&" ),","")
--      Cada renglon marcado queda como:  ( 'B00046536', '2026-11-20', '03', 2342.80 ),
--      Esos renglones se pegan en la LISTA DE PAGOS del script 24.
--
-- tiene_rep = SI: la factura ya tiene un REP timbrado hecho fuera de CxC.
-- Para esas conviene registrar el pago en Abonos y ligarlo con el script 22
-- (asi, si se cancela el REP, CxC lo revierte). El 24 tambien las acepta,
-- pero el abono queda sin ligar al REP.
--
-- No modifica nada. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas (cat_empresas con el RFC cambiado)
-- usar: SET @rfc := 'XIA190128J61';
SET @rfc := 'MOEL950228RS9';
SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SELECT @emp AS empresa, CURDATE() AS fecha_corte;
SELECT COUNT(*) AS empresas_con_ese_rfc,
       IF( COUNT(*) = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc. NO CONTINUAR ***' ) AS revision_empresa
FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc;


-- -----------------------------------------------------------------------------
-- REP timbrados por UUID de factura.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c23_rep;
CREATE TEMPORARY TABLE tmp_c23_rep AS
SELECT CONVERT( dc.uuid USING utf8mb4 ) AS uuid_factura,
       GROUP_CONCAT( DISTINCT TRIM( r.folio_factura ) ORDER BY r.fecha_factura SEPARATOR ', ' ) AS folios_rep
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


-- -----------------------------------------------------------------------------
-- 1. LISTA (exportar a Excel). Columnas A..R en este orden.
-- -----------------------------------------------------------------------------
SELECT TRIM( d.folio_factura ) AS folio,
       d.fecha_factura AS fecha,
       d.id_cliente,
       d.nombre_cliente AS cliente,
       d.rfc_cliente AS rfc,
       CASE WHEN d.origen = 'REMISION' OR COALESCE( d.uuid, '' ) = '' THEN 'REMISION'
            ELSE 'FACTURA' END AS tipo,
       d.importe_cargo AS total,
       d.importe_cargo - d.saldo_documento AS abonado,
       d.saldo_documento AS saldo,
       COALESCE( d.fecha_vencimiento,
                 DATE_ADD( d.fecha_factura, INTERVAL COALESCE( d.dias_credito, 0 ) DAY ) ) AS vencimiento,
       GREATEST( DATEDIFF( CURDATE(), COALESCE( d.fecha_vencimiento,
                 DATE_ADD( d.fecha_factura, INTERVAL COALESCE( d.dias_credito, 0 ) DAY ) ) ), 0 ) AS dias_vencido,
       IF( r.uuid_factura IS NULL, 'NO', 'SI' ) AS tiene_rep,
       COALESCE( r.folios_rep, '' ) AS folios_rep,
       '' AS pagada_s_n, '' AS fecha_pago, '' AS forma_pago, '' AS importe_pagado,
       '' AS observaciones
FROM mov_clientes_detalle d
LEFT JOIN tmp_c23_rep r ON r.uuid_factura = CONVERT( d.uuid USING utf8mb4 )
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.tipo_movimiento = 'CARGO'
  AND COALESCE( d.estatus, '' ) <> 'CANCELADO'
  AND d.saldo_documento > 0.005
ORDER BY d.nombre_cliente, d.id_cliente, d.fecha_factura, d.folio_factura;


-- -----------------------------------------------------------------------------
-- 2. Totales (para cuadrar contra el Excel).
-- -----------------------------------------------------------------------------
SELECT COUNT(*) AS documentos,
       SUM( CASE WHEN d.origen = 'REMISION' OR COALESCE( d.uuid, '' ) = '' THEN 0 ELSE 1 END ) AS facturas,
       SUM( CASE WHEN d.origen = 'REMISION' OR COALESCE( d.uuid, '' ) = '' THEN 1 ELSE 0 END ) AS remisiones,
       COUNT( DISTINCT d.id_cliente ) AS clientes,
       SUM( d.saldo_documento ) AS saldo
FROM mov_clientes_detalle d
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.tipo_movimiento = 'CARGO'
  AND COALESCE( d.estatus, '' ) <> 'CANCELADO'
  AND d.saldo_documento > 0.005;
