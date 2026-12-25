/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModVerHTML.prg
 * Descripción:
 * Autor:
 * Fecha: 31/10/2026
 */

#include "Xailer.ch"

CLASS TFormPreviewCorreo FROM TForm

   COMPONENT oWebView
   COMPONENT oBV_BottomPanel
   COMPONENT oBtnCerrar

   DATA cHTML

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormShow( oSender )

   METHOD CargarHTML()

ENDCLASS

#include "ModVerHTML.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormPreviewCorreo

   HB_SYMBOL_UNUSED( oSender )

   IF ! Empty( ::cHTML )
      ::oWebView:SetContent( ::cHTML )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormPreviewCorreo
   LOCAL cError := ""

   HB_SYMBOL_UNUSED( oSender )

   IF Empty( ::oWebView:cEdgeVersion )

      cError := ;
         "No se encontró WebView2Loader.dll en la carpeta de la aplicación."

   ELSEIF ! ::oWebView:IsInstalled()

      cError := ;
         "Microsoft WebView2 no se encuentra instalado en el equipo."

   ENDIF

   IF ! Empty( cError )
      AvisoGrande( cError, "Vista preliminar del correo" )
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CargarHTML() CLASS TFormPreviewCorreo

   IF ! Empty( ::cHTML )
      ::oWebView:SetContent( ::cHTML )
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
