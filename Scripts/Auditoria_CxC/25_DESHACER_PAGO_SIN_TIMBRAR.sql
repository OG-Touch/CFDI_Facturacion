-- =============================================================================
-- AUDITORIA CxC - 25 DESHACER UN PAGO CUYO COMPLEMENTO (REP) NO SE TIMBRO
--
-- Caso MOEL 2026-12-07: Pago CxC No. 30, cliente CTE01622, 26/11/2026,
-- 12,524.69 (B00046082 4,372.07 y B00046245 8,152.62), REP B00047507 generado
-- y SIN timbrar. La contadora lo registro mal.
--
-- Hace lo mismo que CancelarPagoCxC (ModCxCUtilidades.prg), que hoy solo
-- acepta pagos PENDIENTE:
--   1. Cancela los abonos activos del pago (estatus CANCELADO).
--   2. Recalcula cada cargo afectado: total - abonos activos que quedan
--      (LIQUIDADA si queda en 0, si no PENDIENTE).
--   3. Pago -> CANCELADO, con fecha y motivo de cancelacion.
--   4. REP -> estatus 'C' (cancelado sin timbrar, igual que Cancelar folio de
--      Facturas SIA). NO se borra: el folio queda usado. det_complemento_pagos
--      no se toca (todas las consultas de CxC ignoran los REP en 'C').
--   5. Reconstruye el maestro de la empresa.
--
-- SOLO APLICA SI TODO ESTO SE CUMPLE (si no, queda en vista previa):
--   - el pago existe, es del cliente indicado, esta en COMPLEMENTO GENERADO,
--     sin UUID, sin fecha ni motivo de cancelacion;
--   - sus abonos activos suman el importe esperado;
--   - el REP existe una sola vez, es tipo P, estatus P, SIN UUID;
--   - el REP solo ampara este pago (det_complemento_pagos.id_pago_cxc);
--   - cada factura del pago tiene UN cargo activo.
--
-- RESPALDO Y REVERSA: todo lo que cambia queda en cxc_bitacora_ajustes con el
--   lote de esta corrida (primer resultado: ANOTARLO).
--   25_REVERSA_PAGO_SIN_TIMBRAR.sql deshace el lote.
--
-- @aplicar = 0: vista previa, no cambia nada.
-- @aplicar = 1: aplica dentro de una transaccion que queda ABIERTA: revisar el
--   resultado y ejecutar a mano COMMIT o ROLLBACK en la MISMA pestana.
-- Ejecutar TODO el script de una vez (tablas TEMPORARY de la sesion).
-- MariaDB 5.5 y 10.x. Sin CTE. Sin DDL dentro de la transaccion. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar: SET @rfc := 'XIA190128J61';
SET @rfc       := 'MOEL950228RS9';
SET @id_pago   := 30;
SET @cliente   := CONVERT( 'CTE01622' USING utf8mb4 );
SET @folio_rep := CONVERT( 'B00047507' USING utf8mb4 );
SET @importe   := 12524.69;
SET @aplicar   := 0;

SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @lote    := CONVERT( CONCAT( 'PAGO25-', @id_pago, '-', DATE_FORMAT( NOW(), '%Y%m%d-%H%i%s' ) ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT25 ', CURRENT_USER() ), 30 );
SET @motivo  := CONVERT( CONCAT( 'PAGO REGISTRADO POR ERROR. REP ', @folio_rep,
                                 ' SIN TIMBRAR DESCARTADO (script 25, ', @lote, ')' ) USING utf8mb4 );


-- -----------------------------------------------------------------------------
-- 1. Lo que hay hoy.
-- -----------------------------------------------------------------------------
SELECT id_pago, id_cliente, nombre_cliente, fecha_pago, importe_pago, forma_pago, referencia,
       estatus, uuid_pago, fecha_timbrado, fecha_cancelacion, motivo_cancelacion
FROM mov_clientes_pagos
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_pago = @id_pago;

SELECT id_fila, folio_factura, uuid, fecha_movimiento, importe_abono, saldo_documento,
       num_parcialidad, id_fila_relacionada, estatus
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_pago = @id_pago
  AND tipo_movimiento = 'ABONO'
ORDER BY id_fila;

SELECT folio_factura, fecha_factura, tipo_comprobante, tipo_cfdi, estatus, vigente, uuid, total, id_cliente
FROM facturas_historico
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( folio_factura USING utf8mb4 ) = @folio_rep;

SELECT folio_factura, fecha_factura, folio_interno, uuid, num_parcialidad, importe_pago,
       saldo_anterior, saldo_insoluto, id_pago_cxc
FROM det_complemento_pagos
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND ( CONVERT( folio_factura USING utf8mb4 ) = @folio_rep OR id_pago_cxc = @id_pago );


-- -----------------------------------------------------------------------------
-- 2. Abonos activos del pago.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_s25_abo;
CREATE TEMPORARY TABLE tmp_s25_abo AS
SELECT a.id_fila, a.id_empresa, CONVERT( a.id_cliente USING utf8mb4 ) AS id_cliente,
       TRIM( a.folio_factura ) AS folio_factura,
       CONVERT( UPPER( TRIM( COALESCE( a.uuid, '' ) ) ) USING utf8mb4 ) AS uuid_fac,
       a.importe_abono, a.estatus
FROM mov_clientes_detalle a
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.id_pago = @id_pago
  AND a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO';

-- Cargo de cada factura del pago y su saldo sin los abonos de este pago.
DROP TEMPORARY TABLE IF EXISTS tmp_s25_fac;
CREATE TEMPORARY TABLE tmp_s25_fac AS
SELECT uuid_fac, MAX( folio_factura ) AS folio_factura, MAX( id_cliente ) AS id_cliente,
       SUM( importe_abono ) AS abono_de_este_pago
FROM tmp_s25_abo
GROUP BY uuid_fac;

DROP TEMPORARY TABLE IF EXISTS tmp_s25_car;
CREATE TEMPORARY TABLE tmp_s25_car AS
SELECT f.uuid_fac, f.folio_factura, f.abono_de_este_pago,
       ( SELECT COUNT(*) FROM mov_clientes_detalle c
         WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
           AND CONVERT( c.id_cliente USING utf8mb4 ) = f.id_cliente
           AND CONVERT( UPPER( TRIM( c.uuid ) ) USING utf8mb4 ) = f.uuid_fac
           AND c.tipo_movimiento = 'CARGO' AND COALESCE( c.estatus, '' ) <> 'CANCELADO' ) AS cargos_activos,
       ( SELECT MIN( c.id_fila ) FROM mov_clientes_detalle c
         WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
           AND CONVERT( c.id_cliente USING utf8mb4 ) = f.id_cliente
           AND CONVERT( UPPER( TRIM( c.uuid ) ) USING utf8mb4 ) = f.uuid_fac
           AND c.tipo_movimiento = 'CARGO' AND COALESCE( c.estatus, '' ) <> 'CANCELADO' ) AS id_cargo,
       ( SELECT COALESCE( SUM( o.importe_abono ), 0 ) FROM mov_clientes_detalle o
         WHERE CONVERT( o.id_empresa USING utf8mb4 ) = @emp
           AND CONVERT( o.id_cliente USING utf8mb4 ) = f.id_cliente
           AND CONVERT( UPPER( TRIM( o.uuid ) ) USING utf8mb4 ) = f.uuid_fac
           AND o.tipo_movimiento = 'ABONO' AND COALESCE( o.estatus, '' ) <> 'CANCELADO'
           AND COALESCE( o.id_pago, 0 ) <> @id_pago ) AS otros_abonos
FROM tmp_s25_fac f;

DROP TEMPORARY TABLE IF EXISTS tmp_s25;
CREATE TEMPORARY TABLE tmp_s25 AS
SELECT t.uuid_fac, t.folio_factura, t.abono_de_este_pago, t.cargos_activos, t.id_cargo,
       c.total, c.saldo_documento AS saldo_actual, c.estatus AS estatus_actual, t.otros_abonos,
       LEAST( GREATEST( ROUND( c.total - t.otros_abonos, 2 ), 0 ), c.total ) AS saldo_nuevo
FROM tmp_s25_car t
LEFT JOIN mov_clientes_detalle c ON c.id_fila = t.id_cargo;

SELECT folio_factura AS factura, uuid_fac, cargos_activos, id_cargo, total, saldo_actual, estatus_actual,
       abono_de_este_pago, otros_abonos, saldo_nuevo,
       IF( saldo_nuevo <= 0, 'LIQUIDADA', 'PENDIENTE' ) AS estatus_nuevo
FROM tmp_s25
ORDER BY folio_factura;


-- -----------------------------------------------------------------------------
-- 3. Revisiones. Todas deben salir OK para aplicar.
-- -----------------------------------------------------------------------------
SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @tablas   := ( SELECT COUNT(*) FROM information_schema.TABLES
                   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cxc_bitacora_ajustes' );
SET @pago_ok  := ( SELECT COUNT(*) FROM mov_clientes_pagos
                   WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_pago = @id_pago
                     AND CONVERT( id_cliente USING utf8mb4 ) = @cliente
                     AND UPPER( TRIM( estatus ) ) = 'COMPLEMENTO GENERADO'
                     AND COALESCE( TRIM( uuid_pago ), '' ) = ''
                     AND fecha_cancelacion IS NULL
                     AND COALESCE( TRIM( motivo_cancelacion ), '' ) = '' );
SET @abonos   := ( SELECT COUNT(*) FROM tmp_s25_abo );
SET @suma     := ( SELECT COALESCE( SUM( importe_abono ), 0 ) FROM tmp_s25_abo );
SET @otro_cli := ( SELECT COUNT(*) FROM tmp_s25_abo WHERE id_cliente <> @cliente OR uuid_fac = '' );
SET @rep_ok   := ( SELECT COUNT(*) FROM facturas_historico
                   WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
                     AND CONVERT( folio_factura USING utf8mb4 ) = @folio_rep
                     AND tipo_comprobante = 'P' AND estatus = 'P'
                     AND COALESCE( TRIM( uuid ), '' ) = '' );
SET @rep_filas := ( SELECT COUNT(*) FROM facturas_historico
                    WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
                      AND CONVERT( folio_factura USING utf8mb4 ) = @folio_rep );
SET @rep_otros := ( SELECT COUNT(*) FROM det_complemento_pagos
                    WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
                      AND CONVERT( folio_factura USING utf8mb4 ) = @folio_rep
                      AND COALESCE( id_pago_cxc, 0 ) <> @id_pago );
SET @rep_det   := ( SELECT COUNT(*) FROM det_complemento_pagos
                    WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
                      AND CONVERT( folio_factura USING utf8mb4 ) = @folio_rep
                      AND id_pago_cxc = @id_pago );
SET @otro_rep  := ( SELECT COUNT(*) FROM det_complemento_pagos
                    WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
                      AND id_pago_cxc = @id_pago
                      AND CONVERT( folio_factura USING utf8mb4 ) <> @folio_rep );
SET @car_mal   := ( SELECT COUNT(*) FROM tmp_s25 WHERE cargos_activos <> 1 OR total IS NULL );

SET @ok := IF( @empresas = 1 AND @tablas = 1 AND @pago_ok = 1 AND @abonos > 0
               AND ABS( @suma - @importe ) < 0.005 AND @otro_cli = 0
               AND @rep_ok = 1 AND @rep_filas = 1 AND @rep_otros = 0 AND @rep_det > 0
               AND @otro_rep = 0 AND @car_mal = 0, 1, 0 );
SET @aplicar := IF( @aplicar = 1 AND @ok = 1, 1, 0 );

SELECT @lote AS lote_ANOTARLO, @emp AS empresa,
       IF( @empresas = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC ***' ) AS rev_empresa,
       IF( @tablas = 1, 'OK', '*** FALTA cxc_bitacora_ajustes (PASO 19) ***' ) AS rev_bitacora,
       IF( @pago_ok = 1, 'OK', '*** EL PAGO NO ESTA EN COMPLEMENTO GENERADO SIN UUID, O NO ES DEL CLIENTE ***' ) AS rev_pago,
       IF( @abonos > 0 AND ABS( @suma - @importe ) < 0.005 AND @otro_cli = 0, 'OK',
           CONCAT( '*** ABONOS ACTIVOS: ', @abonos, ' POR ', @suma, ' (SE ESPERABA ', @importe, ') ***' ) ) AS rev_abonos,
       IF( @rep_ok = 1 AND @rep_filas = 1, 'OK', '*** EL REP NO EXISTE, ESTA REPETIDO, YA TIENE UUID O NO ESTA EN P ***' ) AS rev_rep,
       IF( @rep_otros = 0 AND @rep_det > 0, 'OK', '*** EL REP AMPARA OTROS PAGOS: NO SE PUEDE DESCARTAR ASI ***' ) AS rev_rep_pagos,
       IF( @otro_rep = 0, 'OK', '*** EL PAGO APARECE EN OTRO REP ***' ) AS rev_otro_rep,
       IF( @car_mal = 0, 'OK', '*** ALGUNA FACTURA NO TIENE UN SOLO CARGO ACTIVO ***' ) AS rev_cargos,
       IF( @aplicar = 1, 'SE APLICARA', 'SOLO VISTA PREVIA' ) AS modo;


-- =============================================================================
-- 4. APLICAR (solo con @aplicar = 1). Sin DDL desde aqui.
-- =============================================================================
START TRANSACTION;

-- 4a. Respaldo de abonos, cargos, pago y REP.
INSERT INTO cxc_bitacora_ajustes
       ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, folio_factura, uuid, categoria,
         importe, saldo_anterior, estatus_anterior, saldo_nuevo, estatus_nuevo, usuario, observacion )
SELECT a.id_empresa, @lote, NOW(), 'SCRIPT 25', 'ABONO_CANCELADO', a.id_fila, t.id_cargo, a.folio_factura,
       a.uuid_fac, 'PAGO_SIN_TIMBRAR', a.importe_abono, NULL, a.estatus, NULL, 'CANCELADO', @usuario,
       LEFT( CONCAT( 'PAGO ', @id_pago, ' REP ', @folio_rep ), 250 )
FROM tmp_s25_abo a
JOIN tmp_s25 t ON t.uuid_fac = a.uuid_fac
WHERE @aplicar = 1;

INSERT INTO cxc_bitacora_ajustes
       ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, folio_factura, uuid, categoria,
         importe, saldo_anterior, estatus_anterior, saldo_nuevo, estatus_nuevo, usuario, observacion )
SELECT @emp, @lote, NOW(), 'SCRIPT 25', 'CARGO_ACTUALIZADO', t.id_cargo, t.id_cargo, t.folio_factura,
       t.uuid_fac, 'PAGO_SIN_TIMBRAR', t.abono_de_este_pago, t.saldo_actual, t.estatus_actual,
       t.saldo_nuevo, IF( t.saldo_nuevo <= 0, 'LIQUIDADA', 'PENDIENTE' ), @usuario,
       LEFT( CONCAT( 'PAGO ', @id_pago, ' REP ', @folio_rep ), 250 )
FROM tmp_s25 t
WHERE @aplicar = 1;

INSERT INTO cxc_bitacora_ajustes
       ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, folio_factura, uuid, categoria,
         importe, saldo_anterior, estatus_anterior, saldo_nuevo, estatus_nuevo, usuario, observacion )
SELECT @emp, @lote, NOW(), 'SCRIPT 25', 'PAGO_CANCELADO', @id_pago, NULL, NULL, NULL, 'PAGO_SIN_TIMBRAR',
       @suma, NULL, 'COMPLEMENTO GENERADO', NULL, 'CANCELADO', @usuario, LEFT( @motivo, 250 )
FROM DUAL
WHERE @aplicar = 1;

INSERT INTO cxc_bitacora_ajustes
       ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, folio_factura, uuid, categoria,
         importe, saldo_anterior, estatus_anterior, saldo_nuevo, estatus_nuevo, usuario, observacion )
SELECT @emp, @lote, NOW(), 'SCRIPT 25', 'REP_DESCARTADO', 0, NULL, @folio_rep, NULL, 'PAGO_SIN_TIMBRAR',
       @suma, NULL, 'P', NULL, 'C', @usuario, LEFT( CONCAT( 'REP SIN TIMBRAR DEL PAGO ', @id_pago ), 250 )
FROM DUAL
WHERE @aplicar = 1;

-- 4b. Abonos del pago -> CANCELADO.
UPDATE mov_clientes_detalle a
JOIN cxc_bitacora_ajustes b ON b.id_fila = a.id_fila
SET a.estatus = 'CANCELADO'
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote
  AND b.accion = 'ABONO_CANCELADO'
  AND a.tipo_movimiento = 'ABONO'
  AND a.id_pago = @id_pago
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO';
SELECT ROW_COUNT() AS abonos_cancelados;

-- 4c. Saldo nuevo de cada cargo.
UPDATE mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
SET c.saldo_documento = b.saldo_nuevo,
    c.estatus         = b.estatus_nuevo
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote
  AND b.accion = 'CARGO_ACTUALIZADO'
  AND c.tipo_movimiento = 'CARGO'
  AND ABS( c.saldo_documento - b.saldo_anterior ) < 0.005;
SELECT ROW_COUNT() AS cargos_actualizados;

-- 4d. Pago -> CANCELADO (uuid_pago y fecha_timbrado quedan como estan: vacios).
UPDATE mov_clientes_pagos
SET estatus = 'CANCELADO',
    fecha_cancelacion = NOW(),
    motivo_cancelacion = LEFT( @motivo, 250 )
WHERE @aplicar = 1
  AND CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND id_pago = @id_pago
  AND UPPER( TRIM( estatus ) ) = 'COMPLEMENTO GENERADO'
  AND COALESCE( TRIM( uuid_pago ), '' ) = '';
SELECT ROW_COUNT() AS pagos_cancelados;

-- 4e. REP sin timbrar -> 'C' (descartado; el registro y su folio se conservan).
UPDATE facturas_historico
SET estatus = 'C'
WHERE @aplicar = 1
  AND CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( folio_factura USING utf8mb4 ) = @folio_rep
  AND tipo_comprobante = 'P' AND estatus = 'P'
  AND COALESCE( TRIM( uuid ), '' ) = '';
SELECT ROW_COUNT() AS rep_descartados;


-- -----------------------------------------------------------------------------
-- 4f. Reconstruir el maestro (solo con @aplicar = 1). Igual que el script 06.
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


-- =============================================================================
-- 5. RESULTADO (dentro de la transaccion). Con @aplicar = 1 debe salir:
--    abonos_cancelados = 2, cargos_actualizados = 2, pagos_cancelados = 1,
--    rep_descartados = 1. Si algo no cuadra: ROLLBACK.
-- =============================================================================
SELECT @lote AS lote, accion, COUNT(*) AS filas, SUM( importe ) AS importe
FROM cxc_bitacora_ajustes
WHERE CONVERT( lote USING utf8mb4 ) = @lote
GROUP BY accion;

SELECT id_pago, estatus, fecha_cancelacion, motivo_cancelacion
FROM mov_clientes_pagos
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_pago = @id_pago;

SELECT c.id_fila, c.folio_factura, c.total, c.saldo_documento, c.estatus
FROM mov_clientes_detalle c
JOIN tmp_s25 t ON t.id_cargo = c.id_fila
ORDER BY c.folio_factura;

SELECT folio_factura, estatus, uuid
FROM facturas_historico
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( folio_factura USING utf8mb4 ) = @folio_rep;

SELECT id_cliente, cargos, abonos, saldo, saldo_vencido
FROM mov_clientes_maestro
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( id_cliente USING utf8mb4 ) = @cliente;

-- Vista previa: ROLLBACK.  Con @aplicar = 1 y todo correcto: COMMIT.
