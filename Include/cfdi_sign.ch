/*
 * cfdi_sign.ch - Header para firmado digital de CFDI 4.0
 *
 * Funciones para:
 * - Canonicalizar XML (C14N)
 * - Calcular cadena original (SHA-256)
 * - Firmar con RSA usando CSD (PFX o CER+KEY)
 * - Llenar Sello, NoCertificado, Certificado
 */

#ifndef __CFDI_SIGN_CH
#define __CFDI_SIGN_CH

/* Algoritmo de firma SHA256withRSA */
#define CFDI_SIGN_SHA256RSA     "sha256WithRSAEncryption"

/* OIDs del SAT */
#define CFDI_OID_SHA256RSA      "1.2.840.113549.1.1.11"

/* Codigo de error */
#define CFDI_SIGN_OK            0
#define CFDI_SIGN_ERROR_PFX     -1
#define CFDI_SIGN_ERROR_KEY     -2
#define CFDI_SIGN_ERROR_CERT    -3
#define CFDI_SIGN_ERROR_SIGN    -4
#define CFDI_SIGN_ERROR_XML     -5

/* ====================================================================
 * Funciones (se definen en cfdi_sign.prg)
 *
 * Uso PFX:
 *   cfdi_SignXml( cXml, "ruta.pfx", "contraseña" )
 *
 * Uso CER+KEY:
 *   cfdi_SignXml( cXml, "ruta.cer", "ruta.key", "contraseña" )
 * ==================================================================== */

#endif /* __CFDI_SIGN_CH */
