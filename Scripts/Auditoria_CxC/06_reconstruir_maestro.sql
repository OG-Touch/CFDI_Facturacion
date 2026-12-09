-- =============================================================================
-- AUDITORIA CxC - 06 RECONSTRUIR mov_clientes_maestro (revision 6)
--
-- Recalcula cargos, abonos, saldo, saldo vencido, ultima compra y ultimo abono
-- de TODOS los clientes de la empresa desde mov_clientes_detalle, con la misma
-- regla que ActualizarMaestroCxC (ModCxCUtilidades.prg):
--   cargos = suma importe_cargo   de CARGOS con estatus <> 'CANCELADO'
--   abonos = suma importe_abono   de ABONOS con estatus <> 'CANCELADO'
--   saldo  = suma saldo_documento de CARGOS con estatus <> 'CANCELADO'
-- Agrega al maestro los clientes con movimientos que no estan.
-- Clientes del maestro sin movimientos quedan en 0. No cambia RFC, nombre,
-- limite ni dias de credito.
--
-- Este mismo bloque va al final de los scripts 01-12.
-- Repetible. Termina con la transaccion ABIERTA: revisar y ejecutar COMMIT o ROLLBACK.
-- MariaDB 10.10. Sin acentos.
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

-- Antes
SELECT 'ANTES' AS momento, COUNT(*) AS clientes, SUM( cargos ) AS cargos, SUM( abonos ) AS abonos,
       SUM( saldo ) AS saldo, SUM( saldo_vencido ) AS vencido
FROM mov_clientes_maestro WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp;

START TRANSACTION;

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

-- Despues (dentro de la transaccion)
SELECT 'DESPUES' AS momento, COUNT(*) AS clientes, SUM( cargos ) AS cargos, SUM( abonos ) AS abonos,
       SUM( saldo ) AS saldo, SUM( saldo_vencido ) AS vencido
FROM mov_clientes_maestro WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp;

-- Verificacion: debe salir 0
SELECT COUNT(*) AS clientes_que_no_cuadran
FROM mov_clientes_maestro m
JOIN ( SELECT id_empresa, id_cliente,
              SUM( CASE WHEN tipo_movimiento = 'CARGO' AND estatus <> 'CANCELADO' THEN saldo_documento ELSE 0 END ) AS saldo
       FROM mov_clientes_detalle WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
       GROUP BY id_empresa, id_cliente ) t
  ON CONVERT( t.id_empresa USING utf8mb4 ) = CONVERT( m.id_empresa USING utf8mb4 )
 AND CONVERT( t.id_cliente USING utf8mb4 ) = CONVERT( m.id_cliente USING utf8mb4 )
WHERE ABS( COALESCE( m.saldo, 0 ) - COALESCE( t.saldo, 0 ) ) > 0.005;

-- Revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
