-- 36 SOLO LECTURA: nota de credito B00048041 (CFDI40108, descuento)
-- Base: cfdi_moel950228rs9 en el SERVIDOR de MOEL. No modifica nada.
-- Compara el descuento del encabezado contra la suma de descuentos de los renglones.

SET @folio := 'B00048041';

-- 1) Encabezado
SELECT folio_factura, fecha_factura, tipo_comprobante, metodo_pago, forma_pago, estatus,
       sumatoria, descuentos, iva, total, isr_retenido, folio_venta, total_venta
  FROM facturas_historico
 WHERE id_empresa = 'MOEL950228RS9' AND folio_factura = @folio;

-- 2) Renglones
SELECT id_item, LEFT(nom_item,40) AS nom_item, cantidad, precio, precio_iva,
       descto1, descuento, subtotal_descuentos, subtotal, subtotal_coniva,
       iva_importe, iva_porciento, total, tipo_iva, rfc_alumno, matricula_alumno
  FROM facturas_detalle
 WHERE id_empresa = 'MOEL950228RS9' AND folio_factura = @folio;

-- 3) Totales de los renglones (lo que deberia tener el encabezado)
SELECT COUNT(*) AS renglones,
       SUM(descuento)            AS suma_descuento,
       SUM(ROUND(descuento,2))   AS suma_descuento_redondeado,
       SUM(subtotal)             AS suma_subtotal,
       SUM(iva_importe)          AS suma_iva,
       SUM(total)                AS suma_total
  FROM facturas_detalle
 WHERE id_empresa = 'MOEL950228RS9' AND folio_factura = @folio;
