/*
 * Proyecto: CFDI
 * Fichero: BrwCatalogoSAT.prg
 * Descripción:
 * Autor:
 * Fecha: 07/02/2017
 */

#include "Xailer.ch"

CLASS TFormCatalogoSAT FROM TForm

   COMPONENT oExplorerBar1
   COMPONENT oOptionList1
   COMPONENT oOptionList1Item11
   COMPONENT oOptionList1Item23
   COMPONENT oPagesSAT
   COMPONENT oPageAduanas
   COMPONENT oPageProductos
   COMPONENT oPageUnidades
   COMPONENT oPageCodigos
   COMPONENT oPageFormasPago
   COMPONENT oSplitter1
   COMPONENT oBV_Titulo
   COMPONENT oLabel64
   COMPONENT oBevel1
   COMPONENT oLB_Titulos
   COMPONENT oBevel2
   COMPONENT oBevel5
   COMPONENT oLabel65
   COMPONENT oBevel6
   COMPONENT oBevel7
   COMPONENT oLabel66
   COMPONENT oBevel8
   COMPONENT oBevel9
   COMPONENT oLabel67
   COMPONENT oBrwAduanas
   COMPONENT oBrwPedimentos
   COMPONENT oBrwPatentes

   METHOD CreateForm()
   METHOD CatAduanas( oSender )
   METHOD FormInitialize( oSender )
   METHOD FormClose( oSender, @lClose )

ENDCLASS

#include "BrwCatalogoSAT.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormCatalogoSAT
  LOCAL aPage

  FOR EACH aPage IN ::oPagesSAT:aItems
      aPage:Hide()
  NEXT

RETURN Nil

//------------------------------------------------------------------------------
METHOD CatAduanas( oSender ) CLASS TFormCatalogoSAT

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormCatalogoSAT
   ::oParent:oTabsMenu:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
