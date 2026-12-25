-- 40 SOLO LECTURA: datos para recuperar B00047913 y separar la NC B00048125
-- Base: cfdi_moel950228rs9 en el SERVIDOR de MOEL. No modifica nada.
-- Exportar cada resultado a CSV (como las anteriores).

SET @uuid := '542ed121-e6d6-45f1-a244-162b1caef132';

-- 1) Estructura de facturas_historico (columnas y llave primaria)
SHOW CREATE TABLE facturas_historico;

-- 2) XML timbrado de B00047913 (guardado en el renglon que hoy dice B00048125)
SELECT CONVERT(xml_pac USING utf8) AS xml_b00047913
  FROM facturas_historico
 WHERE folio_factura = 'B00048125';

-- 3) Cargo de CxC de B00047913 (cliente, vendedor, dias de credito, vencimiento)
SELECT * FROM mov_clientes_detalle WHERE id_fila = 1577;

-- 4) Cliente de B00047913 en el catalogo
SELECT * FROM cat_clientes WHERE nif = 'FEZA761123F30';

-- 5) Encabezado completo de B00047914 (misma clienta, mismo dia) como modelo de
--    los campos que llena el sistema (trae su XML: el CSV sale grande, no importa)
SELECT * FROM facturas_historico WHERE folio_factura = 'B00047914';
