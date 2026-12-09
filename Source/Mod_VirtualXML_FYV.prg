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

STATIC hPtrXML,hNode,oSQLFactura,oSQLDetalle,oSQLComplePagos,oSQLEmpresa,cItemSinSAT,lHowChr
STATIC cCuentaPredial,nImporteConcepto

/*-----------------------------------------------------------------------------------------------*/
FUNCTION Cfdi_VirtualXML( oSQLRecno, cNumeroPredio, cEsMedicos, cEsCredito )
  LOCAL cMes_Anio,cSerieFactura,cFechaFactura,cString,cNombre,cRFC,nSellado,cPAC,cRuta
  LOCAL cFileQR,cFileXML,cFilePDF,cFileTMP,cDirTMP,cDirXML,cDirPDF,cXMLSellado,hXML,hDR
  LOCAL cCuentaDePago,cDescuento,cCondicionesPago,lSeTimbro,aCFDI,cErrorTimbrado,nHandle
  LOCAL lValidarXML,nTotalCargos,nTotalAbonos,nTotalSaldos,nParcialidad,cAbonos,cFileTest,cFolioInterno
  LOCAL cSubTotal,cTotal

  IF cNumeroPredio==NIL
     cCuentaPredial:= ""
  ENDIF
  IF cEsMedicos==NIL
     cEsMedicos:= "NORMAL"
  ENDIF
  IF cEsCredito==NIL
     cEsCredito:= "EFECTIVO"
  ENDIF
  oSQLFactura:= oSQLRecno:Clone()

  Wait_On( "Preparando y Creando archivo XML..")
  WITH OBJECT oSQLComplePagos:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END WITH
  WITH OBJECT oSQLDetalle:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END WITH
  WITH OBJECT oSQLEmpresa:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END WITH

  WITH OBJECT oSQLEmpresa
       :oDataSource:= AppData:oMySQLMain
       :cSelect    := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
       IF :lOpen
          :Close()
       ENDIF
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
             RETURN .F.
          ENDIF
       ENDIF
  END WITH

  IF cEsMedicos=="MEDICOS"
     WITH OBJECT oSQLDetalle
          :oDataSource:= AppData:oMySQLMain
          :cSelect:= "SELECT * FROM facturas_detalle_honorarios WHERE "+;
                     "folio_factura='"+ oSQLFactura:folio_factura+"' AND "+;
                     "fecha_factura='"+DToS(oSQLFactura:fecha_factura)+"' AND "+;
                     "id_empresa='"+oSQLFactura:id_empresa+"'"
          :Close()
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             MsgStop( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
             RETURN .F.
          ENDIF
     END WITH
  ELSE
     WITH OBJECT oSQLDetalle
          :oDataSource:= AppData:oMySQLMain
          :cSelect:= "SELECT * FROM facturas_detalle WHERE "+;
                     "folio_factura='"+ oSQLFactura:folio_factura+"' AND "+;
                     "fecha_factura='"+DToS(oSQLFactura:fecha_factura)+"' AND "+;
                     "id_empresa='"+oSQLFactura:id_empresa+"'"
          :Close()
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             MsgStop( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
             RETURN .F.
          ENDIF
     END WITH
  ENDIF
  oSQLDetalle:GoTop()

  WITH OBJECT oSQLComplePagos
       :oDataSource:= AppData:oMySQLMain
       :cSelect:= "SELECT * FROM det_complemento_pagos WHERE "+;
                  "folio_factura='"+ oSQLFactura:folio_factura+"' AND "+;
                  "fecha_factura='"+DToS(oSQLFactura:fecha_factura)+"' AND "+;
                  "id_empresa='"+oSQLFactura:id_empresa+"'"
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          MsgStop( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
          RETURN .F.
       ENDIF
  END WITH
  oSQLComplePagos:GoTop()

  cMes_Anio:= Upper( CMonth( oSQLFactura:fecha_factura) ) + "_" + ;
             StrZero( YEAR( oSQLFactura:fecha_factura), 4 )

   IF oSQLEmpresa:path_filexml!=NIL
      IF HB_DirExists( AllTrim(oSQLEmpresa:path_filexml) )
         cDirXML:= AllTrim(oSQLEmpresa:path_filexml)
         cDirPDF:= AllTrim(oSQLEmpresa:path_filepdf)
      ELSE
         cDirXML:= SetGetDirXML( cMes_Anio )
         cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
      ENDIF
   ELSE
      cDirXML:= SetGetDirXML( cMes_Anio )
      cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
   ENDIF

  cDirTMP:= SetGetDirTMP( cMes_Anio )

  cSerieFactura:= "" // IF( oSQLFactura:serie != NIL, AllTrim( oSQLFactura:serie ), "" )
  cFechaFactura:= SubStr( DToC(oSQLFactura:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(oSQLFactura:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_factura  ),1,2 )+ "T" + ;
                  oSQLFactura:hora_factura

  cFileQR:= cDirXML + "\" + ;
                AllTrim(oSQLEmpresa:nif) + ;
                cSerieFactura + ;
                AllTrim(oSQLFactura:folio_factura) + ".BMP"

  cFileXML:= cDirXML + "\" + ;
                AllTrim(oSQLEmpresa:nif) + ;
                cSerieFactura + ;
                AllTrim(oSQLFactura:folio_factura) + ".XML"

  cFileTMP:= cDirTMP + "\" + ;
                AllTrim(oSQLEmpresa:nif) + ;
                cSerieFactura + ;
                AllTrim(oSQLFactura:folio_factura) + "_TMP.XML"

  cXMLSellado:= cDirTMP + "\" + ;
                AllTrim(oSQLEmpresa:nif) + ;
                cSerieFactura + ;
                AllTrim(oSQLFactura:folio_factura) + "_SEAL.XML"

  IF oSQLFactura:CUENTA_PAGO != NIL
     cCuentaDePago:= oSQLFactura:CUENTA_PAGO
  ELSE
     cCuentaDePago:= "No aplica"
  ENDIF

  cDescuento:= "0.00"
  cItemSinSAT:= ""
  lHowChr:= .F.

  IF oSQLFactura:DESCUENTOS != NIL
     IF ValType(oSQLFactura:DESCUENTOS)="N"
        IF oSQLFactura:DESCUENTOS>0
           cDescuento:= AllTrim(Str(oSQLFactura:DESCUENTOS,13))
        ENDIF
     ENDIF
  ENDIF

  cCondicionesPago:= ""
  IF oSQLFactura:condiciones_pago != NIL
     cCondicionesPago:= oSQLFactura:condiciones_pago
  ENDIF

  cSubTotal:= Numero2String(oSQLFactura:sumatoria,2)
  cTotal   := Numero2String((oSQLFactura:sumatoria-oSQLFactura:descuentos)+oSQLFactura:iva,2)

  cFechaFactura:= SubStr( DToC(oSQLFactura:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(oSQLFactura:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_factura  ),1,2 )+ "T" + ;
                  oSQLFactura:hora_factura

  IF oSQLFactura:folio_factura==NIL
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
  IF oSQLFactura:tipo_comprobante==NIL
     MsgBoxOG( "CFDI Incorrecto!","Verifique el tipo de comprobante de la factura", "TIPO DE COMPROBANTE INCORRECTO" )
     RETURN .F.
  ENDIF
  IF oSQLFactura:tipo_comprobante!='P'
     IF oSQLFactura:forma_pago==NIL
        MsgBoxOG( "CFDI Incorrecto!","Verifique la forma de pago de la factura", "FORMA DE PAGO INCORRECTO" )
        RETURN .F.
     ENDIF
  ENDIF
  IF oSQLFactura:tipo_comprobante!='P'
     IF oSQLFactura:metodo_pago==NIL
        MsgBoxOG( "CFDI Incorrecto!","Verifique el método de pago de la factura", "METODO DE PAGO INCORRECTO" )
        RETURN .F.
     ENDIF
  ENDIF
  IF oSQLEmpresa:loc_expedicion==NIL
     MsgBoxOG( "CFDI Incorrecto!","Verifique el lugar de expedición del Emisor", "LUGAR DE EXEPEDICION INCORRECTO" )
     RETURN .F.
  ENDIF

  hPtrXML:= VirtualXML_New("4.0")

  /* credenciales de timbrado */
  VirtualXML_SetVirtualPACInfo(hPtrXML,"demo_cibertec","demo")

  IF oSQLEmpresa:FieldExist("RFC")
     cRFC:= AllTrim(oSQLEmpresa:RFC)
  ELSE
     cRFC:= AllTrim(oSQLEmpresa:NIF)
  ENDIF
   /* datos del emisor */
  VirtualXML_SetEmisorInfo_cfdi40(hPtrXML,cRFC,cNombre,AllTrim(oSQLEmpresa:regimen_fiscal),"")

  cNombre:= AllTrim(oSQLFactura:nom_cliente)

  IF AllTrim(oSQLFactura:tipo_cfdi) == "Global"  .AND. ;
     AllTrim(oSQLFactura:rfc_cliente)=="XAXX010101000"
     VirtualXML_SetReceptorInfo_cfdi40(hPtrXML,"XAXX010101000","PUBLICO EN GENERAL","","","S01",;
                                       oSQLFactura:codpos_cliente,"616")
  ELSE
     IF AllTrim(oSQLFactura:tipo_cfdi) == "Cliente"  .AND. ;
        AllTrim(oSQLFactura:rfc_cliente)=="XAXX010101000"
        VirtualXML_SetReceptorInfo_cfdi40(hPtrXM,"XAXX010101000",cNombre,"","","S01",oSQLFactura:codpos_cliente,"616")

     ELSE
        VirtualXML_SetReceptorInfo_cfdi40(hPtrXML,cRFC,cNombre,"","",;
                                       AllTrim(oSQLFactura:uso_cfdi),;
                                       oSQLFactura:codpos_cliente,;
                                       oSQLFactura:regimen_receptor)
     ENDIF
  ENDIF

  IF oSQLFactura:tipo_comprobante=='P'
     cString:= FormarXMLPagos()
  ELSE
     IF AllTrim(oSQLFactura:tipo_cfdi)=="Global"              // Ventas del Día
        cString:= FormarXMLGlobal()
     ELSE
        IF AllTrim(oSQLFactura:rfc_cliente)=="XAXX010101000" // Al Publico en General
           cString:= FormarXMLPublico()
        ELSE
           IF oSQLFactura:fieldExist("tipo_adenda")
              IF oSQLFactura:tipo_adenda!=NIL
                 IF AllTrim(oSQLFactura:tipo_adenda)=="Ninguna"
                    FormarXMLBasico(cEsCredito)
                 ELSEIF AllTrim(oSQLFactura:tipo_adenda)=="Liverpool"
                    cString:= FormarXMLAdendas()
                 ENDIF
              ELSE
                 cString:= FormarXMLBasico(cEsCredito)
              ENDIF
           ELSE
              cString:= FormarXMLBasico(cEsCredito)
           ENDIF
        ENDIF
     ENDIF
  ENDIF
  // VirtualXML_SetComprobanteInfo_cfdi40() CFDI Normal

  IF AllTrim(oSQLFactura:tipo_cfdi)=="Global" .AND. ;
     AllTrim(oSQLFactura:rfc_cliente)=="XAXX010101000"
     ConceptosCfdiGlobal()
  ELSE
     IF oSQLFactura:tipo_comprobante!=NIL
        IF AllTrim(oSQLFactura:tipo_comprobante)=='P'
           CrearConceptosDePagos(oSQLComplePagos)
        ELSE
           CrearConceptosDeCfdi()
           IF oSQLFactura:fieldExist("tipo_adenda")
              IF oSQLFactura:tipo_adenda!=NIL
                 IF AllTrim(oSQLFactura:tipo_adenda)=="Liverpool"
                    CrearAdendaLiverpool()
                 ENDIF
              ENDIF
           ENDIF
        ENDIF
     ELSE
        CrearConceptosDeCfdi()
        IF oSQLFactura:fieldExist("tipo_adenda")
           IF oSQLFactura:tipo_adenda!=NIL
              IF oSQLFactura:tipo_adenda!=NIL
                 IF AllTrim(oSQLFactura:tipo_adenda)=="Liverpool"
                    CrearAdendaLiverpool()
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

  /* generamos el CFDI */
  Wait_On( "Timbrando CFDI 4.0 con el proveedor...")
  nSellado:= VirtualXML_ProcesaDocumento(hPtrXML, AllTrim( oSQLEmpresa:file_cer), ;
                                               AllTrim( oSQLEmpresa:file_key),;
                                               AllTrim( oSQLEmpresa:password_cer), ;
                                               cFileXML)

  Wait_Off()
  IF nSellado == 0
     For x := 1 to 21
        MsgInfo(VirtualXML_GetValue(hPtrXML,x),"Valor "+AllTrim(STR(x)))
     Next
  ELSE
     MsgStop("Error en el CFDI:"+VirtualXML_GetValue(hPtrXML,2),"Valor "+AllTrim(STR(nResultado)))
  ENDIF

  VirtualXML_Free(hPtrXML)

  RETURN .F.

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarXMLBasico(cEsCredito)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cSchema1,cSchema2,cSchema3,cSchema4,cFechaFactura,cDescuento
  LOCAL cTotales,cDecimales,nPosDecimal,cSubTotal,cTotal

  cDescuento:= ""
  IF oSQLFactura:descuentos != NIL
     IF ValType(oSQLFactura:descuentos)="N"
        IF oSQLFactura:descuentos>0
           cDescuento:= Numero2String(oSQLFactura:descuentos,2)
        ENDIF
     ENDIF
  ENDIF
  IF oSQLFactura:isr_retenido > 0 .OR. oSQLFactura:retener_isr > 0
     IF oSQLEmpresa:tipo_empresa=="MED"
        cSubTotal:= Numero2String(oSQLFactura:sumatoria,2)
        cTotal:= Numero2String(oSQLFactura:total,2)
     ELSE
        cSubTotal:= Numero2String(oSQLFactura:sumatoria,2)
        cTotal:= Numero2String(oSQLFactura:total,2)
     ENDIF
  ELSE
     IF oSQLFactura:descuentos > 0
     ELSE
     ENDIF
     cSubTotal:= Numero2String(oSQLFactura:sumatoria,2)
     cTotal:= Numero2String((oSQLFactura:sumatoria-oSQLFactura:descuentos)+oSQLFactura:iva,2)
  ENDIF

  cFechaFactura:= SubStr( DToC(oSQLFactura:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(oSQLFactura:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_factura  ),1,2 )+ "T" + ;
                  oSQLFactura:hora_factura

  IF !Empty(cDescuento)
  ELSE
     IF oSQLFactura:isr_retenido > 0 .OR. oSQLFactura:retener_isr > 0
     ELSE
        cTotal=Numero2String(oSQLFactura:sumatoria+oSQLFactura:iva,2) + " | "+;
     ENDIF
  ENDIF

  cSerie:= ""
  cFolioFactura   := AllTrim(oSQLFactura:folio_factura)
  cFormaPago      := AllTrim(oSQLFactura:forma_pago)
  cMetodoPago     := AllTrim(oSQLFactura:metodo_pago)
  cCondicionPago  := AllTrim(oSQLFactura:condiciones_pago)
  cTipoComprobante:= AllTrim(oSQLFactura:tipo_comprobante)
  cLugarExpedicion:= AllTrim(oSQLEmpresa:loc_expedicion)

  VirtualXML_SetComprobanteInfo_cfdi40(hPtrXML,cSerie,cFolioFactura,cFechaFactura,;
                                       cFormaPago,cCondicionPago,cSubTotal,cDescuento,"MXN","1",;
                                       cTotal,cTipoComprobante,cMetodoPago,cLugarExpedicion,"","01")

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarCabeceraGlobal()  // Ventas del Día
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cAnio,cMes,cPeriodo
  LOCAL cSubTotal,cTotal

  IF AllTrim(oSQLFactura:tipo_cfdi) == "Global" .OR. ;
     AllTrim(oSQLFactura:rfc_cliente)=="XAXX010101000"
     cAnio:= ''
     cMes := ''
     cPeriodo:= ''
     IF oSQLFactura:numero_anio!=NIL
        IF oSQLFactura:numero_anio!=0
           cAnio:= Str(oSQLFactura:numero_anio,4)
        ENDIF
     ENDIF
     IF oSQLFactura:numero_mes!=NIL
        cMes:= oSQLFactura:numero_mes
     ENDIF
     IF oSQLFactura:periocidad!=NIL
        cPeriodo:= AllTrim(oSQLFactura:periocidad)
     ENDIF

     VirtualXML_SetInformacionGlobal_cfdi40(hPtrXML,cPeriodo,cMes,cAnio)

  ENDIF

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarCabeceraPublico()  // Ventas al Publico en General
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cAnio,cMes,cPeriodo
  LOCAL cSubTotal,cTotal

  IF AllTrim(oSQLFactura:tipo_cfdi) == "Cliente" .OR. ;
     AllTrim(oSQLFactura:rfc_cliente)=="XAXX010101000"

     VirtualXML_SetReceptorInfo_cfdi40(hPtrXML,"XAXX010101000","PONER CUALQUIER NOMBRE AQUI","","","S01","07270","616")

  ENDIF

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION CrearConceptosDeCfdi()
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,nTotalIVA,nPosDecimal,cSubTotal,cSQLQuery,cTipoSoftware,cDescrip
  LOCAL cID_NombreSAT, cID_UnidadSAT,nHowChr,nLenChr,nTotalDocto,nTotalISR,nTotalBase
  LOCAL nTotalBaseIVA,nTasaIVA,nSubTotalCFDI
  LOCAL cClaveProdServ,cNoIdentificacion,cCantidad,cClaveUnidad,cUnidad,cDescripcion,cValorUnitario
  LOCAL cImporte,cDescuento,cObjetoImp

  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
              "id_empresa='" + AppData:cIDCompany + "'"
  cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  nTotalBaseIVA:= 0
  nTotalIVA:= 0
  nTotalDocto:= 0
  nTotalISR:= 0
  nTotalBase:= 0
  cItemSinSAT:= ""
  lHowChr:= .F.

  oSQLDetalle:GoTop()
  nSubTotalCFDI:= 0
  DO WHILE ! oSQLDetalle:Eof()
     nImporteConcepto:= oSQLDetalle:subtotal // oSQLDetalle:cantidad*oSQLDetalle:precio

     cSQLQuery:= "SELECT id_producto FROM cat_productos_sat WHERE "+;
                 "id_producto='" + AllTrim(oSQLDetalle:clave_sat) + "'"
     cID_NombreSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)

     cSQLQuery:= "SELECT id_unidad FROM cat_unidades_sat WHERE "+;
                 "id_unidad='" + AllTrim(oSQLDetalle:unidad_sat) + "'"
     cID_UnidadSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)

     cDescrip:= AllTrim(oSQLDetalle:nom_item)
     IF oSQLDetalle:descripcion_item!=NIL
        IF !Empty(AllTrim(oSQLDetalle:descripcion_item))
           cDescrip:= cDescrip + " " + AllTrim(oSQLDetalle:descripcion_item)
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
        IF oSQLDetalle:retener_isr>0 .AND. oSQLDetalle:isr_retenido>0
           nImporteConcepto := oSQLDetalle:subtotal
           cClaveProdServ   := AllTrim(oSQLDetalle:clave_sat)+ cID_NombreSAT
           cNoIdentificacion:= AllTrim(oSQLDetalle:id_item)
           cCantidad        := Numero2String(oSQLDetalle:cantidad,2)
           cClaveUnidad     := AllTrim(oSQLDetalle:unidad_sat) + cID_UnidadSAT
           cUnidad          := AllTrim(oSQLDetalle:unidad)
           cDescripcion     := cDescrip
           cValorUnitario   := Numero2String(oSQLDetalle:precio,2)
           cImporte         := Numero2String(nImporteConcepto,2)
           cDescuento       := Numero2String(oSQLDetalle:descuento,2)
        ELSE
           nImporteConcepto := oSQLDetalle:subtotal
           cClaveProdServ   := AllTrim(oSQLDetalle:clave_sat)
           cNoIdentificacion:= AllTrim(oSQLDetalle:id_item)
           cCantidad        := Numero2String(oSQLDetalle:cantidad,2)
           cClaveUnidad     := AllTrim(oSQLDetalle:unidad_sat)
           cUnidad          := AllTrim(oSQLDetalle:unidad)
           cDescripcion     := cDescrip
           cValorUnitario   := Numero2String(oSQLDetalle:precio,2)
           cImporte         := Numero2String(nImporteConcepto,2)
           cDescuento       := Numero2String(oSQLDetalle:descuento,2)
        ENDIF
        cString:= StrTran( cString, "|", CRLF )
        cItemSinSAT+= cString + CRLF + CRLF
     ENDIF
     nLenChr:= Len( AllTrim(cDescrip) )
     IF nLenChr > 1000
        lHowChr:= .T.
     ENDIF
     IF oSQLDetalle:iva_importe > 0 .AND. oSQLDetalle:iva_porciento>0
        nTotalIVA += oSQLDetalle:iva_importe
        IF oSQLDetalle:descuento>0
           IF oSQLDetalle:rfc_alumno!= NIL .AND. oSQLDetalle:rfc_alumno== "MANUAL"
              cClaveProdServ   := AllTrim(oSQLDetalle:clave_sat)
              cNoIdentificacion:= AllTrim(oSQLDetalle:id_item)
              xCantidad        := Numero2String(oSQLDetalle:cantidad,2)
              cClaveUnidad     := AllTrim(oSQLDetalle:unidad_sat)
              cUnidad          := AllTrim(oSQLDetalle:unidad)
              cDescripcion     := cDescrip
              cValorUnitario   := Numero2String(oSQLDetalle:precio_iva,2)
              cImporte         := Numero2String(oSQLDetalle:subtotal_coniva,2)
              cDescuento       := Numero2String(oSQLDetalle:descuento,2)
              cObjetoImp       := '02'
           ELSE
              cClaveProdServ   := AllTrim(oSQLDetalle:clave_sat)
              cNoIdentificacion:= AllTrim(oSQLDetalle:id_item)
              xCantidad        := Numero2String(oSQLDetalle:cantidad,2)
              cClaveUnidad     := AllTrim(oSQLDetalle:unidad_sat)
              cUnidad          := AllTrim(oSQLDetalle:unidad)
              cDescripcion     := cDescrip
              cValorUnitario   := Numero2String(oSQLDetalle:precio,2)
              cImporte         := Numero2String(oSQLDetalle:subtotal,2)
              cDescuento       := Numero2String(oSQLDetalle:descuento,2)
              cObjetoImp       := '02'
           ENDIF
        ELSE
           IF oSQLDetalle:retener_isr>0 .AND. oSQLDetalle:isr_retenido>0
              cClaveProdServ   := AllTrim(oSQLDetalle:clave_sat)
              cNoIdentificacion:= AllTrim(oSQLDetalle:id_item)
              xCantidad        := Numero2String(oSQLDetalle:cantidad,2)
              cClaveUnidad     := AllTrim(oSQLDetalle:unidad_sat)
              cUnidad          := AllTrim(oSQLDetalle:unidad)
              cDescripcion     := cDescrip
              cValorUnitario   := Numero2String(oSQLDetalle:precio,2)
              cImporte         := Numero2String(nImporteConcepto,2)
              cObjetoImp       := '02'
           ELSE
              cClaveProdServ   := AllTrim(oSQLDetalle:clave_sat)
              cNoIdentificacion:= AllTrim(oSQLDetalle:id_item)
              xCantidad        := Numero2String(oSQLDetalle:cantidad,2)
              cClaveUnidad     := AllTrim(oSQLDetalle:unidad_sat)
              cUnidad          := AllTrim(oSQLDetalle:unidad)
              cDescripcion     := cDescrip
              cValorUnitario   := Numero2String(oSQLDetalle:precio_iva,2)
              cImporte         := Numero2String(oSQLDetalle:subtotal_coniva,2)
              cObjetoImp       := '02'
           ENDIF
        ENDIF
        VirtualXML_AddConcepto_cfdi40(hPtrXML,cClaveProdServ,cNoIdentificacion,xCantidad,;
                                      cClaveUnidad,cUnidad,cDescripcion,cValorUnitario,;
                                      cImporte,cDescuento,cObjetoImp)

        nTasaIVA:= 0
        IF oSQLDetalle:iva_porciento>1
           nTasaIVA:= oSQLDetalle:iva_porciento/100
        ELSE
           IF oSQLDetalle:iva_porciento!=NIL
              nTasaIVA:= oSQLDetalle:iva_porciento
           ENDIF
        ENDIF
        IF oSQLDetalle:iva_importe>0  .AND. oSQLDetalle:iva_porciento>0
           nTotalIVA+= oSQLDetalle:iva_importe
           IF oSQLDetalle:retener_isr>0 .AND. oSQLDetalle:isr_retenido>0
              nTotalBaseIVA+= nImporteConcepto
              nTotalDocto+= nImporteConcepto

              cBase      := AllTrim(Str(nImporteConcepto,15,3))
              cImpuesto  :='002'
              cTipoFactor:= 'Tasa'
              cTasaCuota := Numero2String(nTasaIVA,6)
              cImporte   := Numero2String(oSQLDetalle:iva_importe,2)
           ELSE
              IF oSQLDetalle:descuento>0
                 nTotalBaseIVA+= oSQLDetalle:subtotal_descuentos
                 nTotalDocto+= oSQLDetalle:subtotal_descuentos

                 cBase      := AllTrim(Str(oSQLDetalle:subtotal_descuentos,15,2))
                 cImpuesto  := '002'
                 cTipoFactor:= 'Tasa'
                 cTasaCuota := Numero2String(nTasaIVA,6)
                 cImporte   := Numero2String(oSQLDetalle:iva_importe,2)
              ELSE
                 nTotalBaseIVA+= oSQLDetalle:subtotal_coniva
                 nTotalDocto+= oSQLDetalle:subtotal_coniva

                 cBase      := AllTrim(Str(oSQLDetalle:subtotal_coniva,15,2))
                 cImpuesto  := '002'
                 cTipoFactor:= 'Tasa'
                 cTasaCuota := Numero2String(nTasaIVA,6)
                 cImporte   := Numero2String(oSQLDetalle:iva_importe,2)
              ENDIF
           ENDIF
        ELSE
           cImpuesto  := '002'
           cTipoFactor:= 'Exento'
        ENDIF

        VirtualXML_AddConceptoTraslado_cfdi40(hPtrXML,cBase,cImpuesto,cTipoFactor,cTasaCuota,cImporte)  // impuestos del concepto

        IF oSQLDetalle:retener_isr>0 .AND. oSQLDetalle:isr_retenido>0
           nTotalBase+= nImporteConcepto
           nTotalISR+= oSQLDetalle:isr_retenido

           cBase      := Numero2String(nImporteConcepto,3)
           cImpuesto  := '001'
           cTipoFactor:= 'Tasa'
           cTasaCuota:= Numero2String(oSQLDetalle:retener_isr,5)
           cImporte   := Numero2String(oSQLDetalle:isr_retenido)

           VirtualXML_AddConceptoRetencion_cfdi40(hPtrXML,cBase,cImpuesto,"Tasa",cTasaCuota,cImporte)

        ENDIF
     ELSE
        IF oSQLDetalle:retener_isr>0 .AND. oSQLDetalle:isr_retenido>0
           cClaveProdServ   := AllTrim(oSQLDetalle:clave_sat)
           cNoIdentificacion:= AllTrim(oSQLDetalle:id_item)
           cCantidad        := AllTrim(Str(oSQLDetalle:cantidad,10,2))
           cClaveUnidad     := AllTrim(oSQLDetalle:unidad_sat)
           cUnidad          := AllTrim(oSQLDetalle:unidad)
           cDescripcion     := cDescrip
           cValorUnitario   := AllTrim(Str(oSQLDetalle:precio,15,2))
           cImporte         := AllTrim(Str(nImporteConcepto,15,2))
           cObjetoImp       := "02"
        ELSE
           IF oSQLDetalle:descuento>0
              IF oSQLDetalle:rfc_alumno!= NIL .AND. oSQLDetalle:rfc_alumno== "MANUAL"
                 cClaveProdServ   := AllTrim(oSQLDetalle:clave_sat)
                 cNoIdentificacion:= AllTrim(oSQLDetalle:id_item)
                 cCantidad        := AllTrim(Str(oSQLDetalle:cantidad,10,2))
                 cClaveUnidad     := AllTrim(oSQLDetalle:unidad_sat)
                 cUnidad          := AllTrim(oSQLDetalle:unidad)
                 cDescripcion     := cDescrip
                 cValorUnitario   := AllTrim(Str(oSQLDetalle:precio_iva,15,2))
                 cImporte         := AllTrim(Str(oSQLDetalle:subtotal_coniva,15,2))
                 cDescuento       := AllTrim(Str(oSQLDetalle:descuento,15,2))
                 cObjetoImp       := "01"
              ELSE
                 cClaveProdServ   := AllTrim(oSQLDetalle:clave_sat)
                 cNoIdentificacion:= AllTrim(oSQLDetalle:id_item)
                 cCantidad        := AllTrim(Str(oSQLDetalle:cantidad,10,2))
                 cClaveUnidad     := AllTrim(oSQLDetalle:unidad_sat)
                 cUnidad          := AllTrim(oSQLDetalle:unidad)
                 cDescripcion     := cDescrip
                 cValorUnitario   := AllTrim(Str(oSQLDetalle:precio,15,2))
                 cImporte         := AllTrim(Str(oSQLDetalle:subtotal,15,2))
                 cDescuento       := AllTrim(Str(oSQLDetalle:descuento,15,2))
                 cObjetoImp       := "01"
              ENDIF
           ELSE
              cClaveProdServ      := AllTrim(oSQLDetalle:clave_sat)
              cNoIdentificacion   := AllTrim(oSQLDetalle:id_item)
              cCantidad           := AllTrim(Str(oSQLDetalle:cantidad,10,2))
              cClaveUnidad        := AllTrim(oSQLDetalle:unidad_sat)
              cUnidad             := AllTrim(oSQLDetalle:unidad)
              cDescripcion        := cDescrip
              cValorUnitario      := AllTrim(Str(oSQLDetalle:precio,15,2))
              cImporte            := AllTrim(Str(oSQLDetalle:subtotal,15,2))
              cObjetoImp          := "01"
           ENDIF

           VirtualXML_AddConceptoTraslado_cfdi40(hPtrXML,cBase,cImpuesto,cTipoFactor,cTasaCuota,cImporte)  // impuestos del concepto

        ENDIF

        IF oSQLDetalle:retener_isr>0 .AND. oSQLDetalle:isr_retenido>0
           nTotalBase+= oSQLDetalle:subtotal_coniva
           nTotalISR+= oSQLDetalle:isr_retenido
           cBase      := Numero2String(nImporteConcepto)
           cImpuesto  := "001"
           cTipoFactor:= "Tasa"
           cTasaCuota := Numero2String(oSQLDetalle:retener_isr,5)
           cImporte   := Numero2String(oSQLDetalle:isr_retenido)

           VirtualXML_AddConceptoRetencion_cfdi40(hPtrXML,cBase,cImpuesto,cTipoFactor,cTasaCuota,cImporte)

        ENDIF

     ENDIF
     oSQLDetalle:Skip()
  ENDDO

  IF nTotalIVA > 0
     /* resumen de impuestos */
     cTotalImpuestoIVA:=
     VirtualXML_SetImpuestosInfo_cfdi40(hPtrXML,Numero2String(oSQLFactura:iva),"")
     VirtualXML_AddTraslado_cfdi40(hPtrXML,"002","Tasa","0.160000", ;
                                   Numero2String(nTotalBaseIVA),Numero2String(oSQLFactura:iva) )
  ELSE
     VirtualXML_SetImpuestosInfo_cfdi40(hPtrXML,"0.00","")
     VirtualXML_AddTraslado_cfdi40(hPtrXML,"002","Exento","0.160000",Numero2String(oSQLFactura:sumatoria), "0.00" )
  ENDIF

  IF nTotalISR > 0
     VirtualXML_SetImpuestosInfo_cfdi40(hPtrXML,"",Numero2String(nTotalISR))
     VirtualXML_AddRetencion_cfdi40(hPtrXML,"001",Numero2String(nTotalISR)
  ENDIF

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarXMLPagos()
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cSchema1,cSchema2,cSchema3,cSchema4,cFechaFactura

  cFechaPago:= SubStr( DToC(oSQLFactura:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(oSQLFactura:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_factura  ),1,2 )+ "T" + ;
                  oSQLFactura:hora_factura

  nSumatoria:= 0
  nTotalIVA:= 0
  nImporteTotal:= 0
  nSumaMonto:= 0
  nIvaRetenido:= 0
  nISRretenido:= 0

  oSQLDoctosR:GoTop()
  DO WHILE !oSQLDoctosR:EOF()
     nSumatoria   += oSQLDoctosR:subtotal_iva
     nTotalIVA    += oSQLDoctosR:iva_retenido
     nImporteTotal+= oSQLDoctosR:importe_pago
     nSumaMonto   += oSQLDoctosR:importe_pago
     nIvaRetenido += oSQLDoctosR:iva_retenido
     nISRretenido += oSQLDoctosR:isr_retenido
     oSQLDoctosR:Skip()
  ENDDO

  cNumOperacion:= ""
  cRfcEmisor:= ""
  cRfcReceptor:= ""
  cCtaEmisor:= ""
  cCtaReceptor:= ""

  IF oSQLFactura:numero_operacion!=NIL
     IF !Empty(oSQLFactura:numero_operacion)
        cNumOperacion:= oSQLFactura:numero_operacion
     ENDIF
  ENDIF

  IF oSQLFactura:rfc_banco_emisor!=NIL
     IF !Empty(oSQLFactura:rfc_banco_emisor)
        cRfcEmisor:= oSQLFactura:rfc_banco_emisor
     ENDIF
  ENDIF

  IF oSQLFactura:rfc_banco_receptor!=NIL
     IF !Empty(oSQLFactura:rfc_banco_receptor)
        cRfcReceptor:= oSQLFactura:rfc_banco_receptor
     ENDIF
  ENDIF

  IF oSQLFactura:cuenta_banco_emisor!=NIL
     IF !Empty(oSQLFactura:cuenta_banco_emisor)
        cCtaEmisor:= oSQLFactura:cuenta_banco_emisor
     ENDIF
  ENDIF

  IF oSQLFactura:cuenta_banco_receptor!=NIL
     IF !Empty(oSQLFactura:cuenta_banco_receptor)
        cCtaReceptor:= oSQLFactura:cuenta_banco_receptor
     ENDIF
  ENDIF

  VirtualXML_AddConcepto_cfdi40(hXml,"84111506","","1","ACT","","Pago","0","0","","01")

  IF nTotalIVA > 0
     IF nISRretenido > 0
        VirtualXML_SetPagos20(hPtrXML, '', ;
                   AllTrim(Str(nISRretenido,15,2),'', ;
                   AllTrim(Str(nSumatoria,15,2)), ;
                   AllTrim(Str(nTotalIVA,15,2)), '','','','','', ;
                   AllTrim(Str(nImporteTotal,15,2)))
        cObjetoImpDR:= "02"
     ELSE
         VirtualXML_SetPagos20(hPtrXML, '','','',	
            AllTrim(Str(nSumatoria,15,2)),
            AllTrim(Str(nTotalIVA,15,2)),'','','','','',
            AllTrim(Str(nImporteTotal,15,2)) )
        cObjetoImpDR:= "02"
     ENDIF
  ELSE
     IF nISRretenido > 0
        VirtualXML_SetPagos20(hPtrXML,'', ;
            AllTrim(Str(nISRretenido,15,2)),'', ;	
            AllTrim(Str(nSumatoria,15,2)), ;
            AllTrim(Str(nTotalIVA,15,2)),'','','','','',;
            AllTrim(Str(nImporteTotal,15,2)) )
     ENDIF
  ENDIF

  RETURN cString

/*-----------------------------------------------------------------------------------------------*/
static FUNCTION CrearConceptosDePagos(oSQLDoctosR)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL hPagos,cString,cFechaPago,cNumOperacion,cRfcEmisor,cRfcReceptor,cCtaEmisor
  LOCAL cCtaReceptor,cSQLQuery, nUUIDs, cImportePagado,nSumaMonto
  LOCAL cMonedaDR,cMontoDR,cMetodoPagoDR,cNumParcialidad,cSaldoAnterior,cSaldoInsoluto
  LOCAL nSumatoria,nTotalIVA,nImporteTotal,cObjetoImpDR,cIVAPagado,cSubTotalPago
  LOCAL nIvaRetenido,nISRretenido,cISRpagado,hDR,nRecno

  cFechaPago:= SubStr( DToC(oSQLFactura:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(oSQLFactura:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_factura  ),1,2 )+ "T" + ;
                  oSQLFactura:hora_factura

  nSumatoria:= 0
  nTotalIVA:= 0
  nImporteTotal:= 0
  nSumaMonto:= 0
  nIvaRetenido:= 0
  nISRretenido:= 0

  oSQLDoctosR:GoTop()
  DO WHILE !oSQLDoctosR:EOF()
     nSumatoria   += oSQLDoctosR:subtotal_iva
     nTotalIVA    += oSQLDoctosR:iva_retenido
     nImporteTotal+= oSQLDoctosR:importe_pago
     nSumaMonto   += oSQLDoctosR:importe_pago
     nIvaRetenido += oSQLDoctosR:iva_retenido
     nISRretenido += oSQLDoctosR:isr_retenido
     oSQLDoctosR:Skip()
  ENDDO

  nUUIDs:= oSQLDoctosR:RecCount()
  nRecno:= 0
  oSQLDoctosR:GoTop()
  DO WHILE !oSQLDoctosR:EOF()
     ++nRecno
     cFechaPago:= SubStr( DToC(oSQLDoctosR:fecha_pago ),7,4 )+"-"+;
                  SubStr( DToC(oSQLDoctosR:fecha_pago ),4,2 )+"-"+;
                  SubStr( DToC(oSQLDoctosR:fecha_pago ),1,2 )+ "T" + ;
                  Time()

     VirtualXML_Pagos20AddPago(hPtrXML,cFechaPago,oSQLDoctosR:forma_pago,'MXN','1',;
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

     IF oSQLDoctosR:iva_pago!=NIL
        cIVAPagado:=  AllTrim(Str(oSQLDoctosR:iva_retenido,15,2))
     ENDIF

     IF oSQLDoctosR:iva_pago!=NIL
        cSubTotalPago:=  AllTrim(Str(oSQLDoctosR:subtotal_iva,15,2))
     ENDIF

     IF nUUIDs > 0
        VirtualXML_Pagos20AddPagoDoctoRelacionado(hPtrXML, ;
            oSQLDoctosR:uuid,;
            ''/*Serie*/,;
            oSQLDoctosR:folio_interno,;
            'MNX','' /*EquivalenciaDR*/,cNumParcialidad,;
            cImportePagado /*ImpSaldoAnt*/,
            cImportePagado /*ImpPagado*/,
            cSaldoInsoluto,cObjetoImpDR )
     ENDIF

     IF oSQLDoctosR:isr_retenido > 0
        VirtualXML_Pagos20AddPagoDoctoRelacionadoRetencionDR(hPtrXML,;
               cSubTotalPago, ; /*BaseDR*/
               '01', ;          /*ImpuestoDR*/
               'Tasa',;         /*TipoFactorDR*/
               '0.12500',;      /*TasaOCuotaDR*/
               AllTrim(Str(oSQLDoctosR:isr_retenido,15,2)) )  /*ImporteDR*/
     ENDIF
     IF nTotalIVA > 0
        VirtualXML_Pagos20AddPagoDoctoRelacionadoTrasladoDR(hPtrXML,;
               cSubTotalPago, ;
               '002', ;
               'Tasa', ;
               '0.160000', cIVAPagado)
     ENDIF
     IF oSQLDoctosR:isr_retenido > 0
        VirtualXML_Pagos20AddPagoImpuestosPRetencionP(hPtrXML ;
               '001',; /*ImpuestoP*/
               AllTrim(Str(oSQLDoctosR:isr_retenido,15,2)) ) /*ImporteP*/
     ENDIF
     IF nTotalIVA > 0
        VirtualXML_Pagos20AddPagoImpuestosPTrasladoP(hPtrXML,;
              cSubTotalPago, ;/* BaseP */
              '002', ; /* ImpuestoP */
              'Tasa', ; /* TipoFactorP */
              '0.160000', ; /* TasaOCuotaP */
              cIVAPagado /* ImporteP */ )
     ENDIF
     oSQLDoctosR:Skip()
  ENDDO

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION ConceptosCfdiGlobal()
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,nTotalIVA,nPosDecimal,cSubTotal,cSQLQuery,cTipoSoftware,cDescrip
  LOCAL cID_NombreSAT,cID_UnidadSAT,nHowChr,nLenChr,cObjetoImp,nTotalBaseIVA,cDescuento

  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
              "id_empresa='" + AppData:cIDCompany + "'"
  cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  nTotalIVA:= 0
  nTotalBaseIVA:= 0
  oSQLDetalle:GoTop()
  cItemSinSAT:= ""
  lHowChr:= .F.
  cObjetoImp:= IF( oSQLFactura:iva>0, "02", "01" )

  oSQLDetalle:GoTop()
  DO WHILE ! oSQLDetalle:Eof()
     IF oSQLDetalle:subtotal<= 0 .OR. oSQLDetalle:precio<=0
        oSQLDetalle:skip()
        LOOP
     ENDIF
     cSQLQuery:= "SELECT id_producto FROM cat_productos_sat WHERE "+;
                 "id_producto='" + AllTrim(oSQLDetalle:clave_sat) + "'"
     cID_NombreSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)

     cSQLQuery:= "SELECT id_unidad FROM cat_unidades_sat WHERE "+;
                 "id_unidad='" + AllTrim(oSQLDetalle:unidad_sat) + "'"
     cID_UnidadSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)

     cDescrip:= AllTrim(oSQLDetalle:nom_item)

     cDescrip:= StrTran( cDescrip, '&', '&amp;' )
     cDescrip:= StrTran( cDescrip, '"', '&quot;' )
     cDescrip:= StrTran( cDescrip, "'", '&apos;' )
     cDescrip:= StrTran( cDescrip, '<', '&lt;' )
     cDescrip:= StrTran( cDescrip, '>', '&gt;' )

     IF oSQLDetalle:descripcion_item!=NIL
        IF !Empty(AllTrim(oSQLDetalle:descripcion_item))
           cDescrip:= cDescrip + " " + AllTrim(oSQLDetalle:descripcion_item)
        ENDIF
     ENDIF

     IF cID_NombreSAT==NIL .OR. cID_UnidadSAT==NIL
        oSQLDetalle:Skip()
        LOOP
     ENDIF

     nLenChr:= Len( AllTrim(cDescrip) )
     IF nLenChr > 1000
        lHowChr:= .T.
     ENDIF

     IF oSQLDetalle:iva_importe > 0
        nImporteConcepto:= oSQLDetalle:subtotal
        nTotalBaseIVA   += oSQLDetalle:subtotal_coniva
        nTotalIVA       += oSQLDetalle:iva_importe
        IF oSQLDetalle:descuento > 0
           cDescuento:= AllTrim(Str(oSQLDetalle:descuento,15,2))
        ELSE
           cDescuento:= ''
        ENDIF
        VirtualXML_AddConcepto_cfdi40(hPtrXML,;
               AllTrim(oSQLDetalle:clave_sat), ;
               AllTrim(oSQLDetalle:id_item), ;
               AllTrim(Str(oSQLDetalle:cantidad,10,2)), ;
               AllTrim(oSQLDetalle:unidad_sat), ;
               AllTrim(oSQLDetalle:unidad), ;
               cDescrip, ;
               AllTrim(Str(oSQLDetalle:precio_iva,15,2)), ;
               AllTrim(Str(oSQLDetalle:subtotal_coniva,15,2)), ;
               cDescuento, ;
               '02' )

        VirtualXML_AddConceptoTraslado_cfdi40(hPtrXML,;
            AllTrim(Str(oSQLDetalle:subtotal_coniva,15,2)),
            '02', ;
            'Tasa', ;
            '0.160000', ;
            AllTrim(Str(oSQLDetalle:iva_importe,15,2)) )
     ELSE
        IF oSQLDetalle:descuento > 0
           cDescuento:= AllTrim(Str(oSQLDetalle:descuento,15,2))
        ELSE
           cDescuento:= ''
        ENDIF
        VirtualXML_AddConcepto_cfdi40(hPtrXML,;
               AllTrim(oSQLDetalle:clave_sat), ;
               AllTrim(oSQLDetalle:id_item), ;
               AllTrim(Str(oSQLDetalle:cantidad,10,2)), ;
               AllTrim(oSQLDetalle:unidad_sat), ;
               AllTrim(oSQLDetalle:unidad), ;
               cDescrip, ;
               AllTrim(Str(oSQLDetalle:precio,15,2)), ;
               AllTrim(Str(oSQLDetalle:subtotal,15,2)), ;
               cDescuento, ;
               '01' )
     ENDIF
     oSQLDetalle:Skip()
  ENDDO

  IF nTotalIVA > 0
     VirtualXML_SetImpuestosInfo_cfdi40(hPtrXML,;
         Numero2String(oSQLFactura:iva),"") /* TotalImpuestosTrasladados=" */

     VirtualXML_AddTraslado_cfdi40(hPtrXML,;
         '002', ;      /* Impuesto */
         'Tasa', ;     /* TipoFactor */
         '0.160000', ; /* TasaOCuota */
         Numero2String(oSQLFactura:iva,2), ;/* Importe */
         Numero2String(nTotalBaseIVA) ) /* Base */
  ENDIF

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarCabeceraAdenda()
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cSchema1,cSchema2,cSchema3,cSchema4,cFechaFactura,cDescuento
  LOCAL cTotales,cDecimales,nPosDecimal,cFolio

  cDescuento:= "0.00"
  IF oSQLFactura:descuentos != NIL
     IF ValType(oSQLFactura:descuentos)="N"
        IF oSQLFactura:descuentos>0
           cDescuento:= AllTrim(Str(oSQLFactura:descuentos,13,2))
        ENDIF
     ENDIF
  ENDIF
  cFechaFactura:= SubStr( DToC(oSQLFactura:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(oSQLFactura:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_factura  ),1,2 )+ "T" + ;
                  oSQLFactura:hora_factura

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
            "Folio=" + AllTrim(oSQLFactura:folio_factura) +" | "+;
            "Serie=LIV | "+;
            "Fecha=" + cFechaFactura+" | "+;
            "SubTotal="  + AllTrim(Str(oSQLFactura:sumatoria,15,2)) + " | "+;
            "Moneda=MXN | " + ;
            "Total=" + AllTrim(Str(oSQLFactura:total,15,2)) +" | "+;
            "TipoDeComprobante="+ AllTrim(oSQLFactura:tipo_comprobante)+" | "+;
            "FormaPago=" + AllTrim(oSQLFactura:forma_pago)  +" | "+;
            "MetodoPago=" + AllTrim(oSQLFactura:metodo_pago) +" | "+;
            "CondicionesDePago="+ AllTrim(oSQLFactura:condiciones_pago)+" | "+;
            "LugarExpedicion="  + oSQLEmpresa:loc_expedicion+ +" | "+;
            "Exportacion=01"

  RETURN cString
  /*
  CFDI40999 - Error no clasificado.: The 'http://www.sat.gob.mx/detallista:ReferenceDate' element is invalid - The value '-  -' is invalid according to its datatype 'http://www.w3.org/2001/XMLSchema:date' - The string '- -' is not a valid Date value.
  */

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION CrearAdendaLiverpool()
/*-----------------------------------------------------------------------------------------------*/
  LOCAL hAdenda,cString,cFechaDeOrden,cFechaRecibo,nFila,cID_LiverPool,cSQLQuery
  LOCAL nTotal,hItem

  cFechaDeOrden:= SubStr( DToC(oSQLFactura:fecha_orden ),7,4 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_orden),4,2 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_orden),1,2 )
  cFechaRecibo:=  SubStr( DToC(oSQLFactura:fecha_recibo),7,4 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_recibo),4,2 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_recibo),1,2 )

  hNode:= xml_node_create(hPtrXML, "cfdi:Comprobante/cfdi:Complemento", cString, "")

  cString:= "type=SimpleInvoiceType|"+;
            "contentVersion=1.3.1|"+;
            "documentStructureVersion=AMC8.1|"+;
            "documentStatus=ORIGINAL"

  hAdenda:= xml_node_create(hNode, "detallista:detallista", cString, "")

  cString:= "detallista:entityType /= INVOICE "
  xml_node_create(hAdenda, "detallista:requestForPaymentIdentification", cString, "")

  cString:= "code=ZZZ|detallista:text/="+ Num2Letras(oSQLFactura:total,2)
  xml_node_create(hAdenda, "detallista:specialInstruction", cString, "")

  cString:= "type=ON| /="+AllTrim(oSQLFactura:numero_orden)
  xml_node_create(hAdenda, "detallista:orderIdentification/detallista:referenceIdentification", cString, "")

  cString:= "/=" + cFechaDeOrden
  xml_node_create(hAdenda, "detallista:orderIdentification/detallista:ReferenceDate", cString, "")

  cString= "type=ACE"
  xml_node_create(hAdenda, "detallista:AdditionalInformation/detallista:referenceIdentification", cString, "")

  cString:= "detallista:referenceIdentification /= "+oSQLFactura:numero_recibo+"|"+;
            "detallista:ReferenceDate /= "+ cFechaRecibo
  xml_node_create(hAdenda, "detallista:DeliveryNote", cString, "")

  cString:= "detallista:gln /= 7504000107903"
  xml_node_create(hAdenda, "detallista:buyer", cString, "")

  cString:= "detallista:text /= 0101"
  xml_node_create(hAdenda, "detallista:buyer/detallista:contactInformation/detallista:personOrDepartmentName", cString, "")

  cString:= "detallista:gln /= 0000000146630" // ID Sra Aurora
  xml_node_create(hAdenda, "detallista:seller", cString, "")

  cString:= "type=SELLER_ASSIGNED_IDENTIFIER_FOR_A_PARTY| /= 146630"
  xml_node_create(hAdenda, "detallista:seller/detallista:alternatePartyIdentification", cString, "")

  cString:= "settlementType=OFF_INVOICE|allowanceChargeType=ALLOWANCE_GLOBAL"
  xml_node_create(hAdenda, "detallista:allowanceCharge", cString, "")

  cString:= "detallista:specialServicesType /= AJ "
  xml_node_create(hAdenda, "detallista:allowanceCharge--", cString, "")

  cString:= "base=INVOICE_VALUE| detallista:percentage/=0.00"
  xml_node_create(hAdenda, "detallista:allowanceCharge/detallista:monetaryAmountOrPercentage/detallista:rate", cString, "")

  nFila:= 0
  nTotal:= 0
  oSQLDetalle:GoTop()
  DO WHILE ! oSQLDetalle:Eof()
     ++nFila
     cString:= "type=SimpleInvoiceLineItemType|number="+AllTrim(Str(nFila))
     hItem:= xml_node_create(hAdenda, "detallista:lineItem", cString, "")

     cString:= "detallista:gtin /= 0101010101010" //+AllTrim(oSQLDetalle:id_item)
     xml_node_create(hItem, "detallista:tradeItemIdentification", cString, "")

     cString:= "type=SUPPLIER_ASSIGNED| /= 0101010101010" // +AllTrim(oSQLDetalle:id_item)
     xml_node_create(hItem, "detallista:alternateTradeItemIdentification", cString, "")

     cString:= "language=ES"
     xml_node_create(hItem, "detallista:tradeItemDescriptionInformation", cString, "")

     cString:= "detallista:longText /= "+AllTrim(oSQLDetalle:nom_item)
     xml_node_create(hItem, "detallista:tradeItemDescriptionInformation--", cString, "")

     cString:= "unitOfMeasure=SERV| /= "+AllTrim(Str(oSQLDetalle:cantidad))
     xml_node_create(hItem, "detallista:invoicedQuantity", cString, "")

     cString:= "detallista:Amount /= "+ AllTrim(Str(oSQLDetalle:precio,15,2))
     xml_node_create(hItem, "detallista:grossPrice", cString, "")

     cString:= "detallista:Amount /= "+AllTrim(Str(oSQLDetalle:precio,15,2))
     xml_node_create(hItem, "detallista:netPrice", cString, "")

     cString:= "detallista:Amount /= "+AllTrim(Str(oSQLDetalle:subtotal,15,2))
     xml_node_create(hItem, "detallista:totalLineAmount/detallista:grossAmount", cString, "")

     cString:= "detallista:Amount /= "+AllTrim(Str(oSQLDetalle:subtotal,15,2))
     xml_node_create(hItem, "detallista:totalLineAmount/detallista:netAmount", cString, "")

     oSQLDetalle:Skip()
  ENDDO

  cString:= "detallista:Amount /= "+AllTrim(Str(oSQLFactura:total,14,2))
  xml_node_create(hAdenda, "detallista:totalAmount", cString, "")

  // Estos datos finales del Complemento no sé de donde salen :-(
  cString:= "allowanceOrChargeType=ALLOWANCE"
  xml_node_create(hAdenda, "detallista:TotalAllowanceCharge", cString, "")

  cString:= "detallista:specialServicesType /= AA | detallista:Amount /= 0.00"
  xml_node_create(hAdenda, "detallista:TotalAllowanceCharge--", cString, "")

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
FUNCTION Generar_QR( cFileImg, cString )
/*-----------------------------------------------------------------------------------------------*/
  STATIC qrDLL, nResp

  IF !FILE( Application:cDirectory + "\QRCodelib.Dll")
     Wait_Off()
     MsgStop( "No Existe la libreria para generar el QR" )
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
