-- =============================================================================
-- REVISION DE COLUMNAS QUE USA EL PDF DE FACTURA / REP  (solo lectura)
--
-- Para el mensaje "campo no encontrado" al generar el PDF en una base que no
-- es la de desarrollo (MOEL, MariaDB 5.5). No modifica nada.
--
-- PARTE A: correr en la base del cliente. Lista las columnas que el PDF lee
--          DIRECTO (sin revisar si existen) y dice cuales FALTAN.
-- PARTE B: comparar columnas completas entre la copia y la base del cliente.
--
-- MariaDB 5.5 y 10.x. Sin acentos.
-- =============================================================================


-- -----------------------------------------------------------------------------
-- PARTE A. Columnas requeridas por el PDF. Debe salir VACIO.
-- (Generar_PDF de SIA, TFacturaPDF de ModImprime, relacionados y REP desde BD)
-- -----------------------------------------------------------------------------
SELECT r.tabla, r.columna, r.usada_en, 'FALTA' AS existe
FROM (
          SELECT 'facturas_historico' AS tabla, 'id_empresa' AS columna, 'SIA Generar_PDF / ModImprime' AS usada_en
UNION ALL SELECT 'facturas_historico', 'folio_factura',    'SIA Generar_PDF / ModImprime'
UNION ALL SELECT 'facturas_historico', 'fecha_factura',    'SIA Generar_PDF / ModImprime'
UNION ALL SELECT 'facturas_historico', 'uuid',             'SIA Generar_PDF / relacionados'
UNION ALL SELECT 'facturas_historico', 'notas',            'SIA Generar_PDF / ModImprime'
UNION ALL SELECT 'facturas_historico', 'vigente',          'SIA Generar_PDF'
UNION ALL SELECT 'facturas_historico', 'tipo_comprobante', 'SIA Generar_PDF / ModImprime'
UNION ALL SELECT 'facturas_historico', 'isr_retenido',     'SIA Generar_PDF / ModImprime'
UNION ALL SELECT 'facturas_historico', 'iva_retenido',     'ModImprime'
UNION ALL SELECT 'facturas_historico', 'retener_isr',      'ModImprime'
UNION ALL SELECT 'facturas_historico', 'folio_venta',      'SIA Generar_PDF'
UNION ALL SELECT 'facturas_historico', 'xml_pac',          'PDF desde xml_pac (consulta)'
UNION ALL SELECT 'facturas_historico', 'total',            'ModImprime / relacionados'
UNION ALL SELECT 'facturas_historico', 'sumatoria',        'ModImprime'
UNION ALL SELECT 'facturas_historico', 'descuentos',       'ModImprime'
UNION ALL SELECT 'facturas_historico', 'iva',              'ModImprime'
UNION ALL SELECT 'facturas_historico', 'rfc_cliente',      'ModImprime'
UNION ALL SELECT 'facturas_historico', 'id_cliente',       'ModImprime'
UNION ALL SELECT 'facturas_historico', 'nom_cliente',      'ModImprime'
UNION ALL SELECT 'facturas_historico', 'dias_credito',     'ModImprime'
UNION ALL SELECT 'facturas_historico', 'id_vendedor',      'ModImprime'
UNION ALL SELECT 'facturas_historico', 'uso_cfdi',         'ModImprime'
UNION ALL SELECT 'facturas_historico', 'metodo_pago',      'ModImprime'
UNION ALL SELECT 'facturas_historico', 'forma_pago',       'ModImprime'
UNION ALL SELECT 'facturas_historico', 'cuenta_pago',      'ModImprime'
UNION ALL SELECT 'facturas_historico', 'condiciones_pago', 'ModImprime'
UNION ALL SELECT 'facturas_historico', 'periocidad',       'ModImprime'
UNION ALL SELECT 'facturas_historico', 'numero_mes',       'ModImprime'
UNION ALL SELECT 'facturas_historico', 'numero_anio',      'ModImprime'
UNION ALL SELECT 'facturas_detalle',   'id_empresa',       'SIA Generar_PDF (detalle)'
UNION ALL SELECT 'facturas_detalle',   'folio_factura',    'SIA Generar_PDF (detalle)'
UNION ALL SELECT 'facturas_detalle',   'fecha_factura',    'SIA Generar_PDF (detalle)'
UNION ALL SELECT 'facturas_detalle',   'id_item',          'ModImprime conceptos'
UNION ALL SELECT 'facturas_detalle',   'nom_item',         'ModImprime conceptos'
UNION ALL SELECT 'facturas_detalle',   'descripcion_item', 'ModImprime conceptos'
UNION ALL SELECT 'facturas_detalle',   'cantidad',         'ModImprime conceptos'
UNION ALL SELECT 'facturas_detalle',   'precio',           'ModImprime conceptos'
UNION ALL SELECT 'facturas_detalle',   'total',            'ModImprime conceptos'
UNION ALL SELECT 'det_complemento_pagos', 'id_empresa',         'relacionados / REP desde BD'
UNION ALL SELECT 'det_complemento_pagos', 'folio_factura',      'relacionados / REP desde BD'
UNION ALL SELECT 'det_complemento_pagos', 'fecha_factura',      'relacionados / REP desde BD'
UNION ALL SELECT 'det_complemento_pagos', 'uuid',               'relacionados / REP desde BD'
UNION ALL SELECT 'det_complemento_pagos', 'tipo_relacion_cfdi', 'relacionados / REP desde BD'
UNION ALL SELECT 'cat_articulos',      'id_item',          'detalle (JOIN) / ModImprime'
UNION ALL SELECT 'cat_articulos',      'nombre_item',      'detalle (JOIN) / ModImprime'
UNION ALL SELECT 'cat_articulos',      'clave_sat',        'ModImprime'
UNION ALL SELECT 'cat_articulos',      'unidad',           'ModImprime'
UNION ALL SELECT 'cat_articulos',      'unidad_sat',       'ModImprime'
UNION ALL SELECT 'cat_unidades_sat',   'id_unidad',        'nombres SAT (consulta)'
UNION ALL SELECT 'cat_unidades_sat',   'nombre_unidad',    'nombres SAT (consulta)'
UNION ALL SELECT 'cat_productos_sat',  'id_producto',      'nombres SAT (consulta)'
UNION ALL SELECT 'cat_productos_sat',  'nombre_producto',  'nombres SAT (consulta)'
UNION ALL SELECT 'cat_empleados',      'id_empleado',      'vendedor en el PDF'
UNION ALL SELECT 'cat_empleados',      'nombre_empleado',  'vendedor en el PDF'
UNION ALL SELECT 'cat_empresas',       'nif',              'ModImprime / SIA'
UNION ALL SELECT 'cat_empresas',       'nombre',           'ModImprime'
UNION ALL SELECT 'cat_empresas',       'nombre_comercial', 'ModImprime'
UNION ALL SELECT 'cat_empresas',       'calle',            'ModImprime'
UNION ALL SELECT 'cat_empresas',       'colonia',          'ModImprime'
UNION ALL SELECT 'cat_empresas',       'codpos',           'ModImprime'
UNION ALL SELECT 'cat_empresas',       'municipio',        'ModImprime'
UNION ALL SELECT 'cat_empresas',       'estado',           'ModImprime'
UNION ALL SELECT 'cat_empresas',       'email',            'ModImprime'
UNION ALL SELECT 'cat_empresas',       'telefono1',        'ModImprime'
UNION ALL SELECT 'cat_empresas',       'telefono2',        'ModImprime'
UNION ALL SELECT 'cat_empresas',       'loc_expedicion',   'ModImprime'
UNION ALL SELECT 'cat_empresas',       'regimen_fiscal',   'ModImprime'
UNION ALL SELECT 'cat_empresas',       'tipo_empresa',     'ModImprime'
UNION ALL SELECT 'cat_empresas',       'tipo_factura',     'ModImprime'
UNION ALL SELECT 'cat_clientes',       'id_cliente',       'ModImprime'
UNION ALL SELECT 'cat_clientes',       'nombre_cliente',   'ModImprime'
UNION ALL SELECT 'cat_clientes',       'domicilio',        'ModImprime'
UNION ALL SELECT 'cat_clientes',       'colonia',          'ModImprime'
UNION ALL SELECT 'cat_clientes',       'cod_postal',       'ModImprime'
UNION ALL SELECT 'cat_clientes',       'localidad',        'ModImprime'
UNION ALL SELECT 'cat_clientes',       'municipio',        'ModImprime'
UNION ALL SELECT 'cat_clientes',       'estado',           'ModImprime'
UNION ALL SELECT 'cat_clientes',       'pais',             'ModImprime'
UNION ALL SELECT 'cat_codpos',         'id_estado',        'ModImprime'
UNION ALL SELECT 'cat_codpos',         'id_municipio',     'ModImprime'
) r
LEFT JOIN information_schema.COLUMNS c
       ON c.TABLE_SCHEMA = DATABASE()
      AND c.TABLE_NAME   = r.tabla
      AND c.COLUMN_NAME  = r.columna
WHERE c.COLUMN_NAME IS NULL
ORDER BY r.tabla, r.columna;


-- -----------------------------------------------------------------------------
-- PARTE B. Comparar columnas completas entre tu copia y la base del cliente.
--
-- B1. Correr en la base del CLIENTE (MOEL). Copiar la columna "renglon" de
--     todos los resultados (HeidiSQL: seleccionar la columna, Ctrl+C).
-- -----------------------------------------------------------------------------
SELECT CONCAT( '( ''', TABLE_NAME, ''', ''', COLUMN_NAME, ''', ''', COLUMN_TYPE, ''' ),' ) AS renglon
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME IN ( 'facturas_historico', 'facturas_detalle', 'det_complemento_pagos' )
ORDER BY TABLE_NAME, ORDINAL_POSITION;

-- B2. Correr en TU COPIA: pegar los renglones de B1 donde se indica.
DROP TEMPORARY TABLE IF EXISTS tmp_cols_cliente;
CREATE TEMPORARY TABLE tmp_cols_cliente (
   tabla   VARCHAR(64),
   columna VARCHAR(64),
   tipo    VARCHAR(200)
);
INSERT INTO tmp_cols_cliente ( tabla, columna, tipo ) VALUES
-- pegar aqui los renglones de B1 (cada uno termina en coma)
   ( '', '', '' );                     -- <- dejar SIEMPRE este renglon al final
DELETE FROM tmp_cols_cliente WHERE tabla = '';

-- Columnas que estan en tu copia y FALTAN en el cliente
SELECT 'FALTA EN EL CLIENTE' AS diferencia, c.TABLE_NAME AS tabla, c.COLUMN_NAME AS columna, c.COLUMN_TYPE AS tipo_copia, '' AS tipo_cliente
FROM information_schema.COLUMNS c
WHERE c.TABLE_SCHEMA = DATABASE()
  AND c.TABLE_NAME IN ( 'facturas_historico', 'facturas_detalle', 'det_complemento_pagos' )
  AND NOT EXISTS ( SELECT 1 FROM tmp_cols_cliente t
                   WHERE t.tabla = c.TABLE_NAME AND t.columna = c.COLUMN_NAME )
ORDER BY c.TABLE_NAME, c.ORDINAL_POSITION;

-- Columnas que estan en el cliente y no en tu copia
SELECT 'SOLO EN EL CLIENTE' AS diferencia, t.tabla, t.columna, '' AS tipo_copia, t.tipo AS tipo_cliente
FROM tmp_cols_cliente t
WHERE NOT EXISTS ( SELECT 1 FROM information_schema.COLUMNS c
                   WHERE c.TABLE_SCHEMA = DATABASE()
                     AND c.TABLE_NAME = t.tabla AND c.COLUMN_NAME = t.columna )
ORDER BY t.tabla, t.columna;

-- Mismo nombre, distinto tipo
SELECT 'TIPO DISTINTO' AS diferencia, c.TABLE_NAME AS tabla, c.COLUMN_NAME AS columna, c.COLUMN_TYPE AS tipo_copia, t.tipo AS tipo_cliente
FROM information_schema.COLUMNS c
JOIN tmp_cols_cliente t ON t.tabla = c.TABLE_NAME AND t.columna = c.COLUMN_NAME
WHERE c.TABLE_SCHEMA = DATABASE()
  AND c.COLUMN_TYPE <> t.tipo
ORDER BY c.TABLE_NAME, c.ORDINAL_POSITION;
