/*
 * swsapien.ch - Header para integracion con PAC SW Sapien
 * Facturacion Electronica CFDI 4.0 / 3.3
 *
 * Wrapper Harbour usando libcurl nativa
 */

#ifndef __SWSAPIEN_CH
#define __SWSAPIEN_CH

#include "hbcurl.ch"

/* ====================================================================
 * URLs base
 * ==================================================================== */
#define SWSAPIEN_URL_TEST        "https://services.test.sw.com.mx"
#define SWSAPIEN_URL_PROD        "https://services.sw.com.mx"

/* Endpoints */
#define SWSAPIEN_EP_AUTH         "/v2/security/authenticate"

/* Timbrado - respuesta v1: solo retorna TFD */
#define SWSAPIEN_EP_STAMP_V1     "/v4/cfdi33/stamp/v1"

/* Timbrado - respuesta v4: retorna XML completo */
#define SWSAPIEN_EP_STAMP_V4     "/cfdi33/stamp/v4"

/* Emision (SW firma + timbra) */
#define SWSAPIEN_EP_ISSUE_V1     "/v4/cfdi33/issue/v1"
#define SWSAPIEN_EP_ISSUE_V4     "/v4/cfdi33/issue/v4"
#define SWSAPIEN_EP_ISSUE_JSON   "/cfdi33/issue/json/v4"

/* Cancelacion */
#define SWSAPIEN_EP_CANCEL       "/cfdi33/cancel"

/* Validacion */
#define SWSAPIEN_EP_VALIDATE     "/validate/cfdi"

/* PDF */
#define SWSAPIEN_URL_PDF         "https://api.test.sw.com.mx/pdf/v1/api/GeneratePdf"

/* Consultas */
#define SWSAPIEN_EP_PENDINGS     "/pendings"
#define SWSAPIEN_EP_CERTIFICATES "/certificates"

/* ====================================================================
 * Constantes de respuesta
 * ==================================================================== */
#define SWSAPIEN_OK              0
#define SWSAPIEN_ERROR_CURL      -1
#define SWSAPIEN_ERROR_AUTH      -2
#define SWSAPIEN_ERROR_STAMP     -3
#define SWSAPIEN_ERROR_CANCEL    -4
#define SWSAPIEN_ERROR_VALIDATE  -5
#define SWSAPIEN_ERROR_NETWORK   -6
#define SWSAPIEN_ERROR_JSON      -7
#define SWSAPIEN_ERROR_SIGN      -8

/* ====================================================================
 * Motivos de cancelacion CFDI 4.0
 * ==================================================================== */
#define SWSAPIEN_CANCEL_01       "01"  /* Comprobante emitido con errores con relacion */
#define SWSAPIEN_CANCEL_02       "02"  /* Comprobante emitido con errores sin relacion */
#define SWSAPIEN_CANCEL_03       "03"  /* No se lleva a cabo la transaccion */
#define SWSAPIEN_CANCEL_04       "04"  /* Operación nominativa relacionada en la factura global */

/* ====================================================================
 * Tipos de comprobante
 * ==================================================================== */
#define SWSAPIEN_TIPO_I          "I"   /* Ingreso */
#define SWSAPIEN_TIPO_E          "E"   /* Egreso */
#define SWSAPIEN_TIPO_T          "T"   /* Traslado */
#define SWSAPIEN_TIPO_N          "N"   /* Nomina */
#define SWSAPIEN_TIPO_P          "P"   /* Pago */

/* ====================================================================
 * Metodo de pago
 * ==================================================================== */
#define SWSAPIEN_MP_PUE          "PUE"  /* Pago en una sola exhibicion */
#define SWSAPIEN_MP_PPP          "PPP"  /* Pago en parcialidades */

/* ====================================================================
 * Estructura de configuracion del cliente SW Sapien
 * ==================================================================== */
#define SWSAPIEN_USER            1   /* Usuario */
#define SWSAPIEN_PASS            2   /* Contrasena */
#define SWSAPIEN_RFC             3   /* RFC del emisor */
#define SWSAPIEN_URL             4   /* URL base (test/prod) */
#define SWSAPIEN_TOKEN           5   /* Token de autenticacion */
#define SWSAPIEN_TIMEOUT         6   /* Timeout en segundos */
#define SWSAPIEN_DEBUG           7   /* Modo debug (.T./.F.) */
#define SWSAPIEN_USE_CUSTOM_ID   8   /* Usar customid (.T./.F.) */
#define SWSAPIEN_CUSTOM_ID       9   /* Valor de customid */
#define SWSAPIEN_EXTRA_PDF       10  /* Solicitar PDF (.T./.F.) */
#define SWSAPIEN_EXTRA_EMAIL     11  /* Email para envio */
#define SWSAPIEN_XML_DIR         12  /* Directorio para guardar XMLs */
#define SWSAPIENLastError        13  /* Ultimo codigo de error */
#define SWSAPIENLastErrorMsg     14  /* Mensaje de ultimo error */
#define SWSAPIENLastResponse     15  /* Ultima respuesta raw */
#define SWSAPIEN_TOKEN_EXPIRY    16  /* Expiracion del token */

/* Tamanio de la estructura */
#define SWSAPIEN_FIELDS          16

/* ====================================================================
 * Funciones externas de Harbour cURL (de hbcurl.hbx)
 * ==================================================================== */
// #include "hbcurl.hbx"

/* ====================================================================
 * Funciones procedural (se definen en swsapien.prg)
 *
 * Uso:
 *   oClient := swsapien_New( cUser, cPass, cRfc, lTest, lDebug )
 *   swsapien_Authenticate( oClient )
 *   cResponse := swsapien_Issue( oClient, cXml )
 *   lOk := swsapien_ResponseOk( oClient )
 * ==================================================================== */

#endif /* __SWSAPIEN_CH */
