-- =============================================================================
-- AUDITORIA CxC - 30 REVERSA DE UN LOTE DEL 30_CANCELAR_CARGOS_SIN_TIMBRAR.sql
--
-- Deshace TODO un lote (ej. CXC30-20261208-160000) con lo guardado en
-- cxc_bitacora_ajustes:
--   - regresa saldo y estatus anteriores a los cargos cancelados;
--   - quita la nota del 30 en observaciones;
--   - marca el lote como revertido en la bitacora (no la borra);
--   - reconstruye el maestro.
--
-- NO REVIERTE si despues del 30 alguno de esos cargos cambio (ya no esta
-- CANCELADO o su saldo no es 0): los lista y queda en vista previa.
--
-- @aplicar = 0 vista previa; 1 revierte dentro de una transaccion que queda
-- ABIERTA: revisar y ejecutar a mano COMMIT o ROLLBACK.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc     := 'MOEL950228RS9';
SET @lote    := CONVERT( 'CXC30-AAAAMMDD-HHMMSS' USING utf8mb4 );   -- el lote a revertir
SET @aplicar := 0;

SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @obs     := CONVERT( CONCAT( 'FACTURA NO TIMBRADA: CARGO CANCELADO ', @lote, ' (script 30)' ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT30R ', CURRENT_USER() ), 30 );
SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @en_lote  := ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
                   WHERE CONVERT( lote USING utf8mb4 ) = @lote AND CONVERT( id_empresa USING utf8mb4 ) = @emp
                     AND origen = 'SCRIPT 30' AND revertido = 'N' );


-- -----------------------------------------------------------------------------
-- 1. El lote.
-- -----------------------------------------------------------------------------
SELECT b.id_fila AS id_cargo, b.folio_factura, b.importe, b.saldo_anterior, b.estatus_anterior,
       b.saldo_nuevo, b.estatus_nuevo, b.revertido, b.fecha
FROM cxc_bitacora_ajustes b
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote
ORDER BY b.id_fila;


-- -----------------------------------------------------------------------------
-- 2. Conflictos: cargos que cambiaron despues del lote.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r30r_conf;
CREATE TEMPORARY TABLE tmp_r30r_conf AS
SELECT c.id_fila AS id_cargo, c.folio_factura, c.saldo_documento AS saldo_actual, c.estatus AS estatus_actual
FROM mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N'
  AND b.accion = 'CARGO_CANCELADO'
  AND ( ABS( c.saldo_documento ) > 0.005 OR COALESCE( c.estatus, '' ) <> 'CANCELADO' );

SET @conflictos := ( SELECT COUNT(*) FROM tmp_r30r_conf );
SELECT * FROM tmp_r30r_conf ORDER BY folio_factura;

SET @aplicar := IF( @aplicar = 1 AND @empresas = 1 AND @en_lote > 0 AND @conflictos = 0, 1, 0 );
SELECT @lote AS lote, @en_lote AS cargos_por_revertir, @conflictos AS conflictos,
       IF( @empresas = 1, 'OK', '*** REVISAR @rfc ***' ) AS revision_empresa,
       IF( @en_lote > 0, 'OK', '*** LOTE NO ENCONTRADO O YA REVERTIDO ***' ) AS revision_lote,
       IF( @conflictos = 0, 'OK', '*** HAY CAMBIOS POSTERIORES: NO SE REVIERTE ***' ) AS revision_conflictos,
       IF( @aplicar = 1, 'SE REVERTIRA', 'SOLO VISTA PREVIA' ) AS modo;


-- =============================================================================
-- 3. REVERTIR (solo con @aplicar = 1).
-- =============================================================================
START TRANSACTION;

-- 3a. Cargos: saldo, estatus y observaciones anteriores.
UPDATE mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
SET c.saldo_documento = b.saldo_anterior,
    c.estatus         = b.estatus_anterior,
    c.observaciones   = NULLIF( REPLACE( REPLACE( c.observaciones, CONCAT( ' | ', @obs ), '' ), @obs, '' ), '' )
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N' AND b.accion = 'CARGO_CANCELADO'
  AND c.tipo_movimiento = 'CARGO';
SELECT ROW_COUNT() AS cargos_restaurados;

-- 3b. Marcar el lote como revertido.
UPDATE cxc_bitacora_ajustes
SET revertido = 'S', fecha_reversa = NOW(), usuario_reversa = @usuario
WHERE @aplicar = 1
  AND CONVERT( lote USING utf8mb4 ) = @lote AND revertido = 'N';
SELECT ROW_COUNT() AS bitacora_marcada;


-- -----------------------------------------------------------------------------
-- 3c. Reconstruir el maestro (solo con @aplicar = 1).
-- -----------------------------------------------------------------------------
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
WHERE @aplicar = 1
  AND CONVERT( m.id_empresa USING utf8mb4 ) = @emp;


-- -----------------------------------------------------------------------------
-- 4. Como quedaron los cargos del lote.
-- -----------------------------------------------------------------------------
SELECT c.id_fila, c.folio_factura, c.estatus, c.saldo_documento, c.observaciones
FROM mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote AND b.accion = 'CARGO_CANCELADO'
ORDER BY c.id_fila;

-- Siempre terminar con UNO de los dos (con @aplicar = 0 usar ROLLBACK):
--   COMMIT;
--   ROLLBACK;
