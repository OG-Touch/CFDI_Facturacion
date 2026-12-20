-- =============================================================================
-- AUDITORIA CxC - 35 REVERSA DE UN LOTE DEL 35_MOVER_ARTICULOS_REMISIONES.sql
--
-- Regresa cada articulo movido a la remision donde estaba, vuelve a poner los
-- repetidos que se borraron (copiados de la remision que los conservo) y
-- regresa sumatoria, descuentos, iva y total de los encabezados.
-- Todo o nada: si algo del lote cambio despues, no revierte ninguno.
--
-- @aplicar = 0 vista previa; 1 revierte en una transaccion que queda ABIERTA:
-- revisar y ejecutar a mano COMMIT o ROLLBACK.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

SET @rfc     := 'MOEL950228RS9';
SET @lote    := CONVERT( 'REM35-AAAAMMDD-HHMMSS' USING utf8mb4 );   -- el lote a revertir
SET @aplicar := 0;

SET @emp      := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                   WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @usuario  := LEFT( CONCAT( 'SCRIPT35R ', CURRENT_USER() ), 30 );
SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );

DROP TEMPORARY TABLE IF EXISTS tmp_r35r_art;
CREATE TEMPORARY TABLE tmp_r35r_art AS
SELECT b.id, b.id_fila, b.accion, b.importe,
       CONVERT( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|ORI=', -1 ), '|', 1 ) USING utf8mb4 ) AS origen,
       STR_TO_DATE( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|FOR=', -1 ), '|', 1 ), '%Y-%m-%d' ) AS f_ori,
       CONVERT( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|DES=', -1 ), '|', 1 ) USING utf8mb4 ) AS destino,
       STR_TO_DATE( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|FDE=', -1 ), '|', 1 ), '%Y-%m-%d' ) AS f_des,
       CONVERT( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|TIC=', -1 ), '|', 1 ) USING utf8mb4 ) AS ticket
FROM cxc_bitacora_ajustes b
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote AND CONVERT( b.id_empresa USING utf8mb4 ) = @emp
  AND b.origen = 'SCRIPT 35' AND b.accion IN ( 'ARTICULO_MOVIDO', 'ARTICULO_REPETIDO' ) AND b.revertido = 'N';
ALTER TABLE tmp_r35r_art ADD INDEX ( id_fila ), ADD INDEX ( id );

DROP TEMPORARY TABLE IF EXISTS tmp_r35r_enc;
CREATE TEMPORARY TABLE tmp_r35r_enc AS
SELECT b.id, CONVERT( CAST( TRIM( b.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       STR_TO_DATE( SUBSTRING( b.observacion, 16, 10 ), '%Y-%m-%d' ) AS fecha_remision,
       b.saldo_nuevo AS n_total,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|SUM=', -1 ), '|', 1 ), 'NULL' ) AS a_sumatoria,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|DES=', -1 ), '|', 1 ), 'NULL' ) AS a_descuentos,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|IVA=', -1 ), '|', 1 ), 'NULL' ) AS a_iva,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|TOT=', -1 ), '|', 1 ), 'NULL' ) AS a_total
FROM cxc_bitacora_ajustes b
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote AND CONVERT( b.id_empresa USING utf8mb4 ) = @emp
  AND b.origen = 'SCRIPT 35' AND b.accion = 'TOTAL_REMISION' AND b.revertido = 'N';
ALTER TABLE tmp_r35r_enc ADD INDEX ( folio_key, fecha_remision );

-- Cada encabezado con el total de hoy.
DROP TEMPORARY TABLE IF EXISTS tmp_r35r;
CREATE TEMPORARY TABLE tmp_r35r AS
SELECT x.*, r.total AS total_hoy,
       IF( r.folio_remision IS NULL, 'NO SE ENCONTRO',
           IF( ABS( ROUND( COALESCE( r.total, 0 ) - x.n_total, 2 ) ) < 0.01, 'REVERTIR', 'CAMBIO DESPUES' ) ) AS accion
FROM tmp_r35r_enc x
LEFT JOIN remisiones_historico r
       ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
      AND r.fecha_remision = x.fecha_remision
      AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp;
ALTER TABLE tmp_r35r ADD INDEX ( folio_key, fecha_remision );

DROP TEMPORARY TABLE IF EXISTS tmp_r35r_rep;
CREATE TEMPORARY TABLE tmp_r35r_rep AS
SELECT DISTINCT origen, f_ori, destino, f_des, ticket FROM tmp_r35r_art WHERE accion = 'ARTICULO_REPETIDO';

-- Articulos movidos que siguen en su destino, y repetidos que conserva el destino.
SET @mov     := ( SELECT COUNT(*) FROM tmp_r35r_art WHERE accion = 'ARTICULO_MOVIDO' );
SET @mov_ok  := ( SELECT COUNT(*) FROM tmp_r35r_art a JOIN remisiones_detalle m ON m.id_fila = a.id_fila
                  WHERE a.accion = 'ARTICULO_MOVIDO' AND m.total = a.importe
                    AND CONVERT( TRIM( m.folio_remision ) USING utf8mb4 ) = a.destino );
SET @rep     := ( SELECT COUNT(*) FROM tmp_r35r_art WHERE accion = 'ARTICULO_REPETIDO' );
SET @rep_ok  := ( SELECT COUNT(*) FROM remisiones_detalle m
                  JOIN tmp_r35r_rep p ON p.destino = CONVERT( TRIM( m.folio_remision ) USING utf8mb4 )
                                     AND p.f_des = m.fecha_remision
                                     AND p.ticket = CONVERT( TRIM( m.matricula_alumno ) USING utf8mb4 )
                  WHERE CONVERT( m.id_empresa USING utf8mb4 ) = @emp );
SET @enc     := ( SELECT COUNT(*) FROM tmp_r35r );
SET @enc_ok  := ( SELECT COUNT(*) FROM tmp_r35r WHERE accion = 'REVERTIR' );
SET @posible := IF( @empresas = 1 AND @enc > 0 AND @enc = @enc_ok AND @mov = @mov_ok AND @rep = @rep_ok, 1, 0 );
SET @aplicar := IF( @aplicar = 1 AND @posible = 1, 1, 0 );

-- RESULTADO 1: se puede revertir?
SELECT @lote AS lote, IF( @posible = 1, 'SI', '*** NO: LOTE VACIO O CAMBIO DESPUES ***' ) AS se_puede_revertir,
       @enc AS encabezados, @enc_ok AS encabezados_ok, @mov AS movidos, @mov_ok AS movidos_ok,
       @rep AS repetidos, @rep_ok AS repetidos_ok;

-- RESULTADO 2: detalle.
SELECT accion, folio_key AS remision, fecha_remision, total_hoy, a_total AS total_que_regresa
FROM tmp_r35r ORDER BY accion, fecha_remision, folio_key;

START TRANSACTION;

UPDATE remisiones_detalle m
JOIN tmp_r35r_art a ON a.id_fila = m.id_fila
SET m.folio_remision = a.origen, m.fecha_remision = a.f_ori
WHERE @aplicar = 1 AND a.accion = 'ARTICULO_MOVIDO';

INSERT INTO remisiones_detalle ( id_empresa, folio_remision, fecha_remision, id_item, nom_item, descripcion_item,
       tipo_iva, unidad, unidad_sat, clave_sat, cantidad, precio, precio_iva, precio_descto, descto1, descuento,
       subtotal, subtotal_descuentos, subtotal_coniva, iva_porciento, iva_importe, total, matricula_alumno,
       nombre_alumno, rfc_alumno, curp_alumno, grado_alumno, habitacion, fecha_entrada, fecha_salida )
SELECT m.id_empresa, p.origen, p.f_ori, m.id_item, m.nom_item, m.descripcion_item,
       m.tipo_iva, m.unidad, m.unidad_sat, m.clave_sat, m.cantidad, m.precio, m.precio_iva, m.precio_descto,
       m.descto1, m.descuento, m.subtotal, m.subtotal_descuentos, m.subtotal_coniva, m.iva_porciento,
       m.iva_importe, m.total, m.matricula_alumno, m.nombre_alumno, m.rfc_alumno, m.curp_alumno,
       m.grado_alumno, m.habitacion, m.fecha_entrada, m.fecha_salida
FROM remisiones_detalle m
JOIN tmp_r35r_rep p ON p.destino = CONVERT( TRIM( m.folio_remision ) USING utf8mb4 )
                   AND p.f_des = m.fecha_remision
                   AND p.ticket = CONVERT( TRIM( m.matricula_alumno ) USING utf8mb4 )
WHERE @aplicar = 1 AND CONVERT( m.id_empresa USING utf8mb4 ) = @emp
ORDER BY m.id_fila;

UPDATE remisiones_historico r
JOIN tmp_r35r x ON x.folio_key = CONVERT( TRIM( r.folio_remision ) USING utf8mb4 )
               AND x.fecha_remision = r.fecha_remision
SET r.sumatoria = x.a_sumatoria, r.descuentos = x.a_descuentos, r.iva = x.a_iva, r.total = x.a_total
WHERE @aplicar = 1 AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp;

UPDATE cxc_bitacora_ajustes b
SET b.revertido = 'S', b.fecha_reversa = NOW(), b.usuario_reversa = @usuario
WHERE @aplicar = 1 AND b.origen = 'SCRIPT 35' AND b.revertido = 'N'
  AND CONVERT( b.lote USING utf8mb4 ) = @lote;

-- RESULTADO 3.
SELECT IF( @aplicar = 1, 'REVERTIDO: REVISAR Y EJECUTAR COMMIT O ROLLBACK', 'VISTA PREVIA: NO SE CAMBIO NADA' ) AS resultado,
       ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
         WHERE CONVERT( lote USING utf8mb4 ) = @lote AND origen = 'SCRIPT 35' AND revertido = 'S' ) AS renglones_revertidos;

-- SIEMPRE terminar con uno de los dos, para no dejar bloqueos a los usuarios:
--   vista previa: ROLLBACK;     revertido: revisar y COMMIT; (o ROLLBACK;)
