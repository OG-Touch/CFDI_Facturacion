/*
 * Proyecto: TpvComandero
 * Fichero: AbcLineasSubLineas.prg
 * Descripción:
 * Autor:
 * Fecha: 04/06/2016
 */

#include "Xailer.ch"

CLASS TFormHlpEmpleados FROM TForm

   COMPONENT oBrwIngredientesColumn1
   COMPONENT oBrwIngredientesColumn2
   COMPONENT oBevel2
   COMPONENT oBevel1
   COMPONENT oBrwEmpleados
   COMPONENT oBevel4
   COMPONENT oBevel6
   COMPONENT oBtnAdd
   COMPONENT oBtnEdit
   COMPONENT oBtnDel
   COMPONENT oGB_Datos
   COMPONENT oBV_OkCancel
   COMPONENT oBtnOk
   COMPONENT oBtnUndo
   COMPONENT oSQLEmpleados
   COMPONENT oLabel8
   COMPONENT oLabel9
   COMPONENT oLabel10
   COMPONENT oLabel12
   COMPONENT oLabel13
   COMPONENT oLabel11
   COMPONENT oLabel20
   COMPONENT oLabel22
   COMPONENT oEmail
   COMPONENT oTelefono
   COMPONENT oRFC
   COMPONENT oCiudad
   COMPONENT oColonia
   COMPONENT oDomicilio
   COMPONENT oNombre
   COMPONENT oClave
   COMPONENT oCP
   COMPONENT oLabel14
   COMPONENT oCURP
   COMPONENT oMovil
   COMPONENT oLabel21
   COMPONENT oLabel16
   COMPONENT oBV_Grabar
   COMPONENT oBtnGrabar
   COMPONENT oBtnUndo
   COMPONENT oLabel23
   COMPONENT oED_Comision
   COMPONENT oRadComision
   COMPONENT oBrwEmpleadosColumn2
   COMPONENT oBrwEmpleadosColumn1

   DATA cID_Empleado,cNAME_Empleado,cCEL_Empleado,cEMAIL_Empleado,nComision

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnAddClick( oSender )
   METHOD BtnEditClick( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnOkClick( oSender )
   METHOD BtnUndoClick( oSender )
   METHOD BtnGrabarClick( oSender )
   METHOD BrwEmpleadosChar( oSender, nKey, nFlags )

ENDCLASS

#include "HelpEmpleados.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormHlpEmpleados
  LOCAL cSQLQuery, aBodegas

  WITH OBJECT ::oSQLEmpleados
       :oDataSource:= AppData:oMySqlMain
       :cSelect    := "SELECT * FROM cat_empleados ORDER BY id_empleado"
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          AvisoGrande( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
  END
  ::oBrwEmpleados:SetFocus()
   ::oGB_Datos:lEnabled:= .F.
   ::oBV_Grabar:lEnabled:= .F.
   ::oBrwEmpleados:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddClick( oSender ) CLASS TFormHlpEmpleados
   LOCAL cSQLQuery

   cSQLQuery:= "SELECT id_empleado FROM cat_empleados WHERE id_empleado='"

   ::oBV_OkCancel:lEnabled:= .F.
   ::oBV_Grabar:lEnabled:= .T.
   ::oGB_Datos:lEnabled:= .T.
   ::oSQLEmpleados:AddNew()
   ::oSQLEmpleados:comision_ventas:= 0.00
   ::oRadComision:nIndex:= 0
   ::oSQLEmpleados:id_empleado:= nLastRecno(::oSQLEmpleados, cSQLQuery, 5 )
   ::oNombre:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditClick( oSender ) CLASS TFormHlpEmpleados

   ::oBV_OkCancel:lEnabled:= .F.
   ::oBV_Grabar:lEnabled:= .T.
   ::oGB_Datos:lEnabled:= .T.
   ::oSQLEmpleados:Edit()
   ::oNombre:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormHlpEmpleados

  IF MsgBoxOG( "Eliminar Vendedores", ;
               "Desea eliminar el <Vendedor> Seleccionado"+CRLF+ ;
               ::oSQLEmpleados:nombre_empleado,,"YESNO")
     ::oSQLEmpleados:Delete()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkClick( oSender ) CLASS TFormHlpEmpleados
    ::cID_Empleado:=  ::oSQLEmpleados:id_empleado
    ::cNAME_Empleado:= ::oSQLEmpleados:nombre_empleado
    ::cCEL_Empleado:= ::oSQLEmpleados:celular
    ::cEMAIL_Empleado:= ::oSQLEmpleados:email
    ::nComision:= ::oSQLEmpleados:comision_ventas
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUndoClick( oSender ) CLASS TFormHlpEmpleados

   IF ::oSQLEmpleados:lOnAppend() .OR. ::oSQLEmpleados:lOnEdit()
      ::oSQLEmpleados:Cancel()
   ENDIF
   ::oBV_OkCancel:lEnabled:= .T.
   ::oBV_Grabar:lEnabled:= .F.
   ::oGB_Datos:lEnabled:= .F.
   ::oBrwEmpleados:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarClick( oSender ) CLASS TFormHlpEmpleados

   IF ::oSQLEmpleados:lOnAppend() .OR. ::oSQLEmpleados:lOnEdit()
      ::oSQLEmpleados:id_empresa:= AppData:cIDCompany
      ::oSQLEmpleados:Update()
   ENDIF
   ::oBV_Grabar:lEnabled:= .F.
   ::oGB_Datos:lEnabled:= .F.
   ::oBV_OkCancel:lEnabled:= .t.
   ::oBrwEmpleados:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
STATIC FUNCTION nLastRecNo( oSQL, cSQLQuery, nLen )
  LOCAL cClave, nRecNo:= oSQL:RecNo()

  DO WHILE .T.
     nRecNo:= nRecNo + 1
     cClave:= AppData:oMySqlMain:QueryValue( cSQLQuery + StrZero( nRecNo, nLen ) + "'" )
     IF cClave != StrZero( nRecNo, nLen )
        EXIT
     ENDIF
  ENDDO

  RETURN StrZero(nRecNo,5)
//------------------------------------------------------------------------------
METHOD BrwEmpleadosChar( oSender, nKey, nFlags ) CLASS TFormHlpEmpleados
    IF nKey == VK_RETURN
       ::oBtnOk:Click()
    ENDIF
RETURN Nil

//------------------------------------------------------------------------------
