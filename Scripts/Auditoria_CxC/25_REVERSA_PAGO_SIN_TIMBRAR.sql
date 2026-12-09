-- =============================================================================
-- AUDITORIA CxC - 25 REVERSA DE UN LOTE DEL 25_DESHACER_PAGO_SIN_TIMBRAR.sql
--
-- Deshace TODO un lote (ej. PAGO25-30-20261207-180000) con lo guardado en
-- cxc_bitacora_ajustes:
--   - los abonos del pago vuelven a su estatus anterior;
--   - los cargos regresan a su saldo y estatus anteriores;
--   - el pago vuelve a COMPLEMENTO GENERADO (sin fecha ni motivo de cancelacion);
--   - el REP vuelve a estatus P;
--   - el lote queda marcado como revertido en la bitacora (no se borra).
--
-- NO REVIERTE (queda en vista previa) si despues del lote:
--   - cambio el saldo de alguno de esos cargos (otro pago, NC, cancelacion);
--   - el REP ya no esta en 'C' o el pago ya no esta CANCELADO.
--
-- @aplicar = 0 vista previa; 1 revierte dentro de una transaccion que queda
-- ABIERTA: revisar y ejecutar a mano COMMIT o ROLLBACK.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar: SET @rfc := 'XIA190128J61';
SET @rfc     := 'MOEL950228RS9';
SET @lote    := CONVERT( 'PAGO25-30-AAAAMMDD-HHMMSS' USING utf8mb4 );   -- el lote a revertir
SET @aplicar := 0;

SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @usuario := LEFT( CONCAT( 'SCRIPT25R ', CURRENT_USER() ), 30 );

SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @en_lote  := ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
                   WHERE CONVERT( lote USING utf8mb4 ) = @lote AND CONVERT( id_empresa USING utf8mb4 ) = @emp
                     AND origen = 'SCRIPT 25' AND revertido = 'N' );
SET @id_pago  := ( SELECT MAX( id_fila ) FROM cxc_bitacora_ajustes
                   WHERE CONVERT( lote USING utf8mb4 ) = @lote AND accion = 'PAGO_CANCELADO' );
SET @folio_rep := ( SELECT MAX( CONVERT( folio_factura USING utf8mb4 ) ) FROM cxc_bitacora_ajustes
                    WHERE CONVERT( lote USING utf8mb4 ) = @lote AND accion = 'REP_DESCARTADO' );


-- -----------------------------------------------------------------------------
-- 1. El lote.
-- -----------------------------------------------------------------------------
SELECT accion, revertido, COUNT(*) AS filas, SUM( importe ) AS importe, MIN( fecha ) AS fecha
FROM cxc_bitacora_ajustes
WHERE CONVERT( lote USING utf8mb4 ) = @lote
GROUP BY accion, revertido;


-- -----------------------------------------------------------------------------
-- 2. Conflictos.
-- -----------------------------------------------------------------------------
SELECT c.id_fila AS id_cargo, c.folio_factura, b.saldo_nuevo AS saldo_del_lote,
       c.saldo_documento AS saldo_actual, b.estatus_nuevo AS estatus_del_lote, c.estatus AS estatus_actual
FROM mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N'
  AND b.accion = 'CARGO_ACTUALIZADO'
  AND ( ABS( c.saldo_documento - b.saldo_nuevo ) > 0.005 OR c.estatus <> b.estatus_nuevo );

SET @conflictos := ( SELECT COUNT(*) FROM mov_clientes_detalle c
                     JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
                     WHERE CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N'
                       AND b.accion = 'CARGO_ACTUALIZADO'
                       AND ( ABS( c.saldo_documento - b.saldo_nuevo ) > 0.005 OR c.estatus <> b.estatus_nuevo ) );
SET @pago_ok := ( SELECT COUNT(*) FROM mov_clientes_pagos
                  WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_pago = @id_pago
                    AND UPPER( TRIM( estatus ) ) = 'CANCELADO' );
SET @rep_ok  := ( SELECT COUNT(*) FROM facturas_historico
                  WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
                    AND CONVERT( folio_factura USING utf8mb4 ) = @folio_rep
                    AND tipo_comprobante = 'P' AND estatus = 'C'
                    AND COALESCE( TRIM( uuid ), '' ) = '' );

SET @aplicar := IF( @aplicar = 1 AND @empresas = 1 AND @en_lote > 0 AND @conflictos = 0
                    AND @pago_ok = 1 AND @rep_ok = 1, 1, 0 );

SELECT @lote AS lote, @id_pago AS pago, @folio_rep AS rep,
       IF( @empresas = 1, 'OK', '*** REVISAR @rfc ***' ) AS rev_empresa,
       IF( @en_lote > 0, 'OK', '*** LOTE NO ENCONTRADO O YA REVERTIDO ***' ) AS rev_lote,
       IF( @conflictos = 0, 'OK', '*** HAY CARGOS QUE CAMBIARON DESPUES DEL LOTE ***' ) AS rev_cargos,
       IF( @pago_ok = 1, 'OK', '*** EL PAGO YA NO ESTA CANCELADO ***' ) AS rev_pago,
       IF( @rep_ok = 1, 'OK', '*** EL REP YA NO ESTA EN C SIN UUID ***' ) AS rev_rep,
       IF( @aplicar = 1, 'SE REVERTIRA', 'SOLO VISTA PREVIA' ) AS modo;


-- =============================================================================
-- 3. REVERTIR (solo con @aplicar = 1).
-- =============================================================================
START TRANSACTION;

UPDATE mov_clientes_detalle a
JOIN cxc_bitacora_ajustes b ON b.id_fila = a.id_fila
SET a.estatus = b.estatus_anterior
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N'
  AND b.accion = 'ABONO_CANCELADO'
  AND a.tipo_movimiento = 'ABONO' AND a.estatus = 'CANCELADO';
SELECT ROW_COUNT() AS abonos_restaurados;

UPDATE mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
SET c.saldo_documento = b.saldo_anterior,
    c.estatus         = b.estatus_anterior
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N'
  AND b.accion = 'CARGO_ACTUALIZADO'
  AND c.tipo_movimiento = 'CARGO';
SELECT ROW_COUNT() AS cargos_restaurados;

UPDATE mov_clientes_pagos
SET estatus = 'COMPLEMENTO GENERADO',
    fecha_cancelacion = NULL,
    motivo_cancelacion = NULL
WHERE @aplicar = 1
  AND CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND id_pago = @id_pago
  AND UPPER( TRIM( estatus ) ) = 'CANCELADO';
SELECT ROW_COUNT() AS pagos_restaurados;

UPDATE facturas_historico
SET estatus = 'P'
WHERE @aplicar = 1
  AND CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( folio_factura USING utf8mb4 ) = @folio_rep
  AND tipo_comprobante = 'P' AND estatus = 'C'
  AND COALESCE( TRIM( uuid ), '' ) = '';
SELECT ROW_COUNT() AS rep_restaurados;

-- Maestro del cliente del pago.
SET @cliente := ( SELECT CONVERT( id_cliente USING utf8mb4 ) FROM mov_clientes_pagos
                  WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_pago = @id_pago );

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
              AND CONVERT( id_cliente USING utf8mb4 ) = @cliente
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
WHERE @aplicar = 1
  AND CONVERT( m.id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( m.id_cliente USING utf8mb4 ) = @cliente;

UPDATE cxc_bitacora_ajustes
SET revertido = 'S', fecha_reversa = NOW(), usuario_reversa = @usuario
WHERE @aplicar = 1
  AND CONVERT( lote USING utf8mb4 ) = @lote AND revertido = 'N';
SELECT ROW_COUNT() AS filas_bitacora_revertidas;

-- Revisar los conteos (abonos 2, cargos 2, pago 1, REP 1) y ejecutar COMMIT o ROLLBACK.
