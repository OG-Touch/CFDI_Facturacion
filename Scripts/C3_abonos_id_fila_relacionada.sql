-- =============================================================================
-- C3 - Relacionar los ABONOS de pago existentes con su CARGO
--
-- Llena id_fila_relacionada (y uuid_relacionado si esta vacio) en los
-- ABONOS con origen='PAGO' que se grabaron antes del commit 360fe36.
--
-- Regla de enlace (TFormAbonosCxC:AplicarAbono() copia folio_factura y uuid
-- del CARGO al ABONO):
--    mismo id_empresa + id_cliente + folio_factura, tipo_movimiento = 'CARGO'
--    y mismo uuid, tratando NULL y '' como iguales:
--       COALESCE( c.uuid, '' ) = COALESCE( a.uuid, '' )
--    Asi los folios sin UUID (remisiones serie B) se relacionan por folio.
--    Una comparacion directa c.uuid = a.uuid falla con NULL; por eso en la
--    base del cliente los abonos 82 y 103 se relacionaron a mano (82->74,
--    103->78). El script no los vuelve a tocar; el paso 3b los verifica.
--
-- El codigo (AplicarAbono, desde el commit 360fe36) ya relaciona bien los
-- folios sin UUID (probado: abono 212 -> cargo 48). Este script solo corrige
-- los ABONOS grabados antes de ese commit.
--
-- Solo se actualizan los ABONOS que tienen EXACTAMENTE un CARGO que coincide.
-- Los que tienen 0 o mas de 1 se listan para revision manual y no se tocan.
--
-- USO:
--   1. Correr primero en la base de PRUEBAS.
--   2. Ejecutar todo el script. Termina con la transaccion ABIERTA.
--   3. Revisar los resultados del PASO 3 y ejecutar COMMIT o ROLLBACK a mano.
--
-- MariaDB 10.10. No usa caracteres acentuados.
-- =============================================================================

-- Empresa a procesar. NULL = todas las empresas.
SET @empresa := NULL;


-- -----------------------------------------------------------------------------
-- PASO 0. Confirmar que existen las columnas (deben salir 2 filas).
-- -----------------------------------------------------------------------------
SELECT COLUMN_NAME, COLUMN_TYPE, IS_NULLABLE, COLUMN_DEFAULT
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME   = 'mov_clientes_detalle'
  AND COLUMN_NAME IN ( 'id_fila_relacionada', 'uuid_relacionado' );


-- -----------------------------------------------------------------------------
-- PASO 1. Diagnostico (solo lectura).
--
-- Tabla temporal con cada ABONO sin relacion y cuantos CARGOS le coinciden.
-- Se usa tabla temporal porque MariaDB no permite actualizar una tabla
-- leyendo de ella misma en una subconsulta (error 1093).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c3_abonos;

CREATE TEMPORARY TABLE tmp_c3_abonos AS
SELECT a.id_fila          AS id_abono,
       IF( COALESCE( a.uuid, '' ) = '', 'REMISION', 'FACTURA' ) AS tipo_doc,
       a.id_empresa,
       a.id_cliente,
       a.folio_factura,
       a.uuid,
       a.id_pago,
       a.num_parcialidad,
       a.importe_abono,
       a.estatus          AS estatus_abono,
       COUNT( c.id_fila ) AS num_cargos,
       MIN( c.id_fila )   AS id_cargo,
       MIN( COALESCE( c.uuid, '' ) ) AS uuid_cargo,
       MIN( c.estatus )   AS estatus_cargo,
       MIN( c.origen )    AS origen_cargo
FROM mov_clientes_detalle a
LEFT JOIN mov_clientes_detalle c
       ON c.id_empresa      = a.id_empresa
      AND c.id_cliente      = a.id_cliente
      AND c.folio_factura   = a.folio_factura
      AND c.tipo_movimiento = 'CARGO'
      AND COALESCE( c.uuid, '' ) = COALESCE( a.uuid, '' )
WHERE a.tipo_movimiento = 'ABONO'
  AND a.origen          = 'PAGO'
  AND COALESCE( a.id_fila_relacionada, 0 ) = 0
  AND ( @empresa IS NULL OR a.id_empresa = @empresa )
GROUP BY a.id_fila, a.id_empresa, a.id_cliente, a.folio_factura, a.uuid,
         a.id_pago, a.num_parcialidad, a.importe_abono, a.estatus;

-- 1a. Resumen: cuantos ABONOS hay en cada caso, por tipo de documento.
SELECT tipo_doc,
       CASE
          WHEN num_cargos = 1 THEN '1 CARGO  -> se corrige'
          WHEN num_cargos = 0 THEN '0 CARGOS -> revision manual'
          ELSE                     'VARIOS CARGOS -> revision manual'
       END                 AS caso,
       COUNT(*)            AS abonos,
       SUM( importe_abono ) AS importe
FROM tmp_c3_abonos
GROUP BY tipo_doc, caso
ORDER BY tipo_doc, caso;

-- 1b. Detalle de los que NO se van a corregir.
SELECT *
FROM tmp_c3_abonos
WHERE num_cargos <> 1
ORDER BY id_empresa, id_cliente, folio_factura, id_abono;

-- 1c. Los que SI se van a corregir (para revisarlos antes del COMMIT).
SELECT id_abono, tipo_doc, id_empresa, id_cliente, folio_factura, id_pago,
       num_parcialidad, importe_abono, estatus_abono,
       id_cargo, origen_cargo, estatus_cargo
FROM tmp_c3_abonos
WHERE num_cargos = 1
ORDER BY id_empresa, id_cliente, folio_factura, id_abono;


-- -----------------------------------------------------------------------------
-- PASO 2. Correccion dentro de una transaccion.
-- -----------------------------------------------------------------------------
START TRANSACTION;

UPDATE mov_clientes_detalle a
JOIN tmp_c3_abonos t
  ON t.id_abono = a.id_fila
SET a.id_fila_relacionada = t.id_cargo,
    a.uuid_relacionado    = IF( COALESCE( a.uuid_relacionado, '' ) = ''
                                AND t.uuid_cargo <> '',
                                t.uuid_cargo,
                                a.uuid_relacionado )
WHERE t.num_cargos = 1
  AND a.tipo_movimiento = 'ABONO'
  AND a.origen          = 'PAGO'
  AND COALESCE( a.id_fila_relacionada, 0 ) = 0;

-- Debe ser igual al numero de "1 CARGO -> se corrige" del paso 1a.
SELECT ROW_COUNT() AS abonos_actualizados;


-- -----------------------------------------------------------------------------
-- PASO 3. Verificacion (antes del COMMIT).
-- -----------------------------------------------------------------------------

-- 3a. ABONOS de pago que siguen sin relacion.
--     Deben ser solo los del paso 1b.
SELECT a.id_fila, a.id_empresa, a.id_cliente, a.folio_factura, a.uuid,
       a.id_pago, a.importe_abono, a.estatus
FROM mov_clientes_detalle a
WHERE a.tipo_movimiento = 'ABONO'
  AND a.origen          = 'PAGO'
  AND COALESCE( a.id_fila_relacionada, 0 ) = 0
  AND ( @empresa IS NULL OR a.id_empresa = @empresa )
ORDER BY a.id_empresa, a.id_cliente, a.folio_factura, a.id_fila;

-- 3b. Consistencia de TODOS los ABONOS de pago relacionados
--     (los corregidos y los grabados ya con el cambio de C3).
--     Debe salir VACIO: cualquier fila es un enlace a un CARGO que no
--     corresponde (otra empresa, cliente, folio o uuid, o no es CARGO).
SELECT a.id_fila AS id_abono, a.id_empresa, a.id_cliente, a.folio_factura,
       a.uuid, a.id_fila_relacionada,
       c.id_fila AS id_cargo, c.id_empresa AS emp_cargo,
       c.id_cliente AS cli_cargo, c.folio_factura AS folio_cargo,
       c.uuid AS uuid_cargo, c.tipo_movimiento AS tipo_cargo
FROM mov_clientes_detalle a
LEFT JOIN mov_clientes_detalle c
       ON c.id_fila = a.id_fila_relacionada
WHERE a.tipo_movimiento = 'ABONO'
  AND a.origen          = 'PAGO'
  AND COALESCE( a.id_fila_relacionada, 0 ) <> 0
  AND ( @empresa IS NULL OR a.id_empresa = @empresa )
  AND (    c.id_fila IS NULL
        OR c.tipo_movimiento <> 'CARGO'
        OR c.id_empresa      <> a.id_empresa
        OR c.id_cliente      <> a.id_cliente
        OR c.folio_factura   <> a.folio_factura
        OR COALESCE( c.uuid, '' ) <> COALESCE( a.uuid, '' ) );


-- -----------------------------------------------------------------------------
-- PASO 4. Ejecutar A MANO una de las dos lineas:
-- -----------------------------------------------------------------------------
-- COMMIT;
-- ROLLBACK;
