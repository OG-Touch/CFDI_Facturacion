/* Seguridad exclusiva de Cuentas por Cobrar. Xailer / Harbour */
#include "Xailer.ch"

#define CXC_RFC "MOEL950228RS9"
#define CXC_INICIAL "GML112026"

FUNCTION CxCCrearTabla()
   LOCAL cSQL

   cSQL := "CREATE TABLE IF NOT EXISTS seguridad_cxc (" + ;
        "rfc_empresa VARCHAR(13) NOT NULL PRIMARY KEY," + ;
        "password_hash CHAR(64) NOT NULL," + ;
        "password_salt CHAR(32) NOT NULL," + ;
        "fecha_modificacion DATETIME NULL DEFAULT NULL" + ;
        ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4"

   IF ValType( AppData:oMySQLMain ) != "O"
      RETURN .F.
   ENDIF
   AppData:oMySQLMain:Execute( cSQL )
   RETURN Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( ;
      "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema=DATABASE() AND table_name='seguridad_cxc'" ) ) ) == 1

FUNCTION CxCEscape( cTexto )
RETURN StrTran( cTexto, "'", "''" )

FUNCTION CxCLeerPassword()
   RETURN AppData:oMySQLMain:QueryValue( ;
      "SELECT password_hash FROM seguridad_cxc WHERE rfc_empresa='" + CXC_RFC + "' LIMIT 1" )

FUNCTION CxCComprobarPassword( cClave )
   LOCAL aDatos, cSQL, nCoincide
   IF ! CxCCrearTabla()
      RETURN .F.
   ENDIF
   aDatos := CxCLeerPassword()
   IF ValType( aDatos ) != "C" .OR. Empty( aDatos )
      RETURN cClave == CXC_INICIAL
   ENDIF
   cSQL := "SELECT COUNT(*) FROM seguridad_cxc WHERE rfc_empresa='" + CXC_RFC + ;
           "' AND password_hash=SHA2(CONCAT(password_salt,'" + CxCEscape( cClave ) + "'),256)"
   nCoincide := AppData:oMySQLMain:QueryValue( cSQL )
RETURN Val( hb_ValToStr( nCoincide ) ) == 1

FUNCTION CxCPedirPassword( cTitulo )
   LOCAL cClave := NIL
   WITH OBJECT TFormPassword():New()
      :cText := cTitulo
      :ShowModal()
      IF :nModalResult == mrOK
         cClave := :oEditPassword:Value
      ENDIF
      :End()
   END WITH
RETURN cClave

FUNCTION CxCValidarAcceso()
   LOCAL cClave := CxCPedirPassword( "Contraseña de Cuentas por Cobrar" )
   IF cClave == NIL
      RETURN .F.
   ENDIF
   IF ! CxCComprobarPassword( cClave )
      AvisoGrande( "Contraseña incorrecta", "Cuentas por Cobrar" )
      RETURN .F.
   ENDIF
RETURN .T.

FUNCTION CxCCambiarPassword()
   LOCAL cActual, cNueva, cConfirmar, cSQL, lAceptado := .F.

   WITH OBJECT TFormCambiarPasswordCxC():New()
      IF :ShowModal() == mrOK
         cActual    := AllTrim( :oED_PasswordActual:Value )
         cNueva     := AllTrim( :oED_Password1:Value )
         cConfirmar := AllTrim( :oED_Password2:Value )
         lAceptado := .T.
      ENDIF
      :End()
   END WITH

   IF ! lAceptado
      RETURN .F.
   ENDIF
   IF ! CxCComprobarPassword( cActual )
      AvisoGrande( "La contraseña actual no es correcta", "CxC" )
      RETURN .F.
   ENDIF
   IF Len( cNueva ) < 8
      AvisoGrande( "La nueva contraseña debe tener al menos 8 caracteres", "CxC" )
      RETURN .F.
   ENDIF
   IF cNueva != cConfirmar
      AvisoGrande( "Las contraseñas no coinciden", "CxC" )
      RETURN .F.
   ENDIF
   cSQL := "INSERT INTO seguridad_cxc (rfc_empresa,password_salt,password_hash) " + ;
           "SELECT '" + CXC_RFC + "',s.salt,SHA2(CONCAT(s.salt,'" + ;
           CxCEscape( cNueva ) + "'),256) FROM " + ;
           "(SELECT REPLACE(UUID(),'-','') AS salt) s " + ;
           "ON DUPLICATE KEY UPDATE password_salt=VALUES(password_salt)," + ;
           "password_hash=VALUES(password_hash),fecha_modificacion=NOW()"
   AppData:oMySQLMain:Execute( cSQL )
   IF ! CxCComprobarPassword( cNueva )
      AvisoGrande( "No se pudo guardar la contraseña", "CxC" )
      RETURN .F.
   ENDIF
   InfoGrande( "Contraseña de CxC actualizada", "CxC" )
RETURN .T.

/* RegisterHotKey entrega WM_HOTKEY al formulario incluso si WebView2 tiene foco. */
#pragma BEGINDUMP
#include <windows.h>
#include "hbapi.h"
HB_FUNC( CXC_REGHOTKEY )
{
   hb_retl( RegisterHotKey( (HWND)(HB_PTRUINT)hb_parnint(1), 0xC0C, MOD_CONTROL|MOD_ALT|MOD_SHIFT, VK_F12 ) != 0 );
}
HB_FUNC( CXC_UNREGHOTKEY )
{
   hb_retl( UnregisterHotKey( (HWND)(HB_PTRUINT)hb_parnint(1), 0xC0C ) != 0 );
}
#pragma ENDDUMP
