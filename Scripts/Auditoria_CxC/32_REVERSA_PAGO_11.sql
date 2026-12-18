-- =============================================================================
-- AUDITORIA CxC - 32 REVERSA DEL 32_REAPLICAR_PAGO_11.sql
--
-- Deshace un lote (ej. CXC32-20261218-100000) con lo guardado en
-- cxc_bitacora_ajustes: regresa importe del abono 991, saldo y estatus de los
-- 4 movimientos, quita la nota del 32 en observaciones, marca el lote como
-- revertido (no lo borra) y reconstruye el maestro.
--
-- NO REVIERTE si ya se genero el REP sustituto del pago 11 (hay renglones en
-- det_complemento_pagos con un REP distinto de B00047395) o si los movimientos
-- cambiaron despues del 32: queda en vista previa.
--
-- @aplicar = 0 vista previa; 1 revierte dentro de una transaccion que queda
-- ABIERTA: revisar y ejecutar a mano COMMIT o ROLLBACK.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc     := 'MOEL950228RS9';
SET @lote    := CONVERT( 'CXC32-AAAAMMDD-HHMMSS' USING utf8mb4 );   -- el lote a revertir
SET @aplicar := 0;

SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @obs     := CONVERT( CONCAT( 'PAGO 11 REAPLICADO A B00046224 ', @lote, ' (script 32)' ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT32R ', CURRENT_USER() ), 30 );
SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @en_lote  := ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
                   WHERE CONVERT( lote USING utf8mb4 ) = @lote AND CONVERT( id_empresa USING utf8mb4 ) = @emp
                     AND origen = 'SCRIPT 32' AND revertido = 'N' );

-- REP generados para el pago 11 distintos del original.
SET @reps     := ( SELECT COUNT(*) FROM det_complemento_pagos
                   WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_pago_cxc = 11
                     AND TRIM( folio_factura ) <> 'B00047395' );

-- Movimientos que ya no estan como los dejo el 32.
SET @conflictos := ( SELECT COUNT(*) FROM mov_clientes_detalle c
                     JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
                     WHERE CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N'
                       AND ( ABS( c.saldo_documento - b.saldo_nuevo ) > 0.005
                             OR COALESCE( c.estatus, '' ) <> b.estatus_nuevo
                             OR ( c.id_fila = 991 AND ABS( c.importe_abono - 3499.45 ) > 0.005 ) ) );

SET @aplicar := IF( @aplicar = 1 AND @empresas = 1 AND @en_lote = 4 AND @reps = 0 AND @conflictos = 0, 1, 0 );
SELECT @lote AS lote, @en_lote AS movimientos_por_revertir, @reps AS rep_nuevos, @conflictos AS conflictos,
       IF( @empresas = 1, 'OK', '*** REVISAR @rfc ***' ) AS revision_empresa,
       IF( @en_lote = 4, 'OK', '*** LOTE NO ENCONTRADO O YA REVERTIDO ***' ) AS revision_lote,
       IF( @reps = 0, 'OK', '*** YA SE GENERO EL REP SUSTITUTO: NO SE REVIERTE ***' ) AS revision_rep,
       IF( @conflictos = 0, 'OK', '*** HAY CAMBIOS POSTERIORES: NO SE REVIERTE ***' ) AS revision_conflictos,
       IF( @aplicar = 1, 'SE REVERTIRA', 'SOLO VISTA PREVIA' ) AS modo;

SELECT b.accion, b.id_fila, b.folio_factura, b.importe, b.saldo_anterior, b.estatus_anterior,
       b.saldo_nuevo, b.estatus_nuevo, b.revertido
FROM cxc_bitacora_ajustes b
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote
ORDER BY b.id_fila;


-- =============================================================================
-- REVERTIR (solo con @aplicar = 1).
-- =============================================================================
START TRANSACTION;

UPDATE mov_clientes_detalle c
JOIN cxc_bitacora_ajustes b ON b.id_fila = c.id_fila
SET c.saldo_documento = b.saldo_anterior,
    c.estatus         = b.estatus_anterior,
    c.importe_abono   = IF( c.id_fila = 991, b.importe, c.importe_abono ),
    c.observaciones   = NULLIF( REPLACE( REPLACE( c.observaciones, CONCAT( ' | ', @obs ), '' ), @obs, '' ), '' )
WHERE @aplicar = 1
  AND CONVERT( b.lote USING utf8mb4 ) = @lote AND b.revertido = 'N' AND b.origen = 'SCRIPT 32';
SELECT ROW_COUNT() AS movimientos_restaurados;

UPDATE cxc_bitacora_ajustes
SET revertido = 'S', fecha_reversa = NOW(), usuario_reversa = @usuario
WHERE @aplicar = 1
  AND CONVERT( lote USING utf8mb4 ) = @lote AND revertido = 'N';
SELECT ROW_COUNT() AS bitacora_marcada;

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

SELECT id_fila, tipo_movimiento, folio_factura, importe_cargo, importe_abono, saldo_documento, id_pago, estatus
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp AND id_fila IN ( 676, 766, 990, 991 )
ORDER BY folio_factura, id_fila;

-- Siempre terminar con UNO de los dos (con @aplicar = 0 usar ROLLBACK):
--   COMMIT;
--   ROLLBACK;
