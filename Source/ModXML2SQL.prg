/*
 * Proyecto: CFDI
 * Fichero: ModZipSendEmail.prg
 * Descripción:
 * Autor:
 * Fecha: 04/03/2015
 */

#include "Xailer.ch"
#include "Async.ch"
#include "Fileio.ch"

STATIC oSQLEmpresa

CLASS TFormXML2SQL FROM TDarkForm

   COMPONENT oGroupBox5
   COMPONENT oED_PathFolder
   COMPONENT oBtnFolder
   COMPONENT oBrowseForFolderDlg
   COMPONENT oFileSaveXML
   COMPONENT oFileSavePDF
   COMPONENT oBevel1
   COMPONENT oGroupBox2
   COMPONENT oCbxMeses
   COMPONENT oGroupBox1
   COMPONENT oCbxEjercicio
   COMPONENT oBevel2
   COMPONENT oBtnProcesar
   COMPONENT oBtnCancelar
   COMPONENT oFileOpenZips
   COMPONENT oBtnActivarCash

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnFolderClick( oSender )
   METHOD CbxMesesExit( oSender, oNextCtl )
   METHOD CbxEjercicioExit( oSender, oNextCtl )
   METHOD FormShow( oSender )
   METHOD CbxMesesChange( oSender, nIndex, nOldIndex )
   METHOD BtnActivarCashClick( oSender )

ENDCLASS

#include "ModXML2SQL.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormXML2SQL
  LOCAL aYears, cSQLQuery, aFacturas, aFacs, nPos, aMeses

  Wait_On("Abriendo archivos para respaldo..")
  aMeses:= { "Enero","Febrero","Marzo","Abril","Mayo","Junio","Julio","Agosto",;
             "Septiembre","Octubre","Noviembre","Diciembre" }
  aYears   := {}

  AppData:oMySQLMain:lAllowProcessMessages := .F.

  cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
  oSQLEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLEmpresa:nCursorLocation:= adUseClient
  oSQLEmpresa:nCursorType:= adOpenDynamic
  oSQLEmpresa:nLockType:= adLockOptimistic
  oSQLEmpresa:Open();oSQLEmpresa:GoTop()

  cSQLQuery:= "SELECT fecha_factura FROM facturas_historico "+ ;
              "WHERE id_empresa='" + AppData:cIDCompany + "' ORDER BY fecha_factura"
  aFacturas:= AppData:oMySQLMain:QueryArray( cSQLQuery )
  FOR EACH aFacs IN aFacturas
      nPos:= AScan( aYears, { |xEle| xEle == Year( aFacs[1] ) } )
      IF nPos == 0
         AAdd( aYears, Year( aFacs[1] ) )
         ::oCbxEjercicio:AddItem( Transform( Year( aFacs[1] ),"9999" ) )
      ENDIF
  NEXT
  nPos:= AScan( aYears, { |xEle| xEle == Year( Date() ) } )
  IF nPos == 0
     AAdd( aYears, Year( Date() ) )
     ::oCbxEjercicio:AddItem( Transform( Year( Date() ),"9999" ) )
  ENDIF
  ::oCbxEjercicio:nIndex:= Len( aYears )
  ::oCbxMeses:aItems:= aMeses
  ::oCbxMeses:nIndex:= Month( Date() )
  ::oBtnProcesar:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormXML2SQL
   Wait_Off()
  ::oCbxMeses:SetFocus(.T.)
  ::oCbxMeses:PostMsg( WM_SETFOCUS )
  ::oCbxMeses:Redraw()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFolderClick( oSender ) CLASS TFormXML2SQL
   LOCAL Handle, cFileTmp, nPos, cFileXML, cFilePDF

   WITH OBJECT ::oBrowseForFolderDlg
      IF :Run()
         ::oED_PathFolder:cText := :cRoot
      ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxMesesExit( oSender, oNextCtl ) CLASS TFormXML2SQL
   LOCAL cDirXML,cDirPDF,cMes_Anio,cFecha,dFechaInicial

   cMes_Anio:= Upper( ::oCbxMeses:cText ) + "_" + ::oCbxEjercicio:cText
   cFecha   := StrZero(::oCbxMeses:nIndex,2) + "/" + ::oCbxEjercicio:cText

   cDirXML:= SetGetDirXML( cMes_Anio )

   ::oED_PathFolder:Value:= cDirXML

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxEjercicioExit( oSender, oNextCtl ) CLASS TFormXML2SQL
   LOCAL cDirXML, cDirPDF,cMes_Anio

   cMes_Anio:= Upper( ::oCbxMeses:cText ) + "_" + ::oCbxEjercicio:cText

   cDirXML:= SetGetDirXML( cMes_Anio )

   ::oED_PathFolder:Value:= cDirXML

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxMesesChange( oSender, nIndex, nOldIndex ) CLASS TFormXML2SQL
   LOCAL cDirXML,cDirPDF,cMes_Anio,cFecha,dFechaInicial

   cMes_Anio:= Upper( ::oCbxMeses:cText ) + "_" + ::oCbxEjercicio:cText
   cFecha   := StrZero(::oCbxMeses:nIndex,2) + "/" + ::oCbxEjercicio:cText

   cDirXML:= SetGetDirXML( cMes_Anio )

   ::oED_PathFolder:Value:= cDirXML

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnActivarCashClick( oSender ) CLASS TFormXML2SQL

  oSender:lPushed:= !oSender:lPushed
  IF oSender:lPushed
     ::oBtnProcesar:lEnabled:= .T.
     ::oBtnProcesar:Refresh()
     ::oBtnProcesar:SetFocus(.T.)
  ELSE
     ::oBtnProcesar:lEnabled:= .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
