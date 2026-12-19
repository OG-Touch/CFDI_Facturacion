-- =============================================================================
-- AUDITORIA CxC - 34 REVERSA DE UN LOTE DEL 34_CORREGIR_CARGOS_REMISIONES.sql
--
-- Regresa el cargo, sus renglones de abono y el encabezado de la remision a
-- los valores de antes del lote, solo si el cargo sigue con el importe y el
-- saldo que puso el lote (si despues hubo abonos o ajustes sale CAMBIO
-- DESPUES y no se toca).
--
-- @aplicar = 0 vista previa; 1 revierte en una transaccion que queda ABIERTA:
-- revisar y ejecutar a mano COMMIT o ROLLBACK.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

SET @rfc     := 'MOEL950228RS9';
SET @lote    := CONVERT( 'CXC34-AAAAMMDD-HHMMSS' USING utf8mb4 );   -- el lote a revertir
SET @aplicar := 0;

SET @emp      := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                   WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @usuario  := LEFT( CONCAT( 'SCRIPT34R ', CURRENT_USER() ), 30 );
SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @aplicar  := IF( @aplicar = 1 AND @empresas = 1, 1, 0 );

DROP TEMPORARY TABLE IF EXISTS tmp_r34r;
CREATE TEMPORARY TABLE tmp_r34r AS
SELECT b.id, b.id_fila AS id_cargo,
       CONVERT( CAST( TRIM( b.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       STR_TO_DATE( SUBSTRING( b.observacion, 16, 10 ), '%Y-%m-%d' ) AS fecha_remision,
       b.saldo_anterior, b.estatus_anterior, m.importe_cargo AS cargo_hoy, m.saldo_documento AS saldo_hoy,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|CIMP=', -1 ), '|', 1 ), 'NULL' ) AS c_importe,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|CTOT=', -1 ), '|', 1 ), 'NULL' ) AS c_total,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|CSUB=', -1 ), '|', 1 ), 'NULL' ) AS c_subtotal,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|CDES=', -1 ), '|', 1 ), 'NULL' ) AS c_descuento,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|CIVA=', -1 ), '|', 1 ), 'NULL' ) AS c_iva,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|SUM=', -1 ), '|', 1 ), 'NULL' ) AS h_sumatoria,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|DES=', -1 ), '|', 1 ), 'NULL' ) AS h_descuentos,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|IVA=', -1 ), '|', 1 ), 'NULL' ) AS h_iva,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|TOT=', -1 ), '|', 1 ), 'NULL' ) AS h_total,
       IF( m.importe_cargo = b.importe AND m.saldo_documento = b.saldo_nuevo
           AND COALESCE( m.estatus, '' ) <> 'CANCELADO', 'REVERTIR', 'CAMBIO DESPUES' ) AS accion
FROM cxc_bitacora_ajustes b
JOIN mov_clientes_detalle m ON m.id_fila = b.id_fila
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote
  AND CONVERT( b.id_empresa USING utf8mb4 ) = @emp
  AND b.origen = 'SCRIPT 34' AND b.accion = 'CARGO_AJUSTADO' AND b.revertido = 'N';
ALTER TABLE tmp_r34r ADD INDEX ( folio_key, fecha_remision ), ADD INDEX ( id_cargo );

SELECT accion, folio_key AS remision, fecha_remision, cargo_hoy, c_importe AS cargo_que_regresa,
       saldo_hoy, saldo_anterior AS saldo_que_regresa, estatus_anterior
FROM tmp_r34r ORDER BY accion, fecha_remision, folio_key;

START TRANSACTION;

UPDATE mov_clientes_detalle m
JOIN tmp_r34r x ON x.id_cargo = m.id_fila
SET m.importe_cargo = x.c_importe, m.total = x.c_total, m.subtotal = x.c_subtotal,
    m.descuento = x.c_descuento, m.iva = x.c_iva,
    m.saldo_documento = x.saldo_anterior, m.estatus = x.estatus_anterior
WHERE @aplicar = 1 AND x.accion = 'REVERTIR';

UPDATE mov_clientes_detalle m
JOIN cxc_bitacora_ajustes b ON b.id_fila = m.id_fila
JOIN tmp_r34r x ON x.id_cargo = b.id_cargo
SET m.saldo_documento = b.saldo_anterior, m.estatus = b.estatus_anterior
WHERE @aplicar = 1 AND x.accion = 'REVERTIR'
  AND CONVERT( b.lote USING utf8mb4 ) = @lote
  AND b.origen = 'SCRIPT 34' AND b.accion = 'ABONO_SALDO' AND b.revertido = 'N';

UPDATE tmp_r34r x
STRAIGHT_JOIN remisiones_historico r
   ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
  AND r.fecha_remision = x.fecha_remision
SET r.sumatoria = x.h_sumatoria, r.descuentos = x.h_descuentos, r.iva = x.h_iva, r.total = x.h_total
WHERE @aplicar = 1 AND x.accion = 'REVERTIR'
  AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp;

UPDATE cxc_bitacora_ajustes b
JOIN tmp_r34r x ON x.id_cargo = b.id_cargo
SET b.revertido = 'S', b.fecha_reversa = NOW(), b.usuario_reversa = @usuario
WHERE @aplicar = 1 AND x.accion = 'REVERTIR'
  AND CONVERT( b.lote USING utf8mb4 ) = @lote AND b.origen = 'SCRIPT 34';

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

SELECT IF( @aplicar = 1, 'REVERTIDO: REVISAR Y EJECUTAR COMMIT O ROLLBACK', 'VISTA PREVIA: NO SE CAMBIO NADA' ) AS resultado,
       ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
         WHERE CONVERT( lote USING utf8mb4 ) = @lote AND origen = 'SCRIPT 34'
           AND accion = 'CARGO_AJUSTADO' AND revertido = 'S' ) AS revertidos;
