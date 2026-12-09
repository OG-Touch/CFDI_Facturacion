/*
 * Proyecto: TpvShavedRefined
 * Fichero: ModRangosFechas.prg
 * Descripción:
 * Autor:
 * Fecha: 26/06/2019
 */

#include "Xailer.ch"

CLASS TFormRangoFechas FROM TForm

   COMPONENT oBevel1
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oGroupBox1
   COMPONENT oBevel2
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oBevel3
   COMPONENT oED_FechaFactura
   COMPONENT oNE_TimeFactura
   COMPONENT oLabel3
   COMPONENT oLabel4
   COMPONENT oNE_FolioActual
   COMPONENT oED_NuevoFolio
   COMPONENT oChkNuevoFolio

   DATA cSerieFactura,cMedicos

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD ChkNuevoFolioChange( oSender )
   METHOD BtnAceptarClick( oSender )
   METHOD ED_NuevoFolioExit( oSender, oNextCtl )

ENDCLASS

#include "ModRangoFechas.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormRangoFechas
   ::oED_NuevoFolio:lEnabled:= .F.
   ::oED_FechaFactura:SetFocus(.T.)
   ::cMedicos:= "NO"
RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkNuevoFolioChange( oSender ) CLASS TFormRangoFechas
   IF oSender:lChecked
      ::oED_NuevoFolio:lEnabled:= .T.
      ::oED_NuevoFolio:SetFocus()
   ELSE
      ::oED_NuevoFolio:lEnabled:= .F.
      ::oED_NuevoFolio:Value:= ""
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormRangoFechas
  LOCAL cSQLQuery,cFolio

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_NuevoFolioExit( oSender, oNextCtl ) CLASS TFormRangoFechas

   IF !EMPTY(::cSerieFactura)
      ::oED_NuevoFolio:Value:= AllTrim(::cSerieFactura)+;
                                      StrZero(oSender:value,8)
   ELSE
      ::oED_NuevoFolio:Value:= StrZero(oSender:value,8)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
