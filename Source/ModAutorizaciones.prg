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

// Usuario identificado con PIN en cada pantalla (UsuarioSesion): { cPantalla => hUsu }.
STATIC s_hSesion := NIL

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
            AvisoGrande( cMsg, cTitulo )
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
         AvisoGrande( IIF( lConPIN, "PIN incorrecto.", "Contraseña incorrecta." ) + " Intente de nuevo.", cTitulo )
      ENDIF
   NEXT

   AvisoGrande( IIF( lConPIN, "PIN incorrecto.", "Contraseña incorrecta." ) + ;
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
         AvisoGrande( "PIN incorrecto. Intente de nuevo.", cTitulo )
      ENDIF
   NEXT
   AvisoGrande( "PIN incorrecto.", cTitulo )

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
// USUARIO DE CADA PANTALLA (etapa 2, pasos 4 y 5)
//   IdentificarUsuarioPantalla( cPantalla, cTitulo ) -> lOk   al abrir la pantalla
//   UsuarioSesion( cPantalla [, hUsu] ) -> hUsu o NIL         quien la abrio
//   UsuarioQueCaptura( cTitulo ) -> cUsuario / "" / NIL       al grabar un documento
//   BitacoraRegistro( cOperacion, cUsuario, hDatos )          algo que hizo un usuario
// Sin usuarios activos no se pide nada: todo sigue como antes.
//------------------------------------------------------------------------------
FUNCTION UsuarioSesion( cPantalla, hUsu )

   IF s_hSesion == NIL
      s_hSesion := { => }
   ENDIF
   cPantalla := Upper( AllTrim( hb_ValToStr( cPantalla ) ) )
   IF PCount() > 1
      s_hSesion[ cPantalla ] := hUsu
   ENDIF

RETURN hb_HGetDef( s_hSesion, cPantalla, NIL )

// Si quien abrio la pantalla con su PIN es VENDEDOR, condicion SQL para que vea
// solo lo suyo: " AND TRIM(cCampo) IN ('00005','5')" (la clave puede estar con o
// sin ceros). Vendedor sin clave: " AND 1=0" (no ve nada, en vez de ver todo).
// Los demas roles, o sin usuarios activos: "". Ejemplo: Cobranza PPD con
// FiltroVendedorSesion( "FACTURAS", "h.id_vendedor" ).
FUNCTION FiltroVendedorSesion( cPantalla, cCampo )
   LOCAL hUsu := UsuarioSesion( cPantalla ), cVend, cNum

   IF ! HB_ISHASH( hUsu ) .OR. ! hb_HGetDef( hUsu, "rol", "" ) == "VENDEDOR"
      RETURN ""
   ENDIF
   cVend := StrTran( AllTrim( hb_ValToStr( hb_HGetDef( hUsu, "id_vendedor", "" ) ) ), "'", "''" )
   IF Empty( cVend ) .OR. cVend == "NIL"
      RETURN " AND 1=0 "
   ENDIF
   cNum := IIF( Val( cVend ) > 0, hb_NToS( Val( cVend ) ), cVend )

RETURN " AND TRIM(" + cCampo + ") IN ('" + cVend + "','" + cNum + "') "

// Clave de vendedor de quien abrio la pantalla con su PIN si su rol es VENDEDOR
// ("" si no tiene clave); NIL con otro rol o sin usuarios activos.
FUNCTION ClaveVendedorSesion( cPantalla )
   LOCAL hUsu := UsuarioSesion( cPantalla ), cVend

   IF ! HB_ISHASH( hUsu ) .OR. ! hb_HGetDef( hUsu, "rol", "" ) == "VENDEDOR"
      RETURN NIL
   ENDIF
   cVend := AllTrim( hb_ValToStr( hb_HGetDef( hUsu, "id_vendedor", "" ) ) )

RETURN IIF( cVend == "NIL", "", cVend )


// Al abrir una pantalla: con usuarios activos pide el PIN y guarda al usuario.
// .F. si no se identifica (la pantalla no se abre).
FUNCTION IdentificarUsuarioPantalla( cPantalla, cTitulo )
   LOCAL hUsu

   IF ! UsuariosHayActivos()
      UsuarioSesion( cPantalla, NIL )
      RETURN .T.
   ENDIF
   hUsu := PedirUsuarioPIN( cTitulo )
   UsuarioSesion( cPantalla, hUsu )

RETURN hUsu != NIL

// Al grabar: con usuarios activos pide el PIN de quien captura y devuelve su
// usuario; "" si la empresa no tiene usuarios; NIL si cancela o falla el PIN.
FUNCTION UsuarioQueCaptura( cTitulo )
   LOCAL hUsu

   IF ! UsuariosHayActivos()
      RETURN ""
   ENDIF
   hUsu := PedirUsuarioPIN( cTitulo )

RETURN IIF( hUsu == NIL, NIL, hUsu[ "usuario" ] )

// Deja en bitacora_autorizaciones algo que hizo un usuario (no es una
// autorizacion), por ejemplo el cambio de vendedor de un documento.
FUNCTION BitacoraRegistro( cOperacion, cUsuario, hDatos )

   IF ! HB_ISHASH( hDatos )
      hDatos := { => }
   ENDIF
   cUsuario := AllTrim( hb_ValToStr( IIF( cUsuario == NIL, "", cUsuario ) ) )

RETURN AutorizacionBitacora( cOperacion, "REGISTRO", cUsuario, hDatos, IIF( Empty( cUsuario ), "EQUIPO", "PIN" ) )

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
      AvisoGrande( "El cliente no cumple con la política de crédito:" + CRLF + CRLF + cMotivo + CRLF + ;
                "(Solo aviso: puede continuar.)", cTitulo )
      RETURN .T.
   ENDIF

   // ---- BLOQUEO: solo con autorizacion, que vale para este documento
   IF ! PreguntaGrande( "El cliente no cumple con la política de crédito:" + CRLF + CRLF + cMotivo + CRLF + ;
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

//------------------------------------------------------------------------------
// PANTALLA DE USUARIOS (control de credito, etapa 2, paso 3). Se arma en codigo.
//   UsuariosCFDI() -> NIL     (boton "Usuarios y PIN" en Empresas, pestana
//                              Cuentas por cobrar)
// Entrada: sin usuarios activos, la contrasena de CxC; con usuarios, el PIN de
// un ADMINISTRADOR o la contrasena de CxC (respaldo).
// Alta, modificar (nombre, rol, vendedor), cambiar PIN, baja y reactivar. No se
// borra a nadie: la baja deja activo='NO'. El PIN no se repite en la empresa.
//------------------------------------------------------------------------------
#define USU_ANCHO   900
#define USU_ALTO    560
#define USU_MARGEN  16
#define USU_TITULO  "Usuarios y PIN"

FUNCTION UsuariosCFDI()

   LOCAL oForm, oPanel, oLV, oFont, oFontB, oFontTit, h, nY, nX, cQuien

   IF ! UsuariosTablaExiste()
      AvisoGrande( "Falta actualizar la estructura de la base de datos (paso 30: usuarios con PIN)." + CRLF + ;
                   "Salga del sistema y vuelva a entrar; si el aviso sigue, revise el log de estructura.", ;
                   USU_TITULO )
      RETURN NIL
   ENDIF
   cQuien := UsuEntrada()
   IF Empty( cQuien )
      RETURN NIL
   ENDIF

   h := { "filas" => {}, "quien" => cQuien, "vend" => UsuVendedores() }

   oFont    := TFont():Create( "Segoe UI", 10, 0, 400 )
   oFontB   := TFont():Create( "Segoe UI", 10, 0, 700 )
   oFontTit := TFont():Create( "Segoe UI", 14, 0, 700 )

   WITH OBJECT oForm := TForm():New( Application:oMainForm )
      :SetClientSize( USU_ANCHO, USU_ALTO )
      :cText     := USU_TITULO
      :lCentered := .T.
      :Create()
   END

   nY := 12
   WITH OBJECT TLabel():New( oForm )
      :SetBounds( USU_MARGEN, nY, USU_ANCHO - 2 * USU_MARGEN, 28 )
      :cText := "Usuarios que autorizan con PIN"
      :lParentFont := .F.
      :oFont := oFontTit
      :Create()
   END
   nY += 32

   WITH OBJECT TLabel():New( oForm )
      :SetBounds( USU_MARGEN, nY, USU_ANCHO - 2 * USU_MARGEN, 78 )
      :cText := "Cada persona se identifica con su PIN (de 4 a 8 dígitos; no se repite). El rol dice qué puede autorizar: " + ;
                "ADMINISTRADOR, todo y entra aquí; ENCARGADO, crédito, cancelaciones, devoluciones y reportes; " + ;
                "CONTADORA, lo del encargado más liquidar sin complemento y descartar facturas; VENDEDOR, solo captura " + ;
                "y ve lo suyo." + CRLF + ;
                "Mientras no haya usuarios activos todo se autoriza con la contraseña de Cuentas por Cobrar, que " + ;
                "sigue sirviendo siempre como llave del administrador."
      :lParentFont := .F.
      :oFont := oFont
      :lMultiLine := .T.
      :lAutoSize := .F.
      :nClrText := RGB( 90, 90, 90 )
      :Create()
   END
   nY += 84

   WITH OBJECT oLV := TListView():New( oForm )
      :SetBounds( USU_MARGEN, nY, USU_ANCHO - 2 * USU_MARGEN, USU_ALTO - nY - 72 )
      :lParentFont := .F.
      :oFont := oFont
      :lFullRowSelect := .T.
      :lGridLines := .T.
      :lSingleSel := .T.
      :Create()
   END
   oLV:nView := lvDETAILS
   oLV:AddColumn( "Usuario", 120 )
   oLV:AddColumn( "Nombre", 230 )
   oLV:AddColumn( "Rol", 120 )
   oLV:AddColumn( "Vendedor", 190 )
   oLV:AddColumn( "Activo", 60 )
   oLV:AddColumn( "Último cambio", 140 )
   oLV:OnDblClick := {|| UsuModificar( h ) }
   h[ "lv" ] := oLV

   WITH OBJECT oPanel := TPanel():New( oForm )
      :SetBounds( 0, USU_ALTO - 60, USU_ANCHO, 60 )
      :nAlign := alBOTTOM
      :Create()
   END

   nX := USU_MARGEN
   WITH OBJECT TButton():New( oPanel )
      :SetBounds( nX, 12, 120, 36 )
      :cText := "Nuevo"
      :lParentFont := .F.
      :oFont := oFontB
      :OnClick := {|| UsuNuevo( h ) }
      :Create()
   END
   nX += 128
   WITH OBJECT TButton():New( oPanel )
      :SetBounds( nX, 12, 120, 36 )
      :cText := "Modificar"
      :lParentFont := .F.
      :oFont := oFont
      :OnClick := {|| UsuModificar( h ) }
      :Create()
   END
   nX += 128
   WITH OBJECT TButton():New( oPanel )
      :SetBounds( nX, 12, 130, 36 )
      :cText := "Cambiar PIN"
      :lParentFont := .F.
      :oFont := oFont
      :OnClick := {|| UsuCambiarPIN( h ) }
      :Create()
   END
   nX += 138
   WITH OBJECT TButton():New( oPanel )
      :SetBounds( nX, 12, 170, 36 )
      :cText := "Dar de baja / Reactivar"
      :lParentFont := .F.
      :oFont := oFont
      :OnClick := {|| UsuBajaReactivar( h ) }
      :Create()
   END

   WITH OBJECT TButton():New( oPanel )
      :SetBounds( USU_ANCHO - USU_MARGEN - 120, 12, 120, 36 )
      :cText := "Cerrar"
      :lParentFont := .F.
      :oFont := oFont
      :nModalResult := mrCANCEL
      :lCancel := .T.
      :Create()
   END

   UsuRefrescar( h )

   oForm:ShowModal()
   oForm:End()

RETURN NIL

//------------------------------------------------------------------------------
// Quien entra a Usuarios: el usuario administrador, "CxC" o "" si no pasa.
//------------------------------------------------------------------------------
STATIC FUNCTION UsuEntrada()

   LOCAL cClave, hUsu, nIntento, lHay := UsuariosHayActivos()

   FOR nIntento := 1 TO AUT_INTENTOS
      cClave := CxCPedirPassword( IIF( lHay, USU_TITULO + " - PIN de administrador o contraseña de CxC", ;
                                             USU_TITULO + " - Contraseña de Cuentas por Cobrar" ) )
      IF cClave == NIL
         RETURN ""
      ENDIF
      IF lHay
         hUsu := UsuarioPorPIN( cClave )
         IF hUsu != NIL
            IF hUsu[ "rol" ] == "ADMINISTRADOR"
               RETURN hUsu[ "usuario" ]
            ENDIF
            AvisoGrande( "Solo un administrador puede entrar a Usuarios.", USU_TITULO )
            RETURN ""
         ENDIF
      ENDIF
      IF CxCComprobarPassword( cClave )
         RETURN "CxC"
      ENDIF
      IF nIntento < AUT_INTENTOS
         AvisoGrande( IIF( lHay, "PIN o contraseña incorrectos.", "Contraseña incorrecta." ) + " Intente de nuevo.", USU_TITULO )
      ENDIF
   NEXT
   AvisoGrande( IIF( lHay, "PIN o contraseña incorrectos.", "Contraseña incorrecta." ), USU_TITULO )

RETURN ""

//------------------------------------------------------------------------------
// Vendedores de cat_empleados: { { clave, nombre }, ... } (vacio si no hay tabla).
//------------------------------------------------------------------------------
STATIC FUNCTION UsuVendedores()

   LOCAL oConn := AppData:oMySQLMain, lDisplay, oErr, aRows := NIL, aVend := {}, a

   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.
   TRY
      aRows := oConn:QueryArray( "SELECT id_empleado, nombre_empleado FROM cat_empleados ORDER BY nombre_empleado" )
   CATCH oErr
      aRows := NIL
   END TRY
   oConn:lDisplayErrors := lDisplay
   IF HB_ISARRAY( aRows )
      FOR EACH a IN aRows
         IF ! Empty( UsuTxt( a[ 1 ] ) )
            AAdd( aVend, { UsuTxt( a[ 1 ] ), UsuTxt( a[ 2 ] ) } )
         ENDIF
      NEXT
   ENDIF

RETURN aVend

//------------------------------------------------------------------------------
// Lee los usuarios de la empresa y llena la lista (activos primero).
//------------------------------------------------------------------------------
STATIC FUNCTION UsuRefrescar( h )

   LOCAL oConn := AppData:oMySQLMain, aRows, hRow, hF, oLV := h[ "lv" ], n, cVend, cCambio

   h[ "filas" ] := {}
   aRows := oConn:QueryArrayHash( oConn:BuildSQLSt( ;
               "SELECT id, usuario, nombre, rol, id_vendedor, activo, fecha_alta, alta_por, " + ;
               "fecha_cambio, cambio_por FROM usuarios_cfdi WHERE id_empresa=? " + ;
               "ORDER BY IF(activo='SI',0,1), usuario", AllTrim( AppData:cIDCompany ) ) )
   IF HB_ISARRAY( aRows )
      FOR EACH hRow IN aRows
         AAdd( h[ "filas" ], { "id"          => hRow[ "id" ], ;
                               "usuario"     => UsuTxt( hRow[ "usuario" ] ), ;
                               "nombre"      => UsuTxt( hRow[ "nombre" ] ), ;
                               "rol"         => Upper( UsuTxt( hRow[ "rol" ] ) ), ;
                               "id_vendedor" => UsuTxt( hRow[ "id_vendedor" ] ), ;
                               "activo"      => Upper( UsuTxt( hRow[ "activo" ] ) ), ;
                               "fecha_alta"  => hRow[ "fecha_alta" ], ;
                               "alta_por"    => UsuTxt( hRow[ "alta_por" ] ), ;
                               "fecha_cambio"=> hRow[ "fecha_cambio" ], ;
                               "cambio_por"  => UsuTxt( hRow[ "cambio_por" ] ) } )
      NEXT
   ENDIF

   oLV:DeleteAllItems()
   FOR EACH hF IN h[ "filas" ]
      cVend := ""
      IF ! Empty( hF[ "id_vendedor" ] )
         n := AScan( h[ "vend" ], {| a | a[ 1 ] == hF[ "id_vendedor" ] } )
         cVend := hF[ "id_vendedor" ] + IIF( n > 0, " " + h[ "vend" ][ n ][ 2 ], "" )
      ENDIF
      IF Empty( hF[ "cambio_por" ] )
         cCambio := UsuFechaTxt( hF[ "fecha_alta" ] ) + IIF( Empty( hF[ "alta_por" ] ), "", " " + hF[ "alta_por" ] )
      ELSE
         cCambio := UsuFechaTxt( hF[ "fecha_cambio" ] ) + " " + hF[ "cambio_por" ]
      ENDIF
      oLV:AddItem( hF[ "usuario" ], 0, 0, 0, ;
                   { hF[ "nombre" ], hF[ "rol" ], cVend, hF[ "activo" ], cCambio }, .F. )
   NEXT

RETURN NIL

//------------------------------------------------------------------------------
// Usuario seleccionado (hash de h["filas"]) o NIL con aviso.
//------------------------------------------------------------------------------
STATIC FUNCTION UsuSeleccionado( h )

   LOCAL aSel := h[ "lv" ]:GetSelection()

   IF Empty( aSel ) .OR. aSel[ 1 ]:nIndex < 1 .OR. aSel[ 1 ]:nIndex > Len( h[ "filas" ] )
      AvisoGrande( "Seleccione un usuario de la lista.", USU_TITULO )
      RETURN NIL
   ENDIF

RETURN h[ "filas" ][ aSel[ 1 ]:nIndex ]

//------------------------------------------------------------------------------
STATIC FUNCTION UsuNuevo( h )

   LOCAL hVal := { "usuario" => "", "nombre" => "", "rol" => "VENDEDOR", "id_vendedor" => "", ;
                   "pin" => "", "pin2" => "" }
   LOCAL cError, cSal, cSQL, oConn := AppData:oMySQLMain

   DO WHILE .T.
      IF ! UsuDialogo( "Nuevo usuario", hVal, h[ "vend" ], .T., .T., .T. )
         RETURN NIL
      ENDIF
      cError := UsuValidar( hVal, 0, .T., .T., .T. )
      IF Empty( cError )
         EXIT
      ENDIF
      AvisoGrande( cError, "Nuevo usuario" )
   ENDDO

   cSal := UsuSal( hVal[ "usuario" ] )
   cSQL := oConn:BuildSQLSt( "INSERT INTO usuarios_cfdi ( id_empresa, usuario, nombre, rol, id_vendedor, " + ;
              "pin_sal, pin_hash, activo, fecha_alta, alta_por ) " + ;
              "VALUES ( ?, ?, ?, ?, ?, ?, SHA2(CONCAT(?,?),256), 'SI', NOW(), ? )", ;
              AllTrim( AppData:cIDCompany ), hVal[ "usuario" ], hVal[ "nombre" ], hVal[ "rol" ], ;
              hVal[ "id_vendedor" ], cSal, cSal, hVal[ "pin" ], h[ "quien" ] )
   IF ! oConn:Execute( cSQL )
      AvisoGrande( "No se pudo dar de alta el usuario " + hVal[ "usuario" ] + ".", "Nuevo usuario" )
   ENDIF
   UsuRefrescar( h )

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION UsuModificar( h )

   LOCAL hF := UsuSeleccionado( h ), hVal, cError, cSQL, oConn := AppData:oMySQLMain

   IF hF == NIL
      RETURN NIL
   ENDIF
   hVal := { "usuario" => hF[ "usuario" ], "nombre" => hF[ "nombre" ], "rol" => hF[ "rol" ], ;
             "id_vendedor" => hF[ "id_vendedor" ], "pin" => "", "pin2" => "" }

   DO WHILE .T.
      IF ! UsuDialogo( "Modificar usuario " + hF[ "usuario" ], hVal, h[ "vend" ], .F., .T., .F. )
         RETURN NIL
      ENDIF
      cError := UsuValidar( hVal, hF[ "id" ], .F., .F., .T. )
      IF Empty( cError )
         EXIT
      ENDIF
      AvisoGrande( cError, "Modificar usuario" )
   ENDDO

   IF hF[ "activo" ] == "SI" .AND. hF[ "rol" ] == "ADMINISTRADOR" .AND. hVal[ "rol" ] != "ADMINISTRADOR"
      IF ! UsuConfirmarSinAdmin( hF )
         RETURN NIL
      ENDIF
   ENDIF

   cSQL := oConn:BuildSQLSt( "UPDATE usuarios_cfdi SET nombre=?, rol=?, id_vendedor=?, " + ;
              "fecha_cambio=NOW(), cambio_por=? WHERE id=? AND id_empresa=?", ;
              hVal[ "nombre" ], hVal[ "rol" ], hVal[ "id_vendedor" ], h[ "quien" ], ;
              hF[ "id" ], AllTrim( AppData:cIDCompany ) )
   IF ! oConn:Execute( cSQL )
      AvisoGrande( "No se pudo modificar el usuario " + hF[ "usuario" ] + ".", "Modificar usuario" )
   ENDIF
   UsuRefrescar( h )

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION UsuCambiarPIN( h )

   LOCAL hF := UsuSeleccionado( h ), hVal, cError, cSal, cSQL, oConn := AppData:oMySQLMain

   IF hF == NIL
      RETURN NIL
   ENDIF
   hVal := { "usuario" => hF[ "usuario" ], "nombre" => hF[ "nombre" ], "rol" => hF[ "rol" ], ;
             "id_vendedor" => hF[ "id_vendedor" ], "pin" => "", "pin2" => "" }

   DO WHILE .T.
      IF ! UsuDialogo( "Cambiar PIN de " + hF[ "usuario" ], hVal, h[ "vend" ], .F., .F., .T. )
         RETURN NIL
      ENDIF
      cError := UsuValidar( hVal, hF[ "id" ], .F., .T., .F. )
      IF Empty( cError )
         EXIT
      ENDIF
      AvisoGrande( cError, "Cambiar PIN" )
   ENDDO

   cSal := UsuSal( hF[ "usuario" ] )
   cSQL := oConn:BuildSQLSt( "UPDATE usuarios_cfdi SET pin_sal=?, pin_hash=SHA2(CONCAT(?,?),256), " + ;
              "fecha_cambio=NOW(), cambio_por=? WHERE id=? AND id_empresa=?", ;
              cSal, cSal, hVal[ "pin" ], h[ "quien" ], hF[ "id" ], AllTrim( AppData:cIDCompany ) )
   IF oConn:Execute( cSQL )
      InfoGrande( "El PIN de " + hF[ "usuario" ] + " se cambió.", "Cambiar PIN" )
   ELSE
      AvisoGrande( "No se pudo cambiar el PIN de " + hF[ "usuario" ] + ".", "Cambiar PIN" )
   ENDIF
   UsuRefrescar( h )

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION UsuBajaReactivar( h )

   LOCAL hF := UsuSeleccionado( h ), lBaja, cSQL, oConn := AppData:oMySQLMain, cPregunta
   LOCAL hVal, cError, cSal

   IF hF == NIL
      RETURN NIL
   ENDIF
   lBaja := ( hF[ "activo" ] == "SI" )
   IF lBaja
      cPregunta := "¿Dar de baja a " + hF[ "usuario" ] + IIF( Empty( hF[ "nombre" ] ), "", " (" + hF[ "nombre" ] + ")" ) + ;
                   "?" + CRLF + CRLF + "Su PIN deja de funcionar. Se puede reactivar después."
   ELSE
      cPregunta := "¿Reactivar a " + hF[ "usuario" ] + IIF( Empty( hF[ "nombre" ] ), "", " (" + hF[ "nombre" ] + ")" ) + ;
                   "?" + CRLF + CRLF + "Se le asigna un PIN nuevo."
   ENDIF
   IF ! PreguntaGrande( cPregunta, USU_TITULO, IIF( lBaja, "Dar de baja", "Reactivar" ), "Cancelar", lBaja )
      RETURN NIL
   ENDIF
   IF lBaja .AND. hF[ "rol" ] == "ADMINISTRADOR"
      IF ! UsuConfirmarSinAdmin( hF )
         RETURN NIL
      ENDIF
   ENDIF
   IF lBaja
      cSQL := oConn:BuildSQLSt( "UPDATE usuarios_cfdi SET activo='NO', fecha_cambio=NOW(), cambio_por=? " + ;
                 "WHERE id=? AND id_empresa=?", h[ "quien" ], hF[ "id" ], AllTrim( AppData:cIDCompany ) )
   ELSE
      // Los PIN se guardan cifrados con sal distinta: no se puede saber si el que
      // tenia ya lo usa otro activo. Al reactivar se le da un PIN nuevo.
      hVal := { "usuario" => hF[ "usuario" ], "nombre" => hF[ "nombre" ], "rol" => hF[ "rol" ], ;
                "id_vendedor" => hF[ "id_vendedor" ], "pin" => "", "pin2" => "" }
      DO WHILE .T.
         IF ! UsuDialogo( "PIN nuevo de " + hF[ "usuario" ], hVal, h[ "vend" ], .F., .F., .T. )
            RETURN NIL
         ENDIF
         cError := UsuValidar( hVal, hF[ "id" ], .F., .T., .F. )
         IF Empty( cError )
            EXIT
         ENDIF
         AvisoGrande( cError, USU_TITULO )
      ENDDO
      cSal := UsuSal( hF[ "usuario" ] )
      cSQL := oConn:BuildSQLSt( "UPDATE usuarios_cfdi SET activo='SI', pin_sal=?, " + ;
                 "pin_hash=SHA2(CONCAT(?,?),256), fecha_cambio=NOW(), cambio_por=? " + ;
                 "WHERE id=? AND id_empresa=?", cSal, cSal, hVal[ "pin" ], h[ "quien" ], ;
                 hF[ "id" ], AllTrim( AppData:cIDCompany ) )
   ENDIF
   IF ! oConn:Execute( cSQL )
      AvisoGrande( "No se pudo actualizar el usuario " + hF[ "usuario" ] + ".", USU_TITULO )
   ENDIF
   UsuRefrescar( h )

RETURN NIL

//------------------------------------------------------------------------------
// Si hF es el ultimo administrador activo, pregunta antes de quitarlo.
//------------------------------------------------------------------------------
STATIC FUNCTION UsuConfirmarSinAdmin( hF )

   LOCAL nOtros

   nOtros := Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                "SELECT COUNT(*) FROM usuarios_cfdi WHERE id_empresa=? AND activo='SI' " + ;
                "AND rol='ADMINISTRADOR' AND id<>?", AllTrim( AppData:cIDCompany ), hF[ "id" ] ) ) ) )
   IF nOtros > 0
      RETURN .T.
   ENDIF

RETURN PreguntaGrande( hF[ "usuario" ] + " es el único administrador activo." + CRLF + CRLF + ;
                       "Si continúa, solo la contraseña de Cuentas por Cobrar podrá entrar a Usuarios.", ;
                       USU_TITULO, "Continuar", "Cancelar", .T. )

//------------------------------------------------------------------------------
// Revisa los datos capturados. Devuelve "" si estan bien o el motivo.
//   nId: id del usuario que se modifica (0 = nuevo). lDatos: nombre, rol y vendedor.
//------------------------------------------------------------------------------
STATIC FUNCTION UsuValidar( hVal, nId, lNuevo, lConPIN, lDatos )

   LOCAL oConn := AppData:oMySQLMain, cEmp := AllTrim( AppData:cIDCompany ), n

   IF lNuevo
      IF Empty( hVal[ "usuario" ] )
         RETURN "Escriba el usuario (una clave corta, por ejemplo JPEREZ)."
      ENDIF
      IF Len( hVal[ "usuario" ] ) > 30
         RETURN "El usuario puede tener hasta 30 letras."
      ENDIF
      FOR n := 1 TO Len( hVal[ "usuario" ] )
         IF ! SubStr( hVal[ "usuario" ], n, 1 ) $ "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789._-"
            RETURN "El usuario solo puede llevar letras sin acento, números, punto, guion y guion bajo (sin espacios)."
         ENDIF
      NEXT
      IF Val( hb_ValToStr( oConn:QueryValue( oConn:BuildSQLSt( ;
            "SELECT COUNT(*) FROM usuarios_cfdi WHERE id_empresa=? AND usuario=?", cEmp, hVal[ "usuario" ] ) ) ) ) > 0
         RETURN "Ya existe el usuario " + hVal[ "usuario" ] + " (activo o dado de baja)."
      ENDIF
   ENDIF
   IF lDatos
      IF Len( hVal[ "nombre" ] ) > 80
         RETURN "El nombre puede tener hasta 80 letras."
      ENDIF
      IF hVal[ "rol" ] == "VENDEDOR" .AND. Empty( hVal[ "id_vendedor" ] )
         RETURN "Un usuario VENDEDOR necesita su vendedor (para ver solo lo suyo)."
      ENDIF
   ENDIF
   IF lConPIN
      IF ! UsuarioPINValido( hVal[ "pin" ] )
         RETURN "El PIN debe tener de 4 a 8 dígitos, solo números."
      ENDIF
      IF ! ( hVal[ "pin" ] == hVal[ "pin2" ] )
         RETURN "El PIN y su confirmación no son iguales."
      ENDIF
      IF Val( hb_ValToStr( oConn:QueryValue( oConn:BuildSQLSt( ;
            "SELECT COUNT(*) FROM usuarios_cfdi WHERE id_empresa=? AND id<>? AND activo='SI' " + ;
            "AND pin_hash=SHA2(CONCAT(pin_sal,?),256)", cEmp, nId, hVal[ "pin" ] ) ) ) ) > 0
         RETURN "Ese PIN ya lo usa otro usuario. Elija otro."
      ENDIF
   ENDIF

RETURN ""

//------------------------------------------------------------------------------
// Ventana de captura. lNuevo: el usuario se puede escribir; lDatos: nombre, rol
// y vendedor; lPIN: PIN y confirmacion. Al aceptar deja los valores en hVal.
//------------------------------------------------------------------------------
STATIC FUNCTION UsuDialogo( cTitulo, hVal, aVend, lNuevo, lDatos, lPIN )

   LOCAL oForm, oPanel, oFont, oFontB, oFontTit, nY, nAlto, lOk, n
   LOCAL oEdUsu, oEdNom, oCbxRol, oCbxVend, oEdPIN, oEdPIN2
   LOCAL aRoles := { "ADMINISTRADOR", "ENCARGADO", "CONTADORA", "VENDEDOR" }
   LOCAL nAncho := 560, nEtq := 150

   oFont    := TFont():Create( "Segoe UI", 11, 0, 400 )
   oFontB   := TFont():Create( "Segoe UI", 11, 0, 700 )
   oFontTit := TFont():Create( "Segoe UI", 14, 0, 700 )

   nAlto := 20 + 40 + 40 + IIF( lDatos, 3 * 40, 0 ) + IIF( lPIN, 2 * 40 + 24, 0 ) + 20 + 60

   WITH OBJECT oForm := TForm():New( Application:oMainForm )
      :SetClientSize( nAncho, nAlto )
      :cText     := cTitulo
      :lCentered := .T.
      :Create()
   END

   nY := 20
   WITH OBJECT TLabel():New( oForm )
      :SetBounds( USU_MARGEN, nY, nAncho - 2 * USU_MARGEN, 30 )
      :cText := cTitulo
      :lParentFont := .F.
      :oFont := oFontTit
      :nClrText := RGB( 20, 50, 100 )
      :Create()
   END
   nY += 40

   UsuEtiqueta( oForm, "Usuario", nY, nEtq, oFont )
   WITH OBJECT oEdUsu := TEdit():New( oForm )
      :SetBounds( USU_MARGEN + nEtq, nY, 220, 30 )
      :lParentFont := .F.
      :oFont := oFontB
      :Value := hVal[ "usuario" ]
      :lEnabled := lNuevo
      :Create()
   END
   nY += 40

   IF lDatos
      UsuEtiqueta( oForm, "Nombre", nY, nEtq, oFont )
      WITH OBJECT oEdNom := TEdit():New( oForm )
         :SetBounds( USU_MARGEN + nEtq, nY, nAncho - 2 * USU_MARGEN - nEtq, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :Value := hVal[ "nombre" ]
         :Create()
      END
      nY += 40

      UsuEtiqueta( oForm, "Rol", nY, nEtq, oFont )
      WITH OBJECT oCbxRol := TCombobox():New( oForm )
         :SetBounds( USU_MARGEN + nEtq, nY, 220, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :nStyle := csDROPDOWNLIST
         :Create()
      END
      FOR n := 1 TO Len( aRoles )
         oCbxRol:AddItem( aRoles[ n ] )
      NEXT
      oCbxRol:nIndex := Max( 1, AScan( aRoles, hVal[ "rol" ] ) )
      nY += 40

      UsuEtiqueta( oForm, "Vendedor", nY, nEtq, oFont )
      WITH OBJECT oCbxVend := TCombobox():New( oForm )
         :SetBounds( USU_MARGEN + nEtq, nY, nAncho - 2 * USU_MARGEN - nEtq, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :nStyle := csDROPDOWNLIST
         :Create()
      END
      oCbxVend:AddItem( "(ninguno)" )
      FOR n := 1 TO Len( aVend )
         oCbxVend:AddItem( aVend[ n ][ 1 ] + "  " + aVend[ n ][ 2 ] )
      NEXT
      n := AScan( aVend, {| a | a[ 1 ] == hVal[ "id_vendedor" ] } )
      oCbxVend:nIndex := n + 1
      nY += 40
   ENDIF

   IF lPIN
      UsuEtiqueta( oForm, "PIN", nY, nEtq, oFont )
      WITH OBJECT oEdPIN := TEdit():New( oForm )
         :SetBounds( USU_MARGEN + nEtq, nY, 140, 30 )
         :lParentFont := .F.
         :oFont := oFontB
         :lPassword := .T.
         :Value := ""
         :Create()
      END
      nY += 40
      UsuEtiqueta( oForm, "Confirmar PIN", nY, nEtq, oFont )
      WITH OBJECT oEdPIN2 := TEdit():New( oForm )
         :SetBounds( USU_MARGEN + nEtq, nY, 140, 30 )
         :lParentFont := .F.
         :oFont := oFontB
         :lPassword := .T.
         :Value := ""
         :Create()
      END
      nY += 36
      WITH OBJECT TLabel():New( oForm )
         :SetBounds( USU_MARGEN + nEtq, nY, nAncho - 2 * USU_MARGEN - nEtq, 22 )
         :cText := "De 4 a 8 dígitos. No puede repetirse con el de otro usuario."
         :lParentFont := .F.
         :oFont := TFont():Create( "Segoe UI", 9, 0, 400 )
         :nClrText := RGB( 90, 90, 90 )
         :Create()
      END
   ENDIF

   WITH OBJECT oPanel := TPanel():New( oForm )
      :SetBounds( 0, nAlto - 60, nAncho, 60 )
      :nAlign := alBOTTOM
      :Create()
   END
   WITH OBJECT TButton():New( oPanel )
      :SetBounds( nAncho - USU_MARGEN - 140, 12, 140, 36 )
      :cText := "Guardar"
      :lParentFont := .F.
      :oFont := oFontB
      :nModalResult := mrOK
      :lDefault := .T.
      :Create()
   END
   WITH OBJECT TButton():New( oPanel )
      :SetBounds( nAncho - USU_MARGEN - 140 - 16 - 120, 12, 120, 36 )
      :cText := "Cancelar"
      :lParentFont := .F.
      :oFont := oFont
      :nModalResult := mrCANCEL
      :lCancel := .T.
      :Create()
   END

   DO CASE
   CASE lNuevo
      oEdUsu:SetFocus()
   CASE lDatos
      oEdNom:SetFocus()
   CASE lPIN
      oEdPIN:SetFocus()
   ENDCASE

   oForm:ShowModal()
   lOk := ( oForm:nModalResult == mrOK )
   IF lOk
      IF lNuevo
         hVal[ "usuario" ] := Upper( AllTrim( UsuTxt( oEdUsu:Value ) ) )
      ENDIF
      IF lDatos
         hVal[ "nombre" ] := AllTrim( UsuTxt( oEdNom:Value ) )
         hVal[ "rol" ]    := aRoles[ Max( 1, oCbxRol:nIndex ) ]
         n := oCbxVend:nIndex - 1
         hVal[ "id_vendedor" ] := IIF( n >= 1 .AND. n <= Len( aVend ), aVend[ n ][ 1 ], "" )
      ENDIF
      IF lPIN
         hVal[ "pin" ]  := AllTrim( UsuTxt( oEdPIN:Value ) )
         hVal[ "pin2" ] := AllTrim( UsuTxt( oEdPIN2:Value ) )
      ENDIF
   ENDIF
   oForm:End()

RETURN lOk

//------------------------------------------------------------------------------
STATIC FUNCTION UsuEtiqueta( oForm, cTexto, nY, nAncho, oFont )

   WITH OBJECT TLabel():New( oForm )
      :SetBounds( USU_MARGEN, nY, nAncho - 10, 30 )
      :cText := cTexto
      :lParentFont := .F.
      :oFont := oFont
      :nVAlignment := vaCENTER
      :lAutoSize := .F.
      :Create()
   END

RETURN NIL

//------------------------------------------------------------------------------
// Sal nueva para el PIN (32 caracteres hexadecimales).
//------------------------------------------------------------------------------
STATIC FUNCTION UsuSal( cUsuario )
RETURN Lower( hb_MD5( hb_ntos( hb_RandomInt( 1, 2147483647 ) ) + hb_TToS( hb_DateTime() ) + ;
                      Str( Seconds(), 12, 3 ) + hb_ValToStr( cUsuario ) ) )

//------------------------------------------------------------------------------
STATIC FUNCTION UsuTxt( x )
RETURN IIF( HB_ISCHAR( x ), AllTrim( x ), IIF( x == NIL, "", AllTrim( hb_ValToStr( x ) ) ) )

//------------------------------------------------------------------------------
STATIC FUNCTION UsuFechaTxt( x )
   DO CASE
   CASE HB_ISDATETIME( x )
      RETURN Left( hb_TToC( x, "dd/mm/yyyy", "hh:mm" ), 16 )
   CASE HB_ISDATE( x )
      RETURN DToC( x )
   CASE HB_ISCHAR( x )
      RETURN Left( x, 16 )
   ENDCASE
RETURN ""
