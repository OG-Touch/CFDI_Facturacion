/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModSugerenciaSAT.prg
 * Descripción:
 * Autor:
 * Fecha: 29/05/2019
 */

#include "Xailer.ch"

CLASS TFormZoomCasos FROM TForm

   COMPONENT oBevel1
   COMPONENT oBevel2
   COMPONENT oBrwServicios
   COMPONENT oBtnBmp1
   COMPONENT oBtnBmp2
   COMPONENT oLB_Titulo
   COMPONENT oSQLSugerencias
   COMPONENT oBrwServiciosColumn3

   DATA oFontNegrita,oFontDescrip

   METHOD CreateForm()
   METHOD BrwServiciosColumn1DrawCell( oSender, @cText, @nClrText, @nClrPane, lHighLite, hDC, aRect )
   METHOD FormInitialize( oSender )

ENDCLASS

#include "ModSugerenciaSAT.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormZoomCasos

  ::oFontNegrita:= TFont():Create( "Droid Sans", 10, 0, 555 )
  ::oFontDescrip:= TFont():Create( "Droid Sans", 8, 0, 553 )
  ::oFontDescrip:lItalic:= .T.

   WITH OBJECT ::oSQLSugerencias
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM servicios_sugeridos_sat"
        :lOpen := .T.
        IF !:lOpen
           Wait_Off()
           AvisoGrande( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
              :cLastError, ;
              "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
   END WITH


RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwServiciosColumn1DrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormZoomCasos

  IF oSender:oDataField:Value!=NIL
     IF ::oSQLSugerencias:clave_sat=="**"
        nClrText:= 0x004080
        SelectObject( hDC, ::oFontNegrita:Handle )
     ENDIF
     IF ::oSQLSugerencias:clave_sat=="."
        SelectObject( hDC, ::oFontDescrip:Handle )
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
