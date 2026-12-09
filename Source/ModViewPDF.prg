/*
 * Proyecto: FacturaCFDI
 * Fichero: ModViewPDF.prg
 * Descripción:
 * Autor:
 * Fecha: 01/06/14
 */

#include "Xailer.ch"

CLASS TFormViewPDF FROM TForm

   COMPONENT oOcx

   COMPONENT oBevel1
   COMPONENT oBevel2
   COMPONENT oToolBar1
   COMPONENT oNoEdit

   METHOD CreateForm()
   METHOD FormInitialize( oSender )

   METHOD WebBrowser1TitleChange( oSender, cText )
   METHOD DestroyOcx(oSender)

   METHOD ToolBar1Item2Click( oSender )
   METHOD FormClose( oSender, @lClose )


ENDCLASS

#include "ModViewPDF.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormViewPDF

   WITH OBJECT ::oOcx := TWebBrowser():New( Self )
        :nAlign := alCLIENT
        :TitleChange := "WebBrowser1TitleChange"
        // :Quit        := "DestroyOcx"
        :Create()
   END

RETURN Nil

//--------------------------------------------------------------------------
METHOD WebBrowser1TitleChange( oSender, cText ) CLASS TFormViewPDF

   oSender:oParent:cText := cText

RETURN Nil

//--------------------------------------------------------------------------
METHOD DestroyOcx( oSender, cText ) CLASS TFormViewPDF

  ::oOcx:= NIL

RETURN Nil

//------------------------------------------------------------------------------
METHOD ToolBar1Item2Click( oSender ) CLASS TFormViewPDF
   ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormViewPDF

   ::DestroyOcx()

RETURN Nil