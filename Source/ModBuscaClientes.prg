/*
 * Proyecto: OreganoGourmet, Software para Restaurantes. SoftAdmin
 * Fichero: SearchItems.prg
 * Descripción:
 * Autor: Gabriel Ornelas Mendoza
 * Fecha: 18/06/2013
 */

#include "Xailer.ch"

CLASS TFormBuscaClientes FROM TForm

   COMPONENT oGroupBox1
   COMPONENT oLabel1
   COMPONENT oCveItem
   COMPONENT oNomItem
   COMPONENT oLabel2
   COMPONENT oBevel1
   COMPONENT oBevel2
   COMPONENT oBtnBmpOk
   COMPONENT oBtnBmpCancel
   COMPONENT oTextoFechas

   METHOD CreateForm()

ENDCLASS

#include "ModBuscaClientes.xfm"

//------------------------------------------------------------------------------
