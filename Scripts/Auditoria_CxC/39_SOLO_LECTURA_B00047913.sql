-- 39 SOLO LECTURA: que quedo de la factura B00047913 (timbrada 19-dic 09:51)
-- Base: cfdi_moel950228rs9 en el SERVIDOR de MOEL. No modifica nada.
-- Su renglon de facturas_historico quedo con los datos de la NC B00048125
-- (conserva uuid 542ed121-... y xml_pac de B00047913).

SET @uuid := '542ed121-e6d6-45f1-a244-162b1caef132';

-- 1) Encabezados con esos folios (B00047913 deberia NO salir)
SELECT CONCAT('[', folio_factura, ']') AS folio, fecha_factura, hora_factura, tipo_comprobante,
       estatus, uuid, fecha_timbrado, total, rfc_cliente, id_cliente, metodo_pago, forma_pago
  FROM facturas_historico
 WHERE folio_factura LIKE '%47913%' OR folio_factura LIKE '%48125%';

-- 2) Conceptos de cada folio (los de B00047913 pueden seguir ahi)
SELECT folio_factura, fecha_factura, COUNT(*) AS renglones, SUM(total) AS suma_total
  FROM facturas_detalle
 WHERE folio_factura LIKE '%47913%' OR folio_factura LIKE '%48125%'
 GROUP BY folio_factura, fecha_factura;

-- 3) B00047913 y su UUID en Cuentas por Cobrar
SELECT id_fila, folio_factura, uuid, tipo_movimiento, fecha_movimiento, importe_cargo,
       importe_abono, saldo_documento, estatus, id_pago
  FROM mov_clientes_detalle
 WHERE folio_factura LIKE '%47913%' OR uuid = @uuid OR uuid_relacionado = @uuid;

-- 4) B00047913 o su UUID en documentos relacionados / complementos
SELECT id_unique, folio_factura, fecha_factura, folio_interno, uuid, tipo_relacion_cfdi,
       importe_pago, importe_aplicado_cxc
  FROM det_complemento_pagos
 WHERE folio_factura LIKE '%47913%' OR folio_interno LIKE '%47913%' OR uuid = @uuid;

-- 5) Folios vecinos (B00047910 a B00047916): para ver que solo falta B00047913
SELECT CONCAT('[', folio_factura, ']') AS folio, fecha_factura, hora_factura, tipo_comprobante,
       estatus, uuid, fecha_timbrado, total, rfc_cliente
  FROM facturas_historico
 WHERE folio_factura BETWEEN 'B00047910' AND 'B00047916'
 ORDER BY folio_factura;
