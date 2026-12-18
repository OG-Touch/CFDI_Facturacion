-- =============================================================================
-- AUDITORIA CxC - 32 REAPLICAR EL PAGO 11 (REP B00047395, KAREN JAZMIN ROMERO MORALES)
--
-- El pago 11 (01/12/2026, transferencia 03, 3,499.45, TIMBRADO en el REP
-- B00047395, UUID 84581c0b-...) se aplico mal:
--   abono 990 a B00046475: 3,454.22 (cargo 766 quedo LIQUIDADA)
--   abono 991 a B00046224:    45.23 (cargo 676 quedo con 3,454.22)
-- La contadora (17-dic) confirma que el pago completo es de B00046224 y que el
-- cliente todavia debe B00046475. Queda asi:
--   abono 990 CANCELADO; cargo 766 (B00046475) regresa a 3,454.22 PENDIENTE
--   abono 991 de 3,499.45, saldo 0 LIQUIDADA; cargo 676 (B00046224) 0 LIQUIDADA
-- El saldo total del cliente no cambia (3,454.22). El pago sigue TIMBRADO.
--
-- DESPUES: generar el REP sustituto (04) del pago 11 con el exe nuevo
--   (Detalle del pago -> Crear complemento), timbrarlo y al final cancelar
--   B00047395 con motivo 01 apuntando al nuevo. Correr este script justo
--   antes de generar el sustituto.
--
-- Solo aplica si los 4 movimientos y el pago estan EXACTAMENTE como arriba
--   (revision_estado = OK). Si alguno cambio no hace nada.
-- No toca REP, det_complemento_pagos ni facturas_historico.
-- RESPALDO Y REVERSA: los 4 movimientos quedan en cxc_bitacora_ajustes
--   (origen SCRIPT 32) con el lote de esta corrida (primer resultado:
--   anotarlo). 32_REVERSA_PAGO_11.sql lo deshace.
--
-- @aplicar = 0: vista previa, no cambia nada.
-- @aplicar = 1: aplica dentro de una transaccion que queda ABIERTA: revisar el
--   resultado y ejecutar a mano COMMIT o ROLLBACK.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc     := 'MOEL950228RS9';
SET @aplicar := 0;

SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @lote    := CONVERT( CONCAT( 'CXC32-', DATE_FORMAT( NOW(), '%Y%m%d-%H%i%s' ) ) USING utf8mb4 );
SET @obs     := CONVERT( CONCAT( 'PAGO 11 REAPLICADO A B00046224 ', @lote, ' (script 32)' ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT32 ', CURRENT_USER() ), 30 );

SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @tablas   := ( SELECT COUNT(*) FROM information_schema.TABLES
                   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cxc_bitacora_ajustes' );

-- Estado esperado (cada uno debe dar 1).
SET @ok_pago := ( SELECT COUNT(*) FROM mov_clientes_pagos
                  WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_pago = 11
                    AND estatus = 'TIMBRADO' AND ABS( importe_pago - 3499.45 ) < 0.005 );
SET @ok_990  := ( SELECT COUNT(*) FROM mov_clientes_detalle
                  WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_fila = 990
                    AND tipo_movimiento = 'ABONO' AND id_pago = 11 AND id_fila_relacionada = 766
                    AND TRIM( folio_factura ) = 'B00046475'
                    AND ABS( importe_abono - 3454.22 ) < 0.005 AND COALESCE( estatus, '' ) <> 'CANCELADO' );
SET @ok_991  := ( SELECT COUNT(*) FROM mov_clientes_detalle
                  WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_fila = 991
                    AND tipo_movimiento = 'ABONO' AND id_pago = 11 AND id_fila_relacionada = 676
                    AND TRIM( folio_factura ) = 'B00046224'
                    AND ABS( importe_abono - 45.23 ) < 0.005 AND COALESCE( estatus, '' ) <> 'CANCELADO' );
SET @ok_766  := ( SELECT COUNT(*) FROM mov_clientes_detalle
                  WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_fila = 766
                    AND tipo_movimiento = 'CARGO' AND TRIM( folio_factura ) = 'B00046475'
                    AND ABS( importe_cargo - 3454.22 ) < 0.005 AND ABS( saldo_documento ) < 0.005
                    AND COALESCE( estatus, '' ) <> 'CANCELADO' );
SET @ok_676  := ( SELECT COUNT(*) FROM mov_clientes_detalle
                  WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_fila = 676
                    AND tipo_movimiento = 'CARGO' AND TRIM( folio_factura ) = 'B00046224'
                    AND ABS( importe_cargo - 3499.45 ) < 0.005 AND ABS( saldo_documento - 3454.22 ) < 0.005
                    AND COALESCE( estatus, '' ) <> 'CANCELADO' );
-- Que no haya otros abonos activos en esas dos facturas.
SET @otros   := ( SELECT COUNT(*) FROM mov_clientes_detalle
                  WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND tipo_movimiento = 'ABONO'
                    AND id_fila_relacionada IN ( 766, 676 ) AND id_fila NOT IN ( 990, 991 )
                    AND COALESCE( estatus, '' ) <> 'CANCELADO' );
SET @ya      := ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
                  WHERE origen = 'SCRIPT 32' AND revertido = 'N' );

SET @estado  := IF( @ok_pago = 1 AND @ok_990 = 1 AND @ok_991 = 1 AND @ok_766 = 1 AND @ok_676 = 1
                    AND @otros = 0 AND COALESCE( @ya, 0 ) = 0, 1, 0 );
SET @aplicar := IF( @aplicar = 1 AND @empresas = 1 AND @tablas = 1 AND @estado = 1, 1, 0 );

SELECT @lote AS lote, @emp AS empresa,
       IF( @empresas = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc ***' ) AS revision_empresa,
       IF( @tablas = 1, 'OK', '*** FALTA cxc_bitacora_ajustes (PASO 19 DE ModEstructuraBD) ***' ) AS revision_bitacora,
       IF( @estado = 1, 'OK', '*** LOS MOVIMIENTOS NO ESTAN COMO SE ESPERABA: NO SE APLICA ***' ) AS revision_estado,
       @ok_pago AS pago_11, @ok_990 AS abono_990, @ok_991 AS abono_991, @ok_766 AS cargo_766,
       @ok_676 AS cargo_676, @otros AS otros_abonos, @ya AS ya_aplicado,
       IF( @aplicar = 1, 'SE APLICARA', 'SOLO VISTA PREVIA' ) AS modo;

-- Como estan hoy.
SELECT id_fila, fecha_movimiento, tipo_movimiento, origen, folio_factura, importe_cargo,
       importe_abono, saldo_documento, id_pago, num_parcialidad, estatus
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_fila IN ( 676, 766, 990, 991 )
ORDER BY folio_factura, id_fila;


-- =============================================================================
-- APLICAR (solo con @aplicar = 1). Transaccion ABIERTA al terminar.
-- =============================================================================
START TRANSACTION;

-- Bitacora: importe = importe_abono anterior en los abonos; saldo/estatus anteriores.
INSERT INTO cxc_bitacora_ajustes
       ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, folio_factura, uuid, categoria,
         importe, saldo_anterior, estatus_anterior, saldo_nuevo, estatus_nuevo, usuario, observacion )
SELECT @emp, @lote, NOW(), 'SCRIPT 32',
       CASE d.id_fila WHEN 990 THEN 'ABONO_CANCELADO' WHEN 991 THEN 'ABONO_AJUSTADO' ELSE 'CARGO_AJUSTADO' END,
       d.id_fila, IF( d.tipo_movimiento = 'CARGO', d.id_fila, d.id_fila_relacionada ),
       TRIM( d.folio_factura ), d.uuid, 'REAPLICAR_PAGO_11',
       IF( d.tipo_movimiento = 'CARGO', d.importe_cargo, d.importe_abono ),
       d.saldo_documento, d.estatus,
       CASE d.id_fila WHEN 990 THEN d.saldo_documento WHEN 991 THEN 0 WHEN 766 THEN 3454.22 ELSE 0 END,
       CASE d.id_fila WHEN 990 THEN 'CANCELADO' WHEN 991 THEN 'LIQUIDADA' WHEN 766 THEN 'PENDIENTE' ELSE 'LIQUIDADA' END,
       @usuario,
       CASE d.id_fila WHEN 991 THEN 'IMPORTE 45.23 -> 3499.45' ELSE 'PAGO 11 REAPLICADO A B00046224' END
FROM mov_clientes_detalle d
WHERE @aplicar = 1
  AND CONVERT( d.id_empresa USING utf8mb4 ) = @emp AND d.id_fila IN ( 676, 766, 990, 991 );

-- Abono 990 (B00046475): cancelado.
UPDATE mov_clientes_detalle
SET estatus = 'CANCELADO',
    observaciones = RIGHT( CONCAT_WS( ' | ', observaciones, @obs ), 500 )
WHERE @aplicar = 1
  AND CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_fila = 990 AND tipo_movimiento = 'ABONO';

-- Cargo 766 (B00046475): el cliente todavia lo debe.
UPDATE mov_clientes_detalle
SET saldo_documento = 3454.22, estatus = 'PENDIENTE',
    observaciones = RIGHT( CONCAT_WS( ' | ', observaciones, @obs ), 500 )
WHERE @aplicar = 1
  AND CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_fila = 766 AND tipo_movimiento = 'CARGO';

-- Abono 991 (B00046224): el pago completo.
UPDATE mov_clientes_detalle
SET importe_abono = 3499.45, saldo_documento = 0, estatus = 'LIQUIDADA',
    observaciones = RIGHT( CONCAT_WS( ' | ', observaciones, @obs ), 500 )
WHERE @aplicar = 1
  AND CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_fila = 991 AND tipo_movimiento = 'ABONO';

-- Cargo 676 (B00046224): liquidada.
UPDATE mov_clientes_detalle
SET saldo_documento = 0, estatus = 'LIQUIDADA',
    observaciones = RIGHT( CONCAT_WS( ' | ', observaciones, @obs ), 500 )
WHERE @aplicar = 1
  AND CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_fila = 676 AND tipo_movimiento = 'CARGO';


-- Reconstruir el maestro (solo con @aplicar = 1).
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


-- =============================================================================
-- RESULTADO
-- =============================================================================
SELECT IF( @aplicar = 1, 'APLICADO: REVISAR Y EJECUTAR COMMIT O ROLLBACK', 'VISTA PREVIA: NO SE CAMBIO NADA (ROLLBACK)' ) AS resultado,
       ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
         WHERE CONVERT( lote USING utf8mb4 ) = @lote AND origen = 'SCRIPT 32' ) AS en_bitacora;

SELECT id_fila, tipo_movimiento, folio_factura, importe_cargo, importe_abono, saldo_documento, id_pago, estatus
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_fila IN ( 676, 766, 990, 991 )
ORDER BY folio_factura, id_fila;

-- Siempre terminar con UNO de los dos (con @aplicar = 0 usar ROLLBACK):
--   COMMIT;
--   ROLLBACK;
