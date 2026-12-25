-- 42 SOLO LECTURA: antes de timbrar la NC B00048125 (MOEL, 25-dic-2026)
-- Base: cfdi_moel950228rs9 en el SERVIDOR de MOEL. No modifica nada.
-- Dudas de la pantalla:
--   a) B00048124 tambien es Egreso de TOGV841116247 y tampoco esta timbrada: puede ser
--      la misma NC capturada dos veces (no deben timbrarse las dos).
--   b) B00048125 trae ticket A-66374 con total de ticket 2,351.50, igual al total
--      de B00047913, que quedo sin folio de venta tras la recuperacion (script 41).

-- 1) Encabezados de las tres
SELECT folio_factura, fecha_factura, hora_factura, tipo_comprobante, estatus, uuid,
       id_cliente, rfc_cliente, total, folio_venta, clave_caja, fecha_venta, total_venta
  FROM facturas_historico
 WHERE folio_factura LIKE '%47913%' OR folio_factura LIKE '%48124%' OR folio_factura LIKE '%48125%'
 ORDER BY folio_factura;

-- 2) Conceptos de las dos NC
SELECT *
  FROM facturas_detalle
 WHERE folio_factura LIKE '%48124%' OR folio_factura LIKE '%48125%'
 ORDER BY folio_factura;

-- 3) Documentos relacionados de las dos NC
SELECT *
  FROM det_complemento_pagos
 WHERE folio_factura LIKE '%48124%' OR folio_factura LIKE '%48125%';

-- 4) Otros documentos con el ticket 66374
SELECT folio_factura, fecha_factura, tipo_comprobante, estatus, rfc_cliente, total,
       folio_venta, clave_caja, fecha_venta, total_venta
  FROM facturas_historico
 WHERE folio_venta LIKE '%66374%';
