
/*
 * Proyecto: TpvComandero
 * Fichero: TpvReenviarComandas.prg
 * Descripción:
 * Autor:
 * Fecha: 06/05/2017
 */

#include "Xailer.ch"
#include "Metro.ch"

CLASS TFormImprimirCFDI FROM TForm

   COMPONENT oBV_Botones
   COMPONENT oBtnUnProducto
   COMPONENT oBtnResumenAcumulado
   COMPONENT oBevel1
   COMPONENT oBtnClose
   COMPONENT oBevel2

   DATA nQueSeImprime

   METHOD CreateForm()
   METHOD BtnUnProductoClick( oSender )
   METHOD BtnResumenAcumuladoClick( oSender )

ENDCLASS

#include "ModImprimirCartaRollo.xfm"

//------------------------------------------------------------------------------
METHOD BtnUnProductoClick( oSender ) CLASS TFormImprimirCFDI

  ::nQueSeImprime:= 888

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnResumenAcumuladoClick( oSender ) CLASS TFormImprimirCFDI

  ::nQueSeImprime:= 777

RETURN Nil

//------------------------------------------------------------------------------
