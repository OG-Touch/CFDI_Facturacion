/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModVisorPDF.prg
 * Descripción:
 * Autor:
 * Fecha: 15/02/2021
 */

#include "Xailer.ch"

CLASS TFormViewPDF FROM TForm

   COMPONENT oSumatraViewer

   DATA cFilePDF
   METHOD CreateForm()
   METHOD FormShow( oSender )

ENDCLASS

#include "ModVisorPDF.xfm"

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormViewPDF
   ::oSumatraViewer:nInitialZoom:= 90
   ::oSumatraViewer:cFilename := ::cFilePDF
   Wait_Off()
RETURN Nil

//------------------------------------------------------------------------------
