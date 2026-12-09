/*
 * ============================================================================
 * SWAPIENS.PRG - Librería para integraci?n con SW Sapiens API de CFDI
 * ============================================================================
 */

#include "hbcurl.ch"
#include "sw_sapien.ch"  // <-- Agregamos tu archivo aqu?

#define CRLF Chr(13) + Chr(10)

// ============================================================================
// SECCI?N 1: VARIABLES DE ESTADO (STATIC)
// ============================================================================

STATIC s_cToken    := ""  /* Token de autenticaci?n actual */
STATIC s_cBaseUrl  := "https://services.test.sw.com.mx" /* URL base por defecto (Test) */
STATIC s_cLastErr  := ""  /* ?ltimo mensaje de error */
STATIC s_nLastCode := 0   /* ?ltimo HTTP status code */

// ============================================================================
// SECCI?N 2: FUNCIONES DE UTILIDAD Y ESTADO
// ============================================================================

FUNCTION sw_api_url(cUrl)
   s_cBaseUrl := cUrl
RETURN cUrl

FUNCTION sw_api_token()
RETURN s_cToken

FUNCTION sw_api_error()
RETURN s_cLastErr

FUNCTION sw_api_lastcode()
RETURN s_nLastCode

// ============================================================================
// SECCI?N 3: AUTENTICACIÓN
// ============================================================================
FUNCTION sw_login(cUser, cPassword)
   LOCAL cJson,cResponse,hResp,hData,nLastHttpCode,cToken,cURL,nRetCode,cJsonPayload
   LOCAL aHeaders

   aHeaders := { "Content-Type: application/json" }

   s_cLastErr  := ""
   s_nLastCode := 0

   cURL := curl_easy_init()
   IF !Empty( cURL )
      /* Construcción simple del body JSON */
      cJsonPayload := '{"user":"' + cUser + '","password":"' + cPassword + '"}'

      curl_easy_setopt( cURL, HB_CURLOPT_URL, s_cBaseUrl + SW_EP_AUTH )
      curl_easy_setopt( cURL, HB_CURLOPT_POST, .T. )
      curl_easy_setopt( cURL, HB_CURLOPT_POSTFIELDS, cJsonPayload )
      curl_easy_setopt( cURL, HB_CURLOPT_HTTPHEADER, aHeaders )
      curl_easy_setopt( cURL, HB_CURLOPT_DL_BUFF_SETUP )

      /* --- AGREGAR ESTAS LÍNEAS PARA IGNORAR EL ERROR SSL --- */
      curl_easy_setopt( cURL, HB_CURLOPT_SSL_VERIFYPEER, .F. )
      curl_easy_setopt( cURL, HB_CURLOPT_SSL_VERIFYHOST, 0 )
      /* ----------------------------------------------------- */

      nRetCode := curl_easy_perform( cURL )

      IF nRetCode == HB_CURLE_OK
         curl_easy_getinfo( cURL, HB_CURLINFO_RESPONSE_CODE, @nLastHttpCode )
         cResponse := curl_easy_dl_buff_get( cURL )

         IF !Empty(cResponse)
            hResp := hb_jsonDecode(cResponse)
            IF hResp["status"]=="success"
               cToken:= ExtractValue( cResponse, "token" )
               IF Empty( cToken )
                  s_cLastErr := "Error: No se pudo extraer el token de la respuesta: " + cResponse
                  curl_easy_cleanup( cURL )
                  RETURN .F.
               ENDIF
               s_cToken:= cToken
               curl_easy_cleanup( cURL )
               RETURN .T.
            ELSE
               s_cLastErr := "Error HTTP " + LTrim( Str( nLastHttpCode ) ) + ": " + cResponse
               curl_easy_cleanup( cURL )
            ENDIF
         ELSE
            s_cLastErr := "Error HTTP " + LTrim( Str( nLastHttpCode ) ) + ": " + cResponse
            curl_easy_cleanup( cURL )
            RETURN .F.
         ENDIF
      ELSE
         s_cLastErr := "Error de cURL (" + LTrim( Str( nRetCode ) ) + "): " + curl_easy_strerror( nRetCode )
         curl_easy_cleanup( cURL )
         RETURN .F.
      ENDIF
      curl_easy_cleanup( cURL )
   ELSE
      s_cLastErr := "No se pudo inicializar la libreria cURL."
      RETURN .F.
   ENDIF

RETURN .T.

// ============================================================================
// SECCI?N 4: TIMBRADO DE CFDI PREVIAMENTE SELLADO
// ============================================================================
FUNCTION sw_timbrar(cXml, cVersion, cFormat)
   LOCAL cJson, cResponse, hResp, hData, cB64, cUrl

   // Reemplazo de comando DEFAULT por sintaxis nativa ejecutable
   IF cVersion == NIL
      cVersion := SW_VERSION_V4
   ENDIF
   IF cFormat == NIL
      cFormat := SW_FORMAT_B64
   ENDIF

   s_cLastErr  := ""
   s_nLastCode := 0

   IF EMPTY(s_cToken)
      s_cLastErr := "No hay sesión activa. Ejecute sw_login() primero."
      RETURN NIL
   ENDIF

   IF cFormat == SW_FORMAT_B64
      cB64  := hb_base64Encode(cXml)
      cJson := hb_jsonEncode({ "data" => cB64 })
   ELSE
      cJson := hb_jsonEncode({ "data" => cXml })
   ENDIF

   cUrl := s_cBaseUrl + SW_EP_STAMP + "json/" + cVersion

   IF !EMPTY(cFormat)
      // cUrl += "/" + cFormat
   ENDIF

   MsgMemo( cUrl )

   cResponse := sw_curl_request( cUrl,"POST",cJson,;
                                 { "Content-Type: application/json", ;
                                   "Authorization: Bearer " + s_cToken })

   IF cResponse == NIL
      RETURN NIL
   ENDIF

   hResp := hb_jsonDecode(cResponse)
   IF hResp == NIL
      s_cLastErr := "Error al decodificar respuesta JSON de timbrado."
      RETURN NIL
   ENDIF

   IF hb_HHasKey(hResp, "status") .AND. hResp["status"] == SW_STATUS_SUCCESS
      IF hb_HHasKey(hResp, "data")
         hData := hResp["data"]
         IF hb_HHasKey(hData, "cfdi")
            RETURN hData["cfdi"]
         ENDIF
         IF hb_HHasKey(hData, "xml")
            RETURN hData["xml"]
         ENDIF
         IF hb_HHasKey(hData, "content")
            RETURN hb_base64Decode(hData["content"])
         ENDIF
      ENDIF
   ENDIF

   sw_api_parse_error(hResp)
RETURN NIL

// ============================================================================
// SECCI?N 4B: TIMBRADO DE CFDI PREVIAMENTE SELLADO (env?o de archivo XML)
// ============================================================================
FUNCTION sw_timbrar_archivo(cXmlFile, cVersion)
   LOCAL hCurl, nResult, nCode
   LOCAL cResponse := ""
   LOCAL hResp, hData, cUrl
   LOCAL cBoundary, cPostData, cFileContent, cFName, cFExt

   IF cVersion == NIL
      cVersion := SW_VERSION_V4
   ENDIF

   s_cLastErr  := ""
   s_nLastCode := 0

   IF EMPTY(s_cToken)
      s_cLastErr := "No hay sesi?n activa. Ejecute sw_login() primero."
      RETURN NIL
   ENDIF

   IF !FILE(cXmlFile)
      s_cLastErr := "No se encontró el archivo: " + cXmlFile
      RETURN NIL
   ENDIF

   cUrl := s_cBaseUrl + SW_EP_STAMP + cVersion + "/"

   // ------------------------------------------------------------------------
   // Construcción manual del cuerpo multipart/form-data.
   // NOTA: HB_CURLOPT_MIMEPOST requiere una versión reciente de hbcurl que tu
   // build no tiene disponible (de ahí el "Ambiguous reference"). Este método
   // es 100% portable: no depende de HTTPPOST ni de MIMEPOST, solo arma el
   // cuerpo a mano y lo manda por HB_CURLOPT_POSTFIELDS, tal como confirmá
   // Rodrigo en el grupo de Harbour.
   // ------------------------------------------------------------------------

   cFileContent := hb_MemoRead(cXmlFile)
   cBoundary    := "----SWB" + hb_StrToHex(hb_TToC(hb_DateTime(), "YYYYMMDDhhmmssfff"))
   hb_FNameSplit(cXmlFile, NIL, @cFName, @cFExt)

   cPostData := ""
   cPostData += "--" + cBoundary + CRLF
   cPostData += 'Content-Disposition: form-data; name="xml"; filename="' + ;
                cFName + cFExt + '"' + CRLF
   cPostData += "Content-Type: text/xml" + CRLF + CRLF
   cPostData += cFileContent + CRLF
   cPostData += "--" + cBoundary + "--" + CRLF

   hCurl := curl_easy_init()

   IF hCurl == NIL
      s_cLastErr := "Error al inicializar cURL"
      RETURN NIL
   ENDIF

   curl_easy_setopt(hCurl, HB_CURLOPT_URL, cUrl)
   curl_easy_setopt(hCurl, HB_CURLOPT_POST, .T.)
   curl_easy_setopt(hCurl, HB_CURLOPT_SSL_VERIFYPEER, .F.)
   curl_easy_setopt(hCurl, HB_CURLOPT_TIMEOUT, 120)
   curl_easy_setopt(hCurl, HB_CURLOPT_CONNECTTIMEOUT, 30)
   curl_easy_setopt(hCurl, HB_CURLOPT_NOSIGNAL, .T.)

   // El header ya no se arma con curl_slist_append() (no expuesto por hbcurl);
   // basta con pasar un arreglo de strings y hbcurl construye/libera la lista
   // internamente. No hace falta fijar "Content-Length" a mano: libcurl lo
   // calcula automáticamente a partir de HB_CURLOPT_POSTFIELDS.

   curl_easy_setopt(hCurl, HB_CURLOPT_HTTPHEADER, { ;
                     "Authorization: Bearer " + s_cToken, ;
                     "Content-Type: multipart/form-data; boundary=" + cBoundary })

   curl_easy_setopt(hCurl, HB_CURLOPT_POSTFIELDS, cPostData)

   curl_easy_setopt(hCurl, HB_CURLOPT_WRITEFUNCTION, {|cData| cResponse += cData, LEN(cData)})

   nResult := curl_easy_perform(hCurl)

   IF nResult == 0
      curl_easy_getinfo(hCurl, HB_CURLINFO_RESPONSE_CODE, @nCode)
      s_nLastCode := nCode
   ELSE
      s_cLastErr := "Error cURL: " + hb_NToS(nResult)
      cResponse := ""
   ENDIF

   curl_easy_cleanup(hCurl)

   IF nResult != 0
      RETURN NIL
   ENDIF

   hResp := hb_jsonDecode(cResponse)
   IF hResp == NIL
      s_cLastErr := "Error al decodificar la respuesta del servidor"
      RETURN NIL
   ENDIF

   IF hb_HHasKey(hResp, "status") .AND. hResp["status"] == SW_STATUS_SUCCESS
      IF hb_HHasKey(hResp, "data")
         hData := hResp["data"]
         IF hb_HHasKey(hData, "cfdi")
            RETURN hData["cfdi"]
         ENDIF
         IF hb_HHasKey(hData, "xml")
            RETURN hData["xml"]
         ENDIF
         IF hb_HHasKey(hData, "content")
            RETURN hb_base64Decode(hData["content"])
         ENDIF
      ENDIF
   ENDIF

   sw_api_parse_error(hResp)
RETURN NIL

// ============================================================================
// SECCI?N 5: EMISIÓN + TIMBRADO (SELLADO AUTOM?TICO EN LA NUBE)
// ============================================================================
FUNCTION sw_emision(cXml, cVersion, cFormat)
   LOCAL cJson, cResponse, hResp, hData, cB64, cUrl

   IF cVersion == NIL
      cVersion := SW_VERSION_V4
   ENDIF
   IF cFormat == NIL
      cFormat := SW_FORMAT_B64
   ENDIF

   s_cLastErr  := ""
   s_nLastCode := 0

   IF EMPTY(s_cToken)
      s_cLastErr := "No hay sesión activa. Ejecute sw_login() primero."
      RETURN NIL
   ENDIF

   IF cFormat == SW_FORMAT_B64
      cB64  := hb_base64Encode(cXml)
      cJson := hb_jsonEncode({ "data" => cB64 })
   ELSE
      cJson := hb_jsonEncode({ "data" => cXml })
   ENDIF

   cUrl := s_cBaseUrl + SW_EP_ISSUE_JSON + cVersion

   IF !EMPTY(cFormat)
      cUrl += "/" + cFormat
   ENDIF

   cResponse := sw_curl_request(cUrl,"POST",cJson,;
                                { "Content-Type: application/json", ;
                                  "Authorization: Bearer " + s_cToken } )

   IF cResponse == NIL
      RETURN NIL
   ENDIF

   hResp := hb_jsonDecode(cResponse)
   IF hResp == NIL
      s_cLastErr := "Error al decodificar respuesta JSON de emisi?n."
      RETURN NIL
   ENDIF

   IF hb_HHasKey(hResp, "status") .AND. hResp["status"] == SW_STATUS_SUCCESS
      IF hb_HHasKey(hResp, "data")
         hData := hResp["data"]
         IF hb_HHasKey(hData, "cfdi")
            RETURN hData["cfdi"]
         ENDIF
         IF hb_HHasKey(hData, "xml")
            RETURN hData["xml"]
         ENDIF
      ENDIF
   ENDIF
   sw_api_parse_error(hResp)

RETURN NIL

// ============================================================================
// SECCIÓN 6: CANCELACIÓN DE CFDI
// ============================================================================
FUNCTION sw_cancelar(cUuid, cRfcEmisor, cRfcReceptor, cTotal, cMotivo)
   LOCAL cJson, cResponse, hResp

   s_cLastErr  := ""
   s_nLastCode := 0

   IF EMPTY(s_cToken)
      s_cLastErr := "No hay sesi?n activa. Ejecute sw_login() primero."
      RETURN .F.
   ENDIF

   cJson := hb_jsonEncode({;
                            "uuid"         => cUuid,;
                            "rfcEmisor"    => cRfcEmisor,;
                            "rfcReceptor"  => cRfcReceptor,;
                            "total"        => cTotal,;
                            "motivo"       => cMotivo;
                          })

   // CORREGIDO: El Endpoint de cancelación requiere pasar el Token por Bearer Header, no en la URL.
   cResponse := sw_curl_request(s_cBaseUrl + SW_EP_CANCEL,"POST",cJson,;
                                { "Content-Type: application/json", ;
                                  "Authorization: Bearer " + s_cToken })

    IF cResponse == NIL
       RETURN .F.
    ENDIF

    hResp := hb_jsonDecode(cResponse)

    IF hResp == NIL
       s_cLastErr := "Error al decodificar respuesta de cancelaci?n."
       RETURN .F.
    ENDIF

    IF hb_HHasKey(hResp, "status") .AND. hResp["status"] == SW_STATUS_SUCCESS
       RETURN .T.
    ENDIF
    sw_api_parse_error(hResp)

    RETURN .F.

// ============================================================================
// SECCI?N 7: CONSULTAS Y VALIDACIÓN
// ============================================================================
FUNCTION sw_consultar(cUuid)
  LOCAL cResponse, hResp

  s_cLastErr  := ""
  s_nLastCode := 0
  cResponse := sw_curl_request( s_cBaseUrl + SW_EP_VERIFY_CFDI + cUuid,"GET",NIL,;
                                { "Content-Type: application/json", ;
                                  "Authorization: Bearer " + s_cToken })
  IF cResponse == NIL
     RETURN NIL
  ENDIF

  hResp := hb_jsonDecode(cResponse)

  IF hResp == NIL
     s_cLastErr := "Error al decodificar respuesta de consulta."
     RETURN NIL
  ENDIF

  IF hb_HHasKey(hResp, "status") .AND. hResp["status"] == SW_STATUS_SUCCESS
     IF hb_HHasKey(hResp, "data")
        RETURN hResp["data"]
     ENDIF
  ENDIF
  sw_api_parse_error(hResp)

  RETURN NIL

// ============================================================================
// SECCI?N 8: GENERACIÓN DE PDF
// ============================================================================
FUNCTION sw_pdf(cXml, nIdLayout)
  LOCAL cJson, cResponse, hResp, hData, cB64

  IF nIdLayout == NIL
     nIdLayout := 0
  ENDIF

  s_cLastErr  := ""
  s_nLastCode := 0
  cB64        := hb_base64Encode(cXml)
  cJson       := hb_jsonEncode( { "data" => cB64, "idLayout" => nIdLayout })
  cResponse   := sw_curl_request( s_cBaseUrl + SW_EP_PDF,"POST",cJson, ;
                                  { "Content-Type: application/json", ;
                                    "Authorization: Bearer " + s_cToken })
  IF cResponse == NIL
     RETURN NIL
  ENDIF

  hResp := hb_jsonDecode(cResponse)

  IF hResp == NIL
     s_cLastErr := "Error al decodificar respuesta de PDF."
     RETURN NIL
  ENDIF

  IF hb_HHasKey(hResp, "status") .AND. hResp["status"] == SW_STATUS_SUCCESS
     IF hb_HHasKey(hResp, "data")
        hData := hResp["data"]
        IF hb_HHasKey(hData, "pdf")
           RETURN hData["pdf"]
        ENDIF
        IF hb_HHasKey(hData, "content")
           RETURN hData["content"]
        ENDIF
     ENDIF
  ENDIF
  sw_api_parse_error(hResp)

  RETURN NIL

// ============================================================================
// SECCI?N 9: CONSULTA DE SALDO
// ============================================================================
FUNCTION sw_saldo()
  LOCAL cResponse, hResp, hData, cUrl

  s_cLastErr  := ""
  s_nLastCode := 0
  IF EMPTY(s_cToken)
     s_cLastErr := "No hay sesión activa. Ejecute sw_login() primero."
     RETURN NIL
  ENDIF
  cUrl := s_cBaseUrl + SW_EP_BALANCE
  cResponse := sw_curl_request( cUrl,"GET",NIL,;
                               { "Content-Type: application/json", ;
                                 "Authorization: Bearer " + s_cToken })
  IF cResponse == NIL
      RETURN NIL
  ENDIF
  hResp := hb_jsonDecode(cResponse)
  IF hResp == NIL
      s_cLastErr := "Error al decodificar respuesta de saldo."
      RETURN NIL
  ENDIF
  IF hb_HHasKey(hResp, "status") .AND. hResp["status"] == SW_STATUS_SUCCESS
     IF hb_HHasKey(hResp, "data")
        hData := hResp["data"]
        IF hb_HHasKey(hData, "balance")
           RETURN hData["balance"]
        ENDIF
        IF hb_HHasKey(hData, "saldo")
           RETURN hData["saldo"]
        ENDIF
     ENDIF
  ENDIF
  sw_api_parse_error(hResp)

  RETURN NIL

// ============================================================================
// SECCI?N 10: FUNCIONES INTERNAS (STATIC)
// sw_curl_request( s_cBaseUrl + SW_EP_AUTH,"POST",cJson,;
//                                 { "Content-Type: application/json" } )
// ============================================================================
STATIC FUNCTION sw_curl_request(cUrl, cMethod, cBody, aHeaders)
  LOCAL hCurl, nResult, nCode
  LOCAL cResponse := ""

  hCurl := curl_easy_init()
  IF hCurl == NIL
     RETURN NIL
  ENDIF

  curl_easy_setopt(hCurl, HB_CURLOPT_URL, cUrl)
  curl_easy_setopt(hCurl, HB_CURLOPT_TIMEOUT, 120)
  curl_easy_setopt(hCurl, HB_CURLOPT_CONNECTTIMEOUT, 30)
  curl_easy_setopt(hCurl, HB_CURLOPT_NOSIGNAL, .T.)

  /* --- AGREGAR ESTAS LÍNEAS PARA IGNORAR EL ERROR SSL --- */
  curl_easy_setopt( cUrl, HB_CURLOPT_SSL_VERIFYPEER, .F. )
  curl_easy_setopt( cUrl, HB_CURLOPT_SSL_VERIFYHOST, 0 )
  /* ----------------------------------------------------- */

  DO CASE
     CASE cMethod == "POST"
        curl_easy_setopt(hCurl, HB_CURLOPT_POST, .T.)
        IF cBody != NIL
           curl_easy_setopt(hCurl, HB_CURLOPT_POSTFIELDS, cBody)
        ENDIF
     CASE cMethod == "PUT"
        curl_easy_setopt(hCurl, HB_CURLOPT_CUSTOMREQUEST, "PUT")
        IF cBody != NIL
           curl_easy_setopt(hCurl, HB_CURLOPT_POSTFIELDS, cBody)
        ENDIF
     CASE cMethod == "DELETE"
        curl_easy_setopt(hCurl, HB_CURLOPT_CUSTOMREQUEST, "DELETE")
      CASE cMethod == "PATCH"
          curl_easy_setopt(hCurl, HB_CURLOPT_CUSTOMREQUEST, "PATCH")
          IF cBody != NIL
             curl_easy_setopt(hCurl, HB_CURLOPT_POSTFIELDS, cBody)
          ENDIF
  ENDCASE

  // aHeaders ya es un arreglo de strings ("Clave: Valor"); hbcurl lo
  // convierte internamente a la lista curl_slist requerida por libcurl.

  IF aHeaders != NIL
     curl_easy_setopt(hCurl, HB_CURLOPT_HTTPHEADER, aHeaders)
  ENDIF

  curl_easy_setopt(hCurl, HB_CURLOPT_WRITEFUNCTION, {|cData| cResponse += cData, LEN(cData) } )

  nResult := curl_easy_perform(hCurl)
  IF nResult == 0
     curl_easy_getinfo(hCurl, HB_CURLINFO_RESPONSE_CODE, @nCode)
     s_nLastCode := nCode
  ELSE
     s_cLastErr := "Error cURL: " + hb_NToS(nResult)
     cResponse := ""
  ENDIF

  curl_easy_cleanup(hCurl)

  IF nResult != 0
     RETURN NIL
  ENDIF

  RETURN cResponse

// ============================================================================
// SECCI?N 11: FUNCIONES INTERNAS (STATIC)
// ============================================================================
STATIC FUNCTION sw_api_parse_error( hResp )

   IF hb_HHasKey( hResp, "message" )
      s_cLastErr := hResp[ "message" ]
   ELSEIF hb_HHasKey( hResp, "error" )
      IF hb_HHasKey( hResp[ "error" ], "message" )
         s_cLastErr := hResp[ "error" ][ "message" ] // CORCHETES CORRECTOS
      ELSE
         s_cLastErr := hb_ValToExp( hResp[ "error" ] )
      ENDIF
   ELSEIF hb_HHasKey( hResp, "errors" )
      s_cLastErr := hb_jsonEncode( hResp[ "errors" ] )
   ELSE
      s_cLastErr := "Error desconocido enviado por el API de SW Sapiens."
   ENDIF

RETURN NIL

// ============================================================================
// SECCI?N 12: FUNCIONES INTERNAS (STATIC)
/* ExtracciÃ³n de valores de respuestas JSON simples (sin dependencias de librerÃ­as JSON) */
// ============================================================================
STATIC FUNCTION ExtractValue( cResponse, cKey )
   LOCAL nStart, nEnd, nStartOffset, nSubStart, nSubEnd
   LOCAL cSearch := '"' + cKey + '"'
   LOCAL cVal := ""

   nStart := At( cSearch, cResponse )
   IF nStart > 0
      nStartOffset := nStart + Len( cSearch )
      /* Busca la comilla de inicio despuÃ©s del nombre de la clave */
      nSubStart := At( '"', SubStr( cResponse, nStartOffset ) )
      IF nSubStart > 0
         nStart := nStartOffset + nSubStart - 1
         /* Busca la comilla de fin */
         nSubEnd := At( '"', SubStr( cResponse, nStart + 1 ) )
         IF nSubEnd > 0
            nEnd := nStart + nSubEnd
            cVal := SubStr( cResponse, nStart + 1, nEnd - nStart - 1 )
            /* Limpiar caracteres JSON escapados comunes */
            cVal := StrTran( cVal, '\"', '"' )
            cVal := StrTran( cVal, '\\', '\' )
            cVal := StrTran( cVal, '\/', '/' )
         ENDIF
      ENDIF
   ENDIF
RETURN cVal
