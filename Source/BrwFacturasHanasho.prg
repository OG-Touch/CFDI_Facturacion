/*
 * Proyecto: SoftAdmin
 * Fichero: AbmFacturas.prg
 * Descripcin:
 * Autor:
 * Fecha: 23/11/2009
 * pfcardenasfacturacion@gmail.com
 */

#include "Xailer.ch"
#include "fileio.ch"

#xtranslate redondear(<nVal>,<nDec>) => val(str(<nVal>,20,<nDec>))

STATIC nLenPagos,oSQLDetalleCafe,dFecha_Global,xFolio_Global,cEmpresa_Global

CLASS TFormHanasho FROM TForm

   COMPONENT oSQLClientes
   COMPONENT oSQLDetalleMain
   COMPONENT oSQLEmpresas
   COMPONENT oSQLDetalle

   COMPONENT oTabCtrl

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
   COMPONENT oBevel12
   COMPONENT oGB_Aceptar
   COMPONENT oGB_Cancelar
   COMPONENT oArrayBrowse1Column1
   COMPONENT oBrwDetalleColumn3
   COMPONENT oTimerCount
   COMPONENT oBrwDetalleColumn6
   COMPONENT oSQLiteDS
   COMPONENT oBV_MenuLeft
   COMPONENT oBtnDelItem
   COMPONENT oBtnObs
   COMPONENT oMemDSUUID
   COMPONENT oFolderPage3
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
   COMPONENT oPM_EnviarCorreo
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
   COMPONENT oLabel319
   COMPONENT oBrwUUIDColumn1
   COMPONENT oBrwUUIDColumn2
   COMPONENT oBrwUUIDColumn3
   COMPONENT oBrwUUIDColumn4
   COMPONENT oBrwUUIDColumn5
   COMPONENT oBrwUUIDColumn6
   COMPONENT oBrwUUIDColumn7
   COMPONENT oBrwUUIDColumn8
   COMPONENT oPM_BrowseMain
   COMPONENT oCbxDetalleFolios
   COMPONENT oCbxIVAGlobal
   COMPONENT oPM_PDF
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
   COMPONENT oFolderItemsCaptura
   COMPONENT oFP_FoliosCuenta
   COMPONENT oBevel100
   COMPONENT oBevel101
   COMPONENT oLabel359
   COMPONENT oBevel102
   COMPONENT oCbxTipoConsumo
   COMPONENT oBevel104
   COMPONENT oBevel98
   COMPONENT oBevel99
   COMPONENT oBevel106
   COMPONENT oBtnImportarVenta
   COMPONENT oBtnOtroFolio
   COMPONENT oBV_Totales
   COMPONENT oBevel118
   COMPONENT oED_FolioInicial
   COMPONENT oED_FolioFinal
   COMPONENT oLabel363
   COMPONENT oBtnVolverImportar
   COMPONENT oBrwDetalleColumn1
   COMPONENT oBtnEditarTotales
   COMPONENT oFP_Transfer
   COMPONENT aBrwTransfer
   COMPONENT oBevel121
   COMPONENT oLabel366
   COMPONENT oED_TotalMasPropinas
   COMPONENT oBV_Detalle
   COMPONENT oBrwDetalleMain
   COMPONENT oBV_UUIDMain
   COMPONENT oLabel393
   COMPONENT oLabel368
   COMPONENT oLabel394
   COMPONENT oED_NumeroAnio
   COMPONENT oCbxNumeroMes
   COMPONENT oCbxPeriocidad
   COMPONENT oToolBar
   COMPONENT oFlatBtn1
   COMPONENT oFlatBtn2
   COMPONENT oFlatBtn5
   COMPONENT oFlatBtn6
   COMPONENT oFlatBtn7
   COMPONENT oFlatBtn8
   COMPONENT oFlatBtn9
   COMPONENT oFlatBtn10
   COMPONENT oFlatBtn11
   COMPONENT oFlatBtn12
   COMPONENT oBevel13
   COMPONENT oLB_Sucursal
   COMPONENT oBV_ImgOG
   COMPONENT oFlatBtn14
   COMPONENT oLB_HostMySQL
   COMPONENT oFolderPage9
   COMPONENT oBV_Items
   COMPONENT oBevel136
   COMPONENT oBevel133
   COMPONENT oLabel20
   COMPONENT oLabel26
   COMPONENT oLabel155
   COMPONENT oLabel22
   COMPONENT oLabel159
   COMPONENT oBevel134
   COMPONENT oED_IdItem
   COMPONENT oED_CantidadItem
   COMPONENT oED_Unidad
   COMPONENT oED_CostoItem
   COMPONENT oCbxTipoIvaPartida
   COMPONENT oBevel135
   COMPONENT oED_NombreItem
   COMPONENT oLabel154
   COMPONENT oNE_NombreUnidad
   COMPONENT oED_ClaveSAT
   COMPONENT oBevel137
   COMPONENT oBtnOkPartida
   COMPONENT oBtnUndoPartida
   COMPONENT oFlatBtn15
   COMPONENT oBevel57
   COMPONENT oLabel270
   COMPONENT oLabel281
   COMPONENT oLabel271
   COMPONENT oLabel284
   COMPONENT oLabel315
   COMPONENT oLabel316
   COMPONENT oNE_ClaveItemGlobal
   COMPONENT oNE_ClaveSATGlobal
   COMPONENT oNE_UnidadSatGlobal
   COMPONENT oNE_CantidaGlobal
   COMPONENT oNE_NoIdentificacion
   COMPONENT oED_Concepto
   COMPONENT oED_DescripcionGlobal
   COMPONENT oBevel61
   COMPONENT oBtnEditarConcepto
   COMPONENT oBtnSaveConcepto
   COMPONENT oBV_HeadCFDI
   COMPONENT oBevel107
   COMPONENT oLabel93
   COMPONENT oLabel94
   COMPONENT oLabel147
   COMPONENT oLabel96
   COMPONENT oLabel98
   COMPONENT oLabel97
   COMPONENT oLabel148
   COMPONENT oLabel149
   COMPONENT oLabel386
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
   COMPONENT oBevel114
   COMPONENT oCbxMetodoPago
   COMPONENT oBevel115
   COMPONENT oCbxTipoImpuesto
   COMPONENT oBevel116
   COMPONENT oED_UsoCFDI
   COMPONENT oNE_UsoCFDI
   COMPONENT oBevel129
   COMPONENT oED_Regimen
   COMPONENT oNE_RegimenReceptor
   COMPONENT oSP_DatosCliente
   COMPONENT oBV_Clientes
   COMPONENT oBevel89
   COMPONENT oLabel85
   COMPONENT oLabel388
   COMPONENT oLabel86
   COMPONENT oLabel87
   COMPONENT oLabel88
   COMPONENT oLabel90
   COMPONENT oLabel392
   COMPONENT oBevel90
   COMPONENT oNE_CodeCliente
   COMPONENT oNE_NombreCliente
   COMPONENT oNE_Domicilio
   COMPONENT oBevel91
   COMPONENT oNE_Colonia
   COMPONENT oLabel389
   COMPONENT oNE_CP
   COMPONENT oBevel92
   COMPONENT oNE_Localidad
   COMPONENT oLabel89
   COMPONENT oNE_Municipio
   COMPONENT oBevel93
   COMPONENT oNE_Ciudad
   COMPONENT oBevel132
   COMPONENT oNE_Estado
   COMPONENT oLabel91
   COMPONENT oNE_Pais
   COMPONENT oBevel141
   COMPONENT oLabel76
   COMPONENT oNE_Sumatoria
   COMPONENT oLabel79
   COMPONENT oBtnAddRecord
   COMPONENT oLabel403
   COMPONENT oED_ISRpartida
   COMPONENT oED_ISRporRetener
   COMPONENT oED_PrecioIVA
   COMPONENT oLabel160
   COMPONENT oLabel404
   COMPONENT oLabel405
   COMPONENT oED_ImporteIVA
   COMPONENT oLabel162
   COMPONENT oED_ImportePartida
   COMPONENT oLabel406
   COMPONENT oED_SubTotalISR
   COMPONENT oLabel361
   COMPONENT oED_FechaVenta
   COMPONENT oLabel398
   COMPONENT oED_FolioVenta
   COMPONENT oED_TotalVentaOG
   COMPONENT oLabel399
   COMPONENT oED_PropinaDeTarjeta
   COMPONENT oLabel367
   COMPONENT oED_ComisionTarjeta
   COMPONENT oLabel360
   COMPONENT oCbxCajas
   COMPONENT oLabel407
   COMPONENT oED_TotalFacturado
   COMPONENT oPM_vsCFDI
   COMPONENT oBevel145
   COMPONENT oBevel60
   COMPONENT oBevel143
   COMPONENT oBtnDoctos
   COMPONENT oBtnComplementoINE
   COMPONENT oBtnFolioVenta
   COMPONENT oLabel141
   COMPONENT oED_FechaUnoFiltro
   COMPONENT oLabel314
   COMPONENT oED_FechaDosFiltro
   COMPONENT oBtnEjecutar
   COMPONENT oLabel400
   COMPONENT oCbxFiltroEspecial
   COMPONENT oDBBrowse2
   COMPONENT oDBBrowse2Column9
   COMPONENT oDBBrowse2Column10
   COMPONENT oFlatBtn17
   COMPONENT oBevel73
   COMPONENT oBevel123
   COMPONENT oNE_SumatoriaMain
   COMPONENT oBevel74
   COMPONENT oNE_ImporteIvaMain
   COMPONENT oNE_SubTotalIvaMain
   COMPONENT oBevel144
   COMPONENT oNE_ImporteISRmain
   COMPONENT oNE_TotalGeneralMain
   COMPONENT oBevel127
   COMPONENT oLabel377
   COMPONENT oLabel375
   COMPONENT oLabel373
   COMPONENT oLabel401
   COMPONENT oLabel374
   COMPONENT oBevel128
   COMPONENT oBevel131
   COMPONENT oNE_FechaTicket
   COMPONENT oNE_FolioTicket
   COMPONENT oNE_TotalTicket
   COMPONENT oED_UnidadSat
   COMPONENT oNE_ImporteIVA
   COMPONENT oBtnFacturaIA
   COMPONENT oBtnRedondear
   COMPONENT oLabel397
   COMPONENT oNE_SubTotal
   COMPONENT oBevel176
   COMPONENT oED_FormaDePago
   COMPONENT oNE_FormaDePago
   COMPONENT oBtnFilterFacturas
   COMPONENT oLB_ConceptoFactura
   COMPONENT oBtnActivarManual
   COMPONENT oNE_NumeroDeFactura
   COMPONENT oNE_FechaDeFactura
   COMPONENT oBtnEditDomicilio
   COMPONENT oBtnJalarKileado
   COMPONENT oBV_RFCGenerico
   COMPONENT oED_YearGenerico
   COMPONENT oLabel412
   COMPONENT oLabel413
   COMPONENT oLabel414
   COMPONENT oChkGenerico
   COMPONENT oBevel178
   COMPONENT oBevel179
   COMPONENT oLB_IVA
   COMPONENT oBevel130
   COMPONENT oED_IVA
   COMPONENT oLabel112
   COMPONENT oCbxTipoIvaGeneral
   COMPONENT oLabel409
   COMPONENT oED_CondicionPago
   COMPONENT oLabel411
   COMPONENT oED_FolioBillete
   COMPONENT oLabel415
   COMPONENT oED_DateOfSales
   COMPONENT oLabel416
   COMPONENT oED_TotalBillete
   COMPONENT oLabel417
   COMPONENT oED_FacturadoManual
   COMPONENT oLB_TipoConsumo
   COMPONENT oBtnEditSat
   COMPONENT oNE_FacturaManual
   COMPONENT oLB_EnviandoCorreo
   COMPONENT oLabel418
   COMPONENT oED_NoFacturasManual
   COMPONENT oLabel419
   COMPONENT oED_NoFacturasConsumo
   COMPONENT oBevel180
   COMPONENT oBevel181
   COMPONENT oLabel396
   COMPONENT oNE_ImporteISR
   COMPONENT oLabel410
   COMPONENT oNE_TotalGeneral
   COMPONENT oBevel182
   COMPONENT oArrayBrwFolios
   COMPONENT oSplitter1
   COMPONENT oBtnComplementoPagos
   COMPONENT oBtnDeli
   COMPONENT oBtnStatusCancel
   COMPONENT oBtnImportarXML2SQL
   COMPONENT oPM_Global
   COMPONENT oED_Periocidad
   COMPONENT oNE_Periocidad
   COMPONENT oBevel183
   COMPONENT oED_NumeroMes
   COMPONENT oNE_NombreMes

   DATA lAddChg,lClosed,lRfcOk,lEditarFactura,lExisteVenta,lAddItems,lEditCliente,lAuth  INIT .F.
   DATA aNotas,aRemisiones,aCuartos,aCajas,aSales,aCredito,aDebito,aCash,aDatosPorLotes,aTransfer INIT {}
   DATA cID_Cliente,nDevice,aTerminales,nSumaDeIVA,cType_Customer,nCapturaItem,oMemDSPagos

   METHOD GrabarDetalle( aData )
   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD CerrarFacturas( oSender )
   METHOD Editar_Factura( oSender )
   METHOD EditFacturaGlobal( oSender )
   METHOD AddFacturaGlobal( oSender )
   METHOD FacturaGlobalAutho( oSender )
   METHOD AddFacturaPagos( oSender )
   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD TabCtrlKeyDown( oSender, nKey, nFlags )
   METHOD ModFiltraFacturas( oSender )
   METHOD BrwFacturasColumn1GetData( oSender, @Value, @nImage )
   METHOD BrwFacturasColumn2GetData( oSender, @Value, @nImage )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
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
   METHOD Enviar_XML_PDF( oSender )
   METHOD TimerCountTimer( oSender )
   METHOD ImportarTotalOGTouch( oSender )
   METHOD ImportarVentasOGTouch( oSender )
   METHOD GrabarConsumoOGTouch( oSender )
   METHOD GrabarDetalleTouch(oSender)
   METHOD CbxMetodoPagoExit( oSender, oNextCtl )
   METHOD BtnDelClick( oSender )
   METHOD BtnNotasItemClick( oSender )
   METHOD BtnVentasDelDiaClick( oSender )
   METHOD BrwFacturasColumn3GetData( oSender, @Value, @nImage )
   METHOD TimerHoraFacturaTimer( oSender )
   METHOD BtnUndoGlobalClick( oSender )
   METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage )
   METHOD BtnGrabarFacturaGlobalClick( oSender )
   METHOD BrwPropinasColumn5GetData( oSender, Value, nImage )
   METHOD BrwPropinasColumn4PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit )
   METHOD ReFacturarVenta(oSender)
   METHOD ReFacturarVenta_ISR(oSender)
   METHOD GenerarPDFtoEmail()
   METHOD Generar_PDF()
   METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags )
   METHOD BrwPropinasKeyDown( oSender, nKey, nFlags )
   METHOD ModImprimirFormato( oSender )
   METHOD BrwNotasDeVentaClick( oSender, nKeys, nCol, nRow )
   METHOD CopyFolioFactura( oSender )
   METHOD CopyUUID( oSender )
   METHOD CopyRFC( oSender )
   METHOD CrearComplementoPago( oSender )
   METHOD AddFactura( oSender )
   METHOD ToolBarItem2Click( oSender )
   METHOD CbxDetalleFoliosChange( oSender, nIndex, nOldIndex )
   METHOD CbxIVAChange( oSender, nIndex, nOldIndex )
   METHOD RM_VentasChange( oSender, nIndex, nOldIndex )
   METHOD ToolBarItem18Click( oSender )
   METHOD ReportesDeFacturas(nReporte)
   METHOD BtnExcelClick( oSender )
   METHOD PrinterCFDI_Rollo()
   METHOD PrinterCFDI_Carta()
   METHOD BrwDetalleColumn4Edit( oSender, Value, lMultiEdit )
   METHOD BrwDetalleColumn4PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwDetalleColumn4Exit( oSender, oGridEdit, oNextCtl )
   METHOD SeguirFacturandoVariosPagos()
   METHOD FacturarVariosPagos_ISR()
   METHOD SeguirFacturandoSaldo()
   METHOD FacturarSaldo_ISR()
   METHOD ChkFacturarPorLoteChange( oSender )
   METHOD FolderGlobalChange( oSender, nIndex, nFromTab )
   METHOD CrearFacturasPorLotes(oSender)
   METHOD CrearFacturaGlobal(cFormaDePago)
   METHOD ActualizarTotales()
   METHOD Editar_Factura(oSender)
   METHOD EditarFactura(oSender)
   METHOD CalculaTotalPorLote(oSender)
   METHOD CrearPropinasLotes()
   METHOD ED_FechaNotasVentaExit( oSender, oNextCtl )
   METHOD TimerFacturaGlobal( oSender )
   METHOD ChkRelojFacturaGlobalChange( oSender )
   METHOD GrabarTotalVariasCuentas()
   METHOD GrabarTotalUnaCuenta()
   METHOD BtnImportarVentaClick( oSender )
   METHOD BtnOtroFolioClick( oSender )
   METHOD EditarFechaHora()
   METHOD BtnVolverImportarClick( oSender )
   METHOD BtnEditarTotalesClick( oSender )
   METHOD ImportarVentasGtWvW()
   METHOD FlatBtn14Click( oSender )
   METHOD ED_IdItemExit( oSender, oNextCtl )
   METHOD ED_IdItemKeyDown( oSender, nKey, nFlags )
   METHOD ED_IdItemBtnClick( oSender, Value )
   METHOD ED_CantidadItemExit( oSender, oNextCtl )
   METHOD ED_CostoItemExit( oSender, oNextCtl )
   METHOD ED_UnidadSatBtnClick( oSender, Value )
   METHOD ED_UnidadSatExit( oSender, oNextCtl )
   METHOD BtnCapturaClick( oSender )
   METHOD BtnCancelCapturaClick( oSender )
   METHOD FlatBtn15Click( oSender )
   METHOD CbxTipoIvaPartidaExit( oSender, oNextCtl )
   METHOD BtnEditarConceptoClick( oSender )
   METHOD BtnSaveConceptoClick( oSender )
   METHOD BtnCambiarFechaClick( oSender )
   METHOD CbxTipoComprobanteExit( oSender, oNextCtl )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD ED_RegimenExit( oSender, oNextCtl )
   METHOD BtnAddRecordClick( oSender )
   METHOD ED_ISRpartidaExit( oSender, oNextCtl )
   METHOD ED_FolioVentaExit( oSender, oNextCtl )
   METHOD ED_TotalVentaOGExit( oSender, oNextCtl )
   METHOD ED_PropinaDeTarjetaExit( oSender, oNextCtl )
   METHOD ED_ComisionTarjetaExit( oSender, oNextCtl )
   METHOD FlatBtn5Click( oSender )
   METHOD Timbrar_XML()
   METHOD BtnDoctosClick( oSender )
   METHOD BtnFolioVentaClick( oSender )
   METHOD BtnEjecutarClick( oSender )
   METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex )
   METHOD BrwFacturasChange( oSender, lBookMarkChanged )
   METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow )
   METHOD DBBrowse2RClick( oSender, nKeys, nCol, nRow )
   METHOD DBBrowse2KeyDown( oSender, nKey, nFlags )
   METHOD DBBrowse2Column1GetData( oSender, Value, nImage )
   METHOD DBBrowse2Column2GetData( oSender, Value, nImage )
   METHOD DBBrowse2Column3GetData( oSender, Value, nImage )
   METHOD FormShow( oSender )
   METHOD FlatBtn17Click( oSender )
   METHOD BtnFacturaIAClick( oSender )
   METHOD DBBrowse2DrawCell( oSender, @cText, @nClrText, @nClrPane, lHighLite, hDC, aRect )
   METHOD BtnRedondearClick( oSender )
   METHOD CbxTipoDoctoGlobalChange( oSender, nIndex, nOldIndex )
   METHOD ED_FormaDePagoBtnClick( oSender, Value )
   METHOD EditarNotas()
   METHOD BtnFilterFacturasClick( oSender )
   METHOD BtnActivarManualClick( oSender )
   METHOD BrwDetalleMainColumn5DrawCell( oSender, @cText, @nClrText, @nClrPane, lHighLite, hDC, aRect )
   METHOD DBBrowse2Column4HeaderClick( oSender, nFlags, nPosX, nPosY )
   METHOD ED_FormaDePagoExit( oSender, oNextCtl )
   METHOD EditarDatosCliente( oSender )
   METHOD EditarDomicilioCliente( oSender )
   METHOD BtnImportarVentaDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD GB_AceptarDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD BtnOkFacturaGlobalDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD BtnGrabarFacturaGlobalDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD BtnJalarKileadoClick( oSender )
   METHOD BtnJalarKileadoDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD ChkGenericoChange( oSender, lNewValue )
   METHOD ED_IVAExit( oSender, oNextCtl )
   METHOD CbxTipoIvaGeneralExit( oSender, oNextCtl )
   METHOD ED_FolioBilleteExit( oSender, oNextCtl )
   METHOD ImportarTotalCon_ISR()
   METHOD ED_TotalBilleteExit( oSender, oNextCtl )
   METHOD EditarDatosFiscales(oSender)
   METHOD BtnEditSatClick( oSender )
   METHOD ED_NoFacturasConsumoExit( oSender, oNextCtl )
   METHOD ED_CondicionPagoExit( oSender, oNextCtl )
   METHOD BtnEditDomicilioClick( oSender )
   METHOD BtnComplementoPagosClick( oSender )
   METHOD BtnDeliClick( oSender )
   METHOD BtnStatusCancelClick( oSender )
   METHOD BtnImportarXML2SQLClick( oSender )
   METHOD TimbrarFactura( nApagar )
   METHOD SendEmail()
   METHOD SendWhatsApp()
   METHOD ED_PeriocidadBtnClick( oSender, Value )
   METHOD ED_PeriocidadExit( oSender, oNextCtl )
   METHOD ED_NumeroMesExit( oSender, oNextCtl )

ENDCLASS

#include "BrwFacturasHanasho.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormHanasho
  LOCAL nTop,nLeft,nWidth,nHeight,nEle,oSQLPagos,cFechaUno,cFechaDos,aFacturas, aFacs
  LOCAL dFecha,dFechaUno,dFechaDos,aMeses,nMes,nMesActual,cMes,cSQLQuery, aYears, nPos
  LOCAL cID_Caja,aCajas,nLenCajas,nn,aMenus,cDataType,aFormasPago,cFieldName
  LOCAL nValor,cTipoSoftware,cField

  Wait_On("Actualizando las estructuras de las tablas del sistema..", "Oregano, Software")

  IF ValType( AppData:oDSOreGTouch ) == "O"
     IF AppData:oDSOreGTouch:lConnected
        cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
                    "WHERE COLUMN_NAME='tipo_factura' AND "+;
                    "TABLE_NAME='mesas_historico' AND "+;
                    "TABLE_SCHEMA='"+AppData:oDSOreGTouch:cDataBase+"'"
        cFieldName:= AppData:oDSOreGTouch:QueryValue( cSQLQuery )
        IF cFieldName=NIL
           cSQLQuery:= "ALTER TABLE mesas_historico "+ ;
                       "ADD COLUMN tipo_factura VARCHAR(10) DEFAULT 'Cliente' COLLATE 'utf8_spanish_ci' "+;
                       "AFTER folio_factura"
            AppData:oDSOreGTouch:Execute( cSQLQuery )
        ENDIF
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='propina_facturada' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN propina_facturada DECIMAL(11,2) NOT NULL DEFAULT '0' " +;
                 "AFTER total_venta"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='comision_facturada' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN comision_facturada DECIMAL(11,2) NOT NULL DEFAULT '0' " +;
                 "AFTER total_venta"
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
              "WHERE COLUMN_NAME='por_cancelar' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN por_cancelar VARCHAR(1) DEFAULT 'N' COLLATE 'utf8_spanish_ci' "+;
                 "AFTER estatus"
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
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN constancia_fiscal VARCHAR(30) DEFAULT 'Rechazado' COLLATE 'utf8_spanish_ci' "+;
                 "AFTER nif"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='condicion_pago' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN condicion_pago VARCHAR(30) DEFAULT 'CONTADO' COLLATE 'utf8_spanish_ci' "+;
                 "AFTER regimen_fiscal"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='forma_pago' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN forma_pago VARCHAR(4) DEFAULT '' COLLATE 'utf8_spanish_ci' "+;
                 "AFTER regimen_fiscal"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='ciudad' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN ciudad VARCHAR(30) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER municipio"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='regimen_fiscal' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN regimen_fiscal VARCHAR(3) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER uso_cfdi"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='comision_tarjeta' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN comision_tarjeta DECIMAL(13,3) NULL DEFAULT '0' "+;
                 "AFTER total_venta"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='subtotal_pago' AND "+;
              "TABLE_NAME='det_complemento_pagos' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE det_complemento_pagos "+ ;
                 "ADD COLUMN subtotal_pago DECIMAL(13,3) NULL DEFAULT '0.000' "+;
                 "AFTER num_parcialidad"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='iva_pago' AND "+;
              "TABLE_NAME='det_complemento_pagos' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE det_complemento_pagos "+ ;
                 "ADD COLUMN iva_pago DECIMAL(13,3) NULL DEFAULT '0.000' "+;
                 "AFTER num_parcialidad"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='regimen_receptor' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN regimen_receptor VARCHAR(3) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER uso_cfdi"
      AppData:oMySQLMain:Execute( cSQLQuery )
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
                 "AFTER leyenda"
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
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='factura_kilos' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN factura_kilos VARCHAR(1) DEFAULT 'N' COLLATE 'latin1_general_ci' "+;
                 "AFTER total_venta"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  // 184621526@OgM
  // cSQLQuery:= "DELETE FROM facturas_historico WHERE folio_factura=''"
  // AppData:oMySQLMain:Execute(cSQLQuery)
  // cSQLQuery:= "DELETE FROM facturas_historico WHERE column_name IS NULL"

  AppData:oMySQLMain:lAllowProcessMessages := .F.

  ::lEditCliente:= .F.
  ::oParent:oTabsMenu:lEnabled:= .F.
  ::oParent:oTabsMenu:Hide()
  // ::oParent:oBV_ToolBar:lEnabled:= .F.
  // ::oParent:oBV_ToolBar:Hide()
  ::SetBounds( 0, 0, ::oParent:oMdiClient:nWidth, ::oParent:oMdiClient:nHeight )
  ::oLB_Sucursal:cText := Application:oMainForm:oLBExEmpresa:cText
  ::oED_FechaUnoFiltro:Value:= Date() - 5
  ::oED_FechaDosFiltro:Value:= Date()

   ::oPM_Global:aItems[1]:OnClick:= {|| ::FacturaGlobalAutho("CON") }
   ::oPM_Global:aItems[3]:OnClick:= {|| ::FacturaGlobalAutho("SIN") }
   ::oPM_Global:aItems[5]:OnClick:= {|| ::FacturaGlobalAutho("KILOS") }
   ::oPM_Global:aItems[7]:OnClick:= {|| ::AddFacturaGlobal() }
   ::oPM_Global:aItems[1]:nImage:= 1
   ::oPM_Global:aItems[3]:nImage:= 2
   ::oPM_Global:aItems[5]:nImage:= 3
   ::oPM_Global:aItems[7]:nImage:= 4
   ::oPM_Global:aItems[1]:cMessage:= "Generar facturar automática <Con> IVA incluido"
   ::oPM_Global:aItems[3]:cMessage:= "Generar facturar automática <Sin> IVA"
   ::oPM_Global:aItems[5]:cMessage:= "Generar facturar automática de KILOS"
   ::oPM_Global:aItems[7]:cMessage:= "Generar facturar Global"


  ::oPM_vsCFDI:aItems[1]:OnClick:= {|| ::TimbrarFactura(1) }
  ::oPM_vsCFDI:aItems[3]:OnClick:= {|| ::TimbrarFactura(2) }
  ::oPM_vsCFDI:aItems[1]:nImage:= 1
  ::oPM_vsCFDI:aItems[3]:nImage:= 2
  ::oPM_vsCFDI:aItems[1]:cMessage:= "Timbrar factura"
  ::oPM_vsCFDI:aItems[3]:cMessage:= "Timbrar factura y APAGAR la computadora"

  ::oPM_EnviarCorreo:aItems[1]:OnClick:= {|| ::SendEmail() }
  ::oPM_EnviarCorreo:aItems[3]:OnClick:= {|| ::SendWhatsApp() }
  ::oPM_EnviarCorreo:aItems[1]:nImage:= 1
  ::oPM_EnviarCorreo:aItems[3]:nImage:= 2
  // ::oPM_EnviarCorreo:aItems[1]:cMessage:= "Enviar el tradicional correo electrónico por Gmail"
  ::oPM_EnviarCorreo:aItems[3]:cMessage:= "Es necesario tener la aplicación de escritorio "+;
                                          "de WhatsApp. Instalada en la PC y la ventana Abierta!"

  ::oPM_BrowseMain:aItems[1]:OnClick:= {|| ::EditarFechaHora() }
  ::oPM_BrowseMain:aItems[3]:OnClick:= {|| ::EditarDatosCliente() }
  ::oPM_BrowseMain:aItems[5]:OnClick:= {|| ::EditarDatosFiscales() }

  ::oPM_BrowseMain:aItems[7]:OnClick:= {|| ::CopyFolioFactura() }
  ::oPM_BrowseMain:aItems[9]:OnClick:= {|| ::CopyUUID() }
  ::oPM_BrowseMain:aItems[11]:OnClick:= {|| ::CopyRFC() }
  ::oPM_BrowseMain:aItems[13]:OnClick:= {|| ::CrearComplementoPago() }
  ::oPM_BrowseMain:aItems[15]:OnClick:= {|| ::EditarNotas() }
  ::oPM_BrowseMain:aItems[17]:OnClick:= {|| ::ActualizarTotales() }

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
         Wait_Off()
         MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   IF ::oSQLEmpresas:tipo_factura == "OG"
      Wait_Off()
      Wait_On("Conectando con el servidor de Advantage Data Server..", "Oregano CFDI")
      ChkConnection(Self)
      Wait_Off()
   ENDIF
   ::oBrwNotasDeVenta:oFooter:oFont:= TFont():Create( "Consolas", 9, 1, 580 )
   ::oBrwDetalleMain:oFooter:oFont:= TFont():Create( "Consolas", 9, 1, 580 )
   ::oTabCtrl:nIndex:= 1
   ::oFolderPage8:lEnabled:= .T.
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .F.
   ::oFP_Credito:lEnabled:= .F.
   ::oFP_Debito:lEnabled:= .F.
   ::oFP_Cash:lEnabled:= .F.
   ::oFP_Transfer:lEnabled:= .F.
   ::oFP_Credito:Hide()
   ::oFP_Debito:Hide()
   ::oFP_Cash:Hide()
   ::oFP_Transfer:Hide()
   ::oChkFacturarPorLote:lEnabled:= .F.
   ::oBtnImportarVenta:lEnabled := .F.
   ::lEditarFactura:= .F.
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   nMesActual := Month( Date() )
   ::nDevice := 1
   ::oBtnEjecutar:Cargo:= "998877"
   ::oBtnEjecutar:Click()
   ::oDBBrowse2:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormHanasho

   ::oSQLHistorico:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()

   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()
   // ::oParent:oBV_ToolBar:lEnabled:= .T.
   // ::oParent:oBV_ToolBar:Show()
   ::oParent:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFactura(cTipoDeFactura) CLASS TFormHanasho
   LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,nIndex,oScr,aFormasPago

   ::oTimerCount:Stop()

   IF cTipoDeFactura==NIL
      cTipoDeFactura:= "Ingreso"
   ENDIF
   ::oBevel47:nClrPane:= 0xD2E8DF
   ::oLabel319:nClrText:= clWindowText
   ::oBevel47:Refresh(.T.)

   IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
      Wait_Off()
      MsgStop( "Limite de folios CFDI Asignados" )
      RETURN .F.
   ENDIF
   ::oED_FormaDePago:lEnabled:= .T.
   WITH OBJECT ::oCbxTipoComprobante
        :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                    "(N)-Nómina", "(P)-Pago" }
        :aItemsBound:= { "I", "E", "T", "N", "P" }
        :Value:= "I"
   END WITH
   cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
   aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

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
   WITH OBJECT ::oCbxTipoConsumo
         :aItems:= { "Consumo de Alimentos", ;
                     "Consumo Detallado", ;
                     "Detallado Sin IVA" }
         :aItemsBound := { "Consumo", "Detallado", "Cafe" }
         :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxTipoIvaGeneral
        :aItems:= { "IVA Incluido", "Sin IVA" }
        :Cargo:= ""
   END WITH
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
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
   ::oFolderItemsCaptura:nIndex:= 1

   IF ::oSQLEmpresas:tipo_factura == "OG"
      ::oED_FechaVenta:lEnabled:= .T.
      aCajas:= {}
      cSQLQuery := "SELECT * FROM terminal"
      IF ! ADSRunSQL( "cajas", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         Wait_Off()
         MsgStop( "NO EXISTEN CAJAS DEFINIDAS EN OREGANO-GOURMET.., POR FAVOR VERIFIQUE", "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      DBSelectArea("cajas");DBGoTop()
      DO WHILE !Eof()
         AAdd( aCajas, {cajas->ID,cajas->DESCRIP} )
         cajas->( DBSkip() )
      ENDDO
      Wait_Off()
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
      cSQLQuery:= "SELECT id_terminal,area_venta,id_empresa,area_servicio "+;
                  "FROM cat_terminales WHERE area_venta='Caja'"
      aCajas:= AppData:oDSOreGTouch:QueryArray( cSQLQuery )
      Wait_Off()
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
      ENDIF
      ::oED_IVA:Value:= 16
      ::oLB_IVA:cText:= AllTrim( Str( ::oSQLEmpresas:iva, 5, 0 ) ) + " % I.V.A."
   ENDIF
   Wait_Off()
   ::oTabCtrl:nIndex:= 1
   ::oFolderPage2:lEnabled:= .T.
   ::oFolderPage3:lEnabled:= .F.
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   ::oBV_RFCGenerico:lEnabled:= .F.
   ::oLB_TipoConsumo:cText:= ::oCbxTipoConsumo:aItems[::oCbxTipoConsumo:nIndex]
   ::lEditarFactura := .F.
   ::lAddItems:= .F.
   ::lAddChg := .T.
   ::oToolBar:lEnabled := .F.
   ::oTabCtrl:nIndex := 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.
   ::oFolderPage2:SetFocus()
   ::oBV_Head:lEnabled    := .T.
   ::oBtnDelItem:lEnabled := .T.
   ::oFolderPage2:Show()
   ::oED_FolioVenta:Value:= 0
   ::oED_PropinaDeTarjeta:Value:= 0
   ::oED_ComisionTarjeta:Value:= 0
   ::oED_TotalMasPropinas:Value:= 0
   ::oNE_FolioFactura:Value := ::oSQLEmpresas:fol_facturas + 1
   ::oNE_HoraFactura:Value := Time()

   ::oSQLHistorico:AddNew()
   ::oSQLHistorico:CONDICIONES_PAGO:= "CONTADO"
   ::oSQLHistorico:FECHA_VENTA:= Date()
   ::oSQLHistorico:HORA_FACTURA := Time()
   // ::oED_RFC:Value:= Space(20)
   WITH OBJECT ::oCbxMetodoPago
      :Value:= "PUE"
   END WITH
   WITH OBJECT ::oCbxTipoImpuesto
        :Value:= "002"
   END WITH
   WITH OBJECT ::oCbxTipoIvaGeneral
        :aItems:= { "IVA Incluido", "Sin IVA" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxTipoConsumo
         IF cTipoDeFactura=="Cafe"
            :aItems:= { "Consumo de Alimentos", "Consumo Detallado", "Detallado Sin IVA" }
            :aItemsBound := { "Consumo", "Detallado", "Cafe" }
            :nIndex:= 3
            :lEnabled:= .F.
            // ::oBtnNumeroCaja:lEnabled:= .F.
            // :lEnabled:= .F.
            ::oCbxTipoIvaGeneral:Cargo:="Cafe"
         ELSE
            :aItems:= { "Consumo de Alimentos", "Consumo Detallado", "Detallado Sin IVA" }
            :aItemsBound:= { "Consumo", "Detallado", "Cafe"}
            :nIndex:= 1
            // :lEnabled:= .F.
            ::oCbxTipoIvaGeneral:Cargo:=""
         ENDIF
         :Refresh()
   END WITH
   IF cTipoDeFactura=="Cafe"
      WITH OBJECT ::oCbxTipoComprobante
           :nIndex:= 1
           :lEnabled:= .F.
      END WITH
      WITH OBJECT ::oCbxTipoConsumo
            :nIndex:= 3
      END WITH
      WITH OBJECT ::oCbxTipoIvaGeneral
           :nIndex:= 2
           :Cargo:= "Cafe"
      END WITH
      ::oED_IVA:Value:= 0
   ELSE
      WITH OBJECT ::oCbxTipoComprobante
           IF cTipoDeFactura=="Ingreso"
              :Value:= "I"
           ENDIF
      END WITH
      ::oED_IVA:Value:= 16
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
   IF cTipoDeFactura=="Ingreso" .OR. cTipoDeFactura=="Cafe"
      ::oBevel100:Show()
      ::oBevel104:show()
      ::oBevel106:Show()
      ::oFP_FoliosCuenta:lEnabled:= .T.
      ::oFolderItemsCaptura:nIndex:= 1
      ::oFolderPage9:lEnabled:= .F.
      ::oLabel411:nClrText:= clGray
      ::oLabel415:nClrText:= clGray
      ::oED_FolioBillete:lEnabled:= .F.
      ::oED_DateOfSales:lEnabled:= .F.
   ELSE
      WITH OBJECT ::oCbxTipoIvaPartida
           :aItems:= { "IVA Incluido", "Sin IVA" }
           :nIndex:= 1
      END WITH

      ::oBevel100:Hide()
      ::oBevel104:Hide()
      ::oBevel106:Hide()
      ::oFP_FoliosCuenta:lEnabled:= .F.
      ::oFolderItemsCaptura:nIndex:= 2
      ::oFolderPage9:lEnabled:= .T.
      ::oLabel415:nClrText:= clBlack
      ::oLabel411:nClrText:= clBlack
      ::oED_FolioBillete:Value:= 0
      ::oED_FolioBillete:lEnabled:= .T.
      ::oED_DateOfSales:lEnabled:= .T.
   ENDIF
   ::oED_CondicionPago:Value:= "CONTADO"

   ::oFolderItemsCaptura:Redraw()
   ::oED_IVA:Cargo:= cTipoDeFactura
   ::oBrwDetalle:aCols[4]:oGridEdit:oFont:= TFont():Create( "Consolas", 11, 0, 580 )
   ::oBrwDetalle:Redraw()

   ::oED_TotalVentaOG:Value:= 0
   ::oNE_Sumatoria:Value   := 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_TotalGeneral:Value := 0
   ::oNE_NumeroDeFactura:Value:= ""
   ::oED_RFC:Value:= Space(20)
   ::oNE_CodeCliente:Value := ""
   ::oNE_NombreCliente:Value:= ""
   ::oNE_Domicilio:Value := ""
   ::oNE_Colonia:Value := ""
   ::oNE_CP:Value := ""
   ::oNE_Localidad:Value := ""
   ::oNE_Estado:Value := ""
   ::oNE_Pais:Value := ""
   ::oNE_ClaveCliente:Value:= ""
   ::oED_FechaFactura:Value:= Date()
   ::oED_DateOfSales:Value:= Date()
   ::oED_FechaVenta:Value := Date()
   ::oBtnImportarVenta:lEnabled := .T.
   ::oED_FolioVenta:Cargo:= .F.
   ::nCapturaItem:= 0
   ::oGB_Aceptar:Cargo:= "AddRecord"
   // ::oCbxPeriocidadGenerico:nIndex:= 1

   ::oED_YearGenerico:Value:= Year( ::oED_FechaFactura:Value )
   // ::oCbxTipoIvaGeneral:lEnabled:= .F.
   ::oED_FechaFactura:Refresh()
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD Editar_Factura( oSender ) CLASS TFormHanasho

   IF ::oSQLHistorico:tipo_cfdi=="Normal"
      IF ::oSQLHistorico:UUID==NIL .OR. Empty( ::oSQLHistorico:UUID )
         ::EditarFactura()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         ::Generar_PDF(77,.T.)
      ENDIF
   ELSEIF ::oSQLHistorico:tipo_cfdi="Global"
      IF ( ::oSQLHistorico:tipo_factura=="Cliente" .OR. ;
           ::oSQLHistorico:tipo_factura=="Clientes" .OR. ;
           ::oSQLHistorico:tipo_factura=="Normal" )

            IF ::oSQLHistorico:UUID==NIL .OR. Empty( ::oSQLHistorico:UUID )
               ::EditarFactura()
               ::oSQLHistorico:RefreshCurrent()
            ELSE
               ::Generar_PDF(77,.T.)
            ENDIF

      ELSE
         IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
               ::EditarFactura()
            // ::EditFacturaGlobal()
            ::oSQLHistorico:RefreshCurrent()
         ELSE
            ::Generar_PDF(77,.T.)
         ENDIF
      ENDIF
   ENDIF
   RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormHanasho
  LOCAL aDetalle, nSubTotal, nIVA, nTotal, nImporteIVA, lTieneIVA, lMasIVA, nPerIVA
  LOCAL cSQLQuery, aSQLQuery, nLenItems,aCajas,nLenCajas,nIndex,nn,cID_Caja,aFormasPago

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
   IF ::oDBBrowse2:nRowSel=0 .OR. ::oSQLHistorico:RecCount()==0
      Wait_Off()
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
         Wait_Off()
         MsgStop( "NO EXISTEN CAJAS DEFINIDAS EN OREGANO-GOURMET.., POR FAVOR VERIFIQUE", "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      DBSelectArea("cajas");DBGoTop()
      DO WHILE !Eof()
         AAdd( aCajas, {cajas->ID,cajas->DESCRIP} )
         cajas->( DBSkip() )
      ENDDO
      Wait_Off()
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
         ::oCbxCajas:nIndex:= 1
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
   Wait_Off()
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
   ::oED_FormaDePago:lEnabled:= .T.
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
   ::aCuartos := {}
   ::oTabCtrl:nIndex:= 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.
   ::oFolderPage2:Show()

   ::oED_PropinaDeTarjeta:Value:= 0
   ::oED_TotalMasPropinas:Value:= 0
   ::oED_ComisionTarjeta:Value:= 0
   ::oED_FolioVenta:Value:= 0

   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      ::oGB_Aceptar:Cargo:= "EditRecord"
      ::oED_RFC:Cargo:= ::oSQLHistorico:rfc_cliente
      IF ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Cancel()
      ENDIF
      ::oSQLHistorico:Edit()
      WITH OBJECT ::oCbxTipoIvaGeneral
           :aItems:= { "IVA Incluido", "Sin IVA" }
           IF ::oSQLHistorico:IVA_PORCIENTO>0
              :nIndex:= 1
           ELSE
              :nIndex:= 3
           ENDIF
      END WITH
      WITH OBJECT ::oCbxTipoConsumo
            :aItems:= { "Consumo de Alimentos", ;
                        "Consumo Detallado", ;
                        "Detallado Sin IVA" }
            :aItemsBound := { "Consumo", "Detallado", "Cafe" }
            :nIndex:= 1
      END WITH
      WITH OBJECT ::oCbxTipoComprobante
           :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                       "(N)-Nómina", "(P)-Pago" }
           :aItemsBound:= { "I", "E", "T", "N", "P" }
           :Value:= ::oSQLHistorico:tipo_comprobante
      END WITH
      WITH OBJECT ::oCbxMetodoPago
         :aItems     := { "PUE Pago en una sola exhibición", ;
                          "PIP Pago inicial y parcialidades", ;
                          "PPD Pago en parcialidades o diferido"}
         :aItemsBound := { "PUE", "PIP", "PPD" }
         :Value:= ::oSQLHistorico:metodo_pago
      END WITH
      WITH OBJECT ::oCbxTipoImpuesto
           :aItems:= {"001 ISR", "002 IVA", "003 IEPS" }
           :aItemsBound:= {"001", "002", "003" }
           :Value:= ::oSQLHistorico:tipo_impuesto
      END WITH
      IF ::oSQLHistorico:USO_CFDI!=NIL .OR. !Empty(::oSQLHistorico:USO_CFDI)
         cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
                     "id_usocfdi='"+::oSQLHistorico:USO_CFDI+"'"
         ::oNE_UsoCFDI:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
      ENDIF
      IF ::oSQLHistorico:regimen_receptor!=NIL .OR. !Empty(::oSQLHistorico:regimen_receptor)
         cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                       "id_regimen='"+::oSQLHistorico:regimen_receptor+"'"
         ::oNE_RegimenReceptor:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
      ENDIF
      IF ::oBrwDetalle:nLen == 0
         ::oED_FolioVenta:lEnabled := .T.
         ::oBtnImportarVenta:lEnabled := .T.
      ENDIF

      ::oED_FechaFactura:Value:= ::oSQLHistorico:fecha_factura
      ::oBV_MenuLeft:lEnabled:= .t.
      ::nCapturaItem:= 0
      ::lAddItems:= .T.
      ::oBV_Head:lEnabled := .T.
      ::oED_FechaVenta:Value:= ::oSQLHistorico:fecha_venta
      ::oED_RFC:SetFocus(.T.)
   ELSE
      ::oGB_Aceptar:Cargo:= ""
      // ::oCbxCajas:lEnabled:= .F.
      ::oBtnImportarVenta:lEnabled:= .F.
      ::oBV_Head:lEnabled := .F.
      ::oBtnDelItem:lEnabled := .T.
      // ::oLB_StatusTimbrado:cText := "Factura Timbrada"
   ENDIF
   ::oFolderItemsCaptura:nIndex:= 0
   ::oFolderPage9:lEnabled:= .F.
   ::oFP_FoliosCuenta:lEnabled:= .F.
   IF ::oSQLHistorico:anticipo_concepto!="Manual"
      ::oFolderItemsCaptura:nIndex:= 1
      ::oFP_FoliosCuenta:lEnabled:= .T.
   ELSE
      ::oFolderItemsCaptura:nIndex:= 2
      ::oFolderPage9:lEnabled:= .T.
      WITH OBJECT ::oCbxTipoIvaPartida
           :aItems:= { "IVA Incluido", "Sin IVA" }
           :nIndex:= 1
      END WITH

   ENDIF
   IF ::oSQLHistorico:tipo_consumo=="Cafe"
   ENDIF
   ::oNE_NumeroDeFactura:Value:= ::oSQLHistorico:folio_factura
   ::oNE_FechaDeFactura:Value:= ::oSQLHistorico:fecha_factura
   ::oED_FechaVenta:Value:= ::oSQLHistorico:fecha_venta
   ::oED_IVA:Value:= ::oSQLHistorico:iva_porciento
   ::oBevel113:Cargo:= "EDITAR"
   ::oCbxTipoConsumo:lEnabled:= .F.
   ::oCbxCajas:lEnabled:= .F.

   WITH OBJECT ::oSQLDetalle
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                 "FROM facturas_detalle AS detalle " + ;
                 "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                 "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                 "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                 "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
   END WITH
   ::nCapturaItem:= ::oSQLDetalle:RecCount()
   ::CalculaTotal(.F.)

   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      ::oED_FormaDePago:SetFocus(.T.)
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaGlobal( oSender ) CLASS TFormHanasho
  LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aID_Cliente,cIniFile,cPeriocidad,aFormasPago,cFieldName
  LOCAL oSQLPublico

  ::oBevel47:nClrPane:= 0xD2E8DF
  ::oTimerCount:Stop()
  ::oChkFacturarPorLote:lEnabled:= .T.
  ::oChkFacturarPorLote:lChecked:= .F.
  Wait_On("Conectando..")
  ::oED_FechaFacturaGlobal:Value:= Date()
  IF ::oSQLEmpresas:tipo_factura == "OT"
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
          WITH OBJECT AppData:oDSOreGTouch:= TMariaDBDataSource():New()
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
          Wait_Off()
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
     IF ValType( AppData:oDSOreGTouch ) == "O"
        IF AppData:oDSOreGTouch:lConnected
           cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
                       "WHERE COLUMN_NAME='tipo_factura' AND "+;
                       "TABLE_NAME='mesas_historico' AND "+;
                       "TABLE_SCHEMA='"+AppData:oDSOreGTouch:cDataBase+"'"
           cFieldName:= AppData:oDSOreGTouch:QueryValue( cSQLQuery )
           IF cFieldName=NIL
              cSQLQuery:= "ALTER TABLE mesas_historico "+ ;
                          "ADD COLUMN tipo_factura VARCHAR(10) DEFAULT 'Cliente' COLLATE 'utf8_spanish_ci' "+;
                          "AFTER folio_factura"
               AppData:oDSOreGTouch:Execute( cSQLQuery )
           ENDIF
        ENDIF
     ENDIF
     ::oED_FechaFacturaGlobal:Value:= Date()
     ::oED_FechaNotasVenta:Value:= Date()
  ELSE
     IF ::oSQLEmpresas:tipo_factura == "OG"
        Wait_On("Conectando con el servidor de Advantage Data Server..", "Oregano CFDI")
        ChkConnection(Self)
        Wait_Off()
     ENDIF
  ENDIF
  Wait_Off()
  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage3:lEnabled:= .T.
  ::oTabCtrl:nIndex:= 3
  ::oFolderGlobal:nIndex:= 1
  IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
    ::oSQLHistorico:Cancel()
  ENDIF
  cIniFile:= FileSetExtension( Application:cFilename, ".ini" )
  WITH OBJECT TIni():New( cIniFile )
       cPeriocidad:= :GetEntry("FacturaGlobal","Periocidad")
       IF Empty(cPeriocidad)
          ::oCbxPeriocidad:nIndex:= 1
       ELSE
          ::oCbxPeriocidad:cText:= cPeriocidad
       ENDIF
  END WITH
  FOR nn:= 1 TO Len(::oCbxNumeroMes:aItems)
      IF Left(::oCbxNumeroMes:aItems[nn],2)==StrZero( Month(Date()),2)
         ::oCbxNumeroMes:nIndex:= nn
      ENDIF
  NEXT
  ::oNE_FolioFacturaGlobal:Value:= ::oSQLEmpresas:fol_facturas + 1
  ::oNE_TimeFacturaGlobal:cTime:= Time()
  ::oED_FechaNVFinal:Value:= CToD("  /  /    ")

  ::oSQLHistorico:AddNew()

   cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
   aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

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
   ::lAuth:= .F.
   ::oRM_Ventas:lEnabled:= .T.
   ::oNE_FolioFacturaGlobal:Cargo:= "Add"
   ::oChkFacturarPorLote:lEnabled:= .T.
   ::oChkFacturarPorLote:lChecked:= .F.
   ::oED_RfcClienteGlobal:Value:= "XAXX010101000"
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
   ::oFP_Credito:Hide()
   ::oFP_Debito:Hide()
   ::oFP_Cash:Hide()
   ::oFP_Transfer:Hide()
   ::oED_NumeroAnio:Value:= Year( ::oED_FechaFacturaGlobal:Value )
   ::oCbxDetalleFolios:nIndex:= 2
   ::oCbxIVAGlobal:nIndex:= 1
   ::oCbxPeriocidad:SetFocus(.T.)
   ::oCbxIVAGlobal:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD FacturaGlobalAutho(cConSin) CLASS TFormHanasho
  LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aID_Cliente,cIniFile,cPeriocidad,aFormasPago,cFieldName
  LOCAL oSQLPublico

  ::oBevel47:nClrPane:= 0xD2E8DF
  ::oTimerCount:Stop()
  ::oChkFacturarPorLote:lEnabled:= .T.
  ::oChkFacturarPorLote:lChecked:= .F.
  Wait_On("Conectando..")
  ::oED_FechaFacturaGlobal:Value:= Date()
  IF ::oSQLEmpresas:tipo_factura == "OT"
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
          WITH OBJECT AppData:oDSOreGTouch:= TMariaDBDataSource():New()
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
          Wait_Off()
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
     IF ValType( AppData:oDSOreGTouch ) == "O"
        IF AppData:oDSOreGTouch:lConnected
           cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
                       "WHERE COLUMN_NAME='tipo_factura' AND "+;
                       "TABLE_NAME='mesas_historico' AND "+;
                       "TABLE_SCHEMA='"+AppData:oDSOreGTouch:cDataBase+"'"
           cFieldName:= AppData:oDSOreGTouch:QueryValue( cSQLQuery )
           IF cFieldName=NIL
              cSQLQuery:= "ALTER TABLE mesas_historico "+ ;
                          "ADD COLUMN tipo_factura VARCHAR(10) DEFAULT 'Cliente' COLLATE 'utf8_spanish_ci' "+;
                          "AFTER folio_factura"
               AppData:oDSOreGTouch:Execute( cSQLQuery )
           ENDIF
        ENDIF
     ENDIF
     ::oED_FechaFacturaGlobal:Value:= Date()
     ::oED_FechaNotasVenta:Value:= Date()
     IF cConSin!="KILOS"
        cSQLQuery:= "SELECT * FROM facturas_historico WHERE rfc_cliente='XAXX010101000' "+;
                    "ORDER BY fecha_factura DESC LIMIT 1"
        oSQLPublico:= AppData:oMySQLMain:Query( cSQLQuery )
        oSQLPublico:nCursorLocation:= adUseClient
        oSQLPublico:nCursorType:= adOpenDynamic
        oSQLPublico:nLockType:= adLockOptimistic
        oSQLPublico:oPen()
        IF oSQLPublico:RecCount() > 0
           IF oSQLPublico:fecha_factura!=Date()
              IF oSQLPublico:fecha_factura < Date()
                 ::oED_FechaFacturaGlobal:Value:= oSQLPublico:fecha_factura + 1
                 ::oED_FechaNotasVenta:Value:= oSQLPublico:fecha_factura + 1
              ENDIF
           ENDIF
        ENDIF
        oSQLPublico:End()
        oSQLPublico:= NIL
     ENDIF
  ENDIF
  Wait_Off()
  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage3:lEnabled:= .T.
  ::oTabCtrl:nIndex:= 3
  ::oFolderGlobal:nIndex:= 1
  IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
    ::oSQLHistorico:Cancel()
  ENDIF
  cIniFile:= FileSetExtension( Application:cFilename, ".ini" )
  WITH OBJECT TIni():New( cIniFile )
       cPeriocidad:= :GetEntry("FacturaGlobal","Periocidad")
       IF Empty(cPeriocidad)
          ::oCbxPeriocidad:nIndex:= 1
       ELSE
          ::oCbxPeriocidad:cText:= cPeriocidad
       ENDIF
  END WITH
  FOR nn:= 1 TO Len(::oCbxNumeroMes:aItems)
      IF Left(::oCbxNumeroMes:aItems[nn],2)==StrZero( Month(Date()),2)
         ::oCbxNumeroMes:nIndex:= nn
      ENDIF
  NEXT
  ::oNE_FolioFacturaGlobal:Value:= ::oSQLEmpresas:fol_facturas + 1
  ::oNE_TimeFacturaGlobal:cTime:= Time()
  ::oED_FechaNVFinal:Value:= CToD("  /  /    ")

  ::oSQLHistorico:AddNew()

   cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
   aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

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
   ::lAuth:= .T.
   IF cConSin=="CON"
      ::oCbxIVAGlobal:nIndex:= 2
   ELSE
      ::oCbxIVAGlobal:nIndex:= 1
   ENDIF
   ::oRM_Ventas:lEnabled:= .T.
   ::oNE_FolioFacturaGlobal:Cargo:= "Add"
   ::oChkFacturarPorLote:lEnabled:= .T.
   ::oChkFacturarPorLote:lChecked:= .F.
   ::oED_RfcClienteGlobal:Value:= "XAXX010101000"
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
   ::oFP_Credito:Hide()
   ::oFP_Debito:Hide()
   ::oFP_Cash:Hide()
   ::oFP_Transfer:Hide()
   ::oED_NumeroAnio:Value:= Year( ::oED_FechaFacturaGlobal:Value )
   ::oCbxDetalleFolios:nIndex:= 2
   ::oCbxPeriocidad:SetFocus(.T.)
   ::oCbxIVAGlobal:SetFocus(.T.)
   ::oED_FechaNotasVenta:lFocused:= .F.
   ::oCbxIVAGlobal:PostMsg( WM_KEYDOWN, VK_RETURN, 0 )

   IF cConSin=="KILOS"
      ::oBtnJalarKileado:Click()
   ELSE
      ::oBtnOkFacturaGlobal:Click()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditFacturaGlobal( oSender ) CLASS TFormHanasho
  LOCAL nn,cSQLQuery,cMES_ANIO,cDirXML,cFileVentas,cFilePropinas,nErrorCode,aFormasPago,cFieldName

  ::oTimerCount:Stop()
  Wait_On("Conectando..")
  IF ::oSQLEmpresas:tipo_factura == "OT"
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
          WITH OBJECT AppData:oDSOreGTouch:= TMariaDBDataSource():New()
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
          Wait_Off()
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
     IF ValType( AppData:oDSOreGTouch ) == "O"
        IF AppData:oDSOreGTouch:lConnected
           cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
                       "WHERE COLUMN_NAME='tipo_factura' AND "+;
                       "TABLE_NAME='mesas_historico' AND "+;
                       "TABLE_SCHEMA='"+AppData:oDSOreGTouch:cDataBase+"'"
           cFieldName:= AppData:oDSOreGTouch:QueryValue( cSQLQuery )
           IF cFieldName=NIL
              cSQLQuery:= "ALTER TABLE mesas_historico "+ ;
                          "ADD COLUMN tipo_factura VARCHAR(10) DEFAULT 'Cliente' COLLATE 'utf8_spanish_ci' "+;
                          "AFTER folio_factura"
               AppData:oDSOreGTouch:Execute( cSQLQuery )
           ENDIF
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLEmpresas:tipo_factura == "OG"
        Wait_On("Conectando con el servidor de Advantage Data Server..", "Oregano CFDI")
        ChkConnection(Self)
        Wait_Off()
     ENDIF
  ENDIF
   Wait_Off()
   ::oTabCtrl:nIndex:= 3
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .T.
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
   // ::oSQLHistorico:Edit()
   WITH OBJECT ::oCbxTipoDoctoGlobal
        :aItems:= { "(I)-Ingreso" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxMetodoPagoGlobal
        :aItems:= { "PUE Pago en una sola exhibición" }
        :nIndex:= 1
   END WITH                     // rktwkdsaypduuqdu  cafeselectocardenas
                                 // yrfmeqtcmycjwlhl EL CAYUCO
                                 // kmcaaqbjniwksnne EL MESON
   WITH OBJECT ::oCbxTipoIvaGlobal
        :aItems:= { "002 IVA" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxUsoCfdiGlobal
        :aItems:= { "S01 Sin efectos fiscales" }
        :nIndex:= 1
   END WITH
   cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
   aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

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
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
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
   IF ::oSQLEmpresas:path_filexml!=NIL
      IF HB_DirExists( AllTrim(::oSQLEmpresas:path_filexml) )
         cDirXML:= AllTrim(::oSQLEmpresas:path_filexml)
      ELSE
         cDirXML:= SetGetDirXML( cMES_ANIO )
      ENDIF
   ELSE
      cDirXML:= SetGetDirXML( cMES_ANIO )
   ENDIF
   cFileVentas:= cDirXML + "\" + ;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".VTA"

   cFilePropinas:= cDirXML + "\" + ;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PRO"

   ::oBrwNotasDeVenta:aArrayData:= {}
   ::oBrwPropinas:aArrayData:= {}
   IF ::oSQLEmpresas:tipo_factura == "OG"
      IF Hb_FileExists(cFileVentas)
         ::oBrwNotasDeVenta:aArrayData:= ft_RestArr( cFileVentas, /* @ */ nErrorCode )
      ENDIF
   ENDIF
   IF Hb_FileExists(cFilePropinas)
      ::oBrwPropinas:aArrayData:= ft_RestArr( cFilePropinas, /* @ */ nErrorCode )
   ENDIF
   ::oRM_Ventas:nIndex:= 0

   ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCredito:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aDebito:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCash:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aTransfer:= AClone( ::oBrwNotasDeVenta:aArrayData )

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
   ::oED_NumeroAnio:Value:= ::oSQLHistorico:numero_anio
   ::oCbxPeriocidad:nIndex:= 1

   IF ::oSQLHistorico:IVA>0
      ::oCbxIVAGlobal:nIndex:= 2
   ELSE
      ::oCbxIVAGlobal:nIndex:= 1
   ENDIF
   IF ::oSQLDetalleMain:RecCount()<=1
      ::oCbxDetalleFolios:nIndex:= 2
   ELSE
      ::oCbxDetalleFolios:nIndex:= 2
   ENDIF
   ::oNE_FolioFacturaGlobal:Cargo:= "Edit"
   ::oCbxDetalleFolios:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormHanasho
  LOCAL nn,cSQLQuery,oSQLDoctosR,aID_Cliente,aFormasPago

  IF nDesdeMenu == NIL
     nDesdeMenu:= 555
  ENDIF
  Wait_On("Conectando..")
  ::oTimerCount:Stop()

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
  aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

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

   Wait_Off()
   ::oTabCtrl:nIndex:= 3
   ::oFolderPage2:lEnabled:= .F.
   IF ::oSQLPagos:lOnAppend() .OR. ::oSQLPagos:lOnEdit()
     ::oSQLPagos:Cancel()
   ENDIF
   ::oNE_FolioFacturaPagos:Value:= ::oSQLEmpresas:fol_facturas + 1
   ::oED_FechaCfdiPagos:Value:= Date()
   ::oNE_HoraFacturaPagos:Value:= Time()

   ::oSQLPagos:AddNew()

   WITH OBJECT ::oCbxFormaPago_Pagos
        :aItems:= ArrayCol( aFormasPago, 2 )
        :aItemsBound := ArrayCol( aFormasPago, 1 )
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
   //::oED_UsoCFDIPagos:OnExit()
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
METHOD ModFiltraFacturas( oSender ) CLASS TFormHanasho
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
      Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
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
      // ::oSQLHistorico:Refresh()
      ::oSQLHistorico:GoBottom(.T.)
      ::oDBBrowse2:Refresh()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormHanasho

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
      ::oFolderPage2:lEnabled:= .F.
      ::oFolderPage3:lEnabled:= .F.
   ELSEIF nIndex==3
   ENDIF
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormHanasho

   ::Close()
   IF AppData:oAdsDSMain!=NIL
      IF ValType(AppData:oAdsDSMain)='O'
         AppData:oAdsDSMain:lConnected:= .F.
         AppData:oAdsDSMain:= NIL
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormHanasho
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
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormHanasho

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormHanasho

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
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormHanasho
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
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormHanasho
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, oSQLCliente,nPorCienISR,cImporte,cEntero,cDecimal
   LOCAL cSubTotal,cSubTotalIVA,xFolioFactura

   DEFAULT lGrabarTotales TO .F.

   ::oSQLDetalle:Refresh()
   nRecNo := ::oSQLDetalle:RecNo()

   ::oNE_Sumatoria:Value   := 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_TotalGeneral:Value := 0
   ::oNE_ImporteISR:Value:= 0
   ::oNE_TotalGeneral:Value:= 0
   ::oNE_SubTotal:Value:= 0
   nIva := 0
   nPorCienISR:= 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE !:Eof()
         IF :iva_importe > 0
            // OJO CON EL ISR
            IF ::oSQLDetalle:isr_retenido > 0
               ::oNE_Sumatoria:Value += ::oSQLDetalle:precio
            ELSE
               ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal_coniva
            ENDIF
            ::oNE_ImporteIVA:Value += ::oSQLDetalle:iva_importe
            nIva := :iva_importe
         ELSE
            nIva := 0
            ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal
            ::oNE_ImporteIVA:Value:= 0

         ENDIF
         IF :isr_retenido>0
            ::oNE_ImporteISR:Value:= :isr_retenido
         ENDIF
         IF :retener_isr > 0
            nPorCienISR:= :retener_isr
         ENDIF
         cImporte:= AllTrim(Str(::oSQLDetalle:total))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oNE_TotalGeneral:Value+= ::oSQLDetalle:total
         :Skip()
      ENDDO
   END WITH
   ::oNE_SubTotal:Value:= ::oNE_Sumatoria:Value + ::oNE_ImporteIVA:Value
   ::oSQLDetalle:GoTo( nRecNo )
   IF lGrabarTotales
      IF ::oSQLClientes:lOnEdit() .OR. ::oSQLClientes:lOnAppend()
         ::oSQLClientes:Cancel()
      ENDIF
      IF !::lAddChg .AND. ::lEditarFactura
         ::oSQLHistorico:Update()
      ELSE
         IF ::oSQLHistorico:lOnAppend() .OR.::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Cancel()
         ENDIF
      ENDIF
      xFolioFactura:= IF( ValType(::oNE_NumeroDeFactura:Value)=="N", ;
                          AllTrim(Str(::oNE_NumeroDeFactura:Value)), ;
                          AllTrim(::oNE_NumeroDeFactura:Value))
      TEXT INTO cSQLQuery
         UPDATE facturas_historico SET
                sumatoria=?, iva=?, total=?, descuentos=?, isr_retenido=?, retener_isr=?
                WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
      ENDTEXT
      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                              AllTrim(Str(::oNE_Sumatoria:Value)), ;
                              AllTrim(Str(::oNE_ImporteIVA:Value)), ;
                              AllTrim(Str(::oNE_TotalGeneral:Value)), ;
                              '0', ;
                              AllTrim(Str(::oNE_ImporteISR:Value)), ;
                              AllTrim(Str(nPorCienISR)),;
                              xFolioFactura, ;
                              DToS(::oNE_FechaDeFactura:Value), ;
                              AppData:cIDCompany )
      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oSQLHistorico:RefreshCurrent()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD Timbrar_XML( oSender ) CLASS TFormHanasho
RETURN NIL

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormHanasho
  LOCAL cDirXML,cFileXML,cCommand,cMes_Anio

  cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

  cDirXML := SetGetDirXML( cMes_Anio )

  cFileXML := cDirXML + "\" + AllTrim( ::oSQLEmpresas:NIF ) + AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

  IF !File( cFileXML )
     MsgStop( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
              cFileXML + CRLF + " GENERE el PDF! y INTENTE de nuevo" )
     RETURN .F.
  ENDIF

  wapi_ShellExecute(::Handle, "open", "XmlViewer.exe", ;
                    cFileXML,Application:cDirectory + "MindFusion XML Viewer", SW_SHOWNORMAL)


RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormHanasho
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explorer", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormHanasho
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   IF ::oSQLEmpresas:path_filexml!=NIL
      IF HB_DirExists( AllTrim(::oSQLEmpresas:path_filexml) )
         cDirXML:= AllTrim(::oSQLEmpresas:path_filexml)
      ELSE
         cDirXML:= SetGetDirXML( cMes_Anio )
      ENDIF
   ELSE
      cDirXML:= SetGetDirXML( cMES_ANIO )
   ENDIF
   ShellExecute(, "explorer", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD Enviar_XML_PDF( oSender ) CLASS TFormHanasho

   ::ShowPopupMenu( ::oPM_EnviarCorreo, ;
                    ::oFlatBtn6:nLeft, ::oFlatBtn6:nTop + ::oFlatBtn6:nHeight + 35 )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormHanasho
   LOCAL cMes_Anio,cDirXML,cFileXML,cDirPDF,cFilePDF,nCorreo,aCorreos,nCuantos,nRecNo
   LOCAL lEnviado,cCorreos,oClientes,cSQLQuery,cBodyEmail,xValor,cCorreoSeleccionado
   LOCAL cCorreoEnviado,Handle,cXMLBody

   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      MsgStop("ES NECESARIO TIMBRAR LA FACTURA ANTES DE ENVIAR POR CORREO..","OreganoGourmet,")
      RETURN .F.
   ENDIF

   // EnviarCorreo( Self )

   nCuantos := 0
   IF ::oDBBrowse2:nLen > 0
      nRecNo:= ::oSQLHistorico:Recno()
      cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
                   StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

      cDirXML:= SetGetDirXML( cMes_Anio )
      cDirPDF:= SetGetDirPDF( cMes_Anio )

      cFilePDF := cDirPDF + "\" + ;
         AllTrim( ::oSQLEmpresas:NIF ) + ;
         AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"

      cFileXML:= cDirXML + "\" +;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
      IF !File( cFilePDF )
         ::Generar_PDF(55,.F.)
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
      :cImgEmpresa:= AllTrim(::oSQLEmpresas:logo_cloud)
      :cNOM_Cliente:= ::oSQLHistorico:NOM_CLIENTE
      :cFolioFactura:= AllTrim( ::oSQLHistorico:FOLIO_FACTURA )
      :oED_FromName:Value:= ::oSQLEmpresas:NOMBRE_COMERCIAL
      :cTEL_Empresa:= ::oSQLEmpresas:telefono1
      :dFAC_FechaHora:= DateString(::oSQLHistorico:fecha_factura, .t. )
      :oSMTP_Server:value:= ::oSQLEmpresas:SMTP_SERVER
      :oSMTP_Port:value:= ::oSQLEmpresas:SMTP_PORT
      :oSMTP_UserName:value:= ::oSQLEmpresas:SMTP_USER
      :oSMTP_Password:value:= ::oSQLEmpresas:SMTP_PASSWORD
      :oRM_Auntenticar:nIndex:= ::oSQLEmpresas:SMTP_AUNTENTICAR
      :oRM_SSL:nIndex:= ::oSQLEmpresas:SMTP_SSL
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
      // :oMEMO_Body:Value := StrTran( cBodyEmail, "#FOLIO_FACTURA#", ::oSQLHistorico:FOLIO_FACTURA )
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
METHOD SendWhatsApp( oSender ) CLASS TFormHanasho

   SendToWhatsApp( "529612998716", "Hola gabo desde facturación",, Self )

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormHanasho

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD ReCalcularIVA( oSender ) CLASS TFormHanasho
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
METHOD GB_CancelarClick( oSender ) CLASS TFormHanasho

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
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormHanasho

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormHanasho

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormHanasho
   LOCAL cSQLQuery,oSQLCliente,cID_Caja,nCuenta,cFechaVenta,oSQLPagos,nRecno
   LOCAL lEsUnaMesa,cFolios,aFolios,oSQLDetalle,nIVA,nPorCienISR,cValor
   LOCAL cNumeroMes,cPeriocidad,cNumeroAnio,cTipoCFDI

   IF ::oBrwDetalle:nLen = 0
      MsgStop( "NO HAY DETALLE DE CONCEPTO y/o PRODUCTOS" )
      Wait_Off()
      RETURN .F.
   ENDIF
   Wait_On("Grabando factura en la base de datos..")
   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
               "id_formaspago='"+::oED_FormaDePago:value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)

   IF cValor==NIL .OR. Empty(cValor)
      Wait_Off()
      MsgStop("La forma de pago es un valor invalido" )
      ::oED_FormaDePago:SetFocus(.T.)
      RETURN .F.
   ENDIF

   cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
               "id_regimen='"+::oED_Regimen:Value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF cValor==NIL
      Wait_Off()
      MsgStop("Regimen fiscal del receptor es un valor invalido", "Oregano Software")
      ::oED_Regimen:SetFocus(.T.)
      RETURN .F.
   ENDIF

   cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
               "id_usocfdi='"+::oED_UsoCFDI:Value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF cValor==NIL
      Wait_Off()
      MsgStop("Uso del CFDI es un valor invalido", "Oregano Software")
      ::oED_UsoCFDI:SetFocus(.T.)
      Wait_Off()
      RETURN .F.
   ENDIF

   cSQLQuery:= "SELECT detalle.*,items.nombre_item " + ;
              "FROM facturas_detalle AS detalle " + ;
              "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
              "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
              "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
              "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' ORDER BY id_empresa,folio_factura"

   oSQLDetalle:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLDetalle:nCursorLocation:= adUseClient
   oSQLDetalle:nCursorType:= adOpenDynamic
   oSQLDetalle:nLockType:= adLockOptimistic
   oSQLDetalle:OPen()
   DO WHILE !oSQLDetalle:Eof()
      // nSubTotal:= ( ::oSQLDetalle:precio_iva * ::oSQLDetalle:cantidad )
      IF oSQLDetalle:iva_importe > 0
         nIVA := oSQLDetalle:iva_importe
      ELSE
         nIVA := 0
      ENDIF
      IF ::oCbxTipoConsumo:Value == "Cafe"
         ::oNE_Sumatoria:Value += oSQLDetalle:precio_iva
         ::oNE_ImporteIVA:Value:= 0
      ELSE
         ::oNE_Sumatoria:Value  += oSQLDetalle:precio_iva
         ::oNE_ImporteIVA:Value += oSQLDetalle:iva_importe
      ENDIF
      IF oSQLDetalle:isr_retenido>0
         ::oNE_ImporteISR:Value:= oSQLDetalle:isr_retenido
      ENDIF
      IF oSQLDetalle:retener_isr > 0
         nPorCienISR:= oSQLDetalle:retener_isr
      ENDIF
      ::oNE_TotalGeneral:Value+= oSQLDetalle:total
      oSQLDetalle:Skip()
   ENDDO
   oSQLDetalle:=NIL
   IF ::oNE_Sumatoria:Value== 0 .OR. ::oNE_TotalGeneral:Value==0
      Wait_Off()
      MsgBoxOG( "Factura incorrecta!","LOS CONCEPTOS ESTAN CEROS, VERIFIQUE POR FAVOR!" )
      WITH OBJECT ::oSQLDetalle
         :GoTop()
         DO WHILE !:Eof()
            :Delete()
            :Skip()
         ENDDO
      END WITH
      RETURN NIL
   ENDIF
   IF ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Update()
      nRecno:= ::oSQLHistorico:Recno()
      ::oSQLHistorico:Refresh()
      ::oSQLHistorico:GoTo(nRecno)
   ENDIF
   ::oNE_FechaDeFactura:Value:= ::oSQLHistorico:fecha_factura
   ::oNE_NumeroDeFactura:Value:= ::oSQLHistorico:folio_factura
   WITH OBJECT ::oSQLDetalle
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                 "FROM facturas_detalle AS detalle " + ;
                 "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                 "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                 "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' AND " + ;
                 "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
   END WITH

   ::CalculaTotal(.T.)

   IF ::oSQLEmpresas:tipo_factura == "OG"
   ELSE
      IF oSender:cargo == "AddRecord"
            IF ::oCbxTipoConsumo:nIndex==1 // Consumo de Alimentos
               IF ::oSQLDetalle:RecCount()>1
                  ::GrabarTotalVariasCuentas()
               ELSE
                  ::GrabarTotalUnaCuenta()
               ENDIF
               cNumeroMes := ""
               cPeriocidad:= ""
               cNumeroAnio:= "0"
               cTipoCFDI:= "Normal"

               IF ::oED_RFC:Value=="XAXX010101000"
                  cNumeroMes:= AllTrim(Str(::oED_NumeroMes:Value))
                  cPeriocidad:= ::oED_Periocidad:Value
                  IF ::oED_YearGenerico:Value==0
                     ::oED_YearGenerico:Value:= Year( Date() )
                  ENDIF
                  cNumeroAnio:= AllTrim(Str(::oED_YearGenerico:Value))
                  cTipoCFDI:= "Global"
               ENDIF
               IF ValType( ::oSQLMesas ) == "O"
                  IF !Empty(::oSQLMesas:cSelect)
                     cSQLQuery:= "UPDATE facturas_historico SET "+;
                                 "total_venta='"+ AllTrim(Str(::oSQLMesas:subtotal))+"',"+;
                                 "propina_venta='"+ AllTrim(Str(::oSQLMesas:propina_tarjeta))+"',"+;
                                 "fecha_venta='"+ DTOS(::oSQLMesas:fecha_venta)+"',"+;
                                 "folio_venta='"+ AllTrim(str(::oSQLMesas:folio_venta))+"',"+;
                                 "habitacion='" + AllTrim(Str(::oSQLMesas:id_unique))+"',"+;
                                 "clave_caja='" + AllTrim(::oSQLMesas:id_caja)+"', "+;
                                 "numero_mes='" + cNumeroMes  + "', "+;
                                 "numero_anio='"+ cNumeroAnio + "', "+;
                                 "periocidad='" + cPeriocidad + "', "+;
                                 "tipo_cfdi='"  + cTipoCFDI + "', "+;
                                 "tipo_factura='Clientes' "+;
                                 "WHERE "+;
                                 "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                                 "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                                 "id_empresa='"+::oSQLHistorico:id_empresa+"'"

                     AppData:oMySQLMain:Execute( cSQLQuery )
                  ENDIF
               ENDIF
               IF ValType( ::oSQLMesas ) == "O"
                  IF !Empty(::oSQLMesas:cSelect)
                     IF ::oSQLMesas:RecCount()>0
                        ::oSQLMesas:Edit()
                        ::oSQLMesas:folio_factura:= ::oSQLHistorico:folio_factura
                        ::oSQLMesas:tipo_factura:= "Cliente"
                        IF ::oFolderItemsCaptura:nIndex==1
                           IF ::oSQLMesas:tot_facturado < ::oSQLMesas:tot_venta
                              ::oSQLMesas:tot_facturado:= ::oSQLMesas:tot_facturado + ::oED_TotalVentaOG:Value
                           ELSE
                              ::oSQLMesas:tot_facturado:= ::oED_TotalVentaOG:Value
                           ENDIF
                        ELSEIF ::oFolderItemsCaptura:nIndex==2
                           IF ::oSQLMesas:tot_facturado < ::oSQLMesas:tot_venta
                              ::oSQLMesas:tot_facturado:= ::oSQLMesas:tot_facturado + ::oED_TotalBillete:Value
                           ELSE
                              ::oSQLMesas:tot_facturado:= ::oED_TotalBillete:Value
                           ENDIF
                        ENDIF
                        ::oSQLMesas:UpDate()
                        ::oSQLMesas:Refresh()
                     ENDIF
                  ENDIF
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
                               ::oSQLMesas:propina_facturada:= ::oSQLHistorico:propina_facturada
                               ::oSQLMesas:comision_facturada:= ::oSQLHistorico:comision_facturada
                               ::oSQLMesas:tipo_factura:= "Cliente"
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
         // ENDIF
         IF ::oMemDSPagos!=NIL
            IF ValType(::oMemDSPagos)=="O"
               ::oMemDSPagos:GoTop()
               DO WHILE !::oMemDSPagos:EoF()
                  IF ::oMemDSPagos:nombre_mesero=="*FACTURAR*"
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
                           oSQLPagos:tot_facturado:= oSQLPagos:tot_facturado + ::oMemDSPagos:tot_facturado
                           oSQLPagos:UpDate()
                        ENDIF
                     ENDIF
                  ENDIF
                  ::oMemDSPagos:Skip()
               ENDDO
            ENDIF
         ENDIF
      ELSEIF oSender:cargo == "EditRecord"
         IF ::oED_IVA:Cargo=="Manual" .OR. ::oSQLHistorico:anticipo_concepto=="Manual"
            ::CalculaTotal( .T. )
         ELSE
             IF ::oSQLHistorico:UUID==NIL .OR. Empty(::oSQLHistorico:UUID)
                IF ::oSQLClientes:RecCount()>0
                   IF ::oED_RFC:Cargo!=NIL .AND. !Empty(::oED_RFC:Cargo)
                      IF ::oED_RFC:Cargo!=::oED_RFC:Value
                         cSQLQuery:= "UPDATE facturas_historico SET "+;
                                     "id_cliente='"    + ::oSQLClientes:id_cliente      + "'," +;
                                     "rfc_cliente='"   + ::oSQLClientes:nif             + "'," +;
                                     "nom_cliente='"   + ::oSQLClientes:nombre_cliente  + "',"+;
                                     "dom_cliente='"   + IF(::oSQLClientes:domicilio!=NIL,AllTrim(::oSQLClientes:domicilio),"..")  + "',"+;
                                     "col_cliente='"   + IF(::oSQLClientes:colonia!=NIL,::oSQLClientes:colonia,"..")               + "',"+;
                                     "codpos_cliente='"+ IF(::oSQLClientes:cod_postal!=NIL,::oSQLClientes:cod_postal,"..")         + "',"+;
                                     "loc_cliente='"   + IF(::oSQLClientes:localidad!=NIL,::oSQLClientes:localidad,"..")           + "',"+;
                                     "mun_cliente='"   + IF(::oSQLClientes:municipio!=NIL,AllTrim(::oSQLClientes:municipio),"..")  + "',"+;
                                     "edo_cliente='"   + IF(::oSQLClientes:estado!=NIL,::oSQLClientes:estado,"..")                 + "',"+;
                                     "pais_cliente='"  + IF(::oSQLClientes:pais!=NIL,::oSQLClientes:pais,"..")+"' WHERE "+;
                                     "folio_factura='"    + ::oSQLHistorico:folio_factura +"' AND "+;
                                     "fecha_factura='"       + DToS(::oSQLHistorico:fecha_factura) +"' AND "+;
                                     "estatus='P'"
                         AppData:oMySQLMain:Execute(cSQLQuery)
                         ::oSQLHistorico:Refresh()
                         ::oSQLClientes:Close()
                      ENDIF
                   ENDIF
                ENDIF
             ENDIF
         ENDIF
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
   Wait_Off()
   ::oDBBrowse2:SetFocus(.T.)
   ::oDBBrowse2:GoRight()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarTotalVariasCuentas( oSender ) CLASS TFormHanasho
RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarTotalUnaCuenta( oSender ) CLASS TFormHanasho
RETURN NIL

//------------------------------------------------------------------------------
METHOD ImportarTotalOGTouch( oSender ) CLASS TFormHanasho
   LOCAL cSQLQuery,oSQLClaves,lRefacturar,cPassword,cKeyWord,nReglon
   LOCAL oSQLPagos,lPedirFormaPago,nFacturar,nSaldoIndex,nTotFacturado,nTotVenta
   LOCAL lFacturaSaldo,oSQLEmitidas,nLenFields,nPosField,nField,cNameField
   LOCAL lAutorizar,cConcepto,nPropina,nComision,aTotales,cValor,cFormaDePago

   Wait_On("Busncado nota de venta.. por favor espere")
   cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
               "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "' AND "+ ;
               "folio_venta='" + AllTrim( Str(::oED_FolioVenta:Value) ) + "' AND " + ;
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
   IF ::oSQLMesas:RecCount()== 0
      Wait_Off()
      MsgStop( "El folio de venta ..<NO EXISTE>.." + CRLF + ;
               "Si está seguro de teclear bien el folio.. entonces la venta se encuentra"+CRLF+;
               "**CANCELADA** ya sea directamente o por un traspaso entre mesas", "Oregano-Software")
      RETURN .F.
   ENDIF
   IF ::oSQLMesas:STA_VENTA!= "COBRADA" .AND. ::oSQLMesas:STA_VENTA!= "EFECTIVO"
      Wait_Off()
      MsgAlert("LA CUENTA NO HA SIDO COBRADA, ES NECESARIO PRIMERO CERRAR LA CUENTA","CFDI 4.0")
      RETURN .F.
   ENDIF
   nTotFacturado:= ::oSQLMesas:TOT_FACTURADO
   nTotVenta:= ::oSQLMesas:TOT_VENTA
   IF ::oSQLMesas:TOT_FACTURADO == ::oSQLMesas:TOT_VENTA
      Wait_Off()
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
                        IF oSQLClaves:tipo_usuario == "Supervisor" .OR. ;
                           oSQLClaves:tipo_usuario == "Administrador" .OR. ;
                           oSQLClaves:tipo_usuario == "Jefe Piso"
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
               Wait_Off()
               RETURN .F.
            ENDIF
            ::oED_TotalVentaOG:Refresh()
            ::oED_FolioVenta:Cargo:= ::oED_TotalVentaOG:Value
            Wait_Off()
            RETURN .T.
         ELSE
            IF ! ::SeguirFacturandoSaldo(@nFacturar)
               ::oED_RFC:SetFocus(.T.)
               Wait_Off()
               RETURN .F.
            ELSE
               ::oED_FolioVenta:Cargo:= ::oED_TotalVentaOG:Value
               Wait_Off()
               RETURN .T.
            ENDIF
         ENDIF
         nPropina:= 0
         ::oED_TotalVentaOG:Value:= nFacturar
         ::oED_TotalVentaOG:Refresh()
         ::oED_FolioVenta:Cargo:= nFacturar
         Wait_Off()
         RETURN .T.
      ELSE
         lRefacturar:= .T.
      ENDIF
   ENDIF
   ::oED_TotalFacturado:Value:= ::oSQLMesas:TOT_FACTURADO
   ::oED_TotalVentaOG:Value:= ::oSQLMesas:TOT_VENTA - ::oSQLMesas:TOT_FACTURADO
   ::oED_TotalVentaOG:Cargo:= ::oSQLMesas:TOT_VENTA
   ::oED_TotalVentaOG:Refresh()
   ::oED_FolioVenta:Cargo:= ::oSQLMesas:TOT_VENTA - ::oSQLMesas:TOT_FACTURADO
   IF ::oSQLEmpresas:facturar_propinas=="SI"
      ::oED_PropinaDeTarjeta:lEnabled:= .T.
      ::oED_PropinaDeTarjeta:Value:= ::oSQLMesas:propina_tarjeta
   ELSE
      ::oED_PropinaDeTarjeta:Value:= 0
      ::oED_PropinaDeTarjeta:lEnabled:= .F.
   ENDIF
   IF ::oSQLEmpresas:facturar_comision=="SI"
      ::oED_ComisionTarjeta:lEnabled:= .T.
      ::oED_ComisionTarjeta:Value:= ::oSQLMesas:tot_comision
   ELSE
      ::oED_ComisionTarjeta:Value:= 0
      ::oED_ComisionTarjeta:lEnabled:= .F.
   ENDIF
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
      aTotales:= { 0, 0, 0, 0 }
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
      Wait_Off()
      WITH OBJECT TFormPagosMixto():New(Self)
           ::oMemDSPagos:GoTop()
           DO WHILE ! ::oMemDSPagos:EOF()
              AAdd( :oBrwPagosTiques:aArrayData, ;
                    { ::oMemDSPagos:id_mesa,;                     // 1
                      ::oMemDSPagos:folio_venta, ;                // 2
                      ::oMemDSPagos:tot_efectivo, ;
                      ::oMemDSPagos:tot_tarjetas, ;
                      ::oMemDSPagos:tot_transfer, ;
                      0, ;
                      "N", ;
                      IF( !Empty(::oMemDSPagos:tipo_tarjeta),;
                           ::oMemDSPagos:tipo_tarjeta, ;
                           ::oMemDSPagos:forma_pago), ;           // 8
                           ::oMemDSPagos:tot_facturado, ;
                           ::oMemDSPagos:id_pago } )
              ::oMemDSPagos:Skip()
           ENDDO
           :ShowModal()
           IF :nModalResult==mrOK
              FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
                  IF :oBrwPagosTiques:aArrayData[nReglon,7]=="S"
                     IF :oBrwPagosTiques:aArrayData[nReglon,3] > 0 // EFECTIVO
                        cFormaDePago:= "01"
                        ::oED_PropinaDeTarjeta:Value:= 0
                        ::oED_ComisionTarjeta:Value:= 0
                        ::oED_PropinaDeTarjeta:lEnabled:= .F.
                        ::oED_ComisionTarjeta:lEnabled:= .F.
                     ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4] > 0 // TARJETAS
                        IF :oBrwPagosTiques:aArrayData[nReglon,8]=="Debito"
                           cFormaDePago:= "28"
                        ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                           cFormaDePago:= "04"
                        ENDIF
                     ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5] > 0 // TRANSFERENCIAS
                        cFormaDePago:= "03"
                     ELSE
                        MsgStop( "NO SE PUDO REGISTRAR LA FORMA DE PAGO.. VUELVA A TECLEAR EL FOLIO DE VENTA..", "Oregano CFDI")
                        RETURN .F.
                     ENDIF
                     ::oED_FormaDePago:Value:= cFormaDePago
                     ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,6]
                     ::oED_TotalVentaOG:Cargo:= :oBrwPagosTiques:aArrayData[nReglon,6]
                     ::oED_TotalVentaOG:SetFocus(.T.)
                     ::oMemDSPagos:GoTop()
                     DO WHILE !::oMemDSPagos:EoF()
                        IF :oBrwPagosTiques:aArrayData[nReglon,10]==::oMemDSPagos:id_pago
                           ::oMemDSPagos:Edit()
                           ::oMemDSPagos:nombre_mesero:= "*FACTURAR*"
                           ::oMemDSPagos:tot_facturado:= ::oMemDSPagos:tot_facturado + :oBrwPagosTiques:aArrayData[nReglon,6]
                           ::oMemDSPagos:UpDate()
                        ENDIF
                        ::oMemDSPagos:Skip()
                     ENDDO
                     EXIT
                  ENDIF
              NEXT
           ELSE
               Wait_Off()
              ::oED_RFC:SetFocus(.T.)
              RETURN .F.
           ENDIF
      END WITH
   ELSE
      IF ::oSQLMesas:tipo_tarjeta=="Debito"
         cFormaDePago:= "28"
      ELSEIF ::oSQLMesas:tipo_tarjeta=="Credito"
         cFormaDePago:= "04"
      ELSEIF ::oSQLMesas:tot_cheque > 0
         cFormaDePago:= "02"
      ELSEIF ::oSQLMesas:tot_transfer > 0
         cFormaDePago:= "03"
      ELSEIF  ::oSQLMesas:tot_efectivo > 0
         cFormaDePago:= "01"
      ELSE
         Wait_Off()
         MsgStop( "NO SE PUDO REGISTRAR LA FORMA DE PAGO.. VUELVA A TECLEAR EL FOLIO DE VENTA..", "Oregano CFDI")
         RETURN .F.
      ENDIF
      ::oED_FormaDePago:Value:= cFormaDePago
   ENDIF
   cValor:= ""
   IF !Empty( ::oED_FormaDePago:Value )
      cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
                  "id_formaspago='"+::oED_FormaDePago:value+"'"
      cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   ENDIF
   Wait_Off()

   ::oNE_FormaDePago:Value:= cValor
   ::oBtnImportarVenta:lEnabled:= .T.

RETURN .T.

//------------------------------------------------------------------------------
METHOD ImportarTotalCon_ISR( oSender ) CLASS TFormHanasho
   LOCAL cSQLQuery,oSQLClaves,lRefacturar,cPassword,cKeyWord,nReglon
   LOCAL oSQLPagos,lPedirFormaPago,nFacturar,nSaldoIndex,nTotFacturado,nTotVenta
   LOCAL lFacturaSaldo,oSQLEmitidas,nLenFields,nPosField,nField,cNameField,xFolioBillete
   LOCAL lAutorizar,cConcepto,nPropina,nComision,aTotales,cValor,cFormaDePago

   IF ValType( ::oED_FolioBillete:Value ) == "C"
      xFolioBillete:= AllTrim(::oED_FolioBillete:Value)
   ELSE
      IF ValType( ::oED_FolioBillete:Value ) == "N"
         xFolioBillete:= AllTrim( Str(::oED_FolioBillete:Value) )
      ENDIF
   ENDIF
   Wait_On("Busncado nota de venta.. por favor espere")
   cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
               "fecha_venta='" + DToS( ::oED_DateOfSales:Value ) + "' AND "+ ;
               "folio_venta='" + xFolioBillete + "' AND " + ;
               "left(sta_cobrada,7)='Cobrado'"
   WITH OBJECT ::oSQLMesas
      :oDataSource:= AppData:oDSOreGTouch
      :cSelect:= cSQLQuery
      :Close()
      :lOpen := .T.           //CARLOS730816
   END WITH
   IF ::oSQLMesas:RecCount()== 0
      Wait_Off()
      MsgStop( "El folio de venta ..<NO EXISTE>.." + CRLF + ;
               "Si está seguro de teclear bien el folio.. entonces la venta se encuentra"+CRLF+;
               "**CANCELADA** ya sea directamente o por un traspaso entre mesas", "Oregano-Software")
      RETURN .F.
   ENDIF
   IF ::oSQLMesas:STA_VENTA!= "COBRADA" .AND. ::oSQLMesas:STA_VENTA!= "EFECTIVO"
      Wait_Off()
      MsgAlert("LA CUENTA NO HA SIDO COBRADA, ES NECESARIO PRIMERO CERRAR LA CUENTA","CFDI 4.0")
      RETURN .F.
   ENDIF
   nTotFacturado:= ::oSQLMesas:TOT_FACTURADO
   nTotVenta    := ::oSQLMesas:TOT_VENTA
   IF ::oSQLMesas:TOT_FACTURADO == ::oSQLMesas:TOT_VENTA
      Wait_Off()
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
                        IF oSQLClaves:tipo_usuario == "Supervisor" .OR. ;
                           oSQLClaves:tipo_usuario == "Administrador" .OR. ;
                           oSQLClaves:tipo_usuario == "Jefe Piso"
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
         ::ReFacturarVenta_ISR()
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
            IF ! ::FacturarVariosPagos_ISR(oSQLPagos)
               ::oED_RFC:SetFocus(.T.)
               Wait_Off()
               RETURN .F.
            ENDIF
            ::oED_TotalBillete:Refresh()
            ::oED_FolioBillete:Cargo:= ::oED_TotalBillete:Value
            Wait_Off()
            RETURN .T.
         ELSE
            IF ! ::FacturarSaldo_ISR(@nFacturar)
               ::oED_RFC:SetFocus(.T.)
               Wait_Off()
               RETURN .F.
            ELSE
               ::oED_TotalBillete:Cargo:= ::oED_TotalBillete:Value
               Wait_Off()
               RETURN .T.
            ENDIF
         ENDIF
         nPropina:= 0
         ::oED_FolioBillete:Cargo:= nFacturar
         ::oED_TotalBillete:Value:= nFacturar
         ::oED_TotalBillete:Refresh()
         Wait_Off()
         RETURN .T.
      ELSE
         lRefacturar:= .T.
      ENDIF
   ENDIF
   ::oED_FacturadoManual:Value:= ::oSQLMesas:TOT_FACTURADO
   ::oED_TotalBillete:Value:= ::oSQLMesas:TOT_VENTA - ::oSQLMesas:TOT_FACTURADO
   ::oED_TotalBillete:Refresh()
   ::oED_FolioBillete:Cargo:= ::oSQLMesas:TOT_VENTA - ::oSQLMesas:TOT_FACTURADO
   IF ::oSQLEmpresas:facturar_propinas=="SI"
      ::oED_PropinaDeTarjeta:lEnabled:= .T.
      ::oED_PropinaDeTarjeta:Value:= ::oSQLMesas:propina_tarjeta
   ELSE
      ::oED_PropinaDeTarjeta:Value:= 0
      ::oED_PropinaDeTarjeta:lEnabled:= .F.
   ENDIF
   IF ::oSQLEmpresas:facturar_comision=="SI"
      ::oED_ComisionTarjeta:lEnabled:= .T.
      ::oED_ComisionTarjeta:Value:= ::oSQLMesas:tot_comision
   ELSE
      ::oED_ComisionTarjeta:Value:= 0
      ::oED_ComisionTarjeta:lEnabled:= .F.
   ENDIF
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
      aTotales:= { 0, 0, 0, 0 }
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
      Wait_Off()
      WITH OBJECT TFormPagosMixto():New(Self)
           ::oMemDSPagos:GoTop()
           DO WHILE ! ::oMemDSPagos:EOF()
              AAdd( :oBrwPagosTiques:aArrayData, ;
                    { ::oMemDSPagos:id_mesa,;                     // 1
                      ::oMemDSPagos:folio_venta, ;                // 2
                      ::oMemDSPagos:tot_efectivo, ;
                      ::oMemDSPagos:tot_tarjetas, ;
                      ::oMemDSPagos:tot_transfer, ;
                      0, ;
                      "N", ;
                      IF( !Empty(::oMemDSPagos:tipo_tarjeta),;
                           ::oMemDSPagos:tipo_tarjeta, ;
                           ::oMemDSPagos:forma_pago), ;           // 8
                           ::oMemDSPagos:tot_facturado, ;
                           ::oMemDSPagos:id_pago } )
              ::oMemDSPagos:Skip()
           ENDDO
           :ShowModal()
           IF :nModalResult==mrOK
              FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
                  IF :oBrwPagosTiques:aArrayData[nReglon,7]=="S"
                     IF :oBrwPagosTiques:aArrayData[nReglon,3] > 0 // EFECTIVO
                        cFormaDePago:= "01"
                        ::oED_PropinaDeTarjeta:Value:= 0
                        ::oED_ComisionTarjeta:Value:= 0
                        ::oED_PropinaDeTarjeta:lEnabled:= .F.
                        ::oED_ComisionTarjeta:lEnabled:= .F.
                     ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4] > 0 // TARJETAS
                        IF :oBrwPagosTiques:aArrayData[nReglon,8]=="Debito"
                           cFormaDePago:= "28"
                        ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                           cFormaDePago:= "04"
                        ENDIF
                     ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5] > 0 // TRANSFERENCIAS
                        cFormaDePago:= "03"
                     ELSE
                        MsgStop( "NO SE PUDO REGISTRAR LA FORMA DE PAGO.. VUELVA A TECLEAR EL FOLIO DE VENTA..", "Oregano CFDI")
                        RETURN .F.
                     ENDIF
                     ::oED_FormaDePago:Value:= cFormaDePago
                     ::oED_TotalBillete:Value:= :oBrwPagosTiques:aArrayData[nReglon,6]
                     ::oED_TotalBillete:SetFocus(.T.)
                     ::oMemDSPagos:GoTop()
                     DO WHILE !::oMemDSPagos:EoF()
                        IF :oBrwPagosTiques:aArrayData[nReglon,10]==::oMemDSPagos:id_pago
                           ::oMemDSPagos:Edit()
                           ::oMemDSPagos:nombre_mesero:= "*FACTURAR*"
                           ::oMemDSPagos:tot_facturado:= ::oMemDSPagos:tot_facturado + :oBrwPagosTiques:aArrayData[nReglon,6]
                           ::oMemDSPagos:UpDate()
                        ENDIF
                        ::oMemDSPagos:Skip()
                     ENDDO
                     EXIT
                  ENDIF
              NEXT
           ELSE
               Wait_Off()
              ::oED_RFC:SetFocus(.T.)
              RETURN .F.
           ENDIF
      END WITH
   ELSE
      IF ::oSQLMesas:tipo_tarjeta=="Debito"
         cFormaDePago:= "28"
      ELSEIF ::oSQLMesas:tipo_tarjeta=="Credito"
         cFormaDePago:= "04"
      ELSEIF ::oSQLMesas:tot_cheque > 0
         cFormaDePago:= "02"
      ELSEIF ::oSQLMesas:tot_transfer > 0
         cFormaDePago:= "03"
      ELSEIF  ::oSQLMesas:tot_efectivo > 0
         cFormaDePago:= "01"
      ELSE
         Wait_Off()
         MsgStop( "NO SE PUDO REGISTRAR LA FORMA DE PAGO.. VUELVA A TECLEAR EL FOLIO DE VENTA..", "Oregano CFDI")
         RETURN .F.
      ENDIF
      ::oED_FormaDePago:Value:= cFormaDePago
   ENDIF
   cValor:= ""
   IF !Empty( ::oED_FormaDePago:Value )
      cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
                  "id_formaspago='"+::oED_FormaDePago:value+"'"
      cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   ENDIF
   Wait_Off()
   ::oNE_FormaDePago:Value:= cValor

RETURN .T.

//------------------------------------------------------------------------------
METHOD ImportarVentasOGTouch( oSender ) CLASS TFormHanasho
   LOCAL cSQLQuery,nIVA,nTotFacturado,xTimeOut,nFolioFactura,cID_Caja
   LOCAL cTiempo,aDetalle,cSalida,cFechaVenta,nCuenta,oSQLVentasOG,oSQLMesasH

   Wait_On( "Grabando Factura.." )
   IF ::oCbxTipoConsumo:Value == "Consumo"
      ::GrabarConsumoOGTouch()
   ELSE
      IF ::oCbxTipoConsumo:Value == "Detallado"
         cSQLQuery:= "SELECT det.*,item.* FROM mesas_itemshis AS det "+;
                     "LEFT JOIN productos_carta AS item ON det.id_producto = item.id_producto " + ;
                     "WHERE "+;
                     "det.folio_venta='" + AllTrim(str(::oED_FolioVenta:Value)) + "' AND "+;
                     "det.fecha_venta='"+DToS(::oED_FechaVenta:Value) +"'"
         oSQLDetalleCafe:= AppData:oDSOreGTouch:Query( cSQLQuery )
         oSQLDetalleCafe:nCursorLocation:= adUseClient
         oSQLDetalleCafe:nCursorType:= adOpenDynamic
         oSQLDetalleCafe:nLockType:= adLockOptimistic
         oSQLDetalleCafe:Open()
         IF oSQLDetalleCafe:RecCount()==0
            Wait_Off()
            MsgStop( "NO EXISTEN PRODUCTOS EN LA NOTA VENTA.., POR FAVOR VERIFIQUE EL FOLIO", "OreganoGoourmet" )
            RETURN .F.
         ENDIF
         ::oSQLDetalle:Close()
         WITH OBJECT ::oSQLDetalle
              :oDataSource := AppData:oMySQLMain
              :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                           "FROM facturas_detalle AS detalle " + ;
                           "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                           "WHERE detalle.id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                           "detalle.fecha_factura='"     + DToS(::oNE_FechaDeFactura:Value) + "' AND "+;
                           "detalle.folio_factura='"     + AllTrim(::oNE_NumeroDeFactura:Value) + "' ORDER BY id_empresa,folio_factura"
              :lOpen := .T.
         END WITH

         oSQLDetalleCafe:GoTop()
         DO WHILE !oSQLDetalleCafe:EOF()
            WITH OBJECT ::oSQLItems
                 :Close()
                 :oDataSource:= AppData:oDSOreGTouch
                 :cSelect:= "SELECT * FROM productos_carta WHERE "+;
                            "id_producto='" + AllTrim(oSQLDetalleCafe:id_producto) + "'"
                 :lOpen:= .T.
            END WITH
            IF ::oSQLItems:RecCount() > 0
               IF ::oSQLItems:clave_sat!=NIL
                  IF !Empty(::oSQLItems:clave_sat) .AND. !Empty(::oSQLItems:nombre_sat)
                     ::GrabarDetalleTouch(oSQLDetalleCafe,oSQLDetalleCafe:RecCount() )
                  ENDIF
               ENDIF
            ENDIF
            oSQLDetalleCafe:Skip()
         ENDDO
      ELSEIF ::oCbxTipoConsumo:Value == "Cafe" .OR. ::oCbxTipoIvaGeneral:Cargo=="Cafe"
         cSQLQuery:= "SELECT det.*,item.* FROM mesas_itemshis AS det "+;
                     "LEFT JOIN productos_carta AS item ON det.id_producto = item.id_producto " + ;
                     "WHERE "+;
                     "det.folio_venta='" + AllTrim(str(::oED_FolioVenta:Value)) + "' AND "+;
                     "det.fecha_venta='"+DToS(::oED_FechaVenta:Value) +"'"
         oSQLDetalleCafe:= AppData:oDSOreGTouch:Query( cSQLQuery )
         oSQLDetalleCafe:nCursorLocation:= adUseClient
         oSQLDetalleCafe:nCursorType:= adOpenDynamic
         oSQLDetalleCafe:nLockType:= adLockOptimistic
         oSQLDetalleCafe:Open()
         IF oSQLDetalleCafe:RecCount()==0
            Wait_Off()
            MsgStop( "NO EXISTEN PRODUCTOS EN LA NOTA VENTA.., POR FAVOR VERIFIQUE EL FOLIO", "OreganoGoourmet" )
            RETURN .F.
         ENDIF

         ::oSQLDetalle:Close()
         WITH OBJECT ::oSQLDetalle
              :oDataSource := AppData:oMySQLMain
              :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                           "FROM facturas_detalle AS detalle " + ;
                           "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                           "WHERE detalle.id_empresa='" + AppData:cIDCompany + "' AND " + ;
                           "detalle.fecha_factura='"    + DToS(::oNE_FechaDeFactura:Value) + "' AND "+;
                           "detalle.folio_factura='"    + AllTrim(str(::oNE_NumeroDeFactura:Value)) + "' ORDER BY id_empresa,folio_factura"
              :lOpen := .T.
         END WITH
         Wait_On("Grabando detalle de la factura..", "Oregano, Software")
         oSQLDetalleCafe:GoTop()
         DO WHILE !oSQLDetalleCafe:EOF()
            ::oSQLItems:Close()
            WITH OBJECT ::oSQLItems
                 :oDataSource:= AppData:oDSOreGTouch
                 :cSelect:= "SELECT * FROM productos_carta WHERE "+;
                            "id_producto='" + AllTrim(oSQLDetalleCafe:id_producto) + "'"
                 :lOpen:= .T.
            END WITH
            IF ::oSQLItems:RecCount() > 0
               IF ::oSQLItems:clave_sat!=NIL
                  IF !Empty(::oSQLItems:clave_sat) .AND. !Empty(::oSQLItems:nombre_sat)
                     ::GrabarDetalleTouch(oSQLDetalleCafe)
                  ELSE
                     IF Empty(::oSQLItems:clave_sat)
                        MsgStop("EL PRODUCTO NO TIENE CLAVE DEL S.A.T.")
                     ENDIF
                     IF Empty(::oSQLItems:nombre_sat)
                        MsgStop("EL PRODUCTO NO TIENE CONCEPTO O NOMBRE DEL S.A.T.")
                     ENDIF
                  ENDIF
               ENDIF
            ENDIF
            oSQLDetalleCafe:Skip()
         ENDDO
         Wait_Off()
      ENDIF
   ENDIF

   WITH OBJECT ::oSQLDetalle
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                 "FROM facturas_detalle AS detalle " + ;
                 "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                 "detalle.id_empresa='"    + ::oSQLHistorico:id_empresa + "' AND " + ;
                 "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                 "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
   END WITH

   ::CalculaTotal( .T. )
   Wait_Off()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarConsumoOGTouch() CLASS TFormHanasho
   LOCAL nFolioFactura,cSQLQuery,aItem,nIVA,oEmpresa,nImporte,cConcepto
   LOCAL nSubTotal,aLastFolios,nFolio,nLen,aFolios,nLastFolio,nPrecioIVA,nTotalIVA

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
   Wait_Off()
   IF ::oGB_Aceptar:Cargo == "AddRecord"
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
         ::oNE_NumeroDeFactura:Value:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oNE_NumeroDeFactura:Value:= StrZero(nFolioFactura,8)
      ENDIF
      ::oNE_FechaDeFactura:Value:= ::oED_FechaFactura:Value
      IF ValType(::oNE_FechaDeFactura:Value)=="C"
         ::oNE_FechaDeFactura:Value:= CToD(::oNE_FechaDeFactura:Value)
      ENDIF
      IF !::oSQLHistorico:lOnAppend()
         ::oSQLHistorico:AddNew()
      ENDIF
      ::oSQLHistorico:ID_EMPRESA:= AppData:cIDCompany
      ::oSQLHistorico:FOLIO_FACTURA:= ::oNE_NumeroDeFactura:Value
      ::oSQLHistorico:FECHA_FACTURA:= ::oNE_FechaDeFactura:Value
      ::oSQLHistorico:HORA_FACTURA:= Time()
      ::oSQLHistorico:ID_CLIENTE := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:RFC_CLIENTE:= ::oED_RFC:Value
      ::oSQLHistorico:ESTATUS:= "P"
      ::oSQLHistorico:SEND_EMAIL:= "N"
      ::oSQLHistorico:VIGENTE:= "S"
	   ::oSQLHistorico:tipo_factura:= "Clientes"
      IF ::oED_RFC:Value=="XAXX010101000"
         ::oSQLHistorico:tipo_cfdi:= "Global"
      ELSE
         ::oSQLHistorico:tipo_cfdi:= "Normal"
      ENDIF
	   ::oSQLHistorico:tipo_consumo:= "Consumo"
      ::oSQLHistorico:serie:= IF( ( ::oSQLEmpresas:serie_factura!=NIL .AND. ;
                                    !Empty(::oSQLEmpresas:serie_factura) ), ::oSQLEmpresas:serie_factura, "" )
      ::oSQLHistorico:factura_deldia:=""
      ::oSQLHistorico:propina_venta:= ::oED_PropinaDeTarjeta:Value
      ::oSQLHistorico:propina_facturada:= ::oED_PropinaDeTarjeta:Value
      ::oSQLHistorico:comision_facturada:= ::oED_ComisionTarjeta:Value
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
   ::oSQLDetalle:Close()
   WITH OBJECT ::oSQLDetalle
        :oDataSource := AppData:oMySQLMain
        :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                     "FROM facturas_detalle AS detalle " + ;
                     "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                     "WHERE detalle.id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                     "detalle.fecha_factura='"     + DToS(::oNE_FechaDeFactura:Value) + "' AND "+;
                     "detalle.folio_factura='"     + ::oNE_NumeroDeFactura:Value + "' ORDER BY id_empresa,folio_factura"
        :lOpen := .T.
   END WITH
   WITH OBJECT ::oSQLItems
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM cat_articulos WHERE id_item='CONSU-00'"
        :lOpen:= .T.
   END
   Wait_Off()
   cConcepto:= ::oSQLItems:nombre_item
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:ID_EMPRESA:= AppData:cIDCompany
   ::oSQLDetalle:FOLIO_FACTURA:= ::oNE_NumeroDeFactura:Value
   ::oSQLDetalle:FECHA_FACTURA:= ::oNE_FechaDeFactura:Value

   ::oSQLDetalle:id_item:= ::oSQLItems:id_item
   ::oSQLDetalle:nom_item:= cConcepto
   ::oSQLDetalle:unidad:= ::oSQLItems:unidad
   ::oSQLDetalle:unidad_sat:= ::oSQLItems:unidad_sat
   ::oSQLDetalle:clave_sat:= ::oSQLItems:clave_sat
   ::oSQLDetalle:tipo_iva:= "IVA Incluido"
   ::oSQLDetalle:cantidad:= 1

   //:aItems:= { "IVA Incluido", "Sin IVA" }
   IF ::oCbxTipoIvaGeneral:nIndex==2 .OR. ::oCbxTipoIvaGeneral:nIndex==0 // SIN IVA
      ::oSQLDetalle:precio:= ::oED_TotalMasPropinas:value
      ::oSQLDetalle:precio_iva:= ::oED_TotalMasPropinas:value
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal:= ::oED_TotalMasPropinas:value
      ::oSQLDetalle:subtotal_descuentos:= 0
      ::oSQLDetalle:subtotal_coniva:= ::oED_TotalMasPropinas:value
      ::oSQLDetalle:iva_porciento:= IF( ::oED_IVA:Value>0,::oED_IVA:Value/100,0)
      ::oSQLDetalle:iva_importe:= 0
      ::oSQLDetalle:total:= ::oED_TotalMasPropinas:value
   ELSEIF ::oCbxTipoIvaGeneral:nIndex==1  // IVA INCLUIDO
      nIVA:=  1 + ( ::oED_IVA:Value / 100 )
      nPrecioIVA:= ::oED_TotalMasPropinas:value / nIVA
      nPrecioIVA:= Round( nPrecioIVA, 2 )
      nTotalIVA:= ::oED_TotalMasPropinas:Value - nPrecioIVA

      ::oSQLDetalle:precio:= ::oED_TotalMasPropinas:value
      ::oSQLDetalle:precio_iva:= nPrecioIVA
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal:= ::oED_TotalMasPropinas:value
      ::oSQLDetalle:subtotal_descuentos:= 0
      ::oSQLDetalle:subtotal_coniva:= nPrecioIVA
      ::oSQLDetalle:iva_porciento:= IF( ::oED_IVA:Value>0,::oED_IVA:Value/100,0)
      ::oSQLDetalle:iva_importe:= nTotalIVA
      ::oSQLDetalle:total:= ::oED_TotalMasPropinas:value
   ENDIF
   ::oSQLDetalle:habitacion:= ::oED_FolioVenta:Value
   ::oSQLDetalle:matricula_alumno:= "Consumo"
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalleTouch(oSQLDetalleCafe,nCuantos) CLASS TFormHanasho
//------------------------------------------------------------------------------
   LOCAL cSQLQuery,nIVA,nImporte,cFolioFactura,lHayProducto,aReglones
   LOCAL nPrecioIVA,nFolioFactura,nLastFolio,aLastFolios,aFolios,nLen,aUnidades,oSQLItemSAT
   LOCAL lExisteItem,nCantidad

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF

   ::oSQLEmpresas:refresh()
   IF ::oGB_Aceptar:Cargo == "AddRecord"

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

      IF !EMPTY(::oSQLEmpresas:serie_factura)
         ::oNE_NumeroDeFactura:Value:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oNE_NumeroDeFactura:Value:= StrZero(nFolioFactura,8)
      ENDIF
      ::oNE_FechaDeFactura:Value:= ::oED_FechaFactura:Value
      IF ValType(::oNE_FechaDeFactura:Value)=="C"
         ::oNE_FechaDeFactura:Value:= CToD(::oNE_FechaDeFactura:Value)
      ENDIF
      IF !::oSQLHistorico:lOnAppend()
         ::oSQLHistorico:AddNew()
      ENDIF
      ::oSQLHistorico:folio_factura:= ::oNE_NumeroDeFactura:Value
      ::oSQLHistorico:ID_EMPRESA:= AppData:cIDCompany
      ::oSQLHistorico:FECHA_FACTURA:= ::oNE_FechaDeFactura:Value
      ::oSQLHistorico:HORA_FACTURA:= Time()
      ::oSQLHistorico:ID_CLIENTE := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:RFC_CLIENTE:= ::oED_RFC:Value
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:ESTATUS:= "P"
      ::oSQLHistorico:SEND_EMAIL:= "N"
      ::oSQLHistorico:VIGENTE:= "S"
      ::oSQLHistorico:FECHA_VENTA:=  ::oED_FechaVenta:Value
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:TIPO_FACTURA:= "Cliente"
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
      ::oGB_Aceptar:Cargo:= ""
   ENDIF
   cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
               "id_unidad='"+AllTrim(::oSQLItems:unidad_sat)+ "'"
   aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)

   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:ID_EMPRESA:= AppData:cIDCompany
   ::oSQLDetalle:FOLIO_FACTURA:= ::oNE_NumeroDeFactura:Value
   ::oSQLDetalle:FECHA_FACTURA:= ::oNE_FechaDeFactura:Value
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
   ::oSQLDetalle:habitacion:= ::oED_FolioVenta:Value
   ::oSQLDetalle:matricula_alumno:= "Detalle"
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearPDF_CFDI( oSender ) CLASS TFormHanasho

  ::Generar_PDF(88,.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD Generar_PDF(nConFolio,lOpenPDF) CLASS TFormHanasho
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError,cSQLQuery,nSQLRecno

   IF lOpenPDF==NIL
      lOpenPDF:= .F.
   ENDIF
   IF Empty(::oSQLDetalleMain:cSelect) .OR. ::oSQLDetalleMain:cSelect==NIL
      MsgStop("ES NECESARIO QUE PRIMERO SELECCIONE UNA FACTURA", "Oregano CFDI")
      RETURN NIL
   ENDIF
   ::oSQLHistorico:RefreshCurrent()
   ::oSQLDetalleMain:Refresh()
   nSQLRecno:= ::oSQLHistorico:RecNo()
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
                 aCFDI[7], ;
                 aCFDI[1], ;
                 aCFDI[2], ;
                 aCFDI[3], ;
                 aCFDI[4], ;
                 aCFDI[6], ;
                 aCFDI[5], ;
                 aCFDI[9],;
                 "T", "S", MemoRead(cFileXML), ::oSQLHistorico:folio_factura,::oSQLHistorico:id_empresa )
      AppData:oMySQLMain:Execute(cString)
      cfdi_destruir( hXML )
   ENDIF
   WITH OBJECT TFacturaPDF():Create()
      :New( cFileXML, cDirPDF, ::oSQLHistorico:PROPINA_VENTA)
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
      :cFolioTicket:= ""
      IF nConFolio==55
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
      ELSE
         IF ::oSQLHistorico:isr_retenido!=NIL
            IF ValType( ::oSQLHistorico:isr_retenido ) == "N"
               IF ::oSQLHistorico:isr_retenido > 0
                  :cEsComplemento:="ISR-OG"
                  :cFolioTicket:= ""
                  IF nConFolio==55
                     IF ::oSQLHistorico:folio_venta!=NIL
                        IF !Empty(::oSQLHistorico:folio_venta)
                           :cFolioTicket:= ::oSQLHistorico:folio_venta
                        ENDIF
                     ENDIF
                  ENDIF
               ENDIF
            ENDIF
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
   ::SetFocus()
   ::oSQLHistorico:GoTo(nSQLRecno)
   ::oDBBrowse2:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD GenerarPDFtoEmail() CLASS TFormHanasho
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,hXML,lUUid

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
   ::Generar_PDF(77)

RETURN cFilePDF

//------------------------------------------------------------------------------
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormHanasho

RETURN NIL

//------------------------------------------------------------------------------
METHOD CbxMetodoPagoExit( oSender, oNextCtl ) CLASS TFormHanasho
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormHanasho
   LOCAL cUUID,cSQLQuery

   cSQLQuery:= "SELECT uuid FROM facturas_historico WHERE "+;
              "fecha_factura='" + DToS(::oNE_FechaDeFactura:Value) + "' AND "+;
              "folio_factura='" + AllTrim(::oNE_NumeroDeFactura:Value)       + "' AND "+;
              "id_empresa='"    + AppData:cIDCompany     + "'"
   cUUID:= AppData:oMySQLMain:QueryValue(cSQLQuery)

   IF cUUID != NIL
      IF !Empty( cUUID )
         MsgStop( "La Factura esta <TIMBRADA>..", "SoftAdmin" )
         RETURN NIL
      ENDIF
   ENDIF

   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF

   ::oSQLDetalle:Delete()
   IF ::oBrwdetalle:nLen == 0
      ::oED_IdItem:SetFocus(.T.)
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormHanasho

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
METHOD EditarNotas( oSender ) CLASS TFormHanasho

   IF ::oBrwDetalleMain:nLen==0
      MsgStop("ES NECESARIO QUE TENGA UN CONCEPTO PARA MODIFICAR")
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

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnVentasDelDiaClick( oSender ) CLASS TFormHanasho
   LOCAL cSQLQuery,oSQLVentas,cTipoSoftware,lFacturar,cQueFacturar,nSubTotal,nIVA,nTotal
   LOCAL nPrecio,aFolios,aLastFolios,nLen,nLastFolio,nFolioFactura,oEmpresa,nTotalTransfer
   LOCAL aPedidos,aPropinas,nn,nImporte,nTotalFacturado,nTotalTarjeta,nTotalEfectivo,aVentas
   LOCAL nFacturado,nSaldoFactura,oSQLOtrosPagos,nOP_Tarjetas,nOP_Efectivo,cTipoTarjeta
   LOCAL nFolioInicial,nFolioFinal,cFolios,nSegundos,cHoras,lValidarFolios,nOP_Transfer,nPingServer
   LOCAL nResult,aOtrosPagos,cFechaKilos,cCuentaConKilos,cFieldName

   IF ValType( AppData:oDSOreGTouch ) == "O"
      IF AppData:oDSOreGTouch:lConnected
        cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
                    "WHERE COLUMN_NAME='cuenta_conkilos' AND "+;
                    "TABLE_NAME='empresas' AND "+;
                    "TABLE_SCHEMA='"+AppData:oDSOreGTouch:cDataBase+"'"
        cFieldName:= AppData:oDSOreGTouch:QueryValue( cSQLQuery )
        IF cFieldName!=NIL
           cSQLQuery:= "SELECT cuenta_conkilos FROM empresas"
           cCuentaConKilos:= AppData:oDSOreGTouch:QueryValue( cSQLQuery )
           IF cCuentaConKilos=="SI"
              cSQLQuery:= "SELECT clase_riesgo FROM empresas"
              cFechaKilos:= AppData:oDSOreGTouch:QueryValue( cSQLQuery )

              IF cFechaKilos==NIL .OR. Empty(cFechaKilos )
                 MsgBoxOG( "Factura Global con Kilos",;
                           "Si está realizando facturas de productos kileados.. se le recuerda"+CRLF+;
                          "<que aún no ha procesado> la factura global de kilos")
              ELSE
                 IF CToD(cFechaKilos)!=::oED_FechaNotasVenta:Value
                    MsgBoxOG( "Factura Global con Kilos",;
                              "Se le recuerda que <aún no ha procesado la factura global de Kilos>")
                 ELSE
                    MsgBoxOG( "Factura Global con Kilos",;
                              "YA TIENE REAZALIZADA UNA FACTURA GLOBAL DE KILOS !!!" )
                 ENDIF
              ENDIF
           ENDIF
        ENDIF
      ENDIF
   ENDIF
   Wait_On("BUSCANDO VENTAS...")
   IF !Empty(::oED_FechaNVFinal:Value)
      cHoras:= Intervalo72Hrs(Date(),Time(),::oED_FechaNVFinal:Value,Time())
   ELSE
      cHoras:= Intervalo72Hrs(Date(),Time(),::oED_FechaNotasVenta:Value,Time())
   ENDIF
   nSegundos:= TimeAsSeconds(cHoras)
   IF nSegundos > 259200 // 72 Horas
      MsgStop( "La fecha de ventas, esta fuera del rango de 72 hrs. "+CRLF+;
               "Se usará la fecha actual como fecha de la factura..", ;
               "Fecha fuera de Rango")
      IF !Empty(::oED_FechaNVFinal:Value)
         ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNVFinal:value
      ELSE
         ::oED_FechaFacturaGlobal:Value:= Date()
      ENDIF
   ELSE
      ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNotasVenta:Value
   ENDIF
   IF !::oBtnGrabarFacturaGlobal:lEnabled
      ::oBtnGrabarFacturaGlobal:lEnabled:= .T.
   ENDIF
   cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   IF ::oED_FechaNVFinal:Value==::oED_FechaNotasVenta:Value
      ::oED_FechaNVFinal:Value:= CToD("  /  /    ")
   ENDIF
   IF cTipoSoftware=="OG"
      Wait_On("Importando ventas de Oregano Gourmet, LITE..")
      ImportarGlobalGtWvw(Self)
      Wait_Off()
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
   ENDIF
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
         Wait_Off()
         MsgStop( "NO HAY VENTAS CON LA FECHA DE VENTAS" + CRLF + cSQLQuery )
      ENDIF
      lValidarFolios:= ValidarRangosDeFolios(oSQLVentas)
      IF !lValidarFolios
         ::oBevel46:lEnabled:= .T.
         ::oBtnOkFacturaGlobal:lEnabled:= .T.
         ::oBevel47:lEnabled:= .T.
         ::oBrwNotasDeVenta:lEnabled:= .T.
         Wait_Off()
         MsgBoxOG( "Validación de Folios", ;
                   "No es <CORRECTO!> El Consecutivo de folios de ventas.."+CRLF+;
                   "Reviselos en el Módulo Especial de ventas del día" )
         RETURN .F.
      ENDIF
      nPingServer:= 0
      ::oBrwNotasDeVenta:aArrayData:= {}
      ::oBrwPropinas:aArrayData:= {}
      oSQLVentas:GoTop()
      DO WHILE !oSQLVentas:EOF()
         nTotalFacturado:= 0
         nTotalTarjeta:= 0
         nTotalEfectivo:= 0
         IF oSQLVentas:folio_venta==0 .OR. Empty(oSQLVentas:folio_venta)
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
         IF oSQLVentas:tot_cortesia > 0
            oSQLVentas:skip()
            LOOP
         ENDIF
         ++nPingServer
         IF nPingServer>30
            nResult:= MYSQL_PING( AppData:oMySQLMain:Handle )
            IF AppData:oMySQLMain:cHost!=AppData:oDSOreGTouch:cHost
               nResult:= MYSQL_PING( AppData:oDSOreGTouch:Handle )
            ENDIF
            IF nResult!=0
            ENDIF
            nPingServer:= 0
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
                          oSQLVentas:folio_factura, ;
                          StrValueField(oSQLOtrosPagos:tot_transfer)} )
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
                       oSQLVentas:folio_factura, ;
                       StrValueField(oSQLVentas:tot_transfer) } )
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
         IF oSQLOtrosPagos:RecCount()>0
            nTotalFacturado:= 0
            nTotalTarjeta:= 0
            nTotalEfectivo:= 0
            nTotalTransfer:= 0
            nSaldoFactura:= 0
            oSQLOtrosPagos:GoTop()
            DO WHILE !oSQLOtrosPagos:EOF()
               DO CASE
                  CASE oSQLOtrosPagos:tot_tarjetas > 0
                       IF oSQLOtrosPagos:tot_facturado > oSQLOtrosPagos:tot_tarjetas
                          nSaldoFactura:= oSQLOtrosPagos:tot_facturado - oSQLOtrosPagos:tot_tarjetas
                          nTotalTarjeta:= oSQLOtrosPagos:tot_facturado - oSQLOtrosPagos:tot_tarjetas
                       ELSE
                          IF oSQLOtrosPagos:tot_facturado == oSQLOtrosPagos:tot_tarjetas
                             nTotalTarjeta:= 0
                             nSaldoFactura:= 0
                          ELSE
                             IF oSQLOtrosPagos:tot_facturado > 0
                                nTotalTarjeta:= oSQLOtrosPagos:tot_tarjetas - oSQLOtrosPagos:tot_facturado
                                nSaldoFactura:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_facturado
                             ELSE
                                nTotalTarjeta:= oSQLOtrosPagos:tot_tarjetas
                                nSaldoFactura:= oSQLOtrosPagos:tot_tarjetas
                             ENDIF
                          ENDIF
                       ENDIF
                  CASE oSQLOtrosPagos:tot_efectivo > 0
                       IF oSQLOtrosPagos:tot_facturado > oSQLOtrosPagos:tot_efectivo
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_efectivo
                          nTotalEfectivo:= 0
                       ELSE
                          IF oSQLOtrosPagos:tot_facturado==oSQLOtrosPagos:tot_efectivo
                             nTotalEfectivo:= 0
                             nSaldoFactura:= 0
                          ELSE
                             nSaldoFactura:= oSQLVentas:tot_efectivo - oSQLOtrosPagos:tot_facturado
                             nTotalEfectivo:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_facturado
                          ENDIF
                       ENDIF
                  CASE oSQLOtrosPagos:tot_transfer > 0
                       IF oSQLOtrosPagos:tot_facturado > oSQLOtrosPagos:tot_transfer
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_transfer
                          nTotalEfectivo:= 0
                       ELSE
                          IF oSQLOtrosPagos:tot_facturado==oSQLOtrosPagos:tot_transfer
                             nSaldoFactura:=  0
                             nTotalTransfer:= 0
                          ELSE
                             nSaldoFactura:=  oSQLOtrosPagos:tot_transfer - oSQLOtrosPagos:tot_facturado
                             nTotalTransfer:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_facturado
                          ENDIF
                       ENDIF
                  OTHER
                       IF oSQLOtrosPagos:tot_facturado > 0
                          nSaldoFactura:= oSQLOtrosPagos:tot_facturado
                          nTotalEfectivo:= oSQLVentas:tot_facturado - oSQLOtrosPagos:tot_efectivo
                       ELSE
                          nTotalEfectivo:= oSQLOtrosPagos:tot_efectivo - oSQLOtrosPagos:tot_facturado
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_facturado
                       ENDIF
               END CASE
               cTipoTarjeta:=IF(oSQLOtrosPagos:tipo_tarjeta=NIL .OR. ;
                                Empty(oSQLOtrosPagos:tipo_tarjeta)," ",oSQLOtrosPagos:tipo_tarjeta)
               IF nSaldoFactura>0
                  AAdd( ::oBrwNotasDeVenta:aArrayData, ;
                        { DToC(oSQLOtrosPagos:fecha_venta),;
                          oSQLOtrosPagos:folio_venta, ;
                          IF(oSQLVentas:tot_venta==0,oSQLVentas:subtotal,oSQLVentas:tot_venta), ;
                          StrValueField(oSQLOtrosPagos:tot_efectivo), ;
                          StrValueField(oSQLOtrosPagos:tot_tarjetas), ;
                          cTipoTarjeta, ;
                          StrValueField(oSQLOtrosPagos:tot_transfer), ;
                          StrValueField(oSQLOtrosPagos:tot_facturado), ;
                          IF( nSaldoFactura<0,0,nSaldoFactura), ;
                          " ", ;
                          oSQLVentas:folio_factura } )
               ENDIF
               oSQLOtrosPagos:Skip()
            ENDDO
         ELSE
            nSaldoFactura:= 0
            IF oSQLVentas:tot_facturado > 0 .AND. oSQLVentas:tot_facturado==oSQLVentas:tot_venta
            ELSE
               DO CASE
                  CASE oSQLVentas:tot_tarjeta > 0
                       IF oSQLVentas:tot_facturado >= oSQLVentas:tot_tarjeta
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_tarjeta
                          nTotalTarjeta:= 0
                       ELSE
                          nTotalTarjeta:= oSQLVentas:tot_tarjeta - oSQLVentas:tot_facturado
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_facturado
                       ENDIF
                  CASE oSQLVentas:tot_efectivo >= 0
                       IF oSQLVentas:tot_facturado >= oSQLVentas:tot_efectivo
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_efectivo
                          nTotalEfectivo:= 0
                       ELSE
                          nSaldoFactura:= oSQLVentas:tot_efectivo - oSQLVentas:tot_facturado
                          nTotalEfectivo:= oSQLVentas:tot_venta - oSQLVentas:tot_facturado
                       ENDIF
                  CASE oSQLVentas:tot_transfer > 0
                       IF oSQLVentas:tot_facturado >= oSQLVentas:tot_transfer
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_transfer
                          nTotalEfectivo:= 0
                       ELSE
                          nSaldoFactura:=  oSQLVentas:tot_transfer - oSQLVentas:tot_facturado
                          nTotalTransfer:= oSQLVentas:tot_venta - oSQLVentas:tot_facturado
                       ENDIF
                  OTHER
                       IF oSQLVentas:tot_facturado > 0
                          nSaldoFactura:= oSQLVentas:tot_facturado
                          nTotalEfectivo:= oSQLVentas:tot_facturado - oSQLVentas:tot_efectivo
                       ELSE
                          nTotalEfectivo:= oSQLVentas:tot_efectivo - oSQLVentas:tot_facturado
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_facturado
                       ENDIF
               END CASE
               AAdd( ::oBrwNotasDeVenta:aArrayData, ;
                     { DToC(oSQLVentas:fecha_venta),;
                       oSQLVentas:folio_venta, ;
                       IF(oSQLVentas:tot_venta==0,StrValueField(oSQLVentas:subtotal),StrValueField(oSQLVentas:tot_venta) ), ;
                       StrValueField(oSQLVentas:tot_efectivo), ;
                       StrValueField(oSQLVentas:tot_tarjeta), ;
                       oSQLVentas:tipo_tarjeta, ;
                       StrValueField(oSQLVentas:tot_transfer), ;
                       StrValueField(oSQLVentas:tot_facturado), ;
                       IF( nSaldoFactura<0,0,nSaldoFactura), " ", ;
                       oSQLVentas:folio_factura } )
            ENDIF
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
       ::aTransfer:= AClone( ::oBrwNotasDeVenta:aArrayData )

       ::oBrwPropinas:Refresh(.T.)
       ::oBrwNotasDeVenta:lEnabled:= .T.
       ::oBrwNotasDeVenta:Refresh(.T.)
       ::oBrwNotasDeVenta:SetFocus(.T.)

       ::oBevel46:lEnabled:= .T.
       ::oBevel47:lEnabled:= .T.
       ::oBtnOkFacturaGlobal:lEnabled:= .T.
       FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
           IF ::oCbxIVAGlobal:nIndex==1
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
   Wait_Off()
   ::oBtnJalarKileado:Cargo:= ""
   ::oED_Concepto:lEnabled:= .T.
   ::oChkFacturarPorLote:lEnabled:= .T.
   IF !Empty(::oED_FechaNVFinal:Value)
      ::oED_Concepto:Value:= "Venta del "+DToC(::oED_FechaNotasVenta:Value) + " AL "+;
                             DToC(::oED_FechaNVFinal:Value )
   ENDIF
   ::oED_Concepto:lEnabled:= .F.
   ::oRM_Ventas:lEnabled:= .T.
   ::oChkFacturarPorLote:lEnabled:= .T.
   ::oRM_Ventas:nIndex:= 0

   ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCredito:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aDebito:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCash:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aTransfer:= AClone( ::oBrwNotasDeVenta:aArrayData )

   ::oBrwPropinas:Refresh(.T.)
   ::oBrwNotasDeVenta:Refresh(.T.)
   ::oBrwNotasDeVenta:SetFocus(.T.)
   IF ::lAuth
      ::oED_FechaNotasVenta:lFocused:= .F.
      ::oChkFacturarPorLote:Click()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn3GetData( oSender, Value, nImage ) CLASS TFormHanasho
   DO CASE
      CASE Value == "S"; nImage := 6; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerCountTimer( oSender ) CLASS TFormHanasho
   LOCAL cSQLQuery,oRecno,dFechaUno,dFechaDos,cFechaUno,cFechaDos,nISR
   LOCAL aPagos,nn,nLenPagos,nIva,nSumatoria,nImporteIVA,nImporteISR,nSubTotal
   LOCAL aUsoCFD,aRegimen,aFormaPago,aMetodoPago,nLenArray

   ::lEditCliente:= .F.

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
   Wait_On("Actualizando registro de facturas..")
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
           :SaveState(.T.)
      END WITH
      ::oNE_FechaTicket:Value:= ::oSQLHistorico:fecha_venta
      ::oNE_FolioTicket:Value:= ::oSQLHistorico:folio_venta
      ::oNE_TotalTicket:Value:= ::oSQLHistorico:total_venta
      ::oLB_ConceptoFactura:cText:= ::oSQLHistorico:notas
      nIva := 0
      nSumatoria:= 0
      nImporteIVA:= 0
      nISR:= 0
      nImporteISR:= 0
      nSubTotal:= 0
      WITH OBJECT ::oSQLDetalleMain
         :GoTop()
         DO WHILE ! :Eof()
            IF ::oSQLDetalleMain:iva_importe > 0
               nIva := ::oSQLDetalleMain:iva_importe
            ELSE
               nIva := 0
            ENDIF
            IF ::oSQLDetalleMain:isr_retenido > 0
               nISR:= ::oSQLDetalleMain:isr_retenido
            ELSE
               nISR := 0
            ENDIF
            IF ::oSQLDetalleMain:iva_importe > 0
               nSumatoria += ::oSQLDetalleMain:subtotal_coniva
            ELSE
               nSumatoria += ::oSQLDetalleMain:subtotal
            ENDIF
            nSubTotal  += ::oSQLDetalleMain:subtotal_coniva
            nImporteIVA+= nIva
            nImporteISR+= nISR
            :Skip()
         ENDDO
         :RestoreState(.T.)
      END WITH
      // ::oNE_PorCienISRmain:Value:= ::oSQLHistorico:isr_retenido
      ::oNE_SumatoriaMain:Value:= nSumatoria
      ::oNE_ImporteIvaMain:Value:= ::oSQLHistorico:iva
      ::oNE_TotalGeneralMain:Value:= ::oSQLHistorico:total
      ::oNE_ImporteISRmain:Value:= nImporteISR
      IF nImporteISR > 0
         ::oNE_SubTotalIvaMain:Value:= nSumatoria+nIva
      ELSE
         ::oNE_SubTotalIvaMain:Value:= 0
      ENDIF
      ::oBrwDetalleMain:aCols[5]:cFooter:= Transform( nSubTotal, "9,999,999.99" )
      ::oBrwDetalleMain:aCols[6]:cFooter:= Transform( nImporteIVA, "9,999,999.99" )
      ::oBrwDetalleMain:aCols[7]:cFooter:= Transform( nSumatoria, "9,999,999.99" )
      ::oSQLDetalleMain:GoTop()
   ENDIF
   Wait_Off()
   ::oDBBrowse2:Setfocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD TimerHoraFacturaTimer( oSender ) CLASS TFormHanasho
   ::oNE_HoraFactura:Value:= Time()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUndoGlobalClick( oSender ) CLASS TFormHanasho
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
METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage ) CLASS TFormHanasho

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPropinasColumn5GetData( oSender, Value, nImage ) CLASS TFormHanasho
  LOCAL nLenRows

  nLenRows:= Len( ::oBrwPropinas:aArrayData )
  IF nLenRows > 0
     nImage:= If( ::oBrwPropinas:aArrayData[::oBrwPropinas:nArrayAt,6] == "S", 1, 2 )
     Value := ""
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarFacturaGlobalClick( oSender ) CLASS TFormHanasho
  LOCAL oEmpresa,cSQLQuery,lNuevo,nFolioFactura,nIva,nLastFolio,nLen,aLastFolios,aFolios
  LOCAL cNombre,nPosCrlf,nCuantasVentas,nVenta,nTotFacturado,cTipoSoftware,nErrorCode
  LOCAL cFileVentas,cMES_ANIO ,cDirXML,cFilePropinas,aVentas,cFolios,nImporte,nSubTotal
  LOCAL cEntero,cDecimal,cImporte,cFormaPago,oSQLVentas,cFechaDeVenta,lAlerta,nRecnoMaster
  LOCAL cPeriocidad,cNumeroMes,oSQLFacturaGlobal,lNuevaFacturaGlobal,nPagesVentas,oSQLOtrosPagos

  IF !::oChkFacturarPorLote:lChecked
     IF ::oRM_Ventas:nIndex==0
        MsgStop( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO DE LAS <NOTAS>")
        ::oRM_Ventas:SetFocus(.T.)
        RETURN .F.
     ENDIF
     IF ::oCbxFormaPagoGlobal:nIndex== 0 .OR. ::oCbxFormaPagoGlobal:Cargo=="00"
        MsgStop( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO, BAJO SU CRITERIO..","Oregano Software, CFDI")
        ::oCbxFormaPagoGlobal:SetFocus(.T.)
        RETURN .F.
     ENDIF
     IF ::oCbxPeriocidad:nIndex == 0
        MsgBoxOG( "Periocidad CFDI", ;
                  "Es necesario que elija una <PERIOCIDAD> para la factura global..")
        ::oCbxPeriocidad:SetFocus(.T.)
        RETURN .F.
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT * FROM cat_clientes WHERE nif='XAXX010101000'"
  WITH OBJECT ::oSQLClientes
     :Close()
     :oDataSource:= AppData:oMySQLMain
     :cSelect:= cSQLQuery
     :lOpen := .T.
  END WITH
  ::oSQLClientes:GoTop()

  lNuevo:= .F.
  lAlerta:= .F.
  oSender:lEnabled:= .F.
  lNuevaFacturaGlobal:= .F.
  nSubTotal:= 0
  IF ::oNE_FolioFacturaGlobal:Cargo!=NIL
     IF ::oNE_FolioFacturaGlobal:Cargo=="Add"
         cSQLQuery:= "SELECT * FROM facturas_historico WHERE '0'"
         lNuevaFacturaGlobal:= .T.
     ELSE
        cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
                    "id_empresa='"+::oSQLHistorico:id_empresa        +"' AND "+;
                    "folio_factura='"+::oSQLHistorico:folio_factura  +"' AND "+;
                    "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"'"
     ENDIF
  ELSE
     cSQLQuery:= "SELECT * FROM facturas_historico WHERE '0'"
     lNuevaFacturaGlobal:= .T.
  ENDIF
  oSQLFacturaGlobal:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLFacturaGlobal:nCursorLocation:= adUseClient
  oSQLFacturaGlobal:nCursorType:= adOpenDynamic
  oSQLFacturaGlobal:nLockType:= adLockOptimistic
  oSQLFacturaGlobal:OPen()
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
     Wait_Off()
     MsgAlert("EXISTE VENTAS CON SALDO POR FACTURAR EN <NEGATIVOS>, POR FAVOR"+CRLF+;
              "REVISE Y CORRIJA EN EL PROGRAMA AUXILAR DE VENTAS COBRADAS..","CFDI-Oregano" )
     RETURN .F.
  ENDIF
  IF ::oChkFacturarPorLote:lChecked
     nPagesVentas:= 0
     IF Len( ::aSales ) > 0
        ++nPagesVentas
     ENDIF
     IF Len( ::aCredito ) > 0
        ++nPagesVentas
     ENDIF
     IF Len( ::aDebito ) > 0
        ++nPagesVentas
     ENDIF
     IF Len( ::aCash ) > 0
        ++nPagesVentas
     ENDIF
     IF Len( ::aTransfer ) > 0
        ++nPagesVentas
     ENDIF
     IF nPagesVentas <= 1
        Wait_Off()
        MsgAlert("NO ES NECESARIO HACER FACTURAS POR LOTES CUANDO SOLO TIENE UNA FORMA DE PAGO"+CRLF+;
                 "HAGALA DE MANERA INDIVIDUAL..","CFDI-Oregano" )
        RETURN .F.
     ENDIF

     ::CrearFacturasPorLotes()

     Wait_Off()

     ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
     ::oFolderPage3:lEnabled:= .F.
     ::oBrwNotasDeVenta:Zap()
     ::oBrwPropinas:Zap()
     ::aBrwVentasCredito:aArrayData:= {}
     ::aBrwVentasDebito:aArrayData:= {}
     ::aBrwVentasEfectivo:aArrayData:= {}
     ::aBrwTransfer:aArrayData:= {}

     ::oTabCtrl:nIndex:= 1
     ::oBtnEjecutar:Click()
     ::oTimerCount:Enable()
     ::oSQLHistorico:GoBottom()
     ::oDBBrowse2:PostMsg( WM_SETFOCUS )

     oSender:lEnabled:= .T.
     RETURN .T.
  ENDIF
  DO CASE
     CASE ::oRM_Ventas:nIndex==1
           Wait_On("Generando Factura Global de ventas cobradas en <EFECTIVO>..")
     CASE ::oRM_Ventas:nIndex==2
           Wait_On("Generando Factura Global de ventas cobradas con <TARJETA DÉBITO>..")
     CASE ::oRM_Ventas:nIndex==3
           Wait_On("Generando Factura Global de ventas cobradas con <TARJETA CRÉDITO>..")
     CASE ::oRM_Ventas:nIndex==4
           Wait_On("Generando Factura Global de ventas cobradas con <TARJETA>..")
     CASE ::oRM_Ventas:nIndex==5
           Wait_On("Generando Factura Global de <PROPINAS COBRADAS>..")
     CASE ::oRM_Ventas:nIndex==6
           Wait_On("Generando Factura Global de <VENTAS TOTALES>..")
  END CASE
  IF lNuevaFacturaGlobal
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

      oSQLFacturaGlobal:AddNew()
	   oSQLFacturaGlobal:id_empresa:= AppData:cIDCompany
	   oSQLFacturaGlobal:serie:= IF(::oSQLEmpresas:SERIE_FACTURA!=NIL .and. !Empty(::oSQLEmpresas:SERIE_FACTURA), ::oSQLEmpresas:SERIE_FACTURA, "" )
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         oSQLFacturaGlobal:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         oSQLFacturaGlobal:folio_factura:= StrZero(nFolioFactura,8)
      ENDIF
	   oSQLFacturaGlobal:estatus:= "P"
	   oSQLFacturaGlobal:vigente:= "S"
	   oSQLFacturaGlobal:send_email:= "N"
	   oSQLFacturaGlobal:tipo_comprobante:= "I"
	   oSQLFacturaGlobal:tipo_factura:= "Global"
	   oSQLFacturaGlobal:tipo_cfdi:= "Global"
	   oSQLFacturaGlobal:tipo_consumo:= "Global"
	   oSQLFacturaGlobal:factura_deldia:= ""
	   oSQLFacturaGlobal:tipo_impuesto:= "002"
	   oSQLFacturaGlobal:metodo_pago:= "PUE"
	   oSQLFacturaGlobal:uso_cfdi:= "S01"
   ELSE
      oSQLFacturaGlobal:Edit()
   ENDIF
   cFormaPago:= ::oCbxFormaPagoGlobal:aItems[::oCbxFormaPagoGlobal:nIndex]
   cFormaPago:= Left( cFormaPago, 2 )

   cNumeroMes:= ::oCbxNumeroMes:aItems[::oCbxNumeroMes:nIndex]
   cNumeroMes:= Left( cNumeroMes,2)

   cPeriocidad:= ::oCbxPeriocidad:aItems[::oCbxPeriocidad:nIndex]
   cPeriocidad:= Left(cPeriocidad,2)

   oSQLFacturaGlobal:numero_mes:= cNumeroMes
   oSQLFacturaGlobal:periocidad:= cPeriocidad
   IF ValType( ::oED_NumeroAnio:Value ) == "N"
      oSQLFacturaGlobal:numero_anio:= AllTrim(Str(::oED_NumeroAnio:Value))
   ELSE
      oSQLFacturaGlobal:numero_anio:= ::oED_NumeroAnio:Value
   ENDIF
	oSQLFacturaGlobal:fecha_factura:= ::oED_FechaFacturaGlobal:Value
	oSQLFacturaGlobal:hora_factura:= ::oNE_TimeFacturaGlobal:cTime
	oSQLFacturaGlobal:fecha_venta:= ::oED_FechaNotasVenta:Value
	oSQLFacturaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value
	oSQLFacturaGlobal:forma_pago:= ::oCbxFormaPagoGlobal:Cargo
	oSQLFacturaGlobal:cuenta_pago:= ""
	oSQLFacturaGlobal:condiciones_pago:= "CONTADO"
	oSQLFacturaGlobal:sumatoria:= ::oNE_SubTotalGlobal:Value
	oSQLFacturaGlobal:iva_porciento:= 0.00 // 160000
	oSQLFacturaGlobal:iva:= ::oNE_IVAGlobal:Value
	oSQLFacturaGlobal:total:= ::oNE_TotalGlobal:Value
	oSQLFacturaGlobal:total_venta:= ::oNE_TotalGlobal:Value

	oSQLFacturaGlobal:id_cliente:= ::oSQLClientes:id_cliente
	oSQLFacturaGlobal:rfc_cliente:= "XAXX010101000"
   oSQLFacturaGlobal:nom_cliente:= "VENTAS AL PUBLICO EN GENERAL"
   oSQLFacturaGlobal:dom_cliente:= ::oSQLClientes:domicilio
   oSQLFacturaGlobal:num_int_cliente:= ""
   oSQLFacturaGlobal:num_ext_cliente:= ""
   oSQLFacturaGlobal:col_cliente:= ::oSQLClientes:colonia
   oSQLFacturaGlobal:loc_cliente:= ::oSQLClientes:localidad
   oSQLFacturaGlobal:mun_cliente:= ::oSQLClientes:municipio
   oSQLFacturaGlobal:edo_cliente:= ::oSQLClientes:estado

   IF ::oBtnJalarKileado:Cargo == "Importadas"
      IF oSQLFacturaGlobal:FieldExist("factura_kilos")
         oSQLFacturaGlobal:factura_kilos:= "S"
      ENDIF
   ENDIF

   IF !Empty(::oSQLClientes:cod_postal) .AND. ::oSQLClientes:cod_postal!=NIL
      IF ::oSQLClientes:cod_postal!='0'
         oSQLFacturaGlobal:codpos_cliente:= ::oSQLClientes:cod_postal
      ELSE
         oSQLFacturaGlobal:codpos_cliente:= ::oSQLEmpresas:codpos
      ENDIF
   ELSE
      oSQLFacturaGlobal:codpos_cliente:= ::oSQLEmpresas:codpos
   ENDIF

   IF ::oCbxDetalleFolios:nIndex==1
      oSQLFacturaGlobal:notas:= ::oED_Concepto:Value
   ELSE
      oSQLFacturaGlobal:notas:= ::oED_DescripcionGlobal:Value
   ENDIF
   IF !Empty(::oED_FechaNVFinal:Value)
      oSQLFacturaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value
   ENDIF
   oSQLFacturaGlobal:Update()

   dFecha_Global:= oSQLFacturaGlobal:fecha_factura
   xFolio_Global:= oSQLFacturaGlobal:folio_factura
   cEmpresa_Global:= AppData:cIDCompany

   ::oSQLHistorico:Refresh()

   IF lNuevaFacturaGlobal
      WITH OBJECT ::oSQLDetalle
         :oDataSource := AppData:oMySQLMain
         :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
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
   ELSE
      WITH OBJECT ::oSQLDetalle
         :oDataSource := AppData:oMySQLMain
         :cSelect:= "SELECT * FROM facturas_detalle WHERE "+;
                    "id_empresa='"+::oSQLHistorico:id_empresa        +"' AND "+;
                    "folio_factura='"+::oSQLHistorico:folio_factura  +"' AND "+;
                    "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"'"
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
   ENDIF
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
      // ::oED_DescripcionGlobal:Value:= cFolios
      // ::oED_DescripcionGlobal:lEnabled:= .F.

      ::oED_Concepto:Value:= "Venta"
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= AppData:cIDCompany
      ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
      ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
      ::oSQLDetalle:id_item:= "PUB-00"
      ::oSQLDetalle:nom_item:= "Venta"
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
            IF ::oCbxIVAGlobal:nIndex==2
               nSubTotal:= aVentas[4] / 1.16
               nSubTotal:= Round( nSubTotal, 2 )
               nIva:= aVentas[4] - nSubTotal
               nImporte:= aVentas[4]
            ELSE
               nSubTotal:= aVentas[4]
               nIva:= 0.00
               nImporte:= aVentas[4]
            ENDIF
            ::oSQLDetalle:AddNew()
            ::oSQLDetalle:id_empresa:= AppData:cIDCompany
            ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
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
            ::oSQLDetalle:iva_importe:= nIva
            ::oSQLDetalle:descuento:= 0.00
            ::oSQLDetalle:subtotal_descuentos:= 0.00
            ::oSQLDetalle:total:= nImporte
            ::oSQLDetalle:Update()
            ProcessMessages()
         NEXT nn
      ELSE
         FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
            DO CASE
               CASE ::oRM_Ventas:nIndex==1
                    aVentas[8]:= aVentas[9]
               CASE ::oRM_Ventas:nIndex==2 .OR. ;
                    ::oRM_Ventas:nIndex==3 .OR. ;
                    ::oRM_Ventas:nIndex==4
                    IF aVentas[8]==0
                       aVentas[8]:= aVentas[9]
                    ELSE
                       IF aVentas[9] > 0
                          aVentas[8]:= aVentas[9]
                       ENDIF
                    ENDIF
               CASE ::oRM_Ventas:nIndex==6
                    IF aVentas[8]== 0
                       aVentas[8]:= aVentas[4]+aVentas[5]
                    ELSE
                       IF aVentas[9] > 0
                          aVentas[8]:= aVentas[9]
                       ENDIF
                    ENDIF
               CASE ::oRM_Ventas:nIndex==7
                    IF aVentas[8]== 0
                       aVentas[8]:= aVentas[9]
                    ELSE
                       IF aVentas[9] > 0
                          aVentas[8]:= aVentas[9]
                       ENDIF
                    ENDIF
            ENDCASE
            IF ::oCbxIVAGlobal:nIndex==2
               nSubTotal:= aVentas[8] / 1.16
               nSubTotal:= Round( nSubTotal, 2 )
               nIva:= aVentas[8] - nSubTotal
               nImporte:= aVentas[8]
            ELSE
               nSubTotal:= aVentas[8]
               nIva:= 0.00
               nImporte:= aVentas[8]
            ENDIF
            ::oSQLDetalle:AddNew()
            ::oSQLDetalle:id_empresa:= AppData:cIDCompany
            ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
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
                   oSQLVentas:folio_factura:= oSQLFacturaGlobal:folio_factura
                   oSQLVentas:tipo_factura:= "Global"
                   IF oSQLVentas:tot_facturado < oSQLVentas:tot_venta
                      oSQLVentas:tot_facturado:= oSQLVentas:tot_facturado + aVentas[8]
                   ELSE
                      oSQLVentas:tot_facturado:= aVentas[8]
                   ENDIF
                   oSQLVentas:UpDate()
                ENDIF
                cSQLQuery:= "SELECT * FROM mesas_formas_pago WHERE "+;
                            "folio_venta='" + AllTrim(Str(aVentas[2])) + "' AND " + ;
                            "fecha_venta='" + cFechaDeVenta + "'"
                oSQLOtrosPagos:= AppData:oDSOreGTouch:Query( cSQLQuery )
                oSQLOtrosPagos:Open()
                oSQLOtrosPagos:= AppData:oDSOreGTouch:Query( cSQLQuery )
                oSQLOtrosPagos:nCursorLocation:= adUseClient
                oSQLOtrosPagos:nCursorType:= adOpenDynamic
                oSQLOtrosPagos:nLockType:= adLockOptimistic
                oSQLOtrosPagos:Open()
                IF oSQLOtrosPagos:RecCount() > 0
                   oSQLOtrosPagos:Edit()
                   IF oSQLOtrosPagos:tot_efectivo>0
                      oSQLOtrosPagos:tot_facturado:= oSQLOtrosPagos:tot_efectivo
                   ENDIF
                   IF oSQLOtrosPagos:tot_tarjetas>0
                      oSQLOtrosPagos:tot_facturado:= oSQLOtrosPagos:tot_tarjetas
                   ENDIF
                   IF oSQLOtrosPagos:tot_transfer>0
                      oSQLOtrosPagos:tot_facturado:= oSQLOtrosPagos:tot_transfer
                   ENDIF
                   oSQLOtrosPagos:UpDate()
                ENDIF
                oSQLOtrosPagos:= NIL
            ENDIF
            oSQLVentas:=NIL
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
   IF ::oSQLEmpresas:path_filexml!=NIL
      IF HB_DirExists( AllTrim(::oSQLEmpresas:path_filexml) )
         cDirXML:= AllTrim(::oSQLEmpresas:path_filexml)
      ELSE
         cDirXML:= SetGetDirXML( cMES_ANIO )
      ENDIF
   ELSE
      cDirXML:= SetGetDirXML( cMES_ANIO )
   ENDIF
   // cDirXML:= SetGetDirXML( cMES_ANIO )
   cFileVentas:= cDirXML + "\" + ;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( oSQLFacturaGlobal:FOLIO_FACTURA ) + ".VTA"

   cFilePropinas:= cDirXML + "\" + ;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( oSQLFacturaGlobal:FOLIO_FACTURA ) + ".PRO"

   ft_SaveArr( ::oBrwNotasDeVenta:aArrayData, cFileVentas, @nErrorCode )
   ft_SaveArr( ::oBrwPropinas:aArrayData, cFilePropinas, @nErrorCode )
   IF cTipoSoftware=="OT"  // 4377
      Wait_Off()
      Wait_On("Actualizando ventas facturadas")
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
            Wait_Off()
            MsgStop( "Ha ocurrido un Error en el Servidor..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            ::oTimerCount:Enable()
            ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
            ::oFolderPage3:lEnabled:= .F.
            ::oTabCtrl:nIndex:= 1
            ::oBrwNotasDeVenta:Zap()
            ::oBrwPropinas:Zap()
            oSender:lEnabled:= .T.
            ::oDBBrowse2:SetFocus(.T.)
            RETURN .T.
      END SEQUENCE
      Wait_Off()
   ELSE
   ENDIF
   oSQLFacturaGlobal:Close()
   oSQLFacturaGlobal:= NIL

   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :Close()
      :cSelect:= "SELECT * FROM facturas_detalle WHERE "+;
                 "id_empresa='" + AppData:cIDCompany +"' AND "+;
                 "folio_factura='"+xFolio_Global  +"' AND "+;
                 "fecha_factura='"+DToS(dFecha_Global)+"'"
      :lOpen:= .T.
      IF !:lOpen
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   ::CalculaTotalGlobal(.T.)
   ::oSQLDetalle:Close()
   Wait_Off()
   oSender:lEnabled:= .T.
   ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
   ::oFolderPage3:lEnabled:= .F.
   ::oBrwNotasDeVenta:Zap()
   ::oBrwPropinas:Zap()

   ::oTabCtrl:nIndex:= 1

   IF lNuevaFacturaGlobal
      ::oBtnEjecutar:Click()
      ::oTimerCount:Enable()
      ::oSQLHistorico:GoBottom()
   ELSE
      ::oTimerCount:Enable()
      ::oSQLHistorico:RefreshCurrent()
   ENDIF
   ::oDBBrowse2:PostMsg( WM_SETFOCUS )

RETURN Nil

  // ec9119534f    modem primavera
//------------------------------------------------------------------------------
METHOD CalculaTotalGlobal( lGrabarTotales ) CLASS TFormHanasho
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
METHOD BrwPropinasColumn4PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormHanasho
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
METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormHanasho
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]>0
     IF !::oBrwNotasDeVenta:IsMultipleEdit() .and. !lCanceled
         ::oBrwNotasDeVenta:SetValue( 6, Value )
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit ) CLASS TFormHanasho
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]=0
     RETURN .F.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags ) CLASS TFormHanasho
  LOCAL aTotales,aVentas

  IF nKey== VK_DELETE
     aTotales:= {0,0}
     IF MsgYesNo( "ESTÁ SEGURO DE ELIMINAR LA VENTA?", "Borrar Venta CFDI 4.0" )
        Wait_On("Actualizando relación de folios y totales", "CFDI 4.0")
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

        Wait_Off()
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPropinasKeyDown( oSender, nKey, nFlags ) CLASS TFormHanasho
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
METHOD ModImprimirFormato( oSender ) CLASS TFormHanasho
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
METHOD PrinterCFDI_Rollo( oSender, oNextCtl ) CLASS TFormHanasho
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
   IF ::oSQLEmpresas:path_filexml!=NIL
      IF HB_DirExists( AllTrim(::oSQLEmpresas:path_filexml) )
         cDirXML:= AllTrim(::oSQLEmpresas:path_filexml)
      ELSE
         cDirXML:= SetGetDirXML( cMes_Anio )
      ENDIF
   ELSE
      cDirXML:= SetGetDirXML( cMES_ANIO )
   ENDIF
  // cDirXML:= SetGetDirXML( cMES_ANIO )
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

  cRegimenFiscal:= ::oSQLEmpresas:regimen_fiscal+" "+cRegimen
  IF cRegimenFiscal=NIL
     cRegimenFiscal:= ""
  ENDIF
  cRegimenReceptor:= ""
  IF ::oSQLHistorico:regimen_receptor!=NIL
     cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                 "id_regimen='" + ::oSQLHistorico:regimen_receptor + "'"
     cRegimenReceptor:= AppData:oMySQLMain:QueryValue( cSQLQuery )
     cRegimenReceptor:= ::oSQLHistorico:regimen_receptor+" "+cRegimenReceptor
     IF cRegimenReceptor=NIL
        cRegimenReceptor:= ""
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='" + ::oSQLHistorico:uso_cfdi + "'"
  cUsoCFDI:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  cUsoCFDI:= ::oSQLHistorico:uso_cfdi+" "+cUsoCFDI
  IF cUsoCFDI=NIL
     cUsoCFDI:= ""
  ENDIF

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='" + AllTrim(::oSQLHistorico:forma_pago) + "'"
  cFormasPago:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  cFormasPago:= ::oSQLHistorico:forma_pago+" "+cFormasPago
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
  oFR:PreviewOptions:SetModal(.T.)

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
METHOD PrinterCFDI_Carta( oSender, oNextCtl ) CLASS TFormHanasho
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
   IF ::oSQLEmpresas:path_filexml!=NIL
      IF HB_DirExists( AllTrim(::oSQLEmpresas:path_filexml) )
         cDirXML:= AllTrim(::oSQLEmpresas:path_filexml)
      ELSE
         cDirXML:= SetGetDirXML( cMes_Anio )
      ENDIF
   ELSE
      cDirXML:= SetGetDirXML( cMES_ANIO )
   ENDIF
  // cDirXML:= SetGetDirXML( cMES_ANIO )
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
METHOD BrwNotasDeVentaClick( oSender, nKeys, nCol, nRow ) CLASS TFormHanasho
   ::oNE_SubTotalGlobal:lEnabled:= .F.
   ::oNE_IvaGlobal:lEnabled:= .F.
   ::oNE_TotalGlobal:lEnabled:= .F.
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
RETURN Nil

//------------------------------------------------------------------------------
METHOD CopyFolioFactura() CLASS TFormHanasho

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:folio_factura )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormHanasho

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:uuid )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormHanasho

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:rfc_cliente )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearComplementoPago() CLASS TFormHanasho

  IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
     // ::AddFacturaPagos(444)
  ELSE
     ::Generar_PDF(77)
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosFiscales() CLASS TFormHanasho
  LOCAL lDatosFiscales,cFormaDePago,cMetodoDePago,cTipoImpuesto,cUsoCFDI,cRegimenReceptor
  LOCAL cTipoComprobante,cSQLQuery,nItem,cNumeroMes,cPeriocidad,cNumeroAnio,nn

  ::oTimerCount:Stop()
  lDatosFiscales:= .F.
  WITH OBJECT TFormABCDatosFiscales():New(Self)
       FOR nn:= 1 to Len( :oCbxPeriocidadGenerico:aItems )
           IF ::oSQLHistorico:periocidad!=NIL .and. !Empty( ::oSQLHistorico:periocidad )
              IF Left( :oCbxPeriocidadGenerico:aItems[nn], 2 )==ALLTRIM( ::oSQLHistorico:periocidad )
                 :oCbxPeriocidadGenerico:nIndex:= nn
              ENDIF
           ENDIF
       NEXT
       FOR nn:= 1 TO Len(:oCbxMesGenerico:aItems)
           IF ::oSQLHistorico:numero_mes!=NIL .and. !Empty( ::oSQLHistorico:numero_mes )
              IF Left(:oCbxMesGenerico:aItems[nn],2)==StrZero( Month(Date()),2)
                 :oCbxMesGenerico:nIndex:= nn
              ENDIF
           ENDIF
       NEXT
       IF ::oSQLHistorico:numero_anio!=NIL .and. !Empty( ::oSQLHistorico:numero_anio )
          IF :oED_YearGenerico:value== StrZero( Year( Date() ),4)
             :oED_YearGenerico:Value:= ::oSQLHistorico:numero_anio
          ENDIF
       ELSE
          :oED_YearGenerico:Value:= Year( Date() )
       ENDIF

       :oBV_Generico:lEnabled:= .F.
       :oCbxPeriocidadGenerico:lEnabled:= .F.
       :oCbxMesGenerico:lEnabled:= .F.
       :oED_YearGenerico:lEnabled:= .F.
       :oNE_FolioFactura:Value:= ::oSQLHistorico:folio_factura
       :oED_FechaFactura:Value:= ::oSQLHistorico:fecha_factura
       :oED_FechaFactura:lReadOnly:= .T.
       :oNE_HoraFactura:Value:= ::oSQLHistorico:hora_factura
       :oED_FormaDePago:Value:= ::oSQLHistorico:forma_pago
       :oED_MetodoDePago:Value:= ::oSQLHistorico:metodo_pago
       :oED_TipoImpuesto:Value:= ::oSQLHistorico:tipo_impuesto
       :oED_UsoCFDI:Value:= ::oSQLHistorico:uso_cfdi
       :oED_Regimen:Value:= ::oSQLHistorico:regimen_receptor
       :ShowModal()
       IF :nModalResult == mrYES
          cNumeroMes:= :oCbxMesGenerico:aItems[:oCbxMesGenerico:nIndex]
          cNumeroMes:= Left( cNumeroMes,2)
          cPeriocidad:= :oCbxPeriocidadGenerico:aItems[:oCbxPeriocidadGenerico:nIndex]
          cPeriocidad:= Left(cPeriocidad,2)
          IF :oED_YearGenerico:Value==0
             :oED_YearGenerico:Value:= Year( Date() )
          ENDIF
          cNumeroAnio:= AllTrim(Str(:oED_YearGenerico:Value))

          cTipoComprobante:= :cTipoComprobante
          cFormaDePago:= :oED_FormaDePago:Value
          cMetodoDePago:= :oED_MetodoDePago:Value
          cTipoImpuesto:= :oED_TipoImpuesto:Value
          cUsoCFDI:= :oED_UsoCFDI:Value
          cRegimenReceptor:= :oED_Regimen:Value

          cNumeroMes:= :oCbxMesGenerico:aItems[:oCbxMesGenerico:nIndex]
          cNumeroMes:= Left( cNumeroMes,2)
          cPeriocidad:= :oCbxPeriocidadGenerico:aItems[:oCbxPeriocidadGenerico:nIndex]
          cPeriocidad:= Left(cPeriocidad,2)
          IF :oED_YearGenerico:Value==0
             :oED_YearGenerico:Value:= Year( Date() )
          ENDIF
          cNumeroAnio:= AllTrim(Str(:oED_YearGenerico:Value))

          lDatosFiscales:= .T.
       ENDIF
  END WITH
  ::SetFocus(.T.)
  IF lDatosFiscales
      cSQLQuery:= "UPDATE facturas_historico SET "+;
                  "tipo_comprobante='" + cTipoComprobante + "'," +;
                  "forma_pago='"       + cFormaDePago     + "'," +;
                  "metodo_pago='"      + cMetodoDePago    + "'," +;
                  "tipo_impuesto="     + cTipoImpuesto    + "'," +;
                  "uso_cfdi='"         + cUsoCFDI         + "'," +;
                  "periocidad='"       + cPeriocidad      + "'," +;
                  "numero_anio='"      + cNumeroAnio      + "'," +;
                  "numero_mes='"       + cNumeroMes       + "'," +;
                  "regimen_receptor='" + cRegimenReceptor + "' " +;
                  "WHERE folio_factura='" + ::oSQLHistorico:folio_factura       +"' AND "+;
                  "fecha_factura='"       + DToS(::oSQLHistorico:fecha_factura) +"' AND "+;
                  "estatus='P'"
      IF AppData:oMySQLMain:Execute(cSQLQuery)
         MsgStop("DATOS ACTUALIZADOS!...")
      ELSE
         MsgStop(AppData:oMySQLMain:LastError() )
      ENDIF
      ::oSQLHistorico:Refresh()
  ENDIF
  ::oTimerCount:Enable()

  RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormHanasho
  LOCAL cSQLQuery,lEditarCliente,cFolioFactura,dFechaFactura,cID_Cliente,cRFC_Cliente
  LOCAL cNombreCliente,oSQLCliente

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
         cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
                     "folio_factura='" + cFolioFactura       +"' AND "+;
                     "fecha_factura='" + DToS(dFechaFactura) +"' AND "+;
                     "estatus='P'"
         oSQLCliente:= AppData:oMySQLMain:Query( cSQLQuery )
         oSQLCliente:nCursorLocation:= adUseClient
         oSQLCliente:nCursorType:= adOpenDynamic
         oSQLCliente:nLockType:= adLockOptimistic
         oSQLCliente:oPen()

         oSQLCliente:Edit()
         oSQLCliente:id_cliente:= ::oSQLClientes:id_cliente
         oSQLCliente:rfc_cliente:= ::oSQLClientes:nif
         oSQLCliente:nom_cliente:=::oSQLClientes:nombre_cliente
         oSQLCliente:dom_cliente:=IF(::oSQLClientes:domicilio!=NIL,AllTrim(::oSQLClientes:domicilio),"..")
         oSQLCliente:col_cliente:=IF(::oSQLClientes:colonia!=NIL,::oSQLClientes:colonia,"..")
         oSQLCliente:codpos_cliente:=IF(::oSQLClientes:cod_postal!=NIL,::oSQLClientes:cod_postal,"..")
         oSQLCliente:loc_cliente:=IF(::oSQLClientes:localidad!=NIL,::oSQLClientes:localidad,"..")
         oSQLCliente:mun_cliente:=IF(::oSQLClientes:municipio!=NIL,AllTrim(::oSQLClientes:municipio),"..")
         oSQLCliente:edo_cliente:=IF(::oSQLClientes:estado!=NIL,::oSQLClientes:estado,"..")
         oSQLCliente:pais_cliente:=IF(::oSQLClientes:pais!=NIL,::oSQLClientes:pais,"..")
         oSQLCliente:uso_cfdi:=::oSQLClientes:uso_cfdi
         oSQLCliente:regimen_receptor:= ::oSQLClientes:regimen_fiscal
         oSQLCliente:UpDate()

         ::oSQLHistorico:Refresh()
         ::oSQLClientes:Close()
      ENDIF
  ENDIF
  ::oTimerCount:Enable()

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDomicilioCliente() CLASS TFormHanasho
  LOCAL cSQLQuery,lEditarCliente,cFolioFactura,dFechaFactura,cID_Cliente,cRFC_Cliente

  ::oTimerCount:Stop()
  lEditarCliente:= .F.
  cFolioFactura:= ::oSQLHistorico:folio_factura
  dFechaFactura:= ::oSQLHistorico:fecha_factura
  WITH OBJECT TAbcClientes():New(Self)
       :lBuscarCliente:= .T.
       :oClave:lEnabled:= .F.
       :oBevel5:lEnabled:= .F.
       :oBevel7:lEnabled:= .F.
       :oBevel9:lEnabled:= .F.
       :oBevel11:lEnabled:= .F.
       :oED_RFC:lEnabled:= .F.
       :oED_CodPos:lEnabled:= .F.
       :oED_Nombre:lEnabled:= .F.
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
                     "dom_cliente='"   + IF(::oSQLClientes:domicilio!=NIL,AllTrim(::oSQLClientes:domicilio),"..")  + "',"+;
                     "col_cliente='"   + IF(::oSQLClientes:colonia!=NIL,::oSQLClientes:colonia,"..")    + "',"+;
                     "loc_cliente='"   + IF(::oSQLClientes:localidad!=NIL,::oSQLClientes:localidad,"..") + "',"+;
                     "mun_cliente='"   + IF(::oSQLClientes:municipio!=NIL,AllTrim(::oSQLClientes:municipio),"..") + "',"+;
                     "edo_cliente='"   + IF(::oSQLClientes:estado!=NIL,::oSQLClientes:estado,"..")    + "',"+;
                     "pais_cliente='"  + IF(::oSQLClientes:pais!=NIL,::oSQLClientes:pais,"..")      + "',"+;
                     "WHERE folio_factura='" + cFolioFactura       +"' AND "+;
                     "fecha_factura='"       + DToS(dFechaFactura) +"'"
         AppData:oMySQLMain:Execute(cSQLQuery)
         ::oSQLHistorico:Refresh()
         ::oSQLClientes:Close()
      ENDIF
  ENDIF
  ::oTimerCount:Enable()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ToolBarItem2Click( oSender ) CLASS TFormHanasho

   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .F.
   ::AddFactura()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxDetalleFoliosChange( oSender, nIndex, nOldIndex ) CLASS TFormHanasho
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
METHOD CbxIVAChange( oSender, nIndex, nOldIndex ) CLASS TFormHanasho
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
METHOD RM_VentasChange( oSender, nIndex, nOldIndex ) CLASS TFormHanasho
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
           Wait_On("Filtrando ventas en Efectivo..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,4]>0
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oCbxFormaPagoGlobal:nIndex:= 1
           ::oCbxFormaPagoGlobal:Cargo:= "01"
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-00"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL EN "+;
                          "EFECTIVO, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
          ::oFP_Cash:lEnabled:= .T.
          ::aBrwVentasEfectivo:SetFocus(.T.)
     CASE nIndex==2
           Wait_On("Filtrando ventas con Tarjetas de Débito..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,6]="Debito"
                  AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-01"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON "+;
                          "TARJETA DE DEBITO, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
           ::oCbxFormaPagoGlobal:nIndex:= 18
           ::oCbxFormaPagoGlobal:Cargo:= "28"
           ::oFP_Debito:lEnabled:= .T.
           ::aBrwVentasDebito:SetFocus(.T.)
     CASE nIndex==3
           Wait_On("Filtrando ventas con Tarjetas de Crédito..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,6]="Credito"
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-02"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON "+;
                          "TARJETA DE CREDITO, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
           ::oCbxFormaPagoGlobal:nIndex:= 4
           ::oCbxFormaPagoGlobal:Cargo:= "04"
           ::oFP_Credito:lEnabled:= .T.
           ::aBrwVentasCredito:SetFocus(.T.)
     CASE nIndex==4
           Wait_On("Filtrando ventas con Tarjetas..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,5] > 0
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-03"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON "+;
                          "TARJETAS DE DEBITO y CREDITO, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
           ::oCbxFormaPagoGlobal:nIndex:= 22
           ::oCbxFormaPagoGlobal:Cargo:= "99"

     CASE oSender:nIndex==5
          ::oNE_ClaveItemGlobal:Value:= "GLOBAL-05"
          ::oED_DescripcionGlobal:Value:= "PROPINAS DE "+;
                          "TARJETAS DE DEBITO y CREDITO, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
          ::oCbxFormaPagoGlobal:nIndex:= 22
          ::oCbxFormaPagoGlobal:Cargo:= "99"

     CASE oSender:nIndex==6
          Wait_On("Todas las ventas..", "CFDI 4.0")
          ::oBrwNotasDeVenta:aArrayData:= ::aSales
          ::oNE_ClaveItemGlobal:Value:= "GLOBAL-06"
          ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL, "+;
                          "SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
          ::oCbxFormaPagoGlobal:nIndex:= 22
          ::oCbxFormaPagoGlobal:Cargo:= "99"

     CASE oSender:nIndex==7
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,7]>0
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-07"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON "+;
                          "TRANSFERNCIA ElECTRONICA, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
          ::oCbxFormaPagoGlobal:nIndex:= 3
          ::oCbxFormaPagoGlobal:Cargo:= "03"
          ::oFP_Transfer:lEnabled:= .T.
          ::aBrwTransfer:SetFocus(.T.)

  END CASE
  aTotales:= {0,0,0,0}
  IF oSender:nIndex!=5
     ::oBrwNotasDeVenta:Refresh(.T.)
     FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
         DO CASE
            CASE nIndex==1
                 IF ::oCbxIVAGlobal:nIndex==1
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9]
                       nIva:= 0
                       nImporte:= aVentas[9]
                    ELSE
                       nSubTotal:= aVentas[4]
                       nIva:= 0
                       nImporte:= aVentas[4]
                    ENDIF
                 ELSE
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9] / 1.16
                       nIva:= aVentas[9] - nSubTotal
                       nImporte:= aVentas[9]
                    ELSE
                       nSubTotal:= aVentas[4] / 1.16
                       nIva:= aVentas[4] - nSubTotal
                       nImporte:= aVentas[4]
                    ENDIF
                 ENDIF
            CASE nIndex==2 .OR. nIndex==3 .OR. nIndex==4
                 IF ::oCbxIVAGlobal:nIndex==1
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9]
                       nIva:= 0
                       nImporte:= aVentas[9]
                    ELSE
                       nSubTotal:= aVentas[5]
                       nIva:= 0
                       nImporte:= aVentas[5]
                    ENDIF
                 ELSE
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9] / 1.16
                       nIva:= aVentas[9] - nSubTotal
                       nImporte:= aVentas[9]
                    ELSE
                       nSubTotal:= aVentas[5] / 1.16
                       nIva:= aVentas[5] - nSubTotal
                       nImporte:= aVentas[5]
                    ENDIF
                 ENDIF
            CASE nIndex==6
                 IF ::oCbxIVAGlobal:nIndex==1
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9]
                       nIva:= 0
                       nImporte:= aVentas[9]
                    ELSE
                       nSubTotal:= aVentas[5]+aVentas[4]
                       nIva:= 0
                       nImporte:= aVentas[5]+aVentas[4]
                    ENDIF
                 ELSE
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9] / 1.16
                       nIva:= aVentas[9] - nSubTotal
                       nImporte:= aVentas[9]
                    ELSE
                       nSubTotal:= (aVentas[5]+aVentas[4]) / 1.16
                       nIva:= (aVentas[5]+aVentas[4]) - nSubTotal
                       nImporte:= aVentas[5]+aVentas[4]
                    ENDIF
                 ENDIF
            CASE nIndex==7
                 IF ::oCbxIVAGlobal:nIndex==1
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9]
                       nIva:= 0
                       nImporte:= aVentas[9]
                    ELSE
                       nSubTotal:= aVentas[7]
                       nIva:= 0
                       nImporte:= aVentas[7]
                    ENDIF
                 ELSE
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9] / 1.16
                       nIva:= aVentas[9] - nSubTotal
                       nImporte:= aVentas[9]
                    ELSE
                       nSubTotal:= aVentas[7] / 1.16
                       nIva:= aVentas[7] - nSubTotal
                       nImporte:= aVentas[7]
                    ENDIF
                 ENDIF
         ENDCASE
         aTotales[1]+= aVentas[4]
         aTotales[2]+= aVentas[5]
         aTotales[3]+= aVentas[7]
         aTotales[4]+= aVentas[9]
         ::oNE_SubTotalGlobal:Value+= nSubTotal
         ::oNE_IvaGlobal:Value+= nIva
         ::oNE_TotalGlobal:Value+=nImporte
     NEXT
     ::oBrwNotasDeVenta:aCols[4]:cFooter:= Transform( aTotales[1], "9,999,999.99" )
     ::oBrwNotasDeVenta:aCols[5]:cFooter:= Transform( aTotales[2], "9,999,999.99" )
     ::oBrwNotasDeVenta:aCols[7]:cFooter:= Transform( aTotales[3], "9,999,999.99" )
     ::oBrwNotasDeVenta:aCols[9]:cFooter:= Transform( aTotales[4], "9,999,999.99" )
  ELSE
     nLenArray:= Len(::oBrwPropinas:aArrayData)
     ::oNE_NoIdentificacion:Value:= "PUB-00"
     FOR EACH aVentas IN ::oBrwPropinas:aArrayData
           IF ::oCbxIVAGlobal:nIndex==1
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
  Wait_Off()
  // ::oED_DescripcionGlobal:Value:= SubStr(::oED_DescripcionGlobal:Value,1,Len(::oED_DescripcionGlobal:Value)-1)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ReportesDeFacturas(nItem) CLASS TFormHanasho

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
METHOD ToolBarItem18Click( oSender ) CLASS TFormHanasho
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
METHOD BtnExcelClick( oSender ) CLASS TFormHanasho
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

  Wait_On( "Importando datos de excel")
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
  Wait_Off()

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
      IF ::oCbxIVAGlobal:nIndex==1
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
  ::aTransfer:= AClone( ::oBrwNotasDeVenta:aArrayData )

  ::oBrwNotasDeVenta:Refresh(.T.)
  MsgAlert("DATOS IMPORTADOS")

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn4Edit( oSender, Value, lMultiEdit ) CLASS TFormHanasho

  IF ::oCbxTipoConsumo:Value == "Cafe"
     IF !::oSQLDetalle:lOnEdit() .AND. !::oSQLDetalle:lOnAppend()
        ::oSQLDetalle:Edit()
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn4Exit( oSender, oGridEdit, oNextCtl ) CLASS TFormHanasho
  IF ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:UpDate()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn4PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormHanasho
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
                  "folio_venta='" + AllTrim( Str(::oED_FolioVenta:Value) ) + "' AND " + ;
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
                     "folio_venta='" + AllTrim( Str(::oED_FolioVenta:Value) ) + "' AND " + ;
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
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD ReFacturarVenta() CLASS TFormHanasho
  LOCAL oSQLPagos,cSQLQuery,lPedirFormaPago,nLenFields,nField,cNameField,nReglon
  LOCAL nPosField,cValor

  lPedirFormaPago:= .F.

  cSQLQuery:= "UPDATE mesas_formas_pago SET tot_facturado='0' WHERE " + ;
              "id_empresa='"+::oSQLMesas:id_empresa+"' AND "+;
              "fecha_venta='"+DToS(::oSQLMesas:fecha_venta)+"' AND "+;
              "folio_venta='"+AllTrim(str(::oSQLMesas:folio_venta))+"' AND "+;
              "folio_unique='"+AllTrim(str(::oSQLMesas:id_unique))+"'"
  AppData:oDSOreGTouch:Execute( cSQLQuery )

  cSQLQuery:= "UPDATE mesas_historico "+;
              "SET tot_facturado='0',id_cliente='' WHERE " + ;
              "folio_venta='" + AllTrim( Str(::oED_FolioVenta:Value) ) + "' AND " + ;
              "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
  AppData:oDSOreGTouch:Execute( cSQLQuery )

  ::oSQLMesas:RefreshCurrent()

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
        ::oED_FormaDePago:Value:= "28"
        ::oED_FormaDePago:lEnabled:= .F.
     ELSEIF ::oSQLMesas:tipo_tarjeta=="Credito"
        ::oED_FormaDePago:Value:= "04"
        ::oED_FormaDePago:lEnabled:= .F.
     ELSEIF ::oSQLMesas:tot_cheque > 0
        ::oED_FormaDePago:Value:= "02"
        ::oED_FormaDePago:lEnabled:= .F.
     ELSEIF ::oSQLMesas:tot_transfer > 0
        ::oED_FormaDePago:Value:= "03"
        ::oED_FormaDePago:lEnabled:= .F.
     ELSE
        ::oED_FormaDePago:Value:= "01"
        ::oED_FormaDePago:lEnabled:= .F.
     ENDIF
     cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
                 "id_formaspago='"+::oED_FormaDePago:value+"'"
     cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
     ::oNE_FormaDePago:Value:= cValor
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
                   ::oMemDSPagos:tot_transfer, ;
                   0, ;
                   "N", ;
                   IF( !Empty(::oMemDSPagos:tipo_tarjeta),;
                        ::oMemDSPagos:tipo_tarjeta, ;
                        ::oMemDSPagos:forma_pago), ;
                   ::oMemDSPagos:tot_facturado, ;
                   ::oMemDSPagos:id_pago } )
           ::oMemDSPagos:Skip()
        ENDDO
        :ShowModal()
        IF :nModalResult==mrOK
           FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
               IF :oBrwPagosTiques:aArrayData[nReglon,7]=="S"
                  IF :oBrwPagosTiques:aArrayData[nReglon,3]>0 // EFECTIVO
                     ::oED_FormaDePago:Value:= "01"
                     ::oED_FormaDePago:lEnabled:= .F.
                     ::oED_PropinaDeTarjeta:Value:= 0
                     ::oED_ComisionTarjeta:Value:= 0
                     ::oED_PropinaDeTarjeta:lEnabled:= .F.
                     ::oED_ComisionTarjeta:lEnabled:= .F.
                  ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0 // TARJETAS
                     IF :oBrwPagosTiques:aArrayData[nReglon,8]=="Debito"
                        ::oED_FormaDePago:Value:= "28"
                        ::oED_FormaDePago:lEnabled:= .F.
                     ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                        ::oED_FormaDePago:Value:= "04"
                        ::oED_FormaDePago:lEnabled:= .F.
                     ENDIF
                  ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // TRANSFERENCIAS
                     ::oED_FormaDePago:Value:= "03"
                     ::oED_FormaDePago:lEnabled:= .F.
                  ENDIF
                  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
                              "id_formaspago='"+::oED_FormaDePago:value+"'"
                  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                  ::oNE_FormaDePago:Value:= cValor

                  ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,6]
                  ::oED_TotalVentaOG:SetFocus(.T.)
                  ::oMemDSPagos:GoTop()
                  DO WHILE !::oMemDSPagos:EoF()
                     IF :oBrwPagosTiques:aArrayData[nReglon,10]==::oMemDSPagos:id_pago
                        ::oMemDSPagos:Edit()
                        ::oMemDSPagos:tot_facturado:= ::oMemDSPagos:tot_facturado + :oBrwPagosTiques:aArrayData[nReglon,6]
                        ::oMemDSPagos:nombre_mesero:= "*FACTURAR*"
                        ::oMemDSPagos:UpDate()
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
METHOD ReFacturarVenta_ISR() CLASS TFormHanasho
  LOCAL oSQLPagos,cSQLQuery,lPedirFormaPago,nLenFields,nField,cNameField,nReglon
  LOCAL nPosField,cValor

  lPedirFormaPago:= .F.

  cSQLQuery:= "UPDATE mesas_formas_pago SET tot_facturado='0' WHERE " + ;
              "id_empresa='"+::oSQLMesas:id_empresa+"' AND "+;
              "fecha_venta='"+DToS(::oSQLMesas:fecha_venta)+"' AND "+;
              "folio_venta='"+AllTrim(str(::oSQLMesas:folio_venta))+"' AND "+;
              "folio_unique='"+AllTrim(str(::oSQLMesas:id_unique))+"'"
  AppData:oDSOreGTouch:Execute( cSQLQuery )

  cSQLQuery:= "UPDATE mesas_historico "+;
              "SET tot_facturado='0',id_cliente='' WHERE " + ;
              "folio_venta='" + AllTrim( Str(::oED_FolioVenta:Value) ) + "' AND " + ;
              "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
  AppData:oDSOreGTouch:Execute( cSQLQuery )

  ::oSQLMesas:RefreshCurrent()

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
        ::oED_FormaDePago:Value:= "28"
        ::oED_FormaDePago:lEnabled:= .F.
     ELSEIF ::oSQLMesas:tipo_tarjeta=="Credito"
        ::oED_FormaDePago:Value:= "04"
        ::oED_FormaDePago:lEnabled:= .F.
     ELSEIF ::oSQLMesas:tot_cheque > 0
        ::oED_FormaDePago:Value:= "02"
        ::oED_FormaDePago:lEnabled:= .F.
     ELSEIF ::oSQLMesas:tot_transfer > 0
        ::oED_FormaDePago:Value:= "03"
        ::oED_FormaDePago:lEnabled:= .F.
     ELSE
        ::oED_FormaDePago:Value:= "01"
        ::oED_FormaDePago:lEnabled:= .F.
     ENDIF
     cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
                 "id_formaspago='"+::oED_FormaDePago:value+"'"
     cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
     ::oNE_FormaDePago:Value:= cValor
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
                   ::oMemDSPagos:tot_transfer, ;
                   0, ;
                   "N", ;
                   IF( !Empty(::oMemDSPagos:tipo_tarjeta),;
                        ::oMemDSPagos:tipo_tarjeta, ;
                        ::oMemDSPagos:forma_pago), ;
                   ::oMemDSPagos:tot_facturado, ;
                   ::oMemDSPagos:id_pago } )
           ::oMemDSPagos:Skip()
        ENDDO
        :ShowModal()
        IF :nModalResult==mrOK
           FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
               IF :oBrwPagosTiques:aArrayData[nReglon,7]=="S"
                  IF :oBrwPagosTiques:aArrayData[nReglon,3]>0 // EFECTIVO
                     ::oED_FormaDePago:Value:= "01"
                     ::oED_FormaDePago:lEnabled:= .F.
                     ::oED_PropinaDeTarjeta:Value:= 0
                     ::oED_ComisionTarjeta:Value:= 0
                     ::oED_PropinaDeTarjeta:lEnabled:= .F.
                     ::oED_ComisionTarjeta:lEnabled:= .F.
                  ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0 // TARJETAS
                     IF :oBrwPagosTiques:aArrayData[nReglon,8]=="Debito"
                        ::oED_FormaDePago:Value:= "28"
                        ::oED_FormaDePago:lEnabled:= .F.
                     ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                        ::oED_FormaDePago:Value:= "04"
                        ::oED_FormaDePago:lEnabled:= .F.
                     ENDIF
                  ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // TRANSFERENCIAS
                     ::oED_FormaDePago:Value:= "03"
                     ::oED_FormaDePago:lEnabled:= .F.
                  ENDIF
                  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
                              "id_formaspago='"+::oED_FormaDePago:value+"'"
                  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                  ::oNE_FormaDePago:Value:= cValor

                  ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,6]
                  ::oED_TotalVentaOG:SetFocus(.T.)
                  ::oMemDSPagos:GoTop()
                  DO WHILE !::oMemDSPagos:EoF()
                     IF :oBrwPagosTiques:aArrayData[nReglon,10]==::oMemDSPagos:id_pago
                        ::oMemDSPagos:Edit()
                        ::oMemDSPagos:tot_facturado:= ::oMemDSPagos:tot_facturado + :oBrwPagosTiques:aArrayData[nReglon,6]
                        ::oMemDSPagos:nombre_mesero:= "*FACTURAR*"
                        ::oMemDSPagos:UpDate()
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
METHOD SeguirFacturandoVariosPagos(oSQLPagos) CLASS TFormHanasho
  LOCAL cSQLQuery,nLenFields,cNameField,nPosField,nReglon,nSaldoIndex
  LOCAL oSQLEmitidas,lFacturaSaldo,nField,nFacturar,cValor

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
               "folio_venta='" + AllTrim( Str(::oED_FolioVenta:Value) ) + "' AND " + ;
               "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
  oSQLEmitidas:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLEmitidas:nCursorLocation:= adUseClient
  oSQLEmitidas:nCursorType:= adOpenDynamic
  oSQLEmitidas:nLockType:= adLockOptimistic
  oSQLEmitidas:Open()
  lFacturaSaldo:= .F.
  nSaldoIndex:= 1
  WITH OBJECT TFormCuentaFacturada()
       :nFOL_Venta:= ::oED_FolioVenta:Value
       :dFEC_Venta:= ::oED_FechaVenta:Value
       :oSQLPagos:= oSQLPagos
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
                   ::oMemDSPagos:tot_transfer, ;
                   0, ;
                   "N", ;
                   IF( !Empty(::oMemDSPagos:tipo_tarjeta),;
                        ::oMemDSPagos:tipo_tarjeta, ;
                        ::oMemDSPagos:forma_pago), ;
                   ::oMemDSPagos:tot_facturado, ;
                   ::oMemDSPagos:numero_cuenta, ;
                   ::oMemDSPagos:id_pago } )
           ::oMemDSPagos:Skip()
       ENDDO
       :ShowModal()
       IF :nModalResult == mrOK
          lFacturaSaldo:= .T.
          // nFacturar:= 0
          FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
              IF :oBrwPagosTiques:aArrayData[nReglon,7]=="S"
                 IF :oBrwPagosTiques:aArrayData[nReglon,3]>0 // EFECTIVO
                    ::oED_FormaDePago:Value:= "01"
                    ::oED_FormaDePago:lEnabled:= .F.
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0 // TARJETAS
                    IF :oBrwPagosTiques:aArrayData[nReglon,8]=="Debito"
                       ::oED_FormaDePago:Value:= "28"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .T.
                       ::oED_ComisionTarjeta:lEnabled:= .T.
                    ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                       ::oED_FormaDePago:Value:= "04"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .T.
                       ::oED_ComisionTarjeta:lEnabled:= .T.
                    ENDIF
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // TRANSFERENCIAS
                    ::oED_FormaDePago:Value:= "03"
                    ::oED_FormaDePago:lEnabled:= .F.
                    ::oED_PropinaDeTarjeta:lEnabled:= .T.
                    ::oED_ComisionTarjeta:lEnabled:= .T.
                 ENDIF
                  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
                              "id_formaspago='"+::oED_FormaDePago:value+"'"
                  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                  ::oNE_FormaDePago:Value:= cValor

                 ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,6]
                 ::oMemDSPagos:GoTop()
                 DO WHILE !::oMemDSPagos:EoF()
                    IF :oBrwPagosTiques:aArrayData[nReglon,11]==::oMemDSPagos:id_pago
                       ::oMemDSPagos:Edit()
                       ::oMemDSPagos:tot_facturado:= ::oMemDSPagos:tot_facturado + :oBrwPagosTiques:aArrayData[nReglon,6]
                       ::oMemDSPagos:nombre_mesero:= "*FACTURAR*"
                       ::oMemDSPagos:UpDate()
                       IF ::oMemDSPagos:numero_cuenta!=NIL .AND. !Empty(::oMemDSPagos:numero_cuenta)
                          // ::oED_CuentaDePago:Value:= ::oMemDSPagos:numero_cuenta
                       ENDIF
                       // nSaldoIndex:= :oRM_Saldo:nIndex
                       nFacturar:= :oBrwPagosTiques:aArrayData[nReglon,6]
                    ENDIF
                    ::oMemDSPagos:Skip()
                 ENDDO
                 ::oED_TotalVentaOG:Value:= nFacturar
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
METHOD FacturarVariosPagos_ISR(oSQLPagos) CLASS TFormHanasho
  LOCAL cSQLQuery,nLenFields,cNameField,nPosField,nReglon,nSaldoIndex
  LOCAL oSQLEmitidas,lFacturaSaldo,nField,nFacturar,cValor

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
               "folio_venta='" + AllTrim( Str(::oED_FolioBillete:Value) ) + "' AND " + ;
               "fecha_venta='" + DToS( ::oED_DateOfSales:Value ) + "'"
  oSQLEmitidas:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLEmitidas:nCursorLocation:= adUseClient
  oSQLEmitidas:nCursorType:= adOpenDynamic
  oSQLEmitidas:nLockType:= adLockOptimistic
  oSQLEmitidas:Open()
  lFacturaSaldo:= .F.
  nSaldoIndex:= 1
  WITH OBJECT TFormCuentaFacturada()
       :nFOL_Venta:= ::oED_FolioBillete:Value
       :dFEC_Venta:= ::oED_DateOfSales:Value
       :oSQLFacturas:= oSQLEmitidas
       :oSQLPagos:= oSQLPagos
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
                   ::oMemDSPagos:tot_transfer, ;
                   0, ;
                   "N", ;
                   IF( !Empty(::oMemDSPagos:tipo_tarjeta),;
                        ::oMemDSPagos:tipo_tarjeta, ;
                        ::oMemDSPagos:forma_pago), ;
                   ::oMemDSPagos:tot_facturado, ;
                   ::oMemDSPagos:numero_cuenta, ;
                   ::oMemDSPagos:id_pago } )
           ::oMemDSPagos:Skip()
       ENDDO
       :ShowModal()
       IF :nModalResult == mrOK
          lFacturaSaldo:= .T.
          // nFacturar:= 0
          FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
              IF :oBrwPagosTiques:aArrayData[nReglon,7]=="S"
                 IF :oBrwPagosTiques:aArrayData[nReglon,3]>0 // EFECTIVO
                    ::oED_FormaDePago:Value:= "01"
                    ::oED_FormaDePago:lEnabled:= .F.
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0 // TARJETAS
                    IF :oBrwPagosTiques:aArrayData[nReglon,8]=="Debito"
                       ::oED_FormaDePago:Value:= "28"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .T.
                       ::oED_ComisionTarjeta:lEnabled:= .T.
                    ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                       ::oED_FormaDePago:Value:= "04"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .T.
                       ::oED_ComisionTarjeta:lEnabled:= .T.
                    ENDIF
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // TRANSFERENCIAS
                    ::oED_FormaDePago:Value:= "03"
                    ::oED_FormaDePago:lEnabled:= .F.
                    ::oED_PropinaDeTarjeta:lEnabled:= .T.
                    ::oED_ComisionTarjeta:lEnabled:= .T.
                 ENDIF
                  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
                              "id_formaspago='"+::oED_FormaDePago:value+"'"
                  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                  ::oNE_FormaDePago:Value:= cValor

                 ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,6]
                 ::oMemDSPagos:GoTop()
                 DO WHILE !::oMemDSPagos:EoF()
                    IF :oBrwPagosTiques:aArrayData[nReglon,11]==::oMemDSPagos:id_pago
                       ::oMemDSPagos:Edit()
                       ::oMemDSPagos:tot_facturado:= ::oMemDSPagos:tot_facturado + :oBrwPagosTiques:aArrayData[nReglon,6]
                       ::oMemDSPagos:nombre_mesero:= "*FACTURAR*"
                       ::oMemDSPagos:UpDate()
                       IF ::oMemDSPagos:numero_cuenta!=NIL .AND. !Empty(::oMemDSPagos:numero_cuenta)
                          // ::oED_CuentaDePago:Value:= ::oMemDSPagos:numero_cuenta
                       ENDIF
                       // nSaldoIndex:= :oRM_Saldo:nIndex
                       nFacturar:= :oBrwPagosTiques:aArrayData[nReglon,6]
                    ENDIF
                    ::oMemDSPagos:Skip()
                 ENDDO
                 ::oED_TotalVentaOG:Value:= nFacturar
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
METHOD SeguirFacturandoSaldo(oSQLVenta,nImporteFactura) CLASS TFormHanasho
  LOCAL cSQLQuery,nLenFields,cNameField,nPosField,nReglon,nSaldoIndex
  LOCAL oSQLEmitidas,lFacturaSaldo,nField,nFacturar,cValor

  cSQLQuery := "SELECT * FROM facturas_historico WHERE " + ;
               "folio_venta='" + AllTrim( Str(::oED_FolioVenta:Value) ) + "' AND " + ;
               "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
  oSQLEmitidas:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLEmitidas:nCursorLocation:= adUseClient
  oSQLEmitidas:nCursorType:= adOpenDynamic
  oSQLEmitidas:nLockType:= adLockOptimistic
  oSQLEmitidas:Open()

  lFacturaSaldo:= .F.
  nSaldoIndex:= 1
  WITH OBJECT TFormCuentaFacturada()
       :cRFC_EMISOR:= ::oSQLEmpresas:NIF
       :nFOL_Venta:= ::oED_FolioVenta:Value
       :dFEC_Venta:= ::oED_FechaVenta:Value
       :New(Self)
        AAdd( :oBrwPagosTiques:aArrayData, ;
              { ::oSQLMesas:id_mesa,;                 // 1
                ::oSQLMesas:folio_venta, ;            // 2
                ::oSQLMesas:tot_efectivo, ;           // 3
                ::oSQLMesas:tot_tarjeta, ;            // 4
                ::oSQLMesas:tot_transfer, ;           // 5
                0, ;                                  // 6
                "N", ;                                // 7
                IF( !Empty(::oSQLMesas:tipo_tarjeta),;// 8
                     ::oSQLMesas:tipo_tarjeta, ;
                     " "), ;
                ::oSQLMesas:tot_facturado, ;          // 9
                ::oSQLMesas:id_unique, ;              // 10
                ::oSQLMesas:tot_venta } )             // 11
       :ShowModal()
       IF :nModalResult == mrOK
          lFacturaSaldo:= .T.
          FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
              IF :oBrwPagosTiques:aArrayData[nReglon,7]=="S"
                 IF :oBrwPagosTiques:aArrayData[nReglon,3]>0 // EFECTIVO
                    ::oED_FormaDePago:Value:= "01"
                    ::oED_FormaDePago:lEnabled:= .F.
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0 // TARJETAS
                    IF :oBrwPagosTiques:aArrayData[nReglon,8]=="Debito"
                       ::oED_FormaDePago:Value:= "28"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .T.
                       ::oED_ComisionTarjeta:lEnabled:= .T.
                    ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                       ::oED_FormaDePago:Value:= "04"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .T.
                       ::oED_ComisionTarjeta:lEnabled:= .T.

                    ENDIF
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // TRANSFERENCIAS
                    ::oED_FormaDePago:Value:= "03"
                    ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .T.
                       ::oED_ComisionTarjeta:lEnabled:= .T.

                 ENDIF
                 nFacturar:= :oBrwPagosTiques:aArrayData[nReglon,11]-:oBrwPagosTiques:aArrayData[nReglon,9]
                 ::oED_TotalVentaOG:Value:= IF( nFacturar<0,:oBrwPagosTiques:aArrayData[nReglon,11], ;
                                                nFacturar )
                 ::oED_TotalVentaOG:Refresh()
                 ::oNE_FormaDePago:lEnabled:= .T.
                  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
                              "id_formaspago='"+::oED_FormaDePago:value+"'"
                  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                  ::oNE_FormaDePago:Value:= cValor
                 EXIT
              ENDIF
          NEXT
       ELSE
          RETURN .F.
       ENDIF
  END WITH

RETURN .T.

//------------------------------------------------------------------------------
METHOD FacturarSaldo_ISR(oSQLVenta,nImporteFactura) CLASS TFormHanasho
  LOCAL cSQLQuery,nLenFields,cNameField,nPosField,nReglon,nSaldoIndex
  LOCAL oSQLEmitidas,lFacturaSaldo,nField,nFacturar,cValor

  lFacturaSaldo:= .F.
  nSaldoIndex:= 1
  WITH OBJECT TFormCuentaFacturada()
       :cRFC_EMISOR:= ::oSQLEmpresas:NIF
       :nFOL_Venta:= ::oED_FolioBillete:Value
       :dFEC_Venta:= ::oED_DateOfSales:Value
       :New(Self)
        AAdd( :oBrwPagosTiques:aArrayData, ;
              { ::oSQLMesas:id_mesa,;                 // 1
                ::oSQLMesas:folio_venta, ;            // 2
                ::oSQLMesas:tot_efectivo, ;           // 3
                ::oSQLMesas:tot_tarjeta, ;            // 4
                ::oSQLMesas:tot_transfer, ;           // 5
                0, ;                                  // 6
                "N", ;                                // 7
                IF( !Empty(::oSQLMesas:tipo_tarjeta),;// 8
                     ::oSQLMesas:tipo_tarjeta, ;
                     " "), ;
                ::oSQLMesas:tot_facturado, ;          // 9
                ::oSQLMesas:id_unique, ;              // 10
                ::oSQLMesas:tot_venta } )             // 11
       :ShowModal()
       IF :nModalResult == mrOK
          lFacturaSaldo:= .T.
          FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
              IF :oBrwPagosTiques:aArrayData[nReglon,7]=="S"
                 IF :oBrwPagosTiques:aArrayData[nReglon,3]>0 // EFECTIVO
                    ::oED_FormaDePago:Value:= "01"
                    ::oED_FormaDePago:lEnabled:= .F.
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0 // TARJETAS
                    IF :oBrwPagosTiques:aArrayData[nReglon,8]=="Debito"
                       ::oED_FormaDePago:Value:= "28"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .T.
                       ::oED_ComisionTarjeta:lEnabled:= .T.
                    ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                       ::oED_FormaDePago:Value:= "04"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .T.
                       ::oED_ComisionTarjeta:lEnabled:= .T.
                    ENDIF
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // TRANSFERENCIAS
                    ::oED_FormaDePago:Value:= "03"
                    ::oED_FormaDePago:lEnabled:= .F.
                    ::oED_PropinaDeTarjeta:lEnabled:= .T.
                    ::oED_ComisionTarjeta:lEnabled:= .T.
                 ENDIF
                 nFacturar:= :oBrwPagosTiques:aArrayData[nReglon,11]-:oBrwPagosTiques:aArrayData[nReglon,9]
                 ::oED_TotalBillete:Value:= IF( nFacturar<0,:oBrwPagosTiques:aArrayData[nReglon,11], ;
                                                nFacturar )
                 ::oED_TotalBillete:Refresh()
                 ::oNE_FormaDePago:lEnabled:= .T.
                  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
                              "id_formaspago='"+::oED_FormaDePago:value+"'"
                  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
                  ::oNE_FormaDePago:Value:= cValor
                 EXIT
              ENDIF
          NEXT
       ELSE
          RETURN .F.
       ENDIF
  END WITH

RETURN .T.

//------------------------------------------------------------------------------
METHOD ChkFacturarPorLoteChange( oSender ) CLASS TFormHanasho
   LOCAL nLenArray,nn,cDescrip

   ::oFolderGlobal:nIndex:= 0

   Wait_On("Filtrando ventas Por Lotes..")

   ::aDatosPorLotes:= {}
   ::aBrwVentasDebito:aArrayData:= {}
   ::aBrwVentasEfectivo:aArrayData:= {}
   ::aBrwVentasCredito:aArrayData:= {}
   ::aBrwTransfer:aArrayData:= {}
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
      cDescrip:= "VENTA AL PUBLICO EN GENERAL EN "+;
                 "EFECTIVO, SEGUN RELACION DE NOTAS "+;
                 "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
      IF !Empty(::oED_FechaNVFinal:Value)
         cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
      ENDIF
      AAdd( ::aDatosPorLotes, {"01", "GLOBAL-00", cDescrip } )
/* -------------------------------------------------------------------- */
      nLenArray:= Len(::aDebito)
      FOR nn:= 1 TO nLenArray
          IF ::aDebito[nn,6]="Debito"
             AAdd(::aBrwVentasDebito:aArrayData, ::aDebito[nn] )
          ENDIF
      NEXT
      cDescrip:= "VENTA AL PUBLICO EN GENERAL CON "+;
                 "TARJETA DE DEBITO, SEGUN RELACION DE NOTAS "+;
                 "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
      IF !Empty(::oED_FechaNVFinal:Value)
         cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
      ENDIF
      AAdd( ::aDatosPorLotes, {"28", "GLOBAL-01", cDescrip } )
/* -------------------------------------------------------------------- */
      nLenArray:= Len( ::aCredito )
      FOR nn:= 1 TO nLenArray
          IF ::aCredito[nn,6]="Credito"
             AAdd(::aBrwVentasCredito:aArrayData, ::aCredito[nn] )
          ENDIF
      NEXT
      cDescrip:= "VENTA AL PUBLICO EN GENERAL CON "+;
                  "TARJETA DE CREDITO, SEGUN RELACION DE NOTAS "+;
                  "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
      IF !Empty(::oED_FechaNVFinal:Value)
         cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
      ENDIF
      AAdd( ::aDatosPorLotes, {"04", "GLOBAL-02", cDescrip } )
/* -------------------------------------------------------------------- */
      nLenArray:= Len( ::aTransfer )
      FOR nn:= 1 TO nLenArray
          IF ::aTransfer[nn,7]>0
             AAdd(::aBrwTransfer:aArrayData, ::aTransfer[nn] )
          ENDIF
      NEXT
      cDescrip:= "VENTA AL PUBLICO EN GENERAL CON "+;
                  "TRANSFERENCIA ELECTRONICA DE FONDOS, SEGUN RELACION DE NOTAS "+;
                  "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
      IF !Empty(::oED_FechaNVFinal:Value)
         cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
      ENDIF
      AAdd( ::aDatosPorLotes, {"03", "GLOBAL-03", cDescrip } )
/* -------------------------------------------------------------------- */
      cDescrip:= "PROPINAS "+;
                 "TARJETAS DE DEBITO y CREDITO, SEGUN RELACION DE NOTAS "+;
                 "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
      AAdd( ::aDatosPorLotes, {"99", "GLOBAL-05", cDescrip } )
/* -------------------------------------------------------------------- */
      ::aBrwVentasEfectivo:ReFresh(.T.)
      ::aBrwVentasCredito:ReFresh(.T.)
      ::aBrwVentasDebito:ReFresh(.T.)
      ::aBrwTransfer:ReFresh(.T.)
      ::oBrwPropinas:Refresh(.T.)

      ::oFP_Credito:lEnabled:= .T.
      ::oFP_Debito:lEnabled:= .T.
      ::oFP_Cash:lEnabled:= .T.
      ::oFP_Transfer:lEnabled:= .T.

      ::oFP_Credito:Show()
      ::oFP_Debito:Show()
      ::oFP_Cash:Show()
      ::oFP_Transfer:Show()

      IF Len(::aBrwVentasEfectivo:aArrayData ) == 0
         ::oFP_Cash:lEnabled:= .F.
         ::oFP_Cash:Hide()
      ENDIF
      IF Len(::aBrwVentasCredito:aArrayData ) == 0
         ::oFP_Credito:lEnabled:= .F.
         ::oFP_Credito:Hide()
      ENDIF
      IF Len(::aBrwVentasDebito:aArrayData ) == 0
         ::oFP_Debito:lEnabled:= .F.
         ::oFP_Debito:Hide()
      ENDIF
      IF Len(::oBrwPropinas:aArrayData ) == 0
         ::oFolderPage7:lEnabled:= .F.
         ::oFolderPage7:Hide()
      ENDIF
      IF Len(::aBrwTransfer:aArrayData ) == 0
         ::oFP_Transfer:lEnabled:= .F.
         ::oFP_Transfer:Hide()
      ENDIF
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
      ::oFP_Transfer:Hide()

      ::aBrwVentasCredito:aArrayData:= {}
      ::aBrwVentasDebito:aArrayData:= {}
      ::aBrwVentasEfectivo:aArrayData:= {}
      ::aBrwTransfer:aArrayData:= {}

      ::oFolderPage5:lEnabled:= .T.
      ::oFolderPage7:lEnabled:= .T.
      ::oFolderPage5:Show()
      ::oFolderPage7:Show()

      ::oFP_Credito:lEnabled:= .F.
      ::oFP_Debito:lEnabled:= .F.
      ::oFP_Cash:lEnabled:= .F.
      ::oFP_Transfer:lEnabled:= .F.

      ::oRM_Ventas:lEnabled:= .T.
      ::oFolderGlobal:Refresh(.T.)
      ::oFolderGlobal:nIndex:= 1

   ENDIF
   Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FolderGlobalChange( oSender, nIndex, nFromTab ) CLASS TFormHanasho
  LOCAL aVentas,aNotas,nSubTotal,nIva,nImporte,cFormaPago,nn

  IF nIndex == 3 .or. nIndex == 4 .or. nIndex == 5 .or. nIndex == 6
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
        CASE nIndex==6
             aNotas:= AClone(::aBrwTransfer:aArrayData )
             cFormaPago:= "03"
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
                 IF ::oCbxIVAGlobal:nIndex==1
                    nSubTotal:= aVentas[4]
                    nIva:= 0
                    nImporte:= aVentas[4]
                 ELSE
                    nSubTotal:= aVentas[4] / 1.16
                    nIva:= aVentas[4] - nSubTotal
                    nImporte:= aVentas[4]
                 ENDIF
            CASE nIndex==3 .OR. nIndex==4
                 IF ::oCbxIVAGlobal:nIndex==1
                    nSubTotal:= aVentas[5]
                    nIva:= 0
                    nImporte:= aVentas[5]
                 ELSE
                    nSubTotal:= aVentas[5] / 1.16
                    nIva:= aVentas[5] - nSubTotal
                    nImporte:= aVentas[5]
                 ENDIF
            CASE nIndex==6
                 IF ::oCbxIVAGlobal:nIndex==1
                    nSubTotal:= aVentas[7]
                    nIva:= 0
                    nImporte:= aVentas[7]
                 ELSE
                    nSubTotal:= aVentas[7] / 1.16
                    nIva:= aVentas[7] - nSubTotal
                    nImporte:= aVentas[7]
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
           IF ::oCbxIVAGlobal:nIndex==1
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
METHOD CrearFacturasPorLotes()  CLASS TFormHanasho
  LOCAL nFacturas

  IF Len(::aBrwVentasCredito:aArrayData) > 0
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            Wait_On("Grabando factura <TARJETA DE CREDITO GLOBAL>")
            ::CrearFacturaGlobal("04")  // Tarjeta de Credito
            Wait_Off()
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            Wait_Off()
            MsgStop( "Ha ocurrido un Error al Crear la Factura Tajetas de Crédito..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
  ENDIF
  IF Len(::aBrwVentasDebito:aArrayData)>0
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            Wait_On("Grabando factura <TARJETA DEBITO GLOBAL>")
            ::CrearFacturaGlobal("28") // Tarjeta de Debito
            Wait_Off()
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            Wait_Off()
            MsgStop( "Ha ocurrido un Error al Crear la Factura Tajetas de Débito..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
  ENDIF
  IF Len(::aBrwVentasEfectivo:aArrayData)>0
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            Wait_On("Grabando factura <EFECTIVO GLOBAL>")
            ::CrearFacturaGlobal("01") // Efectivo
            Wait_Off()
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            Wait_Off()
            MsgStop( "Ha ocurrido un Error al Crear la Factura de Efectivo..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
  ENDIF
  IF Len(::oBrwPropinas:aArrayData)>0
     BEGIN SEQUENCE
        Wait_On("Grabando factura <PROPINAS GLOBAL>")
        AppData:oMySQLMain:BeginTrans()
        ::CrearPropinasLotes() // Efectivo
        AppData:oMySQLMain:CommitTrans()
        Wait_Off()
     RECOVER
        Wait_Off()
        MsgStop( "Ha ocurrido un Error al Crear la Factura de Propinas..", "Error de Conexión" )
        AppData:oMySQLMain:RollBackTrans()
     END SEQUENCE
  ENDIF
  IF Len( ::aBrwTransfer:aArrayData)>0
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            Wait_On("Grabando factura <TRANSFERENCIA ELECTRONICA DE FONDOS>")
            ::CrearFacturaGlobal("03") // Tarjeta de Debito
            Wait_Off()
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            Wait_Off()
            MsgStop( "Ha ocurrido un Error al Crear la Factura Transferencias..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
  ENDIF

  RETURN .T.

//------------------------------------------------------------------------------
METHOD CrearFacturaGlobal(cFormaDePago) CLASS TFormHanasho
 LOCAL nFolioFactura,nLastFolio,aLastFolios,cSQLQuery,nLen,aFolios,aNotasDeVenta,nCuentas
 LOCAL cFechaDeVenta,nScan,cFolios,aVentas,nSubTotal,nIva,Importe,cImporte,cNumeroMes,cDescripPago
 LOCAL oSQLVentas,cDecimal,nImporte,cEntero,nn,nRecnoMaster,oSQLFacturaGlobal,cPeriocidad
 LOCAL cFormaPago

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

  cDescripPago:= "** Sin Definición **"

  FOR nn:= 1 TO Len(::aDatosPorLotes)
      IF ::aDatosPorLotes[nn,1] == cFormaDePago
         cDescripPago:= ::aDatosPorLotes[nn,3]
      ENDIF
  NEXT

  cSQLQuery:= "SELECT * FROM cat_clientes WHERE nif='XAXX010101000'"
  WITH OBJECT ::oSQLClientes
     :oDataSource:= AppData:oMySQLMain
     :cSelect:= cSQLQuery
     :Close()
     :lOpen := .T.
  END WITH

  cSQLQuery:= "SELECT * FROM facturas_historico WHERE '0'"
  oSQLFacturaGlobal:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLFacturaGlobal:nCursorLocation:= adUseClient
  oSQLFacturaGlobal:nCursorType:= adOpenDynamic
  oSQLFacturaGlobal:nLockType:= adLockOptimistic
  oSQLFacturaGlobal:OPen()

  oSQLFacturaGlobal:AddNew()
  oSQLFacturaGlobal:id_empresa:= AppData:cIDCompany
  oSQLFacturaGlobal:serie:= IF(::oSQLEmpresas:SERIE_FACTURA!=NIL .and. !Empty(::oSQLEmpresas:SERIE_FACTURA), ::oSQLEmpresas:SERIE_FACTURA, "" )
   IF !EMPTY(::oSQLEmpresas:serie_factura)
      oSQLFacturaGlobal:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                      StrZero(nFolioFactura,8)
   ELSE
      oSQLFacturaGlobal:folio_factura:= StrZero(nFolioFactura,8)
   ENDIF

   cNumeroMes:= ::oCbxNumeroMes:aItems[::oCbxNumeroMes:nIndex]
   cNumeroMes:= Left( cNumeroMes,2)

   cPeriocidad:= ::oCbxPeriocidad:aItems[::oCbxPeriocidad:nIndex]
   cPeriocidad:= Left(cPeriocidad,2)

   oSQLFacturaGlobal:estatus:= "P"
   oSQLFacturaGlobal:vigente:= "S"
   oSQLFacturaGlobal:send_email:= "N"
   oSQLFacturaGlobal:tipo_comprobante:= "I"
   oSQLFacturaGlobal:tipo_factura:= "Global"
   oSQLFacturaGlobal:tipo_cfdi:= "Global"
   oSQLFacturaGlobal:tipo_consumo:= "Global"
   oSQLFacturaGlobal:factura_deldia:= ""
   oSQLFacturaGlobal:tipo_impuesto:= "002"
   oSQLFacturaGlobal:metodo_pago:= "PUE"
   // oSQLFacturaGlobal:uso_cfdi:= "S01"
	oSQLFacturaGlobal:uso_cfdi:= "S01"

	oSQLFacturaGlobal:fecha_factura:= ::oED_FechaFacturaGlobal:Value
	oSQLFacturaGlobal:hora_factura:= ::oNE_TimeFacturaGlobal:cTime
	oSQLFacturaGlobal:fecha_venta:= ::oED_FechaNotasVenta:Value
	oSQLFacturaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value
	oSQLFacturaGlobal:forma_pago:= cFormaDePago
	oSQLFacturaGlobal:cuenta_pago:= ""
	oSQLFacturaGlobal:condiciones_pago:= "CONTADO"
	oSQLFacturaGlobal:id_cliente:= ::oNE_IDClienteGlobal:Value
	oSQLFacturaGlobal:rfc_cliente:= ::oED_RfcClienteGlobal:Value
   oSQLFacturaGlobal:nom_cliente:= "VENTAS AL PUBLICO EN GENERAL"

	oSQLFacturaGlobal:id_cliente:= ::oSQLClientes:id_cliente
	oSQLFacturaGlobal:rfc_cliente:= "XAXX010101000"
   oSQLFacturaGlobal:nom_cliente:= "VENTAS AL PUBLICO EN GENERAL"
   oSQLFacturaGlobal:num_int_cliente:= ""
   oSQLFacturaGlobal:num_ext_cliente:= ""

   IF !Empty(::oSQLClientes:cod_postal) .AND. ::oSQLClientes:cod_postal!=NIL
      IF ::oSQLClientes:cod_postal!='0'
         oSQLFacturaGlobal:codpos_cliente:= ::oSQLClientes:cod_postal
      ELSE
         oSQLFacturaGlobal:codpos_cliente:= ::oSQLEmpresas:codpos
      ENDIF
   ELSE
      oSQLFacturaGlobal:codpos_cliente:= ::oSQLEmpresas:codpos
   ENDIF

   oSQLFacturaGlobal:numero_mes:= cNumeroMes
   oSQLFacturaGlobal:periocidad:= cPeriocidad
   IF ValType( ::oED_NumeroAnio:Value ) == "N"
      oSQLFacturaGlobal:numero_anio:= AllTrim(Str(::oED_NumeroAnio:Value))
   ELSE
      oSQLFacturaGlobal:numero_anio:= ::oED_NumeroAnio:Value
   ENDIF

   oSQLFacturaGlobal:sumatoria:= ::oNE_SubTotalGlobal:Value
	oSQLFacturaGlobal:iva_porciento:= 0.00 // 160000
	oSQLFacturaGlobal:iva:= ::oNE_IVAGlobal:Value
	oSQLFacturaGlobal:total:= ::oNE_TotalGlobal:Value
	oSQLFacturaGlobal:total_venta:= ::oNE_TotalGlobal:Value

   oSQLFacturaGlobal:notas:= cDescripPago

   IF !Empty(::oED_FechaNVFinal:Value)
      oSQLFacturaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value
   ENDIF
   IF ! oSQLFacturaGlobal:Update()
       LogFile( AppData:oDSOreGTouch:LastError() )
       MsgStop( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
       RETURN .F.
   ENDIF
   nRecnoMaster:= oSQLFacturaGlobal:Recno()

   dFecha_Global:= oSQLFacturaGlobal:fecha_factura
   xFolio_Global:= oSQLFacturaGlobal:folio_factura
   cEmpresa_Global:= AppData:cIDCompany

   ::oSQLHistorico:Refresh()

   DO CASE
      CASE cFormaDePago=="04"; aNotasDeVenta:= AClone(::aBrwVentasCredito:aArrayData  )
      CASE cFormaDePago=="28"; aNotasDeVenta:= AClone(::aBrwVentasDebito:aArrayData  )
      CASE cFormaDePago=="01"; aNotasDeVenta:= AClone(::aBrwVentasEfectivo:aArrayData  )
      CASE cFormaDePago=="03"; aNotasDeVenta:= AClone(::aBrwTransfer:aArrayData  )
   ENDCASE

   WITH OBJECT ::oSQLDetalle
      :Close()
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
      :lOpen:= .T.
      IF !:lOpen
         Wait_Off()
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
      ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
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
           ELSEIF cFormaDePago=="01"
              aVentas[8]:= aVentas[4]
           ELSEIF cFormaDePago=="03"
              aVentas[8]:= aVentas[7]
           ENDIF
           IF ::oCbxIVAGlobal:nIndex==2
              nSubTotal:= aVentas[8] / 1.16
              nSubTotal:= Round( nSubTotal, 2 )
              nIva:= aVentas[8] - nSubTotal
              nImporte := aVentas[8]
          ELSE
              nSubTotal:= aVentas[8]
              nIva:= 0.00
              nImporte:= aVentas[8]
          ENDIF
          ::oSQLDetalle:AddNew()
          ::oSQLDetalle:id_empresa:= AppData:cIDCompany
          ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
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
               Wait_Off()
          END SEQUENCE
          ProcessMessages()
       NEXT nn
   ENDIF
   IF ::oSQLEmpresas:tipo_factura == "OT"
      nCuentas:= 0
      FOR EACH aVentas IN aNotasDeVenta
          IF cFormaDePago=="04" .OR. cFormaDePago=="28"
             aVentas[8]:= aVentas[5]
          ELSEIF cFormaDePago=="01"
             aVentas[8]:= aVentas[4]
          ELSEIF cFormaDePago=="03"
             aVentas[8]:= aVentas[7]
          ENDIF
          cFechaDeVenta:= DToS( CToD( aVentas[1] ) )
          ++nCuentas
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
             oSQLVentas:folio_factura:= oSQLFacturaGlobal:folio_factura
             oSQLVentas:tipo_factura:= "Global"
             IF oSQLVentas:tot_facturado < oSQLVentas:tot_venta
                oSQLVentas:tot_facturado:= oSQLVentas:tot_facturado + aVentas[8]
             ELSE
                oSQLVentas:tot_facturado:= aVentas[8]
             ENDIF
             oSQLVentas:UpDate()
          ENDIF
          oSQLVentas:Close()
          oSQLVentas:=NIL
          IF nCuentas>5
             ProcessMessages()
             nCuentas:= 0
          ENDIF
      NEXT
   ENDIF

   oSQLFacturaGlobal:Close()
   oSQLFacturaGlobal:= NIL

   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :Close()
      :cSelect:= "SELECT * FROM facturas_detalle WHERE "+;
                 "id_empresa='" + AppData:cIDCompany +"' AND "+;
                 "folio_factura='"+xFolio_Global  +"' AND "+;
                 "fecha_factura='"+DToS(dFecha_Global)+"'"
      :lOpen:= .T.
      IF !:lOpen
         ::Close()
         RETURN NIL
      ENDIF
   END WITH

   ::CalculaTotalGlobal(.T.)

   RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaTotalPorLote() CLASS TFormHanasho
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
METHOD ActualizarTotales() CLASS TFormHanasho

 IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
    IF ::oSQLHistorico:rfc_cliente="XAXX010101000"
       ::oNE_NumeroDeFactura:Value:= ::oSQLHistorico:folio_factura
       ::oNE_FechaDeFactura:Value:= ::oSQLHistorico:fecha_factura
       WITH OBJECT ::oSQLDetalle
          :oDataSource := AppData:oMySQLMain
          :Close()
          :cSelect    := "SELECT * FROM facturas_detalle " + ;
                         "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                         "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                         "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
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
                    "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                    "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "'"
         :Close()
         :lOpen := .T.
      END WITH
      ::CalculaTotal(.T.)
    ENDIF
 ENDIF

 RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFechaHora() CLASS TFormHanasho
  LOCAL cSQLQuery,lEditarCliente,dFecha,cHora,nRecno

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

     cSQLQuery:= "UPDATE det_complemento_pagos SET "+;
                 "fecha_factura='"+DToS(dFecha)+"' WHERE "+ ;
                 "id_empresa='"+::oDBBrowse2:oDataSet:id_empresa+"' AND "+;
                 "folio_factura='"+::oDBBrowse2:oDataSet:folio_factura+"' AND "+;
                 "fecha_factura='"+DToS(::oDBBrowse2:oDataSet:fecha_factura)+"'"
     AppData:oMySQLMain:Execute(cSQLQuery)

     // ::oBtnRefresh:Click()
     ::oSQLHistorico:Refresh()

  ENDIF

 RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearPropinasLotes() CLASS TFormHanasho
  LOCAL nFolioFactura,nLastFolio,aLastFolios,aFolios,aVentas,nLen,cSQLQuery,cNumeroMes
  LOCAL nImporte,nSubTotal,nIva,cImporte,cEntero,cDecimal,nn,nScan,oSQLPropinaGlobal,cPeriocidad

  IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
  ENDIF

  cSQLQuery:= "SELECT * FROM facturas_historico WHERE '0'"
  oSQLPropinaGlobal:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLPropinaGlobal:nCursorLocation:= adUseClient
  oSQLPropinaGlobal:nCursorType:= adOpenDynamic
  oSQLPropinaGlobal:nLockType:= adLockOptimistic
  oSQLPropinaGlobal:OPen()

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

  cNumeroMes:= ::oCbxNumeroMes:aItems[::oCbxNumeroMes:nIndex]
  cNumeroMes:= Left( cNumeroMes,2)

  cPeriocidad:= ::oCbxPeriocidad:aItems[::oCbxPeriocidad:nIndex]
  cPeriocidad:= Left(cPeriocidad,2)

  oSQLPropinaGlobal:AddNew()
  oSQLPropinaGlobal:id_empresa:= AppData:cIDCompany
  oSQLPropinaGlobal:serie:= IF(::oSQLEmpresas:SERIE_FACTURA!=NIL .and. !Empty(::oSQLEmpresas:SERIE_FACTURA), ::oSQLEmpresas:SERIE_FACTURA, "" )

  IF !EMPTY(::oSQLEmpresas:serie_factura)
     oSQLPropinaGlobal:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                     StrZero(nFolioFactura,8)
  ELSE
     oSQLPropinaGlobal:folio_factura:= StrZero(nFolioFactura,8)
  ENDIF

  oSQLPropinaGlobal:estatus:= "P"
  oSQLPropinaGlobal:vigente:= "S"
  oSQLPropinaGlobal:send_email:= "N"
  oSQLPropinaGlobal:tipo_comprobante:= "I"
  oSQLPropinaGlobal:tipo_factura:= "Global"
  oSQLPropinaGlobal:tipo_cfdi:= "Global"
  oSQLPropinaGlobal:tipo_consumo:= "Global"
  oSQLPropinaGlobal:factura_deldia:= ""
  oSQLPropinaGlobal:tipo_impuesto:= "002"
  oSQLPropinaGlobal:metodo_pago:= "PUE"
  // oSQLPropinaGlobal:uso_cfdi:= "S01"
  oSQLPropinaGlobal:uso_cfdi:= "P01"
  oSQLPropinaGlobal:fecha_factura:= ::oED_FechaFacturaGlobal:Value
  oSQLPropinaGlobal:hora_factura:= ::oNE_TimeFacturaGlobal:cTime
  oSQLPropinaGlobal:fecha_venta:= ::oED_FechaNotasVenta:Value
  oSQLPropinaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value
  oSQLPropinaGlobal:forma_pago:= '99'
  oSQLPropinaGlobal:cuenta_pago:= ""
  oSQLPropinaGlobal:condiciones_pago:= "CONTADO"

	oSQLPropinaGlobal:id_cliente:= ::oSQLClientes:id_cliente
	oSQLPropinaGlobal:rfc_cliente:= "XAXX010101000"
   oSQLPropinaGlobal:nom_cliente:= "VENTAS AL PUBLICO EN GENERAL"
   oSQLPropinaGlobal:num_int_cliente:= ""
   oSQLPropinaGlobal:num_ext_cliente:= ""

   IF !Empty(::oSQLClientes:cod_postal) .AND. ::oSQLClientes:cod_postal!=NIL
      IF ::oSQLClientes:cod_postal!='0'
         oSQLPropinaGlobal:codpos_cliente:= ::oSQLClientes:cod_postal
      ELSE
         oSQLPropinaGlobal:codpos_cliente:= ::oSQLEmpresas:codpos
      ENDIF
   ELSE
      oSQLPropinaGlobal:codpos_cliente:= ::oSQLEmpresas:codpos
   ENDIF

  oSQLPropinaGlobal:numero_mes:= cNumeroMes
  oSQLPropinaGlobal:periocidad:= cPeriocidad
  oSQLPropinaGlobal:numero_anio:= AllTrim(Str(::oED_NumeroAnio:Value))

  oSQLPropinaGlobal:sumatoria:= ::oNE_SubTotalGlobal:Value
  oSQLPropinaGlobal:iva_porciento:= 0.00 // 160000
  oSQLPropinaGlobal:iva:= ::oNE_IVAGlobal:Value
  oSQLPropinaGlobal:total:= ::oNE_TotalGlobal:Value
  oSQLPropinaGlobal:total_venta:= ::oNE_TotalGlobal:Value

  FOR nn:= 1 TO Len(::aDatosPorLotes)
       IF ::aDatosPorLotes[nn,1] == '99'
          nScan:= nn
       ENDIF
  NEXT
  oSQLPropinaGlobal:notas:= ::aDatosPorLotes[nScan,3]
  oSQLPropinaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value

  IF ! oSQLPropinaGlobal:Update()
      LogFile( AppData:oDSOreGTouch:LastError() )
      MsgStop( "NO ES POSIBLE CREAR LA FACTURA DE PROPINAS ERROR DE CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
               AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
      RETURN .F.
  ENDIF

  dFecha_Global:= oSQLPropinaGlobal:fecha_factura
  xFolio_Global:= oSQLPropinaGlobal:folio_factura
  cEmpresa_Global:= AppData:cIDCompany

  WITH OBJECT ::oSQLDetalle
      :Close()
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
      :lOpen:= .T.
      IF !:lOpen
         Wait_Off()
         MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
         :cLastError, "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
  END WITH

   FOR EACH aVentas IN ::oBrwPropinas:aArrayData
      IF ::oCbxIVAGlobal:nIndex==2
         nSubTotal:= aVentas[4] / 1.16
         nSubTotal:= Round( nSubTotal, 2 )
         nIva:= aVentas[4] - nSubTotal
         nImporte:= aVentas[4]
         /*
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
         */
      ELSE
         nSubTotal:= aVentas[4]
         nIva:= 0.00
         nImporte:= aVentas[4]
      ENDIF
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= AppData:cIDCompany
      ::oSQLDetalle:folio_factura:= oSQLPropinaGlobal:folio_factura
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
      ::oSQLDetalle:iva_importe:= nIva
      ::oSQLDetalle:descuento:= 0.00
      ::oSQLDetalle:subtotal_descuentos:= 0.00
      ::oSQLDetalle:total:= nImporte
      ::oSQLDetalle:Update()
      ProcessMessages()
  NEXT
  WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :Close()
      :cSelect    := "SELECT * FROM facturas_detalle " + ;
                     "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                     "folio_factura='"    + oSQLPropinaGlobal:folio_factura + "' ORDER BY folio_factura"
      :lOpen := .T.
  END WITH
  ::CalculaTotalGlobal(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaNotasVentaExit( oSender, oNextCtl ) CLASS TFormHanasho
   //::oBtnOkFacturaGlobal:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerFacturaGlobal( oSender ) CLASS TFormHanasho
   ::oNE_TimeFacturaGlobal:cTime:= Time()
RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkRelojFacturaGlobalChange( oSender ) CLASS TFormHanasho

  IF oSender:lChecked
     ::oTimerFacturaGlobal:Stop()
     IF ::oED_FechaFacturaGlobal:Value!=Date()
        ::oNE_TimeFacturaGlobal:cTime:= '23:59:45'
        ::oCbxIVAGlobal:nIndex:= 2
        ::oED_FechaNotasVenta:Value:= ::oED_FechaNotasVenta:Value-1
        ::oED_FechaNotasVenta:SetFocus(.T.)
     ENDIF
  ELSE
     ::oTimerFacturaGlobal:Enable()
     ::oNE_TimeFacturaGlobal:cTime:= Time()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImportarVentaClick( oSender ) CLASS TFormHanasho
   LOCAL lExisteVenta,xValorRet,cSQLQuery,cValor

   Wait_On("Grabando concepto de facturación..")
   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
               "id_formaspago='"+::oED_FormaDePago:value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF cValor==NIL .OR. Empty(cValor)
      Wait_Off()
      MsgStop("La forma de pago es un valor invalido"+CRLF+;
              "se regresará al folio de venta y presione <ENTER> de  nuevo"+CRLF+;
              "para que se detecte la forma en que se cobro el ticket de venta")
      ::oED_FolioVenta:SetFocus(.T.)
      RETURN .F.
   ENDIF

   cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
               "id_usocfdi='"+::oED_UsoCFDI:Value+"'"
   xValorRet:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF xValorRet==NIL
      Wait_Off()
      MsgStop("Uso del CFDI es un valor invalido", "Oregano Software")
      ::oED_UsoCFDI:SetFocus(.T.)
      Wait_Off()
      RETURN .F.
   ENDIF
   cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
               "id_regimen='"+::oED_Regimen:Value+"'"

   xValorRet:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF xValorRet==NIL
      Wait_Off()
      MsgStop("Regimen fiscal del receptor es un valor invalido", "Oregano Software")
      ::oED_Regimen:SetFocus(.T.)
      RETURN .F.
   ENDIF

   IF ::oED_TotalMasPropinas:Value == 0 .OR. Empty(::oED_TotalMasPropinas:Value)
      MsgStop("ES NECESARIO QUE LA SUMA MAYOR QUE CERO", "Oregano Software")
      ::oED_TotalVentaOG:SetFocus(.T.)
      Wait_Off()
   ENDIF
   IF Empty(::oED_TotalVentaOG:Value) .OR. (::oED_TotalVentaOG:Value==0)
      xValorRet:= ::oED_FolioVenta:OnExit(::oED_FolioVenta,oSender )
      IF ValType( xValorRet)="L"
         IF !xValorRet
            ::oED_TotalVentaOG:SetFocus(.T.)
            Wait_Off()
            RETURN .F.
         ENDIF
      ENDIF
   ENDIF

   IF !::lAddChg .AND. ::lEditarFactura
      ::oSQLDetalle:GoTop()
      DO WHILE !::oSQLDetalle:Eof()
         ::oSQLDetalle:Delete()
         ::oSQLDetalle:Skip()
      ENDDO
   ENDIF

   lExisteVenta := .F.
   xValorRet:= .F.
   ::oNE_FechaDeFactura:Value:= ::oED_FechaFactura:Value
   ::oNE_NumeroDeFactura:Value:= ::oNE_FolioFactura:Value
   DO CASE
      CASE ::oSQLEmpresas:tipo_factura == "OG"
           ::ImportarVentasGtWvW()
           ::oBrwDetalle:SetFocus()
      CASE ::oSQLEmpresas:tipo_factura == "OT"
           ::ImportarVentasOGTouch()
           ::oBrwDetalle:SetFocus()
   ENDCASE
   // ::ImportarVentasOGTouch()
   ::oBrwDetalle:SetFocus()
   Wait_Off()
   oSender:lEnabled:= .F.
   ::oDBBrowse2:GoBottom()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImportarVentasGtWvW() CLASS TFormHanasho
   LOCAL cSQLQuery,nIVA,nImporte,xTimeOut,nFolioFactura,cID_Caja
   LOCAL cTiempo, aDetalle, cSalida, cFechaVenta, nCuenta

   Wait_On( "Conectando a Oregano Gourmnet.." )
   IF ! ChkConnection( Self )
      Wait_Off()
      RETURN .F.
   ENDIF
   IF Upper(GetComputerName())="PEDIDOSB1-PC"
      cID_Caja:= ::aCajas[ 2, 1]
   ELSE
      cID_Caja:= ::aCajas[::oCbxCajas:nIndex, 1]
   ENDIF
   nCuenta := ::oED_FolioVenta:Value
   cFechaVenta := DToC( ::oED_FechaVenta:Value )
   Wait_On( "Grabando Factura.." )
   IF ::oCbxTipoConsumo:Value == "Consumo" .OR. ;
      ::oCbxTipoConsumo:Value == "Detallado"
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            GrabarConsumoGtWvW( Self )
            AppData:oMySQLMain:CommitTrans()
            Wait_Off()
      RECOVER
            Wait_Off()
            MsgStop( "Ha ocurrido un Error en el Servidor, Capturar la Venta.."+ CRLF +;
                     "Vuelva aplicar en unos momentos..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
      ::oNE_FechaDeFactura:Value:= ::oSQLHistorico:fecha_factura
      ::oNE_NumeroDeFactura:Value:= ::oSQLHistorico:folio_factura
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
      ::lExisteVenta:= .T.
   ELSE
      IF ::oCbxTipoConsumo:Value == "Cafe"
         cSQLQuery := "SELECT * FROM detxmesh WHERE " + ;
                      "fecha='" + cFechaVenta + "' AND " + ;
                      "cajas='" + cID_Caja + "' AND " + ;
                      "cuenta=" + AllTrim( Str(nCuenta) )
         IF ! ADSRunSQL( "DETALLE", cSQLQuery,, AppData:oAdsDSMain:hConnect )
            Wait_Off()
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
                  GrabarDetalleGtWvW(Self)
               ENDIF
            ENDIF
            DBSelectArea("detalle");DbSkip()
         ENDDO
         ::CalculaTotal( .T. )
      ENDIF
   ENDIF
   Wait_Off()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnOtroFolioClick( oSender ) CLASS TFormHanasho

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
METHOD BtnVolverImportarClick( oSender ) CLASS TFormHanasho
   LOCAL oSQLVentas,cSQLQuery

   IF !MsgNoYes( "ESTE PROCESO VOLVERA A QUITAR LAS VENTAS "+CRLF+;
               "DE LA FACTURA GLOBAL, PARA VOLVER A FACTURARLAS", "ReFacturación" )
      RETURN .F.
   ENDIF
   Wait_On("BUSCANDO VENTAS...")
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
  oSQLVentas:nCursorLocation:= adUseClient
  oSQLVentas:nCursorType:= adOpenDynamic
  oSQLVentas:nLockType:= adLockOptimistic
  oSQLVentas:Open()
  IF oSQLVentas:RecCount() <= 0
     ::oBevel46:lEnabled:= .T.
     ::oBtnOkFacturaGlobal:lEnabled:= .T.
     ::oBevel47:lEnabled:= .T.
     ::oBrwNotasDeVenta:lEnabled:= .T.
     Wait_Off()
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
   Wait_Off()
   ::oBtnOkFacturaGlobal:Click()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditarTotalesClick( oSender ) CLASS TFormHanasho
  LOCAL nSubTotal,nIva,nTotal,lSeCambio

  IF ::oCbxDetalleFolios:nIndex!=1
     MsgStop( "SOLO ES POSIBLE EDITAR TOTALES CUANDO LOS FOLIOS SON SEPARADOS POR UNA COMA", "Oregano-CFDI" )
     RETURN .F.
  ENDIF
  lSeCambio:= .F.
   WITH OBJECT TFormSubTotales():New()
      :oNE_Sumatoria:Value := ::oNE_SubTotalGlobal:Value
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
METHOD FlatBtn14Click( oSender ) CLASS TFormHanasho
   LOCAL cSQLQuery

   ::lEditCliente:= .F.
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value:= AllTrim( ::oED_RFC:Value )
      ENDIF
      :oFolderClientes:nIndex:= 1
      :ShowModal()
      IF :nModalResult == mrOK
         ::lEditCliente:= :lSeEdito
      ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemExit( oSender, oNextCtl ) CLASS TFormHanasho
  LOCAL oWait, cID_Item, oSQLItems, cSQLQuery, nFieldPos,cMedida,aUnidades
  LOCAL cTipoSoftware

  IF !EMPTY( Alltrim(oSender:value) )
      IF oNextCtl == ::oED_CantidadItem .OR. ;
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
      Wait_On("Buscando coincidencias de conceptos..","Conexión")
      MYSQL_PING( AppData:oMySQLMain:Handle )
      oSender:value:= AllTrim(Upper( oSender:value ))
      cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
                  "id_empresa='" + AppData:cIDCompany + "'"
      cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )
      cSQLQuery:= "SELECT * FROM cat_articulos WHERE "+;
                  "id_item='" + AllTrim(oSender:value) + "'"
      WITH OBJECT ::oSQLItems
           :Close()
           :oDataSource:= AppData:oMySqlMain
           :cSelect:= cSQLQuery
           :lOpen:= .T.
      END
      Wait_Off()
      IF ::oSQLItems:RecCount()== 0
         WITH OBJECT TFormHlpArticulos():New()
              :oFP_Unidades:lEnabled:= .F.
              :oFP_Sat:lEnabled:= .F.
              :oFP_Unidades:lEnabled:= .F.
              :oFolderItems:nIndex:= 1
              IF !Empty( oSender:Value )
                 :oEditBuscar:Value:= AllTrim(oSender:Value)
              ENDIF
              :cInterfaz:= "OGA"
              IF cTipoSoftware=="OT"
                 :cInterfaz:= "OGT"
              ENDIF
              :ShowModal()
              IF :nModalResult = mrOK
                 oSender:Value:= PadR( :cID_Item ,20)
                 ::oED_NombreItem:Value:= :cNOM_Item
                 ::oED_CostoItem:Value:= :nPU_Item
              ENDIF
         END WITH
         oSender:SetFocus(.T.)
         RETURN .F.
      ENDIF
      Wait_Off()
      cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
                  "id_unidad='"+::oSQLItems:unidad_sat+ "'"
      aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
      ::oED_NombreItem:value:= ::oSQLItems:nombre_item
      IF ::oED_TotalBillete:Value!=NIL
         IF ::oED_TotalBillete:Value==0
            ::oED_CostoItem:Value:= ::oSQLItems:precio1
         ENDIF
      ELSE
         ::oED_CostoItem:Value:= ::oSQLItems:precio1
      ENDIF
      ::oED_UnidadSat:Value:= ::oSQLItems:unidad_sat
      ::oED_ClaveSAT:Value:= ::oSQLItems:clave_sat
      IF ValType(aUnidades)="A"
         IF Len( aUnidades ) > 0
            ::oNE_NombreUnidad:Value:= aUnidades[1,1]
            ::oED_UnidadSat:cTooltipTitle:=aUnidades[1,1]
            ::oED_UnidadSat:cTooltip:=aUnidades[1,2]
         ENDIF
      ENDIF
      IF ::oED_CostoItem:cargo != NIL
         IF ::oED_CostoItem:cargo > 0
            ::oED_CostoItem:Value:= ::oED_CostoItem:cargo
         ENDIF
      ENDIF
  ELSE
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_NombreItem
         MsgStop( "ES NECESARIO CAPTURAR UN CODIGO DE CONCEPTO...")
         oSender:SetFocus(.T.)
         RETURN .F.
     ENDIF
  ENDIF
  oSender:SetFocus(.T.)

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_IdItemKeyDown( oSender, nKey, nFlags ) CLASS TFormHanasho
  IF nKey == VK_ESCAPE
     ::oBtnUndoPartida:Click()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemBtnClick( oSender, Value ) CLASS TFormHanasho
   LOCAL cSQLQuery,cTipoSoftware

   WITH OBJECT TFormHlpArticulos():New()
        :oFP_Unidades:lEnabled:= .F.
        :oFP_Sat:lEnabled:= .F.
        :oFP_Unidades:lEnabled:= .F.
        :oFolderItems:nIndex:= 1
        :cInterfaz:= "OGA"
        cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
                    "id_empresa='" + AppData:cIDCompany + "'"
        cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )
        IF cTipoSoftware=="OT"
           :cInterfaz:= "OGT"
        ENDIF
        IF !Empty( oSender:Value )
           :oEditBuscar:= AllTrim(oSender:Value)
        ENDIF
        :ShowModal()
        IF :nModalResult = mrOK
           oSender:Value:= PadR(:cID_item,20)
           ::oED_NombreItem:Value:= :cNOM_Item
           ::oED_CostoItem:Value:= :nPU_Item
           ::oED_Unidad:Value:= IF( Empty(:cUNI_Item),"NO APLICA",:cUNI_Item)
        ENDIF
   END WITH
   oSender:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CantidadItemExit( oSender, oNextCtl ) CLASS TFormHanasho
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte

   nTotal:= oSender:value * ::oED_CostoItem:Value
   IF ::oCbxTipoIvaPartida:nIndex == 1
      nIVA:=  1 + ( ::oED_IVA:Value / 100 )
      nImporte:= ::oED_CostoItem:Value / nIVA
      ::oED_PrecioIVA:Value:= nImporte
      ::oED_ImporteIVA:Value:= ::oED_CostoItem:Value - nImporte
   ELSE
      ::oED_PrecioIVA:Value:= ::oED_CostoItem:Value
      ::oED_ImporteIVA:Value:= 0
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
   ::oED_Unidad:Value:= "NO APLICA"

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CostoItemExit( oSender, oNextCtl ) CLASS TFormHanasho
   LOCAL nImpDescto,nPrecioDescto,nIva,nImporte

   IF oSender:value == 0
      RETURN .F.
   ENDIF
   IF ::oCbxTipoIvaPartida:nIndex == 1
      nIva:=  1 + ( ::oED_IVA:Value / 100 )
      nImporte:= oSender:Value / nIva
      ::oED_PrecioIVA:Value:= nImporte
      ::oED_ImporteIVA:Value:= ::oED_CostoItem:Value - nImporte
   ELSE
      ::oED_PrecioIVA:Value:= ::oED_CostoItem:Value
      ::oED_ImporteIVA:Value:= 0
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormHanasho

   WITH OBJECT TFormHlpArticulos():New()
        :oFP_Items:lEnabled:= .F.
        :oFP_Sat:lEnabled:= .F.
        :oFolderItems:nIndex:= 3
        :oBtnNew:lEnabled:= .F.
        :oBtnEdit:lEnabled:= .F.
        :oBtnErase:lEnabled:= .F.
        :cInterfaz:= "OGT"
        :ShowModal()
        IF :nModalResult = mrOK
           oSender:Value:= PadR(:cID_item,20)
        ENDIF
        :Close()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormHanasho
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
METHOD BtnCapturaClick( oSender ) CLASS TFormHanasho
  LOCAL nFolCompra,nSubTotal,nImpTotal,nImpAuxi,nDescto1,nDescto2,nDescuentos,nNumCuenta
  LOCAL cNumCompra,nCostoReal,nFolioFactura,cSQLQuery,aItem,nIVA,oEmpresa,aLastFolios
  LOCAL nFolio,nLen,aFolios,nLastFolio,nImporte,nPrecioIVA,nTotalIVA,nISRetenido
  LOCAL cNumeroMes,cNumeroAnio,cPeriocidad,cTipoCFDI

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
  MYSQL_PING( AppData:oMySQLMain:Handle )
  IF EMPTY( ::oED_IdItem:value )
     Wait_Off()
     MsgStop( "Es necesario que capture la Clave del Artículo..." )
     ::oED_IdItem:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_UnidadSat:Value)
     Wait_Off()
     MsgStop( "Es necesario que capture la Unidad según el Catalogo del SAT..." )
     ::oED_UnidadSat:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_NombreItem:Value)
     Wait_Off()
     MsgStop( "Es necesario que capture el nombre o descripción del Concepto..." )
     ::oED_NombreItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CostoItem:Value=0
     Wait_Off()
     MsgStop( "El precio del Concepto es <CERO>,por favor verifique..." )
     ::oED_CostoItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CantidadItem:Value=0
     Wait_Off()
     MsgStop( "El campo <Cantidad> del Concepto es <CERO>,por favor verifique..." )
     ::oED_CantidadItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oCbxTipoIvaPartida:nIndex=0
     Wait_Off()
     MsgStop( "Es necesario que capture el Tipo de Iva para el concepto..." )
     ::oED_NombreItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:Cancel()
  ENDIF
  cSQLQuery:= "SELECT id_item,nombre_item FROM cat_articulos "+ ;
               "WHERE id_item='" + ::oED_IdItem:value + "'"
  aItem:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  IF ( aItem == NIL ) .OR. ( Len( aItem ) = 0 )
     Wait_Off()
     MsgAlert("Artículo NO existe en la tabla... por favor verifique")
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
   Wait_Off()
   ::oNE_FechaDeFactura:Value:= ::oED_FechaFactura:Value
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

         IF !EMPTY(::oSQLEmpresas:serie_factura)
            ::oNE_NumeroDeFactura:Value:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                            StrZero(nFolioFactura,8)
         ELSE
            ::oNE_NumeroDeFactura:Value:= StrZero(nFolioFactura,8)
         ENDIF
         ::oNE_FechaDeFactura:Value:= ::oED_FechaFactura:Value
         IF ValType(::oNE_FechaDeFactura:Value)=="C"
            ::oNE_FechaDeFactura:Value:= CToD(::oNE_FechaDeFactura:Value)
         ENDIF
         cNumeroMes := ""
         cPeriocidad:= ""
         cNumeroAnio:= "0"
         cTipoCFDI:= "Normal"
         IF !::oSQLHistorico:lOnAppend()
            ::oSQLHistorico:AddNew()
         ENDIF
         ::oSQLHistorico:ID_EMPRESA:= AppData:cIDCompany
         ::oSQLHistorico:FOLIO_FACTURA:= ::oNE_NumeroDeFactura:Value
         ::oSQLHistorico:FECHA_FACTURA:= ::oNE_FechaDeFactura:Value
         ::oSQLHistorico:HORA_FACTURA:= Time()
         ::oSQLHistorico:ID_CLIENTE := ::oNE_ClaveCliente:Value
         ::oSQLHistorico:RFC_CLIENTE:= ::oED_RFC:Value
         ::oSQLHistorico:TIPO_CFDI:= "Normal"
         ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
         ::oSQLHistorico:ESTATUS:= "P"
         ::oSQLHistorico:SEND_EMAIL:= "N"
         ::oSQLHistorico:VIGENTE:= "S"
         IF ::oED_RFC:Value=="XAXX010101000"
            ::oSQLHistorico:TIPO_CFDI:= "Global"
            cTipoCFDI:= "Global"
         ELSE
             ::oSQLHistorico:TIPO_FACTURA:= "Clientes"
         ENDIF
         ::oSQLHistorico:TIPO_CFDI:= cTipoCFDI
         ::oSQLHistorico:FECHA_VENTA:=  ::oED_DateOfSales:Value
         ::oSQLHistorico:FOLIO_VENTA:=  ::oED_FolioBillete:Value
         ::oSQLHistorico:TOTAL_VENTA:=  ::oED_CostoItem:Value
         ::oSQLHistorico:CLAVE_CAJA:=  GetComputerName()

         ::oSQLHistorico:anticipo_concepto:= "Manual"
         IF ::oCbxTipoIvaPartida:nIndex=2 .OR. ::oCbxTipoIvaPartida:cText= "Sin IVA"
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
      ENDIF
   ENDIF
   WITH OBJECT ::oSQLDetalle
        :oDataSource:= AppData:oMySQLMain
        :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                     "FROM facturas_detalle AS detalle " + ;
                     "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                     "WHERE detalle.id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                     "detalle.fecha_factura='"     + DToS(::oNE_FechaDeFactura:Value) + "' AND "+;
                     "detalle.folio_factura='"     + ::oNE_NumeroDeFactura:Value + "' ORDER BY id_empresa,folio_factura"
        :Close()
        :lOpen := .T.
        IF !:lOpen
           :Close()
           MsgStop( "No se puede abrir DETALLES" )
        ENDIF
   END WITH

   nISRetenido:= 0
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:ID_EMPRESA:= AppData:cIDCompany
   ::oSQLDetalle:FOLIO_FACTURA:= ::oNE_NumeroDeFactura:Value
   ::oSQLDetalle:FECHA_FACTURA:= ::oNE_FechaDeFactura:Value

   ::oSQLDetalle:id_item:= ::oED_IdItem:Value
   ::oSQLDetalle:nom_item:= ::oED_NombreItem:Value
   ::oSQLDetalle:unidad:= ::oED_Unidad:cText
   ::oSQLDetalle:unidad_sat:= ::oED_UnidadSat:Value
   ::oSQLDetalle:clave_sat:= ::oED_ClaveSAT:Value
   ::oSQLDetalle:tipo_iva:= ::oCbxTipoIvaPartida:cText
   ::oSQLDetalle:habitacion:= ::oED_FolioBillete:Value

   ::oSQLDetalle:cantidad:= ::oED_CantidadItem:Value
   ::oSQLDetalle:precio:= ::oED_CostoItem:Value
   ::oSQLDetalle:precio_iva:= ::oED_PrecioIVA:Value
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:subtotal:= ::oED_CostoItem:Value * ::oED_CantidadItem:Value
   ::oSQLDetalle:total:= ::oED_CostoItem:Value * ::oED_CantidadItem:Value

   //:aItems:= { "IVA Incluido", "Sin IVA" }
   IF ::oCbxTipoIvaPartida:nIndex==1  // IVA INCLUIDO
      nCostoReal:= Round(::oED_CostoItem:Value,2)
      ::oSQLDetalle:precio:= nCostoReal
      ::oSQLDetalle:precio_iva:= ::oED_PrecioIVA:Value
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal:= ( nCostoReal * ::oED_CantidadItem:Value )
      ::oSQLDetalle:subtotal_descuentos:= 0
      ::oSQLDetalle:subtotal_coniva:= ( ::oED_PrecioIVA:Value * ::oED_CantidadItem:Value )
      ::oSQLDetalle:iva_porciento:= IF( ::oED_IVA:Value>0,::oED_IVA:Value/100,0)
      ::oSQLDetalle:iva_importe:= ::oED_ImporteIVA:Value
      ::oSQLDetalle:total:= ::oED_ImportePartida:Value
      IF ::oED_ISRpartida:Value>0
         ::oSQLDetalle:retener_isr:=  ::oED_ISRpartida:Value/100
         ::oSQLDetalle:isr_retenido:= ( nCostoReal + ::oED_ImporteIVA:Value ) - ::oED_ImportePartida:Value
      ELSE
         ::oSQLDetalle:retener_isr:= 0
         ::oSQLDetalle:isr_retenido:= 0
         nCostoReal:= Round(::oED_PrecioIVA:Value,2)
         ::oSQLDetalle:precio:= nCostoReal
         ::oSQLDetalle:precio_iva:= nCostoReal
      ENDIF
   ELSE // SIN IVA
      ::oSQLDetalle:precio:= ::oED_CostoItem:value
      ::oSQLDetalle:precio_iva:= ::oED_CostoItem:value
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal:= ::oED_CostoItem:Value  * ::oED_CantidadItem:Value
      ::oSQLDetalle:subtotal_descuentos:= 0
      ::oSQLDetalle:subtotal_coniva:= ::oED_ImportePartida:value
      ::oSQLDetalle:iva_porciento:= 0
      ::oSQLDetalle:iva_importe:= 0
      ::oSQLDetalle:total:= ::oED_ImportePartida:value
   ENDIF
   ::oSQLDetalle:Update()
   ::nCapturaItem:= ::nCapturaItem + 1
   ::oSQLDetalle:Refresh()
   ::CalculaTotal( .T. )
   Wait_Off()
   ::lAddItems:= .T.
   ::oBtnObs:lEnabled:= .T.
   ::oED_IdItem:Value  := Space(20)
   ::oED_CantidadItem:Value:= 1
   ::oED_CostoItem:value:= 0
   ::oED_UnidadSat:Value:= ""
   ::oED_ClaveSAT:Value:= ""
   ::oED_Unidad:Value:= "No Aplica"
   ::oCbxTipoIvaPartida:nIndex:= 1
   ::oED_NombreItem:Value:= Space(50)
   ::oED_PrecioIVA:Value:= 0.00
   ::oED_ImportePartida:Value:= 0.00
   ::oED_IdItem:SetFocus()

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormHanasho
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
  ::CalculaTotal()
  ::oBtnOkPartida:lEnabled:= .F.
  ::oBtnUndoPartida:lEnabled:= .F.
  ::oBrwDetalle:SetFocus()
  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FlatBtn15Click( oSender ) CLASS TFormHanasho

   WITH OBJECT ::oCbxTipoIvaPartida
        :aItems:= { "IVA Incluido", "Sin IVA" }
        :nIndex:= 1
   END WITH
   ::oChkGenerico:lChecked:= .F.
   ::AddFactura("Manual")

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoIvaPartidaExit( oSender, oNextCtl ) CLASS TFormHanasho
   LOCAL nImporte,nIVA

   nImporte:= 0
   IF oSender:nIndex == 1
      nIVA:=  1 + ( ::oED_IVA:Value / 100 )
      nImporte:= ::oED_CostoItem:Value / nIVA
      nImporte:= nImporte
   ELSEIF oSender:nIndex == 2
      nIVA:=  ::oED_CostoItem:Value * ( ::oED_IVA:Value / 100 )
      nIVA:= nIVA
      nImporte:= ::oED_CostoItem:Value + nIVA
   ENDIF
   ::oED_ImporteIVA:Value:= ::oED_CostoItem:Value - nImporte
   ::oED_PrecioIVA:Value:= nImporte
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditarConceptoClick( oSender ) CLASS TFormHanasho
   ::oNE_SubTotalGlobal:lEnabled:= .T.
   ::oED_Concepto:lEnabled:= .T.
   ::oNE_IvaGlobal:lEnabled:= .T.
   ::oNE_TotalGlobal:lEnabled:= .T.
   ::oED_DescripcionGlobal:lEnabled:= .T.
   ::oNE_SubTotalGlobal:SetFocus(.T.)
   ::oED_DescripcionGlobal:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnSaveConceptoClick( oSender ) CLASS TFormHanasho
   ::oNE_SubTotalGlobal:lEnabled:= .F.
   ::oNE_IvaGlobal:lEnabled:= .F.
   ::oNE_TotalGlobal:lEnabled:= .F.
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
   ::oBrwNotasDeVenta:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCambiarFechaClick( oSender ) CLASS TFormHanasho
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
METHOD CbxTipoComprobanteExit( oSender, oNextCtl ) CLASS TFormHanasho

   IF oSender:value=="N"
   ELSEIF oSender:value=="P" .OR. oSender:value=="T"
      IF oSender:value=="P"
      ENDIF
      ::oCbxMetodoPago:lEnabled:= .F.
      ::oED_UsoCFDI:Value:= "P01"
      ::oED_UsoCFDI:lEnabled:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormHanasho

   // Judith1526   Tramite SAT 161000145412
   ::lEditCliente:= .F.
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
         ::lEditCliente:= :lSeEdito
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormHanasho
  LOCAL cSQLQuery,cRFC,cChar,nLenRFC,nMes,nDia,nn

  IF ( oNextCtl == ::oGB_Cancelar  )
     ::lRfcOk:= .F.
     RETURN .T.
  ENDIF
  IF ( oNextCtl == ::oED_FormaDePago  ) .OR. ;
     ( oNextCtl == ::oGB_Aceptar    ) .OR. ;
     ( oNextCtl == ::oCbxMetodoPago ) .OR. ;
     ( oNextCtl == ::oCbxTipoConsumo ) .OR. ;
     ( oNextCtl == ::oED_FechaVenta ) .OR. ;
     ( oNextCtl == ::oED_FolioVenta ) .OR. ;
     ( oNextCtl == ::oED_TotalVentaOG ) .OR. ;
     ( oNextCtl == ::oFolderPage8 ) .OR. ;
     ( oNextCtl == ::oChkGenerico ) .OR. ;
     ( oNextCtl == ::oCbxCajas )

     IF Empty(AllTrim( oSender:value ))
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
     ENDIF

     ::oNE_CodeCliente:Value:= ""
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
        IF oSender:value=="XAXX010101000"
           MsgStop("ES NECESARIO QUE AGREGUE EL RFC GENERICO EN EL CATALOGO DE CLIENTES!","Oregano-CFDI")
           RETURN .F.
        ENDIF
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
                ::oED_Regimen:Value:= :cID_Regimen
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
                   ::oED_FormaDePago:SetFocus(.T.)
                ELSE
                   IF AppData:oAdsDSMain == NIL
                      ::oED_FolioVenta:SetFocus(.T.)
                   ELSE
                      ::oED_FormaDePago:SetFocus(.T.)
                   ENDIF
                ENDIF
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
                    ::oED_UsoCFDI:Value:=::oSQLClientes:uso_cfdi
                    ::oED_Regimen:value:= ::oSQLClientes:regimen_fiscal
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
                IF oSender:value=="XAXX010101000"
                   ::oBV_RFCGenerico:lEnabled:= .T.
                   ::oBV_RFCGenerico:Refresh()
                   ::oED_NumeroMes:Value:= StrZero( Month(Date()),2)
                   ::oED_YearGenerico:Value:= Year( ::oED_FechaFactura:Value )
                ELSE
                   ::oED_NumeroMes:Value:= StrZero( Month(Date()),2)
                   ::oED_YearGenerico:Value:= Year( ::oED_FechaFactura:Value )
                   ::oED_Periocidad:Value:= ""
                   ::oBV_RFCGenerico:lEnabled:= .F.
                ENDIF
                ::oED_FormaDePago:SetFocus(.T.)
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
              ::oED_FormaDePago:SetFocus(.T.)
           ELSE
              IF AppData:oAdsDSMain == NIL
                 ::oED_FormaDePago:SetFocus(.T.)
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
           IF oSender:value=="XAXX010101000"
              ::oBV_RFCGenerico:lEnabled:= .T.
              ::oED_YearGenerico:Value:= Year( ::oED_FechaFactura:Value )
           ELSE
             ::oED_YearGenerico:Value:= 0
             ::oBV_RFCGenerico:lEnabled:= .F.
           ENDIF
           RETURN .T.
        ELSE
           IF oSender:value=="XAXX010101000"
              MsgStop("ES NECESARIO QUE AGREGUE EL RFC GENERICO EN EL CATALOGO DE CLIENTES!","Oregano-CFDI")
              RETURN .F.
           ENDIF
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
                   ::oED_Regimen:Value:= :cID_Regimen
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
                      ::oED_FormaDePago:SetFocus(.T.)
                   ELSE
                       IF AppData:oAdsDSMain == NIL
                          ::oED_FormaDePago:SetFocus(.T.)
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
                   IF oSender:value=="XAXX010101000"
                      ::oBV_RFCGenerico:lEnabled:= .T.
                      ::oED_YearGenerico:Value:= Year( ::oED_FechaFactura:Value )
                   ELSE
                     ::oED_YearGenerico:Value:= 0
                     ::oBV_RFCGenerico:lEnabled:= .F.
                   ENDIF
                   ::oED_FormaDePago:SetFocus(.T.)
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
  ::oED_FormaDePago:SetFocus(.T.)

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormHanasho
  LOCAL cSQLQuery,cUsoCFDI

  IF oNextCtl == ::oGB_Cancelar .OR. ;
     oNextCtl == ::oFolderPage8
     RETURN .T.
  ENDIF
  cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='"+oSender:value+"'"
  cUsoCFDI:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cUsoCFDI==NIL
     MsgStop("No existe el USO de CFDI en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_UsoCFDI:Value:= cUsoCFDI

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormHanasho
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
METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormHanasho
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
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormHanasho
  LOCAL cSQLQuery,cRegimen

  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='"+oSender:value+"'"
  cRegimen:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF Empty(cRegimen)
     MsgStop("No existe el REGIMEN en el catalog del SAT" )
     oSender:SetFocus(.T.)
     RETURN .F.
  ENDIF
  ::oNE_RegimenReceptor:Value:= cRegimen

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddRecordClick( oSender ) CLASS TFormHanasho
  LOCAL cSQLQuery, aItems

  ::oBV_Items:lEnabled:= .T.
  ::oBtnOkPartida:lEnabled:= .T.
  ::oBtnUndoPartida:lEnabled:= .T.
  ::lAddItems:= .T.
  ::oCbxTipoIvaPartida:nIndex:= 1
  ::oCbxTipoIvaPartida:Redraw()
  ::oED_IdItem:Value  := Space(20)
  ::oED_CantidadItem:Value:= 1
  ::oED_CostoItem:value:= 0
  ::oED_UnidadSat:Value:= "E48"
  ::oED_Unidad:Value:= "NO APLICA"
  ::oED_NombreItem:Value:= Space(50)
  ::oED_PrecioIVA:Value:= 0.00
  ::oED_ImportePartida:Value:= 0.00
  ::oED_IdItem:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ISRpartidaExit( oSender, oNextCtl ) CLASS TFormHanasho
  LOCAL nRetenISR,nImporte,nIva,nSubTotal

  /*
   Precio = 3337.5
   Factor = 1.1475

   3337.5 / 1.1475  = 2908.50
   2908.50 * .16     = 465.36
                   ---------
                     3373.86
                    * 0.0125
                  --------
                       42.17
                  =========
                    3373.86
             Menos    3.04
                   --------
                    280.00
  */

  nRetenISR:= 0
  IF ::oED_IVA:Value==0 .AND. oSender:value > 0
     MsgStop( "Para calcular el ISR es necesario desglosar el IVA", "OreganoGourmet")
     ::oED_IVA:SetFocus()
     RETURN .T.
  ENDIF
  ::oED_ISRporRetener:Value:= 0
  IF ::oED_ISRpartida:Value > 0
     nImporte:= ::oED_CostoItem:Value / 1.1475
     nImporte:= nImporte

     ::oED_CostoItem:Value:= nImporte   // Actualiza el precio
     ::oED_CostoItem:nClrText:= clBlue  // Lo pone en azul

     nIva    := nImporte * ( ::oED_IVA:Value/100 )  // precio actualizado * .16

     ::oED_ImporteIVA:Value:= nIva

     nSubTotal:= nImporte + nIva
     ::oED_PrecioIVA:Value:= nSubTotal

     nRetenISR:= nImporte * (::oED_ISRpartida:Value/100)

     ::oED_ISRporRetener:Value:= nRetenISR
     ::oED_SubTotalISR:Value:= nSubTotal - nRetenISR
     ::oED_ImportePartida:Value:= nSubTotal - nRetenISR
  ELSE

  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FolioVentaExit( oSender, oNextCtl ) CLASS TFormHanasho
   LOCAL lReturn, nCuenta

   ::lExisteVenta := .F.
   ::oED_FolioVenta:Cargo:= .F.
   ::oED_FechaVenta:Redraw()
   IF ( oNextCtl == ::oED_FechaVenta ) .OR. ;
      ( oNextCtl == ::oCbxTipoConsumo ) .OR. ;
      ( oNextCtl == ::oCbxCajas ) .OR. ;
      ( oNextCtl == ::oGB_Cancelar ) .OR. ;
      ( oNextCtl == ::oED_FormaDePago ) .OR. ;
      ( oNextCtl == ::oCbxMetodoPago ) .OR. ;
      ( oNextCtl == ::oCbxTipoImpuesto ) .OR. ;
      ( oNextCtl == ::oED_UsoCFDI ) .OR. ;
      ( oNextCtl == ::oFolderPage8 ) .OR. ;
      ( oNextCtl == ::oED_Regimen ) .OR. ;
      ( oNextCtl == ::oCbxTipoIvaGeneral ) .OR. ;
      ( oNextCtl == ::oED_IVA ) .OR. ;
      ( oNextCtl == ::oED_RFC ) .OR. ;
      ( oNextCtl == ::oBrwDetalle ) .OR. ;
      ( oNextCtl == ::oBtnActivarManual )
      RETURN .T.
   ELSEIF ( oNextCtl == ::oGB_Aceptar )
      IF !::lAddChg .AND. ::lEditarFactura
         RETURN .T.
      ENDIF
   ENDIF
   IF !Empty( oSender:value )
      IF AllTrim(::oSQLEmpresas:tipo_factura) == "OG"
         lReturn := ImportarTotalGtWvW(Self)
         ::lExisteVenta := lReturn
         IF ::lExisteVenta
            ::oBtnImportarVenta:lEnabled:= .T.
            ::oED_FolioVenta:Cargo:= .T.
         ELSE
            ::oBtnImportarVenta:lEnabled:= .F.
         ENDIF
         ::oED_TotalVentaOG:SetFocus(.T.)
         RETURN lReturn
      ELSE
         lReturn := ::ImportarTotalOGTouch()
         ::lExisteVenta := lReturn
         IF ::oCbxTipoConsumo:nIndex==3
            // ::oED_TotalVentaOG:lEnabled:= .F.
         ENDIF
         IF ::lExisteVenta
            ::oBtnImportarVenta:lEnabled:= .T.
            ::oED_FolioVenta:Cargo:= .T.
            ::oED_TotalVentaOG:SetFocus(.T.)
            RETURN .T.
         ELSE
            ::oBtnImportarVenta:lEnabled:= .F.
            RETURN .F.
         ENDIF
      ENDIF
   ENDIF

RETURN .F.

//------------------------------------------------------------------------------
METHOD ED_TotalVentaOGExit( oSender, oNextCtl ) CLASS TFormHanasho

   IF AllTrim(::oSQLEmpresas:tipo_factura) == "OG"
      IF oSender:value > ventasfac->TOTAL
         MsgStop("NO ES POSIBLE FACTURAR IMPORTE MAYOR A LA VENTA","Oregano Factura")
         RETURN .F.
      ENDIF
   ELSE // IF AllTrim(::oSQLEmpresas:tipo_factura) == "OT"
      IF ValType(::oSQLMesas)=="O"
         IF oSender:value > ::oSQLMesas:TOT_VENTA .AND. ::oSQLMesas:propina_tarjeta==0
            MsgStop("NO ES POSIBLE FACTURAR IMPORTE MAYOR A LA VENTA "+CRLF+;
                    "IMPORTE DEL TICKET -> $  "+AllTrim(Transform(::oSQLMesas:TOT_VENTA,"9,999,999.99")) ,"Oregano Factura")
            RETURN .F.
         ENDIF
      ELSE
         MsgStop("Seleccione de nuevo el folio o tiquet de venta.. "+CRLF+;
                 "no se pudo obtener los datos del importe de la mesa","Oregano Factura")
         RETURN .F.
      ENDIF
   ENDIF
   ::oED_TotalMasPropinas:Value:= ::oED_TotalVentaOG:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_PropinaDeTarjetaExit( oSender, oNextCtl ) CLASS TFormHanasho
    ::oED_TotalMasPropinas:Value:= ::oED_TotalVentaOG:Value+::oED_PropinaDeTarjeta:Value+;
                                   ::oED_ComisionTarjeta:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ComisionTarjetaExit( oSender, oNextCtl ) CLASS TFormHanasho
    ::oED_TotalMasPropinas:Value:= ::oED_TotalVentaOG:Value+::oED_PropinaDeTarjeta:Value+;
                                   ::oED_ComisionTarjeta:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD FlatBtn5Click( oSender ) CLASS TFormHanasho

   ::ShowPopupMenu( ::oPM_vsCFDI, ;
                    ::oFlatBtn5:nLeft, ::oFlatBtn5:nTop + ::oFlatBtn5:nHeight + 35 )

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimbrarFactura(nApagar) CLASS TFormHanasho

   IF Len( ::oDBBrowse2:aSelected ) > 0
      ::TimbrarVariasFacturas(nApagar)
   ELSE
      ::Timbrar_vs40(nApagar)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDoctosClick( oSender ) CLASS TFormHanasho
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
METHOD BtnFolioVentaClick( oSender ) CLASS TFormHanasho
  LOCAL cFolioDeVenta,lRetorno,cKeyWord,cSQLQuery,cPassword,oSQLClaves

  lRetorno:= .F.
  WITH OBJECT TFormFolioVenta():New( Self )
        :oED_FolioTicket:Value:= ::oSQLHistorico:folio_venta
        :oED_FechaTicket:Value:= ::oSQLHistorico:fecha_venta
        :ShowModal()
        IF :nModalResult == mrOK
           TEXT INTO cSQLQuery
                UPDATE facturas_historico SET folio_venta=?, fecha_venta=?
                WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
           ENDTEXT
           cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                       :oED_FolioTicket:Value, ;
                       :oED_FechaTicket:Value, ;
                       ::oSQLHistorico:folio_factura, ;
                       DToS(::oSQLHistorico:fecha_factura), ;
                       ::oSQLHistorico:id_empresa )
            AppData:oMySQLMain:Execute( cSQLQuery )
            ::oSQLHistorico:RefreshCurrent()
        ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEjecutarClick( oSender ) CLASS TFormHanasho

   IF ::oBtnEjecutar:Cargo!="998877"
      Wait_On("Filtrando información con el rango de fechas..", "OreganoSoftware CFDI")
   ENDIF
   WITH OBJECT ::oSQLHistorico
        :oDataSource:= AppData:oMySQLMain
        :Close()
        :cSelect:= "SELECT * FROM facturas_historico WHERE " + ;
                   "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                   "fecha_factura>='" + DToS(::oED_FechaUnoFiltro:Value) + "' AND " + ;
                   "fecha_factura<='" + DToS(::oED_FechaDosFiltro:Value) + "' "+;
                   "ORDER BY fecha_factura,folio_factura"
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
   Wait_Off()
   ::oBtnEjecutar:Cargo:="665544"
   ::oDBBrowse2:PostMsg( WM_SETFOCUS )
   ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex ) CLASS TFormHanasho
 LOCAL cSQLQuery, aYears, aFacturas, aFacs, nPos, dFechaUno, dFechaDos, cFechaUno, cFechaDos
 LOCAL dFecha, nMes, nMesActual, aMeses

 dFecha:= "01/" + StrZero( Month( Date() ), 2 ) + "/" + Str( Year(Date()), 4 )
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
 Wait_On("Recuperando facturas..")
 IF nIndex==3
    cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                 "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
                 "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                 "master.por_cancelar='S' ORDER BY master.folio_factura"
 ELSE
    cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                 "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
                 "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                 "master.fecha_factura>='" + cFechaUno + "' AND " + ;
                 "master.fecha_factura<='" + cFechaDos + "' AND " +  ;
                 "master.estatus='P' ORDER BY master.folio_factura"
 ENDIF
 WITH OBJECT ::oSQLHistorico
      :Close()
      :oDataSource := AppData:oMySQLMain
      :cSelect:= cSQLQuery
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            Wait_Off()
            MsgStop( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
               :cLastError, ;
               "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      ENDIF
 END
 Wait_Off()
 ::oDBBrowse2:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasChange( oSender, lBookMarkChanged ) CLASS TFormHanasho
   IF ::oDBBrowse2:nLen== 1 .OR. lBookMarkChanged
      ::oTimerCount:Enable()
   ENDIF
RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormHanasho

    ::Editar_Factura(oSender)

RETURN NIL

//------------------------------------------------------------------------------
METHOD DBBrowse2RClick( oSender, nKeys, nCol, nRow ) CLASS TFormHanasho

   oSender:Showpopupmenu( ::oPM_BrowseMain, nCol, nRow )

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2KeyDown( oSender, nKey, nFlags ) CLASS TFormHanasho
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
      // LoadXmlToHash()
   ELSEIF lGetKeyState( VK_CONTROL ) .AND. nKey=70
   ELSEIF lGetKeyState( VK_CONTROL ) .AND. nKey=75
      IF ::oSQLHistorico:factura_kilos=="N"
         cSQLQuery:= "UPDATE facturas_historico "+;
                     "SET factura_kilos='S' WHERE "+;
                     "folio_factura='" + ::oSQLHistorico:folio_factura       +"' AND "+;
                     "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) +"'"
         AppData:oMySQLMain:Execute(cSQLQuery)
         ::oSQLHistorico:Refresh()
      ELSE
         cSQLQuery:= "UPDATE facturas_historico "+;
                     "SET factura_kilos='N' WHERE "+;
                     "folio_factura='" + ::oSQLHistorico:folio_factura       +"' AND "+;
                     "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) +"'"
         AppData:oMySQLMain:Execute(cSQLQuery)
         ::oSQLHistorico:Refresh()
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column1GetData( oSender, Value, nImage ) CLASS TFormHanasho
   DO CASE
      CASE Value == "P"; nImage := 1; Value := ""
      CASE Value == "T"; nImage := 2; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE
   IF ::oSQLHistorico:factura_kilos=="S"
      nImage:= 8
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column2GetData( oSender, Value, nImage ) CLASS TFormHanasho
   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column3GetData( oSender, Value, nImage ) CLASS TFormHanasho
   DO CASE
   CASE Value == "S"; nImage := 6; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormHanasho
   LOCAL cSQLQuery,aFormasPago,cTipoSoftware

   IF ::oSQLEmpresas:FieldExist("factura_manual")
      IF ::oSQLEmpresas:factura_manual=="SI"
         ::oFlatBtn15:lEnabled:= .T.
      ENDIF
   ENDIF
   IF ValType(AppData:oDSOreGTouch)=="O"
      ::oLB_HostMySQL:cText:= AppData:cIDCompany+" ->"+::oSQLEmpresas:nombre_comercial+ " " + ;
                              AppData:oDSOreGTouch:cHost + CRLF + ;
                              AppData:oDSOreGTouch:cHost + " " + AppData:oDSOreGTouch:cDataBase
   ELSE
      IF AppData:oAdsDSMain:cConnect!=NIL
         IF !Empty(AppData:oAdsDSMain:cConnect)
            ::oLB_HostMySQL:cText:= AppData:cIDCompany+" ->"+::oSQLEmpresas:nombre_comercial+;
            AppData:oAdsDSMain:cConnect
         ELSE
            ::oLB_HostMySQL:cText:= AppData:cIDCompany+" ->"+::oSQLEmpresas:nombre_comercial+ " ADS DataServer"
         ENDIF
      ELSE
         ::oLB_HostMySQL:cText:= AppData:cIDCompany+" ->"+::oSQLEmpresas:nombre_comercial+ " ADS DataServer"
      ENDIF
   ENDIF
   Wait_Off()
   ::oBtnEjecutar:Click()
   ::oDBBrowse2:GoBottom()
   ::oDBBrowse2:SetFocus(.T.)
   ::oTimerCount:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD FlatBtn17Click( oSender ) CLASS TFormHanasho

  WITH OBJECT TFormDatosFiscales():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFacturaIAClick( oSender ) CLASS TFormHanasho

  IF !MsgBoxOG( "Bot CFDI","ESTE PROCESO QUEDA BAJO SU RESPONSABLIDAD, DESEA CONTINUAR?","YESNO" )
      RETURN .F.
  ENDIF
  WITH OBJECT TFormFacturaIA():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          ::oSQLHistorico:Refresh()
          :End()
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2DrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormHanasho

  IF oSender:cHeader=="Nombre del cliente"
     // cText:= HB_AnsiToOem(hb_utf8tostr(AllTrim(::oSQLHistorico:nom_cliente)))
  ENDIF
  // IF !lHighLite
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
          nClrText:= 0x919100
        ELSE
          nClrText:= 0x004080  // Por Definir
        ENDIF
     ENDIF
  // ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnRedondearClick( oSender ) CLASS TFormHanasho
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, oSQLCliente
   LOCAL cImporte,cEntero,cDecimal,nImporteSinIVA,nPrecio,nGranTotal

   IF !MsgYesNo( "ESTE PROCESO, ACTUALIZARA LOS TOTALES DE LA FACTURA, DESEA CONTINUAR", "TOTALES" )
       RETURN .T.
   ENDIF
   Wait_On("ACTUALIZANDO TOTALES EN LA FACTURA..")
   nRecNo := ::oSQLDetalleMain:RecNo()
   ::oNE_SumatoriaMain:Value:= 0
   ::oNE_SubTotalIvaMain:Value:= 0
   ::oNE_ImporteIvaMain:Value:= 0
   ::oNE_ImporteISRmain:Value:= 0
   ::oNE_TotalGeneralMain:Value := 0
   nIva := 0
   nGranTotal:= 0
   WITH OBJECT ::oSQLDetalleMain
      :GoTop()
      DO WHILE ! :Eof()
         nPrecio:= ::oSQLDetalleMain:total/1.16
         nPrecio:= Round(nPrecio,2)

         nSubTotal:= nPrecio

         nImporteSinIVA:= ::oSQLDetalleMain:total / 1.16
         nImporteSinIVA:= Round(nImporteSinIVA,2)

         nIva:= ::oSQLDetalleMain:total - nImporteSinIVA

         ::oNE_SumatoriaMain:Value += nImporteSinIVA
         ::oNE_ImporteIvaMain:Value += nIva
         nGranTotal+= (nImporteSinIVA+nIva)
         ::oSQLDetalleMain:Edit()
         ::oSQLDetalleMain:precio_iva:= nPrecio
         ::oSQLDetalleMain:subtotal_coniva:= nImporteSinIVA
         ::oSQLDetalleMain:subtotal:=  (::oSQLDetalleMain:precio * ::oSQLDetalleMain:cantidad)
         ::oSQLDetalleMain:iva_importe:= nIva
         ::oSQLDetalleMain:total:=  nImporteSinIVA + nIva

         ::oSQLDetalleMain:UpDate()

         IF ::oSQLDetalleMain:isr_retenido > 0
            ::oNE_ImporteISRmain:Value+= ::oSQLDetalleMain:isr_retenido
         ELSE
            ::oNE_ImporteISRmain:Value+= 0
         ENDIF

         ::oNE_TotalGeneralMain:Value:= ::oNE_SumatoriaMain:Value + ::oNE_ImporteIvaMain:Value

         :Skip()
      ENDDO
   END WITH
   TEXT INTO cSQLQuery
      UPDATE facturas_historico SET
      sumatoria=?, iva=?, total=?, descuentos=? WHERE
      folio_factura=? AND fecha_factura=? AND id_empresa=?
   ENDTEXT
   cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                           AllTrim(Str(::oNE_SumatoriaMain:Value)), ;
                           AllTrim(Str(::oNE_ImporteIvaMain:Value)), ;
                           AllTrim(Str(::oNE_TotalGeneralMain:Value)), ;
                           AllTrim(Str(0.00)), ;
                           ::oSQLHistorico:folio_factura, ;
                           DToS(::oSQLHistorico:fecha_factura), ;
                           ::oSQLHistorico:id_empresa )
   Wait_Off()
   IF AppData:oMySQLMain:Execute( cSQLQuery )
      MsgStop( "SUMAS ACTUALIZADAS!" )
      ::oSQLHistorico:RefreshCurrent()
      ::oSQLDetalleMain:GoTo( nRecNo )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoDoctoGlobalChange( oSender, nIndex, nOldIndex ) CLASS TFormHanasho
   LOCAL cFormaPago

   cFormaPago:= oSender:aItems[oSender:nIndex]
   cFormaPago:= Left( cFormaPago, 2 )
   oSender:Cargo:= cFormaPago

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormHanasho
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

METHOD BtnFilterFacturasClick( oSender ) CLASS TFormHanasho
  LOCAL cSQLQuery

  WITH OBJECT TFormBuscarCliente():New(self)
       :oED_Clave:Value:= Space(20)
       :oED_NombreCliente:value:= Space(50)
       :oED_UUID:value:= Space(80)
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
          IF !EMPTY( ALLTRIM( :oED_UUID:Value ) )
             cSQLQuery+= "SELECT * FROM facturas_historico WHERE uuid "+;
                         "LIKE '%" + ALLTRIM(:oED_UUID:value) + "%' "+;
                         "ORDER BY fecha_factura,folio_factura"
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
METHOD BtnActivarManualClick( oSender ) CLASS TFormHanasho

   ::oFolderItemsCaptura:nIndex:= 2
   WITH OBJECT ::oCbxTipoIvaPartida
        :aItems:= { "IVA Incluido", "Sin IVA" }
        :nIndex:= 1
   END WITH
   ::oBV_Items:lEnabled:= .T.
   ::oBtnOkPartida:lEnabled:= .T.
   ::oBtnUndoPartida:lEnabled:= .T.

   ::oFolderPage9:lEnabled:= .T.
   ::oFP_FoliosCuenta:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleMainColumn5DrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormHanasho
   IF ::oSQLHistorico:tipo_consumo=="Cafe"
      cText:= ::oSQLDetalleMain:subtotal
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column4HeaderClick( oSender, nFlags, nPosX, nPosY ) CLASS TFormHanasho

   Wait_On("Ordenand facturas por número de folio","CFDI OreganoSoftware")
   WITH OBJECT ::oSQLHistorico
        :oDataSource:= AppData:oMySQLMain
        :Close()
        :cSelect:= "SELECT * FROM facturas_historico WHERE " + ;
                   "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                   "fecha_factura>='" + DToS(::oED_FechaUnoFiltro:Value) + "' AND " + ;
                   "fecha_factura<='" + DToS(::oED_FechaDosFiltro:Value) + "' "+;
                   "ORDER BY folio_factura"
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
   Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormHanasho
  LOCAL cSQLQuery,cValor

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+oSender:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  ::oNE_FormaDePago:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImportarVentaDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormHanasho
   MsgStop( "UN SOLO CLICK o UN <ENTER> ES SUFICIENTE..", "CUAL ES LA PRISA..")
RETURN Nil

//------------------------------------------------------------------------------
METHOD GB_AceptarDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormHanasho
   MsgStop( "UN SOLO CLICK o UN <ENTER> ES SUFICIENTE..", "CUAL ES LA PRISA..")
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkFacturaGlobalDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormHanasho
   MsgStop( "UN SOLO CLICK o UN <ENTER> ES SUFICIENTE..", "CUAL ES LA PRISA..")
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarFacturaGlobalDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormHanasho
   MsgStop( "UN SOLO CLICK o UN <ENTER> ES SUFICIENTE..", "CUAL ES LA PRISA..")
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnJalarKileadoClick( oSender ) CLASS TFormHanasho
   LOCAL cSQLQuery,oSQLVentas,cTipoSoftware,lFacturar,cQueFacturar,nSubTotal,nIVA,nTotal
   LOCAL nPrecio,aFolios,aLastFolios,nLen,nLastFolio,nFolioFactura,oEmpresa,nTotalTransfer
   LOCAL aPedidos,aPropinas,nn,nImporte,nTotalFacturado,nTotalTarjeta,nTotalEfectivo,aVentas
   LOCAL nFacturado,nSaldoFactura,oSQLOtrosPagos,nOP_Tarjetas,nOP_Efectivo,cTipoTarjeta
   LOCAL nFolioInicial,nFolioFinal,cFolios,nSegundos,cHoras,lValidarFolios,nOP_Transfer,nPingServer
   LOCAL nResult,aOtrosPagos,cField

   Wait_On("BUSCANDO VENTAS...")
   cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
               "WHERE COLUMN_NAME='cuenta_conkilos' AND "+;
               "TABLE_NAME='mesas_historico' AND "+;
               "TABLE_SCHEMA='"+AppData:oDSOreGTouch:cDataBase+"'"

   cField:= AppData:oDSOreGTouch:QueryValue(cSQLQuery)
   IF cField==NIL
      Wait_Off()
      MsgBoxOG( "Sin Configuración",;
                "La facturación para ventas de productos Kileado "+CRLF+;
                "Aún no esta configurado en esta versión de su sistema de factura..")
      RETURN .F.
   ENDIF

   cHoras:= Intervalo72Hrs(Date(),Time(),::oED_FechaNotasVenta:Value,Time())
   nSegundos:= TimeAsSeconds(cHoras)
   IF nSegundos > 259200 // 72 Horas
      MsgBoxOG( "Fecha fuera de Rango","La fecha de ventas, esta fuera del rango de 72 hrs. "+CRLF+;
               "Se usará la fecha actual como fecha de la factura..")
      ::oED_FechaFacturaGlobal:Value:= Date()
   ELSE
      ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNotasVenta:Value
   ENDIF
   IF !::oBtnGrabarFacturaGlobal:lEnabled
      ::oBtnGrabarFacturaGlobal:lEnabled:= .T.
   ENDIF
   cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   IF ::oED_FechaNVFinal:Value==::oED_FechaNotasVenta:Value
      ::oED_FechaNVFinal:Value:= CToD("  /  /    ")
   ENDIF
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
                    "folio_venta<='" + AllTrim(str(::oED_FolioFinal:Value)) +"' AND "+ ;
                    "cuenta_conkilos='S' ORDER BY fecha_venta,folio_venta"
      ELSE
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta>='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                     "fecha_venta<='" + DToS( ::oED_FechaNVFinal:Value ) +"' AND "+ ;
                     "cuenta_conkilos='S' ORDER BY fecha_venta,folio_venta"
      ENDIF
   ELSE
      IF ::oED_FolioInicial:Value>0 .AND. ::oED_FolioFinal:Value>0
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                     "folio_venta>='" + AllTrim(str(::oED_FolioInicial:Value)) +"' AND "+ ;
                     "folio_venta<='" + AllTrim(str(::oED_FolioFinal:Value)) +"' AND "+ ;
                     "cuenta_conkilos='S' ORDER BY fecha_venta,folio_venta"
      ELSE
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                     "cuenta_conkilos='S' ORDER BY fecha_venta,folio_venta"
      ENDIF
   ENDIF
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
      Wait_Off()
      MsgStop( "NO HAY VENTAS CON LA FECHA DE VENTAS" + CRLF + cSQLQuery )
   ENDIF
   lValidarFolios:= ValidarRangosDeFolios(oSQLVentas)
   IF !lValidarFolios
      ::oBevel46:lEnabled:= .T.
      ::oBtnOkFacturaGlobal:lEnabled:= .T.
      ::oBevel47:lEnabled:= .T.
      ::oBrwNotasDeVenta:lEnabled:= .T.
      Wait_Off()
      MsgBoxOG( "Validación de Folios", ;
                "No es <CORRECTO!> El Consecutivo de folios de ventas.."+CRLF+;
                "Reviselos en el Módulo Especial de ventas del día" )
      RETURN .F.
   ENDIF
   ::oCbxIVAGlobal:nIndex:= 1
   ::oBevel46:lEnabled:= .F.
   ::oBtnOkFacturaGlobal:lEnabled:= .F.
   ::oBevel47:lEnabled:= .F.
   ::oBrwNotasDeVenta:lEnabled:= .F.
   nPingServer:= 0
   ::oBrwNotasDeVenta:aArrayData:= {}
   ::oBrwPropinas:aArrayData:= {}
   oSQLVentas:GoTop()

   DO WHILE !oSQLVentas:EOF()
      nTotalFacturado:= 0
      nTotalTarjeta:= 0
      nTotalEfectivo:= 0
      ++nPingServer
      IF nPingServer>30
         nResult:= MYSQL_PING( AppData:oMySQLMain:Handle )
         IF AppData:oMySQLMain:cHost!=AppData:oDSOreGTouch:cHost
            nResult:= MYSQL_PING( AppData:oDSOreGTouch:Handle )
         ENDIF
         IF nResult!=0
         ENDIF
         nPingServer:= 0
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
                       oSQLVentas:folio_factura, ;
                       StrValueField(oSQLOtrosPagos:tot_transfer)} )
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
                    oSQLVentas:folio_factura, ;
                    StrValueField(oSQLVentas:tot_transfer) } )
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
      IF oSQLOtrosPagos:RecCount()>0
         nTotalFacturado:= 0
         nTotalTarjeta:= 0
         nTotalEfectivo:= 0
         nTotalTransfer:= 0
         nSaldoFactura:= 0
         oSQLOtrosPagos:GoTop()
         DO WHILE !oSQLOtrosPagos:EOF()
            DO CASE
               CASE oSQLOtrosPagos:tot_tarjetas > 0
                    IF oSQLOtrosPagos:tot_facturado > oSQLOtrosPagos:tot_tarjetas
                       nSaldoFactura:= oSQLOtrosPagos:tot_facturado - oSQLOtrosPagos:tot_tarjetas
                       nTotalTarjeta:= oSQLOtrosPagos:tot_facturado - oSQLOtrosPagos:tot_tarjetas
                    ELSE
                       IF oSQLOtrosPagos:tot_facturado == oSQLOtrosPagos:tot_tarjetas
                          nTotalTarjeta:= 0
                          nSaldoFactura:= 0
                       ELSE
                          IF oSQLOtrosPagos:tot_facturado > 0
                             nTotalTarjeta:= oSQLOtrosPagos:tot_tarjetas - oSQLOtrosPagos:tot_facturado
                             nSaldoFactura:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_facturado
                          ELSE
                             nTotalTarjeta:= oSQLOtrosPagos:tot_tarjetas
                             nSaldoFactura:= oSQLOtrosPagos:tot_tarjetas
                          ENDIF
                       ENDIF
                    ENDIF
               CASE oSQLOtrosPagos:tot_efectivo > 0
                    IF oSQLOtrosPagos:tot_facturado > oSQLOtrosPagos:tot_efectivo
                       nSaldoFactura:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_efectivo
                       nTotalEfectivo:= 0
                    ELSE
                       IF oSQLOtrosPagos:tot_facturado==oSQLOtrosPagos:tot_efectivo
                          nTotalEfectivo:= 0
                          nSaldoFactura:= 0
                       ELSE
                          nSaldoFactura:= oSQLVentas:tot_efectivo - oSQLOtrosPagos:tot_facturado
                          nTotalEfectivo:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_facturado
                       ENDIF
                    ENDIF
               CASE oSQLOtrosPagos:tot_transfer > 0
                    IF oSQLOtrosPagos:tot_facturado > oSQLOtrosPagos:tot_transfer
                       nSaldoFactura:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_transfer
                       nTotalEfectivo:= 0
                    ELSE
                       IF oSQLOtrosPagos:tot_facturado==oSQLOtrosPagos:tot_transfer
                          nSaldoFactura:=  0
                          nTotalTransfer:= 0
                       ELSE
                          nSaldoFactura:=  oSQLOtrosPagos:tot_transfer - oSQLOtrosPagos:tot_facturado
                          nTotalTransfer:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_facturado
                       ENDIF
                    ENDIF
               OTHER
                    IF oSQLOtrosPagos:tot_facturado > 0
                       nSaldoFactura:= oSQLOtrosPagos:tot_facturado
                       nTotalEfectivo:= oSQLVentas:tot_facturado - oSQLOtrosPagos:tot_efectivo
                    ELSE
                       nTotalEfectivo:= oSQLOtrosPagos:tot_efectivo - oSQLOtrosPagos:tot_facturado
                       nSaldoFactura:= oSQLVentas:tot_venta - oSQLOtrosPagos:tot_facturado
                    ENDIF
            END CASE
               cTipoTarjeta:=IF(oSQLOtrosPagos:tipo_tarjeta=NIL .OR. ;
                                Empty(oSQLOtrosPagos:tipo_tarjeta)," ",oSQLOtrosPagos:tipo_tarjeta)
               IF nSaldoFactura>0
                  AAdd( ::oBrwNotasDeVenta:aArrayData, ;
                        { DToC(oSQLOtrosPagos:fecha_venta),;
                          oSQLOtrosPagos:folio_venta, ;
                          IF(oSQLVentas:tot_venta==0,oSQLVentas:subtotal,oSQLVentas:tot_venta), ;
                          StrValueField(oSQLOtrosPagos:tot_efectivo), ;
                          StrValueField(oSQLOtrosPagos:tot_tarjetas), ;
                          cTipoTarjeta, ;
                          StrValueField(oSQLOtrosPagos:tot_transfer), ;
                          StrValueField(oSQLOtrosPagos:tot_facturado), ;
                          IF( nSaldoFactura<0,0,nSaldoFactura), ;
                          " ", ;
                          oSQLVentas:folio_factura } )
               ENDIF
               oSQLOtrosPagos:Skip()
            ENDDO
         ELSE
            nSaldoFactura:= 0
            IF oSQLVentas:tot_facturado > 0 .AND. oSQLVentas:tot_facturado==oSQLVentas:tot_venta
            ELSE
               DO CASE
                  CASE oSQLVentas:tot_tarjeta > 0
                       IF oSQLVentas:tot_facturado >= oSQLVentas:tot_tarjeta
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_tarjeta
                          nTotalTarjeta:= 0
                       ELSE
                          nTotalTarjeta:= oSQLVentas:tot_tarjeta - oSQLVentas:tot_facturado
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_facturado
                       ENDIF
                  CASE oSQLVentas:tot_efectivo >= 0
                       IF oSQLVentas:tot_facturado >= oSQLVentas:tot_efectivo
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_efectivo
                          nTotalEfectivo:= 0
                       ELSE
                          nSaldoFactura:= oSQLVentas:tot_efectivo - oSQLVentas:tot_facturado
                          nTotalEfectivo:= oSQLVentas:tot_venta - oSQLVentas:tot_facturado
                       ENDIF
                  CASE oSQLVentas:tot_transfer > 0
                       IF oSQLVentas:tot_facturado >= oSQLVentas:tot_transfer
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_transfer
                          nTotalEfectivo:= 0
                       ELSE
                          nSaldoFactura:=  oSQLVentas:tot_transfer - oSQLVentas:tot_facturado
                          nTotalTransfer:= oSQLVentas:tot_venta - oSQLVentas:tot_facturado
                       ENDIF
                  OTHER
                       IF oSQLVentas:tot_facturado > 0
                          nSaldoFactura:= oSQLVentas:tot_facturado
                          nTotalEfectivo:= oSQLVentas:tot_facturado - oSQLVentas:tot_efectivo
                       ELSE
                          nTotalEfectivo:= oSQLVentas:tot_efectivo - oSQLVentas:tot_facturado
                          nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_facturado
                       ENDIF
               END CASE
               AAdd( ::oBrwNotasDeVenta:aArrayData, ;
                     { DToC(oSQLVentas:fecha_venta),;
                       oSQLVentas:folio_venta, ;
                       IF(oSQLVentas:tot_venta==0,StrValueField(oSQLVentas:subtotal),StrValueField(oSQLVentas:tot_venta) ), ;
                       StrValueField(oSQLVentas:tot_efectivo), ;
                       StrValueField(oSQLVentas:tot_tarjeta), ;
                       oSQLVentas:tipo_tarjeta, ;
                       StrValueField(oSQLVentas:tot_transfer), ;
                       StrValueField(oSQLVentas:tot_facturado), ;
                       IF( nSaldoFactura<0,0,nSaldoFactura), " ", ;
                       oSQLVentas:folio_factura } )
            ENDIF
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
       ::aTransfer:= AClone( ::oBrwNotasDeVenta:aArrayData )

       ::oBrwPropinas:Refresh(.T.)
       ::oBrwNotasDeVenta:lEnabled:= .T.
       ::oBrwNotasDeVenta:Refresh(.T.)
       ::oBrwNotasDeVenta:SetFocus(.T.)

       ::oBevel46:lEnabled:= .T.
       ::oBevel47:lEnabled:= .T.
       ::oBtnOkFacturaGlobal:lEnabled:= .T.
       FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
           IF ::oCbxIVAGlobal:nIndex==1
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
   Wait_Off()
   ::oED_Concepto:lEnabled:= .T.
   ::oChkFacturarPorLote:lEnabled:= .T.
   IF !Empty(::oED_FechaNVFinal:Value)
      ::oED_Concepto:Value:= "Venta del "+DToC(::oED_FechaNotasVenta:Value) + " AL "+;
                             DToC(::oED_FechaNVFinal:Value )
   ENDIF
   ::oED_Concepto:lEnabled:= .F.
   ::oRM_Ventas:lEnabled:= .T.
   ::oRM_Ventas:nIndex:= 0
   ::oChkFacturarPorLote:lEnabled:= .F.

   ::aSales    := AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCredito  := AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aDebito   := AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCash     := AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aTransfer := AClone( ::oBrwNotasDeVenta:aArrayData )

   ::oNE_ClaveItemGlobal:Value:= "GLOBAL-01"
   ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON "+;
                  "TARJETA DE DEBITO, SEGUN RELACION DE NOTAS "+;
                  "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
   ::oCbxFormaPagoGlobal:nIndex:= 18
   ::oCbxFormaPagoGlobal:Cargo:= "28"
   ::oBtnJalarKileado:Cargo:= "Importadas"
   ::oBrwPropinas:Refresh(.T.)
   ::oBrwNotasDeVenta:Refresh(.T.)
   ::oBrwNotasDeVenta:SetFocus(.T.)

RETURN Nil


//------------------------------------------------------------------------------
METHOD BtnJalarKileadoDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormHanasho

RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkGenericoChange( oSender, lNewValue ) CLASS TFormHanasho
   LOCAL cSQLQuery

   IF lNewValue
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
      // ::oED_UsoCFDI:Value:= "P01"
   ELSE
      ::oED_RFC:Value:= Space( 20 )
      ::oBtnImportarVenta:lEnabled := .F.
   ENDIF
   ::oED_RFC:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IVAExit( oSender, oNextCtl ) CLASS TFormHanasho
   IF oSender:value> 0
      ::oCbxTipoIvaGeneral:nIndex:= 1
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoIvaGeneralExit( oSender, oNextCtl ) CLASS TFormHanasho

   ::oCbxTipoIvaPartida:nIndex:= ::oCbxTipoIvaGeneral:nIndex
   IF ::oCbxTipoIvaGeneral:nIndex==1
      ::oED_IVA:Value:= ::oSQLEmpresas:iva
      ::oCbxTipoIvaGeneral:Cargo:= ""
   ELSEIF ::oCbxTipoIvaGeneral:nIndex==2
      ::oCbxTipoIvaGeneral:Cargo:= "Cafe"
   ENDIF
   IF ::oBevel113:Cargo!=NIL
      IF ::oBevel113:Cargo=="EDITAR"
         ::oED_FechaVenta:SetFocus(.T.)
      ENDIF
   ELSE
      ::oED_FolioVenta:SetFocus(.T.)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FolioBilleteExit( oSender, oNextCtl ) CLASS TFormHanasho
   LOCAL lReturn, nCuenta, lExisteVenta

   IF !Empty( oSender:value )
      oSender:cargo:= 0
      lReturn := ::ImportarTotalCon_ISR()
      lExisteVenta := lReturn
      IF lExisteVenta
         ::oED_TotalBillete:lEnabled:= .T.
         ::oED_CostoItem:Cargo:= ::oED_TotalBillete:Value
         ::oED_IdItem:Value:= "CONSU-00"
         ::oED_CantidadItem:Value:= 1
         ::oED_TotalBillete:SetFocus(.T.)
         RETURN .T.
      ELSE
         RETURN .F.
      ENDIF
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_TotalBilleteExit( oSender, oNextCtl ) CLASS TFormHanasho
   ::oED_CostoItem:Value:= oSender:value
   ::oED_CostoItem:Cargo:= oSender:value

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditSatClick( oSender ) CLASS TFormHanasho
  LOCAL lDatosFiscales,cTipoComprobante,cFormaDePago,cMetodoDePago,cTipoImpuesto
  LOCAL cUsoCFDI,cRegimen,nIva,cSQLQuery,cNumeroMes,cPeriocidad,cNumeroAnio,nn

  ::oTimerCount:Stop()
  lDatosFiscales:= .F.
  WITH OBJECT TFormABCDatosFiscales():New(Self)
       FOR nn:= 1 to Len( :oCbxPeriocidadGenerico:aItems )
           IF ::oSQLHistorico:periocidad!=NIL .and. !Empty( ::oSQLHistorico:periocidad )
              IF Left( :oCbxPeriocidadGenerico:aItems[nn], 2 )==ALLTRIM( ::oSQLHistorico:periocidad )
                 :oCbxPeriocidadGenerico:nIndex:= nn
              ENDIF
           ENDIF
       NEXT
       FOR nn:= 1 TO Len(:oCbxMesGenerico:aItems)
           IF ::oSQLHistorico:numero_mes!=NIL .and. !Empty( ::oSQLHistorico:numero_mes )
              IF Left(:oCbxMesGenerico:aItems[nn],2)==StrZero( Month(Date()),2)
                 :oCbxMesGenerico:nIndex:= nn
              ENDIF
           ENDIF
       NEXT
       IF ::oSQLHistorico:numero_anio!=NIL .and. !Empty( ::oSQLHistorico:numero_anio )
          IF StrZero(:oED_YearGenerico:value,4)== StrZero( Year(Date()), 4 )
             :oED_YearGenerico:Value:= ::oSQLHistorico:numero_anio
          ENDIF
       ELSE
          :oED_YearGenerico:Value:= Year( Date() )
       ENDIF
       cPeriocidad:= :oCbxPeriocidadGenerico:aItems[:oCbxPeriocidadGenerico:nIndex]
       cPeriocidad:= Left(cPeriocidad,2)
       cNumeroAnio:= IF( :oED_YearGenerico:Value==NIL .OR. :oED_YearGenerico:Value==0,Year(Date()),:oED_YearGenerico:Value)
       :oCbxTipoComprobante:Cargo:= ::oSQLHistorico:tipo_comprobante
       :oNE_FolioFactura:Value:= ::oSQLHistorico:folio_factura
       :oED_FechaFactura:Value:= ::oSQLHistorico:fecha_factura
       :oED_FechaFactura:lReadOnly:= .T.
       :oNE_HoraFactura:Value:= ::oSQLHistorico:hora_factura
       :oED_FormaDePago:Value:= ::oSQLHistorico:forma_pago
       :oED_MetodoDePago:Value:= ::oSQLHistorico:metodo_pago
       :oED_TipoImpuesto:Value:= ::oSQLHistorico:tipo_impuesto
       :oED_UsoCFDI:Value:= ::oSQLHistorico:uso_cfdi
       :oED_Regimen:Value:= ::oSQLHistorico:regimen_receptor
       :oCbxTipoComprobante:SetFocus(.T.)
       :ShowModal()
       IF :nModalResult == mrYES
          cNumeroMes:= :oCbxMesGenerico:aItems[:oCbxMesGenerico:nIndex]
          cNumeroMes:= Left( cNumeroMes,2)
          cPeriocidad:= :oCbxPeriocidadGenerico:aItems[:oCbxPeriocidadGenerico:nIndex]
          cPeriocidad:= Left(cPeriocidad,2)
          IF :oED_YearGenerico:Value==0
             :oED_YearGenerico:Value:= Year( Date() )
             cNumeroAnio:= AllTrim(Str(:oED_YearGenerico:Value))
          ELSE
             cNumeroAnio:= AllTrim(Str(:oED_YearGenerico:Value))
          ENDIF

          cTipoImpuesto:= :oED_TipoImpuesto:Value
          cTipoComprobante:= :cTipoComprobante
          cFormaDePago := :oED_FormaDePago:Value
          cMetodoDePago:= :oED_MetodoDePago:Value
          cTipoImpuesto:= :oED_TipoImpuesto:Value
          cUsoCFDI     := :oED_UsoCFDI:Value
          cRegimen     := :oED_Regimen:Value
          nIva         := :oED_IVA:Value
          lDatosFiscales:= .T.
       ENDIF
  END WITH
  ::SetFocus(.T.)
  IF lDatosFiscales
     cSQLQuery:= "UPDATE facturas_historico SET "          + ;
                 "tipo_comprobante='" + cTipoComprobante   + "'," +;
                 "tipo_impuesto='"    + cTipoImpuesto      + "'," +;
                 "forma_pago='"       + cFormaDePago       + "'," +;
                 "metodo_pago='"      + cMetodoDePago      + "'," +;
                 "iva_porciento='"    + AllTrim(str(nIva)) + "'," +;
                 "uso_cfdi='"         + cUsoCFDI +"',"+;
                 "periocidad='"       + cPeriocidad      + "'," +;
                 "numero_anio='"      + cNumeroAnio      + "'," +;
                 "numero_mes='"       + cNumeroMes       + "'," +;
                 "regimen_receptor='" + cRegimen +"' "+;
                 "WHERE "+;
                 "folio_factura='" + ::oSQLHistorico:folio_factura +"' AND "+;
                 "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) +"' AND "+;
                 "estatus='P'"
     AppData:oMySQLMain:Execute(cSQLQuery)
     IF AppData:oMySQLMain:Execute(cSQLQuery)
         MsgStop("DATOS ACTUALIZADOS!...")
     ELSE
        MsgStop(AppData:oMySQLMain:LastError() )
     ENDIF
     ::oSQLHistorico:Refresh()
  ENDIF
  ::oTimerCount:Enable()
  ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_NoFacturasConsumoExit( oSender, oNextCtl ) CLASS TFormHanasho
   IF oSender:value > 1
      ::oED_TotalVentaOG:Value:= ::oED_TotalVentaOG:Value
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CondicionPagoExit( oSender, oNextCtl ) CLASS TFormHanasho
   IF ::oBevel113:Cargo=="EDITAR"
      IF ::oFP_FoliosCuenta:lEnabled
         ::oED_FechaVenta:SetFocus(.T.)
      ENDIF
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditDomicilioClick( oSender ) CLASS TFormHanasho
   ::EditarDatosCliente()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnComplementoPagosClick( oSender ) CLASS TFormHanasho

  ::oTimerCount:Stop()

  WITH OBJECT TFormComplementoPagos():New(Self)
       :oED_FechaCfdiPagos:Value:= Date()
       :oNE_HoraFacturaPagos:Value:= Time()
       :oED_RfcPagos:Value:= ::oSQLHistorico:RFC_CLIENTE
       :oNE_NombreCustomer:Value:= ::oSQLHistorico:NOM_CLIENTE
       :oED_FolioInternoPagos:cargo:= ::oSQLHistorico:folio_factura
       :oNE_UUID_Pagos:cargo:= ::oSQLHistorico:uuid
       :oED_RfcPagos:SetFocus(.T.)
       :ShowModal()
       IF :nModalResult == mrYES
       ENDIF
  END WITH
  ::SetFocus(.T.)
  ::oTimerCount:Enable()
  ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDeliClick( oSender ) CLASS TFormHanasho

  IF !ChkAutorizacion()
     RETURN NIL
  ENDIF

  IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
     ::SQLDetalle:Cancel()
  ENDIF
  IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
  ENDIF

  ::oTimerCount:Stop()

  WITH OBJECT TFormDeliRappi():New(Self)
       :oEDM_RfcDeli:SetFocus(.T.)
       :ShowModal()
       IF :nModalResult == mrYES
       ENDIF
  END WITH
  ::oSQLHistorico:Refresh()
  ::oSQLDetalle:Refresh()

  ::SetFocus(.T.)
  ::oTimerCount:Enable()
  ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnStatusCancelClick( oSender ) CLASS TFormHanasho
   LOCAL cUUID,cSQLQuery

   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      RETURN .F.
   ENDIF
   IF !MsgBoxOG( "Cancelar CFDI!", ;
             "Folio.: "+::oSQLHistorico:folio_factura+CRLF+;
             "RFC...: "+::oSQLHistorico:rfc_cliente+CRLF+;
             "Nombre: "+::oSQLHistorico:nom_cliente,;
             "Va a CANCELAR el CFDI seleccionado.. esta seguro?",;
             "YESNO" )
         ::oDBBrowse2:SetFocus(.T.)
         RETURN .F.
   ENDIF
   cUUID:= AllTrim(::oSQLHistorico:uuid)

   cSQLQuery:= "UPDATE facturas_historico SET "+;
               "acuse_sat=''," + ;
               "vigente='X' WHERE "+;
               "uuid='" + cUUID + "' AND "+ ;
               "id_empresa='" + AppData:cIDCompany + "'"
   AppData:oMySqlMain:Execute(cSQLQuery)
   ::oSQLHistorico:RefreshCurrent()
   ::oDBBrowse2:Refresh()
   ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImportarXML2SQLClick( oSender ) CLASS TFormHanasho
   LOCAL cMes_Anio,cDirXML,cDirPDF,cFileXML

   IF !MsgBoxOG( "DESEA CONTINUAR", ;
             "FOLIO.: "+::oSQLHistorico:folio_factura+CRLF+;
             "RFC...: "+::oSQLHistorico:rfc_cliente+CRLF+;
             "NOMBRE: "+::oSQLHistorico:nom_cliente,,"YESNO" )
         RETURN .F.
   ENDIF

   cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"

   cFileXML:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

   Load_XML(cFileXML,.F.)

RETURN Nil

//------------------------------------------------------------------------------
FUNCTION SendToWhatsApp( cPhone, cMsg, aAttach, Self )
LOCAL oShell, aFiles := {}, aOthers  := {}, lRet

 DEFAULT aAttach TO {}

 If (lRet := !Empty( cPhone ))
  If !Empty( aAttach )
   If( !HB_ISARRAY( aAttach ), aAttach := { aAttach }, )
   AEval( aAttach, {|cFile| If( HB_ISSTRING( cFile ) .AND. File( cFile ), AAdd( aFiles, cFile), AAdd( aOthers, cFile ) ) } )
  EndIf

  cMsg  := StrTran( cMsg, CRLF, "%0D%0A" )

  oShell := CreateObject( "WScript.Shell" )
  oShell:Run( "whatsapp://send?phone="+cPhone+"&text="+cMsg, 0, .T. )
  // SysWait( 0.2 )
  If !Empty( aFiles )
      WITH OBJECT TClipboard():New()
         IF :Open()
            :Empty()
            :SetText( aFiles )
            :Close()
         ENDIF
         oShell:SendKeys( "^v" )
      END
  EndIf
  /*
  AEval( aOthers, <|u|
                      If FW_CopyToClipBoard( u, 2 ) .OR. FW_CopyToClipBoard( u )
                       SysWait( 1 )
                       oShell:SendKeys( "^v" )
                       SysWait( 1 )
                      EndIf
                      RETURN NIL
                  > )
   */
   oShell:SendKeys("~")
 EndIf
RETURN lRet

//------------------------------------------------------------------------------
METHOD ED_PeriocidadBtnClick( oSender, Value ) CLASS TFormHanasho
  LOCAL cSQLQuery,oCata,oSQLTabla,nn,aPeriodos

  aPeriodos:= { "01 Diario", ;
                "02 Semanal", ;
                "03 Quincenal", ;
                "04 Mensual", ;
                "05 Bimestral" }

   WITH OBJECT oSQLTabla:= TMemDataSet():New( Self )
       :lAbortOnErrors:= .F.
       :lDisplayErrors:= .T.
       :lReadOnly:= .F.
       :Create()
       WITH OBJECT :AddField( "id_periodo" )
            :cType:= "C"
            :nLen := 3
       END WITH
       WITH OBJECT :AddField( "nombre_periodo" )
            :cType:= "C"
            :nLen := 40
       END WITH
       :Open()
       FOR nn:= 1 TO 5
          :AddNew()
          :id_periodo:= Left( aPeriodos[nn], 2 )
          :nombre_periodo:= SubStr( aPeriodos[nn], 4 )
          :Update()
       NEXT
       :GoTop()
   END WITH

  oCata:= TFormHelpTablas():New( Self )
  oCata:cTableName:=  "PERIODOS"
  oCata:cText:= "Catálogo de periocidad"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_periodo"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_periodo"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla:Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_Periocidad:Value:= oCata:cID_Codigo
     ::oNE_Periocidad:Value:= oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_PeriocidadExit( oSender, oNextCtl ) CLASS TFormHanasho
  LOCAL nn,aPeriodos

  aPeriodos:= { "01 Diario", ;
                "02 Semanal", ;
                "03 Quincenal", ;
                "04 Mensual", ;
                "05 Bimestral" }

  FOR nn:= 1 TO 5
      IF ::oED_Periocidad:Value== Left( aPeriodos[nn], 2 )
         ::oNE_Periocidad:Value:= SubStr( aPeriodos[nn], 4 )
      ENDIF
  NEXT

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_NumeroMesExit( oSender, oNextCtl ) CLASS TFormHanasho
  LOCAL aMeses,nn

  aMeses:= { "01 Enero","02 Febrero","03 Marzo","04 Abril","05 Mayo","06 Junio", ;
             "07 Julio","08 Agosto","09 Septiembre","10 Octubre","11 Noviembre","12 Diciembre" }

  FOR nn:= 1 TO 12
      IF AllTrim(oSender:value)==Left(aMeses[nn],2)
         ::oNE_NombreMes:Value:= SubStr( aMeses[nn],4 )
      ENDIF
  NEXT nn

RETURN Nil

//------------------------------------------------------------------------------
