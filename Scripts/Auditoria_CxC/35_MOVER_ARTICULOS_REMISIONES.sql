-- =============================================================================
-- AUDITORIA CxC - 35 ARTICULOS QUE QUEDARON EN OTRA REMISION (12 PARES)
--
-- Al capturar en varias PCs a la vez, los articulos de un ticket de SIA se
-- grabaron en la remision de al lado (corregido en el programa en de2c3dc,
-- 2026-12-05). El ticket de cada articulo (matricula_alumno) dice de cual es.
-- Este script los regresa a su remision y pone en las dos el total de sus
-- articulos. Los pares, tickets, cantidades e importes son los leidos en el
-- servidor el 2026-12-20 (resultado 4 de 33_34_SOLO_LECTURA).
--
-- En el par 12 el ticket 29168 (61 articulos) esta repetido completo en las
-- dos remisiones: se borra de B00030431 y queda en B00030439.
--
-- ACCION CORREGIR (todas estas condiciones):
--   las dos remisiones existen, no son NC, no estan canceladas, aplicadas,
--   con cargo activo en CxC ni ligadas a una factura;
--   los articulos de cada ticket son los mismos que se leyeron (numero e
--   importe) y el destino no los tiene (o los tiene iguales, si se borran);
--   las dos remisiones quedan con el total esperado.
-- ACCION YA APLICADO: el par ya esta bien. REVISAR: no se toca.
--
-- Cambia folio_remision y fecha_remision de los articulos, y sumatoria,
-- descuentos, iva y total de los dos encabezados. No toca CxC, facturas ni SIA.
-- sumatoria = SUBTOTAL de SIA (igual que RemisionSubtotalLinea del programa).
--
-- RESPALDO Y REVERSA: cada articulo y encabezado queda en
--   cxc_bitacora_ajustes (origen SCRIPT 35) con el lote del primer resultado:
--   anotarlo. 35_REVERSA_ARTICULOS_REMISIONES.sql deshace un lote.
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
SET @lote    := CONVERT( CONCAT( 'REM35-', DATE_FORMAT( NOW(), '%Y%m%d-%H%i%s' ) ) USING utf8mb4 );
SET @usuario := LEFT( CONCAT( 'SCRIPT35 ', CURRENT_USER() ), 30 );

SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @tablas   := ( SELECT COUNT(*) FROM information_schema.TABLES
                   WHERE TABLE_SCHEMA = DATABASE() AND ENGINE = 'InnoDB'
                     AND TABLE_NAME IN ( 'cxc_bitacora_ajustes', 'remisiones_detalle', 'remisiones_historico' ) );
SET @aplicar  := IF( @aplicar = 1 AND @empresas = 1 AND @tablas = 3, 1, 0 );

-- RESULTADO 1: lote y revision.
SELECT @lote AS lote, @emp AS empresa,
       IF( @empresas = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc ***' ) AS revision_empresa,
       IF( @tablas = 3, 'OK', '*** FALTA UNA TABLA O NO ES InnoDB ***' ) AS revision_tablas,
       IF( @aplicar = 1, 'SE APLICARA', 'SOLO VISTA PREVIA' ) AS modo;


-- -----------------------------------------------------------------------------
-- 1. Los 12 pares: origen y destino con el total correcto de cada una.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r35_par;
CREATE TEMPORARY TABLE tmp_r35_par (
  par INT NOT NULL PRIMARY KEY,
  origen VARCHAR(30) NOT NULL,  f_ori DATE NOT NULL, t_ori DECIMAL(13,2) NOT NULL,
  destino VARCHAR(30) NOT NULL, f_des DATE NOT NULL, t_des DECIMAL(13,2) NOT NULL
) DEFAULT CHARSET = utf8mb4;
INSERT INTO tmp_r35_par VALUES
(  1, 'B00025785', '2026-01-02',  8443.04, 'B00026659', '2026-03-06', 21570.15 ),
(  2, 'B00026781', '2026-03-18',   973.92, 'B00026784', '2026-03-18', 20367.77 ),
(  3, 'B00027016', '2026-04-09', 33210.90, 'B00027017', '2026-04-09',  1347.79 ),
(  4, 'B00027389', '2026-05-05',  9223.24, 'B00027391', '2026-05-05',  5153.59 ),
(  5, 'B00028684', '2026-08-10',   706.44, 'B00028685', '2026-08-10',  5232.84 ),
(  6, 'B00028823', '2026-08-18',   583.20, 'B00028824', '2026-08-18',  3433.93 ),
(  7, 'B00028918', '2026-08-25',  5541.90, 'B00028919', '2026-08-25',  5049.64 ),
(  8, 'B00029122', '2026-09-07',  5018.31, 'B00029125', '2026-09-07',  2369.88 ),
(  9, 'B00029157', '2026-09-08',  2241.81, 'B00029160', '2026-09-08',  3198.70 ),
( 10, 'B00029418', '2026-09-24', 18360.73, 'B00029420', '2026-09-24',  3764.34 ),
( 11, 'B00029499', '2026-09-29',  1020.00, 'B00029501', '2026-09-29',  2667.51 ),
( 12, 'B00030431', '2026-11-21',   820.38, 'B00030439', '2026-11-21', 21523.21 );

-- Tickets que estan en el origen y son del destino.
DROP TEMPORARY TABLE IF EXISTS tmp_r35_tic;
CREATE TEMPORARY TABLE tmp_r35_tic (
  par INT NOT NULL, ticket VARCHAR(30) NOT NULL, tarea VARCHAR(10) NOT NULL,
  n INT NOT NULL, importe DECIMAL(13,2) NOT NULL,
  PRIMARY KEY ( par, ticket )
) DEFAULT CHARSET = utf8mb4;
INSERT INTO tmp_r35_tic VALUES
(  1, '22273', 'MOVER',   1,   266.02 ),
(  2, '22816', 'MOVER',  85, 15869.99 ),
(  3, '23814', 'MOVER',   5,  1072.56 ),
(  4, '25045', 'MOVER',   2,  4983.59 ),
(  5, '2182',  'MOVER',  21,  4664.47 ),
(  6, '2590',  'MOVER',   1,   170.00 ),
(  7, '3023',  'MOVER',   2,  3209.10 ),
(  8, '3846',  'MOVER',   1,   683.88 ),
(  9, '3931',  'MOVER',   1,   871.90 ),
( 10, '5023',  'MOVER',   3,  3594.34 ),
( 11, '5267',  'MOVER',   3,  2497.51 ),
( 12, '29168', 'BORRAR', 61, 14292.67 ),
( 12, '29169', 'MOVER',   8,  6048.26 ),
( 12, '29170', 'MOVER',   1,  1182.28 );

DROP TEMPORARY TABLE IF EXISTS tmp_r35_fol;
CREATE TEMPORARY TABLE tmp_r35_fol (
  folio_key VARCHAR(30) NOT NULL, fecha_remision DATE NOT NULL, par INT NOT NULL,
  lado VARCHAR(10) NOT NULL, esperado DECIMAL(13,2) NOT NULL,
  PRIMARY KEY ( folio_key, fecha_remision )
) DEFAULT CHARSET = utf8mb4;
INSERT INTO tmp_r35_fol SELECT origen, f_ori, par, 'ORIGEN', t_ori FROM tmp_r35_par;
INSERT INTO tmp_r35_fol SELECT destino, f_des, par, 'DESTINO', t_des FROM tmp_r35_par;


-- -----------------------------------------------------------------------------
-- 2. Articulos de esas 24 remisiones y la tarea de cada uno.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r35_det;
CREATE TEMPORARY TABLE tmp_r35_det AS
SELECT d.id_fila, f.par, f.lado, f.folio_key, f.fecha_remision,
       CONVERT( TRIM( COALESCE( d.matricula_alumno, '' ) ) USING utf8mb4 ) AS ticket,
       CONVERT( TRIM( d.id_item ) USING utf8mb4 ) AS id_item,
       COALESCE( d.cantidad, 0 ) AS cantidad, COALESCE( d.precio, 0 ) AS precio,
       IF( COALESCE( d.subtotal, 0 ) <> 0 AND COALESCE( d.descto1, 0 ) <= 0,
           d.subtotal, COALESCE( d.cantidad, 0 ) * COALESCE( d.precio, 0 ) ) AS subtotal,
       COALESCE( d.descuento, 0 ) AS descuento, COALESCE( d.iva_importe, 0 ) AS iva,
       COALESCE( d.total, 0 ) AS total
FROM remisiones_detalle d
STRAIGHT_JOIN tmp_r35_fol f
      ON f.folio_key = CONVERT( TRIM( d.folio_remision ) USING utf8mb4 )
     AND f.fecha_remision = d.fecha_remision
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp;
ALTER TABLE tmp_r35_det ADD INDEX ( id_fila ), ADD INDEX ( par, ticket );

DROP TEMPORARY TABLE IF EXISTS tmp_r35_tar;
CREATE TEMPORARY TABLE tmp_r35_tar AS
SELECT d.*, IF( d.lado = 'ORIGEN', COALESCE( t.tarea, 'QUEDA' ), 'QUEDA' ) AS tarea
FROM tmp_r35_det d
LEFT JOIN tmp_r35_tic t ON t.par = d.par AND t.ticket = d.ticket;
ALTER TABLE tmp_r35_tar ADD INDEX ( id_fila ), ADD INDEX ( par );


-- -----------------------------------------------------------------------------
-- 3. Revision de cada ticket y de cada par.
-- -----------------------------------------------------------------------------
-- 3.1 Ticket: lo que hay hoy en el origen y en el destino.
DROP TEMPORARY TABLE IF EXISTS tmp_r35_rti;
CREATE TEMPORARY TABLE tmp_r35_rti AS
SELECT t.par, t.ticket, t.tarea, t.n, t.importe,
       COALESCE( SUM( d.lado = 'ORIGEN' ), 0 ) AS n_ori,
       COALESCE( SUM( IF( d.lado = 'ORIGEN', d.total, 0 ) ), 0 ) AS i_ori,
       COALESCE( SUM( d.lado = 'DESTINO' ), 0 ) AS n_des,
       COALESCE( SUM( IF( d.lado = 'DESTINO', d.total, 0 ) ), 0 ) AS i_des
FROM tmp_r35_tic t
LEFT JOIN tmp_r35_det d ON d.par = t.par AND d.ticket = t.ticket
GROUP BY t.par, t.ticket, t.tarea, t.n, t.importe;

-- 3.2 Los que se borran: renglon por renglon iguales en las dos.
DROP TEMPORARY TABLE IF EXISTS tmp_r35_dif;
CREATE TEMPORARY TABLE tmp_r35_dif AS
SELECT z.par, COUNT(*) AS distintos
FROM ( SELECT d.par, d.ticket, d.id_item, d.cantidad, d.precio, d.subtotal, d.descuento, d.iva, d.total
       FROM tmp_r35_det d
       JOIN tmp_r35_tic t ON t.par = d.par AND t.ticket = d.ticket AND t.tarea = 'BORRAR'
       GROUP BY d.par, d.ticket, d.id_item, d.cantidad, d.precio, d.subtotal, d.descuento, d.iva, d.total
       HAVING SUM( d.lado = 'ORIGEN' ) <> SUM( d.lado = 'DESTINO' ) ) z
GROUP BY z.par;

DROP TEMPORARY TABLE IF EXISTS tmp_r35_rpt;
CREATE TEMPORARY TABLE tmp_r35_rpt AS
SELECT par,
       SUM( n_ori <> n OR ABS( ROUND( i_ori - importe, 2 ) ) > 0.01 ) AS mal_origen,
       SUM( tarea = 'MOVER' AND n_des > 0 ) AS ya_en_destino,
       SUM( tarea = 'BORRAR' AND ( n_des <> n OR ABS( ROUND( i_des - importe, 2 ) ) > 0.01 ) ) AS mal_repetido,
       SUM( n_ori ) AS quedan_origen,
       SUM( n_des <> n OR ABS( ROUND( i_des - importe, 2 ) ) > 0.01 ) AS faltan_destino
FROM tmp_r35_rti GROUP BY par;

-- 3.3 Encabezados de hoy.
DROP TEMPORARY TABLE IF EXISTS tmp_r35_car;
CREATE TEMPORARY TABLE tmp_r35_car AS
SELECT CONVERT( CAST( TRIM( c.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key, COUNT(*) AS cargos
FROM mov_clientes_detalle c
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO' AND c.origen = 'REMISION'
  AND COALESCE( c.estatus, '' ) <> 'CANCELADO'
GROUP BY 1;
ALTER TABLE tmp_r35_car ADD INDEX ( folio_key );

DROP TEMPORARY TABLE IF EXISTS tmp_r35_enc;
CREATE TEMPORARY TABLE tmp_r35_enc AS
SELECT f.par, f.lado, f.folio_key, f.fecha_remision, f.esperado, r.nom_cliente, r.folio_venta,
       r.sumatoria AS a_sumatoria, r.descuentos AS a_descuentos, r.iva AS a_iva, r.total AS a_total,
       CONVERT( CONCAT(
         IF( COALESCE( r.tipo_comprobante, '' ) = 'NC', '; NC', '' ),
         IF( COALESCE( r.estatus, '' ) IN ( 'X', 'C' ) OR COALESCE( r.vigente, '' ) = 'X'
             OR COALESCE( r.estatus_cxc, '' ) = 'CANCELADA', '; CANCELADA', '' ),
         IF( COALESCE( r.estatus_cxc, '' ) = 'APLICADA' OR k.folio_key IS NOT NULL, '; APLICADA EN CXC', '' ),
         IF( TRIM( COALESCE( r.folio_factura_rel, '' ) ) <> '',
             CONCAT( '; FACTURADA ', TRIM( r.folio_factura_rel ) ), '' ) ) USING utf8mb4 ) AS aviso
FROM remisiones_historico r
STRAIGHT_JOIN tmp_r35_fol f
      ON f.folio_key = CONVERT( TRIM( r.folio_remision ) USING utf8mb4 )
     AND f.fecha_remision = r.fecha_remision
LEFT JOIN tmp_r35_car k ON k.folio_key = f.folio_key
WHERE CONVERT( r.id_empresa USING utf8mb4 ) = @emp;

DROP TEMPORARY TABLE IF EXISTS tmp_r35_ren;
CREATE TEMPORARY TABLE tmp_r35_ren AS
SELECT par, COUNT(*) AS encabezados,
       COALESCE( GROUP_CONCAT( IF( aviso = '', NULL, CONCAT( '; ', folio_key, aviso ) ) SEPARATOR '' ), '' ) AS avisos,
       SUM( ABS( ROUND( COALESCE( a_total, 0 ) - esperado, 2 ) ) > 0.01 ) AS totales_mal
FROM tmp_r35_enc GROUP BY par;

-- 3.4 Como quedan las dos remisiones.
DROP TEMPORARY TABLE IF EXISTS tmp_r35_nue;
CREATE TEMPORARY TABLE tmp_r35_nue AS
SELECT z.par, z.nlado, COUNT(*) AS articulos,
       ROUND( SUM( z.subtotal ), 2 ) AS n_sumatoria, ROUND( SUM( z.descuento ), 2 ) AS n_descuentos,
       ROUND( SUM( z.iva ), 2 ) AS n_iva, ROUND( SUM( z.total ), 2 ) AS n_total
FROM ( SELECT par, IF( lado = 'DESTINO' OR tarea = 'MOVER', 'DESTINO', 'ORIGEN' ) AS nlado,
              subtotal, descuento, iva, total
       FROM tmp_r35_tar WHERE tarea <> 'BORRAR' ) z
GROUP BY z.par, z.nlado;

DROP TEMPORARY TABLE IF EXISTS tmp_r35_rnu;
CREATE TEMPORARY TABLE tmp_r35_rnu AS
SELECT f.par, SUM( n.par IS NULL OR ABS( ROUND( COALESCE( n.n_total, 0 ) - f.esperado, 2 ) ) > 0.01 ) AS mal_total
FROM tmp_r35_fol f
LEFT JOIN tmp_r35_nue n ON n.par = f.par AND n.nlado = f.lado
GROUP BY f.par;

-- 3.5 Accion del par.
DROP TEMPORARY TABLE IF EXISTS tmp_r35;
CREATE TEMPORARY TABLE tmp_r35 AS
SELECT t.*,
       CASE WHEN t.aplicado = 1 THEN 'YA APLICADO' WHEN t.motivo = '' THEN 'CORREGIR' ELSE 'REVISAR' END AS accion
FROM (
   SELECT p.*,
          IF( COALESCE( e.encabezados, 0 ) = 2 AND x.quedan_origen = 0 AND x.faltan_destino = 0
              AND u.mal_total = 0 AND e.totales_mal = 0, 1, 0 ) AS aplicado,
          TRIM( LEADING '; ' FROM CONCAT(
            IF( COALESCE( e.encabezados, 0 ) <> 2, '; FALTA UNA REMISION', '' ),
            COALESCE( e.avisos, '' ),
            IF( x.mal_origen > 0, '; LOS ARTICULOS DEL ORIGEN CAMBIARON', '' ),
            IF( x.ya_en_destino > 0, '; EL DESTINO YA TIENE ESE TICKET', '' ),
            IF( x.mal_repetido > 0 OR COALESCE( d.distintos, 0 ) > 0, '; LOS REPETIDOS NO SON IGUALES', '' ),
            IF( u.mal_total > 0, '; NO QUEDA EL TOTAL ESPERADO', '' ) ) ) AS motivo
   FROM tmp_r35_par p
   JOIN tmp_r35_rpt x ON x.par = p.par
   JOIN tmp_r35_rnu u ON u.par = p.par
   LEFT JOIN tmp_r35_ren e ON e.par = p.par
   LEFT JOIN tmp_r35_dif d ON d.par = p.par
) t;
ALTER TABLE tmp_r35 ADD INDEX ( par );


-- =============================================================================
-- RESULTADO 2: los 12 pares.
-- =============================================================================
SELECT r.accion, r.par, r.origen, r.destino, IF( r.aplicado = 1, '', r.motivo ) AS motivo
FROM tmp_r35 r ORDER BY r.par;

-- =============================================================================
-- RESULTADO 3: las 24 remisiones, total de hoy y total nuevo.
-- =============================================================================
SELECT r.accion, e.par, e.lado, e.folio_key AS remision, e.fecha_remision, e.nom_cliente, e.folio_venta,
       e.a_total AS total_hoy, n.n_total AS total_nuevo, n.articulos AS articulos_nuevo,
       e.a_sumatoria, n.n_sumatoria, e.a_descuentos, n.n_descuentos, e.a_iva, n.n_iva
FROM tmp_r35_enc e
JOIN tmp_r35 r ON r.par = e.par
LEFT JOIN tmp_r35_nue n ON n.par = e.par AND n.nlado = e.lado
ORDER BY e.par, e.lado DESC;

-- =============================================================================
-- RESULTADO 4: facturas que traen los tickets de esas remisiones (solo para
-- comparar el cliente; el numero de ticket se puede repetir en otra caja).
-- =============================================================================
DROP TEMPORARY TABLE IF EXISTS tmp_r35_tkt;
CREATE TEMPORARY TABLE tmp_r35_tkt AS
SELECT d.par, d.ticket, d.lado, d.tarea, MIN( d.fecha_remision ) AS f_min, ROUND( SUM( d.total ), 2 ) AS importe_ticket
FROM tmp_r35_tar d
WHERE d.ticket REGEXP '^[0-9]+$'
GROUP BY d.par, d.ticket, d.lado, d.tarea;
ALTER TABLE tmp_r35_tkt ADD INDEX ( ticket );

SELECT t.par, t.ticket, t.lado, t.tarea, t.importe_ticket, f.folio_factura, f.fecha_factura, f.estatus,
       f.nom_cliente, ROUND( SUM( d.total ), 2 ) AS importe_en_factura, f.total AS total_factura
FROM facturas_detalle d
STRAIGHT_JOIN tmp_r35_tkt t ON t.ticket = CONVERT( TRIM( d.matricula_alumno ) USING utf8mb4 )
STRAIGHT_JOIN facturas_historico f ON f.id_empresa = d.id_empresa AND f.folio_factura = d.folio_factura
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.fecha_factura >= t.f_min
GROUP BY t.par, t.ticket, t.lado, t.tarea, t.importe_ticket, f.folio_factura, f.fecha_factura, f.estatus,
         f.nom_cliente, f.total
ORDER BY t.par, t.ticket, f.fecha_factura;


-- =============================================================================
-- APLICAR (solo con @aplicar = 1). Transaccion ABIERTA al terminar.
-- =============================================================================
START TRANSACTION;

-- Bitacora: un renglon por articulo y uno por encabezado.
INSERT INTO cxc_bitacora_ajustes ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo,
       folio_factura, uuid, categoria, importe, saldo_anterior, estatus_anterior, saldo_nuevo,
       estatus_nuevo, usuario, observacion )
SELECT @emp, @lote, NOW(), 'SCRIPT 35', IF( d.tarea = 'MOVER', 'ARTICULO_MOVIDO', 'ARTICULO_REPETIDO' ),
       d.id_fila, NULL, x.origen, '', 'REMISION', d.total, NULL, NULL, NULL, NULL, @usuario,
       CONCAT( '|ORI=', x.origen, '|FOR=', DATE_FORMAT( x.f_ori, '%Y-%m-%d' ),
               '|DES=', x.destino, '|FDE=', DATE_FORMAT( x.f_des, '%Y-%m-%d' ), '|TIC=', d.ticket, '|' )
FROM tmp_r35_tar d
JOIN tmp_r35 x ON x.par = d.par
WHERE @aplicar = 1 AND x.accion = 'CORREGIR' AND d.tarea <> 'QUEDA';

INSERT INTO cxc_bitacora_ajustes ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo,
       folio_factura, uuid, categoria, importe, saldo_anterior, estatus_anterior, saldo_nuevo,
       estatus_nuevo, usuario, observacion )
SELECT @emp, @lote, NOW(), 'SCRIPT 35', 'TOTAL_REMISION', 0, NULL,
       e.folio_key, '', 'REMISION', n.n_total, e.a_total, NULL, n.n_total, NULL, @usuario,
       CONCAT( 'FECHA_REMISION ', DATE_FORMAT( e.fecha_remision, '%Y-%m-%d' ),
               '|SUM=', COALESCE( e.a_sumatoria, 'NULL' ), '|DES=', COALESCE( e.a_descuentos, 'NULL' ),
               '|IVA=', COALESCE( e.a_iva, 'NULL' ), '|TOT=', COALESCE( e.a_total, 'NULL' ),
               '|PAR=', e.par, '|' )
FROM tmp_r35_enc e
JOIN tmp_r35 x ON x.par = e.par
JOIN tmp_r35_nue n ON n.par = e.par AND n.nlado = e.lado
WHERE @aplicar = 1 AND x.accion = 'CORREGIR';

UPDATE remisiones_detalle m
JOIN tmp_r35_tar d ON d.id_fila = m.id_fila
JOIN tmp_r35 x ON x.par = d.par
SET m.folio_remision = x.destino, m.fecha_remision = x.f_des
WHERE @aplicar = 1 AND x.accion = 'CORREGIR' AND d.tarea = 'MOVER';

DELETE m FROM remisiones_detalle m
JOIN tmp_r35_tar d ON d.id_fila = m.id_fila
JOIN tmp_r35 x ON x.par = d.par
WHERE @aplicar = 1 AND x.accion = 'CORREGIR' AND d.tarea = 'BORRAR';

UPDATE remisiones_historico r
JOIN tmp_r35_enc e ON e.folio_key = CONVERT( TRIM( r.folio_remision ) USING utf8mb4 )
                  AND e.fecha_remision = r.fecha_remision
JOIN tmp_r35 x ON x.par = e.par
JOIN tmp_r35_nue n ON n.par = e.par AND n.nlado = e.lado
SET r.sumatoria = n.n_sumatoria, r.descuentos = n.n_descuentos, r.iva = n.n_iva, r.total = n.n_total
WHERE @aplicar = 1 AND x.accion = 'CORREGIR'
  AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp;

-- Lo que quedo grabado.
DROP TEMPORARY TABLE IF EXISTS tmp_r35_fin;
CREATE TEMPORARY TABLE tmp_r35_fin AS
SELECT f.par, f.folio_key, ROUND( SUM( d.total ), 2 ) AS total_articulos
FROM remisiones_detalle d
STRAIGHT_JOIN tmp_r35_fol f
      ON f.folio_key = CONVERT( TRIM( d.folio_remision ) USING utf8mb4 )
     AND f.fecha_remision = d.fecha_remision
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
GROUP BY f.par, f.folio_key;

-- =============================================================================
-- RESULTADO 5: con @aplicar = 1 y los 12 pares en CORREGIR debe decir
--   pares 12, remisiones 24, cuadran 24, movidos 134, repetidos 61.
--   cuadran = encabezado, articulos grabados y total esperado son iguales.
-- =============================================================================
SELECT IF( @aplicar = 1, 'APLICADO: REVISAR Y EJECUTAR COMMIT O ROLLBACK', 'VISTA PREVIA: NO SE CAMBIO NADA' ) AS resultado,
       @lote AS lote,
       COUNT( DISTINCT x.par ) AS pares, COUNT(*) AS remisiones,
       COALESCE( SUM( ABS( ROUND( r.total - e.esperado, 2 ) ) <= 0.01
                  AND ABS( ROUND( z.total_articulos - e.esperado, 2 ) ) <= 0.01 ), 0 ) AS cuadran,
       ( SELECT COUNT(*) FROM cxc_bitacora_ajustes WHERE CONVERT( lote USING utf8mb4 ) = @lote
           AND origen = 'SCRIPT 35' AND accion = 'ARTICULO_MOVIDO' )   AS movidos,
       ( SELECT COUNT(*) FROM cxc_bitacora_ajustes WHERE CONVERT( lote USING utf8mb4 ) = @lote
           AND origen = 'SCRIPT 35' AND accion = 'ARTICULO_REPETIDO' ) AS repetidos
FROM tmp_r35 x
JOIN tmp_r35_enc e ON e.par = x.par
JOIN tmp_r35_fin z ON z.folio_key = e.folio_key
JOIN remisiones_historico r ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = e.folio_key
                           AND r.fecha_remision = e.fecha_remision
WHERE x.accion = 'CORREGIR' AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp;

-- SIEMPRE terminar con uno de los dos, para no dejar bloqueos a los usuarios:
--   vista previa: ROLLBACK;     aplicado: revisar y COMMIT; (o ROLLBACK;)
