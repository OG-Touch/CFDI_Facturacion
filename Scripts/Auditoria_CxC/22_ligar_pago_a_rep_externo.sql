-- =============================================================================
-- AUDITORIA CxC - 22 LIGAR UN PAGO DE CxC A UN REP YA TIMBRADO FUERA DE CxC
--
-- Carga inicial: la factura ya tiene su REP timbrado (hecho a mano, fuera de
-- CxC) y el pago se registra ahora en CxC.
--   1. Registrar el pago en Abonos de CxC como siempre, aplicado a la(s)
--      factura(s) del REP. Si pregunta si genera el complemento: NO.
--      El pago queda PENDIENTE (y saldria como "pago sin complemento").
--   2. Correr este script con el id_pago y el folio del REP: liga los renglones
--      del REP al pago (det_complemento_pagos.id_pago_cxc) y marca el pago
--      TIMBRADO con el UUID del REP. Es lo mismo que hace el sistema al timbrar
--      un REP generado desde CxC (ActualizarPagosCxCDeREP). Asi no se genera
--      otro REP, y si un dia se cancela ese REP, CxC revierte los abonos.
-- No cambia montos ni abonos ni el maestro.
--
-- Solo liga si TODO cuadra (PASO 1, columna ok = 1 en todos los renglones):
--   pago PENDIENTE, REP tipo P timbrado (T), mismo RFC, cada factura abonada
--   por el pago esta en el REP con el mismo importe, y esos renglones del REP
--   no estan ligados a otro pago.
--
-- Repetible. Termina con la transaccion ABIERTA. MariaDB 10.10. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas (cat_empresas con el RFC cambiado)
-- usar: SET @rfc := 'XIA190128J61';
SET @rfc := 'MOEL950228RS9';
SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @id_pago   := 0;            -- id_pago de mov_clientes_pagos (pantalla de pagos de CxC)
SET @folio_rep := '';           -- folio del REP en facturas_historico, ej. 'P00001234'
SELECT @emp AS empresa, @id_pago AS id_pago, @folio_rep AS folio_rep;
SELECT COUNT(*) AS empresas_con_ese_rfc,
       IF( COUNT(*) = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc. NO CONTINUAR ***' ) AS revision_empresa
FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc;


-- -----------------------------------------------------------------------------
-- PASO 1. Revisar (lectura).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c22_rep;
CREATE TEMPORARY TABLE tmp_c22_rep AS
SELECT r.id_empresa, r.folio_factura, r.fecha_factura, r.uuid, r.rfc_cliente, r.estatus,
       r.tipo_comprobante, r.fecha_timbrado
FROM facturas_historico r
WHERE CONVERT( r.id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( TRIM( r.folio_factura ) USING utf8mb4 ) = CONVERT( TRIM( @folio_rep ) USING utf8mb4 )
  AND r.tipo_comprobante = 'P';

DROP TEMPORARY TABLE IF EXISTS tmp_c22_pago;
CREATE TEMPORARY TABLE tmp_c22_pago AS
SELECT p.id_pago, p.id_empresa, p.id_cliente, p.rfc_cliente, p.fecha_pago, p.importe_pago, p.estatus
FROM mov_clientes_pagos p
WHERE CONVERT( p.id_empresa USING utf8mb4 ) = @emp AND p.id_pago = @id_pago;

SELECT 'REP' AS dato, folio_factura, fecha_factura, uuid, rfc_cliente, estatus, fecha_timbrado FROM tmp_c22_rep;
SELECT 'PAGO' AS dato, id_pago, id_cliente, rfc_cliente, fecha_pago, importe_pago, estatus FROM tmp_c22_pago;

-- Datos del REP y del pago en variables (MariaDB no deja leer una tabla
-- temporal dos veces en la misma consulta).
SET @reps_rep     := ( SELECT COUNT(*) FROM tmp_c22_rep );
SET @estatus_rep  := ( SELECT MAX( estatus ) FROM tmp_c22_rep );
SET @uuid_rep     := ( SELECT MAX( uuid ) FROM tmp_c22_rep );
SET @fecha_rep    := ( SELECT MAX( fecha_factura ) FROM tmp_c22_rep );
SET @timbrado_rep := ( SELECT MAX( fecha_timbrado ) FROM tmp_c22_rep );
SET @rfc_rep      := ( SELECT UPPER( TRIM( MAX( rfc_cliente ) ) ) FROM tmp_c22_rep );
SET @estatus_pago := ( SELECT MAX( estatus ) FROM tmp_c22_pago );
SET @rfc_pago     := ( SELECT UPPER( TRIM( MAX( rfc_cliente ) ) ) FROM tmp_c22_pago );

-- Abonos del pago contra los renglones del REP.
DROP TEMPORARY TABLE IF EXISTS tmp_c22;
CREATE TEMPORARY TABLE tmp_c22 AS
SELECT a.id_fila AS id_abono, a.folio_factura AS folio_factura_abonada, a.uuid AS uuid_factura,
       a.importe_abono,
       dc.id_unique AS id_renglon_rep, dc.importe_pago AS importe_en_rep, dc.id_pago_cxc AS ligado_a_pago
FROM mov_clientes_detalle a
LEFT JOIN det_complemento_pagos dc
       ON CONVERT( dc.id_empresa USING utf8mb4 )    = CONVERT( a.id_empresa USING utf8mb4 )
      AND CONVERT( dc.folio_factura USING utf8mb4 ) = CONVERT( TRIM( @folio_rep ) USING utf8mb4 )
      AND dc.fecha_factura = @fecha_rep
      AND CONVERT( dc.uuid USING utf8mb4 )          = CONVERT( a.uuid USING utf8mb4 )
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.id_pago = @id_pago
  AND a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO';

ALTER TABLE tmp_c22 ADD COLUMN ok INT DEFAULT 0, ADD COLUMN motivo VARCHAR(120) DEFAULT '';
UPDATE tmp_c22 SET
   motivo = CASE WHEN @reps_rep <> 1                         THEN 'REP no encontrado (o varios con ese folio)'
                 WHEN COALESCE( @estatus_rep, '' ) <> 'T'    THEN 'REP no esta timbrado vigente'
                 WHEN COALESCE( @estatus_pago, '' ) <> 'PENDIENTE' THEN 'El pago no esta PENDIENTE'
                 WHEN COALESCE( @rfc_rep, '' ) <> COALESCE( @rfc_pago, '-' ) THEN 'RFC del REP distinto al del pago'
                 WHEN COALESCE( uuid_factura, '' ) = ''      THEN 'OK (remision: no lleva REP, no se liga)'
                 WHEN id_renglon_rep IS NULL                 THEN 'La factura no esta en ese REP'
                 WHEN ABS( importe_en_rep - importe_abono ) > 0.01 THEN 'Importe del abono distinto al del REP'
                 WHEN COALESCE( ligado_a_pago, 0 ) NOT IN ( 0, @id_pago ) THEN 'Renglon del REP ligado a otro pago'
                 ELSE 'OK' END;
UPDATE tmp_c22 SET ok = IF( motivo LIKE 'OK%', 1, 0 );

SELECT * FROM tmp_c22 ORDER BY ok, id_abono;
SELECT COUNT(*) AS abonos, SUM( ok ) AS abonos_ok, SUM( id_renglon_rep IS NOT NULL AND ok = 1 ) AS abonos_a_factura_en_rep,
       IF( COUNT(*) > 0 AND SUM( ok ) = COUNT(*) AND SUM( id_renglon_rep IS NOT NULL ) > 0, 'SE LIGARA', '*** NO SE LIGARA: revisar motivo ***' ) AS resultado
FROM tmp_c22;

SET @todo_ok := ( SELECT IF( COUNT(*) > 0 AND SUM( ok ) = COUNT(*) AND SUM( id_renglon_rep IS NOT NULL ) > 0, 1, 0 ) FROM tmp_c22 );


-- -----------------------------------------------------------------------------
-- PASO 2. Ligar (solo si @todo_ok = 1).
-- -----------------------------------------------------------------------------
START TRANSACTION;

UPDATE det_complemento_pagos dc
JOIN tmp_c22 t ON t.id_renglon_rep = dc.id_unique
SET dc.id_pago_cxc = @id_pago
WHERE @todo_ok = 1;
SELECT ROW_COUNT() AS renglones_rep_ligados;

UPDATE mov_clientes_pagos p
SET p.uuid_pago      = @uuid_rep,
    p.fecha_timbrado = COALESCE( REPLACE( LEFT( TRIM( @timbrado_rep ), 19 ), 'T', ' ' ), NOW() ),
    p.estatus        = 'TIMBRADO'
WHERE @todo_ok = 1
  AND CONVERT( p.id_empresa USING utf8mb4 ) = @emp
  AND p.id_pago = @id_pago
  AND p.estatus = 'PENDIENTE';
SELECT ROW_COUNT() AS pago_marcado_timbrado;


-- -----------------------------------------------------------------------------
-- PASO 3. Verificacion.
-- -----------------------------------------------------------------------------
SELECT id_pago, estatus, uuid_pago, fecha_timbrado
FROM mov_clientes_pagos
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_pago = @id_pago;

-- Revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
