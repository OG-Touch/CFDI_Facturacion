-- =============================================================================
-- AUDITORIA CxC - 05 RECALCULAR SALDO Y ESTATUS DE CARGOS (revisiones 5 y 5b)
--
-- saldo nuevo  = importe_cargo - suma de ABONOS activos ligados por
--                id_fila_relacionada, sin bajar de 0 ni pasar del importe.
-- estatus nuevo: saldo 0 -> 'LIQUIDADA'; con saldo y estaba LIQUIDADA/vacio ->
--                'PARCIAL' (si tiene abonos) o 'PENDIENTE'; con saldo y estaba
--                PENDIENTE/PARCIAL -> se deja.
-- NO se tocan cargos que tienen abonos activos todavia sin ligar (correr antes el
-- script 04); se listan aparte. Los sobrepagos (abonado > importe) se listan.
--
-- Repetible. Termina con la transaccion ABIERTA. MariaDB 10.10. Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas (cat_empresas con el RFC cambiado)
-- usar: SET @rfc := 'XIA190128J61';
SET @rfc := 'MOEL950228RS9';
SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SELECT @emp AS empresa;
SELECT COUNT(*) AS empresas_con_ese_rfc,
       IF( COUNT(*) = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc. NO CONTINUAR ***' ) AS revision_empresa
FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc;


-- -----------------------------------------------------------------------------
-- PASO 1. Calculo por cargo (lectura).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c05_calc;
CREATE TEMPORARY TABLE tmp_c05_calc AS
SELECT c.id_fila AS id_cargo, c.id_cliente, c.folio_factura, c.uuid, c.estatus,
       c.importe_cargo, c.saldo_documento,
       COALESCE( s.abonado, 0 ) AS abonado,
       GREATEST( 0, LEAST( c.importe_cargo, c.importe_cargo - COALESCE( s.abonado, 0 ) ) ) AS saldo_nuevo,
       ( SELECT COUNT(*) FROM mov_clientes_detalle x
         WHERE x.tipo_movimiento = 'ABONO' AND x.estatus <> 'CANCELADO'
           AND COALESCE( x.id_fila_relacionada, 0 ) = 0
           AND x.id_empresa = c.id_empresa AND x.id_cliente = c.id_cliente
           AND (    ( COALESCE( c.uuid, '' ) <> '' AND x.uuid = c.uuid )
                 OR ( COALESCE( c.uuid, '' ) =  '' AND COALESCE( x.uuid, '' ) = '' AND x.folio_factura = c.folio_factura ) )
       ) AS abonos_sin_liga
FROM mov_clientes_detalle c
LEFT JOIN ( SELECT id_fila_relacionada, SUM( importe_abono ) AS abonado
            FROM mov_clientes_detalle
            WHERE tipo_movimiento = 'ABONO' AND estatus <> 'CANCELADO'
              AND COALESCE( id_fila_relacionada, 0 ) > 0
            GROUP BY id_fila_relacionada ) s
       ON s.id_fila_relacionada = c.id_fila
WHERE CONVERT( c.id_empresa USING utf8mb4 ) = @emp
  AND c.tipo_movimiento = 'CARGO'
  AND c.estatus <> 'CANCELADO';

DROP TEMPORARY TABLE IF EXISTS tmp_c05;
CREATE TEMPORARY TABLE tmp_c05 AS
SELECT k.*,
       CASE WHEN k.saldo_nuevo <= 0.005 THEN 'LIQUIDADA'
            WHEN COALESCE( TRIM( k.estatus ), '' ) IN ( '', 'LIQUIDADA', 'LIQUIDADO' )
                 THEN IF( k.abonado > 0.005, 'PARCIAL', 'PENDIENTE' )
            ELSE k.estatus END AS estatus_nuevo
FROM tmp_c05_calc k
WHERE k.abonos_sin_liga = 0;

DELETE FROM tmp_c05
WHERE ABS( saldo_documento - saldo_nuevo ) <= 0.005
  AND COALESCE( estatus, '' ) = estatus_nuevo;

SELECT 'SE CORREGIRAN' AS accion, COUNT(*) AS cargos,
       SUM( saldo_documento ) AS saldo_actual, SUM( saldo_nuevo ) AS saldo_nuevo FROM tmp_c05;
SELECT id_cargo, id_cliente, folio_factura, uuid, importe_cargo, abonado,
       saldo_documento AS saldo_actual, saldo_nuevo, estatus AS estatus_actual, estatus_nuevo
FROM tmp_c05 ORDER BY ABS( saldo_documento - saldo_nuevo ) DESC;

SELECT 'NO SE TOCAN: abonos sin ligar (correr 04)' AS accion, id_cargo, id_cliente, folio_factura,
       importe_cargo, saldo_documento, abonado, abonos_sin_liga
FROM tmp_c05_calc WHERE abonos_sin_liga > 0;

SELECT 'REVISAR: sobrepago (abonado mayor que el importe)' AS accion, id_cargo, id_cliente, folio_factura,
       importe_cargo, abonado, abonado - importe_cargo AS excedente
FROM tmp_c05_calc WHERE abonado > importe_cargo + 0.005;


-- -----------------------------------------------------------------------------
-- PASO 2. Corregir.
-- -----------------------------------------------------------------------------
START TRANSACTION;

UPDATE mov_clientes_detalle c
JOIN tmp_c05 t ON t.id_cargo = c.id_fila
SET c.observaciones   = RIGHT( CONCAT_WS( ' | ', c.observaciones,
                        CONCAT( 'AUDITORIA CxC ', CURDATE(), ': saldo ', t.saldo_documento, ' -> ', t.saldo_nuevo,
                                ', estatus ', COALESCE( t.estatus, '' ), ' -> ', t.estatus_nuevo, ' (script 05)' ) ), 500 ),
    c.saldo_documento = t.saldo_nuevo,
    c.estatus         = t.estatus_nuevo
WHERE c.tipo_movimiento = 'CARGO'
  AND c.estatus <> 'CANCELADO';

SELECT ROW_COUNT() AS cargos_corregidos;


-- -----------------------------------------------------------------------------
-- PASO 3. Reconstruir el maestro.
-- -----------------------------------------------------------------------------
-- >>> RECONSTRUIR MAESTRO (inicio del bloque) ---------------------------------
INSERT INTO mov_clientes_maestro
       ( id_empresa, id_cliente, rfc_cliente, nombre_cliente, limite_credito, dias_credito,
         cargos, abonos, saldo, saldo_vencido, fecha_actualizacion )
SELECT d.id_empresa, d.id_cliente, MAX( d.rfc_cliente ), MAX( d.nombre_cliente ), 0, 0,
       0, 0, 0, 0, NOW()
FROM mov_clientes_detalle d
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_maestro m
                   WHERE CONVERT( m.id_empresa USING utf8mb4 ) = CONVERT( d.id_empresa USING utf8mb4 )
                     AND CONVERT( m.id_cliente USING utf8mb4 ) = CONVERT( d.id_cliente USING utf8mb4 ) )
GROUP BY d.id_empresa, d.id_cliente;

UPDATE mov_clientes_maestro m
LEFT JOIN ( SELECT id_empresa, id_cliente,
                   SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN importe_cargo   ELSE 0 END ) AS cargos,
                   SUM( CASE WHEN tipo_movimiento = 'ABONO' AND estatus <> 'CANCELADO' THEN importe_abono   ELSE 0 END ) AS abonos,
                   SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN saldo_documento ELSE 0 END ) AS saldo,
                   SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO'
                              AND saldo_documento > 0 AND fecha_vencimiento < CURDATE()
                             THEN saldo_documento ELSE 0 END ) AS saldo_vencido,
                   MAX( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN fecha_factura    END ) AS ultima_compra,
                   MAX( CASE WHEN tipo_movimiento = 'ABONO' AND estatus <> 'CANCELADO' THEN fecha_movimiento END ) AS ultimo_abono
            FROM mov_clientes_detalle
            WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
            GROUP BY id_empresa, id_cliente ) t
       ON CONVERT( t.id_empresa USING utf8mb4 ) = CONVERT( m.id_empresa USING utf8mb4 )
      AND CONVERT( t.id_cliente USING utf8mb4 ) = CONVERT( m.id_cliente USING utf8mb4 )
SET m.cargos              = COALESCE( t.cargos, 0 ),
    m.abonos              = COALESCE( t.abonos, 0 ),
    m.saldo               = COALESCE( t.saldo, 0 ),
    m.saldo_vencido       = COALESCE( t.saldo_vencido, 0 ),
    m.ultima_compra       = t.ultima_compra,
    m.ultimo_abono        = t.ultimo_abono,
    m.fecha_actualizacion = NOW()
WHERE CONVERT( m.id_empresa USING utf8mb4 ) = @emp;
-- <<< RECONSTRUIR MAESTRO (fin del bloque) ------------------------------------


-- -----------------------------------------------------------------------------
-- PASO 4. Verificacion: debe salir 0.
-- -----------------------------------------------------------------------------
SELECT COUNT(*) AS seleccionados_que_aun_no_cuadran
FROM mov_clientes_detalle c JOIN tmp_c05 t ON t.id_cargo = c.id_fila
WHERE ABS( c.saldo_documento - t.saldo_nuevo ) > 0.005;

-- Revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
