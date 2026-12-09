-- =============================================================================
-- AUDITORIA CxC - 02 CANCELAR CARGOS DE FACTURAS CANCELADAS (revision 2)
--
-- Marca CANCELADO (saldo 0) el CARGO activo de las facturas que estan
-- canceladas ante el SAT (facturas_historico.estatus = 'X'), igual que
-- CancelarFacturaCxC (ModCxCUtilidades.prg).
--
-- Solo los cargos SIN abonos activos. Los que tienen abonos se listan y NO se
-- tocan: primero hay que resolver sus abonos (script 03, revision manual).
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
-- PASO 1. Lo que se va a cambiar (lectura).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c02_todos;
CREATE TEMPORARY TABLE tmp_c02_todos AS
SELECT d.id_fila AS id_cargo, d.id_cliente, d.folio_factura, d.uuid, d.fecha_factura,
       d.importe_cargo, d.saldo_documento, d.estatus, f.cancel_motivo,
       ( SELECT COUNT(*) FROM mov_clientes_detalle a
         WHERE a.tipo_movimiento = 'ABONO' AND a.estatus <> 'CANCELADO'
           AND a.id_fila_relacionada = d.id_fila ) AS abonos_activos
FROM mov_clientes_detalle d
JOIN facturas_historico f
  ON CONVERT( f.id_empresa USING utf8mb4 ) = CONVERT( d.id_empresa USING utf8mb4 )
 AND CONVERT( f.uuid USING utf8mb4 )       = CONVERT( d.uuid USING utf8mb4 )
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.tipo_movimiento = 'CARGO'
  AND d.estatus <> 'CANCELADO'
  AND COALESCE( d.uuid, '' ) <> ''
  AND f.estatus = 'X';

DROP TEMPORARY TABLE IF EXISTS tmp_c02;
CREATE TEMPORARY TABLE tmp_c02 AS SELECT * FROM tmp_c02_todos WHERE abonos_activos = 0;

SELECT 'SE CANCELARAN' AS accion, COUNT(*) AS cargos, SUM( saldo_documento ) AS saldo_que_sale FROM tmp_c02;
SELECT * FROM tmp_c02 ORDER BY fecha_factura, folio_factura;

SELECT 'NO SE TOCAN: tienen abonos activos (ver script 03)' AS accion, t.* FROM tmp_c02_todos t
WHERE t.abonos_activos > 0 ORDER BY t.fecha_factura;


-- -----------------------------------------------------------------------------
-- PASO 2. Cancelar los cargos.
-- -----------------------------------------------------------------------------
START TRANSACTION;

UPDATE mov_clientes_detalle
SET estatus = 'CANCELADO',
    saldo_documento = 0,
    observaciones = RIGHT( CONCAT_WS( ' | ', observaciones,
                    CONCAT( 'AUDITORIA CxC ', CURDATE(), ': factura cancelada ante el SAT (X), cargo cancelado por script 02' ) ), 500 )
WHERE id_fila IN ( SELECT id_cargo FROM tmp_c02 )
  AND tipo_movimiento = 'CARGO'
  AND estatus <> 'CANCELADO';

SELECT ROW_COUNT() AS cargos_cancelados;


-- -----------------------------------------------------------------------------
-- PASO 3. Reconstruir el maestro.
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
SELECT COUNT(*) AS cargos_seleccionados_aun_activos
FROM mov_clientes_detalle
WHERE id_fila IN ( SELECT id_cargo FROM tmp_c02 ) AND estatus <> 'CANCELADO';

-- Revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
