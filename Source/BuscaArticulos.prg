/*
 * Proyecto: SoftAdmin
 * Fichero: BusArticulos.prg
 * Descripción:
 * Autor:
 * Fecha: 10/12/2009
 */

#include "Xailer.ch"

CLASS TFormBuscarCliente FROM TForm

   COMPONENT oGroupBox1
   COMPONENT oED_Clave
   COMPONENT oED_NombreCliente
   COMPONENT oBevel1
   COMPONENT oBtnBmpOk
   COMPONENT oBtnBmpCancel
   COMPONENT oSQLMarcas
   COMPONENT oSQLLineas
   COMPONENT oSQLDeptos
   COMPONENT oBevel2
   COMPONENT oBevel3
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oLabel3
   COMPONENT oED_UUID
   COMPONENT oLabel4
   COMPONENT oRM_TipoFactura
   COMPONENT oLabel5
   COMPONENT oED_Folio
   COMPONENT oLabel6
   COMPONENT oBevel76
   COMPONENT oNE_Vendedor
   COMPONENT oED_Vendedor
   COMPONENT oBevel77
   COMPONENT oLabel7
   COMPONENT oED_FechaInicial
   COMPONENT oLabel8
   COMPONENT oED_FechaFinal

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD ED_ClaveExit( oSender, oNextCtl )
   METHOD ED_NombreClienteExit( oSender, oNextCtl )
   METHOD ED_UUIDExit( oSender, oNextCtl )
   METHOD ED_VendedorBtnClick( oSender, Value )
   METHOD ED_VendedorExit( oSender, oNextCtl )

ENDCLASS

#include "BuscaArticulos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormBuscarCliente

  ::oRM_TipoFactura:nIndex:= 6
  ::oED_Clave:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ClaveExit( oSender, oNextCtl ) CLASS TFormBuscarCliente
   IF !Empty( oSender:value )
      ::oRM_TipoFactura:nIndex:= 0
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_NombreClienteExit( oSender, oNextCtl ) CLASS TFormBuscarCliente
   IF !Empty( oSender:value )
      ::oRM_TipoFactura:nIndex:= 0
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_UUIDExit( oSender, oNextCtl ) CLASS TFormBuscarCliente
   IF !Empty( oSender:value )
      ::oRM_TipoFactura:nIndex:= 0
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_VendedorBtnClick( oSender, Value ) CLASS TFormBuscarCliente

   WITH OBJECT TFormHlpEmpleados():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_Empleado
          ::oNE_Vendedor:Value:= :cNAME_Empleado
       ENDIF
   END WITH
   ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_VendedorExit( oSender, oNextCtl ) CLASS TFormBuscarCliente
  LOCAL cSQLQuery, cNombre

  cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados WHERE id_empleado='"+AllTrim(oSender:value)+"'"
  cNombre:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cNombre!=NIL .and. !Empty(cNombre)
     ::oNE_Vendedor:Value:= cNombre
  ELSE
     ::oNE_Vendedor:Value:= "EMPLEADO NO * EXISTE *"
  ENDIF
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
