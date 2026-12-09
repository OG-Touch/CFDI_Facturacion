-- =============================================================================
-- AUDITORIA CxC - 24 CARGA INICIAL DE PAGOS PREVIOS A CxC
--
-- Registra como ABONO los pagos que los clientes hicieron ANTES de usar CxC
-- (lista de los contadores, ver 23_exportar_saldos_carga_inicial.sql) y baja
-- el saldo del cargo, con la misma regla que Abonos (ModAbonosCxC.prg):
--   saldo nuevo = saldo - importe; 0 -> LIQUIDADA, si no PARCIAL.
--
-- Diferencias con un abono normal:
--   * origen 'PAGO PREVIO A CXC' y observacion "CARGA INICIAL ... script 24".
--   * NO crea pago en mov_clientes_pagos (id_pago vacio): no aparece como pago
--     pendiente de REP, ni en Generar complemento, ni en Cobranza PPD.
--   * NO genera ni liga complemento. Si la factura ya tiene REP timbrado, sale
--     el aviso en la vista previa (para esas es mejor Abonos + script 22).
--   * Un abono de carga inicial no se cancela desde la pantalla de pagos
--     (no tiene pago): antes del COMMIT, ROLLBACK; despues, pedir script.
--
-- Clave unica por pago: PREVIOCXC|id_cargo|fecha|importe|n. Correr la misma
-- lista otra vez no duplica nada (salen como YA REGISTRADO).
--
-- Seguridad:
--   * @todo_o_nada = 1 (default): si algun renglon tiene ERROR no se aplica
--     NINGUNO. Corregir la lista y volver a correr.
--   * Todo dentro de una transaccion que termina ABIERTA: revisar y ejecutar
--     COMMIT o ROLLBACK a mano.
--
-- MariaDB 5.5 y 10.x (sin CTE ni funciones de ventana; ninguna consulta lee
-- dos veces la misma tabla temporal). Sin acentos.
-- =============================================================================

-- RFC de la empresa. En la COPIA de pruebas (cat_empresas con el RFC cambiado)
-- usar: SET @rfc := 'XIA190128J61';
SET @rfc := 'MOEL950228RS9';
SET @emp := ( SELECT CONVERT( id_empresa USING utf8mb4 ) FROM cat_empresas
              WHERE CONVERT( nif USING utf8mb4 ) = @rfc LIMIT 1 );
SET @todo_o_nada := 1;
SELECT @emp AS empresa, @todo_o_nada AS todo_o_nada;
SELECT COUNT(*) AS empresas_con_ese_rfc,
       IF( COUNT(*) = 1, 'OK', '*** DEBE HABER UNA SOLA EMPRESA CON ESE RFC: REVISAR @rfc. NO CONTINUAR ***' ) AS revision_empresa
FROM cat_empresas WHERE CONVERT( nif USING utf8mb4 ) = @rfc;

-- Fechas mal escritas no deben detener el script: se marcan como ERROR.
-- (solo esta sesion; se restaura al final)
SET @sql_mode_original := @@SESSION.sql_mode;
SET SESSION sql_mode := '';


-- -----------------------------------------------------------------------------
-- LISTA DE PAGOS. Pegar los renglones de la columna S del Excel (script 23),
-- uno por pago, cada uno terminando en coma:
--   ( 'folio', 'fecha_pago', 'forma_pago', importe ),
-- fecha AAAA-MM-DD o DD/MM/AAAA; forma de pago SAT (01, 02, 03, 04, 28...);
-- importe sin comas. Una factura con varios pagos lleva varios renglones.
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c24_lista;
CREATE TEMPORARY TABLE tmp_c24_lista (
   linea     INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
   folio     VARCHAR(40) CHARACTER SET utf8mb4,
   fecha_txt VARCHAR(20) CHARACTER SET utf8mb4,
   forma_txt VARCHAR(10) CHARACTER SET utf8mb4,
   importe   DECIMAL(15,2)
);
INSERT INTO tmp_c24_lista ( folio, fecha_txt, forma_txt, importe ) VALUES
-- ( 'B00046536', '2026-11-20', '03', 2342.80 ),     <- ejemplo, pegar abajo
   ( '', '', '', 0 );                                 -- <- dejar SIEMPRE este renglon al final
DELETE FROM tmp_c24_lista WHERE TRIM( COALESCE( folio, '' ) ) = '';
SELECT COUNT(*) AS pagos_en_la_lista, SUM( importe ) AS importe_lista FROM tmp_c24_lista;


-- -----------------------------------------------------------------------------
-- PASO 1. Vista previa (lectura).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c24;
CREATE TEMPORARY TABLE tmp_c24 AS
SELECT l.linea,
       UPPER( TRIM( l.folio ) ) AS folio,
       l.fecha_txt,
       DATE_ADD( CASE WHEN TRIM( l.fecha_txt ) REGEXP '^[0-9]{4}-[0-9]{1,2}-[0-9]{1,2}$'
                      THEN STR_TO_DATE( TRIM( l.fecha_txt ), '%Y-%m-%d' )
                      WHEN TRIM( l.fecha_txt ) REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$'
                      THEN STR_TO_DATE( TRIM( l.fecha_txt ), '%d/%m/%Y' ) END,
                 INTERVAL 0 DAY ) AS fecha_pago,              -- fecha invalida -> NULL
       TRIM( COALESCE( l.forma_txt, '' ) ) AS forma_txt,
       LPAD( TRIM( COALESCE( l.forma_txt, '' ) ), 2, '0' ) AS forma_pago,
       ROUND( l.importe, 2 ) AS importe,
       ( SELECT COUNT(*) FROM mov_clientes_detalle d
         WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
           AND d.tipo_movimiento = 'CARGO'
           AND COALESCE( d.estatus, '' ) <> 'CANCELADO'
           AND CONVERT( UPPER( TRIM( d.folio_factura ) ) USING utf8mb4 ) = UPPER( TRIM( l.folio ) ) ) AS n_cargos,
       ( SELECT MIN( d.id_fila ) FROM mov_clientes_detalle d
         WHERE CONVERT( d.id_empresa USING utf8mb4 ) = @emp
           AND d.tipo_movimiento = 'CARGO'
           AND COALESCE( d.estatus, '' ) <> 'CANCELADO'
           AND CONVERT( UPPER( TRIM( d.folio_factura ) ) USING utf8mb4 ) = UPPER( TRIM( l.folio ) ) ) AS id_cargo
FROM tmp_c24_lista l;

ALTER TABLE tmp_c24
   ADD COLUMN id_cliente        VARCHAR(10)  NULL,
   ADD COLUMN rfc_cliente       VARCHAR(20)  NULL,
   ADD COLUMN nombre_cliente    VARCHAR(150) NULL,
   ADD COLUMN folio_cargo       VARCHAR(20)  NULL,
   ADD COLUMN uuid              VARCHAR(50)  NULL,
   ADD COLUMN fecha_factura     DATE         NULL,
   ADD COLUMN dias_credito      INT          NULL,
   ADD COLUMN id_vendedor       VARCHAR(20)  NULL,
   ADD COLUMN fecha_vencimiento DATE         NULL,
   ADD COLUMN origen_cargo      VARCHAR(20)  NULL,
   ADD COLUMN saldo_actual      DECIMAL(15,2) NULL,
   ADD COLUMN base_parcialidad  INT          NOT NULL DEFAULT 0,
   ADD COLUMN tiene_rep         INT          NOT NULL DEFAULT 0,
   ADD COLUMN k                 INT          NOT NULL DEFAULT 1,
   ADD COLUMN clave             VARCHAR(100) NULL,
   ADD COLUMN motivo            VARCHAR(150) NOT NULL DEFAULT '',
   ADD COLUMN estado            VARCHAR(20)  NOT NULL DEFAULT '',
   ADD COLUMN acumulado         DECIMAL(15,2) NULL,
   ADD COLUMN saldo_despues     DECIMAL(15,2) NULL,
   ADD COLUMN parcialidad       INT          NULL;

-- Datos del cargo (solo si hay exactamente uno con ese folio)
UPDATE tmp_c24 t
JOIN mov_clientes_detalle d ON d.id_fila = t.id_cargo
SET t.id_cliente        = d.id_cliente,
    t.rfc_cliente       = d.rfc_cliente,
    t.nombre_cliente    = d.nombre_cliente,
    t.folio_cargo       = d.folio_factura,
    t.uuid              = d.uuid,
    t.fecha_factura     = d.fecha_factura,
    t.dias_credito      = d.dias_credito,
    t.id_vendedor       = d.id_vendedor,
    t.fecha_vencimiento = d.fecha_vencimiento,
    t.origen_cargo      = d.origen,
    t.saldo_actual      = d.saldo_documento,
    t.base_parcialidad  = ( SELECT COALESCE( MAX( a.num_parcialidad ), 0 )
                            FROM mov_clientes_detalle a
                            WHERE a.id_empresa = d.id_empresa
                              AND a.id_fila_relacionada = d.id_fila
                              AND a.tipo_movimiento = 'ABONO' )
WHERE t.n_cargos = 1;

-- Factura con REP timbrado hecho fuera de CxC (solo aviso)
UPDATE tmp_c24 t
SET t.tiene_rep = 1
WHERE COALESCE( t.uuid, '' ) <> ''
  AND EXISTS ( SELECT 1 FROM det_complemento_pagos dc
               JOIN facturas_historico r
                 ON CONVERT( r.id_empresa USING utf8mb4 )    = CONVERT( dc.id_empresa USING utf8mb4 )
                AND CONVERT( r.folio_factura USING utf8mb4 ) = CONVERT( dc.folio_factura USING utf8mb4 )
                AND r.fecha_factura = dc.fecha_factura
                AND r.tipo_comprobante = 'P' AND r.estatus = 'T'
               WHERE CONVERT( dc.id_empresa USING utf8mb4 ) = @emp
                 AND CONVERT( dc.uuid USING utf8mb4 ) = CONVERT( t.uuid USING utf8mb4 ) );

-- Numero de repeticion de un mismo pago (mismo cargo, fecha e importe)
DROP TEMPORARY TABLE IF EXISTS tmp_c24_b;
CREATE TEMPORARY TABLE tmp_c24_b AS SELECT linea, id_cargo, fecha_pago, importe FROM tmp_c24;
UPDATE tmp_c24 t
SET t.k = ( SELECT COUNT(*) FROM tmp_c24_b b
            WHERE b.id_cargo = t.id_cargo AND b.fecha_pago <=> t.fecha_pago
              AND b.importe = t.importe AND b.linea <= t.linea )
WHERE t.n_cargos = 1;

UPDATE tmp_c24
SET clave = CONCAT( 'PREVIOCXC|', id_cargo, '|', DATE_FORMAT( fecha_pago, '%Y%m%d' ), '|', importe, '|', k )
WHERE n_cargos = 1 AND fecha_pago IS NOT NULL;

-- Validacion renglon por renglon
UPDATE tmp_c24 t
SET t.motivo =
    CASE WHEN t.n_cargos = 0                       THEN 'NO HAY CARGO ACTIVO CON ESE FOLIO'
         WHEN t.n_cargos > 1                       THEN 'HAY VARIOS CARGOS ACTIVOS CON ESE FOLIO'
         WHEN t.fecha_pago IS NULL                 THEN CONCAT( 'FECHA DE PAGO INVALIDA (', COALESCE( t.fecha_txt, '' ), ')' )
         WHEN EXISTS ( SELECT 1 FROM mov_clientes_detalle d
                       WHERE CONVERT( d.clave_movimiento USING utf8mb4 ) = CONVERT( t.clave USING utf8mb4 ) )
                                                   THEN 'YA REGISTRADO (se omite)'
         WHEN t.fecha_pago > CURDATE()             THEN 'FECHA DE PAGO FUTURA'
         WHEN t.fecha_pago < t.fecha_factura       THEN 'FECHA DE PAGO ANTERIOR A LA FACTURA'
         WHEN t.forma_txt NOT REGEXP '^[0-9]{1,2}$' OR t.forma_pago IN ( '00', '99' )
                                                   THEN CONCAT( 'FORMA DE PAGO INVALIDA (', t.forma_txt, ')' )
         WHEN t.importe IS NULL OR t.importe <= 0  THEN 'IMPORTE INVALIDO'
         WHEN COALESCE( t.saldo_actual, 0 ) <= 0.005 THEN 'LA FACTURA YA NO TIENE SALDO'
         ELSE 'OK' END;
UPDATE tmp_c24
SET estado = CASE WHEN motivo = 'OK' THEN 'APLICAR'
                  WHEN motivo LIKE 'YA REGISTRADO%' THEN 'YA REGISTRADO'
                  ELSE 'ERROR' END;

-- La suma de los pagos de un folio no puede pasar su saldo
DROP TEMPORARY TABLE IF EXISTS tmp_c24_sum;
CREATE TEMPORARY TABLE tmp_c24_sum AS
SELECT id_cargo, SUM( importe ) AS total_aplicar FROM tmp_c24 WHERE estado = 'APLICAR' GROUP BY id_cargo;
UPDATE tmp_c24 t
JOIN tmp_c24_sum s ON s.id_cargo = t.id_cargo
SET t.estado = 'ERROR',
    t.motivo = CONCAT( 'LOS PAGOS DE ESTE FOLIO (', s.total_aplicar, ') SUMAN MAS QUE SU SALDO (', t.saldo_actual, ')' )
WHERE t.estado = 'APLICAR'
  AND s.total_aplicar > t.saldo_actual + 0.01;

-- Saldo despues de cada pago y numero de parcialidad (en el orden de la lista)
DROP TEMPORARY TABLE IF EXISTS tmp_c24_c;
CREATE TEMPORARY TABLE tmp_c24_c AS SELECT linea, id_cargo, importe FROM tmp_c24 WHERE estado = 'APLICAR';
UPDATE tmp_c24 t
SET t.acumulado = ( SELECT SUM( c.importe ) FROM tmp_c24_c c
                    WHERE c.id_cargo = t.id_cargo AND c.linea <= t.linea )
WHERE t.estado = 'APLICAR';
DROP TEMPORARY TABLE IF EXISTS tmp_c24_d;
CREATE TEMPORARY TABLE tmp_c24_d AS SELECT linea, id_cargo FROM tmp_c24 WHERE estado = 'APLICAR';
UPDATE tmp_c24 t
SET t.parcialidad = t.base_parcialidad
                  + ( SELECT COUNT(*) FROM tmp_c24_d c WHERE c.id_cargo = t.id_cargo AND c.linea <= t.linea )
WHERE t.estado = 'APLICAR';
UPDATE tmp_c24
SET saldo_despues = IF( ROUND( saldo_actual - acumulado, 2 ) < 0.01, 0, ROUND( saldo_actual - acumulado, 2 ) )
WHERE estado = 'APLICAR';

-- Decision
SET @errores := ( SELECT COUNT(*) FROM tmp_c24 WHERE estado = 'ERROR' );
SET @aplicar := IF( @todo_o_nada = 1 AND @errores > 0, 0, 1 );

-- Renglon por renglon (exportar si hay que corregir la lista)
SELECT estado, motivo, linea, folio, fecha_pago, forma_pago, importe,
       nombre_cliente, saldo_actual, saldo_despues, parcialidad,
       IF( tiene_rep = 1, 'TIENE REP TIMBRADO: mejor Abonos + script 22', '' ) AS aviso_rep
FROM tmp_c24
ORDER BY FIELD( estado, 'ERROR', 'APLICAR', 'YA REGISTRADO' ), linea;

-- Resumen
SELECT estado, COUNT(*) AS pagos, SUM( importe ) AS importe
FROM tmp_c24 GROUP BY estado;
SELECT COUNT(*) AS facturas_que_quedan_liquidadas
FROM tmp_c24 WHERE estado = 'APLICAR' AND saldo_despues = 0;
SELECT @errores AS renglones_con_error,
       IF( @aplicar = 1, 'SE APLICARA',
           '*** NO SE APLICARA NADA: corregir los renglones con ERROR (o @todo_o_nada := 0) ***' ) AS resultado;


-- -----------------------------------------------------------------------------
-- PASO 2. Registrar abonos y bajar saldos (solo si @aplicar = 1).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c24_fin;
CREATE TEMPORARY TABLE tmp_c24_fin AS
SELECT id_cargo, MAX( saldo_actual ) AS saldo_actual, MIN( saldo_despues ) AS saldo_final, COUNT(*) AS pagos
FROM tmp_c24 WHERE estado = 'APLICAR' AND @aplicar = 1 GROUP BY id_cargo;

START TRANSACTION;

INSERT INTO mov_clientes_detalle
       ( clave_movimiento, id_empresa, id_cliente, rfc_cliente, nombre_cliente, folio_factura, uuid,
         fecha_factura, forma_pago, dias_credito, id_vendedor, fecha_movimiento, tipo_movimiento,
         origen, concepto, fecha_vencimiento, importe_cargo, importe_abono, saldo_documento,
         id_pago, id_fila_relacionada, uuid_relacionado, num_parcialidad, estatus,
         subtotal, descuento, iva, total, observaciones )
SELECT t.clave, @emp, t.id_cliente, t.rfc_cliente, t.nombre_cliente, t.folio_cargo, t.uuid,
       t.fecha_factura, t.forma_pago, t.dias_credito, t.id_vendedor, t.fecha_pago, 'ABONO',
       'PAGO PREVIO A CXC',
       CONCAT( 'PAGO PREVIO A CXC ', IF( t.origen_cargo = 'REMISION', 'REMISION ', 'FACTURA ' ), TRIM( t.folio_cargo ) ),
       t.fecha_vencimiento, 0, t.importe, t.saldo_despues,
       NULL, t.id_cargo, t.uuid, t.parcialidad, IF( t.saldo_despues = 0, 'LIQUIDADA', 'PARCIAL' ),
       0, 0, 0, 0,
       CONCAT( 'CARGA INICIAL ', CURDATE(), ': pago previo a CxC, sin complemento (script 24)' )
FROM tmp_c24 t
WHERE @aplicar = 1
  AND t.estado = 'APLICAR'
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_detalle d
                   WHERE CONVERT( d.clave_movimiento USING utf8mb4 ) = CONVERT( t.clave USING utf8mb4 ) );
SELECT ROW_COUNT() AS abonos_registrados;

UPDATE mov_clientes_detalle d
JOIN tmp_c24_fin f ON f.id_cargo = d.id_fila
SET d.saldo_documento = f.saldo_final,
    d.estatus         = IF( f.saldo_final = 0, 'LIQUIDADA', 'PARCIAL' )
WHERE @aplicar = 1
  AND d.tipo_movimiento = 'CARGO'
  AND ABS( d.saldo_documento - f.saldo_actual ) < 0.005;     -- el saldo no cambio desde la vista previa
SELECT ROW_COUNT() AS cargos_actualizados, ( SELECT COUNT(*) FROM tmp_c24_fin ) AS cargos_esperados;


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
-- PASO 4. Verificacion: las dos primeras deben salir 0 (o todo 0 si no se aplico).
-- -----------------------------------------------------------------------------
-- Cargos de la lista cuyo saldo no cuadra con importe - abonos activos
SELECT COUNT(*) AS cargos_que_no_cuadran
FROM tmp_c24_fin f
JOIN mov_clientes_detalle d ON d.id_fila = f.id_cargo
WHERE ABS( d.importe_cargo
           - ( SELECT COALESCE( SUM( a.importe_abono ), 0 ) FROM mov_clientes_detalle a
               WHERE a.id_empresa = d.id_empresa AND a.id_fila_relacionada = d.id_fila
                 AND a.tipo_movimiento = 'ABONO' AND COALESCE( a.estatus, '' ) <> 'CANCELADO' )
           - d.saldo_documento ) > 0.005;

-- Pagos marcados APLICAR que no quedaron registrados
SELECT COUNT(*) AS pagos_sin_registrar
FROM tmp_c24 t
WHERE @aplicar = 1 AND t.estado = 'APLICAR'
  AND NOT EXISTS ( SELECT 1 FROM mov_clientes_detalle d
                   WHERE CONVERT( d.clave_movimiento USING utf8mb4 ) = CONVERT( t.clave USING utf8mb4 ) );

-- Total cargado por carga inicial (todas las corridas)
SELECT COUNT(*) AS abonos_carga_inicial, SUM( importe_abono ) AS importe
FROM mov_clientes_detalle
WHERE CONVERT( id_empresa USING utf8mb4 ) = @emp
  AND tipo_movimiento = 'ABONO' AND origen = 'PAGO PREVIO A CXC'
  AND COALESCE( estatus, '' ) <> 'CANCELADO';

SET SESSION sql_mode := @sql_mode_original;

-- Revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
