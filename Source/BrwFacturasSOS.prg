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

CLASS TFormFacturaSOS FROM TForm

   COMPONENT oSQLClientes
   COMPONENT oSQLDetalleMain
   COMPONENT oSQLEmpresas
   COMPONENT oSQLDetalle
   COMPONENT oMemDSPagos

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
   COMPONENT oFP_Todas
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
   COMPONENT oLabel430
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
   COMPONENT oBrwDoctosRel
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
   COMPONENT oED_CondicionPago
   COMPONENT oBevel80
   COMPONENT oED_IVA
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
   COMPONENT oBtnDRs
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
   COMPONENT oBevel190
   COMPONENT oBtnBorrarDetalle
   COMPONENT oBntOtroFolioSIA
   COMPONENT oED_Descuento
   COMPONENT oLabel100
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
   COMPONENT oBtnDisenio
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
   COMPONENT oNE_PorCienDescto
   COMPONENT oNE_ImporteDescuento
   COMPONENT oNE_SubDescuento
   COMPONENT oBevel94
   COMPONENT oNE_PorCienIVA
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_SubIVA
   COMPONENT oNE_TotalGeneral
   COMPONENT oBtnUpDatePagos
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
   COMPONENT oBrwFacturasFiltro
   COMPONENT oSQLFiltro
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
   COMPONENT oMenuNotas
   COMPONENT oPM_EnviarCorreo
   COMPONENT oRM_Ventas
   COMPONENT oBV_TotalesNotas
   COMPONENT oBrwNotasDeVenta
   COMPONENT oFP_Credito
   COMPONENT oFP_Debito
   COMPONENT oFP_Cash
   COMPONENT oFP_Transfer
   COMPONENT aBrwVentasCredito
   COMPONENT aBrwVentasDebito
   COMPONENT aBrwVentasEfectivo
   COMPONENT aBrwTransfer
   COMPONENT oSQLMesas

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
   METHOD CrearComplementoPago( oSender )
   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD TabCtrlKeyDown( oSender, nKey, nFlags )
   METHOD EditRecord()
   METHOD ModFiltraFacturas( oSender )
   METHOD BrwFacturasColumn1GetData( oSender, @Value, @nImage )
   METHOD BrwFacturasColumn2GetData( oSender, @Value, @nImage )
   METHOD CalculaLinea( nLinea, lRefresh )
   METHOD CalculaTotal( lRefreshBrowse, lGetDto )
   METHOD CalculaTotalGlobal( lRefreshBrowse, lGetDto )
   METHOD ReCalcularIVA( oSender )
   METHOD RellenaCliente( @aClientes )
   METHOD NE_TotalVentaExit( oSender, oNextCtl )
   METHOD Generar_PDF_SinFolio( oSender )
   METHOD Generar_PDF( oSender )
   METHOD Cancelar_CFDI( oSender )
   METHOD Cancelar_Folio()
   METHOD ConsultarEstatusCancelacion()
   METHOD RefrescarFacturaActual()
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

   METHOD CopyFolioFactura( oSender )
   METHOD CopyUUID( oSender )
   METHOD CopyRFC( oSender )
   METHOD AddFacturaPagos( oSender )
   METHOD EditarDatosCliente(oSender)
   METHOD EditarFechaHora(oSender)
   METHOD BtnUndoGlobalClick( oSender )
   METHOD BtnGrabarFacturaGlobalClick( oSender )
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
   METHOD BtnDRsClick( oSender )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
   METHOD GB_AceptarClick( oSender )
   METHOD GB_CancelarClick( oSender )
   METHOD BtnBorrarDetalleClick( oSender )
   METHOD BntOtroFolioSIAClick( oSender )
   METHOD Timbrar_VirtualXML( oSender )
   METHOD PDF_VirtualXML( oSender )
   METHOD BrwFacturasModDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect )
   METHOD BrwFacturasModContextMenu( oSender, nX, nY, oCol, nIndex )
   METHOD BrwFacturasModChange( oSender, lRowChanged )
   METHOD FormDestroy( oSender )
   METHOD ED_CondicionPagoBtnClick( oSender, Value )
   METHOD BrwFacturasModDblClick( oSender, nKeyFlags, oCol, nIndex )
   METHOD BtnFechaHoraClick( oSender )
   METHOD BtnDisenioClick( oSender )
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
   METHOD BtnMayMinClick( oSender )
   METHOD NE_RazonSocialExit( oSender, oNextCtl )

   METHOD AgregarNotas()
   METHOD AgregarLeyendas()
   METHOD BtnXML2SQLClick( oSender )
   METHOD BtnImportarVentaClick( oSender )
   METHOD ED_FolioVentaExit( oSender, oNextCtl )
   METHOD RM_VentasChange( oSender, nIndex, nOldIndex )
   METHOD FolderGlobalChange( oSender, nIndex, nFromTab )
   METHOD ED_IVAExit( oSender, oNextCtl )

   METHOD ImportarTotalClinica(oSender)
   METHOD GrabarDetalleClinica(oSender)
   METHOD ImportarDetalleClinica(oSender)


ENDCLASS

#include "BrwFacturasSOS.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturaSOS
  LOCAL nTop,nLeft,nWidth,nHeight,nEle,oSQLPagos,cFechaUno,cFechaDos,aFacturas,aFacs
  LOCAL dFecha,dFechaUno,dFechaDos,aMeses,nMes,nMesActual,cMES,cSQLQuery,aYears, nPos
  LOCAL cID_Caja,aCajas,nLenCajas,aMenus,aFormasPago
  LOCAL cMES_ANIO,cDirXML,aXMLs,nFiles

  cMES_ANIO:= Upper( CMonth( Date() ) ) + "_" + StrZero( Year( Date() ), 4 )
  cDirXML  := SetGetDirXML( cMES_ANIO )

   ::oBevel1:Disable()
   ::oToolBar:Disable()
  ::nContadoRec:= 0
  AppData:oMySqlMain:lAllowProcessMessages := .F.

  ::oFontBrw:= TFont():Create( "Consolas", 12, 0, 400 )

  // La revision de estructura (tablas y columnas, ~30 consultas a information_schema
  // y ALTER TABLE en cada apertura) paso a ModEstructuraBD, pasos 10 y 16: se aplica
  // una sola vez por base al entrar al sistema (igual que Rozep).
  /*
  IF hb_DirExists(cDirXML)
     aXMLs:= hb_DirScan( cDirXML, "*.XML" )
     nFiles:= Len(aXMLs)
     IF nFiles>0
        LeerArchivosXML(aXMLs,cDirXML)
     ENDIF
  ENDIF
  */
//------------------------------------------------------------------------------
  // cSQLQuery:= "DELETE FROM facturas_historico WHERE folio_factura=''"
  // AppData:oMySQLMain:Execute(cSQLQuery)
  // cSQLQuery:= "DELETE FROM facturas_historico WHERE column_name IS NULL"
//------------------------------------------------------------------------------

  WITH OBJECT ::oSQLEmpresas
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         AvisoGrande( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH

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

//------------------------------------------------------------------------------

  ::oMenuNotas:aItems[1]:OnClick:= {|| ::AgregarNotas() }
  ::oMenuNotas:aItems[3]:OnClick:= {|| ::AgregarLeyendas() }
  ::oMenuNotas:aItems[1]:cMessage:= "Poner Observaciones o Notas al PDF de la factura"
  ::oMenuNotas:aItems[3]:cMessage:= "Agregar Leyendas Fiscales al XML de la factura"
  ::oMenuNotas:aItems[1]:nImage:= 1
  ::oMenuNotas:aItems[3]:nImage:= 2

  ::oParent:oTabsMenu:lEnabled:= .F.
  ::oParent:oTabsMenu:Hide()

  ::SetBounds( 0, 0, ::oParent:oMdiClient:nWidth, ::oParent:oMdiClient:nHeight )

  DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )
  ::oLB_Sucursal:cText := Application:oMainForm:oLBExEmpresa:cText
  // PAC con el que se timbra junto al RFC (naranja si es pruebas).
  PacMostrarEtiqueta( ::oLB_PAC )

  ::oED_FechaUnoFiltro:Value:= Date() - 2
  ::oED_FechaDosFiltro:Value:= Date()

  ::oPM_BrowseMain:aItems[1]:OnClick:= {|| ::EditarDatosCliente() }
  ::oPM_BrowseMain:aItems[3]:OnClick:= {|| ::EditarFechaHora() }
  ::oPM_BrowseMain:aItems[5]:OnClick:= {|| ::CopyFolioFactura() }
  ::oPM_BrowseMain:aItems[7]:OnClick:= {|| ::CopyUUID() }
  ::oPM_BrowseMain:aItems[9]:OnClick:= {|| ::CopyRFC() }
  ::oPM_BrowseMain:aItems[11]:OnClick:= {|| ::CrearComplementoPago() }
  // Estatus de cancelacion ante el SAT del registro actual (igual que Rozep y SIA).
  ::oPM_BrowseMain:AddSeparator()
  ::oPM_BrowseMain:AddItem( "Consultar estatus de cancelación" )
  ATail( ::oPM_BrowseMain:aItems ):OnClick:= {|| ::ConsultarEstatusCancelacion() }

  ::oPM_EnviarCorreo:aItems[1]:OnClick:= {|| ::SendEmail() }
  ::oPM_EnviarCorreo:aItems[3]:OnClick:= {|| ::SendWhatsApp() }
  ::oPM_EnviarCorreo:aItems[1]:nImage:= 1
  ::oPM_EnviarCorreo:aItems[3]:nImage:= 2
  ::oPM_EnviarCorreo:aItems[3]:cMessage:= "Es necesario tener la aplicación de escritorio "+;
                                          "de WhatsApp. Instalada en la PC y la ventana Abierta!"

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
METHOD FormClose( oSender, lClose ) CLASS TFormFacturaSOS

   ::oTimerCount:Disable()
   ::oTimerCount:End()

   ::oSQLHistorico:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()

   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturaSOS
   LOCAL aCajas,nIndex,nn,cSQLQuery,nLenCajas

   IF AppData:oDSOreGTouch==NIL
       WITH OBJECT ::oSQLiteDS
            :cConnect:= "DataBase\Parametros.db"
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
   /*
   cSQLQuery:= "SELECT id_terminal,area_venta,id_empresa FROM cat_terminales " + ;
               "WHERE area_venta='Caja'"
   aCajas:= AppData:oDSOreGTouch:QueryArray( cSQLQuery )

   IF aCajas != NIL
      ::aCajas := {}
      nLenCajas:= Len( aCajas )
      nIndex:= 1
      FOR nn := 1 TO nLenCajas
          AAdd( ::aCajas, { aCajas[ nn, 1 ], aCajas[ nn, 2 ], aCajas[ nn, 3 ] } )
          ::oCbxCajas:AddItem( aCajas[ nn, 1 ] )
          IF AllTrim(aCajas[nn,1])==AllTrim(GetComputerName())
             nIndex:= nn
          ENDIF
      NEXT nn
   ENDIF
   */
   ::oCbxCajas:aItems:= {}
   ::oCbxCajas:AddItem( AllTrim(GetComputerName()) )
   ::oCbxCajas:nIndex:= 1
   ::oBtnEjecutar:Click()
   ::oCbxFiltroEspecial:nIndex:= 0
   ::oBrwFacturasMod:GoBottom()
   ::oBrwFacturasMod:SetFocus(.T.)
   ::oTimerCount:lEnabled := .T.

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarComplementoPago( oSender ) CLASS TFormFacturaSOS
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
METHOD AddFactura() CLASS TFormFacturaSOS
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
   ::oED_CondicionPago:Value := "CONTADO"
   ::oGB_Aceptar:Cargo:= "AddRecord"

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
   ::oED_FechaFactura:Value := Date()
   ::oED_FechaVenta:Value := Date()
   ::oED_FolioVenta:Cargo:= .F.
   ::nCapturaItem:= 0
   ::oED_FolioVenta:Value:= Space(10)
   ::oED_TotalVentaOG:Value:= 0.00
   ::oED_FolioVenta:lEnabled:= .T.
   ::oED_UsoCFDI:lEnabled:= .T.
   ::oED_Regimen:lEnabled:= .T.
   ::lAddOther:= .F.
   ::oED_FechaFactura:Refresh()
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD Editar_Factura( oSender ) CLASS TFormFacturaSOS

   ::oSQLHistorico:RefreshCurrent()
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
      IF  ::oSQLHistorico:tipo_factura=="Cliente" .OR. ::oSQLHistorico:tipo_factura=="Clientes" .OR. ;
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
METHOD EditarFactura( oSender ) CLASS TFormFacturaSOS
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
  ::oNE_FolioFactura:Value := ::oSQLHistorico:FOLIO_FACTURA
  ::oNE_FolioFactura:Cargo:= ::oSQLHistorico:FOLIO_FACTURA

  ::oNE_ClaveCliente:Value := ::oSQLHistorico:ID_CLIENTE
  ::oED_RFC:Value:= ::oSQLHistorico:RFC_CLIENTE
  ::oNE_RazonSocial:Value  := ::oSQLHistorico:NOM_CLIENTE
  ::oED_FechaFactura:Value := ::oSQLHistorico:FECHA_FACTURA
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
   ::oED_FolioVenta:lEnabled:= .F.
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
   ::oED_RFC:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaGlobal( oSender ) CLASS TFormFacturaSOS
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
METHOD EditFacturaGlobal( oSender ) CLASS TFormFacturaSOS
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
METHOD ModFiltraFacturas( oSender ) CLASS TFormFacturaSOS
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
            AvisoGrande( "ERROR: No es posible abrir el archivo de Facturas", "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      END
      Wait_Off()
      ::oSQLHistorico:GoBottom(.T.)
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD RellenaCliente() CLASS TFormFacturaSOS

  ::lRfcOk:= .T.

  RETURN .T.

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormFacturaSOS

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
METHOD EditRecord() CLASS TFormFacturaSOS
RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormFacturaSOS

   ::Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormFacturaSOS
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
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormFacturaSOS

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormFacturaSOS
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
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormFacturaSOS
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
METHOD VerArchivoXML( oSender ) CLASS TFormFacturaSOS
  LOCAL cDirXML,cFileXML,cCommand,cMes_Anio

  cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

  cDirXML := SetGetDirXML( cMes_Anio )

   cFileXML:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

  IF !File( cFileXML )
     AvisoGrande( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
              cFileXML + CRLF + " GENERE el PDF! y INTENTE de nuevo" )
     RETURN .F.
  ENDIF

  wapi_ShellExecute(::Handle, "open", "XmlViewer.exe", ;
                    cFileXML,Application:cDirectory + "MindFusion XML Viewer", SW_SHOWNORMAL)


RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturaSOS
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explorer", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturaSOS
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   ShellExecute(, "explorer", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturaSOS

   ::SendEmailCFDI(oSender)

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendWhatsApp( oSender ) CLASS TFormFacturaSOS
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
METHOD SendEmailCFDI( oSender ) CLASS TFormFacturaSOS
   LOCAL cMes_Anio,cDirXML,cFileXML,cDirPDF,cFilePDF,nCorreo,aCorreos,nCuantos,nRecNo
   LOCAL lEnviado,cCorreos,oClientes,cSQLQuery,cBodyEmail,xValor,cCorreoSeleccionado
   LOCAL cCorreoEnviado,Handle,cXMLBody

   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      AvisoGrande("ES NECESARIO TIMBRAR LA FACTURA ANTES DE ENVIAR POR CORREO..","OreganoGourmet,")
      RETURN .F.
   ENDIF
   nCuantos := 0
   IF ::oBrwFacturasMod:oDataSet:RecCount() > 0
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

   IF Empty( cFileXML )
      InfoGrande( "No hay facturas para enviar por correo.", "Enviar correo" )
      RETURN NIL
   ENDIF

   //--------------------------------------------------------------------------
   // Modulo generico de correo (paso 7): envia por Gmail, SMTP propio o Correo
   // Oregano segun la configuracion de la empresa. Antes: TFormBlatNew con CDO
   // y la contrasena en texto plano. send_email y cat_clientes.email los
   // actualiza TFormEnvioDeCorreo.
   //--------------------------------------------------------------------------
   cCorreoEnviado := ""
   WITH OBJECT TFormEnvioDeCorreo():New( Self )

      :nTipoDocumento  := 1          // EMAIL_CFDI (ModEnvioDeCorreo.prg)
      :cIdCliente      := IIF( ::oSQLHistorico:id_cliente == NIL, "", AllTrim( ::oSQLHistorico:id_cliente ) )
      :cNombreCliente  := AllTrim( hb_ValToStr( ::oSQLHistorico:NOM_CLIENTE ) )
      :cRFCCliente     := AllTrim( ::oSQLHistorico:rfc_cliente )
      :cFolioDocumento := AllTrim( ::oSQLHistorico:FOLIO_FACTURA )
      :dFechaDocumento := ::oSQLHistorico:fecha_factura
      :cArchivoXML     := cFileXML
      :cArchivoPDF     := cFilePDF
      :aDestinatarios  := aCorreos

      // New() ya ejecuto FormInitialize(); los DATA ya estan cargados.
      :CargarDocumento()
      :ShowModal()
      cCorreoEnviado := :cEnviadoA

   END WITH

   // Como antes: a quien se envio, en facturas_historico.correo.
   IF ! Empty( cCorreoEnviado )
      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE facturas_historico SET correo=? " + ;
         "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=?", ;
         cCorreoEnviado, ::oSQLEmpresas:id_empresa, ::oSQLHistorico:folio_factura, ;
         DToS( ::oSQLHistorico:fecha_factura ) )
      AppData:oMySqlMain:Execute( cSQLQuery )
   ENDIF

   ::SetFocus( .T. )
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
         AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"

      cFileXML:= cDirXML + "\" +;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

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
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormFacturaSOS

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD ReCalcularIVA( oSender ) CLASS TFormFacturaSOS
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
METHOD Cancelar_CFDI( oSender ) CLASS TFormFacturaSOS
  LOCAL cAcuse, cUUID, cSQLQuery, hRes

  // Cancelacion ante el SAT (CancelarCFDI_SAT, OreganoCancelar.prg; SW o VirtualXML
  // segun proveedor_pac). Solo se marca cancelada si el SAT confirma (202). Si queda
  // pendiente de aceptacion del receptor (201) se marca por_cancelar='S': reloj de
  // arena y naranja; la factura sigue vigente hasta que la consulta lo confirme.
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
  ::Enable()
  ::SetFocus( .T. )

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
// (ConsultarCancelacionCFDI, OreganoCancelar.prg; la misma que Rozep y SIA).
//------------------------------------------------------------------------------
METHOD ConsultarEstatusCancelacion() CLASS TFormFacturaSOS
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
METHOD RefrescarFacturaActual() CLASS TFormFacturaSOS

   TRY
      ::oSQLHistorico:RefreshCurrent()
   CATCH
   END TRY
   ::oBrwFacturasMod:RefreshCurrent()

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturaSOS

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         // MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CambiarTotales( oSender ) CLASS TFormFacturaSOS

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
METHOD Generar_PDF(nConFolio,lOpenPDF) CLASS TFormFacturaSOS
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
METHOD GenerarPDFtoEmail() CLASS TFormFacturaSOS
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

      // UPDATE directo por llave (igual que Generar_PDF): Edit()/Update() puede
      // fallar con "fields:xml_pac have changed" si xml_pac cambio despues de leerlo.
      TEXT INTO cSQLQuery
        UPDATE facturas_historico SET
           fecha_timbrado=?,cadena_original=?,cadena_timbre=?,sello_cfdi=?,
           sello_timbre=?,certificado_sat=?,certificado_cfdi=?,
           uuid=?,estatus=?,vigente=?,xml_pac=?
           WHERE
           folio_factura=? AND id_empresa=?
      ENDTEXT
      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                 aCFDI[7],aCFDI[1],aCFDI[2],aCFDI[3],aCFDI[4],aCFDI[6],aCFDI[5],aCFDI[9],;
                 "T", "S", MemoRead(cFileXML), ::oSQLHistorico:folio_factura,::oSQLHistorico:id_empresa )
      AppData:oMySQLMain:Execute(cSQLQuery)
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
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormFacturaSOS

RETURN NIL

//------------------------------------------------------------------------------
METHOD BV_SiaPedidosCheckState( oSender ) CLASS TFormFacturaSOS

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
METHOD CbxTipoComprobanteExit( oSender, oNextCtl ) CLASS TFormFacturaSOS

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

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn3GetData( oSender, Value, nImage ) CLASS TFormFacturaSOS
   DO CASE
      CASE Value == "S"; nImage := 6; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormFacturaSOS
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
METHOD TimerCountTimer( oSender ) CLASS TFormFacturaSOS
   LOCAL cSQLQuery,nRecs,dFechaUno,dFechaDos,cFechaUno,cFechaDos,nResult
   LOCAL nIva,nSumatoria,nImporteIVA,nSubTotal,nDescuentos,lActualizar,nISR
   LOCAL nImporte,nImporteConDescto,oSQLPagos,aPagos

   ::oNE_HoraFactura:Value:= Time()
   ::oTimerCount:Stop()
   // Durante la captura (Nuevo/Editar) no se toca la lista: con el AddNew
   // pendiente el timer releia o reabria la lista y el Update podia grabar
   // sobre otro renglon (24-dic-2026: NC B00048125 sobre B00047913 en SIA).
   // Se vuelve a encender al grabar, cancelar o regresar a la lista.
   IF ::oFolderPage2:lEnabled .OR. ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      RETURN NIL
   ENDIF
   IF ::oBrwFacturasMod:oDataSet:RecCount()==0
      RETURN NIL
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
         ::oBrwFacturasMod:SetFocus(.T.)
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
   lActualizar:= .F.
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
      ::oSQLDetalleMain:Skip()
   ENDDO
   ::oSQLDetalleMain:RestoreState(.T.)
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
   ::oNE_FolioDeVenta:Value:= ::oSQLHistorico:folio_venta
   ::oNE_TotalTicket:Value := ::oSQLHistorico:total_venta
   ::oNE_SumaMenosDescto:Value:= ::oNE_SubTotalSIA:Value - ::oNE_DescuentoSIA:Value

   IF nSumatoria!=::oSQLHistorico:sumatoria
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
      ::oSQLHistorico:Refresh()
   ENDIF
   ::oBrwDoctosRel:aArrayData:= {}
   cSQLQuery:= "SELECT folio_factura,"+;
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
      ENDIF
   ENDIF

   ::oBrwDetalleMain:aCols[6]:cFooter := Transform( nSumatoria, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[7]:cFooter := Transform( nDescuentos, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[8]:cFooter := Transform( nISR, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[9]:cFooter := Transform( nImporteIVA, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[11]:cFooter:= Transform( nSubTotal, "9,999,999.99" )

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage ) CLASS TFormFacturaSOS

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormFacturaSOS
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]>0
     IF !::oBrwNotasDeVenta:IsMultipleEdit() .and. !lCanceled
         ::oBrwNotasDeVenta:SetValue( 6, Value )
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit ) CLASS TFormFacturaSOS
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]=0
     RETURN .F.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormFacturaSOS
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, oSQLCliente
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   ::oNE_PorCienDescto:Value:= ::oSQLHistorico:descto1
   ::oNE_PorCienIVA:Value   := ::oSQLHistorico:iva_porciento
   ::oNE_Sumatoria:Value    := 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value := 0
   ::oNE_ImporteIVA:Value   := 0
   ::oNE_SubIVA:Value       := 0
   ::oNE_TotalGeneral:Value:= 0

   nIva := 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         IF :iva_importe>0
            ::oNE_Sumatoria:Value+= :cantidad * :precio_iva
            ::oNE_ImporteIVA:Value+= :iva_importe
            IF :descuento>0
               ::oNE_TotalGeneral:Value+= :total
            ELSE
               ::oNE_TotalGeneral:Value+= :total
            ENDIF
            ::oNE_ImporteDescuento:Value+= :descuento
         ELSE
            ::oNE_Sumatoria:Value+= :cantidad * :precio
            ::oNE_ImporteDescuento:Value+= :descuento
            IF :descuento>0
               ::oNE_TotalGeneral:Value+= :total
            ELSE
               ::oNE_TotalGeneral:Value+= :total
            ENDIF
         ENDIF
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

      // ::oNE_ClaveCliente:Value:= oSQLCliente:id_cliente
      // ::oNE_NombreCliente:Value:= oSQLCliente:nombre_cliente

      TEXT INTO cSQLQuery
         UPDATE facturas_historico SET
         sumatoria=?, iva=?,
         total=?, descuentos=? WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
      ENDTEXT

      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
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
   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyFolioFactura() CLASS TFormFacturaSOS

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:folio_factura )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormFacturaSOS

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:uuid )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormFacturaSOS

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:rfc_cliente )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearComplementoPago() CLASS TFormFacturaSOS

  IF ::oSQLHistorico:tipo_comprobante=="P"
     AvisoGrande( "LA FACTURA SELECCIONADA, NO CORRESPONDE PARA APLICAR COMPLENTO DE PAGOS..", "CFDI 4.0")
     RETURN .F.
  ENDIF
  ::oBrwFacturasMod:cargo:= ::oSQLHistorico:folio_factura
  ::AddFacturaPagos(444)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormFacturaSOS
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

  ::oED_RfcPagos:Value         := ::oSQLHistorico:rfc_cliente
  ::oED_RegimenPagos:Value     := ::oSQLHistorico:regimen_receptor
  ::oNE_FolioFacturaPagos:Value:= ::oSQLEmpresas:fol_facturas + 1
  ::oNE_ComprobantePagos:Value:= "<P>  Pagos"
  ::oNE_HoraFacturaPagos:Value:= Time()
  ::oED_FechaCfdiPagos:SetFocus(.T.)

 RETURN NIL


//------------------------------------------------------------------------------
METHOD EditarFechaHora() CLASS TFormFacturaSOS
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

     ::oSQLHistorico:Refresh()

  ENDIF

 RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormFacturaSOS
  LOCAL cSQLQuery,lEditarCliente,cFolioFactura,dFechaFactura,cID_Cliente,cRFC_Cliente
  LOCAL cTipoCFDI,cTipoFactura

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
METHOD BtnUndoGlobalClick( oSender ) CLASS TFormFacturaSOS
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
METHOD BtnGrabarFacturaGlobalClick( oSender ) CLASS TFormFacturaSOS
  LOCAL oEmpresa,cSQLQuery,lNuevo,nFolioFactura,nIva,nLastFolio,nLen,aLastFolios,aFolios
  LOCAL cNombre,nPosCrlf,nCuantasVentas,nVenta,nTotFacturado,cTipoSoftware,nErrorCode
  LOCAL cFileVentas,cMES_ANIO ,cDirXML,cFilePropinas,aVentas,cFolios,nImporte,nSubTotal
  LOCAL cEntero,cDecimal,cImporte,cFormaPago,oSQLVentas,cFechaDeVenta,lAlerta,nRecnoMaster
  LOCAL cPeriocidad,cNumeroMes,oSQLFacturaGlobal,lNuevaFacturaGlobal,nPagesVentas

  IF !::oChkFacturarPorLote:lChecked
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
     AvisoGrande("EXISTE VENTAS CON SALDO POR FACTURAR EN <NEGATIVOS>, POR FAVOR"+CRLF+;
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
        AvisoGrande("NO ES NECESARIO HACER FACTURAS POR LOTES CUANDO SOLO TIENE UNA FORMA DE PAGO"+CRLF+;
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
	oSQLFacturaGlobal:id_cliente:= ::oNE_IDClienteGlobal:Value
	oSQLFacturaGlobal:rfc_cliente:= ::oED_RfcClienteGlobal:Value
   oSQLFacturaGlobal:nom_cliente:= "VENTAS AL PUBLICO EN GENERAL"
	oSQLFacturaGlobal:sumatoria:= ::oNE_SubTotalGlobal:Value
	oSQLFacturaGlobal:iva_porciento:= 0.00 // 160000
	oSQLFacturaGlobal:iva:= ::oNE_IVAGlobal:Value
	oSQLFacturaGlobal:total:= ::oNE_TotalGlobal:Value
	oSQLFacturaGlobal:total_venta:= ::oNE_TotalGlobal:Value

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
            Wait_Off()
            AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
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
            IF ::oCbxIVA:nIndex==2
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
                    IF aVentas[8]== 0
                       aVentas[8]:= aVentas[5]
                    ENDIF
               CASE ::oRM_Ventas:nIndex==6
                    IF aVentas[8]== 0
                       aVentas[8]:= aVentas[4]+aVentas[5]
                    ENDIF
               CASE ::oRM_Ventas:nIndex==7
                    IF aVentas[8]== 0
                       aVentas[8]:= aVentas[7]
                    ENDIF
            ENDCASE
            IF ::oCbxIVA:nIndex==2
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
            AvisoGrande( "Ha ocurrido un Error en el Servidor..", "Error de Conexión" )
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

//------------------------------------------------------------------------------
METHOD CalculaTotalGlobal( lGrabarTotales ) CLASS TFormFacturaSOS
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
METHOD BuscarClienteEnSia() CLASS TFormFacturaSOS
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
METHOD BtnAddDRClick( oSender ) CLASS TFormFacturaSOS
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
METHOD BtnDelDRClick( oSender ) CLASS TFormFacturaSOS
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
METHOD OpenFolders( oSender ) CLASS TFormFacturaSOS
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
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturaSOS

   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
      :lClienteSIA:= .F.
      :lVieneDeSIA:= .T.
      :ShowModal()
      IF :nModalResult == mrOK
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
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
  LOCAL cSQLQuery,aClientes,cRFC,cChar,nLenRFC,nMes,nDia,nn,cHTML

  aClientes:= {}

  IF oNextCtl == ::oBtnCheckBox .OR. ;
     oNextCtl == ::oGB_Aceptar
     RETURN .T.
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
             :oFolderClientes:nIndex:= 2
             :oFolderPage1:Hide()
             :lClienteSIA:= .F.
             :lVieneDeSIA:= .F.
             :ShowModal()
             IF :nModalResult == mrOK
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
                   IF Empty(AllTrim(::oNE_RazonSocial:Value))
                      ::oNE_RazonSocial:Value:= ::oSQLClientes:nombre_cliente
                   ENDIF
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
                   ::oNE_RazonSocial:lEnabled:= .T.
                   ::oNE_RazonSocial:nClrPane:= clWindow
                   ::oNE_RazonSocial:nClrText:= 0xC40000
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
           IF Empty(AllTrim(::oNE_RazonSocial:Value))
              ::oNE_RazonSocial:Value:= ::oSQLClientes:nombre_cliente
           ENDIF
           ::oLBE_NombreCliente:cText:= cHTML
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
           IF ::oED_TipoDeImpuesto:value=="001"
              ::oNE_TipoDeImpuesto:Value:= "ISR"
           ELSEIF ::oED_TipoDeImpuesto:value=="002"
              ::oNE_TipoDeImpuesto:Value:= "IVA"
           ELSEIF ::oED_TipoDeImpuesto:value=="003"
              ::oNE_TipoDeImpuesto:Value:= "IEPS"
           ENDIF
           IF oSender:value=="XAXX010101000"
              ::oNE_RazonSocial:lEnabled:= .T.
              ::oNE_RazonSocial:nClrPane:= clWindow
              ::oNE_RazonSocial:nClrText:= 0xC40000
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
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                    ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                    IF Empty(AllTrim(::oNE_RazonSocial:Value))
                       ::oNE_RazonSocial:Value:= ::oSQLClientes:nombre_cliente
                    ENDIF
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
  ENDIF
  ::SetFocus(.T.)

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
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
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormFacturaSOS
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
METHOD BtnEjecutarClick( oSender ) CLASS TFormFacturaSOS

   Application:lBusy:= .T.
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
           AvisoGrande( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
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
           IF oSender:cargo==NIL
              Wait_Off()
           ENDIF
           AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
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
           IF oSender:cargo==NIL
              Wait_Off()
              ::SetFocus(.T.)
           ENDIF
          AvisoGrande( "ERROR: No es posible abrir el catalogo de Items", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
   END WITH
   Application:lBusy:= .F.
   ::oBtnEjecutar:Cargo:= NIL
   ::oBrwDetalleMain:oFooter:oFont:= TFont():Create( "Consolas",10, 1, 580 )
   ::oBrwFacturasMod:GoBottom()
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )
   ::oBrwFacturasMod:SetFocus(.T.)
   ::oBevel1:Enable()
   ::oToolBar:Enable()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormFacturaSOS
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
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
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
METHOD ModImprimir( oSender ) CLASS TFormFacturaSOS
   LOCAL cFileXML,cDirPDF,cMES_ANIO,cFilePDF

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
METHOD PrinterCFDI_Carta( oSender, oNextCtl ) CLASS TFormFacturaSOS
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,cFormaPago
  LOCAL cTotalLetras,cCadenaQR,cMes_Anio,cXML,nPos1,nPos2,cNoCertificado,cFilePDF
  LOCAL cLugarExpedicion,cDomiCliente,oSQLClientes,cNombreSuc,cRazonSuc,cFechaTimbrado
  LOCAL cFechaEmision,cDirPDF,cDirXML,cFileQR,cFileXML,nError,cRegimenReceptor,cTipoComprobante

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

  IF ::oSQLHistorico:isr_retenido > 0
     oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-refaccionarias-isr.fr3" )
  ELSE
     oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-refaccionarias.fr3" )
  ENDIF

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
  // oFR:DesignReport()
  oFR:ShowReport()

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
METHOD PrinterCFDI_Rollo( oSender, oNextCtl ) CLASS TFormFacturaSOS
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
METHOD BtnDoctosClick( oSender ) CLASS TFormFacturaSOS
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
  ::oBrwFacturasMod:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_SubTotalPagoExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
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
METHOD BtnCambiarFechaClick( oSender ) CLASS TFormFacturaSOS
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
METHOD BtnCheckBoxClick( oSender ) CLASS TFormFacturaSOS
   LOCAL cSQLQuery, aClientes

   IF !oSender:lPushed
      oSender:lPushed := .T.
   ELSE
      oSender:lPushed := .F.
   ENDIF
   IF oSender:lPushed
      ::oED_RFC:Value := "XAXX010101000"
      ::oED_RFC:Refresh()
      WITH OBJECT ::oCbxTipoComprobante
           :nIndex:= 1
      END WITH
      cSQLQuery := "SELECT id_cliente FROM cat_clientes WHERE "+;
                   "nif='" + AllTrim(::oED_RFC:value) + "'"
      ::oNE_ClaveCliente:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery )
      IF ::oNE_ClaveCliente:Value==NIL
         ::oNE_ClaveCliente:Value:= ""
      ENDIF
      cSQLQuery := "SELECT nombre_cliente FROM cat_clientes WHERE "+;
                   "nif='" + AllTrim(::oED_RFC:value) + "'"
      ::oNE_RazonSocial:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery )
      IF ::oNE_RazonSocial:Value==NIL .OR. Empty(::oNE_RazonSocial:Value)
         ::oNE_RazonSocial:Value:= "PÚBLICO EN GENERAL"
      ENDIF
      ::oED_UsoCFDI:Value:= "S01"
      ::oED_Regimen:value:= "616"
   ELSE
      ::oED_RFC:Value:= Space( 20 )
      ::oBtnImportarVenta:lEnabled := .F.
   ENDIF
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormFacturaSOS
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
METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
  LOCAL cValor,cSQLQuery

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+oSender:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  ::oNE_FormaDePago:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_MetodoDePagoBtnClick( oSender, Value ) CLASS TFormFacturaSOS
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
METHOD ED_MetodoDePagoExit( oSender, oNextCtl ) CLASS TFormFacturaSOS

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
METHOD ED_TipoDeImpuestoBtnClick( oSender, Value ) CLASS TFormFacturaSOS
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
METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl ) CLASS TFormFacturaSOS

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
METHOD ED_UsoCFDIPagosBtnClick( oSender, Value ) CLASS TFormFacturaSOS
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
METHOD ED_RegimenPagosBtnClick( oSender, Value ) CLASS TFormFacturaSOS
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
METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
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
METHOD ED_RegimenPagosExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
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
METHOD CbxFormaPagoGlobalChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaSOS
   oSender:cargo:= SubStr( oSender:aItems[nIndex], 2, 2 )
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFormaPagoGlobalExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
   oSender:cargo:= SubStr( oSender:aItems[oSender:nIndex], 2, 2 )
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxMetodoPagoExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxDetalleFoliosChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaSOS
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
METHOD CbxIVAChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaSOS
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
METHOD ED_FechaNotasVentaExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
   ::oBtnOkFacturaGlobal:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVentasDelDiaClick( oSender ) CLASS TFormFacturaSOS
  LOCAL cSQLQuery,oSQLVentas,cTipoSoftware,lFacturar,cQueFacturar,nSubTotal,nIVA,nTotal
  LOCAL nPrecio,aFolios,aLastFolios,nLen,nLastFolio,nFolioFactura,oEmpresa
  LOCAL aPedidos,aPropinas,nn,nImporte,nTotalFacturado,nTotalTarjeta,nTotalEfectivo,aVentas
  LOCAL nFacturado,nSaldoFactura,oSQLOtrosPagos,nOP_Tarjetas,nOP_Efectivo,cTipoTarjeta
  LOCAL nFolioInicial,nFolioFinal,cFolios,nSegundos,cHoras

  Wait_On("BUSCANDO VENTAS...")
  IF ! PingSesionBD()
     Wait_Off()
      AvisoGrande( "LA CONEXION CON EL SERVIDOR SE PERDIO..(MySQL)", "SoftAdmin" )
     RETURN .F.
  ENDIF
  cHoras:= Intervalo72Hrs(Date(),Time(),::oED_FechaNotasVenta:Value,Time())
  nSegundos:= TimeAsSeconds(cHoras)
  IF nSegundos > 259200 // 72 Horas
     ::oED_FechaFacturaGlobal:Value:= Date()
  ELSE
     ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNotasVenta:Value
  ENDIF
  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
  cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  ::oED_FechaNVFinal:Value:= CToD("  /  /    ")
  IF !Empty(::oED_FechaNVFinal:Value)
     cHoras:= Intervalo72Hrs(Date(),Time(),::oED_FechaNVFinal:Value,Time())
     nSegundos:= TimeAsSeconds(cHoras)
     IF nSegundos > 259200 // 72 Horas
        ::oED_FechaFacturaGlobal:Value:= Date()
     ELSE
        ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNotasVenta:Value
     ENDIF
     IF Date() > ::oED_FechaNVFinal:Value
        ::oBevel47:nClrPane:= 0x1E1ECA
        ::oLabel319:nClrText:= clWhite
        ::oBevel47:Refresh(.T.)
     ENDIF
     cSQLQuery:= "SELECT * FROM mov_ventas WHERE " + ;
                 "fecha_venta>='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                 "fecha_venta<='" + DToS( ::oED_FechaNVFinal:Value ) +"' AND "+ ;
                 "(sta_cobrada LIKE '%EFEC%' OR "+;
                 "sta_cobrada LIKE '%TARJ%' OR "+;
                 "sta_cobrada LIKE '%CRED%' OR "+;
                 "sta_cobrada LIKE '%CHEQ%' OR "+;
                 "sta_cobrada LIKE '%PASE%') AND + sta_venta='COBRADO' "+;
                 "ORDER BY fecha_venta,folio_venta"
  ELSE
     cSQLQuery:= "SELECT * FROM mov_ventas WHERE " + ;
                 "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                 "(sta_cobrada LIKE '%EFEC%' OR "+;
                 "sta_cobrada LIKE '%TARJ%' OR "+;
                 "sta_cobrada LIKE '%CRED%' OR "+;
                 "sta_cobrada LIKE '%CHEQ%' OR "+;
                 "sta_cobrada LIKE '%PASE%') AND + sta_venta='COBRADO' "+;
                 "ORDER BY fecha_venta,folio_venta"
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
     Wait_Off()
     AvisoGrande( "NO HAY VENTAS CON LA FECHA DE VENTAS" + CRLF + cSQLQuery )
  ENDIF
  ::oBrwNotasDeVenta:aArrayData:= {}
  oSQLVentas:GoTop()
  DO WHILE !oSQLVentas:EOF()
     nTotalFacturado:= 0
     nTotalTarjeta:= 0
     nTotalEfectivo:= 0
     IF oSQLVentas:sta_venta == "CANCELADA"
        oSQLVentas:skip()
        LOOP
     ENDIF
     cSQLQuery:= "SELECT * FROM ventas_formas_pago WHERE "+;
                 "id_empresa='"+oSQLVentas:id_empresa+"' AND "+;
                 "fecha_venta='"+DToS(oSQLVentas:fecha_venta)+"' AND "+;
                 "folio_venta='"+AllTrim(str(oSQLVentas:folio_venta))+"' AND "+;
                 "folio_unique='"+AllTrim(str(oSQLVentas:id_unique))+"'"
     oSQLOtrosPagos:= AppData:oDSOreGTouch:Query( cSQLQuery )
     oSQLOtrosPagos:Open()
     IF oSQLVentas:imp_facturado > 0
        IF oSQLVentas:imp_facturado==oSQLVentas:total
           oSQLVentas:skip()
           LOOP
        ENDIF
     ENDIF
     oSQLOtrosPagos:GoTop()
     IF oSQLOtrosPagos:RecCount()>0
         nOP_Tarjetas:= 0
         nOP_Efectivo:= 0
         nTotalFacturado:= 0
         nTotalTarjeta:= 0
         nTotalEfectivo:= 0
         nSaldoFactura:= 0
         oSQLOtrosPagos:GoTop()
         DO WHILE !oSQLOtrosPagos:EOF()
            nOP_Tarjetas:= oSQLOtrosPagos:imp_tarjetas
            nOP_Efectivo:= oSQLOtrosPagos:imp_efectivo
            DO CASE
               CASE nOP_Tarjetas > 0 .AND. nOP_Efectivo==0
                    IF oSQLOtrosPagos:imp_facturado > 0
                       IF oSQLOtrosPagos:imp_facturado==oSQLOtrosPagos:imp_tarjetas
                             oSQLOtrosPagos:Skip()
                             LOOP
                       ELSE
                             nTotalFacturado:= oSQLOtrosPagos:imp_facturado
                             nTotalTarjeta:= nOP_Tarjetas - oSQLOtrosPagos:imp_facturado
                       ENDIF
                    ELSE
                       nTotalTarjeta:= nOP_Tarjetas
                    ENDIF
               CASE nOP_Tarjetas==0 .AND. nOP_Efectivo>0
                    IF oSQLOtrosPagos:imp_facturado > 0
                       IF oSQLOtrosPagos:imp_facturado==oSQLOtrosPagos:imp_efectivo
                          oSQLOtrosPagos:Skip()
                          LOOP
                       ELSE
                          nTotalFacturado:= oSQLOtrosPagos:imp_facturado
                          nTotalEfectivo:= nOP_Efectivo - oSQLOtrosPagos:imp_facturado
                       ENDIF
                    ELSE
                       nTotalEfectivo:= nOP_Efectivo
                    ENDIF
            END CASE
            cTipoTarjeta:=IF(oSQLOtrosPagos:tipo_tarjeta=NIL .OR. ;
                                Empty(oSQLOtrosPagos:tipo_tarjeta)," ",oSQLOtrosPagos:tipo_tarjeta)
            IF oSQLOtrosPagos:tot_tarjetas>0 .AND. oSQLVentas:imp_facturado==0
               nSaldoFactura:= oSQLOtrosPagos:tot_tarjetas
            ELSEIF oSQLOtrosPagos:tot_efectivo>0 .AND. oSQLVentas:imp_facturado==0
               nSaldoFactura:= oSQLOtrosPagos:tot_efectivo
            ELSE
               nSaldoFactura:= oSQLVentas:tot_venta-oSQLVentas:imp_facturado
            ENDIF
            AAdd( ::oBrwNotasDeVenta:aArrayData, ;
                   { DToC(oSQLVentas:fecha_venta),;
                     oSQLVentas:folio_venta, ;
                     oSQLVentas:tot_venta, ;
                     oSQLOtrosPagos:tot_efectivo, ;
                     oSQLOtrosPagos:tot_tarjetas, ;
                     cTipoTarjeta, ;
                     oSQLVentas:imp_facturado, ;
                     nSaldoFactura, " ", ;
                     oSQLVentas:folio_factura, ;
                     oSQLVentas:sumatoria, ;
                     oSQLVentas:iva} )
             oSQLOtrosPagos:Skip()
         ENDDO
     ELSE
         nSaldoFactura:= 0
         DO CASE
            CASE oSQLVentas:imp_tarjeta > 0 .AND. oSQLVentas:imp_efectivo == 0
                    IF oSQLVentas:imp_facturado > 0
                       nSaldoFactura:= oSQLVentas:total-oSQLVentas:imp_facturado
                       nTotalTarjeta:= oSQLVentas:imp_tarjeta-oSQLVentas:imp_facturado
                    ELSE
                       nTotalTarjeta:= oSQLVentas:imp_tarjeta
                       nSaldoFactura:= oSQLVentas:total-oSQLVentas:imp_tarjeta
                    ENDIF
         CASE oSQLVentas:imp_tarjeta > 0 .AND. oSQLVentas:imp_efectivo > 0
              IF oSQLVentas:imp_facturado > 0
                 nSaldoFactura:= oSQLVentas:total-oSQLVentas:imp_facturado
                 DO CASE
                    CASE oSQLVentas:imp_tarjeta >= oSQLVentas:imp_facturado
                         nTotalTarjeta:= 0
                         nTotalEfectivo:= oSQLVentas:imp_efectivo
                    CASE oSQLVentas:imp_efectivo >= oSQLVentas:imp_facturado
                         nTotalTarjeta:= oSQLVentas:imp_tarjeta
                         nTotalEfectivo:= oSQLVentas:imp_efectivo - (oSQLVentas:imp_facturado-oSQLVentas:imp_tarjeta)
                    CASE oSQLVentas:tot_efectivo < oSQLVentas:TOT_FACTURADO .AND. oSQLVentas:tot_tarjeta < oSQLVentas:TOT_FACTURADO
                         nTotalTarjeta:= oSQLVentas:imp_tarjeta
                         nTotalEfectivo:= oSQLVentas:imp_efectivo
                 ENDCASE
              ELSE
                 nTotalTarjeta:= oSQLVentas:imp_tarjeta
                 nTotalEfectivo:= oSQLVentas:imp_efectivo
                 nSaldoFactura:= oSQLVentas:imp_tarjeta+oSQLVentas:imp_efectivo
              ENDIF
         CASE oSQLVentas:imp_tarjeta==0 .AND. oSQLVentas:imp_efectivo>0
              IF oSQLVentas:imp_facturado > 0
                 nSaldoFactura:= oSQLVentas:total - oSQLVentas:imp_facturado
                 nTotalEfectivo:= oSQLVentas:imp_efectivo-oSQLVentas:imp_facturado
              ELSE
                 nTotalEfectivo:= oSQLVentas:imp_efectivo
                 nSaldoFactura:= oSQLVentas:imp_efectivo
              ENDIF
         OTHER
              IF oSQLVentas:imp_facturado > 0
                 nSaldoFactura:= oSQLVentas:imp_facturado
                 nTotalEfectivo:= oSQLVentas:imp_efectivo-oSQLVentas:imp_facturado
              ELSE
                 nTotalEfectivo:= oSQLVentas:imp_efectivo
                 nSaldoFactura:= oSQLVentas:imp_tarjeta+oSQLVentas:imp_efectivo
              ENDIF
         END CASE
         AAdd( ::oBrwNotasDeVenta:aArrayData, ;
               { DToC(oSQLVentas:fecha_venta),;
                 oSQLVentas:folio_venta, ;
                 oSQLVentas:total, ;
                 nTotalEfectivo, ;
                 nTotalTarjeta, ;
                 oSQLVentas:tipo_tarjeta, ;
                 oSQLVentas:imp_facturado, ;
                 nSaldoFactura, " ", ;
                 oSQLVentas:folio_factura, ;
                 oSQLVentas:sumatoria, ;
                 oSQLVentas:iva} )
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
         nSubTotal:= aVentas[9]
         nIVA:= aVentas[10]
         nImporte:= aVentas[3]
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
   ::oRM_Ventas:nIndex:= 0

   ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCredito:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aDebito:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::aCash:= AClone( ::oBrwNotasDeVenta:aArrayData )

   ::oBrwNotasDeVenta:Refresh(.T.)
   ::oBrwNotasDeVenta:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnExcelClick( oSender ) CLASS TFormFacturaSOS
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
  AvisoGrande("DATOS IMPORTADOS")

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RfcPagosExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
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
METHOD BtnFilterFacturasClick( oSender ) CLASS TFormFacturaSOS
  LOCAL cSQLQuery

  ::oTimerCount:Stop()
  cSQLQuery:=""
  WITH OBJECT TFormBuscarCliente():New(self)
       :oED_Clave:Value:= Space(20)
       :oED_NombreCliente:value:= Space(5)
       :RequestState()
       :ShowModal()
       IF :nModalResult == mrOK
          IF !EMPTY( ALLTRIM( :oED_Clave:value ) )
             cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
                         "rfc_cliente='"+ ALLTRIM( :oED_Clave:Value )  + "'"
          ENDIF
          IF !EMPTY( ALLTRIM( :oED_NombreCliente:value ) )
             cSQLQuery:= "SELECT * FROM facturas_historico WHERE nom_cliente "+;
                         "LIKE '%" + ALLTRIM(:oED_NombreCliente:value) + "%'"
          ENDIF
          IF !EMPTY( ALLTRIM( :oED_UUID:value ) )
             cSQLQuery+= "SELECT * FROM facturas_historico WHERE uuid "+;
                         "LIKE '%" + ALLTRIM(:oED_UUID:value) + "%'"
          ENDIF
          IF !EMPTY( ALLTRIM( :oED_Folio:value ) )
             cSQLQuery+= "SELECT * FROM facturas_historico WHERE folio_factura "+;
                         "LIKE '%" + ALLTRIM(:oED_Folio:value) + "%'"
          ENDIF
          IF Empty(cSQLQuery)
             cSQLQuery+= "SELECT * FROM facturas_historico WHERE "
             IF :oRM_TipoFactura:nIndex> 0
                IF :oRM_TipoFactura:nIndex == 1
                   cSQLQuery+= "tipo_comprobante='I' "+;
                                "ORDER BY fecha_factura,folio_factura"
                ELSEIF :oRM_TipoFactura:nIndex == 2
                   cSQLQuery+= "tipo_comprobante='E' "+;
                                "ORDER BY fecha_factura,folio_factura"
                ELSEIF :oRM_TipoFactura:nIndex == 3
                   cSQLQuery+= "tipo_comprobante='T' "+;
                                "ORDER BY fecha_factura,folio_factura"
                ELSEIF :oRM_TipoFactura:nIndex == 4
                   cSQLQuery+= "tipo_comprobante='N' "+;
                                "ORDER BY fecha_factura,folio_factura"
                ELSEIF :oRM_TipoFactura:nIndex == 5
                   cSQLQuery+= "tipo_comprobante='P' "+;
                                "ORDER BY fecha_factura,folio_factura"
                ELSEIF :oRM_TipoFactura:nIndex == 6
                   cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico master " + ;
                               "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente "+;
                               "WHERE "+;
                               "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                               "master.fecha_factura>='" + DToS(::oED_FechaUnoFiltro:Value) + "' AND " + ;
                               "master.fecha_factura<='" + DToS(::oED_FechaDosFiltro:Value) + "' "+;
                               "ORDER BY master.fecha_factura,master.folio_factura"
                ELSE
                   cSQLQuery+= " ORDER BY fecha_factura,folio_factura"
                ENDIF
             ENDIF
          ELSE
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
                ELSEIF :oRM_TipoFactura:nIndex == 6
                   cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico master " + ;
                               "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente "+;
                               "WHERE "+;
                               "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                               "master.fecha_factura>='" + DToS(::oED_FechaUnoFiltro:Value) + "' AND " + ;
                               "master.fecha_factura<='" + DToS(::oED_FechaDosFiltro:Value) + "' "+;
                               "ORDER BY master.fecha_factura,master.folio_factura"
                ELSE
                   cSQLQuery+= " ORDER BY fecha_factura,folio_factura"
                ENDIF
             ENDIF
          ENDIF
          // MsgMemo( cSQLQuery, "PRIMER BLOQUE" )
          // MsgMemo( cSQLQuery, "SEGUNDO BLOQUE" )
          :End()
       ENDIF
  END WITH
  IF Len( cSQLQuery ) > 0
     Wait_On( "EJECUTANDO FILTRO.. POR FAVOR ESPERE" )
     WITH OBJECT ::oSQLFiltro
           :oDataSource:= AppData:oMySQLMain
           :Close()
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
     ::oSQLFiltro:GoTop()
  ELSE
     cSQLQuery:= "SELECT * FROM facturas_historico WHERE '0'"
     WITH OBJECT ::oSQLFiltro
           :oDataSource:= AppData:oMySQLMain
           :Close()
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
     ::oSQLFiltro:GoTop()
     ::oBrwFacturasFiltro:SetFocus(.T.)
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormFacturaSOS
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
METHOD BtnEditDomicilioClick( oSender ) CLASS TFormFacturaSOS
   ::EditarDatosCliente()
RETURN Nil

//------------------------------------------------------------------------------
METHOD PDF_ConFolio( oSender ) CLASS TFormFacturaSOS

  ::Generar_PDF(77,.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD Generar_PDF_SinFolio( oSender ) CLASS TFormFacturaSOS

   ::Generar_PDF(55,.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaSOS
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
 ELSEIF nIndex==4
       dFecha:= "01/01/" + Str( Year(Date())-1, 4 )
       dFechaUno:= CToD( dFecha )
       dFechaDos:= Date()
       cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
       cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )

       cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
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

       cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                    "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
                    "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                    "master.fecha_factura>='" + cFechaUno + "' AND " + ;
                    "master.fecha_factura<='" + cFechaDos + "' AND " +  ;
                    "master.estatus='T' ORDER BY master.folio_factura"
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
METHOD BtnObservacionesClick( oSender ) CLASS TFormFacturaSOS
  LOCAL cNotas,cSQLQuery

  ::ShowPopupMenu( ::oMenuNotas, ;
                    ::oBtnObservaciones:nLeft, ;
                    ::oBtnObservaciones:nTop + ::oBtnObservaciones:nHeight + 90 )

RETURN Nil

//------------------------------------------------------------------------------
METHOD AgregarNotas( oSender ) CLASS TFormFacturaSOS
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
METHOD AgregarLeyendas( oSender ) CLASS TFormFacturaSOS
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
METHOD BtnObservacionesDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormFacturaSOS

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnEditarConceptoClick( oSender ) CLASS TFormFacturaSOS

   ::oNE_SubTGlobalSIA:lEnabled:= .T.
   ::oED_Concepto:lEnabled:= .T.
   ::oNE_IvaGlobalSIA:lEnabled:= .T.
   ::oNE_TotalGlobalSIA:lEnabled:= .T.
   ::oED_DescripcionGlobal:lEnabled:= .T.
   ::oNE_SubTGlobalSIA:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnSaveConceptoClick( oSender ) CLASS TFormFacturaSOS
   ::oNE_SubTGlobalSIA:lEnabled:= .F.
   ::oNE_IvaGlobalSIA:lEnabled:= .F.
   ::oNE_TotalGlobalSIA:lEnabled:= .F.
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
   ::oBrwNotasDeVenta:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormFacturaSOS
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

METHOD BtnBrowseItems( oSender ) CLASS TFormFacturaSOS
   /*
   WITH OBJECT TFormItemsDetalle():New( Self )
      :ShowModal()
   END WITH
   */
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormFacturaSOS

   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF
   ::oSQLDetalle:Delete()
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
   ::CalculaTotal(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNotasClick( oSender ) CLASS TFormFacturaSOS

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
METHOD BtnComplementoINEClick( oSender ) CLASS TFormFacturaSOS
   WITH OBJECT TFormINE()
        :cID_FACTURA:= IF( ValType(::oNE_FolioFactura:Value)="N",;
                           AllTrim(Str(::oNE_FolioFactura:Value)), ;
                           AllTrim(::oNE_FolioFactura:Value) )
        :New()
        :ShowModal()
   END WITH
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDRsClick( oSender ) CLASS TFormFacturaSOS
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
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormFacturaSOS

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormFacturaSOS
   LOCAL cSQLQuery,oSQLCliente,cValor,nRecno,oSQLPagos

   IF ::oBrwDetalle:nLen = 0
      AvisoGrande( "NO HAY DETALLE DE CONCEPTO y/o PRODUCTOS" )
      RETURN .F.
   ENDIF
   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
               "id_formaspago='"+::oED_FormaDePago:value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF cValor==NIL .OR. Empty(cValor)
      AvisoGrande("La forma de pago es un valor invalido" )
      ::oED_FormaDePago:SetFocus(.T.)
      RETURN .F.
   ENDIF
   cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
               "id_regimen='"+::oED_Regimen:Value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF cValor==NIL
      AvisoGrande("Regimen fiscal del receptor es un valor invalido", "Oregano Software")
      ::oED_Regimen:SetFocus(.T.)
      RETURN .F.
   ENDIF
   cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
               "id_usocfdi='"+::oED_UsoCFDI:Value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF cValor==NIL
      AvisoGrande("Uso del CFDI es un valor invalido", "Oregano Software")
      ::oED_UsoCFDI:SetFocus(.T.)
      Wait_Off()
      RETURN .F.
   ENDIF

   Wait_On("Actualizando servidor de datos..","Oregano-SoftAdmin")

   IF oSender:cargo == "EditRecord" .OR. ::lEditarFactura
      IF ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:fecha_factura:= ::oED_FechaFactura:Value
         ::oSQLHistorico:hora_factura:= Time()
         ::oSQLHistorico:id_cliente := ::oNE_ClaveCliente:Value
         ::oSQLHistorico:rfc_cliente:= ::oED_RFC:Value
         ::oSQLHistorico:nom_cliente:= ::oNE_RazonSocial:Value
         ::oSQLHistorico:estatus    := "P"
         ::oSQLHistorico:send_email := "N"
         ::oSQLHistorico:vigente    := "S"
         ::oSQLHistorico:tipo_factura:= "Clientes"
         ::oSQLHistorico:tipo_cfdi  := "Normal"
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
         // ::oSQLHistorico:periocidad      := ""
         // ::oSQLHistorico:numero_mes      := StrZero( Month( Date() ), 2 )
         // ::oSQLHistorico:numero_anio     := Str( Year(Date()),4 )
         ::oSQLHistorico:fecha_pago      := Date()
         ::oSQLHistorico:dias_credito    := 0
         ::oSQLHistorico:id_vendedor     := ""
         ::oSQLHistorico:iva_porciento   := ::oED_IVA:Value
         IF ! CandadoUUID( ::oSQLHistorico )   // no grabar sobre un CFDI timbrado (NC B00048125, 24-dic-2026)
            RETURN .F.
         ENDIF
         ::oSQLHistorico:Update()
      ENDIF
   ENDIF
   ::CalculaTotal(.T.)

   IF oSender:cargo == "AddRecord"
      cSQLQuery:= "UPDATE facturas_historico SET "+;
                  "total_venta='"+ AllTrim(Str(::oSQLMesas:subtotal))+"',"+;
                  "fecha_venta='"+ DTOS(::oSQLMesas:fecha_venta)+"',"+;
                  "habitacion='"+ AllTrim(Str(::oSQLMesas:id_unique))+"',"+;
                  "clave_caja='"+ AllTrim(::oSQLMesas:id_terminal)+"' "+;
                  "WHERE "+;
                  "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                  "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                  "id_empresa='"+::oSQLHistorico:id_empresa+"'"
     AppData:oMySQLMain:Execute( cSQLQuery )
     ::oSQLMesas:Edit()
     ::oSQLMesas:folio_factura:= ::oSQLHistorico:folio_factura
     IF ::oSQLMesas:imp_facturado < ::oSQLMesas:total
        ::oSQLMesas:imp_facturado:= ::oSQLMesas:imp_facturado + ::oED_TotalVentaOG:Value
     ELSE
        ::oSQLMesas:imp_facturado:= ::oED_TotalVentaOG:Value
     ENDIF
     ::oSQLMesas:UpDate()
     ::oSQLMesas:Refresh()
     IF ::oMemDSPagos!=NIL
        IF ValType(::oMemDSPagos)=="O"
           ::oMemDSPagos:GoTop()
           DO WHILE !::oMemDSPagos:EoF()
              IF ::oMemDSPagos:nombre_mesero="*FACTURAR*"
                 cSQLQuery:= "SELECT * FROM ventas_formas_pago WHERE "+;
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
                    IF ::oMemDSPagos:imp_facturado>0
                       oSQLPagos:Edit()
                       oSQLPagos:imp_facturado:= ::oMemDSPagos:imp_facturado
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
         /*
         cSQLQuery:= "UPDATE facturas_historico SET "+;
                     "total_venta='" + AllTrim(Str(::oSQLMesas:subtotal))+"',"+;
                     "fecha_venta='" + DTOS(::oSQLMesas:fecha_venta)+"',"+;
                     "habitacion='"  + AllTrim(Str(::oSQLMesas:id_unique))+"',"+;
                     "clave_caja='"  + AllTrim(::oSQLMesas:id_terminal)+"' "+;
                     "WHERE "        +;
                     "folio_factura='" + ::oSQLHistorico:folio_factura+"' AND "+;
                     "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                     "id_empresa='"    +::oSQLHistorico:id_empresa+"'"
         AppData:oMySQLMain:Execute( cSQLQuery )
         ::oSQLMesas:Edit()
         ::oSQLMesas:folio_factura:= ::oSQLHistorico:folio_factura
         IF ::oSQLMesas:imp_facturado < ::oSQLMesas:total
            ::oSQLMesas:imp_facturado:= ::oSQLMesas:imp_facturado + ::oED_TotalVentaOG:Value
         ELSE
            ::oSQLMesas:imp_facturado:= ::oED_TotalVentaOG:Value
         ENDIF
         ::oSQLMesas:UpDate()
         ::oSQLMesas:Refresh()
         IF ::oMemDSPagos!=NIL
            IF ValType(::oMemDSPagos)=="O"
               ::oMemDSPagos:GoTop()
               DO WHILE !::oMemDSPagos:EoF()
                  IF ::oMemDSPagos:nombre_mesero="*FACTURAR*"
                     cSQLQuery:= "SELECT * FROM ventas_formas_pago WHERE "+;
                                 "id_empresa='"+::oSQLMesas:id_empresa+"' AND "+;
                                 "fecha_venta='"+DToS(::oSQLMesas:fecha_venta)+"' AND "+;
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
                        IF ::oMemDSPagos:imp_facturado>0
                           oSQLPagos:Edit()
                           oSQLPagos:imp_facturado:= ::oMemDSPagos:imp_facturado
                           oSQLPagos:UpDate()
                        ENDIF
                     ENDIF
                  ENDIF
                  ::oMemDSPagos:Skip()
               ENDDO
            ENDIF
         ENDIF
         */
      ENDIF  /////
   ENDIF
   ::oSQLHistorico:Refresh()
   ::oSQLDetalleMain:Refresh()
   IF ValType(::oSQLMesas)="O"
      ::oSQLMesas:Close()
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
   ::Enable()
   ::SetFocus(.T.)
   ::oBrwFacturasMod:SetFocus(.T.)
   IF oSender:cargo == "AddRecord"
      ::oBrwFacturasMod:GoBottom()
   ENDIF
   ::oTimerCount:Enable()   // termino la captura: el panel vuelve a actualizarse

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormFacturaSOS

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
METHOD BtnBorrarDetalleClick( oSender ) CLASS TFormFacturaSOS
   LOCAL cSQLQuery

   IF PreguntaGrande( "DESEA ELIMINAR LOS CONCEPTOS DE LA FACTURA?", "CANCELACION" )

      cSQLQuery:= "DELETE FROM facturas_detalle WHERE " + ;
                  "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                  "folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                  "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
      AppData:oMySQLMain:Execute(cSQLQuery)

      cSQLQuery:= "UPDATE facturas_historico SET "+;
                  "sumatoria='0',iva='0',descuentos='0',total='0' "+;
                  "WHERE "+;
                  "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                  "folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                  "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
      AppData:oMySQLMain:Execute(cSQLQuery)

      ::oSQLHistorico:Refresh()

      WITH OBJECT ::oSQLDetalle
            :oDataSource:= AppData:oMySQLMain
            :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                       "FROM facturas_detalle AS detalle " + ;
                       "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                       "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                       "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                       "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' ORDER BY folio_factura"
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
METHOD BntOtroFolioSIAClick( oSender ) CLASS TFormFacturaSOS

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
METHOD Timbrar_VirtualXML( oSender ) CLASS TFormFacturaSOS
   LOCAL lTimbrado,oSQLRecno,cSQLQuery,lVs40,cField_XML,lExistePath,nPos,cFileTmp,Handle
   LOCAL lCodigoPostal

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
      IF !ConfirmarTimbradoCFDI( ::oSQLHistorico )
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
       // Regla unica de PAC (TimbrarConPAC, TOreganoXML.prg): sw-sapiens -> SW; otro -> VirtualXML.
       lTimbrado:= TimbrarConPAC( Self, {|| VXML_CFDI( Self ) } )
       Wait_Off()
       IF lTimbrado
          ::oSQLHistorico:RefreshCurrent()
          ::Generar_PDF()
       ENDIF
       oSQLRecno:= NIL
       ::oTimerCount:Enable()
   ELSE
       AvisoGrande("FACTURA TIMBRADA..","OreganoSoft")
   ENDIF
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
METHOD PDF_VirtualXML( oSender ) CLASS TFormFacturaSOS
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError,cSQLQuery,nConFolio

   cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"
   cFileXML:= cDirXML + "\" +;
              AllTrim( ::oSQLEmpresas:NIF ) + ;
              AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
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
METHOD BrwFacturasModDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect ) CLASS TFormFacturaSOS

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
METHOD BrwFacturasModContextMenu( oSender, nX, nY, oCol, nIndex ) CLASS TFormFacturaSOS

   oSender:Showpopupmenu( ::oPM_BrowseMain, nX, nY )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasModChange( oSender, lRowChanged ) CLASS TFormFacturaSOS

   // En captura el timer queda apagado; ver TimerCountTimer.
   IF ::oFolderPage2:lEnabled
      RETURN Nil
   ENDIF

   IF ::oBrwFacturasMod:oDataSet:RecCount() == 1 .OR. lRowChanged
      ::oTimerCount:Enable()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormDestroy( oSender ) CLASS TFormFacturaSOS

   ::oFontBrw:End()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CondicionPagoBtnClick( oSender, Value ) CLASS TFormFacturaSOS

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

/*-----------------------------------------------------------------------------------------------*/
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
METHOD BrwFacturasModDblClick( oSender, nKeyFlags, oCol, nIndex ) CLASS TFormFacturaSOS

   ::Editar_Factura()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFechaHoraClick( oSender ) CLASS TFormFacturaSOS

   ::EditarFechaHora()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDisenioClick( oSender ) CLASS TFormFacturaSOS
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,cFormaPago
  LOCAL cTotalLetras,cCadenaQR,cMes_Anio,cXML,nPos1,nPos2,cNoCertificado,cFileBMP
  LOCAL cLugarExpedicion,cDomiCliente,oSQLClientes,cNombreSuc,cRazonSuc,cFechaTimbrado
  LOCAL cFechaEmision,cDirPDF,cFilePDF,cDirXML,cFileQR,cFileXML,cRegimenReceptor,cTipoComprobante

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
                                                     //
  IF ::oSQLHistorico:isr_retenido > 0
     oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-refaccionarias-isr.fr3" )
  ELSE
     oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-refaccionarias.fr3" )
  ENDIF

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

  oFR:AddVariable( "CARTA", "cTipoComprobante",("'"+cTipoComprobante+"'") )
  oFR:AddVariable( "CARTA", "cNombreSuc",      ("'"+cNombreSuc+"'") )
  oFR:AddVariable( "CARTA", "cRazonSuc",       ("'"+cRazonSuc+"'") )
  oFR:AddVariable( "CARTA", "cRegimenFiscal",  ("'"+cRegimenFiscal+"'") )
  oFR:AddVariable( "CARTA", "cRegimenReceptor",("'"+cRegimenReceptor+"'") )
  oFR:AddVariable( "CARTA", "cUsoCfdi",        ("'"+cUsoCFDI+"'") )
  oFR:AddVariable( "CARTA", "cFechaTimbrado",  ("'"+cFechaTimbrado+"'") )
  oFR:AddVariable( "CARTA", "cMetodoDePago",   ("'"+cMetodoPago+"'") )
  oFR:AddVariable( "CARTA", "cFormaDePago",    ("'"+cFormaPago+"'") )
  oFR:AddVariable( "CARTA", "cTotal",          ("'"+cTotalLetras+"'") )
  oFR:AddVariable( "CARTA", "hImgLogo",        ("'"+hImgLogo+"'") )
  oFR:AddVariable( "CARTA", "hQRCode",         ("'"+cFileQR+"'") )
  oFR:AddVariable( "CARTA", "cNoCertificado",  ("'"+cNoCertificado+"'") )
  oFR:AddVariable( "CARTA", "cLugarExpedicion",("'"+cLugarExpedicion+"'") )
  oFR:AddVariable( "CARTA", "cFechaDeEmision", ("'"+cFechaEmision+"'") )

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

  // oFR:PreviewOptions:SetButtons(FR_PB_PRINT + FR_PB_EXPORT + FR_PB_ZOOM + FR_PB_FIND + FR_PB_OUTLINE + FR_PB_PAGESETUP + FR_PB_TOOLS + FR_PB_EDIT +FR_PB_NAVIGATOR + 2048)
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
  cTipoComprobante:= ""

  oFR:AddVariable( "CARTA", "cTipoComprobante",("'"+cTipoComprobante+"'") )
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
METHOD BtnRizeTotalesClick( oSender ) CLASS TFormFacturaSOS

   WITH OBJECT TFormSubTotales():New()
      :oNE_Sumatoria:Value    := ::oNE_Sumatoria:Value
      :oNE_PorCienDescto:Value:= ::oNE_PorCienDescto:Value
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
METHOD ActualizarFacturaDePago( oSender ) CLASS TFormFacturaSOS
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
     cSQLQuery:= "SELECT folio_factura,"+;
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
METHOD BtnUpDatePagosClick( oSender ) CLASS TFormFacturaSOS

   IF MsgBoxOG("Actualizar Pagos","Este preceso revisara y actualizará los datos erroneos de pagos","","YESNO")
      Wait_On("Actualizando Complementos de Pago","Complementos de Pago")
      ::ActualizarFacturaDePago()
      Wait_Off()
      ::Enable()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUpDatePagosDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormFacturaSOS
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column1GetData( oSender, Value, nImage ) CLASS TFormFacturaSOS
   IF ValType(Value)=="C"
      DO CASE
      CASE Value == "P"; nImage := 1; Value := ""
      CASE Value == "T"; nImage := 2; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      ENDCASE
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column2GetData( oSender, Value, nImage ) CLASS TFormFacturaSOS

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column3GetData( oSender, Value, nImage ) CLASS TFormFacturaSOS

   DO CASE
   CASE Value == "S"; nImage := 6; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column13GetData( oSender, Value, nImage ) CLASS TFormFacturaSOS
   DO CASE
   CASE Value == "I"; Value := "Ingreso"
   CASE Value == "E"; Value := "Egreso"
   CASE Value == "T"; Value := "Traslado"
   CASE Value == "N"; Value := "Nómina"
   CASE Value == "P"; Value := "Pago"
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturaSOS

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

RETURN NIL

//------------------------------------------------------------------------------
METHOD DBBrowse2Column13DrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormFacturaSOS

  IF !lHighLite
     IF ::oSQLFiltro:estatus == "X"
        nClrPane:= 0xB9CBD2
        nClrText:= clRed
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
METHOD TF_BrowsesChange( oSender, nIndex, nFromTab ) CLASS TFormFacturaSOS
  IF nIndex==1
     IF !::oBevel1:lEnabled
        ::oBevel1:lEnabled:= .T.
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnMayMinClick( oSender ) CLASS TFormFacturaSOS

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
METHOD NE_RazonSocialExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
   LOCAL nPos

   nPos:= 0
   IF oNextCtl==::oBtnMayMin
      RETURN .T.
   ENDIF
   IF ::oED_RFC:Value=="XAXX010101000"
      nPos:= At( "PÚBLICO",Upper(oSender:value) )
      IF nPos==0
         At( "PUBLICO",Upper(oSender:value) )
      ENDIF
      IF nPos > 0
         AvisoGrande("Para usar el RFC GENERICO, "+CRLF+;
                 'el nombre del cliente debe ser diferente a "PUBLICO EN GENERAL"' )
         RETURN .F.
      ENDIF
   ENDIF
   ::oED_MetodoDePago:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnXML2SQLClick( oSender ) CLASS TFormFacturaSOS
  LOCAL xVarAuxiliar,aFormaPago,aMetodoPago,nn,nLenPagos,aRegimen,aUsoCFD,aRelacion,cFileXML
  LOCAL nLenRelacion,cSQLQuery,aPeriocidad,aMeses,cEstado,cMunicipio,oSQLcp,HH,hXML,hCFD,cDirXML,cMes_Anio

  IF !PreguntaGrandeNo("ESTE PROCESO ACTUALIZARA EL REGISTRO ACTUAL DE LA FACTURA CON LOS DATOS DEL XML..")
     RETURN .F.
  ENDIF

  cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )
  cDirXML := SetGetDirXML( cMes_Anio )

  cFileXML:= cDirXML + "\" +;
             AllTrim( ::oSQLEmpresas:NIF ) + ;
             AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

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
METHOD BtnImportarVentaClick( oSender ) CLASS TFormFacturaSOS
   LOCAL lExisteVenta, xValorRet,cSQLQuery

   IF Empty(::oED_TotalVentaOG:Value) .OR. (::oED_TotalVentaOG:Value==0)
      xValorRet:= ::oED_FolioVenta:OnExit(::oED_FolioVenta,oSender )
      IF ValType( xValorRet)="L"
         IF !xValorRet
            ::oED_TotalVentaOG:SetFocus(.T.)
            RETURN .F.
         ENDIF
      ENDIF
   ENDIF
   IF ::oCbxCajas:nIndex==0
      ::oCbxCajas:SetFocus(.T.)
   ENDIF
   lExisteVenta := .F.
   xValorRet:= .F.
   IF ::lEditarFactura
      cSQLQuery:= "DELETE FROM facturas_detalle WHERE " + ;
                  "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                  "folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                  "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
      AppData:oMySQLMain:Execute(cSQLQuery)
   ENDIF
   ::oNE_FolioFactura:Cargo:= ""
   ::ImportarDetalleClinica()
   ::oBrwDetalle:SetFocus()
   oSender:lEnabled:= .F.
   ::oBrwFacturasMod:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ImportarDetalleClinica( oSender ) CLASS TFormFacturaSOS
   LOCAL nFolioFactura,cSQLQuery,aItem,nIVA,oSQLEmpresas,nImporte,oSQLDetVentas,oSQLItemSat
   LOCAL nSubTotal,aLastFolios,nFolio,nLen,aFolios,nLastFolio,nPrecioIVA,aSat
   LOCAL cImporte,cEntero,cDecimal,cSubTotal,cSubTotalIVA,nRecFactura

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
   cSQLQuery := "SELECT * FROM det_ventas WHERE " + ;
                "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
                "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
   oSQLDetVentas:= AppData:oDSOreGTouch:Query( cSQLQuery )
   oSQLDetVentas:nCursorLocation:= adUseClient
   oSQLDetVentas:nCursorType:= adOpenDynamic
   oSQLDetVentas:nLockType:= adLockOptimistic
   oSQLDetVentas:Open()
   IF oSQLDetVentas:RecCount()==0
      Wait_Off()
      AvisoGrande( "NO EXISTEN PRODUCTOS EN LA NOTA VENTA.., POR FAVOR VERIFIQUE EL FOLIO", "OreganoGoourmet" )
      RETURN .F.
   ENDIF
   aSat:= {}
   oSQLDetVentas:GoTop()
   DO WHILE !oSQLDetVentas:EOF()
       cSQLQuery := "SELECT * FROM cat_estudios WHERE "+;
                    "id_estudio='"+oSQLDetVentas:id_estudio+"'"
       oSQLItemSat:= AppData:oDSOreGTouch:Query( cSQLQuery )
       oSQLItemSat:nCursorLocation:= adUseClient
       oSQLItemSat:nCursorType:= adOpenDynamic
       oSQLItemSat:nLockType:= adLockOptimistic
       oSQLItemSat:Open()
       IF oSQLItemSat:RecCount()>0
          IF oSQLItemSat:unidad_sat=NIL .OR. Empty(oSQLItemSat:unidad_sat)
             AAdd( aSat, {oSQLDetVentas:id_estudio,oSQLDetVentas:nombre_estudio, "Sin unidad SAT"} )
          ENDIF
          IF oSQLItemSat:clave_sat=NIL .OR. Empty(oSQLItemSat:clave_sat)
             AAdd( aSat, {oSQLDetVentas:id_estudio,oSQLDetVentas:nombre_estudio, "Sin Clave SAT"} )
          ENDIF
       ENDIF
       oSQLDetVentas:Skip()
   ENDDO
   IF Len( aSat ) > 0
      oSQLDetVentas:End()
      oSQLItemSat:End()
      MsgArray( aSat,,,"ESTUDIOS SIN DATOS DEL SAT" )
      RETURN .F.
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
   oSQLEmpresas:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLEmpresas:nCursorLocation:= adUseClient
   oSQLEmpresas:nCursorType:= adOpenDynamic
   oSQLEmpresas:nLockType:= adLockOptimistic
   oSQLEmpresas:Open()

   IF ::oSQLHistorico:lOnAppend()
      oSQLEmpresas:refresh()
      nFolioFactura := oSQLEmpresas:FOL_FACTURAS + 1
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
      oSQLEmpresas:Edit()
      oSQLEmpresas:FOL_FACTURAS := nFolioFactura
      oSQLEmpresas:Update()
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
      ::oSQLHistorico:id_empresa:= AppData:cIDCompany
      ::oSQLHistorico:fecha_factura:= ::oED_FechaFactura:Value
      ::oSQLHistorico:hora_factura:= Time()
      ::oSQLHistorico:id_cliente := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:rfc_cliente:= ::oED_RFC:Value
      ::oSQLHistorico:nom_cliente:= ::oNE_RazonSocial:Value
      ::oSQLHistorico:estatus    := "P"
      ::oSQLHistorico:send_email := "N"
      ::oSQLHistorico:vigente    := "S"
      ::oSQLHistorico:tipo_factura:= "Clientes"
      ::oSQLHistorico:tipo_cfdi  := "Normal"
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
      ::oSQLHistorico:periocidad      := ""
      ::oSQLHistorico:numero_mes      := StrZero( Month( Date() ), 2 )
      ::oSQLHistorico:numero_anio     := Str( Year(Date()),4 )
      ::oSQLHistorico:fecha_pago   := Date()
      ::oSQLHistorico:dias_credito := 0
      ::oSQLHistorico:id_vendedor  := ""
      ::oSQLHistorico:iva_porciento:= ::oED_IVA:Value
      IF ! CandadoUUID( ::oSQLHistorico )   // no grabar sobre un CFDI timbrado (NC B00048125, 24-dic-2026)
         RETURN .F.
      ENDIF
      ::oSQLHistorico:Update()
      nRecFactura:=  ::oSQLHistorico:Recno()
      ::oSQLHistorico:Refresh()
   ENDIF
   ::oSQLDetalle:Close()
   WITH OBJECT ::oSQLDetalle
        :oDataSource := AppData:oMySQLMain
        :cSelect := "SELECT * FROM facturas_detalle WHERE '0'"
        :lOpen := .T.
   END WITH
   IF oSQLEmpresas:iva > 0
      nIVA:=  1 + ( oSQLEmpresas:IVA / 100 )
   ELSE
      nIVA:=  1.16
   ENDIF
   nImporte:= ::oED_TotalVentaOG:value / nIVA
   nPrecioIVA:= nImporte
   nIVA:= ::oED_TotalVentaOG:Value-nPrecioIVA
   ::oSQLHistorico:GoTo(nRecFactura)
   oSQLDetVentas:GoTop()
   ::oSQLItems:Close()
   DO WHILE !oSQLDetVentas:EOF()
      WITH OBJECT ::oSQLItems
          :oDataSource:= AppData:oDSOreGTouch
          :cSelect:= "SELECT * FROM cat_estudios WHERE "+;
                     "id_estudio='"+oSQLDetVentas:id_estudio+"'"
          :lOpen:= .T.
      END WITH

      ::GrabarDetalleClinica(oSQLDetVentas)
      /*
      IF oSQLDetVentas:importe_iva > 0
         cImporte:= AllTrim(Str(oSQLDetVentas:SUBTOTAL_PRECIOSINIVA))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
      ELSE
         cImporte:= AllTrim(Str(oSQLDetVentas:SUBTOTAL))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
      ENDIF
      ::oNE_Sumatoria:Value+= Val(cSubTotalIVA)

      cImporte:= AllTrim(Str(oSQLDetVentas:DESCUENTOS))
      cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
      cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
      cSubTotalIVA:= cEntero+"."+cDecimal
      ::oNE_ImporteDescuento:Value+= Val(cSubTotalIVA)

      cImporte:= AllTrim(Str((oSQLDetVentas:SUBTOTAL-oSQLDetVentas:DESCUENTOS)))
      cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
      cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
      cSubTotalIVA:= cEntero+"."+cDecimal
      ::oNE_SubDescuento:Value+= Val(cSubTotalIVA)

      cImporte:= AllTrim(Str(oSQLDetVentas:IMPORTE_IVA))
      cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
      cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
      cSubTotalIVA:= cEntero+"."+cDecimal
      ::oNE_ImporteIVA:Value+= Val(cSubTotalIVA)

      ::oNE_SubIVA:Value:= 0

      cImporte:= AllTrim(Str(oSQLDetVentas:TOTAL))
      cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
      cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
      cSubTotalIVA:= cEntero+"."+cDecimal
      ::oNE_TotalGeneral:Value+= Val(cSubTotalIVA)
      */
      ::oSQLItems:Close()
      oSQLDetVentas:Skip()
   ENDDO
   /*
   ::oSQLDetalle:Close()
   WITH OBJECT ::oSQLDetalle
        :oDataSource := AppData:oMySQLMain
        :cSelect := "SELECT * FROM facturas_detalle WHERE " + ;
                    "id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                    "folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                    "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' ORDER BY id_empresa,folio_factura"
        :lOpen := .T.
   END WITH
   */
   ::oSQLDetalle:GoTop()
   ::CalculaTotal( .T. )

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalleClinica(oSQLDetalle) CLASS TFormFacturaSOS
//------------------------------------------------------------------------------
   LOCAL cSQLQuery,nIVA,nImporte,nFolioFactura,lHayProducto,aReglones
   LOCAL nPrecioIVA,cFolioFactura,nLastFolio,aLastFolios,aFolios,nLen,aUnidades,oSQLItemSAT

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa   := AppData:cIDCompany
   ::oSQLDetalle:folio_factura:= ::oNE_FolioFactura:Cargo
   ::oSQLDetalle:fecha_factura:= ::oED_FechaFactura:Value

   ::oSQLDetalle:id_item:= oSQLDetalle:id_estudio
   ::oSQLDetalle:nom_item:= oSQLDetalle:nombre_estudio
   ::oSQLDetalle:unidad_sat:= ::oSQLItems:unidad_sat
   ::oSQLDetalle:clave_sat:= ::oSQLItems:clave_sat
   ::oSQLDetalle:tipo_iva:= "IVA Incluido"
   ::oSQLDetalle:unidad:= "SERVICIO"
   ::oSQLDetalle:cantidad:= oSQLDetalle:cantidad
   ::oSQLDetalle:precio:= oSQLDetalle:precio_publico
   ::oSQLDetalle:subtotal:= oSQLDetalle:subtotal
   ::oSQLDetalle:total:= oSQLDetalle:total
   IF oSQLDetalle:descuentos > 0
      ::oSQLDetalle:precio_descto:= oSQLDetalle:precio_condescto
      ::oSQLDetalle:descto1:= oSQLDetalle:descto1
      ::oSQLDetalle:descuento:= oSQLDetalle:descuentos
      ::oSQLDetalle:subtotal_descuentos:= oSQLDetalle:subtotal_preciocondescto
   ELSE
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal_descuentos:= 0
   ENDIF
   ::oSQLDetalle:precio_iva:= oSQLDetalle:precio_siniva
   ::oSQLDetalle:subtotal_coniva:= oSQLDetalle:subtotal_preciosiniva
   IF oSQLDetalle:importe_iva>0
      ::oSQLDetalle:iva_porciento:= 16
   ENDIF
   ::oSQLDetalle:iva_importe:= oSQLDetalle:importe_iva
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_FolioVentaExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
   LOCAL lReturn,nCuenta,cSQLQuery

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
      ( oNextCtl == ::oED_Regimen ) .OR. ;
      ( oNextCtl == ::oED_RFC )
      RETURN NIL
   ELSEIF ( oNextCtl == ::oGB_Aceptar )
      IF !::lAddChg .AND. ::lEditarFactura
         RETURN .T.
      ENDIF
   ENDIF
   IF !Empty( oSender:value )
      IF ValType(::oNE_FolioFactura:Value)='N'
        cSQLQuery:= "DELETE FROM facturas_detalle WHERE " + ;
                    "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                    "folio_factura='" + AllTrim(str(::oNE_FolioFactura:Value)) + "' AND " + ;
                    "fecha_factura='" + DToS( ::oED_FechaFactura:Value ) + "'"
      ELSE
        cSQLQuery:= "DELETE FROM facturas_detalle WHERE " + ;
                    "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                    "folio_factura='" + AllTrim(::oNE_FolioFactura:Value) + "' AND " + ;
                    "fecha_factura='" + DToS( ::oED_FechaFactura:Value ) + "'"
      ENDIF
      AppData:oMySQLMain:Execute(cSQLQuery)
      ::oSQLDetalle:Refresh()
      lReturn := ::ImportarTotalClinica()
      ::oED_TotalVentaOG:lEnabled:= .F.
      ::lExisteVenta := lReturn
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

RETURN Nil

//------------------------------------------------------------------------------
METHOD ImportarTotalClinica( oSender ) CLASS TFormFacturaSOS
   LOCAL cSQLQuery,oSQLClaves,lRefacturar,cPassword,cKeyWord,nReglon
   LOCAL oSQLPagos,lPedirFormaPago,nFacturar,nSaldoIndex,nTotFacturado,nTotVenta
   LOCAL lFacturaSaldo,oSQLEmitidas,nLenFields,nPosField,nField,cNameField
   LOCAL lAutorizar

   /*
   cSQLQuery:= "SELECT * FROM mov_ventas WHERE " + ;
                "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
                "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "' AND "+ ;
                "(sta_cobrada LIKE '%EFEC%' OR "+;
                "sta_cobrada LIKE '%TARJ%' OR "+;
                "sta_cobrada LIKE '%CRED%' OR "+;
                "sta_cobrada LIKE '%CHEQ%' OR "+;
                "sta_cobrada LIKE '%PASE%')"
   */
   WITH OBJECT ::oSQLMesas
      :oDataSource:= AppData:oDSOreGTouch
      :cSelect:= "SELECT * FROM mov_ventas WHERE " + ;
                 "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
                 "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "' AND "+ ;
                 "sta_venta='COBRADO'"
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.
      ENDIF
   END WITH
   IF ::oSQLMesas:RecCount() > 0
      IF ::oSQLMesas:STA_VENTA!= "COBRADO"
         AvisoGrande("LA VENTA NO HA SIDO COBRADA, ES NECESARIO PRIMERO IMPRIMIR Y CERRAR LA VENTA","CFDI 4.0")
         RETURN .F.
      ENDIF
      nTotFacturado:= ::oSQLMesas:IMP_FACTURADO
      nTotVenta:= ::oSQLMesas:TOTAL
      IF ::oSQLMesas:IMP_FACTURADO == ::oSQLMesas:TOTAL
         IF PreguntaGrande( "El Recibo de Laboratorios ya se encuentra facturado"+CRLF+;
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
                  cSQLQuery:= "SELECT * FROM cat_usuarios"
                  oSQLClaves:= AppData:oDSOreGTouch:Query( cSQLQuery )
                  oSQLClaves:Open()
                  oSQLClaves:GoTop()
                  DO WHILE !oSQLClaves:EoF()
                     IF oSQLClaves:nip_password!=NIL
                        cPassword:= Decryptar256( oSQLClaves:nip_password, 22, ConexionClave( 5 ) ) //AllTrim(oSQLClaves:nip)
                        IF AllTrim(cKeyWord)==Alltrim(cPassword)
                           IF oSQLClaves:tipo_usuario=="Gerente" .OR. ;
                              oSQLClaves:tipo_usuario=="Supervisor"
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
            ::oED_TotalVentaOG:Value:= nTotVenta
            RETURN .T.
         ELSE
            RETURN .F.
         ENDIF
      ELSE
         IF nTotFacturado>0
            cSQLQuery:= "SELECT * FROM ventas_formas_pago WHERE "+;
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
      ::oED_TotalVentaOG:Value:= ::oSQLMesas:TOTAL - ::oSQLMesas:IMP_FACTURADO
      ::oED_TotalVentaOG:Refresh()
      ::oED_FolioVenta:Cargo:= ::oSQLMesas:TOTAL - ::oSQLMesas:IMP_FACTURADO
      lPedirFormaPago:= .F.
      cSQLQuery:= "SELECT * FROM ventas_formas_pago WHERE "+;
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
                         ::oMemDSPagos:imp_efectivo, ;
                         ::oMemDSPagos:imp_tarjetas, ;
                         ::oMemDSPagos:imp_cheques, ;
                         ::oMemDSPagos:imp_transfer, ;
                         0, ;
                         "N", ;
                         IF( !Empty(::oMemDSPagos:tipo_tarjeta),;
                         ::oMemDSPagos:tipo_tarjeta, ;
                         ::oMemDSPagos:forma_pago), ;
                         ::oMemDSPagos:numero_cuenta, ;
                         ::oMemDSPagos:imp_facturado, ;
                         ::oMemDSPagos:id_pago } )
                 ::oMemDSPagos:Skip()
              ENDDO
              :ShowModal()
              IF :nModalResult==mrOK
                 FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
                     IF :oBrwPagosTiques:aArrayData[nReglon,8]=="S"
                        IF :oBrwPagosTiques:aArrayData[nReglon,3]>0 // EFECTIVO
                           ::oED_FormaDePago:value:= "01"
                        ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0 // TARJETAS
                           IF :oBrwPagosTiques:aArrayData[nReglon,9]=="Debito"
                              ::oED_FormaDePago:value:= "28"
                           ELSEIF :oBrwPagosTiques:aArrayData[nReglon,9]=="Credito"
                              ::oED_FormaDePago:value:= "04"
                           ENDIF
                        ELSEIF :oBrwPagosTiques:aArrayData[nReglon,5]>0 // CHEQUES
                           ::oED_FormaDePago:value:= "02"
                        ELSEIF :oBrwPagosTiques:aArrayData[nReglon,6]>0 // TRANSFERENCIAS
                           ::oED_FormaDePago:value:= "03"
                        ENDIF
                        ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,7]
                        ::oMemDSPagos:GoTop()
                        DO WHILE !::oMemDSPagos:EoF()
                           IF :oBrwPagosTiques:aArrayData[nReglon,12]==::oMemDSPagos:id_pago
                              ::oMemDSPagos:Edit()
                              ::oMemDSPagos:imp_facturado:= :oBrwPagosTiques:aArrayData[nReglon,7]
                              ::oMemDSPagos:nombre_mesero:= "*FACTURAR*"
                              ::oMemDSPagos:UpDate()
                              IF ::oMemDSPagos:numero_cuenta!=NIL .AND. !Empty(::oMemDSPagos:numero_cuenta)
                                 ::oED_CuentaDePago:Value:= ::oMemDSPagos:numero_cuenta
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
         IF ::oSQLMesas:tipo_tarjeta=="Débito"
            ::oED_FormaDePago:value:= "28"
         ELSEIF ::oSQLMesas:tipo_tarjeta=="Crédito"
            ::oED_FormaDePago:value:= "04"
         ELSEIF ::oSQLMesas:imp_cheque > 0
            ::oED_FormaDePago:value:= "02"
         ELSEIF ::oSQLMesas:imp_transferencia > 0
            ::oED_FormaDePago:value:= "03"
         ELSE
            ::oED_FormaDePago:value:= "01"
         ENDIF
         // ::oED_FormaDePago:OnExit()
      ENDIF  // AQUI PEDIR FORMA DE PAGO
      //MsgStop( ::oED_FormaDePago:Value )
      ::oBtnImportarVenta:lEnabled:= .T.
   ELSE
      AvisoGrande( "EL FOLIO DE VENTA..<NO EXISTE>.."+CRLF+;
               "SI ESTA SEGURO DE TECLEAR BIEN EL FOLIO.. ENTONCES.."+CRLF+;
               "LA VENTA SE ENCUENTRA **CANCELADA**"+CRLF+;
               ::oSQLMesas:cSelect, "Oregano-Software")
      RETURN .F.
   ENDIF

RETURN .T.


//------------------------------------------------------------------------------
METHOD RM_VentasChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaSOS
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
  END CASE
  aTotales:= {0,0,0,0}
  IF oSender:nIndex!=5
     ::oBrwNotasDeVenta:Refresh(.T.)
     FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
         DO CASE
            CASE nIndex==1
                 IF ::oCbxIVA:nIndex==1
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
                 IF ::oCbxIVA:nIndex==1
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
                 IF ::oCbxIVA:nIndex==1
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
                 IF ::oCbxIVA:nIndex==1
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
  Wait_Off()
  // ::oED_DescripcionGlobal:Value:= SubStr(::oED_DescripcionGlobal:Value,1,Len(::oED_DescripcionGlobal:Value)-1)

RETURN Nil

//------------------------------------------------------------------------------
METHOD FolderGlobalChange( oSender, nIndex, nFromTab ) CLASS TFormFacturaSOS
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
            CASE nIndex==6
                 IF ::oCbxIVA:nIndex==1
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
METHOD ED_IVAExit( oSender, oNextCtl ) CLASS TFormFacturaSOS
  ::oED_FolioVenta:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
