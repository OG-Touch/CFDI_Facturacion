-- =============================================================================
-- AUDITORIA CxC - 03 ABONOS ACTIVOS EN CARGOS / FACTURAS CANCELADAS (revision 3)
--
-- SOLO LECTURA. No se corrige con script: cada abono es dinero recibido y la
-- decision depende del caso:
--
--   a) La factura se cancelo con motivo 01 (sustitucion): el pago corresponde a
--      la factura que la sustituye. Hay que pasar el abono al cargo nuevo
--      (Abonos de CxC: cancelar el pago y volver a aplicarlo a la factura nueva).
--   b) La factura se cancelo sin sustitucion (02, 03, 04) y el pago si se
--      recibio: queda como saldo a favor del cliente; cancelar el pago en CxC
--      y aplicarlo a otra factura del cliente.
--   c) El pago nunca se recibio (se capturo por error): cancelar el pago en CxC.
--
-- Las cancelaciones se hacen desde el sistema (CxC > Cancelar pago), para que
-- quede el REP, la bitacora y el maestro como los deja el sistema.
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

SELECT DISTINCT
       a.id_pago, p.estatus AS estatus_pago, p.uuid_pago AS uuid_rep, p.fecha_pago, p.importe_pago,
       a.id_fila AS id_abono, a.origen, a.id_cliente, a.folio_factura, a.uuid AS uuid_factura,
       a.importe_abono, a.fecha_movimiento,
       c.id_fila AS id_cargo, c.estatus AS estatus_cargo,
       f.estatus AS estatus_factura, f.cancel_motivo, f.cancel_folio_sustitucion,
       IF( c.estatus = 'CANCELADO', 'CARGO CANCELADO', 'FACTURA CANCELADA' ) AS motivo
FROM mov_clientes_detalle a
LEFT JOIN mov_clientes_detalle c
       ON c.id_fila = a.id_fila_relacionada AND c.tipo_movimiento = 'CARGO'
LEFT JOIN facturas_historico f
       ON COALESCE( NULLIF( a.uuid_relacionado, '' ), a.uuid, '' ) <> ''
      AND CONVERT( f.id_empresa USING utf8mb4 ) = CONVERT( a.id_empresa USING utf8mb4 )
      AND CONVERT( f.uuid USING utf8mb4 ) = CONVERT( COALESCE( NULLIF( a.uuid_relacionado, '' ), a.uuid ) USING utf8mb4 )
LEFT JOIN mov_clientes_pagos p
       ON p.id_pago = a.id_pago
      AND CONVERT( p.id_empresa USING utf8mb4 ) = CONVERT( a.id_empresa USING utf8mb4 )
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND a.estatus <> 'CANCELADO'
  AND ( c.estatus = 'CANCELADO' OR f.estatus = 'X' )
ORDER BY f.cancel_motivo, a.id_cliente, a.id_pago, a.id_fila;
