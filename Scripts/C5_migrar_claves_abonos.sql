-- =============================================================================
-- C5 - Migrar clave_movimiento de los ABONOS de pago al formato nuevo
--
-- Desde C5 la clave de un ABONO de pago es  ABONO|id_pago|id_fila_relacionada
-- (un pago puede abonar a varias facturas y remisiones). Este script corrige
-- los ABONOS grabados antes con la clave anterior.
--
-- Requisito: haber corrido antes C3_abonos_id_fila_relacionada.sql, para que
-- los abonos tengan id_fila_relacionada.
--
-- Solo toca los abonos cuya clave es distinta, asi que se puede correr mas de
-- una vez. Correr a mano en cada servidor; hacer respaldo antes.
-- Probado en copia y ya corrido en produccion.
-- =============================================================================

UPDATE mov_clientes_detalle
   SET clave_movimiento = CONCAT('ABONO|', id_pago, '|', id_fila_relacionada)
 WHERE tipo_movimiento = 'ABONO'
   AND origen = 'PAGO'
   AND id_pago IS NOT NULL
   AND id_fila_relacionada > 0
   AND clave_movimiento <> CONCAT('ABONO|', id_pago, '|', id_fila_relacionada);
