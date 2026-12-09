-- =============================================================================
-- MARCAR CONCEPTOS DE NOTA DE CREDITO EN cat_articulos (concepto_nc = 'S')
--
-- Requisito: haber entrado al sistema con el exe nuevo (paso 17 de
-- ModEstructuraBD agrega la columna concepto_nc). Si la columna no existe,
-- el paso 0 lo dice y NO hay que seguir.
--
-- Uso:
--   1. Correr PASO 0 y PASO 1 (solo lectura) y revisar la lista.
--   2. Si sobra o falta algun articulo, ajustar la lista de PASO 2 (por
--      id_item es lo mas seguro).
--   3. Correr PASO 2 y revisar el PASO 3. COMMIT si esta bien, ROLLBACK si no.
--
-- Repetible: volver a marcar uno ya marcado no cambia nada.
-- MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================

-- PASO 0. La columna debe existir.
SELECT COUNT(*) AS existe_concepto_nc,
       IF( COUNT(*) = 1, 'OK', '*** NO EXISTE concepto_nc: ENTRAR AL SISTEMA CON EL EXE NUEVO. NO CONTINUAR ***' ) AS revision
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'cat_articulos' AND COLUMN_NAME = 'concepto_nc';

-- PASO 1. Candidatos (solo lectura).
--   por_nombre = S: el nombre parece concepto de NC (descuento, bonificacion,
--                   devolucion, nota de credito, rebaja).
--   por_clave  = S: ya tiene clave SAT 84111506 (revisar: esa clave tambien
--                   se usa en otros servicios).
SELECT id_item, nombre_item, clave_sat, unidad_sat, concepto_nc,
       IF( UPPER( nombre_item ) LIKE '%DESCUENTO%'
           OR UPPER( nombre_item ) LIKE '%BONIFICACION%'
           OR UPPER( nombre_item ) LIKE '%DEVOLUCION%'
           OR UPPER( nombre_item ) LIKE '%NOTA DE CREDITO%'
           OR UPPER( nombre_item ) LIKE '%REBAJA%', 'S', 'N' ) AS por_nombre,
       IF( TRIM( clave_sat ) = '84111506', 'S', 'N' ) AS por_clave
FROM cat_articulos
WHERE UPPER( nombre_item ) LIKE '%DESCUENTO%'
   OR UPPER( nombre_item ) LIKE '%BONIFICACION%'
   OR UPPER( nombre_item ) LIKE '%DEVOLUCION%'
   OR UPPER( nombre_item ) LIKE '%NOTA DE CREDITO%'
   OR UPPER( nombre_item ) LIKE '%REBAJA%'
   OR TRIM( clave_sat ) = '84111506'
ORDER BY por_nombre DESC, nombre_item;

-- Conceptos que ya usaron las notas de credito timbradas (tipo E): ayuda a
-- no olvidar ninguno.
SELECT d.id_item, MAX( d.nom_item ) AS nombre_en_nc, COUNT(*) AS veces,
       MAX( a.concepto_nc ) AS concepto_nc_actual
FROM facturas_detalle d
JOIN facturas_historico f
  ON CONVERT( f.id_empresa USING utf8mb4 ) = CONVERT( d.id_empresa USING utf8mb4 )
 AND CONVERT( f.folio_factura USING utf8mb4 ) = CONVERT( d.folio_factura USING utf8mb4 )
 AND f.fecha_factura = d.fecha_factura
LEFT JOIN cat_articulos a ON CONVERT( a.id_item USING utf8mb4 ) = CONVERT( d.id_item USING utf8mb4 )
WHERE f.tipo_comprobante = 'E'
GROUP BY d.id_item
ORDER BY veces DESC;

-- PASO 2. Marcar. Por omision marca los que coinciden POR NOMBRE.
--   Para marcar por clave, agregar sus id_item en el IN ( ... ) de abajo.
START TRANSACTION;

UPDATE cat_articulos
SET concepto_nc = 'S'
WHERE COALESCE( concepto_nc, 'N' ) <> 'S'
  AND (    UPPER( nombre_item ) LIKE '%DESCUENTO%'
        OR UPPER( nombre_item ) LIKE '%BONIFICACION%'
        OR UPPER( nombre_item ) LIKE '%DEVOLUCION%'
        OR UPPER( nombre_item ) LIKE '%NOTA DE CREDITO%'
        OR UPPER( nombre_item ) LIKE '%REBAJA%'
        OR id_item IN ( '' )   -- agregar aqui claves extra: ( 'PR00012', 'SV00003' )
      );

SELECT ROW_COUNT() AS articulos_marcados;

-- PASO 3. Revision.
SELECT id_item, nombre_item, clave_sat, unidad_sat
FROM cat_articulos WHERE concepto_nc = 'S' ORDER BY nombre_item;

-- COMMIT;     -- si la lista del PASO 3 esta bien
-- ROLLBACK;   -- si no
