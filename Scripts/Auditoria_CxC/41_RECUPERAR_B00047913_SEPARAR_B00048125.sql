-- 41 CAMBIA DATOS: recuperar la factura B00047913 y separar la NC B00048125
-- Base: cfdi_moel950228rs9 en el SERVIDOR de MOEL. Correr con nadie timbrando NC.
--
-- Que paso (24-dic 14:36): la NC B00048125 se grabo sobre el renglon de
-- facturas_historico de la B00047913 (timbrada 19-dic 09:51, UUID 542ed121-...).
-- El renglon conserva uuid, sellos y xml_pac de la B00047913.
--
-- Que hace:
--   A) Copia el renglon a una tabla temporal (la NC), sin UUID, sellos ni XML.
--   B) Al renglon actual le regresa el encabezado de B00047913 (datos del XML,
--      del cargo CxC 1577 y del catalogo de clientes). Sus sellos y XML ya son
--      los de B00047913 y no se tocan.
--   C) Inserta la NC B00048125 como renglon nuevo, estatus P, lista para timbrar.
-- No toca facturas_detalle (los conceptos de las dos estan bien), CxC ni
-- det_complemento_pagos.
--
-- COMO CORRERLO
--   0. Exportar el resultado del PASO 0 (respaldo) como SQL INSERT o CSV.
--   1. Correr del PASO 1 al PASO 4. Cada ROW_COUNT() debe dar 1.
--   2. Revisar el PASO 5. Si todo esta bien: COMMIT;  Si algo no: ROLLBACK;
--   No cerrar la sesion entre el paso 1 y el COMMIT (la tabla temporal y la
--   transaccion se pierden al cerrar; sin COMMIT no queda nada aplicado).

-- PASO 0) RESPALDO: exportar este resultado antes de seguir
SELECT * FROM facturas_historico
 WHERE id_empresa = 'SUC00' AND folio_factura IN ('B00047913', 'B00048125');

-- PASO 1) La NC en una tabla temporal (debe salir 1 renglon)
DROP TEMPORARY TABLE IF EXISTS tmp_nc_b00048125;
CREATE TEMPORARY TABLE tmp_nc_b00048125 AS
SELECT * FROM facturas_historico
 WHERE id_empresa = 'SUC00' AND folio_factura = 'B00048125'
   AND uuid = '542ed121-e6d6-45f1-a244-162b1caef132';
SELECT COUNT(*) AS debe_ser_1 FROM tmp_nc_b00048125;

-- Sin datos de timbrado (eran de B00047913); domicilio del cliente de la NC
-- desde el catalogo (como lo hace la captura).
UPDATE tmp_nc_b00048125
   SET uuid = NULL, fecha_timbrado = NULL, hora_timbrado = NULL, fecha_timbre = NULL,
       cadena_original = NULL, cadena_timbre = NULL, sello_cfdi = NULL, sello_timbre = NULL,
       certificado_cfdi = NULL, certificado_sat = NULL, acuse_sat = NULL, xml_pac = NULL,
       estatus = 'P', vigente = 'S', send_email = 'N';
UPDATE tmp_nc_b00048125 t
  JOIN cat_clientes c ON c.id_empresa = t.id_empresa AND c.id_cliente = t.id_cliente
   SET t.dom_cliente = c.domicilio, t.col_cliente = c.colonia, t.codpos_cliente = c.cod_postal,
       t.loc_cliente = c.localidad, t.mun_cliente = c.municipio, t.edo_cliente = c.estado;

START TRANSACTION;

-- PASO 2) El renglon actual vuelve a ser B00047913 (ROW_COUNT debe ser 1)
UPDATE facturas_historico
   SET serie = 'B', folio_factura = 'B00047913',
       fecha_factura = '2026-12-19', hora_factura = '09:51:35',
       tipo_factura = 'Clientes', tipo_cfdi = 'Normal', tipo_impuesto = '002',
       tipo_consumo = 'No Aplica', factura_deldia = 'No Aplica',
       forma_pago = '99', metodo_pago = 'PPD', fecha_pago = '2026-12-19',
       condiciones_pago = 'CREDITO', forma_pago_tickes = '<Sin Pago>',
       numero_anio = 2026, numero_mes = '12', periocidad = '00',
       dia_credito = 0, id_vendedor = '00013', dias_credito = 30, precio_cliente = '1',
       id_cliente = 'CTE01285', rfc_cliente = 'FEZA761123F30',
       nom_cliente = 'ALEJANDRO FREGOSO ZENTENO',
       dom_cliente = 'CARRETERA ESCOPETAZO-PICHUCALCO KM. 47.8',
       num_ext_cliente = '', num_int_cliente = '', col_cliente = 'BARRIO MORELOS',
       codpos_cliente = '29770', loc_cliente = '', mun_cliente = 'BOCHIL',
       ciudad_cliente = NULL, edo_cliente = 'CHIAPAS', pais_cliente = NULL,
       iva_porciento = 0,
       sumatoria = 2027.16, descto1 = 0, descto2 = 0, descuentos = 0, subtotal_descuento = 0,
       iva = 324.34, subtotal_iva = 0, total = 2351.50,
       isr_retenido = 0, iva_retenido = 0, retener_iva = 0, retener_isr = 0, cargo_extra = 0,
       estatus = 'T', vigente = 'S', notas = '',
       tipo_comprobante = 'I', uso_cfdi = 'G01', regimen_receptor = '612',
       folio_venta = NULL, fecha_venta = '2026-12-19', total_venta = 0, clave_caja = NULL,
       send_email = 'N', capturado_por = NULL, autorizado_por = NULL
 WHERE id_empresa = 'SUC00' AND folio_factura = 'B00048125'
   AND uuid = '542ed121-e6d6-45f1-a244-162b1caef132'
   AND tipo_comprobante = 'E' AND estatus = 'P';
SELECT ROW_COUNT() AS paso2_debe_ser_1;

-- PASO 3) La NC B00048125 en su propio renglon (ROW_COUNT debe ser 1)
INSERT INTO facturas_historico SELECT * FROM tmp_nc_b00048125;
SELECT ROW_COUNT() AS paso3_debe_ser_1;

-- PASO 4) Nada mas debe tener el UUID de B00047913 (debe dar 1)
SELECT COUNT(*) AS paso4_debe_ser_1 FROM facturas_historico
 WHERE uuid = '542ed121-e6d6-45f1-a244-162b1caef132';

-- PASO 5) Revisar como quedan (B00047913: I, T, 2351.50, UUID 542ed121;
--         B00048125: E, P, 3330.12, sin UUID)
SELECT CONCAT('[', folio_factura, ']') AS folio, fecha_factura, hora_factura, tipo_comprobante,
       estatus, uuid, fecha_timbrado, total, rfc_cliente, id_cliente, metodo_pago, forma_pago,
       LENGTH(xml_pac) AS largo_xml_pac
  FROM facturas_historico
 WHERE id_empresa = 'SUC00' AND folio_factura IN ('B00047913', 'B00048125');

-- Si el PASO 5 esta bien:      COMMIT;
-- Si algo no salio como dice:  ROLLBACK;
