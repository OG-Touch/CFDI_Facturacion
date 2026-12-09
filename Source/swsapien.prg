/*
 * swsapien.prg - Wrapper Harbour para PAC SW Sapien
 * Facturacion Electronica CFDI 4.0 / 3.3
 *
 * Implementacion completa usando libcurl nativa de Harbour
 *
 * Autor: MiMoCode
 * Fecha: 2026
 */

#include "hbclass.ch"
#include "common.ch"
#include "fileio.ch"
#include "swsapien.ch"
#include "cfdi_sign.ch"

/* ====================================================================
 * Clase principal: TSwSapien
 *
 * NOTA: El RFC del emisor es OPCIONAL. Al usar el portal de SW Sapien
 * (https://portal.test.sw.com.mx/) los certificados CSD se suben ahi
 * y el PAC detecta el RFC automaticamente al timbrar. Solo necesitas
 * pasar el RFC si usas el endpoint de cancelacion por UUID.
 * ==================================================================== */
CLASS TSwSapien

   DATA cUser         INIT ""      // Usuario SW Sapien
   DATA cPass         INIT ""      // Contrasena
   DATA cRfc          INIT ""      // RFC del emisor (OPCIONAL - el portal lo detecta)
   DATA cUrl          INIT ""      // URL base (test/prod)
   DATA cToken        INIT ""      // Token de autenticacion
   DATA nTimeout      INIT 120     // Timeout en segundos (el SDK oficial de SW usa 300)
   DATA lDebug        INIT .F.     // Modo debug
   DATA lSslVerify    INIT .T.     // Verificar certificado TLS
   DATA cCaBundle     INIT ""      // PEM de CA; por defecto junto al EXE
   DATA lUseCustomId  INIT .F.     // Usar customid
   DATA cCustomId     INIT ""      // Valor de customid
   DATA lExtraPdf     INIT .F.     // Solicitar PDF
   DATA cExtraEmail   INIT ""      // Email para envio
   DATA cXmlDir       INIT ""      // Directorio para XMLs
   DATA nLastError    INIT 0       // Ultimo codigo de error
   DATA cLastErrorMsg INIT ""      // Mensaje de ultimo error
   DATA cLastResponse INIT ""      // Ultima respuesta raw
   DATA dTokenExpiry  INIT NIL     // Expiracion del token

   /* Datos del CSD para firmado */
   DATA cPfxFile      INIT ""      // Ruta al archivo PFX/P12
   DATA cPfxPass      INIT ""      // Contrasena del PFX
   DATA cCerFile      INIT ""      // Ruta al archivo .cer (formato SAT)
   DATA cKeyFile      INIT ""      // Ruta al archivo .key (formato SAT)
   DATA lUseCerKey    INIT .F.     // Usar CER+KEY en vez de PFX

   /* Directorio para PDFs */
   DATA cPdfDir       INIT ""      // Directorio para PDFs generados

   METHOD New( cUser, cPass, cRfc, lTest, lDebug )
   METHOD Destroy()
   METHOD Authenticate()
   METHOD IsTokenValid()
   METHOD SetCsd( cPfxFile, cPfxPass )  /* Configurar CSD (PFX) */
   METHOD SetCerKey( cCerFile, cKeyFile, cKeyPass )  /* Configurar CSD (CER+KEY) */

   /* Timbrado */
   METHOD Stamp( cXml, cExtraHeader, cOutputFile )
   METHOD StampJson( cJsonBody )
   METHOD Issue( cXml )
   METHOD IssueJson( cJsonBody )
   METHOD SignAndStamp( cXml )     /* Firmar + Timbrar en un solo paso */

   /* PDF */
   METHOD GeneratePdf( cXml, cPdfFile )

   /* Cancelacion */
   METHOD Cancel( cRfcEmisor, cUuid, cMotivo, cRfcReceptor, cTotal )
   METHOD CancelCsd( cXmlCancel )
   METHOD CancelPfx( cXmlCancel )
   METHOD CancelCsdB64( cUuid, cRfc, cB64Cer, cB64Key, cPass, cMotivo, cFolioSust )
   METHOD StatusCfdi( cRe, cRr, cTt, cId, cFe, cUrlServicio )

   /* Validacion */
   METHOD Validate( cUuid, cRfcEmisor, cRfcReceptor, cTotal )

   /* Utilidades */
   METHOD GetPending( cRfc )
   METHOD GetCertificates( cRfc )
   METHOD ResponseOk()
   METHOD GetResponseCode()
   METHOD GetMessage()
   METHOD GetLastError()
   METHOD GetErrorMsg()

   METHOD GetTfd()
   METHOD GetUuid()
   METHOD GetSelloCfdi()
   METHOD GetSelloSat()
   METHOD GetCadenaOriginalSat()
   METHOD GetCadenaOriginal()
   METHOD GetCadenaOriginalPrimaria()
   METHOD GetFechaTimbrado()
   METHOD GetNoCertificadoSat()
   METHOD GetRfcReceptor()
   METHOD GetFechaFactura()
   METHOD GetFolioFactura()

   /* Internos */
   METHOD _DoPost( cEndpoint, cBody, cContentType, aHeaders )
   METHOD _DoPostDirect( cUrl, cBody, aHeaders )
   METHOD _DoGet( cEndpoint, aHeaders )
   METHOD _ConfigurarTLS( pCurl )
   METHOD _SetError( nCode, cMsg )
   METHOD _ClearError()
   METHOD _SaveToFile( cFilename, cContent )
   METHOD _BuildUrl( cEndpoint )
   METHOD _GetDataField( cFieldName )

ENDCLASS

/* ====================================================================
 * Constructor / Destructor
 * ==================================================================== */
/*
 * Constructor
 *
 * El parametro cRfc es OPCIONAL. Si usas el portal de SW Sapien
 * (https://portal.test.sw.com.mx/) el PAC detecta el RFC
 * automaticamente desde el certificado CSD subido.
 *
 * Solo necesitas pasar cRfc si:
 *   - Usas cancelacion por UUID (requiere RFC emisor en la URL)
 *   - Necesitas consultar certificados por RFC
 *   - Necesitas consultar pendientes por RFC
 */
METHOD New( cUser, cPass, cRfc, lTest, lDebug ) CLASS TSwSapien

   DEFAULT cUser   TO ""
   DEFAULT cPass   TO ""
   DEFAULT cRfc    TO ""       /* OPCIONAL: el portal detecta el RFC */
   DEFAULT lTest   TO .T.
   DEFAULT lDebug  TO .F.

   ::cUser      := cUser
   ::cPass      := cPass
   ::cRfc       := cRfc
   ::cUrl       := IIF( lTest, SWSAPIEN_URL_TEST, SWSAPIEN_URL_PROD )
   ::lDebug     := lDebug
   ::nTimeout   := 120   // Emision: SW sella y timbra; 30 s se quedaba corto
   ::nLastError := 0

   RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD Destroy() CLASS TSwSapien

   /* Limpiar token y respuestas */
   ::cToken      := ""
   ::cLastResponse := ""
   ::cLastErrorMsg := ""

   /* Liberar cualquier recurso curl pendiente */
   BEGIN SEQUENCE
      curl_global_cleanup()
   RECOVER
      /* Ignorar errores al limpiar */
   END SEQUENCE

   RETURN NIL

/* ====================================================================
 * Configurar CSD (Certificado de Sello Digital) para firmado
 * ==================================================================== */
METHOD SetCsd( cPfxFile, cPfxPass ) CLASS TSwSapien

   DEFAULT cPfxPass TO ""

   ::cPfxFile := cPfxFile
   ::cPfxPass := cPfxPass
   ::lUseCerKey := .F.

   RETURN .T.

/* ====================================================================
 * Configurar CSD usando archivos .cer y .key (formato SAT)
 * ==================================================================== */
METHOD SetCerKey( cCerFile, cKeyFile, cKeyPass ) CLASS TSwSapien

   DEFAULT cKeyPass TO ""

   ::cCerFile := cCerFile
   ::cKeyFile := cKeyFile
   ::cPfxPass := cKeyPass
   ::lUseCerKey := .T.

   RETURN .T.

/* ====================================================================
 * Autenticacion
 * ==================================================================== */
METHOD Authenticate() CLASS TSwSapien
   LOCAL cBody := ""
   LOCAL cResponse
   LOCAL aJson
   LOCAL xData
   LOCAL nExpires
   LOCAL lOk := .F.

   ::_ClearError()

   cBody := '{"user":"' + ::cUser + '","password":"' + ::cPass + '"}'

   cResponse := ::_DoPost( SWSAPIEN_EP_AUTH, cBody, "application/json", {} )

   IF cResponse == NIL
      ::_SetError( SWSAPIEN_ERROR_CURL, "Error en conexion curl Autenticate()" )
      RETURN .F.
   ENDIF

   IF ::lDebug
      _DebugLog( "[SW Sapien AUTH Response]" + LEFT(cResponse, 200) )
   ENDIF

   /* Parsear respuesta JSON */
   aJson := _ParseJson( cResponse )

   ::cLastResponse := cResponse

   IF HB_ISHASH( aJson ) .AND. HB_HHASKEY( aJson, "data" )
      xData := HB_HGET( aJson, "data" )
      /* data es un objeto {"token":"...","expires_in":...,"tokeny_type":"Bearer"} */
      IF HB_ISHASH( xData ) .AND. HB_HHASKEY( xData, "token" )
         ::cToken := HB_HGET( xData, "token" )
         /* Calcular expiracion desde expires_in (segundos) */
         IF HB_HHASKEY( xData, "expires_in" )
            nExpires := HB_HGET( xData, "expires_in" )
            IF HB_ISNUMERIC( nExpires )
               ::dTokenExpiry := Date() + INT( nExpires / 86400 )
            ELSE
               ::dTokenExpiry := Date() + ( 1 / 24 )
            ENDIF
         ELSE
            ::dTokenExpiry := Date() + ( 1 / 24 )
         ENDIF
         lOk := .T.
      ELSE
         ::_SetError( SWSAPIEN_ERROR_AUTH, "Error: campo 'token' no encontrado en data" )
         lOk := .F.
      ENDIF
   ELSE
      IF Empty( ::cLastErrorMsg )
         ::_SetError( SWSAPIEN_ERROR_AUTH, "Error de autenticacion: " + cResponse )
      ENDIF
      lOk := .F.
   ENDIF

   RETURN lOk

/* ====================================================================
 * Verificar si el token sigue siendo valido
 * ==================================================================== */
METHOD IsTokenValid() CLASS TSwSapien

   IF EMPTY( ::cToken )
      RETURN .F.
   ENDIF

   IF ::dTokenExpiry != NIL .AND. Date() > ::dTokenExpiry
      RETURN .F.
   ENDIF

   RETURN .T.

/* ====================================================================
 * Timbrado de XML ya firmado (sello pre-calculado)
 * POST /v4/cfdi33/stamp/v1
 *
 * cXml: XML firmado (con Sello, NoCertificado, Certificado)
 * cExtraHeader: header adicional opcional
 * cOutputFile: ruta completa del archivo de salida (OPCIONAL)
 *              Si se provee, guarda el XML timbrado con ese nombre.
 *              Si no se provee, usa cXmlDir + nombre automatico.
 *
 * Ejemplo:
 *   oClient:Stamp( cXml )                         /* nombre automatico */
 *   oClient:Stamp( cXml,, "C:\xml\RFAA123456.xml" ) /* nombre propio */
 * ==================================================================== */
METHOD Stamp( cXml, cExtraHeader, cOutputFile ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}
   LOCAL aJson
   LOCAL cEndpoint
   LOCAL xData
   LOCAL cTfd
   LOCAL cXmlCompleto

   DEFAULT cExtraHeader TO ""
   DEFAULT cOutputFile  TO ""

   ::_ClearError()

   /* Verificar token */
   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN NIL
      ENDIF
   ENDIF

   cEndpoint := SWSAPIEN_EP_STAMP_V4

   /* Headers */
   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   IF ::lUseCustomId .AND. !EMPTY( ::cCustomId )
      AADD( aHeaders, "customid: " + ::cCustomId )
   ENDIF

   IF ::lExtraPdf
      AADD( aHeaders, "extra: pdf" )
   ENDIF

   IF !EMPTY( ::cExtraEmail )
      AADD( aHeaders, "email: " + ::cExtraEmail )
   ENDIF

   IF !EMPTY( cExtraHeader )
      AADD( aHeaders, cExtraHeader )
   ENDIF

   /* Enviar XML como multipart/form-data */
   cResponse := ::_DoPost( cEndpoint, cXml, "multipart/form-data", aHeaders )

   IF cResponse == NIL
      IF Empty( ::cLastErrorMsg )
         ::_SetError( SWSAPIEN_ERROR_CURL, "Error en conexion curl" )
      ENDIF
      RETURN NIL
   ENDIF

   ::cLastResponse := cResponse

   IF ::lDebug
      _DebugLog( "[SW Sapien STAMP Response]" + HB_EOL() + cResponse, "SW Sapien STAMP" )
   ENDIF

   /* ============================================================
    * Extraer XML de la respuesta
    * v4 retorna: {"data":{"cfdi":"<xml>","uuid":"...",...},"status":"success"}
    * v1 retorna: {"data":{"tfd":"<tfd>"},"status":"success"}
    * ============================================================ */

   cXmlCompleto := ""

   /* Caso 1: Respuesta es XML directo (empieza con <?xml o <cfdi) */
   IF LEFT( ALLTRIM(cResponse), 5 ) == "<?xml" .OR. LEFT( ALLTRIM(cResponse), 6 ) == "<cfdi:"
      cXmlCompleto := cResponse
      IF ::lDebug
         _DebugLog( "[STAMP] Respuesta es XML directo", "STAMP Debug" )
      ENDIF

   /* Caso 2: Respuesta es JSON */
   ELSE
      /* Paso 1: Buscar "cfdi":" en el string (extraccion directa) */
      cXmlCompleto := _ExtractCfdiFromJson( cResponse )

      IF !EMPTY( cXmlCompleto )
         IF ::lDebug
            _DebugLog( "[STAMP] XML extraido del string", "STAMP Debug" )
         ENDIF
      ELSE
         /* Paso 2: Intentar con parser JSON */
         aJson := _ParseJson( cResponse )

         IF HB_ISHASH( aJson ) .AND. HB_HHASKEY( aJson, "data" )
            xData := HB_HGET( aJson, "data" )
            IF HB_ISHASH( xData )
               IF HB_HHASKEY( xData, "cfdi" )
                  cXmlCompleto := HB_HGET( xData, "cfdi" )
                  IF ::lDebug
                     _DebugLog( "[STAMP] XML via parser JSON", "STAMP Debug" )
                  ENDIF
               ELSEIF HB_HHASKEY( xData, "tfd" )
                  cTfd := HB_HGET( xData, "tfd" )
                  cXmlCompleto := _BuildFullCfdi( cXml, cTfd )
                  IF ::lDebug
                     _DebugLog( "[STAMP] TFD extraido, XML reconstruido", "STAMP Debug" )
                  ENDIF
               ENDIF
            ENDIF
         ENDIF

         IF EMPTY( cXmlCompleto )
            IF ::lDebug
               _DebugLog( "[STAMP] NO se pudo extraer XML", "STAMP Error" )
            ENDIF
         ENDIF
      ENDIF
   ENDIF

   /* Guardar XML timbrado */
   IF !EMPTY( cXmlCompleto )
      IF !EMPTY( cOutputFile )
         ::_SaveToFile( cOutputFile, cXmlCompleto )
      ELSEIF !EMPTY( ::cXmlDir )
         ::_SaveToFile( ::cXmlDir + "\stamp_" + DTOS(DATE()) + "_" + STRTRAN(TIME(), ":", "") + ".xml", cXmlCompleto )
      ENDIF
      cResponse := cXmlCompleto

      /* Generar PDF automaticamente si cPdfDir esta configurado */
      IF !EMPTY( ::cPdfDir )
         ::GeneratePdf( cXmlCompleto )
      ENDIF
   ENDIF

   RETURN cResponse

/* ====================================================================
 * Timbrado via JSON (XML en campo "data")
 * POST /cfdi33/stamp/v4  Content-Type: application/json
 * ==================================================================== */
METHOD StampJson( cJsonBody ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}

   ::_ClearError()

   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN NIL
      ENDIF
   ENDIF

   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   IF ::lUseCustomId .AND. !EMPTY( ::cCustomId )
      AADD( aHeaders, "customid: " + ::cCustomId )
   ENDIF

   IF ::lExtraPdf
      AADD( aHeaders, "extra: pdf" )
   ENDIF

   cResponse := ::_DoPost( SWSAPIEN_EP_STAMP_V4, cJsonBody, "application/json", aHeaders )

   IF cResponse == NIL
      IF Empty( ::cLastErrorMsg )
         ::_SetError( SWSAPIEN_ERROR_CURL, "Error en conexion curl" )
      ENDIF
      RETURN NIL
   ENDIF

   ::cLastResponse := cResponse

   IF ::lDebug
      _DebugLog( "[SW Sapien STAMP JSON Response]" + HB_EOL() + cResponse, "SW STAMP Json" )
   ENDIF

   RETURN cResponse

/* ====================================================================
 * Emision + Timbrado (SW firma y timbra en un solo paso)
 * POST /v4/cfdi33/issue/v1
 * ==================================================================== */
METHOD Issue( cXml ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}
   LOCAL aJson
   LOCAL xData
   LOCAL cTfd
   LOCAL cXmlCompleto

   ::_ClearError()

   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN NIL
      ENDIF
   ENDIF

   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   IF ::lUseCustomId .AND. !EMPTY( ::cCustomId )
      AADD( aHeaders, "customid: " + ::cCustomId )
   ENDIF

   IF ::lExtraPdf
      AADD( aHeaders, "extra: pdf" )
   ENDIF

   IF !EMPTY( ::cExtraEmail )
      AADD( aHeaders, "email: " + ::cExtraEmail )
   ENDIF

   cResponse := ::_DoPost( SWSAPIEN_EP_ISSUE_V4, cXml, "multipart/form-data", aHeaders )

   IF cResponse == NIL
      IF Empty( ::cLastErrorMsg )
         ::_SetError( SWSAPIEN_ERROR_CURL, "Error en conexion curl" )
      ENDIF
      RETURN NIL
   ENDIF

   ::cLastResponse := cResponse

   IF ::lDebug
      _DebugLog( "[SW Sapien ISSUE Response]" + HB_EOL() + cResponse, "SW Sapien ISSUE" )
   ENDIF

   /* Solo aceptar XML completo devuelto por SW, nunca reconstruir el TFD. */
   aJson := _ParseJson( cResponse )
   IF !HB_ISHASH( aJson )
      ::_SetError( SWSAPIEN_ERROR_NETWORK, "Respuesta de emision no es JSON valido" )
      RETURN NIL
   ENDIF

   IF HB_HGetDef( aJson, "status", "" ) != "success"
      ::_SetError( SWSAPIEN_ERROR_NETWORK, ;
         HB_HGetDef( aJson, "message", "Emision rechazada por SW" ) )
      RETURN NIL
   ENDIF

   xData := HB_HGetDef( aJson, "data", NIL )
   IF !HB_ISHASH( xData )
      ::_SetError( SWSAPIEN_ERROR_NETWORK, "Respuesta SW sin objeto data" )
      RETURN NIL
   ENDIF

   cXmlCompleto := HB_HGetDef( xData, "cfdi", "" )
   IF !HB_ISCHAR( cXmlCompleto ) .OR. ;
      AT( "<cfdi:Comprobante", cXmlCompleto ) == 0 .OR. ;
      AT( "TimbreFiscalDigital", cXmlCompleto ) == 0 .OR. ;
      AT( "NoCertificado=", cXmlCompleto ) == 0 .OR. ;
      AT( "Certificado=", cXmlCompleto ) == 0 .OR. ;
      AT( "Sello=", cXmlCompleto ) == 0
      ::_SetError( SWSAPIEN_ERROR_NETWORK, ;
         "SW no devolvio CFDI completo con sello y certificado" )
      RETURN NIL
   ENDIF

   RETURN cXmlCompleto



/* ====================================================================
 * Emision + Timbrado via JSON
 * POST /v4/cfdi33/issue/json/v1
 * ==================================================================== */
METHOD IssueJson( cJsonBody ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}

   ::_ClearError()

   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN NIL
      ENDIF
   ENDIF

   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   IF ::lUseCustomId .AND. !EMPTY( ::cCustomId )
      AADD( aHeaders, "customid: " + ::cCustomId )
   ENDIF

   IF ::lExtraPdf
      AADD( aHeaders, "extra: pdf" )
   ENDIF

   cResponse := ::_DoPost( SWSAPIEN_EP_ISSUE_V1, cJsonBody, "application/jsontoxml", aHeaders )

   IF cResponse == NIL
      IF Empty( ::cLastErrorMsg )
         ::_SetError( SWSAPIEN_ERROR_CURL, "Error en conexion curl" )
      ENDIF
      RETURN NIL
   ENDIF

   ::cLastResponse := cResponse

   IF ::lDebug
      _DebugLog( "[SW Sapien ISSUE JSON Response]" + HB_EOL() + cResponse, "SW ISSUE Json" )
   ENDIF

   RETURN cResponse

/* ====================================================================
 * Firmar XML + Timbrar en un solo paso
 *
 * 1. Firma el XML con el CSD (calcula Sello, NoCertificado, Certificado)
 * 2. Envia a SW Sapien para timbrar (Stamp)
 * 3. Retorna el XML timbrado completo
 *
 * Requiere: cPfxFile y cPfxPass configurados
 * ==================================================================== */
METHOD SignAndStamp( cXml ) CLASS TSwSapien

   LOCAL cXmlFirmado
   LOCAL cResponse

   ::_ClearError()

   /* Verificar que tengamos los datos del CSD */
   IF ::lUseCerKey
      IF EMPTY( ::cCerFile ) .OR. EMPTY( ::cKeyFile )
         ::_SetError( SWSAPIEN_ERROR_SIGN, "No se ha configurado CER+KEY (use SetCerKey)" )
         RETURN NIL
      ENDIF
   ELSE
      IF EMPTY( ::cPfxFile )
         ::_SetError( SWSAPIEN_ERROR_SIGN, "No se ha configurado cPfxFile (use SetCsd)" )
         RETURN NIL
      ENDIF
   ENDIF

   /* Paso 1: Firmar el XML */
   ? "[SW Sapien] Firmando XML con CSD..."
   IF ::lUseCerKey
      cXmlFirmado := cfdi_SignXml( cXml, ::cCerFile, ::cKeyFile, ::cPfxPass )
   ELSE
      cXmlFirmado := cfdi_SignXml( cXml, ::cPfxFile, ::cPfxPass )
   ENDIF

   IF cXmlFirmado == NIL .OR. EMPTY( cXmlFirmado )
      ::_SetError( SWSAPIEN_ERROR_SIGN, "Error al firmar el XML" )
      RETURN NIL
   ENDIF

   ? "[SW Sapien] XML firmado OK"

   /* Paso 2: Enviar a timbrar (Stamp) */
   ? "[SW Sapien] Enviando a timbrar..."
   cResponse := ::Stamp( cXmlFirmado )

   IF cResponse == NIL
      ::_SetError( SWSAPIEN_ERROR_STAMP, "Error al timbrar el XML firmado" )
      RETURN NIL
   ENDIF

   ? "[SW Sapien] XML timbrado OK"

   RETURN cResponse

/* ====================================================================
 * Generar PDF del CFDI timbrado
 *
 * cXml: XML timbrado (con TFD)
 * cPdfFile: ruta completa del archivo PDF de salida (OPCIONAL)
 *
 * Si cPdfDir esta configurado, guarda el PDF con el mismo nombre
 * que el XML pero extension .pdf
 * ==================================================================== */
METHOD GeneratePdf( cXml, cPdfFile ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}
   LOCAL cBody
   LOCAL cPdfBinary

   DEFAULT cPdfFile TO ""

   ::_ClearError()

   IF EMPTY( cXml )
      ::_SetError( SWSAPIEN_ERROR_STAMP, "XML vacio para generar PDF" )
      RETURN .F.
   ENDIF

   /* Verificar que tengamos directorio PDF o archivo destino */
   IF EMPTY( cPdfFile ) .AND. EMPTY( ::cPdfDir )
      ::_SetError( SWSAPIEN_ERROR_STAMP, "No se ha configurado cPdfDir ni cPdfFile" )
      RETURN .F.
   ENDIF

   /* Verificar token */
   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN .F.
      ENDIF
   ENDIF

   /* Preparar body JSON para el API de PDF */
   cBody := '{"xmlContent":"' + _JsonEscape(cXml) + '"}'

   /* Headers */
   AADD( aHeaders, "Content-Type: application/json" )
   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   /* Llamar al API de PDF de SW Sapien */
   cResponse := ::_DoPostDirect( SWSAPIEN_URL_PDF, cBody, aHeaders )

   IF cResponse == NIL
      ::_SetError( SWSAPIEN_ERROR_STAMP, "Error al generar PDF" )
      RETURN .F.
   ENDIF

   ::cLastResponse := cResponse

   IF ::lDebug
      _DebugLog( "[PDF Response]" + HB_EOL() + LEFT(cResponse, 1000), "PDF Debug" )
   ENDIF

   /* El API retorna JSON con pdfContent en Base64 */
   /* Decodificar y guardar */
   cPdfBinary := _ExtractPdfFromResponse( cResponse )

   IF EMPTY( cPdfBinary )
      IF ::lDebug
         _DebugLog( "[PDF ERROR] No se pudo extraer PDF. Respuesta:" + HB_EOL() + LEFT(cResponse, 1000), "PDF Debug" )
      ENDIF
      ::_SetError( SWSAPIEN_ERROR_STAMP, "No se pudo extraer el PDF" )
      RETURN .F.
   ENDIF

   /* Guardar PDF */
   IF !EMPTY( cPdfFile )
      _SavePdfToFile( cPdfFile, cPdfBinary )
      // MsgStop("[SW Sapien] PDF guardado: " + cPdfFile, "GENERARTEPDF")
   ELSEIF !EMPTY( ::cPdfDir )
      _SavePdfToFile( ::cPdfDir + "\cfdi_" + DTOS(DATE()) + "_" + STRTRAN(TIME(), ":", "") + ".pdf", cPdfBinary )
      // MsgStop( "[SW Sapien] PDF guardado en: " + ::cPdfDir, "GENERATEPDF" )
   ENDIF

   RETURN .T.

/* ====================================================================
 * Cancelacion de CFDI
 * POST /cfdi33/cancel/{RFC}/{UUID}/{motivo}
 * ==================================================================== */
METHOD Cancel( cRfcEmisor, cUuid, cMotivo, cRfcReceptor, cTotal ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}
   LOCAL cEndpoint

   DEFAULT cRfcEmisor  TO ::cRfc
   DEFAULT cMotivo     TO "02"
   DEFAULT cRfcReceptor TO ""
   DEFAULT cTotal      TO ""

   ::_ClearError()

   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN NIL
      ENDIF
   ENDIF

   /* Construir endpoint */
   cEndpoint := SWSAPIEN_EP_CANCEL + "/" + cRfcEmisor + "/" + cUuid + "/" + cMotivo

   /* Agregar receptor y total si se proporcionan (V2) */
   IF !EMPTY( cRfcReceptor ) .AND. !EMPTY( cTotal )
      cEndpoint := cEndpoint + "/" + cRfcReceptor + "/" + cTotal
   ENDIF

   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   cResponse := ::_DoPost( cEndpoint, "", "application/json", aHeaders )

   IF cResponse == NIL
      IF Empty( ::cLastErrorMsg )
         ::_SetError( SWSAPIEN_ERROR_CURL, "Error en conexion curl" )
      ENDIF
      RETURN NIL
   ENDIF

   IF ::lDebug
      _DebugLog( "[SW Sapien CANCEL Response]" + HB_EOL() + cResponse, "SW Sapien CANCEL" )
   ENDIF

   ::cLastResponse := cResponse

   RETURN cResponse

/* ====================================================================
 * Cancelacion con CSD (XML de cancelacion)
 * ==================================================================== */
METHOD CancelCsd( cXmlCancel ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}

   ::_ClearError()

   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN NIL
      ENDIF
   ENDIF

   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   cResponse := ::_DoPost( SWSAPIEN_EP_CANCEL + "/csd", cXmlCancel, "multipart/form-data", aHeaders )

   IF cResponse == NIL
      IF Empty( ::cLastErrorMsg )
         ::_SetError( SWSAPIEN_ERROR_CURL, "Error en conexion curl" )
      ENDIF
      RETURN NIL
   ENDIF

   ::cLastResponse := cResponse

   RETURN cResponse

/* ====================================================================
 * Cancelacion con PFX (XML de cancelacion)
 * ==================================================================== */
METHOD CancelPfx( cXmlCancel ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}

   ::_ClearError()

   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN NIL
      ENDIF
   ENDIF

   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   cResponse := ::_DoPost( SWSAPIEN_EP_CANCEL + "/pfx", cXmlCancel, "multipart/form-data", aHeaders )

   IF cResponse == NIL
      IF Empty( ::cLastErrorMsg )
         ::_SetError( SWSAPIEN_ERROR_CURL, "Error en conexion curl" )
      ENDIF
      RETURN NIL
   ENDIF

   ::cLastResponse := cResponse

   RETURN cResponse

/* ====================================================================
 * Cancelacion con CSD en JSON (SDK oficial de SW: /cfdi33/cancel/csd)
 * Campos: uuid, password, rfc, motivo, foliosustitucion, b64Cer, b64Key.
 * foliosustitucion solo lleva valor con motivo 01.
 * ==================================================================== */
METHOD CancelCsdB64( cUuid, cRfc, cB64Cer, cB64Key, cPass, cMotivo, cFolioSust ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}
   LOCAL hBody := { => }

   ::_ClearError()

   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN NIL
      ENDIF
   ENDIF

   hBody[ "uuid" ]             := cUuid
   hBody[ "password" ]         := cPass
   hBody[ "rfc" ]              := cRfc
   hBody[ "motivo" ]           := cMotivo
   hBody[ "foliosustitucion" ] := IIF( cMotivo == "01" .AND. HB_ISCHAR( cFolioSust ), cFolioSust, "" )
   hBody[ "b64Cer" ]           := cB64Cer
   hBody[ "b64Key" ]           := cB64Key

   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   cResponse := ::_DoPost( SWSAPIEN_EP_CANCEL + "/csd", hb_jsonEncode( hBody ), "application/json", aHeaders )

   IF cResponse == NIL
      IF Empty( ::cLastErrorMsg )
         ::_SetError( SWSAPIEN_ERROR_CANCEL, "Error en conexion curl" )
      ENDIF
      RETURN NIL
   ENDIF

   ::cLastResponse := cResponse

   RETURN cResponse

/* ====================================================================
 * Consulta de estatus del CFDI (SOAP ConsultaCFDIService, sin token).
 * cUrlServicio: produccion = SAT; pruebas = servicio que emula SW.
 * Regresa el XML de respuesta (Estado, EsCancelable, EstatusCancelacion).
 * ==================================================================== */
METHOD StatusCfdi( cRe, cRr, cTt, cId, cFe, cUrlServicio ) CLASS TSwSapien

   LOCAL cExpresion, cSoap, cResponse
   LOCAL aHeaders := {}

   ::_ClearError()

   cExpresion := "?re=" + _SwXmlEsc( cRe ) + "&rr=" + _SwXmlEsc( cRr ) + ;
                 "&tt=" + cTt + "&id=" + cId + ;
                 IIF( HB_ISCHAR( cFe ) .AND. !Empty( cFe ), "&fe=" + cFe, "" )

   cSoap := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" ' + ;
            'xmlns:tem="http://tempuri.org/"><soapenv:Header/><soapenv:Body>' + ;
            '<tem:Consulta><tem:expresionImpresa><![CDATA[' + cExpresion + ']]>' + ;
            '</tem:expresionImpresa></tem:Consulta></soapenv:Body></soapenv:Envelope>'

   AADD( aHeaders, "Content-Type: text/xml; charset=utf-8" )
   AADD( aHeaders, 'SOAPAction: "http://tempuri.org/IConsultaCFDIService/Consulta"' )

   cResponse := ::_DoPostDirect( cUrlServicio, cSoap, aHeaders )

   IF HB_ISCHAR( cResponse )
      ::cLastResponse := cResponse
   ENDIF

   RETURN cResponse

/* ====================================================================
 * Validacion de CFDI
 * POST /validate/cfdi
 * ==================================================================== */
METHOD Validate( cUuid, cRfcEmisor, cRfcReceptor, cTotal ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}
   LOCAL cBody

   DEFAULT cRfcEmisor  TO ::cRfc
   DEFAULT cRfcReceptor TO ""
   DEFAULT cTotal      TO ""

   ::_ClearError()

   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN NIL
      ENDIF
   ENDIF

   cBody := '{"id":"' + cUuid + '","issuer":"' + cRfcEmisor + '","receiver":"' + cRfcReceptor + '","total":"' + cTotal + '"}'

   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   cResponse := ::_DoPost( SWSAPIEN_EP_VALIDATE, cBody, "application/json", aHeaders )

   IF cResponse == NIL
      ::_SetError( SWSAPIEN_ERROR_VALIDATE, "Error en validacion" )
      RETURN NIL
   ENDIF

   IF ::lDebug
      _DebugLog( "[SW Sapien VALIDATE Response]" + HB_EOL() + cResponse, "SW Sapien VALIDATE" )
   ENDIF

   ::cLastResponse := cResponse

   RETURN cResponse

/* ====================================================================
 * Consulta de solicitudes pendientes de aceptacion/rechazo
 * ==================================================================== */
METHOD GetPending( cRfc ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}

   DEFAULT cRfc TO ::cRfc

   ::_ClearError()

   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN NIL
      ENDIF
   ENDIF

   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   cResponse := ::_DoGet( SWSAPIEN_EP_PENDINGS + "/" + cRfc, aHeaders )

   IF cResponse == NIL
      ::_SetError( SWSAPIEN_ERROR_NETWORK, "Error en consulta de pendientes" )
      RETURN NIL
   ENDIF

   ::cLastResponse := cResponse

   RETURN cResponse

/* ====================================================================
 * Consulta de certificados
 * ==================================================================== */
METHOD GetCertificates( cRfc ) CLASS TSwSapien

   LOCAL cResponse
   LOCAL aHeaders := {}

   DEFAULT cRfc TO ::cRfc

   ::_ClearError()

   IF !::IsTokenValid()
      IF !::Authenticate()
         RETURN NIL
      ENDIF
   ENDIF

   AADD( aHeaders, "Authorization: bearer " + ::cToken )

   IF EMPTY( cRfc )
      cResponse := ::_DoGet( SWSAPIEN_EP_CERTIFICATES, aHeaders )
   ELSE
      cResponse := ::_DoGet( SWSAPIEN_EP_CERTIFICATES + "/rfc/" + cRfc, aHeaders )
   ENDIF

   IF cResponse == NIL
      ::_SetError( SWSAPIEN_ERROR_NETWORK, "Error en consulta de certificados" )
      RETURN NIL
   ENDIF

   ::cLastResponse := cResponse

   RETURN cResponse

/* ====================================================================
 * Verificar si la ultima respuesta fue exitosa
 *
 * Soporta:
 * - JSON con "status":"success" (Issue endpoint)
 * - XML con TimbreFiscalDigital (Stamp endpoint)
 * ==================================================================== */
METHOD ResponseOk() CLASS TSwSapien

   LOCAL aJson
   LOCAL cStatus

   IF EMPTY( ::cLastResponse )
      RETURN .F.
   ENDIF

   /* Caso 1: Respuesta JSON (Issue endpoint) */
   aJson := _ParseJson( ::cLastResponse )
   IF HB_ISHASH( aJson ) .AND. HB_HHASKEY( aJson, "status" )
      cStatus := HB_HGET( aJson, "status" )
      IF UPPER( ALLTRIM( cStatus ) ) == "SUCCESS"
         RETURN .T.
      ENDIF
   ENDIF

   /* Caso 2: Respuesta XML con TFD (Stamp endpoint) */
   IF AT( "TimbreFiscalDigital", ::cLastResponse ) > 0
      RETURN .T.
   ENDIF

   /* Caso 3: XML completo con Complemento */
   IF AT( "<cfdi:Complemento>", ::cLastResponse ) > 0 .AND. ;
      AT( "tfd:TimbreFiscalDigital", ::cLastResponse ) > 0
      RETURN .T.
   ENDIF

   RETURN .F.

/* ====================================================================
 * Obtener codigo de respuesta HTTP
 * ==================================================================== */
METHOD GetResponseCode() CLASS TSwSapien

   LOCAL nCode := 0
   LOCAL aJson
   LOCAL cStatus := ""

   IF !EMPTY( ::cLastResponse )
      aJson := _ParseJson( ::cLastResponse )
      IF HB_ISHASH( aJson ) .AND. HB_HHASKEY( aJson, "status" )
         cStatus := HB_HGET( aJson, "status" )
         IF UPPER( ALLTRIM( cStatus ) ) == "SUCCESS"
            nCode := 200
         ELSE
            nCode := 400
         ENDIF
      ENDIF
   ENDIF

   RETURN nCode

/* ====================================================================
 * Accessors
 * ==================================================================== */
METHOD GetMessage() CLASS TSwSapien
   RETURN ::cLastResponse

METHOD GetLastError() CLASS TSwSapien
   RETURN ::nLastError

METHOD GetErrorMsg() CLASS TSwSapien
   RETURN ::cLastErrorMsg

/* ====================================================================
 * Obtener TFD (TimbreFiscalDigital) de la ultima respuesta
 *
 * Soporta:
 * - JSON con data.tfd (Issue endpoint)
 * - XML con tfd:TimbreFiscalDigital (Stamp endpoint)
 * ==================================================================== */
METHOD GetTfd() CLASS TSwSapien

   LOCAL aJson
   LOCAL xData
   LOCAL nInicio
   LOCAL nFin

   IF EMPTY( ::cLastResponse )
      RETURN ""
   ENDIF

   /* Caso 1: Respuesta JSON (Issue) */
   aJson := _ParseJson( ::cLastResponse )
   IF HB_ISHASH( aJson ) .AND. HB_HHASKEY( aJson, "data" )
      xData := HB_HGET( aJson, "data" )
      IF HB_ISHASH( xData ) .AND. HB_HHASKEY( xData, "tfd" )
         RETURN HB_HGET( xData, "tfd" )
      ENDIF
   ENDIF

   /* Caso 2: Respuesta XML (Stamp) - extraer tfd:TimbreFiscalDigital */
   nInicio := AT( "tfd:TimbreFiscalDigital", ::cLastResponse )
   IF nInicio > 0
      /* Buscar el inicio del tag (<) antes de tfd:TimbreFiscalDigital */
      nInicio := RAT( "<", LEFT( ::cLastResponse, nInicio ) )
      /* Buscar el cierre del tag /> o </tfd:TimbreFiscalDigital> */
      nFin := AT( "/>", SUBSTR( ::cLastResponse, nInicio ) )
      IF nFin > 0
         RETURN SUBSTR( ::cLastResponse, nInicio, nFin + 1 )
      ENDIF
      /* Intentar con cierre de tag normal */
      nFin := AT( "</tfd:TimbreFiscalDigital>", ::cLastResponse )
      IF nFin > 0
         RETURN SUBSTR( ::cLastResponse, nInicio, nFin + LEN("</tfd:TimbreFiscalDigital>") - nInicio )
      ENDIF
   ENDIF

   RETURN ""

/* ====================================================================
 * Obtener UUID del CFDI timbrado
 *
 * Busca en TFD y en la respuesta completa (XML o JSON)
 * ==================================================================== */
METHOD GetUuid() CLASS TSwSapien

   LOCAL cSearch
   LOCAL nPosInicio
   LOCAL nPosFin
   LOCAL cUuid
   LOCAL aJson
   LOCAL xData

   IF EMPTY( ::cLastResponse )
      RETURN ""
   ENDIF

   /* Caso 1: v4 retorna JSON con data.uuid */
   aJson := _ParseJson( ::cLastResponse )
   IF HB_ISHASH( aJson ) .AND. HB_HHASKEY( aJson, "data" )
      xData := HB_HGET( aJson, "data" )
      IF HB_ISHASH( xData ) .AND. HB_HHASKEY( xData, "uuid" )
         RETURN HB_HGET( xData, "uuid" )
      ENDIF
   ENDIF

   /* Caso 2: Buscar UUID="..." en toda la respuesta (XML) */
   cSearch := ::cLastResponse

   nPosInicio := AT( 'UUID="', cSearch )
   IF nPosInicio > 0
      nPosInicio := nPosInicio + 6
      nPosFin := AT( '"', SUBSTR( cSearch, nPosInicio ) )
      IF nPosFin > 0
         cUuid := LEFT( SUBSTR( cSearch, nPosInicio ), nPosFin - 1 )
         RETURN cUuid
      ENDIF
   ENDIF

   /* Intentar con comillas simples UUID='...' */
   nPosInicio := AT( "UUID='", cSearch )
   IF nPosInicio > 0
      nPosInicio := nPosInicio + 6
      nPosFin := AT( "'", SUBSTR( cSearch, nPosInicio ) )
      IF nPosFin > 0
         cUuid := LEFT( SUBSTR( cSearch, nPosInicio ), nPosFin - 1 )
         RETURN cUuid
      ENDIF
   ENDIF

   RETURN ""

/* ====================================================================
 * Obtener sello CFD del complemento de timbre
 * ==================================================================== */
METHOD GetSelloCfdi() CLASS TSwSapien
   RETURN ::_GetDataField( "selloCFDI" )

/* ====================================================================
 * Obtener sello SAT del complemento de timbre
 * ==================================================================== */
METHOD GetSelloSat() CLASS TSwSapien
   RETURN ::_GetDataField( "selloSAT" )

/* ====================================================================
 * Obtener cadena original SAT
 * ==================================================================== */
METHOD GetCadenaOriginalSat() CLASS TSwSapien
   RETURN ::_GetDataField( "cadenaOriginalSAT" )

/* ====================================================================
 * Obtener cadena original (alias corto)
 * ==================================================================== */
METHOD GetCadenaOriginal() CLASS TSwSapien
   RETURN ::GetCadenaOriginalSat()

/* ====================================================================
 * Obtener cadena original primaria del CFDI
 * La cadena original primaria se forma con los valores del XML
 * separados por | segun las reglas del Anexo 20 del SAT
 *
 * cXml: XML del CFDI timbrado
 * Retorna: ||Val1|Val2|Val3|...|
 * ==================================================================== */
METHOD GetCadenaOriginalPrimaria() CLASS TSwSapien

   LOCAL cCadena := ""

   IF EMPTY( ::cLastResponse )
      RETURN ""
   ENDIF

   cCadena := _CadenaOriginal40( ::cLastResponse )

   RETURN cCadena

/* ====================================================================
 * Obtener fecha de timbrado
 * ==================================================================== */
METHOD GetFechaTimbrado() CLASS TSwSapien
   RETURN ::_GetDataField( "fechaTimbrado" )

/* ====================================================================
 * Obtener numero de certificado SAT
 * ==================================================================== */
METHOD GetNoCertificadoSat() CLASS TSwSapien
   RETURN ::_GetDataField( "noCertificadoSAT" )

/* ====================================================================
 * Extraer RFC del Emisor del XML timbrado
 * ==================================================================== */
METHOD GetRfcReceptor() CLASS TSwSapien
   RETURN _XmlAttr( ::cLastResponse, "Emisor", "Rfc" )

/* ====================================================================
 * Extraer Fecha del XML timbrado
 * ==================================================================== */
METHOD GetFechaFactura() CLASS TSwSapien
   RETURN _XmlAttr( ::cLastResponse, "Comprobante", "Fecha" )

/* ====================================================================
 * Extraer Fecha del XML timbrado
 * ==================================================================== */
METHOD GetFolioFactura() CLASS TSwSapien
   RETURN _XmlAttr( ::cLastResponse, "Comprobante", "Folio" )

/* ====================================================================
 * Metodo interno: extraer campo de data
 * ==================================================================== */
METHOD _GetDataField( cFieldName ) CLASS TSwSapien

   LOCAL aJson
   LOCAL xData

   IF EMPTY( ::cLastResponse )
      RETURN ""
   ENDIF

   aJson := _ParseJson( ::cLastResponse )
   IF HB_ISHASH( aJson ) .AND. HB_HHASKEY( aJson, "data" )
      xData := HB_HGET( aJson, "data" )
      IF HB_ISHASH( xData ) .AND. HB_HHASKEY( xData, cFieldName )
         RETURN HB_HGET( xData, cFieldName )
      ENDIF
   ENDIF

   RETURN ""

/* ====================================================================
 * Metodos internos
 * ==================================================================== */

METHOD _BuildUrl( cEndpoint ) CLASS TSwSapien

   LOCAL cUrl := ::cUrl

   IF RIGHT( cUrl, 1 ) == "/"
      cUrl := LEFT( cUrl, LEN( cUrl ) - 1 )
   ENDIF

   IF LEFT( cEndpoint, 1 ) != "/"
      cEndpoint := "/" + cEndpoint
   ENDIF

   RETURN cUrl + cEndpoint

METHOD _SetError( nCode, cMsg ) CLASS TSwSapien

   ::nLastError    := nCode
   ::cLastErrorMsg := cMsg

   /* NO mostrar dialogos aqui - solo guardar el error */
   /* El usuario debe verificar ResponseOk() o cLastErrorMsg despues */

   RETURN NIL

METHOD _ClearError() CLASS TSwSapien

   ::nLastError    := 0
   ::cLastErrorMsg := ""

   RETURN NIL

METHOD _SaveToFile( cFilename, cContent ) CLASS TSwSapien

   LOCAL nHandle
   LOCAL lDir

   /* Crear directorio si no existe */
   lDir := DIRECTORY( cFilename )

   nHandle := FCREATE( cFilename, FC_NORMAL )

   IF nHandle == -1
      IF ::lDebug
         _DebugLog( "[SW Sapien] Error creando archivo: " + cFilename, "SW Sapien SetError" )
      ENDIF
      RETURN .F.
   ENDIF

   FWRITE( nHandle, cContent )
   FCLOSE( nHandle )

   RETURN .T.

/* ====================================================================
 * POST generico usando libcurl
 * ==================================================================== */
METHOD _DoPost( cEndpoint, cBody, cContentType, aHeaders ) CLASS TSwSapien

   LOCAL cUrl := ::_BuildUrl( cEndpoint )
   LOCAL cPayload := cBody
   LOCAL cBoundary
   LOCAL cCRLF := Chr( 13 ) + Chr( 10 )
   LOCAL aPostHeaders := AClone( aHeaders )
   LOCAL cResponse

   ::cLastResponse := ""

   IF Upper( AllTrim( cContentType ) ) == "MULTIPART/FORM-DATA"
      cBoundary := "----SWXailer" + StrTran( Time(), ":", "" )
      cPayload := "--" + cBoundary + cCRLF + ;
                  'Content-Disposition: form-data; name="xml"; filename="cfdi.xml"' + cCRLF + ;
                  "Content-Type: application/xml; charset=UTF-8" + cCRLF + cCRLF + ;
                  cBody + cCRLF + "--" + cBoundary + "--" + cCRLF
      cContentType := "multipart/form-data; boundary=" + cBoundary
   ENDIF

   AAdd( aPostHeaders, "Content-Type: " + cContentType )

   /* Enviar bytes UTF-8 originales. WinHttpRequest:Send() con cadena
      COM puede transformar los bytes de caracteres como la enie. */
   cResponse := ::_DoPostDirect( cUrl, cPayload, aPostHeaders )

   IF HB_ISCHAR( cResponse )
      ::cLastResponse := cResponse
   ENDIF

   RETURN cResponse

/* ====================================================================
 * Certificados de confianza para libcurl en Windows.
 * El paquete ca-bundle.pem se distribuye junto al ejecutable.
 * Nunca se deshabilita la validacion TLS para solucionar CURL 60.
 * ==================================================================== */
METHOD _ConfigurarTLS( pCurl ) CLASS TSwSapien

   LOCAL cRutaCA := AllTrim( ::cCaBundle )

   IF Empty( cRutaCA )
      cRutaCA := hb_FNameDir( hb_ProgName() ) + "ca-bundle.pem"
   ENDIF

   IF ! File( cRutaCA )
      ::_SetError( SWSAPIEN_ERROR_CURL, ;
         "No se encontro el certificado CA: " + cRutaCA + ;
         ". Copie ca-bundle.pem junto al ejecutable." )
      RETURN .F.
   ENDIF

   curl_easy_setopt( pCurl, HB_CURLOPT_CAINFO, cRutaCA )

   RETURN .T.

METHOD _DoGet( cEndpoint, aHeaders ) CLASS TSwSapien

   LOCAL cUrl
   LOCAL pCurl
   LOCAL nRC
   LOCAL cResponse := ""
   LOCAL nRespCode := 0

   cUrl := ::_BuildUrl( cEndpoint )

   curl_global_init()

   pCurl := curl_easy_init()

   IF pCurl == NIL
      ::_SetError( SWSAPIEN_ERROR_CURL, "No se pudo inicializar curl" )
      RETURN NIL
   ENDIF

   curl_easy_setopt( pCurl, HB_CURLOPT_URL, cUrl )
   curl_easy_setopt( pCurl, HB_CURLOPT_HTTPGET, .T. )
   curl_easy_setopt( pCurl, HB_CURLOPT_TIMEOUT, ::nTimeout )
   curl_easy_setopt( pCurl, HB_CURLOPT_CONNECTTIMEOUT, 15 )
   curl_easy_setopt( pCurl, HB_CURLOPT_SSL_VERIFYPEER, ::lSslVerify )
   curl_easy_setopt( pCurl, HB_CURLOPT_SSL_VERIFYHOST, IIF( ::lSslVerify, 2, 0 ) )

   IF ! ::_ConfigurarTLS( pCurl )
      curl_easy_cleanup( pCurl )
      RETURN NIL
   ENDIF
   curl_easy_setopt( pCurl, HB_CURLOPT_FOLLOWLOCATION, .T. )
   curl_easy_setopt( pCurl, HB_CURLOPT_DL_BUFF_SETUP, "" )

   IF LEN( aHeaders ) > 0
      curl_easy_setopt( pCurl, HB_CURLOPT_HTTPHEADER, aHeaders )
   ENDIF

   nRC := curl_easy_perform( pCurl )

   IF nRC != HB_CURLE_OK
      ::_SetError( SWSAPIEN_ERROR_CURL, ;
         "Error curl [" + ALLTRIM(STR(nRC)) + "]: " + ;
         curl_easy_strerror( nRC ) )
      curl_easy_cleanup( pCurl )
      RETURN NIL
   ENDIF

   cResponse := curl_easy_dl_buff_get( pCurl )
   nRespCode := curl_easy_getinfo( pCurl, HB_CURLINFO_RESPONSE_CODE )

   /* Cleanup solo el handle easy */
   curl_easy_cleanup( pCurl )

   IF nRespCode >= 400
      ::_SetError( SWSAPIEN_ERROR_NETWORK, ;
         "HTTP Error " + ALLTRIM(STR(nRespCode)) )
   ENDIF

   RETURN cResponse

/* ====================================================================
 * Funciones auxiliares (no OOP)
 * ==================================================================== */

/*
 * Crear una nueva instancia del cliente
 */
FUNCTION swsapien_New( cUser, cPass, cRfc, lTest, lDebug )

   LOCAL oClient

   DEFAULT lTest  TO .T.
   DEFAULT lDebug TO .F.

   oClient := TSwSapien():New( cUser, cPass, cRfc, lTest, lDebug )

   RETURN oClient

/*
 * Destruir instancia
 */
FUNCTION swsapien_Destroy( oClient )

   IF oClient != NIL
      oClient:Destroy()
   ENDIF

   RETURN NIL

/*
 * Autenticar
 */
FUNCTION swsapien_Authenticate( oClient )

   IF oClient == NIL
      RETURN .F.
   ENDIF

   RETURN oClient:Authenticate()

/*
 * Timbrar XML
 */
FUNCTION swsapien_Stamp( oClient, cXml, cExtraHeader )

   IF oClient == NIL
      RETURN NIL
   ENDIF

   RETURN oClient:Stamp( cXml, cExtraHeader )

/*
 * Timbrar via JSON
 */
FUNCTION swsapien_StampJson( oClient, cJsonBody )

   IF oClient == NIL
      RETURN NIL
   ENDIF

   RETURN oClient:StampJson( cJsonBody )

/*
 * Emision + Timbrado
 */
FUNCTION swsapien_Issue( oClient, cXml )

   IF oClient == NIL
      RETURN NIL
   ENDIF

   RETURN oClient:Issue( cXml )

/*
 * Emision + Timbrado via JSON
 */
FUNCTION swsapien_IssueJson( oClient, cJsonBody )

   IF oClient == NIL
      RETURN NIL
   ENDIF

   RETURN oClient:IssueJson( cJsonBody )

/*
 * Cancelar CFDI
 */
FUNCTION swsapien_Cancel( oClient, cRfcEmisor, cUuid, cMotivo, cRfcReceptor, cTotal )

   IF oClient == NIL
      RETURN NIL
   ENDIF

   RETURN oClient:Cancel( cRfcEmisor, cUuid, cMotivo, cRfcReceptor, cTotal )

/*
 * Cancelar con CSD
 */
FUNCTION swsapien_CancelCsd( oClient, cXmlCancel )

   IF oClient == NIL
      RETURN NIL
   ENDIF

   RETURN oClient:CancelCsd( cXmlCancel )

/*
 * Cancelar con PFX
 */
FUNCTION swsapien_CancelPfx( oClient, cXmlCancel )

   IF oClient == NIL
      RETURN NIL
   ENDIF

   RETURN oClient:CancelPfx( cXmlCancel )

/*
 * Configurar CSD (PFX)
 */
FUNCTION swsapien_SetCsd( oClient, cPfxFile, cPfxPass )

   IF oClient == NIL
      RETURN .F.
   ENDIF

   RETURN oClient:SetCsd( cPfxFile, cPfxPass )

/*
 * Configurar CSD (CER+KEY)
 */
FUNCTION swsapien_SetCerKey( oClient, cCerFile, cKeyFile, cKeyPass )

   IF oClient == NIL
      RETURN .F.
   ENDIF

   RETURN oClient:SetCerKey( cCerFile, cKeyFile, cKeyPass )

/*
 * Firmar + Timbrar en un solo paso
 */
FUNCTION swsapien_SignAndStamp( oClient, cXml )

   IF oClient == NIL
      RETURN NIL
   ENDIF

   RETURN oClient:SignAndStamp( cXml )

/*
 * Generar PDF
 */
FUNCTION swsapien_GeneratePdf( oClient, cXml, cPdfFile )

   IF oClient == NIL
      RETURN .F.
   ENDIF

   RETURN oClient:GeneratePdf( cXml, cPdfFile )

/*
 * Validar CFDI
 */
FUNCTION swsapien_Validate( oClient, cUuid, cRfcEmisor, cRfcReceptor, cTotal )

   IF oClient == NIL
      RETURN NIL
   ENDIF

   RETURN oClient:Validate( cUuid, cRfcEmisor, cRfcReceptor, cTotal )

/*
 * Consultar pendientes
 */
FUNCTION swsapien_GetPending( oClient, cRfc )

   IF oClient == NIL
      RETURN NIL
   ENDIF

   RETURN oClient:GetPending( cRfc )

/*
 * Consultar certificados
 */
FUNCTION swsapien_GetCertificates( oClient, cRfc )

   IF oClient == NIL
      RETURN NIL
   ENDIF

   RETURN oClient:GetCertificates( cRfc )

/*
 * Verificar si respuesta es OK
 */
FUNCTION swsapien_ResponseOk( oClient )

   IF oClient == NIL
      RETURN .F.
   ENDIF

   RETURN oClient:ResponseOk()

/*
 * Obtener codigo de respuesta
 */
FUNCTION swsapien_GetResponseCode( oClient )

   IF oClient == NIL
      RETURN 0
   ENDIF

   RETURN oClient:GetResponseCode()

/*
 * Obtener ultimo mensaje
 */
FUNCTION swsapien_GetMessage( oClient )

   IF oClient == NIL
      RETURN ""
   ENDIF

   RETURN oClient:cLastResponse

/*
 * Obtener sello CFD
 */
FUNCTION swsapien_GetSelloCfdi( oClient )
   IF oClient == NIL
      RETURN ""
   ENDIF
   RETURN oClient:GetSelloCfdi()

/*
 * Obtener sello SAT
 */
FUNCTION swsapien_GetSelloSat( oClient )
   IF oClient == NIL
      RETURN ""
   ENDIF
   RETURN oClient:GetSelloSat()

/*
 * Obtener cadena original SAT
 */
FUNCTION swsapien_GetCadenaOriginalSat( oClient )
   IF oClient == NIL
      RETURN ""
   ENDIF
   RETURN oClient:GetCadenaOriginalSat()

/*
 * Obtener cadena original (alias corto)
 */
FUNCTION swsapien_GetCadenaOriginal( oClient )
   IF oClient == NIL
      RETURN ""
   ENDIF
   RETURN oClient:GetCadenaOriginal()

/*
 * Obtener cadena original primaria del CFDI
 */
FUNCTION swsapien_GetCadenaOriginalPrimaria( oClient )

   IF oClient == NIL
      RETURN ""
   ENDIF

   RETURN oClient:GetCadenaOriginalPrimaria()

/*
 * Obtener fecha de timbrado
 */
FUNCTION swsapien_GetFechaTimbrado( oClient )
   IF oClient == NIL
      RETURN ""
   ENDIF
   RETURN oClient:GetFechaTimbrado()

/*
 * Obtener numero de certificado SAT
 */
FUNCTION swsapien_GetNoCertificadoSat( oClient )
   IF oClient == NIL
      RETURN ""
   ENDIF
   RETURN oClient:GetNoCertificadoSat()

/*
 * Extraer RFC del Emisor
 */
FUNCTION swsapien_XmlRfc( oClient )
   IF oClient == NIL
      RETURN ""
   ENDIF
   RETURN oClient:XmlRfc()

/*
 * Extraer Fecha del XML
 */
FUNCTION swsapien_XmlFecha( oClient )
   IF oClient == NIL
      RETURN ""
   ENDIF
   RETURN oClient:XmlFecha()

/* ====================================================================
 * Funcion de debug que NO bloquea la UI
 * Escribe en consola en vez de mostrar dialogo modal
 * ==================================================================== */
STATIC FUNCTION _DebugLog( cMsg )
   ? cMsg
   RETURN NIL

/* ====================================================================
 * Parser JSON basico para Harbour
 * Soporta objetos {} y arrays [] con strings, numeros y booleanos
 * ==================================================================== */
STATIC FUNCTION _ParseJson( cJson )

   LOCAL aStack := {}
   LOCAL nPos := 1
   LOCAL nLen := LEN( cJson )
   LOCAL cChar
   LOCAL cToken
   LOCAL xValue
   LOCAL lInString := .F.
   LOCAL lEscape := .F.
   LOCAL nNumStart
   LOCAL cKey
   LOCAL aArray
   LOCAL hHash
   LOCAL lExpectKey := .F.
   LOCAL lExpectValue := .F.
   LOCAL lExpectComma := .F.
   LOCAL lInArray := .F.
   LOCAL nArrayStart

   IF EMPTY( cJson )
      RETURN NIL
   ENDIF

   /* Quitar espacios iniciales */
   cJson := ALLTRIM( cJson )

   /* Caso simple: string vacio */
   IF cJson == '""' .OR. cJson == "''"
      RETURN ""
   ENDIF

   /* Intentar parsear con hb_jsonDecode si esta disponible */
   BEGIN SEQUENCE
      xValue := HB_JSONDECODE( cJson )
   RECOVER
      xValue := NIL
   END SEQUENCE

   RETURN xValue

/* ====================================================================
 * Extraer XML CFDI directamente del string JSON
 *
 * Busca "cfdi":" en la respuesta y extrae hasta encontrar
 * el cierre </cfdi:Comprobante> (mas confiable que buscar "," )
 * ==================================================================== */
STATIC FUNCTION _ExtractCfdiFromJson( cJson )

   LOCAL cXml := ""
   LOCAL nInicio
   LOCAL nFin
   LOCAL cBusqueda

   IF EMPTY( cJson )
      RETURN ""
   ENDIF

   /* Buscar "cfdi":" en la respuesta */
   cBusqueda := '"cfdi":"'
   nInicio := AT( cBusqueda, cJson )

   IF nInicio > 0
      nInicio := nInicio + LEN( cBusqueda )

      /* Buscar el cierre del CFDI: </cfdi:Comprobante> */
      nFin := AT( '</cfdi:Comprobante>', SUBSTR( cJson, nInicio ) )

      IF nFin > 0
         cXml := SUBSTR( cJson, nInicio, nFin + LEN( '</cfdi:Comprobante>' ) - 1 )

         /* Decodificar caracteres escape JSON */
         cXml := _JsonUnescape( cXml )
      ELSE
         /* Fallback: buscar cierre de JSON ", o "} */
         nFin := AT( '","', SUBSTR( cJson, nInicio ) )
         IF nFin == 0
            nFin := AT( '"}', SUBSTR( cJson, nInicio ) )
         ENDIF
         IF nFin > 0
            cXml := SUBSTR( cJson, nInicio, nFin - 1 )
            cXml := _JsonUnescape( cXml )
         ENDIF
      ENDIF
   ENDIF

   RETURN cXml

/* ====================================================================
 * Decodificar caracteres escape de JSON
 * Convierte \" a ", \/ a /, \n a newline, etc.
 *
 * IMPORTANTE: En Harbour, CHR(92) = backslash (\)
 *             CHR(34) = comilla doble (")
 * ==================================================================== */
STATIC FUNCTION _JsonUnescape( cText )

   LOCAL cResult := cText
   LOCAL cBackslash := CHR(92)  /* \ */
   LOCAL cQuote := CHR(34)      /* " */

   /* \" -> " (comilla doble) */
   cResult := STRTRAN( cResult, cBackslash + cQuote, cQuote )

   /* \/ -> / (slash) */
   cResult := STRTRAN( cResult, cBackslash + "/", "/" )

   /* \n -> salto de linea */
   cResult := STRTRAN( cResult, cBackslash + "n", CHR(10) )

   /* \r -> retorno de carro */
   cResult := STRTRAN( cResult, cBackslash + "r", CHR(13) )

   /* \t -> tabulador */
   cResult := STRTRAN( cResult, cBackslash + "t", CHR(9) )

   /* \\ -> \ (backslash literal) - hacerlo al final */
   cResult := STRTRAN( cResult, cBackslash + cBackslash, cBackslash )

   RETURN cResult

/* ====================================================================
 * Escapar string para JSON (inverso de _JsonUnescape)
 * ==================================================================== */
STATIC FUNCTION _JsonEscape( cText )

   LOCAL cResult := cText
   LOCAL cBackslash := CHR(92)
   LOCAL cQuote := CHR(34)

   /* Primero escapar backslashes */
   cResult := STRTRAN( cResult, cBackslash, cBackslash + cBackslash )

   /* Luego escapar comillas */
   cResult := STRTRAN( cResult, cQuote, cBackslash + cQuote )

   /* Saltos de linea */
   cResult := STRTRAN( cResult, CHR(10), cBackslash + "n" )
   cResult := STRTRAN( cResult, CHR(13), cBackslash + "r" )
   cResult := STRTRAN( cResult, CHR(9), cBackslash + "t" )

   RETURN cResult

/* ====================================================================
 * POST directo a una URL (para endpoints fuera de services.sw.com.mx)
 * ==================================================================== */
METHOD _DoPostDirect( cUrl, cBody, aHeaders ) CLASS TSwSapien

   LOCAL pCurl
   LOCAL nRC
   LOCAL cResponse := ""
   LOCAL cHeader := ""
   LOCAL nRespCode := 0
   LOCAL nInicio, nSegundos

   curl_global_init()

   pCurl := curl_easy_init()

   IF pCurl == NIL
      ::_SetError( SWSAPIEN_ERROR_CURL, "No se pudo inicializar curl" )
      RETURN NIL
   ENDIF

   curl_easy_setopt( pCurl, HB_CURLOPT_URL, cUrl )
   curl_easy_setopt( pCurl, HB_CURLOPT_POST, .T. )
   curl_easy_setopt( pCurl, HB_CURLOPT_TIMEOUT, ::nTimeout )
   curl_easy_setopt( pCurl, HB_CURLOPT_CONNECTTIMEOUT, 15 )
   curl_easy_setopt( pCurl, HB_CURLOPT_SSL_VERIFYPEER, ::lSslVerify )
   curl_easy_setopt( pCurl, HB_CURLOPT_SSL_VERIFYHOST, IIF( ::lSslVerify, 2, 0 ) )

   IF ! ::_ConfigurarTLS( pCurl )
      curl_easy_cleanup( pCurl )
      RETURN NIL
   ENDIF

   IF LEN( aHeaders ) > 0
      curl_easy_setopt( pCurl, HB_CURLOPT_HTTPHEADER, aHeaders )
   ENDIF

   curl_easy_setopt( pCurl, HB_CURLOPT_POSTFIELDSIZE, LEN(cBody) )
   curl_easy_setopt( pCurl, HB_CURLOPT_COPYPOSTFIELDS, cBody )
   curl_easy_setopt( pCurl, HB_CURLOPT_DL_BUFF_SETUP, "" )

   nInicio := hb_MilliSeconds()
   nRC := curl_easy_perform( pCurl )
   nSegundos := ( hb_MilliSeconds() - nInicio ) / 1000

   IF nRC != HB_CURLE_OK
      _SwLog( cUrl, aHeaders, cBody, nRC, curl_easy_strerror( nRC ), ;
              curl_easy_getinfo( pCurl, HB_CURLINFO_RESPONSE_CODE ), NIL, nSegundos )
      ::_SetError( SWSAPIEN_ERROR_CURL, ;
         "Error CURL [" + AllTrim( Str( nRC ) ) + "]: " + ;
         curl_easy_strerror( nRC ) )
      curl_easy_cleanup( pCurl )
      RETURN NIL
   ENDIF

   cResponse := curl_easy_dl_buff_get( pCurl )
   nRespCode := curl_easy_getinfo( pCurl, HB_CURLINFO_RESPONSE_CODE )

   _SwLog( cUrl, aHeaders, cBody, nRC, "", nRespCode, cResponse, nSegundos )

   /* Cleanup solo el handle easy */
   curl_easy_cleanup( pCurl )

   IF nRespCode >= 400
      ::_SetError( SWSAPIEN_ERROR_STAMP, "HTTP Error " + ALLTRIM(STR(nRespCode)) )
   ENDIF

   RETURN cResponse

/* ====================================================================
 * Construir Cadena Original Primaria CFDI 4.0
 *
 * Segun el Anexo 20 del SAT, la cadena original se forma
 * con los valores del XML separados por "|" (pipe)
 *
 * Estructura: ||Val1|Val2|Val3|...|
 *
 * cXml: XML del CFDI 4.0
 * Retorna: cadena original completa
 * ==================================================================== */
STATIC FUNCTION _CadenaOriginal40( cXml )

   LOCAL cCadena := ""
   LOCAL cValor

   IF EMPTY( cXml )
      RETURN ""
   ENDIF

   /* === COMPROBANTE === */
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "Version" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "Serie" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "Folio" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "Fecha" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "FormaPago" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "NoCertificado" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "CondicionesDePago" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "SubTotal" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "Descuento" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "Moneda" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "TipoCambio" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "Total" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "TipoDeComprobante" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "Exportacion" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "MetodoPago" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "LugarExpedicion" )
   cCadena += "|" + _XmlAttr( cXml, "Comprobante", "Confirmacion" )

   /* === EMISOR === */
   cCadena += "|" + _XmlAttr( cXml, "Emisor", "Rfc" )
   cCadena += "|" + _XmlAttr( cXml, "Emisor", "Nombre" )
   cCadena += "|" + _XmlAttr( cXml, "Emisor", "RegimenFiscal" )
   cCadena += "|" + _XmlAttr( cXml, "Emisor", "RfcRepresentanteLegal" )
   cCadena += "|" + _XmlAttr( cXml, "Emisor", "RegimenFiscalRepresentanteLegal" )
   cCadena += "|" + _XmlAttr( cXml, "Emisor", "DomicilioFiscal" )

   /* === RECEPTOR === */
   cCadena += "|" + _XmlAttr( cXml, "Receptor", "Rfc" )
   cCadena += "|" + _XmlAttr( cXml, "Receptor", "Nombre" )
   cCadena += "|" + _XmlAttr( cXml, "Receptor", "DomicilioFiscalReceptor" )
   cCadena += "|" + _XmlAttr( cXml, "Receptor", "RegimenFiscalReceptor" )
   cCadena += "|" + _XmlAttr( cXml, "Receptor", "UsoCFDI" )
   cCadena += "|" + _XmlAttr( cXml, "Receptor", "RfcRepresentanteLegal" )
   cCadena += "|" + _XmlAttr( cXml, "Receptor", "RegimenFiscalRepresentanteLegal" )
   cCadena += "|" + _XmlAttr( cXml, "Receptor", "ResidenciaFiscal" )
   cCadena += "|" + _XmlAttr( cXml, "Receptor", "NumRegIdTrib" )

   /* === CONCEPTOS === */
   cCadena += _CadenaConceptos40( cXml )

   /* === IMPUESTOS GLOBALES === */
   cCadena += "|" + _XmlAttr( cXml, "Impuestos", "TotalImpuestosTrasladados" )
   cCadena += "|" + _XmlAttr( cXml, "Impuestos", "TotalImpuestosRetenidos" )

   /* Traslados globales */
   cCadena += _CadenaTrasladosGlobal40( cXml )

   /* Retenciones globales */
   cCadena += _CadenaRetencionesGlobal40( cXml )

   /* === COMPLEMENTO (Timbre) === */
   cCadena += "|" + _XmlAttr( cXml, "TimbreFiscalDigital", "Version" )
   cCadena += "|" + _XmlAttr( cXml, "TimbreFiscalDigital", "UUID" )
   cCadena += "|" + _XmlAttr( cXml, "TimbreFiscalDigital", "FechaTimbrado" )
   cCadena += "|" + _XmlAttr( cXml, "TimbreFiscalDigital", "RfcProvCertif" )
   cCadena += "|" + _XmlAttr( cXml, "TimbreFiscalDigital", "SelloCFD" )
   cCadena += "|" + _XmlAttr( cXml, "TimbreFiscalDigital", "NoCertificadoSAT" )
   cCadena += "|" + _XmlAttr( cXml, "TimbreFiscalDigital", "SelloSAT" )

   /* Cadena original completa: empieza y termina con || */
   cCadena := "||" + SUBSTR( cCadena, 2 ) + "|"

   RETURN cCadena

/* ====================================================================
 * Extraer conceptos para cadena original CFDI 4.0
 * ==================================================================== */
STATIC FUNCTION _CadenaConceptos40( cXml )

   LOCAL cCadena := ""
   LOCAL nPosIni := 1
   LOCAL nPosFin := 0
   LOCAL cConcepto
   LOCAL cResto

   /* Buscar todos los Concepto */
   DO WHILE .T.
      cResto := SUBSTR( cXml, nPosIni )
      nPosFin := AT( "<cfdi:Concepto", cResto )

      IF nPosFin == 0
         EXIT
      ENDIF

      nPosIni := nPosIni + nPosFin - 1

      /* Encontrar cierre del tag > */
      cResto := SUBSTR( cXml, nPosIni )
      nPosFin := AT( ">", cResto )
      IF nPosFin == 0
         EXIT
      ENDIF

      cConcepto := SUBSTR( cResto, 1, nPosFin )

      /* Extraer atributos del concepto */
      cCadena += "|" + _ExtractAttr( cConcepto, "ClaveProdServ" )
      cCadena += "|" + _ExtractAttr( cConcepto, "NoIdentificacion" )
      cCadena += "|" + _ExtractAttr( cConcepto, "Cantidad" )
      cCadena += "|" + _ExtractAttr( cConcepto, "ClaveUnidad" )
      cCadena += "|" + _ExtractAttr( cConcepto, "Unidad" )
      cCadena += "|" + _ExtractAttr( cConcepto, "Descripcion" )
      cCadena += "|" + _ExtractAttr( cConcepto, "ValorUnitario" )
      cCadena += "|" + _ExtractAttr( cConcepto, "Importe" )
      cCadena += "|" + _ExtractAttr( cConcepto, "Descuento" )
      cCadena += "|" + _ExtractAttr( cConcepto, "ObjetoImp" )

      /* Avanzar despues de este concepto */
      nPosIni := nPosIni + nPosFin
   END DO

   RETURN cCadena

/* ====================================================================
 * Extraer atributo de un tag XML
 * ==================================================================== */
STATIC FUNCTION _XmlAttr( cXml, cTag, cAttr )

   LOCAL nPosIni
   LOCAL nPosFin
   LOCAL cBusqueda
   LOCAL cValor := ""

   /* Buscar el tag con namespace o sin el */
   cBusqueda := cTag + " "
   nPosIni := AT( cBusqueda, cXml )

   IF nPosIni == 0
      cBusqueda := "<" + cTag + " "
      nPosIni := AT( cBusqueda, cXml )
   ENDIF

   IF nPosIni == 0
      /* Intentar con namespace cfdi: */
      cBusqueda := ":Comprobante " + cAttr
      IF cTag == "Comprobante"
         nPosIni := AT( "cfdi:Comprobante", cXml )
      ELSE
         cBusqueda := ":Emisor " + cAttr
         IF cTag == "Emisor"
            nPosIni := AT( "cfdi:Emisor", cXml )
         ELSE
            cBusqueda := ":Receptor " + cAttr
            IF cTag == "Receptor"
               nPosIni := AT( "cfdi:Receptor", cXml )
            ELSE
               cBusqueda := ":Impuestos " + cAttr
               IF cTag == "Impuestos"
                  nPosIni := AT( "cfdi:Impuestos", cXml )
               ELSE
                  cBusqueda := ":TimbreFiscalDigital " + cAttr
                  nPosIni := AT( ":TimbreFiscalDigital", cXml )
               ENDIF
            ENDIF
         ENDIF
      ENDIF
   ENDIF

   IF nPosIni == 0
      RETURN ""
   ENDIF

   /* Buscar el atributo dentro del tag */
   cBusqueda := cAttr + '="'
   nPosIni := AT( cBusqueda, SUBSTR( cXml, nPosIni, 500 ) ) + nPosIni - 1

   IF nPosIni > 0
      nPosIni := nPosIni + LEN( cBusqueda )
      nPosFin := AT( '"', SUBSTR( cXml, nPosIni ) )
      IF nPosFin > 0
         cValor := SUBSTR( cXml, nPosIni, nPosFin - 1 )
      ENDIF
   ENDIF

   RETURN cValor

/* ====================================================================
 * Extraer atributo de un tag corto
 * ==================================================================== */
STATIC FUNCTION _ExtractAttr( cTag, cAttr )

   LOCAL nPosIni
   LOCAL nPosFin
   LOCAL cBusqueda
   LOCAL cValor := ""

   cBusqueda := cAttr + '="'
   nPosIni := AT( cBusqueda, cTag )

   IF nPosIni > 0
      nPosIni := nPosIni + LEN( cBusqueda )
      nPosFin := AT( '"', SUBSTR( cTag, nPosIni ) )
      IF nPosFin > 0
         cValor := SUBSTR( cTag, nPosIni, nPosFin - 1 )
      ENDIF
   ENDIF

   RETURN cValor

/* ====================================================================
 * Cadena de traslados globales
 * ==================================================================== */
STATIC FUNCTION _CadenaTrasladosGlobal40( cXml )

   LOCAL cCadena := ""
   LOCAL nPosIni
   LOCAL nPosFin
   LOCAL cTraslado

   /* Buscar Traslados globales (dentro de Impuestos, no de Concepto) */
   nPosIni := AT( "<cfdi:Impuestos", cXml )
   IF nPosIni > 0
      nPosIni := AT( "<cfdi:Traslados>", SUBSTR( cXml, nPosIni ) ) + nPosIni - 1
      IF nPosIni > 0
         nPosFin := AT( "</cfdi:Traslados>", SUBSTR( cXml, nPosIni ) ) + nPosIni - 1
         IF nPosFin > nPosIni
            cCadena := SUBSTR( cXml, nPosIni, nPosFin - nPosIni + 1 )
            /* Buscar cada Traslado */
            DO WHILE AT( "<cfdi:Traslado", cCadena ) > 0
               nPosIni := AT( "<cfdi:Traslado", cCadena )
               nPosFin := AT( "/>", SUBSTR( cCadena, nPosIni ) ) + nPosIni + 1
               IF nPosFin > nPosIni
                  cTraslado := SUBSTR( cCadena, nPosIni, nPosFin - nPosIni )
                  cCadena += "|" + _ExtractAttr( cTraslado, "Base" )
                  cCadena += "|" + _ExtractAttr( cTraslado, "Impuesto" )
                  cCadena += "|" + _ExtractAttr( cTraslado, "TipoFactor" )
                  cCadena += "|" + _ExtractAttr( cTraslado, "TasaOCuota" )
                  cCadena += "|" + _ExtractAttr( cTraslado, "Importe" )
                  cCadena := SUBSTR( cCadena, nPosFin + 1 )
               ELSE
                  EXIT
               ENDIF
            ENDDO
         ENDIF
      ENDIF
   ENDIF

   RETURN cCadena

/* ====================================================================
 * Cadena de retenciones globales
 * ==================================================================== */
STATIC FUNCTION _CadenaRetencionesGlobal40( cXml )

   LOCAL cCadena := ""
   LOCAL nPosIni
   LOCAL nPosFin
   LOCAL cRetencion

   /* Buscar Retenciones globales */
   nPosIni := AT( "<cfdi:Impuestos", cXml )
   IF nPosIni > 0
      nPosIni := AT( "<cfdi:Retenciones>", SUBSTR( cXml, nPosIni ) ) + nPosIni - 1
      IF nPosIni > 0
         nPosFin := AT( "</cfdi:Retenciones>", SUBSTR( cXml, nPosIni ) ) + nPosIni - 1
         IF nPosFin > nPosIni
            cCadena := SUBSTR( cXml, nPosIni, nPosFin - nPosIni + 1 )
            DO WHILE AT( "<cfdi:Retencion", cCadena ) > 0
               nPosIni := AT( "<cfdi:Retencion", cCadena )
               nPosFin := AT( "/>", SUBSTR( cCadena, nPosIni ) ) + nPosIni + 1
               IF nPosFin > nPosIni
                  cRetencion := SUBSTR( cCadena, nPosIni, nPosFin - nPosIni )
                  cCadena += "|" + _ExtractAttr( cRetencion, "Impuesto" )
                  cCadena += "|" + _ExtractAttr( cRetencion, "Importe" )
                  cCadena := SUBSTR( cCadena, nPosFin + 1 )
               ELSE
                  EXIT
               ENDIF
            ENDDO
         ENDIF
      ENDIF
   ENDIF

   RETURN cCadena

/* ====================================================================
 * Extraer PDF de la respuesta JSON del API
 *
 * El API retorna: {"data":{"contentB64":"base64..."},"status":"success"}
 * ==================================================================== */
STATIC FUNCTION _ExtractPdfFromResponse( cResponse )

   LOCAL cPdfBase64 := ""

   IF EMPTY( cResponse )
      RETURN ""
   ENDIF

   /* Buscar "contentB64":" directamente en el string (mas confiable) */
   cPdfBase64 := _ExtractFieldFromJson( cResponse, "contentB64" )

   /* Si no encontro, buscar "pdfContent":" */
   IF EMPTY( cPdfBase64 )
      cPdfBase64 := _ExtractFieldFromJson( cResponse, "pdfContent" )
   ENDIF

   /* Decodificar Base64 a binario */
   IF !EMPTY( cPdfBase64 )
      RETURN hb_base64decode( cPdfBase64 )
   ENDIF

   /* Si la respuesta empieza con %PDF, es binario directo */
   IF AT( "%PDF", cResponse ) > 0
      RETURN cResponse
   ENDIF

   RETURN ""

/* ====================================================================
 * Extraer campo de JSON por string (fallback del parser)
 * Busca "fieldName":" y extrae hasta el cierre
 * ==================================================================== */
STATIC FUNCTION _ExtractFieldFromJson( cJson, cFieldName )

   LOCAL cBusqueda
   LOCAL nInicio
   LOCAL nFin
   LOCAL nFin2
   LOCAL cValue := ""
   LOCAL cResto

   /* Buscar con comillas pegadas al dos puntos */
   cBusqueda := '"' + cFieldName + '":"'
   nInicio := AT( cBusqueda, cJson )

   /* Si no encontro, intentar con espacio despues de dos puntos */
   IF nInicio == 0
      cBusqueda := '"' + cFieldName + '": "'
      nInicio := AT( cBusqueda, cJson )
   ENDIF

   IF nInicio > 0
      nInicio := nInicio + LEN( cBusqueda )
      cResto := SUBSTR( cJson, nInicio )

      /* Buscar cierre del string JSON */
      /* Buscar ", o "} */
      nFin := AT( '","', cResto )
      nFin2 := AT( '"}', cResto )

      /* Tomar el que este mas cerca */
      IF nFin > 0 .AND. ( nFin2 == 0 .OR. nFin < nFin2 )
         cValue := LEFT( cResto, nFin - 1 )
      ELSEIF nFin2 > 0
         cValue := LEFT( cResto, nFin2 - 1 )
      ELSE
         /* Si no encontro cierre, tomar todo lo que queda */
         cValue := cResto
      ENDIF
   ENDIF

   RETURN cValue

/* ====================================================================
 * Guardar PDF a archivo (binario)
 * ==================================================================== */
STATIC FUNCTION _SavePdfToFile( cFilename, cContent )

   LOCAL nHandle

   /* Crear archivo en modo binario */
   nHandle := FCREATE( cFilename, FC_NORMAL )
   IF nHandle != -1
      FWRITE( nHandle, cContent )
      FCLOSE( nHandle )
      RETURN .T.
   ENDIF

   RETURN .F.

/* ====================================================================
 * Funcion para generar XML de ejemplo CFDI 4.0
 * ==================================================================== */
FUNCTION swsapien_GenXmlCfdi( cRfcEmisor, cNombreEmisor, cRegimenFiscal, ;
                               cRfcReceptor, cNombreReceptor, ;
                               cDomicilioReceptor, cRegimenReceptor, cUsoCfdi, ;
                               cSerie, cFolio, cFormaPago, cMetodoPago, ;
                               cLugarExpedicion, aConceptos, ;
                               cTipoComprobante, cMoneda, nTipoCambio )

   LOCAL cXml := ""
   LOCAL nTotal := 0
   LOCAL nSubTotal := 0
   LOCAL nIva := 0
   LOCAL nRet := 0
   LOCAL i

   DEFAULT cTipoComprobante TO "I"
   DEFAULT cMoneda TO "MXN"
   DEFAULT nTipoCambio TO 1
   DEFAULT cSerie TO "A"
   DEFAULT cFolio TO "1"
   DEFAULT cFormaPago TO "01"
   DEFAULT cMetodoPago TO "PUE"
   DEFAULT cLugarExpedicion TO "01000"

   /* Calcular totales de conceptos */
   IF HB_ISARRAY( aConceptos )
      FOR i := 1 TO LEN( aConceptos )
         IF HB_ISARRAY( aConceptos[i] ) .AND. LEN( aConceptos[i] ) >= 2
            nSubTotal += aConceptos[i, 2]  /* Importe */
         ENDIF
      NEXT
   ENDIF

   nIva := nSubTotal * 0.16
   nTotal := nSubTotal + nIva

   cXml := '<?xml version="1.0" encoding="utf-8"?>' + HB_EOL()
   cXml += '<cfdi:Comprobante Version="4.0" ' + ;
           'Serie="' + cSerie + '" ' + ;
           'Folio="' + cFolio + '" ' + ;
           'Fecha="' + _FechaIso() + '" ' + ;
           'FormaPago="' + cFormaPago + '" ' + ;
           'MetodoPago="' + cMetodoPago + '" ' + ;
           'LugarExpedicion="' + cLugarExpedicion + '" ' + ;
           'TipoDeComprobante="' + cTipoComprobante + '" ' + ;
           'Exportacion="01" ' + ;
           'Moneda="' + cMoneda + '" ' + ;
           'TipoCambio="' + ALLTRIM(STR(nTipoCambio, 10, 6)) + '" ' + ;
           'SubTotal="' + ALLTRIM(STR(nSubTotal, 14, 2)) + '" ' + ;
           'Total="' + ALLTRIM(STR(nTotal, 14, 2)) + '" ' + ;
           'Sello="" NoCertificado="" Certificado="" ' + ;
           'xmlns:cfdi="http://www.sat.gob.mx/cfd/4" ' + ;
           'xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" ' + ;
           'xsi:schemaLocation="http://www.sat.gob.mx/cfd/4 http://www.sat.gob.mx/sitio_internet/cfd/4/cfdv40.xsd">' + HB_EOL()

   /* Emisor */
   cXml += '  <cfdi:Emisor Rfc="' + cRfcEmisor + '" ' + ;
           'Nombre="' + cNombreEmisor + '" ' + ;
           'RegimenFiscal="' + cRegimenFiscal + '" />' + HB_EOL()

   /* Receptor */
   cXml += '  <cfdi:Receptor Rfc="' + cRfcReceptor + '" ' + ;
           'Nombre="' + cNombreReceptor + '" ' + ;
           'DomicilioFiscalReceptor="' + cDomicilioReceptor + '" ' + ;
           'RegimenFiscalReceptor="' + cRegimenReceptor + '" ' + ;
           'UsoCFDI="' + cUsoCfdi + '" />' + HB_EOL()

   /* Conceptos */
   cXml += '  <cfdi:Conceptos>' + HB_EOL()

   IF HB_ISARRAY( aConceptos )
      FOR i := 1 TO LEN( aConceptos )
         cXml += _GenConcepto( aConceptos[i] )
      NEXT
   ENDIF

   cXml += '  </cfdi:Conceptos>' + HB_EOL()

   /* Impuestos */
   cXml += '  <cfdi:Impuestos TotalImpuestosTrasladados="' + ;
           ALLTRIM(STR(nIva, 14, 2)) + '">' + HB_EOL()
   cXml += '    <cfdi:Traslados>' + HB_EOL()
   cXml += '      <cfdi:Traslado Base="' + ALLTRIM(STR(nSubTotal, 14, 2)) + '" ' + ;
           'Impuesto="002" TipoFactor="Tasa" TasaOCuota="0.160000" ' + ;
           'Importe="' + ALLTRIM(STR(nIva, 14, 2)) + '" />' + HB_EOL()
   cXml += '    </cfdi:Traslados>' + HB_EOL()
   cXml += '  </cfdi:Impuestos>' + HB_EOL()

   cXml += '</cfdi:Comprobante>'

   RETURN cXml

/* ====================================================================
 * Generar XML de concepto individual
 * ==================================================================== */
STATIC FUNCTION _GenConcepto( aConcepto )

   LOCAL cXml := ""
   LOCAL cClaveProdServ
   LOCAL cCantidad
   LOCAL cClaveUnidad
   LOCAL cDescripcion
   LOCAL nValorUnitario
   LOCAL nImporte

   IF !HB_ISARRAY( aConcepto ) .OR. LEN( aConcepto ) < 5
      RETURN ""
   ENDIF

   cClaveProdServ  := aConcepto[1]
   cCantidad       := ALLTRIM(STR(aConcepto[2], 10, 2))
   cClaveUnidad    := IIF( LEN(aConcepto) >= 3, aConcepto[3], "H87" )
   cDescripcion    := IIF( LEN(aConcepto) >= 4, aConcepto[4], "" )
   nValorUnitario  := IIF( LEN(aConcepto) >= 5, aConcepto[5], 0 )
   nImporte        := aConcepto[2] * nValorUnitario

   cXml += '    <cfdi:Concepto ' + ;
           'ClaveProdServ="' + cClaveProdServ + '" ' + ;
           'Cantidad="' + cCantidad + '" ' + ;
           'ClaveUnidad="' + cClaveUnidad + '" ' + ;
           'Descripcion="' + cDescripcion + '" ' + ;
           'ValorUnitario="' + ALLTRIM(STR(nValorUnitario, 14, 2)) + '" ' + ;
           'Importe="' + ALLTRIM(STR(nImporte, 14, 2)) + '" ' + ;
           'ObjetoImp="02" />' + HB_EOL()

   RETURN cXml

/* ====================================================================
 * Fecha en formato ISO para CFDI
 * ==================================================================== */
STATIC FUNCTION _FechaIso()

   LOCAL dFecha := DATE()
   LOCAL cHora := TIME()

   RETURN DTOS(dFecha) + "T" + cHora

/* ====================================================================
 * Construir CFDI completo: XML original + TFD como Complemento
 *
 * El XML original viene sin tag de cierre </cfdi:Comprobante>
 * Le agregamos el Complemento con el TFD y cerramos el tag.
 *
 * Tambien actualiza los atributos Sello, NoCertificado, Certificado
 * con los valores que SW Sapien asigno al firmar.
 * ==================================================================== */
STATIC FUNCTION _BuildFullCfdi( cXmlOriginal, cTfd )

   LOCAL cXml := ""
   LOCAL nPos
   LOCAL cBeforeComplemento
   LOCAL cTfdLimpio

   IF EMPTY( cXmlOriginal ) .OR. EMPTY( cTfd )
      RETURN cXmlOriginal
   ENDIF

   /* ============================================================
    * LIMPIAR EL TFD
    * ============================================================ */

   cTfdLimpio := cTfd

   /* 1. Quitar saltos de linea y espacios extra */
   cTfdLimpio := STRTRAN( cTfdLimpio, HB_EOL(), "" )
   cTfdLimpio := STRTRAN( cTfdLimpio, CHR(13), "" )
   cTfdLimpio := STRTRAN( cTfdLimpio, CHR(10), "" )
   cTfdLimpio := STRTRAN( cTfdLimpio, CHR(9), "" )
   cTfdLimpio := ALLTRIM( cTfdLimpio )

   /* 2. Quitar declaracion XML del TFD (es invalida dentro de Complemento) */
   /*    <?xml version="1.0" encoding="utf-8"?> */
   nPos := AT( "<?xml", cTfdLimpio )
   IF nPos > 0
      /* Buscar el cierre ?> */
      nPos := AT( "?>", cTfdLimpio )
      IF nPos > 0
         cTfdLimpio := ALLTRIM( SUBSTR( cTfdLimpio, nPos + 2 ) )
      ENDIF
   ENDIF

   /* 3. Asegurar que el TFD tenga xmlns:tfd si no lo tiene */
   IF AT( "xmlns:tfd=", cTfdLimpio ) == 0
      cTfdLimpio := STRTRAN( cTfdLimpio, "<tfd:TimbreFiscalDigital", ;
         '<tfd:TimbreFiscalDigital xmlns:tfd="http://www.sat.gob.mx/TimbreFiscalDigital"' )
   ENDIF

   /* ============================================================
    * INSERTAR COMPLEMENTO EN EL XML
    * ============================================================ */

   /* Buscar el tag de cierre de Comprobante */
   nPos := RAT( "</cfdi:Comprobante>", cXmlOriginal )

   IF nPos > 0
      /* Insertar Complemento antes del cierre de Comprobante */
      cBeforeComplemento := LEFT( cXmlOriginal, nPos - 1 )
      cXml := cBeforeComplemento + HB_EOL()
      cXml += '  <cfdi:Complemento>' + HB_EOL()
      cXml += '    ' + cTfdLimpio + HB_EOL()
      cXml += '  </cfdi:Complemento>' + HB_EOL()
      cXml += '</cfdi:Comprobante>'
   ELSE
      /* El XML no tiene cierre, intentar buscar despues de Impuestos */
      nPos := RAT( "</cfdi:Impuestos>", cXmlOriginal )
      IF nPos > 0
         cBeforeComplemento := LEFT( cXmlOriginal, nPos + LEN( "</cfdi:Impuestos>" ) )
         cXml := cBeforeComplemento + HB_EOL()
         cXml += '  <cfdi:Complemento>' + HB_EOL()
         cXml += '    ' + cTfdLimpio + HB_EOL()
         cXml += '  </cfdi:Complemento>' + HB_EOL()
         cXml += '</cfdi:Comprobante>'
      ELSE
         /* No se encontro punto de insercion, retornar original */
         cXml := cXmlOriginal
      ENDIF
   ENDIF

   RETURN cXml

/* ====================================================================
 * LOG TEMPORAL de las llamadas POST a SW (diagnostico con soporte SW).
 * Agrega cada llamada a SW_LOG.txt junto al ejecutable. El token se
 * escribe tapado: solo sus ultimos 6 caracteres y su largo.
 * Para quitarlo: borrar esta funcion y sus dos llamadas en _DoPostDirect.
 * ==================================================================== */
STATIC FUNCTION _SwLog( cUrl, aHeaders, cBody, nRC, cErrorCurl, nRespCode, cResponse, nSegundos )

   LOCAL cArchivo := hb_FNameDir( hb_ProgName() ) + "SW_LOG.txt"
   LOCAL cCRLF := Chr( 13 ) + Chr( 10 )
   LOCAL cTexto, cHeader, cLinea, cToken, nPos

   cTexto := Replicate( "=", 78 ) + cCRLF + ;
             "Fecha/hora : " + DToC( Date() ) + " " + Time() + cCRLF + ;
             "Metodo     : POST" + cCRLF + ;
             "URL        : " + cUrl + cCRLF + ;
             "Headers    :" + cCRLF

   FOR EACH cHeader IN aHeaders
      cLinea := cHeader
      IF Lower( Left( cLinea, 14 ) ) == "authorization:"
         nPos   := RAt( " ", cLinea )
         cToken := SubStr( cLinea, nPos + 1 )
         cLinea := Left( cLinea, nPos ) + "******" + Right( cToken, 6 ) + ;
                   "  (largo del token: " + hb_NToS( Len( cToken ) ) + ")"
      ENDIF
      cTexto += "   " + cLinea + cCRLF
   NEXT

   cTexto += "Cuerpo     : primeros 2000 de " + hb_NToS( Len( cBody ) ) + " caracteres" + cCRLF + ;
             Left( _SwLogOcultar( cBody ), 2000 ) + cCRLF + ;
             "Codigo curl: " + hb_NToS( nRC ) + ;
                IIF( nRC == 0, " (OK)", " " + hb_ValToStr( cErrorCurl ) ) + cCRLF + ;
             "Codigo HTTP: " + IIF( HB_ISNUMERIC( nRespCode ), hb_NToS( nRespCode ), "sin codigo" ) + cCRLF + ;
             "Segundos   : " + AllTrim( Str( nSegundos, 10, 1 ) ) + cCRLF + ;
             "Respuesta  :" + cCRLF + ;
             IIF( HB_ISCHAR( cResponse ) .AND. ! Empty( cResponse ), cResponse, "sin respuesta" ) + ;
             cCRLF + cCRLF

   hb_MemoWrit( cArchivo, IIF( hb_FileExists( cArchivo ), hb_MemoRead( cArchivo ), "" ) + cTexto )

   RETURN NIL

// Texto para la bitacora: nunca la contrasena ni el certificado/llave en base64.
STATIC FUNCTION _SwLogOcultar( cBody )
   LOCAL cCampo, nIni, nFin
   IF !HB_ISCHAR( cBody )
      RETURN ""
   ENDIF
   FOR EACH cCampo IN { "password", "b64Cer", "b64Key", "b64Pfx" }
      nIni := At( '"' + cCampo + '":"', cBody )
      IF nIni > 0
         nIni += Len( cCampo ) + 4
         nFin := hb_At( '"', cBody, nIni )
         DO WHILE nFin > 0 .AND. SubStr( cBody, nFin - 1, 1 ) == "\"
            nFin := hb_At( '"', cBody, nFin + 1 )
         ENDDO
         IF nFin > 0
            cBody := Left( cBody, nIni - 1 ) + "****" + SubStr( cBody, nFin )
         ENDIF
      ENDIF
   NEXT
   RETURN cBody

// Escapa & < > " ' para el RFC dentro del XML de la consulta.
STATIC FUNCTION _SwXmlEsc( cTexto )
   cTexto := IIF( HB_ISCHAR( cTexto ), AllTrim( cTexto ), "" )
   cTexto := StrTran( cTexto, "&", "&amp;" )
   cTexto := StrTran( cTexto, "<", "&lt;" )
   cTexto := StrTran( cTexto, ">", "&gt;" )
   cTexto := StrTran( cTexto, '"', "&quot;" )
   cTexto := StrTran( cTexto, "'", "&apos;" )
   RETURN cTexto
