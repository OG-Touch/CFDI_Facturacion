-- =============================================================================
-- AUDITORIA CxC - 33 REVERSA DE UN LOTE DEL 33_CORREGIR_TOTAL_REMISIONES.sql
--
-- Regresa sumatoria, descuentos, iva y total de las remisiones del lote, solo
-- si su total sigue siendo el que puso el lote. Las que cambiaron despues
-- salen como CAMBIO DESPUES y no se tocan (ni se marcan revertidas).
--
-- @aplicar = 0 vista previa; 1 revierte en una transaccion que queda ABIERTA:
-- revisar y ejecutar a mano COMMIT o ROLLBACK.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

SET @rfc     := 'MOEL950228RS9';
SET @lote    := CONVERT( 'REM33-AAAAMMDD-HHMMSS' USING utf8mb4 );   -- el lote a revertir
SET @aplicar := 0;

SET @emp      := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                   WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @usuario  := LEFT( CONCAT( 'SCRIPT33R ', CURRENT_USER() ), 30 );
SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @aplicar  := IF( @aplicar = 1 AND @empresas = 1, 1, 0 );

DROP TEMPORARY TABLE IF EXISTS tmp_r33r_bit;
CREATE TEMPORARY TABLE tmp_r33r_bit AS
SELECT b.id,
       CONVERT( CAST( TRIM( b.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       STR_TO_DATE( SUBSTRING( b.observacion, 16, 10 ), '%Y-%m-%d' ) AS fecha_remision,
       b.saldo_nuevo AS n_total,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|SUM=', -1 ), '|', 1 ), 'NULL' ) AS a_sumatoria,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|DES=', -1 ), '|', 1 ), 'NULL' ) AS a_descuentos,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|IVA=', -1 ), '|', 1 ), 'NULL' ) AS a_iva,
       NULLIF( SUBSTRING_INDEX( SUBSTRING_INDEX( b.observacion, '|TOT=', -1 ), '|', 1 ), 'NULL' ) AS a_total
FROM cxc_bitacora_ajustes b
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote
  AND CONVERT( b.id_empresa USING utf8mb4 ) = @emp
  AND b.origen = 'SCRIPT 33' AND b.accion = 'TOTAL_REMISION' AND b.revertido = 'N';
ALTER TABLE tmp_r33r_bit ADD INDEX ( folio_key, fecha_remision );

DROP TEMPORARY TABLE IF EXISTS tmp_r33r;
CREATE TEMPORARY TABLE tmp_r33r AS
SELECT x.*, r.total AS total_hoy,
       IF( r.folio_remision IS NULL, 'NO SE ENCONTRO',
           IF( ABS( ROUND( COALESCE( r.total, 0 ) - x.n_total, 2 ) ) < 0.01, 'REVERTIR', 'CAMBIO DESPUES' ) ) AS accion
FROM tmp_r33r_bit x
LEFT JOIN remisiones_historico r
       ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
      AND r.fecha_remision = x.fecha_remision
      AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp;
ALTER TABLE tmp_r33r ADD INDEX ( folio_key, fecha_remision ), ADD INDEX ( id );

SELECT accion, folio_key AS remision, fecha_remision, total_hoy, a_total AS total_que_regresa
FROM tmp_r33r ORDER BY accion, fecha_remision, folio_key;

START TRANSACTION;

UPDATE tmp_r33r x
STRAIGHT_JOIN remisiones_historico r
   ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
  AND r.fecha_remision = x.fecha_remision
SET r.sumatoria = x.a_sumatoria, r.descuentos = x.a_descuentos, r.iva = x.a_iva, r.total = x.a_total
WHERE @aplicar = 1
  AND x.accion = 'REVERTIR'
  AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp;

UPDATE cxc_bitacora_ajustes b
JOIN tmp_r33r x ON x.id = b.id
SET b.revertido = 'S', b.fecha_reversa = NOW(), b.usuario_reversa = @usuario
WHERE @aplicar = 1 AND x.accion = 'REVERTIR';

SELECT IF( @aplicar = 1, 'REVERTIDO: REVISAR Y EJECUTAR COMMIT O ROLLBACK', 'VISTA PREVIA: NO SE CAMBIO NADA' ) AS resultado,
       ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
         WHERE CONVERT( lote USING utf8mb4 ) = @lote AND origen = 'SCRIPT 33' AND revertido = 'S' ) AS revertidas;
