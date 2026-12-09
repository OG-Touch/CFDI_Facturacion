/*
 * Proyecto: SoftAdmin
 * Fichero: AbmFacturas.prg
 * Descripción:
 * Autor:
 * Fecha: 23/11/2009
 * pfcardenasfacturacion@gmail.com
 */
#include "Xailer.ch"
#include "fileio.ch"

#xtranslate redondear(<nVal>,<nDec>) => val(str(<nVal>,20,<nDec>))

STATIC nLenPagos,oSQLDetalleCafe,dFecha_Global,xFolio_Global,cEmpresa_Global

CLASS TFormFacturasOG FROM TForm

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
   COMPONENT oBV_MenuBotones
   COMPONENT oSP_DatosCliente
   COMPONENT oBevel12
   COMPONENT oGB_Aceptar
   COMPONENT oGB_Cancelar
   COMPONENT oBV_Clientes
   COMPONENT oNE_Domicilio
   COMPONENT oArrayBrowse1Column1
   COMPONENT oBrwDetalleColumn3
   COMPONENT oBV_StatusTimbrado
   COMPONENT oLB_StatusTimbrado
   COMPONENT oBevel13
   COMPONENT oLB_Sucursal
   COMPONENT oTimerCount
   COMPONENT oBrwDetalleColumn6
   COMPONENT oSQLiteDS
   COMPONENT oBV_MenuLeft
   COMPONENT oBtnAddItem
   COMPONENT oBtnDelItem
   COMPONENT oBtnDescuento
   COMPONENT oBtnComplementoINE
   COMPONENT oBtnObs
   COMPONENT oMemDSUUID
   COMPONENT oFolderPage3
   COMPONENT oFolderPage4
   COMPONENT oBevel21
   COMPONENT oDBBrowse2Column1
   COMPONENT oDBBrowse2Column2
   COMPONENT oDBBrowse2Column3
   COMPONENT oDBBrowse2Column4
   COMPONENT oBevel45
   COMPONENT oBevel46
   COMPONENT oBevel47
   COMPONENT oBevel49
   COMPONENT oCbxTipoDoctoGlobal
   COMPONENT oCbxFormaPagoGlobal
   COMPONENT oCbxMetodoPagoGlobal
   COMPONENT oCbxTipoIvaGlobal
   COMPONENT oCbxUsoCfdiGlobal
   COMPONENT oBevel50
   COMPONENT oPM_TipoCFDI
   COMPONENT oBV_Items
   COMPONENT oLabel20
   COMPONENT oLabel22
   COMPONENT oLabel23
   COMPONENT oLabel26
   COMPONENT oLabel155
   COMPONENT oLabel154
   COMPONENT oLabel159
   COMPONENT oLabel160
   COMPONENT oLabel161
   COMPONENT oLabel162
   COMPONENT oED_ClaveSAT
   COMPONENT oED_IdItem
   COMPONENT oED_NombreItem
   COMPONENT oED_CantidadItem
   COMPONENT oED_CostoItem
   COMPONENT oED_DesctoItem
   COMPONENT oED_PrecioDescto
   COMPONENT oCbxTipoIvaPartida
   COMPONENT oED_UnidadSat
   COMPONENT oED_Unidad
   COMPONENT oED_PrecioIVA
   COMPONENT oED_ImportePartida
   COMPONENT oBtnOkPartida
   COMPONENT oBtnUndoPartida
   COMPONENT oNE_NombreUnidad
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
   COMPONENT oBtnGrabarFacturaGlobal
   COMPONENT oBtnUndoGlobal
   COMPONENT oBevel57
   COMPONENT oLabel270
   COMPONENT oLabel281
   COMPONENT oLabel271
   COMPONENT oNE_CantidaGlobal
   COMPONENT oNE_UnidadSatGlobal
   COMPONENT oNE_ClaveSATGlobal
   COMPONENT oLabel284
   COMPONENT oED_DescripcionGlobal
   COMPONENT oBrwNotasDeVentaColumn1
   COMPONENT oBrwNotasDeVentaColumn2
   COMPONENT oBrwNotasDeVentaColumn3
   COMPONENT oBrwNotasDeVentaColumn4
   COMPONENT oBrwNotasDeVentaColumn5
   COMPONENT oBrwNotasDeVentaColumn6
   COMPONENT oBrwNotasDeVentaColumn7
   COMPONENT oBrwPropinasColumn1
   COMPONENT oBrwPropinasColumn2
   COMPONENT oBrwPropinasColumn3
   COMPONENT oBrwPropinasColumn4
   COMPONENT oBrwPropinasColumn5
   COMPONENT oBrwPropinasColumn6
   COMPONENT oTimerHoraFactura
   COMPONENT oBrwNotasDeVentaColumn8
   COMPONENT oSQLGenerico
   COMPONENT oFolderPage8
   COMPONENT oDBBrowse2Column5
   COMPONENT oDBBrowse2Column6
   COMPONENT oDBBrowse2Column7
   COMPONENT oDBBrowse2Column8
   COMPONENT oBevel60
   COMPONENT oLabel141
   COMPONENT oCbxEjercicio
   COMPONENT oLabel314
   COMPONENT oCbxMesEjercicio
   COMPONENT oBV_UUIDMain
   COMPONENT oMemo_Correos
   COMPONENT oDBBrowse2
   COMPONENT oSQLHistorico
   COMPONENT oSQLItems
   COMPONENT oFolderGlobal
   COMPONENT oFolderPage5
   COMPONENT oFolderPage7
   COMPONENT oBrwNotasDeVenta
   COMPONENT oBrwNotasDeVentaColumn9
   COMPONENT oBrwPropinas
   COMPONENT oBevel58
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
   COMPONENT oBV_TotalesNotas
   COMPONENT oLabel315
   COMPONENT oNE_ClaveItemGlobal
   COMPONENT oBtnRefresh
   COMPONENT oNE_NoIdentificacion
   COMPONENT oLabel316
   COMPONENT oBrwDetalleMain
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
   COMPONENT oBevel61
   COMPONENT oBtnEditarConcepto
   COMPONENT oBtnSaveConcepto
   COMPONENT oBV_ImgOG
   COMPONENT oLabel319
   COMPONENT oBevel51
   COMPONENT oBevel52
   COMPONENT oLabel286
   COMPONENT oLabel287
   COMPONENT oLabel288
   COMPONENT oLabel294
   COMPONENT oLabel168
   COMPONENT oLabel169
   COMPONENT oLabel323
   COMPONENT oLabel172
   COMPONENT oLabel340
   COMPONENT oNE_HoraFacturaPagos
   COMPONENT oNE_FolioFacturaPagos
   COMPONENT oNE_ClaveClientePagos
   COMPONENT oED_FechaCfdiPagos
   COMPONENT oCbxComprobante_Pagos
   COMPONENT oED_RfcPagos
   COMPONENT oED_FechaPagoPagos
   COMPONENT oCbxFormaPago_Pagos
   COMPONENT oCbxMetodoPago_Pagos
   COMPONENT oED_MontoDelPago
   COMPONENT oED_UsoCFDIPagos
   COMPONENT oBV_ItemPagos
   COMPONENT oBevel62
   COMPONENT oLabel341
   COMPONENT oBtnAddDR
   COMPONENT oBtnDelDR
   COMPONENT oBevel65
   COMPONENT oBrwUUID
   COMPONENT oBrwUUIDColumn1
   COMPONENT oBrwUUIDColumn2
   COMPONENT oBrwUUIDColumn3
   COMPONENT oBrwUUIDColumn4
   COMPONENT oBrwUUIDColumn5
   COMPONENT oBrwUUIDColumn6
   COMPONENT oBrwUUIDColumn7
   COMPONENT oBrwUUIDColumn8
   COMPONENT oBV_OkCancel
   COMPONENT oBtnOkPagos
   COMPONENT oBtnUndoPagos
   COMPONENT oBevel66
   COMPONENT oLabel320
   COMPONENT oLabel342
   COMPONENT oLabel343
   COMPONENT oLabel344
   COMPONENT oLabel324
   COMPONENT oLabel325
   COMPONENT oLabel326
   COMPONENT oLabel339
   COMPONENT oNE_UUID_Pagos
   COMPONENT oED_FolioFacturaPagos
   COMPONENT oED_MonedaDR
   COMPONENT oED_MetodoPagoDR
   COMPONENT oED_Parcialidad_Pagos
   COMPONENT oED_ImportePagado
   COMPONENT oED_SaldoAnt_Pagos
   COMPONENT oED_SaldoIns_Pagos
   COMPONENT oBtnOkDR
   COMPONENT oBtnUndoDR
   COMPONENT oShiftPanel1
   COMPONENT oNE_NombreClientePagos
   COMPONENT oNE_UsoCFDIPagos
   COMPONENT oGB_CamposOpcionales
   COMPONENT oLabel170
   COMPONENT oED_MonedaPagos
   COMPONENT oED_TipoCambioPagos
   COMPONENT oLabel345
   COMPONENT oED_NumOperacionPagos
   COMPONENT oLabel173
   COMPONENT oLabel174
   COMPONENT oED_RFCBancoEmisor
   COMPONENT oED_CuentaOrdenante
   COMPONENT oLabel337
   COMPONENT oED_RFCBancoDestionp
   COMPONENT oLabel338
   COMPONENT oLabel175
   COMPONENT oED_CuentaBancariaReceptor
   COMPONENT oPM_BrowseMain
   COMPONENT oSplitter1
   COMPONENT oED_Concepto
   COMPONENT oCbxDetalleFolios
   COMPONENT oCbxIVA
   COMPONENT oBtnFolioVenta
   COMPONENT oPM_PDF
   COMPONENT oLB_Ads
   COMPONENT oSQLTable
   COMPONENT oRM_Ventas
   COMPONENT oBevel67
   COMPONENT oBevel59
   COMPONENT oLabel350
   COMPONENT oLabel272
   COMPONENT oNE_SubTotalGlobal
   COMPONENT oLabel273
   COMPONENT oNE_IvaGlobal
   COMPONENT oLabel282
   COMPONENT oNE_TotalGlobal
   COMPONENT oLabel349
   COMPONENT oMaskEdit1
   COMPONENT oLabel346
   COMPONENT oNE_NoDeVentas
   COMPONENT oPM_Reportes
   COMPONENT oBevel68
   COMPONENT oBtnOkFacturaGlobal
   COMPONENT oFileOpenDlg
   COMPONENT oMemo1
   COMPONENT oBtnExcel
   COMPONENT oBevel69
   COMPONENT oBtnVerConcepto
   COMPONENT oBtnEditItems
   COMPONENT oMemo_Notas
   COMPONENT oFP_Credito
   COMPONENT oFP_Debito
   COMPONENT oFP_Cash
   COMPONENT aBrwVentasCredito
   COMPONENT oArrayBrowse1Column2
   COMPONENT oArrayBrowse1Column3
   COMPONENT oArrayBrowse1Column4
   COMPONENT oArrayBrowse1Column5
   COMPONENT oArrayBrowse1Column6
   COMPONENT oArrayBrowse1Column7
   COMPONENT oArrayBrowse1Column8
   COMPONENT oArrayBrowse1Column9
   COMPONENT oArrayBrowse1Column10
   COMPONENT aBrwVentasDebito
   COMPONENT oArrayBrowse2Column1
   COMPONENT oArrayBrowse2Column2
   COMPONENT oArrayBrowse2Column3
   COMPONENT oArrayBrowse2Column4
   COMPONENT oArrayBrowse2Column5
   COMPONENT oArrayBrowse2Column6
   COMPONENT oArrayBrowse2Column7
   COMPONENT oArrayBrowse2Column8
   COMPONENT oArrayBrowse2Column9
   COMPONENT oArrayBrowse2Column10
   COMPONENT aBrwVentasEfectivo
   COMPONENT oArrayBrowse3Column1
   COMPONENT oArrayBrowse3Column2
   COMPONENT oArrayBrowse3Column3
   COMPONENT oArrayBrowse3Column4
   COMPONENT oArrayBrowse3Column5
   COMPONENT oArrayBrowse3Column6
   COMPONENT oArrayBrowse3Column7
   COMPONENT oArrayBrowse3Column8
   COMPONENT oArrayBrowse3Column9
   COMPONENT oArrayBrowse3Column10
   COMPONENT oBevel83
   COMPONENT oChkFacturarPorLote
   COMPONENT oSQLMesas
   COMPONENT oBevel84
   COMPONENT oLabel176
   COMPONENT oLabel177
   COMPONENT oLabel184
   COMPONENT oLabel178
   COMPONENT oLabel180
   COMPONENT oLabel179
   COMPONENT oLabel185
   COMPONENT oLabel186
   COMPONENT oLabel347
   COMPONENT oLabel348
   COMPONENT oLabel285
   COMPONENT oBevel85
   COMPONENT oNE_FolioFacturaGlobal
   COMPONENT oBevel86
   COMPONENT oED_FechaFacturaGlobal
   COMPONENT oNE_TimeFacturaGlobal
   COMPONENT oBevel87
   COMPONENT oED_RfcClienteGlobal
   COMPONENT oNE_IDClienteGlobal
   COMPONENT oBevel88
   COMPONENT oED_FechaNotasVenta
   COMPONENT oED_FechaNVFinal
   COMPONENT oChkRelojFacturaGlobal
   COMPONENT oTimerFacturaGlobal
   COMPONENT oBevel89
   COMPONENT oLabel85
   COMPONENT oLabel86
   COMPONENT oLabel87
   COMPONENT oLabel88
   COMPONENT oLabel90
   COMPONENT oBevel90
   COMPONENT oNE_CodeCliente
   COMPONENT oNE_NombreCliente
   COMPONENT oBevel91
   COMPONENT oNE_Colonia
   COMPONENT oNE_CP
   COMPONENT oBevel92
   COMPONENT oNE_Localidad
   COMPONENT oLabel89
   COMPONENT oNE_Municipio
   COMPONENT oBevel93
   COMPONENT oNE_Estado
   COMPONENT oLabel91
   COMPONENT oNE_Pais
   COMPONENT oFolderItemsCaptura
   COMPONENT oFP_ItemsABC
   COMPONENT oFP_FoliosCuenta
   COMPONENT oBevel100
   COMPONENT oBevel101
   COMPONENT oLabel359
   COMPONENT oLabel360
   COMPONENT oBevel102
   COMPONENT oCbxTipoConsumo
   COMPONENT oBtnTipoConsumo
   COMPONENT oBevel103
   COMPONENT oCbxCajas
   COMPONENT oBtnNumeroCaja
   COMPONENT oBevel104
   COMPONENT oBevel105
   COMPONENT oLabel361
   COMPONENT oLabel362
   COMPONENT oBevel98
   COMPONENT oED_FechaVenta
   COMPONENT oBtnFechaNotaVenta
   COMPONENT oBevel99
   COMPONENT oED_FolioVenta
   COMPONENT oED_TotalVentaOG
   COMPONENT oCbxTipoIvaGeneral
   COMPONENT oLabel112
   COMPONENT oBevel106
   COMPONENT oBtnImportarVenta
   COMPONENT oBtnOtroFolio
   COMPONENT oBevel107
   COMPONENT oLabel93
   COMPONENT oLabel94
   COMPONENT oLabel147
   COMPONENT oLabel96
   COMPONENT oLabel98
   COMPONENT oLabel97
   COMPONENT oLabel148
   COMPONENT oLabel149
   COMPONENT oBevel113
   COMPONENT oBevel108
   COMPONENT oNE_FolioFactura
   COMPONENT oNE_ClaveCliente
   COMPONENT oBevel109
   COMPONENT oED_FechaFactura
   COMPONENT oNE_HoraFactura
   COMPONENT oBtnCambiarFecha
   COMPONENT oBevel110
   COMPONENT oCbxTipoComprobante
   COMPONENT oBevel111
   COMPONENT oED_RFC
   COMPONENT oBtnCheckBox
   COMPONENT oBevel112
   COMPONENT oCbxFormaPago
   COMPONENT oBevel114
   COMPONENT oCbxMetodoPago
   COMPONENT oBevel115
   COMPONENT oCbxTipoImpuesto
   COMPONENT oBevel116
   COMPONENT oED_UsoCFDI
   COMPONENT oNE_UsoCFDI
   COMPONENT oBV_Totales
   COMPONENT oLabel76
   COMPONENT oLabel78
   COMPONENT oLabel79
   COMPONENT oBevel117
   COMPONENT oNE_Sumatoria
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_PorCienIVA
   COMPONENT oNE_TotalGeneral
   COMPONENT oBevel118
   COMPONENT oED_FolioInicial
   COMPONENT oED_FolioFinal
   COMPONENT oLabel363
   COMPONENT oBtnVolverImportar
   COMPONENT oBtnBorrarConcepto
   COMPONENT oBrwDetalleColumn1
   COMPONENT oBtnEditarTotales
   COMPONENT oLB_IVA
   COMPONENT oBevel119
   COMPONENT oED_IVA
   COMPONENT oLabel364
   COMPONENT oCbxFiltroEspecial
   COMPONENT oBevel120
   COMPONENT oBevel70
   COMPONENT oLabel131
   COMPONENT oLabel132
   COMPONENT oLabel139
   COMPONENT oLabel150
   COMPONENT oLabel140
   COMPONENT oLabel351
   COMPONENT oLabel352
   COMPONENT oLabel354
   COMPONENT oLabel355
   COMPONENT oLabel356
   COMPONENT oNE_FolioFiscal
   COMPONENT oBevel71
   COMPONENT oNE_FechaEmision
   COMPONENT oNE_FechaTimbrado
   COMPONENT oNE_MetodoPago
   COMPONENT oNE_FormaPago
   COMPONENT oNE_CuentaPagoMain
   COMPONENT oBevel72
   COMPONENT oNE_PorCientoDesctoMain
   COMPONENT oNE_ImporteDesctoMain
   COMPONENT oBevel73
   COMPONENT oNE_SumatoriaMain
   COMPONENT oNE_SubDescuentoMain
   COMPONENT oBevel74
   COMPONENT oNE_PorCientoIvaMain
   COMPONENT oNE_ImporteIvaMain
   COMPONENT oNE_SubTotalIvaMain
   COMPONENT oNE_TotalGeneralMain
   COMPONENT oBevel77
   COMPONENT oBevel78
   COMPONENT oLabel156
   COMPONENT oLabel157
   COMPONENT oLabel158
   COMPONENT oLabel318
   COMPONENT oBevel79
   COMPONENT oNE_DateSale
   COMPONENT oNE_NumberSale
   COMPONENT oNE_TotalSale
   COMPONENT oNE_Facturado
   COMPONENT oLabel164
   COMPONENT oFolderPage9
   COMPONENT oBrwTransferencias

   DATA lAddChg,lClosed,lRfcOk,lEditarFactura,lExisteVenta,lAddItems  INIT .F.
   DATA aNotas,aRemisiones,aCuartos,aCajas,aSales,aCredito,aDebito,aCash,aDatosPorLotes,aTransfers INIT {}
   DATA cID_Cliente,nDevice,aTerminales,nSumaDeIVA,cType_Customer,nCapturaItem,oMemDSPagos

   METHOD GrabarDetalle( aData )
   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD FormShow( oSender )
   METHOD CerrarFacturas( oSender )

   METHOD Editar_Factura( oSender )
   METHOD EditFacturaGlobal( oSender )
   METHOD AddFacturaGlobal( oSender )
   METHOD AddFacturaPagos( oSender )

   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD TabCtrlKeyDown( oSender, nKey, nFlags )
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
   METHOD CalculaTotalGlobal(lRefreshBrowse)
   METHOD ReCalcularIVA( oSender )
   METHOD GB_AceptarClick( oSender )
   METHOD GB_CancelarClick( oSender )
   METHOD NE_TotalVentaExit( oSender, oNextCtl )
   METHOD CrearPDF_CFDI( oSender )
   METHOD VerArchivoXML( oSender )
   METHOD OpenFolderPDF( oSender )
   METHOD OPenFolderXML( oSender )
   METHOD SendEmail( oSender )

   METHOD TimerCountTimer( oSender )
   METHOD SaveSalesDayOG( oSender )
   METHOD ImportarTotalOG( oSender )
   METHOD ImportarVentasOG( oSender )
   METHOD ImportarTotalOGTouch( oSender )
   METHOD ImportarVentasOGTouch( oSender )
   METHOD GrabarConsumoOGTouch( oSender )
   METHOD GrabarFacturaEnOG( oSender )
   METHOD GrabarDetalleOG( oSender )
   METHOD GrabarConsumoOG( oSender )
   METHOD GrabarDetalleTouch(oSender)
   METHOD CbxMetodoPagoExit( oSender, oNextCtl )
   METHOD BtnNewClick( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnNotasItemClick( oSender )
   METHOD BtnComplementoINEClick( oSender )
   METHOD BtnVentasDelDiaClick( oSender )
   METHOD BrwFacturasColumn3GetData( oSender, @Value, @nImage )
   METHOD ED_IdItemExit( oSender, oNextCtl )
   METHOD ED_IdItemKeyDown( oSender, nKey, nFlags )
   METHOD ED_IdItemBtnClick( oSender, Value )
   METHOD ED_CantidadItemExit( oSender, oNextCtl )
   METHOD ED_CostoItemExit( oSender, oNextCtl )
   METHOD ED_DesctoItemExit( oSender, oNextCtl )
   METHOD CbxTipoIvaExit( oSender, oNextCtl )
   METHOD ED_UnidadSatBtnClick( oSender, Value )
   METHOD ED_UnidadSatExit( oSender, oNextCtl )
   METHOD BtnCapturaClick( oSender )
   METHOD BtnCancelCapturaClick( oSender )
   METHOD TimerHoraFacturaTimer( oSender )
   METHOD CbxEjercicioChange( oSender, nIndex, nOldIndex )
   METHOD DBBrowse2Column1GetData( oSender, @Value, @nImage )
   METHOD DBBrowse2Column2GetData( oSender, @Value, @nImage )
   METHOD DBBrowse2Column3GetData( oSender, @Value, @nImage )
   METHOD BtnUndoGlobalClick( oSender )
   METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage )
   METHOD BrwPropinasColumn5GetData( oSender, Value, nImage )
   METHOD BtnGrabarFacturaGlobalClick( oSender )
   METHOD BtnRefreshClick( oSender )
   METHOD CbxMesEjercicioChange( oSender, nIndex, nOldIndex )
   METHOD BrwPropinasColumn4PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit )
   METHOD ReFacturarVenta(oSender)

   METHOD GenerarPDFtoEmail()
   METHOD Generar_PDF()
   METHOD BtnEditarConceptoClick( oSender )
   METHOD BtnSaveConceptoClick( oSender )
   METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags )
   METHOD BrwPropinasKeyDown( oSender, nKey, nFlags )
   METHOD ModImprimirFormato( oSender )
   METHOD ED_RfcPagosBtnClick( oSender, Value )
   METHOD ED_RfcPagosExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIPagosBtnClick( oSender, Value )
   METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl )
   METHOD BtnAddDRClick( oSender )
   METHOD BtnGrabarPagosClick( oSender )
   METHOD ED_FolioFacturaPagosExit( oSender, oNextCtl )
   METHOD BtnOkDRClick( oSender )
   METHOD BtnUndoDRClick( oSender )
   METHOD FilterDatesOG(oSender)
   METHOD BrwNotasDeVentaClick( oSender, nKeys, nCol, nRow )
   METHOD DBBrowse2RClick( oSender, nKeys, nCol, nRow )
   METHOD CopyFolioFactura( oSender )
   METHOD CopyUUID( oSender )
   METHOD CopyRFC( oSender )
   METHOD CrearComplementoPago( oSender )
   METHOD EditarDatosCliente(oSender)

   METHOD AddFactura( oSender )
   METHOD ToolBarItem2Click( oSender )
   METHOD GMailoAuth20( oSender )
   METHOD CbxDetalleFoliosChange( oSender, nIndex, nOldIndex )
   METHOD CbxIVAChange( oSender, nIndex, nOldIndex )
   METHOD BtnFolioVentaClick( oSender )
   METHOD CrearPDFConFolio(oSender)
   METHOD RM_VentasChange( oSender, nIndex, nOldIndex )
   METHOD ToolBarItem18Click( oSender )
   METHOD ReportesDeFacturas(nReporte)
   METHOD BtnExcelClick( oSender )
   METHOD BtnVerConceptoClick( oSender )
   METHOD PrinterCFDI_Rollo()
   METHOD PrinterCFDI_Carta()
   METHOD BrwDetalleColumn4Edit( oSender, Value, lMultiEdit )
   METHOD BrwDetalleColumn4PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwDetalleColumn4Exit( oSender, oGridEdit, oNextCtl )
   METHOD BtnEditItemsClick( oSender )
   METHOD SeguirFacturandoVariosPagos()
   METHOD SeguirFacturandoSaldo()
   METHOD ChkFacturarPorLoteChange( oSender )
   METHOD FolderGlobalChange( oSender, nIndex, nFromTab )
   METHOD CrearFacturasPorLotes(oSender)

   METHOD CrearFacturaGlobal(cFormaDePago)
   METHOD ActualizarTotales()
   METHOD ActualizarSumatorias( oSender )
   METHOD Editar_Factura(oSender)
   METHOD EditarFactura(oSender)
   METHOD CalculaTotalPorLote(oSender)
   METHOD CrearPropinasLotes()
   METHOD ED_FechaNotasVentaExit( oSender, oNextCtl )
   METHOD TimerFacturaGlobal( oSender )
   METHOD ChkRelojFacturaGlobalChange( oSender )
   METHOD DBBrowse2KeyDown( oSender, nKey, nFlags )
   METHOD GrabarTotalVariasCuentas()
   METHOD GrabarTotalUnaCuenta()
   METHOD BtnTipoConsumoClick( oSender )
   METHOD BtnNumeroCajaClick( oSender )
   METHOD BtnFechaNotaVentaClick( oSender )
   METHOD ED_FolioVentaExit( oSender, oNextCtl )
   METHOD ED_TotalVentaOGExit( oSender, oNextCtl )
   METHOD BtnImportarVentaClick( oSender )
   METHOD BtnOtroFolioClick( oSender )
   METHOD BtnCambiarFechaClick( oSender )
   METHOD CbxTipoComprobanteExit( oSender, oNextCtl )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD BtnCheckBoxClick( oSender )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD EditarFechaHora()
   METHOD BtnVolverImportarClick( oSender )
   METHOD BtnBorrarConceptoClick( oSender )
   METHOD BtnEditarTotalesClick( oSender )
   METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex )

ENDCLASS

#include "BrwFacturasGlobal.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturasOG
  LOCAL nTop,nLeft,nWidth,nHeight,nEle,oSQLPagos,cFechaUno,cFechaDos,aFacturas, aFacs
  LOCAL dFecha,dFechaUno,dFechaDos,aMeses,nMes,nMesActual,cMes,cSQLQuery, aYears, nPos
  LOCAL cID_Caja,aCajas,nLenCajas,nn,aMenus,cDataType,aFormasPago,cFieldName
  LOCAL nValor,cTipoSoftware

  ::oParent:oBV_ToolBar:lEnabled:= .F.
  ::oParent:oBV_ToolBar:Hide()

  ::SetBounds( 0, 0, ::oParent:oMdiClient:nWidth, ::oParent:oMdiClient:nHeight )
  ::oLB_Sucursal:cText := Application:oMainForm:oLBExEmpresa:cText

  AppData:oMySQLMain:lAllowProcessMessages := .F.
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
  aYears:= {}
  cSQLQuery:= "SELECT fecha_factura FROM facturas_historico " + ;
               "WHERE id_empresa='" + AppData:cIDCompany + "' ORDER BY fecha_factura,folio_factura"
  aFacturas := AppData:oMySQLMain:QueryArray( cSQLQuery )
  FOR EACH aFacs IN aFacturas
      nPos := AScan( aYears, {|xEle| xEle == Year( aFacs[ 1 ] ) } )
      IF nPos == 0
         AAdd( aYears, Year( aFacs[ 1 ] ) )
         ::oCbxEjercicio:AddItem( Transform( Year( aFacs[ 1 ] ),"9999" ) )
      ENDIF
  NEXT
  nPos:= AScan( aYears, {|xEle| xEle == Year( Date() ) } )
  IF nPos == 0
     AAdd( aYears, Year( Date() ) )
     ::oCbxEjercicio:AddItem( Transform( Year( Date() ),"9999" ) )
  ENDIF
  ::oCbxEjercicio:nIndex:= Len( aYears )
  ::oCbxMesEjercicio:nIndex:= Month( Date() )

   IF Day( Date() ) == 30 .OR. Day( Date() ) == 31
      dFechaUno:= BoM( Date() ) - 3
   ELSE
      dFechaUno:= BoM( Date() )
   ENDIF
   dFechaDos:= EoM( Date() )
   cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
   cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )

   ::oPM_TipoCFDI:aItems[1]:OnClick:= {|| ::AddFactura("Ingreso") }
   ::oPM_TipoCFDI:aItems[3]:OnClick:= {|| ::AddFactura("Cafe") }
   ::oPM_TipoCFDI:aItems[5]:OnClick:= {|| ::AddFactura("Egreso") }
   ::oPM_TipoCFDI:aItems[7]:OnClick:= {|| ::AddFacturaGlobal()  }
   // ::oPM_TipoCFDI:aItems[9]:OnClick:= {|| ::AddFacturaPagos(), }

   ::oPM_BrowseMain:aItems[1]:OnClick:= {|| ::EditarFechaHora() }
   ::oPM_BrowseMain:aItems[3]:OnClick:= {|| ::EditarDatosCliente() }
   ::oPM_BrowseMain:aItems[5]:OnClick:= {|| ::CopyFolioFactura() }
   ::oPM_BrowseMain:aItems[7]:OnClick:= {|| ::CopyUUID() }
   ::oPM_BrowseMain:aItems[9]:OnClick:= {|| ::CopyRFC() }
   ::oPM_BrowseMain:aItems[11]:OnClick:= {|| ::CrearComplementoPago() }
   ::oPM_BrowseMain:aItems[13]:OnClick:= {|| ::EditarNotas() }
   ::oPM_BrowseMain:aItems[15]:OnClick:= {|| ::ActualizarTotales() }

   ::oPM_PDF:aItems[1]:OnClick:= {|| ::CrearPDFConFolio() }

   ::oPM_Reportes:aItems[1]:OnClick:= {|| ::ReportesDeFacturas(1) }
   ::oPM_Reportes:aItems[3]:OnClick:= {|| ::ReportesDeFacturas(2) }
   ::oPM_Reportes:aItems[5]:OnClick:= {|| ::ReportesDeFacturas(3) }

   ::oPM_Reportes:aItems[1]:nImage:= 1
   ::oPM_Reportes:aItems[3]:nImage:= 2
   ::oPM_Reportes:aItems[5]:nImage:= 3

   WITH OBJECT ::oSQLEmpresas
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   WITH OBJECT ::oSQLHistorico
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM facturas_historico WHERE " + ;
                   "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                   "month(fecha_factura)='" + AllTrim(Str(Month( Date() ))) + "' AND " + ;
                   "year(fecha_factura)='" + AllTrim(Str(year( date() ))) + "' "+;
                   "ORDER BY fecha_factura,folio_factura"
        :lOpen := .T.
        IF !:lOpen
           WaitOff()
           MsgStop( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
              :cLastError, ;
              "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
   END WITH
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
         :cLastError, "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   WITH OBJECT ::oSQLDetalleMain
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT FROM facturas_detalle WHERE '0'"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         :Close()
      ENDIF
   END WITH

   cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
               "id_empresa='" + AppData:cIDCompany + "'"
   cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   IF cTipoSoftware=="OT"
       WITH OBJECT ::oSQLItems
          :oDataSource := AppData:oDSOreGTouch
          :cSelect:= "SELECT * FROM productos_carta WHERE '0'"
          :lOpen := .T.
          IF !:lOpen
             WaitOff()
             MsgStop( "ERROR: No es posible abrir el catalogo de Items", "Error de conexion.." )
             ::Close()
             RETURN NIL
          ENDIF
       END WITH
   ENDIF

   ::oSQLHistorico:GoTop()
   ::oTabCtrl:nIndex:= 1
   WITH OBJECT ::oCbxTipoComprobante
        :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                    "(N)-Nómina", "(P)-Pago" }
        :aItemsBound:= { "I", "E", "T", "N", "P" }
        :Value:= "I"
   END WITH
   cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
   aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)
   WITH OBJECT ::oCbxFormaPago
        :aItems:= ArrayCol( aFormasPago, 1, 2 )
        :aItemsBound:= ArrayCol( aFormasPago, 1 )
        :Value:= ::oSQLEmpresas:FORMA_PAGO
   END WITH
   WITH OBJECT ::oCbxMetodoPago
      :aItems     := { "PUE Pago en una sola exhibición", ;
                       "PIP Pago inicial y parcialidades", ;
                       "PPD Pago en parcialidades o diferido"}
      :aItemsBound := { "PUE", "PIP", "PPD" }
      :Value:= "PUE"
   END WITH
   WITH OBJECT ::oCbxTipoImpuesto
        :aItems:= {"001 ISR", "002 IVA", "003 IEPS" }
        :aItemsBound:= {"001", "002", "003" }
        :Value:= "002"
   END WITH
   IF ::oSQLEmpresas:FieldExist("uso_cfdi")
      IF ::oSQLEmpresas:USO_CFDI!=NIL
         IF !Empty(::oSQLEmpresas:USO_CFDI)
            ::oED_UsoCFDI:Value:= ::oSQLEmpresas:USO_CFDI
         ENDIF
      ELSE
         ::oED_UsoCFDI:Value:= "P01"
      ENDIF
   ELSE
      ::oED_UsoCFDI:Value:= "P01"
   ENDIF
   WITH OBJECT ::oCbxTipoConsumo
         :aItems:= { "Consumo de Alimentos", ;
                     "Consumo Detallado", ;
                     "Detallado Sin IVA" }
         :aItemsBound := { "Consumo", "Detallado", "Cafe" }
         :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxTipoIvaGeneral
        :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
   END WITH
   WITH OBJECT ::oCbxTipoIvaPartida
        :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
   END WITH
   nLenPagos:= Len( ::oCbxFormaPago:aItems )
   ::oBrwDetalleMain:oFooter:oFont:= TFont():Create( "Consolas", 10, 1, 580 )

   ::oTabCtrl:nIndex := 1
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .F.
   ::oFolderPage4:lEnabled:= .F.

   ::oFP_Credito:lEnabled:= .F.
   ::oFP_Debito:lEnabled:= .F.
   ::oFP_Cash:lEnabled:= .F.

   ::oFP_Credito:Hide()
   ::oFP_Debito:Hide()
   ::oFP_Cash:Hide()

   ::oChkFacturarPorLote:lEnabled:= .F.
   ::oBtnImportarVenta:lEnabled := .F.
   ::lEditarFactura:= .F.

   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   nMesActual := Month( Date() )
   ::nDevice := 1
   ::oED_FechaFactura:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormFacturasOG

   ::oSQLHistorico:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()

   ::oParent:oBV_ToolBar:lEnabled:= .T.
   ::oParent:oBV_ToolBar:Show()
   ::oParent:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturasOG
   WaitOff()
   ::oDBBrowse2:GoBottom()
   ::oDBBrowse2:SetFocus(.T.)
   ::oTimerCount:lEnabled:= .F.

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasOG

   IF ::oSQLHistorico:tipo_cfdi=="Normal"
      IF ::oSQLHistorico:UUID==NIL .OR. Empty( ::oSQLHistorico:UUID )
         dFecha_Global:= ::oSQLHistorico:fecha_factura
         xFolio_Global:= ::oSQLHistorico:folio_factura
         cEmpresa_Global:= AppData:cIDCompany
         ::EditarFactura()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         ::Generar_PDF()
      ENDIF
   ELSEIF ::oSQLHistorico:tipo_cfdi="Global"
      IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
         dFecha_Global:= ::oSQLHistorico:fecha_factura
         xFolio_Global:= ::oSQLHistorico:folio_factura
         cEmpresa_Global:= AppData:cIDCompany
         ::EditFacturaGlobal()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         ::Generar_PDF()
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFactura(cTipoDeFactura) CLASS TFormFacturasOG
   LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,nIndex,oScr

   ::oTimerCount:Stop()
   WaitOn("Conectando..")
   IF cTipoDeFactura=NIL
      cTipoDeFactura:= "Ingreso"
   ENDIF
   IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
      WaitOff()
      MsgStop( "Limite de folios CFDI Asignados" )
      RETURN .F.
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         :Close()
         RETURN NIL
      ENDIF
   END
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
   ::oFolderItemsCaptura:nIndex:= 2
   ::oBtnFechaNotaVenta:lPushed:= .F.
   ::oBtnTipoConsumo:lPushed:= .F.
   ::oBtnNumeroCaja:lPushed:= .F.
   IF ::oSQLEmpresas:tipo_factura == "OG"
      IF ! ChkConnection( Self )
         WaitOff()
         RETURN .F.
      ENDIF
      ::oED_FechaVenta:lEnabled:= .T.
      aCajas:= {}
      cSQLQuery := "SELECT * FROM terminal"
      IF ! ADSRunSQL( "cajas", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         WaitOff()
         MsgStop( "NO EXISTEN CAJAS DEFINIDAS EN OREGANO-GOURMET.., POR FAVOR VERIFIQUE", "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      DBSelectArea("cajas");DBGoTop()
      DO WHILE !Eof()
         AAdd( aCajas, {cajas->ID,cajas->DESCRIP} )
         cajas->( DBSkip() )
      ENDDO
      WaitOff()
      cajas->( DBCloseArea() )
      IF aCajas!=NIL
         cID_Caja:= "@"
         ::aCajas:= {}
         nLenCajas:= Len( aCajas )
         FOR nn:= 1 TO nLenCajas
             IF cID_Caja != aCajas[nn,1]
                AAdd( ::aCajas, { aCajas[nn,1], aCajas[nn,2] } )
                ::oCbxCajas:AddItem(aCajas[nn,1]+" "+aCajas[nn,2] )
                cID_Caja:= aCajas[nn,1]
             ENDIF
         NEXT nn
         IF Upper(GetComputerName())="PEDIDOSB1-PC"
            ::oCbxCajas:nIndex:= 2
         ELSE
            ::oCbxCajas:nIndex:= 1
         ENDIF
      ENDIF
   ELSE
      // ::oED_FechaVenta:lEnabled:= .F.
      AppData:lExisteOG:= .F.
      WITH OBJECT ::oSQLiteDS
           :cConnect:= "DataBase\Parametros.db"
           :cPassword:= ConexionClave( 1 )
      END WITH
      WITH OBJECT ::oSQLTable
           :oDataSource:= ::oSQLiteDS
           :cSelect:= "SELECT * FROM host WHERE software='OGTOUCH'"
           :Close()
           :lOpen:= .T.
           IF !:lOpen
              ::Close()
              RETURN NIL
           ENDIF
      END WITH
      IF ::oSQLTable:RecCount()>0
         AppData:lExisteOG:= .T.
      ENDIF
      ::oSQLTable:GoTop()
      IF AppData:oDSOreGTouch==NIL
         IF AppData:lExisteOG
            WITH OBJECT AppData:oDSOreGTouch:= TMySQLDataSource():New()
                :cDataBase:= AllTrim(::oSQLTable:DATABASE)
                :cHost    := AllTrim(::oSQLTable:HOST)
                :cUser    := AllTrim(::oSQLTable:USER)
                :cPassword:= AllTrim(::oSQLTable:PASSWORD)
                :nPort     := 3306
                :nTimeOut  := 1000
                :lConnected:= .F.
                :lDisplayErrors:= .T.
                :Create()
            END WITH
            WaitOff()
            IF AppData:oDSOreGTouch:IsError()
                MsgStop( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                         "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                         AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
               RETURN .F.
            ENDIF
            IF ! AppData:oDSOreGTouch:Connect()
               MsgStop( "NO ES POSIBLE LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                        "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                        AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:Connect()-SoftAdmin" )
               RETURN .F.
            ENDIF
            IF !AppData:oDSOreGTouch:Execute( "USE " +AppData:oDSOreGTouch:cDataBase )
               MsgStop( "NO FUE POSIBLE ABRIR LA BASE DE DATOS <OREGANO TOUCH>","OreganoGourmet, Facturación" )
               RETURN .F.
            ENDIF
         ENDIF
      ELSE
         IF ValType(AppData:oDSOreGTouch)!="O"
             IF AppData:lExisteOG
                WITH OBJECT AppData:oDSOreGTouch:= TMySQLDataSource():New()
                    :cDataBase:= AllTrim(::oSQLTable:DATABASE)
                    :cHost    := AllTrim(::oSQLTable:HOST)
                    :cUser    := AllTrim(::oSQLTable:USER)
                    :cPassword:= AllTrim(::oSQLTable:PASSWORD)
                    :nPort     := 3306
                    :nTimeOut  := 1000
                    :lConnected:= .F.
                    :lDisplayErrors:= .T.
                    :Create()
                END WITH
                WaitOff()
                IF AppData:oDSOreGTouch:IsError()
                    MsgStop( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                             "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                             AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
                   RETURN .F.
                ENDIF
                IF ! AppData:oDSOreGTouch:Connect()
                   MsgStop( "NO ES POSIBLE LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                            "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                            AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:Connect()-SoftAdmin" )
                   RETURN .F.
                ENDIF
                IF !AppData:oDSOreGTouch:Execute( "USE " +AppData:oDSOreGTouch:cDataBase )
                   MsgStop( "NO FUE POSIBLE ABRIR LA BASE DE DATOS <OREGANO TOUCH>","OreganoGourmet, Facturación" )
                   RETURN .F.
                ENDIF
             ENDIF
         ENDIF
      ENDIF
      cSQLQuery:= "SELECT id_terminal,area_venta,id_empresa,area_servicio "+;
                  "FROM cat_terminales WHERE area_venta='Caja'"
      aCajas:= AppData:oDSOreGTouch:QueryArray( cSQLQuery )
      WaitOff()
      ::aCajas := {}
      IF aCajas != NIL
         nLenCajas := Len( aCajas )
         nIndex:= 1
         FOR nn := 1 TO nLenCajas
             aCajas[nn,1]:= Upper( aCajas[nn,1] )
             AAdd( ::aCajas, { aCajas[nn,1], aCajas[nn,2], aCajas[nn,3], aCajas[nn,4] } )
             ::oCbxCajas:AddItem( aCajas[nn,1] + " <" + aCajas[nn,3] + ">" )
             IF AllTrim(aCajas[ nn, 1 ])==GetComputerName()
                nIndex:= nn
             ENDIF
         NEXT nn
         ::oCbxCajas:nIndex:= nIndex
      ENDIF
      IF ::oSQLEmpresas:iva > 0
         ::oED_IVA:Value:= ::oSQLEmpresas:iva
      ELSE
         ::oED_IVA:Value:= 16
      ENDIF
      ::oLB_IVA:cText:= AllTrim( Str( ::oSQLEmpresas:iva, 5, 0 ) ) + " % I.V.A."
   ENDIF
   WaitOff()
   ::oTabCtrl:nIndex:= 3
   ::oFolderPage2:lEnabled:= .T.
   ::oFolderPage3:lEnabled:= .F.
   ::oFolderPage4:lEnabled:= .F.
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   ::lEditarFactura := .F.
   ::lAddItems:= .F.
   ::lAddChg := .T.
   ::oToolBar:lEnabled := .F.
   ::oTabCtrl:nIndex := 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.
   ::oFolderPage2:SetFocus()
   ::oBV_Head:lEnabled    := .T.
   ::oBtnAddItem:lEnabled := .T.
   ::oBtnDelItem:lEnabled := .T.
   ::oBtnCheckBox:lPushed := .F.
   ::oFolderPage2:Show()
   ::oED_FolioVenta:Value:= 0
   ::oNE_FolioFactura:Value := ::oSQLEmpresas:fol_facturas + 1
   ::oNE_HoraFactura:Value := Time()

   ::oSQLHistorico:AddNew()
   ::oSQLHistorico:CONDICIONES_PAGO:= "CONTADO"
   ::oSQLHistorico:FECHA_VENTA:= Date()
   ::oSQLHistorico:HORA_FACTURA := Time()
   // ::oED_RFC:Value:= Space(20)
   IF ::oSQLEmpresas:forma_pago != NIL
      WITH OBJECT ::oCbxFormaPago
          :Value:= ::oSQLEmpresas:FORMA_PAGO
      END WITH
   ENDIF
   IF cTipoDeFactura=="Cafe"
      WITH OBJECT ::oCbxTipoComprobante
           :nIndex:= 1
           :lEnabled:= .F.
      END WITH
      WITH OBJECT ::oCbxTipoConsumo
            :nIndex:= 3
      END WITH
      WITH OBJECT ::oCbxTipoIvaGeneral
           :nIndex:= 3
      END WITH
      WITH OBJECT ::oCbxTipoIvaPartida
           :nIndex:= 3
      END WITH
      ::oED_IVA:Value:= 0
   ELSE
      WITH OBJECT ::oCbxTipoComprobante
           IF cTipoDeFactura=="Ingreso"
              :Value:= "I"
           ELSE
              :Value:= "E"
           ENDIF
      END WITH
   ENDIF
   WITH OBJECT ::oCbxMetodoPago
      :Value:= "PUE"
   END WITH
   WITH OBJECT ::oCbxTipoImpuesto
        :Value:= "002"
   END WITH
   IF ::oSQLEmpresas:FieldExist("uso_cfdi")
      IF ::oSQLEmpresas:USO_CFDI!=NIL
         ::oED_UsoCFDI:Value:= ::oSQLEmpresas:USO_CFDI
      ELSE
         ::oED_UsoCFDI:Value:= "P01"
      ENDIF
   ELSE
      ::oED_UsoCFDI:Value:= "P01"
   ENDIF                     // 569495 569426  569460  73746
   cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='"+::oED_UsoCFDI:Value+"'"
   ::oNE_UsoCFDI:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)

   WITH OBJECT ::oCbxTipoIvaGeneral
        :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxTipoIvaPartida
        :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxTipoConsumo
         IF cTipoDeFactura=="Cafe"
            :aItems:= { "Consumo de Alimentos", "Consumo Detallado", "Detallado Sin IVA" }
            :aItemsBound := { "Consumo", "Detallado", "Cafe" }
            :nIndex:= 3
            :lEnabled:= .F.
            ::oBtnNumeroCaja:lEnabled:= .F.
            // :lEnabled:= .F.
         ELSE
            :aItems:= { "Consumo de Alimentos", "Consumo Detallado", "Detallado Sin IVA" }
            :aItemsBound:= { "Consumo", "Detallado", "Cafe"}
            :nIndex:= 1
            // :lEnabled:= .F.
         ENDIF
   END WITH
   IF Screen:nHeight== 768 .AND. Screen:nWidth == 1024 // TOUCH CAJA SELECTO
      ::oSP_DatosCliente:nWidth:=200
      ::oBV_Totales:nWidth:= 300
   ELSEIF Screen:nHeight== 853 .AND. Screen:nWidth == 1280 // CAJA PIPO PC
      ::oSP_DatosCliente:nWidth:=465
      ::oBevel13:nWidth:= 370
      ::oBevel13:Redraw()
   ENDIF
   ::oBrwDetalle:aCols[4]:oGridEdit:oFont:= TFont():Create( "Consolas", 11, 0, 580 )
   ::oBrwDetalle:Redraw()
   ::oGB_Aceptar:Cargo:= "AddRecord"

   ::oED_TotalVentaOG:Value:= 0
   ::oNE_Sumatoria:Value   := 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_TotalGeneral:Value := 0

   ::oED_RFC:Value:= Space(20)
   ::oNE_CodeCliente:Value := ""
   ::oNE_NombreCliente:Value:= ""
   ::oNE_Domicilio:Value := ""
   ::oNE_Colonia:Value := ""
   ::oNE_CP:Value := ""
   ::oNE_Localidad:Value := ""
   ::oNE_Estado:Value := ""
   ::oNE_Pais:Value := ""
   ::oNE_ClaveCliente:Value := ""
   ::oED_FechaFactura:Value := Date()
   ::oED_FechaVenta:Value := Date()
   ::oBtnImportarVenta:lEnabled := .T.
   ::oED_FolioVenta:Cargo:= .F.
   ::nCapturaItem:= 0
   ::oED_IdItem:value:= Space(20)
   ::oED_CantidadItem:Value:= 1
   ::oED_CostoItem:Value:= 0
   ::oED_DesctoItem:Value:= 0
   ::oED_Unidad:Value:= PadR("No Aplica",20)
   ::oED_NombreItem:Value:= ""
   ::oBV_Items:lEnabled:= .F.
   ::oBV_MenuLeft:lEnabled:= .T.
   ::oCbxEjercicio:lEnabled:= .F.
   ::oCbxTipoIvaGeneral:lEnabled:= .F.
   ::oED_FechaFactura:Refresh()
   ::oED_RFC:SetFocus()
   /*
   IF cTipoDeFactura=="Cafe"
      ::oED_RFC:Value:= Space(20)
      // ::oBtnCheckBox:Click()
      // ::oED_RFC:PostMsg(WM_KEYDOWN,VK_RETURN)
   ELSE
      ::oED_RFC:SetFocus()
   ENDIF
   */

RETURN NIL

//------------------------------------------------------------------------------
METHOD Editar_Factura( oSender ) CLASS TFormFacturasOG

   IF ::oSQLHistorico:tipo_cfdi=="Normal"
      IF ::oSQLHistorico:UUID==NIL .OR. Empty( ::oSQLHistorico:UUID )
         ::EditarFactura()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         ::Generar_PDF()
      ENDIF
   ELSEIF ::oSQLHistorico:tipo_cfdi="Global"
      IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
         ::EditFacturaGlobal()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         ::Generar_PDF()
      ENDIF
   ENDIF
   RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormFacturasOG
  LOCAL aDetalle, nSubTotal, nIVA, nTotal, nImporteIVA, lTieneIVA, lMasIVA, nPerIVA
  LOCAL cSQLQuery, aSQLQuery, nLenItems,aCajas,nLenCajas,nIndex,nn,cID_Caja

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
   IF ::oDBBrowse2:nRowSel=0 .OR. ::oSQLHistorico:RecCount()==0
      WaitOff()
      RETURN .F.
   ENDIF
   ::oToolBar:lEnabled := .F.
   IF ::oSQLEmpresas:tipo_factura == "OT"
      cSQLQuery:= "SELECT id_terminal,area_venta,id_empresa FROM cat_terminales " + ;
                  "WHERE area_venta='Caja'"
      aCajas:= AppData:oDSOreGTouch:QueryArray( cSQLQuery )
      IF aCajas != NIL
         ::aCajas := {}
         nLenCajas := Len( aCajas )
         nIndex:= 1
         FOR nn := 1 TO nLenCajas
            AAdd( ::aCajas, { aCajas[ nn, 1 ], aCajas[ nn, 2 ], aCajas[ nn, 3 ] } )
            ::oCbxCajas:AddItem( aCajas[ nn, 1 ] + " <" + aCajas[ nn, 3 ] + ">" )
            IF AllTrim(aCajas[ nn, 1 ])==GetComputerName()
               nIndex:= nn
            ENDIF
         NEXT nn
         ::oCbxCajas:nIndex:= nIndex
      ENDIF
   ELSEIF ::oSQLEmpresas:tipo_factura == "OG"
      aCajas:= {}
      cSQLQuery := "SELECT * FROM terminal"
      IF ! ADSRunSQL( "cajas", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         WaitOff()
         MsgStop( "NO EXISTEN CAJAS DEFINIDAS EN OREGANO-GOURMET.., POR FAVOR VERIFIQUE", "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      DBSelectArea("cajas");DBGoTop()
      DO WHILE !Eof()
         AAdd( aCajas, {cajas->ID,cajas->DESCRIP} )
         cajas->( DBSkip() )
      ENDDO
      WaitOff()
      cajas->( DBCloseArea() )
      IF aCajas!=NIL
         cID_Caja:= "@"
         ::aCajas:= {}
         nLenCajas:= Len( aCajas )
         FOR nn:= 1 TO nLenCajas
             IF cID_Caja != aCajas[nn,1]
                AAdd( ::aCajas, { aCajas[nn,1], aCajas[nn,2] } )
                ::oCbxCajas:AddItem(aCajas[nn,1]+" "+aCajas[nn,2] )
                cID_Caja:= aCajas[nn,1]
             ENDIF
         NEXT nn
         IF Upper(GetComputerName())="PEDIDOSB1-PC"
            ::oCbxCajas:nIndex:= 2
         ELSE
            ::oCbxCajas:nIndex:= 1
         ENDIF
      ENDIF
   ENDIF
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
   WaitOff()
   IF ::oSQLClientes:RecCount()>0
      ::oNE_CodeCliente:Value:= ::oSQLClientes:id_cliente
      ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
      ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
      ::oNE_Colonia:Value:= ::oSQLClientes:colonia
      ::oNE_CP:Value:= ::oSQLClientes:cod_postal
      ::oNE_Localidad:Value:= ::oSQLClientes:localidad
      ::oNE_Estado:Value:= ::oSQLClientes:estado
      ::oNE_Pais:Value:= ::oSQLClientes:pais
   ENDIF
   IF ::oED_IVA:Value > 0
      nIVA := 1 + ( ::oED_IVA:Value / 100 )
   ELSE
      nIVA := 0
   ENDIF
   ::lAddChg := .F.
   ::lEditarFactura:= .T.
   ::oNE_FolioFactura:Value := ::oSQLHistorico:FOLIO_FACTURA
   ::oNE_ClaveCliente:Value := ::oSQLHistorico:ID_CLIENTE
   ::oED_RFC:Value:= ::oSQLHistorico:RFC_CLIENTE
   ::oED_FechaFactura:Value:= ::oSQLHistorico:FECHA_FACTURA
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
                 "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            MsgStop( "ERROR: No es posible abrir archivo de artículos de la facturas", "Error de conexion.." )
            RETURN .F.
         ENDIF
      ENDIF
   END WITH
   ::aCuartos := {}
   ::oTabCtrl:nIndex:= 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.
   ::oFolderPage2:Show()
   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      ::oGB_Aceptar:Cargo:= "EditRecord"
      IF ! ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Edit()
      ENDIF
      IF ::oBrwDetalle:nLen == 0
         ::oED_FolioVenta:lEnabled := .T.
         ::oBtnImportarVenta:lEnabled := .T.
      ENDIF
      // 64858
      ::oBV_Items:lEnabled:= .F.
      // ::oBV_DatosCaja:lEnabled:= .F.
      ::oED_FechaFactura:Value:= ::oSQLHistorico:fecha_factura
      ::oBV_MenuLeft:lEnabled:= .t.
      ::nCapturaItem:=0
      ::lAddItems:= .T.
      ::oBV_Head:lEnabled := .T.
      ::oBtnTipoConsumo:lEnabled:= .T.
      ::oBtnNumeroCaja:lEnabled:= .T.
      //::oCbxTipoConsumo:lEnabled:= .T.
      ::oED_FechaVenta:Value:= ::oSQLHistorico:fecha_venta
      ::oED_RFC:SetFocus()
   ELSE
      ::oGB_Aceptar:Cargo:= ""
      // ::oCbxCajas:lEnabled:= .F.
      ::oBtnImportarVenta:lEnabled:= .F.
      ::oBV_Head:lEnabled := .F.
      ::oBtnAddItem:lEnabled := .T.
      ::oBtnDelItem:lEnabled := .T.
      ::oLB_StatusTimbrado:cText := "Factura Timbrada"
   ENDIF
   ::oCbxEjercicio:lEnabled:= .F.
   // ::oED_FechaVenta:lEnabled:= .F.
   WITH OBJECT ::oSQLDetalle
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                 "FROM facturas_detalle AS detalle " + ;
                 "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                 "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                 "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
   END WITH
   ::CalculaTotal(.F.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaGlobal( oSender ) CLASS TFormFacturasOG
  LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aID_Cliente

  ::oTimerCount:Stop()
  WaitOn("Conectando..")
  IF ::oSQLEmpresas:tipo_factura == "OG"
     WaitOn( "Accesando a las ventas de OREGANO-GOURMET","Conectandose...", "Recuperando_48" )
     IF ! ChkConnection( Self )
        WaitOff()
        // RETURN .F.
     ENDIF
     WaitOff()
  ELSE
     IF AppData:oDSOreGTouch==NIL
        AppData:lExisteOG:= .F.
        WITH OBJECT ::oSQLTable
             :oDataSource:= ::oSQLiteDS
             :cSelect:= "SELECT * FROM host WHERE software='OGTOUCH'"
             :Close()
             :lOpen:= .T.
             IF !:lOpen
                ::Close()
                RETURN NIL
             ENDIF
       END WITH
       ::oSQLTable:GoTop()
       IF ::oSQLTable:RecCount()>0
          AppData:lExisteOG:= .T.
       ENDIF
       IF AppData:lExisteOG
          WITH OBJECT AppData:oDSOreGTouch:= TMySQLDataSource():New()
               :cDataBase:= AllTrim(::oSQLTable:DATABASE)
               :cHost    := AllTrim(::oSQLTable:HOST)
               :cUser    := AllTrim(::oSQLTable:USER)
               :cPassword:= AllTrim(::oSQLTable:PASSWORD)
               :nPort     := 3306
               :nTimeOut  := 1000
               :lConnected:= .F.
               :lDisplayErrors:= .T.
               :Create()
          END
          WaitOff()
          IF AppData:oDSOreGTouch:IsError()
              MsgStop( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                       "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                       AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
             RETURN .F.
          ENDIF
          IF ! AppData:oDSOreGTouch:Connect()
              MsgStop( "NO ES POSIBLE LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                       "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                       AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:Connect()-SoftAdmin" )
             RETURN .F.
          ENDIF
          IF !AppData:oDSOreGTouch:Execute( "USE " +AppData:oDSOreGTouch:cDataBase )
             MsgStop( "NO FUE POSIBLE ABRIR LA BASE DE DATOS <OREGANO TOUCH>","OreganoGourmet, Facturación" )
             RETURN .F.
          ENDIF
       ENDIF
     ENDIF
   ENDIF
   cSQLQuery:= "SELECT id_cliente,nif FROM cat_clientes WHERE nif='XAXX010101000'"
   aID_Cliente:= AppData:oMySQLMain:QueryArray( cSQLQuery )
   WaitOff()
   ::oTabCtrl:nIndex:= 3
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .T.
   ::oFolderPage4:lEnabled:= .F.
   ::oFolderGlobal:nIndex:= 1
   IF Screen:nHeight== 768 .AND. Screen:nWidth == 1024 // TOUCH CAJA SELECTO
      ::oFolderGlobal:nWidth:= 467
   ENDIF
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
   ENDIF
   ::oNE_FolioFacturaGlobal:Value:= ::oSQLEmpresas:fol_facturas + 1
   ::oED_FechaFacturaGlobal:Value:= Date()
   ::oNE_TimeFacturaGlobal:cTime:= Time()
   ::oED_FechaNotasVenta:Value:= Date()
   ::oED_FechaNVFinal:Value:= CToD("  /  /    ")

   ::oSQLHistorico:AddNew()

   WITH OBJECT ::oCbxFormaPagoGlobal
        :aItems := {"01 Efectivo", ;
                    "02 Cheque nominativo", ;
                    "03 Transferencia electrónica de fondos", ;
                    "04 Tarjeta de crédito", ;
                    "05 Monedero electrónico", ;
                    "06 Dinero electrónico", ;
                    "08 Vales de despensa", ;
                    "12 Dación en pago", ;
                    "13 Pago por subrogación", ;
                    "14 Pago por consignación", ;
                    "15 Condonación", ;
                    "17 Compensación", ;
                    "23 Novación", ;
                    "24 Confusión", ;
                    "25 Remisión de deuda", ;
                    "26 Prescripción o caducidad", ;
                    "27 A satisfacción del acreedor", ;
                    "28 Tarjeta de débito", ;
                    "29 Tarjeta de servicios", ;
                    "99 Por definir"}
       :nIndex:= 20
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
        :aItems:= { "P01 Por definir" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen:= .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
         :cLastError, "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   ::oChkFacturarPorLote:lEnabled:= .T.
   ::oChkFacturarPorLote:lChecked:= .F.
   ::oED_FechaFacturaGlobal:Value:= Date()
   ::oED_RfcClienteGlobal:Value:= "XAXX010101000"
   ::oED_RfcClienteGlobal:lEnabled:= .F.
   // ::oNE_IDClienteGlobal:Value:= aID_Cliente[1,1]
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.

   ::oFP_Credito:Hide()
   ::oFP_Debito:Hide()
   ::oFP_Cash:Hide()

   ::oCbxDetalleFolios:nIndex:= 2
   ::oCbxIVA:nIndex:= 1
   ::oCbxDetalleFolios:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditFacturaGlobal( oSender ) CLASS TFormFacturasOG
  LOCAL nn,cSQLQuery,cMES_ANIO,cDirXML,cFileVentas,cFilePropinas,nErrorCode

  ::oTimerCount:Stop()
  WaitOn("Conectando..")
  IF ::oSQLEmpresas:tipo_factura == "OG"
     WaitOn( "Accesando a las ventas de OREGANO-GOURMET","Conectandose...", "Recuperando_48" )
     IF ! ChkConnection( Self )
        WaitOff()
        RETURN .F.
     ENDIF
     WaitOff()
  ELSE
     IF AppData:oDSOreGTouch==NIL
        AppData:lExisteOG:= .F.
        WITH OBJECT ::oSQLTable
             :oDataSource:= ::oSQLiteDS
             :cSelect:= "SELECT * FROM host WHERE software='OGTOUCH'"
             :Close()
             :lOpen:= .T.
             IF !:lOpen
                ::Close()
                RETURN NIL
             ENDIF
       END WITH
       ::oSQLTable:GoTop()
       IF ::oSQLTable:RecCount()>0
          AppData:lExisteOG:= .T.
       ENDIF
       IF AppData:lExisteOG
          WITH OBJECT AppData:oDSOreGTouch:= TMySQLDataSource():New()
               :cDataBase:= AllTrim(::oSQLTable:DATABASE)
               :cHost    := AllTrim(::oSQLTable:HOST)
               :cUser    := AllTrim(::oSQLTable:USER)
               :cPassword:= AllTrim(::oSQLTable:PASSWORD)
               :nPort     := 3306
               :nTimeOut  := 1000
               :lConnected:= .F.
               :lDisplayErrors:= .T.
               :Create()
          END
          WaitOff()
          IF AppData:oDSOreGTouch:IsError()
              MsgStop( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                       "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                       AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
             RETURN .F.
          ENDIF
          IF ! AppData:oDSOreGTouch:Connect()
              MsgStop( "NO ES POSIBLE LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                       "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                       AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:Connect()-SoftAdmin" )
             RETURN .F.
          ENDIF
          IF !AppData:oDSOreGTouch:Execute( "USE " +AppData:oDSOreGTouch:cDataBase )
             MsgStop( "NO FUE POSIBLE ABRIR LA BASE DE DATOS <OREGANO TOUCH>","OreganoGourmet, Facturación" )
             RETURN .F.
          ENDIF
       ENDIF
     ENDIF
   ENDIF

   WaitOff()
   ::oTabCtrl:nIndex:= 3
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .T.
   ::oFolderPage4:lEnabled:= .F.
   ::oFolderGlobal:nIndex:= 1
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
   WITH OBJECT ::oCbxFormaPagoGlobal
        :aItems := {"01 Efectivo", ;
                    "02 Cheque nominativo", ;
                    "03 Transferencia electrónica de fondos", ;
                    "04 Tarjeta de crédito", ;
                    "05 Monedero electrónico", ;
                    "06 Dinero electrónico", ;
                    "08 Vales de despensa", ;
                    "12 Dación en pago", ;
                    "13 Pago por subrogación", ;
                    "14 Pago por consignación", ;
                    "15 Condonación", ;
                    "17 Compensación", ;
                    "23 Novación", ;
                    "24 Confusión", ;
                    "25 Remisión de deuda", ;
                    "26 Prescripción o caducidad", ;
                    "27 A satisfacción del acreedor", ;
                    "28 Tarjeta de débito", ;
                    "29 Tarjeta de servicios", ;
                    "99 Por definir"}
       :nIndex:= 20
   END WITH
   FOR nn:= 1 TO Len(::oCbxFormaPagoGlobal:aItems)
      IF Left(AllTrim(::oSQLHistorico:forma_pago),2)==Left(::oCbxFormaPagoGlobal:aItems[nn],2)
         ::oCbxFormaPagoGlobal:nIndex:= nn
         EXIT
      ENDIF
   NEXT nn
   WITH OBJECT ::oCbxTipoDoctoGlobal
        :aItems:= { "(I)-Ingreso" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxMetodoPagoGlobal
        :aItems     := { "PUE Pago en una sola exhibición" }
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

   cSQLQuery:= "DELETE FROM facturas_detalle WHERE " + ;
               "id_empresa='" + AppData:cIDCompany + "' AND " + ;
               "folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
               "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"

   AppData:oMySQLMain:Execute(cSQLQuery)

   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen:= .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
         :cLastError, "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
                StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMES_ANIO )

   IF ::oSQLHistorico:SERIE!=NIL
      IF !Empty(::oSQLHistorico:SERIE)
         cFileVentas:= cDirXML + "\" + ;
                        AllTrim( ::oSQLEmpresas:NIF ) + ;
                        AllTrim( ::oSQLHistorico:SERIE ) + ;
                        AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".VTA"
      ELSE
         cFileVentas:= cDirXML + "\" + ;
                        AllTrim( ::oSQLEmpresas:NIF ) + ;
                        AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".VTA"
      ENDIF
   ELSE
      cFileVentas:= cDirXML + "\" + ;
                     AllTrim( ::oSQLEmpresas:NIF ) + ;
                     AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".VTA"
   ENDIF
   IF ::oSQLHistorico:SERIE!=NIL
      IF !Empty(::oSQLHistorico:SERIE)
         cFilePropinas:= cDirXML + "\" + ;
                        AllTrim( ::oSQLEmpresas:NIF ) + ;
                        AllTrim( ::oSQLHistorico:SERIE ) + ;
                        AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PRO"
      ELSE
         cFilePropinas:= cDirXML + "\" + ;
                        AllTrim( ::oSQLEmpresas:NIF ) + ;
                        AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PRO"
      ENDIF
   ELSE
      cFilePropinas:= cDirXML + "\" + ;
                     AllTrim( ::oSQLEmpresas:NIF ) + ;
                     AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PRO"
   ENDIF
   ::oBrwNotasDeVenta:aArrayData:= {}
   ::oBrwPropinas:aArrayData:= {}
   IF Hb_FileExists(cFileVentas)
      // ::oBrwNotasDeVenta:aArrayData:= ft_RestArr( cFileVentas, /* @ */ nErrorCode )
   ENDIF
   IF Hb_FileExists(cFilePropinas)
      ::oBrwPropinas:aArrayData:= ft_RestArr( cFilePropinas, /* @ */ nErrorCode )
   ENDIF
   ::oRM_Ventas:nIndex:= 0

   ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCredito:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aDebito:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCash:= AClone( ::oBrwNotasDeVenta:aArrayData )
   := AClone( ::oBrwNotasDeVenta:aArrayData )

   ::oBrwPropinas:Refresh(.T.)
   ::oBrwNotasDeVenta:Refresh(.T.)

   ::oED_FechaFacturaGlobal:Value:= ::oSQLHistorico:fecha_factura
   ::oED_RfcClienteGlobal:Value:= ::oSQLHistorico:rfc_cliente
   ::oED_RfcClienteGlobal:lEnabled:= .F.
   ::oNE_IDClienteGlobal:Value:= ::oSQLHistorico:id_cliente
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
   ::oNE_SubTotalGlobal:Value:= ::oSQLHistorico:sumatoria
   ::oNE_IvaGlobal:Value:= ::oSQLHistorico:iva
   ::oNE_TotalGlobal:Value:= ::oSQLHistorico:total
   ::oNE_NoIdentificacion:Value:= ::oSQLDetalle:nom_item
   IF ::oSQLHistorico:IVA>0
      ::oCbxIVA:nIndex:= 2
   ELSE
      ::oCbxIVA:nIndex:= 1
   ENDIF
   IF ::oSQLDetalleMain:RecCount()<=1
      ::oCbxDetalleFolios:nIndex:= 2
   ELSE
      ::oCbxDetalleFolios:nIndex:= 2
   ENDIF
   ::oCbxDetalleFolios:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormFacturasOG
  LOCAL nn,cSQLQuery,oSQLDoctosR,aID_Cliente

  IF nDesdeMenu == NIL
     nDesdeMenu:= 555
  ENDIF
  WaitOn("Conectando..")
  ::oTimerCount:Stop()

  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE '0'"
  oSQLDoctosR:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLDoctosR:nCursorLocation:= adUseClient
  oSQLDoctosR:nCursorType:= adOpenDynamic
  oSQLDoctosR:nLockType:= adLockOptimistic
  oSQLDoctosR:OPen()

  ::oSQLDoctosDR:GetStructFrom(oSQLDoctosR)
  ::oSQLDoctosDR:Open()
  ::oBrwUUID:oDataSet:= ::oSQLDoctosDR

  cSQLQuery:= "SELECT id_cliente,nif FROM cat_clientes WHERE nif='XAXX010101000'"
  aID_Cliente:= AppData:oMySQLMain:QueryArray( cSQLQuery )

   WaitOff()
   ::oTabCtrl:nIndex:= 3
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage4:lEnabled:= .T.
   IF ::oSQLPagos:lOnAppend() .OR. ::oSQLPagos:lOnEdit()
     ::oSQLPagos:Cancel()
   ENDIF
   ::oNE_FolioFacturaPagos:Value:= ::oSQLEmpresas:fol_facturas + 1
   ::oED_FechaCfdiPagos:Value:= Date()
   ::oNE_HoraFacturaPagos:Value:= Time()

   ::oSQLPagos:AddNew()

   WITH OBJECT ::oCbxFormaPago_Pagos
        :aItems := {"01 Efectivo", ;
                    "02 Cheque nominativo", ;
                    "03 Transferencia electrónica de fondos", ;
                    "04 Tarjeta de crédito", ;
                    "05 Monedero electrónico", ;
                    "06 Dinero electrónico", ;
                    "08 Vales de despensa", ;
                    "12 Dación en pago", ;
                    "13 Pago por subrogación", ;
                    "14 Pago por consignación", ;
                    "15 Condonación", ;
                    "17 Compensación", ;
                    "23 Novación", ;
                    "24 Confusión", ;
                    "25 Remisión de deuda", ;
                    "26 Prescripción o caducidad", ;
                    "27 A satisfacción del acreedor", ;
                    "28 Tarjeta de débito", ;
                    "29 Tarjeta de servicios", ;
                    "99 Por definir"}
      :aItemsBound :={ "01", ;
                       "02", ;
                       "03", ;
                       "04", ;
                       "05", ;
                       "06", ;
                       "08", ;
                       "12", ;
                       "13", ;
                       "14", ;
                       "15", ;
                       "17", ;
                       "23", ;
                       "24", ;
                       "25", ;
                       "26", ;
                       "27", ;
                       "28", ;
                       "29", ;
                       "99"}
        :Value:= "03"
   END WITH
   WITH OBJECT ::oCbxComprobante_Pagos
        :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                    "(N)-Nómina", "(P)-Pago" }
        :aItemsBound:= { "I", "E", "T", "N", "P" }
        :nIndex:= 5
   END WITH
   WITH OBJECT ::oCbxMetodoPago_Pagos
      :aItems     := { "PUE Pago en una sola exhibición", ;
                       "PIP Pago inicial y parcialidades", ;
                       "PPD Pago en parcialidades o diferido", ;
                       "Sin Método de Pago" }
      :aItemsBound := { "PUE", "PIP", "PPD", "SMP" }
      :Value:= "SMP"
   END WITH
   ::oED_UsoCFDIPagos:Value:= "P01"
   ::oED_UsoCFDIPagos:OnExit()
   ::oCbxComprobante_Pagos:Value:= "P"
   ::oCbxComprobante_Pagos:lEnabled:= .F.
   ::oED_MonedaPagos:Value:= "XXX"
   ::oED_MonedaDR:Value:= "MXN"
   ::oED_MetodoPagoDR:Value:= "PPD"
   ::oED_TipoCambioPagos:Value:= ""
   ::oED_MonedaPagos:lEnabled:= .F.
   ::oED_TipoCambioPagos:lEnabled:= .F.

   ::oED_FolioFacturaPagos:lEnabled:= .F.
   ::oED_Parcialidad_Pagos:lEnabled:= .F.
   ::oED_ImportePagado:lEnabled:= .F.
   ::oED_SaldoAnt_Pagos:lEnabled:= .F.
   ::oED_SaldoIns_Pagos:lEnabled:= .F.
   ::oED_MonedaDR:lEnabled:= .F.
   ::oED_MetodoPagoDR:lEnabled:= .F.

   ::oLabel320:nClrText:= 0x5F5F5F
   ::oLabel324:nClrText:= 0x5F5F5F
   ::oLabel339:nClrText:= 0x5F5F5F
   ::oLabel325:nClrText:= 0x5F5F5F
   ::oLabel326:nClrText:= 0x5F5F5F
   ::oLabel341:nClrText:= 0x5F5F5F
   ::oLabel343:nClrText:= 0x5F5F5F

   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.
   ::nCapturaItem:= 0
   IF nDesdeMenu==444
      ::oED_FolioFacturaPagos:Value:= ::oSQLHistorico:folio_factura
      ::oNE_UUID_Pagos:Value:= ::oSQLHistorico:uuid
      ::oED_RfcPagos:Value:= ::oSQLHistorico:rfc_cliente
      ::oED_MontoDelPago:Value:= ::oSQLHistorico:total
      ::oNE_ClaveClientePagos:Value:= ::oSQLHistorico:id_cliente
      ::oNE_NombreClientePagos:Value:= AllTrim(::oSQLHistorico:id_cliente)+CRLF+;
                                       AllTrim(::oSQLHistorico:rfc_cliente)+CRLF+;
                                       AllTrim(::oSQLHistorico:nom_cliente)
      ::oED_MetodoPagoDR:Value:=::oSQLHistorico:metodo_pago
   ELSE
      ::oED_FolioFacturaPagos:Value:= ""
      ::oNE_UUID_Pagos:Value:= ""
      ::oED_RfcPagos:Value:= Space(20)
   ENDIF
   ::oED_FechaPagoPagos:Value:= Date()
   ::oED_FechaCfdiPagos:SetFocus(.T.)

  RETURN NIL

//------------------------------------------------------------------------------
METHOD ModFiltraFacturas( oSender ) CLASS TFormFacturasOG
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
      WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
      WITH OBJECT ::oSQLHistorico
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= cSQLQuery
         :Close()
         :lOpen := .T.
         IF !:lOpen
            WaitOff()
            MsgStop( "ERROR: No es posible abrir el archivo de Facturas", "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      END
      WaitOff()
      // ::oSQLHistorico:Refresh()
      ::oSQLHistorico:GoBottom(.T.)
      ::oDBBrowse2:Refresh()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormFacturasOG

   ::oGB_Aceptar:Cargo:= ""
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
      ::oCbxEjercicio:lEnabled:= .T.
      ::oFolderPage2:lEnabled:= .F.
      ::oFolderPage3:lEnabled:= .F.
      ::oFolderPage4:lEnabled:= .F.
   ENDIF
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormFacturasOG

   ::Close()
   IF AppData:oAdsDSMain!=NIL
      IF ValType(AppData:oAdsDSMain)='O'
         AppData:oAdsDSMain:lConnected:= .F.
         AppData:oAdsDSMain:= NIL
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormFacturasOG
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
         cSQLQuery:= "DELETE FROM facturas_detalle WHERE " + ;
                     "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                     "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
         AppData:oMySQLMain:Execute( )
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

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasChange( oSender, lBookMarkChanged ) CLASS TFormFacturasOG
   IF ::oDBBrowse2:nLen== 1 .OR. lBookMarkChanged
      ::oTimerCount:Enable()
   ENDIF
RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormFacturasOG

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormFacturasOG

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
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormFacturasOG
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
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormFacturasOG
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, oSQLCliente

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   ::oNE_PorCienIVA:Value   := ::oSQLHistorico:iva_porciento
   ::oNE_Sumatoria:Value   := 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_TotalGeneral:Value := 0
   nIva := 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         // nSubTotal:= ( ::oSQLDetalle:precio_iva * ::oSQLDetalle:cantidad )
         IF ::oSQLDetalle:iva_importe > 0
            nIva := ::oSQLDetalle:iva_importe
         ELSE
            nIva := 0
         ENDIF
         IF ::oCbxTipoConsumo:Value == "Cafe"
            ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal
            ::oNE_ImporteIVA:Value:= 0
         ELSE
            ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal_coniva
            ::oNE_ImporteIVA:Value += ::oSQLDetalle:iva_importe
         ENDIF
         IF :fecha_factura != ::oED_FechaFactura:Value
            :Edit()
            :fecha_factura:= ::oED_FechaFactura:Value
            :Update()
         ENDIF
         :Skip()
      ENDDO
   END WITH
   ::oSQLDetalle:GoTo( nRecNo )
   ::oNE_TotalGeneral:Value:= ::oNE_Sumatoria:Value + ::oNE_ImporteIVA:Value
   IF lGrabarTotales
      IF ::oSQLClientes:lOnEdit() .OR. ::oSQLClientes:lOnAppend()
         ::oSQLClientes:Cancel()
      ENDIF
      IF ::oSQLHistorico:lOnAppend() .OR.::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Cancel()
      ENDIF
      IF ::oNE_ClaveCliente:Value!=NIL
          cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente FROM cat_clientes WHERE "+;
                      "nif='"  + ::oED_RFC:value + "' AND "+;
                      "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
      ELSE
          cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente FROM cat_clientes WHERE "+;
                      "nif='"  + ::oED_RFC:value + "'"
      ENDIF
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
                              '0', ;
                              xFolio_Global, ;
                              DToS(dFecha_Global), ;
                              cEmpresa_Global )
      AppData:oMySQLMain:Execute( cSQLQuery )
      oSQLCliente:Close()
      oSQLCliente:= NIL
      ::oSQLHistorico:RefreshCurrent()
   ENDIF
   ::oNE_ImporteIVA:nClrPane:= IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_PorCienIVA:nClrPane:= IF( ::oNE_PorCienIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteIVA:nClrPane:= IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_TotalGeneral:Value:= ::oNE_TotalGeneral:Value

RETURN NIL

//------------------------------------------------------------------------------
METHOD Timbrar_XML( oSender ) CLASS TFormFacturasOG
   LOCAL lTimbrado,oSQLRecno,cSQLQuery

   lTimbrado := .F.
   IF ::oDBBrowse2:nRowSel > 0
      IF ::oSQLHistorico:RecCount() > 0
         IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
            IF !MsgBoxOG( "Timbrar Factura Electónica", ;
                      "RFC...: "+::oSQLHistorico:rfc_cliente+CRLF+;
                      "NOMBRE: "+::oSQLHistorico:nom_cliente,"YESNO" )
                  RETURN .F.
             ENDIF
             ::oTimerCount:Stop()
             // lTimbrado := Crear_CFDI( ::oSQLHistorico:FOLIO_FACTURA, ::cType_Customer )
             WaitOn("Iniciando timbrado.. Por Favor Espere..","CFDI Oregano")
             cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
                         "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                         "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                         "id_empresa='"+::oSQLHistorico:id_empresa+"'"
             oSQLRecno:= AppData:oMySQLMain:Query(cSQLQuery)
             oSQLRecno:nCursorLocation:= adUseClient
             oSQLRecno:nCursorType:= adOpenDynamic
             oSQLRecno:nLockType:= adLockOptimistic
             oSQLRecno:Open()
             lTimbrado:= CrearCfdi33( oSQLRecno )
             WaitOff()
             IF lTimbrado
                WaitOn( "Generando PDF...")
                IF oSQLRecno:rfc_cliente!="XAXX010101000"
                   oSQLRecno:Refresh()
                   ::oSQLHistorico:RefreshCurrent()
                   ::Generar_PDF(77)
                   ::PrinterCFDI_Rollo()
                ELSE
                   ::oSQLHistorico:RefreshCurrent()
                   // ::GrabarImporteFacturado()
                   ::Generar_PDF(77)
                ENDIF
                WaitOff()
             ENDIF
             oSQLRecno:Close()
             oSQLRecno:= NIL
             ::oTimerCount:Enable()
         ELSE
            wapi_messagebox( , "FACTURA TIMBRADA", "FACTURA CFDI" )
         ENDIF
      ENDIF
   ENDIF
   // CFDI33132
RETURN NIL

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormFacturasOG

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturasOG
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explore", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturasOG
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   ShellExecute(, "explore", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturasOG
   LOCAL cMes_Anio,cDirXML,cFileXML,cDirPDF,cFilePDF,nCorreo,aCorreos,nCuantos,nRecNo
   LOCAL lEnviado,cCorreos,oClientes,cSQLQuery,cBodyEmail,xValor,cCorreoSeleccionado
   LOCAL cCorreoEnviado

   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      MsgStop("ES NECESARIO TIMBRAR LA FACTURA ANTES DE ENVIAR POR CORREO..","OreganoGourmet,")
      RETURN .F.
   ENDIF
   nCuantos := 0
   IF ::oDBBrowse2:nLen > 0
      nRecNo:= ::oSQLHistorico:Recno()
      cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
         StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

      cDirXML := SetGetDirXML( cMes_Anio )
      cDirPDF := SetGetDirPDF( cMes_Anio )

      IF ::oSQLHistorico:SERIE!=NIL
         IF !Empty(::oSQLHistorico:SERIE)
            cFileXML := cDirXML + "\" + ;
            AllTrim( ::oSQLEmpresas:NIF ) + ;
            AllTrim( ::oSQLHistorico:SERIE ) + ;
            AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
         ELSE
            cFileXML := cDirXML + "\" + ;
            AllTrim( ::oSQLEmpresas:NIF ) + ;
            AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
         ENDIF
      ELSE
         cFileXML := cDirXML + "\" + ;
         AllTrim( ::oSQLEmpresas:NIF ) + ;
         AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
      ENDIF
      IF !File( cFileXML )
         MsgStop( "EL Archivo XML no existe..!" + ;
                  hb_OsNewLine() + ;
                  hb_OsNewLine() + ;
                  cFileXML + ;
                  hb_OsNewLine() + ;
                  hb_OsNewLine() + ;
                  " GENERE el PDF! y despues ENVIE" )
         RETURN .F.
      ENDIF
      IF ::oSQLHistorico:SERIE!=NIL
         IF !Empty(::oSQLHistorico:SERIE)
            cFilePDF := cDirPDF + "\" + ;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLHistorico:SERIE ) + ;
               AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"
         ELSE
            cFilePDF := cDirPDF + "\" + ;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"
         ENDIF
      ELSE
         cFilePDF := cDirPDF + "\" + ;
            AllTrim( ::oSQLEmpresas:NIF ) + ;
            AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"
      ENDIF
      IF !File( cFilePDF )
         MsgStop("No existe el PDF, primero tiene que crearlo..","Oregano CFDI vs 3.3")
         RETURN .F.
         // cFilePDF:= ::GenerarPDFtoEmail()
      ENDIF
      nCuantos := 0
      IF ::oSQLHistorico:rfc_cliente!="XAXX010101000"
         IF ::oSQLHistorico:id_cliente!=NIL
            IF !Empty(::oSQLHistorico:id_cliente)
               cSQLQuery:= "SELECT email FROM cat_clientes WHERE "+;
                           "id_cliente='"+::oSQLHistorico:id_cliente+"' AND "+;
                           "nif='"+::oSQLHistorico:rfc_cliente+"'"
            ELSE
               cSQLQuery:= "SELECT email FROM cat_clientes WHERE "+;
                           "nif='"+::oSQLHistorico:rfc_cliente+"'"
            ENDIF
         ELSE
            cSQLQuery:= "SELECT email FROM cat_clientes WHERE "+;
                       "nif='"+::oSQLHistorico:rfc_cliente+"'"
         ENDIF
         cCorreos:= AppData:oMySqlMain:QueryValue(cSQLQuery)
      ELSE
         cCorreos:= ""
      ENDIF
      IF cCorreos!=NIL
         IF !Empty(cCorreos)
            aCorreos := hb_ATokens(cCorreos, "," )
            nCuantos := Len( aCorreos )
         ENDIF
      ENDIF
   ENDIF
   WITH OBJECT TFormBlatNew():New(Self)
      :cNOM_Cliente:= ::oSQLEmpresas:NOMBRE_COMERCIAL
      :cFolioFactura:= AllTrim( ::oSQLHistorico:FOLIO_FACTURA )
      :oED_FromName:Value:= ::oSQLEmpresas:NOMBRE_COMERCIAL
      :dFAC_FechaHora:= DToC(::oSQLHistorico:fecha_factura)
      :oSMTP_Server:value:= ::oSQLEmpresas:SMTP_SERVER
      :oSMTP_Port:value:= ::oSQLEmpresas:SMTP_PORT
      :oSMTP_UserName:value:= ::oSQLEmpresas:SMTP_USER
      :oSMTP_Password:value:= ::oSQLEmpresas:SMTP_PASSWORD
      :oRM_Auntenticar:nIndex:= ::oSQLEmpresas:SMTP_AUNTENTICAR
      :oRM_SSL:nIndex:= ::oSQLEmpresas:SMTP_SSL
       /*
      :cNOM_Cliente:= ::oSQLHistorico:nom_cliente
      :dFAC_FechaHora:= HexToString(::oSQLHistorico:fecha_timbrado)
      :oSMTP_Server:value:=
      :oSMTP_Port:value:= ::oSQLEmpresas:SMTP_PORT
      :oSMTP_UserName:value:= ::oSQLEmpresas:SMTP_USER
      :oSMTP_Password:value:= ::oSQLEmpresas:SMTP_PASSWORD
      :oRM_Auntenticar:nIndex := ::oSQLEmpresas:SMTP_AUNTENTICAR
      :oRM_SSL:nIndex:= ::oSQLEmpresas:SMTP_SSL
      :oRM_BlatMail:nIndex:= ::oSQLEmpresas:SMTP_BLATMAIL
      :oCHK_UsarBlatMail:lChecked := ::oSQLEmpresas:SMTP_USARBLATMAIL
      */
      :oED_Remitente:value:= ::oSQLEmpresas:SMTP_USER
      :oED_Asunto:value:= "ENVIO CFDI Folio interno de la empresa: " + ::oSQLHistorico:FOLIO_FACTURA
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
      :oMEMO_Body:Value := StrTran( cBodyEmail, "#FOLIO_FACTURA#", ::oSQLHistorico:FOLIO_FACTURA )
      :oED_Destinatario:SetFocus()
      :ShowModal()
      lEnviado := :lSending
      IF lEnviado
         nCuantos := Len( :oLsB_Destinatarios:aItems )
         cCorreoEnviado:= :oNE_Seleccionado:Value
         cCorreoSeleccionado:= :oNE_Seleccionado:Value
         IF nCuantos > 0
            cCorreos := ""
            IF nCuantos > 1
               FOR nCorreo := 1 TO nCuantos
                  cCorreos += :oLsB_Destinatarios:aItems[ nCorreo ] + ","
               NEXT nCorreo
               cCorreoEnviado:= cCorreos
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
         ::oSQLHistorico:Refresh()
         MsgAlert( "Se ha enviado la factura al correo: "+cCorreoEnviado )
      ENDIF
      :Close()
   END WITH
   IF lEnviado
      IF ::oSQLHistorico:rfc_cliente!="XAXX010101000"
         IF ::oSQLHistorico:id_cliente!=NIL
            IF !Empty(::oSQLHistorico:id_cliente)
               cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                           "id_cliente='"+::oSQLHistorico:id_cliente+"' AND "+;
                           "nif='"+::oSQLHistorico:rfc_cliente+"'"
            ELSE
               cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                           "nif='"+::oSQLHistorico:rfc_cliente+"'"
            ENDIF
         ELSE
            cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                       "nif='"+::oSQLHistorico:rfc_cliente+"'"
         ENDIF
      ELSE
         cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                     "nif='XAXX010101000'"
      ENDIF
      oClientes:= AppData:oMySqlMain:Query(cSQLQuery)
      oClientes:nCursorLocation:= adUseClient
      oClientes:nCursorType:= adOpenDynamic
      oClientes:nLockType:= adLockOptimistic
      oClientes:Open()
      oClientes:Edit()
      oClientes:EMAIL:= cCorreos
      oClientes:Update()

      ::oSQLHistorico:GoTo(nRecNo)
      ::oSQLHistorico:RefreshCurrent()

   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormFacturasOG

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD ReCalcularIVA( oSender ) CLASS TFormFacturasOG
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
METHOD Cancelar_CFDI( oSender ) CLASS TFormFacturasOG
  LOCAL cUUID,cSQLQuery,oSQLEmpresa,cFileResponse,cParams,cRespuesta,nPosFecha,dAcuseRecibo
  LOCAL cCommand,oWSh,cNameDir_TMP,cRFC_Emisor,cDir_TMP,lRetorno,xRetorno
  LOCAL cPassword,cKeyWord,oSQLClaves

  lRetorno:= .F.
  IF ::oSQLEmpresas:tipo_factura == "OG"
     IF ! ChkConnection( Self )
        WaitOff()
        RETURN .F.
     ENDIF
     lRetorno:= .T.
  ELSE
     WITH OBJECT TFormPassword():New()
           :ShowModal()
           IF :nModalResult == mrOK
              cKeyWord:= AllTrim(:oEditPassword:Value)
              IF Empty(cKeyWord)
                 RETURN .F.
              ENDIF
              cSQLQuery:= "SELECT * FROM usuarios"
              oSQLClaves:= AppData:oDSOreGTouch:Query( cSQLQuery )
              oSQLClaves:Open()
              oSQLClaves:GoTop()
              DO WHILE !oSQLClaves:EoF()
                 IF oSQLClaves:nip!=NIL
                    cPassword:= Decryptar256( oSQLClaves:nip, 22, ConexionClave( 5 ) ) //AllTrim(oSQLClaves:nip)
                    IF AllTrim(cKeyWord)==Alltrim(cPassword)
                       IF oSQLClaves:tipo_usuario =="Gerente" .OR. oSQLClaves:tipo_usuario=="Supervisor"
                          lRetorno:= .T.
                          EXIT
                       ENDIF
                    ENDIF
                 ENDIF
                 oSQLClaves:Skip()
              ENDDO
           ENDIF
     END WITH
  ENDIF
  IF !lRetorno
     MsgStop("Contraseña incorrecta!")
     RETURN .F.
  ENDIF
  cSQLQuery  := "SELECT nif FROM cat_empresas"
  cRFC_Emisor:= AppData:oMySqlMain:QueryValue( cSQLQuery )
  WaitOff()

  cNameDir_TMP:= Application:cDirectory + "EMPRESAS"
  cNameDir_TMP:= cNameDir_TMP + "\" + AllTrim( cRFC_Emisor )

  cDir_TMP:= cNameDir_TMP + "\CANCELACIONES"
  IF !hb_DirExists( cDir_TMP )
     MAKEDIR( cDir_TMP )
  ENDIF

  IF At("-",::oSQLHistorico:uuid)>0
     cUUID:= AllTrim(::oSQLHistorico:uuid)
     cFileResponse:= cDir_TMP + "\"+cUUID+;
                    "_Folio_"+::oSQLHistorico:FOLIO_FACTURA+".XML"

     cSQLQuery:= "SELECT * FROM cat_empresas "+ ;
                 "WHERE id_empresa='" + AllTrim(::oSQLHistorico:id_empresa) + "'"
     oSQLEmpresa:= AppData:oMySqlMain:Query( cSQLQuery )
     oSQLEmpresa:Open()
     IF MsgNoYes( "ESTA SEGURO QUE DESEA CANCELAR EL CFDI", "Cancelación de UUID" )

        WaitOn("Cancelando.. " +cUUID+CRLF+cFileResponse )

        cCommand:= Application:cDirectory + 'facturista --cancelar '+ ;
                   'RFC=' + AllTrim(oSQLEmpresa:NIF) + ;
                   ';UUID='+ cUUID +" 2>"+cFileResponse

        OpenCommandMsDos(cCommand)

        IF hb_FileExists( cFileResponse )
           cFileResponse:= MemoRead( AllTrim(cFileResponse) )
           IF At( "EstatusUUID>201", cFileResponse ) > 0

              cSQLQuery:= "UPDATE facturas_historico SET "+;
                          "acuse_sat=X'" + StringToHex(cFileResponse) + "'," + ;
                          "vigente='X' WHERE "+;
                          "uuid='" + cUUID + "' AND "+ ;
                          "id_empresa='" + AppData:cIDCompany + "'"

              AppData:oMySqlMain:Execute(cSQLQuery)

              WaitOff()

              MsgAlert( "CANCELACION EXITOSA!")

              ::oSQLHistorico:RefreshCurrent()
              ::oDBBrowse2:Refresh()
           ELSE
              MsgMemo("No fué posible realizar la cancelación:"+CRLF+;
                      cFileResponse, "ERROR! de CANCELACIÓN", .F.)
           ENDIF
        ENDIF
        WaitOff()
     ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormFacturasOG

   IF ::oBrwDetalle:nLen>0
      MsgStop("ES NECESARIO QUE PRESIONE EL BOTON ACEPTAR.. YA EXISTE UN CONCEPTO GRABADO", "Oregano CFDI")
      RETURN .F.
   ENDIF
   ::oGB_Aceptar:Cargo:= ""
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
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasOG

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormFacturasOG

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,oSQLCliente,cID_Caja,nCuenta,cFechaVenta,oSQLPagos,nRecno
   LOCAL lEsUnaMesa,cFolios,aFolios

   IF ::oBrwDetalle:nLen = 0
      MsgStop( "NO HAY DETALLE DE CONCEPTO y/o PRODUCTOS" )
      WaitOff()
      RETURN .F.
   ENDIF
   IF Empty(::oED_UsoCFDI:Value)
      MsgStop( "EL USO DEL CFDI NO DEBE DE QUEDAR VACIO" )
      ::oED_UsoCFDI:SetFocus(.T.)
   ENDIF
   IF ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Update()
      nRecno:= ::oSQLHistorico:Recno()
      ::oSQLHistorico:Refresh()
      ::oSQLHistorico:GoTo(nRecno)
      dFecha_Global:= ::oSQLHistorico:fecha_factura
      xFolio_Global:= ::oSQLHistorico:folio_factura
      cEmpresa_Global:= AppData:cIDCompany
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                 "FROM facturas_detalle AS detalle " + ;
                 "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                 "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                 "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
   END WITH
   ::CalculaTotal(.T.)
   IF ::oSQLEmpresas:tipo_factura == "OG"
      cID_Caja:= ::aCajas[::oCbxCajas:nIndex, 1]
      nCuenta := Val( ::oED_FolioVenta:Value )
      cFechaVenta := DToC( ::oED_FechaVenta:Value )

      cSQLQuery := "SELECT * FROM vtaxmesh WHERE " + ;
                   "fecha='" + cFechaVenta + "' AND " + ;
                   "cajas='" + cID_Caja + "' AND " + ;
                   "cuenta=" + AllTrim(Str(nCuenta))
      IF ::oED_TotalVentaOG:Value!=NIL
         IF ::oED_TotalVentaOG:Value > 0
            ADSRunSQL( "ventasfac", cSQLQuery,, AppData:oAdsDSMain:hConnect )
            DBSelectArea("ventasfac")
            IF RecordLock("ventasfac")
               ventasfac->SALDO_FAC:= ventasfac->SALDO_FAC - ::oED_TotalVentaOG:value
               ventasfac->FACTURADO:= "X"
               ventasfac->( DBUnlock() )
            ENDIF
            cSQLQuery:= "SELECT * FROM facturae WHERE "+;
                        "ejercicio='"+StrZero(Year(::oSQLHistorico:fecha_factura),4)+"' and "+;
                        "fol_factu='"+AllTrim(::oSQLHistorico:FOLIO_FACTURA)+"'"
            ADSRunSQL( "facturm", cSQLQuery,, AppData:oAdsDSMain:hConnect )
            DBSelectArea("facturm")
            IF AddRecord("facturm")
               facturM->EJERCICIO:= StrZero( Year(::oSQLHistorico:FECHA_FACTURA), 4 )
               facturM->FOL_FACTU:= AllTrim(::oSQLHistorico:FOLIO_FACTURA)
               facturM->FEC_FACTU:= ::oSQLHistorico:FECHA_FACTURA
               facturM->HORA_FACTU:= ::oSQLHistorico:HORA_FACTURA
               facturM->TIP_FACTU:= ::oSQLHistorico:TIPO_CONSUMO
               facturM->CON_IVA:= IF( ::oSQLHistorico:IVA > 0, "S", "N" )
               facturM->TIP_IVA:= "1"
               facturM->CAJA:= ventasfac->CAJAS
               facturM->TURNO:= ventasfac->TURNO
               facturM->FOL_CUENTA:= AllTrim(Str(nCuenta))
               facturM->CUENTA_TARJETA:= ventasfac->NUM_TARJETA
               facturM->FORMA_PAGO:= "PAGO EN UNA SOLA EXHIBICION"
               facturM->FEC_CUENTA:= CToD(ventasfac->FECHA)
               facturM->IMP_CUENTA:= ventasfac->TOTAL
               facturM->RFC_CLIEN:= ::oSQLHistorico:RFC_CLIENTE
               facturM->SUBTOTAL:= ::oSQLHistorico:SUMATORIA
               facturM->IVA:= ::oSQLHistorico:IVA
               facturM->TOTAL:= ::oSQLHistorico:TOTAL
               facturM->RECNO_CLIENTE:= 0
               facturM->STATUS:= "A"
               facturM->CAJERO:= ""
               facturM->( DBUnlock() )
            ENDIF
         ENDIF
      ENDIF
   ELSE
      IF oSender:cargo == "AddRecord"
         IF ::oCbxTipoConsumo:nIndex==1 // Consumo de Alimentos
            IF ::oSQLDetalle:RecCount()>1
               ::GrabarTotalVariasCuentas()
            ELSE
               ::GrabarTotalUnaCuenta()
            ENDIF
            cSQLQuery:= "UPDATE facturas_historico SET "+;
                        "total_venta='"+ AllTrim(Str(::oSQLMesas:subtotal))+"',"+;
                        "propina_venta='"+ AllTrim(Str(::oSQLMesas:propina_tarjeta))+"',"+;
                        "fecha_venta='"+ DTOS(::oSQLMesas:fecha_venta)+"',"+;
                        "habitacion='"+ AllTrim(Str(::oSQLMesas:id_unique))+"',"+;
                        "clave_caja='"+ AllTrim(::oSQLMesas:id_caja)+"' "+;
                        "WHERE "+;
                        "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                        "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                        "id_empresa='"+::oSQLHistorico:id_empresa+"'"
            AppData:oMySQLMain:Execute( cSQLQuery )
            IF ::oSQLMesas:RecCount()>0
               ::oSQLMesas:Edit()
               ::oSQLMesas:folio_factura:= ::oSQLHistorico:folio_factura
               IF ::oSQLMesas:tot_facturado < ::oSQLMesas:tot_venta
                  ::oSQLMesas:tot_facturado:= ::oSQLMesas:tot_facturado + ::oED_TotalVentaOG:Value
               ELSE
                  ::oSQLMesas:tot_facturado:= ::oED_TotalVentaOG:Value
               ENDIF
               ::oSQLMesas:UpDate()
               ::oSQLMesas:Refresh()
            ENDIF
         ELSEIF ::oCbxTipoConsumo:nIndex==3 // Consumo detallado KILOS SIN IVA
            cFolios:= ""
            ::oSQLDetalle:GoTop()
            DO WHILE ! ::oSQLDetalle:Eof()
               cFolios+= ::oSQLDetalle:HABITACION
               ::oSQLDetalle:Skip()
            ENDDO
            aFolios:= Str2Array(cFolios)
            IF ValType(aFolios)=="A"
               IF Len( aFolios ) > 0
                  FOR nRecno:= 1 TO Len(aFolios)
                      cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                                  "folio_venta='" + AllTrim(aFolios[nRecno]) + "' AND " + ;
                                  "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "' AND "+ ;
                                  "left(sta_cobrada,7)='Cobrado'"
                      WITH OBJECT ::oSQLMesas
                         :oDataSource:= AppData:oDSOreGTouch
                         :cSelect:= cSQLQuery
                         IF :lOpen
                            :Close()
                         ENDIF
                         IF !:lOpen
                            :lOpen := .T.
                         ENDIF
                      END WITH
                      IF ValType( ::oSQLMesas )!= NIL
                         IF ::oSQLMesas:RecCount()>0
                            ::oSQLMesas:Edit()
                            ::oSQLMesas:folio_factura:= ::oSQLHistorico:folio_factura
                            IF ::oSQLMesas:tot_facturado < ::oSQLMesas:tot_venta
                               ::oSQLMesas:tot_facturado:= ::oSQLMesas:tot_facturado + ::oED_TotalVentaOG:Value
                            ELSE
                               ::oSQLMesas:tot_facturado:= ::oED_TotalVentaOG:Value
                            ENDIF
                            ::oSQLMesas:UpDate()
                            ::oSQLMesas:Refresh()
                         ENDIF
                      ENDIF
                  NEXT nRecno
               ENDIF
            ENDIF
         ELSEIF ::oCbxTipoConsumo:nIndex==2 // Consumo detallado
         ENDIF
         IF ::oMemDSPagos!=NIL
            IF ValType(::oMemDSPagos)=="O"
               ::oMemDSPagos:GoTop()
               DO WHILE !::oMemDSPagos:EoF()
                  IF ::oMemDSPagos:nombre_mesero="*FACTURAR*"
                     cSQLQuery:= "SELECT * FROM mesas_formas_pago WHERE "+;
                                 "id_empresa='"+::oSQLMesas:id_empresa+"' AND "+;
                                 "fecha_venta='"+DToS(::oSQLMesas:fecha_venta)+"' AND "+;
                                 "folio_venta='"+AllTrim(str(::oSQLMesas:folio_venta))+"' AND "+;
                                 "folio_unique='"+AllTrim(str(::oSQLMesas:id_unique))+"' AND "+;
                                 "id_pago='"+AllTrim(str(::oMemDSPagos:id_pago))+"'"
                     oSQLPagos:= AppData:oDSOreGTouch:Query(cSQLQuery)
                     oSQLPagos:nCursorLocation:= adUseClient
                     oSQLPagos:nCursorType:= adOpenDynamic
                     oSQLPagos:nLockType:= adLockOptimistic
                     oSQLPagos:Open()
                     IF oSQLPagos:RecCount()>0
                        IF ::oMemDSPagos:tot_facturado>0
                           oSQLPagos:Edit()
                           oSQLPagos:tot_facturado:= ::oMemDSPagos:tot_facturado
                           oSQLPagos:UpDate()
                        ENDIF
                     ENDIF
                  ENDIF
                  ::oMemDSPagos:Skip()
               ENDDO
            ENDIF
         ENDIF
      ELSEIF oSender:cargo == "EditRecord"
          IF ::oSQLHistorico:UUID==NIL .OR. Empty(::oSQLHistorico:UUID)
            IF ::oSQLHistorico:FOLIO_VENTA!=NIL
               IF !Empty(::oSQLHistorico:FOLIO_VENTA)
                   cSQLQuery:= "UPDATE facturas_historico SET "+;
                               "total_venta='"+ AllTrim(Str(::oSQLMesas:tot_venta))+"',"+;
                               "propina_venta='"+ AllTrim(Str(::oSQLMesas:propina_tarjeta))+"',"+;
                               "fecha_venta='"+ DTOS(::oSQLMesas:fecha_venta)+"',"+;
                               "habitacion='"+ AllTrim(Str(::oSQLMesas:id_unique))+"',"+;
                               "clave_caja='"+ AllTrim(::oSQLMesas:id_caja)+"' "+;
                               "WHERE "+;
                               "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                               "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                               "id_empresa='"+::oSQLHistorico:id_empresa+"'"
                   AppData:oMySQLMain:Execute( cSQLQuery )
                   ::oSQLMesas:Edit()
                   ::oSQLMesas:folio_factura:= ::oSQLHistorico:folio_factura
                   IF ::oSQLMesas:tot_facturado < ::oSQLMesas:tot_venta
                      ::oSQLMesas:tot_facturado:= ::oSQLMesas:tot_facturado + ::oED_TotalVentaOG:Value
                   ELSE
                      ::oSQLMesas:tot_facturado:= ::oED_TotalVentaOG:Value
                   ENDIF
                   ::oSQLMesas:UpDate()
                   ::oSQLMesas:Refresh()
               ENDIF
            ENDIF
             IF ::oMemDSPagos!=NIL
                IF ValType(::oMemDSPagos)=="O"
                   ::oMemDSPagos:GoTop()
                   DO WHILE !::oMemDSPagos:EoF()
                      IF ::oMemDSPagos:nombre_mesero="*FACTURAR*"
                         cSQLQuery:= "SELECT * FROM mesas_formas_pago WHERE "+;
                                     "id_empresa='"+::oSQLMesas:id_empresa+"' AND "+;
                                     "fecha_venta='"+DToS(::oSQLMesas:fecha_venta)+"' AND "+;
                                     "folio_venta='"+AllTrim(str(::oSQLMesas:folio_venta))+"' AND "+;
                                     "folio_unique='"+AllTrim(str(::oSQLMesas:id_unique))+"' AND "+;
                                     "id_pago='"+AllTrim(str(::oMemDSPagos:id_pago))+"'"
                         oSQLPagos:= AppData:oDSOreGTouch:Query(cSQLQuery)
                         oSQLPagos:nCursorLocation:= adUseClient
                         oSQLPagos:nCursorType:= adOpenDynamic
                         oSQLPagos:nLockType:= adLockOptimistic
                         oSQLPagos:Open()
                         IF oSQLPagos:RecCount()>0
                            IF ::oMemDSPagos:tot_facturado>0
                               oSQLPagos:Edit()
                               oSQLPagos:tot_facturado:= ::oMemDSPagos:tot_facturado
                               oSQLPagos:UpDate()
                            ENDIF
                         ENDIF
                      ENDIF
                      ::oMemDSPagos:Skip()
                   ENDDO
                ENDIF
             ENDIF
          ENDIF  /////
      ENDIF
      ::oSQLHistorico:Refresh()
   ENDIF
   IF ValType(::oSQLMesas)="O"
      ::oSQLMesas:Close()
   ENDIF
   LoadCursorWait(1)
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
   WaitOff()
   ::oDBBrowse2:SetFocus(.T.)
   ::oDBBrowse2:GoRight()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarTotalVariasCuentas( oSender ) CLASS TFormFacturasOG
RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarTotalUnaCuenta( oSender ) CLASS TFormFacturasOG
RETURN NIL

//------------------------------------------------------------------------------
METHOD ImportarTotalOG( oSender ) CLASS TFormFacturasOG
//------------------------------------------------------------------------------
   LOCAL cSQLQuery,cSQLQueryDet,aParams,xTimeOut,aAutoriza,dFechaFactura,cID_Caja,cCuenta
   LOCAL cFechaVenta,nTotFacturado,aVigencia,lRefacturar,cKeyWord,cPassword
   LOCAL lPedirFormaPago,nReglon

   IF Len( ::oCbxCajas:aItems ) = 0
      ::oCbxCajas:SetFocus()
      RETURN .F.
   ENDIF
   WaitOn( "Buscando cuenta en Oregano Gourmnet.." )
   IF Upper(GetComputerName())="PEDIDOSB1-PC"
      cID_Caja:= ::aCajas[ 2, 1]
   ELSE
      cID_Caja:= ::aCajas[::oCbxCajas:nIndex, 1]
   ENDIF
   cCuenta:= AllTrim(Str(Val(::oED_FolioVenta:Value)))
   cFechaVenta:= DToC(::oED_FechaVenta:Value)
   nTotFacturado:= 0
   IF !Empty( AllTrim( ::oED_FolioVenta:Value ) )
      cSQLQuery:= "SELECT * FROM empresa"
      IF ! ADSRunSQL( "setups", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         WaitOff()
         RETURN .F.
      ENDIF
      IF cID_Caja!="01"
         cSQLQuery:= "SELECT * FROM vtaxpedh WHERE " + ;
                     "fecha='" + cFechaVenta + "' AND " + ;
                     "cajas='" + cID_Caja + "' AND " + ;
                     "cuenta=" + cCuenta

         cSQLQueryDet:= "SELECT * FROM detxpedh WHERE " + ;
                      "fecha='" + cFechaVenta + "' AND " + ;
                      "cajas='" + cID_Caja + "' AND " + ;
                      "cuenta=" + cCuenta
      ELSE
         cSQLQuery:= "SELECT * FROM vtaxmesh WHERE " + ;
                     "fecha='" + cFechaVenta + "' AND " + ;
                     "cajas='" + cID_Caja + "' AND " + ;
                     "cuenta=" + cCuenta
         cSQLQueryDet:= "SELECT * FROM detxmesh WHERE " + ;
                      "fecha='" + cFechaVenta + "' AND " + ;
                      "cajas='" + cID_Caja + "' AND " + ;
                      "cuenta=" + cCuenta
      ENDIF
      IF ! ADSRunSQL( "ventasfac", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         WaitOff()
         MsgStop( "No Existe el Número de Venta.., Por Favor Verifique el Folio"+CRLF+;
                  cSQLQuery, "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      IF ! ADSRunSQL( "detalle", cSQLQueryDet,, AppData:oAdsDSMain:hConnect )
         WaitOff()
         MsgStop( "No Existen Productos en la Venta..,Por Favor Verifique el Folio", "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      dbSelectArea( "ventasfac" )
      IF RecCount() = 0
         WaitOff()
         MsgStop( "No Existe el Número de Venta.., Por Favor Verifique el Folio"+CRLF+;
                  cSQLQuery, "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      IF ventasfac->STATUS=="B"
      ELSE
         WaitOff()
         MsgStop( "La Venta No Ha Sido Cobrada, En Oregano-Gourmet", "CFDI 3.3" )
         RETURN .F.
      ENDIF
      lRefacturar:= .F.
      WaitOff()
      lRefacturar:= .F.
      IF ventasfac->SALDO_FAC<= 0
         IF MsgNoYes( "La Venta de Oregano-Gourmet ya se encuentra facturada"+CRLF+;
                      "en su Totalidad, Desea ReFacturar la Cuenta","CFDI-OreganoGourmet" )
            lRefacturar:= .F.
            WITH OBJECT TFormPassword():New()
                 :ShowModal()
                 IF :nModalResult == mrOK
                    cKeyWord:= AllTrim(:oEditPassword:Value)
                    IF Empty(cKeyWord)
                       RETURN .F.
                    ENDIF
                    cSQLQuery:= "SELECT * FROM usuarios"
                    WaitOn( "Buscando usuario en Oregano Gourmnet.." )
                    IF ADSRunSQL( "usuarios", cSQLQuery,, AppData:oAdsDSMain:hConnect )
                       DbSelectArea( "usuarios" ); OrdSetFocus( "USUARIO1" ); DBGoTop()
                       DO WHILE !EOF()
                          cPassword:= Alltrim( SubStr( ENCRIPTA_OG( usuarios->PASSW, ConexionClave( 6 ) ), 1, 7 ) )
                          IF Left( usuarios->USUARIO, 5 ) == "AUTOR"
                             IF cPassword == cKeyWord
                                lRefacturar:= .T.
                                EXIT
                             ENDIF
                          ENDIF
                          DbSkip()
                      ENDDO
                    ENDIF
                    IF lRefacturar
                       ::oED_TotalVentaOG:Value:= ventasfac->TOTAL
                       IF ventasfac->tipo_tarjeta="Debito"
                          ::oCbxFormaPago:nIndex:= 18
                       ELSEIF ventasfac->tipo_tarjeta="Credito"
                          ::oCbxFormaPago:nIndex:= 4
                       ENDIF
                       IF RecordLock("ventasfac")
                           ventasfac->SALDO_FAC:= ventasfac->TOTAL
                           ventasfac->FACTURADO:= " "
                           ventasfac->( DBUnlock() )
                       ENDIF
                    ELSE
                      lRefacturar:= .F.
                      WaitOff()
                      RETURN .F.
                    ENDIF
                 ENDIF
            END WITH
            WaitOff()
         ELSE
            lRefacturar:= .F.
            RETURN .F.
         ENDIF
      ENDIF
      lPedirFormaPago:= .F.
      IF ventasfac->EFECTIVO>0 .and. ventasfac->TARJETA>0
         lPedirFormaPago:= .T.
         ::oMemDSPagos:= TMemDataSet():Create( Self )
         WITH OBJECT ::oMemDSPagos
              WITH OBJECT :AddField( "id_pago" )
                  :cType:= "C"
                  :nLen := 2
              END WITH
              WITH OBJECT :AddField( "fecha_venta" )
                  :cType:= "D"
                  :nLen := 10
              END WITH
              WITH OBJECT :AddField( "id_mesa" )
                  :cType:= "C"
                  :nLen := 2
              END WITH
              WITH OBJECT :AddField( "folio_venta" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_efectivo" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_tarjetas" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_cheques" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_vales" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_transfer" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_facturado" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "forma_pago" )
                  :cType:= "C"
                  :nLen := 15
              END WITH
              WITH OBJECT :AddField( "tipo_tarjeta" )
                  :cType:= "C"
                  :nLen := 15
              END WITH
              :Open()
         END WITH
         ::oMemDSPagos:AddNew()
         ::oMemDSPagos:id_mesa:= ventasfac->mesa
         ::oMemDSPagos:folio_venta:= ventasfac->cuenta
         ::oMemDSPagos:tot_efectivo:= ventasfac->efectivo
         ::oMemDSPagos:tot_tarjetas:= 0
         ::oMemDSPagos:tipo_tarjeta:= ventasfac->tipo_tarjeta
         ::oMemDSPagos:UpDate()
         ::oMemDSPagos:AddNew()
         ::oMemDSPagos:id_mesa:= ventasfac->mesa
         ::oMemDSPagos:folio_venta:= ventasfac->cuenta
         ::oMemDSPagos:tot_efectivo:= 0
         ::oMemDSPagos:tot_tarjetas:= ventasfac->tarjeta
         ::oMemDSPagos:tipo_tarjeta:= ventasfac->tipo_tarjeta
         ::oMemDSPagos:tot_cheques:= 0
         ::oMemDSPagos:UpDate()
      ENDIF
      IF lPedirFormaPago
         WITH OBJECT TFormPagosMixto()
              :oSQLPagoMixto:= ::oMemDSPagos
              :New(Self)
              :ShowModal()
              IF :nModalResult==mrOK
                 FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
                     IF :oBrwPagosTiques:aArrayData[nReglon,6]=="S"
                        IF :oBrwPagosTiques:aArrayData[nReglon,5]>0
                           IF :oBrwPagosTiques:aArrayData[nReglon,7]=="Debito"
                              ::oCbxFormaPago:nIndex:= 18
                           ELSEIF :oBrwPagosTiques:aArrayData[nReglon,7]=="Credito"
                              ::oCbxFormaPago:nIndex:= 4
                           ENDIF
                           ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,5]
                           EXIT
                        ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0
                           ::oCbxFormaPago:nIndex:= 1
                        ENDIF
                     ENDIF
                 NEXT
              ELSE
                 ::oED_RFC:SetFocus(.T.)
                 RETURN .F.
              ENDIF
         END WITH
      ELSE
         IF cID_Caja!="01"
            IF lRefacturar
               ::oED_TotalVentaOG:Value:= ventasfac->TOTAL
            ELSE
               ::oED_TotalVentaOG:Value:= ventasfac->SALDO_FAC
            ENDIF
         ELSE
            IF lRefacturar
               ::oED_TotalVentaOG:Value:= ventasfac->TOTAL
            ELSE
               ::oED_TotalVentaOG:Value:= ventasfac->SALDO_FAC
            ENDIF
            IF ventasfac->tipo_tarjeta="Debito"
               ::oCbxFormaPago:nIndex:= 18
            ELSEIF ventasfac->tipo_tarjeta="Credito"
               ::oCbxFormaPago:nIndex:= 4
            ELSE
               ::oCbxFormaPago:nIndex:= 1
            ENDIF
         ENDIF
         ::oED_TotalVentaOG:Refresh()
      ENDIF
   ENDIF
   ::oED_TotalVentaOG:lEnabled:= .T.

RETURN .T.

//------------------------------------------------------------------------------
METHOD ImportarVentasOG( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,nIVA,nImporte,xTimeOut,nFolioFactura,cID_Caja
   LOCAL cTiempo, aDetalle, cSalida, cFechaVenta, nCuenta

   WaitOn( "Conectando a Oregano Gourmnet.." )
   IF ! ChkConnection( Self )
      WaitOff()
      RETURN .F.
   ENDIF
   IF Upper(GetComputerName())="PEDIDOSB1-PC"
      cID_Caja:= ::aCajas[ 2, 1]
   ELSE
      cID_Caja:= ::aCajas[::oCbxCajas:nIndex, 1]
   ENDIF
   nCuenta := Val( ::oED_FolioVenta:Value )
   cFechaVenta := DToC( ::oED_FechaVenta:Value )
   WaitOn( "Grabando Factura.." )
   IF ::oCbxTipoConsumo:Value == "Consumo" .OR. ;
      ::oCbxTipoConsumo:Value == "Detallado"
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            ::GrabarConsumoOG()
            AppData:oMySQLMain:CommitTrans()
            WaitOff()
      RECOVER
            WaitOff()
            MsgStop( "Ha ocurrido un Error en el Servidor, Capturar la Venta.."+ CRLF +;
                     "Vuelva aplicar en unos momentos..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
      ::CalculaTotal( .T. )
      ::lExisteVenta:= .T.
   ELSE
      IF ::oCbxTipoConsumo:Value == "Cafe"
         cSQLQuery := "SELECT * FROM detxmesh WHERE " + ;
                      "fecha='" + cFechaVenta + "' AND " + ;
                      "cajas='" + cID_Caja + "' AND " + ;
                      "cuenta=" + AllTrim( Str(nCuenta) )
         IF ! ADSRunSQL( "DETALLE", cSQLQuery,, AppData:oAdsDSMain:hConnect )
            WaitOff()
            MsgStop( "NO EXISTEN PRODUCTOS EN LA VENTA.., POR FAVOR VERIFIQUE EL FOLIO", "OreganoGoourmet" )
            RETURN .F.
         ENDIF
         DBSelectArea("detalle");DBGoTop()
         DO WHILE !Eof()
            cSQLQuery := "SELECT * FROM catprodu WHERE "+;
                         "producto='" +AllTrim(detalle->PRODUCTO) + "'"
            IF ADSRunSQL( "productos", cSQLQuery,, AppData:oAdsDSMain:hConnect )
               DBSelectArea("productos"); DBGoTop()
               IF !Empty(AllTrim(productos->CLAVE_SAT))
                  DBSelectArea("detalle")
                  ::GrabarDetalleOG()
               ENDIF
            ENDIF
            DBSelectArea("detalle");DbSkip()
         ENDDO
         ::CalculaTotal( .T. )
      ENDIF
   ENDIF
   WaitOff()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarConsumoOG() CLASS TFormFacturasOG
   LOCAL nFolioFactura,cSQLQuery,aItem,nIVA,oEmpresa,nImporte
   LOCAL nSubTotal, aLastFolios, nFolio, nLen, aFolios, nLastFolio, nPrecioIVA

  WaitOn("Grabando datos en sistema..", "Oregano, Software")
   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
   IF !Empty( AllTrim( ::oNE_ClaveCliente:Value ) )
      cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                   "nif='"  + AllTrim(::oED_RFC:Value) + "' AND "+;
                  "id_cliente='" + AllTrim( ::oNE_ClaveCliente:Value ) + "'"
   ELSE
      cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                   "nif='" + AllTrim(::oED_RFC:Value) + "'"
   ENDIF
   WITH OBJECT ::oSQLClientes
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= cSQLQuery
      :Close()
      :lOpen := .T.
   END WITH
   IF ::oSQLClientes:RecCount()==0
      MsgStop("NO EXISTE EL RFC EN EL CATALOGO DE CLIENTES")
      RETURN .F.
   ENDIF
   ::oNE_CodeCliente:Value  := ::oSQLClientes:id_cliente
   ::oNE_NombreCliente:Value := ::oSQLClientes:nombre_cliente
   ::oNE_Domicilio:Value := ::oSQLClientes:domicilio
   ::oNE_Colonia:Value  := ::oSQLClientes:colonia
   ::oNE_CP:Value := ::oSQLClientes:cod_postal
   ::oNE_Localidad:Value := ::oSQLClientes:localidad
   ::oNE_Municipio:Value := ::oSQLClientes:municipio
   ::oNE_Estado:Value   := ::oSQLClientes:estado
   ::oNE_Pais:value     := ::oSQLClientes:pais
   ::lRfcOk             := .T.
   ::cID_Cliente        := ::oSQLClientes:id_cliente
   ::oNE_ClaveCliente:Value := ::oSQLClientes:id_cliente

   cSQLQuery := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   oEmpresa := AppData:oMySQLMain:Query( cSQLQuery )
   oEmpresa:Open()
   IF ::oSQLHistorico:lOnAppend()
      ::oSQLEmpresas:refresh()
      nFolioFactura := ::oSQLEmpresas:FOL_FACTURAS + 1
      nLastFolio := 0
      cSQLQuery := "SELECT id_empresa,folio_factura FROM facturas_historico " + ;
                   "WHERE id_empresa='" + AppData:cIDCompany + "' " + ;
                   "ORDER BY id_empresa,folio_factura"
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
      ::oSQLEmpresas:FOL_FACTURAS := nFolioFactura
      ::oSQLEmpresas:Update()
      ::oSQLHistorico:id_empresa:= AppData:cIDCompany
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
      ENDIF
      ::oSQLHistorico:fecha_factura:= ::oED_FechaFactura:Value
      ::oSQLHistorico:hora_factura:= Time()
      ::oSQLHistorico:id_cliente := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:rfc_cliente:= ::oED_RFC:Value
      ::oSQLHistorico:estatus:= "P"
      ::oSQLHistorico:send_email:= "N"
      ::oSQLHistorico:vigente:= "S"
      ::oSQLHistorico:tipo_cfdi:= "Normal"
      ::oSQLHistorico:fecha_venta:= CToD(ventasfac->FECHA)
      ::oSQLHistorico:total_venta:= ventasfac->TOTAL
      ::oSQLHistorico:clave_caja:= ventasfac->CAJAS
      ::oSQLHistorico:folio_venta:= ventasfac->cuenta
      IF ::oSQLEmpresas:iva > 0
         ::oSQLHistorico:iva_porciento:= ::oSQLEmpresas:iva
      ELSE
         ::oSQLHistorico:iva_porciento:= 16
      ENDIF
      IF ::oSQLClientes:RecCount()>0
         ::oSQLHistorico:nom_cliente := ::oSQLClientes:nombre_cliente
         ::oSQLHistorico:dom_cliente := ::oSQLClientes:domicilio
         ::oSQLHistorico:num_int_cliente := ""
         ::oSQLHistorico:num_ext_cliente := ""
         ::oSQLHistorico:col_cliente := ::oSQLClientes:colonia
         ::oSQLHistorico:codpos_cliente := ::oSQLClientes:cod_postal
         ::oSQLHistorico:loc_cliente := ::oSQLClientes:localidad
         ::oSQLHistorico:mun_cliente := ::oSQLClientes:municipio
         ::oSQLHistorico:edo_cliente := ::oSQLClientes:estado
      ENDIF
      ::oSQLHistorico:Update()
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                  "FROM facturas_detalle AS detalle " + ;
                  "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                  "WHERE detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' " + ;
                  "AND detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            WaitOff()
            MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
               :cLastError, "Error de conexion.." )
            RETURN NIL
         ENDIF
      ENDIF
   END WITH
   IF ::oCbxTipoConsumo:Value == "Consumo" .OR. ;
      ::oCbxTipoConsumo:Value=="Detallado"
      IF ::oSQLEmpresas:iva > 0
         nIVA:=  1 + ( ::oSQLEmpresas:iva / 100 )
         nImporte:= ::oED_TotalVentaOG:value / nIVA
         nPrecioIVA:= nImporte
      ELSE
         nPrecioIVA:= ::oED_TotalVentaOG:value
      ENDIF
   ELSE
      nPrecioIVA:= ::oED_TotalVentaOG:value
      nIVA:=  0
      nImporte:= ::oED_TotalVentaOG:value
   ENDIF
   WITH OBJECT ::oSQLItems
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM cat_articulos WHERE id_item='CONSU-00'"
        :lOpen:= .T.
   END WITH
   WaitOff()
   IF ::oSQLItems:RecCount()=0
      MsgStop("ES NECESARIO CAPTURAR EL PRODUCTO O CONCEPTO EN EL CATALOGO"+CRLF+;
              "<CONSU-00> CONSUMO DE ALIMENTOS Unidad=H48 Clave=90101501")
      RETURN .F.
   ENDIF
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa:= ::oSQLHistorico:id_empresa
   ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
   ::oSQLDetalle:fecha_factura:= ::oSQLHistorico:fecha_factura

   IF ::oCbxTipoConsumo:Value == "Consumo" .OR. ;
      ::oCbxTipoConsumo:Value=="Detallado"
      ::oSQLDetalle:tipo_iva:= "IVA Incluido"
   ELSE
      ::oSQLDetalle:tipo_iva:= "Sin IVA"
   ENDIF
   ::oSQLDetalle:id_item:= ::oSQLItems:id_item
   ::oSQLDetalle:nom_item:= ::oSQLItems:nombre_item
   ::oSQLDetalle:unidad:= ::oED_Unidad:cText
   ::oSQLDetalle:unidad_sat:= ::oSQLItems:unidad_sat
   ::oSQLDetalle:clave_sat:= ::oSQLItems:clave_sat
   ::oSQLDetalle:cantidad:= 1
   ::oSQLDetalle:precio:= ::oED_TotalVentaOG:value
   ::oSQLDetalle:precio_iva:= nPrecioIVA
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:subtotal:= ::oED_TotalVentaOG:value
   ::oSQLDetalle:total:= ::oED_TotalVentaOG:value

   ::oSQLDetalle:descto1:= 0
   ::oSQLDetalle:descuento:= 0
   ::oSQLDetalle:subtotal_descuentos:= 0

   nIVA:= ::oED_TotalVentaOG:Value-nPrecioIVA

   ::oSQLDetalle:subtotal_coniva:= nPrecioIVA
   ::oSQLDetalle:iva_importe:= nIVA
   ::oSQLDetalle:iva_porciento:= ::oSQLEmpresas:IVA
   ::oSQLDetalle:Update()

   WaitOff()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalleOG( cTipoConsumo ) CLASS TFormFacturasOG
//------------------------------------------------------------------------------
   LOCAL cSQLQuery,nIVA,nImporte,cFolioFactura,lHayProducto,aReglones
   LOCAL nPrecioIVA,nFolioFactura,nLastFolio,aLastFolios,aFolios,nLen,aUnidades

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
   ::oSQLEmpresas:refresh()
   IF ::oSQLHistorico:lOnAppend()
      nFolioFactura:= ::oSQLEmpresas:FOL_FACTURAS + 1
      nLastFolio:= 0
      cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_historico "+;
                  "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                  "ORDER BY id_empresa,folio_factura"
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
      ::oSQLHistorico:ID_EMPRESA:= AppData:cIDCompany
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
      ENDIF
      ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
      ::oSQLHistorico:HORA_FACTURA:= Time()
      ::oSQLHistorico:ID_CLIENTE := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:RFC_CLIENTE:= ::oED_RFC:Value
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
      ::oSQLHistorico:ESTATUS:= "P"
      ::oSQLHistorico:SEND_EMAIL:= "N"
      ::oSQLHistorico:VIGENTE:= "S"
      ::oSQLHistorico:FECHA_VENTA:= ::oED_FechaVenta:Value
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:IVA_PORCIENTO:= 0
      ::oSQLHistorico:IVA:= 0

      ::oSQLHistorico:fecha_venta:= CToD(ventasfac->FECHA)
      ::oSQLHistorico:total_venta:= ventasfac->TOTAL
      ::oSQLHistorico:clave_caja:= ventasfac->CAJAS
      ::oSQLHistorico:folio_venta:= ventasfac->cuenta

      IF ::oSQLClientes:RecCount() > 0
         ::oSQLHistorico:nom_cliente := ::oSQLClientes:nombre_cliente
         ::oSQLHistorico:dom_cliente := ::oSQLClientes:domicilio
         ::oSQLHistorico:num_int_cliente := ""
         ::oSQLHistorico:num_ext_cliente := ""
         ::oSQLHistorico:col_cliente := ::oSQLClientes:colonia
         ::oSQLHistorico:codpos_cliente:= ::oSQLClientes:cod_postal
         ::oSQLHistorico:loc_cliente := ::oSQLClientes:localidad
         ::oSQLHistorico:mun_cliente := ::oSQLClientes:municipio
         ::oSQLHistorico:edo_cliente := ::oSQLClientes:estado
      ENDIF
      ::oSQLHistorico:Update()
   ENDIF
   WITH OBJECT ::oSQLItems
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM cat_articulos WHERE clave_sat='" + AllTrim(productos->CLAVE_SAT) + "'"
        :lOpen:= .T.
   END WITH
   ::oSQLItems:GoTop()
   cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
               "id_unidad='"+::oSQLItems:unidad_sat+ "'"
   aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)

   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa:= ::oSQLHistorico:id_empresa
   ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
   ::oSQLDetalle:fecha_factura:= ::oSQLHistorico:fecha_factura
   ::oSQLDetalle:id_item:= ::oSQLItems:id_item
   ::oSQLDetalle:nom_item:= ::oSQLItems:nombre_item
   ::oSQLDetalle:unidad_sat:= ::oSQLItems:unidad_sat
   ::oSQLDetalle:clave_sat:= ::oSQLItems:clave_sat
   ::oSQLDetalle:tipo_iva:= "Sin IVA"
   ::oSQLDetalle:unidad:= productos->UNIDAD
   ::oSQLDetalle:cantidad:= detalle->CANTIDAD
   ::oSQLDetalle:precio:= detalle->P_VENTA
   ::oSQLDetalle:subtotal:= ( detalle->P_VENTA * detalle->CANTIDAD )
   ::oSQLDetalle:total:= ( detalle->P_VENTA * detalle->CANTIDAD )
   ::oSQLDetalle:precio_iva:= 0
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:descto1:= 0
   ::oSQLDetalle:descuento:= 0
   ::oSQLDetalle:subtotal_descuentos:= 0
   ::oSQLDetalle:subtotal_coniva:= 0
   ::oSQLDetalle:iva_importe:= 0
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImportarTotalOGTouch( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,oSQLClaves,lRefacturar,cPassword,cKeyWord,nReglon
   LOCAL oSQLPagos,lPedirFormaPago,nFacturar,nSaldoIndex,nTotFacturado,nTotVenta
   LOCAL lFacturaSaldo,oSQLEmitidas,nLenFields,nPosField,nField,cNameField
   LOCAL lAutorizar,cConcepto

   cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
               "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "' AND "+ ;
               "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
               "left(sta_cobrada,7)='Cobrado'"
   WITH OBJECT ::oSQLMesas
      :oDataSource:= AppData:oDSOreGTouch
      :cSelect:= cSQLQuery
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.           //CARLOS730816
      ENDIF
   END WITH
   IF ::oSQLMesas:RecCount() > 0
      IF ::oSQLMesas:STA_VENTA!= "COBRADA" .AND. ::oSQLMesas:STA_VENTA!= "EFECTIVO"
         MsgAlert("LA CUENTA NO HA SIDO COBRADA, ES NECESARIO PRIMERO CERRAR LA CUENTA","CFDI 3.3")
         RETURN .F.
      ENDIF
      nTotFacturado:= ::oSQLMesas:TOT_FACTURADO
      nTotVenta:= ::oSQLMesas:TOT_VENTA
      IF ::oSQLMesas:TOT_FACTURADO == ::oSQLMesas:TOT_VENTA
         IF MsgNoYes( "La Venta de Oregano-Gourmet ya se encuentra facturada"+CRLF+;
                      "en su Totalidad, Desea ReFacturar la Cuenta",;
                      "CFDI-OreganoGourmet" )
            lAutorizar:= .F.
            WITH OBJECT TFormPassword():New(Self)
                 :ShowModal()
                 IF :nModalResult == mrOK
                    cKeyWord:= AllTrim(:oEditPassword:Value)
                    lAutorizar:= .T.
                 ENDIF
            END WITH
            lRefacturar:= .F.
            IF lAutorizar
               IF !Empty(AllTrim(cKeyWord))
                  cSQLQuery:= "SELECT * FROM usuarios"
                  oSQLClaves:= AppData:oDSOreGTouch:Query( cSQLQuery )
                  oSQLClaves:Open()
                  oSQLClaves:GoTop()
                  DO WHILE !oSQLClaves:EoF()
                     IF oSQLClaves:nip!=NIL
                        cPassword:= Decryptar256( oSQLClaves:nip, 22, ConexionClave( 5 ) ) //AllTrim(oSQLClaves:nip)
                        IF AllTrim(cKeyWord)==Alltrim(cPassword)
                           IF oSQLClaves:tipo_usuario =="Gerente" .OR. oSQLClaves:tipo_usuario=="Supervisor"
                              lRefacturar:= .T.
                           ENDIF
                        ENDIF
                     ENDIF
                     oSQLClaves:Skip()
                  ENDDO
               ENDIF
            ENDIF
         ELSE
            RETURN .F.
         ENDIF
         IF lRefacturar
            ::ReFacturarVenta()
            RETURN .T.
         ELSE
            RETURN .F.
         ENDIF
      ELSE
         IF nTotFacturado>0
            cSQLQuery:= "SELECT * FROM mesas_formas_pago WHERE "+;
                        "id_empresa='"+::oSQLMesas:id_empresa+"' AND "+;
                        "fecha_venta='"+DToS(::oSQLMesas:fecha_venta)+"' AND "+;
                        "folio_venta='"+AllTrim(str(::oSQLMesas:folio_venta))+"' AND "+;
                        "folio_unique='"+AllTrim(str(::oSQLMesas:id_unique))+"'"
            oSQLPagos:= AppData:oDSOreGTouch:Query(cSQLQuery)
            oSQLPagos:nCursorLocation:= adUseClient
            oSQLPagos:nCursorType:= adOpenDynamic
            oSQLPagos:nLockType:= adLockOptimistic
            oSQLPagos:Open()
            IF oSQLPagos:RecCount()>0
               IF ! ::SeguirFacturandoVariosPagos(oSQLPagos)
                  ::oED_RFC:SetFocus(.T.)
                  RETURN .F.
               ENDIF
               ::oED_TotalVentaOG:Refresh()
               ::oED_FolioVenta:Cargo:= ::oED_TotalVentaOG:Value
               RETURN .T.
            ELSE
               IF ! ::SeguirFacturandoSaldo(@nFacturar)
                  ::oED_RFC:SetFocus(.T.)
                  RETURN .F.
               ELSE
                  ::oED_FolioVenta:Cargo:= ::oED_TotalVentaOG:Value
                  RETURN .T.
               ENDIF
            ENDIF
            ::oED_TotalVentaOG:Value:= nFacturar
            ::oED_TotalVentaOG:Refresh()
            ::oED_FolioVenta:Cargo:= nFacturar
            RETURN .T.
         ELSE
            lRefacturar:= .T.
         ENDIF
      ENDIF
      ::oED_TotalVentaOG:Value:= ::oSQLMesas:TOT_VENTA - ::oSQLMesas:TOT_FACTURADO
      ::oED_TotalVentaOG:Refresh()
      ::oED_FolioVenta:Cargo:= ::oSQLMesas:TOT_VENTA - ::oSQLMesas:TOT_FACTURADO
      lPedirFormaPago:= .F.
      cSQLQuery:= "SELECT * FROM mesas_formas_pago WHERE "+;
                  "id_empresa='"  + ::oSQLMesas:id_empresa+"' AND "+;
                  "fecha_venta='" + DToS(::oSQLMesas:fecha_venta)+"' AND "+;
                  "folio_venta='" + AllTrim(str(::oSQLMesas:folio_venta))+"' AND "+;
                  "folio_unique='"+ AllTrim(str(::oSQLMesas:id_unique))+"'"
      oSQLPagos:= AppData:oDSOreGTouch:Query(cSQLQuery)
      oSQLPagos:nCursorLocation:= adUseClient
      oSQLPagos:nCursorType:= adOpenDynamic
      oSQLPagos:nLockType:= adLockOptimistic
      oSQLPagos:Open()
      IF oSQLPagos:RecCount() > 1
         lPedirFormaPago:= .T.
      ENDIF
      IF lPedirFormaPago
         ::oMemDSPagos:= TMemDataSet():Create( Self )
         ::oMemDSPagos:GetStructFrom(oSQLPagos)
         ::oMemDSPagos:Open()
         oSQLPagos:GoTop()
         nLenFields:= oSQLPagos:FieldCount()
         DO WHILE ! oSQLPagos:Eof()
             ::oMemDSPagos:AddNew()
             FOR nField:= 1 TO nLenFields
                 cNameField:= oSQLPagos:FieldName( nField )
                 nPosField:= ::oMemDSPagos:FieldPos( cNameField )
                 IF nPosField > 0
                    ::oMemDSPagos:FieldPut( nPosField, oSQLPagos:FieldGet( nField ) )
                 ENDIF
             NEXT nField
             ::oMemDSPagos:Update()
             oSQLPagos:Skip()
         ENDDO

         WITH OBJECT TFormPagosMixto():New(Self)
              ::oMemDSPagos:GoTop()
              DO WHILE ! ::oMemDSPagos:EOF()
                 AAdd( :oBrwPagosTiques:aArrayData, ;
                       { ::oMemDSPagos:id_mesa,;
                         ::oMemDSPagos:folio_venta, ;
                         ::oMemDSPagos:tot_efectivo, ;
                         ::oMemDSPagos:tot_tarjetas, ;
                         ::oMemDSPagos:tot_cheques, ;
                         ::oMemDSPagos:tot_transfer, ;
                         0, ;
                         "N", ;
                         IF( !Empty(::oMemDSPagos:tipo_tarjeta),;
                              ::oMemDSPagos:tipo_tarjeta, ;
                              ::oMemDSPagos:forma_pago), ;
                         ::oMemDSPagos:numero_cuenta, ;
                         ::oMemDSPagos:tot_facturado, ;
                         ::oMemDSPagos:id_pago } )
                 ::oMemDSPagos:Skip()
              ENDDO
              :ShowModal()
              IF :nModalResult==mrOK
                 FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
                     IF :oBrwPagosTiques:aArrayData[nReglon,8]=="S"
                        IF :oBrwPagosTiques:aArrayData[nReglon,3]>0 // EFECTIVO
                           ::oCbxFormaPago:nIndex:= 1
                        ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0 // TARJETAS
                           IF :oBrwPagosTiques:aArrayData[nReglon,9]=="Debito"
                              ::oCbxFormaPago:nIndex:= 18
                           ELSEIF :oBrwPagosTiques:aArrayData[nReglon,9]=="Credito"
                              ::oCbxFormaPago:nIndex:= 4
                           ENDIF
                        ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // CHEQUES
                           ::oCbxFormaPago:nIndex:= 2
                        ELSEIF :oBrwPagosTiques:aArrayData[nReglon,6]>0 // TRANSFERENCIAS
                           ::oCbxFormaPago:nIndex:= 3
                        ENDIF
                        ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,7]
                        ::oMemDSPagos:GoTop()
                        DO WHILE !::oMemDSPagos:EoF()
                           IF :oBrwPagosTiques:aArrayData[nReglon,12]==::oMemDSPagos:id_pago
                              ::oMemDSPagos:Edit()
                              ::oMemDSPagos:tot_facturado:= :oBrwPagosTiques:aArrayData[nReglon,7]
                              ::oMemDSPagos:nombre_mesero:= "*FACTURAR*"
                              ::oMemDSPagos:UpDate()
                              IF ::oMemDSPagos:numero_cuenta!=NIL .AND. ;
                                 !Empty(::oMemDSPagos:numero_cuenta)
                                 // ::oED_CuentaDePago:Value:= ::oMemDSPagos:numero_cuenta
                              ENDIF
                           ENDIF
                           ::oMemDSPagos:Skip()
                        ENDDO
                        EXIT
                     ENDIF
                 NEXT
              ELSE
                 ::oED_RFC:SetFocus(.T.)
                 RETURN .F.
              ENDIF
         END WITH
      ELSE
         IF ::oSQLMesas:tipo_tarjeta=="Debito"
            ::oCbxFormaPago:nIndex:= 18
         ELSEIF ::oSQLMesas:tipo_tarjeta=="Credito"
            ::oCbxFormaPago:nIndex:= 4
         ELSEIF ::oSQLMesas:tot_cheque > 0
            ::oCbxFormaPago:nIndex:= 2
         ELSEIF ::oSQLMesas:tot_transfer > 0
            ::oCbxFormaPago:nIndex:= 3
         ELSE
            ::oCbxFormaPago:nIndex:= 1
         ENDIF
      ENDIF  // AQUI PEDIR FORMA DE PAGO
      ::oBtnImportarVenta:lEnabled:= .T.
   ELSE
      MsgStop( "EL FOLIO DE VENTA..<NO EXISTE>.."+CRLF+;
               "SI ESTA SEGURO DE TECLEAR BIEN EL FOLIO.. ENTONCES.."+CRLF+;
               "LA VENTA SE ENCUENTRA **CANCELADA** YA SEA DIRECTAMENTE o TRASPASO DE MESAS", "Oregano-Software")
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD ImportarVentasOGTouch( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,nIVA,nTotFacturado,xTimeOut,nFolioFactura,cID_Caja
   LOCAL cTiempo,aDetalle,cSalida,cFechaVenta,nCuenta,oSQLVentasOG,oSQLMesasH

   WaitOn( "Grabando Factura.." )
   IF ::oCbxTipoConsumo:Value == "Consumo"
      ::GrabarConsumoOGTouch()
   ELSE
      IF ::oCbxTipoConsumo:Value == "Detallado"
         cSQLQuery:= "SELECT det.*,item.* FROM mesas_itemshis AS det "+;
                     "LEFT JOIN productos_carta AS item ON det.id_producto = item.id_producto " + ;
                     "WHERE "+;
                     "det.folio_venta='" + AllTrim(::oED_FolioVenta:Value) + "' AND "+;
                     "det.fecha_venta='"+DToS(::oED_FechaVenta:Value) +"'"
         oSQLDetalleCafe:= AppData:oDSOreGTouch:Query( cSQLQuery )
         oSQLDetalleCafe:nCursorLocation:= adUseClient
         oSQLDetalleCafe:nCursorType:= adOpenDynamic
         oSQLDetalleCafe:nLockType:= adLockOptimistic
         oSQLDetalleCafe:Open()
         IF oSQLDetalleCafe:RecCount()==0
            MsgStop( "NO EXISTEN PRODUCTOS EN LA NOTA VENTA.., POR FAVOR VERIFIQUE EL FOLIO", "OreganoGoourmet" )
            RETURN .F.
         ENDIF
         oSQLDetalleCafe:GoTop()
         DO WHILE !oSQLDetalleCafe:EOF()
            ::GrabarDetalleTouch()
            oSQLDetalleCafe:Skip()
         ENDDO
      ELSEIF ::oCbxTipoConsumo:Value == "Cafe"
        cSQLQuery:= "SELECT det.*,item.* FROM mesas_itemshis AS det "+;
                    "LEFT JOIN productos_carta AS item ON det.id_producto = item.id_producto " + ;
                    "WHERE "+;
                    "det.folio_venta='" + AllTrim(::oED_FolioVenta:Value) + "' AND "+;
                    "det.fecha_venta='"+DToS(::oED_FechaVenta:Value) +"'"
         oSQLDetalleCafe:= AppData:oDSOreGTouch:Query( cSQLQuery )
         oSQLDetalleCafe:nCursorLocation:= adUseClient
         oSQLDetalleCafe:nCursorType:= adOpenDynamic
         oSQLDetalleCafe:nLockType:= adLockOptimistic
         oSQLDetalleCafe:Open()
         IF oSQLDetalleCafe:RecCount()==0
            MsgStop( "NO EXISTEN PRODUCTOS EN LA NOTA VENTA.., POR FAVOR VERIFIQUE EL FOLIO", "OreganoGoourmet" )
            RETURN .F.
         ENDIF
         oSQLDetalleCafe:GoTop()
         DO WHILE !oSQLDetalleCafe:EOF()
            ::GrabarDetalleTouch()
            oSQLDetalleCafe:Skip()
         ENDDO
      ENDIF
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                 "FROM facturas_detalle AS detalle " + ;
                 "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                 "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                 "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
   END WITH
   ::CalculaTotal( .T. )
   WaitOff()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarConsumoOGTouch() CLASS TFormFacturasOG
   LOCAL nFolioFactura,cSQLQuery,aItem,nIVA,oEmpresa,nImporte,cConcepto
   LOCAL nSubTotal, aLastFolios, nFolio, nLen, aFolios, nLastFolio, nPrecioIVA

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
   IF !Empty( AllTrim( ::oNE_ClaveCliente:Value ) )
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
                   "id_cliente='" + AllTrim( ::oNE_ClaveCliente:Value ) + "'"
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
   cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   oEmpresa:= AppData:oMySQLMain:Query( cSQLQuery )
   oEmpresa:Open()
   WaitOff()
   IF ::oSQLHistorico:lOnAppend()
      ::oSQLEmpresas:refresh()
      nFolioFactura := ::oSQLEmpresas:FOL_FACTURAS + 1
      nLastFolio := 0
      cSQLQuery := "SELECT id_empresa,folio_factura FROM facturas_historico " + ;
                   "WHERE id_empresa='" + AppData:cIDCompany + "' " + ;
                   "ORDER BY id_empresa,folio_factura"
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
      ::oSQLEmpresas:FOL_FACTURAS := nFolioFactura
      ::oSQLEmpresas:Update()
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
      ENDIF
      // ::oSQLHistorico:FOLIO_FACTURA:= StrZero(nFolioFactura,8)
      ::oSQLHistorico:ID_EMPRESA:= AppData:cIDCompany
      ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
      ::oSQLHistorico:HORA_FACTURA:= Time()
      ::oSQLHistorico:ID_CLIENTE := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:RFC_CLIENTE:= ::oED_RFC:Value
      ::oSQLHistorico:ESTATUS:= "P"
      ::oSQLHistorico:SEND_EMAIL:= "N"
      ::oSQLHistorico:VIGENTE:= "S"
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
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
      dFecha_Global:= ::oSQLHistorico:fecha_factura
      xFolio_Global:= ::oSQLHistorico:folio_factura
      cEmpresa_Global:= AppData:cIDCompany
   ENDIF
   ::oSQLDetalle:Close()
   WITH OBJECT ::oSQLDetalle
        :oDataSource := AppData:oMySQLMain
        :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                     "FROM facturas_detalle AS detalle " + ;
                     "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                     "WHERE detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' " + ;
                     "AND detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
        :lOpen := .T.
   END WITH
   nIVA:=  1 + ( ::oSQLEmpresas:IVA / 100 )
   nImporte:= ::oED_TotalVentaOG:value / nIVA
   nPrecioIVA:= nImporte
   WITH OBJECT ::oSQLItems
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM cat_articulos WHERE id_item='CONSU-00'"
        :lOpen:= .T.
   END
   WaitOff()
   cConcepto:= ::oSQLItems:nombre_item
   IF ::oSQLEmpresas:nif=="MESC730816NV7" .OR. ;
      ::oSQLEmpresas:nif=="GACY6803046K3" .OR. ;
      ::oSQLEmpresas:nif=="FNO051121AS1"
      cConcepto:= cConcepto + " FOLIO:" + ::oED_FolioVenta:Value
   ENDIF
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa:= ::oSQLHistorico:id_empresa
   ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
   ::oSQLDetalle:fecha_factura:= ::oSQLHistorico:fecha_factura
   ::oSQLDetalle:id_item:= ::oSQLItems:id_item
   ::oSQLDetalle:nom_item:= cConcepto
   ::oSQLDetalle:unidad:= ::oED_Unidad:cText
   ::oSQLDetalle:unidad_sat:= ::oSQLItems:unidad_sat
   ::oSQLDetalle:clave_sat:= ::oSQLItems:clave_sat
   ::oSQLDetalle:tipo_iva:= "IVA Incluido"
   ::oSQLDetalle:cantidad:= 1
   ::oSQLDetalle:precio:= ::oED_TotalVentaOG:value
   ::oSQLDetalle:precio_iva:= nPrecioIVA
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:subtotal:= ::oED_TotalVentaOG:value
   ::oSQLDetalle:total:= ::oED_TotalVentaOG:value
   ::oSQLDetalle:descto1:= 0
   ::oSQLDetalle:descuento:= 0
   ::oSQLDetalle:subtotal_descuentos:= 0
   nIVA:= ::oED_TotalVentaOG:Value-nPrecioIVA
   ::oSQLDetalle:subtotal_coniva:= nPrecioIVA
   ::oSQLDetalle:iva_importe:= nIVA
   ::oSQLDetalle:iva_porciento:= ::oSQLEmpresas:IVA
   ::oSQLDetalle:habitacion:= ::oED_FolioVenta:Value
   ::oSQLDetalle:matricula_alumno:= "Consumo"
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalleTouch() CLASS TFormFacturasOG
//------------------------------------------------------------------------------
   LOCAL cSQLQuery,nIVA,nImporte,cFolioFactura,lHayProducto,aReglones
   LOCAL nPrecioIVA,nFolioFactura,nLastFolio,aLastFolios,aFolios,nLen,aUnidades,oSQLItemSAT
   LOCAL lExisteItem,nCantidad

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
   ::oSQLEmpresas:refresh()
   IF ::oSQLHistorico:lOnAppend()
      nFolioFactura:= ::oSQLEmpresas:FOL_FACTURAS + 1
      nLastFolio:= 0
      cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_historico "+;
                  "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                  "ORDER BY id_empresa,folio_factura"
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
      ::oSQLHistorico:ID_EMPRESA:= AppData:cIDCompany
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
      ENDIF
      ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
      ::oSQLHistorico:HORA_FACTURA:= Time()
      ::oSQLHistorico:ID_CLIENTE := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:RFC_CLIENTE:= ::oED_RFC:Value
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
      ::oSQLHistorico:ESTATUS:= "P"
      ::oSQLHistorico:SEND_EMAIL:= "N"
      ::oSQLHistorico:VIGENTE:= "S"
      ::oSQLHistorico:FECHA_VENTA:=  ::oED_FechaVenta:Value
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:IVA_PORCIENTO:= 0
      ::oSQLHistorico:IVA:= 0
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
      dFecha_Global:= ::oSQLHistorico:fecha_factura
      xFolio_Global:= ::oSQLHistorico:folio_factura
      cEmpresa_Global:= AppData:cIDCompany
   ENDIF
   WITH OBJECT ::oSQLItems
        :Close()
        :oDataSource:= AppData:oDSOreGTouch
        :cSelect:= "SELECT * FROM productos_carta WHERE "+;
                   "id_producto='" + AllTrim(oSQLDetalleCafe:id_producto) + "'"
        :lOpen:= .T.
   END WITH
   ::oSQLItems:GoTop()
   cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
               "id_unidad='"+AllTrim(::oSQLItems:unidad_sat)+ "'"
   aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
   lExisteItem:= .F.
   ::oSQLDetalle:GoTop()
   DO WHILE !::oSQLDetalle:Eof()
      IF ::oSQLDetalle:id_item == ::oSQLItems:id_producto
         lExisteItem:= .T.
         EXIT
      ENDIF
      ::oSQLDetalle:Skip()
   ENDDO
   IF lExisteItem
      nCantidad:= ::oSQLDetalle:cantidad + oSQLDetalleCafe:CANTIDAD
      ::oSQLDetalle:Edit()
      ::oSQLDetalle:cantidad:= nCantidad
      ::oSQLDetalle:subtotal:= ( oSQLDetalleCafe:PRECIO_VENTA * nCantidad )
      ::oSQLDetalle:total:= ( oSQLDetalleCafe:PRECIO_VENTA * nCantidad )
      ::oSQLDetalle:precio_iva:= oSQLDetalleCafe:PRECIO_UNITARIO
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal_descuentos:= 0
      ::oSQLDetalle:subtotal_coniva:= 0
      ::oSQLDetalle:iva_importe:= 0
      ::oSQLDetalle:matricula_alumno:= "Detalle"
      ::oSQLDetalle:habitacion:= AllTrim(::oSQLDetalle:habitacion)+","+::oED_FolioVenta:Value
      ::oSQLDetalle:nom_item:= ::oSQLItems:nombre_sat + " FOLIOS: "+ AllTrim(::oSQLDetalle:habitacion)
   ELSE
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= ::oSQLHistorico:id_empresa
      ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
      ::oSQLDetalle:fecha_factura:= ::oSQLHistorico:fecha_factura
      ::oSQLDetalle:id_item:= ::oSQLItems:id_producto
      ::oSQLDetalle:nom_item:= ::oSQLItems:nombre_sat
      ::oSQLDetalle:unidad_sat:= ::oSQLItems:unidad_sat
      ::oSQLDetalle:clave_sat:= ::oSQLItems:clave_sat
      ::oSQLDetalle:unidad:= ::oSQLItems:unidad
      ::oSQLDetalle:tipo_iva:= "Sin IVA"
      ::oSQLDetalle:cantidad:= oSQLDetalleCafe:CANTIDAD
      ::oSQLDetalle:precio:= oSQLDetalleCafe:PRECIO_UNITARIO
      ::oSQLDetalle:subtotal:= ( oSQLDetalleCafe:PRECIO_VENTA * oSQLDetalleCafe:CANTIDAD )
      ::oSQLDetalle:total:= ( oSQLDetalleCafe:PRECIO_VENTA * oSQLDetalleCafe:CANTIDAD )
      ::oSQLDetalle:precio_iva:= oSQLDetalleCafe:PRECIO_UNITARIO
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal_descuentos:= 0
      ::oSQLDetalle:subtotal_coniva:= 0
      ::oSQLDetalle:iva_importe:= 0
      ::oSQLDetalle:habitacion:= ::oED_FolioVenta:Value
      ::oSQLDetalle:matricula_alumno:= "Detalle"
   ENDIF
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD SaveSalesDayOG( nTotalVentas, lFolios, lTieneIVA, cFolios ) CLASS TFormFacturasOG
 LOCAL nFolioFactura,cSQLQuery,aItem,nIVA,nFolioPedido,oEmpresa
 LOCAL nSubTotal,aLastFolios,nFolio,nLen,aFolios

   IF !Empty( AllTrim( ::oNE_ClaveCliente:Value ) )
      cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
                   "nif='"  + ::oED_RFC:Value + "' AND "+;
                   "id_cliente='" + AllTrim( ::oNE_ClaveCliente:Value ) + "'"
   ELSE
      cSQLQuery := "SELECT * FROM cat_clientes WHERE nif='" + AllTrim(::oED_RFC:Value) + "'"
   ENDIF
   WITH OBJECT ::oSQLClientes
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= cSQLQuery
      :Close()
      :lOpen := .T.
   END WITH
   IF ::oSQLClientes:RecCount()==0
      MsgStop( "El cliente no existe en el Catalogo, Por favor Verifique.." )
      RETURN .F.
   ENDIF
   cSQLQuery := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   oEmpresa := AppData:oMySQLMain:Query( cSQLQuery )
   oEmpresa:Open()
   IF ::oSQLHistorico:lOnAppend()
      ::oSQLEmpresas:refresh()
      nFolioFactura := ::oSQLEmpresas:FOL_FACTURAS + 1
      ::oSQLEmpresas:Edit()
      ::oSQLEmpresas:FOL_FACTURAS := nFolioFactura
      ::oSQLEmpresas:Update()
      cSQLQuery := "SELECT id_empresa,folio_factura FROM facturas_historico " + ;
         "ORDER BY id_empresa,folio_factura"
      aLastFolios := AppData:oMySQLMain:QueryArray( cSQLQuery )
      nLen := Len( aLastFolios )
      IF nLen > 0
         FOR EACH aFolios IN aLastFolios
            IF aFolios[ 1 ] == AppData:cIDCompany
               aFolios[ 2 ] := Val( aFolios[ 2 ] )
            ENDIF
         NEXT
         aLastFolios := ASort( aLastFolios,, , {| a1, a2 | a1[ 2 ] < a2[ 2 ] } )
         FOR EACH aFolios IN aLastFolios
            IF aFolios[ 1 ] == AppData:cIDCompany
               nFolioFactura := aFolios[ 2 ]
            ENDIF
         NEXT
      ELSE
         nFolioFactura := 1
      ENDIF
      IF ::oNE_FolioFactura:Value > nFolioFactura
         nFolioFactura := ::oNE_FolioFactura:Value
      ENDIF
      ::oSQLHistorico:ID_CLIENTE := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:RFC_CLIENTE := ::oED_RFC:Value
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
      ENDIF
      ::oSQLHistorico:Update()
   ENDIF
   IF ::oSQLClientes:RecCount()>0
      IF !::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Edit()
      ENDIF
      ::oSQLHistorico:nom_cliente := ::oSQLClientes:nombre_cliente
      ::oSQLHistorico:dom_cliente := ::oSQLClientes:domicilio
      ::oSQLHistorico:num_int_cliente := ""
      ::oSQLHistorico:num_ext_cliente := ""
      ::oSQLHistorico:col_cliente := ::oSQLClientes:colonia
      ::oSQLHistorico:codpos_cliente := ::oSQLClientes:cod_postal
      ::oSQLHistorico:loc_cliente := ::oSQLClientes:localidad
      ::oSQLHistorico:mun_cliente := ::oSQLClientes:municipio
      ::oSQLHistorico:edo_cliente := ::oSQLClientes:estado
      IF ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:UpDate()
      ENDIF
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect := "SELECT detalle.*,items.nombre_item " + ;
         "FROM facturas_detalle AS detalle " + ;
         "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
         "WHERE detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' " + ;
         "AND detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            WaitOff()
            MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
               :cLastError, "Error de conexion.." )
            RETURN NIL
         ENDIF
      ENDIF
   END WITH
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa   := ::oSQLHistorico:id_empresa
   ::oSQLDetalle:folio_factura := ::oSQLHistorico:folio_factura
   ::oSQLDetalle:fecha_factura := ::oSQLHistorico:fecha_factura
   IF lTieneIVA
      nIVA := nTotalVentas - ( nTotalVentas / 1.16 )
   ELSE
      nIVA := 0
   ENDIF
   nSubTotal := nTotalVentas - nIVA
   ::oSQLDetalle:id_item := "VTASPUB"
   ::oSQLDetalle:nom_item := "VENTAS AL PUBLICO EN GENERAL"
   ::oSQLDetalle:descripcion_item := IF( lFolios, cFolios, "" )
   ::oSQLDetalle:unidad := "NO APLICA"
   ::oSQLDetalle:tipo_iva := IF( lTieneIVA, "IVA Incluido", "Sin IVA" )
   ::oSQLDetalle:cantidad := 1
   ::oSQLDetalle:precio := nTotalVentas
   ::oSQLDetalle:precio_iva := nSubTotal
   ::oSQLDetalle:precio_descto := 0
   ::oSQLDetalle:descto1 := 0
   ::oSQLDetalle:descuento := 0
   ::oSQLDetalle:subtotal := nSubTotal
   IF lTieneIVA
      ::oSQLDetalle:iva_importe := nIVA
      ::oSQLDetalle:total := nTotalVentas
   ELSE
      ::oSQLDetalle:iva_importe := 0.00
      ::oSQLDetalle:total := nTotalVentas
   ENDIF
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearPDFConFolio(oSender ) CLASS TFormFacturasOG
  LOCAL lRetorno,cKeyWord,cSQLQuery,cPassword,oSQLClaves

  lRetorno:= .F.
  IF ::oSQLEmpresas:tipo_factura == "OG"
     IF ! ChkConnection( Self )
        WaitOff()
        RETURN .F.
     ENDIF
     /*
     WITH OBJECT TFormPassword():New()
          :ShowModal()
          IF :nModalResult == mrOK
             cKeyWord:= AllTrim(:oEditPassword:Value)
              IF Empty(cKeyWord)
                 RETURN .F.
              ENDIF
             cSQLQuery:= "SELECT * FROM usuarios"
             IF ADSRunSQL( "usuarios", cSQLQuery,, AppData:oAdsDSMain:hConnect )
                DbSelectArea( "usuarios" ); OrdSetFocus( "USUARIO1" ); DBGoTop()
                DO WHILE !EOF()
                   cPassword:= Alltrim( SubStr( ENCRIPTA_OG( usuarios->PASSW, ConexionClave( 6 ) ), 1, 7 ) )
                   IF Left( usuarios->USUARIO, 5 ) == "AUTOR"
                      IF cPassword == cKeyWord
                         lRetorno:= .T.
                         EXIT
                      ENDIF
                   ENDIF
                   DbSkip()
               ENDDO
             ENDIF
          ENDIF
     END WITH
     */
     lRetorno:= .T.
  ELSE
     WITH OBJECT TFormPassword():New()
           :ShowModal()
           IF :nModalResult == mrOK
              cKeyWord:= AllTrim(:oEditPassword:Value)
              IF Empty(cKeyWord)
                 RETURN .F.
              ENDIF
              cSQLQuery:= "SELECT * FROM usuarios"
              oSQLClaves:= AppData:oDSOreGTouch:Query( cSQLQuery )
              oSQLClaves:Open()
              oSQLClaves:GoTop()
              DO WHILE !oSQLClaves:EoF()
                 IF oSQLClaves:nip!=NIL
                    cPassword:= Decryptar256( oSQLClaves:nip, 22, ConexionClave( 5 ) ) //AllTrim(oSQLClaves:nip)
                    IF AllTrim(cKeyWord)==Alltrim(cPassword)
                       IF oSQLClaves:tipo_usuario =="Gerente" .OR. oSQLClaves:tipo_usuario=="Supervisor"
                          lRetorno:= .T.
                          EXIT
                       ENDIF
                    ENDIF
                 ENDIF
                 oSQLClaves:Skip()
              ENDDO
           ENDIF
     END WITH
  ENDIF
  IF !lRetorno
     IF Empty(cPassword)
        RETURN .F.
     ENDIF
     MsgStop("Contraseña incorrecta!")
     RETURN .F.
  ENDIF
   ::Generar_PDF(55,.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD CrearPDF_CFDI( oSender ) CLASS TFormFacturasOG

  ::Generar_PDF(77,.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD Generar_PDF(nConFolio,lOpenPDF) CLASS TFormFacturasOG
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError

   IF lOpenPDF==NIL
      lOpenPDF:= .F.
   ENDIF
   IF nConFolio==NIL
      nConFolio:= 77
   ENDIF
   WaitOn("Generando archivo PDF.. espere por favor")
   cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
   IF ::oSQLHistorico:SERIE!=NIL
      IF !Empty(::oSQLHistorico:SERIE)
         cFileXML:= cDirXML + "\" +;
                     AllTrim( ::oSQLEmpresas:NIF ) + ;
                     AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
      ELSE
         cFileXML:= cDirXML + "\" +;
                     AllTrim( ::oSQLEmpresas:NIF ) + ;
                     AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
      ENDIF
   ELSE
         cFileXML:= cDirXML + "\" +;
                     AllTrim( ::oSQLEmpresas:NIF ) + ;
                     AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
   ENDIF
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
                 "X'" + StringToHex(aCFDI[7]) + "'", ;
                 aCFDI[1], aCFDI[2], aCFDI[3], aCFDI[4],aCFDI[6],aCFDI[5],aCFDI[9],;
                 "T", "S", MemoRead(cFileXML), ::oSQLHistorico:folio_factura,::oSQLHistorico:id_empresa )
      AppData:oMySQLMain:Execute(cString)
      cfdi_destruir( hXML )
   ENDIF
   WITH OBJECT TFacturaPDF():Create()
      :New( cFileXML, cDirPDF, ::oSQLHistorico:PROPINA_VENTA)
      cFilePDF := :cFilePDF
      :oSQLFacturas:= ::oSQLHistorico:Clone()
      :oSQLDetalle:= ::oSQLDetalleMain:Clone()
      IF ::oSQLHistorico:NOTAS!=NIL
         IF !Empty(::oSQLHistorico:NOTAS)
            :cNotasObs:= ::oSQLHistorico:NOTAS
         ENDIF
      ENDIF
      IF nConFolio == 55
         IF ::oSQLHistorico:folio_venta!=NIL
            IF !Empty(::oSQLHistorico:folio_venta)
               :cFolioTicket:= ::oSQLHistorico:folio_venta
            ENDIF
         ENDIF
      ENDIF
      IF ::oSQLHistorico:VIGENTE == "X"
         :lCancelada:= .T.
      ENDIF
      IF ::oSQLHistorico:tipo_comprobante="P"
         :cEsComplemento:= "SI"
      ENDIF
      WaitOff()
      IF :ImprimeFactura()
         :End( .F. )
      ENDIF
      IF HB_ISPOINTER( :pPdf )
         HPDF_Free( :pPdf )
      ENDIF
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
METHOD GenerarPDFtoEmail() CLASS TFormFacturasOG
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,hXML,lUUid

   cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"

   IF ::oSQLHistorico:SERIE!=NIL
      IF !Empty(::oSQLHistorico:SERIE)
         cFileXML:= cDirXML + "\" +;
                     AllTrim( ::oSQLEmpresas:NIF ) + ;
                     AllTrim( ::oSQLHistorico:SERIE ) + ;
                     AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
      ELSE
         cFileXML:= cDirXML + "\" +;
                     AllTrim( ::oSQLEmpresas:NIF ) + ;
                     AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
      ENDIF
   ELSE
      cFileXML:= cDirXML + "\" +;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
   ENDIF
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
      lUUid:= .F.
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
   ::Generar_PDF()

RETURN cFilePDF

//------------------------------------------------------------------------------
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormFacturasOG

RETURN NIL

//------------------------------------------------------------------------------
METHOD CbxMetodoPagoExit( oSender, oNextCtl ) CLASS TFormFacturasOG
RETURN Nil

//------------------------------------------------------------------------------
METHOD GrabarFacturaEnOG( oSender ) CLASS TFormFacturasOG
  LOCAL cSQLQuery,nTotFacturado

  IF AppData:oAdsDSMain!=NIL
      /*
     cSQLQuery:= "SELECT * FROM vtaxmesh WHERE " + ;
                 "fecha='" + DToC(::oSQLHistorico:fecha_venta) + "' AND " + ;
                 "cuenta=" + AllTrim(::oSQLHistorico:folio_venta)
     ADSRunSQL( "ventasfac", cSQLQuery,, AppData:oAdsDSMain:hConnect )
     DBSelectArea("ventasfac")
     IF RecordLock("ventasfac")
        ventasfac->saldo_fac:= ventasfac->saldo_fac - ::oSQLHistorico:TOTAL
        ventasfac->facturado:= "X"
        ventasfac->( DBUnlock() )
     ENDIF
     */
  ENDIF

  RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormFacturasOG
  LOCAL cSQLQuery, aItems

  IF !::oBV_Items:lEnabled
     ::oBV_Items:lEnabled:= .T.
  ENDIF
  ::lAddItems:= .T.

  ::oED_IdItem:Value  := Space(20)
  ::oED_CantidadItem:Value:= 1
  ::oED_CostoItem:value:= 0
  ::oED_DesctoItem:value:= 0
  ::oED_UnidadSat:Value:= "EA"
  ::oED_Unidad:Value:= "No Aplica"
  ::oCbxTipoIvaPartida:cText:= "IVA Incluido"
  ::oCbxTipoIvaPartida:nIndex:= 1
  ::oED_NombreItem:Value:= Space(50)
  ::oED_PrecioDescto:Value:= 0.00
  ::oED_PrecioIVA:Value:= 0.00
  ::oED_ImportePartida:Value:= 0.00

  ::oED_IdItem:SetFocus()
  ::RequestState()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormFacturasOG

   IF ::oSQLHistorico:UUID!=NIL
      IF !Empty( ::oSQLHistorico:UUID )
         MsgStop( "La Factura esta <TIMBRADA>..", "SoftAdmin" )
         RETURN NIL
      ENDIF
   ENDIF
   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF
   ::oSQLDetalle:Delete()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormFacturasOG

   IF ::oBrwDetalle:nLen==0
      MsgStop("ES NECESARIO QUE TENGA UN CONCEPTO PARA MODIFICAR")
      RETURN .F.
   ENDIF
   WITH OBJECT TFormDescripItems():New()
      :oMEMO_Nombre:value := ::oSQLDetalle:nom_item
      :oMEMO_Descripcion:value := ::oSQLDetalle:descripcion_item
      :ShowModal()
      IF :nModalResult == mrOK
         IF !Empty( AllTrim( :oMEMO_Nombre:value ) )
            IF ! ::oSQLDetalle:lOnEdit()
               ::oSQLDetalle:Edit()
            ENDIF
            ::oSQLDetalle:nom_item := AllTrim( :oMEMO_Nombre:value )
            ::oSQLDetalle:descripcion_item := AllTrim( :oMEMO_Descripcion:value )
            IF ::oSQLDetalle:lOnEdit()
               ::oSQLDetalle:Update()
            ENDIF
         ENDIF
      ELSE
         IF ::oSQLDetalle:lOnEdit()
            ::oSQLDetalle:Cancel()
         ENDIF
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnComplementoINEClick( oSender ) CLASS TFormFacturasOG
   WITH OBJECT TFormINE()
        :cID_FACTURA:= IF( ValType(::oNE_FolioFactura:Value)="N",;
                           AllTrim(Str(::oNE_FolioFactura:Value)), ;
                           AllTrim(::oNE_FolioFactura:Value) )
        :New()
        :ShowModal()
   END WITH
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVentasDelDiaClick( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,oSQLVentas,cTipoSoftware,lFacturar,cQueFacturar,nSubTotal,nIVA,nTotal
   LOCAL nPrecio,aFolios,aLastFolios,nLen,nLastFolio,nFolioFactura,oEmpresa,nTotalTransfer
   LOCAL aPedidos,aPropinas,nn,nImporte,nTotalFacturado,nTotalTarjeta,nTotalEfectivo,aVentas
   LOCAL nFacturado,nSaldoFactura,oSQLOtrosPagos,nOP_Tarjetas,nOP_Efectivo,cTipoTarjeta
   LOCAL nFolioInicial,nFolioFinal,cFolios,nSegundos,cHoras,lValidarFolios,nOP_Transfer

   WaitOn("BUSCANDO VENTAS...")
   ::oCursor:= TCursor():Create(Application:cDirectory + "Bitmaps\Cursores\WorkingBack.ani")
   ::oTabCtrl:oCursor:= TCursor():Create(Application:cDirectory + "Bitmaps\Cursores\WorkingBack.ani")
   cHoras:= Intervalo72Hrs(Date(),Time(),::oED_FechaNotasVenta:Value,Time())
   nSegundos:= TimeAsSeconds(cHoras)
   IF nSegundos > 259200 // 72 Horas
      ::oED_FechaFacturaGlobal:Value:= Date()
   ELSE
      ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNotasVenta:Value
   ENDIF
   cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   IF ::oED_FechaNVFinal:Value==::oED_FechaNotasVenta:Value
      ::oED_FechaNVFinal:Value:= CToD("  /  /    ")
   ENDIF
   IF cTipoSoftware=="OT"  // 4377
      IF !Empty(::oED_FechaNVFinal:Value)
         cHoras:= Intervalo72Hrs(Date(),Time(),::oED_FechaNVFinal:Value,Time())
         nSegundos:= TimeAsSeconds(cHoras)
         IF nSegundos > 259200 // 72 Horas
            ::oED_FechaFacturaGlobal:Value:= Date()
         ELSE
            ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNVFinal:Value
         ENDIF
         // ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNVFinal:Value
         IF Date() > ::oED_FechaNVFinal:Value
            ::oBevel47:nClrPane:= 0x1E1ECA
            ::oLabel319:nClrText:= clWhite
            ::oBevel47:Refresh(.T.)
            ::oED_FechaFacturaGlobal:Value:= Date()
         ENDIF
         IF ::oED_FolioInicial:Value>0 .AND. ::oED_FolioFinal:Value>0
            cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                       "fecha_venta>='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                       "fecha_venta<='" + DToS( ::oED_FechaNVFinal:Value ) +"' AND "+ ;
                       "folio_venta>='" + AllTrim(str(::oED_FolioInicial:Value)) +"' AND "+ ;
                       "folio_venta<='" + AllTrim(str(::oED_FolioFinal:Value)) +"' "+ ;
                       "ORDER BY fecha_venta,folio_venta"
         ELSE
            cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                        "fecha_venta>='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                        "fecha_venta<='" + DToS( ::oED_FechaNVFinal:Value ) +"' "+ ;
                        "ORDER BY fecha_venta,folio_venta"
         ENDIF
      ELSE
         IF ::oED_FolioInicial:Value>0 .AND. ::oED_FolioFinal:Value>0
            cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                        "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                        "folio_venta>='" + AllTrim(str(::oED_FolioInicial:Value)) +"' AND "+ ;
                        "folio_venta<='" + AllTrim(str(::oED_FolioFinal:Value)) +"' "+ ;
                        "ORDER BY fecha_venta,folio_venta"
         ELSE
            cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                        "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) +"' "+ ;
                        "ORDER BY fecha_venta,folio_venta"
         ENDIF
      ENDIF
      ::oBevel46:lEnabled:= .F.
      ::oBtnOkFacturaGlobal:lEnabled:= .F.
      ::oBevel47:lEnabled:= .F.
      ::oBrwNotasDeVenta:lEnabled:= .F.
      oSQLVentas:= AppData:oDSOreGTouch:Query( cSQLQuery )
      oSQLVentas:nCursorLocation:= adUseClient
      oSQLVentas:nCursorType:= adOpenDynamic
      oSQLVentas:nLockType:= adLockOptimistic
      oSQLVentas:Open()
      IF oSQLVentas:RecCount() <= 0
         ::oBevel46:lEnabled:= .T.
         ::oBtnOkFacturaGlobal:lEnabled:= .T.
         ::oBevel47:lEnabled:= .T.
         ::oBrwNotasDeVenta:lEnabled:= .T.
         WaitOff()
         MsgStop( "NO HAY VENTAS CON LA FECHA DE VENTAS" + CRLF + cSQLQuery )
      ENDIF
      lValidarFolios:= ValidarRangosDeFolios(oSQLVentas)
      IF !lValidarFolios
         ::oBevel46:lEnabled:= .T.
         ::oBtnOkFacturaGlobal:lEnabled:= .T.
         ::oBevel47:lEnabled:= .T.
         ::oBrwNotasDeVenta:lEnabled:= .T.
         WaitOff()
         MsgBoxOG( "Validación de Folios", ;
                   "No es <CORRECTO!> El Consecutivo de folios de ventas.."+CRLF+;
                   "Reviselos en el Módulo Especial de ventas del día" )
         RETURN .F.
      ENDIF
      ::oBrwNotasDeVenta:aArrayData:= {}
      ::oBrwPropinas:aArrayData:= {}
      oSQLVentas:GoTop()
      DO WHILE !oSQLVentas:EOF()
         nTotalFacturado:= 0
         nTotalTarjeta:= 0
         nTotalEfectivo:= 0
         IF oSQLVentas:folio_venta==0
            oSQLVentas:skip()
            LOOP
         ENDIF
         IF oSQLVentas:tot_venta==0
            oSQLVentas:skip()
            LOOP
         ENDIF
         IF oSQLVentas:sta_venta == "CANCELADA"
            oSQLVentas:skip()
            LOOP
         ENDIF
         cSQLQuery:= "SELECT * FROM mesas_formas_pago WHERE "+;
                     "id_empresa='"+oSQLVentas:id_empresa+"' AND "+;
                     "fecha_venta='"+DToS(oSQLVentas:fecha_venta)+"' AND "+;
                     "folio_venta='"+AllTrim(str(oSQLVentas:folio_venta))+"' AND "+;
                     "folio_unique='"+AllTrim(str(oSQLVentas:id_unique))+"'"
         oSQLOtrosPagos:= AppData:oDSOreGTouch:Query( cSQLQuery )
         oSQLOtrosPagos:Open()
         IF oSQLOtrosPagos:RecCount()>0
            oSQLOtrosPagos:GoTop()
            DO WHILE !oSQLOtrosPagos:EOF()
               IF oSQLOtrosPagos:tot_propinas > 0 .and. oSQLOtrosPagos:tot_tarjetas > 0
                  cTipoTarjeta:=IF(oSQLOtrosPagos:tipo_tarjeta=NIL .OR. ;
                                   Empty(oSQLOtrosPagos:tipo_tarjeta)," ",oSQLOtrosPagos:tipo_tarjeta)
                  AAdd( ::oBrwPropinas:aArrayData, ;
                        { DToC(oSQLOtrosPagos:fecha_venta),;
                          StrValueField(oSQLOtrosPagos:folio_venta), ;
                          StrValueField(oSQLOtrosPagos:tot_tarjetas), ;
                          StrValueField(oSQLOtrosPagos:tot_propinas), ;
                          cTipoTarjeta, " ", ;
                          oSQLVentas:folio_factura } )
               ENDIF
               oSQLOtrosPagos:Skip()
            ENDDO
         ELSE
            IF oSQLVentas:propina_tarjeta > 0
               AAdd( ::oBrwPropinas:aArrayData, ;
                     { DToC(oSQLVentas:fecha_venta),;
                       StrValueField(oSQLVentas:folio_venta), ;
                       StrValueField(oSQLVentas:tot_venta), ;
                       StrValueField(oSQLVentas:propina_tarjeta), ;
                       oSQLVentas:tipo_tarjeta, " ", ;
                       oSQLVentas:folio_factura} )
            ENDIF
         ENDIF
         IF oSQLVentas:tot_facturado > 0
            IF oSQLVentas:tot_facturado==oSQLVentas:tot_venta
               oSQLVentas:skip()
               LOOP
            ENDIF
         ENDIF
         // OJO AQUI HAY QUE CHECAR EL SALDO DE LO QUE QUEDA POR FACTURAR
         // EL TOTAL DE LA VENTA ES MAYOR QUE LO FACTURADO
         oSQLOtrosPagos:GoTop()
         IF oSQLOtrosPagos:RecCount()>0
            nOP_Tarjetas:= 0
            nOP_Efectivo:= 0
            nOP_Transfer:= 0
            nTotalFacturado:= 0
            nTotalTarjeta:= 0
            nTotalEfectivo:= 0
            nTotalTransfer:= 0
            nSaldoFactura:= 0
            oSQLOtrosPagos:GoTop()
            DO WHILE !oSQLOtrosPagos:EOF()
               nOP_Tarjetas:= oSQLOtrosPagos:tot_tarjetas
               nOP_Efectivo:= oSQLOtrosPagos:tot_efectivo
               nOP_Transfer:= oSQLOtrosPagos:tot_transfer
               DO CASE
                  CASE nOP_Tarjetas > 0 .AND. nOP_Efectivo==0 .AND. nOP_Transfer==0
                       IF oSQLOtrosPagos:tot_facturado > 0
                          IF oSQLOtrosPagos:tot_facturado==oSQLOtrosPagos:tot_tarjetas
                             oSQLOtrosPagos:Skip()
                             LOOP
                          ELSE
                             nTotalFacturado:= oSQLOtrosPagos:tot_facturado
                             nTotalTarjeta:= nOP_Tarjetas - oSQLOtrosPagos:tot_facturado
                          ENDIF
                       ELSE
                          nTotalTarjeta:= nOP_Tarjetas
                       ENDIF
                  CASE nOP_Tarjetas==0 .AND. nOP_Transfer==0 .AND. nOP_Efectivo>0
                       IF oSQLOtrosPagos:tot_facturado > 0
                          IF oSQLOtrosPagos:tot_facturado==oSQLOtrosPagos:tot_efectivo
                             oSQLOtrosPagos:Skip()
                             LOOP
                          ELSE
                             nTotalFacturado:= oSQLOtrosPagos:tot_facturado
                             nTotalEfectivo:= nOP_Efectivo - oSQLOtrosPagos:tot_facturado
                          ENDIF
                       ELSE
                          nTotalEfectivo:= nOP_Efectivo
                       ENDIF
                  CASE nOP_Tarjetas==0 .AND. nOP_Efectivo==0 .AND. nOP_Transfer>0
                       IF oSQLOtrosPagos:tot_facturado > 0
                          IF oSQLOtrosPagos:tot_facturado==oSQLOtrosPagos:tot_transfer
                             oSQLOtrosPagos:Skip()
                             LOOP
                          ELSE
                             nTotalFacturado:= oSQLOtrosPagos:tot_facturado
                             nTotalTransfer:= nOP_Transfer - oSQLOtrosPagos:tot_facturado
                          ENDIF
                       ELSE
                          nTotalTransfer:= nOP_Transfer
                       ENDIF
               END CASE
               cTipoTarjeta:=IF(oSQLOtrosPagos:tipo_tarjeta=NIL .OR. ;
                                Empty(oSQLOtrosPagos:tipo_tarjeta)," ",oSQLOtrosPagos:tipo_tarjeta)
               IF oSQLOtrosPagos:tot_tarjetas>0 .AND. oSQLVentas:tot_facturado==0
                  nSaldoFactura:= oSQLOtrosPagos:tot_tarjetas
               ELSEIF oSQLOtrosPagos:tot_efectivo>0 .AND. oSQLVentas:tot_facturado==0
                  nSaldoFactura:= oSQLOtrosPagos:tot_efectivo
               ELSEIF oSQLOtrosPagos:tot_transfer>0 .AND. oSQLVentas:tot_facturado==0
                  nSaldoFactura:= oSQLOtrosPagos:tot_transfer
               ELSE
                  nSaldoFactura:= oSQLVentas:tot_venta-oSQLVentas:tot_facturado
               ENDIF
               AAdd( ::oBrwNotasDeVenta:aArrayData, ;
                     { DToC(oSQLVentas:fecha_venta),;
                       oSQLVentas:folio_venta, ;
                       IF(oSQLVentas:tot_venta==0,oSQLVentas:subtotal,oSQLVentas:tot_venta), ;
                       StrValueField(oSQLOtrosPagos:tot_efectivo), ;
                       StrValueField(oSQLOtrosPagos:tot_tarjetas), ;
                       cTipoTarjeta, ;
                       StrValueField(oSQLVentas:tot_facturado), ;
                       nSaldoFactura, " ", ;
                       oSQLVentas:folio_factura } )
               oSQLOtrosPagos:Skip()
            ENDDO
         ELSE
            nSaldoFactura:= 0
            DO CASE
               CASE oSQLVentas:tot_tarjeta > 0 .AND. oSQLVentas:tot_efectivo == 0 .AND. ;
                    oSQLVentas:tot_transfer==0
                    IF oSQLVentas:tot_facturado > 0
                       nSaldoFactura:= oSQLVentas:tot_venta-oSQLVentas:tot_facturado
                       nTotalTarjeta:= oSQLVentas:tot_tarjeta-oSQLVentas:tot_facturado
                    ELSE
                       nTotalTarjeta:= oSQLVentas:tot_tarjeta
                       nSaldoFactura:= oSQLVentas:tot_venta-oSQLVentas:tot_tarjeta
                    ENDIF
               CASE oSQLVentas:tot_tarjeta > 0 .AND. oSQLVentas:tot_efectivo > 0 .AND. ;
                    oSQLVentas:tot_transfer==0
                    IF oSQLVentas:tot_facturado > 0
                       nSaldoFactura:= oSQLVentas:tot_venta-oSQLVentas:tot_facturado
                       DO CASE
                          CASE oSQLVentas:tot_tarjeta >= oSQLVentas:tot_facturado
                               nTotalTarjeta:= 0
                               nTotalEfectivo:= oSQLVentas:tot_efectivo
                          CASE oSQLVentas:tot_efectivo >= oSQLVentas:tot_facturado
                               nTotalTarjeta:= oSQLVentas:tot_tarjeta
                               nTotalEfectivo:= oSQLVentas:tot_efectivo - (oSQLVentas:tot_facturado-oSQLVentas:tot_tarjeta)
                          CASE oSQLVentas:tot_efectivo < oSQLVentas:TOT_FACTURADO .AND. oSQLVentas:tot_tarjeta < oSQLVentas:TOT_FACTURADO
                               nTotalTarjeta:= oSQLVentas:tot_tarjeta
                               nTotalEfectivo:= oSQLVentas:tot_efectivo
                       ENDCASE
                    ELSE
                       nTotalTarjeta:= oSQLVentas:tot_tarjeta
                       nTotalEfectivo:= oSQLVentas:tot_efectivo
                       nSaldoFactura:= oSQLVentas:tot_tarjeta+oSQLVentas:tot_efectivo
                    ENDIF
               CASE oSQLVentas:tot_efectivo>0 .AND.  oSQLVentas:tot_tarjeta==0 .AND. ;
                    oSQLVentas:tot_transfer==0
                    IF oSQLVentas:tot_facturado > 0
                       nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_facturado
                       nTotalEfectivo:= oSQLVentas:tot_efectivo-oSQLVentas:tot_facturado
                    ELSE
                       nTotalEfectivo:= oSQLVentas:tot_efectivo
                       nSaldoFactura:= oSQLVentas:tot_efectivo
                    ENDIF
               CASE oSQLVentas:tot_transfer > 0 .AND. oSQLVentas:tot_efectivo == 0 .AND. ;
                    oSQLVentas:tot_tarjeta==0
                    IF oSQLVentas:tot_facturado > 0
                       nSaldoFactura:= oSQLVentas:tot_venta-oSQLVentas:tot_facturado
                       nTotalTarjeta:= oSQLVentas:tot_transfer-oSQLVentas:tot_facturado
                    ELSE
                       nTotalTarjeta:= oSQLVentas:tot_transfer
                       nSaldoFactura:= oSQLVentas:tot_venta-oSQLVentas:tot_transfer
                    ENDIF
               OTHER
                    IF oSQLVentas:tot_facturado > 0
                       nSaldoFactura:= oSQLVentas:tot_facturado
                       nTotalEfectivo:= oSQLVentas:tot_efectivo-oSQLVentas:tot_facturado
                    ELSE
                       nTotalEfectivo:= oSQLVentas:tot_efectivo
                       nSaldoFactura:= oSQLVentas:tot_tarjeta+oSQLVentas:tot_efectivo
                    ENDIF
            END CASE
            AAdd( ::oBrwNotasDeVenta:aArrayData, ;
                  { DToC(oSQLVentas:fecha_venta),;
                    oSQLVentas:folio_venta, ;
                    IF(oSQLVentas:tot_venta==0,StrValueField(oSQLVentas:subtotal),StrValueField(oSQLVentas:tot_venta) ), ;
                    nTotalEfectivo, ;
                    nTotalTarjeta, ;
                    oSQLVentas:tipo_tarjeta, ;
                    StrValueField(oSQLVentas:tot_facturado), ;
                    nSaldoFactura, " ", ;
                    oSQLVentas:folio_factura } )
         ENDIF
         oSQLVentas:Skip()
       ENDDO
       ::oNE_SubTotalGlobal:Value:= 0
       ::oNE_IvaGlobal:Value:= 0
       ::oNE_TotalGlobal:Value:=0
       nLen:= Len(::oBrwNotasDeVenta:aArrayData)
       ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
       ::aCredito:= AClone( ::oBrwNotasDeVenta:aArrayData )
       ::aDebito:= AClone( ::oBrwNotasDeVenta:aArrayData )
       ::aCash:= AClone( ::oBrwNotasDeVenta:aArrayData )
       ::oBrwPropinas:Refresh(.T.)
       ::oBrwNotasDeVenta:lEnabled:= .T.
       ::oBrwNotasDeVenta:Refresh(.T.)
       ::oBrwNotasDeVenta:SetFocus(.T.)
       ::oBevel46:lEnabled:= .T.
       ::oBevel47:lEnabled:= .T.
       ::oBtnOkFacturaGlobal:lEnabled:= .T.
       FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
           IF ::oCbxIVA:nIndex==1
              nSubTotal:= aVentas[4]+aVentas[5]
              nIVA:= 0
              nImporte:= aVentas[4]+aVentas[5]
           ELSE
              nSubTotal:= ( aVentas[4]+aVentas[5] ) / 1.16
              nIVA:= (aVentas[4]+aVentas[5])-nSubTotal
              nImporte:= aVentas[4]+aVentas[5]
           ENDIF
           ::oNE_SubTotalGlobal:Value+= nSubTotal
           ::oNE_IvaGlobal:Value+= nIVA
           ::oNE_TotalGlobal:Value+=nImporte
       NEXT
   ELSEIF cTipoSoftware=="OG"
      ::oBrwNotasDeVenta:aArrayData:= {}
      ::oBrwPropinas:aArrayData:= {}
      ::oRM_Ventas:nIndex:= 0
      IF !Empty(::oED_FechaNVFinal:Value)
         ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNVFinal:Value
         IF Date() > ::oED_FechaNVFinal:Value
            ::oBevel47:nClrPane:= 0x1E1ECA
            ::oLabel319:nClrText:= clWhite
            ::oBevel47:Refresh(.T.)
            ::oED_Concepto:Value:= "Ventas al Público del "+ ;
                                   DToC(::oED_FechaNotasVenta:Value) + " AL "+;
                                   DToC(::oED_FechaNVFinal:Value)
         ENDIF
         ::FilterDatesOG()
         nLen:= Len(::oBrwNotasDeVenta:aArrayData)
         ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
         ::aCredito:= AClone( ::oBrwNotasDeVenta:aArrayData )
         ::aDebito:= AClone( ::oBrwNotasDeVenta:aArrayData )
         ::aCash:= AClone( ::oBrwNotasDeVenta:aArrayData )

         ::oBrwPropinas:Refresh(.T.)
         ::oBrwNotasDeVenta:Refresh(.T.)
         ::oBrwNotasDeVenta:SetFocus(.T.)
         ::oNE_NoIdentificacion:Value:= AllTrim(Str(::oBrwNotasDeVenta:aArrayData[1,2]))+"-"+;
                                        AllTrim(Str(::oBrwNotasDeVenta:aArrayData[nLen,2]))

         nFolioInicial:= ::oBrwNotasDeVenta:aArrayData[1,2]
         nFolioFinal:= ::oBrwNotasDeVenta:aArrayData[1,2]-1
         cFolios:= ""
         nTotalEfectivo:= 0
         nTotalTarjeta:= 0
         nSaldoFactura:= 0
         nSubTotal:= 0
         nIVA:= 0
         nImporte:= 0
         ::oNE_SubTotalGlobal:Value:= 0
         ::oNE_IvaGlobal:Value:= 0
         ::oNE_TotalGlobal:Value:= 0
         FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
             IF nFolioFinal+1 > aVentas[2]
                cFolios += AllTrim(Str(nFolioInicial))+"-"+AllTrim(Str(nFolioFinal) )+","
                nFolioInicial:= aVentas[2]
             ENDIF
             nFolioFinal:= aVentas[2]
             IF ::oCbxIVA:nIndex==1
                nSubTotal:= aVentas[8]
                nIVA:= 0
                nImporte:= aVentas[8]
             ELSE
                nSubTotal:= ( aVentas[8] ) / 1.16
                nIVA:= aVentas[8]-nSubTotal
                nImporte:= aVentas[8]
             ENDIF
             nTotalEfectivo+= aVentas[4]
             nTotalTarjeta+=aVentas[5]
             nSaldoFactura+=aVentas[8]
             ::oNE_SubTotalGlobal:Value+= nSubTotal
             ::oNE_IvaGlobal:Value+= nIVA
             ::oNE_TotalGlobal:Value+=nImporte
         NEXT
         ::oBrwNotasDeVenta:aCols[4]:cFooter:= Transform(nTotalEfectivo,'9999,999.99')
         ::oBrwNotasDeVenta:aCols[5]:cFooter:= Transform(nTotalTarjeta,'9999,999.99')
         ::oBrwNotasDeVenta:aCols[8]:cFooter:= Transform(nSaldoFactura,'9999,999.99')
         IF ::oCbxDetalleFolios:nIndex==1
            cFolios:= ""
            ::oED_DescripcionGlobal:lEnabled:= .T.
            FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
                cFolios+= AllTrim(Str(aVentas[2]))+","
            NEXT
            cFolios:= SubStr(cFolios,1,Len(cFolios)-1 )
            ::oED_DescripcionGlobal:Value:= cFolios
            ::oED_DescripcionGlobal:lEnabled:= .F.
         ENDIF
         RETURN .T.
      ELSE
         cSQLQuery:= "SELECT * FROM VTAXMESH WHERE "+;
                     "FECHA='"+DToC(::oED_FechaNotasVenta:Value)+"' ORDER BY FECHA,CUENTA"
         IF ! ADSRunSQL( "vtaxmesh", cSQLQuery,, AppData:oAdsDSMain:hConnect )
            WaitOff()
            MsgStop( "No Existe Ventas.., Por Favor Verifique"+CRLF+cSQLQuery, "OreganoGoourmet" )
            RETURN .F.
         ENDIF
      ENDIF
      dbSelectArea( "vtaxmesh" )
      IF RecCount() = 0
         WaitOff()
         MsgStop( "No Existe Ventas.., Por Favor Verifique"+CRLF+cSQLQuery, "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      ::oNE_NoDeVentas:Value:= vtaxmesh->( RecCount() )
      DBSelectArea("vtaxmesh");DBGoTop()
      DO WHILE !Eof()
         nTotalFacturado:= 0
         nTotalTarjeta:= 0
         nTotalEfectivo:= 0
         IF vtaxmesh->CIERRE== "X"
            vtaxmesh->( DBSkip() )
            LOOP
         ENDIF
         IF vtaxmesh->facturado="X"
            IF vtaxmesh->saldo_fac<=0
               vtaxmesh->( DBSkip() )
               LOOP
            ENDIF
         ENDIF
         IF vtaxmesh->PROPITAR > 0
            AAdd( ::oBrwPropinas:aArrayData, ;
                  { vtaxmesh->fecha,;
                    vtaxmesh->cuenta, ;
                    vtaxmesh->total, ;
                    vtaxmesh->propitar, ;
                    vtaxmesh->tipo_tarjeta, " "} )
         ENDIF
         nSaldoFactura:= vtaxmesh->TOTAL - vtaxmesh->saldo_fac
         nFacturado:= vtaxmesh->TOTAL - nSaldoFactura

         DO CASE
            CASE vtaxmesh->tarjeta > 0 .AND. vtaxmesh->efectivo=0
                 IF vtaxmesh->saldo_fac > 0
                    nTotalFacturado:= nFacturado
                    nTotalTarjeta:= vtaxmesh->tarjeta
                 ELSE
                    nTotalTarjeta:= vtaxmesh->tarjeta
                 ENDIF
            CASE vtaxmesh->tarjeta > 0 .AND. vtaxmesh->efectivo > 0
                 IF vtaxmesh->saldo_fac > 0
                    nTotalFacturado:= vtaxmesh->saldo_fac
                    DO CASE
                       CASE vtaxmesh->tarjeta >= nFacturado
                            nTotalTarjeta:= 0
                            nTotalEfectivo:= vtaxmesh->efectivo

                       CASE vtaxmesh->efectivo >= nFacturado
                            nTotalTarjeta:= vtaxmesh->tarjeta
                            nTotalEfectivo:= vtaxmesh->efectivo - (nFacturado-vtaxmesh->tarjeta)

                       CASE vtaxmesh->efectivo < nFacturado .AND. vtaxmesh->tarjeta < nFacturado
                            nTotalTarjeta:= vtaxmesh->tarjeta
                            nTotalEfectivo:= vtaxmesh->efectivo
                    ENDCASE
                 ELSE
                    nTotalTarjeta:= vtaxmesh->tarjeta
                    nTotalEfectivo:= vtaxmesh->efectivo
                 ENDIF
            CASE vtaxmesh->tarjeta==0 .AND. vtaxmesh->efectivo>0
                 IF nFacturado > 0
                    nTotalFacturado:= nFacturado
                    nTotalEfectivo:= vtaxmesh->efectivo-nFacturado
                 ELSE
                    nTotalEfectivo:= vtaxmesh->efectivo
                 ENDIF
                 nTotalEfectivo:= vtaxmesh->efectivo
            OTHER
                 IF nFacturado > 0
                    nTotalFacturado:= nFacturado
                    nTotalEfectivo:= vtaxmesh->efectivo-nFacturado
                 ELSE
                    nTotalEfectivo:= vtaxmesh->efectivo
                 ENDIF
         END CASE
         AAdd( ::oBrwNotasDeVenta:aArrayData, ;
               { vtaxmesh->fecha,;    // FECHA VENTA
                 vtaxmesh->cuenta, ;  // FOLIO VENTA
                 IF(vtaxmesh->total==0,vtaxmesh->subtotal,vtaxmesh->total), ; // TOTAL
                 nTotalEfectivo, ; // EFECTIVO
                 nTotalTarjeta, ;  // TARJETA
                 vtaxmesh->tipo_tarjeta, ;  // TIPO TARJETA
                 nFacturado, ;              // FACTURADOI
                 nTotalFacturado, ;         //  SALDO FACTURA
                 " ", ;                     // MARCADO
                 " " } )                    // FOLIO FACTURA
         vtaxmesh->( DbSkip() )
       ENDDO
       ::oNE_SubTotalGlobal:Value:= 0
       ::oNE_IvaGlobal:Value:= 0
       ::oNE_TotalGlobal:Value:=0

       nLen:= Len(::oBrwNotasDeVenta:aArrayData)

       ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
       ::aCredito:= AClone( ::oBrwNotasDeVenta:aArrayData )
       ::aDebito:= AClone( ::oBrwNotasDeVenta:aArrayData )
       ::aCash:= AClone( ::oBrwNotasDeVenta:aArrayData )

       ::oBrwPropinas:Refresh(.T.)
       ::oBrwNotasDeVenta:Refresh(.T.)
       ::oBrwNotasDeVenta:SetFocus(.T.)
       FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
           IF ::oCbxIVA:nIndex==1
              nSubTotal:= aVentas[8]
              nIVA:= 0
              nImporte:= aVentas[8]
           ELSE
              nSubTotal:= ( aVentas[8] ) / 1.16
              nIVA:= aVentas[8]-nSubTotal
              nImporte:= aVentas[8]
           ENDIF
           ::oNE_SubTotalGlobal:Value+= nSubTotal
           ::oNE_IvaGlobal:Value+= nIVA
           ::oNE_TotalGlobal:Value+=nImporte
       NEXT
   ENDIF
   WaitOff()
   ::oED_Concepto:lEnabled:= .T.
   ::oChkFacturarPorLote:lEnabled:= .T.
   IF !Empty(::oED_FechaNVFinal:Value)
      ::oED_Concepto:Value:= "Venta del "+DToC(::oED_FechaNotasVenta:Value) + " AL "+;
                             DToC(::oED_FechaNVFinal:Value )
   ENDIF
   ::oED_Concepto:lEnabled:= .F.
   ::oRM_Ventas:nIndex:= 0

   ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCredito:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aDebito:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCash:= AClone( ::oBrwNotasDeVenta:aArrayData )

   ::oBrwPropinas:Refresh(.T.)
   ::oBrwNotasDeVenta:Refresh(.T.)
   ::oBrwNotasDeVenta:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD FilterDatesOG( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL nDia, nDias, cSQLQuery,nTarjetas,nEfectivo
  LOCAL nFacturado,nSaldoFactura,nSubTotal,nIVA,nImporte,aVentas

  IF ::oED_FechaNotasVenta:Value > ::oED_FechaNVFinal:Value
     MsgStop( "El rango de fechas es Erroneo!", "CFDI 3.3")
     RETURN .F.
  ENDIF
  WaitOff()
  ::oNE_SubTotalGlobal:Value:= 0
  ::oNE_IvaGlobal:Value:= 0
  ::oNE_TotalGlobal:Value:= 0
  ::oNE_NoDeVentas:Value:= 0
  ::oNE_Facturado:Value:= 0

  ::oLB_Ads:cText:=  AppData:oAdsDSMain:cConnect
  nDias:= ::oED_FechaNVFinal:Value - ::oED_FechaNotasVenta:Value
  nSubTotal:=0
  nIVA:= 0
  nImporte:=0
  aVentas:= {}
  FOR nDia:= 0 TO nDias
      WaitOn("Recuperando ventas de: "+ DToC(::oED_FechaNotasVenta:Value+nDia), "CFDI 3.3")
      cSQLQuery:= "SELECT * FROM vtaxmesh WHERE "+;
                  "fecha=%1 AND cierre=%2 AND saldo_fac>%3 ORDER BY FECHA,CUENTA"
      IF ! ADSRunSQL( "vtaxmesh", cSQLQuery, ;
               {::oED_FechaNotasVenta:Value+nDia, 'N', 0}, AppData:oAdsDSMain:hConnect )
         WaitOff()
         LOOP
      ENDIF
      dbSelectArea( "vtaxmesh" ); DBGoTop()
      IF RecCount() = 0
         LOOP
      ENDIF
      nSubTotal:=0
      nIVA:= 0
      nImporte:=0
      ::oNE_NoDeVentas:Value+= vtaxmesh->( RecCount() )
      DBSelectArea("vtaxmesh");DBGoTop()
      DO WHILE !Eof()
         nFacturado:= 0
         nTarjetas:= 0
         nEfectivo:= 0
         IF vtaxmesh->PROPITAR > 0
            AAdd( ::oBrwPropinas:aArrayData, ;
                  { vtaxmesh->fecha,;
                    vtaxmesh->cuenta, ;
                    vtaxmesh->total, ;
                    vtaxmesh->propitar, ;
                    vtaxmesh->tipo_tarjeta, " "} )
         ENDIF
         IF AllTrim(vtaxmesh->FACTURADO)="X"
            nFacturado:= vtaxmesh->TOTAL - vtaxmesh->saldo_fac
            IF vtaxmesh->tarjeta>0 .AND. vtaxmesh->efectivo=0
               IF vtaxmesh->tarjeta>nFacturado
                  nTarjetas:= vtaxmesh->tarjeta-nFacturado
               ELSE
                  nTarjetas:= vtaxmesh->tarjeta
               ENDIF
            ELSEIF vtaxmesh->tarjeta=0 .AND. vtaxmesh->efectivo>0
               IF vtaxmesh->efectivo>nFacturado
                  nEfectivo:= vtaxmesh->efectivo-nFacturado
               ELSE
                  nEfectivo:= vtaxmesh->efectivo
               ENDIF
            ELSEIF vtaxmesh->tarjeta>0 .AND. vtaxmesh->efectivo>0
               IF vtaxmesh->tarjeta=nFacturado
                  nTarjetas:= 0
                  nEfectivo:= vtaxmesh->efectivo
               ELSEIF vtaxmesh->efectivo=nFacturado
                  nEfectivo:= 0
                  nTarjetas:= vtaxmesh->tarjeta
               ELSEIF (vtaxmesh->efectivo+vtaxmesh->tarjeta)=nFacturado
                  nEfectivo:= 0
                  nTarjetas:= 0
               ENDIF
            ENDIF
         ELSE
            nFacturado:= 0
            nTarjetas:= vtaxmesh->tarjeta
            nEfectivo:= vtaxmesh->efectivo
         ENDIF
         nSaldoFactura:= IF(vtaxmesh->total==0,vtaxmesh->subtotal,vtaxmesh->total)-nFacturado
         AAdd( ::oBrwNotasDeVenta:aArrayData, ;
               { vtaxmesh->fecha,;
                 vtaxmesh->cuenta, ;
                 IF(vtaxmesh->total==0,vtaxmesh->subtotal,vtaxmesh->total), ;
                 nEfectivo, ;
                 nTarjetas, ;
                 vtaxmesh->tipo_tarjeta, ;
                 nFacturado, ;
                 nSaldoFactura," "," " } )
         IF ::oCbxIVA:nIndex==1
            nSubTotal+= nSaldoFactura
            nIVA:= 0
            nImporte+= nSaldoFactura
         ELSE
            nSubTotal+= nSaldoFactura / 1.16
            nIVA+= nSaldoFactura-nSubTotal
            nImporte+= nSaldoFactura
         ENDIF
         ::oNE_Facturado:Value+= nFacturado
         vtaxmesh->( DbSkip() )
       ENDDO
      WaitOff()
      ::oNE_SubTotalGlobal:Value+= nSubTotal
      ::oNE_IvaGlobal:Value+= nIVA
      ::oNE_TotalGlobal:Value+=nImporte
      ::oNE_SubTotalGlobal:Refresh()
      ::oNE_IvaGlobal:Refresh()
      ::oNE_TotalGlobal:Refresh()
      ::oBrwPropinas:Refresh(.T.)
      ::oBrwNotasDeVenta:Refresh(.T.)
      vtaxmesh->( DBCloseArea() )
  NEXT
  RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn3GetData( oSender, Value, nImage ) CLASS TFormFacturasOG
   DO CASE
      CASE Value == "S"; nImage := 6; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL oWait, cID_Item, oSQLItems, cSQLQuery, nFieldPos,cMedida,aUnidades
  LOCAL cTipoSoftware

  IF !EMPTY( Alltrim(oSender:value) )
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_DesctoItem .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_NombreItem
      ELSE
         IF oNextCtl == ::oGB_Cancelar
            RETURN NIL
         ENDIF
         ::oBtnUndoPartida:Click()
         oNextCtl:SetFocus()
         RETURN NIL
      ENDIF
      WaitOn("Buscando coincidencias de conceptos..","Conexión")
      oSender:value:= AllTrim(Upper( oSender:value ))
      cSQLQuery:= "SELECT * FROM productos_carta WHERE "+;
                  "id_producto='" + AllTrim(oSender:value) + "'"
      WITH OBJECT ::oSQLItems
           :Close()
           :oDataSource:= AppData:oDSOreGTouch
           :cSelect:= cSQLQuery
           :lOpen:= .T.
      END WITH
      WaitOff()
      IF ::oSQLItems:RecCount()== 0
         WITH OBJECT TFormHlpArticulos():New()
              :oFP_Unidades:lEnabled:= .F.
              :oFP_Sat:lEnabled:= .F.
              :oFP_Unidades:lEnabled:= .F.
              :oFP_SIA:lEnabled:= .F.
              :oFolderItems:nIndex:= 1
              IF !Empty( oSender:Value )
                 :oEditBuscar:Value:= AllTrim(oSender:Value)
              ENDIF
              :cInterfaz:= "OT"
              :ShowModal()
              IF :nModalResult = mrOK
                 oSender:Value:= PadR( :cID_Item ,20)
                 ::oED_NombreItem:Value:= :cNOM_Item
                 ::oED_CostoItem:Value:= :nPU_Item
              ENDIF
              :Close()
         END WITH
         RETURN .F.
      ENDIF
      WaitOff()
      ::oED_NombreItem:value:= ::oSQLItems:nombre_producto
      ::oED_CostoItem:Value:= ::oSQLItems:pu_comedor
      ::oED_UnidadSat:Value:= ::oSQLItems:unidad_sat
      ::oED_ClaveSAT:Value:= ::oSQLItems:clave_sat
      cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
                  "id_unidad='"+::oSQLItems:unidad_sat+ "'"
      aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
      IF ValType(aUnidades)="A"
         IF Len( aUnidades ) > 0
            ::oNE_NombreUnidad:Value:= aUnidades[1,1]
            ::oED_UnidadSat:cTooltipTitle:=aUnidades[1,1]
            ::oED_UnidadSat:cTooltip:=aUnidades[1,2]
         ENDIF
      ENDIF
  ELSE
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_DesctoItem .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_NombreItem
         MsgStop( "ES NECESARIO CAPTURAR UN CODIGO DE CONCEPTO...")
         RETURN .F.
     ENDIF
  ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_IdItemKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasOG
  IF nKey == VK_ESCAPE
     ::oBtnUndoPartida:Click()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemBtnClick( oSender, Value ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,cTipoSoftware

   WITH OBJECT TFormHlpArticulos():New()
        :oFP_Unidades:lEnabled:= .F.
        :oFP_Sat:lEnabled:= .F.
        :oFP_Unidades:lEnabled:= .F.
        :oFP_SIA:lEnabled:= .F.
        :oFolderItems:nIndex:= 1
        :cInterfaz:= "OT"
        IF !Empty( oSender:Value )
           :oEditBuscar:= AllTrim(oSender:Value)
        ENDIF
        :ShowModal()
        IF :nModalResult = mrOK
           oSender:Value:= PadR(:cID_item,20)
           ::oED_NombreItem:Value:= :cNOM_Item
           ::oED_CostoItem:Value:= :nPU_Item
           ::oED_Unidad:Value:= :cUNI_Item
        ENDIF
        :Close()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CantidadItemExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte

   nTotal:= oSender:value * ::oED_CostoItem:Value
   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oCbxTipoIvaPartida:nIndex == 1
            nIVA:=  1 + ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
            nIVA:=  ::oED_PrecioDescto:Value * ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value + nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
            ::oED_PrecioIVA:Value:= ::oED_PrecioDescto:Value
         ENDIF
      ENDIF
   ELSE
      ::oED_PrecioDescto:Value:= 0
      IF ::oCbxTipoIvaPartida:nIndex == 1
         nIVA:=  1 + ( ::oED_IVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIVA
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
         nIVA:=  ::oED_CostoItem:Value * ( ::oED_IVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value + nIVA
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
         ::oED_PrecioIVA:Value:= ::oED_CostoItem:Value
      ENDIF
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CostoItemExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   LOCAL nImpDescto,nPrecioDescto,nIva,nImporte

   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  oSender:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= oSender:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oCbxTipoIvaPartida:nIndex == 2
            nIva:=  1 + ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIva
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
            nIva:=  ::oED_PrecioDescto:Value * ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value + nIva
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
            ::oED_PrecioIVA:Value:= ::oED_PrecioDescto:Value
         ENDIF
      ENDIF
   ELSE
      ::oED_PrecioDescto:Value:= 0
      IF ::oCbxTipoIvaPartida:nIndex == 1
         nIva:=  1 + ( ::oED_IVA:Value / 100 )
         nImporte:= oSender:Value / nIva
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
         nIva:=  oSender:Value * ( ::oED_IVA:Value / 100 )
         nImporte:= oSender:Value + nIva
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
         ::oED_PrecioIVA:Value:= ::oED_CostoItem:Value
      ENDIF
      ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_DesctoItemExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   ::oED_PrecioDescto:Value:=  (oSender:value/100) * ::oED_CostoItem:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoIvaExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte

   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
        IF oSender:nIndex == 1
            nIVA:=  1 + ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF oSender:nIndex == 2
            nIVA:=  ::oED_PrecioDescto:Value * ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value + nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF oSender:nIndex == 3
            ::oED_PrecioIVA:Value:= ::oED_PrecioDescto:Value
         ENDIF
         ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
      ENDIF
   ELSE
      ::oED_PrecioDescto:Value:= 0
      nImporte:= 0
      IF oSender:nIndex == 1
         nIVA:=  1 + ( ::oED_IVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIVA
      ELSEIF oSender:nIndex == 2
         nIVA:=  ::oED_CostoItem:Value * ( ::oED_IVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value + nIVA
      ELSEIF oSender:nIndex == 3
         nImporte:= ::oED_CostoItem:Value
      ENDIF
      ::oED_PrecioIVA:Value:= nImporte
      ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormFacturasOG

   WITH OBJECT TFormHlpArticulos():New()
        :oFP_Items:lEnabled:= .F.
        :oFP_Sat:lEnabled:= .F.
        :oFolderItems:nIndex:= 3
        :oBtnNew:lEnabled:= .F.
        :oBtnEdit:lEnabled:= .F.
        :oBtnErase:lEnabled:= .F.
        :cInterfaz:= "OT"
        :ShowModal()
        IF :nModalResult = mrOK
           oSender:Value:= PadR(:cID_item,20)
        ENDIF
        :Close()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL cSQLQuery,cUnidad

  IF !EMPTY( Alltrim(oSender:value) )
     IF oNextCtl == ::oGB_Cancelar
        RETURN NIL
     ENDIF
     cSQLQuery:= "SELECT id_unidad FROM cat_unidades_sat "+;
                 "WHERE id_unidad='"+AllTrim(oSender:value)+"'"
     cUnidad:= AppData:oMySQLMain:QueryValue(cSQLQuery)
     IF cUnidad=NIL
        MsgStop( "UNIDAD NO EXISTE EN EL CATALOGO DE SAT", "No existe Unidad" )
        RETURN .F.
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCapturaClick( oSender ) CLASS TFormFacturasOG
  LOCAL nFolCompra, nSubTotal, nImpTotal, nImpAuxi, nDescto1, nDescto2
  LOCAL nDescuentos, nNumCuenta, cNumCompra, nCostoReal
  LOCAL nFolioFactura, cSQLQuery, aItem, nIVA, oEmpresa
  LOCAL aLastFolios, nFolio, nLen, aFolios, nLastFolio,nImporte

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
  IF EMPTY( ::oED_IdItem:value )
     WaitOff()
     MsgStop( "Es necesario que capture la Clave del Artículo..." )
     ::oED_IdItem:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_UnidadSat:Value)
     WaitOff()
     MsgStop( "Es necesario que capture la Unidad según el Catalogo del SAT..." )
     ::oED_UnidadSat:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_NombreItem:Value)
     WaitOff()
     MsgStop( "Es necesario que capture el nombre o descripción del Concepto..." )
     ::oED_NombreItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CostoItem:Value=0
     WaitOff()
     MsgStop( "El precio del Concepto es <CERO>,por favor verifique..." )
     ::oED_CostoItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CantidadItem:Value=0
     WaitOff()
     MsgStop( "El campo <Cantidad> del Concepto es <CERO>,por favor verifique..." )
     ::oED_CantidadItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oCbxTipoIvaPartida:nIndex=0
     WaitOff()
     MsgStop( "Es necesario que capture el Tipo de Iva para el concepto..." )
     ::oED_NombreItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:Cancel()
  ENDIF
  cSQLQuery:= "SELECT id_producto,nombre_producto FROM productos_carta "+ ;
               "WHERE id_producto='" + ::oED_IdItem:value + "'"
  aItem:= AppData:oDSOreGTouch:QueryArray(cSQLQuery)
  IF ( aItem == NIL ) .OR. ( Len( aItem ) = 0 )
     WaitOff()
     MsgAlert("El producto NO existe en la tabla... por favor verifique")
     RETURN .F.
  ENDIF
  IF !Empty( AllTrim(::oNE_ClaveCliente:Value) )
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE " + ;
                 "nif='" + ::oED_RFC:Value + "' AND "   + ;
                 "id_cliente='"+ AllTrim(::oNE_ClaveCliente:Value) + "'"
  ELSE
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                 "nif='" + ::oED_RFC:Value + "'"
  ENDIF
   WITH OBJECT ::oSQLClientes
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= cSQLQuery
      :Close()
      :lOpen := .T.
   END WITH
   WaitOff()
   cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
   oEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
   oEmpresa:Open()
   IF ::nCapturaItem == 0
      ::oSQLEmpresas:refresh()
      IF ::oSQLHistorico:lOnAppend()
         nFolioFactura:= ::oSQLEmpresas:FOL_FACTURAS + 1
         nLastFolio:= 0
         cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_historico "+;
                     "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                     "ORDER BY id_empresa,folio_factura"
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
         ::oSQLHistorico:ID_EMPRESA:= AppData:cIDCompany
         IF !EMPTY(::oSQLEmpresas:serie_factura)
            ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                            StrZero(nFolioFactura,8)
         ELSE
            ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
         ENDIF
         ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
         ::oSQLHistorico:HORA_FACTURA:= Time()
         ::oSQLHistorico:ID_CLIENTE := ::oNE_ClaveCliente:Value
         ::oSQLHistorico:RFC_CLIENTE:= ::oED_RFC:Value
         ::oSQLHistorico:TIPO_CFDI:= "Normal"
         ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
         ::oSQLHistorico:ESTATUS:= "P"
         ::oSQLHistorico:SEND_EMAIL:= "N"
         ::oSQLHistorico:VIGENTE:= "S"
         ::oSQLHistorico:FECHA_VENTA:= ::oED_FechaVenta:Value
         ::oSQLHistorico:TIPO_CFDI:= "Normal"

         IF ::oCbxTipoIvaPartida:nIndex=3 .OR. ::oCbxTipoIvaPartida:cText= "Sin IVA"
            ::oSQLHistorico:IVA_PORCIENTO:= 0
            ::oSQLHistorico:IVA:= 0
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
         dFecha_Global:= ::oSQLHistorico:fecha_factura
         xFolio_Global:= ::oSQLHistorico:folio_factura
         cEmpresa_Global:= AppData:cIDCompany
      ENDIF
      WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                      "FROM facturas_detalle AS detalle " + ;
                      "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                      "WHERE detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' " + ;
                      "AND detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
           IF :lOpen
              :Close()
           ENDIF
           IF !:lOpen
              :lOpen:= .T.
              IF !:lOpen
                 WaitOff()
                 MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                          :cLastError, "Error de conexion.." )
                 RETURN NIL
              ENDIF
           ENDIF
      END WITH
   ENDIF
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa:= ::oSQLHistorico:id_empresa
   ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
   ::oSQLDetalle:fecha_factura:= ::oSQLHistorico:fecha_factura

   ::oSQLDetalle:id_item:= ::oED_IdItem:Value
   ::oSQLDetalle:nom_item:= ::oED_NombreItem:Value
   ::oSQLDetalle:unidad:= ::oED_Unidad:cText
   ::oSQLDetalle:unidad_sat:= ::oED_UnidadSat:Value
   ::oSQLDetalle:clave_sat:= ::oED_ClaveSAT:Value
   ::oSQLDetalle:tipo_iva:= ::oCbxTipoIvaPartida:cText
   ::oSQLDetalle:cantidad:= ::oED_CantidadItem:Value
   ::oSQLDetalle:precio:= ::oED_CostoItem:Value
   ::oSQLDetalle:precio_iva:= ::oED_PrecioIVA:Value
   ::oSQLDetalle:precio_descto:= ::oED_PrecioDescto:Value
   ::oSQLDetalle:subtotal:= ::oED_CostoItem:Value * ::oED_CantidadItem:Value
   ::oSQLDetalle:total:= ::oED_CostoItem:Value * ::oED_CantidadItem:Value

   IF ::oED_DesctoItem:Value>0
      ::oSQLDetalle:descto1:= ::oED_DesctoItem:Value
      ::oSQLDetalle:descuento:= ::oED_CostoItem:Value-::oED_PrecioDescto:Value
      ::oSQLDetalle:subtotal_descuentos:= ::oED_PrecioDescto:Value * ::oED_CantidadItem:Value
   ELSE
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal_descuentos:= 0
   ENDIF
   IF ::oCbxTipoIvaPartida:cText= "Sin IVA"
      ::oSQLDetalle:subtotal_coniva:= 0
      ::oSQLDetalle:iva_importe:= 0
   ELSEIF ::oCbxTipoIvaPartida:cText= "IVA Incluido"
      nIVA:= (::oED_CostoItem:Value*::oED_CantidadItem:Value)-(::oED_PrecioIVA:Value*::oED_CantidadItem:Value)
      ::oSQLDetalle:subtotal_coniva:= ::oED_PrecioIVA:Value * ::oED_CantidadItem:Value
      ::oSQLDetalle:iva_importe:= nIVA
      ::oSQLDetalle:iva_porciento:= ::oED_IVA:Value
   ELSE
   ENDIF
   ::oSQLDetalle:Update()

   WITH OBJECT ::oSQLDetalle
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                 "FROM facturas_detalle AS detalle " + ;
                 "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                 "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                 "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
   END WITH
   ::CalculaTotal( .T. )
   WaitOff()
   ::nCapturaItem:= ::nCapturaItem + 1
   ::lAddItems:= .T.
   ::oBtnObs:lEnabled:= .F.

   ::oED_IdItem:Value  := Space(20)
   ::oED_CantidadItem:Value:= 1
   ::oED_CostoItem:value:= 0
   ::oED_DesctoItem:value:= 0
   ::oED_UnidadSat:Value:= ""
   ::oED_ClaveSAT:Value:= ""
   ::oED_Unidad:Value:= "No Aplica"
   ::oCbxTipoIvaPartida:cText:= "IVA Incluido"
   ::oCbxTipoIvaPartida:nIndex:= 1
   ::oED_NombreItem:Value:= Space(50)
   ::oED_PrecioDescto:Value:= 0.00
   ::oED_PrecioIVA:Value:= 0.00
   ::oED_ImportePartida:Value:= 0.00

  ::oED_IdItem:SetFocus()

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormFacturasOG
  LOCAL nSuma, nSubTotal, nDescuentos, nIva, nTotal, aItems, aDetalle, cQuery, nTotFlete, nIvaFlete
  LOCAL nFactorFlete, nFactorUtilidad, nCostoReal, nPrecioSugerido, nUtilidad

  WaitOn( "Actualizando datos en el servidor... por favor espere un momento" )
  IF ! AppData:oMySQLMain:Connect()
      WaitOff()
      MsgStop( "LA CONEXION CON EL SERVIDOR SE PERDIO..(MySQL)", "SoftAdmin" )
      RETURN .F.
  ENDIF
  IF ::oSqlDetalle:lOnAppend()
     ::oSqlDetalle:Cancel()
  ENDIF
  IF ::oSqlDetalle:lOnEdit()
     ::oSqlDetalle:Cancel()
  ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                 "FROM facturas_detalle AS detalle " + ;
                 "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                 "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                 "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
   END WITH
  ::CalculaTotal()

  ::oBtnOkPartida:lEnabled:= .F.
  ::oBtnUndoPartida:lEnabled:= .F.

  ::oBrwDetalle:SetFocus()

  ::oBtnSave:lEnabled    := .T.
  ::oBtnCancelar:lEnabled:= .T.
  ::oBtnAddItem:lEnabled := .T.
  ::oBtnDelItem:lEnabled := .T.

  ::lAddItem:= .F.

  WaitOff()

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerCountTimer( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,oRecno,dFechaUno,dFechaDos,cFechaUno,cFechaDos
   LOCAL aPagos,nn,nLenPagos,aMetodoPago,nIva,nSumatoria,nImporteIVA

   /*
   dFechaUno:= BoM( Date() )
   dFechaDos:= EoM( Date() )
   cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
   cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )
   cSQLQuery:= "SELECT count(*) AS tot_records FROM facturas_historico WHERE " + ;
               "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
               "fecha_factura>='" + cFechaUno + "' AND " + ;
               "fecha_factura<='" + cFechaDos + "'"
   oRecno := AppData:oMySQLMain:Query( cSQLQuery )
   oRecno:nCursorLocation:= adUseClient
   oRecno:nCursorType:= adOpenDynamic
   oRecno:nLockType:= adLockOptimistic
   oRecno:Open()
   IF ValType( oRecno )=="O"
      IF oRecno:FieldExist("tot_records")
         IF ValType( oRecno:tot_records )=="N"
            IF oRecno:tot_records != ::oSQLHistorico:RecCount()
               // ::oSQLHistorico:Refresh()
               // ::oBtnRefresh:Click()
            ENDIF
         ENDIF
      ENDIF
   ENDIF
   */
   ::oTimerCount:Stop()
   WaitOn("Actualizando registro de facturas..")
   aMetodoPago:= { "PUE Pago en una sola exhibición", ;
                   "PIP Pago inicial y parcialidades", ;
                   "PPD Pago en parcialidades o diferido"}

   aPagos := {"01 Efectivo", ;
              "02 Cheque nominativo", ;
              "03 Transferencia electrónica de fondos", ;
              "04 Tarjeta de crédito", ;
              "05 Monedero electrónico", ;
              "06 Dinero electrónico", ;
              "08 Vales de despensa", ;
              "12 Dación en pago", ;
              "13 Pago por subrogación", ;
              "14 Pago por consignación", ;
              "15 Condonación", ;
              "17 Compensación", ;
              "23 Novación", ;
              "24 Confusión", ;
              "25 Remisión de deuda", ;
              "26 Prescripción o caducidad", ;
              "27 A satisfacción del acreedor", ;
              "28 Tarjeta de débito", ;
              "29 Tarjeta de servicios", ;
              "99 Por definir"}
   nLenPagos:= Len(aPagos)
   IF ::oDBBrowse2:nLen>0
      cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                   "FROM facturas_detalle AS detalle " + ;
                   "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                   "WHERE detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "'" + ;
                   " AND detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "'"
      WITH OBJECT ::oSQLDetalleMain
           :cSelect := cSQLQuery
           :Close()
           :lOpen := .T.
           IF !:lOpen
              :Close()
              MsgStop( "No se puede abrir DETALLES" )
           ENDIF
      END WITH
      IF ::oSQLHistorico:CORREO!=NIL
         ::oMEMO_Correos:Value:= StrTran(::oSQLHistorico:CORREO,",",CRLF)
      ELSE
         ::oMEMO_Correos:Value:= ""
      ENDIF
      IF ::oSQLHistorico:NOTAS!=NIL
         ::oMemo_Notas:Value:= StrTran(::oSQLHistorico:NOTAS,",",CRLF)
      ELSE
         ::oMemo_Notas:Value:= ""
      ENDIF
      IF ::oSQLHistorico:FORMA_PAGO!=NIL
         IF !Empty(::oSQLHistorico:FORMA_PAGO)
            FOR nn:= 1 TO nLenPagos
                IF Left(aPagos[nn],2)==AllTrim(::oSQLHistorico:FORMA_PAGO)
                   ::oNE_FormaPago:Value:= aPagos[nn]
                ENDIF
            NEXT nn
         ENDIF
      ENDIF
      nLenPagos:= Len(aMetodoPago)
      IF ::oSQLHistorico:METODO_PAGO!=NIL
         IF !Empty(::oSQLHistorico:METODO_PAGO)
            FOR nn:= 1 TO nLenPagos
                IF Left(aMetodoPago[nn],3)==AllTrim(::oSQLHistorico:METODO_PAGO)
                   ::oNE_MetodoPago:Value:= aMetodoPago[nn]
                ENDIF
            NEXT nn
         ENDIF
      ENDIF
      ::oNE_FechaEmision:Value:= DToS(::oSQLHistorico:fecha_factura)+" T "+::oSQLHistorico:hora_factura
      IF ::oSQLHistorico:fecha_timbrado!= NIL .OR. !Empty(::oSQLHistorico:fecha_timbrado)
         ::oNE_FechaTimbrado:Value:= HexToString(::oSQLHistorico:fecha_timbrado)
      ENDIF
      ::oNE_CuentaPagoMain:Value:= ::oSQLHistorico:cuenta_pago
      ::oNE_FolioFiscal:Value:= ::oSQLHistorico:uuid
      ::oNE_DateSale:Value:= ::oSQLHistorico:fecha_venta
      ::oNE_NumberSale:Value:= ::oSQLHistorico:folio_venta
      ::oNE_TotalSale:Value:= ::oSQLHistorico:total_venta
      ::oNE_Facturado:Value:= ::oSQLHistorico:total

      ::oNE_SumatoriaMain:Value:= ::oSQLHistorico:sumatoria
      ::oNE_PorCientoDesctoMain:Value:= ::oSQLHistorico:descto1
      ::oNE_ImporteDesctoMain:Value:= ::oSQLHistorico:descuentos

      ::oNE_PorCientoIvaMain:Value:= ::oSQLHistorico:iva_porciento
      ::oNE_ImporteIvaMain:Value:= ::oSQLHistorico:iva
      ::oNE_SubTotalIvaMain:Value:= ::oSQLHistorico:subtotal_iva
      ::oNE_TotalGeneralMain:Value:= ::oSQLHistorico:total

      nIva := 0
      nSumatoria:= 0
      nImporteIVA:= 0
      WITH OBJECT ::oSQLDetalleMain
         :GoTop()
         DO WHILE ! :Eof()
            IF ::oSQLDetalleMain:iva_importe > 0
               nIva := ::oSQLDetalleMain:iva_importe
            ELSE
               nIva := 0
            ENDIF
            nSumatoria += ::oSQLDetalleMain:total
            nImporteIVA += ::oSQLDetalleMain:iva_importe
            :Skip()
         ENDDO
      END WITH
      ::oBrwDetalleMain:aCols[9]:cFooter:= Transform( nImporteIVA, "9,999,999.99" )
      ::oBrwDetalleMain:aCols[10]:cFooter:= Transform( nSumatoria, "9,999,999.99" )
      ::oSQLDetalleMain:GoTop()
   ENDIF
   WaitOff()

RETURN NIL

//------------------------------------------------------------------------------
METHOD TimerHoraFacturaTimer( oSender ) CLASS TFormFacturasOG
   ::oNE_HoraFactura:Value:= Time()
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxEjercicioChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasOG
 LOCAL cSQLQuery, aYears, aFacturas, aFacs, nPos, dFechaUno, dFechaDos, cFechaUno, cFechaDos
 LOCAL dFecha, nMes, nMesActual, aMeses

 aMeses:= { "Enero", ;
            "Febrero", ;
            "Marzo", ;
            "Abril", ;
            "Mayo", ;
            "Junio", ;
            "Julio", ;
            "Agosto", ;
            "Septiembre", ;
            "Octubre", ;
            "Noviembre", ;
            "Diciembre", "" }

   dFecha:= "01/" + StrZero( Month( Date() ), 2 ) + "/" + oSender:cText

   dFechaUno:= BoM( CToD( dFecha ) )
   dFechaDos:= EoM( CToD( dFecha ) )
   cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
   cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )

   WITH OBJECT ::oSQLHistorico
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
               "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
               "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
               "master.fecha_factura>='" + cFechaUno + "' AND " + ;
               "master.fecha_factura<='" + cFechaDos + "' ORDER BY master.folio_factura"
      :Close()
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            WaitOff()
            MsgStop( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
               :cLastError, ;
               "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      ENDIF
   END
   ::oDBBrowse2:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD DBBrowse2Column1GetData( oSender, Value, nImage ) CLASS TFormFacturasOG
   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column2GetData( oSender, Value, nImage ) CLASS TFormFacturasOG
   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column3GetData( oSender, Value, nImage ) CLASS TFormFacturasOG
   DO CASE
   CASE Value == "S"; nImage := 6; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUndoGlobalClick( oSender ) CLASS TFormFacturasOG
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
   ::oFolderPage3:lEnabled:= .F.
   ::oTabCtrl:nIndex:= 1
   ::oBrwNotasDeVenta:Zap()
   ::oBrwPropinas:Zap()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage ) CLASS TFormFacturasOG

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPropinasColumn5GetData( oSender, Value, nImage ) CLASS TFormFacturasOG
  LOCAL nLenRows

  nLenRows:= Len( ::oBrwPropinas:aArrayData )
  IF nLenRows > 0
     nImage:= If( ::oBrwPropinas:aArrayData[::oBrwPropinas:nArrayAt,6] == "S", 1, 2 )
     Value := ""
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarFacturaGlobalClick( oSender ) CLASS TFormFacturasOG
  LOCAL oEmpresa,cSQLQuery,lNuevo,nFolioFactura,nIva,nLastFolio,nLen,aLastFolios,aFolios
  LOCAL cNombre,nPosCrlf,nCuantasVentas,nVenta,nTotFacturado,cTipoSoftware,nErrorCode
  LOCAL cFileVentas,cMES_ANIO ,cDirXML,cFilePropinas,aVentas,cFolios,nImporte,nSubTotal
  LOCAL cEntero,cDecimal,cImporte,cFormaPago,oSQLVentas,cFechaDeVenta,lAlerta,nRecnoMaster

  lNuevo:= .F.
  lAlerta:= .F.
  oSender:lEnabled:= .F.
  WaitOn()
  nSubTotal:= 0
  FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
      DO CASE
         CASE ::oRM_Ventas:nIndex==1
              nSubTotal:= aVentas[8]
         CASE ::oRM_Ventas:nIndex==2 .OR. ;
              ::oRM_Ventas:nIndex==3 .OR. ;
              ::oRM_Ventas:nIndex==4
              IF aVentas[8]== 0
                 nSubTotal:= aVentas[5]
              ENDIF
         CASE ::oRM_Ventas:nIndex==6
              IF aVentas[8]== 0
                 nSubTotal:= aVentas[4]+aVentas[5]
              ENDIF
      ENDCASE
      IF nSubTotal < 0
         lAlerta:= .T.
      ENDIF
  NEXT
  IF lAlerta
     WaitOff()
     MsgAlert("EXISTE VENTAS CON SALDO POR FACTURAR EN <NEGATIVOS>, POR FAVOR"+CRLF+;
              "REVISE Y CORRIJA EN EL PROGRAMA AUXILAR DE VENTAS COBRADAS..","CFDI-Oregano" )
     RETURN .F.
  ENDIF
  IF ::oChkFacturarPorLote:lChecked
     ::CrearFacturasPorLotes()
     ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
     ::oFolderPage3:lEnabled:= .F.
     ::oBrwNotasDeVenta:Zap()
     ::oBrwPropinas:Zap()
     ::aBrwVentasCredito:aArrayData:= {}
     ::aBrwVentasDebito:aArrayData:= {}
     ::aBrwVentasEfectivo:aArrayData:= {}
     ::oBtnRefresh:Click()
     ::oTabCtrl:nIndex:= 1
     ::oDBBrowse2:SetFocus(.T.)
     WaitOff()
     oSender:lEnabled:= .T.
     RETURN .T.
  ENDIF
  IF ::oSQLHistorico:lOnAppend()
     lNuevo:= .T.
     ::oSQLEmpresas:Refresh()
     nFolioFactura:= ::oSQLEmpresas:fol_facturas + 1
     nLastFolio:= 0
     cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_historico "+;
                 "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                 "ORDER BY id_empresa,folio_factura"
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
     ::oSQLEmpresas:fol_facturas:= nFolioFactura
     ::oSQLEmpresas:Update()
	  ::oSQLHistorico:id_empresa:= AppData:cIDCompany
	  ::oSQLHistorico:serie:= IF(::oSQLEmpresas:SERIE_FACTURA!=NIL .and. !Empty(::oSQLEmpresas:SERIE_FACTURA), ::oSQLEmpresas:SERIE_FACTURA, "" )
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
      ENDIF
	  ::oSQLHistorico:estatus:= "P"
	  ::oSQLHistorico:vigente:= "S"
	  ::oSQLHistorico:send_email:= "N"
	  ::oSQLHistorico:tipo_comprobante:= "I"
	  ::oSQLHistorico:tipo_factura:= "Global"
	  ::oSQLHistorico:tipo_cfdi:= "Global"
	  ::oSQLHistorico:tipo_consumo:= "Global"
	  ::oSQLHistorico:factura_deldia:= ""
	  ::oSQLHistorico:tipo_impuesto:= "002"
	  ::oSQLHistorico:metodo_pago:= "PUE"
	  ::oSQLHistorico:uso_cfdi:= "P01"
   ENDIF
   cFormaPago:= ::oCbxFormaPagoGlobal:aItems[::oCbxFormaPagoGlobal:nIndex]
   cFormaPago:= Left( cFormaPago, 2 )

	::oSQLHistorico:fecha_factura:= ::oED_FechaFacturaGlobal:Value
	::oSQLHistorico:hora_factura:= ::oNE_TimeFacturaGlobal:cTime
	::oSQLHistorico:fecha_venta:= ::oED_FechaNotasVenta:Value
	::oSQLHistorico:fecha_pago:= ::oED_FechaNVFinal:Value
	::oSQLHistorico:forma_pago:= cFormaPago
	::oSQLHistorico:cuenta_pago:= ""
	::oSQLHistorico:condiciones_pago:= "CONTADO"
	::oSQLHistorico:id_cliente:= ::oNE_IDClienteGlobal:Value
	::oSQLHistorico:rfc_cliente:= ::oED_RfcClienteGlobal:Value
   ::oSQLHistorico:nom_cliente:= "VENTAS AL PUBLICO EN GENERAL"
	::oSQLHistorico:sumatoria:= ::oNE_SubTotalGlobal:Value
	::oSQLHistorico:iva_porciento:= 0.00 // 160000
	::oSQLHistorico:iva:= ::oNE_IVAGlobal:Value
	::oSQLHistorico:total:= ::oNE_TotalGlobal:Value
	::oSQLHistorico:total_venta:= ::oNE_TotalGlobal:Value

   IF ::oCbxDetalleFolios:nIndex==1
      ::oSQLHistorico:notas:= ::oED_Concepto:Value
   ELSE
      ::oSQLHistorico:notas:= ::oED_DescripcionGlobal:Value
   ENDIF
   IF !Empty(::oED_FechaNVFinal:Value)
      ::oSQLHistorico:fecha_pago:= ::oED_FechaNVFinal:Value
   ENDIF
   ::oSQLHistorico:Update()
   nRecnoMaster:= ::oSQLHistorico:Recno()

   dFecha_Global:= ::oSQLHistorico:fecha_factura
   xFolio_Global:= ::oSQLHistorico:folio_factura
   cEmpresa_Global:= AppData:cIDCompany
   IF ::oCbxDetalleFolios:nIndex==1
      /*
      cFolios:= ""
      ::oED_DescripcionGlobal:lEnabled:= .T.
      FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
          IF ValType(aVentas[2])=="N"
             cFolios+= AllTrim(Str(aVentas[2]))+","
          ELSEIF ValType(aVentas[2])=="C"
             cFolios+= AllTrim(aVentas[2])+","
          ENDIF
      NEXT
      cFolios:= SubStr(cFolios,1,Len(cFolios)-1 )
      */
      ::oED_Concepto:Value:= "Venta"
      // ::oED_DescripcionGlobal:Value:= cFolios
      // ::oED_DescripcionGlobal:lEnabled:= .F.
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= AppData:cIDCompany
      ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
      ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
      ::oSQLDetalle:id_item:= AllTrim(::oNE_NoIdentificacion:Value)
      ::oSQLDetalle:nom_item:= AllTrim(::oED_Concepto:Value)
      ::oSQLDetalle:descripcion_item:= AllTrim(::oED_DescripcionGlobal:Value)
      ::oSQLDetalle:unidad:= ""
      ::oSQLDetalle:unidad_sat:= "ACT"
      ::oSQLDetalle:clave_sat:= "01010101"
      ::oSQLDetalle:tipo_iva:= "IVA Incluido"
      ::oSQLDetalle:cantidad:= 1
      ::oSQLDetalle:iva_porciento:= 0.00
      ::oSQLDetalle:precio_descto:= 0.00
      ::oSQLDetalle:precio:= ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:precio_iva:= 0
      ::oSQLDetalle:subtotal:= ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:subtotal_coniva:= 0
      ::oSQLDetalle:total:= ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:iva_importe:= 0.00
      ::oSQLDetalle:descuento:= 0.00
      ::oSQLDetalle:subtotal_descuentos:= 0.00
      ::oSQLDetalle:Update()
   ELSE
      IF ::oRM_Ventas:nIndex==5
         FOR EACH aVentas IN ::oBrwPropinas:aArrayData
            IF ::oCbxIVA:nIndex==2
               nSubTotal:= aVentas[4]/1.16
               nSubTotal:= redondear( nSubTotal, 4 )
               nSubTotal:= redondear( nSubTotal, 2 )
               nIva:= aVentas[4] - nSubTotal
               nIva:= redondear( nIva, 4 )
               nIva:= redondear( nIva, 2 )
               nImporte:= redondear(aVentas[4], 4 )
               nImporte:= redondear(nImporte, 2 )

               nSubTotal:= aVentas[4]/1.16
               cImporte:= AllTrim(Str(nSubTotal))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cImporte:= cEntero+"."+cDecimal
               nSubTotal:= Val(cImporte)

               nIva:= aVentas[4] - nSubTotal
               cImporte:= AllTrim(Str(nIva))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cImporte:= cEntero+"."+cDecimal
               nIva:= Val(cImporte)

               nImporte:= aVentas[4]
               cImporte:= AllTrim(Str(nImporte))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cImporte:= cEntero+"."+cDecimal
               nImporte:= Val(cImporte)

            ELSE
               nSubTotal:= aVentas[4]
               nIva:= 0.00
               nImporte:= aVentas[4]
            ENDIF
            ::oSQLDetalle:AddNew()
            ::oSQLDetalle:id_empresa:= AppData:cIDCompany
            ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
            ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
            ::oSQLDetalle:id_item:= aVentas[1]+"-"+AllTrim(Str(aVentas[2]))
            ::oSQLDetalle:nom_item:= "Venta"
            ::oSQLDetalle:descripcion_item:= ""
            ::oSQLDetalle:unidad:= ""
            ::oSQLDetalle:unidad_sat:= "ACT"
            ::oSQLDetalle:clave_sat:= "01010101"
            ::oSQLDetalle:tipo_iva:= "IVA Incluido"
            ::oSQLDetalle:cantidad:= 1
            ::oSQLDetalle:iva_porciento:= 0.00
            ::oSQLDetalle:precio_descto:= 0.00
            ::oSQLDetalle:precio:= aVentas[4]
            ::oSQLDetalle:precio_iva:= nSubTotal
            ::oSQLDetalle:subtotal:= aVentas[4]
            ::oSQLDetalle:subtotal_coniva:= nSubTotal
            ::oSQLDetalle:total:= nImporte
            ::oSQLDetalle:iva_importe:= nIva
            ::oSQLDetalle:descuento:= 0.00
            ::oSQLDetalle:subtotal_descuentos:= 0.00
            ::oSQLDetalle:Update()
            ProcessMessages()
         NEXT nn
      ELSE
         FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
            DO CASE
               CASE ::oRM_Ventas:nIndex==1
                    // aVentas[8]:= aVentas[8]
               CASE ::oRM_Ventas:nIndex==2 .OR. ;
                    ::oRM_Ventas:nIndex==3 .OR. ;
                    ::oRM_Ventas:nIndex==4
                    IF aVentas[8]== 0
                       aVentas[8]:= aVentas[5]
                    ENDIF
               CASE ::oRM_Ventas:nIndex==6
                    IF aVentas[8]== 0
                       aVentas[8]:= aVentas[4]+aVentas[5]
                    ENDIF
            ENDCASE
            IF ::oCbxIVA:nIndex==2
               nSubTotal:= aVentas[8]/1.16
               nSubTotal:= redondear( nSubTotal, 4 )
               nSubTotal:= redondear( nSubTotal, 2 )
               nIva:= aVentas[8] - nSubTotal
               nIva:= redondear( nIva, 4 )
               nIva:= redondear( nIva, 2 )
               nImporte:= redondear(aVentas[8], 4 )
               nImporte:= redondear(nImporte, 2 )

               nSubTotal:= aVentas[8]/1.16
               cImporte:= AllTrim(Str(nSubTotal))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cImporte:= cEntero+"."+cDecimal
               nSubTotal:= Val(cImporte)

               nIva:= aVentas[8] - nSubTotal
               cImporte:= AllTrim(Str(nIva))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cImporte:= cEntero+"."+cDecimal
               nIva:= Val(cImporte)

               nImporte:= aVentas[8]
               cImporte:= AllTrim(Str(nImporte))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cImporte:= cEntero+"."+cDecimal
               nImporte:= Val(cImporte)
            ELSE
               nSubTotal:= aVentas[8]
               nIva:= 0.00
               nImporte:= aVentas[8]
            ENDIF
            ::oSQLDetalle:AddNew()
            ::oSQLDetalle:id_empresa:= AppData:cIDCompany
            ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
            ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
            ::oSQLDetalle:id_item:= aVentas[1]+"-"+AllTrim(Str(aVentas[2]))
            ::oSQLDetalle:nom_item:= "Venta"
            ::oSQLDetalle:descripcion_item:= ""
            ::oSQLDetalle:unidad:= ""
            ::oSQLDetalle:unidad_sat:= "ACT"
            ::oSQLDetalle:clave_sat:= "01010101"
            ::oSQLDetalle:tipo_iva:= "IVA Incluido"
            ::oSQLDetalle:cantidad:= 1
            ::oSQLDetalle:iva_porciento:= 0.00
            ::oSQLDetalle:precio_descto:= 0.00
            ::oSQLDetalle:precio:= aVentas[8]
            ::oSQLDetalle:precio_iva:= nSubTotal
            ::oSQLDetalle:subtotal:= aVentas[8]
            ::oSQLDetalle:subtotal_coniva:= nSubTotal
            ::oSQLDetalle:total:= nImporte
            ::oSQLDetalle:iva_importe:= nIva
            ::oSQLDetalle:descuento:= 0.00
            ::oSQLDetalle:subtotal_descuentos:= 0.00
            ::oSQLDetalle:Update()

            cFechaDeVenta:= DToS(CToD(aVentas[1]))

            IF ::oSQLEmpresas:tipo_factura == "OT"
                cSQLQuery := "SELECT * FROM mesas_historico WHERE " + ;
                             "folio_venta='" + AllTrim(Str(aVentas[2])) + "' AND " + ;
                             "fecha_venta='" + cFechaDeVenta + "'"
                oSQLVentas:= AppData:oDSOreGTouch:Query( cSQLQuery )
                oSQLVentas:nCursorLocation:= adUseClient
                oSQLVentas:nCursorType:= adOpenDynamic
                oSQLVentas:nLockType:= adLockOptimistic
                oSQLVentas:Open()
                IF oSQLVentas:RecCount() > 0
                   oSQLVentas:Edit()
                   oSQLVentas:folio_factura:= ::oSQLHistorico:folio_factura
                   IF oSQLVentas:tot_facturado < oSQLVentas:tot_venta
                      oSQLVentas:tot_facturado:= oSQLVentas:tot_facturado + aVentas[8]
                   ELSE
                      oSQLVentas:tot_facturado:= aVentas[8]
                   ENDIF
                   oSQLVentas:UpDate()
                ENDIF
            ENDIF
            ProcessMessages()
         NEXT nn
      ENDIF
   ENDIF
   nCuantasVentas:= Len( ::oBrwNotasDeVenta:aArrayData )
   cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   nErrorCode:= 0

   cMES_ANIO := Upper( CMonth( dFecha_Global ) ) + "_" + ;
                StrZero( Year( dFecha_Global ), 4 )

   cDirXML:= SetGetDirXML( cMES_ANIO )

   IF ::oSQLHistorico:SERIE!=NIL
      IF !Empty(::oSQLHistorico:SERIE)
         cFileVentas:= cDirXML + "\" + ;
                        AllTrim( ::oSQLEmpresas:NIF ) + ;
                        AllTrim( ::oSQLHistorico:SERIE ) + ;
                        AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".VTA"
      ELSE
         cFileVentas:= cDirXML + "\" + ;
                        AllTrim( ::oSQLEmpresas:NIF ) + ;
                        AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".VTA"
      ENDIF
   ELSE
         cFileVentas:= cDirXML + "\" + ;
                        AllTrim( ::oSQLEmpresas:NIF ) + ;
                        AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".VTA"
   ENDIF
   IF ::oSQLHistorico:SERIE!=NIL
      IF !Empty(::oSQLHistorico:SERIE)
         cFilePropinas:= cDirXML + "\" + ;
                        AllTrim( ::oSQLEmpresas:NIF ) + ;
                        AllTrim( ::oSQLHistorico:SERIE ) + ;
                        AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PRO"
      ELSE
         cFilePropinas:= cDirXML + "\" + ;
                        AllTrim( ::oSQLEmpresas:NIF ) + ;
                        AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PRO"
      ENDIF
   ELSE
      cFilePropinas:= cDirXML + "\" + ;
                     AllTrim( ::oSQLEmpresas:NIF ) + ;
                     AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PRO"
   ENDIF
   ft_SaveArr( ::oBrwNotasDeVenta:aArrayData, cFileVentas, @nErrorCode )
   ft_SaveArr( ::oBrwPropinas:aArrayData, cFilePropinas, @nErrorCode )
   IF cTipoSoftware=="OT"  // 4377
      WaitOff()
      WaitOn("Actualizando ventas facturadas")
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            FOR nVenta:= 1 TO nCuantasVentas
                nTotFacturado:= 0
                IF ::oBrwNotasDeVenta:aArrayData[nVenta,4] > 0 .and. ::oBrwNotasDeVenta:aArrayData[nVenta,5] > 0
                   nTotFacturado:= ::oBrwNotasDeVenta:aArrayData[nVenta,4] + ::oBrwNotasDeVenta:aArrayData[nVenta,5]
                ELSE
                   IF ::oBrwNotasDeVenta:aArrayData[nVenta,4] > 0
                      nTotFacturado:= ::oBrwNotasDeVenta:aArrayData[nVenta,4]
                   ENDIF
                   IF ::oBrwNotasDeVenta:aArrayData[nVenta,5] > 0
                      nTotFacturado:= ::oBrwNotasDeVenta:aArrayData[nVenta,5]
                   ENDIF
                ENDIF
                ProcessMessages()
            NEXT
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            WaitOff()
            MsgStop( "Ha ocurrido un Error en el Servidor..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
           ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
           ::oFolderPage3:lEnabled:= .F.
           ::oTabCtrl:nIndex:= 1
           ::oBrwNotasDeVenta:Zap()
           ::oBrwPropinas:Zap()
           oSender:lEnabled:= .T.
           ::oDBBrowse2:SetFocus(.T.)
           RETURN .T.
      END SEQUENCE
      WaitOff()
   ELSE
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :Close()
      :cSelect    := "SELECT * FROM facturas_detalle " + ;
                     "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                     "folio_factura='"    + ::oSQLHistorico:folio_factura + "' ORDER BY folio_factura"
      :lOpen := .T.
   END WITH
   ::oSQLHistorico:GoTo(nRecnoMaster)
   ::CalculaTotalGlobal(.T.)
   ::oSQLDetalle:Close()

   oSender:lEnabled:= .T.
   ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
   ::oFolderPage3:lEnabled:= .F.
   ::oTabCtrl:nIndex:= 1
   ::oBrwNotasDeVenta:Zap()
   ::oBrwPropinas:Zap()
   ::oBtnRefresh:Click()
   ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

  // ec9119534f    modem primavera
//------------------------------------------------------------------------------
METHOD CalculaTotalGlobal( lGrabarTotales ) CLASS TFormFacturasOG
   LOCAL nRecNo,nSubTotal,nIva,cSQLQuery,oSQLCliente,cEntero,cDecimal,cSubTotalIVA
   LOCAL cImporte

   DEFAULT lGrabarTotales TO .F.

   nRecNo:= ::oSQLDetalle:RecNo()
   nIva:= 0
   ::oNE_SubTotalGlobal:Value:= 0
   ::oNE_IvaGlobal:Value:= 0
   ::oNE_TotalGlobal:Value:= 0

   ::oSQLDetalle:GoTop()
   DO WHILE ! ::oSQLDetalle:Eof()
      IF ::oSQLDetalle:iva_importe>0
         cImporte:= AllTrim(Str(::oSQLDetalle:subtotal_coniva))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oNE_SubTotalGlobal:Value += val(cSubTotalIVA)
         cImporte:= AllTrim(Str(::oSQLDetalle:iva_importe))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oNE_IvaGlobal:Value += Val(cSubTotalIVA)
      ELSE
         cImporte:= AllTrim(Str(::oSQLDetalle:precio))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oNE_SubTotalGlobal:Value+= Val(cSubTotalIVA)
      ENDIF
      ::oSQLDetalle:Skip()
   ENDDO
   ::oNE_TotalGlobal:Value:= ::oNE_SubTotalGlobal:Value +::oNE_IvaGlobal:Value
   IF lGrabarTotales
      cSQLQuery:= "UPDATE facturas_historico SET "+;
                  "sumatoria='"+ AllTrim(Str(::oNE_SubTotalGlobal:Value))+"',"+;
                  "iva='"+ AllTrim(Str(::oNE_IvaGlobal:Value))+"',"+;
                  "descuentos='0.00',"+;
                  "total='"+ AllTrim(Str(::oNE_TotalGlobal:Value))+"' "+;
                  "WHERE "+;
                  "folio_factura='"+xFolio_Global+"' AND "+;
                  "fecha_factura='"+DToS(dFecha_Global)+"' AND "+;
                  "id_empresa='"+cEmpresa_Global+"'"
      AppData:oMySQLMain:Execute( cSQLQuery )
   ENDIF
   ::oSQLDetalle:GoTo( nRecNo )
   ::oSQLHistorico:RefreshCurrent()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnRefreshClick( oSender ) CLASS TFormFacturasOG

   WaitOn("Actualinzando facturas..")
   WITH OBJECT ::oSQLHistorico
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM facturas_historico WHERE " + ;
                   "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                   "month(fecha_factura)='" + AllTrim(Str(Month( Date() ))) + "' AND " + ;
                   "year(fecha_factura)='" + AllTrim(Str(year(date() ))) + "' "+;
                   "ORDER BY fecha_factura,folio_factura"
        :lOpen := .T.
   END
   WaitOff()
   ::oSQLHistorico:GoBottom()
   ::oDBBrowse2:Refresh(.T.)
   ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxMesEjercicioChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasOG
 LOCAL cSQLQuery, aYears, aFacturas, aFacs, nPos, dFechaUno, dFechaDos, cFechaUno, cFechaDos
 LOCAL dFecha, nMes, nMesActual, aMeses

 dFecha:= "01/" + StrZero( nIndex, 2 ) + "/" + ::oCbxEjercicio:cText

 dFechaUno:= BoM( CToD( dFecha ) )
 dFechaDos:= EoM( CToD( dFecha ) )
 cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
 cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )
 WaitOn("Recuperando facturas..")
 WITH OBJECT ::oSQLHistorico
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                 "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
                 "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                 "master.fecha_factura>='" + cFechaUno + "' AND " + ;
                 "master.fecha_factura<='" + cFechaDos + "' ORDER BY master.folio_factura"
      :Close()
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            WaitOff()
            MsgStop( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
               :cLastError, ;
               "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      ENDIF
 END
 WaitOff()
 ::oDBBrowse2:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPropinasColumn4PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormFacturasOG
 LOCAL aTotales,nn,nLenArray

 aTotales:= {0,0,0,0,0}
 IF !::oBrwPropinas:IsMultipleEdit() .and. !lCanceled
     ::oBrwPropinas:SetValue( 4, Value )
 ENDIF
 ::oBrwPropinas:Refresh(.T.)
 nLenArray:= Len(::oBrwPropinas:aArrayData)
 FOR nn:= 1 TO nLenArray
     aTotales[3]+= ::oBrwPropinas:aArrayData[nn,3] // TARJETAS
     aTotales[4]+= ::oBrwPropinas:aArrayData[nn,4] // PROPINAS
 NEXT nn
 ::oNE_SubTotalGlobal:Value:= aTotales[4]
 ::oNE_IVAGlobal:Value:= 0
 ::oNE_TotalGlobal:Value:= aTotales[4]

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormFacturasOG
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]>0
     IF !::oBrwNotasDeVenta:IsMultipleEdit() .and. !lCanceled
         ::oBrwNotasDeVenta:SetValue( 6, Value )
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit ) CLASS TFormFacturasOG
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]=0
     RETURN .F.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditarConceptoClick( oSender ) CLASS TFormFacturasOG
   ::oNE_SubTotalGlobal:lEnabled:= .T.
   ::oED_Concepto:lEnabled:= .T.
   ::oNE_IvaGlobal:lEnabled:= .T.
   ::oNE_TotalGlobal:lEnabled:= .T.
   ::oED_DescripcionGlobal:lEnabled:= .T.
   ::oNE_SubTotalGlobal:SetFocus(.T.)
   ::oED_DescripcionGlobal:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveConceptoClick( oSender ) CLASS TFormFacturasOG
   ::oNE_SubTotalGlobal:lEnabled:= .F.
   ::oNE_IvaGlobal:lEnabled:= .F.
   ::oNE_TotalGlobal:lEnabled:= .F.
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
   ::oBrwNotasDeVenta:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasOG
  LOCAL aTotales,aVentas

  IF nKey== VK_DELETE
     aTotales:= {0,0}
     IF MsgYesNo( "ESTÁ SEGURO DE ELIMINAR LA VENTA?", "Borrar Venta CFDI 3.3" )
        WaitOn("Actualizando relación de folios y totales", "CFDI 3.3")
        ::oBrwNotasDeVenta:Delete()
        ::oNE_SubTotalGlobal:Value:= 0
        ::oNE_TotalGlobal:Value:= 0
        /*
        nLenArray:= Len(::oBrwNotasDeVenta:aArrayData)
        FOR nn:= 1 TO nLenArray
            aTotales[1]+= ::oBrwNotasDeVenta:aArrayData[nn,4] //EFECTIVO
            aTotales[2]+= ::oBrwNotasDeVenta:aArrayData[nn,5] //Tarjetas
            ::oBrwNotasDeVenta:aCols[2]:cFooter := "Totales-:"
            ::oBrwNotasDeVenta:aCols[4]:cFooter := Transform( aTotales[1],"999,999.99")
            ::oBrwNotasDeVenta:aCols[5]:cFooter := Transform( aTotales[2],"999,999.99")
            ::oNE_SubTotalGlobal:Value:= ::oNE_SubTotalGlobal:Value + ::oBrwNotasDeVenta:aArrayData[nn,8]
            ::oNE_TotalGlobal:Value:= ::oNE_TotalGlobal:Value + ::oBrwNotasDeVenta:aArrayData[nn,8]
        NEXT nn
        */
        FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
            aTotales[1]+= aVentas[4] //EFECTIVO
            aTotales[2]+= aVentas[5] //Tarjetas
            ::oBrwNotasDeVenta:aCols[2]:cFooter := "Totales-:"
            ::oBrwNotasDeVenta:aCols[4]:cFooter := Transform( aTotales[1],"999,999.99")
            ::oBrwNotasDeVenta:aCols[5]:cFooter := Transform( aTotales[2],"999,999.99")
            ::oNE_TotalGlobal:Value:= ::oNE_TotalGlobal:Value + aVentas[8]
            ::oNE_SubTotalGlobal:Value:= ::oNE_SubTotalGlobal:Value + aVentas[8]
        NEXT

        WaitOff()
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPropinasKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasOG
   LOCAL aTotales,nLenArray,nn

   IF nKey== VK_DELETE
      ::oBrwPropinas:Delete()
      aTotales:= {0,0,0,0,0}
      nLenArray:= Len(::oBrwPropinas:aArrayData)
      FOR nn:= 1 TO nLenArray
          aTotales[3]+= ::oBrwPropinas:aArrayData[nn,3] // TARJETAS
          aTotales[4]+= ::oBrwPropinas:aArrayData[nn,4] // PROPINAS
      NEXT nn
      ::oNE_SubTotalGlobal:Value:= aTotales[4]
      ::oNE_IVAGlobal:Value:= 0
      ::oNE_TotalGlobal:Value:= aTotales[4]
   ENDIF
RETURN Nil

#include "fastreph.ch"

//------------------------------------------------------------------------------
METHOD ModImprimirFormato( oSender ) CLASS TFormFacturasOG
   LOCAL cFileXML,cDirPDF,cMES_ANIO,cFilePDF

   IF ::oDBBrowse2:nRowSel > 0
      WITH OBJECT TFormImprimirCFDI():New(Self)
           :ShowModal()
           IF :nModalResult==mrOK
              IF :nQueSeImprime == 888
                 ::PrinterCFDI_Carta()
              ELSEIF :nQueSeImprime == 777
                 // ROLLO TERMICO
                 ::PrinterCFDI_Rollo()
              ENDIF
           ENDIF
      END WITH
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD PrinterCFDI_Rollo( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,oSQLClientes
  LOCAL cTotalLetras,cDirXML,cFileQR,cCadenaQR,cMES_ANIO,cXML,nPos1,nPos2,cNoCertificado
  LOCAL cLugarExpedicion,cFormaPago,cDomiCliente,cNombreSuc,cRazonSuc,cFechaTimbrado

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

  cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
              "?id=" + AllTrim(::oSQLHistorico:uuid) + ;
              "&re=" + AllTrim(oSQLEmpresas:nif)         + ;
              "&rr=" + ALLTRIM(::oSQLHistorico:rfc_cliente)  + ;
              "&tt=" + AllTrim( Str(::oSQLHistorico:total) ) + ;
              "&fe=" + Right(AllTrim(::oSQLHistorico:sello_timbre),8)

  SaveCode(cCadenaQR,cFileQR)

  cLugarExpedicion:= AllTrim(oSQLEmpresas:COLONIA)+", "+;
                     AllTrim(oSQLEmpresas:MUNICIPIO)+" " + AllTrim(oSQLEmpresas:ESTADO)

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
              "id_formaspago='" + AllTrim(::oSQLHistorico:forma_pago) + "'"

  oSQLMetodo:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLMetodo:nCursorLocation:= adUseClient
  oSQLMetodo:nCursorType:= adOpenDynamic
  oSQLMetodo:nLockType:= adLockOptimistic
  oSQLMetodo:OPen()

  cMetodoPago:= oSQLMetodo:id_formaspago+" "+oSQLMetodo:nombre_pago
  IF cMetodoPago=NIL
     cMetodoPago:= ""
  ENDIF

  cFormaPago:= ""
  IF Left(::oSQLHistorico:metodo_pago,3)=="PUE"
     cFormaPago:="PUE Pago en una sola exhibición"
  ELSEIF Left(::oSQLHistorico:metodo_pago,3)=="PIP"
     cFormaPago:="PIP Pago inicial y parcialidades"
  ELSEIF Left(::oSQLHistorico:metodo_pago,3)=="PPD"
     cFormaPago:="PPD Pago en parcialidades o diferido"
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
  oFR:AddVariable( "ROLLO", "cUsoCfdi",  ("'"+cUsoCFDI+"'") )
  oFR:AddVariable( "ROLLO", "cFechaTimbrado",  ("'"+cFechaTimbrado+"'") )
  oFR:AddVariable( "ROLLO", "cMetodoDePago",  ("'"+cMetodoPago+"'") )
  oFR:AddVariable( "ROLLO", "cFormaDePago",  ("'"+cFormaPago+"'") )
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

  WaitOff()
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
METHOD PrinterCFDI_Carta( oSender, oNextCtl ) CLASS TFormFacturasOG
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

  WaitOff()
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
METHOD ED_RfcPagosBtnClick( oSender, Value ) CLASS TFormFacturasOG

   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
      :oFolderClientes:nIndex:= 1
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::cID_Cliente := :cID_Cliente
         ::oNE_ClaveCliente:Value:= :cID_Cliente
         ::oNE_ClaveClientePagos:Value:= :cID_Cliente
      ENDIF
   END WITH
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RfcPagosExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL cSQLQuery,cRFC,cChar,nLenRFC,nMes,nDia

  IF ( oNextCtl == ::oED_FechaPagoPagos  ) .OR. ;
     ( oNextCtl == ::oCbxFormaPago_Pagos    ) .OR. ;
     ( oNextCtl == ::oCbxMetodoPago_Pagos ) .OR. ;
     ( oNextCtl == ::oED_MontoDelPago ) .OR. ;
     ( oNextCtl == ::oCbxComprobante_Pagos )
     IF Empty(AllTrim( oSender:value ))
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
     ENDIF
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
                :oFolderClientes:nIndex:= 1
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
     IF !Empty( AllTrim( ::oNE_ClaveClientePagos:Value ) )
         cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
                      "nif='" + oSender:value + "' AND "+;
                      "id_cliente='" + AllTrim(::oNE_ClaveClientePagos:Value) + "'"
     ELSE
        cSQLQuery:= "SELECT * FROM cat_clientes " + ;
                    "WHERE nif='"  + oSender:value + "'"
     ENDIF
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
             :oFolderClientes:nIndex:= 1
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::cID_Cliente := :cID_Cliente
                ::oNE_ClaveClientePagos:Value :=  :cID_Cliente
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
                ::oNE_NombreClientePagos:Value:= ::oSQLClientes:nombre_cliente
                ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
                ::oNE_Colonia:Value:= ::oSQLClientes:colonia
                ::oNE_CP:Value:= ::oSQLClientes:cod_postal
                ::oNE_Localidad:Value:= ::oSQLClientes:localidad
                ::oNE_Municipio:Value:= ::oSQLClientes:municipio
                ::oNE_Estado:Value:= ::oSQLClientes:estado
                RETURN .T.
             ENDIF
         END WITH
     ELSE
        IF ::oSQLClientes:RecCount()==0
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RfcPagos:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RfcPagos:Value)
                ENDIF
                :oFolderClientes:nIndex:= 1
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveClientePagos:Value :=  :cID_Cliente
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
                   ::oNE_NombreClientePagos:Value:= ::oSQLClientes:nombre_cliente
                   ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
                   ::oNE_Colonia:Value:= ::oSQLClientes:colonia
                   ::oNE_CP:Value:= ::oSQLClientes:cod_postal
                   ::oNE_Localidad:Value:= ::oSQLClientes:localidad
                   ::oNE_Municipio:Value:= ::oSQLClientes:municipio
                   ::oNE_Estado:Value:= ::oSQLClientes:estado
                   RETURN .T.
                ENDIF
            END WITH
            oSender:SetFocus()
            ::lRfcOk:= .F.
            RETURN .F.
        ELSE
           IF ::oSQLClientes:RecCount()==1
              oSender:SetFocus()
              ::lRfcOk:= .T.
              oSender:lFocused:= .F.
              oSender:Refresh()
              ::oNE_NombreClientePagos:Value:= ::oSQLClientes:nombre_cliente
              ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
              ::oNE_Colonia:Value:= ::oSQLClientes:colonia
              ::oNE_CP:Value:= ::oSQLClientes:cod_postal
              ::oNE_Localidad:Value:= ::oSQLClientes:localidad
              ::oNE_Municipio:Value:= ::oSQLClientes:municipio
              ::oNE_Estado:Value:= ::oSQLClientes:estado
              RETURN .T.
           ELSE
              WITH OBJECT TFormHelpClientes():New(Self)
                   IF !Empty( AllTrim(::oED_RfcPagos:Value) )
                      :oEditBuscar:Value:= AllTrim(::oED_RfcPagos:Value)
                   ENDIF
                   :oFolderClientes:nIndex:= 1
                   :ShowModal()
                   IF :nModalResult == mrOK
                      oSender:Value:= :cRFC_Cliente
                      ::cID_Cliente := :cID_Cliente
                      ::oNE_ClaveClientePagos:Value :=  :cID_Cliente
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
                      ::oNE_NombreClientePagos:Value:= ::oSQLClientes:nombre_cliente
                      ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
                      ::oNE_Colonia:Value:= ::oSQLClientes:colonia
                      ::oNE_CP:Value:= ::oSQLClientes:cod_postal
                      ::oNE_Localidad:Value:= ::oSQLClientes:localidad
                      ::oNE_Municipio:Value:= ::oSQLClientes:municipio
                      ::oNE_Estado:Value:= ::oSQLClientes:estado
                      RETURN .T.
                   ENDIF
               END WITH
               ::lRfcOk:= .F.
               RETURN .F.
           ENDIF
        ENDIF
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIPagosBtnClick( oSender, Value ) CLASS TFormFacturasOG
  WITH OBJECT TFormTablaSAT():New()
       :oFolderSAT:nIndex:= 1
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_item
          ::oNE_UsoCFDIPagos:Value:= :cNOM_Item
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL cSQLQuery,oSQLUsoCFDI

  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='"+oSender:value+"'"
  oSQLUsoCFDI:= AppData:oMySQLMain:Query( cSQLQuery)
  oSQLUsoCFDI:Open()
  IF oSQLUsoCFDI:reccount() = 0
     MsgStop("No existe el USO de CFDI en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_UsoCFDIPagos:Value:= oSQLUsoCFDI:nombre_usocfdi

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddDRClick( oSender ) CLASS TFormFacturasOG

   ::oED_FolioFacturaPagos:lEnabled:= .T.
   ::oED_Parcialidad_Pagos:lEnabled:= .T.
   ::oED_ImportePagado:lEnabled:= .T.
   ::oED_SaldoAnt_Pagos:lEnabled:= .T.
   ::oED_SaldoIns_Pagos:lEnabled:= .T.
   ::oLabel320:nClrText:= clWindowText
   ::oLabel324:nClrText:= clWindowText
   ::oLabel339:nClrText:= clWindowText
   ::oLabel325:nClrText:= clWindowText
   ::oLabel326:nClrText:= clWindowText
   ::oED_FolioFacturaPagos:SetFocus(.T.)
   ::oBtnOkDR:lEnabled:= .T.
   ::oBtnUndoDR:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarPagosClick( oSender ) CLASS TFormFacturasOG
  LOCAL nFolCompra, nSubTotal, nImpTotal, nImpAuxi, nDescto1, nDescto2
  LOCAL nDescuentos, nNumCuenta, cNumCompra, nCostoReal,oSQLDoctos
  LOCAL nFolioFactura,cSQLQuery,aItem,nIVA,oEmpresa
  LOCAL aLastFolios,nFolio,nLen,aFolios,nLastFolio,nImporte,oSQLDoctosR

  IF ::oSQLDoctosDR:RecCount()=0
     MsgStop("Es necesario que capture los Documentos Relacionados al pago", "CFDI 3.3")
     RETURN .F.
  ENDIF
  IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:Cancel()
  ENDIF
  IF !Empty( AllTrim(::oNE_ClaveClientePagos:Value) )
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE " + ;
                 "nif='" + ::oED_RfcPagos:Value + "' AND "   + ;
                 "id_cliente='"+ AllTrim(::oNE_ClaveClientePagos:Value) + "'"
  ELSE
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                 "nif='" + ::oED_RfcPagos:Value + "'"
  ENDIF
   WITH OBJECT ::oSQLClientes
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= cSQLQuery
      :Close()
      :lOpen := .T.
   END WITH
   WaitOff()
   cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
   oEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
   oEmpresa:Open()
   IF ::nCapturaItem == 0
      ::oSQLEmpresas:refresh()
      IF ::oSQLPagos:lOnAppend()
         nFolioFactura:= ::oSQLEmpresas:FOL_FACTURAS + 1
         nLastFolio:= 0
         cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_historico "+;
                     "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                     "ORDER BY id_empresa,folio_factura"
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
         ::oSQLPagos:id_empresa:= AppData:cIDCompany
         IF !EMPTY(::oSQLEmpresas:serie_factura)
            ::oSQLPagos:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                            StrZero(nFolioFactura,8)
         ELSE
            ::oSQLPagos:folio_factura:= StrZero(nFolioFactura,8)
         ENDIF
         ::oSQLPagos:fecha_factura:= ::oED_FechaCfdiPagos:Value
         ::oSQLPagos:hora_factura:= Time()
         ::oSQLPagos:id_cliente := ::oNE_ClaveClientePagos:Value
         ::oSQLPagos:rfc_cliente:= ::oED_RfcPagos:Value
         ::oSQLPagos:tipo_cfdi:= "Pagos"
         ::oSQLPagos:estatus:= "P"
         ::oSQLPagos:send_email:= "N"
         ::oSQLPagos:vigente:= "S"
         ::oSQLPagos:iva_porciento:= 0
         ::oSQLPagos:iva:= 0
         IF ::oSQLClientes:RecCount()>0
            ::oSQLPagos:nom_cliente:= ::oSQLClientes:nombre_cliente
            ::oSQLPagos:dom_cliente:= ::oSQLClientes:domicilio
            ::oSQLPagos:num_int_cliente:= ""
            ::oSQLPagos:num_ext_cliente:= ""
            ::oSQLPagos:col_cliente:= ::oSQLClientes:colonia
            ::oSQLPagos:codpos_cliente:= ::oSQLClientes:cod_postal
            ::oSQLPagos:loc_cliente:= ::oSQLClientes:localidad
            ::oSQLPagos:mun_cliente:= ::oSQLClientes:municipio
            ::oSQLPagos:edo_cliente:= ::oSQLClientes:estado
         ENDIF
         ::oSQLPagos:Update()
      ENDIF // aqui
      WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT * FROM facturas_detalle WHERE " + ;
                      "id_empresa='"  + ::oSQLPagos:id_empresa + "' AND " + ;
                      "folio_factura='" + ::oSQLPagos:folio_factura + "' ORDER BY id_empresa,folio_factura"
           IF :lOpen
              :Close()
           ENDIF
           :lOpen:= .T.
           IF !:lOpen
              WaitOff()
              MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                       :cLastError, "Error de conexion.." )
              RETURN NIL
           ENDIF
      END WITH
   ENDIF
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa:= ::oSQLPagos:id_empresa
   ::oSQLDetalle:folio_factura:= ::oSQLPagos:folio_factura
   ::oSQLDetalle:fecha_factura:= ::oSQLPagos:fecha_factura

   ::oSQLDetalle:id_item:= "ACT01"
   ::oSQLDetalle:nom_item:= "Pago"
   ::oSQLDetalle:unidad:= ""
   ::oSQLDetalle:tipo_iva:= "Sin IVA"
   ::oSQLDetalle:cantidad:= 1
   ::oSQLDetalle:precio:= 0
   ::oSQLDetalle:precio_iva:= 0
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:subtotal:= 0
   ::oSQLDetalle:total:= 0
   ::oSQLDetalle:unidad_sat:= "ACT"
   ::oSQLDetalle:clave_sat:= "84111506"
   ::oSQLDetalle:descto1:= 0
   ::oSQLDetalle:descuento:= 0
   ::oSQLDetalle:subtotal_descuentos:= 0
   ::oSQLDetalle:subtotal_coniva:= 0
   ::oSQLDetalle:iva_importe:= 0
   ::oSQLDetalle:Update()

   cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE '0'"
   oSQLDoctosR:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLDoctosR:Open()

   ::oSQLDoctosDR:GoTop()
   DO WHILE !::oSQLDoctosDR:Eof()
      oSQLDoctosR:AddNew()
      oSQLDoctosR:id_empresa:= ::oSQLPagos:id_empresa
      oSQLDoctosR:folio_factura:= ::oSQLPagos:folio_factura
      oSQLDoctosR:fecha_factura:= ::oSQLPagos:fecha_factura
      oSQLDoctosR:folio_interno:= ::oSQLDoctosDR:folio_interno
      oSQLDoctosR:uuid:= ::oSQLDoctosDR:uuid
      oSQLDoctosR:metodo_pago:= ::oSQLDoctosDR:metodo_pago
      oSQLDoctosR:moneda_pago:= ::oSQLDoctosDR:moneda_pago
      oSQLDoctosR:tipo_cambio_pago:= ::oSQLDoctosDR:tipo_cambio_pago
      oSQLDoctosR:num_parcialidad:= ::oSQLDoctosDR:num_parcialidad
      oSQLDoctosR:importe_pago:= ::oSQLDoctosDR:importe_pago
      oSQLDoctosR:saldo_anterior:= ::oSQLDoctosDR:saldo_anterior
      oSQLDoctosR:saldo_insoluto:= ::oSQLDoctosDR:saldo_insoluto
      oSQLDoctosR:Update()
      ::oSQLDoctosDR:Skip()
   ENDDO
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
   ::oDBBrowse2:GoRight()
   ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FolioFacturaPagosExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,oSQLPagos

   ::oED_Parcialidad_Pagos:Value:= 1
   ::oED_SaldoAnt_Pagos:Value:= 0.00
   ::oED_SaldoIns_Pagos:Value:= 0.00
   ::oED_MetodoPagoDR:Value:= "PPD"
   ::oED_ImportePagado:Value:= 0.00
  IF ( oNextCtl == ::oED_RfcPagos  ) .OR. ;
     ( oNextCtl == ::oBtnUndoPagos    ) .OR. ;
     ( oNextCtl == ::oCbxComprobante_Pagos ) .OR. ;
     ( oNextCtl == ::oED_FechaCfdiPagos ) .OR. ;
     ( oNextCtl == ::oED_FechaPagoPagos ) .OR. ;
     ( oNextCtl == ::oED_MonedaDR ) .OR. ;
     ( oNextCtl == ::oED_MetodoPagoDR ) .OR. ;
     ( oNextCtl == ::oED_Parcialidad_Pagos ) .OR. ;
     ( oNextCtl == ::oED_ImportePagado ) .OR. ;
     ( oNextCtl == ::oED_SaldoAnt_Pagos ) .OR. ;
     ( oNextCtl == ::oED_SaldoIns_Pagos )
      cSQLQuery:= "SELECT folio_factura,uuid,total,total_cargos,total_abonos,"+;
                  "total_saldos,rfc_cliente,num_parcialidad,id_cliente,"+;
                  "metodo_pago FROM facturas_historico WHERE "+;
                  "folio_factura='"+AllTrim(oSender:value)+"'"
      oSQLPagos:= AppData:oMySQLMain:Query(cSQLQuery)
      oSQLPagos:Open()
      IF oSQLPagos:RecCount()=0
         MsgStop("NO EXISTE EL FOLIO, POR FAVOR VERIFIQUE"+CRLF+cSQLQuery, "CFDI 3.3")
         RETURN .F.
      ENDIF
      ::oNE_ClaveClientePagos:Value:= oSQLPagos:id_cliente
      ::oNE_UUID_Pagos:Value:= oSQLPagos:uuid
      ::oED_RfcPagos:Value:= oSQLPagos:rfc_cliente
      ::oED_Parcialidad_Pagos:Value:= oSQLPagos:num_parcialidad
      ::oED_SaldoAnt_Pagos:Value:= oSQLPagos:total_saldos
      ::oED_SaldoIns_Pagos:Value:= 0.00
      ::oED_MetodoPagoDR:Value:= oSQLPagos:metodo_pago
      ::oED_ImportePagado:Value:= oSQLPagos:total
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkDRClick( oSender ) CLASS TFormFacturasOG

   ::oSQLDoctosDR:AddNew()
   ::oSQLDoctosDR:id_empresa:= AppData:cIDCompany
   ::oSQLDoctosDR:folio_factura:= ::oNE_FolioFacturaPagos:Value
   ::oSQLDoctosDR:fecha_factura:= ::oED_FechaCfdiPagos:Value
   ::oSQLDoctosDR:folio_interno:= ::oED_FolioFacturaPagos:Value
   ::oSQLDoctosDR:uuid:= ::oNE_UUID_Pagos:Value
   ::oSQLDoctosDR:metodo_pago:= ::oED_MetodoPagoDR:Value
   ::oSQLDoctosDR:moneda_pago:= ::oED_MonedaDR:Value
   ::oSQLDoctosDR:tipo_cambio_pago:= 1.00
   ::oSQLDoctosDR:num_parcialidad:= 1
   ::oSQLDoctosDR:importe_pago:= ::oED_ImportePagado:Value
   ::oSQLDoctosDR:saldo_anterior:= ::oED_SaldoAnt_Pagos:Value
   ::oSQLDoctosDR:saldo_insoluto:= ::oED_SaldoIns_Pagos:Value
   ::oSQLDoctosDR:Update()

   ::oED_Parcialidad_Pagos:Value:= 1
   ::oED_SaldoAnt_Pagos:Value:= 0.00
   ::oED_SaldoIns_Pagos:Value:= 0.00
   ::oED_MetodoPagoDR:Value:= "PPD"
   ::oED_ImportePagado:Value:= 0.00

   ::oED_FolioFacturaPagos:lEnabled:= .F.
   ::oED_Parcialidad_Pagos:lEnabled:= .F.
   ::oED_ImportePagado:lEnabled:= .F.
   ::oED_SaldoAnt_Pagos:lEnabled:= .F.
   ::oED_SaldoIns_Pagos:lEnabled:= .F.

   ::oLabel320:nClrText:= 0x5F5F5F
   ::oLabel324:nClrText:= 0x5F5F5F
   ::oLabel339:nClrText:= 0x5F5F5F
   ::oLabel325:nClrText:= 0x5F5F5F
   ::oLabel326:nClrText:= 0x5F5F5F
   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUndoDRClick( oSender ) CLASS TFormFacturasOG

   ::oED_FolioFacturaPagos:lEnabled:= .F.
   ::oED_Parcialidad_Pagos:lEnabled:= .F.
   ::oED_ImportePagado:lEnabled:= .F.
   ::oED_SaldoAnt_Pagos:lEnabled:= .F.
   ::oED_SaldoIns_Pagos:lEnabled:= .F.
   ::oLabel320:nClrText:= 0x5F5F5F
   ::oLabel324:nClrText:= 0x5F5F5F
   ::oLabel339:nClrText:= 0x5F5F5F
   ::oLabel325:nClrText:= 0x5F5F5F
   ::oLabel326:nClrText:= 0x5F5F5F
   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasOG
   ::oNE_SubTotalGlobal:lEnabled:= .F.
   ::oNE_IvaGlobal:lEnabled:= .F.
   ::oNE_TotalGlobal:lEnabled:= .F.
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2RClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasOG

   oSender:Showpopupmenu( ::oPM_BrowseMain, nCol, nRow )

RETURN Nil

//------------------------------------------------------------------------------
METHOD CopyFolioFactura() CLASS TFormFacturasOG

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:folio_factura )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormFacturasOG

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:uuid )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormFacturasOG

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:rfc_cliente )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearComplementoPago() CLASS TFormFacturasOG

  IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
     // ::AddFacturaPagos(444)
  ELSE
     ::Generar_PDF()
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormFacturasOG
  LOCAL cSQLQuery,lEditarCliente

  lEditarCliente:= .F.
  WITH OBJECT ::oSQLClientes
      :oDataSource := AppData:oMySQLMain
      IF ::oSQLHistorico:id_cliente!=NIL
         IF !Empty(::oSQLHistorico:id_cliente)
            :cSelect:= "SELECT * FROM cat_clientes WHERE "+;
                       "id_cliente='"+::oSQLHistorico:id_cliente+"' AND "+;
                       "nif='"+::oSQLHistorico:rfc_cliente+"'"
         ELSE
            :cSelect:= "SELECT * FROM cat_clientes WHERE "+;
                       "nif='"+::oSQLHistorico:rfc_cliente+"'"
         ENDIF
      ELSE
         :cSelect:= "SELECT * FROM cat_clientes WHERE "+;
                    "nif='"+::oSQLHistorico:rfc_cliente+"'"
      ENDIF
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
  END WITH
  lEditarCliente:= .F.
  WITH OBJECT TAbcClientes():New(Self)
       :lBuscarCliente:= .T.
       ::oSQLClientes:Edit()
       :oClave:lEnabled:= .F.
       IF !Empty(::oSQLHistorico:uuid) .and. ::oSQLHistorico:uuid!=NIL
          :oED_RFC:lEnabled:= .F.
       ENDIF
       :oED_Nombre:SetFocus()
       :ShowModal()
       IF :nModalResult == mrOK
          IF ::oSQLClientes:lOnEdit()
             ::oSQLClientes:Update()
          ENDIF
          lEditarCliente:= .T.
       ENDIF
  END WITH
  IF lEditarCliente
     IF ::oSQLHistorico:id_cliente==NIL .OR. Empty(::oSQLHistorico:id_cliente)
        cSQLQuery:= "UPDATE facturas_historico SET "+;
                    "id_cliente='"+AllTrim(::oSQLClientes:id_cliente)+"'," +;
                    "rfc_cliente='"+AllTrim(::oSQLClientes:nif)+"'," +;
                    "nom_cliente='"+ AllTrim(::oSQLClientes:nombre_cliente)+"',"+;
                    "correo='"+AllTrim(::oSQLClientes:email)+"',"+ ;
                    "email='"+AllTrim(::oSQLClientes:email)+"' WHERE "+;
                    "id_empresa='"+::oSQLHistorico:id_empresa+"' AND "+;
                    "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                    "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"'"
     ELSE
        cSQLQuery:= "UPDATE facturas_historico SET "+;
                    "rfc_cliente='"+AllTrim(::oSQLClientes:nif)+"'," +;
                    "nom_cliente='"+ AllTrim(::oSQLClientes:nombre_cliente)+"',"+;
                    "correo='"+AllTrim(::oSQLClientes:email)+"',"+ ;
                    "email='"+AllTrim(::oSQLClientes:email)+"' WHERE "+;
                    "id_empresa='"+::oSQLHistorico:id_empresa+"' AND "+;
                    "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                    "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"'"
     ENDIF
     AppData:oMySQLMain:Execute(cSQLQuery)
     ::oSQLHistorico:RefreshCurrent()
  ENDIF
  IF ::oSQLClientes:lOnEdit() .OR. ::oSQLClientes:lOnAppend()
     ::oSQLClientes:Cancel()
  ENDIF
  ::oSQLClientes:Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ToolBarItem2Click( oSender ) CLASS TFormFacturasOG

   ::AddFactura()

RETURN Nil

//------------------------------------------------------------------------------
METHOD GMailoAuth20( oSender ) CLASS TFormFacturasOG
RETURN NIL

//------------------------------------------------------------------------------
METHOD CbxDetalleFoliosChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasOG
   LOCAL cFolios,aVentas

   cFolios:= ""
   IF nIndex==1
      cFolios:= ""
      ::oED_DescripcionGlobal:lEnabled:= .T.
      FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
          cFolios+= AllTrim(Str(aVentas[2]))+","
      NEXT
      cFolios:= SubStr(cFolios,1,Len(cFolios)-1 )
      ::oED_DescripcionGlobal:Value:= cFolios
      ::oED_DescripcionGlobal:lEnabled:= .F.
      IF Empty(::oED_FechaNVFinal:Value)
         ::oED_Concepto:Value:= "VENTA AL PUBLICO EN GENERAL SEGUN RELACION DE NOTAS ANEXA A LA MISMA CORRESPONDIENTE AL "+DToC(::oED_FechaNotasVenta:Value)
      ENDIF
   ELSEIF nIndex==2
      ::oED_Concepto:lEnabled:= .T.
      IF !Empty(::oED_FechaNVFinal:Value)
         ::oED_Concepto:Value:= "Venta del "+ ;
                                         DToC(::oED_FechaNotasVenta:Value) + " AL "+;
                                         DToC(::oED_FechaNVFinal:Value)
      ELSE
         ::oED_Concepto:Value:= "VENTA AL PUBLICO EN GENERAL SEGUN RELACION DE NOTAS ANEXA A LA MISMA CORRESPONDIENTE AL "+DToC(::oED_FechaNotasVenta:Value)
         ::oED_DescripcionGlobal:Value:= ""
      ENDIF
      ::oED_Concepto:lEnabled:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxIVAChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasOG
  LOCAL nImporteIVA,nSubTotal

  IF nIndex==2
     nSubTotal:= ::oNE_TotalGlobal:Value / 1.16
     nImporteIVA:= ::oNE_TotalGlobal:Value - nSubTotal
     ::oNE_IvaGlobal:Value:= nImporteIVA
     ::oNE_SubTotalGlobal:Value:= nSubTotal
  ELSE
     ::oNE_IvaGlobal:Value:= 0.00
     ::oNE_SubTotalGlobal:Value:= ::oNE_TotalGlobal:Value
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFolioVentaClick( oSender ) CLASS TFormFacturasOG
  LOCAL cFolioDeVenta,lRetorno,cKeyWord,cSQLQuery,cPassword,oSQLClaves

  IF ::oSQLHistorico:rfc_cliente=="XAXX010101000"
     MsgStop("Factura Global o Venta el Público en General","Oregano Facturación")
     RETURN NIL
  ENDIF
  lRetorno:= .F.
  IF ::oSQLEmpresas:tipo_factura == "OG"
     IF ! ChkConnection( Self )
        WaitOff()
        RETURN .F.
     ENDIF
     WITH OBJECT TFormPassword():New()
          :ShowModal()
          IF :nModalResult == mrOK
             cKeyWord:= AllTrim(:oEditPassword:Value)
              IF Empty(cKeyWord)
                 RETURN .F.
              ENDIF
             cSQLQuery:= "SELECT * FROM usuarios"
             IF ADSRunSQL( "usuarios", cSQLQuery,, AppData:oAdsDSMain:hConnect )
                DbSelectArea( "usuarios" ); OrdSetFocus( "USUARIO1" ); DBGoTop()
                DO WHILE !EOF()
                   cPassword:= Alltrim( SubStr( ENCRIPTA_OG( usuarios->PASSW, ConexionClave( 6 ) ), 1, 7 ) )
                   IF Left( usuarios->USUARIO, 5 ) == "AUTOR"
                      IF cPassword == cKeyWord
                         lRetorno:= .T.
                         EXIT
                      ENDIF
                   ENDIF
                   DbSkip()
               ENDDO
             ENDIF
          ENDIF
     END WITH
  ELSE
     WITH OBJECT TFormPassword():New()
           :ShowModal()
           IF :nModalResult == mrOK
              cKeyWord:= AllTrim(:oEditPassword:Value)
              IF Empty(cKeyWord)
                 RETURN .F.
              ENDIF
              cSQLQuery:= "SELECT * FROM usuarios"
              oSQLClaves:= AppData:oDSOreGTouch:Query( cSQLQuery )
              oSQLClaves:Open()
              oSQLClaves:GoTop()
              DO WHILE !oSQLClaves:EoF()
                 IF oSQLClaves:nip!=NIL
                    cPassword:= Decryptar256( oSQLClaves:nip, 22, ConexionClave( 5 ) ) //AllTrim(oSQLClaves:nip)
                    IF AllTrim(cKeyWord)==Alltrim(cPassword)
                       IF oSQLClaves:tipo_usuario =="Gerente" .OR. oSQLClaves:tipo_usuario=="Supervisor"
                          lRetorno:= .T.
                          EXIT
                       ENDIF
                    ENDIF
                 ENDIF
                 oSQLClaves:Skip()
              ENDDO
           ENDIF
     END WITH
  ENDIF
  IF !lRetorno
     IF Empty(cPassword)
        RETURN .F.
     ENDIF
     MsgStop("Contraseña incorrecta!")
     RETURN .F.
  ENDIF
   WITH OBJECT TFormFolioVenta():New( Self )
        :oED_FolioVenta:Value:= ::oSQLHistorico:folio_venta
        :oED_FolioVenta:lAutoSelect:= asSELECTALL
        :ShowModal()
        IF :nModalResult == mrOK
           TEXT INTO cSQLQuery
                UPDATE facturas_historico SET folio_venta=?
                WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
           ENDTEXT
            cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                                    :oED_FolioVenta:Value, ;
                                    ::oSQLHistorico:folio_factura, ;
                                    DToS(::oSQLHistorico:fecha_factura), ;
                                    ::oSQLHistorico:id_empresa )
            AppData:oMySQLMain:Execute( cSQLQuery )
            ::oSQLHistorico:RefreshCurrent()
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD RM_VentasChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasOG
  LOCAL nn,nLenArray,aTotales,aSales,cFolios,aVentas,nSubTotal,nIva,nImporte

  ::oNE_SubTotalGlobal:Value:= 0
  ::oNE_IvaGlobal:Value:= 0
  ::oNE_TotalGlobal:Value:= 0

  IF nIndex!=5
     IF ::oFolderGlobal:nIndex!= 1
        ::oFolderGlobal:nIndex:= 1
     ENDIF
  ELSE
     IF ::oFolderGlobal:nIndex!= 2
        ::oFolderGlobal:nIndex:= 2
     ENDIF
  ENDIF
  ::oBrwNotasDeVenta:aArrayData:= {}
  ::oNE_NoIdentificacion:Value:= "PUB-00"
  DO CASE
     CASE nIndex==1
           WaitOn("Filtrando ventas en Efectivo..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,4]>0
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oCbxFormaPagoGlobal:nIndex:= 1
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-00"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PÚBLICO EN GENERAL EN "+;
                          "EFECTIVO, SEGÚN RELACIÓN DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DÍA "+DToC(::oED_FechaNotasVenta:Value)
     CASE nIndex==2
           WaitOn("Filtrando ventas con Tarjetas de Débito..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,6]="Debito"
                  AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-01"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PÚBLICO EN GENERAL CON "+;
                          "TARJETA DE DÉBITO, SEGÚN RELACIÓN DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DÍA "+DToC(::oED_FechaNotasVenta:Value)
           ::oCbxFormaPagoGlobal:nIndex:= 18
     CASE nIndex==3
           WaitOn("Filtrando ventas con Tarjetas de Crédito..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,6]="Credito"
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-02"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PÚBLICO EN GENERAL CON "+;
                          "TARJETA DE CRÉDITO, SEGÚN RELACIÓN DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DÍA "+DToC(::oED_FechaNotasVenta:Value)
           ::oCbxFormaPagoGlobal:nIndex:= 4
     CASE nIndex==4
           WaitOn("Filtrando ventas con Tarjetas..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,5] > 0
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-03"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PÚBLICO EN GENERAL CON "+;
                          "TARJETAS DE DÉBITO y CRÉDITO, SEGÚN RELACIÓN DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DÍA "+DToC(::oED_FechaNotasVenta:Value)
     CASE oSender:nIndex==5
          ::oNE_ClaveItemGlobal:Value:= "GLOBAL-05"
          ::oED_DescripcionGlobal:Value:= "PROPINAS DE "+;
                          "TARJETAS DE DÉBITO y CRÉDITO, SEGÚN RELACIÓN DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DÍA "+DToC(::oED_FechaNotasVenta:Value)
          ::oCbxFormaPagoGlobal:nIndex:= 20
     CASE oSender:nIndex==6
          WaitOn("Todas las ventas..", "CFDI 3.3")
          ::oBrwNotasDeVenta:aArrayData:= ::aSales
          ::oNE_ClaveItemGlobal:Value:= "GLOBAL-06"
          ::oED_DescripcionGlobal:Value:= "VENTA AL PÚBLICO EN GENERAL, "+;
                          "SEGÚN RELACIÓN DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DÍA "+DToC(::oED_FechaNotasVenta:Value)
          ::oCbxFormaPagoGlobal:nIndex:= 20
  END CASE
  aTotales:= {0,0,0,0}
  IF oSender:nIndex!=5
     ::oBrwNotasDeVenta:Refresh(.T.)
     FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
         DO CASE
            CASE nIndex==1
                 IF ::oCbxIVA:nIndex==1
                    nSubTotal:= aVentas[4]
                    nIva:= 0
                    nImporte:= aVentas[4]
                 ELSE
                    nSubTotal:= aVentas[4] / 1.16
                    nIva:= aVentas[4] - nSubTotal
                    nImporte:= aVentas[4]
                 ENDIF
            CASE nIndex==2 .OR. nIndex==3 .OR. nIndex==4
                 IF ::oCbxIVA:nIndex==1
                    nSubTotal:= aVentas[5]
                    nIva:= 0
                    nImporte:= aVentas[5]
                 ELSE
                    nSubTotal:= aVentas[5] / 1.16
                    nIva:= aVentas[5] - nSubTotal
                    nImporte:= aVentas[5]
                 ENDIF
            CASE nIndex==6
                 IF ::oCbxIVA:nIndex==1
                    nSubTotal:= aVentas[5]+aVentas[4]
                    nIva:= 0
                    nImporte:= aVentas[5]+aVentas[4]
                 ELSE
                    nSubTotal:= (aVentas[5]+aVentas[4]) / 1.16
                    nIva:= (aVentas[5]+aVentas[4]) - nSubTotal
                    nImporte:= aVentas[5]+aVentas[4]
                 ENDIF
         ENDCASE
         ::oNE_SubTotalGlobal:Value+= nSubTotal
         ::oNE_IvaGlobal:Value+= nIva
         ::oNE_TotalGlobal:Value+=nImporte
     NEXT
  ELSE
     nLenArray:= Len(::oBrwPropinas:aArrayData)
     ::oNE_NoIdentificacion:Value:= "PUB-00"
     FOR EACH aVentas IN ::oBrwPropinas:aArrayData
           IF ::oCbxIVA:nIndex==1
              nSubTotal:= aVentas[4]
              nIva:= 0
              nImporte:= aVentas[4]
           ELSE
              nSubTotal:= ( aVentas[4] ) / 1.16
              nIva:= aVentas[4]-nSubTotal
              nImporte:= aVentas[4]
           ENDIF
           ::oNE_SubTotalGlobal:Value+= nSubTotal
           ::oNE_IvaGlobal:Value+= nIva
           ::oNE_TotalGlobal:Value+=nImporte
     NEXT
  ENDIF
  WaitOff()
  // ::oED_DescripcionGlobal:Value:= SubStr(::oED_DescripcionGlobal:Value,1,Len(::oED_DescripcionGlobal:Value)-1)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ReportesDeFacturas(nItem) CLASS TFormFacturasOG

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
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD ToolBarItem18Click( oSender ) CLASS TFormFacturasOG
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
METHOD BtnExcelClick( oSender ) CLASS TFormFacturasOG
  LOCAL oExcel, oWorkBook,oPage,nRows,cFilExcel,nFilas,xFecha,xFolio,xSubTotal,xTipoTarjeta
  LOCAL xIVA,xTotal,xTipoPago,cSQLQuery,aVentas,nSubTotal,nIva,nTotal,cFolios,nLen

  ::oChkFacturarPorLote:lEnabled:= .F.

  WITH OBJECT ::oFileOpenDlg
        :cInitialDir:= GetFolderMyDocuments(.T.)
        IF :Run()
           cFilExcel:= :cFullFileName
        ENDIF
  END WITH
  TRY
      oExcel := GetActiveObject( "Excel.Application" )
  CATCH
     TRY
        oExcel := CreateObject( "Excel.Application" )
     CATCH
        Alert( "ERROR! Excel not available. [" + Ole2TxtError()+ "]" )
        RETURN .F.
     END
  END
  TRY
     oWorkBook:= oExcel:WorkBooks:Open( cFilExcel )
     oPage:= oWorkBook:WorkSheets( 1 )
  CATCH
     Alert( "ERROR! Excel worksheet not available. [" + Ole2TxtError()+ "]" )
     oExcel := NIL
     RETURN .F.
  END
  IF Empty(::oED_FechaNVFinal:Value)
     ::oED_FechaNVFinal:SetFocus(.T.)
  ENDIF

  WaitOn( "Importando datos de excel")
  ::oED_Concepto:Value:= "Venta del "+DToC(::oED_FechaNotasVenta:Value) + " AL "+;
  DToC(::oED_FechaNVFinal:Value)
  ::oBrwNotasDeVenta:aArrayData:= {}
  nRows:= oPage:UsedRange:Rows:Count()

  FOR nFilas:= 1 TO nRows
      IF ValType(oPage:Cells( nFilas, 2 ):Value) =="U" .OR. Empty(oPage:Cells( nFilas, 2 ):Value)
         EXIT
      ENDIF
      IF ValType(oPage:Cells( nFilas, 1 ):Value) =="U" .OR. Empty(oPage:Cells( nFilas, 1 ):Value)
         EXIT
      ENDIF
      xFecha:= oPage:Cells( nFilas, 1 ):Value
      xFolio:= oPage:Cells( nFilas, 2 ):Value
      xSubTotal:= oPage:Cells( nFilas, 3 ):Value
      xIVA:= oPage:Cells( nFilas, 4 ):Value
      xTotal:= oPage:Cells( nFilas, 5 ):Value
      xTipoPago:= oPage:Cells( nFilas, 6 ):Value
      xTipoTarjeta:= oPage:Cells( nFilas, 7 ):Value

      xFecha:= IF( xFecha==NIL,"",xFecha)
      xFolio:= IF( xFolio==NIL,0,xFolio)
      xSubTotal:= IF(xSubTotal==NIL,0,xSubTotal)
      xIVA:= IF( xIVA==NIL,0,xIVA)
      xTotal:= IF( xTotal==NIL,0,xTotal)
      xTipoPago:= IF(xTipoPago==NIL,"",xTipoPago)
      IF ValType(oPage:Cells( nFilas,7):Value) =="U"
         xTipoTarjeta:= ""
      ELSE
         xTipoTarjeta:= IF(xTipoTarjeta==NIL,"",xTipoTarjeta)
      ENDIF
      AAdd( ::oBrwNotasDeVenta:aArrayData, ;
            { xFecha, ;
              xFolio, ;
              xTotal, ;
              IF( Upper(xTipoPago)=="EFECTIVO",xTotal, 0), ;
              IF( Upper(xTipoPago)=="TARJETA",xTotal, 0), ;
              xTipoTarjeta, ;
              0, ;
              0, " " } )
      ProcessMessages()
  NEXT nFilas
  oWorkBook:Close()
  WaitOff()

  ::oBrwNotasDeVenta:aArrayData:= {}
  ::oBrwNotasDeVenta:aArrayData:= {}
  ::oBrwNotasDeVenta:aArrayData:= {}
  ::oBrwNotasDeVenta:aArrayDatA:= {}

  oPage    := NIL
  oWorkBook := NIL
  oExcel    := NIL
  cFolios:= ""

  ::oNE_SubTotalGlobal:Value:= 0
  ::oNE_IvaGlobal:Value:=0
  ::oNE_TotalGlobal:Value:= 0

  FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
      IF ::oCbxIVA:nIndex==1
         nSubTotal:= aVentas[3]
         nIva:= 0
         nTotal:= aVentas[3]
      ELSE
         nSubTotal:= ( aVentas[3] ) / 1.16
         nIva:= aVentas[3]-nSubTotal
         nTotal:= aVentas[3]
      ENDIF
      IF ValType(aVentas[2])=="N"
         cFolios+= AllTrim(Str(aVentas[2]))+","
      ELSEIF ValType(aVentas[2])=="C"
         cFolios+= AllTrim(aVentas[2])+","
      ENDIF
      ::oNE_SubTotalGlobal:Value+= nSubTotal
      ::oNE_IvaGlobal:Value+= nIva
      ::oNE_TotalGlobal:Value+=nTotal
  NEXT
  nLen:= Len(::oBrwNotasDeVenta:aArrayData)
  ::oNE_NoIdentificacion:Value:= AllTrim(::oBrwNotasDeVenta:aArrayData[1,2])+"-"+;
                                 AllTrim(::oBrwNotasDeVenta:aArrayData[nLen,2])
  ::oED_DescripcionGlobal:lEnabled:= .T.
  ::oED_DescripcionGlobal:Value:= cFolios
  ::oED_DescripcionGlobal:lEnabled:= .F.
  ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
  ::aCredito:= AClone( ::oBrwNotasDeVenta:aArrayData )
  ::aDebito:= AClone( ::oBrwNotasDeVenta:aArrayData )
  ::aCash:= AClone( ::oBrwNotasDeVenta:aArrayData )

  ::oBrwNotasDeVenta:Refresh(.T.)
  MsgAlert("DATOS IMPORTADOS")

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVerConceptoClick( oSender ) CLASS TFormFacturasOG

   IF ::oSQLDetalleMain:nLen==0
      MsgStop("ES NECESARIO QUE TENGA UN CONCEPTO PARA MODIFICAR")
      RETURN .F.
   ENDIF
   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
   ELSE
      MsgStop("FACTURA TIMBRADA")
      RETURN .F.
   ENDIF

   WITH OBJECT TFormDescripItems():New()
      :oMEMO_Nombre:value := ::oSQLDetalleMain:nom_item
      :oMEMO_Descripcion:value := ::oSQLDetalleMain:descripcion_item
      :ShowModal()
      IF :nModalResult == mrOK
         IF !Empty( AllTrim( :oMEMO_Nombre:value ) )
            IF ! ::oSQLDetalleMain:lOnEdit()
               ::oSQLDetalleMain:Edit()
            ENDIF
            ::oSQLDetalleMain:nom_item := AllTrim( :oMEMO_Nombre:value )
            ::oSQLDetalleMain:descripcion_item := AllTrim( :oMEMO_Descripcion:value )
            IF ::oSQLDetalleMain:lOnEdit()
               ::oSQLDetalleMain:Update()
            ENDIF
         ENDIF
      ELSE
         IF ::oSQLDetalleMain:lOnEdit()
            ::oSQLDetalleMain:Cancel()
         ENDIF
      ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn4Edit( oSender, Value, lMultiEdit ) CLASS TFormFacturasOG

  IF ::oCbxTipoConsumo:Value == "Cafe"
     IF !::oSQLDetalle:lOnEdit() .AND. !::oSQLDetalle:lOnAppend()
        ::oSQLDetalle:Edit()
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn4Exit( oSender, oGridEdit, oNextCtl ) CLASS TFormFacturasOG
  IF ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:UpDate()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn4PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormFacturasOG
  LOCAL oSQLVenta,cSQLQuery,nPorFacturar,nTotal,nCantidad
  LOCAL cImporte,cEntero,cDecimal

  IF ::oCbxTipoConsumo:Value == "Cafe"
     nCantidad:= Value
     cImporte:= AllTrim(Str(nCantidad))
     cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
     cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,3 )
     cImporte:= cEntero+"."+cDecimal
     nCantidad:= Val(cImporte)
     IF ::oSQLDetalle:lOnEdit() .AND. ::oSQLDetalle:lOnAppend()
        ::oSQLDetalle:Cancel()
     ENDIF
     ::oSQLDetalle:Edit()
     ::oSQLDetalle:cantidad:= nCantidad
     ::oSQLDetalle:subtotal:= nCantidad * ::oSQLDetalle:precio
     ::oSQLDetalle:total:= nCantidad * ::oSQLDetalle:precio
     ::oSQLDetalle:Update()
     ::CalculaTotal(.T.)
     ::oBrwDetalle:RefreshCurrent()
     cSQLQuery := "SELECT * FROM mesas_historico WHERE " + ;
                  "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
                  "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
     oSQLVenta:= AppData:oDSOreGTouch:Query( cSQLQuery )
     oSQLVenta:nCursorLocation:= adUseClient
     oSQLVenta:nCursorType:= adOpenDynamic
     oSQLVenta:nLockType:= adLockOptimistic
     oSQLVenta:Open()
     nPorFacturar:= oSQLVenta:tot_facturado + ::oSQLDetalle:total
     IF nPorFacturar>oSQLVenta:TOT_VENTA .OR. ( ::oSQLDetalle:total>oSQLVenta:TOT_VENTA)
        nCantidad:= 0
        nTotal:= 0
        cSQLQuery := "SELECT * FROM mesas_itemshis WHERE " + ;
                     "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
                     "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
        oSQLDetalleCafe:= AppData:oDSOreGTouch:Query( cSQLQuery )
        oSQLDetalleCafe:nCursorLocation:= adUseClient
        oSQLDetalleCafe:nCursorType:= adOpenDynamic
        oSQLDetalleCafe:nLockType:= adLockOptimistic
        oSQLDetalleCafe:Open()
        oSQLDetalleCafe:GoTop()
        DO WHILE !oSQLDetalleCafe:EOF()
           nCantidad+= oSQLDetalleCafe:cantidad
           nTotal:=   oSQLDetalleCafe:total_partida
           oSQLDetalleCafe:Skip()
        ENDDO
        /*
        IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
           ::oSQLDetalle:Cancel()
        ENDIF
        ::oSQLDetalle:Edit()
        ::oSQLDetalle:cantidad:= nCantidad
        ::oSQLDetalle:subtotal:= nTotal
        ::oSQLDetalle:total:= nTotal
        ::oSQLDetalle:Update()
        ::CalculaTotal(.T.)
        */
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditItemsClick( oSender ) CLASS TFormFacturasOG

RETURN Nil

//------------------------------------------------------------------------------
METHOD ReFacturarVenta() CLASS TFormFacturasOG
  LOCAL oSQLPagos,cSQLQuery,lPedirFormaPago,nLenFields,nField,cNameField,nReglon
  LOCAL nPosField

  lPedirFormaPago:= .F.
  cSQLQuery:= "SELECT * FROM mesas_formas_pago WHERE "+;
              "id_empresa='"+::oSQLMesas:id_empresa+"' AND "+;
              "fecha_venta='"+DToS(::oSQLMesas:fecha_venta)+"' AND "+;
              "folio_venta='"+AllTrim(str(::oSQLMesas:folio_venta))+"' AND "+;
              "folio_unique='"+AllTrim(str(::oSQLMesas:id_unique))+"'"
  oSQLPagos:= AppData:oDSOreGTouch:Query(cSQLQuery)
  oSQLPagos:nCursorLocation:= adUseClient
  oSQLPagos:nCursorType:= adOpenDynamic
  oSQLPagos:nLockType:= adLockOptimistic
  oSQLPagos:Open()
  IF oSQLPagos:RecCount()==0
     IF ::oSQLMesas:tipo_tarjeta=="Debito"
        ::oCbxFormaPago:nIndex:= 18
     ELSEIF ::oSQLMesas:tipo_tarjeta=="Credito"
        ::oCbxFormaPago:nIndex:= 4
     ELSEIF ::oSQLMesas:tot_cheque > 0
        ::oCbxFormaPago:nIndex:= 2
     ELSEIF ::oSQLMesas:tot_transfer > 0
        ::oCbxFormaPago:nIndex:= 3
     ELSE
        ::oCbxFormaPago:nIndex:= 1
     ENDIF
     cSQLQuery:= "UPDATE mesas_historico "+;
                 "SET tot_facturado='0',id_cliente='' WHERE " + ;
                 "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
                 "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
     AppData:oDSOreGTouch:Execute( cSQLQuery )
     ::oSQLMesas:RefreshCurrent()
     RETURN NIL
  ENDIF
  ::oMemDSPagos:= TMemDataSet():Create( Self )
  ::oMemDSPagos:GetStructFrom(oSQLPagos)
  ::oMemDSPagos:Open()
  oSQLPagos:GoTop()
  nLenFields:= oSQLPagos:FieldCount()
  DO WHILE ! oSQLPagos:Eof()
     ::oMemDSPagos:AddNew()
     FOR nField:= 1 TO nLenFields
         cNameField:= oSQLPagos:FieldName( nField )
         nPosField:= ::oMemDSPagos:FieldPos( cNameField )
         IF nPosField > 0
            ::oMemDSPagos:FieldPut( nPosField, oSQLPagos:FieldGet( nField ) )
         ENDIF
     NEXT nField
     ::oMemDSPagos:Update()
     oSQLPagos:Skip()
  ENDDO
  WITH OBJECT TFormPagosMixto():New(Self)
        ::oMemDSPagos:GoTop()
        DO WHILE ! ::oMemDSPagos:EOF()
           AAdd( :oBrwPagosTiques:aArrayData, ;
                 { ::oMemDSPagos:id_mesa,;
                   ::oMemDSPagos:folio_venta, ;
                   ::oMemDSPagos:tot_efectivo, ;
                   ::oMemDSPagos:tot_tarjetas, ;
                   ::oMemDSPagos:tot_cheques, ;
                   ::oMemDSPagos:tot_transfer, ;
                   0, ;
                   "N", ;
                   IF( !Empty(::oMemDSPagos:tipo_tarjeta),;
                        ::oMemDSPagos:tipo_tarjeta, ;
                        ::oMemDSPagos:forma_pago), ;
                   ::oMemDSPagos:numero_cuenta, ;
                   ::oMemDSPagos:tot_facturado, ;
                   ::oMemDSPagos:id_pago } )
           ::oMemDSPagos:Skip()
        ENDDO
        :ShowModal()
        IF :nModalResult==mrOK
           FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
               IF :oBrwPagosTiques:aArrayData[nReglon,8]=="S"
                  IF :oBrwPagosTiques:aArrayData[nReglon,3]>0 // EFECTIVO
                     ::oCbxFormaPago:nIndex:= 1
                  ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0 // TARJETAS
                     IF :oBrwPagosTiques:aArrayData[nReglon,9]=="Debito"
                        ::oCbxFormaPago:nIndex:= 18
                     ELSEIF :oBrwPagosTiques:aArrayData[nReglon,9]=="Credito"
                        ::oCbxFormaPago:nIndex:= 4
                     ENDIF
                  ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // CHEQUES
                     ::oCbxFormaPago:nIndex:= 2
                  ELSEIF :oBrwPagosTiques:aArrayData[nReglon,6]>0 // TRANSFERENCIAS
                     ::oCbxFormaPago:nIndex:= 3
                  ENDIF
                  ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,7]
                  ::oMemDSPagos:GoTop()
                  DO WHILE !::oMemDSPagos:EoF()
                     IF :oBrwPagosTiques:aArrayData[nReglon,12]==::oMemDSPagos:id_pago
                        ::oMemDSPagos:Edit()
                        ::oMemDSPagos:tot_facturado:= :oBrwPagosTiques:aArrayData[nReglon,7]
                        ::oMemDSPagos:nombre_mesero:= "*FACTURAR*"
                        ::oMemDSPagos:UpDate()
                        IF ::oMemDSPagos:numero_cuenta!=NIL .AND. !Empty(::oMemDSPagos:numero_cuenta)
                           // ::oED_CuentaDePago:Value:= ::oMemDSPagos:numero_cuenta
                        ENDIF
                     ENDIF
                     ::oMemDSPagos:Skip()
                  ENDDO
                  EXIT
               ENDIF
           NEXT
        ELSE
           ::oED_RFC:SetFocus(.T.)
           RETURN .F.
        ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD SeguirFacturandoVariosPagos(oSQLPagos) CLASS TFormFacturasOG
  LOCAL cSQLQuery,nLenFields,cNameField,nPosField,nReglon,nSaldoIndex
  LOCAL oSQLEmitidas,lFacturaSaldo,nField,nFacturar

  ::oMemDSPagos:= TMemDataSet():Create( Self )
  ::oMemDSPagos:GetStructFrom(oSQLPagos)
  ::oMemDSPagos:Open()

  oSQLPagos:GoTop()
  nLenFields:= oSQLPagos:FieldCount()
  DO WHILE ! oSQLPagos:Eof()
      ::oMemDSPagos:AddNew()
      FOR nField:= 1 TO nLenFields
          cNameField:= oSQLPagos:FieldName( nField )
          nPosField:= ::oMemDSPagos:FieldPos( cNameField )
          IF nPosField > 0
             ::oMemDSPagos:FieldPut( nPosField, oSQLPagos:FieldGet( nField ) )
          ENDIF
      NEXT nField
      ::oMemDSPagos:Update()
      oSQLPagos:Skip()
  ENDDO
  cSQLQuery := "SELECT * FROM facturas_historico WHERE " + ;
               "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
               "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
  oSQLEmitidas:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLEmitidas:nCursorLocation:= adUseClient
  oSQLEmitidas:nCursorType:= adOpenDynamic
  oSQLEmitidas:nLockType:= adLockOptimistic
  oSQLEmitidas:Open()

  lFacturaSaldo:= .F.
  nSaldoIndex:= 1
  WITH OBJECT TFormCuentaFacturada()
       :oSQLFacturas:= oSQLEmitidas:Clone()
       :cRFC_EMISOR:= ::oSQLEmpresas:NIF
       :New(Self)
       ::oMemDSPagos:GoTop()
       DO WHILE ! ::oMemDSPagos:EOF()
          IF ::oMemDSPagos:forma_pago="Tarjetas"
             IF ::oMemDSPagos:tot_tarjetas==::oMemDSPagos:tot_facturado
                ::oMemDSPagos:Skip()
                LOOP
             ENDIF
          ELSEIF  ::oMemDSPagos:forma_pago="Efectivo"
             IF ::oMemDSPagos:tot_efectivo==::oMemDSPagos:tot_facturado
                ::oMemDSPagos:Skip()
                LOOP
             ENDIF
          ELSEIF  ::oMemDSPagos:forma_pago="Cheques"
             IF ::oMemDSPagos:tot_cheques==::oMemDSPagos:tot_facturado
                ::oMemDSPagos:Skip()
                LOOP
             ENDIF
          ELSEIF  ::oMemDSPagos:forma_pago="Transfer"
             IF ::oMemDSPagos:tot_transfer==::oMemDSPagos:tot_facturado
                ::oMemDSPagos:Skip()
                LOOP
             ENDIF
          ENDIF
          AAdd( :oBrwPagosTiques:aArrayData, ;
                 { ::oMemDSPagos:id_mesa,;
                   ::oMemDSPagos:folio_venta, ;
                   ::oMemDSPagos:tot_efectivo, ;
                   ::oMemDSPagos:tot_tarjetas, ;
                   ::oMemDSPagos:tot_cheques, ;
                   ::oMemDSPagos:tot_transfer, ;
                   0, ;
                   "N", ;
                   IF( !Empty(::oMemDSPagos:tipo_tarjeta),;
                        ::oMemDSPagos:tipo_tarjeta, ;
                        ::oMemDSPagos:forma_pago), ;
                   ::oMemDSPagos:numero_cuenta, ;
                   ::oMemDSPagos:tot_facturado, ;
                   ::oMemDSPagos:id_pago } )
           ::oMemDSPagos:Skip()
       ENDDO
       :ShowModal()
       IF :nModalResult == mrOK
          lFacturaSaldo:= .T.
          FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
              IF :oBrwPagosTiques:aArrayData[nReglon,8]=="S"
                 IF :oBrwPagosTiques:aArrayData[nReglon,3]>0 // EFECTIVO
                    ::oCbxFormaPago:nIndex:= 1
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0 // TARJETAS
                    IF :oBrwPagosTiques:aArrayData[nReglon,9]=="Debito"
                       ::oCbxFormaPago:nIndex:= 18
                    ELSEIF :oBrwPagosTiques:aArrayData[nReglon,9]=="Credito"
                       ::oCbxFormaPago:nIndex:= 4
                    ENDIF
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // CHEQUES
                    ::oCbxFormaPago:nIndex:= 2
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,6]>0 // TRANSFERENCIAS
                    ::oCbxFormaPago:nIndex:= 3
                 ENDIF
                 ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,7]
                 ::oMemDSPagos:GoTop()
                 DO WHILE !::oMemDSPagos:EoF()
                    IF :oBrwPagosTiques:aArrayData[nReglon,12]==::oMemDSPagos:id_pago
                       ::oMemDSPagos:Edit()
                       ::oMemDSPagos:tot_facturado:= :oBrwPagosTiques:aArrayData[nReglon,7]
                       ::oMemDSPagos:nombre_mesero:= "*FACTURAR*"
                       ::oMemDSPagos:UpDate()
                       IF ::oMemDSPagos:numero_cuenta!=NIL .AND. !Empty(::oMemDSPagos:numero_cuenta)
                          // ::oED_CuentaDePago:Value:= ::oMemDSPagos:numero_cuenta
                       ENDIF
                       nSaldoIndex:= :oRM_Saldo:nIndex
                       nFacturar:= :oBrwPagosTiques:aArrayData[nReglon,7]
                    ENDIF
                    ::oMemDSPagos:Skip()
                 ENDDO
                 EXIT
              ENDIF
          NEXT
       ELSE
          RETURN .F.
       ENDIF
  END WITH

RETURN .T.

//------------------------------------------------------------------------------
METHOD SeguirFacturandoSaldo(oSQLVenta,nImporteFactura) CLASS TFormFacturasOG
  LOCAL cSQLQuery,nLenFields,cNameField,nPosField,nReglon,nSaldoIndex
  LOCAL oSQLEmitidas,lFacturaSaldo,nField,nFacturar

  cSQLQuery := "SELECT * FROM facturas_historico WHERE " + ;
               "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
               "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
  oSQLEmitidas:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLEmitidas:nCursorLocation:= adUseClient
  oSQLEmitidas:nCursorType:= adOpenDynamic
  oSQLEmitidas:nLockType:= adLockOptimistic
  oSQLEmitidas:Open()

  lFacturaSaldo:= .F.
  nSaldoIndex:= 1
  WITH OBJECT TFormCuentaFacturada()
       :oSQLFacturas:= oSQLEmitidas:Clone()
       :cRFC_EMISOR:= ::oSQLEmpresas:NIF
       :New(Self)
        AAdd( :oBrwPagosTiques:aArrayData, ;
              { ::oSQLMesas:id_mesa,;                 // 1
                ::oSQLMesas:folio_venta, ;            // 2
                ::oSQLMesas:tot_efectivo, ;           // 3
                ::oSQLMesas:tot_tarjeta, ;            // 4
                ::oSQLMesas:tot_cheque, ;             // 5
                ::oSQLMesas:tot_transfer, ;           // 6
                0, ;                                  // 7
                "N", ;                                // 8
                IF( !Empty(::oSQLMesas:tipo_tarjeta),;// 9
                     ::oSQLMesas:tipo_tarjeta, ;
                     " "), ;
                ::oSQLMesas:numero_tarjeta, ;         // 10
                ::oSQLMesas:tot_facturado, ;          // 11
                ::oSQLMesas:id_unique, ;              // 12
                ::oSQLMesas:tot_venta } )             // 13
       :ShowModal()
       IF :nModalResult == mrOK
          lFacturaSaldo:= .T.
          FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
              IF :oBrwPagosTiques:aArrayData[nReglon,8]=="S"
                 IF :oBrwPagosTiques:aArrayData[nReglon,3]>0 // EFECTIVO
                    ::oCbxFormaPago:nIndex:= 1
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0 // TARJETAS
                    IF :oBrwPagosTiques:aArrayData[nReglon,9]=="Debito"
                       ::oCbxFormaPago:nIndex:= 18
                    ELSEIF :oBrwPagosTiques:aArrayData[nReglon,9]=="Credito"
                       ::oCbxFormaPago:nIndex:= 4
                    ENDIF
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // CHEQUES
                    ::oCbxFormaPago:nIndex:= 2
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,6]>0 // TRANSFERENCIAS
                    ::oCbxFormaPago:nIndex:= 3
                 ENDIF
                 ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,7]
                 ::oED_TotalVentaOG:Refresh()
                 EXIT
              ENDIF
          NEXT
       ELSE
          RETURN .F.
       ENDIF
  END WITH

RETURN .T.

//------------------------------------------------------------------------------
METHOD ChkFacturarPorLoteChange( oSender ) CLASS TFormFacturasOG
   LOCAL nLenArray,nn,cDescrip

   ::oFolderGlobal:nIndex:= 0

   WaitOn("Filtrando ventas Por Lotes..")
   ::aDatosPorLotes:= {}
   ::aBrwVentasDebito:aArrayData:= {}
   ::aBrwVentasEfectivo:aArrayData:= {}
   ::aBrwVentasCredito:aArrayData:= {}

   IF oSender:lChecked

      ::oFolderPage5:lEnabled:= .F.
      ::oFolderPage5:Hide()

      ::oFolderPage7:lEnabled:= .T.
      ::oFolderPage7:Show()

      nLenArray:= Len( ::aCash )
      FOR nn:= 1 TO nLenArray
          IF ::aCash[nn,4]>0
            AAdd(::aBrwVentasEfectivo:aArrayData, ::aCash[nn] )
          ENDIF
      NEXT
      cDescrip:= "VENTA AL PÚBLICO EN GENERAL EN "+;
                 "EFECTIVO, SEGÚN RELACIÓN DE NOTAS "+;
                 "ANEXA A LA MISMA CORRESPONDIENTE AL DÍA "+DToC(::oED_FechaNotasVenta:Value)
      IF !Empty(::oED_FechaNVFinal:Value)
         cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
      ENDIF
      AAdd( ::aDatosPorLotes, {"01", "GLOBAL-00", cDescrip } )

      nLenArray:= Len(::aDebito)
      FOR nn:= 1 TO nLenArray
          IF ::aDebito[nn,6]="Debito"
             AAdd(::aBrwVentasDebito:aArrayData, ::aDebito[nn] )
          ENDIF
      NEXT
      cDescrip:= "VENTA AL PÚBLICO EN GENERAL CON "+;
                 "TARJETA DE DÉBITO, SEGÚN RELACIÓN DE NOTAS "+;
                 "ANEXA A LA MISMA CORRESPONDIENTE AL DÍA "+DToC(::oED_FechaNotasVenta:Value)
      IF !Empty(::oED_FechaNVFinal:Value)
         cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
      ENDIF
      AAdd( ::aDatosPorLotes, {"28", "GLOBAL-01", cDescrip } )

      nLenArray:= Len( ::aCredito )
      FOR nn:= 1 TO nLenArray
          IF ::aCredito[nn,6]="Credito"
             AAdd(::aBrwVentasCredito:aArrayData, ::aCredito[nn] )
          ENDIF
      NEXT
      cDescrip:= "VENTA AL PÚBLICO EN GENERAL CON "+;
                  "TARJETA DE CRÉDITO, SEGÚN RELACIÓN DE NOTAS "+;
                  "ANEXA A LA MISMA CORRESPONDIENTE AL DÍA "+DToC(::oED_FechaNotasVenta:Value)
      IF !Empty(::oED_FechaNVFinal:Value)
         cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
      ENDIF
      AAdd( ::aDatosPorLotes, {"04", "GLOBAL-02", cDescrip } )

/* -------------------------------------------------------------------- */
      cDescrip:= "PROPINAS "+;
                 "TARJETAS DE DÉBITO y CRÉDITO, SEGÚN RELACIÓN DE NOTAS "+;
                 "ANEXA A LA MISMA CORRESPONDIENTE AL DÍA "+DToC(::oED_FechaNotasVenta:Value)
      AAdd( ::aDatosPorLotes, {"99", "GLOBAL-05", cDescrip } )

/* -------------------------------------------------------------------- */
      ::aBrwVentasEfectivo:ReFresh(.T.)
      ::aBrwVentasCredito:ReFresh(.T.)
      ::aBrwVentasDebito:ReFresh(.T.)
      ::oBrwPropinas:Refresh(.T.)

      ::oFP_Credito:lEnabled:= .T.
      ::oFP_Debito:lEnabled:= .T.
      ::oFP_Cash:lEnabled:= .T.

      ::oFP_Credito:Show()
      ::oFP_Debito:Show()
      ::oFP_Cash:Show()

      ::oRM_Ventas:lEnabled:= .F.
      ::oFolderGlobal:Refresh(.T.)
      ::oFolderGlobal:nIndex:= 0
      IF Len(::oBrwPropinas:aArrayData)>0
         ::oFolderGlobal:nIndex:= 2
      ELSE
         IF Len(::aBrwVentasCredito:aArrayData ) > 0
            ::oFolderGlobal:nIndex:= 3
         ELSE
            IF Len(::aBrwVentasDebito:aArrayData ) > 0
               ::oFolderGlobal:nIndex:= 4
            ELSE
               ::oFolderGlobal:nIndex:= 5
            ENDIF
         ENDIF
      ENDIF
      ::oFolderGlobal:RequestState()
   ELSE
      ::oFP_Credito:Hide()
      ::oFP_Debito:Hide()
      ::oFP_Cash:Hide()

      ::aBrwVentasCredito:aArrayData:= {}
      ::aBrwVentasDebito:aArrayData:= {}
      ::aBrwVentasEfectivo:aArrayData:= {}

      ::oFolderPage5:lEnabled:= .T.
      ::oFolderPage7:lEnabled:= .T.
      ::oFolderPage5:Show()
      ::oFolderPage7:Show()

      ::oFP_Credito:lEnabled:= .F.
      ::oFP_Debito:lEnabled:= .F.
      ::oFP_Cash:lEnabled:= .F.
      ::oRM_Ventas:lEnabled:= .T.
      ::oFolderGlobal:Refresh(.T.)
      ::oFolderGlobal:nIndex:= 1

   ENDIF
   WaitOff()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FolderGlobalChange( oSender, nIndex, nFromTab ) CLASS TFormFacturasOG
  LOCAL aVentas,aNotas,nSubTotal,nIva,nImporte,cFormaPago,nn

  IF nIndex == 3 .or. nIndex == 4 .or. nIndex == 5
     DO CASE
        CASE nIndex==3
             aNotas:= AClone(::aBrwVentasCredito:aArrayData  )
             cFormaPago:= "04"
        CASE nIndex==4
             aNotas:= AClone(::aBrwVentasDebito:aArrayData  )
             cFormaPago:= "28"
        CASE nIndex==5
             aNotas:= AClone(::aBrwVentasEfectivo:aArrayData  )
             cFormaPago:= "01"
     ENDCASE
     FOR nn:= 1 TO Len(::aDatosPorLotes)
         IF ::aDatosPorLotes[nn,1] == cFormaPago
            ::oNE_ClaveItemGlobal:Value:= ::aDatosPorLotes[nn,2]
            ::oED_DescripcionGlobal:Value:= ::aDatosPorLotes[nn,3]
         ENDIF
     NEXT
     nSubTotal:= 0
     nIva:= 0
     nImporte:= 0
     ::oNE_SubTotalGlobal:Value:= 0
     ::oNE_IvaGlobal:Value:= 0
     ::oNE_TotalGlobal:Value:= 0
     FOR EACH aVentas IN aNotas
         DO CASE
            CASE nIndex==5
                 IF ::oCbxIVA:nIndex==1
                    nSubTotal:= aVentas[4]
                    nIva:= 0
                    nImporte:= aVentas[4]
                 ELSE
                    nSubTotal:= aVentas[4] / 1.16
                    nIva:= aVentas[4] - nSubTotal
                    nImporte:= aVentas[4]
                 ENDIF
            CASE nIndex==3 .OR. nIndex==4
                 IF ::oCbxIVA:nIndex==1
                    nSubTotal:= aVentas[5]
                    nIva:= 0
                    nImporte:= aVentas[5]
                 ELSE
                    nSubTotal:= aVentas[5] / 1.16
                    nIva:= aVentas[5] - nSubTotal
                    nImporte:= aVentas[5]
                 ENDIF
         ENDCASE
         ::oNE_SubTotalGlobal:Value+= nSubTotal
         ::oNE_IvaGlobal:Value+= nIva
         ::oNE_TotalGlobal:Value+=nImporte
     NEXT
  ELSEIF nIndex == 2
     FOR nn:= 1 TO Len(::aDatosPorLotes)
         IF ::aDatosPorLotes[nn,1] == '99'
            ::oNE_ClaveItemGlobal:Value:= ::aDatosPorLotes[nn,2]
            ::oED_DescripcionGlobal:Value:= ::aDatosPorLotes[nn,3]
         ENDIF
     NEXT
     nSubTotal:= 0
     nIva:= 0
     nImporte:= 0
     ::oNE_SubTotalGlobal:Value:= 0
     ::oNE_IvaGlobal:Value:= 0
     ::oNE_TotalGlobal:Value:= 0
     FOR EACH aVentas IN ::oBrwPropinas:aArrayData
           IF ::oCbxIVA:nIndex==1
              nSubTotal:= aVentas[4]
              nIva:= 0
              nImporte:= aVentas[4]
           ELSE
              nSubTotal:= ( aVentas[4] ) / 1.16
              nIva:= aVentas[4]-nSubTotal
              nImporte:= aVentas[4]
           ENDIF
           ::oNE_SubTotalGlobal:Value+= nSubTotal
           ::oNE_IvaGlobal:Value+= nIva
           ::oNE_TotalGlobal:Value+=nImporte
     NEXT
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CrearFacturasPorLotes()  CLASS TFormFacturasOG
  LOCAL nFacturas

  IF Len(::aBrwVentasCredito:aArrayData) > 0
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            WaitOn("Grabando factura <TARJETA DE CREDITO GLOBAL>")
            ::CrearFacturaGlobal("04")  // Tarjeta de Credito
            WaitOff()
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            WaitOff()
            MsgStop( "Ha ocurrido un Error al Crear la Factura Tajetas de Crédito..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
  ENDIF
  IF Len(::aBrwVentasDebito:aArrayData)>0
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            WaitOn("Grabando factura <TARJETA DEBITO GLOBAL>")
            ::CrearFacturaGlobal("28") // Tarjeta de Debito
            WaitOff()
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            WaitOff()
            MsgStop( "Ha ocurrido un Error al Crear la Factura Tajetas de Débito..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
  ENDIF
  IF Len(::aBrwVentasEfectivo:aArrayData)>0
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            WaitOn("Grabando factura <EFECTIVO GLOBAL>")
            ::CrearFacturaGlobal("01") // Efectivo
            WaitOff()
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            WaitOff()
            MsgStop( "Ha ocurrido un Error al Crear la Factura de Efectivo..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
  ENDIF
  IF Len(::oBrwPropinas:aArrayData)>0
     BEGIN SEQUENCE
        WaitOn("Grabando factura <PROPINAS GLOBAL>")
        AppData:oMySQLMain:BeginTrans()
        ::CrearPropinasLotes() // Efectivo
        AppData:oMySQLMain:CommitTrans()
        WaitOff()
     RECOVER
        WaitOff()
        MsgStop( "Ha ocurrido un Error al Crear la Factura de Propinas..", "Error de Conexión" )
        AppData:oMySQLMain:RollBackTrans()
     END SEQUENCE
  ENDIF

  RETURN .T.

//------------------------------------------------------------------------------
METHOD CrearFacturaGlobal(cFormaDePago) CLASS TFormFacturasOG
 LOCAL nFolioFactura,nLastFolio,aLastFolios,cSQLQuery,nLen,aFolios,aNotasDeVenta
 LOCAL cFechaDeVenta,nScan,cFolios,aVentas,nSubTotal,nIva,Importe,cImporte
 LOCAL oSQLVentas,cDecimal,nImporte,cEntero,nn,nRecnoMaster

 IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
 ENDIF
 ::oSQLEmpresas:Refresh()
 nFolioFactura:= ::oSQLEmpresas:fol_facturas + 1
 nLastFolio:= 0
 cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_historico "+;
             "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
             "ORDER BY id_empresa,folio_factura"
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
  ::oSQLEmpresas:fol_facturas:= nFolioFactura
  ::oSQLEmpresas:Update()

  ::oSQLHistorico:AddNew()
  ::oSQLHistorico:id_empresa:= AppData:cIDCompany
  ::oSQLHistorico:serie:= IF(::oSQLEmpresas:SERIE_FACTURA!=NIL .and. !Empty(::oSQLEmpresas:SERIE_FACTURA), ::oSQLEmpresas:SERIE_FACTURA, "" )
   IF !EMPTY(::oSQLEmpresas:serie_factura)
      ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                      StrZero(nFolioFactura,8)
   ELSE
      ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
   ENDIF
   ::oSQLHistorico:estatus:= "P"
   ::oSQLHistorico:vigente:= "S"
   ::oSQLHistorico:send_email:= "N"
   ::oSQLHistorico:tipo_comprobante:= "I"
   ::oSQLHistorico:tipo_factura:= "Global"
   ::oSQLHistorico:tipo_cfdi:= "Global"
   ::oSQLHistorico:tipo_consumo:= "Global"
   ::oSQLHistorico:factura_deldia:= ""
   ::oSQLHistorico:tipo_impuesto:= "002"
   ::oSQLHistorico:metodo_pago:= "PUE"
   ::oSQLHistorico:uso_cfdi:= "P01"
	::oSQLHistorico:fecha_factura:= ::oED_FechaFacturaGlobal:Value
	::oSQLHistorico:hora_factura:= ::oNE_TimeFacturaGlobal:cTime
	::oSQLHistorico:fecha_venta:= ::oED_FechaNotasVenta:Value
	::oSQLHistorico:fecha_pago:= ::oED_FechaNVFinal:Value
	::oSQLHistorico:forma_pago:= cFormaDePago
	::oSQLHistorico:cuenta_pago:= ""
	::oSQLHistorico:condiciones_pago:= "CONTADO"
	::oSQLHistorico:id_cliente:= ::oNE_IDClienteGlobal:Value
	::oSQLHistorico:rfc_cliente:= ::oED_RfcClienteGlobal:Value
   ::oSQLHistorico:nom_cliente:= "VENTAS AL PUBLICO EN GENERAL"

	::oSQLHistorico:sumatoria:= 0.00
	::oSQLHistorico:iva_porciento:= 0.00 // 160000
	::oSQLHistorico:iva:= 0.00
	::oSQLHistorico:total:= 0.00
	::oSQLHistorico:total_venta:= 0.00
   FOR nn:= 1 TO Len(::aDatosPorLotes)
       IF ::aDatosPorLotes[nn,1] == cFormaDePago
          nScan:= nn
       ENDIF
   NEXT
   ::oSQLHistorico:notas:= ::aDatosPorLotes[nScan,3]
   IF !Empty(::oED_FechaNVFinal:Value)
      ::oSQLHistorico:fecha_pago:= ::oED_FechaNVFinal:Value
   ENDIF
   IF ! ::oSQLHistorico:Update()
       LogFile( AppData:oDSOreGTouch:LastError() )
       MsgStop( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
       RETURN .F.
   ENDIF
   nRecnoMaster:= ::oSQLHistorico:Recno()

   dFecha_Global:= ::oSQLHistorico:fecha_factura
   xFolio_Global:= ::oSQLHistorico:folio_factura
   cEmpresa_Global:= AppData:cIDCompany

   DO CASE
      CASE cFormaDePago=="04"; aNotasDeVenta:= AClone(::aBrwVentasCredito:aArrayData  )
      CASE cFormaDePago=="28"; aNotasDeVenta:= AClone(::aBrwVentasDebito:aArrayData  )
      CASE cFormaDePago=="01"; aNotasDeVenta:= AClone(::aBrwVentasEfectivo:aArrayData  )
   ENDCASE
   WITH OBJECT ::oSQLDetalle
      :Close()
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
      :lOpen:= .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
         :cLastError, "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   IF ::oCbxDetalleFolios:nIndex==1
      cFolios:= ""
      FOR EACH aVentas IN aNotasDeVenta
          IF ValType(aVentas[2])=="N"
             cFolios+= AllTrim(Str(aVentas[2]))+","
          ELSEIF ValType(aVentas[2])=="C"
             cFolios+= AllTrim(aVentas[2])+","
          ENDIF
      NEXT
      cFolios:= SubStr(cFolios,1,Len(cFolios)-1 )
      ::oED_Concepto:Value:= "Venta"
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= AppData:cIDCompany
      ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
      ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
      ::oSQLDetalle:id_item:= ::aDatosPorLotes[nScan,2]
      ::oSQLDetalle:nom_item:= "Venta"
      ::oSQLDetalle:descripcion_item:= cFolios
      ::oSQLDetalle:unidad:= ""
      ::oSQLDetalle:unidad_sat:= "ACT"
      ::oSQLDetalle:clave_sat:= "01010101"
      ::oSQLDetalle:tipo_iva:= "IVA Incluido"
      ::oSQLDetalle:cantidad:= 1
      ::oSQLDetalle:iva_porciento:= 0.00
      ::oSQLDetalle:precio_descto:= 0.00
      ::oSQLDetalle:precio:= ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:precio_iva:= 0
      ::oSQLDetalle:subtotal:= ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:subtotal_coniva:= 0
      ::oSQLDetalle:total:= ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:iva_importe:= 0.00
      ::oSQLDetalle:descuento:= 0.00
      ::oSQLDetalle:subtotal_descuentos:= 0.00
      ::oSQLDetalle:Update()
   ELSE
       FOR EACH aVentas IN aNotasDeVenta
           IF cFormaDePago=="04" .OR. cFormaDePago=="28"
              aVentas[8]:= aVentas[5]
           ENDIF
           IF ::oCbxIVA:nIndex==2
             nSubTotal:= aVentas[8]/1.16
             nSubTotal:= redondear( nSubTotal, 4 )
             nSubTotal:= redondear( nSubTotal, 2 )
             nIva:= aVentas[8] - nSubTotal
             nIva:= redondear( nIva, 4 )
             nIva:= redondear( nIva, 2 )
             nImporte:= redondear(aVentas[8], 4 )
             nImporte:= redondear(nImporte, 2 )

             nSubTotal:= aVentas[8]/1.16
             cImporte:= AllTrim(Str(nSubTotal))
             cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
             cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
             cImporte:= cEntero+"."+cDecimal
             nSubTotal:= Val(cImporte)

             nIva:= aVentas[8] - nSubTotal
             cImporte:= AllTrim(Str(nIva))
             cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
             cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
             cImporte:= cEntero+"."+cDecimal
             nIva:= Val(cImporte)

             nImporte:= aVentas[8]
             cImporte:= AllTrim(Str(nImporte))
             cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
             cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
             cImporte:= cEntero+"."+cDecimal
             nImporte:= Val(cImporte)
          ELSE
             nSubTotal:= aVentas[8]
             nIva:= 0.00
             nImporte:= aVentas[8]
          ENDIF
          ::oSQLDetalle:AddNew()
          ::oSQLDetalle:id_empresa:= AppData:cIDCompany
          ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
          ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
          ::oSQLDetalle:id_item:= aVentas[1]+"-"+AllTrim(Str(aVentas[2]))
          ::oSQLDetalle:nom_item:= "Venta"
          ::oSQLDetalle:descripcion_item:= ""
          ::oSQLDetalle:unidad:= ""
          ::oSQLDetalle:unidad_sat:= "ACT"
          ::oSQLDetalle:clave_sat:= "01010101"
          ::oSQLDetalle:tipo_iva:= "IVA Incluido"
          ::oSQLDetalle:cantidad:= 1
          ::oSQLDetalle:iva_porciento:= 0.00
          ::oSQLDetalle:precio_descto:= 0.00
          ::oSQLDetalle:precio:= aVentas[8]
          ::oSQLDetalle:precio_iva:= nSubTotal
          ::oSQLDetalle:subtotal:= aVentas[8]
          ::oSQLDetalle:subtotal_coniva:= nSubTotal
          ::oSQLDetalle:total:= nImporte
          ::oSQLDetalle:iva_importe:= nIva
          ::oSQLDetalle:descuento:= 0.00
          ::oSQLDetalle:subtotal_descuentos:= 0.00
          ::oSQLDetalle:Update()
          BEGIN SEQUENCE
          RECOVER
               WaitOff()
          END SEQUENCE
          ProcessMessages()
       NEXT nn
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :Close()
      :cSelect:= "SELECT * FROM facturas_detalle " + ;
                     "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                     "folio_factura='"    + ::oSQLHistorico:folio_factura + "' ORDER BY folio_factura"
      :lOpen := .T.
   END WITH
   ::oSQLHistorico:GoTo(nRecnoMaster)
   IF dFecha_Global==NIL
      dFecha_Global:= ::oSQLHistorico:fecha_factura
   ENDIF
   IF xFolio_Global==NIL
      xFolio_Global:= ::oSQLHistorico:folio_factura
   ENDIF
   ::CalculaTotalGlobal(.T.)

   RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaTotalPorLote() CLASS TFormFacturasOG
   LOCAL nRecNo,nSubTotal,nIva,cSQLQuery,oSQLCliente,cEntero,cDecimal,cSubTotalIVA
   LOCAL cImporte,nSubTotalGlobal,nIvaGlobal,nTotalGlobal

   nIva:= 0
   nSubTotalGlobal:= 0
   nIvaGlobal:= 0
   nTotalGlobal:= 0

   ::oSQLDetalle:GoTop()
   DO WHILE ! ::oSQLDetalle:Eof()
      IF ::oSQLDetalle:iva_importe>0
          cImporte:= AllTrim(Str(::oSQLDetalle:subtotal_coniva ))
          cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
          cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
          cSubTotalIVA:= cEntero+"."+cDecimal
          nSubTotalGlobal:= val(cSubTotalIVA)
          cImporte:= AllTrim(Str(::oSQLDetalle:iva_importe ))
          cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
          cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
          cSubTotalIVA:= cEntero+"."+cDecimal
          nIvaGlobal:= Val(cSubTotalIVA)
      ELSE
          cImporte:= AllTrim(Str(::oSQLDetalle:precio ))
          cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
          cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
          cSubTotalIVA:= cEntero+"."+cDecimal
          nSubTotalGlobal:= Val(cSubTotalIVA)
      ENDIF
      ::oSQLDetalle:Skip()
   ENDDO
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   ::oSQLHistorico:GoBottom()
   nTotalGlobal:= nSubTotalGlobal + nIvaGlobal
   ::oSQLHistorico:Edit()
   ::oSQLHistorico:sumatoria:= nSubTotalGlobal
   ::oSQLHistorico:iva:= nIvaGlobal
   ::oSQLHistorico:descuentos:= 0.00
   ::oSQLHistorico:total:= nTotalGlobal
	::oSQLHistorico:total_venta:= nTotalGlobal
   ::oSQLHistorico:UpDate()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ActualizarTotales() CLASS TFormFacturasOG

 IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
    IF ::oSQLHistorico:rfc_cliente="XAXX010101000"
       dFecha_Global:= ::oSQLHistorico:fecha_factura
       xFolio_Global:= ::oSQLHistorico:folio_factura
       cEmpresa_Global:= AppData:cIDCompany
       WITH OBJECT ::oSQLDetalle
          :oDataSource := AppData:oMySQLMain
          :Close()
          :cSelect    := "SELECT * FROM facturas_detalle " + ;
                         "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                         "folio_factura='"    + ::oSQLHistorico:folio_factura + "' ORDER BY folio_factura"
          :lOpen := .T.
       END WITH
       ::CalculaTotalGlobal(.T.,.F.)
    ELSE
      WITH OBJECT ::oSQLDetalle
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                    "FROM facturas_detalle AS detalle " + ;
                    "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                    "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                    "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
         :Close()
         :lOpen := .T.
      END WITH
      ::CalculaTotal(.T.)
    ENDIF
 ENDIF

 RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFechaHora() CLASS TFormFacturasOG
  LOCAL cSQLQuery,lEditarCliente,dFecha,cHora,nRecno

  IF ::oSQLHistorico:UUID!=NIL
     IF !Empty(AllTrim(::oSQLHistorico:UUID))
        MsgStop( "La Factura esta <TIMBRADA>..", "SoftAdmin" )
        RETURN NIL
     ENDIF
  ENDIF
  lEditarCliente:= .F.
  WITH OBJECT TFormRangoFechas():New(Self)
       :oED_FechaFactura:Value:= ::oDBBrowse2:oDataSet:fecha_factura
       :oNE_TimeFactura:cTime:= ::oDBBrowse2:oDataSet:hora_factura
       :ShowModal()
       IF :nModalResult == mrOK
          lEditarCliente:= .T.
          dFecha:= :oED_FechaFactura:Value
          cHora:= :oNE_TimeFactura:cTime
       ENDIF
  END WITH
  IF lEditarCliente
     nRecno:= ::oDBBrowse2:oDataSet:Recno()
     cSQLQuery:= "UPDATE facturas_detalle SET "+;
                 "fecha_factura='"+DToS(dFecha)+"' WHERE "+ ;
                 "id_empresa='"+::oDBBrowse2:oDataSet:id_empresa+"' AND "+;
                 "folio_factura='"+::oDBBrowse2:oDataSet:folio_factura+"' AND "+;
                 "fecha_factura='"+DToS(::oDBBrowse2:oDataSet:fecha_factura)+"'"
     AppData:oMySQLMain:Execute(cSQLQuery)

     cSQLQuery:= "UPDATE facturas_historico SET "+;
                 "fecha_factura='"+DToS(dFecha)+"',"+;
                 "hora_factura='"+cHora+"' WHERE "+ ;
                 "id_empresa='"+::oDBBrowse2:oDataSet:id_empresa+"' AND "+;
                 "folio_factura='"+::oDBBrowse2:oDataSet:folio_factura+"' AND "+;
                 "fecha_factura='"+DToS(::oDBBrowse2:oDataSet:fecha_factura)+"'"
     AppData:oMySQLMain:Execute(cSQLQuery)
     ::oBtnRefresh:Click()

  ENDIF

 RETURN NIL


//------------------------------------------------------------------------------
METHOD ActualizarSumatorias( oSender ) CLASS TFormFacturasOG

 IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
    IF ::oSQLHistorico:rfc_cliente="XAXX010101000"
       dFecha_Global:= ::oSQLHistorico:fecha_factura
       xFolio_Global:= ::oSQLHistorico:folio_factura
       cEmpresa_Global:= AppData:cIDCompany
       WITH OBJECT ::oSQLDetalle
           :oDataSource := AppData:oMySQLMain
           :Close()
           :cSelect    := "SELECT * FROM facturas_detalle " + ;
                          "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                          "folio_factura='"    + ::oSQLHistorico:folio_factura + "' ORDER BY folio_factura"
           :lOpen := .T.
       END WITH
       ::CalculaTotalGlobal(.T.,.F.)
    ELSE
      WITH OBJECT ::oSQLDetalle
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                    "FROM facturas_detalle AS detalle " + ;
                    "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                    "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                    "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
         :Close()
         :lOpen := .T.
      END WITH
      ::CalculaTotal(.T.)
    ENDIF
 ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CrearPropinasLotes() CLASS TFormFacturasOG
  LOCAL nFolioFactura,nLastFolio,aLastFolios,aFolios,aVentas,nLen,cSQLQuery
  LOCAL nImporte,nSubTotal,nIva,cImporte,cEntero,cDecimal,nn,nScan

  IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
  ENDIF
  ::oSQLEmpresas:Refresh()
  nFolioFactura:= ::oSQLEmpresas:fol_facturas + 1
  nLastFolio:= 0
  cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_historico "+;
              "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
              "ORDER BY id_empresa,folio_factura"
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
  ::oSQLEmpresas:fol_facturas:= nFolioFactura
  ::oSQLEmpresas:Update()

  ::oSQLHistorico:AddNew()
  ::oSQLHistorico:id_empresa:= AppData:cIDCompany
  ::oSQLHistorico:serie:= IF(::oSQLEmpresas:SERIE_FACTURA!=NIL .and. !Empty(::oSQLEmpresas:SERIE_FACTURA), ::oSQLEmpresas:SERIE_FACTURA, "" )
  IF !EMPTY(::oSQLEmpresas:serie_factura)
     ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                     StrZero(nFolioFactura,8)
  ELSE
     ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
  ENDIF
  ::oSQLHistorico:estatus:= "P"
  ::oSQLHistorico:vigente:= "S"
  ::oSQLHistorico:send_email:= "N"
  ::oSQLHistorico:tipo_comprobante:= "I"
  ::oSQLHistorico:tipo_factura:= "Global"
  ::oSQLHistorico:tipo_cfdi:= "Global"
  ::oSQLHistorico:tipo_consumo:= "Global"
  ::oSQLHistorico:factura_deldia:= ""
  ::oSQLHistorico:tipo_impuesto:= "002"
  ::oSQLHistorico:metodo_pago:= "PUE"
  ::oSQLHistorico:uso_cfdi:= "P01"

  ::oSQLHistorico:fecha_factura:= ::oED_FechaFacturaGlobal:Value
  ::oSQLHistorico:hora_factura:= ::oNE_TimeFacturaGlobal:cTime
  ::oSQLHistorico:fecha_venta:= ::oED_FechaNotasVenta:Value
  ::oSQLHistorico:fecha_pago:= ::oED_FechaNVFinal:Value
  ::oSQLHistorico:forma_pago:= '99'
  ::oSQLHistorico:cuenta_pago:= ""
  ::oSQLHistorico:condiciones_pago:= "CONTADO"
  ::oSQLHistorico:id_cliente:= ::oNE_IDClienteGlobal:Value
  ::oSQLHistorico:rfc_cliente:= ::oED_RfcClienteGlobal:Value
  ::oSQLHistorico:nom_cliente:= "VENTAS AL PUBLICO EN GENERAL"
  ::oSQLHistorico:sumatoria:= ::oNE_SubTotalGlobal:Value
  ::oSQLHistorico:iva_porciento:= 0.00 // 160000
  ::oSQLHistorico:iva:= ::oNE_IVAGlobal:Value
  ::oSQLHistorico:total:= ::oNE_TotalGlobal:Value
  ::oSQLHistorico:total_venta:= ::oNE_TotalGlobal:Value
  FOR nn:= 1 TO Len(::aDatosPorLotes)
       IF ::aDatosPorLotes[nn,1] == '99'
          nScan:= nn
       ENDIF
  NEXT
  ::oSQLHistorico:notas:= ::aDatosPorLotes[nScan,3]
  ::oSQLHistorico:fecha_pago:= ::oED_FechaNVFinal:Value
  ::oSQLHistorico:Update()
  dFecha_Global:= ::oSQLHistorico:fecha_factura
  xFolio_Global:= ::oSQLHistorico:folio_factura
  cEmpresa_Global:= AppData:cIDCompany

  WITH OBJECT ::oSQLDetalle
      :Close()
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
      :lOpen:= .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
         :cLastError, "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
  END WITH

   FOR EACH aVentas IN ::oBrwPropinas:aArrayData
      IF ::oCbxIVA:nIndex==2
         nSubTotal:= aVentas[4]/1.16
         nSubTotal:= redondear( nSubTotal, 4 )
         nSubTotal:= redondear( nSubTotal, 2 )
         nIva:= aVentas[4] - nSubTotal
         nIva:= redondear( nIva, 4 )
         nIva:= redondear( nIva, 2 )
         nImporte:= redondear(aVentas[4], 4 )
         nImporte:= redondear(nImporte, 2 )

         nSubTotal:= aVentas[4]/1.16
         cImporte:= AllTrim(Str(nSubTotal))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cImporte:= cEntero+"."+cDecimal
         nSubTotal:= Val(cImporte)

         nIva:= aVentas[4] - nSubTotal
         cImporte:= AllTrim(Str(nIva))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cImporte:= cEntero+"."+cDecimal
         nIva:= Val(cImporte)

         nImporte:= aVentas[4]
         cImporte:= AllTrim(Str(nImporte))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cImporte:= cEntero+"."+cDecimal
         nImporte:= Val(cImporte)

      ELSE
         nSubTotal:= aVentas[4]
         nIva:= 0.00
         nImporte:= aVentas[4]
      ENDIF
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= AppData:cIDCompany
      ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
      ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
      ::oSQLDetalle:id_item:= aVentas[1]+"-"+AllTrim(Str(aVentas[2]))
      ::oSQLDetalle:nom_item:= "Venta"
      ::oSQLDetalle:descripcion_item:= ""
      ::oSQLDetalle:unidad:= ""
      ::oSQLDetalle:unidad_sat:= "ACT"
      ::oSQLDetalle:clave_sat:= "01010101"
      ::oSQLDetalle:tipo_iva:= "IVA Incluido"
      ::oSQLDetalle:cantidad:= 1
      ::oSQLDetalle:iva_porciento:= 0.00
      ::oSQLDetalle:precio_descto:= 0.00
      ::oSQLDetalle:precio:= aVentas[4]
      ::oSQLDetalle:precio_iva:= nSubTotal
      ::oSQLDetalle:subtotal:= aVentas[4]
      ::oSQLDetalle:subtotal_coniva:= nSubTotal
      ::oSQLDetalle:total:= nImporte
      ::oSQLDetalle:iva_importe:= nIva
      ::oSQLDetalle:descuento:= 0.00
      ::oSQLDetalle:subtotal_descuentos:= 0.00
      ::oSQLDetalle:Update()
      ProcessMessages()
  NEXT
  WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :Close()
      :cSelect    := "SELECT * FROM facturas_detalle " + ;
                     "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                     "folio_factura='"    + ::oSQLHistorico:folio_factura + "' ORDER BY folio_factura"
      :lOpen := .T.
  END WITH
  ::CalculaTotalGlobal(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaNotasVentaExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   ::oBtnOkFacturaGlobal:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerFacturaGlobal( oSender ) CLASS TFormFacturasOG
   ::oNE_TimeFacturaGlobal:cTime:= Time()
RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkRelojFacturaGlobalChange( oSender ) CLASS TFormFacturasOG
  IF oSender:lChecked
     ::oTimerFacturaGlobal:Stop()
  ELSE
     ::oTimerFacturaGlobal:Enable()
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2KeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasOG
   LOCAL cSQLQuery

   IF lGetKeyState( VK_CONTROL ) .AND. nKey=68
      IF (::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )) .AND. ;
          ::oSQLHistorico:ESTATUS!="T"
         IF MsgNoYes("BORRARA TOTALMENTE EL REGISTRO Y FOLIO.. ESTA SEGURO" )

            BEGIN SEQUENCE
              AppData:oMySQLMain:BeginTrans()
              cSQLQuery:= "DELETE FROM facturas_detalle WHERE " + ;
                          "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                          "folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                          "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
              AppData:oMySQLMain:Execute(cSQLQuery)

              cSQLQuery:= "DELETE FROM facturas_historico WHERE " + ;
                          "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                          "folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                          "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
              AppData:oMySQLMain:Execute(cSQLQuery)
              AppData:oMySQLMain:CommitTrans()
            RECOVER
              AppData:oMySQLMain:RollBackTrans()
            END SEQUENCE
            ::oSQLHistorico:Refresh()
         ENDIF
      ENDIF
   ELSEIF lGetKeyState( VK_CONTROL ) .AND. nKey=72
      LoadXmlToHash()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnTipoConsumoClick( oSender ) CLASS TFormFacturasOG
   oSender:lPushed := !oSender:lPushed
   IF oSender:lPushed
      ::oCbxTipoConsumo:lEnabled:= .T.
      ::oCbxTipoConsumo:SetFocus(.T.)
   ELSE
      ::oCbxTipoConsumo:lEnabled:= .F.
      ::oED_FolioVenta:SetFocus(.T.)
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnNumeroCajaClick( oSender ) CLASS TFormFacturasOG
   oSender:lPushed := !oSender:lPushed
   IF oSender:lPushed
      ::oCbxCajas:lEnabled:= .T.
      ::oCbxCajas:SetFocus(.T.)
   ELSE
      // ::oCbxCajas:lEnabled:= .F.
      ::oED_FolioVenta:SetFocus(.T.)
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFechaNotaVentaClick( oSender ) CLASS TFormFacturasOG
  LOCAL oSQLClaves,cSQLQuery,lRetorno,cKeyWord,cPassword

  IF ::oSQLEmpresas:tipo_factura == "OG"
     IF ! ChkConnection( Self )
        WaitOff()
        RETURN .F.
     ENDIF
     WITH OBJECT TFormPassword():New()
          :ShowModal()
          IF :nModalResult == mrOK
             cKeyWord:= AllTrim(:oEditPassword:Value)
              IF Empty(cKeyWord)
                 RETURN .F.
              ENDIF
             cSQLQuery:= "SELECT * FROM usuarios"
             IF ADSRunSQL( "usuarios", cSQLQuery,, AppData:oAdsDSMain:hConnect )
                DbSelectArea( "usuarios" ); OrdSetFocus( "USUARIO1" ); DBGoTop()
                DO WHILE !EOF()
                   cPassword:= Alltrim( SubStr( ENCRIPTA_OG( usuarios->PASSW, ConexionClave( 6 ) ), 1, 7 ) )
                   IF Left( usuarios->USUARIO, 5 ) == "AUTOR"
                      IF cPassword == cKeyWord
                         lRetorno:= .T.
                         EXIT
                      ENDIF
                   ENDIF
                   DbSkip()
               ENDDO
             ENDIF
          ENDIF
     END WITH
  ELSE
     lRetorno:= .F.
     WITH OBJECT TFormPassword():New()
           :ShowModal()
           IF :nModalResult == mrOK
              cKeyWord:= AllTrim(:oEditPassword:Value)
              IF Empty(cKeyWord)
                 RETURN .F.
              ENDIF
              cSQLQuery:= "SELECT * FROM usuarios"
              oSQLClaves:= AppData:oDSOreGTouch:Query( cSQLQuery )
              oSQLClaves:Open()
              oSQLClaves:GoTop()
              DO WHILE !oSQLClaves:EoF()
                 IF oSQLClaves:nip!=NIL
                    cPassword:= Decryptar256( oSQLClaves:nip, 22, ConexionClave( 5 ) ) //AllTrim(oSQLClaves:nip)
                    IF AllTrim(cKeyWord)==Alltrim(cPassword)
                       IF oSQLClaves:tipo_usuario =="Gerente" .OR. oSQLClaves:tipo_usuario=="Supervisor"
                          lRetorno:= .T.
                          EXIT
                       ENDIF
                    ENDIF
                 ENDIF
                 oSQLClaves:Skip()
              ENDDO
           ENDIF
     END WITH
  ENDIF
  IF !lRetorno
     RETURN .F.
  ENDIF
  oSender:lPushed := !oSender:lPushed
  IF oSender:lPushed
     ::oED_FechaVenta:lEnabled:= .T.
     ::oED_FechaVenta:SetFocus(.T.)
  ELSE
     ::oED_FechaVenta:lEnabled:= .F.
     ::oED_FolioVenta:SetFocus(.T.)
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FolioVentaExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   LOCAL lReturn, nCuenta

   ::lExisteVenta := .F.
   ::oED_FolioVenta:Cargo:= .F.
   ::oED_FechaVenta:Redraw()
   IF ( oNextCtl == ::oED_FechaVenta ) .OR. ;
         ( oNextCtl == ::oCbxTipoConsumo ) .OR. ;
         ( oNextCtl == ::oCbxCajas ) .OR. ;
         ( oNextCtl == ::oGB_Cancelar ) .OR. ;
         ( oNextCtl == ::oBtnTipoConsumo) .OR. ;
         ( oNextCtl == ::oBtnNumeroCaja) .OR. ;
         ( oNextCtl == ::oBtnFechaNotaVenta) .OR. ;
         ( oNextCtl == ::oCbxFormaPago ) .OR. ;
         ( oNextCtl == ::oCbxMetodoPago ) .OR. ;
         ( oNextCtl == ::oCbxTipoImpuesto ) .OR. ;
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
      DO CASE
         CASE AllTrim(::oSQLEmpresas:tipo_factura) == "OG"
            lReturn := ::ImportarTotalOG()
            ::lExisteVenta := lReturn
            IF ::lExisteVenta
               ::oBtnImportarVenta:lEnabled:= .T.
               ::oED_FolioVenta:Cargo:= .T.
            ELSE
               ::oBtnImportarVenta:lEnabled:= .F.
            ENDIF
            RETURN lReturn
         CASE AllTrim(::oSQLEmpresas:tipo_factura) == "OT"
            lReturn := ::ImportarTotalOGTouch()
            ::lExisteVenta := lReturn
            IF ::lExisteVenta
               ::oBtnImportarVenta:lEnabled:= .T.
               ::oED_FolioVenta:Cargo:= .T.
            ELSE
               ::oBtnImportarVenta:lEnabled:= .F.
            ENDIF
            IF ::oCbxTipoConsumo:nIndex==3
               ::oED_TotalVentaOG:lEnabled:= .F.
            ENDIF
            RETURN lReturn
         ENDCASE
   ENDIF

RETURN .F.

//------------------------------------------------------------------------------
METHOD ED_TotalVentaOGExit( oSender, oNextCtl ) CLASS TFormFacturasOG

   IF AllTrim(::oSQLEmpresas:tipo_factura) == "OG"
      IF oSender:value > ventasfac->TOTAL
         MsgStop("NO ES POSIBLE FACTURAR IMPORTE MAYOR A LA VENTA","Oregano Factura")
         RETURN .F.
      ENDIF
   ELSEIF AllTrim(::oSQLEmpresas:tipo_factura) == "OT"
      IF ValType(::oSQLMesas)=="O"
         IF oSender:value > ::oSQLMesas:TOT_VENTA
            MsgStop("NO ES POSIBLE FACTURAR IMPORTE MAYOR A LA VENTA","Oregano Factura")
            RETURN .F.
         ENDIF
      ELSE
         MsgStop("Seleccione de nuevo el folio o tiquet de venta.. "+CRLF+;
                 "no se pudo obtener los datos del importe de la mesa","Oregano Factura")
         RETURN .F.
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImportarVentaClick( oSender ) CLASS TFormFacturasOG
   LOCAL lExisteVenta, xValorRet

   IF Empty(::oED_TotalVentaOG:Value) .OR. (::oED_TotalVentaOG:Value==0)
      xValorRet:= ::oED_FolioVenta:OnExit(::oED_FolioVenta,oSender )
      IF ValType( xValorRet)="L"
         IF !xValorRet
            ::oED_TotalVentaOG:SetFocus(.T.)
            RETURN .F.
         ENDIF
      ENDIF
   ENDIF
   WaitOn("Grabando datos..." )
   lExisteVenta := .F.
   xValorRet:= .F.
   DO CASE
      CASE ::oSQLEmpresas:tipo_factura == "OG"
           ::ImportarVentasOG()
           ::oBrwDetalle:SetFocus()
      CASE ::oSQLEmpresas:tipo_factura == "OT"
           ::ImportarVentasOGTouch()
           ::oBrwDetalle:SetFocus()
   ENDCASE
   WaitOff()
   oSender:lEnabled:= .F.
   ::oDBBrowse2:GoBottom()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnOtroFolioClick( oSender ) CLASS TFormFacturasOG

   IF ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Update()
   ENDIF
   IF !::oSQLHistorico:lOnEdit()
   ENDIF
   ::oBtnImportarVenta:lEnabled := .F.
   ::oED_FolioVenta:lEnabled:= .T.
   ::oED_FechaVenta:lEnabled:= .T.
   ::oED_FolioVenta:Value:= 0
   ::oED_FolioVenta:Redraw()
   ::oED_FolioVenta:lFocused:= .T.
   ::oED_TotalVentaOG:Value:= 0.00
   ::oED_FolioVenta:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCambiarFechaClick( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery

   oSender:lPushed := !oSender:lPushed
   IF oSender:lPushed
      ::oED_FechaFactura:lEnabled:= .T.
      ::oED_FechaFactura:SetFocus()
   ELSE
      ::oED_FechaFactura:lEnabled:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoComprobanteExit( oSender, oNextCtl ) CLASS TFormFacturasOG

   IF oSender:value=="N"
   ELSEIF oSender:value=="P" .OR. oSender:value=="T"
      IF oSender:value=="P"
      ENDIF
      ::oCbxFormaPago:lEnabled:= .F.
      ::oCbxMetodoPago:lEnabled:= .F.
      ::oED_UsoCFDI:Value:= "P01"
      ::oED_UsoCFDI:lEnabled:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturasOG

   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value:= AllTrim( ::oED_RFC:Value )
      ENDIF
      :oFolderClientes:nIndex:= 1
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::cID_Cliente := :cID_Cliente
         ::oNE_ClaveCliente:Value := :cID_Cliente
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL cSQLQuery,cRFC,cChar,nLenRFC,nMes,nDia

  IF ( oNextCtl == ::oCbxFormaPago  ) .OR. ;
     ( oNextCtl == ::oGB_Aceptar    ) .OR. ;
     ( oNextCtl == ::oCbxMetodoPago ) .OR. ;
     ( oNextCtl == ::oCbxTipoConsumo ) .OR. ;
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
                IF !Empty( AllTrim(::oED_RFC:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                ENDIF
                :oFolderClientes:nIndex:= 1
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
             :oFolderClientes:nIndex:= 1
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::cID_Cliente := :cID_Cliente
                ::oNE_ClaveCliente:Value:=  :cID_Cliente
                ::oED_UsoCFDI:Value:= :cID_UsoCFDI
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
                WITH OBJECT ::oCbxTipoComprobante
                    :Value:= "I"
                END WITH
                WITH OBJECT ::oCbxMetodoPago
                   :Value:= "PUE"
                END WITH
                IF !::lAddChg .and. ::lEditarFactura
                   ::oCbxFormaPago:SetFocus(.T.)
                ELSE
                   IF AppData:oAdsDSMain == NIL
                      ::oED_FolioVenta:SetFocus(.T.)
                   ELSE
                      ::oED_UsoCFDI:SetFocus(.T.)
                   ENDIF
                ENDIF
                IF ::oSQLClientes:RecCount()>0
                   ::oNE_CodeCliente:Value:= ::oSQLClientes:id_cliente
                   ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
                   ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
                   ::oNE_Colonia:Value:= ::oSQLClientes:colonia
                   ::oNE_CP:Value:= ::oSQLClientes:cod_postal
                   ::oNE_Localidad:Value:= ::oSQLClientes:localidad
                   ::oNE_Estado:Value:= ::oSQLClientes:estado
                   ::oNE_Pais:Value:= ::oSQLClientes:pais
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
           IF !::lAddChg .and. ::lEditarFactura
              ::oCbxFormaPago:SetFocus(.T.)
           ELSE
              IF AppData:oAdsDSMain == NIL
                 ::oED_FolioVenta:SetFocus(.T.)
              ELSE
                 IF ::oSQLEmpresas:FieldExist("pedir_fechaventas")
                    IF ::oSQLEmpresas:pedir_fechaventas=="S"
                       ::oED_FechaVenta:lEnabled:= .T.
                       ::oED_FechaVenta:SetFocus(.T.)
                    ELSE
                       //::oED_FechaVenta:lEnabled:= .F.
                       ::oED_UsoCFDI:SetFocus(.T.)
                    ENDIF
                 ELSE
                    // ::oED_FechaVenta:lEnabled:= .F.
                    ::oED_UsoCFDI:SetFocus(.T.)
                 ENDIF
              ENDIF
           ENDIF
           ::oNE_CodeCliente:Value:= ::oSQLClientes:id_cliente
           ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
           ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
           ::oNE_Colonia:Value:= ::oSQLClientes:colonia
           ::oNE_CP:Value:= ::oSQLClientes:cod_postal
           ::oNE_Localidad:Value:= ::oSQLClientes:localidad
           ::oNE_Estado:Value:= ::oSQLClientes:estado
           ::oNE_Pais:Value:= ::oSQLClientes:pais
           RETURN .T.
        ELSE
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RFC:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                ENDIF
                :oFolderClientes:nIndex:= 1
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveCliente:Value:= :cID_Cliente
                   ::oED_UsoCFDI:Value:= :cID_UsoCFDI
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
                   IF !::lAddChg .and. ::lEditarFactura
                      ::oCbxFormaPago:SetFocus(.T.)
                   ELSE
                       IF AppData:oAdsDSMain == NIL
                          ::oED_FolioVenta:SetFocus(.T.)
                       ELSE
                          IF ::oSQLEmpresas:FieldExist("pedir_fechaventas")
                             IF ::oSQLEmpresas:pedir_fechaventas=="S"
                                ::oED_FechaVenta:lEnabled:= .T.
                                ::oED_FechaVenta:SetFocus(.T.)
                             ELSE
                                // ::oED_FechaVenta:lEnabled:= .F.
                                ::oED_UsoCFDI:SetFocus(.T.)
                             ENDIF
                          ELSE
                             // ::oED_FechaVenta:lEnabled:= .F.
                             ::oED_UsoCFDI:SetFocus(.T.)
                          ENDIF
                       ENDIF
                   ENDIF
                   IF ::oSQLClientes:RecCount()>0
                      ::oNE_CodeCliente:Value:= ::oSQLClientes:id_cliente
                      ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
                      ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
                      ::oNE_Colonia:Value:= ::oSQLClientes:colonia
                      ::oNE_CP:Value:= ::oSQLClientes:cod_postal
                      ::oNE_Localidad:Value:= ::oSQLClientes:localidad
                      ::oNE_Estado:Value:= ::oSQLClientes:estado
                      ::oNE_Pais:Value:= ::oSQLClientes:pais
                   ENDIF
                   RETURN .T.
                ENDIF
            END WITH
            ::lRfcOk:= .F.
            RETURN .F.
        ENDIF
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
     ENDIF
  ENDIF
RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnCheckBoxClick( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery

   oSender:lPushed := !oSender:lPushed
   IF oSender:lPushed
      ::oED_RFC:Value := "XAXX010101000"
      ::oED_RFC:Refresh()
      WITH OBJECT ::oCbxTipoComprobante
          :Value:= "I"
      END WITH
      WITH OBJECT ::oCbxMetodoPago
         :Value:= "PUE"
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
   ::oED_RFC:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL cSQLQuery,oSQLUsoCFDI

  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='"+oSender:value+"'"
  oSQLUsoCFDI:= AppData:oMySQLMain:Query( cSQLQuery)
  oSQLUsoCFDI:Open()
  IF oSQLUsoCFDI:reccount() = 0
     MsgStop("No existe el USO de CFDI en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_UsoCFDI:Value:= oSQLUsoCFDI:nombre_usocfdi

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormFacturasOG
  WITH OBJECT TFormTablaSAT():New()
       :oFolderSAT:nIndex:= 1
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_item
          ::oNE_UsoCFDI:Value:= :cNOM_Item
       ENDIF
  END WITH
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVolverImportarClick( oSender ) CLASS TFormFacturasOG
   LOCAL oSQLVentas,cSQLQuery

   IF !MsgNoYes( "ESTE PROCESO VOLVERA A QUITAR LAS VENTAS "+CRLF+;
               "DE LA FACTURA GLOBAL, PARA VOLVER A FACTURARLAS", "ReFacturación" )
      RETURN .F.
   ENDIF
   WaitOn("BUSCANDO VENTAS...")
  IF !Empty(::oED_FechaNVFinal:Value)
     IF ::oED_FolioInicial:Value>0 .AND. ::oED_FolioFinal:Value>0
        cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                   "fecha_venta>='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                   "fecha_venta<='" + DToS( ::oED_FechaNVFinal:Value ) +"' AND "+ ;
                   "folio_venta>='" + AllTrim(str(::oED_FolioInicial:Value)) +"' AND "+ ;
                   "folio_venta<='" + AllTrim(str(::oED_FolioFinal:Value)) +"' "+ ;
                   "ORDER BY fecha_venta,folio_venta"
     ELSE
        cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                    "fecha_venta>='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                    "fecha_venta<='" + DToS( ::oED_FechaNVFinal:Value ) +"' "+ ;
                    "ORDER BY fecha_venta,folio_venta"
     ENDIF
  ELSE
     IF ::oED_FolioInicial:Value>0 .AND. ::oED_FolioFinal:Value>0
        cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                    "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                    "folio_venta>='" + AllTrim(str(::oED_FolioInicial:Value)) +"' AND "+ ;
                    "folio_venta<='" + AllTrim(str(::oED_FolioFinal:Value)) +"' "+ ;
                    "ORDER BY fecha_venta,folio_venta"
     ELSE
        cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                    "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) +"' "+ ;
                    "ORDER BY fecha_venta,folio_venta"
     ENDIF
  ENDIF
  ::oBevel46:lEnabled:= .F.
  ::oBtnOkFacturaGlobal:lEnabled:= .F.
  ::oBevel47:lEnabled:= .F.
  ::oBrwNotasDeVenta:lEnabled:= .F.

  oSQLVentas:= AppData:oDSOreGTouch:Query( cSQLQuery )
  oSQLVentas:Open()
  IF oSQLVentas:RecCount() <= 0
     ::oBevel46:lEnabled:= .T.
     ::oBtnOkFacturaGlobal:lEnabled:= .T.
     ::oBevel47:lEnabled:= .T.
     ::oBrwNotasDeVenta:lEnabled:= .T.
     WaitOff()
     MsgStop( "NO HAY VENTAS CON LA FECHA DE VENTAS" + CRLF + cSQLQuery )
  ENDIF
  oSQLVentas:GoTop()
  DO WHILE !oSQLVentas:EOF()
     IF oSQLVentas:sta_venta == "CANCELADA"
        oSQLVentas:skip()
        LOOP
     ENDIF
     IF oSQLVentas:folio_factura == NIL
        oSQLVentas:skip()
        LOOP
     ENDIF
     IF !EMPTY(::oSQLEmpresas:serie_factura)
        IF ValType(::oNE_FolioFacturaGlobal:Value)=="N"
           IF oSQLVentas:folio_factura!=NIL
              IF !Empty( oSQLVentas:folio_factura )
                 IF AllTrim(oSQLVentas:folio_factura)!= AllTrim(Str(::oNE_FolioFacturaGlobal:Value))
                    oSQLVentas:skip()
                    LOOP
                 ENDIF
              ENDIF
           ENDIF
        ELSE
           IF oSQLVentas:folio_factura!=NIL
              IF !Empty( AllTrim(oSQLVentas:folio_factura) )
                 IF AllTrim(oSQLVentas:folio_factura)!= AllTrim(::oNE_FolioFacturaGlobal:value)
                    oSQLVentas:skip()
                    LOOP
                 ENDIF
              ENDIF
           ENDIF
        ENDIF
     ELSE
        IF ValType( ::oNE_FolioFacturaGlobal:Value )=="N"
           IF oSQLVentas:folio_factura!=NIL
              IF !Empty( AllTrim(oSQLVentas:folio_factura) )
                 IF AllTrim(oSQLVentas:folio_factura)!= AllTrim(Str(::oNE_FolioFacturaGlobal:value))
                    oSQLVentas:skip()
                    LOOP
                 ENDIF
               ENDIF
           ENDIF
        ELSE
           IF oSQLVentas:folio_factura!=NIL
              IF !Empty( AllTrim(oSQLVentas:folio_factura) )
                 IF AllTrim(oSQLVentas:folio_factura)!= ::oNE_FolioFacturaGlobal:value
                    oSQLVentas:skip()
                    LOOP
                 ENDIF
               ENDIF
            ENDIF
        ENDIF
     ENDIF
     cSQLQuery:= "UPDATE mesas_formas_pago "+;
                 "SET tot_facturado='0' WHERE " + ;
                 "folio_unique='"+AllTrim(str(oSQLVentas:id_unique)) + "' AND "+ ;
                 "folio_venta='"+AllTrim(str(oSQLVentas:folio_venta)) + "' AND " + ;
                 "id_mesa='"+oSQLVentas:id_mesa + "' AND "+ ;
                 "fecha_venta='" +DToS(oSQLVentas:fecha_venta) + "'"
     AppData:oDSOreGTouch:Execute( cSQLQuery )

     cSQLQuery:= "UPDATE mesas_historico "+;
                 "SET tot_facturado='0' WHERE " + ;
                 "id_unique='"+AllTrim(str(oSQLVentas:id_unique)) + "' AND "+ ;
                 "folio_venta='"+AllTrim(str(oSQLVentas:folio_venta)) + "' AND " + ;
                 "id_mesa='"+oSQLVentas:id_mesa + "' AND "+ ;
                 "fecha_venta='" +DToS(oSQLVentas:fecha_venta) + "'"
     AppData:oDSOreGTouch:Execute( cSQLQuery )

     oSQLVentas:skip()
   ENDDO
   WaitOff()
   ::oBtnOkFacturaGlobal:Click()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBorrarConceptoClick( oSender ) CLASS TFormFacturasOG

   IF ::oSQLDetalleMain:nLen==0
      MsgStop("ES NECESARIO QUE TENGA UN CONCEPTO PARA MODIFICAR")
      RETURN .F.
   ENDIF
   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
   ELSE
      MsgStop("FACTURA TIMBRADA")
      RETURN .F.
   ENDIF
   ::oSQLDetalleMain:Delete()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditarTotalesClick( oSender ) CLASS TFormFacturasOG
  LOCAL nSubTotal,nIva,nTotal,lSeCambio

  IF ::oCbxDetalleFolios:nIndex!=1
     MsgStop( "SOLO ES POSIBLE EDITAR TOTALES CUANDO LOS FOLIOS SON SEPARADOS POR UNA COMA", "Oregano-CFDI" )
     RETURN .F.
  ENDIF
  lSeCambio:= .F.
   WITH OBJECT TFormSubTotales():New()
      :oNE_Sumatoria:Value := ::oNE_SubTotalGlobal:Value
      :oNE_PorCienIVA:Value := 0
      :oNE_ImporteIVA:Value := ::oNE_IvaGlobal:Value
      :oNE_TotalGeneral:Value := ::oNE_TotalGlobal:Value
      :oNE_Sumatoria:SetFocus(.T.)
      :ShowModal()
      IF :nModalResult == mrOK
         lSeCambio:= .T.
         nSubTotal:= :oNE_Sumatoria:Value
         nIva:= :oNE_ImporteIVA:Value
         nTotal:= :oNE_TotalGeneral:Value
      ENDIF
      :Close()
   END WITH
   IF lSeCambio
      ::oNE_SubTotalGlobal:Value:= nSubTotal
      ::oNE_IvaGlobal:Value:= nIva
      ::oNE_TotalGlobal:Value:= nTotal
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasOG
 LOCAL cSQLQuery, aYears, aFacturas, aFacs, nPos, dFechaUno, dFechaDos, cFechaUno, cFechaDos
 LOCAL dFecha, nMes, nMesActual, aMeses

 dFecha:= "01/" + StrZero( ::oCbxMesEjercicio:nIndex, 2 ) + "/" + Str( Year(Date()), 4 )
 dFechaUno:= BoM( CToD( dFecha ) )
 dFechaDos:= EoM( CToD( dFecha ) )
 cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
 cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )
 IF nIndex == 2
    dFecha:= "01/01/" + Str( Year(Date()), 4 )
    dFechaUno:= CToD( dFecha )
    dFechaDos:= Date()
    cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
    cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )
 ENDIF
 WaitOn("Recuperando facturas..")
 WITH OBJECT ::oSQLHistorico
      :Close()
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                 "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
                 "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                 "master.fecha_factura>='" + cFechaUno + "' AND " + ;
                 "master.fecha_factura<='" + cFechaDos + "' AND " +  ;
                 "master.estatus='P' ORDER BY master.folio_factura"
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            WaitOff()
            MsgStop( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
               :cLastError, ;
               "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      ENDIF
 END
 WaitOff()
 ::oDBBrowse2:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
