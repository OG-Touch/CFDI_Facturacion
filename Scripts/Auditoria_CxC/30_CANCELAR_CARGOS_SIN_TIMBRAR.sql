-- =============================================================================
-- AUDITORIA CxC - 30 CANCELAR CARGOS DE FACTURAS QUE NUNCA SE TIMBRARON
--
-- Algunas facturas PPD crearon su CARGO en CxC aunque nunca se timbraron (sin
-- UUID, estatus P); casi siempre se volvio a capturar y la factura timbrada
-- tiene su propio cargo: el cliente debe dos veces lo mismo (en MOEL el
-- 8-dic: B00046521 con B00046522 y B00046527 con B00046528).
--
-- QUE CARGOS ENTRAN (accion CANCELAR):
--   CARGO activo (no CANCELADO), origen distinto de REMISION, sin UUID en el
--   cargo, cuyo folio en facturas_historico NO esta timbrado (sin UUID y
--   estatus distinto de T) y SIN abonos activos.
-- NO SE CANCELA (accion REVISAR): el cargo tiene abonos activos (lo decide la
--   contadora), o el folio no existe en facturas_historico.
--
-- Cancelar = estatus CANCELADO, saldo 0 y una nota en observaciones. No toca
-- facturas_historico, REP ni pagos.
-- RESPALDO Y REVERSA: cada cargo queda en cxc_bitacora_ajustes (origen
--   SCRIPT 30, accion CARGO_CANCELADO, saldo y estatus anteriores) con el lote
--   de esta corrida (primer resultado: anotarlo). 30_REVERSA_CARGOS_SIN_TIMBRAR.sql lo
--   deshace. Despues se reconstruye el maestro de los clientes.
--
-- @aplicar = 0: vista previa, no cambia nada.
-- @aplicar = 1: aplica dentro de una transaccion que queda ABIERTA: revisar el
--   resultado y ejecutar a mano COMMIT o ROLLBACK. Repetible.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc     := 'MOEL950228RS9';
SET @aplicar := 0;

SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @lote    := CONVERT( CONCAT( 'CXC30-', DATE_FORMAT( NOW(), '%Y%m%d-%H%i%s' ) ) USING utf8mb4 );
SET @obs     := CONVERT( CONCAT( 'FACTURA NO TIMBRADA: CARGO CANCELADO ', @lote, ' (script 30)' ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT30 ', CURRENT_USER() ), 30 );

SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @tablas   := ( SELECT COUNT(*) FROM information_schema.TABLES
                   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cxc_bitacora_ajustes' );
SET @aplicar  := IF( @aplicar = 1 AND @empresas = 1 AND @tablas = 1, 1, 0 );

SELECT @lote AS lote, @emp AS empresa,
       IF( @empresas = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc ***' ) AS revision_empresa,
       IF( @tablas = 1, 'OK', '*** FALTA cxc_bitacora_ajustes (PASO 19 DE ModEstructuraBD) ***' ) AS revision_bitacora,
       IF( @aplicar = 1, 'SE APLICARA', 'SOLO VISTA PREVIA' ) AS modo;


-- -----------------------------------------------------------------------------
-- 1. Folios de facturas que nunca se timbraron.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r30_nt;
CREATE TEMPORARY TABLE tmp_r30_nt AS
SELECT CONVERT( CAST( TRIM( f.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       f.fecha_factura, COALESCE( f.estatus, '' ) AS estatus_fac, f.total AS total_fac,
       CONVERT( TRIM( COALESCE( f.id_cliente, '' ) ) USING utf8mb4 ) AS id_cliente_fac
FROM facturas_historico f
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND COALESCE( f.uuid, '' ) = ''
  AND COALESCE( f.estatus, '' ) <> 'T'
  -- que no exista otra fila del mismo folio ya timbrada
  AND NOT EXISTS ( SELECT 1 FROM facturas_historico t
                   WHERE CONVERT( t.id_empresa USING utf8mb4 ) = @emp
                     AND TRIM( t.folio_factura ) = TRIM( f.folio_factura )
                     AND COALESCE( t.uuid, '' ) <> '' );
ALTER TABLE tmp_r30_nt ADD INDEX ( folio_key );

-- Abonos activos por cargo.
DROP TEMPORARY TABLE IF EXISTS tmp_r30_ab;
CREATE TEMPORARY TABLE tmp_r30_ab AS
SELECT a.id_fila_relacionada AS id_cargo, SUM( a.importe_abono ) AS abonos, COUNT(*) AS num_abonos
FROM mov_clientes_detalle a
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO'
  AND COALESCE( a.id_fila_relacionada, 0 ) > 0
GROUP BY a.id_fila_relacionada;
ALTER TABLE tmp_r30_ab ADD INDEX ( id_cargo );


-- -----------------------------------------------------------------------------
-- 2. Cargos activos de esos folios.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r30;
CREATE TEMPORARY TABLE tmp_r30 AS
SELECT c.id_fila, TRIM( c.folio_factura ) AS folio, c.id_cliente, c.nombre_cliente,
       c.fecha_factura AS fecha_cargo, c.origen, c.importe_cargo, c.saldo_documento,
       COALESCE( c.estatus, '' ) AS estatus_cargo,
       n.estatus_fac, n.total_fac,
       COALESCE( b.abonos, 0 ) AS abonos, COALESCE( b.num_abonos, 0 ) AS num_abonos,
       IF( COALESCE( b.abonos, 0 ) > 0.005, 'REVISAR', 'CANCELAR' ) AS accion,
       IF( COALESCE( b.abonos, 0 ) > 0.005, 'EL CARGO TIENE ABONOS: LO DECIDE LA CONTADORA', '' ) AS motivo
FROM mov_clientes_detalle c
STRAIGHT_JOIN tmp_r30_nt n ON n.folio_key = CONVERT( TRIM( c.folio_factura ) USING utf8mb4 )
LEFT JOIN tmp_r30_ab b ON b.id_cargo = c.id_fila
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND COALESCE( c.origen, '' ) <> 'REMISION'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO'
  AND COALESCE( c.uuid, '' ) = '';
ALTER TABLE tmp_r30 ADD INDEX ( id_fila );

-- Copia para el UPDATE (una tabla TEMPORARY por consulta).
DROP TEMPORARY TABLE IF EXISTS tmp_r30_can;
CREATE TEMPORARY TABLE tmp_r30_can AS
SELECT id_fila, saldo_documento, estatus_cargo FROM tmp_r30 WHERE accion = 'CANCELAR';
ALTER TABLE tmp_r30_can ADD INDEX ( id_fila );


-- =============================================================================
-- RESULTADO 2: cargos encontrados.
-- =============================================================================
SELECT accion, id_fila, folio, fecha_cargo, id_cliente, nombre_cliente, origen,
       importe_cargo, abonos, saldo_documento, estatus_cargo, estatus_fac, total_fac, motivo
FROM tmp_r30
ORDER BY accion, fecha_cargo, folio;

-- Saldo de esos clientes hoy (antes de cancelar).
SELECT m.id_cliente, m.nombre_cliente, m.saldo AS saldo_maestro_hoy
FROM mov_clientes_maestro m
WHERE CONVERT( m.id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( m.id_cliente USING utf8mb4 ) IN ( SELECT CONVERT( id_cliente USING utf8mb4 ) FROM tmp_r30 )
ORDER BY m.nombre_cliente;


-- =============================================================================
-- APLICAR (solo con @aplicar = 1). Transaccion ABIERTA al terminar.
-- =============================================================================
START TRANSACTION;

INSERT INTO cxc_bitacora_ajustes
       ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, folio_factura, uuid, categoria,
         importe, saldo_anterior, estatus_anterior, saldo_nuevo, estatus_nuevo, usuario, observacion )
SELECT @emp, @lote, NOW(), 'SCRIPT 30', 'CARGO_CANCELADO', t.id_fila, t.id_fila, t.folio, NULL,
       'FACTURA_NO_TIMBRADA', t.importe_cargo, t.saldo_documento, t.estatus_cargo, 0, 'CANCELADO', @usuario,
       LEFT( CONCAT( 'FACTURA ', t.folio, ' SIN TIMBRAR (estatus ', t.estatus_fac, ')' ), 250 )
FROM tmp_r30 t
WHERE @aplicar = 1
  AND t.accion = 'CANCELAR';

UPDATE tmp_r30_can x
STRAIGHT_JOIN mov_clientes_detalle c ON c.id_fila = x.id_fila
SET c.estatus = 'CANCELADO',
    c.saldo_documento = 0,
    c.observaciones = RIGHT( CONCAT_WS( ' | ', c.observaciones, @obs ), 500 )
WHERE @aplicar = 1
  AND CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO';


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
       ( SELECT COUNT(*) FROM tmp_r30_can ) AS cargos_a_cancelar,
       ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
         WHERE CONVERT( lote USING utf8mb4 ) = @lote AND origen = 'SCRIPT 30' ) AS en_bitacora;

-- Como quedaron los cargos y el saldo de esos clientes.
SELECT c.id_fila, c.folio_factura, c.estatus, c.saldo_documento
FROM tmp_r30_can x
STRAIGHT_JOIN mov_clientes_detalle c ON c.id_fila = x.id_fila
ORDER BY c.id_fila;

SELECT m.id_cliente, m.nombre_cliente, m.saldo AS saldo_maestro
FROM mov_clientes_maestro m
WHERE CONVERT( m.id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( m.id_cliente USING utf8mb4 ) IN ( SELECT CONVERT( id_cliente USING utf8mb4 ) FROM tmp_r30 )
ORDER BY m.nombre_cliente;

-- Siempre terminar con UNO de los dos (con @aplicar = 0 usar ROLLBACK):
--   COMMIT;
--   ROLLBACK;
