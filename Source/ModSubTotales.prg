/*
 * Proyecto: CFDI
 * Fichero: ModSubTotales.prg
 * Descripción:
 * Autor:
 * Fecha: 18/03/2015
 */

#include "Xailer.ch"
#include "Metro.ch"

CLASS TFormSubTotales FROM TDarkForm

   COMPONENT oBevel2
   COMPONENT oBtnSave
   COMPONENT oBtnCancel
   COMPONENT oBevel91
   COMPONENT oLabel76
   COMPONENT oLabel77
   COMPONENT oLabel80
   COMPONENT oLabel79
   COMPONENT oLabel83
   COMPONENT oLabel78
   COMPONENT oBevel92
   COMPONENT oNE_Sumatoria
   COMPONENT oBevel93
   COMPONENT oNE_PorCienDescto
   COMPONENT oNE_ImporteDescuento
   COMPONENT oNE_SubDescuento
   COMPONENT oBevel94
   COMPONENT oNE_PorCienIVA
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_SubIVA
   COMPONENT oNE_TotalGeneral

   PROPERTY nSlide INIT aniCENTER

   METHOD CreateForm()

ENDCLASS

#include "ModSubTotales.xfm"

//------------------------------------------------------------------------------
