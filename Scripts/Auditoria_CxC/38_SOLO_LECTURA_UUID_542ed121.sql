-- 38 SOLO LECTURA: de que documento es el UUID que tiene B00048125
-- Base: cfdi_moel950228rs9 en el SERVIDOR de MOEL. No modifica nada.
-- B00048125 (NC capturada 24-dic, estatus P) tiene uuid 542ed121-... con
-- fecha_timbrado 19-dic y xml_pac de 7834 bytes: el XML dice de que documento es.

SET @uuid := '542ed121-e6d6-45f1-a244-162b1caef132';

-- 1) Datos del XML timbrado guardado en B00048125 (Serie, Folio, Fecha, Tipo, Total, Receptor)
SELECT CONCAT('[', folio_factura, ']') AS folio_registro,
       SUBSTRING_INDEX( SUBSTRING_INDEX( CONVERT(xml_pac USING latin1), 'Serie="', -1 ), '"', 1 ) AS xml_serie,
       SUBSTRING_INDEX( SUBSTRING_INDEX( CONVERT(xml_pac USING latin1), ' Folio="', -1 ), '"', 1 ) AS xml_folio,
       SUBSTRING_INDEX( SUBSTRING_INDEX( CONVERT(xml_pac USING latin1), ' Fecha="', -1 ), '"', 1 ) AS xml_fecha,
       SUBSTRING_INDEX( SUBSTRING_INDEX( CONVERT(xml_pac USING latin1), 'TipoDeComprobante="', -1 ), '"', 1 ) AS xml_tipo,
       SUBSTRING_INDEX( SUBSTRING_INDEX( CONVERT(xml_pac USING latin1), ' Total="', -1 ), '"', 1 ) AS xml_total,
       SUBSTRING_INDEX( SUBSTRING_INDEX( SUBSTRING_INDEX( CONVERT(xml_pac USING latin1), 'Receptor ', -1 ), 'Rfc="', -1 ), '"', 1 ) AS xml_rfc_receptor
  FROM facturas_historico
 WHERE folio_factura LIKE '%48125%';

-- 2) Ese UUID en Cuentas por Cobrar y en documentos relacionados
SELECT 'mov_clientes_detalle' AS tabla, id_fila AS id, folio_factura AS folio, tipo_movimiento AS tipo,
       fecha_movimiento AS fecha, estatus
  FROM mov_clientes_detalle WHERE uuid = @uuid OR uuid_relacionado = @uuid
UNION ALL
SELECT 'mov_clientes_pagos', id_pago, '', estatus, fecha_pago, estatus
  FROM mov_clientes_pagos WHERE uuid_pago = @uuid
UNION ALL
SELECT 'det_complemento_pagos', id_unique, folio_factura, tipo_relacion_cfdi, fecha_factura, folio_interno
  FROM det_complemento_pagos WHERE uuid = @uuid;

-- 3) Documentos timbrados el 19-dic cerca de las 09:52 (para ver si falta el original)
SELECT CONCAT('[', folio_factura, ']') AS folio, fecha_factura, hora_factura, tipo_comprobante,
       estatus, uuid, fecha_timbrado, total, rfc_cliente
  FROM facturas_historico
 WHERE fecha_timbrado LIKE '2026-12-19T09:%'
 ORDER BY fecha_timbrado;
