-- =============================================================================
-- AUDITORIA CxC - 07 PAGOS 'COMPLEMENTO GENERADO' CON REP YA TIMBRADO (revision 7)
--
-- Marca TIMBRADO el pago, con uuid_pago y fecha_timbrado del REP, igual que
-- ActualizarPagosCxCDeREP (ModCxCUtilidades.prg). Es el desfase que se vio en
-- pruebas: el REP se timbro pero el pago se quedo en COMPLEMENTO GENERADO.
-- Solo pagos con UN REP timbrado; si estan en varios REP vigentes -> revision.
-- No cambia montos ni abonos (el maestro no cambia; se reconstruye por regla).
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
DROP TEMPORARY TABLE IF EXISTS tmp_c07;
CREATE TEMPORARY TABLE tmp_c07 AS
SELECT p.id_pago, p.id_empresa, p.id_cliente, p.fecha_pago, p.importe_pago,
       COUNT( DISTINCT f.uuid ) AS reps_timbrados,
       GROUP_CONCAT( DISTINCT f.folio_factura ) AS folio_rep,
       MIN( f.uuid ) AS uuid_rep,
       MIN( f.fecha_timbrado ) AS fecha_timbrado_rep
FROM mov_clientes_pagos p
JOIN det_complemento_pagos dc
  ON dc.id_pago_cxc = p.id_pago
 AND CONVERT( dc.id_empresa USING utf8mb4 ) = CONVERT( p.id_empresa USING utf8mb4 )
JOIN facturas_historico f
  ON CONVERT( f.id_empresa USING utf8mb4 )    = CONVERT( dc.id_empresa USING utf8mb4 )
 AND CONVERT( f.folio_factura USING utf8mb4 ) = CONVERT( dc.folio_factura USING utf8mb4 )
 AND f.fecha_factura = dc.fecha_factura
 AND f.tipo_comprobante = 'P'
 AND f.estatus = 'T'
WHERE CONVERT( p.id_empresa USING utf8mb4 ) = @emp
  AND p.estatus = 'COMPLEMENTO GENERADO'
GROUP BY p.id_pago, p.id_empresa, p.id_cliente, p.fecha_pago, p.importe_pago;

SELECT IF( reps_timbrados = 1, 'SE MARCARA TIMBRADO', 'REVISION: EN VARIOS REP VIGENTES' ) AS accion,
       COUNT(*) AS pagos, SUM( importe_pago ) AS importe
FROM tmp_c07 GROUP BY accion;
SELECT * FROM tmp_c07 ORDER BY reps_timbrados > 1, fecha_pago;


-- -----------------------------------------------------------------------------
-- PASO 2. Marcar TIMBRADO.
-- fecha_timbrado del REP viene como texto ISO (2026-11-24T06:15:08).
-- -----------------------------------------------------------------------------
START TRANSACTION;

UPDATE mov_clientes_pagos p
JOIN tmp_c07 t
  ON t.id_pago = p.id_pago
 AND CONVERT( t.id_empresa USING utf8mb4 ) = CONVERT( p.id_empresa USING utf8mb4 )
SET p.uuid_pago      = t.uuid_rep,
    p.fecha_timbrado = COALESCE( REPLACE( LEFT( TRIM( t.fecha_timbrado_rep ), 19 ), 'T', ' ' ), NOW() ),
    p.estatus        = 'TIMBRADO'
WHERE t.reps_timbrados = 1
  AND p.estatus = 'COMPLEMENTO GENERADO';

SELECT ROW_COUNT() AS pagos_marcados_timbrado;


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
SELECT COUNT(*) AS seleccionados_aun_en_complemento_generado
FROM mov_clientes_pagos p JOIN tmp_c07 t ON t.id_pago = p.id_pago
WHERE t.reps_timbrados = 1 AND p.estatus = 'COMPLEMENTO GENERADO';

-- Revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
