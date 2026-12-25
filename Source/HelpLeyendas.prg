/*
 * Proyecto: CFDI_OREGANO
 * Fichero: HelpTablaSAT.prg
 * Descripción:
 * Autor:
 * Fecha: 25/08/2017
 */

#include "Xailer.ch"

CLASS TFormLeyendas FROM TDarkForm

   COMPONENT oBevel3
   COMPONENT oBrwUsoCFDIColumn1
   COMPONENT oDBBrowse1Column1
   COMPONENT oDBBrowse1Column2
   COMPONENT oBtnAdd
   COMPONENT oBtnEdit
   COMPONENT oBtnEliminar
   COMPONENT oBtnExit
   COMPONENT oBrwLeyendas
   COMPONENT oBevel4
   COMPONENT oBevel5
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oLabel3
   COMPONENT oBevel6
   COMPONENT oBevel7
   COMPONENT oBevel8
   COMPONENT oED_Disposicion
   COMPONENT oED_Norma
   COMPONENT oED_Leyenda
   COMPONENT oSQLLeyendas
   COMPONENT oBtnOk
   COMPONENT oBtnCancelar
   COMPONENT oBtnSeleccionar

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnAddClick( oSender )
   METHOD BtnOkClick( oSender )
   METHOD BtnCancelarClick( oSender )
   METHOD BtnExitClick( oSender )
   METHOD BtnEditClick( oSender )
   METHOD BtnEliminarClick( oSender )
   METHOD BtnSeleccionarClick( oSender )
   METHOD FormClose( oSender, @lClose )

ENDCLASS

#include "HelpLeyendas.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormLeyendas

  WITH OBJECT ::oSQLLeyendas
       :cSelect:= "SELECT * FROM leyendas_fiscales ORDER BY id_leyenda"
       :oDataSource:= AppData:oMySQLMain
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir archivo USO DE CFDI", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
  END WITH
  ::oED_Disposicion:lEnabled:= .F.
  ::oED_Norma:lEnabled:= .F.
  ::oED_Leyenda:lEnabled:= .F.
  ::oBtnOk:lEnabled:= .F.
  ::oBtnCancelar:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddClick( oSender ) CLASS TFormLeyendas

  ::oBtnAdd:lEnabled:= .F.
  ::oBtnEdit:lEnabled:= .F.
  ::oBtnEliminar:lEnabled:= .F.
  ::oBtnSeleccionar:lEnabled:= .F.

  ::oED_Disposicion:lEnabled:= .T.
  ::oED_Norma:lEnabled:= .T.
  ::oED_Leyenda:lEnabled:= .T.
  ::oBtnOk:lEnabled:= .T.
  ::oBtnCancelar:lEnabled:= .T.

  ::oSQLLeyendas:AddNew()
  ::oED_Disposicion:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditClick( oSender ) CLASS TFormLeyendas

  IF ::oSQLLeyendas:RecCount()==0
     RETURN .F.
  ENDIF
  ::oED_Disposicion:lEnabled:= .T.
  ::oED_Norma:lEnabled:= .T.
  ::oED_Leyenda:lEnabled:= .T.
  ::oBtnOk:lEnabled:= .T.
  ::oBtnCancelar:lEnabled:= .T.

  ::oSQLLeyendas:Edit()
  ::oED_Disposicion:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEliminarClick( oSender ) CLASS TFormLeyendas

  IF ::oSQLLeyendas:RecCount()==0
     RETURN .F.
  ENDIF
  IF PreguntaGrandeNo("Desea borrar la leyenda: "+CRLF+;
              ::oSQLLeyendas:leyenda_fiscal,"Borrar Leyenda" )
     ::oSQLLeyendas:Delete()
  ENDIF
  ::oBrwLeyendas:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkClick( oSender ) CLASS TFormLeyendas

  IF ::oSQLLeyendas:lOnAppend() .OR. ::oSQLLeyendas:lOnEdit()
     ::oSQLLeyendas:Update()
  ENDIF
  IF Empty(::oED_Disposicion:Value)
     ::oED_Disposicion:SetFocus(.T.)
  ENDIF
  IF Empty(::oED_Norma:Value)
     ::oED_Norma:SetFocus(.T.)
  ENDIF
  IF Empty(::oED_Leyenda:Value)
     ::oED_Leyenda:SetFocus(.T.)
  ENDIF
  ::oBtnAdd:lEnabled:= .T.
  ::oBtnEdit:lEnabled:= .T.
  ::oBtnEliminar:lEnabled:= .T.
  ::oBtnSeleccionar:lEnabled:= .T.

  ::oBtnOk:lEnabled:= .F.
  ::oBtnCancelar:lEnabled:= .F.
  ::oBrwLeyendas:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelarClick( oSender ) CLASS TFormLeyendas

  ::oBtnAdd:lEnabled:= .T.
  ::oBtnEdit:lEnabled:= .T.
  ::oBtnEliminar:lEnabled:= .T.
  ::oBtnSeleccionar:lEnabled:= .T.

  ::oED_Disposicion:lEnabled:= .F.
  ::oED_Norma:lEnabled:= .F.
  ::oED_Leyenda:lEnabled:= .F.
  ::oBtnOk:lEnabled:= .F.
  ::oBtnCancelar:lEnabled:= .F.
  IF ::oSQLLeyendas:lOnAppend() .OR. ::oSQLLeyendas:lOnEdit()
     ::oSQLLeyendas:Cancel()
  ENDIF
  ::oBrwLeyendas:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnExitClick( oSender ) CLASS TFormLeyendas

  IF ::oSQLLeyendas:lOnAppend() .OR. ::oSQLLeyendas:lOnEdit()
     ::oSQLLeyendas:Cancel()
  ENDIF
  ::End()
  ::oParent:End()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSeleccionarClick( oSender ) CLASS TFormLeyendas

  IF ::oSQLLeyendas:lOnAppend() .OR. ::oSQLLeyendas:lOnEdit()
     ::oSQLLeyendas:Cancel()
  ENDIF
  IF ::oSQLLeyendas:RecCount()==0
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormLeyendas
   ::End()
   ::oParent:End()

RETURN Nil

//------------------------------------------------------------------------------
