/*
 * Proyecto: SoftAdmin
 * Modulo: BrwFacturasSIA.prg
 * Clase: TFormFacturaSIA
 * Funcion: Facturacion electronica y operaciones relacionadas.
 */

#include "Xailer.ch"
#include "fileio.ch"

#define EMAIL_CFDI 1

STATIC nLenPagos,dFecha_Global,xFolio_Global,cEmpresa_Global

CLASS TFormFacturaSIA FROM TForm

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
   COMPONENT oLBE_NombreCliente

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
   COMPONENT oBevel13
   COMPONENT oLB_Sucursal
   COMPONENT oLB_PAC
   COMPONENT oTimerCount
   COMPONENT oBrwDetalleColumn6
   COMPONENT oSQLiteDS
   COMPONENT oMemDSUUID
   COMPONENT oFolderPage3
   COMPONENT oFolderPage4
   COMPONENT oBevel21
   COMPONENT oBevel49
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
   COMPONENT oBrwNotasDeVentaColumn8
   COMPONENT oSQLGenerico
   COMPONENT oFolderPage8
   COMPONENT oBevel60
   COMPONENT oBV_UUIDMain
   COMPONENT oGB_NotaDeVenta
   COMPONENT oSQLHistorico
   COMPONENT oSQLItems
   COMPONENT oFolderGlobal
   COMPONENT oFolderPage5
   COMPONENT oBrwNotasDeVenta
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
   COMPONENT oBV_ImgOG
   COMPONENT oPM_BrowseMain
   COMPONENT oArrayBrowse1Column2
   COMPONENT oArrayBrowse1Column3
   COMPONENT oArrayBrowse1Column4
   COMPONENT oArrayBrowse1Column5
   COMPONENT oArrayBrowse1Column6
   COMPONENT oArrayBrowse1Column7
   COMPONENT oBevel62
   COMPONENT oBtnUndoGlobal
   COMPONENT oBtnGrabarFacturaGlobal
   COMPONENT oBevel64
   COMPONENT oRM_Ventas
   COMPONENT oBrwUUIDColumn1
   COMPONENT oBrwUUIDColumn2
   COMPONENT oBrwUUIDColumn3
   COMPONENT oBrwUUIDColumn4
   COMPONENT oBrwUUIDColumn5
   COMPONENT oBrwUUIDColumn6
   COMPONENT oBrwUUIDColumn7
   COMPONENT oBrwUUIDColumn8
   COMPONENT oBevel68
   COMPONENT oBevel69
   COMPONENT oLabel329
   COMPONENT oLabel273
   COMPONENT oLabel328
   COMPONENT oLabel282
   COMPONENT oLabel350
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
   COMPONENT oBevel51
   COMPONENT oBV_ItemPagos
   COMPONENT oBevel71
   COMPONENT oLabel354
   COMPONENT oBtnAddDR
   COMPONENT oBtnDelDR
   COMPONENT oBV_OkCancel
   COMPONENT oBtnUndoPagos
   COMPONENT oSQLPagos
   COMPONENT oBrwDetalleMain
   COMPONENT oBevel87
   COMPONENT oBevel88
   COMPONENT oNE_IVAsia
   COMPONENT oNE_TotalSIA
   COMPONENT oLabel141
   COMPONENT oED_FechaUnoFiltro
   COMPONENT oLabel314
   COMPONENT oED_FechaDosFiltro
   COMPONENT oBtnEjecutar
   COMPONENT oBV_Clientes
   COMPONENT oBtnDoctos
   COMPONENT oBevel46
   COMPONENT oBevel45
   COMPONENT oBevel47
   COMPONENT oLabel319
   COMPONENT oRE_LeerPDF
   COMPONENT oBevel139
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
   COMPONENT oBrwUUID_Main
   COMPONENT oBevel170
   COMPONENT oBrwDoctosRelColumn1
   COMPONENT oBrwDoctosRelColumn2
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
   COMPONENT oBevel80
   COMPONENT oED_IVA
   COMPONENT oBevel81
   COMPONENT oED_Vendedor
   COMPONENT oLabel430
   COMPONENT oNE_HoraFacturaPagos
   COMPONENT ED_RfcPagosExit
   COMPONENT ED_UsoCFDIPagosExit
   COMPONENT ED_RegimenPagosExit
   COMPONENT oNE_ClaveClientePagos
   COMPONENT oBV_DatosCFDI
   COMPONENT oBevel134
   COMPONENT oLabel176
   COMPONENT oLabel177
   COMPONENT oLabel184
   COMPONENT oLabel178
   COMPONENT oLabel180
   COMPONENT oLabel179
   COMPONENT oLabel185
   COMPONENT oLabel186
   COMPONENT oLabel393
   COMPONENT oLabel368
   COMPONENT oLabel394
   COMPONENT oLabel347
   COMPONENT oLabel348
   COMPONENT oLabel285
   COMPONENT oLabel395
   COMPONENT oBevel135
   COMPONENT oNE_FolioFacturaGlobal
   COMPONENT oBevel136
   COMPONENT oED_FechaFacturaGlobal
   COMPONENT oNE_TimeFacturaGlobal
   COMPONENT oCbxTipoDoctoGlobal
   COMPONENT oBevel137
   COMPONENT oED_RfcClienteGlobal
   COMPONENT oNE_IDClienteGlobal
   COMPONENT oCbxFormaPagoGlobal
   COMPONENT oCbxMetodoPagoGlobal
   COMPONENT oCbxTipoIvaGlobal
   COMPONENT oCbxUsoCfdiGlobal
   COMPONENT oCbxPeriocidad
   COMPONENT oCbxNumeroMes
   COMPONENT oED_NumeroAnio
   COMPONENT oCbxDetalleFolios
   COMPONENT oCbxIVA
   COMPONENT oBevel138
   COMPONENT oED_FechaNotasVenta
   COMPONENT oED_FechaNVFinal
   COMPONENT oBevel118
   COMPONENT oED_FolioInicial
   COMPONENT oED_FolioFinal
   COMPONENT oBevel72
   COMPONENT oBtnOkFacturaGlobal
   COMPONENT oBtnExcel
   COMPONENT oBtnFilterFacturas
   COMPONENT oBrwUUIDColumn10
   COMPONENT oSplitter1
   COMPONENT oBtnEditDomicilio
   COMPONENT oLabel437
   COMPONENT oLabel438
   COMPONENT oLabel439
   COMPONENT oLabel440
   COMPONENT oLabel442
   COMPONENT oNE_ImporteISRmain
   COMPONENT oED_SaldoFactura
   COMPONENT oBtnXML2SQL
   COMPONENT oLabel444
   COMPONENT oBevel189
   COMPONENT oNE_ComprobantePagos
   COMPONENT oCbxFiltroEspecial
   COMPONENT oLabel400
   COMPONENT oSQLDoctosDR
   COMPONENT oBrwUUIDColumn11
   COMPONENT oBtnObservaciones
   COMPONENT oBevel61
   COMPONENT oBtnEditarConcepto
   COMPONENT oBtnSaveConcepto
   COMPONENT oBV_MenuLeft
   COMPONENT oBtnAddItem
   COMPONENT oBtnBrowseDetalle
   COMPONENT oBtnDelItem
   COMPONENT oBtnNotas
   COMPONENT oBtnDescuento
   COMPONENT oBtnComplementoINE
   COMPONENT oBtnDoctosNC
   COMPONENT oBtnImportarNC
   COMPONENT oBrwDetalle
   COMPONENT oBrwDetalleColumn1
   COMPONENT oBV_Totales
   COMPONENT oBevel16
   COMPONENT oBV_VentasOG
   COMPONENT oBevel17
   COMPONENT oLabel152
   COMPONENT oBV_DatosCaja
   COMPONENT oBtnImportarVenta
   COMPONENT oBevel90
   COMPONENT oLabel111
   COMPONENT oLabel113
   COMPONENT oLabel143
   COMPONENT oLabel363
   COMPONENT oCbxCajas
   COMPONENT oED_FechaVenta
   COMPONENT oED_FolioVenta
   COMPONENT oED_TotalVentaOG
   COMPONENT oBV_MenuBotones
   COMPONENT oBevel12
   COMPONENT oGB_Aceptar
   COMPONENT oGB_Cancelar
   COMPONENT oNE_Vendedor
   COMPONENT oBevel190
   COMPONENT oBtnBorrarDetalle
   COMPONENT oBntOtroFolioSIA
   COMPONENT oED_DiasCredito
   COMPONENT oNE_FechaPago
   COMPONENT oED_Descuento
   COMPONENT oLabel100
   COMPONENT oLabel101
   COMPONENT oLabel445
   COMPONENT oLabel447
   COMPONENT oBevel191
   COMPONENT oNE_SumaMenosDescto
   COMPONENT oLabel448
   COMPONENT oNE_DescuentoSIA
   COMPONENT oNE_SubTotalSIA
   COMPONENT oFontBrw AS TFont
   COMPONENT oBtnFechaHora
   COMPONENT oBrwFacturasMod
   COMPONENT oBevel15
   COMPONENT oLabel151
   COMPONENT oLabel351
   COMPONENT oMemo_Notes
   COMPONENT oBevel192
   COMPONENT oLabel449
   COMPONENT oLabel450
   COMPONENT oLabel451
   COMPONENT oNE_FechaDeVenta
   COMPONENT oNE_FolioDeVenta
   COMPONENT oNE_TotalTicket
   COMPONENT oBevel73
   COMPONENT oLabel93
   COMPONENT oLabel94
   COMPONENT oLabel147
   COMPONENT oLabel96
   COMPONENT oLabel446
   COMPONENT oLabel97
   COMPONENT oLabel98
   COMPONENT oLabel148
   COMPONENT oLabel149
   COMPONENT oLabel362
   COMPONENT oLabel103
   COMPONENT oLB_IVA
   COMPONENT oLabel357
   COMPONENT oLB_CondicionPago
   COMPONENT oBtnRizeTotales
   COMPONENT oBevel193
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
   COMPONENT oNE_ImporteDescuento
   COMPONENT oNE_SubDescuento
   COMPONENT oBevel94
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_SubIVA
   COMPONENT oNE_TotalGeneral
   COMPONENT oBtnUpDatePagos
   COMPONENT oTF_Browses
   COMPONENT oTFP_BrowseMod
   COMPONENT oTFP_BrowseOld
   COMPONENT oDBBrowse2Column1
   COMPONENT oDBBrowse2Column2
   COMPONENT oDBBrowse2Column3
   COMPONENT oDBBrowse2Column4
   COMPONENT oDBBrowse2Column5
   COMPONENT oDBBrowse2Column6
   COMPONENT oDBBrowse2Column7
   COMPONENT oDBBrowse2Column8
   COMPONENT oTFP_SQLFiltro
   COMPONENT oBrwFacturasFiltro
   COMPONENT oSQLFiltro
   COMPONENT oTimerFilter
   COMPONENT oBevel194
   COMPONENT oNE_RazonSocial
   COMPONENT oBtnMayMin
   COMPONENT oBevel195
   COMPONENT oNE_SubTGlobalSIA
   COMPONENT oBevel196
   COMPONENT oNE_DesctoGlobalSIA
   COMPONENT oBevel197
   COMPONENT oNE_IvaGlobalSIA
   COMPONENT oBevel198
   COMPONENT oNE_TotalGlobalSIA
   COMPONENT oBevel199
   COMPONENT oNE_ImporteSAT
   COMPONENT oLabel452
   COMPONENT oMenuNotas
   COMPONENT oPM_EnviarCorreo
   COMPONENT oBtnBloquearCliente
   COMPONENT oBtnToExcel
   COMPONENT oBrwDetalleColumn10
   COMPONENT oLabel414
   COMPONENT oPDFFastReport
   COMPONENT oChkRelojFacturaGlobal
   COMPONENT oLabel453
   COMPONENT oCbxConSinIVA
   COMPONENT oMemDSDetalleSIA
   COMPONENT oTimerFacturaGlobal
   COMPONENT oBevel201
   COMPONENT oED_YearGenerico
   COMPONENT oLabel412
   COMPONENT oCbxPeriocidadGenerico
   COMPONENT oLabel413
   COMPONENT oCbxMesGenerico
   COMPONENT oBevel202
   COMPONENT oBrwDoctosRel
   COMPONENT oBrwDoctosRelColumn3
   COMPONENT oBrwDoctosRelColumn4
   COMPONENT oMemoNotas
   COMPONENT oTFP_FacturasPPD
   COMPONENT oDBBrowse1Column1
   COMPONENT oDBBrowse1Column2
   COMPONENT oDBBrowse1Column3
   COMPONENT oDBBrowse1Column4
   COMPONENT oDBBrowse1Column5
   COMPONENT oDBBrowse1Column6
   COMPONENT oDBBrowse1Column7
   COMPONENT oDBBrowse1Column8
   COMPONENT oBevel203
   COMPONENT oBtnVerTotalesBottom
   COMPONENT oBtnVerComplementos
   COMPONENT oBtnVerDoctosRel
   COMPONENT oBevel204
   COMPONENT oED_CondicionPago
   COMPONENT oCbxCondiciones

   DATA lAddChg,lClosed,lRfcOk,lEditarFactura,lExisteVenta,lAddItems,lAddOther,lEditarPago  INIT .F.
   DATA aNotas,aCuartos,aCajas,aSales,aFoliosVenta INIT {}
   // Barra de botones con texto debajo de las fechas (creada en codigo, no
   // esta en el .xfm): reemplaza los botones de icono de oBevel60.
   DATA oBV_BarraFact
   DATA cID_Cliente,nDevice,aTerminales,nSumaDeIVA,cType_Customer,nCapturaItem
   DATA oFontNegrita,nContadoRec
   DATA cUUIDConsultar INIT ""
   DATA oCobranzaPPD                   // ModCobranzaPPD.prg, pestana 3 con CxC
   DATA lCobranzaPPD INIT .F.          // .T. mientras la pestana 3 muestra la cobranza
   DATA lLocalizando INIT .F.          // IrAFactura recarga Ultimas facturas sin mostrarla
   DATA lRefrescarFiltro INIT .F.      // un proceso de Facturas filtradas: refrescar su renglon
   DATA lHistoricoPorFechas INIT .T.   // .T. si oSQLHistorico se cargo con las fechas de la barra (Ejecutar)

   DATA cIdItemNC       INIT ""
   DATA cNombreItemNC   INIT ""
   DATA nImporteNC      INIT 0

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
   METHOD CrearComplementoPago( oSender )
   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD TabCtrlKeyDown( oSender, nKey, nFlags )
   METHOD EditRecord()
   METHOD BrwFacturasColumn1GetData( oSender, @Value, @nImage )
   METHOD BrwFacturasColumn2GetData( oSender, @Value, @nImage )
   METHOD CalculaLinea( nLinea, lRefresh )
   METHOD CalculaTotal( lRefreshBrowse, lGetDto )
   METHOD EnCaptura()
   METHOD FolioCaptura()
   METHOD FechaCaptura()
   METHOD UbicarFacturaCaptura()
   METHOD CalculaTotalGlobal( lRefreshBrowse, lGetDto )
   METHOD ReCalcularIVA( oSender )
   METHOD RellenaCliente( @aClientes )
   METHOD NE_TotalVentaExit( oSender, oNextCtl )
   METHOD Generar_PDF_SinFolio( oSender )
   METHOD Generar_PDF( oSender )
   METHOD Generar_PDF_Filtro(nConFolio,lOpenPDF)
   METHOD Cancelar_CFDI( oSender )
   METHOD Cancelar_Folio()
   METHOD DatasetActivo()
   METHOD FacturaEnHistorico()
   METHOD IrAFactura( cFolio, dFecha )
   METHOD BuscarEnHistorico( cFolio, dFecha )
   METHOD TimbrarSinPreguntar()
   METHOD MenuComplementoPago()
   METHOD VerArchivoXML( oSender )
   METHOD OpenFolderPDF( oSender )
   METHOD OPenFolderXML( oSender )
   METHOD SendEmail( oSender )
   METHOD SendEmailCFDI()
   METHOD SendWhatsApp()
   METHOD CambiarTotales( oSender )
   METHOD TimerCountTimer( oSender )
   METHOD BtnNotasItemClick( oSender )
   METHOD BV_SiaPedidosCheckState( oSender )
   METHOD CbxTipoComprobanteExit( oSender, oNextCtl )
   METHOD BrwFacturasColumn3GetData( oSender, @Value, @nImage )
   METHOD BtnCancelCapturaClick( oSender )
   METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage )
   METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit )

   METHOD GenerarPDFtoEmail()
   METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags )
   METHOD AbreDbfSIA()
   METHOD ImportarVentasDeSIA(oSender)
   METHOD GrabarVentasDeSIA(oSender)
   METHOD ImportarTotalSIA(oSender)
   METHOD GrabarDetalleDeSIA(oSender)
   METHOD GrabarDetalleDeSIA_old(oSender)

   METHOD CopyFolioFactura( oSender )
   METHOD CopyUUID( oSender )
   METHOD CopyRFC( oSender )
   METHOD AddFacturaPagos( oSender )
   METHOD EditarDatosCliente(oSender)
   METHOD EditarFechaHora(oSender)
   METHOD BtnUndoGlobalClick( oSender )
   METHOD BtnGrabarFacturaGlobalClick( oSender )
   METHOD RM_VentasChange( oSender, nIndex, nOldIndex )
   METHOD EditFacturaGlobal(oSender)
   METHOD BuscarClienteEnSia(oSender)
   METHOD BtnAddDRClick( oSender )
   METHOD EditarComplementoPago( oSender )
   METHOD BtnDelDRClick( oSender )
   METHOD OpenFolders( oSender )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD BtnEjecutarClick( oSender )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD ED_RegimenExit( oSender, oNextCtl )
   METHOD ModImprimir( oSender )
   METHOD PrinterCFDI_Carta()
   METHOD PrinterCFDI_Rollo()
   METHOD BtnDoctosClick( oSender )
   METHOD CrearComplementoPago( oSender )
   METHOD ED_SubTotalPagoExit( oSender, oNextCtl )
   METHOD BtnCambiarFechaClick( oSender )
   METHOD BtnCheckBoxClick( oSender )
   METHOD ED_FormaDePagoBtnClick( oSender, Value )
   METHOD ED_FormaDePagoExit( oSender, oNextCtl )
   METHOD ED_MetodoDePagoBtnClick( oSender, Value )
   METHOD ED_MetodoDePagoExit( oSender, oNextCtl )
   METHOD ED_TipoDeImpuestoBtnClick( oSender, Value )
   METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl )
   METHOD ED_VendedorBtnClick( oSender, Value )
   METHOD ED_VendedorExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIPagosBtnClick( oSender, Value )
   METHOD ED_RegimenPagosBtnClick( oSender, Value )

   METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl )
   METHOD ED_RegimenPagosExit( oSender, oNextCtl )
   METHOD CbxFormaPagoGlobalChange( oSender, nIndex, nOldIndex )
   METHOD CbxFormaPagoGlobalExit( oSender, oNextCtl )
   METHOD CbxMetodoPagoExit( oSender, oNextCtl )
   METHOD CbxDetalleFoliosChange( oSender, nIndex, nOldIndex )
   METHOD CbxIVAChange( oSender, nIndex, nOldIndex )
   METHOD ED_FechaNotasVentaExit( oSender, oNextCtl )
   METHOD BtnVentasDelDiaClick( oSender )
   METHOD BtnExcelClick( oSender )
   METHOD ED_RfcPagosExit( oSender, oNextCtl )
   METHOD BtnFilterFacturasClick( oSender )
   METHOD BtnEditDomicilioClick( oSender )
   METHOD PDF_ConFolio( oSender )
   METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex )
   METHOD BtnObservacionesClick( oSender )
   METHOD BtnObservacionesDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD BtnEditarConceptoClick( oSender )
   METHOD BtnSaveConceptoClick( oSender )
   METHOD BtnNewClick( oSender )
   METHOD BtnBrowseItems( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnNotasClick( oSender )
   METHOD BtnComplementoINEClick( oSender )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
   METHOD BtnImportarVentaClick( oSender )
   METHOD ED_FolioVentaExit( oSender, oNextCtl )
   METHOD GB_AceptarClick( oSender )
   METHOD GB_CancelarClick( oSender )
   METHOD BtnBorrarDetalleClick( oSender )
   METHOD BntOtroFolioSIAClick( oSender )
   METHOD ED_DiasCreditoExit( oSender, oNextCtl )
   METHOD Timbrar_VirtualXML( oSender )
   METHOD PDF_VirtualXML( oSender )
   METHOD BrwFacturasModDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect )
   METHOD BrwFacturasModContextMenu( oSender, nX, nY, oCol, nIndex )
   METHOD BrwFacturasModChange( oSender, lRowChanged )
   METHOD FormDestroy( oSender )
   METHOD BrwFacturasModDblClick( oSender, nKeyFlags, oCol, nIndex )
   METHOD BtnFechaHoraClick( oSender )
   METHOD BtnRizeTotalesClick( oSender )
   METHOD ActualizarFacturaDePago()
   METHOD BtnUpDatePagosClick( oSender )
   METHOD BtnUpDatePagosDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD DBBrowse2Column1GetData( oSender, Value, nImage )
   METHOD DBBrowse2Column2GetData( oSender, Value, nImage )
   METHOD DBBrowse2Column3GetData( oSender, Value, nImage )
   METHOD DBBrowse2Column13GetData( oSender, Value, nImage )
   METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow )
   METHOD DBBrowse2Column13DrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect )
   METHOD TF_BrowsesChange( oSender, nIndex, nFromTab )
   METHOD BrwFacturasFiltroChange( oSender, lBookMarkChanged )
   METHOD TimerFilterTimer( oSender )
   METHOD BtnMayMinClick( oSender )
   METHOD NE_RazonSocialExit( oSender, oNextCtl )

   METHOD AgregarNotas()
   METHOD AgregarLeyendas()
   METHOD BtnXML2SQLClick( oSender )
   METHOD BtnBloquearClienteClick( oSender )
   METHOD BtnToExcelClick( oSender )
   METHOD ED_IVAExit( oSender, oNextCtl )
   METHOD PrinterCFDI_Carta( oSender )
   METHOD ChkRelojFacturaGlobalChange( oSender )
   METHOD TimerFacturaGlobal( oSender )
   METHOD BrwFacturasFiltroContextMenu( oSender, nPosX, nPosY )
   METHOD CrearBarraFacturas()
   METHOD BtnMasFacturasClick( oBtn )
   METHOD GenerarCargoCxC( oDS )
   METHOD RecuperarCFDIPendiente()
   METHOD ActualizarMaestroCxC()
   METHOD BtnVerTotalesBottomClick( oSender )
   METHOD BtnVerComplementosClick( oSender )
   METHOD BtnVerDoctosRelClick( oSender )
   METHOD CargarDoctosRel( oDS )
   METHOD ActualizarPagoCxCTimbrado()
   METHOD ConsultarEstatusCancelacion()
   METHOD AgregarFacturaACxC()
   METHOD RefrescarFacturaActual( oFact, lCancelado )
   METHOD LimpiarPanelFactura()
   METHOD BtnRevisarCancelacionesClick( oSender )
   METHOD TrasRevisarCancelaciones( hSum )
   METHOD ED_CondicionPagoBtnClick( oSender, Value )
   METHOD CapturarNotaCredito()
   METHOD GenerarPartidaNotaCredito( cIdItem, nTotal )
   METHOD GrabarDocumentosRelacionadosNC()
   METHOD AutorizarCxC()
   METHOD ColsHistorico( lCatClien )
   METHOD CamposPesados( oDS )
   DATA cColsHistorico INIT ""           // columnas del browse sin las pesadas
   DATA cColDocsRel INIT ""              // columna calculada docs_rel (SIA_ColDocsRel)

   // Autorizacion de CxC de ESTA ventana (Cobranza PPD y menu contextual):
   // hora del ultimo uso; NIL = sin autorizar. Vence a los 10 minutos sin uso.
   DATA tAccesoCxC INIT NIL
   METHOD ActualizarPartidaNotaCredito( cIdItem, nTotal )
   METHOD ActualizarPartidasNotaCredito( cFolio, aConceptos )
   METHOD BtnImportarNCClick( oSender )
   METHOD ImportarArticulosNC()
   METHOD AjustarAplicadoNC( cFolio, cHecho, cAviso )
   METHOD NCConArticulosSIA( cFolio )
   METHOD EsArticuloSIA()
   METHOD IniciarCapturaNC()
   METHOD PanelVentaNC()
   METHOD EsDatoGeneral( oCtl )
   METHOD BtnDoctosCapturaClick( oSender )
   METHOD BorrarRelacionDeConcepto()
   DATA lTimbrarSinPreguntar INIT .F.   // Registrar abono: el timbrado ya se confirmo
   DATA lVentaApagadaNC INIT .F.        // panel de venta apagado por ser Egreso
   METHOD CbxCondicionesExit( oSender, oNextCtl )

ENDCLASS

#include "BrwFacturasSIA.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturaSIA
  LOCAL nTop,nLeft,nWidth,nHeight,nEle,oSQLPagos,cFechaUno,cFechaDos,aFacturas,aFacs
  LOCAL dFecha,dFechaUno,dFechaDos,aMeses,nMes,nMesActual,cMES,cSQLQuery,aYears, nPos
  LOCAL cID_Caja,aCajas,nLenCajas,nn,aMenus,aFormasPago,cField,cDataType,nValor,cFieldName
  LOCAL aTablesName,lFoundTable,cMES_ANIO,cDirXML,aXMLs,nFiles

  cMES_ANIO:= Upper( CMonth( Date() ) ) + "_" + StrZero( Year( Date() ), 4 )
  cDirXML  := SetGetDirXML( cMES_ANIO )

  ::oBevel1:Disable()
  ::oToolBar:Disable()
  ::nContadoRec:= 0

  AppData:oMySqlMain:lAllowProcessMessages := .F.

  ::oFontBrw:= TFont():Create( "Consolas", 12, 0, 400 )

  // La revision de estructura (~30 consultas a information_schema en cada apertura,
  // y un ALTER de cadena_original/cadena_timbre cada vez) paso a ModEstructuraBD,
  // pasos 10 y 16: se aplica una sola vez por base al entrar al sistema.
  AppData:oWaitOnMeter:nValue += 30

  WITH OBJECT ::oSQLEmpresas
      :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         AvisoGrande( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
  ++AppData:oWaitOnMeter:nValue // 31

//------------------------------------------------------------------------------
   WITH OBJECT ::oSQLClientes
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM cat_clientes ORDER BY id_cliente"
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         AvisoGrande( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
  ++AppData:oWaitOnMeter:nValue // 32
  ++AppData:oWaitOnMeter:nValue // 33

//------------------------------------------------------------------------------
  ::AbreDbfSIA()

  ++AppData:oWaitOnMeter:nValue // 34

  Wait_Off()

  ::oMenuNotas:aItems[1]:OnClick:= {|| ::AgregarNotas() }
  ::oMenuNotas:aItems[3]:OnClick:= {|| ::AgregarLeyendas() }
  ::oMenuNotas:aItems[1]:cMessage:= "Poner Observaciones o Notas al PDF de la factura"
  ::oMenuNotas:aItems[3]:cMessage:= "Agregar Leyendas Fiscales al XML de la factura"
  ::oMenuNotas:aItems[1]:nImage:= 1
  ::oMenuNotas:aItems[3]:nImage:= 2

  ::oParent:oTabsMenu:lEnabled:= .F.
  ::oParent:oTabsMenu:Hide()

  ::SetBounds( 0, 0, ::oParent:oMdiClient:nWidth, ::oParent:oMdiClient:nHeight )
  // Al volver de otra ventana o programa la ventana a veces queda restaurada
  // (mas chica, se ve el logo de la principal abajo): se vuelve a maximizar.
  ::OnActivate := {|| IIF( IsZoomed( ::Handle ), NIL, ::Maximize() ), NIL }

  ::oLB_Sucursal:cText := Application:oMainForm:oLBExEmpresa:cText
  // PAC con el que se timbra junto al RFC (naranja si es pruebas).
  PacMostrarEtiqueta( ::oLB_PAC )

  ::oED_FechaUnoFiltro:Value:= Date() - 5
  ::oED_FechaDosFiltro:Value:= Date()

  // La pestana 3 (Cobranza PPD) solo existe para empresas con Cuentas por Cobrar.
  ::oTFP_FacturasPPD:lVisible:= CxCHabilitado()

  ::oPM_BrowseMain:aItems[1]:OnClick:= {|| ::EditarDatosCliente() }
  ::oPM_BrowseMain:aItems[3]:OnClick:= {|| ::EditarFechaHora() }
  ::oPM_BrowseMain:aItems[5]:OnClick:= {|| ::CopyFolioFactura() }
  ::oPM_BrowseMain:aItems[7]:OnClick:= {|| ::CopyUUID() }
  ::oPM_BrowseMain:aItems[9]:OnClick:= {|| ::CopyRFC() }
  ::oPM_BrowseMain:aItems[11]:OnClick:= {|| ::MenuComplementoPago() }
  // Estatus de cancelacion ante el SAT del registro actual (#27).
  ::oPM_BrowseMain:AddSeparator()
  ::oPM_BrowseMain:AddItem( "Consultar estatus de cancelación" )
  ATail( ::oPM_BrowseMain:aItems ):OnClick:= {|| ::ConsultarEstatusCancelacion() }
  // Cargo de CxC de una factura PPD timbrada que no lo tiene.
  IF CxCHabilitado()
     ::oPM_BrowseMain:AddSeparator()
     ::oPM_BrowseMain:AddItem( "Agregar a Cuentas por Cobrar" )
     ATail( ::oPM_BrowseMain:aItems ):OnClick:= {|| ::AgregarFacturaACxC() }
  ENDIF
  // Facturas que nunca se timbraron: descartar (ModFacturasNoTimbradas.prg).
  ::oPM_BrowseMain:AddSeparator()
  ::oPM_BrowseMain:AddItem( "Facturas no timbradas (descartar)" )
  ATail( ::oPM_BrowseMain:aItems ):OnClick:= {|| IIF( FacturasNoTimbradas() > 0, ::oSQLHistorico:Refresh(), NIL ) }

  // Botones con texto debajo de las fechas (los de icono se ocultan).
  ::CrearBarraFacturas()

  ::oPM_EnviarCorreo:aItems[1]:OnClick:= {|| ::SendEmail() }
  ::oPM_EnviarCorreo:aItems[3]:OnClick:= {|| ::SendWhatsApp() }
  ::oPM_EnviarCorreo:aItems[1]:nImage:= 1
  ::oPM_EnviarCorreo:aItems[3]:nImage:= 2
  ::oPM_EnviarCorreo:aItems[3]:cMessage:= "Es necesario tener la aplicación de escritorio "+;
                                          "de WhatsApp. Instalada en la PC y la ventana Abierta!"

  ::lAutoScroll:= .T.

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
METHOD AbreDbfSIA() CLASS TFormFacturaSIA
  LOCAL cSQLQuery,cPathDBF,cPathNTX,cID_Caja,nHd

  cSQLQuery:= "SELECT sia_dbf FROM cat_empresas "+ ;
              "WHERE id_empresa='" + AppData:cIDCompany + "'"
  cPathDBF:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF !Empty( AllTrim(cPathDBF) )
		// Si la unidad de red (Z:) quedo desconectada, la reconecta (MenuCFDI.prg).
		IF !RutaSIADisponible( cPathDBF )
			AvisoGrande( "NO SE PUEDE TENER ACCESO A LA RUTA ESPECIFICADA DE SISTEMA <SIA>.."+CRLF+AllTrim(cPathDBF)+CRLF+CRLF+;
			             "Se intentó reconectar la unidad sin éxito. Abra la unidad en el Explorador de Windows "+;
			             "(o revise la red y el servidor) y vuelva a entrar.")
			return ( .F. )
		ENDIF
  ENDIF
  AppData:oDbfDSCajas:OrdSetFocus(1)
  AppData:oDbfDSCajas:GoTop()
  cID_Caja:= "@"
  DO WHILE !AppData:oDbfDSCajas:Eof()
     IF cID_Caja != AppData:oDbfDSCajas:clave
        AAdd( ::aCajas,{ AppData:oDbfDSCajas:clave, AppData:oDbfDSCajas:DESCRIPCIO } )
        ::oCbxCajas:AddItem( AppData:oDbfDSCajas:clave+" "+ AppData:oDbfDSCajas:DESCRIPCIO )
        cID_Caja:= AppData:oDbfDSCajas:clave
     ENDIF
     AppData:oDbfDSCajas:Skip()
   ENDDO
   ::oCbxCajas:nIndex:= 1

  RETURN NIL

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormFacturaSIA

   ::oTimerCount:Disable()
   ::oTimerCount:End()

   ::oSQLHistorico:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()
   ::oFontBrw:End()
   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturaSIA

   Wait_Off()
   ::oTF_Browses:nIndex:= 1
   ::oTFP_SQLFiltro:lEnabled:= .F.

   ::oBtnEjecutar:Click()
   ::oCbxFiltroEspecial:nIndex:= 0
   ::oBrwFacturasMod:GoBottom()
   ::oBrwFacturasMod:SetFocus(.T.)
   ::oTimerCount:lEnabled := .T.

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarComplementoPago( oSender ) CLASS TFormFacturaSIA
  LOCAL cSQLQuery,oSQLDoctoSR,aID_Cliente,aFormasPago

  ::oTimerCount:Stop()
  ::oTabCtrl:nIndex:= 4
  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage4:lEnabled:= .T.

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

  ::oNE_ComprobantePagos:Value:= ::oSQLPagos:tipo_comprobante+ " Pagos"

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

  ::oED_RfcPagos:Value:= ::oSQLPagos:RFC_CLIENTE
  ::oNE_FolioFacturaPagos:Cargo:= "EditRecord"
  ::oNE_FolioFacturaPagos:Value:= ::oSQLPagos:folio_factura
  ::oED_FechaCfdiPagos:Value:= ::oSQLPagos:fecha_factura
  ::oNE_HoraFacturaPagos:Value:= ::oSQLPagos:hora_factura
  ::oED_UsoCFDIPagos:Value:= "CP01"
  ::oED_UsoCFDIPagos:lEnabled:= .F.
  ::oED_RegimenPagos:Value:= ::oSQLPagos:regimen_receptor

   cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
               "id_usocfdi='" + ::oED_UsoCFDIPagos:Value + "'"
   ::oNE_NombreUsoPagos:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery )

   cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
               "id_regimen='" + ::oED_RegimenPagos:value + "'"
  ::oNE_NombreRegimenPagos:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  //914 128 2014
  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "id_empresa='" + ::oSQLPagos:id_empresa + "' AND " + ;
              "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLPagos:folio_factura + "'"
  WITH OBJECT ::oSQLDoctosDR
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= cSQLQuery
        :lOpen := .T.
  END WITH
  ::oED_SaldoFactura:lEnabled:= .T.
  ::oED_SaldoFactura:Value:= 0
  DO WHILE !::oSQLDoctosDR:Eof()
     ::oED_SaldoFactura:Value+= ::oSQLDoctosDR:subtotal_pago
     ::oSQLDoctosDR:Skip()
  ENDDO
  ::oED_SaldoFactura:lEnabled:= .F.
  ::oSQLDoctosDR:GoTop()
  ::oBrwUUID_Main:oDataSet:= ::oSQLDoctosDR
  IF ::oSQLPagos:lOnAppend() .OR. ::oSQLPagos:lOnEdit()
     ::oSQLPagos:Cancel()
  ENDIF
  ::oSQLPagos:Edit()
  ::oED_RfcPagos:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFactura() CLASS TFormFacturaSIA
   LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aFormasPago,nResult

   nResult:= MySQLPingSesionBD()
   IF nResult!=0
      AvisoGrande( "La conexión con el servidor se perdio.. se cerrará")
      ::End()
      RETURN .F.
   ENDIF
   ::oTimerCount:Stop()
   IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
      AvisoGrande( "Limite de folios CFDI Asignados" )
      RETURN .F.
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY folio_factura"
      :Close()
      :lOpen := .T.
      IF !:lOpen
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
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   IF ::oTF_Browses:nIndex==2
      ::oTF_Browses:nIndex:=1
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
   ::oNE_FolioFactura:Cargo := ""
   ::oNE_HoraFactura:Value := Time()

   ::oSQLHistorico:AddNew()
   ::oSQLHistorico:FECHA_VENTA:= Date()
   ::oSQLHistorico:HORA_FACTURA := Time()
   ::oSQLHistorico:notas:= ""

   WITH OBJECT ::oCbxTipoComprobante
        :aItems:= { "Ingreso", "Egreso", "Traslado", ;
                    "Nómina", "Pago" }
        :nIndex:= 1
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
   ::oNE_ClaveCliente:Value := ""
   ::oED_Descuento:lEnabled := .F.
   ::oED_DiasCredito:lEnabled := .T.
   ::oGB_Aceptar:Cargo:= "AddRecord"
   ::oCbxPeriocidadGenerico:nIndex:= 1
   FOR nn:= 1 TO Len(::oCbxMesGenerico:aItems)
       IF Left(::oCbxMesGenerico:aItems[nn],2)==StrZero( Month(Date()),2)
          ::oCbxMesGenerico:nIndex:= nn
       ENDIF
   NEXT
   ::oED_YearGenerico:Value:= Year( ::oED_FechaFactura:Value )
   ::oED_YearGenerico:lEnabled:= .F.
   ::oCbxPeriocidadGenerico:lEnabled:= .F.
   ::oCbxMesGenerico:lEnabled:= .F.

   ::oED_RFC:Value:= Space(20)
   ::oED_FormaDePago:value:= ""
   ::oED_MetodoDePago:Value:= "PUE"
   ::oED_TipoDeImpuesto:Value:= "002"
   ::oED_UsoCFDI:Value:= ""

   ::oNE_RazonSocial:Value:= ""
   ::oNE_FormaDePago:Value:= ""
   ::oNE_UsoCFDI:Value:= ""
   ::oNE_RegimenReceptor:Value:= ""
   ::oNE_MetodoDePago:Value:= ""
   ::oNE_TipoDeImpuesto:Value:= ""

   ::oCbxTipoComprobante:nIndex:= 1
   ::oED_FormaDePago:Value:= ""
   ::PanelVentaNC()
   ::oED_FechaFactura:Value := Date()
   ::oED_FechaVenta:Value := Date()
   ::oED_FolioVenta:Cargo:= .F.
   ::oED_DiasCredito:Value:= 0
   ::nCapturaItem:= 0
   ::oED_FolioVenta:Value:= Space(10)
   ::oED_TotalVentaOG:Value:= 0.00
   ::oED_FolioVenta:lEnabled:= .T.
   ::oED_UsoCFDI:lEnabled:= .T.
   ::oED_Regimen:lEnabled:= .T.
   ::lAddOther:= .F.
   ::aFoliosVenta:= {}
   ::oED_FechaFactura:Refresh()
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD Editar_Factura( oSender ) CLASS TFormFacturaSIA

   // Pestanas 2 (filtradas) y 3 (cobranza): trabajar sobre la factura
   // seleccionada ahi (antes la 2 solo cambiaba de pestana y se editaba, o se
   // abria el PDF, de la factura que estaba en la pestana 1).
   IF ( ::oTF_Browses:nIndex==2 .OR. ::oTF_Browses:nIndex==3 ) .AND. ! ::FacturaEnHistorico()
      RETURN NIL
   ENDIF
   ::oSQLHistorico:RefreshCurrent()
   IF SIA_FacturaDescartada( ::oSQLHistorico, "editar" )
      RETURN NIL
   ENDIF
   IF ::oSQLHistorico:tipo_cfdi=="Normal"
      dFecha_Global:= ::oSQLHistorico:fecha_factura
      xFolio_Global:= ::oSQLHistorico:folio_factura
      cEmpresa_Global:= AppData:cIDCompany
      IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Cancel()
      ENDIF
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
         ::Generar_PDF(77,.T.)
      ENDIF
   ELSEIF ::oSQLHistorico:tipo_cfdi=="Global"
      IF  ::oSQLHistorico:tipo_factura=="Cliente" .OR. ;
          ::oSQLHistorico:tipo_factura=="Clientes" .OR. ;
          ::oSQLHistorico:tipo_factura=="Normal"

           dFecha_Global:= ::oSQLHistorico:fecha_factura
           xFolio_Global:= ::oSQLHistorico:folio_factura
           cEmpresa_Global:= AppData:cIDCompany

           IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
              ::oSQLHistorico:Cancel()
           ENDIF

           ::oSQLHistorico:RefreshCurrent()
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
               ::Generar_PDF(77,.T.)
            ENDIF
      ELSE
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
      ENDIF
   ELSEIF ::oSQLHistorico:tipo_cfdi=="Pagos"
      IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
         dFecha_Global:= ::oSQLHistorico:fecha_factura
         xFolio_Global:= ::oSQLHistorico:folio_factura
         IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Cancel()
         ENDIF
         ::EditarComplementoPago()
         ::oSQLHistorico:RefreshCurrent()
      ELSE
         IF ::oSQLDetalleMain:RecCount()>0
            ::Generar_PDF(77,.T.)
         ELSE
            ::EditarComplementoPago()
            ::oBrwFacturasMod:GoUp()
            ::oBrwFacturasMod:GoDown()
         ENDIF
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormFacturaSIA
  LOCAL aDetalle,nSubTotal,nIVA,nTotal,nImporteIVA,lTieneIVA,lMasIVA, nPerIVA
  LOCAL cSQLQuery,aSQLQuery,aClientes,nLenItems,aFormasPago,nn,nResult

  nResult:= MySQLPingSesionBD()
  IF nResult!=0
     AvisoGrande( "La conexión con el servidor se perdio.. se cerrará")
     ::End()
     RETURN .F.
  ENDIF
  IF ::oSQLHistorico:RecCount()==0
     RETURN .F.
  ENDIF
  ::oTimerCount:Stop()
  ::oToolBar:lEnabled := .F.
  ::oED_IVA:Value:= ::oSQLEmpresas:IVA
  IF ::oED_IVA:Value > 0
     nIVA := 1 + ( ::oED_IVA:Value / 100 )
  ELSE
     nIVA := 0
  ENDIF

  ::lAddChg := .F.
  ::lEditarFactura:= .T.
  ::lAddOther:= .F.
  ::aFoliosVenta:= {}
  ::oNE_FolioFactura:Value := ::oSQLHistorico:FOLIO_FACTURA
  ::oNE_FolioFactura:Cargo:= ::oSQLHistorico:FOLIO_FACTURA

  ::oNE_ClaveCliente:Value := ::oSQLHistorico:ID_CLIENTE
  ::oED_RFC:Value:= ::oSQLHistorico:RFC_CLIENTE
  ::oNE_RazonSocial:Value  := ::oSQLHistorico:NOM_CLIENTE
  ::oED_FechaFactura:Value := ::oSQLHistorico:FECHA_FACTURA
  ::oED_DiasCredito:Value  := ::oSQLHistorico:DIAS_CREDITO
  ::oNE_FechaPago:Value    := ::oSQLHistorico:FECHA_PAGO
  ::oED_Vendedor:Value     := ::oSQLHistorico:ID_VENDEDOR
  ::oED_CondicionPago:Value:= ::oSQLHistorico:condiciones_pago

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
            AvisoGrande( "ERROR: No es posible abrir archivo de artículos de la facturas", "Error de conexion.." )
            RETURN .F.
         ENDIF
      ENDIF
   END WITH
   ::oBrwDetalle:ReDraw()
   ::oTabCtrl:nIndex:= 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.
   ::oFolderPage2:Show()

   ::oBtnImportarVenta:lEnabled:= .F.
   ::oCbxCajas:lEnabled:= .F.

   ::oED_FechaVenta:Value:= ::oSQLHistorico:fecha_factura
   ::oED_FolioVenta:Value:= ::oSQLHistorico:folio_venta
   // ::oED_FolioVenta:lEnabled:= .F.
   ::oED_FolioVenta:Redraw()
   ::oED_TotalVentaOG:Value:= 0.00
   //::oED_FechaVenta:lEnabled:= .F.
   ::lEditarFactura:= .T.

   ::oED_FormaDePago:Value:= ::oSQLHistorico:forma_pago
   ::oED_MetodoDePago:Value:= ::oSQLHistorico:metodo_pago
   ::oED_TipoDeImpuesto:Value:= ::oSQLHistorico:tipo_impuesto
   ::oED_UsoCFDI:Value:= ::oSQLHistorico:uso_cfdi
   ::oED_Regimen:Value:= ::oSQLHistorico:regimen_receptor
   ::oMemo_Notes:Value:= ::oSQLHistorico:notas

   WITH OBJECT ::oCbxTipoComprobante
        :aItems:= { "Ingreso", "Egreso", "Traslado", ;
                    "Nómina", "Pago" }
        :nIndex:= 0
        DO CASE
           CASE ::oSQLHistorico:tipo_comprobante == "I"; :nIndex:= 1
           CASE ::oSQLHistorico:tipo_comprobante == "E"; :nIndex:= 2
           CASE ::oSQLHistorico:tipo_comprobante == "T"; :nIndex:= 3
           CASE ::oSQLHistorico:tipo_comprobante == "N"; :nIndex:= 4
           CASE ::oSQLHistorico:tipo_comprobante == "P"; :nIndex:= 5
           OTHER
              :nIndex:= 0
        ENDCASE
   END WITH

   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
               "id_formaspago='"+::oED_FormaDePago:Value+"'"
   ::oNE_FormaDePago:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)


   cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
               "id_usocfdi='" + ::oED_UsoCFDI:Value + "'"
   ::oNE_UsoCFDI:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery )

   cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
               "id_regimen='" + ::oED_Regimen:value + "'"
   ::oNE_RegimenReceptor:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery )

   FOR nn:= 1 to Len( ::oCbxPeriocidadGenerico:aItems )
       IF ::oSQLHistorico:periocidad!=NIL .and. !Empty( ::oSQLHistorico:periocidad )
          IF Left( ::oCbxPeriocidadGenerico:aItems[nn], 2 )==SIA_Txt( ::oSQLHistorico:periocidad )
             ::oCbxPeriocidadGenerico:nIndex:= nn
          ENDIF
       ENDIF
   NEXT
   FOR nn:= 1 TO Len(::oCbxMesGenerico:aItems)
       IF ::oSQLHistorico:numero_mes!=NIL .and. !Empty( ::oSQLHistorico:numero_mes )
          IF Left(::oCbxMesGenerico:aItems[nn],2)== SIA_Txt( ::oSQLHistorico:numero_mes )
             ::oCbxMesGenerico:nIndex:= nn
          ENDIF
       ENDIF
   NEXT
   ::oED_YearGenerico:Value:= ::oSQLHistorico:numero_anio

   ::oED_YearGenerico:lEnabled:= .F.
   ::oCbxPeriocidadGenerico:lEnabled:= .F.
   ::oCbxMesGenerico:lEnabled:= .F.

   ::oNE_Sumatoria:Value:= ::oSQLHistorico:sumatoria
   ::oNE_ImporteDescuento:Value:= ::oSQLHistorico:descuentos
   ::oNE_SubDescuento:Value:= ::oSQLHistorico:sumatoria-::oSQLHistorico:descuentos
   ::oNE_ImporteIVA:Value:= ::oSQLHistorico:iva
   ::oNE_SubIVA:Value:= 0.00
   ::oNE_TotalGeneral:Value:= ::oSQLHistorico:total
   ::oNE_FolioFactura:Cargo:= ::oSQLHistorico:folio_factura
   ::oED_FechaFactura:Value:= ::oSQLHistorico:fecha_factura

   IF ::oSQLHistorico:rfc_cliente=="XAXX010101000"
      ::oED_UsoCFDI:lEnabled:= .F.
      ::oED_Regimen:lEnabled:= .F.
      ::oED_Vendedor:lEnabled:= .F.
      ::oED_DiasCredito:lEnabled:= .F.
      ::oCbxPeriocidad:lEnabled:= .T.
      ::oCbxNumeroMes:lEnabled:= .T.
      ::oED_YearGenerico:lEnabled:= .T.
      FOR nn:= 1 to Len( ::oCbxPeriocidad:aItems )
          IF ::oSQLHistorico:periocidad!=NIL .and. !Empty( ::oSQLHistorico:periocidad )
             IF Left( ::oCbxPeriocidad:aItems[nn], 2 )==SIA_Txt( ::oSQLHistorico:periocidad )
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
   ELSE
      ::oED_UsoCFDI:lEnabled:= .T.
      ::oED_Regimen:lEnabled:= .T.
   ENDIF

   ::oGB_Aceptar:Cargo:= "EditRecord"

   IF ::oCbxTipoComprobante:nIndex==0
      AvisoGrande( "ES NECESARIO QUE SELECCIONES EL TIPO DE CFDI o COMPROBANTE..","OreganoGourmet")
      ::oCbxTipoComprobante:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      IF !::oSQLHistorico:lOnEdit()
          ::oSQLHistorico:Edit()
      ENDIF
   ENDIF

   // NC (Egreso) sin timbrar: el folio de venta no aplica; si no tiene
   // conceptos se abre la ventana de documentos relacionados.
   IF ::oCbxTipoComprobante:nIndex == 2 .AND. Empty( SIA_Txt( ::oSQLHistorico:UUID ) )
      ::IniciarCapturaNC()
   ELSE
      ::oED_FechaVenta:SetFocus(.T.)
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaGlobal( oSender ) CLASS TFormFacturaSIA
  LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aID_Cliente,aFormasPago

  ::oTimerCount:Stop()
  IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
     AvisoGrande( "Limite de folios CFDI Asignados" )
     RETURN .F.
  ENDIF
  cSQLQuery:= "SELECT id_cliente,nif FROM cat_clientes WHERE nif='XAXX010101000'"
  aID_Cliente:= AppData:oMySQLMain:QueryArray( cSQLQuery )
  IF Len( aID_Cliente )==0
     AvisoGrande( "ES NECESARIO QUE REGISTRE EL RFC GENERICO EN EL CATALOGO DE CLIENTES..","Oregano Software,CFDI")
     RETURN .F.
  ENDIF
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
   WITH OBJECT ::oCbxIVA
        :aItems:= { "Factura SIN iva",;
                    "Factura CON iva incluido" }
        :nIndex:= 2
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
METHOD EditFacturaGlobal( oSender ) CLASS TFormFacturaSIA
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
          IF Left( ::oCbxPeriocidad:aItems[nn], 2 )==SIA_Txt( ::oSQLHistorico:periocidad )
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
         AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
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
               SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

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
METHOD RellenaCliente() CLASS TFormFacturaSIA

  ::lRfcOk:= .T.

  RETURN .T.

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormFacturaSIA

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
      ::oBrwFacturasMod:SetFocus(.T.)
   ENDIF
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   IF nIndex == 1
      ::oTimerCount:Enable()   // regreso a la lista: se dejo la captura
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditRecord() CLASS TFormFacturaSIA
RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormFacturaSIA

   ::Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormFacturaSIA
   LOCAL aLine, nSubTotal, nIVA, nTotal, nLenAlumnos, cUnidad, nDescuento
   LOCAL nSubTotalReglon, nDescuentoReglon, nTotalReglon, nLenNotas, nImporteIVA
   LOCAL cMarca, cDepto, nSuma, lSuma, lTieneNomina, nImpuestoNom, aData, cSQLQuery

   SesionBDLatin1()   // tras una reconexion automatica la sesion ya no es latin1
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
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormFacturaSIA

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormFacturaSIA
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
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormFacturaSIA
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
METHOD VerArchivoXML( oSender ) CLASS TFormFacturaSIA
  LOCAL cDirXML,cFileXML,cCommand,cMes_Anio

   // Trabajar sobre la factura seleccionada en la pestana activa.
   IF ! ::FacturaEnHistorico()
      RETURN NIL
   ENDIF

  cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

  cDirXML := SetGetDirXML( cMes_Anio )

   cFileXML:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

  IF !File( cFileXML )
     AvisoGrande( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
              cFileXML + CRLF + " GENERE el PDF! y INTENTE de nuevo" )
     RETURN .F.
  ENDIF

  wapi_ShellExecute(::Handle, "open", "XmlViewer.exe", ;
                    cFileXML,Application:cDirectory + "MindFusion XML Viewer", SW_SHOWNORMAL)


RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturaSIA
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explorer", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturaSIA
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   ShellExecute(, "explorer", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturaSIA

   ::SendEmailCFDI(oSender)

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendWhatsApp( oSender ) CLASS TFormFacturaSIA
   LOCAL nCuantos,nRecno,cMES_ANIO,cDirXML,cDirPDF,cFileXML,cFilePDF,cSQLQuery

   // Trabajar sobre la factura seleccionada en la pestana activa.
   IF ! ::FacturaEnHistorico()
      RETURN NIL
   ENDIF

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
         SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"

      cFileXML:= cDirXML + "\" +;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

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
METHOD SendEmailCFDI( oSender ) CLASS TFormFacturaSIA

   LOCAL cMes_Anio
   LOCAL cDirXML
   LOCAL cDirPDF
   LOCAL cFileXML
   LOCAL cFilePDF
   LOCAL cSQLQuery
   LOCAL cCorreos
   LOCAL aCorreos := {}

   // Trabajar sobre la factura seleccionada en la pestana activa.
   IF ! ::FacturaEnHistorico()
      RETURN NIL
   ENDIF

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
      SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ;
      ".PDF"

   cFileXML := ;
      cDirXML + "\" + ;
      AllTrim( ::oSQLEmpresas:NIF ) + ;
      SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ;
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
         :cIdCliente := SIA_Txt( ::oSQLHistorico:id_cliente )
      ENDIF

      :cNombreCliente := SIA_Txt( ::oSQLHistorico:NOM_CLIENTE )
      :cRFCCliente    := SIA_Txt( ::oSQLHistorico:rfc_cliente )

      :cFolioDocumento := SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA )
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
   ::SetFocus(.T.)
   // Refrescar indicador de envio del documento actual.
   ::oSQLHistorico:RefreshCurrent()
   ::oBrwFacturasMod:Refresh()

RETURN NIL

//------------------------------------------------------------------------------
FUNCTION SendEmail( Self )
   LOCAL cMes_Anio,cDirXML,cFileXML,cDirPDF,cFilePDF,nCorreo,aCorreos,nCuantos,nRecNo
   LOCAL lEnviado,cCorreos,oClientes,cSQLQuery,cBodyEmail,xValor,cCorreoSeleccionado

   nCuantos := 0
   IF ::oBrwFacturasMod:oDataSet:RecCount()=0
      nRecNo:= ::oSQLHistorico:Recno()
      cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
         StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

      cDirXML := SetGetDirXML( cMes_Anio )
      cDirPDF := SetGetDirPDF( cMes_Anio )

      cFilePDF := cDirPDF + "\" + ;
         AllTrim( ::oSQLEmpresas:NIF ) + ;
         SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"

      cFileXML:= cDirXML + "\" +;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

      IF !File( cFileXML )
         AvisoGrande( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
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
      :oED_Asunto:value := "ENVIO CFDI Folio interno de la empresa: <" + SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ">"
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
         InfoGrande( "Se ha enviado la factura al correo: "+::oSQLHistorico:correo )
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
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormFacturaSIA

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD ReCalcularIVA( oSender ) CLASS TFormFacturaSIA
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
METHOD Cancelar_CFDI( oSender ) CLASS TFormFacturaSIA
  LOCAL cUUID,cSQLQuery,oSQLEmpresa,cParams,cRespuesta,nPosFecha,dAcuseRecibo,cFileIni,cFileLog
  LOCAL cCommand,oWSh,cNameDir_TMP,cRFC_Emisor,cDir_TMP,lRetorno,xRetorno,cString,Handle,cFolioVenta
  LOCAL cPassword,cKeyWord,oSQLClaves,cMotivo,lCancelar,cCer,cKey,cPass,cRFC,cFileCONF,cFechaVenta,nResult
  LOCAL cUserXML_PAC,nPos,cUserDemo,cAcuseXML,cBitacora,nEstado
  LOCAL cErrorCxC := ""
  LOCAL cDetalleCxC := ""
  LOCAL lPuedeCxC := .T.
  LOCAL lCxC := .F.
  LOCAL cFolioSust := ""
  LOCAL oFact, cFolio, cIdEmpresaFact, cRFCReceptor, nTotalFact, hRes

  // La cancelacion escribe observaciones en CxC. Sin la columna, el cargo no
  // se podria cancelar despues de que el SAT cancele la factura.
  // Solo las empresas con Cuentas por Cobrar revisan y cancelan su cargo.
  lCxC := CxCHabilitado()

  IF lCxC .AND. ! CxCRevisarEstructura()
     RETURN .F.
  ENDIF

  // Revisar pagos en Cuentas por Cobrar ANTES de cancelar ante el SAT.
  // Si se revisa despues, el SAT ya la cancelo y no hay vuelta atras.
  // Factura seleccionada en la pestana activa (Ultimas facturas, Facturas
  // filtradas o Facturas con complemento). TODOS los datos que se usan para
  // CxC y para el SAT salen de esta misma factura.
  oFact := ::DatasetActivo()

  IF ! oFact:lOpen .OR. oFact:RecCount() == 0 .OR. oFact:Eof()
     AvisoGrande( "Seleccione la factura que desea cancelar.", "Cancelacion de CFDI" )
     RETURN .F.
  ENDIF

  cUUID          := IIF( ValType( oFact:uuid ) $ "CM", AllTrim( oFact:uuid ), "" )
  cFolio         := AllTrim( hb_ValToStr( oFact:folio_factura ) )
  cIdEmpresaFact := AllTrim( hb_ValToStr( oFact:id_empresa ) )
  cRFCReceptor   := IIF( ValType( oFact:rfc_cliente ) $ "CM", AllTrim( oFact:rfc_cliente ), "" )
  nTotalFact     := IIF( ValType( oFact:total ) == "N", oFact:total, 0 )

  IF lCxC
     lPuedeCxC := PuedeCancelarFacturaCxC( cUUID, @cDetalleCxC )
  ENDIF

  // Sin UUID no hay nada que cancelar ante el SAT.
  IF Empty( cUUID ) .OR. At( "-", cUUID ) == 0
     AvisoGrande( "La factura " + cFolio + " no tiene UUID: no se puede cancelar ante el SAT.", ;
              "Cancelacion de CFDI" )
     RETURN .F.
  ENDIF

  // Ya hay una solicitud de cancelacion en proceso: no se manda otra (OreganoCancelar).
  IF CancelacionEnProcesoConsultar( cUUID, cFolio, @hRes )
     IF hRes != NIL
        ::RefrescarFacturaActual( oFact, hRes[ "resultado" ] == "CANCELADO" .AND. hRes[ "cambio" ] )
     ENDIF
     RETURN .F.
  ENDIF

  IF ! lPuedeCxC
     AvisoGrande( "La factura tiene pagos o notas de crédito aplicados en Cuentas por Cobrar." + CRLF + ;
              cDetalleCxC + CRLF + CRLF + ;
              "Primero cancele esos pagos (y su complemento) y después la factura.", ;
              "Cancelación de CFDI" )
     RETURN .F.
  ENDIF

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

  // Motivo 01: requiere el UUID del CFDI que sustituye al que se cancela.
  IF AllTrim( cMotivo ) == "01"
     cFolioSust := PedirUUIDSustituto( cUUID )
     IF Empty( cFolioSust )
        RETURN .F.
     ENDIF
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
  /*
--cancelar "param1=xx;param2=yy;...;paramN=zz"
        Cancela el CFDI cuyos datos se pasan en los parametros, Ej.:
        facturista --cancelar
        "RFC=AAA010101AAA;TransaccionID=456;UUID=E4C5CF3-D4D5C4;
        Servidor=pruebas.ecodex.com.mx;Puerto=2044"
  */

     // cUUID, cFolio, cIdEmpresaFact, cRFCReceptor y nTotalFact: factura de la pestana activa.

     cFileLog:= cDir_TMP + "\"+cUUID+"_Folio_"+cFolio+".LOG"
     cFileIni:= cDir_TMP + "\"+cUUID+"_Folio_"+cFolio+".INI"
     cAcuseXML:= cDir_TMP + "\"+cUUID+"_Folio_"+cFolio+".XML"

     cSQLQuery:= "SELECT * FROM cat_empresas "+ ;
                 "WHERE id_empresa='" + cIdEmpresaFact + "'"
     oSQLEmpresa:= AppData:oMySqlMain:Query( cSQLQuery )
     oSQLEmpresa:nCursorLocation:= adUseClient
     oSQLEmpresa:nCursorType:= adOpenDynamic
     oSQLEmpresa:nLockType:= adLockOptimistic
     oSQLEmpresa:Open()

     IF SIA_ConfirmarCancelacion( oFact, cFolio, cUUID, cRFCReceptor, nTotalFact, cMotivo, cFolioSust )
        Wait_On("Cancelando.. " +cUUID )

        // Cancelacion central (#27): SW o VirtualXML segun proveedor_pac.
        // 202 = confirmada; 201 = pendiente del receptor (por_cancelar='S',
        // sin tocar estatus ni CxC); otro = error.
        hRes:= CancelarUUID_PAC( cUUID, cMotivo, cFolioSust, cRFCReceptor, nTotalFact, cFileLog, cAcuseXML )
        nResult:= hRes[ "resultado" ]
        Wait_Off()
        // Una sola ventana con el resultado (OreganoCancelar.prg).
        MostrarResultadoCancelacion( hRes, cFolio, cUUID, cAcuseXML )

        IF nResult == 202
             // Con parametros: concatenada, MariaDB quitaba las "\" de la ruta.
             cSQLQuery:= AppData:oMySQLMain:BuildSQLSt( "UPDATE facturas_historico SET " + ;
                         "acuse_sat=?,estatus='X',vigente='X' WHERE uuid=? AND id_empresa=?", ;
                         cAcuseXML, cUUID, AppData:cIDCompany )
             AppData:oMySqlMain:Execute(cSQLQuery)
             // Cuentas por Cobrar: REP -> CancelarPagoCxC (revierte abonos y
             // reconstruye el maestro); factura/NC -> CancelarFacturaCxC. Misma
             // funcion que al confirmar una cancelacion pendiente (OreganoCancelar).
             cErrorCxC := AplicarCancelacionCxC( cUUID, cMotivo )
             CxCRefrescarPantallaAbierta()
             IF ! Empty( cErrorCxC )
                InfoGrande( "Cuentas por Cobrar:" + cErrorCxC, "Cancelación de CFDI" )
             ENDIF
        ENDIF

        // 201 (pendiente: reloj y naranja) y 202 (cancelado): redibujar el renglon.
        IF nResult == 201 .OR. nResult == 202
           ::RefrescarFacturaActual( oFact, nResult == 202 )
        ENDIF

     ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// Dataset de la factura seleccionada en la pestana activa del historico.
//------------------------------------------------------------------------------
METHOD DatasetActivo() CLASS TFormFacturaSIA

   DO CASE
   CASE ::oTF_Browses:nIndex == 2
      RETURN ::oSQLFiltro
   CASE ::oTF_Browses:nIndex == 3 .AND. ::oCobranzaPPD != NIL
      RETURN ::oCobranzaPPD:Dataset()
   ENDCASE

RETURN ::oSQLHistorico

//------------------------------------------------------------------------------
// Timbrar, XML, PDF y correo trabajan sobre ::oSQLHistorico (pestana 1), y
// VXML_CFDI( Self ) tambien. Si el usuario esta en otra pestana, se posiciona
// ::oSQLHistorico en la MISMA factura que tiene seleccionada. Devuelve .F. si
// no se pudo (ya avisa al usuario).
//------------------------------------------------------------------------------
METHOD FacturaEnHistorico() CLASS TFormFacturaSIA

   LOCAL oFact

   IF ::oTF_Browses:nIndex == 1
      RETURN .T.
   ENDIF

   oFact := ::DatasetActivo()

   IF ! oFact:lOpen .OR. oFact:RecCount() == 0 .OR. oFact:Eof()
      AvisoGrande( "Seleccione la factura.", "Facturación SIA" )
      RETURN .F.
   ENDIF

   // Descartada (estatus D): no esta en Ultimas facturas; se avisa aqui.
   IF SIA_FacturaDescartada( oFact, "editar, timbrar ni generar sus archivos" )
      RETURN .F.
   ENDIF

   IF ! ::IrAFactura( AllTrim( hb_ValToStr( oFact:folio_factura ) ), oFact:fecha_factura )
      RETURN .F.
   ENDIF
   // El proceso corre sobre ::oSQLHistorico; el renglon de Facturas filtradas se
   // refresca al terminar (siguiente vuelta del timer).
   IF ::oTF_Browses:nIndex == 2
      ::lRefrescarFiltro := .T.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Posiciona la pestana 1 (Ultimas facturas) en el folio y fecha indicados:
// amplia el rango de fechas si hace falta, recarga, busca el folio y carga el
// cliente y el detalle de esa fila. Si no lo encuentra, avisa con el folio y
// la fecha buscados y devuelve .F.
//------------------------------------------------------------------------------
METHOD IrAFactura( cFolio, dFecha ) CLASS TFormFacturaSIA

   LOCAL lEncontrado := .F.
   LOCAL lCobranza

   cFolio := AllTrim( hb_ValToStr( cFolio ) )

   IF Empty( cFolio ) .OR. ValType( dFecha ) != "D" .OR. Empty( dFecha )
      AvisoGrande( "Folio o fecha no válidos para buscar la factura.", "Facturación SIA" )
      RETURN .F.
   ENDIF

   // Desde la cobranza PPD la factura se localiza en la pestana 1 sin mostrarla:
   // el usuario se queda en la cobranza y la accion trabaja sobre ::oSQLHistorico.
   // Desde Facturas filtradas tambien sin cambiar de pestana (MOEL 25-dic-2026:
   // el salto a Ultimas facturas y de regreso confundia): la factura se localiza
   // en ::oSQLHistorico en segundo plano y el proceso corre sobre ella.
   lCobranza := ( ::lCobranzaPPD .AND. ::oTF_Browses:nIndex == 3 ) .OR. ::oTF_Browses:nIndex == 2
   IF ! lCobranza .AND. ::oTF_Browses:nIndex != 1
      ::oTF_Browses:nIndex := 1
   ENDIF

   Wait_On( "Localizando la factura " + cFolio + "..." )

   // 1. Si la fecha ya esta en el rango cargado de la pestana 1, se busca en la
   //    lista que ya esta en pantalla (sin recargar).
   IF ::oSQLHistorico:lOpen .AND. ;
      dFecha >= ::oED_FechaUnoFiltro:Value .AND. dFecha <= ::oED_FechaDosFiltro:Value
      lEncontrado := ::BuscarEnHistorico( cFolio, dFecha )
   ENDIF

   // 2. Si no: se carga SOLO el dia de la factura (antes se ampliaba el rango
   //    hasta su fecha y se recargaba todo el periodo: muy lento).
   IF ! lEncontrado
      ::oED_FechaUnoFiltro:Value := dFecha
      ::oED_FechaDosFiltro:Value := dFecha
      ::lLocalizando := lCobranza
      ::oBtnEjecutar:Click()
      ::lLocalizando := .F.
      IF ::oSQLHistorico:lOpen
         lEncontrado := ::BuscarEnHistorico( cFolio, dFecha )
      ENDIF
   ENDIF

   Wait_Off()

   IF ! lEncontrado
      ::oBrwFacturasMod:GoBottom()
      AvisoGrande( "No se encontró el folio " + cFolio + " del " + DToC( dFecha ) + ;
               " en Ultimas facturas.", ;
               "Facturación SIA" )
      RETURN .F.
   ENDIF

   // Mostrar la fila y cargar su cliente y detalle (lo mismo que hace el
   // timer al cambiar de renglon) antes de timbrar o generar archivos.
   IF ! lCobranza
      ::oBrwFacturasMod:Refresh()
      ::oBrwFacturasMod:SetFocus( .T. )
   ENDIF
   ::TimerCountTimer()

RETURN .T.

//------------------------------------------------------------------------------
// Deja ::oSQLHistorico en el folio y fecha indicados (recorre la lista ya
// cargada). .F. si no esta; entonces la deja donde estaba.
//------------------------------------------------------------------------------
METHOD BuscarEnHistorico( cFolio, dFecha ) CLASS TFormFacturaSIA

   LOCAL nRecNo := ::oSQLHistorico:RecNo()

   ::oSQLHistorico:GoTop()
   DO WHILE ! ::oSQLHistorico:Eof()
      IF ::oSQLHistorico:fecha_factura == dFecha .AND. ;
         AllTrim( hb_ValToStr( ::oSQLHistorico:folio_factura ) ) == cFolio
         RETURN .T.
      ENDIF
      ::oSQLHistorico:Skip()
   ENDDO
   ::oSQLHistorico:GoTo( nRecNo )

RETURN .F.

//------------------------------------------------------------------------------
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturaSIA

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         // MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CambiarTotales( oSender ) CLASS TFormFacturaSIA

   WITH OBJECT TFormSubTotales():New(Self)
        :oNE_Sumatoria:Value := ::oSQLHistorico:sumatoria
        :oNE_PorCienDescto:Value := 0.00 // ::oSQLHistorico:
        :oNE_ImporteDescuento:Value := ::oSQLHistorico:descuentos
        :oNE_SubDescuento:Value := ::oSQLHistorico:sumatoria - ::oSQLHistorico:descuentos
        :oNE_PorCienIVA:Value := ::oSQLHistorico:iva_porciento
        :oNE_ImporteIVA:Value := ::oSQLHistorico:iva
        :oNE_SubIVA:Value     := ( ::oSQLHistorico:sumatoria - ::oSQLHistorico:descuentos ) + ::oSQLHistorico:iva
        :oNE_TotalGeneral:Value:= ::oSQLHistorico:total
      :ShowModal()
      IF :nModalResult == mrOK
         /*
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
         */
         ::oBV_Totales:Redraw()
      ENDIF
      :Close()
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD Generar_PDF(nConFolio,lOpenPDF) CLASS TFormFacturaSIA
   LOCAL cXmlPac, bErrorPrevio
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError,cSQLQuery

   IF lOpenPDF==NIL
      lOpenPDF:= .T.
   ENDIF
   IF nConFolio==NIL
      nConFolio:= 77
   ENDIF
   cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
    cFileXML:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
   lUUid:= .F.
   IF !hb_FileExists(cFileXML)
      cXmlPac:= ::CamposPesados()["xml_pac"]   // no viene en el browse
      IF cXmlPac!=NIL
         IF !Empty(Alltrim(cXmlPac))
            handle := hb_FCreate(cFileXML, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
            IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
            ENDIF
            cXMLBody:= Alltrim(cXmlPac)
            FWrite( handle,cXMLBody,Len(cXMLBody) )
            FClose( handle )
         ENDIF
      ENDIF
   ELSE
      IF ::oSQLHistorico:UUID!=NIL
         IF Empty(SIA_Txt( ::oSQLHistorico:UUID ))
            lUUid:= .T.
         ENDIF
      ELSE
         lUUid:= .T.
      ENDIF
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
      ELSE
         IF ::oSQLHistorico:isr_retenido!=NIL
            IF ValType( ::oSQLHistorico:isr_retenido ) == "N"
               IF ::oSQLHistorico:isr_retenido > 0
                  :cEsComplemento:="ISR-OG"
                  :cFolioTicket:= ""
                  IF nConFolio == 77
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
      IF ::oSQLHistorico:folio_venta!= NIL
         IF !Empty(::oSQLHistorico:folio_venta)
            :cFolioTicket:= ::oSQLHistorico:folio_venta
         ENDIF
      ENDIF
      // El aviso sigue mientras se arma el PDF (ImprimeFactura): antes se
      // cerraba aqui y el armado se veia como pantalla congelada.
      // Sin lMantenerAviso, ImprimeFactura lo cierra al empezar.
      :lMantenerAviso:= .T.
      IF lOpenPDF .AND. ! Wait_Activo()
         Wait_On( "Abriendo el PDF... un momento, por favor" )
      ENDIF
      // Si el PDF falla, cerrar el aviso: si no, la ventana queda deshabilitada.
      bErrorPrevio:= ErrorBlock()
      ErrorBlock( {|oErr| Wait_Off(), Eval( bErrorPrevio, oErr ) } )
      IF :ImprimeFactura()
         :End( .F. )
      ENDIF
      ErrorBlock( bErrorPrevio )
      IF HB_ISPOINTER( :pPdf )
         HPDF_Free( :pPdf )
      ENDIF
      ::oSQLHistorico:RefreshCurrent()
      IF lOpenPDF .AND. HB_FileExists( Application:cDirectory + "sumatrapdf.exe" )
         // El aviso sigue hasta que el visor lanza SumatraPDF
         // con el PDF (TFormViewPDF:FormShow hace el Wait_Off).
         Wait_LiberaVentana()
      ELSE
         Wait_Off()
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
METHOD Generar_PDF_Filtro(nConFolio,lOpenPDF) CLASS TFormFacturaSIA
   LOCAL cXmlPac
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError,cSQLQuery

   IF lOpenPDF==NIL
      lOpenPDF:= .T.
   ENDIF
   IF nConFolio==NIL
      nConFolio:= 77
   ENDIF
   cMes_Anio:= Upper( CMonth( ::oSQLFiltro:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLFiltro:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
    cFileXML:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLFiltro:FOLIO_FACTURA ) + ".XML"
   lUUid:= .F.
   IF !hb_FileExists(cFileXML)
      cXmlPac:= ::CamposPesados( ::oSQLFiltro )["xml_pac"]   // no viene en el browse
      IF cXmlPac!=NIL
         IF !Empty(Alltrim(cXmlPac))
            handle := hb_FCreate(cFileXML, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
            IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
            ENDIF
            cXMLBody:= Alltrim(cXmlPac)
            FWrite( handle,cXMLBody,Len(cXMLBody) )
            FClose( handle )
         ENDIF
      ENDIF
   ELSE
      IF ::oSQLFiltro:UUID!=NIL
         IF Empty(AllTrim(::oSQLFiltro:UUID))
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
                 "T", "S", MemoRead(cFileXML), ::oSQLFiltro:folio_factura,::oSQLFiltro:id_empresa )
      AppData:oMySQLMain:Execute(cString)
      cfdi_destruir( hXML )
   ENDIF
   WITH OBJECT TFacturaPDF():Create()
      :New( cFileXML, cDirPDF, 0, Self)
      cFilePDF := :cFilePDF

      cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
                  "folio_factura='"+::oSQLFiltro:folio_factura+"' AND "+;
                  "fecha_factura='"+DToS(::oSQLFiltro:fecha_factura)+"' AND "+;
                  "id_empresa='"+::oSQLFiltro:id_empresa+"'"

      :oSQLFacturas:= AppData:oMySQLMain:Query(cSQLQuery)
      :oSQLFacturas:nCursorLocation:= adUseClient
      :oSQLFacturas:nCursorType:= adOpenDynamic
      :oSQLFacturas:nLockType:= adLockOptimistic
      :oSQLFacturas:Open()

      cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                   "FROM facturas_detalle AS detalle " + ;
                   "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                   "WHERE "+;
                   "detalle.id_empresa='"  + ::oSQLFiltro:id_empresa + "' AND " + ;
                   "detalle.folio_factura='" + ::oSQLFiltro:folio_factura + "' AND "+;
                   "detalle.fecha_factura='" + DToS(::oSQLFiltro:fecha_factura) + "'"

      :oSQLDetalle:= AppData:oMySQLMain:Query(cSQLQuery)
      :oSQLDetalle:nCursorLocation:= adUseClient
      :oSQLDetalle:nCursorType:= adOpenDynamic
      :oSQLDetalle:nLockType:= adLockOptimistic
      :oSQLDetalle:Open()

      IF ::oSQLFiltro:NOTAS!=NIL
         IF !Empty(::oSQLFiltro:NOTAS)
            :cNotasObs:= ::oSQLFiltro:NOTAS
         ENDIF
      ENDIF
      IF ::oSQLFiltro:VIGENTE == "X"
         :lCancelada:= .T.
      ENDIF
      IF ::oSQLFiltro:tipo_comprobante=="P"
         :cEsComplemento:= "SI"
      ELSE
         IF ::oSQLFiltro:isr_retenido!=NIL
            IF ValType( ::oSQLFiltro:isr_retenido ) == "N"
               IF ::oSQLFiltro:isr_retenido > 0
                  :cEsComplemento:="ISR-OG"
                  :cFolioTicket:= ""
                  IF nConFolio==55
                     IF ::oSQLFiltro:folio_venta!=NIL
                        IF !Empty(::oSQLFiltro:folio_venta)
                           :cFolioTicket:= ::oSQLFiltro:folio_venta
                        ENDIF
                     ENDIF
                  ENDIF
               ENDIF
            ENDIF
         ENDIF
      ENDIF
      IF ::oSQLFiltro:folio_venta!= NIL
         IF !Empty(::oSQLFiltro:folio_venta)
            :cFolioTicket:= ::oSQLFiltro:folio_venta
         ENDIF
      ENDIF
      Wait_Off()
      IF :ImprimeFactura()
         :End( .F. )
      ENDIF
      IF HB_ISPOINTER( :pPdf )
         HPDF_Free( :pPdf )
      ENDIF
      ::oSQLFiltro:RefreshCurrent()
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
METHOD GenerarPDFtoEmail() CLASS TFormFacturaSIA
   LOCAL cXmlPac
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,hXML,lUUid
   LOCAL cSQLQuery

   cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"

   cFileXML:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

   lUUid:= .F.
   IF !hb_FileExists(cFileXML)
      handle := hb_FCreate(cFileXML, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
      IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
      ENDIF
      cXmlPac:= ::CamposPesados()["xml_pac"]   // no viene en el browse
      IF cXmlPac!=NIL
         IF !Empty(Alltrim(cXmlPac))
            handle := hb_FCreate(cFileXML, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
            IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
            ENDIF
            cXMLBody:= Alltrim(cXmlPac)
            FWrite( handle,cXMLBody,Len(cXMLBody) )
            FClose( handle )
         ENDIF
      ENDIF
   ELSE
      IF ::oSQLHistorico:UUID!=NIL
         IF Empty(SIA_Txt( ::oSQLHistorico:UUID ))
            lUUid:= .T.
         ENDIF
      ELSE
         IF Empty(SIA_Txt( ::oSQLHistorico:UUID ))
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

      // UPDATE directo, como Generar_PDF: el browse ya no trae las columnas pesadas.
      AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE facturas_historico SET fecha_timbrado=?,cadena_original=?,cadena_timbre=?,sello_cfdi=?," + ;
         "sello_timbre=?,certificado_sat=?,certificado_cfdi=?,uuid=?,estatus='T',vigente='S',xml_pac=? " + ;
         "WHERE folio_factura=? AND id_empresa=?", ;
         aCFDI[7], aCFDI[1], aCFDI[2], aCFDI[3], aCFDI[4], aCFDI[6], aCFDI[5], aCFDI[9], MemoRead(cFileXML), ;
         ::oSQLHistorico:folio_factura, ::oSQLHistorico:id_empresa ) )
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
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormFacturaSIA

RETURN NIL

//------------------------------------------------------------------------------
METHOD BV_SiaPedidosCheckState( oSender ) CLASS TFormFacturaSIA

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
METHOD CbxTipoComprobanteExit( oSender, oNextCtl ) CLASS TFormFacturaSIA

   IF oSender:nIndex==4
      ::oED_CondicionPago:Value:= ""
      ::oED_CondicionPago:lEnabled:= .F.
   ELSEIF oSender:nIndex==5 .OR. oSender:nIndex==3
      ::oED_CondicionPago:Value:= ""
      ::oED_CondicionPago:lEnabled:= .F.
      ::oED_Descuento:Value:= 0
      ::oED_Descuento:lEnabled:= .F.
      ::oED_UsoCFDI:Value:= "P01"
      ::oED_UsoCFDI:lEnabled:= .F.
   ELSEIF oSender:nIndex==2
      ::oED_UsoCFDI:Value:= "G02"
   ENDIF

   // Egreso: apaga el panel de venta de SIA (en NC no aplica el folio del ticket).
   ::PanelVentaNC()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn3GetData( oSender, Value, nImage ) CLASS TFormFacturaSIA
   DO CASE
      CASE Value == "S"; nImage := 6; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormFacturaSIA
  LOCAL nSuma,nSubTotal,nDescuentos,aItems,aDetalle,cQuery,nTotFlete,nIvaFlete
  LOCAL nFactorFlete,nFactorUtilidad,nCostoReal,nPrecioSugerido,nUtilidad
  LOCAL oSQLPagos,cSQLQuery,nTotalSinIVA,nTotalIVA,nTotalISR
  LOCAL nSumatoria,nIva,nIvaRetenido,nISR,nISRretenido,nTotal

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

  IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
  ENDIF

  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
  oSQLPagos:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLPagos:nCursorLocation:= adUseClient
  oSQLPagos:nCursorType:= adOpenDynamic
  oSQLPagos:nLockType:= adLockOptimistic
  oSQLPagos:Open()

  IF oSQLPagos:RecCount() > 0
     cSQLQuery:= "DELETE FROM facturas_detalle WHERE "+;
                 "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                 "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
     AppData:oMySQLMain:Execute( cSQLQuery )
     ::oSQLDetalleMain:Refresh()
  ENDIF

  IF ::oSQLDetalleMain:lOnAppend() .OR. ::oSQLDetalleMain:lOnEdit()
     ::oSQLDetalleMain:Cancel()
  ENDIF

  nSumatoria:= 0
  nIva:= 0
  nIvaRetenido:= 0
  nISR:= 0
  nISRretenido:= 0
  nTotal:= 0

  IF oSQLPagos:RecCount() > 0
     DO WHILE !oSQLPagos:EoF()
        nSumatoria  += oSQLPagos:subtotal_iva
        nIva        += oSQLPagos:iva_pago
        nIvaRetenido+= oSQLPagos:iva_retenido
        nISRretenido+= oSQLPagos:isr_retenido
        nTotal      += oSQLPagos:importe_pago
        oSQLPagos:Skip()
     ENDDO
     oSQLPagos:= NIL
     IF ::oSQLDetalleMain:AddNew()
        ::oSQLDetalleMain:id_empresa:= AppData:cIDCompany
        ::oSQLDetalleMain:folio_factura:= ::oSQLHistorico:folio_factura
        ::oSQLDetalleMain:fecha_factura:= ::oSQLHistorico:fecha_factura

        ::oSQLDetalleMain:id_item:= "ACT01"
        ::oSQLDetalleMain:nom_item:= "Pago"
        ::oSQLDetalleMain:unidad:= "act"
        ::oSQLDetalleMain:tipo_iva:= "IVA incluido"
        ::oSQLDetalleMain:cantidad:= 1
        ::oSQLDetalleMain:unidad_sat:= "ACT"
        ::oSQLDetalleMain:clave_sat:= "84111506"

        ::oSQLDetalleMain:precio:= nSumatoria
        ::oSQLDetalleMain:precio_iva:= nSumatoria
        ::oSQLDetalleMain:precio_descto:= 0
        ::oSQLDetalleMain:descto1:= 0
        ::oSQLDetalleMain:descuento:= 0
        ::oSQLDetalleMain:subtotal_descuentos:= 0
        ::oSQLDetalleMain:subtotal:= nSumatoria
        ::oSQLDetalleMain:subtotal_coniva:= nSumatoria
        ::oSQLDetalleMain:iva_porciento:= 16
        ::oSQLDetalleMain:iva_importe:= nIva
        ::oSQLDetalleMain:iva_retenido:= nIvaRetenido
        ::oSQLDetalleMain:isr_retenido:= nISRretenido
        ::oSQLDetalleMain:total:= nTotal

        ::oSQLDetalleMain:Update()
     ENDIF
  ENDIF

  IF !::oToolBar:lEnabled
     ::oToolBar:lEnabled := .T.
  ENDIF

  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage3:lEnabled:= .F.
  ::oFolderPage4:lEnabled:= .F.
  ::oFolderPage8:lEnabled:= .T.
  ::oTabCtrl:nIndex:= 1

  IF ::oNE_FolioFacturaPagos:Cargo != "EditRecord"
     ::oBevel1:Disable()
     ::oBtnEjecutar:Cargo:= "nowait"
     ::oBtnEjecutar:Click()
  ELSE
     ::oBrwFacturasMod:Refresh()
  ENDIF
  ::oBrwFacturasMod:SetFocus(.T.)
  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerCountTimer( oSender ) CLASS TFormFacturaSIA
   LOCAL cSQLQuery,nRecs,dFechaUno,dFechaDos,cFechaUno,cFechaDos,nResult
   LOCAL nIva,nSumatoria,nImporteIVA,nSubTotal,nDescuentos,lActualizar,nISR
   LOCAL nImporte,nImporteConDescto

   ::oTimerCount:Stop()

   // Durante la captura de una factura o NC no se toca la lista: el timer la
   // cerraba y abria (otra estacion grabo una) o releia el renglon con el
   // AddNew pendiente, y el Update de GrabarVentasDeSIA escribia sobre el
   // primer renglon del periodo (24-dic-2026: NC B00048125 sobre B00047913).
   // Se vuelve a encender al grabar o cancelar la captura.
   IF ::oFolderPage2:lEnabled .OR. ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      RETURN NIL
   ENDIF

   // Termino un proceso lanzado desde Facturas filtradas (FacturaEnHistorico):
   // su renglon muestra el estado nuevo (timbrada, cancelada, cliente, fecha...).
   IF ::lRefrescarFiltro
      ::lRefrescarFiltro := .F.
      IF ::oTF_Browses:nIndex == 2 .AND. ::oSQLFiltro:lOpen .AND. ::oSQLFiltro:RecCount() > 0
         TRY
            ::oSQLFiltro:RefreshCurrent()
            ::oBrwFacturasFiltro:RefreshCurrent()
         CATCH
         END TRY
      ENDIF
   ENDIF

   IF ! PingSesionBD()
      RETURN NIL
   ENDIF
   ::oNE_HoraFactura:Value:= Time()

   IF ::oBrwFacturasMod:oDataSet:RecCount()==0
      ::LimpiarPanelFactura()   // si no, se quedaba la factura de la otra pestana
      RETURN NIL
   ENDIF

   //--------------------------------------------------------------------------
   // Recuperación automática de CFDI.
   //
   // Si MariaDB no recibió los datos fiscales pero el PAC sí generó un
   // XML timbrado, RecuperarCFDIPendiente() lo detectará y completará
   // facturas_historico y CxC.
   //--------------------------------------------------------------------------

   IF ( ::oSQLHistorico:uuid == NIL .OR. Empty( ::oSQLHistorico:uuid ) ) .AND. ;
      ! SIA_Txt( ::oSQLHistorico:estatus ) == "D"
      ::RecuperarCFDIPendiente()
   ENDIF

   // Si se agregaron o borraron facturas en el periodo, recargar el historico.
   // Solo cuando se cargo con las fechas de la barra (Ejecutar): con un filtro
   // especial el conteo nunca coincide y se recargaba todo en cada movimiento.
   IF ::lHistoricoPorFechas
      dFechaUno:= ::oED_FechaUnoFiltro:Value
      dFechaDos:= ::oED_FechaDosFiltro:Value
      cSQLQuery:= "SELECT count(*) FROM facturas_historico WHERE " + ;
                   "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                   "fecha_factura>='" + DToS(dFechaUno) + "' AND " + ;
                   "fecha_factura<='" + DToS(dFechaDos) + "' AND " + ;
                   "COALESCE(estatus,'')<>'D'" + SIA_FiltroVendedor( "" )
      nRecs := AppData:oMySQLMain:QueryValue( cSQLQuery )
      IF ValType( nRecs ) = "N" .AND. nRecs != ::oSQLHistorico:RecCount()
         // Misma consulta (cSelect) de Ejecutar.
         WITH OBJECT ::oSQLHistorico
              :Close()
              :oDataSource:= AppData:oMySQLMain
              :lOpen := .T.
         END WITH
         ::oBrwFacturasMod:SetFocus(.T.)
      ENDIF
   ENDIF
   IF ::oSQLHistorico:ID_CLIENTE!=NIL
      IF !Empty(SIA_Txt( ::oSQLHistorico:ID_CLIENTE ))
         cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
                      "nif='" + SIA_Txt( ::oSQLHistorico:RFC_CLIENTE ) + "' AND "+;
                      "id_cliente='" + SIA_Txt( ::oSQLHistorico:ID_CLIENTE ) + "'"
      ELSE
         cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                      "nif='" + SIA_Txt( ::oSQLHistorico:RFC_CLIENTE ) + "'"
      ENDIF
   ELSE
      cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                   "nif='" + SIA_Txt( ::oSQLHistorico:RFC_CLIENTE ) + "'"
   ENDIF
   // Cliente: solo si cambia (cada reapertura son 2 consultas). Cerrar ANTES de
   // asignar oDataSource: con el dataset abierto, asignarlo lo reabre con la
   // consulta anterior. Como Rozep (3bc6ca1).
   IF !( ::oSQLClientes:lOpen .AND. ::oSQLClientes:RecCount() == 1 .AND. ;
         AllTrim( hb_ValToStr( ::oSQLClientes:nif ) ) == AllTrim( hb_ValToStr( ::oSQLHistorico:RFC_CLIENTE ) ) .AND. ;
         AllTrim( hb_ValToStr( ::oSQLClientes:id_cliente ) ) == AllTrim( hb_ValToStr( ::oSQLHistorico:ID_CLIENTE ) ) )
      WITH OBJECT ::oSQLClientes
         :Close()
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= cSQLQuery
         :lOpen := .T.
      END WITH
   ENDIF
   cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                "FROM facturas_detalle AS detalle " + ;
                "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                "WHERE "+;
                "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
   WITH OBJECT ::oSQLDetalleMain
        :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior
        :oDataSource:= AppData:oMySQLMain
        :cSelect := cSQLQuery
        :lOpen := .T.
        IF !:lOpen
           :Close()
           AvisoGrande( "No se puede abrir DETALLES" )
        ENDIF
   END WITH
   ::oNE_SubTotalSIA:Value := 0
   ::oNE_DescuentoSIA:Value:= 0
   ::oNE_IVASIA:Value      := 0
   ::oNE_TotalSIA:Value    := 0
   ::oNE_ImporteISRmain:Value:= 0
   ::oNE_FechaDeVenta:Value:= 0
   ::oNE_FolioDeVenta:Value:= 0
   ::oNE_TotalTicket:Value := 0
   ::oNE_SumaMenosDescto:Value:= 0
   nIva := 0
   nSumatoria:= 0
   nImporteIVA:= 0
   nSubTotal:= 0
   nDescuentos:= 0
   nISR:= 0
   nImporte:= 0
   nImporteConDescto:= 0
   lActualizar:= .F.
   // Recorrido sin redibujar el browse del detalle (antes SaveState/RestoreState(.T.),
   // y RestoreState vuelve a ejecutar el SELECT). Como Rozep.
   ::oSQLDetalleMain:GoTop( .F. )
   DO WHILE ! ::oSQLDetalleMain:Eof()
      IF ::oSQLDetalleMain:iva_importe > 0
         nIva := ::oSQLDetalleMain:iva_importe
      ELSE
         nIva := 0
      ENDIF
      nISR+= ::oSQLDetalleMain:isr_retenido
      nImporte+=  ( ::oSQLDetalleMain:cantidad * ::oSQLDetalleMain:precio)
      nImporteConDescto+= ( ::oSQLDetalleMain:cantidad * ::oSQLDetalleMain:precio) - ::oSQLDetalleMain:descuento
      IF ::oSQLDetalleMain:iva_importe > 0
         IF ::oSQLDetalleMain:descuento>0
            IF !Empty(::oSQLHistorico:folio_venta) .AND. ::oSQLHistorico:total_venta > 0
               nSumatoria += ::oSQLDetalleMain:subtotal
               nDescuentos+= ::oSQLDetalleMain:descuento
               nSubTotal  += ::oSQLDetalleMain:total
               nImporteIVA+= ::oSQLDetalleMain:iva_importe
            ELSE
               nSumatoria += ::oSQLDetalleMain:subtotal_coniva // _coniva
               nDescuentos+= ::oSQLDetalleMain:descuento
               nSubTotal  += ::oSQLDetalleMain:total
               nImporteIVA+= ::oSQLDetalleMain:iva_importe
            ENDIF
         ELSE
            nSumatoria += ::oSQLDetalleMain:subtotal_coniva
            nSubTotal  += ::oSQLDetalleMain:total
            nImporteIVA+= ::oSQLDetalleMain:iva_importe
         ENDIF
      ELSE
         nSumatoria += ::oSQLDetalleMain:subtotal
         nDescuentos+= ::oSQLDetalleMain:descuento
         nSubTotal  += ::oSQLDetalleMain:total
         nImporteIVA+= ::oSQLDetalleMain:iva_importe
      ENDIF
      ::oSQLDetalleMain:Skip( 1, .F. )
   ENDDO
   ::oSQLDetalleMain:GoTop()
   IF nDescuentos > 0
      ::oNE_SumaMenosDescto:Value:= nImporteConDescto
   ELSE
      ::oNE_SumaMenosDescto:Value:= 0
   ENDIF
   ::oNE_SubTotalSIA:Value := nSumatoria     // ::oSQLHistorico:SUMATORIA
   ::oNE_DescuentoSIA:Value:= nDescuentos    // ::oSQLHistorico:DESCUENTOS
   ::oNE_IVASIA:Value      := nImporteIVA   // ::oSQLHistorico:IVA
   ::oNE_TotalSIA:Value    := nSubTotal      // ( nSumatoria-nDescuentos) + nImporteIVA // ::oSQLHistorico:TOTAL
   ::oNE_ImporteISRmain:Value:= nISR
   ::oNE_FechaDeVenta:Value:= ::oSQLHistorico:fecha_venta
   // Caja y folio del ticket ("Z  2877"); sin caja grabada, solo el folio.
   ::oNE_FolioDeVenta:Value:= SIA_CajaFolio( ::oSQLHistorico )
   ::oNE_TotalTicket:Value := ::oSQLHistorico:total_venta
   ::oNE_SumaMenosDescto:Value:= ::oNE_SubTotalSIA:Value - ::oNE_DescuentoSIA:Value

   // Comparar a 2 decimales: la sumatoria guardada viene redondeada (Str) y
   // la calculada no; sin redondear se volvia a grabar en cada visita.
   IF Round( nSumatoria, 2 ) != Round( IIF( ValType( ::oSQLHistorico:sumatoria ) == "N", ::oSQLHistorico:sumatoria, 0 ), 2 )
      TEXT INTO cSQLQuery
         UPDATE facturas_historico SET
         sumatoria=?, iva=?,total=?,descuentos=?,isr_retenido=? WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
      ENDTEXT
      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                              AllTrim(Str(::oNE_SubTotalSIA:Value)), ;
                              AllTrim(Str(::oNE_IVASIA:Value)), ;
                              AllTrim(Str(::oNE_TotalSIA:Value)), ;
                              AllTrim(Str(::oNE_DescuentoSIA:Value)), ;
                              AllTrim(Str(nISR)), ;
                              ::oSQLHistorico:folio_factura, ;
                              DToS(::oSQLHistorico:fecha_factura), ;
                              ::oSQLHistorico:id_empresa )
      AppData:oMySQLMain:Execute( cSQLQuery )
      // Releer solo esta factura, no todo el historico.
      ::oSQLHistorico:RefreshCurrent()
   ENDIF
   ::CargarDoctosRel( ::oSQLHistorico )

   ::oBrwDetalleMain:aCols[6]:cFooter := Transform( nSumatoria, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[7]:cFooter := Transform( nDescuentos, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[8]:cFooter := Transform( nISR, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[9]:cFooter := Transform( nImporteIVA, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[11]:cFooter:= Transform( nSubTotal, "9,999,999.99" )

RETURN NIL

//------------------------------------------------------------------------------
// Deja vacio el panel de abajo (detalle, totales, ticket y documentos
// relacionados) cuando la pestana activa no tiene facturas. Antes se quedaba
// la ultima factura vista en la otra pestana (2026-12-14).
//------------------------------------------------------------------------------
METHOD LimpiarPanelFactura() CLASS TFormFacturaSIA
   LOCAL n

   WITH OBJECT ::oSQLDetalleMain
        :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior
        :oDataSource:= AppData:oMySQLMain
        :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                    "FROM facturas_detalle AS detalle " + ;
                    "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                    "WHERE 0"
        :lOpen := .T.
   END WITH
   ::oNE_SubTotalSIA:Value   := 0
   ::oNE_DescuentoSIA:Value  := 0
   ::oNE_IVASIA:Value        := 0
   ::oNE_TotalSIA:Value      := 0
   ::oNE_ImporteISRmain:Value:= 0
   ::oNE_FechaDeVenta:Value  := 0
   ::oNE_FolioDeVenta:Value  := 0
   ::oNE_TotalTicket:Value   := 0
   ::oNE_SumaMenosDescto:Value:= 0
   ::oBrwDoctosRel:aArrayData:= {}
   ::oBrwDoctosRel:Refresh( .T. )
   FOR EACH n IN { 6, 7, 8, 9, 11 }
      ::oBrwDetalleMain:aCols[ n ]:cFooter := Transform( 0, "9,999,999.99" )
   NEXT
   ::oBrwDetalleMain:Refresh( .T. )

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage ) CLASS TFormFacturaSIA

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormFacturaSIA
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]>0
     IF !::oBrwNotasDeVenta:IsMultipleEdit() .and. !lCanceled
         ::oBrwNotasDeVenta:SetValue( 6, Value )
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit ) CLASS TFormFacturaSIA
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]=0
     RETURN .F.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturaSIA
   IF nKey== VK_DELETE
      ::oBrwNotasDeVenta:Delete()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormFacturaSIA
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA
   LOCAL lNotaCredito, dFecha

   DEFAULT lGrabarTotales TO .F.

   // Desde la lista (boton Documentos relacionados, pestana 2 apagada) los
   // controles de captura estan vacios o traen otra factura: el tipo y la fecha
   // se toman del renglon de la lista. Antes tronaba con la clave del cliente en
   // NIL, sumaba la NC como ingreso y cambiaba la fecha de sus conceptos.
   IF ::oFolderPage2:lEnabled
      lNotaCredito := ( ::oCbxTipoComprobante:nIndex == 2 )
      dFecha       := ::oED_FechaFactura:Value
   ELSE
      lNotaCredito := ( SIA_Txt( ::oSQLHistorico:tipo_comprobante ) == "E" )
      dFecha       := ::oSQLHistorico:fecha_factura
   ENDIF

   nRecNo := ::oSQLDetalle:RecNo()

   // FIX: se reactiva el reinicio de los acumuladores. Antes estaba comentado,
   // por lo que cada llamada a CalculaTotal() sumaba sobre los valores que ya
   // traÃ­an los controles (de la llamada anterior, o de la carga inicial de la
   // factura), inflando/duplicando sumatoria, IVA, descuento y total cada vez
   // que se usaba "Recalcular IVA" mas de una vez sobre la misma factura.

   ::oNE_Sumatoria:Value        := 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value     := 0
   ::oNE_ImporteIVA:Value       := 0
   ::oNE_SubIVA:Value           := 0
   ::oNE_TotalGeneral:Value     := 0

   nIva := 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         // Nota de credito: el precio de sus partidas es IVA incluido; la base
         // sin IVA esta en subtotal_coniva. Antes se sumaba cantidad*precio y
         // luego el IVA otra vez (total = conceptos + IVA, mal en pantalla).
         IF lNotaCredito .AND. HB_ISNUMERIC( :subtotal_coniva ) .AND. :subtotal_coniva > 0
            ::oNE_Sumatoria:Value+= :subtotal_coniva
            ::oNE_ImporteIVA:Value+= :iva_importe
            ::oNE_ImporteDescuento:Value+= :descuento
         ELSEIF :iva_importe>0
            // FIX: se acumulaba en ::oNE_SubTotalSIA (control de OTRO panel/metodo,
            // el de ImportarTotalSIA) en vez de ::oNE_Sumatoria, que es el campo que
            // realmente se usa mas abajo para calcular el total y para el UPDATE a
            // facturas_historico. Por eso "sumatoria" se grababa con un valor viejo,
            // desincronizado del detalle real -> total distinto al del XML timbrado.
            ::oNE_Sumatoria:Value+= :cantidad * :precio
            ::oNE_ImporteIVA:Value+= :iva_importe
            ::oNE_ImporteDescuento:Value+= :descuento
         ELSE
            ::oNE_Sumatoria:Value+= :cantidad * :precio
            ::oNE_ImporteDescuento:Value+= :descuento
         ENDIF
         IF HB_ISDATE( dFecha ) .AND. ! Empty( dFecha ) .AND. :fecha_factura != dFecha
            :Edit()
            :fecha_factura:= dFecha
            :Update()
         ENDIF
         :Skip()
      ENDDO
   END WITH
   ::oNE_TotalGeneral:Value:= (::oNE_Sumatoria:Value-::oNE_ImporteDescuento:Value) +::oNE_ImporteIVA:Value
   IF lGrabarTotales
      TEXT INTO cSQLQuery
         UPDATE facturas_historico SET
         sumatoria=?,
         iva=?,
         total=?,
         descuentos=?
         WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
      ENDTEXT

      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                              AllTrim(Str(::oNE_Sumatoria:Value)), ;
                              AllTrim(Str(::oNE_ImporteIVA:Value)), ;
                              AllTrim(Str(::oNE_TotalGeneral:Value)), ;
                              AllTrim(Str(::oNE_ImporteDescuento:Value)), ;
                              ::FolioCaptura(), ;
                              DToS( ::FechaCaptura() ), ;
                              AppData:cIDCompany )
      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oSQLHistorico:RefreshCurrent()
   ENDIF
   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
// Factura en captura (pestana 2 activa y folio ya asignado en oNE_FolioFactura:Cargo).
// Los totales, el Aceptar y el borrado de conceptos se graban con este folio y no
// con el renglon de la lista (oSQLHistorico): la lista se refresca y, si otra
// estacion grabo una factura al mismo tiempo, puede quedar en esa otra factura.
//------------------------------------------------------------------------------
METHOD EnCaptura() CLASS TFormFacturaSIA
RETURN ::oFolderPage2:lEnabled .AND. HB_ISCHAR( ::oNE_FolioFactura:Cargo ) .AND. ;
       ! Empty( ::oNE_FolioFactura:Cargo )

//------------------------------------------------------------------------------
METHOD FolioCaptura() CLASS TFormFacturaSIA
   IF ::EnCaptura()
      RETURN AllTrim( ::oNE_FolioFactura:Cargo )
   ENDIF
RETURN AllTrim( SIA_Txt( ::oSQLHistorico:folio_factura ) )

//------------------------------------------------------------------------------
// Fecha grabada de la factura en captura (de la base: la de pantalla puede
// haberse cambiado y todavia no estar grabada en el encabezado).
METHOD FechaCaptura() CLASS TFormFacturaSIA
   LOCAL xFecha

   IF ::EnCaptura()
      xFecha := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                   "SELECT fecha_factura FROM facturas_historico WHERE id_empresa=? AND folio_factura=?", ;
                   AppData:cIDCompany, ::FolioCaptura() ) )
      IF HB_ISCHAR( xFecha ) .AND. ! Empty( xFecha )
         xFecha := hb_SToD( StrTran( Left( xFecha, 10 ), "-", "" ) )
      ENDIF
      IF HB_ISDATE( xFecha ) .AND. ! Empty( xFecha )
         RETURN xFecha
      ENDIF
      IF HB_ISDATE( ::oED_FechaFactura:Value )
         RETURN ::oED_FechaFactura:Value
      ENDIF
   ENDIF
RETURN ::oSQLHistorico:fecha_factura

//------------------------------------------------------------------------------
// Deja la lista (oSQLHistorico) en la factura en captura. Regresa .F. si no la
// encuentra; en ese caso no se debe editar el renglon actual.
//------------------------------------------------------------------------------
METHOD UbicarFacturaCaptura() CLASS TFormFacturaSIA
   LOCAL cFolio, nRecNo

   IF ! ::EnCaptura()
      RETURN .T.
   ENDIF
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   cFolio := AllTrim( ::oNE_FolioFactura:Cargo )
   IF AllTrim( SIA_Txt( ::oSQLHistorico:folio_factura ) ) == cFolio
      RETURN .T.
   ENDIF
   nRecNo := ::oSQLHistorico:RecNo()
   ::oSQLHistorico:GoTop()
   DO WHILE ! ::oSQLHistorico:Eof()
      IF AllTrim( SIA_Txt( ::oSQLHistorico:folio_factura ) ) == cFolio
         RETURN .T.
      ENDIF
      ::oSQLHistorico:Skip()
   ENDDO
   ::oSQLHistorico:GoTo( nRecNo )

RETURN .F.

//------------------------------------------------------------------------------
METHOD CopyFolioFactura() CLASS TFormFacturaSIA

   IF ::oTF_Browses:nIndex==1
      WITH OBJECT TClipBoard():Create( Self )
         IF :Open()
            :Empty()
            :SetText( ::oSQLHistorico:folio_factura )
         ENDIF
         :Destroy()
      END
   ELSE
      WITH OBJECT TClipBoard():Create( Self )
         IF :Open()
            :Empty()
            :SetText( ::oSQLFiltro:folio_factura )
         ENDIF
         :Destroy()
      END
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormFacturaSIA

   IF ::oTF_Browses:nIndex==1
      WITH OBJECT TClipBoard():Create( Self )
         IF :Open()
            :Empty()
            :SetText( ::oSQLHistorico:uuid )
         ENDIF
         :Destroy()
      END
   ELSE
      WITH OBJECT TClipBoard():Create( Self )
         IF :Open()
            :Empty()
            :SetText( ::oSQLFiltro:uuid )
         ENDIF
         :Destroy()
      END
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormFacturaSIA

   IF ::oTF_Browses:nIndex==1
      WITH OBJECT TClipBoard():Create( Self )
         IF :Open()
            :Empty()
            :SetText( ::oSQLHistorico:rfc_cliente )
         ENDIF
         :Destroy()
      END
   ELSE
      WITH OBJECT TClipBoard():Create( Self )
         IF :Open()
            :Empty()
            :SetText( ::oSQLFiltro:rfc_cliente )
         ENDIF
         :Destroy()
      END
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// Menu de clic derecho "Complemento de Pago".
// - Factura sin cargo activo en CxC: proceso de siempre (CrearComplementoPago).
// - Con cargo y sin pagos: registrar primero el pago en Abonos.
// - Con pagos PENDIENTES: elegir UNO y generarlo con GenerarComplementoPagoCxC.
//   Un pago por complemento desde este menu. Varios pagos en un mismo
//   complemento: pantalla de complementos CxC (ActualizarPagoCxCTimbrado ya
//   marca todos sus pagos al timbrar).
// - Todos sus pagos con complemento: lista de folios y su estado.
//------------------------------------------------------------------------------
METHOD MenuComplementoPago() CLASS TFormFacturaSIA

   LOCAL cUUID, cSQL, aCargos, aPagos, hPago, aPendientes, aLista
   LOCAL aComplementos, hComp, cTexto, cEstado, nOpcion, cAviso
   LOCAL nIdPago, nOtras, nRemis, oError, cDetalle
   LOCAL cFolioNuevo := "", lTimbrar := .F., aResHecho := {}, aResPend := {}
   LOCAL cFolio       := ""
   LOCAL lTransaccion := .F.
   LOCAL lGenerado    := .F.
   LOCAL bNum := {| x | IIF( ValType( x ) == "N", x, Val( hb_ValToStr( x ) ) ) }
   LOCAL bFec := {| x | IIF( ValType( x ) == "D", DToC( x ), AllTrim( hb_ValToStr( x ) ) ) }
   LOCAL bImp := {| x | AllTrim( Transform( Eval( bNum, x ), "999,999,999.99" ) ) }

   // Empresa sin Cuentas por Cobrar: el proceso de siempre, sin consultar CxC.
   IF ! CxCHabilitado()
      RETURN ::CrearComplementoPago()
   ENDIF

   // Trabajar sobre la factura seleccionada en la pestana activa.
   IF ! ::FacturaEnHistorico()
      RETURN NIL
   ENDIF

   IF ! ::oSQLHistorico:lOpen .OR. ::oSQLHistorico:RecCount() == 0 .OR. ::oSQLHistorico:Eof()
      AvisoGrande( "Seleccione la factura.", "Complemento de Pago" )
      RETURN NIL
   ENDIF

   cUUID := IIF( ValType( ::oSQLHistorico:uuid ) == "C", SIA_Txt( ::oSQLHistorico:uuid ), "" )

   // Sin timbrar o un complemento (tipo P): no se controla en CxC.
   // CrearComplementoPago ya avisa si es tipo P.
   IF Empty( cUUID ) .OR. AllTrim( hb_ValToStr( ::oSQLHistorico:tipo_comprobante ) ) == "P"
      RETURN ::CrearComplementoPago()
   ENDIF

   // ------------------------------------------------------------
   // Caso 1: sin cargo activo en CxC -> proceso de siempre.
   // ------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila, id_cliente, rfc_cliente, nombre_cliente " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "  AND uuid = ? " + ;
      "  AND tipo_movimiento = 'CARGO' " + ;
      "  AND COALESCE(estatus,'') <> 'CANCELADO' " + ;
      "ORDER BY id_fila", ;
      AppData:cIdCompany, ;
      cUUID )

   aCargos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF ! HB_ISARRAY( aCargos ) .OR. Len( aCargos ) == 0
      RETURN ::CrearComplementoPago()
   ENDIF

   // La factura esta en CxC: autorizacion de CxC de esta ventana (AutorizarCxC).
   // Sin ella no se sigue: un complemento manual de una factura con CxC
   // dejaria sus pagos sin ligar.
   IF ! ::AutorizarCxC()
      RETURN NIL
   ENDIF

   // ------------------------------------------------------------
   // Pagos (no cancelados) con abonos activos a esta factura, por
   // UUID o por id_fila_relacionada. n_otras: otras facturas del
   // mismo pago; n_remis: remisiones del mismo pago.
   // ------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT p.id_pago, p.fecha_pago, p.forma_pago, p.importe_pago, p.estatus, " + ;
      "SUM(a.importe_abono) AS aplicado, " + ;
      "(SELECT COUNT(*) FROM mov_clientes_detalle o " + ;
      "  WHERE o.id_empresa = p.id_empresa AND o.id_pago = p.id_pago " + ;
      "    AND o.tipo_movimiento = 'ABONO' " + ;
      "    AND COALESCE(o.estatus,'') <> 'CANCELADO' " + ;
      "    AND COALESCE(o.uuid,'') <> '' AND o.uuid <> ?) AS n_otras, " + ;
      "(SELECT COUNT(*) FROM mov_clientes_detalle r " + ;
      "  WHERE r.id_empresa = p.id_empresa AND r.id_pago = p.id_pago " + ;
      "    AND r.tipo_movimiento = 'ABONO' " + ;
      "    AND COALESCE(r.estatus,'') <> 'CANCELADO' " + ;
      "    AND COALESCE(r.uuid,'') = '') AS n_remis " + ;
      "FROM mov_clientes_detalle a " + ;
      "INNER JOIN mov_clientes_pagos p " + ;
      "   ON p.id_empresa = a.id_empresa " + ;
      "  AND p.id_pago = a.id_pago " + ;
      "WHERE a.id_empresa = ? " + ;
      "  AND a.tipo_movimiento = 'ABONO' " + ;
      "  AND COALESCE(a.estatus,'') <> 'CANCELADO' " + ;
      "  AND COALESCE(p.estatus,'') <> 'CANCELADO' " + ;
      "  AND ( a.uuid = ? OR a.id_fila_relacionada IN ( " + ;
      "        SELECT c.id_fila FROM mov_clientes_detalle c " + ;
      "        WHERE c.id_empresa = ? AND c.uuid = ? " + ;
      "          AND c.tipo_movimiento = 'CARGO' " + ;
      "          AND COALESCE(c.estatus,'') <> 'CANCELADO' ) ) " + ;
      "GROUP BY p.id_pago, p.fecha_pago, p.forma_pago, p.importe_pago, p.estatus " + ;
      "ORDER BY p.fecha_pago, p.id_pago", ;
      cUUID, ;
      AppData:cIdCompany, ;
      cUUID, ;
      AppData:cIdCompany, ;
      cUUID )

   aPagos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF ! HB_ISARRAY( aPagos )
      aPagos := {}
   ENDIF

   // ------------------------------------------------------------
   // Caso 2: tiene cargo pero ningun pago.
   // ------------------------------------------------------------
   IF Len( aPagos ) == 0

      IF PreguntaGrande( "Esta factura se controla en Cuentas por Cobrar. " + ;
                   "Primero registre el pago en Abonos." + CRLF + CRLF + ;
                   "¿Abrir Abonos con este cliente?", ;
                   "Complemento de Pago" )

         WITH OBJECT TFormAbonosCxC()
            :cIdCliente     := AllTrim( hb_ValToStr( aCargos[ 1 ][ "id_cliente" ] ) )
            :cNombreCliente := AllTrim( hb_ValToStr( aCargos[ 1 ][ "nombre_cliente" ] ) )
            :cRFCCliente    := AllTrim( hb_ValToStr( aCargos[ 1 ][ "rfc_cliente" ] ) )
            // Al aplicar el abono ofrece generar y timbrar el complemento.
            :lDesdeSIA      := .T.
            :New( Self )
            :ShowModal()
            cFolioNuevo := :cFolioComplemento
            lTimbrar    := :lTimbrarAhora
            aResHecho   := :aResHecho
            aResPend    := :aResPendiente
            :Close()
            :End()
         END WITH

         ::SetFocus( .T. )

         // Si se genero el complemento: refrescar Ultimas facturas y
         // posicionarse en el folio nuevo (IrAFactura carga su detalle con
         // TimerCountTimer), aunque no se timbre ahora. Con Si, timbrarlo.
         IF ! Empty( cFolioNuevo )
            IF ::IrAFactura( cFolioNuevo, Date() ) .AND. lTimbrar
               ::TimbrarSinPreguntar()
            ENDIF
            ResultadoAbonoCxC( aResHecho, aResPend, cFolioNuevo )
         ENDIF

      ENDIF

      RETURN NIL

   ENDIF

   aPendientes := {}

   FOR EACH hPago IN aPagos
      IF Upper( AllTrim( hb_ValToStr( hPago[ "estatus" ] ) ) ) == "PENDIENTE"
         AAdd( aPendientes, hPago )
      ENDIF
   NEXT

   // ------------------------------------------------------------
   // Caso 3: pagos sin complemento. Se genera UNO por complemento.
   // ------------------------------------------------------------
   IF Len( aPendientes ) > 0

      IF Len( aPendientes ) == 1
         hPago := aPendientes[ 1 ]
      ELSE
         aLista := {}
         FOR EACH hPago IN aPendientes
            AAdd( aLista, { hb_NToS( Eval( bNum, hPago[ "id_pago" ] ) ), ;
                            Eval( bFec, hPago[ "fecha_pago" ] ), ;
                            AllTrim( hb_ValToStr( hPago[ "forma_pago" ] ) ), ;
                            Eval( bImp, hPago[ "importe_pago" ] ), ;
                            Eval( bImp, hPago[ "aplicado" ] ), ;
                            hb_NToS( Eval( bNum, hPago[ "n_otras" ] ) ) } )
         NEXT

         nOpcion := MsgArray( aLista, ;
                              { "Pago", "Fecha", "Forma", "Importe pago", ;
                                "Aplicado a esta factura", "Otras facturas" }, ;
                              "Esta factura tiene " + hb_NToS( Len( aPendientes ) ) + ;
                              " pagos sin complemento. Elija uno: se genera un " + ;
                              "complemento por pago.", ;
                              "Complemento de Pago", .T., .F. )

         IF nOpcion == 0
            RETURN NIL
         ENDIF

         hPago := aPendientes[ nOpcion ]
      ENDIF

      nIdPago := Eval( bNum, hPago[ "id_pago" ] )
      nOtras  := Eval( bNum, hPago[ "n_otras" ] )
      nRemis  := Eval( bNum, hPago[ "n_remis" ] )
      cAviso  := ""

      IF nOtras > 0
         cAviso += CRLF + CRLF + "ATENCIÓN: este pago también se aplicó a " + ;
                   hb_NToS( nOtras ) + " factura(s) más. El complemento las incluirá."
      ENDIF

      IF nRemis > 0
         cAviso += CRLF + CRLF + "Lo aplicado a " + hb_NToS( nRemis ) + ;
                   " remisión(es) de este pago no entra en el complemento."
      ENDIF

      IF ! PreguntaGrande( "¿Generar el complemento de pago (REP) de este pago?" + CRLF + CRLF + ;
                     "Pago CxC No. " + hb_NToS( nIdPago ) + CRLF + ;
                     "Fecha: " + Eval( bFec, hPago[ "fecha_pago" ] ) + CRLF + ;
                     "Forma de pago: " + AllTrim( hb_ValToStr( hPago[ "forma_pago" ] ) ) + CRLF + ;
                     "Importe del pago: " + Eval( bImp, hPago[ "importe_pago" ] ) + CRLF + ;
                     "Aplicado a esta factura: " + Eval( bImp, hPago[ "aplicado" ] ) + ;
                     cAviso, ;
                     "Complemento de Pago" )
         RETURN NIL
      ENDIF

      // Wait_Off() en todos los caminos para no dejar el formulario
      // deshabilitado; un error a medio proceso no deja la transaccion abierta.
      Wait_On( "Generando complemento de pago... un momento, por favor" )

      TRY
         lGenerado := GenerarComplementoPagoCxC( { nIdPago }, @lTransaccion, @cFolio )
      CATCH oError
         Wait_Off()

         IF lTransaccion
            AppData:oMySQLMain:RollBackTrans()
            lTransaccion := .F.
         ENDIF

         IF ValType( oError ) == "O"
            cDetalle := oError:Description + " " + hb_ValToStr( oError:Operation )
         ELSE
            cDetalle := hb_ValToStr( oError )
         ENDIF

         AvisoGrande( "ERROR AL GENERAR EL COMPLEMENTO DE PAGO." + CRLF + CRLF + ;
                  AllTrim( cDetalle ), "Complemento de Pago" )
         lGenerado := .F.
      END TRY

      Wait_Off()

      // Dejar el complemento seleccionado en Ultimas facturas, listo para
      // timbrarlo (GenerarComplementoPagoCxC lo graba con la fecha de hoy).
      IF ValType( lGenerado ) == "L" .AND. lGenerado .AND. ! Empty( cFolio )
         ::IrAFactura( cFolio, Date() )
      ENDIF

      RETURN NIL

   ENDIF

   // ------------------------------------------------------------
   // Caso 4: todos sus pagos ya tienen complemento.
   // ------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT DISTINCT h.folio_factura, h.fecha_factura, h.uuid, h.estatus " + ;
      "FROM det_complemento_pagos d " + ;
      "INNER JOIN facturas_historico h " + ;
      "   ON h.id_empresa = d.id_empresa " + ;
      "  AND h.folio_factura = d.folio_factura " + ;
      "  AND h.fecha_factura = d.fecha_factura " + ;
      "WHERE d.id_empresa = ? " + ;
      "  AND d.uuid = ? " + ;
      "ORDER BY h.fecha_factura, h.folio_factura", ;
      AppData:cIdCompany, ;
      cUUID )

   aComplementos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   cTexto := "Todos los pagos de esta factura ya tienen complemento de pago."

   IF HB_ISARRAY( aComplementos ) .AND. Len( aComplementos ) > 0

      cTexto += CRLF + CRLF + "Complementos:"

      FOR EACH hComp IN aComplementos

         cEstado := Upper( AllTrim( hb_ValToStr( hComp[ "estatus" ] ) ) )

         DO CASE
         CASE cEstado == "X" .OR. cEstado == "C"
            cEstado := "CANCELADO"
         CASE ValType( hComp[ "uuid" ] ) == "C" .AND. ! Empty( hComp[ "uuid" ] )
            cEstado := "TIMBRADO"
         OTHERWISE
            cEstado := "SIN TIMBRAR"
         ENDCASE

         cTexto += CRLF + "Folio " + AllTrim( hb_ValToStr( hComp[ "folio_factura" ] ) ) + ;
                   " del " + Eval( bFec, hComp[ "fecha_factura" ] ) + ": " + cEstado

      NEXT

   ELSE

      cTexto += CRLF + CRLF + "No se encontraron los folios de complemento de esta factura."

   ENDIF

   InfoGrande( cTexto, "Complemento de Pago" )

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearComplementoPago() CLASS TFormFacturaSIA

  // Pestana 3 (cobranza): el boton Pagos va al flujo de CxC con la factura
  // seleccionada ahi, igual que Complemento de Pago del menu del browse.
  // Si es MenuComplementoPago quien llama (factura sin cargo activo), se sigue
  // el proceso de siempre: evita el ciclo entre los dos metodos.
  IF ::oTF_Browses:nIndex==3 .AND. ! ( "MENUCOMPLEMENTOPAGO" $ Upper( ProcName( 1 ) ) )
     RETURN ::MenuComplementoPago()
  ENDIF

  // Pestanas 1 y 3 trabajan con ::oSQLHistorico (en la 3 ya lo posiciono
  // FacturaEnHistorico); solo la 2 usa ::oSQLFiltro.
  IF ::oTF_Browses:nIndex != 2
     IF ::oSQLHistorico:tipo_comprobante=="P"
        AvisoGrande( "LA FACTURA SELECCIONADA, NO CORRESPONDE PARA APLICAR COMPLENTO DE PAGOS..", "CFDI 4.0")
        RETURN .F.
     ENDIF
     WITH OBJECT ::oSQLClientes
        :oDataSource:= AppData:oMySQLMain
        :cSelect    := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='"+::oSQLHistorico:rfc_cliente+"'"
        :lOpen := .T.
        IF !:lOpen
           Wait_Off()
           AvisoGrande( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
     END WITH
     ::oBrwFacturasMod:cargo:= ::oSQLHistorico:folio_factura
     ::AddFacturaPagos(444)
  ELSE
     IF ::oSQLFiltro:tipo_comprobante=="P"
        AvisoGrande( "LA FACTURA SELECCIONADA, NO CORRESPONDE PARA APLICAR COMPLENTO DE PAGOS..", "CFDI 4.0")
        RETURN .F.
     ENDIF
     WITH OBJECT ::oSQLClientes
        :oDataSource:= AppData:oMySQLMain
        :cSelect    := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='"+ ::oSQLFiltro:rfc_cliente+"'"
        :lOpen := .T.
        IF !:lOpen
           Wait_Off()
           AvisoGrande( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
     END WITH
     ::oBrwFacturasMod:cargo:= ::oSQLFiltro:folio_factura
     ::AddFacturaPagos(444)
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormFacturaSIA
  LOCAL nn,cSQLQuery,oSQLDoctosR,aClientes,aID_Cliente,aFormasPago

  IF nDesdeMenu == NIL
     nDesdeMenu:= 555
  ENDIF
  ::oTimerCount:Stop()

  ::oNE_ClaveClientePagos:Value:= ::oSQLClientes:id_cliente

  ::oNoEdit9:Value := ::oSQLClientes:nombre_cliente
  ::oNoEdit10:Value:= ::oSQLClientes:domicilio
  ::oNoEdit11:Value:= ::oSQLClientes:colonia
  ::oNoEdit12:Value:= ::oSQLClientes:cod_postal
  ::oNoEdit13:Value:= ::oSQLClientes:localidad
  ::oNoEdit14:Value:= ::oSQLClientes:municipio
  ::oNoEdit15:Value:= ::oSQLClientes:ciudad
  ::oNoEdit16:Value:= ::oSQLClientes:estado
  ::oNoEdit17:Value:= ::oSQLClientes:pais

  WITH OBJECT ::oSQLPagos
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM facturas_historico WHERE '0'"
        :lOpen := .T.
        IF !:lOpen
           Wait_Off()
           RETURN NIL
        ENDIF
  END WITH
  WITH OBJECT ::oSQLDoctosDR
       :Close()
       :oDataSource := AppData:oMySQLMain
       :cSelect:= "SELECT * FROM det_complemento_pagos WHERE '0'"
       :lOpen := .T.
       IF !:lOpen
          Wait_Off()
          RETURN NIL
       ENDIF
  END WITH
  ::oTabCtrl:nIndex:= 4
  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage4:lEnabled:= .T.

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
  aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  ::oED_FechaCfdiPagos:Value:= Date()

  ::oED_UsoCFDIPagos:Value:= "CP01"
  ::oED_UsoCFDIPagos:lEnabled:= .F.
  ::oED_UsoCFDIPagos:OnExit()

  ::nCapturaItem:= 0
  ::lEditarPago:= .F.

  ::oED_RfcPagos:Value         := ::oSQLClientes:nif
  ::oED_RegimenPagos:Value     := ::oSQLClientes:regimen_fiscal
  ::oNE_FolioFacturaPagos:Value:= ::oSQLEmpresas:fol_facturas + 1
  ::oNE_ComprobantePagos:Value:= "<P>  Pagos"
  ::oNE_HoraFacturaPagos:Value:= Time()
  ::oED_FechaCfdiPagos:SetFocus(.T.)

 RETURN NIL


//------------------------------------------------------------------------------
METHOD EditarFechaHora() CLASS TFormFacturaSIA
  LOCAL cSQLQuery,lEditarCliente,dFecha,cHora,nRecno

  // Trabajar sobre la factura seleccionada en la pestana activa (desde
  // Facturas filtradas se posiciona Ultimas facturas en esa factura).
  IF ! ::FacturaEnHistorico()
     RETURN NIL
  ENDIF

  IF .T.
     IF ::oSQLHistorico:UUID!=NIL
        IF !Empty(SIA_Txt( ::oSQLHistorico:UUID ))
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

        ::oSQLHistorico:Refresh()

     ENDIF
  ENDIF

 RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormFacturaSIA
  LOCAL cSQLQuery,lEditarCliente,cFolioFactura,dFechaFactura,cID_Cliente,cRFC_Cliente
  LOCAL cTipoCFDI,cTipoFactura

  // Trabajar sobre la factura seleccionada en la pestana activa (desde
  // Facturas filtradas se posiciona Ultimas facturas en esa factura).
  IF ! ::FacturaEnHistorico()
     RETURN NIL
  ENDIF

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
     Wait_On("Actualizando los datos del cliente..")
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                 "id_cliente='" + cID_Cliente+"' AND "+;
                 "nif='"        + cRFC_Cliente+"'"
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
         cTipoCFDI   := "Normal"
         cTipoFactura:= "Clientes"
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
                     "edo_cliente='"   + IF(::oSQLClientes:estado!=NIL,::oSQLClientes:estado,"..")  + "',"+;
                     "pais_cliente='"  + IF(::oSQLClientes:pais!=NIL,::oSQLClientes:pais,"..")      + "',"+;
                     "uso_cfdi='"      + ::oSQLClientes:uso_cfdi          +"',"+;
                     "regimen_receptor='" + ::oSQLClientes:regimen_fiscal +"', "+;
                     "tipo_cfdi='"     + cTipoCFDI     + "', "+;
                     "tipo_factura='"  + cTipoFactura  + "' "+;
                     "WHERE folio_factura='" + cFolioFactura       +"' AND "+;
                     "fecha_factura='"       + DToS(dFechaFactura) +"' AND "+;
                     "estatus='P'"
         AppData:oMySQLMain:Execute(cSQLQuery)
         ::oSQLHistorico:Refresh()
         ::oSQLClientes:Close()
      ENDIF
      Wait_Off()
  ENDIF
  ::oTimerCount:Enable()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnUndoGlobalClick( oSender ) CLASS TFormFacturaSIA
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
   ::oFolderPage3:lEnabled:= .F.
   ::oTabCtrl:nIndex:= 1
   ::oFolderPage8:lEnabled:= .T.
   ::oBrwNotasDeVenta:Zap()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarFacturaGlobalClick( oSender ) CLASS TFormFacturaSIA
  LOCAL oEmpresa,cSQLQuery,lNuevo,nFolioFactura,nIVA,nLastFolio,nLen,aLastFolios,aFolios
  LOCAL cNombre,nPosCrlf,nCuantasVentas,nVenta,nTotFacturado,cTipoSoftware,nErrorCode
  LOCAL cFileVentas,cMES_ANIO ,cDirXML,cFilePropinas,nn,nLenArray,lNuevaFacturaGlobal,oSQLFacturaGlobal
  LOCAL cNumeroMes,cPeriocidad,cFormaPago

  lNuevo:= .F. // ymwepzrrzkadtyfb
   SesionBDLatin1()   // tras una reconexion automatica la sesion ya no es latin1
  IF ::oRM_Ventas:nIndex==0
     AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO DE LAS <NOTAS>")
     ::oRM_Ventas:SetFocus(.T.)
     RETURN .F.
  ENDIF
  IF ::oCbxFormaPagoGlobal:nIndex== 0 // .AND. ::oCbxFormaPagoGlobal:Cargo=="00"
     AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO")
     ::oCbxFormaPagoGlobal:SetFocus(.T.)
     RETURN .F.
  ENDIF
  nLenArray:= Len(::oBrwNotasDeVenta:aArrayData)
  WaitOnMeter("Grabando factura <GLOBAL>..","Conectando..", nLenArray )

  oSender:lEnabled:= .F.
  lNuevaFacturaGlobal:= .F.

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

  IF lNuevaFacturaGlobal
     lNuevo:= .T.
     nFolioFactura := ReservarFolioFacturaSIA( AppData:oMySQLMain, AppData:cIDCompany )
     IF nFolioFactura <= 0
        oSQLFacturaGlobal:End()
        oSender:lEnabled := .T.
        Wait_Off()
        AvisoGrande( "No fue posible reservar el folio de la factura global." )
        RETURN .F.
     ENDIF
     ::oSQLEmpresas:Refresh()

     oSQLFacturaGlobal:AddNew()
	  oSQLFacturaGlobal:id_empresa:= AppData:cIDCompany
     IF !EMPTY(::oSQLEmpresas:serie_factura)
        IF ::oSQLEmpresas:serie_factura!=NIL
           IF ValType( nFolioFactura)=="N"
              //::oSQLHistorico:serie:= ::oSQLEmpresas:serie_factura
              oSQLFacturaGlobal:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                               StrZero(nFolioFactura,8)
           ELSE
              oSQLFacturaGlobal:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                               nFolioFactura
           ENDIF
        ENDIF
     ELSE
	     oSQLFacturaGlobal:serie:= ""
        oSQLFacturaGlobal:folio_factura:= StrZero(nFolioFactura,8)
     ENDIF
	  //::oSQLHistorico:folio_factura:= "B"+StrZero(nFolioFactura,8)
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
     oSQLFacturaGlobal:uso_cfdi        := "S01"
     oSQLFacturaGlobal:regimen_receptor:= "616"
   ELSE
     oSQLFacturaGlobal:Edit()
     nFolioFactura:= oSQLFacturaGlobal:folio_factura
   ENDIF
   cFormaPago:= ::oCbxFormaPagoGlobal:aItems[::oCbxFormaPagoGlobal:nIndex]
   cFormaPago:= SubStr( cFormaPago, 2, 2)

   cNumeroMes:= ::oCbxNumeroMes:aItems[::oCbxNumeroMes:nIndex]
   cNumeroMes:= Left( cNumeroMes,2)

   cPeriocidad:= ::oCbxPeriocidad:aItems[::oCbxPeriocidad:nIndex]
   cPeriocidad:= Left(cPeriocidad,2)

   oSQLFacturaGlobal:numero_mes:= cNumeroMes
   oSQLFacturaGlobal:periocidad:= cPeriocidad
   oSQLFacturaGlobal:numero_anio:= Year( date() )

	oSQLFacturaGlobal:fecha_factura:= ::oED_FechaFacturaGlobal:Value
	oSQLFacturaGlobal:hora_factura:= Time() // ::oNE_TimeFacturaGlobal:cTime
	oSQLFacturaGlobal:fecha_venta:= ::oED_FechaNotasVenta:Value
	oSQLFacturaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value
	oSQLFacturaGlobal:forma_pago:= ::oCbxFormaPagoGlobal:Cargo
	oSQLFacturaGlobal:cuenta_pago:= ""
	oSQLFacturaGlobal:condiciones_pago:= "CONTADO"
	oSQLFacturaGlobal:id_cliente:= ::oNE_IDClienteGlobal:Value
	oSQLFacturaGlobal:rfc_cliente:= ::oED_RfcClienteGlobal:Value
   oSQLFacturaGlobal:nom_cliente:= "PÚBLICO EN GENERAL"

	oSQLFacturaGlobal:sumatoria:= ::oNE_SubTGlobalSIA:Value
	oSQLFacturaGlobal:iva_porciento:= 0.00 // 160000
	oSQLFacturaGlobal:iva:= ::oNE_IvaGlobalSIA:Value
	oSQLFacturaGlobal:total:= ::oNE_TotalGlobalSIA:Value
	oSQLFacturaGlobal:descuentos:= ::oNE_DesctoGlobalSIA:Value

   IF ::oCbxDetalleFolios:nIndex==1
      oSQLFacturaGlobal:notas:= ::oED_Concepto:Value
   ELSE
      oSQLFacturaGlobal:notas:= ::oED_DescripcionGlobal:Value
   ENDIF
   IF !Empty(::oED_FechaNVFinal:Value)
      oSQLFacturaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value
   ENDIF
   IF !Empty(::oED_FechaNVFinal:Value)
      oSQLFacturaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value
   ENDIF
   // Si el encabezado no se graba (p. ej. "Incorrect string value" tras una
   // reconexion, 2026-12-14) no se sigue con el detalle: antes quedaban
   // renglones de facturas_detalle sin encabezado.
   IF ! oSQLFacturaGlobal:Update()
      cNombre := AllTrim( hb_ValToStr( oSQLFacturaGlobal:folio_factura ) )
      oSQLFacturaGlobal:Cancel()
      oSQLFacturaGlobal:End()
      oSender:lEnabled := .T.
      Wait_Off()
      AvisoGrande( "No se grabó la factura global" + IIF( Empty( cNombre ), "", " " + cNombre ) + "." + CRLF + CRLF + ;
                   "El servidor rechazó el encabezado (vea el mensaje anterior). No se grabó el detalle." + CRLF + CRLF + ;
                   IIF( lNuevaFacturaGlobal, "El folio reservado queda sin usar." + CRLF + CRLF, "" ) + ;
                   "Cierre el sistema, vuelva a abrirlo y grabe la factura global otra vez. " + ;
                   "Si se repite, avise a sistemas.", "Factura global" )
      RETURN .F.
   ENDIF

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
         :lDisplayErrors:= .T.
         IF !:lOpen
            Wait_Off()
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
         :lDisplayErrors:= .T.
         IF !:lOpen
            Wait_Off()
            AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
            :cLastError, "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      END WITH
   ENDIF
   nLenArray:= Len(::oBrwNotasDeVenta:aArrayData)
   IF ::oCbxDetalleFolios:nIndex==1
      ++AppData:oWaitOnMeter:nValue
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= AppData:cIDCompany
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         IF ::oSQLEmpresas:serie_factura!=NIL
           //::oSQLHistorico:serie:= ::oSQLEmpresas:serie_factura
           IF ValType( nFolioFactura ) == "N"
               ::oSQLDetalle:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                               StrZero(nFolioFactura,8)
           ELSE
               ::oSQLDetalle:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                             nFolioFactura
           ENDIF
         ENDIF
      ELSE
         ::oSQLDetalle:folio_factura:= StrZero(nFolioFactura,8)
      ENDIF
      ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
      ::oSQLDetalle:id_item:= AllTrim(::oNE_NoIdentificacion:Value)
      ::oSQLDetalle:nom_item:= AllTrim(::oED_Concepto:Value)
      ::oSQLDetalle:descripcion_item:= AllTrim(::oED_DescripcionGlobal:Value)

      ::oSQLDetalle:unidad:= ""
      ::oSQLDetalle:unidad_sat:= "ACT"
      ::oSQLDetalle:clave_sat:= "01010101"
      ::oSQLDetalle:tipo_iva:= "IVA Incluido"
      ::oSQLDetalle:cantidad:= 1
      ::oSQLDetalle:iva_porciento:= 0.160000
      ::oSQLDetalle:precio_descto:= 0.00
      ::oSQLDetalle:precio:= ::oBrwNotasDeVenta:aArrayData[nn,6]
      ::oSQLDetalle:subtotal:= ::oBrwNotasDeVenta:aArrayData[nn,6]
      ::oSQLDetalle:total:= ::oBrwNotasDeVenta:aArrayData[nn,9]
      ::oSQLDetalle:precio_iva:= ::oBrwNotasDeVenta:aArrayData[nn,6]
      ::oSQLDetalle:subtotal_coniva:= ::oBrwNotasDeVenta:aArrayData[nn,6]
      ::oSQLDetalle:iva_importe:= ::oBrwNotasDeVenta:aArrayData[nn,8]
      ::oSQLDetalle:descuento:= ::oBrwNotasDeVenta:aArrayData[nn,7]
      ::oSQLDetalle:subtotal_descuentos:= ::oBrwNotasDeVenta:aArrayData[nn,7]
      ::oSQLDetalle:Update()
   ELSE
      FOR nn:= 1 TO nLenArray
         ++AppData:oWaitOnMeter:nValue
         ::oSQLDetalle:AddNew()
         ::oSQLDetalle:id_empresa:= AppData:cIDCompany
         IF !EMPTY(::oSQLEmpresas:serie_factura)
            IF ::oSQLEmpresas:serie_factura!=NIL
              //::oSQLHistorico:serie:= ::oSQLEmpresas:serie_factura
              IF ValType(nFolioFactura)=="N"
                 ::oSQLDetalle:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                               StrZero(nFolioFactura,8)
              ELSE
                 IF ValType(nFolioFactura)=="N"
                    ::oSQLDetalle:folio_factura:= StrZero(nFolioFactura,8)
                 ELSE
                    ::oSQLDetalle:folio_factura:= nFolioFactura
                 ENDIF
              ENDIF
            ENDIF
         ELSE
           IF ValType(nFolioFactura)=="N"
              ::oSQLDetalle:folio_factura:= StrZero(nFolioFactura,8)
           ELSE
              ::oSQLDetalle:folio_factura:= nFolioFactura
           ENDIF
         ENDIF
         ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
         ::oSQLDetalle:id_item:= ::oBrwNotasDeVenta:aArrayData[nn,1]+"-"+;
                                 AllTrim(::oBrwNotasDeVenta:aArrayData[nn,3])
         ::oSQLDetalle:nom_item:= "Venta"
         ::oSQLDetalle:descripcion_item:= ""
         ::oSQLDetalle:unidad:= ""
         ::oSQLDetalle:unidad_sat:= "ACT"
         ::oSQLDetalle:clave_sat:= "01010101"
         ::oSQLDetalle:tipo_iva:= "IVA Incluido"
         ::oSQLDetalle:cantidad:= 1
         ::oSQLDetalle:iva_porciento:= 0.160000
         ::oSQLDetalle:precio_descto:= 0.00
         ::oSQLDetalle:precio:= ::oBrwNotasDeVenta:aArrayData[nn,8]
         ::oSQLDetalle:subtotal:= ::oBrwNotasDeVenta:aArrayData[nn,8]
         ::oSQLDetalle:total:= ::oBrwNotasDeVenta:aArrayData[nn,11]
         ::oSQLDetalle:precio_iva:= ::oBrwNotasDeVenta:aArrayData[nn,8]
         ::oSQLDetalle:subtotal_coniva:= ::oBrwNotasDeVenta:aArrayData[nn,8]
         ::oSQLDetalle:iva_importe:= ::oBrwNotasDeVenta:aArrayData[nn,10]
         ::oSQLDetalle:descuento:= ::oBrwNotasDeVenta:aArrayData[nn,9]
         ::oSQLDetalle:subtotal_descuentos:= ::oBrwNotasDeVenta:aArrayData[nn,9]
         ::oSQLDetalle:Update()
      NEXT nn
   ENDIF
   Wait_Off()
   ::Enable()
   ::SetFocus(.T.)
   ::oSQLDetalle:Refresh()
   ::CalculaTotalGlobal(.T.)

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
                StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )
   cDirXML:= SetGetDirXML( cMES_ANIO )

   cFileVentas:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

   ft_SaveArr( ::oBrwNotasDeVenta:aArrayData, cFileVentas, @nErrorCode )

   ::oFolderPage8:lEnabled:= .T.
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .F.
   ::oFolderPage4:lEnabled:= .F.
   ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
   ::oTabCtrl:nIndex:= 1
   ::oBrwNotasDeVenta:Zap()
   IF lNuevaFacturaGlobal
      ::oBtnEjecutar:Click()
      ::oTimerCount:Enable()
      ::oSQLHistorico:GoBottom()
   ELSE
      ::oTimerCount:Enable()
      ::oSQLHistorico:RefreshCurrent()
   ENDIF
   ::oTimerFacturaGlobal:End()
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )

RETURN Nil

//------------------------------------------------------------------------------
METHOD RM_VentasChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaSIA
  LOCAL aTotales,nn,nLenArray

  aTotales:= {0,0,0,0,0}
  ::oBrwNotasDeVenta:aArrayData:= {}
  DO CASE
     CASE nIndex==1
           Wait_On("Filtrando ventas en Efectivo..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,4]>0
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oCbxFormaPagoGlobal:nIndex:= 0
           ::oCbxFormaPagoGlobal:Cargo:= "00"
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-01"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL EN "+;
                          "EFECTIVO, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
     CASE nIndex==2
           Wait_On("Filtrando ventas con Tarjetas..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,5]>0
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oCbxFormaPagoGlobal:nIndex:= 0
           ::oCbxFormaPagoGlobal:Cargo:= "00"
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-02"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON PAGO "+;
                          "DE TARJETAS, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
     CASE nIndex==3
           Wait_On("Filtrando ventas de Transferencias..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,6]>0
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oCbxFormaPagoGlobal:nIndex:= 0
           ::oCbxFormaPagoGlobal:Cargo:= "00"
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-03"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON PAGO "+;
                          "POR TRANSFERENCIAS, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
     CASE nIndex==4
           Wait_On("Filtrando ventas de Cheques..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,7]>0
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oCbxFormaPagoGlobal:nIndex:= 0
           ::oCbxFormaPagoGlobal:Cargo:= "00"
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-04"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON PAGO "+;
                          "CON CHEQUES, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
     CASE nIndex==5
          Wait_On("Todas las ventas..", "CFDI 4.0")
           ::oCbxFormaPagoGlobal:nIndex:= 0
           ::oCbxFormaPagoGlobal:Cargo:= "00"
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-05"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON PAGOS "+;
                          "VARIOS, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
          ::oBrwNotasDeVenta:aArrayData:= ::aSales
  END CASE

  ::oNE_SubTGlobalSIA:Value:= 0
  ::oNE_IvaGlobalSIA:Value:= 0
  ::oNE_TotalGlobalSIA:Value:= 0
  ::oNE_DesctoGlobalSIA:Value:= 0
  aTotales:= {0,0,0,0,0,0,0,0}

  ::oBrwNotasDeVenta:Refresh(.T.)
  nLenArray:= Len(::oBrwNotasDeVenta:aArrayData)

  FOR nn:= 1 TO nLenArray
      aTotales[1]+= ::oBrwNotasDeVenta:aArrayData[nn,4]  // Efectivo
      aTotales[2]+= ::oBrwNotasDeVenta:aArrayData[nn,5]  // Tarjetas
      aTotales[3]+= ::oBrwNotasDeVenta:aArrayData[nn,6]  // Transferencia
      aTotales[4]+= ::oBrwNotasDeVenta:aArrayData[nn,7]  // Cheques

      aTotales[5]+= ::oBrwNotasDeVenta:aArrayData[nn,8]  // Subtotal
      aTotales[6]+= ::oBrwNotasDeVenta:aArrayData[nn,9]  // Descuentos
      aTotales[7]+= ::oBrwNotasDeVenta:aArrayData[nn,10]  // IVA
      aTotales[8]+= ::oBrwNotasDeVenta:aArrayData[nn,11]  // TOTAL


      ::oBrwNotasDeVenta:aCols[2]:cFooter := "Totales-:"
      ::oBrwNotasDeVenta:aCols[4]:cFooter := Transform( aTotales[1],"999,999.99")
      ::oBrwNotasDeVenta:aCols[5]:cFooter := Transform( aTotales[2],"999,999.99")
      ::oBrwNotasDeVenta:aCols[6]:cFooter := Transform( aTotales[3],"999,999.99")
      ::oBrwNotasDeVenta:aCols[7]:cFooter := Transform( aTotales[4],"999,999.99")

      ::oBrwNotasDeVenta:aCols[8]:cFooter := Transform( aTotales[5],"999,999.99")
      ::oBrwNotasDeVenta:aCols[9]:cFooter := Transform( aTotales[6],"999,999.99")
      ::oBrwNotasDeVenta:aCols[10]:cFooter := Transform( aTotales[7],"999,999.99")
      ::oBrwNotasDeVenta:aCols[11]:cFooter := Transform( aTotales[8],"999,999.99")

      ::oNE_SubTGlobalSIA:Value += ::oBrwNotasDeVenta:aArrayData[nn,8]
      // ::oNE_DesctoGlobalSIA:Value+= ::oBrwNotasDeVenta:aArrayData[nn,9]
      ::oNE_IvaGlobalSIA:Value  += ::oBrwNotasDeVenta:aArrayData[nn,10]
      ::oNE_TotalGlobalSIA:Value+= ::oBrwNotasDeVenta:aArrayData[nn,11]

      ::oNE_ImporteSAT:Value:= ::oNE_TotalGlobalSIA:Value // - ::oNE_DesctoGlobalSIA:Value

  NEXT nn
  Wait_Off()
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD CalculaTotalGlobal( lGrabarTotales ) CLASS TFormFacturaSIA
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, aClientes
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   nIva := 0
   IF lGrabarTotales
      IF ::oNE_TotalGlobalSIA:Value<=0
         AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA **FOMA DE PAGO DE LAS NOTAS DE VENTAS** PARA ACTUALIZAR LOS TOTALES")
         RETURN .F.
      ENDIF
   ENDIF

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
METHOD BuscarClienteEnSia() CLASS TFormFacturaSIA
  STATIC oNtxDS,oDbfClientes
  LOCAL lRet, cSQLQuery, aClientes, cPathDBF

  AppData:oDbfClientes:OrdSetFocus(3)

  IF AppData:oDbfClientes:Seek( AllTrim(::oED_RFC:Value) )
     ::oSQLClientes:AddNew()
     ::oSQLClientes:id_empresa:= AppData:cIdCompany
     ::oSQLClientes:id_cliente:= nLastClientes()
     ::oSQLClientes:nif:= AllTrim(AppData:oDbfClientes:RFC_REP)
     ::oSQLClientes:curp:= ""
     ::oSQLClientes:nombre_cliente:= hb_oemtoansi( AllTrim(AppData:oDbfClientes:NOMBRE))
     ::oSQLClientes:domicilio:= AllTrim(AppData:oDbfClientes:DOM_REP)
     ::oSQLClientes:no_interior:= ""
     ::oSQLClientes:no_exterior:= ""
     ::oSQLClientes:colonia:= hb_oemtoansi( AllTrim(AppData:oDbfClientes:COL_REP))
     ::oSQLClientes:cod_postal:= AllTrim(AppData:oDbfClientes:CP_REP)
     ::oSQLClientes:localidad:= ""
     ::oSQLClientes:municipio:= hb_oemtoansi( AllTrim(AppData:oDbfClientes:CIU_REP))
     ::oSQLClientes:estado:= hb_oemtoansi( AllTrim(AppData:oDbfClientes:EST_REP))
     ::oSQLClientes:pais:= hb_oemtoansi( AllTrim(AppData:oDbfClientes:PAIS))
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
METHOD BtnAddDRClick( oSender ) CLASS TFormFacturaSIA
   LOCAL cSQLQuery,nTotal

   cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
               "fecha_factura='" + DToS(::oED_FechaCfdiPagos:Value) + "' AND "+;
               "folio_factura='" + ::oED_RfcPagos:Value + "'"
   WITH OBJECT ::oSQLDoctosDR
        :Close()
        :cSelect:= cSQLQuery
        :lOpen := .T.
        IF !:lOpen
            RETURN NIL
        ENDIF
   END WITH
   nTotal:= 0
   ::oSQLDoctosDR:GoTop()
   DO WHILE !::oSQLDoctosDR:Eof()
      nTotal+= ::oSQLDoctosDR:subtotal_pago
      ::oSQLDoctosDR:Skip()
   ENDDO
   ::oSQLDoctosDR:GoTop()
   WITH OBJECT TFormDetallePagos():New( Self )
       :oBrwUUID:oDataSet:= ::oSQLDoctosDR
       :oNE_RFC:Value    := ::oED_RfcPagos:Value
       :oNE_NombreCliente:Value:= ::oNoEdit9:Value
       :cFolioInterno    := ::oSQLHistorico:folio_factura
       IF ::oNE_FolioFacturaPagos:Cargo== "EditRecord"
          :cFolioFacturaPadre:= ::oSQLHistorico:folio_factura
       ENDIF
       IF ::oSQLDoctosDR:RecCount() == 0
           WITH OBJECT :oSQLPagos
                 :Close()
                 :oDataSource:= AppData:oMySQLMain
                 :cSelect:= "SELECT * FROM facturas_historico WHERE '0'"
                 :lOpen := .T.
           END WITH
           :oSQLPagos:AddNew()
       ELSE
          IF ::oSQLDoctosDR:lOnAppend() .OR. ::oSQLDoctosDR:lOnEdit()
             ::oSQLDoctosDR:Cancel()
          ENDIF
          ::oSQLDoctosDR:AddNew()
       ENDIF
       :oNE_Sumatoria:Value:= nTotal
       :ShowModal()
   END WITH
   ::oSQLHistorico:Refresh()
   IF ::oSQLDoctosDR:RecCount()>0
      ::oBrwUUID_Main:oDataSet:= ::oSQLDoctosDR
      ::oBrwUUID_Main:Refresh()
      ::oBrwUUID_Main:GoTop()
      ::oSQLHistorico:GoBottom()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelDRClick( oSender ) CLASS TFormFacturaSIA
  LOCAL oSQLPagos,cSQLQuery,nTotal,nTotalSinIVA,nTotalIVA,nTotalISR

  IF ::oBrwUUID_Main:nLen>0
     ::oBrwUUID_Main:Delete()

     IF ::oSQLDetalleMain:RecCount()>0
        cSQLQuery:= "DELETE FROM facturas_detalle WHERE "+;
                    "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                    "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
        AppData:oMySQLMain:Execute( cSQLQuery )
        ::oSQLDetalleMain:Refresh()
     ENDIF
     IF ::oSQLDetalleMain:lOnAppend() .OR. ::oSQLDetalleMain:lOnEdit()
        ::oSQLDetalleMain:Cancel()
     ENDIF
     nTotal:= 0
     nTotalSinIVA:= 0
     nTotalIVA:= 0
     nTotalISR:= 0

     cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
                 "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                 "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
     oSQLPagos:= AppData:oMySQLMain:Query(cSQLQuery)
     oSQLPagos:nCursorLocation:= adUseClient
     oSQLPagos:nCursorType:= adOpenDynamic
     oSQLPagos:nLockType:= adLockOptimistic
     oSQLPagos:Open()
     DO WHILE !oSQLPagos:EoF()
        nTotal       += ::oSQLDetalleMain:precio
        nTotalSinIVA += ::oSQLDetalleMain:precio_iva
        nTotalIVA    += ::oSQLDetalleMain:iva_retenido
        nTotalISR    += ::oSQLDetalleMain:isr_retenido
        oSQLPagos:Skip()
     ENDDO
     oSQLPagos:= NIL
     IF ::oSQLDetalleMain:AddNew()
        ::oSQLDetalleMain:id_empresa:= AppData:cIDCompany
        ::oSQLDetalleMain:folio_factura:= ::oSQLPagos:folio_factura
        ::oSQLDetalleMain:fecha_factura:= ::oSQLPagos:fecha_factura

        ::oSQLDetalleMain:id_item:= "ACT01"
        ::oSQLDetalleMain:nom_item:= "Pago"
        ::oSQLDetalleMain:unidad:= "act"
        ::oSQLDetalleMain:tipo_iva:= "IVA incluido"
        ::oSQLDetalleMain:cantidad:= 1
        ::oSQLDetalleMain:unidad_sat:= "ACT"
        ::oSQLDetalleMain:clave_sat:= "84111506"

        ::oSQLDetalleMain:precio:= nTotal
        ::oSQLDetalleMain:precio_iva:= nTotalSinIVA
        ::oSQLDetalleMain:precio_descto:= 0
        ::oSQLDetalleMain:descto1:= 0
        ::oSQLDetalleMain:descuento:= 0
        ::oSQLDetalleMain:subtotal_descuentos:= 0
        ::oSQLDetalleMain:subtotal:= nTotal
        ::oSQLDetalleMain:subtotal_coniva:= nTotalSinIVA
        ::oSQLDetalleMain:iva_porciento:= 16
        ::oSQLDetalleMain:iva_importe:= nTotalIVA
        ::oSQLDetalleMain:iva_retenido:= nTotalIVA
        ::oSQLDetalleMain:isr_retenido:= nTotalISR
        ::oSQLDetalleMain:total:= nTotal
        IF nTotalISR > 0
           ::oSQLDetalleMain:retener_isr:= 1.25
           ::oSQLDetalleMain:isr_retenido:= nTotalISR
        ELSE
           ::oSQLDetalleMain:retener_isr:= 0
           ::oSQLDetalleMain:isr_retenido:= 0
        ENDIF
        ::oSQLDetalleMain:Update()
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD OpenFolders( oSender ) CLASS TFormFacturaSIA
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
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturaSIA

   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
      :lClienteSIA:= .F.
      :lVieneDeSIA:= .T.
      :ShowModal()
      IF :nModalResult == mrOK
         IF :cID_Cliente==NIL .OR. Empty(:cID_Cliente)
            AvisoGrande("ES NECESARIO QUE SELECCIONE UN CLIENTE...","Oregano-CFDI")
            RETURN .F.
         ENDIF
         oSender:Value := :cRFC_Cliente
         ::cID_Cliente := :cID_Cliente
         ::oNE_ClaveCliente:Value:= :cID_Cliente
         IF Empty(AllTrim(::oNE_RazonSocial:Value))
            ::oNE_RazonSocial:Value:= :cNOM_Cliente
         ENDIF
      ENDIF
      :End()
      :oParent:End()
   END WITH
   ::SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
  LOCAL cSQLQuery,aClientes,cRFC,cChar,nLenRFC,nMes,nDia,nn,cHTML,hBloqueado

  aClientes:= {}

  IF oNextCtl == ::oBtnCheckBox .OR. ;
     oNextCtl == ::oGB_Cancelar
     RETURN .T.
  ENDIF
  IF ::oSQLEmpresas:nif=="MOEL950228RS9"
      ::oED_Vendedor:lEnabled:= .T.
  ELSE
      ::oED_Vendedor:lEnabled:= .F.
  ENDIF
  IF ( oNextCtl == ::oED_FormaDePago  ) .OR. ;
     ( oNextCtl == ::oGB_Aceptar    ) .OR. ;
     ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
     ( oNextCtl == ::oED_FechaVenta ) .OR. ;
     ( oNextCtl == ::oED_FolioVenta ) .OR. ;
     ( oNextCtl == ::oED_TotalVentaOG ) .OR. ;
     ( oNextCtl == ::oNE_RazonSocial  ) .OR. ;
     ( oNextCtl == ::oFolderPage8 ) .OR. ;
     ( oNextCtl == ::oCbxCajas )

     IF Empty(AllTrim( oSender:value ))
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
     ENDIF
     ::oNE_ClaveCliente:Value:= ""
     ::oLBE_NombreCliente:cText:= ""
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
                :lClienteSIA:= .F.
                :lVieneDeSIA:= .F.
                :ShowModal()
                IF :nModalResult == mrOK
                   IF :cID_Cliente==NIL .OR. Empty(:cID_Cliente)
                      AvisoGrande("ES NECESARIO QUE SELECCIONE UN CLIENTE...","Oregano-CFDI")
                      RETURN .F.
                   ENDIF
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveCliente:Value :=  :cID_Cliente
                ENDIF
               :End()
               :oParent:End()
           END WITH
           oSender:SetFocus()
           ::lRfcOk:= .F.
           RETURN .F.
     ENDCASE
     cSQLQuery:= "SELECT nif,nombre_cliente,bloqueado FROM cat_clientes WHERE nif='" + AllTrim(oSender:value) + "'"
     hBloqueado:= AppData:oMySQLMain:QueryArray(cSQLQuery)
     IF hBloqueado!=NIL
        IF Len(hBloqueado[1])==3
           IF hBloqueado[1,3]!=NIL
              IF hBloqueado[1,3]=="SI"
                 MsgBoxOG( "Clientes", ; // cTexto
                           "EL cliente RFC: "+hBloqueado[1,1] + " Nombre: "+ hBloqueado[1,2]+CRLF+;
                           "seleccionado se encuentra BLOQUEADO!","Cliente Bloqueado!",,,.F.)
                 RETURN .F.
              ENDIF
           ENDIF
        ENDIF
     ENDIF
     cSQLQuery:= "SELECT * FROM cat_clientes " + ;
                 "WHERE nif='" + AllTrim(oSender:value) + "'"
     WITH OBJECT ::oSQLClientes
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= cSQLQuery
        :Close()
        :lOpen := .T.
     END WITH
     IF ::oSQLClientes:id_vendedor != NIL
        IF !Empty(::oSQLClientes:id_vendedor)
           ::oED_Vendedor:Value:= ::oSQLClientes:id_vendedor
           ::oED_Vendedor:Cargo:= ::oSQLClientes:id_vendedor
           ::oED_Vendedor:lEnabled:= .T.
           IF ::oED_Vendedor:Value=="NO"
              ::oED_Vendedor:Value:= ""
           ENDIF
           IF !Empty(::oSQLClientes:id_vendedor)
               cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados WHERE "+;
                           "id_empleado='"+AllTrim(::oSQLClientes:id_vendedor)+"'"
               ::oNE_Vendedor:Value:= AppData:oMySQLMain:QueryValue(cSQLQuery)
           ENDIF
        ENDIF
     ENDIF
     IF ::oSQLClientes:plazo_credito>0
        ::oED_DiasCredito:Value:= ::oSQLClientes:plazo_credito
     ENDIF
     IF ::oSQLClientes:RecCount()==0
        IF oSender:value=="XAXX010101000"
           AvisoGrande("ES NECESARIO QUE AGREGUE EL RFC GENERICO EN EL CATALOGO DE CLIENTES!","Oregano-CFDI")
           RETURN .F.
        ENDIF
        WITH OBJECT TFormHelpClientes():New(Self)
             IF !Empty( AllTrim(::oED_RFC:Value) )
                :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
             ENDIF
             :oFolderClientes:nIndex:= 2
             :oFolderPage1:Hide()
             :lClienteSIA:= .F.
             :lVieneDeSIA:= .F.
             :ShowModal()
             IF :nModalResult == mrOK
                IF :cID_Cliente==NIL .OR. Empty(:cID_Cliente)
                   AvisoGrande("ES NECESARIO QUE SELECCIONE UN CLIENTE...","Oregano-CFDI")
                   RETURN .F.
                ENDIF
                oSender:Value:= :cRFC_Cliente
                ::cID_Cliente := :cID_Cliente
                ::oNE_ClaveCliente:Value:= :cID_Cliente
                ::oED_UsoCFDI:Value:= :cID_UsoCFDI
                ::oED_Regimen:Value:= :cID_Regimen
                ::oED_UsoCFDI:Refresh()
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
                IF ::oSQLClientes:RecCount()>0
                   ::oNE_RazonSocial:Value:= ::oSQLClientes:nombre_cliente
                   ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                   ::oLBE_NombreCliente:cText:= cHTML
                   ::oED_UsoCFDI:Value:= ""
                   ::oED_Regimen:value:= ""
                   ::oED_UsoCFDI:Value:= ::oSQLClientes:uso_cfdi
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
                   ::oED_UsoCFDI:Value:= "S01"
                   ::oED_Regimen:value:= "616"
                   ::oNE_RazonSocial:lEnabled:= .T.
                   ::oNE_RazonSocial:nClrPane:= clWindow
                   ::oNE_RazonSocial:nClrText:= 0xC40000
                   ::oNE_RazonSocial:Value:= "PÚBLICO EN GENERAL"
                   ::oNE_RazonSocial:SetFocus(.T.)
                   ::oED_UsoCFDI:lEnabled:= .F.
                   ::oED_Regimen:lEnabled:= .F.
                ENDIF
                RETURN .T.
             ENDIF
            :End()
            :oParent:End()
          END WITH
     ELSE
        IF ::oSQLClientes:RecCount()==1
           oSender:SetFocus()
           oSender:lFocused:= .F.
           oSender:Refresh()
           ::lRfcOk:= .T.
           ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
           ::oED_Regimen:value:= ""
           ::oNE_RazonSocial:Value:= ::oSQLClientes:nombre_cliente
           ::oLBE_NombreCliente:cText:= cHTML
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
           IF ::oED_TipoDeImpuesto:value=="001"
              ::oNE_TipoDeImpuesto:Value:= "ISR"
           ELSEIF ::oED_TipoDeImpuesto:value=="002"
              ::oNE_TipoDeImpuesto:Value:= "IVA"
           ELSEIF ::oED_TipoDeImpuesto:value=="003"
              ::oNE_TipoDeImpuesto:Value:= "IEPS"
           ENDIF
           IF oSender:value=="XAXX010101000"
              ::oED_UsoCFDI:Value:= "S01"
              ::oED_Regimen:value:= "616"
              ::oNE_RazonSocial:lEnabled:= .T.
              ::oNE_RazonSocial:nClrPane:= clWindow
              ::oNE_RazonSocial:nClrText:= 0xC40000
              ::oNE_RazonSocial:Value:= "PÚBLICO EN GENERAL"
              ::oNE_RazonSocial:SetFocus(.T.)
              ::oED_UsoCFDI:lEnabled:= .F.
              ::oED_Regimen:lEnabled:= .F.
           ENDIF
           RETURN .T.
        ELSE
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RFC:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                ENDIF
                :oFolderClientes:nIndex:= 2
                :oFolderPage1:Hide()
                :lClienteSIA:= .F.
                :lVieneDeSIA:= .F.
                :oBtnBuscar:Click()
                :ShowModal()
                IF :nModalResult == mrOK
                   IF :cID_Cliente==NIL .OR. Empty(:cID_Cliente)
                      AvisoGrande("ES NECESARIO QUE SELECCIONE UN CLIENTE...","Oregano-CFDI")
                      RETURN .F.
                   ENDIF
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                   ::oNE_RazonSocial:Value:= ::oSQLClientes:nombre_cliente
                   ::oLBE_NombreCliente:cText:= cHTML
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
                   IF ::oSQLClientes:RecCount()>0
                      ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                      IF Empty(AllTrim(::oNE_RazonSocial:Value))
                         ::oNE_RazonSocial:Value:= ::oSQLClientes:nombre_cliente
                      ENDIF
                      ::oLBE_NombreCliente:cText:= cHTML
                      ::oED_Regimen:value:= ""
                      IF oSender:value=="XAXX010101000"
                         ::oED_UsoCFDI:Value:= "S01"
                         ::oED_Regimen:value:= "616"
                      ELSE
                         ::oED_UsoCFDI:Value:= ""
                      ENDIF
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
                      ::oNE_RazonSocial:lEnabled:= .T.
                      ::oNE_RazonSocial:nClrPane:= clWindow
                      ::oNE_RazonSocial:nClrText:= 0xC40000
                      ::oNE_RazonSocial:Value:= "PÚBLICO EN GENERAL"
                      ::oNE_RazonSocial:SetFocus(.T.)
                      ::oED_UsoCFDI:lEnabled:= .F.
                      ::oED_Regimen:lEnabled:= .F.
                   ENDIF
                   RETURN .T.
                ENDIF
               :End()
               :oParent:End()
            END WITH
            ::lRfcOk:= .F.
            RETURN .F.
        ENDIF
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
      ENDIF
  ENDIF
  IF oSender:value=="XAXX010101000"
    ::oED_UsoCFDI:lEnabled:= .F.
    ::oED_Regimen:lEnabled:= .F.
    // Publico en general: no lleva vendedor ni dias de credito (no es cartera
    // de un vendedor ni venta a credito). Pasa directo a periodicidad/mes/ano.
    ::oED_Vendedor:Value:= ""
    ::oED_Vendedor:Cargo:= ""
    ::oNE_Vendedor:Value:= ""
    ::oED_Vendedor:lEnabled:= .F.
    ::oED_DiasCredito:Value:= 0
    ::oED_DiasCredito:lEnabled:= .F.
    ::oNE_FechaPago:Value:= Date()
    ::oED_YearGenerico:lEnabled:= .T.
    ::oCbxPeriocidadGenerico:lEnabled:= .T.
    ::oCbxMesGenerico:lEnabled:= .T.
    ::oED_YearGenerico:Redraw()
    ::oCbxPeriocidadGenerico:Redraw()
    ::oCbxMesGenerico:Redraw()
    ::oED_YearGenerico:SetFocus(.T.)
    RETURN .T.
  ENDIF
  ::oED_DiasCredito:lEnabled:= .T.
  ::SetFocus(.T.)

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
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
  IF oSQLUsoCFDI:reccount()==0
     AvisoGrande("No existe el USO de CFDI en el catálogo del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_UsoCFDI:Value:= oSQLUsoCFDI:nombre_usocfdi

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormFacturaSIA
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
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEjecutarClick( oSender ) CLASS TFormFacturaSIA

   Application:lBusy:= .T.
   // El historico queda con las fechas de la barra: TimerCountTimer puede
   // compararlo con su conteo.
   ::lHistoricoPorFechas:= .T.
   WITH OBJECT ::oSQLHistorico
        :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior (todo el rango)
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico master " + ;
                   "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente "+;
                   "WHERE "+;
                   "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                   "master.fecha_factura>='" + DToS(::oED_FechaUnoFiltro:Value) + "' AND " + ;
                   "master.fecha_factura<='" + DToS(::oED_FechaDosFiltro:Value) + "' "+;
                   "AND COALESCE(master.estatus,'')<>'D' "+;
                   SIA_FiltroVendedor( "master" ) + ;
                   "ORDER BY master.fecha_factura,master.folio_factura"
        :lOpen := .T.
        IF !:lOpen
           AvisoGrande( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
              :cLastError, ;
              "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
   END WITH
   // oSQLDetalle, oSQLDetalleMain y oSQLItems son datasets vacios (WHERE 0): solo se
   // reabren si no estan abiertos, si otro metodo les cambio la consulta o si tienen
   // renglones. Cada apertura son 2 consultas (SHOW COLUMNS + SELECT). Como Rozep.
   WITH OBJECT ::oSQLDetalle
     IF !( :lOpen .AND. :cSelect == "SELECT * FROM facturas_detalle WHERE 0 ORDER BY folio_factura" .AND. :RecCount() == 0 )
        :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY folio_factura"
        :lOpen := .T.
        IF !:lOpen
           IF oSender:cargo==NIL
              Wait_Off()
           ENDIF
           AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
           :cLastError, "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
     ENDIF
   END WITH
   WITH OBJECT ::oSQLDetalleMain
     IF !( :lOpen .AND. :cSelect == "SELECT * FROM facturas_detalle WHERE '0'" .AND. :RecCount() == 0 )
      :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE '0'"
      :lOpen := .T.
      IF !:lOpen
         :Close()
      ENDIF
     ENDIF
   END WITH
   WITH OBJECT ::oSQLItems
     IF !( :lOpen .AND. :cSelect == "SELECT * FROM cat_articulos WHERE '0'" .AND. :RecCount() == 0 )
       :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior
       :oDataSource := AppData:oMySQLMain
       :cSelect:= "SELECT * FROM cat_articulos WHERE '0'"
       :lOpen := .T.
       IF !:lOpen
           IF oSender:cargo==NIL
              Wait_Off()
              ::SetFocus(.T.)
           ENDIF
          AvisoGrande( "ERROR: No es posible abrir el catalogo de Items", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
     ENDIF
   END WITH
   Application:lBusy:= .F.
   // El filtro por fechas llena "Ultimas facturas": si se estaba en otra
   // pestana (p. ej. Facturas filtradas), se regresa a ella (2026-12-14).
   // Localizando una factura en segundo plano (IrAFactura desde Facturas
   // filtradas o Cobranza PPD): no se cambia de pestana ni de foco.
   IF ::oTF_Browses:nIndex == 2 .AND. ! ::lLocalizando   // no desde Cobranza PPD (FacturaEnHistorico)
      ::oTF_Browses:nIndex := 1
      ::TF_BrowsesChange( ::oTF_Browses, 1, 2 )
   ENDIF
   ::oBtnEjecutar:Cargo:= NIL
   ::oBrwDetalleMain:oFooter:oFont:= TFont():Create( "Consolas",10, 1, 580 )
   ::oBrwFacturasMod:GoBottom()
   IF ! ::lLocalizando
      ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )
      ::oBrwFacturasMod:SetFocus(.T.)
   ENDIF
   ::oBevel1:Enable()
   ::oToolBar:Enable()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormFacturaSIA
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
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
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
     AvisoGrande("No existe el REGIMEN en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_RegimenReceptor:Value:= cRegimen

RETURN Nil

//------------------------------------------------------------------------------
METHOD ModImprimir( oSender ) CLASS TFormFacturaSIA
   LOCAL cFileXML,cDirPDF,cMES_ANIO,cFilePDF

   // Pestana 3 (cobranza): imprimir la factura seleccionada ahi.
   IF ::oTF_Browses:nIndex==3 .AND. ! ::FacturaEnHistorico()
      RETURN Nil
   ENDIF

   IF ::oSQLHistorico:RecCount() > 0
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
METHOD PrinterCFDI_Carta( oSender, oNextCtl ) CLASS TFormFacturaSIA
  LOCAL hPes
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,cFormaPago
  LOCAL cTotalLetras,cCadenaQR,cMes_Anio,cXML,nPos1,nPos2,cNoCertificado,cFilePDF
  LOCAL cLugarExpedicion,cDomiCliente,oSQLClientes,cNombreSuc,cRazonSuc,cFechaTimbrado
  LOCAL cFechaEmision,cDirPDF,cDirXML,cFileQR,cFileXML,nError,cRegimenReceptor,cTipoComprobante

  hPes:= ::CamposPesados()   // columnas pesadas por folio (no vienen en el browse)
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

  cFilePDF:= cDirPDF + "\" + AllTrim(::oSQLEmpresas:nif) + SIA_Txt( ::oSQLHistorico:folio_factura ) + ".PDF"
  cFileQR := cDirXML + "\" + AllTrim(::oSQLEmpresas:nif) + SIA_Txt( ::oSQLHistorico:folio_factura ) + ".BMP"

  IF ::oSQLHistorico:uuid!=NIL
     IF !Empty(::oSQLHistorico:uuid)
        cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
                    "?id=" + SIA_Txt( ::oSQLHistorico:uuid ) + ;
                    "&re=" + AllTrim(oSQLEmpresas:nif)         + ;
                    "&rr=" + SIA_Txt( ::oSQLHistorico:rfc_cliente )  + ;
                    "&tt=" + AllTrim( Str(::oSQLHistorico:total) ) + ;
                    "&fe=" + Right(AllTrim(hPes["sello_timbre"]),8)
        SaveCode(cCadenaQR,cFileQR)
     ENDIF
  ENDIF

  cLugarExpedicion:= AllTrim(oSQLEmpresas:COLONIA)+", "+;
                     AllTrim(oSQLEmpresas:MUNICIPIO)+" " + AllTrim(oSQLEmpresas:ESTADO)
  cNoCertificado:= ""
  IF hPes["xml_pac"]!=NIL
     cXML:= hPes["xml_pac"]
     nPos1:= At( "NoCertificado=", cXML )
     nPos1:= nPos1+15
     nPos2:= At( "Sello=",cXML )
     nPos2:= nPos2 - 2
     cNoCertificado:= SubStr(cXML,nPos1,nPos2-nPos1 )
  ENDIF
  cFechaTimbrado:= ""
  IF hPes["cadena_timbre"]!=NIL
     cXML:= hPes["cadena_timbre"]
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
     IF !Empty( SIA_Txt( ::oSQLHistorico:ID_CLIENTE ) )
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE " + ;
                     "nif='" + SIA_Txt( ::oSQLHistorico:RFC_CLIENTE ) + "' AND "+;
                     "id_cliente='" + SIA_Txt( ::oSQLHistorico:ID_CLIENTE ) + "'"
     ELSE
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                     "nif='" + SIA_Txt( ::oSQLHistorico:RFC_CLIENTE ) + "'"
     ENDIF
  ELSE
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                 "nif='" + SIA_Txt( ::oSQLHistorico:RFC_CLIENTE ) + "'"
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

  IF ::oSQLHistorico:uso_cfdi!= NIL .AND. !Empty(::oSQLHistorico:uso_cfdi)
     cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
                 "id_usocfdi='" + ::oSQLHistorico:uso_cfdi + "'"
     oSQLUsoCFDI:= AppData:oMySQLMain:Query( cSQLQuery )
     oSQLUsoCFDI:nCursorLocation:= adUseClient
     oSQLUsoCFDI:nCursorType:= adOpenDynamic
     oSQLUsoCFDI:nLockType:= adLockOptimistic
     oSQLUsoCFDI:OPen()
     IF oSQLUsoCFDI:RecCount() > 0
        cUsoCFDI:= oSQLUsoCFDI:id_usocfdi+" "+oSQLUsoCFDI:nombre_usocfdi
     ENDIF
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
     IF oSQLMetodo:RecCount() > 0
        cMetodoPago:= oSQLMetodo:id_formaspago+" "+oSQLMetodo:nombre_pago
     ENDIF
  ENDIF
  IF cMetodoPago=NIL
     cMetodoPago:= ""
  ENDIF

  cSQLQuery:= "SELECT id_regimen,nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='" + ::oSQLHistorico:regimen_receptor + "'"

  oSQLRegimen:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLRegimen:nCursorLocation:= adUseClient
  oSQLRegimen:nCursorType:= adOpenDynamic
  oSQLRegimen:nLockType:= adLockOptimistic
  oSQLRegimen:OPen()

  cRegimenReceptor:= oSQLRegimen:id_regimen+" "+oSQLRegimen:nombre_regimen
  IF cRegimenReceptor=NIL
     cRegimenReceptor:= ""
  ENDIF


  cTotalLetras:= Num2Letras( ::oSQLHistorico:total)
  cFormaPago:= ""
  IF ::oSQLHistorico:metodo_pago!=NIL
     IF Left(::oSQLHistorico:metodo_pago,3)=="PUE"
        cFormaPago:="PUE Pago en una sola exhibición"
     ELSEIF Left(::oSQLHistorico:metodo_pago,3)=="PIP"
        cFormaPago:="PIP Pago inicial y parcialidades"
     ELSEIF Left(::oSQLHistorico:metodo_pago,3)=="PPD"
        cFormaPago:="PPD Pago en parcialidades o diferido"
     ENDIF
  ENDIF
  DO CASE
     CASE ::oSQLHistorico:tipo_comprobante == "I"; cTipoComprobante := "I- Ingreso"
     CASE ::oSQLHistorico:tipo_comprobante == "E"; cTipoComprobante := "E- Egreso"
     CASE ::oSQLHistorico:tipo_comprobante == "T"; cTipoComprobante := "T- Traslado"
     CASE ::oSQLHistorico:tipo_comprobante == "N"; cTipoComprobante := "N- Nómina"
     CASE ::oSQLHistorico:tipo_comprobante == "P"; cTipoComprobante := "P- Pago"
  ENDCASE

  cFechaEmision:= DToS(::oSQLHistorico:fecha_factura)+"  "+::oSQLHistorico:hora_factura
  hImgLogo:= Application:cDirectory + 'Bitmaps\logo.jpg'

  oFR := frReportManager():New()

  SetXailerDS( oFR, "empresas", oSQLEmpresas )
  SetXailerDS( oFR, "facturas", ::oSQLHistorico )
  SetXailerDS( oFR, "detalle", ::oSQLDetalleMain )

  oFR:SetTitle( "CFDI Carta" )

  oFR:LoadFromFile( "Reportes\CFDI.fr3" )
  /*
  IF ::oSQLHistorico:isr_retenido > 0
     oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-refaccionarias-isr.fr3" )
  ELSE
     oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-refaccionarias.fr3" )
  ENDIF
  */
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

  oFR:AddVariable( "CARTA", "cTipoComprobante", ("'"+cTipoComprobante+"'") )
  oFR:AddVariable( "CARTA", "cNombreSuc",       ("'"+cNombreSuc+"'") )
  oFR:AddVariable( "CARTA", "cRazonSuc",        ("'"+cRazonSuc+"'") )
  oFR:AddVariable( "CARTA", "cRegimenFiscal",   ("'"+cRegimenFiscal+"'") )
  oFR:AddVariable( "CARTA", "cRegimenRecceptor",("'"+cRegimenReceptor+"'") )
  oFR:AddVariable( "CARTA", "cUsoCfdi",         ("'"+cUsoCFDI+"'") )
  oFR:AddVariable( "CARTA", "cFechaTimbrado",   ("'"+cFechaTimbrado+"'") )
  oFR:AddVariable( "CARTA", "cMetodoDePago",    ("'"+cMetodoPago+"'") )
  oFR:AddVariable( "CARTA", "cFormaDePago",     ("'"+cFormaPago+"'") )
  oFR:AddVariable( "CARTA", "cTotal",           ("'"+cTotalLetras+"'") )
  oFR:AddVariable( "CARTA", "hImgLogo",         ("'"+hImgLogo+"'") )
  oFR:AddVariable( "CARTA", "hQRCode",          ("'"+cFileQR+"'") )
  oFR:AddVariable( "CARTA", "cNoCertificado",   ("'"+cNoCertificado+"'") )
  oFR:AddVariable( "CARTA", "cLugarExpedicion", ("'"+cLugarExpedicion+"'") )
  oFR:AddVariable( "CARTA", "cFechaDeEmision",  ("'"+cFechaEmision+"'") )

  oFR:PreviewOptions:SetAllowEdit(.F.)
  oFR:printOptions:SetShowDialog(.f.)

  oFR:SetProperty("PDFExport", "ShowDialog", .F.)
  oFR:SetProperty("PDFExport", "Compressed", .T.)
  oFR:SetProperty("PDFExport", "EmbeddedFonts", .T.)
  oFR:SetProperty("PDFExport", "OpenAfterExport", .T.)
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
  oFR:PreviewOptions:SetButtons(FR_PB_PRINT + FR_PB_EXPORT + FR_PB_ZOOM + FR_PB_FIND + FR_PB_OUTLINE + FR_PB_PAGESETUP + FR_PB_TOOLS + FR_PB_EDIT +FR_PB_NAVIGATOR + 2048)
  oFR:PreviewOptions:SetZoomMode(1.70)
  Wait_Off()
  oFR:DesignReport()
  // oFR:ShowReport()

  // oFR:DoExport("PDFExport")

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
   cTipoComprobante:= ""

  oFR:AddVariable( "CARTA", "cTipoComprobante",     (cTipoComprobante) )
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
  oFR:AddVariable( "CARTA", "cFechaDeEmision",("'"+cFechaEmision+"'") )

  oFR:ClearDataSets()
  oFR:DestroyFr()

  RETURN NIL

//------------------------------------------------------------------------------
METHOD PrinterCFDI_Rollo( oSender, oNextCtl ) CLASS TFormFacturaSIA
  LOCAL hPes
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio,cRegimenReceptor
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,oSQLClientes
  LOCAL cTotalLetras,cDirXML,cFileQR,cCadenaQR,cMES_ANIO,cXML,nPos1,nPos2,cNoCertificado
  LOCAL cLugarExpedicion,cFormasPago,cDomiCliente,cNombreSuc,cRazonSuc,cFechaTimbrado,cRegimen

  hPes:= ::CamposPesados()   // columnas pesadas por folio (no vienen en el browse)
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
            SIA_Txt( ::oSQLHistorico:folio_factura ) + ".BMP"
  cCadenaQR:= ""
  IF ::oSQLHistorico:uuid!=NIL .AND. !Empty( ::oSQLHistorico:uuid )
     cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
                 "?id=" + SIA_Txt( ::oSQLHistorico:uuid ) + ;
                 "&re=" + AllTrim(oSQLEmpresas:nif)         + ;
                 "&rr=" + SIA_Txt( ::oSQLHistorico:rfc_cliente )  + ;
                 "&tt=" + AllTrim( Str(::oSQLHistorico:total) ) + ;
                 "&fe=" + Right(AllTrim(hPes["sello_timbre"]),8)
     SaveCode(cCadenaQR,cFileQR)
  ENDIF

  cLugarExpedicion:= AllTrim(oSQLEmpresas:COLONIA)+", "+;
                     AllTrim(oSQLEmpresas:MUNICIPIO)+" " + AllTrim(oSQLEmpresas:ESTADO)
  cNoCertificado:= ""
  cFechaTimbrado:= ""
  IF hPes["xml_pac"]!=NIL .and. !Empty(hPes["xml_pac"])
     cXML:= hPes["xml_pac"]
     nPos1:= At( "NoCertificado=", cXML )
     nPos1:= nPos1+15
     nPos2:= At( "Sello=",cXML )
     nPos2:= nPos2 - 2
     cNoCertificado:= SubStr(cXML,nPos1,nPos2-nPos1 )
     IF cNoCertificado==NIL
        cNoCertificado:= ""
     ENDIF
     cXML:= hPes["cadena_timbre"]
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
     IF !Empty( SIA_Txt( ::oSQLHistorico:ID_CLIENTE ) )
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE " + ;
                     "nif='" + SIA_Txt( ::oSQLHistorico:RFC_CLIENTE ) + "' AND "+;
                     "id_cliente='" + SIA_Txt( ::oSQLHistorico:ID_CLIENTE ) + "'"
     ELSE
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                     "nif='" + SIA_Txt( ::oSQLHistorico:RFC_CLIENTE ) + "'"
     ENDIF
  ELSE
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                 "nif='" + SIA_Txt( ::oSQLHistorico:RFC_CLIENTE ) + "'"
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
              "id_formaspago='" + SIA_Txt( ::oSQLHistorico:forma_pago ) + "'"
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
METHOD BtnDoctosClick( oSender ) CLASS TFormFacturaSIA

   LOCAL cSQLQuery
   LOCAL oSQLPagos
   LOCAL oSQLDoctosR
   LOCAL cIdItemNC     := ""
   LOCAL cNombreItemNC := ""
   LOCAL nTotalNC      := 0
   LOCAL lNotaCredito  := .F.
   LOCAL lAceptar      := .F.
   LOCAL lSoloConsulta := .F.
   LOCAL nField
   LOCAL nLenFields
   LOCAL nPosField
   LOCAL cNameField
   LOCAL lManual      := .F.
   LOCAL lConConcepto := .F.
   LOCAL lImportada   := .F.
   LOCAL cHechoNC     := ""
   LOCAL cAvisoNC     := ""
   LOCAL aConceptos   := {}
   LOCAL nPrevias     := 0
   LOCAL lImportePago := .F.

   HB_SYMBOL_UNUSED( oSender )

   // Desde la lista: la factura seleccionada en la pestana activa. Antes tomaba
   // siempre la de Ultimas facturas aunque se estuviera en Facturas filtradas
   // (MOEL 25-dic-2026: B00046740 seleccionada, abrio los de B00048114).
   // En captura (pestana 2) se queda con el registro de la captura.
   IF ! ::oFolderPage2:lEnabled .AND. ! ::FacturaEnHistorico()
      RETURN NIL
   ENDIF

   IF ::oSQLHistorico:RecCount() == 0
      RETURN NIL
   ENDIF

   lNotaCredito  := SIA_Txt( ::oSQLHistorico:tipo_comprobante ) == "E"
   // CFDI timbrado (factura, NC o REP): sus relaciones ya van en el XML; solo consulta.
   lSoloConsulta := ! Empty( SIA_Txt( ::oSQLHistorico:uuid ) )

   // Evitar conservar datos de una edición anterior.
   AppData:oMemDSPagos := NIL

   // ----------------------------------------------------------------
   // Cargar documentos relacionados existentes.
   // ----------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM det_complemento_pagos " + ;
      "WHERE id_empresa=? AND folio_factura=?", ;
      ::oSQLHistorico:id_empresa, ;
      ::oSQLHistorico:folio_factura )

   // Abierta explicitamente (como en CapturarNotaCredito): sin abrir, GetStructFrom
   // no copia columnas y la ventana queda de solo lectura (AddNew no permitido).
   // Sin ORDER BY id_unique: esa columna no existe en todas las bases.
   oSQLPagos := AppData:oMySQLMain:Query( cSQLQuery )
   oSQLPagos:nCursorLocation := adUseClient
   oSQLPagos:nCursorType     := adOpenDynamic
   oSQLPagos:nLockType       := adLockOptimistic
   oSQLPagos:Open()

   IF ! oSQLPagos:lOpen
      AvisoGrande( "NO FUE POSIBLE LEER LOS DOCUMENTOS RELACIONADOS." + CRLF + ;
               hb_ValToStr( oSQLPagos:cLastError ), "Documentos relacionados" )
      RETURN NIL
   ENDIF

   // ----------------------------------------------------------------
   // Si es Nota de Crédito recuperar concepto existente.
   // ----------------------------------------------------------------
   IF lNotaCredito

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT id_item FROM facturas_detalle " + ;
         "WHERE id_empresa=? AND fecha_factura=? AND folio_factura=? " + ;
         "ORDER BY id_fila LIMIT 1", ;
         ::oSQLHistorico:id_empresa, ;
         ::oSQLHistorico:fecha_factura, ;
         ::oSQLHistorico:folio_factura )

      cIdItemNC := AppData:oMySQLMain:QueryValue( cSQLQuery )

      IF ValType( cIdItemNC ) != "C"
         cIdItemNC := ""
      ELSE
         cIdItemNC := AllTrim( cIdItemNC )
      ENDIF

      IF ::oSQLDetalle:RecCount() > 0
         ::oSQLDetalle:GoTop()
         cNombreItemNC := SIA_Txt( ::oSQLDetalle:nom_item )
      ENDIF

   ENDIF

   // ----------------------------------------------------------------
   // NC capturada a mano (sus conceptos se agregaron en la captura y la
   // ventana solo relacionaba, como antes): tiene partidas y ningun
   // renglon con importe. Se abre en modo "solo relacionar" y no se tocan
   // sus partidas. Las demas NC: concepto e importe por renglon.
   // ----------------------------------------------------------------
   IF lNotaCredito .AND. ::oSQLDetalle:RecCount() > 0
      lManual := .T.
      IF oSQLPagos:RecCount() > 0
         oSQLPagos:GoTop()
         DO WHILE ! oSQLPagos:Eof()
            IF HB_ISNUMERIC( oSQLPagos:importe_aplicado_cxc ) .AND. oSQLPagos:importe_aplicado_cxc > 0
               lManual := .F.
               EXIT
            ENDIF
            oSQLPagos:Skip()
         ENDDO
         oSQLPagos:GoTop()
      ENDIF
   ENDIF
   lConConcepto := lNotaCredito .AND. ! lManual

   // ----------------------------------------------------------------
   // Abrir formulario de Documentos Relacionados.
   // ----------------------------------------------------------------
   WITH OBJECT TFormDetalleDR():New( Self )

      // Identidad del documento propietario: la Nota de Crédito.
      :cFolioDocumento := SIA_Txt( ::oSQLHistorico:folio_factura )
      :dFechaDocumento := ::oSQLHistorico:fecha_factura
      :lSoloConsulta   := lSoloConsulta
      :cIdCliente      := IIF( ::oSQLHistorico:id_cliente == NIL, "", SIA_Txt( ::oSQLHistorico:id_cliente ) )
      :lConConcepto    := lConConcepto   // ingresos y NC capturada a mano: solo relacion

      :oNE_FechaFactura:Value := :dFechaDocumento
      :oNE_FolioFactura:Value := :cFolioDocumento

      :oSQLDoctosDR:GetStructFrom( oSQLPagos )
      :oSQLDoctosDR:Open()

      // --------------------------------------------------------------
      // Cargar concepto actual de la Nota de Crédito.
      // --------------------------------------------------------------
      IF lNotaCredito

         :cIdItemNC     := cIdItemNC
         :cNombreItemNC := cNombreItemNC

         :oED_IdItem:Value     := cIdItemNC
         :oED_NombreItem:Value := cNombreItemNC

   ENDIF

      // --------------------------------------------------------------
      // Copiar relaciones existentes al TMemDataSet.
      // Se usa el mismo mecanismo probado en TFormVerComplementoPago.
      // --------------------------------------------------------------
      IF oSQLPagos:RecCount() > 0

         nLenFields := oSQLPagos:FieldCount()
         oSQLPagos:GoTop()

         DO WHILE ! oSQLPagos:Eof()

            :oSQLDoctosDR:AddNew()

            FOR nField := 1 TO nLenFields

               cNameField := oSQLPagos:FieldName( nField )
               nPosField  := :oSQLDoctosDR:FieldPos( cNameField )

               IF nPosField > 0
                  :oSQLDoctosDR:FieldPut( nPosField, oSQLPagos:FieldGet( nField ) )
               ENDIF

            NEXT

            // Renglones de antes del paso 18: llevan el concepto de la NC.
            IF lConConcepto .AND. :oSQLDoctosDR:FieldPos( "id_item_nc" ) > 0
               IF Empty( SIA_Txt( :oSQLDoctosDR:FieldGet( :oSQLDoctosDR:FieldPos( "id_item_nc" ) ) ) )
                  :oSQLDoctosDR:FieldPut( :oSQLDoctosDR:FieldPos( "id_item_nc" ), cIdItemNC )
                  IF :oSQLDoctosDR:FieldPos( "nom_item_nc" ) > 0
                     :oSQLDoctosDR:FieldPut( :oSQLDoctosDR:FieldPos( "nom_item_nc" ), cNombreItemNC )
                  ENDIF
               ENDIF
            ENDIF

            // Solo consulta (CFDI timbrado): el REP no usa importe_aplicado_cxc (va en
            // cero) y la columna Importe salia en 0.00; se muestra lo pagado. No se
            // graba: en consulta la ventana no regraba det_complemento_pagos.
            IF lSoloConsulta .AND. :oSQLDoctosDR:FieldPos( "importe_aplicado_cxc" ) > 0 .AND. ;
               :oSQLDoctosDR:FieldPos( "importe_pago" ) > 0
               IF SIA_Num( :oSQLDoctosDR:FieldGet( :oSQLDoctosDR:FieldPos( "importe_aplicado_cxc" ) ) ) == 0 .AND. ;
                  SIA_Num( :oSQLDoctosDR:FieldGet( :oSQLDoctosDR:FieldPos( "importe_pago" ) ) ) > 0
                  :oSQLDoctosDR:FieldPut( :oSQLDoctosDR:FieldPos( "importe_aplicado_cxc" ), ;
                     SIA_Num( :oSQLDoctosDR:FieldGet( :oSQLDoctosDR:FieldPos( "importe_pago" ) ) ) )
                  lImportePago := .T.
               ENDIF
            ENDIF

            :oSQLDoctosDR:Update()
            oSQLPagos:Skip()

         ENDDO

         :oSQLDoctosDR:GoTop()

         IF lImportePago
            TRY
               :oBrwDRs:aCols[ 3 ]:cHeader := "Importe pagado"
            CATCH
            END TRY
         ENDIF

      ENDIF
      // --------------------------------------------------------------
      // Si ya existen relaciones, el concepto queda fijo.
      // --------------------------------------------------------------
      IF lNotaCredito .AND. :oSQLDoctosDR:RecCount() > 0
         :oED_IdItem:lEnabled := .F.
         :oED_NombreItem:lEnabled := .F.
      ENDIF

      :ShowModal()

      lAceptar := ( :nModalResult == mrOK )

      // --------------------------------------------------------------
      // Una NC timbrada es únicamente de consulta.
      // No se recalcula ni se prepara información para persistir.
      // --------------------------------------------------------------
      IF lAceptar .AND. lConConcepto .AND. ! lSoloConsulta

         cIdItemNC := SIA_Txt( :cIdItemNC )

         // Un concepto por renglon (la misma factura puede ir en varios).
         // La ventana ya se cerro: las relaciones vienen en AppData:oMemDSPagos.
         aConceptos := SIA_NCConceptos( AppData:oMemDSPagos, cIdItemNC, @nTotalNC )

      ENDIF

   END WITH

   // ----------------------------------------------------------------
   // Liberar consulta original.
   // ----------------------------------------------------------------
   IF oSQLPagos != NIL
      nPrevias := oSQLPagos:RecCount()   // relaciones que tenia la NC
      oSQLPagos:End()
      oSQLPagos := NIL
   ENDIF

   // ----------------------------------------------------------------
   // CFDI de Nota de Crédito ya timbrado:
   // Documentos Relacionados son exclusivamente de consulta.
   // Nunca borrar ni regrabar det_complemento_pagos.
   // ----------------------------------------------------------------
   IF lSoloConsulta

      AppData:oMemDSPagos := NIL
      ::oBrwFacturasMod:SetFocus( .T. )

      RETURN NIL

   ENDIF

   // ----------------------------------------------------------------
   // Canceló / cerró sin aceptar.
   // ----------------------------------------------------------------
   IF ! lAceptar

      AppData:oMemDSPagos := NIL
      ::oBrwFacturasMod:SetFocus( .T. )

      RETURN NIL

   ENDIF

   // ----------------------------------------------------------------
   // NC: se quitaron todas sus relaciones. Para que el total cuadre con lo
   // aplicado, tambien se quitan sus conceptos (si el usuario lo confirma).
   // ----------------------------------------------------------------
   IF lConConcepto .AND. nPrevias > 0
      IF AppData:oMemDSPagos != NIL .AND. ! AppData:oMemDSPagos:lOpen
         AppData:oMemDSPagos:Open()
      ENDIF
      IF AppData:oMemDSPagos == NIL .OR. AppData:oMemDSPagos:RecCount() == 0
         AppData:oMemDSPagos := NIL
         IF PreguntaGrande( "Se quitaron todas las facturas relacionadas de la nota de crédito." + CRLF + CRLF + ;
                      "¿Borrar también sus conceptos? (el total queda en cero)", "Nota de Crédito" )
            AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
               "DELETE FROM det_complemento_pagos WHERE id_empresa=? AND folio_factura=?", ;
               ::oSQLHistorico:id_empresa, ::oSQLHistorico:folio_factura ) )
            AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
               "DELETE FROM facturas_detalle WHERE id_empresa=? AND folio_factura=?", ;
               ::oSQLHistorico:id_empresa, ::oSQLHistorico:folio_factura ) )
            ::oSQLDetalle:Refresh()
            ::oBrwDetalle:Refresh()
            ::CalculaTotal( .T. )
         ENDIF
         ::oBrwFacturasMod:SetFocus( .T. )
         RETURN NIL
      ENDIF
   ENDIF

   // ----------------------------------------------------------------
   // Salió sin capturar documentos.
   // ----------------------------------------------------------------
   IF AppData:oMemDSPagos == NIL

      ::oBrwFacturasMod:SetFocus( .T. )

      RETURN NIL

   ENDIF

   // ----------------------------------------------------------------
   // El Clone() existe. Abrirlo antes de utilizarlo.
   // ----------------------------------------------------------------
   IF ! AppData:oMemDSPagos:lOpen
      AppData:oMemDSPagos:Open()
   ENDIF

   IF AppData:oMemDSPagos:RecCount() == 0

      AppData:oMemDSPagos := NIL
      ::oBrwFacturasMod:SetFocus( .T. )

      RETURN NIL

   ENDIF

   // ----------------------------------------------------------------
   // Validaciones específicas de Nota de Crédito.
   // ----------------------------------------------------------------
   IF lConConcepto

      IF Empty( aConceptos ) .OR. AScan( aConceptos, {|a| Empty( a[ 1 ] ) } ) > 0

         AppData:oMemDSPagos := NIL

         AvisoGrande( "NO SE HA DEFINIDO EL CONCEPTO DE LA NOTA DE CRÉDITO.", ;
                  "Nota de Crédito" )

         ::oBrwFacturasMod:SetFocus( .T. )

         RETURN NIL

      ENDIF

      IF nTotalNC <= 0

         AppData:oMemDSPagos := NIL

         AvisoGrande( "LA NOTA DE CRÉDITO NO TIENE IMPORTE APLICADO.", ;
                  "Nota de Crédito" )

         ::oBrwFacturasMod:SetFocus( .T. )

         RETURN NIL

      ENDIF

   ENDIF

   // ----------------------------------------------------------------
   // Dataset vacio para volver a grabar las relaciones. Se abre ANTES de
   // borrar las anteriores: sin abrir no tiene campos (error 1005) y el
   // DELETE ya habria quitado las relaciones.
   // ----------------------------------------------------------------
   cSQLQuery := "SELECT * FROM det_complemento_pagos WHERE 0"
   oSQLDoctosR := AppData:oMySQLMain:Query( cSQLQuery )
   oSQLDoctosR:nCursorLocation := adUseClient
   oSQLDoctosR:nCursorType     := adOpenDynamic
   oSQLDoctosR:nLockType       := adLockOptimistic
   oSQLDoctosR:Open()

   IF ! oSQLDoctosR:lOpen
      AppData:oMemDSPagos := NIL
      AvisoGrande( "NO FUE POSIBLE GRABAR LOS DOCUMENTOS RELACIONADOS (NO SE CAMBIÓ NADA)." + CRLF + ;
               hb_ValToStr( oSQLDoctosR:cLastError ), "Documentos relacionados" )
      RETURN NIL
   ENDIF

   // ----------------------------------------------------------------
   // Borrar relaciones anteriores únicamente mientras NO esté timbrada.
   // ----------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "DELETE FROM det_complemento_pagos " + ;
      "WHERE id_empresa=? AND folio_factura=?", ;
      ::oSQLHistorico:id_empresa, ;
      ::oSQLHistorico:folio_factura )

   AppData:oMySQLMain:Execute( cSQLQuery )

   // ----------------------------------------------------------------
   // Grabar relaciones.
   // ----------------------------------------------------------------
   AppData:oMemDSPagos:GoTop()

   DO WHILE ! AppData:oMemDSPagos:Eof()

      oSQLDoctosR:AddNew()

      oSQLDoctosR:id_empresa := ::oSQLHistorico:id_empresa
      oSQLDoctosR:folio_factura := ::oSQLHistorico:folio_factura
      oSQLDoctosR:fecha_factura := ::oSQLHistorico:fecha_factura
      oSQLDoctosR:fecha_pago := AppData:oMemDSPagos:fecha_pago

      oSQLDoctosR:folio_interno := AppData:oMemDSPagos:folio_interno
      oSQLDoctosR:uuid := AppData:oMemDSPagos:uuid
      oSQLDoctosR:tipo_relacion_cfdi := AppData:oMemDSPagos:tipo_relacion_cfdi

      oSQLDoctosR:metodo_pago := AppData:oMemDSPagos:metodo_pago
      oSQLDoctosR:forma_pago := AppData:oMemDSPagos:forma_pago
      oSQLDoctosR:moneda_pago := AppData:oMemDSPagos:moneda_pago
      oSQLDoctosR:tipo_cambio_pago := AppData:oMemDSPagos:tipo_cambio_pago
      oSQLDoctosR:num_parcialidad := AppData:oMemDSPagos:num_parcialidad

      // Distribución fiscal de la Nota de Crédito.
      oSQLDoctosR:iva_pago := AppData:oMemDSPagos:iva_pago
      oSQLDoctosR:iva_porciento := AppData:oMemDSPagos:iva_porciento
      oSQLDoctosR:iva_retenido := AppData:oMemDSPagos:iva_retenido
      oSQLDoctosR:isr_porciento := AppData:oMemDSPagos:isr_porciento
      oSQLDoctosR:isr_retenido := AppData:oMemDSPagos:isr_retenido
      oSQLDoctosR:subtotal_iva := AppData:oMemDSPagos:subtotal_iva
      oSQLDoctosR:subtotal_isr := AppData:oMemDSPagos:subtotal_isr
      oSQLDoctosR:subtotal_pago := AppData:oMemDSPagos:subtotal_pago
      oSQLDoctosR:importe_pago := AppData:oMemDSPagos:importe_pago
      oSQLDoctosR:saldo_anterior := AppData:oMemDSPagos:saldo_anterior
      oSQLDoctosR:saldo_insoluto := AppData:oMemDSPagos:saldo_insoluto

      // Enlace administrativo CxC de la Nota de Crédito.
      oSQLDoctosR:id_fila_cxc := AppData:oMemDSPagos:id_fila_cxc
      oSQLDoctosR:importe_aplicado_cxc := AppData:oMemDSPagos:importe_aplicado_cxc
      SIA_CopiarConceptoNC( AppData:oMemDSPagos, oSQLDoctosR )

      oSQLDoctosR:Update()
      AppData:oMemDSPagos:Skip()

   ENDDO

   oSQLDoctosR:End()
   oSQLDoctosR := NIL

   // ----------------------------------------------------------------
   // Actualizar la partida fiscal existente de la Nota de Crédito.
   // ----------------------------------------------------------------
   // NC que tenia relaciones pero no conceptos: la primera partida se crea con
   // el motor de captura (solo al Editar: usa el folio de la NC).
   IF lConConcepto .AND. ::oSQLDetalle:RecCount() == 0
      IF ! ::lEditarFactura .OR. ! ::GenerarPartidaNotaCredito( aConceptos[ 1 ][ 1 ], nTotalNC )
         AppData:oMemDSPagos := NIL
         AvisoGrande( "LOS DOCUMENTOS RELACIONADOS FUERON GRABADOS, PERO LA NOTA DE " + ;
                  "CRÉDITO NO TIENE CONCEPTOS. ÁBRALA CON EDITAR PARA CREARLOS.", ;
                  "Nota de Crédito" )
         RETURN NIL
      ENDIF
   ENDIF

   // NC con articulos importados de un folio de SIA (ImportarArticulosNC): las
   // relaciones ya se grabaron; sus partidas NO se regeneran desde las
   // relaciones (se perderian los articulos). Lo aplicado se ajusta abajo.
   lImportada := lConConcepto .AND. ::NCConArticulosSIA( SIA_Txt( ::oSQLHistorico:folio_factura ) )

   IF lConConcepto .AND. ! lImportada

      IF ! ::ActualizarPartidasNotaCredito( SIA_Txt( ::oSQLHistorico:folio_factura ), aConceptos )

         AppData:oMemDSPagos := NIL

         AvisoGrande( "LOS DOCUMENTOS RELACIONADOS FUERON GRABADOS, " + ;
                  "PERO NO FUE POSIBLE ACTUALIZAR LA PARTIDA " + ;
                  "DE LA NOTA DE CRÉDITO.", ;
                  "Nota de Crédito" )

         ::oBrwFacturasMod:SetFocus( .T. )

         RETURN NIL

      ENDIF

   ENDIF

   AppData:oMemDSPagos := NIL

   ::oSQLDetalle:Refresh()
   ::oBrwDetalle:Refresh()
   ::CalculaTotal( .T. )

   IF lImportada
      ::AjustarAplicadoNC( SIA_Txt( ::oSQLHistorico:folio_factura ), @cHechoNC, @cAvisoNC )
      IF ! Empty( cAvisoNC )
         AvisoGrande( cAvisoNC, "Nota de crédito" )
      ENDIF
   ENDIF

   ::oBrwFacturasMod:SetFocus( .T. )

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_SubTotalPagoExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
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
METHOD BtnCambiarFechaClick( oSender ) CLASS TFormFacturaSIA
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
METHOD BtnCheckBoxClick( oSender ) CLASS TFormFacturaSIA
   LOCAL cSQLQuery, aClientes

   IF !oSender:lPushed
      oSender:lPushed := .T.
   ELSE
      oSender:lPushed := .F.
   ENDIF
   IF oSender:lPushed
      ::oED_RFC:Value := "XAXX010101000"
      ::oNE_RazonSocial:Value:= "PÚBLICO EN GENERAL"
      ::oED_RFC:Refresh()
      WITH OBJECT ::oCbxTipoComprobante
           :nIndex:= 1
      END WITH
      ::oED_UsoCFDI:Value:= "S01"
      ::oED_Regimen:value:= "616"
   ELSE
      ::oED_RFC:Value:= Space( 20 )
      ::oBtnImportarVenta:lEnabled := .F.
   ENDIF
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormFacturaSIA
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
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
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
     AvisoGrande("No existe la forma de pago en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_FormaDePago:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_MetodoDePagoBtnClick( oSender, Value ) CLASS TFormFacturaSIA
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
METHOD ED_MetodoDePagoExit( oSender, oNextCtl ) CLASS TFormFacturaSIA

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
     ::oED_FormaDePago:Value:= "99"
     ::oNE_FormaDePago:Value:= "Por Definir"
     ::oED_FormaDePago:Refresh(.T.)
     ::oNE_MetodoDePago:Refresh(.T.)
     ::oNE_FormaDePago:Refresh(.T.)
     ::oED_CondicionPago:Value:= "CREDITO"
     ::oCbxCondiciones:nIndex:= 2
     ::oCbxCondiciones:lEnabled:= .F.
  ELSE
     AvisoGrande("No existe el metódo de pago en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_TipoDeImpuestoBtnClick( oSender, Value ) CLASS TFormFacturaSIA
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
METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl ) CLASS TFormFacturaSIA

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
METHOD ED_VendedorBtnClick( oSender, Value ) CLASS TFormFacturaSIA

   WITH OBJECT TFormHlpEmpleados():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_Empleado
          ::oNE_Vendedor:Value:= :cNAME_Empleado
       ENDIF
   END WITH
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_VendedorExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
   LOCAL cSQLQuery, cNombre

   IF Empty(::oED_UsoCFDI:Value)
      AvisoGrande( "EL USO DEL CFDI NO DEBE DE QUEDAR VACIO" )
      ::oED_UsoCFDI:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF Empty(::oED_Regimen:Value)
      AvisoGrande( "EL REGIMEN FISCAL NO DEBE DE QUEDAR VACIO" )
      ::oED_Regimen:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF Empty(::oED_FormaDePago:Value)
      AvisoGrande( "LA FORMA DE PAGO NO DEBE DE QUEDAR VACIO" )
      ::oED_FormaDePago:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF Empty(::oED_MetodoDePago:Value)
      AvisoGrande( "EL METODO DE PAGO NO DEBE DE QUEDAR VACIO" )
      ::oED_MetodoDePago:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF Empty(::oED_TipoDeImpuesto:Value)
      AvisoGrande( "EL TIPO DE IMPUESTO NO DEBE DE QUEDAR VACIO" )
      ::oED_TipoDeImpuesto:SetFocus(.T.)
      RETURN .F.
   ENDIF
   cNombre:= ""
   IF !Empty(oSender:value)
      oSender:value:= StrZero(Val(oSender:value),5)
      cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados WHERE "+;
                  "id_empleado='"+AllTrim(oSender:value)+"'"
      cNombre:= AppData:oMySQLMain:QueryValue(cSQLQuery)
      IF cNombre==NIL .OR. Empty(cNombre)
         cNombre:= "NO EXISTE VENDEDOR EN EL CATALOGO"
         IF !PreguntaGrande(cNombre,"Oregano-SoftWare")
            RETURN .F.
         ENDIF
      ENDIF
      ::oNE_Vendedor:Value:= cNombre
   ELSE
     AvisoGrande("NO PUEDE DEJAR LA CLAVE DEL VENDEDOR EN BLANCO!")
     RETURN .F.
   ENDIF
   // Egreso (NC): el folio de venta no aplica; al terminar los datos generales
   // se abre la ventana de documentos relacionados (facturas y conceptos).
   IF ::oCbxTipoComprobante:nIndex == 2
      IF ! ::EsDatoGeneral( oNextCtl )
         ::IniciarCapturaNC()
      ENDIF
   ELSEIF ::oSQLEmpresas:nif=="MOEL950228RS9"
      ::oED_DiasCredito:SetFocus(.T.)
   ELSE
      ::oED_FolioVenta:SetFocus(.T.)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIPagosBtnClick( oSender, Value ) CLASS TFormFacturaSIA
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
METHOD ED_RegimenPagosBtnClick( oSender, Value ) CLASS TFormFacturaSIA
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
METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
  LOCAL cSQLQuery,oSQLUsoCFDI

  IF ( oNextCtl == ::oED_FechaCfdiPagos    ) .OR. ;
     ( oNextCtl == ::oED_RfcPagos ) .OR. ;
     ( oNextCtl == ::oFolderPage8 ) .OR. ;
     ( oNextCtl == ::oBtnUndoPagos)
     IF Empty(AllTrim( oSender:value ))
        RETURN .T.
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
     oSQLUsoCFDI:AddNew()
     oSQLUsoCFDI:id_usocfdi:= "CP01"
     oSQLUsoCFDI:nombre_usocfdi:= "Pagos"
     oSQLUsoCFDI:UpDate()
  ENDIF
  ::oNE_NombreUsoPagos:Value:= oSQLUsoCFDI:nombre_usocfdi

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenPagosExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
  LOCAL cSQLQuery,cRegimen

  IF ( oNextCtl == ::oED_FechaCfdiPagos    ) .OR. ;
     ( oNextCtl == ::oED_RfcPagos ) .OR. ;
     ( oNextCtl == ::oED_UsoCFDIPagos ) .OR. ;
     ( oNextCtl == ::oFolderPage8 ) .OR. ;
     ( oNextCtl == ::oBtnUndoPagos)
     IF Empty(AllTrim( oSender:value ))
        RETURN .T.
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='"+oSender:value+"'"
  cRegimen:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cRegimen==NIL
     AvisoGrande("No existe el REGIMEN en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_NombreRegimenPagos:Value:= cRegimen

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFormaPagoGlobalChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaSIA
   oSender:cargo:= SubStr( oSender:aItems[nIndex], 2, 2 )
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFormaPagoGlobalExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
   oSender:cargo:= SubStr( oSender:aItems[oSender:nIndex], 2, 2 )
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxMetodoPagoExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxDetalleFoliosChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaSIA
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
         ::oED_Concepto:Value:= "VENTA AL PUBLICO EN GENERAL SEGUN RELACION DE NOTAS ANEXA A LA "+;
                                "MISMA CORRESPONDIENTE AL "+DToC(::oED_FechaNotasVenta:Value)
      ENDIF
   ELSEIF nIndex==2
      ::oED_Concepto:lEnabled:= .T.
      IF !Empty(::oED_FechaNVFinal:Value)
         ::oED_Concepto:Value:= "Venta del "+ ;
                                         DToC(::oED_FechaNotasVenta:Value) + " AL "+;
                                         DToC(::oED_FechaNVFinal:Value)
      ELSE
         ::oED_Concepto:Value:= "VENTA AL PUBLICO EN GENERAL SEGUN RELACION DE NOTAS ANEXA A LA "+;
                                "MISMA CORRESPONDIENTE AL "+DToC(::oED_FechaNotasVenta:Value)
         ::oED_DescripcionGlobal:Value:= ""
      ENDIF
      ::oED_Concepto:lEnabled:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxIVAChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaSIA
  LOCAL nImporteIVA,nSubTotal

  IF nIndex==2
     nSubTotal:= ::oNE_TotalGlobalSIA:Value / 1.16
     nImporteIVA:= ::oNE_TotalGlobalSIA:Value - nSubTotal
     ::oNE_IvaGlobalSIA:Value:= nImporteIVA
     ::oNE_SubTGlobalSIA:Value:= nSubTotal
  ELSE
     ::oNE_IvaGlobalSIA:Value:= 0.00
     ::oNE_SubTGlobalSIA:Value:= ::oNE_TotalGlobalSIA:Value
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaNotasVentaExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
   IF Empty(::oED_FechaNVFinal:Value)
      ::oED_FechaNVFinal:Value:= ::oED_FechaNotasVenta:Value
   ENDIF
   ::oBtnOkFacturaGlobal:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVentasDelDiaClick( oSender ) CLASS TFormFacturaSIA
   LOCAL cSQLQuery,oSQLVentas,cTipoSoftware,lFacturar,cQueFacturar,nSubTotal,nIVA,nTotal
   LOCAL nPrecio,aClientes,aFolios,aLastFolios,nLen,nLastFolio,nFolioFactura,oEmpresa
   LOCAL aPedidos,aPropinas,nn,nImporte,nTotalFacturado,nTotalTarjeta,nTotalEfectivo
   LOCAL nFacturado,nSaldoFactura,cPathNTX,cPathDBF,oDbfRemisionM, oNtxDataSource
   LOCAL nEfectivo,bCondicion,nDesctos,lFecha2Vacio,cHoras,cFolios,nSegundos,aVentas

   Wait_On("BUSCANDO VENTAS...")

   cHoras:= Intervalo72Hrs(Date(),Time(),::oED_FechaNotasVenta:Value,Time())
   nSegundos:= TimeAsSeconds(cHoras)
   IF nSegundos > 259200 // 72 Horas
      AvisoGrande( "La fecha de ventas, esta fuera del rango de 72 hrs. "+CRLF+;
               "Se usará la fecha actual como fecha de la factura..", ;
               "Fecha fuera de Rango")
      ::oED_FechaFacturaGlobal:Value:= Date()
   ELSE
      ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNotasVenta:Value
   ENDIF

   cSQLQuery:= "SELECT sia_dbf FROM cat_empresas "+ ;
               "WHERE id_empresa='" + AppData:cIDCompany + "'"
   cPathDBF:= AppData:oMySQLMain:QueryValue( cSQLQuery )

   cSQLQuery:= "SELECT sia_ntx FROM cat_empresas "+ ;
               "WHERE id_empresa='" + AppData:cIDCompany + "'"
   cPathNTX:= AppData:oMySQLMain:QueryValue( cSQLQuery )

   ::oBtnGrabarFacturaGlobal:lEnabled:= .T.
   IF File( AllTrim(cPathDBF)+"\SIAMVENT.DBF" )
      IF Select("ventasia")>0
         ventasia->( DBCloseArea() )
      ENDIF
      DBUseArea( .T., "DBFNTX",AllTrim(cPathDBF)+"\SIAMVENT.DBF", ;
                 "ventasia", .T., .F. )
      DBSelectArea("ventasia")
      OrdListAdd( AllTrim(cPathDBF) + "\SIAMVENT.NTX" )
   ELSE
      Wait_Off()
      AvisoGrande("NO EXISTE LA RUTA DE LOS ARCHIVOS DE SIA", "CFDI 4.0")
      RETURN .F.
   ENDIF

   ::oNE_SubTGlobalSIA:Value:= 0.00
   ::oNE_IvaGlobalSIA:Value:= 0.00
   ::oNE_TotalGlobalSIA:Value:= 0.00
   ::oNE_DesctoGlobalSIA:Value:= 0.00
   ::oBrwNotasDeVenta:aArrayData:= {}

   nTotalFacturado:= 0
   nTotalTarjeta:= 0
   nTotalEfectivo:= 0
   nn:= 0

   lFecha2Vacio:= .F.
   DBSelectArea("ventasia"); DbSetOrder(1)
   IF !DBSeek( DToS(::oED_FechaNotasVenta:Value) )
      Wait_Off()
      AvisoGrande("NO EXITEN VENTAS EN SIA, CON LA FECHA: "+DToC(::oED_FechaNotasVenta:Value) )
      ::oED_FechaNotasVenta:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF Empty(::oED_FechaNVFinal:Value)
      ::oED_FechaNVFinal:Value:= ::oED_FechaNotasVenta:Value
      ::oED_FechaNVFinal:Redraw()
   ENDIF
   DBSeek( DToS(::oED_FechaNotasVenta:Value) )
   DO WHILE DToS(ventasia->FECHA)>=DToS(::oED_FechaNotasVenta:Value) .AND. ;
            DToS(ventasia->FECHA)<=DToS(::oED_FechaNVFinal:Value)
      // ESTAS VENTAS NO LAS TOMA EN CUENTA
      IF ventasia->FACTURA  == "S" .OR. ;
         ventasia->CLA_CAJA == "Z" .OR. ;
         ventasia->CANCEL   == "S"
         DbSkip()
         LOOP
      ENDIF
      IF ventasia->TOTAL<=0
         DbSkip()
         LOOP
      ENDIF
      LogDebug(ventasia->GRAVADO)

      IF ::oCbxIVA:nIndex== 1 // FACTURA SIN IVA
         IF ventasia->GRAVADO > 0 .AND. ventasia->EXENTO==0
            DbSkip()
            LOOP
         ENDIF
      ELSE
         IF ventasia->GRAVADO==0
            DbSkip()
            LOOP
         ENDIF
      ENDIF

      nEfectivo:= 0
      nSubTotal:= 0
      nDesctos:= 0
      nImporte:= 0
      nIVA:= ventasia->IVA

      nSubTotal:= ventasia->SUB_IVA
      nDesctos := ventasia->TDESCTO
      nIVA     := ventasia->IVA

      IF ::oCbxIVA:nIndex== 1
         nSubTotal:= ventasia->EXENTO
         nIVA:= 0
         nEfectivo:= ventasia->EXENTO
         nImporte := ventasia->EXENTO
      ELSE
         IF ventasia->TARJETA > 0
            nEfectivo:= ventasia->TOTAL - ventasia->TARJETA
         ELSE
            nEfectivo:= ventasia->CONTADO
         ENDIF
         IF ventasia->GRAVADO > 0
            nImporte:= ventasia->GRAVADO
         ELSE
            nImporte:= ventasia->TOTAL
         ENDIF
      ENDIF

      AAdd( ::oBrwNotasDeVenta:aArrayData, ;
            { DToC(ventasia->FECHA), ;                   // 1
              ventasia->CLA_CAJA, ;                      // 2
              Transform(ventasia->NFOLIO,"9999999"), ;   // 3
              nEfectivo, ;                               // 4
              ventasia->TARJETA, ;                       // 5
              ventasia->TRANSFER, ;                      // 6
              ventasia->CHEQUE, ;                         // 7
              nSubTotal, ;                               // 8
              nDesctos, ;                                // 9
              nIVA, ;                                    // 10
              nImporte, ;                                // 11
              "Venta"} )

      ::oNE_SubTGlobalSIA:Value+= nSubTotal
      ::oNE_IvaGlobalSIA:Value+= nIVA
      ::oNE_DesctoGlobalSIA:Value+= nDesctos
      ::oNE_TotalGlobalSIA:Value+= nImporte
      ventasia->( DbSkip() )

   ENDDO
   ventasia->( DBCloseArea() )
   Wait_Off()
   cFolios:= ""
   IF ::oCbxDetalleFolios:nIndex==1
      cFolios:= ""
      ::oED_DescripcionGlobal:lEnabled:= .T.
      FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
          cFolios+= AllTrim(Str(aVentas[2]))+","
      NEXT
      cFolios:= SubStr(cFolios,1,Len(cFolios)-1 )
      ::oED_DescripcionGlobal:Value:= cFolios
      ::oED_DescripcionGlobal:lEnabled:= .F.
      IF !lFecha2Vacio
         IF Empty(::oED_FechaNVFinal:Value)
            ::oED_Concepto:Value:= "VENTA AL PUBLICO EN GENERAL SEGUN RELACION DE NOTAS ANEXA A LA MISMA CORRESPONDIENTE AL "+DToC(::oED_FechaNotasVenta:Value)
         ENDIF
      ENDIF
   ELSEIF ::oCbxDetalleFolios:nIndex==2
      ::oED_Concepto:lEnabled:= .T.
      IF !lFecha2Vacio
         IF !Empty(::oED_FechaNVFinal:Value)
            ::oED_Concepto:Value:= "Venta del "+ ;
                                            DToC(::oED_FechaNotasVenta:Value) + " AL "+;
                                            DToC(::oED_FechaNVFinal:Value)
         ELSE
            ::oED_Concepto:Value:= "VENTA AL PUBLICO EN GENERAL SEGUN RELACION DE NOTAS ANEXA A LA MISMA CORRESPONDIENTE AL "+DToC(::oED_FechaNotasVenta:Value)
            ::oED_DescripcionGlobal:Value:= ""
         ENDIF
      ELSE
         ::oED_Concepto:Value:= "VENTA AL PUBLICO EN GENERAL SEGUN RELACION DE NOTAS ANEXA A LA MISMA CORRESPONDIENTE AL "+DToC(::oED_FechaNotasVenta:Value)
         ::oED_DescripcionGlobal:Value:= ""
      ENDIF
      ::oED_Concepto:lEnabled:= .F.
   ENDIF
   ::oNE_ImporteSAT:Value:= ::oNE_TotalGlobalSIA:Value-::oNE_DesctoGlobalSIA:Value
   ::oRM_Ventas:nIndex:= 0
   ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::oBtnEditarConcepto:lEnabled:= .T.
   ::oBtnSaveConcepto:lEnabled:= .T.
   ::oBrwNotasDeVenta:Refresh(.T.)
   ::oBrwNotasDeVenta:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnExcelClick( oSender ) CLASS TFormFacturaSIA
  LOCAL oExcel, oWorkBook,oPage,nRows,cFilExcel,nFilas,xFecha,xFolio,xSubTotal
  LOCAL xIVA,xTotal,xTipoPago,cSQLQuery,aVentas,nSubTotal,nIva,nTotal,cFolios,nLen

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

      xFecha:= IF( xFecha==NIL,"",xFecha)
      xFolio:= IF( xFolio==NIL,0,xFolio)
      xSubTotal:= IF(xSubTotal==NIL,0,xSubTotal)
      xIVA:= IF( xIVA==NIL,0,xIVA)
      xTotal:= IF( xTotal==NIL,0,xTotal)
      xTipoPago:= IF(xTipoPago==NIL,"",xTipoPago)

      AAdd( ::oBrwNotasDeVenta:aArrayData, ;
            { xFecha, ;
              xFolio, ;
              xTotal, ;
              IF( Upper(xTipoPago)=="EFECTIVO",xTotal, 0), ;
              IF( Upper(xTipoPago)=="TARJETA",xTotal, 0), ;
              "", ;
              0, ;
              0, " " } )
      ProcessMessages()
  NEXT nFilas
  oWorkBook:Close()
  oPage    := NIL
  oWorkBook := NIL
  oExcel    := NIL
  Wait_Off()
  cFolios:= ""

  ::oNE_SubTGlobalSIA:Value:= 0
  ::oNE_IvaGlobalSIA:Value:=0
  ::oNE_TotalGlobalSIA:Value:= 0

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
      ::oNE_SubTGlobalSIA:Value+= nSubTotal
      ::oNE_IvaGlobalSIA:Value+= nIva
      ::oNE_TotalGlobalSIA:Value+=nTotal
  NEXT
  nLen:= Len(::oBrwNotasDeVenta:aArrayData)
  ::oNE_NoIdentificacion:Value:= AllTrim(::oBrwNotasDeVenta:aArrayData[1,2])+"-"+;
                                 AllTrim(::oBrwNotasDeVenta:aArrayData[nLen,2])
  ::oED_DescripcionGlobal:lEnabled:= .T.
  ::oED_DescripcionGlobal:Value:= cFolios
  ::oED_DescripcionGlobal:lEnabled:= .F.
  ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
  ::oBrwNotasDeVenta:Refresh(.T.)
  InfoGrande("DATOS IMPORTADOS")

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RfcPagosExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  aClientes:= {}
  IF ( oNextCtl == ::oED_UsoCFDIPagos ) .OR. ;
     ( oNextCtl == ::oED_RegimenPagos )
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
                IF !Empty( AllTrim(::oED_RfcPagos:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RfcPagos:Value)
                ENDIF
                :lClienteSIA:= .F.
                :ShowModal()
                IF :nModalResult == mrOK
                   IF :cID_Cliente==NIL .OR. Empty(:cID_Cliente)
                      AvisoGrande("ES NECESARIO QUE SELECCIONE UN CLIENTE...","Oregano-CFDI")
                      RETURN .F.
                   ENDIF
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveClientePagos:Value :=  :cID_Cliente
                   //::oNE_PrecioCliente:Value:= :cPrecioVenta
                ENDIF
               :End()
               :oParent:End()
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
             :lClienteSIA:= .F.
             :ShowModal()
             IF :nModalResult == mrOK
                IF :cID_Cliente==NIL .OR. Empty(:cID_Cliente)
                   AvisoGrande("ES NECESARIO QUE SELECCIONE UN CLIENTE...","Oregano-CFDI")
                   RETURN .F.
                ENDIF
                oSender:Value:= :cRFC_Cliente
                ::cID_Cliente := :cID_Cliente
                ::oNE_ClaveClientePagos:Value:=  :cID_Cliente
                IF Empty(::oED_RegimenPagos:Value)
                   ::oED_RegimenPagos:Value:= :cID_Regimen
                ENDIF
                ::oNE_ClaveClientePagos:Refresh()
                IF ::oNE_ClaveClientePagos:Value==NIL
                   AvisoGrande("EL CLIENTE NO SE ENCUENTRA REGISTRADO!","Oregano-CFDI")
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
            :End()
            :oParent:End()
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
                :lClienteSIA:= .F.
                :ShowModal()
                IF :nModalResult == mrOK
                   IF :cID_Cliente==NIL .OR. Empty(:cID_Cliente)
                      AvisoGrande("ES NECESARIO QUE SELECCIONE UN CLIENTE...","Oregano-CFDI")
                      RETURN .F.
                   ENDIF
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
               :End()
               :oParent:End()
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
METHOD BtnFilterFacturasClick( oSender ) CLASS TFormFacturaSIA
  LOCAL cSQLQuery,oTimerFiler

  ::oTimerCount:Stop()
  cSQLQuery:=""
  WITH OBJECT TFormBuscarCliente():New(self)
       :oED_Clave:Value:= Space(20)
       :oED_NombreCliente:value:= Space(5)
       :RequestState()
       :ShowModal()
       IF :nModalResult == mrOK
          IF !EMPTY( ALLTRIM( :oED_Clave:value ) )
             cSQLQuery:= "SELECT " + ::ColsHistorico( .F. ) + " FROM facturas_historico AS master WHERE "+;
                         "rfc_cliente='"+ ALLTRIM( :oED_Clave:Value )  + "'"
          ENDIF
          IF !EMPTY( ALLTRIM( :oED_NombreCliente:value ) )
             cSQLQuery:= "SELECT " + ::ColsHistorico( .F. ) + " FROM facturas_historico AS master WHERE nom_cliente "+;
                         "LIKE '%" + ALLTRIM(:oED_NombreCliente:value) + "%'"
          ENDIF
          IF !EMPTY( ALLTRIM( :oED_UUID:value ) )
             cSQLQuery:= "SELECT " + ::ColsHistorico( .F. ) + " FROM facturas_historico AS master WHERE uuid "+;
                         "LIKE '%" + ALLTRIM(:oED_UUID:value) + "%'"
          ENDIF
          IF !EMPTY( ALLTRIM( :oED_Folio:value ) )
             cSQLQuery:= "SELECT " + ::ColsHistorico( .F. ) + " FROM facturas_historico AS master WHERE folio_factura "+;
                         "LIKE '%" + ALLTRIM(:oED_Folio:value) + "%'"
          ENDIF
          IF !EMPTY( ALLTRIM( :oED_Vendedor:value ) )
             cSQLQuery:= "SELECT " + ::ColsHistorico( .F. ) + " FROM facturas_historico AS master WHERE id_vendedor='"+ALLTRIM(:oED_Vendedor:value) + "'"
          ENDIF
          // Descartadas (estatus D, ver ModFacturasNoTimbradas): solo salen al buscar por folio.
          IF !Empty(cSQLQuery) .AND. EMPTY( ALLTRIM( :oED_Folio:value ) )
             cSQLQuery+= " AND COALESCE(estatus,'')<>'D'"
          ENDIF
          // VENDEDOR: solo sus facturas (control de credito etapa 2).
          IF !Empty(cSQLQuery)
             cSQLQuery+= SIA_FiltroVendedor( "" )
          ENDIF
          IF !Empty(cSQLQuery)
             IF !Empty(:oED_FechaInicial:value) .AND. !Empty(:oED_FechaFinal:value)
                cSQLQuery+= " AND (fecha_factura>='"+ DToS(:oED_FechaInicial:value) +"'"+;
                            " AND fecha_factura<='" + DToS(:oED_FechaFinal:value)+ "')"
             ENDIF
          ENDIF
          IF !Empty(cSQLQuery)
             IF :oRM_TipoFactura:nIndex> 0
                IF :oRM_TipoFactura:nIndex == 1
                   cSQLQuery+= " AND tipo_comprobante='I' "+;
                                "ORDER BY fecha_factura,folio_factura"
                ELSEIF :oRM_TipoFactura:nIndex == 2
                   cSQLQuery+= " AND tipo_comprobante='E' "+;
                                "ORDER BY fecha_factura,folio_factura"
                ELSEIF :oRM_TipoFactura:nIndex == 3
                   cSQLQuery+= " AND tipo_comprobante='T' "+;
                                "ORDER BY fecha_factura,folio_factura"
                ELSEIF :oRM_TipoFactura:nIndex == 4
                   cSQLQuery+= " AND tipo_comprobante='N' "+;
                                "ORDER BY fecha_factura,folio_factura"
                ELSEIF :oRM_TipoFactura:nIndex == 5
                   cSQLQuery+= " AND tipo_comprobante='P' "+;
                                "ORDER BY fecha_factura,folio_factura"
                ELSE
                   cSQLQuery+= " ORDER BY fecha_factura,folio_factura"
                ENDIF
             ENDIF
          ENDIF
          :End()
       ENDIF
  END WITH
  IF Len( cSQLQuery ) > 0
     // MsgMemo(cSQLQuery)
     Wait_On( "EJECUTANDO FILTRO.. POR FAVOR ESPERE" )
     WITH OBJECT ::oSQLFiltro
           :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= cSQLQuery
           :lOpen := .T.
           IF !:lOpen
              AvisoGrande( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
                 :cLastError, ;
                 "Error de conexion.." )
              ::Close()
              RETURN NIL
           ENDIF
     END WITH
     Wait_Off()
     ::oTF_Browses:nIndex:= 2
     ::oTFP_SQLFiltro:lEnabled:= .T.
     ::oSQLFiltro:GoTop()
     ::oTimerFilter:Enable()
     ::oBrwFacturasFiltro:SetFocus(.T.)
  ELSE
     // Cancelar (o Aceptar sin datos): todo queda como estaba, en la misma
     // pestana y con la misma lista. Antes vaciaba "Facturas filtradas" y
     // saltaba a ella.
     IF ::oTF_Browses:nIndex == 2
        ::oBrwFacturasFiltro:SetFocus(.T.)
     ELSE
        ::oTimerCount:Enable()
        ::oBrwFacturasMod:SetFocus(.T.)
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormFacturaSIA
  LOCAL cNotas,cSQLQuery

  cNotas:= ::oSQLHistorico:notas
  WITH OBJECT TFormNotas():New()
       :oNotas:Value:= IF( !Empty(cNotas) .OR. cNotas!=NIL, cNotas, "" )
       :ShowModal()
       IF :nModalResult == mrOK
          cSQLQuery:= "UPDATE facturas_historico "+;
                      "SET notas='"+ :oNotas:Value +"' WHERE "+;
                      "folio_factura='" + ::oSQLHistorico:folio_factura       +"' AND "+;
                      "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) +"'"
          AppData:oMySQLMain:Execute(cSQLQuery)
          ::oSQLHistorico:Refresh()
       ENDIF
  END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnEditDomicilioClick( oSender ) CLASS TFormFacturaSIA
   ::EditarDatosCliente()
RETURN Nil

//------------------------------------------------------------------------------
METHOD PDF_ConFolio( oSender ) CLASS TFormFacturaSIA

   IF ::oTF_Browses:nIndex==2
      ::Generar_PDF_Filtro(77,.T.)
   ELSE
      // Pestana 3: posicionar la misma factura en Ultimas facturas.
      IF ! ::FacturaEnHistorico()
         RETURN Nil
      ENDIF
      ::Generar_PDF(77,.T.)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD Generar_PDF_SinFolio( oSender ) CLASS TFormFacturaSIA

   IF ::oTF_Browses:nIndex==2
      ::Generar_PDF_Filtro(55,.T.)
   ELSE
      // Pestana 3: posicionar la misma factura en Ultimas facturas.
      IF ! ::FacturaEnHistorico()
         RETURN Nil
      ENDIF
      ::Generar_PDF(55,.T.)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaSIA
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
 // Filtro especial (otro periodo o estatus): el conteo de TimerCountTimer,
 // que usa las fechas de la barra, ya no corresponde a este historico.
 ::lHistoricoPorFechas:= .F.
 Wait_On("Recuperando facturas..")
 IF nIndex==3
    cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
                 "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
                 "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                 "master.por_cancelar='S' AND COALESCE(master.estatus,'') <> 'X' ORDER BY master.folio_factura"
 ELSEIF nIndex==4
       dFecha:= "01/01/" + Str( Year(Date())-1, 4 )
       dFechaUno:= CToD( dFecha )
       dFechaDos:= Date()
       cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
       cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )

       cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
                    "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
                    "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                    "master.fecha_factura>='" + cFechaUno + "' AND " + ;
                    "master.fecha_factura<='" + cFechaDos + "' AND " +  ;
                    "master.estatus='P' ORDER BY master.folio_factura"
 ELSEIF nIndex==5
       dFecha:= "01/01/" + Str( Year(Date())-1, 4 )
       dFechaUno:= CToD( dFecha )
       dFechaDos:= Date()
       cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
       cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )

       cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
                    "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
                    "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                    "master.fecha_factura>='" + cFechaUno + "' AND " + ;
                    "master.fecha_factura<='" + cFechaDos + "' AND " +  ;
                    "master.estatus='T' ORDER BY master.folio_factura"
 ELSE
    cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
                 "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
                 "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                 "master.fecha_factura>='" + cFechaUno + "' AND " + ;
                 "master.fecha_factura<='" + cFechaDos + "' AND " +  ;
                 "master.estatus='P' ORDER BY master.folio_factura"
 ENDIF
 // VENDEDOR: solo sus facturas (control de credito etapa 2).
 cSQLQuery:= StrTran( cSQLQuery, " ORDER BY master.folio_factura", SIA_FiltroVendedor( "master" ) + " ORDER BY master.folio_factura" )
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
// Barra de botones con texto debajo de Fecha inicio / Fecha final (2026-12-24):
// los botones de icono de oBevel60 se ocultan y aqui quedan con su nombre, mas
// "Mas opciones..." con el menu del clic derecho (oPM_BrowseMain). Se oculta
// junto con oBevel60 en Cobranza PPD (TF_BrowsesChange).
// Xailer acomoda los controles en el orden de aControls: la barra (alTOP) se
// crea al final y se pasan despues de ella la lista y el panel de la derecha.
//------------------------------------------------------------------------------
METHOD CrearBarraFacturas() CLASS TFormFacturaSIA

   LOCAL aBotones, aBtn, oBtn, aControles, oCtl

   // Icono de cada boton: el que tenia el boton de icono original (oculto);
   // "Mas opciones" no tenia, lleva el de configuracion.
   aBotones := { ;
      { e"Documentos\rrelacionados", {| o | ::BtnDoctosClick( o ) },         ::oBtnDoctos,          "DR1_32" }, ;
      { e"Filtrar\rfacturas",        {| o | ::BtnFilterFacturasClick( o ) }, ::oBtnFilterFacturas,  "FiltrarFactura_24" }, ;
      { e"Editar\rcliente",          {| o | ::BtnEditDomicilioClick( o ) },  ::oBtnEditDomicilio,   "Creditos_sia_32" }, ;
      { e"Actualizar\rdesde XML",    {| o | ::BtnXML2SQLClick( o ) },        ::oBtnXML2SQL,         "XML2SQL_24" }, ;
      { e"Observaciones\ry leyendas", {| o | o:ShowPopupMenu( ::oMenuNotas, 0, o:nHeight ) }, ::oBtnObservaciones, "Leyendas_32" }, ;
      { e"Fecha\ry hora",            {| o | ::BtnFechaHoraClick( o ) },      ::oBtnFechaHora,       "Fecha-Hora32" }, ;
      { e"Validar\rpagos",           {| o | ::BtnUpDatePagosClick( o ) },    ::oBtnUpDatePagos,     "Customer-32" }, ;
      { e"Bloquear\rcliente",        {| o | ::BtnBloquearClienteClick( o ) }, ::oBtnBloquearCliente, "BloquearCliente_32" }, ;
      { e"Exportar\ra Excel",        {| o | ::BtnToExcelClick( o ) },        ::oBtnToExcel,         "export_excel" }, ;
      { e"Formato\rFastReport",      {| o | ::PrinterCFDI_Carta( o ) },      ::oPDFFastReport,      "FR_24" }, ;
      { e"Más\ropciones...",         {| o | ::BtnMasFacturasClick( o ) },    NIL,                   "Config_24" } }

   // Panel y botones con los colores de Cuentas por Cobrar (TFormModCxC):
   // panel blanco degradado y TGlassBtn crema con icono (colores en BGR).
   WITH OBJECT ::oBV_BarraFact := TBevel():New( ::oFolderPage8 )
      :SetBounds( 5, 46, 1330, 52 )
      :nAlign := alTOP
      :nAlignMarginLeft := 5
      :nAlignMarginTop := 3
      :nAlignMarginRight := 5
      :nAlignMarginBottom := 3
      :nClrPane := clWhite
      :nGradient := grVERTICAL
      :nBorderStyle := bvNONE
      :nClrPaneEnd := 0xECF3F4
      :Create()
   END

   FOR EACH aBtn IN aBotones
      WITH OBJECT oBtn := TGlassBtn():New( ::oBV_BarraFact )
         :SetBounds( 6 + ( aBtn:__enumIndex() - 1 ) * 121, 4, 118, 44 )
         :cText := aBtn[ 1 ]
         :nAlign := alLEFT
         :nAlignMarginLeft := IIF( aBtn:__enumIndex() == 1, 6, 3 )
         :nAlignMarginTop := 4
         :nAlignMarginBottom := 4
         :lMultiLine := .T.   // dos renglones (el \r del texto)
         :nClrPane := 0xB9D9F0
         :nClrText := clBlack
         :oBitmaps := aBtn[ 4 ]
         :nClrInnerBorder := 0x95C5E8
         :nClrShine := 0xE7F2FA
         :OnClick := aBtn[ 2 ]
         :Create()
      END
      IF aBtn[ 3 ] != NIL
         aBtn[ 3 ]:Hide()
      ENDIF
   NEXT

   // Orden: oBevel60, la barra y despues lo demas (lista, divisor, panel).
   aControles := AClone( ::oFolderPage8:aControls )
   FOR EACH oCtl IN aControles
      IF !( oCtl == ::oBevel60 ) .AND. !( oCtl == ::oBV_BarraFact )
         ::oFolderPage8:RemoveControl( oCtl )
         ::oFolderPage8:InsertControl( oCtl )
      ENDIF
   NEXT

RETURN Nil

//------------------------------------------------------------------------------
// Mas opciones: el menu del clic derecho debajo del boton.
//------------------------------------------------------------------------------
METHOD BtnMasFacturasClick( oBtn ) CLASS TFormFacturaSIA

   LOCAL oDS := ::DatasetActivo()

   IF ! oDS:lOpen .OR. oDS:RecCount() == 0 .OR. oDS:Eof()
      AvisoGrande( "Seleccione una factura.", "Más opciones" )
      RETURN Nil
   ENDIF

   oBtn:ShowPopupMenu( ::oPM_BrowseMain, 0, oBtn:nHeight )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnObservacionesClick( oSender ) CLASS TFormFacturaSIA
  LOCAL cNotas,cSQLQuery

  ::ShowPopupMenu( ::oMenuNotas, ;
                    ::oBtnObservaciones:nLeft, ;
                    ::oBtnObservaciones:nTop + ::oBtnObservaciones:nHeight + 90 )

RETURN Nil

//------------------------------------------------------------------------------
METHOD AgregarNotas( oSender ) CLASS TFormFacturaSIA
  LOCAL cNotas,cSQLQuery

  cNotas:= ::oSQLHistorico:notas
  WITH OBJECT TFormNotas():New()
       :oNotas:Value:= IF( !Empty(cNotas) .OR. cNotas!=NIL, cNotas, "" )
       :ShowModal()
       IF :nModalResult == mrOK
          cSQLQuery:= "UPDATE facturas_historico "+;
                      "SET notas='"+ :oNotas:Value +"' WHERE "+;
                      "folio_factura='" + ::oSQLHistorico:folio_factura       +"' AND "+;
                      "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) +"'"
          AppData:oMySQLMain:Execute(cSQLQuery)

          ::oSQLHistorico:Refresh()

       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD AgregarLeyendas( oSender ) CLASS TFormFacturaSIA
  LOCAL cNotas,cSQLQuery,nPos,nPos2

  cNotas:= ::oSQLHistorico:notas
  WITH OBJECT TFormLeyendas():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          cNotas:= "</Disposicion:" + :oED_Disposicion:value+CRLF+;
                   "</Norma:"       + :oED_Norma:Value+CRLF+;
                   "</Leyenda:"     + :oED_Leyenda:Value
          cSQLQuery:= "UPDATE facturas_historico "+;
                      "SET notas='"+ cNotas +"' WHERE "+;
                      "folio_factura='" + ::oSQLHistorico:folio_factura       +"' AND "+;
                      "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) +"'"
          AppData:oMySQLMain:Execute(cSQLQuery)
          ::oSQLHistorico:Refresh()
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnObservacionesDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormFacturaSIA

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnEditarConceptoClick( oSender ) CLASS TFormFacturaSIA

   ::oNE_SubTGlobalSIA:lEnabled:= .T.
   ::oED_Concepto:lEnabled:= .T.
   ::oNE_IvaGlobalSIA:lEnabled:= .T.
   ::oNE_TotalGlobalSIA:lEnabled:= .T.
   ::oED_DescripcionGlobal:lEnabled:= .T.
   ::oNE_SubTGlobalSIA:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnSaveConceptoClick( oSender ) CLASS TFormFacturaSIA
   ::oNE_SubTGlobalSIA:lEnabled:= .F.
   ::oNE_IvaGlobalSIA:lEnabled:= .F.
   ::oNE_TotalGlobalSIA:lEnabled:= .F.
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
   ::oBrwNotasDeVenta:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormFacturaSIA
  LOCAL cSQLQuery,aItems,nRegistros
  LOCAL cHechoNC := "", cAvisoNC := ""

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

  // NC con articulos de SIA: lo aplicado a la factura sigue al total nuevo.
  IF ::oCbxTipoComprobante:nIndex == 2 .AND. ::oSQLDetalle:RecCount() != nRegistros .AND. ;
     ::NCConArticulosSIA( ::FolioCaptura() )
     ::CalculaTotal( .T. )
     ::AjustarAplicadoNC( ::FolioCaptura(), @cHechoNC, @cAvisoNC )
     IF ! Empty( cAvisoNC )
        AvisoGrande( cAvisoNC, "Nota de crédito" )
     ENDIF
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------

METHOD BtnBrowseItems( oSender ) CLASS TFormFacturaSIA
   /*
   WITH OBJECT TFormItemsDetalle():New( Self )
      :ShowModal()
   END WITH
   */
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormFacturaSIA

   LOCAL lArtSIA := .F., cHechoNC := "", cAvisoNC := ""

   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF

   // NC (Egreso): una NC timbrada no se modifica; el concepto que viene de una
   // relacion se borra junto con ella (el total cuadra con lo aplicado).
   IF ::oCbxTipoComprobante:nIndex == 2
      IF ! ::lAddChg .AND. ! Empty( SIA_Txt( ::oSQLHistorico:uuid ) )
         AvisoGrande( "LA NOTA DE CRÉDITO YA ESTÁ TIMBRADA: NO SE PUEDE MODIFICAR.", "Nota de Crédito" )
         RETURN NIL
      ENDIF
      // Articulo de SIA, o concepto de una NC que tambien lleva articulos de SIA.
      lArtSIA := ::EsArticuloSIA() .OR. ::NCConArticulosSIA( ::FolioCaptura() )
      IF ! ::BorrarRelacionDeConcepto()
         RETURN NIL
      ENDIF
   ENDIF
   ::oSQLDetalle:Delete()
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
   ::CalculaTotal(.T.)

   // Articulo importado de SIA: lo aplicado a la factura sigue al total nuevo.
   IF lArtSIA
      ::AjustarAplicadoNC( ::FolioCaptura(), @cHechoNC, @cAvisoNC )
      IF ! Empty( cAvisoNC )
         AvisoGrande( cAvisoNC, "Nota de crédito" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNotasClick( oSender ) CLASS TFormFacturaSIA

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

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnComplementoINEClick( oSender ) CLASS TFormFacturaSIA
   WITH OBJECT TFormINE()
        :cID_FACTURA:= IF( ValType(::oNE_FolioFactura:Value)="N",;
                           AllTrim(Str(::oNE_FolioFactura:Value)), ;
                           AllTrim(::oNE_FolioFactura:Value) )
        :New()
        :ShowModal()
   END WITH
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormFacturaSIA

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnImportarVentaClick( oSender ) CLASS TFormFacturaSIA
  LOCAL lExisteVenta

  IF ::oCbxCajas:nIndex==0
     AvisoGrande( "NO EXISTE UNA CAJA SELECCIONADA.. POR FAVOR VERIFIQUE LA RUTA DE <SIA>..","Oregano Facturación")
     ::oCbxCajas:SetFocus(.T.)
     RETURN NIL
  ENDIF
  IF Empty( ::oED_FolioVenta:Value )
      ::oBtnAddItem:SetFocus(.t.)
      ::oBtnAddItem:Click()
      RETURN .T.
  ENDIF
  IF ::oSQLEmpresas:nif == "MOEL950228RS9" .AND. AllTrim( hb_ValToStr( ::oED_RFC:Value ) ) != "XAXX010101000"
     IF Empty(::oED_Vendedor:Value)
        IF !PreguntaGrandeNo("El campo <VENDEDOR> esta vacío.. desea continuar","Oregano Software")
           ::oED_Vendedor:SetFocus(.T.)
           RETURN .F.
        ENDIF
     ENDIF
     IF ::oED_DiasCredito:Value==0
        IF !PreguntaGrandeNo("El campo <DÍAS DE CRÉDITO> esta vacío.. desea continuar","Oregano Software")
           ::oED_DiasCredito:SetFocus(.T.)
           RETURN .F.
         ENDIF
     ENDIF
  ENDIF
  IF ::oCbxTipoComprobante:nIndex==0
     AvisoGrande( "ES NECESARIO QUE SELECCIONE EL <TIPO DE COMPROBANTE>..","Oregano Facturación")
     ::oCbxTipoComprobante:SetFocus(.T.)
     RETURN .F.
  ENDIF
  IF !::lAddOther
     ::oNE_Sumatoria:Value:= 0
     ::oNE_ImporteDescuento:Value := 0
     ::oNE_SubDescuento:Value:= 0
     ::oNE_ImporteIVA:Value:= 0
     ::oNE_SubIVA:Value:= 0
     ::oNE_TotalGeneral:Value := 0
  ENDIF
  lExisteVenta:= .F.
  lExisteVenta:= ::ImportarVentasDeSIA()
  ::oCbxCajas:lEnabled:= .F.
  // ::oED_FolioVenta:lEnabled:= .F.
  ::lAddOther:= .F.

  IF lExisteVenta
     ::oSQLDetalle:GoTop()
     ::oED_TotalVentaOG:lEnabled:= .F.
     ::SetFocus(.T.)
     ::oBrwDetalle:SetFocus(.T.)
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ImportarVentasDeSIA( aSales ) CLASS TFormFacturaSIA
   LOCAL cCaja, nRemision, cQuery, nn, nLenArray,aPartidas,nRec,nLenFields,nField
   LOCAL nIVA, nImporte, nPrecioDescto,nTotalConIVA, nTotalSinIVA,nPosField,cNameField
   LOCAL nPrecioItem, nImporteDescto, nSubTotDescto, nPrecioIVA, nDescuento, cTipoDeIVA
   LOCAL aPrecioCero := {}, cAvisoCero, nCero

   aPartidas:= {}

   cCaja:= ::aCajas[ ::oCbxCajas:nIndex, 1 ]
   IF !Empty( ::oED_FolioVenta:Value )
      nRemision:= Val( ::oED_FolioVenta:Value )
   ENDIF
   IF ::lEditarFactura  .and. !::lAddOther
      cQuery:= "DELETE FROM facturas_detalle WHERE "+;
               "id_empresa='" + AppData:cIDCompany + "' AND " + ;
               "folio_factura='" + ::FolioCaptura() + "'"
      AppData:oMySQLMain:Execute(cQuery)
      ::oSQLDetalle:Refresh()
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
          AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                   :cLastError, "Error de conexion.." )
          RETURN NIL
       ENDIF
   END WITH
   IF ::oMemDSDetalleSIA:lOpen
      ::oMemDSDetalleSIA:Close()
   ENDIF
   WITH OBJECT ::oMemDSDetalleSIA
        :GetStructFrom(AppData:oDbfRemisionD)
        :Open()
   END WITH
   nRec:= 0
   AppData:oDbfRemisionD:OrdSetFocus(1)
   AppData:oDbfRemisionM:OrdSetFocus(3)
   IF AppData:oDbfRemisionM:Seek( cCaja + Str( nRemision, 7 ) )
      IF AppData:oDbfFacturaD:Seek( cCaja + Str( nRemision, 7) )
         WaitOnMeter("Importando artículos del Ticket generado en SIA..","Conectando..", AppData:oDbfFacturaD:RecCount() )
         AppData:oDbfRemisionM:Edit()
         AppData:oDbfRemisionM:factura:= "S"
         AppData:oDbfRemisionM:Update()
         nLenFields:= AppData:oDbfFacturaD:FieldCount()
         DO WHILE AppData:oDbfFacturaD:CLA_CAJA + Str(AppData:oDbfFacturaD:NFOLIO,7) == ;
            AppData:oDbfRemisionM:CLA_CAJA + Str(AppData:oDbfRemisionM:NFOLIO,7)
            ++AppData:oWaitOnMeter:nValue
            ::oMemDSDetalleSIA:AddNew()
            FOR nField:= 1 TO nLenFields
                   cNameField:= AppData:oDbfFacturaD:FieldName( nField )
                   nPosField:= ::oMemDSDetalleSIA:FieldPos( cNameField )
                   IF nPosField > 0
                      ::oMemDSDetalleSIA:FieldPut( nPosField, AppData:oDbfFacturaD:FieldGet( nField ) )
                   ENDIF
            NEXT nField
            ::oMemDSDetalleSIA:Update()
            // Articulos con importe 0 en el ticket: se copian tal cual, solo se avisa (2026-12-21).
            IF Round( ::oMemDSDetalleSIA:importe, 2 ) <= 0
               AAdd( aPrecioCero, AllTrim( ::oMemDSDetalleSIA:codigo ) + ;
                                  IIF( ::oMemDSDetalleSIA:FieldExist( "DESCRIPCIO" ), ;
                                       "  " + HB_OemToAnsi( AllTrim( ::oMemDSDetalleSIA:descripcio ) ), "" ) + ;
                                  "  (cantidad " + ;
                                  hb_NToS( ::oMemDSDetalleSIA:cantidad ) + ")" )
            ENDIF
            AppData:oDbfFacturaD:Skip()
         ENDDO
         Wait_Off()
      ELSE
         Wait_Off()
         AvisoGrande( "NO EXISTE EL DETALLE DE LA FACTURA EN SIA: " + AllTrim(::oED_FolioVenta:Value) + " EN LA CAJA: "+ cCaja, ;
                  "Aviso del Sistema")
         RETURN .F.
      ENDIF
   ELSE
      Wait_Off()
      AvisoGrande( "NO EXISTE EL FOLIO DE REMISION: " + AllTrim(::oED_FolioVenta:Value) + " EN LA CAJA: "+ cCaja, ;
               "Aviso del Sistema")
      RETURN .F.
   ENDIF
   ::SetFocus(.T.)
   Application:lBusy:= .F.

   ::GrabarVentasDeSIA()

   ::oSQLHistorico:Refresh()
   // El Refresh puede dejar la lista en otra factura (otra estacion grabo una).
   ::UbicarFacturaCaptura()

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF

   ::GrabarDetalleDeSIA()
   ::Enable()
   ::oBrwDetalle:Refresh()
   ::SetFocus(.T.)

   Wait_Off()

   IF Len( aPrecioCero ) > 0
      cAvisoCero := "El ticket " + AllTrim( ::oED_FolioVenta:Value ) + " de SIA trae " + ;
                    IIF( Len( aPrecioCero ) == 1, "un artículo", hb_NToS( Len( aPrecioCero ) ) + " artículos" ) + ;
                    " con precio $0.00:" + CRLF + CRLF
      FOR nCero := 1 TO Len( aPrecioCero )
         cAvisoCero += "   " + aPrecioCero[ nCero ] + CRLF
      NEXT
      cAvisoCero += CRLF + "Se copiaron tal cual del ticket. Si van sin cargo, la factura se puede timbrar así. " + ;
                    "Si les falta el precio, corríjalo en SIA y vuelva a importar el ticket antes de timbrar."
      AvisoGrande( cAvisoCero, "Artículos con precio cero" )
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD GrabarVentasDeSIA() CLASS TFormFacturaSIA
   LOCAL cSQLQuery, aClientes, nIVA, nImporte, nFolioFactura, nPrecioDescto
   LOCAL nPrecioItem, nImporteDescto, nSubTotDescto, nPrecioIVA, nDescuento, cTipoDeIVA
   LOCAL nTotalConIVA, nTotalSinIVA, nLastFolio, aFolios, aLastFolios, nLen, nn
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA,nCostoReal,nImporteIVA,cPeriocidad
   LOCAL nSubTotal,nISRporRetener,nSubTotalISR,nRetenISR,nImportePartida

   SesionBDLatin1()   // tras una reconexion automatica la sesion ya no es latin1

   IF ::oNE_ClaveCliente:Value!=NIL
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
      nFolioFactura := ReservarFolioFacturaSIA( AppData:oMySQLMain, AppData:cIDCompany )
      IF nFolioFactura <= 0
         AvisoGrande( "No fue posible reservar el folio del comprobante." )
         RETURN .F.
      ENDIF
      ::oSQLEmpresas:Refresh()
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
      ::oSQLHistorico:nom_cliente:= ::oNE_RazonSocial:Value
      ::oSQLHistorico:estatus    := "P"
      ::oSQLHistorico:send_email := "N"
      ::oSQLHistorico:vigente    := "S"
      ::oSQLHistorico:tipo_factura:= "Clientes"
      ::oSQLHistorico:tipo_cfdi:= "Normal"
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
      ::oSQLHistorico:forma_pago      := ::oED_FormaDePago:Value
      ::oSQLHistorico:metodo_pago     := ::oED_MetodoDePago:Value
      ::oSQLHistorico:tipo_impuesto   := ::oED_TipoDeImpuesto:Value
      ::oSQLHistorico:uso_cfdi        := ::oED_UsoCFDI:Value
      ::oSQLHistorico:regimen_receptor:= ::oED_Regimen:Value
      ::oSQLHistorico:condiciones_pago:= ::oED_CondicionPago:Value

      IF ::oED_RFC:Value == "XAXX010101000"
         cPeriocidad:= ::oCbxPeriocidadGenerico:aItems[::oCbxPeriocidadGenerico:nIndex]
         cPeriocidad:= Left(cPeriocidad,2)
         ::oSQLHistorico:periocidad:=  cPeriocidad
      ELSE
         ::oSQLHistorico:periocidad:= ""
      ENDIF
      ::oSQLHistorico:numero_mes:= StrZero( Month( Date() ), 2 )
      ::oSQLHistorico:numero_anio:= Str( Year(Date()),4 )
      IF Empty(::oNE_FechaPago:Value) .OR. ::oNE_FechaPago:Value==NIL
         ::oSQLHistorico:fecha_pago   := Date()
      ELSE
         ::oSQLHistorico:fecha_pago   := ::oNE_FechaPago:Value
      ENDIF
      ::oSQLHistorico:dias_credito := ::oED_DiasCredito:value
      ::oSQLHistorico:id_vendedor  := ::oED_Vendedor:value
      ::oSQLHistorico:iva_porciento:= ::oED_IVA:Value

      ::oSQLHistorico:fecha_venta := AppData:oDbfRemisionM:FECHA
      ::oSQLHistorico:total_venta := AppData:oDbfRemisionM:TOTAL
      ::oSQLHistorico:clave_caja  := AppData:oDbfRemisionM:CLA_CAJA
      ::oSQLHistorico:sumatoria   := AppData:oDbfRemisionM:SUBTOTAL
      ::oSQLHistorico:iva         := AppData:oDbfRemisionM:IVA
      ::oSQLHistorico:descuentos  := AppData:oDbfRemisionM:TDESCTO
      ::oSQLHistorico:total       := AppData:oDbfRemisionM:TOTAL

      IF AppData:oDbfRemisionM:FieldExist("ISR")
         IF AppData:oDbfRemisionM:ISR>0
            ::oSQLHistorico:isr_retenido:= AppData:oDbfRemisionM:ISR
            ::oSQLHistorico:retener_isr := 0.0125
         ENDIF
      ENDIF
      IF Len(SIA_Txt( ::oSQLHistorico:folio_venta )) >= 90
         ::oSQLHistorico:folio_venta:= ""
      ENDIF
      IF AppData:oDbfRemisionM:FieldExist("REMISION")
         AAdd( ::aFoliosVenta, AllTrim(Str(AppData:oDbfRemisionM:REMISION)) )
      ELSE
         AAdd( ::aFoliosVenta, AllTrim(Str( AppData:oDbfRemisionM:NFOLIO)) )
      ENDIF
      /*
      IF !::lAddOther
      ELSE
         ::oSQLHistorico:sumatoria += AppData:oDbfRemisionM:SUBTOTAL
         ::oSQLHistorico:iva       += AppData:oDbfRemisionM:IVA
         ::oSQLHistorico:descuentos+= AppData:oDbfRemisionM:TDESCTO
         ::oSQLHistorico:total     += AppData:oDbfRemisionM:TOTAL
         IF AppData:oDbfRemisionM:FieldExist("ISR")
            IF AppData:oDbfRemisionM:ISR>0
               ::oSQLHistorico:isr_retenido:= AppData:oDbfRemisionM:ISR
               ::oSQLHistorico:retener_isr := 0.0125
            ENDIF
         ENDIF
      ENDIF
      */
      IF ::oSQLClientes:RecCount()>0
         ::oSQLHistorico:dom_cliente:= ::oSQLClientes:domicilio
         ::oSQLHistorico:num_int_cliente:= ""
         ::oSQLHistorico:num_ext_cliente:= ""
         ::oSQLHistorico:col_cliente:= ::oSQLClientes:colonia
         ::oSQLHistorico:codpos_cliente:= ::oSQLClientes:cod_postal
         ::oSQLHistorico:loc_cliente:= ::oSQLClientes:localidad
         ::oSQLHistorico:mun_cliente:= ::oSQLClientes:municipio
         ::oSQLHistorico:edo_cliente:= ::oSQLClientes:estado
      ENDIF
      // Candado (24-dic-2026: la NC B00048125 se grabo sobre el renglon de la
      // B00047913 timbrada). Un registro nuevo no trae UUID; si lo trae, lo que
      // hay en memoria es un CFDI que ya existe y el Update lo sobrescribiria.
      IF ! Empty( SIA_Txt( ::oSQLHistorico:uuid ) )
         AvisoGrande( "NO SE GRABÓ EL ENCABEZADO." + CRLF + CRLF + ;
                  "El registro en memoria ya no es el comprobante nuevo: es el CFDI timbrado " + ;
                  "con UUID " + SIA_Txt( ::oSQLHistorico:uuid ) + "." + CRLF + ;
                  "Para no sobrescribirlo no se grabó nada." + CRLF + CRLF + ;
                  "Cierre la captura y vuelva a empezar.", "Facturación" )
         ::oSQLHistorico:Cancel()
         RETURN .F.
      ENDIF
      ::oSQLHistorico:Update()
   ENDIF
   IF ::lAddOther
      IF AppData:oDbfRemisionM:FieldExist("REMISION")
         AAdd( ::aFoliosVenta, AllTrim(Str(AppData:oDbfRemisionM:REMISION)) )
      ELSE
         AAdd( ::aFoliosVenta, AllTrim(Str( AppData:oDbfRemisionM:NFOLIO)) )
      ENDIF
   ENDIF

   RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalleDeSIA() CLASS TFormFacturaSIA
   LOCAL cNombreItem, nISR, nISRetenido, cSQLQuery, lExecute, nProcess
   LOCAL cValuesBulk := "" // Para acumular registros si decides usar Bulk Insert en un futuro

   WaitOnMeter("Grabando artículos de SIA al Servidor..", "Conectando..", ::oMemDSDetalleSIA:RecCount() )

   WITH OBJECT ::oSQLDetalle
       :oDataSource := AppData:oMySQLMain
       :cSelect:= "SELECT detalle.*, items.nombre_item " + ;
                  "FROM facturas_detalle AS detalle " + ;
                  "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                  "detalle.id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                  "detalle.folio_factura='" + ::oNE_FolioFactura:Cargo + "' ORDER BY folio_factura"
       :Close()
       :lOpen := .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
            :cLastError, "Error de conexion.." )
          RETURN NIL
       ENDIF
   END WITH

   nProcess := 0
   ::oMemDSDetalleSIA:GoTop()

   // Si la conexion se cayo y se reconecto sola, la sesion ya no es latin1 y
   // un nombre con acentos o simbolos ("A92ºC") falla con "Incorrect string value".
   SesionBDLatin1()

   // ?? OPTIMIZACIÓN 1: Iniciar transacción para congelar escrituras en disco de MySQL
   AppData:oMySQLMain:Execute( "START TRANSACTION" )

   DO WHILE !::oMemDSDetalleSIA:Eof()
      ++AppData:oWaitOnMeter:nValue
      ++nProcess
      IF nProcess > 10 // Subido a 10 para procesar menos mensajes de Windows
         ProcessMessages()
         nProcess:= 0
      ENDIF

      IF ::oMemDSDetalleSIA:FieldExist("DESCRIPCIO")
         cNombreItem:= HB_OemToAnsi(AllTrim(::oMemDSDetalleSIA:descripcio))
      ELSEIF ::oMemDSDetalleSIA:FieldExist("TITULO")
         cNombreItem:= HB_OemToAnsi(AllTrim(::oMemDSDetalleSIA:titulo))
      ENDIF
      // Nombres pegados de una pagina web pueden traer comillas o diagonal invertida
      cNombreItem:= StrTran( StrTran( cNombreItem, "\", "\\" ), "'", "''" )

      nISR:= 0
      nISRetenido:= 0
      IF ::oMemDSDetalleSIA:FieldExist("ISR")
         IF ::oMemDSDetalleSIA:ISR > 0
            nISR:=  0.0125
            nISRetenido:= ::oMemDSDetalleSIA:ISR
         ENDIF
      ENDIF

      cSQLQuery:= "INSERT INTO facturas_detalle ("+;
                  "id_empresa, folio_factura, fecha_factura, id_item, nom_item, unidad_sat, clave_sat, " +;
                  "unidad, cantidad, precio, precio_descto, descto1, descuento, subtotal_descuentos, " +;
                  "retener_isr, isr_retenido, tipo_iva, precio_iva, subtotal_coniva, iva_importe, " +;
                  "iva_porciento, subtotal, total, matricula_alumno ) "+;
          "VALUES ('"+AppData:cIDCompany          + "','"+;
                   ::oNE_FolioFactura:Cargo       + "','"+;
                   DToS(::oED_FechaFactura:Value) + "','"+;
                   AllTrim(::oMemDSDetalleSIA:codigo)  + "','"+;
                   AllTrim(cNombreItem)                    + "','"+;
                   AllTrim(::oMemDSDetalleSIA:unidad_sat)  + "','"+;
                   AllTrim(::oMemDSDetalleSIA:clave_sat)   + "','"+;
                   AllTrim(::oMemDSDetalleSIA:unidad)   + "','"+;
                   HB_NToS(::oMemDSDetalleSIA:cantidad)  + "','"+;
                   HB_NToS(::oMemDSDetalleSIA:precio)    + "',"+;
                   "'0.00', '0.00', " +;
                   "'"+ HB_NToS(::oMemDSDetalleSIA:descto)    + "',"+;
                   "'"+ HB_NToS(::oMemDSDetalleSIA:impor_iva) + "',"+;
                   "'"+ HB_NToS(nISR)        + "'," +;
                   "'"+ HB_NToS(nISRetenido) + "'," +;
                   IF( ::oMemDSDetalleSIA:EXENTO=="S","'Sin IVA'","'IVA Incluido'" ) +","+;
                   "'" + HB_NToS(::oMemDSDetalleSIA:precio) +"',"+;
                   IF( ::oMemDSDetalleSIA:EXENTO=="S","'0.00", "'"+ HB_NToS(::oMemDSDetalleSIA:impor_iva) )  +"',"+;
                   IF( ::oMemDSDetalleSIA:EXENTO=="S","'0.00", "'"+ HB_NToS(::oMemDSDetalleSIA:iva_import) ) +"',"+;
                   IF( ::oMemDSDetalleSIA:EXENTO=="S","'0.00", "'"+ HB_NToS(::oMemDSDetalleSIA:iva_porcen) ) +"',"+;
                   "'" + HB_NToS(::oMemDSDetalleSIA:subtotal) +"',"+;
                   "'" + HB_NToS(::oMemDSDetalleSIA:importe) +"',"+;
                   "'" + HB_NToS(::oMemDSDetalleSIA:NFOLIO) +"')"

      lExecute:= AppData:oMySQLMain:Execute( cSQLQuery )

      // ? SE ELIMINÓ ::oSQLDetalle:Refresh() DE AQUÍ (Estaba destruyendo el rendimiento)

      // Acumulación de totales en variables de controles numéricos
      ::oNE_Sumatoria:Value       += ::oMemDSDetalleSIA:SUBTOTAL
      ::oNE_ImporteDescuento:Value+= ::oMemDSDetalleSIA:DESCTO
      ::oNE_SubDescuento:Value    += (::oMemDSDetalleSIA:SUBTOTAL - ::oMemDSDetalleSIA:DESCTO)

      // Corrección del objeto origen para validar exento (MemDataSet en lugar de DBF directo)
      IF ::oMemDSDetalleSIA:EXENTO == "S"
      ELSE
         ::oNE_ImporteIVA:Value += ::oMemDSDetalleSIA:IVA_IMPORT
      ENDIF

      ::oNE_SubIVA:Value       += (::oMemDSDetalleSIA:SUBTOTAL - ::oMemDSDetalleSIA:DESCTO) + ::oMemDSDetalleSIA:IVA_IMPORT
      ::oNE_TotalGeneral:Value += ::oMemDSDetalleSIA:IMPORTE

      ::oMemDSDetalleSIA:Skip()
   ENDDO

   // ?? OPTIMIZACIÓN 2: Confirmar la transacción (Escribe todo el bloque al disco de golpe)
   AppData:oMySQLMain:Execute( "COMMIT" )

   // ?? OPTIMIZACIÓN 3: Refrescar el DataSet del detalle una única vez al terminar todo el ciclo
   ::oSQLDetalle:Refresh()

   Wait_Off()
   ::oBrwDetalle:Redraw(.T.)
   ::oBtnImportarVenta:Cargo:= .T.

   RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalleDeSIA_old() CLASS TFormFacturaSIA
   LOCAL cNombreItem,nISR,nISRetenido,cSQLQuery,lExecute,nProcess

   WaitOnMeter("Grabando artículos de SIA al Servidor..","Conectando..", ::oMemDSDetalleSIA:RecCount() )
   // Wait_On("Grabando artículos de SIA al Servidor..","Conectando.." )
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
          AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
            :cLastError, "Error de conexion.." )
          RETURN NIL
       ENDIF
   END WITH
   nProcess:= 0
   ::oMemDSDetalleSIA:GoTop()
   DO WHILE !::oMemDSDetalleSIA:Eof()
      ++AppData:oWaitOnMeter:nValue
      ++nProcess
      IF nProcess > 5
         ProcessMessages()
         nProcess:= 0
      ENDIF
      IF ::oMemDSDetalleSIA:FieldExist("DESCRIPCIO")
         cNombreItem:= HB_OemToAnsi(AllTrim(::oMemDSDetalleSIA:descripcio))
      ELSEIF ::oMemDSDetalleSIA:FieldExist("TITULO")
         cNombreItem:= HB_OemToAnsi(AllTrim(::oMemDSDetalleSIA:titulo))
      ENDIF
      nISR:= 0
      nISRetenido:= 0
      IF ::oMemDSDetalleSIA:FieldExist("ISR")
         IF ::oMemDSDetalleSIA:ISR>0
            nISR:=  0.0125
            nISRetenido:= ::oMemDSDetalleSIA:ISR
         ENDIF
      ENDIF
      cSQLQuery:= "INSERT INTO facturas_detalle ("+;
                  "id_empresa,"    +;
                  "folio_factura," +;
                  "fecha_factura," +;
                  "id_item,"       +;
                  "nom_item,"      +;
                  "unidad_sat,"    +;
                  "clave_sat,"   +;
                  "unidad,"      +;
                  "cantidad,"    +;
                  "precio,"      +;
                  "precio_descto,"+;
                  "descto1,"     +;
                  "descuento,"   +;
                  "subtotal_descuentos,"+;
                  "retener_isr," +;
                  "isr_retenido,"+;
                  "tipo_iva,"    +;
                  "precio_iva,"  +;
                  "subtotal_coniva,"+;
                  "iva_importe," +;
                  "iva_porciento,"+;
                  "subtotal,"    +;
                  "total,"       +;
                  "matricula_alumno ) "+;
          "VALUES ('"+AppData:cIDCompany          + "','"+;
                   ::oNE_FolioFactura:Cargo       + "','"+;
                   DToS(::oED_FechaFactura:Value) + "','"+;
                   AllTrim(::oMemDSDetalleSIA:codigo)  + "','"+;
                   AllTrim(cNombreItem)                    + "','"+;
                   AllTrim(::oMemDSDetalleSIA:unidad_sat)  + "','"+;
                   AllTrim(::oMemDSDetalleSIA:clave_sat)   + "','"+;
                   AllTrim(::oMemDSDetalleSIA:unidad)   + "','"+;
                   HB_NToS(::oMemDSDetalleSIA:cantidad)  + "','"+;
                   HB_NToS(::oMemDSDetalleSIA:precio)    + "',"+;
                   "'0.00'," +;
                   "'0.00'," +;
                   "'"+ HB_NToS(::oMemDSDetalleSIA:descto)    + "',"+;
                   "'"+ HB_NToS(::oMemDSDetalleSIA:impor_iva) + "',"+;
                   "'"+ HB_NToS(nISR)        + "'," +;
                   "'"+ HB_NToS(nISRetenido) + "'," +;
                   IF( ::oMemDSDetalleSIA:EXENTO=="S","'Sin IVA'","'IVA Incluido'" ) +","+;
                   "'" + HB_NToS(::oMemDSDetalleSIA:precio) +"',"+;
                   IF( ::oMemDSDetalleSIA:EXENTO=="S","'0.00'", "'"+ HB_NToS(::oMemDSDetalleSIA:impor_iva) )  +"',"+;
                   IF( ::oMemDSDetalleSIA:EXENTO=="S","'0.00'", "'"+ HB_NToS(::oMemDSDetalleSIA:iva_import) ) +"',"+;
                   IF( ::oMemDSDetalleSIA:EXENTO=="S","'0.00'", "'"+ HB_NToS(::oMemDSDetalleSIA:iva_porcen) ) +"',"+;
                   IF( ::oMemDSDetalleSIA:EXENTO=="S","'0.00'", "'"+ HB_NToS(::oMemDSDetalleSIA:subtotal) )   +"',"+;
                   IF( ::oMemDSDetalleSIA:EXENTO=="S","'0.00'", "'"+ HB_NToS(::oMemDSDetalleSIA:importe) )    +"',"+;
                   "'" + HB_NToS(::oMemDSDetalleSIA:NFOLIO) +"')"

      lExecute:= AppData:oMySQLMain:Execute( cSQLQuery )
      ::oSQLDetalle:Refresh()
      ::oNE_Sumatoria:Value       += ::oMemDSDetalleSIA:SUBTOTAL
      ::oNE_ImporteDescuento:Value+= ::oMemDSDetalleSIA:DESCTO
      ::oNE_SubDescuento:Value    += (::oMemDSDetalleSIA:SUBTOTAL - ::oMemDSDetalleSIA:DESCTO)
      IF AppData:oDbfFacturaD:EXENTO=="S"
      ELSE
         ::oNE_ImporteIVA:Value+= ::oMemDSDetalleSIA:IVA_IMPORT
      ENDIF
      ::oNE_SubIVA:Value+= (::oMemDSDetalleSIA:SUBTOTAL - ::oMemDSDetalleSIA:DESCTO) + ::oMemDSDetalleSIA:IVA_IMPORT
      ::oNE_TotalGeneral:Value+= ::oMemDSDetalleSIA:IMPORTE
      /*
      ::oNE_Sumatoria:Redraw()
      ::oNE_ImporteDescuento:Redraw()
      ::oNE_SubDescuento:Redraw()
      ::oNE_ImporteIVA:Redraw()
      ::oNE_SubIVA:Redraw()
      ::oNE_TotalGeneral:Redraw()
      */
      ::oMemDSDetalleSIA:Skip()
   ENDDO
   Wait_Off()
   ::oBrwDetalle:Redraw(.T.)
   ::oBtnImportarVenta:Cargo:= .T.

   RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_FolioVentaExit( oSender, oNextCtl ) CLASS TFormFacturaSIA

   LOCAL lReturn

   ::lExisteVenta := .F.
   ::oED_FolioVenta:Cargo := .F.

   IF ( oNextCtl == ::oED_FechaVenta ) .OR. ;
      ( oNextCtl == ::oCbxCajas ) .OR. ;
      ( oNextCtl == ::oGB_Cancelar ) .OR. ;
      ( oNextCtl == ::oED_FormaDePago ) .OR. ;
      ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
      ( oNextCtl == ::oED_TipoDeImpuesto ) .OR. ;
      ( oNextCtl == ::oED_UsoCFDI ) .OR. ;
      ( oNextCtl == ::oFolderPage8 ) .OR. ;
      ( oNextCtl == ::oED_RFC ) .OR. ;
      ( oNextCtl == ::oED_Vendedor ) .OR. ;
      ( oNextCtl == ::oED_DiasCredito ) .OR. ;
      ( oNextCtl == ::oBtnBorrarDetalle )

      RETURN .T.

   ELSEIF oNextCtl == ::oGB_Aceptar

      IF ! ::lAddChg .AND. ::lEditarFactura
         RETURN .T.
      ENDIF

   ENDIF

   // ---------------------------------------------------------------
   // Existe folio de venta SIA:
   // conservar exactamente el proceso actual.
   // ---------------------------------------------------------------
   IF ! Empty( oSender:Value )

      lReturn := ::ImportarTotalSIA()
      ::lExisteVenta := lReturn

      IF ::lExisteVenta

         ::oBtnImportarVenta:lEnabled := .T.
         ::oED_FolioVenta:Cargo       := .T.
         ::oBtnImportarVenta:SetFocus( .T. )

      ELSE

         ::oBtnImportarVenta:lEnabled := .F.

      ENDIF

      RETURN lReturn

   ENDIF

   // ---------------------------------------------------------------
   // Folio de venta vacío.
   //
   // Egreso:
   //    No entrar a captura normal de partidas.
   //    La Nota de Crédito nace desde Documentos Relacionados.
   //
   // Los demás CFDI:
   //    conservar captura normal existente.
   // ---------------------------------------------------------------
   IF ::oCbxTipoComprobante:nIndex == 2

      // Solo la primera vez: si la NC ya tiene su partida no se vuelve a abrir
      // la captura. Se regresa .T. para que el foco salga del folio de venta;
      // con .F. el foco regresaba aqui y volvia a abrir la ventana sin fin.
      IF ::oSQLDetalle:RecCount() == 0
         ::CapturarNotaCredito()
      ENDIF

      // Con la partida ya creada, el foco va al detalle (como oBtnImportarVenta
      // arriba). Si se cancelo, se queda en el folio de venta para reintentar.
      IF ::oSQLDetalle:RecCount() > 0
         ::oBrwDetalle:SetFocus( .T. )
      ENDIF

      RETURN .T.

   ELSE

      ::oBtnAddItem:SetFocus( .T. )
      ::oBtnAddItem:Click()

   ENDIF

RETURN .F.

//------------------------------------------------------------------------------
METHOD ImportarTotalSIA( oSender, oNextCtl ) CLASS TFormFacturaSIA
   LOCAL cSQLQuery,oSQLVenta,oSQLClaves,lRefacturar,cPassword,cKeyWord,nReglon
   LOCAL oSQLPagos,lPedirFormaPago,cCaja,nRemision,cError

   cCaja:= ::aCajas[ ::oCbxCajas:nIndex, 1 ]
   IF !Empty( ::oED_FolioVenta:Value )
      nRemision:= Val( ::oED_FolioVenta:Value )
   ENDIF
   AppData:oDbfRemisionD:OrdSetFocus(1)
   // Caja + folio con la misma funcion que Remisiones (SIA_BuscarTicket).
   IF SIA_BuscarTicket( cCaja, nRemision, @cError )
      ::oED_TotalVentaOG:Value:= AppData:oDbfRemisionM:TOTAL
      ::oED_TotalVentaOG:Refresh()
      ::oBtnImportarVenta:lEnabled:= .T.
   ELSE
      Wait_Off()
      AvisoGrande( cError, "Aviso del Sistema" )
      ::oBtnImportarVenta:lEnabled:= .F.
      RETURN .F.
   ENDIF

   RETURN .T.

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormFacturaSIA
   LOCAL cSQLQuery,oSQLCliente,cNotas,cNumeroMes,cPeriocidad,cNumeroAnio,cTipoCFDI,oCxC
   LOCAL cFoliosVenta,nn,cPeriodo
   LOCAL cCapturo, cVendCli, cVendDoc, cFolioCap, dFechaCap, lDisplay

   IF ::oBrwDetalle:nLen = 0
      AvisoGrande( "NO HAY DETALLE DE CONCEPTO y/o PRODUCTOS" )
      RETURN .F.
   ENDIF
   IF Empty(::oED_UsoCFDI:Value)
      AvisoGrande( "EL USO DEL CFDI NO DEBE DE QUEDAR VACIO" )
      ::oED_UsoCFDI:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF Empty(::oED_Regimen:Value)
      AvisoGrande( "EL REGIMEN FISCAL NO DEBE DE QUEDAR VACIO" )
      ::oED_Regimen:SetFocus(.T.)
      RETURN .F.
   ENDIF
   // Quien captura (control de credito etapa 2): con usuarios activos se pide su
   // PIN; si no se da, la captura sigue abierta. Sin usuarios cCapturo = "".
   cCapturo := UsuarioQueCaptura( "Grabar factura - PIN de quien captura" )
   IF cCapturo == NIL
      RETURN .F.
   ENDIF
   cFolioCap := ::FolioCaptura()
   dFechaCap := ::FechaCaptura()
   // Vendedor del cliente (Cargo, al elegir el cliente) y el de la factura.
   cVendCli  := IIF( HB_ISCHAR( ::oED_Vendedor:Cargo ), AllTrim( ::oED_Vendedor:Cargo ), "" )
   cVendDoc  := AllTrim( hb_ValToStr( IIF( ::oED_Vendedor:Value == NIL, "", ::oED_Vendedor:Value ) ) )
   // Control de credito (ModAutorizaciones): factura de ingreso PPD = a credito.
   // AVISO: informa y sigue. BLOQUEO: solo con autorizacion (queda en la factura).
   IF ::oCbxTipoComprobante:nIndex == 1 .AND. AllTrim( hb_ValToStr( ::oED_MetodoDePago:Value ) ) == "PPD"
      IF ! ControlCreditoDocumento( "FACTURA", ::FolioCaptura(), ::FechaCaptura(), ;
                                    ::oNE_ClaveCliente:Value, ::oED_RFC:Value, ::oNE_TotalGeneral:Value, .F. )
         RETURN .F.
      ENDIF
   ENDIF
   IF ::oSQLHistorico:lOnEdit() .OR. ::oSQLHistorico:lOnAppend()
      ::oSQLHistorico:Cancel()
   ENDIF
   cNotas:= ""
   IF !Empty(::oMemo_Notes:Value)
      cNotas:= ::oMemo_Notes:Value
   ENDIF
   cNumeroMes := ""
   cPeriocidad:= ""
   cNumeroAnio:= "0"
   cTipoCFDI:= "Normal"

   IF ::oGB_Aceptar:Cargo=="EditRecord"
      IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Cancel()
      ENDIF
      // La lista pudo moverse a otra factura (otra estacion grabo una): sin
      // esto el encabezado se escribia sobre la factura equivocada.
      IF ! ::UbicarFacturaCaptura()
         AvisoGrande( "No se encontro la factura " + ::FolioCaptura() + " en la lista." + CRLF + ;
                  "Los datos del encabezado no se grabaron. Cierre y vuelva a abrir la factura.", ;
                  "Facturacion" )
         RETURN .F.
      ENDIF
      // Releer el renglon: los totales pudieron grabarse directo en la base
      // (CalculaTotal, importar articulos a la NC); con los valores viejos en
      // memoria el Update se rechazaba ("fields have changed after the Edit").
      ::oSQLHistorico:RefreshCurrent()
      // Candado: el encabezado de un CFDI timbrado no se modifica desde la
      // captura (24-dic-2026, B00048125 sobre B00047913).
      IF ! Empty( SIA_Txt( ::oSQLHistorico:uuid ) )
         AvisoGrande( "NO SE GRABÓ EL ENCABEZADO." + CRLF + CRLF + ;
                  "El registro " + SIA_Txt( ::oSQLHistorico:folio_factura ) + " ya está timbrado " + ;
                  "(UUID " + SIA_Txt( ::oSQLHistorico:uuid ) + ") y no se modifica." + CRLF + CRLF + ;
                  "Cierre la captura y vuelva a abrir la factura.", "Facturación" )
         RETURN .F.
      ENDIF
      ::oSQLHistorico:Edit()
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:ESTATUS:= "P"
      ::oSQLHistorico:SEND_EMAIL:= "N"
      ::oSQLHistorico:VIGENTE:= "S"
      ::oSQLHistorico:FECHA_PAGO:= Date()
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
      ::oSQLHistorico:forma_pago      := ::oED_FormaDePago:Value
      ::oSQLHistorico:metodo_pago     := ::oED_MetodoDePago:Value
      ::oSQLHistorico:tipo_impuesto   := ::oED_TipoDeImpuesto:Value
      ::oSQLHistorico:uso_cfdi        := ::oED_UsoCFDI:Value
      ::oSQLHistorico:regimen_receptor:= ::oED_Regimen:Value
      ::oSQLHistorico:condiciones_pago:= ::oED_CondicionPago:Value
      ::oSQLHistorico:dias_credito    := ::oED_DiasCredito:Value

      IF ::oED_RFC:Value == "XAXX010101000"
         cPeriocidad:= ::oCbxPeriocidadGenerico:aItems[::oCbxPeriocidadGenerico:nIndex]
         cPeriocidad:= Left(cPeriocidad,2)
         cNumeroMes := ::oCbxMesGenerico:aItems[::oCbxMesGenerico:nIndex]
         cNumeroMes := Left(cNumeroMes,2)
         ::oSQLHistorico:periocidad:=  cPeriocidad
         ::oSQLHistorico:numero_mes:=  cNumeroMes
         ::oSQLHistorico:numero_anio:= Year( Date() )
      ELSE
         ::oSQLHistorico:periocidad := ""
         ::oSQLHistorico:numero_mes := StrZero( Month( Date() ), 2 )
         ::oSQLHistorico:numero_anio:= Year(Date())
      ENDIF
      ::oSQLHistorico:tipo_factura    := "Clientes"
      ::oSQLHistorico:fecha_pago   := ::oNE_FechaPago:value
      ::oSQLHistorico:dias_credito := ::oED_DiasCredito:value
      ::oSQLHistorico:id_vendedor  := ::oED_Vendedor:value
      ::oSQLHistorico:iva_porciento:= ::oED_IVA:Value
      ::oSQLHistorico:Update()

   ENDIF
   ::oSQLHistorico:RefreshCurrent()
   IF Len(::aFoliosVenta)>0
      FOR nn:= 1 TO Len(::aFoliosVenta)
          IF nn == 1
             cFoliosVenta:= ::aFoliosVenta[nn]
          ELSE
             IF At( ::aFoliosVenta[nn], cFoliosVenta ) == 0
                cFoliosVenta+= "-" + ::aFoliosVenta[nn]
             ENDIF
          ENDIF
      NEXT
      cSQLQuery:= "UPDATE facturas_historico SET folio_venta='"+cFoliosVenta+"' WHERE "+;
                  "folio_factura='"+ ::oNE_FolioFactura:Cargo  +"' AND "+;
                  "fecha_factura='"+ DToS(::oED_FechaFactura:Value)+"' AND "+;
                  "id_empresa='"   + AppData:cIDCompany + "'"
      AppData:oMySQLMain:Execute( cSQLQuery )
   ENDIF
   // capturado_por: el primero que la grabo con su PIN (no se sobreescribe).
   IF ! Empty( cCapturo ) .AND. ! Empty( cFolioCap )
      lDisplay := AppData:oMySQLMain:lDisplayErrors
      AppData:oMySQLMain:lDisplayErrors := .F.
      AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE facturas_historico SET capturado_por=? " + ;
         "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? AND COALESCE(capturado_por,'')=''", ;
         cCapturo, AppData:cIDCompany, cFolioCap, DToS( dFechaCap ) ) )
      AppData:oMySQLMain:lDisplayErrors := lDisplay
   ENDIF
   // Cambio del vendedor que trae el cliente: queda en la bitacora quien lo cambio.
   IF ! Empty( cVendCli ) .AND. ! ( cVendDoc == cVendCli ) .AND. ! Empty( cFolioCap )
      BitacoraRegistro( "CAMBIO_VENDEDOR", cCapturo, ;
         { "tipo_documento" => "FACTURA", "folio" => cFolioCap, "fecha_documento" => dFechaCap, ;
           "id_cliente" => SIA_Txt( ::oNE_ClaveCliente:Value ), "rfc_cliente" => SIA_Txt( ::oED_RFC:Value ), ;
           "motivo" => "Vendedor del cliente " + cVendCli + ", en la factura " + ;
                       IIF( Empty( cVendDoc ), "sin vendedor", cVendDoc ) } )
   ENDIF
   // MOEL: el cliente se queda con los ultimos dias de credito y el ultimo
   // vendedor de su factura, para que la siguiente ya los traiga. Si la
   // factura va sin vendedor, el del cliente no se cambia. El RFC generico no.
   IF ::oED_RFC:Value != "XAXX010101000" .AND. ! Empty( SIA_Txt( ::oNE_ClaveCliente:Value ) )
      IF Empty( AllTrim( hb_ValToStr( ::oED_Vendedor:Value ) ) )
         cSQLQuery:= AppData:oMySQLMain:BuildSQLSt( "UPDATE cat_clientes SET plazo_credito=? WHERE nif=? AND id_cliente=?", ;
                     Int( Val( hb_ValToStr( ::oED_DiasCredito:Value ) ) ), AllTrim( hb_ValToStr( ::oED_RFC:Value ) ), SIA_Txt( ::oNE_ClaveCliente:Value ) )
      ELSE
         cSQLQuery:= AppData:oMySQLMain:BuildSQLSt( "UPDATE cat_clientes SET plazo_credito=?, id_vendedor=? WHERE nif=? AND id_cliente=?", ;
                     Int( Val( hb_ValToStr( ::oED_DiasCredito:Value ) ) ), AllTrim( hb_ValToStr( ::oED_Vendedor:Value ) ), ;
                     AllTrim( hb_ValToStr( ::oED_RFC:Value ) ), SIA_Txt( ::oNE_ClaveCliente:Value ) )
         ::oED_Vendedor:Cargo := AllTrim( hb_ValToStr( ::oED_Vendedor:Value ) )
      ENDIF
      AppData:oMySqlMain:Execute(cSQLQuery)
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
   ::oBrwFacturasMod:SetFocus(.T.)
   IF ::oGB_Aceptar:Cargo=="AddRecord"
      ::oBrwFacturasMod:SetFocus(.T.)
      ::oBrwFacturasMod:GoTop()
      ::oBrwFacturasMod:GoBottom()
   ENDIF
   ::oGB_Aceptar:Cargo:= ""
   ::oTimerCount:Enable()   // termino la captura: el panel vuelve a actualizarse

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormFacturaSIA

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
   ::oBrwFacturasMod:SetFocus(.T.)
   ::oBrwFacturasMod:GoRight()
   ::oTimerCount:Enable()   // termino la captura: el panel vuelve a actualizarse

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnBorrarDetalleClick( oSender ) CLASS TFormFacturaSIA
   LOCAL cSQLQuery

   IF PreguntaGrande( "DESEA ELIMINAR LOS CONCEPTOS DE LA FACTURA?", "CANCELACION" )

      cSQLQuery:= "DELETE FROM facturas_detalle WHERE " + ;
                  "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                  "folio_factura='" + ::FolioCaptura() + "' AND "+;
                  "fecha_factura='" + DToS( ::FechaCaptura() ) + "'"
      AppData:oMySQLMain:Execute(cSQLQuery)

      cSQLQuery:= "UPDATE facturas_historico SET "+;
                  "sumatoria='0',iva='0',descuentos='0',total='0',folio_venta='' "+;
                  "WHERE "+;
                  "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                  "folio_factura='" + ::FolioCaptura() + "' AND "+;
                  "fecha_factura='" + DToS( ::FechaCaptura() ) + "'"
      AppData:oMySQLMain:Execute(cSQLQuery)

      ::oSQLHistorico:Refresh()
      ::UbicarFacturaCaptura()

      WITH OBJECT ::oSQLDetalle
            :oDataSource:= AppData:oMySQLMain
            :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                       "FROM facturas_detalle AS detalle " + ;
                       "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                       "detalle.id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                       "detalle.folio_factura='" + ::FolioCaptura() + "' AND "+;
                       "detalle.fecha_factura='" + DToS( ::FechaCaptura() ) + "' ORDER BY folio_factura"
            :Close()
            :lOpen := .T.
      END WITH

      ::oBrwDetalle:refresh()

      ::oNE_Sumatoria:Value:= 0
      ::oNE_ImporteDescuento:Value := 0
      ::oNE_SubDescuento:Value:= 0
      ::oNE_ImporteIVA:Value:= 0
      ::oNE_SubIVA:Value:= 0
      ::oNE_TotalGeneral:Value := 0
      ::lAddOther:= .F.
      // ::oBntOtroFolioSIA:lEnabled:= .F.

      ::oBV_DatosCaja:lEnabled:= .T.
      ::oBV_VentasOG:lEnabled:= .T.
      ::oBtnImportarVenta:lEnabled := .T.
      ::oCbxCajas:lEnabled:= .T.
      ::oED_FechaVenta:lEnabled:= .T.
      ::oED_FolioVenta:lEnabled:= .T.
      ::oED_FolioVenta:Value:= ""
      ::oED_FechaVenta:Value:= Date()
      ::oED_FolioVenta:Value:= Space(10)
      ::oED_FolioVenta:Redraw()
      ::oED_FolioVenta:lFocused:= .T.
      ::oED_TotalVentaOG:Value:= 0.00
      ::oED_FolioVenta:SetFocus(.T.)

   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BntOtroFolioSIAClick( oSender ) CLASS TFormFacturaSIA

   ::lAddOther:= .T.
   ::oBV_DatosCaja:lEnabled:= .T.
   ::oBV_VentasOG:lEnabled:= .T.
   ::oBtnImportarVenta:lEnabled := .T.
   ::oCbxCajas:lEnabled:= .T.
   ::oED_FechaVenta:lEnabled:= .T.
   ::oED_FolioVenta:lEnabled:= .T.
   ::oED_FolioVenta:Value:= ""
   ::oED_FechaVenta:Value:= Date()
   ::oED_FolioVenta:Value:= Space(10)
   ::oED_FolioVenta:Redraw()
   ::oED_FolioVenta:lFocused:= .T.
   ::oED_TotalVentaOG:Value:= 0.00
   ::oED_FolioVenta:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_DiasCreditoExit( oSender, oNextCtl ) CLASS TFormFacturaSIA

   IF ( oNextCtl == ::oED_FechaVenta ) .OR. ;
      ( oNextCtl == ::oCbxCajas ) .OR. ;
      ( oNextCtl == ::oGB_Cancelar ) .OR. ;
      ( oNextCtl == ::oED_FormaDePago ) .OR. ;
      ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
      ( oNextCtl == ::oED_TipoDeImpuesto ) .OR. ;
      ( oNextCtl == ::oED_UsoCFDI ) .OR. ;
      ( oNextCtl == ::oFolderPage8 ) .OR.;
      ( oNextCtl == ::oED_RFC ) .OR.;
      ( oNextCtl == ::oED_Vendedor ) .OR.;
      ( oNextCtl == ::oED_DiasCredito ) .OR.;
      ( oNextCtl == ::oBtnBorrarDetalle )
      RETURN .T.
   ENDIF
   IF oSender:value > 0
      ::oNE_FechaPago:Value := ::oED_FechaFactura:Value + oSender:value
   ELSE
      ::oNE_FechaPago:Value := Date()
   ENDIF
  IF At("XAXX010",::oED_RFC:value)>0
     ::oED_YearGenerico:lEnabled:= .T.
     ::oCbxPeriocidadGenerico:lEnabled:= .T.
     ::oCbxMesGenerico: lEnabled:= .T.
     ::oED_YearGenerico:Redraw()
     ::oCbxPeriocidadGenerico:Redraw()
     ::oCbxMesGenerico:Redraw()
     ::oED_YearGenerico:SetFocus(.T.)
  ELSEIF ::oCbxTipoComprobante:nIndex == 2
     // Egreso: sin folio de venta (los conceptos vienen de los relacionados).
     ::oBrwDetalle:SetFocus(.T.)
  ELSE
     ::oED_FolioVenta:SetFocus(.T.) // PostMsg( WM_SETFOCUS )
  ENDIF


RETURN NIL

//------------------------------------------------------------------------------
METHOD Timbrar_VirtualXML( oSender ) CLASS TFormFacturaSIA
   LOCAL lTimbrado,oSQLRecno,cSQLQuery,lVs40,cField_XML,lExistePath,nPos,cFileTmp,Handle
   LOCAL lCodigoPostal,oSQLPagos,nAplicado,nTotalNC,cErrorRec,lVerPDF

   // Trabajar sobre la factura seleccionada en la pestana activa.
   IF ! ::FacturaEnHistorico()
      RETURN NIL
   ENDIF

   IF ::oBrwFacturasMod:oDataSet:RecCount()==0
      RETURN NIL
   ENDIF
   ::oSQLHistorico:RefreshCurrent()
   IF SIA_FacturaDescartada( ::oSQLHistorico, "timbrar" )
      RETURN NIL
   ENDIF
   IF ::oSQLHistorico:tipo_comprobante=="E"
       cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
                    "id_empresa='" + ::oSQLHistorico:id_empresa + "' AND " + ;
                    "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                    "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
       oSQLPagos:= AppData:oMySQLMain:Query( cSQLQuery )
       oSQLPagos:nCursorLocation:= adUseClient
       oSQLPagos:nCursorType:= adOpenDynamic
       oSQLPagos:nLockType:= adLockOptimistic
       oSQLPagos:Open()
       IF oSQLPagos:RecCount() == 0
          MsgBoxOG( "Factura de Egreso (Nota de Crédito)", ; // cTexto
                    "Es necesario capturar o relacionar cuando menos 1 Documento a la Nota de Crédito","",,,.F.)
          oSQLPagos:End()
          oSQLPagos:= NIL
          RETURN .F.
       ENDIF

       // El total de la NC debe cuadrar con lo aplicado a sus facturas (suma de
       // importe_aplicado_cxc). NC relacionada sin importes (capturada a mano):
       // no se revisa.
       nAplicado := 0
       oSQLPagos:GoTop()
       DO WHILE ! oSQLPagos:Eof()
          IF HB_ISNUMERIC( oSQLPagos:importe_aplicado_cxc )
             nAplicado += oSQLPagos:importe_aplicado_cxc
          ENDIF
          oSQLPagos:Skip()
       ENDDO
       oSQLPagos:GoTop()
       IF nAplicado > 0
          nTotalNC := Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                         "SELECT total FROM facturas_historico WHERE id_empresa=? AND folio_factura=? AND fecha_factura=?", ;
                         ::oSQLHistorico:id_empresa, ::oSQLHistorico:folio_factura, ::oSQLHistorico:fecha_factura ) ) ) )
          // Se permite 1 centavo. La resta se redondea: 416.91 - 416.90 da
          // 0.01000000000005 y sin el Round se rechazaba.
          IF Round( Abs( Round( nTotalNC, 2 ) - Round( nAplicado, 2 ) ), 2 ) > 0.01
             AvisoGrande( "EL TOTAL DE LA NOTA DE CRÉDITO NO CUADRA CON LO APLICADO A SUS FACTURAS." + CRLF + CRLF + ;
                      "Total de la NC:       " + AllTrim( Transform( nTotalNC, "999,999,999.99" ) ) + CRLF + ;
                      "Aplicado a facturas:  " + AllTrim( Transform( nAplicado, "999,999,999.99" ) ) + CRLF + ;
                      "Diferencia:           " + AllTrim( Transform( nTotalNC - nAplicado, "999,999,999.99" ) ) + CRLF + CRLF + ;
                      "Corríjala con Editar y Documentos relacionados antes de timbrar.", ;
                      "Nota de Crédito" )
             oSQLPagos:End()
             oSQLPagos:= NIL
             RETURN .F.
          ENDIF
       ENDIF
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
         ::SetFocus(.T.)
         RETURN .F.
      ENDIF
   ENDIF
   lTimbrado := .F.
   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      IF Empty(::oSQLHistorico:nom_cliente)
         AvisoGrande("POR ALGUNA RAZON SE PERDIO EL NOMBRE DEL CLIENTE EN LA FACTURA..")
         ::SetFocus(.T.)
         RETURN .F.
      ENDIF
      // Receptor completo antes de armar el XML: si al CFDI le falta regimen,
      // CP o nombre se toman del catalogo (en un REP, o de la factura
      // relacionada). Sin ellos el PAC rechaza (falta RegimenFiscalReceptor).
      cErrorRec := ""
      IF ! CompletarReceptorCFDI( ::oSQLHistorico:folio_factura, ::oSQLHistorico:fecha_factura, @cErrorRec )
         AvisoGrande( cErrorRec + CRLF + "No se timbró. Corrija el catálogo de clientes y vuelva a intentar.", ;
                  "Timbrar CFDI" )
         ::SetFocus(.T.)
         RETURN .F.
      ENDIF
      ::oSQLHistorico:RefreshCurrent()
      // Control de credito en BLOQUEO: una factura PPD sin autorizacion no se
      // timbra (el encabezado ya existe desde la captura aunque no se acepto).
      IF SIA_Txt( ::oSQLHistorico:tipo_comprobante ) == "I" .AND. SIA_Txt( ::oSQLHistorico:metodo_pago ) == "PPD"
         IF ! ControlCreditoDocumento( "FACTURA", ::oSQLHistorico:folio_factura, ::oSQLHistorico:fecha_factura, ;
                                       ::oSQLHistorico:id_cliente, ::oSQLHistorico:rfc_cliente, ;
                                       ::oSQLHistorico:total, .T. )
            ::SetFocus(.T.)
            RETURN .F.
         ENDIF
      ENDIF
      IF ! ::lTimbrarSinPreguntar .AND. ! SIA_ConfirmarTimbrado( ::oSQLHistorico )
            ::SetFocus(.T.)
            RETURN .F.
       ENDIF
       ::oTimerCount:Stop()
       lCodigoPostal:= .F.
       Wait_On("Timbrando Factura.. Por Favor Espere..","CFDI Oregano")
       IF ::oSQLHistorico:rfc_cliente == "XAXX010101000"
          IF !Empty(::oSQLHistorico:codpos_cliente) .AND. ;
             ::oSQLHistorico:codpos_cliente!=NIL
             IF ::oSQLHistorico:codpos_cliente=='0'
                lCodigoPostal:= .T.
             ENDIF
          ELSE
             lCodigoPostal:= .T.
          ENDIF
          IF lCodigoPostal
             cSQLQuery:= "UPDATE facturas_historico "+;
                         "SET codpos_cliente='"+::oSQLEmpresas:loc_expedicion+"' WHERE "+;
                         "folio_factura='" + ::oSQLHistorico:folio_factura       +"' AND "+;
                         "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) +"'"
             AppData:oMySQLMain:Execute(cSQLQuery)
             ::oSQLHistorico:Refresh()
          ENDIF
       ENDIF
       /* credenciales de timbrado */
       // Regla unica de PAC (TimbrarConPAC, TOreganoXML.prg): sw-sapiens -> SW; otro -> VirtualXML.
       // La ventana "Timbrado exitoso" pregunta si quiere ver el PDF.
       TimbradoPreguntarPDF()
       lTimbrado:= TimbrarConPAC( Self, {|| VXML_CFDI( Self ) } )
       lVerPDF  := TimbradoVerPDF()
       IF lTimbrado

          // Aviso mientras se actualiza CxC y se arma el PDF: despues del
          // mensaje de timbrado la pantalla se quedaba unos segundos sin aviso.
          Wait_On( "Timbrado. Actualizando Cuentas por Cobrar y generando el PDF..." )

          ::oSQLHistorico:RefreshCurrent()

          // Cargo de CxC primero: un error en lo siguiente no debe dejar la
          // factura timbrada sin su cargo.
          ::GenerarCargoCxC()

          // Liga administrativa CxC.
          // Nunca genera movimientos financieros.
          ::ActualizarPagoCxCTimbrado()

          // Nota de credito: abono en CxC por lo aplicado a cada factura
          // relacionada (ModCxCUtilidades.prg). No duplica si se repite.
          IF AllTrim( hb_ValToStr( ::oSQLHistorico:tipo_comprobante ) ) == "E"
             AplicarNotaCreditoCxC( ::oSQLHistorico:folio_factura, ::oSQLHistorico:fecha_factura, .T. )
          ENDIF

          // Factura de ingreso: remisiones del mismo ticket de SIA quedan FACTURADAS
          // y su cargo en CxC se cierra si no tiene abonos (ModRemisionFactura.prg).
          IF AllTrim( hb_ValToStr( ::oSQLHistorico:tipo_comprobante ) ) == "I"
             LigarRemisionesFactura( ::oSQLHistorico:uuid, .T. )
          ENDIF

          // El archivo PDF se genera siempre; solo se abre si lo pidio.
          ::Generar_PDF( NIL, lVerPDF )

       ENDIF
       oSQLRecno:= NIL
       ::oTimerCount:Enable()
   ELSE
       AvisoGrande("FACTURA TIMBRADA..","OreganoSoft")
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD PDF_VirtualXML( oSender ) CLASS TFormFacturaSIA
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError,cSQLQuery,nConFolio

   // Trabajar sobre la factura seleccionada en la pestana activa.
   IF ! ::FacturaEnHistorico()
      RETURN NIL
   ENDIF

   cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
   cFileXML:= cDirXML + "\" +;
              AllTrim( ::oSQLEmpresas:NIF ) + ;
              SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
   lUUid:= .F.
   IF !hb_FileExists(cFileXML)
      AvisoGrande( "El Archivo XML: "+ CRLF+ cFileXML+ CRLF+ "NO EXISTE!!", "Oregano Software" )
      ::SetFocus(.T.)
      RETURN NIL
   ENDIF
   WITH OBJECT TPDF_Basico():Create()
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
      IF ::oSQLHistorico:folio_venta!= NIL
         IF !Empty(::oSQLHistorico:folio_venta)
            :cFolioTicket:= ::oSQLHistorico:folio_venta
         ENDIF
      ENDIF
      IF :ImprimeFactura()
         :End( .F. )
      ENDIF
      IF HB_ISPOINTER( :pPdf )
         HPDF_Free( :pPdf )
      ENDIF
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
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasModDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect ) CLASS TFormFacturaSIA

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
      IF ::oSQLHistorico:tipo_comprobante == "P"
         cValue:= ""
         nImage:= 12
      ENDIF
   ENDIF
   // Rojo = cancelado, naranja = cancelacion en proceso (OreganoCancelar).
   IF CfdiColorCancelacion( ::oSQLHistorico ) != NIL
      nClrText:= CfdiColorCancelacion( ::oSQLHistorico )
   ELSE
      IF ::oSQLHistorico:forma_pago     == "01" // efectivo
         nClrText:= clBlack
      ELSEIF ::oSQLHistorico:forma_pago == "03" // Transf
         nClrText:= 0xFF2020
      ELSEIF ::oSQLHistorico:forma_pago == "04" // Credito
         nClrText:= 0x007500
      ELSEIF ::oSQLHistorico:forma_pago == "28" // Debito
         nClrText:= 0x919100
      ELSEIF ::oSQLHistorico:forma_pago == "99" // Por Definir
         nClrText:= clNavy
      ELSE
        nClrText:= 0x003C77  // Por Definir
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasModContextMenu( oSender, nX, nY, oCol, nIndex ) CLASS TFormFacturaSIA

   oSender:Showpopupmenu( ::oPM_BrowseMain, nX, nY )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasModChange( oSender, lRowChanged ) CLASS TFormFacturaSIA

   // En captura (Nuevo hace AddNew y la lista cambia de renglon) el timer
   // queda apagado; ver TimerCountTimer.
   IF ::oFolderPage2:lEnabled
      RETURN Nil
   ENDIF

   IF ::oBrwFacturasMod:oDataSet:RecCount() == 1 .OR. lRowChanged
      ::oTimerCount:Enable()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormDestroy( oSender ) CLASS TFormFacturaSIA

   ::oFontBrw:End()

RETURN Nil

//------------------------------------------------------------------------------
FUNCTION RecalcularDecimales(Self)
/*-----------------------------------------------------------------------------------------------*/
   LOCAL nIva,nSumatoria,nImporteIVA,nSubTotal,nDescuento,nISR,nImporte,nImporteConDescto,lActualizar
   LOCAL nImporteSinIVA,nTotal,nSubTotalDescto,nPrecio,nPrecioSinIVA,nPrecioConDescto
   LOCAL nSubTotSinIVA,cImporte,cEntero,cDecimal,cSubTotal,nIvaImporte,nImpDescto,nSubTotSinDescto

   lActualizar      := .F.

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

         nPrecioConDescto:= 0
         IF ::oSQLDetalleMain:descuento>0
            IF ::oSQLDetalleMain:descto1>1
               nDescuento:= nPrecioSinIVA * (::oSQLDetalleMain:descto1/100)
               nPrecioConDescto:= nPrecioSinIVA - nDescuento
            ELSE
               nPrecioConDescto:= nPrecioSinIVA * ::oSQLDetalleMain:descuento
            ENDIF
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
METHOD BrwFacturasModDblClick( oSender, nKeyFlags, oCol, nIndex ) CLASS TFormFacturaSIA

   ::Editar_Factura()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFechaHoraClick( oSender ) CLASS TFormFacturaSIA

   ::EditarFechaHora()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnRizeTotalesClick( oSender ) CLASS TFormFacturaSIA

   WITH OBJECT TFormSubTotales():New()
      :oNE_Sumatoria:Value    := ::oNE_Sumatoria:Value
      :oNE_PorCienDescto:Value:= 0 // ::oNE_PorCienDescto:Value
      :oNE_ImporteDescuento:Value:= ::oNE_ImporteDescuento:Value
      :oNE_SubDescuento:Value:= ::oNE_SubDescuento:Value
      :oNE_PorCienIVA:Value  := ::oNE_PorCienIVA:Value
      :oNE_ImporteIVA:Value  := ::oNE_ImporteIVA:Value
      :oNE_SubIVA:Value      := ::oNE_SubIVA:Value
      :oNE_TotalGeneral:Value:= ::oNE_TotalGeneral:Value
      :ShowModal()
      IF :nModalResult == mrOK
         ::oBV_Totales:Redraw()
      ENDIF
      :End()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ActualizarFacturaDePago( oSender ) CLASS TFormFacturaSIA
  LOCAL nSumatoria,nIva,oSQLPagos,nIvaRetenido,nIsrRetenido,cSQLQuery,nIsr,nTotal,cUUID
  LOCAL aPagos,aDocs,nTotSinIVA,nTotalIVA

  nSumatoria:= 0
  nIva:= 0
  nIvaRetenido:= 0
  nIsr:= 0
  nIsrRetenido:= 0
  nTotal:= 0

  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
  oSQLPagos:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLPagos:nCursorLocation:= adUseClient
  oSQLPagos:nCursorType:= adOpenDynamic
  oSQLPagos:nLockType:= adLockOptimistic
  oSQLPagos:Open()

  IF oSQLPagos:RecCount() > 0
     cSQLQuery:= "SELECT folio_interno,"+;
                 "uuid,"+;
                 "subtotal_pago,"+;
                 "iva_pago,"+;
                 "importe_pago,"+;
                 "subtotal_iva,"+;
                 "isr_retenido FROM det_complemento_pagos WHERE "+;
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
           ::oNE_ImporteISRmain:Value := 0
           FOR EACH aDocs IN ::oBrwDoctosRel:aArrayData
              ::oNE_SubTotalSIA:Value+= aDocs[6]
              ::oNE_IVAsia:Value     += aDocs[4]
              ::oNE_ImporteISRmain:Value += aDocs[7]
              ::oNE_TotalSIA:Value   += aDocs[5]
           NEXT
        ENDIF
     ENDIF
     cSQLQuery:= "DELETE FROM facturas_detalle WHERE "+;
                 "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                 "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
     AppData:oMySQLMain:Execute( cSQLQuery )
     ::oSQLDetalleMain:Refresh()
     oSQLPagos:GoTop()
     DO WHILE !oSQLPagos:EoF()
        IF oSQLPagos:subtotal_iva==0 .OR. oSQLPagos:iva_pago==0
           nTotSinIVA:= oSQLPagos:importe_pago / 1.16
           nTotalIVA := oSQLPagos:importe_pago - nTotSinIVA
           oSQLPagos:Edit()
           oSQLPagos:subtotal_iva:= nTotSinIVA
           oSQLPagos:iva_pago    := nTotalIVA
           oSQLPagos:iva_porciento:= 16
           oSQLPagos:UpDate()
        ENDIF
        IF oSQLPagos:uuid==NIL .OR. Empty(oSQLPagos:uuid)
           cSQLQuery:= "SELECT uuid FROM facturas_historico WHERE folio_factura='"+oSQLPagos:folio_interno+"'"
           cUUID:= AppData:oMySQLMain:QueryValue( cSQLQuery )
           IF cUUID!=NIL .AND. !Empty(cUUID)
              oSQLPagos:Edit()
              oSQLPagos:uuid:= cUUID
              oSQLPagos:UpDate()
           ENDIF
        ELSE
           cSQLQuery:= "SELECT uuid FROM facturas_historico WHERE folio_factura='"+oSQLPagos:folio_interno+"'"
           cUUID:= AppData:oMySQLMain:QueryValue( cSQLQuery )
           IF cUUID!=NIL .and. !Empty(cUUID)
              IF AllTrim(cUUID) != AllTrim(oSQLPagos:uuid)
                 oSQLPagos:Edit()
                 oSQLPagos:uuid:= AllTrim(cUUID)
                 oSQLPagos:UpDate()
              ENDIF
           ENDIF
        ENDIF
        nSumatoria  += oSQLPagos:subtotal_iva
        nIva        += oSQLPagos:iva_pago
        nIvaRetenido+= oSQLPagos:iva_retenido
        nIsrRetenido+= oSQLPagos:isr_retenido
        nTotal      += oSQLPagos:importe_pago
        oSQLPagos:Skip()
     ENDDO
     oSQLPagos:= NIL
     IF ::oSQLDetalleMain:AddNew()
        ::oSQLDetalleMain:id_empresa:= AppData:cIDCompany
        ::oSQLDetalleMain:folio_factura:= ::oSQLHistorico:folio_factura
        ::oSQLDetalleMain:fecha_factura:= ::oSQLHistorico:fecha_factura

        ::oSQLDetalleMain:id_item:= "ACT01"
        ::oSQLDetalleMain:nom_item:= "Pago"
        ::oSQLDetalleMain:unidad:= "act"
        ::oSQLDetalleMain:tipo_iva:= "IVA incluido"
        ::oSQLDetalleMain:cantidad:= 1
        ::oSQLDetalleMain:unidad_sat:= "ACT"
        ::oSQLDetalleMain:clave_sat:= "84111506"

        ::oSQLDetalleMain:precio:= nSumatoria
        ::oSQLDetalleMain:precio_iva:= nSumatoria
        ::oSQLDetalleMain:precio_descto:= 0
        ::oSQLDetalleMain:descto1:= 0
        ::oSQLDetalleMain:descuento:= 0
        ::oSQLDetalleMain:subtotal_descuentos:= 0
        ::oSQLDetalleMain:subtotal:= nSumatoria
        ::oSQLDetalleMain:subtotal_coniva:= nSumatoria
        ::oSQLDetalleMain:iva_porciento:= 16
        ::oSQLDetalleMain:iva_importe:= nIva
        ::oSQLDetalleMain:iva_retenido:= nIvaRetenido
        ::oSQLDetalleMain:isr_retenido:= nIsrRetenido
        ::oSQLDetalleMain:total:= nTotal
        ::oSQLDetalleMain:Update()
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUpDatePagosClick( oSender ) CLASS TFormFacturaSIA

   IF MsgBoxOG("Actualizar Pagos","Este preceso revisara y actualizará los datos erroneos de pagos","","YESNO")
      Wait_On("Actualizando Complementos de Pago","Complementos de Pago")
      ::ActualizarFacturaDePago()
      Wait_Off()
      ::Enable()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUpDatePagosDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormFacturaSIA
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column1GetData( oSender, Value, nImage ) CLASS TFormFacturaSIA
   IF ValType(Value)=="C"
      DO CASE
      CASE Value == "P"; nImage := 1; Value := ""
      CASE Value == "T"; nImage := 2; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      ENDCASE
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column2GetData( oSender, Value, nImage ) CLASS TFormFacturaSIA

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column3GetData( oSender, Value, nImage ) CLASS TFormFacturaSIA

   DO CASE
   CASE Value == "S"; nImage := 6; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column13GetData( oSender, Value, nImage ) CLASS TFormFacturaSIA
   DO CASE
   CASE Value == "I"; Value := "Ingreso"
   CASE Value == "E"; Value := "Egreso"
   CASE Value == "T"; Value := "Traslado"
   CASE Value == "N"; Value := "Nómina"
   CASE Value == "P"; Value := "Pago"
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturaSIA

   // Lista de Facturas filtradas: igual que Editar (ubica en la pestana 1 la
   // factura seleccionada aqui y la edita; timbrada: su PDF).
   ::Editar_Factura()

RETURN NIL

//------------------------------------------------------------------------------
METHOD DBBrowse2Column13DrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormFacturaSIA

  IF !lHighLite
     IF ::oSQLFiltro:estatus == "X"
        nClrPane:= 0xB9CBD2
        nClrText:= ClrCancelado()
     ELSE
        IF ::oSQLFiltro:forma_pago == "01"     // efectivo
           nClrText:= clBlack
        ELSEIF ::oSQLFiltro:forma_pago == "03" // Transf
           nClrText:= clBlue
        ELSEIF ::oSQLFiltro:forma_pago == "04" // Credito
           nClrText:= 0x007500
        ELSEIF ::oSQLFiltro:forma_pago == "28" // Debito
          nClrText:= 0x509F00
        ELSE
          nClrText:= 0x004080                   // Por Definir
        ENDIF
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Columnas de los browses de facturas: todas las de facturas_historico MENOS las
// pesadas (XML timbrado, cadenas, sellos, certificados, acuse: varios KB por
// factura que el browse no muestra). Con lCatClien (por omision) agrega
// catclien.* como antes. La lista sale de information_schema una vez por
// pantalla. Las pesadas se leen por folio con ::CamposPesados() donde se usan.
// Igual que Rozep (ffb79dd).
//------------------------------------------------------------------------------
METHOD ColsHistorico( lCatClien ) CLASS TFormFacturaSIA
   LOCAL aCols, aC, cRel

   DEFAULT lCatClien TO .T.

   // Columna "Rel." (docs_rel): cuantos documentos relacionados tiene cada CFDI.
   IF Empty( ::cColDocsRel )
      ::cColDocsRel := SIA_ColDocsRel()
   ENDIF
   cRel := "," + ::cColDocsRel

   IF Empty( ::cColsHistorico )
      aCols := AppData:oMySQLMain:QueryArray( ;
                  "SELECT COLUMN_NAME FROM information_schema.COLUMNS " + ;
                  "WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='facturas_historico' " + ;
                  "AND COLUMN_NAME NOT IN ('xml_pac','cadena_original','cadena_timbre','sello_cfdi'," + ;
                  "'sello_timbre','certificado_cfdi','certificado_sat','acuse_sat') " + ;
                  "ORDER BY ORDINAL_POSITION" )
      IF HB_ISARRAY( aCols ) .AND. Len( aCols ) > 0
         FOR EACH aC IN aCols
            ::cColsHistorico += IIF( Empty( ::cColsHistorico ), "", "," ) + "master.`" + hb_ValToStr( aC[ 1 ] ) + "`"
         NEXT
      ELSE
         // Sin information_schema: como antes.
         RETURN "master.*" + cRel + IIF( lCatClien, ",catclien.*", "" )
      ENDIF
   ENDIF

RETURN ::cColsHistorico + cRel + IIF( lCatClien, ",catclien.*", "" )

//------------------------------------------------------------------------------
// Columna calculada docs_rel para las listas de facturas (alias master): CFDI
// distintos en det_complemento_pagos con el folio de la factura (NC, REP e
// ingresos relacionados). Las dos tablas tienen cotejamiento distinto: el folio
// se convierte al de det_complemento_pagos para no marcar el error 1267 y usar
// su indice (id_empresa, folio_factura). No se graba: Xailer solo actualiza
// columnas de facturas_historico. Si no se puede armar, va en 0.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_ColDocsRel()
   LOCAL aCol, cCharset, cCollation

   aCol := AppData:oMySQLMain:QueryArray( ;
              "SELECT CHARACTER_SET_NAME, COLLATION_NAME FROM information_schema.COLUMNS " + ;
              "WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='det_complemento_pagos' " + ;
              "AND COLUMN_NAME='folio_factura'" )
   IF HB_ISARRAY( aCol ) .AND. Len( aCol ) > 0
      cCharset   := SIA_Txt( aCol[ 1 ][ 1 ] )
      cCollation := SIA_Txt( aCol[ 1 ][ 2 ] )
   ENDIF
   IF Empty( cCharset ) .OR. Empty( cCollation )
      RETURN "0 AS docs_rel"
   ENDIF

RETURN "( SELECT COUNT(DISTINCT NULLIF(rel.uuid,'')) FROM det_complemento_pagos rel " + ;
       "WHERE rel.id_empresa='" + AppData:cIDCompany + "' AND rel.folio_factura=" + ;
       "CONVERT(master.folio_factura USING " + cCharset + ") COLLATE " + cCollation + " ) AS docs_rel"

//------------------------------------------------------------------------------
// Columnas pesadas de la factura actual de oDS (por omision oSQLHistorico),
// leidas por empresa y folio. xml_pac via HEX para recibir los bytes tal cual.
// Valores NIL si no hay registro.
//------------------------------------------------------------------------------
METHOD CamposPesados( oDS ) CLASS TFormFacturaSIA
   LOCAL hP := { "xml_pac" => NIL, "cadena_original" => NIL, "cadena_timbre" => NIL, ;
                 "sello_cfdi" => NIL, "sello_timbre" => NIL, "certificado_cfdi" => NIL, ;
                 "certificado_sat" => NIL, "acuse_sat" => NIL }
   LOCAL aF, cK

   DEFAULT oDS TO ::oSQLHistorico

   aF := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT HEX(xml_pac) AS xml_pac_hex, cadena_original, cadena_timbre, sello_cfdi, " + ;
            "sello_timbre, certificado_cfdi, certificado_sat, acuse_sat " + ;
            "FROM facturas_historico WHERE id_empresa=? AND folio_factura=? LIMIT 1", ;
            oDS:id_empresa, oDS:folio_factura ) )
   IF HB_ISARRAY( aF ) .AND. Len( aF ) > 0
      FOR EACH cK IN hb_HKeys( hP )
         IF cK == "xml_pac"
            hP[ cK ] := HB_HGetDef( aF[ 1 ], "xml_pac_hex", NIL )
            IF HB_ISCHAR( hP[ cK ] )
               hP[ cK ] := hb_HexToStr( hP[ cK ] )
            ENDIF
         ELSE
            hP[ cK ] := HB_HGetDef( aF[ 1 ], cK, NIL )
         ENDIF
      NEXT
   ENDIF

RETURN hP
//------------------------------------------------------------------------------
// Autorizacion de CxC de esta ventana de SIA (pestana Cobranza PPD, sus botones
// y el menu contextual). Primero la licencia, luego la contrasena. Vale mientras
// la ventana este abierta y se use: a los 10 minutos sin uso se vence y se pide
// de nuevo. No se comparte con el menu de CxC, que pide la suya.
//------------------------------------------------------------------------------
METHOD AutorizarCxC() CLASS TFormFacturaSIA

   IF ! CxCHabilitado()
      RETURN .F.
   ENDIF

   IF ::tAccesoCxC != NIL .AND. ( hb_DateTime() - ::tAccesoCxC ) * 86400 < 600
      ::tAccesoCxC := hb_DateTime()
      RETURN .T.
   ENDIF

   ::tAccesoCxC := NIL
   IF ! CxCValidarAcceso()
      RETURN .F.
   ENDIF
   ::tAccesoCxC := hb_DateTime()

RETURN .T.

//------------------------------------------------------------------------------
METHOD TF_BrowsesChange( oSender, nIndex, nFromTab ) CLASS TFormFacturaSIA

  // Cobranza PPD: licencia y contrasena de CxC de esta ventana (AutorizarCxC).
  // Si no, se regresa a la pestana anterior.
  IF nIndex == 3
     IF ! ::AutorizarCxC()
        ::oTF_Browses:nIndex := IIF( HB_ISNUMERIC( nFromTab ) .AND. nFromTab >= 1 .AND. nFromTab <= 2, nFromTab, 1 )
        RETURN Nil
     ENDIF
  ENDIF

  // La barra de fechas y botones (oBevel60) trabaja con las pestanas 1 y 2;
  // desde la cobranza actuaria sobre la factura de la pestana 1, que no se ve.
  IF nIndex==3
     ::oBevel60:Hide()
     IF ::oBV_BarraFact != NIL
        ::oBV_BarraFact:Hide()
     ENDIF
  ELSE
     ::oBevel60:Show()
     IF ::oBV_BarraFact != NIL
        ::oBV_BarraFact:Show()
     ENDIF
  ENDIF

  IF nIndex==1
     IF !::oBevel1:lEnabled
        ::oBevel1:lEnabled:= .T.
     ENDIF
     ::oTimerFilter:Stop()
     ::oTimerCount:Enable()    // el panel muestra la factura de esta pestana
     ::oSplitter1:Show()
     ::oBV_UUIDMain:Show()
     ::oTF_Browses:nAlign:= alLEFT
     ::oTF_Browses:nWidth:= 900
  ELSEIF nIndex==2
     ::oTimerCount:Stop()
     ::oTimerFilter:Enable()   // el panel muestra la factura filtrada
  ELSEIF nIndex==3
     ::oSplitter1:Hide()
     ::oBV_UUIDMain:Hide()
     ::oTF_Browses:nAlign:= alCLIENT
     // Cobranza PPD (ModCobranzaPPD.prg). La pestana solo se ve con Cuentas por
     // Cobrar (FormInitialize).
     ::lCobranzaPPD:= .T.
     IF ::oCobranzaPPD == NIL
        ::oCobranzaPPD:= TCobranzaPPD():New( ::oTFP_FacturasPPD, Self )
     ENDIF
     ::oCobranzaPPD:Show()
     ::oCobranzaPPD:Cargar()
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasFiltroChange( oSender, lBookMarkChanged ) CLASS TFormFacturaSIA
  IF ::oSQLFiltro:RecCount()==1 .OR. lBookMarkChanged
     ::oTimerFilter:Enable()
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerFilterTimer( oSender ) CLASS TFormFacturaSIA
   LOCAL nIva,nSumatoria,nImporteIVA,nSubTotal,nDescuentos,nISR,nImporte,nImporteConDescto
   LOCAL cSQLQuery

   ::oTimerFilter:Stop()

   IF ! PingSesionBD()
      RETURN NIL
   ENDIF

   IF ::oSQLFiltro:RecCount()==0
      ::LimpiarPanelFactura()
      RETURN NIL
   ENDIF

   cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                "FROM facturas_detalle AS detalle " + ;
                "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                "WHERE "+;
                "detalle.id_empresa='"    + ::oSQLFiltro:id_empresa + "' AND " + ;
                "detalle.folio_factura='" + ::oSQLFiltro:folio_factura + "' AND "+;
                "detalle.fecha_factura='" + DToS(::oSQLFiltro:fecha_factura) + "'"
   WITH OBJECT ::oSQLDetalleMain
        :oDataSource:= AppData:oMySQLMain
        :cSelect := cSQLQuery
        :Close()
        :lOpen := .T.
        IF !:lOpen
           :Close()
           AvisoGrande( "No se puede abrir DETALLES" )
        ENDIF
        :SaveState(.T.) // B00006232
   END WITH
   ::oNE_SubTotalSIA:Value := 0
   ::oNE_DescuentoSIA:Value:= 0
   ::oNE_IVASIA:Value      := 0
   ::oNE_TotalSIA:Value    := 0
   ::oNE_ImporteISRmain:Value:= 0
   ::oNE_FechaDeVenta:Value:= 0
   ::oNE_FolioDeVenta:Value:= 0
   ::oNE_TotalTicket:Value := 0
   ::oNE_SumaMenosDescto:Value:= 0
   nIva := 0
   nSumatoria:= 0
   nImporteIVA:= 0
   nSubTotal:= 0
   nDescuentos:= 0
   nISR:= 0
   nImporte:= 0
   nImporteConDescto:= 0
   ::oSQLDetalleMain:GoTop()
   DO WHILE ! ::oSQLDetalleMain:Eof()
      IF ::oSQLDetalleMain:iva_importe > 0
         nIva := ::oSQLDetalleMain:iva_importe
      ELSE
         nIva := 0
      ENDIF
      nISR+= ::oSQLDetalleMain:isr_retenido
      nImporte+=  ( ::oSQLDetalleMain:cantidad * ::oSQLDetalleMain:precio)
      nImporteConDescto+= ( ::oSQLDetalleMain:cantidad * ::oSQLDetalleMain:precio) - ::oSQLDetalleMain:descuento
      IF ::oSQLDetalleMain:iva_importe > 0
         IF ::oSQLDetalleMain:descuento>0
            IF !Empty(::oSQLFiltro:folio_venta) .AND. ::oSQLFiltro:total_venta > 0
               nSumatoria += ::oSQLDetalleMain:subtotal
               nDescuentos+= ::oSQLDetalleMain:descuento
               nSubTotal  += ::oSQLDetalleMain:total
               nImporteIVA+= ::oSQLDetalleMain:iva_importe
            ELSE
               nSumatoria += ::oSQLDetalleMain:subtotal_coniva // _coniva
               nDescuentos+= ::oSQLDetalleMain:descuento
               nSubTotal  += ::oSQLDetalleMain:total
               nImporteIVA+= ::oSQLDetalleMain:iva_importe
            ENDIF
         ELSE
            nSumatoria += ::oSQLDetalleMain:subtotal_coniva
            nSubTotal  += ::oSQLDetalleMain:total
            nImporteIVA+= ::oSQLDetalleMain:iva_importe
         ENDIF
      ELSE
         nSumatoria += ::oSQLDetalleMain:subtotal
         nDescuentos+= ::oSQLDetalleMain:descuento
         nSubTotal  += ::oSQLDetalleMain:total
         nImporteIVA+= ::oSQLDetalleMain:iva_importe
      ENDIF
      ::oSQLDetalleMain:Skip()
   ENDDO
   ::oSQLDetalleMain:RestoreState(.T.)
   IF nDescuentos > 0
      ::oNE_SumaMenosDescto:Value:= nImporteConDescto
   ELSE
      ::oNE_SumaMenosDescto:Value:= 0
   ENDIF
   ::oNE_SubTotalSIA:Value := nSumatoria
   ::oNE_DescuentoSIA:Value:= nDescuentos
   ::oNE_IVASIA:Value      := nImporteIVA
   ::oNE_TotalSIA:Value    := nSubTotal
   ::oNE_ImporteISRmain:Value:= nISR
   ::oNE_FechaDeVenta:Value:= ::oSQLFiltro:fecha_venta
   ::oNE_FolioDeVenta:Value:= SIA_CajaFolio( ::oSQLFiltro )
   ::oNE_TotalTicket:Value := ::oSQLFiltro:total_venta
   ::oNE_SumaMenosDescto:Value:= ::oNE_SubTotalSIA:Value - ::oNE_DescuentoSIA:Value
   // Antes se quedaban los relacionados de la factura de la otra pestana.
   ::CargarDoctosRel( ::oSQLFiltro )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnMayMinClick( oSender ) CLASS TFormFacturaSIA

   WITH OBJECT TFormDescripItems():New()
      :oGroupBox2:cText:= ""
      :oGroupBox1:cText:= "Nombre o Razón Social del Cliente"
      :oMEMO_Nombre:value:= ::oNE_RazonSocial:Value
      :oMEMO_Descripcion:lEnabled:= .F.
      :oMEMO_Nombre:SetFocus(.T.)
      :ShowModal()
      IF :nModalResult == mrOK
         IF !Empty( AllTrim( :oMEMO_Nombre:value ) )
            ::oNE_RazonSocial:Value:= AllTrim( :oMEMO_Nombre:value )
         ENDIF
      ENDIF
      :End()
   END WITH
   ::SetFocus(.t.)
   ::oNE_RazonSocial:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD NE_RazonSocialExit( oSender, oNextCtl ) CLASS TFormFacturaSIA
   IF oNextCtl==::oBtnMayMin
      RETURN .T.
   ENDIF
   ::oED_MetodoDePago:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnXML2SQLClick( oSender ) CLASS TFormFacturaSIA
  LOCAL xVarAuxiliar,aFormaPago,aMetodoPago,nn,nLenPagos,aRegimen,aUsoCFD,aRelacion,cFileXML
  LOCAL nLenRelacion,cSQLQuery,aPeriocidad,aMeses,cEstado,cMunicipio,oSQLcp,HH,hXML,hCFD,cDirXML,cMes_Anio

  IF !PreguntaGrandeNo("ESTE PROCESO ACTUALIZARA EL REGISTRO ACTUAL DE LA FACTURA CON LOS DATOS DEL XML..")
     RETURN .F.
  ENDIF

  cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )
  cDirXML := SetGetDirXML( cMes_Anio )

  cFileXML:= cDirXML + "\" +;
             AllTrim( ::oSQLEmpresas:NIF ) + ;
             SIA_Txt( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

  IF !hb_FileExists( cFileXML )
     AvisoGrande( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
              cFileXML + CRLF + " GENERE el PDF! y despues ENVIE" )
     RETURN .F.
  ENDIF

  HH:= 0

  hXML:= cfdi_xml_cargar( HH, cFileXML )
  if ! cfdi_xml_valido( hXML )
     // MsgStop( "ERROR! No es posible cargar el archivo XML" + CRLF + cFileXML )
     RETURN .F.
  ENDIF

  Wait_On("Actualizando registro de la factura del XML..")
  aPeriocidad:= { "01 Diario", ;
                  "02 Semanal", ;
                  "03 Quincenal", ;
                  "04 Mensual",;
                  "05 Bimestral" }

  aMeses:= { "01 Enero", ;
             "02 Febrero", ;
             "03 Marzo", ;
             "04 Abrl", ;
             "05 Mayo", ;
             "06 Junio", ;
             "07 Julio", ;
             "08 Agosto", ;
             "09 Septiembre", ;
             "10 Octubre", ;
             "11 Noviembre", ;
             "12 Diciembre" }

  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat"
  aUsoCFD:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_regimen,nombre_regimen FROM cat_regimenfiscal"
  aRegimen:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
  aFormaPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
  aMetodoPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  aMetodoPago:= { "PUE Pago en una sola exhibición", ;
                  "PIP Pago inicial y parcialidades", ;
                  "PPD Pago en parcialidades o diferido"}

  aRelacion:= {"01 Nota de crédito de los documentos relacionados", ;
               "02 Nota de débito de los documentos relacionados",;
               "03 Devolución de mercancía sobre facturas o traslados previos", ;
               "04 Sustitución de los CFDI previos", ;
               "05 Traslados de mercancias facturados previamente", ;
               "06 Factura generada por los traslados previos", ;
               "07 CFDI por aplicación de anticipo" }

  hCFD:= InitHASH()

  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "Version" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_version"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "Folio" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_folio_factura"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","UUID" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_uuid"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","FechaTimbrado" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_fecha_timbre"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","NoCertificadoSAT" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_certi_sat"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloCFD" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_sello_sat"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloSAT" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_sello_cfd"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "SubTotal" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_subtotal"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Importe" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_importe_iva"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "Descuento" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_descuento"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "Total" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_total"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "Fecha" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_fecha"]:= xVarAuxiliar
  ENDIF
  nLenPagos:= Len(aFormaPago)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "FormaPago" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_forma_pago"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aFormaPago[nn,1]==xVarAuxiliar
            hCFD["cfdi_forma_pago"]:= aFormaPago[nn,1]+ " " + aFormaPago[nn,2]
         ENDIF
     NEXT nn
  ENDIF
  nLenPagos:= Len(aMetodoPago)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "MetodoPago" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_metodo_pago"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF Left(aMetodoPago[nn],3)==xVarAuxiliar
            hCFD["cfdi_metodo_pago"]:= aMetodoPago[nn]
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "CondicionesDePago" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_condicion_pago"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "NumCtaPago" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_cuenta_pago"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "LugarExpedicion" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_lugar_exp"]:= xVarAuxiliar
     cEstado:= ""
     cMunicipio:= ""
     cSQLQuery:= "SELECT * FROM cat_codpos WHERE id_codpos='"+hCFD["cfdi_lugar_exp"]+"'"
     oSQLcp:= AppData:oMySQLMain:Query(cSQLQuery)
     oSQLcp:nCursorLocation:= adUseClient
     oSQLcp:nCursorType:= adOpenDynamic
     oSQLcp:nLockType:= adLockOptimistic
     oSQLcp:Open()
     IF oSQLcp:RecCount() > 0
        cSQLQuery:= "SELECT nombre_estado FROM cat_estados WHERE "+;
                    "id_estado='"+oSQLcp:id_estado+"'"
        cEstado:= AppData:oMySQLMain:QueryValue(cSQLQuery)
        IF cEstado==NIL
           cEstado:= ""
        ENDIF
        IF !Empty(cEstado)
           cEstado:= Upper(cEstado)
           cSQLQuery:= "SELECT nombre_municipio FROM cat_municipios WHERE "+;
                       "id_estado='"+oSQLcp:id_estado+"' AND "+;
                       "id_municipio='"+oSQLcp:id_municipio+"'"
           cMunicipio:= AppData:oMySQLMain:QueryValue(cSQLQuery)
           IF cMunicipio=NIL
              cMunicipio:= ""
           ENDIF
        ENDIF
        hCFD["cfdi_lugar_exp"]:= hCFD["cfdi_lugar_exp"] + " " + cMunicipio+" " +cEstado
     ENDIF
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante", "TipoDeComprobante" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_comprobante"]:= xVarAuxiliar
  ENDIF
  nLenRelacion:= Len(aRelacion)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:CfdiRelacionados", "TipoRelacion" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_tiporelacion"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenRelacion
         IF Left(aRelacion[nn],2)==xVarAuxiliar
            hCFD["cfdi_tiporelacion"]:= aRelacion[nn]
         ENDIF
     NEXT nn
  ENDIF
  nLenPagos:= Len(aRegimen)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Emisor", "RegimenFiscal" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_regimen"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aRegimen[nn,1]==xVarAuxiliar
            hCFD["cfdi_regimen"]:= aRegimen[nn,1]+" "+hb_utf8tostr( aRegimen[nn,2] )
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Emisor", "Nombre" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_nombre_empresa"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Emisor", "Rfc" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_rfc_empresa"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Receptor", "Nombre" )
  IF !Empty( xVarAuxiliar )
     xVarAuxiliar:= hb_strToUTF8(xVarAuxiliar)
     hCFD["cfdi_nombre_cliente"]:= StrTran(xVarAuxiliar,"&amp;",'&',)
     hCFD["cfdi_nombre_cliente"]:= StrTran(hCFD["cfdi_nombre_cliente"],"&quot;",'"' )
     hCFD["cfdi_nombre_cliente"]:= StrTran(hCFD["cfdi_nombre_cliente"],"&lt;",'<' )
     hCFD["cfdi_nombre_cliente"]:= StrTran(hCFD["cfdi_nombre_cliente"],"&gt;",'>' )
     hCFD["cfdi_nombre_cliente"]:= StrTran(hCFD["cfdi_nombre_cliente"],"&apos;","'" )
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Receptor", "Rfc" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_rfc_cliente"]:= xVarAuxiliar
     xVarAuxiliar:= hb_strToUTF8(xVarAuxiliar)
     hCFD["cfdi_rfc_cliente"]:= StrTran(xVarAuxiliar,"&amp;",'&',)
     hCFD["cfdi_rfc_cliente"]:= StrTran(hCFD["cfdi_rfc_cliente"],"&quot;",'"' )
     hCFD["cfdi_rfc_cliente"]:= StrTran(hCFD["cfdi_rfc_cliente"],"&lt;",'<' )
     hCFD["cfdi_rfc_cliente"]:= StrTran(hCFD["cfdi_rfc_cliente"],"&gt;",'>' )
     hCFD["cfdi_rfc_cliente"]:= StrTran(hCFD["cfdi_rfc_cliente"],"&apos;","'" )
  ENDIF
  nLenPagos:= Len( aUsoCFD )
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Receptor", "UsoCFDI" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_uso_cliente"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aUsoCFD[nn,1]==xVarAuxiliar
            hCFD["cfdi_uso_cliente"]:= aUsoCFD[nn,1]+" "+aUsoCFD[nn,2]
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Receptor", "DomicilioFiscalReceptor" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_codpos_cliente"]:= xVarAuxiliar
  ENDIF
  nLenPagos:= Len(aRegimen)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Receptor", "RegimenFiscalReceptor" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_regimen_cliente"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aRegimen[nn,1]==xVarAuxiliar
            hCFD["cfdi_regimen_cliente"]:= aRegimen[nn,1]+" "+aRegimen[nn,2]
         ENDIF
     NEXT nn
  ENDIF
  nLenPagos:= Len(aPeriocidad)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Periodicidad" )
  IF !Empty( xVarAuxiliar )
     FOR nn:= 1 TO nLenPagos
         IF Left(aPeriocidad[nn],2)==xVarAuxiliar
            hCFD["cfdi_periocidad"]:= Left(aPeriocidad[nn],2)+ " " + ;
                                        SubStr( aPeriocidad[nn],4 )
         ENDIF
     NEXT nn
  ENDIF
  nLenPagos:= Len(aMeses)
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Meses" )
  IF !Empty( xVarAuxiliar )
     FOR nn:= 1 TO nLenPagos
         IF Left(aMeses[nn],2)==xVarAuxiliar
            hCFD["cfdi_meses"]:= Left(aMeses[nn],2)+ " " + ;
                                        SubStr( aMeses[nn],4 )
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Año" )
  IF !Empty(xVarAuxiliar)
     hCFD["cfdi_año"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante","NoCertificado" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_certi_cfd"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Importe" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_iva_retenido"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Importe" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_isr_retenido"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","impuesto" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_impuesto_iva"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo(hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","TipoFactor" )
  IF !Empty( xVarAuxiliar )
     hCFD["cfdi_factor_iva"]:= xVarAuxiliar
  ENDIF
  hCFD["cfdi_cadena_sat"]:= cfdi_cadena_original_sat(hXML )
  hCFD["cfdi_cadena_original"]:= cfdi_cadena_original(hXML )

  GrabarXML2SQL(hXML,hCFD)

  cfdi_destruir( hXML )

  Wait_Off()
  AvisoGrande("Registro actualizado con exito!")

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBloquearClienteClick( oSender ) CLASS TFormFacturaSIA
   LOCAL cBloquear,cRFC,cNombre,cSQLQuery

   WITH OBJECT TFormBloquearRFC():New(Self)
        IF ::oSQLHistorico:RecCount()>0
           :oED_RFC:Value:= ""
           :oED_Nombre:Value:= ""
        ENDIF
        :oED_Nombre:lEnabled := .F.
        :oRM_Bloqueos:nIndex := 0
        :oBtnAceptar:lEnabled:= .F.
        :oED_RFC:SetFocus(.T.)
        :ShowModal()
        IF :nModalResult == mrOK
           cBloquear:= :cBloquear
           cRFC:= :oED_RFC:Value
           cNombre:= :oED_Nombre:Value
        ENDIF
        :End()
        :oParent:End()
   END WITH
   IF cBloquear=="SI"
      cSQLQuery:= "UPDATE cat_clientes SET bloqueado='SI' WHERE nif='" +cRFC +"'"
      IF AppData:oMySqlMain:Execute(cSQLQuery)
         MsgBoxOG( "Clientes", ; // cTexto
                   "RFC.....: "+ cRFC    + CRLF+;  // cMessage
                   "NOMBRE..: "+ cNombre + CRLF,"ha sido BLOQUEADO!!",,,.F.)
      ENDIF
   ELSEIF cBloquear=="NO"
      cSQLQuery:= "UPDATE cat_clientes SET bloqueado='NO' WHERE nif='" +cRFC +"'"
      IF AppData:oMySqlMain:Execute(cSQLQuery)
         MsgBoxOG( "Clientes", ; // cTexto
                   "RFC.....: "+ cRFC    + CRLF+;  // cMessage
                   "NOMBRE..: "+ cNombre + CRLF,"ha sido DES-BLOQUEADO!!",,,.F.)
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnToExcelClick( oSender ) CLASS TFormFacturaSIA

   IF ::oTF_Browses:nIndex==2
      ::oBrwFacturasFiltro:ToExcel()
   ELSE
      ::oBrwFacturasMod:ToExcel()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IVAExit( oSender, oNextCtl ) CLASS TFormFacturaSIA

  IF At("XAXX010",::oED_RFC:value)>0
     ::oED_YearGenerico:lEnabled:= .T.
     ::oCbxPeriocidadGenerico:lEnabled:= .T.
     ::oCbxMesGenerico: lEnabled:= .T.
     ::oED_YearGenerico:Redraw()
     ::oCbxPeriocidadGenerico:Redraw()
     ::oCbxMesGenerico:Redraw()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ChkRelojFacturaGlobalChange( oSender ) CLASS TFormFacturaSIA

  IF oSender:lChecked
     ::oTimerFacturaGlobal:Stop()
     IF ::oED_FechaFacturaGlobal:Value!=Date()
        ::oNE_TimeFacturaGlobal:cTime:= '23:59:45'
        ::oED_FechaNotasVenta:Value:= ::oED_FechaNotasVenta:Value-1
        ::oED_FechaNotasVenta:SetFocus(.T.)
     ENDIF
  ELSE
     ::oTimerFacturaGlobal:Enable()
     ::oNE_TimeFacturaGlobal:cTime:= Time()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerFacturaGlobal( oSender ) CLASS TFormFacturaSIA
   ::oNE_TimeFacturaGlobal:cTime:= Time()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasFiltroContextMenu( oSender, nPosX, nPosY ) CLASS TFormFacturaSIA

   oSender:Showpopupmenu( ::oPM_BrowseMain, nPosX, nPosY )

RETURN Nil

//------------------------------------------------------------------------------
METHOD GenerarCargoCxC( oDS ) CLASS TFormFacturaSIA

   LOCAL cSQLQuery
   LOCAL cUUID
   LOCAL cClaveMovimiento
   LOCAL cMetodoPago
   LOCAL nIdFila
   LOCAL nDiasCredito
   LOCAL nTotal
   LOCAL dFechaVencimiento

   // oDS: lista de donde se toma la factura (por omision oSQLHistorico; desde
   // "Agregar a Cuentas por Cobrar" puede ser la de Facturas filtradas).
   DEFAULT oDS TO ::oSQLHistorico

   // Empresa sin Cuentas por Cobrar: no se toca ninguna tabla de CxC.
   IF ! CxCHabilitado()
      RETURN NIL
   ENDIF

   // -----------------------------------------------------------------
   // CxC solamente se genera para facturas normales PPD.
   // Complementos de Pago y Facturas Globales no generan cargo.
   // -----------------------------------------------------------------
   IF oDS:tipo_cfdi == NIL
      RETURN NIL
   ENDIF

   IF Upper( SIA_Txt( oDS:tipo_cfdi ) ) != "NORMAL"
      RETURN NIL
   ENDIF

   // Nunca hay cargo de una nota de credito (E) ni de un complemento de pago (P),
   // aunque se capturen con metodo PPD.
   IF AllTrim( hb_ValToStr( oDS:tipo_comprobante ) ) == "E" .OR. ;
      AllTrim( hb_ValToStr( oDS:tipo_comprobante ) ) == "P"
      RETURN NIL
   ENDIF

   // -----------------------------------------------------------------
   // Validar método de pago
   // -----------------------------------------------------------------
   IF oDS:metodo_pago == NIL
      RETURN NIL
   ENDIF

   cMetodoPago := Upper( SIA_Txt( oDS:metodo_pago ) )

   IF Left( cMetodoPago, 3 ) != "PPD"
      RETURN NIL
   ENDIF

   // -------------------------------------------------------------------------
   // El CFDI debe estar timbrado y tener UUID
   // -------------------------------------------------------------------------
   IF ValType( oDS:uuid ) != "C"
      RETURN NIL
   ENDIF

   cUUID := SIA_Txt( oDS:uuid )

   IF Empty( cUUID )
      RETURN NIL
   ENDIF

   // -------------------------------------------------------------------------
   // Identificador único del movimiento CxC
   // -------------------------------------------------------------------------
   cClaveMovimiento := "FACTURA|" + cUUID

   // -------------------------------------------------------------------------
   // Segunda protección contra duplicados.
   // MariaDB también lo protege mediante uk_clave_movimiento.
   // -------------------------------------------------------------------------
   cSQLQuery := "SELECT id_fila FROM mov_clientes_detalle " + ;
                "WHERE clave_movimiento=? LIMIT 1"

   cSQLQuery := AppData:oMySqlMain:BuildSQLSt( cSQLQuery, ;
                                              cClaveMovimiento )

   nIdFila := AppData:oMySqlMain:QueryValue( cSQLQuery )

   IF nIdFila != NIL
      RETURN NIL
   ENDIF

   // -------------------------------------------------------------------------
   // Fecha de vencimiento
   // -------------------------------------------------------------------------
   nDiasCredito      := oDS:dias_credito
   IF ValType( nDiasCredito ) != "N"
      nDiasCredito := 0     // NULL: sin esto la suma de la fecha truena despues de timbrar
   ENDIF
   dFechaVencimiento := oDS:fecha_factura + nDiasCredito
   nTotal            := oDS:total

   // -------------------------------------------------------------------------
   // Crear el cargo de CxC
   // -------------------------------------------------------------------------
   cSQLQuery := "INSERT INTO mov_clientes_detalle (" + ;
                "clave_movimiento," + ;
                "id_empresa," + ;
                "id_cliente," + ;
                "rfc_cliente," + ;
                "nombre_cliente," + ;
                "folio_factura," + ;
                "uuid," + ;
                "fecha_factura," + ;
                "forma_pago," + ;
                "dias_credito," + ;
                "id_vendedor," + ;
                "fecha_movimiento," + ;
                "tipo_movimiento," + ;
                "origen," + ;
                "concepto," + ;
                "fecha_vencimiento," + ;
                "importe_cargo," + ;
                "importe_abono," + ;
                "saldo_documento," + ;
                "subtotal," + ;
                "descuento," + ;
                "iva," + ;
                "total," + ;
                "estatus" + ;
                ") VALUES (" + ;
                "?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)"

   cSQLQuery := AppData:oMySqlMain:BuildSQLSt( cSQLQuery, ;
                  cClaveMovimiento, ;
                  oDS:id_empresa, ;
                  oDS:id_cliente, ;
                  oDS:rfc_cliente, ;
                  oDS:nom_cliente, ;
                  oDS:folio_factura, ;
                  cUUID, ;
                  oDS:fecha_factura, ;
                  oDS:forma_pago, ;
                  nDiasCredito, ;
                  oDS:id_vendedor, ;
                  Date(), ;
                  "CARGO", ;
                  "FACTURA", ;
                  "FACTURA " + SIA_Txt( oDS:folio_factura ), ;
                  dFechaVencimiento, ;
                  nTotal, ;                         // importe_cargo
                  0, ;                              // importe_abono
                  nTotal, ;                         // saldo_documento
                  oDS:sumatoria, ;      // subtotal
                  oDS:descuentos, ;     // descuento
                  oDS:iva, ;            // iva
                  nTotal, ;                         // total
                  "PENDIENTE" )                     // estatus

   IF AppData:oMySqlMain:Execute( cSQLQuery )

      // -------------------------------------------------------------------------
      // El cargo quedó grabado correctamente.
      // Ahora reconstruimos el resumen del cliente.
      // -------------------------------------------------------------------------
      ::ActualizarMaestroCxC()

   ELSE

      AvisoGrande( "La factura " + SIA_Txt( oDS:folio_factura ) + " quedó TIMBRADA, " + ;
               "pero NO se pudo crear su cargo en Cuentas por Cobrar." + CRLF + CRLF + ;
               "Anote el folio y avise a sistemas.", "Cuentas por Cobrar" )

   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD RecuperarCFDIPendiente() CLASS TFormFacturaSIA
   LOCAL cMes_Anio
   LOCAL cDirXML
   LOCAL cSerieFactura := ""
   LOCAL cFileXML
   LOCAL lRecuperado    := .F.

   //--------------------------------------------------------------------------
   // Debe existir una factura seleccionada.
   //--------------------------------------------------------------------------
   IF ::oSQLHistorico:RecCount() == 0
      RETURN .F.
   ENDIF

   //--------------------------------------------------------------------------
   // Si ya tiene UUID, esta factura ya está timbrada en MariaDB.
   //--------------------------------------------------------------------------
   IF ::oSQLHistorico:uuid != NIL .AND. ! Empty( ::oSQLHistorico:uuid )
      RETURN .F.
   ENDIF

   //--------------------------------------------------------------------------
   // Construir exactamente la misma carpeta utilizada por VXml_CFDI().
   //--------------------------------------------------------------------------
   cMes_Anio := Upper( CMonth( ::oSQLHistorico:fecha_factura ) ) + "_" + ;
                StrZero( YEAR( ::oSQLHistorico:fecha_factura ), 4 )

   cDirXML := SetGetDirXML( cMes_Anio )

   // Actualmente no se utiliza serie en el nombre del XML.
   cSerieFactura := ""

   //--------------------------------------------------------------------------
   // Mismo nombre utilizado durante el timbrado.
   //--------------------------------------------------------------------------
   cFileXML := cDirXML + "\" + ;
               AllTrim( ::oSQLEmpresas:nif ) + ;
               cSerieFactura + ;
               SIA_Txt( ::oSQLHistorico:folio_factura ) + ;
               ".XML"

   //--------------------------------------------------------------------------
   // UUID vacío por sí solo NO significa que el CFDI haya sido timbrado.
   // Si no existe XML, no hacemos absolutamente nada.
   //--------------------------------------------------------------------------
   IF ! hb_FileExists( cFileXML )
      RETURN .F.
   ENDIF

   //--------------------------------------------------------------------------
   // RecuperarTimbradoXML() además verificará que el XML tenga UUID.
   //--------------------------------------------------------------------------
   lRecuperado := RecuperarTimbradoXML( Self, cFileXML )

   IF ! lRecuperado
      RETURN .F.
   ENDIF

   //--------------------------------------------------------------------------
   // Ya se recuperaron los datos fiscales en facturas_historico.
   //--------------------------------------------------------------------------
   ::oSQLHistorico:RefreshCurrent()

   //--------------------------------------------------------------------------
   // Completar el flujo que quedó interrumpido.
   // Si es PPD genera el cargo; si no corresponde, no lo genera.
   // FACTURA|UUID nos protege además contra duplicados.
   //--------------------------------------------------------------------------
   ::GenerarCargoCxC()

   // Si es un complemento CxC, marcar sus pagos como TIMBRADO.
   // Es idempotente: si ya estaban timbrados con este UUID no hace nada.
   ::ActualizarPagoCxCTimbrado()

   // Nota de credito: abono en CxC (no duplica si ya se aplico).
   IF AllTrim( hb_ValToStr( ::oSQLHistorico:tipo_comprobante ) ) == "E"
      AplicarNotaCreditoCxC( ::oSQLHistorico:folio_factura, ::oSQLHistorico:fecha_factura, .T. )
   ENDIF

   // Factura de ingreso: remisiones del mismo ticket (no duplica si ya se ligaron).
   IF AllTrim( hb_ValToStr( ::oSQLHistorico:tipo_comprobante ) ) == "I"
      LigarRemisionesFactura( ::oSQLHistorico:uuid, .T. )
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD ActualizarMaestroCxC() CLASS TFormFacturaSIA

   LOCAL cIdCliente

   // -------------------------------------------------------------------------
   // El cálculo definitivo del maestro CxC está centralizado en
   // ModCxCUtilidades.prg.
   //
   // De esta forma Facturas, Pagos, Complementos y cancelaciones utilizan
   // exactamente la misma regla financiera:
   //
   //    - CARGOS CANCELADOS no suman.
   //    - ABONOS CANCELADOS no suman.
   //    - El saldo se obtiene de los CARGOS activos.
   //    - El saldo vencido sólo considera CARGOS activos.
   //    - Se conserva íntegro el historial de movimientos.
   // -------------------------------------------------------------------------

   IF ::oSQLHistorico == NIL
      RETURN .F.
   ENDIF

   IF ::oSQLHistorico:id_cliente == NIL
      RETURN .F.
   ENDIF

   cIdCliente := SIA_Txt( ::oSQLHistorico:id_cliente )

   IF Empty( cIdCliente )
      RETURN .F.
   ENDIF

RETURN ActualizarMaestroCxC( cIdCliente )

//------------------------------------------------------------------------------
METHOD BtnVerTotalesBottomClick( oSender ) CLASS TFormFacturaSIA

   ::CambiarTotales()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVerComplementosClick( oSender ) CLASS TFormFacturaSIA

  ::oTimerCount:Stop()
  WITH OBJECT TFormVerComplementoPago():New()
       :oTabsFolder:nIndex:= 1
       :ShowModal()
  END WITH
  ::oTimerCount:Enable()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVerDoctosRelClick( oSender ) CLASS TFormFacturaSIA

   LOCAL oDS

   HB_SYMBOL_UNUSED( oSender )

   // Factura de la pestana activa (Ultimas facturas o Facturas filtradas).
   oDS := ::DatasetActivo()
   IF ! ( oDS == ::oSQLHistorico .OR. oDS == ::oSQLFiltro )
      oDS := ::oSQLHistorico
   ENDIF
   IF ! oDS:lOpen .OR. oDS:RecCount() == 0
      InfoGrande( "Seleccione una factura.", "Documentos relacionados" )
      RETURN NIL
   ENDIF
   SIA_VerDoctosRel( oDS )

RETURN Nil

//------------------------------------------------------------------------------
// Panel de abajo "Documentos Relacionados o Pagos realizados": los de la factura
// actual de oDS (Ultimas facturas o Facturas filtradas).
//------------------------------------------------------------------------------
METHOD CargarDoctosRel( oDS ) CLASS TFormFacturaSIA

   LOCAL aPagos

   aPagos := AppData:oMySQLMain:QueryArray( AppData:oMySQLMain:BuildSQLSt( ;
                "SELECT folio_interno, uuid, subtotal_pago, iva_pago, importe_pago, " + ;
                "subtotal_iva, isr_retenido FROM det_complemento_pagos " + ;
                "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=?", ;
                oDS:id_empresa, oDS:folio_factura, oDS:fecha_factura ) )
   ::oBrwDoctosRel:aArrayData := IIF( HB_ISARRAY( aPagos ), aPagos, {} )
   ::oBrwDoctosRel:Refresh( .T. )

RETURN NIL

//------------------------------------------------------------------------------
// Boton "Ver Doctos": ventana de solo consulta con los documentos relacionados
// de la factura actual de oDS. Un renglon por relacion (la misma factura puede
// ir dos veces: devolucion y descuento). Con pocos se muestra tambien el UUID.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_VerDoctosRel( oDS )

   LOCAL aRel, hRel, aFac, hFac, hFacturas := { => }, hDistintos := { => }, cFolios := ""
   LOCAL aLineas, cTipo, cFolioRel, cUUID, cEtiqueta, cValor, cRel
   LOCAL nImporte, nTotal := 0, nMax, nVistos := 0, lUUID
   LOCAL cTitulo := "Documentos relacionados de " + SIA_Txt( oDS:folio_factura )
   LOCAL aAfecta := {}, cEst, nSaldoCxC
   LOCAL nNCVig := 0, nREPVig := 0, nREPPend := 0, nDifCxC

   cTipo := Upper( SIA_Txt( oDS:tipo_comprobante ) )

   aRel := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT folio_interno, uuid, tipo_relacion_cfdi, num_parcialidad, " + ;
              "importe_pago, importe_aplicado_cxc " + ;
              "FROM det_complemento_pagos WHERE id_empresa=? AND folio_factura=?", ;
              oDS:id_empresa, oDS:folio_factura ) )
   IF ! HB_ISARRAY( aRel )
      AvisoGrande( "No se pudieron leer los documentos relacionados." + CRLF + ;
                   hb_ValToStr( AppData:oMySQLMain:cLastError ), cTitulo )
      RETURN NIL
   ENDIF
   // Al reves: NC, REP y sustituciones que relacionan a ESTE comprobante (su UUID).
   IF ! Empty( SIA_Txt( oDS:uuid ) )
      aAfecta := SIA_DocsQueRelacionan( oDS )
   ENDIF
   IF Len( aRel ) == 0 .AND. Len( aAfecta ) == 0
      InfoGrande( "Este comprobante no tiene documentos relacionados" + CRLF + ;
                  "y ninguna nota de cr" + Chr(233) + "dito, complemento de pago o sustituci" + Chr(243) + "n lo relaciona.", cTitulo )
      RETURN NIL
   ENDIF

   // Datos de las facturas relacionadas, en una sola consulta por folio.
   FOR EACH hRel IN aRel
      cFolioRel := StrTran( StrTran( SIA_Txt( hRel[ "folio_interno" ] ), "\", "" ), "'", "" )
      cUUID := Upper( SIA_Txt( hRel[ "uuid" ] ) )
      IF ! Empty( cUUID )
         hDistintos[ cUUID ] := .T.   // mismo conteo que la columna Rel.
      ENDIF
      IF ! Empty( cFolioRel )
         cFolios += IIF( Empty( cFolios ), "", "," ) + "'" + cFolioRel + "'"
      ENDIF
   NEXT
   IF ! Empty( cFolios )
      aFac := AppData:oMySQLMain:QueryArrayHash( ;
                 "SELECT folio_factura, uuid, fecha_factura, total, estatus FROM facturas_historico " + ;
                 "WHERE id_empresa='" + SIA_Txt( oDS:id_empresa ) + "' AND folio_factura IN (" + cFolios + ")" )
      IF HB_ISARRAY( aFac )
         FOR EACH hFac IN aFac
            hFacturas[ Upper( SIA_Txt( hFac[ "uuid" ] ) ) ] := hFac
         NEXT
      ENDIF
   ENDIF

   aLineas := { { "Cliente", SIA_Txt( oDS:nom_cliente ), "V" }, ;
                { "Total del comprobante", SIA_Num( oDS:total ) } }
   IF Len( aRel ) > 0
      AAdd( aLineas, { "Documentos relacionados", hb_NToS( Len( hDistintos ) ) } )
   ENDIF
   AAdd( aLineas, "" )

   // Renglones de 27 pixeles: los que caben en el monitor (ver ConfCabeTexto).
   nMax  := Max( 5, Int( ( Screen:nHeight - 244 ) / 27 ) - 7 )
   lUUID := ( Len( aRel ) * 2 <= nMax )

   FOR EACH hRel IN aRel
      cUUID    := Upper( SIA_Txt( hRel[ "uuid" ] ) )
      nImporte := SIA_Num( hRel[ "importe_aplicado_cxc" ] )
      IF cTipo == "P" .OR. nImporte == 0
         nImporte := SIA_Num( hRel[ "importe_pago" ] )
      ENDIF
      nTotal += nImporte

      IF nVistos >= nMax
         LOOP
      ENDIF
      nVistos++

      cRel := SIA_Txt( hRel[ "tipo_relacion_cfdi" ] )
      DO CASE
      CASE cTipo == "P" .AND. nImporte > 0
         cRel := "Pago, parc. " + hb_NToS( Int( SIA_Num( hRel[ "num_parcialidad" ] ) ) )
      CASE cRel == "01" ; cRel := "Nota de crédito"
      CASE cRel == "02" ; cRel := "Nota de débito"
      CASE cRel == "03" ; cRel := "Devolución"
      CASE cRel == "04" ; cRel := "Sustitución"
      CASE cRel == "07" ; cRel := "Anticipo"
      CASE ! Empty( cRel ) ; cRel := "Relación " + cRel
      ENDCASE
      cEtiqueta := SIA_Txt( hRel[ "folio_interno" ] )
      cEtiqueta := IIF( Empty( cEtiqueta ), "Sin folio", cEtiqueta ) + IIF( Empty( cRel ), "", "  " + cRel )

      cValor := IIF( nImporte > 0, AllTrim( Transform( nImporte, "999,999,999.99" ) ), "" )
      IF ! Empty( cUUID ) .AND. hb_HHasKey( hFacturas, cUUID )
         hFac   := hFacturas[ cUUID ]
         cValor += IIF( Empty( cValor ), "Total ", " de " ) + ;
                   AllTrim( Transform( SIA_Num( hFac[ "total" ] ), "999,999,999.99" ) )
         IF Upper( SIA_Txt( hFac[ "estatus" ] ) ) == "X"
            cValor += "  CANCELADA"
         ENDIF
      ENDIF
      AAdd( aLineas, { cEtiqueta, cValor, "V" } )
      IF lUUID
         AAdd( aLineas, { "", IIF( Empty( cUUID ), "Sin UUID", cUUID ) } )
      ENDIF
   NEXT

   IF Len( aRel ) > nVistos
      AAdd( aLineas, "Hay " + hb_NToS( Len( aRel ) - nVistos ) + " más: véalos en la lista de abajo." )
   ENDIF
   IF nTotal > 0
      AAdd( aLineas, "" )
      AAdd( aLineas, { "Suma", nTotal, .T. } )
   ENDIF

   // Documentos que afectan a este comprobante (NC, REP, sustitucion).
   IF Len( aAfecta ) > 0
      IF Len( aRel ) > 0
         AAdd( aLineas, "" )
      ENDIF
      AAdd( aLineas, "Lo relacionan (" + hb_NToS( Len( aAfecta ) ) + "):" )
      FOR EACH hRel IN aAfecta
         IF nVistos >= nMax
            LOOP
         ENDIF
         nVistos++
         cRel := SIA_Txt( hRel[ "tipo_relacion_cfdi" ] )
         DO CASE
         CASE Upper( SIA_Txt( hRel[ "tipo_comprobante" ] ) ) == "P"
            cRel := "Pago, parc. " + hb_NToS( Int( SIA_Num( hRel[ "num_parcialidad" ] ) ) )
            nImporte := SIA_Num( hRel[ "importe_pago" ] )
         OTHERWISE
            DO CASE
            CASE cRel == "01" ; cRel := "Nota de cr" + Chr(233) + "dito"
            CASE cRel == "02" ; cRel := "Nota de d" + Chr(233) + "bito"
            CASE cRel == "03" ; cRel := "Devoluci" + Chr(243) + "n"
            CASE cRel == "04" ; cRel := "Sustituci" + Chr(243) + "n"
            CASE cRel == "07" ; cRel := "Anticipo"
            CASE ! Empty( cRel ) ; cRel := "Relaci" + Chr(243) + "n " + cRel
            ENDCASE
            nImporte := SIA_Num( hRel[ "importe_aplicado_cxc" ] )
            IF nImporte == 0
               nImporte := SIA_Num( hRel[ "importe_pago" ] )
            ENDIF
            IF nImporte == 0
               nImporte := SIA_Num( hRel[ "total" ] )
            ENDIF
         ENDCASE
         cEst := Upper( SIA_Txt( hRel[ "estatus" ] ) )
         DO CASE
         CASE cEst == "T" ; cEst := ""
         CASE cEst == "X" .OR. cEst == "C" ; cEst := "  CANCELADA"
         CASE cEst == "P" ; cEst := "  SIN TIMBRAR"
         CASE cEst == "D" ; cEst := "  DESCARTADA"
         CASE ! Empty( cEst ) ; cEst := "  (" + cEst + ")"
         ENDCASE
         cEtiqueta := SIA_Txt( hRel[ "folio_factura" ] ) + "  " + cRel
         cValor := IIF( nImporte > 0, AllTrim( Transform( nImporte, "999,999,999.99" ) ), "" )
         IF HB_ISDATE( hRel[ "fecha_factura" ] )
            cValor += IIF( Empty( cValor ), "", "  " ) + DToC( hRel[ "fecha_factura" ] )
         ENDIF
         AAdd( aLineas, { cEtiqueta, cValor + cEst, "V" } )
      NEXT
      IF nVistos >= nMax
         AAdd( aLineas, "(Hay m" + Chr(225) + "s; no caben en la pantalla.)" )
      ENDIF

      // Resumen de una factura de ingreso: NC y pagos timbrados (vigentes).
      IF cTipo == "I" .OR. Empty( cTipo )
         FOR EACH hRel IN aAfecta
            IF Upper( SIA_Txt( hRel[ "estatus" ] ) ) == "P" .AND. ;
               Upper( SIA_Txt( hRel[ "tipo_comprobante" ] ) ) == "P"
               nREPPend += SIA_Num( hRel[ "importe_pago" ] )
            ENDIF
            IF ! ( Upper( SIA_Txt( hRel[ "estatus" ] ) ) == "T" )
               LOOP
            ENDIF
            DO CASE
            CASE Upper( SIA_Txt( hRel[ "tipo_comprobante" ] ) ) == "P"
               nREPVig += SIA_Num( hRel[ "importe_pago" ] )
            CASE Upper( SIA_Txt( hRel[ "tipo_comprobante" ] ) ) == "E"
               nImporte := SIA_Num( hRel[ "importe_aplicado_cxc" ] )
               IF nImporte == 0
                  nImporte := SIA_Num( hRel[ "importe_pago" ] )
               ENDIF
               nNCVig += nImporte
            ENDCASE
         NEXT
         IF nNCVig > 0 .OR. nREPVig > 0
            AAdd( aLineas, "" )
            IF nNCVig > 0
               AAdd( aLineas, { "Notas de cr" + Chr(233) + "dito timbradas", nNCVig } )
            ENDIF
            IF nREPVig > 0
               AAdd( aLineas, { "Pagado en complementos timbrados", nREPVig } )
            ENDIF
            AAdd( aLineas, { "Total - NC - pagos", Round( SIA_Num( oDS:total ) - nNCVig - nREPVig, 2 ), .T. } )
         ENDIF
      ENDIF
   ENDIF

   // Saldo en Cuentas por Cobrar (factura PPD con cargo).
   IF ! Empty( SIA_Txt( oDS:uuid ) )
      nSaldoCxC := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                      "SELECT saldo_documento FROM mov_clientes_detalle WHERE id_empresa=? AND uuid=? " + ;
                      "AND tipo_movimiento='CARGO' AND COALESCE(estatus,'')<>'CANCELADO' ORDER BY id_fila DESC LIMIT 1", ;
                      oDS:id_empresa, SIA_Txt( oDS:uuid ) ) )
      IF nSaldoCxC != NIL
         AAdd( aLineas, "" )
         AAdd( aLineas, { "Saldo en Cuentas por Cobrar", SIA_Num( nSaldoCxC ), .T. } )
         // Factura PPD: lo fiscal (total - NC - pagos, contando los complementos
         // sin timbrar, que CxC ya resto al registrar el pago) contra el saldo.
         IF cTipo == "I" .OR. Empty( cTipo )
            nDifCxC := Round( SIA_Num( oDS:total ) - nNCVig - nREPVig - nREPPend - SIA_Num( nSaldoCxC ), 2 )
            IF nREPPend > 0
               AAdd( aLineas, { "Pagos con complemento sin timbrar", nREPPend } )
            ENDIF
            IF Abs( nDifCxC ) >= 0.01
               AAdd( aLineas, { "No coincide con CxC por " + AllTrim( Transform( nDifCxC, "999,999,999.99" ) ) + ;
                                ". Puede ser un pago liquidado sin complemento; si no, revisar.", NIL, "A" } )
            ENDIF
         ENDIF
      ENDIF
   ENDIF

   ResultadoAccion( cTitulo, aLineas )

RETURN NIL

//------------------------------------------------------------------------------
// Documentos (NC, REP, sustituciones) que relacionan al comprobante de oDS por
// su UUID, con tipo, estatus, fecha y total de cada uno. Sin JOIN: las tablas
// pueden tener collations distintas y el JOIN fallaba sin avisar (la seccion
// "Lo relacionan" no salia). Mismas llaves que antes, ordenado por fecha y folio.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_DocsQueRelacionan( oDS )

   LOCAL aDet, hDet, aFac, hFac, hFacturas := { => }, cFolios := "", cFolio, aRes := {}

   aDet := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT folio_factura, tipo_relacion_cfdi, num_parcialidad, importe_pago, importe_aplicado_cxc " + ;
              "FROM det_complemento_pagos WHERE id_empresa=? AND UPPER(TRIM(uuid))=? AND folio_factura<>?", ;
              oDS:id_empresa, Upper( SIA_Txt( oDS:uuid ) ), oDS:folio_factura ) )
   IF ! HB_ISARRAY( aDet ) .OR. Len( aDet ) == 0
      RETURN {}
   ENDIF

   FOR EACH hDet IN aDet
      cFolio := StrTran( StrTran( SIA_Txt( hDet[ "folio_factura" ] ), "\", "" ), "'", "" )
      IF ! Empty( cFolio ) .AND. !( ( "'" + cFolio + "'" ) $ cFolios )
         cFolios += IIF( Empty( cFolios ), "", "," ) + "'" + cFolio + "'"
      ENDIF
   NEXT
   IF ! Empty( cFolios )
      aFac := AppData:oMySQLMain:QueryArrayHash( ;
                 "SELECT folio_factura, tipo_comprobante, estatus, fecha_factura, total FROM facturas_historico " + ;
                 "WHERE id_empresa='" + SIA_Txt( oDS:id_empresa ) + "' AND folio_factura IN (" + cFolios + ")" )
      IF HB_ISARRAY( aFac )
         FOR EACH hFac IN aFac
            hFacturas[ Upper( SIA_Txt( hFac[ "folio_factura" ] ) ) ] := hFac
         NEXT
      ENDIF
   ENDIF

   // Igual que el JOIN: solo los que existen en facturas_historico.
   FOR EACH hDet IN aDet
      cFolio := Upper( SIA_Txt( hDet[ "folio_factura" ] ) )
      IF hb_HHasKey( hFacturas, cFolio )
         hFac := hFacturas[ cFolio ]
         AAdd( aRes, { "folio_factura"        => hDet[ "folio_factura" ], ;
                       "tipo_relacion_cfdi"   => hDet[ "tipo_relacion_cfdi" ], ;
                       "num_parcialidad"      => hDet[ "num_parcialidad" ], ;
                       "importe_pago"         => hDet[ "importe_pago" ], ;
                       "importe_aplicado_cxc" => hDet[ "importe_aplicado_cxc" ], ;
                       "tipo_comprobante"     => hFac[ "tipo_comprobante" ], ;
                       "estatus"              => hFac[ "estatus" ], ;
                       "fecha_factura"        => hFac[ "fecha_factura" ], ;
                       "total"                => hFac[ "total" ] } )
      ENDIF
   NEXT

   ASort( aRes,,, {| a, b | IIF( HB_ISDATE( a[ "fecha_factura" ] ), DToS( a[ "fecha_factura" ] ), "" ) + SIA_Txt( a[ "folio_factura" ] ) < ;
                            IIF( HB_ISDATE( b[ "fecha_factura" ] ), DToS( b[ "fecha_factura" ] ), "" ) + SIA_Txt( b[ "folio_factura" ] ) } )

RETURN aRes

//------------------------------------------------------------------------------
//------------------------------------------------------------------------------
// Menu contextual: consulta ante el SAT el estatus de cancelacion del registro
// actual y aplica el resultado (RevisarCancelacionPendiente, OreganoCancelar.prg).
// Funciona aunque el registro no este marcado por_cancelar.
//------------------------------------------------------------------------------
// Menu contextual "Agregar a Cuentas por Cobrar": crea el cargo de una factura
// de ingreso PPD, timbrada y vigente que no lo tiene (timbrada con otro exe,
// antes de usar CxC, etc.). Usa GenerarCargoCxC(): vencimiento = fecha + dias
// de credito, clave FACTURA|UUID. Nunca duplica.
// Saldo = total - REP vigentes - NC vigentes (script 14, criterio b); con REP
// previos crea el abono REP_PREVIO con la parcialidad del ultimo REP; con
// saldo 0 no crea el cargo.
//------------------------------------------------------------------------------
METHOD AgregarFacturaACxC() CLASS TFormFacturaSIA

   LOCAL cFolio, cUUID, cTipo, cMotivo := ""
   LOCAL aCargo, nDias, nTotal, dVence
   LOCAL aReps, nPagadoRep, nSaldoRep, nParcRep, i, dUltRep, aLinRep, cFoliosRep
   LOCAL aNCs, nNC, aLinNC, lInsoluto0, nSaldo, aDesglose, cError, nSaldoFin
   LOCAL aLineas, aHecho, aPendiente
   LOCAL oDS

   // La factura de la pestana activa (Ultimas facturas o Facturas filtradas):
   // desde Facturas filtradas revisaba la de la lista principal (2026-12-11).
   oDS := ::DatasetActivo()
   IF ! ( oDS == ::oSQLHistorico .OR. oDS == ::oSQLFiltro )
      oDS := ::oSQLHistorico
   ENDIF

   IF oDS:RecCount() == 0 .OR. ! CxCHabilitado()
      RETURN NIL
   ENDIF

   cFolio := SIA_Txt( oDS:folio_factura )
   cUUID  := SIA_Txt( oDS:uuid )
   cTipo  := Upper( SIA_Txt( oDS:tipo_comprobante ) )

   DO CASE
   CASE cTipo == "P" .OR. Upper( SIA_Txt( oDS:tipo_cfdi ) ) == "PAGOS"
      cMotivo := "Es un complemento de pago (REP), no una factura." + ;
                 SIA_RepPaga( oDS:id_empresa, oDS:folio_factura, oDS:fecha_factura )
   CASE Upper( SIA_Txt( oDS:tipo_cfdi ) ) != "NORMAL"
      cMotivo := "No es una factura normal (global o complemento)."
   CASE ! ( cTipo == "I" .OR. Empty( cTipo ) )
      cMotivo := "No es un comprobante de ingreso (tipo " + cTipo + ")."
   CASE Left( Upper( SIA_Txt( oDS:metodo_pago ) ), 3 ) != "PPD"
      cMotivo := "No es PPD: las facturas PUE no llevan cargo en Cuentas por Cobrar."
   CASE SIA_Txt( oDS:estatus ) != "T" .OR. Empty( cUUID )
      cMotivo := "No está timbrada."
   CASE Upper( SIA_Txt( oDS:vigente ) ) == "X"
      cMotivo := "Está cancelada."
   CASE oDS:FieldExist( "por_cancelar" ) .AND. Upper( SIA_Txt( oDS:por_cancelar ) ) == "S"
      cMotivo := "Tiene una cancelación en proceso ante el SAT."
   ENDCASE

   IF ! Empty( cMotivo )
      InfoGrande( "La factura " + cFolio + " no se puede agregar a Cuentas por Cobrar:" + CRLF + CRLF + cMotivo, ;
               "Agregar a Cuentas por Cobrar" )
      RETURN NIL
   ENDIF

   // Ya tiene cargo (con la clave nueva o con otra clave, mismo UUID): no duplicar.
   aCargo := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila, estatus, saldo_documento FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? AND tipo_movimiento='CARGO' " + ;
      "AND ( clave_movimiento=? OR UPPER(TRIM(uuid))=? ) " + ;
      "ORDER BY id_fila LIMIT 1", ;
      oDS:id_empresa, "FACTURA|" + cUUID, Upper( cUUID ) ) )
   IF HB_ISARRAY( aCargo ) .AND. Len( aCargo ) > 0
      // Cargo completo, sin abonos y con REP timbrados (se agrego cuando no se
      // encontraban los REP sin XML guardado): ofrece registrar los pagos previos.
      IF SIA_CompletarPagosPrevios( Self, oDS, cFolio, cUUID, aCargo[ 1 ] )
         RETURN NIL
      ENDIF
      InfoGrande( "La factura " + cFolio + " ya tiene su cargo en Cuentas por Cobrar" + ;
               " (estatus " + AllTrim( hb_ValToStr( HB_HGetDef( aCargo[ 1 ], "estatus", "" ) ) ) + ;
               ", saldo " + AllTrim( Transform( HB_HGetDef( aCargo[ 1 ], "saldo_documento", 0 ), "999,999,999.99" ) ) + ")." + ;
               CRLF + CRLF + "No se agregó nada.", "Agregar a Cuentas por Cobrar" )
      RETURN NIL
   ENDIF

   // Saldo del cargo = total - REP vigentes - NC vigentes (como el script 14,
   // criterio b de MOEL). Si el ultimo REP dejo saldo insoluto 0 (por ejemplo
   // descuento por pronto pago), el saldo es 0.
   nDias  := oDS:dias_credito
   IF ! HB_ISNUMERIC( nDias )
      nDias := 0
   ENDIF
   nTotal := oDS:total
   IF ! HB_ISNUMERIC( nTotal )
      nTotal := 0
   ENDIF
   nTotal := Round( nTotal, 2 )
   dVence := oDS:fecha_factura + nDias

   // La busqueda de REP y notas de credito puede tardar: avisar al usuario.
   Wait_On( "Buscando complementos de pago y notas de crédito de la factura " + cFolio + "..." )
   aReps      := SIA_RepsDeFactura( oDS:id_empresa, cUUID )
   nPagadoRep := 0
   nParcRep   := 0
   nSaldoRep  := 0
   dUltRep    := CToD( "" )
   aLinRep    := {}
   cFoliosRep := ""
   FOR i := 1 TO Len( aReps )
      nPagadoRep += aReps[ i ][ 3 ]
      IF aReps[ i ][ 5 ] >= nParcRep
         nParcRep  := aReps[ i ][ 5 ]
         nSaldoRep := aReps[ i ][ 4 ]
      ENDIF
      IF Empty( dUltRep ) .OR. aReps[ i ][ 2 ] > dUltRep
         dUltRep := aReps[ i ][ 2 ]
      ENDIF
      AAdd( aLinRep, { "      REP " + aReps[ i ][ 1 ] + "  " + DToC( aReps[ i ][ 2 ] ) + ;
                       "  parc. " + hb_NToS( aReps[ i ][ 5 ] ), aReps[ i ][ 3 ] } )
      cFoliosRep += IIF( Empty( cFoliosRep ), "", ", " ) + aReps[ i ][ 1 ]
   NEXT
   nPagadoRep := Round( nPagadoRep, 2 )
   // Si los REP repitieron la parcialidad (B00044570: dos REP con la 1), se
   // cuenta por el numero de REP: el siguiente pago lleva la que sigue.
   nParcRep := Max( nParcRep, Len( aReps ) )

   aNCs    := SIA_NCsDeFactura( oDS:id_empresa, cUUID )
   Wait_Off()
   nNC     := 0
   aLinNC  := {}
   FOR i := 1 TO Len( aNCs )
      IF aNCs[ i ][ 3 ] == NIL
         AAdd( aLinNC, { "      NC " + aNCs[ i ][ 1 ] + "  " + DToC( aNCs[ i ][ 2 ] ), "sin importe: no se resta" } )
      ELSE
         nNC += aNCs[ i ][ 3 ]
         AAdd( aLinNC, { "      NC " + aNCs[ i ][ 1 ] + "  " + DToC( aNCs[ i ][ 2 ] ), aNCs[ i ][ 3 ] } )
      ENDIF
   NEXT
   nNC := Round( nNC, 2 )

   lInsoluto0 := Len( aReps ) > 0 .AND. Abs( nSaldoRep ) < 0.01
   nSaldo     := IIF( lInsoluto0, 0, Round( nTotal - nPagadoRep - nNC, 2 ) )
   IF Abs( nSaldo ) < 0.01
      nSaldo := 0
   ENDIF

   // Desglose (para la confirmacion y para el aviso de saldo 0).
   aDesglose := { { "Total de la factura", nTotal } }
   IF nPagadoRep > 0
      AAdd( aDesglose, { "Pagado con REP vigentes", -nPagadoRep } )
      AEval( aLinRep, {| a | AAdd( aDesglose, a ) } )
   ENDIF
   IF Len( aLinNC ) > 0
      AAdd( aDesglose, { "Notas de crédito vigentes", -nNC } )
      AEval( aLinNC, {| a | AAdd( aDesglose, a ) } )
   ENDIF
   IF lInsoluto0
      AAdd( aDesglose, "El último REP dejó saldo insoluto 0." )
   ENDIF
   AAdd( aDesglose, { "Saldo del cargo", nSaldo, .T. } )

   // Saldo 0 (o negativo): no se crea el cargo.
   IF nSaldo <= 0
      aLineas := { { "Factura", cFolio }, ;
                   { "Cliente", SIA_Txt( oDS:nom_cliente ) }, "" }
      AEval( aDesglose, {| a | AAdd( aLineas, a ) } )
      AAdd( aLineas, "" )
      AAdd( aLineas, IIF( lInsoluto0, ;
                          "El último complemento de pago (REP) la dejó en saldo 0 (por ejemplo, descuento por pronto pago).", ;
                          IIF( nSaldo < 0, ;
                               "Los REP y las notas de crédito suman más que el total: revise los documentos.", ;
                               "Los REP y las notas de crédito cubren el total." ) ) )
      ResultadoAccion( "No se agregó: la factura no tiene saldo", aLineas )
      RETURN NIL
   ENDIF

   IF ! ::AutorizarCxC()
      RETURN NIL
   ENDIF

   aLineas := { { "Factura", cFolio }, ;
                { "Fecha", oDS:fecha_factura }, ;
                { "Cliente", SIA_Txt( oDS:id_cliente ) + " " + SIA_Txt( oDS:nom_cliente ) }, ;
                { "Vence", DToC( dVence ) + " (" + hb_NToS( nDias ) + " días)" }, "" }
   AEval( aDesglose, {| a | AAdd( aLineas, a ) } )
   AAdd( aLineas, "" )
   AAdd( aLineas, "Se crea el cargo por el total" + ;
                  IIF( nPagadoRep > 0, ;
                       ", un abono por los pagos previos (parcialidad " + hb_NToS( nParcRep ) + ;
                       "; el siguiente pago será la " + hb_NToS( nParcRep + 1 ) + ")", "" ) + ;
                  IIF( nNC > 0, " y un abono por cada nota de crédito", "" ) + "." )

   IF ! ConfirmarAccion( "Agregar factura " + cFolio + " a Cuentas por Cobrar", aLineas, ;
                         "Agregar a Cuentas por Cobrar", "Regresar", .F. )
      RETURN NIL
   ENDIF

   ::GenerarCargoCxC( oDS )

   // Confirmar que quedo grabado (GenerarCargoCxC avisa si fallo el INSERT).
   aCargo := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila FROM mov_clientes_detalle WHERE clave_movimiento=? LIMIT 1", "FACTURA|" + cUUID ) )
   IF ! HB_ISARRAY( aCargo ) .OR. Len( aCargo ) == 0
      RETURN NIL
   ENDIF

   aHecho     := { { "Cargo creado (total de la factura)", nTotal } }
   aPendiente := {}

   // Pagos previos con REP.
   IF nPagadoRep > 0
      cError := ""
      IF AbonoPagosPreviosCxC( cUUID, nPagadoRep, nParcRep, dUltRep, cFoliosRep, @cError )
         AAdd( aHecho, { "Abono por pagos previos (parcialidad " + hb_NToS( nParcRep ) + ")", -nPagadoRep } )
      ELSE
         AAdd( aPendiente, "NO se grabó el abono de los pagos previos (" + ;
                           AllTrim( Transform( nPagadoRep, "999,999,999.99" ) ) + "): " + cError )
         AAdd( aPendiente, "Avise a sistemas antes de capturar pagos de esta factura." )
      ENDIF
   ENDIF

   // Notas de credito: abono de cada una (misma funcion que al timbrar la NC).
   FOR i := 1 TO Len( aNCs )
      IF aNCs[ i ][ 3 ] != NIL
         IF AplicarNotaCreditoCxC( aNCs[ i ][ 1 ], aNCs[ i ][ 2 ], .T. )
            AAdd( aHecho, { "Abono nota de crédito " + aNCs[ i ][ 1 ], -aNCs[ i ][ 3 ] } )
         ELSE
            AAdd( aPendiente, "NO se aplicó la nota de crédito " + aNCs[ i ][ 1 ] + "." )
         ENDIF
      ELSE
         AAdd( aPendiente, "La nota de crédito " + aNCs[ i ][ 1 ] + " no trae importe para esta factura: no se restó." )
      ENDIF
   NEXT

   nSaldoFin := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT saldo_documento FROM mov_clientes_detalle WHERE clave_movimiento=? LIMIT 1", "FACTURA|" + cUUID ) )
   AAdd( aHecho, { "Saldo en Cuentas por Cobrar", IIF( HB_ISNUMERIC( nSaldoFin ), nSaldoFin, 0 ), .T. } )
   AAdd( aPendiente, "Los siguientes pagos se registran en Abonos." )

   ResultadoAccion( "Factura " + cFolio + " agregada a Cuentas por Cobrar", aHecho, aPendiente )
   CxCRefrescarPantallaAbierta()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ConsultarEstatusCancelacion() CLASS TFormFacturaSIA
   LOCAL oFact, hRes

   oFact := ::DatasetActivo()
   IF ! oFact:lOpen .OR. oFact:RecCount() == 0 .OR. oFact:Eof()
      AvisoGrande( "Seleccione el CFDI que desea consultar.", "Estatus de cancelación" )
      RETURN NIL
   ENDIF

   // Consulta comun (OreganoCancelar); refresca CxC abierta si quedo cancelado.
   hRes := ConsultarCancelacionCFDI( oFact:uuid, oFact:folio_factura )
   IF hRes != NIL
      ::RefrescarFacturaActual( oFact, hRes[ "resultado" ] == "CANCELADO" .AND. hRes[ "cambio" ] )
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// Refresca solo el renglon actual despues de cancelar o consultar (201, 202,
// consulta): vuelve a leer el registro y lo redibuja, sin recargar el browse
// ni perder la posicion. En "Facturas con complemento" solo se recarga si el
// CFDI quedo cancelado (cambian saldos y tarjetas).
//------------------------------------------------------------------------------
METHOD RefrescarFacturaActual( oFact, lCancelado ) CLASS TFormFacturaSIA

   TRY
      oFact:RefreshCurrent()
   CATCH
   END TRY

   DO CASE
   CASE ::oTF_Browses:nIndex == 2
      ::oBrwFacturasFiltro:RefreshCurrent()
   CASE ::oTF_Browses:nIndex == 3
      IF lCancelado .AND. ::oCobranzaPPD != NIL
         ::oCobranzaPPD:Cargar()
      ENDIF
   OTHERWISE
      ::oBrwFacturasMod:RefreshCurrent()
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
// Boton "Revisar cancelaciones pendientes": consulta ante el SAT todas las
// pendientes de la empresa (aunque se hayan consultado hace poco) y muestra el
// resumen. Misma logica que la revision automatica y el menu contextual.
//------------------------------------------------------------------------------
METHOD BtnRevisarCancelacionesClick( oSender ) CLASS TFormFacturaSIA
   LOCAL hSum

   HB_SYMBOL_UNUSED( oSender )

   hSum := RevisarCancelacionesPendientes( 0 )
   InfoGrande( hSum[ "texto" ], "Revisar cancelaciones pendientes" )
   ::TrasRevisarCancelaciones( hSum )

RETURN NIL

//------------------------------------------------------------------------------
// Despues de revisar varias cancelaciones: si alguna cambio, recargar la lista
// y la pantalla de CxC abierta.
//------------------------------------------------------------------------------
METHOD TrasRevisarCancelaciones( hSum ) CLASS TFormFacturaSIA

   IF !HB_ISHASH( hSum ) .OR. !hSum[ "cambios" ]
      RETURN NIL
   ENDIF

   TRY
      ::oSQLHistorico:Refresh()
      ::oBrwFacturasMod:Refresh()
      IF ::oTF_Browses:nIndex == 2
         ::oSQLFiltro:Refresh()
         ::oBrwFacturasFiltro:Refresh()
      ELSEIF ::oTF_Browses:nIndex == 3 .AND. ::oCobranzaPPD != NIL
         ::oCobranzaPPD:Cargar()
      ENDIF
   CATCH
   END TRY

   IF hSum[ "canceladas" ] > 0
      CxCRefrescarPantallaAbierta()
   ENDIF

RETURN NIL

METHOD ActualizarPagoCxCTimbrado() CLASS TFormFacturaSIA

   LOCAL cUUID

   // El UUID se lee de la BD y no del dataset: el registro de la pantalla
   // puede no estar refrescado. La logica esta en ActualizarPagosCxCDeREP()
   // (ModCxCUtilidades.prg), que tambien llaman SW y VirtualXML al timbrar.
   // Es idempotente: si ya se marco al timbrar, aqui no hace nada.
   cUUID := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT uuid FROM facturas_historico WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? LIMIT 1", ;
               AppData:cIdCompany, ::oSQLHistorico:folio_factura, ::oSQLHistorico:fecha_factura ) )

   IF HB_ISCHAR( cUUID ) .AND. !Empty( cUUID )
      ActualizarPagosCxCDeREP( AllTrim( cUUID ), .T. )
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------

METHOD ED_CondicionPagoBtnClick( oSender, Value ) CLASS TFormFacturaSIA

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
METHOD CapturarNotaCredito() CLASS TFormFacturaSIA

   LOCAL oSQLDoctos
   LOCAL cSQLQuery
   LOCAL cIdItemNC
   LOCAL cNombreItemNC
   LOCAL nTotalNC:= 0
   LOCAL aConceptos:= {}

   // Eliminar cualquier memoria de una captura anterior.
   AppData:oMemDSPagos:= NIL

   // ---------------------------------------------------------------
   // Obtener estructura real de det_complemento_pagos.
   // ---------------------------------------------------------------
   cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE 0"

   oSQLDoctos:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLDoctos:nCursorLocation:= adUseClient
   oSQLDoctos:nCursorType:= adOpenDynamic
   oSQLDoctos:nLockType:= adLockOptimistic
   oSQLDoctos:Open()

   IF ! oSQLDoctos:lOpen
      AvisoGrande( "NO FUE POSIBLE ABRIR det_complemento_pagos." + CRLF + ;
               oSQLDoctos:cLastError, ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // Capturar concepto y CFDI relacionados.
   // ---------------------------------------------------------------
   WITH OBJECT TFormDetalleDR():New( Self )

      :oNE_FechaFactura:Value:= ::oED_FechaFactura:Value

      // Cliente de la NC: el selector y la busqueda de CxC filtran por el.
      :cIdCliente:= AllTrim( hb_ValToStr( ::oNE_ClaveCliente:Value ) )
      :lConConcepto:= .T.

      // Todavía no existe folio NC.
      :oNE_FolioFactura:Value:= ""

      :oSQLDoctosDR:GetStructFrom( oSQLDoctos )
      :oSQLDoctosDR:Open()

      :ShowModal()

      IF :nModalResult != mrOK
         oSQLDoctos:End()
         RETURN .F.
      ENDIF

      cIdItemNC    := SIA_Txt( :cIdItemNC )
      cNombreItemNC:= SIA_Txt( :cNombreItemNC )

      // ------------------------------------------------------------
      // La ventana ya se cerro (su oSQLDoctosDR ya no existe): las
      // relaciones capturadas vienen en AppData:oMemDSPagos (BtnSalirDRClick).
      // ------------------------------------------------------------
      IF AppData:oMemDSPagos == NIL
         oSQLDoctos:End()
         InfoGrande( "No se relacionó ninguna factura." + CRLF + ;
                  "Agregue la factura con la palomita verde antes de Salir.", ;
                  "Nota de Crédito" )
         RETURN .F.
      ENDIF

      IF ! AppData:oMemDSPagos:lOpen
         AppData:oMemDSPagos:Open()
      ENDIF

      IF AppData:oMemDSPagos:RecCount() == 0
         AppData:oMemDSPagos:= NIL
         oSQLDoctos:End()
         InfoGrande( "No se relacionó ninguna factura." + CRLF + ;
                  "Agregue la factura con la palomita verde antes de Salir.", ;
                  "Nota de Crédito" )
         RETURN .F.
      ENDIF

      // Un concepto por renglon (la misma factura puede ir en varios).
      aConceptos:= SIA_NCConceptos( AppData:oMemDSPagos, cIdItemNC, @nTotalNC )

   END WITH

   oSQLDoctos:End()
   oSQLDoctos:= NIL

   // ---------------------------------------------------------------
   // Validaciones finales.
   // ---------------------------------------------------------------
   IF Empty( aConceptos ) .OR. AScan( aConceptos, {|a| Empty( a[ 1 ] ) } ) > 0

      AppData:oMemDSPagos:= NIL

      AvisoGrande( "ES NECESARIO SELECCIONAR EL CONCEPTO DE LA NOTA DE CRÉDITO.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   IF nTotalNC <= 0

      AppData:oMemDSPagos:= NIL

      AvisoGrande( "ES NECESARIO CAPTURAR UN IMPORTE A APLICAR.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // Guardar información NC en TFormFacturaSIA.
   // ---------------------------------------------------------------
   ::cIdItemNC     := cIdItemNC
   ::cNombreItemNC := cNombreItemNC
   ::nImporteNC    := nTotalNC

   // ---------------------------------------------------------------
   // Esta llamada reutiliza BtnCapturaClick():
   //
   // 1. genera folio
   // 2. graba facturas_historico
   // 3. graba facturas_detalle
   // ---------------------------------------------------------------
   // La primera partida (y el folio) con el motor de captura; si hay mas
   // conceptos, ActualizarPartidasNotaCredito deja una por renglon.
   IF ! ::GenerarPartidaNotaCredito( aConceptos[ 1 ][ 1 ], nTotalNC )

      AppData:oMemDSPagos:= NIL

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // Ya tenemos folio definitivo.
   // Ahora persistimos las relaciones.
   // ---------------------------------------------------------------
   IF ! ::GrabarDocumentosRelacionadosNC()

      AvisoGrande( "LA NOTA DE CRÉDITO FUE CREADA, PERO NO FUE POSIBLE " + ;
               "GRABAR LOS DOCUMENTOS RELACIONADOS.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   // Varios conceptos: una partida por renglon (la primera ya existe).
   IF Len( aConceptos ) > 1
      IF ! ::ActualizarPartidasNotaCredito( AllTrim( ::oNE_FolioFactura:Cargo ), aConceptos )
         AvisoGrande( "LA NOTA DE CRÉDITO FUE CREADA, PERO NO FUE POSIBLE " + ;
                  "CREAR UNA PARTIDA POR CONCEPTO. REVISE SUS PARTIDAS.", ;
                  "Nota de Crédito" )
         RETURN .F.
      ENDIF
   ENDIF

   // ---------------------------------------------------------------
   // Actualizar pantalla principal.
   // ---------------------------------------------------------------
   ::oSQLDetalle:Refresh()
   ::oBrwDetalle:Refresh()

   ::CalculaTotal( .T. )

RETURN .T.

//------------------------------------------------------------------------------
METHOD GenerarPartidaNotaCredito( cIdItem, nTotal ) CLASS TFormFacturaSIA

   LOCAL lGrabado:= .F.

   IF Empty( AllTrim( cIdItem ) )
      RETURN .F.
   ENDIF

   IF nTotal <= 0
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // Utilizamos TFormItemsDetalle únicamente como motor interno.
   // No se muestra al usuario.
   //
   // BtnCapturaClick() seguirá siendo el único lugar que:
   //   - genera folio
   //   - actualiza facturas_historico
   //   - graba facturas_detalle
   // ---------------------------------------------------------------
   WITH OBJECT TFormItemsDetalle():New( Self )

      :nCapturaItem    := ::oSQLDetalle:RecCount()
      :lCapturaSIA     := .F.

      :lNotaCreditoAuto:= .T.
      :cIdItemNC       := AllTrim( cIdItem )
      :nImporteNC      := nTotal

      lGrabado:= :GrabarNotaCredito()

      :Close()

   END WITH

   IF ! lGrabado
      RETURN .F.
   ENDIF

   // BtnCapturaClick() ya reabre/refresca oSQLDetalle cuando
   // se trata de la primera partida.
   ::oSQLDetalle:Refresh()
   ::oBrwDetalle:Refresh()

   ::CalculaTotal( .T. )

   ::cIdItemNC     := AllTrim( cIdItem )
   ::nImporteNC    := nTotal

RETURN .T.

//------------------------------------------------------------------------------
METHOD GrabarDocumentosRelacionadosNC() CLASS TFormFacturaSIA

   LOCAL oSQLDoctos
   LOCAL cSQLQuery
   LOCAL cFolioNC

   IF AppData:oMemDSPagos == NIL
      RETURN .F.
   ENDIF

   IF AppData:oMemDSPagos:RecCount() == 0
      RETURN .F.
   ENDIF

   cFolioNC:= AllTrim( ::oNE_FolioFactura:Cargo )

   IF Empty( cFolioNC )
      AvisoGrande( "NO SE HA GENERADO EL FOLIO DE LA NOTA DE CRÉDITO.", ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   // Dataset vacío con la estructura real de det_complemento_pagos.
   cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE 0"

   oSQLDoctos:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLDoctos:nCursorLocation:= adUseClient
   oSQLDoctos:nCursorType:= adOpenDynamic
   oSQLDoctos:nLockType:= adLockOptimistic
   oSQLDoctos:Open()

   IF ! oSQLDoctos:lOpen
      AvisoGrande( "NO FUE POSIBLE ABRIR det_complemento_pagos." + CRLF + ;
               oSQLDoctos:cLastError, ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   AppData:oMemDSPagos:GoTop()

   DO WHILE ! AppData:oMemDSPagos:Eof()

      oSQLDoctos:AddNew()

      // ------------------------------------------------------------
      // Documento que estamos creando: Nota de Crédito.
      // ------------------------------------------------------------
      oSQLDoctos:id_empresa      := AppData:cIDCompany
      oSQLDoctos:folio_factura   := cFolioNC
      oSQLDoctos:fecha_factura   := ::oED_FechaFactura:Value

      // ------------------------------------------------------------
      // CFDI relacionado.
      // folio_interno = folio de la factura afectada.
      // uuid          = UUID de la factura afectada.
      // ------------------------------------------------------------
      oSQLDoctos:folio_interno   := AppData:oMemDSPagos:folio_interno
      oSQLDoctos:uuid            := AppData:oMemDSPagos:uuid

      oSQLDoctos:tipo_relacion_cfdi:= ;
         AppData:oMemDSPagos:tipo_relacion_cfdi

      // ------------------------------------------------------------
      // Estos campos pertenecen principalmente al complemento.
      // En Nota de Crédito se conservan neutros.
      // ------------------------------------------------------------
      oSQLDoctos:metodo_pago     := ""
      oSQLDoctos:forma_pago      := ""
      oSQLDoctos:moneda_pago     := ""
      oSQLDoctos:tipo_cambio_pago:= 1.00
      oSQLDoctos:num_parcialidad := 1

      oSQLDoctos:iva_pago        := 0
      oSQLDoctos:iva_porciento   := 0
      oSQLDoctos:iva_retenido    := 0
      oSQLDoctos:isr_porciento   := 0
      oSQLDoctos:isr_retenido    := 0
      oSQLDoctos:subtotal_iva    := 0
      oSQLDoctos:subtotal_isr    := 0
      oSQLDoctos:subtotal_pago   := 0
      oSQLDoctos:importe_pago    := 0
      oSQLDoctos:saldo_anterior  := 0
      oSQLDoctos:saldo_insoluto  := 0

      // ------------------------------------------------------------
      // Enlace real con CxC para la futura aplicación al timbrar.
      // ------------------------------------------------------------
      oSQLDoctos:id_fila_cxc:= ;
         AppData:oMemDSPagos:id_fila_cxc

      oSQLDoctos:importe_aplicado_cxc:= ;
         AppData:oMemDSPagos:importe_aplicado_cxc

      // Concepto del renglon (paso 18).
      SIA_CopiarConceptoNC( AppData:oMemDSPagos, oSQLDoctos )

      oSQLDoctos:Update()

      AppData:oMemDSPagos:Skip()

   ENDDO

   oSQLDoctos:End()
   oSQLDoctos:= NIL

RETURN .T.

//------------------------------------------------------------------------------
METHOD ActualizarPartidaNotaCredito( cIdItem, nTotal ) CLASS TFormFacturaSIA

   LOCAL cSQLQuery
   LOCAL oSQLItem
   LOCAL oSQLDetalleNC
   LOCAL nIVA
   LOCAL nFactorIVA
   LOCAL nPrecioSinIVA
   LOCAL nImporteIVA
   LOCAL cFolio

   cIdItem:= AllTrim( cIdItem )
   cFolio := SIA_Txt( ::oSQLHistorico:folio_factura )

   IF Empty( cIdItem )
      AvisoGrande( "NO SE HA DEFINIDO EL CONCEPTO DE LA NOTA DE CRÉDITO.", ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   IF nTotal <= 0
      AvisoGrande( "EL IMPORTE TOTAL DE LA NOTA DE CRÉDITO DEBE SER MAYOR A CERO.", ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   IF Empty( cFolio )
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // Recuperar datos fiscales del concepto.
   // ---------------------------------------------------------------
   cSQLQuery:= AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_articulos WHERE id_item=?", ;
      cIdItem )

   oSQLItem:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLItem:nCursorLocation:= adUseClient
   oSQLItem:nCursorType:= adOpenDynamic
   oSQLItem:nLockType:= adLockOptimistic
   oSQLItem:Open()

   IF ! oSQLItem:lOpen .OR. oSQLItem:RecCount() == 0

      IF oSQLItem:lOpen
         oSQLItem:End()
      ENDIF

      AvisoGrande( "NO EXISTE EL CONCEPTO " + cIdItem + ".", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   IF Empty( oSQLItem:unidad_sat ) .OR. Empty( oSQLItem:clave_sat )

      oSQLItem:End()

      AvisoGrande( "EL CONCEPTO NO TIENE CONFIGURADOS LOS DATOS SAT.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // IVA incluido. Misma lógica utilizada actualmente por
   // BrwDetallePartidas.
   // ---------------------------------------------------------------
   nIVA:= ::oED_IVA:Value

   IF ValType( nIVA ) != "N"
      nIVA:= 0
   ENDIF

   IF nIVA > 0

      nFactorIVA    := 1 + ( nIVA / 100 )
      nPrecioSinIVA := nTotal / nFactorIVA
      nImporteIVA   := nTotal - nPrecioSinIVA

   ELSE

      nPrecioSinIVA:= nTotal
      nImporteIVA  := 0

   ENDIF

   // ---------------------------------------------------------------
   // Abrir exclusivamente la partida de esta Nota de Crédito.
   // ---------------------------------------------------------------
   cSQLQuery:= AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM facturas_detalle " + ;
      "WHERE id_empresa=? AND folio_factura=? " + ;
      "ORDER BY id_fila LIMIT 1", ;
      AppData:cIDCompany, ;
      cFolio )

   oSQLDetalleNC:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLDetalleNC:nCursorLocation:= adUseClient
   oSQLDetalleNC:nCursorType:= adOpenDynamic
   oSQLDetalleNC:nLockType:= adLockOptimistic
   oSQLDetalleNC:Open()

   IF ! oSQLDetalleNC:lOpen .OR. oSQLDetalleNC:RecCount() == 0

      IF oSQLDetalleNC:lOpen
         oSQLDetalleNC:End()
      ENDIF

      oSQLItem:End()

      AvisoGrande( "NO SE ENCONTRÓ LA PARTIDA DE LA NOTA DE CRÉDITO " + ;
               cFolio + ".", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // Actualizar la partida existente.
   // Cantidad siempre será 1 y el precio representa el total NC.
   // ---------------------------------------------------------------
   oSQLDetalleNC:Edit()

   oSQLDetalleNC:id_item             := cIdItem
   oSQLDetalleNC:nom_item            := oSQLItem:nombre_item
   oSQLDetalleNC:unidad              := oSQLItem:unidad
   oSQLDetalleNC:unidad_sat          := oSQLItem:unidad_sat
   oSQLDetalleNC:clave_sat           := oSQLItem:clave_sat

   oSQLDetalleNC:tipo_iva            := "IVA Incluido"
   oSQLDetalleNC:cantidad            := 1

   oSQLDetalleNC:precio              := nTotal
   oSQLDetalleNC:subtotal            := nTotal

   oSQLDetalleNC:iva_porciento       := nIVA
   oSQLDetalleNC:precio_iva          := nPrecioSinIVA
   oSQLDetalleNC:iva_importe         := nImporteIVA
   oSQLDetalleNC:subtotal_coniva     := nPrecioSinIVA

   oSQLDetalleNC:precio_descto       := 0
   oSQLDetalleNC:descto1             := 0
   oSQLDetalleNC:descuento           := 0
   oSQLDetalleNC:subtotal_descuentos := 0

   oSQLDetalleNC:total               := nTotal

   oSQLDetalleNC:retener_isr         := 0
   oSQLDetalleNC:isr_retenido        := 0
   oSQLDetalleNC:rfc_alumno          := "MANUAL"

   oSQLDetalleNC:Update()

   oSQLDetalleNC:End()
   oSQLItem:End()

   // ---------------------------------------------------------------
   // Refrescar formulario principal.
   // ---------------------------------------------------------------
   ::oSQLDetalle:Refresh()
   ::oBrwDetalle:Refresh()

   ::CalculaTotal( .T. )

RETURN .T.

//------------------------------------------------------------------------------
// NC: antes de borrar el concepto actual (oSQLDetalle) quita la relacion de la
// que viene (det_complemento_pagos con ese concepto e importe), para que el
// total de la NC cuadre con lo aplicado. .T. = seguir con el borrado del
// concepto; .F. = no borrar. NC capturada a mano (sin importes): .T. sin tocar.
//------------------------------------------------------------------------------
METHOD BorrarRelacionDeConcepto() CLASS TFormFacturaSIA

   LOCAL cFolio, cItem, nTotal, nConImporte, aRel := NIL

   // Articulo importado de un folio de SIA (ImportarArticulosNC): no viene de
   // una relacion. Se borra y despues BtnDelClick ajusta lo aplicado.
   // Igual un concepto (descuento) de una NC que tambien lleva articulos de SIA:
   // su relacion tiene aplicado el total de la nota, no el del concepto.
   IF ::EsArticuloSIA() .OR. ::NCConArticulosSIA( ::FolioCaptura() )
      RETURN .T.
   ENDIF

   cFolio := SIA_Txt( ::oNE_FolioFactura:Cargo )
   IF Empty( cFolio )
      cFolio := SIA_Txt( ::oSQLHistorico:folio_factura )
   ENDIF
   IF Empty( cFolio )
      RETURN .T.
   ENDIF

   nConImporte := Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                     "SELECT COUNT(*) FROM det_complemento_pagos " + ;
                     "WHERE id_empresa=? AND folio_factura=? AND importe_aplicado_cxc>0", ;
                     AppData:cIDCompany, cFolio ) ) ) )
   IF nConImporte == 0
      RETURN .T.
   ENDIF

   cItem  := SIA_Txt( ::oSQLDetalle:id_item )
   nTotal := ::oSQLDetalle:total
   IF ! HB_ISNUMERIC( nTotal )
      nTotal := Val( hb_ValToStr( nTotal ) )
   ENDIF

   // Renglon de la relacion con ese concepto e importe (paso 18).
   TRY
      aRel := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                 "SELECT folio_interno, importe_aplicado_cxc FROM det_complemento_pagos " + ;
                 "WHERE id_empresa=? AND folio_factura=? AND id_item_nc=? " + ;
                 "AND ROUND(importe_aplicado_cxc,2)=? LIMIT 1", ;
                 AppData:cIDCompany, cFolio, cItem, Round( nTotal, 2 ) ) )
   CATCH
      aRel := NIL
   END TRY

   IF HB_ISARRAY( aRel ) .AND. Len( aRel ) > 0
      IF ! PreguntaGrande( "Este concepto viene de la factura " + SIA_Txt( aRel[ 1 ][ "folio_interno" ] ) + ;
                     " (aplicado " + AllTrim( Transform( nTotal, "999,999,999.99" ) ) + ")." + CRLF + CRLF + ;
                     "Si lo borra, también se quita esa relación y su importe aplicado, " + ;
                     "para que el total de la nota de crédito cuadre con lo aplicado." + CRLF + CRLF + ;
                     "¿Borrar el concepto y su relación?", "Nota de Crédito" )
         RETURN .F.
      ENDIF
      AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
         "DELETE FROM det_complemento_pagos WHERE id_empresa=? AND folio_factura=? " + ;
         "AND id_item_nc=? AND ROUND(importe_aplicado_cxc,2)=? LIMIT 1", ;
         AppData:cIDCompany, cFolio, cItem, Round( nTotal, 2 ) ) )
      RETURN .T.
   ENDIF

   // NC de antes del paso 18: un solo concepto para todas sus relaciones.
   IF ::oSQLDetalle:RecCount() == 1
      IF ! PreguntaGrande( "Es el único concepto de la nota de crédito: si lo borra, también se quitan " + ;
                     "sus " + hb_NToS( nConImporte ) + " relaciones y sus importes aplicados." + CRLF + CRLF + ;
                     "¿Borrar el concepto y sus relaciones?", "Nota de Crédito" )
         RETURN .F.
      ENDIF
      AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
         "DELETE FROM det_complemento_pagos WHERE id_empresa=? AND folio_factura=?", ;
         AppData:cIDCompany, cFolio ) )
      RETURN .T.
   ENDIF

   AvisoGrande( "NO SE ENCONTRÓ LA RELACIÓN DE ESTE CONCEPTO." + CRLF + ;
            "Quítelo desde Documentos relacionados para que el total cuadre con lo aplicado.", ;
            "Nota de Crédito" )

RETURN .F.

//------------------------------------------------------------------------------
// Egreso (NC): el folio de venta no aplica. Apaga el panel "Folio o Nota de
// Venta de SIA" y, si la NC todavia no tiene conceptos, abre la ventana de
// documentos relacionados (facturas y conceptos). Una NC timbrada no se edita.
//------------------------------------------------------------------------------
METHOD IniciarCapturaNC() CLASS TFormFacturaSIA

   LOCAL cFolio
   LOCAL nRel := 0

   ::PanelVentaNC()

   IF ! ::lAddChg .AND. ! Empty( SIA_Txt( ::oSQLHistorico:uuid ) )
      RETURN NIL
   ENDIF

   IF ::oSQLDetalle:RecCount() == 0
      // NC ya grabada que tiene relaciones pero no conceptos: se abren sus
      // relaciones (Doctos) para no duplicarlas; si no, captura nueva.
      cFolio := SIA_Txt( ::oNE_FolioFactura:Cargo )
      IF ! ::lAddChg .AND. ! Empty( cFolio )
         nRel := Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                    "SELECT COUNT(*) FROM det_complemento_pagos WHERE id_empresa=? AND folio_factura=?", ;
                    AppData:cIDCompany, cFolio ) ) ) )
      ENDIF
      IF nRel > 0
         ::BtnDoctosClick()
      ELSE
         ::CapturarNotaCredito()
      ENDIF
   ENDIF

   ::oBrwDetalle:SetFocus( .T. )

RETURN NIL

//------------------------------------------------------------------------------
// Panel de venta de SIA: apagado en Egreso. Solo se vuelve a encender si lo
// apago esta rutina (los demas estados del panel no se tocan).
//------------------------------------------------------------------------------
METHOD PanelVentaNC() CLASS TFormFacturaSIA

   IF ::oCbxTipoComprobante:nIndex == 2
      IF ::oBV_VentasOG:lEnabled
         ::oBV_VentasOG:lEnabled := .F.
         ::lVentaApagadaNC := .T.
      ENDIF
   ELSEIF ::lVentaApagadaNC
      ::oBV_VentasOG:lEnabled := .T.
      ::lVentaApagadaNC := .F.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// .T. si oCtl es un control de los datos generales (el usuario regresa a
// corregir o cancela): entonces no se abre la ventana de la NC.
//------------------------------------------------------------------------------
METHOD EsDatoGeneral( oCtl ) CLASS TFormFacturaSIA

   IF oCtl == NIL
      RETURN .F.
   ENDIF

RETURN ( oCtl == ::oGB_Cancelar .OR. oCtl == ::oED_RFC .OR. ;
         oCtl == ::oCbxTipoComprobante .OR. oCtl == ::oED_FechaFactura .OR. ;
         oCtl == ::oED_FormaDePago .OR. oCtl == ::oED_MetodoDePago .OR. ;
         oCtl == ::oED_TipoDeImpuesto .OR. oCtl == ::oED_UsoCFDI .OR. ;
         oCtl == ::oED_Regimen .OR. oCtl == ::oED_CondicionPago .OR. ;
         oCtl == ::oED_Descuento .OR. oCtl == ::oED_DiasCredito .OR. ;
         oCtl == ::oED_Vendedor )

//------------------------------------------------------------------------------
// Boton "Documentos relacionados" de la barra de conceptos. Egreso: facturas y
// conceptos de la NC (si no tiene conceptos, la captura de la NC). Ingreso:
// solo relacionar CFDI (la factura ya debe tener folio).
//------------------------------------------------------------------------------
METHOD BtnDoctosCapturaClick( oSender ) CLASS TFormFacturaSIA

   HB_SYMBOL_UNUSED( oSender )

   IF ::oCbxTipoComprobante:nIndex == 2
      IF ::oSQLDetalle:RecCount() == 0
         ::IniciarCapturaNC()
         RETURN NIL
      ENDIF
   ELSEIF ::oSQLHistorico:lOnAppend()
      InfoGrande( "Primero agregue los conceptos: la factura todavía no tiene folio.", ;
               "Documentos relacionados" )
      RETURN NIL
   ENDIF

   ::BtnDoctosClick()
   ::oBrwDetalle:SetFocus( .T. )

RETURN NIL

//------------------------------------------------------------------------------
// NC con uno o varios conceptos: deja en facturas_detalle una partida por
// renglon de aConceptos { { id_item, importe IVA incluido }, ... }. La primera
// partida ya existe (GenerarPartidaNotaCredito); si faltan se copian de ella y
// si sobran se borran. Mismos campos que ActualizarPartidaNotaCredito.
//------------------------------------------------------------------------------
METHOD ActualizarPartidasNotaCredito( cFolio, aConceptos ) CLASS TFormFacturaSIA

   LOCAL aItems := {}, aItem, aC, aCols, aFilas, hC
   LOCAL cAuto := "", cLista := "", cSQL
   LOCAL nIVA, nTotal, nPrecioSinIVA, nImporteIVA, nI, nNueva

   cFolio := AllTrim( cFolio )
   IF Empty( cFolio ) .OR. Empty( aConceptos )
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // Datos fiscales de cada concepto.
   // ---------------------------------------------------------------
   FOR EACH aC IN aConceptos
      aItem := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT id_item, nombre_item, unidad, unidad_sat, clave_sat " + ;
                  "FROM cat_articulos WHERE id_item=? LIMIT 1", AllTrim( aC[ 1 ] ) ) )
      IF ! HB_ISARRAY( aItem ) .OR. Len( aItem ) == 0
         AvisoGrande( "NO EXISTE EL CONCEPTO " + AllTrim( aC[ 1 ] ) + ".", "Nota de Crédito" )
         RETURN .F.
      ENDIF
      IF Empty( SIA_Txt( aItem[ 1 ][ "unidad_sat" ] ) ) .OR. Empty( SIA_Txt( aItem[ 1 ][ "clave_sat" ] ) )
         AvisoGrande( "EL CONCEPTO " + AllTrim( aC[ 1 ] ) + " NO TIENE CONFIGURADOS LOS DATOS SAT.", ;
                  "Nota de Crédito" )
         RETURN .F.
      ENDIF
      AAdd( aItems, aItem[ 1 ] )
   NEXT

   // ---------------------------------------------------------------
   // Columna autonumerica de facturas_detalle y lista de las demas
   // (para copiar la primera partida cuando hay mas conceptos).
   // ---------------------------------------------------------------
   aCols := AppData:oMySQLMain:QueryArray( ;
      "SELECT COLUMN_NAME, EXTRA FROM information_schema.COLUMNS " + ;
      "WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='facturas_detalle' " + ;
      "ORDER BY ORDINAL_POSITION" )
   IF HB_ISARRAY( aCols )
      FOR EACH aC IN aCols
         IF "auto_increment" $ Lower( SIA_Txt( aC[ 2 ] ) )
            cAuto := SIA_Txt( aC[ 1 ] )
         ELSE
            cLista += IIF( Empty( cLista ), "", "," ) + "`" + SIA_Txt( aC[ 1 ] ) + "`"
         ENDIF
      NEXT
   ENDIF
   IF Empty( cAuto ) .OR. Empty( cLista )
      AvisoGrande( "NO SE PUDO LEER LA ESTRUCTURA DE facturas_detalle.", "Nota de Crédito" )
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // Partidas actuales de la NC.
   // ---------------------------------------------------------------
   aFilas := AppData:oMySQLMain:QueryArray( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT `" + cAuto + "` FROM facturas_detalle " + ;
      "WHERE id_empresa=? AND folio_factura=? ORDER BY `" + cAuto + "`", ;
      AppData:cIDCompany, cFolio ) )
   IF ! HB_ISARRAY( aFilas ) .OR. Len( aFilas ) == 0
      AvisoGrande( "NO SE ENCONTRÓ LA PARTIDA DE LA NOTA DE CRÉDITO " + cFolio + ".", ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   // Faltan partidas: copia de la primera.
   DO WHILE Len( aFilas ) < Len( aConceptos )
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "INSERT INTO facturas_detalle (" + cLista + ") SELECT " + cLista + ;
         " FROM facturas_detalle WHERE `" + cAuto + "`=?", aFilas[ 1 ][ 1 ] )
      IF ! AppData:oMySQLMain:Execute( cSQL )
         AvisoGrande( "NO FUE POSIBLE AGREGAR LA PARTIDA DEL CONCEPTO." + CRLF + ;
                  hb_ValToStr( AppData:oMySQLMain:cLastError ), "Nota de Crédito" )
         RETURN .F.
      ENDIF
      nNueva := AppData:oMySQLMain:QueryValue( "SELECT LAST_INSERT_ID()" )
      AAdd( aFilas, { nNueva } )
   ENDDO

   // Sobran partidas (se quito un concepto): se borran las ultimas.
   FOR nI := Len( aFilas ) TO Len( aConceptos ) + 1 STEP -1
      AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
         "DELETE FROM facturas_detalle WHERE `" + cAuto + "`=?", aFilas[ nI ][ 1 ] ) )
   NEXT

   // ---------------------------------------------------------------
   // Cada partida con su concepto e importe (IVA incluido, cantidad 1).
   // ---------------------------------------------------------------
   // Desde la lista oED_IVA no esta cargado (0): los conceptos quedarian sin IVA.
   nIVA := IIF( ::oFolderPage2:lEnabled, ::oED_IVA:Value, ::oSQLEmpresas:iva )
   IF ValType( nIVA ) != "N"
      nIVA := 0
   ENDIF

   FOR nI := 1 TO Len( aConceptos )
      hC     := aItems[ nI ]
      nTotal := aConceptos[ nI ][ 2 ]
      IF nIVA > 0
         nPrecioSinIVA := nTotal / ( 1 + ( nIVA / 100 ) )
         nImporteIVA   := nTotal - nPrecioSinIVA
      ELSE
         nPrecioSinIVA := nTotal
         nImporteIVA   := 0
      ENDIF
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE facturas_detalle SET id_item=?, nom_item=?, unidad=?, unidad_sat=?, clave_sat=?, " + ;
         "tipo_iva='IVA Incluido', cantidad=1, precio=?, subtotal=?, iva_porciento=?, " + ;
         "precio_iva=?, iva_importe=?, subtotal_coniva=?, precio_descto=0, descto1=0, " + ;
         "descuento=0, subtotal_descuentos=0, total=?, retener_isr=0, isr_retenido=0, " + ;
         "rfc_alumno='MANUAL' WHERE `" + cAuto + "`=?", ;
         SIA_Txt( hC[ "id_item" ] ), SIA_Txt( hC[ "nombre_item" ] ), SIA_Txt( hC[ "unidad" ] ), ;
         SIA_Txt( hC[ "unidad_sat" ] ), SIA_Txt( hC[ "clave_sat" ] ), ;
         nTotal, nTotal, nIVA, nPrecioSinIVA, nImporteIVA, nPrecioSinIVA, nTotal, ;
         aFilas[ nI ][ 1 ] )
      IF ! AppData:oMySQLMain:Execute( cSQL )
         AvisoGrande( "NO FUE POSIBLE ACTUALIZAR LA PARTIDA DEL CONCEPTO " + SIA_Txt( hC[ "id_item" ] ) + "." + CRLF + ;
                  hb_ValToStr( AppData:oMySQLMain:cLastError ), "Nota de Crédito" )
         RETURN .F.
      ENDIF
   NEXT

   ::oSQLDetalle:Refresh()
   ::oBrwDetalle:Refresh()
   ::CalculaTotal( .T. )

RETURN .T.

//------------------------------------------------------------------------------
// Boton "Importar artículos desde folio SIA" de la barra de conceptos.
//------------------------------------------------------------------------------
METHOD BtnImportarNCClick( oSender ) CLASS TFormFacturaSIA

   HB_SYMBOL_UNUSED( oSender )

   ::ImportarArticulosNC()

RETURN NIL

//------------------------------------------------------------------------------
// Nota de credito: reemplaza sus partidas por los articulos de un folio de SIA
// (SIAMVENT / SIADVENT, como al facturar un ticket), con cantidades, precios e
// IVA del folio. En SIA no se marca nada (el folio no queda como facturado).
// - La NC ya debe existir (capturada con Documentos relacionados) y no estar
//   timbrada.
// - Las partidas quedan con rfc_alumno='SIANC' y matricula_alumno = folio SIA.
// - El concepto capturado (descuento por pronto pago) se puede conservar: la
//   nota lleva devolucion (articulos) y descuento juntos.
// - Lo aplicado a la factura relacionada se ajusta al total nuevo
//   (AjustarAplicadoNC); con varias facturas se reparte en Documentos
//   relacionados, que ya no regenera las partidas importadas.
//------------------------------------------------------------------------------
METHOD ImportarArticulosNC() CLASS TFormFacturaSIA

   LOCAL cTitulo := "Importar artículos a la nota de crédito"
   LOCAL oDbf := AppData:oDbfFacturaD
   LOCAL cFolio, aNC, cEstatus, nTotalAntes, nPartidas, nAplicado, nTotalNC
   LOCAL nIdxCaja := 0, cCaja, nFolioSIA := 0, cError := "", cClaveM
   LOCAL aArt := {}, hArt, nTotalFolio := 0, cSinSAT := "", cNombre
   LOCAL aLineas, aHecho, aPend, cSQL, lTrans := .F., oErr, cHechoAp := "", cAvisoAp := ""
   LOCAL lSumar := .F., cFoliosPrev := "", aPrev, aF, lYaEsta := .F., nTotalEsperado
   LOCAL aConc, hConc, cConceptos := "", nConceptos := 0, nTotConc := 0, lConserva := .F., cDetalle, cBorrar := ""
   LOCAL cAuto, cIdsDev := "", nTotDev := 0, cDev := "", nDev := 0, lQuitarDev := .F., hGrupos := { => }, cNom
   LOCAL nOpcDesc, cDescArt

   IF ::oCbxTipoComprobante:nIndex != 2
      InfoGrande( "Esta opción es solo para notas de crédito (tipo de comprobante Egreso).", cTitulo )
      RETURN .F.
   ENDIF

   cFolio := ::FolioCaptura()
   IF Empty( cFolio ) .OR. ::oSQLDetalle:RecCount() == 0
      InfoGrande( "Primero capture la nota de crédito con Documentos relacionados (facturas y concepto)." + CRLF + ;
                  "Después importe los artículos del folio de SIA.", cTitulo )
      RETURN .F.
   ENDIF

   aNC := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
             "SELECT tipo_comprobante, estatus, uuid, total FROM facturas_historico " + ;
             "WHERE id_empresa=? AND folio_factura=? LIMIT 1", AppData:cIDCompany, cFolio ) )
   IF ! HB_ISARRAY( aNC ) .OR. Len( aNC ) == 0
      AvisoGrande( "No se encontró la nota de crédito " + cFolio + " en el historial.", cTitulo )
      RETURN .F.
   ENDIF
   IF !( Upper( SIA_Txt( aNC[ 1 ][ "tipo_comprobante" ] ) ) == "E" )
      AvisoGrande( "El documento " + cFolio + " no es una nota de crédito (Egreso).", cTitulo )
      RETURN .F.
   ENDIF
   cEstatus := Upper( SIA_Txt( aNC[ 1 ][ "estatus" ] ) )
   IF ! Empty( SIA_Txt( aNC[ 1 ][ "uuid" ] ) ) .OR. cEstatus == "T" .OR. cEstatus == "C"
      AvisoGrande( "La nota de crédito " + cFolio + " ya está timbrada o cancelada: no se pueden cambiar sus artículos.", cTitulo )
      RETURN .F.
   ENDIF
   nTotalAntes := Val( hb_ValToStr( aNC[ 1 ][ "total" ] ) )

   IF Empty( ::aCajas )
      AvisoGrande( "No hay cajas de SIA. Revise la ubicación de datos SIA de la empresa.", cTitulo )
      RETURN .F.
   ENDIF

   // Caja y folio de SIA.
   // Caja A por omision; si no existe, la de la pantalla.
   nIdxCaja := AScan( ::aCajas, {| a | Upper( AllTrim( hb_ValToStr( a[ 1 ] ) ) ) == "A" } )
   IF nIdxCaja == 0
      nIdxCaja := Max( ::oCbxCajas:nIndex, 1 )
   ENDIF
   IF ! SIA_PedirFolioNC( cFolio, ::aCajas, @nIdxCaja, @nFolioSIA )
      RETURN .F.
   ENDIF
   cCaja := ::aCajas[ nIdxCaja ][ 1 ]

   IF ! SIA_BuscarTicket( cCaja, nFolioSIA, @cError )
      AvisoGrande( cError, cTitulo )
      RETURN .F.
   ENDIF

   // Articulos del folio (SIADVENT queda en el primer renglon del folio).
   cClaveM := AppData:oDbfRemisionM:CLA_CAJA + Str( AppData:oDbfRemisionM:NFOLIO, 7 )
   DO WHILE ! oDbf:Eof() .AND. oDbf:CLA_CAJA + Str( oDbf:NFOLIO, 7 ) == cClaveM
      cNombre := SIA_DbfCampo( oDbf, "DESCRIPCIO", NIL )
      IF cNombre == NIL
         cNombre := SIA_DbfCampo( oDbf, "TITULO", "" )
      ENDIF
      hArt := { => }
      hArt[ "codigo"     ] := AllTrim( hb_ValToStr( SIA_DbfCampo( oDbf, "CODIGO", "" ) ) )
      hArt[ "nombre"     ] := StrTran( HB_OemToAnsi( AllTrim( hb_ValToStr( cNombre ) ) ), "?", "" )
      hArt[ "unidad_sat" ] := AllTrim( hb_ValToStr( SIA_DbfCampo( oDbf, "UNIDAD_SAT", "" ) ) )
      hArt[ "clave_sat"  ] := AllTrim( hb_ValToStr( SIA_DbfCampo( oDbf, "CLAVE_SAT", "" ) ) )
      hArt[ "unidad"     ] := AllTrim( hb_ValToStr( SIA_DbfCampo( oDbf, "UNIDAD", "" ) ) )
      hArt[ "cantidad"   ] := SIA_DbfNum( oDbf, "CANTIDAD" )
      hArt[ "precio"     ] := SIA_DbfNum( oDbf, "PRECIO" )
      hArt[ "descto"     ] := SIA_DbfNum( oDbf, "DESCTO" )
      hArt[ "impor_iva"  ] := SIA_DbfNum( oDbf, "IMPOR_IVA" )
      hArt[ "iva_import" ] := SIA_DbfNum( oDbf, "IVA_IMPORT" )
      hArt[ "iva_porcen" ] := SIA_DbfNum( oDbf, "IVA_PORCEN" )
      hArt[ "subtotal"   ] := SIA_DbfNum( oDbf, "SUBTOTAL" )
      hArt[ "importe"    ] := SIA_DbfNum( oDbf, "IMPORTE" )
      hArt[ "isr"        ] := SIA_DbfNum( oDbf, "ISR" )
      hArt[ "exento"     ] := ( AllTrim( hb_ValToStr( SIA_DbfCampo( oDbf, "EXENTO", "" ) ) ) == "S" )
      AAdd( aArt, hArt )
      oDbf:Skip()
   ENDDO

   IF Len( aArt ) == 0
      AvisoGrande( "El folio " + hb_NToS( nFolioSIA ) + " de la caja " + AllTrim( cCaja ) + " no tiene artículos.", cTitulo )
      RETURN .F.
   ENDIF

   // Elegir que articulos (y cuantas piezas) se devuelven: un folio puede ser la
   // venta completa y la devolucion solo uno de sus articulos (MOEL 2026-12-23).
   aArt := SIA_ElegirArticulosNC( aArt, nFolioSIA, cCaja, cFolio )
   IF aArt == NIL
      RETURN .F.
   ENDIF

   FOR EACH hArt IN aArt
      // Base del IVA (subtotal_descuentos) y subtotal con IVA como en las facturas.
      hArt[ "subt_desc"  ] := hArt[ "impor_iva" ]
      hArt[ "subt_coniva"] := hArt[ "impor_iva" ]
      // Articulo con descuento: SIA da el SUBTOTAL ya con el descuento restado y el
      // sistema lo restaba otra vez (B00048041: 142.39 - 7.49 + 22.78 = 157.68 en
      // vez de 165.17; SW CFDI40108). El CFDI pide Importe = cantidad x precio,
      // Descuento aparte y la base del IVA = Importe - Descuento (2026-12-23).
      IF hArt[ "descto" ] > 0
         hArt[ "subtotal"    ] := Round( hArt[ "cantidad" ] * Round( hArt[ "precio" ], 2 ), 2 )
         hArt[ "subt_desc"   ] := Round( hArt[ "subtotal" ] - hArt[ "descto" ], 2 )
         hArt[ "subt_coniva" ] := hArt[ "subtotal" ]
      ENDIF
      nTotalFolio += hArt[ "importe" ]
      IF Empty( hArt[ "clave_sat" ] ) .OR. Empty( hArt[ "unidad_sat" ] )
         cSinSAT += IIF( Empty( cSinSAT ), "", ", " ) + hArt[ "codigo" ]
      ENDIF
   NEXT
   nTotalFolio := Round( nTotalFolio, 2 )
   IF ! Empty( cSinSAT )
      AvisoGrande( "Estos artículos del folio no tienen clave o unidad del SAT en SIA:" + CRLF + ;
                   Left( cSinSAT, 300 ) + CRLF + "Corríjalos en SIA y vuelva a importar.", cTitulo )
      RETURN .F.
   ENDIF

   nPartidas := ::oSQLDetalle:RecCount()

   // La NC ya tiene articulos de otros folios de SIA: sumar o reemplazar (como
   // en las facturas, que pueden llevar varios tickets). Si sus partidas son el
   // concepto de la captura (sin articulos de SIA) se pregunta si se conserva.
   // Varios conceptos (p. ej. 10 de pronto pago y 1 de devolucion, MOEL 2026-12-23):
   // el renglon de DEVOLUCION se cambia por los articulos y los demas se quedan.
   // Antes "Quitar concepto" borraba todos y "Conservar" contaba la devolucion dos veces.
   cAuto := SIA_ColAutoDetalle()
   aConc := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT " + IIF( Empty( cAuto ), "0", "`" + cAuto + "`" ) + " AS llave, nom_item, total " + ;
               "FROM facturas_detalle WHERE id_empresa=? AND folio_factura=? " + ;
               "AND COALESCE(rfc_alumno,'')<>'SIANC'", AppData:cIDCompany, cFolio ) )
   IF HB_ISARRAY( aConc )
      FOR EACH hConc IN aConc
         nConceptos++
         nTotConc += Val( hb_ValToStr( hConc[ "total" ] ) )
         cNom := SIA_Txt( hConc[ "nom_item" ] )
         IF ! hb_HHasKey( hGrupos, cNom )
            hGrupos[ cNom ] := { 0, 0 }
         ENDIF
         hGrupos[ cNom ][ 1 ]++
         hGrupos[ cNom ][ 2 ] += Val( hb_ValToStr( hConc[ "total" ] ) )
         IF "DEVOLU" $ Upper( cNom ) .AND. ! Empty( cAuto ) .AND. Val( hb_ValToStr( hConc[ "llave" ] ) ) > 0
            nDev++
            nTotDev += Val( hb_ValToStr( hConc[ "total" ] ) )
            cIdsDev += IIF( Empty( cIdsDev ), "", "," ) + hb_NToS( Val( hb_ValToStr( hConc[ "llave" ] ) ) )
         ENDIF
      NEXT
      FOR EACH cNom IN hb_HKeys( hGrupos )
         cConceptos += IIF( Empty( cConceptos ), "", ", " ) + cNom + ;
                       IIF( hGrupos[ cNom ][ 1 ] > 1, " (" + hb_NToS( hGrupos[ cNom ][ 1 ] ) + " renglones)", "" ) + " " + ;
                       AllTrim( Transform( hGrupos[ cNom ][ 2 ], "999,999,999.99" ) )
         IF "DEVOLU" $ Upper( cNom )
            cDev += IIF( Empty( cDev ), "", ", " ) + cNom + " " + AllTrim( Transform( hGrupos[ cNom ][ 2 ], "999,999,999.99" ) )
         ENDIF
      NEXT
   ENDIF
   nTotConc := Round( nTotConc, 2 )
   nTotDev  := Round( nTotDev, 2 )

   // El ticket no cuadra con la devolucion capturada: en vez de cambiar el
   // importe, los articulos pueden ir en la descripcion del concepto de
   // devolucion (sale en el CFDI y en el PDF); el importe no cambia.
   IF nDev == 1 .AND. Abs( nTotalFolio - nTotDev ) >= 0.01
      nOpcDesc := ElegirAccion( cTitulo, { ;
                     "El folio " + hb_NToS( nFolioSIA ) + " de la caja " + AllTrim( cCaja ) + ;
                     " no cuadra con la devoluci" + Chr(243) + "n capturada.", "", ;
                     { "Devoluci" + Chr(243) + "n en la nota", nTotDev }, ;
                     { "Art" + Chr(237) + "culos elegidos del folio", nTotalFolio }, ;
                     { "Diferencia", Round( nTotalFolio - nTotDev, 2 ) }, "", ;
                     "Poner en la descripci" + Chr(243) + "n: el concepto de devoluci" + Chr(243) + "n se queda con " + ;
                     AllTrim( Transform( nTotDev, "999,999,999.99" ) ) + " y lleva la lista de art" + Chr(237) + "culos.", ;
                     "Importar art" + Chr(237) + "culos: sigue como siempre (cambia los importes)." }, ;
                     "Poner en la descripci" + Chr(243) + "n", "Importar art" + Chr(237) + "culos", "Regresar" )
      IF nOpcDesc == 0
         RETURN .F.
      ENDIF
      IF nOpcDesc == 1
         cDescArt := "Devoluci" + Chr(243) + "n, folio " + AllTrim( cCaja ) + "-" + hb_NToS( nFolioSIA ) + ":"
         FOR EACH hArt IN aArt
            cDescArt += IIF( hArt:__enumIndex() == 1, " ", "; " ) + ;
                        hb_NToS( hArt[ "cantidad" ] ) + " " + hArt[ "codigo" ] + " " + hArt[ "nombre" ]
         NEXT
         cDescArt := Left( cDescArt, 900 )
         IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
                 "UPDATE facturas_detalle SET descripcion_item=? WHERE id_empresa=? AND folio_factura=? " + ;
                 "AND `" + cAuto + "`=?", cDescArt, AppData:cIDCompany, cFolio, Val( cIdsDev ) ) )
            AvisoGrande( "No se pudo grabar la descripci" + Chr(243) + "n." + CRLF + ;
                         hb_ValToStr( AppData:oMySQLMain:cLastError ), cTitulo )
            RETURN .F.
         ENDIF
         ::oSQLDetalle:Refresh()
         ::oBrwDetalle:Refresh()
         InfoGrande( "La lista de art" + Chr(237) + "culos qued" + Chr(243) + " en la descripci" + Chr(243) + "n del concepto de devoluci" + Chr(243) + "n." + CRLF + ;
                     "El importe de la nota no cambi" + Chr(243) + " (" + AllTrim( Transform( nTotDev, "999,999,999.99" ) ) + ")." + CRLF + CRLF + ;
                     Left( cDescArt, 300 ), cTitulo )
         RETURN .T.
      ENDIF
   ENDIF

   IF ::NCConArticulosSIA( cFolio )
      aPrev := AppData:oMySQLMain:QueryArray( AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT DISTINCT TRIM(matricula_alumno) FROM facturas_detalle " + ;
                  "WHERE id_empresa=? AND folio_factura=? AND rfc_alumno='SIANC' ORDER BY 1", ;
                  AppData:cIDCompany, cFolio ) )
      IF HB_ISARRAY( aPrev )
         FOR EACH aF IN aPrev
            cFoliosPrev += IIF( Empty( cFoliosPrev ), "", ", " ) + SIA_Txt( aF[ 1 ] )
            IF SIA_Txt( aF[ 1 ] ) == hb_NToS( nFolioSIA )
               lYaEsta := .T.
            ENDIF
         NEXT
      ENDIF
      lSumar := PreguntaGrande( "La nota de crédito ya tiene artículos de los folios de SIA: " + cFoliosPrev + "." + CRLF + CRLF + ;
                                "¿Sumar los artículos del folio " + hb_NToS( nFolioSIA ) + " a los que ya tiene, " + ;
                                "o reemplazar los que tiene por los de este folio?", ;
                                cTitulo, "Sumar folio", "Reemplazar" )
      IF lSumar .AND. lYaEsta
         AvisoGrande( "El folio " + hb_NToS( nFolioSIA ) + " ya está importado en esta nota de crédito: " + ;
                      "no se puede sumar dos veces." + CRLF + "Para volver a traerlo elija Reemplazar.", cTitulo )
         RETURN .F.
      ENDIF
      // Reemplazar con concepto de la captura: se pregunta si el concepto es la
      // misma devolucion (se quita) o un descuento aparte (se queda). Antes se
      // quedaba siempre y la devolucion contaba dos veces (MOEL, 2026-12-22).
      lConserva := ( nConceptos > 0 )
      IF ! lSumar .AND. nConceptos == 1
         lConserva := SIA_PreguntaConceptoNC( cConceptos, nTotConc, nFolioSIA, nTotalFolio, cTitulo )
      ELSEIF nConceptos > 1 .AND. nDev > 0
         lQuitarDev := SIA_PreguntaDevolucionNC( cConceptos, cDev, nTotDev, nFolioSIA, nTotalFolio, cTitulo )
      ENDIF
      cBorrar   := IIF( lConserva, " AND rfc_alumno='SIANC'", "" )
   ELSEIF nConceptos == 1
      lConserva := SIA_PreguntaConceptoNC( cConceptos, nTotConc, nFolioSIA, nTotalFolio, cTitulo )
      lSumar := lConserva
   ELSEIF nConceptos > 1
      // Varios conceptos: siempre se conservan; solo se puede quitar el de devolucion.
      IF nDev > 0
         lQuitarDev := SIA_PreguntaDevolucionNC( cConceptos, cDev, nTotDev, nFolioSIA, nTotalFolio, cTitulo )
      ELSEIF ! PreguntaGrande( "La nota de crédito tiene " + hb_NToS( nConceptos ) + " conceptos: " + cConceptos + "." + CRLF + ;
                               "Ninguno es de devolución." + CRLF + CRLF + ;
                               "Los artículos del folio " + hb_NToS( nFolioSIA ) + " (" + ;
                               AllTrim( Transform( nTotalFolio, "999,999,999.99" ) ) + ") se suman a los conceptos.", ;
                               cTitulo, "Sumar artículos", "Regresar" )
         RETURN .F.
      ENDIF
      lConserva := .T.
      lSumar    := .T.
   ENDIF
   nTotalEsperado := Round( nTotalFolio + IIF( lSumar, nTotalAntes, IIF( lConserva, nTotConc, 0 ) ) - ;
                            IIF( lQuitarDev, nTotDev, 0 ), 2 )
   DO CASE
   CASE lSumar
      cDetalle := "Se suman a las " + hb_NToS( nPartidas ) + " partidas actuales" + ;
                  IIF( Empty( cFoliosPrev ), "", " (folios " + cFoliosPrev + ")" )
   CASE lConserva
      cDetalle := "Se reemplazan los artículos de SIA y se conserva: " + cConceptos
   OTHERWISE
      cDetalle := "Se reemplazan las " + hb_NToS( nPartidas ) + " partidas actuales de la nota de crédito"
   ENDCASE
   IF lQuitarDev
      cDetalle += "; se quita el renglón " + cDev
   ENDIF
   IF lSumar .OR. lConserva
      cDetalle += "; total aproximado de la nota: " + AllTrim( Transform( nTotalEsperado, "999,999,999.99" ) )
   ENDIF
   cDetalle += "."
   nAplicado := Round( Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                   "SELECT COALESCE(SUM(importe_aplicado_cxc),0) FROM det_complemento_pagos " + ;
                   "WHERE id_empresa=? AND folio_factura=?", AppData:cIDCompany, cFolio ) ) ) ), 2 )

   aLineas := { { "Nota de crédito", cFolio, "V" }, ;
                { "Total actual", AllTrim( Transform( nTotalAntes, "999,999,999.99" ) ) }, ;
                { "Folio de SIA", "Caja " + AllTrim( cCaja ) + ", folio " + hb_NToS( nFolioSIA ), "V" }, ;
                { "Artículos", hb_NToS( Len( aArt ) ) }, ;
                { "Total del folio", AllTrim( Transform( nTotalFolio, "999,999,999.99" ) ), "V" }, ;
                cDetalle, ;
                "En SIA no se marca nada: el folio queda igual." }
   IF nAplicado > 0 .AND. Round( Abs( nAplicado - nTotalEsperado ), 2 ) > 0.01
      AAdd( aLineas, "Aplicado a las facturas relacionadas: " + AllTrim( Transform( nAplicado, "999,999,999.99" ) ) + ;
                     ". Con una sola factura relacionada se ajusta solo al total nuevo; con varias, repártalo en Documentos relacionados." )
   ENDIF

   IF ! ConfirmarAccion( cTitulo, aLineas, "Importar artículos", "Regresar", .F. )
      RETURN .F.
   ENDIF

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF

   cError := ""
   TRY
      IF ! AppData:oMySQLMain:BeginTrans()
         cError := "No se pudo iniciar la transacción."
      ELSE
         lTrans := .T.
         // Sumar: se conservan las partidas actuales (articulos de otros folios).
         IF ! lSumar .AND. ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
                 "DELETE FROM facturas_detalle WHERE id_empresa=? AND folio_factura=?" + cBorrar, ;
                 AppData:cIDCompany, cFolio ) )
            cError := "No se pudieron borrar las partidas actuales: " + hb_ValToStr( AppData:oMySQLMain:cLastError )
         ENDIF
         // Renglon(es) de devolucion que cambian por los articulos.
         IF Empty( cError ) .AND. lQuitarDev .AND. ! Empty( cIdsDev ) .AND. ;
            ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
                 "DELETE FROM facturas_detalle WHERE id_empresa=? AND folio_factura=? AND `" + cAuto + "` IN (" + cIdsDev + ")", ;
                 AppData:cIDCompany, cFolio ) )
            cError := "No se pudo quitar el renglón de devolución: " + hb_ValToStr( AppData:oMySQLMain:cLastError )
         ENDIF
         FOR EACH hArt IN aArt
            IF ! Empty( cError )
               EXIT
            ENDIF
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "INSERT INTO facturas_detalle (" + ;
               "id_empresa, folio_factura, fecha_factura, id_item, nom_item, unidad_sat, clave_sat, " + ;
               "unidad, cantidad, precio, precio_descto, descto1, descuento, subtotal_descuentos, " + ;
               "retener_isr, isr_retenido, tipo_iva, precio_iva, subtotal_coniva, iva_importe, " + ;
               "iva_porciento, subtotal, total, matricula_alumno, rfc_alumno ) " + ;
               "VALUES (?,?,?,?,?,?,?,?,?,?,0,0,?,?,?,?,?,?,?,?,?,?,?,?,'SIANC')", ;
               AppData:cIDCompany, cFolio, ::FechaCaptura(), hArt[ "codigo" ], hArt[ "nombre" ], ;
               hArt[ "unidad_sat" ], hArt[ "clave_sat" ], hArt[ "unidad" ], hArt[ "cantidad" ], hArt[ "precio" ], ;
               hArt[ "descto" ], hArt[ "subt_desc" ], ;
               IIF( hArt[ "isr" ] > 0, 0.0125, 0 ), hArt[ "isr" ], ;
               IIF( hArt[ "exento" ], "Sin IVA", "IVA Incluido" ), hArt[ "precio" ], ;
               IIF( hArt[ "exento" ], 0, hArt[ "subt_coniva" ] ), ;
               IIF( hArt[ "exento" ], 0, hArt[ "iva_import" ] ), ;
               IIF( hArt[ "exento" ], 0, hArt[ "iva_porcen" ] ), ;
               hArt[ "subtotal" ], hArt[ "importe" ], hb_NToS( nFolioSIA ) )
            IF ! AppData:oMySQLMain:Execute( cSQL )
               cError := "No se pudo grabar el artículo " + hArt[ "codigo" ] + ": " + hb_ValToStr( AppData:oMySQLMain:cLastError )
            ENDIF
         NEXT
         IF Empty( cError )
            IF ! AppData:oMySQLMain:CommitTrans()
               cError := "No se pudo confirmar la transacción."
               AppData:oMySQLMain:RollBackTrans()
            ENDIF
         ELSE
            AppData:oMySQLMain:RollBackTrans()
         ENDIF
         lTrans := .F.
      ENDIF
   CATCH oErr
      IF lTrans
         AppData:oMySQLMain:RollBackTrans()
      ENDIF
      cError := "Error al importar: " + hb_ValToStr( oErr:Description )
   END TRY

   ::oSQLDetalle:Refresh()
   ::oBrwDetalle:Refresh()

   IF ! Empty( cError )
      AvisoGrande( cError + CRLF + "La nota de crédito se quedó como estaba.", cTitulo )
      RETURN .F.
   ENDIF

   ::CalculaTotal( .T. )

   nTotalNC := Round( Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT total FROM facturas_historico WHERE id_empresa=? AND folio_factura=?", ;
                  AppData:cIDCompany, cFolio ) ) ) ), 2 )

   aHecho := { { "Nota de crédito", cFolio, "V" }, ;
               { "Artículos importados", hb_NToS( Len( aArt ) ) + " del folio " + hb_NToS( nFolioSIA ) + ;
                                         " (caja " + AllTrim( cCaja ) + ")" + ;
                                         IIF( lSumar .AND. ! Empty( cFoliosPrev ), ", sumados a los folios " + cFoliosPrev, "" ) }, ;
               { "Total de la nota", AllTrim( Transform( nTotalNC, "999,999,999.99" ) ), "V" } }
   IF lConserva
      AAdd( aHecho, { "También lleva", cConceptos } )
   ENDIF
   ::AjustarAplicadoNC( cFolio, @cHechoAp, @cAvisoAp )
   IF ! Empty( cHechoAp )
      AAdd( aHecho, cHechoAp )
   ENDIF
   aPend := {}
   IF ! Empty( cAvisoAp )
      AAdd( aPend, cAvisoAp )
   ENDIF
   ResultadoAccion( cTitulo, aHecho, aPend )

   ::oBrwDetalle:SetFocus( .T. )

RETURN .T.

//------------------------------------------------------------------------------
// NC con articulos importados de SIA: deja lo aplicado a sus facturas igual al
// total de la NC (el timbrado exige que cuadren).
// - Una factura relacionada: su primer renglon lleva el total y los demas 0.
// - Varias facturas: no se reparte solo; si no suman el total, cAviso lo dice.
// - Total mayor que el saldo de la factura en CxC: cAviso (al timbrar solo se
//   aplica el saldo).
// cHecho y cAviso por referencia. .F. = quedo algo por corregir.
//------------------------------------------------------------------------------
METHOD AjustarAplicadoNC( cFolio, cHecho, cAviso ) CLASS TFormFacturaSIA

   LOCAL nTotal, aFac, hFac, nSuma := 0, cUUID, cFolioFac, nAplicado, xSaldo, nSaldo
   LOCAL lOk := .T.

   cHecho := ""
   cAviso := ""
   cFolio := AllTrim( hb_ValToStr( cFolio ) )
   IF Empty( cFolio )
      RETURN .F.
   ENDIF

   nTotal := Round( Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                "SELECT total FROM facturas_historico WHERE id_empresa=? AND folio_factura=?", ;
                AppData:cIDCompany, cFolio ) ) ) ), 2 )

   aFac := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT uuid, MAX(folio_interno) AS folio_interno, " + ;
              "SUM(COALESCE(importe_aplicado_cxc,0)) AS aplicado " + ;
              "FROM det_complemento_pagos WHERE id_empresa=? AND folio_factura=? " + ;
              "AND COALESCE(uuid,'')<>'' GROUP BY uuid", ;
              AppData:cIDCompany, cFolio ) )
   IF ! HB_ISARRAY( aFac ) .OR. Len( aFac ) == 0
      cAviso := "La nota de crédito " + cFolio + " no tiene facturas relacionadas: " + ;
                "relaciónela en Documentos relacionados antes de timbrar."
      RETURN .F.
   ENDIF

   IF Len( aFac ) > 1
      FOR EACH hFac IN aFac
         nSuma += Val( hb_ValToStr( hFac[ "aplicado" ] ) )
      NEXT
      nSuma := Round( nSuma, 2 )
      IF Round( Abs( nSuma - nTotal ), 2 ) > 0.01
         cAviso := "La nota relaciona " + hb_NToS( Len( aFac ) ) + " facturas: reparta el total de " + ;
                   AllTrim( Transform( nTotal, "999,999,999.99" ) ) + " en Documentos relacionados " + ;
                   "(hoy suman " + AllTrim( Transform( nSuma, "999,999,999.99" ) ) + ")."
         RETURN .F.
      ENDIF
      cHecho := "Aplicado a sus " + hb_NToS( Len( aFac ) ) + " facturas: " + AllTrim( Transform( nTotal, "999,999,999.99" ) )
      RETURN .T.
   ENDIF

   cUUID     := AllTrim( hb_ValToStr( aFac[ 1 ][ "uuid" ] ) )
   cFolioFac := AllTrim( hb_ValToStr( aFac[ 1 ][ "folio_interno" ] ) )
   nAplicado := Round( Val( hb_ValToStr( aFac[ 1 ][ "aplicado" ] ) ), 2 )

   IF Abs( nAplicado - nTotal ) > 0.005
      IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
              "UPDATE det_complemento_pagos SET importe_aplicado_cxc=0, importe_pago=0, subtotal_pago=0 " + ;
              "WHERE id_empresa=? AND folio_factura=? AND uuid=?", ;
              AppData:cIDCompany, cFolio, cUUID ) ) .OR. ;
         ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
              "UPDATE det_complemento_pagos SET importe_aplicado_cxc=?, importe_pago=?, subtotal_pago=? " + ;
              "WHERE id_empresa=? AND folio_factura=? AND uuid=? LIMIT 1", ;
              nTotal, nTotal, nTotal, AppData:cIDCompany, cFolio, cUUID ) )
         cAviso := "No se pudo ajustar lo aplicado a la factura " + cFolioFac + ": " + ;
                   hb_ValToStr( AppData:oMySQLMain:cLastError ) + CRLF + ;
                   "Corríjalo en Documentos relacionados antes de timbrar."
         RETURN .F.
      ENDIF
   ENDIF
   cHecho := "Aplicado a la factura " + cFolioFac + ": " + AllTrim( Transform( nTotal, "999,999,999.99" ) )

   // Saldo de la factura en CxC (sin cargo activo: -1, no se revisa).
   xSaldo := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                "SELECT COALESCE(SUM(saldo_documento),-1) FROM mov_clientes_detalle " + ;
                "WHERE id_empresa=? AND tipo_movimiento='CARGO' " + ;
                "AND COALESCE(estatus,'')<>'CANCELADO' AND uuid=?", ;
                AppData:cIDCompany, cUUID ) )
   nSaldo := IIF( HB_ISNUMERIC( xSaldo ), xSaldo, Val( hb_ValToStr( xSaldo ) ) )
   nSaldo := Round( nSaldo, 2 )
   IF nSaldo >= 0
      IF nTotal > nSaldo + 0.005
         cAviso := "La nota (" + AllTrim( Transform( nTotal, "999,999,999.99" ) ) + ") es mayor que el saldo " + ;
                   "de la factura " + cFolioFac + " en CxC (" + AllTrim( Transform( nSaldo, "999,999,999.99" ) ) + ")." + CRLF + ;
                   "Al timbrar solo se aplicará el saldo. Revise los artículos o la factura relacionada."
         lOk := .F.
      ENDIF
   ENDIF

RETURN lOk

//------------------------------------------------------------------------------
// .T. si la NC tiene partidas importadas de un folio de SIA (rfc_alumno='SIANC').
//------------------------------------------------------------------------------
METHOD NCConArticulosSIA( cFolio ) CLASS TFormFacturaSIA

   cFolio := AllTrim( hb_ValToStr( cFolio ) )
   IF Empty( cFolio )
      RETURN .F.
   ENDIF

RETURN Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
          "SELECT COUNT(*) FROM facturas_detalle WHERE id_empresa=? AND folio_factura=? AND rfc_alumno='SIANC'", ;
          AppData:cIDCompany, cFolio ) ) ) ) > 0

//------------------------------------------------------------------------------
// .T. si la partida actual (oSQLDetalle) es un articulo importado de SIA.
//------------------------------------------------------------------------------
METHOD EsArticuloSIA() CLASS TFormFacturaSIA

   LOCAL lSIA := .F.

   TRY
      IF ::oSQLDetalle:lOpen .AND. ! ::oSQLDetalle:Eof()
         lSIA := ( Upper( AllTrim( hb_ValToStr( ::oSQLDetalle:rfc_alumno ) ) ) == "SIANC" )
      ENDIF
   CATCH
      lSIA := .F.
   END TRY

RETURN lSIA

//------------------------------------------------------------------------------
// La NC ya tiene el concepto de la captura (Documentos relacionados) y se le van
// a importar los articulos de un folio de SIA. .T. = conservar el concepto (es un
// descuento aparte); .F. = quitarlo (el concepto ES la devolucion: si se queda,
// la devolucion cuenta dos veces). Enter = quitarlo. Si los importes son casi
// iguales se dice que casi seguro es la misma devolucion.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_PreguntaConceptoNC( cConceptos, nTotConc, nFolioSIA, nTotalFolio, cTitulo )
   LOCAL cTexto

   cTexto := "La nota de crédito ya tiene este concepto: " + cConceptos + "." + CRLF + ;
             "Los artículos del folio " + hb_NToS( nFolioSIA ) + " de SIA suman " + ;
             AllTrim( Transform( nTotalFolio, "999,999,999.99" ) ) + "." + CRLF + CRLF
   IF Abs( Round( nTotConc - nTotalFolio, 2 ) ) <= 1
      cTexto += "Son casi del mismo importe: casi seguro el concepto ES esta devolución." + CRLF + CRLF
   ENDIF
   cTexto += "- Si el concepto es la devolución: QUÍTELO. La nota queda solo con los artículos " + ;
             "(" + AllTrim( Transform( nTotalFolio, "999,999,999.99" ) ) + ") y no se cuenta dos veces." + CRLF + ;
             "- Consérvelo solo si es un descuento aparte: la nota sumará los dos " + ;
             "(" + AllTrim( Transform( Round( nTotConc + nTotalFolio, 2 ), "999,999,999.99" ) ) + ")."

RETURN ! PreguntaGrande( cTexto, cTitulo, "Quitar concepto", "Conservar y sumar" )

//------------------------------------------------------------------------------
// Importar articulos a la NC: lista del folio con casillas para marcar los que se
// devuelven (todos marcados al abrir; "Ninguno" para una venta grande) y, de los
// marcados con mas de una pieza, cuantas se devuelven (los importes se ajustan en
// proporcion). Un solo articulo: sin preguntar. NIL = Regresar.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_ElegirArticulosNC( aArt, nFolioSIA, cCaja, cFolioNC )

   LOCAL oForm, oPanel, oTree, oLbTotal, oFont, oFontB, oFontTit, oFontLista
   LOCAL hArt, aSel, nI, nCant, lOk
   LOCAL nAncho := 960, nAlto := 600, nMargen := 20

   IF Len( aArt ) == 1
      RETURN aArt
   ENDIF

   DO WHILE .T.

      oFont      := TFont():Create( "Segoe UI", 11, 0, 400 )
      oFontB     := TFont():Create( "Segoe UI", 11, 0, 700 )
      oFontTit   := TFont():Create( "Segoe UI", 14, 0, 700 )
      oFontLista := TFont():Create( "Consolas", 11, 0, 400 )

      WITH OBJECT oForm := TForm():New( Application:oMainForm )
         :SetClientSize( nAncho, nAlto )
         :cText     := "Artículos que se devuelven - nota de crédito " + cFolioNC
         :lCentered := .T.
         :Create()
      END

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, 14, nAncho - 2 * nMargen, 30 )
         :cText := "Folio " + hb_NToS( nFolioSIA ) + " de la caja " + AllTrim( cCaja ) + ": " + ;
                   hb_NToS( Len( aArt ) ) + " artículos"
         :lParentFont := .F.
         :oFont := oFontTit
         :nClrText := RGB( 20, 50, 100 )
         :Create()
      END

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, 48, nAncho - 2 * nMargen, 24 )
         :cText := "Marque solo los artículos que se devuelven. Si el folio es la venta completa, " + ;
                   "use Ninguno y marque los que regresan."
         :lParentFont := .F.
         :oFont := oFont
         :nClrText := RGB( 90, 90, 90 )
         :Create()
      END

      WITH OBJECT oTree := TTreeView():New( oForm )
         :SetBounds( nMargen, 80, nAncho - 2 * nMargen, nAlto - 80 - 120 )
         FOR EACH hArt IN aArt
            :AddItem( PadR( hArt[ "codigo" ], 14 ) + " " + PadR( Left( hArt[ "nombre" ], 44 ), 44 ) + ;
                      Str( hArt[ "cantidad" ], 9, 2 ) + " pz " + ;
                      Transform( hArt[ "importe" ], "999,999.99" ),,,, .T. )
         NEXT
         :lCheckBoxes := .T.
         :lParentFont := .F.
         :oFont := oFontLista
         :Create()
      END

      WITH OBJECT oLbTotal := TLabel():New( oForm )
         :SetBounds( nMargen, nAlto - 110, nAncho - 2 * nMargen, 28 )
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      oLbTotal:cText := SIA_TextoArticulosSel( oTree, aArt )
      oTree:OnlButtonUp := {|| oLbTotal:cText := SIA_TextoArticulosSel( oTree, aArt ) }
      oTree:OnKeyUp     := {|| oLbTotal:cText := SIA_TextoArticulosSel( oTree, aArt ) }

      WITH OBJECT oPanel := TPanel():New( oForm )
         :SetBounds( 0, nAlto - 64, nAncho, 64 )
         :nAlign := alBOTTOM
         :Create()
      END

      WITH OBJECT TButton():New( oPanel )
         :SetBounds( nMargen, 12, 120, 40 )
         :cText := "Todos"
         :lParentFont := .F.
         :oFont := oFont
         :OnClick := {|| AEval( oTree:aItems, {| o | o:lChecked := .T. } ), oTree:Refresh(), ;
                         oLbTotal:cText := SIA_TextoArticulosSel( oTree, aArt ) }
         :Create()
      END

      WITH OBJECT TButton():New( oPanel )
         :SetBounds( nMargen + 130, 12, 120, 40 )
         :cText := "Ninguno"
         :lParentFont := .F.
         :oFont := oFont
         :OnClick := {|| AEval( oTree:aItems, {| o | o:lChecked := .F. } ), oTree:Refresh(), ;
                         oLbTotal:cText := SIA_TextoArticulosSel( oTree, aArt ) }
         :Create()
      END

      WITH OBJECT TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 180, 12, 180, 40 )
         :cText := "Continuar"
         :lParentFont := .F.
         :oFont := oFontB
         :nModalResult := mrOK
         :lDefault := .T.
         :Create()
      END

      WITH OBJECT TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 180 - 16 - 140, 12, 140, 40 )
         :cText := "Regresar"
         :lParentFont := .F.
         :oFont := oFont
         :nModalResult := mrCANCEL
         :lCancel := .T.
         :Create()
      END

      oForm:ShowModal()
      lOk  := ( oForm:nModalResult == mrOK )
      aSel := {}
      IF lOk
         FOR nI := 1 TO Min( Len( oTree:aItems ), Len( aArt ) )
            IF oTree:aItems[ nI ]:lChecked
               AAdd( aSel, aArt[ nI ] )
            ENDIF
         NEXT
      ENDIF
      oForm:End()

      IF ! lOk
         RETURN NIL
      ENDIF
      IF Len( aSel ) > 0
         EXIT
      ENDIF
      AvisoGrande( "Marque al menos un artículo.", "Artículos que se devuelven" )
   ENDDO

   // Cuantas piezas de cada articulo marcado (solo si tiene mas de una).
   FOR EACH hArt IN aSel
      IF hArt[ "cantidad" ] > 1
         nCant := SIA_PedirCantidadNC( hArt )
         IF nCant <= 0
            RETURN NIL
         ENDIF
         IF nCant < hArt[ "cantidad" ]
            SIA_AjustarCantidadNC( hArt, nCant )
         ENDIF
      ENDIF
   NEXT

RETURN aSel

//------------------------------------------------------------------------------
// Texto del total marcado en la lista de articulos.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_TextoArticulosSel( oTree, aArt )
   LOCAL nI, nSel := 0, nTotal := 0

   FOR nI := 1 TO Min( Len( oTree:aItems ), Len( aArt ) )
      IF oTree:aItems[ nI ]:lChecked
         nSel++
         nTotal += aArt[ nI ][ "importe" ]
      ENDIF
   NEXT

RETURN "Marcados: " + hb_NToS( nSel ) + " de " + hb_NToS( Len( aArt ) ) + ;
       "     Total marcado: $ " + AllTrim( Transform( Round( nTotal, 2 ), "999,999,999.99" ) )

//------------------------------------------------------------------------------
// Piezas que se devuelven de un articulo (1 a las vendidas). 0 = Regresar.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_PedirCantidadNC( hArt )

   LOCAL oForm, oPanel, oEdCant, oFont, oFontB, oFontNum, lOk, nCant
   LOCAL nAncho := 620, nAlto := 260, nMargen := 24

   DO WHILE .T.
      oFont    := TFont():Create( "Segoe UI", 11, 0, 400 )
      oFontB   := TFont():Create( "Segoe UI", 11, 0, 700 )
      oFontNum := TFont():Create( "Segoe UI", 18, 0, 700 )

      WITH OBJECT oForm := TForm():New( Application:oMainForm )
         :SetClientSize( nAncho, nAlto )
         :cText     := "Piezas que se devuelven"
         :lCentered := .T.
         :Create()
      END

      WITH OBJECT oEdCant := TEdit():New( oForm )
         :SetBounds( nMargen, 110, 200, 42 )
         :lParentFont := .F.
         :oFont := oFontNum
         :Value := AllTrim( Str( hArt[ "cantidad" ], 12, 2 ) )
         :Create()
      END

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, 18, nAncho - 2 * nMargen, 50 )
         :cText := hArt[ "codigo" ] + "  " + Left( hArt[ "nombre" ], 60 )
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, 76, nAncho - 2 * nMargen, 26 )
         :cText := "En el folio: " + AllTrim( Str( hArt[ "cantidad" ], 12, 2 ) ) + " piezas. " + ;
                   "¿Cuántas se devuelven?"
         :lParentFont := .F.
         :oFont := oFont
         :Create()
      END

      WITH OBJECT oPanel := TPanel():New( oForm )
         :SetBounds( 0, nAlto - 64, nAncho, 64 )
         :nAlign := alBOTTOM
         :Create()
      END

      WITH OBJECT TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 160, 12, 160, 40 )
         :cText := "Aceptar"
         :lParentFont := .F.
         :oFont := oFontB
         :nModalResult := mrOK
         :lDefault := .T.
         :Create()
      END

      WITH OBJECT TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 160 - 16 - 140, 12, 140, 40 )
         :cText := "Regresar"
         :lParentFont := .F.
         :oFont := oFont
         :nModalResult := mrCANCEL
         :lCancel := .T.
         :Create()
      END

      oForm:ShowModal()
      lOk   := ( oForm:nModalResult == mrOK )
      nCant := Val( StrTran( AllTrim( hb_ValToStr( oEdCant:Value ) ), ",", "" ) )
      oForm:End()

      IF ! lOk
         RETURN 0
      ENDIF
      IF nCant > 0 .AND. nCant <= hArt[ "cantidad" ]
         EXIT
      ENDIF
      AvisoGrande( "La cantidad debe ser mayor que 0 y no mayor que " + ;
                   AllTrim( Str( hArt[ "cantidad" ], 12, 2 ) ) + ".", "Piezas que se devuelven" )
   ENDDO

RETURN nCant

//------------------------------------------------------------------------------
// Devuelve solo nCant piezas: cantidad e importes del folio en proporcion.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_AjustarCantidadNC( hArt, nCant )
   LOCAL nFactor := nCant / hArt[ "cantidad" ], cCampo

   FOR EACH cCampo IN { "descto", "impor_iva", "iva_import", "subtotal", "importe", "isr" }
      hArt[ cCampo ] := Round( hArt[ cCampo ] * nFactor, 2 )
   NEXT
   hArt[ "cantidad" ] := nCant

RETURN NIL

//------------------------------------------------------------------------------
// NC con varios conceptos y renglon(es) de DEVOLUCION: .T. = cambiar ese renglon
// por los articulos del folio (los demas conceptos se quedan); .F. = sumar los
// articulos sin quitar nada. Enter = cambiar.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_PreguntaDevolucionNC( cConceptos, cDev, nTotDev, nFolioSIA, nTotalFolio, cTitulo )
   LOCAL cTexto

   cTexto := "La nota de crédito tiene estos conceptos: " + cConceptos + "." + CRLF + CRLF + ;
             "¿Cambiar el renglón de devolución (" + cDev + ") por los artículos del folio " + ;
             hb_NToS( nFolioSIA ) + " (" + AllTrim( Transform( nTotalFolio, "999,999,999.99" ) ) + ")?" + CRLF + ;
             "Los demás conceptos se quedan igual."
   IF Abs( Round( nTotDev - nTotalFolio, 2 ) ) > 0.01
      cTexto += CRLF + CRLF + "OJO: la devolución era de " + AllTrim( Transform( nTotDev, "999,999,999.99" ) ) + ;
                " y el folio suma " + AllTrim( Transform( nTotalFolio, "999,999,999.99" ) ) + ": el total de la nota cambia."
   ENDIF

RETURN PreguntaGrande( cTexto, cTitulo, "Cambiar devolución", "Sumar sin quitar" )

//------------------------------------------------------------------------------
// Columna autonumerica de facturas_detalle ("" si no se encuentra).
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_ColAutoDetalle()
   LOCAL xCol := AppData:oMySQLMain:QueryValue( ;
      "SELECT COLUMN_NAME FROM information_schema.COLUMNS " + ;
      "WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='facturas_detalle' " + ;
      "AND LOWER(EXTRA) LIKE '%auto_increment%' LIMIT 1" )
RETURN IIF( HB_ISCHAR( xCol ), AllTrim( xCol ), "" )

//------------------------------------------------------------------------------
// Caja y folio de SIA para importar sus articulos a la nota de credito cFolioNC.
// nIdxCaja (indice en aCajas) y nFolio por referencia. .F. = Regresar.
// El folio se crea primero (recibe el foco) y "Buscar folio" solo se habilita
// con un folio numerico: no hace falta el aviso de "capture el folio".
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_PedirFolioNC( cFolioNC, aCajas, nIdxCaja, nFolio )

   LOCAL oForm, oPanel, oCbxCaja, oEdFolio, oBtnOk, aCaja
   LOCAL oFont, oFontB, oFontTit, oFontFolio
   LOCAL lOk
   LOCAL nAncho := 560, nAlto := 350, nMargen := 24
   LOCAL nYCaja := 92, nYFolio := 162

   DO WHILE .T.

      // Fuentes nuevas en cada vuelta: oForm:End() destruye las de sus controles
      // (con las de la vuelta anterior las letras salian descompuestas).
      oFont      := TFont():Create( "Segoe UI", 11, 0, 400 )
      oFontB     := TFont():Create( "Segoe UI", 11, 0, 700 )
      oFontTit   := TFont():Create( "Segoe UI", 14, 0, 700 )
      oFontFolio := TFont():Create( "Segoe UI", 18, 0, 700 )

      WITH OBJECT oForm := TForm():New( Application:oMainForm )
         :SetClientSize( nAncho, nAlto )
         :cText     := "Importar artículos a la nota de crédito " + cFolioNC
         :lCentered := .T.
         :Create()
      END

      // Folio primero: es el primer control con tabulador y recibe el foco.
      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nYFolio, nAncho - 2 * nMargen, 24 )
         :cText := "Folio de SIA:"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END

      WITH OBJECT oEdFolio := TEdit():New( oForm )
         :SetBounds( nMargen, nYFolio + 26, 240, 42 )
         :lParentFont := .F.
         :oFont := oFontFolio
         :Value := IIF( nFolio > 0, hb_NToS( nFolio ), "" )
         :Create()
      END

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, 18, nAncho - 2 * nMargen, 30 )
         :cText := "Importar artículos desde folio SIA"
         :lParentFont := .F.
         :oFont := oFontTit
         :nClrText := RGB( 20, 50, 100 )
         :Create()
      END

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, 56, nAncho - 2 * nMargen, 24 )
         :cText := "Ticket o devolución del punto de venta. Se usan sus cantidades y precios."
         :lParentFont := .F.
         :oFont := oFont
         :nClrText := RGB( 90, 90, 90 )
         :Create()
      END

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nYCaja, nAncho - 2 * nMargen, 24 )
         :cText := "Caja:"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END

      WITH OBJECT oCbxCaja := TCombobox():New( oForm )
         :SetBounds( nMargen, nYCaja + 26, nAncho - 2 * nMargen, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :nStyle := csDROPDOWNLIST
         :Create()
      END
      FOR EACH aCaja IN aCajas
         oCbxCaja:AddItem( AllTrim( hb_ValToStr( aCaja[ 1 ] ) ) + "  " + AllTrim( hb_ValToStr( aCaja[ 2 ] ) ) )
      NEXT
      IF nIdxCaja >= 1 .AND. nIdxCaja <= Len( aCajas )
         oCbxCaja:nIndex := nIdxCaja
      ENDIF

      WITH OBJECT oPanel := TPanel():New( oForm )
         :SetBounds( 0, nAlto - 64, nAncho, 64 )
         :nAlign := alBOTTOM
         :Create()
      END

      WITH OBJECT oBtnOk := TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 180, 12, 180, 40 )
         :cText := "Buscar folio"
         :lParentFont := .F.
         :oFont := oFontB
         :nModalResult := mrOK
         :lDefault := .T.
         :Create()
      END

      WITH OBJECT TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 180 - 16 - 140, 12, 140, 40 )
         :cText := "Regresar"
         :lParentFont := .F.
         :oFont := oFont
         :nModalResult := mrCANCEL
         :lCancel := .T.
         :Create()
      END

      // "Buscar folio" solo con folio numerico (Enter tampoco pasa sin folio).
      oBtnOk:lEnabled  := SIA_FolioValido( oEdFolio:Value )
      oEdFolio:OnChange := {| o | oBtnOk:lEnabled := SIA_FolioValido( o:cText ) }

      oForm:ShowModal()
      lOk      := ( oForm:nModalResult == mrOK )
      nIdxCaja := oCbxCaja:nIndex
      nFolio   := Int( Val( AllTrim( hb_ValToStr( oEdFolio:Value ) ) ) )
      oForm:End()

      IF ! lOk
         RETURN .F.
      ENDIF

      DO CASE
      CASE ! HB_ISNUMERIC( nIdxCaja ) .OR. nIdxCaja < 1 .OR. nIdxCaja > Len( aCajas )
         AvisoGrande( "Seleccione la caja de SIA.", "Importar artículos" )
         nIdxCaja := 0
      CASE nFolio <= 0
         // No deberia pasar (el boton esta deshabilitado): se vuelve a pedir.
      OTHERWISE
         EXIT
      ENDCASE
   ENDDO

RETURN .T.

//------------------------------------------------------------------------------
// .T. si el texto es un folio de SIA: solo digitos y mayor que 0.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_FolioValido( xValor )

   LOCAL cValor := AllTrim( IIF( HB_ISCHAR( xValor ), xValor, hb_ValToStr( xValor ) ) )
   LOCAL nI

   IF Empty( cValor ) .OR. Len( cValor ) > 7
      RETURN .F.
   ENDIF
   FOR nI := 1 TO Len( cValor )
      IF ! IsDigit( SubStr( cValor, nI, 1 ) )
         RETURN .F.
      ENDIF
   NEXT

RETURN Val( cValor ) > 0

//------------------------------------------------------------------------------
// Valor del campo cCampo del registro actual de un DBF de SIA; xDef si el DBF
// no tiene ese campo (las versiones de SIA no traen todos).
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_DbfCampo( oDbf, cCampo, xDef )

   LOCAL nI

   FOR nI := 1 TO oDbf:FieldCount()
      IF Upper( AllTrim( oDbf:FieldName( nI ) ) ) == cCampo
         RETURN oDbf:FieldGet( nI )
      ENDIF
   NEXT

RETURN xDef

//------------------------------------------------------------------------------
STATIC FUNCTION SIA_DbfNum( oDbf, cCampo )

   LOCAL x := SIA_DbfCampo( oDbf, cCampo, 0 )

   IF HB_ISNUMERIC( x )
      RETURN x
   ENDIF

RETURN Val( hb_ValToStr( x ) )

//------------------------------------------------------------------------------
// Busca un ticket de SIA por caja + folio (indice 3 de SIAMVENT: CLA_CAJA +
// Str(NFOLIO,7)) y su detalle en SIADVENT. La usan Facturacion y Remisiones.
// .T. = encontrado (los dos DBF quedan en el ticket). .F. = cError dice que
// paso; si el indice no lo encuentra, se busca por indice en las otras cajas y
// despues en los tickets mas recientes sin indice (indice desactualizado),
// 5 segundos como maximo: recorrer todo el DBF por red congelaba la pantalla.
//------------------------------------------------------------------------------
FUNCTION SIA_BuscarTicket( cCaja, nFolio, cError )

   LOCAL cClave, lEnDbf := .F., nRegs := 0, lTodos := .F.
   LOCAL cOtra := "", cEnCaja := "", nInicio

   cError := ""
   cCaja  := AllTrim( IIF( HB_ISCHAR( cCaja ), cCaja, "" ) )
   IF ! HB_ISNUMERIC( nFolio ) .OR. nFolio <= 0
      cError := "CAPTURE EL FOLIO DEL TICKET DE SIA."
      RETURN .F.
   ENDIF
   IF AppData:oDbfRemisionM == NIL .OR. ! AppData:oDbfRemisionM:lOpen
      cError := "NO EST" + Chr(193) + " ABIERTO EL ARCHIVO DE VENTAS DE SIA (SIAMVENT.DBF)." + CRLF + ;
                "Revise la ubicaci" + Chr(243) + "n de datos SIA de la empresa."
      RETURN .F.
   ENDIF

   cClave := cCaja + Str( nFolio, 7 )
   AppData:oDbfRemisionM:OrdSetFocus( 3 )
   IF AppData:oDbfRemisionM:Seek( cClave )
      IF AppData:oDbfFacturaD:Seek( cClave )
         RETURN .T.
      ENDIF
      cError := "NO EXISTE EL DETALLE DEL TICKET " + hb_NToS( nFolio ) + " DE LA CAJA " + cCaja + ;
                " EN SIADVENT.DBF." + CRLF + "Clave buscada: [" + cClave + "]"
      RETURN .F.
   ENDIF

   // Puede estar en otra caja (por indice: inmediato).
   TRY
      AppData:oDbfDSCajas:GoTop()
      DO WHILE ! AppData:oDbfDSCajas:Eof()
         cOtra := AllTrim( hb_ValToStr( AppData:oDbfDSCajas:clave ) )
         IF ! Empty( cOtra ) .AND. !( cOtra == cCaja ) .AND. !( cOtra $ cEnCaja )
            IF AppData:oDbfRemisionM:Seek( cOtra + Str( nFolio, 7 ) )
               cEnCaja += IIF( Empty( cEnCaja ), "", ", " ) + cOtra
            ENDIF
         ENDIF
         AppData:oDbfDSCajas:Skip()
      ENDDO
   CATCH
   END TRY
   IF ! Empty( cEnCaja )
      cError := "El ticket " + hb_NToS( nFolio ) + " no est" + Chr(225) + " en la caja " + cCaja + ;
                ", pero s" + Chr(237) + " en la caja " + cEnCaja + "." + CRLF + CRLF + ;
                "Si es ese, cambie la caja y vuelva a buscar."
      RETURN .F.
   ENDIF

   // Diagnostico: el indice no lo encontro; ver si esta en el DBF, del mas
   // reciente hacia atras y 5 segundos como maximo.
   Wait_On( "Buscando el ticket en SIA sin " + Chr(237) + "ndice..", "SIA" )
   nInicio := hb_MilliSeconds()
   TRY
      AppData:oDbfRemisionM:OrdSetFocus( 0 )
      AppData:oDbfRemisionM:GoBottom( .F. )
      DO WHILE .T.
         IF AppData:oDbfRemisionM:Bof() .OR. AppData:oDbfRemisionM:Eof()
            lTodos := .T.
            EXIT
         ENDIF
         IF hb_MilliSeconds() - nInicio > 5000
            EXIT
         ENDIF
         nRegs++
         IF AllTrim( AppData:oDbfRemisionM:CLA_CAJA ) == cCaja .AND. ;
            AppData:oDbfRemisionM:NFOLIO == nFolio
            lEnDbf := .T.
            EXIT
         ENDIF
         AppData:oDbfRemisionM:Skip( -1, .F. )
      ENDDO
   CATCH
   END TRY
   AppData:oDbfRemisionM:OrdSetFocus( 3 )
   Wait_Off()

   IF lEnDbf
      cError := "EL TICKET " + hb_NToS( nFolio ) + " DE LA CAJA " + cCaja + " S" + Chr(205) + ;
                " EXISTE EN SIAMVENT.DBF, PERO EL " + Chr(205) + "NDICE NO LO ENCUENTRA." + CRLF + CRLF + ;
                "Regenere los " + Chr(237) + "ndices de SIA (SIAMVENT.NTX, SIAMVEN2.NTX, SIAMVEN3.NTX) " + ;
                "y vuelva a intentar." + CRLF + "Clave buscada: [" + cClave + "]"
   ELSE
      cError := "NO EXISTE EL TICKET " + hb_NToS( nFolio ) + " DE LA CAJA " + cCaja + ;
                " EN SIAMVENT.DBF (" + IIF( lTodos, "", "los " ) + hb_NToS( nRegs ) + ;
                IIF( lTodos, " tickets revisados).", " m" + Chr(225) + "s recientes revisados)." ) + CRLF + CRLF + ;
                "Revise la caja y que sea el folio del ticket de venta."
   ENDIF

RETURN .F.

//------------------------------------------------------------------------------
// Reserva atomica para facturas y complementos. La fila de cat_empresas
// serializa a todos los usuarios que utilizan este mismo procedimiento.
// El consecutivo reservado NO se revierte si falla posteriormente el timbrado.
FUNCTION ReservarFolioFacturaSIA( oDS, cEmpresa )
   LOCAL aEmpresa, aMaximo, nActual, nHistorico, nSiguiente := 0
   LOCAL cEmpresaSQL := StrTran( AllTrim( cEmpresa ), "'", "''" )
   LOCAL cSQL
   LOCAL lPreparado := .F.

   IF ! oDS:BeginTrans()
      RETURN 0
   ENDIF

   BEGIN SEQUENCE
      aEmpresa := oDS:QueryArray( ;
         "SELECT fol_facturas FROM cat_empresas WHERE id_empresa='" + ;
         cEmpresaSQL + "' FOR UPDATE" )

      IF ValType( aEmpresa ) != "A" .OR. Len( aEmpresa ) != 1
         BREAK
      ENDIF

      nActual := Val( hb_ValToStr( aEmpresa[ 1, 1 ] ) )

      cSQL := "SELECT COALESCE(MAX(CAST(RIGHT(folio_factura,8) AS UNSIGNED)),0) " + ;
              "FROM facturas_historico WHERE id_empresa='" + cEmpresaSQL + "' " + ;
              "AND RIGHT(folio_factura,8) REGEXP '^[0-9]{8}$'"

      aMaximo := oDS:QueryArray( cSQL )

      IF ValType( aMaximo ) != "A" .OR. Len( aMaximo ) != 1
         BREAK
      ENDIF

      nHistorico := Val( hb_ValToStr( aMaximo[ 1, 1 ] ) )
      nSiguiente := Max( nActual, nHistorico ) + 1

      cSQL := "UPDATE cat_empresas SET fol_facturas=" + ;
              LTrim( Str( nSiguiente, 12, 0 ) ) + ;
              " WHERE id_empresa='" + cEmpresaSQL + "'"

      IF ! oDS:Execute( cSQL )
         BREAK
      ENDIF

      lPreparado := .T.
   RECOVER
      lPreparado := .F.
   END SEQUENCE

   IF lPreparado
      IF oDS:CommitTrans()
         RETURN nSiguiente
      ENDIF
   ENDIF

   oDS:RollbackTrans()
RETURN 0

//------------------------------------------------------------------------------
METHOD CbxCondicionesExit( oSender, oNextCtl ) CLASS TFormFacturaSIA

   IF oSender:nIndex==1
      ::oED_CondicionPago:Value:= "CONTADO"
   ELSE
      ::oED_CondicionPago:Value:= "CREDITO"
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

//------------------------------------------------------------------------------
// Conceptos de la NC desde los renglones capturados (AppData:oMemDSPagos):
// { { id_item, importe }, ... } en el orden de captura, uno por renglon con
// importe. Sin id_item_nc (renglones de antes del paso 18) va cIdItemNC.
// nTotal (por referencia): suma de los importes.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_NCConceptos( oDS, cIdItemNC, nTotal )
   LOCAL aConceptos := {}, nPos, cItem, nImporte

   nTotal := 0
   IF oDS == NIL
      RETURN aConceptos
   ENDIF
   IF ! oDS:lOpen
      oDS:Open()
   ENDIF
   nPos := oDS:FieldPos( "id_item_nc" )
   oDS:GoTop()
   DO WHILE ! oDS:Eof()
      nImporte := oDS:importe_aplicado_cxc
      // A centavos, como queda grabado en la relacion: con mas decimales
      // (5% de 1,962.68 = 98.134) el concepto sale de 98.14 y la NC no cuadra.
      nImporte := IIF( HB_ISNUMERIC( nImporte ), Round( nImporte, 2 ), 0 )
      IF nImporte > 0
         cItem := ""
         IF nPos > 0
            cItem := SIA_Txt( oDS:FieldGet( nPos ) )
         ENDIF
         IF Empty( cItem )
            cItem := SIA_Txt( cIdItemNC )
         ENDIF
         AAdd( aConceptos, { cItem, nImporte } )
         nTotal += nImporte
      ENDIF
      oDS:Skip()
   ENDDO
   nTotal := Round( nTotal, 2 )
   oDS:GoTop()
   RETURN aConceptos

// Copia el concepto del renglon (id_item_nc, nom_item_nc) si ambas tablas lo tienen.
STATIC FUNCTION SIA_CopiarConceptoNC( oDe, oA )
   LOCAL cCampo, nDe, nA
   FOR EACH cCampo IN { "id_item_nc", "nom_item_nc" }
      nDe := oDe:FieldPos( cCampo )
      nA  := oA:FieldPos( cCampo )
      IF nDe > 0 .AND. nA > 0
         oA:FieldPut( nA, oDe:FieldGet( nDe ) )
      ENDIF
   NEXT
   RETURN NIL

//------------------------------------------------------------------------------
// .T. (y aviso) si la factura esta DESCARTADA (estatus D, ModFacturasNoTimbradas):
// no se timbra ni se edita.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_FacturaDescartada( oDS, cAccion )

   IF oDS == NIL .OR. oDS:RecCount() == 0 .OR. ! Upper( SIA_Txt( oDS:estatus ) ) == "D"
      RETURN .F.
   ENDIF
   AvisoGrande( "La factura " + SIA_Txt( oDS:folio_factura ) + " está DESCARTADA (nunca se timbró)." + CRLF + ;
                "No se puede " + cAccion + ". Se consulta en Facturas no timbradas, vista Descartadas.", ;
                "Factura descartada" )

RETURN .T.

//------------------------------------------------------------------------------
// Caja y folio de venta del ticket para el panel de la factura ("Z  2877").
// Facturas sin clave_caja (anteriores o capturadas a mano): solo el folio.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_CajaFolio( oDS )
   LOCAL cCaja := ""

   IF oDS:FieldPos( "clave_caja" ) > 0
      cCaja := SIA_Txt( oDS:clave_caja )
   ENDIF

RETURN AllTrim( cCaja + "  " + SIA_Txt( oDS:folio_venta ) )

//------------------------------------------------------------------------------
// Texto sin espacios de un valor que puede venir NIL (columna NULL en la BD)
// o de otro tipo. Sustituye a AllTrim() donde el dato no es seguro.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_Txt( x )
   IF HB_ISCHAR( x )
      RETURN AllTrim( x )
   ENDIF
   IF x == NIL
      RETURN ""
   ENDIF
RETURN AllTrim( hb_ValToStr( x ) )

//------------------------------------------------------------------------------
// Valor de un atributo dentro de una etiqueta XML ( Nombre="valor" ).
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_XmlAttr( cTag, cAttr )
   LOCAL n, m
   n := At( " " + cAttr + '="', cTag )
   IF n == 0
      RETURN ""
   ENDIF
   n += Len( cAttr ) + 3
   m := hb_At( '"', cTag, n )
   IF m == 0
      RETURN ""
   ENDIF
RETURN SubStr( cTag, n, m - n )

//------------------------------------------------------------------------------
// Etiquetas <...DoctoRelacionado ...> de un XML de complemento de pago.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_XmlDoctosRel( cXml )
   LOCAL aTags := {}, n := 1, i, f
   DO WHILE .T.
      i := hb_At( "DoctoRelacionado ", cXml, n )
      IF i == 0
         EXIT
      ENDIF
      f := hb_At( ">", cXml, i )
      IF f == 0
         EXIT
      ENDIF
      AAdd( aTags, SubStr( cXml, i, f - i + 1 ) )
      n := f
   ENDDO
RETURN aTags

//------------------------------------------------------------------------------
// Texto con las facturas que paga un REP (para el aviso de "Agregar a CxC").
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_RepPaga( cEmpresa, cFolio, dFecha )
   LOCAL aRow, cXml, aTags, cLista := "", cDoc, i

   TRY
      aRow := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT xml_pac FROM facturas_historico WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? LIMIT 1", ;
         cEmpresa, cFolio, dFecha ) )
      IF HB_ISARRAY( aRow ) .AND. Len( aRow ) > 0
         cXml := HB_HGetDef( aRow[ 1 ], "xml_pac", "" )
         IF HB_ISCHAR( cXml ) .AND. ! Empty( cXml )
            aTags := SIA_XmlDoctosRel( cXml )
            FOR i := 1 TO Len( aTags )
               cDoc := SIA_XmlAttr( aTags[ i ], "Serie" ) + SIA_XmlAttr( aTags[ i ], "Folio" )
               IF Empty( cDoc )
                  cDoc := SIA_XmlAttr( aTags[ i ], "IdDocumento" )
               ENDIF
               cLista += IIF( Empty( cLista ), "", ", " ) + cDoc
            NEXT
         ENDIF
      ENDIF
   CATCH
   END TRY

   IF Empty( cLista )
      RETURN ""
   ENDIF
RETURN CRLF + CRLF + "Paga: " + cLista + CRLF + "Si falta en Cuentas por Cobrar, agregue esa factura."

//------------------------------------------------------------------------------
// REP timbrados y vigentes que pagan la factura cUUID.
// Regresa { { folio_rep, fecha_rep, ImpPagado, ImpSaldoInsoluto, NumParcialidad }, ... }
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_RepsDeFactura( cEmpresa, cUUID )
   LOCAL aReps := {}, aRows, cXml, aTags, i, j

   IF Empty( cUUID )
      RETURN aReps
   ENDIF

   TRY
      // xml_pac es BLOB (LIKE distingue mayusculas): buscar el UUID en ambas.
      aRows := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT folio_factura, fecha_factura, xml_pac FROM facturas_historico " + ;
         "WHERE id_empresa=? AND tipo_comprobante='P' AND estatus='T' " + ;
         "AND COALESCE(vigente,'S')<>'X' AND ( xml_pac LIKE ? OR xml_pac LIKE ? ) " + ;
         "ORDER BY fecha_factura, folio_factura", ;
         cEmpresa, "%" + Lower( cUUID ) + "%", "%" + Upper( cUUID ) + "%" ) )
      IF HB_ISARRAY( aRows )
         FOR i := 1 TO Len( aRows )
            cXml := HB_HGetDef( aRows[ i ], "xml_pac", "" )
            IF ! HB_ISCHAR( cXml )
               LOOP
            ENDIF
            aTags := SIA_XmlDoctosRel( cXml )
            FOR j := 1 TO Len( aTags )
               IF Upper( SIA_XmlAttr( aTags[ j ], "IdDocumento" ) ) == Upper( cUUID )
                  AAdd( aReps, { SIA_Txt( HB_HGetDef( aRows[ i ], "folio_factura", "" ) ), ;
                                 HB_HGetDef( aRows[ i ], "fecha_factura", CToD( "" ) ), ;
                                 Val( SIA_XmlAttr( aTags[ j ], "ImpPagado" ) ), ;
                                 Val( SIA_XmlAttr( aTags[ j ], "ImpSaldoInsoluto" ) ), ;
                                 Val( SIA_XmlAttr( aTags[ j ], "NumParcialidad" ) ) } )
               ENDIF
            NEXT
         NEXT
      ENDIF

      // REP sin el XML timbrado guardado (xml_pac vacio): XML fisico en disco
      // y, si el archivo no esta, det_complemento_pagos (B00044570: REP
      // B00046461 y B00046948).
      SIA_RepsSinXmlPac( cEmpresa, cUUID, aReps )
   CATCH
   END TRY

   // Por fecha y folio: el ultimo REP (su saldo insoluto) queda al final.
   ASort( aReps,,, {| a, b | IIF( HB_ISDATE( a[ 2 ] ), DToS( a[ 2 ] ), "" ) + a[ 1 ] < ;
                             IIF( HB_ISDATE( b[ 2 ] ), DToS( b[ 2 ] ), "" ) + b[ 1 ] } )

RETURN aReps

//------------------------------------------------------------------------------
// REP timbrados y vigentes SIN xml_pac (timbrados antes de guardarlo) que
// pueden pagar la factura cUUID: del mismo cliente o ligados a ella en
// det_complemento_pagos. De cada uno se lee el XML fisico en disco (lo que se
// timbro ante el SAT; si no relaciona la factura, no la paga). Si el archivo
// no esta en esta PC, se toma lo grabado en det_complemento_pagos.
// Agrega a aReps { folio_rep, fecha_rep, ImpPagado, ImpSaldoInsoluto, NumParcialidad }.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_RepsSinXmlPac( cEmpresa, cUUID, aReps )

   LOCAL aRows, aDet, aTags, cFolio, dFecha, cFecha, cFile, cXml, cRFC, cPath, i, j

   cUUID := Upper( AllTrim( cUUID ) )

   // Consultas simples, cada tabla una sola vez: la version con subconsultas
   // (IN / EXISTS con UPPER(TRIM(uuid))) recorria facturas_historico por cada
   // renglon y en MariaDB 5.5 (MOEL) se quedaba trabada.
   aRows := {}

   // 1. REP sin xml_pac del mismo cliente de la factura.
   cRFC := SIA_Txt( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT rfc_cliente FROM facturas_historico " + ;
              "WHERE id_empresa=? AND ( uuid=? OR uuid=? ) LIMIT 1", ;
              cEmpresa, cUUID, Lower( cUUID ) ) ) )
   IF ! Empty( cRFC )
      aDet := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT folio_factura, fecha_factura FROM facturas_historico " + ;
         "WHERE id_empresa=? AND rfc_cliente=? AND tipo_comprobante='P' AND estatus='T' " + ;
         "AND COALESCE(vigente,'S')<>'X' AND ( xml_pac IS NULL OR LENGTH(xml_pac)=0 )", ;
         cEmpresa, cRFC ) )
      IF HB_ISARRAY( aDet )
         FOR j := 1 TO Len( aDet )
            SIA_AgregarRepUnico( aRows, aDet[ j ] )
         NEXT
      ENDIF
   ENDIF

   // 2. REP ligados a la factura en det_complemento_pagos (otro RFC, etc.).
   aDet := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT DISTINCT folio_factura, fecha_factura FROM det_complemento_pagos " + ;
      "WHERE id_empresa=? AND ( uuid=? OR uuid=? )", ;
      cEmpresa, cUUID, Lower( cUUID ) ) )
   IF HB_ISARRAY( aDet )
      FOR j := 1 TO Len( aDet )
         dFecha := HB_HGetDef( aDet[ j ], "fecha_factura", CToD( "" ) )
         cFecha := IIF( HB_ISDATE( dFecha ), DToS( dFecha ), SIA_Txt( dFecha ) )
         IF SIA_Num( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT COUNT(*) FROM facturas_historico " + ;
               "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? " + ;
               "AND tipo_comprobante='P' AND estatus='T' AND COALESCE(vigente,'S')<>'X' " + ;
               "AND ( xml_pac IS NULL OR LENGTH(xml_pac)=0 )", ;
               cEmpresa, SIA_Txt( HB_HGetDef( aDet[ j ], "folio_factura", "" ) ), cFecha ) ) ) > 0
            SIA_AgregarRepUnico( aRows, aDet[ j ] )
         ENDIF
      NEXT
   ENDIF

   IF Len( aRows ) == 0
      RETURN NIL
   ENDIF

   cRFC  := SIA_Txt( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT nif FROM cat_empresas WHERE id_empresa=?", cEmpresa ) ) )
   cPath := SIA_Txt( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT path_filexml FROM cat_empresas WHERE id_empresa=?", cEmpresa ) ) )

   FOR i := 1 TO Len( aRows )
      cFolio := SIA_Txt( HB_HGetDef( aRows[ i ], "folio_factura", "" ) )
      dFecha := HB_HGetDef( aRows[ i ], "fecha_factura", CToD( "" ) )
      cFile  := SIA_XmlFisico( cFolio, dFecha, cRFC, cPath )

      IF ! Empty( cFile )
         cXml  := hb_MemoRead( cFile )
         aTags := SIA_XmlDoctosRel( cXml )
         FOR j := 1 TO Len( aTags )
            IF Upper( SIA_XmlAttr( aTags[ j ], "IdDocumento" ) ) == cUUID
               AAdd( aReps, { cFolio, dFecha, ;
                              Val( SIA_XmlAttr( aTags[ j ], "ImpPagado" ) ), ;
                              Val( SIA_XmlAttr( aTags[ j ], "ImpSaldoInsoluto" ) ), ;
                              Val( SIA_XmlAttr( aTags[ j ], "NumParcialidad" ) ) } )
            ENDIF
         NEXT
      ELSE
         cFecha := IIF( HB_ISDATE( dFecha ), DToS( dFecha ), SIA_Txt( dFecha ) )
         aDet := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT importe_pago, saldo_insoluto, num_parcialidad FROM det_complemento_pagos " + ;
            "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? AND UPPER(TRIM(uuid))=?", ;
            cEmpresa, cFolio, cFecha, cUUID ) )
         IF HB_ISARRAY( aDet )
            FOR j := 1 TO Len( aDet )
               AAdd( aReps, { cFolio, dFecha, ;
                              SIA_Num( HB_HGetDef( aDet[ j ], "importe_pago", 0 ) ), ;
                              SIA_Num( HB_HGetDef( aDet[ j ], "saldo_insoluto", 0 ) ), ;
                              SIA_Num( HB_HGetDef( aDet[ j ], "num_parcialidad", 0 ) ) } )
            NEXT
         ENDIF
      ENDIF
   NEXT

RETURN NIL

//------------------------------------------------------------------------------
// Agrega a aRows el REP { folio_factura, fecha_factura } si no esta ya.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_AgregarRepUnico( aRows, hRep )

   LOCAL cFolio := SIA_Txt( HB_HGetDef( hRep, "folio_factura", "" ) )
   LOCAL cFecha := SIA_Txt( HB_HGetDef( hRep, "fecha_factura", "" ) )

   IF AScan( aRows, {| h | SIA_Txt( HB_HGetDef( h, "folio_factura", "" ) ) == cFolio .AND. ;
                           SIA_Txt( HB_HGetDef( h, "fecha_factura", "" ) ) == cFecha } ) == 0
      AAdd( aRows, hRep )
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// Ruta del XML timbrado en disco, como la arma SetGetDirXML pero SIN crear
// carpetas: path_filexml\MES_AAAA o <exe>\EMPRESAS\RFC\SAT\XML\MES_AAAA, con
// nombre RFC emisor + folio + .XML. "" si no esta en ninguna.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_XmlFisico( cFolio, dFecha, cRFC, cPath )

   LOCAL cMes, cNombre, aDirs := {}, cDir

   IF ! HB_ISDATE( dFecha ) .OR. Empty( dFecha ) .OR. Empty( cFolio ) .OR. Empty( cRFC )
      RETURN ""
   ENDIF

   cMes    := Upper( CMonth( dFecha ) ) + "_" + StrZero( Year( dFecha ), 4 )
   cNombre := "\" + cRFC + cFolio + ".XML"

   IF ! Empty( cPath )
      IF Right( cPath, 1 ) == "\"
         cPath := Left( cPath, Len( cPath ) - 1 )
      ENDIF
      AAdd( aDirs, cPath + "\" + cMes )
   ENDIF
   AAdd( aDirs, Application:cDirectory + "EMPRESAS\" + cRFC + "\SAT\XML\" + cMes )

   FOR EACH cDir IN aDirs
      IF File( cDir + cNombre )
         RETURN cDir + cNombre
      ENDIF
   NEXT

RETURN ""

//------------------------------------------------------------------------------
// "Agregar a Cuentas por Cobrar" de una factura que YA tiene su cargo por el
// total, sin ningun abono, y con REP timbrados (se agrego cuando no se
// encontraban los REP sin XML guardado): ofrece crear el abono REP_PREVIO que
// falto (AbonoPagosPreviosCxC). Devuelve .T. si la factura estaba en este caso
// (se haya grabado o no); .F. para el aviso normal de "ya tiene su cargo".
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_CompletarPagosPrevios( oForm, oDS, cFolio, cUUID, hCargo )

   LOCAL nIdCargo, nSaldo, nTotal, nAbonos, aReps, i
   LOCAL nPagado := 0, nParc := 0, dUlt := CToD( "" ), cFolios := ""
   LOCAL aLineas, nNuevo, cError := "", nSaldoFin

   IF Upper( SIA_Txt( HB_HGetDef( hCargo, "estatus", "" ) ) ) == "CANCELADO"
      RETURN .F.
   ENDIF

   nIdCargo := SIA_Num( HB_HGetDef( hCargo, "id_fila", 0 ) )
   nSaldo   := Round( SIA_Num( HB_HGetDef( hCargo, "saldo_documento", 0 ) ), 2 )
   nTotal   := Round( SIA_Num( oDS:total ), 2 )

   // Solo si el cargo sigue por el total de la factura.
   IF nIdCargo <= 0 .OR. nSaldo <= 0 .OR. Abs( nSaldo - nTotal ) >= 0.01
      RETURN .F.
   ENDIF

   // Y sin ningun abono activo (por UUID o ligado al cargo).
   nAbonos := SIA_Num( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COUNT(*) FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? AND tipo_movimiento='ABONO' " + ;
      "AND COALESCE(estatus,'')<>'CANCELADO' " + ;
      "AND ( UPPER(TRIM(uuid))=? OR id_fila_relacionada=? )", ;
      oDS:id_empresa, Upper( cUUID ), nIdCargo ) ) )
   IF nAbonos > 0
      RETURN .F.
   ENDIF

   Wait_On( "Buscando complementos de pago de la factura " + cFolio + "..." )
   aReps := SIA_RepsDeFactura( oDS:id_empresa, cUUID )
   Wait_Off()
   IF Len( aReps ) == 0
      RETURN .F.
   ENDIF

   aLineas := { { "Factura", cFolio }, ;
                { "Cliente", SIA_Txt( oDS:id_cliente ) + " " + SIA_Txt( oDS:nom_cliente ) }, ;
                { "Saldo actual en Cuentas por Cobrar", nSaldo }, "", ;
                "Complementos de pago (REP) timbrados de esta factura:" }
   FOR i := 1 TO Len( aReps )
      nPagado += aReps[ i ][ 3 ]
      nParc   := Max( nParc, aReps[ i ][ 5 ] )
      IF HB_ISDATE( aReps[ i ][ 2 ] ) .AND. ( Empty( dUlt ) .OR. aReps[ i ][ 2 ] > dUlt )
         dUlt := aReps[ i ][ 2 ]
      ENDIF
      cFolios += IIF( Empty( cFolios ), "", ", " ) + aReps[ i ][ 1 ]
      AAdd( aLineas, { "      REP " + aReps[ i ][ 1 ] + "  " + ;
                       IIF( HB_ISDATE( aReps[ i ][ 2 ] ), DToC( aReps[ i ][ 2 ] ), "" ), aReps[ i ][ 3 ] } )
   NEXT
   nPagado := Round( nPagado, 2 )
   // Parcialidades repetidas en los REP: se cuenta por el numero de REP.
   nParc   := Max( nParc, Len( aReps ) )
   nNuevo  := Round( Max( nSaldo - nPagado, 0 ), 2 )

   AAdd( aLineas, { "Pagado con REP", -nPagado } )
   AAdd( aLineas, { "Saldo después del abono", nNuevo, .T. } )
   AAdd( aLineas, "" )
   AAdd( aLineas, "Se registra un abono por los pagos previos (parcialidad " + hb_NToS( nParc ) + ;
                  "); el siguiente pago será la parcialidad " + hb_NToS( nParc + 1 ) + "." )

   IF ! oForm:AutorizarCxC()
      RETURN .T.
   ENDIF

   IF ! ConfirmarAccion( "Factura " + cFolio + ": registrar pagos previos con REP", aLineas, ;
                         "Registrar pagos previos", "Regresar", .F. )
      RETURN .T.
   ENDIF

   IF AbonoPagosPreviosCxC( cUUID, nPagado, nParc, dUlt, cFolios, @cError )
      nSaldoFin := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT saldo_documento FROM mov_clientes_detalle WHERE id_fila=? LIMIT 1", nIdCargo ) )
      ResultadoAccion( "Factura " + cFolio + ": pagos previos registrados", ;
                       { { "Abono por pagos previos (parcialidad " + hb_NToS( nParc ) + ")", -nPagado }, ;
                         { "Saldo en Cuentas por Cobrar", SIA_Num( nSaldoFin ), .T. } }, ;
                       { "Los siguientes pagos se registran en Abonos." } )
   ELSE
      AvisoGrande( "No se registraron los pagos previos:" + CRLF + CRLF + cError, ;
               "Agregar a Cuentas por Cobrar" )
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Notas de credito timbradas y vigentes que relacionan la factura cUUID con
// 01 o 03, y lo que cada una le aplica (reglas del script 14 y de
// AplicarNotaCreditoCxC): lo de sus renglones; si no trae importes y relaciona
// una sola factura, su total; si no, NIL (sin importe).
// Regresa { { folio_nc, fecha_nc, importe o NIL }, ... }
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_NCsDeFactura( cEmpresa, cUUID )
   LOCAL aNCs := {}, aRows, hRow, nAplTotal, nAplFac, nFacturas, xImporte

   IF Empty( cUUID )
      RETURN aNCs
   ENDIF

   TRY
      aRows := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT n.folio_factura, n.fecha_factura, n.total, " + ;
         "SUM(COALESCE(d.importe_aplicado_cxc,0)) AS aplicado_fac, " + ;
         "( SELECT SUM(COALESCE(d2.importe_aplicado_cxc,0)) FROM det_complemento_pagos d2 " + ;
         "  WHERE d2.id_empresa=n.id_empresa AND d2.folio_factura=n.folio_factura " + ;
         "  AND d2.fecha_factura=n.fecha_factura AND COALESCE(d2.uuid,'')<>'' " + ;
         "  AND TRIM(COALESCE(d2.tipo_relacion_cfdi,'')) IN ('01','03') ) AS aplicado_total, " + ;
         "( SELECT COUNT(DISTINCT UPPER(TRIM(d3.uuid))) FROM det_complemento_pagos d3 " + ;
         "  WHERE d3.id_empresa=n.id_empresa AND d3.folio_factura=n.folio_factura " + ;
         "  AND d3.fecha_factura=n.fecha_factura AND COALESCE(d3.uuid,'')<>'' " + ;
         "  AND TRIM(COALESCE(d3.tipo_relacion_cfdi,'')) IN ('01','03') ) AS facturas " + ;
         "FROM det_complemento_pagos d " + ;
         "JOIN facturas_historico n ON CONVERT(n.id_empresa USING utf8mb4)=CONVERT(d.id_empresa USING utf8mb4) " + ;
         "AND CONVERT(n.folio_factura USING utf8mb4)=CONVERT(d.folio_factura USING utf8mb4) " + ;
         "AND n.fecha_factura=d.fecha_factura " + ;
         "WHERE d.id_empresa=? AND UPPER(TRIM(d.uuid))=? " + ;
         "AND TRIM(COALESCE(d.tipo_relacion_cfdi,'')) IN ('01','03') " + ;
         "AND n.tipo_comprobante='E' AND n.estatus='T' AND COALESCE(n.vigente,'S')<>'X' " + ;
         "GROUP BY n.id_empresa, n.folio_factura, n.fecha_factura, n.total " + ;
         "ORDER BY n.fecha_factura, n.folio_factura", ;
         cEmpresa, Upper( AllTrim( cUUID ) ) ) )
      IF HB_ISARRAY( aRows )
         FOR EACH hRow IN aRows
            nAplTotal := SIA_Num( HB_HGetDef( hRow, "aplicado_total", 0 ) )
            nAplFac   := SIA_Num( HB_HGetDef( hRow, "aplicado_fac", 0 ) )
            nFacturas := SIA_Num( HB_HGetDef( hRow, "facturas", 0 ) )
            DO CASE
            CASE nAplTotal > 0
               xImporte := Round( nAplFac, 2 )
            CASE nFacturas == 1
               xImporte := Round( SIA_Num( HB_HGetDef( hRow, "total", 0 ) ), 2 )
            OTHERWISE
               xImporte := NIL
            ENDCASE
            IF xImporte != NIL .AND. xImporte <= 0
               xImporte := NIL
            ENDIF
            AAdd( aNCs, { SIA_Txt( HB_HGetDef( hRow, "folio_factura", "" ) ), ;
                          HB_HGetDef( hRow, "fecha_factura", CToD( "" ) ), xImporte } )
         NEXT
      ENDIF
   CATCH
   END TRY

RETURN aNCs

//------------------------------------------------------------------------------
STATIC FUNCTION SIA_Num( x )
   IF HB_ISNUMERIC( x )
      RETURN x
   ENDIF
   IF HB_ISCHAR( x )
      RETURN Val( x )
   ENDIF
RETURN 0

//------------------------------------------------------------------------------
// Timbrar sin la pregunta de siempre: Registrar abono ya pidio confirmacion
// (boton "Aplicar y timbrar").
//------------------------------------------------------------------------------
METHOD TimbrarSinPreguntar() CLASS TFormFacturaSIA

   ::lTimbrarSinPreguntar := .T.
   ::Timbrar_VirtualXML()
   ::lTimbrarSinPreguntar := .F.

RETURN NIL

//------------------------------------------------------------------------------
// Confirmacion antes de timbrar (ventana ConfirmarAccion): tipo de documento,
// folio, cliente, total y ambiente del PAC. Las validaciones ya se hicieron.
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_ConfirmarTimbrado( oHist )
   LOCAL cTipo := SIA_Txt( oHist:tipo_comprobante )
   LOCAL cDoc, aLineas := {}

   DO CASE
   CASE cTipo == "E"
      cDoc := "nota de crédito"
   CASE cTipo == "P"
      cDoc := "complemento de pago"
   CASE cTipo == "T"
      cDoc := "traslado"
   OTHERWISE
      cDoc := "factura"
   ENDCASE

   AAdd( aLineas, { "Folio", SIA_Txt( oHist:folio_factura ), "V" } )
   AAdd( aLineas, { "Fecha", oHist:fecha_factura } )
   AAdd( aLineas, { "RFC", SIA_Txt( oHist:rfc_cliente ) } )
   AAdd( aLineas, { "Cliente", SIA_Txt( oHist:nom_cliente ), "V" } )
   IF cTipo == "I"
      AAdd( aLineas, { "Método de pago", SIA_Txt( oHist:metodo_pago ) } )
   ENDIF
   IF cTipo != "P" .AND. HB_ISNUMERIC( oHist:total )
      AAdd( aLineas, { "Total", oHist:total, .T. } )
   ENDIF
   AAdd( aLineas, "" )
   IF PacEsPruebas()
      AAdd( aLineas, "AMBIENTE DE PRUEBAS del PAC: el CFDI no tiene validez fiscal." )
   ELSE
      AAdd( aLineas, "Se timbra ante el SAT. Ya timbrado, solo se anula con una cancelación." )
   ENDIF

RETURN ConfirmarAccion( "Timbrar " + cDoc + " " + SIA_Txt( oHist:folio_factura ), aLineas, ;
                        "Timbrar", "Regresar", .F. )

//------------------------------------------------------------------------------
// Confirmacion antes de cancelar ante el SAT (irreversible: Enter = Regresar).
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_ConfirmarCancelacion( oFact, cFolio, cUUID, cRFC, nTotal, cMotivo, cUUIDSust )
   LOCAL aLineas := {}, cNombre := "", cDesMotivo

   IF oFact:FieldExist( "nom_cliente" )
      cNombre := SIA_Txt( oFact:nom_cliente )
   ENDIF

   cMotivo := AllTrim( hb_ValToStr( cMotivo ) )
   DO CASE
   CASE cMotivo == "01"
      cDesMotivo := "01 Con errores, con relación"
   CASE cMotivo == "02"
      cDesMotivo := "02 Con errores, sin relación"
   CASE cMotivo == "03"
      cDesMotivo := "03 No se llevó a cabo la operación"
   CASE cMotivo == "04"
      cDesMotivo := "04 Operación nominativa en factura global"
   OTHERWISE
      cDesMotivo := cMotivo
   ENDCASE

   AAdd( aLineas, { "Folio", cFolio, "V" } )
   AAdd( aLineas, { "UUID", cUUID } )
   AAdd( aLineas, { "RFC receptor", cRFC } )
   IF ! Empty( cNombre )
      AAdd( aLineas, { "Cliente", cNombre, "V" } )
   ENDIF
   AAdd( aLineas, { "Total", nTotal, .T. } )
   AAdd( aLineas, { "Motivo", cDesMotivo, "V" } )
   IF ! Empty( cUUIDSust )
      AAdd( aLineas, { "UUID que sustituye", cUUIDSust } )
   ENDIF
   AAdd( aLineas, "" )
   IF PacEsPruebas()
      AAdd( aLineas, "AMBIENTE DE PRUEBAS del PAC." )
   ENDIF
   AAdd( aLineas, "La cancelación ante el SAT no se puede deshacer. Si el receptor debe " + ;
                  "aceptarla, queda pendiente (reloj naranja) hasta que responda." )

RETURN ConfirmarAccion( "Cancelar ante el SAT el CFDI " + cFolio, aLineas, ;
                        "Cancelar CFDI", "Regresar", .T. )

//------------------------------------------------------------------------------
// Control de credito etapa 2: si quien abrio Facturas con su PIN es VENDEDOR,
// condicion SQL para ver solo sus facturas (" AND TRIM(alias.id_vendedor)='...'");
// los demas roles, o sin usuarios, "". cAlias: "master" o "" (sin alias).
//------------------------------------------------------------------------------
STATIC FUNCTION SIA_FiltroVendedor( cAlias )
   LOCAL hUsu := UsuarioSesion( "FACTURAS" ), cVend

   IF ! HB_ISHASH( hUsu ) .OR. ! hb_HGetDef( hUsu, "rol", "" ) == "VENDEDOR"
      RETURN ""
   ENDIF
   cVend := StrTran( AllTrim( hb_ValToStr( hb_HGetDef( hUsu, "id_vendedor", "" ) ) ), "'", "''" )

RETURN " AND TRIM(" + IIF( Empty( cAlias ), "", cAlias + "." ) + "id_vendedor)='" + cVend + "' "
