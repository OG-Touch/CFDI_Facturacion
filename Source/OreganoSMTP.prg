#include "Xailer.ch"
#include "hbcurl.ch"

// Version que se reporta al servidor (bitacora correo_envios_srv).
#define OREGANO_API_VERSION   "CFDI-2026.11"

// Desfase (segundos) entre el reloj del equipo y el del servidor; se ajusta
// solo cuando el servidor responde FIRMA_HORA.
STATIC s_nApiDesfase := 0

// Correo Oregano: la contrasena SMTP permanece en el hosting. Sin activacion ni
// clave por cliente: cada peticion va firmada (OreganoApi_Llamar). El servidor
// registra el RFC en su primer envio y controla bloqueos y limites diarios.
// Devuelve { lAceptado, cError }. Se puede ejecutar desde TFuture: nunca lanza
// error y siempre deja rastro en EMPRESAS\CORREO.log (sin destinatarios ni contenido).
FUNCTION Oregano_CURL_Enviar( hSMTP )
   LOCAL aRes, oErr
   LOCAL nIni := hb_MilliSeconds()

   TRY
      aRes := OreganoCorreo_Enviar( hSMTP )
   CATCH oErr
      aRes := { .F., "Error interno al enviar: " + hb_ValToStr( oErr:Description ) + ;
                     " " + hb_ValToStr( oErr:Operation ) }
   END TRY
   IF ! HB_ISARRAY( aRes ) .OR. Len( aRes ) < 2
      aRes := { .F., "Error interno al enviar: resultado no valido." }
   ENDIF
   CorreoLog( "OREGANO: RFC " + AllTrim( hb_ValToStr( hb_HGetDef( hSMTP, "rfc", "" ) ) ) + ;
              IIF( aRes[ 1 ], " enviado", " ERROR: " + hb_ValToStr( aRes[ 2 ] ) ) + ;
              " (" + hb_NToS( Round( ( hb_MilliSeconds() - nIni ) / 1000, 1 ) ) + " s)" )

   RETURN aRes

STATIC FUNCTION OreganoCorreo_Enviar( hSMTP )
   LOCAL hPeticion := {=>}
   LOCAL aArchivos := {}
   LOCAL cArchivo
   LOCAL cJson
   LOCAL cNombre
   LOCAL cCA := hb_HGetDef( hSMTP, "ca_file", "" )
   LOCAL cUrl := hb_HGetDef( hSMTP, "api_url", "" )
   LOCAL hAdjunto
   LOCAL aR

   IF Left( Lower( cUrl ), 8 ) != "https://"
      RETURN { .F., "La URL del servicio debe usar HTTPS." }
   ENDIF
   IF Empty( cCA ) .OR. ! File( cCA )
      RETURN { .F., "No se encontro el certificado CA: " + cCA }
   ENDIF
   IF ! HB_ISCHAR( hb_HGetDef( hSMTP, "rfc", NIL ) ) .OR. Empty( hSMTP[ "rfc" ] )
      RETURN { .F., "La empresa no tiene RFC emisor configurado." }
   ENDIF

   FOR EACH cArchivo IN hb_HGetDef( hSMTP, "attachments", {} )
      IF ! File( cArchivo )
         RETURN { .F., "No existe el adjunto: " + cArchivo }
      ENDIF
      IF hb_FSize( cArchivo ) > 8 * 1024 * 1024
         RETURN { .F., "Adjunto mayor de 8 MB: " + cArchivo }
      ENDIF
      hAdjunto := {=>}
      hAdjunto[ "name" ] := hb_FNameNameExt( cArchivo )
      hAdjunto[ "data" ] := hb_base64Encode( hb_MemoRead( cArchivo ) )   // MemoRead recorta un Chr(26) final
      AAdd( aArchivos, hAdjunto )
   NEXT

   cNombre := hb_HGetDef( hSMTP, "nombre", "" )
   cNombre := IIF( HB_ISCHAR( cNombre ), AllTrim( cNombre ), "" )

   hPeticion[ "company" ] := hb_HGetDef( hSMTP, "company", "" )
   hPeticion[ "rfc" ] := Upper( AllTrim( hSMTP[ "rfc" ] ) )
   hPeticion[ "nombre" ] := hb_StrToUTF8( cNombre, "ESWIN" )
   hPeticion[ "version" ] := OREGANO_API_VERSION
   hPeticion[ "to" ] := hb_HGetDef( hSMTP, "to", "" )
   hPeticion[ "reply_to" ] := hb_HGetDef( hSMTP, "reply_to", "" )
   hPeticion[ "subject" ] := hb_StrToUTF8( hb_HGetDef( hSMTP, "subject", "" ), "ESWIN" )
   hPeticion[ "html" ] := hb_StrToUTF8( hb_HGetDef( hSMTP, "body", "" ), "ESWIN" )
   hPeticion[ "attachments" ] := aArchivos
   cJson := hb_jsonEncode( hPeticion )

   aR := OreganoApi_Llamar( cUrl, cJson, cCA, 90 )
   IF ! Empty( aR[ 1 ] )
      RETURN { .F., aR[ 1 ] }
   ENDIF
   IF aR[ 2 ] == 200 .AND. hb_HGetDef( aR[ 3 ], "ok", .F. ) == .T.
      RETURN { .T., "" }
   ENDIF
RETURN { .F., OreganoApi_Error( aR ) }

//------------------------------------------------------------------------------
// Llamada firmada a oregano_api. cCuerpo == "" hace GET (se firma sha256("")).
// FIRMA (igual que oregano_privado/correo_lib.php):
//   X-Oregano-Ts     segundos Unix UTC (+ desfase aprendido del servidor)
//   X-Oregano-Nonce  32 hex aleatorios
//   X-Oregano-Firma  hex( HMAC-SHA256( "v1\n" + ts + "\n" + nonce + "\n" + sha256hex(cuerpo),
//                                      OreganoApiSecreto() ) )
// Si el servidor responde FIRMA_HORA (reloj del equipo distinto) se corrige con su
// hora y se reintenta UNA vez, con otro nonce.
// Devuelve { cError, nHTTP, hRespuesta }: cError vacio = hubo respuesta JSON.
//------------------------------------------------------------------------------
STATIC FUNCTION OreganoApi_Llamar( cUrl, cCuerpo, cCA, nTimeout )
   LOCAL aR, nIntento, nTsServidor

   FOR nIntento := 1 TO 2
      aR := OreganoApi_Peticion( cUrl, cCuerpo, cCA, nTimeout )
      CorreoLog( "API " + hb_FNameNameExt( cUrl ) + " intento " + hb_NToS( nIntento ) + ": " + ;
                 IIF( Empty( aR[ 1 ] ), "HTTP " + hb_NToS( aR[ 2 ] ) + ;
                      " codigo '" + hb_ValToStr( hb_HGetDef( aR[ 3 ], "codigo", "" ) ) + "'", aR[ 1 ] ) + ;
                 " [" + aR[ 4 ] + "]" )
      IF nIntento == 1 .AND. Empty( aR[ 1 ] ) .AND. aR[ 2 ] == 401 .AND. ;
         hb_HGetDef( aR[ 3 ], "codigo", "" ) == "FIRMA_HORA"
         nTsServidor := hb_HGetDef( aR[ 3 ], "ts_servidor", NIL )
         IF HB_ISNUMERIC( nTsServidor )
            s_nApiDesfase := Int( nTsServidor ) - OreganoUnixTime()
            LOOP
         ENDIF
      ENDIF
      EXIT
   NEXT

   RETURN aR

STATIC FUNCTION OreganoApi_Peticion( cUrl, cCuerpo, cCA, nTimeout )
   LOCAL hCurl := NIL
   LOCAL hRespuesta := NIL
   LOCAL cRespuesta := ""
   LOCAL cError := ""
   LOCAL nRC := -1
   LOCAL nHTTP := 0
   LOCAL oError
   LOCAL cTs, cNonce, cHash, cFirma, cDetalle := ""

   cTs    := hb_NToS( OreganoUnixTime() + s_nApiDesfase )
   cNonce := Lower( hb_StrToHex( hb_randStr( 16 ) ) )
   cHash  := hb_SHA256( cCuerpo )
   IF Len( cHash ) == 32                         // por si regresara binario
      cHash := hb_StrToHex( cHash )
   ENDIF
   cFirma := HB_HMAC_SHA256( "v1" + Chr( 10 ) + cTs + Chr( 10 ) + cNonce + Chr( 10 ) + Lower( cHash ), ;
                             OreganoApiSecreto() )
   IF Len( cFirma ) == 32
      cFirma := hb_StrToHex( cFirma )
   ENDIF
   cFirma := Lower( cFirma )

   TRY
      curl_global_init()
      hCurl := curl_easy_init()
      curl_easy_setopt( hCurl, HB_CURLOPT_URL, cUrl )
      curl_easy_setopt( hCurl, HB_CURLOPT_USERAGENT, "OreganoFacturacion/1.0" )   // sin User-Agent el hosting responde 403
      IF Empty( cCuerpo )
         curl_easy_setopt( hCurl, HB_CURLOPT_HTTPHEADER, ;
            { "Accept: application/json", ;
              "X-Oregano-Ts: " + cTs, "X-Oregano-Nonce: " + cNonce, "X-Oregano-Firma: " + cFirma } )
      ELSE
         curl_easy_setopt( hCurl, HB_CURLOPT_POST, .T. )
         // "Expect:" vacio: sin esperar "100 Continue" antes de mandar el cuerpo.
         curl_easy_setopt( hCurl, HB_CURLOPT_HTTPHEADER, ;
            { "Content-Type: application/json; charset=utf-8", "Accept: application/json", "Expect:", ;
              "X-Oregano-Ts: " + cTs, "X-Oregano-Nonce: " + cNonce, "X-Oregano-Firma: " + cFirma } )
         // Mismo orden que swsapien.prg (probado con este libcurl 7.58): primero el
         // tamano y luego COPYPOSTFIELDS. Con POSTFIELDS y despues POSTFIELDSIZE
         // libcurl mandaba Content-Length pero 0 bytes de cuerpo (timeout).
         curl_easy_setopt( hCurl, HB_CURLOPT_POSTFIELDSIZE, hb_BLen( cCuerpo ) )
         curl_easy_setopt( hCurl, HB_CURLOPT_COPYPOSTFIELDS, cCuerpo )
      ENDIF
      curl_easy_setopt( hCurl, HB_CURLOPT_CAINFO, cCA )
      curl_easy_setopt( hCurl, HB_CURLOPT_SSL_VERIFYPEER, .T. )
      curl_easy_setopt( hCurl, HB_CURLOPT_SSL_VERIFYHOST, 2 )
      curl_easy_setopt( hCurl, HB_CURLOPT_FOLLOWLOCATION, .F. )
      curl_easy_setopt( hCurl, HB_CURLOPT_CONNECTTIMEOUT, 15 )
      curl_easy_setopt( hCurl, HB_CURLOPT_TIMEOUT, nTimeout )
      curl_easy_setopt( hCurl, HB_CURLOPT_HTTP_VERSION, HB_CURL_HTTP_VERSION_1_1 )
      curl_easy_setopt( hCurl, HB_CURLOPT_NOSIGNAL, .T. )
      curl_easy_setopt( hCurl, HB_CURLOPT_DL_BUFF_SETUP, "" )
      nRC := curl_easy_perform( hCurl )
      // Diagnostico: cuanto se mando y cuanto se recibio (sin contenido).
      cDetalle := "cuerpo " + hb_NToS( hb_BLen( cCuerpo ) ) + " b" + ;
                  ", encabezados enviados " + hb_ValToStr( curl_easy_getinfo( hCurl, HB_CURLINFO_REQUEST_SIZE ) ) + ;
                  ", cuerpo enviado " + hb_ValToStr( curl_easy_getinfo( hCurl, HB_CURLINFO_SIZE_UPLOAD ) ) + ;
                  ", recibido " + hb_ValToStr( curl_easy_getinfo( hCurl, HB_CURLINFO_SIZE_DOWNLOAD ) ) + ;
                  ", HTTP " + hb_ValToStr( curl_easy_getinfo( hCurl, HB_CURLINFO_RESPONSE_CODE ) ) + ;
                  ", ts " + cTs + ", firma " + hb_NToS( Len( cFirma ) ) + " car"
      IF nRC == 0
         nHTTP := curl_easy_getinfo( hCurl, HB_CURLINFO_RESPONSE_CODE )
         cRespuesta := curl_easy_dl_buff_get( hCurl )
         IF !( hb_jsonDecode( cRespuesta, @hRespuesta ) > 0 .AND. ValType( hRespuesta ) == "H" )
            hRespuesta := NIL
            cError := "Respuesta no valida del servicio Oregano (HTTP " + hb_ntos( nHTTP ) + ")."
         ENDIF
      ELSE
         cError := "cURL [" + hb_ntos( nRC ) + "]: " + curl_easy_strerror( nRC )
      ENDIF
   CATCH oError
      cError := "Error al llamar al servicio Oregano: " + oError:Description
   END
   IF hCurl != NIL
      curl_easy_cleanup( hCurl )
   ENDIF

   RETURN { cError, nHTTP, IIF( hRespuesta == NIL, {=>}, hRespuesta ), cDetalle }

// Texto del error que regreso el servidor (viene en UTF-8).
STATIC FUNCTION OreganoApi_Error( aR )
   LOCAL cError := hb_HGetDef( aR[ 3 ], "error", "" )

   IF ! HB_ISCHAR( cError ) .OR. Empty( cError )
      RETURN "El servicio Oregano rechazo la solicitud (HTTP " + hb_ntos( aR[ 2 ] ) + ")."
   ENDIF

   RETURN hb_UTF8ToStr( cError, "ESWIN" )

// Mantener compatibilidad con las llamadas existentes.
FUNCTION Oregano_SMTP_Enviar( hSMTP )
   IF hb_HGetDef( hSMTP, "motor", "CURL" ) == "CDO"
      RETURN Oregano_CDO_Prueba( hSMTP )
   ENDIF
RETURN Oregano_CURL_Enviar( hSMTP )

FUNCTION OreganoSMTP_ValidarPassword()
RETURN .T. // No se distribuye contrasena SMTP al cliente.

// Motor CDO antiguo para otros proyectos que lo utilicen.
FUNCTION Oregano_CDO_Prueba( hSMTP )
   LOCAL oMail := NIL
   LOCAL oError
   LOCAL cError := ""
   LOCAL lEnviado := .F.
   TRY
      oMail := TCdoMail():New()
      oMail:Create()
      WITH OBJECT oMail
         :cFrom         := hSMTP[ "from" ]
         :cServer       := hSMTP[ "server" ]
         :nPort         := hSMTP[ "port" ]
         :cUser         := hSMTP[ "user" ]
         :cPassword     := hSMTP[ "password" ]
         :lAuthenticate := hSMTP[ "auth" ]
         :lSSL          := hSMTP[ "ssl" ]
         :lGmailOptions := .F.
         :cTO           := hSMTP[ "to" ]
         :cSubject      := hSMTP[ "subject" ]
         :cMessage      := hSMTP[ "body" ]
         :lHtml         := hSMTP[ "html" ]
         :aAttachments  := hSMTP[ "attachments" ]
         lEnviado       := :Send()
      END WITH
      IF ! lEnviado
         cError := "TCdoMail:Send() devolvio .F."
      ENDIF
   CATCH oError
      cError := oError:Description
   END
   IF oMail != NIL
      TRY
         oMail:Free()
      CATCH oError
      END
   ENDIF
RETURN { lEnviado, cError }

// Descarga la configuracion general OAuth desde el hosting (peticion firmada).
// No modifica los tokens individuales de Gmail.
FUNCTION Oregano_Google_Descargar()
   LOCAL cCA := Application:cDirectory + "cacert.pem"
   LOCAL aR

   IF ! File( cCA )
      RETURN { .F., "No se encontro cacert.pem.", "", "" }
   ENDIF
   aR := OreganoApi_Llamar( "https://oreganotouch.com.mx/oregano_api/google_oauth.php", "", cCA, 25 )
   IF ! Empty( aR[ 1 ] )
      RETURN { .F., "Credenciales Google: " + aR[ 1 ], "", "" }
   ENDIF
   IF aR[ 2 ] == 200 .AND. hb_HGetDef( aR[ 3 ], "ok", .F. ) == .T.
      RETURN { .T., "", hb_HGetDef( aR[ 3 ], "client_id", "" ), hb_HGetDef( aR[ 3 ], "client_secret", "" ) }
   ENDIF
RETURN { .F., "Credenciales Google: " + OreganoApi_Error( aR ), "", "" }

// Solo llena columnas vacias: no cambia una configuracion ya instalada.
FUNCTION Oregano_Google_Asegurar()
   LOCAL aDatos
   LOCAL hDatos
   LOCAL aGoogle
   LOCAL cId := ""
   LOCAL cSecret := ""
   LOCAL cSQL
   LOCAL lOK

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT mail_client_id, mail_secret_id FROM cat_empresas WHERE id_empresa=?", ;
      AppData:cIDCompany )
   aDatos := AppData:oMySQLMain:QueryArrayHash( cSQL )
   IF Len( aDatos ) == 0
      RETURN { .F., "Empresa no encontrada en cat_empresas." }
   ENDIF
   hDatos := aDatos[ 1 ]
   IF ValType( hDatos[ "mail_client_id" ] ) == "C"
      cId := AllTrim( hDatos[ "mail_client_id" ] )
   ENDIF
   cSecret := CorreoCredencial( "mail_secret_id", hDatos[ "mail_secret_id" ] )
   IF ! Empty( cId ) .AND. ! Empty( cSecret )
      RETURN { .T., "" }
   ENDIF
   aGoogle := Oregano_Google_Descargar()
   IF ! aGoogle[ 1 ]
      RETURN { .F., aGoogle[ 2 ] }
   ENDIF
   IF Empty( aGoogle[ 3 ] ) .OR. Empty( aGoogle[ 4 ] )
      RETURN { .F., "La API no tiene credenciales Google configuradas." }
   ENDIF
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "UPDATE cat_empresas SET " + ;
      "mail_client_id=CASE WHEN mail_client_id IS NULL OR mail_client_id='' THEN ? ELSE mail_client_id END, " + ;
      "mail_secret_id=CASE WHEN mail_secret_id IS NULL OR mail_secret_id='' THEN ? ELSE mail_secret_id END " + ;
      "WHERE id_empresa=?", ;
      aGoogle[ 3 ], aGoogle[ 4 ], AppData:cIDCompany )
   lOK := AppData:oMySQLMain:Execute( cSQL )
   IF ! lOK
      RETURN { .F., "No fue posible guardar las credenciales Google en cat_empresas." }
   ENDIF
   IF Empty( cSecret )                      // el UPDATE solo llena el secreto si estaba vacio
      CorreoGuardarCif( "mail_secret_id", aGoogle[ 4 ] )
   ENDIF
RETURN { .T., "" }

//==============================================================================
// SMTP PROPIO (paso 3): libcurl con validacion de certificado (cacert.pem).
//
// hSMTP:
//   server, port      servidor y puerto (0 = 465 con SSL, 587 con STARTTLS)
//   seguridad         "SSL" (TLS directo, normal 465), "STARTTLS" (normal 587) o
//                     "NINGUNA" (sin cifrar; solo servidores internos)
//   auth              .T. (omision) = autenticar con user / password
//   user, password
//   from, from_name   remitente y nombre a mostrar
//   reply_to          opcional
//   to                "a@x.com, b@y.com" (coma o punto y coma) o arreglo
//   subject, body     texto Windows-1252; body es HTML
//   attachments       arreglo de rutas
//   ca_file           ruta de cacert.pem
// Devuelve { lEnviado, cError }; cError incluye la respuesta del servidor cuando
// la hay. Nunca lanza error. Se puede ejecutar desde TFuture (no toca controles
// ni la conexion MySQL). Deja una linea en CORREO.log sin contrasena ni contenido.
//==============================================================================
#define SMTP_CRLF            ( Chr( 13 ) + Chr( 10 ) )
#define SMTP_MAX_DEST        20
#define SMTP_MAX_ADJUNTOS    ( 20 * 1024 * 1024 )
// Opcion de hbcurl (Harbour 3.2) para recibir el dialogo con el servidor; no viene
// en Include\hbcurl.ch. Si la lib no la tuviera, solo se pierde el detalle.
#ifndef HB_CURLOPT_DEBUGBLOCK
   #define HB_CURLOPT_DEBUGBLOCK   1013
#endif

FUNCTION Oregano_SMTP_Libcurl( hSMTP )
   LOCAL aRes, oErr
   LOCAL nIni := hb_MilliSeconds()

   TRY
      aRes := SmtpEnviar( hSMTP )
   CATCH oErr
      aRes := { .F., "Error interno SMTP: " + hb_ValToStr( oErr:Description ) + ;
                     " " + hb_ValToStr( oErr:Operation ), "" }
   END TRY
   IF ! HB_ISARRAY( aRes ) .OR. Len( aRes ) < 3
      aRes := { .F., "Error interno SMTP: resultado no valido.", "" }
   ENDIF
   CorreoLog( "SMTP: " + AllTrim( hb_ValToStr( hb_HGetDef( hSMTP, "server", "" ) ) ) + ":" + ;
              hb_NToS( Int( Val( hb_ValToStr( hb_HGetDef( hSMTP, "port", 0 ) ) ) ) ) + " " + ;
              AllTrim( hb_ValToStr( hb_HGetDef( hSMTP, "seguridad", "" ) ) ) + ;
              IIF( aRes[ 1 ], " enviado", " ERROR: " + StrTran( aRes[ 2 ], SMTP_CRLF, " | " ) ) + ;
              IIF( Empty( aRes[ 3 ] ), "", " [" + aRes[ 3 ] + "]" ) + ;
              " (" + hb_NToS( Round( ( hb_MilliSeconds() - nIni ) / 1000, 1 ) ) + " s)" )

   RETURN { aRes[ 1 ], aRes[ 2 ] }

//------------------------------------------------------------------------------
// Configuracion SMTP de una empresa lista para Oregano_SMTP_Libcurl(): servidor,
// puerto, seguridad, usuario, contrasena (copia cifrada, ver CorreoCredencial),
// remitente y nombre a mostrar (CorreoNombreRemitente). El que llama agrega to,
// subject, body y attachments.
// Devuelve { lOk, cError, hSMTP }. Usa MySQL: llamarla desde el hilo principal.
//------------------------------------------------------------------------------
FUNCTION CorreoConfigSMTP( cIdEmpresa )
   LOCAL oConn := AppData:oMySQLMain
   LOCAL aFila, hF, hS, cSeg, nPuerto, cUser, cFrom, lDisplay

   cIdEmpresa := IIF( HB_ISCHAR( cIdEmpresa ), cIdEmpresa, AppData:cIDCompany )
   IF oConn == NIL
      RETURN { .F., "Sin conexion a la base de datos.", NIL }
   ENDIF
   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.
   TRY
      aFila := oConn:QueryArrayHash( oConn:BuildSQLSt( ;
                  "SELECT user_mail, smtp_server, smtp_port, smtp_user, smtp_password, " + ;
                  "smtp_auntenticar, smtp_seguridad, smtp_remitente, smtp_nombre_mostrar " + ;
                  "FROM cat_empresas WHERE id_empresa=?", cIdEmpresa ) )
   CATCH
      aFila := NIL
   END TRY
   oConn:lDisplayErrors := lDisplay
   IF ! HB_ISARRAY( aFila ) .OR. Len( aFila ) == 0
      RETURN { .F., "No se pudo leer la configuracion SMTP de la empresa: " + ;
                    AllTrim( hb_ValToStr( oConn:cLastError ) ), NIL }
   ENDIF
   hF := aFila[ 1 ]

   nPuerto := Int( Val( hb_ValToStr( hb_HGetDef( hF, "smtp_port", 0 ) ) ) )
   cSeg    := Upper( SmtpTextoCol( hF, "smtp_seguridad" ) )
   IF !( cSeg == "SSL" .OR. cSeg == "STARTTLS" )
      cSeg := IIF( nPuerto == 587 .OR. nPuerto == 25, "STARTTLS", "SSL" )
   ENDIF
   cUser := SmtpTextoCol( hF, "smtp_user" )
   IF Empty( cUser )
      cUser := SmtpTextoCol( hF, "user_mail" )
   ENDIF
   cFrom := SmtpTextoCol( hF, "smtp_remitente" )
   IF Empty( cFrom )
      cFrom := SmtpTextoCol( hF, "user_mail" )
   ENDIF

   hS := {=>}
   hS[ "server" ]      := SmtpTextoCol( hF, "smtp_server" )
   hS[ "port" ]        := nPuerto
   hS[ "seguridad" ]   := cSeg
   hS[ "auth" ]        := ( Val( hb_ValToStr( hb_HGetDef( hF, "smtp_auntenticar", 1 ) ) ) == 1 )
   hS[ "user" ]        := cUser
   hS[ "password" ]    := CorreoCredencial( "smtp_password", hb_HGetDef( hF, "smtp_password", "" ), cIdEmpresa )
   hS[ "from" ]        := cFrom
   hS[ "from_name" ]   := CorreoNombreRemitente( SmtpTextoCol( hF, "smtp_nombre_mostrar" ), cIdEmpresa )
   hS[ "ca_file" ]     := Application:cDirectory + "cacert.pem"
   hS[ "attachments" ] := {}

   IF Empty( hS[ "server" ] )
      RETURN { .F., "La empresa no tiene servidor SMTP configurado. " + ;
                    "Use 'Configurar cuenta de correo'.", hS }
   ENDIF
   IF hS[ "auth" ] .AND. Empty( hS[ "password" ] )
      RETURN { .F., "La cuenta SMTP no tiene contrasena guardada. " + ;
                    "Use 'Configurar cuenta de correo'.", hS }
   ENDIF

   RETURN { .T., "", hS }

STATIC FUNCTION SmtpTextoCol( hF, cCampo )
   LOCAL x := hb_HGetDef( hF, cCampo, "" )
   RETURN IIF( HB_ISCHAR( x ), AllTrim( x ), IIF( x == NIL, "", AllTrim( hb_ValToStr( x ) ) ) )

// Devuelve { lEnviado, cError, cDetalleLog }.
STATIC FUNCTION SmtpEnviar( hS )
   LOCAL cServer   := AllTrim( hb_ValToStr( hb_HGetDef( hS, "server", "" ) ) )
   LOCAL xPort     := hb_HGetDef( hS, "port", 0 )
   LOCAL cSeg      := Upper( AllTrim( hb_ValToStr( hb_HGetDef( hS, "seguridad", "SSL" ) ) ) )
   LOCAL lAuth     := hb_HGetDef( hS, "auth", .T. )
   LOCAL cUser     := AllTrim( hb_ValToStr( hb_HGetDef( hS, "user", "" ) ) )
   LOCAL cPass     := hb_HGetDef( hS, "password", "" )
   LOCAL cFrom     := AllTrim( hb_ValToStr( hb_HGetDef( hS, "from", "" ) ) )
   LOCAL cCA       := hb_ValToStr( hb_HGetDef( hS, "ca_file", "" ) )
   LOCAL aAdjuntos := hb_HGetDef( hS, "attachments", {} )
   LOCAL aDest, cArchivo, nBytes := 0, nPort, cUrl, cMsg
   LOCAL hCurl := NIL, nRC := -1, nResp := 0, nOpcion
   LOCAL aServidor := {}, aTexto := {}, cError, cDetalle

   // Int(): el campo Puerto puede traer decimales (465.000) y la URL los rechaza.
   nPort := Int( IIF( HB_ISNUMERIC( xPort ), xPort, Val( hb_ValToStr( xPort ) ) ) )
   IF AScan( { "SSL", "STARTTLS", "NINGUNA" }, {| c | c == cSeg } ) == 0
      cSeg := "SSL"
   ENDIF
   IF nPort <= 0
      nPort := IIF( cSeg == "SSL", 465, 587 )
   ENDIF
   cPass := IIF( HB_ISCHAR( cPass ), cPass, "" )
   lAuth := IIF( HB_ISLOGICAL( lAuth ), lAuth, .T. )
   IF ! HB_ISARRAY( aAdjuntos )
      aAdjuntos := {}
   ENDIF

   IF Empty( cServer ) .OR. " " $ cServer
      RETURN { .F., "Indique el servidor SMTP (por ejemplo mail.sudominio.com).", "" }
   ENDIF
   IF ! SmtpCorreoValido( cFrom )
      RETURN { .F., "El correo del remitente no es valido.", "" }
   ENDIF
   IF lAuth .AND. ( Empty( cUser ) .OR. Empty( cPass ) )
      RETURN { .F., "Falta el usuario o la contrasena del correo.", "" }
   ENDIF
   aDest := SmtpDestinatarios( hb_HGetDef( hS, "to", "" ) )
   IF Empty( aDest )
      RETURN { .F., "No hay destinatarios validos.", "" }
   ENDIF
   IF Len( aDest ) > SMTP_MAX_DEST
      RETURN { .F., "Demasiados destinatarios (maximo " + hb_NToS( SMTP_MAX_DEST ) + ").", "" }
   ENDIF
   FOR EACH cArchivo IN aAdjuntos
      IF ! File( cArchivo )
         RETURN { .F., "No existe el adjunto: " + cArchivo, "" }
      ENDIF
      nBytes += hb_FSize( cArchivo )
   NEXT
   IF nBytes > SMTP_MAX_ADJUNTOS
      RETURN { .F., "Los adjuntos suman mas de 20 MB.", "" }
   ENDIF
   IF Empty( cCA ) .OR. ! File( cCA )
      RETURN { .F., "No se encontro el certificado CA: " + cCA, "" }
   ENDIF

   cMsg := SmtpArmarMensaje( hS, cFrom, aDest, aAdjuntos )
   cUrl := IIF( cSeg == "SSL", "smtps://", "smtp://" ) + cServer + ":" + hb_NToS( nPort )
   cDetalle := hb_NToS( Len( aDest ) ) + " dest, " + hb_NToS( Len( aAdjuntos ) ) + " adj, " + ;
               hb_NToS( hb_BLen( cMsg ) ) + " b"

   curl_global_init()
   hCurl := curl_easy_init()
   IF Empty( hCurl )
      RETURN { .F., "No fue posible inicializar libcurl.", cDetalle }
   ENDIF
   curl_easy_setopt( hCurl, HB_CURLOPT_URL, cUrl )
   curl_easy_setopt( hCurl, HB_CURLOPT_PROTOCOLS, hb_bitOr( HB_CURLPROTO_SMTP, HB_CURLPROTO_SMTPS ) )
   curl_easy_setopt( hCurl, HB_CURLOPT_USE_SSL, IIF( cSeg == "NINGUNA", HB_CURLUSESSL_NONE, HB_CURLUSESSL_ALL ) )
   curl_easy_setopt( hCurl, HB_CURLOPT_CAINFO, cCA )
   curl_easy_setopt( hCurl, HB_CURLOPT_SSL_VERIFYPEER, .T. )
   curl_easy_setopt( hCurl, HB_CURLOPT_SSL_VERIFYHOST, 2 )
   IF lAuth
      curl_easy_setopt( hCurl, HB_CURLOPT_USERNAME, cUser )
      curl_easy_setopt( hCurl, HB_CURLOPT_PASSWORD, cPass )
   ENDIF
   curl_easy_setopt( hCurl, HB_CURLOPT_MAIL_FROM, "<" + cFrom + ">" )
   curl_easy_setopt( hCurl, HB_CURLOPT_MAIL_RCPT, aDest )
   curl_easy_setopt( hCurl, HB_CURLOPT_UPLOAD, .T. )
   curl_easy_setopt( hCurl, HB_CURLOPT_UL_BUFF_SETUP, cMsg )
   curl_easy_setopt( hCurl, HB_CURLOPT_INFILESIZE_LARGE, hb_BLen( cMsg ) )
   curl_easy_setopt( hCurl, HB_CURLOPT_CONNECTTIMEOUT, 20 )
   curl_easy_setopt( hCurl, HB_CURLOPT_TIMEOUT, 180 )
   curl_easy_setopt( hCurl, HB_CURLOPT_NOSIGNAL, .T. )
   // Dialogo con el servidor: solo se guardan sus respuestas (nunca lo que manda
   // la exe, que incluye el AUTH con la contrasena).
   curl_easy_setopt( hCurl, HB_CURLOPT_VERBOSE, .T. )
   nOpcion := curl_easy_setopt( hCurl, HB_CURLOPT_DEBUGBLOCK, ;
                                {| nTipo, cDatos | SmtpDepurar( nTipo, cDatos, aServidor, aTexto ) } )
   IF HB_ISNUMERIC( nOpcion ) .AND. nOpcion != 0
      curl_easy_setopt( hCurl, HB_CURLOPT_VERBOSE, .F. )
      cDetalle += ", sin dialogo del servidor"
   ENDIF

   nRC := curl_easy_perform( hCurl )
   nResp := curl_easy_getinfo( hCurl, HB_CURLINFO_RESPONSE_CODE )
   curl_easy_cleanup( hCurl )

   cDetalle += ", ultimo codigo " + AllTrim( hb_ValToStr( nResp ) )
   IF nRC == 0
      RETURN { .T., "", cDetalle }
   ENDIF

   cError := SmtpTextoError( nRC, cServer, nPort, cSeg )
   IF ! Empty( SmtpRespuestaServidor( aServidor ) )
      cError += SMTP_CRLF + SMTP_CRLF + "Respuesta del servidor: " + SmtpRespuestaServidor( aServidor )
   ELSEIF ! Empty( aTexto )
      cError += SMTP_CRLF + SMTP_CRLF + "Detalle: " + ATail( aTexto )
   ENDIF
   cError += SMTP_CRLF + "(cURL " + hb_NToS( nRC ) + ": " + curl_easy_strerror( nRC ) + ")"

   RETURN { .F., cError, cDetalle }

// Recibe el dialogo de libcurl. nTipo 0 = texto de libcurl, 1 = respuesta del
// servidor, 2 = lo que manda la exe (se ignora: lleva el AUTH).
STATIC FUNCTION SmtpDepurar( nTipo, cDatos, aServidor, aTexto )
   LOCAL cLinea

   IF ! HB_ISNUMERIC( nTipo ) .OR. ! HB_ISCHAR( cDatos ) .OR. !( nTipo == 0 .OR. nTipo == 1 )
      RETURN 0
   ENDIF
   FOR EACH cLinea IN hb_ATokens( StrTran( cDatos, Chr( 13 ), "" ), Chr( 10 ) )
      cLinea := AllTrim( cLinea )
      IF Empty( cLinea ) .OR. Left( cLinea, 3 ) == "334"      // 334 = retos de AUTH
         LOOP
      ENDIF
      IF nTipo == 1
         AAdd( aServidor, Left( cLinea, 200 ) )
         IF Len( aServidor ) > 8
            hb_ADel( aServidor, 1, .T. )
         ENDIF
      ELSE
         AAdd( aTexto, Left( cLinea, 200 ) )
         IF Len( aTexto ) > 4
            hb_ADel( aTexto, 1, .T. )
         ENDIF
      ENDIF
   NEXT

   RETURN 0

// Las respuestas de error del servidor (4xx/5xx); si no hay, la ultima.
STATIC FUNCTION SmtpRespuestaServidor( aServidor )
   LOCAL cLinea, cRes := ""

   FOR EACH cLinea IN aServidor
      IF Left( cLinea, 1 ) $ "45" .AND. IsDigit( SubStr( cLinea, 2, 1 ) )
         cRes += IIF( Empty( cRes ), "", " / " ) + cLinea
      ENDIF
   NEXT
   IF Empty( cRes ) .AND. ! Empty( aServidor )
      cRes := ATail( aServidor )
   ENDIF

   RETURN cRes

STATIC FUNCTION SmtpTextoError( nRC, cServer, nPort, cSeg )
   LOCAL cHost := cServer + ":" + hb_NToS( nPort )

   SWITCH nRC
   CASE 6
      RETURN "No se encontro el servidor '" + cServer + "'. Revise el nombre."
   CASE 7
      RETURN "No se pudo conectar a " + cHost + ". Revise el puerto, o que el firewall, " + ;
             "el antivirus o el proveedor de internet no lo bloqueen."
   CASE 28
      RETURN "El servidor " + cHost + " no respondio a tiempo. Revise el puerto y la seguridad " + ;
             "(465 = SSL/TLS, 587 = STARTTLS)."
   CASE 35
      RETURN "Fallo la conexion segura con " + cHost + ". Revise la combinacion de puerto y " + ;
             "seguridad (465 = SSL/TLS, 587 = STARTTLS)."
   CASE 51
   CASE 60
      RETURN "El certificado del servidor no es valido para '" + cServer + "'. Use el nombre " + ;
             "exacto que indica su proveedor de correo (por ejemplo mail.sudominio.com)."
   CASE 77
      RETURN "No se pudo leer cacert.pem."
   CASE 64
      RETURN "El servidor no ofrece STARTTLS en el puerto " + hb_NToS( nPort ) + ". Pruebe 465 con SSL/TLS."
   CASE 67
      RETURN "Usuario o contrasena incorrectos. Si es Gmail u Outlook, el servidor puede exigir " + ;
             "una contrasena de aplicacion."
   CASE 9
   CASE 25
      RETURN "El servidor rechazo el remitente, un destinatario o el mensaje."
   CASE 55
   CASE 56
      RETURN "Se perdio la conexion con el servidor " + cHost + "."
   ENDSWITCH
   HB_SYMBOL_UNUSED( cSeg )

   RETURN "No se pudo enviar el correo por " + cHost + "."

// Lista de destinatarios (texto separado por coma/punto y coma, o arreglo).
STATIC FUNCTION SmtpDestinatarios( xTo )
   LOCAL aRes := {}, aLista, cDir

   IF HB_ISARRAY( xTo )
      aLista := xTo
   ELSE
      aLista := hb_ATokens( StrTran( hb_ValToStr( xTo ), ";", "," ), "," )
   ENDIF
   FOR EACH cDir IN aLista
      cDir := AllTrim( hb_ValToStr( cDir ) )
      IF SmtpCorreoValido( cDir ) .AND. AScan( aRes, {| c | Lower( c ) == Lower( cDir ) } ) == 0
         AAdd( aRes, cDir )
      ENDIF
   NEXT

   RETURN aRes

STATIC FUNCTION SmtpCorreoValido( cDir )
   LOCAL nAt

   IF ! HB_ISCHAR( cDir ) .OR. Len( cDir ) < 6 .OR. Len( cDir ) > 254
      RETURN .F.
   ENDIF
   nAt := At( "@", cDir )

   RETURN nAt > 1 .AND. nAt == RAt( "@", cDir ) .AND. "." $ SubStr( cDir, nAt + 2 ) .AND. ;
          !( " " $ cDir .OR. "<" $ cDir .OR. ">" $ cDir .OR. Chr( 13 ) $ cDir .OR. Chr( 10 ) $ cDir .OR. ;
             "," $ cDir .OR. ";" $ cDir .OR. '"' $ cDir )

// Mensaje MIME completo: HTML + adjuntos en base64, encabezados en UTF-8.
STATIC FUNCTION SmtpArmarMensaje( hS, cFrom, aDest, aAdjuntos )
   LOCAL cB      := "=_Oregano_" + Lower( hb_StrToHex( hb_randStr( 12 ) ) )
   LOCAL cNombre := SmtpSinSaltos( hb_HGetDef( hS, "from_name", "" ) )
   LOCAL cReply  := SmtpSinSaltos( hb_HGetDef( hS, "reply_to", "" ) )
   LOCAL cAsunto := SmtpSinSaltos( hb_HGetDef( hS, "subject", "" ) )
   LOCAL cHtml   := hb_HGetDef( hS, "body", "" )
   LOCAL cMsg, cArchivo, cNom, cTipo, cDominio

   cHtml    := IIF( HB_ISCHAR( cHtml ), cHtml, "" )
   cDominio := SubStr( cFrom, At( "@", cFrom ) + 1 )

   cMsg := "Date: " + OreganoFechaRFC2822() + SMTP_CRLF
   cMsg += "From: " + IIF( Empty( cNombre ), "", SmtpEncabezado( cNombre ) + " " ) + "<" + cFrom + ">" + SMTP_CRLF
   cMsg += "To: " + SmtpUnir( aDest ) + SMTP_CRLF
   IF SmtpCorreoValido( cReply )
      cMsg += "Reply-To: " + cReply + SMTP_CRLF
   ENDIF
   cMsg += "Subject: " + SmtpEncabezado( cAsunto ) + SMTP_CRLF
   cMsg += "Message-ID: <" + Lower( hb_StrToHex( hb_randStr( 16 ) ) ) + "@" + cDominio + ">" + SMTP_CRLF
   cMsg += "MIME-Version: 1.0" + SMTP_CRLF
   cMsg += "X-Mailer: Oregano Facturacion" + SMTP_CRLF
   cMsg += 'Content-Type: multipart/mixed; boundary="' + cB + '"' + SMTP_CRLF
   cMsg += SMTP_CRLF + "This is a multipart MIME message." + SMTP_CRLF
   cMsg += "--" + cB + SMTP_CRLF
   cMsg += "Content-Type: text/html; charset=UTF-8" + SMTP_CRLF
   cMsg += "Content-Transfer-Encoding: base64" + SMTP_CRLF + SMTP_CRLF
   cMsg += OreganoB64Lineas( hb_StrToUTF8( cHtml, "ESWIN" ) )
   FOR EACH cArchivo IN aAdjuntos
      cNom := SmtpNombreArchivo( hb_FNameNameExt( cArchivo ) )
      SWITCH Lower( hb_FNameExt( cArchivo ) )
      CASE ".pdf" ; cTipo := "application/pdf" ; EXIT
      CASE ".xml" ; cTipo := "application/xml" ; EXIT
      CASE ".zip" ; cTipo := "application/zip" ; EXIT
      OTHERWISE   ; cTipo := "application/octet-stream"
      ENDSWITCH
      cMsg += "--" + cB + SMTP_CRLF
      cMsg += "Content-Type: " + cTipo + '; name="' + cNom + '"' + SMTP_CRLF
      cMsg += "Content-Transfer-Encoding: base64" + SMTP_CRLF
      cMsg += 'Content-Disposition: attachment; filename="' + cNom + '"' + SMTP_CRLF + SMTP_CRLF
      cMsg += OreganoB64Lineas( hb_MemoRead( cArchivo ) )   // hb_MemoRead: no recorta Chr(26)
   NEXT
   cMsg += "--" + cB + "--" + SMTP_CRLF

   RETURN cMsg

// Texto de encabezado: tal cual si es ASCII; si no, palabras =?UTF-8?B?...?= de
// 15 caracteres (cada una cabe en 75 aunque todo lleve acento).
STATIC FUNCTION SmtpEncabezado( cTexto )
   LOCAL n, cRes := ""

   IF ! SmtpTieneNoAscii( cTexto )
      RETURN cTexto
   ENDIF
   FOR n := 1 TO Len( cTexto ) STEP 15
      cRes += IIF( Empty( cRes ), "", SMTP_CRLF + " " ) + ;
              "=?UTF-8?B?" + hb_base64Encode( hb_StrToUTF8( SubStr( cTexto, n, 15 ), "ESWIN" ) ) + "?="
   NEXT

   RETURN cRes

STATIC FUNCTION SmtpTieneNoAscii( cTexto )
   LOCAL n

   FOR n := 1 TO Len( cTexto )
      IF Asc( SubStr( cTexto, n, 1 ) ) > 126
         RETURN .T.
      ENDIF
   NEXT

   RETURN .F.

STATIC FUNCTION SmtpSinSaltos( xTexto )
   RETURN AllTrim( StrTran( StrTran( IIF( HB_ISCHAR( xTexto ), xTexto, "" ), Chr( 13 ), " " ), Chr( 10 ), " " ) )

STATIC FUNCTION SmtpUnir( aDest )
   LOCAL cDir, cRes := ""

   FOR EACH cDir IN aDest
      cRes += IIF( Empty( cRes ), "", ", " ) + cDir
   NEXT

   RETURN cRes

// Nombre de adjunto seguro para el encabezado: letras, numeros, punto, guion.
STATIC FUNCTION SmtpNombreArchivo( cNom )
   LOCAL n, c, cRes := ""

   FOR n := 1 TO Len( cNom )
      c := SubStr( cNom, n, 1 )
      cRes += IIF( IsAlpha( c ) .AND. Asc( c ) < 128 .OR. IsDigit( c ) .OR. c $ "._-", c, "_" )
   NEXT

   RETURN IIF( Empty( cRes ), "adjunto", cRes )

//==============================================================================
// CIFRADO DE CREDENCIALES DE CORREO
//
// Columnas: smtp_password, mail_token, mail_secret_id y oregano_mail_key de
// cat_empresas tienen su copia cifrada en <columna>_cif (ModEstructuraBD 12 y 13).
// Formato: "OC1:" + base64( IV 8 bytes + Blowfish-CFB ) + ":" + HMAC-SHA256 (32 hex).
// La llave sale de CorreoSecreto() (CorreoSecreto.prg, fuera de Git); de ella se
// derivan dos llaves distintas: una para cifrar y otra para el HMAC, que detecta
// una llave equivocada o un valor alterado (entonces se usa la columna vieja).
// Nunca se escriben valores de credenciales en el log.
//==============================================================================

STATIC FUNCTION CorreoLlaves()
   STATIC s_aLlaves := NIL
   LOCAL cS, cEnc, cMac

   IF s_aLlaves == NIL
      cS   := CorreoSecreto()
      cEnc := HB_HMAC_SHA256( "oregano-correo-cifrado-v1", cS )
      cMac := HB_HMAC_SHA256( "oregano-correo-hmac-v1", cS )
      // HB_HMAC_SHA256 regresa hex (64); si regresara binario (32) se usa tal cual.
      IF Len( cEnc ) == 64
         cEnc := hb_HexToStr( cEnc )
      ENDIF
      IF Len( cMac ) == 64
         cMac := hb_HexToStr( cMac )
      ENDIF
      s_aLlaves := { hb_blowfishKey( cEnc ), cMac }
   ENDIF

   RETURN s_aLlaves

STATIC FUNCTION CorreoEtiqueta( cDatos )
   RETURN Lower( Left( HB_HMAC_SHA256( "OC1" + cDatos, CorreoLlaves()[ 2 ] ), 32 ) )

// Cifra un texto. "" si viene vacio o no es texto.
FUNCTION CorreoCifrar( cTexto )
   LOCAL cIV, cDatos

   IF !HB_ISCHAR( cTexto ) .OR. Empty( cTexto )
      RETURN ""
   ENDIF
   cIV    := hb_randStr( 8 )
   cDatos := cIV + hb_blowfishEncrypt_CFB( CorreoLlaves()[ 1 ], cTexto, cIV )

   RETURN "OC1:" + hb_base64Encode( cDatos ) + ":" + CorreoEtiqueta( cDatos )

// Descifra un valor de CorreoCifrar(). lOk (por referencia) es .F. si esta vacio,
// no tiene el formato o el HMAC no coincide (llave distinta o valor alterado).
FUNCTION CorreoDescifrar( cCifrado, lOk )
   LOCAL aP, cDatos

   lOk := .F.
   IF !HB_ISCHAR( cCifrado ) .OR. !( Left( cCifrado, 4 ) == "OC1:" )
      RETURN ""
   ENDIF
   aP := hb_ATokens( AllTrim( cCifrado ), ":" )
   IF Len( aP ) != 3
      RETURN ""
   ENDIF
   cDatos := hb_base64Decode( aP[ 2 ] )
   IF Len( cDatos ) <= 8 .OR. !( Lower( aP[ 3 ] ) == CorreoEtiqueta( cDatos ) )
      RETURN ""
   ENDIF
   lOk := .T.

   RETURN hb_blowfishDecrypt_CFB( CorreoLlaves()[ 1 ], SubStr( cDatos, 9 ), Left( cDatos, 8 ) )

// Bitacora: <carpeta del exe>\EMPRESAS\CORREO.log. Sin valores de credenciales.
FUNCTION CorreoLog( cTexto )
   LOCAL cDir := Application:cDirectory + "EMPRESAS", cArchivo, nH

   TRY
      IF !hb_DirExists( cDir )
         hb_DirBuild( cDir )
      ENDIF
      cArchivo := cDir + hb_ps() + "CORREO.log"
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
// Paso 6: un renglon en correo_envios por cada envio (exitoso o no). Llaves de h:
// tipo_documento, folio, destinatarios, modo, servidor, adjuntos (rutas),
// ok (L), codigo, mensaje, segundos. Nunca detiene el envio: si falla, CORREO.log.
//------------------------------------------------------------------------------
FUNCTION CorreoBitacora( h )
   LOCAL aArch := hb_HGetDef( h, "adjuntos", {} ), cArch, nBytes := 0, cSQL

   TRY
      IF HB_ISARRAY( aArch )
         FOR EACH cArch IN aArch
            IF HB_ISCHAR( cArch ) .AND. hb_FileExists( cArch )
               nBytes += hb_FSize( cArch )
            ENDIF
         NEXT
      ELSE
         aArch := {}
      ENDIF
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "INSERT INTO correo_envios ( id_empresa, fecha, usuario, equipo, tipo_documento, folio, " + ;
         "destinatarios, modo, servidor, adjuntos, bytes_adjuntos, resultado, codigo_error, mensaje, segundos ) " + ;
         "VALUES ( ?, NOW(), ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ? )", ;
         AppData:cIDCompany, ;
         Left( GetEnv( "USERNAME" ), 30 ), ;
         Left( GetEnv( "COMPUTERNAME" ), 60 ), ;
         Left( AllTrim( hb_ValToStr( hb_HGetDef( h, "tipo_documento", "" ) ) ), 20 ), ;
         Left( AllTrim( hb_ValToStr( hb_HGetDef( h, "folio", "" ) ) ), 40 ), ;
         AllTrim( hb_ValToStr( hb_HGetDef( h, "destinatarios", "" ) ) ), ;
         Left( AllTrim( hb_ValToStr( hb_HGetDef( h, "modo", "" ) ) ), 20 ), ;
         Left( AllTrim( hb_ValToStr( hb_HGetDef( h, "servidor", "" ) ) ), 150 ), ;
         Len( aArch ), ;
         nBytes, ;
         IIF( hb_HGetDef( h, "ok", .F. ), "OK", "ERROR" ), ;
         Left( AllTrim( hb_ValToStr( hb_HGetDef( h, "codigo", "" ) ) ), 20 ), ;
         Left( AllTrim( hb_ValToStr( hb_HGetDef( h, "mensaje", "" ) ) ), 2000 ), ;
         Round( hb_HGetDef( h, "segundos", 0 ), 2 ) )
      IF ! AppData:oMySQLMain:Execute( cSQL )
         CorreoLog( "BITACORA: no se pudo grabar correo_envios: " + hb_ValToStr( AppData:oMySQLMain:cLastError ) )
      ENDIF
   CATCH
      CorreoLog( "BITACORA: error al grabar correo_envios" )
   END TRY

   RETURN NIL

//------------------------------------------------------------------------------
// Migracion en dos tiempos, primer tiempo: copia cifrada de las credenciales de
// TODAS las empresas a las columnas *_cif. Las columnas viejas NO se tocan.
// Se ejecuta al entrar al sistema (ModAcceso, despues de ActualizarEstructuraBD).
// Si la columna vieja cambio (otro exe o FyV la escribio), se vuelve a cifrar:
// mientras convivan, la vieja manda. Nunca detiene la entrada al sistema.
//------------------------------------------------------------------------------
FUNCTION CorreoMigrarCredenciales()
   LOCAL oConn := AppData:oMySQLMain
   LOCAL aCampos := { "smtp_password", "mail_token", "mail_secret_id", "oregano_mail_key" }
   LOCAL aFilas, hF, cCampo, cViejo, cCif, cDesc, lOk, lTenia, lDisplay, nCambios := 0, cPrueba

   IF oConn == NIL
      RETURN .F.
   ENDIF
   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.

   TRY
      // Prueba del cifrado antes de escribir nada.
      cPrueba := CorreoDescifrar( CorreoCifrar( "prueba-oregano-1234" ), @lOk )
      IF !lOk .OR. !( cPrueba == "prueba-oregano-1234" )
         CorreoLog( "MIGRACION: la prueba de cifrado fallo; no se migra nada" )
         BREAK
      ENDIF

      aFilas := oConn:QueryArrayHash( "SELECT id_empresa, " + ;
                   "smtp_password, smtp_password_cif, mail_token, mail_token_cif, " + ;
                   "mail_secret_id, mail_secret_cif, oregano_mail_key, oregano_mail_key_cif " + ;
                   "FROM cat_empresas" )
      IF !HB_ISARRAY( aFilas )
         CorreoLog( "MIGRACION: no se pudo leer cat_empresas (faltan columnas *_cif?): " + ;
                    AllTrim( hb_ValToStr( oConn:cLastError ) ) )
         BREAK
      ENDIF

      FOR EACH hF IN aFilas
         FOR EACH cCampo IN aCampos
            cViejo := hb_HGetDef( hF, cCampo, NIL )
            IF !HB_ISCHAR( cViejo ) .OR. Empty( AllTrim( cViejo ) )
               LOOP                                   // nada que cifrar; no se borra la cifrada
            ENDIF
            cDesc := CorreoDescifrar( hb_HGetDef( hF, CorreoColCif( cCampo ), NIL ), @lOk )
            lTenia := lOk
            IF lOk .AND. cDesc == cViejo
               LOOP                                   // ya esta al dia
            ENDIF
            cCif := CorreoCifrar( cViejo )
            IF !( CorreoDescifrar( cCif, @lOk ) == cViejo ) .OR. !lOk
               CorreoLog( "MIGRACION: empresa " + AllTrim( hb_ValToStr( hF[ "id_empresa" ] ) ) + ;
                          ", " + cCampo + ": la verificacion fallo; no se escribe" )
               LOOP
            ENDIF
            IF oConn:Execute( oConn:BuildSQLSt( "UPDATE cat_empresas SET " + CorreoColCif( cCampo ) + ;
                                                "=? WHERE id_empresa=?", cCif, hF[ "id_empresa" ] ) )
               nCambios++
               CorreoLog( "MIGRACION: empresa " + AllTrim( hb_ValToStr( hF[ "id_empresa" ] ) ) + ", " + cCampo + ;
                          IIF( lTenia, " cifrado de nuevo (la columna vieja cambio)", " cifrado" ) )
            ELSE
               CorreoLog( "MIGRACION: empresa " + AllTrim( hb_ValToStr( hF[ "id_empresa" ] ) ) + ", " + cCampo + ;
                          ": no se pudo guardar: " + AllTrim( hb_ValToStr( oConn:cLastError ) ) )
            ENDIF
         NEXT
      NEXT
      IF nCambios > 0
         CorreoLog( "MIGRACION: " + hb_NToS( nCambios ) + " credenciales cifradas" )
      ENDIF
   CATCH
   END TRY

   oConn:lDisplayErrors := lDisplay
   RETURN nCambios

//------------------------------------------------------------------------------
// Paso 2b: lectura de una credencial (smtp_password, mail_token, mail_secret_id).
// cViejo = valor que la pantalla ya leyo de la columna vieja (texto plano).
//   - Copia cifrada valida y la vieja vacia o igual  -> se usa la cifrada.
//   - Copia cifrada valida pero la vieja es distinta  -> otro sistema (FyV, exe
//     anterior) cambio la vieja: mientras convivan MANDA LA VIEJA y se re-cifra.
//   - Sin copia cifrada                               -> la vieja, y se cifra.
//   - Copia cifrada que no se puede descifrar         -> la vieja, sin escribir
//     (podria ser otra llave; no se pisa).
// Todo uso de la columna vieja queda en CORREO.log (sin valores). Nunca falla:
// ante cualquier error regresa la vieja, para que el correo no deje de salir.
//------------------------------------------------------------------------------
FUNCTION CorreoCredencial( cCampo, cViejo, cIdEmpresa )
   LOCAL oConn := AppData:oMySQLMain
   LOCAL aFila, xCif := NIL, cDesc := "", lOk := .F., lDisplay, cEmp

   cViejo     := IIF( HB_ISCHAR( cViejo ), AllTrim( cViejo ), "" )
   cIdEmpresa := IIF( HB_ISCHAR( cIdEmpresa ), cIdEmpresa, AppData:cIDCompany )
   cEmp       := "empresa " + AllTrim( hb_ValToStr( cIdEmpresa ) ) + ", " + cCampo

   IF oConn == NIL
      RETURN cViejo
   ENDIF
   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.
   TRY
      aFila := oConn:QueryArrayHash( oConn:BuildSQLSt( "SELECT " + CorreoColCif( cCampo ) + ;
                                     " AS cif FROM cat_empresas WHERE id_empresa=?", cIdEmpresa ) )
      IF HB_ISARRAY( aFila ) .AND. Len( aFila ) > 0
         xCif  := hb_HGetDef( aFila[ 1 ], "cif", NIL )
         cDesc := CorreoDescifrar( xCif, @lOk )
      ENDIF
   CATCH
      lOk := .F.
   END TRY
   oConn:lDisplayErrors := lDisplay

   IF lOk .AND. ! Empty( AllTrim( cDesc ) )
      IF Empty( cViejo ) .OR. AllTrim( cDesc ) == cViejo
         RETURN AllTrim( cDesc )
      ENDIF
      CorreoLog( "LECTURA: " + cEmp + ": la columna vieja cambio; se usa la vieja y se vuelve a cifrar" )
      CorreoGuardarCif( cCampo, cViejo, cIdEmpresa )
      RETURN cViejo
   ENDIF

   IF ! Empty( cViejo )
      IF ! HB_ISCHAR( xCif ) .OR. Empty( AllTrim( xCif ) )
         CorreoLog( "LECTURA: " + cEmp + ": sin copia cifrada; se usa la columna vieja y se cifra" )
         CorreoGuardarCif( cCampo, cViejo, cIdEmpresa )
      ELSE
         CorreoLog( "LECTURA: " + cEmp + ": la copia cifrada no se pudo descifrar; se usa la columna vieja" )
      ENDIF
   ENDIF

   RETURN cViejo

// Escribe la copia cifrada de una credencial (las pantallas siguen escribiendo
// tambien la columna vieja mientras convivan). cValor vacio limpia la cifrada.
// Regresa .T. si se guardo. Nunca lanza error.
FUNCTION CorreoGuardarCif( cCampo, cValor, cIdEmpresa )
   LOCAL oConn := AppData:oMySQLMain
   LOCAL cCif := "", lOk := .F., lGuardado := .F., lDisplay, cEmp

   cValor     := IIF( HB_ISCHAR( cValor ), AllTrim( cValor ), "" )
   cIdEmpresa := IIF( HB_ISCHAR( cIdEmpresa ), cIdEmpresa, AppData:cIDCompany )
   cEmp       := "empresa " + AllTrim( hb_ValToStr( cIdEmpresa ) ) + ", " + cCampo

   IF oConn == NIL
      RETURN .F.
   ENDIF
   IF ! Empty( cValor )
      cCif := CorreoCifrar( cValor )
      IF !( CorreoDescifrar( cCif, @lOk ) == cValor ) .OR. ! lOk
         CorreoLog( "GUARDAR: " + cEmp + ": la verificacion del cifrado fallo; no se escribe" )
         RETURN .F.
      ENDIF
   ENDIF
   lDisplay := oConn:lDisplayErrors
   oConn:lDisplayErrors := .F.
   TRY
      lGuardado := oConn:Execute( oConn:BuildSQLSt( "UPDATE cat_empresas SET " + CorreoColCif( cCampo ) + ;
                                                    "=? WHERE id_empresa=?", cCif, cIdEmpresa ) )
   CATCH
      lGuardado := .F.
   END TRY
   oConn:lDisplayErrors := lDisplay
   IF ! lGuardado
      CorreoLog( "GUARDAR: " + cEmp + ": no se pudo guardar la copia cifrada: " + ;
                 AllTrim( hb_ValToStr( oConn:cLastError ) ) )
   ENDIF

   RETURN lGuardado

//------------------------------------------------------------------------------
// Nombre que vera el cliente como remitente: el de "Mostrar como" si lo hay; si no
// cat_empresas.nombre_comercial; si no la razon social (cat_empresas.nombre).
// Usa la conexion MySQL: llamarla desde el hilo principal, no desde TFuture.
//------------------------------------------------------------------------------
FUNCTION CorreoNombreRemitente( cMostrar, cIdEmpresa )
   LOCAL aFila, cNom, lDisplay
   LOCAL oConn := AppData:oMySQLMain

   cMostrar := IIF( HB_ISCHAR( cMostrar ), AllTrim( cMostrar ), "" )
   IF ! Empty( cMostrar )
      RETURN cMostrar
   ENDIF
   cIdEmpresa := IIF( HB_ISCHAR( cIdEmpresa ), cIdEmpresa, AppData:cIDCompany )
   IF oConn != NIL
      lDisplay := oConn:lDisplayErrors
      oConn:lDisplayErrors := .F.
      TRY
         aFila := oConn:QueryArrayHash( oConn:BuildSQLSt( ;
                     "SELECT nombre_comercial, nombre FROM cat_empresas WHERE id_empresa=?", cIdEmpresa ) )
         IF HB_ISARRAY( aFila ) .AND. Len( aFila ) > 0
            cNom := hb_HGetDef( aFila[ 1 ], "nombre_comercial", "" )
            IF ! HB_ISCHAR( cNom ) .OR. Empty( AllTrim( cNom ) )
               cNom := hb_HGetDef( aFila[ 1 ], "nombre", "" )
            ENDIF
            cMostrar := IIF( HB_ISCHAR( cNom ), AllTrim( cNom ), "" )
         ENDIF
      CATCH
      END TRY
      oConn:lDisplayErrors := lDisplay
   ENDIF

   RETURN IIF( Empty( cMostrar ), "Oregano Facturaci" + Chr( 243 ) + "n", cMostrar )

// Nombre de la columna cifrada de cada credencial.
STATIC FUNCTION CorreoColCif( cCampo )
   DO CASE
   CASE cCampo == "mail_secret_id"
      RETURN "mail_secret_cif"
   ENDCASE
   RETURN cCampo + "_cif"

//------------------------------------------------------------------------------
// Funciones en C:
//   OreganoUnixTime()        segundos Unix (UTC), para la firma de oregano_api
//   OreganoB64Lineas( c )    base64 en lineas de 76 + CRLF (MIME); rapido con
//                            adjuntos grandes (concatenar en Harbour seria lento)
//   OreganoFechaRFC2822()    "Wed, 25 Nov 2026 19:13:48 -0600" (hora local + zona)
//------------------------------------------------------------------------------
#pragma BEGINDUMP
#include <time.h>
#include <stdio.h>
#include <stdlib.h>
#include "hbapi.h"

HB_FUNC( OREGANOUNIXTIME )
{
   hb_retnint( ( HB_MAXINT ) time( NULL ) );
}

HB_FUNC( OREGANOB64LINEAS )
{
   static const char t[] = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
   const unsigned char * s = ( const unsigned char * ) hb_parc( 1 );
   HB_SIZE n = hb_parclen( 1 ), i, o = 0, col = 0, enc, tot;
   char * d;

   if( ! s || n == 0 )
   {
      hb_retc_null();
      return;
   }
   enc = ( ( n + 2 ) / 3 ) * 4;
   tot = enc + ( ( enc + 75 ) / 76 ) * 2 + 2;
   d = ( char * ) hb_xgrab( tot + 1 );
   for( i = 0; i < n; i += 3 )
   {
      unsigned long v = ( unsigned long ) s[ i ] << 16;
      if( i + 1 < n ) v |= ( unsigned long ) s[ i + 1 ] << 8;
      if( i + 2 < n ) v |= ( unsigned long ) s[ i + 2 ];
      d[ o++ ] = t[ ( v >> 18 ) & 63 ];
      d[ o++ ] = t[ ( v >> 12 ) & 63 ];
      d[ o++ ] = ( i + 1 < n ) ? t[ ( v >> 6 ) & 63 ] : '=';
      d[ o++ ] = ( i + 2 < n ) ? t[ v & 63 ] : '=';
      col += 4;
      if( col >= 76 )
      {
         d[ o++ ] = '\r';
         d[ o++ ] = '\n';
         col = 0;
      }
   }
   if( col > 0 )
   {
      d[ o++ ] = '\r';
      d[ o++ ] = '\n';
   }
   d[ o ] = '\0';
   hb_retclen_buffer( d, o );
}

HB_FUNC( OREGANOFECHARFC2822 )
{
   static const char * dias[]  = { "Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat" };
   static const char * meses[] = { "Jan", "Feb", "Mar", "Apr", "May", "Jun",
                                   "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
   time_t t = time( NULL );
   struct tm lt = *localtime( &t );
   struct tm gt = *gmtime( &t );
   long off, aoff;
   char buf[ 64 ];

   gt.tm_isdst = lt.tm_isdst;
   off  = ( long ) difftime( t, mktime( &gt ) );   /* segundos al este de UTC */
   aoff = labs( off );
   snprintf( buf, sizeof( buf ), "%s, %02d %s %04d %02d:%02d:%02d %c%02ld%02ld",
             dias[ lt.tm_wday ], lt.tm_mday, meses[ lt.tm_mon ], lt.tm_year + 1900,
             lt.tm_hour, lt.tm_min, lt.tm_sec, off < 0 ? '-' : '+',
             aoff / 3600, ( aoff % 3600 ) / 60 );
   hb_retc( buf );
}
#pragma ENDDUMP
