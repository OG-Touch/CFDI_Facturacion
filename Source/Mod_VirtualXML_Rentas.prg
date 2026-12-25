/*
 * Proyecto: CFDI_OREGANO
 * Fichero: Mod_VXml_Rentas.prg
 * Descripción:
 * Autor:
 * Fecha: 19/05/2025
 */

#include "Xailer.ch"

STATIC  hPtrXML

/*-----------------------------------------------------------------------------------------------*/
FUNCTION VXml_Budget( Self AS CLASS TFormFacturasBudget, nRecord )
  LOCAL cMes_Anio,cDirXML,cDirPDF,cDirTMP,cFileQR,cFileTMP,cFileXML,cSerie,cDescuento,cSubTotal,cTotal,cCuentaDePago
  LOCAL cCondicionesPago,cFechaFactura,cSerieFactura,cUserXML_PAC,nPos,cRFC,cNombre,cUserDEMO,cFormaPago
  LOCAL cMetodoPago,cCondicionPago,cTipoComprobante,cLugarExpedicion,cFolioFactura,cXMLSellado,cConcepto,nTotalIva
  LOCAL cNoIdentificacion,cObjetoIMP,cClaveProdServ,cCantidad,cClaveUnidad,cUnidad,cDescripcion,cValorUnitario,cImporte
  LOCAL nImporteConcepto,nTasaIVA,nPosDecimal,cImpuesto,cBase,cTasaOCuota,cTipoFactor,nTotalRetenido,nMinimo,nImpuesto
  LOCAL nIsrRet,nIvaRet,cMsgError,nSellado,aCFDI,cString


  Wait_On( "Preparando y Creando archivo XML..")

  cMes_Anio:= Upper( CMonth( ::oSQLFacturas:fecha_factura) ) + "_" + ;
              StrZero( YEAR( ::oSQLFacturas:fecha_factura), 4 )

  cDirXML:= SetGetDirXML( cMes_Anio )
  cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
  cDirTMP:= SetGetDirTMP( cMes_Anio )

  cFechaFactura:= SubStr( DToC(::oSQLFacturas:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(::oSQLFacturas:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLFacturas:fecha_factura  ),1,2 )+ "T" + ;
                  ::oSQLFacturas:hora_factura
  IF !EMPTY(::oSQLEmpresas:serie_factura) .AND. ::oSQLEmpresas:serie_factura!=NIL
      cSerieFactura:= AllTrim(::oSQLEmpresas:serie_factura)
  ELSE
      cSerieFactura:= ""
  ENDIF
  cFileQR:= cDirXML + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLFacturas:folio_factura) + ".BMP"

  cFileXML:= cDirXML + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLFacturas:folio_factura) + ".XML"

  cFileTMP:= cDirTMP + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLFacturas:folio_factura) + ".LOG"

  cXMLSellado:= cDirTMP + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLFacturas:folio_factura) + "_SEAL.XML"

  IF ::oSQLFacturas:cuenta_pago != NIL
     cCuentaDePago:= ::oSQLFacturas:cuenta_pago
  ELSE
     cCuentaDePago:= "No aplica"
  ENDIF
  cDescuento:= "0.00"

  IF ::oSQLFacturas:descuentos != NIL
     IF ValType(::oSQLFacturas:descuentos)="N"
        IF ::oSQLFacturas:descuentos>0
           cDescuento:= AllTrim(Str(::oSQLFacturas:descuentos,13))
        ENDIF
     ENDIF
  ENDIF

  cCondicionesPago:= ""
  IF ::oSQLFacturas:condiciones_pago != NIL
     cCondicionesPago:= ::oSQLFacturas:condiciones_pago
  ENDIF

  cSubTotal:= Numero2String(::oSQLFacturas:sumatoria,2)
  cTotal   := Numero2String((::oSQLFacturas:sumatoria-::oSQLFacturas:descuentos)+::oSQLFacturas:iva,2)

  cFechaFactura:= SubStr( DToC(::oSQLFacturas:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(::oSQLFacturas:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLFacturas:fecha_factura  ),1,2 )+ "T" + ;
                  ::oSQLFacturas:hora_factura

  hPtrXML:= VXml_New("4.0")

  VXml_SetLogFile(hPtrXML,cFileTMP)

  cUserXML_PAC:= AllTrim(::oSQLEmpresas:proveedor_pac)
  nPos:= At("@", cUserXML_PAC )
  // Primero el ambiente (despues de la @) y luego el usuario
  cUserDEMO:= IF( nPos > 0, SubStr( cUserXML_PAC, nPos+1 ), "" )
  cUserDEMO:= AmbienteVirtualXML( cUserDEMO ) // VirtualXML solo acepta "demo" o "produccion"
  cUserXML_PAC:= IF( nPos > 0, Left( cUserXML_PAC, nPos-1 ), cUserXML_PAC )

  VXml_SetUserInfo(hPtrXML,cUserXML_PAC,cUserDEMO)

  IF ::oSQLEmpresas:FieldExist("RFC")
     cRFC:= AllTrim(::oSQLEmpresas:RFC)
  ELSE
     cRFC:= AllTrim(::oSQLEmpresas:NIF)
  ENDIF
  cNombre:= AllTrim(::oSQLEmpresas:nombre)

   /* datos del emisor */
  VXml_SetEmisorInfo_cfdi40(hPtrXML,cRFC,cNombre,AllTrim(::oSQLEmpresas:regimen_fiscal),"")

  VXml_SetReceptorInfo_cfdi40(hPtrXML,;
                        AllTrim(::oSQLFacturas:rfc_cliente),;
                        AllTrim(::oSQLFacturas:nom_cliente),"","",;
                        AllTrim(::oSQLFacturas:uso_cfdi),;
                        ::oSQLFacturas:codpos_cliente,;
                        ::oSQLFacturas:regimen_receptor)

  // FormarXMLBasico(Self)
  IF ::oSQLFacturas:isr_retenido > 0 .OR. ::oSQLFacturas:retener_isr > 0
     cSubTotal:= Numero2String(::oSQLFacturas:sumatoria,2)
     cTotal   := Numero2String(::oSQLFacturas:total,2)
  ELSE
     cSubTotal:= Numero2String(::oSQLFacturas:sumatoria,2)
     cTotal:= Numero2String(::oSQLFacturas:sumatoria+::oSQLFacturas:iva,2)
  ENDIF

  cSerie          := ''
  cFolioFactura   := AllTrim(::oSQLFacturas:folio_factura)
  cFormaPago      := AllTrim(::oSQLFacturas:forma_pago)
  cMetodoPago     := AllTrim(::oSQLFacturas:metodo_pago)
  cCondicionPago  := AllTrim(::oSQLFacturas:condiciones_pago)
  cTipoComprobante:= AllTrim(::oSQLFacturas:tipo_comprobante)
  cLugarExpedicion:= AllTrim(::oSQLEmpresas:loc_expedicion)

  VXml_SetComprobanteInfo_cfdi40(hPtrXML,;
                                       cSerie,cFolioFactura,cFechaFactura,;
                                       cFormaPago,cCondicionPago,;
                                       cSubTotal,,"MXN","1",cTotal,;
                                       cTipoComprobante,cMetodoPago,cLugarExpedicion,"","01")

  IF ::oSQLFacturas:FieldExist("concepto_arrendamiento")
     cConcepto:= ::oSQLFacturas:concepto_arrendamiento
  ELSE
     cConcepto:= ::oSQLFacturas:notas
  ENDIF
  cImporte         := cTotal
  cNoIdentificacion:= "RH-01"
  cObjetoIMP       := '02'
  cDescuento       := ""
  cClaveProdServ   := AllTrim(::oSQLFacturas:clave_sat)
  cCantidad        := "1"
  cClaveUnidad     := AllTrim(::oSQLFacturas:unidad_sat)
  cUnidad          := "NO APLICA"
  cDescripcion     := AllTrim(::oSQLFacturas:concepto_arrendamiento )
  cValorUnitario   := AllTrim(Str(::oSQLFacturas:sumatoria,15,2))
  nImporteConcepto := AllTrim(Str(::oSQLFacturas:sumatoria,15,2))

  VXml_AddConcepto_cfdi40(hPtrXML,cClaveProdServ,cNoIdentificacion,cCantidad,;
                                cClaveUnidad,cUnidad,cDescripcion,cValorUnitario,;
                                nImporteConcepto,,cObjetoIMP)

  IF ::oSQLFacturas:cuenta_predial!=NIL
     IF !Empty(AllTrim(::oSQLFacturas:cuenta_predial))
        VXml_AddConceptoCuentaPredial_cfdi40(hPtrXML, AllTrim(::oSQLFacturas:cuenta_predial) )
     ENDIF
  ENDIF
  nTotalIva:= 0
  IF ::oSQLFacturas:iva > 0
     nTotalIva:= ::oSQLFacturas:iva
     nTasaIVA:= 0
     IF ::oSQLFacturas:iva_porciento>1
        nTasaIVA:= ::oSQLFacturas:iva_porciento/100
     ELSE
        IF ::oSQLFacturas:iva_porciento!=NIL
           nTasaIVA:= ::oSQLFacturas:iva_porciento
        ENDIF
     ENDIF

     cSubTotal:= AllTrim(Str(::oSQLFacturas:iva),15,2)
     nPosDecimal:= At( ".",cSubTotal)
     cSubTotal:= SubStr(cSubTotal,1,nPosDecimal)+SubStr(cSubTotal,nPosDecimal+1,2)

     cBase        := AllTrim(Str(::oSQLFacturas:sumatoria,15,2))
     cImpuesto    :="002"
     cTipoFactor  :="Tasa"
     cTasaOCuota  := Numero2String(nTasaIVA,6)
     cImporte     := cSubTotal

     VXml_AddConceptoTraslado_cfdi40(hPtrXML,cBase,cImpuesto,cTipoFactor,cTasaOCuota,cImporte)  // impuestos del concepto

  ENDIF
  nTotalRetenido:= 0
  nIsrRet:= 0
  nIvaRet:= 0

  IF ::oSQLFacturas:retener_isr>0
     nMinimo  := ::oSQLFacturas:sumatoria-0.005
     nImpuesto:= ::oSQLFacturas:isr_retenido/100
     nIsrRet:= nMinimo * nImpuesto
     nTotalRetenido:= nIsrRet

     cBase      := AllTrim(Str(::oSQLFacturas:sumatoria,15,2))
     cImpuesto  :="001"
     cTipoFactor:="Tasa"
     cTasaOCuota:= AllTrim(Transform(nImpuesto,"9.9999"))
     cImporte   := AllTrim(Str(nIsrRet,15,2))

     VXml_AddConceptoRetencion_cfdi40(hPtrXML,cBase,cImpuesto,"Tasa",cTasaOCuota,cImporte)

  ENDIF

  IF ::oSQLFacturas:retener_iva>0
     nMinimo  := ::oSQLFacturas:sumatoria-0.005
     nImpuesto:= ::oSQLFacturas:iva_retenido/100

     cBase      := AllTrim(Str(::oSQLFacturas:sumatoria,15,2))
     cImpuesto  :="002"
     cTipoFactor:="Tasa"
     cTasaOCuota:= AllTrim(Transform(nImpuesto,"9.9999"))
     cImporte   := AllTrim(Str(::oSQLFacturas:retener_iva,15,2))

     nIvaRet:= nMinimo * nImpuesto

     nTotalRetenido+= nIvaRet

     VXml_AddConceptoRetencion_cfdi40(hPtrXML,cBase,cImpuesto,"Tasa",cTasaOCuota,cImporte)

 ENDIF

  IF ::oSQLFacturas:retener_iva > 0
     IF ::oSQLFacturas:retener_isr>0
        VXml_SetImpuestosInfo_cfdi40(hPtrXML,;
                                           Numero2String(::oSQLFacturas:iva),;
                                           Numero2String(nTotalRetenido) )

        VXml_AddTraslado_cfdi40(hPtrXML,"002","Tasa","0.160000", ;
                                      Numero2String(::oSQLFacturas:iva), ;
                                      Numero2String(::oSQLFacturas:sumatoria) )

        VXml_AddRetencion_cfdi40(hPtrXML,"001",Numero2String(nIsrRet) )
        VXml_AddRetencion_cfdi40(hPtrXML,"002",Numero2String(nIvaRet) )

     ELSE
        VXml_SetImpuestosInfo_cfdi40(hPtrXML,Numero2String(::oSQLFacturas:iva),"")
        VXml_AddTraslado_cfdi40(hPtrXML,"002","Tasa","0.160000", ;
                                      Numero2String(::oSQLFacturas:iva), ;
                                      Numero2String(nIvaRet) )
     ENDIF
  ELSE
     IF nIsrRet > 0
        VXml_SetImpuestosInfo_cfdi40(hPtrXML,"",Numero2String(nIsrRet))
        VXml_AddRetencion_cfdi40(hPtrXML,"001",Numero2String(nIsrRet) )
     ELSE
        VXml_SetImpuestosInfo_cfdi40(hPtrXML,Numero2String(::oSQLFacturas:iva),"")

        VXml_AddTraslado_cfdi40(hPtrXML,"002","Tasa","0.160000", ;
                                      Numero2String(::oSQLFacturas:iva), ;
                                      Numero2String(::oSQLFacturas:sumatoria) )
     ENDIF
  ENDIF

  Wait_On( "Timbrando CFDI 4.0 con el VIRTUAL XML PAC...")

  nSellado:= VXml_ProcesaDocumento(hPtrXML, ;
             AllTrim( ::oSQLEmpresas:file_cer), ;
             AllTrim( ::oSQLEmpresas:file_key),;
             AllTrim( ::oSQLEmpresas:password_cer), ;
             cFileXML)

  Wait_Off()
  AppData:cErrorTimbrar:= ""
  IF nSellado != 0
     cMsgError:= VXml_GetValue(hPtrXML,2)
     MsgMemo(cMsgError, "ERROR! de Timbrado <Timbrar_CFDI>", .F.)
     AppData:cErrorTimbrar:= cMsgError
     RETURN .F.
  ELSE

     aCFDI:= {"","","","","","","",""}
     aCFDI[ 1]:= VXml_GetValue(hPtrXML,3)  // Numero de CSD ( certificado de sello digital )  3
     aCFDI[ 2]:= VXml_GetValue(hPtrXML,4)  // Sello digital del comprobante ( emisor )        4
     aCFDI[ 3]:= VXml_GetValue(hPtrXML,5)  // Cadena original del comrpobante                 5
     aCFDI[ 4]:= VXml_GetValue(hPtrXML,6)  // Numero del CSD del SAT                          6
     aCFDI[ 5]:= VXml_GetValue(hPtrXML,7)  // Sello del timbre fiscal                         7
     aCFDI[ 6]:= VXml_GetValue(hPtrXML,8)  // Cadena del timbre fiscal                        8
     aCFDI[ 7]:= VXml_GetValue(hPtrXML,9)  // Folio fiscal o UUID                             9
     aCFDI[ 8]:= VXml_GetValue(hPtrXML,10) // Fecha de timbrado                               10

     TEXT INTO cString
       UPDATE facturas_budget SET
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
                 ::oSQLFacturas:folio_factura,;
                 AppData:cIDCompany )

     AppData:oMySQLMain:Execute(cString)
     // Copia del XML timbrado en la BD (bytes del PAC, verificada por largo).
     GuardarXmlPac( "facturas_budget", ::oSQLFacturas:folio_factura, AppData:cIDCompany, hb_MemoRead( cFileXML ) )

     MsgBoxOG( "CFDI 4.0 VIRTUAL-XML PAC", ; // cTexto
               "Folio Interno:       "+ ::oSQLFacturas:folio_factura+CRLF+;  // cMessage
               "UUID Fiscal..: "+ aCFDI[1] + CRLF+;
               "Fecha-Hora...: " + aCFDI[3],;
               "Factura <TIMBRADA> Exitosamente!",,,.T.)
  ENDIF
  Wait_Off()
  VXml_Free(hPtrXML)
  VXml_Free(nSellado)
  RETURN .T.


/*-----------------------------------------------------------------------------------------------*/
FUNCTION VXml_Pagos_Budget( Self AS CLASS TFormFacturasBudget, nRecord )
  LOCAL cMes_Anio,cSerieFactura,cFechaFactura,cString,cNombre,cRFC,nSellado,cPAC,cRuta
  LOCAL cFileQR,cFileXML,cFilePDF,cFileTMP,cDirTMP,cDirXML,cDirPDF,cXMLSellado,hXML,hDR
  LOCAL cCuentaDePago,cDescuento,cCondicionesPago,lSeTimbro,aCFDI,cErrorTimbrado,nHandle
  LOCAL lValidarXML,nTotalCargos,nTotalAbonos,nTotalSaldos,nParcialidad,cAbonos,cFileTest,cFolioInterno
  LOCAL cSubTotal,cTotal,x,cUserXML_PAC,cUserDemo,nPos,cMsgError,oSQLComplePagos
  LOCAL cFolioFactura,cTipoComprobante,cLugarExpedicion,cSerie

  Wait_On( "Preparando y Creando archivo XML..")
  WITH OBJECT oSQLComplePagos:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END WITH

  WITH OBJECT oSQLComplePagos
       :oDataSource:= AppData:oMySQLMain
       :cSelect:= "SELECT * FROM det_complemento_pagos WHERE "+;
                  "folio_factura='"+ ::oSQLFacturas:folio_factura+"' AND "+;
                  "fecha_factura='"+DToS(::oSQLFacturas:fecha_factura)+"' AND "+;
                  "id_empresa='"+::oSQLFacturas:id_empresa+"'"
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
          RETURN .F.
       ENDIF
  END WITH
  oSQLComplePagos:GoTop()
  IF nRecord != NIL
     IF nRecord>0
        // ::oSQLFacturas:GoTo(nRecord)
     ENDIF
  ENDIF

  cMes_Anio:= Upper( CMonth( ::oSQLFacturas:fecha_factura) ) + "_" + ;
             StrZero( YEAR( ::oSQLFacturas:fecha_factura), 4 )

  cDirXML:= SetGetDirXML( cMes_Anio )
  cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
  cDirTMP:= SetGetDirTMP( cMes_Anio )

  cSerieFactura:= "" // IF( ::oSQLFacturas:serie != NIL, AllTrim( ::oSQLFacturas:serie ), "" )
  cFechaFactura:= SubStr( DToC(::oSQLFacturas:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(::oSQLFacturas:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLFacturas:fecha_factura  ),1,2 )+ "T" + ;
                  ::oSQLFacturas:hora_factura

  cFileQR:= cDirXML + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLFacturas:folio_factura) + ".BMP"

  cFileXML:= cDirXML + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLFacturas:folio_factura) + ".XML"

  cFileTMP:= cDirTMP + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLFacturas:folio_factura) + ".LOG"

  cXMLSellado:= cDirTMP + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(::oSQLFacturas:folio_factura) + "_SEAL.XML"

  IF ::oSQLFacturas:CUENTA_PAGO != NIL
     cCuentaDePago:= ::oSQLFacturas:CUENTA_PAGO
  ELSE
     cCuentaDePago:= "No aplica"
  ENDIF

  cDescuento:= "0.00"

  IF ::oSQLFacturas:DESCUENTOS != NIL
     IF ValType(::oSQLFacturas:DESCUENTOS)="N"
        IF ::oSQLFacturas:DESCUENTOS>0
           cDescuento:= AllTrim(Str(::oSQLFacturas:DESCUENTOS,13))
        ENDIF
     ENDIF
  ENDIF

  cCondicionesPago:= ""
  IF ::oSQLFacturas:condiciones_pago != NIL
     cCondicionesPago:= ::oSQLFacturas:condiciones_pago
  ENDIF

  cSubTotal:= Numero2String(::oSQLFacturas:sumatoria,2)
  cTotal   := Numero2String((::oSQLFacturas:sumatoria-::oSQLFacturas:descuentos)+::oSQLFacturas:iva,2)

  cFechaFactura:= SubStr( DToC(::oSQLFacturas:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(::oSQLFacturas:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLFacturas:fecha_factura  ),1,2 )+ "T" + ;
                  ::oSQLFacturas:hora_factura

  IF ::oSQLFacturas:tipo_comprobante!='P'
     IF ::oSQLFacturas:forma_pago==NIL
        MsgBoxOG( "CFDI Incorrecto!","Verifique la forma de pago de la factura", "FORMA DE PAGO INCORRECTO" )
        RETURN .F.
     ENDIF
  ENDIF
  IF ::oSQLFacturas:tipo_comprobante!='P'
     IF ::oSQLFacturas:metodo_pago==NIL
        MsgBoxOG( "CFDI Incorrecto!","Verifique el método de pago de la factura", "METODO DE PAGO INCORRECTO" )
        RETURN .F.
     ENDIF
  ENDIF
  IF ::oSQLEmpresas:loc_expedicion==NIL
     MsgBoxOG( "CFDI Incorrecto!","Verifique el lugar de expedición del Emisor", "LUGAR DE EXEPEDICION INCORRECTO" )
     RETURN .F.
  ENDIF

  hPtrXML:= VXml_New("4.0")

  VXml_SetLogFile(hPtrXML,cFileTMP)

  /* credenciales de timbrado */
  // VXml_SetVirtualPACInfo(hPtrXML,::oSQLEmpresas:proveedor_pac,"produccion")
  // OreganoSoft_PAC@produccion

  cUserXML_PAC:= AllTrim(::oSQLEmpresas:proveedor_pac)
  nPos:= At("@", cUserXML_PAC )
  // Primero el ambiente (despues de la @) y luego el usuario
  cUserDemo:= IF( nPos > 0, SubStr( cUserXML_PAC, nPos+1 ), "" )
  cUserDemo:= AmbienteVirtualXML( cUserDemo ) // VirtualXML solo acepta "demo" o "produccion"
  cUserXML_PAC:= IF( nPos > 0, Left( cUserXML_PAC, nPos-1 ), cUserXML_PAC )

  VXml_SetUserInfo(hPtrXML,cUserXML_PAC,cUserDemo)

  IF ::oSQLEmpresas:FieldExist("RFC")
     cRFC:= AllTrim(::oSQLEmpresas:RFC)
  ELSE
     cRFC:= AllTrim(::oSQLEmpresas:NIF)
  ENDIF
  cNombre:= AllTrim(::oSQLEmpresas:nombre)

   /* datos del emisor */
  VXml_SetEmisorInfo_cfdi40(hPtrXML,cRFC,cNombre,AllTrim(::oSQLEmpresas:regimen_fiscal),"")

  VXml_SetReceptorInfo_cfdi40(hPtrXML,;
                                    AllTrim(::oSQLFacturas:rfc_cliente),;
                                    AllTrim(::oSQLFacturas:nom_cliente),"","",;
                                    AllTrim(::oSQLFacturas:uso_cfdi),;
                                    ::oSQLFacturas:codpos_cliente,;
                                    ::oSQLFacturas:regimen_receptor)

   cFolioFactura   := AllTrim(::oSQLFacturas:folio_factura)
   cTipoComprobante:= "P"
   cLugarExpedicion:= AllTrim(::oSQLEmpresas:loc_expedicion)
   cDescuento      := ""
   cSubTotal       := AllTrim(Str(::oSQLFacturas:sumatoria,15,2))
   cSerie:= ""

   IF !Empty(::oSQLEmpresas:serie_factura)
      cSerie:= AllTrim(::oSQLEmpresas:serie_factura)
   ENDIF
   VXml_SetComprobanteInfo_cfdi40(hPtrXML,;
                              cSerie,; // Serie,
                              cFolioFactura,; // Folio,
                              cFechaFactura,; // Fecha,
                              "",;            // FormaDePago,
                              "",;            // CondicionesDePago,
                              "0",;           // SubTotal,
                              "",;            // Descuento,
                              "XXX",;         // Moneda,
                              "",;            // TipoCambio,
                              "0",;           // Total,
                              "P",;           // TipoDeComprobante,
                              "",;            // MetodoDePago,
                              cLugarExpedicion,; // LugarExpedicion,
                              "",;            // Confirmacion,
                              "01" )          // Exportacion

  VXml_AddConcepto_cfdi40(hPtrXML,"84111506","","1","ACT","","Pago","0","0","","01")

  CrearConceptosDePagos(Self)

  Wait_On( "Timbrando CFDI 4.0 con el VIRTUAL XML PAC...")

  nSellado:= VXml_ProcesaDocumento(hPtrXML, ;
             AllTrim( ::oSQLEmpresas:file_cer), ;
             AllTrim( ::oSQLEmpresas:file_key),;
             AllTrim( ::oSQLEmpresas:password_cer), ;
             cFileXML)

  Wait_Off()
  AppData:cErrorTimbrar:= ""
  IF nSellado != 0
     cMsgError:= VXml_GetValue(hPtrXML,2)
     MsgMemo(cMsgError, "ERROR! de Timbrado <Timbrar_CFDI>", .F.)
     AppData:cErrorTimbrar:= cMsgError
     RETURN .F.
  ELSE
     /*
     VXml_GET_CSDNUMBER Numero de CSD ( certificado de sello digital )  3
     VXml_GET_SELLO Sello digital del comprobante ( emisor )            4
     VXml_GET_CADENA Cadena original del comrpobante                    5
     VXml_GET_SATCSDNUMBER Numero del CSD del SAT                       6
     VXml_GET_SATSELLO Sello del timbre fiscal                          7
     VXml_GET_SATCADENA Cadena del timbre fiscal                        8
     VXml_GET_SATUUID folio fiscal o UUID                               9
     VXml_GET_SATFECHA Fecha de timbrado                               10
     */

     aCFDI:= {"","","","","","","",""}
     aCFDI[ 1]:= VXml_GetValue(hPtrXML,3)  // Numero de CSD ( certificado de sello digital )  3
     aCFDI[ 2]:= VXml_GetValue(hPtrXML,4)  // Sello digital del comprobante ( emisor )        4
     aCFDI[ 3]:= VXml_GetValue(hPtrXML,5)  // Cadena original del comrpobante                 5
     aCFDI[ 4]:= VXml_GetValue(hPtrXML,6)  // Numero del CSD del SAT                          6
     aCFDI[ 5]:= VXml_GetValue(hPtrXML,7)  // Sello del timbre fiscal                         7
     aCFDI[ 6]:= VXml_GetValue(hPtrXML,8)  // Cadena del timbre fiscal                        8
     aCFDI[ 7]:= VXml_GetValue(hPtrXML,9)  // Folio fiscal o UUID                             9
     aCFDI[ 8]:= VXml_GetValue(hPtrXML,10) // Fecha de timbrado                               10

     TEXT INTO cString
       UPDATE facturas_budget SET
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
                 ::oSQLFacturas:folio_factura,;
                 AppData:cIDCompany )

     AppData:oMySQLMain:Execute(cString)
     // Copia del XML timbrado en la BD (bytes del PAC, verificada por largo).
     GuardarXmlPac( "facturas_budget", ::oSQLFacturas:folio_factura, AppData:cIDCompany, hb_MemoRead( cFileXML ) )

     MsgBoxOG( "CFDI 4.0 VIRTUAL-XML PAC", ; // cTexto
               "Folio Interno:       "+ ::oSQLFacturas:folio_factura+CRLF+;  // cMessage
               "UUID Fiscal..: "+ aCFDI[1] + CRLF+;
               "Fecha-Hora...: " + aCFDI[3],;
               "Factura <TIMBRADA> Exitosamente!",,,.T.)
  ENDIF
  Wait_Off()
  VXml_Free(hPtrXML)
  VXml_Free(nSellado)

  RETURN .T.

  /*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION CrearConceptosDePagos(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL hPagos,cString,cFechaPago,cNumOperacion,cRfcEmisor,cRfcReceptor,cCtaEmisor
  LOCAL cCtaReceptor,cSQLQuery, nUUIDs, cImportePagado,nSumaMonto
  LOCAL cMonedaDR,cMontoDR,cMetodoPagoDR,cNumParcialidad,cSaldoAnterior,cSaldoInsoluto
  LOCAL nSumatoria,nTotalIVA,nImporteTotal,cObjetoImpDR,cIVAPagado,cSubTotalPago
  LOCAL nIvaRetenido,nISRretenido,cISRpagado,hDR,nRecno,oSQLDoctosR


  cFechaPago:= SubStr( DToC(::oSQLFacturas:fecha_factura  ),7,4 )+"-"+;
               SubStr( DToC(::oSQLFacturas:fecha_factura  ),4,2 )+"-"+;
               SubStr( DToC(::oSQLFacturas:fecha_factura  ),1,2 )+ "T" + ::oSQLFacturas:hora_factura

  nSumatoria:= 0
  nTotalIVA:= 0
  nImporteTotal:= 0
  nSumaMonto:= 0
  nIvaRetenido:= 0
  nISRretenido:= 0

  WITH OBJECT oSQLDoctosR:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END WITH
  WITH OBJECT oSQLDoctosR
       :oDataSource:= AppData:oMySQLMain
       :cSelect:= "SELECT * FROM det_complemento_pagos WHERE "+;
                  "folio_factura='"+ ::oSQLFacturas:folio_factura+"' AND "+;
                  "fecha_factura='"+ DToS(::oSQLFacturas:fecha_factura)+"' AND "+;
                  "id_empresa='"   + ::oSQLFacturas:id_empresa+"'"
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
          RETURN .F.
       ENDIF
  END WITH

  oSQLDoctosR:GoTop()
  DO WHILE !oSQLDoctosR:EOF()
     IF oSQLDoctosR:subtotal_iva > 0
        nSumatoria   += oSQLDoctosR:subtotal_iva
     ELSE
        nSumatoria   += oSQLDoctosR:subtotal_pago
     ENDIF
     IF oSQLDoctosR:iva_retenido>0
        nTotalIVA    += oSQLDoctosR:iva_retenido
     ELSE
        IF oSQLDoctosR:iva_pago>0
            nTotalIVA+= oSQLDoctosR:iva_pago
        ENDIF
     ENDIF
     nImporteTotal+= oSQLDoctosR:importe_pago
     nSumaMonto   += oSQLDoctosR:importe_pago
     nIvaRetenido += oSQLDoctosR:iva_retenido
     nISRretenido += oSQLDoctosR:isr_retenido
     oSQLDoctosR:Skip()
  ENDDO

  cObjetoImpDR:= "01"
  IF nTotalIVA > 0
     IF nISRretenido > 0
        VXml_SetPagos20(hPtrXML, ;
                              "", ; // TotalRetencionesIVA,
                              AllTrim(Str(nISRretenido,15,2)),;// TotalRetencionesISR,	
                              "", ; // TotalRetencionesIEPS,	
                              AllTrim(Str(nSumatoria,15,2)),; // TotalTrasladosBaseIVA16,
                              AllTrim(Str(nTotalIVA,15,2)),;  // TotalTrasladosImpuestoIVA16,
                              "", ; // TotalTrasladosBaseIVA8,
                              "", ; // TotalTrasladosImpuestoIVA8,
                              "", ; // TotalTrasladosBaseIVA0,
                              "", ; // TotalTrasladosImpuestoIVA0,
                              "", ; // TotalTrasladosBaseIVAExento,
                              AllTrim(Str(nImporteTotal,15,2))) // MontoTotalPagos
        cObjetoImpDR:= "02"
     ELSE
        VXml_SetPagos20(hPtrXML, ;
                              "", ; // TotalRetencionesIVA,
                              "", ; // TotalRetencionesISR,	
                              "", ; // TotalRetencionesIEPS,	
                              AllTrim(Str(nSumatoria,15,2)),; // TotalTrasladosBaseIVA16,
                              AllTrim(Str(nTotalIVA,15,2)),;  // TotalTrasladosImpuestoIVA16,
                              "", ; // TotalTrasladosBaseIVA8,
                              "", ; // TotalTrasladosImpuestoIVA8,
                              "", ; // TotalTrasladosBaseIVA0,
                              "", ; // TotalTrasladosImpuestoIVA0,
                              "", ; // TotalTrasladosBaseIVAExento,
                              AllTrim(Str(nImporteTotal,15,2))) // MontoTotalPagos
        cObjetoImpDR:= "02"
     ENDIF
  ELSE
     IF nISRretenido > 0
        VXml_SetPagos20(hPtrXML, ;
                              "", ; // TotalRetencionesIVA,
                              AllTrim(Str(nISRretenido,15,2)),;// TotalRetencionesISR,	
                              "", ; // TotalRetencionesIEPS,	
                              "" ,; // TotalTrasladosBaseIVA16,
                              "" ,;  // TotalTrasladosImpuestoIVA16,
                              "", ; // TotalTrasladosBaseIVA8,
                              "", ; // TotalTrasladosImpuestoIVA8,
                              "", ; // TotalTrasladosBaseIVA0,
                              "", ; // TotalTrasladosImpuestoIVA0,
                              "", ; // TotalTrasladosBaseIVAExento,
                              AllTrim(Str(nImporteTotal,15,2))) // MontoTotalPagos
     ELSE
        VXml_SetPagos20(hPtrXML, ;
                              "", ; // TotalRetencionesIVA,
                              "",;  // TotalRetencionesISR,	
                              "", ; // TotalRetencionesIEPS,	
                              "" ,; // TotalTrasladosBaseIVA16,
                              "" ,; // TotalTrasladosImpuestoIVA16,
                              "", ; // TotalTrasladosBaseIVA8,
                              "", ; // TotalTrasladosImpuestoIVA8,
                              "", ; // TotalTrasladosBaseIVA0,
                              "", ; // TotalTrasladosImpuestoIVA0,
                              "", ; // TotalTrasladosBaseIVAExento,
                              AllTrim(Str(nImporteTotal,15,2))) // MontoTotalPagos
     ENDIF
  ENDIF

  nUUIDs:= oSQLDoctosR:RecCount()
  nRecno:= 0
  oSQLDoctosR:GoTop()
  DO WHILE !oSQLDoctosR:EOF()
     ++nRecno
     cFechaPago:= SubStr( DToC(oSQLDoctosR:fecha_pago ),7,4 )+"-"+;
                  SubStr( DToC(oSQLDoctosR:fecha_pago ),4,2 )+"-"+;
                  SubStr( DToC(oSQLDoctosR:fecha_pago ),1,2 )+ "T" + ;
                  Time()

     VXml_Pagos20AddPago(hPtrXML,cFechaPago,oSQLDoctosR:forma_pago,'MXN','1',;
         AllTrim(Str(oSQLDoctosR:importe_pago,15,2)),'','','','','','','','','','')

     cMonedaDR:=""
     cMontoDR:= ""
     cMetodoPagoDR:= ""
     cNumParcialidad:= ""
     cSaldoAnterior:= ""
     cSaldoInsoluto:= ""

     cSaldoAnterior:="0.00"
     cSaldoInsoluto:="0.00"
     cImportePagado:="0.00"
     cIVAPagado    :="0.00"

     IF oSQLDoctosR:moneda_pago!=NIL
        IF !Empty(oSQLDoctosR:moneda_pago)
           cMonedaDR:=oSQLDoctosR:moneda_pago
        ENDIF
     ENDIF

     IF oSQLDoctosR:metodo_pago!=NIL
        IF !Empty(oSQLDoctosR:metodo_pago)
           cMetodoPagoDR:=oSQLDoctosR:metodo_pago
        ENDIF
     ENDIF

     IF oSQLDoctosR:num_parcialidad!=NIL
        IF !Empty(oSQLDoctosR:num_parcialidad)
           cNumParcialidad:= "1"
        ELSE
           cNumParcialidad:= AllTrim(Str(oSQLDoctosR:num_parcialidad))
        ENDIF
     ENDIF

     IF oSQLDoctosR:saldo_anterior!=NIL
        cSaldoAnterior:=AllTrim(Str(oSQLDoctosR:saldo_anterior,15,2))
     ENDIF

     IF oSQLDoctosR:saldo_insoluto!=NIL
        cSaldoInsoluto:=AllTrim(Str(oSQLDoctosR:saldo_insoluto,15,2))
     ENDIF

     IF oSQLDoctosR:importe_pago!=NIL
        cImportePagado:=  AllTrim(Str(oSQLDoctosR:importe_pago,15,2))
     ENDIF

     IF oSQLDoctosR:iva_pago>0
        IF oSQLDoctosR:iva_retenido>0
           cIVAPagado:=  AllTrim(Str(oSQLDoctosR:iva_retenido,15,2))
        ELSE
           cIVAPagado:=  AllTrim(Str(oSQLDoctosR:iva_pago,15,2))
        ENDIF
     ENDIF

     IF oSQLDoctosR:iva_pago!=NIL
        IF oSQLDoctosR:subtotal_iva>0
           cSubTotalPago:=  AllTrim(Str(oSQLDoctosR:subtotal_iva,15,2))
        ELSE
           cSubTotalPago:=  AllTrim(Str(oSQLDoctosR:subtotal_pago,15,2))
        ENDIF
     ENDIF

     IF nTotalIVA > 0
        cObjetoImpDR:= "02"
     ELSE
        cObjetoImpDR:= "01"
     ENDIF

     IF nUUIDs > 0
        VXml_Pagos20AddPagoDoctoRelacionado(hPtrXML, ;
            oSQLDoctosR:uuid,;
            '',;              // Serie
            oSQLDoctosR:folio_interno,;
            'MXN', ;
            '1',;             // EquivalenciaDR
            cNumParcialidad,;
            cImportePagado,;    //
            cImportePagado,;    //
            cSaldoInsoluto,;
            cObjetoImpDR )
     ENDIF

     IF oSQLDoctosR:isr_retenido > 0
        nISRretenido:= oSQLDoctosR:isr_porciento / 100
        VXml_Pagos20AddPagoDoctoRelacionadoRetencionDR(hPtrXML,;
               cSubTotalPago, ; /*BaseDR*/
               '001', ;          /*ImpuestoDR*/
               'Tasa',;         /*TipoFactorDR*/
               AllTrim(Str(nISRretenido,15,6)),;      /*TasaOCuotaDR*/
               AllTrim(Str(oSQLDoctosR:isr_retenido,15,2)) )  /*ImporteDR*/
     ENDIF
     IF nTotalIVA > 0
        VXml_Pagos20AddPagoDoctoRelacionadoTrasladoDR(hPtrXML,;
               cSubTotalPago, ;
               '002', ;
               'Tasa', ;
               '0.160000', ;
               cIVAPagado)
     ENDIF
     IF oSQLDoctosR:isr_retenido > 0
        VXml_Pagos20AddPagoImpuestosPRetencionP(hPtrXML, ;
               '001',; /*ImpuestoP*/
               AllTrim(Str(oSQLDoctosR:isr_retenido,15,2)) ) /*ImporteP*/
     ENDIF
     IF nTotalIVA > 0
        VXml_Pagos20AddPagoImpuestosPTrasladoP(hPtrXML,;
              cSubTotalPago, ;/* BaseP */
              '002', ; /* ImpuestoP */
              'Tasa', ; /* TipoFactorP */
              '0.160000', ; /* TasaOCuotaP */
              cIVAPagado /* ImporteP */ )
     ENDIF
     oSQLDoctosR:Skip()
  ENDDO
  oSQLDoctosR:= NIL

  RETURN NIL

