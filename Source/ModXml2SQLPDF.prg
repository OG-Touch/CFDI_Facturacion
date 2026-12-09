/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModXml2SQLPDF.prg
 * Descripción:
 * Autor:
 * Fecha: 27/10/2025
 */

#include "Xailer.ch"
#include "simpleio.ch"
#include "directry.ch"
#include "fileio.ch"

//------------------------------------------------------------------------------
// RecuperarTimbradoXML()
//
// Recupera UNICAMENTE los datos fiscales de un XML ya timbrado y actualiza
// el registro existente en facturas_historico.
//
// NO crea facturas.
// NO modifica facturas_detalle.
// NO vuelve a timbrar.
//------------------------------------------------------------------------------
FUNCTION RecuperarTimbradoXML( Self AS CLASS TFormFacturaSIA, cFileXML )

   LOCAL hXML
   LOCAL cSQLQuery
   LOCAL lSuccess

   LOCAL cUUID
   LOCAL cFechaTimbrado
   LOCAL cCertificadoCFDI
   LOCAL cCertificadoSAT
   LOCAL cSelloCFDI
   LOCAL cSelloSAT
   LOCAL cCadenaOriginal
   LOCAL cCadenaSAT

   //--------------------------------------------------------------------------
   // Verificar que exista el XML timbrado.
   //--------------------------------------------------------------------------
   IF Empty( cFileXML ) .OR. ! hb_FileExists( cFileXML )
      RETURN .F.
   ENDIF
   //--------------------------------------------------------------------------
   // Cargar XML.
   //--------------------------------------------------------------------------
   hXML := cfdi_xml_cargar( 0, cFileXML )

   IF ! cfdi_xml_valido( hXML )
      RETURN .F.
   ENDIF

   //--------------------------------------------------------------------------
   // Datos del Timbre Fiscal Digital.
   //--------------------------------------------------------------------------
   cUUID := cfdi_xml_atributo( hXML, ;
              "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital", ;
              "UUID" )

   cFechaTimbrado := cfdi_xml_atributo( hXML, ;
              "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital", ;
              "FechaTimbrado" )

   cCertificadoSAT := cfdi_xml_atributo( hXML, ;
              "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital", ;
              "NoCertificadoSAT" )

   cSelloCFDI := cfdi_xml_atributo( hXML, ;
              "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital", ;
              "SelloCFD" )

   cSelloSAT := cfdi_xml_atributo( hXML, ;
              "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital", ;
              "SelloSAT" )

   //--------------------------------------------------------------------------
   // Certificado del emisor.
   //--------------------------------------------------------------------------
   cCertificadoCFDI := cfdi_xml_atributo( hXML, "cfdi:Comprobante", "NoCertificado" )

   //--------------------------------------------------------------------------
   // Cadenas originales.
   //--------------------------------------------------------------------------
   cCadenaOriginal := cfdi_cadena_original( hXML )
   cCadenaSAT      := cfdi_cadena_original_sat( hXML )

   //--------------------------------------------------------------------------
   // Un XML sin UUID NO lo consideramos timbrado.
   //--------------------------------------------------------------------------
   IF Empty( cUUID )
      cfdi_destruir( hXML )
      RETURN .F.
   ENDIF

   //--------------------------------------------------------------------------
   // Actualizar UNICAMENTE los datos fiscales de la factura existente.
   //--------------------------------------------------------------------------
   TEXT INTO cSQLQuery
      UPDATE facturas_historico SET
         certificado_cfdi=?,
         sello_cfdi=?,
         cadena_original=?,
         certificado_sat=?,
         sello_timbre=?,
         cadena_timbre=?,
         uuid=?,
         fecha_timbrado=?,
         estatus=?,
         vigente=?
      WHERE folio_factura=? AND id_empresa=?
   ENDTEXT

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQLQuery, ;
                   cCertificadoCFDI, ;
                   cSelloCFDI, ;
                   cCadenaOriginal, ;
                   cCertificadoSAT, ;
                   cSelloSAT, ;
                   cCadenaSAT, ;
                   cUUID, ;
                   cFechaTimbrado, ;
                   "T", ;
                   "S", ;
                   ::oSQLHistorico:folio_factura, ;
                   AppData:cIDCompany )

   AppData:oMySQLMain:lDisplayErrors := .F.

   lSuccess := AppData:oMySQLMain:Execute( cSQLQuery )

   AppData:oMySQLMain:lDisplayErrors := .T.
   //--------------------------------------------------------------------------
   // Liberar XML.
   //--------------------------------------------------------------------------
   cfdi_destruir( hXML )

RETURN lSuccess

//------------------------------------------------------------------------------
FUNCTION MetaData2Xls( oSender )
  LOCAL xFile,cTxtFile,nLines,nn,aArray

  xFile:= ""
  WITH OBJECT TFormPathXML():New(Application:oActiveform)
       :oGroupBox1:lEnabled:= .F.
       :oGroupBox2:lEnabled:= .F.
       :oED_ArchivoTxt:SetFocus(.T.)
       :ShowModal()
       IF :nModalResult=mrOK
          xFile:= :oED_ArchivoTxt:value
       ENDIF
       :End()
       :oParent:End()
  END WITH
  IF !Empty(xFile)
     CrearExcelDeMetadata(xFile)
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
STATIC FUNCTION CrearExcelDeMetadata(xFile)
//------------------------------------------------------------------------------
  LOCAL oXML,oSheet,nCols,lMesas,nLineas,cEmpresa,aItems,cSQLQuery,aArray,cTxtFile,nLines,aLineas,hMeta
  LOCAL cFile,lPrimero,hDatos,nLenArray,cProducto,nn,lTotales,aTotales,cNombreSuc,nDesctos,xMeta,cTxtRead
  LOCAL dFechaTit,oExcel,nLenPagos,nSubTotal,nIva,nTotal,aFormasPago,nISR,cTipoComprobante,lCancelado

  Wait_On("generando hoja de excel" )

  cFile:= "\Metadata"+".xml"

  cFile:= GetFolderPersonal() + cFile

  oXML:= ExcelWriterXML():New(cFile)
  oXML:setOverwriteFile(.t.)
  oXML:showErrorSheet( .T. )

  oSheet:= oXML:addSheet('Facturas por Periodo')
  nLineas:= 0

  WITH OBJECT oXML:addStyle( 'totales' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(12)
       :bgColor('#AEAAAA')
  END WITH
  WITH OBJECT oXML:addStyle( 'numberCan' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('numberx')
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
       :bgColor('#FF4500') // ROJO
  END WITH
  WITH OBJECT oXML:addStyle('Heads')
      :alignHorizontal('Center')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#AEAAAA')
  END WITH
  WITH OBJECT oXML:addStyle('celdas')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('celdasx')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#FF4500') // ROJO
  END WITH

  oSheet:writeString(++nLineas,1,"REPORTE DE VENTAS DESCARGADOS DEL PORTAL DEL SAT (MetaData)")
  oSheet:writeString(++nLineas,1,DToC( Date() ) + " " + Time() )
  oSheet:writeString(++nLineas,1,Application:oMainForm:oLBExEmpresa:cText )

  FOR nCols:= 1 TO 2
      oSheet:columnWidth( nCols, 80 )
  NEXT

  oSheet:columnWidth( 3, 90 )
  oSheet:columnWidth( 4, 200 )

  FOR nCols:= 5 TO 7
      oSheet:columnWidth( nCols, 80 )
  NEXT
  FOR nCols:= 8 TO 9
      oSheet:columnWidth( nCols, 80 )
  NEXT
  FOR nCols:= 11 TO 14
      oSheet:columnWidth( nCols, 110 )
  NEXT
  aItems:= { "Uuid",;                   // 1
             "RfcEmisor",;              // 2
             "NombreEmisor",;           // 3
             "RfcReceptor",;            // 4
             "NombreReceptor",;         // 5
             "RfcPac",;                 // 6
             "FechaEmision",;           // 7
             "FechaCertificacionSat",;  // 8
             "Monto",;                  // 9
             "EfectoComprobante",;      // 10
             "Estatus",;                // 11
             "FechaCancelacion" }       // 12
  ++nLineas
  ++nLineas

  FOR nCols:= 1 TO 9
      oSheet:writeString( nLineas, nCols, aItems[nCols], 'Heads' )
  NEXT

  cTxtFile := MemoRead(xFile)
  nLines   := MlCount(cTxtFile)

  nSubTotal:= 0
  nIva     := 0
  nTotal   := 0
  nISR     := 0
  nDesctos := 0

  aLineas:= {}
  hMeta:= FOPEN( xFile )
  DO WHILE !EMPTY( cTxtRead:= FReadLn( hMeta ) )
     IF VALTYPE( cTxtRead ) != "U"
        aArray:= HB_ATokens( Trim(cTxtRead), "~" )
        AAdd( aLineas, aArray )
     ENDIF
  ENDDO
  FCLOSE( hMeta )
  nLines:= LEN(aLineas)
  aArray:= AClone(aLineas)

  FOR nn := 2 TO nLines
      ++nLineas
      lCancelado:= .F.
      FOR nCols:= 1 TO Len(aArray[nn])
          IF nCols==11
             IF aArray[nn,nCols]=="0"
                 lCancelado:= .T.
             ENDIF
          ENDIF
      NEXT
      FOR nCols:= 1 TO Len(aArray[nn])
          IF nCols==9
             IF !lCancelado
                oSheet:writeNumber( nLineas,nCols, Val(aArray[nn,nCols]), 'numberCan' )
                nTotal+= Val(aArray[nn,nCols])
             ELSE
                oSheet:writeNumber( nLineas,nCols, Val(aArray[nn,nCols]), 'numberx' )
             ENDIF
          ELSE
             IF !lCancelado
                oSheet:writeString( nLineas,nCols, aArray[nn,nCols], 'celdas' )
             ELSE
                oSheet:writeString( nLineas,nCols, aArray[nn,nCols], 'celdasx' )
             ENDIF
          ENDIF
      NEXT
  NEXT

  ++nLineas
  ++nLineas
  oSheet:writeString( nLineas, 5, "TOTALES (Solo Facturas Vigentes)", 'Heads' )
  oSheet:writeNumber( nLineas, 9, nTotal, 'totales' )

  Wait_Off()
  oXML:writeData( cFile )
  TRY
      oExcel:= GetActiveObject( "Excel.Application" )
  CATCH
     TRY
        oExcel:= CreateObject( "Excel.Application" )
     CATCH
        Alert( "ERROR! Excel not available. [" + Ole2TxtError()+ "]" )
        RETURN .F.
     END
  END
  oExcel:WorkBooks:Open( cFile )
  oExcel:visible:= .T.
  oExcel:= NIL

 RETURN NIL

//------------------------------------------------------------------------------
FUNCTION GenerarPDFdeXML( oSender )
  LOCAL cPathFileXML,cPathFolderXML

  WITH OBJECT TFormPathXML():New(Application:oActiveform)
       :ShowModal()
       IF :nModalResult=mrOK
          cPathFileXML:= AllTrim(:oEditXMLFolder:Value)
          cPathFolderXML:= AllTrim( :oEditXPDFsFolder:Value)
          IF !Empty(cPathFileXML)
             GeneraReciboPDF(cPathFileXML)
          ELSE
            IF !Empty(cPathFolderXML)
               GeneraPDFdeFolder(cPathFolderXML)
            ENDIF
          ENDIF
       ENDIF
       :End()
       :oParent:End()
  END WITH
RETURN Nil

//------------------------------------------------------------------------------
FUNCTION GeneraFacturaPDF( cFileXMl )
   LOCAL cFilePDF,xMES_ANIO,cDirPDF

   WITH OBJECT TFacturaPDF():Create()
        IF :XmlExists(cFileXMl)
           :LoadXmlData()
           xMES_ANIO:= SubStr(:hCFD["cfdi_fecha_factura"], 9, 2 )
           xMES_ANIO:= xMES_ANIO + "/" + SubStr(:hCFD["cfdi_fecha_factura"], 6, 2 )
           xMES_ANIO:= xMES_ANIO + "/" + SubStr(:hCFD["cfdi_fecha_factura"], 1, 4 )
           xMES_ANIO:= CToD(xMES_ANIO)
           xMES_ANIO:= Upper(CMonth(xMES_ANIO) )+"_"+StrZero(YEAR(xMES_ANIO), 4 )
           cDirPDF:= SetGetDirPDF( xMES_ANIO )
           :New(cFileXMl,cDirPDF)
           cFilePDF:= :cFilePDF
           IF :ImprimeFactura()
              :End( .F. )
           ENDIF
           IF hb_isPointer( :pPdf )
              HPDF_Free( :pPdf )
           ENDIF
       ENDIF
   END WITH
   ShellExecute(, "open", cFilePDF,,, SW_SHOWNORMAL)

RETURN Nil

//------------------------------------------------------------------------------
FUNCTION GeneraReciboPDF( cFileXML )
   LOCAL cFilePDF

   WITH OBJECT TFacturaPDF():Create()
        :New(cFileXML)
        cFilePDF:= :cFilePDF
        IF :ImprimeFactura()
           :End( .F. )
        ENDIF
        IF hb_isPointer( :pPdf )
           HPDF_Free( :pPdf )
        ENDIF
   END WITH
   ShellExecute(, "explorer", cFilePDF,,, SW_SHOWNORMAL)

RETURN Nil

//------------------------------------------------------------------------------
FUNCTION GeneraPDFdeFolder( cFolder )
   LOCAL aDir,aFile,cFilePDF,cFileXML,xMes_Anio,cDirPDF

   Wait_On("Generando PDF's esto puede durar unos minutos","Nómina SIA" )
   aDir:= Directory( cFolder+"\*.xml" )
   FOR EACH aFile IN aDir
       cFileXML:= cFolder+"\"+aFile[F_NAME]
       IF HB_FileExists( cFileXML )
          WITH OBJECT TFacturaPDF():Create()
                :XmlExists(cFileXML)
                :LoadXmlData()
                xMes_Anio:= SubStr(:hCFD["cfdi_fecha_factura"], 9, 2 )
                xMes_Anio:= xMes_Anio + "/" + SubStr(:hCFD["cfdi_fecha_factura"], 6, 2 )
                xMes_Anio:= xMes_Anio + "/" + SubStr(:hCFD["cfdi_fecha_factura"], 1, 4 )
                xMes_Anio:= CToD(xMes_Anio)
                xMes_Anio:= Upper(CMonth(xMes_Anio) )+"_"+StrZero(YEAR(xMes_Anio), 4 )
                cDirPDF:= SetGetDirPDF( xMes_Anio )
                :New(cFileXML,cDirPDF)
                cFilePDF:= :cFilePDF
                IF :ImprimeFactura()
                   :End( .F. )
                ENDIF
                IF hb_isPointer( :pPdf )
                   HPDF_Free( :pPdf )
                ENDIF
          END WITH
       ENDIF
   NEXT
   Wait_Off()
   ShellExecute(, "explorer", cFolder,,, SW_SHOWNORMAL)

RETURN Nil

//------------------------------------------------------------------------------
FUNCTION GeneraPDFdePortal( cPathFolderXML )
  LOCAL cDirXML,cDirPDF,xMes_Anio,cFileXMLOld,cFileXMLNew,aDir,aFile,cFilePDF

  Wait_On("Generando XML's esto puede durar unos minutos","XML's" )
  aDir:= Directory( cPathFolderXML+"\*.xml" )
  FOR EACH aFile IN aDir
      cFileXMLOld:= cPathFolderXML+"\"+aFile[F_NAME]
      WITH OBJECT TFacturaPDF():Create()
           IF !:XmlExists(cFileXMLOld)
               :LoadXmlData()
               xMes_Anio:= SubStr(:hCFD["cfdi_fecha_factura"], 9, 2 )
               xMes_Anio:= xMes_Anio + "/" + SubStr(:hCFD["cfdi_fecha_factura"], 6, 2 )
               xMes_Anio:= xMes_Anio + "/" + SubStr(:hCFD["cfdi_fecha_factura"], 1, 4 )
               xMes_Anio:= CToD(xMes_Anio)
               xMes_Anio:= Upper(CMonth(xMes_Anio) )+"_"+StrZero(YEAR(xMes_Anio), 4 )
               cDirXML:= SetGetDirXML( xMes_Anio )
               cFileXMLNew:= cDirXML + "\"+ ;
                             AllTrim(:hCFD["cfdi_rfc_empresa"])+;
                             AllTrim(:hCFD["cfdi_folio_factura"]) + ".XML"
               IF !HB_FileExists(cFileXMLNew)
                  hb_FCopy( cFileXMLOld, cFileXMLNew )
                  cDirPDF:= SetGetDirPDF( xMes_Anio )
                  :New(cFileXMLNew,cDirPDF)
                  cFilePDF:= :cFilePDF
                  IF :ImprimeFactura()
                     :End( .F. )
                  ENDIF
                  IF hb_isPointer( :pPdf )
                     HPDF_Free( :pPdf )
                  ENDIF
               ENDIF
           ENDIF
      END WITH
  NEXT
  Wait_Off()

  RETURN NIL

//------------------------------------------------------------------------------
FUNCTION EmpakarPDFyXML()

   WITH OBJECT TFormZip():New()
        :ShowModal()
        IF :nModalResult == mrOK
           // :cStringPedidos
        ENDIF
        :End()
        :oParent:End()
   END WITH

   RETURN NIL

//------------------------------------------------------------------------------
FUNCTION LeerArchivosXML( aXMLs,cFolder, nProceso )
   LOCAL nn,aFiles

   nn:= 0
   FOR EACH aFiles IN aXMLs
       IF __objHasMsg(AppData, "oWaitOnMeter" )
          ++Appdata:oWaitOnMeter:nValue
       ENDIF
       IF ++nn == 25
          ProcessMessages()
          nn:= 0
       ENDIF
       IF nProceso == 2
          Load_XML( cFolder + "\" + aFiles[1], .T. )
       ELSE
          Load_XML( cFolder + "\" + aFiles[1], .F. )
       ENDIF
   NEXT

RETURN Nil

*******************************************************************************
/* Cargamos el HASH con los datos del XML
  Si lGrabar es .T. solo se graban los totales
*/
*******************************************************************************
FUNCTION Load_XML(cFileXML,lGrabar)
  LOCAL xVarAuxiliar,aFormaPago,aMetodoPago,nn,nLenPagos,aRegimen,aUsoCFD,aRelacion
  LOCAL nLenRelacion,cSQLQuery,aPeriocidad,aMeses,cEstado,cMunicipio,oSQLcp,HH,hXML,hCFD

  IF lGrabar==NIL
     lGrabar:= .F.
  ENDIF

  HH:= 0
  IF !hb_FileExists( cFileXML )
     // MsgStop( "ERROR! No Existe! el archivo XML" + CRLF + cFileXML )
     RETURN .F.
  ENDIF
  hXML:= cfdi_xml_cargar( HH, cFileXML )
  if ! cfdi_xml_valido( hXML )
     // MsgStop( "ERROR! No es posible cargar el archivo XML" + CRLF + cFileXML )
     RETURN .F.
  ENDIF

  aPeriocidad:= { "01 Diario", ;
                  "02 Semanal", ;
                  "03 Quincenal", ;
                  "04 Mensual",;
                  "05 Bimestral" }
  aMeses:= { "01 Enero", ;
             "02 Febrero", ;
             "03 Marzo", ;
             "04 Abrl", ;
             "05 Mayo", ;
             "06 Junio", ;
             "07 Julio", ;
             "08 Agosto", ;
             "09 Septiembre", ;
             "10 Octubre", ;
             "11 Noviembre", ;
             "12 Diciembre" }

  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat"
  aUsoCFD:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_regimen,nombre_regimen FROM cat_regimenfiscal"
  aRegimen:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
  aFormaPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
  aMetodoPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  aMetodoPago:= { "PUE Pago en una sola exhibición", ;
                  "PIP Pago inicial y parcialidades", ;
                  "PPD Pago en parcialidades o diferido"}

  aRelacion:= {"01 Nota de crédito de los documentos relacionados", ;
               "02 Nota de débito de los documentos relacionados",;
               "03 Devolución de mercancía sobre facturas o traslados previos", ;
               "04 Sustitución de los CFDI previos", ;
               "05 Traslados de mercancias facturados previamente", ;
               "06 Factura generada por los traslados previos", ;
               "07 CFDI por aplicación de anticipo" }

  hCFD:= InitHASH()

  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "Descuento" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_descuento"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "Total" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_total"]:= Val( hb_ValToStr( xVarAuxiliar ) )
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante","Fecha" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_fecha_factura"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "SubTotal" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_subtotal"]:= Val( hb_ValToStr( xVarAuxiliar ) )
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "Version" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_version"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "Folio" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_folio_factura"]:= xVarAuxiliar
  ENDIF

  nLenPagos:= Len(aFormaPago)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "FormaPago" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_forma_pago"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aFormaPago[nn,1]==xVarAuxiliar
            hCFD["cfdi_forma_pago"]:= aFormaPago[nn,1]+ " " + aFormaPago[nn,2]
         ENDIF
     NEXT nn
  ENDIF
  nLenPagos:= Len(aMetodoPago)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "MetodoPago" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_metodo_pago"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF Left(aMetodoPago[nn],3)==xVarAuxiliar
            hCFD["cfdi_metodo_pago"]:= aMetodoPago[nn]
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "CondicionesDePago" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_condicion_pago"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "NumCtaPago" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_cuenta_pago"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "LugarExpedicion" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_lugar_exp"]:= xVarAuxiliar
     cEstado:= ""
     cMunicipio:= ""
     cSQLQuery:= "SELECT * FROM cat_codpos WHERE id_codpos='"+hCFD["cfdi_lugar_exp"]+"'"
     oSQLcp:= AppData:oMySQLMain:Query(cSQLQuery)
     oSQLcp:nCursorLocation:= adUseClient
     oSQLcp:nCursorType:= adOpenDynamic
     oSQLcp:nLockType:= adLockOptimistic
     oSQLcp:Open()
     IF oSQLcp:RecCount() > 0
        cSQLQuery:= "SELECT nombre_estado FROM cat_estados WHERE "+;
                    "id_estado='"+oSQLcp:id_estado+"'"
        cEstado:= AppData:oMySQLMain:QueryValue(cSQLQuery)
        IF cEstado==NIL
           cEstado:= ""
        ENDIF
        IF !Empty(cEstado)
           cEstado:= Upper(cEstado)
           cSQLQuery:= "SELECT nombre_municipio FROM cat_municipios WHERE "+;
                       "id_estado='"+oSQLcp:id_estado+"' AND "+;
                       "id_municipio='"+oSQLcp:id_municipio+"'"
           cMunicipio:= AppData:oMySQLMain:QueryValue(cSQLQuery)
           IF cMunicipio=NIL
              cMunicipio:= ""
           ENDIF
        ENDIF
        hCFD["cfdi_lugar_exp"]:= hCFD["cfdi_lugar_exp"] + " " + cMunicipio+" " +cEstado
     ENDIF
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "TipoDeComprobante" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_comprobante"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","UUID" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_uuid"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","FechaTimbrado" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_fecha_timbre"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","NoCertificadoSAT" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_certi_sat"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloCFD" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_sello_sat"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloSAT" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_sello_cfd"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Importe" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_importe_iva"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","TasaOCuota" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_porciento_iva"]:= xVarAuxiliar
  ENDIF
  nLenRelacion:= Len(aRelacion)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:CfdiRelacionados", "TipoRelacion" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_tiporelacion"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenRelacion
         IF Left(aRelacion[nn],2)==xVarAuxiliar
            hCFD["cfdi_tiporelacion"]:= aRelacion[nn]
         ENDIF
     NEXT nn
  ENDIF
  nLenPagos:= Len(aRegimen)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Emisor", "RegimenFiscal" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_regimen"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aRegimen[nn,1]==xVarAuxiliar
            hCFD["cfdi_regimen"]:= aRegimen[nn,1]+" "+hb_utf8tostr( aRegimen[nn,2] )
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Emisor", "Nombre" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_nombre_empresa"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Emisor", "Rfc" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_rfc_empresa"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Receptor", "Nombre" )
  IF !Empty( xVarAuxiliar )
     xVarAuxiliar:= hb_strToUTF8(xVarAuxiliar)
     hCFD["cfdi_nombre_cliente"]:= StrTran(xVarAuxiliar,"&amp;",'&',)
     hCFD["cfdi_nombre_cliente"]:= StrTran(hCFD["cfdi_nombre_cliente"],"&quot;",'"' )
     hCFD["cfdi_nombre_cliente"]:= StrTran(hCFD["cfdi_nombre_cliente"],"&lt;",'<' )
     hCFD["cfdi_nombre_cliente"]:= StrTran(hCFD["cfdi_nombre_cliente"],"&gt;",'>' )
     hCFD["cfdi_nombre_cliente"]:= StrTran(hCFD["cfdi_nombre_cliente"],"&apos;","'" )
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Receptor", "Rfc" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_rfc_cliente"]:= xVarAuxiliar
     xVarAuxiliar:= hb_strToUTF8(xVarAuxiliar)
     hCFD["cfdi_rfc_cliente"]:= StrTran(xVarAuxiliar,"&amp;",'&',)
     hCFD["cfdi_rfc_cliente"]:= StrTran(hCFD["cfdi_rfc_cliente"],"&quot;",'"' )
     hCFD["cfdi_rfc_cliente"]:= StrTran(hCFD["cfdi_rfc_cliente"],"&lt;",'<' )
     hCFD["cfdi_rfc_cliente"]:= StrTran(hCFD["cfdi_rfc_cliente"],"&gt;",'>' )
     hCFD["cfdi_rfc_cliente"]:= StrTran(hCFD["cfdi_rfc_cliente"],"&apos;","'" )
  ENDIF
  nLenPagos:= Len( aUsoCFD )
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Receptor", "UsoCFDI" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_uso_cliente"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aUsoCFD[nn,1]==xVarAuxiliar
            hCFD["cfdi_uso_cliente"]:= aUsoCFD[nn,1]+" "+aUsoCFD[nn,2]
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Receptor", "DomicilioFiscalReceptor" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_codpos_cliente"]:= xVarAuxiliar
  ENDIF
  nLenPagos:= Len(aRegimen)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Receptor", "RegimenFiscalReceptor" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_regimen_cliente"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aRegimen[nn,1]==xVarAuxiliar
            hCFD["cfdi_regimen_cliente"]:= aRegimen[nn,1]+" "+aRegimen[nn,2]
         ENDIF
     NEXT nn
  ENDIF
  nLenPagos:= Len(aPeriocidad)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Periodicidad" )
  IF !Empty( xVarAuxiliar )
     FOR nn:= 1 TO nLenPagos
         hCFD["cfdi_periocidad"]:= xVarAuxiliar
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Meses" )
  IF !Empty( xVarAuxiliar )
     FOR nn:= 1 TO nLenPagos
         hCFD["cfdi_meses"]:= xVarAuxiliar
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Año" )
  IF !Empty(xVarAuxiliar)
     hCFD["cfdi_año"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante","NoCertificado" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_certi_cfd"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Base" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_iva_base"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Impuesto" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_iva_impuesto"]:= Val( hb_ValToStr( xVarAuxiliar ) )
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","TasaOCuota" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_iva_tasa"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Importe" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_iva_importe"]:= Val( hb_ValToStr( xVarAuxiliar ) )
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:InformacionGlobal","Periodicidad" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_periocidad"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:InformacionGlobal","Meses" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_meses"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:InformacionGlobal","Año" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_año"]:= xVarAuxiliar
  ENDIF

  hCFD["cfdi_cadena_sat"]:= cfdi_cadena_original_sat(hXML )
  hCFD["cfdi_cadena_original"]:= cfdi_cadena_original(hXML )

  IF lGrabar
     GrabarSoloTotales(hXML,hCFD)
  ELSE
     GrabarXML2SQL(hXML,hCFD)
  ENDIF

  cfdi_destruir( hXML )

Return Nil

//------------------------------------------------------------------------------
FUNCTION GrabarSoloTotales(hXML,hCFD)
  LOCAL cSQLQuery,aValueUUID,cString

  cSQLQuery:= "SELECT uuid,folio_factura,iva,total FROM facturas_historico WHERE uuid='"+AllTrim(hCFD["cfdi_uuid"])+"'"
  aValueUUID:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  IF aValueUUID==NIL
     RETURN .F.
  ENDIF
  IF Len(aValueUUID)==0
     RETURN .F.
  ENDIF
  IF aValueUUID[1,3] != hCFD["cfdi_total"]

     TEXT INTO  cString
       UPDATE facturas_historico SET
              sumatoria=?,iva=?,descuentos=?,total=?
              WHERE uuid=?
     ENDTEXT

     cString:= AppData:oMySQLMain:BuildSQLSt(cString, ;
                   nvalor( hCFD["cfdi_subtotal"]) ,;
                   nvalor( hCFD["cfdi_importe_iva"] ), ;
                   nvalor( hCFD["cfdi_descuento"] ),;
                   nvalor( hCFD["cfdi_total"] ),;
                   hCFD["cfdi_uuid"] )

     IF !AppData:oMySQLMain:Execute(cString)
        // MsgStop("SIN EXISTO")
     ENDIF

  ENDIF

RETURN .T.

//------------------------------------------------------------------------------
STATIC FUNCTION NValor( uValor )
   IF uValor == NIL
      RETURN 0
   ENDIF
   IF ValType( uValor ) == "C"
      RETURN Val( uValor )
   ENDIF
   IF ValType( uValor ) == "N"
      RETURN uValor
   ENDIF
RETURN 0


//------------------------------------------------------------------------------
FUNCTION GrabarXML2SQL(hXML,hCFD)
  LOCAL cSQLQuery,lDetalle,oSQLFacturas,oSQLDetalle
  LOCAL nISR_retenido,nISR_porciento,nIVA_retenido,nIVA_porciento,nPrecio_IVA
  LOCAL cID_ClaveSAT,cID_UnidadSAT,cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio
  LOCAL cID_Importe,cID_Descto,nID_Cantidad,nID_Precio
  LOCAL nID_Importe,hRetencion,hNode,nLenDetalle,nn,hIndex,hImpuestos

  lDetalle:= .F.

  cSQLQuery:= "SELECT * FROM facturas_historico WHERE uuid='"+AllTrim(hCFD["cfdi_uuid"])+"'"

  oSQLFacturas:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLFacturas:nCursorLocation:= adUseClient
  oSQLFacturas:nCursorType:= adOpenDynamic
  oSQLFacturas:nLockType:= adLockOptimistic
  oSQLFacturas:lDisplayErrors:= .T.
  oSQLFacturas:Open()

  IF oSQLFacturas:RecCount()==0
     oSQLFacturas:AddNew()
  ELSE
     oSQLFacturas:= NIL
     RETURN NIL
  ENDIF

  oSQLFacturas:id_empresa  := AppData:cIDCompany
  oSQLFacturas:estatus     := "T"
  oSQLFacturas:vigente     := "S"
  // oSQLFacturas:por_cancelar:= "N"
  oSQLFacturas:send_email  := "S"

  IF IsAlpha(Left( hCFD["cfdi_folio_factura"],1) )
     oSQLFacturas:serie:= Left( hCFD["cfdi_folio_factura"],1)
  ENDIF

  oSQLFacturas:folio_factura   := hCFD["cfdi_folio_factura"]

  oSQLFacturas:fecha_factura   := SubStr(hCFD["cfdi_fecha_factura"],1,4)+;
                                  SubStr(hCFD["cfdi_fecha_factura"],6,2)+;
                                  SubStr(hCFD["cfdi_fecha_factura"],9,2)

  oSQLFacturas:hora_factura    := SubStr(hCFD["cfdi_fecha_factura"],12)

  oSQLFacturas:tipo_impuesto   := hCFD["cfdi_iva_impuesto"]
  oSQLFacturas:tipo_comprobante:= hCFD["cfdi_comprobante"]
  oSQLFacturas:forma_pago      := Left(hCFD["cfdi_forma_pago"],2)
  oSQLFacturas:metodo_pago     := Left(hCFD["cfdi_metodo_pago"],2)
  oSQLFacturas:condiciones_pago:= hCFD["cfdi_condicion_pago"]
  oSQLFacturas:numero_mes      := hCFD["cfdi_meses"]
  oSQLFacturas:periocidad      := hCFD["cfdi_periocidad"]
  oSQLFacturas:numero_anio     := Val(hCFD["cfdi_año"])

  IF !Empty(hCFD["cfdi_meses"])
     oSQLFacturas:tipo_factura:= "Global"
     oSQLFacturas:tipo_cfdi   := "Global"
     oSQLFacturas:send_email  := "N"
  ELSE
     oSQLFacturas:tipo_factura:= "Clientes"
     oSQLFacturas:tipo_cfdi   := "Normal"
  ENDIF

  oSQLFacturas:uso_cfdi        := Left( hCFD["cfdi_uso_cliente"],3)
  oSQLFacturas:rfc_cliente     := hCFD["cfdi_rfc_cliente"]
  oSQLFacturas:nom_cliente     := hCFD["cfdi_nombre_cliente"]
  oSQLFacturas:codpos_cliente  := hCFD["cfdi_codpos_cliente"]
  oSQLFacturas:regimen_receptor:= Left(hCFD["cfdi_regimen_cliente"],3)

  oSQLFacturas:sumatoria    := Val(hCFD["cfdi_subtotal"])
  IF Val(hCFD["cfdi_iva_importe"]) > 0
     oSQLFacturas:iva:= Val(hCFD["cfdi_iva_importe"])
     oSQLFacturas:iva_porciento:= Val(hCFD["cfdi_iva_tasa"]) * 100
  ELSE
     oSQLFacturas:iva:= 0
     oSQLFacturas:iva_porciento:= 0
  ENDIF
  oSQLFacturas:isr_retenido := Val(hCFD["cfdi_isr_retenido"])
  oSQLFacturas:total        := Val(hCFD["cfdi_total"])

  oSQLFacturas:cadena_original := hCFD["cfdi_cadena_original"]
  oSQLFacturas:cadena_timbre   := hCFD["cfdi_cadena_sat"]
  oSQLFacturas:sello_cfdi      := hCFD["cfdi_sello_cfd"]
  oSQLFacturas:sello_timbre    := hCFD["cfdi_sello_sat"]
  oSQLFacturas:certificado_cfdi:= hCFD["cfdi_certi_cfd"]
  oSQLFacturas:certificado_sat := hCFD["cfdi_certi_sat"]
  oSQLFacturas:fecha_timbrado  := hCFD["cfdi_fecha_timbre"]
  oSQLFacturas:uuid:= hCFD["cfdi_uuid"]
  oSQLFacturas:UpDate()

  cSQLQuery:= "DELETE FROM facturas_detalle WHERE " + ;
              "id_empresa='"    + AppData:cIDCompany + "' AND " + ;
              "folio_factura='" + oSQLFacturas:folio_factura + "' AND "+;
              "fecha_factura='" + DToS(oSQLFacturas:fecha_factura) + "'"

  IF ! AppData:oMySQLMain:Execute(cSQLQuery)
     RETURN NIL
  ENDIF

  cSQLQuery:= "SELECT * FROM facturas_detalle WHERE '0' ORDER BY id_empresa,folio_factura"
  oSQLDetalle:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLDetalle:nCursorLocation:= adUseClient
  oSQLDetalle:nCursorType:= adOpenDynamic
  oSQLDetalle:nLockType:= adLockOptimistic
  oSQLDetalle:lDisplayErrors:= .T.
  oSQLDetalle:Open()

  hNode:= xml_node( hXML,"cfdi:Conceptos")
  IF cfdi_xml_valido( hNode )
     nLenDetalle:= xml_node_children_number(hNode)
     FOR nn=1 to nLenDetalle
         hIndex:= xml_node_by_index(hNode,nn)
         if cfdi_xml_valido( hIndex )
            IF !Empty(xml_node_attribute(hIndex,"Descripcion"))
               cID_ClaveSAT := xml_node_attribute(hIndex,"ClaveProdServ")
               cID_UnidadSAT:= xml_node_attribute(hIndex,"ClaveUnidad")
               cID_Clave    := xml_node_attribute(hIndex,"NoIdentificacion")
               cID_Descrip  := xml_node_attribute(hIndex,"Descripcion")
               cID_Cantidad := xml_node_attribute(hIndex,"Cantidad")
               cID_Unidad   := xml_node_attribute(hIndex,"Unidad")
               cID_Precio   := xml_node_attribute(hIndex,"ValorUnitario")
               cID_Importe  := xml_node_attribute(hIndex,"Importe")
               cID_Descto   := xml_node_attribute(hIndex,"Descuento")

               cID_Clave  := IF(cID_Clave!=NIL,cID_Clave, "")
               cID_Descrip:= IF(cID_Descrip!=NIL,cID_Descrip,"")
               cID_Unidad := IF(cID_Unidad!=NIL,cID_Unidad,"")

               nID_Cantidad:= IF(cID_Cantidad!=NIL,Val(cID_Cantidad),0)
               nID_Precio  := IF(cID_Precio  !=NIL,Val(cID_Precio),0)
               nID_Importe := IF(cID_Importe !=NIL,Val(cID_Importe),0)

               hRetencion:= xml_node( hIndex,"cfdi:Impuestos/cfdi:Retenciones/cfdi:Retencion")
               nISR_retenido := 0
               nISR_porciento:= 0
               nIVA_retenido := 0
               nIVA_porciento:= 0
               nPrecio_IVA   := 0

               IF !Empty(xml_node_attribute(hRetencion,"TasaOCuota") )
                  nISR_porciento:= xml_node_attribute(hRetencion,"TasaOCuota")
                  nISR_porciento:= Val( nISR_porciento )
               ENDIF
               IF !Empty(xml_node_attribute(hRetencion,"Importe"))
                  nISR_retenido:= xml_node_attribute(hRetencion,"Importe")
                  nISR_retenido:= Val( nISR_retenido )
               ENDIF

               hImpuestos:= xml_node( hIndex,"cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado")

               IF !Empty(xml_node_attribute(hImpuestos,"TasaOCuota") )
                  nIVA_porciento:= xml_node_attribute(hImpuestos,"TasaOCuota")
                  nIVA_porciento:= Val( nIVA_porciento )
               ENDIF
               IF !Empty(xml_node_attribute(hImpuestos,"Importe"))
                  nIVA_retenido:= xml_node_attribute(hImpuestos,"Importe")
                  nIVA_retenido:= Val( nIVA_retenido )
               ENDIF
               IF !Empty(xml_node_attribute(hImpuestos,"Base"))
                  nPrecio_IVA:= xml_node_attribute(hImpuestos,"Base")
                  nPrecio_IVA:= Val( nPrecio_IVA )
               ENDIF

               oSQLDetalle:AddNew()
               oSQLDetalle:id_empresa   := AppData:cIDCompany
               oSQLDetalle:folio_factura:= hCFD["cfdi_folio_factura"]
               oSQLDetalle:fecha_factura:= hCFD["cfdi_fecha_factura"]

               oSQLDetalle:id_item := cID_Clave
               oSQLDetalle:nom_item:= cID_Descrip
               oSQLDetalle:unidad  := cID_Unidad
               oSQLDetalle:tipo_iva:= ""
               oSQLDetalle:cantidad  := nID_Cantidad
               oSQLDetalle:precio    := nID_Precio
               oSQLDetalle:precio_iva:= nID_Precio
               oSQLDetalle:subtotal  := nID_Importe
               oSQLDetalle:total     := nID_Importe
               oSQLDetalle:isr_retenido:= nISR_retenido
               oSQLDetalle:retener_isr := nISR_porciento
               oSQLDetalle:iva_importe := nIVA_retenido
               oSQLDetalle:iva_porciento:= nIVA_porciento
               oSQLDetalle:subtotal_coniva:= (nID_Importe+nIVA_retenido)-nISR_retenido

               oSQLDetalle:subtotal_descuentos:= 0
               oSQLDetalle:precio_descto:= 0
               oSQLDetalle:descto1:= 0
               oSQLDetalle:descuento:= 0
               oSQLDetalle:Update()
            ENDIF
         ENDIF
     NEXT
  ENDIF

Return .T.

*******************************************************************************
FUNCTION InitHASH()
*******************************************************************************
  LOCAL hCFD

  hCFD:= {=>}

  hCFD["cfdi_subtotal"]:= "0"
  hCFD["cfdi_descuento"]:= "0"
  hCFD["cfdi_importe_iva"]:= "0"
  hCFD["cfdi_porciento_iva"]:= "0"
  hCFD["cfdi_total"]:= "0"
  hCFD["cfdi_fecha_factura"]:= ""
  hCFD["cfdi_hora"]:= ""
  hCFD["cfdi_forma_pago"]:= ""
  hCFD["cfdi_metodo_pago"]:= ""
  hCFD["cfdi_condicion_pago"]:= ""
  hCFD["cfdi_cuenta_pago"]:= ""
  hCFD["cfdi_folio_factura"]:= ""
  hCFD["cfdi_uso"]:= ""
  hCFD["cfdi_comprobante"]:= ""
  hCFD["cfdi_tiporelacion"]:= ""
  hCFD["cfdi_version"]:= ""

  hCFD["cfdi_lugar_exp"]:= ""
  hCFD["cfdi_regimen"]:= ""
  hCFD["cfdi_nombre_empresa"]:= ""
  hCFD["cfdi_rfc_empresa"]:= ""
  hCFD["cfdi_noext_empresa"]:= ""
  hCFD["cfdi_noint_empresa"]:= ""
  hCFD["cfdi_col_empresa"]:= ""
  hCFD["cfdi_cp_empresa"]:= ""
  hCFD["cfdi_loc_empresa"]:= ""
  hCFD["cfdi_mun_empresa"]:= ""
  hCFD["cfdi_edo_empresa"]:= ""
  hCFD["cfdi_pais_empresa"]:= ""

  hCFD["cfdi_nombre_cliente"]:= ""
  hCFD["cfdi_rfc_cliente"]:= ""
  hCFD["cfdi_uso_cliente"]:= ""
  hCFD["cfdi_regimen_cliente"]:= ""
  hCFD["cfdi_codpos_cliente"]:= ""

  hCFD["cfdi_uuid"]:=""
  hCFD["cfdi_fecha_timbre"]:=""
  hCFD["cfdi_certi_cfd"]:=""
  hCFD["cfdi_certi_sat"]:=""
  hCFD["cfdi_sello_sat"]:=""
  hCFD["cfdi_sello_cfd"]:=""
  hCFD["cfdi_iva_retenido"]:= ""
  hCFD["cfdi_isr_retenido"]:= ""

  hCFD["cfdi_iva_base"]:= ""
  hCFD["cfdi_iva_impuesto"]:= ""
  hCFD["cfdi_iva_tasa"]:= ""
  hCFD["cfdi_iva_importe"]:= ""

  hCFD["cfdi_impuesto_iva"]:= ""
  hCFD["cfdi_factor_iva"]:= ""
  hCFD["cfdi_cadena"]:=""
  hCFD["cfdi_propina"]:= "0"

  hCFD["cfdi_periocidad"]:= ""
  hCFD["cfdi_meses"]:= ""
  hCFD["cfdi_año"]:= ""

  hCFD["cfdi_cadena_sat"]:= ""
  hCFD["cfdi_cadena_original"]:= ""

  RETURN hCFD

//------------------------------------------------------------------------------
FUNCTION ELAPSED(dStart, dEnd, cTimeStart, cTimeEnd)
   LOCAL nTotalSec, nCtr, nConstant, nTemp, aRetVal[4,2]

   IF ! ( VALTYPE(dStart) $ 'DC' )
       dStart := DATE()
   ELSEIF VALTYPE(dStart) == 'C'
       cTimeStart := dStart
       dStart := DATE()
   ENDIF

   IF ! ( VALTYPE(dEnd) $ 'DC' )
       dEnd := DATE()
   ELSEIF VALTYPE(dEnd) == 'C'
       cTimeEnd := dEnd
       dEnd := DATE()
   ENDIF

   IF( VALTYPE(cTimeStart) != 'C', cTimeStart := '00:00:00', )
   IF( VALTYPE(cTimeEnd)   != 'C', cTimeEnd   := '00:00:00', )

   nTotalSec  := (dEnd - dStart) * 86400                              + ;
                   VAL(cTimeEnd)   *  3600                              + ;
                   VAL(SUBSTR(cTimeEnd,AT(':', cTimeEnd)+1,2)) * 60     + ;
                   IF(RAT(':', cTimeEnd) == AT(':', cTimeEnd), 0,         ;
                   VAL(SUBSTR(cTimeEnd,RAT(':', cTimeEnd)+1)))          - ;
                   VAL(cTimeStart) * 3600                               - ;
                   VAL(SUBSTR(cTimeStart,AT(':', cTimeStart)+1,2)) * 60 - ;
                   IF(RAT(':', cTimeStart) == AT(':', cTimeStart), 0,     ;
                   VAL(SUBSTR(cTimeStart,RAT(':', cTimeStart)+1)))

   nTemp := nTotalSec

   FOR nCtr = 1 to 4
       nConstant := IF(nCtr == 1, 86400, IF(nCtr == 2, 3600, IF( nCtr == 3, 60, 1)))
       aRetVal[nCtr,1] := INT(nTemp/nConstant)
       aRetVal[nCtr,2] := nTotalSec / nConstant
       nTemp -= aRetVal[nCtr,1] * nConstant
   NEXT

   RETURN aRetVal

//------------------------------------------------------------------------------
FUNCTION ft_Elapsed( dStart, dEnd, cTimeStart, cTimeEnd )

   LOCAL nTotalSec, nCtr, nConstant, nTemp, aRetVal[ 4 ][ 2 ]

   IF HB_ISSTRING( dStart )
      cTimeStart := dStart
      dStart     := Date()
   ELSEIF ! HB_ISDATE( dStart )
      dStart     := Date()
   ENDIF

   IF HB_ISSTRING( dEnd )
      cTimeEnd := dEnd
      dEnd     := Date()
   ELSEIF ! HB_ISDATE( dEnd )
      dEnd     := Date()
   ENDIF

   IF ! HB_ISSTRING( cTimeStart )
      cTimeStart := "00:00:00"
   ENDIF
   IF ! HB_ISSTRING( cTimeEnd )
      cTimeEnd   := "00:00:00"
   ENDIF

   nTotalSec := ( dEnd - dStart ) * 86400 + ;
      Val( cTimeEnd ) *  3600 + ;
      Val( SubStr( cTimeEnd, At( ":", cTimeEnd ) + 1, 2 ) ) * 60 + ;
      iif( RAt( ":", cTimeEnd ) == At( ":", cTimeEnd ), 0, ;
      Val( SubStr( cTimeEnd, RAt( ":", cTimeEnd ) + 1 ) ) ) - ;
      Val( cTimeStart ) * 3600 - ;
      Val( SubStr( cTimeStart, At( ":", cTimeStart ) + 1, 2 ) ) * 60 - ;
      iif( RAt( ":", cTimeStart ) == At( ":", cTimeStart ), 0, ;
      Val( SubStr( cTimeStart, RAt( ":", cTimeStart ) + 1 ) ) )

   nTemp := nTotalSec

   FOR nCtr := 1 TO 4
      nConstant := iif( nCtr == 1, 86400, iif( nCtr == 2, 3600, iif( nCtr == 3, 60, 1 ) ) )
      aRetVal[ nCtr ][ 1 ] := Int( nTemp / nConstant )
      aRetVal[ nCtr ][ 2 ] := nTotalSec / nConstant
      nTemp -= aRetVal[ nCtr ][ 1 ] * nConstant
   NEXT

   RETURN aRetVal

//------------------------------------------------------------------------------
*  TimeAsSeconds( <cTime> ) --> nSeconds
*  Convert a time string to number of seconds from midnight
FUNCTION TimeAsSeconds( cTime )
//------------------------------------------------------------------------------
   RETURN VAL(cTime) * 3600 + VAL(SUBSTR(cTime, 4)) * 60 +;
          VAL(SUBSTR(cTime, 7))

//------------------------------------------------------------------------------
*  TimeAsString( <nSeconds> ) --> cTime
*  Convert numeric seconds to a time string
FUNCTION TimeAsString( nSeconds )
//------------------------------------------------------------------------------
   RETURN StrZero(INT(Mod(nSeconds / 3600, 24)), 2, 0) + ":" +;
      StrZero(INT(Mod(nSeconds / 60, 60)), 2, 0) + ":" +;
      StrZero(INT(Mod(nSeconds, 60)), 2, 0)

//------------------------------------------------------------------------------
*  TimeDiff( <cStartTime>, <cEndTime> ) --> cDiffTime
*  Return the difference between two time strings in the form hh:mm:ss
FUNCTION TimeDiff( cStartTime, cEndTime )
//------------------------------------------------------------------------------
   RETURN TimeAsString(IF(cEndTime < cStartTime, 86400 , 0) +;
          TimeAsSeconds(cEndTime) - TimeAsSeconds(cStartTime))

//------------------------------------------------------------------------------
FUNCTION ft_SaveArr( aArray, cFileName, /* @ */ nErrorCode )
   LOCAL nHandle, lRet

   nHandle := FCreate( cFileName )
   nErrorCode := FError()
   IF nErrorCode == 0
      lRet := _ftsavesub( aArray, nHandle, @nErrorCode )
      FClose( nHandle )
      IF lRet .AND. FError() != 0
         nErrorCode := FError()
         lRet := .F.
      ENDIF
   ELSE
      lRet := .F.
   ENDIF

   RETURN lRet

//------------------------------------------------------------------------------
STATIC FUNCTION _ftsavesub( xMemVar, nHandle, /* @ */ nErrorCode )
   LOCAL cValType, nLen, cString
   LOCAL lRet := .T.

   cValType := ValType( xMemVar )
   FWrite( nHandle, cValType, 1 )
   IF FError() == 0
      SWITCH cValType
         CASE "A"
            nLen := Len( xMemVar )
            FWrite( nHandle, L2Bin( nLen ), 4 )
            IF FError() == 0
               AEval( xMemVar, {| xMemVar1 | lRet := _ftsavesub( xMemVar1, nHandle ) } )
            ELSE
               lRet := .F.
            ENDIF
            EXIT
         CASE "B"
            lRet := .F.
            EXIT
         CASE "C"
            nLen := Len( xMemVar )
            FWrite( nHandle, L2Bin( nLen ), 4 )
            FWrite( nHandle, xMemVar )
            EXIT
         CASE "D"
            nLen := 8
            FWrite( nHandle, L2Bin( nLen ), 4 )
            FWrite( nHandle, DToC( xMemVar ) )
            EXIT
         CASE "L"
            nLen := 1
            FWrite( nHandle, L2Bin( nLen ), 4 )
            FWrite( nHandle, iif( xMemVar, "T", "F" ) )
            EXIT
         CASE "N"
            cString := Str( xMemVar )
            nLen := Len( cString )
            FWrite( nHandle, L2Bin( nLen ), 4 )
            FWrite( nHandle, cString )
            EXIT
      ENDSWITCH
   ELSE
      lRet := .F.
   ENDIF
   nErrorCode := FError()

   RETURN lRet

//------------------------------------------------------------------------------
FUNCTION ft_RestArr( cFileName, /* @ */ nErrorCode )
   LOCAL nHandle, aArray

   nHandle := FOpen( cFileName )
   nErrorCode := FError()
   IF nErrorCode == 0
      aArray := _ftrestsub( nHandle, @nErrorCode )
      FClose( nHandle )
   ELSE
      aArray := {}
   ENDIF

   RETURN aArray

//------------------------------------------------------------------------------
STATIC FUNCTION _ftrestsub( nHandle, /* @ */ nErrorCode )

   LOCAL cValType, nLen, cLenStr, xMemVar, cMemVar, nk

   cValType := " "
   FRead( nHandle, @cValType, 1 )
   cLenStr := Space( 4 )
   FRead( nHandle, @cLenStr, 4 )
   nLen := Bin2L( cLenStr )
   nErrorCode := FError()
   IF nErrorCode == 0
      SWITCH cValType
      CASE "A"
         xMemVar := {}
         FOR nk := 1 TO nLen
            AAdd( xMemVar, _ftrestsub( nHandle ) )      // Recursive call
         NEXT
         EXIT
      CASE "C"
         xMemVar := Space( nLen )
         FRead( nHandle, @xMemVar, nLen )
         EXIT
      CASE "D"
         cMemVar := Space( 8 )
         FRead( nHandle, @cMemVar, 8 )
         xMemVar := CToD( cMemVar ) /* TOFIX: It's not Y2K compatible, and it needs same _SET_DATEFORMAT on save and load */
         EXIT
      CASE "L"
         cMemVar := " "
         FRead( nHandle, @cMemVar, 1 )
         xMemVar := ( cMemVar == "T" )
         EXIT
      CASE "N"
         cMemVar := Space( nLen )
         FRead( nHandle, @cMemVar, nLen )
         xMemVar := Val( cMemVar )
         EXIT
      ENDSWITCH
      nErrorCode := FError()
   ENDIF

   RETURN xMemVar

RETURN Nil

//------------------------------------------------------------------------------
FUNCTION Str2Array( cStr, cDel )
   LOCAL n, nlen
   LOCAL a_:={}

   DEFAULT cDel TO ","

   nlen := Len( cDel )
   DO WHILE .T.
      IF ( n := At( cDel, cStr ) ) == 0
         EXIT
      ENDIF
      AAdd( a_, SubStr( cStr, 1, n - 1 ) )
      cStr := SubStr( cStr, n + nlen )
   ENDDO
   IF ! Empty( cStr )
      AAdd( a_, cStr )
   ENDIF
   RETURN a_
//------------------------------------------------------------------------------
FUNCTION Expand( cQuery ) // Aunque escribiendo (cQuery, ... ) hace más obvio que tiene parámetros variables
   LOCAL i

   i:= PCount()
   WHILE i > 1
      cQuery:= StrTran( cQuery, '$'+(LTrim(Str(i-1))), ClipValue2SQL( HB_PValue(i) ) )
      i--
   ENDDO

RETURN cQuery

//------------------------------------------------------------------------------
FUNCTION ClipValue2SQL( Value, cType, lTxt, lNoNull ) // Compatibility wint TMysql
   LOCAL cValue := ""
   LOCAL cTxt

   DEFAULT lTxt TO .T.
   DEFAULT cType TO ValType( Value )
   DEFAULT lNoNull TO .F.

   cTxt   := If( lTxt, "'", "" )

   SWITCH cType
      CASE "N"
      CASE "I"
         if ( Value != NIL .OR. lNoNull )
            if ValType( Value ) == "C"
              IF Empty( Value )
                 cValue = "NULL"
              endif
            else
              cValue := AllTrim( Str( Value ) )
            endif
         else
            cValue := "NULL"
         endif

         EXIT

      CASE "D"
         if ! Empty( Value ) .OR. lNoNull
            cValue := cTxt + Transform( Dtos( Value ), "@R 9999-99-99" ) + cTxt
         else
            cValue := "NULL"
         endif
         EXIT

      CASE "C"
         if ! Empty( Value ) .OR. lNoNull
            cValue := cTxt + AllTrim( Value ) + cTxt
         else
            cValue := "NULL"
         endif
         EXIT

      CASE "M"
         IF Empty( Value)
            cValue := "" + cTxt + cTxt + ""
         ELSE
            cValue := cTxt // + Val2Escape( Value ) + cTxt
         ENDIF
         EXIT

      CASE "L"
         cValue := AllTrim( Str( If( Value, 1, 0 ) ) )
         EXIT

      CASE "T"
         cValue := iif( Value < 0, "NULL", Alltrim( Str( Value ) ) )
         EXIT

      OTHERWISE
         cValue := "" + cTxt + cTxt + ""

   END

RETURN cValue

/*-----------------------------------------------------------------------------------------------*/
FUNCTION ArrayCol( aData, nCol, nCol2 )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL aCol := Array( Len( aData ) )

  IF nCol == NIL
     nCol:= 1
  ENDIF
  IF nCol2!=NIL
     Aeval( aData, {|v,e| aCol[ e ] := +"<"+AllTrim(v[ nCol ])+"> "+AllTrim(aData[ e,nCol2 ]) } )
  ELSE
     Aeval( aData, {|v,e| aCol[ e ] := AllTrim(v[ nCol ]) } )
  ENDIF
  RETURN aCol

/***
*  FReadLn( <nHandle>, [<nLines>], [<nLineLength>], [<cDelim>] ) --> cLines
*  Read one or more lines from a text file
*  NOTES:
*     Line length includes delimiter, so max line read is
*     (nLineLength - LEN( cDelim ))

*     Return value includes delimiters, if delimiter was read
*     nLines defaults to 1, nLineLength to 80 and cDelim to HB_OsNewLine()

*     FERROR() must be checked to see if FReadLn() was successful
*     FReadLn() returns "" when EOF is reached
*/
FUNCTION FReadLn( nHandle, nLines, nLineLength, cDelim )
   LOCAL nCurPos        // Current position in file
   LOCAL nFileSize      // The size of the file
   LOCAL nChrsToRead    // Number of character to read
   LOCAL nChrsRead      // Number of characters actually read
   LOCAL cBuffer        // File read buffer
   LOCAL cLines         // Return value, the lines read
   LOCAL nCount         // Counts number of lines read
   LOCAL nEOLPos        // Position of EOL in cBuffer

   DEFAULT nLines      TO 1
   DEFAULT nLineLength TO 200
   DEFAULT cDelim      TO ( CHR(13) + CHR(10) )

   nCurPos   := FilePos( nHandle )
   nFileSize := FileSize( nHandle )

   // Make sure no attempt is made to read past EOF
   nChrsToRead := MIN( nLineLength, nFileSize - nCurPos )

   cLines  := ''
   nCount  := 1
   DO WHILE (( nCount <= nLines ) .AND. ( nChrsToRead != 0 ))

      cBuffer   := SPACE( nChrsToRead )
      nChrsRead := FREAD( nHandle, @cBuffer, nChrsToRead )

      // Check for error condition
      IF !(nChrsRead == nChrsToRead)
         // Error!
         // In order to stay conceptually compatible with the other
         // low-level file functions, force the user to check FERROR()
         // (which was set by the FREAD() above) to discover this fact
         //
         nChrsToRead := 0
      ENDIF

      nEOLPos := AT( cDelim, cBuffer )

      // Update buffer and current file position
      IF ( nEOLPos == 0 )
         cLines  += LEFT( cBuffer, nChrsRead )
         nCurPos += nChrsRead
      ELSE
         cLines  += LEFT( cBuffer, ( nEOLPos + LEN( cDelim ) ) - 1 )
         nCurPos += ( nEOLPos + LEN( cDelim ) ) - 1
         FSEEK( nHandle, nCurPos, FS_SET )
      ENDIF

      // Make sure we don't try to read past EOF
      IF (( nFileSize - nCurPos ) < nLineLength )
         nChrsToRead := ( nFileSize - nCurPos )
      ENDIF

      nCount++

   ENDDO

   RETURN ( cLines )

/***
*  FilePos( <nHandle> ) --> nPos
*  Report the current position of the file pointer in a binary file
*/
FUNCTION FilePos( nHandle )
   RETURN ( FSEEK( nHandle, 0, FS_RELATIVE ) )

/***
*  FileSize( <nHandle> ) --> nBytes
*  Return the size of a binary file
*/
FUNCTION FileSize( nHandle )
   LOCAL nCurrent
   LOCAL nLength

   // Get file position
   nCurrent := FilePos( nHandle )
   // Get file length
   nLength := FSEEK( nHandle, 0, FS_END )
   // Reset file position
   FSEEK( nHandle, nCurrent )

   RETURN ( nLength )
