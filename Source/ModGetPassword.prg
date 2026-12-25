/*
 * Proyecto: TpvSoftAdmin
 * Fichero: ModGetPassword.prg
 * DescripciÛn:
 * Autor:
 * Fecha: 03/17/14
 */

#include "Xailer.ch"

CLASS TFormPassword FROM TForm

   COMPONENT oLabel1
   COMPONENT oEditPassword
   COMPONENT oBevel1
   COMPONENT oBevel2
   COMPONENT oBevel3
   COMPONENT oBtnBmp2
   COMPONENT oBtnBmp1
   COMPONENT oLB_cCaption

   METHOD CreateForm()
   METHOD WMSysKeyDown()

ENDCLASS

#include "ModGetPassword.xfm"

//------------------------------------------------------------------------------
METHOD WMSysKeyDown( nKey, nFlags ) CLASS TFormPassword
//------------------------------------------------------------------------------

   IF nKey == Asc( "M" )
      IF lGetKeyState( VK_CONTROL )
         // Ctrl + Alt + A
         AvisoGrande( 'Ctrl + Alt + M' )
         IF Asc( "O" )
            // Ctrl + Alt + M + O
            AvisoGrande( 'Ctrl + Alt + M + O' )
         ENDIF
      ENDIF
   ENDIF

RETURN ::Super:WMSysKeyDown( nKey, nFlags )

//---------------------------------------------------------- --------------------
// Ajusta cString con espacios a la derecha para que su longitud sea m˙ltiplo de 16
FUNCTION Pad16( cString, cChar )
   LOCAL nLen := Len( cString )
   LOCAL nPad := iif( ( nLen % 16 ) = 0 , 0 , 16 - ( nLen % 16 ) )
   DEFAULT cChar TO " "

RETURN PadR( cString, nLen + nPad, cChar )

/*
cTexto - Texto a encriptar
nLong - Longitud m·xima del texto a encriptar.
cKey - Llave de encripciÛn
   Dependiendo de la longitud m·xima del texto a encriptar, deber· ser el tamaÒo del
   campo dentro del DBF que almacenar· el texto encriptado y hexadecimal. En la
   siguiente tabla se muestran algunos rangos.
LONG.MAX.
De Hasta TAMA—O MINIMO DEL CAMPO DONDE SE ALMACENARÌÅ EL TEXTO ENCRIPTADO
== ===== ============================================================ ===
01_16_____032
17_32_____064
33_48_____096
49_64_____128
65_80_____160
81_96_____192
.._.._____...
*/
//---------------------------------------------------------- --------------------
FUNCTION Encryptar256(cTexto, nLong, cKey)
   cTexto = PadR( cTexto, nLong , " ")
   cTexto = Pad16( cTexto )
RETURN StringToHex( XA_AES256Encrypt( cTexto, cKey ) )

//---------------------------------------------------------- --------------------
FUNCTION Decryptar256(cEncript, nLong, cKey)
RETURN SubStr(XA_AES256Decrypt( HexToString( cEncript ), cKey ), 1, nLong)

//------------------------------------------------------------------------------
