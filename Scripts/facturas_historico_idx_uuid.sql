-- Indice por UUID en facturas_historico (22/11/2026)
--
-- facturas_historico solo tiene PRIMARY (id_empresa, folio_factura). Las
-- consultas que la buscan o la unen por uuid (cobranza PPD de SIA, CxC,
-- cancelacion, recuperar CFDI) recorren la tabla completa.
--
-- uuid es MEDIUMTEXT: el indice necesita longitud. Un UUID mide 36
-- caracteres, uuid(36) lo cubre completo.

-- 1) Intercalacion de uuid en las dos tablas. mov_clientes_detalle.uuid es
--    varchar(50) utf8mb3_spanish_ci; si facturas_historico es distinta,
--    avisar: el JOIN podria no usar el indice.
SELECT TABLE_NAME, COLUMN_TYPE, CHARACTER_SET_NAME, COLLATION_NAME
  FROM information_schema.COLUMNS
 WHERE TABLE_SCHEMA = DATABASE()
   AND COLUMN_NAME = 'uuid'
   AND TABLE_NAME IN ('facturas_historico','mov_clientes_detalle');

-- 2) Crear el indice (InnoDB lo crea en linea, sin bloquear la tabla).
ALTER TABLE facturas_historico
  ADD INDEX idx_empresa_uuid (id_empresa, uuid(36)),
  ALGORITHM=INPLACE, LOCK=NONE;

-- 3) Comprobar que el JOIN de la cobranza lo usa: en el renglon de h,
--    la columna key debe decir idx_empresa_uuid (no NULL) y type ref.
EXPLAIN
SELECT d.id_fila, h.nom_cliente
  FROM mov_clientes_detalle d
  LEFT JOIN facturas_historico h ON h.id_empresa = d.id_empresa AND h.uuid = d.uuid
 WHERE d.tipo_movimiento = 'CARGO' AND COALESCE(d.uuid,'') <> '';
