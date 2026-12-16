/*
 * Proyecto: TpvSoftAdmin
 * Fichero: TpvSoftAdmin.prg
 * Descripción: Módulo de entrada a la aplicación
 * Autor:
 * Fecha: 22/06/2012
 */
#include "Xailer.ch"

REQUEST HB_LANG_ES
REQUEST HB_CODEPAGE_ESWIN

Procedure Main()

   Application:cTitle := "Factura-CFDI, Facturación Electrónica Transparente y Sencilla"
   Application:oIcon := "A00CFDI"
   IniSystem()
   Application:Run()
   //  ID api google
   // 143569467160-75vkfgpftih8q15h0e85mgok2bvusihe.apps.googleusercontent.com
   // Ouw6aMAA_-XTMX-j2NyPQYWQ
Return

/*
 Inicia entorno del sistema, base de datos y variables
*/
STATIC FUNCTION IniSystem()
  LOCAL cIniFile, oSplash, oWndMain, oSQLEmpresa, cSelect, aEmpresas, nRecCount
  LOCAL oWndSplash, cDomicilio
  LOCAL cSQLQuery,cField_XML,nPos1,nPos2,cTerminal


  HB_LANGSELECT( "ES" )
  HB_CDPSELECT( "ES850" )
  HB_SETTERMCP( "ES850" )

  SET(_SET_DBCODEPAGE, "ES850")

  SET EXCLUSIVE OFF
  SET DELETE ON
  SET DATE BRITISH
  SET CENTURY ON
  SET EPOCH TO YEAR(DATE()) - 50
  SET FIXED ON
  SET DECIMAL TO 3

  Application:lUseReturn:= .T.
  Application:lDpiAware  := .T. // Evita que Windows emborrone los controles
  Application:lAutoScale := .T. // Escala fuentes y posiciones
  // Si notas desajustes en monitores muy grandes,
  // puedes forzar un factor de escala inicial base (100% = sin estirar de más)
  Application:nScale     := 100
  Application:Initialize()
  Application:oFont:= TFont():Create( "Droid Sans",9, 0, 500 )

  AppData:AddData( "cIdCompany" )
  AppData:AddData( "cNameCompany" )
  AppData:AddData( "cIDUser" )
  AppData:AddData( "cNameUser" )
  AppData:AddData( "SerieFactura" )
  AppData:AddData( "cTipoEmpresa" )
  AppData:AddData( "lExisteOG" )
  AppData:AddData( "hCursor" )
  AppData:AddData( "oIniMain" )
  AppData:AddData( "oMySQLMain" )
  AppData:AddData( "oSQLTable" )
  AppData:AddData( "oDSOreGTouch")
  AppData:AddData( "oAdsDSMain" )
  AppData:AddData( "oMySQLCFDI" )
  AppData:AddData( "oMemDSPagos" )
  AppData:AddData( "cCFDI40" )
  AppData:AddData( "cCFDIrentas" )
  AppData:AddData( "aEmpresas" )
  AppData:AddData( "cRentas" )
  AppData:AddData( "cErrorTimbrar" )
  AppData:AddData( "lApagarPC" )

  AppData:AddData( "oNtxDataSource" )
  AppData:AddData( "oDbfFacturaD")
  AppData:AddData( "oDbfRemisionM")
  AppData:AddData( "oDbfRemisionD")
  AppData:AddData( "oDbfClientes")
  AppData:AddData( "oDbfDSCajas" )
  AppData:AddData( "oDbfDSItems" )


  cIniFile:= Application:cDirectory + "FacturaCFDI.ini"
  /*
  oSplash:= TFormSplash():New(Application)
  oSplash:ShowModal()
  IF ! oSplash:lEntrar
     Application:Terminate()
     QUIT
  ENDIF
  */
  oWndMain:= TFormMenu():New( Application )
  // Fecha del exe en el titulo: se ve que version tiene cada PC (ModActualizarExe).
  oWndMain:cText := "Facturación Electrónica CFDI  -  versión del " + ExeFechaVersion()
  oWndMain:Show()
  WITH OBJECT TFormAcceso():New(oWndMain)
       :ShowModal()
       IF :nModalResult != mrOK
          Application:oMainForm:Close()
       ELSE
          Wait_On( "Iniciando sistema...", "Inicio" )
          cSelect:= "SELECT * FROM cat_empresas WHERE "+;
                    "id_empresa='" + AppData:cIdCompany + "'"
          oSQLEmpresa:= AppData:oMySQLMain:Query( cSelect )
          oSQLEmpresa:Open()
          cDomicilio:= "<"+oSQLEmpresa:nif+"> "+oSQLEmpresa:nombre+" "
          IF oSQLEmpresa:fieldExist("domicilio")
             cDomicilio+= oSQLEmpresa:domicilio
          ELSE
             cDomicilio+= oSQLEmpresa:calle
          ENDIF
          oWndMain:oSBMain:aItems[2]:cText:= "<" + AppData:cIdCompany + "> " + AppData:cNameCompany
          oWndMain:oLBExEmpresa:cText:= cDomicilio
          // PAC con el que se timbra (naranja si es pruebas).
          PacMostrarEtiqueta( oWndMain:oLB_PAC )
          Wait_Off()
          // Cancelaciones pendientes (por_cancelar='S'): una sola revision al entrar.
          TRY
             RevisarCancelacionesAutomatica()
          CATCH
          END TRY
          oWndMain:SetFocus(.T.)
       ENDIF
  END WITH

  /*
  oWndMain:oFlatBtn1:Hide()
  cSQLQuery:= "SELECT path_filexml FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cField_XML:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cField_XML!=NIL
     IF !Empty(cField_XML)
        nPos1:= At( "\\", cField_XML )
        IF nPos1 > 0
           nPos2:= At( "\", cField_XML )
           IF nPos2 > 0
              cTerminal:= SubStr( cField_XML, nPos1+3,nPos2-1 )
           ENDIF
        ENDIF
     ENDIF
  ENDIF
  */

  RETURN NIL

//------------------------------------------------------------------------------
FUNCTION nLastFolio( nLastFolio )
  LOCAL cClave, cSQLQuery, nRecno

  nRecno:= nLastFolio
  DO WHILE .T.
     nRecno:= nRecno + 1
     cSQLQuery:= "SELECT folio_factura FROM facturas_historico "+;
                 "WHERE folio_factura='"+ StrZero( nRecno, 8 ) + "'"
     cClave:= AppData:oMySQLMain:QueryValue( cSQLQuery )
     IF cClave != StrZero( nRecno, 8 )
        EXIT
     ENDIF
  ENDDO

  RETURN StrZero(nRecno,8)

//------------------------------------------------------------------------------
FUNCTION ChkConnection( Self )
  LOCAL cIpFija,cPortFijo,cRootDrive,oIniAds,cErrorADS,nError,aServers,lExisteServer
  LOCAL aCajas,cCajaPOS,cTurnoPOS,dFechaPOS,oWait,oAdsINI,cDictionary,cSucursal
  LOCAL cIpLan, cIpInternet, cPortLan, cPortInternet, cServerType, cServerName, cServerPath
  LOCAL nLenFields, nFieldPos, nField, aStructADT, xFieldValue, nPosValue,cSetting

  cSucursal:= SubStr( AppData:cIdCompany, 5, 1 )
  cSetting:= "SERVER"+ cSucursal
  lExisteServer:= .F.
  WITH OBJECT oAdsINI:= TIni():New( Application:cDirectory  + "ads.ini" )
       aServers:= :GetSection( cSetting )
       IF aServers!=NIL
          IF Len(aServers)>0
             lExisteServer:= .T.
          ENDIF
       ENDIF
       IF !lExisteServer
          cSetting:= "SETTINGS"
       ENDIF
       cIpLan       := :GetEntry( cSetting, "LAN_IP")
       cIpInternet  := :GetEntry( cSetting, "INTERNET_IP" )
       cPortLan     := :GetEntry( cSetting, "LAN_PORT" )
       cPortInternet:= :GetEntry( cSetting, "INTERNET_PORT" )
       cServerType  := :GetEntry( cSetting, "ADS_SERVER_TYPE" )
       cServerName  := :GetEntry( cSetting, "ADS_SERVER_NAME" )
       cServerPath  := :GetEntry( cSetting, "ADS_SERVER_PATH" )
  END WITH
  IF cServerType == "1"
     cDictionary:= cServerPath + cServerName
     cIpFija    := ""
     cPortFijo  := ""
     cRootDrive := ""
  ELSEIF cServerType =="2" .OR. cServerType =="3"
     cDictionary:= cServerPath + cServerName
     cIpFija    := cIpLan
     cPortFijo  := ":" + cPortLan
     cRootDrive := "\\"
  ELSEIF cServerType == "4" .OR. cServerType =="7"
     cDictionary:= cServerPath + cServerName
     cIpFija    := cIpInternet
     cPortFijo  := ":" + cPortInternet
     cRootDrive := "\\"
  ENDIF
  IF AppData:oAdsDSMain == NIL

     RddRegister( "ADS", 1 )
     RddSetDefault( "ADS" )
     AdsSetServerType( Val( cServerType ) )
     ADSSetFileType(3)   // 1 = DBF-NTX, 2 = DBF-CDX, 3 = ADT-ADI
     AdsLocking( .T. )
     AdsRightsCheck( .F. )
     AdsSetDateFormat("DD/MM/YYYY")  // FORMATO DE FECHAS

     WITH OBJECT AppData:oAdsDSMain := TAdsDataSource():New()
          :cConnect        := cRootDrive + cIpFija + cPortFijo + cDictionary
          :lConnected      := .F.
          :cUser           := "AdsSys"
          :cPassword       := ConexionClave( 2 )
          :lUseDictionary  := .T.
          :nFileType       := afADT
          :nServerType     := Val( cServerType )
          :nTimeOut        := 5
          :lOptimize       := .T.
          :lAdsLocking     := .T.
          :lRightsCheck    := .T.
          :lDisplayErrors  := .T.
          :Create()
     END WITH
  ENDIF
  IF ! AppData:oAdsDSMain:Connect()
      MsgStop( "NO ES POSIBLE REALIZAR LA CONEXION CON EL SERVIDOR DE DATOS" + Hb_OsNewLine() + ;
               "POR FAVOR, REVISE SUS CONEXIONES DE RED..." + Hb_OsNewLine() + ;
               "Drive: "+cRootDrive + CRLF + ;
               "IP: "+ cIpFija + " Puerto: "+cPortFijo + " Tipo Servidor: "+ cServerType + " Settings: "+ cSetting + CRLF+;
               "Dictionary: "+ cDictionary + Hb_OsNewLine() + ;
               AppData:oAdsDSMain:LastError(), "SoftAdmin" )
      RETURN .F.
  ENDIF
  RETURN .T.

 /*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION Var2Str( xValue )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cType  := ValType( xValue )
  LOCAL cValue := "''"

  DO CASE
  CASE cType == "C"
     cValue := "'" + xValue + "'"
  CASE cType == "N"
     cValue := AllTrim( Str( xValue ) )
  CASE cType == "L"
     cValue := IIf( xValue, 'True', 'False' )
  CASE cType == "D"
     cValue := "'" + DToC( xValue ) + "'"
  ENDCASE

  RETURN cValue

/*-----------------------------------------------------------------------------------------------*/
FUNCTION AddRecord( cAlias, nSegundos, lMensajeError )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL lIndefinido       // Reintentar por tiempo indefinido?

  DEFAULT nSegundos     TO 0.5
  DEFAULT lMensajeError TO .T.

  (cAlias)->( DbAppend(.F.) )
  IF !NETERR()
     RETURN ( .T. )             // NOTE
  ENDIF
  MsgInfo( "NO SE PUEDE INSERTAR EL REGISTRO EN ESTE MOMENTO, INTENTE MAS TARDE", ;
           "ENTORNO DE RED..AddRecord("+ cAlias+")" + ProcName() )

  RETURN .F.

/*-----------------------------------------------------------------------------------------------*/
FUNCTION RecordLock( nSegundos, nRegistro, lMensajeError )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL lIndefinido          // Reintentar por tiempo indefinido?

  DEFAULT nSegundos TO 0.5
  DEFAULT nRegistro TO RECNO()
  DEFAULT lMensajeError TO .T.

  IF DBRLOCK(nRegistro)
     RETURN ( .T. )       // NOTE
  ENDIF
  lIndefinido := ( nSegundos == 0 )
  DO WHILE ( lIndefinido .OR. ( nSegundos > 0 ) )
     IF DBRLOCK(nRegistro)
        RETURN ( .T. )    // NOTE
     ENDIF
     INKEY( 0.5 )    // Espera 1/2 segundo
     nSegundos -= 0.5
  ENDDO
  IF lMensajeError
     MSGINFO( "El registro no pudo ser bloqueado." + CRLF +;
              "Por favor, intente mas tarde", "Aviso de la Red" )
  ENDIF

RETURN ( .F. )          // No bloqueado

//------------------------------------------------------------------------------
FUNCTION OpenCommandMsDos( cCommand )
   Local lOk,oShell,xReturn

   lOk:= .t.
   TRY
      oShell:= CreateObject( "WScript.Shell" )
   CATCH
      lOk:=.F.
   END
   IF lOk
      TRY
         xReturn:= oShell:Run( "%ComSpec% /C " + cCommand, 0, .T. )
      CATCH
         lOk:=.f.
         IF xReturn > 0 .and. xReturn <= 32
            MsgStop("Error Windows Run(): " + Str(xReturn) )
         ENDIF
      END
   ENDIF
   oShell:= NIL

RETURN lOk

#include "fileio.ch"
#define DEFAULT_BUFFER_SIZE 4096

FUNCTION ShellExec( cCMD, lBackground, nLoopDelayMS )
   LOCAL nChild, nPID
   LOCAL hStdIn, hStdOUT
   LOCAL cOutResults
   LOCAL cStdOUT
   LOCAL nOutBytes
   LOCAL cResults := ""

   hb_default( @lBackground,  .T. )
   hb_default( @nLoopDelayMS, .200 )

   nChild := hb_processOpen( cCMD, @hStdIn, @hStdOUT, @hStdOUT, lBackground, @nPID )

   IF nChild >= 00
      cOutResults := ""
      cStdOUT := Space( DEFAULT_BUFFER_SIZE )
      DO WHILE ! Empty( nOutBytes := FRead( hStdOUT, @cStdOUT, DEFAULT_BUFFER_SIZE ) )
         cOutResults += Left( cStdOUT, nOutBytes )
         cStdOUT     := Space( DEFAULT_BUFFER_SIZE )
         hb_idleSleep( nLoopDelayMS )
      ENDDO
      hb_processClose( nChild )
      hb_ProcessValue( nChild )
   ELSE
      cResults := "<error>"
   ENDIF
   FClose( nChild  )
   FClose( hStdOUT )
   RETURN ( cResults )

// DETALLE DE PCS DE UNA RED //
//------------------------------------------------------------------------------
Function FullNetView()
  Local aPCs,Q,cTexto,nLinea,cIP,cLinea,cMac,cCommand

  aPCs:={}

  IF !hb_DirExists( Application:cDirectory + "Temp" )
     MAKEDIR(Application:cDirectory + "Temp")
  ENDIF

  cCommand:= "net view > "+ Application:cDirectory+"Temp\PCs.txt"

  OpenCommandMsDos(cCommand)

  cTexto:= MEMOREAD(Application:cDirectory+"Temp\PCs.txt")
  nLinea:= MLCOUNT(cTexto)

  FOR Q=4 TO nLinea
     cLinea:=MEMOLINE(cTexto,255,Q)
     IF LEFT(cLinea,2)="\\"
        AADD(aPCs,{ALLTRIM(LEFT(cLinea,23)),"",""})
     ENDIF
  NEXT

  FOR Q=1 TO LEN(aPCs)

      cCommand:= "ping -n 1 -4 "+RIGHT(aPCs[Q][1],LEN(aPCs[Q][1])-2)+" > " +;
                 Application:cDirectory+"Temp\Ping.txt"

      OpenCommandMsDos(cCommand)

      cTexto    :=MEMOREAD("C:\PING.txt")
      nLinea    :=MLCOUNT(cTexto)
      cLinea    :=MEMOLINE(cTexto,255,5)

      cIP       :=RIGHT(ALLTRIM(cLinea),LEN(ALLTRIM(cLinea))-RAT(" ",ALLTRIM(cLinea)))
      cIP       :=LEFT(cIP,LEN(ALLTRIM(cIP))-1)

      aPCs[Q][2]:=cIP

      cCommand:= "arp -a "+cIP+" > " +Application:cDirectory+"Temp\Arp.txt"

      OpenCommandMsDos(cCommand)

      cTexto    :=MEMOREAD("C:\ARP.txt")
      nLinea    :=MLCOUNT(cTexto)
      cLinea    :=MEMOLINE(cTexto,255,4)

      cMac      :=SUBSTR(cLinea,25,17)
      aPCs[Q][3]:=cMac

      MsgInfo("EQUIPO: "+aPCs[Q][1]+CHR(13)+;
              "IP: "+aPCs[Q][2]+CHR(13)+;
              "MAC: "+aPCs[Q][3],"Detalle del equipo")

  NEXT

  fErase(Application:cDirectory+"Temp\PCs.txt")
  fErase(Application:cDirectory+"Temp\Ping.txt")
  fErase(Application:cDirectory+"Temp\ARP.txt")

Return aPCs

//------------------------------------------------------------------------------
FUNCTION LoadCursorWait(nParam)
  STATIC hCursor

  IF nParam==0 .OR. nParam==NIL
     // Application:lBusy:=.T.
     IF HB_FileExists(Application:cDirectory + "Bitmaps\Cursores\WorkingBack.ani")
       IF hCursor=NIL
           hCursor:= LoadCursorFromFile(Application:cDirectory + "Bitmaps\Cursores\WorkingBack.ani")
       ENDIF
        SetCursor(hCursor)
     ELSE
        CursorWait()
     ENDIF
  ELSE
     IF hCursor != NIL
        Application:lBusy:=.F.
        DestroyCursor( hCursor )
        CursorArrow()
        hCursor:= NIL
     ENDIF
  ENDIF

  RETURN hCursor

//------------------------------------------------------------------------------
FUNCTION StrValueField(xField,cType)
  LOCAL xValue

  IF ValType(xField) == "U"
     xValue:= 0
  ELSEIF ValType(xField) == "C"
     xValue:= Val(xField)
  ELSE
     xValue:= xField
  ENDIF

  RETURN xValue

/*-----------------------------------------------------------------------------------------------*/
FUNCTION ADSRunSQL( cAlias, cSqlQuery, aParameters, hConnection )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL nItem, xParameter, lSqlCreate, lSqlQuery, nError, cError, lSqlOK

  lSqlQuery := .F.
  lSqlCreate:= .F.
  lSqlOK    := .F.
  cError    := ""
  nItem     := 0

  IF HB_IsNil(hConnection)
    hConnection:= AdsConnection()
  ENDIF
  IF !Empty( cSqlQuery )
     IF Select( cAlias ) > 0
        ( cAlias )->( DBCloseArea() )
     ENDIF
     DBSelectArea( 0 )
     cSqlQuery := StrTran( cSqlQuery, ";", "" )
     lSqlCreate:= AdsCreateSqlStatement( cAlias, 3, hConnection )
     IF ! lSqlCreate
        nError:= AdsGetLastError(@cError)
        MsgStop( "Error AdsExecuteSqlDirect( cSql )" + HB_OsNewLine() + ;
                 "Error:" + AllTrim(Str(nError))  + HB_OsNewLine() + ;
                  cError + HB_OsNewLine() + HB_OsNewLine() + cSqlQuery + HB_OsNewLine() + cAlias, ;
                  "ERROR SCRIPT DE ADVANTAGE..." )
     ELSE
        IF !HB_IsNil( aParameters ) .and. HB_IsArray( aParameters )
           FOR EACH xParameter IN aParameters
              nItem := xParameter:__EnumIndex()
              cSqlQuery:= StrTran( cSqlQuery, "%" + AllTrim( Str( nItem ) ), Var2Str( xParameter ) )
           NEXT
        ENDIF
        lSqlQuery:= ADSExecuteSQLDirect( cSqlQuery )
        IF !lSqlQuery
           nError:= AdsGetLastError(@cError)
           MsgStop( cError + HB_OsNewLine() + cSqlQuery + HB_OsNewLine() + cAlias, ;
                    'ERROR SCRIPT DE ADVANTAGE...' )
        ELSE
           lSqlOK:= .T.
           DBGoTop()
        ENDIF
     ENDIF
  ENDIF
  RETURN lSqlOK

/*****
* DateString( [<dFecha>], <lSinDia> )
* Regresa la fecha en forma de cadena
* Si lSinDia es falso regresa la fecha de la forma: Diciembre 25 de 1997
* de lo contrario la fecha sera Lunes 25 de Diciembre 1997.
*/
FUNCTION DateString( dFecha, lSinDia )
 LOCAL cStrFecha, cDia, cMes, cAnio

 DEFAULT dFecha TO Date()     // usa la fecha del sistemas si no se pasa
 DEFAULT lSinDia TO .T.

 IF ValType( dFecha ) == 'C'  // Convierte la fecha caracter en tipo fecha
    dFecha:= CtoD( dFecha )
 ENDIF
 cDia:= IF( lSinDia, CDOW(dFecha)+" "+Ltrim( Str( day(dFecha) ) ) ;
                     , Ltrim( Str( day(dFecha) ) ) ) + " de "
 cMes:= CMonth( dFecha )+" "
 cAnio:= ltrim(str(year(dFecha)))
 RETURN IF( lSinDia, cDia+cMes+cAnio, cMes+cDia+cAnio )
*-- end function DateString() --*

//------------------------------------------------------------------------------
CLASS tButton From XButton

   METHOD OnClick(oSender)

END CLASS

//------------------------------------------------------------------------------
METHOD OnClick(oSender) CLASS tButton
   LOCAL lOk,oParent

   lOk:=.T.
   oParent := Self:oParent

   Self:lEnabled:=.F.
   lOk:=Self:Super:OnClick()
   Self:lEnabled:=.T.

   WHILE !oParent:IsKindOf("TForm")
      oParent := oParent:oParent
   END
   oParent:RequestState()

RETURN lOk

//------------------------------------------------------------------------------
CLASS TDBBrowse FROM XDBBrowse	   	
      METHOD Create( oParent )
END CLASS

//------------------------------------------------------------------------------
METHOD Create( oParent ) CLASS TDBBrowse

	   ::Super:Create( oParent )
	   DeleteObject( ::hColPen )
	   DeleteObject( ::hRowPen )
      ::hColPen :=  CreatePen( PS_SOLID, 1, 0xDFD9C4 )
      ::hRowPen :=  CreatePen( PS_SOLID, 1, 0xDFD9C4 )

RETURN Self

//------------------------------------------------------------------------------
CLASS TEdit FROM XEdit
//------------------------------------------------------------------------------

PUBLISHED:
   PROPERTY nClrBorder     INIT clRed EDITOR PE_Color
   PROPERTY nClrPaneFocus  INIT RGB( 176, 255, 176 )

PUBLIC:
   METHOD WMNCPaint()

ENDCLASS

//---------------------------------------------------------- ----------------
Class TProgressBar From XProgressBar

  PROPERTY cText INIT "" // Si se quiere usar un numerador junto con un texto "Procesando registro %1 de %2"
  PROPERTY nClrText INIT clWindowText EDITOR PE_Color

  METHOD WMPaint()

EndClass

//---------------------------------------------------------- ----------------
METHOD WMPaint( hDC ) CLASS TProgressBar
   LOCAL cText

   hDC := ::BeginPaint( hDC )
   PrevWindowProc( ::Handle, WM_PAINT, hDC, 0 )

   IF !Empty( ::cText )
     SelectObject( hDC, ::oFont:Handle  )
     cText := StrTran( ::cText, "%1", AllTrim( ToString( ::nValue ) ) )
     cText := StrTran( cText, "%2", AllTrim( ToString( ::nMax ) ) )
     SetBkMode( hDC, TRANSPARENT )
     SetTextColor( hDC, ::nClrText )
     DrawText( hDC, cText, GetClientRect( ::Handle ), nOR( DT_CENTER, DT_VCENTER, DT_SINGLELINE ) )
   ENDIF
   ::Super:WmPaint()

RETURN ::EndPaint( hDC )

//--------------------------------------------------------------------------
#pragma BEGINDUMP

#include "windows.h"
#include "xailer.h"
#include "colors.ch"

HB_FUNC_STATIC( TEDIT_WMNCPAINT )
{
   PHB_ITEM Self = hb_stackSelfItem();
   HWND hWnd = GetHandleOf( Self );

   if( XA_ObjGetL( Self, "lFocused" ) )
      {
      HDC hdc = GetWindowDC( hWnd );
      RECT rect;
      HBRUSH hbr = CreateSolidBrush( (COLORREF) XA_ObjGetNL( Self, "nClrBorder" ) );

      GetWindowRect( hWnd, &rect );
      rect.right -= rect.left;
      rect.bottom -= rect.top;
      rect.left = 0;
      rect.top = 0;

      FrameRect( hdc, &rect, hbr );
      InflateRect( &rect, -1, -1 );
      FrameRect( hdc, &rect, hbr );

      DeleteObject( hbr );
      }
   else
      PrevWindowProc( hWnd, WM_NCPAINT, hb_parnl( 1 ), 0 );

   hb_retnl( 0 );
}

//------------------------------------------------------------------------------
HB_FUNC( PRINTSETUP )
{
   PRINTDLG pd;

   memset( (void*) &pd, 0, sizeof( PRINTDLG ) );

   pd.lStructSize = sizeof(PRINTDLG);
   pd.Flags = PD_RETURNDC;
   pd.hwndOwner = GetActiveWindow();
   pd.nFromPage = 1;
   pd.nToPage = 1;
   pd.nCopies = 1;

   if( PrintDlg(&pd) )
   {
      if( pd.hDevNames )
      {
         if( hb_pcount() > 0 )
         {
            LPDEVNAMES lpdn = (LPDEVNAMES)GlobalLock( pd.hDevNames );
            hb_storc( (char*) lpdn + lpdn->wDeviceOffset,1 );
            GlobalUnlock( pd.hDevNames );
         }
         GlobalFree( pd.hDevNames );
         GlobalFree( pd.hDevMode );
      }
      hb_retnl( (LONG) pd.hDC );
   }
   else
      hb_retnl( 0 );
}

//------------------------------------------------------------------------------
XA_FUNC( GETWINDOW )
{
   HWND hWnd;
   hWnd = FindWindow(NULL, hb_parc( 1 ));
   hb_retnl ((long) hWnd );
}

// DLL32 FUNCTION FindWindow( lpClassName AS LPSTR, lpWindowName AS LPSTR ) AS HANDLE PASCAL FROM "FindWindowA" LIB "user32.dll"

#pragma ENDDUMP

//---------- cfdi_fudf540827418_restaurant
/*
string getIPAddress(){
    string ipAddress="Unable to get IP Address";
    struct ifaddrs *interfaces = NULL;
    struct ifaddrs *temp_addr = NULL;
    int success = 0;
    // retrieve the current interfaces - returns 0 on success
    success = getifaddrs(&interfaces);
    if (success == 0) {
        // Loop through linked list of interfaces
        temp_addr = interfaces;
        while(temp_addr != NULL) {
            if(temp_addr->ifa_addr->sa_family == AF_INET) {
                // Check if interface is en0 which is the wifi connection on the iPhone
                if(strcmp(temp_addr->ifa_name, "en0")==0){
                    ipAddress=inet_ntoa(((struct sockaddr_in*)temp_addr->ifa_addr)->sin_addr);
                }
            }
            temp_addr = temp_addr->ifa_next;
        }
    }
    // Free memory
    freeifaddrs(interfaces);
    return ipAddress;
}
*/

//------------------------------------------------------------------------------
// TMariaDBDataSource
//
// Soporte de conexión / reconexión MariaDB - MySQL
//
// Archivo: TMariaDBReconectar.prg
//
// IMPORTANTE:
//
//  1) Ping() comprueba preventivamente la conexión.
//
//  2) AsegurarConexion() comprueba la conexión y, si está caída,
//     intenta recuperarla.
//
//  3) CheckError() detecta una pérdida de conexión producida durante
//     cualquier operación del DataSource.
//
//  4) ReConectar() es el único método encargado de recuperar la conexión.
//
//  5) ReConectar() NO vuelve a ejecutar la sentencia SQL que falló.
//------------------------------------------------------------------------------

CLASS TMariaDBDataSource FROM XMariaDBDataSource

   DATA lReconectando INIT .F.

   METHOD CheckError( cArgument, nStackLevel )
   METHOD Ping() INLINE ;
      IF( Empty( ::Handle ), ;
          .F., ;
          MYSQL_PING( ::Handle ) == 0 )

   METHOD AsegurarConexion( cArgument )
   METHOD ReConectar( cArgument )

ENDCLASS


//------------------------------------------------------------------------------
// CheckError()
//
// Xailer llama a este método cuando MariaDB reporta un error.
//
// Los errores de pérdida de conexión intentan recuperar el DataSource.
//
// IMPORTANTE:
// Recuperar la conexión NO significa que la sentencia SQL que produjo
// el error se haya ejecutado.
//------------------------------------------------------------------------------
METHOD CheckError( cArgument, nStackLevel ) CLASS TMariaDBDataSource
   LOCAL cError := ""

   IF ::nLastError == 0
      RETURN NIL
   ENDIF

   IF ValType( cArgument ) == "C"
      cError := cArgument
   ENDIF

   //--------------------------------------------------------------------------
   // Evitar mensajes excesivamente grandes si cArgument contiene SQL.
   //--------------------------------------------------------------------------
   IF Len( cError ) > 4096
      cError := Left( cError, 4096 ) + "..."
   ENDIF

   DO CASE

   //--------------------------------------------------------------------------
   // Acceso denegado
   //--------------------------------------------------------------------------
   CASE ::nLastError == 1045

      MsgStop( "No se puede conectar con el Servidor." + CRLF + ;
               "Usuario o password incorrecto." )

   //--------------------------------------------------------------------------
   // 2003 - Can't connect to MySQL server
   //
   // 2006 - MySQL server has gone away
   //
   // 2013 - Lost connection to MySQL server
   //
   // 2014 - Commands out of sync
   //--------------------------------------------------------------------------
   CASE ::nLastError == 2003 .OR. ;
        ::nLastError == 2006 .OR. ;
        ::nLastError == 2013 .OR. ;
        ::nLastError == 2014

      //-----------------------------------------------------------------------
      // Si YA estamos intentando reconectar, no volvemos a entrar.
      //
      // Esto evita:
      //
      // ReConectar()
      //     -> Connect()
      //         -> CheckError()
      //             -> ReConectar()
      //                 -> Connect()
      //                     ...
      //-----------------------------------------------------------------------
      IF ! ::lReconectando

         ::ReConectar( cArgument )

      ENDIF
   //--------------------------------------------------------------------------
   // Foreign Key
   // Cannot delete or update a parent row
   //--------------------------------------------------------------------------
   CASE ::nLastError == 1451

      ::NewError( ::cLastError, ;
                  ::nLastError, ;
                  , ;
                  "MySQL:" + cError )

   //--------------------------------------------------------------------------
   // Foreign Key
   // Cannot add or update a child row
   //--------------------------------------------------------------------------
   CASE ::nLastError == 1452

      ::NewError( ::cLastError, ;
                  ::nLastError, ;
                  , ;
                  "MySQL:" + cError )

   //--------------------------------------------------------------------------
   // Cualquier otro error MariaDB
   //--------------------------------------------------------------------------
   OTHERWISE
      ::NewError( ::cLastError, ;
                  ::nLastError, ;
                  , ;
                  "MySQL:" + cError )
   ENDCASE


RETURN NIL


//------------------------------------------------------------------------------
// Ping()
//
// Está declarado INLINE en la clase.
//
// MYSQL_PING() devuelve:
//
//      0    conexión correcta
//     != 0  conexión perdida
//
// Xailer ya proporciona MYSQL_PING().
//------------------------------------------------------------------------------


//------------------------------------------------------------------------------
// AsegurarConexion()
//
// Se utiliza ANTES de una operación importante.
//
// Si la conexión está activa:
//      retorna .T.
//
// Si está caída:
//      intenta reconectar.
//
// NO ejecuta ni repite ninguna sentencia SQL.
//------------------------------------------------------------------------------
METHOD AsegurarConexion( cArgument ) CLASS TMariaDBDataSource

   //--------------------------------------------------------------------------
   // Si ya estamos dentro de una reconexión, no iniciar otra.
   //--------------------------------------------------------------------------
   IF ::lReconectando
      RETURN .F.
   ENDIF
   //--------------------------------------------------------------------------
   // La conexión sigue activa.
   //--------------------------------------------------------------------------
   IF ::Ping()
      RETURN .T.
   ENDIF

   //--------------------------------------------------------------------------
   // La conexión se perdió.
   //--------------------------------------------------------------------------

RETURN ::ReConectar( cArgument )

//------------------------------------------------------------------------------
// ReConectar()
//
// Intenta restablecer la conexión.
//
// Retorna:
//
//      .T. = conexión recuperada
//      .F. = no fue posible recuperar la conexión
//
// IMPORTANTE:
//
// Este método solamente recupera la CONEXION.
//
// NO vuelve a ejecutar el SELECT / INSERT / UPDATE / DELETE que produjo
// originalmente el error.
//------------------------------------------------------------------------------
METHOD ReConectar( cArgument ) CLASS TMariaDBDataSource
   LOCAL lSuccess := .F.
   LOCAL nIntento := 0
   LOCAL cError   := ""
   LOCAL cAviso   // servidor y base: hay dos conexiones (la de facturacion y la de Oregano Touch)

   //--------------------------------------------------------------------------
   // Protección contra llamadas recursivas.
   //--------------------------------------------------------------------------
   IF ::lReconectando
      RETURN .F.
   ENDIF

   ::lReconectando := .T.
   cAviso := "Servidor: " + AllTrim( hb_ValToStr( ::cHost ) ) + "  Base: " + AllTrim( hb_ValToStr( ::cDataBase ) ) + ;
             "  Error: " + hb_NToS( ::nLastError ) + "  (30 intentos)"

   //--------------------------------------------------------------------------
   // Descripción de la operación.
   //--------------------------------------------------------------------------
   IF ValType( cArgument ) == "C"
      cError := cArgument
   ELSE
      cError := "<No es posible la Conexión>"
   ENDIF
   //--------------------------------------------------------------------------
   // Evitar guardar/mostrar SQL demasiado grande.
   //--------------------------------------------------------------------------
   IF Len( cError ) > 4096
      cError := Left( cError, 4096 ) + "..."
   ENDIF
   //--------------------------------------------------------------------------
   // Cerrar la conexión anterior.
   //
   // Conservamos por ahora tu tratamiento especial del error 2014.
   //--------------------------------------------------------------------------
   IF ::nLastError != 2014

      ::Disconnect()

   ENDIF
   //--------------------------------------------------------------------------
   // Informar al usuario.
   //--------------------------------------------------------------------------
   WaitOnMeter( cAviso,"Conexión perdida..", 30 )

   ProcessMessages()

   //--------------------------------------------------------------------------
   // Intentamos durante aproximadamente 30 segundos.
   //--------------------------------------------------------------------------
   FOR nIntento := 1 TO 30
      //-----------------------------------------------------------------------
      // Intentar conectar.
      //-----------------------------------------------------------------------
     AppData:oWaitOnMeter:nValue:= nIntento

      lSuccess := ::Connect()
      ProcessMessages()
      //-----------------------------------------------------------------------
      // Recuperamos la conexión.
      //-----------------------------------------------------------------------
      IF lSuccess
         EXIT
      ENDIF
      //-----------------------------------------------------------------------
      // Esperar 1 segundo antes del siguiente intento.
      // Sleep() trabaja en milisegundos.
      //-----------------------------------------------------------------------
      Sleep( 1000 )
   NEXT
   Wait_Off()
   //--------------------------------------------------------------------------
   // IMPORTANTE:
   // liberar SIEMPRE la bandera antes de salir.
   //--------------------------------------------------------------------------
   ::lReconectando := .F.
   //--------------------------------------------------------------------------
   // No fue posible recuperar la conexión.
   //--------------------------------------------------------------------------
   IF ! lSuccess
      RETURN .F.
   ENDIF

RETURN .T.