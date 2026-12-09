/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModCancelarCFDI.prg
 * Descripción:
 * Autor:
 * Fecha: 01/02/2022
 */

#include "Xailer.ch"

CLASS TFormCancelarCFDI FROM TForm

   COMPONENT oBevel1
   COMPONENT oArrayBrowse1Column1
   COMPONENT oLabel1
   COMPONENT oBevel3
   COMPONENT oBtnSaveEnd
   COMPONENT oBtnCancel
   COMPONENT oBrwMotivos

   METHOD CreateForm()
   METHOD FormInitialize( oSender )

ENDCLASS

#include "ModCancelarCFDI.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormCancelarCFDI
   LOCAL aCancelar

   aCancelar:= { {"01", "Comprobante emitido con errores con relación", ;
                  "Cuando la factura generada contiene un error en la clave del producto, "+;
                  "valor unitario, descuento o cualquier otro dato, por lo que se debe "+;
                  "reexpedir. En este caso, primero se sustituye la factura y cuando se solicita "+;
                  "la cancelación, se incorpora el folio de la factura que sustituye a la cancelada" }, ;
                 {"02","Comprobante emitido con errores sin relación", ;
                   "Cuando la factura generada contiene un error en la clave del producto, "+;
                   "valor unitario, descuento o cualquier otro dato y no se requiera relacionar con otra "+;
                   "factura generada" }, ;
                 {"03", "No se llevó a cabo la operación", ;
                   "Cuando se facturó una operación que no se concreta"}, ;
                 {"04", "Operación nominativa relacionada en la factura global", ;
                   "Cuando se incluye una venta en la factura global de operaciones con el público en general"+;
                   "y posterior a ello, el cliente solicita su factura nominativa, lo que conlleva a cancelar "+;
                   "la factura global y reexpedirla, así como generar la factura nominativa al cliente" }}

  ::oBrwMotivos:aGridData:= AClone( aCancelar )
  ::oBrwMotivos:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
