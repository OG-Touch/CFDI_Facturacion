/*
 * ModEstructuraBD.prg
 * Cambios de estructura de la base de datos aplicados desde codigo (ver CLAUDE.md).
 *
 * ActualizarEstructuraBD() se llama al entrar al sistema, despues de conectar y
 * antes de abrir pantallas. Cada cambio es un paso numerado; solo se aplican los
 * pasos mayores a la version guardada en version_bd, en orden.
 *
 * Reglas:
 *   - Cada SQL se puede repetir sin error (IF NOT EXISTS). Se ejecutan con
 *     EstructuraEjecutar: compatible con MariaDB 5.5 (servidor de MOEL), que no
 *     tiene ADD COLUMN / CREATE INDEX IF NOT EXISTS (se revisa information_schema).
 *   - Un indice que no se pueda crear se registra y no detiene el paso.
 *   - Solo se agregan columnas, indices y tablas. NUNCA DROP, cambios de tipo
 *     que pierdan datos ni cambios de collation.
 *   - Si un paso falla: se registra en ESTRUCTURA_BD.log, se avisa una vez y no
 *     se marca esa version (ni las siguientes). El sistema sigue.
 *   - GET_LOCK evita que dos equipos lo apliquen a la vez.
 */
#include "Xailer.ch"

// .T. si el servidor es anterior a MariaDB 10.2 (MOEL: 5.5.68). Ver EstructuraEjecutar.
STATIC s_lServidorViejo := .F.

//------------------------------------------------------------------------------
FUNCTION ActualizarEstructuraBD()
   LOCAL oConn := AppData:oMySQLMain
   LOCAL aPasos, aPaso, xLock, nVersion, cError := "", lDisplay, aSQL, cSQL
   LOCAL lLock := .F., nAplicados := 0, oErr, xBase

   EstructuraLog( "=== Inicio. Equipo: " + Left( NetName(), 60 ) )
   IF oConn == NIL
      EstructuraLog( "Sin conexion (AppData:oMySQLMain es NIL). No se aplica nada." )
      EstructuraLog( "=== Fin" )
      RETURN .F.
   ENDIF

   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.

   TRY
      xBase := oConn:QueryValue( "SELECT DATABASE()" )
      EstructuraLog( "Base: " + AllTrim( hb_ValToStr( xBase ) ) )

      // GET_LOCK regresa un numero (1, 0 o NULL): comparar como numero.
      // Antes se comparaba hb_ValToStr( xLock ) == "1", que da "         1" y
      // nunca se cumplia: el modulo salia sin aplicar nada y sin dejar rastro.
      xLock := oConn:QueryValue( "SELECT GET_LOCK('oregano_estructura',30)" )
      lLock := ( EstructuraNum( xLock ) == 1 )
      IF !lLock
         // Otro equipo esta aplicando cambios, o no hay permiso: seguir sin aplicar.
         EstructuraLog( "GET_LOCK no obtenido (valor: " + AllTrim( hb_ValToStr( xLock ) ) + ;
                        IIF( Empty( oConn:cLastError ), "", "; " + AllTrim( oConn:cLastError ) ) + ;
                        "). No se aplica nada." )
      ELSE
         EstructuraLog( "GET_LOCK obtenido" )
         s_lServidorViejo := EstructuraServidorViejo( oConn )
         IF !oConn:Execute( "CREATE TABLE IF NOT EXISTS version_bd (" + ;
                            "version INT NOT NULL PRIMARY KEY, " + ;
                            "descripcion VARCHAR(200) NULL, " + ;
                            "fecha_aplicada DATETIME NULL, " + ;
                            "equipo VARCHAR(60) NULL)" )
            cError := EstructuraError( 0, "CREATE TABLE version_bd", oConn:cLastError )
         ELSE
            nVersion := EstructuraNum( oConn:QueryValue( "SELECT IFNULL(MAX(version),0) FROM version_bd" ) )
            EstructuraLog( "Version encontrada: " + hb_NToS( nVersion ) )

            aPasos := EstructuraPasos()
            FOR EACH aPaso IN aPasos
               IF aPaso[ 1 ] <= nVersion
                  LOOP
               ENDIF
               Wait_On( "Actualizando la base de datos (paso " + hb_NToS( aPaso[ 1 ] ) + "). " + ;
                        "Puede tardar unos minutos, no cierre el sistema..", "Oregano, Software" )
               FOR EACH aSQL IN aPaso[ 3 ]
                  // aSQL: { tabla que debe existir ("" = ninguna), SQL }
                  IF !Empty( aSQL[ 1 ] ) .AND. !EstructuraExisteTabla( aSQL[ 1 ] )
                     EstructuraLog( "Paso " + hb_NToS( aPaso[ 1 ] ) + ": sin tabla " + aSQL[ 1 ] + ", se omite" )
                     LOOP   // tabla de un modulo no instalado: nada que cambiar
                  ENDIF
                  // aSQL[ 2 ]: SQL, o un bloque que recibe la conexion y regresa "" si
                  // todo bien o el texto del error (cambios que dependen de la estructura).
                  IF HB_ISBLOCK( aSQL[ 2 ] )
                     cSQL := Eval( aSQL[ 2 ], oConn )
                     IF !Empty( cSQL )
                        cError := EstructuraError( aPaso[ 1 ], "(revision de tipos)", cSQL )
                        EXIT
                     ENDIF
                     LOOP
                  ENDIF
                  // Compatible con MariaDB 5.5: revisa information_schema en lugar de
                  // IF NOT EXISTS; un indice que falle no detiene el paso.
                  cSQL := EstructuraEjecutar( oConn, aPaso[ 1 ], aSQL[ 2 ] )
                  IF !Empty( cSQL )
                     cError := EstructuraError( aPaso[ 1 ], aSQL[ 2 ], cSQL )
                     EXIT
                  ENDIF
               NEXT
               IF !Empty( cError )
                  EXIT
               ENDIF
               oConn:Execute( oConn:BuildSQLSt( ;
                  "INSERT IGNORE INTO version_bd (version, descripcion, fecha_aplicada, equipo) VALUES (?,?,NOW(),?)", ;
                  aPaso[ 1 ], aPaso[ 2 ], Left( NetName(), 60 ) ) )
               EstructuraLog( "Paso " + hb_NToS( aPaso[ 1 ] ) + " aplicado: " + aPaso[ 2 ] )
               nAplicados++
            NEXT
            IF Empty( cError ) .AND. nAplicados == 0
               EstructuraLog( "Sin pasos pendientes" )
            ENDIF
         ENDIF
      ENDIF
   CATCH oErr
      cError := EstructuraError( -1, "(error inesperado)", ;
                   IIF( HB_ISOBJECT( oErr ), hb_ValToStr( oErr:Description ) + " " + hb_ValToStr( oErr:Operation ), "" ) )
   END TRY

   TRY
      IF lLock
         oConn:QueryValue( "SELECT RELEASE_LOCK('oregano_estructura')" )
      ENDIF
   CATCH
   END TRY

   oConn:lDisplayErrors := lDisplay
   EstructuraLog( "=== Fin" + IIF( Empty( cError ), "", " con error" ) )

   IF !Empty( cError )
      Wait_Off()
      MsgInfo( cError, "Actualización de la base de datos" )
   ENDIF

   RETURN Empty( cError )

//------------------------------------------------------------------------------
// Bitacora: <carpeta del exe>\EMPRESAS\ESTRUCTURA_BD.log (se crea si no existe).
// Nunca debe detener el sistema.
STATIC FUNCTION EstructuraLogArchivo()
   LOCAL cDir := Application:cDirectory + "EMPRESAS"
   IF !hb_DirExists( cDir )
      hb_DirBuild( cDir )
   ENDIF
   RETURN cDir + hb_ps() + "ESTRUCTURA_BD.log"

STATIC FUNCTION EstructuraLog( cTexto )
   LOCAL cArchivo, nH
   TRY
      cArchivo := EstructuraLogArchivo()
      IF hb_FileExists( cArchivo )
         nH := FOpen( cArchivo, 1 )            // FO_WRITE
         IF nH != -1
            FSeek( nH, 0, 2 )                  // FS_END
         ENDIF
      ELSE
         nH := FCreate( cArchivo )
      ENDIF
      IF nH != -1
         FWrite( nH, DToS( Date() ) + " " + Time() + "  " + cTexto + Chr( 13 ) + Chr( 10 ) )
         FClose( nH )
      ENDIF
   CATCH
   END TRY
   RETURN NIL

//------------------------------------------------------------------------------
// Pasos numerados: { version, descripcion, { { tabla_requerida, SQL }, ... } }
// Agregar siempre al final con el numero siguiente; nunca cambiar uno aplicado.
//------------------------------------------------------------------------------
STATIC FUNCTION EstructuraPasos()
   LOCAL aPasos := {}

   AAdd( aPasos, { 1, "Cancelacion pendiente: por_cancelar y datos de la solicitud", { ;
      { "facturas_historico", "ALTER TABLE facturas_historico " + ;
                              "ADD COLUMN IF NOT EXISTS por_cancelar VARCHAR(1) DEFAULT 'N', " + ;
                              "ADD COLUMN IF NOT EXISTS cancel_motivo VARCHAR(2) NULL, " + ;
                              "ADD COLUMN IF NOT EXISTS cancel_folio_sustitucion VARCHAR(40) NULL, " + ;
                              "ADD COLUMN IF NOT EXISTS cancel_fecha_solicitud DATETIME NULL" } } } )

   AAdd( aPasos, { 2, "CxC: observaciones en mov_clientes_detalle", { ;
      { "mov_clientes_detalle", "ALTER TABLE mov_clientes_detalle " + ;
                                "ADD COLUMN IF NOT EXISTS observaciones VARCHAR(500) NULL" } } } )

   AAdd( aPasos, { 3, "Indice id_empresa+uuid en facturas_historico", { ;
      { "facturas_historico", "CREATE INDEX IF NOT EXISTS idx_empresa_uuid " + ;
                              "ON facturas_historico ( id_empresa, uuid(36) )" } } } )

   AAdd( aPasos, { 4, "Indices del browse SIA", { ;
      { "facturas_detalle",      "CREATE INDEX IF NOT EXISTS idx_empresa_folio_fecha " + ;
                                 "ON facturas_detalle ( id_empresa, folio_factura, fecha_factura )" }, ;
      { "det_complemento_pagos", "CREATE INDEX IF NOT EXISTS idx_empresa_folio_fecha " + ;
                                 "ON det_complemento_pagos ( id_empresa, folio_factura, fecha_factura )" }, ;
      { "det_complemento_pagos", "CREATE INDEX IF NOT EXISTS idx_empresa_uuid " + ;
                                 "ON det_complemento_pagos ( id_empresa, uuid )" }, ;
      { "cat_clientes",          "CREATE INDEX IF NOT EXISTS idx_nif ON cat_clientes ( nif )" } } } )

   AAdd( aPasos, { 5, "CxC: abonos ligados al cargo (id_fila_relacionada, uuid_relacionado)", { ;
      { "mov_clientes_detalle", "ALTER TABLE mov_clientes_detalle " + ;
                                "ADD COLUMN IF NOT EXISTS id_fila_relacionada INT NULL, " + ;
                                "ADD COLUMN IF NOT EXISTS uuid_relacionado VARCHAR(50) NULL" }, ;
      { "mov_clientes_detalle", "CREATE INDEX IF NOT EXISTS idx_fila_relacionada " + ;
                                "ON mov_clientes_detalle ( id_fila_relacionada )" }, ;
      { "mov_clientes_detalle", "CREATE INDEX IF NOT EXISTS idx_uuid_relacionado " + ;
                                "ON mov_clientes_detalle ( uuid_relacionado )" } } } )

   AAdd( aPasos, { 6, "CxC: liga de det_complemento_pagos con los pagos", { ;
      { "det_complemento_pagos", "ALTER TABLE det_complemento_pagos " + ;
                                 "ADD COLUMN IF NOT EXISTS id_pago_cxc INT NULL, " + ;
                                 "ADD COLUMN IF NOT EXISTS importe_aplicado_cxc DECIMAL(15,2) NOT NULL DEFAULT 0.00, " + ;
                                 "ADD COLUMN IF NOT EXISTS id_fila_cxc INT NULL" }, ;
      { "det_complemento_pagos", "CREATE INDEX IF NOT EXISTS idx_fila_cxc " + ;
                                 "ON det_complemento_pagos ( id_fila_cxc )" } } } )

   AAdd( aPasos, { 7, "Tipo de relacion CFDI en det_complemento_pagos", { ;
      { "det_complemento_pagos", "ALTER TABLE det_complemento_pagos " + ;
                                 "ADD COLUMN IF NOT EXISTS tipo_relacion_cfdi VARCHAR(2) NULL" } } } )

   AAdd( aPasos, { 8, "Cancelacion pendiente: fecha de la ultima consulta", { ;
      { "facturas_historico", "ALTER TABLE facturas_historico " + ;
                              "ADD COLUMN IF NOT EXISTS cancel_ultima_consulta DATETIME NULL" } } } )

   // Bases donde los pasos 1 y 6 quedaron incompletos (Rozep, 2026-11-24: sin
   // cancel_motivo/folio_sustitucion/fecha_solicitud ni importe_aplicado_cxc/
   // id_fila_cxc). Se repiten (IF NOT EXISTS) y se asegura xml_pac.
   AAdd( aPasos, { 9, "Columnas de cancelacion, CxC y xml_pac en todas las bases", { ;
      { "facturas_historico", "ALTER TABLE facturas_historico " + ;
                              "ADD COLUMN IF NOT EXISTS por_cancelar VARCHAR(1) DEFAULT 'N', " + ;
                              "ADD COLUMN IF NOT EXISTS cancel_motivo VARCHAR(2) NULL, " + ;
                              "ADD COLUMN IF NOT EXISTS cancel_folio_sustitucion VARCHAR(40) NULL, " + ;
                              "ADD COLUMN IF NOT EXISTS cancel_fecha_solicitud DATETIME NULL, " + ;
                              "ADD COLUMN IF NOT EXISTS cancel_ultima_consulta DATETIME NULL, " + ;
                              "ADD COLUMN IF NOT EXISTS xml_pac LONGBLOB NULL" }, ;
      { "facturas_budget",    "ALTER TABLE facturas_budget " + ;
                              "ADD COLUMN IF NOT EXISTS xml_pac LONGBLOB NULL" }, ;
      { "det_complemento_pagos", "ALTER TABLE det_complemento_pagos " + ;
                                 "ADD COLUMN IF NOT EXISTS id_pago_cxc INT NULL, " + ;
                                 "ADD COLUMN IF NOT EXISTS importe_aplicado_cxc DECIMAL(15,2) NOT NULL DEFAULT 0.00, " + ;
                                 "ADD COLUMN IF NOT EXISTS id_fila_cxc INT NULL, " + ;
                                 "ADD COLUMN IF NOT EXISTS tipo_relacion_cfdi VARCHAR(2) NULL" }, ;
      { "det_complemento_pagos", "CREATE INDEX IF NOT EXISTS idx_fila_cxc " + ;
                                 "ON det_complemento_pagos ( id_fila_cxc )" } } } )

   // Columnas que BrwFacturasRozep revisaba con ~27 consultas a information_schema
   // cada vez que se abria la pantalla (en un VPS, unos 4 s). Sin AFTER: si la
   // columna de referencia no existe, el paso fallaria.
   AAdd( aPasos, { 10, "Columnas que revisaba la pantalla de Rozep al abrir", { ;
      { "facturas_historico", "ALTER TABLE facturas_historico " + ;
                              "ADD COLUMN IF NOT EXISTS periocidad VARCHAR(2) DEFAULT NULL COLLATE 'utf8_spanish_ci', " + ;
                              "ADD COLUMN IF NOT EXISTS numero_mes VARCHAR(2) DEFAULT NULL COLLATE 'utf8_spanish_ci', " + ;
                              "ADD COLUMN IF NOT EXISTS numero_anio INT NOT NULL DEFAULT '0', " + ;
                              "ADD COLUMN IF NOT EXISTS forma_pago_tickes VARCHAR(30) DEFAULT '<Sin Pago>' COLLATE 'utf8_spanish_ci', " + ;
                              "ADD COLUMN IF NOT EXISTS comision_tarjeta DECIMAL(13,3) NULL DEFAULT '0', " + ;
                              "ADD COLUMN IF NOT EXISTS regimen_receptor VARCHAR(3) DEFAULT NULL COLLATE 'utf8_spanish_ci'" }, ;
      { "cat_clientes",       "ALTER TABLE cat_clientes " + ;
                              "ADD COLUMN IF NOT EXISTS constancia_fiscal VARCHAR(30) DEFAULT 'Rechazado' COLLATE 'utf8_spanish_ci', " + ;
                              "ADD COLUMN IF NOT EXISTS condicion_pago VARCHAR(30) DEFAULT 'CONTADO' COLLATE 'utf8_spanish_ci', " + ;
                              "ADD COLUMN IF NOT EXISTS forma_pago VARCHAR(4) DEFAULT '' COLLATE 'utf8_spanish_ci', " + ;
                              "ADD COLUMN IF NOT EXISTS ciudad VARCHAR(30) DEFAULT NULL COLLATE 'utf8_spanish_ci', " + ;
                              "ADD COLUMN IF NOT EXISTS regimen_fiscal VARCHAR(3) DEFAULT NULL COLLATE 'utf8_spanish_ci'" }, ;
      { "det_complemento_pagos", "ALTER TABLE det_complemento_pagos " + ;
                                 "ADD COLUMN IF NOT EXISTS tipo_relacion_cfdi VARCHAR(2) NULL, " + ;
                                 "ADD COLUMN IF NOT EXISTS subtotal_pago DECIMAL(13,3) NULL DEFAULT '0.000', " + ;
                                 "ADD COLUMN IF NOT EXISTS iva_pago DECIMAL(13,3) NULL DEFAULT '0.000', " + ;
                                 "ADD COLUMN IF NOT EXISTS fecha_pago DATE NULL, " + ;
                                 "ADD COLUMN IF NOT EXISTS forma_pago VARCHAR(5) DEFAULT '03'" }, ;
      { "cat_empresas",       "ALTER TABLE cat_empresas " + ;
                              "ADD COLUMN IF NOT EXISTS factura_manual VARCHAR(2) DEFAULT 'NO' COLLATE 'utf8_spanish_ci', " + ;
                              "ADD COLUMN IF NOT EXISTS logo_cloud VARCHAR(80) DEFAULT '' COLLATE 'latin1_general_ci'" }, ;
      { "facturas_historico", {| oConn | EstructuraTiposAmpliar( oConn ) } } } } )

   // Browse de facturas: rango de fechas de una empresa ordenado por fecha y folio.
   AAdd( aPasos, { 11, "Indice del browse de facturas por empresa, fecha y folio", { ;
      { "facturas_historico", "CREATE INDEX IF NOT EXISTS idx_empresa_fecha_folio " + ;
                              "ON facturas_historico ( id_empresa, fecha_factura, folio_factura )" } } } )

   // Correo: SMTP propio con libcurl y credenciales cifradas.
   // El modo sigue en cat_empresas.mail_proveedor: GMAIL (OAuth), SMTP (SMTP propio),
   // OREGANO (intermedio por la API HTTPS). smtp_auntenticar se queda con ese nombre
   // (lo leen ~20 pantallas y el ejecutable de FyV); smtp_ssl queda solo por compatibilidad,
   // smtp_seguridad es la que manda: NINGUNA (25), STARTTLS (587) o SSL (465).
   // Las columnas *_cif guardan smtp_password, mail_token y mail_secret_id cifrados;
   // las de texto plano se vacian en un paso aparte, cuando ya nada las lea.
   AAdd( aPasos, { 12, "Correo: SMTP propio, credenciales cifradas y log de envios", { ;
      { "cat_empresas", "ALTER TABLE cat_empresas " + ;
                        "ADD COLUMN IF NOT EXISTS smtp_seguridad VARCHAR(10) NULL, " + ;
                        "ADD COLUMN IF NOT EXISTS smtp_remitente VARCHAR(150) NULL, " + ;
                        "ADD COLUMN IF NOT EXISTS smtp_nombre_mostrar VARCHAR(150) NULL, " + ;
                        "ADD COLUMN IF NOT EXISTS smtp_password_cif TEXT NULL, " + ;
                        "ADD COLUMN IF NOT EXISTS mail_token_cif TEXT NULL, " + ;
                        "ADD COLUMN IF NOT EXISTS mail_secret_cif TEXT NULL" }, ;
      { "", "CREATE TABLE IF NOT EXISTS correo_envios ( " + ;
            "id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT, " + ;
            "id_empresa VARCHAR(5) NOT NULL, " + ;
            "fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, " + ;
            "usuario VARCHAR(30) NULL, " + ;
            "equipo VARCHAR(60) NULL, " + ;
            "tipo_documento VARCHAR(20) NULL, " + ;
            "folio VARCHAR(40) NULL, " + ;
            "destinatarios TEXT NULL, " + ;
            "modo VARCHAR(20) NULL, " + ;
            "servidor VARCHAR(150) NULL, " + ;
            "adjuntos SMALLINT NULL, " + ;
            "bytes_adjuntos INT UNSIGNED NULL, " + ;
            "resultado VARCHAR(5) NOT NULL, " + ;
            "codigo_error VARCHAR(20) NULL, " + ;
            "mensaje TEXT NULL, " + ;
            "segundos DECIMAL(7,2) NULL, " + ;
            "PRIMARY KEY ( id ), " + ;
            "INDEX idx_empresa_fecha ( id_empresa, fecha ), " + ;
            "INDEX idx_empresa_folio ( id_empresa, folio ) " + ;
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_spanish_ci" } } } )

   // Correo: copia cifrada de la clave de Correo Oregano (ver CorreoCifrar en OreganoSMTP.prg).
   AAdd( aPasos, { 13, "Correo: clave de Correo Oregano cifrada", { ;
      { "cat_empresas", "ALTER TABLE cat_empresas " + ;
                        "ADD COLUMN IF NOT EXISTS oregano_mail_key_cif TEXT NULL" } } } )

   // Correo Oregano: oregano_mail_key no la creaba ningun codigo (en produccion se agrego
   // a mano); sin ella el envio y la migracion de credenciales fallan con #1054.
   // Las mail_* las crea MenuCFDI al abrir; aqui solo se aseguran (IF NOT EXISTS).
   AAdd( aPasos, { 14, "Correo: columnas de Correo Oregano y Gmail en todas las bases", { ;
      { "cat_empresas", "ALTER TABLE cat_empresas " + ;
                        "ADD COLUMN IF NOT EXISTS oregano_mail_key VARCHAR(100) NULL, " + ;
                        "ADD COLUMN IF NOT EXISTS mail_proveedor VARCHAR(20) DEFAULT '', " + ;
                        "ADD COLUMN IF NOT EXISTS mail_client_id VARCHAR(255) DEFAULT '', " + ;
                        "ADD COLUMN IF NOT EXISTS mail_secret_id VARCHAR(255) DEFAULT '', " + ;
                        "ADD COLUMN IF NOT EXISTS mail_token TEXT DEFAULT ''" } } } )

   // Configurar correo (paso 4 del correo): servidor y contrasena SMTP de hasta 150
   // caracteres. Solo amplia VARCHAR/CHAR mas cortos; conserva el resto de la columna.
   AAdd( aPasos, { 15, "Correo: smtp_server y smtp_password de 150 caracteres", { ;
      { "cat_empresas", {| oConn | EstructuraVarcharMinimo( oConn, "cat_empresas", ;
                                     { "smtp_server", "smtp_password" }, 150 ) } } } } )

   // La pantalla de SIA revisaba al abrir ~30 columnas en information_schema (y
   // ejecutaba ALTER de cadena_original/cadena_timbre en CADA apertura: comparaba
   // con "text" y la columna es "longtext"). Lo comun ya esta en el paso 10; aqui
   // lo que solo revisaba SIA.
   AAdd( aPasos, { 16, "Tablas y columnas que revisaba la pantalla de SIA al abrir", { ;
      { "", "CREATE TABLE IF NOT EXISTS leyendas_fiscales ( " + ;
            "id_leyenda INT(11) NOT NULL AUTO_INCREMENT, " + ;
            "disposicion VARCHAR(50) NOT NULL COLLATE 'utf8mb3_general_ci', " + ;
            "norma VARCHAR(50) NOT NULL COLLATE 'utf8mb3_general_ci', " + ;
            "leyenda_fiscal TEXT NOT NULL COLLATE 'utf8mb3_general_ci', " + ;
            "PRIMARY KEY (id_leyenda) USING BTREE " + ;
            ") COLLATE=utf8mb3_general_ci ENGINE=InnoDB" }, ;
      { "", "CREATE TABLE IF NOT EXISTS cat_empleados ( " + ;
            "id_empresa VARCHAR(5) NOT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "id_empleado VARCHAR(10) NOT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "nombre_empleado VARCHAR(100) NOT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "calle VARCHAR(100) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "no_interior VARCHAR(10) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "no_exterior VARCHAR(10) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "colonia VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "cod_pos VARCHAR(5) NULL DEFAULT '0' COLLATE 'utf8mb3_spanish_ci', " + ;
            "localidad VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "municipio VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "estado VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "pais VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "zona VARCHAR(20) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "telefono VARCHAR(25) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "celular VARCHAR(25) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "contacto VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "referencia VARCHAR(60) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "plazo_credito INT(11) NULL DEFAULT '0', " + ;
            "descuento INT(11) NULL DEFAULT '0', " + ;
            "limite INT(11) NULL DEFAULT '0', " + ;
            "precio VARCHAR(1) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "email VARCHAR(80) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "ultima_compra DATE NULL DEFAULT NULL, " + ;
            "total_compra INT(11) NULL DEFAULT '0', " + ;
            "ultimo_pedido DATE NULL DEFAULT NULL, " + ;
            "rfc VARCHAR(20) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "curp VARCHAR(30) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci', " + ;
            "comision DECIMAL(15,3) NULL DEFAULT '0.000', " + ;
            "comision_ventas DECIMAL(15,3) NULL DEFAULT '0.000', " + ;
            "haber_mensual DECIMAL(15,3) NULL DEFAULT '0.000', " + ;
            "saldo_actual DECIMAL(15,3) NULL DEFAULT '0.000', " + ;
            "PRIMARY KEY (id_empleado) " + ;
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci ROW_FORMAT=DYNAMIC" }, ;
      { "facturas_historico", "ALTER TABLE facturas_historico " + ;
                              "ADD COLUMN IF NOT EXISTS id_vendedor VARCHAR(10) DEFAULT NULL COLLATE 'utf8_spanish_ci'" }, ;
      { "cat_clientes",       "ALTER TABLE cat_clientes " + ;
                              "ADD COLUMN IF NOT EXISTS bloqueado VARCHAR(2) DEFAULT 'NO' COLLATE 'utf8_spanish_ci'" } } } )

   AAdd( aPasos, { 17, "Articulos: concepto_nc (conceptos de nota de credito)", { ;
      { "cat_articulos", "ALTER TABLE cat_articulos " + ;
                         "ADD COLUMN IF NOT EXISTS concepto_nc VARCHAR(1) DEFAULT 'N'" } } } )

   // NC con varios conceptos: cada renglon de det_complemento_pagos (factura
   // relacionada + importe) lleva su concepto. Una misma factura puede ir en
   // varios renglones con distinto concepto; en el CFDI el UUID va una vez.
   AAdd( aPasos, { 18, "NC: concepto por renglon en det_complemento_pagos", { ;
      { "det_complemento_pagos", "ALTER TABLE det_complemento_pagos " + ;
                                 "ADD COLUMN IF NOT EXISTS id_item_nc VARCHAR(20) DEFAULT NULL, " + ;
                                 "ADD COLUMN IF NOT EXISTS nom_item_nc VARCHAR(250) DEFAULT NULL" } } } )

   // CxC, corte de saldos de MOEL (Scripts/Auditoria_CxC 14 y su reversa) y las
   // opciones "Agregar a Cuentas por Cobrar" / "Liquidar sin complemento":
   // - cxc_bitacora_ajustes: cada movimiento creado o saldo cambiado, con el
   //   valor anterior (para revertir), usuario y observacion.
   // - cxc_historico_sin_rep: facturas PPD anteriores al corte sin cargo en CxC
   //   (solo consulta; "Agregar a Cuentas por Cobrar" toma de aqui el saldo).
   AAdd( aPasos, { 19, "CxC: bitacora de ajustes e historico de facturas sin REP", { ;
      { "", "CREATE TABLE IF NOT EXISTS cxc_bitacora_ajustes ( " + ;
            "id INT NOT NULL AUTO_INCREMENT, " + ;
            "id_empresa VARCHAR(5) NOT NULL, " + ;
            "lote VARCHAR(40) NOT NULL, " + ;
            "fecha DATETIME NULL, " + ;
            "origen VARCHAR(30) NULL, " + ;
            "accion VARCHAR(30) NOT NULL, " + ;
            "id_fila INT NOT NULL, " + ;
            "id_cargo INT NULL, " + ;
            "folio_factura VARCHAR(40) NULL, " + ;
            "uuid VARCHAR(50) NULL, " + ;
            "categoria VARCHAR(40) NULL, " + ;
            "importe DECIMAL(15,2) NULL, " + ;
            "saldo_anterior DECIMAL(15,2) NULL, " + ;
            "estatus_anterior VARCHAR(30) NULL, " + ;
            "saldo_nuevo DECIMAL(15,2) NULL, " + ;
            "estatus_nuevo VARCHAR(30) NULL, " + ;
            "usuario VARCHAR(30) NULL, " + ;
            "observacion VARCHAR(250) NULL, " + ;
            "revertido VARCHAR(1) NOT NULL DEFAULT 'N', " + ;
            "fecha_reversa DATETIME NULL, " + ;
            "usuario_reversa VARCHAR(30) NULL, " + ;
            "PRIMARY KEY ( id ), " + ;
            "KEY idx_lote ( id_empresa, lote ), " + ;
            "KEY idx_fila ( id_fila ), " + ;
            "KEY idx_uuid ( uuid ) )" }, ;
      { "", "CREATE TABLE IF NOT EXISTS cxc_historico_sin_rep ( " + ;
            "id INT NOT NULL AUTO_INCREMENT, " + ;
            "id_empresa VARCHAR(5) NOT NULL, " + ;
            "folio_factura VARCHAR(40) NULL, " + ;
            "uuid VARCHAR(50) NOT NULL, " + ;
            "fecha_factura DATE NULL, " + ;
            "id_cliente VARCHAR(20) NULL, " + ;
            "rfc_cliente VARCHAR(20) NULL, " + ;
            "nom_cliente VARCHAR(250) NULL, " + ;
            "total DECIMAL(15,2) NULL, " + ;
            "pagos_rep DECIMAL(15,2) NULL, " + ;
            "nc_aplicadas DECIMAL(15,2) NULL, " + ;
            "saldo_calculado DECIMAL(15,2) NULL, " + ;
            "parcialidades INT NULL, " + ;
            "fecha_corte DATE NULL, " + ;
            "lote VARCHAR(40) NULL, " + ;
            "fecha_registro DATETIME NULL, " + ;
            "id_cargo_cxc INT NULL, " + ;
            "PRIMARY KEY ( id ), " + ;
            "UNIQUE KEY uk_empresa_uuid ( id_empresa, uuid ), " + ;
            "KEY idx_folio ( id_empresa, folio_factura ) )" } } } )

   // Saldo anterior del REP generado desde CxC (GenerarComplementoPagoCxC):
   //   TOTAL    (por omision): las NC no bajan el saldo del REP; en la primera
   //            parcialidad el saldo anterior es el total de la factura.
   //   MENOS_NC : el saldo anterior ya trae restadas las NC aplicadas antes del
   //            pago (saldo de CxC). Lo confirmo la contadora para MOEL.
   // El UPDATE solo pone MOEL en MENOS_NC si sigue con el valor por omision.
   AAdd( aPasos, { 20, "CxC: criterio del saldo anterior del REP por empresa", { ;
      { "cat_empresas", "ALTER TABLE cat_empresas " + ;
                        "ADD COLUMN IF NOT EXISTS rep_saldo_anterior VARCHAR(10) NOT NULL DEFAULT 'TOTAL'" }, ;
      { "cat_empresas", "UPDATE cat_empresas SET rep_saldo_anterior='MENOS_NC' " + ;
                        "WHERE UPPER(TRIM(nif))='MOEL950228RS9' AND rep_saldo_anterior='TOTAL'" } } } )

   // Remisiones: factura relacionada (la llenara Facturar, etapa 2) e indice por
   // fecha para la lista con filtros (solo carga el periodo).
   AAdd( aPasos, { 21, "Remisiones: factura relacionada e indice por fecha", { ;
      { "remisiones_historico", "ALTER TABLE remisiones_historico " + ;
                                "ADD COLUMN IF NOT EXISTS folio_factura_rel VARCHAR(20) NULL, " + ;
                                "ADD COLUMN IF NOT EXISTS uuid_factura_rel VARCHAR(40) NULL" }, ;
      { "remisiones_historico", "CREATE INDEX IF NOT EXISTS idx_empresa_fecha " + ;
                                "ON remisiones_historico ( id_empresa, fecha_remision )" } } } )

   // REP sustituto (relacion 04): UUID del CFDI que sustituye este documento.
   // Lo llena GenerarComplementoPagoCxC al generar el sustituto; el XML del REP
   // lleva CfdiRelacionados 04 con ese UUID y la cancelacion con motivo 01 lo
   // busca aqui (PedirUUIDSustituto).
   AAdd( aPasos, { 22, "REP sustituto: CFDI que sustituye (relacion 04)", { ;
      { "facturas_historico", "ALTER TABLE facturas_historico " + ;
                              "ADD COLUMN IF NOT EXISTS cfdi_sustituye VARCHAR(40) NULL" } } } )

   // Actualizacion automatica del exe (ModActualizarExe.prg): carpeta del servidor
   // con el exe vigente, p. ej. \\WINSERVER\Oregano. Vacia = no se revisa.
   AAdd( aPasos, { 23, "Actualizacion automatica del sistema: carpeta del servidor", { ;
      { "cat_empresas", "ALTER TABLE cat_empresas " + ;
                        "ADD COLUMN IF NOT EXISTS ruta_actualizacion VARCHAR(250) NULL" } } } )

   // Control de credito (etapa 1) y autorizaciones:
   // - cat_empresas.modo_control_credito: AVISO | BLOQUEO | APAGADO (por omision
   //   APAGADO; MOEL inicia en AVISO). dias_tolerancia_vencido: dias de gracia
   //   antes de contar un cargo como vencido. El limite por cliente es el campo
   //   que ya existe: cat_clientes.limite (0 = sin limite, no se revisa).
   // - capturado_por / autorizado_por en facturas y remisiones (etapa 2: PIN).
   // - bitacora_autorizaciones: cada autorizacion (o intento rechazado).
   AAdd( aPasos, { 24, "Control de credito y bitacora de autorizaciones", { ;
      { "cat_empresas", "ALTER TABLE cat_empresas " + ;
                        "ADD COLUMN IF NOT EXISTS modo_control_credito VARCHAR(10) NOT NULL DEFAULT 'APAGADO', " + ;
                        "ADD COLUMN IF NOT EXISTS dias_tolerancia_vencido INT NOT NULL DEFAULT 0" }, ;
      { "cat_empresas", "UPDATE cat_empresas SET modo_control_credito='AVISO' " + ;
                        "WHERE UPPER(TRIM(nif))='MOEL950228RS9' AND modo_control_credito='APAGADO'" }, ;
      { "remisiones_historico", "ALTER TABLE remisiones_historico " + ;
                                "ADD COLUMN IF NOT EXISTS capturado_por VARCHAR(30) NULL, " + ;
                                "ADD COLUMN IF NOT EXISTS autorizado_por VARCHAR(30) NULL" }, ;
      { "facturas_historico", "ALTER TABLE facturas_historico " + ;
                              "ADD COLUMN IF NOT EXISTS capturado_por VARCHAR(30) NULL, " + ;
                              "ADD COLUMN IF NOT EXISTS autorizado_por VARCHAR(30) NULL" }, ;
      { "", "CREATE TABLE IF NOT EXISTS bitacora_autorizaciones ( " + ;
            "id INT NOT NULL AUTO_INCREMENT, " + ;
            "id_empresa VARCHAR(5) NOT NULL, " + ;
            "fecha DATETIME NULL, " + ;
            "operacion VARCHAR(40) NOT NULL, " + ;
            "resultado VARCHAR(12) NOT NULL, " + ;
            "tipo_documento VARCHAR(20) NULL, " + ;
            "folio VARCHAR(40) NULL, " + ;
            "fecha_documento DATE NULL, " + ;
            "id_cliente VARCHAR(20) NULL, " + ;
            "rfc_cliente VARCHAR(20) NULL, " + ;
            "importe DECIMAL(15,2) NULL, " + ;
            "motivo VARCHAR(500) NULL, " + ;
            "autorizo VARCHAR(30) NULL, " + ;
            "metodo VARCHAR(10) NULL, " + ;
            "equipo VARCHAR(60) NULL, " + ;
            "usuario_windows VARCHAR(60) NULL, " + ;
            "PRIMARY KEY ( id ), " + ;
            "KEY idx_fecha ( id_empresa, fecha ), " + ;
            "KEY idx_folio ( folio ) )" } } } )

   // Facturas que nunca se timbraron, descartadas desde "Facturas no timbradas":
   // no se borran; quedan con estatus 'D' (ocultas por omision en las listas) y
   // con quien, cuando y por que. El detalle de la autorizacion queda en
   // bitacora_autorizaciones (operacion DESCARTAR_FACTURA).
   AAdd( aPasos, { 25, "Facturas no timbradas: datos del descarte", { ;
      { "facturas_historico", "ALTER TABLE facturas_historico " + ;
                              "ADD COLUMN IF NOT EXISTS descarte_fecha DATETIME NULL, " + ;
                              "ADD COLUMN IF NOT EXISTS descarte_usuario VARCHAR(30) NULL, " + ;
                              "ADD COLUMN IF NOT EXISTS descarte_motivo VARCHAR(250) NULL" } } } )

   // Remisiones: ocultar las tarjetas de resumen y el importe a los empleados
   // (pedido de MOEL). SI = ocultos hasta que se autorice "Ver resumen"; NO (por
   // omision) = visibles como siempre. El UPDATE solo pone MOEL en SI si sigue
   // con el valor por omision.
   AAdd( aPasos, { 26, "Remisiones: ocultar resumen por empresa", { ;
      { "cat_empresas", "ALTER TABLE cat_empresas " + ;
                        "ADD COLUMN IF NOT EXISTS ocultar_resumen_remisiones VARCHAR(2) NOT NULL DEFAULT 'NO'" }, ;
      { "cat_empresas", "UPDATE cat_empresas SET ocultar_resumen_remisiones='SI' " + ;
                        "WHERE UPPER(TRIM(nif))='MOEL950228RS9' AND ocultar_resumen_remisiones='NO'" } } } )

   // Remisiones: el resumen oculto pasa a ser lo normal en todas las empresas
   // (decision del 2026-12-09). La empresa que lo quiera a la vista se cambia a
   // 'NO' a mano. Solo cambia el valor por omision y lo que estaba en 'NO' al
   // aplicar el paso (una vez; version_bd evita repetirlo).
   AAdd( aPasos, { 27, "Remisiones: resumen oculto por omision", { ;
      { "cat_empresas", "ALTER TABLE cat_empresas ALTER COLUMN ocultar_resumen_remisiones SET DEFAULT 'SI'" }, ;
      { "cat_empresas", "UPDATE cat_empresas SET ocultar_resumen_remisiones='SI' WHERE ocultar_resumen_remisiones='NO'" } } } )

   // Paso 28: bitacora de correo. El paso 12 la creaba con DATETIME DEFAULT
   // CURRENT_TIMESTAMP y utf8mb3, que MariaDB 5.5 (MOEL) no acepta. Si ya existe
   // no hace nada; la fecha la pone el INSERT (NOW()).
   AAdd( aPasos, { 28, "Bitacora de correo (compatible con MariaDB 5.5)", { ;
      { "", "CREATE TABLE IF NOT EXISTS correo_envios ( " + ;
            "id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT, " + ;
            "id_empresa VARCHAR(5) NOT NULL, " + ;
            "fecha DATETIME NULL, " + ;
            "usuario VARCHAR(30) NULL, " + ;
            "equipo VARCHAR(60) NULL, " + ;
            "tipo_documento VARCHAR(20) NULL, " + ;
            "folio VARCHAR(40) NULL, " + ;
            "destinatarios TEXT NULL, " + ;
            "modo VARCHAR(20) NULL, " + ;
            "servidor VARCHAR(150) NULL, " + ;
            "adjuntos SMALLINT NULL, " + ;
            "bytes_adjuntos INT UNSIGNED NULL, " + ;
            "resultado VARCHAR(5) NOT NULL, " + ;
            "codigo_error VARCHAR(20) NULL, " + ;
            "mensaje TEXT NULL, " + ;
            "segundos DECIMAL(7,2) NULL, " + ;
            "PRIMARY KEY ( id ), " + ;
            "INDEX idx_empresa_fecha ( id_empresa, fecha ), " + ;
            "INDEX idx_empresa_folio ( id_empresa, folio ) " + ;
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci" } } } )

   // Paso 29: columnas de impuestos del documento relacionado en det_complemento_pagos.
   // Bases viejas (SIA SUC03, 2026-12-11) no tienen subtotal_iva: Facturas SIA fallaba
   // al leer los documentos relacionados del REP (TimerCount). Mismo tipo que en MOEL.
   AAdd( aPasos, { 29, "REP: columnas de impuestos en det_complemento_pagos", { ;
      { "det_complemento_pagos", "ALTER TABLE det_complemento_pagos " + ;
                                 "ADD COLUMN IF NOT EXISTS iva_pago DECIMAL(13,3) DEFAULT 0.000, " + ;
                                 "ADD COLUMN IF NOT EXISTS iva_porciento DECIMAL(13,3) DEFAULT 0.000, " + ;
                                 "ADD COLUMN IF NOT EXISTS iva_retenido DECIMAL(13,3) DEFAULT 0.000, " + ;
                                 "ADD COLUMN IF NOT EXISTS isr_porciento DECIMAL(13,3) DEFAULT 0.000, " + ;
                                 "ADD COLUMN IF NOT EXISTS isr_retenido DECIMAL(13,3) DEFAULT 0.000, " + ;
                                 "ADD COLUMN IF NOT EXISTS subtotal_iva DECIMAL(13,3) DEFAULT 0.000, " + ;
                                 "ADD COLUMN IF NOT EXISTS subtotal_isr DECIMAL(13,3) DEFAULT 0.000, " + ;
                                 "ADD COLUMN IF NOT EXISTS subtotal_pago DECIMAL(13,3) DEFAULT 0.000" } } } )

   // Paso 30: usuarios con PIN y rol (control de credito, etapa 2). Una fila por
   // usuario de la empresa. El PIN se guarda como SHA-256 de sal + PIN (nunca el PIN).
   // rol: ADMINISTRADOR | ENCARGADO | CONTADORA | VENDEDOR. id_vendedor liga al
   // vendedor de cat_clientes/remisiones (el VENDEDOR solo ve lo suyo).
   // Nombre usuarios_cfdi: la tabla usuarios ya existe en las bases de OG.
   AAdd( aPasos, { 30, "Usuarios con PIN y rol", { ;
      { "", "CREATE TABLE IF NOT EXISTS usuarios_cfdi ( " + ;
            "id INT UNSIGNED NOT NULL AUTO_INCREMENT, " + ;
            "id_empresa VARCHAR(5) NOT NULL, " + ;
            "usuario VARCHAR(30) NOT NULL, " + ;
            "nombre VARCHAR(80) NULL, " + ;
            "rol VARCHAR(15) NOT NULL DEFAULT 'VENDEDOR', " + ;
            "id_vendedor VARCHAR(10) NULL, " + ;
            "pin_hash VARCHAR(64) NOT NULL, " + ;
            "pin_sal VARCHAR(32) NOT NULL, " + ;
            "activo VARCHAR(2) NOT NULL DEFAULT 'SI', " + ;
            "fecha_alta DATETIME NULL, " + ;
            "alta_por VARCHAR(30) NULL, " + ;
            "fecha_cambio DATETIME NULL, " + ;
            "cambio_por VARCHAR(30) NULL, " + ;
            "PRIMARY KEY ( id ), " + ;
            "UNIQUE KEY uk_empresa_usuario ( id_empresa, usuario ) " + ;
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci" } } } )

   // Saldo a favor del cliente (anticipos y pagos de mas). Tabla propia para no
   // mezclarlo con mov_clientes_detalle: el saldo del cliente se calcula con los
   // CARGOS y el REP con los abonos del pago; el excedente no entra en ninguno.
   // origen: PAGO_EXCEDENTE (diferencia de Registrar pago) o ANTICIPO.
   // estatus: ACTIVO (con disponible), APLICADO (disponible 0) o CANCELADO.
   // Cada aplicacion a una factura queda en cxc_saldo_favor_aplicacion con el
   // abono que genero en mov_clientes_detalle (id_abono).
   AAdd( aPasos, { 31, "CxC: saldo a favor del cliente y sus aplicaciones", { ;
      { "", "CREATE TABLE IF NOT EXISTS cxc_saldo_favor ( " + ;
            "id_saldo INT UNSIGNED NOT NULL AUTO_INCREMENT, " + ;
            "id_empresa VARCHAR(5) NOT NULL, " + ;
            "id_cliente VARCHAR(20) NOT NULL, " + ;
            "rfc_cliente VARCHAR(20) NULL, " + ;
            "nombre_cliente VARCHAR(250) NULL, " + ;
            "fecha DATE NOT NULL, " + ;
            "origen VARCHAR(20) NOT NULL, " + ;
            "id_pago INT NULL, " + ;
            "forma_pago VARCHAR(5) NULL, " + ;
            "referencia VARCHAR(100) NULL, " + ;
            "importe DECIMAL(15,2) NOT NULL DEFAULT 0, " + ;
            "disponible DECIMAL(15,2) NOT NULL DEFAULT 0, " + ;
            "estatus VARCHAR(12) NOT NULL DEFAULT 'ACTIVO', " + ;
            "uuid_anticipo VARCHAR(40) NULL, " + ;
            "folio_anticipo VARCHAR(20) NULL, " + ;
            "observacion VARCHAR(250) NULL, " + ;
            "capturado_por VARCHAR(30) NULL, " + ;
            "fecha_alta DATETIME NULL, " + ;
            "cancelado_por VARCHAR(30) NULL, " + ;
            "fecha_cancelacion DATETIME NULL, " + ;
            "motivo_cancelacion VARCHAR(250) NULL, " + ;
            "PRIMARY KEY ( id_saldo ), " + ;
            "KEY idx_cliente ( id_empresa, id_cliente, estatus ), " + ;
            "KEY idx_pago ( id_empresa, id_pago ) " + ;
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci" }, ;
      { "", "CREATE TABLE IF NOT EXISTS cxc_saldo_favor_aplicacion ( " + ;
            "id_aplicacion INT UNSIGNED NOT NULL AUTO_INCREMENT, " + ;
            "id_empresa VARCHAR(5) NOT NULL, " + ;
            "id_saldo INT UNSIGNED NOT NULL, " + ;
            "id_fila_cargo INT NOT NULL, " + ;
            "folio_documento VARCHAR(20) NULL, " + ;
            "importe DECIMAL(15,2) NOT NULL DEFAULT 0, " + ;
            "fecha DATE NOT NULL, " + ;
            "id_abono INT NULL, " + ;
            "uuid_nc VARCHAR(40) NULL, " + ;
            "folio_nc VARCHAR(20) NULL, " + ;
            "estatus VARCHAR(12) NOT NULL DEFAULT 'ACTIVO', " + ;
            "aplicado_por VARCHAR(30) NULL, " + ;
            "fecha_alta DATETIME NULL, " + ;
            "PRIMARY KEY ( id_aplicacion ), " + ;
            "KEY idx_saldo ( id_empresa, id_saldo ), " + ;
            "KEY idx_cargo ( id_empresa, id_fila_cargo ) " + ;
            ") ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci" } } } )

   // Uso de CFDI S01 "Sin efectos fiscales" (publico en general, CFDI 4.0). Sin
   // ella en el catalogo, imprimir en rollo en OG daba error 1081 (29-dic). Solo
   // agrega el renglon si falta; las demas columnas se copian de la G03.
   AAdd( aPasos, { 32, "Catalogo de uso de CFDI: S01 Sin efectos fiscales", { ;
      { "cat_usocfdi_sat", {| oConn | EstructuraUsoCFDIS01( oConn ) } } } } )
   RETURN aPasos

//------------------------------------------------------------------------------
//------------------------------------------------------------------------------
// COMPATIBILIDAD CON MariaDB 5.5 (servidor de MOEL: 5.5.68, CentOS 7).
// 5.5 no tiene ADD COLUMN IF NOT EXISTS ni CREATE INDEX IF NOT EXISTS, no
// acepta DATETIME DEFAULT CURRENT_TIMESTAMP, TEXT con DEFAULT ni el nombre
// utf8mb3. Los pasos se siguen escribiendo igual; aqui se ejecutan asi:
//   - ADD COLUMN IF NOT EXISTS: se revisa cada columna en information_schema
//     y las que faltan se agregan en UN solo ALTER TABLE (en 5.5 cada ALTER
//     copia la tabla completa).
//   - CREATE INDEX IF NOT EXISTS: se revisa en information_schema.STATISTICS y
//     se crea sin IF NOT EXISTS. Si falla se registra y NO detiene el paso: un
//     indice no es indispensable, las columnas si.
//   - Servidor anterior a 10.2: DATETIME sin DEFAULT CURRENT_TIMESTAMP, TEXT
//     sin DEFAULT '' y utf8 en lugar de utf8mb3.
// Igual en 5.5 y en versiones nuevas; seguro de repetir en una base con pasos
// aplicados a medias (solo hace lo que falta).
// Regresa "" si todo bien o el texto del error.
//------------------------------------------------------------------------------
STATIC FUNCTION EstructuraEjecutar( oConn, nPaso, cSQL )
   LOCAL cU := Upper( AllTrim( cSQL ) )
   LOCAL cResto, cTabla, cIdx, cCl, cDef, cCol, cRun, aAgregar := {}, nI

   // Indices
   IF Left( cU, 27 ) == "CREATE INDEX IF NOT EXISTS " .OR. ;
      Left( cU, 34 ) == "CREATE UNIQUE INDEX IF NOT EXISTS "
      cResto := AllTrim( SubStr( AllTrim( cSQL ), At( "IF NOT EXISTS", cU ) + 13 ) )
      cIdx   := EstructuraToken( cResto )
      cResto := AllTrim( SubStr( cResto, Len( cIdx ) + 1 ) )          // ON tabla ( ... )
      IF !( Upper( Left( cResto, 3 ) ) == "ON " )
         RETURN "No se pudo leer el indice: " + cSQL
      ENDIF
      cTabla := EstructuraToken( SubStr( cResto, 4 ) )
      IF EstructuraExisteIndice( oConn, cTabla, cIdx )
         RETURN ""
      ENDIF
      cRun := IIF( "UNIQUE" $ Left( cU, 20 ), "CREATE UNIQUE INDEX ", "CREATE INDEX " ) + cIdx + " " + cResto
      IF !oConn:Execute( cRun )
         EstructuraLog( "Paso " + hb_NToS( nPaso ) + ": indice " + cIdx + " en " + cTabla + ;
                        " NO creado (no es indispensable, se sigue): " + cRun + " -> " + ;
                        AllTrim( hb_ValToStr( oConn:cLastError ) ) )
      ENDIF
      RETURN ""
   ENDIF

   // Columnas
   IF Left( cU, 12 ) == "ALTER TABLE " .AND. "ADD COLUMN IF NOT EXISTS" $ cU
      cResto := AllTrim( SubStr( AllTrim( cSQL ), 13 ) )
      cTabla := EstructuraToken( cResto )
      cResto := AllTrim( SubStr( cResto, Len( cTabla ) + 1 ) )
      FOR EACH cCl IN EstructuraPartir( cResto )
         IF Upper( Left( cCl, 25 ) ) == "ADD COLUMN IF NOT EXISTS "
            cDef := AllTrim( SubStr( cCl, 26 ) )
            cCol := EstructuraToken( cDef )
            IF EstructuraExisteColumna( oConn, cTabla, cCol )
               LOOP
            ENDIF
            AAdd( aAgregar, "ADD COLUMN " + EstructuraDefCompatible( cDef ) )
         ELSE
            AAdd( aAgregar, EstructuraDefCompatible( cCl ) )
         ENDIF
      NEXT
      IF Empty( aAgregar )
         RETURN ""
      ENDIF
      cRun := "ALTER TABLE " + cTabla + " "
      FOR nI := 1 TO Len( aAgregar )
         cRun += IIF( nI > 1, ", ", "" ) + aAgregar[ nI ]
      NEXT
      IF !oConn:Execute( cRun )
         RETURN cRun + " -> " + AllTrim( hb_ValToStr( oConn:cLastError ) )
      ENDIF
      RETURN ""
   ENDIF

   // Lo demas (CREATE TABLE IF NOT EXISTS, MODIFY...): tal cual, adaptado.
   cRun := EstructuraDefCompatible( cSQL )
   IF !oConn:Execute( cRun )
      RETURN cRun + " -> " + AllTrim( hb_ValToStr( oConn:cLastError ) )
   ENDIF
RETURN ""

//------------------------------------------------------------------------------
// Ajusta una definicion para servidores anteriores a 10.2 (5.5 de MOEL).
STATIC FUNCTION EstructuraDefCompatible( cDef )
   IF !s_lServidorViejo
      RETURN cDef
   ENDIF
   cDef := StrTran( cDef, "DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP", "DATETIME NULL" )
   cDef := StrTran( cDef, "DATETIME DEFAULT CURRENT_TIMESTAMP", "DATETIME NULL" )
   cDef := StrTran( cDef, "TEXT DEFAULT ''", "TEXT NULL" )
   cDef := StrTran( cDef, "utf8mb3", "utf8" )
RETURN cDef

//------------------------------------------------------------------------------
// Primera palabra de un texto (nombre de tabla, indice o columna), sin comillas.
STATIC FUNCTION EstructuraToken( cTexto )
   LOCAL nI, c, cTok := ""
   cTexto := AllTrim( cTexto )
   FOR nI := 1 TO Len( cTexto )
      c := SubStr( cTexto, nI, 1 )
      IF c == " " .OR. c == "(" .OR. c == Chr( 9 ) .OR. c == Chr( 13 ) .OR. c == Chr( 10 )
         EXIT
      ENDIF
      cTok += c
   NEXT
RETURN StrTran( cTok, "`", "" )

//------------------------------------------------------------------------------
// Parte una lista de clausulas por las comas de primer nivel (no las que estan
// dentro de parentesis, como DECIMAL(13,3), ni dentro de comillas).
STATIC FUNCTION EstructuraPartir( cTexto )
   LOCAL aPartes := {}, nNivel := 0, cComilla := "", cActual := "", nI, c
   FOR nI := 1 TO Len( cTexto )
      c := SubStr( cTexto, nI, 1 )
      IF !Empty( cComilla )
         IF c == cComilla
            cComilla := ""
         ENDIF
      ELSEIF c == "'" .OR. c == '"' .OR. c == "`"
         cComilla := c
      ELSEIF c == "("
         nNivel++
      ELSEIF c == ")"
         nNivel--
      ELSEIF c == "," .AND. nNivel == 0
         IF !Empty( AllTrim( cActual ) )
            AAdd( aPartes, AllTrim( cActual ) )
         ENDIF
         cActual := ""
         LOOP
      ENDIF
      cActual += c
   NEXT
   IF !Empty( AllTrim( cActual ) )
      AAdd( aPartes, AllTrim( cActual ) )
   ENDIF
RETURN aPartes

//------------------------------------------------------------------------------
STATIC FUNCTION EstructuraExisteColumna( oConn, cTabla, cColumna )
   LOCAL nCuenta := oConn:QueryValue( oConn:BuildSQLSt( ;
                       "SELECT COUNT(*) FROM information_schema.COLUMNS " + ;
                       "WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=? AND COLUMN_NAME=?", ;
                       cTabla, cColumna ) )
   RETURN Val( hb_ValToStr( nCuenta ) ) > 0

//------------------------------------------------------------------------------
STATIC FUNCTION EstructuraExisteIndice( oConn, cTabla, cIndice )
   LOCAL nCuenta := oConn:QueryValue( oConn:BuildSQLSt( ;
                       "SELECT COUNT(*) FROM information_schema.STATISTICS " + ;
                       "WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=? AND INDEX_NAME=?", ;
                       cTabla, cIndice ) )
   RETURN Val( hb_ValToStr( nCuenta ) ) > 0

//------------------------------------------------------------------------------
// Version del servidor: .T. si es anterior a MariaDB 10.2 (5.5 de MOEL).
STATIC FUNCTION EstructuraServidorViejo( oConn )
   LOCAL cVer := AllTrim( hb_ValToStr( oConn:QueryValue( "SELECT VERSION()" ) ) )
   LOCAL aNum := hb_ATokens( cVer, "." )
   LOCAL nMayor := IIF( Len( aNum ) >= 1, Val( aNum[ 1 ] ), 0 )
   LOCAL nMenor := IIF( Len( aNum ) >= 2, Val( aNum[ 2 ] ), 0 )
   EstructuraLog( "Servidor: " + cVer )
   RETURN nMayor < 10 .OR. ( nMayor == 10 .AND. nMenor < 2 )

STATIC FUNCTION EstructuraExisteTabla( cTabla )
   LOCAL nCuenta := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                       "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=?", ;
                       cTabla ) )
   RETURN Val( hb_ValToStr( nCuenta ) ) > 0

//------------------------------------------------------------------------------
// Registra el error en ESTRUCTURA_BD.log y regresa el aviso para el usuario.
STATIC FUNCTION EstructuraError( nPaso, cSQL, cMensaje )
   LOCAL cArchivo := EstructuraLogArchivo()
   LOCAL cCRLF := Chr( 13 ) + Chr( 10 )
   LOCAL cTexto, cAviso

   cMensaje := IIF( HB_ISCHAR( cMensaje ), AllTrim( cMensaje ), "" )
   cTexto := "ERROR paso " + hb_NToS( nPaso ) + cCRLF + ;
             "    SQL    : " + cSQL + cCRLF + ;
             "    Mensaje: " + cMensaje
   EstructuraLog( cTexto )

   cAviso := "No se pudo aplicar la actualización " + hb_NToS( nPaso ) + " de la base de datos." + CRLF + ;
             "El sistema sigue funcionando; se intentará de nuevo al entrar." + CRLF + CRLF
   IF "1142" $ cMensaje .OR. "command denied" $ Lower( cMensaje ) .OR. "denied" $ Lower( cMensaje )
      cAviso += "El usuario de MariaDB no tiene permiso para modificar la estructura (ALTER/INDEX/CREATE)." + CRLF + ;
                "Pida al administrador que le otorgue ese permiso." + CRLF + CRLF
   ENDIF
   cAviso += "Detalle en: " + cArchivo
   RETURN cAviso

//------------------------------------------------------------------------------
// Ampliaciones de tipo que hacia BrwFacturasRozep al abrir. Lee information_schema
// UNA vez (solo esta base) y solo AGRANDA tipos, nunca los reduce:
//   cadena_original / cadena_timbre  -> LONGTEXT si no son text/mediumtext/longtext
//   xml_pac                          -> MEDIUMBLOB si no es mediumblob/longblob
//   retener_iva / retener_isr        -> DECIMAL(13,3) si son tinyint
//   facturas_detalle.cantidad        -> 3 decimales si tiene 2
//   email / correo                   -> TEXT si son varchar
// Regresa "" si todo bien, o el error (paso, SQL y mensaje) para el log.
//------------------------------------------------------------------------------
STATIC FUNCTION EstructuraTiposAmpliar( oConn )
   LOCAL aCols, aC, hT := { => }, aSQL := {}, cSQL, aT

   aCols := oConn:QueryArray( ;
      "SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE, NUMERIC_PRECISION, NUMERIC_SCALE " + ;
      "FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND (" + ;
      "(TABLE_NAME='facturas_historico' AND COLUMN_NAME IN " + ;
      "('cadena_original','cadena_timbre','xml_pac','retener_iva','retener_isr','email','correo')) OR " + ;
      "(TABLE_NAME='facturas_detalle' AND COLUMN_NAME='cantidad'))" )
   IF !HB_ISARRAY( aCols )
      RETURN "No se pudo leer information_schema: " + hb_ValToStr( oConn:cLastError )
   ENDIF
   FOR EACH aC IN aCols
      hT[ Lower( hb_ValToStr( aC[ 1 ] ) ) + "." + Lower( hb_ValToStr( aC[ 2 ] ) ) ] := ;
         { Lower( hb_ValToStr( aC[ 3 ] ) ), EstructuraNum( aC[ 4 ] ), EstructuraNum( aC[ 5 ] ) }
   NEXT

   IF hb_HHasKey( hT, "facturas_historico.cadena_original" ) .AND. ;
      AScan( { "text", "mediumtext", "longtext" }, hT[ "facturas_historico.cadena_original" ][ 1 ] ) == 0
      AAdd( aSQL, "ALTER TABLE facturas_historico MODIFY COLUMN cadena_original LONGTEXT" )
   ENDIF
   IF hb_HHasKey( hT, "facturas_historico.cadena_timbre" ) .AND. ;
      AScan( { "text", "mediumtext", "longtext" }, hT[ "facturas_historico.cadena_timbre" ][ 1 ] ) == 0
      AAdd( aSQL, "ALTER TABLE facturas_historico MODIFY COLUMN cadena_timbre LONGTEXT" )
   ENDIF
   IF hb_HHasKey( hT, "facturas_historico.xml_pac" ) .AND. ;
      AScan( { "mediumblob", "longblob" }, hT[ "facturas_historico.xml_pac" ][ 1 ] ) == 0
      AAdd( aSQL, "ALTER TABLE facturas_historico MODIFY COLUMN xml_pac MEDIUMBLOB" )
   ENDIF
   IF hb_HHasKey( hT, "facturas_historico.retener_iva" ) .AND. hT[ "facturas_historico.retener_iva" ][ 1 ] == "tinyint"
      AAdd( aSQL, "ALTER TABLE facturas_historico MODIFY retener_iva DECIMAL(13,3)" )
   ENDIF
   IF hb_HHasKey( hT, "facturas_historico.retener_isr" ) .AND. hT[ "facturas_historico.retener_isr" ][ 1 ] == "tinyint"
      AAdd( aSQL, "ALTER TABLE facturas_historico MODIFY retener_isr DECIMAL(13,3)" )
   ENDIF
   IF hb_HHasKey( hT, "facturas_detalle.cantidad" ) .AND. hT[ "facturas_detalle.cantidad" ][ 3 ] == 2
      aT := hT[ "facturas_detalle.cantidad" ]
      AAdd( aSQL, "ALTER TABLE facturas_detalle MODIFY COLUMN cantidad DECIMAL(" + ;
                  hb_NToS( Max( aT[ 2 ] + 1, 12 ) ) + ",3)" )
   ENDIF
   IF hb_HHasKey( hT, "facturas_historico.email" ) .AND. hT[ "facturas_historico.email" ][ 1 ] == "varchar"
      AAdd( aSQL, "ALTER TABLE facturas_historico MODIFY email TEXT COLLATE 'utf8_spanish_ci'" )
   ENDIF
   IF hb_HHasKey( hT, "facturas_historico.correo" ) .AND. hT[ "facturas_historico.correo" ][ 1 ] == "varchar"
      AAdd( aSQL, "ALTER TABLE facturas_historico MODIFY correo TEXT COLLATE 'utf8_spanish_ci'" )
   ENDIF

   FOR EACH cSQL IN aSQL
      IF !oConn:Execute( cSQL )
         RETURN cSQL + " -> " + hb_ValToStr( oConn:cLastError )
      ENDIF
   NEXT
   RETURN ""

//------------------------------------------------------------------------------
// Amplia a nLargo las columnas VARCHAR/CHAR de aColumnas que sean mas cortas.
// Conserva charset, collation, NULL/NOT NULL, valor por omision y comentario (un
// MODIFY COLUMN que no los repite los pierde). No toca columnas de otro tipo ni
// las que ya miden nLargo o mas. Regresa "" si todo bien o el error.
//------------------------------------------------------------------------------
STATIC FUNCTION EstructuraVarcharMinimo( oConn, cTabla, aColumnas, nLargo )
   LOCAL aCols, aC, cSQL, cDefault, cComentario

   aCols := oConn:QueryArray( oConn:BuildSQLSt( ;
      "SELECT COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH, CHARACTER_SET_NAME, " + ;
      "COLLATION_NAME, IS_NULLABLE, COLUMN_DEFAULT, COLUMN_COMMENT " + ;
      "FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=?", cTabla ) )
   IF !HB_ISARRAY( aCols )
      RETURN "No se pudo leer information_schema: " + hb_ValToStr( oConn:cLastError )
   ENDIF
   FOR EACH aC IN aCols
      IF AScan( aColumnas, {| c | Lower( c ) == Lower( hb_ValToStr( aC[ 1 ] ) ) } ) == 0 .OR. ;
         AScan( { "varchar", "char" }, Lower( hb_ValToStr( aC[ 2 ] ) ) ) == 0 .OR. ;
         EstructuraNum( aC[ 3 ] ) >= nLargo
         LOOP
      ENDIF
      // Mismo tipo que tenia (VARCHAR o CHAR): solo cambia el largo.
      cSQL := "ALTER TABLE " + cTabla + " MODIFY COLUMN `" + hb_ValToStr( aC[ 1 ] ) + "` " + ;
              Upper( AllTrim( hb_ValToStr( aC[ 2 ] ) ) ) + "(" + hb_NToS( nLargo ) + ")"
      IF HB_ISCHAR( aC[ 4 ] ) .AND. !Empty( aC[ 4 ] )
         cSQL += " CHARACTER SET " + AllTrim( aC[ 4 ] )
      ENDIF
      IF HB_ISCHAR( aC[ 5 ] ) .AND. !Empty( aC[ 5 ] )
         cSQL += " COLLATE " + AllTrim( aC[ 5 ] )
      ENDIF
      cSQL += IIF( Upper( hb_ValToStr( aC[ 6 ] ) ) == "NO", " NOT NULL", " NULL" )
      // MariaDB 10.2+: COLUMN_DEFAULT ya viene como expresion SQL ('texto', NULL, 0).
      // Antes de 10.2 (5.5) viene el valor sin comillas ('' llega vacio): se entrecomilla.
      cDefault := aC[ 7 ]
      IF s_lServidorViejo
         IF HB_ISCHAR( cDefault )
            cSQL += " DEFAULT '" + StrTran( StrTran( cDefault, "\", "\\" ), "'", "''" ) + "'"
         ENDIF
      ELSEIF HB_ISCHAR( cDefault ) .AND. !Empty( cDefault )
         cSQL += " DEFAULT " + cDefault
      ENDIF
      cComentario := aC[ 8 ]
      IF HB_ISCHAR( cComentario ) .AND. !Empty( cComentario )
         cSQL += " COMMENT '" + StrTran( StrTran( cComentario, "\", "\\" ), "'", "''" ) + "'"
      ENDIF
      IF !oConn:Execute( cSQL )
         RETURN cSQL + " -> " + hb_ValToStr( oConn:cLastError )
      ENDIF
      EstructuraLog( "Paso 15: " + cTabla + "." + hb_ValToStr( aC[ 1 ] ) + " de " + ;
                     hb_NToS( EstructuraNum( aC[ 3 ] ) ) + " a " + hb_NToS( nLargo ) + " caracteres" )
   NEXT
   RETURN ""

//------------------------------------------------------------------------------
// Paso 32: agrega S01 a cat_usocfdi_sat si no existe. Copia el renglon de la
// G03 (aplica a persona fisica y moral, igual que S01) cambiando clave y nombre,
// para llenar las columnas que tenga cada base. Sin G03, solo clave y nombre.
STATIC FUNCTION EstructuraUsoCFDIS01( oConn )
   LOCAL aCols, aC, cCol, cCols := "", cSel := "", cSQL

   IF EstructuraNum( oConn:QueryValue( ;
         "SELECT COUNT(*) FROM cat_usocfdi_sat WHERE id_usocfdi='S01'" ) ) > 0
      RETURN ""
   ENDIF

   IF EstructuraNum( oConn:QueryValue( ;
         "SELECT COUNT(*) FROM cat_usocfdi_sat WHERE id_usocfdi='G03'" ) ) > 0
      aCols := oConn:QueryArray( ;
         "SELECT COLUMN_NAME, EXTRA FROM information_schema.COLUMNS " + ;
         "WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='cat_usocfdi_sat' " + ;
         "ORDER BY ORDINAL_POSITION" )
      IF !HB_ISARRAY( aCols )
         RETURN "No se pudo leer information_schema: " + hb_ValToStr( oConn:cLastError )
      ENDIF
      FOR EACH aC IN aCols
         cCol := AllTrim( hb_ValToStr( aC[ 1 ] ) )
         IF "auto_increment" $ Lower( hb_ValToStr( aC[ 2 ] ) )
            LOOP
         ENDIF
         cCols += IIF( Empty( cCols ), "", ", " ) + "`" + cCol + "`"
         DO CASE
         CASE Lower( cCol ) == "id_usocfdi"
            cSel += IIF( Empty( cSel ), "", ", " ) + "'S01'"
         CASE Lower( cCol ) == "nombre_usocfdi"
            cSel += IIF( Empty( cSel ), "", ", " ) + "'Sin efectos fiscales.'"
         OTHERWISE
            cSel += IIF( Empty( cSel ), "", ", " ) + "`" + cCol + "`"
         ENDCASE
      NEXT
      cSQL := "INSERT INTO cat_usocfdi_sat (" + cCols + ") SELECT " + cSel + ;
              " FROM cat_usocfdi_sat WHERE id_usocfdi='G03' LIMIT 1"
   ELSE
      cSQL := "INSERT INTO cat_usocfdi_sat (id_usocfdi, nombre_usocfdi) " + ;
              "VALUES ('S01', 'Sin efectos fiscales.')"
   ENDIF

   IF !oConn:Execute( cSQL )
      RETURN cSQL + " -> " + hb_ValToStr( oConn:cLastError )
   ENDIF
   EstructuraLog( "Paso 32: S01 agregada a cat_usocfdi_sat" )
   RETURN ""

STATIC FUNCTION EstructuraNum( x )
   RETURN IIF( HB_ISNUMERIC( x ), x, Val( hb_ValToStr( x ) ) )

//------------------------------------------------------------------------------
// Revisiones de conexion de las pantallas (reemplazan a
// AppData:oMySQLMain:Ping(), MYSQL_PING( AppData:oMySQLMain:Handle ) y
// AppData:oMySQLMain:Connect()): igual que antes y, si la conexion esta bien,
// SesionBDLatin1() por si hubo una reconexion automatica.
//------------------------------------------------------------------------------
FUNCTION PingSesionBD()
   LOCAL lOk := AppData:oMySQLMain:Ping()
   IF lOk
      SesionBDLatin1()
   ENDIF
   RETURN lOk

FUNCTION MySQLPingSesionBD()
   LOCAL nResult := MYSQL_PING( AppData:oMySQLMain:Handle )
   IF nResult == 0
      SesionBDLatin1()
   ENDIF
   RETURN nResult

FUNCTION ConnectSesionBD()
   LOCAL lOk := AppData:oMySQLMain:Connect()
   IF lOk
      SesionBDLatin1()
   ENDIF
   RETURN lOk

//------------------------------------------------------------------------------
// SesionBDLatin1() -> lOk
// La conexion principal tiene lAutoReconnect: si se cae, la libreria de MariaDB
// se reconecta sola, pero la sesion nueva pierde lo que se puso al entrar
// (ModAcceso): SET NAMES 'latin1', timeouts, lc_time_names... Con utf8 un texto
// con acento ("PÚBLICO EN GENERAL") falla con "Incorrect string value" (cliente
// SIA, factura global, 2026-12-14). Si la sesion ya no es latin1 se vuelven a
// aplicar los mismos ajustes y se anota en EMPRESAS\RECONEXION_BD.log.
// Nunca detiene el sistema.
//------------------------------------------------------------------------------
FUNCTION SesionBDLatin1()
   LOCAL oConn := AppData:oMySQLMain
   LOCAL xCharset, lDisplay, cSQL, cError := ""
   LOCAL aSQL := { "SET NAMES 'latin1'", ;
                   "SET CHARACTER SET 'latin1'", ;
                   "SET SESSION wait_timeout=64000", ;
                   "SET SESSION interactive_timeout=64000", ;
                   "SET SESSION sql_big_selects=1", ;
                   "SET lc_time_names = 'es_ES'", ;
                   "SET NAMES 'latin1'", ;
                   "SET innodb_lock_wait_timeout=100" }

   IF oConn == NIL
      RETURN .F.
   ENDIF

   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.
   TRY
      xCharset := oConn:QueryValue( "SELECT @@character_set_client" )
      IF HB_ISCHAR( xCharset ) .AND. ! ( Lower( AllTrim( xCharset ) ) == "latin1" )
         FOR EACH cSQL IN aSQL
            IF ! oConn:Execute( cSQL )
               cError += " [" + cSQL + ": " + AllTrim( hb_ValToStr( oConn:cLastError ) ) + "]"
            ENDIF
         NEXT
         SesionBDLog( "Sesion con " + AllTrim( xCharset ) + ", se reaplico latin1" + ;
                      IIF( Empty( cError ), "", ". Errores:" + cError ) + ;
                      "  (" + ProcName( 1 ) + ")" )
      ENDIF
   CATCH
      cError := "error"
   END TRY
   oConn:lDisplayErrors := lDisplay

   RETURN Empty( cError )

STATIC FUNCTION SesionBDLog( cTexto )
   LOCAL cDir, cArchivo, nH
   TRY
      cDir := Application:cDirectory + "EMPRESAS"
      IF !hb_DirExists( cDir )
         hb_DirBuild( cDir )
      ENDIF
      cArchivo := cDir + hb_ps() + "RECONEXION_BD.log"
      IF hb_FileExists( cArchivo )
         nH := FOpen( cArchivo, 1 )            // FO_WRITE
         IF nH != -1
            FSeek( nH, 0, 2 )                  // FS_END
         ENDIF
      ELSE
         nH := FCreate( cArchivo )
      ENDIF
      IF nH != -1
         FWrite( nH, DToS( Date() ) + " " + Time() + "  " + Left( NetName(), 40 ) + "  " + cTexto + Chr( 13 ) + Chr( 10 ) )
         FClose( nH )
      ENDIF
   CATCH
   END TRY
   RETURN NIL
