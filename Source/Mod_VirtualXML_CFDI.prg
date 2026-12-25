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

STATIC hPtrXML,hNode,oSQLComplePagos,cItemSinSAT,cCuentaPredial

/*-----------------------------------------------------------------------------------------------*/
FUNCTION VXml_CFDI( Self AS CLASS TFormFacturaSIA, nRecord )
  LOCAL cMes_Anio,cSerieFactura,cFechaFactura,cString,cNombre,cRFC,nSellado,cPAC,cRuta,nPos
  LOCAL cFileQR,cFileXML,cFilePDF,cFileTMP,cDirTMP,cDirXML,cDirPDF,cXMLSellado,hXML,hDR
  LOCAL cCuentaDePago,cDescuento,cCondicionesPago,lSeTimbro,aCFDI,cErrorTimbrado,nHandle,nPos2
  LOCAL lValidarXML,nTotalCargos,nTotalAbonos,nTotalSaldos,nParcialidad,cAbonos,cFileTest,cFolioInterno
  LOCAL cSubTotal,cTotal,x,cUserXML_PAC,cUserDemo,cMsgError,cDisposicion,cNorma,cLeyenda,lSQLSuccess
  LOCAL aUUIDRel,cUUIDSust:= ""

  // Fecha de emision de mas de 70 horas: actualizar a ahora o no timbrar.
  // cUUIDSust: si es un REP sustituto, UUID del REP original (relacion 04).
  IF !FechaEmisionAlDia( Self, @cUUIDSust )
     RETURN .F.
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
  IF nRecord != NIL
     IF nRecord>0
        // ::oSQLHistorico:GoTo(nRecord)
     ENDIF
  ENDIF
  cMes_Anio:= Upper( CMonth( ::oSQLHistorico:fecha_factura) ) + "_" + ;
             StrZero( YEAR( ::oSQLHistorico:fecha_factura), 4 )

  cDirXML:= SetGetDirXML( cMes_Anio )
  cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
  cDirTMP:= SetGetDirTMP( cMes_Anio )

  cSerieFactura:= "" // IF( ::oSQLHistorico:serie != NIL, AllTrim( ::oSQLHistorico:serie ), "" )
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
  cItemSinSAT:= ""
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
          Wait_Off()
     MsgBoxOG( "CFDI Incorrecto!","Verifique el folio de la factura", "EL FOLIO DE LA FACTURA ES INVALIDO" )
     RETURN .F.
  ENDIF
  IF cFechaFactura==NIL
          Wait_Off()
     MsgBoxOG( "CFDI Incorrecto!","Verifique la fecha de la factura", "LA FECHA DE LA FACTURA ES INVALIDA" )
     RETURN .F.
  ENDIF
  IF cSubTotal==NIL
          Wait_Off()
     MsgBoxOG( "CFDI Incorrecto!","Verifique el subtotal de la factura", "SUBTOTAL INCORRECTO" )
     RETURN .F.
  ENDIF
  IF cTotal==NIL
          Wait_Off()
     MsgBoxOG( "CFDI Incorrecto!","Verifique el total de la factura", "TOTAL INCORRECTO" )
     RETURN .F.
  ENDIF
  IF ::oSQLHistorico:tipo_comprobante==NIL
          Wait_Off()
     MsgBoxOG( "CFDI Incorrecto!","Verifique el tipo de comprobante de la factura", "TIPO DE COMPROBANTE INCORRECTO" )
     RETURN .F.
  ENDIF
  IF ::oSQLHistorico:tipo_comprobante!='P'
     IF ::oSQLHistorico:forma_pago==NIL
          Wait_Off()
        MsgBoxOG( "CFDI Incorrecto!","Verifique la forma de pago de la factura", "FORMA DE PAGO INCORRECTO" )
        RETURN .F.
     ENDIF
  ENDIF
  IF ::oSQLHistorico:tipo_comprobante!='P'
     IF ::oSQLHistorico:metodo_pago==NIL
          Wait_Off()
        MsgBoxOG( "CFDI Incorrecto!","Verifique el método de pago de la factura", "METODO DE PAGO INCORRECTO" )
        RETURN .F.
     ENDIF
  ENDIF
  IF ::oSQLEmpresas:loc_expedicion==NIL
     Wait_Off()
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

  LogFile( cUserXML_PAC + "-" + cUserDemo )

  VXml_SetUserInfo(hPtrXML,cUserXML_PAC,cUserDemo)

  // RFC fiscal del emisor: certificado CSD; si no se puede leer, cat_empresas.nif.
  cRFC:= RfcEmisorFiscal()
  cNombre:= AllTrim(::oSQLEmpresas:nombre)

   /* datos del emisor */
  VXml_SetEmisorInfo_cfdi40(hPtrXML,cRFC,cNombre,AllTrim(::oSQLEmpresas:regimen_fiscal),"")

  // Publico en general (XAXX010101000): el SAT pide regimen 616, uso S01 y como
  // domicilio el lugar de expedicion. Antes se mandaba lo de la factura y, si el
  // regimen venia vacio, el PAC rechazaba (falta RegimenFiscalReceptor, MOEL 2026-12-12).
  IF Upper( AllTrim( hb_ValToStr( ::oSQLHistorico:rfc_cliente ) ) ) == "XAXX010101000"
     VXml_SetReceptorInfo_cfdi40(hPtrXML,;
                                 "XAXX010101000",;
                                 AllTrim(::oSQLHistorico:nom_cliente),"","",;
                                 "S01",;
                                 IIF( Empty( hb_ValToStr( ::oSQLHistorico:codpos_cliente ) ) .OR. ;
                                      AllTrim( hb_ValToStr( ::oSQLHistorico:codpos_cliente ) ) == "0" .OR. ;
                                      hb_ValToStr( ::oSQLHistorico:codpos_cliente ) == "NIL", ;
                                      AllTrim( ::oSQLEmpresas:loc_expedicion ), ;
                                      AllTrim( ::oSQLHistorico:codpos_cliente ) ),;
                                 "616")
  ELSE
  VXml_SetReceptorInfo_cfdi40(hPtrXML,;
                                 AllTrim(::oSQLHistorico:rfc_cliente),;
                                 AllTrim(::oSQLHistorico:nom_cliente),"","",;
                                 AllTrim(::oSQLHistorico:uso_cfdi),;
                                 ::oSQLHistorico:codpos_cliente,;
                                 ::oSQLHistorico:regimen_receptor)
  ENDIF

  IF ::oSQLHistorico:tipo_comprobante=='P'
     FormarXMLPagos(Self)
  ELSE
     IF AllTrim(::oSQLHistorico:tipo_cfdi)   == "Global" .AND. ;
        AllTrim(::oSQLHistorico:tipo_factura)== "Global" .AND. ;
        AllTrim(::oSQLHistorico:rfc_cliente) == "XAXX010101000" // Ventas del Día
        cString:= FormarXMLGlobal(Self)
     ELSEIF AllTrim(::oSQLHistorico:tipo_cfdi) == "Normal"
        IF At("XAXX010101000",::oSQLHistorico:rfc_cliente) > 0  .AND. ;
           At("GENERAL",::oSQLHistorico:nom_cliente) > 0
           cString:= FormarXMLGlobal(Self)
        ELSE
           FormarXMLBasico(Self)
        ENDIF
     ELSE
        FormarXMLBasico(Self)
     ENDIF
  ENDIF
  IF AllTrim(::oSQLHistorico:tipo_cfdi)=="Global" .AND. ;
     AllTrim(::oSQLHistorico:tipo_factura)=="Global" .AND. ;
     AllTrim(::oSQLHistorico:rfc_cliente)=="XAXX010101000" // Ventas del Día
     ConceptosGlobal(Self)
  ELSE
     IF ::oSQLHistorico:tipo_comprobante=='P'
        CrearConceptosDePagos(Self)
     ELSE
        CrearConceptos(Self)
        IF ::oSQLHistorico:fieldExist("tipo_adenda")
           IF ::oSQLHistorico:tipo_adenda!=NIL
              IF AllTrim(::oSQLHistorico:tipo_adenda)=="Liverpool"
                 AdendaLiverpool(Self)
              ENDIF
           ENDIF
        ENDIF
     ENDIF
  ENDIF

  oSQLComplePagos:GoTop()
  IF AllTrim(::oSQLHistorico:tipo_comprobante) != "P"
     IF oSQLComplePagos:RecCount() > 0
        // Un UUID una sola vez: una NC puede tener varios conceptos (renglones)
        // sobre la misma factura.
        aUUIDRel:= {}
        DO WHILE !oSQLComplePagos:EoF()
           IF !Empty( oSQLComplePagos:uuid ) .AND. ;
              AScan( aUUIDRel, Upper( AllTrim( oSQLComplePagos:uuid ) ) ) == 0
              AAdd( aUUIDRel, Upper( AllTrim( oSQLComplePagos:uuid ) ) )
              VXml_AddCfdiRelacionados_cfdi40(hPtrXML,oSQLComplePagos:tipo_relacion_cfdi,AllTrim(oSQLComplePagos:uuid) )
           ENDIF
           oSQLComplePagos:Skip()
        ENDDO
     ENDIF
  ELSEIF !Empty( cUUIDSust )
     // REP sustituto: relacion 04 con el REP original.
     VXml_AddCfdiRelacionados_cfdi40( hPtrXML, "04", cUUIDSust )
  ENDIF
  oSQLComplePagos:= NIL

  IF AllTrim(::oSQLEmpresas:nif)=="RRU250415769"
     IF At("</Disposicion",::oSQLHistorico:notas)>0
        nPos:= At("</Norma:",AllTrim(::oSQLHistorico:notas) )
        IF nPos > 0
           cDisposicion:= SubStr(AllTrim(::oSQLHistorico:notas),15,nPos-15)

           nPos2:= At("</Leyenda:",AllTrim(::oSQLHistorico:notas))
           cNorma:= SubStr(AllTrim(::oSQLHistorico:notas),nPos+8,nPos2-30)

           cLeyenda:= SubStr(AllTrim(::oSQLHistorico:notas),nPos2+10)

           VXml_SetLeyendasFiscales10(hPtrXML,cDisposicion,cNorma,cLeyenda)
        ENDIF
     ENDIF
  ENDIF

  // Articulos sin clave SAT o sin unidad SAT: avisar y no timbrar.
  IF ValType( cItemSinSAT ) == "C" .AND. !Empty( cItemSinSAT )
     Wait_Off()
     MsgMemo( cItemSinSAT, "ERROR! Conceptos sin Definición de Clave o Unidad SAT", .F. )
     RETURN .F.
  ENDIF

  nSellado:= VXml_ProcesaDocumento(hPtrXML, ;
             AllTrim( ::oSQLEmpresas:file_cer), ;
             AllTrim( ::oSQLEmpresas:file_key),;
             AllTrim( ::oSQLEmpresas:password_cer), ;
             cFileXML)

  AppData:cErrorTimbrar:= ""
  Wait_Off()
  IF nSellado != 0
     cMsgError:= VXml_GetValue(hPtrXML,2)
     cMsgError:= SubStr(cMsgError, At("|*|Msg|",cMsgError) )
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

     //--------------------------------------------------------------------------
     // El PAC YA timbro el CFDI.
     // A partir de este punto NO debemos volver a enviarlo al PAC.
     // El XML timbrado ya se encuentra guardado en cFileXML.
     //--------------------------------------------------------------------------

     AppData:oMySQLMain:lDisplayErrors:= .F.

     lSQLSuccess:= AppData:oMySQLMain:Execute( cString )

     AppData:oMySQLMain:lDisplayErrors:= .T.

     //-----------------------------------------------------------------------
     // Si fallo MariaDB, recuperar conexion y reconstruir UNICAMENTE
     // los datos fiscales desde el XML ya timbrado.
     //-----------------------------------------------------------------------
     IF ! lSQLSuccess

         //-----------------------------------------------------------------------
         // Execute() ya provocó CheckError() y éste ya intentó recuperar
         // la conexión durante 30 intentos.
         //
         // Si después de esos intentos la conexión ya está disponible,
         // recuperamos desde el XML timbrado.
         //-----------------------------------------------------------------------
         IF PingSesionBD()

            lSQLSuccess := RecuperarTimbradoXML( Self, cFileXML )

         ENDIF

     ENDIF

     //-----------------------------------------------------------------------
     // El CFDI ya esta timbrado, pero MariaDB no pudo actualizarse.
     //-----------------------------------------------------------------------
     IF ! lSQLSuccess

        AvisoGrande( "El CFDI fue TIMBRADO correctamente." + CRLF + CRLF + ;
                 "Folio: " + AllTrim( ::oSQLHistorico:folio_factura ) + CRLF + ;
                 "UUID: " + AllTrim( aCFDI[7] ) + CRLF + ;
                 "Fecha: " + AllTrim( aCFDI[8] ) + CRLF + CRLF + ;
                 "No fue posible actualizar los datos fiscales en MariaDB." + CRLF + ;
                 "El XML timbrado permanece guardado para su recuperación.", ;
                 "CFDI timbrado - Actualización pendiente" )

        VXml_Free( hPtrXML )

        RETURN .F.
     ELSE
        // Copia del XML timbrado en la BD (bytes del PAC, verificada por largo).
        GuardarXmlPac( "facturas_historico", ::oSQLHistorico:folio_factura, AppData:cIDCompany, hb_MemoRead( cFileXML ) )
        // REP: marcar TIMBRADO sus pagos de CxC (no hace nada si no es REP de CxC; avisa si falla).
        ActualizarPagosCxCDeREP( aCFDI[7], .T. )
        // Liberar la DLL tarda unos segundos (4 s medidos): se hace con aviso y antes
        // de la ventana de resultado; despues de ella la pantalla se veia congelada.
        // nSellado no se libera: es el codigo de resultado (aqui 0), no un puntero.
        Wait_On( "Timbrado correcto. Terminando... un momento, por favor" )
        VXml_Free( hPtrXML )
        Wait_Off()
        // Resultado con la ventana grande (ModConfirmarAccion), igual que con SW.
        IF !TimbrarSilencioso()
           ResultadoTimbradoCFDI( ::oSQLHistorico, ::oSQLHistorico:folio_factura, aCFDI[7], ;
                                  ::oSQLHistorico:rfc_cliente, aCFDI[8], cUserDemo == "demo", "VirtualXML" )
        ENDIF
     ENDIF
  ENDIF

RETURN .T.

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarXMLBasico(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cSchema1,cSchema2,cSchema3,cSchema4,cFechaFactura,cDescuento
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
  IF ::oSQLHistorico:isr_retenido!=NIL .AND. ::oSQLHistorico:retener_isr!=NIL
     IF ::oSQLHistorico:isr_retenido > 0 .OR. ::oSQLHistorico:retener_isr > 0
        cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
        cTotal   := Numero2String(::oSQLHistorico:total,2)
     ELSE
        IF ::oSQLHistorico:descuentos > 0
           cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
           cTotal   := Numero2String((::oSQLHistorico:sumatoria-::oSQLHistorico:descuentos)+::oSQLHistorico:iva,2)
        ELSE
           cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
           cTotal   := Numero2String((::oSQLHistorico:sumatoria-::oSQLHistorico:descuentos)+::oSQLHistorico:iva,2)
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLHistorico:descuentos > 0
        cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
        cTotal   := Numero2String((::oSQLHistorico:sumatoria-::oSQLHistorico:descuentos)+::oSQLHistorico:iva,2)
     ELSE
        cSubTotal:= Numero2String(::oSQLHistorico:sumatoria,2)
        cTotal   := Numero2String((::oSQLHistorico:sumatoria-::oSQLHistorico:descuentos)+::oSQLHistorico:iva,2)
     ENDIF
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

  cSerie:= ''
  IF ::oSQLHistorico:fieldExist("tipo_adenda")
     IF ::oSQLHistorico:tipo_adenda!=NIL
        IF AllTrim(::oSQLHistorico:tipo_adenda)=="Liverpool"
           cSerie:= 'LIV'
        ENDIF
     ENDIF
  ENDIF
  cFolioFactura   := AllTrim(::oSQLHistorico:folio_factura)
  cFormaPago      := AllTrim(::oSQLHistorico:forma_pago)
  cMetodoPago     := AllTrim(::oSQLHistorico:metodo_pago)
  cCondicionPago  := AllTrim(::oSQLHistorico:condiciones_pago)
  cTipoComprobante:= AllTrim(::oSQLHistorico:tipo_comprobante)
  cLugarExpedicion:= AllTrim(::oSQLEmpresas:loc_expedicion)

  VXml_SetComprobanteInfo_cfdi40(hPtrXML,;
                                       cSerie,cFolioFactura,cFechaFactura,;
                                       cFormaPago,cCondicionPago,;
                                       cSubTotal,cDescuento,"MXN","1",cTotal,;
                                       cTipoComprobante,cMetodoPago,cLugarExpedicion,"","01")

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarXMLPagos(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cFechaFactura,cDescuento
  LOCAL cTotales,cDecimales,nPosDecimal,cSubTotal,cTotal
  LOCAL cFolioFactura,cFormaPago,cMetodoPago,cCondicionPago,cTipoComprobante
  LOCAL cLugarExpedicion,cSerie

  cFechaFactura:= SubStr( DToC(::oSQLHistorico:fecha_factura  ),7,4 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_factura  ),1,2 )+ "T" + ::oSQLHistorico:hora_factura

  cSerie          := ''
  /*
  IF ::oSQLHistorico:fieldExist("tipo_adenda")
     IF ::oSQLHistorico:tipo_adenda!=NIL
        IF AllTrim(::oSQLHistorico:tipo_adenda)=="Liverpool"
           cSerie:= 'LIV'
        ENDIF
     ENDIF
  ENDIF
  */
  cFolioFactura   := AllTrim(::oSQLHistorico:folio_factura)
  cTipoComprobante:= "P"
  cLugarExpedicion:= AllTrim(::oSQLEmpresas:loc_expedicion)
  cDescuento      := ""
  cSubTotal       := AllTrim(Str(::oSQLHistorico:sumatoria,15,2))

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

   RETURN NIL


/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarXMLGlobal(Self)  // Ventas del Día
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

   VXml_SetComprobanteInfo_cfdi40(hPtrXML,;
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
   VXml_SetInformacionGlobal_cfdi40(hPtrXML,cPeriodo,cMes,cAnio)

   /* datos del receptor, para publico en general RFC: XAXX010101000, nombre: "PUBLICO EN GENERAL" uso cfdi: "S01" y el mismo CP que emision del CFDI   */
   // VXml_SetReceptorInfo_cfdi40(hPtrXML,"XAXX010101000","PUBLICO EN GENERAL","","","S01",::oSQLHistorico:codpos_cliente,"616")

 RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION FormarXMLPublico(Self)  // Ventas al Publico en General
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,cAnio,cMes,cPeriodo
  LOCAL cSubTotal,cTotal

  IF AllTrim(::oSQLHistorico:tipo_cfdi) == "Cliente" .OR. ;
     AllTrim(::oSQLHistorico:rfc_cliente)=="XAXX010101000"

     VXml_SetReceptorInfo_cfdi40(hPtrXML,"XAXX010101000","PONER CUALQUIER NOMBRE AQUI","","","S01","07270","616")

  ENDIF

  RETURN NIL

//-----------------------------------------------------------------------------------------------
// Traslados de IVA del comprobante, uno por tasa de los conceptos. Con una sola
// tasa se usan el IVA del documento y la base acumulada (como antes, solo que con
// la tasa real); con varias, la suma de cada tasa.
//------------------------------------------------------------------------------
STATIC FUNCTION TrasladosIVAComprobante( hPtrXML, hTasasIVA, nIVADocto, nTotalBaseIVA )

   LOCAL cTasa, aTasa

   IF Len( hTasasIVA ) <= 1
      cTasa := IIF( Len( hTasasIVA ) == 1, hb_HKeyAt( hTasasIVA, 1 ), "0.160000" )
      VXml_AddTraslado_cfdi40( hPtrXML, "002", "Tasa", cTasa, ;
                               Numero2String( nIVADocto ), Numero2String( nTotalBaseIVA ) )
   ELSE
      FOR EACH cTasa IN hb_HKeys( hTasasIVA )
         aTasa := hTasasIVA[ cTasa ]
         VXml_AddTraslado_cfdi40( hPtrXML, "002", "Tasa", cTasa, ;
                                  Numero2String( aTasa[ 2 ] ), Numero2String( aTasa[ 1 ] ) )
      NEXT
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION CrearConceptos( Self )
//-----------------------------------------------------------------------------------------------

   LOCAL cString,nTotalIVA,nPosDecimal,cSubTotal,cSQLQuery,cTipoSoftware,cDescrip
   LOCAL cID_NombreSAT,cID_UnidadSAT,nHowChr,nLenChr,nTotalDocto,nTotalISR,nTotalBase
   LOCAL nTotalBaseIVA,nTasaIVA,nSubTotalCFDI,cObjetoImp,cDescuento,cClaveProdServ,cTipoFactor
   LOCAL cCantidad,cClaveUnidad,cDescripcion,cUnidad,cValorUnitario,cImporte,cBase,cImpuesto
   LOCAL cTasaOCuota,nImporteConcepto,cNoIdentificacion,nTotalSinIVA,lHaySinIVA,lImporteCero
   LOCAL cClaveSAT,cUnidadSAT,cNombreItem,cIdItem,cUnidadItem
   LOCAL nIVAPorciento
   LOCAL cArticulo
   LOCAL hTasasIVA := { => }

   cSQLQuery := "SELECT tipo_factura FROM cat_empresas WHERE " + ;
                "id_empresa='" + AppData:cIDCompany + "'"

   cTipoSoftware := AppData:oMySQLMain:QueryValue( cSQLQuery )

   nTotalBaseIVA := 0
   nTotalIVA := 0
   nTotalDocto := 0
   nTotalISR := 0
   nTotalBase := 0
   cItemSinSAT := ""

   ::oSQLDetalleMain:GoTop()

   nSubTotalCFDI := 0
   nTotalSinIVA := 0
   lHaySinIVA := .F.

   DO WHILE ! ::oSQLDetalleMain:Eof()

      // Renglon sin IVA con importe 0 (articulo con precio cero en el ticket de SIA): no va en el
      // XML. El SAT exige ValorUnitario > 0 en Ingreso/Egreso (CFDI40166) y Base > 0 (CFDI40174);
      // no cambia ningun total del comprobante (2026-12-22, B00047793).
      IF ::oSQLDetalleMain:iva_importe <= 0 .AND. Round( ::oSQLDetalleMain:subtotal, 2 ) <= 0
         ::oSQLDetalleMain:Skip()
         LOOP
      ENDIF

      // ----------------------------------------------------------------
      // Normalizar campos SQL que pueden contener NULL.
      // Nunca enviar NIL a AllTrim().
      // ----------------------------------------------------------------
      cClaveSAT := ""
      cUnidadSAT := ""
      cNombreItem := ""
      cIdItem := ""
      cUnidadItem := ""
      nIVAPorciento := 0

      // NIL -> "", numero 0 -> "", otro numero -> texto (TextoCFDI).
      cClaveSAT   := TextoCFDI( ::oSQLDetalleMain:clave_sat )
      cUnidadSAT  := TextoCFDI( ::oSQLDetalleMain:unidad_sat )

      IF ValType( ::oSQLDetalleMain:nom_item ) == "C"
         cNombreItem := AllTrim( ::oSQLDetalleMain:nom_item )
      ENDIF

      cIdItem     := TextoCFDI( ::oSQLDetalleMain:id_item )
      cUnidadItem := TextoCFDI( ::oSQLDetalleMain:unidad )

      IF Empty( cClaveSAT ) .OR. Empty( cUnidadSAT )
         cArticulo := AllTrim( cIdItem + " " + cNombreItem )
         IF Empty( cClaveSAT )
            cItemSinSAT += "El artículo " + cArticulo + " no tiene clave SAT" + CRLF + CRLF
         ENDIF
         IF Empty( cUnidadSAT )
            cItemSinSAT += "El artículo " + cArticulo + " no tiene clave de unidad SAT" + CRLF + CRLF
         ENDIF
      ENDIF

      IF ValType( ::oSQLDetalleMain:iva_porciento ) == "N"
         nIVAPorciento := ::oSQLDetalleMain:iva_porciento
      ENDIF

      // ----------------------------------------------------------------
      // Validar Clave SAT.
      // ----------------------------------------------------------------
      cSQLQuery := "SELECT id_producto FROM cat_productos_sat WHERE " + ;
                   "id_producto='" + cClaveSAT + "'"

      cID_NombreSAT := AppData:oMySQLMain:QueryValue( cSQLQuery )

      // ----------------------------------------------------------------
      // Validar Unidad SAT.
      // ----------------------------------------------------------------
      cSQLQuery := "SELECT id_unidad FROM cat_unidades_sat WHERE " + ;
                   "id_unidad='" + cUnidadSAT + "'"

      cID_UnidadSAT := AppData:oMySQLMain:QueryValue( cSQLQuery )

      // ----------------------------------------------------------------
      // Descripción.
      // ----------------------------------------------------------------
      cDescrip := cNombreItem

      IF ::oSQLDetalleMain:descripcion_item != NIL

         IF ValType( ::oSQLDetalleMain:descripcion_item ) == "C"

            IF ! Empty( AllTrim( ::oSQLDetalleMain:descripcion_item ) )
               cDescrip := cDescrip + " " + ;
                           AllTrim( ::oSQLDetalleMain:descripcion_item )
            ENDIF

         ENDIF

      ENDIF

      cDescrip := StrTran( cDescrip, '&', '&amp;' )
      cDescrip := StrTran( cDescrip, '"', '&quot;' )
      cDescrip := StrTran( cDescrip, "'", '&apos;' )
      cDescrip := StrTran( cDescrip, '<', '&lt;' )
      cDescrip := StrTran( cDescrip, '>', '&gt;' )

      IF cID_NombreSAT == NIL .OR. cID_UnidadSAT == NIL

         IF cID_NombreSAT == NIL
            cID_NombreSAT := "  <*NO EXISTE EN CATALOGO DEL SAT*>"
         ELSE
            cID_NombreSAT := ""
         ENDIF

         IF cID_UnidadSAT == NIL
            cID_UnidadSAT := "  <*NO EXISTE EN CATALOGO DEL SAT*>"
         ELSE
            cID_UnidadSAT := ""
         ENDIF

      ENDIF

      nLenChr := Len( AllTrim( cDescrip ) )

      cObjetoImp := '02'
      cDescuento := ""

      cClaveProdServ := cClaveSAT
      cNoIdentificacion := cIdItem
      cCantidad := Numero2String( ::oSQLDetalleMain:cantidad, 2 )
      cClaveUnidad := cUnidadSAT
      cUnidad := cUnidadItem
      cDescripcion := cDescrip
      nImporteConcepto := ::oSQLDetalleMain:subtotal

      // ----------------------------------------------------------------
      // Concepto con IVA.
      // ----------------------------------------------------------------
      IF ::oSQLDetalleMain:iva_importe > 0 .AND. nIVAPorciento > 0

         nTotalIVA += ::oSQLDetalleMain:iva_importe

         cObjetoImp := '02'
         cValorUnitario := Numero2String( ::oSQLDetalleMain:precio_iva, 2 )
         cImporte := Numero2String( ::oSQLDetalleMain:subtotal_coniva, 2 )

         IF ::oSQLDetalleMain:descuento > 0

            IF ! Empty( ::oSQLHistorico:folio_venta ) .AND. ;
               ::oSQLHistorico:total_venta > 0

               nImporteConcepto := ::oSQLDetalleMain:subtotal
               cDescuento := Numero2String( ::oSQLDetalleMain:descuento, 2 )
               cImporte := Numero2String( nImporteConcepto, 2 )

            ELSE

               nImporteConcepto := ::oSQLDetalleMain:subtotal_coniva
               cDescuento := Numero2String( ::oSQLDetalleMain:descuento, 2 )
               cImporte := Numero2String( nImporteConcepto, 2 )

            ENDIF

         ELSE

            IF ::oSQLDetalleMain:retener_isr > 0 .AND. ;
               ::oSQLDetalleMain:isr_retenido > 0

               cValorUnitario := Numero2String( ::oSQLDetalleMain:precio, 2 )
               cImporte := Numero2String( nImporteConcepto, 2 )

            ENDIF

         ENDIF

      ELSE

         cValorUnitario := Numero2String( ::oSQLDetalleMain:precio, 2 )
         cImporte := Numero2String( nImporteConcepto, 2 )

         IF ::oSQLDetalleMain:descuento > 0
            cDescuento := Numero2String( ::oSQLDetalleMain:descuento, 2 )
         ENDIF

      ENDIF

      // Renglon sin IVA con importe 0 (articulo con precio cero en el ticket de SIA): el SAT
      // no acepta Traslado con Base 0 (CFDI40174). Va con ObjetoImp 01 y sin traslado (2026-12-21).
      lImporteCero := ( ::oSQLDetalleMain:iva_importe <= 0 .AND. Round( ::oSQLDetalleMain:subtotal, 2 ) <= 0 )
      IF lImporteCero
         cObjetoImp := '01'
      ENDIF

      VXml_AddConcepto_cfdi40( hPtrXML, ;
                               cClaveProdServ, ;
                               cNoIdentificacion, ;
                               cCantidad, ;
                               cClaveUnidad, ;
                               cUnidad, ;
                               cDescripcion, ;
                               cValorUnitario, ;
                               cImporte, ;
                               cDescuento, ;
                               cObjetoImp )

      // ----------------------------------------------------------------
      // Tasa IVA.
      // ----------------------------------------------------------------
      nTasaIVA := 0

      IF nIVAPorciento > 1
         nTasaIVA := nIVAPorciento / 100
      ELSE
         nTasaIVA := nIVAPorciento
      ENDIF

      // ----------------------------------------------------------------
      // Traslado IVA del concepto.
      // ----------------------------------------------------------------
      IF ::oSQLDetalleMain:iva_importe > 0

         nTotalIVA += ::oSQLDetalleMain:iva_importe

         IF ::oSQLDetalleMain:retener_isr > 0 .AND. ;
            ::oSQLDetalleMain:isr_retenido > 0

            nTotalBaseIVA += nImporteConcepto
            nTotalDocto += nImporteConcepto

            cBase := AllTrim( Str( nImporteConcepto, 15, 3 ) )
            cImpuesto := "002"
            cTipoFactor := "Tasa"
            cTasaOCuota := Numero2String( nTasaIVA, 6 )
            cImporte := Numero2String( ::oSQLDetalleMain:iva_importe, 2 )

         ELSE

            IF ::oSQLDetalleMain:descuento > 0

               nTotalBaseIVA += ::oSQLDetalleMain:subtotal_descuentos
               nTotalDocto += ::oSQLDetalleMain:subtotal_descuentos

               cBase := AllTrim( Str( ::oSQLDetalleMain:subtotal_descuentos, 15, 2 ) )
               cImpuesto := "002"
               cTipoFactor := "Tasa"
               cTasaOCuota := Numero2String( nTasaIVA, 6 )
               cImporte := Numero2String( ::oSQLDetalleMain:iva_importe, 2 )

            ELSE

               nTotalBaseIVA += ::oSQLDetalleMain:subtotal_coniva
               nTotalDocto += ::oSQLDetalleMain:subtotal_coniva

               cBase := AllTrim( Str( ::oSQLDetalleMain:subtotal_coniva, 15, 2 ) )
               cImpuesto := "002"
               cTipoFactor := "Tasa"
               cTasaOCuota := Numero2String( nTasaIVA, 6 )
               cImporte := Numero2String( ::oSQLDetalleMain:iva_importe, 2 )

            ENDIF

         ENDIF

         // Base e IVA por tasa: el traslado del comprobante usa las mismas tasas
         // que los conceptos (antes 0.160000 fijo: CFDI40218 con IVA 8%).
         IF ! hb_HHasKey( hTasasIVA, cTasaOCuota )
            hTasasIVA[ cTasaOCuota ] := { 0, 0 }
         ENDIF
         hTasasIVA[ cTasaOCuota ][ 1 ] += Val( cBase )
         hTasasIVA[ cTasaOCuota ][ 2 ] += ::oSQLDetalleMain:iva_importe

         VXml_AddConceptoTraslado_cfdi40( hPtrXML, ;
                                          cBase, ;
                                          cImpuesto, ;
                                          cTipoFactor, ;
                                          cTasaOCuota, ;
                                          cImporte )

      ELSEIF ! lImporteCero

         nTotalSinIVA += ::oSQLDetalleMain:subtotal
         lHaySinIVA := .T.

         VXml_AddConceptoTraslado_cfdi40( hPtrXML, ;
                                          AllTrim( Str( ::oSQLDetalleMain:subtotal, 15, 2 ) ), ;
                                          '002', ;
                                          "Tasa", ;
                                          '0.000000', ;
                                          '0.00' )

         cImpuesto := "002"
         cTipoFactor := "Exento"

      ENDIF

      // ----------------------------------------------------------------
      // Retención ISR.
      // ----------------------------------------------------------------
      IF ::oSQLDetalleMain:retener_isr > 0 .AND. ;
         ::oSQLDetalleMain:isr_retenido > 0

         nTotalBase += nImporteConcepto
         nTotalISR += ::oSQLDetalleMain:isr_retenido

         cBase := Numero2String( nImporteConcepto, 3 )
         cImpuesto := "001"
         cTipoFactor := "Tasa"
         cTasaOCuota := Numero2String( ::oSQLDetalleMain:retener_isr, 6 )
         cImporte := Numero2String( ::oSQLDetalleMain:isr_retenido )

         VXml_AddConceptoRetencion_cfdi40( hPtrXML, ;
                                           cBase, ;
                                           cImpuesto, ;
                                           "Tasa", ;
                                           cTasaOCuota, ;
                                           cImporte )

      ENDIF

      ::oSQLDetalleMain:Skip()

   ENDDO

   // ----------------------------------------------------------------
   // Impuestos generales CFDI.
   // ----------------------------------------------------------------
   IF nTotalIVA > 0

      IF nTotalISR > 0

         VXml_SetImpuestosInfo_cfdi40( hPtrXML, ;
                                       Numero2String( ::oSQLHistorico:iva ), ;
                                       Numero2String( nTotalISR ) )

         TrasladosIVAComprobante( hPtrXML, hTasasIVA, ::oSQLHistorico:iva, nTotalBaseIVA )

         VXml_AddRetencion_cfdi40( hPtrXML, ;
                                   "001", ;
                                   Numero2String( nTotalISR ) )

         // Renglones sin IVA tambien con ISR: su Traslado a tasa 0 (faltaba).
         IF lHaySinIVA
            VXml_AddTraslado_cfdi40( hPtrXML, ;
                                     "002", ;
                                     "Tasa", ;
                                     "0.000000", ;
                                     "0.00", ;
                                     Numero2String( nTotalSinIVA ) )
         ENDIF

      ELSE

         VXml_SetImpuestosInfo_cfdi40( hPtrXML, ;
                                       Numero2String( ::oSQLHistorico:iva ), ;
                                       "" )

         TrasladosIVAComprobante( hPtrXML, hTasasIVA, ::oSQLHistorico:iva, nTotalBaseIVA )

         IF lHaySinIVA

            VXml_AddTraslado_cfdi40( hPtrXML, ;
                                     "002", ;
                                     "Tasa", ;
                                     "0.000000", ;
                                     "0.00", ;
                                     Numero2String( nTotalSinIVA ) )

         ENDIF

      ENDIF

   ELSE

      VXml_SetImpuestosInfo_cfdi40( hPtrXML, "0.00", "" )

      // Todo a tasa 0: la Base es la suma de las Base de los conceptos sin IVA
      // (nTotalBaseIVA aqui es 0 y el SAT lo rechaza con CFDI40215).
      VXml_AddTraslado_cfdi40( hPtrXML, ;
                               "002", ;
                               "Tasa", ;
                               "0.000000", ;
                               "0.00", ;
                               Numero2String( nTotalSinIVA ) )

      IF nTotalISR > 0

         VXml_SetImpuestosInfo_cfdi40( hPtrXML, ;
                                       "", ;
                                       Numero2String( nTotalISR ) )

         VXml_AddRetencion_cfdi40( hPtrXML, ;
                                   "001", ;
                                   Numero2String( nTotalISR ) )

      ENDIF

   ENDIF

RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION CrearConceptosDePagos(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL hPagos,cString,cFechaPago,cNumOperacion,cRfcEmisor,cRfcReceptor,cCtaEmisor
  LOCAL cCtaReceptor,cSQLQuery, nUUIDs, cImportePagado,nSumaMonto
  LOCAL cMonedaDR,cMontoDR,cMetodoPagoDR,cNumParcialidad,cSaldoAnterior,cSaldoInsoluto
  LOCAL nSumatoria,nTotalIVA,nImporteTotal,cObjetoImpDR,cIVAPagado,cSubTotalPago
  LOCAL nIvaRetenido,nISRretenido,cISRpagado,hDR,nRecno,oSQLDoctosR


  cFechaPago:= SubStr( DToC(::oSQLHistorico:fecha_factura  ),7,4 )+"-"+;
               SubStr( DToC(::oSQLHistorico:fecha_factura  ),4,2 )+"-"+;
               SubStr( DToC(::oSQLHistorico:fecha_factura  ),1,2 )+ "T" + ::oSQLHistorico:hora_factura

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
                  "folio_factura='"+ ::oSQLHistorico:folio_factura+"' AND "+;
                  "fecha_factura='"+ DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                  "id_empresa='"   + ::oSQLHistorico:id_empresa+"'"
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

  cObjetoImpDR:= "02"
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
     cNumParcialidad := "1"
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

     IF oSQLDoctosR:num_parcialidad != NIL
        IF ! Empty( oSQLDoctosR:num_parcialidad )
           cNumParcialidad := AllTrim( Str( oSQLDoctosR:num_parcialidad ) )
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

     cObjetoImpDR:= "02"

     IF nUUIDs > 0
        VXml_Pagos20AddPagoDoctoRelacionado(hPtrXML, ;
            oSQLDoctosR:uuid,; // idDocumento,
            '',;               // Serie
            oSQLDoctosR:folio_interno,;  // Folio
            'MXN', ;           // MonedaDR
            '1',;             // EquivalenciaDR
            cNumParcialidad,; // NumParcialidad
            cSaldoAnterior,;  // ImpSaldoAnt
            cImportePagado,;  // ImpPagado
            cSaldoInsoluto,;  // ImpSaldoInsoluto
            cObjetoImpDR )
     ENDIF

     IF oSQLDoctosR:isr_retenido > 0
        VXml_Pagos20AddPagoDoctoRelacionadoRetencionDR(hPtrXML,;
               cSubTotalPago, ; /*BaseDR*/
               '001', ;         /*ImpuestoDR*/
               'Tasa',;         /*TipoFactorDR*/
               '0.012500',;      /*TasaOCuotaDR*/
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

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION ConceptosGlobal(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cString,nTotalIVA,nPosDecimal,cSubTotal,cSQLQuery,cTipoSoftware,cDescrip,lHowChr
  LOCAL cID_NombreSAT,cID_UnidadSAT,nHowChr,nLenChr,cObjetoImp,nTotalBaseIVA,cDescuento
  LOCAL cItemSinSAT,nImporteConcepto,nTotalBaseCero,lHayTasaCero

  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
              "id_empresa='" + AppData:cIDCompany + "'"
  cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  nTotalIVA:= 0
  nTotalBaseIVA:= 0
  nTotalBaseCero:= 0     // Base de los conceptos a tasa 0 (papeleria: tickets con y sin IVA)
  lHayTasaCero:= .F.
  nImporteConcepto:= 0
  cItemSinSAT:= ""
  lHowChr:= .F.
  cObjetoImp:= "002" // IF( ::oSQLHistorico:iva>0, "002", "001" )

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
        VXml_AddConcepto_cfdi40(hPtrXML,;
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

        VXml_AddConceptoTraslado_cfdi40(hPtrXML,;
            AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2)), ;
            '002', ;
            'Tasa', ;
            '0.160000', ;
            AllTrim(Str(::oSQLDetalleMain:iva_importe,15,2)) )
     ELSE
        nTotalBaseCero  += Val( AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2)) )
        lHayTasaCero    := .T.

        IF ::oSQLDetalleMain:descuento > 0
           cDescuento:= AllTrim(Str(::oSQLDetalleMain:descuento,15,2))
        ELSE
           cDescuento:= ''
        ENDIF
        VXml_AddConcepto_cfdi40(hPtrXML,;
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

        VXml_AddConceptoTraslado_cfdi40(hPtrXML,;
            AllTrim(Str(::oSQLDetalleMain:subtotal_coniva,15,2)), ;
            '002', ;
            'Tasa', ;
            '0.000000', ;
            '0.00' )

     ENDIF
     ::oSQLDetalleMain:Skip()
  ENDDO

  IF nTotalIVA > 0
     VXml_SetImpuestosInfo_cfdi40(hPtrXML,;
         Numero2String(::oSQLHistorico:iva),"") /* TotalImpuestosTrasladados=" */

     VXml_AddTraslado_cfdi40(hPtrXML,;
         '002', ;      /* Impuesto */
         'Tasa', ;     /* TipoFactor */
         '0.160000', ; /* TasaOCuota */
         Numero2String(::oSQLHistorico:iva,2), ;/* Importe */
         Numero2String(nTotalBaseIVA) ) /* Base */
     // Conceptos a tasa 0 en la misma factura: su propio traslado en el
     // comprobante; antes su base se sumaba al 16% y el PAC rechazaba con
     // CFDI40218 (papeleria CAGM740110178, factura 00016981, 2026-12-12).
     IF lHayTasaCero
        VXml_AddTraslado_cfdi40(hPtrXML,;
            '002', 'Tasa', '0.000000', '0.00', Numero2String(nTotalBaseCero) )
     ENDIF
  ELSE
     VXml_SetImpuestosInfo_cfdi40(hPtrXML,'0.00',"") /* TotalImpuestosTrasladados=" */
     VXml_AddTraslado_cfdi40(hPtrXML,;
         '002', ;      /* Impuesto */
         'Tasa', ;     /* TipoFactor */
         '0.000000', ; /* TasaOCuota */
         '0.00',       ;/* Importe */
         Numero2String(nTotalBaseCero) ) /* Base: suma de las Base de los conceptos */
  ENDIF

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION AdendaLiverpool(Self)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL hAdenda,cStrXML,cFechaDeOrden,cFechaRecibo,nFila,cID_LiverPool,cSQLQuery
  LOCAL nTotal,hItem,oSQLDetalle

  WITH OBJECT oSQLDetalle:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END WITH
  WITH OBJECT oSQLDetalle
       :oDataSource:= AppData:oMySQLMain
       :cSelect:= "SELECT * FROM facturas_detalle WHERE "+;
                  "folio_factura='"+ ::oSQLHistorico:folio_factura+"' AND "+;
                  "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"'"
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
          RETURN .F.
       ENDIF
  END WITH

  cFechaDeOrden:= SubStr( DToC(::oSQLHistorico:fecha_orden ),7,4 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_orden),4,2 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_orden),1,2 )

  cFechaRecibo:=  SubStr( DToC(::oSQLHistorico:fecha_recibo),7,4 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_recibo),4,2 )+"-"+;
                  SubStr( DToC(::oSQLHistorico:fecha_recibo),1,2 )

	cStrXML:='<detallista:detallista '
   cStrXML+='xmlns:detallista="http://www.sat.gob.mx/detallista" '
   cStrXML+='xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" '
   cStrXML+='xsi:schemaLocation="http://www.sat.gob.mx/detallista http://www.sat.gob.mx/sitio_internet/cfd/detallista/detallista.xsd" '

	cStrXML+=	'type="SimpleInvoiceType" contentVersion="1.3.1" documentStructureVersion="AMC8.1" documentStatus="ORIGINAL">'
	cStrXML+=	'<detallista:requestForPaymentIdentification>'
	cStrXML+=		'<detallista:entityType>INVOICE</detallista:entityType>'
	cStrXML+=	'</detallista:requestForPaymentIdentification>'
	cStrXML+=	'<detallista:specialInstruction code="ZZZ">'
	cStrXML+=		'<detallista:text>'+Num2Letras(::oSQLHistorico:total,2)+'</detallista:text>'
	cStrXML+=	'</detallista:specialInstruction>'
	cStrXML+=	'<detallista:orderIdentification>'
	cStrXML+=		'<detallista:referenceIdentification type="ON">'+AllTrim(::oSQLHistorico:numero_orden)+'</detallista:referenceIdentification>'
	cStrXML+=		'<detallista:ReferenceDate>'+cFechaDeOrden+'</detallista:ReferenceDate>'
	cStrXML+=	'</detallista:orderIdentification>'
	cStrXML+=	'<detallista:AdditionalInformation>'
	cStrXML+=		'<detallista:referenceIdentification type="ACE" />'
	cStrXML+=	'</detallista:AdditionalInformation>'
	cStrXML+=	'<detallista:DeliveryNote>'
	cStrXML+=		'<detallista:referenceIdentification>'+AllTrim(::oSQLHistorico:numero_recibo)+'</detallista:referenceIdentification>'
	cStrXML+=		'<detallista:ReferenceDate>'+cFechaRecibo+'</detallista:ReferenceDate>'
	cStrXML+=	'</detallista:DeliveryNote>'
	cStrXML+=	'<detallista:buyer>'
	cStrXML+=		'<detallista:gln>7504000107903</detallista:gln>'
	cStrXML+=		'<detallista:contactInformation>'
	cStrXML+=			'<detallista:personOrDepartmentName>'
	cStrXML+=				'<detallista:text>0101</detallista:text>'
	cStrXML+=			'</detallista:personOrDepartmentName>'
	cStrXML+=		'</detallista:contactInformation>'
	cStrXML+=	'</detallista:buyer>'
	cStrXML+=	'<detallista:seller>'
	cStrXML+=		'<detallista:gln>0000000146630</detallista:gln>'
	cStrXML+=		'<detallista:alternatePartyIdentification type="SELLER_ASSIGNED_IDENTIFIER_FOR_A_PARTY">146630</detallista:alternatePartyIdentification>'
	cStrXML+=	'</detallista:seller>'
	cStrXML+=	'<detallista:allowanceCharge settlementType="OFF_INVOICE" allowanceChargeType="ALLOWANCE_GLOBAL">'
	cStrXML+=		'<detallista:specialServicesType>AJ</detallista:specialServicesType>'
	cStrXML+=			'<detallista:monetaryAmountOrPercentage>'
	cStrXML+=				'<detallista:rate base="INVOICE_VALUE">'
	cStrXML+=					'<detallista:percentage>0.00</detallista:percentage>'
	cStrXML+=				'</detallista:rate>'
	cStrXML+=			'</detallista:monetaryAmountOrPercentage>'
	cStrXML+=	'</detallista:allowanceCharge>'

  nFila:= 0
  nTotal:= 0
  oSQLDetalle:GoTop()
  DO WHILE ! oSQLDetalle:Eof()
     ++nFila
     cStrXML +='<detallista:lineItem type="SimpleInvoiceLineItemType" number="'+AllTrim(Str(nFila))+'">'
		cStrXML+=	'<detallista:tradeItemIdentification>'
		cStrXML+=		'<detallista:gtin>0101010101010</detallista:gtin>'
		cStrXML+=	'</detallista:tradeItemIdentification>'
		cStrXML+=	'<detallista:alternateTradeItemIdentification type="SUPPLIER_ASSIGNED">0101010101010</detallista:alternateTradeItemIdentification>'
		cStrXML+=	'<detallista:tradeItemDescriptionInformation language="ES">'
		cStrXML+=		'<detallista:longText>'+AllTrim(oSQLDetalle:nom_item)+'</detallista:longText>'
		cStrXML+=	'</detallista:tradeItemDescriptionInformation>'
		cStrXML+=	'<detallista:invoicedQuantity unitOfMeasure="SERV">'+AllTrim(Str(oSQLDetalle:cantidad))+'</detallista:invoicedQuantity>'
		cStrXML+=	'<detallista:grossPrice>'
		cStrXML+=		'<detallista:Amount>'+AllTrim(Str(oSQLDetalle:precio,15,2))+'</detallista:Amount>'
		cStrXML+=	'</detallista:grossPrice>'
		cStrXML+=	'<detallista:netPrice>'
		cStrXML+=		'<detallista:Amount>'+AllTrim(Str(oSQLDetalle:precio,15,2))+'</detallista:Amount>'
		cStrXML+=	'</detallista:netPrice>'
		cStrXML+=	'<detallista:totalLineAmount>'
		cStrXML+=		'<detallista:grossAmount>'
		cStrXML+=			'<detallista:Amount>'+AllTrim(Str(oSQLDetalle:subtotal,15,2))+'</detallista:Amount>'
		cStrXML+=		'</detallista:grossAmount>'
		cStrXML+=		'<detallista:netAmount>'
		cStrXML+=			'<detallista:Amount>'+AllTrim(Str(oSQLDetalle:subtotal,15,2))+'</detallista:Amount>'
		cStrXML+=		'</detallista:netAmount>'
		cStrXML+=	'</detallista:totalLineAmount>'
		cStrXML+='</detallista:lineItem>'
     oSQLDetalle:Skip()
  ENDDO
  cStrXML+=	'<detallista:totalAmount>'
  cStrXML+=		'<detallista:Amount>'+AllTrim(Str(::oSQLHistorico:total,14,2))+'</detallista:Amount>'
  cStrXML+=	'</detallista:totalAmount>'
  cStrXML+=	'<detallista:TotalAllowanceCharge allowanceOrChargeType="ALLOWANCE">'
  cStrXML+=		'<detallista:specialServicesType>AA</detallista:specialServicesType>'
  cStrXML+=		'<detallista:Amount>0.00</detallista:Amount>'
  cStrXML+=	'</detallista:TotalAllowanceCharge>'
  cStrXML+='</detallista:detallista>'

  oSQLDetalle:= NIL

  MemoWrit("Detallista_liverpool.xml",cStrXML)

  VXml_AddComplemento_cfdi40(hPtrXML,cStrXML)

  RETURN NIL