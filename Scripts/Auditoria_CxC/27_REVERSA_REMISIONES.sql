-- =============================================================================
-- AUDITORIA CxC - 27 REVERSA DE UN LOTE DEL 27_LIGAR_REMISIONES_FACTURADAS.sql
--
-- Deshace TODO un lote (ej. REM27-20261208-153000) con lo guardado en
-- cxc_bitacora_ajustes (origen SCRIPT 27, accion REMISION_LIGADA):
--   - quita folio_factura_rel / uuid_factura_rel de esas remisiones, solo si
--     siguen ligadas al mismo UUID que puso el lote;
--   - marca el lote como revertido en la bitacora (no la borra).
-- No toca CxC (el 27 no lo toco).
--
-- Si una remision ya esta ligada a otra factura (p. ej. se cancelo la del
-- lote y el sistema la ligo a la sustituta) no se toca: sale en la lista como
-- LIGADA A OTRA FACTURA y su renglon de bitacora se marca revertido igual.
--
-- @aplicar = 0 vista previa; 1 revierte dentro de una transaccion que queda
-- ABIERTA: revisar y ejecutar a mano COMMIT o ROLLBACK.
-- Ejecutar TODO el script de una vez. MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas usar el RFC de la copia.
SET @rfc     := 'MOEL950228RS9';
SET @lote    := CONVERT( 'REM27-AAAAMMDD-HHMMSS' USING utf8mb4 );   -- el lote a revertir
SET @aplicar := 0;

SET @emp     := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
                  WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @usuario := LEFT( CONCAT( 'SCRIPT27R ', CURRENT_USER() ), 30 );
SET @empresas := ( SELECT COUNT(*) FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc );
SET @en_lote  := ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
                   WHERE CONVERT( lote USING utf8mb4 ) = @lote AND CONVERT( id_empresa USING utf8mb4 ) = @emp
                     AND origen = 'SCRIPT 27' AND accion = 'REMISION_LIGADA' AND revertido = 'N' );
SET @aplicar  := IF( @aplicar = 1 AND @empresas = 1 AND @en_lote > 0, 1, 0 );

SELECT @lote AS lote, @emp AS empresa, @en_lote AS remisiones_en_lote,
       IF( @empresas = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc ***' ) AS revision_empresa,
       IF( @en_lote > 0, 'OK', '*** EL LOTE NO EXISTE O YA SE REVIRTIO ***' ) AS revision_lote,
       IF( @aplicar = 1, 'SE REVERTIRA', 'SOLO VISTA PREVIA' ) AS modo;


-- -----------------------------------------------------------------------------
-- 1. Remisiones del lote y como estan hoy.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_r27r_bit;
CREATE TEMPORARY TABLE tmp_r27r_bit AS
SELECT b.id,
       CONVERT( CAST( TRIM( b.folio_factura ) AS CHAR(30) ) USING utf8mb4 ) AS folio_key,
       STR_TO_DATE( SUBSTRING( b.observacion, 16, 10 ), '%Y-%m-%d' ) AS fecha_remision,
       CONVERT( CAST( UPPER( TRIM( b.uuid ) ) AS CHAR(40) ) USING utf8mb4 ) AS uuid_lote,
       b.importe
FROM cxc_bitacora_ajustes b
WHERE CONVERT( b.lote USING utf8mb4 ) = @lote
  AND CONVERT( b.id_empresa USING utf8mb4 ) = @emp
  AND b.origen = 'SCRIPT 27' AND b.accion = 'REMISION_LIGADA' AND b.revertido = 'N';
ALTER TABLE tmp_r27r_bit ADD INDEX ( folio_key, fecha_remision );

DROP TEMPORARY TABLE IF EXISTS tmp_r27r;
CREATE TEMPORARY TABLE tmp_r27r AS
SELECT x.id, x.folio_key, x.fecha_remision, x.uuid_lote, x.importe,
       r.folio_factura_rel, UPPER( TRIM( COALESCE( r.uuid_factura_rel, '' ) ) ) AS uuid_hoy,
       CASE
         WHEN r.folio_remision IS NULL THEN 'NO SE ENCONTRO LA REMISION'
         WHEN CONVERT( UPPER( TRIM( COALESCE( r.uuid_factura_rel, '' ) ) ) USING utf8mb4 ) = x.uuid_lote THEN 'QUITAR LIGA'
         WHEN TRIM( COALESCE( r.uuid_factura_rel, '' ) ) = '' THEN 'YA SIN LIGA'
         ELSE 'LIGADA A OTRA FACTURA'
       END AS accion
FROM tmp_r27r_bit x
LEFT JOIN remisiones_historico r
       ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
      AND r.fecha_remision = x.fecha_remision
      AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp;
ALTER TABLE tmp_r27r ADD INDEX ( folio_key, fecha_remision );

SELECT accion, folio_key AS remision, fecha_remision, importe, uuid_lote, folio_factura_rel, uuid_hoy
FROM tmp_r27r
ORDER BY FIELD( accion, 'QUITAR LIGA', 'YA SIN LIGA', 'LIGADA A OTRA FACTURA', 'NO SE ENCONTRO LA REMISION' ),
         fecha_remision, folio_key;


-- =============================================================================
-- REVERTIR (solo con @aplicar = 1). Transaccion ABIERTA al terminar.
-- =============================================================================
START TRANSACTION;

UPDATE tmp_r27r x
STRAIGHT_JOIN remisiones_historico r
   ON CONVERT( TRIM( r.folio_remision ) USING utf8mb4 ) = x.folio_key
  AND r.fecha_remision = x.fecha_remision
SET r.folio_factura_rel = NULL,
    r.uuid_factura_rel  = NULL
WHERE @aplicar = 1
  AND x.accion = 'QUITAR LIGA'
  AND CONVERT( r.id_empresa USING utf8mb4 ) = @emp
  AND CONVERT( UPPER( TRIM( COALESCE( r.uuid_factura_rel, '' ) ) ) USING utf8mb4 ) = x.uuid_lote;

UPDATE cxc_bitacora_ajustes
SET revertido = 'S', fecha_reversa = NOW(), usuario_reversa = @usuario
WHERE @aplicar = 1
  AND CONVERT( lote USING utf8mb4 ) = @lote
  AND CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND origen = 'SCRIPT 27' AND accion = 'REMISION_LIGADA' AND revertido = 'N';

SELECT IF( @aplicar = 1, 'REVERTIDO: REVISAR Y EJECUTAR COMMIT O ROLLBACK', 'VISTA PREVIA: NO SE CAMBIO NADA (ROLLBACK)' ) AS resultado,
       ( SELECT COUNT(*) FROM cxc_bitacora_ajustes
         WHERE CONVERT( lote USING utf8mb4 ) = @lote AND origen = 'SCRIPT 27' AND revertido = 'S' ) AS bitacora_revertida;

-- Vista previa: termina con ROLLBACK (no hay nada que deshacer).
-- Con @aplicar = 1: revisar y ejecutar a mano COMMIT; o ROLLBACK;
