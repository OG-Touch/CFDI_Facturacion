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

#define EMAIL_CFDI 1

#xtranslate redondear(<nVal>,<nDec>) => val(str(<nVal>,20,<nDec>))

STATIC nLenPagos,oSQLDetalleCafe,dFecha_Global,xFolio_Global,cEmpresa_Global
STATIC cKilos_Global

CLASS TFormFacturasOG FROM TForm

   COMPONENT oFontBrw AS TFont
   COMPONENT oFontDet AS TFont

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

   COMPONENT oFolderPage2
   COMPONENT oBV_Head
   COMPONENT oArrayBrowse1Column1
   COMPONENT oBrwDetalleColumn3
   COMPONENT oTimerCount
   COMPONENT oBrwDetalleColumn6
   COMPONENT oSQLiteDS
   COMPONENT oMemDSUUID
   COMPONENT oFolderPage3
   COMPONENT oBevel21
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
   COMPONENT oSQLHistorico
   COMPONENT oSQLItems
   COMPONENT oFolderGlobal
   COMPONENT oFP_TodasLasVenta
   COMPONENT oFP_Propinas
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
   COMPONENT oBevel118
   COMPONENT oED_FolioInicial
   COMPONENT oED_FolioFinal
   COMPONENT oLabel363
   COMPONENT oBtnSoloPropinas
   COMPONENT oBrwDetalleColumn1
   COMPONENT oBtnEditarTotales
   COMPONENT oFP_Transfer
   COMPONENT aBrwTransfer
   COMPONENT oBV_Detalle
   COMPONENT oBV_UUIDMain
   COMPONENT oLabel393
   COMPONENT oLabel368
   COMPONENT oLabel394
   COMPONENT oCbxNumeroMes
   COMPONENT oCbxPeriocidad
   COMPONENT oToolBar
   COMPONENT oFlatBtn1
   COMPONENT oFlatBtn2
   COMPONENT oFlatBtn3
   COMPONENT oFlatBtn4
   COMPONENT oFlatBtn6
   COMPONENT oFlatBtn7
   COMPONENT oFlatBtn8
   COMPONENT oFlatBtn9
   COMPONENT oFlatBtn10
   COMPONENT oFlatBtn11
   COMPONENT oFlatBtn12
   COMPONENT oFlatBtn13
   COMPONENT oBevel13
   COMPONENT oLB_Sucursal
   COMPONENT oLB_PAC
   COMPONENT oBV_ImgOG
   COMPONENT oFlatBtn14
   COMPONENT oLB_HostMySQL
   COMPONENT oFlatBtn15
   COMPONENT oFlatBtn16
   COMPONENT oBevel57
   COMPONENT oBevel61
   COMPONENT oBtnEditarConcepto
   COMPONENT oBtnSaveConcepto
   COMPONENT oBV_HeadCFDI
   COMPONENT oSP_DatosCliente
   COMPONENT oBV_Clientes
   COMPONENT oBevel90
   COMPONENT oNE_CodeCliente
   COMPONENT oNE_NombreCliente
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
   COMPONENT oBtnRefacturar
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
   COMPONENT oBtnFacturaIA
   COMPONENT oBtnFilterFacturas
   COMPONENT oLB_ConceptoFactura
   COMPONENT oBtnEditDomicilio
   COMPONENT oBtnJalarKileado
   COMPONENT oLB_EnviandoCorreo
   COMPONENT oBevel180
   COMPONENT oSplitter1
   COMPONENT oBtnComplementoPagos
   COMPONENT oBtnDeli
   COMPONENT oBtnStatusCancel
   COMPONENT oBtnImportarXML2SQL
   COMPONENT oPM_Global
   COMPONENT oBtnSaveKilos
   COMPONENT oLabel420
   COMPONENT oBevel183
   COMPONENT oME_PrecioKilo
   COMPONENT oTabsFolderPage1
   COMPONENT oDBBrowse3Column1
   COMPONENT oDBBrowse3Column2
   COMPONENT oDBBrowse3Column3
   COMPONENT oDBBrowse3Column4
   COMPONENT oDBBrowse3Column5
   COMPONENT oDBBrowse3Column6
   COMPONENT oDBBrowse3Column7
   COMPONENT oDBBrowse3Column8
   COMPONENT oDBBrowse3Column9
   COMPONENT oDBBrowse3Column10
   COMPONENT oBrwDetalleMain
   COMPONENT oBevel184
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
   COMPONENT oLabel417
   COMPONENT oLabel416
   COMPONENT oLabel418
   COMPONENT oLabel411
   COMPONENT oLabel415
   COMPONENT oLabel409
   COMPONENT oLabel112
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
   COMPONENT oBevel176
   COMPONENT oED_FormaDePago
   COMPONENT oNE_FormaDePago
   COMPONENT oBevel114
   COMPONENT oBevel115
   COMPONENT oBevel116
   COMPONENT oED_UsoCFDI
   COMPONENT oNE_UsoCFDI
   COMPONENT oBevel129
   COMPONENT oED_Regimen
   COMPONENT oNE_RegimenReceptor
   COMPONENT oBevel178
   COMPONENT oBevel130
   COMPONENT oED_IVA
   COMPONENT oCbxTipoIvaGeneral
   COMPONENT oED_CondicionPago
   COMPONENT oED_DateOfSales
   COMPONENT oED_FolioBillete
   COMPONENT oED_NoFacturasManual
   COMPONENT oED_TotalBillete
   COMPONENT oED_FacturadoManual
   COMPONENT oLabel412
   COMPONENT oLabel413
   COMPONENT oLabel414
   COMPONENT oED_YearGenerico
   COMPONENT oCbxMesGenerico
   COMPONENT oCbxPeriocidadGenerico
   COMPONENT oFolderItemsCaptura
   COMPONENT oFP_FoliosCuenta
   COMPONENT oFolderPage9
   COMPONENT oBevel100
   COMPONENT oBevel101
   COMPONENT oLabel359
   COMPONENT oLabel360
   COMPONENT oBevel106
   COMPONENT oBV_Items
   COMPONENT oBevel136
   COMPONENT oBevel135
   COMPONENT oED_NombreItem
   COMPONENT oLabel154
   COMPONENT oED_UnidadSat
   COMPONENT oNE_NombreUnidad
   COMPONENT oED_ClaveSAT
   COMPONENT oBevel137
   COMPONENT oBtnOkPartida
   COMPONENT oBtnUndoPartida
   COMPONENT oBV_MenuLeft
   COMPONENT oBtnAddRecord
   COMPONENT oBtnDelItem
   COMPONENT oBtnObs
   COMPONENT oBtnActivarManual
   COMPONENT oBrwDetalle
   COMPONENT oBrwDetalleColumn8
   COMPONENT oBrwDetalleColumn9
   COMPONENT oBrwDetalleColumn10
   COMPONENT oBV_MenuBotones
   COMPONENT oBevel12
   COMPONENT oGB_Aceptar
   COMPONENT oGB_Cancelar
   COMPONENT oBV_Totales
   COMPONENT oBevel141
   COMPONENT oLabel76
   COMPONENT oNE_Sumatoria
   COMPONENT oLabel79
   COMPONENT oNE_ImporteIVA
   COMPONENT oLabel397
   COMPONENT oNE_SubTotal
   COMPONENT oBevel181
   COMPONENT oBevel182
   COMPONENT oLabel396
   COMPONENT oNE_ImporteISR
   COMPONENT oLabel410
   COMPONENT oNE_TotalGeneral
   COMPONENT oLabel361
   COMPONENT oLabel398
   COMPONENT oBevel185
   COMPONENT oCbxCajas
   COMPONENT oED_FechaVenta
   COMPONENT oED_FolioVenta
   COMPONENT oCbxTipoConsumo
   COMPONENT oBevel186
   COMPONENT oBevel187
   COMPONENT oLabel407
   COMPONENT oED_TotalFacturado
   COMPONENT oLabel399
   COMPONENT oED_PropinaDeTarjeta
   COMPONENT oLabel367
   COMPONENT oED_ComisionTarjeta
   COMPONENT oBevel121
   COMPONENT oLabel366
   COMPONENT oED_TotalMasPropinas
   COMPONENT oBevel188
   COMPONENT oBtnImportarVenta
   COMPONENT oBtnOtroFolio
   COMPONENT oBevel189
   COMPONENT oLabel26
   COMPONENT oLabel155
   COMPONENT oLabel22
   COMPONENT oBevel190
   COMPONENT oED_CantidadItem
   COMPONENT oED_Unidad
   COMPONENT oED_CostoItem
   COMPONENT oBevel191
   COMPONENT oLabel405
   COMPONENT oLabel160
   COMPONENT oLabel403
   COMPONENT oBevel192
   COMPONENT oED_ImporteIVA
   COMPONENT oED_PrecioIVA
   COMPONENT oED_ISRpartida
   COMPONENT oLabel20
   COMPONENT oED_IdItem
   COMPONENT oLabel159
   COMPONENT oCbxTipoIvaPartida
   COMPONENT oBevel193
   COMPONENT oED_ImportePartida
   COMPONENT oLabel404
   COMPONENT oED_ISRporRetener
   COMPONENT oBevel194
   COMPONENT oLabel162
   COMPONENT oLabel406
   COMPONENT oED_SubTotalISR
   COMPONENT oBrwFacturasMod
   COMPONENT oFlatBtn19
   COMPONENT oFlatBtn21
   COMPONENT oNE_NumeroDeFactura
   COMPONENT oNE_FechaDeFactura
   COMPONENT oBevel195
   COMPONENT oBtnBrowseDetalle
   COMPONENT oChkSinPropinas
   COMPONENT oLB_CondicionPago
   COMPONENT oBtnDisenio
   COMPONENT oBevel196
   COMPONENT oLabel449
   COMPONENT oNE_FechaTicket
   COMPONENT oLabel450
   COMPONENT oNE_FolioTicket
   COMPONENT oLabel451
   COMPONENT oNE_TotalTicket
   COMPONENT oLB_IVA
   COMPONENT oLabel452
   COMPONENT oBevel197
   COMPONENT oED_NumeroAnio
   COMPONENT oLabel453
   COMPONENT oED_DiasSemana
   COMPONENT oBevel198
   COMPONENT oBevel199
   COMPONENT oLabel270
   COMPONENT oLabel281
   COMPONENT oLabel271
   COMPONENT oLabel315
   COMPONENT oLabel316
   COMPONENT oBevel200
   COMPONENT oNE_ClaveItemGlobal
   COMPONENT oNE_ClaveSATGlobal
   COMPONENT oNE_UnidadSatGlobal
   COMPONENT oNE_CantidaGlobal
   COMPONENT oNE_NoIdentificacion
   COMPONENT oED_DescripcionGlobal
   COMPONENT oED_Concepto
   COMPONENT oLabel454
   COMPONENT oMEM_Cliente
   COMPONENT oBevel201
   COMPONENT oED_RFC
   COMPONENT oChkGenerico
   COMPONENT oLabel455
   COMPONENT oLabel421
   COMPONENT oED_TotalVentaOG
   COMPONENT oED_MetodoDePago
   COMPONENT oNE_MetodoDePago
   COMPONENT oED_TipoDeImpuesto
   COMPONENT oNE_TipoDeImpuesto
   COMPONENT oLabel456
   COMPONENT oBtnToExcel
   COMPONENT oChkPorKilos

   DATA lAddChg,lClosed,lRfcOk,lEditarFactura,lExisteVenta,lAddItems,lEditCliente,lAuth  INIT .F.
   DATA aNotas,aRemisiones,aCuartos,aCajas,aSales,aCredito,aDebito,aCash,aDatosPorLotes,aTransfer,aPropinas INIT {}
   DATA cID_Cliente,nDevice,aTerminales,nSumaDeIVA,cType_Customer,nCapturaItem,oMemDSPagos,nRecnoHistorico
   DATA aFolioVenta,lShutDown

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
   METHOD Cancelar_CFDI( oSender )
   METHOD ConsultarEstatusCancelacion()
   METHOD RefrescarFacturaActual()
   METHOD Cancelar_Folio()
   METHOD CalculaLinea( nLinea, lRefresh )
   METHOD CalculaTotal( lRefreshBrowse, lGetDto )
   METHOD CalculaTotalGlobal(lRefreshBrowse)
   METHOD ReCalcularIVA( oSender )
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
   METHOD CrearPDFConFolio(oSender)
   METHOD RM_VentasChange( oSender, nIndex, nOldIndex )
   METHOD ToolBarItem18Click( oSender )
   METHOD ReportesDeFacturas(nReporte)
   METHOD BtnExcelClick( oSender )
   METHOD PrinterCFDI_Rollo()
   METHOD PrinterCFDI_Carta()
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
   METHOD EditarFechaHora()
   METHOD BtnEditarTotalesClick( oSender )
   METHOD FlatBtn13Click( oSender )
   METHOD FlatBtnFacturaGlobal( oSender )
   METHOD ImportarVentasGtWvW()
   METHOD FlatBtn14Click( oSender )
   METHOD FlatBtn15Click( oSender )
   METHOD BtnEditarConceptoClick( oSender )
   METHOD BtnSaveConceptoClick( oSender )
   METHOD BtnDoctosClick( oSender )
   METHOD BtnFolioVentaClick( oSender )
   METHOD BtnEjecutarClick( oSender )
   METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex )
   METHOD BtnRefacturarClick( oSender )
   METHOD FormShow( oSender )
   METHOD FlatBtn17Click( oSender )
   METHOD BtnFacturaIAClick( oSender )
   METHOD CbxTipoDoctoGlobalChange( oSender, nIndex, nOldIndex )
   METHOD EditarNotas()
   METHOD BtnFilterFacturasClick( oSender )
   METHOD EditarDatosCliente( oSender )
   METHOD EditarDomicilioCliente( oSender )
   METHOD BtnOkFacturaGlobalDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD BtnGrabarFacturaGlobalDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD BtnJalarKileadoClick( oSender )
   METHOD BtnJalarKileadoDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD ImportarTotalCon_ISR()
   METHOD EditarDatosFiscales(oSender)
   METHOD BtnEditDomicilioClick( oSender )
   METHOD BtnComplementoPagosClick( oSender )
   METHOD BtnDeliClick( oSender )
   METHOD BtnStatusCancelClick( oSender )
   METHOD BtnImportarXML2SQLClick( oSender )
   METHOD TimbrarFactura( nApagar )
   METHOD SendEmail()
   METHOD SendWhatsApp()
   METHOD BtnSaveKilosClick( oSender )
   METHOD ME_PrecioKiloExit( oSender, oNextCtl )
   METHOD BrwNotasDeVentaColumn8HeaderClick( oSender, nFlags, nPosX, nPosY )
   METHOD BrwDetalleMainColumn5DrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect )
   METHOD BtnCambiarFechaClick( oSender )
   METHOD CbxTipoComprobanteExit( oSender, oNextCtl )
   METHOD ED_FormaDePagoBtnClick( oSender, Value )
   METHOD ED_FormaDePagoExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD ED_RegimenExit( oSender, oNextCtl )
   METHOD ED_IVAExit( oSender, oNextCtl )
   METHOD CbxTipoIvaGeneralExit( oSender, oNextCtl )
   METHOD ED_FolioBilleteExit( oSender, oNextCtl )
   METHOD ED_TotalBilleteExit( oSender, oNextCtl )
   METHOD ED_UnidadSatBtnClick( oSender, Value )
   METHOD ED_UnidadSatExit( oSender, oNextCtl )
   METHOD BtnCapturaClick( oSender )
   METHOD BtnCancelCapturaClick( oSender )
   METHOD BtnAddRecordClick( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnNotasItemClick( oSender )
   METHOD BtnActivarManualClick( oSender )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
   METHOD BrwDetalleColumn4Edit( oSender, Value, lMultiEdit )
   METHOD BrwDetalleColumn4PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwDetalleColumn4Exit( oSender, oGridEdit, oNextCtl )
   METHOD GB_AceptarClick( oSender )
   METHOD GB_AceptarDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD GB_CancelarClick( oSender )
   METHOD ED_FolioVentaExit( oSender, oNextCtl )
   METHOD ED_PropinaDeTarjetaExit( oSender, oNextCtl )
   METHOD ED_ComisionTarjetaExit( oSender, oNextCtl )
   METHOD BtnImportarVentaClick( oSender )
   METHOD BtnImportarVentaDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD BtnOtroFolioClick( oSender )
   METHOD ED_CantidadItemExit( oSender, oNextCtl )
   METHOD ED_CostoItemExit( oSender, oNextCtl )
   METHOD ED_ISRpartidaExit( oSender, oNextCtl )
   METHOD ED_IdItemExit( oSender, oNextCtl )
   METHOD ED_IdItemKeyDown( oSender, nKey, nFlags )
   METHOD ED_IdItemBtnClick( oSender, Value )
   METHOD CbxTipoIvaPartidaExit( oSender, oNextCtl )
   METHOD BrwFacturasModDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect )
   METHOD BrwFacturasModContextMenu( oSender, nX, nY, oCol, nIndex )
   METHOD BrwFacturasModChange( oSender, lRowChanged )
   METHOD Timbrar_VirtualXML(oSender)
   METHOD Timbrar_Varias_VirtualXML()
   METHOD ShutDown_PC( oSender )
   METHOD BtnBrowseItems( oSender )
   METHOD FlatBtn19Click( oSender )
   METHOD ChkSinPropinasChange( oSender, lNewValue )
   METHOD ED_CondicionPagoBtnClick( oSender, Value )
   METHOD ED_CondicionPagoExit( oSender, oNextCtl )
   METHOD ActualizaMesasADS()
   METHOD ActualizaMesasTouch()
   METHOD ActualizaMesasTimbrado( cAviso )
   METHOD BtnDisenioClick( oSender )
   METHOD CbxNumeroMesExit( oSender, oNextCtl )
   METHOD CbxPeriocidadExit( oSender, oNextCtl )
   METHOD ED_FechaNotasVentaChange( oSender )
   METHOD BtnSoloPropinasClick( oSender )
   METHOD BrwFacturasModDblClick( oSender, nKeyFlags, oCol, nIndex )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD ChkGenericoChange( oSender, lNewValue )
   METHOD ED_TotalVentaOGExit( oSender, oNextCtl )
   METHOD ED_MetodoDePagoBtnClick( oSender, Value )
   METHOD ED_MetodoDePagoExit( oSender, oNextCtl )
   METHOD ED_TipoDeImpuestoBtnClick( oSender, Value )
   METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl )
   METHOD MEM_ClienteExit( oSender, oNextCtl )
   METHOD GrabarDetalle_old()
   METHOD BtnGrabarFacturaGlobalClick_old()
   METHOD BtnToExcelClick( oSender )

   METHOD FacturasPorLotesKilos()
   METHOD FacturaGlobalPorKilos(cFormaDePago)

ENDCLASS

#include "BrwFacturasOG.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturasOG
  LOCAL nTop,nLeft,nWidth,nHeight,nEle,oSQLPagos,cFechaUno,cFechaDos,aFacturas, aFacs
  LOCAL dFecha,dFechaUno,dFechaDos,aMeses,nMes,nMesActual,cMes,cSQLQuery, aYears, nPos
  LOCAL cID_Caja,aCajas,nLenCajas,nn,aMenus,cDataType,aFormasPago,cFieldName
  LOCAL nValor,cTipoSoftware,cField,cIniFile

  cKilos_Global:= .F.
  ::lShutDown:= .F.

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
  ::lEditCliente:= .F.
  // 184621526@OgM


  AppData:oMySQLMain:lAllowProcessMessages:= .F.
  AppData:lApagarPC:= .F.

  ::oParent:oTabsMenu:lEnabled:= .F.
  ::oParent:oTabsMenu:Hide()
  ::SetBounds( 0, 0, ::oParent:oMdiClient:nWidth, ::oParent:oMdiClient:nHeight )
  ::oLB_Sucursal:cText := Application:oMainForm:oLBExEmpresa:cText
  // PAC con el que se timbra junto al RFC (naranja si es pruebas).
  PacMostrarEtiqueta( ::oLB_PAC )
  ::oED_FechaUnoFiltro:Value:= Date() - 5
  ::oED_FechaDosFiltro:Value:= Date()

  ::oPM_Global:aItems[1]:OnClick:= {|| ::FacturaGlobalAutho("CON") }
  ::oPM_Global:aItems[3]:OnClick:= {|| ::FacturaGlobalAutho("KILOS") }
  ::oPM_Global:aItems[1]:nImage:= 1
  ::oPM_Global:aItems[3]:nImage:= 2
  ::oPM_Global:aItems[1]:cMessage:= "Generar facturar automática <Con> IVA incluido"
  ::oPM_Global:aItems[3]:cMessage:= "Generar facturar automática de KILOS"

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
  // Estatus de cancelacion ante el SAT del registro actual (igual que SIA, Rozep y SOS).
  ::oPM_BrowseMain:AddSeparator()
  ::oPM_BrowseMain:AddItem( "Consultar estatus de cancelación" )
  ATail( ::oPM_BrowseMain:aItems ):OnClick:= {|| ::ConsultarEstatusCancelacion() }
  // Icono 14 = cancelacion en proceso (reloj de arena). En Rozep/SOS esta en el .xfm.
  ::oBrwFacturasMod:oImageList:Add( "Por_Cancelar_20x20" )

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
         AvisoGrande( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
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

   cIniFile:= FileSetExtension( Application:cFilename, ".ini" )
   WITH OBJECT TIni():New( cIniFile )
        :AddSection("FacturaGlobal")
        :SetEntry("FacturaGlobal","Factura con propinas", "SIN" )
   END WITH
   cIniFile:= FileSetExtension( Application:cFilename, ".ini" )
   WITH OBJECT TIni():New( cIniFile )
        :AddSection("Contador")
        :SetEntry("Contador","Email contador", "" )
   END WITH
   ::oBrwDetalleMain:oFooter:oFont:= TFont():Create( "Consolas", 9, 1, 580 )

   ::oFontBrw:= TFont():Create( "Consolas", 11,, 400 )
   ::oFontDet:= TFont():Create( "Consolas", 11,, 520 )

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
   ::oChkSinPropinas:lEnabled:= .F.
   ::oChkPorKilos:lEnabled:= .F.

   // ::oBtnImportarVenta:lEnabled := .F.
   ::lEditarFactura:= .F.
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"

   nMesActual := Month( Date() )
   ::nDevice := 1
   ::oBtnEjecutar:Cargo:= "998877"
   ::oBtnEjecutar:Click()
   ::oBrwFacturasMod:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,aFormasPago,cTipoSoftware,oSQLFacturas,oSQLVentas,cValor,cFactura,nFacturado

   IF ::oSQLEmpresas:FieldExist("factura_manual")
      IF ::oSQLEmpresas:factura_manual=="SI"
         ::oFlatBtn15:lEnabled:= .T.
      ENDIF
   ENDIF
   IF AppData:oDSOreGTouch==NIL
       WITH OBJECT ::oSQLiteDS:= TSQLiteDataSource():New( Self )
           :cPassword := ConexionClave( 1 )
           :lDateAsString := .T.
           :cConnect:= "DataBase\Parametros.db"
           :Create()
       END WITH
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
             :lAutoReconnect:= .T.
              :Create()
         END
         IF AppData:oDSOreGTouch:IsError()
             AvisoGrande( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                      "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                      AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
            RETURN .F.
         ENDIF
         IF ! AppData:oDSOreGTouch:Connect()
             AvisoGrande( "NO ES POSIBLE LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                      "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                      AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:Connect()-SoftAdmin" )
            RETURN .F.
         ENDIF
         IF !AppData:oDSOreGTouch:Execute( "USE " +AppData:oDSOreGTouch:cDataBase )
            AvisoGrande( "NO FUE POSIBLE ABRIR LA BASE DE DATOS <OREGANO TOUCH>","OreganoGourmet, Facturación" )
            RETURN .F.
         ENDIF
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
   oSQLFacturas:=NIL
   oSQLVentas  :=NIL
   Wait_Off()
   ::oBtnEjecutar:Click()
   ::oBrwFacturasMod:GoBottom()
   ::oBrwFacturasMod:SetFocus(.T.)
   ::oTimerCount:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormFacturasOG

   ::oSQLHistorico:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()

   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()

   ::oParent:SetFocus(.T.)
   ::oFontBrw:End()
   ::oFontDet:End()

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFactura(cTipoDeFactura) CLASS TFormFacturasOG
   LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,nIndex,oScr,aFormasPago

   ::oTimerCount:Stop()

   IF cTipoDeFactura==NIL
      cTipoDeFactura:= "Ingreso"
   ENDIF

   ::oBevel47:nClrPane:= 0xD8E9EC
   ::oLabel319:nClrText:= clWindowText
   ::oBevel47:Refresh(.T.)

   IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
      Wait_Off()
      AvisoGrande( "Limite de folios CFDI Asignados" )
      RETURN .F.
   ENDIF
   ::oED_FormaDePago:lEnabled:= .T.
   WITH OBJECT ::oCbxTipoComprobante
        :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                    "(N)-Nómina", "(P)-Pago" }
        :aItemsBound:= { "I", "E", "T", "N", "P" }
        :nIndex:= 1
   END WITH
   cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
   aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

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
        :nIndex:= 1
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
         AvisoGrande( "NO EXISTEN CAJAS DEFINIDAS EN OREGANO-GOURMET.., POR FAVOR VERIFIQUE", "OreganoGoourmet" )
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
   ENDIF
   Wait_Off()
   ::oTabCtrl:nIndex:= 1
   ::oFolderPage2:lEnabled:= .T.
   ::oFolderPage3:lEnabled:= .F.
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
   ::oBtnDelItem:lEnabled := .T.
   ::oFolderPage2:Show()

   ::oED_FolioVenta:Value:= 0
   ::oED_PropinaDeTarjeta:Value:= 0
   ::oED_ComisionTarjeta:Value:= 0
   ::oED_TotalMasPropinas:Value:= 0
   ::oNE_FolioFactura:Value := ::oSQLEmpresas:fol_facturas + 1
   ::oNE_HoraFactura:Value := Time()

   ::oSQLHistorico:AddNew()
   ::oSQLHistorico:condiciones_pago:= "CONTADO"
   ::oSQLHistorico:fecha_venta:= Date()
   ::oSQLHistorico:hora_factura := Time()

   IF ::oSQLEmpresas:iva > 0
      ::oSQLHistorico:iva_porciento:= ::oSQLEmpresas:iva
   ELSE
      ::oSQLHistorico:iva_porciento:= 16
   ENDIF
   ::oLB_IVA:cText:= AllTrim( Str( ::oSQLEmpresas:iva, 5, 0 ) ) + " % I.V.A."

   ::oED_MetodoDePago:Value:= "PUE"
   ::oED_TipoDeImpuesto:Value:= "002"
   ::oMEM_Cliente:Value:= ""

   IF cTipoDeFactura=="Cafe"
      WITH OBJECT ::oCbxTipoConsumo
            :nIndex:= 3
            :lEnabled:= .F.
      END WITH
      WITH OBJECT ::oCbxTipoIvaGeneral
           :nIndex:= 2
           :Cargo:= "Cafe"
      END WITH
      ::oED_IVA:Value:= 0
   ELSE
      WITH OBJECT ::oCbxTipoConsumo
            :nIndex:= 1
            :lEnabled:= .F.
      END WITH
      WITH OBJECT ::oCbxTipoIvaGeneral
           :nIndex:= 1
      END WITH
      IF ::oSQLEmpresas:iva > 0
         ::oED_IVA:Value:= ::oSQLEmpresas:iva
      ELSE
         ::oED_IVA:Value:= 16
      ENDIF
      ::oLB_IVA:cText := AllTrim( Str( ::oED_IVA:value, 5, 0 ) ) + " % I.V.A."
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
          AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                   :cLastError, "Error de conexion.." )
          RETURN NIL
       ENDIF
   END WITH

   IF cTipoDeFactura=="Ingreso" .OR. cTipoDeFactura=="Cafe"
      ::oBevel100:Show()
      ::oBevel106:Show()
      ::oFP_FoliosCuenta:lEnabled:= .T.
      ::oFolderItemsCaptura:nIndex:= 1
      ::oFolderPage9:lEnabled:= .F.
      ::oLabel411:nClrText:= clGray
      ::oLabel415:nClrText:= clGray
      ::oED_FolioBillete:lEnabled:= .F.
      ::oED_DateOfSales:lEnabled:= .F.
      ::oFolderItemsCaptura:Cargo:= NIL
   ELSE
      WITH OBJECT ::oCbxTipoIvaPartida
           :aItems:= { "IVA Incluido", "Sin IVA" }
           :nIndex:= 1
      END WITH
      ::oFolderItemsCaptura:Cargo:= "Manual"
      ::oBevel100:Hide()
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
   ::oNE_ClaveCliente:Value:= ""

   ::oED_FormaDePago:Value:= ""
   ::oED_Regimen:Value:= ""

   ::oED_FechaFactura:Value:= Date()
   ::oED_DateOfSales:Value:= Date()
   ::oED_FechaVenta:Value := Date()

   ::oBtnImportarVenta:lEnabled := .T.
   ::nCapturaItem:= 0
   ::oGB_Aceptar:Cargo:= "AddRecord"
   ::oCbxPeriocidadGenerico:nIndex:= 1

   FOR nn:= 1 TO Len(::oCbxMesGenerico:aItems)
       IF Left(::oCbxMesGenerico:aItems[nn],2)==StrZero( Month(Date()),2)
          ::oCbxMesGenerico:nIndex:= nn
       ENDIF
   NEXT
   ::oMEM_Cliente:lEnabled:= .F.
   ::oED_FechaVenta:lEnabled:= .T.
   ::oED_FolioVenta:lEnabled:= .T.
   ::oED_YearGenerico:Value:= Year( ::oED_FechaFactura:Value )
   ::oED_FechaFactura:Refresh()
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD Editar_Factura( oSender ) CLASS TFormFacturasOG
   LOCAL aCFDI,cString

   IF ::oSQLHistorico:tipo_cfdi=="Normal"
      IF ::oSQLHistorico:UUID==NIL .OR. Empty( ::oSQLHistorico:UUID )
         ::oToolBar:lEnabled:= .F.
         // oSender:lEnabled:= .F.
         ::EditarFactura()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         IF ::oSQLHistorico:estatus=="P"
            aCFDI:= {"","","","","","","",""}

            TEXT INTO cString
                  UPDATE facturas_historico SET
                         certificado_cfdi=?,
                         sello_cfdi=?,
                         cadena_original=?,
                         certificado_sat=?,
                         sello_timbre=?,
                         cadena_timbre=?,
                         uuid=?,
                         fecha_timbrado=?
                         WHERE folio_factura=? AND fecha_factura=?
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
                        ::oSQLHistorico:folio_factura,;
                        ::oSQLHistorico:fecha_factura)
            AppData:oMySQLMain:Execute(cString)
            ::oSQLHistorico:RefreshCurrent()
            ::EditarFactura()
            ::oSQLHistorico:RefreshCurrent()
        ELSE
           MsgBoxOG( "Factura", ; // cTexto
                     "La factura ya se encuentra timbrada no puede editarla","",,,.F.)
        ENDIF
      ENDIF
   ELSEIF ::oSQLHistorico:tipo_cfdi="Global"
      IF ( ::oSQLHistorico:tipo_factura=="Cliente" .OR. ;
           ::oSQLHistorico:tipo_factura=="Clientes" .OR. ;
           ::oSQLHistorico:tipo_factura=="Normal" )

            IF ::oSQLHistorico:UUID==NIL .OR. Empty( ::oSQLHistorico:UUID )
               ::EditarFactura()
               ::oSQLHistorico:RefreshCurrent()
            ELSE
                 MsgBoxOG( "Factura", ; // cTexto
                           "La factura ya se encuentra timbrada no puede editarla","",,,.F.)
            ENDIF

      ELSE
         IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
            ::EditFacturaGlobal()
            ::oSQLHistorico:RefreshCurrent()
         ELSE
              MsgBoxOG( "Factura", ; // cTexto
                        "La factura ya se encuentra timbrada no puede editarla","",,,.F.)
         ENDIF
      ENDIF
   ENDIF
   RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormFacturasOG
  LOCAL aDetalle, nSubTotal, nIVA, nTotal, nImporteIVA, lTieneIVA, lMasIVA, nPerIVA
  LOCAL cSQLQuery, aSQLQuery, nLenItems,aCajas,nLenCajas,nIndex,nn,cID_Caja,aFormasPago

  IF ::oBrwFacturasMod:oDataSet:RecCount() == 0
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
         AvisoGrande( "NO EXISTEN CAJAS DEFINIDAS EN OREGANO-GOURMET.., POR FAVOR VERIFIQUE", "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      DBSelectArea("cajas");DBGoTop()
      DO WHILE !Eof()
         AAdd( aCajas, {cajas->ID,cajas->DESCRIP} )
         cajas->( DBSkip() )
      ENDDO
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
   ::nRecnoHistorico:= ::oSQLHistorico:Recno()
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
   IF ::oSQLClientes:RecCount()>0
      ::oNE_CodeCliente:Value:= ::oSQLClientes:id_cliente
      ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
   ENDIF
   ::oED_FormaDePago:lEnabled:= .T.
   ::lAddChg := .F.
   ::lEditarFactura:= .T.
   ::oED_IVA:Cargo:= ""
   ::oNE_FolioFactura:Value := ::oSQLHistorico:FOLIO_FACTURA
   ::oNE_ClaveCliente:Value := ::oSQLHistorico:ID_CLIENTE
   ::oED_RFC:Value          := ::oSQLHistorico:RFC_CLIENTE
   ::oED_FechaFactura:Value := ::oSQLHistorico:FECHA_FACTURA
   ::oED_FechaFactura:Cargo := ::oSQLHistorico:FECHA_FACTURA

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

      ::oED_RFC:Value         := ::oSQLHistorico:rfc_cliente
      ::oED_FormaDePago:Value := ::oSQLHistorico:forma_pago
      ::oED_MetodoDePago:Value:= ::oSQLHistorico:metodo_pago
      ::oED_TipoDeImpuesto:Value:= ::oSQLHistorico:tipo_impuesto
      ::oED_UsoCFDI:Value := ::oSQLHistorico:uso_cfdi
      ::oED_Regimen:Value := ::oSQLHistorico:regimen_receptor
      ::oMEM_Cliente:Value:= ::oSQLHistorico:nom_cliente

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

      ::oED_MetodoDePago:Value:= ::oSQLHistorico:metodo_pago
      ::oED_TipoDeImpuesto:Value:= ::oSQLHistorico:tipo_impuesto

      IF ::oSQLHistorico:metodo_pago=="PUE"
         ::oNE_MetodoDePago:Value:= "Pago en una sola exhibición"
      ELSEIF ::oSQLHistorico:metodo_pago=="PIP"
         ::oNE_MetodoDePago:Value:= "Pago inicial y parcialidades"
      ELSEIF ::oSQLHistorico:metodo_pago=="PPD"
         ::oNE_MetodoDePago:Value:= "Pago en parcialidades o diferido"
      ELSE
         ::oNE_MetodoDePago:Value:= "** NO DEFINIDO **"
      ENDIF

      IF ::oSQLHistorico:tipo_impuesto=="001"
         ::oNE_TipoDeImpuesto:Value:= "ISR"
      ELSEIF ::oSQLHistorico:tipo_impuesto=="002"
         ::oNE_TipoDeImpuesto:Value:= "IVA"
      ELSEIF ::oSQLHistorico:tipo_impuesto=="003"
         ::oNE_TipoDeImpuesto:Value:= "IEPS"
      ELSE
         ::oNE_TipoDeImpuesto:Value:= "** NO DEFINIDO **"
      ENDIF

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

      ::oED_Regimen:Value:= ::oSQLHistorico:regimen_receptor
      ::oED_IVA:Value    := ::oSQLHistorico:iva_porciento

      ::oBV_MenuLeft:lEnabled:= .t.
      ::nCapturaItem:= 0
      ::lAddItems:= .T.
      ::oBV_Head:lEnabled := .T.
      ::oED_FechaVenta:Value:= Date()
      ::oED_RFC:SetFocus(.T.)
   ELSE
      ::oGB_Aceptar:Cargo:= ""
      ::oCbxCajas:lEnabled:= .F.
      // ::oBtnImportarVenta:lEnabled:= .F.
      ::oBV_Head:lEnabled := .F.
      ::oBtnDelItem:lEnabled := .T.
      AvisoGrande( "NO SE PUEDE EDITAR ESTA FACTURA..." )
      RETURN .F.
      // ::oLB_StatusTimbrado:cText := "Factura Timbrada"
   ENDIF
   ::oFolderItemsCaptura:nIndex:= 0
   ::oFolderPage9:lEnabled:= .F.
   ::oFP_FoliosCuenta:lEnabled:= .F.

   IF ! OG_EsManual( ::oSQLHistorico:anticipo_concepto )
      ::oFolderItemsCaptura:Cargo:= NIL
      ::oFolderItemsCaptura:nIndex:= 1
      ::oFP_FoliosCuenta:lEnabled:= .T.
   ELSE
      ::oFolderItemsCaptura:Cargo:= "Manual"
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

   ::oED_FechaVenta:Value:= Date() //::oSQLHistorico:fecha_venta
   ::oED_IVA:Value:= ::oSQLHistorico:iva_porciento
   ::oBevel113:Cargo:= "EDITAR"
   ::oCbxTipoConsumo:lEnabled:= .F.
   ::oCbxCajas:lEnabled:= .F.
   IF Empty(::oED_FechaVenta:Value)
      ::oED_FechaVenta:Value:= Date()
   ENDIF
   // ::oED_IVA:Value:= ::oSQLHistorico:iva_porciento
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
      IF ::oBrwDetalle:nLen > 0
         ::oED_FechaVenta:lEnabled:= .F.
         ::oED_FolioVenta:lEnabled:= .F.
         ::oBrwDetalle:SetFocus(.T.)
      ELSE
         ::oED_FolioVenta:SetFocus(.T.)
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaGlobal( oSender ) CLASS TFormFacturasOG
  LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aID_Cliente,cIniFile,cPeriocidad,aFormasPago,cFieldName
  LOCAL oSQLPublico

  ::oBevel47:nClrPane:= 0xD8E9EC
  ::oTimerCount:Stop()

  ::oChkFacturarPorLote:lEnabled:= .T.
  ::oChkSinPropinas:lEnabled:= .T.
  ::oChkPorKilos:lEnabled:= .F.

  ::oChkFacturarPorLote:lChecked:= .F.
  ::oChkSinPropinas:lChecked:= .F.
  ::oChkPorKilos:lChecked:= .F.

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
          IF AppData:oDSOreGTouch:IsError()
              AvisoGrande( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                       "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                       AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
             RETURN .F.
          ENDIF
          IF ! AppData:oDSOreGTouch:Connect()
              AvisoGrande( "NO ES POSIBLE LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                       "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                       AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:Connect()-SoftAdmin" )
             RETURN .F.
          ENDIF
          IF !AppData:oDSOreGTouch:Execute( "USE " +AppData:oDSOreGTouch:cDataBase )
             AvisoGrande( "NO FUE POSIBLE ABRIR LA BASE DE DATOS <OREGANO TOUCH>","OreganoGourmet, Facturación" )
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
   ::oBrwNotasDeVenta:aArrayData:= {}
   ::oBrwPropinas:aArrayData:= {}

   ::lAuth:= .F.

   ::oBtnGrabarFacturaGlobal:lEnabled:= .T.
   ::oBtnGrabarFacturaGlobal:lVisible:= .T.
   ::oBtnSaveKilos:lVisible:= .F.
   ::oBtnJalarKileado:lEnabled:= .F.
   ::oRM_Ventas:lEnabled:= .T.
   ::oNE_FolioFacturaGlobal:Cargo:= "Add"

   ::oChkFacturarPorLote:lEnabled:= .T.
   ::oChkSinPropinas:lEnabled:= .T.
   ::oChkPorKilos:lEnabled:= .F.

   ::oChkFacturarPorLote:lChecked:= .F.
   ::oChkSinPropinas:lChecked:= .F.
   ::oChkPorKilos:lChecked:= .F.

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
METHOD FacturaGlobalAutho(cConSin) CLASS TFormFacturasOG
  LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aID_Cliente,cIniFile,cPeriocidad,aFormasPago,cFieldName
  LOCAL oSQLPublico,cPrecioKilo


  ::oBtnOkFacturaGlobal:lEnabled:= .T.
  ::oBevel47:nClrPane:= 0xD8E9EC
  ::oTimerCount:Stop()

  ::oChkFacturarPorLote:lEnabled:= .T.
  ::oChkSinPropinas:lEnabled:= .T.
  ::oChkPorKilos:lEnabled:= .F.

  ::oChkFacturarPorLote:lChecked:= .F.
  ::oChkSinPropinas:lChecked:= .F.
  ::oChkPorKilos:lChecked:= .F.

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
          IF AppData:oDSOreGTouch:IsError()
              AvisoGrande( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                       "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                       AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
             RETURN .F.
          ENDIF
          IF ! AppData:oDSOreGTouch:Connect()
              AvisoGrande( "NO ES POSIBLE LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                       "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                       AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:Connect()-SoftAdmin" )
             RETURN .F.
          ENDIF
          IF !AppData:oDSOreGTouch:Execute( "USE " +AppData:oDSOreGTouch:cDataBase )
             AvisoGrande( "NO FUE POSIBLE ABRIR LA BASE DE DATOS <OREGANO TOUCH>","OreganoGourmet, Facturación" )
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
   ::oRM_Ventas:lEnabled:= .T.
   ::oNE_FolioFacturaGlobal:Cargo:= "Add"

   ::oChkFacturarPorLote:lEnabled:= .T.
   ::oChkSinPropinas:lEnabled:= .T.
   ::oChkPorKilos:lEnabled:= .F.

   ::oChkFacturarPorLote:lChecked:= .F.
   ::oChkSinPropinas:lChecked:= .F.
   ::oChkPorKilos:lChecked:= .F.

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

   IF Empty(::oED_FechaNotasVenta:Value)
      ::oED_FechaNotasVenta:Value:= Date()
   ENDIF
   ::oCbxIVAGlobal:PostMsg( WM_KEYDOWN, VK_RETURN, 0 )

   IF cConSin=="KILOS"
      cKilos_Global:= .T.
      cSQLQuery:= "SELECT rvoe FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"

      cPrecioKilo:= AppData:oMySQLMain:QueryValue( cSQLQuery )
      IF cPrecioKilo!=NIL
         IF !Empty(AllTrim(cPrecioKilo))
            ::oME_PrecioKilo:Value:= Val(cPrecioKilo)
         ENDIF
      ENDIF
      ::oBtnOkFacturaGlobal:lEnabled:= .F.
      ::oBtnOkFacturaGlobal:Redraw()
      ::oChkPorKilos:lChecked:= .F.
      ::oBtnSaveKilos:lVisible:= .T.
      ::oBtnSaveKilos:lEnabled:= .T.
      ::oBtnJalarKileado:lVisible:= .T.
      ::oBtnGrabarFacturaGlobal:lVisible:= .F.
      ::oBtnJalarKileado:Click()
   ELSE
      ::oChkSinPropinas:lChecked:= .F.
      ::oChkFacturarPorLote:lChecked:= .F.
      ::oChkPorKilos:lChecked:= .F.

      IF cConSin=="CON"
         ::oCbxIVAGlobal:nIndex:= 2
      ELSE
         ::oCbxIVAGlobal:nIndex:= 1
      ENDIF
      cKilos_Global:= .F.
      ::oBtnSaveKilos:lVisible:= .F.
      ::oBtnJalarKileado:lVisible:= .F.
      ::oBtnGrabarFacturaGlobal:lVisible:= .T.
      ::oBtnOkFacturaGlobal:Click()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditFacturaGlobal( oSender ) CLASS TFormFacturasOG
  LOCAL nn,cSQLQuery,cMES_ANIO,cDirXML,cFileVentas,cFilePropinas,nErrorCode,aFormasPago,cFieldName

  ::oTimerCount:Stop()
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
              AvisoGrande( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                       "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                       AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
             RETURN .F.
          ENDIF
          IF ! AppData:oDSOreGTouch:Connect()
              AvisoGrande( "NO ES POSIBLE LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                       "DE OREGANO GOURMET. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
                       AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:Connect()-SoftAdmin" )
             RETURN .F.
          ENDIF
          IF !AppData:oDSOreGTouch:Execute( "USE " +AppData:oDSOreGTouch:cDataBase )
             AvisoGrande( "NO FUE POSIBLE ABRIR LA BASE DE DATOS <OREGANO TOUCH>","OreganoGourmet, Facturación" )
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
         AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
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
   IF ::oSQLHistorico:factura_kilos=="S"
      cKilos_Global:= .T.
   ELSE
      cKilos_Global:= .F.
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
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormFacturasOG
  LOCAL nn,cSQLQuery,oSQLDoctosR,aID_Cliente,aFormasPago

  IF nDesdeMenu == NIL
     nDesdeMenu:= 555
  ENDIF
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
      WITH OBJECT ::oSQLHistorico
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= cSQLQuery
         :Close()
         :lOpen := .T.
         IF !:lOpen
            AvisoGrande( "ERROR: No es posible abrir el archivo de Facturas", "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      END
      // ::oSQLHistorico:Refresh()
      ::oSQLHistorico:GoBottom(.T.)
      ::oBrwFacturasMod:Refresh()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormFacturasOG

   ::oGB_Aceptar:Cargo:= ""
   IF !::oToolBar:lEnabled
      // ::oToolBar:lEnabled := .T.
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
      // ::oToolBar:lEnabled := .T.
   ENDIF
   IF nIndex == 1
      ::oTimerCount:Enable()   // regreso a la lista: se dejo la captura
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
METHOD GrabarDetalle_old() CLASS TFormFacturasOG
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
            AvisoGrande( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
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
         AppData:oMySQLMain:Execute()
         ::oSQLDetalle:Refresh()
      ENDIF
      IF aData != NIL
         FOR EACH aLine IN aData
            IF aLine[ 4 ] > 0
               cSQLQuery:= "SELECT unidad_sat FROM cat_articulos WHERE id_item='" + AllTrim( aLine[ 1 ] ) + "'"
               cUnidad := AppData:oMySQLMain:QueryValue()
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

METHOD GrabarDetalle() CLASS TFormFacturasOG
   LOCAL aLine, nSubTotal, nIVA, nTotal, cUnidad, nImporteIVA
   LOCAL nSubTotalReglon, nDescuentoReglon, nTotalReglon, nLenNotas
   LOCAL aData, cSQLQuery, nIdx

   aData := ::oBrwDetalle:aArrayData
   IF Empty( aData )
      RETURN .F.
   ENDIF

   // 1. Validar y preparar el IVA de forma más directa
   nIVA := IF( ::oED_IVA:value > 0, 1 + ( ::oED_IVA:value / 100 ), 0 )
   nSubTotal := 0
   nTotal    := 0
   nLenNotas := Len( ::aNotas )

   // 2. Iniciar Transacción para asegurar integridad y velocidad
   AppData:oMySQLMain:BeginTrans()
   BEGIN SEQUENCE

      // 3. Limpieza del detalle existente (Corregido el Execute)
      cSQLQuery := "DELETE FROM facturas_detalle WHERE id_empresa='" + AppData:cIDCompany + ;
                   "' AND folio_factura='" + ::oSQLHistorico:folio_factura + "'"
      AppData:oMySQLMain:Execute( cSQLQuery )

      // 4. Abrir el dataset una sola vez sin traer datos (ahorra memoria)
      WITH OBJECT ::oSQLDetalle
         :oDataSource := AppData:oMySQLMain
         :cSelect     := "SELECT * FROM facturas_detalle WHERE 1=0" // Estructura vacía, más rápido
         IF :lOpen ; :Close() ; ENDIF
         :lOpen := .T.
      END WITH

      // 5. Procesado de líneas
      FOR EACH aLine IN aData
         nIdx := aLine:__enumIndex()

         IF aLine[ 4 ] > 0  // Cantidad > 0

            // Optimización: Traer unidad_sat directamente (Idealmente esto debería venir en aData desde el Brw)
            cSQLQuery := "SELECT unidad_sat FROM cat_articulos WHERE id_item='" + AllTrim( aLine[ 1 ] ) + "'"
            cUnidad   := AppData:oMySQLMain:QueryValue( cSQLQuery )
            cUnidad   := IF( Empty( cUnidad ), "NO APLICA", cUnidad )

            // Cálculos del renglón
            nSubTotalReglon  := aLine[ 4 ] * aLine[ 5 ]
            nDescuentoReglon := IF( aLine[ 7 ] > 0, nSubTotalReglon * ( aLine[ 7 ] / 100 ), 0 )
            nTotalReglon     := nSubTotalReglon - nDescuentoReglon

            nImporteIVA := IF( nIVA > 0, nTotalReglon - ( nTotalReglon / nIVA ), 0 )

            // Inserción en Dataset
            ::oSQLDetalle:AddNew()
            ::oSQLDetalle:id_empresa      := ::oSQLHistorico:id_empresa
            ::oSQLDetalle:folio_factura   := ::oSQLHistorico:folio_factura
            ::oSQLDetalle:fecha_factura   := ::oSQLHistorico:fecha_factura
            ::oSQLDetalle:id_item         := aLine[ 1 ]
            ::oSQLDetalle:id_talla        := aLine[ 3 ]
            ::oSQLDetalle:cantidad        := aLine[ 4 ]
            ::oSQLDetalle:precio          := aLine[ 5 ]
            ::oSQLDetalle:subtotal        := nSubTotalReglon
            ::oSQLDetalle:descto1         := aLine[ 7 ]
            ::oSQLDetalle:descuentos      := nDescuentoReglon
            ::oSQLDetalle:iva             := nImporteIVA
            ::oSQLDetalle:total           := nTotalReglon
            ::oSQLDetalle:unidad          := cUnidad

            IF nIdx <= nLenNotas
               ::oSQLDetalle:descripcion_item := ::aNotas[ nIdx ]
            ENDIF

            ::oSQLDetalle:Update()

            nSubTotal += nSubTotalReglon
            nTotal    += nTotalReglon
         ENDIF
      NEXT

      // 6. Actualización del Histórico / Cabecera
      WITH OBJECT ::oSQLHistorico
         nImporteIVA := IF( nIVA > 0, nTotal - ( nTotal / nIVA ), 0 )
         :Edit()
         :SUBTOTAL := nTotal - nImporteIVA // El subtotal real de la factura
         :IVA      := ::oED_IVA:value      // Guardar el porcentaje (ej. 16), no el factor (1.16)
         :TOTAL    := nTotal
         :Update()
      END WITH

      // Si todo va bien, guardamos cambios en la BD
      AppData:oMySQLMain:CommitTrans()

   RECOVER
      AppData:oMySQLMain:RollBack()
      AvisoGrande( "ERROR: No se pudo guardar el detalle de la factura.", "Error de conexión/datos" )
      RETURN .F.
   END SEQUENCE

RETURN .T.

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
   LOCAL lTimbrada := ( "-" $ AllTrim( hb_ValToStr( ::oSQLHistorico:uuid ) ) )

   // Factura timbrada: el folio interno no se cancela (quedaria vigente en el SAT y
   // con su cargo en CxC); se cancela con Cancelar CFDI (2026-12-23).
   IF lTimbrada .AND. !( ::oSQLHistorico:estatus == "C" )
      AvisoGrande( "La factura " + AllTrim( hb_ValToStr( ::oSQLHistorico:FOLIO_FACTURA ) ) + " está timbrada." + CRLF + CRLF + ;
                   "No se puede cancelar solo el folio interno: seguiría vigente ante el SAT y en Cuentas por Cobrar." + CRLF + ;
                   "Para cancelarla use Cancelar CFDI.", "Cancelar folio interno" )
      RETURN NIL
   ENDIF

   IF ::oSQLHistorico:estatus == "C"
      IF PreguntaGrandeNo( "¿Reactivar el folio interno " + AllTrim( hb_ValToStr( ::oSQLHistorico:FOLIO_FACTURA ) ) + "?" + CRLF + CRLF + ;
                             "Solo cambia el estatus en el sistema (de C a A)." + ;
                             IIF( lTimbrada, CRLF + CRLF + "OJO: está timbrada. Reactívela solo si el CFDI NO está cancelado ante el SAT.", "" ), ;
                             "Reactivar folio interno" )
         ::oSQLHistorico:Edit()
         ::oSQLHistorico:estatus := "A"
         ::oSQLHistorico:Update()
         ::oBrwFacturasMod:RefreshCurrent()
      ENDIF
   ELSE
      IF PreguntaGrandeNo( "¿Cancelar el folio interno " + AllTrim( hb_ValToStr( ::oSQLHistorico:FOLIO_FACTURA ) ) + "?" + CRLF + CRLF + ;
                             "Solo cambia el estatus en el sistema; NO cancela el CFDI ante el SAT." + CRLF + ;
                             "Para cancelar ante el SAT use Cancelar CFDI.", "Cancelar folio interno" )
         ::oSQLHistorico:Edit()
         ::oSQLHistorico:estatus := "C"
         ::oSQLHistorico:Update()
         ::oBrwFacturasMod:RefreshCurrent()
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
               ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal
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
            ::oNE_ImporteISR:Value+= :isr_retenido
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
   ::oSQLDetalle:GoTop()
   ::oNE_SubTotal:Value:= ::oNE_Sumatoria:Value + ::oNE_ImporteIVA:Value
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
      xFolioFactura:= IF( ValType(::oNE_FolioFactura:Value)=="N", ;
                          AllTrim(Str(::oNE_FolioFactura:Value)), ;
                          AllTrim(::oNE_FolioFactura:Value))

      cSQLQuery:= "UPDATE facturas_historico SET "+;
                  "sumatoria='"+ AllTrim(Str(::oNE_Sumatoria:Value))+"',"+;
                  "iva='"+ AllTrim(Str(::oNE_ImporteIVA:Value))+"',"+;
                  "descuentos='0.00',"+;
                  "isr_retenido='"+ AllTrim(Str(::oNE_ImporteISR:Value))+"',"+;
                  "total='"+ AllTrim(Str(::oNE_TotalGeneral:Value))+"' "+;
                  "WHERE "+;
                  "folio_factura='"+AllTrim(::oNE_NumeroDeFactura:Value)+"' AND "+;
                  "fecha_factura='"+DToS(::oNE_FechaDeFactura:Value)+"'"

      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oSQLHistorico:RefreshCurrent()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormFacturasOG
  LOCAL cDirXML,cFileXML,cCommand,cMes_Anio

  cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

  cDirXML := SetGetDirXML( cMes_Anio )

  cFileXML := cDirXML + "\" + AllTrim( ::oSQLEmpresas:NIF ) + AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

  IF !File( cFileXML )
     AvisoGrande( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
              cFileXML + CRLF + " GENERE el PDF! y INTENTE de nuevo" )
     RETURN .F.
  ENDIF

  wapi_ShellExecute(::Handle, "open", "XmlViewer.exe", ;
                    cFileXML,Application:cDirectory + "MindFusion XML Viewer", SW_SHOWNORMAL)


RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturasOG
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explorer", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturasOG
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
METHOD Enviar_XML_PDF( oSender ) CLASS TFormFacturasOG

   ::ShowPopupMenu( ::oPM_EnviarCorreo, ;
                    ::oFlatBtn6:nLeft, ::oFlatBtn6:nTop + ::oFlatBtn6:nHeight + 35 )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturasOG

   LOCAL cMes_Anio
   LOCAL cDirXML
   LOCAL cDirPDF
   LOCAL cFileXML
   LOCAL cFilePDF
   LOCAL cSQLQuery
   LOCAL cCorreos
   LOCAL aCorreos := {}

   //--------------------------------------------------------------------------
   // La factura debe estar timbrada
   //--------------------------------------------------------------------------

   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )

      AvisoGrande( ;
         "ES NECESARIO TIMBRAR LA FACTURA ANTES DE ENVIAR POR CORREO..", ;
         "OreganoGourmet," )

      RETURN .F.

   ENDIF

   IF ::oBrwFacturasMod:oDataSet:RecCount() == 0
      RETURN .F.
   ENDIF

   //--------------------------------------------------------------------------
   // Localizar XML y PDF de la factura
   //--------------------------------------------------------------------------

   cMes_Anio := ;
      Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMes_Anio )
   cDirPDF := SetGetDirPDF( cMes_Anio )

   cFilePDF := ;
      cDirPDF + "\" + ;
      AllTrim( ::oSQLEmpresas:NIF ) + ;
      AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ;
      ".PDF"

   cFileXML := ;
      cDirXML + "\" + ;
      AllTrim( ::oSQLEmpresas:NIF ) + ;
      AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ;
      ".XML"

   //--------------------------------------------------------------------------
   // Generar PDF si todavía no existe
   //--------------------------------------------------------------------------

   IF ! File( cFilePDF )
      ::Generar_PDF( 55, .F. )
   ENDIF

   //--------------------------------------------------------------------------
   // Obtener correos registrados del cliente
   //--------------------------------------------------------------------------

   IF ::oSQLHistorico:rfc_cliente != "XAXX010101000"

      IF ::oSQLHistorico:id_cliente != NIL .AND. ;
         ! Empty( ::oSQLHistorico:id_cliente )

         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT email FROM cat_clientes " + ;
            "WHERE id_cliente=? AND nif=?", ;
            ::oSQLHistorico:id_cliente, ;
            ::oSQLHistorico:rfc_cliente )

      ELSE

         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT email FROM cat_clientes WHERE nif=?", ;
            ::oSQLHistorico:rfc_cliente )

      ENDIF

      cCorreos := AppData:oMySQLMain:QueryValue( cSQLQuery )

   ELSE

      cCorreos := ""

   ENDIF

   IF cCorreos != NIL .AND. ! Empty( AllTrim( cCorreos ) )
      aCorreos := hb_ATokens( cCorreos, "," )
   ENDIF

   //--------------------------------------------------------------------------
   // Abrir nuevo módulo genérico de correo
   //--------------------------------------------------------------------------

   WITH OBJECT TFormEnvioDeCorreo():New( Self )

      :nTipoDocumento := EMAIL_CFDI

      IF ::oSQLHistorico:id_cliente == NIL
         :cIdCliente := ""
      ELSE
         :cIdCliente := AllTrim( ::oSQLHistorico:id_cliente )
      ENDIF

      :cNombreCliente := AllTrim( ::oSQLHistorico:NOM_CLIENTE )
      :cRFCCliente    := AllTrim( ::oSQLHistorico:rfc_cliente )

      :cFolioDocumento := AllTrim( ::oSQLHistorico:FOLIO_FACTURA )
      :dFechaDocumento := ::oSQLHistorico:fecha_factura

      :cArchivoXML := cFileXML
      :cArchivoPDF := cFilePDF

      :aDestinatarios := aCorreos

      // IMPORTANTE:
      // New() ya ejecutó FormInitialize().
      // Los DATA ya están cargados en este punto.
      :CargarDocumento()

      :ShowModal()

   END WITH

   // Releer el renglon: el envio graba send_email=S en la base y sin esto el
   // icono del sobre no aparecia hasta volver a cargar la lista.
   ::SetFocus( .T. )
   ::oSQLHistorico:RefreshCurrent()
   ::oBrwFacturasMod:Refresh()

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendWhatsApp( oSender ) CLASS TFormFacturasOG
   LOCAL nCuantos,nRecno,cMES_ANIO,cDirXML,cDirPDF,cFileXML,cFilePDF,cSQLQuery

   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      AvisoGrande("ES NECESARIO TIMBRAR LA FACTURA ANTES DE ENVIAR POR CORREO..","OreganoGourmet,")
      RETURN .F.
   ENDIF
   Wait_On("Adjuntando los archivos del CFDI..")
   IF ::oBrwFacturasMod:oDataSet:RecCount() > 0
      nRecno:= ::oSQLHistorico:Recno()
      cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
                   StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

      cDirXML:= SetGetDirXML( cMES_ANIO )
      cDirPDF:= SetGetDirPDF( cMES_ANIO )

      cFilePDF := cDirPDF + "\" + ;
         AllTrim( ::oSQLEmpresas:NIF ) + ;
         AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"

      cFileXML:= cDirXML + "\" +;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

      IF !File( cFilePDF )
         ::Generar_PDF(55,.F.)
      ENDIF
   ENDIF
   WITH OBJECT TFormSendWhatsApp():New(Self)
      IF File( cFileXML )
         :oLsB_Adjuntos:AddItem( cFileXML )
      ENDIF
      IF File( cFilePDF )
         :oLsB_Adjuntos:AddItem( cFilePDF )
      ENDIF
      :oED_Telefono:SetFocus()
      :ShowModal()
      :End()
      :oParent:End()
   END WITH
   ::Enable()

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
  LOCAL cAcuse, cUUID, cSQLQuery, hRes

  // Cancelacion ante el SAT (CancelarCFDI_SAT, OreganoCancelar.prg; SW o VirtualXML
  // segun el PAC). Solo se marca cancelada si el SAT confirma (202). Con 201 queda
  // por_cancelar='S' (reloj de arena y texto naranja) y la factura sigue vigente.
  IF ValType( ::oSQLHistorico:uuid ) != "C" .OR. At( "-", ::oSQLHistorico:uuid ) == 0
     RETURN NIL
  ENDIF
  cUUID := AllTrim( ::oSQLHistorico:uuid )

  // Ya hay una solicitud de cancelacion en proceso: no se manda otra (OreganoCancelar).
  IF CancelacionEnProcesoConsultar( cUUID, ::oSQLHistorico:folio_factura, @hRes )
     IF hRes != NIL
        ::RefrescarFacturaActual()
     ENDIF
     RETURN NIL
  ENDIF

  cAcuse := CancelarCFDI_SAT( Self, cUUID, ;
                              AllTrim( ::oSQLHistorico:folio_factura ), ;
                              AllTrim( ::oSQLHistorico:rfc_cliente ), ;
                              ::oSQLHistorico:total, ;
                              ::oSQLHistorico:nom_cliente )

  IF !Empty( cAcuse )
     cSQLQuery := AppData:oMySqlMain:BuildSQLSt( ;
                     "UPDATE facturas_historico SET acuse_sat=?,estatus='X',vigente='X' " + ;
                     "WHERE uuid=? AND id_empresa=?", cAcuse, cUUID, AppData:cIDCompany )
     AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  // 201 (pendiente: reloj y naranja) o 202 (cancelado): redibujar el renglon.
  ::RefrescarFacturaActual()

RETURN NIL

//------------------------------------------------------------------------------
// Menu contextual: estatus de cancelacion del registro actual ante el SAT
// (ConsultarCancelacionCFDI, OreganoCancelar.prg; la misma que SIA, Rozep y SOS).
//------------------------------------------------------------------------------
METHOD ConsultarEstatusCancelacion() CLASS TFormFacturasOG
   LOCAL hRes

   IF ! ::oSQLHistorico:lOpen .OR. ::oSQLHistorico:RecCount() == 0 .OR. ::oSQLHistorico:Eof()
      AvisoGrande( "Seleccione el CFDI que desea consultar.", "Estatus de cancelación" )
      RETURN NIL
   ENDIF

   hRes := ConsultarCancelacionCFDI( ::oSQLHistorico:uuid, ::oSQLHistorico:folio_factura )
   IF hRes != NIL
      ::RefrescarFacturaActual()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// Vuelve a leer el registro actual y redibuja solo ese renglon (despues de
// cancelar con 201/202 o de consultar), sin recargar el browse.
//------------------------------------------------------------------------------
METHOD RefrescarFacturaActual() CLASS TFormFacturasOG

   TRY
      ::oSQLHistorico:RefreshCurrent()
   CATCH
   END TRY
   ::oBrwFacturasMod:RefreshCurrent()

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasOG

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         AvisoGrande( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarTotalVariasCuentas( oSender ) CLASS TFormFacturasOG
RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarTotalUnaCuenta( oSender ) CLASS TFormFacturasOG
RETURN NIL

//------------------------------------------------------------------------------
METHOD ImportarTotalCon_ISR( oSender ) CLASS TFormFacturasOG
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
      OG_AvisoFolioNoExiste( xFolioBillete, ::oED_DateOfSales:Value )
      RETURN .F.
   ENDIF
   IF ::oSQLMesas:STA_VENTA!= "COBRADA" .AND. ::oSQLMesas:STA_VENTA!= "EFECTIVO"
      Wait_Off()
      AvisoGrande("LA CUENTA NO HA SIDO COBRADA, ES NECESARIO PRIMERO CERRAR LA CUENTA","CFDI 4.0")
      RETURN .F.
   ENDIF
   nTotFacturado:= ::oSQLMesas:TOT_FACTURADO
   nTotVenta    := ::oSQLMesas:TOT_VENTA
   IF ::oSQLMesas:TOT_FACTURADO == ::oSQLMesas:TOT_VENTA
      Wait_Off()
      IF PreguntaGrandeNo( "La Venta de Oregano-Gourmet ya se encuentra facturada"+CRLF+;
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
      // Contraseña correcta: se libera el ticket y sigue igual que uno sin facturar
      // (total, forma de pago), sin volver a teclear el folio.
      IF ! lRefacturar .OR. ! ::ReFacturarVenta_ISR()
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
      ::oED_PropinaDeTarjeta:lEnabled:= .F.
      ::oED_PropinaDeTarjeta:Value:= 0 // ::oSQLMesas:propina_tarjeta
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
                        AvisoGrande( "NO SE PUDO REGISTRAR LA FORMA DE PAGO.. VUELVA A TECLEAR EL FOLIO DE VENTA..", "Oregano CFDI")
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
         AvisoGrande( "NO SE PUDO REGISTRAR LA FORMA DE PAGO.. VUELVA A TECLEAR EL FOLIO DE VENTA..", "Oregano CFDI")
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
METHOD CrearPDFConFolio(oSender ) CLASS TFormFacturasOG
  LOCAL lRetorno,cKeyWord,cSQLQuery,cPassword,oSQLClaves

  ::Generar_PDF(55,.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD CrearPDF_CFDI( oSender ) CLASS TFormFacturasOG

  ::Generar_PDF(88,.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD Generar_PDF(nConFolio,lOpenPDF) CLASS TFormFacturasOG
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError,cSQLQuery,nSQLRecno

   IF lOpenPDF==NIL
      lOpenPDF:= .F.
   ENDIF

   IF Empty(::oSQLDetalleMain:cSelect) .OR. ::oSQLDetalleMain:cSelect==NIL
      AvisoGrande("ES NECESARIO QUE PRIMERO SELECCIONE UNA FACTURA", "Oregano CFDI")
      RETURN NIL
   ENDIF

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
      ::Enable()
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
   ::oSQLHistorico:GoTo(nSQLRecno)
   ::oBrwFacturasMod:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD GenerarPDFtoEmail() CLASS TFormFacturasOG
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
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormFacturasOG

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarNotas( oSender ) CLASS TFormFacturasOG

   IF ::oBrwDetalleMain:nLen==0
      AvisoGrande("ES NECESARIO QUE TENGA UN CONCEPTO PARA MODIFICAR")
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
METHOD BtnVentasDelDiaClick( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,oSQLVentas,cTipoSoftware,lFacturar,cQueFacturar,nSubTotal,nIVA,nTotal
   LOCAL nPrecio,aFolios,aLastFolios,nLen,nLastFolio,nFolioFactura,oEmpresa,nTotalTransfer
   LOCAL aPedidos,aPropinas,nn,nImporte,nTotalFacturado,nTotalTarjeta,nTotalEfectivo,aVentas
   LOCAL nFacturado,nSaldoFactura,oSQLOtrosPagos,nOP_Tarjetas,nOP_Efectivo,cTipoTarjeta,cIniFile
   LOCAL nFolioInicial,nFolioFinal,cFolios,nSegundos,cHoras,lValidarFolios,nOP_Transfer,nPingServer
   LOCAL nResult,aOtrosPagos,cFechaKilos,cCuentaConKilos,cFieldName,cQueryEscoba,cDepurado,cFacturaConSinPropina
   LOCAL hFacturados, cClaveTic, cConFactura := "", nConFactura := 0

   IF !Empty(::oED_FechaNVFinal:Value)
      cHoras:= Intervalo72Hrs(Date(),Time(),::oED_FechaNVFinal:Value,Time())
   ELSE
      IF !Empty( ::oED_FechaNotasVenta:Value )
         cHoras:= Intervalo72Hrs(Date(),Time(),::oED_FechaNotasVenta:Value,Time())
      ELSE
         cHoras:= Intervalo72Hrs( Date(), Time(), Date() ,Time())
      ENDIF
   ENDIF

   nSegundos:= TimeAsSeconds(cHoras)

   IF nSegundos > 259200 // 72 Horas
      AvisoGrande( "La fecha de ventas, esta fuera del rango de 72 hrs. "+CRLF+;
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

   ::oRM_Ventas:nIndex:= 0

   IF cTipoSoftware=="OG"
      Wait_On("Importando ventas de Oregano Gourmet, LITE..")
      ImportarGlobalGtWvw(Self)
      Wait_Off()
      ::oED_Concepto:lEnabled:= .T.

      ::oChkFacturarPorLote:lEnabled:= .T.
      ::oChkSinPropinas:lEnabled:= .T.

      IF !Empty(::oED_FechaNVFinal:Value)
         ::oED_Concepto:Value:= "Venta del "+DToC(::oED_FechaNotasVenta:Value) + " AL "+;
                                DToC(::oED_FechaNVFinal:Value )
      ENDIF
      ::oED_Concepto:lEnabled:= .F.

      ::aSales   := AClone( ::oBrwNotasDeVenta:aArrayData )
      ::aCredito := AClone( ::oBrwNotasDeVenta:aArrayData )
      ::aDebito  := AClone( ::oBrwNotasDeVenta:aArrayData )
      ::aCash    := AClone( ::oBrwNotasDeVenta:aArrayData )
      ::aTransfer:= AClone( ::oBrwNotasDeVenta:aArrayData )
      ::aPropinas:= AClone( ::oBrwPropinas:aArrayData )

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
      ::oChkSinPropinas:lChecked:= .F.
      ::oChkFacturarPorLote:lChecked:= .F.
      ::oChkSinPropinas:lEnabled:= .F.
      ::oChkFacturarPorLote:lEnabled:= .F.
      IF ::oED_FolioInicial:Value>0 .AND. ::oED_FolioFinal:Value>0
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta>='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                     "fecha_venta<='" + DToS( ::oED_FechaNVFinal:Value ) +"' AND "+ ;
                     "folio_venta>='" + AllTrim(str(::oED_FolioInicial:Value)) +"' AND "+ ;
                     "folio_venta<='" + AllTrim(str(::oED_FolioFinal:Value)) +"' AND "+ ;
                     "tot_venta<>tot_facturado ORDER BY fecha_venta,folio_venta"
      ELSE
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta>='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                     "fecha_venta<='" + DToS( ::oED_FechaNVFinal:Value ) +"' AND "+ ;
                     "tot_venta<>tot_facturado ORDER BY fecha_venta,folio_venta"
      ENDIF
   ELSE
      IF ::oED_FolioInicial:Value>0 .AND. ::oED_FolioFinal:Value>0
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta='"  + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                     "folio_venta>='" + AllTrim(str(::oED_FolioInicial:Value)) +"' AND "+ ;
                     "folio_venta<='" + AllTrim(str(::oED_FolioFinal:Value)) +"' AND "+ ;
                     "tot_venta<>tot_facturado ORDER BY fecha_venta,folio_venta"
      ELSE
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                     "tot_venta<>tot_facturado ORDER BY fecha_venta,folio_venta"

         cQueryEscoba:= "SELECT estado FROM cortes_ventas WHERE "+ ;
                        "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) +"'"
      ENDIF
   ENDIF

   nResult:= MySQLPingSesionBD()
   IF AppData:oDSOreGTouch!=NIL
      IF AppData:oDSOreGTouch:cHost!=NIL
         IF AppData:oMySQLMain:cHost!=AppData:oDSOreGTouch:cHost
            nResult:= MYSQL_PING( AppData:oDSOreGTouch:Handle )
         ENDIF
      ENDIF
   ENDIF

   IF nResult!=0
      AvisoGrande( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
      RETURN .F.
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
      // ::oBrwNotasDeVenta:lEnabled:= .T.
      AvisoGrande( "NO HAY VENTAS CON LA FECHA DE VENTAS" + CRLF + cSQLQuery )
      ::oED_FechaNotasVenta:SetFocus(.T.)
      ::oED_FechaNotasVenta:Redraw()
      RETURN .T.
   ENDIF
   lValidarFolios:= ValidarRangosDeFolios(oSQLVentas)

   IF !lValidarFolios
      ::oBevel46:lEnabled:= .T.
      ::oBtnOkFacturaGlobal:lEnabled:= .T.
      ::oBevel47:lEnabled:= .T.
      // ::oBrwNotasDeVenta:lEnabled:= .T.
      MsgBoxOG( "Validación de Folios", ;
                "No es <CORRECTO!> El Consecutivo de folios de ventas.."+CRLF+;
                "Reviselos en el Módulo Especial de ventas del día" )
      RETURN .F.
   ENDIF
   nPingServer:= 0
   ::oBrwNotasDeVenta:aArrayData:= {}
   ::oBrwPropinas:aArrayData:= {}
   // Tickets con factura de cliente timbrada (aunque no hayan quedado marcados en
   // Oregano Touch): no entran en la global.
   hFacturados := OG_TicketsFacturados( ::oED_FechaNotasVenta:Value, ::oED_FechaNVFinal:Value )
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
      IF oSQLVentas:tot_deliuber > 0
         oSQLVentas:skip()
         LOOP
      ENDIF
      cClaveTic := DToS( oSQLVentas:fecha_venta ) + "|" + AllTrim( hb_ValToStr( oSQLVentas:folio_venta ) )
      IF hb_HHasKey( hFacturados, cClaveTic ) .AND. hFacturados[ cClaveTic ] >= oSQLVentas:tot_venta - 0.05
         nConFactura++
         cConFactura += IIF( Empty( cConFactura ), "", ", " ) + AllTrim( hb_ValToStr( oSQLVentas:folio_venta ) )
         oSQLVentas:skip()
         LOOP
      ENDIF
      IF oSQLVentas:tot_facturado>0
         IF oSQLVentas:tot_venta==oSQLVentas:tot_facturado
            oSQLVentas:skip()
            LOOP
         ENDIF
      ENDIF
      ++nPingServer
      IF nPingServer>30
         nResult:= MySQLPingSesionBD()
         nResult:= MYSQL_PING( AppData:oDSOreGTouch:Handle )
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
      // MsgArray(::oBrwPropinas:aArrayData)
      // OJO AQUI HAY QUE CHECAR EL SALDO DE LO QUE QUEDA POR FACTURAR
      // EL TOTAL DE LA VENTA ES MAYOR QUE LO FACTURADO
      IF oSQLOtrosPagos:RecCount()>0
         nTotalFacturado:= 0
         nTotalTarjeta  := 0
         nTotalEfectivo := 0
         nTotalTransfer := 0
         nSaldoFactura  := 0
         IF oSQLVentas:cuenta_kilosxfacturar==0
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
                  IF oSQLVentas:tot_venta==0
                     nTotal:= oSQLVentas:subtotal
                  ELSE
                     nTotal:= oSQLVentas:tot_venta
                  ENDIF
                  AAdd( ::oBrwNotasDeVenta:aArrayData, ;
                        { DToC(oSQLOtrosPagos:fecha_venta),;              // 1
                          oSQLOtrosPagos:folio_venta, ;                   // 2
                          StrValueField(nTotal), ; // 3
                          StrValueField(oSQLOtrosPagos:tot_efectivo), ;   // 4
                          StrValueField(oSQLOtrosPagos:tot_tarjetas), ;   // 5
                          cTipoTarjeta, ;                                 // 6
                          StrValueField(oSQLOtrosPagos:tot_transfer), ;   // 7
                          StrValueField(oSQLOtrosPagos:tot_facturado), ;  // 8
                          IF( nSaldoFactura<0,0,StrValueField(nSaldoFactura) ), ;         // 9
                          " ", ;                                          // 10 Seleccionado
                          IF(oSQLVentas:folio_factura==NIL,"",oSQLVentas:folio_factura), ;                     // 11
                          IF(oSQLVentas:cuenta_totalkilos==NIL,0.00,StrValueField(oSQLVentas:cuenta_totalkilos)), ;  // 12
                          IF(oSQLVentas:cuenta_kilosxfacturar==NIL,0.00,StrValueField(oSQLVentas:cuenta_kilosxfacturar)) } ) // 13


               ENDIF
               oSQLOtrosPagos:Skip()
            ENDDO
         ELSE
            nSaldoFactura:= 0
            IF oSQLVentas:tot_facturado > 0 .AND. ;
               oSQLVentas:tot_facturado == oSQLVentas:tot_venta
            ELSE
               IF oSQLVentas:tot_tarjeta > 0
                  IF oSQLVentas:tot_facturado >= oSQLVentas:tot_tarjeta
                     nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_tarjeta
                     nTotalTarjeta:= 0
                  ELSE
                     nTotalTarjeta:= oSQLVentas:tot_tarjeta - oSQLVentas:tot_facturado
                     nSaldoFactura:= oSQLVentas:tot_tarjeta - oSQLVentas:tot_facturado
                  ENDIF
                  nTotalTarjeta:= oSQLVentas:cuenta_totalkilos * ::oME_PrecioKilo:Value
                  nSaldoFactura:= oSQLVentas:cuenta_kilosxfacturar * ::oME_PrecioKilo:Value
                  IF oSQLVentas:tot_venta==0
                     nTotal:= oSQLVentas:subtotal
                  ELSE
                     nTotal:= oSQLVentas:tot_venta
                  ENDIF
                  AAdd( ::oBrwNotasDeVenta:aArrayData, ;           //
                        { DToC(oSQLVentas:fecha_venta),;           // 1
                          oSQLVentas:folio_venta, ;                // 2
                          StrValueField(nTotal), ;                 // 3
                          0, ;                                     // 4
                          StrValueField(oSQLVentas:tot_tarjeta), ; // 5
                          oSQLVentas:tipo_tarjeta, ;               // 6
                          0, ;                                     // 7
                          StrValueField(nTotalTarjeta), ;          // 8
                          IF( nSaldoFactura<0,0,StrValueField(nSaldoFactura) ), ;  // 9
                          " ", ;                                  // 10
                          IF(oSQLVentas:folio_factura==NIL,"",oSQLVentas:folio_factura), ;                     // 11
                          IF(oSQLVentas:cuenta_totalkilos==NIL,0.00,StrValueField(oSQLVentas:cuenta_totalkilos)), ;  // 12
                          IF(oSQLVentas:cuenta_kilosxfacturar==NIL,0.00,StrValueField(oSQLVentas:cuenta_kilosxfacturar)) } ) // 13
               ENDIF
            ENDIF
         ENDIF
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
            IF oSQLVentas:tot_venta==0
               nTotal:= oSQLVentas:subtotal
            ELSE
               nTotal:= oSQLVentas:tot_venta
            ENDIF
            AAdd( ::oBrwNotasDeVenta:aArrayData, ;
                  { DToC(oSQLVentas:fecha_venta),;             // 1
                    oSQLVentas:folio_venta, ;                  // 2
                    StrValueField(nTotal), ;                   // 3
                    StrValueField(oSQLVentas:tot_efectivo), ;  //  4
                    StrValueField(oSQLVentas:tot_tarjeta), ;   // 5
                    oSQLVentas:tipo_tarjeta, ;                 // 6
                    StrValueField(oSQLVentas:tot_transfer), ;  // 7
                    StrValueField(oSQLVentas:tot_facturado), ; // 8
                    IF( nSaldoFactura<0,0,StrValueField(nSaldoFactura) ),;  // 9
                    " ", ;                                                  // 10
                    IF(oSQLVentas:folio_factura==NIL,"",oSQLVentas:folio_factura), ;                     // 11
                    IF(oSQLVentas:cuenta_totalkilos==NIL,0.00,StrValueField(oSQLVentas:cuenta_totalkilos)), ;  // 12
                    IF(oSQLVentas:cuenta_kilosxfacturar==NIL,0.00,StrValueField(oSQLVentas:cuenta_kilosxfacturar)) } ) // 13
         ENDIF
      ENDIF
      oSQLVentas:Skip()
    ENDDO
    IF nConFactura > 0
       InfoGrande( "No se incluyen en la factura global " + hb_NToS( nConFactura ) + " ticket(s) que ya tienen factura de cliente timbrada:" + ;
                   CRLF + CRLF + Left( cConFactura, 400 ), "Factura global" )
    ENDIF
    ::oNE_SubTotalGlobal:Value:= 0
    ::oNE_IvaGlobal:Value:= 0
    ::oNE_TotalGlobal:Value:=0
    nLen:= Len(::oBrwNotasDeVenta:aArrayData)

    ::aSales   := AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aCredito := AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aDebito  := AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aCash    := AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aTransfer:= AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aPropinas:= AClone( ::oBrwPropinas:aArrayData )

    ::oBrwPropinas:aArrayData:= {}
    ::aBrwVentasCredito:aArrayData:= {}
    ::aBrwVentasDebito:aArrayData:= {}
    ::aBrwVentasEfectivo:aArrayData:= {}
    ::aBrwTransfer:aArrayData:= {}
    /*
    MsgArray( ::oBrwNotasDeVenta:aArrayData, ;
    {"Fecha","Folio","Total","Efectivo","Tarjeta","Tipo","Transfer","Facturado","Saldo","Sel","Factura","Kilos","KgPorFac"})
    */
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
           nIVA     := 0
           nImporte := aVentas[4]+aVentas[5]
        ELSE
           nSubTotal:= ( aVentas[4]+aVentas[5] ) / 1.16
           nIVA     := (aVentas[4]+aVentas[5])-nSubTotal
           nImporte := aVentas[4]+aVentas[5]
        ENDIF
        ::oNE_SubTotalGlobal:Value+= nSubTotal
        ::oNE_IvaGlobal:Value     += nIVA
        ::oNE_TotalGlobal:Value   += nImporte
    NEXT
    IF !Empty(::oED_FechaNVFinal:Value)
      ::oED_Concepto:Value:= "Venta del "+DToC(::oED_FechaNotasVenta:Value) + " AL "+;
                             DToC(::oED_FechaNVFinal:Value )
    ENDIF
    ::oED_Concepto:lEnabled:= .T.
    ::oED_Concepto:lEnabled:= .F.
    ::oRM_Ventas:lEnabled:= .T.
    ::oChkFacturarPorLote:lEnabled:= .T.
    ::oChkSinPropinas:lEnabled:= .T.

    ::oBrwPropinas:Refresh(.T.)
    ::oBrwNotasDeVenta:Refresh(.T.)
    ::oBrwNotasDeVenta:SetFocus(.T.)

    ::oFP_Cash:lEnabled:= .F.
    ::oFP_Credito:lEnabled:= .F.
    ::oFP_Debito:lEnabled:= .F.
    ::oFP_Transfer:lEnabled:= .F.
    ::oFP_Propinas:lEnabled:= .F.
    ::oFP_TodasLasVenta:lEnabled:= .T.
    ::oFolderGlobal:nIndex:= 1

    IF ::lAuth
       ::oED_FechaNotasVenta:lFocused:= .F.
       cIniFile:= FileSetExtension( Application:cFilename, ".ini" )
       IF ::oSQLEmpresas:NIF=="HEHC960814JT1" .OR. ::oSQLEmpresas:NIF=="GAA200617ND2"
           ::oChkFacturarPorLote:Click()
       ELSE
          WITH OBJECT TIni():New( cIniFile )
               cFacturaConSinPropina:= :GetEntry("FacturaGlobal","Factura con propinas")
               IF Empty(cFacturaConSinPropina) .OR. cFacturaConSinPropina=="SIN"
                  ::oChkSinPropinas:Click()
               ELSE
                  ::oChkFacturarPorLote:Click()
               ENDIF
          END WITH
       ENDIF
       ::oBrwNotasDeVenta:Redraw()
    ENDIF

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
METHOD TimerCountTimer( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,oRecno,dFechaUno,dFechaDos,cFechaUno,cFechaDos,nISR,nDescuentos
   LOCAL aPagos,nn,nLenPagos,nIva,nSumatoria,nImporteIVA,nImporteISR,nSubTotal
   LOCAL aUsoCFD,aRegimen,aFormaPago,aMetodoPago,nLenArray,nImporte,nImporteConDescto

   ::lEditCliente:= .F.

   ::oTimerCount:Stop()
   // Durante la captura (Nuevo/Editar) no se toca la lista: con el AddNew
   // pendiente el timer releia o reabria la lista y el Update podia grabar
   // sobre otro renglon (24-dic-2026: NC B00048125 sobre B00047913 en SIA).
   // Se vuelve a encender al grabar, cancelar o regresar a la lista.
   IF ::oFolderPage2:lEnabled .OR. ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      RETURN NIL
   ENDIF
   IF ::oBrwFacturasMod:oDataSet:RecCount() > 0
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
              AvisoGrande( "No se puede abrir DETALLES" )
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
      nImporte:= 0
      nDescuentos:= 0

      WITH OBJECT ::oSQLDetalleMain
         :GoTop()
         DO WHILE ! :Eof()
            IF ::oSQLDetalleMain:iva_importe > 0
               nIva := ::oSQLDetalleMain:iva_importe
            ELSE
               nIva := 0
            ENDIF
            nISR+= ::oSQLDetalleMain:isr_retenido
            nImporte+=  ( ::oSQLDetalleMain:cantidad * ::oSQLDetalleMain:precio)
            // nImporteConDescto+= ( ::oSQLDetalleMain:cantidad * ::oSQLDetalleMain:precio) - ::oSQLDetalleMain:descuento
            IF ::oSQLDetalleMain:iva_importe > 0
               IF ::oSQLDetalleMain:descuento>0
                  IF !Empty(::oSQLHistorico:folio_venta) .AND. ::oSQLHistorico:total_venta > 0
                     nSumatoria += ::oSQLDetalleMain:subtotal
                     nDescuentos+= IF(::oSQLDetalleMain:descuento!=NIL,::oSQLDetalleMain:descuento,0)
                     nSubTotal  += ::oSQLDetalleMain:total
                     nImporteIVA+= IF(::oSQLDetalleMain:iva_importe!=NIL,::oSQLDetalleMain:iva_importe,0)
                  ELSE
                     nSumatoria += ::oSQLDetalleMain:subtotal_coniva // _coniva
                     nDescuentos+= IF(::oSQLDetalleMain:descuento!=NIL,::oSQLDetalleMain:descuento,0)
                     nSubTotal  += ::oSQLDetalleMain:total
                     nImporteIVA+= IF(::oSQLDetalleMain:iva_importe!=NIL,::oSQLDetalleMain:iva_importe,0)
                  ENDIF
               ELSE
                  nSumatoria += ::oSQLDetalleMain:subtotal_coniva
                  nSubTotal  += ::oSQLDetalleMain:total
                  nImporteIVA+= IF(::oSQLDetalleMain:iva_importe!=NIL,::oSQLDetalleMain:iva_importe,0)
               ENDIF
            ELSE
               nSumatoria += ::oSQLDetalleMain:subtotal
               nDescuentos+= IF(::oSQLDetalleMain:descuento!=NIL,::oSQLDetalleMain:descuento,0)
               nSubTotal  += ::oSQLDetalleMain:total
               nImporteIVA+= IF(::oSQLDetalleMain:iva_importe!=NIL,::oSQLDetalleMain:iva_importe,0)
            ENDIF
            :Skip()
         ENDDO
         :RestoreState(.T.)
      END WITH
      ::oNE_SumatoriaMain:Value:= nSumatoria
      ::oNE_ImporteIvaMain:Value:= nImporteIVA
      ::oNE_TotalGeneralMain:Value:= nSubTotal
      ::oNE_ImporteISRmain:Value:= nISR
      IF nISR > 0
         ::oNE_SubTotalIvaMain:Value:= nSumatoria+nIva
      ELSE
         ::oNE_SubTotalIvaMain:Value:= 0
      ENDIF
      ::oBrwDetalleMain:aCols[5]:cFooter := Transform( nSumatoria, "9,999,999.99" )
      // ::oBrwDetalleMain:aCols[7]:cFooter := Transform( nDescuentos, "9,999,999.99" )
      // ::oBrwDetalleMain:aCols[8]:cFooter := Transform( nISR, "9,999,999.99" )
      ::oBrwDetalleMain:aCols[6]:cFooter := Transform( nImporteIVA, "9,999,999.99" )
      ::oBrwDetalleMain:aCols[7]:cFooter:= Transform( nSubTotal, "9,999,999.99" )
      ::oSQLDetalleMain:GoTop()
   ENDIF
   ::oBrwDetalleMain:lEnabled:= .T.
   ::oBrwFacturasMod:Setfocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD TimerHoraFacturaTimer( oSender ) CLASS TFormFacturasOG
   ::oNE_HoraFactura:Value:= Time()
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
METHOD BtnGrabarFacturaGlobalClick_old( oSender ) CLASS TFormFacturasOG
  LOCAL oEmpresa,cSQLQuery,lNuevo,nFolioFactura,nIva,nLastFolio,nLen,aLastFolios,aFolios
  LOCAL cNombre,nPosCrlf,nCuantasVentas,nVenta,nTotFacturado,cTipoSoftware,nErrorCode
  LOCAL cFileVentas,cMES_ANIO ,cDirXML,cFilePropinas,aVentas,cFolios,nImporte,nSubTotal
  LOCAL cEntero,cDecimal,cImporte,cFormaPago,oSQLVentas,cFechaDeVenta,lAlerta,nRecnoMaster
  LOCAL cPeriocidad,cNumeroMes,oSQLFacturaGlobal,lNuevaFacturaGlobal,nPagesVentas,oSQLOtrosPagos

  IF !::oChkFacturarPorLote:lChecked .AND. !::oChkSinPropinas:lChecked
     IF ::oRM_Ventas:nIndex==0
        AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO DE LAS <NOTAS>")
        ::oRM_Ventas:SetFocus(.T.)
        RETURN .F.
     ENDIF
     IF ::oCbxFormaPagoGlobal:nIndex== 0 .OR. ::oCbxFormaPagoGlobal:Cargo=="00"
        AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO, BAJO SU CRITERIO..","Oregano Software, CFDI")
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
  IF ::oCbxFormaPagoGlobal:nIndex==0
     AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO DE LAS <NOTAS>")
     ::oCbxFormaPagoGlobal:SetFocus(.T.)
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
     AvisoGrande("EXISTE VENTAS CON SALDO POR FACTURAR EN <NEGATIVOS>, POR FAVOR"+CRLF+;
              "REVISE Y CORRIJA EN EL PROGRAMA AUXILAR DE VENTAS COBRADAS..","CFDI-Oregano" )
     RETURN .F.
  ENDIF
  IF ::oChkFacturarPorLote:lChecked .OR. ::oChkSinPropinas:lChecked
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
        AvisoGrande("NO ES NECESARIO HACER FACTURAS POR LOTES CUANDO SOLO TIENE UNA FORMA DE PAGO"+CRLF+;
                 "HAGALA DE MANERA INDIVIDUAL..","CFDI-Oregano" )
        RETURN .F.
     ENDIF

     IF ::oChkSinPropinas:lChecked
        ::oBrwPropinas:aArrayData:= {}
     ENDIF

     ::CrearFacturasPorLotes()

     ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
     ::oFolderPage3:lEnabled:= .F.
     ::oBrwNotasDeVenta:Zap()
     ::oBrwPropinas:Zap()

     ::aBrwVentasCredito:aArrayData:= {}
     ::aBrwVentasDebito:aArrayData:= {}
     ::aBrwVentasEfectivo:aArrayData:= {}
     ::aBrwTransfer:aArrayData:= {}
     ::oBrwPropinas:aArrayData:= {}

     ::oTabCtrl:nIndex:= 1
     ::oBtnEjecutar:Click()
     ::oTimerCount:Enable()
     ::oSQLHistorico:GoBottom()
     ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )

     oSender:lEnabled:= .T.
     RETURN .T.
  ENDIF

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
	   oSQLFacturaGlobal:estatus        := "P"
	   oSQLFacturaGlobal:vigente        := "S"
	   oSQLFacturaGlobal:send_email     := "N"
	   oSQLFacturaGlobal:tipo_comprobante:= "I"

	   oSQLFacturaGlobal:tipo_factura   := "Global"
	   oSQLFacturaGlobal:tipo_cfdi      := "Global"
	   oSQLFacturaGlobal:tipo_consumo   := "Global"
	   oSQLFacturaGlobal:factura_deldia := ""
	   oSQLFacturaGlobal:tipo_impuesto  := "002"
	   oSQLFacturaGlobal:metodo_pago    := "PUE"

      oSQLFacturaGlobal:regimen_receptor:= "616"
      oSQLFacturaGlobal:uso_cfdi        := "S01"

   ELSE
      oSQLFacturaGlobal:Edit()
   ENDIF
   cFormaPago:= ::oCbxFormaPagoGlobal:aItems[::oCbxFormaPagoGlobal:nIndex]
   cFormaPago:= SubStr( cFormaPago, 2,2 )

   cNumeroMes:= ::oCbxNumeroMes:aItems[::oCbxNumeroMes:nIndex]
   cNumeroMes:= Left( cNumeroMes,2)

   cPeriocidad:= ::oCbxPeriocidad:aItems[::oCbxPeriocidad:nIndex]
   cPeriocidad:= Left(cPeriocidad,2)

   oSQLFacturaGlobal:numero_mes:= cNumeroMes
   oSQLFacturaGlobal:periocidad:= cPeriocidad
   IF ValType( ::oED_NumeroAnio:Value ) == "N"
      oSQLFacturaGlobal:numero_anio:= ::oED_NumeroAnio:Value
   ELSE
      oSQLFacturaGlobal:numero_anio:= AllTrim(Str(::oED_NumeroAnio:Value))
   ENDIF

	oSQLFacturaGlobal:fecha_factura  := ::oED_FechaFacturaGlobal:Value
	oSQLFacturaGlobal:hora_factura   := ::oNE_TimeFacturaGlobal:cTime
	oSQLFacturaGlobal:fecha_venta    := ::oED_FechaNotasVenta:Value
	oSQLFacturaGlobal:fecha_pago     := ::oED_FechaNVFinal:Value
	oSQLFacturaGlobal:forma_pago     := cFormaPago
	oSQLFacturaGlobal:cuenta_pago    := ""
	oSQLFacturaGlobal:condiciones_pago:= "CONTADO"
	oSQLFacturaGlobal:sumatoria      := ::oNE_SubTotalGlobal:Value
	oSQLFacturaGlobal:iva_porciento  := 0.00 // 160000
	oSQLFacturaGlobal:iva            := ::oNE_IVAGlobal:Value
	oSQLFacturaGlobal:total          := ::oNE_TotalGlobal:Value
	oSQLFacturaGlobal:total_venta    := ::oNE_TotalGlobal:Value

	oSQLFacturaGlobal:id_cliente     := ::oSQLClientes:id_cliente
	oSQLFacturaGlobal:rfc_cliente    := "XAXX010101000"
   oSQLFacturaGlobal:nom_cliente    := "VENTAS AL PUBLICO EN GENERAL"
   oSQLFacturaGlobal:dom_cliente    := ::oSQLClientes:domicilio
   oSQLFacturaGlobal:num_int_cliente:= ""
   oSQLFacturaGlobal:num_ext_cliente:= ""
   oSQLFacturaGlobal:col_cliente    := ::oSQLClientes:colonia
   oSQLFacturaGlobal:loc_cliente    := ::oSQLClientes:localidad
   oSQLFacturaGlobal:mun_cliente    := ::oSQLClientes:municipio
   oSQLFacturaGlobal:edo_cliente    := ::oSQLClientes:estado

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
            AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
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
            AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
            :cLastError, "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      END WITH
   ENDIF
   IF ::oCbxDetalleFolios:nIndex==1
      ::oED_Concepto:Value:= "Venta"
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa   := AppData:cIDCompany
      ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
      ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
      ::oSQLDetalle:id_item      := "PUB-00"
      ::oSQLDetalle:nom_item     := "Venta"
      ::oSQLDetalle:descripcion_item:= AllTrim(::oED_DescripcionGlobal:Value)
      ::oSQLDetalle:unidad       := ""
      ::oSQLDetalle:unidad_sat   := "ACT"
      ::oSQLDetalle:clave_sat    := "01010101"
      IF ::oCbxIVAGlobal:nIndex==1
         ::oSQLDetalle:tipo_iva     := "Sin IVA"
         ::oSQLDetalle:cantidad     := 1
         ::oSQLDetalle:iva_porciento:= 0.00
         ::oSQLDetalle:precio_descto:= 0.00
         ::oSQLDetalle:precio       := ::oNE_TotalGlobal:Value
         ::oSQLDetalle:precio_iva   := 0
         ::oSQLDetalle:subtotal     := ::oNE_TotalGlobal:Value
         ::oSQLDetalle:subtotal_coniva:= 0
         ::oSQLDetalle:total        := ::oNE_TotalGlobal:Value
         ::oSQLDetalle:iva_importe  := 0.00
         ::oSQLDetalle:descuento    := 0.00
         ::oSQLDetalle:subtotal_descuentos:= 0.00
      ELSE
         ::oSQLDetalle:tipo_iva     := "IVA Incluido"
         ::oSQLDetalle:cantidad     := 1
         ::oSQLDetalle:iva_porciento:= 0.16
         ::oSQLDetalle:precio       := ::oNE_TotalGlobal:Value
         ::oSQLDetalle:precio_iva   := ::oNE_SubTotalGlobal:Value
         ::oSQLDetalle:subtotal     := ::oNE_TotalGlobal:Value
         ::oSQLDetalle:subtotal_coniva:= ::oNE_SubTotalGlobal:Value
         ::oSQLDetalle:total        := ::oNE_TotalGlobal:Value
         ::oSQLDetalle:iva_importe  := ::oNE_IvaGlobal:Value

         ::oSQLDetalle:descuento    := 0.00
         ::oSQLDetalle:precio_descto:= 0.00
         ::oSQLDetalle:subtotal_descuentos:= 0.00
      ENDIF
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
            ::oSQLDetalle:id_empresa   := AppData:cIDCompany
            ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
            ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
            ::oSQLDetalle:id_item      := aVentas[1]+"-"+AllTrim(Str(aVentas[2]))
            ::oSQLDetalle:nom_item     := "Venta"
            ::oSQLDetalle:descripcion_item:= ""
            ::oSQLDetalle:unidad       := ""
            ::oSQLDetalle:unidad_sat   := "ACT"
            ::oSQLDetalle:clave_sat    := "01010101"
            ::oSQLDetalle:tipo_iva     := "IVA Incluido"
            ::oSQLDetalle:cantidad     := 1
            ::oSQLDetalle:iva_porciento:= 0.00
            ::oSQLDetalle:precio_descto:= 0.00
            ::oSQLDetalle:precio       := aVentas[4]
            ::oSQLDetalle:precio_iva   := nSubTotal
            ::oSQLDetalle:subtotal     := aVentas[4]
            ::oSQLDetalle:subtotal_coniva:= nSubTotal
            ::oSQLDetalle:iva_importe  := nIva
            ::oSQLDetalle:descuento    := 0.00
            ::oSQLDetalle:subtotal_descuentos:= 0.00
            ::oSQLDetalle:total        := nImporte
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
            ::oSQLDetalle:id_empresa   := AppData:cIDCompany
            ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
            ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
            ::oSQLDetalle:id_item      := aVentas[1]+"-"+AllTrim(Str(aVentas[2]))
            ::oSQLDetalle:nom_item     := "Venta"
            ::oSQLDetalle:descripcion_item:= ""
            ::oSQLDetalle:unidad       := ""
            ::oSQLDetalle:unidad_sat   := "ACT"
            ::oSQLDetalle:clave_sat    := "01010101"
            ::oSQLDetalle:tipo_iva     := "IVA Incluido"
            ::oSQLDetalle:cantidad     := 1
            ::oSQLDetalle:iva_porciento:= 0.00
            ::oSQLDetalle:precio_descto:= 0.00
            ::oSQLDetalle:precio       := aVentas[8]
            ::oSQLDetalle:precio_iva   := nSubTotal
            ::oSQLDetalle:subtotal     := aVentas[8]
            ::oSQLDetalle:subtotal_coniva:= nSubTotal
            ::oSQLDetalle:total        := nImporte
            ::oSQLDetalle:iva_importe  := nIva
            ::oSQLDetalle:descuento    := 0.00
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
            AvisoGrande( "Ha ocurrido un Error en el Servidor..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            ::oTimerCount:Enable()
            ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
            ::oFolderPage3:lEnabled:= .F.
            ::oTabCtrl:nIndex:= 1
            ::oBrwNotasDeVenta:Zap()
            ::oBrwPropinas:Zap()
            oSender:lEnabled:= .T.
            ::oBrwFacturasMod:SetFocus(.T.)
            RETURN .T.
      END SEQUENCE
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
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarFacturaGlobalClick( oSender ) CLASS TFormFacturasOG
  LOCAL oEmpresa, cSQLQuery, lNuevo, nFolioFactura, nIva, nLastFolio, nLen, aLastFolios, aFolios
  LOCAL cNombre, nPosCrlf, nCuantasVentas, nVenta, nTotFacturado, cTipoSoftware, nErrorCode
  LOCAL cFileVentas, cMES_ANIO, cDirXML, cFilePropinas, aVentas, cFolios, nImporte, nSubTotal
  LOCAL cEntero, cDecimal, cImporte, cFormaPago, oSQLVentas, cFechaDeVenta, lAlerta, nRecnoMaster
  LOCAL cPeriocidad, cNumeroMes, oSQLFacturaGlobal, lNuevaFacturaGlobal, nPagesVentas, oSQLOtrosPagos
  LOCAL nIdx

  // 1. Validaciones Iniciales de Interfaz
  IF !::oChkFacturarPorLote:lChecked .AND. !::oChkSinPropinas:lChecked
     IF ::oRM_Ventas:nIndex == 0
        AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO DE LAS <NOTAS>")
        ::oRM_Ventas:SetFocus(.T.)
        RETURN .F.
     ENDIF
     IF ::oCbxFormaPagoGlobal:nIndex == 0 .OR. ::oCbxFormaPagoGlobal:Cargo == "00"
        AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO, BAJO SU CRITERIO..","Oregano Software, CFDI")
        ::oCbxFormaPagoGlobal:SetFocus(.T.)
        RETURN .F.
     ENDIF
     IF ::oCbxPeriocidad:nIndex == 0
        MsgBoxOG( "Periocidad CFDI", "Es necesario que elija una <PERIOCIDAD> para la factura global..")
        ::oCbxPeriocidad:SetFocus(.T.)
        RETURN .F.
     ENDIF
  ENDIF

  IF ::oCbxFormaPagoGlobal:nIndex == 0
     AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO DE LAS <NOTAS>")
     ::oCbxFormaPagoGlobal:SetFocus(.T.)
     RETURN .F.
  ENDIF

  // 2. Carga optimizada de Cliente Genérico
  WITH OBJECT ::oSQLClientes
     :Close()
     :oDataSource := AppData:oMySQLMain
     :cSelect     := "SELECT id_cliente, domicilio, colonia, localidad, municipio, estado, cod_postal FROM cat_clientes WHERE nif='XAXX010101000' LIMIT 1"
     :lOpen       := .T.
  END WITH
  ::oSQLClientes:GoTop()

  lNuevo              := .F.
  lAlerta             := .F.
  oSender:lEnabled    := .F.
  lNuevaFacturaGlobal := .F.
  nSubTotal           := 0

  // 3. Evaluar e Inicializar Alerta de Saldos Negativos
  FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
     DO CASE
        CASE ::oRM_Ventas:nIndex == 1
             nSubTotal := aVentas[8]
        CASE ::oRM_Ventas:nIndex == 2 .OR. ::oRM_Ventas:nIndex== 3 .OR. ::oRM_Ventas:nIndex == 4
             IF aVentas[8] == 0 ; nSubTotal := aVentas[5] ; ENDIF
        CASE ::oRM_Ventas:nIndex == 6
             IF aVentas[8] == 0 ; nSubTotal := aVentas[4] + aVentas[5] ; ENDIF
     ENDCASE
     IF nSubTotal < 0
        lAlerta := .T.
        EXIT // Si ya encontramos uno, no es necesario seguir recorriendo el resto
     ENDIF
  NEXT

  IF lAlerta
     AvisoGrande("EXISTE VENTAS CON SALDO POR FACTURAR EN <NEGATIVOS>, POR FAVOR"+CRLF+;
              "REVISE Y CORRIJA EN EL PROGRAMA AUXILAR DE VENTAS COBRADAS..","CFDI-Oregano" )
     oSender:lEnabled := .T.
     RETURN .F.
  ENDIF

  // 4. Procesamiento por Lotes (Optimización de flujos de salida rápida)
  IF ::oChkFacturarPorLote:lChecked .OR. ::oChkSinPropinas:lChecked
     nPagesVentas := 0
     IF !Empty(::aSales)    ; ++nPagesVentas ; ENDIF
     IF !Empty(::aCredito)  ; ++nPagesVentas ; ENDIF
     IF !Empty(::aDebito)   ; ++nPagesVentas ; ENDIF
     IF !Empty(::aCash)     ; ++nPagesVentas ; ENDIF
     IF !Empty(::aTransfer) ; ++nPagesVentas ; ENDIF

     IF nPagesVentas <= 1
        AvisoGrande("NO ES NECESARIO HACER FACTURAS POR LOTES CUANDO SOLO TIENE UNA FORMA DE PAGO"+CRLF+;
                 "HAGALA DE MANERA INDIVIDUAL..","CFDI-Oregano" )
        oSender:lEnabled := .T.
        RETURN .F.
     ENDIF

     IF ::oChkSinPropinas:lChecked
        ::oBrwPropinas:aArrayData := {}
     ENDIF

     ::CrearFacturasPorLotes()

     // Limpieza y reseteo de controles de interfaz por Lote
     ::oED_FechaNotasVenta:Value := CToD("  /  /    ")
     ::oFolderPage3:lEnabled     := .F.
     ::oBrwNotasDeVenta:Zap()
     ::oBrwPropinas:Zap()
     ::aBrwVentasCredito:aArrayData  := {}
     ::aBrwVentasDebito:aArrayData   := {}
     ::aBrwVentasEfectivo:aArrayData := {}
     ::aBrwTransfer:aArrayData       := {}
     ::oBrwPropinas:aArrayData       := {}

     ::oTabCtrl:nIndex := 1
     ::oBtnEjecutar:Click()
     ::oTimerCount:Enable()
     ::oSQLHistorico:GoBottom()
     ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )
     oSender:lEnabled := .T.
     RETURN .T.
  ENDIF

  // 5. Determinar origen de Consulta para el Registro Histórico
  IF ::oNE_FolioFacturaGlobal:Cargo != NIL .AND. ::oNE_FolioFacturaGlobal:Cargo == "Add"
     cSQLQuery           := "SELECT * FROM facturas_historico WHERE 1=0"
     lNuevaFacturaGlobal := .T.
  ELSEIF ::oNE_FolioFacturaGlobal:Cargo != NIL
     cSQLQuery           := "SELECT * FROM facturas_historico WHERE id_empresa='" + ::oSQLHistorico:id_empresa + ;
                            "' AND folio_factura='" + ::oSQLHistorico:folio_factura + ;
                            "' AND fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
  ELSE
     cSQLQuery           := "SELECT * FROM facturas_historico WHERE 1=0"
     lNuevaFacturaGlobal := .T.
  ENDIF

  oSQLFacturaGlobal                  := AppData:oMySQLMain:Query( cSQLQuery )
  oSQLFacturaGlobal:nCursorLocation  := adUseClient
  oSQLFacturaGlobal:nCursorType      := adOpenDynamic
  oSQLFacturaGlobal:nLockType        := adLockOptimistic
  oSQLFacturaGlobal:Open()

  // 6. INICIO DE TRANSACCIÓN GLOBAL (Asegura consistencia de base de datos)
  AppData:oMySQLMain:BeginTrans()

  BEGIN SEQUENCE

     IF lNuevaFacturaGlobal
        lNuevo        := .T.
        ::oSQLEmpresas:Refresh()
        nFolioFactura:= OG_SiguienteFolio( ::oSQLEmpresas:fol_facturas, ::oSQLEmpresas:serie_factura )
        ::oSQLEmpresas:Edit()
        ::oSQLEmpresas:fol_facturas := nFolioFactura
        ::oSQLEmpresas:Update()

        oSQLFacturaGlobal:AddNew()
        oSQLFacturaGlobal:id_empresa        := AppData:cIDCompany
        oSQLFacturaGlobal:serie             := IF( !Empty(::oSQLEmpresas:SERIE_FACTURA), ::oSQLEmpresas:SERIE_FACTURA, "" )
        oSQLFacturaGlobal:folio_factura     := IF( !Empty(::oSQLEmpresas:serie_factura), AllTrim(::oSQLEmpresas:serie_factura), "" ) + StrZero(nFolioFactura, 8)
        oSQLFacturaGlobal:estatus           := "P"
        oSQLFacturaGlobal:vigente           := "S"
        oSQLFacturaGlobal:send_email        := "N"
        oSQLFacturaGlobal:tipo_comprobante  := "I"
        oSQLFacturaGlobal:tipo_factura      := "Global"
        oSQLFacturaGlobal:tipo_cfdi         := "Global"
        oSQLFacturaGlobal:tipo_consumo      := "Global"
        oSQLFacturaGlobal:factura_deldia    := ""
        oSQLFacturaGlobal:tipo_impuesto     := "002"
        oSQLFacturaGlobal:metodo_pago       := "PUE"
        oSQLFacturaGlobal:regimen_receptor  := "616"
        oSQLFacturaGlobal:uso_cfdi          := "S01"
     ELSE
        oSQLFacturaGlobal:Edit()
     ENDIF

     // Formateo de datos provenientes de Combos
     cFormaPago  := SubStr( ::oCbxFormaPagoGlobal:aItems[::oCbxFormaPagoGlobal:nIndex], 2, 2 )
     cNumeroMes  := Left( ::oCbxNumeroMes:aItems[::oCbxNumeroMes:nIndex], 2 )
     cPeriocidad := Left( ::oCbxPeriocidad:aItems[::oCbxPeriocidad:nIndex], 2 )

     oSQLFacturaGlobal:numero_mes     := cNumeroMes
     oSQLFacturaGlobal:periocidad     := cPeriocidad
     oSQLFacturaGlobal:numero_anio    := IF( ValType( ::oED_NumeroAnio:Value ) == "N", ::oED_NumeroAnio:Value, AllTrim(Str(::oED_NumeroAnio:Value)) )
     oSQLFacturaGlobal:fecha_factura  := ::oED_FechaFacturaGlobal:Value
     oSQLFacturaGlobal:hora_factura   := ::oNE_TimeFacturaGlobal:cTime
     oSQLFacturaGlobal:fecha_venta    := ::oED_FechaNotasVenta:Value
     oSQLFacturaGlobal:fecha_pago     := ::oED_FechaNVFinal:Value
     oSQLFacturaGlobal:forma_pago     := cFormaPago
     oSQLFacturaGlobal:cuenta_pago    := ""
     oSQLFacturaGlobal:condiciones_pago := "CONTADO"
     oSQLFacturaGlobal:sumatoria      := ::oNE_SubTotalGlobal:Value
     oSQLFacturaGlobal:iva_porciento  := 0.00
     oSQLFacturaGlobal:iva            := ::oNE_IVAGlobal:Value
     oSQLFacturaGlobal:total          := ::oNE_TotalGlobal:Value
     oSQLFacturaGlobal:total_venta    := ::oNE_TotalGlobal:Value
     oSQLFacturaGlobal:id_cliente     := ::oSQLClientes:id_cliente
     oSQLFacturaGlobal:rfc_cliente    := "XAXX010101000"
     oSQLFacturaGlobal:nom_cliente    := "VENTAS AL PUBLICO EN GENERAL"
     oSQLFacturaGlobal:dom_cliente    := ::oSQLClientes:domicilio
     oSQLFacturaGlobal:num_int_cliente:= ""
     oSQLFacturaGlobal:num_ext_cliente:= ""
     oSQLFacturaGlobal:col_cliente    := ::oSQLClientes:colonia
     oSQLFacturaGlobal:loc_cliente    := ::oSQLClientes:localidad
     oSQLFacturaGlobal:mun_cliente    := ::oSQLClientes:municipio
     oSQLFacturaGlobal:edo_cliente    := ::oSQLClientes:estado

     IF ::oBtnJalarKileado:Cargo == "Importadas" .AND. oSQLFacturaGlobal:FieldExist("factura_kilos")
        oSQLFacturaGlobal:factura_kilos := "S"
     ENDIF

     oSQLFacturaGlobal:codpos_cliente := IF( !Empty(::oSQLClientes:cod_postal) .AND. ::oSQLClientes:cod_postal != '0', ::oSQLClientes:cod_postal, ::oSQLEmpresas:codpos )
     oSQLFacturaGlobal:notas          := IF( ::oCbxDetalleFolios:nIndex == 1, ::oED_Concepto:Value, ::oED_DescripcionGlobal:Value )

     IF !Empty(::oED_FechaNVFinal:Value)
        oSQLFacturaGlobal:fecha_pago := ::oED_FechaNVFinal:Value
     ENDIF

     oSQLFacturaGlobal:Update()

     dFecha_Global  := oSQLFacturaGlobal:fecha_factura
     xFolio_Global  := oSQLFacturaGlobal:folio_factura
     cEmpresa_Global:= AppData:cIDCompany

     ::oSQLHistorico:Refresh()

     // 7. Preparación y Apertura del dataset de Detalle
     WITH OBJECT ::oSQLDetalle
        :oDataSource := AppData:oMySQLMain
        IF lNuevaFacturaGlobal
           :cSelect := "SELECT * FROM facturas_detalle WHERE 1=0"
        ELSE
           :cSelect := "SELECT * FROM facturas_detalle WHERE id_empresa='" + ::oSQLHistorico:id_empresa + ;
                       "' AND folio_factura='" + ::oSQLHistorico:folio_factura + ;
                       "' AND fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
        ENDIF
        :Close()
        :lOpen := .T.
     END WITH

     // 8. Grabación del Detalle de Factura
     IF ::oCbxDetalleFolios:nIndex == 1
        ::oED_Concepto:Value := "Venta"
        ::oSQLDetalle:AddNew()
        ::oSQLDetalle:id_empresa      := AppData:cIDCompany
        ::oSQLDetalle:folio_factura   := oSQLFacturaGlobal:folio_factura
        ::oSQLDetalle:fecha_factura   := ::oED_FechaFacturaGlobal:Value
        ::oSQLDetalle:id_item         := "PUB-00"
        ::oSQLDetalle:nom_item        := "Venta"
        ::oSQLDetalle:descripcion_item:= AllTrim(::oED_DescripcionGlobal:Value)
        ::oSQLDetalle:unidad          := ""
        ::oSQLDetalle:unidad_sat      := "ACT"
        ::oSQLDetalle:clave_sat       := "01010101"

        IF ::oCbxIVAGlobal:nIndex == 1
           ::oSQLDetalle:tipo_iva       := "Sin IVA"
           ::oSQLDetalle:cantidad       := 1
           ::oSQLDetalle:iva_porciento  := 0.00
           ::oSQLDetalle:precio_descto  := 0.00
           ::oSQLDetalle:precio         := ::oNE_TotalGlobal:Value
           ::oSQLDetalle:precio_iva     := 0
           ::oSQLDetalle:subtotal       := ::oNE_TotalGlobal:Value
           ::oSQLDetalle:subtotal_coniva:= 0
           ::oSQLDetalle:total          := ::oNE_TotalGlobal:Value
           ::oSQLDetalle:iva_importe    := 0.00
        ELSE
           ::oSQLDetalle:tipo_iva       := "IVA Incluido"
           ::oSQLDetalle:cantidad       := 1
           ::oSQLDetalle:iva_porciento  := 0.16
           ::oSQLDetalle:precio         := ::oNE_TotalGlobal:Value
           ::oSQLDetalle:precio_iva     := ::oNE_SubTotalGlobal:Value
           ::oSQLDetalle:subtotal       := ::oNE_TotalGlobal:Value
           ::oSQLDetalle:subtotal_coniva:= ::oNE_SubTotalGlobal:Value
           ::oSQLDetalle:total          := ::oNE_TotalGlobal:Value
           ::oSQLDetalle:iva_importe    := ::oNE_IvaGlobal:Value
        ENDIF
        ::oSQLDetalle:descuento           := 0.00
        ::oSQLDetalle:precio_descto       := 0.00
        ::oSQLDetalle:subtotal_descuentos := 0.00
        ::oSQLDetalle:Update()
     ELSE
        IF ::oRM_Ventas:nIndex == 5
           // Recorrido de Propinas (Corregido NEXT sintáctico)
           FOR EACH aVentas IN ::oBrwPropinas:aArrayData
              IF ::oCbxIVAGlobal:nIndex == 2
                 nSubTotal := Round( aVentas[4] / 1.16, 2 )
                 nIva      := aVentas[4] - nSubTotal
              ELSE
                 nSubTotal := aVentas[4]
                 nIva      := 0.00
              ENDIF
              ::oSQLDetalle:AddNew()
              ::oSQLDetalle:id_empresa      := AppData:cIDCompany
              ::oSQLDetalle:folio_factura   := oSQLFacturaGlobal:folio_factura
              ::oSQLDetalle:fecha_factura   := ::oED_FechaFacturaGlobal:Value
              ::oSQLDetalle:id_item         := aVentas[1] + "-" + AllTrim(Str(aVentas[2]))
              ::oSQLDetalle:nom_item        := "Venta"
              ::oSQLDetalle:descripcion_item:= ""
              ::oSQLDetalle:unidad          := ""
              ::oSQLDetalle:unidad_sat      := "ACT"
              ::oSQLDetalle:clave_sat       := "01010101"
              ::oSQLDetalle:tipo_iva        := "IVA Incluido"
              ::oSQLDetalle:cantidad        := 1
              ::oSQLDetalle:iva_porciento   := 0.00
              ::oSQLDetalle:precio_descto   := 0.00
              ::oSQLDetalle:precio          := aVentas[4]
              ::oSQLDetalle:precio_iva      := nSubTotal
              ::oSQLDetalle:subtotal        := aVentas[4]
              ::oSQLDetalle:subtotal_coniva := nSubTotal
              ::oSQLDetalle:iva_importe     := nIva
              ::oSQLDetalle:descuento       := 0.00
              ::oSQLDetalle:subtotal_descuentos:= 0.00
              ::oSQLDetalle:total           := aVentas[4]
              ::oSQLDetalle:Update()
           NEXT
        ELSE
           // Carga de configuración del Software para evitar evaluar en bucles
           cSQLQuery     := "SELECT tipo_factura FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
           cTipoSoftware := AppData:oMySQLMain:QueryValue( cSQLQuery )

           FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
              DO CASE
                 CASE ::oRM_Ventas:nIndex == 1
                      aVentas[8] := aVentas[9]
                 CASE ::oRM_Ventas:nIndex== 2 .OR. ::oRM_Ventas:nIndex==3 .OR. ::oRM_Ventas:nIndex==4
                      IF aVentas[8] == 0 .OR. aVentas[9] > 0
                         aVentas[8] := aVentas[9]
                      ENDIF
                 CASE ::oRM_Ventas:nIndex == 6
                      aVentas[8] := IF( aVentas[8] == 0, aVentas[4] + aVentas[5], IF( aVentas[9] > 0, aVentas[9], aVentas[8] ) )
                 CASE ::oRM_Ventas:nIndex == 7
                      IF aVentas[8] == 0 .OR. aVentas[9] > 0
                         aVentas[8] := aVentas[9]
                      ENDIF
              ENDCASE

              IF ::oCbxIVAGlobal:nIndex == 2
                 nSubTotal := Round( aVentas[8] / 1.16, 2 )
                 nIva      := aVentas[8] - nSubTotal
              ELSE
                 nSubTotal := aVentas[8]
                 nIva      := 0.00
              ENDIF

              ::oSQLDetalle:AddNew()
              ::oSQLDetalle:id_empresa      := AppData:cIDCompany
              ::oSQLDetalle:folio_factura   := oSQLFacturaGlobal:folio_factura
              ::oSQLDetalle:fecha_factura   := ::oED_FechaFacturaGlobal:Value
              ::oSQLDetalle:id_item         := aVentas[1] + "-" + AllTrim(Str(aVentas[2]))
              ::oSQLDetalle:nom_item        := "Venta"
              ::oSQLDetalle:descripcion_item:= ""
              ::oSQLDetalle:unidad          := ""
              ::oSQLDetalle:unidad_sat      := "ACT"
              ::oSQLDetalle:clave_sat       := "01010101"
              ::oSQLDetalle:tipo_iva        := "IVA Incluido"
              ::oSQLDetalle:cantidad        := 1
              ::oSQLDetalle:iva_porciento   := 0.00
              ::oSQLDetalle:precio_descto   := 0.00
              ::oSQLDetalle:precio          := aVentas[8]
              ::oSQLDetalle:precio_iva      := nSubTotal
              ::oSQLDetalle:subtotal        := aVentas[8]
              ::oSQLDetalle:subtotal_coniva := nSubTotal
              ::oSQLDetalle:total           := aVentas[8]
              ::oSQLDetalle:iva_importe     := nIva
              ::oSQLDetalle:descuento       := 0.00
              ::oSQLDetalle:subtotal_descuentos:= 0.00
              ::oSQLDetalle:Update()

              cFechaDeVenta := DToS(CToD(aVentas[1]))

              // MODIFICACIÓN DE RENDIMIENTO: Operación directa SQL sin crear objetos ADO pesados iterativamente
              IF cTipoSoftware == "OT"
                 cSQLQuery := "UPDATE mesas_historico SET folio_factura='" + oSQLFacturaGlobal:folio_factura + "', tipo_factura='Global', " +;
                              "tot_facturado = IF(tot_facturado < tot_venta, tot_facturado + " + AllTrim(Str(aVentas[8])) + ", " + AllTrim(Str(aVentas[8])) + ") " +;
                              "WHERE folio_venta='" + AllTrim(Str(aVentas[2])) + "' AND fecha_venta='" + cFechaDeVenta + "'"
                 AppData:oDSOreGTouch:Execute( cSQLQuery )

                 cSQLQuery := "UPDATE mesas_formas_pago SET tot_facturado = " +;
                              "CASE WHEN tot_efectivo > 0 THEN tot_efectivo WHEN tot_tarjetas > 0 THEN tot_tarjetas WHEN tot_transfer > 0 THEN tot_transfer ELSE tot_facturado END " +;
                              "WHERE folio_venta='" + AllTrim(Str(aVentas[2])) + "' AND fecha_venta='" + cFechaDeVenta + "'"
                 AppData:oDSOreGTouch:Execute( cSQLQuery )
              ENDIF
           NEXT
        ENDIF
     ENDIF

     // 9. Persistencia de Arreglos locales a Archivo Fisico (.VTA y .PRO)
     nCuantasVentas := Len( ::oBrwNotasDeVenta:aArrayData )
     nErrorCode     := 0
     cMES_ANIO      := Upper( CMonth( dFecha_Global ) ) + "_" + StrZero( Year( dFecha_Global ), 4 )
     cDirXML        := IF( ::oSQLEmpresas:path_filexml != NIL .AND. HB_DirExists( AllTrim(::oSQLEmpresas:path_filexml) ), AllTrim(::oSQLEmpresas:path_filexml), SetGetDirXML( cMES_ANIO ) )

     cFileVentas    := cDirXML + "\" + AllTrim( ::oSQLEmpresas:NIF ) + AllTrim( oSQLFacturaGlobal:FOLIO_FACTURA ) + ".VTA"
     cFilePropinas  := cDirXML + "\" + AllTrim( ::oSQLEmpresas:NIF ) + AllTrim( oSQLFacturaGlobal:FOLIO_FACTURA ) + ".PRO"

     ft_SaveArr( ::oBrwNotasDeVenta:aArrayData, cFileVentas, @nErrorCode )
     ft_SaveArr( ::oBrwPropinas:aArrayData, cFilePropinas, @nErrorCode )

     // Confirmar cambios si todo el lote se grabó exitosamente
     AppData:oMySQLMain:CommitTrans()

  RECOVER
     // Si ocurre cualquier error, deshacer todas las inserciones y updates
     AppData:oMySQLMain:RollBackTrans()
     AvisoGrande( "Ha ocurrido un Error Crítico en el Servidor de Datos. Los cambios han sido revertidos.", "Error de Conexión/Datos" )
  END SEQUENCE

  WITH OBJECT ::oSQLDetalle
     :Close()
     :cSelect := "SELECT * FROM facturas_detalle WHERE id_empresa='" + AppData:cIDCompany +;
                 "' AND folio_factura='" + xFolio_Global + "' AND fecha_factura='" + DToS(dFecha_Global) + "'"
     :lOpen   := .T.
  END WITH

  ::CalculaTotalGlobal(.T.)

  ::oSQLDetalle:Close()

  // 10. Bloque de Finalización y Refresco de UI
  IF oSQLFacturaGlobal != NIL
     oSQLFacturaGlobal:Close()
     oSQLFacturaGlobal := NIL
  ENDIF

  oSender:lEnabled            := .T.
  ::oED_FechaNotasVenta:Value := CToD("  /  /    ")
  ::oFolderPage3:lEnabled     := .F.
  ::oBrwNotasDeVenta:Zap()
  ::oBrwPropinas:Zap()
  ::oTabCtrl:nIndex           := 1

  IF lNuevaFacturaGlobal
     ::oBtnEjecutar:Click()
     ::oTimerCount:Enable()
     ::oSQLHistorico:GoBottom()
  ELSE
     ::oTimerCount:Enable()
     ::oSQLHistorico:RefreshCurrent()
  ENDIF
  ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )

RETURN Nil

  // ec9119534f    modem primavera
//------------------------------------------------------------------------------
METHOD CalculaTotalGlobal( lGrabarTotales) CLASS TFormFacturasOG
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
                  "id_empresa='"+AppData:cIDCompany+"'"
      AppData:oMySQLMain:Execute( cSQLQuery )
   ENDIF
   ::oSQLDetalle:GoTo( nRecNo )
   ::oSQLHistorico:RefreshCurrent()

RETURN NIL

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
METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasOG
  LOCAL aTotales,aVentas

  IF nKey== VK_DELETE
     aTotales:= {0,0}
     IF PreguntaGrande( "ESTÁ SEGURO DE ELIMINAR LA VENTA?", "Borrar Venta CFDI 4.0" )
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
            // ::oBrwNotasDeVenta:aCols[2]:cFooter := "Totales-:"
            // ::oBrwNotasDeVenta:aCols[4]:cFooter := Transform( aTotales[1],"999,999.99")
            // ::oBrwNotasDeVenta:aCols[5]:cFooter := Transform( aTotales[2],"999,999.99")
            ::oNE_TotalGlobal:Value:= ::oNE_TotalGlobal:Value + aVentas[8]
            ::oNE_SubTotalGlobal:Value:= ::oNE_SubTotalGlobal:Value + aVentas[8]
        NEXT
        Wait_Off()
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

   IF ::oBrwFacturasMod:oDataSet:RecCount() > 0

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
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio,cRegimenReceptor
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,oSQLClientes
  LOCAL cTotalLetras,cDirXML,cFileQR,cCadenaQR,cMES_ANIO,cXML,nPos1,nPos2,cNoCertificado,cFileBMP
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
         cDirXML:= SetGetDirXML( cMES_ANIO )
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

  cNoCertificado:= ::oSQLHistorico:certificado_cfdi
  IF cNoCertificado==NIL
     cNoCertificado:= ""
  ENDIF

  cFechaTimbrado:= ::oSQLHistorico:fecha_timbrado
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

  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  cFileBMP:= AllTrim(STRTRAN( cFileBMP, "/", "\" ))

  IF Hb_FileExists( cFileBMP )
     hImgLogo:= cFileBMP
  ELSE
     hImgLogo:= Application:cDirectory + 'Bitmaps\logo.jpg'
  ENDIF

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
METHOD PrinterCFDI_Carta( lAbrirPDF ) CLASS TFormFacturasOG
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,cFormaPago
  LOCAL cTotalLetras,cCadenaQR,cMes_Anio,cXML,nPos1,nPos2,cNoCertificado,cFileBMP,nError
  LOCAL cLugarExpedicion,cDomiCliente,oSQLClientes,cNombreSuc,cRazonSuc,cFechaTimbrado
  LOCAL cFechaEmision,cDirPDF,cFilePDF,cDirXML,cFileQR,cFileXML,cRegimenReceptor

  IF lAbrirPDF == NIL
     lAbrirPDF:= .T.
  ENDIF

  cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  oSQLEmpresas:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLEmpresas:nCursorLocation:= adUseClient
  oSQLEmpresas:nCursorType:= adOpenDynamic
  oSQLEmpresas:nLockType:= adLockOptimistic
  oSQLEmpresas:Open()
  oSQLEmpresas:GoTop()

  cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

  cDirXML:= SetGetDirXML( cMes_Anio )
  cDirPDF:= SetGetDirPDF( cMes_Anio )

  cFilePDF:= cDirPDF + "\" + AllTrim(::oSQLEmpresas:nif) + AllTrim(::oSQLHistorico:folio_factura) + ".PDF"
  cFileQR := cDirXML + "\" + AllTrim(::oSQLEmpresas:nif) + AllTrim(::oSQLHistorico:folio_factura) + ".BMP"
  IF HB_FileExists(cFilePDF)
     FErase( cFilePDF )
  ENDIF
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

  IF ::oSQLHistorico:uso_cfdi!= NIL .AND. !Empty(::oSQLHistorico:uso_cfdi)
     cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
                 "id_usocfdi='" + ::oSQLHistorico:uso_cfdi + "'"
     oSQLUsoCFDI:= AppData:oMySQLMain:Query( cSQLQuery )
     oSQLUsoCFDI:nCursorLocation:= adUseClient
     oSQLUsoCFDI:nCursorType:= adOpenDynamic
     oSQLUsoCFDI:nLockType:= adLockOptimistic
     oSQLUsoCFDI:OPen()
     cUsoCFDI:= oSQLUsoCFDI:id_usocfdi+" "+oSQLUsoCFDI:nombre_usocfdi
  ENDIF
  IF cUsoCFDI=NIL
     cUsoCFDI:= ""
  ENDIF
  IF ::oSQLHistorico:forma_pago!= NIL .AND. !Empty(::oSQLHistorico:forma_pago)
     cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago WHERE "+;
                 "id_formaspago='" + ::oSQLHistorico:forma_pago + "'"
     oSQLMetodo:= AppData:oMySQLMain:Query( cSQLQuery )
     oSQLMetodo:nCursorLocation:= adUseClient
     oSQLMetodo:nCursorType:= adOpenDynamic
     oSQLMetodo:nLockType:= adLockOptimistic
     oSQLMetodo:OPen()
     cMetodoPago:= oSQLMetodo:id_formaspago+" "+oSQLMetodo:nombre_pago
  ENDIF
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

  cFechaEmision:= DToS(::oSQLHistorico:fecha_factura)+"  "+::oSQLHistorico:hora_factura

  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  cFileBMP:= AllTrim(STRTRAN( cFileBMP, "/", "\" ))

  IF Hb_FileExists( cFileBMP )
     hImgLogo:= cFileBMP
  ELSE
     hImgLogo:= Application:cDirectory + 'Bitmaps\logo.jpg'
  ENDIF

  oFR := frReportManager():New()

  SetXailerDS( oFR, "empresas", oSQLEmpresas )
  SetXailerDS( oFR, "facturas", ::oSQLHistorico )
  SetXailerDS( oFR, "detalle", ::oSQLDetalleMain )

  oFR:SetTitle( "CFDI Carta" )

  oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-isr.fr3" )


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
  oFR:AddVariable( "CARTA", "cNombreSuc",     ("'"+cNombreSuc+"'") )
  oFR:AddVariable( "CARTA", "cRazonSuc",      ("'"+cRazonSuc+"'") )
  oFR:AddVariable( "CARTA", "cRegimenFiscal", ("'"+cRegimenFiscal+"'") )
  oFR:AddVariable( "CARTA", "cRegimenReceptor",  ("'"+cRegimenReceptor+"'") )
  oFR:AddVariable( "CARTA", "cUsoCfdi",       ("'"+cUsoCFDI+"'") )
  oFR:AddVariable( "CARTA", "cFechaTimbrado", ("'"+cFechaTimbrado+"'") )
  oFR:AddVariable( "CARTA", "cMetodoDePago",  ("'"+cMetodoPago+"'") )
  oFR:AddVariable( "CARTA", "cFormaDePago",   ("'"+cFormaPago+"'") )
  oFR:AddVariable( "CARTA", "cTotal",         ("'"+cTotalLetras+"'") )
  oFR:AddVariable( "CARTA", "hImgLogo",       ("'"+hImgLogo+"'") )
  oFR:AddVariable( "CARTA", "hQRCode",        ("'"+cFileQR+"'") )
  oFR:AddVariable( "CARTA", "cNoCertificado", ("'"+cNoCertificado+"'") )
  oFR:AddVariable( "CARTA", "cLugarExpedicion",("'"+cLugarExpedicion+"'") )
  oFR:AddVariable( "CARTA", "cFechaDeEmision",("'"+cFechaEmision+"'") )

  oFR:PreviewOptions:SetAllowEdit(.F.)
  oFR:printOptions:SetShowDialog(.f.)
  oFR:SetProperty("PDFExport", "ShowDialog", .F.)
  oFR:SetProperty("PDFExport", "Compressed", .T.)
  oFR:SetProperty("PDFExport", "EmbeddedFonts", .T.)
  oFR:SetProperty("PDFExport", "OpenAfterExport", .F.)
  oFR:SetProperty("PDFExport", "PrintOptimized", .T.)
  oFR:SetProperty("PDFExport", "ShowProgress", .T.)
  oFR:SetProperty("PDFExport", "Background", .T.)
  oFR:SetProperty("PDFExport", "Title", "Oregano-Soft, CFDI 4.0")
  oFR:SetProperty("PDFExport", "Subject", "Factura: "+::oSQLHistorico:folio_factura )
  oFR:SetProperty("PDFExport", "Author", "Gabriel Ornelas")
  oFR:SetProperty("PDFExport", "Creator", "Oregano-Soft, CFDI 4.0")
  oFR:SetProperty("PDFExport", "DefaultPath", cDirPDF )
  oFR:SetProperty("PDFExport", "OverWritePrompt", .F.)
  oFR:SetProperty("PDFExport", "FileName", cFilePDF )
  oFR:PrepareReport()
  oFR:DoExport("PDFExport")
  // oFrPrn:end()

  // oFR:PreviewOptions:SetButtons(FR_PB_PRINT + FR_PB_EXPORT + FR_PB_ZOOM + FR_PB_FIND + FR_PB_OUTLINE + FR_PB_PAGESETUP + FR_PB_TOOLS + FR_PB_EDIT +FR_PB_NAVIGATOR + 2048)
  // oFR:PreviewOptions:SetZoomMode(1.70)

  IF lAbrirPDF
     // oFR:DesignReport()
     // oFR:ShowReport()
  ENDIF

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
  cFechaEmision:= ""
  cRegimenReceptor:= ""

  oFR:AddVariable( "CARTA", "cEmpresaDomicilio",  (cEmpresaDomicilio) )
  oFR:AddVariable( "CARTA", "cEmpresaMunicipio",  (cEmpresaMunicipio) )
  oFR:AddVariable( "CARTA", "cDomiCliente",  ("'"+cDomiCliente+"'") )
  oFR:AddVariable( "CARTA", "cNombreSuc",  ("'"+cNombreSuc+"'") )
  oFR:AddVariable( "CARTA", "cRazonSuc",  ("'"+cRazonSuc+"'") )
  oFR:AddVariable( "CARTA", "cRegimenFiscal",  (cRegimenFiscal) )
  oFR:AddVariable( "CARTA", "cRegimenReceptor",  ("'"+cRegimenReceptor+"'") )
  oFR:AddVariable( "CARTA", "cUsoCfdi",  (cUsoCFDI) )
  oFR:AddVariable( "CARTA", "cFechaTimbrado",  ("'"+cFechaTimbrado+"'") )
  oFR:AddVariable( "CARTA", "cMetodoDePago",  ("'"+cMetodoPago+"'") )
  oFR:AddVariable( "CARTA", "cFormaDePago",  ("'"+cFormaPago+"'") )
  oFR:AddVariable( "CARTA", "cTotal",  ("'"+cTotalLetras+"'") )
  oFR:AddVariable( "CARTA", "hImgLogo",  ("'"+hImgLogo+"'") )
  oFR:AddVariable( "CARTA", "hQRCode",  ("'"+cFileQR+"'") )
  oFR:AddVariable( "CARTA", "cNoCertificado",  ("'"+cNoCertificado+"'") )
  oFR:AddVariable( "CARTA", "cLugarExpedicion",  ("'"+cLugarExpedicion+"'") )
  oFR:AddVariable( "CARTA", "cFechaDeEmision",("'"+cFechaEmision+"'") )

  oFR:ClearDataSets()
  oFR:DestroyFr()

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


  RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasOG
   ::oNE_SubTotalGlobal:lEnabled:= .F.
   ::oNE_IvaGlobal:lEnabled:= .F.
   ::oNE_TotalGlobal:lEnabled:= .F.
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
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
     ::Generar_PDF(77)
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosFiscales() CLASS TFormFacturasOG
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
         AvisoGrande("DATOS ACTUALIZADOS!...")
      ELSE
         AvisoGrande(AppData:oMySQLMain:LastError() )
      ENDIF
      ::oSQLHistorico:Refresh()
  ENDIF
  ::oTimerCount:Enable()

  RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormFacturasOG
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
  // Sin cliente elegido la clave llega NIL (error BASE/1081 reportado 2026-12-09).
  IF lEditarCliente
     cID_Cliente := IIF( cID_Cliente == NIL, "", AllTrim( hb_ValToStr( cID_Cliente ) ) )
     cRFC_Cliente := IIF( cRFC_Cliente == NIL, "", AllTrim( hb_ValToStr( cRFC_Cliente ) ) )
     IF Empty( cID_Cliente ) .OR. Empty( cRFC_Cliente )
        AvisoGrande( "No se eligió el cliente. Capture o busque el RFC del cliente" + CRLF + ;
                 "antes de guardar los datos en la factura.", "Datos del cliente" )
        lEditarCliente:= .F.
     ENDIF
  ENDIF
  IF lEditarCliente
     cSQLQuery:= AppData:oMySQLMain:BuildSQLSt( "SELECT * FROM cat_clientes WHERE id_cliente=? AND nif=?", ;
                                                cID_Cliente, cRFC_Cliente )
     WITH OBJECT ::oSQLClientes
          :oDataSource := AppData:oMySQLMain
          :Close()
          :cSelect:= cSQLQuery
          :lOpen := .T.
          IF !:lOpen
             AvisoGrande( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
             :Close()
             RETURN NIL
          ENDIF
      END WITH
      IF ::oSQLClientes:RecCount()==0
         AvisoGrande( "No se encontró el cliente " + cID_Cliente + " (" + cRFC_Cliente + ") en el catálogo.", "Datos del cliente" )
      ENDIF
      IF ::oSQLClientes:RecCount()>0
         cSQLQuery:= AppData:oMySQLMain:BuildSQLSt( "SELECT * FROM facturas_historico WHERE " + ;
                     "folio_factura=? AND fecha_factura=? AND estatus='P'", cFolioFactura, dFechaFactura )
         oSQLCliente:= AppData:oMySQLMain:Query( cSQLQuery )
         oSQLCliente:nCursorLocation:= adUseClient
         oSQLCliente:nCursorType:= adOpenDynamic
         oSQLCliente:nLockType:= adLockOptimistic
         oSQLCliente:oPen()
         IF oSQLCliente:RecCount()==0
            AvisoGrande( "La factura " + AllTrim( hb_ValToStr( cFolioFactura ) ) + " ya no está pendiente de timbrar;" + CRLF + ;
                     "no se cambiaron los datos del cliente.", "Datos del cliente" )
            ::oSQLClientes:Close()
            ::oTimerCount:Enable()
            RETURN NIL
         ENDIF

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
         oSQLCliente:tipo_factura:= "Clientes"
         oSQLCliente:tipo_consumo:= "Consumo"
         oSQLCliente:UpDate()

         ::oSQLHistorico:Refresh()
         ::oSQLClientes:Close()
      ENDIF
  ENDIF
  ::oTimerCount:Enable()

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDomicilioCliente() CLASS TFormFacturasOG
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
  // Sin cliente elegido la clave llega NIL (error BASE/1081 reportado 2026-12-09).
  IF lEditarCliente
     cID_Cliente := IIF( cID_Cliente == NIL, "", AllTrim( hb_ValToStr( cID_Cliente ) ) )
     cRFC_Cliente := IIF( cRFC_Cliente == NIL, "", AllTrim( hb_ValToStr( cRFC_Cliente ) ) )
     IF Empty( cID_Cliente ) .OR. Empty( cRFC_Cliente )
        AvisoGrande( "No se eligió el cliente. Capture o busque el RFC del cliente" + CRLF + ;
                 "antes de guardar los datos en la factura.", "Datos del cliente" )
        lEditarCliente:= .F.
     ENDIF
  ENDIF
  IF lEditarCliente
     cSQLQuery:= AppData:oMySQLMain:BuildSQLSt( "SELECT * FROM cat_clientes WHERE id_cliente=? AND nif=?", ;
                                                cID_Cliente, cRFC_Cliente )
     WITH OBJECT ::oSQLClientes
          :oDataSource := AppData:oMySQLMain
          :Close()
          :cSelect:= cSQLQuery
          :lOpen := .T.
          IF !:lOpen
             AvisoGrande( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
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
METHOD ToolBarItem2Click( oSender ) CLASS TFormFacturasOG

   ::oToolBar:lEnabled:= .F.
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .F.
   ::AddFactura()

RETURN Nil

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
METHOD RM_VentasChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasOG
  LOCAL nn,nLenArray,aTotales,aSales,cFolios,aVentas,nSubTotal,nIva,nImporte

  ::oFP_Cash:lEnabled:= .T.
  ::oFP_Credito:lEnabled:= .T.
  ::oFP_Debito:lEnabled:= .T.
  ::oFP_Transfer:lEnabled:= .T.
  ::oFP_Propinas:lEnabled:= .T.
  ::oFP_TodasLasVenta:lEnabled:= .T.
  ::oFolderGlobal:nIndex:= 1

  IF cKilos_Global
     IF nIndex == 1 .OR. nIndex == 5 .OR. nIndex == 6 .OR. nIndex == 7
        AvisoGrande( "PARA FACTURAR VENTAS x KILOS SOLO SE ACEPTAN TARJETAS DEBITO ó CREDITO", "OreganoSoftware" )
        RETURN NIL
     ENDIF
     ::oFP_Cash:lEnabled:= .F.
     ::oFP_Transfer:lEnabled:= .F.
     ::oFP_Propinas:lEnabled:= .F.
  ENDIF
  ::oNE_SubTotalGlobal:Value:= 0
  ::oNE_IvaGlobal:Value:= 0
  ::oNE_TotalGlobal:Value:= 0
  ::oBrwNotasDeVenta:aArrayData:= {}
  ::oNE_NoIdentificacion:Value:= "PUB-00"
  DO CASE
     CASE nIndex==1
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
           nLenArray:= Len( ::aDebito )
           FOR nn:= 1 TO nLenArray
               IF ::aDebito[nn,6]="Debito"
                  AAdd( ::oBrwNotasDeVenta:aArrayData, ::aDebito[nn] )
               ENDIF
           NEXT
           /*
           fecha venta 1
           folio       2
           total       3
           tarjeta     5
           tipo        6
           facturado   8
           saldo       9
           sel         10
           folio fac   11
           kilos       12
           */
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-01"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON "+;
                          "TARJETA DE DEBITO, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
           ::oCbxFormaPagoGlobal:nIndex:= 18
           ::oCbxFormaPagoGlobal:Cargo:= "28"
           ::oFolderGlobal:nIndex:= 4
           ::oFP_Debito:lEnabled:= .T.
           ::aBrwVentasDebito:aArrayData:= {}
           nLenArray:= Len(::aDebito)

           FOR nn:= 1 TO nLenArray
               IF ::aDebito[nn,6]="Debito"
                  AAdd(::aBrwVentasDebito:aArrayData, ;
                       { ::aDebito[nn,1],;
                         ::aDebito[nn,2],;
                         ::aDebito[nn,3],;
                         ::aDebito[nn,5],;
                         ::aDebito[nn,6],;
                         ::aDebito[nn,8],;
                         ::aDebito[nn,9],;
                         " ",;
                         ::aDebito[nn,11],;
                         IF( cKilos_Global,::aDebito[nn,12],0), ;
                         IF( cKilos_Global,::aDebito[nn,13],0)  } )
               ENDIF
           NEXT
           ::aBrwVentasDebito:Refresh(.T.)
           ::aBrwVentasDebito:SetFocus(.T.)

     CASE nIndex==3
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,6]="Credito"
                  AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT

           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,6]="Credito"
                  AAdd(::aBrwVentasCredito:aArrayData, ;
                       { ::aCredito[nn,1],;
                         ::aCredito[nn,2],;
                         ::aCredito[nn,3],;
                         ::aCredito[nn,5],;
                         ::aCredito[nn,6],;
                         ::aCredito[nn,8],;
                         ::aDebito[nn,9],;
                         " ",;
                         ::aCredito[nn,11],;
                         IF( cKilos_Global,::aCredito[nn,12],0), ;
                         IF( cKilos_Global,::aCredito[nn,13],0)  } )
                  /*
                  AAdd(::aBrwVentasCredito:aArrayData, ;
                      { ::aSales[nn,1],;
                         ::aSales[nn,2],;
                         ::aSales[nn,3],;
                         ::aSales[nn,5],;
                         ::aSales[nn,6],;
                         ::aSales[nn,8],;
                         ::aSales[nn,9],;
                         " ",;
                         ::aSales[nn,11],;
                         IF( cKilos_Global,::aSales[nn,12],0), ;
                         IF( cKilos_Global,::aSales[nn,13],0)  } )
                  */
               ENDIF
           NEXT
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-02"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON "+;
                          "TARJETA DE CREDITO, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
           ::oCbxFormaPagoGlobal:nIndex:= 4
           ::oCbxFormaPagoGlobal:Cargo:= "04"
           ::oFolderGlobal:nIndex:= 3
           ::oFP_Credito:lEnabled:= .T.
           ::aBrwVentasCredito:Refresh()
           ::aBrwVentasCredito:SetFocus(.T.)

     CASE nIndex==4
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,5] > 0
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oFolderGlobal:nIndex:= 1
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-03"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON "+;
                          "TARJETAS DE DEBITO y CREDITO, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
           ::oCbxFormaPagoGlobal:nIndex:= 22
           ::oCbxFormaPagoGlobal:Cargo:= "99"
           ::oBrwNotasDeVenta:SetFocus(.T.)

    CASE oSender:nIndex==5
      ::oBrwPropinas:aArrayData:= {}
      nLenArray:= Len( ::aPropinas )
      FOR nn:= 1 TO nLenArray
          IF ::aPropinas[nn,4]>0
             AAdd(::oBrwPropinas:aArrayData, ::aPropinas[nn] )
          ENDIF
      NEXT
     ::oFolderGlobal:nIndex:= 2
     ::oNE_ClaveItemGlobal:Value:= "GLOBAL-05"
     ::oED_DescripcionGlobal:Value:= "PROPINAS DE "+;
                     "TARJETAS DE DEBITO y CREDITO, SEGUN RELACION DE NOTAS "+;
                     "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
     ::oCbxFormaPagoGlobal:nIndex:= 22
     ::oCbxFormaPagoGlobal:Cargo:= "99"

     CASE oSender:nIndex==6
          ::oBrwNotasDeVenta:aArrayData:= ::aSales
          ::oNE_ClaveItemGlobal:Value:= "GLOBAL-06"
          ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL, "+;
                          "SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
          ::oCbxFormaPagoGlobal:nIndex:= 0
          ::oCbxFormaPagoGlobal:Cargo:= ""
     CASE oSender:nIndex==7
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,7]>0     // Transferencias
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-07"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON "+;
                          "TRANSFERNCIA ElECTRONICA, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
          ::oCbxFormaPagoGlobal:nIndex:= 3
          ::oCbxFormaPagoGlobal:Cargo:= "03"
          ::oFolderGlobal:nIndex:= 6
          ::oFP_Transfer:lEnabled:= .T.
          ::aBrwTransfer:SetFocus(.T.)

  END CASE
  aTotales:= {0,0,0,0}

  ::oNE_SubTotalGlobal:Value:= 0
  ::oNE_IvaGlobal:Value     := 0
  ::oNE_TotalGlobal:Value   := 0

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
                    IF cKilos_Global
                       nSubTotal:= aVentas[8]
                       nIva     := 0
                       nImporte := aVentas[8]
                    ELSE
                       IF aVentas[9]>0
                          nSubTotal:= aVentas[9]
                          nIva:= 0
                          nImporte:= aVentas[9]
                       ELSE
                          nSubTotal:= aVentas[5]
                          nIva:= 0
                          nImporte:= aVentas[5]
                       ENDIF
                    ENDIF
                 ELSE
                    IF cKilos_Global
                       nSubTotal:= aVentas[8] / 1.16
                       nIva     := aVentas[8] - nSubTotal
                       nImporte := aVentas[8]
                    ELSE
                       IF aVentas[9]>0
                          nSubTotal:= aVentas[9] / 1.16
                          nIva     := aVentas[9] - nSubTotal
                          nImporte := aVentas[9]
                       ELSE
                          nSubTotal:= aVentas[5] / 1.16
                          nIva     := aVentas[5] - nSubTotal
                          nImporte := aVentas[5]
                       ENDIF
                    ENDIF
                 ENDIF
            CASE nIndex==6
                 IF ::oCbxIVAGlobal:nIndex==1
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9]
                       nIva     := 0
                       nImporte := aVentas[9]
                    ELSE
                       nSubTotal:= aVentas[5]+aVentas[4]
                       nIva     := 0
                       nImporte := aVentas[5]+aVentas[4]
                    ENDIF
                 ELSE
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9] / 1.16
                       nIva     := aVentas[9] - nSubTotal
                       nImporte := aVentas[9]
                    ELSE
                       nSubTotal:= (aVentas[5]+aVentas[4]) / 1.16
                       nIva     := (aVentas[5]+aVentas[4]) - nSubTotal
                       nImporte := aVentas[5]+aVentas[4]
                    ENDIF
                 ENDIF
            CASE nIndex==7
                 IF ::oCbxIVAGlobal:nIndex==1
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9]
                       nIva     := 0
                       nImporte := aVentas[9]
                    ELSE
                       nSubTotal:= aVentas[7]
                       nIva     := 0
                       nImporte := aVentas[7]
                    ENDIF
                 ELSE
                    IF aVentas[9]>0
                       nSubTotal:= aVentas[9] / 1.16
                       nIva     := aVentas[9] - nSubTotal
                       nImporte := aVentas[9]
                    ELSE
                       nSubTotal:= aVentas[7] / 1.16
                       nIva     := aVentas[7] - nSubTotal
                       nImporte := aVentas[7]
                    ENDIF
                 ENDIF
         ENDCASE
         aTotales[1]+= aVentas[4]
         aTotales[2]+= aVentas[5]
         aTotales[3]+= aVentas[7]
         aTotales[4]+= aVentas[9]

         ::oNE_SubTotalGlobal:Value+= nSubTotal
         ::oNE_IvaGlobal:Value     += nIva
         ::oNE_TotalGlobal:Value   += nImporte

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
           ::oNE_IvaGlobal:Value     += nIva
           ::oNE_TotalGlobal:Value   +=nImporte
     NEXT
  ENDIF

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
  AvisoGrande("DATOS IMPORTADOS")

RETURN Nil

//------------------------------------------------------------------------------
METHOD ReFacturarVenta() CLASS TFormFacturasOG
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
METHOD ReFacturarVenta_ISR() CLASS TFormFacturasOG
   LOCAL cSQLQuery, cIdUnique, cFolio, cFecha, lOk

   // Captura manual: libera el ticket que se acaba de buscar (::oSQLMesas), por su
   // id_unique. Antes usaba Folio/Fecha de la captura normal, que aquí están en
   // cero y hoy: la venta se quedaba como facturada. .F. = no se liberó.
   cIdUnique:= AllTrim( Str( ::oSQLMesas:id_unique ) )
   cFolio   := AllTrim( Str( ::oSQLMesas:folio_venta ) )
   cFecha   := DToS( ::oSQLMesas:fecha_venta )

   cSQLQuery:= "UPDATE mesas_formas_pago SET tot_facturado='0' WHERE " + ;
               "id_empresa='" + ::oSQLMesas:id_empresa + "' AND " + ;
               "fecha_venta='" + cFecha + "' AND " + ;
               "folio_venta='" + cFolio + "' AND " + ;
               "folio_unique='" + cIdUnique + "'"
   lOk:= AppData:oDSOreGTouch:Execute( cSQLQuery )

   IF lOk
      cSQLQuery:= "UPDATE mesas_historico SET tot_facturado='0',id_cliente='' WHERE " + ;
                  "id_unique='" + cIdUnique + "' AND " + ;
                  "folio_venta='" + cFolio + "' AND " + ;
                  "fecha_venta='" + cFecha + "'"
      lOk:= AppData:oDSOreGTouch:Execute( cSQLQuery )
   ENDIF

   // Volver a leer el ticket ya liberado (misma consulta de ImportarTotalCon_ISR).
   IF lOk
      ::oSQLMesas:Close()
      ::oSQLMesas:lOpen:= .T.
      lOk:= ::oSQLMesas:RecCount() > 0 .AND. ::oSQLMesas:tot_facturado == 0
   ENDIF

   IF ! lOk
      AvisoGrande( "No fue posible liberar el ticket " + cFolio + " para volver a facturarlo." + CRLF + ;
               "Intente de nuevo; si continúa, avise a sistemas.", "Oregano-Software" )
   ENDIF

RETURN lOk

//------------------------------------------------------------------------------
METHOD SeguirFacturandoVariosPagos(oSQLPagos) CLASS TFormFacturasOG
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
                       ::oED_PropinaDeTarjeta:lEnabled:= .F.
                       ::oED_ComisionTarjeta:lEnabled:= .F.
                    ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                       ::oED_FormaDePago:Value:= "04"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .F.
                       ::oED_ComisionTarjeta:lEnabled:= .F.
                    ENDIF
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // TRANSFERENCIAS
                    ::oED_FormaDePago:Value:= "03"
                    ::oED_FormaDePago:lEnabled:= .F.
                    ::oED_PropinaDeTarjeta:lEnabled:= .F.
                    ::oED_ComisionTarjeta:lEnabled:= .F.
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
METHOD FacturarVariosPagos_ISR(oSQLPagos) CLASS TFormFacturasOG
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
                       ::oED_PropinaDeTarjeta:lEnabled:= .F.
                       ::oED_ComisionTarjeta:lEnabled:= .F.
                    ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                       ::oED_FormaDePago:Value:= "04"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .F.
                       ::oED_ComisionTarjeta:lEnabled:= .F.
                    ENDIF
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // TRANSFERENCIAS
                    ::oED_FormaDePago:Value:= "03"
                    ::oED_FormaDePago:lEnabled:= .F.
                    ::oED_PropinaDeTarjeta:lEnabled:= .F.
                    ::oED_ComisionTarjeta:lEnabled:= .F.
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
METHOD SeguirFacturandoSaldo(oSQLVenta,nImporteFactura) CLASS TFormFacturasOG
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
                       ::oED_PropinaDeTarjeta:lEnabled:= .F.
                       ::oED_ComisionTarjeta:lEnabled:= .F.
                    ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                       ::oED_FormaDePago:Value:= "04"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .F.
                       ::oED_ComisionTarjeta:lEnabled:= .F.

                    ENDIF
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // TRANSFERENCIAS
                    ::oED_FormaDePago:Value:= "03"
                    ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .F.
                       ::oED_ComisionTarjeta:lEnabled:= .F.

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
METHOD FacturarSaldo_ISR(oSQLVenta,nImporteFactura) CLASS TFormFacturasOG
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
                       ::oED_PropinaDeTarjeta:lEnabled:= .F.
                       ::oED_ComisionTarjeta:lEnabled:= .F.
                    ELSEIF :oBrwPagosTiques:aArrayData[nReglon,8]=="Credito"
                       ::oED_FormaDePago:Value:= "04"
                       ::oED_FormaDePago:lEnabled:= .F.
                       ::oED_PropinaDeTarjeta:lEnabled:= .F.
                       ::oED_ComisionTarjeta:lEnabled:= .F.
                    ENDIF
                 ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // TRANSFERENCIAS
                    ::oED_FormaDePago:Value:= "03"
                    ::oED_FormaDePago:lEnabled:= .F.
                    ::oED_PropinaDeTarjeta:lEnabled:= .F.
                    ::oED_ComisionTarjeta:lEnabled:= .F.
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
METHOD FolderGlobalChange( oSender, nIndex, nFromTab ) CLASS TFormFacturasOG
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
     nIva     := 0
     nImporte := 0

     ::oNE_SubTotalGlobal:Value:= 0
     ::oNE_IvaGlobal:Value     := 0
     ::oNE_TotalGlobal:Value   := 0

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
                    nSubTotal:= aVentas[4]
                    nIva     := 0
                    nImporte := aVentas[4]
                 ELSE
                    nSubTotal:= aVentas[4] / 1.16
                    nIva     := aVentas[4] - nSubTotal
                    nImporte := aVentas[4]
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
         ::oNE_IvaGlobal:Value     += nIva
         ::oNE_TotalGlobal:Value   += nImporte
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
METHOD CrearFacturasPorLotes()  CLASS TFormFacturasOG
  LOCAL nFacturas


   IF Len( ::aBrwVentasCredito:aArrayData )>0
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            Wait_On("Grabando factura <TARJETA DE CREDITO GLOBAL>")
            ::CrearFacturaGlobal("04")  // Tarjeta de Credito
            Wait_Off()
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            Wait_Off()
            AvisoGrande( "Ha ocurrido un Error al Crear la Factura Tajetas de Crédito..", "Error de Conexión" )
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
            AvisoGrande( "Ha ocurrido un Error al Crear la Factura Tajetas de Débito..", "Error de Conexión" )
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
            AvisoGrande( "Ha ocurrido un Error al Crear la Factura de Efectivo..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
  ENDIF

  IF Len(::oBrwPropinas:aArrayData)>0
     BEGIN SEQUENCE
        Wait_On("Grabando factura <PROPINAS GLOBAL>")
        AppData:oMySQLMain:BeginTrans()
        ::CrearPropinasLotes() // Propinas
        AppData:oMySQLMain:CommitTrans()
        Wait_Off()
     RECOVER
        Wait_Off()
        AvisoGrande( "Ha ocurrido un Error al Crear la Factura de Propinas..", "Error de Conexión" )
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
            AvisoGrande( "Ha ocurrido un Error al Crear la Factura Transferencias..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
  ENDIF

  RETURN .T.


//------------------------------------------------------------------------------
METHOD CrearFacturaGlobal(cFormaDePago) CLASS TFormFacturasOG
 LOCAL nFolioFactura,nLastFolio,aLastFolios,cSQLQuery,nLen,aFolios,aNotasDeVenta,nCuentas
 LOCAL cFechaDeVenta,nScan,cFolios,aVentas,nSubTotal,nIva,Importe,cImporte,cNumeroMes,cDescripPago
 LOCAL oSQLVentas,cDecimal,nImporte,cEntero,nn,nRecnoMaster,oSQLFacturaGlobal,cPeriocidad
 LOCAL cFormaPago,nRefresh

 IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
 ENDIF
 ::oSQLEmpresas:Refresh()
 nFolioFactura:= OG_SiguienteFolio( ::oSQLEmpresas:fol_facturas, ::oSQLEmpresas:serie_factura )
  ::oSQLEmpresas:Edit()
  ::oSQLEmpresas:fol_facturas:= nFolioFactura
  ::oSQLEmpresas:Update()

  cDescripPago:= "** Sin Definición **"

  FOR nn:= 1 TO Len(::aDatosPorLotes)
      IF ::aDatosPorLotes[nn,1] == cFormaDePago
         cDescripPago:= ::aDatosPorLotes[nn,3]
         nScan:= nn
      ENDIF
  NEXT

  cSQLQuery:= "SELECT * FROM cat_clientes WHERE nif='XAXX010101000'"
  WITH OBJECT ::oSQLClientes
     :oDataSource:= AppData:oMySQLMain
     :cSelect:= cSQLQuery
     :Close()
     :lOpen := .T.
  END WITH

   // ?? OPTIMIZACIÓN 1: Iniciar transacción para congelar escrituras en disco de MySQL
   AppData:oMySQLMain:Execute( "START TRANSACTION" )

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

   oSQLFacturaGlobal:estatus        := "P"
   oSQLFacturaGlobal:vigente        := "S"
   oSQLFacturaGlobal:send_email     := "N"
   oSQLFacturaGlobal:tipo_comprobante:= "I"
   oSQLFacturaGlobal:tipo_factura   := "Global"
   oSQLFacturaGlobal:tipo_cfdi      := "Global"
   oSQLFacturaGlobal:tipo_consumo   := "Global"
   oSQLFacturaGlobal:factura_deldia := ""
   oSQLFacturaGlobal:tipo_impuesto  := "002"
   oSQLFacturaGlobal:metodo_pago    := "PUE"

	oSQLFacturaGlobal:regimen_receptor:= "616"
	oSQLFacturaGlobal:uso_cfdi        := "S01"

	oSQLFacturaGlobal:fecha_factura  := ::oED_FechaFacturaGlobal:Value
	oSQLFacturaGlobal:hora_factura   := ::oNE_TimeFacturaGlobal:cTime
	oSQLFacturaGlobal:fecha_venta    := ::oED_FechaNotasVenta:Value
	oSQLFacturaGlobal:fecha_pago     := ::oED_FechaNVFinal:Value
	oSQLFacturaGlobal:forma_pago     := cFormaDePago
	oSQLFacturaGlobal:cuenta_pago    := ""
	oSQLFacturaGlobal:condiciones_pago:= "CONTADO"
	oSQLFacturaGlobal:id_cliente     := ::oNE_IDClienteGlobal:Value
	oSQLFacturaGlobal:rfc_cliente    := ::oED_RfcClienteGlobal:Value
   oSQLFacturaGlobal:nom_cliente    := "VENTAS AL PUBLICO EN GENERAL"

	oSQLFacturaGlobal:id_cliente     := ::oSQLClientes:id_cliente
	oSQLFacturaGlobal:rfc_cliente    := "XAXX010101000"
   oSQLFacturaGlobal:nom_cliente    := "VENTAS AL PUBLICO EN GENERAL"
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

   oSQLFacturaGlobal:sumatoria    := ::oNE_SubTotalGlobal:Value
	oSQLFacturaGlobal:iva_porciento:= 0.00 // 160000
	oSQLFacturaGlobal:iva          := ::oNE_IVAGlobal:Value
	oSQLFacturaGlobal:total        := ::oNE_TotalGlobal:Value
	oSQLFacturaGlobal:total_venta  := ::oNE_TotalGlobal:Value

   oSQLFacturaGlobal:notas:= cDescripPago

   IF !Empty(::oED_FechaNVFinal:Value)
      oSQLFacturaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value
   ENDIF

   IF ! oSQLFacturaGlobal:Update()
       LogFile( AppData:oDSOreGTouch:LastError() )
       AvisoGrande( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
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
         AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
         :cLastError, "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   // MsgArray(::aDatosPorLotes )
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
      ::oSQLDetalle:id_empresa   := AppData:cIDCompany
      ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
      ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
      ::oSQLDetalle:id_item      := ::aDatosPorLotes[nScan,2]
      ::oSQLDetalle:nom_item     := "Venta"
      ::oSQLDetalle:descripcion_item:= cFolios
      ::oSQLDetalle:unidad       := ""
      ::oSQLDetalle:unidad_sat   := "ACT"
      ::oSQLDetalle:clave_sat    := "01010101"
      ::oSQLDetalle:tipo_iva     := "IVA Incluido"
      ::oSQLDetalle:cantidad     := 1
      ::oSQLDetalle:iva_porciento:= 0.00
      ::oSQLDetalle:precio_descto:= 0.00
      ::oSQLDetalle:precio       := ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:precio_iva   := 0
      ::oSQLDetalle:subtotal     := ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:subtotal_coniva:= 0
      ::oSQLDetalle:total        := ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:iva_importe  := 0.00
      ::oSQLDetalle:descuento := 0.00
      ::oSQLDetalle:subtotal_descuentos:= 0.00
      ::oSQLDetalle:Update()
   ELSE
       nRefresh:= 0
       FOR EACH aVentas IN aNotasDeVenta
           IF cFormaDePago=="04" .OR. cFormaDePago=="28"  .OR. cFormaDePago=="03"
              IF aVentas[8]==0
                 aVentas[8]:= aVentas[9]
              ELSE
                 IF aVentas[9] > 0
                    aVentas[8]:= aVentas[9]
                 ENDIF
              ENDIF
              // aVentas[8]:= aVentas[5]
           ELSEIF cFormaDePago=="01"
              aVentas[8]:= aVentas[9]
           ELSEIF cFormaDePago=="03"
              aVentas[8]:= aVentas[7]
           ENDIF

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
           ::oSQLDetalle:id_empresa   := AppData:cIDCompany
           ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
           ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
           ::oSQLDetalle:id_item      := aVentas[1]+"-"+AllTrim(Str(aVentas[2]))
           ::oSQLDetalle:nom_item     := "Venta"
           ::oSQLDetalle:descripcion_item:= ""
           ::oSQLDetalle:unidad       := ""
           ::oSQLDetalle:unidad_sat   := "ACT"
           ::oSQLDetalle:clave_sat    := "01010101"
           ::oSQLDetalle:tipo_iva     := "IVA Incluido"
           ::oSQLDetalle:cantidad     := 1

           ::oSQLDetalle:iva_porciento:= 0.00
           ::oSQLDetalle:precio_descto:= 0.00

           ::oSQLDetalle:precio       := aVentas[8]
           ::oSQLDetalle:precio_iva   := nSubTotal
           ::oSQLDetalle:subtotal     := aVentas[8]
           ::oSQLDetalle:subtotal_coniva:= nSubTotal
           ::oSQLDetalle:total        := nImporte
           ::oSQLDetalle:iva_importe  := nIva
           ::oSQLDetalle:descuento    := 0.00
           ::oSQLDetalle:subtotal_descuentos:= 0.00
           ::oSQLDetalle:Update()
          BEGIN SEQUENCE
          RECOVER
               Wait_Off()
          END SEQUENCE
          ++nRefresh
          IF nRefresh > 10
             ProcessMessages()
             nRefresh:= 0
          ENDIF
       NEXT nn
   ENDIF
   // ?? OPTIMIZACIÓN 2: Confirmar la transacción (Escribe todo el bloque al disco de golpe)
   AppData:oMySQLMain:Execute( "COMMIT" )

   // ?? OPTIMIZACIÓN 1: Iniciar transacción para congelar escrituras en disco de MySQL
   AppData:oMySQLMain:Execute( "START TRANSACTION" )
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
             IF oSQLVentas:cuenta_kilosxfacturar>0
                oSQLVentas:tot_facturado:= oSQLVentas:tot_tarjeta
             ELSE
                IF oSQLVentas:tot_facturado < oSQLVentas:tot_venta
                   oSQLVentas:tot_facturado:= oSQLVentas:tot_facturado + aVentas[8]
                ELSE
                   oSQLVentas:tot_facturado:= aVentas[8]
                ENDIF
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
   // ?? OPTIMIZACIÓN 2: Confirmar la transacción (Escribe todo el bloque al disco de golpe)
   AppData:oMySQLMain:Execute( "COMMIT" )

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
METHOD FacturasPorLotesKilos()  CLASS TFormFacturasOG
  LOCAL aVenta, nCredito := 0, nDebito := 0, nFuera := 0, cFuera := ""

  // aCredito y aDebito son copias de TODAS las ventas: su Len() no dice si hay
  // de cada tarjeta (creaba una factura vacia). Se cuentan las de la lista, con
  // el mismo criterio que FacturaGlobalPorKilos(): OG_VentaPorKilos().
  // Devuelve NIL si no creo nada (la lista se queda en pantalla).
  FOR EACH aVenta IN ::oBrwNotasDeVenta:aArrayData
      IF ! OG_VentaPorKilos( aVenta )
         ++nFuera
         IF nFuera <= 15
            cFuera += IIF( nFuera > 1, ", ", "" ) + AllTrim( hb_ValToStr( aVenta[2] ) )
         ENDIF
      ELSEIF aVenta[6]="Credito"
         ++nCredito
      ELSE
         ++nDebito
      ENDIF
  NEXT

  IF nCredito == 0 .AND. nDebito == 0
     AvisoGrande( "No hay ventas por kilos con tarjeta de crédito o débito en la lista."+CRLF+;
                  "No se creó ninguna factura.", "Global por kilos" )
     RETURN NIL
  ENDIF

  IF nFuera > 0
     IF ! PreguntaGrande( "Estas ventas no tienen kilos o importe por facturar y NO se van a incluir:"+CRLF+CRLF+;
                          cFuera + IIF( nFuera > 15, " y " + hb_NToS( nFuera - 15 ) + " más", "" )+CRLF+CRLF+;
                          "¿Crear la factura con las demás?", "Global por kilos" )
        RETURN NIL
     ENDIF
  ENDIF

  IF nCredito > 0
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            Wait_On("Grabando factura <TARJETA DE CREDITO GLOBAL>")
            ::FacturaGlobalPorKilos("04")  // Tarjeta de Credito
            Wait_Off()
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            Wait_Off()
            AvisoGrande( "Ha ocurrido un Error al Crear la Factura Tajetas de Crédito..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
  ENDIF

  IF nDebito > 0
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            Wait_On("Grabando factura <TARJETA DEBITO GLOBAL>")
            ::FacturaGlobalPorKilos("28") // Tarjeta de Debito
            Wait_Off()
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            Wait_Off()
            AvisoGrande( "Ha ocurrido un Error al Crear la Factura Tajetas de Débito..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
  ENDIF

  RETURN .T.

//------------------------------------------------------------------------------
METHOD FacturaGlobalPorKilos(cFormaDePago) CLASS TFormFacturasOG
 LOCAL nFolioFactura,nLastFolio,aLastFolios,cSQLQuery,nLen,aFolios,aNotasDeVenta,nCuentas
 LOCAL cFechaDeVenta,nScan,cFolios,aVentas,nSubTotal,nIva,Importe,cImporte,cNumeroMes,cDescripPago
 LOCAL oSQLVentas,cDecimal,nImporte,cEntero,nn,nRecnoMaster,oSQLFacturaGlobal,cPeriocidad
 LOCAL cFormaPago,nRefresh,nLenArray

 IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
 ENDIF
 ::oSQLEmpresas:Refresh()
 nFolioFactura:= OG_SiguienteFolio( ::oSQLEmpresas:fol_facturas, ::oSQLEmpresas:serie_factura )
  ::oSQLEmpresas:Edit()
  ::oSQLEmpresas:fol_facturas:= nFolioFactura
  ::oSQLEmpresas:Update()

  cDescripPago:= "** Sin Definición **"

  FOR nn:= 1 TO Len(::aDatosPorLotes)
      IF ::aDatosPorLotes[nn,1] == cFormaDePago
         cDescripPago:= ::aDatosPorLotes[nn,3]
         nScan:= nn
      ENDIF
  NEXT

  cSQLQuery:= "SELECT * FROM cat_clientes WHERE nif='XAXX010101000'"
  WITH OBJECT ::oSQLClientes
     :oDataSource:= AppData:oMySQLMain
     :cSelect:= cSQLQuery
     :Close()
     :lOpen := .T.
  END WITH

   // ?? OPTIMIZACIÓN 1: Iniciar transacción para congelar escrituras en disco de MySQL
   AppData:oMySQLMain:Execute( "START TRANSACTION" )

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

   oSQLFacturaGlobal:estatus        := "P"
   oSQLFacturaGlobal:vigente        := "S"
   oSQLFacturaGlobal:send_email     := "N"
   oSQLFacturaGlobal:tipo_comprobante:= "I"
   oSQLFacturaGlobal:tipo_factura   := "Global"
   oSQLFacturaGlobal:tipo_cfdi      := "Global"
   oSQLFacturaGlobal:tipo_consumo   := "Global"
   oSQLFacturaGlobal:factura_deldia := ""
   oSQLFacturaGlobal:tipo_impuesto  := "002"
   oSQLFacturaGlobal:metodo_pago    := "PUE"

	oSQLFacturaGlobal:regimen_receptor:= "616"
	oSQLFacturaGlobal:uso_cfdi        := "S01"

	oSQLFacturaGlobal:fecha_factura  := ::oED_FechaFacturaGlobal:Value
	oSQLFacturaGlobal:hora_factura   := ::oNE_TimeFacturaGlobal:cTime
	oSQLFacturaGlobal:fecha_venta    := ::oED_FechaNotasVenta:Value
	oSQLFacturaGlobal:fecha_pago     := ::oED_FechaNVFinal:Value
	oSQLFacturaGlobal:forma_pago     := cFormaDePago
	oSQLFacturaGlobal:cuenta_pago    := ""
	oSQLFacturaGlobal:condiciones_pago:= "CONTADO"
	oSQLFacturaGlobal:id_cliente     := ::oNE_IDClienteGlobal:Value
	oSQLFacturaGlobal:rfc_cliente    := ::oED_RfcClienteGlobal:Value
   oSQLFacturaGlobal:nom_cliente    := "VENTAS AL PUBLICO EN GENERAL"

	oSQLFacturaGlobal:id_cliente     := ::oSQLClientes:id_cliente
	oSQLFacturaGlobal:rfc_cliente    := "XAXX010101000"
   oSQLFacturaGlobal:nom_cliente    := "VENTAS AL PUBLICO EN GENERAL"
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

   oSQLFacturaGlobal:sumatoria    := ::oNE_SubTotalGlobal:Value
	oSQLFacturaGlobal:iva_porciento:= 0.00 // 160000
	oSQLFacturaGlobal:iva          := ::oNE_IVAGlobal:Value
	oSQLFacturaGlobal:total        := ::oNE_TotalGlobal:Value
	oSQLFacturaGlobal:total_venta  := ::oNE_TotalGlobal:Value

   oSQLFacturaGlobal:notas:= cDescripPago

   IF !Empty(::oED_FechaNVFinal:Value)
      oSQLFacturaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value
   ENDIF
   IF ! oSQLFacturaGlobal:Update()
       LogFile( AppData:oDSOreGTouch:LastError() )
       AvisoGrande( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                AppData:oDSOreGTouch:LastError(), "AppData:oMySQLMain:IsError()-SoftAdmin" )
       RETURN .F.
   ENDIF
   nRecnoMaster:= oSQLFacturaGlobal:Recno()

   dFecha_Global:= oSQLFacturaGlobal:fecha_factura
   xFolio_Global:= oSQLFacturaGlobal:folio_factura
   cEmpresa_Global:= AppData:cIDCompany

   ::oSQLHistorico:Refresh()

   DO CASE
      CASE cFormaDePago=="04"
           aNotasDeVenta:= {}
           nLenArray:= Len( ::oBrwNotasDeVenta:aArrayData )
           FOR nn:= 1 TO nLenArray
               IF ::oBrwNotasDeVenta:aArrayData[nn,6]="Credito" .AND. ;
                  OG_VentaPorKilos( ::oBrwNotasDeVenta:aArrayData[nn] )
                  AAdd(aNotasDeVenta, ;
                       { ::oBrwNotasDeVenta:aArrayData[nn,1],;
                         ::oBrwNotasDeVenta:aArrayData[nn,2],;
                         ::oBrwNotasDeVenta:aArrayData[nn,3],;
                         ::oBrwNotasDeVenta:aArrayData[nn,4],;
                         ::oBrwNotasDeVenta:aArrayData[nn,5],;
                         ::oBrwNotasDeVenta:aArrayData[nn,6],;
                         ::oBrwNotasDeVenta:aArrayData[nn,7],;
                         ::oBrwNotasDeVenta:aArrayData[nn,8],;
                         ::oBrwNotasDeVenta:aArrayData[nn,9],;
                         ::oBrwNotasDeVenta:aArrayData[nn,10],;
                         ::oBrwNotasDeVenta:aArrayData[nn,11],;
                         IF( cKilos_Global,::oBrwNotasDeVenta:aArrayData[nn,12],0), ;
                         IF( cKilos_Global,::oBrwNotasDeVenta:aArrayData[nn,13],0)  } )
               ENDIF
           NEXT

      CASE cFormaDePago=="28"
           aNotasDeVenta:= {}
           nLenArray:= Len( ::oBrwNotasDeVenta:aArrayData )
           FOR nn:= 1 TO nLenArray
               IF ::oBrwNotasDeVenta:aArrayData[nn,6]="Debito" .AND. ;
                  OG_VentaPorKilos( ::oBrwNotasDeVenta:aArrayData[nn] )
                  AAdd(aNotasDeVenta, ;
                       { ::oBrwNotasDeVenta:aArrayData[nn,1],;
                         ::oBrwNotasDeVenta:aArrayData[nn,2],;
                         ::oBrwNotasDeVenta:aArrayData[nn,3],;
                         ::oBrwNotasDeVenta:aArrayData[nn,4],;
                         ::oBrwNotasDeVenta:aArrayData[nn,5],;
                         ::oBrwNotasDeVenta:aArrayData[nn,6],;
                         ::oBrwNotasDeVenta:aArrayData[nn,7],;
                         ::oBrwNotasDeVenta:aArrayData[nn,8],;
                         ::oBrwNotasDeVenta:aArrayData[nn,9],;
                         ::oBrwNotasDeVenta:aArrayData[nn,10],;
                         ::oBrwNotasDeVenta:aArrayData[nn,11],;
                         IF( cKilos_Global,::oBrwNotasDeVenta:aArrayData[nn,12],0), ;
                         IF( cKilos_Global,::oBrwNotasDeVenta:aArrayData[nn,13],0)  } )
               ENDIF
           NEXT
   ENDCASE

   WITH OBJECT ::oSQLDetalle
      :Close()
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
      :lOpen:= .T.
      IF !:lOpen
         Wait_Off()
         AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
         :cLastError, "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH

   IF ::oCbxDetalleFolios:nIndex==1
   ELSE
       nRefresh:= 0
       FOR EACH aVentas IN aNotasDeVenta
           nSubTotal:= aVentas[8]
           nIva:= 0.00
           nImporte:= aVentas[8]
          BEGIN SEQUENCE
              ::oSQLDetalle:AddNew()
              ::oSQLDetalle:id_empresa   := AppData:cIDCompany
              ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
              ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
              ::oSQLDetalle:nom_item     := "Venta"
              ::oSQLDetalle:descripcion_item:= ""
              ::oSQLDetalle:unidad       := ""
              ::oSQLDetalle:unidad_sat   := "ACT"
              ::oSQLDetalle:clave_sat    := "01010101"
              ::oSQLDetalle:tipo_iva     := "IVA Incluido"
              ::oSQLDetalle:cantidad     := 1
              ::oSQLDetalle:iva_porciento:= 0.00
              ::oSQLDetalle:precio_descto:= 0.00
              ::oSQLDetalle:id_item      := aVentas[1]+"-"+AllTrim(Str(aVentas[2]))
              ::oSQLDetalle:precio       := aVentas[8]
              ::oSQLDetalle:precio_iva   := nSubTotal
              ::oSQLDetalle:subtotal     := aVentas[8]
              ::oSQLDetalle:subtotal_coniva:= nSubTotal
              ::oSQLDetalle:total        := nImporte
              ::oSQLDetalle:iva_importe  := 0.00
              ::oSQLDetalle:descuento    := 0.00
              ::oSQLDetalle:subtotal_descuentos:= 0.00
              ::oSQLDetalle:fecha_entrada:= Date()
              ::oSQLDetalle:Update()
          RECOVER
               Wait_Off()
              AppData:oMySQLMain:Execute( "ROLLBACK" )
          END SEQUENCE
          ++nRefresh
          IF nRefresh > 10
             ProcessMessages()
             nRefresh:= 0
          ENDIF
       NEXT nn
   ENDIF

   // ?? OPTIMIZACIÓN 2: Confirmar la transacción (Escribe todo el bloque al disco de golpe)
   AppData:oMySQLMain:Execute( "COMMIT" )

   // ?? OPTIMIZACIÓN 1: Iniciar transacción para congelar escrituras en disco de MySQL
   AppData:oMySQLMain:Execute( "START TRANSACTION" )
   IF ::oSQLEmpresas:tipo_factura == "OT"
      nCuentas:= 0

      FOR EACH aVentas IN aNotasDeVenta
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
             IF oSQLVentas:cuenta_kilosxfacturar>0
                oSQLVentas:tot_facturado:= oSQLVentas:tot_tarjeta
             ELSE
                IF oSQLVentas:tot_facturado < oSQLVentas:tot_venta
                   oSQLVentas:tot_facturado:= oSQLVentas:tot_facturado + aVentas[8]
                ELSE
                   oSQLVentas:tot_facturado:= aVentas[8]
                ENDIF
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
   // ?? OPTIMIZACIÓN 2: Confirmar la transacción (Escribe todo el bloque al disco de golpe)
   AppData:oMySQLMain:Execute( "COMMIT" )

   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :Close()
      :cSelect:= "SELECT * FROM facturas_detalle WHERE "+;
                 "id_empresa='" + AppData:cIDCompany +"' AND "+;
                 "folio_factura='"+oSQLFacturaGlobal:folio_factura  +"' AND "+;
                 "fecha_factura='"+DToS(::oED_FechaFacturaGlobal:Value)+"'"
      :lOpen:= .T.
      IF !:lOpen
         ::Close()
         RETURN NIL
      ENDIF
   END WITH

   ::CalculaTotalGlobal(.T.)

   oSQLFacturaGlobal:End()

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
METHOD EditarFechaHora() CLASS TFormFacturasOG
  LOCAL cSQLQuery,lEditarCliente,dFecha,cHora,nRecno

  IF ::oSQLHistorico:UUID!=NIL
     IF !Empty(AllTrim(::oSQLHistorico:UUID))
        AvisoGrande( "La Factura esta <TIMBRADA>..", "SoftAdmin" )
        RETURN NIL
     ENDIF
  ENDIF

  lEditarCliente:= .F.
  WITH OBJECT TFormRangoFechas():New(Self)
       :cSerieFactura:= ::oSQLEmpresas:serie_factura
       :oED_FechaFactura:dValue:= ::oBrwFacturasMod:oDataSet:fecha_factura
       :oNE_TimeFactura:cTime := ::oBrwFacturasMod:oDataSet:hora_factura
       :oNE_FolioActual:Value := ::oBrwFacturasMod:oDataSet:folio_factura
       :ShowModal()
       IF :nModalResult == mrOK
          lEditarCliente:= .T.
          dFecha:= :oED_FechaFactura:dValue
          cHora:= :oNE_TimeFactura:cTime
       ENDIF
  END WITH
  IF lEditarCliente
     nRecno:= ::oBrwFacturasMod:oDataSet:Recno()
     cSQLQuery:= "UPDATE facturas_detalle SET "+;
                 "fecha_factura='"+DToS(dFecha)+"' WHERE "+ ;
                 "id_empresa='"+::oBrwFacturasMod:oDataSet:id_empresa+"' AND "+;
                 "folio_factura='"+::oBrwFacturasMod:oDataSet:folio_factura+"' AND "+;
                 "fecha_factura='"+DToS(::oBrwFacturasMod:oDataSet:fecha_factura)+"'"
     AppData:oMySQLMain:Execute(cSQLQuery)

     cSQLQuery:= "UPDATE facturas_historico SET "+;
                 "fecha_factura='"+DToS(dFecha)+"',"+;
                 "hora_factura='"+cHora+"' WHERE "+ ;
                 "id_empresa='"+::oBrwFacturasMod:oDataSet:id_empresa+"' AND "+;
                 "folio_factura='"+::oBrwFacturasMod:oDataSet:folio_factura+"' AND "+;
                 "fecha_factura='"+DToS(::oBrwFacturasMod:oDataSet:fecha_factura)+"'"
     AppData:oMySQLMain:Execute(cSQLQuery)

     cSQLQuery:= "UPDATE det_complemento_pagos SET "+;
                 "fecha_factura='"+DToS(dFecha)+"' WHERE "+ ;
                 "id_empresa='"+::oBrwFacturasMod:oDataSet:id_empresa+"' AND "+;
                 "folio_factura='"+::oBrwFacturasMod:oDataSet:folio_factura+"' AND "+;
                 "fecha_factura='"+DToS(::oBrwFacturasMod:oDataSet:fecha_factura)+"'"
     AppData:oMySQLMain:Execute(cSQLQuery)

     // ::oBtnRefresh:Click()
     ::oSQLHistorico:Refresh()

  ENDIF

 RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearPropinasLotes() CLASS TFormFacturasOG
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
  nFolioFactura:= OG_SiguienteFolio( ::oSQLEmpresas:fol_facturas, ::oSQLEmpresas:serie_factura )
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
	oSQLPropinaGlobal:regimen_receptor:= "616"
   oSQLPropinaGlobal:uso_cfdi:= "S01"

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
      AvisoGrande( "NO ES POSIBLE CREAR LA FACTURA DE PROPINAS ERROR DE CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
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
         AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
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
METHOD ED_FechaNotasVentaExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   //::oBtnOkFacturaGlobal:SetFocus(.T.)
   IF ::oCbxPeriocidad:nIndex==2
      IF ::oED_DiasSemana:Value>0
         ::oED_FechaNVFinal:Value:= ::oED_FechaNotasVenta:Value + ::oED_DiasSemana:Value
      ENDIF
   ENDIF
   IF ::oCbxPeriocidad:nIndex!=1
      ::oED_FechaNVFinal:SetFocus(.T.)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerFacturaGlobal( oSender ) CLASS TFormFacturasOG
   ::oNE_TimeFacturaGlobal:cTime:= Time()
RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkRelojFacturaGlobalChange( oSender ) CLASS TFormFacturasOG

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
METHOD ImportarVentasGtWvW() CLASS TFormFacturasOG
   LOCAL cSQLQuery,nIVA,nImporte,xTimeOut,nFolioFactura,cID_Caja
   LOCAL cTiempo, aDetalle, cSalida, cFechaVenta, nCuenta

   Wait_On( "Conectando a Oregano Gourmnet")
   IF ! ChkConnection( Self )
      Wait_Off()
      AvisoGrande("NO ES POSIBLE REALIZAR LA CONEXION!!")
      RETURN .F.
   ENDIF
   Wait_Off()
   IF Upper(GetComputerName())="PEDIDOSB1-PC"
      cID_Caja:= ::aCajas[ 2, 1]
   ELSE
      cID_Caja:= ::aCajas[::oCbxCajas:nIndex, 1]
   ENDIF
   nCuenta := ::oED_FolioVenta:Value
   cFechaVenta := DToC( ::oED_FechaVenta:Value )
   IF ::oCbxTipoConsumo:Value == "Consumo" .OR. ;
      ::oCbxTipoConsumo:Value == "Detallado"
      AppData:oMySQLMain:BeginTrans()
      BEGIN SEQUENCE
            Wait_On( "Grabando conceptos de la factura")
            GrabarConsumoGtWvW( Self )
            Wait_Off()
            ::oSQLHistorico:GoBottom()
      RECOVER
            Wait_Off()
            AvisoGrande( "Ha ocurrido un Error en el Servidor, Capturar la Venta.."+ CRLF +;
                     "Vuelva aplicar en unos momentos..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
      AppData:oMySQLMain:CommitTrans()
      ::oNE_FechaDeFactura:Value:= ::oSQLHistorico:fecha_factura
      ::oNE_NumeroDeFactura:Value:= ::oSQLHistorico:folio_factura
      cSQLQuery:= "SELECT detalle.*,items.nombre_item " + ;
                   "FROM facturas_detalle AS detalle " + ;
                   "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                   "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND " + ;
                   "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      WITH OBJECT ::oSQLDetalle
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= cSQLQuery
         :Close()
         :lOpen := .T.
      END WITH
      OG_RetencionISRAutomatica( Self )
      ::oBrwDetalle:ReDraw()
      ::CalculaTotal( .T. )
      ::lExisteVenta:= .T.
   ELSE
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnEditarTotalesClick( oSender ) CLASS TFormFacturasOG
  LOCAL nSubTotal,nIva,nTotal,lSeCambio

  IF ::oCbxDetalleFolios:nIndex!=1
     AvisoGrande( "SOLO ES POSIBLE EDITAR TOTALES CUANDO LOS FOLIOS SON SEPARADOS POR UNA COMA", "Oregano-CFDI" )
     RETURN .F.
  ENDIF
  lSeCambio:= .F.
  oSender:cargo:= .F.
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
      oSender:cargo:= .T.
      ::oNE_SubTotalGlobal:Value:= nSubTotal
      ::oNE_IvaGlobal:Value:= nIva
      ::oNE_TotalGlobal:Value:= nTotal
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD FlatBtn13Click( oSender ) CLASS TFormFacturasOG
   ::AddFactura("Cafe")
RETURN Nil

//------------------------------------------------------------------------------
METHOD FlatBtnFacturaGlobal( oSender ) CLASS TFormFacturasOG

   ::ShowPopupMenu( ::oPM_Global, ;
                    ::oFlatBtn4:nLeft, ::oFlatBtn4:nTop + ::oFlatBtn4:nHeight + 35 )

   // ::AddFacturaGlobal()
RETURN Nil

//------------------------------------------------------------------------------
METHOD FlatBtn14Click( oSender ) CLASS TFormFacturasOG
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
METHOD FlatBtn15Click( oSender ) CLASS TFormFacturasOG

   WITH OBJECT ::oCbxTipoIvaPartida
        :aItems:= { "IVA Incluido", "Sin IVA" }
        :nIndex:= 1
   END WITH
   ::AddFactura("Manual")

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
METHOD TimbrarFactura(nApagar) CLASS TFormFacturasOG
   LOCAL oSQLVentas,oSQLFacturas,cSQLQuery,cValor

   // Timbrar varias: con "Timbrar y apagar" la ventana de avance se cierra sola.
   AppData:lApagarPC:= ( nApagar == 2 )
   // Con "Timbrar y apagar" siempre por Timbrar varias (aunque sea una): esa ventana se cierra
   // sola y los mensajes no esperan Aceptar (TimbrarDesatendido).
   IF Len( ::oBrwFacturasMod:aSelected ) > 1 .OR. nApagar == 2
      ::Timbrar_Varias_VirtualXML()
   ELSE
      ::Timbrar_VirtualXML()
   ENDIF
   ::oBrwFacturasMod:SetFocus(.T.)
   IF nApagar == 2 // Timbra y Apaga la PC
      ::ShutDown_PC()
      AppData:lApagarPC:= .F.
   ELSE
      AppData:lApagarPC:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDoctosClick( oSender ) CLASS TFormFacturasOG
  LOCAL cSQLQuery,oSQLPagos,oSQLDoctosR

  IF ::oBrwFacturasMod:oDataSet:RecCount()==0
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
       // Timbrada: los relacionados ya van en su XML; solo consulta (como SIA).
       :lSoloConsulta:= HB_ISCHAR( ::oSQLHistorico:uuid ) .AND. ! Empty( AllTrim( ::oSQLHistorico:uuid ) )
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
  ::oBrwFacturasMod:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFolioVentaClick( oSender ) CLASS TFormFacturasOG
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
METHOD BtnEjecutarClick( oSender ) CLASS TFormFacturasOG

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
           AvisoGrande( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
              :cLastError, ;
              "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
   END WITH
   Wait_Off()

   ::oBtnEjecutar:Cargo:="665544"
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )
   ::oBrwFacturasMod:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasOG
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
            AvisoGrande( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
               :cLastError, ;
               "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      ENDIF
 END
 Wait_Off()
 ::oBrwFacturasMod:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnRefacturarClick( oSender ) CLASS TFormFacturasOG
  LOCAL lProcesar,dFechaUno,dFechaDos,cSQLQuery,lEfectivo,lCredito,lDebito,lTransfer,nImporte
  LOCAL nn,oSQLVentas

  lEfectivo:= .F.
  lCredito:= .F.
  lDebito:= .F.
  lTransfer:= .F.
  lProcesar:= .F.
  WITH OBJECT TFormRegresarFolios():New(Self)
       :oED_FechaUno:Value:= Date()
       :ShowModal()
       IF :nModalResult == mrOK
          dFechaUno:= :oED_FechaUno:Value
          lEfectivo:= :oChkCash:lChecked
          lCredito:= :oChkCredito:lChecked
          lDebito:= :oChkDebito:lChecked
          lTransfer:= :oChkTranser:lChecked
          lProcesar:= .T.
       ENDIF
  END WITH
  IF lProcesar
     MYSQL_PING( AppData:oDSOreGTouch:Handle )
     cSQLQuery:= "SELECT * FROM mesas_historico WHERE "+;
                 "fecha_venta='"+DToS(dFechaUno)+"' "  +;
                 "ORDER BY fecha_venta,folio_venta"

     WITH OBJECT oSQLVentas:=TSQLQuery():New( Self )
          :nCursorType := adOpenDynamic
          :nLockType := adLockOptimistic
          :Create()
          :oDataSource:= AppData:oDSOreGTouch
          :cSelect:= cSQLQuery
          :lOpen := .T.
          :GoTop()
     END WITH

     WaitOnMeter("Buscando y regresando ventas facturadas",;
                 "Fecha: "+DToC( dFechaUno ), oSQLVentas:RecCount() )
     nn:= 0
     Appdata:oWaitOnMeter:nValue:= 0
     DO WHILE !oSQLVentas:EOF()
        ++Appdata:oWaitOnMeter:nValue
         IF ++nn == 25
            ProcessMessages()
            nn:= 0
         ENDIF
        cSQLQuery:= "UPDATE mesas_formas_pago SET tot_facturado='0' WHERE "+;
                    "folio_unique='"+AllTrim(str(oSQLVentas:id_unique)) + "' AND "+ ;
                    "folio_venta='"+AllTrim(str(oSQLVentas:folio_venta)) + "' AND " + ;
                    "id_mesa='"+oSQLVentas:id_mesa + "' AND "+ ;
                    "fecha_venta='" +DToS(oSQLVentas:fecha_venta) + "'"
        AppData:oDSOreGTouch:Execute( cSQLQuery )
        IF lEfectivo
           cSQLQuery:= "UPDATE mesas_historico SET "
           IF oSQLVentas:tot_facturado > oSQLVentas:tot_efectivo
              nImporte:= oSQLVentas:tot_facturado-oSQLVentas:tot_efectivo
              cSQLQuery+= "tot_facturado='"+AllTrim(str(nImporte))+ "' "
           ELSE
              cSQLQuery+= "tot_facturado='0' "
           ENDIF
           cSQLQuery+= "WHERE " + ;
                       "id_unique='"  + AllTrim(str(oSQLVentas:id_unique)) + "' AND "+ ;
                       "folio_venta='"+ AllTrim(str(oSQLVentas:folio_venta)) + "' AND " + ;
                       "id_mesa='"    + oSQLVentas:id_mesa + "' AND "+ ;
                       "fecha_venta='"+ DToS(oSQLVentas:fecha_venta) + "' AND "+ ;
                       "tipo_factura='Global'"
           AppData:oDSOreGTouch:Execute( cSQLQuery )
        ENDIF
        IF lCredito
           IF oSQLVentas:tipo_tarjeta=="Credito"
              cSQLQuery:= "UPDATE mesas_historico SET "
              IF oSQLVentas:tot_facturado > oSQLVentas:tot_tarjeta
                 nImporte:= oSQLVentas:tot_facturado-oSQLVentas:tot_tarjeta
                 cSQLQuery+= "tot_facturado='"+AllTrim(str(nImporte))+ "' "
              ELSE
                 cSQLQuery+= "tot_facturado='0' "
              ENDIF
              cSQLQuery+= "WHERE " + ;
                          "id_unique='"+AllTrim(str(oSQLVentas:id_unique)) + "' AND "+ ;
                          "folio_venta='"+AllTrim(str(oSQLVentas:folio_venta)) + "' AND " + ;
                          "id_mesa='"+oSQLVentas:id_mesa + "' AND "+ ;
                          "fecha_venta='"+ DToS(oSQLVentas:fecha_venta) + "' AND "+ ;
                          "tipo_factura='Global'"
              AppData:oDSOreGTouch:Execute( cSQLQuery )
           ENDIF
        ENDIF
        IF lDebito
           IF oSQLVentas:tipo_tarjeta=="Debito"
              cSQLQuery:= "UPDATE mesas_historico SET "
              IF oSQLVentas:tot_facturado > oSQLVentas:tot_tarjeta
                 nImporte:= oSQLVentas:tot_facturado-oSQLVentas:tot_tarjeta
                 cSQLQuery+= "tot_facturado='"+AllTrim(str(nImporte))+ "' "
              ELSE
                 cSQLQuery+= "tot_facturado='0' "
              ENDIF
              cSQLQuery+= "WHERE " + ;
                          "id_unique='"+AllTrim(str(oSQLVentas:id_unique)) + "' AND "+ ;
                          "folio_venta='"+AllTrim(str(oSQLVentas:folio_venta)) + "' AND " + ;
                          "id_mesa='"+oSQLVentas:id_mesa + "' AND "+ ;
                          "fecha_venta='"+ DToS(oSQLVentas:fecha_venta) + "' AND "+ ;
                          "tipo_factura='Global'"
              AppData:oDSOreGTouch:Execute( cSQLQuery )
           ENDIF
        ENDIF
        IF lTransfer
           cSQLQuery:= "UPDATE mesas_historico SET "
           IF oSQLVentas:tot_facturado > oSQLVentas:tot_transfer
              nImporte:= oSQLVentas:tot_facturado-oSQLVentas:tot_transfer
              cSQLQuery+= "tot_facturado='"+AllTrim(str(nImporte))+"' "
           ELSE
              cSQLQuery+= "tot_facturado='0' "
           ENDIF
           cSQLQuery+= "WHERE " + ;
                       "id_unique='"+AllTrim(str(oSQLVentas:id_unique)) + "' AND "+ ;
                       "folio_venta='"+AllTrim(str(oSQLVentas:folio_venta)) + "' AND " + ;
                       "id_mesa='"+oSQLVentas:id_mesa + "' AND "+ ;
                       "fecha_venta='"+ DToS(oSQLVentas:fecha_venta) + "' AND "+ ;
                       "tipo_factura='Global'"
           AppData:oDSOreGTouch:Execute( cSQLQuery )
        ENDIF
        oSQLVentas:skip()
     ENDDO
     Wait_Off()
     AvisoGrande("PROCESO REALIZADO!.. Se verificaron "+AllTrim(Str(oSQLVentas:RecCount()))+ " registros"  )
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FlatBtn17Click( oSender ) CLASS TFormFacturasOG

  WITH OBJECT TFormDatosFiscales():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFacturaIAClick( oSender ) CLASS TFormFacturasOG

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
METHOD CbxTipoDoctoGlobalChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasOG
   LOCAL cFormaPago

   cFormaPago:= oSender:aItems[oSender:nIndex]
   cFormaPago:= Left( cFormaPago, 2 )
   oSender:Cargo:= cFormaPago

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnFilterFacturasClick( oSender ) CLASS TFormFacturasOG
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
                     AvisoGrande( "ERROR: No es posible abrir el catalogo de Clientes", "Error de conexion.." )
                     ::Close()
                     RETURN NIL
                  ENDIF
              END
              Wait_Off()
              ::oBrwFacturasMod:SetFocus()
          ENDIF
       ELSE
          :RequestState()
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkFacturaGlobalDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormFacturasOG
   AvisoGrande( "UN SOLO CLICK o UN <ENTER> ES SUFICIENTE..", "CUAL ES LA PRISA..")
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarFacturaGlobalDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormFacturasOG
   AvisoGrande( "UN SOLO CLICK o UN <ENTER> ES SUFICIENTE..", "CUAL ES LA PRISA..")
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnJalarKileadoClick( oSender ) CLASS TFormFacturasOG
   LOCAL hFacturados, cClaveTic, cConFactura := "", nConFactura := 0
   LOCAL cSQLQuery,oSQLVentas,cTipoSoftware,lFacturar,cQueFacturar,nSubTotal,nIVA,nTotal
   LOCAL nPrecio,aFolios,aLastFolios,nLen,nLastFolio,nFolioFactura,oEmpresa,nTotalTransfer
   LOCAL aPedidos,aPropinas,nn,nImporte,nTotalFacturado,nTotalTarjeta,nTotalEfectivo,aVentas
   LOCAL nFacturado,nSaldoFactura,oSQLOtrosPagos,nOP_Tarjetas,nOP_Efectivo,cTipoTarjeta
   LOCAL nFolioInicial,nFolioFinal,cFolios,nSegundos,cHoras,lValidarFolios,nOP_Transfer,nPingServer
   LOCAL nResult,aOtrosPagos,cField,nCantiKilos,nKilosEnteros,nKilosFraccion,nGramosEnteros
   LOCAL nGramosFraccion,nKilosCalculado,nPrecioVenta,nLenArray

   IF ::oME_PrecioKilo:Value==0
      IF !PreguntaGrande("NO TIENE DEFINIDO EL PRECIO x KILO PARA REALIZAR LOS CALCULOS.."+;
                   "DESEA CONTINUAR..", "Oregano-CFDI")
         ::oME_PrecioKilo:SetFocus(.T.)
         RETURN NIL
      ENDIF
   ENDIF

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
      ::oED_FechaFacturaGlobal:SetFocus(.T.)
      ::oED_FechaFacturaGlobal:Redraw()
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
                     "fecha_venta>='" + DToS( ::oED_FechaNotasVenta:Value )    +"' AND "+ ;
                     "fecha_venta<='" + DToS( ::oED_FechaNVFinal:Value )       +"' AND "+ ;
                     "folio_venta>='" + AllTrim(str(::oED_FolioInicial:Value)) +"' AND "+ ;
                     "folio_venta<='" + AllTrim(str(::oED_FolioFinal:Value))   +"' AND "+ ;
                     "tot_facturado<>tot_venta AND "+;
                     "( cuenta_conkilos='SI' OR cuenta_conkilos='S' ) ORDER BY fecha_venta,folio_venta"
      ELSE
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta>='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                     "fecha_venta<='" + DToS( ::oED_FechaNVFinal:Value ) +"' AND "+ ;
                     "tot_facturado<>tot_venta AND "+;
                     "( cuenta_conkilos='SI' OR cuenta_conkilos='S' ) ORDER BY fecha_venta,folio_venta"
      ENDIF
   ELSE
      IF ::oED_FolioInicial:Value>0 .AND. ::oED_FolioFinal:Value>0
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                     "folio_venta>='" + AllTrim(str(::oED_FolioInicial:Value)) +"' AND "+ ;
                     "folio_venta<='" + AllTrim(str(::oED_FolioFinal:Value)) +"' AND "+ ;
                     "tot_facturado<>tot_venta AND "+;
                     "( cuenta_conkilos='SI' OR cuenta_conkilos='S' ) ORDER BY fecha_venta,folio_venta"
      ELSE
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) + "' AND "+ ;
                     "tot_facturado<>tot_venta AND "+;
                     "( cuenta_conkilos='SI' OR cuenta_conkilos='S' ) ORDER BY fecha_venta,folio_venta"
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
      AvisoGrande( "NO HAY VENTAS CON LA FECHA DE VENTAS" + CRLF + DToC( ::oED_FechaNotasVenta:Value ) )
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


   ::oCbxIVAGlobal:nIndex:= 1
   ::oBevel46:lEnabled:= .F.
   ::oBtnOkFacturaGlobal:lEnabled:= .F.
   ::oBevel47:lEnabled:= .F.
   ::oBrwNotasDeVenta:lEnabled:= .F.
   ::oBrwNotasDeVenta:aArrayData:= {}
   ::oBrwPropinas:aArrayData:= {}
   ::oBrwNotasDeVenta:aCols[4]:lVisible:= .F.
   ::oBrwNotasDeVenta:aCols[7]:lVisible:= .F.

   // Tickets con factura de cliente timbrada: no entran en la global.
   hFacturados := OG_TicketsFacturados( ::oED_FechaNotasVenta:Value, ::oED_FechaNVFinal:Value )
   oSQLVentas:GoTop()
   DO WHILE !oSQLVentas:EOF()
      nTotalFacturado:= 0
      nTotalTarjeta:= 0
      nTotalEfectivo:= 0
      ++nPingServer
      IF nPingServer>30
         nResult:= MySQLPingSesionBD()
         IF AppData:oMySQLMain:cHost!=AppData:oDSOreGTouch:cHost
            nResult:= MYSQL_PING( AppData:oDSOreGTouch:Handle )
         ENDIF
         IF nResult!=0
         ENDIF
         nPingServer:= 0
      ENDIF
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
      IF oSQLVentas:tot_deliuber > 0
         oSQLVentas:skip()
         LOOP
      ENDIF
      cClaveTic := DToS( oSQLVentas:fecha_venta ) + "|" + AllTrim( hb_ValToStr( oSQLVentas:folio_venta ) )
      IF hb_HHasKey( hFacturados, cClaveTic ) .AND. hFacturados[ cClaveTic ] >= oSQLVentas:tot_venta - 0.05
         nConFactura++
         cConFactura += IIF( Empty( cConFactura ), "", ", " ) + AllTrim( hb_ValToStr( oSQLVentas:folio_venta ) )
         oSQLVentas:skip()
         LOOP
      ENDIF
      IF oSQLVentas:tot_facturado > 0
         IF oSQLVentas:tot_facturado==oSQLVentas:tot_venta
            oSQLVentas:skip()
            LOOP
         ENDIF
      ENDIF
      nPrecioVenta := ::oME_PrecioKilo:Value
      nSaldoFactura:= 0
      IF oSQLVentas:tot_facturado > 0 .AND. ;
         oSQLVentas:tot_facturado == oSQLVentas:tot_venta
      ELSE
         IF oSQLVentas:tot_tarjeta > 0

            IF oSQLVentas:tot_facturado >= oSQLVentas:tot_tarjeta
               nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_tarjeta
               nTotalTarjeta:= 0
            ELSE
               nTotalTarjeta:= oSQLVentas:tot_tarjeta - oSQLVentas:tot_facturado
               nSaldoFactura:= oSQLVentas:tot_venta - oSQLVentas:tot_facturado
            ENDIF

            nCantiKilos    := oSQLVentas:tot_tarjeta / nPrecioVenta
            nKilosEnteros  := Int( nCantiKilos )
            nKilosFraccion := nCantiKilos - nKilosEnteros
            nGramosEnteros := Int( nKilosFraccion / 0.25 )
            nGramosFraccion:= nKilosFraccion - ( nGramosEnteros * 0.25 )
            nKilosCalculado:= nKilosEnteros + ( nGramosEnteros * 0.25 )

            nTotalTarjeta:= nKilosCalculado * nPrecioVenta
            nSaldoFactura:= oSQLVentas:tot_tarjeta - nTotalTarjeta

            AAdd( ::oBrwNotasDeVenta:aArrayData, ;
                  { DToC(oSQLVentas:fecha_venta),;
                    oSQLVentas:folio_venta, ;
                    IF(oSQLVentas:tot_venta==0, ;
                       StrValueField(oSQLVentas:subtotal),;
                       StrValueField(oSQLVentas:tot_venta) ), ;
                    0, ;
                    StrValueField(oSQLVentas:tot_tarjeta), ;
                    oSQLVentas:tipo_tarjeta, ;
                    0, ;
                    StrValueField(nTotalTarjeta), ;
                    IF( nSaldoFactura<0,0,nSaldoFactura), ;
                     " ", ;
                    oSQLVentas:folio_factura, ;
                    IF( oSQLVentas:cuenta_totalkilos==NIL,0.00,oSQLVentas:cuenta_totalkilos), ;               // 12
                    oSQLVentas:cuenta_kilosxfacturar} )
         ENDIF
      ENDIF
      oSQLVentas:Skip()
   ENDDO

   ::oNE_SubTotalGlobal:Value:= 0
   ::oNE_IvaGlobal:Value:= 0
   ::oNE_TotalGlobal:Value:=0

   nLen:= Len(::oBrwNotasDeVenta:aArrayData)

    ::aSales   := AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aCredito := AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aDebito  := AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aCash    := AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aTransfer:= AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aPropinas:= AClone( ::oBrwPropinas:aArrayData )

    ::oBrwPropinas:aArrayData:= {}
    ::aBrwVentasCredito:aArrayData:= {}
    ::aBrwVentasDebito:aArrayData:= {}
    ::aBrwVentasEfectivo:aArrayData:= {}
    ::aBrwTransfer:aArrayData:= {}

   ::oFP_Cash:lEnabled:= .F.
   ::oFP_Propinas:lEnabled:= .F.
   ::oFP_Transfer:lEnabled:= .F.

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
           nIVA     := (aVentas[4]+aVentas[5])-nSubTotal
           nImporte := aVentas[4]+aVentas[5]
        ENDIF
        ::oNE_SubTotalGlobal:Value += nSubTotal
        ::oNE_IvaGlobal:Value      += nIVA
        ::oNE_TotalGlobal:Value    += nImporte
   NEXT
   Wait_Off()
   IF nConFactura > 0
      InfoGrande( "No se incluyen en la factura global " + hb_NToS( nConFactura ) + " ticket(s) que ya tienen factura de cliente timbrada:" + ;
                  CRLF + CRLF + Left( cConFactura, 400 ), "Factura global" )
   ENDIF
   ::oED_Concepto:lEnabled:= .T.
   ::oChkFacturarPorLote:lEnabled:= .T.

   IF !Empty(::oED_FechaNVFinal:Value)
      ::oED_Concepto:Value:= "Venta del "+DToC(::oED_FechaNotasVenta:Value) + " AL "+;
                             DToC(::oED_FechaNVFinal:Value )
   ENDIF

   IF ::oCbxFormaPagoGlobal:nIndex==18
      ::oRM_Ventas:nIndex:= 2
   ENDIF

   ::oED_Concepto:lEnabled:= .F.
   ::oRM_Ventas:lEnabled:= .T.
   ::oRM_Ventas:nIndex:= 0
   ::oChkFacturarPorLote:lEnabled:= .F.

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
METHOD BtnJalarKileadoDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormFacturasOG
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditDomicilioClick( oSender ) CLASS TFormFacturasOG
   ::EditarDatosCliente()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnComplementoPagosClick( oSender ) CLASS TFormFacturasOG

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
  ::oBrwFacturasMod:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDeliClick( oSender ) CLASS TFormFacturasOG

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
  ::oBrwFacturasMod:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnStatusCancelClick( oSender ) CLASS TFormFacturasOG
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
         ::oBrwFacturasMod:SetFocus(.T.)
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
   ::oBrwFacturasMod:Refresh()
   ::oBrwFacturasMod:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImportarXML2SQLClick( oSender ) CLASS TFormFacturasOG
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
   oShell:SendKeys("~")
 EndIf

RETURN lRet

//------------------------------------------------------------------------------
METHOD BtnSaveKilosClick( oSender ) CLASS TFormFacturasOG
  LOCAL oEmpresa,cSQLQuery,lNuevo,nFolioFactura,nIva,nLastFolio,nLen,aLastFolios,aFolios
  LOCAL cNombre,nPosCrlf,nCuantasVentas,nVenta,nTotFacturado,cTipoSoftware,nErrorCode,nPrecio
  LOCAL cFileVentas,cMES_ANIO ,cDirXML,cFilePropinas,aVentas,cFolios,nImporte,nSubTotal
  LOCAL cEntero,cDecimal,cImporte,cFormaPago,oSQLVentas,cFechaDeVenta,lAlerta,nRecnoMaster
  LOCAL cPeriocidad,cNumeroMes,oSQLFacturaGlobal,lNuevaFacturaGlobal,nPagesVentas,oSQLOtrosPagos

  // 4. Procesamiento por Lotes (Optimización de flujos de salida rápida)
  IF ::oChkPorKilos:lChecked
     /*
     IF ::FacturasPorLotesKilos() == NIL   // no se creo nada: se queda la lista
        RETURN .F.
     ENDIF
     */

     // Limpieza y reseteo de controles de interfaz por Lote
     ::oED_FechaNotasVenta:Value := CToD("  /  /    ")
     ::oFolderPage3:lEnabled     := .F.
     ::oBrwNotasDeVenta:Zap()
     ::oBrwPropinas:Zap()
     ::aBrwVentasCredito:aArrayData  := {}
     ::aBrwVentasDebito:aArrayData   := {}
     ::aBrwVentasEfectivo:aArrayData := {}
     ::aBrwTransfer:aArrayData       := {}
     ::oBrwPropinas:aArrayData       := {}

     ::oTabCtrl:nIndex := 1
     ::oBtnEjecutar:Click()
     ::oTimerCount:Enable()
     ::oSQLHistorico:GoBottom()
     ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )
     oSender:lEnabled := .T.
     RETURN .T.

  ENDIF

  IF ::oRM_Ventas:nIndex==0
     AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO DE LAS <NOTAS>")
     ::oRM_Ventas:SetFocus(.T.)
     RETURN .F.
  ENDIF

  IF ::oCbxFormaPagoGlobal:nIndex== 0 .OR. ::oCbxFormaPagoGlobal:Cargo=="00"
     AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO, BAJO SU CRITERIO..","Oregano Software, CFDI")
     ::oCbxFormaPagoGlobal:SetFocus(.T.)
     RETURN .F.
  ENDIF

  IF ::oCbxPeriocidad:nIndex == 0
     MsgBoxOG( "Periocidad CFDI", ;
               "Es necesario que elija una <PERIOCIDAD> para la factura global..")
     ::oCbxPeriocidad:SetFocus(.T.)
     RETURN .F.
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
  lNuevaFacturaGlobal:= .F.
  nSubTotal:= 0
  lAlerta:= .F.
  oSender:lEnabled:= .F.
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
  oSQLFacturaGlobal:nCursorType    := adOpenDynamic
  oSQLFacturaGlobal:nLockType      := adLockOptimistic
  oSQLFacturaGlobal:OPen()

  IF lNuevaFacturaGlobal
     lNuevo:= .T.
     ::oSQLEmpresas:Refresh()
     nFolioFactura:= OG_SiguienteFolio( ::oSQLEmpresas:fol_facturas, ::oSQLEmpresas:serie_factura )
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
	   oSQLFacturaGlobal:estatus         := "P"
	   oSQLFacturaGlobal:vigente         := "S"
	   oSQLFacturaGlobal:send_email      := "N"
	   oSQLFacturaGlobal:tipo_comprobante:= "I"
	   oSQLFacturaGlobal:tipo_factura    := "Global"
	   oSQLFacturaGlobal:tipo_cfdi       := "Global"
	   oSQLFacturaGlobal:tipo_consumo    := "Global"
	   oSQLFacturaGlobal:factura_deldia  := ""
	   oSQLFacturaGlobal:tipo_impuesto   := "002"
	   oSQLFacturaGlobal:metodo_pago     := "PUE"
      oSQLFacturaGlobal:regimen_receptor:= "616"
      oSQLFacturaGlobal:uso_cfdi        := "S01"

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
      oSQLFacturaGlobal:numero_anio:= ::oED_NumeroAnio:Value
   ELSE
      oSQLFacturaGlobal:numero_anio:= ::oED_NumeroAnio:Value
   ENDIF

	oSQLFacturaGlobal:fecha_factura:= ::oED_FechaFacturaGlobal:Value
	oSQLFacturaGlobal:hora_factura := ::oNE_TimeFacturaGlobal:cTime
	oSQLFacturaGlobal:fecha_venta  := ::oED_FechaNotasVenta:Value
	oSQLFacturaGlobal:fecha_pago   := ::oED_FechaNVFinal:Value
	oSQLFacturaGlobal:forma_pago   := ::oCbxFormaPagoGlobal:Cargo
	oSQLFacturaGlobal:cuenta_pago  := ""
	oSQLFacturaGlobal:condiciones_pago:= "CONTADO"
	oSQLFacturaGlobal:sumatoria    := ::oNE_SubTotalGlobal:Value
	oSQLFacturaGlobal:iva_porciento:= 0.00 // 160000
	oSQLFacturaGlobal:iva          := ::oNE_IVAGlobal:Value
	oSQLFacturaGlobal:total        := ::oNE_TotalGlobal:Value
	oSQLFacturaGlobal:total_venta  := ::oNE_TotalGlobal:Value

	oSQLFacturaGlobal:id_cliente := ::oSQLClientes:id_cliente
	oSQLFacturaGlobal:rfc_cliente:= "XAXX010101000"
   oSQLFacturaGlobal:nom_cliente:= "VENTAS AL PUBLICO EN GENERAL"
   oSQLFacturaGlobal:dom_cliente:= ::oSQLClientes:domicilio
   oSQLFacturaGlobal:num_int_cliente:= ""
   oSQLFacturaGlobal:num_ext_cliente:= ""
   oSQLFacturaGlobal:col_cliente:= ::oSQLClientes:colonia
   oSQLFacturaGlobal:loc_cliente:= ::oSQLClientes:localidad
   oSQLFacturaGlobal:mun_cliente:= ::oSQLClientes:municipio
   oSQLFacturaGlobal:edo_cliente:= ::oSQLClientes:estado
   oSQLFacturaGlobal:factura_kilos:= "S"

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
            AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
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
            AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
            :cLastError, "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      END WITH
   ENDIF
   IF ::oCbxDetalleFolios:nIndex==1
      ::oED_Concepto:Value:= "Venta"
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa   := AppData:cIDCompany
      ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
      ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
      ::oSQLDetalle:id_item      := "PUB-00"
      ::oSQLDetalle:nom_item     := "Venta"
      ::oSQLDetalle:descripcion_item:= AllTrim(::oED_DescripcionGlobal:Value)
      ::oSQLDetalle:unidad       := ""
      ::oSQLDetalle:unidad_sat   := "ACT"
      ::oSQLDetalle:clave_sat    := "01010101"
      ::oSQLDetalle:tipo_iva     := "IVA Incluido"
      ::oSQLDetalle:cantidad     := 1
      ::oSQLDetalle:iva_porciento:= 0.00
      ::oSQLDetalle:precio_descto:= 0.00
      ::oSQLDetalle:precio       := ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:precio_iva   := 0
      ::oSQLDetalle:subtotal     := ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:subtotal_coniva:= 0
      ::oSQLDetalle:total        := ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:iva_importe  := 0.00
      ::oSQLDetalle:descuento    := 0.00
      ::oSQLDetalle:subtotal_descuentos:= 0.00
      ::oSQLDetalle:Update()
   ELSE
      FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
          nPrecio  := aVentas[8]
          IF ::oCbxIVAGlobal:nIndex==2
             nSubTotal:= aVentas[8] / 1.16
             nSubTotal:= Round( nSubTotal, 2 )
             nIva     := aVentas[8] - nSubTotal
             nImporte := aVentas[8]
          ELSE
             nSubTotal:= aVentas[8]
             nIva     := 0.00
             nImporte := aVentas[8]
          ENDIF
          ::oSQLDetalle:AddNew()
          ::oSQLDetalle:id_empresa   := AppData:cIDCompany
          ::oSQLDetalle:folio_factura:= oSQLFacturaGlobal:folio_factura
          ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
          ::oSQLDetalle:id_item      := aVentas[1]+"-"+AllTrim(Str(aVentas[2]))
          ::oSQLDetalle:nom_item     := "Venta"
          ::oSQLDetalle:descripcion_item:= ""
          ::oSQLDetalle:unidad       := ""
          ::oSQLDetalle:unidad_sat   := "ACT"
          ::oSQLDetalle:clave_sat    := "01010101"
          ::oSQLDetalle:tipo_iva     := "IVA Incluido"
          ::oSQLDetalle:cantidad     := 1
          ::oSQLDetalle:iva_porciento:= 0.00
          ::oSQLDetalle:precio_descto:= 0.00
          ::oSQLDetalle:precio       := nPrecio
          ::oSQLDetalle:precio_iva   := nSubTotal
          ::oSQLDetalle:subtotal     := nSubTotal
          ::oSQLDetalle:subtotal_coniva:= nSubTotal
          ::oSQLDetalle:total        := nImporte
          ::oSQLDetalle:iva_importe  := nIva
          ::oSQLDetalle:descuento    := 0.00
          ::oSQLDetalle:subtotal_descuentos:= 0.00
          ::oSQLDetalle:Update()

          cFechaDeVenta:= DToS( CToD( aVentas[1] ) )

          cSQLQuery := "SELECT * FROM mesas_historico WHERE " + ;
                       "folio_venta='" + AllTrim( Str( aVentas[2] ) ) + "' AND " + ;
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
             IF oSQLOtrosPagos:tot_tarjetas>0
                oSQLOtrosPagos:tot_facturado:= oSQLOtrosPagos:tot_tarjetas
             ENDIF
             oSQLOtrosPagos:UpDate()
         ENDIF
         oSQLOtrosPagos:= NIL

         oSQLVentas:=NIL
         ProcessMessages()
      NEXT nn   //
   ENDIF

   nCuantasVentas:= Len( ::oBrwNotasDeVenta:aArrayData )
   cSQLQuery     := "SELECT tipo_factura FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   cTipoSoftware := AppData:oMySQLMain:QueryValue( cSQLQuery )
   nErrorCode    := 0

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
   cFileVentas:= cDirXML + "\" + ;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( oSQLFacturaGlobal:FOLIO_FACTURA ) + ".VTA"
   cFilePropinas:= cDirXML + "\" + ;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( oSQLFacturaGlobal:FOLIO_FACTURA ) + ".PRO"

   ft_SaveArr( ::oBrwNotasDeVenta:aArrayData, cFileVentas, @nErrorCode )
   ft_SaveArr( ::oBrwPropinas:aArrayData, cFilePropinas, @nErrorCode )

   IF cTipoSoftware=="OT"  // 4377
      BEGIN SEQUENCE
            AppData:oMySQLMain:BeginTrans()
            FOR nVenta:= 1 TO nCuantasVentas
                nTotFacturado:= 0
                IF ::oBrwNotasDeVenta:aArrayData[nVenta,8] > 0
                   nTotFacturado:= ::oBrwNotasDeVenta:aArrayData[nVenta,8]
                ENDIF
                ProcessMessages()
            NEXT
            AppData:oMySQLMain:CommitTrans()
      RECOVER
            AvisoGrande( "Ha ocurrido un Error en el Servidor..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
            ::oTimerCount:Enable()
            ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
            ::oFolderPage3:lEnabled:= .F.
            ::oTabCtrl:nIndex:= 1
            ::oBrwNotasDeVenta:Zap()
            ::oBrwPropinas:Zap()
            oSender:lEnabled:= .T.
            ::oBrwFacturasMod:SetFocus(.T.)
            RETURN .T.
      END SEQUENCE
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
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )

RETURN Nil

//------------------------------------------------------------------------------
METHOD ME_PrecioKiloExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   LOCAL cSQLQuery

   IF ::oME_PrecioKilo:Value>0
      cSQLQuery:= "UPDATE cat_empresas "+;
                  "SET rvoe='"+AllTrim(str(::oME_PrecioKilo:Value))+"' "+;
                  "WHERE id_empresa='" + AppData:cIDCompany + "'"

      AppData:oMySQLMain:Execute(cSQLQuery)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn8HeaderClick( oSender, nFlags, nPosX, nPosY ) CLASS TFormFacturasOG
   AvisoGrande( "Col: "+ Str(oSender:nIndex ) )
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleMainColumn5DrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormFacturasOG
   IF ::oSQLHistorico:tipo_consumo=="Cafe"
      cText:= ::oSQLDetalleMain:subtotal
   ENDIF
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
      ::oED_UsoCFDI:Value:= "P01"
      ::oED_UsoCFDI:lEnabled:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormFacturasOG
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
METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL cSQLQuery,cValor

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+oSender:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  ::oNE_FormaDePago:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL cSQLQuery,cUsoCFDI

  IF oNextCtl == ::oGB_Cancelar .OR. ;
     oNextCtl == ::oFolderPage8
     RETURN .T.
  ENDIF
  cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='"+oSender:value+"'"
  cUsoCFDI:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cUsoCFDI==NIL
     AvisoGrande("No existe el USO de CFDI en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_UsoCFDI:Value:= cUsoCFDI

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormFacturasOG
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
METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormFacturasOG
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
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL cSQLQuery,cRegimen

  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='"+oSender:value+"'"
  cRegimen:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF Empty(cRegimen)
     AvisoGrande("No existe el REGIMEN en el catalog del SAT" )
     oSender:SetFocus(.T.)
     RETURN .F.
  ENDIF
  oSender:cargo:= oSender:value
  ::oNE_RegimenReceptor:Value:= cRegimen

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IVAExit( oSender, oNextCtl ) CLASS TFormFacturasOG

   IF oSender:value> 0
      ::oCbxTipoIvaGeneral:nIndex:= 1
   ENDIF
   oSender:cargo:= oSender:value

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoIvaGeneralExit( oSender, oNextCtl ) CLASS TFormFacturasOG

   ::oCbxTipoIvaPartida:nIndex:= ::oCbxTipoIvaGeneral:nIndex
   IF ::oCbxTipoIvaGeneral:nIndex==1
      // ::oED_IVA:Value:= ::oSQLEmpresas:iva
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
METHOD ED_FolioBilleteExit( oSender, oNextCtl ) CLASS TFormFacturasOG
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
         IF ::oFolderItemsCaptura:Cargo== "Manual"
            ::oFolderItemsCaptura:nIndex:= 2
            ::oFolderPage9:lEnabled:= .T.
            ::oED_IdItem:SetFocus(.T.)
         ENDIF
         RETURN .T.
      ELSE
         RETURN .F.
      ENDIF
   ENDIF
   IF ::oFolderItemsCaptura:Cargo== "Manual"
      ::oFolderItemsCaptura:nIndex:= 2
      ::oFolderPage9:lEnabled:= .T.
      ::oED_IdItem:Value:= "CONSU-00"
      ::oED_CantidadItem:Value:= 1
      ::oED_IdItem:SetFocus(.T.)
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_TotalBilleteExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   ::oED_CostoItem:Value:= oSender:value
   ::oED_CostoItem:Cargo:= oSender:value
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
        :cInterfaz:= "OGT"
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
        AvisoGrande( "UNIDAD NO EXISTE EN EL CATALOGO DE SAT", "No existe Unidad" )
        RETURN .F.
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCapturaClick( oSender ) CLASS TFormFacturasOG
  LOCAL nFolCompra,nSubTotal,nImpTotal,nImpAuxi,nDescto1,nDescto2,nDescuentos,nNumCuenta
  LOCAL cNumCompra,nCostoReal,nFolioFactura,cSQLQuery,aItem,nIVA,oEmpresa,aLastFolios
  LOCAL nFolio,nLen,aFolios,nLastFolio,nImporte,nPrecioIVA,nTotalIVA,nISRetenido
  LOCAL cNumeroMes,cNumeroAnio,cPeriocidad,cTipoCFDI

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
  MySQLPingSesionBD()
  IF EMPTY( ::oED_IdItem:value )
     Wait_Off()
     AvisoGrande( "Es necesario que capture la Clave del Artículo..." )
     ::oED_IdItem:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_UnidadSat:Value)
     Wait_Off()
     AvisoGrande( "Es necesario que capture la Unidad según el Catalogo del SAT..." )
     ::oED_UnidadSat:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_NombreItem:Value)
     Wait_Off()
     AvisoGrande( "Es necesario que capture el nombre o descripción del Concepto..." )
     ::oED_NombreItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CostoItem:Value=0
     Wait_Off()
     AvisoGrande( "El precio del Concepto es <CERO>,por favor verifique..." )
     ::oED_CostoItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CantidadItem:Value=0
     Wait_Off()
     AvisoGrande( "El campo <Cantidad> del Concepto es <CERO>,por favor verifique..." )
     ::oED_CantidadItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oCbxTipoIvaPartida:nIndex=0
     Wait_Off()
     AvisoGrande( "Es necesario que capture el Tipo de Iva para el concepto..." )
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
     AvisoGrande("Artículo NO existe en la tabla... por favor verifique")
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
         nFolioFactura:= OG_SiguienteFolio( ::oSQLEmpresas:fol_facturas, ::oSQLEmpresas:serie_factura )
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
         ::oSQLHistorico:tipo_factura := "Clientes"
         IF ::oED_RFC:Value == "XAXX010101000"
            ::oSQLHistorico:tipo_cfdi:= "Global"
         ELSE
            ::oSQLHistorico:tipo_cfdi:= "Normal"
         ENDIF
         IF ::oCbxTipoIvaGeneral:cText=="IVA Incluido"
            IF ::oED_IVA:Value==0 .OR. Empty(::oED_IVA:Value)
               ::oED_IVA:Value:=16
               ::oED_IVA:Redraw()
            ENDIF
         ENDIF
         IF ::oED_RFC:Value=="XAXX010101000"
            cNumeroMes:= ::oCbxMesGenerico:aItems[::oCbxNumeroMes:nIndex]
            cNumeroMes:= Left( cNumeroMes,2)
            cPeriocidad:= ::oCbxPeriocidadGenerico:aItems[::oCbxPeriocidad:nIndex]
            cPeriocidad:= Left(cPeriocidad,2)
            cNumeroAnio:= AllTrim(Str(::oED_YearGenerico:Value))
         ENDIF
         ::oSQLHistorico:periocidad:=cPeriocidad
         ::oSQLHistorico:numero_anio:= cNumeroAnio
         ::oSQLHistorico:numero_mes:= cNumeroMes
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
         IF ! CandadoUUID( ::oSQLHistorico )   // no grabar sobre un CFDI timbrado (NC B00048125, 24-dic-2026)
            RETURN .F.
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
           AvisoGrande( "No se puede abrir DETALLES" )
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
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormFacturasOG
  LOCAL nSuma, nSubTotal, nDescuentos, nIva, nTotal, aItems, aDetalle, cQuery, nTotFlete, nIvaFlete
  LOCAL nFactorFlete, nFactorUtilidad, nCostoReal, nPrecioSugerido, nUtilidad

  Wait_On( "Actualizando datos en el servidor... por favor espere un momento" )
  IF ! ConnectSesionBD()
      Wait_Off()
      AvisoGrande( "LA CONEXION CON EL SERVIDOR SE PERDIO..(MySQL)", "SoftAdmin" )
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
METHOD BtnAddRecordClick( oSender ) CLASS TFormFacturasOG
  LOCAL cSQLQuery, aItems

  IF ::oFolderItemsCaptura:nIndex==1
     ::oED_FechaVenta:lEnabled:= .T.
     ::oED_FolioVenta:lEnabled:= .T.
     ::oED_FechaVenta:SetFocus(.T.)
  ELSE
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
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormFacturasOG
   LOCAL cUUID,cSQLQuery

   IF ::oBrwdetalle:nLen == 0
      RETURN NIL
   ENDIF
   ::oSQLDetalle:Delete()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormFacturasOG

   IF ::oBrwDetalle:nLen==0
      AvisoGrande("ES NECESARIO QUE TENGA UN CONCEPTO PARA MODIFICAR")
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
METHOD BtnActivarManualClick( oSender ) CLASS TFormFacturasOG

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
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormFacturasOG

   IF ::oED_FechaVenta:lEnabled
      ::oED_FechaVenta:lEnabled:= .F.
      ::oED_FolioVenta:lEnabled:= .F.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn4Edit( oSender, Value, lMultiEdit ) CLASS TFormFacturasOG

  IF ::oCbxTipoConsumo:Value == "Cafe"
     IF !::oSQLDetalle:lOnEdit() .AND. !::oSQLDetalle:lOnAppend()
        ::oSQLDetalle:Edit()
     ENDIF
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
METHOD BrwDetalleColumn4Exit( oSender, oGridEdit, oNextCtl ) CLASS TFormFacturasOG
  IF ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:UpDate()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,oSQLCliente,cID_Caja,nCuenta,cFechaVenta,oSQLPagos,nRecno
   LOCAL lEsUnaMesa,cFolios,aFolios,oSQLDetalle,nIVA,nPorCienISR,cValor
   LOCAL cNumeroMes,cPeriocidad,cNumeroAnio,cTipoCFDI

   IF ::oBrwDetalle:nLen==0
      AvisoGrande( "NO HAY DETALLE DE CONCEPTO y/o PRODUCTOS" )
      Wait_Off()
      RETURN .F.
   ENDIF

   Wait_On("Grabando factura en la base de datos..")
   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
               "id_formaspago='"+::oED_FormaDePago:value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)

   IF cValor==NIL .OR. Empty(cValor)
      Wait_Off()
      AvisoGrande("La forma de pago es un valor invalido" )
      ::oED_FormaDePago:SetFocus(.T.)
      RETURN .F.
   ENDIF

   cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
               "id_regimen='"+::oED_Regimen:Value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)

   IF cValor==NIL
      IF !Empty(::oED_Regimen:Cargo)
         ::oED_Regimen:Value:= ::oED_Regimen:Cargo
      ELSE
         Wait_Off()
         AvisoGrande("Regimen fiscal del receptor es un valor invalido", "Oregano Software")
         RETURN .F.
      ENDIF
   ENDIF

   cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
               "id_usocfdi='"+::oED_UsoCFDI:Value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF cValor==NIL
      Wait_Off()
      AvisoGrande("Uso del CFDI es un valor invalido", "Oregano Software")
      ::oED_UsoCFDI:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF ::oGB_Aceptar:Cargo=="EditRecord"
      IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Cancel()
      ENDIF
      ::oSQLHistorico:Edit()
      ::oSQLHistorico:forma_pago      := ::oED_FormaDePago:Value
      ::oSQLHistorico:metodo_pago     := ::oED_MetodoDePago:Value
      ::oSQLHistorico:tipo_impuesto   := ::oED_TipoDeImpuesto:Value
      ::oSQLHistorico:uso_cfdi        := ::oED_UsoCFDI:Value
      ::oSQLHistorico:regimen_receptor:= ::oED_Regimen:Value
      ::oSQLHistorico:condiciones_pago:= ::oED_CondicionPago:Value
      ::oSQLHistorico:periocidad      := ""
      ::oSQLHistorico:numero_mes      := StrZero( Month( Date() ), 2 )
      ::oSQLHistorico:numero_anio     := Year(Date())
      ::oSQLHistorico:iva_porciento:= ::oED_IVA:Value
      ::oSQLHistorico:fecha_factura:= ::oNE_FechaDeFactura:Value
      ::oSQLHistorico:hora_factura := Time()
      ::oSQLHistorico:id_cliente   := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:rfc_cliente  := ::oED_RFC:Value
      ::oSQLHistorico:nom_cliente  := ::oMEM_Cliente:Value
      ::oSQLHistorico:codpos_cliente:= IF(::oSQLClientes:cod_postal!=NIL,::oSQLClientes:cod_postal,"0")

      ::oSQLHistorico:dom_cliente   := IF(::oSQLClientes:domicilio!=NIL,AllTrim(::oSQLClientes:domicilio),"..")
      ::oSQLHistorico:col_cliente   := IF(::oSQLClientes:colonia!=NIL,::oSQLClientes:colonia,"..")
      ::oSQLHistorico:loc_cliente   := IF(::oSQLClientes:localidad!=NIL,::oSQLClientes:localidad,"..")
      ::oSQLHistorico:mun_cliente   := IF(::oSQLClientes:municipio!=NIL,AllTrim(::oSQLClientes:municipio),"..")
      ::oSQLHistorico:edo_cliente   := IF(::oSQLClientes:estado!=NIL,::oSQLClientes:estado,"..")
      ::oSQLHistorico:pais_cliente  := IF(::oSQLClientes:pais!=NIL,::oSQLClientes:pais,"..")
      IF ! CandadoUUID( ::oSQLHistorico )   // no grabar sobre un CFDI timbrado (NC B00048125, 24-dic-2026)
         RETURN .F.
      ENDIF
      ::oSQLHistorico:Update()
   ELSEIF ! Empty( ::oSQLHistorico:folio_factura )
      // Factura nueva (captura manual): el encabezado se creo sin forma/metodo de
      // pago ni datos fiscales y solo se grababan al editar (Erika, 2026-12-12).
      AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE facturas_historico SET forma_pago=?, metodo_pago=?, tipo_impuesto=?, " + ;
         "uso_cfdi=?, regimen_receptor=?, condiciones_pago=? " + ;
         "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? AND estatus='P'", ;
         ::oED_FormaDePago:Value, ::oED_MetodoDePago:Value, ::oED_TipoDeImpuesto:Value, ;
         ::oED_UsoCFDI:Value, ::oED_Regimen:Value, ::oED_CondicionPago:Value, ;
         ::oSQLHistorico:id_empresa, ::oSQLHistorico:folio_factura, ::oSQLHistorico:fecha_factura ) )
   ENDIF
   ::oSQLHistorico:RefreshCurrent()

   ::CalculaTotal(.T.)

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
      // Al editar no se borran los conceptos: la factura ya existia (reporte SUC05,
      // 2026-12-11: la factura quedaba en blanco). Solo se avisa.
      IF HB_ISSTRING( ::oGB_Aceptar:Cargo ) .AND. ::oGB_Aceptar:Cargo == "EditRecord"
         MsgBoxOG( "Factura incorrecta!","LOS TOTALES SALIERON EN CEROS. NO SE BORRO NINGUN CONCEPTO, REVISE LOS CONCEPTOS Y VUELVA A DAR ACEPTAR" )
      ELSE
         MsgBoxOG( "Factura incorrecta!","LOS CONCEPTOS ESTAN CEROS, VERIFIQUE POR FAVOR!" )
         WITH OBJECT ::oSQLDetalle
            :GoTop()
            DO WHILE !:Eof()
               :Delete()
               :Skip()
            ENDDO
         END WITH
      ENDIF
      RETURN NIL
   ENDIF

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

   IF ::oSQLEmpresas:tipo_factura == "OG"
      ::ActualizaMesasADS()
   ELSE
      ::ActualizaMesasTouch()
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
   Wait_Off()
   ::oToolBar:lEnabled:= .T.
   IF ::lAddChg
      ::oSQLHistorico:Refresh()
      ::oBrwFacturasMod:GoBottom()
      // ::oBrwFacturasMod:SetFocus(.T.)
      // ::oBrwFacturasMod:GoDown()
   ENDIF
   ::oSQLMesas:Close()
   ::oSQLMesas:End()
   ::oED_Regimen:Cargo:= ""
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )
   // ::oBrwFacturasMod:SetFocus(.T.)
   ::oTimerCount:Enable()   // termino la captura: el panel vuelve a actualizarse

RETURN NIL

//------------------------------------------------------------------------------
METHOD ActualizaMesasTouch() CLASS TFormFacturasOG
   LOCAL cSQLQuery,oSQLPagos,cNumeroMes,cPeriocidad,cNumeroAnio,cTipoCFDI

   cNumeroMes := StrZero( Month(Date()), 2)
   cPeriocidad:= ""
   cNumeroAnio:= Str( Year(Date()), 4)
   cTipoCFDI:= "Normal"

   IF ::oGB_Aceptar:cargo == "AddRecord"
      IF ::oCbxTipoConsumo:nIndex==1 // Consumo de Alimentos
         IF ::oED_RFC:Value=="XAXX010101000"
            cNumeroMes := ::oCbxMesGenerico:aItems[::oCbxMesGenerico:nIndex]
            cNumeroMes := Left( cNumeroMes,2)
            cPeriocidad:= ::oCbxPeriocidadGenerico:aItems[::oCbxPeriocidadGenerico:nIndex]
            cPeriocidad:= Left(cPeriocidad,2)
            IF ::oED_YearGenerico:Value==0
               ::oED_YearGenerico:Value:= Year( Date() )
            ENDIF
            cNumeroAnio:= AllTrim(Str(::oED_YearGenerico:Value))
            cTipoCFDI:= "Global"
         ENDIF
         IF ValType( ::oSQLMesas ) == "O"
            IF !Empty(::oSQLMesas:cSelect)
               IF ::oSQLMesas:RecCount()>0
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

                  // MsgStop("SE ACTUALIZO LA MESA Factura historico " + ::oSQLHistorico:folio_factura + " Factura en MESAS " + ::oSQLMesas:folio_factura )
               ENDIF
            ENDIF
         ENDIF
      ENDIF
   ELSEIF ::oGB_Aceptar:cargo == "EditRecord"
      IF OG_EsManual( ::oED_IVA:Cargo ) .OR. OG_EsManual( ::oSQLHistorico:anticipo_concepto )
         ::CalculaTotal( .T. )
      ENDIF
      IF ::oSQLHistorico:lOnEdit()
         IF ! CandadoUUID( ::oSQLHistorico )   // no grabar sobre un CFDI timbrado (NC B00048125, 24-dic-2026)
            RETURN .F.
         ENDIF
         ::oSQLHistorico:Update()
      ENDIF
      ::oGB_Aceptar:lEnabled:= .T.
   ENDIF
   ::oSQLHistorico:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
// Marca en Oregano Touch el ticket de la factura de cliente recien timbrada, para
// que ya no entre en la factura global (que toma tot_venta<>tot_facturado). La
// usan Timbrar (una) y Timbrar varias.
// - Factura completa: tot_facturado = tot_venta (diferencias de hasta 5 centavos
//   tambien) y sus formas de pago quedan facturadas, como lo hace la global.
// - Factura parcial: se suma a lo ya facturado, y se marca la forma de pago que
//   corresponde, para que la global solo tome lo que falta.
// cAviso por referencia: texto si el ticket no se pudo marcar. .F. = no se marco.
//------------------------------------------------------------------------------
METHOD ActualizaMesasTimbrado( cAviso ) CLASS TFormFacturasOG
   LOCAL oTouch := AppData:oDSOreGTouch
   LOCAL cFecha, cFolio, cFactura, aVenta, hVenta, hFila, cWhere, cCampo, cTipo := ""
   LOCAL nVenta, nFacturado, nImporte, nExtra, nId, lTodo, lOk := .F., oErr

   cAviso := ""

   // Sin conexion a Oregano Touch (cliente sin punto de venta OG en Parametros.db, o con
   // ADS) o sin venta ligada no hay mesa que marcar. Antes tronaba con NIL:QUERY despues
   // de timbrar y no salia el PDF.
   IF ValType( oTouch ) != "O" .OR. ;
      ValType( ::oSQLHistorico:fecha_venta ) != "D" .OR. Empty( ::oSQLHistorico:fecha_venta ) .OR. ;
      Val( hb_ValToStr( ::oSQLHistorico:folio_venta ) ) <= 0
      RETURN .T.
   ENDIF
   // La factura global marca sus tickets al grabarse; notas de credito y pagos no facturan.
   IF OG_Txt( ::oSQLHistorico:tipo_factura ) == "Global" .OR. ;
      OG_Txt( ::oSQLHistorico:tipo_comprobante ) == "E" .OR. ;
      OG_Txt( ::oSQLHistorico:tipo_comprobante ) == "P"
      RETURN .T.
   ENDIF

   cFecha   := DToS( ::oSQLHistorico:fecha_venta )
   cFolio   := AllTrim( hb_ValToStr( ::oSQLHistorico:folio_venta ) )
   cFactura := OG_Txt( ::oSQLHistorico:folio_factura )

   TRY
      MYSQL_PING( oTouch:Handle )
      aVenta := oTouch:QueryArrayHash( oTouch:BuildSQLSt( ;
         "SELECT id_unique AS id, tot_venta AS venta, tot_facturado AS facturado " + ;
         "FROM mesas_historico WHERE fecha_venta=? AND folio_venta=? " + ;
         "AND LEFT(sta_cobrada,7)='Cobrado'", cFecha, cFolio ) )

      IF ! HB_ISARRAY( aVenta )
         cAviso := "no se pudo consultar el ticket " + cFolio + ": " + hb_ValToStr( oTouch:cLastError )
      ELSEIF Len( aVenta ) == 0
         cAviso := "no se encontró cobrado el ticket " + cFolio + " del " + DToC( ::oSQLHistorico:fecha_venta )
      ELSE
         // Si el folio se repite ese dia, la cuenta que se importo (habitacion = id_unique).
         hVenta := aVenta[ 1 ]
         FOR EACH hFila IN aVenta
            IF AllTrim( hb_ValToStr( hFila[ "id" ] ) ) == AllTrim( hb_ValToStr( ::oSQLHistorico:habitacion ) )
               hVenta := hFila
            ENDIF
         NEXT

         nId        := hVenta[ "id" ]
         nVenta     := Round( Val( hb_ValToStr( hVenta[ "venta" ] ) ), 2 )
         nFacturado := Round( Val( hb_ValToStr( hVenta[ "facturado" ] ) ), 2 )
         // Lo facturado de la venta: el total sin la propina ni la comision.
         nImporte   := Round( Val( hb_ValToStr( ::oSQLHistorico:total ) ), 2 )
         nExtra     := Val( hb_ValToStr( ::oSQLHistorico:propina_facturada ) ) + ;
                       Val( hb_ValToStr( ::oSQLHistorico:comision_facturada ) )
         IF nExtra > 0 .AND. nExtra < nImporte
            nImporte := Round( nImporte - nExtra, 2 )
         ENDIF

         nFacturado := Round( nFacturado + nImporte, 2 )
         lTodo      := ( nFacturado >= nVenta - 0.05 )
         IF lTodo
            nFacturado := nVenta
         ENDIF

         lOk := oTouch:Execute( oTouch:BuildSQLSt( ;
            "UPDATE mesas_historico SET folio_factura=?, tipo_factura='Cliente', tot_facturado=" + ;
            IIF( lTodo, "tot_venta", AllTrim( Str( nFacturado, 14, 2 ) ) ) + ;
            " WHERE id_unique=? AND fecha_venta=? AND folio_venta=?", ;
            cFactura, nId, cFecha, cFolio ) )

         IF ! lOk
            cAviso := "no se pudo marcar el ticket " + cFolio + ": " + hb_ValToStr( oTouch:cLastError )
         ELSE
            // Formas de pago del ticket.
            cWhere := " WHERE fecha_venta=? AND folio_venta=? AND folio_unique=?"
            IF lTodo
               lOk := oTouch:Execute( oTouch:BuildSQLSt( ;
                  "UPDATE mesas_formas_pago SET tot_facturado = CASE WHEN tot_efectivo > 0 THEN tot_efectivo " + ;
                  "WHEN tot_tarjetas > 0 THEN tot_tarjetas WHEN tot_transfer > 0 THEN tot_transfer " + ;
                  "ELSE tot_facturado END" + cWhere, cFecha, cFolio, nId ) )
            ELSE
               cCampo := ""
               DO CASE
               CASE OG_Txt( ::oSQLHistorico:forma_pago ) == "01"
                  cCampo := "tot_efectivo"
               CASE OG_Txt( ::oSQLHistorico:forma_pago ) == "03"
                  cCampo := "tot_transfer"
               CASE OG_Txt( ::oSQLHistorico:forma_pago ) == "04"
                  cCampo := "tot_tarjetas"
                  cTipo  := " AND tipo_tarjeta='Credito'"
               CASE OG_Txt( ::oSQLHistorico:forma_pago ) == "28"
                  cCampo := "tot_tarjetas"
                  cTipo  := " AND tipo_tarjeta='Debito'"
               ENDCASE
               IF ! Empty( cCampo )
                  // Una sola forma de pago, primero la del mismo importe.
                  lOk := oTouch:Execute( oTouch:BuildSQLSt( ;
                     "UPDATE mesas_formas_pago SET tot_facturado=LEAST(" + cCampo + ",COALESCE(tot_facturado,0)+" + ;
                     AllTrim( Str( nImporte, 14, 2 ) ) + ")" + cWhere + " AND " + cCampo + ">COALESCE(tot_facturado,0)" + cTipo + ;
                     " ORDER BY ABS(" + cCampo + "-COALESCE(tot_facturado,0)-" + AllTrim( Str( nImporte, 14, 2 ) ) + ") LIMIT 1", ;
                     cFecha, cFolio, nId ) )
               ENDIF
            ENDIF
            IF ! lOk
               cAviso := "el ticket " + cFolio + " se marcó, pero no su forma de pago: " + hb_ValToStr( oTouch:cLastError )
            ENDIF
         ENDIF
      ENDIF
   CATCH oErr
      lOk    := .F.
      cAviso := "error al marcar el ticket " + cFolio + ": " + hb_ValToStr( oErr:Description )
   END TRY

   OG_LogVarias( "Factura " + cFactura + ": " + IIF( Empty( cAviso ), "ticket " + cFolio + " marcado (facturado " + ;
                 AllTrim( Str( nFacturado, 14, 2 ) ) + " de " + AllTrim( Str( nVenta, 14, 2 ) ) + ")", cAviso ) )

RETURN lOk

//------------------------------------------------------------------------------
METHOD ActualizaMesasADS() CLASS TFormFacturasOG
   LOCAL cSQLQuery,cID_Caja,nCuenta,cFechaVenta

   cID_Caja:= ::aCajas[::oCbxCajas:nIndex, 1]
   nCuenta := ::oED_FolioVenta:Value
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
            IF ventasfac->SALDO_FAC>0
               IF ::oED_TotalVentaOG:Value > ventasfac->SALDO_FAC
                  AvisoGrande( "LA CANTIDAD A FACTURAR REBASA EL SALDO POR FACTURAR..")
                  RETURN .F.
               ELSE
                  IF ventasfac->SALDO_FAC > ::oED_TotalVentaOG:Value
                     ventasfac->SALDO_FAC:= ventasfac->SALDO_FAC - ::oED_TotalVentaOG:Value
                  ELSE
                     ventasfac->SALDO_FAC:= ::oED_TotalVentaOG:Value
                  ENDIF
               ENDIF
            ELSE
               ventasfac->SALDO_FAC:= ::oED_TotalVentaOG:Value
            ENDIF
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

RETURN Nil

//------------------------------------------------------------------------------
METHOD GB_AceptarDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormFacturasOG
   AvisoGrande( "UN SOLO CLICK o UN <ENTER> ES SUFICIENTE..", "CUAL ES LA PRISA..")
RETURN Nil

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormFacturasOG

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
   // ::oBtnImportarVenta:lEnabled := .F.
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   ::oBrwFacturasMod:SetFocus(.T.)
   ::oBrwFacturasMod:GoRight()
   ::oTimerCount:Enable()   // termino la captura: el panel vuelve a actualizarse

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_FolioVentaExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   LOCAL lReturn,nCuenta,cSQLQuery

   ::lExisteVenta := .F.
   ::oED_FechaVenta:Redraw()
   IF ( oNextCtl == ::oED_FechaVenta ) .OR. ;
      ( oNextCtl == ::oCbxTipoConsumo ) .OR. ;
      ( oNextCtl == ::oCbxCajas ) .OR. ;
      ( oNextCtl == ::oGB_Cancelar ) .OR. ;
      ( oNextCtl == ::oED_FormaDePago ) .OR. ;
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
         ENDIF
         ::oED_TotalVentaOG:SetFocus(.T.)
         RETURN lReturn
      ELSE
         IF ::oBrwDetalle:oDataSet:RecCount() > 0
            cSQLQuery:= "DELETE FROM facturas_detalle WHERE " + ;
                        "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                        "folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                        "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
            AppData:oMySQLMain:Execute(cSQLQuery)
            ::oBrwDetalle:oDataSet:Refresh()
            ::oBrwDetalle:Refresh()
         ENDIF
         lReturn := ::ImportarTotalOGTouch()
         ::lExisteVenta := lReturn
         IF ::lExisteVenta
            ::oBtnImportarVenta:lEnabled:= .T.
            ::oED_TotalVentaOG:SetFocus(.T.)
            RETURN .T.
         ELSE
            RETURN .F.
         ENDIF
      ENDIF
   ENDIF

RETURN .F.

//------------------------------------------------------------------------------
METHOD ImportarTotalOGTouch( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,oSQLClaves,lRefacturar,cPassword,cKeyWord,nReglon
   LOCAL oSQLPagos,lPedirFormaPago,nFacturar,nSaldoIndex,nTotFacturado,nTotVenta
   LOCAL lFacturaSaldo,oSQLEmitidas,nLenFields,nPosField,nField,cNameField,nResult
   LOCAL lAutorizar,cConcepto,nPropina,nComision,aTotales,cValor,cFormaDePago,oSQLAuxiliar

   nResult:= MYSQL_PING( AppData:oDSOreGTouch:Handle )
   IF nResult!=0
      AvisoGrande( "La conexión con el servidor se perdio.. se cerrará")
      RETURN .F.
   ENDIF
   Wait_On("Buscando nota de venta.. por favor espere")
   cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "' AND "+ ;
                "folio_venta='" + HB_NToS(::oED_FolioVenta:Value) + "' AND " + ;
                "left(sta_cobrada,7)='Cobrado'"

   ::oSQLMesas:= AppData:oDSOreGTouch:Query(cSQLQuery)
   ::oSQLMesas:nCursorLocation:= adUseClient
   ::oSQLMesas:nCursorType:= adOpenDynamic
   ::oSQLMesas:nLockType:= adLockOptimistic
   ::oSQLMesas:Open()
   IF ::oSQLMesas:RecCount()== 0
      Wait_Off()
      OG_AvisoFolioNoExiste( HB_NToS(::oED_FolioVenta:Value), ::oED_FechaVenta:Value )
      RETURN .F.
   ENDIF
   IF ::oSQLMesas:STA_VENTA!= "COBRADA" .AND. ::oSQLMesas:STA_VENTA!= "EFECTIVO"
      Wait_Off()
      AvisoGrande("LA CUENTA NO HA SIDO COBRADA, ES NECESARIO PRIMERO CERRAR LA CUENTA","CFDI 4.0")
      RETURN .F.
   ENDIF
   nTotFacturado:= ::oSQLMesas:TOT_FACTURADO
   nTotVenta    := ::oSQLMesas:TOT_VENTA
   IF ::oSQLMesas:TOT_FACTURADO == ::oSQLMesas:TOT_VENTA
      Wait_Off()
      IF PreguntaGrandeNo( "La Venta de Oregano-Gourmet ya se encuentra facturada"+CRLF+;
                   "en su Totalidad, Desea ReFacturar la Cuenta"+CRLF+;
                   "Fecha: "     + DToC(::oSQLMesas:FECHA_VENTA)+ ;
                   " Folio: "    + HB_NToS(::oSQLMesas:FOLIO_VENTA)+ ;
                   " Facturado: " + HB_NToS(::oSQLMesas:TOT_FACTURADO)+;
                   " Venta: "    + HB_NToS(::oSQLMesas:TOT_VENTA),;
                   "CFDI-OreganoGourmet")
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
         RETURN .F.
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
            Wait_Off()
            RETURN .T.
         ELSE
            IF ! ::SeguirFacturandoSaldo(@nFacturar)
               ::oED_RFC:SetFocus(.T.)
               Wait_Off()
               RETURN .F.
            ELSE
               Wait_Off()
               RETURN .T.
            ENDIF
         ENDIF
         nPropina:= 0
         ::oED_TotalVentaOG:Value:= nFacturar
         ::oED_TotalVentaOG:Refresh()
         Wait_Off()
         RETURN .T.
      ELSE
         lRefacturar:= .T.
      ENDIF
   ENDIF
   ::oED_TotalFacturado:Value:= ::oSQLMesas:TOT_FACTURADO
   ::oED_TotalVentaOG:Value  := ::oSQLMesas:TOT_VENTA - ::oSQLMesas:TOT_FACTURADO
   ::oED_TotalVentaOG:Cargo  := ::oSQLMesas:TOT_VENTA
   ::oED_TotalVentaOG:Refresh()
   IF ::oSQLEmpresas:facturar_propinas=="SI"
      ::oED_PropinaDeTarjeta:lEnabled:= .F.
      ::oED_PropinaDeTarjeta:Value:= 0 // ::oSQLMesas:propina_tarjeta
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
                        AvisoGrande( "NO SE PUDO REGISTRAR LA FORMA DE PAGO.. VUELVA A TECLEAR EL FOLIO DE VENTA..", "Oregano CFDI")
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
         AvisoGrande( "NO SE PUDO REGISTRAR LA FORMA DE PAGO.. VUELVA A TECLEAR EL FOLIO DE VENTA..", "Oregano CFDI")
         RETURN .F.
      ENDIF
      ::oED_FormaDePago:Value:= cFormaDePago
   ENDIF
   ::aFolioVenta:= {::oED_FechaVenta:Value,::oED_FolioVenta:Value }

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
METHOD ED_PropinaDeTarjetaExit( oSender, oNextCtl ) CLASS TFormFacturasOG
    ::oED_TotalMasPropinas:Value:= ::oED_TotalVentaOG:Value+::oED_PropinaDeTarjeta:Value+;
                                   ::oED_ComisionTarjeta:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ComisionTarjetaExit( oSender, oNextCtl ) CLASS TFormFacturasOG
    ::oED_TotalMasPropinas:Value:= ::oED_TotalVentaOG:Value+::oED_PropinaDeTarjeta:Value+;
                                   ::oED_ComisionTarjeta:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImportarVentaClick( oSender ) CLASS TFormFacturasOG
   LOCAL lExisteVenta,xValorRet,cSQLQuery,cValor

   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
               "id_formaspago='"+::oED_FormaDePago:value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF cValor==NIL .OR. Empty(cValor)
      AvisoGrande("La forma de pago es un valor invalido"+CRLF+;
              "se regresará al folio de venta y presione <ENTER> de  nuevo"+CRLF+;
              "para que se detecte la forma en que se cobro el ticket de venta")
      ::oED_FolioVenta:SetFocus(.T.)
      RETURN .F.
   ENDIF

   cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
               "id_usocfdi='"+::oED_UsoCFDI:Value+"'"
   xValorRet:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF xValorRet==NIL
      AvisoGrande("Uso del CFDI es un valor invalido", "Oregano Software")
      ::oED_UsoCFDI:SetFocus(.T.)
      RETURN .F.
   ENDIF
   cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
               "id_regimen='"+::oED_Regimen:Value+"'"

   xValorRet:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF xValorRet==NIL
      AvisoGrande("Regimen fiscal del receptor es un valor invalido", "Oregano Software")
      ::oED_Regimen:SetFocus(.T.)
      RETURN .F.
   ENDIF

   IF ::oED_TotalMasPropinas:Value == 0 .OR. Empty(::oED_TotalMasPropinas:Value)
      AvisoGrande("ES NECESARIO QUE LA SUMA MAYOR QUE CERO", "Oregano Software")
      ::oED_TotalVentaOG:SetFocus(.T.)
   ENDIF

   IF Empty(::oED_TotalVentaOG:Value) .OR. (::oED_TotalVentaOG:Value==0)
      xValorRet:= ::oED_FolioVenta:OnExit(::oED_FolioVenta,oSender )
      IF ValType( xValorRet)="L"
         IF !xValorRet
            ::oED_TotalVentaOG:SetFocus(.T.)
            RETURN .F.
         ENDIF
      ENDIF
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
   ::oBrwDetalle:PostMsg( WM_SETFOCUS )
   ::oBrwDetalle:SetFocus(.T.)
   ::oBrwDetalle:ColAtPos(2)
   oSender:lEnabled:= .F.

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImportarVentasOGTouch( oSender ) CLASS TFormFacturasOG
   LOCAL cSQLQuery,nIVA,nTotFacturado,xTimeOut,nFolioFactura,cID_Caja
   LOCAL cTiempo,aDetalle,cSalida,cFechaVenta,nCuenta,oSQLVentasOG,oSQLMesasH

   Wait_On( "Grabando detalle de la Factura.." )
   cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
               "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "' AND "+ ;
               "folio_venta='" + AllTrim( Str(::oED_FolioVenta:Value) ) + "' AND " + ;
               "left(sta_cobrada,7)='Cobrado'"
   WITH OBJECT ::oSQLMesas
        :Close()
   END WITH
   WITH OBJECT ::oSQLMesas
      :oDataSource:= AppData:oDSOreGTouch
      :cSelect:= cSQLQuery
      :lOpen := .T.           //CARLOS730816
   END WITH
   WITH OBJECT ::oSQLDetalle
       :Close()
   END WITH
   WITH OBJECT ::oSQLDetalle
       :oDataSource:= AppData:oMySQLMain
       :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                  "FROM facturas_detalle AS detalle " + ;
                  "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                  "WHERE '0'"
       :lOpen:= .T.
   END WITH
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
            AvisoGrande( "NO EXISTEN PRODUCTOS EN LA NOTA VENTA.., POR FAVOR VERIFIQUE EL FOLIO", "OreganoGoourmet" )
            RETURN .F.
         ENDIF

         ::oSQLDetalle:Close()
         WITH OBJECT ::oSQLDetalle
              :oDataSource := AppData:oMySQLMain
              :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                           "FROM facturas_detalle AS detalle " + ;
                           "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                           "WHERE detalle.id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                           "detalle.fecha_factura='"     + DToS(::oED_FechaVenta:Value) + "' AND "+;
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
            AvisoGrande( "NO EXISTEN PRODUCTOS EN LA NOTA VENTA.., POR FAVOR VERIFIQUE EL FOLIO", "OreganoGoourmet" )
            RETURN .F.
         ENDIF
         ::oSQLDetalle:Close()
         WITH OBJECT ::oSQLDetalle
              :oDataSource := AppData:oMySQLMain
              :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                           "FROM facturas_detalle AS detalle " + ;
                           "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                           "WHERE detalle.id_empresa='" + AppData:cIDCompany + "' AND " + ;
                           "detalle.fecha_factura='"    + DToS(::oED_FechaVenta:Value) + "' AND "+;
                           "detalle.folio_factura='"    + AllTrim(str(::oNE_NumeroDeFactura:Value)) + "' ORDER BY id_empresa,folio_factura"
              :lOpen := .T.
         END WITH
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
                        AvisoGrande("EL PRODUCTO NO TIENE CLAVE DEL S.A.T.")
                        ::oSQLItems:End()
                        ::oSQLDetalle:End()
                        oSQLDetalleCafe:End()
                        RETURN .F.
                     ENDIF
                     IF Empty(::oSQLItems:nombre_sat)
                        Wait_Off()
                        AvisoGrande("EL PRODUCTO NO TIENE CONCEPTO O NOMBRE DEL S.A.T.")
                        ::oSQLItems:End()
                        ::oSQLDetalle:End()
                        oSQLDetalleCafe:End()
                        RETURN .F.
                     ENDIF
                  ENDIF
               ENDIF
            ENDIF
            oSQLDetalleCafe:Skip()
         ENDDO
      ENDIF
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                 "FROM facturas_detalle AS detalle " + ;
                 "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                 "detalle.fecha_factura='" + DToS( ::oNE_FechaDeFactura:Value) + "' AND "+;
                 "detalle.folio_factura='" + AllTrim(::oNE_NumeroDeFactura:value) + "' ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
   END WITH
   Wait_Off()
   OG_RetencionISRAutomatica( Self )
   ::CalculaTotal( .T. )

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarConsumoOGTouch() CLASS TFormFacturasOG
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
   WITH OBJECT ::oSQLDetalle
        :Close()
   END WITH
   IF ::oGB_Aceptar:Cargo == "AddRecord"
      ::oSQLEmpresas:refresh()
      nFolioFactura:= OG_SiguienteFolio( ::oSQLEmpresas:fol_facturas, ::oSQLEmpresas:serie_factura )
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
      ::oSQLHistorico:id_empresa   := AppData:cIDCompany
      ::oSQLHistorico:folio_factura:= ::oNE_NumeroDeFactura:Value
      ::oSQLHistorico:fecha_factura:= ::oNE_FechaDeFactura:Value
      ::oSQLHistorico:hora_factura := Time()
      ::oSQLHistorico:id_cliente   := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:rfc_cliente  := ::oED_RFC:Value
      ::oSQLHistorico:nom_cliente  := ::oMEM_Cliente:Value
      ::oSQLHistorico:estatus      := "P"
      ::oSQLHistorico:send_email   := "N"
      ::oSQLHistorico:vigente      := "S"
	   ::oSQLHistorico:tipo_factura := "Clientes"
      ::oSQLHistorico:tipo_cfdi    := "Normal"
      ::oSQLHistorico:forma_pago      := ::oED_FormaDePago:Value
      ::oSQLHistorico:metodo_pago     := ::oED_MetodoDePago:Value
      ::oSQLHistorico:tipo_impuesto   := ::oED_TipoDeImpuesto:Value
      ::oSQLHistorico:uso_cfdi        := ::oED_UsoCFDI:Value
      ::oSQLHistorico:regimen_receptor:= ::oED_Regimen:Value
      ::oSQLHistorico:condiciones_pago:= ::oED_CondicionPago:Value
      ::oSQLHistorico:iva_porciento   := ::oED_IVA:Value
      ::oSQLHistorico:periocidad      := ""
      ::oSQLHistorico:numero_mes      := StrZero( Month( Date() ), 2 )
      ::oSQLHistorico:numero_anio     := Str( Year(Date()),4 )
      IF ::oSQLHistorico:FieldExist("fecha_pago")
         ::oSQLHistorico:fecha_pago   := Date()
      ENDIF
      IF ::oSQLHistorico:FieldExist("dias_credito")
         ::oSQLHistorico:dias_credito := 0
      ENDIF
      /*
      DO CASE
         CASE ::oCbxTipoComprobante:nIndex==1
              ::oSQLHistorico:tipo_comprobante:= "I"
         CASE ::oCbxTipoComprobante:nIndex==2
              ::oSQLHistorico:tipo_comprobante:= "E"
         CASE ::oCbxTipoComprobante:nIndex==3
              ::oSQLHistorico:tipo_comprobante:= "T"
         CASE ::oCbxTipoComprobante:nIndex==4
              ::oSQLHistorico:tipo_comprobante:= "N"
         CASE ::oCbxTipoComprobante:nIndex==5
              ::oSQLHistorico:tipo_comprobante:= "P"
      ENDCASE
      */
	   ::oSQLHistorico:tipo_consumo:= "Consumo"
      ::oSQLHistorico:serie:= IF( ( ::oSQLEmpresas:serie_factura!=NIL .AND. ;
                                    !Empty(::oSQLEmpresas:serie_factura) ), ;
                                    ::oSQLEmpresas:serie_factura, "" )
      ::oSQLHistorico:factura_deldia:= ""
      ::oSQLHistorico:propina_venta := ::oED_PropinaDeTarjeta:Value
      ::oSQLHistorico:propina_facturada := ::oED_PropinaDeTarjeta:Value
      ::oSQLHistorico:comision_facturada:= ::oED_ComisionTarjeta:Value
      ::oSQLHistorico:fecha_venta:= ::oED_FechaVenta:Value
      ::oSQLHistorico:folio_venta:= ::oED_FolioVenta:Value
      ::oSQLHistorico:total_venta:= ::oED_TotalVentaOG:Value
      ::oSQLHistorico:clave_caja := GetComputerName()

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
      IF ! CandadoUUID( ::oSQLHistorico )   // no grabar sobre un CFDI timbrado (NC B00048125, 24-dic-2026)
         RETURN .F.
      ENDIF
      ::oSQLHistorico:Update()
      ::nRecnoHistorico:= ::oSQLHistorico:Recno()
      ::oSQLHistorico:RefreshCurrent()
      ::oED_FolioVenta:Cargo:= { ::oED_FechaVenta:Value, ;
                                 ::oED_FolioVenta:Value, ;
                                 ::oNE_FechaDeFactura:Value, ;
                                 ::oNE_NumeroDeFactura:Value, ;
                                 ::oED_TotalVentaOG:Value }
      ::oSQLDetalle:Close()
      WITH OBJECT ::oSQLDetalle
           :oDataSource := AppData:oMySQLMain
           :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                       "FROM facturas_detalle AS detalle " + ;
                       "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                       "WHERE detalle.id_empresa='0' ORDER BY id_empresa,folio_factura"
           :lOpen := .T.
      END WITH
   ELSE
      ::oSQLDetalle:Close()
      WITH OBJECT ::oSQLDetalle
           :oDataSource := AppData:oMySQLMain
           :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                        "FROM facturas_detalle AS detalle " + ;
                        "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                        "WHERE " + ;
                        "detalle.fecha_factura='" + DToS(::oNE_FechaDeFactura:Value) + "' AND "+;
                        "detalle.folio_factura='" + ::oNE_NumeroDeFactura:Value + "' ORDER BY id_empresa,folio_factura"
           :lOpen := .T.
      END WITH
   ENDIF
   WITH OBJECT ::oSQLItems
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM cat_articulos WHERE id_item='CONSU-00'"
        :lOpen:= .T.
   END
   ::SetFocus(.T.)
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa   := AppData:cIDCompany
   ::oSQLDetalle:folio_factura:= ::oNE_NumeroDeFactura:Value
   ::oSQLDetalle:fecha_factura:= ::oNE_FechaDeFactura:Value

   ::oSQLDetalle:id_item   := ::oSQLItems:id_item
   ::oSQLDetalle:nom_item  := ::oSQLItems:nombre_item
   ::oSQLDetalle:unidad    := ::oSQLItems:unidad
   ::oSQLDetalle:unidad_sat:= ::oSQLItems:unidad_sat
   ::oSQLDetalle:clave_sat := ::oSQLItems:clave_sat
   ::oSQLDetalle:cantidad  := 1
   //:aItems:= { "IVA Incluido", "Sin IVA" }
   IF ::oCbxTipoIvaGeneral:nIndex==2 .OR. ::oCbxTipoIvaGeneral:nIndex==0 // SIN IVA
      ::oSQLDetalle:tipo_iva  := "Sin IVA"
      ::oSQLDetalle:precio    := ::oED_TotalMasPropinas:value
      ::oSQLDetalle:precio_iva:= ::oED_TotalMasPropinas:value
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:descto1      := 0
      ::oSQLDetalle:descuento    := 0
      ::oSQLDetalle:subtotal     := ::oED_TotalMasPropinas:value
      ::oSQLDetalle:subtotal_descuentos:= 0
      ::oSQLDetalle:subtotal_coniva    := ::oED_TotalMasPropinas:value
      ::oSQLDetalle:iva_porciento      := IF( ::oED_IVA:Value>0,::oED_IVA:Value/100,0)
      ::oSQLDetalle:iva_importe        := 0
      ::oSQLDetalle:total              := ::oED_TotalMasPropinas:value
   ELSEIF ::oCbxTipoIvaGeneral:nIndex==1  // IVA INCLUIDO
      nIVA:=  1 + ( ::oED_IVA:value / 100 )
      nPrecioIVA:= ::oED_TotalMasPropinas:value / nIVA
      nPrecioIVA:= Round( nPrecioIVA, 2 )
      nTotalIVA:= ::oED_TotalMasPropinas:Value - nPrecioIVA
      ::oSQLDetalle:tipo_iva     := "IVA Incluido"
      ::oSQLDetalle:precio       := ::oED_TotalMasPropinas:value
      ::oSQLDetalle:precio_iva   := nPrecioIVA
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:descto1      := 0
      ::oSQLDetalle:descuento    := 0
      ::oSQLDetalle:subtotal     := ::oED_TotalMasPropinas:value
      ::oSQLDetalle:subtotal_descuentos:= 0
      ::oSQLDetalle:subtotal_coniva:= nPrecioIVA
      ::oSQLDetalle:iva_porciento  := ::oED_IVA:value
      ::oSQLDetalle:iva_importe    := nTotalIVA
      ::oSQLDetalle:total          := ::oED_TotalMasPropinas:value
   ENDIF
   ::oSQLDetalle:habitacion      := ::oED_FolioVenta:Value
   ::oSQLDetalle:matricula_alumno:= "Consumo"
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalleTouch(oSQLDetalleCafe,nCuantos) CLASS TFormFacturasOG
//------------------------------------------------------------------------------
   LOCAL cSQLQuery,nIVA,nImporte,cFolioFactura,lHayProducto,aReglones
   LOCAL nPrecioIVA,nFolioFactura,nLastFolio,aLastFolios,aFolios,nLen,aUnidades,oSQLItemSAT
   LOCAL lExisteItem,nCantidad

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF

   ::oSQLEmpresas:refresh()
   IF ::oGB_Aceptar:Cargo == "AddRecord"

      nFolioFactura:= OG_SiguienteFolio( ::oSQLEmpresas:fol_facturas, ::oSQLEmpresas:serie_factura )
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
      ::oSQLHistorico:id_empresa   := AppData:cIDCompany
      ::oSQLHistorico:folio_factura:= ::oNE_NumeroDeFactura:Value
      ::oSQLHistorico:fecha_factura:= ::oNE_FechaDeFactura:Value
      ::oSQLHistorico:hora_factura := Time()
      ::oSQLHistorico:id_cliente   := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:rfc_cliente  := ::oED_RFC:Value
      ::oSQLHistorico:nom_cliente  := ::oMEM_Cliente:Value
      ::oSQLHistorico:estatus      := "P"
      ::oSQLHistorico:send_email   := "N"
      ::oSQLHistorico:vigente      := "S"
	   ::oSQLHistorico:tipo_factura := "Clientes"
      ::oSQLHistorico:tipo_cfdi    := "Normal"
      ::oSQLHistorico:forma_pago      := ::oED_FormaDePago:Value
      ::oSQLHistorico:metodo_pago     := ::oED_MetodoDePago:Value
      ::oSQLHistorico:tipo_impuesto   := ::oED_TipoDeImpuesto:Value
      ::oSQLHistorico:uso_cfdi        := ::oED_UsoCFDI:Value
      ::oSQLHistorico:regimen_receptor:= ::oED_Regimen:Value
      ::oSQLHistorico:condiciones_pago:= ::oED_CondicionPago:Value
      ::oSQLHistorico:iva_porciento   := ::oED_IVA:Value
      ::oSQLHistorico:periocidad      := ""
      ::oSQLHistorico:numero_mes      := StrZero( Month( Date() ), 2 )
      ::oSQLHistorico:numero_anio     := Str( Year(Date()),4 )
      IF ::oSQLHistorico:FieldExist("fecha_pago")
         ::oSQLHistorico:fecha_pago   := Date()
      ENDIF
      IF ::oSQLHistorico:FieldExist("dias_credito")
         ::oSQLHistorico:dias_credito := 0
      ENDIF
	   ::oSQLHistorico:tipo_consumo:= "Cafe"
      ::oSQLHistorico:serie:= IF( ( ::oSQLEmpresas:serie_factura!=NIL .AND. ;
                                    !Empty(::oSQLEmpresas:serie_factura) ), ;
                                    ::oSQLEmpresas:serie_factura, "" )
      ::oSQLHistorico:factura_deldia:= ""
      ::oSQLHistorico:propina_venta := ::oED_PropinaDeTarjeta:Value
      ::oSQLHistorico:propina_facturada := ::oED_PropinaDeTarjeta:Value
      ::oSQLHistorico:comision_facturada:= ::oED_ComisionTarjeta:Value
      ::oSQLHistorico:fecha_venta:= ::oED_FechaVenta:Value
      ::oSQLHistorico:folio_venta:= ::oED_FolioVenta:Value
      ::oSQLHistorico:total_venta:= ::oED_TotalVentaOG:Value
      ::oSQLHistorico:clave_caja := GetComputerName()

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
      IF ! CandadoUUID( ::oSQLHistorico )   // no grabar sobre un CFDI timbrado (NC B00048125, 24-dic-2026)
         RETURN .F.
      ENDIF
      ::oSQLHistorico:Update()
      ::nRecnoHistorico:= ::oSQLHistorico:Recno()
      ::oED_FolioVenta:Cargo:= { ::oED_FechaVenta:Value, ;
                                 ::oED_FolioVenta:Value, ;
                                 ::oNE_FechaDeFactura:Value, ;
                                 ::oNE_NumeroDeFactura:Value, ;
                                 ::oED_TotalVentaOG:Value }

   ENDIF
   cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
               "id_unidad='"+AllTrim(::oSQLItems:unidad_sat)+ "'"
   aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)

   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa   := AppData:cIDCompany
   ::oSQLDetalle:folio_factura:= ::oNE_NumeroDeFactura:Value
   ::oSQLDetalle:fecha_factura:= ::oNE_FechaDeFactura:Value
   ::oSQLDetalle:id_item      := ::oSQLItems:id_producto
   ::oSQLDetalle:nom_item     := ::oSQLItems:nombre_sat
   ::oSQLDetalle:unidad_sat   := ::oSQLItems:unidad_sat
   ::oSQLDetalle:clave_sat    := ::oSQLItems:clave_sat
   ::oSQLDetalle:unidad       := ::oSQLItems:unidad
   ::oSQLDetalle:tipo_iva     := "Sin IVA"
   ::oSQLDetalle:cantidad     := oSQLDetalleCafe:CANTIDAD
   ::oSQLDetalle:precio       := oSQLDetalleCafe:PRECIO_UNITARIO
   ::oSQLDetalle:subtotal     := ( oSQLDetalleCafe:PRECIO_VENTA * oSQLDetalleCafe:CANTIDAD )
   ::oSQLDetalle:total        := ( oSQLDetalleCafe:PRECIO_VENTA * oSQLDetalleCafe:CANTIDAD )
   ::oSQLDetalle:precio_iva   := oSQLDetalleCafe:PRECIO_UNITARIO
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:descto1      := 0
   ::oSQLDetalle:descuento    := 0
   ::oSQLDetalle:subtotal_descuentos:= 0
   ::oSQLDetalle:subtotal_coniva:= 0
   ::oSQLDetalle:iva_importe    := 0
   ::oSQLDetalle:habitacion     := ::oED_FolioVenta:Value
   ::oSQLDetalle:matricula_alumno:= "Detalle"
   ::oSQLDetalle:habitacion      := ::oED_FolioVenta:Value
   ::oSQLDetalle:matricula_alumno:= "Detalle"
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnImportarVentaDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormFacturasOG
   AvisoGrande( "UN SOLO CLICK o UN <ENTER> ES SUFICIENTE..", "CUAL ES LA PRISA..")
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOtroFolioClick( oSender ) CLASS TFormFacturasOG

   IF ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Update()
   ENDIF
   IF !::oSQLHistorico:lOnEdit()
   ENDIF
   // ::oBtnImportarVenta:lEnabled := .F.
   ::oED_FolioVenta:lEnabled:= .T.
   ::oED_FechaVenta:lEnabled:= .T.
   ::oED_FolioVenta:Value:= 0
   ::oED_FolioVenta:Redraw()
   ::oED_FolioVenta:lFocused:= .T.
   ::oED_TotalVentaOG:Value:= 0.00
   ::oED_FolioVenta:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CantidadItemExit( oSender, oNextCtl ) CLASS TFormFacturasOG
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

METHOD ED_CostoItemExit( oSender, oNextCtl ) CLASS TFormFacturasOG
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
METHOD ED_ISRpartidaExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL nRetenISR,nImporte,nIva,nSubTotal,cEntero,cDecimal,cImporte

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
     AvisoGrande( "Para calcular el ISR es necesario desglosar el IVA", "OreganoGourmet")
     ::oED_IVA:SetFocus()
     RETURN .T.
  ENDIF
  ::oED_ISRporRetener:Value:= 0
  IF ::oED_ISRpartida:Value > 0
     nImporte:= ::oED_CostoItem:Value / 1.1475
     nImporte:= nImporte
     /*
     cImporte:= AllTrim(Str(nImporte))
     cEntero := SubStr( cImporte, 1, At( ".", cImporte )-1 )
     cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
     cImporte:= cEntero+"."+cDecimal
     nImporte:= val(cImporte)
     */
     ::oED_CostoItem:Value:= nImporte   // Actualiza el precio
     ::oED_CostoItem:nClrText:= clBlue  // Lo pone en azul
     nIva    := nImporte * ( ::oED_IVA:Value/100 )  // precio actualizado * .16
     /*
     cImporte:= AllTrim(Str(nIva))
     cEntero := SubStr( cImporte, 1, At( ".", cImporte )-1 )
     cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
     cImporte:= cEntero+"."+cDecimal
     nIva    := val(cImporte)
     */
     ::oED_ImporteIVA:Value:= nIva

     nSubTotal:= nImporte + nIva
     ::oED_PrecioIVA:Value:= nSubTotal

     nRetenISR:= nImporte * (::oED_ISRpartida:Value/100)
     /*
     cImporte:= AllTrim(Str(nRetenISR))
     cEntero := SubStr( cImporte, 1, At( ".", cImporte )-1 )
     cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
     cImporte:= cEntero+"."+cDecimal
     nRetenISR:= val(cImporte)
     */
     ::oED_ISRporRetener:Value:= nRetenISR
     ::oED_SubTotalISR:Value:= nSubTotal - nRetenISR
     ::oED_ImportePartida:Value:= nSubTotal - nRetenISR
  ELSE

  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemExit( oSender, oNextCtl ) CLASS TFormFacturasOG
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
      MySQLPingSesionBD()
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
         AvisoGrande( "ES NECESARIO CAPTURAR UN CODIGO DE CONCEPTO...")
         oSender:SetFocus(.T.)
         RETURN .F.
     ENDIF
  ENDIF
  oSender:SetFocus(.T.)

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
METHOD CbxTipoIvaPartidaExit( oSender, oNextCtl ) CLASS TFormFacturasOG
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
METHOD BrwFacturasModDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect ) CLASS TFormFacturasOG

   SelectObject( hDC, ::oFont:Handle ) // selecciona font por defecto

   WITH OBJECT oCol
        ::oFontBrw:lBold:= .T.
        SelectObject( hDC, ::oFontBrw:Handle ) // cambio el font en casos especificos
   END WITH
   /*
   IF oCol:cHeader=="SubTotal" .OR. oCol:cHeader=="Descuentos" .OR. ;
      oCol:cHeader=="IVA" .OR. oCol:cHeader=="ISR" .OR. oCol:cHeader=="< T O T A L >"
      WITH OBJECT oCol
           ::oFontBrw:lBold:= .T.
           SelectObject( hDC, ::oFontBrw:Handle ) // cambio el font en casos especificos
      END WITH
   ENDIF
   */
   SelectObject( hDC, ::oFontBrw:Handle )

   IF oCol:cHeader=="Sta"
      DO CASE
         CASE cValue == "P"; nImage := 1; cValue := ""
         CASE cValue == "T"
              nImage := 4; cValue := ""
              // Cancelacion solicitada y pendiente (por_cancelar='S'): icono 14.
              IF CfdiPorCancelar( ::oBrwFacturasMod:oDataSet )
                 nImage := 14
              ENDIF
         CASE cValue == "X"; nImage := 5; cValue := ""
      ENDCASE
   ELSEIF oCol:cHeader=="Send"
      DO CASE
         CASE cValue == "N"; nImage := 2; cValue := ""
         CASE cValue == "S"; nImage := 3; cValue := ""
         CASE cValue == "" ; nImage := 2; cValue := ""
         CASE cValue == " "; nImage := 2; cValue := ""
      ENDCASE
   ELSEIF oCol:cHeader=="Tipo CFDI"
      DO CASE
         CASE cValue == "I"; cValue := "Ingreso"
         CASE cValue == "E"; cValue := "Egreso"
         CASE cValue == "T"; cValue := "Traslado"
         CASE cValue == "N"; cValue := "Nómina"
         CASE cValue == "P"; cValue := "Pago"
      ENDCASE
   ELSEIF oCol:cHeader=="FPa"
      DO CASE
         CASE cValue == "01"; nImage := 6; cValue := ""
         CASE cValue == "03"; nImage := 9; cValue := ""
         CASE cValue == "04"; nImage := 7; cValue := ""
         CASE cValue == "28"; nImage := 8; cValue := ""
         CASE cValue == "99"; nImage :=10; cValue := ""
      ENDCASE
      IF ::oSQLHistorico:factura_kilos=="S"
         nImage :=13; cValue := ""
      ENDIF
   ENDIF
   // Rojo = cancelado, naranja = cancelacion en proceso (OreganoCancelar).
   IF CfdiColorCancelacion( ::oSQLHistorico ) != NIL
      nClrText:= CfdiColorCancelacion( ::oSQLHistorico )
   ELSE
      IF ::oSQLHistorico:forma_pago     == "01" // efectivo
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

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasModContextMenu( oSender, nX, nY, oCol, nIndex ) CLASS TFormFacturasOG

   oSender:Showpopupmenu( ::oPM_BrowseMain, nX, nY )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasModChange( oSender, lRowChanged ) CLASS TFormFacturasOG

   // En captura el timer queda apagado; ver TimerCountTimer.
   IF ::oFolderPage2:lEnabled
      RETURN Nil
   ENDIF

   IF ::oBrwFacturasMod:oDataSet:RecCount() == 1 .OR. lRowChanged
      ::oTimerCount:Enable()
      ::oBrwDetalleMain:lEnabled:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD Timbrar_VirtualXML( oSender ) CLASS TFormFacturasOG
   LOCAL lTimbrado,oSQLRecno,cSQLQuery,lVs40,cField_XML,lExistePath,nPos,cFileTmp,Handle
   LOCAL lCodigoPostal, cAvisoMesa := ""

   IF ::oBrwFacturasMod:oDataSet:RecCount()==0
      RETURN NIL
   ENDIF
   cSQLQuery:= "SELECT path_filexml FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
   cField_XML:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   lExistePath:= .T.
   IF cField_XML != NIL
      IF !Empty( AllTrim( cField_XML ) )
        nPos:= At( "\\", cField_XML )
        IF nPos > 0
           cFileTmp:= cField_XML + "\" + "Test.tmp"
           Handle := hb_FCreate(cFileTmp, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
           IF Handle == F_ERROR
              lExistePath:= .F.
           ENDIF
           fErase( cFileTmp )
           FClose( Handle )
        ENDIF
     ENDIF                              // 966 664 16 04
   ENDIF
   IF !lExistePath
      IF !PreguntaGrandeNo( "TIENE CONFIGURADO EL ENTORNO PARA GRABAR LOS XMLs EN UN EQUIPO REMOTO o DE RED.."+CRLF+;
                    "VERIFIQUE QUE TIENE ACCESO A ESE EQUIPO.. EN LA SIGUIENTE VENTANA.. PUEDE VERIFICARLO"+CRLF+;
                    "SI DESEA CONTINUAR LOS XMLs SE GRABARAN EN LA CARPETA \EMPRESAS\RFC emisor (su rfc)\SAT\XML\"+CRLF+;
                    "Continuar.....", "OreganoSoftware CFDI 4.0")
         wapi_ShellExecute(0, "explore", cField_XML,,, SW_SHOWNORMAL)
         RETURN .F.
      ENDIF
   ENDIF
   lTimbrado := .F.
   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      IF Empty(::oSQLHistorico:nom_cliente)
         AvisoGrande("POR ALGUNA RAZON SE PERDIO EL NOMBRE DEL CLIENTE EN LA FACTURA..")
         RETURN .F.
      ENDIF
      IF !OG_ConfirmarTimbrado( ::oSQLHistorico )
         RETURN .F.
      ENDIF
       ::oTimerCount:Stop()
       // lTimbrado := Crear_CFDI( ::oSQLHistorico:FOLIO_FACTURA, ::cType_Customer )
       lCodigoPostal:= .F.
       Wait_On("Iniciando timbrado con el PAC.. Por Favor Espere..","CFDI Oregano")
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
              AvisoGrande( "No se puede abrir DETALLES" )
           ENDIF
       END WITH
       ::SetFocus(.T.)
       /* credenciales de timbrado */
       // Regla unica de PAC (TimbrarConPAC, TOreganoXML.prg): sw-sapiens -> SW; otro -> VirtualXML.
       lTimbrado:= TimbrarConPAC( Self, {|| VXML_CFDI_OG( Self ) } )
       Wait_Off()
       ::oSQLHistorico:RefreshCurrent()
       ::oBrwFacturasMod:aSelected:= {}
       ::oBrwFacturasMod:Refresh()
       ::Enable()
       ::SetFocus(.T.)
       IF lTimbrado
          IF ! ::ActualizaMesasTimbrado( @cAvisoMesa )
             AvisoGrande( "La factura " + OG_Txt( ::oSQLHistorico:folio_factura ) + " sí se timbró, pero " + cAvisoMesa + "." + CRLF + CRLF + ;
                          "Revise que ese ticket no entre en la factura global del día.", "Ticket sin marcar" )
          ENDIF
          ::oSQLHistorico:Refresh()
          IF ::oSQLHistorico:rfc_cliente!="XAXX010101000"
             IF ::oSQLEmpresas:FieldExist("tipo_papel")
                IF ::oSQLEmpresas:tipo_papel=="Rollo"
                   ::PrinterCFDI_Rollo()
                ELSE
                   ::Generar_PDF(77,.T.)
                ENDIF
             ELSE
                ::PrinterCFDI_Rollo()
             ENDIF
          ELSE
             ::Generar_PDF(77,.F.)
          ENDIF
       ENDIF
       ::oTimerCount:Enable()
   ELSE
      InfoGrande("FACTURA TIMBRADA", "Oregano-CFDI 4.0" )
   ENDIF
   ::SetFocus(.T.)
   ::oBrwFacturasMod:SetFocus(.T.)
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )

   /*
   IF AppData:cErrorTimbrar!=NIL
      IF At("CFDI40180",AppData:cErrorTimbrar)>0
         IF Empty(::oSQLHistorico:folio_venta) .AND. ::oSQLHistorico:total_venta==0
            IF ::oSQLHistorico:descuentos==0
               RecalcularDecimales(Self)
               ::Timbrar_VirtualXML( oSender )
            ENDIF
         ENDIF
      ENDIF
   ENDIF
   */

RETURN Nil

//------------------------------------------------------------------------------
METHOD Timbrar_Varias_VirtualXML( oSender ) CLASS TFormFacturasOG
   LOCAL lTimbrado,oSQLRecno,cSQLQuery,lVs40,cField_XML,lExistePath,nPos,cFileTmp,Handle
   LOCAL nRecordCurrent,lCodigoPostal,nRecord,lNoSeTimbro,cCommand,aSelected,nLenSelected
   LOCAL nOk := 0, nTotalOk := 0, aFallas := {}, lSilencioAnt, oErr, hAv
   LOCAL cAvisoMesa := "", cSinMarcar := "", lFatal := .F.

   // La seleccion se copia una sola vez, antes de todo: aSelected del browse se
   // arma cada vez que se lee y, al moverse el registro (la confirmacion recorre
   // las facturas), se queda solo con el renglon actual.
   aSelected:= AClone(::oBrwFacturasMod:aSelected)
   nLenSelected:= Len( aSelected )
   // "Timbrar y apagar" con una sola factura sin marcar: la del renglon actual.
   IF nLenSelected == 0 .AND. ::oBrwFacturasMod:oDataSet:RecCount() > 0
      aSelected:= { ::oSQLHistorico:RecNo() }
      nLenSelected:= 1
   ENDIF

   Wait_On("Localizando carpeta de XMLs..")
   cSQLQuery:= "SELECT path_filexml FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
   cField_XML:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   lExistePath:= .T.
   IF cField_XML != NIL
      IF !Empty( AllTrim( cField_XML ) )
        nPos:= At( "\\", cField_XML )
        IF nPos > 0
           cFileTmp:= cField_XML + "\" + "Test.tmp"
           Handle := hb_FCreate(cFileTmp, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
           IF Handle == F_ERROR
              lExistePath:= .F.
           ENDIF
           fErase( cFileTmp )
           FClose( Handle )
        ENDIF
     ENDIF                              // 966 664 16 04
   ENDIF
   Wait_Off()

   lTimbrado := .F.
   lNoSeTimbro:= .F.
   IF ::oBrwFacturasMod:oDataSet:RecCount() > 0
      ::oTimerCount:Stop()
      // Una sola ventana: la lista de facturas para confirmar y, al timbrar, el
      // estado de cada una ahi mismo (OG_AvanceCrear); sin la ventana de resultado
      // por factura (TimbrarSilencioso).
      hAv := OG_AvanceCrear( Self, ::oSQLHistorico, aSelected )
      IF hAv == NIL .OR. ! OG_AvanceConfirmar( hAv )
         ::oTimerCount:Enable()
         ::oBrwFacturasMod:SetFocus(.T.)
         RETURN .F.
      ENDIF
      OG_LogVarias( "Timbrar varias: " + AllTrim( Str( nLenSelected ) ) + " seleccionadas" )
      lSilencioAnt := TimbrarSilencioso( .T. )
      IF AppData:lApagarPC == .T.
         OG_LogVarias( "Timbrar y apagar: desatendido (los mensajes se anotan aqui y se cierran solos)" )
         DesatendidoIniciar()
      ENDIF
      TRY
      FOR nRecord:= 1 TO nLenSelected
          IF ! OG_IrAFactura( ::oSQLHistorico, aSelected[nRecord], hAv[ "filas" ][ nRecord ][ 2 ] )
             AAdd( aFallas, hAv[ "filas" ][ nRecord ][ 2 ] )
             OG_AvanceEstado( hAv, nRecord, "ERROR" )
             LOOP
          ENDIF
          IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
             OG_AvanceEstado( hAv, nRecord, "TIMBRANDO" )
             OG_LogVarias( "Timbrando " + OG_Txt( ::oSQLHistorico:folio_factura ) )
             ::oSQLDetalleMain:Close()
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
                    AvisoGrande( "No se puede abrir DETALLES" )
                 ENDIF
             END WITH
             /* credenciales de timbrado */
             // Regla unica de PAC (TimbrarConPAC): antes SW de pruebas estaba comentado aqui.
             lTimbrado:= TimbrarConPAC( Self, {|| VXML_CFDI_OG( Self ) } )
             // VXML_CFDI_OG( Self )
             ::oSQLHistorico:RefreshCurrent()
             IF HB_ISLOGICAL( lTimbrado ) .AND. lTimbrado
                nOk++
                IF HB_ISNUMERIC( ::oSQLHistorico:total )
                   nTotalOk += ::oSQLHistorico:total
                ENDIF
                OG_AvanceEstado( hAv, nRecord, "TIMBRADO" )
                OG_LogVarias( "  timbrada " + OG_Txt( ::oSQLHistorico:folio_factura ) )
                // Marcar el ticket para que no entre en la factura global (antes
                // solo lo hacia Timbrar de una en una).
                IF ! ::ActualizaMesasTimbrado( @cAvisoMesa )
                   cSinMarcar += CRLF + OG_Txt( ::oSQLHistorico:folio_factura ) + ": " + cAvisoMesa
                ENDIF
             ELSE
                AAdd( aFallas, OG_Txt( ::oSQLHistorico:folio_factura ) + "  " + ;
                               Left( OG_Txt( ::oSQLHistorico:nom_cliente ), 40 ) )
                OG_AvanceEstado( hAv, nRecord, "ERROR" )
                OG_LogVarias( "  NO timbrada " + OG_Txt( ::oSQLHistorico:folio_factura ) )
             ENDIF
          ELSE
             OG_AvanceEstado( hAv, nRecord, "YA" )
             OG_LogVarias( "  ya timbrada " + OG_Txt( ::oSQLHistorico:folio_factura ) )
          ENDIF
      NEXT
      CATCH oErr
         DesatendidoTerminar()
         OG_AvanceCerrar( hAv )
         TimbrarSilencioso( lSilencioAnt )
         Wait_Off()
         IF AppData:lApagarPC == .T.
            // Desatendido: se anota y se sigue al apagado; se revisa al dia siguiente.
            OG_LogVarias( "ERROR, se detuvo el timbrado: " + hb_ValToStr( oErr:description ) + " " + ;
                          hb_ValToStr( oErr:operation ) )
            lFatal := .T.
         ELSE
            Eval( ErrorBlock(), oErr )
         ENDIF
      END TRY
      IF lFatal
         RETURN Nil
      ENDIF
      DesatendidoTerminar()
      TimbrarSilencioso( lSilencioAnt )
      Wait_Off()
      OG_AvanceTerminar( hAv, nOk, nTotalOk, Len( aFallas ), AppData:lApagarPC == .T. )
      IF ! Empty( cSinMarcar ) .AND. !( AppData:lApagarPC == .T. )
         AvisoGrande( "Estas facturas sí se timbraron, pero su ticket no quedó marcado:" + CRLF + cSinMarcar + CRLF + CRLF + ;
                      "Revise que esos tickets no entren en la factura global del día.", "Tickets sin marcar" )
      ENDIF
      ::Enable()
      ::oSQLHistorico:Refresh()
      ::oBrwFacturasMod:aSelected:= {}
      ::oTimerCount:Enable()
      ::oBrwFacturasMod:Refresh()
   ENDIF
   ::oSQLHistorico:Refresh()
   ::SetFocus(.T.)
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )
   ::oBrwFacturasMod:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ShutDown_PC( oSender ) CLASS TFormFacturasOG
   LOCAL cCommand

   // En el ambiente de pruebas del PAC no se apaga: asi se prueba "Timbrar y apagar" sin
   // tocar el codigo. En produccion se apaga como siempre.
   IF PacEsPruebas()
      OG_LogVarias( "Ambiente de pruebas: no se apaga la PC" )
      InfoGrande( "Ambiente de pruebas del PAC: el timbrado terminó y la PC NO se apagó." + CRLF + ;
                  "En producción se apaga sola. Revise OG_TIMBRAR_VARIAS.log junto al programa.", ;
                  "Timbrar y apagar (prueba)" )
      RETURN Nil
   ENDIF

   cCommand:= 'shutdown.exe /s /t 20'
   OpenCommandMsDos(cCommand)
   ::End()
   Application:Terminate()
   QUIT

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBrowseItems( oSender ) CLASS TFormFacturasOG
   WITH OBJECT TFormItemsDetalle():New( Self )
      :ShowModal()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD FlatBtn19Click( oSender ) CLASS TFormFacturasOG

   ::ShowPopupMenu( ::oPM_vsCFDI, ;
                    ::oFlatBtn19:nLeft, ::oFlatBtn19:nTop + ::oFlatBtn19:nHeight + 35 )

RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkSinPropinasChange( oSender, lNewValue ) CLASS TFormFacturasOG
   LOCAL nLenArray,nn,cDescrip,cIniFile

   IF ::oChkFacturarPorLote:lChecked
      ::oChkFacturarPorLote:lChecked:= .F.
      oSender:lChecked:= .T.
   ENDIF

   ::oFP_Cash:lEnabled:= .F.
   ::oFP_Credito:lEnabled:= .F.
   ::oFP_Debito:lEnabled:= .F.
   ::oFP_Transfer:lEnabled:= .F.
   ::oFP_Propinas:lEnabled:= .F.

   ::aDatosPorLotes:= {}
   ::aBrwVentasDebito:aArrayData:= {}
   ::aBrwVentasEfectivo:aArrayData:= {}
   ::aBrwVentasCredito:aArrayData:= {}
   ::aBrwTransfer:aArrayData:= {}
   ::oBrwPropinas:aArrayData:= {}

   IF oSender:lChecked

      nLenArray:= Len( ::aCash )
      FOR nn:= 1 TO nLenArray
          IF ::aCash[nn,4]>0
            AAdd(::aBrwVentasEfectivo:aArrayData, ::aCash[nn] )
          ENDIF
      NEXT
      IF Len(::aBrwVentasEfectivo:aArrayData) > 0
         cDescrip:= "VENTA AL PUBLICO EN GENERAL EN "+;
                    "EFECTIVO, SEGUN RELACION DE NOTAS "+;
                    "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
         IF !Empty(::oED_FechaNVFinal:Value)
            cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
         ENDIF
         AAdd( ::aDatosPorLotes, {"01", "GLOBAL-00", cDescrip } )
         ::oFP_Cash:lEnabled:= .T.
      ENDIF
/* -------------------------------------------------------------------- */
      nLenArray:= Len(::aDebito)
      FOR nn:= 1 TO nLenArray
          IF ::aDebito[nn,6]="Debito"
             AAdd(::aBrwVentasDebito:aArrayData, ::aDebito[nn] )
          ENDIF
      NEXT
      // MsgArray(::aBrwVentasDebito:aArrayData)
      IF Len(::aBrwVentasDebito:aArrayData) > 0
         cDescrip:= "VENTA AL PUBLICO EN GENERAL CON "+;
                    "TARJETA DE DEBITO, SEGUN RELACION DE NOTAS "+;
                    "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
         IF !Empty(::oED_FechaNVFinal:Value)
            cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
         ENDIF
         AAdd( ::aDatosPorLotes, {"28", "GLOBAL-01", cDescrip } )
         ::oFP_Debito:lEnabled:= .T.
      ENDIF
/* -------------------------------------------------------------------- */
      nLenArray:= Len( ::aCredito )
      FOR nn:= 1 TO nLenArray
          IF ::aCredito[nn,6]="Credito"
             AAdd(::aBrwVentasCredito:aArrayData, ::aCredito[nn] )
          ENDIF
      NEXT
      IF Len(::aBrwVentasCredito:aArrayData) > 0
         cDescrip:= "VENTA AL PUBLICO EN GENERAL CON "+;
                    "TARJETA DE CREDITO, SEGUN RELACION DE NOTAS "+;
                    "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
         IF !Empty(::oED_FechaNVFinal:Value)
            cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
         ENDIF
         AAdd( ::aDatosPorLotes, {"04", "GLOBAL-02", cDescrip } )
         ::oFP_Credito:lEnabled:= .T.
      ENDIF
/* -------------------------------------------------------------------- */
      nLenArray:= Len( ::aTransfer )
      FOR nn:= 1 TO nLenArray
          IF ::aTransfer[nn,7]>0
             AAdd(::aBrwTransfer:aArrayData, ::aTransfer[nn] )
          ENDIF
      NEXT
      IF Len(::aBrwTransfer:aArrayData) > 0
         cDescrip:= "VENTA AL PUBLICO EN GENERAL CON "+;
                    "TRANSFERENCIA ELECTRONICA DE FONDOS, SEGUN RELACION DE NOTAS "+;
                    "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
         IF !Empty(::oED_FechaNVFinal:Value)
            cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
         ENDIF
         AAdd( ::aDatosPorLotes, {"03", "GLOBAL-03", cDescrip } )
         ::oFP_Transfer:lEnabled:= .T.
      ENDIF
/* -------------------------------------------------------------------- */
      ::aBrwVentasEfectivo:ReFresh(.T.)
      ::aBrwVentasCredito:ReFresh(.T.)
      ::aBrwVentasDebito:ReFresh(.T.)
      ::aBrwTransfer:ReFresh(.T.)
      ::oBrwPropinas:Refresh(.T.)
      ::oRM_Ventas:lEnabled:= .F.
   ELSE
      ::aBrwVentasCredito:aArrayData:= {}
      ::aBrwVentasDebito:aArrayData:= {}
      ::aBrwVentasEfectivo:aArrayData:= {}
      ::aBrwTransfer:aArrayData:= {}
      ::oBrwPropinas:aArrayData:= {}
      ::oRM_Ventas:lEnabled:= .T.
   ENDIF

   ::oFP_TodasLasVenta:lEnabled:= .T.
   ::oFolderGlobal:Refresh(.T.)
   ::oFolderGlobal:RequestState()
   ::oFolderGlobal:nIndex:= 1

   cIniFile:= FileSetExtension( Application:cFilename, ".ini" )
   WITH OBJECT TIni():New( cIniFile )
        :AddSection("FacturaGlobal")
       :SetEntry("FacturaGlobal","Factura con propinas", "SIN" )
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkFacturarPorLoteChange( oSender ) CLASS TFormFacturasOG
   LOCAL nLenArray,nn,cDescrip,cIniFile

   IF ::oChkSinPropinas:lChecked
      ::oChkSinPropinas:lChecked:= .F.
      oSender:lChecked:= .T.
   ENDIF

   ::oFP_Cash:lEnabled     := .F.
   ::oFP_Credito:lEnabled  := .F.
   ::oFP_Debito:lEnabled   := .F.
   ::oFP_Transfer:lEnabled := .F.
   ::oFP_Propinas:lEnabled := .F.

   ::aBrwVentasEfectivo:SaveState()
   ::aBrwVentasEfectivo:SaveState()
   ::aBrwVentasCredito:SaveState()
   ::aBrwVentasDebito:SaveState()
   ::aBrwTransfer:SaveState()
   ::oBrwPropinas:SaveState()

   ::aDatosPorLotes:= {}
   ::aBrwVentasDebito:aArrayData:= {}
   ::aBrwVentasEfectivo:aArrayData:= {}
   ::aBrwVentasCredito:aArrayData:= {}
   ::aBrwTransfer:aArrayData:= {}
   ::oBrwPropinas:aArrayData:= {}

   IF oSender:lChecked

      nLenArray:= Len( ::aCash )
      FOR nn:= 1 TO nLenArray
          IF ::aCash[nn,4]>0
            AAdd(::aBrwVentasEfectivo:aArrayData, ::aCash[nn] )
          ENDIF
      NEXT
      IF Len(::aBrwVentasEfectivo:aArrayData) >  0
         cDescrip:= "VENTA AL PUBLICO EN GENERAL EN "+;
                    "EFECTIVO, SEGUN RELACION DE NOTAS "+;
                    "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
         IF !Empty(::oED_FechaNVFinal:Value)
            cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
         ENDIF
         AAdd( ::aDatosPorLotes, {"01", "GLOBAL-00", cDescrip } )
         ::oFP_Cash:lEnabled:= .T.
      ENDIF
/* -------------------------------------------------------------------- */
      nLenArray:= Len(::aDebito)
      FOR nn:= 1 TO nLenArray
          IF ::aDebito[nn,6]="Debito"
             AAdd(::aBrwVentasDebito:aArrayData, ::aDebito[nn] )
          ENDIF
      NEXT
      IF Len(::aBrwVentasDebito:aArrayData) >  0
         cDescrip:= "VENTA AL PUBLICO EN GENERAL CON "+;
                    "TARJETA DE DEBITO, SEGUN RELACION DE NOTAS "+;
                    "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
         IF !Empty(::oED_FechaNVFinal:Value)
            cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
         ENDIF
         AAdd( ::aDatosPorLotes, {"28", "GLOBAL-01", cDescrip } )
         ::oFP_Debito:lEnabled:= .T.
      ENDIF
/* -------------------------------------------------------------------- */
      nLenArray:= Len( ::aCredito )
      FOR nn:= 1 TO nLenArray
          IF ::aCredito[nn,6]="Credito"
             AAdd(::aBrwVentasCredito:aArrayData, ::aCredito[nn] )
          ENDIF
      NEXT
      IF Len(::aBrwVentasCredito:aArrayData) > 0
         cDescrip:= "VENTA AL PUBLICO EN GENERAL CON "+;
                     "TARJETA DE CREDITO, SEGUN RELACION DE NOTAS "+;
                     "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
         IF !Empty(::oED_FechaNVFinal:Value)
            cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
         ENDIF
         AAdd( ::aDatosPorLotes, {"04", "GLOBAL-02", cDescrip } )
         ::oFP_Credito:lEnabled:= .T.
      ENDIF
/* -------------------------------------------------------------------- */
      nLenArray:= Len( ::aTransfer )
      FOR nn:= 1 TO nLenArray
          IF ::aTransfer[nn,7]>0
             AAdd(::aBrwTransfer:aArrayData, ::aTransfer[nn] )
          ENDIF
      NEXT
      IF Len( ::aBrwTransfer:aArrayData ) > 0
         cDescrip:= "VENTA AL PUBLICO EN GENERAL CON "+;
                     "TRANSFERENCIA ELECTRONICA DE FONDOS, SEGUN RELACION DE NOTAS "+;
                     "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
         IF !Empty(::oED_FechaNVFinal:Value)
            cDescrip+= " AL "+ DToC(::oED_FechaNVFinal:Value)
         ENDIF
         AAdd( ::aDatosPorLotes, {"03", "GLOBAL-03", cDescrip } )
         ::oFP_Transfer:lEnabled:= .T.
      ENDIF
/* -------------------------------------------------------------------- */
      nLenArray:= Len( ::aPropinas )
      FOR nn:= 1 TO nLenArray
          IF ::aPropinas[nn,4]>0
             AAdd(::oBrwPropinas:aArrayData, ::aPropinas[nn] )
          ENDIF
      NEXT
      // msgarray(::aPropinas)
      IF Len(::oBrwPropinas:aArrayData) > 0
         cDescrip:= "PROPINAS "+;
                    "TARJETAS DE DEBITO y CREDITO, SEGUN RELACION DE NOTAS "+;
                    "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
         AAdd( ::aDatosPorLotes, {"99", "GLOBAL-05", cDescrip } )
         ::oFP_Propinas:lEnabled:= .T.
      ENDIF
/* -------------------------------------------------------------------- */
      ::aBrwVentasEfectivo:ReFresh(.T.)
      ::aBrwVentasEfectivo:ReFresh(.T.)
      ::aBrwVentasCredito:ReFresh(.T.)
      ::aBrwVentasDebito:ReFresh(.T.)
      ::aBrwTransfer:ReFresh(.T.)
      ::oBrwPropinas:Refresh(.T.)

      ::aBrwVentasEfectivo:RestoreState()
      ::aBrwVentasEfectivo:RestoreState()
      ::aBrwVentasCredito:RestoreState()
      ::aBrwVentasDebito:RestoreState()
      ::aBrwTransfer:RestoreState()
      ::oBrwPropinas:RestoreState()

      ::oRM_Ventas:lEnabled:= .F.
   ELSE
      ::aBrwVentasCredito:aArrayData:= {}
      ::aBrwVentasDebito:aArrayData:= {}
      ::aBrwVentasEfectivo:aArrayData:= {}
      ::aBrwTransfer:aArrayData:= {}
      ::oBrwPropinas:aArrayData:= {}
      ::oRM_Ventas:lEnabled:= .T.
   ENDIF

   ::oFP_TodasLasVenta:lEnabled:= .T.
   ::oFolderGlobal:Refresh(.T.)
   ::oFolderGlobal:RequestState()
   ::oFolderGlobal:nIndex:= 1

  cIniFile:= FileSetExtension( Application:cFilename, ".ini" )
  WITH OBJECT TIni():New( cIniFile )
       :AddSection("FacturaGlobal")
       :SetEntry("FacturaGlobal","Factura con propinas", "CON" )
  END WITH

RETURN Nil


//------------------------------------------------------------------------------
METHOD ED_CondicionPagoBtnClick( oSender, Value ) CLASS TFormFacturasOG

   WITH OBJECT TFormDescripItems():New()
      :oMEMO_Nombre:Value:= ::oED_CondicionPago:Value
      // :oMEMO_Descripcion:Value:= ::oSQLDetalle:descripcion_item
      :oGroupBox2:Hide()
      :ShowModal()
      IF :nModalResult == mrOK
         ::oED_CondicionPago:Value:= AllTrim( :oMEMO_Nombre:Value )
         ::oLB_CondicionPago:cText:= AllTrim( :oMEMO_Nombre:Value )
      ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CondicionPagoExit( oSender, oNextCtl ) CLASS TFormFacturasOG

   ::oFP_FoliosCuenta:lEnabled:= .T.
   ::oBevel100:lEnabled:= .T.
   ::oBevel185:lEnabled:= .T.
   ::oED_FechaVenta:lEnabled:= .T.
   ::oED_FolioVenta:lEnabled:= .T.
   ::oED_FechaVenta:lFocused:=.F.

RETURN Nil

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION RecalcularDecimales(Self)
/*-----------------------------------------------------------------------------------------------*/
   LOCAL nIva,nSumatoria,nImporteIVA,nSubTotal,nDescuento,nISR,nImporte,nImporteConDescto,lActualizar
   LOCAL nImporteSinIVA,nTotal,nSubTotalDescto,nPrecio,nPrecioSinIVA,nPrecioConDescto
   LOCAL nSubTotSinIVA,cImporte,cEntero,cDecimal,cSubTotal,nIvaImporte,nImpDescto,nSubTotSinDescto

   lActualizar:= .F.

   WITH OBJECT ::oSQLDetalleMain
      :GoTop()
      DO WHILE ! :Eof()

         nSumatoria       := 0
         nImporteConDescto:= 0
         nImporteIVA      := 0
         nSubTotal        := 0
         nDescuento       := 0
         nImporte         := 0
         nIva             := 0
         nISR             := 0

         nPrecio      := ::oSQLDetalleMain:precio
         nPrecioSinIVA:= ::oSQLDetalleMain:precio

         IF ::oSQLDetalleMain:iva_porciento > 0
            nIva:= 1 + (::oSQLDetalleMain:iva_porciento/100)
            nPrecioSinIVA:= nPrecio / nIva
         ENDIF

         nSubTotal := ( ::oSQLDetalleMain:cantidad * nPrecio )
         cImporte:= AllTrim(Str(nSubTotal))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotal:= cEntero+"."+cDecimal
         nSubTotal:= Val( cSubTotal )

         nSubTotSinIVA:= nSubTotal
         IF ::oSQLDetalleMain:iva_porciento > 0
             nSubTotSinIVA:= nSubTotal / nIva
         ENDIF

         cImporte:= AllTrim(Str(nSubTotSinIVA))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotal:= cEntero+"."+cDecimal
         nSubTotSinIVA:= Val( cSubTotal )

         IF ::oSQLDetalleMain:descuento>0
            IF ::oSQLDetalleMain:descto1>1
               nDescuento:= nSubTotSinIVA * (::oSQLDetalleMain:descto1/100)
               nSubTotSinDescto:= nSubTotSinIVA - nDescuento
            ELSE
               nSubTotSinDescto:= nSubTotSinIVA * ::oSQLDetalleMain:descuento
            ENDIF
         ENDIF

         nSumatoria+= nSubTotal

         nIvaImporte:= nSubTotal - nSubTotSinIVA

         :Edit()
         :subtotal           := nSubTotal
         :subtotal_descuentos:= 0 // nImporteConDescto
         :subtotal_coniva    := nSubTotSinIVA
         :precio_descto      := 0 // ::oSQLDetalleMain:precio - ::oSQLDetalleMain:descuento
         :iva_importe        := nIvaImporte
         :total              := nSubTotal
         :UpDate()
         :Skip()
      ENDDO

  END WITH

  RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnDisenioClick( oSender ) CLASS TFormFacturasOG
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,cFormaPago
  LOCAL cTotalLetras,cCadenaQR,cMes_Anio,cXML,nPos1,nPos2,cNoCertificado,cFileBMP
  LOCAL cLugarExpedicion,cDomiCliente,oSQLClientes,cNombreSuc,cRazonSuc,cFechaTimbrado
  LOCAL cFechaEmision,cDirPDF,cFilePDF,cDirXML,cFileQR,cFileXML,cRegimenReceptor

  cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  oSQLEmpresas:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLEmpresas:nCursorLocation:= adUseClient
  oSQLEmpresas:nCursorType:= adOpenDynamic
  oSQLEmpresas:nLockType:= adLockOptimistic
  oSQLEmpresas:Open()
  oSQLEmpresas:GoTop()

  cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

  cDirXML:= SetGetDirXML( cMes_Anio )
  cDirPDF:= SetGetDirPDF( cMes_Anio )

  cFilePDF:= cDirPDF + "\" + AllTrim(::oSQLEmpresas:nif) + AllTrim(::oSQLHistorico:folio_factura) + ".PDF"
  cFileQR := cDirXML + "\" + AllTrim(::oSQLEmpresas:nif) + AllTrim(::oSQLHistorico:folio_factura) + ".BMP"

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
  IF ::oSQLHistorico:uso_cfdi!= NIL .AND. !Empty(::oSQLHistorico:uso_cfdi)
     cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
                 "id_usocfdi='" + ::oSQLHistorico:uso_cfdi + "'"
     oSQLUsoCFDI:= AppData:oMySQLMain:Query( cSQLQuery )
     oSQLUsoCFDI:nCursorLocation:= adUseClient
     oSQLUsoCFDI:nCursorType:= adOpenDynamic
     oSQLUsoCFDI:nLockType:= adLockOptimistic
     oSQLUsoCFDI:OPen()
     cUsoCFDI:= oSQLUsoCFDI:id_usocfdi+" "+oSQLUsoCFDI:nombre_usocfdi
  ENDIF
  IF cUsoCFDI=NIL
     cUsoCFDI:= ""
  ENDIF
  IF ::oSQLHistorico:forma_pago!= NIL .AND. !Empty(::oSQLHistorico:forma_pago)
     cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago WHERE "+;
                 "id_formaspago='" + ::oSQLHistorico:forma_pago + "'"
     oSQLMetodo:= AppData:oMySQLMain:Query( cSQLQuery )
     oSQLMetodo:nCursorLocation:= adUseClient
     oSQLMetodo:nCursorType:= adOpenDynamic
     oSQLMetodo:nLockType:= adLockOptimistic
     oSQLMetodo:OPen()
     cMetodoPago:= oSQLMetodo:id_formaspago+" "+oSQLMetodo:nombre_pago
  ENDIF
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

  cFechaEmision:= DToS(::oSQLHistorico:fecha_factura)+"  "+::oSQLHistorico:hora_factura

  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  cFileBMP:= AllTrim(STRTRAN( cFileBMP, "/", "\" ))

  IF Hb_FileExists( cFileBMP )
     hImgLogo:= cFileBMP
  ELSE
     hImgLogo:= Application:cDirectory + 'Bitmaps\logo.jpg'
  ENDIF

  oFR := frReportManager():New()

  SetXailerDS( oFR, "empresas", oSQLEmpresas )
  SetXailerDS( oFR, "facturas", ::oSQLHistorico )
  SetXailerDS( oFR, "detalle", ::oSQLDetalleMain )

  oFR:SetTitle( "CFDI Carta" )

  IF ::oSQLHistorico:isr_retenido > 0
      oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-formato-isr.fr3" )
  ELSE
      oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-formato.fr3" )
  ENDIF

  // oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-formato.fr3" )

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
  oFR:AddVariable( "CARTA", "cNombreSuc",     ("'"+cNombreSuc+"'") )
  oFR:AddVariable( "CARTA", "cRazonSuc",      ("'"+cRazonSuc+"'") )
  oFR:AddVariable( "CARTA", "cRegimenFiscal", ("'"+cRegimenFiscal+"'") )
  oFR:AddVariable( "CARTA", "cRegimenReceptor",  ("'"+cRegimenReceptor+"'") )
  oFR:AddVariable( "CARTA", "cUsoCfdi",       ("'"+cUsoCFDI+"'") )
  oFR:AddVariable( "CARTA", "cFechaTimbrado", ("'"+cFechaTimbrado+"'") )
  oFR:AddVariable( "CARTA", "cMetodoDePago",  ("'"+cMetodoPago+"'") )
  oFR:AddVariable( "CARTA", "cFormaDePago",   ("'"+cFormaPago+"'") )
  oFR:AddVariable( "CARTA", "cTotal",         ("'"+cTotalLetras+"'") )
  oFR:AddVariable( "CARTA", "hImgLogo",       ("'"+hImgLogo+"'") )
  oFR:AddVariable( "CARTA", "hQRCode",        ("'"+cFileQR+"'") )
  oFR:AddVariable( "CARTA", "cNoCertificado", ("'"+cNoCertificado+"'") )
  oFR:AddVariable( "CARTA", "cLugarExpedicion",("'"+cLugarExpedicion+"'") )
  oFR:AddVariable( "CARTA", "cFechaDeEmision",("'"+cFechaEmision+"'") )

  oFR:PreviewOptions:SetAllowEdit(.F.)

  oFR:printOptions:SetShowDialog(.f.)
  oFR:SetProperty("PDFExport", "ShowDialog", .F.)
  oFR:SetProperty("PDFExport", "Compressed", .T.)
  oFR:SetProperty("PDFExport", "EmbeddedFonts", .F.)
  oFR:SetProperty("PDFExport", "OpenAfterExport", .F.)
  oFR:SetProperty("PDFExport", "PrintOptimized", .T.)
  oFR:SetProperty("PDFExport", "ShowProgress", .F.)
  oFR:SetProperty("PDFExport", "Background", .T.)
  oFR:SetProperty("PDFExport", "Title", "Payslip")
  oFR:SetProperty("PDFExport", "Subject", "Factura: "+::oSQLHistorico:folio_factura )
  oFR:SetProperty("PDFExport", "Author", "Gabriel Ornelas")
  oFR:SetProperty("PDFExport", "Creator", "Oregano-Soft, CFDI 4.0")
  oFR:SetProperty("PDFExport", "DefaultPath", cDirPDF )
  oFR:SetProperty("PDFExport", "OverWritePrompt", .F.)
  oFR:SetProperty("PDFExport", "ProtectionFlags", "[ePrint, eCopy]")
  oFR:SetProperty("PDFExport", "FileName", cFilePDF )
  oFR:PrepareReport()

  oFR:PreviewOptions:SetButtons(FR_PB_PRINT + FR_PB_EXPORT + FR_PB_ZOOM + FR_PB_FIND + FR_PB_OUTLINE + FR_PB_PAGESETUP + FR_PB_TOOLS + FR_PB_EDIT +FR_PB_NAVIGATOR + 2048)
  oFR:PreviewOptions:SetZoomMode(1.70)

  oFR:DesignReport()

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
  cFechaEmision:= ""
  cRegimenReceptor:= ""

  oFR:AddVariable( "CARTA", "cEmpresaDomicilio",  (cEmpresaDomicilio) )
  oFR:AddVariable( "CARTA", "cEmpresaMunicipio",  (cEmpresaMunicipio) )
  oFR:AddVariable( "CARTA", "cDomiCliente",  ("'"+cDomiCliente+"'") )
  oFR:AddVariable( "CARTA", "cNombreSuc",  ("'"+cNombreSuc+"'") )
  oFR:AddVariable( "CARTA", "cRazonSuc",  ("'"+cRazonSuc+"'") )
  oFR:AddVariable( "CARTA", "cRegimenFiscal",  (cRegimenFiscal) )
  oFR:AddVariable( "CARTA", "cRegimenReceptor",  ("'"+cRegimenReceptor+"'") )
  oFR:AddVariable( "CARTA", "cUsoCfdi",  (cUsoCFDI) )
  oFR:AddVariable( "CARTA", "cFechaTimbrado",  ("'"+cFechaTimbrado+"'") )
  oFR:AddVariable( "CARTA", "cMetodoDePago",  ("'"+cMetodoPago+"'") )
  oFR:AddVariable( "CARTA", "cFormaDePago",  ("'"+cFormaPago+"'") )
  oFR:AddVariable( "CARTA", "cTotal",  ("'"+cTotalLetras+"'") )
  oFR:AddVariable( "CARTA", "hImgLogo",  ("'"+hImgLogo+"'") )
  oFR:AddVariable( "CARTA", "hQRCode",  ("'"+cFileQR+"'") )
  oFR:AddVariable( "CARTA", "cNoCertificado",  ("'"+cNoCertificado+"'") )
  oFR:AddVariable( "CARTA", "cLugarExpedicion",  ("'"+cLugarExpedicion+"'") )
  oFR:AddVariable( "CARTA", "cFechaDeEmision",("'"+cFechaEmision+"'") )

  oFR:ClearDataSets()
  oFR:DestroyFr()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxNumeroMesExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL dFecha

   IF ::oCbxPeriocidad:nIndex==4
      dFecha:= CToD( "01/" + StrZero(::oCbxNumeroMes:nIndex, 2 ) + "/" + Str(::oED_NumeroAnio:Value,4)  )
      ::oED_FechaNotasVenta:Value:= BoM( dFecha )
      ::oED_FechaNVFinal:Value:= EoM( dFecha )
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxPeriocidadExit( oSender, oNextCtl ) CLASS TFormFacturasOG
   IF oSender:nIndex== 2
      ::oED_DiasSemana:lEnabled:= .T.
      ::oED_DiasSemana:Value:= 7
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaNotasVentaChange( oSender ) CLASS TFormFacturasOG

   IF ::oCbxPeriocidad:nIndex!=1
      IF ::oED_DiasSemana:Value>0
         ::oED_FechaNVFinal:Value:= ::oED_FechaNotasVenta:Value + ::oED_DiasSemana:Value
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSoloPropinasClick( oSender ) CLASS TFormFacturasOG

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasModDblClick( oSender, nKeyFlags, oCol, nIndex ) CLASS TFormFacturasOG

   ::Editar_Factura()

RETURN Nil

//------------------------------------------------------------------------------

METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturasOG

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

METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL cSQLQuery,cRFC,cChar,nLenRFC,nMes,nDia,nn

  IF ( oNextCtl == ::oGB_Cancelar  )
     ::lRfcOk:= .F.
     RETURN .T.
  ENDIF
  IF ( oNextCtl == ::oED_FormaDePago  ) .OR. ;
     ( oNextCtl == ::oGB_Aceptar    ) .OR. ;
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
        RETURN .T.
     ENDIF

     ::oNE_CodeCliente:Value:= ""
     ::oNE_NombreCliente:Value:= ""
     ::oNE_NumeroDeFactura:Value:= ::oNE_FolioFactura:Value
     ::oNE_FechaDeFactura:Value := ::oED_FechaFactura:Value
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
                        AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        oSender:SetFocus()
                        ::lRfcOk:= .F.
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 7, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                AvisoGrande( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 7, 2 ) )
                oSender:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 9, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 9, 2 ) )
                oSender:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
       CASE nLenRFC == 12
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 4
                    IF !HB_IsChar( cChar )
                        AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        oSender:SetFocus()
                        ::lRfcOk:= .F.
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 6, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                AvisoGrande( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 6, 2 ) )
                oSender:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 8, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 8, 2 ) )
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
           AvisoGrande("ES NECESARIO QUE AGREGUE EL RFC GENERICO EN EL CATALOGO DE CLIENTES!","Oregano-CFDI")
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
                ::oMEM_Cliente:Value:= :cNOM_Cliente
                ::oNE_ClaveCliente:Refresh()
                IF ::oNE_ClaveCliente:Value==NIL
                   AvisoGrande("EL CLIENTE NO SE ENCUENTRA REGISTRADO!","Oregano-CFDI")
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
                ::oED_MetodoDePago:Value:= "PUE"
                IF !::lAddChg .and. ::lEditarFactura
                   ::oMEM_Cliente:SetFocus(.T.)
                ELSE
                   IF AppData:oAdsDSMain == NIL
                      ::oED_FolioVenta:SetFocus(.T.)
                   ELSE
                      ::oMEM_Cliente:SetFocus(.T.)
                   ENDIF
                ENDIF
                IF ::oSQLClientes:RecCount()>0
                    ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                    ::oNE_CodeCliente:Value:= ::oSQLClientes:id_cliente
                    ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
                    ::oMEM_Cliente:Value:= ::oSQLClientes:nombre_cliente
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
                   ::oED_UsoCFDI:Value:= "S01"
                   ::oED_Regimen:value:= "616"
                   ::oMEM_Cliente:Value:= "AGREGAR NOMBRE DEL CLIENTE"
                   ::oMEM_Cliente:lEnabled:= .T.
                   ::oMEM_Cliente:Redraw()
                   ::oMEM_Cliente:SetFocus(.T.)
                ELSE
                   ::oMEM_Cliente:lFocused:= .F.
                   ::oMEM_Cliente:lEnabled:= .F.
                   ::oMEM_Cliente:Redraw()
                   ::oED_FormaDePago:SetFocus(.T.)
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
              ::oMEM_Cliente:SetFocus(.T.)
           ELSE
              IF AppData:oAdsDSMain == NIL
                 ::oMEM_Cliente:SetFocus(.T.)
              ELSE
                 IF ::oSQLEmpresas:FieldExist("pedir_fechaventas")
                    IF ::oSQLEmpresas:pedir_fechaventas=="S"
                       ::oED_FechaVenta:lEnabled:= .T.
                       ::oED_FechaVenta:SetFocus(.T.)
                    ELSE
                       ::oED_UsoCFDI:SetFocus(.T.)
                    ENDIF
                 ELSE
                    ::oED_UsoCFDI:SetFocus(.T.)
                 ENDIF
              ENDIF
           ENDIF
           ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
           ::oNE_CodeCliente:Value:= ::oSQLClientes:id_cliente
           ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
           ::oMEM_Cliente:Value:= ::oSQLClientes:nombre_cliente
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
              ::oED_UsoCFDI:Value:= "S01"
              ::oED_Regimen:value:= "616"
              ::oMEM_Cliente:Value:= "AGREGAR NOMBRE DEL CLIENTE"
              ::oMEM_Cliente:lEnabled:= .T.
              ::oMEM_Cliente:Redraw()
              ::oMEM_Cliente:SetFocus(.T.)
           ELSE
              ::oMEM_Cliente:lFocused:= .F.
              ::oMEM_Cliente:lEnabled:= .F.
              ::oMEM_Cliente:Redraw()
              ::oED_FormaDePago:SetFocus(.T.)
           ENDIF
           RETURN .T.
        ELSE
           IF oSender:value=="XAXX010101000"
              AvisoGrande("ES NECESARIO QUE AGREGUE EL RFC GENERICO EN EL CATALOGO DE CLIENTES!","Oregano-CFDI")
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
                   ::oMEM_Cliente:Value:= :cNOM_Cliente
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
                      ::oMEM_Cliente:SetFocus(.T.)
                   ELSE
                       IF AppData:oAdsDSMain == NIL
                          ::oMEM_Cliente:SetFocus(.T.)
                       ELSE
                          IF ::oSQLEmpresas:FieldExist("pedir_fechaventas")
                             IF ::oSQLEmpresas:pedir_fechaventas=="S"
                                ::oED_FechaVenta:lEnabled:= .T.
                                ::oED_FechaVenta:SetFocus(.T.)
                             ELSE
                                ::oED_UsoCFDI:SetFocus(.T.)
                             ENDIF
                          ENDIF
                       ENDIF
                   ENDIF
                   IF ::oSQLClientes:RecCount()>0
                       ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                       ::oNE_CodeCliente:Value:= ::oSQLClientes:id_cliente
                       ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
                       ::oMEM_Cliente:Value:= ::oSQLClientes:nombre_cliente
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
                      ::oED_UsoCFDI:Value:= "S01"
                      ::oED_Regimen:value:= "616"
                      ::oMEM_Cliente:Value:= "AGREGAR NOMBRE DEL CLIENTE"
                      ::oMEM_Cliente:lEnabled:= .T.
                      ::oMEM_Cliente:Redraw()
                      ::oMEM_Cliente:SetFocus(.T.)
                   ELSE
                      ::oMEM_Cliente:lFocused:= .F.
                      ::oMEM_Cliente:lEnabled:= .F.
                      ::oMEM_Cliente:Redraw()
                      ::oED_FormaDePago:SetFocus(.T.)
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
  ::oMEM_Cliente:SetFocus(.T.)

RETURN .T.

//------------------------------------------------------------------------------
METHOD ChkGenericoChange( oSender, lNewValue ) CLASS TFormFacturasOG
   LOCAL cSQLQuery

   IF lNewValue
      ::oED_RFC:Value := "XAXX010101000"
      ::oED_RFC:Refresh()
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
METHOD ED_TotalVentaOGExit( oSender, oNextCtl ) CLASS TFormFacturasOG

   IF AllTrim(::oSQLEmpresas:tipo_factura) == "OG"
      IF oSender:value > ventasfac->TOTAL
         AvisoGrande("NO ES POSIBLE FACTURAR IMPORTE MAYOR A LA VENTA","Oregano Factura")
         RETURN .F.
      ENDIF
   ELSE // IF AllTrim(::oSQLEmpresas:tipo_factura) == "OT"
      IF ValType(::oSQLMesas)=="O"
         IF oSender:value > ::oSQLMesas:TOT_VENTA .AND. ::oSQLMesas:propina_tarjeta==0
            AvisoGrande("NO ES POSIBLE FACTURAR IMPORTE MAYOR A LA VENTA "+CRLF+;
                    "IMPORTE DEL TICKET -> $  "+AllTrim(Transform(::oSQLMesas:TOT_VENTA,"9,999,999.99")) ,"Oregano Factura")
            RETURN .F.
         ENDIF
      ELSE
         AvisoGrande("Seleccione de nuevo el folio o tiquet de venta.. "+CRLF+;
                 "no se pudo obtener los datos del importe de la mesa","Oregano Factura")
         RETURN .F.
      ENDIF
   ENDIF
   ::oED_TotalMasPropinas:Value:= ::oED_TotalVentaOG:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_MetodoDePagoBtnClick( oSender, Value ) CLASS TFormFacturasOG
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
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_MetodoDePagoExit( oSender, oNextCtl ) CLASS TFormFacturasOG

  IF ( oNextCtl == ::oCbxTipoComprobante  ) .OR. ;
     ( oNextCtl == ::oED_FechaFactura    ) .OR. ;
     ( oNextCtl == ::oED_RFC ) .OR. ;
     ( oNextCtl == ::oED_FormaDePago ) .OR. ;
     ( oNextCtl == ::oED_TipoDeImpuesto )
     IF Empty(AllTrim( oSender:value ))
        RETURN .F.
     ENDIF
  ENDIF
  IF ::oED_RFC:Value=="XAXX010101000"
     ::oED_UsoCFDI:Value:= "S01"
     ::oED_Regimen:value:= "616"
  ENDIF
  IF oSender:value=="PUE"
     ::oNE_MetodoDePago:Value:= "Pago en una sola exhibición"
  ELSEIF oSender:value=="PIP"
     ::oNE_MetodoDePago:Value:= "Pago inicial y parcialidades"
  ELSEIF oSender:value=="PPD"
     ::oNE_MetodoDePago:Value:= "Pago en parcialidades o diferido"
  ELSE
     AvisoGrande("No existe el metódo de pago en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_TipoDeImpuestoBtnClick( oSender, Value ) CLASS TFormFacturasOG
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
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl ) CLASS TFormFacturasOG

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
     AvisoGrande("No existe el tipo de impuresto en el catalog del SAT" )
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD MEM_ClienteExit( oSender, oNextCtl ) CLASS TFormFacturasOG
  LOCAL lAviso

  lAviso:= .F.
  IF At( "AGREGAR",oSender:value)>0
     lAviso:= .T.
  ELSEIF At( "NOMBRE",oSender:value)>0
     lAviso:= .T.
  ELSEIF At( "CLIENTE",oSender:value)>0
     lAviso:= .T.
  ELSEIF At( "AGREGAR NOMBRE DEL CLIENTE", oSender:value ) > 0
     lAviso:= .T.
  ELSE
     IF Empty(oSender:value)
        AvisoGrande("NO PUEDE QUEDAR VACÍO EL NOMBRE DEL CLIENTE..","OreganoGourmet,Software")
        RETURN .F.
     ENDIF
  ENDIF
  IF lAviso
     AvisoGrande("ES NECESARIO CAMBIAR EL NOMBRE DEL CLIENTE PARA EL RFC GENERICO..","OreganoGourmet,Software")
     RETURN .F.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnToExcelClick( oSender ) CLASS TFormFacturasOG

   IF ::oTF_Browses:nIndex==2
      ::oBrwFacturasFiltro:ToExcel()
   ELSE
      ::oBrwFacturasMod:ToExcel()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

//------------------------------------------------------------------------------
// Confirmacion antes de timbrar una factura (ventana ConfirmarAccion): folio,
// cliente, total y ambiente del PAC. Las validaciones ya se hicieron.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_ConfirmarTimbrado( oHist )
   LOCAL cTipo := OG_Txt( oHist:tipo_comprobante )
   LOCAL cDoc, aLineas := {}

   DO CASE
   CASE cTipo == "E"
      cDoc := "nota de crédito"
   CASE cTipo == "P"
      cDoc := "complemento de pago"
   OTHERWISE
      cDoc := "factura"
   ENDCASE

   AAdd( aLineas, { "Folio", OG_Txt( oHist:folio_factura ), "V" } )
   AAdd( aLineas, { "Fecha", oHist:fecha_factura } )
   AAdd( aLineas, { "RFC", OG_Txt( oHist:rfc_cliente ) } )
   AAdd( aLineas, { "Cliente", OG_Txt( oHist:nom_cliente ), "V" } )
   IF cTipo != "P" .AND. HB_ISNUMERIC( oHist:total )
      AAdd( aLineas, { "Total", oHist:total, .T. } )
   ENDIF
   AAdd( aLineas, "" )
   AAdd( aLineas, OG_TextoAmbientePAC() )

RETURN ConfirmarAccion( "Timbrar " + cDoc + " " + OG_Txt( oHist:folio_factura ), aLineas, ;
                        "Timbrar", "Regresar", .F. )

//------------------------------------------------------------------------------
STATIC FUNCTION OG_TextoAmbientePAC()

   IF PacEsPruebas()
      RETURN "AMBIENTE DE PRUEBAS del PAC: el CFDI no tiene validez fiscal."
   ENDIF

RETURN "Se timbra ante el SAT. Ya timbrado, solo se anula con una cancelación."

//------------------------------------------------------------------------------
STATIC FUNCTION OG_Txt( xValor )
RETURN IIF( HB_ISCHAR( xValor ), AllTrim( xValor ), "" )

//------------------------------------------------------------------------------
// Ventana para timbrar varias facturas (2026-12-14, una sola desde el 18-dic):
// un renglón por factura con folio, cliente, forma de pago e importe. Primero
// pregunta (Timbrar / Regresar, OG_AvanceConfirmar) y al timbrar se llena ahí
// mismo el estado: TIMBRANDO en azul, TIMBRADO en verde con palomita, SIN TIMBRAR
// en rojo con X. Al final, el resumen y el botón Cerrar. Con "Timbrar y apagar"
// se cierra sola. Si no caben todas en la pantalla, la lista se recorre sola.
// Fila: { nRecNo, cFolio, cCliente, cForma, nTotal, cEstado, NIL, lYaTimbrada }
// Regresa NIL si todas las seleccionadas ya están timbradas.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_AvanceCrear( oPadre, oHist, aSelected )
   LOCAL nRecNo := oHist:RecNo(), h := { => }, aFilas := {}, n
   LOCAL oForm, oPanel, oFont, oFontB, oFontTit, oFontIco, oLbl
   LOCAL nAncho := 1000, nMargen := 24, nRen, nAlto, nY, nFacturas := 0, nTotal := 0, nVer, aCeldas := {}
   LOCAL aCol := { 0, 120, 450, 650, 780, 945 }   // folio, cliente, forma, importe, estado, icono

   FOR n := 1 TO Len( aSelected )
      oHist:GoTo( aSelected[ n ] )
      AAdd( aFilas, { aSelected[ n ], OG_Txt( oHist:folio_factura ), Left( OG_Txt( oHist:nom_cliente ), 34 ), ;
                      OG_NombreFormaPago( oHist:forma_pago ), IIF( HB_ISNUMERIC( oHist:total ), oHist:total, 0 ), ;
                      "", NIL, !( oHist:UUID == NIL .OR. Empty( oHist:UUID ) ) } )
      IF ! ATail( aFilas )[ 8 ]
         nFacturas++
         nTotal += ATail( aFilas )[ 5 ]
      ENDIF
   NEXT
   oHist:GoTo( nRecNo )

   IF nFacturas == 0
      InfoGrande( "Las facturas seleccionadas ya están timbradas.", "Timbrar facturas" )
      RETURN NIL
   ENDIF

   nRen := IIF( Len( aFilas ) > 16, 22, 27 )
   // Renglones que caben en la pantalla (los botones siempre se ven).
   nVer := Int( ( Screen:nHeight - 90 - ( 20 + 40 + 10 + nRen + 16 + 3 * 27 + 64 ) ) / nRen )
   nVer := Min( Len( aFilas ), Max( 5, nVer ) )
   oFont    := TFont():Create( "Segoe UI", IIF( nRen < 27, 10, 12 ), 0, 400 )
   oFontB   := TFont():Create( "Segoe UI", IIF( nRen < 27, 10, 12 ), 0, 700 )
   oFontTit := TFont():Create( "Segoe UI", 15, 0, 700 )
   oFontIco := TFont():Create( "Wingdings", IIF( nRen < 27, 14, 16 ), 0, 700 )

   nAlto := 20 + 40 + 10 + nRen + nVer * nRen + 16 + 3 * 27 + 64

   // Depende de la pantalla de Facturas (no del menu): asi Windows la mantiene
   // siempre encima de ella, aunque otra ventana le quite el foco.
   WITH OBJECT oForm := TForm():New( oPadre )
      :SetClientSize( nAncho, nAlto )
      :cText     := "Timbrar facturas"
      :lCentered := .T.
      :OnClose   := {|| OG_AvanceAlCerrar( h ) }   // Alt+F4 no la cierra a medio timbrado
      :lSysMenu  := .F.      // sin X: se cierra con el botón al terminar
      :Create()
   END

   WITH OBJECT h[ "titulo" ] := TLabel():New( oForm )
      :SetBounds( nMargen, 20, nAncho - 2 * nMargen, 36 )
      :cText       := "Timbrar " + AllTrim( Str( nFacturas ) ) + " factura" + IIF( nFacturas == 1, "", "s" ) + ;
                      "  -  Total " + AllTrim( Transform( nTotal, "999,999,999.99" ) )
      :lParentFont := .F.
      :oFont       := oFontTit
      :nClrText    := RGB( 20, 50, 100 )
      :Create()
   END

   nY := 20 + 40 + 10
   OG_AvanceCelda( oForm, nMargen + aCol[ 1 ], nY, 115, nRen, "Folio", oFontB, NIL )
   OG_AvanceCelda( oForm, nMargen + aCol[ 2 ], nY, 325, nRen, "Cliente", oFontB, NIL )
   OG_AvanceCelda( oForm, nMargen + aCol[ 3 ], nY, 195, nRen, "Forma de pago", oFontB, NIL )
   OG_AvanceCelda( oForm, nMargen + aCol[ 4 ], nY, 120, nRen, "Importe", oFontB, NIL, .T. )
   h[ "estado" ] := OG_AvanceCelda( oForm, nMargen + aCol[ 5 ], nY, 165, nRen, "", oFontB, NIL )
   nY += nRen

   // Celdas de los renglones a la vista; OG_AvancePintar les pone los datos.
   FOR n := 1 TO nVer
      AAdd( aCeldas, { OG_AvanceCelda( oForm, nMargen + aCol[ 1 ], nY, 115, nRen, "", oFont, NIL ), ;
                       OG_AvanceCelda( oForm, nMargen + aCol[ 2 ], nY, 325, nRen, "", oFont, NIL ), ;
                       OG_AvanceCelda( oForm, nMargen + aCol[ 3 ], nY, 195, nRen, "", oFont, NIL ), ;
                       OG_AvanceCelda( oForm, nMargen + aCol[ 4 ], nY, 120, nRen, "", oFont, NIL, .T. ), ;
                       OG_AvanceCelda( oForm, nMargen + aCol[ 5 ] + 10, nY, 150, nRen, "", oFontB, NIL ), ;
                       OG_AvanceCelda( oForm, nMargen + aCol[ 6 ], nY - 2, 26, nRen + 2, "", oFontIco, NIL ) } )
      nY += nRen
   NEXT
   nY += 16

   WITH OBJECT oLbl := TLabel():New( oForm )
      :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 3 * 27 )
      :cText       := IIF( nFacturas < Len( aFilas ), "Ya timbradas (se omiten): " + AllTrim( Str( Len( aFilas ) - nFacturas ) ) + CRLF, "" ) + ;
                      IIF( nVer < Len( aFilas ), "Se ven " + AllTrim( Str( nVer ) ) + " de " + AllTrim( Str( Len( aFilas ) ) ) + ;
                           " facturas; la lista avanza sola al timbrar." + CRLF, "" ) + ;
                      OG_TextoAmbientePAC()
      :lParentFont := .F.
      :oFont       := oFontB
      :nClrText    := RGB( 20, 50, 100 )
      :Create()
   END
   h[ "resumen" ] := oLbl

   WITH OBJECT oPanel := TPanel():New( oForm )
      :SetBounds( 0, nAlto - 64, nAncho, 64 )
      :nAlign := alBOTTOM
      :Create()
   END
   WITH OBJECT h[ "boton" ] := TButton():New( oPanel )
      :SetBounds( nAncho - nMargen - 160, 12, 160, 40 )
      :cText       := "Timbrar " + AllTrim( Str( nFacturas ) )
      :lParentFont := .F.
      :oFont       := oFontB
      :OnClick     := {|| OG_AvanceBoton( h, "TIMBRAR" ) }
      :OnKeyDown   := {| oSender, nKey | IIF( nKey == VK_ESCAPE, OG_AvanceBoton( h, "REGRESAR" ), NIL ) }
      :Create()
   END
   WITH OBJECT h[ "regresar" ] := TButton():New( oPanel )
      :SetBounds( nAncho - nMargen - 160 - 16 - 130, 12, 130, 40 )
      :cText       := "Regresar"
      :lParentFont := .F.
      :oFont       := oFont
      :OnClick     := {|| OG_AvanceBoton( h, "REGRESAR" ) }
      :OnKeyDown   := {| oSender, nKey | IIF( nKey == VK_ESCAPE, OG_AvanceBoton( h, "REGRESAR" ), NIL ) }
      :Create()
   END
   // Cerrar es un botón aparte, en el lugar de Timbrar. Con el mismo botón
   // (deshabilitado y vuelto a habilitar) la ventana no cerraba al terminar.
   WITH OBJECT h[ "botoncerrar" ] := TButton():New( oPanel )
      :SetBounds( nAncho - nMargen - 160, 12, 160, 40 )
      :cText       := "Cerrar"
      :lParentFont := .F.
      :oFont       := oFontB
      :lVisible    := .F.
      :lEnabled    := .F.
      :OnClick     := {|| h[ "cerrar" ] := .T. }
      :OnKeyDown   := {| oSender, nKey | IIF( nKey == VK_ESCAPE, h[ "cerrar" ] := .T., NIL ), NIL }
      :Create()
   END

   h[ "form" ]   := oForm
   h[ "padre" ]  := oPadre
   h[ "filas" ]  := aFilas
   h[ "cerrar" ] := .F.
   h[ "fin" ]    := .F.
   h[ "accion" ] := ""
   h[ "celdas" ] := aCeldas
   h[ "ini" ]    := 1
   h[ "facturas" ] := nFacturas
   h[ "total" ]  := nTotal
   AEval( aFilas, {| a | IIF( a[ 8 ], a[ 6 ] := "YA", NIL ) } )
   OG_AvancePintar( h )
   oForm:Show()
   oPadre:Disable()          // Facturas no se usa ni se cierra mientras se timbra
   h[ "boton" ]:SetFocus()
   ProcessMessages()

RETURN h

//------------------------------------------------------------------------------
// Espera Timbrar o Regresar. Con Timbrar deja la misma ventana lista para el
// avance; con Regresar la cierra y no se timbra nada.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_AvanceConfirmar( h )

   DO WHILE Empty( h[ "accion" ] )
      ProcessMessages()
      hb_idleSleep( 0.05 )
   ENDDO
   IF h[ "accion" ] != "TIMBRAR"
      OG_AvanceCerrar( h )
      RETURN .F.
   ENDIF

   h[ "boton" ]:lVisible       := .F.
   h[ "regresar" ]:lVisible    := .F.
   h[ "botoncerrar" ]:lVisible := .T.      // se habilita al terminar
   h[ "titulo" ]:cText      := "Timbrando " + AllTrim( Str( h[ "facturas" ] ) ) + " factura" + IIF( h[ "facturas" ] == 1, "", "s" ) + ;
                               "  -  Total " + AllTrim( Transform( h[ "total" ], "999,999,999.99" ) )
   h[ "estado" ]:cText      := "Estado"
   h[ "resumen" ]:cText     := "No cierre el programa ni apague el equipo mientras se timbra."
   AEval( h[ "filas" ], {| a | IIF( a[ 8 ], NIL, a[ 6 ] := "ESPERA" ) } )
   OG_AvancePintar( h )
   h[ "titulo" ]:Refresh()
   h[ "estado" ]:Refresh()
   h[ "resumen" ]:Refresh()
   ProcessMessages()

RETURN .T.

//------------------------------------------------------------------------------
// Botones Timbrar y Regresar: solo cuenta el primero que se oprime.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_AvanceBoton( h, cAccion )

   IF Empty( h[ "accion" ] )
      h[ "accion" ] := cAccion
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// Alt+F4: antes de timbrar es Regresar; mientras se timbra no hace nada; al
// terminar es Cerrar. La ventana siempre la cierra OG_AvanceCerrar.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_AvanceAlCerrar( h )

   IF Empty( h[ "accion" ] )
      h[ "accion" ] := "REGRESAR"
   ELSEIF h[ "fin" ]
      h[ "cerrar" ] := .T.
   ENDIF

RETURN .F.

//------------------------------------------------------------------------------
// Pone en las celdas los datos de las facturas a la vista (desde h["ini"]).
//------------------------------------------------------------------------------
STATIC FUNCTION OG_AvancePintar( h )
   LOCAL n, aF, aC

   FOR n := 1 TO Len( h[ "celdas" ] )
      aF := h[ "filas" ][ h[ "ini" ] + n - 1 ]
      aC := h[ "celdas" ][ n ]
      aC[ 1 ]:cText := aF[ 2 ]
      aC[ 2 ]:cText := aF[ 3 ]
      aC[ 3 ]:cText := aF[ 4 ]
      aC[ 4 ]:cText := AllTrim( Transform( aF[ 5 ], "999,999,999.99" ) )
      OG_AvanceCeldaEstado( aC, aF[ 6 ] )
      AEval( aC, {| o | o:Refresh() } )
   NEXT

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION OG_AvanceCeldaEstado( aC, cEstado )
   LOCAL cTexto := "", cIcono := "", nColor := RGB( 130, 130, 130 )

   DO CASE
   CASE cEstado == "ESPERA"
      cTexto := "EN ESPERA"
   CASE cEstado == "YA"
      cTexto := "YA TIMBRADA"
   CASE cEstado == "TIMBRANDO"
      cTexto := "TIMBRANDO..."
      nColor := RGB( 0, 70, 200 )
   CASE cEstado == "TIMBRADO"
      cTexto := "TIMBRADO"
      cIcono := Chr( 252 )          // Wingdings: palomita
      nColor := RGB( 0, 140, 60 )
   CASE cEstado == "ERROR"
      cTexto := "SIN TIMBRAR"
      cIcono := Chr( 251 )          // Wingdings: X
      nColor := RGB( 200, 0, 0 )
   ENDCASE
   aC[ 5 ]:nClrText := nColor
   aC[ 5 ]:cText    := cTexto
   aC[ 6 ]:nClrText := nColor
   aC[ 6 ]:cText    := cIcono

RETURN NIL

//------------------------------------------------------------------------------
// Cierra la ventana de avance. Facturas se habilita ANTES de cerrarla: si no,
// Windows activa otra ventana.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_AvanceCerrar( h )

   IF HB_ISHASH( h )
      h[ "cerrar" ] := .T.
      h[ "padre" ]:Enable()
      h[ "form" ]:End()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION OG_AvanceCelda( oForm, nX, nY, nAncho, nAlto, cTexto, oFont, nColor, lDerecha )
   LOCAL oLbl

   WITH OBJECT oLbl := TLabel():New( oForm )
      :SetBounds( nX, nY, nAncho, nAlto )
      :cText       := cTexto
      :lParentFont := .F.
      :oFont       := oFont
      IF HB_ISLOGICAL( lDerecha ) .AND. lDerecha
         :nAlignment := taRIGHT
      ENDIF
      IF HB_ISNUMERIC( nColor )
         :nClrText := nColor
      ENDIF
      :Create()
   END

RETURN oLbl

//------------------------------------------------------------------------------
// Cambia el estado del renglón n: "TIMBRANDO", "TIMBRADO", "ERROR" o "YA".
//------------------------------------------------------------------------------
STATIC FUNCTION OG_AvanceEstado( h, n, cEstado )
   LOCAL nVer, aC

   IF ! HB_ISHASH( h ) .OR. n < 1 .OR. n > Len( h[ "filas" ] )
      RETURN NIL
   ENDIF
   IF cEstado == "TIMBRANDO"
      h[ "padre" ]:Disable()     // un mensaje de error de la anterior la habilita al cerrarse
   ENDIF
   h[ "filas" ][ n ][ 6 ] := cEstado
   nVer := Len( h[ "celdas" ] )
   IF n >= h[ "ini" ] + nVer
      h[ "ini" ] := n - nVer + 1
      OG_AvancePintar( h )
   ELSE
      aC := h[ "celdas" ][ n - h[ "ini" ] + 1 ]
      OG_AvanceCeldaEstado( aC, cEstado )
      aC[ 5 ]:Refresh()
      aC[ 6 ]:Refresh()
   ENDIF
   ProcessMessages()

RETURN NIL

//------------------------------------------------------------------------------
// Fin: resumen y botón Cerrar. Con "Timbrar y apagar" se cierra a los 5 segundos.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_AvanceTerminar( h, nOk, nTotalOk, nFallas, lApagar )
   LOCAL cTexto, nSeg, cFolios := ""

   IF ! HB_ISHASH( h )
      RETURN NIL
   ENDIF
   cTexto := "Facturas timbradas: " + AllTrim( Str( nOk ) ) + ;
             "     Total timbrado: " + AllTrim( Transform( nTotalOk, "999,999,999.99" ) )
   IF nFallas > 0
      cTexto += CRLF + "No se timbraron " + AllTrim( Str( nFallas ) ) + ;
                " (en rojo): revise el mensaje de error de cada una y vuelva a timbrarlas."
   ENDIF
   IF nFallas > 0 .AND. Len( h[ "celdas" ] ) < Len( h[ "filas" ] )
      // No se ven todas: los folios sin timbrar van en el resumen.
      AEval( h[ "filas" ], {| a | IIF( a[ 6 ] == "ERROR", cFolios += " " + a[ 2 ], NIL ) } )
      cTexto += CRLF + Left( "Sin timbrar:" + cFolios, 110 )
   ELSE
      cTexto += CRLF + OG_TextoAmbientePAC()
   ENDIF
   h[ "titulo" ]:cText     := "Timbrado terminado: " + AllTrim( Str( nOk ) ) + " de " + AllTrim( Str( h[ "facturas" ] ) ) + ;
                              " factura" + IIF( h[ "facturas" ] == 1, "", "s" )
   h[ "titulo" ]:Refresh()
   h[ "resumen" ]:nClrText := IIF( nFallas > 0, RGB( 200, 0, 0 ), RGB( 0, 120, 50 ) )
   h[ "resumen" ]:cText    := cTexto
   h[ "resumen" ]:Refresh()
   h[ "fin" ] := .T.
   h[ "botoncerrar" ]:lEnabled := .T.
   h[ "padre" ]:Disable()
   h[ "form" ]:SetFocus()
   h[ "botoncerrar" ]:SetFocus()
   ProcessMessages()
   OG_LogVarias( "Ventana: termino, espera Cerrar" )

   nSeg := Seconds()
   DO WHILE ! h[ "cerrar" ]
      ProcessMessages()
      // Si algo deja deshabilitada la ventana o el botón, no se podría cerrar.
      IF ! IsWindowEnabled( h[ "form" ]:Handle ) .OR. ! IsWindowEnabled( h[ "botoncerrar" ]:Handle )
         OG_LogVarias( "Ventana: estaba deshabilitada, se habilita" )
         h[ "form" ]:Enable()
         h[ "botoncerrar" ]:Enable()
         h[ "botoncerrar" ]:SetFocus()
      ENDIF
      hb_idleSleep( 0.05 )
      IF lApagar .AND. Seconds() - nSeg > 5
         EXIT
      ENDIF
   ENDDO
   OG_LogVarias( "Ventana: se oprimio Cerrar" )
   OG_AvanceCerrar( h )
   OG_LogVarias( "Ventana: cerrada" )

RETURN NIL

//------------------------------------------------------------------------------
// Nombre de la forma de pago (catálogo del SAT) para la ventana de avance.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_NombreFormaPago( xClave )
   LOCAL cClave := OG_Txt( xClave ), cNombre, n

   IF Empty( cClave )
      RETURN "(sin forma de pago)"
   ENDIF
   cNombre := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                 "SELECT nombre_pago FROM cat_formaspago WHERE id_formaspago=?", cClave ) )

   cNombre := Upper( IIF( HB_ISCHAR( cNombre ) .AND. ! Empty( cNombre ), AllTrim( cNombre ), cClave ) )
   // Upper() no cambia las letras con acento (salía CRéDITO).
   FOR n := 1 TO 6
      cNombre := StrTran( cNombre, SubStr( "áéíóúñ", n, 1 ), SubStr( "ÁÉÍÓÚÑ", n, 1 ) )
   NEXT

RETURN cNombre

//------------------------------------------------------------------------------
// Renglon de la lista que va en la global por kilos: tarjeta de credito o
// debito, con kilos (12 total, 13 por facturar) e importe (8). Las ventas
// normales quedaban como renglones en cero.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_VentaPorKilos( aVenta )

   IF Len( aVenta ) < 13 .OR. ! HB_ISCHAR( aVenta[6] )
      RETURN .F.
   ENDIF
   IF ! ( aVenta[6]="Credito" .OR. aVenta[6]="Debito" )
      RETURN .F.
   ENDIF

RETURN StrValueField( aVenta[8] ) > 0 .AND. ;
       ( StrValueField( aVenta[12] ) > 0 .OR. StrValueField( aVenta[13] ) > 0 )

//------------------------------------------------------------------------------
// Siguiente folio de factura: el mayor entre el contador de la empresa y el
// ultimo folio grabado con la MISMA serie, mas 1. Antes, con el contador 2 o mas
// folios abajo del ultimo, se repetia el ultimo; y con serie Val() daba 0.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_SiguienteFolio( xContador, xSerie )

   LOCAL cSerie := IIF( HB_ISCHAR( xSerie ), AllTrim( xSerie ), "" )
   LOCAL cNumero := "SUBSTRING(folio_factura," + hb_NToS( Len( cSerie ) + 1 ) + ")"
   LOCAL xUltimo

   xUltimo := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                 "SELECT MAX(CAST(" + cNumero + " AS UNSIGNED)) FROM facturas_historico " + ;
                 "WHERE id_empresa=? AND LEFT(folio_factura," + hb_NToS( Len( cSerie ) ) + ")=? " + ;
                 "AND " + cNumero + " REGEXP '^[0-9]{1,8}$'", AppData:cIDCompany, cSerie ) )

RETURN Max( Val( hb_ValToStr( xContador ) ), Val( hb_ValToStr( xUltimo ) ) ) + 1

//------------------------------------------------------------------------------
// Va al registro de la factura: por RecNo y, si el folio no coincide (el
// conjunto se reordenó), la busca por folio. Registro en OG_TIMBRAR_VARIAS.log.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_IrAFactura( oHist, nRecNo, cFolio )

   oHist:GoTo( nRecNo )
   IF OG_Txt( oHist:folio_factura ) == cFolio
      RETURN .T.
   ENDIF
   OG_LogVarias( "RecNo " + AllTrim( Str( nRecNo ) ) + " trae " + OG_Txt( oHist:folio_factura ) + ;
                 " en lugar de " + cFolio + ": se busca por folio" )
   oHist:GoTop()
   DO WHILE ! oHist:Eof()
      IF OG_Txt( oHist:folio_factura ) == cFolio
         RETURN .T.
      ENDIF
      oHist:Skip()
   ENDDO
   OG_LogVarias( "Folio " + cFolio + " no encontrado en la lista" )

RETURN .F.

//------------------------------------------------------------------------------
// Tickets con factura de cliente timbrada y vigente entre dos fechas de venta:
// { "aaaammdd|folio" => importe facturado sin propina ni comision }.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_TicketsFacturados( dIni, dFin )
   LOCAL hRes := { => }, aFilas, hFila

   IF ! HB_ISDATE( dIni ) .OR. Empty( dIni )
      RETURN hRes
   ENDIF
   IF ! HB_ISDATE( dFin ) .OR. Empty( dFin )
      dFin := dIni
   ENDIF
   TRY
      aFilas := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT DATE_FORMAT(fecha_venta,'%Y%m%d') AS fecha, folio_venta AS folio, " + ;
         "SUM(total-COALESCE(propina_facturada,0)-COALESCE(comision_facturada,0)) AS importe " + ;
         "FROM facturas_historico WHERE id_empresa=? AND fecha_venta>=? AND fecha_venta<=? " + ;
         "AND COALESCE(uuid,'')<>'' AND COALESCE(vigente,'')<>'X' AND COALESCE(estatus,'') NOT IN ('X','C') " + ;
         "AND COALESCE(tipo_factura,'')<>'Global' AND COALESCE(tipo_comprobante,'I') NOT IN ('E','P') " + ;
         "AND COALESCE(folio_venta,'') NOT IN ('','0') GROUP BY 1,2", ;
         AppData:cIDCompany, DToS( dIni ), DToS( dFin ) ) )
      IF HB_ISARRAY( aFilas )
         FOR EACH hFila IN aFilas
            hRes[ AllTrim( hb_ValToStr( hFila[ "fecha" ] ) ) + "|" + AllTrim( hb_ValToStr( hFila[ "folio" ] ) ) ] := ;
               Val( hb_ValToStr( hFila[ "importe" ] ) )
         NEXT
      ELSE
         OG_LogVarias( "Global: no se pudieron leer los tickets facturados: " + hb_ValToStr( AppData:oMySQLMain:cLastError ) )
      ENDIF
   CATCH
      OG_LogVarias( "Global: error al leer los tickets facturados" )
   END TRY

RETURN hRes

//------------------------------------------------------------------------------
STATIC FUNCTION OG_LogVarias( cTexto )
   LOCAL cArch := hb_DirBase() + "OG_TIMBRAR_VARIAS.log", nH

   nH := IIF( File( cArch ), FOpen( cArch, FO_READWRITE ), FCreate( cArch ) )
   IF nH != F_ERROR
      FSeek( nH, 0, FS_END )
      FWrite( nH, DToC( Date() ) + " " + Time() + "  " + cTexto + Chr( 13 ) + Chr( 10 ) )
      FClose( nH )
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// .T. si el valor es el texto "Manual" (tolera NIL, numeros u otros tipos:
// en algunas bases anticipo_concepto no es texto y "==" daba BASE/1070)
STATIC FUNCTION OG_EsManual( xValor )
RETURN HB_ISSTRING( xValor ) .AND. AllTrim( xValor ) == "Manual"

//------------------------------------------------------------------------------
// Empresa RESICO (regimen 626) que factura un ticket a una persona moral (RFC de
// 12 caracteres): retiene 1.25% de ISR en cada renglon, igual que la Captura manual.
// Se conserva el total del ticket: total = base + IVA - ISR, con
// base = total / ( 1 + tasa IVA - 0.0125 ).
STATIC FUNCTION OG_RetencionISRAutomatica( Self )
   LOCAL cRFC, cRegimen, nTasaISR, nTasaIVA, nCant, nUnitario, nBase, nIVA, nISR
   LOCAL nRenglones, lDescuento, nTotalISR

   nTasaISR := 0.0125
   cRFC     := IIF( HB_ISSTRING( ::oED_RFC:Value ), AllTrim( ::oED_RFC:Value ), "" )
   cRegimen := ""
   IF ::oSQLEmpresas:FieldExist( "regimen_fiscal" ) .AND. HB_ISSTRING( ::oSQLEmpresas:regimen_fiscal )
      cRegimen := AllTrim( ::oSQLEmpresas:regimen_fiscal )
   ENDIF
   IF Len( cRFC ) != 12 .OR. cRegimen != "626"
      RETURN NIL
   ENDIF

   nRenglones := 0
   lDescuento := .F.
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         nRenglones++
         IF OG_Num( :descuento ) > 0
            lDescuento := .T.
         ENDIF
         :Skip()
      ENDDO
   END WITH
   IF nRenglones == 0
      RETURN NIL
   ENDIF
   // Renglon con descuento: se toma su total neto (ya con el descuento) y el
   // descuento queda en 0; el CFDI lleva el precio neto, sin atributo Descuento.
   // Antes mandaba a la Captura manual (2026-12-22). Las importaciones de ticket
   // graban descuento 0, asi que esto solo pasa si el renglon se capturo a mano.

   nTotalISR := 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         nCant := OG_Num( :cantidad )
         IF nCant <= 0
            nCant := 1
         ENDIF
         nTasaIVA  := IIF( OG_Num( :iva_importe ) > 0, OG_Num( ::oED_IVA:Value ) / 100, 0 )
         nUnitario := Round( ( OG_Num( :total ) / nCant ) / ( 1 + nTasaIVA - nTasaISR ), 2 )
         nBase     := Round( nUnitario * nCant, 2 )
         nIVA      := Round( nBase * nTasaIVA, 2 )
         nISR      := Round( nBase * nTasaISR, 2 )
         nTotalISR += nISR
         :Edit()
         :precio          := nUnitario
         :precio_iva      := Round( nUnitario * ( 1 + nTasaIVA ), 2 )
         :subtotal        := nBase
         :subtotal_coniva := nBase + nIVA
         :iva_importe     := nIVA
         :total           := nBase + nIVA - nISR
         :retener_isr     := nTasaISR
         :isr_retenido    := nISR
         IF lDescuento
            :descto1             := 0
            :descuento           := 0
            :subtotal_descuentos := 0
         ENDIF
         :Update()
         :Skip()
      ENDDO
      :GoTop()
   END WITH

   // Aviso visible: antes se aplicaba sin decir nada y no se sabia si se calculo (2026-12-22).
   InfoGrande( "Se aplicó la retención de ISR del 1.25%" + CRLF + CRLF + ;
               "Cliente persona moral: " + cRFC + CRLF + ;
               "Empresa en RESICO (626)" + CRLF + CRLF + ;
               "ISR retenido: $ " + AllTrim( Transform( nTotalISR, "999,999,999.99" ) ) + CRLF + ;
               "Renglones: " + hb_NToS( nRenglones ) + CRLF + CRLF + ;
               "El total del ticket no cambia.", "Retención de ISR" )

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION OG_Num( xValor )
RETURN IIF( HB_ISNUMERIC( xValor ), xValor, 0 )

//------------------------------------------------------------------------------
// Folio de venta que no se encontro cobrado en la fecha capturada: busca el
// mismo folio en cualquier fecha y estado (ultimas 5) y dice la causa: otra
// fecha, no cobrado, o no existe. Sin conexion a OG Touch: el aviso de siempre.
//------------------------------------------------------------------------------
STATIC FUNCTION OG_AvisoFolioNoExiste( cFolio, dFecha )
   LOCAL aFilas, hFila, cLista := "", lMismaFecha := .F., cFecha, cSta
   LOCAL cFechaCap := IIF( HB_ISDATE( dFecha ), DToS( dFecha ), "" )

   cFolio := StrTran( AllTrim( hb_ValToStr( cFolio ) ), "'", "" )

   TRY
      IF HB_ISOBJECT( AppData:oDSOreGTouch ) .AND. ! Empty( cFolio )
         aFilas := AppData:oDSOreGTouch:QueryArrayHash( ;
            "SELECT DATE_FORMAT(fecha_venta,'%Y%m%d') AS fecha, " + ;
            "COALESCE(sta_cobrada,'') AS sta_cobrada, COALESCE(sta_venta,'') AS sta_venta, " + ;
            "COALESCE(tot_venta,0) AS tot_venta FROM mesas_historico " + ;
            "WHERE folio_venta='" + cFolio + "' ORDER BY fecha_venta DESC LIMIT 5" )
      ENDIF
   CATCH
      aFilas := NIL
   END TRY

   IF ! HB_ISARRAY( aFilas )
      AvisoGrande( "El folio de venta " + cFolio + " no se encontró cobrado en esa fecha." + CRLF + CRLF + ;
                   "Si el folio está bien escrito, la venta está CANCELADA" + CRLF + ;
                   "(directamente o por un traspaso entre mesas).", "Folio de venta" )
      RETURN NIL
   ENDIF

   IF Len( aFilas ) == 0
      AvisoGrande( "No hay ninguna venta con el folio " + cFolio + " en Oregano-Gourmet," + CRLF + ;
                   "en ninguna fecha." + CRLF + CRLF + ;
                   "Revise el número de folio.", "Folio de venta" )
      RETURN NIL
   ENDIF

   FOR EACH hFila IN aFilas
      cFecha := AllTrim( hb_ValToStr( hFila[ "fecha" ] ) )
      cSta   := AllTrim( hb_ValToStr( hFila[ "sta_cobrada" ] ) )
      IF Empty( cSta )
         cSta := AllTrim( hb_ValToStr( hFila[ "sta_venta" ] ) )
      ENDIF
      IF cFecha == cFechaCap
         lMismaFecha := .T.
      ENDIF
      cLista += "   " + DToC( SToD( cFecha ) ) + "    " + IIF( Empty( cSta ), "(sin estado)", cSta ) + ;
                "    total " + AllTrim( Transform( Val( hb_ValToStr( hFila[ "tot_venta" ] ) ), "999,999,999.99" ) ) + CRLF
   NEXT

   AvisoGrande( "El folio de venta " + cFolio + " no está cobrado el " + ;
                IIF( Empty( cFechaCap ), "día capturado", DToC( SToD( cFechaCap ) ) ) + "." + CRLF + CRLF + ;
                "En Oregano-Gourmet se encontró así:" + CRLF + cLista + CRLF + ;
                IIF( lMismaFecha, ;
                     "La venta de ese día no está cobrada: primero ciérrela y cóbrela en Oregano-Gourmet," + CRLF + ;
                     "o está cancelada (directamente o por un traspaso entre mesas).", ;
                     "La venta es de otra fecha: cambie la fecha de venta y vuelva a buscar." ), ;
                "Folio de venta" )

RETURN NIL
