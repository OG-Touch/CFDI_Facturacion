-- =============================================================================
-- AUDITORIA CxC - 08 PAGOS TIMBRADO CUYO REP ESTA CANCELADO (revision 8)
--
-- Hueco: el REP se cancelo desde SIA y el pago siguio TIMBRADO con sus abonos
-- aplicados. Se revierte como CancelarPagoCxC con cancelacion fiscal:
--   abonos del pago -> CANCELADO; pago -> CANCELADO; saldo y estatus de los
--   cargos afectados se recalculan (misma regla del script 05).
--
-- SOLO REP cancelados con motivo 02, 03 o 04. NO se tocan (revision manual):
--   * motivo 01 (sustitucion): los abonos pasan al REP que lo sustituye;
--   * sin motivo (cancelado con una version que no lo guardaba): confirmar el
--     motivo en el acuse antes de decidir.
--
-- Correr DESPUES del 04 (los cargos afectados se buscan por id_fila_relacionada).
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
-- PASO 1. Pagos afectados (lectura).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c08_todos;
CREATE TEMPORARY TABLE tmp_c08_todos AS
SELECT p.id_pago, p.id_empresa, p.id_cliente, p.fecha_pago, p.importe_pago, p.uuid_pago,
       f.folio_factura AS folio_rep, f.cancel_motivo, f.cancel_folio_sustitucion,
       ( SELECT COUNT(*) FROM mov_clientes_detalle a
         WHERE a.tipo_movimiento = 'ABONO' AND a.estatus <> 'CANCELADO'
           AND a.id_pago = p.id_pago AND a.id_empresa = p.id_empresa ) AS abonos_activos,
       ( SELECT COALESCE( SUM( a.importe_abono ), 0 ) FROM mov_clientes_detalle a
         WHERE a.tipo_movimiento = 'ABONO' AND a.estatus <> 'CANCELADO'
           AND a.id_pago = p.id_pago AND a.id_empresa = p.id_empresa ) AS importe_aplicado
FROM mov_clientes_pagos p
JOIN facturas_historico f
  ON CONVERT( f.id_empresa USING utf8mb4 ) = CONVERT( p.id_empresa USING utf8mb4 )
 AND CONVERT( f.uuid USING utf8mb4 )       = CONVERT( p.uuid_pago USING utf8mb4 )
WHERE CONVERT( p.id_empresa USING utf8mb4 ) = @emp
  AND p.estatus = 'TIMBRADO'
  AND COALESCE( p.uuid_pago, '' ) <> ''
  AND f.estatus = 'X';

DROP TEMPORARY TABLE IF EXISTS tmp_c08;
CREATE TEMPORARY TABLE tmp_c08 AS
SELECT * FROM tmp_c08_todos WHERE cancel_motivo IN ( '02', '03', '04' );

SELECT 'SE REVERTIRAN' AS accion, COUNT(*) AS pagos, SUM( importe_aplicado ) AS importe_que_regresa_a_cartera
FROM tmp_c08;
SELECT * FROM tmp_c08 ORDER BY fecha_pago, id_pago;

SELECT IF( cancel_motivo = '01', 'NO SE TOCA: motivo 01 (sustitucion)', 'NO SE TOCA: sin motivo, confirmar en el acuse' ) AS accion,
       t.*
FROM tmp_c08_todos t
WHERE COALESCE( t.cancel_motivo, '' ) NOT IN ( '02', '03', '04' )
ORDER BY t.cancel_motivo, t.fecha_pago;

-- Cargos que se recalcularan (se toman ANTES de cancelar los abonos).
DROP TEMPORARY TABLE IF EXISTS tmp_c08_cargos;
CREATE TEMPORARY TABLE tmp_c08_cargos AS
SELECT DISTINCT a.id_fila_relacionada AS id_cargo
FROM mov_clientes_detalle a
WHERE a.tipo_movimiento = 'ABONO' AND a.estatus <> 'CANCELADO'
  AND COALESCE( a.id_fila_relacionada, 0 ) > 0
  AND a.id_pago IN ( SELECT id_pago FROM tmp_c08 )
  AND CONVERT( a.id_empresa USING utf8mb4 ) = @emp;

SELECT 'Abonos de esos pagos SIN liga al cargo (correr 04 antes)' AS aviso, COUNT(*) AS abonos
FROM mov_clientes_detalle a
WHERE a.tipo_movimiento = 'ABONO' AND a.estatus <> 'CANCELADO'
  AND COALESCE( a.id_fila_relacionada, 0 ) = 0
  AND a.id_pago IN ( SELECT id_pago FROM tmp_c08 )
  AND CONVERT( a.id_empresa USING utf8mb4 ) = @emp;


-- -----------------------------------------------------------------------------
-- PASO 2. Revertir.
-- -----------------------------------------------------------------------------
START TRANSACTION;

-- 2.1 Abonos del pago
UPDATE mov_clientes_detalle a
SET a.observaciones = RIGHT( CONCAT_WS( ' | ', a.observaciones,
                      CONCAT( 'AUDITORIA CxC ', CURDATE(), ': REP ', a.id_pago, ' cancelado ante el SAT, abono cancelado (script 08)' ) ), 500 ),
    a.estatus = 'CANCELADO'
WHERE a.tipo_movimiento = 'ABONO'
  AND a.estatus <> 'CANCELADO'
  AND a.id_pago IN ( SELECT id_pago FROM tmp_c08 )
  AND CONVERT( a.id_empresa USING utf8mb4 ) = @emp;

SELECT ROW_COUNT() AS abonos_cancelados;

-- 2.2 Pago
UPDATE mov_clientes_pagos p
JOIN tmp_c08 t ON t.id_pago = p.id_pago AND CONVERT( t.id_empresa USING utf8mb4 ) = CONVERT( p.id_empresa USING utf8mb4 )
SET p.estatus = 'CANCELADO',
    p.fecha_cancelacion = NOW(),
    p.motivo_cancelacion = CONCAT( 'CANCELACION FISCAL UUID ', t.uuid_pago, ' (auditoria CxC)' )
WHERE p.estatus = 'TIMBRADO';

SELECT ROW_COUNT() AS pagos_cancelados;

-- 2.3 Saldo y estatus de los cargos afectados (regla del script 05)
DROP TEMPORARY TABLE IF EXISTS tmp_c08_saldos;
CREATE TEMPORARY TABLE tmp_c08_saldos AS
SELECT c.id_fila AS id_cargo, c.saldo_documento, c.estatus, c.importe_cargo,
       COALESCE( ( SELECT SUM( x.importe_abono ) FROM mov_clientes_detalle x
                   WHERE x.tipo_movimiento = 'ABONO' AND x.estatus <> 'CANCELADO'
                     AND x.id_fila_relacionada = c.id_fila ), 0 ) AS abonado
FROM mov_clientes_detalle c
WHERE c.id_fila IN ( SELECT id_cargo FROM tmp_c08_cargos )
  AND c.tipo_movimiento = 'CARGO'
  AND c.estatus <> 'CANCELADO';

UPDATE mov_clientes_detalle c
JOIN tmp_c08_saldos t ON t.id_cargo = c.id_fila
SET c.observaciones = RIGHT( CONCAT_WS( ' | ', c.observaciones,
                      CONCAT( 'AUDITORIA CxC ', CURDATE(), ': saldo ', t.saldo_documento, ' -> ',
                              GREATEST( 0, LEAST( t.importe_cargo, t.importe_cargo - t.abonado ) ), ' (script 08)' ) ), 500 ),
    c.saldo_documento = GREATEST( 0, LEAST( t.importe_cargo, t.importe_cargo - t.abonado ) ),
    c.estatus = CASE WHEN t.importe_cargo - t.abonado <= 0.005 THEN 'LIQUIDADA'
                     WHEN t.abonado > 0.005 THEN 'PARCIAL'
                     ELSE 'PENDIENTE' END;

SELECT ROW_COUNT() AS cargos_recalculados;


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
-- PASO 4. Verificacion: deben salir 0.
-- -----------------------------------------------------------------------------
SELECT COUNT(*) AS abonos_activos_de_pagos_revertidos
FROM mov_clientes_detalle a
WHERE a.tipo_movimiento = 'ABONO' AND a.estatus <> 'CANCELADO'
  AND a.id_pago IN ( SELECT id_pago FROM tmp_c08 )
  AND CONVERT( a.id_empresa USING utf8mb4 ) = @emp;

-- Revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
