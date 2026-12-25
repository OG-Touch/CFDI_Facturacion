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

CLASS TFormZip FROM TDarkForm

   COMPONENT oGroupBox3
   COMPONENT oPB_XML
   COMPONENT oGroupBox4
   COMPONENT oPB_PDF
   COMPONENT oLB_PathXML
   COMPONENT oLB_PathPDF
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
   COMPONENT oBtnSendEmail
   COMPONENT oFileOpenZips
   COMPONENT oBevel3
   COMPONENT oED_FileZipXML
   COMPONENT oBtnXMLzips
   COMPONENT oBevel4
   COMPONENT oED_FileZipPDF
   COMPONENT oBtnPDFzips
   COMPONENT oGroupBox6
   COMPONENT oLabel1
   COMPONENT oED_Desde
   COMPONENT oLabel2
   COMPONENT oED_Hasta

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnFolderClick( oSender )
   METHOD BtnProcesarClick( oSender )
   METHOD CbxMesesExit( oSender, oNextCtl )
   METHOD CbxEjercicioExit( oSender, oNextCtl )
   METHOD EmpacaXML()
   METHOD EmpacaPDF()
   METHOD ProgressZipXML( oSender, nBytes )
   METHOD ChangeFileZipXML()
   METHOD ProgressZipPDF( oSender, nBytes )
   METHOD ChangeFileZipPDF()
   METHOD FormShow( oSender )
   METHOD BtnSendEmailClick( oSender )
   METHOD BtnXMLzipsClick( oSender )
   METHOD BtnPDFzipsClick( oSender )
   METHOD ED_HastaExit( oSender, oNextCtl )
   METHOD ED_DesdeExit( oSender, oNextCtl )

ENDCLASS

#include "ModZipSendEmail.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormZip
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
  ::oBtnProcesar:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormZip
   Wait_Off()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFolderClick( oSender ) CLASS TFormZip
   LOCAL Handle, cFileTmp, nPos, cFileXML, cFilePDF

   WITH OBJECT ::oBrowseForFolderDlg
      IF :Run()
         ::oED_PathFolder:cText := :cRoot
      ENDIF
   END WITH
   IF !Empty(Alltrim(::oED_PathFolder:cText))
      cFileTmp:= ::oED_PathFolder:cText + "\" + "Test.tmp"
      Handle := hb_FCreate(cFileTmp, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
      IF Handle == F_ERROR
         AvisoGrande( "NO ES POSIBLE ACCESAR A LA CARPETA SELECCIONADA..")
         RETURN .F.
      ENDIF
      FClose( Handle )
      nPos:= At( "\XML\", ::oED_FileZipXML:Value )
      cFileXML:= SubStr( ::oED_FileZipXML:Value, nPos+5 )

      nPos:= At( "\PDF\", ::oED_FileZipPDF:Value )
      cFilePDF:= SubStr( ::oED_FileZipPDF:Value, nPos+5 )

      ::oED_FileZipXML:Value:= ::oED_PathFolder:Value + "\" + StrTran(DToC(::oED_Desde:Value),"/","")+"_al_"+StrTran(DToC(::oED_Hasta:Value),"/","")+"_XML.ZIP"
      ::oED_FileZipPDF:Value:= ::oED_PathFolder:Value + "\" + StrTran(DToC(::oED_Desde:Value),"/","")+"_al_"+StrTran(DToC(::oED_Hasta:Value),"/","")+"_PDF.ZIP"

      // ::oED_FileZipXML:Value:= ::oED_PathFolder:Value + "\" + cFileXML
      // ::oED_FileZipPDF:Value:= ::oED_PathFolder:Value + "\" + cFilePDF

      IF !hb_DirExists( ::oED_PathFolder:Value + "\" + cFileXML )
         MAKEDIR( ::oED_PathFolder:Value + "\" + cFileXML )
      ENDIF

      ::oBtnProcesar:lEnabled := .T.
      ::oBtnCancelar:lEnabled := .T.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnProcesarClick( oSender ) CLASS TFormZip
  LOCAL oSQLFacturas,cSQLQuery, cAnio,cMes
  LOCAL cDirXML, cDirPDF, cMes_Anio, cTargetZIP, cTargetZipPDF

  IF ::oED_Desde:Value >= ::oED_Hasta:Value
     AvisoGrande("El valor de la fecha <HASTA> tiene que se mayor que la primera fecha <DESDE>","OreganoCFDI")
     ::oED_Hasta:SetFocus(.T.)
     RETURN .F.
  ENDIF
  ::oBtnProcesar:lEnabled := .F.
  ::oLB_PathXML:cText:= "Procesando ZIP XML..."

   cMes_Anio:= Upper( ::oCbxMeses:cText ) + "_" + ::oCbxEjercicio:cText

   cDirXML  := SetGetDirXML( cMes_Anio )
   cDirPDF  := SetGetDirPDF( cMes_Anio )

   cTargetZIP:= ::oED_FileZipXML:Value
   cTargetZipPDF:=  ::oED_FileZipPDF:Value

  ::oPB_PDF:nValue:= 0
  ::oPB_XML:nValue:= 0
  ::oLB_PathXML:cText:= ""
  ::oLB_PathPDF:cText:= ""

  ::oBtnProcesar:lEnabled := .F.
  ::oBtnCancelar:lEnabled := .F.

  ::EmpacaXML()

   WITH OBJECT TZipFile():Create()
        :aFileMask := { cDirXML + "\*.xml" }
        :cFileName := cTargetZIP
        :lRecurse  := .t.
        ::oPB_XML:nValue:= 0
        ::oPB_PDF:nValue:= 0
        ::oPB_XML:nMax:= :FilesSize()
        :OnProgress := "ProgressZipXML"
        :OnChangeFile := "ChangeFileZipXML"
        IF :Run()
           ::oLB_PathXML:cText:= "ARCHIVO "+ cTargetZIP + " CREADO CORRECTAMENTE !!"
        ELSE
           ::oLB_PathXML:cText:= "NO SE PUDO CREAR EL ARCHIVO "+ cTargetZIP
        ENDIF
   END WITH

  ::EmpacaPDF( cDirPDF, cDirXML )

  ::oLB_PathPDF:cText:= "Procesando ZIP PDFs..."
  WITH OBJECT TZipFile():Create()
        :aFileMask := { cDirPDF + "\*.pdf" }
        :cFileName := cTargetZipPDF
        :lRecurse  := .t.
        ::oPB_XML:nValue:= 0
        ::oPB_PDF:nValue:= 0
        ::oPB_PDF:nMax:= :FilesSize()
        ::oBtnProcesar:lEnabled := .F.
        ::oBtnCancelar:lEnabled := .F.
        :OnProgress := "ProgressZipPDF"
        :OnChangeFile := "ChangeFileZipPDF"
        IF :Run()
           ::oLB_PathPDF:cText:= "ARCHIVO "+ cTargetZipPDF + " CREADO CORRECTAMENTE !!"
        ELSE
           ::oLB_PathPDF:cText:= "NO SE PUDO CREAR EL ARCHIVO "+ cTargetZipPDF
        ENDIF
  END WITH
  ::oBtnCancelar:lEnabled := .T.

  RETURN NIL

//------------------------------------------------------------------------------
METHOD EmpacaXML() CLASS TFormZip
  LOCAL oSQLFacturas,oSQLDetalle,cAnio,cMes,cSQLQuery,nRecno,cDirXML,nn

  ::oLB_PathXML:cText:= "Revisando y creando archivos XML..."
  nRecno:= 0
  cAnio:= ::oCbxEjercicio:cText
  cMes:= ::oCbxMeses:cText

  cDirXML:= SetGetDirXML( cMes + "_" + cAnio )
  cDirXML:= Upper(cDirXML)

  cSQLQuery:= "SELECT * FROM facturas_historico WHERE fecha_factura>='"+DToS(::oED_Desde:Value)+"' AND "+;
              "fecha_factura<='"+DToS(::oED_Hasta:Value)+"' ORDER BY folio_factura"
  oSQLFacturas:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLFacturas:nCursorLocation:= adUseClient
  oSQLFacturas:nCursorType:= adOpenDynamic
  oSQLFacturas:nLockType:= adLockOptimistic
  oSQLFacturas:Open()
  ::oPB_XML:nMax:= oSQLFacturas:RecCount()
  IF oSQLFacturas:RecCount() == 0
     AvisoGrande( "NO HAY REGISTROS.." + CRLF + cSQLQuery )
  ENDIF
  nn:= 0
  oSQLFacturas:GoTop()
  DO WHILE !oSQLFacturas:EoF()
     IF Empty(oSQLFacturas:uuid) .OR. ValType(oSQLFacturas:uuid)==NIL  // 14b4af93-7dbc-44e8-a628-781f8153cbde
        oSQLFacturas:Skip()
        LOOP
     ENDIF
     IF At("-",oSQLFacturas:uuid) == 0
        oSQLFacturas:Skip()
        LOOP
     ENDIF
     ++::oPB_XML:nValue
     IF ++nn == 5
        ProcessMessages()
        nn:= 0
     ENDIF
     GenerarXML(oSQLFacturas,cDirXML,Self)
     oSQLFacturas:Skip()
  ENDDO

RETURN Nil

//------------------------------------------------------------------------------
METHOD EmpacaPDF( cDirPDF, cDirXML ) CLASS TFormZip
  LOCAL oSQLFacturas,oSQLDetalle,cAnio,cMes,cSQLQuery,nRecno,cFilePDF,cFileXML,nn

  nRecno:= 0
  cDirPDF:= Upper(cDirPDF) + "\"

  nRecno:= 0
  ::oPB_PDF:nValue:= 0
  cAnio:= ::oCbxEjercicio:cText
  cMes:= AllTrim(Str( ::oCbxMeses:nIndex ) )

  cSQLQuery:= "SELECT * FROM facturas_historico WHERE fecha_factura>='"+DToS(::oED_Desde:Value)+"' AND "+;
              "fecha_factura<='"+DToS(::oED_Hasta:Value)+"' ORDER BY folio_factura"
  oSQLFacturas:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLFacturas:nCursorLocation:= adUseClient
  oSQLFacturas:nCursorType:= adOpenDynamic
  oSQLFacturas:nLockType:= adLockOptimistic
  oSQLFacturas:Open()
  ::oPB_PDF:nMax:= oSQLFacturas:RecCount()
  oSQLFacturas:GoTop()
  nn:=0
  DO WHILE !oSQLFacturas:EoF()
     ++::oPB_PDF:nValue
     cFilePDF:= cDirPDF + AllTrim( oSQLEmpresa:NIF ) + ;
                AllTrim( oSQLFacturas:FOLIO_FACTURA ) + ".PDF"
     cFileXML:= cDirXML + "\" +;
                 AllTrim( oSQLEmpresa:NIF ) + ;
                 AllTrim( oSQLFacturas:FOLIO_FACTURA ) + ".XML"

     ::oLB_PathPDF:cText:= cFilePDF
     IF hb_FileExists(cFilePDF)
        FErase( cFilePDF )
     ENDIF
     IF At( ".com", AppData:oMySQLMain:cHost ) > 0  .OR. ;
        At( ".net", AppData:oMySQLMain:cHost ) > 0
        ProcessMessages()
     ELSE
        IF ++nn == 5
           ProcessMessages()
           nn:= 0
        ENDIF
     ENDIF
     // IF !hb_FileExists(cFilePDF)
        cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                     "FROM facturas_detalle AS detalle " + ;
                     "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                     "WHERE detalle.id_empresa='"  + oSQLFacturas:id_empresa + "'" + ;
                     " AND detalle.folio_factura='" + oSQLFacturas:folio_factura + "'"
        oSQLDetalle:= AppData:oMySQLMain:Query( cSQLQuery )
        oSQLDetalle:nCursorLocation:= adUseClient
        oSQLDetalle:nCursorType:= adOpenDynamic
        oSQLDetalle:nLockType:= adLockOptimistic
        oSQLDetalle:Open()
        oSQLDetalle:GoTop()
        WITH OBJECT TFacturaPDF():Create()
            :New(cFileXML, cDirPDF, oSQLFacturas:PROPINA_VENTA)
            :oSQLFacturas:= oSQLFacturas:Clone()
            :oSQLDetalle:= oSQLDetalle:Clone()
            IF oSQLFacturas:NOTAS!=NIL
               IF !Empty(oSQLFacturas:NOTAS)
                  :cNotasObs:= oSQLFacturas:NOTAS
               ENDIF
            ENDIF
            IF oSQLFacturas:VIGENTE == "X"
               :lCancelada:= .T.
            ENDIF
            IF oSQLFacturas:tipo_comprobante="P"
               :cEsComplemento:= "SI"
            ENDIF
            :cPdf2Zip:= .T.
            IF :ImprimeFactura()
               :End( .F. )
            ENDIF
            IF HB_ISPOINTER( :pPdf )
               HPDF_Free( :pPdf )
            ENDIF
        END WITH
     // ENDIF
     oSQLFacturas:Skip()
  ENDDO
  oSQLFacturas:= NIL
  oSQLDetalle:= NIL
  RETURN NIL

//------------------------------------------------------------------------------
METHOD ChangeFileZipXML( oSender, cFile ) CLASS TFormZip

   ::oLB_PathXML:cText := cFile
   ProcessMessages()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ProgressZipXML( oSender, nBytes ) CLASS TFormZip

   ::oPB_XML:nValue := nBytes
   ProcessMessages()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ChangeFileZipPDF( oSender, cFile ) CLASS TFormZip

   ::oLB_PathPDF:cText := cFile
   ProcessMessages()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ProgressZipPDF( oSender, nBytes ) CLASS TFormZip

   ::oPB_PDF:nValue := nBytes
   ProcessMessages()

RETURN NIL

//------------------------------------------------------------------------------
FUNCTION GenerarXML(oSQLHistorico, cDirXML, Self AS CLASS TFormZip  )
   LOCAL cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError,cMes_Anio

   cFileXML:= cDirXML + "\" +;
               AllTrim( oSQLEmpresa:NIF ) + ;
               AllTrim( oSQLHistorico:FOLIO_FACTURA ) + ".XML"
   ::oLB_PathXML:cText:= cFileXML + " ..."
   IF !hb_FileExists(cFileXML)
      IF oSQLHistorico:XML_PAC!=NIL
         IF !Empty(Alltrim(oSQLHistorico:XML_PAC))
            handle := hb_FCreate(cFileXML, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
            IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
            ENDIF
            cXMLBody:= Alltrim(oSQLHistorico:XML_PAC)
            FWrite( handle,cXMLBody,Len(cXMLBody) )
            FClose( handle )
         ENDIF
      ENDIF
   ENDIF
   RETURN NIL

//------------------------------------------------------------------------------
METHOD CbxMesesExit( oSender, oNextCtl ) CLASS TFormZip
   LOCAL cDirXML,cDirPDF,cMes_Anio,cFecha,dFechaInicial

   cMes_Anio:= Upper( ::oCbxMeses:cText ) + "_" + ::oCbxEjercicio:cText
   cFecha   := StrZero(::oCbxMeses:nIndex,2) + "/" + ::oCbxEjercicio:cText

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio )

   ::oED_FileZipXML:Value:= cDirXML+"_XML.ZIP"
   ::oED_FileZipPDF:Value:= cDirPDF+"_PDF.ZIP"

   dFechaInicial:= CTOD( "01/"+cFecha )
   ::oED_Desde:Value:= dFechaInicial

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxEjercicioExit( oSender, oNextCtl ) CLASS TFormZip
   LOCAL cDirXML, cDirPDF,cMes_Anio

   cMes_Anio:= Upper( ::oCbxMeses:cText ) + "_" + ::oCbxEjercicio:cText

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio )

   ::oED_FileZipXML:Value:= cDirXML+".ZIP"
   ::oED_FileZipPDF:Value:= cDirPDF+".ZIP"

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSendEmailClick( oSender ) CLASS TFormZip
   LOCAL cZipXML, cZipPDF, cIniFile, cEmail := "", cEnviadoA := "", cPeriodo
   LOCAL aDest := {}, cCorreo

   HB_SYMBOL_UNUSED( oSender )

   cZipXML := AllTrim( hb_ValToStr( ::oED_FileZipXML:Value ) )
   cZipPDF := AllTrim( hb_ValToStr( ::oED_FileZipPDF:Value ) )
   IF ! File( cZipXML )
      cZipXML := ""
   ENDIF
   IF ! File( cZipPDF )
      cZipPDF := ""
   ENDIF
   IF Empty( cZipXML ) .AND. Empty( cZipPDF )
      AvisoGrande( "No se encontraron los archivos ZIP." + CRLF + CRLF + ;
               "Primero genere los ZIP con Procesar.", "Enviar correo" )
      RETURN Nil
   ENDIF

   cPeriodo := AllTrim( ::oCbxMeses:cText ) + " " + AllTrim( ::oCbxEjercicio:cText )

   // Correo del contador recordado en el .ini de la exe (mismo lugar que usaba
   // TFormBlatNew, asi no se pierde el que ya estaba guardado).
   cIniFile := FileSetExtension( Application:cFilename, ".ini" )
   WITH OBJECT TIni():New( cIniFile )
      cEmail := :GetEntry( "Contador", "Email contador" )
   END WITH
   IF HB_ISCHAR( cEmail )
      FOR EACH cCorreo IN hb_ATokens( StrTran( cEmail, ";", "," ), "," )
         IF ! Empty( AllTrim( cCorreo ) )
            AAdd( aDest, AllTrim( cCorreo ) )
         ENDIF
      NEXT
   ENDIF

   // Paso 7 de correo: modulo generico (Gmail, SMTP propio o Correo Oregano).
   // Antes: TFormBlatNew con CDO y la contrasena en texto plano.
   WITH OBJECT TFormEnvioDeCorreo():New( Self )
      :nTipoDocumento  := 5          // EMAIL_CONTADOR (ModEnvioDeCorreo.prg)
      :cIdCliente      := ""
      :cRFCCliente     := ""
      :cNombreCliente  := "Contador (archivos ZIP)"
      :cFolioDocumento := cPeriodo
      :dFechaDocumento := Date()
      :cArchivoXML     := cZipXML
      :cArchivoPDF     := cZipPDF
      :aDestinatarios  := aDest
      :CargarDocumento()
      :ShowModal()
      cEnviadoA := :cEnviadoA
   END WITH

   IF ! Empty( cEnviadoA )
      WITH OBJECT TIni():New( cIniFile )
         :AddSection( "Contador" )
         :SetEntry( "Contador", "Email contador", cEnviadoA )
      END WITH
   ENDIF

   ::SetFocus( .T. )
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnXMLzipsClick( oSender ) CLASS TFormZip

   WITH OBJECT ::oFileOpenZips
        :cInitialDir:= GetFolderPersonal()
        :cFilter:= "Archivos ZIPs (*.zip)|*.zip|"
        IF :Run()
           ::oED_FileZipXML:Value:= :cFileName
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnPDFzipsClick( oSender ) CLASS TFormZip

   WITH OBJECT ::oFileOpenZips
        :cInitialDir:= GetFolderPersonal()
        :cFilter:= "Archivos ZIPs (*.zip)|*.zip|"
        IF :Run()
           ::oED_FileZipPDF:Value:= :cFileName
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_HastaExit( oSender, oNextCtl ) CLASS TFormZip
   LOCAL cDirXML, cDirPDF,cMes_Anio

   cMes_Anio:= Upper( ::oCbxMeses:cText ) + "_" + ::oCbxEjercicio:cText

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio )

   ::oED_FileZipXML:Value:= ::oED_PathFolder:Value + "\" + StrTran(DToC(::oED_Desde:Value),"/","")+"_al_"+StrTran(DToC(::oED_Hasta:Value),"/","")+"_XML.ZIP"
   ::oED_FileZipPDF:Value:= ::oED_PathFolder:Value + "\" + StrTran(DToC(::oED_Desde:Value),"/","")+"_al_"+StrTran(DToC(::oED_Hasta:Value),"/","")+"_PDF.ZIP"

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_DesdeExit( oSender, oNextCtl ) CLASS TFormZip
   ::oED_Hasta:Value:= oSender:value+7
RETURN Nil

//------------------------------------------------------------------------------
