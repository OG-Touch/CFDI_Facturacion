/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModWhatsApp.prg
 * Descripción:
 * Autor:
 * Fecha: 22/01/2026
 */

#include "Xailer.ch"

CLASS TFormSendWhatsApp FROM TDarkForm

   COMPONENT oGroupBoxMod1
   COMPONENT oBevel1
   COMPONENT oED_Pais
   COMPONENT oLabel54
   COMPONENT oLsB_Adjuntos
   COMPONENT oBevel2
   COMPONENT oBtnSend
   COMPONENT oBtnCancel
   COMPONENT oED_Telefono
   COMPONENT oED_Factura
   COMPONENT oLabel55
   COMPONENT oED_Empresa
   COMPONENT oMEM_Adjuntos

   METHOD CreateForm()
   METHOD BtnSendClick( oSender )
   METHOD FormShow( oSender )

ENDCLASS

#include "ModWhatsApp.xfm"

//------------------------------------------------------------------------------
METHOD BtnSendClick( oSender ) CLASS TFormSendWhatsApp
   LOCAL cBodyEmail

   cBodyEmail:= AllTrim(::oED_Empresa:Value)+ " Le envía CFDI con Folio interno: " + AllTrim(::oED_Factura:Value)
   cBodyEmail:= hb_utf8tostr( hb_oemtoansi(cBodyEmail))

   zWhatsApp("+52"+AllTrim(::oED_Telefono:Value), cBodyEmail , ::oLsB_Adjuntos:aItems )

   ::Close()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormSendWhatsApp
   LOCAL nFile

   Wait_Off()
   ::Enable()
   FOR nFile:= 1 TO Len( ::oLsB_Adjuntos:aItems )
       ::oMEM_Adjuntos:Value =+ ::oLsB_Adjuntos:aItems[nFile] + CRLF
   NEXT
   ::oED_Factura:Value:= AllTrim(::oParent:oParent:oSQLHistorico:FOLIO_FACTURA )
   ::oED_Empresa:Value:= ::oParent:oParent:oSQLEmpresas:NOMBRE_COMERCIAL
   ::oED_Empresa:lEnabled:= .F.
   ::oMEM_Adjuntos:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
