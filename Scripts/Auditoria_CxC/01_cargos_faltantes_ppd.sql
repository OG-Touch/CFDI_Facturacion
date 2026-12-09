-- =============================================================================
-- AUDITORIA CxC - 01 CREAR CARGOS FALTANTES DE FACTURAS PPD (revision 2)
--
-- Crea el CARGO SOLO de las facturas de la LISTA DE FOLIOS (tabla tmp_c01_lista),
-- igual que GenerarCargoCxC (BrwFacturasSIA.prg): clave 'FACTURA|uuid', origen
-- FACTURA, saldo = total, vencimiento = fecha_factura + dias_credito, estatus
-- PENDIENTE.
--
-- CUIDADO: crea cartera. Por eso:
--   * Solo folios de la lista (los que los contadores marcaron como pendientes;
--     ver 21_ppd_sin_cargo_lista.sql). Lista vacia -> no crea nada.
--   * Cada folio debe ser una factura PPD timbrada, vigente y sin cargo. Los que
--     no lo son se listan con el motivo y NO se crean.
--   * NO se crean si tienen solicitud de cancelacion pendiente o no tienen
--     id_cliente.
--   * Si la factura ya tiene un REP timbrado hecho fuera de CxC, el cargo SI se
--     crea por el total (si esta en la lista es porque sigue pendiente), y se
--     marca en la columna aviso_rep: los pagos de ese REP se registran despues en
--     Abonos (SIN generar complemento) y se ligan al REP con el script 22.
--
-- Lista desde el Excel del 21 (resultado 1): los contadores ponen S en la
-- columna N (sigue_pendiente_s_n) y en la columna P esta formula (Excel en
-- espanol), copiada hacia abajo:
--     =SI(N2="S","( '"&A2&"' ),","")
-- Los renglones que salen ( 'B00046001' ), se pegan en la LISTA DE FOLIOS.
--
-- Para una sola factura tambien se puede usar la pantalla: Facturacion SIA,
-- clic derecho -> "Agregar a Cuentas por Cobrar" (mismas reglas).
--
-- Repetible (no crea un cargo que ya exista). Termina con la transaccion ABIERTA.
-- MariaDB 5.5 y 10.x. Sin acentos.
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
-- LISTA DE FOLIOS. Pegar los renglones ( 'folio' ), uno por renglon, ANTES del
-- renglon ( '' ); que cierra la lista (no borrarlo).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c01_lista;
CREATE TEMPORARY TABLE tmp_c01_lista ( folio VARCHAR(40) CHARACTER SET utf8mb4 PRIMARY KEY );
INSERT IGNORE INTO tmp_c01_lista ( folio ) VALUES
-- ( 'B00046001' ),
-- ( 'B00046002' ),
( '' );
DELETE FROM tmp_c01_lista WHERE TRIM( folio ) = '';
UPDATE IGNORE tmp_c01_lista SET folio = TRIM( folio );
SELECT COUNT(*) AS folios_en_la_lista FROM tmp_c01_lista;


-- -----------------------------------------------------------------------------
-- PASO 1. Facturas de la lista (lectura).
-- -----------------------------------------------------------------------------
DROP TEMPORARY TABLE IF EXISTS tmp_c01_todas;
CREATE TEMPORARY TABLE tmp_c01_todas AS
SELECT f.id_empresa, f.id_cliente, f.rfc_cliente, f.nom_cliente, f.folio_factura, f.uuid,
       f.fecha_factura, f.forma_pago, f.dias_credito, f.id_vendedor,
       f.total, f.sumatoria, f.descuentos, f.iva, f.por_cancelar,
       f.estatus, f.tipo_cfdi, f.tipo_comprobante, f.metodo_pago,
       CONCAT( 'FACTURA|', f.uuid ) AS clave,
       ( SELECT COUNT(*) FROM mov_clientes_detalle d
         WHERE d.tipo_movimiento = 'CARGO'
           AND CONVERT( d.id_empresa USING utf8mb4 ) = CONVERT( f.id_empresa USING utf8mb4 )
           AND CONVERT( d.uuid USING utf8mb4 )       = CONVERT( f.uuid USING utf8mb4 ) ) AS cargos_existentes,
       ( SELECT COUNT(*) FROM det_complemento_pagos dc
         JOIN facturas_historico r
           ON CONVERT( r.id_empresa USING utf8mb4 )    = CONVERT( dc.id_empresa USING utf8mb4 )
          AND CONVERT( r.folio_factura USING utf8mb4 ) = CONVERT( dc.folio_factura USING utf8mb4 )
          AND r.fecha_factura = dc.fecha_factura
          AND r.tipo_comprobante = 'P' AND r.estatus = 'T'
         WHERE CONVERT( dc.id_empresa USING utf8mb4 ) = CONVERT( f.id_empresa USING utf8mb4 )
           AND CONVERT( dc.uuid USING utf8mb4 )       = CONVERT( f.uuid USING utf8mb4 ) ) AS en_rep_timbrado
FROM facturas_historico f
JOIN tmp_c01_lista l ON l.folio = CONVERT( TRIM( f.folio_factura ) USING utf8mb4 )
WHERE CONVERT( f.id_empresa USING utf8mb4 ) = @emp;

-- Folios de la lista que no se encontraron en la empresa:
SELECT 'NO EXISTE EN facturas_historico' AS motivo, l.folio
FROM tmp_c01_lista l
WHERE NOT EXISTS ( SELECT 1 FROM tmp_c01_todas t
                   WHERE CONVERT( TRIM( t.folio_factura ) USING utf8mb4 ) = l.folio );

-- Se crean solo estas:
DROP TEMPORARY TABLE IF EXISTS tmp_c01;
CREATE TEMPORARY TABLE tmp_c01 AS
SELECT * FROM tmp_c01_todas
WHERE estatus = 'T'
  AND UPPER( TRIM( tipo_cfdi ) ) = 'NORMAL'
  AND UPPER( TRIM( COALESCE( tipo_comprobante, '' ) ) ) NOT IN ( 'E', 'P' )   -- NC y REP no llevan cargo
  AND UPPER( LEFT( TRIM( metodo_pago ), 3 ) ) = 'PPD'
  AND COALESCE( uuid, '' ) <> ''
  AND cargos_existentes = 0
  AND COALESCE( por_cancelar, 'N' ) <> 'S'
  AND COALESCE( id_cliente, '' ) <> '';

SELECT 'SE CREARAN' AS accion, COUNT(*) AS facturas, SUM( total ) AS importe FROM tmp_c01;
SELECT folio_factura, fecha_factura, uuid, id_cliente, nom_cliente, total, dias_credito,
       IF( en_rep_timbrado > 0, 'TIENE REP: registrar sus pagos en Abonos sin complemento y ligar con el 22', '' ) AS aviso_rep
FROM tmp_c01
ORDER BY fecha_factura, folio_factura;

-- De la lista, NO se crean:
SELECT CASE WHEN estatus <> 'T'                                     THEN CONCAT( 'NO VIGENTE (estatus ', COALESCE( estatus, 'NULL' ), ')' )
            WHEN UPPER( TRIM( tipo_cfdi ) ) <> 'NORMAL'             THEN CONCAT( 'NO ES FACTURA NORMAL (', COALESCE( tipo_cfdi, 'NULL' ), ')' )
            WHEN UPPER( TRIM( COALESCE( tipo_comprobante, '' ) ) ) IN ( 'E', 'P' ) THEN CONCAT( 'ES NOTA DE CREDITO O REP (tipo ', tipo_comprobante, '): NO LLEVA CARGO' )
            WHEN UPPER( LEFT( TRIM( metodo_pago ), 3 ) ) <> 'PPD'   THEN CONCAT( 'NO ES PPD (', COALESCE( metodo_pago, 'NULL' ), ')' )
            WHEN COALESCE( uuid, '' ) = ''                          THEN 'SIN UUID'
            WHEN cargos_existentes > 0                              THEN 'YA TIENE CARGO'
            WHEN COALESCE( por_cancelar, 'N' ) = 'S'                THEN 'CANCELACION PENDIENTE'
            ELSE 'SIN id_cliente' END AS motivo,
       folio_factura, fecha_factura, uuid, id_cliente, nom_cliente, total
FROM tmp_c01_todas t
WHERE NOT EXISTS ( SELECT 1 FROM tmp_c01 c WHERE c.clave = t.clave )
ORDER BY motivo, fecha_factura;


-- -----------------------------------------------------------------------------
-- PASO 2. Crear los cargos.
-- -----------------------------------------------------------------------------
START TRANSACTION;

INSERT INTO mov_clientes_detalle
       ( clave_movimiento, id_empresa, id_cliente, rfc_cliente, nombre_cliente, folio_factura, uuid,
         fecha_factura, forma_pago, dias_credito, id_vendedor, fecha_movimiento, tipo_movimiento,
         origen, concepto, fecha_vencimiento, importe_cargo, importe_abono, saldo_documento,
         subtotal, descuento, iva, total, estatus, observaciones )
SELECT t.clave, t.id_empresa, t.id_cliente, t.rfc_cliente, t.nom_cliente, t.folio_factura, t.uuid,
       t.fecha_factura, t.forma_pago, COALESCE( t.dias_credito, 0 ), t.id_vendedor, t.fecha_factura, 'CARGO',
       'FACTURA', CONCAT( 'FACTURA ', TRIM( t.folio_factura ) ),
       DATE_ADD( t.fecha_factura, INTERVAL COALESCE( t.dias_credito, 0 ) DAY ),
       t.total, 0, t.total,
       t.sumatoria, t.descuentos, t.iva, t.total, 'PENDIENTE',
       CONCAT( 'AUDITORIA CxC ', CURDATE(), ': cargo creado por script 01' )
FROM tmp_c01 t
WHERE NOT EXISTS ( SELECT 1 FROM mov_clientes_detalle d
                   WHERE CONVERT( d.clave_movimiento USING utf8mb4 ) = CONVERT( t.clave USING utf8mb4 ) );

SELECT ROW_COUNT() AS cargos_creados;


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
-- PASO 4. Verificacion: deben salir 0.
-- -----------------------------------------------------------------------------
SELECT COUNT(*) AS facturas_seleccionadas_aun_sin_cargo
FROM tmp_c01 t
WHERE NOT EXISTS ( SELECT 1 FROM mov_clientes_detalle d
                   WHERE CONVERT( d.clave_movimiento USING utf8mb4 ) = CONVERT( t.clave USING utf8mb4 ) );

-- Revisar y ejecutar a mano UNO de los dos:
--   COMMIT;
--   ROLLBACK;
