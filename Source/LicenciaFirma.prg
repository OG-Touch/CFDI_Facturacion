/*
 * LicenciaFirma.prg
 * Firma y lectura de las licencias de modulos (CxC). Lo comparten el sistema
 * (para verificar) y GeneraLicencia (para firmar), asi nunca difieren.
 *
 * Clave: RFC-MODULO-AAAAMMDD-VERSION-FIRMA
 *   Ejemplo: XIA190128J61-CXC-20271231-1-<64 caracteres hex>
 *
 * Version 1: FIRMA = HMAC-SHA256( "RFC|MODULO|AAAAMMDD|1", secreto ) en hex.
 *            El secreto sale de LicenciaSecreto() (LicenciaSecreto.prg, que
 *            NO va al repositorio).
 * Version 2 (futura): firma con llave publica. LicenciaLeer() ya distingue la
 *            version, asi que las claves v1 siguen siendo validas.
 */
#include "Xailer.ch"

//------------------------------------------------------------------------------
// Genera la clave. dVence: fecha de vencimiento. nVersion: 1.
FUNCTION LicenciaFirmar( cRfc, cModulo, dVence, nVersion )
   LOCAL cDatos

   cRfc    := Upper( AllTrim( hb_ValToStr( cRfc ) ) )
   cModulo := Upper( AllTrim( hb_ValToStr( cModulo ) ) )
   nVersion:= IIF( HB_ISNUMERIC( nVersion ), nVersion, 1 )

   IF nVersion != 1 .OR. Empty( cRfc ) .OR. Empty( cModulo ) .OR. ;
      ValType( dVence ) != "D" .OR. Empty( dVence )
      RETURN ""
   ENDIF

   cDatos := LicenciaDatos( cRfc, cModulo, DToS( dVence ), nVersion )
   RETURN cRfc + "-" + cModulo + "-" + DToS( dVence ) + "-" + hb_NToS( nVersion ) + "-" + ;
          LicenciaHmacV1( cDatos )

//------------------------------------------------------------------------------
// Lee y verifica una clave. Regresa hash:
//   ok (firma correcta), rfc, modulo, vence (fecha), version, motivo (si no ok).
// No revisa el RFC de la empresa ni la fecha de hoy: eso lo hace quien la usa.
FUNCTION LicenciaLeer( cClave )
   LOCAL hLic := { "ok" => .F., "rfc" => "", "modulo" => "", "vence" => CToD( "" ), ;
                   "version" => 0, "motivo" => "" }
   LOCAL aPartes, cFirma

   cClave := Upper( AllTrim( StrTran( StrTran( StrTran( hb_ValToStr( cClave ), ;
                    Chr( 13 ), "" ), Chr( 10 ), "" ), " ", "" ) ) )
   aPartes := hb_ATokens( cClave, "-" )
   IF Len( aPartes ) != 5
      hLic[ "motivo" ] := "La clave no tiene el formato esperado."
      RETURN hLic
   ENDIF

   hLic[ "rfc" ]     := aPartes[ 1 ]
   hLic[ "modulo" ]  := aPartes[ 2 ]
   hLic[ "vence" ]   := SToD( aPartes[ 3 ] )
   hLic[ "version" ] := Val( aPartes[ 4 ] )
   cFirma            := aPartes[ 5 ]

   IF Empty( hLic[ "vence" ] ) .OR. !( DToS( hLic[ "vence" ] ) == aPartes[ 3 ] )
      hLic[ "motivo" ] := "La fecha de vencimiento de la clave no es válida."
      RETURN hLic
   ENDIF

   DO CASE
   CASE hLic[ "version" ] == 1
      IF LicenciaHmacV1( LicenciaDatos( hLic[ "rfc" ], hLic[ "modulo" ], aPartes[ 3 ], 1 ) ) == cFirma
         hLic[ "ok" ] := .T.
      ELSE
         hLic[ "motivo" ] := "La firma de la clave no es válida."
      ENDIF
   OTHERWISE
      hLic[ "motivo" ] := "Versión de licencia no soportada por este sistema."
   ENDCASE

   RETURN hLic

//------------------------------------------------------------------------------
STATIC FUNCTION LicenciaDatos( cRfc, cModulo, cVence, nVersion )
   RETURN cRfc + "|" + cModulo + "|" + cVence + "|" + hb_NToS( nVersion )

// HMAC-SHA256 en hexadecimal mayusculas (64 caracteres).
STATIC FUNCTION LicenciaHmacV1( cDatos )
   LOCAL cHmac := HB_HMAC_SHA256( cDatos, LicenciaSecreto() )
   IF Len( cHmac ) == 32                 // si la funcion regresa binario
      cHmac := hb_StrToHex( cHmac )
   ENDIF
   RETURN Upper( cHmac )
