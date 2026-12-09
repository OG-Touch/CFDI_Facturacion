/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModFacturasParaPagos.prg
 * Descripción:
 * Autor:
 * Fecha: 22/06/2022
 */

#include "Xailer.ch"

CLASS TFormFacturasPagos FROM TForm

   COMPONENT oBV_BtnsOkCancel
   COMPONENT oBtnOkDR
   COMPONENT oBtnUndoDR
   COMPONENT oBrwFacturasParaPagos
   COMPONENT oBevel1
   COMPONENT oLB_Cliente

   METHOD CreateForm()

ENDCLASS

#include "ModFacturasParaPagos.xfm"

//------------------------------------------------------------------------------
