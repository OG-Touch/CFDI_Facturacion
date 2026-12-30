/*
 * Proyecto: SoftAdmin
 * Fichero: AbmFacturas.prg
 * Descripción:
 * Autor:  4152 3130 5996 7286
 * Fecha: 23/11/2009
 * pfcardenasfacturacion@gmail.com
 */
#include "Xailer.ch"
#include "fileio.ch"

STATIC nLenPagos,dFecha_Global,xFolio_Global,cEmpresa_Global

CLASS TFormSiaCreditos FROM TForm

   COMPONENT oSQLClientes
   COMPONENT oSQLDetalleMain
   COMPONENT oSQLEmpresas
   COMPONENT oSQLDetalle

   COMPONENT oToolBar
   COMPONENT oTabCtrl
   COMPONENT oBevel1

   COMPONENT oLabel5
   COMPONENT oLabel6
   COMPONENT oLabel11
   COMPONENT oLabel12
   COMPONENT oLabel13
   COMPONENT oLabel14
   COMPONENT oLabel15
   COMPONENT oLabel16
   COMPONENT oLabel29
   COMPONENT oLabel30
   COMPONENT oLabel33
   COMPONENT oLabel34
   COMPONENT oLabel40
   COMPONENT oLabel42
   COMPONENT oLabelEx1

   COMPONENT oNombre
   COMPONENT oCalle
   COMPONENT oColonia
   COMPONENT oMunicipio
   COMPONENT oLocalidad
   COMPONENT oBevel1
   COMPONENT oEstado
   COMPONENT oLBDescripcion
   COMPONENT oNomina
   COMPONENT oBtnVehiculo
   COMPONENT oSQLReglones

   COMPONENT oBrwDetalleColumn2
   COMPONENT oBrwDetalleColumn4
   COMPONENT oBrwDetalleColumn5
   COMPONENT oBrwDetalleColumn7
   COMPONENT oBrwDetalle

   COMPONENT oFolderPage2
   COMPONENT oBV_Head
   COMPONENT oBV_Totales
   COMPONENT oBV_MenuBotones
   COMPONENT oBV_Adorno1
   COMPONENT oBevel12
   COMPONENT oGB_Aceptar
   COMPONENT oGB_Cancelar
   COMPONENT oArrayBrowse1Column1
   COMPONENT oBrwDetalleColumn3
   COMPONENT oBevel13
   COMPONENT oLB_Sucursal
   COMPONENT oTimerCount
   COMPONENT oBrwDetalleColumn6
   COMPONENT oSQLiteDS
   COMPONENT oBV_MenuLeft
   COMPONENT oBtnAddItem
   COMPONENT oBtnDelItem
   COMPONENT oBtnDescuento
   COMPONENT oMemo_Notes
   COMPONENT oBevel15
   COMPONENT oLabel151
   COMPONENT oBevel16
   COMPONENT oBV_VentasOG
   COMPONENT oBtnBrowseDetalle
   COMPONENT oMemDSUUID
   COMPONENT oFolderPage4
   COMPONENT oDBBrowse2Column1
   COMPONENT oDBBrowse2Column2
   COMPONENT oDBBrowse2Column3
   COMPONENT oDBBrowse2Column4
   COMPONENT oBevel17
   COMPONENT oLabel152
   COMPONENT oBV_DatosCaja
   COMPONENT oED_FechaVenta
   COMPONENT oED_FolioVenta
   COMPONENT oED_TotalVentaOG
   COMPONENT oBtnImportarVenta
   COMPONENT oDBBrowse4Column1
   COMPONENT oDBBrowse4Column2
   COMPONENT oDBBrowse4Column3
   COMPONENT oDBBrowse4Column4
   COMPONENT oDBBrowse4Column5
   COMPONENT oDBBrowse4Column6
   COMPONENT oDBBrowse4Column7
   COMPONENT oDBBrowse4Column8
   COMPONENT oDBBrowse4Column9
   COMPONENT oDBBrowse4Column10
   COMPONENT oDBBrowse4Column11
   COMPONENT oBrwVentasColumn1
   COMPONENT oBrwVentasColumn2
   COMPONENT oBrwVentasColumn3
   COMPONENT oBrwVentasColumn4
   COMPONENT oBrwVentasColumn5
   COMPONENT oBrwVentasColumn6
   COMPONENT oBrwVentasColumn7
   COMPONENT oBrwVentasColumn8
   COMPONENT oBrwNotasDeVentaColumn1
   COMPONENT oBrwNotasDeVentaColumn2
   COMPONENT oBrwNotasDeVentaColumn3
   COMPONENT oBrwNotasDeVentaColumn4
   COMPONENT oBrwNotasDeVentaColumn5
   COMPONENT oBrwNotasDeVentaColumn6
   COMPONENT oBrwNotasDeVentaColumn7
   COMPONENT oTimerHoraFactura
   COMPONENT oBrwNotasDeVentaColumn8
   COMPONENT oSQLGenerico
   COMPONENT oFolderPage8
   COMPONENT oDBBrowse2Column5
   COMPONENT oDBBrowse2Column6
   COMPONENT oDBBrowse2Column7
   COMPONENT oDBBrowse2Column8
   COMPONENT oBevel60
   COMPONENT oBV_UUIDMain
   COMPONENT oGB_NotaDeVenta
   COMPONENT oDBBrowse2
   COMPONENT oSQLHistorico
   COMPONENT oSQLItems
   COMPONENT oBrwNotasDeVentaColumn9
   COMPONENT oBrwCFDIsPublicoColumn1
   COMPONENT oBrwCFDIsPublicoColumn2
   COMPONENT oBrwCFDIsPublicoColumn3
   COMPONENT oBrwCFDIsPublicoColumn4
   COMPONENT oBrwCFDIsPublicoColumn5
   COMPONENT oBrwCFDIsPublicoColumn6
   COMPONENT oBrwCFDIsPublicoColumn7
   COMPONENT oBrwCFDIsPublicoColumn8
   COMPONENT oBrwCFDIsPublicoColumn9
   COMPONENT oBrwCFDIsPublicoColumn10
   COMPONENT oBrwCFDIsPublicoColumn11
   COMPONENT oBrwDetalleMainColumn1
   COMPONENT oBrwDetalleMainColumn2
   COMPONENT oBrwDetalleMainColumn3
   COMPONENT oBrwDetalleMainColumn4
   COMPONENT oBrwDetalleMainColumn5
   COMPONENT oBrwDetalleMainColumn6
   COMPONENT oBrwDetalleMainColumn7
   COMPONENT oBrwDetalleMainColumn8
   COMPONENT oBrwDetalleMainColumn9
   COMPONENT oBrwDetalleMainColumn10
   COMPONENT oDBBrowse2Column12
   COMPONENT oBV_ImgOG
   COMPONENT oNtxDataSource
   COMPONENT oDbfFacturaD
   COMPONENT oDbfRemisionM
   COMPONENT oDbfRemisionD
   COMPONENT oDbfDSClientes
   COMPONENT oDbfDSCajas
   COMPONENT oPM_BrowseMain
   COMPONENT oDbfDSItems
   COMPONENT oArrayBrowse1Column2
   COMPONENT oArrayBrowse1Column3
   COMPONENT oArrayBrowse1Column4
   COMPONENT oArrayBrowse1Column5
   COMPONENT oArrayBrowse1Column6
   COMPONENT oArrayBrowse1Column7
   COMPONENT oSQLDoctosDR
   COMPONENT oBrwUUIDColumn1
   COMPONENT oBrwUUIDColumn2
   COMPONENT oBrwUUIDColumn3
   COMPONENT oBrwUUIDColumn4
   COMPONENT oBrwUUIDColumn5
   COMPONENT oBrwUUIDColumn6
   COMPONENT oBrwUUIDColumn7
   COMPONENT oBrwUUIDColumn8
   COMPONENT oBtnDRs
   COMPONENT oLabel351
   COMPONENT oBevel51
   COMPONENT oBV_ItemPagos
   COMPONENT oBevel71
   COMPONENT oLabel354
   COMPONENT oBtnAddDR
   COMPONENT oBtnDelDR
   COMPONENT oBV_OkCancel
   COMPONENT oBtnOkPagos
   COMPONENT oBtnUndoPagos
   COMPONENT oBevel66
   COMPONENT oSQLPagos
   COMPONENT oPM_Reportes
   COMPONENT oBevel73
   COMPONENT oLabel93
   COMPONENT oLabel94
   COMPONENT oLabel147
   COMPONENT oLabel96
   COMPONENT oLabel98
   COMPONENT oLabel97
   COMPONENT oLabel148
   COMPONENT oLabel149
   COMPONENT oBrwDetalleMain
   COMPONENT oBevel87
   COMPONENT oBevel88
   COMPONENT oLabel358
   COMPONENT oLabel359
   COMPONENT oLabel360
   COMPONENT oLabel361
   COMPONENT oNE_SubTotalSIA
   COMPONENT oNE_DescuentoSIA
   COMPONENT oNE_IVAsia
   COMPONENT oNE_TotalSIA
   COMPONENT oLabel141
   COMPONENT oED_FechaUnoFiltro
   COMPONENT oLabel314
   COMPONENT oED_FechaDosFiltro
   COMPONENT oBtnEjecutar
   COMPONENT oLabel362
   COMPONENT oBevel90
   COMPONENT oLabel113
   COMPONENT oLabel143
   COMPONENT oLabel363
   COMPONENT oBevel91
   COMPONENT oLabel76
   COMPONENT oLabel77
   COMPONENT oLabel80
   COMPONENT oLabel79
   COMPONENT oLabel83
   COMPONENT oLabel78
   COMPONENT oBevel92
   COMPONENT oNE_Sumatoria
   COMPONENT oBevel93
   COMPONENT oNE_PorCienDescto
   COMPONENT oNE_ImporteDescuento
   COMPONENT oNE_SubDescuento
   COMPONENT oBevel94
   COMPONENT oNE_PorCienIVA
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_SubIVA
   COMPONENT oNE_TotalGeneral
   COMPONENT oBV_Clientes
   COMPONENT oBevel95
   COMPONENT oLabel85
   COMPONENT oLabel388
   COMPONENT oLabel86
   COMPONENT oLabel87
   COMPONENT oLabel88
   COMPONENT oLabel90
   COMPONENT oLabel392
   COMPONENT oBevel96
   COMPONENT oNE_CodeCliente
   COMPONENT oNE_NombreCliente
   COMPONENT oNE_Domicilio
   COMPONENT oBevel97
   COMPONENT oNE_Colonia
   COMPONENT oLabel389
   COMPONENT oNE_CP
   COMPONENT oBevel98
   COMPONENT oNE_Localidad
   COMPONENT oLabel89
   COMPONENT oNE_Municipio
   COMPONENT oBevel99
   COMPONENT oNE_Ciudad
   COMPONENT oBevel132
   COMPONENT oNE_Estado
   COMPONENT oLabel91
   COMPONENT oNE_Pais
   COMPONENT oBtnDoctos
   COMPONENT oBevel139
   COMPONENT oBevel140
   COMPONENT oBevel141
   COMPONENT oLabel396
   COMPONENT oLabel397
   COMPONENT oLabel398
   COMPONENT oLabel399
   COMPONENT oLabel403
   COMPONENT oLabel404
   COMPONENT oBevel142
   COMPONENT oBevel143
   COMPONENT oNE_FolioFacturaPagos
   COMPONENT oBevel144
   COMPONENT oED_FechaCfdiPagos
   COMPONENT oNoEdit2
   COMPONENT oCbxComprobante_Pagos
   COMPONENT oBevel145
   COMPONENT oED_RfcPagos
   COMPONENT oBevel146
   COMPONENT oED_RegimenPagos
   COMPONENT oNE_NombreRegimenPagos
   COMPONENT oBevel147
   COMPONENT oED_UsoCFDIPagos
   COMPONENT oNE_NombreUsoPagos
   COMPONENT oBevel155
   COMPONENT oBevel156
   COMPONENT oLabel415
   COMPONENT oLabel416
   COMPONENT oLabel417
   COMPONENT oLabel418
   COMPONENT oLabel419
   COMPONENT oLabel420
   COMPONENT oLabel421
   COMPONENT oBevel157
   COMPONENT oNoEdit8
   COMPONENT oNoEdit9
   COMPONENT oNoEdit10
   COMPONENT oBevel158
   COMPONENT oNoEdit11
   COMPONENT oLabel422
   COMPONENT oNoEdit12
   COMPONENT oBevel159
   COMPONENT oNoEdit13
   COMPONENT oLabel423
   COMPONENT oNoEdit14
   COMPONENT oBevel160
   COMPONENT oNoEdit15
   COMPONENT oBevel161
   COMPONENT oNoEdit16
   COMPONENT oLabel424
   COMPONENT oNoEdit17
   COMPONENT oBevel162
   COMPONENT oLabel355
   COMPONENT oLabel342
   COMPONENT oLabel343
   COMPONENT oLabel324
   COMPONENT oLabel339
   COMPONENT oBevel163
   COMPONENT oBevel164
   COMPONENT oED_FolioInternoPagos
   COMPONENT oNE_UUID_Pagos
   COMPONENT oLabel341
   COMPONENT oED_MonedaDR
   COMPONENT oCbxMetodoPagoDR
   COMPONENT oBevel165
   COMPONENT oED_Parcialidad_Pagos
   COMPONENT oBevel166
   COMPONENT oED_ImportePagado
   COMPONENT oLabel425
   COMPONENT oED_IvaPago
   COMPONENT oLabel426
   COMPONENT oED_SubTotalPago
   COMPONENT oLabel325
   COMPONENT oBevel167
   COMPONENT oED_SaldoAnt_Pagos
   COMPONENT oLabel326
   COMPONENT oED_SaldoIns_Pagos
   COMPONENT oBevel168
   COMPONENT oBtnOkDR
   COMPONENT oBtnUndoDR
   COMPONENT oBrwUUID
   COMPONENT oGB_CamposOpcionales
   COMPONENT oED_NumOperacionPagos
   COMPONENT oED_RFCBancoEmisor
   COMPONENT oED_CuentaOrdenante
   COMPONENT oED_RFCBancoDestionp
   COMPONENT oED_CuentaBancariaReceptor
   COMPONENT oLabel427
   COMPONENT oED_TipoCambioPagos
   COMPONENT oBevel169
   COMPONENT oLabel173
   COMPONENT oLabel174
   COMPONENT oLabel337
   COMPONENT oLabel338
   COMPONENT oLabel175
   COMPONENT oLabel428
   COMPONENT oCbxTipoIvaPagos
   COMPONENT oLabel429
   COMPONENT oBevel170
   COMPONENT oED_PorCienIvaPagos
   COMPONENT oPM_vsCFDI
   COMPONENT oBrwDoctosRel
   COMPONENT oBrwDoctosRelColumn1
   COMPONENT oBrwDoctosRelColumn2
   COMPONENT oFlatBtn1
   COMPONENT oBevel74
   COMPONENT oBevel75
   COMPONENT oNE_FolioFactura
   COMPONENT oBevel76
   COMPONENT oED_FechaFactura
   COMPONENT oNE_HoraFactura
   COMPONENT oBtnCambiarFecha
   COMPONENT oCbxTipoComprobante
   COMPONENT oBevel77
   COMPONENT oED_RFC
   COMPONENT oBtnCheckBox
   COMPONENT oNE_ClaveCliente
   COMPONENT oBevel176
   COMPONENT oED_FormaDePago
   COMPONENT oNE_FormaDePago
   COMPONENT oBevel177
   COMPONENT oED_MetodoDePago
   COMPONENT oNE_MetodoDePago
   COMPONENT oBevel178
   COMPONENT oED_TipoDeImpuesto
   COMPONENT oNE_TipoDeImpuesto
   COMPONENT oBevel78
   COMPONENT oED_UsoCFDI
   COMPONENT oNE_UsoCFDI
   COMPONENT oBevel89
   COMPONENT oED_Regimen
   COMPONENT oNE_RegimenReceptor
   COMPONENT oNE_HoraFacturaPagos
   COMPONENT ED_RfcPagosExit
   COMPONENT ED_UsoCFDIPagosExit
   COMPONENT ED_RegimenPagosExit
   COMPONENT oED_MontoDelPago
   COMPONENT oNE_ClaveClientePagos
   COMPONENT oBtnFilterFacturas
   COMPONENT oBrwUUIDColumn10
   COMPONENT oLabel432
   COMPONENT oBevel179
   COMPONENT oED_FechaDePagoPagos
   COMPONENT oBevel180
   COMPONENT oED_FormaDePagoPagos
   COMPONENT oNE_FormaDePagoPagos
   COMPONENT oLabel433
   COMPONENT oBtnNotas
   COMPONENT oBevel181
   COMPONENT oBevel182
   COMPONENT oLabel103
   COMPONENT oLB_IVA
   COMPONENT oLabel100
   COMPONENT oED_CondicionPago
   COMPONENT oBevel80
   COMPONENT oED_IVA
   COMPONENT oLabel101
   COMPONENT oED_DiasCredito
   COMPONENT oBevel81
   COMPONENT oED_Descuento
   COMPONENT oBntOtroFolioSIA
   COMPONENT oLabel357
   COMPONENT oBevel183
   COMPONENT oED_Vendedor
   COMPONENT oNE_Vendedor
   COMPONENT oLabel434
   COMPONENT oNE_FechaPago

   DATA lAddChg,lClosed,lRfcOk,lEditarFactura,lExisteVenta,lAddItems,lAddOther,lEditarPago  INIT .F.
   DATA aNotas,aRemisiones,aCuartos,aCajas,aSales INIT {}
   DATA cID_Cliente,nDevice,aTerminales,nSumaDeIVA,cType_Customer,nCapturaItem
   DATA oFontNegrita,nContadoRec

   METHOD GrabarDetalle( aData )
   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD FormShow( oSender )
   METHOD CerrarFacturas( oSender )
   METHOD Editar_Factura( oSender )
   METHOD EditarFactura( oSender )
   METHOD AddFactura( oSender )
   METHOD AddFacturaGlobal( oSender )
   METHOD AddFacturaPagos( oSender )
   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD TabCtrlKeyDown( oSender, nKey, nFlags )
   METHOD EditRecord()
   METHOD ModFiltraFacturas( oSender )
   METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwFacturasChange( oSender, lBookMarkChanged )
   METHOD BrwFacturasColumn1GetData( oSender, @Value, @nImage )
   METHOD BrwFacturasColumn2GetData( oSender, @Value, @nImage )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
   METHOD Timbrar_XML( oSender )
   METHOD Cancelar_CFDI( oSender )
   METHOD Cancelar_Folio()
   METHOD CalculaLinea( nLinea, lRefresh )
   METHOD CalculaTotal( lRefreshBrowse, lGetDto )
   METHOD CalculaTotalGlobal( lRefreshBrowse, lGetDto )
   METHOD ReCalcularIVA( oSender )
   METHOD RellenaCliente( @aClientes )
   METHOD GB_AceptarClick( oSender )
   METHOD GB_CancelarClick( oSender )
   METHOD NE_TotalVentaExit( oSender, oNextCtl )
   METHOD Generar_PDF( oSender )
   METHOD VerArchivoXML( oSender )
   METHOD OpenFolderPDF( oSender )
   METHOD OPenFolderXML( oSender )
   METHOD SendEmail( oSender )
   METHOD CambiarTotales( oSender )
   METHOD TimerCountTimer( oSender )
   METHOD BtnNewClick( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnNotasItemClick( oSender )
   METHOD BV_SiaPedidosCheckState( oSender )
   METHOD CbxTipoComprobanteExit( oSender, oNextCtl )
   METHOD BrwFacturasColumn3GetData( oSender, @Value, @nImage )
   METHOD BtnBrowseItems( oSender )
   METHOD BtnCancelCapturaClick( oSender )
   METHOD TimerHoraFacturaTimer( oSender )
   METHOD DBBrowse2Column1GetData( oSender, @Value, @nImage )
   METHOD DBBrowse2Column2GetData( oSender, @Value, @nImage )
   METHOD DBBrowse2Column3GetData( oSender, @Value, @nImage )
   METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage )
   METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit )

   METHOD GenerarPDFtoEmail()
   METHOD BtnImportarVentaClick( oSender )
   METHOD ED_FolioVentaExit( oSender, oNextCtl )
   METHOD ImportarVentasDeSIA(oSender)
   METHOD GrabarVentasDeSIA(oSender)
   METHOD ImportarTotalSIA(oSender)
   METHOD DBBrowse2RClick( oSender, nKeys, nCol, nRow )

   METHOD CopyFolioFactura( oSender )
   METHOD CopyUUID( oSender )
   METHOD CopyRFC( oSender )
   METHOD AddFacturaPagos( oSender )
   METHOD EditarDatosCliente(oSender)
   METHOD EditarFechaHora(oSender)
   METHOD EditFacturaGlobal(oSender)
   METHOD BuscarClienteEnSia(oSender)
   METHOD BtnDRsClick( oSender )
   METHOD BtnAddDRClick( oSender )
   METHOD BtnGrabarPagosClick( oSender )
   METHOD EditarComplementoPago( oSender )
   METHOD BtnDelDRClick( oSender )
   METHOD DBBrowse2Column13DrawCell( oSender, @cText, @nClrText, @nClrPane, lHighLite, hDC, aRect )
   METHOD DBBrowse2Column13GetData( oSender, @Value, @nImage )
   METHOD OpenFolders( oSender )
   METHOD ReportesDeFacturas(nReporte)
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD AbreDbfSIA()
   METHOD BtnEjecutarClick( oSender )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD ED_RegimenExit( oSender, oNextCtl )
   METHOD ModImprimir( oSender )
   METHOD PrinterCFDI_Carta()
   METHOD PrinterCFDI_Rollo()
   METHOD BtnDoctosClick( oSender )
   METHOD ED_FolioFacturaPagosExit( oSender, oNextCtl )
   METHOD BtnOkDRClick( oSender )
   METHOD BtnUndoDRClick( oSender )
   METHOD CrearComplementoPago( oSender )
   METHOD ED_SubTotalPagoExit( oSender, oNextCtl )
   METHOD Timbrar_vs40()
   METHOD BtnCambiarFechaClick( oSender )
   METHOD BtnCheckBoxClick( oSender )
   METHOD ED_FormaDePagoBtnClick( oSender, Value )
   METHOD ED_FormaDePagoExit( oSender, oNextCtl )
   METHOD ED_MetodoDePagoBtnClick( oSender, Value )
   METHOD ED_MetodoDePagoExit( oSender, oNextCtl )
   METHOD ED_TipoDeImpuestoBtnClick( oSender, Value )
   METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIPagosBtnClick( oSender, Value )
   METHOD ED_RegimenPagosBtnClick( oSender, Value )

   METHOD BrwUUIDChange( oSender, lBookMarkChanged )
   METHOD ED_SaldoIns_PagosExit( oSender, oNextCtl )

   METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl )
   METHOD ED_RegimenPagosExit( oSender, oNextCtl )
   METHOD ED_RfcPagosExit( oSender, oNextCtl )
   METHOD ED_FolioInternoPagosBtnClick( oSender, Value )
   METHOD BtnFilterFacturasClick( oSender )
   METHOD CbxTipoIvaPagosExit( oSender, oNextCtl )
   METHOD ED_FormaDePagoPagosBtnClick( oSender, Value )
   METHOD ED_FormaDePagoPagosExit( oSender, oNextCtl )
   METHOD BtnNotasClick( oSender )
   METHOD ED_DiasCreditoExit( oSender, oNextCtl )
   METHOD BntOtroFolioSIAClick( oSender )
   METHOD ED_VendedorBtnClick( oSender, Value )
   METHOD ED_VendedorExit( oSender, oNextCtl )

ENDCLASS

#include "BrwSIACreditos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormSiaCreditos
  LOCAL nTop,nLeft,nWidth,nHeight,nEle,oSQLPagos,cFechaUno,cFechaDos,aFacturas,aFacs
  LOCAL dFecha,dFechaUno,dFechaDos,aMeses,nMes,nMesActual,cMes,cSQLQuery,aYears, nPos
  LOCAL cID_Caja,aCajas,nLenCajas,nn,aMenus,aFormasPago,cField,cDataType,nValor,cFieldName

  ::nContadoRec:= 0
  AppData:oMySqlMain:lAllowProcessMessages := .F.

  Wait_On("Actualizando las estructuras de las tablas del sistema..", "Oregano, Software")

  cSQLQuery:= "SELECT data_type FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='retener_iva' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField=="tinyint"
     cSQLQuery:= "ALTER TABLE facturas_historico MODIFY retener_iva DECIMAL(13,3)"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT data_type FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='retener_isr' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField=="tinyint"
     cSQLQuery:= "ALTER TABLE facturas_historico MODIFY retener_isr DECIMAL(13,3)"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='periocidad' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN periocidad VARCHAR(2) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER condiciones_pago"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='numero_mes' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN numero_mes VARCHAR(2) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER condiciones_pago"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='numero_anio' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN numero_anio INT NOT NULL DEFAULT '0' "+;
                 "AFTER condiciones_pago"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='forma_pago_tickes' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN forma_pago_tickes VARCHAR(30) DEFAULT '<Sin Pago>' COLLATE 'utf8_spanish_ci' "+;
                 "AFTER condiciones_pago"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  // ****************************************************************************************
  // ***************************************************************************************
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='constancia_fiscal' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN constancia_fiscal VARCHAR(30) DEFAULT 'Rechazado' COLLATE 'utf8_spanish_ci' "+;
                 "AFTER nif"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='condicion_pago' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN condicion_pago VARCHAR(30) DEFAULT 'CONTADO' COLLATE 'utf8_spanish_ci' "+;
                 "AFTER regimen_fiscal"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='forma_pago' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN forma_pago VARCHAR(4) DEFAULT '' COLLATE 'utf8_spanish_ci' "+;
                 "AFTER regimen_fiscal"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='ciudad' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN ciudad VARCHAR(30) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER municipio"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='regimen_fiscal' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN regimen_fiscal VARCHAR(3) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER uso_cfdi"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='comision_tarjeta' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN comision_tarjeta DECIMAL(13,3) NULL DEFAULT '0' "+;
                 "AFTER total_venta"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='subtotal_pago' AND "+;
              "TABLE_NAME='det_complemento_pagos' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE det_complemento_pagos "+ ;
                 "ADD COLUMN subtotal_pago DECIMAL(13,3) NULL DEFAULT '0.000' "+;
                 "AFTER num_parcialidad"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='iva_pago' AND "+;
              "TABLE_NAME='det_complemento_pagos' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE det_complemento_pagos "+ ;
                 "ADD COLUMN iva_pago DECIMAL(13,3) NULL DEFAULT '0.000' "+;
                 "AFTER num_parcialidad"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='fecha_pago' AND "+;
              "TABLE_NAME='det_complemento_pagos' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE det_complemento_pagos "+ ;
                 "ADD COLUMN fecha_pago DATE "+;
                 "AFTER fecha_factura"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='forma_pago' AND "+;
              "TABLE_NAME='det_complemento_pagos' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE det_complemento_pagos "+ ;
                 "ADD COLUMN forma_pago VARCHAR(5) DEFAULT '03' "+;
                 "AFTER metodo_pago"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='regimen_receptor' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN regimen_receptor VARCHAR(3) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER uso_cfdi"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT NUMERIC_SCALE FROM INFORMATION_SCHEMA.COLUMNS WHERE "+;
              "COLUMN_NAME='cantidad' AND TABLE_NAME='facturas_detalle' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  nValor:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF nValor==2
     cSQLQuery:= "ALTER TABLE facturas_detalle "+;
                 "MODIFY COLUMN cantidad DECIMAL(12,3)"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE "+ ;
              "COLUMN_NAME='email' AND TABLE_NAME='facturas_historico'"
  cDataType:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cDataType!=NIL
     IF Upper(cDataType)=="VARCHAR"
        cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                    "MODIFY email TEXT COLLATE 'utf8_spanish_ci',"+;
                    "MODIFY correo TEXT COLLATE 'utf8_spanish_ci'"
        AppData:oMySQLMain:Execute( cSQLQuery )
     ENDIF
  ELSE
     cSQLQuery:= "SELECT DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE "+ ;
                 "COLUMN_NAME='correo' AND TABLE_NAME='facturas_historico'"
     cDataType:= AppData:oMySQLMain:QueryValue( cSQLQuery )
     IF cDataType!=NIL
        IF Upper(cDataType)=="VARCHAR"
           cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                       "MODIFY correo TEXT COLLATE 'utf8_spanish_ci'"
           AppData:oMySQLMain:Execute( cSQLQuery )
        ENDIF
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='factura_manual' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cFieldName:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cFieldName=NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN factura_manual VARCHAR(2) DEFAULT 'NO' COLLATE 'utf8_spanish_ci' "+;
                 "AFTER serie_factura"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='logo_cloud' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cFieldName:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cFieldName=NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN logo_cloud VARCHAR(80) DEFAULT '' COLLATE 'latin1_general_ci' "+;
                 "AFTER path_logo"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE "+ ;
              "COLUMN_NAME='numero_anio' AND TABLE_NAME='facturas_historico'"
  cDataType:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cDataType!=NIL
     IF Upper(cDataType)=="VARCHAR"
        // cSQLQuery:= "ALTER TABLE facturas_historico MODIFY COLUMN numero_anio INT"
        // AppData:oMySQLMain:Execute( cSQLQuery )
     ENDIF
  ENDIF

  // cSQLQuery:= "DELETE FROM facturas_historico WHERE folio_factura=''"
  // AppData:oMySQLMain:Execute(cSQLQuery)
  // cSQLQuery:= "DELETE FROM facturas_historico WHERE column_name IS NULL"
  Wait_Off()
  Wait_On("Abriendo tablas del sistema..", "Oregano, Software")
  WITH OBJECT ::oSQLEmpresas
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   WITH OBJECT ::oSQLPagos
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM facturas_historico WHERE '0'"
        :lOpen := .T.
        IF !:lOpen
           Wait_Off()
           MsgStop( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
              :cLastError, ;
              "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
   END WITH
   WITH OBJECT ::oSQLClientes
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM cat_clientes ORDER BY id_cliente"
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         MsgStop( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   ::AbreDbfSIA()
   Wait_Off()

  // ::oParent:oBV_ToolBar:lEnabled:= .F.
  // ::oParent:oBV_ToolBar:Hide()
  ::oParent:oTabsMenu:lEnabled:= .F.
  ::oParent:oTabsMenu:Hide()
  ::SetBounds( 0, 0, ::oParent:oMdiClient:nWidth, ::oParent:oMdiClient:nHeight )

  DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )
  ::oLB_Sucursal:cText := Application:oMainForm:oLBExEmpresa:cText

  ::oED_FechaUnoFiltro:Value:= Date() - 8
  ::oED_FechaDosFiltro:Value:= Date()

  ::oPM_BrowseMain:aItems[1]:OnClick:= {|| ::EditarDatosCliente() }
  ::oPM_BrowseMain:aItems[3]:OnClick:= {|| ::EditarFechaHora() }
  ::oPM_BrowseMain:aItems[5]:OnClick:= {|| ::CopyFolioFactura() }
  ::oPM_BrowseMain:aItems[7]:OnClick:= {|| ::CopyUUID() }
  ::oPM_BrowseMain:aItems[9]:OnClick:= {|| ::CopyRFC() }
  ::oPM_BrowseMain:aItems[11]:OnClick:= {|| ::CrearComplementoPago() }

  ::oPM_Reportes:aItems[1]:OnClick:= {|| ::ReportesDeFacturas(1) }
  ::oPM_Reportes:aItems[3]:OnClick:= {|| ::ReportesDeFacturas(2) }
  ::oPM_Reportes:aItems[5]:OnClick:= {|| ::ReportesDeFacturas(3) }
  ::oPM_Reportes:aItems[7]:OnClick:= {|| ::ReportesDeFacturas(4) }

  ::oPM_Reportes:aItems[1]:nImage:= 1
  ::oPM_Reportes:aItems[3]:nImage:= 2
  ::oPM_Reportes:aItems[5]:nImage:= 3

   ::oTabCtrl:nIndex:= 1
   ::oFontNegrita:= TFont():Create( "Consolas", 11, 0, 550 )

   ::oTabCtrl:nIndex:= 1
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .F.
   ::oFolderPage4:lEnabled:= .F.
   ::oBevel57:lEnabled:= .F.     // OJO
   ::oBtnEditarConcepto:lEnabled:= .F. // OJO
   ::oBtnSaveConcepto:lEnabled:= .F.   // OJO
   ::oBtnImportarVenta:lEnabled:= .F.
   ::oCbxDetalleFolios:nIndex:= 2
   // ::oCbxDetalleFolios:lEnabled:= .F.
   ::oBtnImportarVenta:Cargo:= .F.
   ::lAddChg:= .F.
   ::lAddOther:= .F.
   ::cType_Customer := "PFoPM"
   nMesActual := Month( Date() )
   ::nDevice := 1
   ::oED_FechaFactura:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD AbreDbfSIA() CLASS TFormSiaCreditos
   LOCAL cSQLQuery,cPathDBF,cPathNTX,cID_Caja,nHd

   cSQLQuery:= "SELECT sia_dbf FROM cat_empresas "+ ;
               "WHERE id_empresa='" + AppData:cIDCompany + "'"
   cPathDBF:= AppData:oMySQLMain:QueryValue( cSQLQuery )

   cSQLQuery:= "SELECT sia_ntx FROM cat_empresas "+ ;
               "WHERE id_empresa='" + AppData:cIDCompany + "'"
   cPathNTX:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   IF !Empty( AllTrim(cPathDBF) )
		IF !RutaSIADisponible( cPathDBF )
			MsgStop( "NO SE PUEDE TENER ACCESO A LA RUTA ESPECIFICADA.."+CRLF+AllTrim(cPathDBF))
			return ( .F. )
		ENDIF
      ::oNtxDataSource:cConnect:= AllTrim(cPathDBF)
      IF HB_FileExists( AllTrim(cPathDBF)+"\SIACARTI.DBF"  )
         WITH OBJECT AppData:oDbfDSItems
             :oDataSource:= ::oNtxDataSource
             :cName:= "SIACARTI.DBF"
             IF File( AllTrim(cPathDBF) + "\SIACARTI.NTX" ) .AND. ;
                File( AllTrim(cPathDBF) + "\SIACART2.NTX" ) .AND. ;
                File( AllTrim(cPathDBF) + "\SIACART3.NTX" ) .AND. ;
                File( AllTrim(cPathDBF) + "\SIACART4.NTX" )
                :aIdxFiles:= { AllTrim(cPathDBF) + "\SIACARTI.NTX", ;
                               AllTrim(cPathDBF) + "\SIACART2.NTX", ;
                               AllTrim(cPathDBF) + "\SIACART3.NTX", ;
                               AllTrim(cPathDBF) + "\SIACART4.NTX" }
             ENDIF
             :lOpen:= .T.
             :OrdSetFocus(1)
         END WITH
      ELSE
         WITH OBJECT AppData:oDbfDSItems
             :oDataSource:= ::oNtxDataSource
             :cName:= "SIACLIBR.DBF"
             IF File( AllTrim(cPathDBF) + "\SIACLIBR.NTX" )
                :aIdxFiles:= { AllTrim(cPathDBF) + "\SIACLIBR.NTX", ;
                               AllTrim(cPathDBF) + "\SIACLIB3.NTX"}
             ENDIF
             :lOpen:= .T.
             :OrdSetFocus(1)
         END WITH
      ENDIF
      IF File( AllTrim(cPathDBF)+"\SIACCLIE.DBF"  )
         WITH OBJECT ::oDbfDSClientes
             :oDataSource:= ::oNtxDataSource
             :cName:= "SIACCLIE.DBF"
             IF File( AllTrim(cPathNTX) + "\SIACCLIE.NTX" ) .AND. ;
                File( AllTrim(cPathNTX) + "\SIACCLI2.NTX" ) .AND. ;
                File( AllTrim(cPathNTX) + "\SIACCLI3.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIACCLIE.NTX", ;
                                 AllTrim(cPathNTX) + "\SIACCLI2.NTX", ;
                                 AllTrim(cPathNTX) + "\SIACCLI3.NTX" }
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     IF File( AllTrim(cPathDBF)+"\SIACCAJA.DBF"  )
        WITH OBJECT ::oDbfDSCajas
             :oDataSource:= ::oNtxDataSource
             :cName:= "SIACCAJA.DBF"
             IF File( AllTrim(cPathNTX) + "\SIACCAJA.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIACCAJA.NTX" }
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     IF File( AllTrim(cPathDBF)+"\SIADVENT.DBF" )
        WITH OBJECT ::oDbfFacturaD
             :oDataSource:= ::oNtxDataSource
             :cName:= "SIADVENT.DBF"
             IF File( AllTrim(cPathNTX) + "\SIADVENT.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIADVENT.NTX" }
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     IF File( AllTrim(cPathDBF)+"\SIAMVENT.DBF" )
        WITH OBJECT ::oDbfRemisionM
             :oDataSource:= ::oNtxDataSource
             :cName:= "SIAMVENT.DBF"
             IF File( AllTrim(cPathNTX) + "\SIAMVENT.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIAMVENT.NTX",;
                               AllTrim(cPathNTX) + "\SIAMVEN2.NTX",;
                               AllTrim(cPathNTX) + "\SIAMVEN3.NTX"}
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     IF File( AllTrim(cPathDBF)+"\SIADVENT.DBF" )
        WITH OBJECT ::oDbfRemisionD
             :oDataSource:= ::oNtxDataSource
             :cName:= "SIADVENT.DBF"
             IF File( AllTrim(cPathNTX) + "\SIADVENT.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIADVENT.NTX"}
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     ::oDbfDSCajas:OrdSetFocus(1)
     ::oDbfDSCajas:GoTop()
     cID_Caja:= "@"
     DO WHILE !::oDbfDSCajas:Eof()
        IF cID_Caja != ::oDbfDSCajas:clave
           AAdd( ::aCajas,{::oDbfDSCajas:clave, ::oDbfDSCajas:DESCRIPCIO } )
           ::oCbxCajas:AddItem(::oDbfDSCajas:clave+" "+::oDbfDSCajas:DESCRIPCIO )
           cID_Caja:= ::oDbfDSCajas:clave
        ENDIF
        ::oDbfDSCajas:Skip()
      ENDDO
      ::oCbxCajas:nIndex:= 1
      Wait_Off()
   ELSE
      Wait_Off()
      DBCloseAll()
      ::Close()
      MsgStop("ES NECESARIO SELECCIONAR LA RUTA DE LOS ARCHIVOS DBF's", "CFDI 4.0")
      RETURN .F.
   ENDIF

  RETURN NIL

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormSiaCreditos

   ::oSQLHistorico:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()

   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()
   // ::oParent:oBV_ToolBar:lEnabled:= .T.
   // ::oParent:oBV_ToolBar:Show()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormSiaCreditos

   ::oBtnEjecutar:Click()
   Wait_Off()
   ::oDBBrowse2:GoBottom()
   ::oDBBrowse2:SetFocus()
   ::oTimerCount:lEnabled := .T.

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormSiaCreditos

   IF ::oSQLHistorico:tipo_cfdi=="Normal"
      IF ::oSQLHistorico:UUID==NIL .OR. Empty( ::oSQLHistorico:UUID )

         dFecha_Global:= ::oSQLHistorico:fecha_factura
         xFolio_Global:= ::oSQLHistorico:folio_factura
         cEmpresa_Global:= AppData:cIDCompany
         IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Cancel()
         ENDIF
         ::EditarFactura()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         // ::Generar_PDF()
         ::Generar_PDF(77,.T.)
      ENDIF
   ELSEIF ::oSQLHistorico:tipo_cfdi="Global"
      IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
         dFecha_Global:= ::oSQLHistorico:fecha_factura
         xFolio_Global:= ::oSQLHistorico:folio_factura
         cEmpresa_Global:= AppData:cIDCompany
         IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Cancel()
         ENDIF
         ::EditFacturaGlobal()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         ::Generar_PDF(77,.T.)
      ENDIF
   ELSEIF ::oSQLHistorico:tipo_cfdi="Pagos"
      IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
         dFecha_Global:= ::oSQLHistorico:fecha_factura
         xFolio_Global:= ::oSQLHistorico:folio_factura
         IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Cancel()
         ENDIF
         ::EditarComplementoPago()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         ::Generar_PDF(77,.T.)
      ENDIF
   ENDIF
   /*
   IF ::oSQLHistorico:tipo_cfdi=="Normal"
      ::EditarFactura()
      ::oSQLHistorico:RefreshCurrent()
   ELSEIF ::oSQLHistorico:tipo_cfdi=="Pagos"
      IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
         ::EditarComplementoPago()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         ::Generar_PDF()
      ENDIF
   ENDIF
   */

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarComplementoPago( oSender ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oSQLDoctoSR,aID_Cliente,aFormasPago

  ::oTimerCount:Stop()
  ::oTabCtrl:nIndex:= 4
  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage4:lEnabled:= .T.
  IF ::oSQLPagos:lOnAppend() .OR. ::oSQLPagos:lOnEdit()
    ::oSQLPagos:Cancel()
  ENDIF

  ::oNE_FolioFacturaPagos:Cargo:= "EditRecord"
  ::oNE_FolioFacturaPagos:Value:= ::oSQLHistorico:folio_factura
  ::oED_FechaCfdiPagos:Value:= ::oSQLHistorico:fecha_factura
  ::oNE_HoraFacturaPagos:Value:= ::oSQLHistorico:hora_factura
  cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
              "id_empresa='" + ::oSQLHistorico:id_empresa + "' AND " + ;
              "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
  WITH OBJECT ::oSQLPagos
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= cSQLQuery
        :lOpen := .T.
  END WITH
  IF ::oSQLDoctosDR:lOpen
     ::oSQLDoctosDR:Close()
  ENDIF
  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "id_empresa='" + ::oSQLPagos:id_empresa + "' AND " + ;
              "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLPagos:folio_factura + "'"
  oSQLDoctoSR:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLDoctoSR:nCursorLocation:= adUseClient
  oSQLDoctoSR:nCursorType:= adOpenDynamic
  oSQLDoctoSR:nLockType:= adLockOptimistic
  oSQLDoctoSR:OPen()
  ::oSQLDoctosDR:GetStructFrom(oSQLDoctoSR)
  ::oSQLDoctosDR:Open()
  DO WHILE !oSQLDoctoSR:EOF()
     ::oSQLDoctosDR:AddNew()
     ::oSQLDoctosDR:id_empresa:= oSQLDoctoSR:id_empresa
     ::oSQLDoctosDR:folio_factura:= oSQLDoctoSR:folio_factura
     ::oSQLDoctosDR:fecha_factura:= oSQLDoctoSR:fecha_factura
     ::oSQLDoctosDR:folio_interno:= oSQLDoctoSR:folio_interno
     ::oSQLDoctosDR:uuid:= oSQLDoctoSR:uuid
     ::oSQLDoctosDR:metodo_pago:= oSQLDoctoSR:metodo_pago
     ::oSQLDoctosDR:moneda_pago:= oSQLDoctoSR:moneda_pago
     ::oSQLDoctosDR:tipo_cambio_pago:= oSQLDoctoSR:tipo_cambio_pago
     ::oSQLDoctosDR:num_parcialidad:= oSQLDoctoSR:num_parcialidad
     ::oSQLDoctosDR:importe_pago:= oSQLDoctoSR:importe_pago
     ::oSQLDoctosDR:saldo_anterior:= oSQLDoctoSR:saldo_anterior
     ::oSQLDoctosDR:saldo_insoluto:= oSQLDoctoSR:saldo_insoluto
     ::oSQLDoctosDR:Update()
     oSQLDoctoSR:Skip()
  ENDDO
  ::oBrwUUID:oDataSet:= ::oSQLDoctosDR
  ::oCbxMetodoPagoDR:oDataSet:= ::oSQLDoctosDR
  ::nCapturaItem:= 1
  ::lEditarPago:= .T.

  ::oSQLPagos:Edit()
   WITH OBJECT ::oCbxComprobante_Pagos
        :aItems:= { "(P)-Pago" }
        :aItemsBound:= { "P" }
        :Value:= ::oSQLHistorico:TIPO_COMPROBANTE
   END WITH
   WITH OBJECT ::oCbxTipoIvaPagos
        :aItems:= { "IVA Incluido", "Sin IVA" }
   END WITH

   cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
               "id_usocfdi='" + ::oED_UsoCFDIPagos:Value + "'"
   ::oNE_NombreUsoPagos:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery )

   ::oED_PorCienIvaPagos:Value:= ::oSQLEmpresas:iva
   ::oED_UsoCFDIPagos:Value:= "CP01"
   ::oCbxComprobante_Pagos:lEnabled:= .F.
   ::oED_MonedaDR:Value:= "MXN"
   ::oCbxMetodoPagoDR:nIndex:= 3
   ::oED_TipoCambioPagos:Value:= ""
   ::oED_TipoCambioPagos:lEnabled:= .F.
   ::oED_FolioInternoPagos:lEnabled:= .F.
   ::oED_Parcialidad_Pagos:lEnabled:= .F.
   ::oED_ImportePagado:lEnabled:= .F.
   ::oED_SaldoAnt_Pagos:lEnabled:= .F.
   ::oED_SaldoIns_Pagos:lEnabled:= .F.
   ::oED_MonedaDR:lEnabled:= .F.

   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.
   ::nCapturaItem:= 1
   ::lEditarPago:= .T.
   ::oED_FolioInternoPagos:Value:= ::oSQLPagos:folio_factura
   ::oED_FechaCfdiPagos:Value:= ::oSQLPagos:fecha_factura
   ::oED_RfcPagos:Value:= PadR(::oSQLHistorico:rfc_cliente,20)
   ::oED_MontoDelPago:Value:= ::oSQLHistorico:total
   ::oNE_ClaveClientePagos:Value:= ::oSQLHistorico:id_cliente
   ::oED_FechaCfdiPagos:SetFocus(.T.)
   // dra aurelia 961 124 77 45
   // brianda alcocer y la sra de juarez
   //

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFactura() CLASS TFormSiaCreditos
   LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aFormasPago

   ::oTimerCount:Stop()
   Wait_On("Conectando..")
   IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
      Wait_Off()
      MsgStop( "Limite de folios CFDI Asignados" )
      RETURN .F.
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY folio_factura"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         :Close()
         RETURN NIL
      ENDIF
   END WITH
   WITH OBJECT ::oMemDSUUID:= TMemDataSet():New( Self )
       :lAbortOnErrors:= .F.
       :lDisplayErrors:= .T.
       :lReadOnly:= .F.
       :Create()
       WITH OBJECT :AddField( "fac_folio" )
            :cType:= "C"
            :nLen := 10
       END WITH
       WITH OBJECT :AddField( "fac_uuids" )
            :cType:= "C"
            :nLen := 30
       END WITH
       WITH OBJECT :AddField( "fac_total" )
            :cType:= "N"
            :nLen := 15
       END WITH
       WITH OBJECT :AddField( "fac_marcado" )
            :cType:= "C"
            :nLen := 1
       END WITH
       :Open()
   END WITH
   Wait_Off()
   ::oTabCtrl:nIndex:= 2
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   ::oFolderPage2:lEnabled:= .T.
   ::oFolderPage3:lEnabled:= .F.
   ::oFolderPage4:lEnabled:= .F.
   ::oToolBar:lEnabled := .F.
   ::lEditarFactura := .F.
   ::oBtnCheckBox:lPushed := .F.
   ::oBtnImportarVenta:Cargo:= .F.
   ::lAddItems:= .F.
   ::lAddChg := .T.
   ::oBV_Head:lEnabled    := .T.
   ::oBtnAddItem:lEnabled := .T.
   ::oBtnDelItem:lEnabled := .T.
   ::oFolderPage2:lEnabled := .T.
   ::oBtnImportarVenta:lEnabled := .T.
   ::oBV_MenuLeft:lEnabled:= .T.
   ::oCbxCajas:lEnabled:= .T.

   ::oTabCtrl:nIndex := 2

   ::oFolderPage2:Hide()
   ::oFolderPage2:SetFocus()
   ::oFolderPage2:Show()
   ::oNE_FolioFactura:Value := ::oSQLEmpresas:fol_facturas + 1
   ::oNE_HoraFactura:Value := Time()
   ::oSQLHistorico:AddNew()
   IF AllTrim(::oSQLEmpresas:NIF)=="MOEL950228RS9"
      ::oSQLHistorico:CONDICIONES_PAGO:= "CREDITO"
   ELSE
      ::oSQLHistorico:CONDICIONES_PAGO:= "CONTADO"
   ENDIF
   ::oSQLHistorico:FECHA_VENTA:= Date()
   ::oSQLHistorico:HORA_FACTURA := Time()

   WITH OBJECT ::oCbxTipoComprobante
        :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                    "(N)-Nómina", "(P)-Pago" }
        :aItemsBound:= { "I", "E", "T", "N", "P" }
        :Value:= "I"
   END WITH
   ::oED_IVA:value:= ::oSQLEmpresas:iva
   IF ::oSQLEmpresas:iva > 0
      ::oLB_IVA:cText:= AllTrim( Str( ::oSQLEmpresas:iva, 5, 0 ) ) + " % I.V.A."
   ELSE
      ::oLB_IVA:cText:= AllTrim( Str( ::oED_IVA:value, 5, 0 ) ) + " % I.V.A."
   ENDIF
   ::oNE_Sumatoria:Value:= 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value:= 0
   ::oNE_ImporteIVA:Value:= 0
   ::oNE_SubIVA:Value:= 0
   ::oNE_TotalGeneral:Value := 0
   ::oNE_CodeCliente:Value  := ""
   ::oNE_NombreCliente:Value := ""
   ::oNE_Domicilio:Value := ""
   ::oNE_Colonia:Value := ""
   ::oNE_CP:Value := ""
   ::oNE_Localidad:Value := ""
   ::oNE_Estado:Value := ""
   ::oNE_Pais:Value := ""
   ::oNE_ClaveCliente:Value := ""
   ::oED_Descuento:lEnabled := .F.
   ::oED_DiasCredito:lEnabled := .T.
   IF AllTrim(::oSQLEmpresas:NIF)=="MOEL950228RS9"
      ::oED_CondicionPago:Value := "CREDITO"
   ELSE
      ::oED_CondicionPago:Value := "CONTADO"
   ENDIF
   ::oED_RFC:Value:= Space(20)
   ::oED_FormaDePago:value:= ""
   ::oED_MetodoDePago:Value:= "PUE"
   ::oED_TipoDeImpuesto:Value:= "002"
   ::oED_FormaDePago:Value:= ""
   ::oED_FechaFactura:Value := Date()
   ::oED_FechaVenta:Value := Date()
   ::oED_FolioVenta:Cargo:= .F.
   ::oED_DiasCredito:Value:= 0
   ::nCapturaItem:= 0
   ::oED_FolioVenta:Value:= Space(10)
   ::oED_TotalVentaOG:Value:= 0.00
   ::oED_FolioVenta:lEnabled:= .T.
   ::lAddOther:= .F.
   ::oED_FechaFactura:Refresh()
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD Editar_Factura( oSender ) CLASS TFormSiaCreditos

   IF ::oSQLHistorico:tipo_cfdi=="Normal"
      IF ::oSQLHistorico:UUID==NIL .OR. Empty( ::oSQLHistorico:UUID )

         dFecha_Global:= ::oSQLHistorico:fecha_factura
         xFolio_Global:= ::oSQLHistorico:folio_factura
         cEmpresa_Global:= AppData:cIDCompany
         IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Cancel()
         ENDIF
         ::EditarFactura()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         // ::Generar_PDF()
         ::Generar_PDF(77,.T.)
      ENDIF
   ELSEIF ::oSQLHistorico:tipo_cfdi="Global"
      IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
         dFecha_Global:= ::oSQLHistorico:fecha_factura
         xFolio_Global:= ::oSQLHistorico:folio_factura
         cEmpresa_Global:= AppData:cIDCompany
         IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Cancel()
         ENDIF
         ::EditFacturaGlobal()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         ::Generar_PDF(77,.T.)
      ENDIF
   ELSEIF ::oSQLHistorico:tipo_cfdi="Pagos"
      IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
         dFecha_Global:= ::oSQLHistorico:fecha_factura
         xFolio_Global:= ::oSQLHistorico:folio_factura
         IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Cancel()
         ENDIF
         ::EditarComplementoPago()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         ::Generar_PDF(77,.T.)
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormSiaCreditos
  LOCAL aDetalle,nSubTotal,nIVA,nTotal,nImporteIVA,lTieneIVA,lMasIVA, nPerIVA
  LOCAL cSQLQuery,aSQLQuery,aClientes,nLenItems,aFormasPago

  IF ::oSQLHistorico:RecCount()==0
     RETURN .F.
  ENDIF
  ::oTimerCount:Stop()
  ::oToolBar:lEnabled := .F.
  IF ::oED_IVA:Value > 0
     nIVA := 1 + ( ::oED_IVA:Value / 100 )
  ELSE
     nIVA := 0
  ENDIF
  ::lAddChg := .F.
  ::lEditarFactura:= .T.
  ::lAddOther:= .F.

  ::oNE_FolioFactura:Value := ::oSQLHistorico:FOLIO_FACTURA
  ::oNE_FolioFactura:Cargo:= ::oSQLHistorico:FOLIO_FACTURA

  ::oNE_ClaveCliente:Value := ::oSQLHistorico:ID_CLIENTE
  ::oED_RFC:Value:= ::oSQLHistorico:RFC_CLIENTE
  ::oED_FechaFactura:Value:= ::oSQLHistorico:FECHA_FACTURA
  ::oED_DiasCredito:Value:= ::oSQLHistorico:DIAS_CREDITO
  IF ::oSQLEmpresas:iva > 0
      ::oLB_IVA:cText := AllTrim( Str( ::oSQLEmpresas:iva, 5, 0 ) ) + " % I.V.A."
  ELSE
      ::oLB_IVA:cText := AllTrim( Str( ::oED_IVA:value, 5, 0 ) ) + " % I.V.A."
  ENDIF
  WITH OBJECT ::oSQLDetalle
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                 "FROM facturas_detalle AS detalle " + ;
                 "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                 "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                 "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY folio_factura"
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            ::oTimerCount:Enable()
            MsgStop( "ERROR: No es posible abrir archivo de artículos de la facturas", "Error de conexion.." )
            RETURN .F.
         ENDIF
      ENDIF
   END WITH
   ::oTabCtrl:nIndex:= 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.
   ::oFolderPage2:Show()
   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      IF ! ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Edit()
      ENDIF
      IF ::oBrwDetalle:nLen == 0
         ::oED_FolioVenta:lEnabled := .T.
         ::oBtnImportarVenta:lEnabled := .T.
      ENDIF
      WITH OBJECT ::oCbxTipoComprobante
           :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                       "(N)-Nómina", "(P)-Pago" }
           :aItemsBound:= { "I", "E", "T", "N", "P" }
           // :Value:= "I"
      END WITH
      ::oED_FechaFactura:Value:= ::oSQLHistorico:fecha_factura
      ::oBV_MenuLeft:lEnabled:= .t.
      ::nCapturaItem:=0
      ::lAddItems:= .T.
      ::oBV_Head:lEnabled := .T.
      ::oBrwDetalle:SetFocus(.T.)
   ELSE
      ::oBtnImportarVenta:lEnabled:= .F.
      ::oBV_Head:lEnabled := .F.
      ::oBtnAddItem:lEnabled := .T.
      ::oBtnDelItem:lEnabled := .T.
      ::oLB_StatusTimbrado:cText := "Factura Timbrada"
   ENDIF
   ::oBtnImportarVenta:lEnabled:= .F.
   ::oCbxCajas:lEnabled:= .F.
   ::oED_FechaVenta:Value:= Date()
   ::oED_FolioVenta:Value:= Space(10)
   ::oED_FolioVenta:lEnabled:= .F.
   ::oED_FolioVenta:Redraw()
   ::oED_TotalVentaOG:Value:= 0.00
   ::oED_FechaVenta:lEnabled:= .F.
   ::lEditarFactura:= .T.

   ::oED_FormaDePago:Value:= ::oSQLHistorico:forma_pago
   ::oED_MetodoDePago:Value:= ::oSQLHistorico:metodo_pago
   ::oED_TipoDeImpuesto:Value:= ::oSQLHistorico:tipo_impuesto
   ::oED_UsoCFDI:Value:= ::oSQLHistorico:uso_cfdi
   ::oED_Regimen:Value:= ::oSQLHistorico:regimen_receptor
   ::oMemo_Notes:Value:= ::oSQLHistorico:notas

   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
               "id_formaspago='"+::oED_FormaDePago:Value+"'"
   ::oNE_FormaDePago:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)


   cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
               "id_usocfdi='" + ::oED_UsoCFDI:Value + "'"
   ::oNE_UsoCFDI:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery )

   cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
               "id_regimen='" + ::oED_Regimen:value + "'"
  ::oNE_RegimenReceptor:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery )

   ::oNE_Sumatoria:Value:= ::oSQLHistorico:sumatoria
   ::oNE_ImporteDescuento:Value:= ::oSQLHistorico:descuentos
   ::oNE_SubDescuento:Value:= ::oSQLHistorico:sumatoria-::oSQLHistorico:descuentos
   ::oNE_ImporteIVA:Value:= ::oSQLHistorico:iva
   ::oNE_SubIVA:Value:= 0.00
   ::oNE_TotalGeneral:Value:= ::oSQLHistorico:total

   ::oNE_FolioFactura:Cargo:= ::oSQLHistorico:folio_factura
   ::oED_FechaFactura:Value:= ::oSQLHistorico:fecha_factura

   IF ::oSQLHistorico:sumatoria==0
      ::CalculaTotal(.T.)
   ELSE
      ::CalculaTotal(.F.)
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaGlobal( oSender ) CLASS TFormSiaCreditos
  LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aID_Cliente,aFormasPago

  ::oTimerCount:Stop()
  Wait_On("Conectando..")
  IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
     Wait_Off()
     MsgStop( "Limite de folios CFDI Asignados" )
     RETURN .F.
  ENDIF
  cSQLQuery:= "SELECT id_cliente,nif FROM cat_clientes WHERE nif='XAXX010101000'"
  aID_Cliente:= AppData:oMySQLMain:QueryArray( cSQLQuery )
  IF Len( aID_Cliente )==0
     Wait_Off()
     MsgStop( "ES NECESARIO QUE REGISTRE EL RFC GENERICO EN EL CATALOGO DE CLIENTES..","Oregano Software,CFDI")
     RETURN .F.
  ENDIF
  Wait_Off()
  ::oTabCtrl:nIndex:= 3
  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage3:lEnabled:= .T.
  ::oFolderPage4:lEnabled:= .F.
  ::oFolderGlobal:nIndex:= 1

  IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
  ENDIF

  FOR nn:= 1 TO Len(::oCbxNumeroMes:aItems)
      IF Left(::oCbxNumeroMes:aItems[nn],2)==StrZero( Month(Date()),2)
         ::oCbxNumeroMes:nIndex:= nn
      ENDIF
  NEXT

  ::oNE_FolioFacturaGlobal:Value:= ::oSQLEmpresas:fol_facturas + 1
  ::oED_FechaFacturaGlobal:Value:= Date()
  ::oED_FechaNotasVenta:Value:= Date()
  ::oED_FechaNVFinal:Value:= CToD("  /  /    ")

   ::oSQLHistorico:AddNew()

   aFormasPago:= { {'01', 'Efectivo'}, ;
                   {'02', 'Cheque nominativo'}, ;
                   {'03', 'Transferencia electrónica de fondos'}, ;
                   {'04', 'Tarjeta de crédito'}, ;
                   {'05', 'Monedero electrónico'}, ;
                   {'06', 'Dinero electrónico'}, ;
                   {'08', 'Vales de despensa'}, ;
                   {'12', 'Dación en pago'}, ;
                   {'13', 'Pago por subrogación'}, ;
                   {'14', 'Pago por consignación'}, ;
                   {'15', 'Condonación'}, ;
                   {'17', 'Compensación'}, ;
                   {'23', 'Novación'}, ;
                   {'24', 'Confusión'}, ;
                   {'25', 'Remisión de deuda'}, ;
                   {'26', 'Prescripción o caducidad'}, ;
                   {'27', 'A satisfacción del acreedor'}, ;
                   {'28', 'Tarjeta de débito'}, ;
                   {'29', 'Tarjeta de servicios'}, ;
                   {'30', 'Aplicación de anticipos'}, ;
                   {'31', 'Intermediario pagos'}, ;
                   {'99', 'Por definir'} }

   WITH OBJECT ::oCbxFormaPagoGlobal
        :aItems:= ArrayCol( aFormasPago, 1, 2 )
        :nIndex:= 22
   END WITH
   WITH OBJECT ::oCbxTipoDoctoGlobal
        :aItems:= { "(I)-Ingreso" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxMetodoPagoGlobal
        :aItems:= { "PUE Pago en una sola exhibición" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxTipoIvaGlobal
        :aItems:= { "002 IVA" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxUsoCfdiGlobal
        :aItems:= { "S01 Sin efectos fiscales" }
        :nIndex:= 1
   END WITH
   ::oED_NumeroAnio:Value:= Year( ::oED_FechaFacturaGlobal:Value )
   FOR nn:= 1 TO Len(::oCbxNumeroMes:aItems)
      IF Left(::oCbxNumeroMes:aItems[nn],2)==StrZero( Month(Date()),2)
         ::oCbxNumeroMes:nIndex:= nn
      ENDIF
   NEXT
   ::oRM_Ventas:nIndex:= 0
   ::oNE_FolioFacturaGlobal:Cargo:= "Add"
   ::oBrwNotasDeVenta:aArrayData:= {}
   ::oED_FechaFacturaGlobal:Value:= Date()
   ::oED_RfcClienteGlobal:Value:= "XAXX010101000"
   ::oED_RfcClienteGlobal:lEnabled:= .F.
   ::oNE_IDClienteGlobal:Value:= aID_Cliente[1,1]
   ::oED_FechaNotasVenta:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditFacturaGlobal( oSender ) CLASS TFormSiaCreditos
  LOCAL nn,cSQLQuery,cMES_ANIO,cDirXML,cFileVentas,cFilePropinas,nErrorCode,aFormasPago

  ::oTimerCount:Stop()
   ::oTabCtrl:nIndex:= 3
   ::oFolderPage8:lEnabled:= .F.
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .T.
   ::oFolderPage4:lEnabled:= .F.

   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
   ENDIF

   ::oNE_FolioFacturaGlobal:Value:= ::oSQLHistorico:folio_factura
   ::oED_FechaFacturaGlobal:Value:= ::oSQLHistorico:fecha_factura
   ::oNE_TimeFacturaGlobal:cTime:= Time()
   ::oED_FechaNotasVenta:Value:= ::oSQLHistorico:fecha_venta

   IF !Empty(::oSQLHistorico:fecha_pago)
      ::oED_FechaNVFinal:Value:= ::oSQLHistorico:fecha_pago
   ELSE
      ::oED_FechaNVFinal:Value:= CToD("  /  /    ")
   ENDIF

   ::oSQLHistorico:Edit()

   WITH OBJECT ::oCbxTipoDoctoGlobal
        :aItems:= { "(I)-Ingreso" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxMetodoPagoGlobal
        :aItems:= { "PUE Pago en una sola exhibición" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxTipoIvaGlobal
        :aItems:= { "002 IVA" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxUsoCfdiGlobal
        :aItems:= { "P01 Por definir" }
        :nIndex:= 1
   END WITH
   aFormasPago:= { {'01', 'Efectivo'}, ;
                   {'02', 'Cheque nominativo'}, ;
                   {'03', 'Transferencia electrónica de fondos'}, ;
                   {'04', 'Tarjeta de crédito'}, ;
                   {'05', 'Monedero electrónico'}, ;
                   {'06', 'Dinero electrónico'}, ;
                   {'08', 'Vales de despensa'}, ;
                   {'12', 'Dación en pago'}, ;
                   {'13', 'Pago por subrogación'}, ;
                   {'14', 'Pago por consignación'}, ;
                   {'15', 'Condonación'}, ;
                   {'17', 'Compensación'}, ;
                   {'23', 'Novación'}, ;
                   {'24', 'Confusión'}, ;
                   {'25', 'Remisión de deuda'}, ;
                   {'26', 'Prescripción o caducidad'}, ;
                   {'27', 'A satisfacción del acreedor'}, ;
                   {'28', 'Tarjeta de débito'}, ;
                   {'29', 'Tarjeta de servicios'}, ;
                   {'30', 'Aplicación de anticipos'}, ;
                   {'31', 'Intermediario pagos'}, ;
                   {'99', 'Por definir'} }
   WITH OBJECT ::oCbxFormaPagoGlobal
         :aItems:= ArrayCol( aFormasPago, 1, 2 )
   END WITH
   FOR nn:=1 TO Len( aFormasPago )
       IF aFormasPago[nn,1]==Left(::oSQLHistorico:forma_pago,2)
          ::oCbxFormaPagoGlobal:nIndex:= nn
          EXIT
       ENDIF
   NEXT
   FOR nn:= 1 to Len( ::oCbxPeriocidad:aItems )
       IF ::oSQLHistorico:periocidad!=NIL .and. !Empty( ::oSQLHistorico:periocidad )
          IF Left( ::oCbxPeriocidad:aItems[nn], 2 )==ALLTRIM( ::oSQLHistorico:periocidad )
             ::oCbxPeriocidad:nIndex:= nn
          ENDIF
       ENDIF
   NEXT
   FOR nn:= 1 TO Len(::oCbxNumeroMes:aItems)
       IF ::oSQLHistorico:numero_mes!=NIL .and. !Empty( ::oSQLHistorico:numero_mes )
          IF Left(::oCbxNumeroMes:aItems[nn],2)==StrZero( Month(Date()),2)
             ::oCbxNumeroMes:nIndex:= nn
          ENDIF
       ENDIF
   NEXT

   cSQLQuery:= "DELETE FROM facturas_detalle WHERE " + ;
               "id_empresa='" + AppData:cIDCompany + "' AND " + ;
               "folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
               "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
   AppData:oMySQLMain:Execute(cSQLQuery)
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY folio_factura"
      :Close()
      :lOpen:= .T.
      IF !:lOpen
         Wait_Off()
         MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
         :cLastError, "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
                StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMES_ANIO )

   cFileVentas:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

   ::oBrwNotasDeVenta:aArrayData:= {}
   IF Hb_FileExists(cFileVentas)
      ::oBrwNotasDeVenta:aArrayData:= ft_RestArr( cFileVentas, /* @ */ nErrorCode )
   ENDIF
   ::oRM_Ventas:nIndex:= 0
   ::oNE_FolioFacturaGlobal:Cargo:= "Edit"
   ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::oBrwNotasDeVenta:Refresh(.T.)

   ::oED_FechaFacturaGlobal:Value:= ::oSQLHistorico:fecha_factura
   ::oED_RfcClienteGlobal:Value:= ::oSQLHistorico:rfc_cliente
   ::oED_RfcClienteGlobal:lEnabled:= .F.
   ::oNE_IDClienteGlobal:Value:= ::oSQLHistorico:id_cliente

   ::oNE_SubTGlobalSIA:Value:= ::oSQLHistorico:sumatoria
   ::oNE_DesctoGlobalSIA:Value:= ::oSQLHistorico:descuentos
   ::oNE_IvaGlobalSIA:Value:= ::oSQLHistorico:iva
   ::oNE_TotalGlobalSIA:Value:= ::oSQLHistorico:total
   ::oBrwNotasDeVenta:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD ModFiltraFacturas( oSender ) CLASS TFormSiaCreditos
   LOCAL cSQLQuery, nLenTab, lOkPress, dFechaInicial, dFechaFinal, cIDCliente
   LOCAL cFechaUno, cFechaDos, cRFCliente,cFolioFactura

   lOkPress := .F.
   dFechaInicial:= CToD("  /  /    ")
   dFechaFinal:= CToD("  /  /    ")
   cRFCliente:= ""
   cFolioFactura:= ""
   WITH OBJECT TFormFilter():New( Self )
      :ShowModal()
      IF :nModalResult == mrOK
         lOkPress := .T.
         dFechaInicial:= :oED_FechaInicial:value
         dFechaFinal:= :oED_FechaFinal:value
         cRFCliente:= :oED_RFC:Value
         cFolioFactura:= :oED_Factura:Value
         :Close()
      ENDIF
   END WITH
   IF !lOkPress
      RETURN .F.
   ENDIF
   cSQLQuery:= ""
   IF !Empty(dFechaInicial) .and. !Empty(dFechaFinal)
      cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                  "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                  "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                  "master.fecha_factura>='" + DToS(dFechaInicial) + "' AND " + ;
                  "master.fecha_factura<='" + DToS(dFechaFinal) + "' " + ;
                  "ORDER BY master.folio_factura"
      IF !Empty(cRFCliente)
         cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                    "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                    "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                    "master.fecha_factura>='" + DToS(dFechaInicial) + "' AND " + ;
                    "master.fecha_factura<='" + DToS(dFechaFinal) + "' AND " + ;
                    "master.rfc_cliente='" + cRFCliente + "'" + ;
                    "ORDER BY master.folio_factura"
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                        "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                        "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                        "master.fecha_factura>='" + DToS(dFechaInicial) + "' AND " + ;
                        "master.fecha_factura<='" + DToS(dFechaFinal) + "' AND " + ;
                        "master.rfc_cliente='" + cRFCliente + "' AND " + ;
                        "master.folio_factura='" + cFolioFactura + "'"
         ENDIF
      ELSE
      ENDIF
   ELSE
      IF !Empty(cRFCliente)
         cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                     "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                     "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                     "master.rfc_cliente='" + cRFCliente + "' " + ;
                     "ORDER BY master.folio_factura"
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                        "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                        "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                        "master.rfc_cliente='" + cRFCliente + "' AND " + ;
                        "master.folio_factura='" + cFolioFactura + "'"
         ENDIF
      ELSE
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                       "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                       "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                       "master.folio_factura='" + cFolioFactura + "'"
         ENDIF
      ENDIF
   ENDIF
   IF !Empty(AllTrim(cSQLQuery))
      Wait_On("Filtrando clientes..", "Oregano, Software")
      WITH OBJECT ::oSQLHistorico
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= cSQLQuery
         :Close()
         :lOpen := .T.
         IF !:lOpen
            Wait_Off()
            MsgStop( "ERROR: No es posible abrir el archivo de Facturas", "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      END
      Wait_Off()
      ::oSQLHistorico:GoBottom(.T.)
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD RellenaCliente() CLASS TFormSiaCreditos

  ::oNE_CodeCliente:Value:=""
  ::oNE_NombreCliente:Value:= ""
  ::lRfcOk:= .T.

  RETURN .T.

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormSiaCreditos

   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   IF nIndex == 1
      ::oFolderPage2:lEnabled:= .F.
      IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Cancel()
      ENDIF
      IF !::oToolBar:lEnabled
         ::oToolBar:lEnabled := .T.
      ENDIF
      ::oFolderPage2:lEnabled:= .F.
      ::oFolderPage3:lEnabled:= .F.
      ::oFolderPage4:lEnabled:= .F.
      ::oDBBrowse2:SetFocus(.T.)
   ENDIF
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditRecord() CLASS TFormSiaCreditos
RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormSiaCreditos
   ::Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormSiaCreditos
   LOCAL aLine, nSubTotal, nIVA, nTotal, nLenAlumnos, cUnidad, nDescuento
   LOCAL nSubTotalReglon, nDescuentoReglon, nTotalReglon, nLenNotas, nImporteIVA
   LOCAL cMarca, cDepto, nSuma, lSuma, lTieneNomina, nImpuestoNom, aData, cSQLQuery

   aData := ::oBrwDetalle:aArrayData
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM facturas_detalle " + ;
                     "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                     "folio_factura='"    + ::oSQLHistorico:folio_factura + "' ORDER BY folio_factura"
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            MsgStop( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
            RETURN .F.
         ENDIF
      ENDIF
   END WITH
   ::oSQLDetalle:GoTop()

   nSubTotal := 0
   nTotal   := 0
   nSubTotalReglon := 0
   nDescuentoReglon := 0
   nTotalReglon    := 0
   nLenNotas       := Len( ::aNotas )
   IF ::oED_IVA:value > 0
      nIVA := 1 + ( ::oED_IVA:value / 100 )
   ELSE
      nIVA := 0
   ENDIF
   WITH OBJECT ::oSQLDetalle
      IF :RecCount() > 0
         AppData:oMySQLMain:Execute( "DELETE FROM facturas_detalle " + ;
            "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
            "WHERE folio_factura='" + ::oSQLHistorico:folio_factura + "'" )
         ::oSQLDetalle:Refresh()
      ENDIF
      IF aData != NIL
         FOR EACH aLine IN aData
            IF aLine[ 4 ] > 0
               cSQLQuery:= "SELECT unidad_sat FROM cat_articulos WHERE id_item='" + AllTrim( aLine[ 1 ] ) + "'"
               cUnidad := AppData:oMySQLMain:QueryValue(  )
               ::oSQLDetalle:AddNew()
               ::oSQLDetalle:id_empresa   := ::oSQLHistorico:id_empresa
               ::oSQLDetalle:folio_factura := ::oSQLHistorico:folio_factura
               ::oSQLDetalle:fecha_factura := ::oSQLHistorico:fecha_factura
               nSubTotalReglon := aLine[ 4 ] * aLine[ 5 ]
               nDescuentoReglon :=  0
               IF aLine[ 7 ] > 0
                  nDescuentoReglon := nSubTotalReglon * ( aLine[ 7 ] / 100 )
               ENDIF
               nTotalReglon := nSubTotalReglon - nDescuentoReglon
               IF nIVA > 0
                  nSubTotal  := nTotalReglon / nIVA
                  nImporteIVA := nTotalReglon - nSubTotal
               ELSE
                  nImporteIVA := 0
               ENDIF
               ::oSQLDetalle:id_item  := aLine[ 1 ]
               // ::oSQLDetalle:nom_item := aLine[ 2 ]
               ::oSQLDetalle:id_talla := aLine[ 3 ]
               ::oSQLDetalle:cantidad := aLine[ 4 ]
               ::oSQLDetalle:precio   := aLine[ 5 ]
               ::oSQLDetalle:subtotal := nSubTotalReglon
               ::oSQLDetalle:descto1  := aLine[ 7 ]
               ::oSQLDetalle:descuentos := nDescuentoReglon
               ::oSQLDetalle:iva:= nImporteIVA
               ::oSQLDetalle:total:= nTotalReglon
               IF cUnidad != NIL
                  ::oSQLDetalle:unidad := cUnidad
               ELSE
                  ::oSQLDetalle:unidad := "NO APLICA"
               ENDIF
               IF aLine:__enumIndex() <= nLenNotas
                  ::oSQLDetalle:descripcion_item := ::aNotas[ aLine:__enumIndex() ]
               ENDIF
               ::oSQLDetalle:Update()
               nSubTotal += nSubTotalReglon
               nTotal   += nTotalReglon
            ENDIF
         NEXT
         // ::Calcular()
      ENDIF
   END WITH
   WITH OBJECT ::oSQLHistorico
      IF nIVA > 0
         nSubTotal  := nTotal / nIVA
         nImporteIVA := nTotal - nSubTotal
      ELSE
         nImporteIVA := 0
      ENDIF
      :Edit()
      :SUBTOTAL:= nSubTotal
      :IVA     := nIVA
      :TOTAL   := nTotal
      :Update()
   END WITH
   // 00777
RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasChange( oSender, lBookMarkChanged ) CLASS TFormSiaCreditos
   LOCAL cSQLQuery,aPagos,nn,nLenPagos,oSQLPagos

   IF ::oDBBrowse2:nLen== 1 .OR. lBookMarkChanged
      ::oTimerCount:Enable()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormSiaCreditos

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormSiaCreditos

   IF ::oSQLHistorico:estatus == "C"
      IF MsgYesNo( "DESEA VOLVER ACTIVAR LA FACTURA?", "CANCELACION" )
         ::oSQLHistorico:Edit()
         ::oSQLHistorico:estatus := "A"
         ::oSQLHistorico:Update()
         ::oDBBrowse2:RefreshCurrent()
      ENDIF
   ELSE
      IF MsgYesNo( "DESEA CANCELAR LA FACTURA?", "CANCELACION" )
         ::oSQLHistorico:Edit()
         ::oSQLHistorico:estatus := "C"
         ::oSQLHistorico:Update()
         ::oDBBrowse2:RefreshCurrent()
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormSiaCreditos
   LOCAL nDescto, nSubTotal, nDescuento, nSubDescto, nImporteIVA

   WITH OBJECT ::oSQLDetalle
      nDescto    := :DESCTO1
      nSubTotal  := :CANTIDAD * :PRECIO
      nDescuento := IF( nDescto > 0, ( nSubTotal * ( nDescto / 100 ) ), 0 )
      nSubDescto := nSubTotal - nDescuento
      nImporteIVA := 0
      IF :iva_porciento > 0
         nImporteIVA := nSubDescto * ( :iva_porciento / 100 )
      ENDIF
      :Edit()
      :DESCUENTO:= nDescuento
      :SUBTOTAL:= nSubTotal
      :SUBTOTAL_DESCUENTOS := nSubTotal - nSubDescto
      :IVA_IMPORTE := nImporteIVA
      :TOTAL:= nSubDescto + nImporteIVA
      :Update()
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD Timbrar_vs40( oSender ) CLASS TFormSiaCreditos
   LOCAL lTimbrado,oSQLRecno,cSQLQuery,lVs40,cField_XML,lExistePath,nPos,cFileTmp,Handle

   lVs40:= .F.
   IF AppData:cCFDI40!=NIL
      IF AppData:cCFDI40=="Activado"
         lVs40:= .T.
      ENDIF
   ENDIF
   IF !lVs40
      MsgStop( "NO TIENE LICENCIA PARA LA VERSION CFDI 4.0", "OregaoGourmet, Software" )
      RETURN .F.
   ENDIF          // cfdi_rocf6903281qa
   Wait_On("Localizando carpeta de XMLs..")
   cSQLQuery:= "SELECT path_filexml FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
   cField_XML:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   lExistePath:= .T.
   IF cField_XML != NIL
      IF !Empty( AllTrim( cField_XML ) )
        nPos:= At( "\\", cField_XML )
        IF nPos > 0
           cFileTMP:= cField_XML + "\" + "Test.tmp"
           Handle := hb_FCreate(cFileTMP, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
           IF Handle == F_ERROR
              lExistePath:= .F.
           ENDIF
           fErase( cFileTMP )
           FClose( Handle )
        ENDIF
     ENDIF                              // 966 664 16 04
   ENDIF
   Wait_Off()

   IF !lExistePath
      IF !MsgNoYes( "TIENE CONFIGURADO EL ENTORNO PARA GRABAR LOS XMLs EN UN EQUIPO REMOTO o DE RED.."+CRLF+;
                    "VERIFIQUE QUE TIENE ACCESO A ESE EQUIPO.. EN LA SIGUIENTE VENTANA.. PUEDE VERIFICARLO"+CRLF+;
                    "SI DESEA CONTINUAR LOS XMLs SE GRABARAN EN LA CARPETA \EMPRESAS\RFC emisor (su rfc)\SAT\XML\"+CRLF+;
                    "Continuar.....", "OreganoSoftware CFDI 4.0")
         wapi_ShellExecute(0, "explore", cField_XML,,, SW_SHOWNORMAL)
         RETURN .F.
      ENDIF
   ENDIF
   lTimbrado := .F.
   IF ::oDBBrowse2:nRowSel > 0
      IF ::oSQLHistorico:RecCount() > 0
         IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
            IF Empty(::oSQLHistorico:nom_cliente)
               MsgStop("POR ALGUNA RAZON SE PERDIO EL NOMBRE DEL CLIENTE EN LA FACTURA..")
               RETURN .F.
            ENDIF
            IF !MsgBoxOG( "Timbrar Factura Electónica Versión 4.0", ;
                      "RFC...: "+::oSQLHistorico:rfc_cliente+CRLF+;
                      "NOMBRE: "+::oSQLHistorico:nom_cliente,,"YESNO" )
                  RETURN .F.
             ENDIF
             ::oTimerCount:Stop()
             // lTimbrado := Crear_CFDI( ::oSQLHistorico:FOLIO_FACTURA, ::cType_Customer )
             Wait_On("Iniciando timbrado.. Por Favor Espere..","CFDI Oregano")
             cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
                         "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                         "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                         "id_empresa='"+::oSQLHistorico:id_empresa+"'"
             oSQLRecno:= AppData:oMySQLMain:Query(cSQLQuery)
             oSQLRecno:nCursorLocation:= adUseClient
             oSQLRecno:nCursorType:= adOpenDynamic
             oSQLRecno:nLockType:= adLockOptimistic
             oSQLRecno:Open()
             lTimbrado:= CrearCfdi40( oSQLRecno,,,"CREDITOS" )
             Wait_Off()
             IF lTimbrado
                Wait_On( "Generando PDF...")
                IF oSQLRecno:id_cliente!=NIL
                   cSQLQuery:= "UPDATE cat_clientes SET constancia_fiscal='Aprobado' WHERE "+;
                               "id_cliente='"+oSQLRecno:id_cliente+"'"
                ELSE
                   cSQLQuery:= "UPDATE cat_clientes SET constancia_fiscal='Aprobado' WHERE "+;
                               "nif='"+oSQLRecno:rfc_cliente+"'"
                ENDIF
                IF oSQLRecno:rfc_cliente!="XAXX010101000"
                   oSQLRecno:Refresh()
                   ::oSQLHistorico:RefreshCurrent()
                   ::Generar_PDF(77,.T.)
                ELSE
                   ::oSQLHistorico:RefreshCurrent()
                   ::Generar_PDF(77,.T.)
                ENDIF
                Wait_Off()
             ELSE

                IF oSQLRecno:id_cliente=NIL
                   cSQLQuery:= "UPDATE cat_clientes SET constancia_fiscal='Rechazado' WHERE "+;
                               "id_cliente='"+oSQLRecno:id_cliente+"'"
                   AppData:oMySQLMain:Execute(cSQLQuery)
                ENDIF
             ENDIF
             oSQLRecno:Close()
             oSQLRecno:= NIL
             ::oTimerCount:Enable()
         ELSE
            wapi_messagebox( , "FACTURA TIMBRADA", "FACTURA CFDI" )
         ENDIF
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD Timbrar_XML( oSender ) CLASS TFormSiaCreditos
   LOCAL nLeft

   nLeft:= 5 * ::oToolBar:nBtnWidth
   ::ShowPopupMenu( ::oPM_vsCFDI,nLeft,::oToolBar:nTop + ::oToolBar:nBtnHeight + 40 )
   // CFDI33132

RETURN NIL

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormSiaCreditos
  LOCAL cDirXML,cFileXML,cCommand,cMes_Anio

  cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

  cDirXML := SetGetDirXML( cMes_Anio )

   cFileXML:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

  IF !File( cFileXML )
     MsgStop( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
              cFileXML + CRLF + " GENERE el PDF! y INTENTE de nuevo" )
     RETURN .F.
  ENDIF

  wapi_ShellExecute(::Handle, "open", "XmlViewer.exe", ;
                    cFileXML,Application:cDirectory + "MindFusion XML Viewer", SW_SHOWNORMAL)


RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormSiaCreditos
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explorer", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormSiaCreditos
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   ShellExecute(, "explorer", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormSiaCreditos
   LOCAL cMes_Anio,cDirXML,cFileXML,cDirPDF,cFilePDF,nCorreo,aCorreos,nCuantos,nRecNo
   LOCAL lEnviado,cCorreos,oClientes,cSQLQuery,cBodyEmail,xValor,cCorreoSeleccionado

   nCuantos := 0
   IF ::oDBBrowse2:nLen > 0
      nRecNo:= ::oSQLHistorico:Recno()
      cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
         StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

      cDirXML := SetGetDirXML( cMes_Anio )
      cDirPDF := SetGetDirPDF( cMes_Anio )

      cFilePDF := cDirPDF + "\" + ;
         AllTrim( ::oSQLEmpresas:NIF ) + ;
         AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"

      cFileXML:= cDirXML + "\" +;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

      IF !File( cFileXML )
         MsgStop( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
                  cFileXML + CRLF + " GENERE el PDF! y despues ENVIE" )
         RETURN .F.
      ENDIF

      IF !File( cFilePDF )
         cFilePDF:= ::GenerarPDFtoEmail()
      ENDIF

      nCuantos := 0
      cSQLQuery:= "SELECT email FROM cat_clientes WHERE "+;
                  "id_cliente='"+::oSQLHistorico:id_cliente+"' AND "+;
                  "nif='"+::oSQLHistorico:rfc_cliente+"'"
      cCorreos:= AppData:oMySqlMain:QueryValue(cSQLQuery)
      IF cCorreos!=NIL
         IF !Empty(cCorreos)
            aCorreos := hb_ATokens(cCorreos, "," )
            nCuantos := Len( aCorreos )
         ENDIF
      ENDIF
   ENDIF
   WITH OBJECT TFormBlatNew():New()
      :cImgEmpresa:= AllTrim(::oSQLEmpresas:logo_cloud)
      :oSMTP_Server:value:= ::oSQLEmpresas:SMTP_SERVER
      :oSMTP_Port:value:= ::oSQLEmpresas:SMTP_PORT
      :oSMTP_UserName:value:= ::oSQLEmpresas:SMTP_USER
      :oSMTP_Password:value:= ::oSQLEmpresas:SMTP_PASSWORD
      :oRM_Auntenticar:nIndex := ::oSQLEmpresas:SMTP_AUNTENTICAR
      :oRM_SSL:nIndex:= ::oSQLEmpresas:SMTP_SSL
      :oED_FromName:Value:= ::oSQLEmpresas:nombre
      :oED_Remitente:Value:= ::oSQLEmpresas:SMTP_USER
      :oED_Remitente:value := ::oSQLEmpresas:SMTP_USER
      :oED_Asunto:value := "ENVIO CFDI Folio interno de la empresa: <" + AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ">"
      IF nCuantos > 0
         FOR nCorreo := 1 TO nCuantos
            IF !Empty( AllTrim( aCorreos[ nCorreo ] ) )
               :oLsB_Destinatarios:AddItem( AllTrim( aCorreos[ nCorreo ] ) )
            ENDIF
         NEXT nCorreo
      ENDIF
      IF File( cFileXML )
         :oLsB_Adjuntos:AddItem( cFileXML )
      ENDIF
      IF File( cFilePDF )
         :oLsB_Adjuntos:AddItem( cFilePDF )
      ENDIF
      cBodyEmail:= hb_utf8tostr(hb_oemtoansi(AllTrim(::oSQLEmpresas:SMTP_BODY)))
      // :oMEMO_Body:Value := StrTran( cBodyEmail, "#FOLIO_FACTURA#", ::oSQLHistorico:FOLIO_FACTURA )
      :oED_Destinatario:SetFocus()
      :ShowModal()
      lEnviado := :lSending
      IF lEnviado
         nCuantos := Len( :oLsB_Destinatarios:aItems )
         cCorreoSeleccionado:= :oNE_Seleccionado:Value
         IF nCuantos > 0
            cCorreos := ""
            IF nCuantos > 1
               FOR nCorreo := 1 TO nCuantos
                  cCorreos += :oLsB_Destinatarios:aItems[ nCorreo ] + ","
               NEXT nCorreo
            ELSE
               cCorreos += :oLsB_Destinatarios:aItems[ nCuantos ]
            ENDIF
            cCorreoSeleccionado:= cCorreos
         ENDIF
         cSQLQuery:= "UPDATE facturas_historico SET send_email='S',"+;
                     "correo='"+cCorreoSeleccionado+"' WHERE "+;
                     "id_empresa='"+::oSQLEmpresas:id_empresa+"' AND "+ ;
                     "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+ ;
                     "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"'"
         AppData:oMySqlMain:Execute(cSQLQuery)
         ::oSQLHistorico:RefreshCurrent()
         // ::oSQLHistorico:GoTo(nRecNo)
         MsgAlert( "Se ha enviado la factura al correo: "+::oSQLHistorico:correo )
      ENDIF
      :Close()
   END WITH
   IF lEnviado
      cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                  "id_cliente='"+::oSQLHistorico:ID_CLIENTE+"' AND "+;
                  "nif='"+::oSQLHistorico:RFC_CLIENTE+"'"
      oClientes:= AppData:oMySqlMain:Query(cSQLQuery)
      oClientes:nCursorLocation:= adUseClient
      oClientes:nCursorType:= adOpenDynamic
      oClientes:nLockType:= adLockOptimistic
      oClientes:Open()
      oClientes:Edit()
      oClientes:EMAIL:= cCorreos
      oClientes:Update()
      ::oSQLHistorico:RefreshCurrent()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormSiaCreditos

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD ReCalcularIVA( oSender ) CLASS TFormSiaCreditos
   LOCAL nPrecio, nImporte, nIVA, nFor, nValorIVA, nRecNo, cSQLQuery, xQueryValue

   IF ::oED_Iva:Value <= 0
      ::oED_Iva:Value := 0
      RETURN .F.
   ENDIF
   nIVA := ::oED_Iva:Value

   DO CASE
   CASE oSender:cText == "Regresar Precio del catalogo Partida Seleccionada"
      nRecNo := ::oSQLDetalle:RecNo()
      cSQLQuery := "SELECT precio FROM cat_articulos WHERE id_item='" + ::oSQLDetalle:ID_ITEM + "'"
      xQueryValue := AppData:oMySQLMain:QueryArray( cSQLQuery )
      IF xQueryValue != NIL
         IF xQueryValue > 0
            ::oSQLDetalle:Edit()
            ::oSQLDetalle:PRECIO := xQueryValue
            ::oSQLDetalle:Update()
            ::CalculaLinea()
         ENDIF
      ENDIF
      ::CalculaTotal( .T. )

   CASE oSender:cText == "Regresar Precio del Catalogo Todas las partidas"
   CASE oSender:cText == "Partida Más iva"
      nValorIVA := ( nIVA / 100 )
      nValorIVA := ::oSQLDetalle:PRECIO * nValorIVA
      nPrecio  := ::oSQLDetalle:PRECIO + nValorIVA
      ::oSQLDetalle:Edit()
      ::oSQLDetalle:PRECIO := nPrecio
      ::oSQLDetalle:Update()

      ::CalculaLinea()
      ::CalculaTotal( .T. )

   CASE oSender:cText == "Partida Menos iva"
      nValorIVA := 1 + ( nIVA / 100 )
      nPrecio  := ::oSQLDetalle:PRECIO / nValorIVA
      ::oSQLDetalle:Edit()
      ::oSQLDetalle:PRECIO := nPrecio
      ::oSQLDetalle:Update()

      ::CalculaLinea()
      ::CalculaTotal( .T. )

   CASE oSender:cText == "Todas las Partidas Más iva"
      nValorIVA := nIVA / 100
      WITH OBJECT ::oBrwDetalle
         FOR nFor := 1 TO Len( :aArrayData )
            nPrecio := :GetValue( 5, nFor )
            nImporte := nPrecio + ( nPrecio * nValorIVA )
            :SetValue( 5, nImporte, nFor )
            ::CalculaLinea( "TODAS" )
         NEXT
      END WITH
      ::CalculaTotal( .T. )

   CASE oSender:cText == "Todas las Partidas Menos iva"
      nValorIVA := 1 + ( nIVA / 100 )
      WITH OBJECT ::oBrwDetalle
         FOR nFor := 1 TO Len( :aArrayData )
            nPrecio := :GetValue( 5, nFor ) / nValorIVA
            :SetValue( 5, nPrecio, nFor )
            ::CalculaLinea( nFor, .T. )
         NEXT
      END WITH
      ::CalculaTotal( .T. )

   CASE oSender:cText == "SubTotales Más iva"
      // ::oTotalIVA:Value := nSumaIVA
      // ::oDescuento:value:= nSumaDesctos
      // ::oTotal:Value    := nSumaTotal

   CASE oSender:cText == "SubTotales Menos iva"
   ENDCASE

   ::oBrwDetalle:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_CFDI( oSender ) CLASS TFormSiaCreditos
  LOCAL cUUID,cSQLQuery,oSQLEmpresa,cFileResponse,cParams,cRespuesta,nPosFecha,dAcuseRecibo
  LOCAL cCommand,oWSh,cNameDir_TMP,cRFC_Emisor,cDir_TMP,lRetorno,xRetorno,cString,Handle,cFolioVenta
  LOCAL cPassword,cKeyWord,oSQLClaves,cMotivo,lCancelar,cCer,cKey,cPass,cRFC,cFileCONF,cFechaVenta

  cMotivo:= ""
  lCancelar:= .F.
  WITH OBJECT TFormCancelarCFDI():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          cMotivo:= :oBrwMotivos:aGridData[ :oBrwMotivos:nIndex, 1 ]
          lCancelar:= .T.
       ENDIF
  END WITH
  IF !lCancelar
     RETURN .F.
  ENDIF

  cRFC_Emisor:= ::oSQLEmpresas:NIF
  cCer:= AllTrim( ::oSQLEmpresas:file_cer )
  cKey:= AllTrim( ::oSQLEmpresas:file_key )
  cPass:= AllTrim( ::oSQLEmpresas:password_cer )
  cRFC:= AllTrim( ::oSQLEmpresas:NIF )
  Wait_Off()

  cNameDir_TMP:= Application:cDirectory + "EMPRESAS"
  cNameDir_TMP:= cNameDir_TMP + "\" + AllTrim( cRFC_Emisor )

  cDir_TMP:= cNameDir_TMP + "\CANCELACIONES"
  IF !hb_DirExists( cDir_TMP )
     MAKEDIR( cDir_TMP )
  ENDIF

  TEXT INTO cString

   # Archivo de configuracion
   # Un # al principio de la linea, hace que se considere como un comentario
   # Las llaves pueden tener hijos si se encierran entre { }
   # Las llaves pueden tener valores asignados si se les pone el simbolo =

   # Lista de PACs
   PAC
      {
      # Este valor hace que se ignore el PAC con el que se envia a timbrar desde su programa
      Obligado
         {
         # Si pone el valor PAC=facturista.com;
         # se usara nuestro PAC de respaldo

         CadenaTimbrado=PAC=facturista.com13;
         CadenaEstadoCuenta=PAC=facturista.com13;
         CadenaCancelacion=PAC=facturista.com13;
         CadenaRecuperacion=PAC=facturista.com13;
         }
      }

   # Aqui configuramos si se ejecuta el archivo de procesamiento postimbrado ( libfacturista_postim.bat )
   # cuando haya un timbrado exitoso
   Postimbrado
      {
      #Activo=true

      # Asincrono indica que no esperaremos a que termine la ejecucion de libfacturista_postim.bat
      #Asincrono=true

      # Visible indica que se vera la consola o ventana negra cuando se ejecutan programas en segundo plano desde libfacturista_postim.bat
      #Visible=true
      }

   CSD
      {
      # Aqui van los RFCs emisores, con la ruta de su llave privada, contrasena y la ruta del certificado
      # Esto sirve para las cancelaciones, ya que la mayoria de los PAC requieren que se envie el CSD
      # No es necesario ponerlos si usted envia esos parametros en la cadena que le pasa a cfdi_cancelar()

      AAA010101AAA
            {
            ArchivoLlavePrivada=aaa010101aaa__csd_01.key
            Contrasena=12345678a
            ArchivoCertificado=aaa010101aaa__csd_01.cer
            }

      AAD990814BP7
         {
           ArchivoLlavePrivada=aad990814bp7_1210261233s.key
           Contrasena=12345678a
           ArchivoCertificado=aad990814bp7_1210261233s.cer
         }

     $1
         {
           ArchivoCertificado=$2
           ArchivoLlavePrivada=$3
           Contrasena=$4
         }
   }

  ENDTEXT
  cFileCONF:= Application:cDirectory + "facturista.conf"
  IF !hb_FileExists(cFileCONF)
      Handle := hb_FCreate(cFileCONF, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
      IF Handle == F_ERROR
      ENDIF
      cString:= Expand( cString, cRFC, cCer, cKey, cPass )
      cString:= StrTran( cString, "'", "" )
      FWrite( Handle,cString,Len(cString) )
      FClose( Handle )
  ENDIF
  IF At("-",::oSQLHistorico:uuid)>0
     cUUID:= AllTrim(::oSQLHistorico:uuid)
     cFileResponse:= cDir_TMP + "\"+cUUID+"_Folio_"+::oSQLHistorico:FOLIO_FACTURA+".XML"
     cSQLQuery:= "SELECT * FROM cat_empresas "+ ;
                 "WHERE id_empresa='" + AllTrim(::oSQLHistorico:id_empresa) + "'"
     oSQLEmpresa:= AppData:oMySqlMain:Query( cSQLQuery )
     oSQLEmpresa:Open()
     IF MsgNoYes( "ESTA SEGURO QUE DESEA CANCELAR EL CFDI", "Cancelación de UUID" )
        Wait_On("Cancelando.. " +cUUID+CRLF+cFileResponse )
        cCommand:= Application:cDirectory + 'facturista --cancelar '+ ;
                   'RFC=' + AllTrim(oSQLEmpresa:NIF) + ;
                   ';UUID='+ cUUID +;
                   ';ArchivoLlavePrivada='+cKey+;
                   ';Contrasena='+cPass+;
                   ';ArchivoCertificado='+cCer+;
                   ';Motivo=' + cMotivo + " 2>"+cFileResponse
        OpenCommandMsDos(cCommand)
        IF hb_FileExists( cFileResponse )
           cFileResponse:= MemoRead( AllTrim(cFileResponse) )
           IF At( "EstatusUUID>201", cFileResponse ) > 0
              cSQLQuery:= "UPDATE facturas_historico SET "+;
                          "acuse_sat='" + cFileResponse + "'," + ;
                          "vigente='X' WHERE "+;
                          "uuid='" + cUUID + "' AND "+ ;
                          "id_empresa='" + AppData:cIDCompany + "'"
              AppData:oMySqlMain:Execute(cSQLQuery)
              Wait_Off()
              MsgAlert( "CANCELACION EXITOSA!")
              ::oSQLHistorico:RefreshCurrent()
              ::oDBBrowse2:Refresh()
           ELSE
              MsgMemo("No fué posible realizar la cancelación:"+CRLF+;
                      cFileResponse, "ERROR! de CANCELACIÓN", .F.)
           ENDIF
        ENDIF
     ENDIF
   ENDIF
   Wait_Off()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormSiaCreditos

   ::oFolderPage2:lEnabled:= .F.
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   ::oTabCtrl:nIndex := 1
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   ::oFolderPage2:lEnabled  := .F.
   ::oBtnImportarVenta:lEnabled := .F.
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   ::oDBBrowse2:SetFocus(.T.)
   ::oDBBrowse2:GoRight()

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormSiaCreditos

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         // MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormSiaCreditos

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormSiaCreditos
   LOCAL cSQLQuery,oSQLCliente,cNotas

   IF ::oBrwDetalle:nLen = 0
      MsgStop( "NO HAY DETALLE DE CONCEPTO y/o PRODUCTOS" )
      RETURN .F.
   ENDIF
   IF Empty(::oED_UsoCFDI:Value)
      MsgStop( "EL USO DEL CFDI NO DEBE DE QUEDAR VACIO" )
      ::oED_UsoCFDI:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF Empty(::oED_Regimen:Value)
      MsgStop( "EL REGIMEN FISCAL NO DEBE DE QUEDAR VACIO" )
      ::oED_Regimen:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF ::oSQLHistorico:lOnEdit() .OR. ::oSQLHistorico:lOnAppend()
      ::oSQLHistorico:Cancel()
   ENDIF
   cNotas:= ""
   IF !Empty(::oMemo_Notes:Value)
      cNotas:= ::oMemo_Notes:Value
   ENDIF
   TEXT INTO cSQLQuery
      UPDATE facturas_historico SET
      uso_cfdi=?, regimen_receptor=?, forma_pago=?, notas=?
      WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
   ENDTEXT
   cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                                             ::oED_UsoCFDI:Value,;
                                             ::oED_Regimen:Value, ;
                                             ::oED_FormaDePago:Value, ;
                                             cNotas, ;
                                             ::oNE_FolioFactura:cargo,;
                                             DToS(::oED_FechaFactura:Value),;
                                             AppData:cIDCompany )
   AppData:oMySQLMain:Execute( cSQLQuery )
   ::oSQLHistorico:RefreshCurrent()
   IF ::oBtnImportarVenta:Cargo!=NIL
      IF !::oBtnImportarVenta:Cargo
         // ::CalculaTotal( .T. )
      ENDIF
   ELSE
      // ::CalculaTotal( .T. )
   ENDIF
   IF ::oFolderPage2:lEnabled
      ::oFolderPage2:lEnabled := .F.
      IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Cancel()
      ENDIF
      ::oTabCtrl:nIndex := 1
   ENDIF
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   ::oSQLHistorico:Refresh()
   ::oSQLDetalleMain:Refresh()
   ::oDBBrowse2:SetFocus(.T.)
   ::oDBBrowse2:GoRight()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CambiarTotales( oSender ) CLASS TFormSiaCreditos

   WITH OBJECT TFormSubTotales():New()
      :oNE_Sumatoria:Value := ::oNE_Sumatoria:Value
      :oNE_PorCienIVA:Value := 16
      :oNE_ImporteIVA:Value := ::oNE_ImporteIVA:Value
      :oNE_TotalGeneral:Value := ::oNE_TotalGeneral:Value
      :ShowModal()
      IF :nModalResult == mrOK
         IF !::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Edit()
         ENDIF
         ::oSQLHistorico:sumatoria:= :oNE_Sumatoria:Value
         ::oSQLHistorico:iva:= :oNE_ImporteIVA:Value
         ::oSQLHistorico:subtotal_iva := :oNE_TotalGeneral:Value
         ::oSQLHistorico:total:= :oNE_TotalGeneral:Value
         ::oSQLHistorico:descuentos:= 0
         ::oSQLHistorico:subtotal_descuento := 0
         ::oSQLHistorico:iva_porciento:= 16
         IF ::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Update()
         ENDIF
         ::oBV_Totales:Redraw()
      ENDIF
      :Close()
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD Generar_PDF(nConFolio,lOpenPDF) CLASS TFormSiaCreditos
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError,cSQLQuery

   IF lOpenPDF==NIL
      lOpenPDF:= .T.
   ENDIF
   IF nConFolio==NIL
      nConFolio:= 77
   ENDIF
   Wait_On("Generando archivo PDF.. espere por favor")
   cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
    cFileXML:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
   lUUid:= .F.
   IF !hb_FileExists(cFileXML)
      IF ::oSQLHistorico:XML_PAC!=NIL
         IF !Empty(Alltrim(::oSQLHistorico:XML_PAC))
            handle := hb_FCreate(cFileXML, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
            IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
            ENDIF
            cXMLBody:= Alltrim(::oSQLHistorico:XML_PAC)
            FWrite( handle,cXMLBody,Len(cXMLBody) )
            FClose( handle )
         ENDIF
      ENDIF
   ELSE
      IF ::oSQLHistorico:UUID!=NIL
         IF Empty(AllTrim(::oSQLHistorico:UUID))
            lUUid:= .T.
         ENDIF
      ELSE
         lUUid:= .T.
      ENDIF
   ENDIF
   IF lUUid
      hXML:= cfdi_xml_cargar( 0, cFileXML )
      aCFDI:= { "", "", "", "", "", "", "", "", "", "" }
      aCFDI[ 1]:= cfdi_cadena_original( hXML )
      aCFDI[ 2]:= cfdi_cadena_original_sat( hXML )
      aCFDI[ 3]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloCFD" )
      aCFDI[ 4]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloSAT" )
      aCFDI[ 5]:= "" // cfdi_numero_certificado(h)
      aCFDI[ 6]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","NoCertificadoSAT" )
      aCFDI[ 7]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","FechaTimbrado" )
      aCFDI[ 8]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante", "fecha" )
      aCFDI[ 9]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","UUID" )
      TEXT INTO cString
        UPDATE facturas_historico SET
           fecha_timbrado=?,cadena_original=?,cadena_timbre=?,sello_cfdi=?,
           sello_timbre=?,certificado_sat=?,certificado_cfdi=?,
           uuid=?,estatus=?,vigente=?,xml_pac=?
           WHERE
           folio_factura=? AND id_empresa=?
      ENDTEXT
      cString:= AppData:oMySQLMain:BuildSQLSt(cString, ;
                 aCFDI[7],aCFDI[1],aCFDI[2],aCFDI[3],aCFDI[4],aCFDI[6],aCFDI[5],aCFDI[9],;
                 "T", "S", MemoRead(cFileXML), ::oSQLHistorico:folio_factura,::oSQLHistorico:id_empresa )
      AppData:oMySQLMain:Execute(cString)
      cfdi_destruir( hXML )
   ENDIF
   WITH OBJECT TFacturaPDF():Create()
      :New( cFileXML, cDirPDF, 0, Self)
      cFilePDF := :cFilePDF
      cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
                  "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                  "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                  "id_empresa='"+::oSQLHistorico:id_empresa+"'"
      :oSQLFacturas:= AppData:oMySQLMain:Query(cSQLQuery)
      :oSQLFacturas:nCursorLocation:= adUseClient
      :oSQLFacturas:nCursorType:= adOpenDynamic
      :oSQLFacturas:nLockType:= adLockOptimistic
      :oSQLFacturas:Open()

      cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                   "FROM facturas_detalle AS detalle " + ;
                   "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                   "WHERE "+;
                   "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                   "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                   "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"

      :oSQLDetalle:= AppData:oMySQLMain:Query(cSQLQuery)
      :oSQLDetalle:nCursorLocation:= adUseClient
      :oSQLDetalle:nCursorType:= adOpenDynamic
      :oSQLDetalle:nLockType:= adLockOptimistic
      :oSQLDetalle:Open()

      IF ::oSQLHistorico:NOTAS!=NIL
         IF !Empty(::oSQLHistorico:NOTAS)
            :cNotasObs:= ::oSQLHistorico:NOTAS
         ENDIF
      ENDIF
      IF ::oSQLHistorico:VIGENTE == "X"
         :lCancelada:= .T.
      ENDIF
      IF ::oSQLHistorico:tipo_comprobante=="P"
         :cEsComplemento:= "SI"
      ENDIF
      IF ::oSQLHistorico:folio_venta!= NIL
         IF !Empty(::oSQLHistorico:folio_venta)
            :cFolioTicket:= ::oSQLHistorico:folio_venta
         ENDIF
      ENDIF
      Wait_Off()
      IF :ImprimeFactura()
         :End( .F. )
      ENDIF
      IF HB_ISPOINTER( :pPdf )
         HPDF_Free( :pPdf )
      ENDIF
      ::oSQLHistorico:RefreshCurrent()
      IF lOpenPDF
         IF ! HB_FileExists( Application:cDirectory + "sumatrapdf.exe" )
            nError:= wapi_ShellExecute( 0, 'open', cFilePDF, , 0, 0 )
            IF nError=0
               WITH OBJECT TFormViewPDF():New(Self)
                    :cFilePDF:= cFilePDF
                    :nShowMode:= smMAXIMIZE
                    :ShowModal()
               END WITH
            ENDIF
         ELSE
            WITH OBJECT TFormViewPDF():New(Self)
                 :cFilePDF:= cFilePDF
                 :nShowMode:= smMAXIMIZE
                 :ShowModal()
            END WITH
         ENDIF
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD GenerarPDFtoEmail() CLASS TFormSiaCreditos
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,hXML,lUUid
   LOCAL cSQLQuery

   cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"

   cFileXML:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

   lUUid:= .F.
   IF !hb_FileExists(cFileXML)
      handle := hb_FCreate(cFileXML, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
      IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
      ENDIF
      IF ::oSQLHistorico:XML_PAC!=NIL
         IF !Empty(Alltrim(::oSQLHistorico:XML_PAC))
            handle := hb_FCreate(cFileXML, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
            IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
            ENDIF
            cXMLBody:= Alltrim(::oSQLHistorico:XML_PAC)
            FWrite( handle,cXMLBody,Len(cXMLBody) )
            FClose( handle )
         ENDIF
      ENDIF
   ELSE
      IF ::oSQLHistorico:UUID!=NIL
         IF Empty(AllTrim(::oSQLHistorico:UUID))
            lUUid:= .T.
         ENDIF
      ELSE
         IF Empty(AllTrim(::oSQLHistorico:UUID))
            lUUid:= .T.
         ENDIF
      ENDIF
   ENDIF

   IF lUUid
      hXML:= cfdi_xml_cargar( 0, cFileXML )

      aCFDI:= { "", "", "", "", "", "", "", "", "", "" }
      aCFDI[ 1]:= cfdi_cadena_original( hXML )
      aCFDI[ 2]:= cfdi_cadena_original_sat( hXML )
      aCFDI[ 3]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloCFD" )
      aCFDI[ 4]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloSAT" )
      aCFDI[ 5]:= "" // cfdi_numero_certificado(h)
      aCFDI[ 6]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","NoCertificadoSAT" )
      aCFDI[ 7]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","FechaTimbrado" )
      aCFDI[ 8]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante", "fecha" )
      aCFDI[ 9]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","UUID" )

      ::oSQLHistorico:Edit()
      ::oSQLHistorico:fecha_timbrado:= "X'" + StringToHex( aCFDI[ 7 ] ) + "'"
      ::oSQLHistorico:cadena_original:= aCFDI[ 1 ]
      ::oSQLHistorico:cadena_timbre  := aCFDI[ 2 ]
      ::oSQLHistorico:sello_cfdi     := aCFDI[ 3 ]
      ::oSQLHistorico:sello_timbre   := aCFDI[ 4 ]
      ::oSQLHistorico:certificado_sat:= aCFDI[ 6 ]
      ::oSQLHistorico:certificado_cfdi:= aCFDI[ 5 ]
      ::oSQLHistorico:uuid            := aCFDI[ 9 ]
      ::oSQLHistorico:estatus:='T'
      ::oSQLHistorico:vigente:='S'
      ::oSQLHistorico:xml_pac:= MemoRead(cFileXML)
      ::oSQLHistorico:Update()
      ::oSQLHistorico:RefreshCurrent()
      cfdi_destruir( hXML )

   ENDIF
   WITH OBJECT TFacturaPDF():Create()
      :New( cFileXML, cDirPDF, 0, Self)
      cFilePDF:= :cFilePDF
      IF ::oSQLHistorico:VIGENTE == "X"
         :lCancelada:= .T.
      ENDIF
      IF ::oSQLHistorico:folio_venta!= NIL
         IF !Empty(::oSQLHistorico:folio_venta)
            :cFolioTicket:= ::oSQLHistorico:folio_venta
         ENDIF
      ENDIF
      cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
                  "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                  "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                  "id_empresa='"+::oSQLHistorico:id_empresa+"'"
      :oSQLFacturas:= AppData:oMySQLMain:Query(cSQLQuery)
      :oSQLFacturas:nCursorLocation:= adUseClient
      :oSQLFacturas:nCursorType:= adOpenDynamic
      :oSQLFacturas:nLockType:= adLockOptimistic
      :oSQLFacturas:Open()

      cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                   "FROM facturas_detalle AS detalle " + ;
                   "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                   "WHERE "+;
                   "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                   "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                   "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"

      :oSQLDetalle:= AppData:oMySQLMain:Query(cSQLQuery)
      :oSQLDetalle:nCursorLocation:= adUseClient
      :oSQLDetalle:nCursorType:= adOpenDynamic
      :oSQLDetalle:nLockType:= adLockOptimistic
      :oSQLDetalle:Open()

      IF :ImprimeFactura()
         :End( .F. )
      ENDIF
      IF HB_ISPOINTER( :pPdf )
         HPDF_Free( :pPdf )
      ENDIF
      ::oSQLHistorico:RefreshCurrent()
   END WITH

RETURN cFilePDF

//------------------------------------------------------------------------------
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormSiaCreditos

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,aItems,nRegistros

  nRegistros:= ::oSQLDetalle:RecCount()
  ::lAddItems:= .T.
  WITH OBJECT TFormItemsDetalle():New( Self )
       :oBV_DatosGets:lEnabled:= .T.
       :oBV_BtnsOkCancel:lEnabled:= .T.
       :nCapturaItem:= nRegistros
       :oBtnAddPartida:lEnabled:= .F.
       :oBtnDelPartida:lEnabled:= .F.
       :lCapturaSIA:= .T.
       :oED_IvaConcepto:Value:= ::oED_IVA:Value
       :oED_IdItem:SetFocus(.T.)
       :ShowModal()
  END WITH
  ::oSQLDetalle:Refresh()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormSiaCreditos

   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF
   ::oSQLDetalle:Delete()
   ::CalculaTotal(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD BV_SiaPedidosCheckState( oSender ) CLASS TFormSiaCreditos

   LOCAL aControls, aContrl

   FOR EACH aContrl IN oSender:aControls
      IF aContrl:iskindof( "TLabel" )
         IF oSender:lEnabled
            IF aContrl:cText = "Importar Ventas de Oregano-Gourmet o Sistemas SIA"
               aContrl:nClrText := 0xFF4F4F
            ELSE
               aContrl:nClrText := clWindowText
            ENDIF
         ELSE
            aContrl:nClrText := 0x5B5B5B
         ENDIF
      ENDIF
   NEXT

RETURN NIL

#xtranslate redondear(<nVal>,<nDec>) => val(str(<nVal>,20,<nDec>))

//------------------------------------------------------------------------------
METHOD CbxTipoComprobanteExit( oSender, oNextCtl ) CLASS TFormSiaCreditos

   IF oSender:value=="N"
      ::oED_CondicionPago:Value:= ""
      ::oED_CondicionPago:lEnabled:= .F.
   ELSEIF oSender:value=="P" .OR. oSender:value=="T"
      IF oSender:value=="P"
      ENDIF
      ::oED_CondicionPago:Value:= ""
      ::oED_CondicionPago:lEnabled:= .F.
      ::oED_Descuento:Value:= 0
      ::oED_Descuento:lEnabled:= .F.
      ::oED_UsoCFDI:Value:= "P01"
      ::oED_UsoCFDI:lEnabled:= .F.
   ELSEIF oSender:value=="E"
      ::oED_UsoCFDI:Value:= "G02"
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn3GetData( oSender, Value, nImage ) CLASS TFormSiaCreditos
   DO CASE
      CASE Value == "S"; nImage := 6; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBrowseItems( oSender ) CLASS TFormSiaCreditos
   /*
   WITH OBJECT TFormItemsDetalle():New( Self )
      :ShowModal()
   END WITH
   */
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormSiaCreditos
  LOCAL nSuma, nSubTotal, nDescuentos, nIva, nTotal, aItems, aDetalle, cQuery, nTotFlete, nIvaFlete
  LOCAL nFactorFlete, nFactorUtilidad, nCostoReal, nPrecioSugerido, nUtilidad

  Wait_On( "Actualizando datos en el servidor... por favor espere un momento" )
  IF ! AppData:oMySQLMain:Connect()
      Wait_Off()
      MsgStop( "LA CONEXION CON EL SERVIDOR SE PERDIO..(MySQL)", "SoftAdmin" )
      RETURN .F.
  ENDIF
  IF ::oSqlDetalle:lOnAppend()
     ::oSqlDetalle:Cancel()
  ENDIF
  IF ::oSqlDetalle:lOnEdit()
     ::oSqlDetalle:Cancel()
  ENDIF
  ::oED_FolioInternoPagos:lEnabled:= .F.
  ::oED_Parcialidad_Pagos:lEnabled:= .F.
  ::oED_ImportePagado:lEnabled:= .F.
  ::oED_SaldoAnt_Pagos:lEnabled:= .F.
  ::oED_SaldoIns_Pagos:lEnabled:= .F.
  ::oCbxMetodoPagoDR:lEnabled:= .F.

  ::oBtnOkDR:lEnabled:= .F.
  ::oBtnUndoDR:lEnabled:= .F.
  ::oFolderPage2:lEnabled:= .F.
  IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
  ENDIF
  IF !::oToolBar:lEnabled
     ::oToolBar:lEnabled := .T.
  ENDIF
  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage3:lEnabled:= .F.
  ::oFolderPage4:lEnabled:= .F.
  ::oFolderPage8:lEnabled:= .T.
  ::oTabCtrl:nIndex:= 1
  ::oDBBrowse2:SetFocus(.T.)
  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerCountTimer( oSender ) CLASS TFormSiaCreditos
   LOCAL cSQLQuery,nRecs,dFechaUno,dFechaDos,cFechaUno,cFechaDos,nResult,aPagos,aDocs
   LOCAL nIva,nSumatoria,nImporteIVA,nSubTotal,nDescuentos

   ::oTimerCount:Stop()
   IF ::oDBBrowse2:nLen<=0
      RETURN NIL
   ENDIF
   ++::nContadoRec
   IF ::nContadoRec>30
      nResult:= MYSQL_PING( AppData:oMySQLMain:Handle )
      IF nResult!=0
         MsgAlert( "La conexión con el servidor se perdio.. se cerrará")
         IF ValType(::oTimer)="O"
            ::Sender:End()
            ::oTimerHoraFactura:End()
         ENDIF
         ::End()
         RETURN .F.
      ENDIF
      dFechaUno:= ::oED_FechaUnoFiltro:Value
      dFechaDos:= ::oED_FechaDosFiltro:Value
      cSQLQuery:= "SELECT count(*) FROM facturas_historico WHERE " + ;
                   "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                   "fecha_factura>='" + DToS(dFechaUno) + "' AND " + ;
                   "fecha_factura<='" + DToS(dFechaDos) + "'"
      nRecs := AppData:oMySQLMain:QueryValue( cSQLQuery )
      IF ValType( nRecs ) = "N"
         IF nRecs != ::oSQLHistorico:RecCount()
            WITH OBJECT ::oSQLHistorico
                 :Close()
                 :oDataSource:= AppData:oMySQLMain
                  cSQLQuery:= "SELECT count(*) FROM facturas_historico WHERE " + ;
                               "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                               "fecha_factura>='" + DToS(dFechaUno) + "' AND " + ;
                               "fecha_factura<='" + DToS(dFechaDos) + "' ORER BY "+;
                               "fecha_factura,folio_factura"
                 :lOpen := .T.
            END WITH
            ::oDBBrowse2:SetFocus(.T.)
         ENDIF
      ENDIF
      ::nContadoRec:= 0
   ENDIF
   IF ::oDBBrowse2:nLen>0
      IF ::oSQLHistorico:ID_CLIENTE!=NIL
         IF !Empty(AllTrim(::oSQLHistorico:ID_CLIENTE))
            cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
                         "nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + "' AND "+;
                         "id_cliente='" + AllTrim( ::oSQLHistorico:ID_CLIENTE ) + "'"
         ELSE
            cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + "'"
         ENDIF
      ELSE
         cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                      "nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + "'"
      ENDIF
      WITH OBJECT ::oSQLClientes
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= cSQLQuery
         :Close()
         :lOpen := .T.
      END WITH
      cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                   "FROM facturas_detalle AS detalle " + ;
                   "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                   "WHERE "+;
                   "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                   "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                   "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
      WITH OBJECT ::oSQLDetalleMain
           :oDataSource:= AppData:oMySQLMain
           :cSelect := cSQLQuery
           :Close()
           :lOpen := .T.
           IF !:lOpen
              :Close()
              MsgStop( "No se puede abrir DETALLES" )
           ENDIF
           :SaveState(.T.) // B00006232
      END WITH
      nIva := 0
      nSumatoria:= 0
      nImporteIVA:= 0
      nSubTotal:= 0
      nDescuentos:= 0
      WITH OBJECT ::oSQLDetalleMain
         :GoTop()
         DO WHILE ! :Eof()
            IF ::oSQLDetalleMain:iva_importe > 0
               nIva := ::oSQLDetalleMain:iva_importe
            ELSE
               nIva := 0
            ENDIF
            nSumatoria += ::oSQLDetalleMain:subtotal_coniva
            nDescuentos+= ::oSQLDetalleMain:descuento
            nSubTotal  += ::oSQLDetalleMain:total
            nImporteIVA+= ::oSQLDetalleMain:iva_importe
            :Skip()
         ENDDO
         :RestoreState(.T.)
      END WITH
      ::oNE_SubTotalSIA:Value:= ::oSQLHistorico:SUMATORIA
      ::oNE_DescuentoSIA:Value:= ::oSQLHistorico:DESCUENTOS
      ::oNE_IVASIA:Value:= ::oSQLHistorico:IVA
      ::oNE_TotalSIA:Value:= ::oSQLHistorico:TOTAL
      IF ::oSQLHistorico:METODO_PAGO!=NIL
         IF !Empty(::oSQLHistorico:METODO_PAGO)
         ENDIF
      ENDIF
      IF ::oSQLHistorico:id_empresa!=NIL
         IF ::oSQLHistorico:fecha_factura!=NIL
            IF ::oSQLHistorico:folio_factura!=NIL
               cSQLQuery:= "SELECT folio_factura,uuid,subtotal_pago,iva_pago,importe_pago FROM det_complemento_pagos WHERE "+;
                           "id_empresa='" + ::oSQLHistorico:id_empresa + "' AND " + ;
                           "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                           "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
               aPagos:= AppData:oMySQLMain:QueryArray( cSQLQuery )
               IF aPagos!=NIL
                  IF Len( aPagos ) > 0
                     ::oBrwDoctosRel:aArrayData:= aPagos
                     ::oNE_SubTotalSIA:Value:= 0.00
                     ::oNE_DescuentoSIA:Value:= 0.00
                     ::oNE_IVAsia:Value:= 0.00
                     ::oNE_TotalSIA:Value:= 0.00
                     FOR EACH aDocs IN ::oBrwDoctosRel:aArrayData
                        ::oNE_SubTotalSIA:Value+= aDocs[3]
                        ::oNE_IVAsia:Value     += aDocs[4]
                        ::oNE_TotalSIA:Value   += aDocs[5]
                     NEXT
                  ENDIF
               ENDIF
            ENDIF
         ENDIF
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD TimerHoraFacturaTimer( oSender ) CLASS TFormSiaCreditos
   ::oNE_HoraFactura:Value:= Time()
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column1GetData( oSender, Value, nImage ) CLASS TFormSiaCreditos
   IF ValType(Value)=="C"
      DO CASE
      CASE Value == "P"; nImage := 1; Value := ""
      CASE Value == "T"; nImage := 2; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      ENDCASE
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column2GetData( oSender, Value, nImage ) CLASS TFormSiaCreditos
   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column3GetData( oSender, Value, nImage ) CLASS TFormSiaCreditos
   DO CASE
   CASE Value == "S"; nImage := 6; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage ) CLASS TFormSiaCreditos

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormSiaCreditos
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]>0
     IF !::oBrwNotasDeVenta:IsMultipleEdit() .and. !lCanceled
         ::oBrwNotasDeVenta:SetValue( 6, Value )
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit ) CLASS TFormSiaCreditos
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]=0
     RETURN .F.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImportarVentaClick( oSender ) CLASS TFormSiaCreditos
  LOCAL lExisteVenta

  IF Empty( ::oED_FolioVenta:Value )
      ::oBtnAddItem:SetFocus(.t.)
      ::oBtnAddItem:Click()
      RETURN .T.
  ENDIF
  IF !::lAddOther
     ::oNE_Sumatoria:Value:= 0
     ::oNE_ImporteDescuento:Value := 0
     ::oNE_SubDescuento:Value:= 0
     ::oNE_ImporteIVA:Value:= 0
     ::oNE_SubIVA:Value:= 0
     ::oNE_TotalGeneral:Value := 0
  ENDIF
  WITH OBJECT ::oSQLDetalle
       :oDataSource:= AppData:oMySQLMain
       :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                  "FROM facturas_detalle AS detalle " + ;
                  "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                  "WHERE '0'"
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                   :cLastError, "Error de conexion.." )
          RETURN NIL
       ENDIF
  END WITH
  lExisteVenta:= .F.
  lExisteVenta:= ::ImportarVentasDeSIA()
  IF lExisteVenta
     ::oSQLDetalle:GoTop()
     ::oED_TotalVentaOG:lEnabled:= .F.
     ::oBrwDetalle:SetFocus()
  ENDIF
  ::oCbxCajas:lEnabled:= .F.
  ::oED_FolioVenta:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD ImportarVentasDeSIA( aSales ) CLASS TFormSiaCreditos
   LOCAL cCaja, nRemision, cQuery, nn, nLenArray,aPartidas
   LOCAL nIVA, nImporte, nPrecioDescto,nTotalConIVA, nTotalSinIVA
   LOCAL nPrecioItem, nImporteDescto, nSubTotDescto, nPrecioIVA, nDescuento, cTipoDeIVA

   aPartidas:= {}

   Wait_On( "Importando detalle de ventas de SIA..", "Importar Ventas" )
   cCaja:= ::aCajas[ ::oCbxCajas:nIndex, 1 ]
   IF !Empty( ::oED_FolioVenta:Value )
      nRemision:= Val( ::oED_FolioVenta:Value )
   ENDIF
   IF ::lEditarFactura  .and. !::lAddOther
      cQuery:= "DELETE FROM facturas_detalle WHERE "+;
               "id_empresa='" + ::oSQLHistorico:id_empresa + "' AND " + ;
               "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
      AppData:oMySQLMain:Execute(cQuery)
      ::oSQLDetalle:Refresh()
   ENDIF
   ::oDbfRemisionD:OrdSetFocus(1)
   ::oDbfRemisionM:OrdSetFocus(3)
   IF ::oDbfRemisionM:Seek( cCaja + Str( nRemision, 7 ) )
      IF ::oDbfFacturaD:Seek( cCaja + Str( nRemision, 7) )
         DO WHILE ::oDbfFacturaD:CLA_CAJA + Str(::oDbfFacturaD:NFOLIO,7) == ;
                  ::oDbfRemisionM:CLA_CAJA + Str(::oDbfRemisionM:NFOLIO,7)
            ::GrabarVentasDeSIA()
            ::oDbfFacturaD:Skip()
         ENDDO
      ELSE
         Wait_Off()
         MsgStop( "NO EXISTE EL DETALLE DE LA FACTURA EN SIA: " + AllTrim(::oED_FolioVenta:Value) + " EN LA CAJA: "+ cCaja, ;
                  "Aviso del Sistema")
         RETURN .F.
      ENDIF
   ELSE
      Wait_Off()
      MsgStop( "NO EXISTE EL FOLIO DE REMISION: " + AllTrim(::oED_FolioVenta:Value) + " EN LA CAJA: "+ cCaja, ;
               "Aviso del Sistema")
      RETURN .F.
   ENDIF
   Wait_Off()
   ::oSQLDetalle:Refresh()
   ::oSQLDetalle:GoTop()
   ::oSQLHistorico:Refresh()

RETURN .T.

//------------------------------------------------------------------------------
METHOD GrabarVentasDeSIA() CLASS TFormSiaCreditos
   LOCAL cSQLQuery, aClientes, nIVA, nImporte, nFolioFactura, nPrecioDescto
   LOCAL nPrecioItem, nImporteDescto, nSubTotDescto, nPrecioIVA, nDescuento, cTipoDeIVA
   LOCAL nTotalConIVA, nTotalSinIVA, nLastFolio, aFolios, aLastFolios, nLen, nn
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   Wait_On("Grabando datos en sistema..", "Oregano, Software")
   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
   IF ::oNE_CodeCliente:Value!=NIL
      IF !Empty( AllTrim( ::oNE_CodeCliente:Value ) )
         cSQLQuery := "SELECT id_cliente," + ;          // 1
                      "nif,"         +  ;         // 2
                      "nombre_cliente,"  + ;     // 3
                      "domicilio,"   + ;          // 4
                      "no_interior," + ;          // 5
                      "no_exterior," + ;         // 6
                      "colonia,"     + ;          // 7
                      "cod_postal,"  + ;          // 8
                      "localidad,"   + ;          // 9
                      "municipio,"   + ;          // 10
                      "estado,"      + ;          // 11
                      "precio,"      + ;          // 12
                      "pais,uso_cfdi "        + ;          // 13
                      "FROM cat_clientes " + ;
                      "WHERE nif='"  + ::oED_RFC:Value + "' AND "+;
                      "id_cliente='" + AllTrim( ::oNE_CodeCliente:Value ) + "'"
      ENDIF
   ELSE
      cSQLQuery := "SELECT id_cliente," + ;          // 1
                  "nif,"         +  ;         // 2
                  "nombre_cliente,"  + ;     // 3
                  "domicilio,"   + ;          // 4
                  "no_interior," + ;          // 5
                  "no_exterior," + ;         // 6
                  "colonia,"     + ;          // 7
                  "cod_postal,"  + ;          // 8
                  "localidad,"   + ;          // 9
                  "municipio,"   + ;          // 10
                  "estado,"      + ;          // 11
                  "precio,"      + ;          // 12
                  "pais,uso_cfdi "        + ;          // 13
                  "FROM cat_clientes WHERE nif='" + AllTrim(::oED_RFC:Value) + "'"
   ENDIF
   WITH OBJECT ::oSQLClientes
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= cSQLQuery
      :Close()
      :lOpen := .T.
   END WITH
   IF ::oSQLHistorico:lOnAppend()
      ::oSQLEmpresas:refresh()
      nFolioFactura := ::oSQLEmpresas:FOL_FACTURAS + 1
      nLastFolio := 0
      cSQLQuery := "SELECT id_empresa,folio_factura FROM facturas_historico " + ;
                   "WHERE id_empresa='" + AppData:cIDCompany + "' " + ;
                   "ORDER BY folio_factura"
      aLastFolios := AppData:oMySQLMain:QueryArray( cSQLQuery )
      nLen := Len( aLastFolios )
      IF nLen > 0
         FOR EACH aFolios IN aLastFolios
             aFolios[ 2 ] := Val( aFolios[ 2 ] )
         NEXT
         aLastFolios := ASort( aLastFolios,, , {| a1, a2 | a1[ 2 ] < a2[ 2 ] } )
         FOR EACH aFolios IN aLastFolios
             nLastFolio := aFolios[ 2 ]
         NEXT
         IF nLastFolio > nFolioFactura
            nFolioFactura:= nLastFolio
         ELSE
            IF nLastFolio=nFolioFactura
               nFolioFactura:= nLastFolio + 1
            ENDIF
         ENDIF
      ENDIF
      ::oSQLEmpresas:Edit()
      ::oSQLEmpresas:FOL_FACTURAS:= nFolioFactura
      ::oSQLEmpresas:Update()
      ::oSQLHistorico:id_empresa:= AppData:cIDCompany
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         IF ::oSQLEmpresas:serie_factura!=NIL
              IF ValType(nFolioFactura)=="N"
                  ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                                  StrZero(nFolioFactura,8)
                  ::oNE_FolioFactura:Cargo:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                            StrZero(nFolioFactura,8)
              ELSE
                 ::oSQLDetalle:folio_factura:= nFolioFactura
                  ::oNE_FolioFactura:Cargo:= nFolioFactura
              ENDIF

         ENDIF
      ELSE
         ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
         ::oNE_FolioFactura:Cargo:= StrZero(nFolioFactura,8)
      ENDIF
      // ::oSQLHistorico:folio_factura:= "B"+StrZero(nFolioFactura,8)
      ::oSQLHistorico:fecha_factura:= ::oED_FechaFactura:Value
      ::oSQLHistorico:hora_factura:= Time()
      ::oSQLHistorico:id_cliente := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:rfc_cliente:= ::oED_RFC:Value
      ::oSQLHistorico:estatus:= "P"
      ::oSQLHistorico:send_email:= "N"
      ::oSQLHistorico:vigente:= "S"
      ::oSQLHistorico:tipo_cfdi:= "Normal"
      ::oSQLHistorico:dias_credito:= ::oED_DiasCredito:Value

      ::oSQLHistorico:fecha_venta:= ::oDbfRemisionM:FECHA
      ::oSQLHistorico:total_venta:= ::oDbfRemisionM:TOTAL
      ::oSQLHistorico:clave_caja:= ::oDbfRemisionM:CLA_CAJA

      ::oSQLHistorico:sumatoria:= ::oDbfRemisionM:SUBTOTAL
      ::oSQLHistorico:iva:= ::oDbfRemisionM:IVA
      ::oSQLHistorico:descuentos:= ::oDbfRemisionM:TDESCTO
      ::oSQLHistorico:total:= ::oDbfRemisionM:TOTAL

      IF ::oDbfRemisionM:FieldExist("REMISION")
         ::oSQLHistorico:folio_venta:= AllTrim(Str(::oDbfRemisionM:REMISION))
      ELSE
         ::oSQLHistorico:folio_venta:= AllTrim(Str( ::oDbfRemisionM:NFOLIO))
      ENDIF

      IF ::oSQLClientes:RecCount()>0
         ::oSQLHistorico:nom_cliente:= ::oSQLClientes:nombre_cliente
         ::oSQLHistorico:dom_cliente:= ::oSQLClientes:domicilio
         ::oSQLHistorico:num_int_cliente:= ""
         ::oSQLHistorico:num_ext_cliente:= ""
         ::oSQLHistorico:col_cliente:= ::oSQLClientes:colonia
         ::oSQLHistorico:codpos_cliente:= ::oSQLClientes:cod_postal
         ::oSQLHistorico:loc_cliente:= ::oSQLClientes:localidad
         ::oSQLHistorico:mun_cliente:= ::oSQLClientes:municipio
         ::oSQLHistorico:edo_cliente:= ::oSQLClientes:estado
      ENDIF

      ::oSQLHistorico:Update()
   ELSEIF ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:fecha_factura:= ::oED_FechaFactura:Value
      ::oSQLHistorico:hora_factura:= Time()
      ::oSQLHistorico:id_cliente := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:rfc_cliente:= ::oED_RFC:Value
      ::oSQLHistorico:dias_credito:= ::oED_DiasCredito:Value
      IF ::oDbfRemisionM:FieldExist("REMISION")
         ::oSQLHistorico:folio_venta:= AllTrim(Str(::oDbfRemisionM:REMISION))
      ELSE
         ::oSQLHistorico:folio_venta:= AllTrim(Str( ::oDbfRemisionM:NFOLIO))
      ENDIF
      ::oSQLHistorico:fecha_venta:= ::oDbfRemisionM:FECHA
      ::oSQLHistorico:total_venta:= ::oDbfRemisionM:TOTAL
      ::oSQLHistorico:clave_caja:= ::oDbfRemisionM:CLA_CAJA

      ::oSQLHistorico:sumatoria:= ::oDbfRemisionM:SUBTOTAL
      ::oSQLHistorico:iva:= ::oDbfRemisionM:IVA
      ::oSQLHistorico:descuentos:= ::oDbfRemisionM:TDESCTO
      ::oSQLHistorico:total:= ::oDbfRemisionM:TOTAL

      IF ::oDbfRemisionM:FieldExist("REMISION")
         ::oSQLHistorico:folio_venta:= AllTrim(Str(::oDbfRemisionM:REMISION))
      ELSE
         ::oSQLHistorico:folio_venta:= AllTrim(Str( ::oDbfRemisionM:NFOLIO))
      ENDIF
      IF ::oSQLClientes:RecCount()>0
         ::oSQLHistorico:nom_cliente:= ::oSQLClientes:nombre_cliente
         ::oSQLHistorico:dom_cliente:= ::oSQLClientes:domicilio
         ::oSQLHistorico:num_int_cliente:= ""
         ::oSQLHistorico:num_ext_cliente:= ""
         ::oSQLHistorico:col_cliente:= ::oSQLClientes:colonia
         ::oSQLHistorico:codpos_cliente:= ::oSQLClientes:cod_postal
         ::oSQLHistorico:loc_cliente:= ::oSQLClientes:localidad
         ::oSQLHistorico:mun_cliente:= ::oSQLClientes:municipio
         ::oSQLHistorico:edo_cliente:= ::oSQLClientes:estado
      ENDIF
      ::oSQLHistorico:Update()
      ::oSQLHistorico:RefreshCurrent()
   ENDIF
   WITH OBJECT ::oSQLDetalle
       :oDataSource := AppData:oMySQLMain
       :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                  "FROM facturas_detalle AS detalle " + ;
                  "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                  "detalle.id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                  "detalle.folio_factura='" + ::oNE_FolioFactura:Cargo + "' ORDER BY folio_factura"
       :Close()
       :lOpen := .T.
       IF !:lOpen
          Wait_Off()
          MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
            :cLastError, "Error de conexion.." )
          RETURN NIL
       ENDIF
   END WITH
   /*-------------------------------------------------------*/
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa:= AppData:cIDCompany
   ::oSQLDetalle:folio_factura:= ::oNE_FolioFactura:Cargo
   ::oSQLDetalle:fecha_factura:= ::oED_FechaFactura:Value
   /*-------------------------------------------------------*/
   ::oSQLDetalle:id_item:= ::oDbfFacturaD:CODIGO

   IF ::oDbfFacturaD:FieldExist("DESCRIPCIO")
      ::oSQLDetalle:nom_item:= HB_OemToAnsi(AllTrim(::oDbfFacturaD:descripcio))
   ELSEIF ::oDbfFacturaD:FieldExist("TITULO")
      ::oSQLDetalle:nom_item:= HB_OemToAnsi(AllTrim(::oDbfFacturaD:titulo))
   ENDIF

   ::oSQLDetalle:unidad_sat:= ::oDbfFacturaD:unidad_sat
   ::oSQLDetalle:clave_sat:= ::oDbfFacturaD:clave_sat
   ::oSQLDetalle:unidad:= ::oDbfFacturaD:UNIDAD
   ::oSQLDetalle:cantidad:= ::oDbfFacturaD:CANTIDAD
   ::oSQLDetalle:precio:= ::oDbfFacturaD:PRECIO

   ::oSQLDetalle:precio_descto:= 0.00 // ::oDbfFacturaD:PRECIO_DES
   ::oSQLDetalle:descto1:= 0.00 // ::oDbfFacturaD:DESCTO_POR
   ::oSQLDetalle:descuento:= ::oDbfFacturaD:DESCTO
   ::oSQLDetalle:subtotal_descuentos:= ::oDbfFacturaD:CANTIDAD*::oDbfFacturaD:DESCTO

   IF ::oDbfFacturaD:EXENTO=="S"
      ::oSQLDetalle:tipo_iva:= "Sin IVA"
      ::oSQLDetalle:precio_iva:= ::oDbfFacturaD:PRECIO
      ::oSQLDetalle:subtotal_coniva:= 0
      ::oSQLDetalle:iva_importe:= 0
      ::oSQLDetalle:iva_porciento:= 0
      ::oSQLDetalle:subtotal:= ::oDbfFacturaD:SUBTOTAL
      ::oSQLDetalle:total:= ::oDbfFacturaD:IMPORTE
   ELSE
      ::oSQLDetalle:tipo_iva:= "IVA Incluido"
      ::oSQLDetalle:precio_iva:= ::oDbfFacturaD:PRECIO
      ::oSQLDetalle:subtotal_coniva:= ::oDbfFacturaD:IMPOR_IVA
      ::oSQLDetalle:iva_importe:= ::oDbfFacturaD:IVA_IMPORT
      ::oSQLDetalle:iva_porciento:= ::oDbfFacturaD:IVA_PORCEN
      ::oSQLDetalle:total:= ::oDbfFacturaD:IMPORTE
      ::oSQLDetalle:subtotal:= ::oDbfFacturaD:SUBTOTAL
   ENDIF

   ::oSQLDetalle:Update()
   ::oSQLItems:Close()
   ::oBtnImportarVenta:Cargo:= .T.

   cImporte:= AllTrim(Str(::oDbfFacturaD:SUBTOTAL))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
   cSubTotalIVA:= cEntero+"."+cDecimal
   ::oNE_Sumatoria:Value+= Val(cSubTotalIVA)

   cImporte:= AllTrim(Str(::oDbfFacturaD:DESCTO))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
   cSubTotalIVA:= cEntero+"."+cDecimal
   ::oNE_ImporteDescuento:Value+= Val(cSubTotalIVA)

   cImporte:= AllTrim(Str((::oDbfFacturaD:SUBTOTAL-::oDbfFacturaD:DESCTO)))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
   cSubTotalIVA:= cEntero+"."+cDecimal
   ::oNE_SubDescuento:Value+= Val(cSubTotalIVA)

   IF ::oDbfFacturaD:EXENTO=="S"
   ELSE
      cImporte:= AllTrim(Str(::oDbfFacturaD:IVA_IMPORT))
      cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
      cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
      cSubTotalIVA:= cEntero+"."+cDecimal
      ::oNE_ImporteIVA:Value+= Val(cSubTotalIVA)
   ENDIF

   ::oNE_SubIVA:Value:= 0

   cImporte:= AllTrim(Str(::oDbfFacturaD:IMPORTE))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
   cSubTotalIVA:= cEntero+"."+cDecimal
   ::oNE_TotalGeneral:Value+= Val(cSubTotalIVA)

   RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormSiaCreditos
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, oSQLCliente
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()
   /*
   ::oNE_PorCienDescto:Value:= ::oSQLHistorico:descto1
   ::oNE_PorCienIVA:Value:= ::oSQLHistorico:iva_porciento
   ::oNE_Sumatoria:Value:= 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value:= 0
   ::oNE_ImporteIVA:Value:= 0
   ::oNE_SubIVA:Value:= 0
   ::oNE_TotalGeneral:Value:= 0
   */
   nIva := 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         /*
         IF ::oSQLDetalle:iva_porciento>0 .AND. ::oSQLDetalle:iva_importe>0
            IF ::oSQLDetalle:descuento>0
               cImporte:= AllTrim(Str(::oSQLDetalle:subtotal))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_Sumatoria:Value += val(cSubTotalIVA)

               cImporte:= AllTrim(Str(::oSQLDetalle:iva_importe))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_ImporteIVA:Value += Val(cSubTotalIVA)

               cImporte:= AllTrim(Str(::oSQLDetalle:descuento))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_ImporteDescuento:Value+= Val(cSubTotalIVA)

            ELSE
               cImporte:= AllTrim(Str(::oSQLDetalle:subtotal_coniva))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_Sumatoria:Value += val(cSubTotalIVA)

               cImporte:= AllTrim(Str(::oSQLDetalle:iva_importe))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_ImporteIVA:Value += Val(cSubTotalIVA)

            ENDIF
         ELSE
            cImporte:= AllTrim(Str(::oSQLDetalle:precio))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal
            ::oNE_Sumatoria:Value+= Val(cSubTotalIVA)

            cImporte:= AllTrim(Str(::oSQLDetalle:precio))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal
            ::oNE_TotalGeneral:Value+= Val(cSubTotalIVA)

            cImporte:= AllTrim(Str(::oSQLDetalle:descuento))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal

            ::oNE_ImporteDescuento:Value+= Val(cSubTotalIVA)
            ::oNE_ImporteIVA:Value += 0

         ENDIF
         cImporte:= AllTrim(Str(::oSQLDetalle:total))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oNE_TotalGeneral:Value+= Val(cSubTotalIVA)
         */
         IF :fecha_factura != ::oED_FechaFactura:Value
            :Edit()
            :fecha_factura:= ::oED_FechaFactura:Value
            :Update()
         ENDIF
         :Skip()
      ENDDO
   END WITH
   ::oNE_TotalGeneral:Value:= (::oNE_Sumatoria:Value-::oNE_ImporteDescuento:Value) +::oNE_ImporteIVA:Value
   IF lGrabarTotales
      cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente FROM cat_clientes WHERE "+;
                  "nif='"  + ::oED_RFC:value + "' AND "+;
                  "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
      oSQLCliente:= AppData:oMySQLMain:Query( cSQLQuery )
      oSQLCliente:nCursorLocation:= adUseClient
      oSQLCliente:nCursorType:= adOpenDynamic
      oSQLCliente:nLockType:= adLockOptimistic
      oSQLCliente:Open()
      ::oNE_ClaveCliente:Value:= oSQLCliente:id_cliente
      ::oNE_NombreCliente:Value:= oSQLCliente:nombre_cliente

      TEXT INTO cSQLQuery
         UPDATE facturas_historico SET
         rfc_cliente=?,nom_cliente=?, id_cliente=?, sumatoria=?, iva=?,
         total=?, descuentos=? WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
      ENDTEXT
      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                              ::oED_RFC:Value, ;
                              ::oNE_NombreCliente:Value, ;
                              ::oNE_ClaveCliente:Value, ;
                              AllTrim(Str(::oNE_Sumatoria:Value)), ;
                              AllTrim(Str(::oNE_ImporteIVA:Value)), ;
                              AllTrim(Str(::oNE_TotalGeneral:Value)), ;
                              AllTrim(Str(::oNE_ImporteDescuento:Value)), ;
                              ::oSQLHistorico:folio_factura, ;
                              DToS(::oSQLHistorico:fecha_factura), ;
                              ::oSQLHistorico:id_empresa )
      AppData:oMySQLMain:Execute( cSQLQuery )
      oSQLCliente:Close()
      oSQLCliente:= NIL
      ::oSQLHistorico:RefreshCurrent()
   ENDIF
   /*
   ::oNE_ImporteIVA:nClrPane      := IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteDescuento:nClrPane := IF( ::oNE_ImporteDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubDescuento:nClrPane    := IF( ::oNE_SubDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_PorCienIVA:nClrPane      := IF( ::oNE_PorCienIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteIVA:nClrPane      := IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubIVA:nClrPane          := IF( ::oNE_SubIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_TotalGeneral:Value:= ::oNE_TotalGeneral:Value
   */
   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL


//------------------------------------------------------------------------------
METHOD ED_FolioVentaExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
   LOCAL lReturn, nCuenta

   ::lExisteVenta := .F.
   ::oED_FolioVenta:Cargo:= .F.
   IF ( oNextCtl == ::oED_FechaVenta ) .OR. ;
         ( oNextCtl == ::oCbxCajas ) .OR. ;
         ( oNextCtl == ::oGB_Cancelar ) .OR. ;
         ( oNextCtl == ::oED_FormaDePago ) .OR. ;
         ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
         ( oNextCtl == ::oED_TipoDeImpuesto ) .OR. ;
         ( oNextCtl == ::oED_UsoCFDI ) .OR. ;
         ( oNextCtl == ::oFolderPage8 ) .OR. ;
         ( oNextCtl == ::oED_RFC )
      RETURN NIL
   ELSEIF ( oNextCtl == ::oGB_Aceptar )
      IF !::lAddChg .AND. ::lEditarFactura
         RETURN .T.
      ENDIF
   ENDIF
   IF !Empty( oSender:value )
      lReturn:= ::ImportarTotalSIA()
      ::lExisteVenta:= lReturn
      IF ::lExisteVenta
         ::oBtnImportarVenta:lEnabled:= .T.
         ::oED_FolioVenta:Cargo:= .T.
         ::oBtnImportarVenta:SetFocus(.T.)
      ELSE
         ::oBtnImportarVenta:lEnabled:= .F.
      ENDIF
      RETURN lReturn
   ELSE
      ::oBtnAddItem:SetFocus(.t.)
      ::oBtnAddItem:Click()
   ENDIF

RETURN .F.

//------------------------------------------------------------------------------
METHOD ImportarTotalSIA( oSender, oNextCtl ) CLASS TFormSiaCreditos
   LOCAL cSQLQuery,oSQLVenta,oSQLClaves,lRefacturar,cPassword,cKeyWord,nReglon
   LOCAL oSQLPagos,lPedirFormaPago,cCaja,nRemision

   Wait_On( "Buscando folio de ventas en SIA..", "Importar Ventas" )
   cCaja:= ::aCajas[ ::oCbxCajas:nIndex, 1 ]
   IF !Empty( ::oED_FolioVenta:Value )
      nRemision:= Val( ::oED_FolioVenta:Value )
   ENDIF
   ::oDbfRemisionD:OrdSetFocus(1)
   ::oDbfRemisionM:OrdSetFocus(3)
   IF ::oDbfRemisionM:Seek( cCaja + Str( nRemision, 7 ) )
      IF ::oDbfFacturaD:Seek( cCaja + Str( nRemision, 7 ) )
         ::oED_TotalVentaOG:Value:= ::oDbfRemisionM:TOTAL
         ::oED_TotalVentaOG:Refresh()
         ::oBtnImportarVenta:lEnabled:= .T.
      ELSE
         Wait_Off()
         MsgStop( "NO EXISTE EL FOLIO DE LA FACTURA EN SIA: " + AllTrim(::oED_FolioVenta:Value) + " EN LA CAJA: "+ cCaja, ;
                  "Aviso del Sistema")
         ::oBtnImportarVenta:lEnabled:= .F.
         RETURN .F.
      ENDIF
   ELSE
      Wait_Off()
      MsgStop( "NO EXISTE EL FOLIO DE REMISION: " + AllTrim(::oED_FolioVenta:Value) + " EN LA CAJA: "+ cCaja, ;
               "Aviso del Sistema")
      ::oBtnImportarVenta:lEnabled:= .F.
      RETURN .F.
   ENDIF
   Wait_Off()
   RETURN .T.

//------------------------------------------------------------------------------
METHOD DBBrowse2RClick( oSender, nKeys, nCol, nRow ) CLASS TFormSiaCreditos

   oSender:Showpopupmenu( ::oPM_BrowseMain, nCol, nRow )

RETURN Nil

//------------------------------------------------------------------------------
METHOD CopyFolioFactura() CLASS TFormSiaCreditos

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:folio_factura )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormSiaCreditos

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:uuid )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormSiaCreditos

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:rfc_cliente )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearComplementoPago() CLASS TFormSiaCreditos

  IF ::oSQLHistorico:tipo_comprobante=="P"
     MsgStop( "LA FACTURA SELECCIONADA, NO CORRESPONDE PARA APLICAR COMPLENTO DE PAGOS..", "CFDI 4.0")
     RETURN .F.
  ENDIF
  ::oDBBrowse2:cargo:= ::oSQLHistorico:folio_factura
  ::AddFacturaPagos(444)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormSiaCreditos
  LOCAL nn,cSQLQuery,oSQLDoctosR,aClientes,aID_Cliente,aFormasPago

  IF nDesdeMenu == NIL
     nDesdeMenu:= 555
  ENDIF

  ::oTimerCount:Stop()

  Wait_On("Conectando..")
  ::oED_FolioInternoPagos:Value:= ""
  ::oNE_UUID_Pagos:Value:= ""
  ::oED_MonedaDR:Value:= ""
  ::oCbxMetodoPagoDR:lEnabled:= .F.

  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE '0'"
  oSQLDoctosR:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLDoctosR:nCursorLocation:= adUseClient
  oSQLDoctosR:nCursorType:= adOpenDynamic
  oSQLDoctosR:nLockType:= adLockOptimistic
  oSQLDoctosR:OPen()
  IF ::oSQLDoctosDR:lOpen
     ::oSQLDoctosDR:Close()
  ENDIF
  ::oSQLDoctosDR:GetStructFrom(oSQLDoctosR)
  ::oSQLDoctosDR:Open()
  ::oBrwUUID:oDataSet:= ::oSQLDoctosDR
  ::oCbxMetodoPagoDR:oDataSet:= ::oSQLDoctosDR
   Wait_Off()
   ::lEditarPago:= .F.
   ::oTabCtrl:nIndex:= 4
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage4:lEnabled:= .T.
   IF ::oSQLPagos:lOnAppend() .OR. ::oSQLPagos:lOnEdit()
     ::oSQLPagos:Cancel()
   ENDIF
   ::oNE_FolioFacturaPagos:Value:= ::oSQLEmpresas:fol_facturas + 1
   ::oED_FechaCfdiPagos:Value:= Date()
   // ::oNE_HoraFacturaPagos:Value:= Time()
   ::oSQLPagos:AddNew()
   cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
   aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)
   WITH OBJECT ::oCbxComprobante_Pagos
        :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                    "(N)-Nómina", "(P)-Pago" }
        :aItemsBound:= { "I", "E", "T", "N", "P" }
        :nIndex:= 5
   END WITH
   WITH OBJECT ::oCbxTipoIvaPagos
        :aItems:= { "IVA Incluido", "Sin IVA" }
   END WITH
   ::oED_UsoCFDIPagos:Value:= "CP01"
   ::oED_UsoCFDIPagos:lEnabled:= .F.
   ::oED_UsoCFDIPagos:OnExit()
   ::oCbxComprobante_Pagos:Value:= "P"
   ::oCbxComprobante_Pagos:lEnabled:= .F.
   ::oED_MonedaDR:Value:= "MXN"
   ::oED_TipoCambioPagos:Value:= ""
   ::oED_TipoCambioPagos:lEnabled:= .F.
   ::oED_FolioInternoPagos:lEnabled:= .F.
   ::oED_Parcialidad_Pagos:lEnabled:= .F.
   ::oED_ImportePagado:lEnabled:= .F.
   ::oED_SaldoAnt_Pagos:lEnabled:= .F.
   ::oED_SaldoIns_Pagos:lEnabled:= .F.
   ::oED_MonedaDR:lEnabled:= .F.
   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.
   ::nCapturaItem:= 0
   ::lEditarPago:= .F.
   ::oED_FolioInternoPagos:Value:= ""
   ::oNE_UUID_Pagos:Value:= ""
   IF nDesdeMenu==444
      ::oED_RfcPagos:Value:= ::oSQLHistorico:RFC_CLIENTE
      ::oED_FolioInternoPagos:Value:= ::oSQLHistorico:folio_factura
      ::oNE_UUID_Pagos:Value:= ::oSQLHistorico:uuid
   ELSE
   ::oED_RfcPagos:Value:= Space(20)
   ENDIF
   ::oED_FechaCfdiPagos:SetFocus(.T.)

  RETURN NIL


//------------------------------------------------------------------------------
METHOD EditarFechaHora() CLASS TFormSiaCreditos
  LOCAL cSQLQuery,lEditarCliente,dFecha,cHora,nRecno,lSeModifico

  IF ::oSQLHistorico:UUID!=NIL
     IF !Empty(AllTrim(::oSQLHistorico:UUID))
        MsgStop( "La Factura esta <TIMBRADA>..", "SoftAdmin" )
        RETURN NIL
     ENDIF
  ENDIF
  lEditarCliente:= .F.
  WITH OBJECT TFormRangoFechas():New(Self)
       :cSerieFactura:= ::oSQLEmpresas:serie_factura
       :oED_FechaFactura:Value:= ::oDBBrowse2:oDataSet:fecha_factura
       :oNE_TimeFactura:cTime:= ::oDBBrowse2:oDataSet:hora_factura
       :oNE_FolioActual:Value:= ::oDBBrowse2:oDataSet:folio_factura
       :ShowModal()
       IF :nModalResult == mrOK
          lEditarCliente:= .T.
          dFecha:= :oED_FechaFactura:Value
          cHora:= :oNE_TimeFactura:cTime
       ENDIF
  END WITH
  IF lEditarCliente
     lSeModifico:= .F.
     nRecno:= ::oDBBrowse2:oDataSet:Recno()
     cSQLQuery:= "UPDATE facturas_detalle SET "+;
                 "fecha_factura='"+DToS(dFecha)+"' WHERE "+ ;
                 "id_empresa='"+::oDBBrowse2:oDataSet:id_empresa+"' AND "+;
                 "folio_factura='"+::oDBBrowse2:oDataSet:folio_factura+"' AND "+;
                 "fecha_factura='"+DToS(::oDBBrowse2:oDataSet:fecha_factura)+"'"
     lSeModifico:= AppData:oMySQLMain:Execute(cSQLQuery)
     IF lSeModifico
        cSQLQuery:= "UPDATE det_complemento_pagos SET "+;
                    "fecha_factura='"+DToS(dFecha)+"' WHERE "+ ;
                    "id_empresa='"+::oDBBrowse2:oDataSet:id_empresa+"' AND "+;
                    "folio_factura='"+::oDBBrowse2:oDataSet:folio_factura+"' AND "+;
                    "fecha_factura='"+DToS(::oDBBrowse2:oDataSet:fecha_factura)+"'"
        lSeModifico:= AppData:oMySQLMain:Execute(cSQLQuery)

        cSQLQuery:= "UPDATE facturas_historico SET "+;
                    "fecha_factura='"+DToS(dFecha)+"',"+;
                    "hora_factura='"+cHora+"' WHERE "+ ;
                    "id_empresa='"+::oDBBrowse2:oDataSet:id_empresa+"' AND "+;
                    "folio_factura='"+::oDBBrowse2:oDataSet:folio_factura+"' AND "+;
                    "fecha_factura='"+DToS(::oDBBrowse2:oDataSet:fecha_factura)+"'"
        AppData:oMySQLMain:Execute(cSQLQuery)
        // ::oBtnRefresh:Click()
        ::oSQLHistorico:RefreshCurrent()
     ELSE
        MsgAlert("NO SE PUDO ACTUALIZAR LA FECHA y HORA.. VUELVA A INTENTARLO","Oregano-CFDI")
     ENDIF

  ENDIF

 RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormSiaCreditos
  LOCAL cSQLQuery,lEditarCliente,cFolioFactura,dFechaFactura,cID_Cliente,cRFC_Cliente

  ::oTimerCount:Stop()
  lEditarCliente:= .F.
  cFolioFactura:= ::oSQLHistorico:folio_factura
  dFechaFactura:= ::oSQLHistorico:fecha_factura
  WITH OBJECT TAbcClientes():New(Self)
       :lBuscarCliente:= .T.
       :oClave:lEnabled:= .F.
       IF ::oSQLClientes:lOnEdit() .OR. ::oSQLClientes:lOnAppend()
          ::oSQLClientes:Cancel()
       ENDIF
       ::oSQLClientes:Edit()
       :oClave:Cargo:= ::oSQLClientes:id_cliente
       :oED_RFC:Cargo:= ::oSQLClientes:nif
       :oBtnSaveFactura:lEnabled:= .T.
       :oED_RFC:SetFocus(.T.)
       :ShowModal()
       IF :nModalResult == mrOK
          IF ::oSQLClientes:lOnEdit()
             ::oSQLClientes:Update()
          ENDIF
          lEditarCliente:= .F.
       ELSEIF :nModalResult == mrCONTINUE
          IF ::oSQLClientes:lOnEdit()
             ::oSQLClientes:Update()
          ENDIF
          lEditarCliente:= .T.
          cID_Cliente:= :oClave:Value
          cRFC_Cliente:= :oED_RFC:Value
       ENDIF
  END WITH
  ::SetFocus(.T.)
  IF lEditarCliente
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                 "id_cliente='"+cID_Cliente+"' AND "+;
                 "nif='"+cRFC_Cliente+"'"
     WITH OBJECT ::oSQLClientes
          :oDataSource := AppData:oMySQLMain
          :Close()
          :cSelect:= cSQLQuery
          :lOpen := .T.
          IF !:lOpen
             MsgStop( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
             :Close()
             RETURN NIL
          ENDIF
      END WITH
      IF ::oSQLClientes:RecCount()>0
         // "ciudad_cliente='"+ IF(::oSQLClientes:ciudad!=NIL,::oSQLClientes:ciudad,"..")    + "',"+;
         cSQLQuery:= "UPDATE facturas_historico SET "+;
                     "id_cliente='"    + ::oSQLClientes:id_cliente      + "'," +;
                     "rfc_cliente='"   + ::oSQLClientes:nif             + "'," +;
                     "nom_cliente='"   + ::oSQLClientes:nombre_cliente  + "',"+;
                     "dom_cliente='"   + IF(::oSQLClientes:domicilio!=NIL,AllTrim(::oSQLClientes:domicilio),"..")  + "',"+;
                     "col_cliente='"   + IF(::oSQLClientes:colonia!=NIL,::oSQLClientes:colonia,"..")    + "',"+;
                     "codpos_cliente='"+ IF(::oSQLClientes:cod_postal!=NIL,::oSQLClientes:cod_postal,"..") + "',"+;
                     "loc_cliente='"   + IF(::oSQLClientes:localidad!=NIL,::oSQLClientes:localidad,"..") + "',"+;
                     "mun_cliente='"   + IF(::oSQLClientes:municipio!=NIL,AllTrim(::oSQLClientes:municipio),"..") + "',"+;
                     "edo_cliente='"   + IF(::oSQLClientes:estado!=NIL,::oSQLClientes:estado,"..")    + "',"+;
                     "pais_cliente='"  + IF(::oSQLClientes:pais!=NIL,::oSQLClientes:pais,"..")      + "',"+;
                     "uso_cfdi='"      + ::oSQLClientes:uso_cfdi             +"',"+;
                     "regimen_receptor='" + ::oSQLClientes:regimen_fiscal +"' "+;
                     "WHERE folio_factura='" + cFolioFactura       +"' AND "+;
                     "fecha_factura='"       + DToS(dFechaFactura) +"' AND "+;
                     "estatus='P'"
         AppData:oMySQLMain:Execute(cSQLQuery)
         ::oSQLHistorico:Refresh()
         ::oSQLClientes:Close()
      ENDIF
  ENDIF
  ::oTimerCount:Enable()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaTotalGlobal( lGrabarTotales ) CLASS TFormSiaCreditos
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, aClientes
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   nIva := 0
   IF lGrabarTotales
      IF ::oNE_TotalGlobalSIA:Value<=0
         MsgStop( "ES NECESARIO QUE SELECCIONE UNA **FOMA DE PAGO DE LAS NOTAS DE VENTAS** PARA ACTUALIZAR LOS TOTALES")
         RETURN .F.
      ENDIF
   ENDIF
   /*
   ::oNE_SubTGlobalSIA:Value:= 0
   ::oNE_IvaGlobalSIA:Value:= 0
   ::oNE_DesctoGlobalSIA:Value:= 0
   ::oNE_TotalGlobalSIA:Value:= 0
   ::oSQLDetalle:GoTop()
   DO WHILE ! ::oSQLDetalle:Eof()
      IF ::oSQLDetalle:iva_importe > 0
         IF ::oSQLDetalle:descuento > 0
            cImporte:= AllTrim(Str(::oSQLDetalle:subtotal))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal

            ::oNE_SubTGlobalSIA:Value += val(cSubTotalIVA)

            cImporte:= AllTrim(Str(::oSQLDetalle:iva_importe))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal

            ::oNE_IvaGlobalSIA:Value += Val(cSubTotalIVA)

            cImporte:= AllTrim(Str(::oSQLDetalle:descuento))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal

            ::oNE_DesctoGlobalSIA:Value+= Val(cSubTotalIVA)

         ELSE
            cImporte:= AllTrim(Str(::oSQLDetalle:subtotal_coniva))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal

            ::oNE_SubTGlobalSIA:Value += val(cSubTotalIVA)

            cImporte:= AllTrim(Str(::oSQLDetalle:iva_importe))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal

            ::oNE_IvaGlobalSIA:Value += Val(cSubTotalIVA)

         ENDIF
      ELSE
         cImporte:= AllTrim(Str(::oSQLDetalle:precio))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oNE_SubTGlobalSIA:Value+= Val(cSubTotalIVA)

         cImporte:= AllTrim(Str(::oSQLDetalle:descuento))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oNE_DesctoGlobalSIA:Value+= Val(cSubTotalIVA)
      ENDIF
      ::oSQLDetalle:Skip()
   ENDDO
   */
   // ::oNE_TotalGlobalSIA:Value:= (::oNE_SubTGlobalSIA:Value-::oNE_DesctoGlobalSIA:Value) +::oNE_IvaGlobalSIA:Value
   //::oNE_TotalGlobalSIA:Value:= (::oNE_SubTGlobalSIA:Value-::oNE_DesctoGlobalSIA:Value) +::oNE_IvaGlobalSIA:Value
   IF lGrabarTotales
      cSQLQuery:= "UPDATE facturas_historico SET "+;
                  "sumatoria='"+ AllTrim(Str(::oNE_SubTGlobalSIA:Value))+"',"+;
                  "iva='"+ AllTrim(Str(::oNE_IvaGlobalSIA:Value))+"',"+;
                  "descuentos='"+ AllTrim(Str(::oNE_DesctoGlobalSIA:Value))+"', "+;
                  "total='"+ AllTrim(Str(::oNE_TotalGlobalSIA:Value))+"' "+;
                  "WHERE "+;
                  "folio_factura='"+xFolio_Global+"' AND "+;
                  "fecha_factura='"+DToS(dFecha_Global)+"' AND "+;
                  "id_empresa='"+cEmpresa_Global+"'"

      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oSQLHistorico:Refresh()
   ENDIF

   ::oSQLDetalle:GoTop()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BuscarClienteEnSia() CLASS TFormSiaCreditos
  STATIC oNtxDS,oDbfClientes
  LOCAL lRet, cSQLQuery, aClientes, cPathDBF

  IF oNtxDS==NIL .AND. oDbfClientes==NIL
     IF Upper(GetComputerName())=="JORGE"
        cPathDBF:= "C:\SIADBF"
     ELSE
        cSQLQuery:= "SELECT sia_dbf FROM cat_empresas "+ ;
                    "WHERE id_empresa='" + AppData:cIDCompany + "'"
        cPathDBF:= AppData:oMySQLMain:QueryValue( cSQLQuery )
     ENDIF
     IF HB_FileExists( AllTrim(cPathDBF)+"\SIACCLIE.DBF")
        WITH OBJECT oNtxDS:= TNtxDataSource():New()
            :lOptimize := .F.
            :nLockScheme := dlCLIP
            :nMemoSize := 64
            :Create()
            :cConnect:= AllTrim(cPathDBF)
        END WITH
        oDbfClientes:= TDbfDataSet():Create()
        WITH OBJECT oDbfClientes
             :oDataSource:= oNtxDS
             :cName:= "SIACCLIE.DBF"
             IF File( AllTrim(cPathDBF) + "\SIACCLIE.NTX" ) .AND. ;
                File( AllTrim(cPathDBF) + "\SIACCLI2.NTX" ) .AND. ;
                File( AllTrim(cPathDBF) + "\SIACCLI3.NTX" )
                :aIdxFiles:= { AllTrim(cPathDBF) + "\SIACCLIE.NTX", ;
                               AllTrim(cPathDBF) + "\SIACCLI2.NTX", ;
                               AllTrim(cPathDBF) + "\SIACCLI3.NTX" }
             ENDIF
             :lOpen:= .T.
        END WITH
        oDbfClientes:OrdSetFocus(3)
     ENDIF
  ENDIF
  IF oDbfClientes:Seek( AllTrim(::oED_RFC:Value) )
     ::oSQLClientes:AddNew()
     ::oSQLClientes:id_empresa:= AppData:cIdCompany
     ::oSQLClientes:id_cliente:= nLastClientes()
     ::oSQLClientes:nif:= AllTrim(::oDbfDSClientes:RFC_REP)
     ::oSQLClientes:curp:= ""
     ::oSQLClientes:nombre_cliente:= hb_oemtoansi( AllTrim(oDbfClientes:NOMBRE))
     ::oSQLClientes:domicilio:= AllTrim(oDbfClientes:DOM_REP)
     ::oSQLClientes:no_interior:= ""
     ::oSQLClientes:no_exterior:= ""
     ::oSQLClientes:colonia:= hb_oemtoansi( AllTrim(oDbfClientes:COL_REP))
     ::oSQLClientes:cod_postal:= AllTrim(oDbfClientes:CP_REP)
     ::oSQLClientes:localidad:= ""
     ::oSQLClientes:municipio:= hb_oemtoansi( AllTrim(oDbfClientes:CIU_REP))
     ::oSQLClientes:estado:= hb_oemtoansi( AllTrim(oDbfClientes:EST_REP))
     ::oSQLClientes:pais:= hb_oemtoansi( AllTrim(oDbfClientes:PAIS))
     ::oSQLClientes:zona:= ""
     ::oSQLClientes:telefono1:= ""
     ::oSQLClientes:telefono2:= ""
     ::oSQLClientes:contacto:= ""
     ::oSQLClientes:referencia:= ""
     ::oSQLClientes:precio:= '1'
     ::oSQLClientes:email:= ""
     ::oSQLClientes:ultima_compra:= Date()
     ::oSQLClientes:ultimo_pedido:= Date()
     ::oSQLClientes:Update()
     ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
     ::cID_Cliente:= ::oSQLClientes:id_cliente
     ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
     ::lRfcOk             := .T.
     lRet:= .T.
  ELSE
     lRet:= .F.
  ENDIF

RETURN lRet

//------------------------------------------------------------------------------
METHOD BtnDRsClick( oSender ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oSQLPagos,oSQLDoctosR

  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "id_empresa='" + ::oSQLHistorico:id_empresa + "' AND " + ;
              "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
  oSQLPagos:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLPagos:nCursorLocation:= adUseClient
  oSQLPagos:nCursorType:= adOpenDynamic
  oSQLPagos:nLockType:= adLockOptimistic
  oSQLPagos:Open()
  WITH OBJECT TFormDetalleDR():New()
       :oNE_FechaFactura:Value:= ::oSQLHistorico:fecha_factura
       :oNE_FolioFactura:Value:= ::oSQLHistorico:folio_factura
       :oSQLDoctosDR:GetStructFrom(oSQLPagos)
       :oSQLDoctosDR:Open()
       oSQLPagos:GoTop()
       DO WHILE !oSQLPagos:Eof()
          :oSQLDoctosR:AddNew()
          :oSQLDoctosR:id_empresa:= oSQLPagos:id_empresa
          :oSQLDoctosR:folio_factura:= oSQLPagos:folio_factura
          :oSQLDoctosR:fecha_factura:= oSQLPagos:fecha_factura
          :oSQLDoctosR:folio_interno:= oSQLPagos:folio_interno
          :oSQLDoctosR:uuid:= oSQLPagos:uuid
          :oSQLDoctosDR:tipo_relacion_cfdi:= oSQLPagos:tipo_relacion_cfdi
          :oSQLDoctosR:metodo_pago:= oSQLPagos:metodo_pago
          :oSQLDoctosR:moneda_pago:= oSQLPagos:moneda_pago
          :oSQLDoctosR:tipo_cambio_pago:= oSQLPagos:tipo_cambio_pago
          :oSQLDoctosR:num_parcialidad:= oSQLPagos:num_parcialidad
          :oSQLDoctosR:importe_pago:= oSQLPagos:importe_pago
          :oSQLDoctosR:saldo_anterior:= oSQLPagos:saldo_anterior
          :oSQLDoctosR:saldo_insoluto:= oSQLPagos:saldo_insoluto
          :oSQLDoctosR:Update()
          :oSQLPagos:Skip()
       ENDDO
       :ShowModal()
       IF :nModalResult == mrOK
          cSQLQuery:= "DELETE FROM det_complemento_pagos WHERE "+;
                      "id_empresa='" + ::oSQLHistorico:id_empresa + "' AND " + ;
                      "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                      "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
          AppData:oMySQLMain:Execute( cSQLQuery )

          cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE '0'"
          oSQLDoctosR:= AppData:oMySQLMain:Query( cSQLQuery )
          oSQLDoctosR:nCursorLocation:= adUseClient
          oSQLDoctosR:nCursorType:= adOpenDynamic
          oSQLDoctosR:nLockType:= adLockOptimistic
          oSQLDoctosR:Open()
          AppData:oMemDSPagos:GoTop()
          DO WHILE !AppData:oMemDSPagos:Eof()
             oSQLDoctosR:AddNew()
             oSQLDoctosR:id_empresa:= AppData:oMemDSPagos:id_empresa
             oSQLDoctosR:folio_factura:= AppData:oMemDSPagos:folio_factura
             oSQLDoctosR:fecha_factura:= AppData:oMemDSPagos:fecha_factura
             oSQLDoctosR:folio_interno:= AppData:oMemDSPagos:folio_interno
             oSQLDoctosR:uuid:= AppData:oMemDSPagos:uuid
             oSQLDoctosR:tipo_relacion_cfdi:=AppData:oMemDSPagos:tipo_relacion_cfdi
             oSQLDoctosR:metodo_pago:= AppData:oMemDSPagos:metodo_pago
             oSQLDoctosR:moneda_pago:= AppData:oMemDSPagos:moneda_pago
             oSQLDoctosR:tipo_cambio_pago:= AppData:oMemDSPagos:tipo_cambio_pago
             oSQLDoctosR:num_parcialidad:= AppData:oMemDSPagos:num_parcialidad
             oSQLDoctosR:importe_pago:= AppData:oMemDSPagos:importe_pago
             oSQLDoctosR:saldo_anterior:= AppData:oMemDSPagos:saldo_anterior
             oSQLDoctosR:saldo_insoluto:= AppData:oMemDSPagos:saldo_insoluto
             oSQLDoctosR:Update()
             AppData:oMemDSPagos:Skip()
          ENDDO
       ENDIF
  END WITH
  AppData:oMemDSPagos:= NIL

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddDRClick( oSender ) CLASS TFormSiaCreditos

   IF ::oED_PorCienIvaPagos:Value==0
      MsgStop( "ES NECESARIO QUE PONGA UN POR CIENTO DE IVA..","CFDI 4.0" )
      ::oED_PorCienIvaPagos:SetFocus(.T.)
      RETURN .F.
   ENDIF

   ::oED_FolioInternoPagos:lEnabled:= .T.
   ::oED_Parcialidad_Pagos:lEnabled:= .T.
   ::oED_ImportePagado:lEnabled:= .T.
   ::oED_SaldoAnt_Pagos:lEnabled:= .T.
   ::oED_SaldoIns_Pagos:lEnabled:= .T.
   ::oCbxMetodoPagoDR:lEnabled:= .T.
   IF ::oSQLDoctosDR:lOnAppend() .OR. ::oSQLDoctosDR:lOnEdit()
      ::oSQLDoctosDR:Cancel()
   ENDIF
   ::oSQLDoctosDR:AddNew()
   ::oCbxMetodoPagoDR:oDataSet:= ::oSQLDoctosDR

   WITH OBJECT ::oCbxMetodoPagoDR
      :aItems:= { "PUE Pago en una sola exhibición", ;
                  "PIP Pago inicial y parcialidades", ;
                  "PPD Pago en parcialidades o diferido" }
      :aItemsBound:= { "PUE", "PIP", "PPD" }
      :Value:= "PPD"
   END WITH
   ::oED_FolioInternoPagos:SetFocus(.T.)
   ::oBtnOkDR:lEnabled:= .T.
   ::oBtnUndoDR:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarPagosClick( oSender ) CLASS TFormSiaCreditos
  LOCAL nFolCompra,nSubTotal,nImpTotal,nImpAuxi,nDescto1,nDescto2
  LOCAL nDescuentos,nNumCuenta,cNumCompra,nCostoReal,oSQLDoctos,cValor
  LOCAL nFolioFactura,cSQLQuery,aItem,aClientes,nIVA,oEmpresa,nTotalPagos
  LOCAL aLastFolios,nFolio,nLen,aFolios,nLastFolio,nImporte,oSQLDoctosR

  IF ::oSQLDoctosDR:RecCount()=0
     MsgStop("Es necesario que capture los Documentos Relacionados al pago", "CFDI 4.0")
     RETURN .F.
  ENDIF

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+::oED_FormaDePagoPagos:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cValor==NIL
     MsgStop("No existe la forma de pago en el catalog del SAT" )
     ::oED_FormaDePagoPagos:SetFocus(.T.)
     RETURN .F.
  ENDIF

  IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:Cancel()
  ENDIF
  IF !Empty( AllTrim(::oNE_ClaveClientePagos:Value) )
     cSQLQuery:= "SELECT id_cliente," + ;          // 1
                 "nif,"        +  ;         // 2
                 "nombre_cliente,"  + ;     // 3
                 "domicilio,"  + ;          // 4
                 "no_interior,"+ ;          // 5
                 "no_exterior," + ;         // 6
                 "colonia,"    + ;          // 7
                 "cod_postal," + ;          // 8
                 "localidad,"  + ;          // 9
                 "municipio,"  + ;          // 10
                 "estado," + ;              // 11
                 "precio FROM cat_clientes " + ;
                 "WHERE nif='" + ::oED_RfcPagos:Value + "' AND "   + ;
                 "id_cliente='"+ AllTrim(::oNE_ClaveClientePagos:Value) + "'"
  ELSE
     cSQLQuery:= "SELECT id_cliente," + ;          // 1
                 "nif,"        +  ;         // 2
                 "nombre_cliente,"  + ;     // 3
                 "domicilio,"  + ;          // 4
                 "no_interior,"+ ;          // 5
                 "no_exterior," + ;         // 6
                 "colonia,"    + ;          // 7
                 "cod_postal," + ;          // 8
                 "localidad,"  + ;          // 9
                 "municipio,"  + ;          // 10
                 "estado," + ;              // 11
                 "precio FROM cat_clientes WHERE nif='" + ::oED_RfcPagos:Value + "'"
  ENDIF
  aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
  IF aClientes != NIL
      IF Len(aClientes) > 0
         IF aClientes[1,2] == NIL
            aClientes[1,2]:= ""
         ENDIF
         IF aClientes[1,3] == NIL
            aClientes[1,3]:= ""
         ENDIF
         IF aClientes[1,4] == NIL
            aClientes[1,4]:= ""
         ENDIF
         IF aClientes[1,5] == NIL
            aClientes[1,5]:= ""
         ENDIF
         IF aClientes[1,6] == NIL
            aClientes[1,6]:= ""
         ENDIF
         IF aClientes[1,7] == NIL
            aClientes[1,7]:= ""
         ENDIF
         IF aClientes[1,8] == NIL
            aClientes[1,8]:= 0
         ENDIF
         IF aClientes[1,9] == NIL
            aClientes[1,9]:= ""
         ENDIF
         IF aClientes[1,10] == NIL
            aClientes[1,10]:= ""
         ENDIF
         IF aClientes[1,11] == NIL
            aClientes[1,11]:= ""
         ENDIF
         IF aClientes[1,12] == NIL
            aClientes[1,12]:= "1"
         ENDIF
      ENDIF
   ELSE
      aClientes:= { {"","","","","","","",0,"","","","1"} }
   ENDIF
   cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
   oEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
   oEmpresa:nCursorLocation:= adUseClient
   oEmpresa:nCursorType:= adOpenDynamic
   oEmpresa:nLockType:= adLockOptimistic
   oEmpresa:Open()
   IF ::nCapturaItem == 0
      ::oSQLEmpresas:refresh()
      IF ::oSQLPagos:lOnAppend()
         nFolioFactura:= ::oSQLEmpresas:FOL_FACTURAS + 1
         nLastFolio:= 0
         cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_historico "+;
                     "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                     "ORDER BY folio_factura"
         aLastFolios:= AppData:oMySQLMain:QueryArray( cSQLQuery )
         nLen:= Len( aLastFolios)
         IF nLen > 0
            FOR EACH aFolios IN aLastFolios
                aFolios[2]:= Val(aFolios[2])
            NEXT
            aLastFolios:= ASORT( aLastFolios,, , { | a1,a2 | a1[2] < a2[2] } )
            FOR EACH aFolios IN aLastFolios
                nLastFolio:= aFolios[2]
            NEXT
            IF nLastFolio > nFolioFactura
               nFolioFactura:= nLastFolio
            ELSE
               IF nLastFolio==nFolioFactura
                  nFolioFactura:= nLastFolio+1
               ENDIF
            ENDIF
         ENDIF
         ::oSQLEmpresas:Edit()
         ::oSQLEmpresas:FOL_FACTURAS:= nFolioFactura
         ::oSQLEmpresas:Update()

         IF !EMPTY(::oSQLEmpresas:serie_factura)
            IF ::oSQLEmpresas:serie_factura!=NIL
               IF ValType(nFolioFactura)=="N"
                  ::oSQLPagos:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                                  StrZero(nFolioFactura,8)
                  ::oNE_FolioFacturaPagos:Cargo:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                                  StrZero(nFolioFactura,8)
               ELSE
                  ::oSQLPagos:folio_factura:= nFolioFactura
                  ::oNE_FolioFacturaPagos:Cargo:= nFolioFactura
               ENDIF
            ENDIF
         ELSE
            ::oSQLPagos:folio_factura:= StrZero(nFolioFactura,8)
            ::oNE_FolioFacturaPagos:Cargo:= StrZero(nFolioFactura,8)
         ENDIF
         ::oSQLPagos:id_empresa:= AppData:cIDCompany
         ::oSQLPagos:folio_factura:= ::oNE_FolioFacturaPagos:Cargo
         ::oSQLPagos:fecha_factura:= ::oED_FechaCfdiPagos:Value
         ::oSQLPagos:fecha_pago:= ::oED_FechaCfdiPagos:Value
         ::oSQLPagos:hora_factura:= Time()
         ::oSQLPagos:id_cliente := ::oNE_ClaveClientePagos:Value
         ::oSQLPagos:rfc_cliente:= ::oED_RfcPagos:Value
         ::oSQLPagos:tipo_cfdi:= "Pagos"
         ::oSQLPagos:tipo_comprobante:= "P"
         ::oSQLPagos:estatus:= "P"
         ::oSQLPagos:send_email:= "N"
         ::oSQLPagos:vigente:= "S"
         ::oSQLPagos:iva_porciento:= 0
         ::oSQLPagos:iva:= 0
         IF aClientes != NIL
            IF Len(aClientes) > 0
               ::oSQLPagos:nom_cliente:= aClientes[1, 3]
               ::oSQLPagos:dom_cliente:= aClientes[1, 4]
               ::oSQLPagos:num_int_cliente:= aClientes[1, 5]
               ::oSQLPagos:num_ext_cliente:= aClientes[1, 6]
               ::oSQLPagos:col_cliente:= aClientes[1, 7]
               ::oSQLPagos:codpos_cliente:= aClientes[1, 8]
               ::oSQLPagos:loc_cliente:= aClientes[1, 9]
               ::oSQLPagos:mun_cliente:= aClientes[1,10]
               ::oSQLPagos:edo_cliente:= aClientes[1,11]
            ENDIF
         ENDIF
         ::oSQLPagos:Update()
      ENDIF // aqui
      IF ::lEditarPago
         cSQLQuery:= "DELETE FROM facturas_detalle WHERE "+;
                     "id_empresa='" + ::oSQLPagos:id_empresa + "' AND " + ;
                     "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                     "folio_factura='" + ::oSQLPagos:folio_factura + "'"
         AppData:oMySQLMain:Execute( cSQLQuery )
      ENDIF
      WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT * FROM facturas_detalle WHERE " + ;
                      "id_empresa='"  + ::oSQLPagos:id_empresa + "' AND " + ;
                      "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                      "folio_factura='" + ::oSQLPagos:folio_factura + "' ORDER BY folio_factura"
           IF :lOpen
              :Close()
           ENDIF
           :lOpen:= .T.
           IF !:lOpen
              Wait_Off()
              MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                       :cLastError, "Error de conexion.." )
              RETURN NIL
           ENDIF
      END WITH
   ELSE
      ::oSQLPagos:fecha_factura:= ::oED_FechaCfdiPagos:Value
      ::oSQLPagos:fecha_pago:= ::oED_FechaCfdiPagos:Value
      ::oSQLPagos:hora_factura:= Time()
      ::oSQLPagos:id_cliente := ::oNE_ClaveClientePagos:Value
      ::oSQLPagos:rfc_cliente:= ::oED_RfcPagos:Value
      IF aClientes != NIL
         IF Len(aClientes) > 0
            ::oSQLPagos:nom_cliente:= aClientes[1, 3]
            ::oSQLPagos:dom_cliente:= aClientes[1, 4]
            ::oSQLPagos:num_int_cliente:= aClientes[1, 5]
            ::oSQLPagos:num_ext_cliente:= aClientes[1, 6]
            ::oSQLPagos:col_cliente:= aClientes[1, 7]
            ::oSQLPagos:codpos_cliente:= aClientes[1, 8]
            ::oSQLPagos:loc_cliente:= aClientes[1, 9]
            ::oSQLPagos:mun_cliente:= aClientes[1,10]
            ::oSQLPagos:edo_cliente:= aClientes[1,11]
         ENDIF
      ENDIF
      ::oSQLPagos:Update()
   ENDIF
   IF ::nCapturaItem == 0
      cSQLQuery:= "DELETE FROM facturas_detalle WHERE "+;
                  "id_empresa='" + ::oSQLPagos:id_empresa + "' AND " + ;
                  "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                  "folio_factura='" + ::oSQLPagos:folio_factura + "'"
      oSQLDoctosR:= AppData:oMySQLMain:Execute( cSQLQuery )
   ELSE
      IF ::lEditarPago
         cSQLQuery:= "DELETE FROM facturas_detalle WHERE "+;
                     "id_empresa='" + ::oSQLPagos:id_empresa + "' AND " + ;
                     "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                     "folio_factura='" + ::oSQLPagos:folio_factura + "'"
         oSQLDoctosR:= AppData:oMySQLMain:Execute( cSQLQuery )

         cSQLQuery:= "DELETE FROM det_complemento_pagos WHERE "+;
                     "id_empresa='" + ::oSQLPagos:id_empresa + "' AND " + ;
                     "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                     "folio_factura='" + ::oSQLPagos:folio_factura + "'"
         AppData:oMySQLMain:Execute( cSQLQuery )
      ENDIF
   ENDIF
   cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE '0'"
   oSQLDoctosR:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLDoctosR:nCursorLocation:= adUseClient
   oSQLDoctosR:nCursorType:= adOpenDynamic
   oSQLDoctosR:nLockType:= adLockOptimistic
   oSQLDoctosR:Open()

   nTotalPagos:= 0
   ::oSQLDoctosDR:GoTop()
   DO WHILE !::oSQLDoctosDR:Eof()
      oSQLDoctosR:AddNew()
      oSQLDoctosR:id_empresa   := AppData:cIDCompany
      oSQLDoctosR:folio_factura:= ::oNE_FolioFacturaPagos:Cargo
      oSQLDoctosR:fecha_factura:= ::oED_FechaCfdiPagos:Value

      oSQLDoctosR:fecha_pago:= ::oSQLDoctosDR:fecha_pago
      oSQLDoctosR:forma_pago:= ::oSQLDoctosDR:forma_pago
      oSQLDoctosR:metodo_pago:= ::oSQLDoctosDR:metodo_pago
      oSQLDoctosR:folio_interno:= ::oSQLDoctosDR:folio_interno
      oSQLDoctosR:uuid:= ::oSQLDoctosDR:uuid
      oSQLDoctosR:tipo_cambio_pago:= ::oSQLDoctosDR:tipo_cambio_pago
      oSQLDoctosR:num_parcialidad:= ::oSQLDoctosDR:num_parcialidad
      oSQLDoctosR:importe_pago:= ::oSQLDoctosDR:importe_pago
      oSQLDoctosR:saldo_anterior:= ::oSQLDoctosDR:saldo_anterior
      oSQLDoctosR:saldo_insoluto:= ::oSQLDoctosDR:saldo_insoluto
      oSQLDoctosR:subtotal_pago:= ::oSQLDoctosDR:subtotal_pago
      oSQLDoctosR:iva_pago:= ::oSQLDoctosDR:iva_pago
      oSQLDoctosR:Update()
      nTotalPagos:= nTotalPagos + ::oSQLDoctosDR:importe_pago

      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= AppData:cIDCompany
      ::oSQLDetalle:folio_factura:= ::oNE_FolioFacturaPagos:Cargo
      ::oSQLDetalle:fecha_factura:= ::oED_FechaCfdiPagos:value
      ::oSQLDetalle:id_item:= "ACT01"
      ::oSQLDetalle:nom_item:= "Pago - UUID: <"+;
         AllTrim(::oSQLDoctosDR:folio_interno)+ "  "+AllTrim(::oSQLDoctosDR:uuid)
      ::oSQLDetalle:unidad:= ""
      ::oSQLDetalle:tipo_iva:= "Sin IVA"
      ::oSQLDetalle:cantidad:= 1
      ::oSQLDetalle:precio:= ::oSQLDoctosDR:subtotal_pago
      ::oSQLDetalle:precio_iva:= ::oSQLDoctosDR:subtotal_pago
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:subtotal:= ::oSQLDoctosDR:subtotal_pago
      ::oSQLDetalle:total:= ::oSQLDoctosDR:importe_pago
      ::oSQLDetalle:unidad_sat:= "ACT"
      ::oSQLDetalle:clave_sat:= "84111506"
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal_descuentos:= 0
      ::oSQLDetalle:subtotal_coniva:= ::oSQLDoctosDR:subtotal_pago
      ::oSQLDetalle:iva_importe:= ::oSQLDoctosDR:iva_pago
      ::oSQLDetalle:Update()
      ::oSQLDoctosDR:Skip()
   ENDDO
   // ::oSQLPagos:Edit()
   // ::oSQLPagos:sumatoria:= nTotalPagos
   // ::oSQLPagos:total:= nTotalPagos
   // ::oSQLPagos:Update()
   IF ::oFolderPage4:lEnabled
      ::oFolderPage4:lEnabled := .F.
      IF ::oSQLPagos:lOnAppend() .OR. ::oSQLPagos:lOnEdit()
         ::oSQLPagos:Cancel()
      ENDIF
      ::oTabCtrl:nIndex := 1
   ENDIF
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   IF !::lEditarPago
      ::oBtnEjecutar:Click()
      ::oTimerCount:Enable()
      ::oSQLHistorico:GoBottom()
   ENDIF
   ::lEditarPago:= .F.
   ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelDRClick( oSender ) CLASS TFormSiaCreditos

  ::oBrwUUID:Delete()
  IF ::oBrwUUID:nLen>0
     ::oED_MontoDelPago:Value:= ::oED_MontoDelPago:Value + ::oSQLDoctosDR:importe_pago
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column13DrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormSiaCreditos

  IF !lHighLite
     IF ::oSQLHistorico:estatus == "X"
        nClrPane:= 0xB9CBD2
        nClrText:= clRed
     ELSE
        IF ::oSQLHistorico:forma_pago == "01" // efectivo
           nClrText:= clBlack
        ELSEIF ::oSQLHistorico:forma_pago == "03" // Transf
           nClrText:= clBlue
        ELSEIF ::oSQLHistorico:forma_pago == "04" // Credito
           nClrText:= 0x007500
        ELSEIF ::oSQLHistorico:forma_pago == "28" // Debito
          nClrText:= 0x509F00
        ELSE
          nClrText:= 0x004080  // Por Definir
        ENDIF
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column13GetData( oSender, Value, nImage ) CLASS TFormSiaCreditos
   DO CASE
   CASE Value == "I"; Value := "Ingreso"
   CASE Value == "E"; Value := "Egreso"
   CASE Value == "T"; Value := "Traslado"
   CASE Value == "N"; Value := "Nómina"
   CASE Value == "P"; Value := "Pago"
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD OpenFolders( oSender ) CLASS TFormSiaCreditos
  LOCAL cNameDIR,cSQLQuery
  STATIC cRFC_Emisor

  IF cRFC_Emisor==NIL
     cSQLQuery  := "SELECT nif FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
     cRFC_Emisor:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  ENDIF
  cNameDIR:= Application:cDirectory + "EMPRESAS"
  cNameDIR:= cNameDIR + "\" + AllTrim( cRFC_Emisor )
  cNameDIR:= cNameDIR + "\SAT"

  ShellExecute(, "explore", cNameDIR,,, SW_SHOWNORMAL)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ReportesDeFacturas(nItem) CLASS TFormSiaCreditos

   DO CASE
   CASE nItem == 1
        WITH OBJECT TFormRepMensual():New( Self )
             :oGB_Cliente:Hide()
             :lPorCliente:= .F.
             :oDateEdit1:SetFocus()
             :ShowModal()
        END WITH
      CASE nItem == 2
           WITH OBJECT TFormRepMensual():New( Self )
                :oFolder1:nIndex:= 1
                :lPorCliente:= .T.
                :oDateEdit1:SetFocus()
                :ShowModal()
           END WITH
      CASE nItem == 3
           WITH OBJECT TFormRepMensual():New( Self )
                :oGB_Cliente:Hide()
                :lPorCliente:= .F.
                :lFacsCanceladas:= .T.
                :oFolder1:nIndex:= 1
                :oDateEdit1:SetFocus()
                :ShowModal()
           END WITH
      CASE nItem == 4
           WITH OBJECT TFormRepMensual():New( Self )
                :oGB_Cliente:Hide()
                :lPorCliente:= .F.
                :lFacsCanceladas:= .F.
                :oFolder1:nIndex:= 3
                :oFolderPage1:lEnabled:= .F.
                :oED_FechaUnoVende:SetFocus()
                :ShowModal()
           END WITH
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormSiaCreditos

   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
      :lClienteSIA:= .T.
      :lVieneDeSIA:= .T.
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::cID_Cliente := :cID_Cliente
         ::oNE_ClaveCliente:Value := :cID_Cliente
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  aClientes:= {}
  IF ( oNextCtl == ::oED_FormaDePago  ) .OR. ;
     ( oNextCtl == ::oGB_Aceptar    ) .OR. ;
     ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
     ( oNextCtl == ::oED_FechaVenta ) .OR. ;
     ( oNextCtl == ::oED_FolioVenta ) .OR. ;
     ( oNextCtl == ::oED_TotalVentaOG ) .OR. ;
     ( oNextCtl == ::oFolderPage8 ) .OR. ;
     ( oNextCtl == ::oCbxCajas )
     IF Empty(AllTrim( oSender:value ))
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
     ENDIF
     ::oNE_CodeCliente:Value:= ""
     ::oNE_ClaveCliente:Value:= ""
     ::oNE_NombreCliente:Value:= ""
     ::oNE_Domicilio:Value:= ""
     ::oNE_Colonia:Value:= ""
     ::oNE_CP:Value:= ""
     ::oNE_Localidad:Value:= ""
     ::oNE_Municipio:Value:= ""
     ::oNE_Ciudad:Value:= ""
     ::oNE_Estado:Value:= ""
     ::oNE_Pais:Value:= ""
     ::oED_UsoCFDI:Value:= ""
     ::oED_Regimen:value:= ""
     ::oNE_UsoCFDI:Value:= ""
     ::oNE_RegimenReceptor:Value:=""
     oSender:value:= AllTrim(oSender:value )
     nLenRFC:= Len( AllTrim(oSender:value) )
     cRFC:= AllTrim(oSender:value )
     DO CASE
       CASE nLenRFC == 13
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 5
                    IF !HB_IsChar( cChar )
                        MsgStop( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        oSender:SetFocus()
                        ::lRfcOk:= .F.
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 7, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                MsgStop( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 7, 2 ) )
                oSender:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 9, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                MsgStop( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 9, 2 ) )
                oSender:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
       CASE nLenRFC == 12
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 4
                    IF !HB_IsChar( cChar )
                        MsgStop( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        oSender:SetFocus()
                        ::lRfcOk:= .F.
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 6, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                MsgStop( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 6, 2 ) )
                oSender:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 8, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                MsgStop( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 8, 2 ) )
                oSender:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
       OTHER              // Betuel22082017
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RFC:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                ENDIF
                :lClienteSIA:= .T.
                :lVieneDeSIA:= .T.
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveCliente:Value :=  :cID_Cliente
                   //::oNE_PrecioCliente:Value:= :cPrecioVenta
                ENDIF
           END WITH
           oSender:SetFocus()
           ::lRfcOk:= .F.
           RETURN .F.
     ENDCASE
     cSQLQuery:= "SELECT * FROM cat_clientes " + ;
                 "WHERE nif='" + AllTrim(oSender:value) + "'"
     WITH OBJECT ::oSQLClientes
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= cSQLQuery
        :Close()
        :lOpen := .T.
     END WITH
     IF ::oSQLClientes:RecCount()==0
        WITH OBJECT TFormHelpClientes():New(Self)
             IF !Empty( AllTrim(::oED_RFC:Value) )
                :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
             ENDIF
             // :oFolderPage1:lEnabled:= .F.
             :oFolderClientes:nIndex:= 2
             :oFolderPage1:Hide()
             :lClienteSIA:= .T.
             :lVieneDeSIA:= .T.
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::cID_Cliente := :cID_Cliente
                ::oNE_ClaveCliente:Value:= :cID_Cliente
                ::oNE_CodeCliente:Value:= :cID_Cliente
                ::oED_UsoCFDI:Value:= :cID_UsoCFDI
                ::oED_Regimen:Value:= :cID_Regimen
                ::oED_FormaDePago:Value:= :cFormaDePago
                ::oED_CondicionPago:Value:= :cCondicionPago
                ::oED_UsoCFDI:Refresh()
                ::oNE_ClaveCliente:Refresh()
                IF ::oNE_ClaveCliente:Value==NIL
                   MsgStop("EL CLIENTE NO SE ENCUENTRA REGISTRADO!","Oregano-CFDI")
                   RETURN .F.
                ENDIF
                cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                            "nif='"  + oSender:value + "' AND "+;
                            "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
                WITH OBJECT ::oSQLClientes
                   :oDataSource:= AppData:oMySQLMain
                   :cSelect:= cSQLQuery
                   :Close()
                   :lOpen := .T.
                END WITH
                ::lRfcOk:= .T.
                oSender:lFocused:= .F.
                oSender:Refresh()
                IF ::oSQLClientes:RecCount()>0
                    ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                    ::oNE_CodeCliente:Value:= ::oSQLClientes:id_cliente

                    ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
                    ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
                    ::oNE_Colonia:Value:= ::oSQLClientes:colonia
                    ::oNE_CP:Value:= ::oSQLClientes:cod_postal
                    ::oNE_Localidad:Value:= ::oSQLClientes:localidad
                    ::oNE_Municipio:Value:= ::oSQLClientes:municipio
                    ::oNE_Ciudad:Value:= ::oSQLClientes:ciudad
                    ::oNE_Estado:Value:= ::oSQLClientes:estado
                    ::oNE_Pais:Value:= ::oSQLClientes:pais
                    ::oED_UsoCFDI:Value:= ""
                    ::oED_Regimen:value:= ""
                    ::oED_UsoCFDI:Value:= ::oSQLClientes:uso_cfdi
                    ::oED_Regimen:value:= ::oSQLClientes:regimen_fiscal
                    ::oED_FormaDePago:Value:= ::oSQLClientes:forma_pago
                    ::oED_CondicionPago:Value:= ::oSQLClientes:condicion_pago
                    IF ::oSQLClientes:uso_cfdi!= NIL .OR. !Empty(::oSQLClientes:uso_cfdi)
                       ::oED_UsoCFDI:Value:= ::oSQLClientes:uso_cfdi
                       cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
                                    "id_usocfdi='"+::oSQLClientes:uso_cfdi+"'"
                       ::oNE_UsoCFDI:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                    ENDIF
                    IF ::oSQLClientes:regimen_fiscal!=NIL .OR. !Empty(::oSQLClientes:regimen_fiscal)
                       ::oED_Regimen:value:= ::oSQLClientes:regimen_fiscal
                       cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                                   "id_regimen='"+::oSQLClientes:regimen_fiscal+"'"
                       ::oNE_RegimenReceptor:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                    ENDIF
                ENDIF
                RETURN .T.
             ENDIF
          END WITH
     ELSE
        IF ::oSQLClientes:RecCount()==1
           oSender:SetFocus()
           ::lRfcOk:= .T.
           oSender:lFocused:= .F.
           oSender:Refresh()
           ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
           ::oNE_CodeCliente:Value:= ::oSQLClientes:id_cliente
           ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
           ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
           ::oNE_Colonia:Value:= ::oSQLClientes:colonia
           ::oNE_CP:Value:= ::oSQLClientes:cod_postal
           ::oNE_Localidad:Value:= ::oSQLClientes:localidad
           ::oNE_Municipio:Value:= ::oSQLClientes:municipio
           ::oNE_Ciudad:Value:= ::oSQLClientes:ciudad
           ::oNE_Estado:Value:= ::oSQLClientes:estado
           ::oNE_Pais:Value:= ::oSQLClientes:pais
           ::oED_UsoCFDI:Value:= ""
           ::oED_Regimen:value:= ""
           ::oED_FormaDePago:Value:= ::oSQLClientes:forma_pago
           ::oED_CondicionPago:Value:= ::oSQLClientes:condicion_pago
           IF ::oSQLClientes:uso_cfdi!= NIL .OR. !Empty(::oSQLClientes:uso_cfdi)
              ::oED_UsoCFDI:Value:= ::oSQLClientes:uso_cfdi
              cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
                           "id_usocfdi='"+::oSQLClientes:uso_cfdi+"'"
              ::oNE_UsoCFDI:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
           ENDIF
           IF ::oSQLClientes:regimen_fiscal!=NIL .OR. !Empty(::oSQLClientes:regimen_fiscal)
              ::oED_Regimen:value:= ::oSQLClientes:regimen_fiscal
              cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                          "id_regimen='"+::oSQLClientes:regimen_fiscal+"'"
              ::oNE_RegimenReceptor:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
           ENDIF
           RETURN .T.
        ELSE
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RFC:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                ENDIF
                // :oFolderPage1:lEnabled:= .F.
                :oFolderClientes:nIndex:= 2
                :oFolderPage1:Hide()
                :lClienteSIA:= .T.
                :lVieneDeSIA:= .T.
                :oBtnBuscar:Click()
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveCliente:Value:= :cID_Cliente
                   ::oNE_CodeCliente:Value:= :cID_Cliente
                   ::oED_UsoCFDI:Value:= :cID_UsoCFDI
                   ::oED_Regimen:Value:= :cID_Regimen
                   ::oED_FormaDePago:Value:= :cFormaDePago
                   ::oED_CondicionPago:Value:= :cCondicionPago
                   ::oED_UsoCFDI:Refresh()
                   ::oNE_ClaveCliente:Refresh()
                   cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                               "nif='"  + oSender:value + "' AND "+;
                               "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
                   WITH OBJECT ::oSQLClientes
                      :oDataSource:= AppData:oMySQLMain
                      :cSelect:= cSQLQuery
                      :Close()
                      :lOpen := .T.
                   END WITH
                   ::lRfcOk:= .T.
                   oSender:lFocused:= .F.
                   oSender:Refresh()
                   IF ::oSQLClientes:RecCount()>0
                       ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                       ::oNE_CodeCliente:Value:= ::oSQLClientes:id_cliente
                       ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
                       ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
                       ::oNE_Colonia:Value:= ::oSQLClientes:colonia
                       ::oNE_CP:Value:= ::oSQLClientes:cod_postal
                       ::oNE_Localidad:Value:= ::oSQLClientes:localidad
                       ::oNE_Municipio:Value:= ::oSQLClientes:municipio
                       ::oNE_Ciudad:Value:= ::oSQLClientes:ciudad
                       ::oNE_Estado:Value:= ::oSQLClientes:estado
                       ::oNE_Pais:Value:= ::oSQLClientes:pais
                       ::oED_FormaDePago:Value:= ::oSQLClientes:forma_pago
                       ::oED_CondicionPago:Value:= ::oSQLClientes:condicion_pago
                       ::oED_UsoCFDI:Value:= ""
                       ::oED_Regimen:value:= ""
                       IF ::oSQLClientes:uso_cfdi!= NIL .OR. !Empty(::oSQLClientes:uso_cfdi)
                          ::oED_UsoCFDI:Value:= ::oSQLClientes:uso_cfdi
                          cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
                                       "id_usocfdi='"+::oSQLClientes:uso_cfdi+"'"
                          ::oNE_UsoCFDI:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                       ENDIF
                       IF ::oSQLClientes:regimen_fiscal!=NIL .OR. !Empty(::oSQLClientes:regimen_fiscal)
                          ::oED_Regimen:value:= ::oSQLClientes:regimen_fiscal
                          cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                                      "id_regimen='"+::oSQLClientes:regimen_fiscal+"'"
                          ::oNE_RegimenReceptor:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                       ENDIF
                   ENDIF
                   RETURN .T.
                ENDIF
            END WITH
            ::lRfcOk:= .F.
            RETURN .F.
        ENDIF //
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
      ENDIF
  ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oSQLUsoCFDI

  IF ( oNextCtl == ::oCbxTipoComprobante  ) .OR. ;
     ( oNextCtl == ::oED_FechaFactura    ) .OR. ;
     ( oNextCtl == ::oED_RFC ) .OR. ;
     ( oNextCtl == ::oED_FormaDePago ) .OR. ;
     ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
     ( oNextCtl == ::oED_TipoDeImpuesto )
     IF Empty(AllTrim( oSender:value ))
        RETURN .F.
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='"+oSender:value+"'"
  oSQLUsoCFDI:= AppData:oMySQLMain:Query( cSQLQuery)
  oSQLUsoCFDI:nCursorLocation:= adUseClient
  oSQLUsoCFDI:nCursorType:= adOpenDynamic
  oSQLUsoCFDI:nLockType:= adLockOptimistic
  oSQLUsoCFDI:Open()
  IF oSQLUsoCFDI:reccount() = 0
     MsgStop("No existe el USO de CFDI en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_UsoCFDI:Value:= oSQLUsoCFDI:nombre_usocfdi

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_usocfdi_sat ORDER BY id_usocfdi"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:= "USO_CFDI"
  oCata:cText:= "Catálogo Usos de CFDI"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_usocfdi"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_usocfdi"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_UsoCFDI:Value:= oCata:cID_Codigo
     ::oNE_UsoCFDI:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEjecutarClick( oSender ) CLASS TFormSiaCreditos

   WITH OBJECT ::oSQLHistorico
        :oDataSource:= AppData:oMySQLMain
        :Close()
        :cSelect:= "SELECT master.*,catclien.* FROM facturas_historico master " + ;
                   "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente "+;
                   "WHERE "+;
                   "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                   "master.fecha_factura>='" + DToS(::oED_FechaUnoFiltro:Value) + "' AND " + ;
                   "master.fecha_factura<='" + DToS(::oED_FechaDosFiltro:Value) + "' "+;
                   "ORDER BY master.fecha_factura,master.folio_factura"
        :lOpen := .T.
        IF !:lOpen
           MsgStop( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
              :cLastError, ;
              "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
   END WITH
   WITH OBJECT ::oSQLDetalle
        :oDataSource:= AppData:oMySQLMain
        :Close()
        :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY folio_factura"
        :lOpen := .T.
        IF !:lOpen
           Wait_Off()
           MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
           :cLastError, "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
   END WITH
   WITH OBJECT ::oSQLDetalleMain
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE '0'"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         :Close()
      ENDIF
   END WITH
   WITH OBJECT ::oSQLItems
       :oDataSource := AppData:oMySQLMain
       :Close()
       :cSelect:= "SELECT * FROM cat_articulos WHERE '0'"
       :lOpen := .T.
       IF !:lOpen
          Wait_Off()
          MsgStop( "ERROR: No es posible abrir el catalogo de Items", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
   END WITH
   ::oDBBrowse2:PostMsg( WM_SETFOCUS )
   ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_regimenfiscal ORDER BY id_regimen"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:= "REGIMEN_FISCAL"
  oCata:cText:= "Catálogo Régimen Fiscal"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_regimen"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_regimen"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_Regimen:Value:= oCata:cID_Codigo
     ::oNE_RegimenReceptor:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,cRegimen

  IF ( oNextCtl == ::oCbxTipoComprobante  ) .OR. ;
     ( oNextCtl == ::oED_FechaFactura    ) .OR. ;
     ( oNextCtl == ::oED_RFC ) .OR. ;
     ( oNextCtl == ::oED_FormaDePago ) .OR. ;
     ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
     ( oNextCtl == ::oED_TipoDeImpuesto )
     IF Empty(AllTrim( oSender:value ))
        RETURN .F.
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='"+oSender:value+"'"
  cRegimen:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cRegimen==NIL
     MsgStop("No existe el REGIMEN en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_RegimenReceptor:Value:= cRegimen

RETURN Nil

//------------------------------------------------------------------------------
METHOD ModImprimir( oSender ) CLASS TFormSiaCreditos
   LOCAL cFileXML,cDirPDF,cMES_ANIO,cFilePDF

   IF ::oDBBrowse2:nRowSel > 0
      WITH OBJECT TFormImprimirCFDI():New(Self)
           :ShowModal()
           IF :nModalResult==mrOK
              IF :nQueSeImprime == 888
                 ::PrinterCFDI_Carta()
              ELSEIF :nQueSeImprime == 777
                 ::PrinterCFDI_Rollo()
              ENDIF
           ENDIF
      END WITH
   ENDIF

RETURN Nil

#include "fastreph.ch"

//------------------------------------------------------------------------------
METHOD PrinterCFDI_Carta( oSender, oNextCtl ) CLASS TFormSiaCreditos
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,cFormaPago
  LOCAL cTotalLetras,cDirXML,cFileQR,cCadenaQR,cMES_ANIO,cXML,nPos1,nPos2,cNoCertificado
  LOCAL cLugarExpedicion,cDomiCliente,oSQLClientes,cNombreSuc,cRazonSuc,cFechaTimbrado

  cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  oSQLEmpresas:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLEmpresas:nCursorLocation:= adUseClient
  oSQLEmpresas:nCursorType:= adOpenDynamic
  oSQLEmpresas:nLockType:= adLockOptimistic
  oSQLEmpresas:Open()
  oSQLEmpresas:GoTop()

  cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

  cDirXML:= SetGetDirXML( cMES_ANIO )
  cFileQR:= cDirXML + "\" + ;
            AllTrim(oSQLEmpresas:nif) + ;
            AllTrim(::oSQLHistorico:folio_factura) + ".BMP"
  IF ::oSQLHistorico:uuid!=NIL
     IF !Empty(::oSQLHistorico:uuid)
        cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
                    "?id=" + AllTrim(::oSQLHistorico:uuid) + ;
                    "&re=" + AllTrim(oSQLEmpresas:nif)         + ;
                    "&rr=" + ALLTRIM(::oSQLHistorico:rfc_cliente)  + ;
                    "&tt=" + AllTrim( Str(::oSQLHistorico:total) ) + ;
                    "&fe=" + Right(AllTrim(::oSQLHistorico:sello_timbre),8)
        SaveCode(cCadenaQR,cFileQR)
     ENDIF
  ENDIF

  cLugarExpedicion:= AllTrim(oSQLEmpresas:COLONIA)+", "+;
                     AllTrim(oSQLEmpresas:MUNICIPIO)+" " + AllTrim(oSQLEmpresas:ESTADO)
  cNoCertificado:= ""
  IF ::oSQLHistorico:xml_pac!=NIL
     cXML:= ::oSQLHistorico:xml_pac
     nPos1:= At( "NoCertificado=", cXML )
     nPos1:= nPos1+15
     nPos2:= At( "Sello=",cXML )
     nPos2:= nPos2 - 2
     cNoCertificado:= SubStr(cXML,nPos1,nPos2-nPos1 )
  ENDIF
  cFechaTimbrado:= ""
  IF ::oSQLHistorico:cadena_timbre!=NIL
     cXML:= ::oSQLHistorico:cadena_timbre
     cFechaTimbrado:= SubStr(cXML,44,19)
  ENDIF

  cRazonSuc:=""
  IF oSQLEmpresas:nombre != NIL
     IF !Empty(oSQLEmpresas:nombre)
         cRazonSuc:= oSQLEmpresas:nombre
     ENDIF
  ENDIF
  cNombreSuc:=""
  IF oSQLEmpresas:nombre_comercial != NIL
     IF !Empty(oSQLEmpresas:nombre_comercial)
         cNombreSuc:= oSQLEmpresas:nombre_comercial
     ENDIF
  ENDIF
  cEmpresaDomicilio:= ""
  cEmpresaDomicilio:= oSQLEmpresas:domicilio
  IF oSQLEmpresas:colonia != NIL
     IF !Empty(AllTrim(oSQLEmpresas:colonia))
        cEmpresaDomicilio+= " "+oSQLEmpresas:colonia+" CP. "+ oSQLEmpresas:codpos
     ENDIF
  ENDIF
  cEmpresaMunicipio:= ""
  IF oSQLEmpresas:municipio != NIL
     IF !Empty( AllTrim(oSQLEmpresas:municipio) )
        cEmpresaMunicipio+=  AllTrim(oSQLEmpresas:municipio)
     ENDIF
  ENDIF
  cEmpresaMunicipio+= " "+AllTrim(oSQLEmpresas:estado)+" "+AllTrim(oSQLEmpresas:pais)

  cSQLQuery:= "SELECT id_regimen,nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='" + oSQLEmpresas:regimen_fiscal + "'"

  oSQLRegimen:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLRegimen:nCursorLocation:= adUseClient
  oSQLRegimen:nCursorType:= adOpenDynamic
  oSQLRegimen:nLockType:= adLockOptimistic
  oSQLRegimen:OPen()

  cRegimenFiscal:= oSQLRegimen:id_regimen+" "+oSQLRegimen:nombre_regimen
  IF cRegimenFiscal=NIL
     cRegimenFiscal:= ""
  ENDIF
  IF ::oSQLHistorico:ID_CLIENTE!=NIL
     IF !Empty( AllTrim( ::oSQLHistorico:ID_CLIENTE ) )
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE " + ;
                     "nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + "' AND "+;
                     "id_cliente='" + AllTrim( ::oSQLHistorico:ID_CLIENTE ) + "'"
     ELSE
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                     "nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + "'"
     ENDIF
  ELSE
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                 "nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + "'"
  ENDIF
  cDomiCliente:= ""

  oSQLClientes:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLClientes:nCursorLocation:= adUseClient
  oSQLClientes:nCursorType:= adOpenDynamic
  oSQLClientes:nLockType:= adLockOptimistic
  oSQLClientes:OPen()

  IF oSQLClientes:domicilio!=NIL
     cDomiCliente:= AllTrim(oSQLClientes:domicilio)
  ENDIF

  IF oSQLClientes:COLONIA != NIL
     IF !Empty( AllTrim(oSQLClientes:COLONIA) )
        cDomiCliente+= " " + AllTrim(oSQLClientes:COLONIA)
        IF oSQLClientes:COD_POSTAL != NIL
           IF !Empty(oSQLClientes:COD_POSTAL)
              cDomiCliente+= " C.P. " + AllTrim(oSQLClientes:COD_POSTAL) + " "
           ENDIF
        ENDIF
     ENDIF
  ENDIF

  IF oSQLClientes:LOCALIDAD != NIL
     IF !Empty(AllTrim(oSQLClientes:LOCALIDAD))
        cDomiCliente+= CRLF + AllTrim(oSQLClientes:LOCALIDAD)
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= " " + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ELSE
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ENDIF
  ELSE
     IF oSQLClientes:MUNICIPIO!=NIL
        IF !Empty(oSQLClientes:MUNICIPIO)
           cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
        ENDIF
     ENDIF
  ENDIF
  IF oSQLClientes:ESTADO!=NIL
     IF !Empty(oSQLClientes:ESTADO)
        cDomiCliente+= " " + AllTrim(oSQLClientes:ESTADO)
     ENDIF
  ENDIF
  IF oSQLClientes:PAIS!=NIL
     IF !Empty(oSQLClientes:PAIS)
        cDomiCliente+= " " + AllTrim(oSQLClientes:PAIS)
     ELSE
        cDomiCliente+= ""
     ENDIF
  ELSE
        cDomiCliente+= ""
  ENDIF

  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='" + ::oSQLHistorico:uso_cfdi + "'"

  oSQLUsoCFDI:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLUsoCFDI:nCursorLocation:= adUseClient
  oSQLUsoCFDI:nCursorType:= adOpenDynamic
  oSQLUsoCFDI:nLockType:= adLockOptimistic
  oSQLUsoCFDI:OPen()

  cUsoCFDI:= oSQLUsoCFDI:id_usocfdi+" "+oSQLUsoCFDI:nombre_usocfdi
  IF cUsoCFDI=NIL
     cUsoCFDI:= ""
  ENDIF

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='" + ::oSQLHistorico:forma_pago + "'"

  oSQLMetodo:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLMetodo:nCursorLocation:= adUseClient
  oSQLMetodo:nCursorType:= adOpenDynamic
  oSQLMetodo:nLockType:= adLockOptimistic
  oSQLMetodo:OPen()

  cMetodoPago:= oSQLMetodo:id_formaspago+" "+oSQLMetodo:nombre_pago
  IF cMetodoPago=NIL
     cMetodoPago:= ""
  ENDIF

  cTotalLetras:= Num2Letras( ::oSQLHistorico:total)

  cFormaPago:= ""
  IF Left(::oSQLHistorico:metodo_pago,3)=="PUE"
     cFormaPago:="PUE Pago en una sola exhibición"
  ELSEIF Left(::oSQLHistorico:metodo_pago,3)=="PIP"
     cFormaPago:="PIP Pago inicial y parcialidades"
  ELSEIF Left(::oSQLHistorico:metodo_pago,3)=="PPD"
     cFormaPago:="PPD Pago en parcialidades o diferido"
  ENDIF

  hImgLogo:= Application:cDirectory + 'Bitmaps\logo.jpg'

  oFR := frReportManager():New()

  SetXailerDS( oFR, "empresas", oSQLEmpresas )
  SetXailerDS( oFR, "facturas", ::oSQLHistorico )
  SetXailerDS( oFR, "detalle", ::oSQLDetalleMain )

  oFR:SetTitle( "CFDI Carta" )

  oFR:LoadFromFile( "Reportes\CFDI.fr3" )

  IF At( CRLF, cEmpresaDomicilio ) > 0
     oFR:AddVariable( "CARTA", "cEmpresaDomicilio",  (cEmpresaDomicilio) )
  ELSE
     oFR:AddVariable( "CARTA", "cEmpresaDomicilio",  ("'"+cEmpresaDomicilio+"'") )
  ENDIF
  IF At( CRLF, cEmpresaMunicipio ) > 0
     oFR:AddVariable( "CARTA", "cEmpresaMunicipio",  (cEmpresaMunicipio) )
  ELSE
     oFR:AddVariable( "CARTA", "cEmpresaMunicipio",  ("'"+cEmpresaMunicipio+"'") )
  ENDIF
  IF At( CRLF, cDomiCliente ) > 0
     oFR:AddVariable( "CARTA", "cDomiCliente",  (cDomiCliente) )
  ELSE
     oFR:AddVariable( "CARTA", "cDomiCliente",  ("'"+cDomiCliente+"'") )
  ENDIF
  oFR:AddVariable( "CARTA", "cNombreSuc",  ("'"+cNombreSuc+"'") )
  oFR:AddVariable( "CARTA", "cRazonSuc",  ("'"+cRazonSuc+"'") )
  oFR:AddVariable( "CARTA", "cRegimenFiscal",  ("'"+cRegimenFiscal+"'") )
  oFR:AddVariable( "CARTA", "cUsoCfdi",  ("'"+cUsoCFDI+"'") )
  oFR:AddVariable( "CARTA", "cFechaTimbrado",  ("'"+cFechaTimbrado+"'") )
  oFR:AddVariable( "CARTA", "cMetodoDePago",  ("'"+cMetodoPago+"'") )
  oFR:AddVariable( "CARTA", "cFormaDePago",  ("'"+cFormaPago+"'") )
  oFR:AddVariable( "CARTA", "cTotal",  ("'"+cTotalLetras+"'") )
  oFR:AddVariable( "CARTA", "hImgLogo",  ("'"+hImgLogo+"'") )
  oFR:AddVariable( "CARTA", "hQRCode",  ("'"+cFileQR+"'") )
  oFR:AddVariable( "CARTA", "cNoCertificado",  ("'"+cNoCertificado+"'") )
  oFR:AddVariable( "CARTA", "cLugarExpedicion",  ("'"+cLugarExpedicion+"'") )

  oFR:PreviewOptions:SetAllowEdit(.F.)

  oFR:SetProperty( "PDFExport", "Compressed", .T. )
  oFR:SetProperty( "PDFExport", "EmbeddedFonts", .T. )
  oFR:SetProperty( "PDFExport" ,"PrintOptimized",.T.)
  oFR:SetProperty( "PDFExport", "OpenAfterExport", .T. )
  oFR:SetProperty( "PDFExport", "Outline", .T. )
  oFR:SetProperty( "PDFExport", "Author", AllTrim(cNombreSuc) )
  oFR:SetProperty( "PDFExport", "Subject", "" )
  oFR:SetProperty( "PDFExport", "Creator", "Oregano-Gourmet, Software para Restaurantes" )
  oFR:PreviewOptions:SetButtons(FR_PB_PRINT + FR_PB_EXPORT + FR_PB_ZOOM + FR_PB_FIND + FR_PB_OUTLINE + FR_PB_PAGESETUP + FR_PB_TOOLS + FR_PB_EDIT +FR_PB_NAVIGATOR + 2048)
  oFR:PreviewOptions:SetZoomMode(1.70)

  Wait_Off()
  // oFR:DesignReport()
  oFR:ShowReport()

  cEmpresaDomicilio:= ""
  cEmpresaMunicipio:= ""
  cRegimenFiscal:= ""
  cUsoCFDI:= ""
  cMetodoPago:= ""
  cFormaPago:= ""
  cTotalLetras:= ""
  hImgLogo:= ""
  cFileQR:= ""
  cNoCertificado:= ""
  cLugarExpedicion:= ""
  cDomiCliente:= ""
  cNombreSuc:= ""
  cRazonSuc:= ""
  cFechaTimbrado:= ""

  oFR:AddVariable( "CARTA", "cEmpresaDomicilio",  (cEmpresaDomicilio) )
  oFR:AddVariable( "CARTA", "cEmpresaMunicipio",  (cEmpresaMunicipio) )
  oFR:AddVariable( "CARTA", "cDomiCliente",  ("'"+cDomiCliente+"'") )
  oFR:AddVariable( "CARTA", "cNombreSuc",  ("'"+cNombreSuc+"'") )
  oFR:AddVariable( "CARTA", "cRazonSuc",  ("'"+cRazonSuc+"'") )
  oFR:AddVariable( "CARTA", "cRegimenFiscal",  (cRegimenFiscal) )
  oFR:AddVariable( "CARTA", "cUsoCfdi",  (cUsoCFDI) )
  oFR:AddVariable( "CARTA", "cFechaTimbrado",  ("'"+cFechaTimbrado+"'") )
  oFR:AddVariable( "CARTA", "cMetodoDePago",  ("'"+cMetodoPago+"'") )
  oFR:AddVariable( "CARTA", "cFormaDePago",  ("'"+cFormaPago+"'") )
  oFR:AddVariable( "CARTA", "cTotal",  ("'"+cTotalLetras+"'") )
  oFR:AddVariable( "CARTA", "hImgLogo",  ("'"+hImgLogo+"'") )
  oFR:AddVariable( "CARTA", "hQRCode",  ("'"+cFileQR+"'") )
  oFR:AddVariable( "CARTA", "cNoCertificado",  ("'"+cNoCertificado+"'") )
  oFR:AddVariable( "CARTA", "cLugarExpedicion",  ("'"+cLugarExpedicion+"'") )

  oFR:ClearDataSets()
  oFR:DestroyFr()

  RETURN NIL

//------------------------------------------------------------------------------
METHOD PrinterCFDI_Rollo( oSender, oNextCtl ) CLASS TFormSiaCreditos
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio,cRegimenReceptor
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,oSQLClientes
  LOCAL cTotalLetras,cDirXML,cFileQR,cCadenaQR,cMES_ANIO,cXML,nPos1,nPos2,cNoCertificado
  LOCAL cLugarExpedicion,cFormasPago,cDomiCliente,cNombreSuc,cRazonSuc,cFechaTimbrado,cRegimen

  cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  oSQLEmpresas:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLEmpresas:nCursorLocation:= adUseClient
  oSQLEmpresas:nCursorType:= adOpenDynamic
  oSQLEmpresas:nLockType:= adLockOptimistic
  oSQLEmpresas:Open()
  oSQLEmpresas:GoTop()

  cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

  cDirXML:= SetGetDirXML( cMES_ANIO )
  cFileQR:= cDirXML + "\" + ;
            AllTrim(oSQLEmpresas:nif) + ;
            AllTrim(::oSQLHistorico:folio_factura) + ".BMP"
  cCadenaQR:= ""
  IF ::oSQLHistorico:uuid!=NIL .AND. !Empty( ::oSQLHistorico:uuid )
     cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
                 "?id=" + AllTrim(::oSQLHistorico:uuid) + ;
                 "&re=" + AllTrim(oSQLEmpresas:nif)         + ;
                 "&rr=" + ALLTRIM(::oSQLHistorico:rfc_cliente)  + ;
                 "&tt=" + AllTrim( Str(::oSQLHistorico:total) ) + ;
                 "&fe=" + Right(AllTrim(::oSQLHistorico:sello_timbre),8)
     SaveCode(cCadenaQR,cFileQR)
  ENDIF

  cLugarExpedicion:= AllTrim(oSQLEmpresas:COLONIA)+", "+;
                     AllTrim(oSQLEmpresas:MUNICIPIO)+" " + AllTrim(oSQLEmpresas:ESTADO)
  cNoCertificado:= ""
  cFechaTimbrado:= ""
  IF ::oSQLHistorico:xml_pac!=NIL .and. !Empty(::oSQLHistorico:xml_pac)
     cXML:= ::oSQLHistorico:xml_pac
     nPos1:= At( "NoCertificado=", cXML )
     nPos1:= nPos1+15
     nPos2:= At( "Sello=",cXML )
     nPos2:= nPos2 - 2
     cNoCertificado:= SubStr(cXML,nPos1,nPos2-nPos1 )
     IF cNoCertificado==NIL
        cNoCertificado:= ""
     ENDIF
     cXML:= ::oSQLHistorico:cadena_timbre
     cFechaTimbrado:= SubStr(cXML,44,19)
     IF cFechaTimbrado==NIL
        cFechaTimbrado:= ""
     ENDIF
  ENDIF
  cRazonSuc:=""
  IF oSQLEmpresas:nombre != NIL
     IF !Empty(oSQLEmpresas:nombre)
         cRazonSuc:= oSQLEmpresas:nombre
     ENDIF
  ENDIF
  cNombreSuc:=""
  IF oSQLEmpresas:nombre_comercial != NIL
     IF !Empty(oSQLEmpresas:nombre_comercial)
         cNombreSuc:= oSQLEmpresas:nombre_comercial
     ENDIF
  ENDIF

  cEmpresaDomicilio:= ""
  cEmpresaDomicilio:= oSQLEmpresas:domicilio
  IF oSQLEmpresas:colonia != NIL
     IF !Empty(AllTrim(oSQLEmpresas:colonia))
        cEmpresaDomicilio+= CRLF+oSQLEmpresas:colonia+" CP. "+ oSQLEmpresas:codpos
     ENDIF
  ENDIF
  cEmpresaMunicipio:= ""
  IF oSQLEmpresas:municipio != NIL
     IF !Empty( AllTrim(oSQLEmpresas:municipio) )
        cEmpresaMunicipio+=  AllTrim(oSQLEmpresas:municipio)+CRLF
     ENDIF
  ENDIF
  cEmpresaMunicipio+= AllTrim(oSQLEmpresas:estado)+" "+AllTrim(oSQLEmpresas:pais)

  IF ::oSQLHistorico:ID_CLIENTE!=NIL
     IF !Empty( AllTrim( ::oSQLHistorico:ID_CLIENTE ) )
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE " + ;
                     "nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + "' AND "+;
                     "id_cliente='" + AllTrim( ::oSQLHistorico:ID_CLIENTE ) + "'"
     ELSE
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                     "nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + "'"
     ENDIF
  ELSE
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                 "nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + "'"
  ENDIF
  cDomiCliente:= ""

  oSQLClientes:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLClientes:nCursorLocation:= adUseClient
  oSQLClientes:nCursorType:= adOpenDynamic
  oSQLClientes:nLockType:= adLockOptimistic
  oSQLClientes:OPen()

  IF oSQLClientes:domicilio!=NIL
     cDomiCliente:= AllTrim(oSQLClientes:domicilio)
  ENDIF
  IF oSQLClientes:COLONIA != NIL
     IF !Empty( AllTrim(oSQLClientes:COLONIA) )
        cDomiCliente+= " " + AllTrim(oSQLClientes:COLONIA)
        IF oSQLClientes:COD_POSTAL != NIL
           IF !Empty(oSQLClientes:COD_POSTAL)
              cDomiCliente+= " C.P. " + AllTrim(oSQLClientes:COD_POSTAL) + " "
           ENDIF
        ENDIF
     ENDIF
  ENDIF

  IF oSQLClientes:LOCALIDAD != NIL
     IF !Empty(AllTrim(oSQLClientes:LOCALIDAD))
        cDomiCliente+= CRLF + AllTrim(oSQLClientes:LOCALIDAD)
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= " " + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ELSE
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ENDIF
  ELSE
     IF oSQLClientes:MUNICIPIO!=NIL
        IF !Empty(oSQLClientes:MUNICIPIO)
           cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
        ENDIF
     ENDIF
  ENDIF
  IF oSQLClientes:ESTADO!=NIL
     IF !Empty(oSQLClientes:ESTADO)
        cDomiCliente+= " " + AllTrim(oSQLClientes:ESTADO)
     ENDIF
  ENDIF
  IF oSQLClientes:PAIS!=NIL
     IF !Empty(oSQLClientes:PAIS)
        cDomiCliente+= " " + AllTrim(oSQLClientes:PAIS)
     ELSE
        cDomiCliente+= ""
     ENDIF
  ELSE
     cDomiCliente+= ""
  ENDIF

  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='" + ::oSQLEmpresas:regimen_fiscal + "'"
  cRegimen:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  cRegimenFiscal:= ::oSQLEmpresas:regimen_fiscal+" "+IIF( HB_ISCHAR( cRegimen ), cRegimen, "" )
  IF cRegimenFiscal=NIL
     cRegimenFiscal:= ""
  ENDIF
  cRegimenReceptor:= ""
  IF ::oSQLHistorico:regimen_receptor!=NIL
     cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                 "id_regimen='" + ::oSQLHistorico:regimen_receptor + "'"
     cRegimenReceptor:= AppData:oMySQLMain:QueryValue( cSQLQuery )
     cRegimenReceptor:= ::oSQLHistorico:regimen_receptor+" "+IIF( HB_ISCHAR( cRegimenReceptor ), cRegimenReceptor, "" )
     IF cRegimenReceptor=NIL
        cRegimenReceptor:= ""
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='" + ::oSQLHistorico:uso_cfdi + "'"
  cUsoCFDI:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  cUsoCFDI:= ::oSQLHistorico:uso_cfdi+" "+IIF( HB_ISCHAR( cUsoCFDI ), cUsoCFDI, "" )
  IF cUsoCFDI=NIL
     cUsoCFDI:= ""
  ENDIF

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='" + AllTrim(::oSQLHistorico:forma_pago) + "'"
  cFormasPago:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  cFormasPago:= ::oSQLHistorico:forma_pago+" "+IIF( HB_ISCHAR( cFormasPago ), cFormasPago, "" )
  IF cFormasPago=NIL
     cFormasPago:= ""
  ENDIF

  cMetodoPago:= ""
  IF Left(::oSQLHistorico:metodo_pago,3)=="PUE"
     cMetodoPago:="PUE Pago en una sola exhibición"
  ELSEIF Left(::oSQLHistorico:metodo_pago,3)=="PIP"
     cMetodoPago:="PIP Pago inicial y parcialidades"
  ELSEIF Left(::oSQLHistorico:metodo_pago,3)=="PPD"
     cMetodoPago:="PPD Pago en parcialidades o diferido"
  ENDIF

  cTotalLetras:= Num2Letras( ::oSQLHistorico:total)

  hImgLogo:= Application:cDirectory + 'Bitmaps\logo.jpg'

  oFR := frReportManager():New()

  SetXailerDS( oFR, "empresas", oSQLEmpresas )
  SetXailerDS( oFR, "facturas", ::oSQLHistorico )
  SetXailerDS( oFR, "detalle", ::oSQLDetalleMain )

  oFR:SetTitle( "CFDI Rollo termico" )

  oFR:LoadFromFile( "Reportes\CFDI_ROLLO.fr3" )

  IF At( CRLF, cEmpresaDomicilio ) > 0
     oFR:AddVariable( "ROLLO", "cEmpresaDomicilio",  (cEmpresaDomicilio) )
  ELSE
     oFR:AddVariable( "ROLLO", "cEmpresaDomicilio",  ("'"+cEmpresaDomicilio+"'") )
  ENDIF
  IF At( CRLF, cEmpresaMunicipio ) > 0
     oFR:AddVariable( "ROLLO", "cEmpresaMunicipio",  (cEmpresaMunicipio) )
  ELSE
     oFR:AddVariable( "ROLLO", "cEmpresaMunicipio",  ("'"+cEmpresaMunicipio+"'") )
  ENDIF
  IF At( CRLF, cDomiCliente ) > 0
     oFR:AddVariable( "ROLLO", "cDomiCliente",  (cDomiCliente) )
  ELSE
     oFR:AddVariable( "ROLLO", "cDomiCliente",  ("'"+cDomiCliente+"'") )
  ENDIF
  oFR:AddVariable( "ROLLO", "cNombreSuc",  ("'"+cNombreSuc+"'") )
  oFR:AddVariable( "ROLLO", "cRazonSuc",  ("'"+cRazonSuc+"'") )
  oFR:AddVariable( "ROLLO", "cRegimenFiscal",  ("'"+cRegimenFiscal+"'") )
  oFR:AddVariable( "ROLLO", "cRegimenReceptor",  ("'"+cRegimenReceptor+"'") )
  oFR:AddVariable( "ROLLO", "cUsoCfdi",  ("'"+cUsoCFDI+"'") )
  oFR:AddVariable( "ROLLO", "cFechaTimbrado",  ("'"+cFechaTimbrado+"'") )
  oFR:AddVariable( "ROLLO", "cMetodoDePago",  ("'"+cMetodoPago+"'") )
  oFR:AddVariable( "ROLLO", "cFormaDePago",  ("'"+cFormasPago+"'") )
  oFR:AddVariable( "ROLLO", "cTotal",  ("'"+cTotalLetras+"'") )
  oFR:AddVariable( "ROLLO", "hImgLogo",  ("'"+hImgLogo+"'") )
  oFR:AddVariable( "ROLLO", "hQRCode",  ("'"+cFileQR+"'") )
  oFR:AddVariable( "ROLLO", "cNoCertificado",  ("'"+cNoCertificado+"'") )
  oFR:AddVariable( "ROLLO", "cLugarExpedicion",  ("'"+cLugarExpedicion+"'") )

  oFR:PreviewOptions:SetAllowEdit(.F.)

  oFR:SetProperty( "PDFExport", "Compressed", .T. )
  oFR:SetProperty( "PDFExport", "EmbeddedFonts", .T. )
  oFR:SetProperty( "PDFExport" ,"PrintOptimized",.T.)
  oFR:SetProperty( "PDFExport", "OpenAfterExport", .T. )
  oFR:SetProperty( "PDFExport", "Outline", .T. )
  oFR:SetProperty( "PDFExport", "Author", AllTrim(cNombreSuc) )
  oFR:SetProperty( "PDFExport", "Subject", "" )
  oFR:SetProperty( "PDFExport", "Creator", "Oregano-Gourmet, Software para Restaurantes" )
  oFR:PreviewOptions:SetButtons(FR_PB_PRINT + FR_PB_EXPORT + FR_PB_ZOOM + FR_PB_FIND + FR_PB_OUTLINE + FR_PB_PAGESETUP + FR_PB_TOOLS + FR_PB_EDIT +FR_PB_NAVIGATOR + 2048)
  oFR:PreviewOptions:SetZoomMode(FR_ZM_WHOLEPAGE)

  Wait_Off()
  // oFR:DesignReport()
  oFR:ShowReport()

  cEmpresaDomicilio:= ""
  cEmpresaMunicipio:= ""
  cRegimenFiscal:= ""
  cUsoCFDI:= ""
  cMetodoPago:= ""
  cTotalLetras:= ""
  hImgLogo:= ""
  cFileQR:= ""
  cNoCertificado:= ""
  cLugarExpedicion:= ""
  cNombreSuc:= ""
  cRazonSuc:= ""
  cFechaTimbrado:= ""

  oFR:AddVariable( "ROLLO", "cEmpresaDomicilio",  (cEmpresaDomicilio) )
  oFR:AddVariable( "ROLLO", "cEmpresaMunicipio",  (cEmpresaMunicipio) )
  oFR:AddVariable( "ROLLO", "cNombreSuc",  ("'"+cNombreSuc+"'") )
  oFR:AddVariable( "ROLLO", "cRazonSuc",  ("'"+cRazonSuc+"'") )
  oFR:AddVariable( "ROLLO", "cRegimenFiscal",  (cRegimenFiscal) )
  oFR:AddVariable( "ROLLO", "cUsoCfdi",  (cUsoCFDI) )
  oFR:AddVariable( "ROLLO", "cFechaTimbrado",  ("'"+cFechaTimbrado+"'") )
  oFR:AddVariable( "ROLLO", "cMetodoDePago",  ("'"+cMetodoPago+"'") )
  oFR:AddVariable( "ROLLO", "cTotal",  ("'"+cTotalLetras+"'") )
  oFR:AddVariable( "ROLLO", "hImgLogo",  ("'"+hImgLogo+"'") )
  oFR:AddVariable( "ROLLO", "hQRCode",  ("'"+cFileQR+"'") )
  oFR:AddVariable( "ROLLO", "cNoCertificado",  ("'"+cNoCertificado+"'") )
  oFR:AddVariable( "ROLLO", "cLugarExpedicion",  ("'"+cLugarExpedicion+"'") )

  oFR:ClearDataSets()
  oFR:DestroyFr()

  RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnDoctosClick( oSender ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oSQLPagos,oSQLDoctosR

  IF ::oSQLHistorico:RecCount()==0
     RETURN .F.
  ENDIF
  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "id_empresa='" + ::oSQLHistorico:id_empresa + "' AND " + ;
              "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
  oSQLPagos:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLPagos:nCursorLocation:= adUseClient
  oSQLPagos:nCursorType:= adOpenDynamic
  oSQLPagos:nLockType:= adLockOptimistic
  oSQLPagos:Open()
  WITH OBJECT TFormDetalleDR():New()
       :oNE_FechaFactura:Value:= ::oSQLHistorico:fecha_factura
       :oNE_FolioFactura:Value:= ::oSQLHistorico:folio_factura
       :oSQLDoctosDR:GetStructFrom(oSQLPagos)
       :oSQLDoctosDR:Open()
       oSQLPagos:GoTop()
       DO WHILE !oSQLPagos:Eof()
          :oSQLDoctosDR:AddNew()
          :oSQLDoctosDR:id_empresa:= oSQLPagos:id_empresa
          :oSQLDoctosDR:folio_factura:= oSQLPagos:folio_factura
          :oSQLDoctosDR:fecha_factura:= oSQLPagos:fecha_factura
          :oSQLDoctosDR:folio_interno:= oSQLPagos:folio_interno
          :oSQLDoctosDR:uuid:= oSQLPagos:uuid
          :oSQLDoctosDR:tipo_relacion_cfdi:= oSQLPagos:tipo_relacion_cfdi
          :oSQLDoctosDR:metodo_pago:= oSQLPagos:metodo_pago
          :oSQLDoctosDR:moneda_pago:= oSQLPagos:moneda_pago
          :oSQLDoctosDR:tipo_cambio_pago:= oSQLPagos:tipo_cambio_pago
          :oSQLDoctosDR:num_parcialidad:= oSQLPagos:num_parcialidad
          :oSQLDoctosDR:importe_pago:= oSQLPagos:importe_pago
          :oSQLDoctosDR:saldo_anterior:= oSQLPagos:saldo_anterior
          :oSQLDoctosDR:saldo_insoluto:= oSQLPagos:saldo_insoluto
          :oSQLDoctosDR:Update()
          oSQLPagos:Skip()
       ENDDO
       :ShowModal()
       IF :nModalResult == mrOK
          cSQLQuery:= "DELETE FROM det_complemento_pagos WHERE "+;
                      "id_empresa='" + ::oSQLHistorico:id_empresa + "' AND " + ;
                      "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                      "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
          oSQLDoctosR:= AppData:oMySQLMain:Query( cSQLQuery )

          cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE '0'"
          oSQLDoctosR:= AppData:oMySQLMain:Query( cSQLQuery )
          oSQLDoctosR:Open()
          AppData:oMemDSPagos:GoTop()
          DO WHILE !AppData:oMemDSPagos:Eof()
             oSQLDoctosR:AddNew()
             oSQLDoctosR:id_empresa:= AppData:oMemDSPagos:id_empresa
             oSQLDoctosR:folio_factura:= AppData:oMemDSPagos:folio_factura
             oSQLDoctosR:fecha_factura:= AppData:oMemDSPagos:fecha_factura
             oSQLDoctosR:folio_interno:= AppData:oMemDSPagos:folio_interno
             oSQLDoctosR:uuid:= AppData:oMemDSPagos:uuid
             oSQLDoctosR:tipo_relacion_cfdi:=AppData:oMemDSPagos:tipo_relacion_cfdi
             oSQLDoctosR:metodo_pago:= AppData:oMemDSPagos:metodo_pago
             oSQLDoctosR:moneda_pago:= AppData:oMemDSPagos:moneda_pago
             oSQLDoctosR:tipo_cambio_pago:= AppData:oMemDSPagos:tipo_cambio_pago
             oSQLDoctosR:num_parcialidad:= AppData:oMemDSPagos:num_parcialidad
             oSQLDoctosR:importe_pago:= AppData:oMemDSPagos:importe_pago
             oSQLDoctosR:saldo_anterior:= AppData:oMemDSPagos:saldo_anterior
             oSQLDoctosR:saldo_insoluto:= AppData:oMemDSPagos:saldo_insoluto
             oSQLDoctosR:Update()
             AppData:oMemDSPagos:Skip()
          ENDDO
       ENDIF
  END WITH
  AppData:oMemDSPagos:= NIL
  ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FolioFacturaPagosExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
   LOCAL cSQLQuery,oSQLPagos,nPorCiento,nSubTotal,nIVA

   ::oED_Parcialidad_Pagos:Value:= 1
   ::oED_SaldoAnt_Pagos:Value:= 0.00
   ::oED_SaldoIns_Pagos:Value:= 0.00
   ::oED_ImportePagado:Value:= 0.00
  IF ( oNextCtl == ::oNE_UUID_Pagos  ) .OR. ;
     ( oNextCtl == ::oBtnUndoPagos    ) .OR. ;
     ( oNextCtl == ::oED_FechaDePagoPagos ) .OR. ;
     ( oNextCtl == ::oED_FormaDePagoPagos ) .OR. ;
     ( oNextCtl == ::oED_FechaCfdiPagos ) .OR. ;
     ( oNextCtl == ::oCbxMetodoPagoDR ) .OR. ;
     ( oNextCtl == ::oED_MonedaDR ) .OR. ;
     ( oNextCtl == ::oED_TipoCambioPagos ) .OR. ;
     ( oNextCtl == ::oED_Parcialidad_Pagos ) .OR. ;
     ( oNextCtl == ::oCbxTipoIvaPagos ) .OR. ;
     ( oNextCtl == ::oED_SubTotalPago )
      cSQLQuery:= "SELECT folio_factura,uuid,total,total_cargos,total_abonos,"+;
                  "total_saldos,rfc_cliente,num_parcialidad,id_cliente,"+;
                  "metodo_pago FROM facturas_historico WHERE "+;
                  "folio_factura='"+AllTrim(oSender:value)+"'"
      oSQLPagos:= AppData:oMySQLMain:Query(cSQLQuery)
      oSQLPagos:nCursorLocation:= adUseClient
      oSQLPagos:nCursorType:= adOpenDynamic
      oSQLPagos:nLockType:= adLockOptimistic
      oSQLPagos:Open()
      IF oSQLPagos:RecCount()=0
         MsgStop("NO EXISTE EL FOLIO, POR FAVOR VERIFIQUE"+CRLF+cSQLQuery, "CFDI 4.0")
         RETURN .F.
      ENDIF
      ::oNE_ClaveClientePagos:Value:= oSQLPagos:id_cliente
      ::oNE_UUID_Pagos:Value:= oSQLPagos:uuid
      ::oED_RfcPagos:Value:= oSQLPagos:rfc_cliente
      IF oSQLPagos:num_parcialidad!=NIL
         IF oSQLPagos:num_parcialidad>0
            ::oED_Parcialidad_Pagos:Value:= oSQLPagos:num_parcialidad
         ENDIF
      ENDIF
      ::oED_SaldoAnt_Pagos:Value:= oSQLPagos:total_saldos
      ::oED_SaldoIns_Pagos:Value:= 0.00
      ::oED_ImportePagado:Value:= oSQLPagos:total
      IF ::oED_PorCienIvaPagos:Value > 0
         nPorCiento:= 1 + ( ::oED_PorCienIvaPagos:Value / 100 )
         nSubTotal:= ::oED_ImportePagado:Value / nPorCiento
         nIVA:= ::oED_ImportePagado:Value - nSubTotal
         ::oED_SubTotalPago:Value:= nSubTotal
         ::oED_IvaPago:Value:= nIVA
      ENDIF
      oSQLPagos:End()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkDRClick( oSender ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,cValor

   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+::oED_FormaDePagoPagos:value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF cValor==NIL
     MsgStop("No existe la forma de pago en el catalog del SAT" )
     ::oED_FormaDePagoPagos:SetFocus(.T.)
     RETURN .F.
   ENDIF
   IF Empty( ::oED_FechaDePagoPagos:Value )
      MsgStop("No puede dejar vacío la fecha del pago" )
      ::oED_FechaDePagoPagos:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF ::oSQLDoctosDR:lOnAppend()
      ::oSQLDoctosDR:id_empresa:= AppData:cIDCompany
      ::oSQLDoctosDR:folio_factura:= ::oNE_FolioFacturaPagos:Value
      ::oSQLDoctosDR:folio_interno:= ::oED_FolioInternoPagos:Value
      ::oSQLDoctosDR:fecha_factura:= ::oED_FechaCfdiPagos:Value
      ::oSQLDoctosDR:fecha_pago:= ::oED_FechaDePagoPagos:Value
      ::oSQLDoctosDR:forma_pago:= ::oED_FormaDePagoPagos:Value
      ::oSQLDoctosDR:uuid:= ::oNE_UUID_Pagos:Value
      ::oSQLDoctosDR:moneda_pago:= ::oED_MonedaDR:Value
      ::oSQLDoctosDR:tipo_cambio_pago:= 1.00
      ::oSQLDoctosDR:num_parcialidad:= 1
      ::oSQLDoctosDR:importe_pago:= ::oED_ImportePagado:Value
      ::oSQLDoctosDR:saldo_anterior:= ::oED_SaldoAnt_Pagos:Value
      ::oSQLDoctosDR:saldo_insoluto:= ::oED_SaldoIns_Pagos:Value
      ::oSQLDoctosDR:subtotal_pago:= ::oED_SubTotalPago:Value
      ::oSQLDoctosDR:iva_pago:= ::oED_IvaPago:Value
      ::oSQLDoctosDR:Update()
   ENDIF
   ::oED_MontoDelPago:Value:= ::oED_MontoDelPago:Value + ::oSQLDoctosDR:importe_pago
   ::oED_Parcialidad_Pagos:Value:= 1
   ::oED_SaldoAnt_Pagos:Value:= 0.00
   ::oED_SaldoIns_Pagos:Value:= 0.00
   ::oED_ImportePagado:Value:= 0.00

   ::oED_FolioInternoPagos:lEnabled:= .F.
   ::oED_Parcialidad_Pagos:lEnabled:= .F.
   ::oED_ImportePagado:lEnabled:= .F.
   ::oED_SaldoAnt_Pagos:lEnabled:= .F.
   ::oED_SaldoIns_Pagos:lEnabled:= .F.
   ::oCbxMetodoPagoDR:lEnabled:= .F.

   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnUndoDRClick( oSender ) CLASS TFormSiaCreditos

   ::oED_FolioInternoPagos:lEnabled:= .F.
   ::oED_Parcialidad_Pagos:lEnabled:= .F.
   ::oED_ImportePagado:lEnabled:= .F.
   ::oED_SaldoAnt_Pagos:lEnabled:= .F.
   ::oED_SaldoIns_Pagos:lEnabled:= .F.
   ::oCbxMetodoPagoDR:lEnabled:= .F.

   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_SubTotalPagoExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
   LOCAL nImporte,nIVA

   IF ::oCbxTipoIvaPartida:nIndex == 1
      nIVA:=  1 + ( ::oED_PorCienIvaPagos:Value / 100 )
      nImporte:= oSender:Value / nIVA
      ::oED_IvaPago:Value:= oSender - nImporte
      ::oED_ImportePagado:Value:= oSender + ::oED_IvaPago:Value
   ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
      nIVA:=  oSender:Value * ( ::oED_PorCienIvaPagos:Value / 100 )
      nImporte:= oSender:Value + nIVA
      ::oED_IvaPago:Value:= nIVA
      ::oED_ImportePagado:Value:= oSender + ::oED_IvaPago:Value
   ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
      ::oED_ImportePagado:Value:= oSender
      ::oED_IvaPago:Value:= 0
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnCambiarFechaClick( oSender ) CLASS TFormSiaCreditos
   LOCAL cSQLQuery, aClientes

   oSender:lPushed := !oSender:lPushed
   IF oSender:lPushed
      ::oED_FechaFactura:lEnabled:= .T.
      ::oED_FechaFactura:SetFocus()
   ELSE
      ::oED_FechaFactura:lEnabled:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnCheckBoxClick( oSender ) CLASS TFormSiaCreditos
   LOCAL cSQLQuery, aClientes

   oSender:lPushed := !oSender:lPushed
   IF oSender:lPushed
      ::oED_RFC:Value := "XAXX010101000"
      ::oED_RFC:Refresh()
      WITH OBJECT ::oCbxTipoComprobante
          :Value:= "I"
      END WITH
      cSQLQuery := "SELECT id_cliente FROM cat_clientes WHERE "+;
                   "nif='" + AllTrim(::oED_RFC:value) + "'"
      ::oNE_ClaveCliente:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery )
      IF ::oNE_ClaveCliente:Value==NIL
         ::oNE_ClaveCliente:Value:= ""
      ENDIF
   ELSE
      ::oED_RFC:Value:= Space( 20 )
      ::oBtnImportarVenta:lEnabled := .F.
   ENDIF
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------

METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_formaspago ORDER BY id_formaspago"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:=  "FORMAS_PAGO"
  oCata:cText:= "Catálogo Formas de Pagos"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_formaspago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_pago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_FormaDePago:Value:= oCata:cID_Codigo
     ::oNE_FormaDePago:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
  LOCAL cValor,cSQLQuery

  IF ( oNextCtl == ::oCbxTipoComprobante  ) .OR. ;
     ( oNextCtl == ::oED_FechaFactura    ) .OR. ;
     ( oNextCtl == ::oED_RFC ) .OR. ;
     ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
     ( oNextCtl == ::oED_TipoDeImpuesto )
     IF Empty(AllTrim( oSender:value ))
        RETURN .F.
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+oSender:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cValor==NIL
     MsgStop("No existe la forma de pago en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_FormaDePago:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_MetodoDePagoBtnClick( oSender, Value ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oCata,oSQLTabla,nn,aMetodos

   aMetodos:= { "PUE Pago en una sola exhibición", ;
                "PIP Pago inicial y parcialidades", ;
                "PPD Pago en parcialidades o diferido"}

   WITH OBJECT oSQLTabla:= TMemDataSet():New( Self )
       :lAbortOnErrors:= .F.
       :lDisplayErrors:= .T.
       :lReadOnly:= .F.
       :Create()
       WITH OBJECT :AddField( "id_metodopago" )
            :cType:= "C"
            :nLen := 3
       END WITH
       WITH OBJECT :AddField( "nombre_metodopago" )
            :cType:= "C"
            :nLen := 30
       END WITH
       :Open()
       FOR nn:= 1 TO 3
          :AddNew()
          :id_metodopago:= Left( aMetodos[nn], 3 )
          :nombre_metodopago:= SubStr( aMetodos[nn], 5 )
          :Update()
       NEXT
       :GoTop()
   END WITH

  oCata:= TFormHelpTablas():New( Self )
  oCata:cTableName:=  "METODO_PAGO"
  oCata:cText:= "Catálogo de Método de Pago"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_metodopago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_metodopago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla:Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_MetodoDePago:Value:= oCata:cID_Codigo
     ::oNE_MetodoDePago:Value:= oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_MetodoDePagoExit( oSender, oNextCtl ) CLASS TFormSiaCreditos

  IF ( oNextCtl == ::oCbxTipoComprobante  ) .OR. ;
     ( oNextCtl == ::oED_FechaFactura    ) .OR. ;
     ( oNextCtl == ::oED_RFC ) .OR. ;
     ( oNextCtl == ::oED_FormaDePago ) .OR. ;
     ( oNextCtl == ::oED_TipoDeImpuesto )
     IF Empty(AllTrim( oSender:value ))
        RETURN .F.
     ENDIF
  ENDIF
  IF oSender:value=="PUE"
     ::oNE_MetodoDePago:Value:= "Pago en una sola exhibición"
  ELSEIF oSender:value=="PIP"
     ::oNE_MetodoDePago:Value:= "Pago inicial y parcialidades"
     ::oED_FormaDePago:Value:= "99"
  ELSEIF oSender:value=="PPD"
     ::oNE_MetodoDePago:Value:= "Pago en parcialidades o diferido"
     ::oED_FormaDePago:Value:= "99"
  ELSE
     MsgStop("No existe el metódo de pago en el catalog del SAT" )
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_TipoDeImpuestoBtnClick( oSender, Value ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oCata,oSQLTabla,nn,aMetodos

   aMetodos:= { "001 ISR", "002 IVA", "003 IEPS" }

   WITH OBJECT oSQLTabla:= TMemDataSet():New( Self )
       :lAbortOnErrors:= .F.
       :lDisplayErrors:= .T.
       :lReadOnly:= .F.
       :Create()
       WITH OBJECT :AddField( "id_impuesto" )
            :cType:= "C"
            :nLen := 3
       END WITH
       WITH OBJECT :AddField( "nombre_impuesto" )
            :cType:= "C"
            :nLen := 30
       END WITH
       :Open()
       FOR nn:= 1 TO 3
          :AddNew()
          :id_impuesto:= Left( aMetodos[nn], 3 )
          :nombre_impuesto:= SubStr( aMetodos[nn], 5 )
          :Update()
       NEXT
       :GoTop()
   END WITH

  oCata:= TFormHelpTablas():New( Self )
  oCata:cTableName:=  "TIPOS_IVA"
  oCata:cText:= "Catálogo Tipos de Impuestos"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_impuesto"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 150
            :oDataField := "nombre_impuesto"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla:Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_TipoDeImpuesto:Value:= oCata:cID_Codigo
     ::oNE_TipoDeImpuesto:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl ) CLASS TFormSiaCreditos

  IF ( oNextCtl == ::oCbxTipoComprobante  ) .OR. ;
     ( oNextCtl == ::oED_FechaFactura    ) .OR. ;
     ( oNextCtl == ::oED_RFC ) .OR. ;
     ( oNextCtl == ::oED_FormaDePago ) .OR. ;
     ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
     ( oNextCtl == ::oED_TipoDeImpuesto )
     IF Empty(AllTrim( oSender:value ))
        RETURN .F.
     ENDIF
  ENDIF
  IF oSender:value=="001"
     ::oNE_TipoDeImpuesto:Value:= "ISR"
  ELSEIF oSender:value=="002"
     ::oNE_TipoDeImpuesto:Value:= "IVA"
  ELSEIF oSender:value=="003"
     ::oNE_TipoDeImpuesto:Value:= "IEPS"
  ELSE
     MsgStop("No existe el tipo de impuresto en el catalog del SAT" )
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIPagosBtnClick( oSender, Value ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_usocfdi_sat ORDER BY id_usocfdi"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:= "USO_CFDI"
  oCata:cText:= "Catálogo Usos de CFDI"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_usocfdi"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_usocfdi"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_UsoCFDIPagos:Value:= oCata:cID_Codigo
     ::oNE_NombreUsoPagos:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenPagosBtnClick( oSender, Value ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_regimenfiscal ORDER BY id_regimen"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:= "REGIMEN_FISCAL"
  oCata:cText:= "Catálogo Régimen Fiscal"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_regimen"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_regimen"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_RegimenPagos:Value:= oCata:cID_Codigo
     ::oNE_NombreRegimenPagos:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwUUIDChange( oSender, lBookMarkChanged ) CLASS TFormSiaCreditos

  IF lBookMarkChanged .OR. ::oBrwUUID:nLen==1
     IF ::oBrwUUID:nLen > 0
        ::oED_FolioInternoPagos:Value:= ::oSQLDoctosDR:folio_interno
        ::oED_TipoCambioPagos:Value:= ::oSQLDoctosDR:tipo_cambio_pago
        ::oED_MonedaDR:Value:= ::oSQLDoctosDR:moneda_pago
        ::oNE_UUID_Pagos:Value:= ::oSQLDoctosDR:uuid
        ::oCbxMetodoPagoDR:Value:= ::oSQLDoctosDR:metodo_pago
        ::oED_Parcialidad_Pagos:Value:= ::oSQLDoctosDR:num_parcialidad
        ::oED_SubTotalPago:Value:= ::oSQLDoctosDR:subtotal_pago
        ::oED_IvaPago:Value:= ::oSQLDoctosDR:iva_pago
        ::oED_ImportePagado:Value:= ::oSQLDoctosDR:importe_pago
        ::oED_SaldoAnt_Pagos:Value:= ::oSQLDoctosDR:saldo_anterior
        ::oED_SaldoIns_Pagos:Value:= ::oSQLDoctosDR:saldo_insoluto
        ::oCbxMetodoPagoDR:Value:= ::oSQLDoctosDR:metodo_pago
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_SaldoIns_PagosExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
  ::oBtnOkDR:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oSQLUsoCFDI

  IF ( oNextCtl == ::oCbxComprobante_Pagos  ) .OR. ;
     ( oNextCtl == ::oED_FechaCfdiPagos    ) .OR. ;
     ( oNextCtl == ::oED_RfcPagos ) .OR. ;
     ( oNextCtl == ::oED_PorCienIvaPagos )
     IF Empty(AllTrim( oSender:value ))
        RETURN .F.
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='"+oSender:value+"'"
  oSQLUsoCFDI:= AppData:oMySQLMain:Query( cSQLQuery)
  oSQLUsoCFDI:nCursorLocation:= adUseClient
  oSQLUsoCFDI:nCursorType:= adOpenDynamic
  oSQLUsoCFDI:nLockType:= adLockOptimistic
  oSQLUsoCFDI:Open()
  IF oSQLUsoCFDI:reccount() = 0
     MsgStop("No existe el USO de CFDI en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_NombreUsoPagos:Value:= oSQLUsoCFDI:nombre_usocfdi

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenPagosExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,cRegimen

  IF ( oNextCtl == ::oCbxComprobante_Pagos  ) .OR. ;
     ( oNextCtl == ::oED_FechaCfdiPagos    ) .OR. ;
     ( oNextCtl == ::oED_RfcPagos ) .OR. ;
     ( oNextCtl == ::oED_UsoCFDIPagos )
     IF Empty(AllTrim( oSender:value ))
        RETURN .F.
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='"+oSender:value+"'"
  cRegimen:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cRegimen==NIL
     MsgStop("No existe el REGIMEN en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_NombreRegimenPagos:Value:= cRegimen

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RfcPagosExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  aClientes:= {}
  IF ( oNextCtl == ::oED_UsoCFDIPagos ) .OR. ;
     ( oNextCtl == ::oED_RegimenPagos ) .OR. ;
     ( oNextCtl == ::oED_PorCienIvaPagos )
     IF Empty(AllTrim( oSender:value ))
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
     ENDIF
     ::oNE_ClaveClientePagos:Value:= ""
     ::oNoEdit9:Value:= ""
     ::oNoEdit10:Value:= ""
     ::oNoEdit11:Value:= ""
     ::oNoEdit12:Value:= ""
     ::oNoEdit13:Value:= ""
     ::oNoEdit14:Value:= ""
     ::oNoEdit15:Value:= ""
     ::oNoEdit16:Value:= ""
     ::oNoEdit17:Value:= ""
     nLenRFC:= Len( AllTrim(oSender:value) )
     cRFC   := AllTrim(oSender:value )
     DO CASE
       CASE nLenRFC == 13
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 5
                    IF !HB_IsChar( cChar )
                        MsgStop( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        oSender:SetFocus()
                        ::lRfcOk:= .F.
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 7, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                MsgStop( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 7, 2 ) )
                oSender:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 9, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                MsgStop( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 9, 2 ) )
                oSender:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
       CASE nLenRFC == 12
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 4
                    IF !HB_IsChar( cChar )
                        MsgStop( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        oSender:SetFocus()
                        ::lRfcOk:= .F.
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 6, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                MsgStop( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 6, 2 ) )
                oSender:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 8, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                MsgStop( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 8, 2 ) )
                oSender:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
       OTHER              // Betuel22082017
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RfcPagos:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RfcPagos:Value)
                ENDIF
                :lClienteSIA:= .T.
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveClientePagos:Value :=  :cID_Cliente
                   //::oNE_PrecioCliente:Value:= :cPrecioVenta
                ENDIF
           END WITH
           oSender:SetFocus()
           ::lRfcOk:= .F.
           RETURN .F.
     ENDCASE
     cSQLQuery:= "SELECT * FROM cat_clientes " + ;
                 "WHERE nif='" + AllTrim(oSender:value) + "'"
     WITH OBJECT ::oSQLClientes
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= cSQLQuery
        :Close()
        :lOpen := .T.
     END WITH
     IF ::oSQLClientes:RecCount()==0
        WITH OBJECT TFormHelpClientes():New(Self)
             IF !Empty( AllTrim(::oED_RfcPagos:Value) )
                :oEditBuscar:Value:= AllTrim(::oED_RfcPagos:Value)
             ENDIF
             // :oFolderPage1:lEnabled:= .F.
             :oFolderClientes:nIndex:= 2
             :oFolderPage1:Hide()
             :lClienteSIA:= .T.
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::cID_Cliente := :cID_Cliente
                ::oNE_ClaveClientePagos:Value:=  :cID_Cliente
                IF Empty(::oED_RegimenPagos:Value)
                   ::oED_RegimenPagos:Value:= :cID_Regimen
                ENDIF
                ::oNE_ClaveClientePagos:Refresh()
                IF ::oNE_ClaveClientePagos:Value==NIL
                   MsgStop("EL CLIENTE NO SE ENCUENTRA REGISTRADO!","Oregano-CFDI")
                   RETURN .F.
                ENDIF
                cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                            "nif='"  + oSender:value + "' AND "+;
                            "id_cliente='" + AllTrim(::oNE_ClaveClientePagos:Value ) + "'"
                WITH OBJECT ::oSQLClientes
                   :oDataSource:= AppData:oMySQLMain
                   :cSelect:= cSQLQuery
                   :Close()
                   :lOpen := .T.
                END WITH
                ::lRfcOk:= .T.
                oSender:lFocused:= .F.
                oSender:Refresh()
                IF ::oSQLClientes:RecCount()>0
                    ::oNE_ClaveClientePagos:Value:= ::oSQLClientes:id_cliente
                    ::oNoEdit9:Value:= ::oSQLClientes:nombre_cliente
                    ::oNoEdit10:Value:= ::oSQLClientes:domicilio
                    ::oNoEdit11:Value:= ::oSQLClientes:colonia
                    ::oNoEdit12:Value:= ::oSQLClientes:cod_postal
                    ::oNoEdit13:Value:= ::oSQLClientes:localidad
                    ::oNoEdit14:Value:= ::oSQLClientes:municipio
                    ::oNoEdit15:Value:= ::oSQLClientes:ciudad
                    ::oNoEdit16:Value:= ::oSQLClientes:estado
                    ::oNoEdit17:Value:= ::oSQLClientes:pais
                    IF Empty(::oED_RegimenPagos:Value)
                       ::oED_RegimenPagos:Value:= :cID_Regimen
                    ENDIF
                    // ::oED_UsoCFDIPagos:Value:= ""
                    // ::oED_RegimenPagos:value:= ""
                    IF ::oSQLClientes:regimen_fiscal!=NIL .OR. !Empty(::oSQLClientes:regimen_fiscal)
                       ::oED_RegimenPagos:value:= ::oSQLClientes:regimen_fiscal
                    ENDIF
                    IF ::oSQLClientes:regimen_fiscal!=NIL .OR. !Empty(::oSQLClientes:regimen_fiscal)
                       ::oED_RegimenPagos:value:= ::oSQLClientes:regimen_fiscal
                       cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                                   "id_regimen='"+::oSQLClientes:regimen_fiscal+"'"
                       ::oNE_RegimenReceptor:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                    ENDIF
                ENDIF
                RETURN .T.
             ENDIF
          END WITH
     ELSE
        IF ::oSQLClientes:RecCount()==1
           oSender:SetFocus()
           ::lRfcOk:= .T.
           oSender:lFocused:= .F.
           oSender:Refresh()
           ::oNE_ClaveClientePagos:Value:= ::oSQLClientes:id_cliente
           ::oNoEdit9:Value:= ::oSQLClientes:nombre_cliente
           ::oNoEdit10:Value:= ::oSQLClientes:domicilio
           ::oNoEdit11:Value:= ::oSQLClientes:colonia
           ::oNoEdit12:Value:= ::oSQLClientes:cod_postal
           ::oNoEdit13:Value:= ::oSQLClientes:localidad
           ::oNoEdit14:Value:= ::oSQLClientes:municipio
           ::oNoEdit15:Value:= ::oSQLClientes:ciudad
           ::oNoEdit16:Value:= ::oSQLClientes:estado
           ::oNoEdit17:Value:= ::oSQLClientes:pais
           // ::oED_UsoCFDIPagos:Value:= ""
           // ::oED_RegimenPagos:value:= ""
           IF ::oSQLClientes:regimen_fiscal!=NIL .OR. !Empty(::oSQLClientes:regimen_fiscal)
              ::oED_RegimenPagos:value:= ::oSQLClientes:regimen_fiscal
              cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                          "id_regimen='"+::oSQLClientes:regimen_fiscal+"'"
              ::oNE_RegimenReceptor:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
           ENDIF
           RETURN .T.
        ELSE
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RfcPagos:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RfcPagos:Value)
                ENDIF
                // :oFolderPage1:lEnabled:= .F.
                :oFolderClientes:nIndex:= 2
                :oFolderPage1:Hide()
                :lClienteSIA:= .T.
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveClientePagos:Value:= :cID_Cliente
                   IF !Empty(::oED_RegimenPagos:Value)
                      ::oED_RegimenPagos:Value:= :cID_Regimen
                   ENDIF
                   ::oNE_ClaveClientePagos:Refresh()
                   cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                               "nif='"  + oSender:value + "' AND "+;
                               "id_cliente='" + AllTrim(::oNE_ClaveClientePagos:Value ) + "'"
                   WITH OBJECT ::oSQLClientes
                      :oDataSource:= AppData:oMySQLMain
                      :cSelect:= cSQLQuery
                      :Close()
                      :lOpen := .T.
                   END WITH
                   ::lRfcOk:= .T.
                   oSender:lFocused:= .F.
                   oSender:Refresh()
                   IF ::oSQLClientes:RecCount()>0
                       ::oNE_ClaveClientePagos:Value:= ::oSQLClientes:id_cliente
                       ::oNoEdit9:Value:= ::oSQLClientes:nombre_cliente
                       ::oNoEdit10:Value:= ::oSQLClientes:domicilio
                       ::oNoEdit11:Value:= ::oSQLClientes:colonia
                       ::oNoEdit12:Value:= ::oSQLClientes:cod_postal
                       ::oNoEdit13:Value:= ::oSQLClientes:localidad
                       ::oNoEdit14:Value:= ::oSQLClientes:municipio
                       ::oNoEdit15:Value:= ::oSQLClientes:ciudad
                       ::oNoEdit16:Value:= ::oSQLClientes:estado
                       ::oNoEdit17:Value:= ::oSQLClientes:pais
                       IF ::oSQLClientes:regimen_fiscal!=NIL .OR. !Empty(::oSQLClientes:regimen_fiscal)
                          ::oED_RegimenPagos:value:= ::oSQLClientes:regimen_fiscal
                          cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                                      "id_regimen='"+::oSQLClientes:regimen_fiscal+"'"
                          ::oNE_RegimenReceptor:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                       ENDIF
                   ENDIF
                   ::oNE_ClaveClientePagos:Value:= ::oSQLClientes:id_cliente
                   RETURN .T.
                ENDIF
            END WITH
            ::lRfcOk:= .F.
            RETURN .F.
        ENDIF //
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
      ENDIF
  ENDIF
  ::oNE_ClaveClientePagos:Value:= ::oSQLClientes:id_cliente

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_FolioInternoPagosBtnClick( oSender, Value ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,aFacturas,nIndex

  cSQLQuery:= "SELECT folio_factura,fecha_factura,sumatoria,iva,total,uuid FROM facturas_historico WHERE "+;
              "rfc_cliente='"+::oED_RfcPagos:Value+"' AND "+;
              "estatus='P' AND "+ ;
              "(metodo_pago='PIP' OR metodo_pago='PPD') ORDER BY fecha_factura,folio_factura"
  aFacturas:= AppData:oMySQLMain:QueryArray( cSQLQuery)
  IF Len( aFacturas ) > 0
     WITH OBJECT TFormFacturasPagos():New(Self)
          :oBrwFacturasParaPagos:aArrayData:= aFacturas
          :oLB_Cliente:cText:= "<" + ::oED_RFC:Value + "> " + ::oNoEdit9:Value
          IF :nModalResult == mrOK
             nIndex:= :oBrwFacturasParaPagos:nArrayAt
             ::oED_FolioInternoPagos:Value:= :oBrwFacturasParaPagos:aArrayData[nIndex,1]
          ENDIF
     END WITH
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFilterFacturasClick( oSender ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery

  WITH OBJECT TFormBuscarCliente():New(self)
       :oED_Clave:Value:= Space(20)
       :oED_NombreCliente:value:= Space(5)
       :RequestState()
       :ShowModal()
       IF :nModalResult == mrOK
          cSQLQuery:=""
          IF !EMPTY( ALLTRIM( :oED_Clave:value ) )
             cSQLQuery+= "SELECT * FROM facturas_historico WHERE "+;
                         "rfc_cliente='"+ ALLTRIM( :oED_Clave:Value )  + "' "+;
                         "ORDER BY fecha_factura,folio_factura"
          ENDIF
          IF !EMPTY( ALLTRIM( :oED_NombreCliente:value ) )
             IF LEN( cSQLQuery ) > 0
                cSQLQuery+= " AND nom_cliente LIKE '%" + ALLTRIM(:oED_NombreCliente:value) + "%'"
             ELSE
                cSQLQuery+= "SELECT * FROM facturas_historico WHERE nom_cliente "+;
                            "LIKE '%" + ALLTRIM(:oED_NombreCliente:value) + "%' "+;
                            "ORDER BY fecha_factura,folio_factura"
             ENDIF
          ENDIF
          :Close()
          IF Len( cSQLQuery ) > 0
             Wait_On( "EJECUTANDO BUSQUEDA.. POR FAVOR ESPERE" )
             WITH OBJECT ::oSQLHistorico
                  :oDataSource:= AppData:oMySQLMain
                  :cSelect:= cSQLQuery // + " ORDER BY id_item"
                  :Close()
                  :lOpen:= .T.
                  IF !:lOpen
                     Wait_Off()
                     MsgStop( "ERROR: No es posible abrir el catalogo de Clientes", "Error de conexion.." )
                     ::Close()
                     RETURN NIL
                  ENDIF
              END
              Wait_Off()
              ::oDBBrowse2:SetFocus()
          ENDIF
       ELSE
          :RequestState()
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoIvaPagosExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
   LOCAL nIva,nPorCiento,nSubTotal

   IF oSender:nIndex==1
      nPorCiento:= 1 + ( ::oED_PorCienIvaPagos:Value / 100 )
      nSubTotal:= ::oED_ImportePagado:Value / nPorCiento
      nIva:= ::oED_ImportePagado:Value - nSubTotal
      ::oED_SubTotalPago:Value:= nSubTotal
      ::oED_IvaPago:Value:= nIva
   ELSE
      ::oED_SubTotalPago:Value:= ::oED_ImportePagado:Value
      ::oED_IvaPago:Value:= 0
   ENDIF

RETURN Nil


//------------------------------------------------------------------------------
METHOD ED_FormaDePagoPagosBtnClick( oSender, Value ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_formaspago ORDER BY id_formaspago"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:=  "FORMAS_PAGO"
  oCata:cText:= "Catálogo Formas de Pagos"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_formaspago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_pago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_FormaDePagoPagos:Value:= oCata:cID_Codigo
     ::oNE_FormaDePagoPagos:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoPagosExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
  LOCAL cSQLQuery,cValor

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+oSender:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cValor==NIL
     cValor:= ""
  ENDIF
  ::oNE_FormaDePagoPagos:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNotasClick( oSender ) CLASS TFormSiaCreditos
  LOCAL cNotas

  cNotas:= ::oMemo_Notes:Value

  WITH OBJECT TFormNotas():New()
       :oNotas:Value:= IF( !Empty(cNotas) .OR. cNotas!=NIL, cNotas, "" )
       :ShowModal()
       IF :nModalResult == mrOK
          ::oMemo_Notes:Value:= :oNotas:Value
       ENDIF
  END WITH
  ::oMemo_Notes:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormSiaCreditos
  LOCAL cNotas

  cNotas:= ::oMemo_Notes:Value
  WITH OBJECT TFormNotas():New()
       :oNotas:Value:= IF( !Empty(cNotas) .OR. cNotas!=NIL, cNotas, "" )
       :ShowModal()
       IF :nModalResult == mrOK
          ::oMemo_Notes:Value:= :oNotas:Value
       ENDIF
  END WITH
  ::oMemo_Notes:Refresh()

RETURN NIL


//------------------------------------------------------------------------------

METHOD ED_DiasCreditoExit( oSender, oNextCtl ) CLASS TFormSiaCreditos

   IF oSender:value > 0
      ::oNE_FechaPago:Value := ::oED_FechaFactura:Value + oSender:value
   ELSE
      ::oNE_FechaPago:Value := ""
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD BntOtroFolioSIAClick( oSender ) CLASS TFormSiaCreditos

   IF ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Update()
   ENDIF
   IF !::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Edit()
   ENDIF
   ::lAddOther:= .T.
   ::oBV_DatosCaja:lEnabled:= .T.
   ::oBV_VentasOG:lEnabled:= .T.
   ::oBtnImportarVenta:lEnabled := .T.
   ::oCbxCajas:lEnabled:= .T.
   ::oED_FolioVenta:lEnabled:= .T.
   ::oED_FechaVenta:Value:= Date()
   ::oED_FolioVenta:Value:= Space(10)
   ::oED_FolioVenta:Redraw()
   ::oED_FolioVenta:lFocused:= .T.
   ::oED_TotalVentaOG:Value:= 0.00
   ::oED_FolioVenta:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_VendedorBtnClick( oSender, Value ) CLASS TFormSiaCreditos

   WITH OBJECT TFormHlpEmpleados():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_Empleado
          ::oNE_Vendedor:Value:= :cNAME_Empleado
       ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_VendedorExit( oSender, oNextCtl ) CLASS TFormSiaCreditos
   LOCAL cSQLQuery, cNombre

   IF Empty(::oED_UsoCFDI:Value)
      MsgStop( "EL USO DEL CFDI NO DEBE DE QUEDAR VACIO" )
      ::oED_UsoCFDI:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF Empty(::oED_Regimen:Value)
      MsgStop( "EL REGIMEN FISCAL NO DEBE DE QUEDAR VACIO" )
      ::oED_Regimen:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF Empty(::oED_FormaDePago:Value)
      MsgStop( "LA FORMA DE PAGO NO DEBE DE QUEDAR VACIO" )
      ::oED_FormaDePago:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF Empty(::oED_MetodoDePago:Value)
      MsgStop( "EL METODO DE PAGO NO DEBE DE QUEDAR VACIO" )
      ::oED_MetodoDePago:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF Empty(::oED_TipoDeImpuesto:Value)
      MsgStop( "EL TIPO DE IMPUESTO NO DEBE DE QUEDAR VACIO" )
      ::oED_TipoDeImpuesto:SetFocus(.T.)
      RETURN .F.
   ENDIF
   ::oED_FolioVenta:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
