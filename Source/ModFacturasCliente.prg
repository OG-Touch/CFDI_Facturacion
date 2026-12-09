/*
 * Proyecto: TpvSoftAdmin
 * Fichero: ModImportarRemisiones.prg
 * Descripción:
 * Autor:
 * Fecha: 27/11/2012
 */

#include "Xailer.ch"

CLASS TFormImportaFacturas FROM TForm

   COMPONENT oBevel1
   COMPONENT oBevel4
   COMPONENT oBevel5
   COMPONENT oLabel1
   COMPONENT oBevel6
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oBrwVentasColumn1
   COMPONENT oBrwFiltroColumn2
   COMPONENT oBevel7
   COMPONENT oLabel23
   COMPONENT oDE_FechaFin
   COMPONENT oBtnRun
   COMPONENT oFolder
   COMPONENT oBrwFiltroColumn1
   COMPONENT oBrwFiltroColumn3
   COMPONENT oBrwFiltroColumn4
   COMPONENT oBrwFiltroColumn5
   COMPONENT oBrwFiltroColumn6
   COMPONENT oArrayBrowse1Column1
   COMPONENT oArrayBrowse1Column2
   COMPONENT oArrayBrowse1Column3
   COMPONENT oArrayBrowse1Column4
   COMPONENT oArrayBrowse1Column5
   COMPONENT oArrayBrowse1Column6
   COMPONENT oBrwVentasColumn4
   COMPONENT oLabel24
   COMPONENT oBrwPropinasColumn4
   COMPONENT oDE_FechaInicio
   COMPONENT oLB_Cliente
   COMPONENT oBrwFacturas
   COMPONENT oDBBrowse2Column1
   COMPONENT oDBBrowse2Column2
   COMPONENT oDBBrowse2Column3
   COMPONENT oDBBrowse2Column4
   COMPONENT oDBBrowse2Column5
   COMPONENT oDBBrowse2Column6
   COMPONENT oDBBrowse2Column7
   COMPONENT oDBBrowse2Column8
   COMPONENT oDBBrowse2Column9
   COMPONENT oFolderPage1
   COMPONENT oBrwFacturas

   DATA nSeleccionado

   METHOD CreateForm()
   METHOD BtnAceptarClick( oSender )
   METHOD BtnCancelarClick( oSender )

ENDCLASS

#include "ModFacturasCliente.xfm"

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormImportaFacturas
   ::nSeleccionado:= ::oBrwFacturas:nArrayAt
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelarClick( oSender ) CLASS TFormImportaFacturas
   ::nSeleccionado:= 0
RETURN Nil

//------------------------------------------------------------------------------
