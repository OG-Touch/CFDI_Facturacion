-- =============================================================================
-- AUDITORIA CxC - 34 CARGOS DE REMISIONES CON EL TOTAL DE OTRA REMISION
--
-- Complemento del script 33. Las remisiones aplicadas a CxC mientras su total
-- estaba equivocado tienen el cargo con ese importe. Este script pone en el
-- cargo y en el encabezado la suma de los articulos, y recalcula el saldo:
--   saldo nuevo = importe nuevo - abonos activos del cargo.
--
-- ACCION CORREGIR (todas estas condiciones):
--   cargo activo origen REMISION, uno solo por remision;
--   un solo ticket de SIA, y la suma de los articulos igual al total del
--   ticket (total_venta, 0.01), sin articulos de otro ticket;
--   el saldo de hoy cuadra (importe del cargo menos abonos activos);
--   sus abonos activos, si hay, son solo DEVOLUCION_REMISION;
--   el saldo nuevo no queda negativo.
-- ACCION REVISAR: las demas con diferencia. No se tocan.
--
-- No toca articulos, importes de abonos, pagos, facturas ni SIA. Al final
-- reconstruye mov_clientes_maestro (misma regla que ActualizarMaestroCxC).
--
-- RESPALDO Y REVERSA: los valores anteriores quedan en cxc_bitacora_ajustes
--   (origen SCRIPT 34) con el lote del primer resultado: anotarlo.
--   34_REVERSA_CARGOS_REMISIONES.sql deshace un lote.
--
-- @aplicar = 0: vista previa, no cambia nada.
-- @aplicar = 1: aplica en una transaccion que queda ABIERTA: revisar y
--   ejecutar a mano COMMIT o ROLLBACK. Repetible.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc     := 'MOEL950228RS9';
SET @aplicar := 0;

SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @lote    := CONVERT( CONCAT( 'CXC34-', DATE_FORMAT( NOW(), '%Y%m%d-%H%i%s' ) ) USING utf8mb4 );
SET @obs     := CONVERT( CONCAT( 'TOTAL CORREGIDO ', @lote, ' (script 34)' ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT34 ', CURRENT_USER() ), 30 );

SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @tablas   := ( SELECT COUNT(*) FROM information_schema.TABLES
                   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cxc_bitacora_ajustes' );
SET @aplicar  := IF( @aplicar = 1 AND @empresas = 1 AND @tablas = 1, 1, 0 );

-- RESULTADO 1: lote y revision.
SELECT @lote AS lote, @emp AS empresa,
       IF( @empresas = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc ***' ) AS revision_empresa,
       IF( @tablas = 1, 'OK', '*** FALTA cxc_bitacora_ajustes ***' ) AS revision_bitacora,
       IF( @aplicar = 1, 'SE APLICARA', 'SOLO VISTA PREVIA' ) AS modo;


-- -----------------------------------------------------------------------------
-- 1. Cargos activos de remisiones.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r34_car;
CREATE TEMPORARY TABLE tmp_r34_car AS
SELECT CONVERT( CAST( TRIM( c.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       COUNT(*) AS n_cargos, MAX( c.id_fila ) AS id_cargo
FROM mov_clientes_detalle c
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO' AND c.origen = 'REMISION'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO'
GROUP BY 1;
ALTER TABLE tmp_r34_car ADD INDEX ( folio_key ), ADD INDEX ( id_cargo );

-- Abonos activos del cargo: por liga, o por folio si no tienen liga.
DROP TEMPORARY TABLE IF EXISTS tmp_r34_abo;
CREATE TEMPORARY TABLE tmp_r34_abo AS
SELECT k.id_cargo, a.id_fila AS id_abono, a.importe_abono, a.saldo_documento AS abo_saldo,
       a.estatus AS abo_estatus, a.origen AS abo_origen
FROM mov_clientes_detalle a
JOIN tmp_r34_car k
  ON k.id_cargo = a.id_fila_relacionada
  OR ( COALESCE( a.id_fila_relacionada, 0 ) = 0
       AND k.folio_key = CONVERT( TRIM( a.folio_factura ) USING utf8mb4 ) )
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO';
ALTER TABLE tmp_r34_abo ADD INDEX ( id_cargo );

DROP TEMPORARY TABLE IF EXISTS tmp_r34_sab;
CREATE TEMPORARY TABLE tmp_r34_sab AS
SELECT id_cargo, COUNT(*) AS n_abonos, SUM( importe_abono ) AS abonos,
       SUM( COALESCE( abo_origen, '' ) <> 'DEVOLUCION_REMISION' ) AS n_otros
FROM tmp_r34_abo GROUP BY id_cargo;
ALTER TABLE tmp_r34_sab ADD INDEX ( id_cargo );


-- -----------------------------------------------------------------------------
-- 2. Suma de los articulos de esas remisiones (cuentas de CalculaTotal).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r34_det;
CREATE TEMPORARY TABLE tmp_r34_det AS
SELECT k.folio_key, d.fecha_remision,
       ROUND( SUM( COALESCE( d.cantidad, 0 ) * COALESCE( d.precio, 0 ) ), 2 ) AS n_sumatoria,
       ROUND( SUM( COALESCE( d.descuento, 0 ) ), 2 )   AS n_descuentos,
       ROUND( SUM( COALESCE( d.iva_importe, 0 ) ), 2 ) AS n_iva,
       ROUND( SUM( COALESCE( d.total, 0 ) ), 2 )       AS n_total,
       COUNT( DISTINCT IF( TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[1-9][0-9]*$',
                           CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ), NULL ) ) AS tickets,
       MAX( IF( TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[1-9][0-9]*$',
                CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ), NULL ) ) AS ticket_max
FROM remisiones_detalle d
JOIN tmp_r34_car k ON k.folio_key = CONVERT( TRIM( d.folio_remision ) USING utf8mb4 )
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
GROUP BY 1, 2;
ALTER TABLE tmp_r34_det ADD INDEX ( folio_key, fecha_remision );


-- -----------------------------------------------------------------------------
-- 3. Cargos con diferencia y su accion.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r34;
CREATE TEMPORARY TABLE tmp_r34 AS
SELECT t.*, IF( t.motivo = '', 'CORREGIR', 'REVISAR' ) AS accion,
       ROUND( t.n_total - t.abonos, 2 ) AS n_saldo,
       CASE WHEN ROUND( t.n_total - t.abonos, 2 ) <= 0 THEN 'LIQUIDADA'
            WHEN t.abonos > 0 THEN 'PARCIAL' ELSE 'PENDIENTE' END AS n_estatus
FROM (
   SELECT x.folio_key, x.fecha_remision, r.nom_cliente, r.folio_venta, r.total_venta AS total_ticket,
          r.sumatoria AS h_sumatoria, r.descuentos AS h_descuentos, r.iva AS h_iva, r.total AS h_total,
          c.id_fila AS id_cargo, c.id_cliente, c.importe_cargo AS c_importe, c.total AS c_total,
          c.subtotal AS c_subtotal, c.descuento AS c_descuento, c.iva AS c_iva,
          c.saldo_documento AS c_saldo, c.estatus AS c_estatus,
          x.n_sumatoria, x.n_descuentos, x.n_iva, x.n_total,
          COALESCE( s.n_abonos, 0 ) AS n_abonos, COALESCE( s.abonos, 0 ) AS abonos,
          TRIM( LEADING '; ' FROM CONCAT(
            IF( k.n_cargos > 1, '; VARIOS CARGOS', '' ),
            IF( COALESCE( r.estatus, '' ) IN ( 'X', 'C' ) OR COALESCE( r.estatus_cxc, '' ) = 'CANCELADA', '; REMISION CANCELADA', '' ),
            IF( TRIM( COALESCE( r.folio_venta, '' ) ) = '', '; SIN FOLIO DE VENTA', '' ),
            IF( TRIM( COALESCE( r.folio_venta, '' ) ) LIKE '%-%', '; VARIOS TICKETS', '' ),
            IF( ABS( ROUND( COALESCE( r.total_venta, 0 ) - x.n_total, 2 ) ) > 0.01, '; ARTICULOS DISTINTOS AL TICKET', '' ),
            IF( x.tickets > 1, '; TRAE ARTICULOS DE OTRO TICKET',
                IF( x.tickets = 1 AND TRIM( COALESCE( r.folio_venta, '' ) ) REGEXP '^[0-9]+$'
                    AND CAST( TRIM( r.folio_venta ) AS UNSIGNED ) <> x.ticket_max,
                    '; LOS ARTICULOS SON DE OTRO TICKET', '' ) ),
            IF( COALESCE( s.n_otros, 0 ) > 0, '; TIENE PAGOS', '' ),
            IF( ABS( ROUND( c.importe_cargo - COALESCE( s.abonos, 0 ) - c.saldo_documento, 2 ) ) > 0.01,
                '; EL SALDO DE HOY NO CUADRA', '' ),
            IF( ROUND( x.n_total - COALESCE( s.abonos, 0 ), 2 ) < 0, '; SALDO NEGATIVO', '' )
          ) ) AS motivo
   FROM tmp_r34_det x
   JOIN tmp_r34_car k ON k.folio_key = x.folio_key
   JOIN mov_clientes_detalle c ON c.id_fila = k.id_cargo
   STRAIGHT_JOIN remisiones_historico r
         ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
        AND r.fecha_remision = x.fecha_remision
   LEFT JOIN tmp_r34_sab s ON s.id_cargo = k.id_cargo
   WHERE CONVERT( r.id_empresa USING utf8mb4 ) = @emp
     AND COALESCE( r.tipo_comprobante, '' ) <> 'NC'
     AND ( ABS( ROUND( c.importe_cargo - x.n_total, 2 ) ) > 0.05
        OR ABS( ROUND( COALESCE( r.total, 0 ) - x.n_total, 2 ) ) > 0.05 )
) t;
ALTER TABLE tmp_r34 ADD INDEX ( folio_key, fecha_remision ), ADD INDEX ( id_cargo );


-- =============================================================================
-- RESULTADO 2: detalle.
-- =============================================================================
SELECT accion, folio_key AS remision, fecha_remision, nom_cliente, folio_venta, total_ticket,
       h_total AS total_lista, id_cargo, c_importe AS cargo_hoy, n_total AS cargo_nuevo,
       n_abonos, abonos, c_saldo AS saldo_hoy, n_saldo AS saldo_nuevo,
       c_estatus AS estatus_hoy, n_estatus AS estatus_nuevo, motivo
FROM tmp_r34
ORDER BY accion, fecha_remision, folio_key;


-- =============================================================================
-- APLICAR (solo con @aplicar = 1). Transaccion ABIERTA al terminar.
-- =============================================================================
START TRANSACTION;

INSERT INTO cxc_bitacora_ajustes ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo,
       folio_factura, uuid, categoria, importe, saldo_anterior, estatus_anterior, saldo_nuevo,
       estatus_nuevo, usuario, observacion )
SELECT @emp, @lote, NOW(), 'SCRIPT 34', 'CARGO_AJUSTADO', x.id_cargo, x.id_cargo,
       x.folio_key, '', 'REMISION', x.n_total, x.c_saldo, x.c_estatus, x.n_saldo, x.n_estatus, @usuario,
       CONCAT( 'FECHA_REMISION ', DATE_FORMAT( x.fecha_remision, '%Y-%m-%d' ),
               '|CIMP=', COALESCE( x.c_importe, 'NULL' ),   '|CTOT=', COALESCE( x.c_total, 'NULL' ),
               '|CSUB=', COALESCE( x.c_subtotal, 'NULL' ),  '|CDES=', COALESCE( x.c_descuento, 'NULL' ),
               '|CIVA=', COALESCE( x.c_iva, 'NULL' ),
               '|SUM=', COALESCE( x.h_sumatoria, 'NULL' ),  '|DES=', COALESCE( x.h_descuentos, 'NULL' ),
               '|IVA=', COALESCE( x.h_iva, 'NULL' ),        '|TOT=', COALESCE( x.h_total, 'NULL' ), '|' )
FROM tmp_r34 x
WHERE @aplicar = 1 AND x.accion = 'CORREGIR';

INSERT INTO cxc_bitacora_ajustes ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo,
       folio_factura, uuid, categoria, importe, saldo_anterior, estatus_anterior, saldo_nuevo,
       estatus_nuevo, usuario, observacion )
SELECT @emp, @lote, NOW(), 'SCRIPT 34', 'ABONO_SALDO', a.id_abono, x.id_cargo,
       x.folio_key, '', 'REMISION', a.importe_abono, a.abo_saldo, a.abo_estatus,
       a.abo_saldo + ( x.n_total - x.c_importe ), x.n_estatus, @usuario,
       'SALDO DEL RENGLON DE ABONO; EL IMPORTE NO CAMBIA'
FROM tmp_r34_abo a
JOIN tmp_r34 x ON x.id_cargo = a.id_cargo
WHERE @aplicar = 1 AND x.accion = 'CORREGIR';

UPDATE mov_clientes_detalle m
JOIN tmp_r34_abo a ON a.id_abono = m.id_fila
JOIN tmp_r34 x ON x.id_cargo = a.id_cargo
SET m.saldo_documento = a.abo_saldo + ( x.n_total - x.c_importe ),
    m.estatus = x.n_estatus
WHERE @aplicar = 1 AND x.accion = 'CORREGIR';

UPDATE mov_clientes_detalle m
JOIN tmp_r34 x ON x.id_cargo = m.id_fila
SET m.importe_cargo   = x.n_total,
    m.total           = x.n_total,
    m.subtotal        = x.n_sumatoria,
    m.descuento       = x.n_descuentos,
    m.iva             = x.n_iva,
    m.saldo_documento = x.n_saldo,
    m.estatus         = x.n_estatus,
    m.observaciones   = RIGHT( CONCAT_WS( ' | ', m.observaciones, @obs ), 500 )
WHERE @aplicar = 1 AND x.accion = 'CORREGIR';

UPDATE tmp_r34 x
STRAIGHT_JOIN remisiones_historico r
   ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
  AND r.fecha_remision = x.fecha_remision
SET r.sumatoria  = x.n_sumatoria,
    r.descuentos = x.n_descuentos,
    r.iva        = x.n_iva,
    r.total      = x.n_total
WHERE @aplicar = 1 AND x.accion = 'CORREGIR'
  AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp;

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
-- RESULTADO 3: con @aplicar = 1, a_corregir = ya_iguales = en_bitacora.
-- =============================================================================
SELECT IF( @aplicar = 1, 'APLICADO: REVISAR Y EJECUTAR COMMIT O ROLLBACK', 'VISTA PREVIA: NO SE CAMBIO NADA' ) AS resultado,
       @lote AS lote,
       COALESCE( SUM( x.accion = 'CORREGIR' ), 0 ) AS a_corregir,
       COALESCE( SUM( x.accion = 'CORREGIR' AND m.importe_cargo = x.n_total AND m.saldo_documento = x.n_saldo ), 0 ) AS ya_iguales,
       ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
         WHERE CONVERT( lote USING utf8mb4 ) = @lote AND origen = 'SCRIPT 34'
           AND accion = 'CARGO_AJUSTADO' ) AS en_bitacora
FROM tmp_r34 x
JOIN mov_clientes_detalle m ON m.id_fila = x.id_cargo;

-- SIEMPRE terminar con uno de los dos, para no dejar bloqueos a los usuarios:
--   vista previa: ROLLBACK;     aplicado: revisar y COMMIT; (o ROLLBACK;)
