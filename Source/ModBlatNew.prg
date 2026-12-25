/*
 * Proyecto: BlatMail
 * Archivo: Form1.prg
 * Descripción: Test BlatMail
 * Autor: José Lalín
 * Fecha: 17/05/2005
 * http://drive.google.com/uc?export=view&id=  para imagenes en google drive
*/

#include "Xailer.ch"
#include "BlatMail.ch"
#include "Idioma.ch"
#include "hbcurl.ch"
#include "hbxml.ch"

CLASS TFormBlatNew FROM TDarkForm

   COMPONENT oLsB_Adjuntos
   COMPONENT oGB_BodyMsg
   COMPONENT oGB_Adjuntos
   COMPONENT oGB_Servidor
   COMPONENT oLabel54
   COMPONENT oBevel1
   COMPONENT oBtnSend
   COMPONENT oBtncUrl
   COMPONENT oBevel2
   COMPONENT oLabel45
   COMPONENT oLabel46
   COMPONENT oLabel48
   COMPONENT oLabel47
   COMPONENT oLabel55
   COMPONENT oBevel3
   COMPONENT oSMTP_Server
   COMPONENT oSMTP_Port
   COMPONENT oSMTP_UserName
   COMPONENT oSMTP_Password
   COMPONENT oRM_Server
   COMPONENT oCHK_ConfigServer
   COMPONENT oCHK_Password
   COMPONENT oBevel4
   COMPONENT oGB_Auntenticar
   COMPONENT oRM_Auntenticar
   COMPONENT oLabel49
   COMPONENT oGB_SSL
   COMPONENT oRM_SSL
   COMPONENT oLabel50
   COMPONENT oBevel6
   COMPONENT oGB_Remitente
   COMPONENT oLabel51
   COMPONENT oED_Remitente
   COMPONENT oED_Asunto
   COMPONENT oBevel5
   COMPONENT oLabel56
   COMPONENT oLabelAddress
   COMPONENT oLabelSubject
   COMPONENT oED_FromName
   COMPONENT oGB_Destinatarios
   COMPONENT oED_Destinatario
   COMPONENT oLsB_Destinatarios
   COMPONENT oNE_Seleccionado
   COMPONENT oLabel52
   COMPONENT oBevel7
   COMPONENT oButtonAdd
   COMPONENT oButtonDel
   COMPONENT oBtnSeleccionar
   COMPONENT oBtnSwithMail
   COMPONENT oBtnAttach
   COMPONENT oFileOpenDlg
   COMPONENT oBevel8
   COMPONENT oRM_Body
   COMPONENT oMicrosoftMailSend1
   COMPONENT oWebView1
   COMPONENT oWebDS
   COMPONENT oBtnCancel
   COMPONENT oBtnBmp1
   COMPONENT oMicrosoftMailSend2

   DATA oBlat,lSending,lAuthenticate,lSSL,cNOM_Cliente,dFAC_FechaHora,cTEL_Empresa
   DATA cFolioFactura,aServerSettings,aAttachments,aEmailAddresses,aEmailContent
   DATA aLogging,cImgEmpresa,lParaElContador,oWebView

   PROPERTY nSlide INIT aniCENTER

   METHOD CreateForm()
   METHOD EnviarCorreo()
   METHOD FormInitialize( oSender )
   METHOD ButtonSendClick( oSender )
   METHOD BtncUrlClick( oSender )
   METHOD CHK_ConfigServerChange( oSender )
   METHOD CHK_PasswordChange( oSender )
   METHOD RM_AuntenticarChange( oSender, nIndex, nOldIndex )
   METHOD RM_SSLChange( oSender, nIndex, nOldIndex )
   METHOD RM_ServerChange( oSender, nIndex, nOldIndex )
   METHOD LsB_DestinatariosChange( oSender, nIndex )
   METHOD ButtonAddClick( oSender )
   METHOD ButtonDelClick( oSender )
   METHOD BtnSeleccionarClick( oSender )
   METHOD BtnSwithMailClick( oSender )
   METHOD BtnAttachClick( oSender )
   METHOD FormShow( oSender )

   METHOD WebView1NavigationCompleted( oSender, nError )
   METHOD WebView1NavigationStarting( oSender, cUrl )
   METHOD WebDSConnect( oSender )
   METHOD WebDSConnected( oSender )
   METHOD FormClose( oSender, @lClose )

ENDCLASS

#include "ModBlatNew.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormBlatNew
   LOCAL cImgOG,cImgCo,cFileHTML,xTemplate

   ::lAuthenticate:= .F.
   ::lSSL:= .F.
   ::lSending:= .F.
   ::oCHK_ConfigServer:lChecked:= .F.
   ::lParaElContador:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormBlatNew
   LOCAL cFileHTML,cImgOG,cImgCo,xTemplate,cEmail,cIniFile

   ::lSSL:= IF(::oRM_SSL:nIndex == 1, .T., .F. )
   ::lAuthenticate:= IF( ::oRM_Auntenticar:nIndex == 1, .T., .F. )
   ::oNE_Seleccionado:Value:= ""

   cImgOG:= "https://oreganotouch.com.mx/imagenes/Oregano/logo-oregano.webp"
   IF ::cImgEmpresa!=NIL .AND. !Empty(::cImgEmpresa)       // Kabu19082015 Logo_kabuki5Mayo
      cImgCo:= ::cImgEmpresa
   ENDIF
   cFileHTML:= ""                 // y j d g i e q u s m m h j j g y
   IF Hb_FileExists( Application:cDirectory + "SwithMail\template_og.html" )
     xTemplate:= HB_MemoRead( Application:cDirectory + "SwithMail\template_og.html" )
     xTemplate:= StrTran( xTemplate, "#FOLIO_FACTURA#", ::cFolioFactura )
     xTemplate:= StrTran( xTemplate, "#NOMBRE_CLIENTE#", ::cNOM_Cliente )
     xTemplate:= StrTran( xTemplate, "#FECHA_HORA_FACTURA#", ::dFAC_FechaHora )
     xTemplate:= StrTran( xTemplate, "#NOMBRE_RESTAURANT#", AppData:cNameCompany )
     xTemplate:= StrTran( xTemplate, "#TELEFONOS#", ::cTEL_Empresa )
     xTemplate:= StrTran( xTemplate, "#EMAIL_EMISOR#", ::oSMTP_UserName:Value )
     xTemplate:= StrTran( xTemplate, "#LOGO_OREGANO#", cImgOG )
     xTemplate:= StrTran( xTemplate, "#LOGO_EMPRESA#", cImgCo )
     xTemplate:= StrTran( xTemplate, "#LANDPAGE_OG#", "https://oreganotouch.com.mx/" )
     HB_MemoWrit( Application:cDirectory + "SwithMail\template_tmp.html", xTemplate )
   ENDIF
   cFileHTML:= StrTran(Application:cDirectory,"\","/")
   cFileHTML:= "file:///"+cFileHTML + "SwithMail/template_tmp.html"

   IF ::lParaElContador
      cIniFile:= FileSetExtension( Application:cFilename, ".ini" )
      WITH OBJECT TIni():New( cIniFile )
           cEmail:= :GetEntry("Contador","Email contador")
           ::oED_Destinatario:Value:= cEmail
      END WITH
   ENDIF
   ::oWebView1:Navigate(cFileHTML)

RETURN Nil

//------------------------------------------------------------------------------
METHOD WebView1NavigationCompleted( oSender, nError ) CLASS TFormBlatNew

   Wait_Off()
   ::oBevel1:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD WebView1NavigationStarting( oSender, cUrl ) CLASS TFormBlatNew

   ::oBevel1:lEnabled:= .F.
   Wait_On("Cargando plantilla de correo electrónico")

RETURN Nil

//------------------------------------------------------------------------------
METHOD ButtonSendClick( oSender ) CLASS TFormBlatNew

   IF Len(::oLsB_Destinatarios:aItems)=0
      AvisoGrande("ES NECESARIO QUE SELECCIONE UN CORREO..")
      RETURN .F.
   ENDIF
   /*
   IF ::oNE_Seleccionado:Value == NIL
      AvisoGrande("ES NECESARIO QUE SELECCIONE UN CORREO..")
      RETURN .F.
   ENDIF
   IF Empty(AllTrim(::oNE_Seleccionado:Value) )
      AvisoGrande("ES NECESARIO QUE SELECCIONE UN CORREO..")
      RETURN .F.
   ENDIF
   */
   ::EnviarCorreo()
   hb_gcAll()

RETURN Nil

//------------------------------------------------------------------------------
METHOD EnviarCorreo() CLASS TFormBlatNew
   LOCAL oCfg, oEmailMsg, oError, nLenCorreos,cFileHTML,cPath,xTemplate,cImgOG,cImgCO,cXMLFile
   LOCAL lSuccess := .F., nAttach:=1, nTo:=1, cToEmail, cToCCEmail,cIniFile

   HB_CDPSELECT( "UTF8EX" )
   ::lSending:= .F.
   cToEmail:= ""
   IF !Empty(::oNE_Seleccionado:Value)
      cToEmail:= AllTrim(::oNE_Seleccionado:Value )
   ENDIF
   IF !Empty( cToEmail )
      cToEmail:= AllTrim(::oNE_Seleccionado:Value )
   ELSE
      nLenCorreos:= Len( ::oLsB_Destinatarios:aItems )
      IF nLenCorreos > 0
         IF nLenCorreos > 1
            FOR nTo:= 1 TO nLenCorreos
                IF nTo != nLenCorreos
                   cToEmail+= ::oLsB_Destinatarios:aItems[nTo] + ","
                ELSE
                   cToEmail+= ::oLsB_Destinatarios:aItems[nTo]
                ENDIF
            NEXT nTo
         ELSE
            cToEmail:= ::oLsB_Destinatarios:aItems[1]
         ENDIF
      ELSE
         AvisoGrande( "ES NECESARIO QUE AGREGUE UN DESTINATARIO")
         ::oED_Destinatario:SetFocus()
         HB_CDPSELECT("ES850")
         RETURN NIL
      ENDIF
   ENDIF

   cXMLFile:= Application:cDirectory + "SwithMail\template_tmp.html"

   IF Hb_fileExists( cXMLFile )
      FErase( cXMLFile )
   ENDIF

   cImgOG:= "https://oreganotouch.com.mx/imagenes/Oregano/logo-oregano.webp"
   IF ::cImgEmpresa!=NIL .AND. !Empty(::cImgEmpresa)
      cImgCO:= ::cImgEmpresa
   ENDIF
   // cImgCO:= "http://sosyhetuxtla.dynns.com:1080/images/elmeson_logo.jpg"
   cFileHTML:= ""

  IF Hb_FileExists( Application:cDirectory + "SwithMail\template_og.html" )
     xTemplate:= HB_MemoRead( Application:cDirectory + "SwithMail\template_og.html" )
     xTemplate:= StrTran( xTemplate, "#FOLIO_FACTURA#", ::cFolioFactura )
     xTemplate:= StrTran( xTemplate, "#NOMBRE_CLIENTE#", ::cNOM_Cliente )
     xTemplate:= StrTran( xTemplate, "#FECHA_HORA_FACTURA#", ::dFAC_FechaHora )
     xTemplate:= StrTran( xTemplate, "#NOMBRE_RESTAURANT#", AppData:cNameCompany )
     xTemplate:= StrTran( xTemplate, "#TELEFONOS#", ::cTEL_Empresa )
     xTemplate:= StrTran( xTemplate, "#EMAIL_EMISOR#", ::oSMTP_UserName:Value )
     xTemplate:= StrTran( xTemplate, "#LOGO_OREGANO#", cImgOG )
     xTemplate:= StrTran( xTemplate, "#LOGO_EMPRESA#", cImgCO )
     HB_MemoWrit( Application:cDirectory + "SwithMail\template_tmp.html", xTemplate )
     cFileHTML:= xTemplate
  ENDIF

   TRY
      oCfg := CreateObject( "CDO.Configuration" )
   CATCH oError
      InfoGrande( "No se puede Crear <CDO.Configuration> ;"  + ;
               "Error: " + TRANSFORM(oError:GenCode, NIL) + ";" + ;
               "SubC: " + TRANSFORM(oError:SubCode, NIL) + ";" + ;
               "OSCode: " + TRANSFORM(oError:OsCode, NIL) + ";" + ;
               "SubSystem: " + TRANSFORM(oError:SubSystem, NIL) + ";" + ;
               "Message: " + oError:Description, "CDO.Configuration" )
   END
   WITH OBJECT oCfg:Fields
        :Item( "http://schemas.microsoft.com/cdo/configuration/smtpserver" ):Value:= Alltrim(::oSMTP_Server:value)
        :Item( "http://schemas.microsoft.com/cdo/configuration/smtpserverport" ):Value:= ::oSMTP_Port:value
        :Item( "http://schemas.microsoft.com/cdo/configuration/smtpauthenticate" ):Value:=  ::lAuthenticate
        :Item( "http://schemas.microsoft.com/cdo/configuration/smtpusessl" ):Value := ::lSSL
        :Item( "http://schemas.microsoft.com/cdo/configuration/sendusing" ):Value:= 2
        :Item( "http://schemas.microsoft.com/cdo/configuration/sendusername" ):Value:= Alltrim(::oSMTP_UserName:value)
        :Item( "http://schemas.microsoft.com/cdo/configuration/sendpassword" ):Value:= Alltrim(::oSMTP_Password:value )
        :Update()
   END
   TRY
      oEmailMsg := CREATEOBJECT ( "CDO.Message" )
   CATCH oError
      InfoGrande( "No se puede Crear <CDO.Message> ;"  + CRLF + ;
               "Error: " + TRANSFORM(oError:GenCode, NIL)  + ";" + CRLF + ;
               "SubC: " + TRANSFORM(oError:SubCode, NIL)   + ";" + CRLF + ;
               "OSCode: " + TRANSFORM(oError:OsCode, NIL)  + ";" + CRLF + ;
               "SubSystem: " + TRANSFORM(oError:SubSystem, NIL) + ";" + CRLF + ;
               "Message: " + oError:Description, "CDO.Configuration" )
   END
   WITH OBJECT oEmailMsg
        :Configuration := oCfg
        :From          := Alltrim(::oSMTP_UserName:value)
        :To            := cToEmail
        :Subject       := AllTrim(::oED_Asunto:Value)
        IF !Empty(cFileHTML)
           :HTMLBody:= cFileHTML
        ELSE
           :TextBody      := "Archivos anexos a este correo"
        ENDIF
        For nAttach:=1 to Len(::oLsB_Adjuntos:aItems)
           IF File( ::oLsB_Adjuntos:aItems[nAttach] )
              :Addattachment( AllTrim(::oLsB_Adjuntos:aItems[nAttach]) )
           ENDIF
        Next
        Wait_On( "Enviando correo.. un momento por favor")
        Try
           lSuccess := ( :Send() == Nil )
           ::lSending:= lSuccess
        Catch oError
           lSuccess  := .F.
           ::lSending:= .F.
           Wait_Off()
           InfoGrande("No se ha enviado el mensaje" + ";"  + CRLF+ ;
                  ":From "   + ALLTRIM(::oED_Remitente:value) + ";" + CRLF+;
                  ":To "     + cToEmail                       + ";" + CRLF+ ;
                  ":Subject "+ AllTrim(::oED_Asunto:Value)    + ";" + CRLF + CRLF + ;
                  "Message: " + oError:Description, "CDO.Message" )
        End
        Wait_Off()
   END WITH
   oCfg:= Nil
   oEmailMsg:= NIL
   IF ::lParaElContador
      cIniFile:= FileSetExtension( Application:cFilename, ".ini" )
      WITH OBJECT TIni():New( cIniFile )
           :AddSection("Contador")
           :SetEntry("Contador","Email contador",::oED_Destinatario:Value)
      END WITH
   ENDIF
   HB_CDPSELECT("ES850")

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtncUrlClick( oSender ) CLASS TFormBlatNew
   LOCAL hcUrl,cHost,cFrom,cMessage,cToEmail,nLenCorreos,nTo,cPassWord,cError,nError
   LOCAL cXMLFile,cImgOG,cImgCo,cFileHTML,xTemplate,cHTMLBody,nPortSMTP

   IF hb_AScan( curl_version_info()[ 8 ], "smtps",,, .T. ) == 0
      AvisoGrande("Error: Requires libcurl 7.20.0 or newer, built with SSL and smtp protocol support")
      RETURN .F.
   ENDIF
   IF Len(::oLsB_Destinatarios:aItems)==0
      AvisoGrande("ES NECESARIO QUE SELECCIONE UN CORREO..")
      RETURN .F.
   ENDIF
   cToEmail  := ""
   IF ::oNE_Seleccionado:Value!=NIL
      IF !Empty( ::oNE_Seleccionado:Value )
         cToEmail:= { AllTrim(::oNE_Seleccionado:Value ) }
      ELSE
         cToEmail:= ::oLsB_Destinatarios:aItems
      ENDIF
   ELSE
      cToEmail:= ::oLsB_Destinatarios:aItems
   ENDIF
   cPassWord:= AllTrim(::oSMTP_Password:Value)
   HB_CDPSELECT( "UTF8EX" )

   ::lSSL:= .F.

   cFrom:= AllTrim(::oED_Remitente:Value)

   nPortSMTP:= ::oSMTP_Port:Value

   Wait_On("Enviando correo.. un momento por favor", "CFDI Vs 4.0")
   DO CASE
      CASE "@icloud.com" $ cFrom .OR. "@mac.com" $ cFrom .OR. "@me.com" $ cFrom
         cHost := "smtp://smtp.mail.me.com:587"
         ::lSSL := .T.

      CASE "@gmail.com" $ cFrom .OR. "@googlemail.com" $ cFrom
         cHost := "smtps://smtp.gmail.com"

      CASE cFrom $ "office365"
         cHost := "smtp://smtp.office365.com:587"
         ::lSSL := .T.

      CASE "@outlook.com" $ cFrom .OR. "@hotmail.com" $ cFrom .OR. "@live.com" $ cFrom
         cHost := "smtp://smtp-mail.outlook.com:587"
         ::lSSL := .T.

      CASE "@puntosdeventamex.com" $ cFrom
         cHost := "smtp://smtp.puntosdeventamex.com:993"
         ::lSSL := .F.
      CASE "@yahoo.com" $ cFrom
         cHost := "smtps://smtp.mail.yahoo.com"
         ::lSSL := .F.

      OTHERWISE
         AvisoGrande("Error: Unknown provider", "CFDI Vs 4.0")
         HB_CDPSELECT("ES850")
         RETURN .F.
   ENDCASE
   cXMLFile:= Application:cDirectory + "SwithMail\template_tmp.html"
   IF Hb_fileExists( cXMLFile )
      FErase( cXMLFile )
   ENDIF
   cImgOG:= "https://oreganotouch.com.mx/imagenes/Oregano/logo-oregano.webp"
   IF ::cImgEmpresa!=NIL .AND. !Empty(::cImgEmpresa)
      cImgCo:= ::cImgEmpresa // "http://sosyhetuxtla.dynns.com:1080/images/logo_elporton.jpg"
   ENDIF
   // cImgCO:= "http://sosyhetuxtla.dynns.com:1080/images/elmeson_logo.jpg"
   cFileHTML:= ""
   IF Hb_FileExists( Application:cDirectory + "SwithMail\template_og.html" )
     xTemplate:= HB_MemoRead( Application:cDirectory + "SwithMail\template_og.html" )
     xTemplate:= StrTran( xTemplate, "#FOLIO_FACTURA#", ::cFolioFactura )
     xTemplate:= StrTran( xTemplate, "#NOMBRE_CLIENTE#", ::cNOM_Cliente )
     xTemplate:= StrTran( xTemplate, "#FECHA_HORA_FACTURA#", ::dFAC_FechaHora )
     xTemplate:= StrTran( xTemplate, "#NOMBRE_RESTAURANT#", AppData:cNameCompany )
     xTemplate:= StrTran( xTemplate, "#TELEFONOS#", ::cTEL_Empresa )
     xTemplate:= StrTran( xTemplate, "#EMAIL_EMISOR#", ::oSMTP_UserName:Value )
     xTemplate:= StrTran( xTemplate, "#LOGO_OREGANO#", cImgOG )
     xTemplate:= StrTran( xTemplate, "#LOGO_EMPRESA#", cImgCo )
     HB_MemoWrit( Application:cDirectory + "SwithMail\template_tmp.html", xTemplate )
     cFileHTML:= xTemplate
   ENDIF
   IF !Empty(cFileHTML)
      cHTMLBody:= cFileHTML
   ELSE
      cHTMLBody:= "Archivos anexos a este correo"
   ENDIF

   cMessage:= tip_MailAssemble( cFrom, ;
                             cToEmail, ;
                             /* aCC */, ;
                             cHTMLBody, ;
                             AllTrim(::oED_Asunto:Value), ;
                             ::oLsB_Adjuntos:aItems, ;
                             /* nPriority */, ;
                             /* lRead */, ;
                             /* cReplyTo */, ;
                             "UTF-8", ;
                             /* cEncoding */, ;
                             .T. /* lBodyHTML */, ;
                             /* bSMIME */ )

   curl_global_init()
   hcUrl := curl_easy_init()
   curl_easy_reset( hcUrl )

   IF ! Empty( hcUrl)
      // curl_easy_setopt( cUrl, HB_CURLOPT_CAINFO, "cacert.pem" )
      curl_easy_setopt(hcUrl, HB_CURLOPT_USERNAME, cFrom )
      curl_easy_setopt(hcUrl, HB_CURLOPT_PASSWORD, cPassWord )
      curl_easy_setopt(hcUrl, HB_CURLOPT_URL, cHost )
      curl_easy_setopt(hcUrl, HB_CURLOPT_PORT, nPortSMTP)
      curl_easy_setopt(hcUrl, HB_CURLOPT_FOLLOWLOCATION, .T.)
      curl_easy_setopt(hcUrl, HB_CURLOPT_SSL_VERIFYPEER, .F.)

      IF ::lSSL
         curl_easy_setopt(hcUrl, HB_CURLOPT_USE_SSL, HB_CURLUSESSL_ALL )
      ELSE
         curl_easy_setopt(hcUrl, HB_CURLOPT_USE_SSL, HB_CURLUSESSL_TRY )
      ENDIF

      curl_easy_setopt(hcUrl, HB_CURLOPT_PROTOCOLS, hb_bitOr( HB_CURLPROTO_SMTPS, HB_CURLPROTO_SMTP ) )
      curl_easy_setopt(hcUrl, HB_CURLOPT_TIMEOUT_MS, 35000 )
      curl_easy_setopt(hcUrl, HB_CURLOPT_VERBOSE, .F. )
      curl_easy_setopt(hcUrl, HB_CURLOPT_UPLOAD, .T. )

      curl_easy_setopt(hcUrl, HB_CURLOPT_MAIL_FROM, cFrom )
      curl_easy_setopt(hcUrl, HB_CURLOPT_MAIL_RCPT, cToEmail )

      curl_easy_setopt(hcUrl, HB_CURLOPT_UL_BUFF_SETUP, cMessage )
      curl_easy_setopt(hcUrl, HB_CURLOPT_INFILESIZE_LARGE, hb_BLen(cMessage))

      nError:= curl_easy_perform( hcUrl )
      cError:= curl_easy_strerror( curl_easy_perform( hcUrl ) )

      curl_easy_cleanup( hcUrl )

      IF ValType(nError)="C"
         nError:= Val(nError)
      ENDIF

      IF nError!=0
         ::lSending:= .F.
         AvisoGrande( "ERROR! al enviar el correo"+CRLF+cError, "CFDI Vs 4.0" )
      ELSE
         ::lSending:= .T.
      ENDIF
   ELSE
      AvisoGrande("Failed to init")
   ENDIF
   Wait_Off()
   hb_gcAll()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CHK_ConfigServerChange( oSender ) CLASS TFormBlatNew
   ::oGB_Servidor:lEnabled:= ! ::oGB_Servidor:lEnabled
   IF ::oGB_Servidor:lEnabled
      ::oSMTP_Server:SetFocus()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CHK_PasswordChange( oSender ) CLASS TFormBlatNew
  ::oSMTP_Password:lPassword:= ! oSender:lChecked
  ::oSMTP_Password:Refresh()
RETURN Nil

//------------------------------------------------------------------------------
METHOD RM_AuntenticarChange( oSender, nIndex, nOldIndex ) CLASS TFormBlatNew
   ::lAuthenticate:= IF( nIndex == 1, .T., .F. )
RETURN Nil

//------------------------------------------------------------------------------
METHOD RM_SSLChange( oSender, nIndex, nOldIndex ) CLASS TFormBlatNew
   ::lSSL:= IF( nIndex == 1, .T., .F. )
RETURN Nil

//------------------------------------------------------------------------------
METHOD RM_ServerChange( oSender, nIndex, nOldIndex ) CLASS TFormBlatNew

   DO CASE
      CASE nIndex==1
         ::oSMTP_Server:Value:= ""
      CASE nIndex==2
         ::oSMTP_Server:Value:= "smtp.gmail.com"
         ::oSMTP_Port:Value:= 587
         ::oRM_Auntenticar:nIndex:= 1
         ::oRM_SSL:nIndex:= 1
      CASE nIndex==3
         ::oSMTP_Server:Value:= "smtp.live.com"
         ::oSMTP_Port:Value:= 587
         ::oRM_Auntenticar:nIndex:= 1
         ::oRM_SSL:nIndex:= 1
      CASE nIndex==4
         ::oSMTP_Server:Value:= "plus.smtp.mail.yahoo.com"
         ::oSMTP_Port:Value:= 587
         ::oRM_Auntenticar:nIndex:= 1
         ::oRM_SSL:nIndex:= 1
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD LsB_DestinatariosChange( oSender, nIndex ) CLASS TFormBlatNew
   ::oNE_Seleccionado:Value:= ""
RETURN Nil

//------------------------------------------------------------------------------
METHOD ButtonAddClick( oSender ) CLASS TFormBlatNew

   IF ! Empty( ::oED_Destinatario:Value )
      ::oLsB_Destinatarios:AddItem( ::oED_Destinatario:Value )
      ::oED_Destinatario:Value:= Space(100)
   ENDIF
   ::RequestState()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ButtonDelClick( oSender ) CLASS TFormBlatNew
   LOCAL nIndexItem

   IF ::oLsB_Destinatarios:nIndex > 0
      nIndexItem:= ::oLsB_Destinatarios:nIndex
      ::oLsB_Destinatarios:DeleteItem( nIndexItem )
   ENDIF
   ::RequestState()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSeleccionarClick( oSender ) CLASS TFormBlatNew
   LOCAL nIndex

   nIndex:= ::oLsB_Destinatarios:nIndex
   IF nIndex==0
      ::oLsB_Destinatarios:SetFocus(.T.)
      RETURN .F.
   ENDIF
   ::oNE_Seleccionado:Value:= ::oLsB_Destinatarios:aItems[nIndex]
   ::oNE_Seleccionado:Refresh()

RETURN Nil

# include "hbmxml.ch"
//------------------------------------------------------------------------------
METHOD BtnSwithMailClick( oSender ) CLASS TFormBlatNew
   LOCAL cToEmail,cMessage,cHTMLbody,xTemplate,cFileHTML,cFrom
   LOCAL cPassWord,nPortSMTP,cImgOG,cImgCO

   HB_CDPSELECT( "UTF8EX" )

   ::lSSL:= .F.
   cToEmail  := ""
   IF ::oNE_Seleccionado:Value!=NIL
      IF !Empty( ::oNE_Seleccionado:Value )
         cToEmail:= { AllTrim(::oNE_Seleccionado:Value ) }
      ELSE
         cToEmail:= ::oLsB_Destinatarios:aItems
      ENDIF
   ELSE
      cToEmail:= ::oLsB_Destinatarios:aItems
   ENDIF
   cPassWord:= AllTrim(::oSMTP_Password:Value)
   cFrom    := AllTrim(::oED_Remitente:Value)
   nPortSMTP:= ::oSMTP_Port:Value
   cImgOG   := "https://oreganotouch.com.mx/imagenes/Oregano/logo-oregano.webp"
   IF ::cImgEmpresa!=NIL .AND. !Empty(::cImgEmpresa)
      cImgCO:= ::cImgEmpresa // "http://sosyhetuxtla.dynns.com:1080/images/logo_elporton.jpg"
   ENDIF
   cFileHTML:= ""
   IF Hb_FileExists( Application:cDirectory + "SwithMail\template_og.html" )
     xTemplate:= HB_MemoRead( Application:cDirectory + "SwithMail\template_og.html" )
     xTemplate:= StrTran( xTemplate, "#FOLIO_FACTURA#", ::cFolioFactura )
     xTemplate:= StrTran( xTemplate, "#NOMBRE_CLIENTE#", ::cNOM_Cliente )
     xTemplate:= StrTran( xTemplate, "#FECHA_HORA_FACTURA#", ::dFAC_FechaHora )
     xTemplate:= StrTran( xTemplate, "#NOMBRE_RESTAURANT#", AppData:cNameCompany )
     xTemplate:= StrTran( xTemplate, "#TELEFONOS#", ::cTEL_Empresa )
     xTemplate:= StrTran( xTemplate, "#EMAIL_EMISOR#", ::oSMTP_UserName:Value )
     xTemplate:= StrTran( xTemplate, "#LOGO_OREGANO#", cImgOG )
     xTemplate:= StrTran( xTemplate, "#LOGO_EMPRESA#", cImgCO )
     HB_MemoWrit( Application:cDirectory + "SwithMail\template_tmp.html", xTemplate )
     cFileHTML:= xTemplate
   ENDIF
   IF !Empty(cFileHTML)
      cHTMLbody:= cFileHTML
   ELSE
      cHTMLbody:= "Archivos anexos a este correo"
   ENDIF

   cMessage:= tip_MailAssemble( cFrom, ;
                             cToEmail, ;
                             /* aCC */, ;
                             cHTMLbody, ;
                             AllTrim(::oED_Asunto:Value), ;
                             ::oLsB_Adjuntos:aItems, ;
                             /* nPriority */, ;
                             /* lRead */, ;
                             /* cReplyTo */, ;
                             "UTF-8", ;
                             /* cEncoding */, ;
                             .T. /* lBodyHTML */, ;
                             /* bSMIME */ )

  ::oWebDS:cCryptKey := ConexionClave( 3 )
  ::oWebDS:lConnected:= .T.
  ::oWebDS:SendMail(cToEmail,cToEmail,AllTrim(::oED_Asunto:Value),cMessage,.T.)

RETURN Nil

//------------------------------------------------------------------------------
STATIC FUNCTION OnRead(oSender,cData, oForm)

  oForm:oMemoCommand:cText:= cData

  RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnAttachClick( oSender ) CLASS TFormBlatNew
   LOCAL cFile

   WITH OBJECT ::oFileOpenDlg
      IF :Run()
         cFile:= :cFileName
      ENDIF
      IF !Empty( cFile )
         cfile:= AllTrim(cFile)
           IF File( cFile )
              ::oLsB_Adjuntos:AddItem(cFile)
              ::oLsB_Adjuntos:Refresh()
           ENDIF
      ENDIF
   END WITH

RETURN Nil

#include "hbmxml.ch"

//------------------------------------------------------------------------------
METHOD WebDSConnect( oSender ) CLASS TFormBlatNew
   Wait_On("Conectando con https://oreganotouch.com.mx/","Oregano,Software")
RETURN Nil

//------------------------------------------------------------------------------
METHOD WebDSConnected( oSender ) CLASS TFormBlatNew
   Wait_Off()
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormBlatNew
   ::oWebDS:End()
RETURN Nil

//------------------------------------------------------------------------------
