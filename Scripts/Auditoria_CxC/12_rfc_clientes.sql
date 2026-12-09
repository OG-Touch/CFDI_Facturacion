-- =============================================================================
-- AUDITORIA CxC - 12 RFC DE CLIENTES EN CxC (revision 12)
--
-- Clientes con cargos cuyo rfc_cliente en CxC es 'GML...', igual al codigo de
-- cliente o de largo distinto a 12/13. Si cat_clientes tiene para ese
-- id_cliente UN solo RFC valido (12-13 caracteres, no GML, distinto del
-- codigo), se copia a mov_clientes_detalle, mov_clientes_maestro y
-- mov_clientes_pagos. Si no hay RFC valido o hay varios -> revision manual
-- (corregir primero el catalogo de clientes).
-- No cambia montos.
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
-- PASO 1. Lectura.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c12_todos;
CREATE TEMPORARY TABLE tmp_c12_todos AS
SELECT d.id_empresa, d.id_cliente, d.rfc_cliente AS rfc_actual,
       COUNT( DISTINCT d.id_fila ) AS cargos,
       ( SELECT COUNT( DISTINCT UPPER( TRIM( cc.nif ) ) ) FROM cat_clientes cc
         WHERE CONVERT( cc.id_cliente USING utf8mb4 ) = CONVERT( d.id_cliente USING utf8mb4 )
           AND CHAR_LENGTH( TRIM( cc.nif ) ) IN ( 12, 13 )
           AND UPPER( TRIM( cc.nif ) ) NOT LIKE 'GML%'
           AND TRIM( cc.nif ) <> TRIM( cc.id_cliente ) ) AS rfc_validos_en_catalogo,
       ( SELECT MIN( UPPER( TRIM( cc.nif ) ) ) FROM cat_clientes cc
         WHERE CONVERT( cc.id_cliente USING utf8mb4 ) = CONVERT( d.id_cliente USING utf8mb4 )
           AND CHAR_LENGTH( TRIM( cc.nif ) ) IN ( 12, 13 )
           AND UPPER( TRIM( cc.nif ) ) NOT LIKE 'GML%'
           AND TRIM( cc.nif ) <> TRIM( cc.id_cliente ) ) AS rfc_nuevo
FROM mov_clientes_detalle d
WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
  AND d.tipo_movimiento = 'CARGO'
  AND (    UPPER( TRIM( d.rfc_cliente ) ) LIKE 'GML%'
        OR TRIM( d.rfc_cliente ) = TRIM( d.id_cliente )
        OR CHAR_LENGTH( TRIM( d.rfc_cliente ) ) NOT IN ( 12, 13 ) )
GROUP BY d.id_empresa, d.id_cliente, d.rfc_cliente;

DROP TEMPORARY TABLE IF EXISTS tmp_c12;
CREATE TEMPORARY TABLE tmp_c12 AS SELECT * FROM tmp_c12_todos WHERE rfc_validos_en_catalogo = 1;

SELECT 'SE CORREGIRA EL RFC' AS accion, id_cliente, rfc_actual, rfc_nuevo, cargos FROM tmp_c12 ORDER BY id_cliente;
SELECT IF( rfc_validos_en_catalogo = 0, 'REVISION: sin RFC valido en cat_clientes',
                                        'REVISION: varios RFC en cat_clientes' ) AS accion,
       id_cliente, rfc_actual, cargos
FROM tmp_c12_todos WHERE rfc_validos_en_catalogo <> 1 ORDER BY id_cliente;


-- -----------------------------------------------------------------------------
-- PASO 2. Corregir.
-- -----------------------------------------------------------------------------
START TRANSACTION;

UPDATE mov_clientes_detalle d
JOIN tmp_c12 t ON t.id_empresa = d.id_empresa AND t.id_cliente = d.id_cliente AND t.rfc_actual = d.rfc_cliente
SET d.rfc_cliente = t.rfc_nuevo;
SELECT ROW_COUNT() AS movimientos_corregidos;

UPDATE mov_clientes_maestro m
JOIN tmp_c12 t ON CONVERT( t.id_empresa USING utf8mb4 ) = CONVERT( m.id_empresa USING utf8mb4 )
              AND CONVERT( t.id_cliente USING utf8mb4 ) = CONVERT( m.id_cliente USING utf8mb4 )
              AND CONVERT( t.rfc_actual USING utf8mb4 ) = CONVERT( m.rfc_cliente USING utf8mb4 )
SET m.rfc_cliente = t.rfc_nuevo;
SELECT ROW_COUNT() AS maestro_corregido;

UPDATE mov_clientes_pagos p
JOIN tmp_c12 t ON CONVERT( t.id_empresa USING utf8mb4 ) = CONVERT( p.id_empresa USING utf8mb4 )
              AND CONVERT( t.id_cliente USING utf8mb4 ) = CONVERT( p.id_cliente USING utf8mb4 )
              AND CONVERT( t.rfc_actual USING utf8mb4 ) = CONVERT( p.rfc_cliente USING utf8mb4 )
SET p.rfc_cliente = t.rfc_nuevo;
SELECT ROW_COUNT() AS pagos_corregidos;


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
SELECT COUNT(*) AS movimientos_con_rfc_anterior
FROM mov_clientes_detalle d
JOIN tmp_c12 t ON t.id_empresa = d.id_empresa AND t.id_cliente = d.id_cliente AND t.rfc_actual = d.rfc_cliente;

-- Revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
