-- =============================================================================
-- AUDITORIA CxC - 11 FECHA DE VENCIMIENTO DE CARGOS (revision 11)
--
-- Llena fecha_vencimiento de los CARGOS activos que no la tienen:
--   fecha_factura + dias_credito (0 si no tiene), igual que GenerarCargoCxC.
-- dias_credito = 0 NO se cambia: es una condicion comercial del cliente; solo
-- se lista para que se revise (y se corrija en el cliente / la factura).
-- Afecta el saldo VENCIDO del maestro, no la cartera total.
--
-- Repetible. Termina con la transaccion ABIERTA. MariaDB 10.10. Sin acentos.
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


-- -----------------------------------------------------------------------------
-- PASO 1. Lectura.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c11;
CREATE TEMPORARY TABLE tmp_c11 AS
SELECT id_fila AS id_cargo, id_cliente, folio_factura, uuid, fecha_factura, dias_credito, saldo_documento,
       DATE_ADD( fecha_factura, INTERVAL COALESCE( dias_credito, 0 ) DAY ) AS vencimiento_nuevo
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND tipo_movimiento = 'CARGO'
  AND estatus <> 'CANCELADO'
  AND fecha_vencimiento IS NULL;

SELECT 'SE LLENARA fecha_vencimiento' AS accion, COUNT(*) AS cargos, SUM( saldo_documento ) AS saldo FROM tmp_c11;
SELECT * FROM tmp_c11 ORDER BY fecha_factura;

SELECT 'REVISAR: cargos activos con dias_credito 0 (no se cambian)' AS accion,
       id_fila AS id_cargo, id_cliente, folio_factura, fecha_factura, fecha_vencimiento, saldo_documento
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO'
  AND COALESCE( dias_credito, 0 ) = 0
ORDER BY id_cliente, fecha_factura;


-- -----------------------------------------------------------------------------
-- PASO 2. Llenar.
-- -----------------------------------------------------------------------------
START TRANSACTION;

UPDATE mov_clientes_detalle c
JOIN tmp_c11 t ON t.id_cargo = c.id_fila
SET c.fecha_vencimiento = t.vencimiento_nuevo
WHERE c.fecha_vencimiento IS NULL;

SELECT ROW_COUNT() AS cargos_con_vencimiento;


-- -----------------------------------------------------------------------------
-- PASO 3. Reconstruir el maestro (saldo vencido).
-- -----------------------------------------------------------------------------
-- >>> RECONSTRUIR MAESTRO (inicio del bloque) ---------------------------------
INSERT INTO mov_clientes_maestro
       ( id_empresa, id_cliente, rfc_cliente, nombre_cliente, limite_credito, dias_credito,
         cargos, abonos, saldo, saldo_vencido, fecha_actualizacion )
SELECT d.id_empresa, d.id_cliente, MAX( d.rfc_cliente ), MAX( d.nombre_cliente ), 0, 0,
       0, 0, 0, 0, NOW()
FROM mov_clientes_detalle d
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_maestro m
                   WHERE CONVERT( m.id_empresa USING utf8mb4 ) = CONVERT( d.id_empresa USING utf8mb4 )
                     AND CONVERT( m.id_cliente USING utf8mb4 ) = CONVERT( d.id_cliente USING utf8mb4 ) )
GROUP BY d.id_empresa, d.id_cliente;

UPDATE mov_clientes_maestro m
LEFT JOIN ( SELECT id_empresa, id_cliente,
                   SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN importe_cargo   ELSE 0 END ) AS cargos,
                   SUM( CASE WHEN tipo_movimiento = 'ABONO' AND estatus <> 'CANCELADO' THEN importe_abono   ELSE 0 END ) AS abonos,
                   SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN saldo_documento ELSE 0 END ) AS saldo,
                   SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO'
                              AND saldo_documento > 0 AND fecha_vencimiento < CURDATE()
                             THEN saldo_documento ELSE 0 END ) AS saldo_vencido,
                   MAX( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN fecha_factura    END ) AS ultima_compra,
                   MAX( CASE WHEN tipo_movimiento = 'ABONO' AND estatus <> 'CANCELADO' THEN fecha_movimiento END ) AS ultimo_abono
            FROM mov_clientes_detalle
            WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
            GROUP BY id_empresa, id_cliente ) t
       ON CONVERT( t.id_empresa USING utf8mb4 ) = CONVERT( m.id_empresa USING utf8mb4 )
      AND CONVERT( t.id_cliente USING utf8mb4 ) = CONVERT( m.id_cliente USING utf8mb4 )
SET m.cargos              = COALESCE( t.cargos, 0 ),
    m.abonos              = COALESCE( t.abonos, 0 ),
    m.saldo               = COALESCE( t.saldo, 0 ),
    m.saldo_vencido       = COALESCE( t.saldo_vencido, 0 ),
    m.ultima_compra       = t.ultima_compra,
    m.ultimo_abono        = t.ultimo_abono,
    m.fecha_actualizacion = NOW()
WHERE CONVERT( m.id_empresa USING utf8mb4 ) = @emp;
-- <<< RECONSTRUIR MAESTRO (fin del bloque) ------------------------------------


-- -----------------------------------------------------------------------------
-- PASO 4. Verificacion: debe salir 0.
-- -----------------------------------------------------------------------------
SELECT COUNT(*) AS cargos_activos_sin_vencimiento
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' AND fecha_vencimiento IS NULL;

-- Revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
