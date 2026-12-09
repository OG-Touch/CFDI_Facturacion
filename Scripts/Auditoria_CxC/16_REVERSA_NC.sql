-- =============================================================================
-- AUDITORIA CxC - 16 REVERSA DE UN LOTE DEL 16_REPARAR_NC.sql
--
-- Deshace TODO un lote (ej. NC16-20261203-153000) con lo guardado en
-- cxc_bitacora_ajustes:
--   - borra los abonos NOTA_CREDITO que creo el lote;
--   - regresa saldo y estatus anteriores a los cargos;
--   - marca el lote como revertido en la bitacora (no la borra).
-- Solo toca filas que el lote creo o cambio (bitacora + observaciones del 16).
--
-- NO REVIERTE si despues del 16 cambio el saldo de alguno de esos cargos
-- (abono capturado, otra NC, cancelacion): los lista y queda en vista previa.
-- Esos se corrigen primero o caso por caso.
--
-- @aplicar = 0 vista previa; 1 revierte dentro de una transaccion que queda
-- ABIERTA: revisar y ejecutar a mano COMMIT o ROLLBACK.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar: SET @rfc := 'XIA190128J61';
SET @rfc     := 'MOEL950228RS9';
SET @lote    := CONVERT( 'NC16-AAAAMMDD-HHMMSS' USING utf8mb4 );   -- el lote a revertir
SET @aplicar := 0;

SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @obs     := CONVERT( CONCAT( 'REPARACION NC ', @lote, ' (script 16)' ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT16R ', CURRENT_USER() ), 30 );
SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @en_lote  := ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
                   WHERE CONVERT( lote USING utf8mb4 ) = @lote AND CONVERT( id_empresa USING utf8mb4 ) = @emp
                     AND origen = 'SCRIPT 16' AND revertido = 'N' );


-- -----------------------------------------------------------------------------
-- 1. El lote.
-- -----------------------------------------------------------------------------
SELECT accion, revertido, COUNT(*) AS movimientos, SUM( importe ) AS importe, MIN( fecha ) AS fecha
FROM cxc_bitacora_ajustes
WHERE CONVERT( lote USING utf8mb4 ) = @lote
GROUP BY accion, revertido;

SELECT folio_factura AS factura, observacion AS nc, saldo_anterior, importe AS abono, saldo_nuevo, estatus_nuevo
FROM cxc_bitacora_ajustes
WHERE CONVERT( lote USING utf8mb4 ) = @lote AND accion = 'CARGO_ACTUALIZADO'
ORDER BY folio_factura;


-- -----------------------------------------------------------------------------
-- 2. Conflictos: cargos cuyo saldo cambio despues del lote.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r16_conf;
CREATE TEMPORARY TABLE tmp_r16_conf AS
SELECT c.id_fila AS id_cargo, c.folio_factura, b.saldo_nuevo AS saldo_del_lote,
       c.saldo_documento AS saldo_actual, b.estatus_nuevo AS estatus_del_lote, c.estatus AS estatus_actual
FROM mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N'
  AND b.accion = 'CARGO_ACTUALIZADO'
  AND ( ABS( c.saldo_documento - b.saldo_nuevo ) > 0.005
        OR COALESCE( c.estatus, '' ) <> COALESCE( b.estatus_nuevo, '' ) );

SET @conflictos := ( SELECT COUNT(*) FROM tmp_r16_conf );
SELECT * FROM tmp_r16_conf ORDER BY folio_factura;

SET @aplicar := IF( @aplicar = 1 AND @empresas = 1 AND @en_lote > 0 AND @conflictos = 0, 1, 0 );
SELECT @lote AS lote, @en_lote AS movimientos_por_revertir, @conflictos AS conflictos,
       IF( @empresas = 1, 'OK', '*** REVISAR @rfc ***' ) AS revision_empresa,
       IF( @en_lote > 0, 'OK', '*** LOTE NO ENCONTRADO O YA REVERTIDO ***' ) AS revision_lote,
       IF( @conflictos = 0, 'OK', '*** HAY CAMBIOS POSTERIORES: NO SE REVIERTE ***' ) AS revision_conflictos,
       IF( @aplicar = 1, 'SE REVERTIRA', 'SOLO VISTA PREVIA' ) AS modo;


-- =============================================================================
-- 3. REVERTIR (solo con @aplicar = 1). Sin DDL desde aqui.
-- =============================================================================
START TRANSACTION;

-- 3a. Abonos de NC que creo el lote.
DELETE a
FROM mov_clientes_detalle a
JOIN cxc_bitacora_ajustes b ON b.id_fila = a.id_fila
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N' AND b.accion = 'ABONO_CREADO'
  AND a.tipo_movimiento = 'ABONO'
  AND a.origen = 'NOTA_CREDITO'
  AND CONVERT( a.observaciones USING utf8mb4 ) = @obs;
SELECT ROW_COUNT() AS abonos_borrados;

-- 3b. Cargos: saldo y estatus anteriores.
UPDATE mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
SET c.saldo_documento = b.saldo_anterior,
    c.estatus         = b.estatus_anterior
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N' AND b.accion = 'CARGO_ACTUALIZADO'
  AND c.tipo_movimiento = 'CARGO';
SELECT ROW_COUNT() AS cargos_restaurados;

-- 3c. Marcar el lote como revertido.
UPDATE cxc_bitacora_ajustes
SET revertido = 'S', fecha_reversa = NOW(), usuario_reversa = @usuario
WHERE @aplicar = 1
  AND CONVERT( lote USING utf8mb4 ) = @lote AND revertido = 'N';
SELECT ROW_COUNT() AS bitacora_marcada;


-- -----------------------------------------------------------------------------
-- 3d. Reconstruir el maestro (solo con @aplicar = 1).
-- -----------------------------------------------------------------------------
INSERT INTO mov_clientes_maestro
       ( id_empresa, id_cliente, rfc_cliente, nombre_cliente, limite_credito, dias_credito,
         cargos, abonos, saldo, saldo_vencido, fecha_actualizacion )
SELECT d.id_empresa, d.id_cliente, MAX( d.rfc_cliente ), MAX( d.nombre_cliente ), 0, 0,
       0, 0, 0, 0, NOW()
FROM mov_clientes_detalle d
WHERE @aplicar = 1
  AND CONVERT( d.id_empresa USING utf8mb4 ) = @emp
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
WHERE @aplicar = 1
  AND CONVERT( m.id_empresa USING utf8mb4 ) = @emp;


-- -----------------------------------------------------------------------------
-- 4. Verificacion: abonos del lote que siguen en la base (0 despues de revertir).
-- -----------------------------------------------------------------------------
SELECT COUNT(*) AS abonos_del_lote_que_siguen
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( observaciones USING utf8mb4 ) = @obs;

-- Siempre terminar con UNO de los dos (con @aplicar = 0 usar ROLLBACK):
--   COMMIT;
--   ROLLBACK;
