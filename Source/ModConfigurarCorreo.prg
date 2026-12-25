/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModConfigurarCorreo.prg
 * Descripción:
 * Autor:
 * Fecha: 29/10/2026
 */

#include "Xailer.ch"

// Tipos de servidor SMTP (orden de los elementos de oCbxTipoSMTP).
#define TIPO_SMTP_PERSONALIZADO  1
#define TIPO_SMTP_CPANEL         2
#define TIPO_SMTP_GMAIL          3
#define TIPO_SMTP_OUTLOOK        4
#define TIPO_SMTP_YAHOO          5
#define TIPO_SMTP_ZOHO           6

CLASS TFormConfigCorreo FROM TForm

   COMPONENT oOreganoCard5
   COMPONENT oShape3
   COMPONENT oLabel1
   COMPONENT oCbxProveedor
   COMPONENT oShape4
   COMPONENT oBevel1
   COMPONENT oLabel2
   COMPONENT oLabel4
   COMPONENT oED_Correo
   COMPONENT oED_Password
   COMPONENT oShape5
   COMPONENT oBevel2
   COMPONENT oLabel5
   COMPONENT oLabel8
   COMPONENT oShape7
   COMPONENT oBtnGuardar
   COMPONENT oBtnCancelar
   COMPONENT oShape8
   COMPONENT oBtnProbarConexion
   COMPONENT oBevel3
   COMPONENT oLabel10
   COMPONENT oChkConexion
   COMPONENT oBevel4
   COMPONENT oED_ServidorSMPT
   COMPONENT oLabel7
   COMPONENT oED_Puerto
   COMPONENT oBevel5
   COMPONENT oCbxSeguridad
   COMPONENT oChkSeguridad
   COMPONENT oLblTipoSMTP
   COMPONENT oLblNombre
   COMPONENT oBevelTipo
   COMPONENT oCbxTipoSMTP
   COMPONENT oBevelNombre
   COMPONENT oED_NombreMostrar
   COMPONENT oLblAyudaSMTP

   DATA oFutureSMTP     INIT NIL
   DATA oTaskSMTP       INIT NIL
   DATA lCargando       INIT .F.
   DATA cClientId       INIT ""
   DATA cSecretId       INIT ""
   DATA cToken          INIT ""
   DATA cCorreoOriginal INIT ""
   DATA aSmtpAntes      INIT NIL   // datos SMTP antes de elegir Microsoft / Outlook

   METHOD CreateForm()
   METHOD FormInitialize( oSender )

   METHOD CargarConfiguracion()
   METHOD CbxProveedorChange( oSender, nIndex, nOldIndex )
   METHOD ConfigurarProveedor()
   METHOD BtnGuardarClick( oSender )
   METHOD BtnProbarConexionClick( oSender )
   METHOD FinalizarPruebaSMTP()
   METHOD CbxTipoSMTPChange( oSender, nIndex, nOldIndex )
   METHOD AplicarTipoSMTP( lLlenar )
   METHOD CbxSeguridadChange( oSender, nIndex, nOldIndex )
   METHOD EdDatosChange( oSender )

ENDCLASS

#include "ModConfigurarCorreo.xfm"

//------------------------------------------------------------------------------

METHOD FormInitialize( oSender ) CLASS TFormConfigCorreo

   ::lCargando := .T.

   // ------------------------------------------------------------
   // Proveedores disponibles
   // ------------------------------------------------------------
   ::oCbxProveedor:AddItem( "Gmail" )
   ::oCbxProveedor:AddItem( "Microsoft / Outlook" )
   ::oCbxProveedor:AddItem( "Otro SMTP" )
   ::oCbxProveedor:AddItem( "Correo Oregano" )

   // ------------------------------------------------------------
   // Tipos de servidor SMTP (presets). El orden corresponde a las
   // constantes del CASE de AplicarTipoSMTP().
   // ------------------------------------------------------------
   ::oCbxTipoSMTP:AddItem( "Personalizado" )
   ::oCbxTipoSMTP:AddItem( "Hosting cPanel (mail.su-dominio)" )
   ::oCbxTipoSMTP:AddItem( "Gmail (contraseña de aplicación)" )
   ::oCbxTipoSMTP:AddItem( "Outlook / Hotmail / Office 365" )
   ::oCbxTipoSMTP:AddItem( "Yahoo" )
   ::oCbxTipoSMTP:AddItem( "Zoho" )
   ::oCbxTipoSMTP:nIndex := 1

   // ------------------------------------------------------------
   // Estado inicial
   // ------------------------------------------------------------
   ::oChkConexion:lEnabled := .F.
   ::oChkConexion:lChecked := .F.

   // ------------------------------------------------------------
   // Cargar configuración de la empresa
   // ------------------------------------------------------------
   ::CargarConfiguracion()

   // Mostrar solamente los controles del proveedor seleccionado
   ::ConfigurarProveedor()

   ::lCargando := .F.

RETURN Nil

//------------------------------------------------------------------------------

METHOD CargarConfiguracion() CLASS TFormConfigCorreo

   LOCAL cSQL
   LOCAL aDatos
   LOCAL hCorreo
   LOCAL cProveedor
   LOCAL cSeguridad
   LOCAL nPuerto

   cSQL := "SELECT " + ;
           "user_mail," + ;
           "smtp_server," + ;
           "smtp_port," + ;
           "smtp_user," + ;
           "smtp_password," + ;
           "smtp_ssl," + ;
           "smtp_auntenticar," + ;
           "smtp_seguridad," + ;
           "smtp_nombre_mostrar," + ;
           "mail_proveedor," + ;
           "mail_client_id," + ;
           "mail_secret_id," + ;
           "mail_token " + ;
           "FROM cat_empresas " + ;
           "WHERE id_empresa=?"

   cSQL := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
                                         AppData:cIDCompany )

   aDatos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF Len( aDatos ) == 0

      AvisoGrande( "No se encontró la configuración de la empresa.", ;
               "Configurar correo" )

      RETURN .F.

   ENDIF

   hCorreo := aDatos[ 1 ]

   // Paso 2b: copia cifrada, con respaldo en la columna vieja (ver CorreoCredencial).
   hCorreo[ "smtp_password" ]  := CorreoCredencial( "smtp_password", hCorreo[ "smtp_password" ] )
   hCorreo[ "mail_secret_id" ] := CorreoCredencial( "mail_secret_id", hCorreo[ "mail_secret_id" ] )
   hCorreo[ "mail_token" ]     := CorreoCredencial( "mail_token", hCorreo[ "mail_token" ] )

   // ------------------------------------------------------------
   // Datos comunes
   // ------------------------------------------------------------
   // Sin nMaxLength el campo toma como tope el largo del valor guardado: un
   // servidor o contrasena mas largos se cortaban al escribirlos.
   ::oED_Password:nMaxLength      := 100
   ::oED_ServidorSMPT:nMaxLength  := 150
   ::oED_NombreMostrar:nMaxLength := 100
   ::oED_Correo:Value   := ConfigTexto( hCorreo[ "user_mail" ] )
   ::oED_Password:Value := hCorreo[ "smtp_password" ]
   ::cCorreoOriginal    := ConfigTexto( hCorreo[ "user_mail" ] )

   // ------------------------------------------------------------
   // OAuth
   // ------------------------------------------------------------
   // Obtener automaticamente Client ID / Secret si faltan.
   // Solo para Gmail; nunca modifica mail_token.
   IF Upper( ConfigTexto( hCorreo[ "mail_proveedor" ] ) ) == "GMAIL" .OR. ;
      Upper( ConfigTexto( hCorreo[ "mail_proveedor" ] ) ) == "GOOGLE"
      IF Empty( hCorreo[ "mail_client_id" ] ) .OR. ;
         Empty( hCorreo[ "mail_secret_id" ] )
         Oregano_Google_Asegurar()
         // Recargar valores para el flujo OAuth existente.
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT mail_client_id, mail_secret_id FROM cat_empresas WHERE id_empresa=?", ;
            AppData:cIDCompany )
         aDatos := AppData:oMySQLMain:QueryArrayHash( cSQL )
         IF Len( aDatos ) > 0
            hCorreo[ "mail_client_id" ] := aDatos[ 1 ][ "mail_client_id" ]
            hCorreo[ "mail_secret_id" ] := CorreoCredencial( "mail_secret_id", aDatos[ 1 ][ "mail_secret_id" ] )
         ENDIF
      ENDIF
   ENDIF

   ::cClientId := hCorreo[ "mail_client_id" ]
   ::cSecretId := hCorreo[ "mail_secret_id" ]
   ::cToken    := hCorreo[ "mail_token" ]

   // ------------------------------------------------------------
   // SMTP
   // ------------------------------------------------------------
   nPuerto := Int( Val( hb_ValToStr( hCorreo[ "smtp_port" ] ) ) )
   ::oED_ServidorSMPT:Value  := ConfigTexto( hCorreo[ "smtp_server" ] )
   ::oED_Puerto:Value        := nPuerto
   ::oED_NombreMostrar:Value := ConfigTexto( hCorreo[ "smtp_nombre_mostrar" ] )
   // La ayuda muestra el nombre que se usara si "Mostrar como" queda vacio.
   ::oED_NombreMostrar:cHint := CorreoNombreRemitente( "" )

   ::oChkSeguridad:lChecked := ;
      ( Val( hb_ValToStr( hCorreo[ "smtp_auntenticar" ] ) ) == 1 )

   // smtp_seguridad (paso 12); en configuraciones anteriores se deduce del puerto.
   cSeguridad := Upper( ConfigTexto( hCorreo[ "smtp_seguridad" ] ) )
   IF Empty( cSeguridad )
      cSeguridad := IIF( nPuerto == 587 .OR. nPuerto == 25, "STARTTLS", "SSL" )
   ENDIF
   ::oCbxSeguridad:nIndex := IIF( cSeguridad == "STARTTLS", 2, 1 )

   ::oCbxTipoSMTP:nIndex := ConfigTipoDesdeServidor( ConfigTexto( hCorreo[ "smtp_server" ] ) )
   ::AplicarTipoSMTP( .F. )

   // ------------------------------------------------------------
   // Proveedor
   // ------------------------------------------------------------
   cProveedor := Upper( ConfigTexto( hCorreo[ "mail_proveedor" ] ) )

   DO CASE

      CASE cProveedor == "GMAIL" .OR. cProveedor == "GOOGLE"

         ::oCbxProveedor:nIndex := 1

      CASE cProveedor == "MICROSOFT" .OR. cProveedor == "OUTLOOK" .OR. ;
           ( cProveedor == "SMTP" .AND. ::oCbxTipoSMTP:nIndex == TIPO_SMTP_OUTLOOK )

         ::oCbxProveedor:nIndex := 2

      CASE cProveedor == "SMTP"

         ::oCbxProveedor:nIndex := 3

      CASE cProveedor == "OREGANO"

         ::oCbxProveedor:nIndex := 4

      OTHERWISE

         // Compatibilidad con configuraciones anteriores
         DO CASE

            CASE "GMAIL" $ Upper( ConfigTexto( hCorreo[ "smtp_server" ] ) )

               ::oCbxProveedor:nIndex := 1

            CASE ::oCbxTipoSMTP:nIndex == TIPO_SMTP_OUTLOOK

               ::oCbxProveedor:nIndex := 2

            OTHERWISE

               ::oCbxProveedor:nIndex := 3

         ENDCASE

   ENDCASE

RETURN .T.

//------------------------------------------------------------------------------

METHOD CbxProveedorChange( oSender, nIndex, nOldIndex ) CLASS TFormConfigCorreo

   IF ::lCargando
      RETURN Nil
   ENDIF

   // Microsoft / Outlook se configura como SMTP con los datos de Office 365; se
   // guardan los datos que habia para regresarlos si se elige otro proveedor.
   IF ::oCbxProveedor:nIndex == 2 .AND. ::oCbxTipoSMTP:nIndex != TIPO_SMTP_OUTLOOK
      ::aSmtpAntes := { ::oCbxTipoSMTP:nIndex, ::oED_ServidorSMPT:Value, ;
                        ::oED_Puerto:Value, ::oCbxSeguridad:nIndex, ::oChkSeguridad:lChecked }
      ::oCbxTipoSMTP:nIndex := TIPO_SMTP_OUTLOOK
      ::AplicarTipoSMTP( .T. )
   ELSEIF ::oCbxProveedor:nIndex != 2 .AND. ::aSmtpAntes != NIL .AND. ;
          ::oCbxTipoSMTP:nIndex == TIPO_SMTP_OUTLOOK
      ::oCbxTipoSMTP:nIndex     := ::aSmtpAntes[ 1 ]
      ::oED_ServidorSMPT:Value  := ::aSmtpAntes[ 2 ]
      ::oED_Puerto:Value        := ::aSmtpAntes[ 3 ]
      ::oCbxSeguridad:nIndex    := ::aSmtpAntes[ 4 ]
      ::oChkSeguridad:lChecked  := ::aSmtpAntes[ 5 ]
      ::AplicarTipoSMTP( .F. )                 // solo la ayuda
      ::aSmtpAntes := NIL
   ENDIF

   ::ConfigurarProveedor()

RETURN Nil

//------------------------------------------------------------------------------

METHOD ConfigurarProveedor() CLASS TFormConfigCorreo

   LOCAL lSMTP

   // Microsoft / Outlook (2) y Otro SMTP (3) usan el motor SMTP propio.
   lSMTP := ::oCbxProveedor:nIndex == 2 .OR. ::oCbxProveedor:nIndex == 3

   // Contraseña y bloque de datos: solamente SMTP
   ::oLabel4:lVisible      := lSMTP
   ::oED_Password:lVisible := lSMTP
   ::oShape5:lVisible      := lSMTP

   IF lSMTP
      ::oChkConexion:cText := "Conexión y envío realizados correctamente"
   ELSE
      ::oChkConexion:cText := "Cuenta autorizada y envío realizado correctamente"
   ENDIF

   ::oChkConexion:lChecked := .F.

RETURN Nil

//------------------------------------------------------------------------------
// Tipo de servidor SMTP (preset): llena servidor, puerto y seguridad.

METHOD CbxTipoSMTPChange( oSender, nIndex, nOldIndex ) CLASS TFormConfigCorreo

   IF ::lCargando
      RETURN Nil
   ENDIF

   ::AplicarTipoSMTP( .T. )
   ::oChkConexion:lChecked := .F.

RETURN Nil

//------------------------------------------------------------------------------
// lLlenar: .T. llena servidor/puerto/seguridad; .F. solo actualiza la ayuda.

METHOD AplicarTipoSMTP( lLlenar ) CLASS TFormConfigCorreo

   LOCAL cServidor := ""
   LOCAL nPuerto   := 0
   LOCAL nSeg      := 1          // 1 = SSL/TLS, 2 = STARTTLS
   LOCAL cAyuda    := ""
   LOCAL lAviso    := .F.        // .T. = advertencia (ambar); .F. = orientacion (azul)
   LOCAL cCorreo   := AllTrim( hb_ValToStr( ::oED_Correo:Value ) )

   SWITCH ::oCbxTipoSMTP:nIndex

   CASE TIPO_SMTP_CPANEL
      IF "@" $ cCorreo
         cServidor := "mail." + Lower( SubStr( cCorreo, At( "@", cCorreo ) + 1 ) )
      ENDIF
      nPuerto := 465
      cAyuda  := "Use el servidor que indica cPanel en Cuentas de correo > Conectar dispositivos " + ;
                 "(SSL/TLS segura). El usuario es el correo completo."
      EXIT

   CASE TIPO_SMTP_GMAIL
      cServidor := "smtp.gmail.com"
      nPuerto   := 465
      lAviso    := .T.
      cAyuda    := "IMPORTANTE: Gmail rechaza la contraseña normal. Use una contraseña de aplicación " + ;
                   "(Cuenta de Google > Seguridad > Contraseñas de aplicaciones) o elija el proveedor Gmail."
      EXIT

   CASE TIPO_SMTP_OUTLOOK
      cServidor := "smtp.office365.com"
      nPuerto   := 587
      nSeg      := 2
      lAviso    := .T.
      cAyuda    := "ATENCIÓN: Microsoft está retirando el envío por SMTP con contraseña y puede " + ;
                   "rechazarlo en cualquier momento. Se recomienda usar Gmail o Correo Oregano."
      EXIT

   CASE TIPO_SMTP_YAHOO
      cServidor := "smtp.mail.yahoo.com"
      nPuerto   := 465
      lAviso    := .T.
      cAyuda    := "IMPORTANTE: Yahoo exige una contraseña de aplicación (Seguridad de la cuenta > " + ;
                   "Generar contraseña de aplicación). Con la contraseña normal será rechazado."
      EXIT

   CASE TIPO_SMTP_ZOHO
      cServidor := "smtp.zoho.com"
      nPuerto   := 465
      cAyuda    := "Con verificación en 2 pasos use una contraseña de aplicación de Zoho. " + ;
                   "Cuentas de Europa o India: smtp.zoho.eu / smtp.zoho.in."
      EXIT

   OTHERWISE
      cAyuda := "Escriba los datos que le da su proveedor de correo. " + ;
                "Puerto 465 = SSL/TLS, 587 = STARTTLS."

   ENDSWITCH

   IF lLlenar .AND. nPuerto > 0
      IF ! Empty( cServidor )
         ::oED_ServidorSMPT:Value := cServidor
      ENDIF
      ::oED_Puerto:Value     := nPuerto
      ::oCbxSeguridad:nIndex := nSeg
      ::oChkSeguridad:lChecked := .T.
   ENDIF

   // Advertencia en ambar; orientacion en azul claro (colores 0xBBGGRR).
   IF lAviso
      ::oLblAyudaSMTP:nClrPane := 0xCDF3FF
      ::oLblAyudaSMTP:nClrText := 0x045C85
   ELSE
      ::oLblAyudaSMTP:nClrPane := 0xFAF1E7
      ::oLblAyudaSMTP:nClrText := 0x6E4A0C
   ENDIF
   ::oLblAyudaSMTP:cText := cAyuda
   ::oLblAyudaSMTP:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
// Al cambiar la seguridad se ajusta el puerto si tenía el estándar de la otra.

METHOD CbxSeguridadChange( oSender, nIndex, nOldIndex ) CLASS TFormConfigCorreo

   LOCAL nPuerto := Int( Val( hb_ValToStr( ::oED_Puerto:Value ) ) )

   IF ::lCargando
      RETURN Nil
   ENDIF

   IF ::oCbxSeguridad:nIndex == 2 .AND. nPuerto == 465
      ::oED_Puerto:Value := 587
   ELSEIF ::oCbxSeguridad:nIndex == 1 .AND. nPuerto == 587
      ::oED_Puerto:Value := 465
   ENDIF
   ::oChkConexion:lChecked := .F.

RETURN Nil

//------------------------------------------------------------------------------
// Correo, contrasena, servidor o puerto editados: la prueba anterior ya no vale.

METHOD EdDatosChange( oSender ) CLASS TFormConfigCorreo

   HB_SYMBOL_UNUSED( oSender )

   IF ! ::lCargando
      ::oChkConexion:lChecked := .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGuardarClick( oSender ) CLASS TFormConfigCorreo

   LOCAL cSQL
   LOCAL cProveedor
   LOCAL cCorreo
   LOCAL cServidor
   LOCAL cPassword
   LOCAL cSeguridad
   LOCAL nPuerto
   LOCAL lAuth

   HB_SYMBOL_UNUSED( oSender )

   IF ::oFutureSMTP != NIL
      InfoGrande( "Espere a que termine el envio SMTP.", "Correo" )
      RETURN Nil
   ENDIF

   cCorreo := AllTrim( hb_ValToStr( ::oED_Correo:Value ) )

   IF Empty( cCorreo )

      AvisoGrande( ;
         "Es necesario indicar el correo de la cuenta.", ;
         "Configurar correo" )

      ::oED_Correo:SetFocus()

      RETURN Nil

   ENDIF

   DO CASE

      CASE ::oCbxProveedor:nIndex == 1
         cProveedor := "GMAIL"

      CASE ::oCbxProveedor:nIndex == 2 .OR. ::oCbxProveedor:nIndex == 3
         cProveedor := "SMTP"            // Microsoft / Outlook también va por SMTP

      CASE ::oCbxProveedor:nIndex == 4
         cProveedor := "OREGANO"

      OTHERWISE

         AvisoGrande( ;
            "Seleccione el proveedor de correo.", ;
            "Configurar correo" )

         RETURN Nil

   ENDCASE

   // ----------------------------------------------------------------
   // GMAIL
   //
   // Una cuenta Gmail diferente NO puede guardarse mientras conserve
   // el token OAuth correspondiente a la cuenta anterior.
   //
   // Primero debe pasar por "Probar conexión", donde se realiza OAuth
   // y se publica el nuevo correo + token en una sola operación.
   // ----------------------------------------------------------------
   IF cProveedor == "GMAIL"

      IF Upper( cCorreo ) != Upper( AllTrim( ::cCorreoOriginal ) )

         AvisoGrande( ;
            "La cuenta de Gmail fue modificada." + ;
            CRLF + CRLF + ;
            "Antes de guardar debe utilizar 'Probar conexión' " + ;
            "para autorizar la nueva cuenta con Google." + ;
            CRLF + CRLF + ;
            "La configuración actual de correo de la empresa " + ;
            "permanecerá sin cambios.", ;
            "Autorizar nueva cuenta" )

         ::oChkConexion:lChecked := .F.

         RETURN Nil

      ENDIF

      IF Empty( AllTrim( hb_ValToStr( ::cToken ) ) )

         AvisoGrande( ;
            "La cuenta de Gmail todavía no está autorizada." + ;
            CRLF + CRLF + ;
            "Utilice 'Probar conexión' para autorizarla con Google.", ;
            "Autorizar cuenta Gmail" )

         ::oChkConexion:lChecked := .F.

         RETURN Nil

      ENDIF

      // -------------------------------------------------------------
      // La configuración Gmail ya fue publicada por la autorización
      // OAuth. Aquí solamente confirmamos proveedor/cuenta.
      // -------------------------------------------------------------
      cSQL := "UPDATE cat_empresas SET " + ;
              "user_mail=?," + ;
              "mail_proveedor=? " + ;
              "WHERE id_empresa=?"

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
                 cSQL, ;
                 cCorreo, ;
                 cProveedor, ;
                 AppData:cIDCompany )

      IF ! AppData:oMySQLMain:Execute( cSQL )

         AvisoGrande( ;
            "No fue posible guardar la configuración de correo.", ;
            "Configurar correo" )

         RETURN Nil

      ENDIF

      ::cCorreoOriginal := cCorreo

      InfoGrande( ;
         "La configuración de Gmail fue guardada correctamente." + ;
         CRLF + CRLF + ;
         "Cuenta autorizada:" + CRLF + ;
         cCorreo, ;
         "Configurar correo" )

      ::Close()

      RETURN Nil

   ENDIF

   // ----------------------------------------------------------------
   // Correo Oregano: solamente guardar el proveedor y el correo para
   // respuestas (Reply-To). No modifica credenciales Gmail ni SMTP.
   // ----------------------------------------------------------------
   IF cProveedor == "OREGANO"
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE cat_empresas SET user_mail=?, mail_proveedor=? WHERE id_empresa=?", ;
         cCorreo, "OREGANO", AppData:cIDCompany )
      IF ! AppData:oMySQLMain:Execute( cSQL )
         AvisoGrande( "No fue posible guardar Correo Oregano.", "Correo Oregano" )
         RETURN Nil
      ENDIF
      InfoGrande( "Correo Oregano configurado.", "Correo Oregano" )
      ::Close()
      RETURN Nil
   ENDIF

   // ----------------------------------------------------------------
   // SMTP propio (Otro SMTP y Microsoft / Outlook)
   // ----------------------------------------------------------------
   cServidor  := AllTrim( hb_ValToStr( ::oED_ServidorSMPT:Value ) )
   cPassword  := AllTrim( hb_ValToStr( ::oED_Password:Value ) )
   nPuerto    := Int( Val( hb_ValToStr( ::oED_Puerto:Value ) ) )
   cSeguridad := IIF( ::oCbxSeguridad:nIndex == 2, "STARTTLS", "SSL" )
   lAuth      := ::oChkSeguridad:lChecked

   IF Empty( cServidor ) .OR. " " $ cServidor
      AvisoGrande( "Indique el servidor SMTP (por ejemplo mail.sudominio.com).", "Configurar correo" )
      ::oED_ServidorSMPT:SetFocus()
      RETURN Nil
   ENDIF

   IF nPuerto <= 0 .OR. nPuerto > 65535
      AvisoGrande( "Indique el puerto SMTP (465 con SSL/TLS, 587 con STARTTLS).", "Configurar correo" )
      ::oED_Puerto:SetFocus()
      RETURN Nil
   ENDIF

   IF lAuth .AND. Empty( cPassword )
      AvisoGrande( "Indique la contraseña de la cuenta de correo.", "Configurar correo" )
      ::oED_Password:SetFocus()
      RETURN Nil
   ENDIF

   IF ! ::oChkConexion:lChecked .AND. ;
      ! PreguntaGrande( "Todavía no se ha probado esta configuración." + CRLF + CRLF + ;
                  "Se recomienda usar 'Probar conexión' antes de guardar." + CRLF + CRLF + ;
                  "¿Desea guardarla de todos modos?", "Configurar correo" )
      RETURN Nil
   ENDIF

   // smtp_password (columna vieja) se sigue escribiendo mientras la lean las
   // pantallas anteriores; la copia cifrada va en smtp_password_cif.
   cSQL := "UPDATE cat_empresas SET " + ;
           "user_mail=?," + ;
           "smtp_server=?," + ;
           "smtp_port=?," + ;
           "smtp_user=?," + ;
           "smtp_password=?," + ;
           "smtp_ssl=?," + ;
           "smtp_auntenticar=?," + ;
           "smtp_seguridad=?," + ;
           "smtp_remitente=?," + ;
           "smtp_nombre_mostrar=?," + ;
           "mail_proveedor=? " + ;
           "WHERE id_empresa=?"

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
              cSQL, ;
              cCorreo, ;
              cServidor, ;
              nPuerto, ;
              cCorreo, ;
              IIF( lAuth, cPassword, "" ), ;
              1, ;
              IIF( lAuth, 1, 0 ), ;
              cSeguridad, ;
              cCorreo, ;
              AllTrim( hb_ValToStr( ::oED_NombreMostrar:Value ) ), ;
              cProveedor, ;
              AppData:cIDCompany )

   IF ! AppData:oMySQLMain:Execute( cSQL )

      AvisoGrande( ;
         "No fue posible guardar la configuración de correo." + CRLF + CRLF + ;
         AllTrim( hb_ValToStr( AppData:oMySQLMain:cLastError ) ), ;
         "Configurar correo" )

      RETURN Nil

   ENDIF

   CorreoGuardarCif( "smtp_password", IIF( lAuth, cPassword, "" ) )

   ::cCorreoOriginal := cCorreo

   InfoGrande( ;
      "La configuración de correo fue guardada correctamente." + CRLF + CRLF + ;
      "Servidor: " + cServidor + ":" + hb_NToS( nPuerto ) + " (" + cSeguridad + ")", ;
      "Configurar correo" )

   ::Close()

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnProbarConexionClick( oSender ) CLASS TFormConfigCorreo

   LOCAL oMail
   LOCAL cCorreo
   LOCAL cSQL
   LOCAL cTokenPrueba := ""
   LOCAL lCambioCorreo := .F.
   LOCAL hSMTP
   LOCAL aGoogleEstado
   LOCAL aGoogleDatos
   LOCAL aEmpresa
   LOCAL hEmpresa
   LOCAL cRFC
   LOCAL aResultado
   LOCAL cTextoBtn

   HB_SYMBOL_UNUSED( oSender )

   // ------------------------------------------------------------
   // Cuenta de correo cargada desde cat_empresas.
   // ------------------------------------------------------------
   cCorreo := AllTrim( ::oED_Correo:Value )

   IF Empty( cCorreo )

      AvisoGrande( ;
         "Es necesario indicar primero la cuenta de correo.", ;
         "Prueba de correo" )

      ::oED_Correo:SetFocus()

      RETURN Nil

   ENDIF

   ::oChkConexion:lChecked := .F.

   DO CASE

      //=======================================================================
      // GMAIL
      //=======================================================================
      CASE ::oCbxProveedor:nIndex == 1

         // ------------------------------------------------------------
         // Descargar y almacenar credenciales generales al autorizar Gmail.
         IF Empty( ::cClientId ) .OR. Empty( ::cSecretId )
            aGoogleEstado := Oregano_Google_Asegurar()
            IF ! aGoogleEstado[ 1 ]
               AvisoGrande( aGoogleEstado[ 2 ], "Google OAuth" )
               RETURN Nil
            ENDIF
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT mail_client_id, mail_secret_id FROM cat_empresas WHERE id_empresa=?", ;
               AppData:cIDCompany )
            aGoogleDatos := AppData:oMySQLMain:QueryArrayHash( cSQL )
            IF Len( aGoogleDatos ) > 0
               ::cClientId := aGoogleDatos[ 1 ][ "mail_client_id" ]
               ::cSecretId := CorreoCredencial( "mail_secret_id", aGoogleDatos[ 1 ][ "mail_secret_id" ] )
            ENDIF
         ENDIF

         // ------------------------------------------------------------
         // Validar credenciales OAuth2.
         // ------------------------------------------------------------
         IF ValType( ::cClientId ) != "C" .OR. ;
            Empty( ::cClientId )

            AvisoGrande( ;
               "No se encuentra configurado el Client ID de " + ;
               "Oregano Software para Gmail.", ;
               "Configuración de Gmail" )

            RETURN Nil

         ENDIF

         IF ValType( ::cSecretId ) != "C" .OR. ;
            Empty( ::cSecretId )

            AvisoGrande( ;
               "No se encuentra configurado el Secret ID de " + ;
               "Oregano Software para Gmail.", ;
               "Configuración de Gmail" )

            RETURN Nil

         ENDIF

         // ------------------------------------------------------------
         // Detectar si la cuenta es diferente a la almacenada.
         // Normalmente será la misma cuenta de cat_empresas.
         // ------------------------------------------------------------
         lCambioCorreo := ;
            Upper( cCorreo ) != ;
            Upper( AllTrim( ::cCorreoOriginal ) )

         // ------------------------------------------------------------
         // Recuperar token existente.
         //
         // Si no cambió la cuenta, reutilizamos el token.
         // Si cambió, solicitamos una autorización nueva.
         //
         // NO modificamos todavía el token de MariaDB.
         // ------------------------------------------------------------
         IF ! lCambioCorreo .AND. ValType( ::cToken ) == "C"

            cTokenPrueba := AllTrim( ::cToken )

         ELSE

            cTokenPrueba := ""

         ENDIF

         // ------------------------------------------------------------
         // Sin token: permitir que TGMailSend inicie OAuth2.
         //
         // IMPORTANTE:
         // No debemos mostrar aquí el error de token vacío.
         // El token se obtiene durante la autorización.
         // ------------------------------------------------------------
         IF Empty( cTokenPrueba )

            IF ! PreguntaGrande( ;
               "Es necesario autorizar el acceso a Gmail." + ;
               CRLF + CRLF + ;
               "Se iniciará el proceso de autorización de " + ;
               "Oregano Software con Google." + ;
               CRLF + CRLF + ;
               "Cuenta:" + CRLF + ;
               cCorreo + ;
               CRLF + CRLF + ;
               "La configuración actual de la empresa " + ;
               "permanecerá sin cambios hasta completar " + ;
               "correctamente la autorización y el envío." + ;
               CRLF + CRLF + ;
               "¿Desea continuar?", ;
               "Autorizar cuenta de Gmail" )

               RETURN Nil

            ENDIF

         ENDIF

         // ------------------------------------------------------------
         // Prueba real Gmail OAuth2.
         //
         // TGMailSend recibe el token existente o una cadena
         // vacía para iniciar la autorización.
         // ------------------------------------------------------------
         WITH OBJECT oMail := TGMailSend():New( Self )

            :cClientId := ::cClientId
            :cSecretId := ::cSecretId
            :cToken    := cTokenPrueba

            :cTo      := cCorreo
            :cCC      := ""
            :cBCC     := ""
            :cSubject := "Prueba de correo - Oregano"
            :lHtml    := .F.
            :cText    := ;
               "Correo de prueba enviado correctamente desde Oregano."

            // ---------------------------------------------------------
            // Enviar correo.
            // ---------------------------------------------------------
            IF ! :Send()

               ::oChkConexion:lChecked := .F.

               AvisoGrande( ;
                  "No fue posible enviar el correo de prueba." + ;
                  CRLF + CRLF + ;
                  "Error: " + LTrim( Str( :nError ) ) + ;
                  CRLF + ;
                  :cError, ;
                  "Prueba de correo" )

               RETURN Nil

            ENDIF

            // ---------------------------------------------------------
            // Recuperar token después de OAuth2 / envío.
            // ---------------------------------------------------------
            IF ValType( :cToken ) == "C"

               cTokenPrueba := AllTrim( :cToken )

            ELSE

               cTokenPrueba := ""

            ENDIF

         END WITH

         // ------------------------------------------------------------
         // El envío terminó, pero necesitamos una autorización
         // persistente para las siguientes operaciones.
         // ------------------------------------------------------------
         IF Empty( cTokenPrueba )

            ::oChkConexion:lChecked := .F.

            AvisoGrande( ;
               "El proceso no devolvió un token válido." + ;
               CRLF + CRLF + ;
               "No se modificó la configuración de correo " + ;
               "almacenada en MariaDB.", ;
               "Autorización Gmail" )

            RETURN Nil

         ENDIF

         // ------------------------------------------------------------
         // Guardar correo y autorización.
         //
         // Este UPDATE sólo se ejecuta después de que Send()
         // terminó correctamente y tenemos un token.
         // ------------------------------------------------------------
         cSQL := ;
            "UPDATE cat_empresas SET " + ;
            "user_mail=?," + ;
            "mail_proveedor=?," + ;
            "mail_client_id=?," + ;
            "mail_secret_id=?," + ;
            "mail_token=? " + ;
            "WHERE id_empresa=?"

         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            cSQL, ;
            cCorreo, ;
            "GMAIL", ;
            ::cClientId, ;
            ::cSecretId, ;
            cTokenPrueba, ;
            AppData:cIDCompany )

         IF ! AppData:oMySQLMain:Execute( cSQL )

            ::oChkConexion:lChecked := .F.

            AvisoGrande( ;
               "El correo de prueba fue enviado correctamente," + ;
               CRLF + ;
               "pero no fue posible guardar la autorización." + ;
               CRLF + CRLF + ;
               "La configuración registrada en MariaDB " + ;
               "no fue reemplazada por esta operación.", ;
               "Guardar autorización" )

            RETURN Nil

         ENDIF

         // ------------------------------------------------------------
         // Actualizar propiedades del formulario.
         // ------------------------------------------------------------
         CorreoGuardarCif( "mail_secret_id", ::cSecretId )
         CorreoGuardarCif( "mail_token", cTokenPrueba )
         ::cToken          := cTokenPrueba
         ::cCorreoOriginal := cCorreo

         ::oChkConexion:lChecked := .T.

         InfoGrande( ;
            "El correo de prueba fue enviado correctamente." + ;
            CRLF + CRLF + ;
            "La cuenta quedó autorizada para el envío " + ;
            "de correos mediante Gmail." + ;
            CRLF + CRLF + ;
            "Cuenta:" + CRLF + ;
            cCorreo, ;
            "Prueba de correo" )

      //=======================================================================
      // SMTP PROPIO: Microsoft / Outlook (2) y Otro SMTP (3)
      // Motor libcurl con validacion de certificado (Oregano_SMTP_Libcurl).
      //=======================================================================
      CASE ::oCbxProveedor:nIndex == 2 .OR. ::oCbxProveedor:nIndex == 3

         IF ::oFutureSMTP != NIL
            InfoGrande( "Ya hay un correo de prueba en proceso.", "SMTP" )
            RETURN Nil
         ENDIF

         IF Empty( AllTrim( hb_ValToStr( ::oED_ServidorSMPT:Value ) ) ) .OR. ;
            Int( Val( hb_ValToStr( ::oED_Puerto:Value ) ) ) <= 0
            AvisoGrande( "Indique servidor y puerto SMTP.", "SMTP" )
            RETURN Nil
         ENDIF

         // La prueba se envia a la misma cuenta.
         hSMTP := {=>}
         hSMTP[ "server" ]      := AllTrim( hb_ValToStr( ::oED_ServidorSMPT:Value ) )
         hSMTP[ "port" ]        := Int( Val( hb_ValToStr( ::oED_Puerto:Value ) ) )
         hSMTP[ "seguridad" ]   := IIF( ::oCbxSeguridad:nIndex == 2, "STARTTLS", "SSL" )
         hSMTP[ "auth" ]        := ::oChkSeguridad:lChecked
         hSMTP[ "user" ]        := cCorreo
         hSMTP[ "password" ]    := AllTrim( hb_ValToStr( ::oED_Password:Value ) )
         hSMTP[ "from" ]        := cCorreo
         // "Mostrar como"; si esta vacio, nombre comercial de la empresa.
         hSMTP[ "from_name" ]   := CorreoNombreRemitente( hb_ValToStr( ::oED_NombreMostrar:Value ) )
         hSMTP[ "to" ]          := cCorreo
         hSMTP[ "subject" ]     := "Prueba de envío SMTP (acentos: áéíóúñ)"
         hSMTP[ "body" ]        := "<p>Correo de prueba enviado desde Oregano Facturación por SMTP propio.</p>" + ;
                                   "<p>Servidor: " + hSMTP[ "server" ] + ":" + hb_NToS( hSMTP[ "port" ] ) + ;
                                   " (" + hSMTP[ "seguridad" ] + ")</p>"
         hSMTP[ "attachments" ] := {}
         hSMTP[ "ca_file" ]     := Application:cDirectory + "cacert.pem"

         cTextoBtn := ::oBtnProbarConexion:cText
         ::oBtnProbarConexion:cText := "Enviando prueba..."
         ::oBtnProbarConexion:lEnabled := .F.
         ProcessMessages()
         aResultado := Oregano_SMTP_Libcurl( hSMTP )
         ::oBtnProbarConexion:cText := cTextoBtn
         ::oBtnProbarConexion:lEnabled := .T.
         ::oChkConexion:lChecked := aResultado[ 1 ]
         IF aResultado[ 1 ]
            InfoGrande( "Correo de prueba enviado a " + cCorreo + " por " + hSMTP[ "server" ] + "." + CRLF + CRLF + ;
                     "Revise la bandeja de entrada (y la de spam). Ya puede guardar la configuración.", "SMTP" )
         ELSE
            AvisoGrande( "No se pudo enviar el correo de prueba:" + CRLF + CRLF + aResultado[ 2 ], "SMTP" )
         ENDIF
         RETURN Nil

      //=======================================================================
      // CORREO OREGANO: enviar un correo real por HTTPS (peticion firmada,
      // sin activacion). No requiere guardar el proveedor previamente.
      //=======================================================================
      CASE ::oCbxProveedor:nIndex == 4

         IF ::oFutureSMTP != NIL
            InfoGrande( "Ya hay un envio en proceso.", "Correo Oregano" )
            RETURN Nil
         ENDIF

         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT nif, nombre FROM cat_empresas WHERE id_empresa=?", ;
            AppData:cIDCompany )
         aEmpresa := AppData:oMySQLMain:QueryArrayHash( cSQL )
         IF Len( aEmpresa ) == 0
            AvisoGrande( "No se encontro la empresa emisora.", "Correo Oregano" )
            RETURN Nil
         ENDIF

         hEmpresa := aEmpresa[ 1 ]
         cRFC := hb_HGetDef( hEmpresa, "nif", "" )
         cRFC := IIF( ValType( cRFC ) == "C", Upper( AllTrim( cRFC ) ), "" )
         IF Empty( cRFC )
            AvisoGrande( "La empresa no tiene RFC emisor configurado.", "Correo Oregano" )
            RETURN Nil
         ENDIF

         hSMTP := {=>}
         hSMTP[ "api_url" ]     := "https://oreganotouch.com.mx/oregano_api/enviar_correo.php"
         hSMTP[ "company" ]     := AppData:cIDCompany
         hSMTP[ "rfc" ]         := cRFC
         hSMTP[ "nombre" ]      := CorreoNombreRemitente( "" )     // nombre comercial
         hSMTP[ "to" ]          := cCorreo
         hSMTP[ "reply_to" ]    := cCorreo
         hSMTP[ "subject" ]     := "Prueba de Correo Oregano"
         hSMTP[ "body" ]        := "<p>Correo de prueba enviado desde Oregano Facturacion.</p>"
         hSMTP[ "attachments" ] := {}
         hSMTP[ "ca_file" ]     := Application:cDirectory + "cacert.pem"

         // Prueba directa (sin hilo): siempre termina con un mensaje.
         cTextoBtn := ::oBtnProbarConexion:cText
         ::oBtnProbarConexion:cText := "Enviando prueba..."
         ::oBtnProbarConexion:lEnabled := .F.
         ProcessMessages()
         aResultado := Oregano_CURL_Enviar( hSMTP )
         ::oBtnProbarConexion:cText := cTextoBtn
         ::oBtnProbarConexion:lEnabled := .T.
         ::oChkConexion:lChecked := aResultado[ 1 ]
         IF aResultado[ 1 ]
            InfoGrande( "Correo de prueba enviado a " + cCorreo + " por Correo Oregano." + CRLF + CRLF + ;
                     "Revise la bandeja de entrada (y la de spam).", "Correo Oregano" )
         ELSE
            AvisoGrande( "No se pudo enviar el correo de prueba:" + CRLF + CRLF + aResultado[ 2 ], "Correo Oregano" )
         ENDIF
         RETURN Nil

      //=======================================================================
      // PROVEEDOR NO SELECCIONADO
      //=======================================================================
      OTHERWISE

         AvisoGrande( ;
            "Seleccione primero un proveedor de correo.", ;
            "Prueba de correo" )

         RETURN Nil

   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
//------------------------------------------------------------------------------
METHOD FinalizarPruebaSMTP() CLASS TFormConfigCorreo
   LOCAL aResultado := { .F., "No se obtuvo respuesta del servidor SMTP." }

   IF ::oTaskSMTP != NIL .AND. ValType( ::oTaskSMTP:ReturnValue ) == "A"
      aResultado := ::oTaskSMTP:ReturnValue
   ENDIF

   ::oChkConexion:lChecked := aResultado[ 1 ]
   ::oBtnProbarConexion:lEnabled := .T.
   ::oTaskSMTP := NIL
   ::oFutureSMTP := NIL

   IF aResultado[ 1 ]
      InfoGrande( "Correo de prueba aceptado por el servidor. Puede guardar la configuracion.", "Correo" )
   ELSE
      AvisoGrande( "No se pudo completar el envio:" + CRLF + aResultado[ 2 ], "Correo" )
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
// Ejecutado por TFuture: no acceder a controles ni a conexiones compartidas.
// TCdoMail encapsula CDO; COM se inicializa en el hilo de trabajo.
FUNCTION Oregano_Config_CDO_Prueba( hSMTP )
   LOCAL oMail := NIL
   LOCAL oError
   LOCAL cError := ""
   LOCAL lEnviado := .F.

   // hb_oleInit()
   TRY
      oMail := TCdoMail():New()
      oMail:Create()

      WITH OBJECT oMail
         :cFrom         := hSMTP[ "user" ]
         :cServer       := hSMTP[ "server" ]
         :nPort         := hSMTP[ "port" ]
         :cUser         := hSMTP[ "user" ]
         :cPassword     := hSMTP[ "password" ]
         :lAuthenticate := hSMTP[ "auth" ]
         :lSSL          := hSMTP[ "ssl" ]
         :lGmailOptions := .F.
         :cTO           := hSMTP[ "to" ]
         :cSubject      := "Prueba de correo - Oregano Gourmet"
         :cMessage      := "Correo de confirmacion enviado mediante SMTP/CDO."
         :lHtml         := .F.
         :aAttachments  := {}
         lEnviado       := :Send()
      END WITH

      IF ! lEnviado
         cError := "El servidor SMTP no acepto el envio."
      ENDIF
   CATCH oError
      cError := oError:Description
   END

   IF oMail != NIL
      TRY
         oMail:Free()
      CATCH oError
         IF lEnviado
            lEnviado := .F.
            cError := oError:Description
         ENDIF
      END
   ENDIF
   oMail := NIL
   // hb_oleUnInit()

RETURN { lEnviado, cError }

//------------------------------------------------------------------------------
// Texto de una columna (NIL o numero -> texto), sin espacios.
STATIC FUNCTION ConfigTexto( x )
   RETURN IIF( HB_ISCHAR( x ), AllTrim( x ), IIF( x == NIL, "", AllTrim( hb_ValToStr( x ) ) ) )

// Tipo de servidor (preset) que corresponde a un servidor guardado.
STATIC FUNCTION ConfigTipoDesdeServidor( cServidor )
   cServidor := Lower( AllTrim( cServidor ) )
   DO CASE
   CASE Empty( cServidor )
      RETURN TIPO_SMTP_PERSONALIZADO
   CASE "gmail" $ cServidor .OR. "googlemail" $ cServidor
      RETURN TIPO_SMTP_GMAIL
   CASE "office365" $ cServidor .OR. "outlook" $ cServidor .OR. "hotmail" $ cServidor
      RETURN TIPO_SMTP_OUTLOOK
   CASE "yahoo" $ cServidor
      RETURN TIPO_SMTP_YAHOO
   CASE "zoho" $ cServidor
      RETURN TIPO_SMTP_ZOHO
   CASE Left( cServidor, 5 ) == "mail."
      RETURN TIPO_SMTP_CPANEL
   ENDCASE
   RETURN TIPO_SMTP_PERSONALIZADO
