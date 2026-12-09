-- =============================================================================
-- AUDITORIA CxC - 27 CARGA INICIAL: REMISIONES FACTURADAS (LIGA POR TICKET)
--
-- Desde 018f86f el sistema liga la remision a la factura al timbrar una
-- factura de ingreso con el mismo ticket de SIA (LigarRemisionesFactura).
-- Este script hace esa liga para las facturas timbradas ANTES, solo en
-- remisiones SIN cargo activo en CxC: llena folio_factura_rel y
-- uuid_factura_rel (estado FACTURADA). No toca CxC, facturas ni SIA.
--
-- Las remisiones CON cargo REMISION no entran aqui (cerrar su cargo es otra
-- decision): las revisa el script 26.
--
-- LIGA: el ticket de SIA (NFOLIO) en matricula_alumno de las partidas
-- (remisiones_detalle y facturas_detalle), con las mismas reglas del sistema:
--
-- QUE REMISIONES ENTRAN (accion LIGAR):
--   no NC, no canceladas, vigentes, sin factura relacionada, sin cargo activo
--   origen REMISION, fecha desde @desde, y con UNA sola factura de ingreso
--   timbrada (T), no por cancelar, con UUID, que:
--     - trae TODOS los tickets de la remision;
--     - es del mismo cliente y de la misma caja (si ambos la tienen);
--     - es de 31 dias antes a 365 dias despues de la remision.
--
-- NO SE LIGA (se lista con el motivo): factura sin timbrar (P) o por
--   cancelar, factura sin UUID, cliente o caja distintos, tickets que faltan
--   en la factura, la remision en varias facturas timbradas, un ticket que
--   tambien esta en otra remision, remisiones que suman mas que la factura,
--   fechas fuera de rango.
-- IGNORAR SIN TIMBRAR: factura sin timbrar (o por cancelar) con el ticket de
--   una remision que tambien esta en una factura timbrada: no cuenta.
--
-- RESPALDO Y REVERSA: cada remision ligada queda en cxc_bitacora_ajustes
--   (origen SCRIPT 27, accion REMISION_LIGADA, id_fila 0, folio_factura = la
--   remision, uuid = el de la factura, la fecha de la remision en la
--   observacion) con el lote de esta corrida (primer resultado: anotarlo).
--   27_REVERSA_REMISIONES.sql deshace un lote. Si despues se cancela la
--   factura, el sistema quita la liga igual que las ligas que hace el.
--
-- @aplicar = 0: vista previa, no cambia nada.
-- @aplicar = 1: aplica dentro de una transaccion que queda ABIERTA: revisar el
--   resultado y ejecutar a mano COMMIT o ROLLBACK. Repetible (lo ya ligado no
--   vuelve a entrar).
-- Ejecutar TODO el script de una vez (tablas TEMPORARY de la sesion).
-- MariaDB 5.5 y 10.x: sin CTE ni funciones de ventana; una tabla TEMPORARY se
-- usa una sola vez por consulta; llaves con CAST( ... AS CHAR(n) ) para
-- indexarlas sin prefijo; nada de DDL dentro de la transaccion. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc     := 'MOEL950228RS9';
SET @desde   := '2026-01-01';   -- remisiones desde esta fecha (AAAA-MM-DD)
SET @aplicar := 0;

SET @desde_d := STR_TO_DATE( @desde, '%Y-%m-%d' );
SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @lote    := CONVERT( CONCAT( 'REM27-', DATE_FORMAT( NOW(), '%Y%m%d-%H%i%s' ) ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT27 ', CURRENT_USER() ), 30 );

SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @tablas   := ( SELECT COUNT(*) FROM information_schema.TABLES
                   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cxc_bitacora_ajustes' );
SET @columnas := ( SELECT COUNT(*) FROM information_schema.COLUMNS
                   WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'remisiones_historico'
                     AND COLUMN_NAME IN ( 'folio_factura_rel', 'uuid_factura_rel' ) );
SET @aplicar  := IF( @aplicar = 1 AND @empresas = 1 AND @tablas = 1 AND @columnas = 2
                     AND @desde_d IS NOT NULL, 1, 0 );

SELECT @lote AS lote, @emp AS empresa, @desde_d AS remisiones_desde,
       IF( @empresas = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc ***' ) AS revision_empresa,
       IF( @tablas = 1, 'OK', '*** FALTA cxc_bitacora_ajustes (PASO 19 DE ModEstructuraBD) ***' ) AS revision_bitacora,
       IF( @columnas = 2, 'OK', '*** FALTAN folio_factura_rel / uuid_factura_rel (PASO 21) ***' ) AS revision_columnas,
       IF( @desde_d IS NULL, '*** @desde INVALIDA (AAAA-MM-DD) ***', 'OK' ) AS revision_fecha,
       IF( @aplicar = 1, 'SE APLICARA', 'SOLO VISTA PREVIA' ) AS modo;


-- -----------------------------------------------------------------------------
-- 1. Remisiones con cargo activo REMISION (quedan fuera).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r27_car;
CREATE TEMPORARY TABLE tmp_r27_car AS
SELECT DISTINCT CONVERT( CAST( TRIM( c.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key
FROM mov_clientes_detalle c
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND c.origen = 'REMISION'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO';
ALTER TABLE tmp_r27_car ADD INDEX ( folio_key );


-- -----------------------------------------------------------------------------
-- 2. Remisiones candidatas: vigentes, sin factura relacionada y sin cargo.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r27_rem;
CREATE TEMPORARY TABLE tmp_r27_rem AS
SELECT CONVERT( CAST( TRIM( r.folio_remision ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       r.fecha_remision,
       TRIM( r.folio_remision ) AS remision,
       CONVERT( TRIM( COALESCE( r.id_cliente, '' ) ) USING utf8mb4 ) AS id_cliente_rem,
       r.nom_cliente AS cliente_rem, r.total AS total_rem,
       CONVERT( TRIM( COALESCE( r.clave_caja, '' ) ) USING utf8mb4 ) AS caja_rem,
       COALESCE( r.estatus_cxc, '' ) AS estatus_cxc
FROM remisiones_historico r
LEFT JOIN tmp_r27_car k ON k.folio_key = CONVERT( TRIM( r.folio_remision ) USING utf8mb4 )
WHERE CONVERT( r.id_empresa USING utf8mb4 ) = @emp
  AND r.fecha_remision >= @desde_d
  AND COALESCE( r.tipo_comprobante, '' ) <> 'NC'
  AND COALESCE( r.estatus, '' ) NOT IN ( 'X', 'C' )
  AND COALESCE( r.vigente, '' ) <> 'X'
  AND COALESCE( r.estatus_cxc, '' ) <> 'CANCELADA'
  AND TRIM( COALESCE( r.folio_factura_rel, '' ) ) = ''
  AND k.folio_key IS NULL;
ALTER TABLE tmp_r27_rem ADD INDEX ( folio_key, fecha_remision );

-- Tickets de cada remision candidata.
DROP TEMPORARY TABLE IF EXISTS tmp_r27_tr;
CREATE TEMPORARY TABLE tmp_r27_tr AS
SELECT DISTINCT x.folio_key, x.fecha_remision, CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) AS ticket
FROM remisiones_detalle d
STRAIGHT_JOIN tmp_r27_rem x ON x.folio_key = CONVERT( TRIM( d.folio_remision ) USING utf8mb4 )
                           AND x.fecha_remision = d.fecha_remision
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[0-9]+$'
  AND CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) > 0;
ALTER TABLE tmp_r27_tr ADD INDEX ( ticket ), ADD INDEX ( folio_key, fecha_remision );

-- Cuantos tickets tiene cada remision.
DROP TEMPORARY TABLE IF EXISTS tmp_r27_nt;
CREATE TEMPORARY TABLE tmp_r27_nt AS
SELECT folio_key, fecha_remision, COUNT(*) AS tickets_rem,
       GROUP_CONCAT( ticket ORDER BY ticket SEPARATOR '-' ) AS lista_tickets
FROM tmp_r27_tr GROUP BY folio_key, fecha_remision;
ALTER TABLE tmp_r27_nt ADD INDEX ( folio_key, fecha_remision );


-- -----------------------------------------------------------------------------
-- 3. Facturas de ingreso no canceladas desde 31 dias antes de @desde.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r27_fac;
CREATE TEMPORARY TABLE tmp_r27_fac AS
SELECT CONVERT( CAST( TRIM( f.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS factura_key,
       TRIM( f.folio_factura ) AS factura, f.fecha_factura, f.estatus AS estatus_fac,
       COALESCE( f.por_cancelar, 'N' ) AS por_cancelar_fac,
       CONVERT( TRIM( COALESCE( f.id_cliente, '' ) ) USING utf8mb4 ) AS id_cliente_fac,
       f.nom_cliente AS cliente_fac, f.total AS total_fac,
       CONVERT( TRIM( COALESCE( f.clave_caja, '' ) ) USING utf8mb4 ) AS caja_fac,
       UPPER( TRIM( COALESCE( f.uuid, '' ) ) ) AS uuid_fac
FROM facturas_historico f
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp
  AND f.tipo_comprobante = 'I'
  AND COALESCE( f.estatus, '' ) IN ( 'T', 'P' )
  AND f.fecha_factura >= DATE_SUB( @desde_d, INTERVAL 31 DAY );
ALTER TABLE tmp_r27_fac ADD INDEX ( factura_key );

DROP TEMPORARY TABLE IF EXISTS tmp_r27_tf;
CREATE TEMPORARY TABLE tmp_r27_tf AS
SELECT DISTINCT x.factura_key, CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) AS ticket
FROM facturas_detalle d
STRAIGHT_JOIN tmp_r27_fac x ON x.factura_key = CONVERT( TRIM( d.folio_factura ) USING utf8mb4 )
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND TRIM( COALESCE( d.matricula_alumno, '' ) ) REGEXP '^[0-9]+$'
  AND CAST( TRIM( d.matricula_alumno ) AS UNSIGNED ) > 0;
ALTER TABLE tmp_r27_tf ADD INDEX ( ticket ), ADD INDEX ( factura_key );


-- -----------------------------------------------------------------------------
-- 4. Parejas remision - factura por ticket comun.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r27_par;
CREATE TEMPORARY TABLE tmp_r27_par AS
SELECT r.folio_key, r.fecha_remision, f.factura_key, COUNT( DISTINCT r.ticket ) AS tickets_comunes
FROM tmp_r27_tr r
JOIN tmp_r27_tf f ON f.ticket = r.ticket
GROUP BY r.folio_key, r.fecha_remision, f.factura_key;
ALTER TABLE tmp_r27_par ADD INDEX ( folio_key, fecha_remision ), ADD INDEX ( factura_key );

-- Cuantas facturas por remision: todas y solo las timbradas validas (T, no
-- por cancelar, con UUID). Una factura sin timbrar no cuenta: el sistema
-- liga al timbrar; si se timbra despues avisara que ya esta ligada.
DROP TEMPORARY TABLE IF EXISTS tmp_r27_nf;
CREATE TEMPORARY TABLE tmp_r27_nf AS
SELECT p.folio_key, p.fecha_remision, COUNT(*) AS facturas_de_la_rem,
       SUM( IF( f.estatus_fac = 'T' AND f.por_cancelar_fac <> 'S' AND f.uuid_fac <> '', 1, 0 ) ) AS facturas_timbradas
FROM tmp_r27_par p
JOIN tmp_r27_fac f ON f.factura_key = p.factura_key
GROUP BY p.folio_key, p.fecha_remision;
ALTER TABLE tmp_r27_nf ADD INDEX ( folio_key, fecha_remision );

-- Remisiones con un ticket que tambien esta en otra remision candidata
-- (remision capturada dos veces o ticket repartido): no se ligan.
DROP TEMPORARY TABLE IF EXISTS tmp_r27_dup;
CREATE TEMPORARY TABLE tmp_r27_dup AS
SELECT ticket FROM tmp_r27_tr GROUP BY ticket HAVING COUNT(*) > 1;
ALTER TABLE tmp_r27_dup ADD INDEX ( ticket );

DROP TEMPORARY TABLE IF EXISTS tmp_r27_rdup;
CREATE TEMPORARY TABLE tmp_r27_rdup AS
SELECT DISTINCT t.folio_key, t.fecha_remision
FROM tmp_r27_tr t
JOIN tmp_r27_dup d ON d.ticket = t.ticket;
ALTER TABLE tmp_r27_rdup ADD INDEX ( folio_key, fecha_remision );


-- -----------------------------------------------------------------------------
-- 5. Detalle con la accion de cada pareja.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r27_acc;
CREATE TEMPORARY TABLE tmp_r27_acc AS
SELECT t.*,
       CASE
         WHEN t.motivo = '' THEN 'LIGAR'
         WHEN ( t.estatus_fac <> 'T' OR t.por_cancelar_fac = 'S' ) AND t.facturas_timbradas >= 1
              THEN 'IGNORAR SIN TIMBRAR'
         ELSE 'NO LIGAR'
       END AS accion
FROM (
   SELECT p.factura_key, r.folio_key, r.fecha_remision, r.remision, r.id_cliente_rem, r.cliente_rem, r.total_rem,
          r.caja_rem, r.estatus_cxc, nt.lista_tickets, nt.tickets_rem, p.tickets_comunes,
          f.factura, f.fecha_factura, f.estatus_fac, f.por_cancelar_fac, f.id_cliente_fac,
          f.cliente_fac, f.total_fac, f.caja_fac, f.uuid_fac, nf.facturas_de_la_rem, nf.facturas_timbradas,
          TRIM( LEADING '; ' FROM CONCAT(
            IF( f.estatus_fac <> 'T', '; FACTURA SIN TIMBRAR', '' ),
            IF( f.por_cancelar_fac = 'S', '; FACTURA POR CANCELAR', '' ),
            IF( f.estatus_fac = 'T' AND f.uuid_fac = '', '; FACTURA SIN UUID', '' ),
            IF( r.id_cliente_rem <> '' AND f.id_cliente_fac <> '' AND r.id_cliente_rem <> f.id_cliente_fac,
                '; CLIENTE DISTINTO', '' ),
            IF( r.caja_rem <> '' AND f.caja_fac <> '' AND r.caja_rem <> f.caja_fac, '; CAJA DISTINTA', '' ),
            IF( p.tickets_comunes < nt.tickets_rem,
                CONCAT( '; LA FACTURA TRAE ', p.tickets_comunes, ' DE ', nt.tickets_rem, ' TICKETS' ), '' ),
            IF( nf.facturas_timbradas > 1, CONCAT( '; REMISION EN ', nf.facturas_timbradas, ' FACTURAS TIMBRADAS' ), '' ),
            IF( rd.folio_key IS NOT NULL, '; TICKET EN OTRA REMISION', '' ),
            IF( r.fecha_remision < DATE_SUB( f.fecha_factura, INTERVAL 365 DAY )
                OR r.fecha_remision > DATE_ADD( f.fecha_factura, INTERVAL 31 DAY ), '; FECHAS FUERA DE RANGO', '' )
          ) ) AS motivo
   FROM tmp_r27_par p
   JOIN tmp_r27_rem r  ON r.folio_key = p.folio_key AND r.fecha_remision = p.fecha_remision
   JOIN tmp_r27_nt  nt ON nt.folio_key = p.folio_key AND nt.fecha_remision = p.fecha_remision
   JOIN tmp_r27_nf  nf ON nf.folio_key = p.folio_key AND nf.fecha_remision = p.fecha_remision
   JOIN tmp_r27_fac f  ON f.factura_key = p.factura_key
   LEFT JOIN tmp_r27_rdup rd ON rd.folio_key = p.folio_key AND rd.fecha_remision = p.fecha_remision
) t;
ALTER TABLE tmp_r27_acc ADD INDEX ( folio_key, fecha_remision ), ADD INDEX ( factura_key );

-- Facturas cuyas remisiones a ligar suman mas que la factura (tolerancia
-- 0.10): no se liga ninguna de ellas.
DROP TEMPORARY TABLE IF EXISTS tmp_r27_sum;
CREATE TEMPORARY TABLE tmp_r27_sum AS
SELECT factura_key, SUM( total_rem ) AS suma_rem, MAX( total_fac ) AS total_fac
FROM tmp_r27_acc
WHERE accion = 'LIGAR'
GROUP BY factura_key
HAVING SUM( total_rem ) > MAX( total_fac ) + 0.10;
ALTER TABLE tmp_r27_sum ADD INDEX ( factura_key );

UPDATE tmp_r27_acc a
JOIN tmp_r27_sum s ON s.factura_key = a.factura_key
SET a.accion = 'NO LIGAR',
    a.motivo = CONCAT( 'REMISIONES SUMAN ', s.suma_rem, ' Y LA FACTURA ', s.total_fac )
WHERE a.accion = 'LIGAR';

-- Las que se ligan (copia: una tabla TEMPORARY por consulta).
DROP TEMPORARY TABLE IF EXISTS tmp_r27_lig;
CREATE TEMPORARY TABLE tmp_r27_lig AS
SELECT folio_key, fecha_remision, remision, total_rem, estatus_cxc,
       CONVERT( CAST( factura AS CHAR(20) ) USING utf8mb4 ) AS factura,
       CONVERT( CAST( uuid_fac AS CHAR(40) ) USING utf8mb4 ) AS uuid_fac
FROM tmp_r27_acc WHERE accion = 'LIGAR';
ALTER TABLE tmp_r27_lig ADD INDEX ( folio_key, fecha_remision );


-- =============================================================================
-- RESULTADO 2: resumen.
-- =============================================================================
SELECT accion, COUNT(*) AS parejas, COUNT( DISTINCT remision, fecha_remision ) AS remisiones,
       SUM( total_rem ) AS total_remisiones
FROM tmp_r27_acc
GROUP BY accion
ORDER BY FIELD( accion, 'LIGAR', 'NO LIGAR', 'IGNORAR SIN TIMBRAR' );


-- =============================================================================
-- RESULTADO 3: detalle (una fila por remision y factura).
-- =============================================================================
SELECT accion, remision, fecha_remision, cliente_rem, total_rem, estatus_cxc, caja_rem,
       lista_tickets, tickets_comunes,
       factura, fecha_factura, estatus_fac, cliente_fac, total_fac, caja_fac, uuid_fac, motivo
FROM tmp_r27_acc
ORDER BY FIELD( accion, 'LIGAR', 'NO LIGAR', 'IGNORAR SIN TIMBRAR' ), fecha_remision, remision, factura;


-- =============================================================================
-- APLICAR (solo con @aplicar = 1). Transaccion ABIERTA al terminar.
-- =============================================================================
START TRANSACTION;

INSERT INTO cxc_bitacora_ajustes ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo,
       folio_factura, uuid, categoria, importe, saldo_anterior, estatus_anterior, saldo_nuevo,
       estatus_nuevo, usuario, observacion )
SELECT @emp, @lote, NOW(), 'SCRIPT 27', 'REMISION_LIGADA', 0, NULL,
       x.remision, x.uuid_fac, 'REMISION_FACTURADA', x.total_rem, NULL, x.estatus_cxc, NULL,
       'FACTURADA', @usuario,
       LEFT( CONCAT( 'FECHA_REMISION ', DATE_FORMAT( x.fecha_remision, '%Y-%m-%d' ),
                     ' FACTURA ', x.factura, ' (script 27)' ), 250 )
FROM tmp_r27_lig x
WHERE @aplicar = 1;

UPDATE tmp_r27_lig x
STRAIGHT_JOIN remisiones_historico r
   ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
  AND r.fecha_remision = x.fecha_remision
SET r.folio_factura_rel = x.factura,
    r.uuid_factura_rel  = x.uuid_fac
WHERE @aplicar = 1
  AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp
  AND TRIM( COALESCE( r.folio_factura_rel, '' ) ) = '';

SELECT IF( @aplicar = 1, 'APLICADO: REVISAR Y EJECUTAR COMMIT O ROLLBACK', 'VISTA PREVIA: NO SE CAMBIO NADA (ROLLBACK)' ) AS resultado,
       ( SELECT COUNT(*) FROM tmp_r27_lig ) AS remisiones_a_ligar,
       ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
         WHERE CONVERT( lote USING utf8mb4 ) = @lote AND origen = 'SCRIPT 27' ) AS en_bitacora;

-- Como quedaron (con @aplicar = 1 deben traer la factura).
SELECT x.remision, x.fecha_remision, r.folio_factura_rel, r.uuid_factura_rel
FROM tmp_r27_lig x
STRAIGHT_JOIN remisiones_historico r
   ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
  AND r.fecha_remision = x.fecha_remision
WHERE CONVERT( r.id_empresa USING utf8mb4 ) = @emp
ORDER BY x.fecha_remision, x.remision;

-- Vista previa: termina con ROLLBACK (no hay nada que deshacer).
-- Con @aplicar = 1: revisar y ejecutar a mano COMMIT; o ROLLBACK;
