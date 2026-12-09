/*
 * ============================================================================
 * SWAPIENS.CH - Header de constantes para integracion con SW Sapiens API
 * ============================================================================
 *
 * ARCHIVO:       swapiens.ch
 * DESCRIPCION:   Definicion de constantes, endpoints y configuraciones para
 *                la integracion con la API REST de SW Sapiens (timbrado CFDI).
 *
 * DEPENDENCIAS:  Ninguna (solo constantes)
 *
 * USO:
 *   #include "swapiens.ch"
 *
 * DOCUMENTACION API:
 *   https://documenter.getpostman.com/view/23720084/2sBXcDF1XQ
 *   https://developers.sw.com.mx/
 *
 * ============================================================================
 */

#ifndef SWAPIENS_CH_
#define SWAPIENS_CH_

/* ============================================================================
 * SECCION 1: URLs BASE
 * ============================================================================
 *
 * Las URLs base dependen del ambiente en el que se este trabajando:
 *   - SW_URL_TEST:  Ambiente de pruebas (sandbox)
 *   - SW_URL_PROD:  Ambiente de produccion (real)
 *
 * Para cambiar de ambiente, usar la funcion:
 *   sw_api_url( SW_URL_TEST )   // Para pruebas
 *   sw_api_url( SW_URL_PROD )   // Para produccion
 * #define SW_URL_TEST     "https://api.test.sw.com.mx"   Estas 2 urls son validas
 * #define SW_URL_PROD     "https://api.sw.com.mx"
 */

#define SW_URL_TEST     "https://services.test.sw.com.mx"
#define SW_URL_PROD     "https://services.sw.com.mx"

/* ============================================================================
 * SECCION 2: VERSIONES DE RESPUESTA
 * ============================================================================
 *
 * La API de SW Sapiens permite elegir la version del formato de respuesta.
 * Cada version devuelve diferentes campos en la respuesta del timbrado.
 *
 * Versiones disponibles:
 *   SW_VERSION_V1  - Respuesta minima (solo UUID y XML timbrado)
 *   SW_VERSION_V2  - Respuesta con campos adicionales
 *   SW_VERSION_V3  - Respuesta completa
 *   SW_VERSION_V4  - Respuesta completa con campos extras (RECOMENDADA)
 */

#define SW_VERSION_V1   "v1"
#define SW_VERSION_V2   "v2"
#define SW_VERSION_V3   "v3"
#define SW_VERSION_V4   "v4"

/* ============================================================================
 * SECCION 3: ENDPOINTS (RUTAS DE LA API)
 * ============================================================================
 *
 * Cada endpoint corresponde a una funcion especifica de la API.
 * Estas rutas se combinan con la URL base para formar la URL completa.
 *
 * Ejemplo: SW_URL_TEST + SW_EP_AUTH = "https://services.test.sw.com.mx/v2/security/authenticate"
 */

/* Autenticacion */
/* POST /v2/security/authenticate - Obtiene token de acceso */
#define SW_EP_AUTH           "/v2/security/authenticate"

/* Timbrado de CFDI sellado */
/* POST /cfdi33/stamp/{version}/ - Timbra CFDI previamente sellado (multipart) */
#define SW_EP_STAMP          "/cfdi33/stamp/"
/* POST /cfdi33/stamp/json/{version}/{format} - Timbra CFDI sellado (JSON) */
#define SW_EP_STAMP_JSON     "/cfdi33/stamp/json/"

/* Emision + Timbrado (sellado automatico) */
/* POST /cfdi33/issue/{version}/{format} - Sellado + Timbrado (multipart) */
#define SW_EP_ISSUE          "/cfdi33/issue/"
/* POST /cfdi33/issue/json/{version}/{format} - Sellado + Timbrado (JSON) */
#define SW_EP_ISSUE_JSON     "/cfdi33/issue/json/"

/* Cancelacion */
/* POST /v2/cancellation/ - Cancela un CFDI timbrado */
#define SW_EP_CANCEL         "/v2/cancellation/"

/* Consultas */
/* GET /v2/balance/{token} - Consulta saldo de timbres */
#define SW_EP_BALANCE        "/v2/balance/"
/* GET /validation/cfdi/{uuid} - Valida un CFDI por UUID */
#define SW_EP_VERIFY_CFDI    "/validation/cfdi/"

/* Generacion de PDF */
/* POST /v3/cfdi/pdf - Genera PDF de un CFDI timbrado */
#define SW_EP_PDF            "/v3/cfdi/pdf"

/* ============================================================================
 * SECCION 4: ESTADOS DE RESPUESTA
 * ============================================================================
 *
 * La API siempre devuelve un campo "status" con uno de estos valores:
 *   SW_STATUS_SUCCESS  - La operacion fue exitosa
 *   SW_STATUS_ERROR    - La operacion fallo (ver campo "message")
 */

#define SW_STATUS_SUCCESS    "success"
#define SW_STATUS_ERROR      "error"

/* ============================================================================
 * SECCION 5: FORMATOS DE ENVIO
 * ============================================================================
 *
 * Al enviar XML a la API, se puede elegir el formato:
 *   SW_FORMAT_B64  - XML codificado en Base64 (por defecto)
 *   SW_FORMAT_RAW  - XML en texto plano (sin codificar)
 *
 * NOTA: Para maximo rendimiento, usar SW_FORMAT_RAW con multipart/form-data
 */

#define SW_FORMAT_B64        "b64"
#define SW_FORMAT_RAW        "raw"

/* ============================================================================
 * SECCION 6: MOTIVOS DE CANCELACION
 * ============================================================================
 *
 * Segun el SAT, los motivos de cancelacion validos son:
 *
 *   01 - Comprobante con errores con relacion a la facturacion
 *   02 - Comprobante que se factura por duplicidad
 *   03 - El descriptor no es verdad la operacion (ya no se realiza)
 *   04 - Comprobante de operacion global, que ampara multiples operaciones
 *   05 - CFDI por concepto de nomina, y/o egresos
 *   08 - Errores en cancelacion con Sustitucion
 *
 * Ejemplo de uso:
 *   sw_cancelar( cUuid, cRfcEmisor, cRfcReceptor, cTotal, SW_CANCEL_MOTIVO_01 )
 */

#define SW_CANCEL_MOTIVO_01  "01"
#define SW_CANCEL_MOTIVO_02  "02"
#define SW_CANCEL_MOTIVO_03  "03"
#define SW_CANCEL_MOTIVO_04  "04"
#define SW_CANCEL_MOTIVO_05  "05"
#define SW_CANCEL_MOTIVO_08  "08"

#endif /* SWAPIENS_CH_ */
