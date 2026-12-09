-- =============================================================================
-- Indices para el browse de facturas (SIA y demas formularios)
--
-- Cada vez que el usuario cambia de factura, TimerCountTimer consulta el
-- detalle (facturas_detalle), los documentos relacionados
-- (det_complemento_pagos) y el cliente (cat_clientes). Sin estos indices cada
-- movimiento recorre la tabla completa (facturas_detalle: ~185 mil partidas).
--
-- det_complemento_pagos (id_empresa, uuid): cancelacion con motivo 01
-- (PedirUUIDSustituto en OreganoCancelar.prg).
--
-- Todas las columnas son VARCHAR o DATE: no llevan prefijo.
-- Usa IF NOT EXISTS: se puede correr mas de una vez.
-- Correr a mano en cada servidor, fuera del horario de trabajo.
-- =============================================================================

CREATE INDEX IF NOT EXISTS idx_empresa_folio_fecha
    ON facturas_detalle ( id_empresa, folio_factura, fecha_factura );

CREATE INDEX IF NOT EXISTS idx_empresa_folio_fecha
    ON det_complemento_pagos ( id_empresa, folio_factura, fecha_factura );

CREATE INDEX IF NOT EXISTS idx_empresa_uuid
    ON det_complemento_pagos ( id_empresa, uuid );

CREATE INDEX IF NOT EXISTS idx_nif
    ON cat_clientes ( nif );

-- Comprobacion: en la columna "key" debe salir idx_empresa_folio_fecha y en
-- "type" ref (antes salia ALL). Cambiar empresa, folio y fecha por una real.
-- EXPLAIN SELECT detalle.*, items.nombre_item
--   FROM facturas_detalle AS detalle
--   LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item
--  WHERE detalle.id_empresa = 'XXXXX'
--    AND detalle.folio_factura = '1234'
--    AND detalle.fecha_factura = '2026-11-20';
