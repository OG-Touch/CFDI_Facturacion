/*
 * Proyecto: CFDI
 * Fichero: AbcNominas.prg
 * Descripción:
 * Autor:
 * Fecha: 15/05/2014
 */

#include "Xailer.ch"

CLASS TFormAbcNominas FROM TForm

   COMPONENT oGroupBox1
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oDBEdit1
   COMPONENT oDBEdit2
   COMPONENT oGroupBox2
   COMPONENT oBevel1
   COMPONENT oLabel3
   COMPONENT oLabel4
   COMPONENT oLabel5
   COMPONENT oLabel6
   COMPONENT oLabel7
   COMPONENT oCbxTipoNomina
   COMPONENT oDBDateEdit1
   COMPONENT oDBDateEdit2
   COMPONENT oLabel8
   COMPONENT oCbxFormaPago
   COMPONENT oCbxMetodoPago
   COMPONENT oDBEdit3
   COMPONENT oBtnBmpSave
   COMPONENT oBtnBmpCancel
   COMPONENT oLabel9
   COMPONENT oDBDateEdit3

   DATA oSQLData

   METHOD CreateForm()
   METHOD CreateDS( oSender )
   METHOD FormInitialize( oSender )

ENDCLASS

#include "AbcNominas.xfm"

//------------------------------------------------------------------------------
METHOD CreateDS( oSender ) CLASS TFormAbcNominas
  oSender:oDataSet:= ::oSQLData
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormAbcNominas

  WITH OBJECT ::oCbxTipoNomina
       :aItems     := { "Semanal", "Catorcenal", "Quincenal" }
       :aItemsBound:= { "Semanal", "Catorcenal", "Quincenal" }
  END WITH

  WITH OBJECT ::oCbxMetodoPago
       ::oCbxMetodoPago:aItems:= { "Depósito en Cuenta", ;
                                   "Transferencia electrónica", ;
                                   "Cheque Nominativo", ;
                                   "Efectivo", ;
                                   "Tarjeta de Crédito", ;
                                   "Tarjeta de Débito", ;
                                   "Tarjeta de Servicio", ;
                                   "Monedero Electrónico", ;
                                   "No Identificado" }

       ::oCbxMetodoPago:aItemsBound:= { "Depósito en Cuenta", ;
                                   "Transferencia electrónica", ;
                                   "Cheque Nominativo", ;
                                   "Efectivo", ;
                                   "Tarjeta de Crédito", ;
                                   "Tarjeta de Débito", ;
                                   "Tarjeta de Servicio", ;
                                   "Monedero Electrónico", ;
                                   "No Identificado"}
  END WITH
  WITH OBJECT ::oCbxFormaPago
       :aItems     := { "Pago en una sola exhibición", "Parcialidades" }
       :aItemsBound:= { "Pago en una sola exhibición", "Parcialidades" }
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
