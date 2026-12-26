/*
 * Proyecto: CFDI_OREGANO
 * Fichero: Mod_ToolsCFDI.prg
 * Descripción:
 * Autor:
 * Fecha: 30/12/2024
 */

#include "Xailer.ch"
#include "fileio.ch"

/*-----------------------------------------------------------------------------------------------*/
FUNCTION Generar_QR( cFileImg, cString )
/*-----------------------------------------------------------------------------------------------*/
  STATIC qrDLL, nResp

  IF !FILE( Application:cDirectory + "\QRCodelib.Dll")
     Wait_Off()
     AvisoGrande( "No Existe la libreria para generar el QR" )
     Return(NIl)
  EndIF

  hb_DynCall( { "FastQRCode", "QRCodeLib.dll", 0x0020 }, cString ,cFileImg )

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
FUNCTION SetGetDirXML( cMes_Anio )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cSQLQuery, lPathXML, cField_XML, cRFC_Emisor
  LOCAL cNameDir_XML,cDir_XML,Handle,cFileTmp,lCreatePath

  ** \\WIN-5HG6HPRRQVN\Rozep\CFDI_ZEFA550613D51\EMPRESAS\ZEFA550613D51\SAT\XML
  cSQLQuery:= "SELECT nif FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cRFC_Emisor:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  cSQLQuery:= "SELECT path_filexml FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cField_XML:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  lPathXML:= .F.
  IF cField_XML != NIL
     IF !Empty( AllTrim( cField_XML ) )
         cFileTmp:= cField_XML + "\" + "Test.tmp"
         Handle := hb_FCreate(cFileTmp, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
         IF Handle == F_ERROR
            lCreatePath:= .T.
         ELSE
            lCreatePath:= .F.
            lPathXML:= .F.
         ENDIF
         fErase( cFileTmp )
         FClose( Handle )
         IF lCreatePath
            cNameDir_XML:= Application:cDirectory + "EMPRESAS"
            cNameDir_XML:= cNameDir_XML + "\" + AllTrim( cRFC_Emisor )
            IF !hb_DirExists( cNameDir_XML )
               MAKEDIR( cNameDir_XML )
            ENDIF
            lPathXML:= .T.
         ELSE
            cNameDir_XML:= cField_XML
         ENDIF
     ELSE
        cNameDir_XML:= Application:cDirectory + "EMPRESAS"
        cNameDir_XML:= cNameDir_XML + "\" + AllTrim( cRFC_Emisor )
        IF !hb_DirExists( cNameDir_XML )
           MAKEDIR( cNameDir_XML )
        ENDIF
        lPathXML:= .T.
     ENDIF
  ELSE
     cNameDir_XML:= Application:cDirectory + "EMPRESAS"
     cNameDir_XML:= cNameDir_XML + "\" + AllTrim( cRFC_Emisor )
     IF !hb_DirExists( cNameDir_XML )
        MAKEDIR( cNameDir_XML )
     ENDIF
     lPathXML:= .T.
  ENDIF
  IF lPathXML
     cDir_XML:= cNameDir_XML + "\SAT"
     IF !hb_DirExists( cDir_XML )
        MAKEDIR( cDir_XML )
     ENDIF
     cDir_XML:= cNameDir_XML + "\SAT\XML"
     IF !hb_DirExists( cDir_XML )
        MAKEDIR( cDir_XML )
     ENDIF
     cDir_XML:= cNameDir_XML + "\SAT\XML\" + cMes_Anio
     IF !hb_DirExists( cDir_XML )
        MAKEDIR( cDir_XML )
     ENDIF
  ELSE
     cDir_XML:= cNameDir_XML // + "\XML"
     IF !hb_DirExists( cDir_XML )
        MAKEDIR( cDir_XML )
     ENDIF
     cDir_XML:= cNameDir_XML + "\" + cMes_Anio
     IF !hb_DirExists( cDir_XML )
        MAKEDIR( cDir_XML )
     ENDIF
  ENDIF

  RETURN cDir_XML

/*-----------------------------------------------------------------------------------------------*/
FUNCTION SetGetDirPDF( cMes_Anio )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cSQLQuery,lPathPDF,cField_PDF,cRFC_Emisor,cNameDir_PDF,cDir_PDF,Handle,cFileTMP,lCreatePath

  cSQLQuery  := "SELECT nif FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cRFC_Emisor:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  cSQLQuery:= "SELECT path_filepdf FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cField_PDF:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  lPathPDF:= .F.
  IF cField_PDF != NIL
     IF !Empty( AllTrim( cField_PDF ) )
         cFileTMP:= cField_PDF + "\" + "Test.tmp"
         Handle := hb_FCreate(cFileTMP, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
         IF Handle == F_ERROR
            lCreatePath:= .T.
         ELSE
            lCreatePath:= .F.
            lPathPDF:= .F.
         ENDIF
         fErase( cFileTMP )
         FClose( Handle )
         IF lCreatePath
            cNameDir_PDF:= Application:cDirectory + "EMPRESAS"
            cNameDir_PDF:= cNameDir_PDF + "\" + AllTrim( cRFC_Emisor )
            IF !hb_DirExists( cNameDir_PDF )
               MAKEDIR( cNameDir_PDF )
            ENDIF
            lPathPDF:= .T.
         ELSE
            cNameDir_PDF:= cField_PDF
         ENDIF
     ELSE
        cNameDir_PDF:= Application:cDirectory + "EMPRESAS"
        cNameDir_PDF:= cNameDir_PDF + "\" + AllTrim( cRFC_Emisor )
        IF !hb_DirExists( cNameDir_PDF )
           MAKEDIR( cNameDir_PDF )
        ENDIF
        lPathPDF:= .T.
     ENDIF
  ELSE
     cNameDir_PDF:= Application:cDirectory + "EMPRESAS"
     cNameDir_PDF:= cNameDir_PDF + "\" + AllTrim( cRFC_Emisor )
     IF !hb_DirExists( cNameDir_PDF )
        MAKEDIR( cNameDir_PDF )
     ENDIF
     lPathPDF:= .T.
  ENDIF
  IF lPathPDF
     cDir_PDF:= cNameDir_PDF + "\SAT"
     IF !hb_DirExists( cDir_PDF )
        MAKEDIR( cDir_PDF )
     ENDIF
     cDir_PDF:= cNameDir_PDF + "\SAT\PDF"
     IF !hb_DirExists( cDir_PDF )
        MAKEDIR( cDir_PDF )
     ENDIF
     cDir_PDF:= cNameDir_PDF + "\SAT\PDF\" + cMes_Anio
     IF !hb_DirExists( cDir_PDF )
        MAKEDIR( cDir_PDF )
     ENDIF
  ELSE
     cDir_PDF:= cNameDir_PDF
     IF !hb_DirExists( cDir_PDF )
        MAKEDIR( cDir_PDF )
     ENDIF
     cDir_PDF:= cNameDir_PDF + "\" + cMes_Anio
     IF !hb_DirExists( cDir_PDF )
        MAKEDIR( cDir_PDF )
     ENDIF
  ENDIF

  RETURN cDir_PDF

/*-----------------------------------------------------------------------------------------------*/
FUNCTION SetGetDirTMP( cMes_Anio )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cSQLQuery,lPathTMP,cRFC_Emisor,cNameDir_TMP,cDir_TMP,cField_XML,cFileTMP,lCreatePath,Handle

  cSQLQuery  := "SELECT nif FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cRFC_Emisor:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  cSQLQuery:= "SELECT path_filexml FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cField_XML:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  IF Upper(GetComputerName())!="JORGE"
     cSQLQuery := "SELECT path_filexml FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
     cField_XML:= AppData:oMySQLMain:QueryValue( cSQLQuery )
     cField_XML:= StrTran( cField_XML, "XML", "TMP" )
  ENDIF
  lPathTMP:= .F.
  IF cField_XML != NIL
     IF !Empty( AllTrim( cField_XML ) )
         cFileTMP:= cField_XML + "\" + "Test.tmp"
         Handle := hb_FCreate(cFileTMP, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
         IF Handle == F_ERROR
            lCreatePath:= .T.
         ELSE
            lCreatePath:= .F.
            lPathTMP:= .F.
         ENDIF
         fErase( cFileTMP )
         FClose( Handle )
         IF lCreatePath
            cNameDir_TMP:= Application:cDirectory + "EMPRESAS"
            cNameDir_TMP:= cNameDir_TMP + "\" + AllTrim( cRFC_Emisor )
            IF !hb_DirExists( cNameDir_TMP )
               MAKEDIR( cNameDir_TMP )
            ENDIF
            lPathTMP:= .T.
         ELSE
            cNameDir_TMP:= cField_XML
         ENDIF
     ELSE
        cNameDir_TMP:= Application:cDirectory + "EMPRESAS"
        cNameDir_TMP:= cNameDir_TMP + "\" + AllTrim( cRFC_Emisor )
        IF !hb_DirExists( cNameDir_TMP )
           MAKEDIR( cNameDir_TMP )
        ENDIF
        lPathTMP:= .T.
     ENDIF
  ELSE
     cNameDir_TMP:= Application:cDirectory + "EMPRESAS"
     cNameDir_TMP:= cNameDir_TMP + "\" + AllTrim( cRFC_Emisor )
     IF !hb_DirExists( cNameDir_TMP )
        MAKEDIR( cNameDir_TMP )
     ENDIF
     lPathTMP:= .T.
  ENDIF
  IF lPathTMP
     cDir_TMP:= cNameDir_TMP + "\SAT"
     IF !hb_DirExists( cDir_TMP )
        MAKEDIR( cDir_TMP )
     ENDIF
     cDir_TMP:= cNameDir_TMP + "\SAT\TMP"
     IF !hb_DirExists( cDir_TMP )
        MAKEDIR( cDir_TMP )
     ENDIF
     cDir_TMP:= cNameDir_TMP + "\SAT\TMP\" + cMes_Anio
     IF !hb_DirExists( cDir_TMP )
        MAKEDIR( cDir_TMP )
     ENDIF
  ELSE
     cDir_TMP:= cNameDir_TMP // + "\XML"
     IF !hb_DirExists( cDir_TMP )
        MAKEDIR( cDir_TMP )
     ENDIF
     cDir_TMP:= cNameDir_TMP + "\" + cMes_Anio
     IF !hb_DirExists( cDir_TMP )
        MAKEDIR( cDir_TMP )
     ENDIF
  ENDIF

  RETURN cDir_TMP

/*-----------------------------------------------------------------------------------------------*/
FUNCTION SetGetDirPDFRemis( cMes_Anio )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cSQLQuery, lPathPDF, cField_PDF, cRFC_Emisor
  LOCAL cNameDir_PDF, cDir_PDF

  cNameDir_PDF:= Application:cDirectory + "REMISIONES"
  cNameDir_PDF:= cNameDir_PDF

  IF !hb_DirExists( cNameDir_PDF )
     MAKEDIR( cNameDir_PDF )
  ENDIF
  cDir_PDF:= cNameDir_PDF + "\PDF"
  IF !hb_DirExists( cDir_PDF )
     MAKEDIR( cDir_PDF )
  ENDIF
  cDir_PDF:= cNameDir_PDF + "\" + cMes_Anio
  IF !hb_DirExists( cDir_PDF )
     MAKEDIR( cDir_PDF )
  ENDIF

  RETURN cDir_PDF

/*-----------------------------------------------------------------------------------------------*/
FUNCTION Intervalo72Hrs(dFecha2,cHora2,dFecha1,cHora1)
/*-----------------------------------------------------------------------------------------------*/
   LOCAL nMIN, nHOR, cHoras

   nHOR = val(substr(cHora2,1,2)) - val(substr(cHora1,1,2)) + ((dFecha2 - dFecha1) * 24)
   if val(substr(cHora2,4,2)) < val(substr(cHora1,4,2))
      nHOR = nHOR - 1
      nMIN = val(substr(cHora2,4,2)) - val(substr(cHora1,4,2)) + 60
   else
      nMIN = val(substr(cHora2,4,2)) - val(substr(cHora1,4,2))
   endif
   if nMIN > 60
      nMIN = mod(nMIN,60)
      nHOR = int(nMIN / 60)
   endif
   cHoras:= AllTrim(str(nHOR))+":"+AllTrim(str(nMIN))

   RETURN cHoras

/*-----------------------------------------------------------------------------------------------*/
FUNCTION Numero2String(nNumber,nDecimal)
  LOCAL cNumber,cPicture

  IF nDecimal==NIL
     nDecimal:= 2
  ENDIF

  DO CASE
     CASE nDecimal==1; cPicture:= '999,999,999.9'
     CASE nDecimal==2; cPicture:= '999,999,999.99'
     CASE nDecimal==3; cPicture:= '999,999,999.999'
     CASE nDecimal==4; cPicture:= '999,999,999.9999'
     CASE nDecimal==5; cPicture:= '999,999,999.99999'
     CASE nDecimal==6; cPicture:= '999,999,999.999999'
     CASE nDecimal==7; cPicture:= '999,999,999.9999999'
     CASE nDecimal==8; cPicture:= '999,999,999.99999999'
  ENDCASE
  cNumber:= AllTrim(Transform(nNumber,cPicture) )
  cNumber:= StrTran(cNumber, ',' )

  RETURN cNumber

/*-----------------------------------------------------------------------------------------------*/
// Candado antes de grabar el encabezado capturado (facturas_historico).
// .T. = se puede grabar. .F. = el registro en memoria trae UUID (CFDI timbrado):
// se deshace el AddNew/Edit, se avisa y no se graba nada. 24-dic-2026: la NC
// B00048125 se grabo sobre la factura timbrada B00047913 (Facturas SIA).
/*-----------------------------------------------------------------------------------------------*/
FUNCTION CandadoUUID( oDS )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL xUUID, xFolio

  TRY
     xUUID  := oDS:uuid
     xFolio := oDS:folio_factura
  CATCH
     RETURN .T.
  END TRY
  IF ! HB_ISCHAR( xUUID ) .OR. Empty( AllTrim( xUUID ) )
     RETURN .T.
  ENDIF
  IF oDS:lOnAppend() .OR. oDS:lOnEdit()
     oDS:Cancel()
  ENDIF
  AvisoGrande( "NO SE GRAB" + Chr(211) + " EL ENCABEZADO." + CRLF + CRLF + ;
               "El registro en memoria es el CFDI timbrado " + ;
               IIF( HB_ISCHAR( xFolio ), AllTrim( xFolio ), "" ) + CRLF + ;
               "(UUID " + AllTrim( xUUID ) + ")." + CRLF + ;
               "Para no sobrescribirlo no se grab" + Chr(243) + " nada." + CRLF + CRLF + ;
               "Cierre la captura y vuelva a empezar.", "Facturaci" + Chr(243) + "n" )

RETURN .F.