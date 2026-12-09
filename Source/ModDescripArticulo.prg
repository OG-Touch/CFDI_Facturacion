/*
 * Proyecto: CFDI
 * Fichero: ModDescripArticulo.prg
 * Descripción:
 * Autor:
 * Fecha: 21/10/2014
 */

#include "Xailer.ch"

CLASS TFormDescripItems FROM TForm

   COMPONENT oGroupBox1
   COMPONENT oGroupBox2
   COMPONENT oMEMO_Nombre
   COMPONENT oMEMO_Descripcion
   COMPONENT oBevel1
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oLabel1

   METHOD CreateForm()

ENDCLASS

#include "ModDescripArticulo.xfm"


//------------------------------------------------------------------------------
