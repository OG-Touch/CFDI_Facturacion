/*
 * ModAutorizaciones.prg
 * Autorizaciones de operaciones restringidas y su bitacora.
 *
 * TODA autorizacion pasa por AutorizarOperacion().
 *   - Empresa SIN usuarios en usuarios_cfdi (paso 30): contrasena de CxC
 *     (SeguridadCxC.prg); el que autoriza queda como "CxC" (etapa 1).
 *   - Empresa CON usuarios activos (etapa 2): PIN del que autoriza; su rol debe
 *     permitir la operacion (UsuarioRolPuede) y queda su usuario. La contrasena
 *     de CxC sigue valiendo como llave del administrador (respaldo).
 *
 * Operaciones (cOperacion):
 *   "LIBERAR_CREDITO"    grabar un documento a credito de un cliente que no
 *                        cumple (bloqueado, limite o vencidas)
 *   "FACTURAR_REMISION"  (etapa 2)
 *   "CANCELAR_REMISION"  cancelar una remision (Remisiones, boton Cancelar)
 *   "DEVOLUCION_REMISION" devolucion / ajuste no fiscal de una remision
 *   "CANCELAR_DEVOLUCION_REMISION" cancelar una devolucion / ajuste de remision
 *   "ELIMINAR_PAGO_SIN_TIMBRAR" eliminar un pago CxC cuyo REP no se timbro
 *   "LIQUIDAR_SIN_COMPLEMENTO" liquidar el saldo de una factura PPD sin REP
 *                        (Cobranza PPD, clic derecho)
 *   "REVERTIR_LIQUIDACION" revertir una liquidacion sin complemento
 *   "DESCARTAR_FACTURA"  descartar facturas que nunca se timbraron
 *                        (ModFacturasNoTimbradas.prg)
 *   "CANCELAR_CFDI"      (etapa 2)
 *
 * Cada intento queda en bitacora_autorizaciones (paso 24 de ModEstructuraBD):
 * AUTORIZADA, RECHAZADA (contrasena incorrecta) o CANCELADA (no se capturo).
 */
#include "Xailer.ch"

#define AUT_INTENTOS  3

//------------------------------------------------------------------------------
// AutorizarOperacion( cOperacion, @cAutorizo, hDatos ) -> lOk
//   cAutorizo: quien autorizo ("CxC" hoy; el usuario en la etapa 2). "" si no.
//   hDatos (opcional) para la bitacora, con las llaves:
//     "tipo_documento" (FACTURA, REMISION...), "folio", "fecha_documento" (D),
//     "id_cliente", "rfc_cliente", "importe" (N), "motivo"
//------------------------------------------------------------------------------
FUNCTION AutorizarOperacion( cOperacion, cAutorizo, hDatos )
   LOCAL cTitulo, cClave, nIntento, lConPIN, hUsu, cMsg

   IF ! HB_ISHASH( hDatos )
      hDatos := { => }
   ENDIF
   cAutorizo := ""
   cTitulo   := "Autorización: " + AutorizacionNombre( cOperacion )
   lConPIN   := UsuariosHayActivos()

   FOR nIntento := 1 TO AUT_INTENTOS
      cClave := CxCPedirPassword( IIF( lConPIN, cTitulo + " - PIN de quien autoriza", cTitulo ) )
      IF cClave == NIL
         AutorizacionBitacora( cOperacion, "CANCELADA", "", hDatos )
         RETURN .F.
      ENDIF

      IF lConPIN
         hUsu := UsuarioPorPIN( cClave )
         IF hUsu != NIL
            IF UsuarioRolPuede( hUsu[ "rol" ], cOperacion )
               cAutorizo := hUsu[ "usuario" ]
               AutorizacionBitacora( cOperacion, "AUTORIZADA", cAutorizo, hDatos, "PIN" )
               RETURN .T.
            ENDIF
            // PIN valido, pero su rol no autoriza esta operacion: no se reintenta.
            AutorizacionBitacora( cOperacion, "RECHAZADA", hUsu[ "usuario" ], hDatos, "PIN" )
            cMsg := "El usuario " + hUsu[ "usuario" ] + " (" + UsuarioRolNombre( hUsu[ "rol" ] ) + ;
                    ") no puede autorizar: " + AutorizacionNombre( cOperacion ) + "." + CRLF + CRLF + ;
                    "Pida la autorización a un encargado, la contadora o el administrador."
            MsgStop( cMsg, cTitulo )
            RETURN .F.
         ENDIF
      ENDIF

      // Contrasena de CxC: unica forma sin usuarios; con usuarios, llave del administrador.
      IF CxCComprobarPassword( cClave )
         cAutorizo := "CxC"
         AutorizacionBitacora( cOperacion, "AUTORIZADA", cAutorizo, hDatos, "CXC" )
         RETURN .T.
      ENDIF
      AutorizacionBitacora( cOperacion, "RECHAZADA", "", hDatos, IIF( lConPIN, "PIN", "CXC" ) )
      IF nIntento < AUT_INTENTOS
         MsgStop( IIF( lConPIN, "PIN incorrecto.", "Contraseña incorrecta." ) + " Intente de nuevo.", cTitulo )
      ENDIF
   NEXT

   MsgStop( IIF( lConPIN, "PIN incorrecto.", "Contraseña incorrecta." ) + ;
            " La operación no fue autorizada.", cTitulo )

RETURN .F.

//------------------------------------------------------------------------------
// USUARIOS CON PIN Y ROL (control de credito, etapa 2; tabla usuarios_cfdi, paso 30)
//
// El PIN identifica al usuario (no se pide el nombre): no puede repetirse en la
// empresa. Se guarda como SHA2( pin_sal + PIN, 256 ) y se compara en MariaDB,
// igual que la contrasena de CxC. Roles:
//   ADMINISTRADOR  todo; da de alta usuarios.
//   ENCARGADO      autoriza credito, cancelaciones y devoluciones; ve resumenes y reportes.
//   CONTADORA      lo del encargado mas liquidar sin complemento, revertir
//                  liquidacion, eliminar pago sin timbrar y descartar facturas.
//   VENDEDOR       captura; no autoriza; ve solo lo suyo.
//------------------------------------------------------------------------------

// .T. si la empresa tiene al menos un usuario activo (si no, todo sigue con la
// contrasena de CxC). Sin la tabla (paso 30 no aplicado): .F.
FUNCTION UsuariosHayActivos()
   LOCAL oConn := AppData:oMySQLMain, lDisplay, oErr, nCuantos := 0

   IF ValType( oConn ) != "O" .OR. ! UsuariosTablaExiste()
      RETURN .F.
   ENDIF
   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.
   TRY
      nCuantos := Val( hb_ValToStr( oConn:QueryValue( oConn:BuildSQLSt( ;
                     "SELECT COUNT(*) FROM usuarios_cfdi WHERE id_empresa=? AND activo='SI'", ;
                     AppData:cIDCompany ) ) ) )
   CATCH oErr
      nCuantos := 0
   END TRY
   oConn:lDisplayErrors := lDisplay

RETURN nCuantos > 0

// .T. si existe la tabla usuarios_cfdi.
FUNCTION UsuariosTablaExiste()
   LOCAL oConn := AppData:oMySQLMain

   IF ValType( oConn ) != "O"
      RETURN .F.
   ENDIF

RETURN Val( hb_ValToStr( oConn:QueryValue( ;
          "SELECT COUNT(*) FROM information_schema.tables " + ;
          "WHERE table_schema=DATABASE() AND table_name='usuarios_cfdi'" ) ) ) == 1

// Usuario activo con ese PIN: hash con id, usuario, nombre, rol, id_vendedor;
// NIL si no hay. El PIN solo lleva digitos (se valida al darlo de alta).
FUNCTION UsuarioPorPIN( cPIN )
   LOCAL oConn := AppData:oMySQLMain, lDisplay, oErr, aFila := NIL

   cPIN := AllTrim( hb_ValToStr( cPIN ) )
   IF Empty( cPIN ) .OR. ! UsuarioPINValido( cPIN ) .OR. ! UsuariosTablaExiste()
      RETURN NIL
   ENDIF
   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.
   TRY
      aFila := oConn:QueryArray( oConn:BuildSQLSt( ;
                  "SELECT id, usuario, nombre, rol, id_vendedor FROM usuarios_cfdi " + ;
                  "WHERE id_empresa=? AND activo='SI' AND pin_hash=SHA2(CONCAT(pin_sal,?),256) LIMIT 1", ;
                  AppData:cIDCompany, cPIN ) )
   CATCH oErr
      aFila := NIL
   END TRY
   oConn:lDisplayErrors := lDisplay
   IF ! HB_ISARRAY( aFila ) .OR. Len( aFila ) == 0
      RETURN NIL
   ENDIF

RETURN { "id"          => aFila[ 1, 1 ], ;
         "usuario"     => AllTrim( hb_ValToStr( aFila[ 1, 2 ] ) ), ;
         "nombre"      => AllTrim( hb_ValToStr( aFila[ 1, 3 ] ) ), ;
         "rol"         => Upper( AllTrim( hb_ValToStr( aFila[ 1, 4 ] ) ) ), ;
         "id_vendedor" => AllTrim( hb_ValToStr( aFila[ 1, 5 ] ) ) }

// PIN valido: de 4 a 8 digitos.
FUNCTION UsuarioPINValido( cPIN )
   LOCAL n

   cPIN := AllTrim( hb_ValToStr( cPIN ) )
   IF Len( cPIN ) < 4 .OR. Len( cPIN ) > 8
      RETURN .F.
   ENDIF
   FOR n := 1 TO Len( cPIN )
      IF ! SubStr( cPIN, n, 1 ) $ "0123456789"
         RETURN .F.
      ENDIF
   NEXT

RETURN .T.

// Pide el PIN (hasta 3 intentos) y devuelve el usuario (hash) o NIL si cancela
// o falla. Para identificar a quien abre una pantalla o graba un documento.
FUNCTION PedirUsuarioPIN( cTitulo )
   LOCAL cPIN, hUsu, nIntento

   IF ! HB_ISCHAR( cTitulo ) .OR. Empty( cTitulo )
      cTitulo := "PIN de usuario"
   ENDIF
   FOR nIntento := 1 TO AUT_INTENTOS
      cPIN := CxCPedirPassword( cTitulo )
      IF cPIN == NIL
         RETURN NIL
      ENDIF
      hUsu := UsuarioPorPIN( cPIN )
      IF hUsu != NIL
         RETURN hUsu
      ENDIF
      IF nIntento < AUT_INTENTOS
         MsgStop( "PIN incorrecto. Intente de nuevo.", cTitulo )
      ENDIF
   NEXT
   MsgStop( "PIN incorrecto.", cTitulo )

RETURN NIL

// .T. si el rol puede autorizar la operacion. Operacion no listada: solo el administrador.
FUNCTION UsuarioRolPuede( cRol, cOperacion )
   LOCAL aEncargado := { "LIBERAR_CREDITO", "FACTURAR_REMISION", "CANCELAR_REMISION", ;
                         "DEVOLUCION_REMISION", "CANCELAR_DEVOLUCION_REMISION", "CANCELAR_CFDI", ;
                         "VER_RESUMEN_REMISIONES", "REPORTE_VENTAS", "EDITAR_REMISION_APLICADA" }
   LOCAL aContadora := { "LIQUIDAR_SIN_COMPLEMENTO", "REVERTIR_LIQUIDACION", ;
                         "ELIMINAR_PAGO_SIN_TIMBRAR", "DESCARTAR_FACTURA" }

   cRol       := Upper( AllTrim( hb_ValToStr( cRol ) ) )
   cOperacion := Upper( AllTrim( hb_ValToStr( cOperacion ) ) )

   DO CASE
   CASE cRol == "ADMINISTRADOR"
      RETURN .T.
   CASE cRol == "ENCARGADO"
      RETURN AScan( aEncargado, cOperacion ) > 0
   CASE cRol == "CONTADORA"
      RETURN AScan( aEncargado, cOperacion ) > 0 .OR. AScan( aContadora, cOperacion ) > 0
   ENDCASE

RETURN .F.

// Nombre del rol para los mensajes.
FUNCTION UsuarioRolNombre( cRol )
   cRol := Upper( AllTrim( hb_ValToStr( cRol ) ) )
   DO CASE
   CASE cRol == "ADMINISTRADOR"
      RETURN "administrador"
   CASE cRol == "ENCARGADO"
      RETURN "encargado"
   CASE cRol == "CONTADORA"
      RETURN "contadora"
   CASE cRol == "VENDEDOR"
      RETURN "vendedor"
   ENDCASE
RETURN Lower( cRol )

//------------------------------------------------------------------------------
// Nombre de la operacion para los mensajes.
//------------------------------------------------------------------------------
FUNCTION AutorizacionNombre( cOperacion )
   LOCAL cNombre

   DO CASE
   CASE cOperacion == "LIBERAR_CREDITO"
      cNombre := "documento a crédito fuera de política"
   CASE cOperacion == "FACTURAR_REMISION"
      cNombre := "facturar remisión"
   CASE cOperacion == "CANCELAR_REMISION"
      cNombre := "cancelar remisión"
   CASE cOperacion == "DEVOLUCION_REMISION"
      cNombre := "devolución / ajuste de remisión"
   CASE cOperacion == "CANCELAR_DEVOLUCION_REMISION"
      cNombre := "cancelar devolución de remisión"
   CASE cOperacion == "ELIMINAR_PAGO_SIN_TIMBRAR"
      cNombre := "eliminar pago con REP sin timbrar"
   CASE cOperacion == "DESCARTAR_FACTURA"
      cNombre := "descartar facturas no timbradas"
   CASE cOperacion == "CANCELAR_CFDI"
      cNombre := "cancelar CFDI"
   CASE cOperacion == "VER_RESUMEN_REMISIONES"
      cNombre := "ver resumen de remisiones"
   CASE cOperacion == "REPORTE_VENTAS"
      cNombre := "reporte de ventas"
   CASE cOperacion == "EDITAR_REMISION_APLICADA"
      cNombre := "editar una remisión aplicada a CxC"
   CASE cOperacion == "LIQUIDAR_SIN_COMPLEMENTO"
      cNombre := "liquidar factura sin complemento de pago"
   CASE cOperacion == "REVERTIR_LIQUIDACION"
      cNombre := "revertir liquidación sin complemento"
   OTHERWISE
      cNombre := Lower( StrTran( hb_ValToStr( cOperacion ), "_", " " ) )
   ENDCASE

RETURN cNombre

//------------------------------------------------------------------------------
// Registra un intento en bitacora_autorizaciones. Nunca detiene al que llama:
// si la tabla no existe o falla el INSERT, se ignora.
//------------------------------------------------------------------------------
STATIC FUNCTION AutorizacionBitacora( cOperacion, cResultado, cAutorizo, hDatos, cMetodo )
   LOCAL oConn := AppData:oMySQLMain, lDisplay, cSQL, dFecha, nImporte, oErr

   IF ValType( oConn ) != "O"
      RETURN .F.
   ENDIF

   dFecha   := hb_HGetDef( hDatos, "fecha_documento", NIL )
   nImporte := hb_HGetDef( hDatos, "importe", NIL )

   cSQL := "INSERT INTO bitacora_autorizaciones " + ;
           "( id_empresa, fecha, operacion, resultado, tipo_documento, folio, " + ;
           "  fecha_documento, id_cliente, rfc_cliente, importe, motivo, " + ;
           "  autorizo, metodo, equipo, usuario_windows ) VALUES " + ;
           "( ?, NOW(), ?, ?, ?, ?, " + ;
           IIF( HB_ISDATE( dFecha ) .AND. ! Empty( dFecha ), "'" + DToS( dFecha ) + "'", "NULL" ) + ", " + ;
           "?, ?, " + ;
           IIF( HB_ISNUMERIC( nImporte ), AllTrim( Str( nImporte, 15, 2 ) ), "NULL" ) + ", " + ;
           "?, ?, ?, ?, ? )"

   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.
   TRY
      cSQL := oConn:BuildSQLSt( cSQL, ;
                 AllTrim( hb_ValToStr( AppData:cIDCompany ) ), ;
                 Left( hb_ValToStr( cOperacion ), 40 ), ;
                 cResultado, ;
                 Left( AllTrim( hb_ValToStr( hb_HGetDef( hDatos, "tipo_documento", "" ) ) ), 20 ), ;
                 Left( AllTrim( hb_ValToStr( hb_HGetDef( hDatos, "folio", "" ) ) ), 40 ), ;
                 Left( AllTrim( hb_ValToStr( hb_HGetDef( hDatos, "id_cliente", "" ) ) ), 20 ), ;
                 Left( AllTrim( hb_ValToStr( hb_HGetDef( hDatos, "rfc_cliente", "" ) ) ), 20 ), ;
                 Left( AutorizacionTexto( hb_HGetDef( hDatos, "motivo", "" ) ), 500 ), ;
                 Left( cAutorizo, 30 ), ;
                 IIF( HB_ISCHAR( cMetodo ), Left( cMetodo, 10 ), "CXC" ), ;
                 Left( NetName(), 60 ), ;
                 Left( GetEnv( "USERNAME" ), 60 ) )
      oConn:Execute( cSQL )
   CATCH oErr
   END TRY
   oConn:lDisplayErrors := lDisplay

RETURN .T.

//------------------------------------------------------------------------------
// Texto para la bitacora: sin acentos ni signos de interrogacion (BuildSQLSt
// usa ? como marcador; los acentos ya hicieron fallar UPDATEs de CxC).
//------------------------------------------------------------------------------
FUNCTION AutorizacionTextoLimpio( xTexto )
RETURN AutorizacionTexto( xTexto )

//------------------------------------------------------------------------------
STATIC FUNCTION AutorizacionTexto( xTexto )
   LOCAL cTexto := AllTrim( hb_ValToStr( xTexto ) ), nI, cRes := "", cCar

   cTexto := hb_StrReplace( cTexto, { 'á' => 'a', 'é' => 'e', 'í' => 'i', 'ó' => 'o', 'ú' => 'u', ;
                                      'Á' => 'A', 'É' => 'E', 'Í' => 'I', 'Ó' => 'O', 'Ú' => 'U', ;
                                      'ñ' => 'n', 'Ñ' => 'N', 'ü' => 'u', 'Ü' => 'U', '?' => '', '¿' => '' } )
   FOR nI := 1 TO Len( cTexto )
      cCar := SubStr( cTexto, nI, 1 )
      cRes += IIF( Asc( cCar ) > 127, ' ', cCar )
   NEXT

RETURN cRes

//------------------------------------------------------------------------------
// CONTROL DE CREDITO (etapa 1)
//
// RevisarCreditoCliente( cIdCliente, cRFC, nImporte, hDoc, @cAutorizo ) -> lPuedeGrabar
//
// Se llama al grabar una factura o remision A CREDITO (contado no se revisa).
// Parametros por empresa (cat_empresas, paso 24):
//   modo_control_credito    APAGADO: no revisa | AVISO: avisa y deja seguir |
//                           BLOQUEO: solo sigue con AutorizarOperacion
//   dias_tolerancia_vencido dias de gracia despues del vencimiento
// El cliente incumple si:
//   1. cat_clientes.bloqueado = 'SI' (manual): siempre.
//   2. cat_clientes.limite > 0 y saldo en CxC + este documento > limite
//      (limite 0 = sin limite configurado: no se revisa).
//   3. Tiene cargos con saldo vencidos hace mas de N dias.
// El saldo son los cargos vivos de CxC (facturas y remisiones), sin el cargo
// del mismo documento si ya existe (editar una remision ya aplicada).
//
// hDoc: "tipo_documento" (FACTURA / REMISION), "folio", "fecha_documento".
// cAutorizo: quien autorizo (BLOQUEO), "" si no hizo falta.
//------------------------------------------------------------------------------
FUNCTION RevisarCreditoCliente( cIdCliente, cRFC, nImporte, hDoc, cAutorizo )
   LOCAL oConn := AppData:oMySQLMain, lDisplay, oErr
   LOCAL cModo := "APAGADO", nDias := 0, aEmp, aCli, aVenc, aFila
   LOCAL lBloqueado := .F., nLimite := 0, nSaldo := 0, nVencido := 0
   LOCAL cFolio, cMotivo := "", cLista := "", nMostrados := 0, cWhereCli, hDatos
   LOCAL cTitulo := "Control de crédito", lError := .F.

   cAutorizo  := ""
   cIdCliente := AllTrim( hb_ValToStr( cIdCliente ) )
   cRFC       := AllTrim( hb_ValToStr( cRFC ) )
   IF ! HB_ISNUMERIC( nImporte )
      nImporte := 0
   ENDIF
   IF ! HB_ISHASH( hDoc )
      hDoc := { => }
   ENDIF
   cFolio := AllTrim( hb_ValToStr( hb_HGetDef( hDoc, "folio", "" ) ) )
   IF Empty( cRFC ) .AND. Empty( cIdCliente )
      RETURN .T.
   ENDIF

   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.
   TRY
      // Parametros de la empresa (sin el paso 24: APAGADO)
      IF Val( hb_ValToStr( oConn:QueryValue( ;
            "SELECT COUNT(*) FROM information_schema.columns " + ;
            "WHERE table_schema=DATABASE() AND table_name='cat_empresas' " + ;
            "AND column_name='modo_control_credito'" ) ) ) == 1
         aEmp := oConn:QueryArray( oConn:BuildSQLSt( ;
                    "SELECT modo_control_credito, dias_tolerancia_vencido " + ;
                    "FROM cat_empresas WHERE id_empresa=? LIMIT 1", AppData:cIDCompany ) )
         IF HB_ISARRAY( aEmp ) .AND. Len( aEmp ) > 0
            cModo := Upper( AllTrim( hb_ValToStr( aEmp[ 1, 1 ] ) ) )
            nDias := Val( hb_ValToStr( aEmp[ 1, 2 ] ) )
         ENDIF
      ENDIF
   CATCH oErr
      cModo := "APAGADO"
   END TRY
   IF ! ( cModo == "AVISO" .OR. cModo == "BLOQUEO" )
      oConn:lDisplayErrors := lDisplay
      RETURN .T.
   ENDIF

   TRY
      // Cliente: bloqueado manual y limite
      IF ! Empty( cIdCliente )
         aCli := oConn:QueryArray( oConn:BuildSQLSt( ;
                    "SELECT bloqueado, limite FROM cat_clientes WHERE nif=? AND id_cliente=? LIMIT 1", ;
                    cRFC, cIdCliente ) )
      ELSE
         aCli := oConn:QueryArray( oConn:BuildSQLSt( ;
                    "SELECT bloqueado, limite FROM cat_clientes WHERE nif=? LIMIT 1", cRFC ) )
      ENDIF
      IF HB_ISARRAY( aCli ) .AND. Len( aCli ) > 0
         lBloqueado := ( Upper( AllTrim( hb_ValToStr( aCli[ 1, 1 ] ) ) ) == "SI" )
         nLimite    := Val( hb_ValToStr( aCli[ 1, 2 ] ) )
      ENDIF

      // Cargos vivos del cliente en CxC (facturas y remisiones)
      IF ! Empty( cIdCliente )
         cWhereCli := oConn:BuildSQLSt( "id_cliente=? AND rfc_cliente=?", cIdCliente, cRFC )
      ELSE
         cWhereCli := oConn:BuildSQLSt( "rfc_cliente=?", cRFC )
      ENDIF
      cWhereCli := oConn:BuildSQLSt( "id_empresa=? AND tipo_movimiento='CARGO' " + ;
                      "AND estatus<>'CANCELADO' AND saldo_documento>0 AND folio_factura<>? AND ", ;
                      AppData:cIDCompany, cFolio ) + cWhereCli

      nSaldo := Val( hb_ValToStr( oConn:QueryValue( ;
                   "SELECT IFNULL(SUM(saldo_documento),0) FROM mov_clientes_detalle WHERE " + cWhereCli ) ) )

      aVenc := oConn:QueryArray( ;
                  "SELECT folio_factura, origen, fecha_vencimiento, " + ;
                  "DATEDIFF(CURDATE(), fecha_vencimiento), saldo_documento " + ;
                  "FROM mov_clientes_detalle WHERE " + cWhereCli + ;
                  " AND fecha_vencimiento IS NOT NULL" + ;
                  " AND fecha_vencimiento < DATE_SUB(CURDATE(), INTERVAL " + hb_NToS( Int( nDias ) ) + " DAY)" + ;
                  " ORDER BY fecha_vencimiento" )
   CATCH oErr
      lError := .T.
   END TRY
   oConn:lDisplayErrors := lDisplay
   // Si no se puede revisar (error de base) no se detiene la captura.
   IF lError
      RETURN .T.
   ENDIF

   // ---- Motivos
   IF lBloqueado
      cMotivo += "- El cliente está BLOQUEADO en el catálogo de clientes." + CRLF
   ENDIF
   IF nLimite > 0 .AND. Round( nSaldo + nImporte, 2 ) > nLimite
      cMotivo += "- Saldo " + CreditoMoneda( nSaldo ) + " + este documento " + CreditoMoneda( nImporte ) + ;
                 " excede el límite de " + CreditoMoneda( nLimite ) + " por " + ;
                 CreditoMoneda( nSaldo + nImporte - nLimite ) + "." + CRLF
   ENDIF
   IF HB_ISARRAY( aVenc ) .AND. Len( aVenc ) > 0
      FOR EACH aFila IN aVenc
         nVencido += Val( hb_ValToStr( aFila[ 5 ] ) )
         IF ++nMostrados <= 10
            cLista += "     " + PadR( AllTrim( hb_ValToStr( aFila[ 1 ] ) ), 12 ) + ;
                      IIF( Upper( AllTrim( hb_ValToStr( aFila[ 2 ] ) ) ) == "REMISION", " (remisión)", "" ) + ;
                      " vencida hace " + hb_NToS( Int( Val( hb_ValToStr( aFila[ 4 ] ) ) ) ) + " días, saldo " + ;
                      CreditoMoneda( Val( hb_ValToStr( aFila[ 5 ] ) ) ) + CRLF
         ENDIF
      NEXT
      IF nMostrados > 10
         cLista += "     ... y " + hb_NToS( nMostrados - 10 ) + " más" + CRLF
      ENDIF
      cMotivo += "- Tiene " + hb_NToS( nMostrados ) + " documento(s) vencido(s)" + ;
                 IIF( nDias > 0, " hace más de " + hb_NToS( Int( nDias ) ) + " días", "" ) + ;
                 " por " + CreditoMoneda( nVencido ) + ":" + CRLF + cLista
   ENDIF
   IF Empty( cMotivo )
      RETURN .T.
   ENDIF

   // ---- AVISO: informar y seguir
   IF cModo == "AVISO"
      MsgAlert( "El cliente no cumple con la política de crédito:" + CRLF + CRLF + cMotivo + CRLF + ;
                "(Solo aviso: puede continuar.)", cTitulo )
      RETURN .T.
   ENDIF

   // ---- BLOQUEO: solo con autorizacion, que vale para este documento
   IF ! MsgYesNo( "El cliente no cumple con la política de crédito:" + CRLF + CRLF + cMotivo + CRLF + ;
                  "El documento no se puede grabar sin autorización." + CRLF + ;
                  "¿Desea solicitar la autorización?", cTitulo )
      RETURN .F.
   ENDIF
   hDatos := { "tipo_documento"  => hb_HGetDef( hDoc, "tipo_documento", "" ), ;
               "folio"           => cFolio, ;
               "fecha_documento" => hb_HGetDef( hDoc, "fecha_documento", NIL ), ;
               "id_cliente"      => cIdCliente, ;
               "rfc_cliente"     => cRFC, ;
               "importe"         => nImporte, ;
               "motivo"          => StrTran( StrTran( cMotivo, CRLF, " " ), "     ", " " ) }

RETURN AutorizarOperacion( "LIBERAR_CREDITO", @cAutorizo, hDatos )

//------------------------------------------------------------------------------
STATIC FUNCTION CreditoMoneda( nImporte )
RETURN "$" + AllTrim( Transform( Round( nImporte, 2 ), "999,999,999.99" ) )

//------------------------------------------------------------------------------
// ControlCreditoDocumento( cTipoDoc, cFolio, dFecha, cIdCliente, cRFC, nImporte,
//                          lSoloBloqueo ) -> lPuedeGrabar
//
// Lo que llaman Facturas y Remisiones al grabar o timbrar un documento A CREDITO:
//   - Si el documento ya tiene autorizado_por (se autorizo antes) no se vuelve a
//     revisar: la autorizacion vale para ese documento.
//   - Una factura ya timbrada (uuid) no se revisa.
//   - lSoloBloqueo .T. (antes de timbrar): en modo AVISO no se repite el aviso
//     que ya salio al Aceptar; solo se revisa en BLOQUEO.
//   - Si se autoriza, graba autorizado_por en el documento.
// cTipoDoc: "FACTURA" (facturas_historico) o "REMISION" (remisiones_historico).
//------------------------------------------------------------------------------
FUNCTION ControlCreditoDocumento( cTipoDoc, cFolio, dFecha, cIdCliente, cRFC, nImporte, lSoloBloqueo )
   LOCAL oConn := AppData:oMySQLMain, lDisplay, oErr, aDoc, cTabla, cCampo
   LOCAL cAutorizo := "", lOk

   IF ! HB_ISLOGICAL( lSoloBloqueo )
      lSoloBloqueo := .F.
   ENDIF
   cFolio := AllTrim( hb_ValToStr( cFolio ) )
   IF cTipoDoc == "REMISION"
      cTabla := "remisiones_historico"
      cCampo := "folio_remision"
   ELSE
      cTabla := "facturas_historico"
      cCampo := "folio_factura"
   ENDIF

   IF lSoloBloqueo .AND. ! ( CreditoModo() == "BLOQUEO" )
      RETURN .T.
   ENDIF

   // Ya autorizado o ya timbrado: no se revisa otra vez.
   IF ! Empty( cFolio ) .AND. CreditoTieneColumna( cTabla, "autorizado_por" )
      lDisplay := oConn:lDisplayErrors
      oConn:lDisplayErrors := .F.
      TRY
         aDoc := oConn:QueryArray( oConn:BuildSQLSt( ;
                    "SELECT autorizado_por" + IIF( cTipoDoc == "REMISION", ", ''", ", uuid" ) + ;
                    " FROM " + cTabla + " WHERE id_empresa=? AND " + cCampo + "=? LIMIT 1", ;
                    AppData:cIDCompany, cFolio ) )
      CATCH oErr
         aDoc := {}
      END TRY
      oConn:lDisplayErrors := lDisplay
      IF HB_ISARRAY( aDoc ) .AND. Len( aDoc ) > 0
         IF ! Empty( AllTrim( hb_ValToStr( aDoc[ 1, 1 ] ) ) ) .OR. ;
            ( HB_ISCHAR( aDoc[ 1, 2 ] ) .AND. ! Empty( aDoc[ 1, 2 ] ) )
            RETURN .T.
         ENDIF
      ENDIF
   ENDIF

   lOk := RevisarCreditoCliente( cIdCliente, cRFC, nImporte, ;
             { "tipo_documento" => cTipoDoc, "folio" => cFolio, "fecha_documento" => dFecha }, @cAutorizo )

   IF lOk .AND. ! Empty( cAutorizo ) .AND. ! Empty( cFolio ) .AND. CreditoTieneColumna( cTabla, "autorizado_por" )
      lDisplay := oConn:lDisplayErrors
      oConn:lDisplayErrors := .F.
      TRY
         oConn:Execute( oConn:BuildSQLSt( ;
            "UPDATE " + cTabla + " SET autorizado_por=? WHERE id_empresa=? AND " + cCampo + "=?", ;
            Left( cAutorizo, 30 ), AppData:cIDCompany, cFolio ) )
      CATCH oErr
      END TRY
      oConn:lDisplayErrors := lDisplay
   ENDIF

RETURN lOk

//------------------------------------------------------------------------------
// Modo de control de credito de la empresa (APAGADO si no existe el paso 24).
//------------------------------------------------------------------------------
FUNCTION CreditoModo()
   LOCAL oConn := AppData:oMySQLMain, lDisplay, oErr, cModo := "APAGADO", xModo

   IF ! CreditoTieneColumna( "cat_empresas", "modo_control_credito" )
      RETURN cModo
   ENDIF
   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.
   TRY
      xModo := oConn:QueryValue( oConn:BuildSQLSt( ;
                  "SELECT modo_control_credito FROM cat_empresas WHERE id_empresa=? LIMIT 1", AppData:cIDCompany ) )
      IF HB_ISCHAR( xModo )
         cModo := Upper( AllTrim( xModo ) )
      ENDIF
   CATCH oErr
   END TRY
   oConn:lDisplayErrors := lDisplay

RETURN cModo

//------------------------------------------------------------------------------
STATIC FUNCTION CreditoTieneColumna( cTabla, cColumna )
   LOCAL xCuenta

   xCuenta := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                 "SELECT COUNT(*) FROM information_schema.columns " + ;
                 "WHERE table_schema=DATABASE() AND table_name=? AND column_name=?", cTabla, cColumna ) )

RETURN Val( hb_ValToStr( xCuenta ) ) == 1
