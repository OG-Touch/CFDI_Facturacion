-- =============================================================================
-- AUDITORIA CxC - 20 REPORTE DE DOCUMENTOS PENDIENTES POR CLIENTE (solo lectura)
--
-- Facturas y remisiones con saldo (cargos activos de CxC), ordenadas por
-- cliente y fecha, para que los contadores marquen cuales ya estan cobradas.
-- Las tres ultimas columnas salen vacias para llenarlas en Excel.
-- Vencimiento con la misma regla de la pantalla (fecha_vencimiento, o
-- fecha_factura + dias_credito).
--
-- Uso: ejecutar y exportar cada resultado a Excel (HeidiSQL: clic derecho en
-- la cuadricula -> Exportar datos de la cuadricula -> Excel / CSV).
-- No modifica nada. MariaDB 10.10. Sin acentos.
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
-- 1. DETALLE: un renglon por documento pendiente.
-- -----------------------------------------------------------------------------
SELECT x.id_cliente, x.cliente, x.rfc,
       x.tipo, x.folio, x.fecha, x.vencimiento,
       IF( x.vencimiento < CURDATE(), DATEDIFF( CURDATE(), x.vencimiento ), 0 ) AS dias_vencido,
       CASE WHEN x.vencimiento IS NULL      THEN 'SIN FECHA'
            WHEN x.vencimiento <  CURDATE() THEN 'VENCIDO'
            ELSE 'VIGENTE' END AS situacion,
       x.importe, x.abonado, x.saldo, x.uuid,
       '' AS cobrada_s_n, '' AS fecha_cobro, '' AS observaciones_contador
FROM (
   SELECT d.id_cliente,
          COALESCE( NULLIF( TRIM( m.nombre_cliente ), '' ), d.nombre_cliente ) AS cliente,
          COALESCE( NULLIF( TRIM( m.rfc_cliente ), '' ), d.rfc_cliente ) AS rfc,
          CASE WHEN d.origen = 'REMISION' OR COALESCE( d.uuid, '' ) = '' THEN 'REMISION'
               ELSE 'FACTURA' END AS tipo,
          d.folio_factura AS folio,
          d.fecha_factura AS fecha,
          COALESCE( d.fecha_vencimiento,
                    DATE_ADD( d.fecha_factura, INTERVAL COALESCE( d.dias_credito, 0 ) DAY ) ) AS vencimiento,
          d.importe_cargo AS importe,
          d.importe_cargo - d.saldo_documento AS abonado,
          d.saldo_documento AS saldo,
          COALESCE( d.uuid, '' ) AS uuid
   FROM mov_clientes_detalle d
   LEFT JOIN mov_clientes_maestro m
          ON CONVERT( m.id_empresa USING utf8mb4 ) = CONVERT( d.id_empresa USING utf8mb4 )
         AND CONVERT( m.id_cliente USING utf8mb4 ) = CONVERT( d.id_cliente USING utf8mb4 )
   WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
     AND d.tipo_movimiento = 'CARGO'
     AND COALESCE( d.estatus, '' ) <> 'CANCELADO'
     AND d.saldo_documento > 0.005
) x
ORDER BY x.cliente, x.id_cliente, x.fecha, x.folio;


-- -----------------------------------------------------------------------------
-- 2. TOTALES POR CLIENTE (para cuadrar contra el detalle).
-- -----------------------------------------------------------------------------
SELECT d.id_cliente,
       MAX( d.nombre_cliente ) AS cliente,
       MAX( d.rfc_cliente ) AS rfc,
       SUM( CASE WHEN d.origen = 'REMISION' OR COALESCE( d.uuid, '' ) = '' THEN 0 ELSE 1 END ) AS facturas,
       SUM( CASE WHEN d.origen = 'REMISION' OR COALESCE( d.uuid, '' ) = '' THEN 1 ELSE 0 END ) AS remisiones,
       SUM( d.saldo_documento ) AS saldo,
       SUM( CASE WHEN COALESCE( d.fecha_vencimiento,
                      DATE_ADD( d.fecha_factura, INTERVAL COALESCE( d.dias_credito, 0 ) DAY ) ) < CURDATE()
                 THEN d.saldo_documento ELSE 0 END ) AS vencido
FROM mov_clientes_detalle d
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.tipo_movimiento = 'CARGO'
  AND COALESCE( d.estatus, '' ) <> 'CANCELADO'
  AND d.saldo_documento > 0.005
GROUP BY d.id_cliente
ORDER BY cliente, d.id_cliente;


-- -----------------------------------------------------------------------------
-- 3. GRAN TOTAL.
-- -----------------------------------------------------------------------------
SELECT COUNT( DISTINCT d.id_cliente ) AS clientes,
       COUNT(*) AS documentos,
       SUM( d.saldo_documento ) AS cartera
FROM mov_clientes_detalle d
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.tipo_movimiento = 'CARGO'
  AND COALESCE( d.estatus, '' ) <> 'CANCELADO'
  AND d.saldo_documento > 0.005;
