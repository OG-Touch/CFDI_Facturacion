/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModMenuFacturas.prg
 * Descripción:
 * Autor:
 * Fecha: 26/04/2017
 */

#include "Xailer.ch"

CLASS TFormMenuFacturacion FROM TForm

   COMPONENT oBevel1
   COMPONENT oLabel1
   COMPONENT oBtnGeneral
   COMPONENT oBtnDelivery
   COMPONENT oBtnHotels
   COMPONENT oBtnBudget
   COMPONENT oBv_Exit
   COMPONENT oImgBack
   COMPONENT oBtnInterfazSIA
   COMPONENT oBtnZapaterias
   COMPONENT ocImg_Main
   COMPONENT oCircularImage1
   COMPONENT oCircularImage2

   METHOD CreateForm()
   METHOD ImgBackClick( oSender )
   METHOD BtnGeneralClick( oSender )
   METHOD BtnDeliveryClick( oSender )
   METHOD BtnHotelsClick( oSender )
   METHOD BtnBudgetClick( oSender )
   METHOD BtnInterfazSIAClick( oSender )

ENDCLASS

#include "ModMenuFacturas.xfm"

//------------------------------------------------------------------------------
METHOD ImgBackClick( oSender ) CLASS TFormMenuFacturacion
   ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGeneralClick( oSender ) CLASS TFormMenuFacturacion

  WITH OBJECT TFormFacturasGeneral()
       :nShowMode:= smMAXIMIZE
       :New()
       :Show()
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDeliveryClick( oSender ) CLASS TFormMenuFacturacion

  WITH OBJECT TFormFacturasFyV():New()
       :Show()
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnHotelsClick( oSender ) CLASS TFormMenuFacturacion

  WITH OBJECT TFormFacturasHotels():New()
       :Show()
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBudgetClick( oSender ) CLASS TFormMenuFacturacion

  WITH OBJECT TFormFacturasBudget():New()
       :Show()
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnInterfazSIAClick( oSender ) CLASS TFormMenuFacturacion
  WITH OBJECT TFormFacturaSIA():New()
       :Show()
  END WITH
RETURN Nil

//------------------------------------------------------------------------------
