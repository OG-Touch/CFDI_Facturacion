/*
 * Proyecto: SoftAdmin
 * Fichero: HelpClientes.prg
 * Descripción:
 * Autor:
 * Fecha: 15/06/2012
 */

#include "Xailer.ch"

CLASS THlpClientesDbf FROM TForm

   COMPONENT oBevel1
   COMPONENT oSQLClientes
   COMPONENT oBrwClientes
   COMPONENT oBevel2
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oLabel8
   COMPONENT oCalle
   COMPONENT oLabel16
   COMPONENT oColonia
   COMPONENT oLabel13
   COMPONENT oMunicipio
   COMPONENT oLabel11
   COMPONENT oEstado
   COMPONENT oLabel10
   COMPONENT oCP
   COMPONENT oBevel3
   COMPONENT oGBBuscar
   COMPONENT oRadioBuscar
   COMPONENT oEditBuscar
   COMPONENT oBtnBuscar
   COMPONENT oNtxDataSource
   COMPONENT oDbfDSClientes
   COMPONENT oSQLClientes

   DATA cID_Cliente
   DATA cNOM_Cliente
   DATA cID_Empresa
   DATA cRFC_Cliente
   DATA lSQL, lDBF INIT .F.

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BrwClientesDblClick( oSender, nKeys, nCol, nRow )
   METHOD BtnAceptarClick( oSender )
   METHOD BtnCancelarClick( oSender )
   METHOD BtnBuscarClick( oSender )
   METHOD RadioBuscarChange( oSender, nIndex, nOldIndex )
   METHOD BrwClientesChange( oSender, lBookMarkChanged )

ENDCLASS

#include "HelpClientesDbf.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS THlpClientesDbf
  LOCAL oWait, oSQLEmpresa

  WaitOn("Recuperando informacion del servidor, por favor espere un momento")

  WITH OBJECT oSQLEmpresa:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END

  WITH OBJECT oSQLEmpresa
       :oDataSource:= AppData:oSQLiteMain
       :cSelect    := "SELECT * FROM empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
       IF :lOpen
          :Close()
       ENDIF
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
             RETURN .F.
          ENDIF
       ENDIF
  END WITH

  WITH OBJECT ::oSQLClientes
       :oDataSource:= AppData:oSQLiteMain
       :cSelect    := "SELECT * FROM clientes WHERE 0"
       IF :lOpen
          :Close()
       ENDIF
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
             RETURN .F.
          ENDIF
       ENDIF
  END WITH

  ::oNtxDataSource:cConnect:=AllTrim(oSQLEmpresa:SIA_DBF)

  WITH OBJECT ::oDbfDSClientes
       :oDataSource:= ::oNtxDataSource
       :cName      := "SIACCLIE.DBF"
       IF File( AllTrim( oSQLEmpresa:SIA_NTX) + "\SIACCLIE.NTX" ) .AND. ;
          File( AllTrim( oSQLEmpresa:SIA_NTX) + "\SIACCLI2.NTX" ) .AND. ;
          File( AllTrim( oSQLEmpresa:SIA_NTX) + "\SIACCLI3.NTX" )
          :aIdxFiles  := { AllTrim( oSQLEmpresa:SIA_NTX) + "\SIACCLIE.NTX", ;
                           AllTrim( oSQLEmpresa:SIA_NTX) + "\SIACCLI2.NTX", ;
                           AllTrim( oSQLEmpresa:SIA_NTX) + "\SIACCLI3.NTX" }
       ENDIF
       :lOpen      := .T.
  END WITH

  WaitOff()

  ::oBrwClientes:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesDblClick( oSender, nKeys, nCol, nRow ) CLASS THlpClientesDbf

   ::oBtnAceptar:Click()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS THlpClientesDbf
   LOCAL cQuery, aQuery

   ::cID_Cliente := ::oDbfDSClientes:CLAVE
   ::cNOM_Cliente:= ::oDbfDSClientes:NOMBRE
   ::cRFC_Cliente:= ::oDbfDSClientes:RFC

   cQuery:= "SELECT id_cliente,nif FROM clientes WHERE id_cliente='" + AllTrim(::oDbfDSClientes:CLAVE) + "'"
   aQuery:= AppData:oSQLiteMain:QueryArray( cQuery )
   IF Len( aQuery ) == 0
      cQuery:= "INSERT INTO clientes ( id_empresa,"  + ;
                                   "id_cliente,"  + ;
                                   "nif,"         + ;
                                   "nombre_cliente," +;
                                   "domicilio,"   + ;
                                   "no_interior," + ;
                                   "no_exterior," + ;
                                   "colonia,"     + ;
                                   "cod_postal,"  + ;
                                   "localidad,"   + ;
                                   "municipio,"   + ;
                                   "estado,"      + ;
                                   "pais,"        + ;
                                   "precio) "     + ;
                        "values ('"+ AppData:cIDCompany               + "', '" + ;
                                   AllTrim(::oDbfDSClientes:CLAVE)    + "', '" + ;
                                   AllTrim(::oDbfDSClientes:RFC_REP)  + "', '" + ;
                                   AllTrim(::oDbfDSClientes:NOM_REP ) + "', '" + ;
                                   AllTrim(::oDbfDSClientes:DOM_REP)  + "', '', '', '" + ;
                                   AllTrim(::oDbfDSClientes:COL_REP ) + "', '" + ;
                                   AllTrim(::oDbfDSClientes:CP_REP)   + "', '', '"  + ;
                                   AllTrim(::oDbfDSClientes:CIU_REP ) + "', '" + ;
                                   AllTrim(::oDbfDSClientes:EST_REP ) + "', '" + ;
                                   AllTrim(::oDbfDSClientes:PAIS ) + "', '1')"

      AppData:oSQLiteMain:Execute( cQuery )

   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelarClick( oSender ) CLASS THlpClientesDbf
  ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBuscarClick( oSender ) CLASS THlpClientesDbf
  LOCAL cOrden, oWait

  WaitOn("Buscando artículo... por favor espere un momento" )
  ::oDbfDSClientes:Seek( AllTrim(::oEditBuscar:Value) )
  WAITOFF()
  ::oBrwClientes:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD RadioBuscarChange( oSender, nIndex, nOldIndex ) CLASS THlpClientesDbf

  DO CASE
     CASE nIndex == 1; ::oDbfDSClientes:OrdSetFocus(1)
     CASE nIndex == 2; ::oDbfDSClientes:OrdSetFocus(2)
     CASE nIndex == 3; ::oDbfDSClientes:OrdSetFocus(3)
  ENDCASE
  ::oBrwClientes:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesChange( oSender, lBookMarkChanged ) CLASS THlpClientesDbf

  IF lBookMarkChanged
     ::oCalle:Value    := AllTrim(::oDbfDSClientes:DOM_REP)
     ::oColonia:Value  := AllTrim(::oDbfDSClientes:COL_REP )
     ::oMunicipio:Value:= AllTrim(::oDbfDSClientes:CIU_REP )
     ::oEstado:Value   := AllTrim(::oDbfDSClientes:EST_REP )
     ::oCP:Value       := AllTrim(::oDbfDSClientes:CP_REP)
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
