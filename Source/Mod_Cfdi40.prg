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
#include "sw_sapien.ch"

STATIC hPtr,hNode,oSQLComplePagos,cItemSinSAT,lHowChr,cCuentaPredial,nImporteConcepto

/*-----------------------------------------------------------------------------------------------*/
FUNCTION SW_Sapiens_Cfdi40( Self AS CLASS TFormFacturaSIA, lPruebas )
  LOCAL cMes_Anio,cSerieFactura,cFechaFactura,cString,cNombre,cRFC,nSellado,cPAC,cRuta
  LOCAL cFileQR,cFileXML,cFilePDF,cDirTMP,cDirXML,cDirPDF,cXMLSellado,hXML,hDR
  LOCAL cCuentaDePago,cDescuento,cCondicionesPago,lSeTimbro,aCFDI,cErrorTimbrado
  LOCAL lValidarXML,nTotalCargos,nTotalAbonos,nTotalSaldos,nParcialidad,cAbonos,cFolioInterno
  LOCAL cSubTotal,cTotal,cXmlTimbrado,cResponse,cUUID,cStampedXml,cToken,oClient,lOK
  LOCAL cSQLToken,aTokenSW,cTokenRFC,cRespuestaSW,cFileRespuesta
  LOCAL hRespuestaSW,hDatosSW,cFechaSW,cSelloCFDI,cSelloSAT,cCertCFDI,cCertSAT
  LOCAL cCadenaSAT,cRFCReceptor,cRFCEmisor,lSQLOK
  LOCAL aUUIDRel,cUUIDSust:= ""

  // Fecha de emision de mas de 70 horas: actualizar a ahora o no timbrar.
  // cUUIDSust: si es un REP sustituto, UUID del REP original (relacion 04).
  IF !FechaEmisionAlDia( Self, @cUUIDSust )
     RETURN .F.
  ENDIF

  // Timbrar varias: sin avisos, la ventana de avance muestra el estado.
  IF !TimbrarSilencioso()
     Wait_On( "Preparando y Creando archivo XML..")
  ENDIF
  WITH OBJECT oSQLComplePagos:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END WITH
  WITH OBJECT oSQLComplePagos
       :oDataSource:= AppData:oMySQLMain
       :cSelect:= "SELECT * FROM det_complemento_pagos WHERE "+;
                  "folio_factura='"+ ::oSQLHistorico:folio_factura+"' AND "+;
                  "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                  "id_empresa='"+::oSQLHistorico:id_empresa+"'"
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
          RETURN .F.
       ENDIF
  END WITH
  oSQLComplePagos:GoTop()

   cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
                StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

  cDirXML:= SetGetDirXML( cMes_Anio )
  cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
  cDirTMP:= SetGetDirTMP( cMes_Anio )

  cSerieFactura:= "" // IF( ::oSQLHistorico:serie != NIL, AllTrim( ::oSQLHistorico:serie ), "" )
  cFechaFactura:= SubStr( DToC(::oSQLHistorico:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(::oSQLHistorico:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_factura  ),1,2 )+ "T" + ::oSQLHistorico:hora_factura

  cFileQR:= cDirXML + "\" + ;
            AllTrim( ::oSQLEmpresas:nif) + ;
            cSerieFactura + ;
            AllTrim( ::oSQLHistorico:folio_factura) + ".BMP"

  cFileXML:= cDirXML + "\" + ;
             AllTrim( ::oSQLEmpresas:nif) + ;
             cSerieFactura + ;
             AllTrim( ::oSQLHistorico:folio_factura) + ".XML"

  cXMLSellado:= cDirTMP + "\" + ;
                AllTrim( ::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim( ::oSQLHistorico:folio_factura) + "_SEAL.XML"

  IF ::oSQLHistorico:CUENTA_PAGO != NIL
     cCuentaDePago:= ::oSQLHistorico:CUENTA_PAGO
  ELSE
     cCuentaDePago:= "No aplica"
  ENDIF

  cDescuento := "0.00"
  cItemSinSAT:= ""
  lHowChr    := .F.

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

  hPtr:= OXML_Crear()

  IF ::oSQLHistorico:tipo_comprobante=='P'
     cString:= FormarStrPagos(Self)
  ELSE
     IF AllTrim(::oSQLHistorico:tipo_cfdi)=="Global"
        cString:= FormarStrGlobal(Self)
     ELSE
        IF AllTrim(::oSQLHistorico:rfc_cliente)=="XAXX010101000"
           cString:= FormarStrGlobal(Self)
        ELSE
           IF ::oSQLHistorico:fieldExist("tipo_adenda")
              IF ::oSQLHistorico:tipo_adenda!=NIL
                 IF AllTrim(::oSQLHistorico:tipo_adenda)=="Ninguna"
                    cString:= FormarCabeceraCFDI(Self)
                 ELSEIF AllTrim(::oSQLHistorico:tipo_adenda)=="Liverpool"
                    cString:= FormarStrLiverpool(Self)
                 ENDIF
              ELSE
                 cString:= FormarCabeceraCFDI(Self)
              ENDIF
           ELSE
              cString:= FormarCabeceraCFDI(Self)
           ENDIF
        ENDIF
     ENDIF
  ENDIF

  hNode:= OXML_Nodo(hPtr, "cfdi:Comprobante", cString, "")

  IF AllTrim(::oSQLHistorico:tipo_cfdi) == "Global" .OR. ;
     AllTrim(::oSQLHistorico:rfc_cliente)=="XAXX010101000"
     IF ::oSQLHistorico:numero_anio!=NIL
        IF ::oSQLHistorico:numero_anio!=0
           cString:= "Periodicidad="+AllTrim(::oSQLHistorico:periocidad)+"|"+;
                     "Meses="+ ::oSQLHistorico:numero_mes+"|"+;
                     "Año="+Str(::oSQLHistorico:numero_anio,4)
        ELSE
           cString:= "Periodicidad=01"+ "|"+;
                     "Meses="+ StrZero( Month( Date() ), 2 )+"|"+;
                     "Año="+Str( Year(Date()),4)
        ENDIF
     ELSE
        cString:= "Periodicidad="+AllTrim(::oSQLHistorico:periocidad)+"|"+;
                  "Meses="+ StrZero( Month( Date() ), 2 )+"|"+;
                  "Año="+Str( Year(Date()),4)
     ENDIF
     OXML_Nodo(hNode, "cfdi:InformacionGlobal", cString, "" )
  ENDIF

  oSQLComplePagos:GoTop()
  IF oSQLComplePagos:RecCount() > 0
     IF AllTrim(::oSQLHistorico:tipo_comprobante) != "P"
        cString:= "TipoRelacion=" +oSQLComplePagos:tipo_relacion_cfdi
        hDR:= OXML_Nodo(hNode, "cfdi:CfdiRelacionados", cString, "")
        // Un UUID una sola vez: una NC puede tener varios conceptos (renglones)
        // sobre la misma factura.
        aUUIDRel:= {}
        DO WHILE !oSQLComplePagos:EOF()
           IF !Empty( oSQLComplePagos:uuid ) .AND. ;
              AScan( aUUIDRel, Upper( AllTrim( oSQLComplePagos:uuid ) ) ) == 0
              AAdd( aUUIDRel, Upper( AllTrim( oSQLComplePagos:uuid ) ) )
              cString:= "UUID="+AllTrim(oSQLComplePagos:uuid)
              OXML_Nodo(hDR, "cfdi:CfdiRelacionado", cString, "")
           ENDIF
           oSQLComplePagos:Skip()
        ENDDO
     ENDIF
  ENDIF
  // REP sustituto: relacion 04 con el REP original.
  IF !Empty( cUUIDSust )
     hDR:= OXML_Nodo(hNode, "cfdi:CfdiRelacionados", "TipoRelacion=04", "")
     OXML_Nodo(hDR, "cfdi:CfdiRelacionado", "UUID="+cUUIDSust, "")
  ENDIF
  cNombre:= AllTrim( ::oSQLEmpresas:nombre)

  // RFC fiscal del emisor: certificado CSD; si no se puede leer, cat_empresas.nif.
  cRFC:= RfcEmisorFiscal()

  cRFCEmisor := cRFC
  cString:= "Rfc="+ cRFC + " | "+;
            "Nombre="+cNombre+ " | "+;
            "RegimenFiscal="+AllTrim( ::oSQLEmpresas:regimen_fiscal)

  OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Emisor", cString, "")

  cRFC:= AllTrim(::oSQLHistorico:rfc_cliente)
  cRFC:= StrTran( cRFC, '&', '&amp;' )
  cRFC:= StrTran( cRFC, '"', '&quot;' )
  cRFC:= StrTran( cRFC, "'", '&apos;' )
  cRFC:= StrTran( cRFC, '<', '&lt;' )
  cRFC:= StrTran( cRFC, '>', '&gt;' )

  cNombre:= AllTrim(::oSQLHistorico:nom_cliente)
  // AllTrim solo quita espacios: si el nombre trae Enter o tabulador al final, los
  // espacios de antes se quedan (ej. "DISTRIBUIDORA LIVERPOOL       " + salto).
  cNombre:= AllTrim( StrTran( StrTran( StrTran( cNombre, Chr(13), " " ), Chr(10), " " ), Chr(9), " " ) )

  cNombre:= StrTran( cNombre, '&', '&amp;' )
  cNombre:= StrTran( cNombre, '"', '&quot;' )
  cNombre:= StrTran( cNombre, "'", '&apos;' )
  cNombre:= StrTran( cNombre, '<', '&lt;' )
  cNombre:= StrTran( cNombre, '>', '&gt;' )

  IF AllTrim(::oSQLHistorico:tipo_cfdi) == "Global"  .OR. ;
     AllTrim(::oSQLHistorico:rfc_cliente)=="XAXX010101000"
     cString:= "Rfc=XAXX010101000|"+;
               "Nombre=PUBLICO EN GENERAL|"+;
               "RegimenFiscalReceptor=616|"+;
               "UsoCFDI=S01|"+;
               "DomicilioFiscalReceptor="+::oSQLHistorico:codpos_cliente
  ELSE
     IF ::oSQLHistorico:regimen_receptor==NIL
        cString:= "Rfc="+cRFC+ " | "+;
                  "Nombre="+cNombre+ " | "+;
                  "UsoCFDI="+AllTrim(::oSQLHistorico:uso_cfdi)   + " | "+;
                  "DomicilioFiscalReceptor="+::oSQLHistorico:codpos_cliente
     ELSE
        cString:= "Rfc="+cRFC+ " | "+;
                  "Nombre="+cNombre+ " | "+;
                  "UsoCFDI="+AllTrim(::oSQLHistorico:uso_cfdi)   + " | "+;
                  "DomicilioFiscalReceptor="+::oSQLHistorico:codpos_cliente + " | "+;
                  "RegimenFiscalReceptor="+::oSQLHistorico:regimen_receptor
     ENDIF
  ENDIF
  OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Receptor", cString, "")
  OXML_Nodo(hNode, "cfdi:Conceptos", "", "")
  IF AllTrim(::oSQLHistorico:tipo_cfdi)=="Global"  .OR. ;
     AllTrim(::oSQLHistorico:rfc_cliente)=="XAXX010101000"
     ConceptosCfdiGlobal(Self)
  ELSE
     IF ::oSQLHistorico:tipo_comprobante!=NIL
        IF AllTrim(::oSQLHistorico:tipo_comprobante)=='P'
           CrearConceptosDePagos(Self)
        ELSE
           CrearConceptosDeCfdi(Self)
           IF ::oSQLHistorico:fieldExist("tipo_adenda")
              IF ::oSQLHistorico:tipo_adenda!=NIL
                 IF AllTrim(::oSQLHistorico:tipo_adenda)=="Liverpool"
                    CrearAdendaLiverpool(Self)
                 ENDIF
              ENDIF
           ENDIF
        ENDIF
     ELSE
        CrearConceptosDeCfdi(Self)
        IF ::oSQLHistorico:fieldExist("tipo_adenda")
           IF ::oSQLHistorico:tipo_adenda!=NIL
              IF ::oSQLHistorico:tipo_adenda!=NIL
                 IF AllTrim(::oSQLHistorico:tipo_adenda)=="Liverpool"
                    CrearAdendaLiverpool(Self)
                 ENDIF
              ENDIF
           ENDIF
        ENDIF
     ENDIF
  ENDIF
  IF !Empty(cItemSinSAT)
     Wait_Off()
     MsgMemo(cItemSinSAT, "ERROR! Conceptos sin Definición de Clave o Unidad SAT", .F.)
     RETURN .F.
  ENDIF
  IF lHowChr
     Wait_Off()
     MsgMemo(cItemSinSAT, "ERROR! Existe 1 Concepto con Longitud MAYOR que 1000 caracteres, cantidad máxima permitida por el SAT", .F.)
     RETURN .F.
  ENDIF

  /* SW emision remota: el XML se genera sin sellado local. */
  IF !OXML_Guardar( hPtr, cXMLSellado, 0 )
     OXML_Destruir( hPtr )
     Wait_Off()
     AvisoGrande( "No fue posible generar el XML CFDI.", "Oregano XML" )
     RETURN .F.
  ENDIF
  OXML_Destruir( hPtr )
  hPtr := NIL

  cStampedXml := HB_MemoRead( cXMLSellado )
  IF Empty( cStampedXml )
     Wait_Off()
     AvisoGrande( "No fue posible leer el XML generado.", "SW Sapiens" )
     RETURN .F.
  ENDIF

  /* Verificar exclusivamente el RFC del nodo Emisor, sin RFC fijo de demostracion. */
  cRFCEmisor := Upper( AllTrim( cRFCEmisor ) )
  IF Empty( cRFCEmisor ) .OR. ;
     At( '<cfdi:Emisor Rfc="' + cRFCEmisor + '"', cStampedXml ) == 0 .OR. ;
     At( 'Nombre="_PRUEBA_"', cStampedXml ) > 0
     Wait_Off()
     AvisoGrande( "El XML no corresponde al emisor configurado o contiene datos de demostracion.", ;
              "Oregano XML" )
     RETURN .F.
  ENDIF

  /* Token SW exclusivo de la empresa activa; sin credenciales generales. */
  cSQLToken := AppData:oMySQLMain:BuildSQLSt( ;
     "SELECT nif, sw_token FROM cat_empresas WHERE id_empresa=?", ;
     AppData:cIDCompany )
  aTokenSW := AppData:oMySQLMain:QueryArrayHash( cSQLToken )

  cToken := ""
  cTokenRFC := ""
  IF HB_ISARRAY( aTokenSW ) .AND. Len( aTokenSW ) == 1
     cToken := hb_HGetDef( aTokenSW[ 1 ], "sw_token", "" )
     cTokenRFC := hb_HGetDef( aTokenSW[ 1 ], "nif", "" )
  ENDIF
  IF !HB_ISCHAR( cToken )
     cToken := ""
  ENDIF
  IF !HB_ISCHAR( cTokenRFC )
     cTokenRFC := ""
  ENDIF
  cToken := AllTrim( cToken )
  // El emisor del XML es el RFC fiscal (certificado o nif): se compara contra el mismo.
  cTokenRFC := Upper( AllTrim( RfcEmisorFiscal( .F. ) ) )

  IF Empty( cToken )
     Wait_Off()
     AvisoGrande( "La empresa no tiene configurado el token de SW-Sapiens." + ;
              CRLF + "Registre el token en cat_empresas.sw_token." + ;
              CRLF + "RFC: " + cRFCEmisor, "Timbrado SW-Sapiens" )
     RETURN .F.
  ENDIF

  IF !( cTokenRFC == cRFCEmisor )
     Wait_Off()
     AvisoGrande( "El RFC de cat_empresas no coincide con el emisor del XML." + ;
              CRLF + "RFC emisor: " + cRFCEmisor, "Timbrado SW-Sapiens" )
     RETURN .F.
  ENDIF

  /* Sin usuario/contrasena: el wrapper no puede recurrir a la cuenta principal. */
  oClient := swsapien_New( "", "", cRFCEmisor, lPruebas, .F. )
  oClient:cToken := cToken
  oClient:lSslVerify := .T.
  oClient:lDebug := .F.

  cResponse := oClient:Issue( cStampedXml )
  cRespuestaSW := oClient:cLastResponse
  IF Empty( cRespuestaSW ) .AND. HB_ISCHAR( cResponse )
     cRespuestaSW := cResponse
  ENDIF

  /* Conservar respuesta original para conocer el contrato real de SW. */
  cFileRespuesta := cDirTMP + "\" + ;
                    AllTrim( ::oSQLEmpresas:nif ) + ;
                    AllTrim( ::oSQLHistorico:folio_factura ) + "_SW_RESPUESTA.json"
  IF Empty( cRespuestaSW )
     cRespuestaSW := "Sin respuesta HTTP de SW Sapiens." + CRLF + ;
                     "Error: " + oClient:cLastErrorMsg
  ENDIF
  OreganoGuardarBinario( cFileRespuesta, cRespuestaSW )

  /* Solo guardar el CFDI completo que entrega SW, sin alterar su firma. */
  cErrorTimbrado := oClient:cLastErrorMsg
  IF !HB_ISCHAR( cResponse ) .OR. ;
     AT( "<cfdi:Comprobante", cResponse ) == 0 .OR. ;
     AT( "TimbreFiscalDigital", cResponse ) == 0 .OR. ;
     AT( "NoCertificado=", cResponse ) == 0 .OR. ;
     AT( "Certificado=", cResponse ) == 0 .OR. ;
     AT( "Sello=", cResponse ) == 0
     // curl 28: se agoto el tiempo de espera. SW pudo haber timbrado aunque
     // no llego la respuesta: no permitir que se reintente a ciegas.
     IF "CURL [28]" $ Upper( cErrorTimbrado )
        cErrorTimbrado := "SW no respondio dentro del tiempo de espera (" + ;
                          hb_NToS( oClient:nTimeout ) + " segundos)."
        oClient:Destroy()
        Wait_Off()
        AvisoGrande( cErrorTimbrado + CRLF + CRLF + ;
                 "Es posible que SW SI haya timbrado esta factura." + CRLF + ;
                 "NO la vuelva a timbrar: primero busquela por folio en el portal de SW." + CRLF + CRLF + ;
                 "Respuesta: " + cFileRespuesta + CRLF + ;
                 "Registro: SW_LOG.txt junto al programa." + CRLF + ;
                 "MariaDB no se modifico.", "Timbrado SW-Sapiens" )
        RETURN .F.
     ENDIF
     oClient:Destroy()
     Wait_Off()
     MsgMemoGrande( "SW no entrego un XML completo y firmado." + CRLF + ;
              cErrorTimbrado + CRLF + ;
              "Respuesta: " + cFileRespuesta + CRLF + ;
              "MariaDB no se modifico.", "SW Sapiens - Issue v4", Self )
     RETURN .F.
  ENDIF

  /* La respuesta completa contiene la cadena original del timbre SAT. */
  hRespuestaSW := {=>}
  IF hb_jsonDecode( cRespuestaSW, @hRespuestaSW ) <= 0 .OR. ;
     !HB_ISHASH( hRespuestaSW )
     oClient:Destroy()
     Wait_Off()
     AvisoGrande( "No se pudo interpretar la respuesta JSON de SW.", "SW Sapiens" )
     RETURN .F.
  ENDIF

  hDatosSW := HB_HGetDef( hRespuestaSW, "data", NIL )
  IF !HB_ISHASH( hDatosSW )
     oClient:Destroy()
     Wait_Off()
     AvisoGrande( "La respuesta de SW no contiene los datos fiscales.", "SW Sapiens" )
     RETURN .F.
  ENDIF

  /* Conservar los bytes del XML devuelto por SW, sin EOF DOS. */
  DO WHILE Len( cResponse ) > 0 .AND. Right( cResponse, 1 ) == Chr( 26 )
     cResponse := Left( cResponse, Len( cResponse ) - 1 )
  ENDDO

  IF !OreganoGuardarBinario( cFileXML, cResponse )
     oClient:Destroy()
     Wait_Off()
     AvisoGrande( "SW timbro el CFDI, pero no se pudo guardar el XML: " + ;
              cFileXML + CRLF + "NO vuelva a emitir esta factura.", "SW Sapiens" )
     RETURN .F.
  ENDIF

  oClient:Destroy()
  oClient := NIL

  /* SW v4 ya entrega los datos fiscales: no usar cfdi_xml_cargar().
     La DLL puede rechazar el XML aunque SW lo haya timbrado. */
  cUUID        := HB_HGetDef( hDatosSW, "uuid", "" )
  cFechaSW     := HB_HGetDef( hDatosSW, "fechaTimbrado", "" )
  cSelloCFDI   := HB_HGetDef( hDatosSW, "selloCFDI", "" )
  cSelloSAT    := HB_HGetDef( hDatosSW, "selloSAT", "" )
  cCertCFDI    := HB_HGetDef( hDatosSW, "noCertificadoCFDI", "" )
  cCertSAT     := HB_HGetDef( hDatosSW, "noCertificadoSAT", "" )
  cCadenaSAT   := HB_HGetDef( hDatosSW, "cadenaOriginalSAT", "" )
  cFolioInterno:= AllTrim( ::oSQLHistorico:folio_factura )
  cRFCReceptor := AllTrim( ::oSQLHistorico:rfc_cliente )

  /* Evitar registrar un UUID que no corresponda al XML recibido. */
  IF Empty( cUUID ) .OR. AT( cUUID, cResponse ) == 0 .OR. ;
     RTrim( HB_HGetDef( hDatosSW, "cfdi", "" ) ) != cResponse
     Wait_Off()
     AvisoGrande( "El XML timbrado no coincide con los datos de SW." + CRLF + ;
              "NO vuelva a emitir esta factura: " + cFileXML, "SW Sapiens" )
     RETURN .F.
  ENDIF

  IF Empty( cUUID ) .OR. Empty( cFechaSW ) .OR. ;
     Empty( cSelloCFDI ) .OR. Empty( cSelloSAT ) .OR. ;
     Empty( cCertCFDI ) .OR. Empty( cCertSAT ) .OR. Empty( cCadenaSAT )
     Wait_Off()
     AvisoGrande( "El CFDI fue emitido pero faltan datos para registrarlo." + CRLF + ;
              "XML: " + cFileXML + CRLF + "NO vuelva a emitir esta factura.", "SW Sapiens" )
     RETURN .F.
  ENDIF

  /* Misma estructura de campos que el timbrado VirtualXML. */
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

  cString := AppData:oMySQLMain:BuildSQLSt( cString, ;
     cCertCFDI, cSelloCFDI, "", cCertSAT, cSelloSAT, ;
     cCadenaSAT, cUUID, cFechaSW, "T", "S", ;
     ::oSQLHistorico:folio_factura, AppData:cIDCompany )

  /* Si falla el SQL, el XML permanece guardado para recuperacion. */
  lSQLOK := AppData:oMySQLMain:Execute( cString )
  IF HB_ISLOGICAL( lSQLOK ) .AND. !lSQLOK
     Wait_Off()
     AvisoGrande( "SW timbro el CFDI, pero fallo el registro en MariaDB." + CRLF + ;
              "UUID: " + cUUID + CRLF + "XML: " + cFileXML + CRLF + ;
              "NO vuelva a emitir esta factura.", "SW Sapiens" )
     RETURN .F.
  ENDIF

  // Copia del XML timbrado en la BD (bytes de SW, verificada por largo).
  GuardarXmlPac( "facturas_historico", ::oSQLHistorico:folio_factura, AppData:cIDCompany, cResponse )
  // REP: marcar TIMBRADO sus pagos de CxC (no hace nada si no es REP de CxC; avisa si falla).
  ActualizarPagosCxCDeREP( cUUID, .T. )

  Wait_Off()
  // Resultado con la ventana grande (ModConfirmarAccion). Sin ventana cuando se
  // timbran varias a la vez (TimbrarSilencioso): el formulario da un resumen al final.
  IF !TimbrarSilencioso()
     ResultadoTimbradoCFDI( ::oSQLHistorico, cFolioInterno, cUUID, cRFCReceptor, cFechaSW, lPruebas, "SW Sapiens" )
  ENDIF

  RETURN .T.

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarStrPagos(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cSchema1,cSchema2,cSchema3,cSchema4,cFechaFactura

  cFechaFactura:= SubStr( DToC( Date() ),7,4 )+"-"+;
                  SUBSTR( DToC( Date() ),4,2 )+"-"+;
                  SubStr( DToC( Date() ),1,2 )+ "T" + Time()

  cSchema1:= "http://www.sat.gob.mx/cfd/4"
  cSchema2:= "http://www.w3.org/2001/XMLSchema-instance"
  cSchema3:= "http://www.sat.gob.mx/Pagos20"
  cSchema4:= "http://www.sat.gob.mx/cfd/4 "+;
             "http://www.sat.gob.mx/sitio_internet/cfd/4/cfdv40.xsd "+;
             "http://www.sat.gob.mx/Pagos20 "+;
             "http://www.sat.gob.mx/sitio_internet/cfd/Pagos/Pagos20.xsd"

  cString:= "xmlns:cfdi="   + cSchema1 + " | "+;
            "xmlns:xsi="    + cSchema2 + " | "+;
            "xmlns:pago20=" + cSchema3 + " | "+;
            "xsi:schemaLocation=" + cSchema4 + " | " + ;
            "Version=4.0 | "+ ;
            "Folio=" + AllTrim(::oSQLHistorico:folio_factura)+"|"+;
            "Fecha=" + cFechaFactura + " | "+;
            "SubTotal=0 | "+;
            "Moneda=XXX|" + ;
            "Total=0|"+;
            "TipoDeComprobante=P|" + ;
            "LugarExpedicion=" + AllTrim( ::oSQLEmpresas:loc_expedicion)+"|"+;
            "Exportacion=01"

  RETURN cString

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarCabeceraCFDI(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cSchema1,cSchema2,cSchema3,cSchema4,cFechaFactura,cDescuento
  LOCAL cTotales,cDecimales,nPosDecimal,cSubTotal,cTotal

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

  cSchema1:= "http://www.sat.gob.mx/cfd/4"
  cSchema2:= "http://www.w3.org/2001/XMLSchema-instance"
  cSchema4:= "http://www.sat.gob.mx/cfd/4 "+;
             "http://www.sat.gob.mx/sitio_internet/cfd/4/cfdv40.xsd"
  IF !Empty(cDescuento)
     cString:= "xmlns:cfdi="   + cSchema1 + " | "+;
               "xmlns:xsi="    + cSchema2 + " | "+;
               "xsi:schemaLocation=" + cSchema4 + " | " + ;
               "Version=4.0 | "+ ;
               "Folio=" + AllTrim(::oSQLHistorico:folio_factura)+" | "+;
               "Fecha=" + cFechaFactura+" | "+;
               "SubTotal=" +  cSubTotal + " | "+;
               "Moneda=MXN | " + ;
               "Total=" + cTotal +" | "+;
               "TipoDeComprobante="+ AllTrim(::oSQLHistorico:tipo_comprobante)+" | "+;
               "FormaPago=" + AllTrim(::oSQLHistorico:forma_pago)  +" | "+;
               "MetodoPago=" + AllTrim(::oSQLHistorico:metodo_pago) +" | "+;
               SW_AttrOpcional( "CondicionesDePago", ::oSQLHistorico:condiciones_pago )+;
               "LugarExpedicion=" + AllTrim( ::oSQLEmpresas:loc_expedicion)+" | "+;
               "Exportacion=01"+" | "+;
               "Descuento=" + cDescuento
  ELSE
     IF ::oSQLHistorico:isr_retenido > 0 .OR. ::oSQLHistorico:retener_isr > 0
        cString:= "xmlns:cfdi="   + cSchema1 + " | "+;
                  "xmlns:xsi="    + cSchema2 + " | "+;
                  "xsi:schemaLocation=" + cSchema4 + " | " + ;
                  "Version=4.0 | "+ ;
                  "Folio=" + AllTrim(::oSQLHistorico:folio_factura)+" | "+;
                  "Fecha=" + cFechaFactura+" | "+;
                  "SubTotal=" +  cSubTotal + " | "+;
                  "Moneda=MXN | " + ;
                  "Total=" + cTotal + " | "+;
                  "TipoDeComprobante="+ AllTrim(::oSQLHistorico:tipo_comprobante)+" | "+;
                  "FormaPago=" + AllTrim(::oSQLHistorico:forma_pago)  +" | "+;
                  "MetodoPago=" + AllTrim(::oSQLHistorico:metodo_pago) +" | "+;
                  SW_AttrOpcional( "CondicionesDePago", ::oSQLHistorico:condiciones_pago )+;
                  "LugarExpedicion="  + ::oSQLEmpresas:loc_expedicion +" | "+;
                  "Exportacion=01"
     ELSE
        cString:= "xmlns:cfdi="   + cSchema1 + " | "+;
                  "xmlns:xsi="    + cSchema2 + " | "+;
                  "xsi:schemaLocation=" + cSchema4 + " | " + ;
                  "Version=4.0 | "+ ;
                  "Folio=" + AllTrim(::oSQLHistorico:folio_factura)+" | "+;
                  "Fecha=" + cFechaFactura+" | "+;
                  "SubTotal=" +  cSubTotal + " | "+;
                  "Moneda=MXN | " + ;
                  "Total=" + Numero2String(::oSQLHistorico:sumatoria+::oSQLHistorico:iva,2) + " | "+;
                  "TipoDeComprobante="+ AllTrim(::oSQLHistorico:tipo_comprobante)+" | "+;
                  "FormaPago=" + AllTrim(::oSQLHistorico:forma_pago)  +" | "+;
                  "MetodoPago=" + AllTrim(::oSQLHistorico:metodo_pago) +" | "+;
                  SW_AttrOpcional( "CondicionesDePago", ::oSQLHistorico:condiciones_pago )+;
                  "LugarExpedicion="  + ::oSQLEmpresas:loc_expedicion +" | "+;
                  "Exportacion=01"
     ENDIF
  ENDIF
  RETURN cString

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION CrearConceptosDeCfdi(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,nTotalIVA,nPosDecimal,cSubTotal,cSQLQuery,cTipoSoftware,cDescrip
  LOCAL cID_NombreSAT, cID_UnidadSAT,nHowChr,nLenChr,nTotalDocto,nTotalISR,nTotalBase
  LOCAL nTotalBaseIVA,nTasaIVA,nSubTotalCFDI,nTotalSinIVA
  LOCAL cClaveSAT,cUnidadSAT,cArticulo
  LOCAL nImporteIVA16,nBaseTasa0,lHayTasa0,lImporteCero

  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
              "id_empresa='" + AppData:cIDCompany + "'"
  cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  nTotalBaseIVA:= 0
  nTotalSinIVA := 0
  nImporteIVA16:= 0      // suma de los importes de IVA 16% de los conceptos
  nBaseTasa0   := 0      // suma de las bases de los conceptos a tasa 0%
  lHayTasa0    := .F.
  nTotalIVA:= 0
  nTotalDocto:= 0
  nTotalISR:= 0
  nTotalBase:= 0
  cItemSinSAT:= ""
  lHowChr:= .F.
  nSubTotalCFDI:= 0
  ::oSQLDetalleMain:SaveState()
  // Recorrer TODO el detalle: si el browse quedo en otro renglon, sin GoTop
  // el XML saldria sin los conceptos anteriores a ese renglon.
  ::oSQLDetalleMain:GoTop()
  DO WHILE ! ::oSQLDetalleMain:Eof()

     // Renglon sin IVA con importe 0 (articulo con precio cero en el ticket de SIA): no va en el
     // XML. El SAT exige ValorUnitario > 0 en Ingreso/Egreso (CFDI40166) y Base > 0 (CFDI40174);
     // no cambia ningun total del comprobante (2026-12-22, B00047793).
     IF ::oSQLDetalleMain:iva_importe <= 0 .AND. Round( ::oSQLDetalleMain:subtotal, 2 ) <= 0
        ::oSQLDetalleMain:Skip()
        LOOP
     ENDIF
     nImporteConcepto:= ::oSQLDetalleMain:subtotal // ::oSQLDetalleMain:cantidad*::oSQLDetalleMain:precio

     // clave_sat, unidad_sat, id_item y unidad pueden llegar como NIL o numero.
     cClaveSAT := TextoCFDI(::oSQLDetalleMain:clave_sat)
     cUnidadSAT:= TextoCFDI(::oSQLDetalleMain:unidad_sat)

     IF Empty(cClaveSAT) .OR. Empty(cUnidadSAT)
        cArticulo:= AllTrim( TextoCFDI(::oSQLDetalleMain:id_item) + " " + TextoCFDI(::oSQLDetalleMain:nom_item) )
        IF Empty(cClaveSAT)
           cItemSinSAT+= "El artículo " + cArticulo + " no tiene clave SAT" + CRLF + CRLF
        ENDIF
        IF Empty(cUnidadSAT)
           cItemSinSAT+= "El artículo " + cArticulo + " no tiene clave de unidad SAT" + CRLF + CRLF
        ENDIF
     ENDIF

     // Una clave vacia ya se aviso arriba; aqui solo se valida contra el catalogo.
     cID_NombreSAT:= ""
     IF !Empty(cClaveSAT)
        cSQLQuery:= "SELECT id_producto FROM cat_productos_sat WHERE "+;
                    "id_producto='" + cClaveSAT + "'"
        cID_NombreSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)
     ENDIF

     cID_UnidadSAT:= ""
     IF !Empty(cUnidadSAT)
        cSQLQuery:= "SELECT id_unidad FROM cat_unidades_sat WHERE "+;
                    "id_unidad='" + cUnidadSAT + "'"
        cID_UnidadSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)
     ENDIF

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
        IF ::oSQLDetalleMain:retener_isr>0 .AND. ::oSQLDetalleMain:isr_retenido>0
           nImporteConcepto:= ::oSQLDetalleMain:subtotal
           cString:= "ClaveProdServ="+TextoCFDI(::oSQLDetalleMain:clave_sat)+ cID_NombreSAT + "|"+ ;
                     "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                     "Cantidad="+Numero2String(::oSQLDetalleMain:cantidad,2)+"|"+ ;
                     "ClaveUnidad="+TextoCFDI(::oSQLDetalleMain:unidad_sat) + cID_UnidadSAT+ "|"+ ;
                     IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                     "Descripcion="+cDescrip+"|"+;
                     "ValorUnitario="+Numero2String(::oSQLDetalleMain:precio,2)+"|"+;
                     "Importe="+Numero2String(nImporteConcepto,2)+"|"+;
                     "Descuento="+Numero2String(::oSQLDetalleMain:descuento,2)
        ELSE
           nImporteConcepto:= ::oSQLDetalleMain:subtotal
           cString:= "ClaveProdServ="+TextoCFDI(::oSQLDetalleMain:clave_sat)+ cID_NombreSAT + "|"+ ;
                     "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                     "Cantidad="+Numero2String(::oSQLDetalleMain:cantidad,2)+"|"+ ;
                     "ClaveUnidad="+TextoCFDI(::oSQLDetalleMain:unidad_sat) + cID_UnidadSAT+ "|"+ ;
                     IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                     "Descripcion="+cDescrip+"|"+;
                     "ValorUnitario="+Numero2String(::oSQLDetalleMain:precio,2)+"|"+;
                     "Importe="+Numero2String(nImporteConcepto,2)+"|"+;
                     "Descuento="+Numero2String(::oSQLDetalleMain:descuento,2)
        ENDIF
        cString:= StrTran( cString, "|", CRLF )
        cItemSinSAT+= cString + CRLF + CRLF
     ENDIF
     nLenChr:= Len( AllTrim(cDescrip) )
     IF nLenChr > 1000
        lHowChr:= .T.
     ENDIF
     IF ::oSQLDetalleMain:iva_importe > 0 .AND. ::oSQLDetalleMain:iva_porciento>0
        nTotalIVA += ::oSQLDetalleMain:iva_importe
        IF ::oSQLDetalleMain:descuento>0
           IF ::oSQLDetalleMain:rfc_alumno!= NIL .AND. ::oSQLDetalleMain:rfc_alumno== "MANUAL"
              cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                        "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                        "Cantidad="        +Numero2String(::oSQLDetalleMain:cantidad,2)+"|"+ ;
                        "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                        IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                        "Descripcion="     +cDescrip+"|"+;
                        "ValorUnitario="   +Numero2String(::oSQLDetalleMain:precio_iva,2)+"|"+;
                        "Importe="         +Numero2String(::oSQLDetalleMain:subtotal_coniva,2)+"|"+;
                        "Descuento="       +Numero2String(::oSQLDetalleMain:descuento,2)+"|"+;
                        "ObjetoImp=02"
           ELSE
              cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                        "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                        "Cantidad="        +Numero2String(::oSQLDetalleMain:cantidad,2)+"|"+ ;
                        "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                        IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                        "Descripcion="     +cDescrip+"|"+;
                        "ValorUnitario="   +Numero2String(::oSQLDetalleMain:precio,2)+"|"+;
                        "Importe="         +Numero2String(::oSQLDetalleMain:subtotal,2)+"|"+;
                        "Descuento="       +Numero2String(::oSQLDetalleMain:descuento,2)+"|"+;
                        "ObjetoImp=02"
           ENDIF
        ELSE
           IF ::oSQLDetalleMain:retener_isr>0 .AND. ::oSQLDetalleMain:isr_retenido>0
              cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                        "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                        "Cantidad="        +Numero2String(::oSQLDetalleMain:cantidad,2)+"|"+ ;
                        "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                        IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                        "Descripcion="     +cDescrip+"|"+;
                        "ValorUnitario="   +Numero2String(::oSQLDetalleMain:precio,2)   + "|" +;
                        "Importe="         +Numero2String(nImporteConcepto,2) + "|" +;
                        "ObjetoImp=02"
           ELSE
              IF cDescrip!=NIL
                 cDescrip:= cDescrip
              ELSE
                 cDescrip:= ""
              ENDIF
              cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                        "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                        "Cantidad="        +Numero2String(::oSQLDetalleMain:cantidad,2)+"|"+ ;
                        "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                        IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                        "Descripcion="     +cDescrip+"|"+;
                        "ValorUnitario="   +Numero2String(::oSQLDetalleMain:precio_iva,2)+"|"+;
                        "Importe="         +Numero2String(::oSQLDetalleMain:subtotal_coniva,2)+"|"+;
                        "ObjetoImp=02"
           ENDIF
        ENDIF
        OXML_Nodo(hNode, "cfdi:Conceptos/cfdi:Concepto", cString, "")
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
           nImporteIVA16+= Round( ::oSQLDetalleMain:iva_importe, 2 )
           IF ::oSQLDetalleMain:retener_isr>0 .AND. ::oSQLDetalleMain:isr_retenido>0
              nTotalBaseIVA+= nImporteConcepto
              nTotalDocto+= nImporteConcepto
              cString:= "Base="+ AllTrim(Str(nImporteConcepto,15,3)) + " | "+;
                        "Impuesto=002 | "+;
                        "TipoFactor= Tasa | "+;
                        "TasaOCuota="+ Numero2String(nTasaIVA,6) + " | "+;
                        "Importe=" + Numero2String(::oSQLDetalleMain:iva_importe,2)
           ELSE
              IF ::oSQLDetalleMain:descuento>0
                 nTotalBaseIVA+= ::oSQLDetalleMain:subtotal_descuentos
                 nTotalDocto+= ::oSQLDetalleMain:subtotal_descuentos
                 cString:= "Base="+ AllTrim(Str(::oSQLDetalleMain:subtotal_descuentos,15,2)) + " | "+;
                           "Impuesto=002 | "+;
                           "TipoFactor= Tasa | "+;
                           "TasaOCuota="+ Numero2String(nTasaIVA,6) + " | "+;
                           "Importe=" + Numero2String(::oSQLDetalleMain:iva_importe,2)
              ELSE
                 nTotalBaseIVA+= ::oSQLDetalleMain:subtotal_coniva
                 nTotalDocto+= ::oSQLDetalleMain:subtotal_coniva
                 cString:= "Base="+ AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2)) + " | "+;
                           "Impuesto=002 | "+;
                           "TipoFactor= Tasa | "+;
                           "TasaOCuota="+ Numero2String(nTasaIVA,6) + " | "+;
                           "Importe=" + Numero2String(::oSQLDetalleMain:iva_importe,2)
              ENDIF
           ENDIF
        ELSE
           // Sin IVA: Tasa 0%, no Exento (el encabezado declara Tasa 0%).
           nBaseTasa0+= Round( ::oSQLDetalleMain:subtotal, 2 )
           lHayTasa0 := .T.
           cString:= "Base="+ AllTrim(Str(::oSQLDetalleMain:subtotal,15,2)) + " | "+;
                     "Impuesto=002 | "+;
                     "TipoFactor= Tasa | "+;
                     "TasaOCuota=0.000000 | "+;
                     "Importe=0.00"
        ENDIF
        OXML_Nodo(hNode, "cfdi:Conceptos/cfdi:Concepto/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado", cString, "")
        IF ::oSQLDetalleMain:retener_isr>0 .AND. ::oSQLDetalleMain:isr_retenido>0
           nTotalBase+= nImporteConcepto
           nTotalISR+= ::oSQLDetalleMain:isr_retenido
           cString:= "Base="+ Numero2String(nImporteConcepto,3) + " | "+;
                     "Impuesto=001 | "+;
                     "TipoFactor=Tasa | "+;
                     "TasaOCuota="+ Numero2String(::oSQLDetalleMain:retener_isr,6)+ "|"+;
                     "Importe="   +Numero2String(::oSQLDetalleMain:isr_retenido)
           OXML_Nodo(hNode, "cfdi:Conceptos/cfdi:Concepto/cfdi:Impuestos/cfdi:Retenciones/cfdi:Retencion", cString, "")
        ENDIF
     ELSE

        // Renglon con importe 0 (articulo sin precio): el SAT no acepta Traslado con
        // Base 0 (CFDI40174). Va con ObjetoImp 01 y sin impuestos (2026-12-21, B00047793).
        lImporteCero:= ( Round( ::oSQLDetalleMain:subtotal, 2 ) <= 0 )
        nTotalSinIVA+= ::oSQLDetalleMain:total
        IF !lImporteCero
           nBaseTasa0  += Round( ::oSQLDetalleMain:subtotal, 2 )   // misma base que el concepto
           lHayTasa0   := .T.
        ENDIF

        IF ::oSQLDetalleMain:retener_isr>0 .AND. ::oSQLDetalleMain:isr_retenido>0
           cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                     "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                     "Cantidad="        +AllTrim(Str(::oSQLDetalleMain:cantidad,10,2))+"|"+ ;
                     "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                     IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                     "Descripcion="     +cDescrip+"|"+;
                     "ValorUnitario="   +AllTrim(Str(::oSQLDetalleMain:precio,15,2))   + "|" +;
                     "Importe="         +AllTrim(Str(nImporteConcepto,15,2)) + "|" +;
                     "ObjetoImp=02"
        ELSE
           IF ::oSQLDetalleMain:descuento>0
              IF ::oSQLDetalleMain:rfc_alumno!= NIL .AND. ::oSQLDetalleMain:rfc_alumno== "MANUAL"
                 cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                           "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                           "Cantidad="        +AllTrim(Str(::oSQLDetalleMain:cantidad,10,2))+"|"+ ;
                           "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                           IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                           "Descripcion="     +cDescrip+"|"+;
                           "ValorUnitario="   +AllTrim(Str(::oSQLDetalleMain:precio_iva,15,2))+"|"+;
                           "Importe="         +AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2))+"|"+;
                           "Descuento="       +AllTrim(Str(::oSQLDetalleMain:descuento,15,2))+"|"+;
                           "ObjetoImp=02"
              ELSE
                 cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                           "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                           "Cantidad="        +AllTrim(Str(::oSQLDetalleMain:cantidad,10,2))+"|"+ ;
                           "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                           IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                           "Descripcion="     +cDescrip+"|"+;
                           "ValorUnitario="   +AllTrim(Str(::oSQLDetalleMain:precio,15,2))+"|"+;
                           "Importe="         +AllTrim(Str(::oSQLDetalleMain:subtotal,15,2))+"|"+;
                           "Descuento="       +AllTrim(Str(::oSQLDetalleMain:descuento,15,2))+"|"+;
                           "ObjetoImp=02"
              ENDIF
           ELSE
              cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                        "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                        "Cantidad="        +AllTrim(Str(::oSQLDetalleMain:cantidad,10,2))+"|"+ ;
                        "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                        IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                        "Descripcion="     +cDescrip+"|"+;
                        "ValorUnitario="   +AllTrim(Str(::oSQLDetalleMain:precio,15,2))   + "|" +;
                        "Importe="         +AllTrim(Str(::oSQLDetalleMain:subtotal,15,2)) + "|" +;
                        "ObjetoImp=02"
           ENDIF
        ENDIF

        IF lImporteCero
           cString:= StrTran( cString, "ObjetoImp=02", "ObjetoImp=01" )
        ENDIF
        OXML_Nodo(hNode, "cfdi:Conceptos/cfdi:Concepto", cString, "")

        IF !lImporteCero
           cString:= "Base="+ AllTrim(Str(::oSQLDetalleMain:subtotal,15,2)) + " | "+;
                     "Impuesto=002 | "+;
                     "TipoFactor= Tasa | "+;
                     "TasaOCuota=0.000000 | "+;
                     "Importe=0.00"

           OXML_Nodo(hNode, "cfdi:Conceptos/cfdi:Concepto/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado", cString, "")
        ENDIF

        IF ::oSQLDetalleMain:retener_isr>0 .AND. ::oSQLDetalleMain:isr_retenido>0
           nTotalBase+= ::oSQLDetalleMain:subtotal_coniva
           nTotalISR+= ::oSQLDetalleMain:isr_retenido
           cString:= "Base="+ Numero2String(nImporteConcepto) + " | "+;
                     "Impuesto=001 | "+;
                     "TipoFactor=Tasa | "+;
                     "TasaOCuota="+ Numero2String(::oSQLDetalleMain:retener_isr,6)+ "|"+;
                     "Importe="   +Numero2String(::oSQLDetalleMain:isr_retenido)
           OXML_Nodo(hNode, "cfdi:Conceptos/cfdi:Concepto/cfdi:Impuestos/cfdi:Retenciones/cfdi:Retencion", cString, "")
        ENDIF

     ENDIF
   ::oSQLDetalleMain:Skip()
  ENDDO
  // Regresar el browse del detalle al renglon donde estaba.
  ::oSQLDetalleMain:RestoreState(.T.)
  // ---------------------------------------------------------------------
  // Impuestos del comprobante: un Traslado por cada tasa presente, con los
  // importes y bases sumados de los conceptos (lo que valida el SAT en
  // CFDI40215), igual que Mod_VirtualXML_CFDI: 16% si hay renglones con IVA
  // y 0% si hay renglones sin IVA.
  // ---------------------------------------------------------------------
  cString:= ""
  IF nTotalISR > 0
     cString:= "TotalImpuestosRetenidos="+Numero2String(nTotalISR)+"|"
  ENDIF
  cString+= "TotalImpuestosTrasladados="+Numero2String(nImporteIVA16)+"|"
  hNode:= OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Impuestos",cString,"")
  IF nTotalISR > 0
     cString:= "Impuesto=001 | "+;
               "Importe="   +Numero2String(nTotalISR)
     OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Retenciones/cfdi:Retencion", cString, "")
  ENDIF
  IF nTotalIVA>0
     cString:= "Base="+Numero2String(nTotalBaseIVA)+ " | "+;
               "Impuesto=002"        + " | "+;
               "TipoFactor=Tasa"     + " | "+;
               "TasaOCuota=0.160000" + " | "+;
               "Importe=" + Numero2String(nImporteIVA16)
     OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado", cString, "")
  ENDIF
  IF lHayTasa0 .OR. nTotalIVA == 0
     cString:= "Base="+Numero2String(nBaseTasa0)+ " | "+;
               "Impuesto=002"        + " | "+;
               "TipoFactor=Tasa"     + " | "+;
               "TasaOCuota=0.000000" + " | "+;
               "Importe=0.00"
     OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado", cString, "")
  ENDIF

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
// Convierte a texto un campo del detalle para el XML:
// NIL -> "", numero 0 -> "", otro numero -> sin decimales sobrantes, texto -> AllTrim.
// La usan tambien Mod_VirtualXML_CFDI.prg y Mod_VirtualXML_OG.prg.
FUNCTION TextoCFDI( xValor )
/*-----------------------------------------------------------------------------------------------*/

  DO CASE
  CASE ValType( xValor ) == "U"
     RETURN ""
  CASE ValType( xValor ) == "N"
     IF xValor == 0
        RETURN ""
     ENDIF
     RETURN hb_NToS( xValor )
  CASE ValType( xValor ) $ "CM"
     RETURN AllTrim( xValor )
  ENDCASE

  RETURN AllTrim( hb_ValToStr( xValor ) )

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarStrGlobal(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cSchema1,cSchema2,cSchema3,cSchema4,cSchema5,cSchema6,cFechaFactura,cDescuento
  LOCAL cSubTotal,cTotal

  cDescuento:= ""
  cSubTotal:= AllTrim(Str(::oSQLHistorico:sumatoria,15,2))
  cTotal:= AllTrim(Str(::oSQLHistorico:TOTAL,15,2))

  IF ::oSQLHistorico:descuentos != NIL
     IF ValType(::oSQLHistorico:descuentos)="N"
        IF ::oSQLHistorico:descuentos>0
           cDescuento:= AllTrim(Str(::oSQLHistorico:descuentos,15,2))
           cSubTotal:= AllTrim(Str(::oSQLHistorico:sumatoria,15,2))
           cTotal:= AllTrim(Str((::oSQLHistorico:sumatoria-::oSQLHistorico:descuentos)+::oSQLHistorico:iva,15,2))
        ENDIF
     ENDIF
  ENDIF

  cFechaFactura:= SubStr( DToC(::oSQLHistorico:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(::oSQLHistorico:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_factura  ),1,2 )+ "T" + ;
                  ::oSQLHistorico:hora_factura

  cSchema1:= "http://www.sat.gob.mx/cfd/4"
  cSchema2:= "http://www.w3.org/2001/XMLSchema-instance"
  cSchema3:= "http://www.sat.gob.mx/cfd/4 http://www.sat.gob.mx/sitio_internet/cfd/4/cfdv40.xsd"

  IF !Empty(cDescuento)
     cString:= "xmlns:cfdi=" + cSchema1 + " | "+;
               "xmlns:xsi=" + cSchema2 + " | "+;
               "xsi:schemaLocation=" + cSchema3 + " | "+;
               "Version=4.0 | "+ ;
               "Folio=" + AllTrim(::oSQLHistorico:folio_factura)+" | "+;
               "Fecha=" + cFechaFactura+" | "+;
               "SubTotal="  + AllTrim(Str(::oSQLHistorico:sumatoria,15,2)) + " | "+;
               "Moneda=MXN | " + ;
               "Total=" + cTotal +" | "+;
               "Descuento=" + cDescuento +" | "+;
               "TipoDeComprobante="+ AllTrim(::oSQLHistorico:tipo_comprobante)+" | "+;
               "FormaPago=" + AllTrim(::oSQLHistorico:forma_pago)  +" | "+;
               "MetodoPago=" + AllTrim(::oSQLHistorico:metodo_pago) +" | "+;
               "TipoCambio=1| " + ;
               "LugarExpedicion="  + ::oSQLEmpresas:loc_expedicion +" | "+;
               "Exportacion=01"
  ELSE
     cString:= "xmlns:cfdi=" + cSchema1 + " | "+;
               "xmlns:xsi=" + cSchema2 + " | "+;
               "xsi:schemaLocation=" + cSchema3 + " | "+;
               "Version=4.0 | "+ ;
               "Folio=" + AllTrim(::oSQLHistorico:folio_factura)+" | "+;
               "Fecha=" + cFechaFactura+" | "+;
               "SubTotal="  + AllTrim(Str(::oSQLHistorico:sumatoria,15,2)) + " | "+;
               "Moneda=MXN | " + ;
               "Total=" + cTotal +" | "+;
               "TipoDeComprobante="+ AllTrim(::oSQLHistorico:tipo_comprobante)+" | "+;
               "FormaPago=" + AllTrim(::oSQLHistorico:forma_pago)  +" | "+;
               "MetodoPago=" + AllTrim(::oSQLHistorico:metodo_pago) +" | "+;
               "TipoCambio=1| " + ;
               "LugarExpedicion="  + ::oSQLEmpresas:loc_expedicion +" | "+;
               "Exportacion=01"
  ENDIF
  RETURN cString

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION CrearConceptosDePagos(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL hPagos,cString,cFechaPago,cNumOperacion,cRfcEmisor,cRfcReceptor,cCtaEmisor
  LOCAL cCtaReceptor,cSQLQuery, nUUIDs, cImportePagado,nSumaMonto
  LOCAL cMonedaDR,cMontoDR,cMetodoPagoDR,cNumParcialidad,cSaldoAnterior,cSaldoInsoluto
  LOCAL nSumatoria,nTotalIVA,nImporteTotal,cObjetoImpDR,cIVAPagado,cSubTotalPago
  LOCAL nIvaRetenido,nISRretenido,cISRpagado,hDR,nRecno,lIvaDR,lIsrDR
  LOCAL aGrupos,hIdx,hGrupo,hFila,cClave,nMontoP,nIvaP,nBaseP,nIsrP

  cFechaPago:= SubStr( DToC(::oSQLHistorico:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(::oSQLHistorico:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_factura  ),1,2 )+ "T" + ;
                  ::oSQLHistorico:hora_factura

  nSumatoria:= 0
  nTotalIVA:= 0
  nImporteTotal:= 0
  nSumaMonto:= 0
  nIvaRetenido:= 0
  nISRretenido:= 0

  // Mismas reglas que VirtualXML (Mod_VirtualXML_CFDI.prg):
  //   IVA  = iva_retenido; si viene en 0, iva_pago.
  //   Base = subtotal_iva; si viene en 0, subtotal_pago.
  oSQLComplePagos:GoTop()
  DO WHILE !oSQLComplePagos:EOF()
     nSumatoria   += BaseIvaPago()
     nTotalIVA    += IvaPago()
     nImporteTotal+= NumPago( oSQLComplePagos:importe_pago )
     nSumaMonto   += NumPago( oSQLComplePagos:importe_pago )
     nIvaRetenido += NumPago( oSQLComplePagos:iva_retenido )
     nISRretenido += NumPago( oSQLComplePagos:isr_retenido )
     oSQLComplePagos:Skip()
  ENDDO
  // Complemento de pago: el concepto siempre lleva ObjetoImp 01 (CRP20122).
  cString:= "ClaveProdServ=84111506|"+ ;
            "Cantidad=1|"+ ;
            "ClaveUnidad=ACT|"+;
            "Descripcion=Pago|"+;
            "ValorUnitario=0|"+;
            "Importe=0|"+;
            "ObjetoImp=01"
  OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Conceptos/cfdi:Concepto", cString, "")

  hPagos:= OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Complemento", "", "" )

  cString:= "Version=2.0 | "

  hPagos:= OXML_Nodo(hPagos, "pago20:Pagos", cString, "")


  cNumOperacion:= ""
  cRfcEmisor:= ""
  cRfcReceptor:= ""
  cCtaEmisor:= ""
  cCtaReceptor:= ""

  IF ::oSQLHistorico:numero_operacion!=NIL
     IF !Empty(::oSQLHistorico:numero_operacion)
        cNumOperacion:= ::oSQLHistorico:numero_operacion
     ENDIF
  ENDIF

  IF ::oSQLHistorico:rfc_banco_emisor!=NIL
     IF !Empty(::oSQLHistorico:rfc_banco_emisor)
        cRfcEmisor:= ::oSQLHistorico:rfc_banco_emisor
     ENDIF
  ENDIF

  IF ::oSQLHistorico:rfc_banco_receptor!=NIL
     IF !Empty(::oSQLHistorico:rfc_banco_receptor)
        cRfcReceptor:= ::oSQLHistorico:rfc_banco_receptor
     ENDIF
  ENDIF

  IF ::oSQLHistorico:cuenta_banco_emisor!=NIL
     IF !Empty(::oSQLHistorico:cuenta_banco_emisor)
        cCtaEmisor:= ::oSQLHistorico:cuenta_banco_emisor
     ENDIF
  ENDIF

  IF ::oSQLHistorico:cuenta_banco_receptor!=NIL
     IF !Empty(::oSQLHistorico:cuenta_banco_receptor)
        cCtaReceptor:= ::oSQLHistorico:cuenta_banco_receptor
     ENDIF
  ENDIF

  cObjetoImpDR:= "02"
  cString:= "MontoTotalPagos="+AllTrim(Str(nImporteTotal,15,2))

  IF nTotalIVA > 0
     IF nISRretenido > 0
        cString+= "|TotalRetencionesISR="+AllTrim(Str(nISRretenido,15,2))+;
                  "|TotalTrasladosBaseIVA16="+AllTrim(Str(nSumatoria,15,2))+;
                  "|TotalTrasladosImpuestoIVA16="+AllTrim(Str(nTotalIVA,15,2))
        cObjetoImpDR:= "02"
     ELSE
        cString+= "|TotalTrasladosBaseIVA16="+AllTrim(Str(nSumatoria,15,2))+;
                  "|TotalTrasladosImpuestoIVA16="+AllTrim(Str(nTotalIVA,15,2))
        cObjetoImpDR:= "02"
     ENDIF
  ELSE
     IF nISRretenido > 0
        cString+= "|TotalRetencionesISR="+AllTrim(Str(nISRretenido,15,2))
        cObjetoImpDR:= "02"
     ENDIF
  ENDIF
  hPagos:= OXML_Nodo(hPagos, "pago20:Totales", cString, "")

  // Un nodo Pago por deposito (2026-12-23): los renglones con el mismo pago de CxC
  // (id_pago_cxc) van en un solo Pago con un DoctoRelacionado por factura; antes
  // cada factura salia como un pago aparte ("Pago 1 de 2 / 2 de 2" con un solo
  // deposito). Renglones sin pago de CxC (REP capturado a mano): un Pago cada uno,
  // como antes.
  aGrupos:= {}
  hIdx:= { => }
  nRecno:= 0
  oSQLComplePagos:GoTop()
  DO WHILE !oSQLComplePagos:EOF()
     ++nRecno
     cClave:= IIF( NumPago( oSQLComplePagos:id_pago_cxc ) > 0, ;
                   "P" + hb_NToS( NumPago( oSQLComplePagos:id_pago_cxc ) ), "R" + hb_NToS( nRecno ) )
     hFila:= { "uuid"     => AllTrim( oSQLComplePagos:uuid ), ;
               "folio"    => AllTrim( oSQLComplePagos:folio_interno ), ;
               "importe"  => NumPago( oSQLComplePagos:importe_pago ), ;
               "saldoant" => NumPago( oSQLComplePagos:saldo_anterior ), ;
               "saldoins" => NumPago( oSQLComplePagos:saldo_insoluto ), ;
               "iva"      => IvaPago(), ;
               "base"     => BaseIvaPago(), ;
               "isr"      => NumPago( oSQLComplePagos:isr_retenido ), ;
               "parc"     => IIF( HB_ISNUMERIC( oSQLComplePagos:num_parcialidad ) .AND. ;
                                  oSQLComplePagos:num_parcialidad > 0, oSQLComplePagos:num_parcialidad, 1 ) }
     IF ! hb_HHasKey( hIdx, cClave )
        AAdd( aGrupos, { "fecha" => oSQLComplePagos:fecha_pago, ;
                         "forma" => oSQLComplePagos:forma_pago, ;
                         "filas" => {} } )
        hIdx[ cClave ]:= Len( aGrupos )
     ENDIF
     AAdd( aGrupos[ hIdx[ cClave ] ][ "filas" ], hFila )
     oSQLComplePagos:Skip()
  ENDDO

  FOR EACH hGrupo IN aGrupos
     nMontoP:= 0
     nIvaP  := 0
     nBaseP := 0
     nIsrP  := 0
     FOR EACH hFila IN hGrupo[ "filas" ]
        nMontoP+= hFila[ "importe" ]
        IF hFila[ "iva" ] > 0
           nIvaP += hFila[ "iva" ]
           nBaseP+= hFila[ "base" ]
        ENDIF
        nIsrP+= hFila[ "isr" ]
     NEXT

     cFechaPago:= SubStr( DToC( hGrupo[ "fecha" ] ),7,4 )+"-"+;
                  SubStr( DToC( hGrupo[ "fecha" ] ),4,2 )+"-"+;
                  SubStr( DToC( hGrupo[ "fecha" ] ),1,2 )+ "T" + ;
                  Time()

     cString:="FechaPago="+cFechaPago+"|"+;
              "FormaDePagoP="+ hGrupo[ "forma" ]+"|"+;
              "MonedaP=MXN | "+;
              "Monto="+AllTrim(Str(nMontoP,15,2))+"|"+;
              "TipoCambioP=1"

     hPagos:= OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Complemento/pago20:Pagos/pago20:Pago", cString, "")

     FOR EACH hFila IN hGrupo[ "filas" ]
        cSaldoAnterior:= AllTrim(Str(hFila[ "saldoant" ],15,2))
        cSaldoInsoluto:= AllTrim(Str(hFila[ "saldoins" ],15,2))
        cImportePagado:= AllTrim(Str(hFila[ "importe" ],15,2))
        cIVAPagado    := AllTrim(Str(hFila[ "iva" ],15,2))
        cSubTotalPago := AllTrim(Str(hFila[ "base" ],15,2))
        cNumParcialidad:= AllTrim(Str(hFila[ "parc" ]))

        // Impuestos de este documento. ObjetoImpDR 02 exige ImpuestosDR: si el
        // documento no trae IVA ni ISR va como 01.
        lIvaDR:= hFila[ "iva" ] > 0
        lIsrDR:= hFila[ "isr" ] > 0
        cObjetoImpDR:= IIF( lIvaDR .OR. lIsrDR, "02", "01" )

        cString:="IdDocumento="+hFila[ "uuid" ]+"|"+;
                 "Folio="+hFila[ "folio" ]+"|"+;
                 "MonedaDR=MXN|"+;
                 "EquivalenciaDR=1|"+;
                 "NumParcialidad="+cNumParcialidad+"|"+;
                 "ImpSaldoAnt="+cSaldoAnterior+"|"+;
                 "ImpPagado="+cImportePagado+"|"+;
                 "ImpSaldoInsoluto="+cSaldoInsoluto+"|"+;
                 "ObjetoImpDR="+cObjetoImpDR
        hDR:= OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Complemento/pago20:Pagos/pago20:Pago/pago20:DoctoRelacionado", cString, "")

        IF lIsrDR
           cString:="BaseDR="+cSubTotalPago+"|"+;
                    "ImpuestoDR=001"+"|"+;
                    "TipoFactorDR=Tasa|"+;
                    "TasaOCuotaDR=0.012500|"+;
                    "ImporteDR="+AllTrim(Str(hFila[ "isr" ],15,2))
           OXML_Nodo(hDR, "pago20:ImpuestosDR/pago20:RetencionesDR/pago20:RetencionDR", cString, "")
        ENDIF
        IF lIvaDR
           cString:="BaseDR="+cSubTotalPago+"|"+;
                    "ImpuestoDR=002"+"|"+;
                    "TipoFactorDR=Tasa|"+;
                    "TasaOCuotaDR=0.160000|"+;
                    "ImporteDR="+cIVAPagado
           OXML_Nodo(hDR, "pago20:ImpuestosDR/pago20:TrasladosDR/pago20:TrasladoDR", cString, "")
        ENDIF
     NEXT

     // ImpuestosP del pago (suma de sus documentos), solo si hay impuestos: el SAT
     // no acepta el nodo vacio. Va despues de todos los DoctoRelacionado.
     IF nIsrP > 0 .OR. nIvaP > 0
        hDR:= OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Complemento/pago20:Pagos/pago20:Pago/pago20:ImpuestosP", "", "")
        IF nIsrP > 0
           cString:="ImpuestoP=001"+"|"+;
                    "ImporteP="+AllTrim(Str(nIsrP,15,2))
           OXML_Nodo(hDR, "pago20:RetencionesP/pago20:RetencionP", cString, "")
        ENDIF
        IF nIvaP > 0
           cString:= "BaseP="+ AllTrim(Str(nBaseP,15,2)) +"|"+;
                     "ImpuestoP=002"+"|"+;
                     "TipoFactorP=Tasa|"+;
                     "TasaOCuotaP=0.160000|"+;
                     "ImporteP="+AllTrim(Str(nIvaP,15,2))
           OXML_Nodo(hDR, "pago20:TrasladosP/pago20:TrasladoP", cString, "")
        ENDIF
     ENDIF
  NEXT

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
// Atributo opcional del comprobante: "Nombre=valor | " o "" si el valor esta vacio.
// El SAT no acepta atributos vacios (B00048047: CondicionesDePago="" -> SW CFDI40999).
STATIC FUNCTION SW_AttrOpcional( cNombre, xValor )
  LOCAL cValor := IIF( HB_ISCHAR( xValor ), AllTrim( xValor ), "" )
  RETURN IIF( Empty( cValor ), "", cNombre + "=" + cValor + " | " )

/*-----------------------------------------------------------------------------------------------*/
// Auxiliares de CrearConceptosDePagos (renglon actual de oSQLComplePagos).
// Valor numerico; NIL u otro tipo cuenta como 0.
STATIC FUNCTION NumPago( xValor )
  RETURN IIF( HB_ISNUMERIC( xValor ), xValor, 0 )

// IVA del pago: iva_retenido; si viene en 0, iva_pago (igual que VirtualXML).
STATIC FUNCTION IvaPago()
  IF NumPago( oSQLComplePagos:iva_retenido ) > 0
     RETURN oSQLComplePagos:iva_retenido
  ENDIF
  RETURN NumPago( oSQLComplePagos:iva_pago )

// Base del IVA: subtotal_iva; si viene en 0, subtotal_pago (igual que VirtualXML).
STATIC FUNCTION BaseIvaPago()
  IF NumPago( oSQLComplePagos:subtotal_iva ) > 0
     RETURN oSQLComplePagos:subtotal_iva
  ENDIF
  RETURN NumPago( oSQLComplePagos:subtotal_pago )

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION ConceptosCfdiGlobal(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,nTotalIVA,nPosDecimal,cSubTotal,cSQLQuery,cTipoSoftware,cDescrip
  LOCAL cID_NombreSAT, cID_UnidadSAT,nHowChr,nLenChr,cObjetoImp,nTotalBaseIVA,nTotalSinIVA
  LOCAL nTotalBaseCero,lHayTasaCero,nBaseCero

  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
              "id_empresa='" + AppData:cIDCompany + "'"
  cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  nTotalIVA:= 0
  nTotalBaseIVA:= 0
  nTotalSinIVA:= 0
  nTotalBaseCero:= 0     // Base de los conceptos a tasa 0 (tickets sin IVA)
  lHayTasaCero:= .F.
  ::oSQLDetalleMain:GoTop()
  cItemSinSAT:= ""
  lHowChr:= .F.
  cObjetoImp:= IF( ::oSQLHistorico:iva>0, "02", "02" )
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
        cString:= "ClaveProdServ="+TextoCFDI(::oSQLDetalleMain:clave_sat)+ cID_NombreSAT + "|"+ ;
                  "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                  "Cantidad="+AllTrim(Str(::oSQLDetalleMain:cantidad,10))+"|"+ ;
                  "ClaveUnidad="+TextoCFDI(::oSQLDetalleMain:unidad_sat) + cID_UnidadSAT+ "|"+ ;
                  IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                  "Descripcion="+cDescrip+"|"+;
                  "ValorUnitario="+AllTrim(Str(::oSQLDetalleMain:precio_iva,15,2))+"|"+;
                  "Importe="+AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2))+"|"+;
                  "Descuento="+AllTrim(Str(::oSQLDetalleMain:descuento,15,2))+"|"+;
                  "ObjetoImp="+cObjetoImp+"|"
        cString:= StrTran( cString, "|", CRLF )
        cItemSinSAT+= cString + CRLF + CRLF
     ENDIF
     nLenChr:= Len( AllTrim(cDescrip) )
     IF nLenChr > 1000
        lHowChr:= .T.
     ENDIF
     IF ::oSQLDetalleMain:iva_importe > 0
        nImporteConcepto:= ::oSQLDetalleMain:subtotal
        nTotalBaseIVA+= ::oSQLDetalleMain:subtotal_coniva
        nTotalIVA += ::oSQLDetalleMain:iva_importe
        IF ::oSQLDetalleMain:descuento>0
           cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                     "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                     "Cantidad="        +AllTrim(Str(::oSQLDetalleMain:cantidad,10))+"|"+ ;
                     "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                     IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                     "Descripcion="     +cDescrip+"|"+;
                     "ValorUnitario="   +AllTrim(Str(::oSQLDetalleMain:precio_iva,15,2))+"|"+;
                     "Importe="         +AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2))+"|"+;
                     "Descuento="       +AllTrim(Str(::oSQLDetalleMain:descuento,15,2))+"|"+;
                     "ObjetoImp=02"
        ELSE
           cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                     "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                     "Cantidad="        +AllTrim(Str(::oSQLDetalleMain:cantidad,10))+"|"+ ;
                     "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                     IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                     "Descripcion="     +cDescrip+"|"+;
                     "ValorUnitario="   +AllTrim(Str(::oSQLDetalleMain:precio_iva,15,2))+"|"+;
                     "Importe="         +AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2))+"|"+;
                     "ObjetoImp=02"
        ENDIF
        OXML_Nodo(hNode, "cfdi:Conceptos/cfdi:Concepto", cString, "")

        cString:= "Base="+ AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2)) + " | "+;
                  "Impuesto=002 | "+;
                  "TipoFactor= Tasa | "+;
                  "TasaOCuota=0.160000 | "+;
                  "Importe="   +AllTrim(Str(::oSQLDetalleMain:iva_importe,15,2))
        OXML_Nodo(hNode, "cfdi:Conceptos/cfdi:Concepto/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado", cString, "")
     ELSE
        nTotalSinIVA+= ::oSQLDetalleMain:total
        // OG graba subtotal_coniva en 0 en algunos renglones sin IVA: usar subtotal.
        nBaseCero:= IF( ::oSQLDetalleMain:subtotal_coniva>0, ::oSQLDetalleMain:subtotal_coniva, ::oSQLDetalleMain:subtotal )
        nTotalBaseCero+= Val( AllTrim(Str(nBaseCero,15,2)) )
        lHayTasaCero:= .T.
        IF ::oSQLDetalleMain:descuento>0
           cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                     "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                     "Cantidad="        +AllTrim(Str(::oSQLDetalleMain:cantidad,10,2))+"|"+ ;
                     "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                     IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                     "Descripcion="     +cDescrip+"|"+;
                     "ValorUnitario="   +AllTrim(Str(::oSQLDetalleMain:precio,15,2))+"|"+;
                     "Importe="         +AllTrim(Str(::oSQLDetalleMain:subtotal,15,2))+"|"+;
                     "Descuento="       +AllTrim(Str(::oSQLDetalleMain:descuento,15,2))+"|"+;
                     "ObjetoImp=02"
        ELSE
           cString:= "ClaveProdServ="   +TextoCFDI(::oSQLDetalleMain:clave_sat)+"|"+ ;
                     "NoIdentificacion="+TextoCFDI(::oSQLDetalleMain:id_item)+"|"+ ;
                     "Cantidad="        +AllTrim(Str(::oSQLDetalleMain:cantidad,10,2))+"|"+ ;
                     "ClaveUnidad="     +TextoCFDI(::oSQLDetalleMain:unidad_sat)+"|"+;
                     IF( Empty( TextoCFDI( ::oSQLDetalleMain:unidad ) ), "", "Unidad=" + TextoCFDI( ::oSQLDetalleMain:unidad ) + "|" ) + ;
                     "Descripcion="     +cDescrip+"|"+;
                     "ValorUnitario="   +AllTrim(Str(::oSQLDetalleMain:precio,15,2))+"|"+;
                     "Importe="         +AllTrim(Str(::oSQLDetalleMain:subtotal,15,2))+"|"+;
                     "ObjetoImp=02"
        ENDIF
        OXML_Nodo(hNode, "cfdi:Conceptos/cfdi:Concepto", cString, "")

        cString:= "Base="+ AllTrim(Str(nBaseCero,15,2)) + " | "+;
                  "Impuesto=002 | "+;
                  "TipoFactor= Tasa | "+;
                  "TasaOCuota=0.000000 | "+;
                  "Importe=0.00"
        OXML_Nodo(hNode, "cfdi:Conceptos/cfdi:Concepto/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado", cString, "")
     ENDIF
     ::oSQLDetalleMain:Skip()
  ENDDO

  IF nTotalIVA>0
     cString:= "TotalImpuestosTrasladados="+Numero2String(::oSQLHistorico:iva)
     hNode:= OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Impuestos",cString,"")

     cString:= "Base="+Numero2String(nTotalBaseIVA)+ " | "+;
               "Impuesto=002"        + " | "+;
               "TipoFactor=Tasa"     + " | "+;
               "TasaOCuota=0.160000" + " | "+;
               "Importe=" + Numero2String(::oSQLHistorico:iva,2)
     OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado", cString, "")
     // Tickets sin IVA en la misma global: su propio traslado a tasa 0 en el
     // comprobante; si falta, el SAT rechaza con CFDI40218 (OG, 2026-12-21).
     IF lHayTasaCero
        cString:= "Base="+Numero2String(nTotalBaseCero)+ " | "+;
                  "Impuesto=002"        + " | "+;
                  "TipoFactor=Tasa"     + " | "+;
                  "TasaOCuota=0.000000" + " | "+;
                  "Importe=0.00"
        OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado", cString, "")
     ENDIF
  ELSE
     cString:= "TotalImpuestosTrasladados=0.0"
     hNode:= OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Impuestos",cString,"")

     cString:= "Base="+Numero2String(nTotalSinIVA)+ " | "+;
               "Impuesto=002"        + " | "+;
               "TipoFactor=Tasa"     + " | "+;
               "TasaOCuota=0.000000" + " | "+;
               "Importe=0.0"
     OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado", cString, "")
  ENDIF

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarStrLiverpool(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cSchema1,cSchema2,cSchema3,cSchema4,cFechaFactura,cDescuento
  LOCAL cTotales,cDecimales,nPosDecimal,cFolio,cSubTotal,cTotal

  // Descuento solo si hay (igual que VirtualXML y FormarCabeceraCFDI).
  cDescuento:= ""
  IF ::oSQLHistorico:descuentos != NIL
     IF ValType(::oSQLHistorico:descuentos)="N"
        IF ::oSQLHistorico:descuentos>0
           cDescuento:= Numero2String(::oSQLHistorico:descuentos,2)
        ENDIF
     ENDIF
  ENDIF
  // SubTotal y Total como VirtualXML: con ISR retenido el total grabado; si no,
  // (sumatoria - descuentos) + iva.
  cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
  IF ::oSQLHistorico:isr_retenido > 0 .OR. ::oSQLHistorico:retener_isr > 0
     cTotal:= Numero2String(::oSQLHistorico:total,2)
  ELSE
     cTotal:= Numero2String((::oSQLHistorico:sumatoria-::oSQLHistorico:descuentos)+::oSQLHistorico:iva,2)
  ENDIF
  cFechaFactura:= SubStr( DToC(::oSQLHistorico:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(::oSQLHistorico:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_factura  ),1,2 )+ "T" + ;
                  ::oSQLHistorico:hora_factura

  cSchema1:= "http://www.sat.gob.mx/cfd/4"
  cSchema2:= "http://www.w3.org/2001/XMLSchema-instance"
  cSchema3:= "http://www.sat.gob.mx/cfd/4 http://www.sat.gob.mx/sitio_internet/cfd/4/cfdv40.xsd "+;
             "http://www.sat.gob.mx/detallista "+;
             "http://www.sat.gob.mx/sitio_internet/cfd/detallista/detallista.xsd"
  cSchema4:= "http://www.sat.gob.mx/detallista"

  cString:= "xmlns:cfdi=" + cSchema1 + " | "+;
            "xmlns:xsi=" + cSchema2 + " | "+;
            "xsi:schemaLocation=" + cSchema3 + " | "+;
            "xmlns:detallista=" + cSchema4 + " | "+;
            "Version=4.0 | "+ ;
            "Folio=" + AllTrim(::oSQLHistorico:folio_factura) +" | "+;
            "Serie=LIV | "+;
            "Fecha=" + cFechaFactura+" | "+;
            "SubTotal="  + cSubTotal + " | "+;
            "Moneda=MXN | " + ;
            "Total=" + cTotal +" | "+;
            "TipoDeComprobante="+ AllTrim(::oSQLHistorico:tipo_comprobante)+" | "+;
            "FormaPago=" + AllTrim(::oSQLHistorico:forma_pago)  +" | "+;
            "MetodoPago=" + AllTrim(::oSQLHistorico:metodo_pago) +" | "+;
            SW_AttrOpcional( "CondicionesDePago", ::oSQLHistorico:condiciones_pago )+;
            "LugarExpedicion="  + AllTrim(::oSQLEmpresas:loc_expedicion) +" | "+;
            "Exportacion=01"
  IF !Empty(cDescuento)
     cString+= " | Descuento=" + cDescuento
  ENDIF

  RETURN cString
  /*
  CFDI40999 - Error no clasificado.: The 'http://www.sat.gob.mx/detallista:ReferenceDate' element is invalid - The value '-  -' is invalid according to its datatype 'http://www.w3.org/2001/XMLSchema:date' - The string '- -' is not a valid Date value.
  */

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION CrearAdendaLiverpool(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL hAdenda,cString,cFechaDeOrden,cFechaRecibo,nFila,cID_LiverPool,cSQLQuery
  LOCAL nTotal,hItem,hAllow,hDesc,hTotAllow

  // Fechas AAAA-MM-DD con DToS: no dependen del SET DATE.
  cFechaDeOrden:= Left( DToS(::oSQLHistorico:fecha_orden), 4 )+"-"+;
                  SubStr( DToS(::oSQLHistorico:fecha_orden), 5, 2 )+"-"+;
                  Right( DToS(::oSQLHistorico:fecha_orden), 2 )
  cFechaRecibo:=  Left( DToS(::oSQLHistorico:fecha_recibo), 4 )+"-"+;
                  SubStr( DToS(::oSQLHistorico:fecha_recibo), 5, 2 )+"-"+;
                  Right( DToS(::oSQLHistorico:fecha_recibo), 2 )

  hNode:= OXML_Nodo(hPtr, "cfdi:Comprobante/cfdi:Complemento", cString, "")

  cString:= "type=SimpleInvoiceType|"+;
            "contentVersion=1.3.1|"+;
            "documentStructureVersion=AMC8.1|"+;
            "documentStatus=ORIGINAL"
  hAdenda:= OXML_Nodo(hNode, "detallista:detallista", cString, "")

  cString:= "detallista:entityType /= INVOICE "
  OXML_Nodo(hAdenda, "detallista:requestForPaymentIdentification", cString, "")

  cString:= "code=ZZZ|detallista:text /= "+ Num2Letras(::oSQLHistorico:total,2)
  OXML_Nodo(hAdenda, "detallista:specialInstruction", cString, "")

  cString:= "type=ON| /="+AllTrim(::oSQLHistorico:numero_orden)
  OXML_Nodo(hAdenda, "detallista:orderIdentification/detallista:referenceIdentification", cString, "")

  cString:= "/=" + cFechaDeOrden
  OXML_Nodo(hAdenda, "detallista:orderIdentification/detallista:ReferenceDate", cString, "")

  cString= "type=ACE"
  OXML_Nodo(hAdenda, "detallista:AdditionalInformation/detallista:referenceIdentification", cString, "")

  cString:= "detallista:referenceIdentification /= "+::oSQLHistorico:numero_recibo+"|"+;
            "detallista:ReferenceDate /= "+ cFechaRecibo
  OXML_Nodo(hAdenda, "detallista:DeliveryNote", cString, "")

  cString:= "detallista:gln /= 7504000107903"
  OXML_Nodo(hAdenda, "detallista:buyer", cString, "")

  cString:= "detallista:text /= 0101"
  OXML_Nodo(hAdenda, "detallista:buyer/detallista:contactInformation/detallista:personOrDepartmentName", cString, "")

  cString:= "detallista:gln /= 0000000146630" // ID Sra Aurora
  OXML_Nodo(hAdenda, "detallista:seller", cString, "")

  cString:= "type=SELLER_ASSIGNED_IDENTIFIER_FOR_A_PARTY| /= 146630"
  OXML_Nodo(hAdenda, "detallista:seller/detallista:alternatePartyIdentification", cString, "")

  cString:= "settlementType=OFF_INVOICE|allowanceChargeType=ALLOWANCE_GLOBAL"
  // Un solo allowanceCharge con sus hijos, como VirtualXML (con "--" salian dos nodos).
  hAllow:= OXML_Nodo(hAdenda, "detallista:allowanceCharge", cString, "")

  OXML_Nodo(hAllow, "detallista:specialServicesType", "", "AJ")

  cString:= "base=INVOICE_VALUE|detallista:percentage /= 0.00"
  OXML_Nodo(hAllow, "detallista:monetaryAmountOrPercentage/detallista:rate", cString, "")

  nFila:= 0
  nTotal:= 0
  ::oSQLDetalleMain:SaveState()
  ::oSQLDetalleMain:GoTop()
  DO WHILE ! ::oSQLDetalleMain:Eof()
     ++nFila
     cString:= "type=SimpleInvoiceLineItemType|number="+AllTrim(Str(nFila))
     hItem:= OXML_Nodo(hAdenda, "detallista:lineItem", cString, "")

     cString:= "detallista:gtin /= 0101010101010" //+AllTrim(::oSQLDetalleMain:id_item)
     OXML_Nodo(hItem, "detallista:tradeItemIdentification", cString, "")

     cString:= "type=SUPPLIER_ASSIGNED| /= 0101010101010" // +AllTrim(::oSQLDetalleMain:id_item)
     OXML_Nodo(hItem, "detallista:alternateTradeItemIdentification", cString, "")

     // Un solo tradeItemDescriptionInformation con longText. El nombre va como texto
     // del nodo (no en cString) para que un | o = en el articulo no lo corte.
     cString:= "language=ES"
     hDesc:= OXML_Nodo(hItem, "detallista:tradeItemDescriptionInformation", cString, "")
     OXML_Nodo(hDesc, "detallista:longText", "", AllTrim(::oSQLDetalleMain:nom_item))

     cString:= "unitOfMeasure=SERV| /= "+AllTrim(Str(::oSQLDetalleMain:cantidad))
     OXML_Nodo(hItem, "detallista:invoicedQuantity", cString, "")

     cString:= "detallista:Amount /= "+ AllTrim(Str(::oSQLDetalleMain:precio,15,2))
     OXML_Nodo(hItem, "detallista:grossPrice", cString, "")

     cString:= "detallista:Amount /= "+AllTrim(Str(::oSQLDetalleMain:precio,15,2))
     OXML_Nodo(hItem, "detallista:netPrice", cString, "")

     cString:= "detallista:Amount /= "+AllTrim(Str(::oSQLDetalleMain:subtotal,15,2))
     OXML_Nodo(hItem, "detallista:totalLineAmount/detallista:grossAmount", cString, "")

     cString:= "detallista:Amount /= "+AllTrim(Str(::oSQLDetalleMain:subtotal,15,2))
     OXML_Nodo(hItem, "detallista:totalLineAmount/detallista:netAmount", cString, "")

     ::oSQLDetalleMain:Skip()
  ENDDO
  ::oSQLDetalleMain:RestoreState(.T.)

  cString:= "detallista:Amount /= "+AllTrim(Str(::oSQLHistorico:total,14,2))
  OXML_Nodo(hAdenda, "detallista:totalAmount", cString, "")

  // Estos datos finales del Complemento no sé de donde salen :-(
  cString:= "allowanceOrChargeType=ALLOWANCE"
  hTotAllow:= OXML_Nodo(hAdenda, "detallista:TotalAllowanceCharge", cString, "")

  OXML_Nodo(hTotAllow, "detallista:specialServicesType", "", "AA")
  OXML_Nodo(hTotAllow, "detallista:Amount", "", "0.00")

  RETURN NIL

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
FUNCTION SetGetDirPDF_OLD( cMes_Anio )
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
         ELSE
            cNameDir_PDF:= cField_PDF
         ENDIF
         lPathPDF:= .T.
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
// Paso D: el SAT no acepta CFDI con fecha de emisión de más de 72 horas.
// Si tiene más de 70 horas pregunta si se actualiza a "ahora" (hora del
// servidor MariaDB, no de la PC) y se timbra. Regresa .F. si NO se debe timbrar.
// - Cambia fecha_factura en facturas_detalle, det_complemento_pagos y
//   facturas_historico (+ hora_factura), como EditarFechaHora de SIA.
// - No toca Periodicidad/Meses/Año de la global (periocidad, numero_mes, numero_anio).
// - No toca dias_credito: el crédito cuenta desde la fecha nueva.
// - Si la factura ya tiene cargo en CxC no cambia nada y no se timbra.
//
// cUUIDSust (por referencia): si es un REP sustituto regresa el UUID del REP
// original, para la relacion 04 del XML; "" en cualquier otro documento.
FUNCTION FechaEmisionAlDia( Self, cUUIDSust )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cAhora, cFechaHora, cHora, nMinutos, dNueva, cHoraNueva, dVieja
  LOCAL cIdEmpresa, cFolio, cSQL, nCargos, lOK

  cUUIDSust:= ""
  IF AllTrim( hb_ValToStr( ::oSQLHistorico:tipo_comprobante ) ) == "P"
     cUUIDSust:= CfdiSustituyeDe( ::oSQLHistorico:id_empresa, ::oSQLHistorico:folio_factura )
     // Sin poder leerlo no se timbra: un sustituto sin la relacion 04 duplicaria
     // el pago ante el SAT.
     IF !HB_ISCHAR( cUUIDSust )
        cUUIDSust:= ""
        Wait_Off()
        AvisoGrande( "No fue posible revisar si el complemento " + AllTrim( ::oSQLHistorico:folio_factura ) + ;
                 " sustituye a otro." + CRLF + "No se timbró; intente de nuevo.", "REP sustituto" )
        RETURN .F.
     ENDIF
  ENDIF

  IF ::oSQLHistorico:uuid != NIL .AND. !Empty( AllTrim( ::oSQLHistorico:uuid ) )
     RETURN .T.
  ENDIF

  dVieja    := ::oSQLHistorico:fecha_factura
  cHora     := IIF( HB_ISCHAR( ::oSQLHistorico:hora_factura ) .AND. !Empty( ::oSQLHistorico:hora_factura ), ;
                    AllTrim( ::oSQLHistorico:hora_factura ), "00:00:00" )
  cIdEmpresa:= ::oSQLHistorico:id_empresa
  cFolio    := ::oSQLHistorico:folio_factura

  // Una sola lectura de la hora del servidor: se usa para medir y para grabar.
  cAhora:= AppData:oMySQLMain:QueryValue( "SELECT DATE_FORMAT( NOW(), '%Y-%m-%d %H:%i:%s' )" )
  IF !HB_ISCHAR( cAhora ) .OR. Len( cAhora ) < 19
     Wait_Off()
     AvisoGrande( "No fue posible leer la fecha y hora del servidor." + CRLF + ;
              "No se timbró la factura.", "Fecha de emisión" )
     RETURN .F.
  ENDIF
  cFechaHora:= Transform( DToS( dVieja ), "@R 9999-99-99" ) + " " + cHora
  cSQL:= AppData:oMySQLMain:BuildSQLSt( "SELECT TIMESTAMPDIFF( MINUTE, ?, ? )", cFechaHora, cAhora )
  nMinutos:= AppData:oMySQLMain:QueryValue( cSQL )
  IF !HB_ISNUMERIC( nMinutos )
     nMinutos:= Val( hb_ValToStr( nMinutos ) )
  ENDIF
  IF nMinutos <= 70 * 60
     RETURN .T.
  ENDIF

  Wait_Off()

  // Por seguridad: si ya hay cargo en CxC no se cambia la fecha.
  cSQL:= AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT COUNT(*) FROM mov_clientes_detalle WHERE id_empresa=? AND folio_factura=? " + ;
            "AND tipo_movimiento='CARGO' AND origen='FACTURA'", cIdEmpresa, cFolio )
  nCargos:= AppData:oMySQLMain:QueryValue( cSQL )
  IF !HB_ISNUMERIC( nCargos )
     nCargos:= Val( hb_ValToStr( nCargos ) )
  ENDIF
  IF nCargos > 0
     AvisoGrande( "La fecha de emisión (" + DToC( dVieja ) + " " + cHora + ") tiene más de 70 horas," + CRLF + ;
              "pero la factura " + AllTrim( cFolio ) + " ya tiene un cargo en Cuentas por Cobrar." + CRLF + CRLF + ;
              "No se cambió la fecha y no se timbró. Revise el cargo antes de continuar.", ;
              "Fecha de emisión" )
     RETURN .F.
  ENDIF

  IF !PreguntaGrande( "La fecha de emisión es " + DToC( dVieja ) + " " + cHora + ;
                " (" + hb_NToS( Int( nMinutos / 60 ) ) + " horas)." + CRLF + ;
                "El SAT no acepta más de 72 horas." + CRLF + CRLF + ;
                "¿Actualizar la fecha de emisión a ahora (" + ;
                SubStr( cAhora, 9, 2 ) + "/" + SubStr( cAhora, 6, 2 ) + "/" + Left( cAhora, 4 ) + " " + Right( cAhora, 8 ) + ;
                ") y timbrar?", "Fecha de emisión" )
     RETURN .F.
  ENDIF

  dNueva    := SToD( StrTran( Left( cAhora, 10 ), "-", "" ) )
  cHoraNueva:= Right( cAhora, 8 )

  IF !AppData:oMySQLMain:BeginTrans()
     AvisoGrande( "No fue posible iniciar la transacción. No se timbró la factura.", "Fecha de emisión" )
     RETURN .F.
  ENDIF
  lOK:= .T.

  cSQL:= AppData:oMySQLMain:BuildSQLSt( ;
            "UPDATE facturas_detalle SET fecha_factura=? WHERE id_empresa=? AND folio_factura=? AND fecha_factura=?", ;
            dNueva, cIdEmpresa, cFolio, dVieja )
  lOK:= AppData:oMySQLMain:Execute( cSQL )

  IF lOK
     cSQL:= AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE det_complemento_pagos SET fecha_factura=? WHERE id_empresa=? AND folio_factura=? AND fecha_factura=?", ;
               dNueva, cIdEmpresa, cFolio, dVieja )
     lOK:= AppData:oMySQLMain:Execute( cSQL )
  ENDIF

  IF lOK
     cSQL:= AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE facturas_historico SET fecha_factura=?, hora_factura=? " + ;
               "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? AND (uuid IS NULL OR uuid='')", ;
               dNueva, cHoraNueva, cIdEmpresa, cFolio, dVieja )
     lOK:= AppData:oMySQLMain:Execute( cSQL ) .AND. AppData:oMySQLMain:nAffectedRows == 1
  ENDIF

  IF !lOK
     AppData:oMySQLMain:RollBackTrans()
     AvisoGrande( "No fue posible actualizar la fecha de emisión de la factura " + AllTrim( cFolio ) + "." + CRLF + ;
              "No se hizo ningún cambio y no se timbró.", "Fecha de emisión" )
     RETURN .F.
  ENDIF
  AppData:oMySQLMain:CommitTrans()

  // Solo el registro actual: el browse puede filtrar un rango que no incluye hoy.
  ::oSQLHistorico:RefreshCurrent()
  IF ::oSQLHistorico:fecha_factura != dNueva .OR. AllTrim( hb_ValToStr( ::oSQLHistorico:hora_factura ) ) != cHoraNueva
     AvisoGrande( "La fecha de emisión de la factura " + AllTrim( cFolio ) + " ya se actualizó a " + ;
              DToC( dNueva ) + " " + cHoraNueva + "," + CRLF + ;
              "pero no fue posible recargarla en pantalla. No se timbró." + CRLF + CRLF + ;
              "Actualice la lista (con la fecha de hoy en la barra) y vuelva a timbrar.", "Fecha de emisión" )
     RETURN .F.
  ENDIF

  IF !TimbrarSilencioso()
     Wait_On( "Timbrando Factura.. Por Favor Espere.." )
  ENDIF
  RETURN .T.

/*-----------------------------------------------------------------------------------------------*/
// Guarda el XML timbrado en <cTabla>.xml_pac tal cual (bytes UTF-8 del PAC).
// Va en hexadecimal (UNHEX) para que no se conviertan acentos ni comillas, y
// se verifica leyendo el largo de vuelta. Si falla solo avisa: el CFDI ya está
// timbrado y el XML sigue en su archivo. lSilencio=.T.: sin aviso (al imprimir).
FUNCTION GuardarXmlPac( cTabla, cFolio, cIdEmpresa, cXml, lSilencio )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cSQL, nLargo, lOK:= .F.

  IF !HB_ISCHAR( cXml )
     cXml:= ""
  ENDIF
  DO WHILE Len( cXml ) > 0 .AND. Right( cXml, 1 ) == Chr( 26 )
     cXml:= Left( cXml, Len( cXml ) - 1 )
  ENDDO

  IF Len( cXml ) > 0
     cSQL:= AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE " + cTabla + " SET xml_pac=UNHEX('" + hb_StrToHex( cXml ) + "') " + ;
               "WHERE folio_factura=? AND id_empresa=?", cFolio, cIdEmpresa )
     IF AppData:oMySQLMain:Execute( cSQL )
        cSQL:= AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT LENGTH(xml_pac) FROM " + cTabla + " WHERE folio_factura=? AND id_empresa=? LIMIT 1", ;
                  cFolio, cIdEmpresa )
        nLargo:= AppData:oMySQLMain:QueryValue( cSQL )
        IF !HB_ISNUMERIC( nLargo )
           nLargo:= Val( hb_ValToStr( nLargo ) )
        ENDIF
        lOK:= ( nLargo == Len( cXml ) )
     ENDIF
  ENDIF

  IF !lOK .AND. lSilencio != .T.
     Wait_Off()
     AvisoGrande( "El CFDI " + AllTrim( hb_ValToStr( cFolio ) ) + " SÍ quedó timbrado y su XML está en el archivo," + CRLF + ;
              "pero no se pudo guardar la copia del XML en la base de datos (xml_pac)." + CRLF + CRLF + ;
              "NO vuelva a timbrarlo.", "XML en base de datos" )
  ENDIF
  RETURN lOK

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
FUNCTION HexToString( cHex )
LOCAL cResult := ""
   LOCAL nI, cPar, cHigh, cLow, nVal
   LOCAL cHexChars := "0123456789ABCDEF"

   // Asegura que todo esté en mayúsculas y sin espacios
   cHex := Upper( AllTrim( cHex ) )

   // Procesa la cadena de dos en dos caracteres
   FOR nI := 1 TO Len( cHex ) STEP 2
      cPar := SubStr( cHex, nI, 2 )

      // Separa el par en el primer y segundo dígito hexadecimal
      cHigh := SubStr( cPar, 1, 1 )
      cLow  := SubStr( cPar, 2, 1 )

      // Convierte cada dígito a su valor numérico real (0-15) usando su posición
      // Multiplica el primer dígito por 16 y le suma el segundo dígito
      nVal := ( At( cHigh, cHexChars ) - 1 ) * 16 + ( At( cLow, cHexChars ) - 1 )

      // Convierte el valor final a su carácter ASCII correspondiente
      cResult += Chr( nVal )
   NEXT

RETURN cResult


/* Escritura binaria exacta: no agrega EOF DOS (Chr(26)). */
STATIC FUNCTION OreganoGuardarBinario( cArchivo, cContenido )
   LOCAL nHandle, nEscritos, nErrorCierre

   IF !HB_ISCHAR( cArchivo ) .OR. Empty( cArchivo ) .OR. ;
      !HB_ISCHAR( cContenido )
      RETURN .F.
   ENDIF

   nHandle := FCreate( cArchivo, FC_NORMAL )
   IF nHandle < 0
      RETURN .F.
   ENDIF

   nEscritos := FWrite( nHandle, cContenido, Len( cContenido ) )
   nErrorCierre := FClose( nHandle )

   RETURN nEscritos == Len( cContenido ) .AND. nErrorCierre

/*-----------------------------------------------------------------------------------------------*/
// Como MsgMemo(), pero en una ventana grande y redimensionable para leer la respuesta de SW.
STATIC FUNCTION MsgMemoGrande( cTexto, cTitulo, oParent )
  LOCAL oForm, oPanel, oBtn, oMemo

  // SW responde en UTF-8: pasarlo al codepage del programa para ver bien acentos.
  // Si el texto ya viene en ANSI no es UTF-8 valido y se deja igual.
  IF HB_ISCHAR( cTexto ) .AND. hb_StrIsUTF8( cTexto )
     // hb_UTF8ToStr entrega OEM (codepage del HVM); hb_OEMToANSI lo pasa a Windows.
     cTexto:= hb_OEMToANSI( hb_UTF8ToStr( cTexto ) )
  ENDIF
  IF !HB_ISOBJECT( oParent )
     oParent:= Application:oMainForm
  ENDIF
  WITH OBJECT oForm:= TForm():New( oParent )
     :SetClientSize( 900, 520 )
     :cText:= IF( HB_ISCHAR( cTitulo ), cTitulo, "Mensaje" )
     :lCentered:= .T.
     :Create()
  END
  WITH OBJECT oPanel:= TPanel():New( oForm )
     :SetBounds( 0, 470, 900, 50 )
     :nAlign:= alBOTTOM
     :Create()
  END
  WITH OBJECT oBtn:= TButton():New( oPanel )
     :SetBounds( 390, 8, 120, 34 )
     :cText:= "Aceptar"
     :lDefault:= .T.
     :nModalResult:= mrOK
     :Create()
  END
  WITH OBJECT oMemo:= TMemo():New( oForm )
     :SetBounds( 0, 0, 900, 470 )
     :nAlign:= alCLIENT
     :nAlignMarginLeft:= 8
     :nAlignMarginTop:= 8
     :nAlignMarginRight:= 8
     :lParentFont:= .F.
     :oFont:= TFont():Create( "Consolas", 11, 0, 400 )
     :lReadOnly:= .T.
     :Value:= IF( HB_ISCHAR( cTexto ), cTexto, "" )
     :Create()
  END
  oForm:ShowModal()
  oForm:End()

  RETURN NIL
