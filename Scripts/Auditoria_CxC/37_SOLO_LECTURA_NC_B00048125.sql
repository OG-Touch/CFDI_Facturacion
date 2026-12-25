-- 37 SOLO LECTURA: nota de credito B00048125 no se deja timbrar ("FACTURA TIMBRADA..")
-- Base: cfdi_moel950228rs9 en el SERVIDOR de MOEL. No modifica nada.
-- El mensaje sale cuando facturas_historico.uuid ya tiene valor.
-- Se revisa tambien B00048124 (mismo cliente, misma hora) para comparar.
-- Version 2: sin filtro de id_empresa (una empresa por base); el folio se busca
-- con LIKE por si tiene espacios.

-- 0) Empresa de la base
SELECT id_empresa, proveedor_pac FROM cat_empresas;

-- 1) Encabezado de B00048124 y B00048125: uuid, estatus y si hay XML del PAC
SELECT id_empresa, CONCAT('[', folio_factura, ']') AS folio, fecha_factura, hora_factura,
       tipo_comprobante, estatus, vigente, uuid, fecha_timbrado, total, rfc_cliente,
       LENGTH(xml_pac) AS largo_xml_pac
  FROM facturas_historico
 WHERE folio_factura LIKE '%48124%' OR folio_factura LIKE '%48125%';

-- 2) Otros documentos con el mismo UUID que B00048125 (deberia salir solo ella)
SELECT h.id_empresa, h.folio_factura, h.fecha_factura, h.tipo_comprobante, h.estatus, h.total, h.uuid
  FROM facturas_historico h
 WHERE h.uuid <> ''
   AND h.uuid IN ( SELECT uuid FROM facturas_historico WHERE folio_factura LIKE '%48125%' );

-- 3) Facturas relacionadas a la NC (documentos relacionados)
SELECT *
  FROM det_complemento_pagos
 WHERE folio_factura LIKE '%48125%';
