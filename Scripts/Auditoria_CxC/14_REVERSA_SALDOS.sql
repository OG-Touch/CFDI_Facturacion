-- =============================================================================
-- AUDITORIA CxC - 14 REVERSA DE UN LOTE DEL 14_APLICAR_SALDOS.sql
--
-- Deshace TODO un lote (ej. SALDOS14-20261202-153000) con lo guardado en
-- cxc_bitacora_ajustes:
--   - borra los abonos 'PAGO PREVIO A CXC' que creo el lote;
--   - regresa saldo y estatus anteriores a los cargos que ajusto;
--   - borra los cargos que creo;
--   - borra del historico (cxc_historico_sin_rep) los renglones de ese lote
--     que no se hayan agregado despues a CxC;
--   - marca el lote como revertido en la bitacora (no la borra).
-- Solo toca filas que el lote creo o cambio (bitacora + observaciones del 14).
--
-- NO REVIERTE si despues del 14 hubo movimientos en esos cargos (abonos
-- capturados, saldo cambiado): los lista y queda en vista previa. Esos se
-- corrigen primero (cancelar el abono) o caso por caso.
--
-- @aplicar = 0 vista previa; 1 revierte dentro de una transaccion que queda
-- ABIERTA: revisar y ejecutar a mano COMMIT o ROLLBACK.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar: SET @rfc := 'XIA190128J61';
SET @rfc     := 'MOEL950228RS9';
SET @lote    := CONVERT( 'SALDOS14-AAAAMMDD-HHMMSS' USING utf8mb4 );   -- el lote a revertir
SET @aplicar := 0;

SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @obs     := CONVERT( CONCAT( 'CORTE DE SALDOS ', @lote, ' (script 14)' ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT14R ', CURRENT_USER() ), 30 );
SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @en_lote  := ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
                   WHERE CONVERT( lote USING utf8mb4 ) = @lote AND CONVERT( id_empresa USING utf8mb4 ) = @emp
                     AND revertido = 'N' );
SET @lote_hist := ( SELECT COUNT(*) FROM cxc_historico_sin_rep
                    WHERE CONVERT( lote USING utf8mb4 ) = @lote AND id_cargo_cxc IS NULL );


-- -----------------------------------------------------------------------------
-- 1. El lote.
-- -----------------------------------------------------------------------------
SELECT accion, revertido, COUNT(*) AS movimientos, SUM( importe ) AS importe, MIN( fecha ) AS fecha
FROM cxc_bitacora_ajustes
WHERE CONVERT( lote USING utf8mb4 ) = @lote
GROUP BY accion, revertido;


-- -----------------------------------------------------------------------------
-- 2. Conflictos: lo que paso despues del 14 en esos cargos.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r14_conf;
CREATE TEMPORARY TABLE tmp_r14_conf AS
SELECT CAST( 'ABONO POSTERIOR AL LOTE' AS CHAR(60) ) AS conflicto, a.id_fila, a.id_fila_relacionada AS id_cargo,
       a.folio_factura, a.origen, a.importe_abono AS importe, a.fecha_movimiento, a.estatus
FROM mov_clientes_detalle a
JOIN ( SELECT DISTINCT id_cargo FROM cxc_bitacora_ajustes
       WHERE CONVERT( lote USING utf8mb4 ) = @lote AND revertido = 'N'
         AND accion IN ( 'CARGO_CREADO', 'CARGO_ACTUALIZADO' ) ) b ON b.id_cargo = a.id_fila_relacionada
WHERE a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO'
  AND NOT EXISTS ( SELECT 1 FROM cxc_bitacora_ajustes x
                   WHERE CONVERT( x.lote USING utf8mb4 ) = @lote
                     AND x.accion = 'ABONO_CREADO' AND x.id_fila = a.id_fila );

INSERT INTO tmp_r14_conf
SELECT 'SALDO DEL CARGO CAMBIO DESPUES DEL LOTE', c.id_fila, c.id_fila, c.folio_factura, c.origen,
       c.saldo_documento, NULL, c.estatus
FROM mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N'
  AND b.accion IN ( 'CARGO_CREADO', 'CARGO_ACTUALIZADO' )
  AND ( ABS( c.saldo_documento - b.saldo_nuevo ) > 0.005
        OR COALESCE( c.estatus, '' ) <> COALESCE( b.estatus_nuevo, '' ) );

SET @conflictos := ( SELECT COUNT(*) FROM tmp_r14_conf );
SELECT * FROM tmp_r14_conf ORDER BY folio_factura, id_fila;

SET @aplicar := IF( @aplicar = 1 AND @empresas = 1 AND ( @en_lote > 0 OR @lote_hist > 0 ) AND @conflictos = 0, 1, 0 );
SELECT @lote AS lote, @en_lote AS movimientos_por_revertir, @lote_hist AS historico_por_borrar,
       @conflictos AS conflictos,
       IF( @empresas = 1, 'OK', '*** REVISAR @rfc ***' ) AS revision_empresa,
       IF( @en_lote > 0 OR @lote_hist > 0, 'OK', '*** LOTE NO ENCONTRADO O YA REVERTIDO ***' ) AS revision_lote,
       IF( @conflictos = 0, 'OK', '*** HAY MOVIMIENTOS POSTERIORES: NO SE REVIERTE ***' ) AS revision_conflictos,
       IF( @aplicar = 1, 'SE REVERTIRA', 'SOLO VISTA PREVIA' ) AS modo;


-- =============================================================================
-- 3. REVERTIR (solo con @aplicar = 1). Sin DDL desde aqui.
-- =============================================================================
START TRANSACTION;

-- 3a. Abonos de pagos previos que creo el lote.
DELETE a
FROM mov_clientes_detalle a
JOIN cxc_bitacora_ajustes b ON b.id_fila = a.id_fila
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N' AND b.accion = 'ABONO_CREADO'
  AND a.tipo_movimiento = 'ABONO'
  AND CONVERT( a.observaciones USING utf8mb4 ) = @obs;
SELECT ROW_COUNT() AS abonos_borrados;

-- 3b. Cargos ajustados: saldo y estatus anteriores.
UPDATE mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
SET c.saldo_documento = b.saldo_anterior,
    c.estatus         = b.estatus_anterior
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N' AND b.accion = 'CARGO_ACTUALIZADO'
  AND c.tipo_movimiento = 'CARGO';
SELECT ROW_COUNT() AS cargos_restaurados;

-- 3c. Cargos que creo el lote.
DELETE c
FROM mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N' AND b.accion = 'CARGO_CREADO'
  AND c.tipo_movimiento = 'CARGO'
  AND CONVERT( c.observaciones USING utf8mb4 ) = @obs;
SELECT ROW_COUNT() AS cargos_borrados;

-- 3d. Historico del lote (los que no se agregaron despues a CxC).
DELETE FROM cxc_historico_sin_rep
WHERE @aplicar = 1
  AND CONVERT( lote USING utf8mb4 ) = @lote
  AND id_cargo_cxc IS NULL;
SELECT ROW_COUNT() AS historico_borrados;

-- 3e. Marcar el lote como revertido.
UPDATE cxc_bitacora_ajustes
SET revertido = 'S', fecha_reversa = NOW(), usuario_reversa = @usuario
WHERE @aplicar = 1
  AND CONVERT( lote USING utf8mb4 ) = @lote AND revertido = 'N';
SELECT ROW_COUNT() AS bitacora_marcada;


-- -----------------------------------------------------------------------------
-- 3f. Reconstruir el maestro.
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
-- 4. Verificacion: movimientos creados por el lote que siguen en la base
--    (debe salir 0 despues de revertir).
-- -----------------------------------------------------------------------------
SELECT COUNT(*) AS movimientos_del_lote_que_siguen
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( observaciones USING utf8mb4 ) = @obs;

-- Con @aplicar = 1: revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
