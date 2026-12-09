-- =============================================================================
-- AUDITORIA CxC - 09 y 10 (SOLO LECTURA, revision manual)
--
-- 09. REP timbrados sin pago en CxC: son complementos hechos fuera de CxC
--     (proceso manual de SIA). Sus facturas pueden seguir con saldo en CxC
--     aunque el cliente ya pago. No se corrigen con script: hay que decidir por
--     REP si se registra el pago en CxC (Abonos, sin volver a timbrar) o si la
--     factura no lleva control en CxC. La columna facturas_en_cxc ayuda a decidir.
--
-- 10. clave_movimiento duplicadas: cada clave identifica un movimiento unico
--     (FACTURA|uuid, ABONO|pago|cargo, REMISION|...). Un duplicado es un
--     movimiento grabado dos veces: revisar cual es el bueno antes de cancelar
--     el otro. Si existe un indice UNICO sobre clave_movimiento no puede haber.
--
-- MariaDB 10.10. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas (cat_empresas con el RFC cambiado)
-- usar: SET @rfc := 'XIA190128J61';
SET @rfc := 'MOEL950228RS9';
SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SELECT @emp AS empresa;
SELECT COUNT(*) AS empresas_con_ese_rfc,
       IF( COUNT(*) = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc. NO CONTINUAR ***' ) AS revision_empresa
FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc;

-- 09. REP sin pago en CxC, con las facturas que pagan y si estan en CxC.
SELECT f.folio_factura AS folio_rep, f.fecha_factura, f.uuid AS uuid_rep, f.id_cliente, f.nom_cliente,
       COUNT( DISTINCT dc.uuid ) AS facturas_pagadas,
       SUM( IF( d.id_fila IS NOT NULL, 1, 0 ) ) AS facturas_en_cxc,
       SUM( IF( d.estatus IN ( 'PENDIENTE', 'PARCIAL' ), d.saldo_documento, 0 ) ) AS saldo_abierto_en_cxc,
       GROUP_CONCAT( DISTINCT dc.uuid ) AS uuid_facturas
FROM facturas_historico f
LEFT JOIN det_complemento_pagos dc
       ON CONVERT( dc.id_empresa USING utf8mb4 )    = CONVERT( f.id_empresa USING utf8mb4 )
      AND CONVERT( dc.folio_factura USING utf8mb4 ) = CONVERT( f.folio_factura USING utf8mb4 )
      AND dc.fecha_factura = f.fecha_factura
LEFT JOIN mov_clientes_detalle d
       ON d.tipo_movimiento = 'CARGO'
      AND CONVERT( d.id_empresa USING utf8mb4 ) = CONVERT( f.id_empresa USING utf8mb4 )
      AND CONVERT( d.uuid USING utf8mb4 )       = CONVERT( dc.uuid USING utf8mb4 )
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.tipo_comprobante = 'P'
  AND f.estatus = 'T'
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_pagos p
                   WHERE CONVERT( p.id_empresa USING utf8mb4 ) = CONVERT( f.id_empresa USING utf8mb4 )
                     AND CONVERT( p.uuid_pago USING utf8mb4 )  = CONVERT( f.uuid USING utf8mb4 ) )
  AND NOT EXISTS ( SELECT 1 FROM det_complemento_pagos x
                   WHERE CONVERT( x.id_empresa USING utf8mb4 )    = CONVERT( f.id_empresa USING utf8mb4 )
                     AND CONVERT( x.folio_factura USING utf8mb4 ) = CONVERT( f.folio_factura USING utf8mb4 )
                     AND x.fecha_factura = f.fecha_factura
                     AND COALESCE( x.id_pago_cxc, 0 ) > 0 )
GROUP BY f.folio_factura, f.fecha_factura, f.uuid, f.id_cliente, f.nom_cliente
ORDER BY saldo_abierto_en_cxc DESC, f.fecha_factura;

-- 10. clave_movimiento duplicadas, con cada movimiento.
SELECT d.clave_movimiento, d.id_fila, d.tipo_movimiento, d.origen, d.id_cliente, d.folio_factura, d.uuid,
       d.id_pago, d.importe_cargo, d.importe_abono, d.saldo_documento, d.estatus, d.fecha_movimiento
FROM mov_clientes_detalle d
JOIN ( SELECT clave_movimiento FROM mov_clientes_detalle
       WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND COALESCE( clave_movimiento, '' ) <> ''
       GROUP BY clave_movimiento HAVING COUNT(*) > 1 ) k
  ON k.clave_movimiento = d.clave_movimiento
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
ORDER BY d.clave_movimiento, d.id_fila;
