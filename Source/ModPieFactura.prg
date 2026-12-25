/*
 * Proyecto: CFDI
 * Fichero: ModPieFactura.prg
 * Descripción:
 * Autor:
 * Fecha: 04/28/14
 */

#include "Xailer.ch"

CLASS TFormPieFactura FROM TForm

   COMPONENT oBV_Top
   COMPONENT oBV_Bottom
   COMPONENT oBrwPieFactura
   COMPONENT oBtnBmpOk
   COMPONENT oBtnBmpCancel
   COMPONENT oBtnBmpSave
   COMPONENT oBtnBmpAdd
   COMPONENT oBtnBmpDel
   COMPONENT oBtnBmpEdit
   COMPONENT oBrwPieFacturaColumn2
   COMPONENT oBrwPieFacturaColumn5
   COMPONENT oLabel1

   METHOD CreateForm()

   METHOD FormCheckState( oSender )
   METHOD FormInitialize( oSender )

   METHOD BtnBmpAddClick( oSender )

   METHOD BrwPieFacturaCreate( oSender )
   METHOD BrwPieFacturaKeyDown( oSender, nKey, nFlags )
   METHOD BrwPieFacturaPastEof( oSender )
   METHOD BrwPieFacturaPostEdit( oSender, lCanceled, nKey )

   METHOD AddNewRecord()
   METHOD BtnBmpDelClick( oSender )
   METHOD BtnBmpEditClick( oSender )
   METHOD BtnBmpCancelClick( oSender )

ENDCLASS

#include "ModPieFactura.xfm"

//------------------------------------------------------------------------------
METHOD BrwPieFacturaCreate( oSender ) CLASS TFormPieFactura
  oSender:oDataSet:= ::oParent:oSQLPieFactura
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormCheckState( oSender ) CLASS TFormPieFactura

   IF ::oParent:oSQLPieFactura:RecCount() > 0
      ::oBtnBmpDel:lEnabled:= .T.
      ::oBtnBmpEdit:lEnabled:= .T.
   ELSE
      ::oBtnBmpDel:lEnabled:= .F.
      ::oBtnBmpEdit:lEnabled:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormPieFactura

   ::oBtnBmpDel:lEnabled:= .F.
   ::oBtnBmpEdit:lEnabled:= .F.

   ::oBrwPieFactura:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBmpAddClick( oSender ) CLASS TFormPieFactura

   IF ::oParent:oSQLPieFactura:lOnAppend() .OR. ::oParent:oSQLPieFactura:lOnEdit()
      ::oParent:oSQLPieFactura:Cancel()
   ENDIF

   ::AddNewRecord(oSender)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPieFacturaKeyDown( oSender, nKey, nFlags ) CLASS TFormPieFactura

   IF nKey=45
      ::AddNewRecord()
   ENDIF
   IF nKey=46
      IF PreguntaGrande("¿Borrar?")
         ::oParent:oSQLPieFactura:Delete()
      ENDIF
   ENDIF
   IF nKey=13
      oSender:Edit()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPieFacturaPastEof( oSender ) CLASS TFormPieFactura

   IF ::oParent:oSQLPieFactura:lOnAppend() .OR. ::oParent:oSQLPieFactura:lOnEdit()
      ::oParent:oSQLPieFactura:Cancel()
   ENDIF
   ::AddNewRecord()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPieFacturaPostEdit( oSender, lCanceled, nKey ) CLASS TFormPieFactura

RETURN Nil

//------------------------------------------------------------------------------
METHOD AddNewRecord( oSender ) CLASS TFormPieFactura

   ::oParent:oSQLPieFactura:AddNew()
   ::oParent:oSQLPieFactura:id_empresa   := AppData:cIDCompany
   ::oParent:oSQLPieFactura:folio_factura:= ::oParent:oSQLFacturas:folio_factura
   ::oParent:oSQLPieFactura:Update()

   ::oBrwPieFactura:Edit()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnBmpDelClick( oSender ) CLASS TFormPieFactura

   IF ::oParent:oSQLPieFactura:lOnAppend() .OR. ::oParent:oSQLPieFactura:lOnEdit()
      ::oParent:oSQLPieFactura:Cancel()
   ENDIF
   IF PreguntaGrande("¿Borrar?")
      ::oParent:oSQLPieFactura:Delete()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBmpEditClick( oSender ) CLASS TFormPieFactura

   IF ::oParent:oSQLPieFactura:lOnAppend() .OR. ::oParent:oSQLPieFactura:lOnEdit()
      ::oParent:oSQLPieFactura:Cancel()
   ENDIF

   ::oBrwPieFactura:Edit()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBmpCancelClick( oSender ) CLASS TFormPieFactura

   IF ::oParent:oSQLPieFactura:lOnAppend() .OR. ::oParent:oSQLPieFactura:lOnEdit()
      ::oParent:oSQLPieFactura:Cancel()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
