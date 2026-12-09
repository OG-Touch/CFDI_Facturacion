-- =============================================================================
-- AUDITORIA CxC - 26 DIAGNOSTICO REMISION + FACTURA DEL MISMO TICKET (SOLO LECTURA)
--
-- Riesgo: una remision con cargo en CxC (origen REMISION) cuyo ticket de SIA
-- tambien se facturo en Facturas SIA (la factura PPD crea su propio cargo):
-- el cliente debe dos veces lo mismo.
--
-- LIGA: el ticket de SIA (NFOLIO) que cada partida guarda en matricula_alumno,
-- en remisiones_detalle y en facturas_detalle (importar ticket). No se usa
-- facturas_historico.folio_venta: segun la version de SIA guarda el campo
-- REMISION en lugar del ticket. El encabezado solo guarda la caja del primer
-- ticket (clave_caja): si las cajas no coinciden sale "CAJA DISTINTA".
--
-- QUE ENTRA:
--   Remisiones (no NC, no canceladas) con cargo activo origen REMISION.
--   Facturas de ingreso (tipo I) no canceladas: timbradas (T) o por timbrar (P),
--   con fecha desde 7 dias antes de la remision mas antigua.
--
-- RESULTADOS:
--   1. Parametros y cobertura (remisiones con cargo sin ticket en sus partidas).
--   2. Resumen por accion sugerida.
--   3. Detalle remision - factura: importes, abonos y saldo de cada una.
--   4. Remisiones SIN cargo cuyo ticket ya esta facturado (para el estado
--      FACTURADA; no son doble cargo).
--
-- No cambia nada: no hay INSERT/UPDATE sobre tablas del sistema, solo tablas
-- TEMPORARY de la sesion. MariaDB 5.5 y 10.x: sin CTE ni funciones de ventana;
-- las llaves se crean con CAST( ... AS CHAR(n) ) para indexarlas sin prefijo;
-- una tabla TEMPORARY se usa una sola vez por consulta. Sin acentos.
-- Ejecutar TODO el script de una vez.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc := 'MOEL950228RS9';

SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );


-- -----------------------------------------------------------------------------
-- 1. Remisiones con cargo activo origen REMISION (uno o mas cargos).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r26_car;
CREATE TEMPORARY TABLE tmp_r26_car AS
SELECT CONVERT( CAST( TRIM( c.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       COUNT(*)                AS cargos_rem,
       MIN( c.id_fila )        AS id_cargo_rem,
       SUM( c.importe_cargo )  AS importe_cargo_rem,
       SUM( c.saldo_documento ) AS saldo_rem
FROM mov_clientes_detalle c
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND c.origen = 'REMISION'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO'
GROUP BY folio_key;
ALTER TABLE tmp_r26_car ADD INDEX ( folio_key ), ADD INDEX ( id_cargo_rem );

-- Abonos activos de esos cargos.
DROP TEMPORARY TABLE IF EXISTS tmp_r26_abr;
CREATE TEMPORARY TABLE tmp_r26_abr AS
SELECT a.id_fila_relacionada AS id_cargo, SUM( a.importe_abono ) AS abonos, COUNT(*) AS num_abonos
FROM mov_clientes_detalle a
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO'
  AND COALESCE( a.id_fila_relacionada, 0 ) > 0
GROUP BY a.id_fila_relacionada;
ALTER TABLE tmp_r26_abr ADD INDEX ( id_cargo );

DROP TEMPORARY TABLE IF EXISTS tmp_r26_rem;
CREATE TEMPORARY TABLE tmp_r26_rem AS
SELECT CONVERT( CAST( TRIM( r.folio_remision ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       TRIM( r.folio_remision ) AS remision, r.fecha_remision,
       CONVERT( TRIM( COALESCE( r.id_cliente, '' ) ) USING utf8mb4 ) AS id_cliente_rem,
       r.nom_cliente AS cliente_rem, r.total AS total_rem,
       TRIM( COALESCE( r.clave_caja, '' ) ) AS caja_rem,
       COALESCE( r.estatus_cxc, '' ) AS estatus_cxc,
       COALESCE( r.folio_factura_rel, '' ) AS factura_rel,
       k.cargos_rem, k.id_cargo_rem, k.importe_cargo_rem, k.saldo_rem,
       COALESCE( b.abonos, 0 ) AS abonos_rem, COALESCE( b.num_abonos, 0 ) AS num_abonos_rem
FROM remisiones_historico r
STRAIGHT_JOIN tmp_r26_car k ON k.folio_key = CONVERT( TRIM( r.folio_remision ) USING utf8mb4 )
LEFT JOIN tmp_r26_abr b ON b.id_cargo = k.id_cargo_rem
WHERE CONVERT( r.id_empresa USING utf8mb4 ) = @emp
  AND COALESCE( r.tipo_comprobante, '' ) <> 'NC'
  AND COALESCE( r.estatus, '' ) NOT IN ( 'X', 'C' )
  AND COALESCE( r.vigente, '' ) <> 'X'
  AND COALESCE( r.estatus_cxc, '' ) <> 'CANCELADA';
ALTER TABLE tmp_r26_rem ADD INDEX ( folio_key );

SET @desde := ( SELECT DATE_SUB( MIN( fecha_remision ), INTERVAL 7 DAY ) FROM tmp_r26_rem );


-- -----------------------------------------------------------------------------
-- 2. Tickets de cada remision con cargo (partidas).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r26_tr;
CREATE TEMPORARY TABLE tmp_r26_tr AS
SELECT DISTINCT x.folio_key, CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) AS ticket
FROM remisiones_detalle d
STRAIGHT_JOIN tmp_r26_rem x ON x.folio_key = CONVERT( TRIM( d.folio_remision ) USING utf8mb4 )
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[0-9]+$'
  AND CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) > 0;
ALTER TABLE tmp_r26_tr ADD INDEX ( ticket ), ADD INDEX ( folio_key );


-- -----------------------------------------------------------------------------
-- 3. Tickets de las facturas de ingreso no canceladas desde @desde.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r26_fac;
CREATE TEMPORARY TABLE tmp_r26_fac AS
SELECT CONVERT( CAST( TRIM( f.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS factura_key,
       TRIM( f.folio_factura ) AS factura, f.fecha_factura, f.estatus AS estatus_fac,
       COALESCE( f.por_cancelar, 'N' ) AS por_cancelar_fac,
       TRIM( COALESCE( f.metodo_pago, '' ) ) AS metodo_pago_fac,
       CONVERT( TRIM( COALESCE( f.id_cliente, '' ) ) USING utf8mb4 ) AS id_cliente_fac,
       f.nom_cliente AS cliente_fac, f.total AS total_fac,
       TRIM( COALESCE( f.clave_caja, '' ) ) AS caja_fac, TRIM( COALESCE( f.folio_venta, '' ) ) AS folio_venta_fac,
       CONVERT( CAST( UPPER( TRIM( COALESCE( f.uuid, '' ) ) ) AS CHAR(40) ) USING utf8mb4 ) AS uuid_key
FROM facturas_historico f
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.tipo_comprobante = 'I'
  AND COALESCE( f.estatus, '' ) IN ( 'T', 'P' )
  AND f.fecha_factura >= @desde;
ALTER TABLE tmp_r26_fac ADD INDEX ( factura_key );

DROP TEMPORARY TABLE IF EXISTS tmp_r26_tf;
CREATE TEMPORARY TABLE tmp_r26_tf AS
SELECT DISTINCT x.factura_key, CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) AS ticket
FROM facturas_detalle d
STRAIGHT_JOIN tmp_r26_fac x ON x.factura_key = CONVERT( TRIM( d.folio_factura ) USING utf8mb4 )
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[0-9]+$'
  AND CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) > 0;
ALTER TABLE tmp_r26_tf ADD INDEX ( ticket ), ADD INDEX ( factura_key );


-- -----------------------------------------------------------------------------
-- 4. Parejas remision - factura por ticket comun.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r26_par;
CREATE TEMPORARY TABLE tmp_r26_par AS
SELECT r.folio_key, f.factura_key,
       GROUP_CONCAT( DISTINCT r.ticket ORDER BY r.ticket SEPARATOR '-' ) AS tickets_comunes
FROM tmp_r26_tr r
JOIN tmp_r26_tf f ON f.ticket = r.ticket
GROUP BY r.folio_key, f.factura_key;
ALTER TABLE tmp_r26_par ADD INDEX ( folio_key ), ADD INDEX ( factura_key );

-- Cuantas facturas por remision y remisiones por factura (copias para no
-- reabrir tmp_r26_par en la misma consulta).
DROP TEMPORARY TABLE IF EXISTS tmp_r26_nf;
CREATE TEMPORARY TABLE tmp_r26_nf AS
SELECT folio_key, COUNT(*) AS facturas_de_la_rem FROM tmp_r26_par GROUP BY folio_key;
ALTER TABLE tmp_r26_nf ADD INDEX ( folio_key );

DROP TEMPORARY TABLE IF EXISTS tmp_r26_nr;
CREATE TEMPORARY TABLE tmp_r26_nr AS
SELECT factura_key, COUNT(*) AS remisiones_de_la_fac FROM tmp_r26_par GROUP BY factura_key;
ALTER TABLE tmp_r26_nr ADD INDEX ( factura_key );


-- -----------------------------------------------------------------------------
-- 5. Cargo de cada factura (por UUID) y sus abonos.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r26_cf;
CREATE TEMPORARY TABLE tmp_r26_cf AS
SELECT CONVERT( CAST( UPPER( TRIM( c.uuid ) ) AS CHAR(40) ) USING utf8mb4 ) AS uuid_key,
       COUNT(*) AS cargos_fac, MIN( c.id_fila ) AS id_cargo_fac,
       SUM( c.importe_cargo ) AS importe_cargo_fac, SUM( c.saldo_documento ) AS saldo_fac
FROM mov_clientes_detalle c
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND COALESCE( c.origen, '' ) <> 'REMISION'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO'
  AND COALESCE( c.uuid, '' ) <> ''
GROUP BY uuid_key;
ALTER TABLE tmp_r26_cf ADD INDEX ( uuid_key ), ADD INDEX ( id_cargo_fac );

DROP TEMPORARY TABLE IF EXISTS tmp_r26_abf;
CREATE TEMPORARY TABLE tmp_r26_abf AS
SELECT a.id_fila_relacionada AS id_cargo, SUM( a.importe_abono ) AS abonos, COUNT(*) AS num_abonos
FROM mov_clientes_detalle a
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.estatus, '' ) <> 'CANCELADO'
  AND COALESCE( a.id_fila_relacionada, 0 ) > 0
GROUP BY a.id_fila_relacionada;
ALTER TABLE tmp_r26_abf ADD INDEX ( id_cargo );


-- -----------------------------------------------------------------------------
-- 6. Detalle completo.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r26;
CREATE TEMPORARY TABLE tmp_r26 AS
SELECT r.remision, r.fecha_remision, r.id_cliente_rem, r.cliente_rem, r.total_rem,
       r.caja_rem, r.estatus_cxc, r.factura_rel,
       r.cargos_rem, r.id_cargo_rem, r.importe_cargo_rem, r.abonos_rem, r.num_abonos_rem, r.saldo_rem,
       p.tickets_comunes,
       f.factura, f.fecha_factura, f.estatus_fac, f.por_cancelar_fac, f.metodo_pago_fac,
       f.id_cliente_fac, f.cliente_fac, f.total_fac, f.caja_fac, f.folio_venta_fac,
       cf.cargos_fac, cf.id_cargo_fac, cf.importe_cargo_fac,
       COALESCE( bf.abonos, 0 ) AS abonos_fac, COALESCE( bf.num_abonos, 0 ) AS num_abonos_fac, cf.saldo_fac,
       nf.facturas_de_la_rem, nr.remisiones_de_la_fac
FROM tmp_r26_par p
JOIN tmp_r26_rem r ON r.folio_key = p.folio_key
JOIN tmp_r26_fac f ON f.factura_key = p.factura_key
LEFT JOIN tmp_r26_cf  cf ON cf.uuid_key = f.uuid_key AND f.uuid_key <> ''
LEFT JOIN tmp_r26_abf bf ON bf.id_cargo = cf.id_cargo_fac
JOIN tmp_r26_nf nf ON nf.folio_key = p.folio_key
JOIN tmp_r26_nr nr ON nr.factura_key = p.factura_key;


-- =============================================================================
-- RESULTADO 1: parametros y cobertura.
-- =============================================================================
SELECT @emp AS empresa, @desde AS facturas_desde,
       ( SELECT COUNT(*) FROM tmp_r26_rem ) AS remisiones_con_cargo,
       ( SELECT COUNT( DISTINCT folio_key ) FROM tmp_r26_tr ) AS remisiones_con_ticket,
       ( SELECT COUNT( DISTINCT folio_key ) FROM tmp_r26_par ) AS remisiones_con_ticket_facturado,
       ( SELECT COUNT( DISTINCT factura_key ) FROM tmp_r26_tf ) AS facturas_revisadas;

-- Remisiones con cargo SIN ticket en sus partidas (no se pueden ligar: revisar).
SELECT r.remision, r.fecha_remision, r.cliente_rem, r.total_rem, r.saldo_rem
FROM tmp_r26_rem r
WHERE NOT EXISTS ( SELECT 1 FROM tmp_r26_tr t WHERE t.folio_key = r.folio_key )
ORDER BY r.fecha_remision, r.remision;


-- =============================================================================
-- RESULTADO 2: resumen por accion sugerida.
--   CERRAR CARGO REMISION : remision sin abonos y factura timbrada con cargo
--                           -> el script de correccion cerraria el cargo de
--                           la remision (la deuda queda en la factura).
--   DECIDE CONTADORA      : la remision tiene abonos.
--   REVISAR               : factura sin timbrar (P), sin cargo (PUE o sin
--                           CxC), por cancelar, cliente o caja distintos, o
--                           una remision en varias facturas.
-- =============================================================================
DROP TEMPORARY TABLE IF EXISTS tmp_r26_acc;
CREATE TEMPORARY TABLE tmp_r26_acc AS
SELECT t.*,
       TRIM( LEADING '; ' FROM CONCAT(
         IF( t.estatus_fac = 'P', '; FACTURA SIN TIMBRAR', '' ),
         IF( t.por_cancelar_fac = 'S', '; FACTURA POR CANCELAR', '' ),
         IF( t.estatus_fac = 'T' AND t.cargos_fac IS NULL, '; FACTURA SIN CARGO EN CXC (PUE O SIN CXC)', '' ),
         IF( t.id_cliente_rem <> t.id_cliente_fac, '; CLIENTE DISTINTO', '' ),
         IF( t.caja_rem <> '' AND t.caja_fac <> '' AND t.caja_rem <> t.caja_fac, '; CAJA DISTINTA', '' ),
         IF( t.facturas_de_la_rem > 1, CONCAT( '; REMISION EN ', t.facturas_de_la_rem, ' FACTURAS' ), '' ),
         IF( t.cargos_rem > 1, CONCAT( '; ', t.cargos_rem, ' CARGOS DE LA REMISION' ), '' ),
         IF( t.factura_rel <> '', CONCAT( '; YA MARCADA FACTURADA (', t.factura_rel, ')' ), '' )
       ) ) AS revisar,
       CASE
         WHEN t.abonos_rem > 0.005 THEN 'DECIDE CONTADORA'
         WHEN t.estatus_fac = 'T' AND COALESCE( t.por_cancelar_fac, 'N' ) <> 'S' AND t.cargos_fac IS NOT NULL
              AND t.id_cliente_rem = t.id_cliente_fac AND t.facturas_de_la_rem = 1 AND t.cargos_rem = 1
              AND NOT ( t.caja_rem <> '' AND t.caja_fac <> '' AND t.caja_rem <> t.caja_fac )
              THEN 'CERRAR CARGO REMISION'
         ELSE 'REVISAR'
       END AS accion
FROM tmp_r26 t;

SELECT accion, COUNT(*) AS parejas, COUNT( DISTINCT remision ) AS remisiones, COUNT( DISTINCT factura ) AS facturas,
       SUM( saldo_rem ) AS saldo_remisiones, SUM( abonos_rem ) AS abonos_remisiones,
       SUM( saldo_fac ) AS saldo_facturas
FROM tmp_r26_acc
GROUP BY accion
ORDER BY FIELD( accion, 'CERRAR CARGO REMISION', 'DECIDE CONTADORA', 'REVISAR' );


-- =============================================================================
-- RESULTADO 3: detalle (una fila por remision y factura).
-- =============================================================================
SELECT accion, remision, fecha_remision, cliente_rem, total_rem,
       importe_cargo_rem, abonos_rem, saldo_rem,
       tickets_comunes,
       factura, fecha_factura, estatus_fac, metodo_pago_fac, cliente_fac, total_fac,
       importe_cargo_fac, abonos_fac, saldo_fac,
       caja_rem, caja_fac, folio_venta_fac, id_cargo_rem, id_cargo_fac, revisar
FROM tmp_r26_acc
ORDER BY FIELD( accion, 'CERRAR CARGO REMISION', 'DECIDE CONTADORA', 'REVISAR' ), cliente_rem, fecha_remision, remision;


-- =============================================================================
-- RESULTADO 4: remisiones SIN cargo activo cuyo ticket ya esta en una factura
-- (no hay doble cargo; sirven para el estado FACTURADA). Solo el resumen.
-- =============================================================================
-- Remisiones vigentes del periodo sin cargo activo REMISION.
DROP TEMPORARY TABLE IF EXISTS tmp_r26_rsc;
CREATE TEMPORARY TABLE tmp_r26_rsc AS
SELECT CONVERT( CAST( TRIM( r.folio_remision ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key, r.fecha_remision
FROM remisiones_historico r
LEFT JOIN tmp_r26_car k ON k.folio_key = CONVERT( TRIM( r.folio_remision ) USING utf8mb4 )
WHERE CONVERT( r.id_empresa USING utf8mb4 ) = @emp
  AND r.fecha_remision >= DATE_ADD( @desde, INTERVAL 7 DAY )
  AND COALESCE( r.tipo_comprobante, '' ) <> 'NC'
  AND COALESCE( r.estatus, '' ) NOT IN ( 'X', 'C' )
  AND COALESCE( r.vigente, '' ) <> 'X'
  AND COALESCE( r.estatus_cxc, '' ) <> 'CANCELADA'
  AND k.folio_key IS NULL;
ALTER TABLE tmp_r26_rsc ADD INDEX ( folio_key );

DROP TEMPORARY TABLE IF EXISTS tmp_r26_sc;
CREATE TEMPORARY TABLE tmp_r26_sc AS
SELECT DISTINCT x.folio_key, x.fecha_remision, CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) AS ticket
FROM remisiones_detalle d
STRAIGHT_JOIN tmp_r26_rsc x ON x.folio_key = CONVERT( TRIM( d.folio_remision ) USING utf8mb4 )
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[0-9]+$'
  AND CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) > 0;
ALTER TABLE tmp_r26_sc ADD INDEX ( ticket );

SELECT DATE_FORMAT( s.fecha_remision, '%Y-%m' ) AS mes,
       COUNT( DISTINCT s.folio_key ) AS remisiones_sin_cargo_con_ticket_facturado
FROM tmp_r26_sc s
JOIN tmp_r26_tf f ON f.ticket = s.ticket
GROUP BY DATE_FORMAT( s.fecha_remision, '%Y-%m' )
ORDER BY 1;
