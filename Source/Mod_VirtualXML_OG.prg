/*
 * Proyecto: FacTronic
 * Fichero: ModPAC.prg
 * Descripción:
 * Autor:
 * Fecha: 11/28/12
 */

#include "Xailer.ch"
#include "pscript.ch"
#include "fileio.ch"

STATIC hPtrXML

/*-----------------------------------------------------------------------------------------------*/
FUNCTION VXML_CFDI_OG( Self AS CLASS TFormFacturasOG  )
  LOCAL cMes_Anio,cSerieFactura,cFechaFactura,cString,cNombre,cRFC,nSellado,cPAC,cRuta
  LOCAL cFileQR,cFileXML,cFilePDF,cFileTMP,cDirTMP,cDirXML,cDirPDF,cXMLSellado,hXML,hDR
  LOCAL cCuentaDePago,cDescuento,cCondicionesPago,lSeTimbro,aCFDI,cErrorTimbrado,nHandle
  LOCAL lValidarXML,nTotalCargos,nTotalAbonos,nTotalSaldos,nParcialidad,cAbonos,cFileTest,cFolioInterno
  LOCAL cSubTotal,cTotal,nn,cUserXML_PAC,cUserDemo,nPos,cMsgError
  LOCAL cFaltanSAT := ""
  LOCAL cRegRec := ""

  cMes_Anio:= Upper( CMonth( ::oSQLHistorico:fecha_factura) ) + "_" + ;
             StrZero( YEAR( ::oSQLHistorico:fecha_factura), 4 )

  cMes_Anio:= Upper( CMonth( ::oSQLHistorico:fecha_factura) ) + "_" + ;
             StrZero( YEAR( ::oSQLHistorico:fecha_factura), 4 )

  cDirXML:= SetGetDirXML( cMes_Anio )
  cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
  cDirTMP:= SetGetDirTMP( cMes_Anio )

  cSerieFactura:= "" // IF( oSQLFactura:serie != NIL, AllTrim( ::oSQLHistorico:serie ), "" )
  cFechaFactura:= SubStr( DToC(::oSQLHistorico:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(::oSQLHistorico:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_factura  ),1,2 )+ "T" + ;
                  ::oSQLHistorico:hora_factura

  cFileQR:= cDirXML + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLHistorico:folio_factura) + ".BMP"

  cFileXML:= cDirXML + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLHistorico:folio_factura) + ".XML"

  cFileTMP:= cDirTMP + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLHistorico:folio_factura) + ".LOG"

  cXMLSellado:= cDirTMP + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLHistorico:folio_factura) + "_SEAL.XML"

  IF ::oSQLHistorico:CUENTA_PAGO != NIL
     cCuentaDePago:= ::oSQLHistorico:CUENTA_PAGO
  ELSE
     cCuentaDePago:= "No aplica"
  ENDIF

  cDescuento:= "0.00"

  IF ::oSQLHistorico:DESCUENTOS != NIL
     IF ValType(::oSQLHistorico:DESCUENTOS)="N"
        IF ::oSQLHistorico:DESCUENTOS>0
           cDescuento:= AllTrim(Str(::oSQLHistorico:DESCUENTOS,13))
        ENDIF
     ENDIF
  ENDIF

  cCondicionesPago:= ""
  IF ::oSQLHistorico:condiciones_pago != NIL
     cCondicionesPago:= ::oSQLHistorico:condiciones_pago
  ENDIF

  cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
  cTotal   := Numero2String((::oSQLHistorico:sumatoria-::oSQLHistorico:descuentos)+::oSQLHistorico:iva,2)

  cFechaFactura:= SubStr( DToC(::oSQLHistorico:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(::oSQLHistorico:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_factura  ),1,2 )+ "T" + ;
                  ::oSQLHistorico:hora_factura

  IF ::oSQLHistorico:folio_factura==NIL
     MsgBoxOG( "CFDI Incorrecto!","Verifique el folio de la factura", "EL FOLIO DE LA FACTURA ES INVALIDO" )
     RETURN .F.
  ENDIF
  IF cFechaFactura==NIL
     MsgBoxOG( "CFDI Incorrecto!","Verifique la fecha de la factura", "LA FECHA DE LA FACTURA ES INVALIDA" )
     RETURN .F.
  ENDIF
  IF cSubTotal==NIL
     MsgBoxOG( "CFDI Incorrecto!","Verifique el subtotal de la factura", "SUBTOTAL INCORRECTO" )
     RETURN .F.
  ENDIF
  IF cTotal==NIL
     MsgBoxOG( "CFDI Incorrecto!","Verifique el total de la factura", "TOTAL INCORRECTO" )
     RETURN .F.
  ENDIF
  IF ::oSQLHistorico:tipo_comprobante==NIL
     MsgBoxOG( "CFDI Incorrecto!","Verifique el tipo de comprobante de la factura", "TIPO DE COMPROBANTE INCORRECTO" )
     RETURN .F.
  ENDIF
  IF ::oSQLHistorico:tipo_comprobante!='P'
     IF ::oSQLHistorico:forma_pago==NIL
        MsgBoxOG( "CFDI Incorrecto!","Verifique la forma de pago de la factura", "FORMA DE PAGO INCORRECTO" )
        RETURN .F.
     ENDIF
  ENDIF
  IF ::oSQLHistorico:tipo_comprobante!='P'
     IF ::oSQLHistorico:metodo_pago==NIL
        MsgBoxOG( "CFDI Incorrecto!","Verifique el método de pago de la factura", "METODO DE PAGO INCORRECTO" )
        RETURN .F.
     ENDIF
  ENDIF
  IF ::oSQLEmpresas:loc_expedicion==NIL
     MsgBoxOG( "CFDI Incorrecto!","Verifique el lugar de expedición del Emisor", "LUGAR DE EXEPEDICION INCORRECTO" )
     RETURN .F.
  ENDIF

  hPtrXML:= VXML_New("4.0")

  VXML_SetLogFile(hPtrXML,cFileTMP)

  /* credenciales de timbrado */
  cUserXML_PAC:= AllTrim(::oSQLEmpresas:proveedor_pac)
  nPos:= At("@", cUserXML_PAC )
  // Primero el ambiente (despues de la @) y luego el usuario
  cUserDemo:= IF( nPos > 0, SubStr( cUserXML_PAC, nPos+1 ), "" )
  cUserDemo:= AmbienteVirtualXML( cUserDemo ) // VirtualXML solo acepta "demo" o "produccion"
  cUserXML_PAC:= IF( nPos > 0, Left( cUserXML_PAC, nPos-1 ), cUserXML_PAC )

  VXML_SetUserInfo(hPtrXML,cUserXML_PAC,cUserDemo)

  IF ::oSQLEmpresas:FieldExist("RFC")
     cRFC:= AllTrim(::oSQLEmpresas:RFC)
  ELSE
     cRFC:= AllTrim(::oSQLEmpresas:NIF)
  ENDIF
  cNombre:= AllTrim(::oSQLEmpresas:nombre)

   /* datos del emisor */
  VXML_SetEmisorInfo_cfdi40(hPtrXML,cRFC,cNombre,AllTrim(::oSQLEmpresas:regimen_fiscal),"")

  // Publico en general (XAXX010101000): el SAT exige regimen 616 y uso S01, aunque
  // la factura traiga los del cliente (version ADS). Igual que Mod_Cfdi40.prg (SW).
  IF AllTrim(::oSQLHistorico:rfc_cliente)=="XAXX010101000"
     VXML_SetReceptorInfo_cfdi40(hPtrXML,;
                                    "XAXX010101000",;
                                    AllTrim(::oSQLHistorico:nom_cliente),"","",;
                                    "S01",;
                                    ::oSQLHistorico:codpos_cliente,;
                                    "616")
  ELSE
     // Sin regimen en la factura (version ADS): tomarlo del catalogo de clientes
     // y grabarlo en la factura; si tampoco esta ahi, avisar y no mandar al PAC
     // (el PAC responde "Falta el atributo 'RegimenFiscalReceptor'").
     cRegRec := IIF( HB_ISCHAR( ::oSQLHistorico:regimen_receptor ), AllTrim( ::oSQLHistorico:regimen_receptor ), "" )
     IF Empty( cRegRec )
        cRegRec := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                      "SELECT regimen_fiscal FROM cat_clientes WHERE nif=? " + ;
                      "AND COALESCE(regimen_fiscal,'')<>'' LIMIT 1", AllTrim(::oSQLHistorico:rfc_cliente) ) )
        cRegRec := IIF( HB_ISCHAR( cRegRec ), Left( AllTrim( cRegRec ), 3 ), "" )
        IF Empty( cRegRec )
           Wait_Off()
           AvisoGrande( "La factura " + AllTrim(::oSQLHistorico:folio_factura) + " no tiene el régimen fiscal " + ;
                    "del cliente (" + AllTrim(::oSQLHistorico:rfc_cliente) + ")." + CRLF + CRLF + ;
                    "Capture el régimen en el cliente o en la factura y vuelva a timbrar.", "Régimen fiscal del receptor" )
           RETURN .F.
        ENDIF
        AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
           "UPDATE facturas_historico SET regimen_receptor=? WHERE id_empresa=? AND folio_factura=? AND fecha_factura=?", ;
           cRegRec, ::oSQLHistorico:id_empresa, ::oSQLHistorico:folio_factura, ::oSQLHistorico:fecha_factura ) )
     ENDIF
     VXML_SetReceptorInfo_cfdi40(hPtrXML,;
                                    AllTrim(::oSQLHistorico:rfc_cliente),;
                                    AllTrim(::oSQLHistorico:nom_cliente),"","",;
                                    AllTrim(::oSQLHistorico:uso_cfdi),;
                                    ::oSQLHistorico:codpos_cliente,;
                                    cRegRec)
  ENDIF

  IF ::oSQLHistorico:tipo_comprobante=='P'
     // cString:= FormarXMLPagos(Self)
  ELSE
     IF AllTrim(::oSQLHistorico:tipo_cfdi)=="Global" .AND. ;
        AllTrim(::oSQLHistorico:tipo_factura)=="Global" .AND. ;
        AllTrim(::oSQLHistorico:rfc_cliente)=="XAXX010101000" // Ventas del Día
        cString:= FormarXMLGlobal_OG(Self)
     ELSE
        FormarXMLBasico_OG(Self)
     ENDIF
  ENDIF
  // VXML_SetComprobanteInfo_cfdi40() CFDI Normal
  IF AllTrim(::oSQLHistorico:tipo_cfdi)=="Global" .AND. ;
     AllTrim(::oSQLHistorico:tipo_factura)=="Global" .AND. ;
     AllTrim(::oSQLHistorico:rfc_cliente)=="XAXX010101000" // Ventas del Día
     ConceptosCfdiGlobal(Self)
  ELSE
     cFaltanSAT:= CrearConceptosDeCfdi(Self)
  ENDIF
  // Articulos sin clave SAT o sin unidad SAT: avisar y no timbrar.
  IF ValType( cFaltanSAT ) == "C" .AND. !Empty( cFaltanSAT )
     Wait_Off()
     MsgMemo( cFaltanSAT, "ERROR! Conceptos sin Definición de Clave o Unidad SAT", .F. )
     RETURN .F.
  ENDIF
  /* generamos el CFDI */
  AppData:cErrorTimbrar:= ""
  nSellado:= VXML_ProcesaDocumento(hPtrXML, ;
             AllTrim( ::oSQLEmpresas:file_cer), ;
             AllTrim( ::oSQLEmpresas:file_key),;
             AllTrim( ::oSQLEmpresas:password_cer), ;
             cFileXML)
  IF nSellado != 0
     cMsgError:= VXML_GetValue(hPtrXML,2)
     MsgMemo(cMsgError, "ERROR! de Timbrado <Timbrar_CFDI>", .F.)
     AppData:cErrorTimbrar:= cMsgError
     RETURN .F.
  ELSE
     aCFDI:= {"","","","","","","",""}
     aCFDI[ 1]:= VXML_GetValue(hPtrXML,3)  // Numero de CSD ( certificado de sello digital )  3
     aCFDI[ 2]:= VXML_GetValue(hPtrXML,4)  // Sello digital del comprobante ( emisor )        4
     aCFDI[ 3]:= VXML_GetValue(hPtrXML,5)  // Cadena original del comrpobante                 5
     aCFDI[ 4]:= VXML_GetValue(hPtrXML,6)  // Numero del CSD del SAT                          6
     aCFDI[ 5]:= VXML_GetValue(hPtrXML,7)  // Sello del timbre fiscal                         7
     aCFDI[ 6]:= VXML_GetValue(hPtrXML,8)  // Cadena del timbre fiscal                        8
     aCFDI[ 7]:= VXML_GetValue(hPtrXML,9)  // Folio fiscal o UUID                             9
     aCFDI[ 8]:= VXML_GetValue(hPtrXML,10) // Fecha de timbrado                               10

     TEXT INTO cString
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

     cString:= AppData:oMySQLMain:BuildSQLSt(cString, ;
                 aCFDI[1],;
                 aCFDI[2],;
                 aCFDI[3],;
                 aCFDI[4],;
                 aCFDI[5],;
                 aCFDI[6],;
                 aCFDI[7],;
                 aCFDI[8],;
                 "T", ;
                 "S", ;
                 ::oSQLHistorico:folio_factura,;
                 AppData:cIDCompany )

     AppData:oMySQLMain:Execute(cString)
     // Copia del XML timbrado en la BD (bytes del PAC, verificada por largo).
     GuardarXmlPac( "facturas_historico", ::oSQLHistorico:folio_factura, AppData:cIDCompany, hb_MemoRead( cFileXML ) )
     Wait_Off()
     // Liberar la DLL tarda unos segundos (4 s medidos en SIA): se hace antes de la
     // ventana de resultado y con aviso; despues de ella la pantalla se veia congelada.
     // nSellado no se libera: es el codigo de resultado (aqui 0), no un puntero.
     // Timbrar varias tiene su propia ventana de avance: ahi sin aviso.
     IF !TimbrarSilencioso()
        Wait_On( "Timbrado correcto. Terminando... un momento, por favor" )
     ENDIF
     VXML_Free(hPtrXML)
     IF !TimbrarSilencioso()
        Wait_Off()
     ENDIF
     // Resultado con la ventana grande (ModConfirmarAccion). Timbrar varias: sin
     // ventana por factura, el formulario da un resumen al final (TimbrarSilencioso).
     IF !TimbrarSilencioso()
        ResultadoTimbradoCFDI( ::oSQLHistorico, ::oSQLHistorico:folio_factura, aCFDI[7], ;
                               ::oSQLHistorico:rfc_cliente, aCFDI[8], cUserDemo == "demo", "VirtualXML" )
     ENDIF

  ENDIF
  RETURN .T.

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarXMLBasico_OG(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cSchema1,cSchema2,cSchema3,cSchema4,cFechaFactura,cDescuento
  LOCAL cTotales,cDecimales,nPosDecimal,cSubTotal,cTotal
  LOCAL cSerie,cFolioFactura,cFormaPago,cMetodoPago,cCondicionPago,cTipoComprobante
  LOCAL cLugarExpedicion

  cDescuento:= ""
  IF ::oSQLHistorico:descuentos != NIL
     IF ValType(::oSQLHistorico:descuentos)="N"
        IF ::oSQLHistorico:descuentos>0
           cDescuento:= Numero2String(::oSQLHistorico:descuentos,2)
        ENDIF
     ENDIF
  ENDIF
  IF ::oSQLHistorico:isr_retenido > 0 .OR. ::oSQLHistorico:retener_isr > 0
     IF ::oSQLEmpresas:tipo_empresa=="MED"
        cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
        cTotal:= Numero2String(::oSQLHistorico:total,2)
     ELSE
        cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
        cTotal:= Numero2String(::oSQLHistorico:total,2)
     ENDIF
  ELSE
     IF ::oSQLHistorico:descuentos > 0
     ELSE
     ENDIF
     cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
     cTotal:= Numero2String((::oSQLHistorico:sumatoria-::oSQLHistorico:descuentos)+::oSQLHistorico:iva,2)
  ENDIF

  cFechaFactura:= SubStr( DToC(::oSQLHistorico:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(::oSQLHistorico:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_factura  ),1,2 )+ "T" + ;
                  ::oSQLHistorico:hora_factura

  IF !Empty(cDescuento)
  ELSE
     IF ::oSQLHistorico:isr_retenido > 0 .OR. ::oSQLHistorico:retener_isr > 0
     ELSE
        cTotal=Numero2String(::oSQLHistorico:sumatoria+::oSQLHistorico:iva,2)
     ENDIF
  ENDIF

  cSerie:= ""
  cFolioFactura   := AllTrim(::oSQLHistorico:folio_factura)
  cFormaPago      := AllTrim(::oSQLHistorico:forma_pago)
  cMetodoPago     := AllTrim(::oSQLHistorico:metodo_pago)
  cCondicionPago  := AllTrim(::oSQLHistorico:condiciones_pago)
  cTipoComprobante:= AllTrim(::oSQLHistorico:tipo_comprobante)
  cLugarExpedicion:= AllTrim(::oSQLEmpresas:loc_expedicion)

  VXML_SetComprobanteInfo_cfdi40(hPtrXML,;
                                       cSerie,cFolioFactura,cFechaFactura,;
                                       cFormaPago,cCondicionPago,cSubTotal,;
                                       cDescuento,"MXN","1",;
                                       cTotal,cTipoComprobante,cMetodoPago,;
                                       cLugarExpedicion,"","01")

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarXMLGlobal_OG(Self)  // Ventas del Día
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cAnio,cMes,cPeriodo,cDescuento,cFechaFactura
  LOCAL cTotales,cDecimales,nPosDecimal,cSubTotal,cTotal
  LOCAL cFolioFactura,cFormaPago,cMetodoPago,cCondicionPago,cTipoComprobante
  LOCAL cLugarExpedicion,cSerie

  cDescuento:= ""
  IF ::oSQLHistorico:descuentos != NIL
     IF ValType(::oSQLHistorico:descuentos)="N"
        IF ::oSQLHistorico:descuentos>0
           cDescuento:= Numero2String(::oSQLHistorico:descuentos,2)
        ENDIF
     ENDIF
  ENDIF
  IF ::oSQLHistorico:isr_retenido > 0 .OR. ::oSQLHistorico:retener_isr > 0
     cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
     cTotal   := Numero2String(::oSQLHistorico:total,2)
  ELSE
     IF ::oSQLHistorico:descuentos > 0
     ELSE
     ENDIF
     cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
     cTotal   := Numero2String((::oSQLHistorico:sumatoria-::oSQLHistorico:descuentos)+::oSQLHistorico:iva,2)
  ENDIF

  cFechaFactura:= SubStr( DToC(::oSQLHistorico:fecha_factura  ),7,4 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_factura  ),1,2 )+ "T" + ::oSQLHistorico:hora_factura

  IF !Empty(cDescuento)
  ELSE
     IF ::oSQLHistorico:isr_retenido > 0 .OR. ::oSQLHistorico:retener_isr > 0
     ELSE
        cTotal:= Numero2String(::oSQLHistorico:sumatoria+::oSQLHistorico:iva,2)
     ENDIF
  ENDIF

  cAnio:= ''
  cMes := ''
  cPeriodo:= ''
  IF ::oSQLHistorico:numero_anio!=NIL
     IF ::oSQLHistorico:numero_anio!=0
        cAnio:= Str(::oSQLHistorico:numero_anio,4)
     ENDIF
  ENDIF
  IF ::oSQLHistorico:numero_mes!=NIL
     cMes:= ::oSQLHistorico:numero_mes
  ENDIF
  IF ::oSQLHistorico:periocidad!=NIL
     cPeriodo:= AllTrim(::oSQLHistorico:periocidad)
  ENDIF

  cSerie          := ''
  cFolioFactura   := AllTrim(::oSQLHistorico:folio_factura)
  cFormaPago      := AllTrim(::oSQLHistorico:forma_pago)
  cMetodoPago     := AllTrim(::oSQLHistorico:metodo_pago)
  cCondicionPago  := AllTrim(::oSQLHistorico:condiciones_pago)
  cTipoComprobante:= AllTrim(::oSQLHistorico:tipo_comprobante)
  cLugarExpedicion:= AllTrim(::oSQLEmpresas:loc_expedicion)

   VXML_SetComprobanteInfo_cfdi40(hPtrXML,;
                                       "",;
                                       cFolioFactura,;
                                       cFechaFactura,;
                                       cFormaPago,;
                                       cCondicionPago,;
                                       cSubTotal,;
                                       cDescuento,"MXN","1",;
                                       cTotal,;
                                       cTipoComprobante,;
                                       cMetodoPago,;
                                       cLugarExpedicion,"","01")

   /* Añadir nodo de informacion global */
   VXML_SetInformacionGlobal_cfdi40(hPtrXML,cPeriodo,cMes,cAnio)

   /* datos del receptor, para publico en general RFC: XAXX010101000, nombre: "PUBLICO EN GENERAL" uso cfdi: "S01" y el mismo CP que emision del CFDI   */
   // VXML_SetReceptorInfo_cfdi40(hPtrXML,"XAXX010101000","PUBLICO EN GENERAL","","","S01",::oSQLHistorico:codpos_cliente,"616")

 RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarXMLPublico_OG(Self)  // Ventas al Publico en General
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cAnio,cMes,cPeriodo
  LOCAL cSubTotal,cTotal

  IF AllTrim(::oSQLHistorico:tipo_cfdi) == "Cliente" .OR. ;
     AllTrim(::oSQLHistorico:rfc_cliente)=="XAXX010101000"

     VXML_SetReceptorInfo_cfdi40(hPtrXML,"XAXX010101000","PONER CUALQUIER NOMBRE AQUI","","","S01","07270","616")

  ENDIF

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION CrearConceptosDeCfdi(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,nTotalIVA,nPosDecimal,cSubTotal,cSQLQuery,cTipoSoftware,cDescrip
  LOCAL cID_NombreSAT, cID_UnidadSAT,nHowChr,nLenChr,nTotalDocto,nTotalISR,nTotalBase
  LOCAL nTotalBaseIVA,nTasaIVA,nSubTotalCFDI,cObjetoImp,cDescuento,cClaveProdServ,cTipoFactor
  LOCAL cCantidad,cClaveUnidad,cDescripcion,cUnidad,cValorUnitario,cImporte,cBase,cImpuesto
  LOCAL cTasaOCuota,nImporteConcepto,cNoIdentificacion
  LOCAL cFaltanSAT,cArticulo

  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
              "id_empresa='" + AppData:cIDCompany + "'"
  cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  nTotalBaseIVA:= 0
  nTotalIVA:= 0
  cFaltanSAT:= ""
  nTotalDocto:= 0
  nTotalISR:= 0
  nTotalBase:= 0

  ::oSQLDetalleMain:GoTop()
  nSubTotalCFDI:= 0

  DO WHILE ! ::oSQLDetalleMain:Eof()
     // clave_sat, unidad_sat, id_item y unidad pueden llegar como NIL o numero.
     cClaveProdServ:= TextoCFDI(::oSQLDetalleMain:clave_sat)
     cClaveUnidad  := TextoCFDI(::oSQLDetalleMain:unidad_sat)

     IF Empty( cClaveProdServ ) .OR. Empty( cClaveUnidad )
        cArticulo:= AllTrim( TextoCFDI(::oSQLDetalleMain:id_item) + " " + TextoCFDI(::oSQLDetalleMain:nom_item) )
        IF Empty( cClaveProdServ )
           cFaltanSAT += "El artículo " + cArticulo + " no tiene clave SAT" + CRLF + CRLF
        ENDIF
        IF Empty( cClaveUnidad )
           cFaltanSAT += "El artículo " + cArticulo + " no tiene clave de unidad SAT" + CRLF + CRLF
        ENDIF
     ENDIF

     cSQLQuery:= "SELECT id_producto FROM cat_productos_sat WHERE "+;
                 "id_producto='" + cClaveProdServ + "'"
     cID_NombreSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)

     cSQLQuery:= "SELECT id_unidad FROM cat_unidades_sat WHERE "+;
                 "id_unidad='" + cClaveUnidad + "'"
     cID_UnidadSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)

     cDescrip:= AllTrim(::oSQLDetalleMain:nom_item)
     IF ::oSQLDetalleMain:descripcion_item!=NIL
        IF !Empty(AllTrim(::oSQLDetalleMain:descripcion_item))
           cDescrip:= cDescrip + " " + AllTrim(::oSQLDetalleMain:descripcion_item)
        ENDIF
     ENDIF

     cDescrip:= StrTran( cDescrip, '&', '&amp;' )
     cDescrip:= StrTran( cDescrip, '"', '&quot;' )
     cDescrip:= StrTran( cDescrip, "'", '&apos;' )
     cDescrip:= StrTran( cDescrip, '<', '&lt;' )
     cDescrip:= StrTran( cDescrip, '>', '&gt;' )

     IF cID_NombreSAT==NIL .OR. cID_UnidadSAT==NIL
        IF cID_NombreSAT==NIL
           cID_NombreSAT:= "  <*NO EXISTE EN CATALOGO DEL SAT*>"
        ELSE
           cID_NombreSAT:= ""
        ENDIF
        IF cID_UnidadSAT==NIL
           cID_UnidadSAT:= "  <*NO EXISTE EN CATALOGO DEL SAT*>"
        ELSE
           cID_UnidadSAT:= ""
        ENDIF
     ENDIF
     nLenChr:= Len( AllTrim(cDescrip) )
     cObjetoImp       := '02'
     cDescuento       := ""
     cClaveProdServ   := TextoCFDI(::oSQLDetalleMain:clave_sat)
     cNoIdentificacion:= TextoCFDI(::oSQLDetalleMain:id_item)
     cCantidad        := Numero2String(::oSQLDetalleMain:cantidad,2)
     cClaveUnidad     := TextoCFDI(::oSQLDetalleMain:unidad_sat)
     cUnidad          := TextoCFDI(::oSQLDetalleMain:unidad)
     cDescripcion     := cDescrip
     nImporteConcepto := ::oSQLDetalleMain:subtotal

     IF ::oSQLDetalleMain:iva_importe > 0 // .AND. ::oSQLDetalleMain:iva_porciento>0
        nTotalIVA += ::oSQLDetalleMain:iva_importe
        cObjetoImp    := '02'
        cValorUnitario:= Numero2String(::oSQLDetalleMain:precio_iva,2)
        cImporte      := Numero2String(::oSQLDetalleMain:subtotal_coniva,2)
        IF ::oSQLDetalleMain:descuento>0
           cDescuento:= Numero2String(::oSQLDetalleMain:descuento,2)
           cImporte  := Numero2String(nImporteConcepto,2)
        ELSE
           IF ::oSQLDetalleMain:retener_isr>0 .AND. ::oSQLDetalleMain:isr_retenido>0
              cValorUnitario:= Numero2String(::oSQLDetalleMain:precio,2)
              cImporte      := Numero2String(nImporteConcepto,2)
           ENDIF
        ENDIF
     ELSE
        cValorUnitario:= Numero2String(::oSQLDetalleMain:precio,2)
        cImporte      := Numero2String(nImporteConcepto,2)
        IF ::oSQLDetalleMain:descuento>0
           cDescuento := Numero2String(::oSQLDetalleMain:descuento,2)
        ENDIF
     ENDIF
     VXML_AddConcepto_cfdi40(hPtrXML,cClaveProdServ,cNoIdentificacion,cCantidad,;
                                   cClaveUnidad,cUnidad,cDescripcion,cValorUnitario,;
                                   cImporte,cDescuento,cObjetoImp)

     nTasaIVA:= 0
     IF ::oSQLDetalleMain:iva_porciento>1
        nTasaIVA:= ::oSQLDetalleMain:iva_porciento/100
     ELSE
        IF ::oSQLDetalleMain:iva_porciento!=NIL
           nTasaIVA:= ::oSQLDetalleMain:iva_porciento
        ENDIF
     ENDIF

     IF ::oSQLDetalleMain:iva_importe>0  .AND. ::oSQLDetalleMain:iva_porciento>0
        nTotalIVA+= ::oSQLDetalleMain:iva_importe
        IF ::oSQLDetalleMain:retener_isr>0 .AND. ::oSQLDetalleMain:isr_retenido>0
           nTotalBaseIVA+= nImporteConcepto
           nTotalDocto  += nImporteConcepto
           cBase        := AllTrim(Str(nImporteConcepto,15,3))
           cImpuesto    :="002"
           cTipoFactor  := "Tasa"
           cTasaOCuota  := "0.160000"
           cImporte     := Numero2String(::oSQLDetalleMain:iva_importe,2)
        ELSE
           IF ::oSQLDetalleMain:descuento>0
              nTotalBaseIVA+= ::oSQLDetalleMain:subtotal_descuentos
              nTotalDocto+= ::oSQLDetalleMain:subtotal_descuentos
              cBase      := AllTrim(Str(::oSQLDetalleMain:subtotal_descuentos,15,2))
              cImpuesto  :="002"
              cTipoFactor:="Tasa"
              cTasaOCuota:= "0.160000"
              cImporte   := Numero2String(::oSQLDetalleMain:iva_importe,2)
           ELSE
              nTotalBaseIVA+= ::oSQLDetalleMain:subtotal_coniva
              nTotalDocto  += ::oSQLDetalleMain:subtotal_coniva
              cBase      := AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2))
              cImpuesto  :="002"
              cTipoFactor:="Tasa"
              cTasaOCuota:= "0.160000"
              cImporte   := Numero2String(::oSQLDetalleMain:iva_importe,2)
           ENDIF
        ENDIF
        VXML_AddConceptoTraslado_cfdi40(hPtrXML,cBase,;
            cImpuesto,cTipoFactor,cTasaOCuota,cImporte)  // impuestos del concepto
     ELSE
        cBase:= AllTrim(Str(::oSQLDetalleMain:subtotal,15,2))
        nTotalBaseIVA+= ::oSQLDetalleMain:subtotal
        VXML_AddConceptoTraslado_cfdi40(hPtrXML,cBase,;
            '002','Tasa','0.000000','0.00')  // impuestos del concepto
        cImpuesto  :="002"
        cTipoFactor:="Exento"
     ENDIF

     IF ::oSQLDetalleMain:retener_isr>0 .AND. ::oSQLDetalleMain:isr_retenido>0

        nTotalBase+= nImporteConcepto
        nTotalISR+= ::oSQLDetalleMain:isr_retenido
        cBase      := Numero2String(nImporteConcepto,3)
        cImpuesto  :="001"
        cTipoFactor:="Tasa"
        cTasaOCuota:= Numero2String(::oSQLDetalleMain:retener_isr,6)
        cImporte   := Numero2String(::oSQLDetalleMain:isr_retenido)

        VXML_AddConceptoRetencion_cfdi40(hPtrXML,cBase,cImpuesto,"Tasa",cTasaOCuota,cImporte)

     ENDIF
     ::oSQLDetalleMain:Skip()
  ENDDO
  IF nTotalIVA > 0
     IF nTotalISR > 0
        VXML_SetImpuestosInfo_cfdi40(hPtrXML,Numero2String(::oSQLHistorico:iva),Numero2String(nTotalISR))
        VXML_AddTraslado_cfdi40(hPtrXML,"002","Tasa","0.160000", ;
                                      Numero2String(::oSQLHistorico:iva), ;
                                      Numero2String(nTotalBaseIVA) )
        VXML_AddRetencion_cfdi40(hPtrXML,"001",Numero2String(nTotalISR) )
     ELSE
        VXML_SetImpuestosInfo_cfdi40(hPtrXML,Numero2String(::oSQLHistorico:iva),"")
        VXML_AddTraslado_cfdi40(hPtrXML,"002","Tasa","0.160000", ;
                                      Numero2String(::oSQLHistorico:iva), ;
                                      Numero2String(nTotalBaseIVA) )
     ENDIF
  ELSE
     VXML_SetImpuestosInfo_cfdi40(hPtrXML,'0.00',"") /* TotalImpuestosTrasladados=" */
     VXML_AddTraslado_cfdi40(hPtrXML,;
                                   '002', ;      /* Impuesto */
                                   'Tasa', ;     /* TipoFactor */
                                   '0.000000', ; /* TasaOCuota */
                                   '0.00',       ;/* Importe */
                                   Numero2String(nTotalBaseIVA) ) /* Base */
     IF nTotalISR > 0
        VXML_SetImpuestosInfo_cfdi40(hPtrXML,"",Numero2String(nTotalISR))
        VXML_AddRetencion_cfdi40(hPtrXML,"001",Numero2String(nTotalISR) )
     ENDIF
  ENDIF

  RETURN cFaltanSAT

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION ConceptosCfdiGlobal(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,nTotalIVA,nPosDecimal,cSubTotal,cSQLQuery,cTipoSoftware,cDescrip,lHowChr
  LOCAL cID_NombreSAT,cID_UnidadSAT,nHowChr,nLenChr,cObjetoImp,nTotalBaseIVA,cDescuento
  LOCAL cItemSinSAT,nImporteConcepto,nTotalBaseCero,lHayTasaCero

  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
              "id_empresa='" + AppData:cIDCompany + "'"
  cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  nTotalIVA:= 0
  nTotalBaseIVA:= 0
  nTotalBaseCero:= 0     // Base de los conceptos a tasa 0 (tickets sin IVA)
  lHayTasaCero:= .F.
  nImporteConcepto:= 0
  cItemSinSAT:= ""
  lHowChr:= .F.
  cObjetoImp:= IF( ::oSQLHistorico:iva>0, "002", "001" )

  ::oSQLDetalleMain:GoTop()
  DO WHILE ! ::oSQLDetalleMain:Eof()
     IF ::oSQLDetalleMain:subtotal<= 0 .OR. ::oSQLDetalleMain:precio<=0
        ::oSQLDetalleMain:skip()
        LOOP
     ENDIF
     cSQLQuery:= "SELECT id_producto FROM cat_productos_sat WHERE "+;
                 "id_producto='" + TextoCFDI(::oSQLDetalleMain:clave_sat) + "'"
     cID_NombreSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)

     cSQLQuery:= "SELECT id_unidad FROM cat_unidades_sat WHERE "+;
                 "id_unidad='" + TextoCFDI(::oSQLDetalleMain:unidad_sat) + "'"
     cID_UnidadSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)

     cDescrip:= AllTrim(::oSQLDetalleMain:nom_item)

     cDescrip:= StrTran( cDescrip, '&', '&amp;' )
     cDescrip:= StrTran( cDescrip, '"', '&quot;' )
     cDescrip:= StrTran( cDescrip, "'", '&apos;' )
     cDescrip:= StrTran( cDescrip, '<', '&lt;' )
     cDescrip:= StrTran( cDescrip, '>', '&gt;' )

     IF ::oSQLDetalleMain:descripcion_item!=NIL
        IF !Empty(AllTrim(::oSQLDetalleMain:descripcion_item))
           cDescrip:= cDescrip + " " + AllTrim(::oSQLDetalleMain:descripcion_item)
        ENDIF
     ENDIF

     IF cID_NombreSAT==NIL .OR. cID_UnidadSAT==NIL
        ::oSQLDetalleMain:Skip()
        LOOP
     ENDIF

     nLenChr:= Len( AllTrim(cDescrip) )
     IF nLenChr > 1000
        lHowChr:= .T.
     ENDIF

     IF ::oSQLDetalleMain:iva_importe > 0
        nImporteConcepto:= ::oSQLDetalleMain:subtotal
        nTotalBaseIVA   += ::oSQLDetalleMain:subtotal_coniva
        nTotalIVA       += ::oSQLDetalleMain:iva_importe
        IF ::oSQLDetalleMain:descuento > 0
           cDescuento:= AllTrim(Str(::oSQLDetalleMain:descuento,15,2))
        ELSE
           cDescuento:= ''
        ENDIF
        VXML_AddConcepto_cfdi40(hPtrXML,;
               TextoCFDI(::oSQLDetalleMain:clave_sat), ;
               TextoCFDI(::oSQLDetalleMain:id_item), ;
               AllTrim(Str(::oSQLDetalleMain:cantidad,10,2)), ;
               TextoCFDI(::oSQLDetalleMain:unidad_sat), ;
               TextoCFDI(::oSQLDetalleMain:unidad), ;
               cDescrip, ;
               AllTrim(Str(::oSQLDetalleMain:precio_iva,15,2)), ;
               AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2)), ;
               cDescuento, ;
               '02' )

        VXML_AddConceptoTraslado_cfdi40(hPtrXML,;
            AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2)), ;
            '002', ;
            'Tasa', ;
            '0.160000', ;
            AllTrim(Str(::oSQLDetalleMain:iva_importe,15,2)) )
     ELSE
        nTotalBaseCero  += Val( AllTrim(Str(::oSQLDetalleMain:subtotal,15,2)) )
        lHayTasaCero    := .T.
        IF ::oSQLDetalleMain:descuento > 0
           cDescuento:= AllTrim(Str(::oSQLDetalleMain:descuento,15,2))
        ELSE
           cDescuento:= ''
        ENDIF
        VXML_AddConcepto_cfdi40(hPtrXML,;
               TextoCFDI(::oSQLDetalleMain:clave_sat), ;
               TextoCFDI(::oSQLDetalleMain:id_item), ;
               AllTrim(Str(::oSQLDetalleMain:cantidad,10,2)), ;
               TextoCFDI(::oSQLDetalleMain:unidad_sat), ;
               TextoCFDI(::oSQLDetalleMain:unidad), ;
               cDescrip, ;
               AllTrim(Str(::oSQLDetalleMain:precio,15,2)), ;
               AllTrim(Str(::oSQLDetalleMain:subtotal,15,2)), ;
               cDescuento, ;
               '02' )

        VXML_AddConceptoTraslado_cfdi40(hPtrXML,;
            AllTrim(Str(::oSQLDetalleMain:subtotal,15,2)), ;
               '002', ;
               'Tasa', ;
               '0.000000', ;
               '0.00' )
     ENDIF
     ::oSQLDetalleMain:Skip()
  ENDDO

  IF nTotalIVA > 0
     VXML_SetImpuestosInfo_cfdi40(hPtrXML,;
         Numero2String(::oSQLHistorico:iva),"") /* TotalImpuestosTrasladados=" */

     VXML_AddTraslado_cfdi40(hPtrXML,;
         '002', ;      /* Impuesto */
         'Tasa', ;     /* TipoFactor */
         '0.160000', ; /* TasaOCuota */
         Numero2String(::oSQLHistorico:iva,2), ;/* Importe */
         Numero2String(nTotalBaseIVA) ) /* Base */
     // Tickets sin IVA en la misma global: su propio traslado a tasa 0; antes
     // su base se sumaba al 16% y el SAT rechaza con CFDI40218 (2026-12-21).
     IF lHayTasaCero
        VXML_AddTraslado_cfdi40(hPtrXML,;
            '002', 'Tasa', '0.000000', '0.00', Numero2String(nTotalBaseCero) )
     ENDIF
  ELSE
     VXML_SetImpuestosInfo_cfdi40(hPtrXML,'0.00',"") /* TotalImpuestosTrasladados=" */

     VXML_AddTraslado_cfdi40(hPtrXML,;
         '002', ;      /* Impuesto */
         'Tasa', ;     /* TipoFactor */
         '0.000000', ; /* TasaOCuota */
         '0.00', ;    /* Importe */
         Numero2String(nTotalBaseCero) ) /* Base */
  ENDIF

  RETURN NIL