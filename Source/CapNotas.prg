*
 * Proyecto: SoftAdmin
 * Fichero: CapNotas.prg
 * Descripción:
 * Autor:
 * Fecha: 08/02/2010
 */

#include "Xailer.ch"

CLASS TFormNotas FROM TForm

   COMPONENT oBevel1
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oNotas

   METHOD CreateForm()
   METHOD BtnBmp2Click( oSender )
   METHOD FormShow( oSender )

ENDCLASS

#include "CapNotas.xfm"

//------------------------------------------------------------------------------
METHOD BtnBmp2Click( oSender ) CLASS TFormNotas
  ::Close()
RETURN Nil

//------------------------------------------------------------------------------

METHOD FormShow( oSender ) CLASS TFormNotas
   LOCAL cNotas

   cNotas:= AllTrim(::oNotas:Value)
   IF cNotas == "Observaciones a la Factura"
      ::oNotas:lAutoSelect:= asSELECTALL
   ENDIF
   ::oNotas:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
