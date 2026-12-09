/* Cambio de contraseña CxC - formulario independiente */

#include "Xailer.ch"
#include "Metro.ch"

CLASS TFormCambiarPasswordCxC FROM TForm

   COMPONENT oBevel3
   COMPONENT oBVBottom
   COMPONENT oBVLeft
   COMPONENT oBVTop
   COMPONENT oLabel1
   COMPONENT oLB_Empleado
   COMPONENT oLabel5
   COMPONENT oLabel6
   COMPONENT oBVSplitBottom
   COMPONENT oBVSplitLeft
   COMPONENT oBVSplitTop
   COMPONENT oBtnCancelar
   COMPONENT oBtnOk
   COMPONENT oBevel7
   COMPONENT oLabel3
   COMPONENT oED_Password1
   COMPONENT oBevel8
   COMPONENT oLabel4
   COMPONENT oED_Password2
   COMPONENT oCircularImage1
   COMPONENT oBevel9
   COMPONENT oLabel7
   COMPONENT oED_PasswordActual

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormShow( oSender )
   METHOD ED_Password2Exit( oSender, oNextCtl )
   METHOD BtnAceptarClick()

ENDCLASS

#include "ModCambiarPasswordCxC.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormCambiarPasswordCxC
   LOCAL oPicture

   ::oED_PasswordActual:Value := ""
   ::oED_Password1:Value := ""
   ::oED_Password2:Value := ""

   oPicture:= TPicture()
   oPicture:LoadFromFile(Application:cDirectory + "Bitmaps\logo.jpg",,.T.)
   ::oCircularImage1:oPicture:= oPicture

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormCambiarPasswordCxC
   ::oED_PasswordActual:SetFocus()
RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_Password2Exit( oSender, oNextCtl ) CLASS TFormCambiarPasswordCxC
RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormCambiarPasswordCxC

RETURN Nil

//------------------------------------------------------------------------------
