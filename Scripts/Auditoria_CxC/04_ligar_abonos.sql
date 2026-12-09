-- =============================================================================
-- AUDITORIA CxC - 04 LIGAR ABONOS CON SU CARGO (revision 4)
--
-- A) Abonos activos sin id_fila_relacionada: se ligan al CARGO del mismo
--    cliente con el mismo uuid (facturas) o, si no tienen uuid, con el mismo
--    folio y sin uuid (remisiones). Regla de AplicarAbono y del script C3.
--    Solo si hay EXACTAMENTE un cargo que coincide; 0 o varios -> revision manual.
--    uuid_relacionado se llena con el uuid del cargo si estaba vacio.
-- B) Abonos ligados a un cargo valido pero con uuid_relacionado distinto al uuid
--    del cargo: se copia el uuid del cargo.
-- Los ligados a un movimiento que no existe, que no es cargo o de otro cliente
-- se listan y NO se tocan.
--
-- Correr ANTES del 05 (el saldo se calcula con esta liga).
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
-- PASO 1A. Abonos sin liga y sus cargos candidatos (lectura).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c04a;
CREATE TEMPORARY TABLE tmp_c04a AS
SELECT a.id_fila AS id_abono, a.id_pago, a.id_cliente, a.folio_factura, a.uuid, a.importe_abono,
       a.uuid_relacionado,
       COUNT( c.id_fila ) AS candidatos,
       MIN( c.id_fila )   AS id_cargo,
       MIN( c.uuid )      AS uuid_cargo,
       GROUP_CONCAT( c.id_fila ORDER BY c.id_fila ) AS cargos_candidatos
FROM mov_clientes_detalle a
LEFT JOIN mov_clientes_detalle c
       ON c.tipo_movimiento = 'CARGO'
      AND c.id_empresa = a.id_empresa
      AND c.id_cliente = a.id_cliente
      AND (    ( COALESCE( a.uuid, '' ) <> '' AND c.uuid = a.uuid )
            OR ( COALESCE( a.uuid, '' ) =  '' AND COALESCE( c.uuid, '' ) = '' AND c.folio_factura = a.folio_factura ) )
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND a.estatus <> 'CANCELADO'
  AND COALESCE( a.id_fila_relacionada, 0 ) = 0
GROUP BY a.id_fila, a.id_pago, a.id_cliente, a.folio_factura, a.uuid, a.importe_abono, a.uuid_relacionado;

SELECT IF( candidatos = 1, 'SE LIGARA', IF( candidatos = 0, 'REVISION: SIN CARGO', 'REVISION: VARIOS CARGOS' ) ) AS accion,
       COUNT(*) AS abonos, SUM( importe_abono ) AS importe
FROM tmp_c04a GROUP BY accion;
SELECT * FROM tmp_c04a ORDER BY candidatos <> 1, id_cliente, id_abono;


-- -----------------------------------------------------------------------------
-- PASO 2A. Ligar los que tienen exactamente un cargo.
-- -----------------------------------------------------------------------------
START TRANSACTION;

UPDATE mov_clientes_detalle a
JOIN tmp_c04a t ON t.id_abono = a.id_fila
SET a.id_fila_relacionada = t.id_cargo,
    a.uuid_relacionado    = IF( COALESCE( a.uuid_relacionado, '' ) = '', t.uuid_cargo, a.uuid_relacionado ),
    a.observaciones       = RIGHT( CONCAT_WS( ' | ', a.observaciones,
                            CONCAT( 'AUDITORIA CxC ', CURDATE(), ': ligado al cargo ', t.id_cargo, ' por script 04' ) ), 500 )
WHERE t.candidatos = 1
  AND a.tipo_movimiento = 'ABONO'
  AND COALESCE( a.id_fila_relacionada, 0 ) = 0;

SELECT ROW_COUNT() AS abonos_ligados;


-- -----------------------------------------------------------------------------
-- PASO 1B / 2B. uuid_relacionado distinto al del cargo (ya con la liga del 2A).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c04b;
CREATE TEMPORARY TABLE tmp_c04b AS
SELECT a.id_fila AS id_abono, a.id_cliente, a.folio_factura, a.uuid_relacionado AS uuid_relacionado_actual,
       c.id_fila AS id_cargo, c.uuid AS uuid_del_cargo
FROM mov_clientes_detalle a
JOIN mov_clientes_detalle c ON c.id_fila = a.id_fila_relacionada
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND a.estatus <> 'CANCELADO'
  AND c.tipo_movimiento = 'CARGO'
  AND c.id_cliente = a.id_cliente
  AND COALESCE( a.uuid_relacionado, '' ) <> COALESCE( c.uuid, '' );

SELECT 'SE CORREGIRA uuid_relacionado' AS accion, COUNT(*) AS abonos FROM tmp_c04b;
SELECT * FROM tmp_c04b ORDER BY id_cliente, id_abono;

UPDATE mov_clientes_detalle a
JOIN tmp_c04b t ON t.id_abono = a.id_fila
SET a.uuid_relacionado = t.uuid_del_cargo
WHERE a.tipo_movimiento = 'ABONO';

SELECT ROW_COUNT() AS uuid_relacionado_corregidos;


-- -----------------------------------------------------------------------------
-- Revision manual (NO se tocan): liga a algo que no existe, no es cargo o es de
-- otro cliente.
-- -----------------------------------------------------------------------------
SELECT a.id_fila AS id_abono, a.id_pago, a.id_cliente, a.folio_factura, a.uuid, a.importe_abono,
       a.id_fila_relacionada, c.tipo_movimiento AS tipo_ligado, c.id_cliente AS cliente_ligado,
       CASE WHEN c.id_fila IS NULL THEN 'id_fila_relacionada NO EXISTE'
            WHEN c.tipo_movimiento <> 'CARGO' THEN 'LIGADO A UN MOVIMIENTO QUE NO ES CARGO'
            ELSE 'CARGO DE OTRO CLIENTE' END AS problema
FROM mov_clientes_detalle a
LEFT JOIN mov_clientes_detalle c ON c.id_fila = a.id_fila_relacionada
WHERE CONVERT( a.id_empresa USING utf8mb4 ) = @emp
  AND a.tipo_movimiento = 'ABONO'
  AND a.estatus <> 'CANCELADO'
  AND COALESCE( a.id_fila_relacionada, 0 ) > 0
  AND ( c.id_fila IS NULL OR c.tipo_movimiento <> 'CARGO' OR c.id_cliente <> a.id_cliente );


-- -----------------------------------------------------------------------------
-- PASO 3. Reconstruir el maestro (la liga no cambia montos; se deja por regla).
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
-- PASO 4. Verificacion: deben salir 0.
-- -----------------------------------------------------------------------------
SELECT COUNT(*) AS seleccionados_aun_sin_liga
FROM mov_clientes_detalle a JOIN tmp_c04a t ON t.id_abono = a.id_fila
WHERE t.candidatos = 1 AND COALESCE( a.id_fila_relacionada, 0 ) = 0;

-- Revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
