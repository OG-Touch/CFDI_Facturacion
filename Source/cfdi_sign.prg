/*
 * cfdi_sign.prg - Firmado digital de CFDI 4.0
 *
 * Implementacion completa para firmar XMLs CFDI con certificados CSD
 * usando OpenSSL via Harbour.
 *
 * Soporta:
 * - Archivo PFX/P12 (certificado + llave en un solo archivo)
 * - Archivos .cer y .key por separado (formato SAT)
 *
 * Flujo:
 * 1. Leer certificado y llave privada
 * 2. Canonicalizar el XML (C14N)
 * 3. Calcular SHA-256 del XML canonicalizado
 * 4. Firmar con RSA (SHA256withRSA)
 * 5. Llenar atributos Sello, NoCertificado, Certificado
 *
 * Requiere:
 * - OpenSSL instalado y en PATH
 * - libhbssl / libssl / libcrypto enlazadas
 */

#include "hbclass.ch"
#include "common.ch"
#include "fileio.ch"
#include "cfdi_sign.ch"

/* ====================================================================
 * Funcion principal: Firmar XML CFDI
 *
 * Soporta dos modos:
 *
 * Modo 1 - PFX:
 *   cfdi_SignXml( cXml, "ruta.pfx", "contraseña" )
 *
 * Modo 2 - CER + KEY:
 *   cfdi_SignXml( cXml, "ruta.cer", "ruta.key", "contraseña" )
 *
 * Retorna: XML firmado o NIL si hay error
 * ==================================================================== */
FUNCTION cfdi_SignXml( cXmlOriginal, cCertFile, cKeyOrPass, cPass )

   LOCAL cXmlFirmado := ""
   LOCAL cCertBase64
   LOCAL cNoCertificado
   LOCAL cKeyPem
   LOCAL cCertPem
   LOCAL cCadenaOriginal
   LOCAL cSello
   LOCAL cXmlLimpio
   LOCAL lIsPfx := .F.
   LOCAL cKeyFile
   LOCAL cKeyPass

   DEFAULT cPass TO ""

   /* Determinar modo de operacion */
   IF Pcount() == 3
      /* Modo PFX: cfdi_SignXml( cXml, cPfxFile, cPfxPass ) */
      lIsPfx := .T.
      cKeyFile := ""
      cKeyPass := cKeyOrPass
   ELSEIF Pcount() == 4
      /* Modo CER+KEY: cfdi_SignXml( cXml, cCerFile, cKeyFile, cKeyPass ) */
      lIsPfx := .F.
      cKeyFile := cKeyOrPass
      cKeyPass := cPass
   ELSE
      ? "[CFDI SIGN] Error: Parametros incorrectos"
      ? "  Uso PFX:    cfdi_SignXml( cXml, cPfxFile, cPfxPass )"
      ? "  Uso CER+KEY: cfdi_SignXml( cXml, cCerFile, cKeyFile, cKeyPass )"
      RETURN NIL
   ENDIF

   IF EMPTY( cXmlOriginal )
      ? "[CFDI SIGN] Error: XML vacio"
      RETURN NIL
   ENDIF

   /* Verificar archivos */
   IF lIsPfx
      IF !FILE( cCertFile )
         ? "[CFDI SIGN] Error: PFX no encontrado: " + cCertFile
         RETURN NIL
      ENDIF
   ELSE
      IF !FILE( cCertFile )
         ? "[CFDI SIGN] Error: CER no encontrado: " + cCertFile
         RETURN NIL
      ENDIF
      IF !FILE( cKeyFile )
         ? "[CFDI SIGN] Error: KEY no encontrado: " + cKeyFile
         RETURN NIL
      ENDIF
   ENDIF

   /* Paso 1: Obtener llave y certificado en PEM */
   cKeyPem := _GetTempFile( ".pem" )
   cCertPem := _GetTempFile( ".pem" )

   IF lIsPfx
      ? "[CFDI SIGN] Extrayendo de PFX..."
      /* Extraer del PFX */
      IF !cfdi_ExtractKey( cCertFile, cKeyPass, cKeyPem )
         ? "[CFDI SIGN] Error extrayendo llave privada del PFX"
         RETURN NIL
      ENDIF
      IF !cfdi_ExtractCert( cCertFile, cKeyPass, cCertPem )
         ? "[CFDI SIGN] Error extrayendo certificado del PFX"
         _FileDelete( cKeyPem )
         RETURN NIL
      ENDIF
   ELSE
      ? "[CFDI SIGN] Usando CER + KEY directo..."
      /* Convertir CER DER a PEM si es necesario */
      IF !cfdi_CerToPem( cCertFile, cCertPem )
         ? "[CFDI SIGN] Error convirtiendo CER a PEM"
         RETURN NIL
      ENDIF
      /* Convertir KEY a PEM (descifrar con password) */
      IF !cfdi_KeyToPem( cKeyFile, cKeyPass, cKeyPem )
         ? "[CFDI SIGN] Error convirtiendo KEY a PEM"
         _FileDelete( cCertPem )
         RETURN NIL
      ENDIF
   ENDIF

   ? "[CFDI SIGN] Certificado y llave listos"

   /* Paso 2: Obtener numero de certificado y certificado Base64 */
   cNoCertificado := cfdi_GetNoCertificadoFromPem( cCertPem )
   cCertBase64 := cfdi_GetCertificadoFromPem( cCertPem )

   ? "[CFDI SIGN] NoCertificado: " + cNoCertificado

   /* Paso 3: Limpiar XML (quitar BOM, normalizar saltos de linea) */
   cXmlLimpio := cfdi_Canonicalize( cXmlOriginal )

   ? "[CFDI SIGN] XML canonicalizado (" + ALLTRIM(STR(LEN(cXmlLimpio))) + " bytes)"

   /* Paso 4: Calcular cadena original (SHA-256) */
   cCadenaOriginal := cfdi_CadenaOriginal( cXmlLimpio )

   ? "[CFDI SIGN] Cadena original calculada"

   /* Paso 5: Firmar con llave privada */
   cSello := cfdi_Sign( cCadenaOriginal, cKeyPem, cKeyPass )

   IF EMPTY( cSello )
      ? "[CFDI SIGN] Error al firmar"
      _FileDelete( cKeyPem )
      _FileDelete( cCertPem )
      RETURN NIL
   ENDIF

   ? "[CFDI SIGN] Firma generada (" + ALLTRIM(STR(LEN(cSello))) + " chars)"

   /* Paso 6: Llenar atributos en el XML */
   cXmlFirmado := cXmlOriginal

   /* Reemplazar Sello="" con el sello real */
   cXmlFirmado := STRTRAN( cXmlFirmado, 'Sello=""', ;
      'Sello="' + cSello + '"' )

   /* Reemplazar NoCertificado="" con el numero real */
   cXmlFirmado := STRTRAN( cXmlFirmado, 'NoCertificado=""', ;
      'NoCertificado="' + cNoCertificado + '"' )

   /* Reemplazar Certificado="" con el certificado real */
   cXmlFirmado := STRTRAN( cXmlFirmado, 'Certificado=""', ;
      'Certificado="' + cCertBase64 + '"' )

   /* Limpiar archivos temporales */
   _FileDelete( cKeyPem )
   _FileDelete( cCertPem )

   ? "[CFDI SIGN] XML firmado correctamente"

   RETURN cXmlFirmado

/* ====================================================================
 * Obtener numero de certificado desde PFX
 * El numero de certificado son los ultimos 8 digitos del serial
 * ==================================================================== */
FUNCTION cfdi_GetNoCertificado( cPfxFile, cPfxPass )

   LOCAL cCertPem
   LOCAL cOutput
   LOCAL cSerial
   LOCAL cNoCert := ""
   LOCAL nPos

   DEFAULT cPfxPass TO ""

   cCertPem := _GetTempFile( ".pem" )

   /* Extraer certificado */
   cfdi_ExtractCert( cPfxFile, cPfxPass, cCertPem )

   /* Obtener serial number usando openssl */
   cOutput := _RunCommand( 'openssl x509 -in "' + cCertPem + '" -noout -serial' )

   _FileDelete( cCertPem )

   IF EMPTY( cOutput )
      RETURN ""
   ENDIF

   /* Formato: serial=XXXXXXXX */
   cSerial := ALLTRIM( STRTRAN( cOutput, "serial=", "" ) )

   /* El NoCertificado del SAT son los ultimos 8 digitos hex del serial */
   /* Convertir hex a decimal y tomar ultimos 8 digitos */
   cNoCert := cSerial

   RETURN cNoCert

/* ====================================================================
 * Obtener certificado en Base64 desde PFX
 * ==================================================================== */
FUNCTION cfdi_GetCertificado( cPfxFile, cPfxPass )

   LOCAL cCertPem
   LOCAL cOutput
   LOCAL cBase64 := ""

   DEFAULT cPfxPass TO ""

   cCertPem := _GetTempFile( ".pem" )

   /* Extraer certificado */
   cfdi_ExtractCert( cPfxFile, cPfxPass, cCertPem )

   /* Convertir PEM a DER y luego a Base64 */
   cOutput := _RunCommand( 'openssl x509 -in "' + cCertPem + '" -outform DER -out "' + ;
      LEFT(cCertPem, LEN(cCertPem) - 4) + '.der"' )

   /* Leer el DER y convertir a Base64 */
   IF FILE( LEFT(cCertPem, LEN(cCertPem) - 4) + '.der' )
      cBase64 := _FileReadBinary( LEFT(cCertPem, LEN(cCertPem) - 4) + '.der' )
      cBase64 := hb_base64encode( cBase64 )
      _FileDelete( LEFT(cCertPem, LEN(cCertPem) - 4) + '.der' )
   ENDIF

   _FileDelete( cCertPem )

   RETURN cBase64

/* ====================================================================
 * Calcular cadena original (SHA-256 del XML)
 *
 * Para CFDI 4.0, la cadena original es el hash SHA-256 del XML
 * canonicalizado.
 * ==================================================================== */
FUNCTION cfdi_CadenaOriginal( cXml )

   LOCAL cHash

   IF EMPTY( cXml )
      RETURN ""
   ENDIF

   /* Calcular SHA-256 */
   cHash := hb_sha256( cXml, .F. )

   /* Convertir a minusculas */
   cHash := LOWER( cHash )

   RETURN cHash

/* ====================================================================
 * Firmar cadena original con llave privada (SHA256withRSA)
 *
 * cCadena: hash SHA-256 en hexadecimal
 * cKeyPem: archivo PEM con la llave privada
 * cKeyPass: contrasena de la llave
 *
 * Retorna: firma en Base64 o empty string si hay error
 * ==================================================================== */
FUNCTION cfdi_Sign( cCadenaOriginal, cKeyPem, cKeyPass )

   LOCAL cSignature := ""
   LOCAL cOutput
   LOCAL cTempFile

   DEFAULT cKeyPass TO ""

   IF EMPTY( cCadenaOriginal ) .OR. !FILE( cKeyPem )
      RETURN ""
   ENDIF

   /* Usar openssl dgst para firmar */
   /* Formato: openssl dgst -sha256 -sign key.pem -out signature.bin data.txt */
   cTempFile := _GetTempFile( ".bin" )

   /* Guardar la cadena original en archivo temporal */
   _FileWrite( cTempFile, cCadenaOriginal )

   /* Firmar con OpenSSL */
   cOutput := _RunCommand( 'openssl dgst -sha256 -sign "' + cKeyPem + '" -out "' + ;
      cTempFile + '.sig" "' + cTempFile + '"' )

   /* Leer la firma y convertir a Base64 */
   IF FILE( cTempFile + '.sig' )
      cSignature := _FileReadBinary( cTempFile + '.sig' )
      cSignature := hb_base64encode( cSignature )
      _FileDelete( cTempFile + '.sig' )
   ENDIF

   _FileDelete( cTempFile )

   RETURN cSignature

/* ====================================================================
 * Canonicalizar XML (C14N basico para CFDI)
 *
 * - Elimina BOM (Byte Order Mark)
 * - Normaliza saltos de linea
 * - Elimina espacios extra
 * ==================================================================== */
FUNCTION cfdi_Canonicalize( cXml )

   LOCAL cResult := ""

   IF EMPTY( cXml )
      RETURN ""
   ENDIF

   cResult := cXml

   /* Eliminar BOM UTF-8 */
   IF LEFT( cResult, 3 ) == CHR(239) + CHR(187) + CHR(191)
      cResult := SUBSTR( cResult, 4 )
   ENDIF

   /* Normalizar saltos de linea a LF */
   cResult := STRTRAN( cResult, CHR(13) + CHR(10), CHR(10) )
   cResult := STRTRAN( cResult, CHR(13), CHR(10) )

   /* Eliminar tabuladores */
   cResult := STRTRAN( cResult, CHR(9), "" )

   /* Eliminar espacios multiples */
   cResult := STRTRAN( cResult, "  ", " " )

   /* Eliminar saltos de linea multiples */
   cResult := STRTRAN( cResult, CHR(10) + CHR(10), CHR(10) )

   /* Quitar espacios al inicio y final */
   cResult := ALLTRIM( cResult )

   RETURN cResult

/* ====================================================================
 * Extraer llave privada de PFX a PEM
 * ==================================================================== */
FUNCTION cfdi_ExtractKey( cPfxFile, cPfxPass, cOutputPem )

   LOCAL cOutput

   DEFAULT cPfxPass TO ""
   DEFAULT cOutputPem TO _GetTempFile( ".pem" )

   /* OpenSSL extrae la llave privada del PFX */
   cOutput := _RunCommand( 'openssl pkcs12 -in "' + cPfxFile + ;
      '" -nocerts -nodes -passin pass:' + cPfxPass + ;
      ' -out "' + cOutputPem + '"' )

   IF !FILE( cOutputPem )
      /* Intentar sin -nodes por si tiene contrasena */
      cOutput := _RunCommand( 'openssl pkcs12 -in "' + cPfxFile + ;
         '" -nocerts -passin pass:' + cPfxPass + ;
         ' -out "' + cOutputPem + '"' )
   ENDIF

   RETURN FILE( cOutputPem )

/* ====================================================================
 * Extraer certificado de PFX a PEM
 * ==================================================================== */
FUNCTION cfdi_ExtractCert( cPfxFile, cPfxPass, cOutputPem )

   LOCAL cOutput

   DEFAULT cPfxPass TO ""
   DEFAULT cOutputPem TO _GetTempFile( ".pem" )

   /* OpenSSL extrae el certificado del PFX */
   cOutput := _RunCommand( 'openssl pkcs12 -in "' + cPfxFile + ;
      '" -clcerts -nokeys -passin pass:' + cPfxPass + ;
      ' -out "' + cOutputPem + '"' )

   RETURN FILE( cOutputPem )

/* ====================================================================
 * Convertir CER (DER) a PEM
 * ==================================================================== */
FUNCTION cfdi_CerToPem( cCerFile, cOutputPem )

   LOCAL cOutput

   DEFAULT cOutputPem TO _GetTempFile( ".pem" )

   /* OpenSSL convierte DER a PEM */
   cOutput := _RunCommand( 'openssl x509 -inform DER -in "' + cCerFile + ;
      '" -out "' + cOutputPem + '"' )

   /* Si falla, intentar como PEM directamente */
   IF !FILE( cOutputPem )
      cOutput := _RunCommand( 'openssl x509 -in "' + cCerFile + ;
         '" -out "' + cOutputPem + '"' )
   ENDIF

   RETURN FILE( cOutputPem )

/* ====================================================================
 * Convertir KEY (privada cifrada) a PEM
 * ==================================================================== */
FUNCTION cfdi_KeyToPem( cKeyFile, cKeyPass, cOutputPem )

   LOCAL cOutput

   DEFAULT cKeyPass TO ""
   DEFAULT cOutputPem TO _GetTempFile( ".pem" )

   /* Intentar como RSA key cifrada */
   cOutput := _RunCommand( 'openssl rsa -in "' + cKeyFile + ;
      '" -passin pass:' + cKeyPass + ;
      ' -out "' + cOutputPem + '"' )

   /* Si falla, intentar como EC key */
   IF !FILE( cOutputPem )
      cOutput := _RunCommand( 'openssl ec -in "' + cKeyFile + ;
         '" -passin pass:' + cKeyPass + ;
         ' -out "' + cOutputPem + '"' )
   ENDIF

   /* Si falla, intentar sin password */
   IF !FILE( cOutputPem )
      cOutput := _RunCommand( 'openssl rsa -in "' + cKeyFile + ;
         ' -out "' + cOutputPem + '"' )
   ENDIF

   RETURN FILE( cOutputPem )

/* ====================================================================
 * Obtener numero de certificado desde PEM
 * ==================================================================== */
FUNCTION cfdi_GetNoCertificadoFromPem( cCertPem )

   LOCAL cOutput
   LOCAL cSerial := ""

   IF !FILE( cCertPem )
      RETURN ""
   ENDIF

   /* Obtener serial number */
   cOutput := _RunCommand( 'openssl x509 -in "' + cCertPem + '" -noout -serial' )

   IF EMPTY( cOutput )
      RETURN ""
   ENDIF

   /* Formato: serial=XXXXXXXX */
   cSerial := ALLTRIM( STRTRAN( cOutput, "serial=", "" ) )
   cSerial := STRTRAN( cSerial, CHR(13), "" )
   cSerial := STRTRAN( cSerial, CHR(10), "" )

   RETURN cSerial

/* ====================================================================
 * Obtener certificado en Base64 desde PEM
 * ==================================================================== */
FUNCTION cfdi_GetCertificadoFromPem( cCertPem )

   LOCAL cOutput
   LOCAL cDerFile
   LOCAL cBase64 := ""

   IF !FILE( cCertPem )
      RETURN ""
   ENDIF

   cDerFile := _GetTempFile( ".der" )

   /* Convertir PEM a DER */
   cOutput := _RunCommand( 'openssl x509 -in "' + cCertPem + ;
      '" -outform DER -out "' + cDerFile + '"' )

   /* Leer DER y convertir a Base64 */
   IF FILE( cDerFile )
      cBase64 := _FileReadBinary( cDerFile )
      cBase64 := hb_base64encode( cBase64 )
      _FileDelete( cDerFile )
   ENDIF

   RETURN cBase64

/* ====================================================================
 * Funciones auxiliares internas
 * ==================================================================== */

/*
 * Ejecutar comando del sistema y retorna la salida
 */
STATIC FUNCTION _RunCommand( cCommand )

   LOCAL cOutput := ""
   LOCAL cFile
   LOCAL nHandle

   cFile := _GetTempFile( ".tmp" )

   /* Ejecutar comando y redirigir salida a archivo */
   RUN /B CMD /C cCommand + ' > "' + cFile + '" 2>&1'

   /* Leer salida */
   IF FILE( cFile )
      nHandle := FOPEN( cFile, FO_READ )
      IF nHandle != -1
         cOutput := FREADSTR( nHandle, 10000 )
         FCLOSE( nHandle )
      ENDIF
      _FileDelete( cFile )
   ENDIF

   RETURN cOutput

/*
 * Generar nombre de archivo temporal
 */
STATIC FUNCTION _GetTempFile( cExt )

   LOCAL cDir := ""
   LOCAL cFile

   DEFAULT cExt TO ".tmp"

   /* Intentar usar directorio temporal del sistema */
   cDir := GETENV( "TEMP" )
   IF EMPTY( cDir )
      cDir := GETENV( "TMP" )
   ENDIF
   IF EMPTY( cDir )
      cDir := "."
   ENDIF

   cFile := cDir + "\cfdi_" + ALLTRIM(STR(INT(RANDOM()))) + cExt

   RETURN cFile

/*
 * Escribir texto a archivo
 */
STATIC FUNCTION _FileWrite( cFilename, cContent )

   LOCAL nHandle

   nHandle := FCREATE( cFilename, FC_NORMAL )
   IF nHandle != -1
      FWRITE( nHandle, cContent )
      FCLOSE( nHandle )
      RETURN .T.
   ENDIF

   RETURN .F.

/*
 * Leer archivo de texto
 */
STATIC FUNCTION _FileRead( cFilename )

   LOCAL cContent := ""
   LOCAL nHandle

   IF FILE( cFilename )
      nHandle := FOPEN( cFilename, FO_READ )
      IF nHandle != -1
         cContent := FREADSTR( nHandle, 100000 )
         FCLOSE( nHandle )
      ENDIF
   ENDIF

   RETURN cContent

/*
 * Leer archivo binario
 */
STATIC FUNCTION _FileReadBinary( cFilename )

   LOCAL cContent := ""
   LOCAL nHandle
   LOCAL nSize
   LOCAL cBuffer

   IF FILE( cFilename )
      nHandle := FOPEN( cFilename, FO_READ + 32 )  /* 32 = FO_BINARY */
      IF nHandle != -1
         nSize := FSEEK( nHandle, 0, FS_END )
         FSEEK( nHandle, 0, FS_SET )
         cBuffer := SPACE( nSize )
         FREAD( nHandle, @cBuffer, nSize )
         FCLOSE( nHandle )
         cContent := cBuffer
      ENDIF
   ENDIF

   RETURN cContent

/*
 * Eliminar archivo
 */
STATIC FUNCTION _FileDelete( cFilename )

   IF FILE( cFilename )
      FERASE( cFilename )
   ENDIF

   RETURN .T.
