-- =============================================================================
-- CxC - Columna observaciones en mov_clientes_detalle
--
-- Ejecutar UNA sola vez, SIN usuarios conectados (el ALTER TABLE espera a que
-- nadie tenga transacciones abiertas sobre la tabla).
--   1. Primero en la base de PRUEBAS, despues en PRODUCCION.
--   2. Si se queda esperando, revisar SHOW PROCESSLIST: alguna conexion tiene
--      la tabla ocupada ("Waiting for table metadata lock").
--
-- Se puede ejecutar varias veces: IF NOT EXISTS no la duplica.
-- MariaDB 10.10. No usa caracteres acentuados.
-- =============================================================================

SET SESSION lock_wait_timeout = 30;

ALTER TABLE mov_clientes_detalle
   ADD COLUMN IF NOT EXISTS observaciones VARCHAR(500) NULL;

-- Verificacion: debe salir 1 fila.
SELECT COLUMN_NAME, COLUMN_TYPE, IS_NULLABLE
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME   = 'mov_clientes_detalle'
  AND COLUMN_NAME  = 'observaciones';
