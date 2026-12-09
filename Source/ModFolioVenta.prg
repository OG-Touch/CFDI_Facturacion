/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModFolioVenta.prg
 * Descripción:
 * Autor:
 * Fecha: 29/05/2018
 */

#include "Xailer.ch"

CLASS TFormFolioVenta FROM TForm

   COMPONENT oBevel3
   COMPONENT oBevel4
   COMPONENT oLabel34
   COMPONENT oBtnOk
   COMPONENT oBtnCancelar
   COMPONENT oLabel36
   COMPONENT oBevel5
   COMPONENT oBevel6
   COMPONENT oLabel37
   COMPONENT oLabel35
   COMPONENT oED_FolioTicket
   COMPONENT oED_FechaTicket

   METHOD CreateForm()
   METHOD FormInitialize( oSender )

ENDCLASS

#include "ModFolioVenta.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFolioVenta
   ::oED_FechaTicket:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
