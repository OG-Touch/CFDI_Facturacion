/*
 * Proyecto: OreganoGourmet
 * Fichero: ModInicio.prg
 * Descripción:
 * Autor:
 * Fecha: 16/10/2012
 */

#include "Xailer.ch"
#include "Metro.ch"

CLASS TFormInicio FROM TForm

   COMPONENT oBevel5
   COMPONENT oLabel1
   COMPONENT oPagesInicio
   COMPONENT oLabel2
   COMPONENT oLabel40
   COMPONENT oLabel41
   COMPONENT oLabel42
   COMPONENT oLabel43
   COMPONENT oLabel44
   COMPONENT oLabel45
   COMPONENT oLabel52
   COMPONENT oLabel46
   COMPONENT oLabel48
   COMPONENT oLabel49
   COMPONENT oLabel50
   COMPONENT oLabel53
   COMPONENT oPageMySQL
   COMPONENT oGB_Servidor
   COMPONENT oBevel1
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancel

   COMPONENT oBevel6
   COMPONENT oLabel55
   COMPONENT oBevel7
   COMPONENT oLabel56
   COMPONENT oBevel8
   COMPONENT oBevel9
   COMPONENT oBtnAgregar
   COMPONENT oBtnPassw
   COMPONENT oBevel16
   COMPONENT oLabel15
   COMPONENT oLabel17
   COMPONENT oLabel18
   COMPONENT oLabel59
   COMPONENT oBevel17
   COMPONENT oBevel24
   COMPONENT oED_HostVentas
   COMPONENT oBevel25
   COMPONENT oLabel71
   COMPONENT oED_DBVentas
   COMPONENT oED_Empresa
   COMPONENT oBevel34
   COMPONENT oBevel35
   COMPONENT oED_UserVentas
   COMPONENT oED_PasswordVentas
   COMPONENT oSQLEmpresas
   COMPONENT oDBNavigator
   COMPONENT oLabel58
   COMPONENT oBevel36
   COMPONENT oED_PortVentas
   COMPONENT oSQLiteDS
   COMPONENT oLabel72
   COMPONENT oED_TipoServer
   COMPONENT oLabel73
   COMPONENT oED_TipoApp
   COMPONENT oLB_CoMesas
   COMPONENT oBtnPing

   PROPERTY nSlide   INIT aniCENTER

   DATA lPrimeraVez,lEditarIPs

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnCancelClick( oSender )
   METHOD BtnAceptarClick( oSender )
   METHOD DBNavigatorClickInsert( oSender )
   METHOD DBNavigatorClickEdit( oSender )
   METHOD DBNavigatorClickCancel( oSender )

   METHOD DisableContrls(lEnabled)
   METHOD DBNavigatorClickUpdate( oSender )
   METHOD FormShow( oSender )
   METHOD BtnPingClick( oSender )
   METHOD DBNavigatorClickNext( oSender )
   METHOD DBNavigatorClickPrevious( oSender )
   METHOD DBNavigatorClickFirst( oSender )
   METHOD DBNavigatorClickLast( oSender )

ENDCLASS

#include "ModPrimeraVez.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormInicio

  WITH OBJECT ::oSQLiteDS
       :cPassword := ConexionClave( 1 )
       :cConnect:= "DataBase\Parametros.db"
  END WITH
  WITH OBJECT ::oSQLEmpresas
       :oDataSource:= ::oSQLiteDS
       :cSelect:= "SELECT * FROM host"
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
             ::Close()
             RETURN NIL
          ENDIF
       ENDIF
  END
  ::oSQLEmpresas:GoTop()
  ::oPagesInicio:nIndex:= 1
  ::lPrimeraVez:= .F.
  ::lEditarIPs:= .F.

  ::DisableContrls(.F.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD DisableContrls( lEnabled ) CLASS TFormInicio
  LOCAL aContrl,aSubCtrl

  FOR EACH aContrl IN ::oGB_Servidor:aControls
      IF aContrl:classname() == "TBevel"
         FOR EACH aSubCtrl IN aContrl:aControls
             IF aSubCtrl:iskindof("TEdit")
                aSubCtrl:lEnabled:= lEnabled
             ENDIF
         NEXT
      ENDIF
  NEXT

  RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelClick( oSender ) CLASS TFormInicio
   ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormInicio
   ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBNavigatorClickInsert( oSender ) CLASS TFormInicio

   ::DisableContrls(.T.)
   ::oED_Empresa:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBNavigatorClickEdit( oSender ) CLASS TFormInicio

   ::DisableContrls(.T.)
   ::oED_Empresa:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBNavigatorClickCancel( oSender ) CLASS TFormInicio
   LOCAL aContrl

   FOR EACH aContrl IN ::oPageMySQL:aControls
       IF aContrl:iskindof("TEdit")
          aContrl:lFocused:= .F.
          aContrl:Refresh()
       ENDIF
   NEXT

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBNavigatorClickUpdate( oSender ) CLASS TFormInicio
   LOCAL aContrl

   ::oSQLEmpresas:Update()
   FOR EACH aContrl IN ::oPageMySQL:aControls
       IF aContrl:iskindof("TEdit")
          aContrl:lFocused:= .F.
          aContrl:Refresh()
       ENDIF
   NEXT
   IF ::oSQLEmpresas:lOnAppend() .OR. ::oSQLEmpresas:lOnEdit()
      ::oSQLEmpresas:Cancel()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormInicio
   Wait_Off()
   ::oED_TipoApp:Value:= ::oSQLEmpresas:software
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnPingClick( oSender ) CLASS TFormInicio
  LOCAl oMySQLPing,oSQLEmpresa,cSQLQuery

  WITH OBJECT oMySQLPing:= TMariaDBDataSource():New()
       :cDataBase:= AllTrim(::oSQLEmpresas:DATABASE)
       :cHost    := AllTrim(::oSQLEmpresas:HOST)
       :cUser    := AllTrim(::oSQLEmpresas:USER)
       :cPassword:= AllTrim(::oSQLEmpresas:PASSWORD)
       :nPort     := 3306
       :nTimeOut  := 1000
       :lConnected:= .F.
       :lAutoReconnect:= .T.
       :lDisplayErrors:= .T.
       :Create()
  END WITH

  IF oMySQLPing:Connect()
     cSQLQuery:= "SELECT * FROM cat_empresas"
     oSQLEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
     oSQLEmpresa:nCursorLocation:= adUseClient
     oSQLEmpresa:nCursorType:= adOpenDynamic
     oSQLEmpresa:nLockType:= adLockOptimistic
     oSQLEmpresa:OPen()
     oSQLEmpresa:GoTop()
     ::oLB_CoMesas:cText:= oSQLEmpresa:id_empresa
     oSQLEmpresa:Close()
     oSQLEmpresa:= NIL
     oMySQLPing:Disconnect()
     oMySQLPing:= NIL
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBNavigatorClickNext( oSender ) CLASS TFormInicio
   ::oED_TipoApp:cText:= ::oSQLEmpresas:software
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBNavigatorClickPrevious( oSender ) CLASS TFormInicio
   ::oED_TipoApp:cText:= ::oSQLEmpresas:software
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBNavigatorClickFirst( oSender ) CLASS TFormInicio
   ::oED_TipoApp:cText:= ::oSQLEmpresas:software
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBNavigatorClickLast( oSender ) CLASS TFormInicio
   ::oED_TipoApp:cText:= ::oSQLEmpresas:software
RETURN Nil

//------------------------------------------------------------------------------
