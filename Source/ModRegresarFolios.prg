/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModRangoDeFechas.prg
 * Descripción:
 * Autor:
 * Fecha: 30/04/2022
 */

#include "Xailer.ch"

CLASS TFormRegresarFolios FROM TForm

   COMPONENT oGroupBox1
   COMPONENT oBevel1
   COMPONENT oBtnCancelar
   COMPONENT oBtnAceptar
   COMPONENT oBevel2
   COMPONENT oLabel1
   COMPONENT oED_FechaUno
   COMPONENT oBevel3
   COMPONENT oChkCash
   COMPONENT oChkCredito
   COMPONENT oChkDebito
   COMPONENT oChkTranser
   COMPONENT oChkAll

   METHOD CreateForm()
   METHOD ChkAllChange( oSender )
   METHOD FormInitialize( oSender )
   METHOD ED_FechaUnoExit( oSender, oNextCtl )
   METHOD ChkCashChange( oSender )
   METHOD ChkCreditoChange( oSender )
   METHOD ChkDebitoChange( oSender )
   METHOD ChkTranserChange( oSender )

ENDCLASS

#include "ModRegresarFolios.xfm"

//------------------------------------------------------------------------------
METHOD ChkAllChange( oSender ) CLASS TFormRegresarFolios
   ::oChkCash:lChecked:= !::oChkCash:lChecked
   ::oChkCredito:lChecked:= !::oChkCredito:lChecked
   ::oChkDebito:lChecked:= !::oChkDebito:lChecked
   ::oChkTranser:lChecked:= !::oChkTranser:lChecked
   IF oSender:lChecked
      ::oBtnAceptar:SetFocus(.T.)
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormRegresarFolios
   ::oED_FechaUno:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaUnoExit( oSender, oNextCtl ) CLASS TFormRegresarFolios
   ::oChkCash:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkCashChange( oSender ) CLASS TFormRegresarFolios
   IF oSender:lChecked
      ::oBtnAceptar:SetFocus(.T.)
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkCreditoChange( oSender ) CLASS TFormRegresarFolios
   IF oSender:lChecked
      ::oBtnAceptar:SetFocus(.T.)
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkDebitoChange( oSender ) CLASS TFormRegresarFolios
   IF oSender:lChecked
      ::oBtnAceptar:SetFocus(.T.)
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkTranserChange( oSender ) CLASS TFormRegresarFolios
   IF oSender:lChecked
      ::oBtnAceptar:SetFocus(.T.)
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
