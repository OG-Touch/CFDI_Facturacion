/*
 * Proyecto: CFDI_OREGANO
 * Fichero: HelpTablaSAT.prg
 * Descripción:
 * Autor:
 * Fecha: 25/08/2017
 */

#include "Xailer.ch"

CLASS TFormArticuloSIA FROM TForm

   COMPONENT oBevel3
   COMPONENT oEditBuscar
   COMPONENT oBtnBuscar
   COMPONENT oRadioBuscar
   COMPONENT oFolderSAT
   COMPONENT oFolderPage1
   COMPONENT oBevel2
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oBrwUsoCFDIColumn1
   COMPONENT oDBBrowse1Column1
   COMPONENT oDBBrowse1Column2
   COMPONENT oBrwItemSIA
   COMPONENT oBrwItemSIAColumn1
   COMPONENT oBrwItemSIAColumn2
   COMPONENT oBrwItemSIAColumn3
   COMPONENT oBrwItemSIAColumn4
   COMPONENT oBrwItemSIAColumn5

   DATA cID_Item,cNOM_Item,nPU_Item,cUNI_Item,cInterfaz,cUni_SAT,cClave_SAT

   METHOD CreateForm()
   METHOD BtnBuscarClick( oSender )
   METHOD BtnAceptarClick( oSender )
   METHOD BtnCancelarClick( oSender )
   METHOD FormInitialize( oSender )
   METHOD BrwArticulosKeyDown( oSender, nKey, nFlags )
   METHOD BrwItemSIADblClick( oSender, nKeys, nCol, nRow )
   METHOD RadioBuscarChange( oSender, nIndex, nOldIndex )

ENDCLASS

#include "HelpTablaSIA.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormArticuloSIA

     WITH OBJECT ::oBrwItemSIA
          IF ::cInterfaz=="ITEMS"
             :aCols[1]:oDataField:= "codigo"
             IF AppData:oDbfDSItems:FieldExist("descripcio")
                :aCols[2]:oDataField:= "descripcio"
             ELSE
                :aCols[2]:oDataField:= "articulo"
             ENDIF
          ELSE
             :aCols[1]:oDataField:= "lcodigo1"
             :aCols[2]:oDataField:= "titulo"
          ENDIF
          :Refresh()
     END WITH
     Wait_Off()
     ::oBrwItemSIA:oDataSet:= AppData:oDbfDSItems
     IF !Empty(AllTrim(::oEditBuscar:Value))
        ::oBrwItemSIA:SetFocus(.T.)
     ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBuscarClick( oSender ) CLASS TFormArticuloSIA

  Wait_On("Buscando artículo... por favor espere un momento" )
  AppData:oDbfDSItems:Seek( ::oEditBuscar:Value, .T. )
  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormArticuloSIA

   IF ::cInterfaz=="ITEMS"
      ::cID_Item := AppData:oDbfDSItems:codigo
      IF AppData:oDbfDSItems:FieldExist("descripcio")
         ::cNOM_Item:= AppData:oDbfDSItems:descripcio
      ELSE
         ::cNOM_Item:= AppData:oDbfDSItems:articulo
      ENDIF
      ::nPU_Item := AppData:oDbfDSItems:precio
      ::cUNI_Item:= "No Aplica"
      ::nPU_Item := AppData:oDbfDSItems:precio
      ::cUni_SAT := AppData:oDbfDSItems:unidad_sat
      ::cClave_SAT:= AppData:oDbfDSItems:clave_sat
   ELSE
      ::cID_Item := AppData:oDbfDSItems:lcodigo1
      ::cNOM_Item:= AppData:oDbfDSItems:titulo
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelarClick( oSender ) CLASS TFormArticuloSIA
  ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwArticulosKeyDown( oSender, nKey, nFlags ) CLASS TFormArticuloSIA

   IF nKey == VK_RETURN
      PostMessage( ::oBtnAceptar:Handle, WM_KEYDOWN, VK_RETURN, 0 )
   ENDIF
  // megadisco.xyz
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwItemSIADblClick( oSender, nKeys, nCol, nRow ) CLASS TFormArticuloSIA
    ::oBtnAceptar:SetFocus(.T.)
    ::oBtnAceptar:Click()
RETURN Nil

//------------------------------------------------------------------------------
METHOD RadioBuscarChange( oSender, nIndex, nOldIndex ) CLASS TFormArticuloSIA
  AppData:oDbfDSItems:OrdSetFocus(nIndex)
RETURN Nil

//------------------------------------------------------------------------------
