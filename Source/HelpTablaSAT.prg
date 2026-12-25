/*
 * Proyecto: CFDI_OREGANO
 * Fichero: HelpTablaSAT.prg
 * Descripción:
 * Autor:
 * Fecha: 25/08/2017
 */

#include "Xailer.ch"

CLASS TFormTablaSAT FROM TForm

   COMPONENT oBevel3
   COMPONENT oEditBuscar
   COMPONENT oBtnBuscar
   COMPONENT oRadioBuscar
   COMPONENT oFolderSAT
   COMPONENT oFolderPage1
   COMPONENT oBevel2
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oBrwUsoCFDI
   COMPONENT oSQLUsoCFDI
   COMPONENT oBrwUsoCFDIColumn1
   COMPONENT oFolderPage2
   COMPONENT oBrwTipoRel
   COMPONENT oDBBrowse1Column1
   COMPONENT oDBBrowse1Column2
   COMPONENT oSQLTipoRel
   COMPONENT oFolderPage3
   COMPONENT oBrwRegimenes
   COMPONENT oSQLiteDSCatSat
   COMPONENT oSQLRegimen

   DATA cID_Item,cNOM_Item

   METHOD CreateForm()
   METHOD BtnBuscarClick( oSender )
   METHOD BtnAceptarClick( oSender )
   METHOD BtnCancelarClick( oSender )
   METHOD FormInitialize( oSender )
   METHOD BrwUsoCFDIDblClick( oSender, nKeys, nCol, nRow )

ENDCLASS

#include "HelpTablaSAT.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormTablaSAT

  Wait_On("Abriendo Catalogo del SAT")
  /*
  WITH OBJECT ::oSQLiteDSCatSat
       :cConnect:= "DataBase\catalogos_sat.db"
       :lConnected:= .T.
  END WITH
  */
  WITH OBJECT ::oSQLUsoCFDI
       :cSelect:= "SELECT * FROM cat_usocfdi_sat ORDER BY id_usocfdi"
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
  WITH OBJECT ::oSQLRegimen
       :cSelect:= "SELECT * FROM cat_regimenfiscal ORDER BY id_regimen"
       :oDataSource:= AppData:oMySQLMain
       :Close()
       :lOpen := .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir archivo REGIMEN FISCAL", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
  END WITH
  WITH OBJECT ::oSQLTipoRel
       :oDataSource:= AppData:oMySQLMain
       :cSelect:= "SELECT * FROM cat_tiporelacion_sat ORDER BY id_relacion"
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir archivo de Tipo Relación con el CFDI", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
  END WITH

  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBuscarClick( oSender ) CLASS TFormTablaSAT

  Wait_On("Buscando artículo... por favor espere un momento" )
  DO CASE
     CASE ::oFolderSAT:nIndex==1
          ::oBrwUsoCFDI:SetFocus()
     CASE ::oFolderSAT:nIndex==2
          ::oBrwTipoRel:SetFocus()
     CASE ::oFolderSAT:nIndex==3
          ::oBrwRegimenes:SetFocus()
  ENDCASE
  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormTablaSAT

   IF ::oFolderSAT:nIndex==1
      ::cID_Item := ::oSQLUsoCFDI:id_usocfdi
      ::cNOM_Item:= ::oSQLUsoCFDI:nombre_usocfdi
   ELSEIF ::oFolderSAT:nIndex==2
      ::cID_Item := ::oSQLTipoRel:id_relacion
      ::cNOM_Item:= ::oSQLTipoRel:nombre_relacion
   ELSEIF ::oFolderSAT:nIndex==3
      ::cID_Item := ::oSQLRegimen:id_regimen
      ::cNOM_Item:= ::oSQLRegimen:nombre_regimen
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelarClick( oSender ) CLASS TFormTablaSAT
  ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwUsoCFDIDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormTablaSAT
  ::oBtnAceptar:Click()
RETURN Nil

//------------------------------------------------------------------------------
