/*
 * Proyecto: ZeaSoftware2
 * Fichero: zWhatsApp.prg
 * Descripción:
 * Autor:
 * Fecha: 12/06/2019
'Copiar la imagen (Revisar el nombre de la imagen)
ActiveSheet.Shapes.Range(Array("Picture 3")).Select
Selection.Copy
ThisWorkbook.FollowHyperlink "https://web.whatsapp.com/send?phone=%" & NumCelular & "&text=" & Mensaje '& "&app_absent=1&send=1"
Application.Wait (Now() + TimeValue("00:00:10")) 'Tiempo de espera
'Copiamos la imagen
Call SendKeys("^v", True)
Application.Wait (Now() + TimeValue("00:00:05"))
VBA.SendKeys "~", True  ' Presione Enter
Application.Wait (Now() + TimeValue("00:00:02")) 'Tiempo de espera
VBA.SendKeys "^w", True  'Ctrl + W
VBA.SendKeys "~", True  ' Presione Enter

      oClp:Empty()
      oClp:SetText( cBuffer )
      WITH OBJECT oExcel
         :oAS:Cell(nRow, 1):Select()
         :Paste() // :Range( "A" + lTrim( zStr( nRow ) ) ) )
      END WITH
      cBuffer := ""
      oClp:Clear()

 */

#include "Xailer.ch"

//* by: Xevi Comas
Function zWhatsApp(cCelPhone, cMensaje, aArchivos)
   Local oShell, cComando, cArchivo, e
   Local oClp := TClipboard():Create( QSelf() )

   IF ( Empty(cCelPhone) )
     Return ( Nil )
   End

   cCelPhone := StrTran( cCelPhone, "+", "")
   cCelPhone := StrTran( cCelPhone, "-", "")
   cCelPhone := StrTran( cCelPhone, "(", "")
   cCelPhone := StrTran( cCelPhone, ")", "")

   IF cMensaje==NIL
      cMensaje:= ""
   ENDIF

   IF aArchivos==NIL
      aArchivos:= {}
   ENDIF

   TRY
     cComando := "whatsapp://send?phone=" + cCelPhone
     If !Empty(cMensaje)
       cComando += "&text=" + cMensaje
     End
     cComando := StrTran(cComando, " ", "%20")
     oShell := CreateObject( "WScript.Shell" )
     oShell:run(cComando)
     Sleep(1000)
     oShell:SendKeys("{ENTER}")
     Sleep(1000)

     For Each cArchivo In aArchivos
       oClp:Empty()
       oClp:SetDropFiles(cArchivo)
       Sleep(1250)
       oShell:SendKeys("^v")
       Sleep(1250)
       oShell:SendKeys("{ENTER}")
       Sleep(1250)
       oShell:SendKeys("{ENTER}")
       Sleep(1250)
     Next

     IF ( Empty(aArchivos) )
       oShell:SendKeys("{ENTER}")
     End
     oClp:close()

   CATCH e
      TRY
         cComando := "https://web.whatsapp.com/send?phone=" + cCelPhone
         If !Empty(cMensaje)
          cComando += "&text=" + cMensaje
         End
         cComando := StrTran(cComando, " ", "%20")
         oShell := CreateObject( "WScript.Shell" )
         oShell:run(cComando)
         oShell:SendKeys("+({TAB})")
         oClp:close()
      CATCH
      END
   END

Return ( Nil )