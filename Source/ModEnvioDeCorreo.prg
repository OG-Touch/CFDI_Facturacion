/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModEnvioDeCorreo.prg
 * Descripción:
 * Autor:
 * Fecha: 27/10/2026
 */

#include "Xailer.ch"

#define EMAIL_CFDI        1
#define EMAIL_COMPLEMENTO 2
#define EMAIL_EDO_CUENTA  3
#define EMAIL_REMISION    4   // solo PDF, sin XML (BrwRemisiones)
#define EMAIL_CONTADOR    5   // ZIP de XML y PDF del periodo (ModZipSendEmail), sin cliente

CLASS TFormEnvioDeCorreo FROM TForm

   COMPONENT oSH_Folio
   COMPONENT oBV_BottomPanel
   COMPONENT oBV_LeftPanel
   COMPONENT oBV_RightPanel
   COMPONENT oBevel5
   COMPONENT oBevel6
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oSH_Resumen
   COMPONENT oBevel7
   COMPONENT oBevel8
   COMPONENT oLB_FolioFactura
   COMPONENT oLB_FechaFactura
   COMPONENT oLB_Cliente
   COMPONENT oLB_RFC_Cliente
   COMPONENT oShape1
   COMPONENT oLabel3
   COMPONENT oLabel4
   COMPONENT oLabel5
   COMPONENT oLabel6
   COMPONENT oShape3
   COMPONENT oLabel7
   COMPONENT oBevel10
   COMPONENT oBrwDestinatarios
   COMPONENT oBevel11
   COMPONENT oBevel12
   COMPONENT oLabel9
   COMPONENT oMEM_Asunto
   COMPONENT oBrwAdjuntos
   COMPONENT oBevel14
   COMPONENT oMEM_MensajeBody
   COMPONENT oShape5
   COMPONENT oBevel15
   COMPONENT oBevel16
   COMPONENT oLabel13
   COMPONENT oLabel14
   COMPONENT oLabel15
   COMPONENT oLabel16
   COMPONENT oOreganoCard2
   COMPONENT oOreganoCard3
   COMPONENT oOreganoCard4
   COMPONENT oOreganoCard5
   COMPONENT oBtnConfigEmail
   COMPONENT oBtnAgregarCorreo
   COMPONENT oBtnEliminarCorreo
   COMPONENT oBtnVerXML
   COMPONENT oBtnVerPDF
   COMPONENT oShape4
   COMPONENT oBtnEnviarCorreo
   COMPONENT oBtnCancelarEnvio
   COMPONENT oLB_CuentaCorreo
   COMPONENT oLB_ProveedorEmail
   COMPONENT oLB_MetodoEnvio
   COMPONENT oLB_EstadoCorreo
   COMPONENT oBrwDestinatariosColumn1
   COMPONENT oBtnSeleccionarDestinatario
   COMPONENT oLabel17
   COMPONENT oED_NuevoCorreo
   COMPONENT oBtnGrabarCorreo
   COMPONENT oBrwDestinatariosColumn2


   //--------------------------------------------------------------------------
   // Documento
   //--------------------------------------------------------------------------
   DATA cFolioDocumento  INIT ""
   DATA dFechaDocumento

   //--------------------------------------------------------------------------
   // Archivos adjuntos
   //--------------------------------------------------------------------------
   DATA cArchivoPDF      INIT ""
   DATA cArchivoXML      INIT ""

   //--------------------------------------------------------------------------
   // Datos internos
   //--------------------------------------------------------------------------
   DATA aDestinatarios   INIT {}
   DATA aAdjuntos        INIT {}

   //--------------------------------------------------------------------------
   // Tipo de documento
   //--------------------------------------------------------------------------
   DATA nTipoDocumento   INIT 0

   //--------------------------------------------------------------------------
   // Cliente
   //--------------------------------------------------------------------------
   DATA cIdCliente       INIT ""
   DATA cNombreCliente   INIT ""
   DATA cRFCCliente      INIT ""

   DATA cNombreEmpresa    INIT ""
   DATA cNombreComercial  INIT ""
   DATA cRFCEmisor        INIT ""
   DATA cPathLogo         INIT ""
   DATA cLogoCloud        INIT ""
   DATA cCorreoRespuestas  INIT ""

   DATA oFutureSMTP INIT NIL
   DATA oTaskSMTP   INIT NIL
   DATA cSMTPTo     INIT ""
   DATA cEnviadoA   INIT ""   // destinatarios del envio exitoso (lo leen las pantallas que llaman)
   // Bitacora correo_envios (paso 6): datos del envio en curso.
   DATA nInicioEnvio   INIT 0
   DATA cModoEnvio     INIT ""
   DATA cServidorEnvio INIT ""
   DATA aArchivosEnvio INIT {}
   METHOD RegistrarEnvio( lOk, cCodigo, cMensaje )
   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnConfigEmailClick( oSender )
   METHOD BtnEnviarCorreoClick( oSender )
   METHOD GuardarCorreosCliente( cDestinatarios )
   METHOD MarcarFacturaEnviada()
   METHOD FinalizarEnvioSMTP()
   METHOD CargarDocumento()
   METHOD CargarCorreosCliente()
   METHOD CargarDestinatarios()
   METHOD CargarAdjuntos()
   METHOD CargarCuentaCorreo()
   METHOD CambiarSeleccionDestinatario()
   METHOD BrwDestinatariosKeyDown( oSender, nKey, nFlags )
   METHOD BtnSeleccionarDestinatarioClick( oSender )
   METHOD BrwDestinatariosColumn1GetData( oSender, @Value, @nImage )
   METHOD BtnGrabarCorreoClick( oSender )
   METHOD BtnAgregarCorreoClick( oSender )
   METHOD BtnEliminarCorreoClick( oSender )
   METHOD BrwAdjuntosColumn1GetData( oSender, @Value, @nImage )
   METHOD BtnVerXMLClick( oSender )
   METHOD BtnVerPDFClick( oSender )
   METHOD OreganoCard2Click( oSender )
   METHOD CrearHTMLCorreo()



ENDCLASS

#include "ModEnvioDeCorreo.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormEnvioDeCorreo

 ::aAdjuntos := {}

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnConfigEmailClick( oSender ) CLASS TFormEnvioDeCorreo

   WITH OBJECT TFormConfigCorreo():New(Self)
        :ShowModal()
   END WITH

   // La configuración pudo cambiar.
   ::CargarCuentaCorreo()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEnviarCorreoClick( oSender ) CLASS TFormEnvioDeCorreo
   LOCAL oMail
   LOCAL oEmpresa
   LOCAL cSQL
   LOCAL cTo          := ""
   LOCAL cAsunto
   LOCAL cMensaje
   LOCAL cHTML
   LOCAL cClientId    := ""
   LOCAL cSecretId    := ""
   LOCAL cToken       := ""
   LOCAL cProveedor   := ""
   LOCAL cCorreoRespuestas := ""
   LOCAL cNombreEmpresa := ""
   LOCAL aSMTP
   LOCAL hSMTP
   LOCAL aDatos
   LOCAL aFila
   LOCAL aAttachments := {}
   LOCAL aGoogleEstado
   LOCAL aGoogleDatos
   LOCAL cArchivo
   HB_SYMBOL_UNUSED( oSender )
   aDatos := ::oBrwDestinatarios:aArrayData
   IF ValType( aDatos ) != "A" .OR. Len( aDatos ) == 0
      AvisoGrande( "No existen destinatarios para el envío.", "Enviar correo" )
      RETURN NIL
   ENDIF
   FOR EACH aFila IN aDatos
      IF Len( aFila ) >= 3 .AND. ;
         ValType( aFila[ 3 ] ) == "L" .AND. ;
         aFila[ 3 ]
         IF ! Empty( AllTrim( aFila[ 2 ] ) )
            IF ! Empty( cTo )
               cTo += ","
            ENDIF
            // Sin caracteres invisibles (espacio duro, tabulador, salto de linea
            // copiados de WhatsApp o Excel): Gmail responde 400 "Invalid To header".
            cTo += CorreoLimpio( aFila[ 2 ] )
         ENDIF
      ENDIF
   NEXT
   IF Empty( cTo )
      AvisoGrande( "Seleccione al menos un correo electrónico utilizando [X].", "Enviar correo" )
      RETURN NIL
   ENDIF
   cAsunto  := AllTrim( ::oMEM_Asunto:Value )
   cMensaje := ::oMEM_MensajeBody:Value
   IF Empty( cAsunto )
      AvisoGrande( "Debe indicar el asunto del correo.", "Enviar correo" )
      ::oMEM_Asunto:SetFocus()
      RETURN NIL
   ENDIF
   IF Empty( AllTrim( cMensaje ) )
      AvisoGrande( "Debe indicar el mensaje del correo.", "Enviar correo" )
      ::oMEM_MensajeBody:SetFocus()
      RETURN NIL
   ENDIF
   cHTML := ::CrearHTMLCorreo()
   IF Empty( cHTML )
      AvisoGrande( "No fue posible generar el formato HTML del correo.", "Enviar correo" )
      RETURN NIL
   ENDIF
   IF ValType( ::aAdjuntos ) != "A" .OR. Len( ::aAdjuntos ) == 0
      AvisoGrande( "No existen archivos adjuntos para enviar.", "Enviar correo" )
      RETURN NIL
   ENDIF
   FOR EACH cArchivo IN ::aAdjuntos
      cArchivo := AllTrim( cArchivo )
      IF Empty( cArchivo )
         LOOP
      ENDIF
      IF ! File( cArchivo )
         AvisoGrande( "No se encontró el archivo adjunto:" + CRLF + CRLF + cArchivo, "Enviar correo" )
         RETURN NIL
      ENDIF
      AAdd( aAttachments, { hb_FNameNameExt( cArchivo ), cArchivo } )
   NEXT
   IF Len( aAttachments ) == 0
      AvisoGrande( "No existen archivos válidos para adjuntar.", "Enviar correo" )
      RETURN NIL
   ENDIF
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT user_mail, mail_proveedor, mail_client_id, " + ;
      "mail_secret_id, mail_token, nombre " + ;
      "FROM cat_empresas " + ;
      "WHERE id_empresa=?", ;
      AppData:cIDCompany )
   oEmpresa := AppData:oMySQLMain:Query( cSQL )
   oEmpresa:nCursorLocation := adUseClient
   oEmpresa:nCursorType     := adOpenDynamic
   oEmpresa:nLockType       := adLockOptimistic
   oEmpresa:Open()
   IF ! oEmpresa:lOpen .OR. oEmpresa:Eof()
      IF oEmpresa:lOpen
         oEmpresa:Close()
      ENDIF
      AvisoGrande( "No se encontró la configuración de correo de la empresa.", "Enviar correo" )
      RETURN NIL
   ENDIF
   oEmpresa:GoTop()
   IF oEmpresa:user_mail != NIL
      cCorreoRespuestas := AllTrim( oEmpresa:user_mail )
   ENDIF
   IF oEmpresa:mail_proveedor != NIL
      cProveedor := Upper( AllTrim( oEmpresa:mail_proveedor ) )
   ENDIF
   IF oEmpresa:mail_client_id != NIL
      cClientId := AllTrim( oEmpresa:mail_client_id )
   ENDIF
   IF oEmpresa:mail_secret_id != NIL
      cSecretId := AllTrim( oEmpresa:mail_secret_id )
   ENDIF
   IF oEmpresa:mail_token != NIL
      cToken := AllTrim( oEmpresa:mail_token )
   ENDIF
   // Paso 2b: copia cifrada, con respaldo en la columna vieja (ver CorreoCredencial).
   cSecretId := CorreoCredencial( "mail_secret_id", cSecretId )
   cToken    := CorreoCredencial( "mail_token", cToken )
   oEmpresa:Close()
   // Sin mail_proveedor: configuracion de las pantallas anteriores (CDO), que solo
   // llenaban smtp_*. Se envia por SMTP propio; CorreoConfigSMTP avisa si falta algo.
   IF Empty( cProveedor )
      cProveedor := "SMTP"
   ENDIF
   // Remitente que vera el cliente: nombre comercial (o razon social si no hay).
   cNombreEmpresa := CorreoNombreRemitente( "" )
   IF cProveedor == "OREGANO"
      IF ::oFutureSMTP != NIL
         InfoGrande( "Ya hay un envio en proceso.", "Enviar correo" )
         RETURN NIL
      ENDIF
      IF ! PreguntaGrande( "Se enviara mediante Correo Oregano." + CRLF + ;
           "Destinatarios:" + CRLF + cTo + CRLF + ;
           "Adjuntos: " + LTrim( Str( Len( aAttachments ) ) ) + CRLF + ;
           "Desea continuar?", "Enviar correo" )
         RETURN NIL
      ENDIF
      hSMTP := {=>}
      hSMTP[ "api_url" ]     := "https://oreganotouch.com.mx/oregano_api/enviar_correo.php"
      hSMTP[ "company" ]     := AppData:cIDCompany
      hSMTP[ "rfc" ]         := Upper( AllTrim( ::cRFCEmisor ) )
      hSMTP[ "nombre" ]      := cNombreEmpresa
      hSMTP[ "reply_to" ]    := cCorreoRespuestas
      hSMTP[ "to" ]          := cTo
      hSMTP[ "subject" ]     := cAsunto
      hSMTP[ "body" ]        := cHTML
      hSMTP[ "attachments" ] := {}
      hSMTP[ "ca_file" ]     := Application:cDirectory + "cacert.pem"
      FOR EACH aFila IN aAttachments
         AAdd( hSMTP[ "attachments" ], aFila[ 2 ] )
      NEXT
      ::cSMTPTo := cTo
      ::nInicioEnvio   := Seconds()
      ::cModoEnvio     := "OREGANO"
      ::cServidorEnvio := "oreganotouch.com.mx"
      ::aArchivosEnvio := hSMTP[ "attachments" ]
      ::oLB_EstadoCorreo:cText := "ENVIANDO CORREO... ESPERE"
      ::oLB_EstadoCorreo:nClrText := clBlue
      ::oBtnEnviarCorreo:lEnabled := .F.
      ::oBtnCancelarEnvio:lEnabled := .F.
      ProcessMessages()
      ::oFutureSMTP := TFuture():New()
      ::oFutureSMTP:OnComplete := {|| ::FinalizarEnvioSMTP() }
      ::oTaskSMTP := ::oFutureSMTP:AddThreadTask( ;
         {|| Oregano_CURL_Enviar( hSMTP ) } )
      RETURN NIL
   ENDIF
   //---------------------------------------------------------------------------
   // SMTP propio (Otro SMTP y Microsoft / Outlook): motor libcurl en un hilo,
   // igual que Correo Oregano. La configuracion se arma aqui (usa MySQL) y el
   // hilo solo recibe el hash.
   //---------------------------------------------------------------------------
   IF cProveedor == "SMTP" .OR. cProveedor == "MICROSOFT" .OR. cProveedor == "OUTLOOK"
      IF ::oFutureSMTP != NIL
         InfoGrande( "Ya hay un envío en proceso.", "Enviar correo" )
         RETURN NIL
      ENDIF
      aSMTP := CorreoConfigSMTP()
      IF ! aSMTP[ 1 ]
         AvisoGrande( aSMTP[ 2 ], "Enviar correo" )
         RETURN NIL
      ENDIF
      hSMTP := aSMTP[ 3 ]
      IF ! PreguntaGrande( ;
         "Se enviará " + EnvioDocTexto( ::nTipoDocumento ) + " " + AllTrim( ::cFolioDocumento ) + " por correo electrónico." + ;
         CRLF + CRLF + ;
         "Destinatario(s):" + CRLF + ;
         cTo + ;
         CRLF + CRLF + ;
         "Archivos adjuntos: " + ;
         AllTrim( Str( Len( aAttachments ) ) ) + ;
         CRLF + CRLF + ;
         "¿Desea continuar?", ;
         "Enviar por correo" )
         RETURN NIL
      ENDIF
      hSMTP[ "to" ]      := cTo
      hSMTP[ "subject" ] := cAsunto
      hSMTP[ "body" ]    := cHTML
      // Respuestas a la cuenta de la empresa si el remitente es otro.
      IF ! Empty( cCorreoRespuestas ) .AND. !( Lower( cCorreoRespuestas ) == Lower( hSMTP[ "from" ] ) )
         hSMTP[ "reply_to" ] := cCorreoRespuestas
      ENDIF
      FOR EACH aFila IN aAttachments
         AAdd( hSMTP[ "attachments" ], aFila[ 2 ] )
      NEXT
      ::cSMTPTo := cTo
      ::nInicioEnvio   := Seconds()
      ::cModoEnvio     := cProveedor
      ::cServidorEnvio := AllTrim( hb_ValToStr( hb_HGetDef( hSMTP, "server", "" ) ) )
      ::aArchivosEnvio := hSMTP[ "attachments" ]
      ::oLB_EstadoCorreo:cText := "ENVIANDO CORREO... ESPERE"
      ::oLB_EstadoCorreo:nClrText := clBlue
      ::oBtnEnviarCorreo:lEnabled := .F.
      ::oBtnCancelarEnvio:lEnabled := .F.
      ProcessMessages()
      ::oFutureSMTP := TFuture():New()
      ::oFutureSMTP:OnComplete := {|| ::FinalizarEnvioSMTP() }
      ::oTaskSMTP := ::oFutureSMTP:AddThreadTask( ;
         {|| Oregano_SMTP_Libcurl( hSMTP ) } )
      RETURN NIL
   ENDIF
   IF !( cProveedor == "GMAIL" .OR. cProveedor == "GOOGLE" )
      AvisoGrande( ;
         "La cuenta de correo configurada no utiliza Gmail OAuth." + ;
         CRLF + CRLF + ;
         "Proveedor configurado: " + ;
         IIF( Empty( cProveedor ), "No definido", cProveedor ), ;
         "Enviar correo" )
      RETURN NIL
   ENDIF
   IF Empty( cClientId ) .OR. Empty( cSecretId )
      aGoogleEstado := Oregano_Google_Asegurar()
      IF aGoogleEstado[ 1 ]
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT mail_client_id, mail_secret_id FROM cat_empresas WHERE id_empresa=?", ;
            AppData:cIDCompany )
         aGoogleDatos := AppData:oMySQLMain:QueryArrayHash( cSQL )
         IF Len( aGoogleDatos ) > 0
            cClientId := AllTrim( aGoogleDatos[ 1 ][ "mail_client_id" ] )
            cSecretId := CorreoCredencial( "mail_secret_id", aGoogleDatos[ 1 ][ "mail_secret_id" ] )
         ENDIF
      ENDIF
   ENDIF
   IF Empty( cClientId ) .OR. Empty( cSecretId )
      AvisoGrande( ;
         "La configuración OAuth de Gmail está incompleta." + ;
         CRLF + CRLF + ;
         "Configure nuevamente la cuenta de correo.", ;
         "Enviar correo" )
      RETURN NIL
   ENDIF
   IF Empty( cToken )
      AvisoGrande( ;
         "La cuenta de Gmail todavía no está autorizada." + ;
         CRLF + CRLF + ;
         "Utilice 'Configurar cuenta de correo' para autorizarla.", ;
         "Enviar correo" )
      RETURN NIL
   ENDIF
   IF ! PreguntaGrande( ;
      "Se enviará " + EnvioDocTexto( ::nTipoDocumento ) + " " + AllTrim( ::cFolioDocumento ) + " por correo electrónico." + ;
      CRLF + CRLF + ;
      "Destinatario(s):" + CRLF + ;
      cTo + ;
      CRLF + CRLF + ;
      "Archivos adjuntos: " + ;
      AllTrim( Str( Len( aAttachments ) ) ) + ;
      CRLF + CRLF + ;
      "¿Desea continuar?", ;
      "Enviar por correo" )
      RETURN NIL
   ENDIF
   ::oLB_EstadoCorreo:cText         := "ENVIANDO CORREO... ESPERE"
   ::oLB_EstadoCorreo:nClrText      := clBlue
   ::oBtnEnviarCorreo:lEnabled      := .F.
   ::oBtnCancelarEnvio:lEnabled     := .F.
   ProcessMessages()
   ::nInicioEnvio   := Seconds()
   ::cModoEnvio     := "GMAIL"
   ::cServidorEnvio := "gmail.googleapis.com"
   ::aArchivosEnvio := {}
   FOR EACH aFila IN aAttachments
      AAdd( ::aArchivosEnvio, aFila[ 2 ] )
   NEXT
   WITH OBJECT oMail := TGMailSend():New( Self )
      :cClientId := cClientId
      :cSecretId := cSecretId
      :cToken    := cToken
      :cTo       := cTo
      :cCC       := ""
      :cBCC      := ""
      :cSubject  := cAsunto
      :lHtml     := .T.
      :cText     := cHTML
      :aAttachments := aAttachments
      IF ! :Send()
         ::RegistrarEnvio( .F., AllTrim( Str( :nError ) ), AllTrim( hb_ValToStr( :cError ) ) )
         ::oLB_EstadoCorreo:cText     := "Error al enviar"
         ::oBtnEnviarCorreo:lEnabled  := .T.
         ::oBtnCancelarEnvio:lEnabled := .T.
         ProcessMessages()
         AvisoGrande( ;
            "No fue posible enviar el correo." + ;
            CRLF + CRLF + ;
            "Código: " + AllTrim( Str( :nError ) ) + ;
            CRLF + ;
            "Error: " + AllTrim( :cError ), ;
            "Enviar correo" )
         RETURN NIL
      ENDIF
      IF ! Empty( AllTrim( :cToken ) ) .AND. ;
         AllTrim( :cToken ) != cToken
         cToken := AllTrim( :cToken )
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "UPDATE cat_empresas " + ;
            "SET mail_token=? " + ;
            "WHERE id_empresa=?", ;
            cToken, ;
            AppData:cIDCompany )
         IF ! AppData:oMySQLMain:Execute( cSQL )
            // El correo YA fue enviado: no interrumpir la grabacion del estatus.
            OreganoTrazaCorreo( "OAUTH: no se pudo guardar el token renovado" )
         ENDIF
         CorreoGuardarCif( "mail_token", cToken )
      ENDIF
   END WITH
   ::RegistrarEnvio( .T., "", "" )
   ::cEnviadoA := cTo
   ::GuardarCorreosCliente( cTo )
   ::MarcarFacturaEnviada()
   ::oLB_EstadoCorreo:cText := "Correo enviado"
      ::oLB_EstadoCorreo:nClrText := clGreen
   ProcessMessages()
   InfoGrande( ;
      "Se envió " + EnvioDocTexto( ::nTipoDocumento ) + " " + AllTrim( ::cFolioDocumento ) + ;
      " correctamente." + ;
      CRLF + CRLF + ;
      "Destinatario(s):" + CRLF + ;
      cTo, ;
      "Correo enviado" )
   ::End()
RETURN NIL

//------------------------------------------------------------------------------
METHOD FinalizarEnvioSMTP() CLASS TFormEnvioDeCorreo
   LOCAL aResultado := { .F., "No se obtuvo resultado del envio SMTP." }
   IF ::oTaskSMTP != NIL .AND. ValType( ::oTaskSMTP:ReturnValue ) == "A"
      aResultado := ::oTaskSMTP:ReturnValue
   ENDIF
   ::oTaskSMTP := NIL
   ::oFutureSMTP := NIL
   ::oBtnEnviarCorreo:lEnabled := .T.
   ::oBtnCancelarEnvio:lEnabled := .T.
   ::RegistrarEnvio( aResultado[ 1 ], "", IIF( aResultado[ 1 ], "", hb_ValToStr( aResultado[ 2 ] ) ) )
   IF aResultado[ 1 ]
      ::oLB_EstadoCorreo:cText := "Correo enviado"
      ::oLB_EstadoCorreo:nClrText := clGreen
      ::cEnviadoA := ::cSMTPTo
      ::GuardarCorreosCliente( ::cSMTPTo )
      ::MarcarFacturaEnviada()
      InfoGrande( "Se envió " + EnvioDocTexto( ::nTipoDocumento ) + " " + AllTrim( ::cFolioDocumento ) + ;
         " a:" + CRLF + ::cSMTPTo, "Correo enviado" )
      ::End()
   ELSE
      ::oLB_EstadoCorreo:cText := "Error al enviar"
      ::oLB_EstadoCorreo:nClrText := clRed
      AvisoGrande( "No se pudo enviar el correo:" + CRLF + aResultado[ 2 ], ;
         "SMTP Oregano" )
   ENDIF
RETURN NIL

//------------------------------------------------------------------------------
// Bitacora correo_envios (CorreoBitacora en OreganoSMTP.prg).
//------------------------------------------------------------------------------
METHOD RegistrarEnvio( lOk, cCodigo, cMensaje ) CLASS TFormEnvioDeCorreo
   LOCAL nSeg := Seconds() - ::nInicioEnvio, cTipo
   IF nSeg < 0
      nSeg += 86400          // paso de medianoche
   ENDIF
   DO CASE
   CASE ::nTipoDocumento == EMAIL_CFDI
      cTipo := "CFDI"
   CASE ::nTipoDocumento == EMAIL_COMPLEMENTO
      cTipo := "COMPLEMENTO"
   CASE ::nTipoDocumento == EMAIL_EDO_CUENTA
      cTipo := "EDO_CUENTA"
   CASE ::nTipoDocumento == EMAIL_REMISION
      cTipo := "REMISION"
   CASE ::nTipoDocumento == EMAIL_CONTADOR
      cTipo := "CONTADOR"
   OTHERWISE
      cTipo := "OTRO"
   ENDCASE
   CorreoBitacora( { "tipo_documento" => cTipo, ;
                     "folio"          => ::cFolioDocumento, ;
                     "destinatarios"  => IIF( Empty( ::cSMTPTo ), ::cEnviadoA, ::cSMTPTo ), ;
                     "modo"           => ::cModoEnvio, ;
                     "servidor"       => ::cServidorEnvio, ;
                     "adjuntos"       => ::aArchivosEnvio, ;
                     "ok"             => lOk, ;
                     "codigo"         => cCodigo, ;
                     "mensaje"        => cMensaje, ;
                     "segundos"       => nSeg } )
RETURN NIL

//------------------------------------------------------------------------------
// Conserva los correos existentes y agrega los destinatarios nuevos.
// Se ejecuta en el hilo principal, solamente despues de enviar.
//------------------------------------------------------------------------------
// Marca el CFDI como enviado. Los destinatarios se conservan en cat_clientes.
//------------------------------------------------------------------------------
METHOD MarcarFacturaEnviada() CLASS TFormEnvioDeCorreo
   LOCAL cSQL := ""
   LOCAL lGuardado := .F.
   LOCAL oError

   IF ::nTipoDocumento != EMAIL_CFDI
      RETURN .T.
   ENDIF
   IF Empty( AllTrim( ::cFolioDocumento ) )
      AvisoGrande( "Correo enviado, pero falta el folio para actualizar send_email.", ;
               "Estatus de envio" )
      RETURN .F.
   ENDIF
   TRY
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE facturas_historico SET send_email='S' " + ;
         "WHERE id_empresa=? AND folio_factura=?", ;
         AppData:cIDCompany, AllTrim( ::cFolioDocumento ) )
      lGuardado := AppData:oMySQLMain:Execute( cSQL )
   CATCH oError
      AvisoGrande( "Correo enviado, pero fallo la actualizacion: " + ;
               oError:Description, "Estatus de envio" )
      lGuardado := .F.
   END
   IF ! lGuardado
      AvisoGrande( "Correo enviado, pero no se actualizo send_email.", "Estatus de envio" )
   ENDIF
RETURN lGuardado

//------------------------------------------------------------------------------
METHOD GuardarCorreosCliente( cDestinatarios ) CLASS TFormEnvioDeCorreo
   LOCAL cSQL, cActual := "", cNuevo := "", cCorreo, cIdReal := ""
   LOCAL aCorreos, aDatos, aFila, hCorreos := {=>}
   LOCAL oCliente := NIL, oError, lEncontrado := .F.

   // Envio al contador: no hay cliente; el correo lo recuerda ModZipSendEmail.
   IF ::nTipoDocumento == EMAIL_CONTADOR
      RETURN NIL
   ENDIF

   OreganoTrazaCorreo( "INICIO GuardarCorreosCliente | id=" + ::cIdCliente + ;
      " | rfc=" + ::cRFCCliente + " | recibidos=" + cDestinatarios )

   // La clave primaria tiene prioridad: no exigir RFC para actualizar.
   IF Empty( AllTrim( ::cIdCliente ) ) .AND. Empty( AllTrim( ::cRFCCliente ) )
      OreganoTrazaCorreo( "SIN IDENTIFICADOR DE CLIENTE" )
      AvisoGrande( "No se identifico al cliente para guardar sus direcciones.", ;
               "Guardar correo" )
      RETURN NIL
   ENDIF

   IF ! Empty( AllTrim( ::cIdCliente ) )
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT id_cliente, email FROM cat_clientes WHERE id_cliente=?", ;
         ::cIdCliente )
   ELSE
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT id_cliente, email FROM cat_clientes WHERE id_empresa=? AND nif=?", ;
         AppData:cIDCompany, ::cRFCCliente )
   ENDIF

   OreganoTrazaCorreo( "SELECT: " + cSQL )

   TRY
      oCliente := AppData:oMySQLMain:Query( cSQL )
      oCliente:nCursorLocation := adUseClient
      oCliente:nCursorType     := adOpenDynamic
      oCliente:nLockType       := adLockOptimistic
      oCliente:Open()
      IF oCliente:lOpen .AND. ! oCliente:Eof()
         oCliente:GoTop()
         cIdReal := AllTrim( oCliente:id_cliente )
         IF ValType( oCliente:email ) == "C"
            cActual := AllTrim( oCliente:email )
         ENDIF
         lEncontrado := .T.
      ENDIF
      IF oCliente != NIL .AND. oCliente:lOpen
         oCliente:Close()
      ENDIF

      OreganoTrazaCorreo( "SELECT encontrado=" + If( lEncontrado, "SI", "NO" ) + ;
         " | idReal=" + cIdReal + " | actual=" + cActual )

      IF lEncontrado
         // Guardar tambien las direcciones agregadas a la lista, aunque
         // no se hayan seleccionado para este envio.
         cNuevo := StrTran( cActual, ";", "," ) + "," + ;
                   StrTran( cDestinatarios, ";", "," )
         aDatos := ::oBrwDestinatarios:aArrayData
         IF ValType( aDatos ) == "A"
            FOR EACH aFila IN aDatos
               IF ValType( aFila ) == "A" .AND. Len( aFila ) >= 2
                  IF ValType( aFila[ 2 ] ) == "C"
                     cNuevo += "," + AllTrim( aFila[ 2 ] )
                  ENDIF
               ENDIF
            NEXT
         ENDIF

         aCorreos := hb_ATokens( cNuevo, "," )
         cNuevo := ""
         FOR EACH cCorreo IN aCorreos
            cCorreo := Lower( AllTrim( cCorreo ) )
            IF ! Empty( cCorreo ) .AND. ! hb_HHasKey( hCorreos, cCorreo )
               hCorreos[ cCorreo ] := .T.
               cNuevo += IIF( Empty( cNuevo ), "", "," ) + cCorreo
            ENDIF
         NEXT

         OreganoTrazaCorreo( "COMPARACION | nuevo=" + cNuevo + ;
            " | distinto=" + If( !( cNuevo == cActual ), "SI", "NO" ) )

         IF ! Empty( cNuevo ) .AND. !( cNuevo == cActual )
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE cat_clientes SET email=? WHERE id_cliente=?", ;
               cNuevo, cIdReal )
            OreganoTrazaCorreo( "UPDATE: " + cSQL )
            IF ! AppData:oMySQLMain:Execute( cSQL )
               OreganoTrazaCorreo( "UPDATE FALLO (Execute devolvio .F.)" )
               AvisoGrande( "Correo enviado, pero fallo UPDATE cat_clientes.email para id_cliente=" + ;
                        cIdReal, "Guardar correo" )
            ELSE
               OreganoTrazaCorreo( "UPDATE Execute devolvio .T." )
            ENDIF
         ENDIF
      ELSE
         AvisoGrande( "Correo enviado, pero no se encontro el registro en cat_clientes." + ;
                  CRLF + "id_cliente=" + ::cIdCliente + ;
                  CRLF + "RFC=" + ::cRFCCliente, "Guardar correo" )
      ENDIF
   CATCH oError
      OreganoTrazaCorreo( "EXCEPCION: " + oError:Description )
      AvisoGrande( "Fallo el guardado de correos:" + CRLF + ;
               oError:Description, "Guardar correo" )
      IF oCliente != NIL .AND. oCliente:lOpen
         oCliente:Close()
      ENDIF
   END
RETURN NIL

//------------------------------------------------------------------------------
METHOD CargarDocumento() CLASS TFormEnvioDeCorreo

   LOCAL cAsunto
   LOCAL cMensaje

   // Datos generales del documento
   ::oLB_FolioFactura:cText := AllTrim( ::cFolioDocumento )

   IF ValType( ::dFechaDocumento ) == "D" .AND. ;
      ! Empty( ::dFechaDocumento )

      ::oLB_FechaFactura:cText := DToC( ::dFechaDocumento )
   ELSE
      ::oLB_FechaFactura:cText := ""
   ENDIF

   ::oLB_Cliente:cText     := AllTrim( ::cNombreCliente )
   ::oLB_RFC_Cliente:cText := AllTrim( ::cRFCCliente )

   // Texto según el tipo de documento
   DO CASE

   CASE ::nTipoDocumento == EMAIL_CFDI

      cAsunto := ;
         "Envío CFDI - Factura " + ;
         AllTrim( ::cFolioDocumento )

      cMensaje := ;
         "Estimado cliente:" + CRLF + CRLF + ;
         "Adjunto encontrará los archivos XML y PDF correspondientes " + ;
         "a la factura " + AllTrim( ::cFolioDocumento ) + "." + ;
         CRLF + CRLF + ;
         "Saludos."

   CASE ::nTipoDocumento == EMAIL_COMPLEMENTO

      cAsunto := ;
         "Envío CFDI - Complemento de Pago " + ;
         AllTrim( ::cFolioDocumento )

      cMensaje := ;
         "Estimado cliente:" + CRLF + CRLF + ;
         "Adjunto encontrará los archivos correspondientes al " + ;
         "Complemento de Pago " + ;
         AllTrim( ::cFolioDocumento ) + "." + ;
         CRLF + CRLF + ;
         "Saludos."

   CASE ::nTipoDocumento == EMAIL_EDO_CUENTA

      cAsunto := ;
         "Estado de Cuenta - " + ;
         AllTrim( ::cNombreCliente )

      cMensaje := ;
         "Estimado cliente:" + CRLF + CRLF + ;
         "Adjunto encontrará su Estado de Cuenta." + ;
         CRLF + CRLF + ;
         "Saludos."

   CASE ::nTipoDocumento == EMAIL_REMISION

      cAsunto := ;
         "Remisión " + ;
         AllTrim( ::cFolioDocumento )

      cMensaje := ;
         "Estimado cliente:" + CRLF + CRLF + ;
         "Adjunto encontrará el PDF de la remisión " + ;
         AllTrim( ::cFolioDocumento ) + "." + ;
         CRLF + CRLF + ;
         "Saludos."

   CASE ::nTipoDocumento == EMAIL_CONTADOR

      cAsunto := ;
         "Archivos XML y PDF - " + ;
         AllTrim( ::cFolioDocumento )

      cMensaje := ;
         "Buen día:" + CRLF + CRLF + ;
         "Adjunto los archivos XML y PDF de las facturas de " + ;
         AllTrim( ::cFolioDocumento ) + "." + ;
         CRLF + CRLF + ;
         "Saludos."

   OTHERWISE

      cAsunto  := ""
      cMensaje := ""

   ENDCASE

   // Sin XML (remisiones) no tiene caso el boton Ver XML; con ZIP tampoco
   // sirven Ver XML ni Ver PDF.
   ::oBtnVerXML:lEnabled := ! Empty( ::cArchivoXML ) .AND. ::nTipoDocumento != EMAIL_CONTADOR
   ::oBtnVerPDF:lEnabled := ::nTipoDocumento != EMAIL_CONTADOR

   ::oMEM_Asunto:Value      := cAsunto
   ::oMEM_MensajeBody:Value := cMensaje

   // Recuperar correos del catalogo y mostrar destinatarios
   ::CargarCorreosCliente()
   ::CargarDestinatarios()

   // XML y PDF localizados en disco
   ::CargarAdjuntos()

   ::CargarCuentaCorreo()

RETURN NIL

//------------------------------------------------------------------------------
// Agrega los correos del catalogo sin perder los recibidos del formulario origen.
METHOD CargarCorreosCliente() CLASS TFormEnvioDeCorreo
   LOCAL cSQL
   LOCAL cEmails := ""
   LOCAL cCorreo
   LOCAL aCorreos
   LOCAL aTodos := {}
   LOCAL hCorreos := {=>}
   LOCAL oCliente := NIL
   LOCAL oError

   IF ValType( ::aDestinatarios ) == "A"
      FOR EACH cCorreo IN ::aDestinatarios
         IF ValType( cCorreo ) == "C"
            cCorreo := Lower( AllTrim( cCorreo ) )
            IF ! Empty( cCorreo ) .AND. ! hb_HHasKey( hCorreos, cCorreo )
               hCorreos[ cCorreo ] := .T.
               AAdd( aTodos, cCorreo )
            ENDIF
         ENDIF
      NEXT
   ENDIF

   IF Empty( AllTrim( ::cRFCCliente ) ) .OR. ;
      Upper( AllTrim( ::cRFCCliente ) ) == "XAXX010101000"
      ::aDestinatarios := aTodos
      RETURN NIL
   ENDIF

   IF ! Empty( AllTrim( ::cIdCliente ) )
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT email FROM cat_clientes WHERE id_cliente=? AND nif=?", ;
         ::cIdCliente, ::cRFCCliente )
   ELSE
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT email FROM cat_clientes WHERE id_empresa=? AND nif=?", ;
         AppData:cIDCompany, ::cRFCCliente )
   ENDIF

   TRY
      oCliente := AppData:oMySQLMain:Query( cSQL )
      oCliente:nCursorLocation := adUseClient
      oCliente:nCursorType     := adOpenDynamic
      oCliente:nLockType       := adLockOptimistic
      oCliente:Open()
      IF oCliente:lOpen
         IF ! oCliente:Eof()
            oCliente:GoTop()
            IF ValType( oCliente:email ) == "C"
               cEmails := AllTrim( oCliente:email )
            ENDIF
         ENDIF
         oCliente:Close()
      ENDIF
   CATCH oError
      // Si falla la consulta, conservar destinatarios proporcionados.
   END

   aCorreos := hb_ATokens( StrTran( cEmails, ";", "," ), "," )
   FOR EACH cCorreo IN aCorreos
      cCorreo := Lower( AllTrim( cCorreo ) )
      IF ! Empty( cCorreo ) .AND. ! hb_HHasKey( hCorreos, cCorreo )
         hCorreos[ cCorreo ] := .T.
         AAdd( aTodos, cCorreo )
      ENDIF
   NEXT

   ::aDestinatarios := aTodos
RETURN NIL

//------------------------------------------------------------------------------
METHOD CargarDestinatarios() CLASS TFormEnvioDeCorreo

   LOCAL aDatos := {}
   LOCAL cCorreo

   IF ValType( ::aDestinatarios ) != "A"
      ::aDestinatarios := {}
   ENDIF

   FOR EACH cCorreo IN ::aDestinatarios

      cCorreo := AllTrim( cCorreo )

      IF ! Empty( cCorreo )

         // [1] Marca visual
         // [2] Correo electrónico
         // [3] Seleccionado para envío
         //
         // De inicio ningún correo queda seleccionado.
         // Al contador: el correo recordado ya va marcado.
         IF ::nTipoDocumento == EMAIL_CONTADOR
            AAdd( aDatos, { "[X]", cCorreo, .T. } )
         ELSE
            AAdd( aDatos, { "[ ]", cCorreo, .F. } )
         ENDIF

      ENDIF

   NEXT

   ::oBrwDestinatarios:aArrayData := aDatos

   IF Len( aDatos ) > 0
      ::oBrwDestinatarios:GoTop()
   ENDIF

   ::oBrwDestinatarios:Refresh()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CargarAdjuntos() CLASS TFormEnvioDeCorreo

   LOCAL aDatos := {}
   LOCAL lExiste
   LOCAL cArchivo
   LOCAL cNombre
   LOCAL cTamano

   ::aAdjuntos := {}

   //--------------------------------------------------------------------------
   // XML
   //--------------------------------------------------------------------------

   IF ! Empty( ::cArchivoXML )

      cArchivo := AllTrim( ::cArchivoXML )
      lExiste  := File( cArchivo )
      cNombre  := hb_FNameNameExt( cArchivo )

      IF lExiste
         cTamano := FormatearTamanoArchivo( hb_FSize( cArchivo ) )
         AAdd( ::aAdjuntos, cArchivo )
      ELSE
         cTamano := "---"
      ENDIF

      AAdd( aDatos, { ;
         lExiste, ;
         cNombre, ;
         "XML", ;
         cTamano, ;
         IIF( lExiste, "Listo", "No encontrado" ) ;
      } )

   ENDIF

   //--------------------------------------------------------------------------
   // PDF
   //--------------------------------------------------------------------------

   IF ! Empty( ::cArchivoPDF )

      cArchivo := AllTrim( ::cArchivoPDF )
      lExiste  := File( cArchivo )
      cNombre  := hb_FNameNameExt( cArchivo )

      IF lExiste
         cTamano := FormatearTamanoArchivo( hb_FSize( cArchivo ) )
         AAdd( ::aAdjuntos, cArchivo )
      ELSE
         cTamano := "---"
      ENDIF

      AAdd( aDatos, { ;
         lExiste, ;
         cNombre, ;
         "PDF", ;
         cTamano, ;
         IIF( lExiste, "Listo", "No encontrado" ) ;
      } )

   ENDIF

   //--------------------------------------------------------------------------
   // Mostrar resultado
   //--------------------------------------------------------------------------

   ::oBrwAdjuntos:aArrayData := aDatos

   IF Len( aDatos ) > 0
      ::oBrwAdjuntos:GoTop()
   ENDIF

   ::oBrwAdjuntos:Refresh()

RETURN NIL


//------------------------------------------------------------------------------
// Direccion de correo sin espacios ni caracteres invisibles o de control:
// solo deja lo imprimible (ASCII 33-126) y quita < > ( ) : " [ ] \. El ";" pasa a "," (dos correos
// en el mismo renglon siguen separados).
// 2026-12-22: OG, Gmail 400 "Invalid To header" con un correo que se veia bien.
STATIC FUNCTION CorreoLimpio( cCorreo )
   LOCAL cRet := "", cCar, nAsc

   FOR EACH cCar IN StrTran( hb_ValToStr( cCorreo ), ";", "," )
      nAsc := Asc( cCar )
      IF nAsc >= 33 .AND. nAsc <= 126 .AND. !( cCar $ '<>():"[]\' )
         cRet += cCar
      ENDIF
   NEXT

RETURN cRet

//------------------------------------------------------------------------------
STATIC FUNCTION FormatearTamanoArchivo( nBytes )

   LOCAL cTamano

   DO CASE

   CASE nBytes >= ( 1024 * 1024 )

      cTamano := ;
         AllTrim( Str( nBytes / ( 1024 * 1024 ), 10, 2 ) ) + " MB"

   CASE nBytes >= 1024

      cTamano := ;
         AllTrim( Str( nBytes / 1024, 10, 1 ) ) + " KB"

   OTHERWISE

      cTamano := ;
         AllTrim( Str( nBytes ) ) + " B"

   ENDCASE

RETURN cTamano

//------------------------------------------------------------------------------
METHOD CargarCuentaCorreo() CLASS TFormEnvioDeCorreo

   LOCAL oEmpresa
   LOCAL cSQL
   LOCAL cProveedor := ""
   LOCAL cCuenta    := ""
   LOCAL cToken     := ""
   LOCAL cServidor  := ""
   LOCAL cSeguridad := ""
   LOCAL nPuerto    := 0

   ::cNombreEmpresa   := ""
   ::cNombreComercial := ""
   ::cRFCEmisor       := ""
   ::cPathLogo        := ""
   ::cLogoCloud       := ""
   ::cCorreoRespuestas := ""

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT nombre, nombre_comercial, nif, path_logo, logo_cloud, " + ;
      "user_mail, mail_proveedor, mail_token, smtp_server, " + ;
      "smtp_port, smtp_user, smtp_seguridad " + ;
      "FROM cat_empresas " + ;
      "WHERE id_empresa=?", ;
      AppData:cIDCompany )

   oEmpresa := AppData:oMySQLMain:Query( cSQL )

   oEmpresa:nCursorLocation := adUseClient
   oEmpresa:nCursorType     := adOpenDynamic
   oEmpresa:nLockType       := adLockOptimistic
   oEmpresa:Open()

   IF ! oEmpresa:lOpen .OR. oEmpresa:Eof()

      IF oEmpresa:lOpen
         oEmpresa:Close()
      ENDIF

      ::oLB_CuentaCorreo:cText    := "No configurada"
      ::oLB_ProveedorEmail:cText  := "No definido"
      ::oLB_MetodoEnvio:cText     := "No definido"
      ::oLB_EstadoCorreo:cText    := "Sin configurar"

      RETURN NIL

   ENDIF

   oEmpresa:GoTop()

   //---------------------------------------------------------------------------
   // Datos de la empresa emisora
   //---------------------------------------------------------------------------

   IF oEmpresa:nombre != NIL
      ::cNombreEmpresa := AllTrim( oEmpresa:nombre )
   ENDIF

   IF oEmpresa:nombre_comercial != NIL
      ::cNombreComercial := AllTrim( oEmpresa:nombre_comercial )
   ENDIF

   IF oEmpresa:nif != NIL
      ::cRFCEmisor := AllTrim( oEmpresa:nif )
   ENDIF

   IF oEmpresa:path_logo != NIL
      ::cPathLogo := AllTrim( oEmpresa:path_logo )
   ENDIF

   IF oEmpresa:logo_cloud != NIL
      ::cLogoCloud := AllTrim( oEmpresa:logo_cloud )
   ENDIF

   //---------------------------------------------------------------------------
   // Configuración de correo
   //---------------------------------------------------------------------------

   IF oEmpresa:user_mail != NIL
      cCuenta := AllTrim( oEmpresa:user_mail )
      ::cCorreoRespuestas := cCuenta
   ENDIF

   IF oEmpresa:mail_proveedor != NIL
      cProveedor := Upper( AllTrim( oEmpresa:mail_proveedor ) )
   ENDIF

   IF oEmpresa:mail_token != NIL
      cToken := AllTrim( oEmpresa:mail_token )
   ENDIF
   cToken := CorreoCredencial( "mail_token", cToken )

   IF oEmpresa:smtp_server != NIL
      cServidor := AllTrim( oEmpresa:smtp_server )
   ENDIF
   IF oEmpresa:smtp_port != NIL
      nPuerto := Int( Val( hb_ValToStr( oEmpresa:smtp_port ) ) )
   ENDIF
   IF oEmpresa:smtp_seguridad != NIL
      cSeguridad := Upper( AllTrim( oEmpresa:smtp_seguridad ) )
   ENDIF

   oEmpresa:Close()

   //---------------------------------------------------------------------------
   // Mostrar configuración
   //---------------------------------------------------------------------------

   ::oLB_CuentaCorreo:cText := ;
      IIF( Empty( cCuenta ), "No configurada", cCuenta )

   DO CASE

   CASE cProveedor == "GMAIL" .OR. cProveedor == "GOOGLE"

      ::oLB_ProveedorEmail:cText := "Gmail"
      ::oLB_MetodoEnvio:cText    := "OAuth 2.0"

      IF Empty( cToken )
         ::oLB_EstadoCorreo:cText := "No autorizado"
      ELSE
         ::oLB_EstadoCorreo:cText := "Autorizado"
      ENDIF

   CASE cProveedor == "OREGANO"

      ::oLB_ProveedorEmail:cText := "Correo Oregano"
      ::oLB_MetodoEnvio:cText    := "API HTTPS"
      ::oLB_EstadoCorreo:cText   := "Configurado"

   CASE cProveedor == "SMTP" .OR. cProveedor == "MICROSOFT" .OR. cProveedor == "OUTLOOK" .OR. Empty( cProveedor )

      // SMTP propio (Otro SMTP y Microsoft / Outlook).
      ::oLB_ProveedorEmail:cText := IIF( Empty( cServidor ), "SMTP", cServidor )
      ::oLB_MetodoEnvio:cText    := "SMTP " + IIF( cSeguridad == "STARTTLS" .OR. ;
                                    ( Empty( cSeguridad ) .AND. nPuerto == 587 ), "STARTTLS", "SSL/TLS" ) + ;
                                    IIF( nPuerto > 0, " (" + hb_NToS( nPuerto ) + ")", "" )
      ::oLB_EstadoCorreo:cText   := IIF( Empty( cServidor ), "Sin configurar", "Configurado" )

   OTHERWISE

      ::oLB_ProveedorEmail:cText := ;
         IIF( Empty( cProveedor ), "SMTP", cProveedor )

      ::oLB_MetodoEnvio:cText  := "SMTP"
      ::oLB_EstadoCorreo:cText := ;
         IIF( Empty( cCuenta ), "Sin configurar", "Configurado" )

   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD CambiarSeleccionDestinatario() CLASS TFormEnvioDeCorreo

   LOCAL nFila
   LOCAL aDatos

   aDatos := ::oBrwDestinatarios:aArrayData

   IF ValType( aDatos ) != "A" .OR. Len( aDatos ) == 0
      RETURN NIL
   ENDIF

   nFila := ::oBrwDestinatarios:nArrayAt

   IF nFila < 1 .OR. nFila > Len( aDatos )
      RETURN NIL
   ENDIF

   // Estructura:
   // [1] Marca visual
   // [2] Correo electrónico
   // [3] Estado lógico real

   aDatos[ nFila, 3 ] := ! aDatos[ nFila, 3 ]

   IF aDatos[ nFila, 3 ]
      aDatos[ nFila, 1 ] := "[X]"
   ELSE
      aDatos[ nFila, 1 ] := "[ ]"
   ENDIF

   ::oBrwDestinatarios:Refresh()

RETURN NIL


//------------------------------------------------------------------------------
METHOD BtnSeleccionarDestinatarioClick( oSender ) CLASS TFormEnvioDeCorreo

   ::CambiarSeleccionDestinatario()
   ::oBrwDestinatarios:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDestinatariosKeyDown( oSender, nKey, nFlags ) CLASS TFormEnvioDeCorreo

   HB_SYMBOL_UNUSED( nFlags )

   // VK_SPACE = 32
   IF nKey == 32

      ::CambiarSeleccionDestinatario()

      // Consumimos la tecla para evitar el procesamiento
      // posterior de Windows.
      RETURN 0

   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDestinatariosColumn1GetData( oSender, Value, nImage ) CLASS TFormEnvioDeCorreo

  IF Value == "[X]"
     Value:= ""
     nImage:= 1
  ELSE
     Value:= ""
     nImage:= 2
  ENDIF


RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarCorreoClick( oSender ) CLASS TFormEnvioDeCorreo

   LOCAL cCorreo
   LOCAL aDatos
   LOCAL aFila

   HB_SYMBOL_UNUSED( oSender )

   cCorreo := Lower( AllTrim( ::oED_NuevoCorreo:Value ) )

   IF Empty( cCorreo )

      AvisoGrande( ;
         "Indique el correo electrónico que desea agregar.", ;
         "Agregar destinatario" )

      ::oED_NuevoCorreo:SetFocus()

      RETURN NIL

   ENDIF

   // Validación básica de dirección de correo
   IF At( "@", cCorreo ) <= 1 .OR. ;
      At( ".", SubStr( cCorreo, At( "@", cCorreo ) + 2 ) ) == 0

      AvisoGrande( ;
         "La dirección de correo electrónico no es válida." + ;
         CRLF + CRLF + ;
         cCorreo, ;
         "Agregar destinatario" )

      ::oED_NuevoCorreo:SetFocus()

      RETURN NIL

   ENDIF

   aDatos := ::oBrwDestinatarios:aArrayData

   IF ValType( aDatos ) != "A"
      aDatos := {}
   ENDIF

   // Evitar destinatarios duplicados
   FOR EACH aFila IN aDatos

      IF Len( aFila ) >= 2 .AND. ;
         Lower( AllTrim( aFila[ 2 ] ) ) == cCorreo

         InfoGrande( ;
            "El correo electrónico ya se encuentra en la lista." + ;
            CRLF + CRLF + ;
            cCorreo, ;
            "Agregar destinatario" )

         ::oED_NuevoCorreo:SetFocus()

         RETURN NIL

      ENDIF

   NEXT

   // [1] Marca visual / icono seleccionado
   // [2] Correo electrónico
   // [3] Seleccionado para envío
   //
   // El correo agregado manualmente queda seleccionado automáticamente.
   AAdd( aDatos, { "[X]", cCorreo, .T. } )

   ::oBrwDestinatarios:aArrayData := aDatos

   // Posicionarnos en el correo recién agregado
   ::oBrwDestinatarios:nArrayAt := Len( aDatos )
   ::oBrwDestinatarios:Refresh()

   // Persistir al pulsar Agregar, no durante la apertura del formulario.
   OreganoTrazaCorreo( "BOTON AGREGAR: " + cCorreo )
   ::GuardarCorreosCliente( cCorreo )

   ::oED_NuevoCorreo:Value := ""
   ::oED_NuevoCorreo:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnAgregarCorreoClick( oSender ) CLASS TFormEnvioDeCorreo

   HB_SYMBOL_UNUSED( oSender )
   ::oED_NuevoCorreo:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEliminarCorreoClick( oSender ) CLASS TFormEnvioDeCorreo
   LOCAL aDatos
   LOCAL nPos
   LOCAL cCorreo

   HB_SYMBOL_UNUSED( oSender )

   aDatos := ::oBrwDestinatarios:aArrayData

   IF ValType( aDatos ) != "A" .OR. Len( aDatos ) == 0
      RETURN NIL
   ENDIF

   // Posición real dentro de aArrayData.
   nPos := ::oBrwDestinatarios:nArrayPos()

   IF nPos < 1 .OR. nPos > Len( aDatos )
      RETURN NIL
   ENDIF

   cCorreo := AllTrim( aDatos[ nPos, 2 ] )

   IF ! PreguntaGrande( ;
      "¿Desea quitar este correo de los destinatarios?" + ;
      CRLF + CRLF + ;
      cCorreo, ;
      "Quitar destinatario" )

      RETURN NIL

   ENDIF

   ADel( aDatos, nPos )
   ASize( aDatos, Len( aDatos ) - 1 )

   ::oBrwDestinatarios:aArrayData := aDatos

   IF Len( aDatos ) > 0

      // Si eliminamos la última fila, posicionarnos
      // ahora sobre la nueva última fila.
      IF nPos > Len( aDatos )
         ::oBrwDestinatarios:nArrayAt := Len( aDatos )
      ELSE
         ::oBrwDestinatarios:nArrayAt := nPos
      ENDIF

   ENDIF

   ::oBrwDestinatarios:Refresh()
   ::oBrwDestinatarios:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwAdjuntosColumn1GetData( oSender, Value, nImage ) CLASS TFormEnvioDeCorreo

LOCAL nPos
   LOCAL aDatos
   LOCAL lExiste
   LOCAL cTipo

   HB_SYMBOL_UNUSED( oSender )

   aDatos := ::oBrwAdjuntos:aArrayData

   IF ValType( aDatos ) != "A" .OR. Len( aDatos ) == 0
      Value := ""
      RETURN NIL
   ENDIF

   nPos := ::oBrwAdjuntos:nArrayPos()

   IF nPos < 1 .OR. nPos > Len( aDatos )
      Value := ""
      RETURN NIL
   ENDIF

   lExiste := aDatos[ nPos, 1 ]
   cTipo   := Upper( AllTrim( aDatos[ nPos, 3 ] ) )

   Value := ""

   IF ! lExiste

      nImage := 3

   ELSEIF cTipo == "XML"

      nImage := 1

   ELSEIF cTipo == "PDF"

      nImage := 2

   ELSE

      nImage := 3

   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVerXMLClick( oSender ) CLASS TFormEnvioDeCorreo

   LOCAL cFileXML

   HB_SYMBOL_UNUSED( oSender )

   cFileXML := AllTrim( ::cArchivoXML )

   IF Empty( cFileXML ) .OR. ! File( cFileXML )
      AvisoGrande( "El archivo XML no existe:" + CRLF + CRLF + ;
               cFileXML, ;
               "Ver archivo XML" )
      RETURN NIL
   ENDIF

   wapi_ShellExecute( ::Handle, ;
                      "open", ;
                      "XmlViewer.exe", ;
                      cFileXML, ;
                      Application:cDirectory + "MindFusion XML Viewer", ;
                      SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnVerPDFClick( oSender ) CLASS TFormEnvioDeCorreo

   LOCAL cFilePDF

   HB_SYMBOL_UNUSED( oSender )

   cFilePDF := AllTrim( ::cArchivoPDF )

   IF Empty( cFilePDF ) .OR. ! File( cFilePDF )
      AvisoGrande( "El archivo PDF no existe:" + CRLF + CRLF + ;
               cFilePDF, ;
               "Vista previa del PDF" )
      RETURN NIL
   ENDIF

   IF ! HB_FileExists( Application:cDirectory + "sumatrapdf.exe" )

      IF wapi_ShellExecute( 0, "open", cFilePDF, , 0, SW_SHOWNORMAL ) == 0

         WITH OBJECT TFormViewPDF():New( Self )
            :cFilePDF  := cFilePDF
            :nShowMode := smMAXIMIZE
            :ShowModal()
         END WITH

      ENDIF

   ELSE

      WITH OBJECT TFormViewPDF():New( Self )
         :cFilePDF  := cFilePDF
         :nShowMode := smMAXIMIZE
         :ShowModal()
      END WITH

   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD OreganoCard2Click( oSender ) CLASS TFormEnvioDeCorreo

   LOCAL cHTML

   HB_SYMBOL_UNUSED( oSender )

   cHTML := ::CrearHTMLCorreo()

   IF Empty( cHTML )
      RETURN NIL
   ENDIF

   WITH OBJECT TFormPreviewCorreo():New( Self )
      :cHTML := cHTML
      :CargarHTML()
      :ShowModal()
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearHTMLCorreo() CLASS TFormEnvioDeCorreo
   LOCAL cHTML
   LOCAL cMensaje
   LOCAL cFolio
   LOCAL cCliente
   LOCAL cRFC
   LOCAL cFecha
   LOCAL cEmisor
   LOCAL cRazonSocial
   LOCAL cRFCEmisor
   LOCAL cLogo
   LOCAL cRespuesta
   LOCAL cBloqueRespuesta := ""
   LOCAL lRem := ( ::nTipoDocumento == EMAIL_REMISION )
   LOCAL lZip := ( ::nTipoDocumento == EMAIL_CONTADOR )

   cFolio       := AllTrim( ::cFolioDocumento )
   cCliente     := AllTrim( ::cNombreCliente )
   cRFC         := AllTrim( ::cRFCCliente )
   cEmisor      := AllTrim( ::cNombreComercial )
   cRazonSocial := AllTrim( ::cNombreEmpresa )
   cRFCEmisor   := AllTrim( ::cRFCEmisor )
   cLogo        := AllTrim( ::cLogoCloud )
   cRespuesta   := AllTrim( ::cCorreoRespuestas )

   // No insertar direcciones con caracteres de control en el HTML.
   IF At( Chr( 13 ), cRespuesta ) > 0 .OR. ;
      At( Chr( 10 ), cRespuesta ) > 0 .OR. ;
      At( "@", cRespuesta ) == 0
      cRespuesta := ""
   ENDIF
   cRespuesta := OreganoHTMLSeguro( cRespuesta )

   IF ! Empty( cRespuesta )
      cBloqueRespuesta := ;
         '<td width="50%" valign="top" style="padding:15px 12px 15px 18px;border-left:1px solid #dce7da;">' + ;
         '<div style="font-size:12px;font-weight:bold;color:#315f2b;margin-bottom:7px;">CORREO PARA RESPUESTAS</div>' + ;
         '<div style="font-size:13px;overflow-wrap:anywhere;word-break:break-word;">' + ;
         '<a href="mailto:' + cRespuesta + '" style="color:#176a37;text-decoration:underline;cursor:pointer;">' + ;
         cRespuesta + '</a></div>' + ;
         '<div style="font-size:11px;line-height:16px;color:#777777;margin-top:7px;">Puede responder directamente a este mensaje.</div>' + ;
         '</td>'
   ENDIF

   // Solo mostrar logos publicos HTTPS y escapar atributos HTML.
   IF Lower( Left( cLogo, 8 ) ) != "https://" .OR. ;
      At( '"', cLogo ) > 0 .OR. At( "'", cLogo ) > 0 .OR. ;
      At( "<", cLogo ) > 0 .OR. At( ">", cLogo ) > 0 .OR. ;
      At( Chr( 13 ), cLogo ) > 0 .OR. At( Chr( 10 ), cLogo ) > 0
      cLogo := ""
   ENDIF
   cLogo := StrTran( cLogo, "&", "&amp;" )

   IF Empty( cEmisor )
      cEmisor := cRazonSocial
   ENDIF

   // Escapar datos comerciales antes de insertarlos en el HTML.
   cEmisor      := OreganoHTMLSeguro( cEmisor )
   cRazonSocial := OreganoHTMLSeguro( cRazonSocial )
   cRFCEmisor   := OreganoHTMLSeguro( cRFCEmisor )
   IF ValType( ::dFechaDocumento ) == "D" .AND. ! Empty( ::dFechaDocumento )
      cFecha := DToC( ::dFechaDocumento )
   ELSE
      cFecha := ""
   ENDIF

   cMensaje := OreganoHTMLSeguro( AllTrim( ::oMEM_MensajeBody:Value ) )
   cMensaje := StrTran( cMensaje, CRLF, "<br>" )
   cMensaje := StrTran( cMensaje, Chr( 10 ), "<br>" )
   cHTML := '<!DOCTYPE html>' + ;
      '<html>' + ;
      '<head>' + ;
      '<meta charset="UTF-8">' + ;
      '<meta name="viewport" content="width=device-width, initial-scale=1.0">' + ;
      '</head>' + ;
      '<body style="margin:0;padding:0;background-color:#f4f6f4;font-family:Arial,Helvetica,sans-serif;color:#303030;">' + ;
      '<table width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#f4f6f4;padding:28px 12px;">' + ;
      '<tr><td align="center">' + ;
      '<table width="640" cellpadding="0" cellspacing="0" border="0" style="width:100%;max-width:640px;background-color:#ffffff;border:1px solid #dfe5df;border-radius:10px;overflow:hidden;">' + ;
      '<tr>' + ;
      '<td style="background-color:#f7faf7;border-bottom:4px solid #5a9b45;padding:24px 30px;">' + ;
      '<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">' + ;
      '<tr>' + ;
      IIF( ! Empty( cLogo ), ;
         '<td width="145" valign="middle" style="width:145px;padding:0 16px 0 0;">' + ;
         '<img src="' + cLogo + '" alt="Logotipo" width="130" ' + ;
         'style="display:block;width:auto;max-width:130px;max-height:90px;height:auto;border:0;">' + ;
         '</td>', ;
         '' ) + ;
      '<td valign="middle" align="left" style="text-align:left;">' + ;
      '<div style="font-size:20px;line-height:26px;font-weight:bold;color:#245B32;word-wrap:break-word;">' + cEmisor + '</div>' + ;
      '<div style="font-size:12px;line-height:18px;color:#65716A;padding-top:7px;">' + IIF( lZip, 'Archivos para contabilidad', IIF( lRem, 'Documento sin valor fiscal', 'Este es un comprobante fiscal' ) ) + '</div>' + ;
      '<div style="font-size:11px;line-height:16px;color:#777777;padding-top:7px;">' + cRazonSocial + '</div>' + ;
      '<div style="font-size:11px;line-height:16px;color:#777777;">RFC: ' + cRFCEmisor + '</div>' + ;
      '</td>' + ;
      '</tr>' + ;
      '</table>' + ;
      '</td>' + ;
      '</tr>' + ;
      '<tr>' + ;
      '<td style="padding:30px 32px 12px 32px;">' + ;
      '<div style="font-size:22px;font-weight:bold;color:#263b27;margin-bottom:8px;">' + IIF( lZip, 'Env&iacute;o de archivos del periodo', IIF( lRem, 'Env&iacute;o de Remisi&oacute;n', 'Env&iacute;o de Factura Electr&oacute;nica' ) ) + '</div>' + ;
      '<div style="font-size:14px;color:#707070;">' + IIF( lZip, 'Se adjuntan los XML y PDF del periodo en archivos ZIP.', IIF( lRem, 'Se adjunta el PDF de su remisi&oacute;n.', 'Se adjuntan los archivos fiscales correspondientes a su factura.' ) ) + '</div>' + ;
      '</td>' + ;
      '</tr>' + ;
      '<tr>' + ;
      '<td style="padding:14px 32px 8px 32px;">' + ;
      '<table width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#f7faf7;border:1px solid #dce7da;border-radius:7px;">' + ;
      '<tr>' + ;
      '<td style="padding:18px 20px;">' + ;
      '<table width="100%" cellpadding="4" cellspacing="0" border="0" style="font-size:14px;">' + ;
      '<tr><td width="110" style="color:#777777;">' + IIF( lZip, 'Periodo:', IIF( lRem, 'Remisi&oacute;n:', 'Factura:' ) ) + '</td><td style="font-weight:bold;color:#222222;">' + cFolio + '</td></tr>' + ;
      '<tr><td style="color:#777777;">Fecha:</td><td style="font-weight:bold;color:#222222;">' + cFecha + '</td></tr>' + ;
      IIF( lZip, '', ;
      '<tr><td style="color:#777777;">Cliente:</td><td style="font-weight:bold;color:#222222;">' + cCliente + '</td></tr>' + ;
      '<tr><td style="color:#777777;">R.F.C.:</td><td style="font-weight:bold;color:#222222;">' + cRFC + '</td></tr>' ) + ;
      '</table>' + ;
      '</td>' + ;
      '</tr>' + ;
      '</table>' + ;
      '</td>' + ;
      '</tr>' + ;
      '<tr>' + ;
      '<td style="padding:22px 32px;font-size:15px;line-height:1.65;color:#333333;">' + ;
      cMensaje + ;
      '</td>' + ;
      '</tr>' + ;
      '<tr>' + ;
      '<td style="padding:0 32px 28px 32px;">' + ;
      '<table width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#f8f9f8;border-left:4px solid #5a9b45;">' + ;
      '<tr>' + ;
      '<td style="padding:0;">' + ;
      '<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">' + ;
      '<tr>' + ;
      '<td width="50%" valign="top" style="padding:15px 18px;">' + ;
      '<div style="font-size:13px;font-weight:bold;color:#315f2b;margin-bottom:7px;">ARCHIVOS ADJUNTOS</div>' + ;
      '<div style="font-size:13px;color:#555555;line-height:20px;">' + IIF( lZip, 'ZIP &nbsp;&bull;&nbsp; XML del periodo<br>ZIP &nbsp;&bull;&nbsp; PDF del periodo', IIF( lRem, 'PDF &nbsp;&bull;&nbsp; Remisi&oacute;n', 'XML &nbsp;&bull;&nbsp; Comprobante fiscal<br>PDF &nbsp;&bull;&nbsp; Representaci&oacute;n impresa' ) ) + '</div>' + ;
      '</td>' + ;
      cBloqueRespuesta + ;
      '</tr>' + ;
      '</table>' + ;
      '</td>' + ;
      '</tr>' + ;
      '</table>' + ;
      '</td>' + ;
      '</tr>' + ;
      '<tr>' + ;
      '<td align="center" style="background-color:#f4f6f4;border-top:1px solid #e0e5e0;padding:20px 30px;font-size:11px;line-height:1.6;color:#888888;">' + ;
      'Este correo fue generado autom&aacute;ticamente.' + ;
      '<br>' + ;
      IIF( lZip, 'Conserve los archivos ZIP adjuntos para sus registros.', IIF( lRem, 'Conserve el archivo PDF adjunto para sus registros.', 'Conserve los archivos XML y PDF adjuntos para sus registros.' ) ) + ;
      '</td>' + ;
      '</tr>' + ;
      '</table>' + ;
      '</td></tr>' + ;
      '</table>' + ;
      '</body>' + ;
      '</html>'
RETURN cHTML

//------------------------------------------------------------------------------

//------------------------------------------------------------------------------
// Nombre del documento para los avisos ("Se enviara la factura ...").
STATIC FUNCTION EnvioDocTexto( nTipo )
   DO CASE
   CASE nTipo == EMAIL_COMPLEMENTO
      RETURN "el complemento de pago"
   CASE nTipo == EMAIL_EDO_CUENTA
      RETURN "el estado de cuenta"
   CASE nTipo == EMAIL_REMISION
      RETURN "la remisión"
   CASE nTipo == EMAIL_CONTADOR
      RETURN "el paquete de archivos de"
   ENDCASE
RETURN "la factura"

//------------------------------------------------------------------------------
STATIC FUNCTION OreganoHTMLSeguro( cTexto )
   cTexto := StrTran( cTexto, "&", "&amp;" )
   cTexto := StrTran( cTexto, "<", "&lt;" )
   cTexto := StrTran( cTexto, ">", "&gt;" )
   cTexto := StrTran( cTexto, '"', "&quot;" )
   cTexto := StrTran( cTexto, "'", "&#39;" )
   // HTML entities: independientes de la pagina de codigos del PRG.
   cTexto := StrTran( cTexto, Chr( 225 ), "&aacute;" )
   cTexto := StrTran( cTexto, Chr( 233 ), "&eacute;" )
   cTexto := StrTran( cTexto, Chr( 237 ), "&iacute;" )
   cTexto := StrTran( cTexto, Chr( 243 ), "&oacute;" )
   cTexto := StrTran( cTexto, Chr( 250 ), "&uacute;" )
   cTexto := StrTran( cTexto, Chr( 241 ), "&ntilde;" )
   cTexto := StrTran( cTexto, Chr( 193 ), "&Aacute;" )
   cTexto := StrTran( cTexto, Chr( 201 ), "&Eacute;" )
   cTexto := StrTran( cTexto, Chr( 205 ), "&Iacute;" )
   cTexto := StrTran( cTexto, Chr( 211 ), "&Oacute;" )
   cTexto := StrTran( cTexto, Chr( 218 ), "&Uacute;" )
   cTexto := StrTran( cTexto, Chr( 209 ), "&Ntilde;" )
RETURN cTexto

//------------------------------------------------------------------------------
// Traza persistente en el directorio de trabajo de Oregano.
STATIC FUNCTION OreganoTrazaCorreo( cMensaje )
   LOCAL cArchivo := "Oregano_Correo_Trace.log"
   LOCAL hArchivo := FOpen( cArchivo, 2 )
   LOCAL cLinea := DToC( Date() ) + " " + Time() + " | " + cMensaje + Chr(13) + Chr(10)

   IF hArchivo < 0
      hArchivo := FCreate( cArchivo )
   ELSE
      FSeek( hArchivo, 0, 2 )
   ENDIF

   IF hArchivo >= 0
      FWrite( hArchivo, cLinea )
      FClose( hArchivo )
   ENDIF
RETURN NIL
