-- 43 CORRECCION: quitar el ticket A-66374 de la NC B00048125 (MOEL, 25-dic-2026)
-- Base: cfdi_moel950228rs9 en el SERVIDOR de MOEL.
-- La NC (descuento por pronto pago, captura manual) quedo con folio_venta 66374,
-- caja A y total de ticket 2,351.50 del ultimo ticket visto en la captura.
-- No afecta el timbrado; solo saldria "Ticket A 66374" en el PDF.
-- Solo toca B00048125 si sigue SIN timbrar y con ese ticket.
-- Correr paso por paso. COMMIT manual al final, solo si el PASO 3 sale bien.
-- (El cliente de SQL puede mostrar ROW_COUNT() en 0: revisar con los SELECT.)

-- PASO 1) Como esta ahora (debe salir 1 renglon con folio_venta 66374, caja A, 2351.50)
SELECT folio_factura, tipo_comprobante, estatus, uuid, total,
       folio_venta, clave_caja, fecha_venta, total_venta
  FROM facturas_historico
 WHERE folio_factura LIKE '%48125%';

START TRANSACTION;

-- PASO 2) Limpiar el ticket
UPDATE facturas_historico
   SET folio_venta = NULL, clave_caja = NULL, total_venta = 0
 WHERE folio_factura LIKE '%48125%'
   AND tipo_comprobante = 'E'
   AND estatus = 'P'
   AND ( uuid IS NULL OR uuid = '' )
   AND folio_venta = '66374';

-- PASO 3) Revisar: folio_venta y clave_caja en NULL, total_venta 0, total sigue 3330.12
SELECT folio_factura, tipo_comprobante, estatus, uuid, total,
       folio_venta, clave_caja, fecha_venta, total_venta
  FROM facturas_historico
 WHERE folio_factura LIKE '%48125%';

-- PASO 4) Si el PASO 3 sale bien:   COMMIT;
--         Si algo no cuadra:        ROLLBACK;
