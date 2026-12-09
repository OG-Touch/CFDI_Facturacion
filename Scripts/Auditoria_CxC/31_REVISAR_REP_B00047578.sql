-- =============================================================================
-- 31 REVISAR REP B00047578 CONTRA NC B00047575 (SOLO LECTURA)
--
-- Pedido 2026-12-09: la NC B00047575 y el REP B00047578 son del mismo cliente.
-- Se revisa que el REP use el criterio b (saldo anterior = total de la factura
-- menos las NC aplicadas antes, cat_empresas.rep_saldo_anterior = MENOS_NC),
-- que el saldo insoluto = saldo anterior - pagado, y que el cargo de CxC de
-- cada factura quedo con el saldo correcto.
--
-- RESULTADOS:
--   1. Criterio de la empresa.
--   2. Encabezados del REP y de la NC (facturas_historico).
--   3. Renglones del REP (det_complemento_pagos).
--   4. Renglones de la NC (facturas relacionadas e importe aplicado).
--   5. Por factura del REP: total, NC, pagos y lo esperado vs lo grabado.
--   6. Cargos y abonos de CxC de esas facturas.
-- No cambia nada: solo tablas TEMPORARY. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

SET @rfc := 'MOEL950228RS9';
SET @rep := 'B00047578';
SET @nc  := 'B00047575';

SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );

-- 1. Criterio del saldo anterior (MENOS_NC = criterio b).
SELECT @emp AS empresa, rep_saldo_anterior
  FROM cat_empresas WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp;

-- 2. Encabezados.
SELECT folio_factura, fecha_factura, tipo_comprobante, estatus, uuid,
       rfc_cliente, total
  FROM facturas_historico
 WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
   AND CONVERT( folio_factura USING utf8mb4 ) IN ( @rep, @nc );

-- 3. Renglones del REP.
DROP TEMPORARY TABLE IF EXISTS tmp_r31_rep;
CREATE TEMPORARY TABLE tmp_r31_rep AS
SELECT CONVERT( d.uuid USING utf8mb4 ) AS uuid_key, d.folio_interno, d.uuid,
       d.fecha_pago, d.num_parcialidad, d.saldo_anterior, d.importe_pago,
       d.saldo_insoluto, d.id_pago_cxc
  FROM det_complemento_pagos d
 WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
   AND CONVERT( d.folio_factura USING utf8mb4 ) = @rep;
SELECT folio_interno, uuid, fecha_pago, num_parcialidad, saldo_anterior,
       importe_pago, saldo_insoluto,
       ROUND( saldo_anterior - importe_pago - saldo_insoluto, 2 ) AS dif_insoluto,
       id_pago_cxc
  FROM tmp_r31_rep;

-- 4. Renglones de la NC.
SELECT d.folio_interno, d.uuid, d.importe_aplicado_cxc, d.id_fila_cxc
  FROM det_complemento_pagos d
 WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
   AND CONVERT( d.folio_factura USING utf8mb4 ) = @nc;

-- 5. Por factura del REP: lo esperado con criterio b.
--    nc_timbradas: NC timbradas (con UUID, no canceladas) aplicadas a la factura.
--    rep_previos: pagado en otros REP timbrados de parcialidad menor.
SELECT r.folio_interno, r.num_parcialidad,
       f.total AS total_factura,
       ( SELECT COALESCE( SUM( n.importe_aplicado_cxc ), 0 )
           FROM det_complemento_pagos n
           JOIN facturas_historico h
             ON h.id_empresa = n.id_empresa AND h.folio_factura = n.folio_factura
          WHERE CONVERT( n.id_empresa USING utf8mb4 ) = @emp
            AND CONVERT( n.uuid USING utf8mb4 ) = r.uuid_key
            AND h.tipo_comprobante = 'E'
            AND COALESCE( h.uuid, '' ) <> '' AND COALESCE( h.estatus, '' ) <> 'C' ) AS nc_timbradas,
       ( SELECT COALESCE( SUM( p.importe_pago ), 0 )
           FROM det_complemento_pagos p
           JOIN facturas_historico h
             ON h.id_empresa = p.id_empresa AND h.folio_factura = p.folio_factura
          WHERE CONVERT( p.id_empresa USING utf8mb4 ) = @emp
            AND CONVERT( p.uuid USING utf8mb4 ) = r.uuid_key
            AND h.tipo_comprobante = 'P'
            AND CONVERT( p.folio_factura USING utf8mb4 ) <> @rep
            AND COALESCE( h.uuid, '' ) <> '' AND COALESCE( h.estatus, '' ) <> 'C'
            AND p.num_parcialidad < r.num_parcialidad ) AS rep_previos,
       r.saldo_anterior AS saldo_ant_grabado,
       r.importe_pago, r.saldo_insoluto AS insoluto_grabado
  FROM tmp_r31_rep r
  LEFT JOIN facturas_historico f
    ON CONVERT( f.id_empresa USING utf8mb4 ) = @emp
   AND CONVERT( f.uuid USING utf8mb4 ) = r.uuid_key
   AND f.tipo_comprobante = 'I';
-- Esperado: saldo_ant_grabado = total_factura - nc_timbradas - rep_previos
--           insoluto_grabado  = saldo_ant_grabado - importe_pago

-- 6. CxC de esas facturas (cargo y sus abonos).
--    Copia de los UUID: MariaDB no deja abrir dos veces la misma TEMPORARY.
DROP TEMPORARY TABLE IF EXISTS tmp_r31_u1;
CREATE TEMPORARY TABLE tmp_r31_u1 AS SELECT DISTINCT uuid_key FROM tmp_r31_rep;
DROP TEMPORARY TABLE IF EXISTS tmp_r31_u2;
CREATE TEMPORARY TABLE tmp_r31_u2 AS SELECT DISTINCT uuid_key FROM tmp_r31_rep;
SELECT c.id_fila, c.tipo_movimiento, c.folio_factura, c.fecha_factura,
       c.fecha_movimiento, c.importe_cargo, c.importe_abono, c.saldo_documento,
       c.estatus, c.id_fila_relacionada, c.concepto, c.clave_movimiento
  FROM mov_clientes_detalle c
 WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
   AND ( CONVERT( c.uuid USING utf8mb4 ) IN ( SELECT uuid_key FROM tmp_r31_u1 )
         OR c.id_fila_relacionada IN (
              SELECT x.id_fila FROM mov_clientes_detalle x
               WHERE CONVERT( x.id_empresa USING utf8mb4 ) = @emp
                 AND x.tipo_movimiento = 'CARGO'
                 AND CONVERT( x.uuid USING utf8mb4 ) IN ( SELECT uuid_key FROM tmp_r31_u2 ) ) )
 ORDER BY COALESCE( c.id_fila_relacionada, c.id_fila ), c.id_fila;
-- Esperado: saldo_documento del CARGO = importe_cargo - abonos no cancelados
--           (NC B00047575 y pago del REP incluidos).
