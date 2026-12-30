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

CLASS TFormFacturaRozep FROM TForm

   COMPONENT oSQLClientes
   COMPONENT oSQLDetalleMain
   COMPONENT oSQLEmpresas
   COMPONENT oSQLDetalle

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

   COMPONENT oFolderPage2
   COMPONENT oBV_Head
   COMPONENT oArrayBrowse1Column1
   COMPONENT oBrwDetalleColumn3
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
   COMPONENT oTimerHoraFactura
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
   COMPONENT oPM_BrowseMain
   COMPONENT oDbfDSItems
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
   COMPONENT oNE_SubTGlobalSIA
   COMPONENT oNE_DesctoGlobalSIA
   COMPONENT oNE_IvaGlobalSIA
   COMPONENT oNE_TotalGlobalSIA
   COMPONENT oLabel350
   COMPONENT oNE_ImporteSAT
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
   COMPONENT oBevel51
   COMPONENT oBV_ItemPagos
   COMPONENT oBevel71
   COMPONENT oLabel354
   COMPONENT oBtnAddDR
   COMPONENT oBtnDelDR
   COMPONENT oBV_OkCancel
   COMPONENT oBtnUndoPagos
   COMPONENT oSQLPagos
   COMPONENT oBevel73
   COMPONENT oLabel93
   COMPONENT oLabel94
   COMPONENT oLabel147
   COMPONENT oLabel96
   COMPONENT oLabel98
   COMPONENT oLabel97
   COMPONENT oLabel148
   COMPONENT oLabel149
   COMPONENT oLabel103
   COMPONENT oBrwDetalleMain
   COMPONENT oBevel87
   COMPONENT oBevel88
   COMPONENT oNE_SubTotalSIA
   COMPONENT oNE_DescuentoSIA
   COMPONENT oNE_IVAsia
   COMPONENT oNE_TotalSIA
   COMPONENT oLabel141
   COMPONENT oED_FechaUnoFiltro
   COMPONENT oLabel314
   COMPONENT oED_FechaDosFiltro
   COMPONENT oLabel362
   COMPONENT oLB_IVA
   COMPONENT oLabel100
   COMPONENT oBV_Clientes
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
   COMPONENT oPM_vsCFDI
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
   COMPONENT oLabel101
   COMPONENT oED_DiasCredito
   COMPONENT oNE_FechaPago
   COMPONENT oBevel81
   COMPONENT oED_Descuento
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
   COMPONENT oBrwUUIDColumn10
   COMPONENT oSplitter1
   COMPONENT oLabel437
   COMPONENT oLabel438
   COMPONENT oLabel439
   COMPONENT oLabel440
   COMPONENT oLabel442
   COMPONENT oNE_ImporteISRmain
   COMPONENT oED_SaldoFactura
   COMPONENT oLabel444
   COMPONENT oBevel189
   COMPONENT oNE_ComprobantePagos
   COMPONENT oCbxFiltroEspecial
   COMPONENT oLabel400
   COMPONENT oSQLDoctosDR
   COMPONENT oBrwUUIDColumn11
   COMPONENT oBrwPedidosFoliosColumn1
   COMPONENT oBrwPedidosFoliosColumn2
   COMPONENT oBV_MenuLeft
   COMPONENT oBtnAddItem
   COMPONENT oBtnBrowseDetalle
   COMPONENT oBtnDelItem
   COMPONENT oBtnNotas
   COMPONENT oBtnDescuento
   COMPONENT oBtnComplementoINE
   COMPONENT oBtnDRs
   COMPONENT oBV_Totales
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
   COMPONENT oBV_MenuBotones
   COMPONENT oBevel12
   COMPONENT oGB_Aceptar
   COMPONENT oGB_Cancelar
   COMPONENT oMemo_Notes
   COMPONENT oBrwDetalle
   COMPONENT oBrwDetalleColumn1
   COMPONENT oBV_Generico
   COMPONENT oBevel187
   COMPONENT oED_Periocidad
   COMPONENT oNE_Periocidad
   COMPONENT oBevel188
   COMPONENT oED_NumeroDeMes
   COMPONENT oNE_NumeroDeMes
   COMPONENT oBevel183
   COMPONENT oED_YearGenerico
   COMPONENT oLabel434
   COMPONENT oLabel435
   COMPONENT oLabel436
   COMPONENT oBevel63
   COMPONENT oBevel190
   COMPONENT oLabel446
   COMPONENT oDE_FechaPedidos
   COMPONENT oED_FolioPedidos
   COMPONENT oBtnBmp1
   COMPONENT oBtnBmp2
   COMPONENT oBtnImportarPedidos
   COMPONENT oBrwPedidosFolios
   COMPONENT oLabel447
   COMPONENT oBevel192
   COMPONENT oBevel171
   COMPONENT oED_NumeroOrden
   COMPONENT oED_FechaOrden
   COMPONENT oBevel173
   COMPONENT oED_NumeroRecibo
   COMPONENT oED_FechaRecibo
   COMPONENT oCbxTipoAdenda
   COMPONENT oBevel175
   COMPONENT oLabel445
   COMPONENT oLabel330
   COMPONENT oLabel327
   COMPONENT oBevel15
   COMPONENT oLabel151
   COMPONENT oLabel351
   COMPONENT oBrwFacturasMod
   COMPONENT oBtnEjecutar
   COMPONENT oBtnDoctos
   COMPONENT oBtnFilterFacturas
   COMPONENT oBtnEditDomicilio
   COMPONENT oBtnStatusCancel
   COMPONENT oBtnObservaciones
   COMPONENT oBtnFechaHora
   COMPONENT oFontBrw AS TFont
   COMPONENT oToolBar
   COMPONENT oFlatBtn1
   COMPONENT oFlatBtn2
   COMPONENT oFlatBtn3
   COMPONENT oFlatBtn4
   COMPONENT oFlatBtn5
   COMPONENT oFlatBtn6
   COMPONENT oFlatBtn9
   COMPONENT oFlatBtn10
   COMPONENT oFlatBtn11
   COMPONENT oFlatBtn12
   COMPONENT oFlatBtn13
   COMPONENT oFlatBtn14
   COMPONENT oFlatBtn15
   COMPONENT oFlatBtn16
   COMPONENT oBevel13
   COMPONENT oLB_Sucursal
   COMPONENT oLB_PAC
   COMPONENT oBV_ImgOG
   COMPONENT oNE_NombreCliente
   COMPONENT oLabel448
   COMPONENT oBtnDisenio
   COMPONENT oLB_CondicionPago

   DATA lAddChg,lClosed,lRfcOk,lEditarFactura,lExisteVenta,lAddItems,lAddOther,lEditarPago  INIT .F.
   DATA aNotas,aRemisiones,aCuartos,aCajas,aSales INIT {}
   DATA cID_Cliente,nDevice,aTerminales,nSumaDeIVA,cType_Customer,nCapturaItem
   DATA oFontNegrita,nContadoRec
   DATA cFolioCaptura,dFechaCaptura   // factura en captura (no el registro actual de la lista)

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
   METHOD Timbrar_XML( oSender )
   METHOD Cancelar_CFDI( oSender )
   METHOD ConsultarEstatusCancelacion()
   METHOD RefrescarFacturaActual()
   DATA cColsHistorico INIT ""           // columnas del browse sin las pesadas
   METHOD ColsHistorico()
   METHOD CamposPesados()
   METHOD Cancelar_Folio()
   METHOD CalculaLinea( nLinea, lRefresh )
   METHOD CalculaTotal( lRefreshBrowse, lGetDto )
   METHOD CalculaTotalGlobal( lRefreshBrowse, lGetDto )
   METHOD ReCalcularIVA( oSender )
   METHOD RellenaCliente( @aClientes )
   METHOD NE_TotalVentaExit( oSender, oNextCtl )
   METHOD Generar_PDF_SinFolio( oSender )
   METHOD Generar_PDF( oSender )
   METHOD VerArchivoXML( oSender )
   METHOD OpenFolderPDF( oSender )
   METHOD OPenFolderXML( oSender )
   METHOD SendEmail( oSender )
   METHOD CambiarTotales( oSender )
   METHOD TimerCountTimer( oSender )
   METHOD BtnNotasItemClick( oSender )
   METHOD BV_SiaPedidosCheckState( oSender )
   METHOD CbxTipoComprobanteExit( oSender, oNextCtl )
   METHOD BrwFacturasColumn3GetData( oSender, @Value, @nImage )
   METHOD BtnCancelCapturaClick( oSender )
   METHOD TimerHoraFacturaTimer( oSender )
   METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage )
   METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit )

   METHOD GenerarPDFtoEmail()
   METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags )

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
   METHOD BtnEditarConceptoClick( oSender )
   METHOD BtnSaveConceptoClick( oSender )
   METHOD BtnAddDRClick( oSender )
   METHOD EditarComplementoPago( oSender )
   METHOD BtnDelDRClick( oSender )
   METHOD OpenFolders( oSender )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD ED_RegimenExit( oSender, oNextCtl )
   METHOD ModImprimir( oSender )
   METHOD PrinterCFDI_Carta()
   METHOD PrinterCFDI_Rollo()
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
   METHOD ED_DiasCreditoExit( oSender, oNextCtl )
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
   METHOD BtnExcelClick( oSender )
   METHOD ED_RfcPagosExit( oSender, oNextCtl )
   METHOD ED_IVAExit( oSender, oNextCtl )
   METHOD PDF_ConFolio( oSender )
   METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex )
   METHOD BtnNewClick( oSender )
   METHOD BtnBrowseItems( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnNotasClick( oSender )
   METHOD BtnComplementoINEClick( oSender )
   METHOD BtnDRsClick( oSender )
   METHOD GB_AceptarClick( oSender )
   METHOD GB_CancelarClick( oSender )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
   METHOD ED_PeriocidadBtnClick( oSender, Value )
   METHOD ED_PeriocidadExit( oSender, oNextCtl )
   METHOD ED_NumeroDeMesExit( oSender, oNextCtl )
   METHOD ED_NumeroDeMesBtnClick( oSender, Value )
   METHOD ED_YearGenericoExit( oSender, oNextCtl )
   METHOD BtnAddItemClick( oSender )
   METHOD BtnDelItemClick( oSender )
   METHOD BtnImportarPedidosClick( oSender )
   METHOD ED_FechaReciboExit( oSender, oNextCtl )
   METHOD BrwFacturasModDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect )
   METHOD BrwFacturasModContextMenu( oSender, nX, nY, oCol, nIndex )
   METHOD BrwFacturasModChange( oSender, lRowChanged )
   METHOD BtnEjecutarClick( oSender )
   METHOD BtnDoctosClick( oSender )
   METHOD BtnFilterFacturasClick( oSender )
   METHOD BtnEditDomicilioClick( oSender )
   METHOD BtnStatusCancelClick( oSender )
   METHOD BtnObservacionesClick( oSender )
   METHOD BtnObservacionesDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD FormDestroy( oSender )
   METHOD BtnDisenioClick( oSender )
   METHOD ED_CondicionPagoBtnClick( oSender, Value )
   METHOD BrwFacturasModDblClick( oSender, nKeyFlags, oCol, nIndex )

ENDCLASS

#include "BrwFacturasRozep.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturaRozep
  LOCAL nTop,nLeft,nWidth,nHeight,nEle,oSQLPagos,cFechaUno,cFechaDos,aFacturas,aFacs
  LOCAL dFecha,dFechaUno,dFechaDos,aMeses,nMes,nMesActual,cMes,cSQLQuery,aYears, nPos
  LOCAL cID_Caja,aCajas,nLenCajas,nn,aMenus,aFormasPago,cField,cDataType,nValor,cFieldName



   // MEDICION TEMPORAL (ModMedicion.prg)
   MedirIni( "Rozep: abrir pantalla" )

  ::oFontBrw:= TFont():Create( "Consolas", 11, 0, 550 )
  ::nContadoRec:= 0
  AppData:oMySqlMain:lAllowProcessMessages := .F.

  // La revision de estructura (~27 consultas a information_schema en cada apertura,
  // unos 4 s con la base en el VPS) paso a ModEstructuraBD, pasos 10 y 11: se
  // aplica una sola vez por base al entrar al sistema.
  cSQLQuery:= "DELETE FROM facturas_historico WHERE folio_factura=''"
  AppData:oMySQLMain:Execute(cSQLQuery)

  Wait_Off()

  Wait_On("Abriendo tablas del sistema..", "Oregano, Software")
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
   Wait_Off()

  // ::oParent:oBV_ToolBar:lEnabled:= .F.
  // ::oParent:oBV_ToolBar:Hide()
  ::oParent:oTabsMenu:lEnabled:= .F.
  ::oParent:oTabsMenu:Hide()
  ::SetBounds( 0, 0, ::oParent:oMdiClient:nWidth, ::oParent:oMdiClient:nHeight )

  DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )
  ::oLB_Sucursal:cText := Application:oMainForm:oLBExEmpresa:cText
  // PAC con el que se timbra junto al RFC (naranja si es pruebas).
  PacMostrarEtiqueta( ::oLB_PAC )

  ::oED_FechaUnoFiltro:Value:= Date() - 8
  ::oED_FechaDosFiltro:Value:= Date()

  ::oPM_BrowseMain:aItems[1]:OnClick:= {|| ::EditarDatosCliente() }
  ::oPM_BrowseMain:aItems[3]:OnClick:= {|| ::EditarFechaHora() }
  ::oPM_BrowseMain:aItems[5]:OnClick:= {|| ::CopyFolioFactura() }
  ::oPM_BrowseMain:aItems[7]:OnClick:= {|| ::CopyUUID() }
  ::oPM_BrowseMain:aItems[9]:OnClick:= {|| ::CopyRFC() }
  ::oPM_BrowseMain:aItems[11]:OnClick:= {|| ::CrearComplementoPago() }
  // Estatus de cancelacion ante el SAT del registro actual (igual que SIA).
  ::oPM_BrowseMain:AddSeparator()
  ::oPM_BrowseMain:AddItem( "Consultar estatus de cancelación" )
  ATail( ::oPM_BrowseMain:aItems ):OnClick:= {|| ::ConsultarEstatusCancelacion() }

   ::oTabCtrl:nIndex:= 1
   ::oFontNegrita:= TFont():Create( "Consolas", 11, 0, 550 )

   ::oTabCtrl:nIndex:= 1
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .F.
   ::oFolderPage4:lEnabled:= .F.
   ::oBevel57:lEnabled:= .F.     // OJO
   ::oBtnEditarConcepto:lEnabled:= .F. // OJO
   ::oBtnSaveConcepto:lEnabled:= .F.   // OJO
   ::oCbxDetalleFolios:nIndex:= 2
   // ::oCbxDetalleFolios:lEnabled:= .F.
   ::lAddChg:= .F.
   ::lAddOther:= .F.
   ::cType_Customer := "PFoPM"
   nMesActual := Month( Date() )
   ::nDevice := 1
   ::oED_FechaFactura:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormFacturaRozep

   ::oSQLHistorico:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()

   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()
   // ::oParent:oBV_ToolBar:lEnabled:= .T.
   // ::oParent:oBV_ToolBar:Show()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturaRozep

   ::oBtnEjecutar:Click()
   Wait_Off()
   ::oBrwFacturasMod:GoBottom()
   ::oBrwFacturasMod:SetFocus(.T.)

   ::oBrwDetalleMain:oFooter:oFont:= TFont():Create( "Consolas",10, 1, 580 )

   ::oTimerCount:lEnabled := .T.

   // MEDICION TEMPORAL (ModMedicion.prg)
   MedirFin( "Rozep: abrir pantalla" )

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarComplementoPago( oSender ) CLASS TFormFacturaRozep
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
METHOD AddFactura() CLASS TFormFacturaRozep
   LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aFormasPago

   ::oTimerCount:Stop()
   Wait_On("Conectando..")
   IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
      Wait_Off()
      AvisoGrande( "Limite de folios CFDI Asignados" )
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

   WITH OBJECT ::oCbxTipoAdenda
        :aItems:= {"Ninguna","Liverpool" }
        :nIndex:= 1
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
   ::lAddItems:= .F.
   ::lAddChg := .T.
   ::oBV_Head:lEnabled    := .T.
   ::oBtnAddItem:lEnabled := .T.
   ::oBtnDelItem:lEnabled := .T.
   ::oFolderPage2:lEnabled := .T.
   ::oBV_MenuLeft:lEnabled:= .T.

   ::oTabCtrl:nIndex := 2

   ::oFolderPage2:Hide()
   ::oFolderPage2:SetFocus()
   ::oFolderPage2:Show()

   ::oNE_FolioFactura:Value := ::oSQLEmpresas:fol_facturas + 1
   ::oNE_HoraFactura:Value := Time()

   ::oSQLHistorico:AddNew()
   ::cFolioCaptura:= ""
   ::dFechaCaptura:= NIL
   ::oSQLHistorico:CONDICIONES_PAGO:= "CREDITO"

   ::oSQLHistorico:FECHA_VENTA:= Date()
   ::oSQLHistorico:HORA_FACTURA := Time()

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
   ::oNE_ClaveCliente:Value  := ""
   ::oNE_NombreCliente:Value := ""
   ::oNE_ClaveCliente:Value := ""
   ::oED_Descuento:lEnabled := .F.
   ::oED_DiasCredito:lEnabled := .T.

   ::oED_CondicionPago:Value := "CREDITO"
   ::oGB_Aceptar:Cargo:= "AddRecord"
   ::oBV_Generico:lEnabled:= .F.

   ::oED_RFC:Value:= Space(20)
   ::oED_FormaDePago:value:= ""
   ::oED_MetodoDePago:Value:= "PUE"
   ::oED_TipoDeImpuesto:Value:= "002"
   ::oCbxTipoComprobante:nIndex:= 1
   ::oED_FormaDePago:Value:= ""
   ::oED_FechaFactura:Value := Date()
   ::oED_DiasCredito:Value:= 0
   ::oED_NumeroDeMes:Value:= StrZero( Month( Date() ), 2 )
   ::oED_YearGenerico:Value:= StrZero( Year( Date() ), 4 )

   ::nCapturaItem:= 0
   ::lAddOther:= .F.
   ::oED_FechaFactura:Refresh()
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD Editar_Factura( oSender ) CLASS TFormFacturaRozep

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
   ELSEIF ::oSQLHistorico:tipo_cfdi=="Global"
      IF ( ::oSQLHistorico:tipo_factura=="Cliente" .OR. ;
           ::oSQLHistorico:tipo_factura=="Clientes" .OR. ;
           ::oSQLHistorico:tipo_factura=="Normal" )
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
         ::Generar_PDF(77,.T.)
      ENDIF
   ELSE
      AvisoGrande( "La factura " + AllTrim( hb_ValToStr( ::oSQLHistorico:folio_factura ) ) + ;
               " no se puede abrir: tipo_cfdi = '" + AllTrim( hb_ValToStr( ::oSQLHistorico:tipo_cfdi ) ) + "'." + CRLF + ;
               "Solo se reconocen Normal, Global y Pagos.", "CFDI 4.0" )
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormFacturaRozep
  LOCAL aDetalle,nSubTotal,nIVA,nTotal,nImporteIVA,lTieneIVA,lMasIVA, nPerIVA
  LOCAL cSQLQuery,aSQLQuery,aClientes,nLenItems,aFormasPago,nn


   // MEDICION TEMPORAL (ModMedicion.prg)
  MedirIni( "Rozep: abrir detalle" )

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
  ::oED_FechaFactura:Value:= ::oSQLHistorico:FECHA_FACTURA
  ::oED_DiasCredito:Value:= ::oSQLHistorico:DIAS_CREDITO
  ::oNE_FechaPago:Value:= ::oSQLHistorico:FECHA_PAGO
  ::oED_Periocidad:Value:= ::oSQLHistorico:PERIOCIDAD
  ::oED_NumeroDeMes:Value:= ::oSQLHistorico:numero_mes
  ::oED_YearGenerico:Value:= ::oSQLHistorico:numero_anio
  ::oED_CondicionPago:Value:= ::oSQLHistorico:condiciones_pago

  ::oED_NumeroOrden:Value  := ::oSQLHistorico:numero_orden
  ::oED_FechaOrden:Value   := ::oSQLHistorico:fecha_orden
  ::oED_NumeroRecibo:Value := ::oSQLHistorico:numero_recibo
  ::oED_FechaRecibo:Value  := ::oSQLHistorico:fecha_recibo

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
   ::oTabCtrl:nIndex:= 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.
   ::oFolderPage2:Show()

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

   WITH OBJECT ::oCbxTipoAdenda
        :aItems:= {"Ninguna","Liverpool" }
        :cText:= IF( ::oSQLHistorico:tipo_adenda!=NIL,::oSQLHistorico:tipo_adenda,"Ninguna" )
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
   ::cFolioCaptura:= AllTrim( ::oSQLHistorico:folio_factura )
   ::dFechaCaptura:= ::oSQLHistorico:fecha_factura
   ::oED_FechaFactura:Value:= ::oSQLHistorico:fecha_factura
   ::oNE_ClaveCliente:Value:= ::oSQLHistorico:id_cliente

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

   // MEDICION TEMPORAL (ModMedicion.prg)
  MedirFin( "Rozep: abrir detalle" )

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaGlobal( oSender ) CLASS TFormFacturaRozep
  LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aID_Cliente,aFormasPago

  ::oTimerCount:Stop()
  Wait_On("Conectando..")
  IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
     Wait_Off()
     AvisoGrande( "Limite de folios CFDI Asignados" )
     RETURN .F.
  ENDIF
  cSQLQuery:= "SELECT id_cliente,nif FROM cat_clientes WHERE nif='XAXX010101000'"
  aID_Cliente:= AppData:oMySQLMain:QueryArray( cSQLQuery )
  IF Len( aID_Cliente )==0
     Wait_Off()
     AvisoGrande( "ES NECESARIO QUE REGISTRE EL RFC GENERICO EN EL CATALOGO DE CLIENTES..","Oregano Software,CFDI")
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
METHOD EditFacturaGlobal( oSender ) CLASS TFormFacturaRozep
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
METHOD ModFiltraFacturas( oSender ) CLASS TFormFacturaRozep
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
      cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
                  "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                  "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                  "master.fecha_factura>='" + DToS(dFechaInicial) + "' AND " + ;
                  "master.fecha_factura<='" + DToS(dFechaFinal) + "' " + ;
                  "ORDER BY master.folio_factura"
      IF !Empty(cRFCliente)
         cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
                    "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                    "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                    "master.fecha_factura>='" + DToS(dFechaInicial) + "' AND " + ;
                    "master.fecha_factura<='" + DToS(dFechaFinal) + "' AND " + ;
                    "master.rfc_cliente='" + cRFCliente + "'" + ;
                    "ORDER BY master.folio_factura"
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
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
         cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
                     "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                     "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                     "master.rfc_cliente='" + cRFCliente + "' " + ;
                     "ORDER BY master.folio_factura"
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
                        "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                        "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                        "master.rfc_cliente='" + cRFCliente + "' AND " + ;
                        "master.folio_factura='" + cFolioFactura + "'"
         ENDIF
      ELSE
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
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
METHOD RellenaCliente() CLASS TFormFacturaRozep

  ::oNE_ClaveCliente:Value:=""
  ::oNE_NombreCliente:Value:= ""
  ::lRfcOk:= .T.

  RETURN .T.

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormFacturaRozep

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
METHOD EditRecord() CLASS TFormFacturaRozep
RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormFacturaRozep
   ::Close()
RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormFacturaRozep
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
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormFacturaRozep

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormFacturaRozep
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
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormFacturaRozep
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
METHOD Timbrar_XML( oSender ) CLASS TFormFacturaRozep

   LOCAL cFaltanAdenda
   LOCAL lTimbrado,oSQLRecno,cSQLQuery,lVs40,cField_XML,lExistePath,nPos,cFileTmp,Handle
   LOCAL lCodigoPostal

   IF ::oBrwFacturasMod:oDataSet:RecCount()==0
      RETURN NIL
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
      // Adenda Liverpool (detallista): validar antes de mandar al PAC.
      IF ::oSQLHistorico:fieldExist("tipo_adenda") .AND. ;
         HB_ISCHAR( ::oSQLHistorico:tipo_adenda ) .AND. ;
         AllTrim( ::oSQLHistorico:tipo_adenda ) == "Liverpool"
         cFaltanAdenda:= ""
         IF Empty( ::oSQLHistorico:numero_orden )
            cFaltanAdenda+= "- Número de la orden de compra" + CRLF
         ENDIF
         IF ValType( ::oSQLHistorico:fecha_orden ) != "D" .OR. Empty( ::oSQLHistorico:fecha_orden )
            cFaltanAdenda+= "- Fecha de la orden de compra" + CRLF
         ENDIF
         IF Empty( ::oSQLHistorico:numero_recibo )
            cFaltanAdenda+= "- Número del recibo (nota de entrega)" + CRLF
         ENDIF
         IF ValType( ::oSQLHistorico:fecha_recibo ) != "D" .OR. Empty( ::oSQLHistorico:fecha_recibo )
            cFaltanAdenda+= "- Fecha del recibo (nota de entrega)" + CRLF
         ENDIF
         IF !Empty( cFaltanAdenda )
            AvisoGrande( "La factura " + AllTrim( ::oSQLHistorico:folio_factura ) + " tiene la adenda " + ;
                     "Liverpool (detallista), pero faltan estos datos:" + CRLF + CRLF + ;
                     cFaltanAdenda + CRLF + ;
                     "Edite la factura y captúrelos, o cambie la adenda a Ninguna. " + ;
                     "La factura NO se envió al PAC.", "Timbrar CFDI 4.0" )
            RETURN .F.
         ENDIF
         // No hay caso valido para mandar la adenda de Liverpool a otro receptor.
         IF Upper( AllTrim( hb_ValToStr( ::oSQLHistorico:rfc_cliente ) ) ) != "DLI931201MI9"
            AvisoGrande( "La factura " + AllTrim( ::oSQLHistorico:folio_factura ) + " tiene la adenda " + ;
                     "Liverpool (detallista), pero el receptor NO es Liverpool:" + CRLF + CRLF + ;
                     "RFC....: " + AllTrim( hb_ValToStr( ::oSQLHistorico:rfc_cliente ) ) + CRLF + ;
                     "Nombre.: " + AllTrim( hb_ValToStr( ::oSQLHistorico:nom_cliente ) ) + CRLF + CRLF + ;
                     "Edite la factura y cambie la adenda a Ninguna. " + ;
                     "La factura NO se envió al PAC.", "Timbrar CFDI 4.0" )
            RETURN .F.
         ENDIF
      ENDIF
      IF !ConfirmarTimbradoCFDI( ::oSQLHistorico )
         RETURN .F.
      ENDIF
       ::oTimerCount:Stop()
       lCodigoPostal:= .F.
       Wait_On("Iniciando timbrado.. Por Favor Espere..","CFDI Oregano")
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
       // SW no usa cErrorTimbrar: limpiarlo para no arrastrar el error de un intento anterior.
       AppData:cErrorTimbrar:= NIL
       // Regla unica de PAC (TimbrarConPAC, TOreganoXML.prg): sw-sapiens -> SW; otro -> VirtualXML.
       lTimbrado:= TimbrarConPAC( Self, {|| VXML_CFDI( Self ) } )
       Wait_Off()
       IF lTimbrado
          Wait_On( "Generando PDF...")
          ::oSQLHistorico:RefreshCurrent()
          ::Generar_PDF()
          Wait_Off()
       ENDIF
       oSQLRecno:= NIL
       ::oTimerCount:Enable()
       // Wait_On deshabilita la ventana activa y Wait_Off solo rehabilita la que
       // tiene guardada; con dos Wait_On seguidos (aqui y en el PAC) se pierde y
       // la pantalla queda sin responder despues de un error. Rehabilitar siempre.
       Wait_Off()
       ::lEnabled:= .T.
       IF HB_ISOBJECT( ::oParent ) .AND. __objHasMsg( ::oParent, "lEnabled" )
          ::oParent:lEnabled:= .T.
       ENDIF
       ::SetFocus()
   ELSE
       AvisoGrande("FACTURA TIMBRADA..","OreganoSoft")
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormFacturaRozep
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
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturaRozep
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explorer", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturaRozep
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   ShellExecute(, "explorer", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturaRozep
   LOCAL cMes_Anio, cDirXML, cFileXML, cDirPDF, cFilePDF
   LOCAL aCorreos := {}, cCorreos, cSQLQuery

   HB_SYMBOL_UNUSED( oSender )

   IF ::oBrwFacturasMod:oDataSet:RecCount() == 0
      InfoGrande( "No hay facturas para enviar por correo.", "Enviar correo" )
      RETURN NIL
   ENDIF

   cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMes_Anio )
   cDirPDF := SetGetDirPDF( cMes_Anio )

   cFilePDF := cDirPDF + "\" + ;
      AllTrim( ::oSQLEmpresas:NIF ) + ;
      AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"

   cFileXML := cDirXML + "\" + ;
      AllTrim( ::oSQLEmpresas:NIF ) + ;
      AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

   IF !File( cFileXML )
      AvisoGrande( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
               cFileXML + CRLF + " GENERE el PDF! y despues ENVIE" )
      RETURN .F.
   ENDIF

   IF !File( cFilePDF )
      cFilePDF := ::GenerarPDFtoEmail()
   ENDIF

   //--------------------------------------------------------------------------
   // Correos registrados del cliente
   //--------------------------------------------------------------------------
   IF ! Empty( ::oSQLHistorico:rfc_cliente ) .AND. ;
      ::oSQLHistorico:rfc_cliente != "XAXX010101000"

      IF ::oSQLHistorico:id_cliente != NIL .AND. ! Empty( ::oSQLHistorico:id_cliente )
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT email FROM cat_clientes WHERE id_cliente=? AND nif=?", ;
            ::oSQLHistorico:id_cliente, ::oSQLHistorico:rfc_cliente )
      ELSE
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT email FROM cat_clientes WHERE nif=?", ;
            ::oSQLHistorico:rfc_cliente )
      ENDIF

      cCorreos := AppData:oMySQLMain:QueryValue( cSQLQuery )
      IF HB_ISCHAR( cCorreos ) .AND. ! Empty( AllTrim( cCorreos ) )
         aCorreos := hb_ATokens( cCorreos, "," )
      ENDIF
   ENDIF

   //--------------------------------------------------------------------------
   // Modulo generico de correo (paso 7): envia por Gmail, SMTP propio o Correo
   // Oregano segun la configuracion de la empresa. Antes: TFormBlatNew con CDO
   // y la contrasena en texto plano.
   //--------------------------------------------------------------------------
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

   END WITH

   ::SetFocus( .T. )
   // Refrescar indicador de envio del documento actual.
   ::oSQLHistorico:RefreshCurrent()
   ::oBrwFacturasMod:Refresh()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormFacturaRozep

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD ReCalcularIVA( oSender ) CLASS TFormFacturaRozep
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
METHOD Cancelar_CFDI( oSender ) CLASS TFormFacturaRozep
  LOCAL cAcuse, cUUID, cSQLQuery, hRes

  // Cancelacion ante el SAT con VirtualXML, igual que BrwFacturasSIA (OreganoCancelar.prg).
  // Solo se marca cancelada si el SAT confirma (202). Si queda pendiente de aceptacion
  // del receptor (201), la factura sigue vigente y se puede volver a cancelar despues.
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
// (ConsultarCancelacionCFDI, OreganoCancelar.prg; la misma que SIA).
//------------------------------------------------------------------------------
METHOD ConsultarEstatusCancelacion() CLASS TFormFacturaRozep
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
METHOD RefrescarFacturaActual() CLASS TFormFacturaRozep

   TRY
      ::oSQLHistorico:RefreshCurrent()
   CATCH
   END TRY
   ::oBrwFacturasMod:RefreshCurrent()

RETURN NIL

//------------------------------------------------------------------------------
// Columnas del browse de facturas: todas las de facturas_historico MENOS las
// pesadas (XML, cadenas, sellos, certificados, acuse; ~4 KB por factura que el
// browse no muestra), mas catclien.* como antes. La lista sale de
// information_schema una vez por pantalla, asi sirve en cualquier base.
// Las pesadas se leen por folio con ::CamposPesados() solo donde se usan.
//------------------------------------------------------------------------------
METHOD ColsHistorico() CLASS TFormFacturaRozep
   LOCAL aCols, aC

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
         ::cColsHistorico += ",catclien.*"
      ELSE
         RETURN "master.*,catclien.*"      // sin information_schema: como antes
      ENDIF
   ENDIF

RETURN ::cColsHistorico

//------------------------------------------------------------------------------
// Columnas pesadas de la factura actual, leidas por empresa y folio (llave
// primaria). xml_pac via HEX para recibir los bytes tal cual. Valores NIL si no
// hay registro.
//------------------------------------------------------------------------------
METHOD CamposPesados() CLASS TFormFacturaRozep
   LOCAL hP := { "xml_pac" => NIL, "cadena_original" => NIL, "cadena_timbre" => NIL, ;
                 "sello_cfdi" => NIL, "sello_timbre" => NIL, "certificado_cfdi" => NIL, ;
                 "certificado_sat" => NIL, "acuse_sat" => NIL }
   LOCAL aF, cK

   aF := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT HEX(xml_pac) AS xml_pac_hex, cadena_original, cadena_timbre, sello_cfdi, " + ;
            "sello_timbre, certificado_cfdi, certificado_sat, acuse_sat " + ;
            "FROM facturas_historico WHERE id_empresa=? AND folio_factura=? LIMIT 1", ;
            ::oSQLHistorico:id_empresa, ::oSQLHistorico:folio_factura ) )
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
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturaRozep

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         // MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CambiarTotales( oSender ) CLASS TFormFacturaRozep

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
METHOD Generar_PDF(nConFolio,lOpenPDF) CLASS TFormFacturaRozep
   LOCAL cXmlPac
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError,cSQLQuery


   // MEDICION TEMPORAL (ModMedicion.prg)
   MedirIni( "Rozep: generar PDF" )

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
      // MEDICION TEMPORAL (ModMedicion.prg)
      MedirFin( "Rozep: generar PDF", "folio=" + AllTrim( hb_ValToStr( ::oSQLHistorico:folio_factura ) ) )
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
METHOD GenerarPDFtoEmail() CLASS TFormFacturaRozep
   LOCAL cXmlPac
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
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormFacturaRozep

RETURN NIL

//------------------------------------------------------------------------------
METHOD BV_SiaPedidosCheckState( oSender ) CLASS TFormFacturaRozep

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
METHOD CbxTipoComprobanteExit( oSender, oNextCtl ) CLASS TFormFacturaRozep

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
METHOD BrwFacturasColumn3GetData( oSender, Value, nImage ) CLASS TFormFacturaRozep
   DO CASE
      CASE Value == "S"; nImage := 6; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormFacturaRozep
  LOCAL nSuma, nSubTotal, nDescuentos, nIva, nTotal, aItems, aDetalle, cQuery, nTotFlete, nIvaFlete
  LOCAL nFactorFlete, nFactorUtilidad, nCostoReal, nPrecioSugerido, nUtilidad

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
  IF ::oSQLPagos:RecCount()>0
     ::oSQLHistorico:Refresh()
     ::oBrwFacturasMod:Refresh()
     ::oBrwFacturasMod:gobottom()
  ENDIF
  ::oBrwFacturasMod:SetFocus(.T.)
  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerCountTimer( oSender ) CLASS TFormFacturaRozep
   LOCAL cSQLQuery,nRecs,dFechaUno,dFechaDos,cFechaUno,cFechaDos,nResult,aPagos,aDocs
   LOCAL nIva,nSumatoria,nImporteIVA,nSubTotal,nDescuentos,lActualizar,nISR

   ::oTimerCount:Stop()
   // Durante la captura (Nuevo/Editar) no se toca la lista: con el AddNew
   // pendiente el timer releia o reabria la lista y el Update podia grabar
   // sobre otro renglon (24-dic-2026: NC B00048125 sobre B00047913 en SIA).
   // Se vuelve a encender al grabar, cancelar o regresar a la lista.
   IF ::oFolderPage2:lEnabled .OR. ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      RETURN NIL
   ENDIF
   // MEDICION TEMPORAL (ModMedicion.prg)
   MedirIni( "Rozep: cambiar registro" )
   IF ::oBrwFacturasMod:oDataSet:RecCount()==0
      RETURN NIL   // impor
   ENDIF
   ++::nContadoRec
   IF ::nContadoRec>30
      nResult:= MySQLPingSesionBD()
      IF nResult!=0
         AvisoGrande( "La conexión con el servidor se perdio.. se cerrará")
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
            ::oBrwFacturasMod:SetFocus(.T.)
         ENDIF
      ENDIF
      ::nContadoRec:= 0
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
      // Cliente: solo si cambia (Rozep tiene pocos clientes; cada reapertura son
      // 2 consultas). Cerrar ANTES de asignar oDataSource: con el dataset abierto,
      // asignarlo lo reabre con la consulta anterior (2 consultas de mas).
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
      MedirPaso( "Rozep: cambiar registro", "cliente" )
      cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                   "FROM facturas_detalle AS detalle " + ;
                   "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                   "WHERE "+;
                   "detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' AND " + ;
                   "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                   "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
      WITH OBJECT ::oSQLDetalleMain
           :Close()
           :oDataSource:= AppData:oMySQLMain
           :cSelect := cSQLQuery
           :lOpen := .T.
           IF !:lOpen
              :Close()
              AvisoGrande( "No se puede abrir DETALLES" )
           ENDIF
      END WITH
      MedirPaso( "Rozep: cambiar registro", "detalle" )
      nIva := 0
      nSumatoria:= 0
      nImporteIVA:= 0
      nSubTotal:= 0
      nDescuentos:= 0
      nISR:= 0
      lActualizar:= .F.
      // Recorrido sin redibujar el browse del detalle (lUpdLinked .F.; antes
      // SaveState/RestoreState(.T.), y RestoreState vuelve a ejecutar el SELECT).
      WITH OBJECT ::oSQLDetalleMain
         :GoTop( .F. )
         DO WHILE ! :Eof()
            IF ::oSQLDetalleMain:iva_importe > 0
               nIva := ::oSQLDetalleMain:iva_importe
            ELSE
               nIva := 0
            ENDIF
            nISR+= ::oSQLDetalleMain:isr_retenido
            IF ::oSQLDetalleMain:iva_importe > 0
               nSumatoria += ::oSQLDetalleMain:subtotal_coniva
               nDescuentos+= ::oSQLDetalleMain:descuento
               nSubTotal  += ::oSQLDetalleMain:total
               nImporteIVA+= ::oSQLDetalleMain:iva_importe
            ELSE
               nSumatoria += ::oSQLDetalleMain:subtotal
               nDescuentos+= ::oSQLDetalleMain:descuento
               nSubTotal  += ::oSQLDetalleMain:total
               nImporteIVA+= ::oSQLDetalleMain:iva_importe
            ENDIF
            IF ::oSQLDetalleMain:isr_retenido > 0
               nISR+= ::oSQLDetalleMain:isr_retenido
            ELSE
               nISR+= 0
            ENDIF

            :Skip( 1, .F. )
         ENDDO
         :GoTop()
      END WITH
      MedirPaso( "Rozep: cambiar registro", "recorrido" )

      ::oNE_SubTotalSIA:Value:= nSumatoria // ::oSQLHistorico:SUMATORIA
      ::oNE_DescuentoSIA:Value:= nDescuentos // ::oSQLHistorico:DESCUENTOS
      ::oNE_IVASIA:Value:=  nImporteIVA // ::oSQLHistorico:IVA
      ::oNE_TotalSIA:Value:= nSubTotal // ( nSumatoria-nDescuentos) + nImporteIVA // ::oSQLHistorico:TOTAL
      ::oNE_ImporteISRmain:Value:= nISR
      // A 2 decimales, como se guarda: con cantidades de 3 decimales (kilos) la suma
      // nunca era igual y en cada cambio de registro se recargaba todo el browse.
      IF Round( nSumatoria, 2 ) != Round( IIF( HB_ISNUMERIC( ::oSQLHistorico:sumatoria ), ::oSQLHistorico:sumatoria, 0 ), 2 )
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
         MedirNota( "Rozep: cambiar registro", "recalculo totales: UPDATE + RefreshCurrent" )
         AppData:oMySQLMain:Execute( cSQLQuery )
         // Solo el renglon actual (antes Refresh de todo el browse: hasta 760 KB).
         ::oSQLHistorico:RefreshCurrent()
      ENDIF
      MedirPaso( "Rozep: cambiar registro", "totales" )
      IF ::oSQLHistorico:METODO_PAGO!=NIL
         IF !Empty(::oSQLHistorico:METODO_PAGO)
         ENDIF
      ENDIF
      ::oBrwDetalleMain:aCols[6]:cFooter:= Transform( nSumatoria, "9,999,999.99" )
      ::oBrwDetalleMain:aCols[7]:cFooter:= Transform( nDescuentos, "9,999,999.99" )
      ::oBrwDetalleMain:aCols[8]:cFooter:= Transform( nImporteIVA, "9,999,999.99" )
      ::oBrwDetalleMain:aCols[9]:cFooter:= Transform( nSubTotal, "9,999,999.99" )
      // Documentos relacionados de la factura seleccionada: se vacia antes de
      // consultar, igual que en SIA, para que no se quede el de la factura anterior.
      ::oBrwDoctosRel:aArrayData:= {}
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
                     ::oNE_ImporteISRmain:Value := 0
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

   // MEDICION TEMPORAL (ModMedicion.prg)
   MedirFin( "Rozep: cambiar registro", "folio=" + AllTrim( hb_ValToStr( ::oSQLHistorico:folio_factura ) ) + " renglones=" + hb_NToS( ::oSQLDetalleMain:RecCount() ) )

RETURN NIL

//------------------------------------------------------------------------------
METHOD TimerHoraFacturaTimer( oSender ) CLASS TFormFacturaRozep
   ::oNE_HoraFactura:Value:= Time()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage ) CLASS TFormFacturaRozep

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormFacturaRozep
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]>0
     IF !::oBrwNotasDeVenta:IsMultipleEdit() .and. !lCanceled
         ::oBrwNotasDeVenta:SetValue( 6, Value )
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit ) CLASS TFormFacturaRozep
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]=0
     RETURN .F.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturaRozep
   IF nKey== VK_DELETE
      ::oBrwNotasDeVenta:Delete()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormFacturaRozep
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, oSQLCliente
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA
   LOCAL cFolioUpd,dFechaUpd

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:Recno()

   ::oNE_Sumatoria:Value:= 0
   ::oNE_PorCienDescto:Value:= ::oSQLHistorico:descto1
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value:= 0
   ::oNE_PorCienIVA:Value:= ::oSQLHistorico:iva_porciento
   ::oNE_ImporteIVA:Value:= 0
   ::oNE_SubIVA:Value:= 0
   ::oNE_TotalGeneral:Value:= 0

   /*
   */
   nIva := 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         IF :iva_importe>0
            ::oNE_SubTotalSIA:Value+= :cantidad * :precio
            ::oNE_ImporteIVA:Value+= :iva_importe
            IF :descuento>0
               ::oNE_TotalGeneral:Value+= :total
            ELSE
               ::oNE_TotalGeneral:Value+= :total
            ENDIF
            ::oNE_ImporteDescuento:Value+= :descuento
         ELSE
            ::oNE_Sumatoria:Value+= :total
            ::oNE_SubIVA:Value+= :cantidad * :precio
            ::oNE_SubTotalSIA:Value+= :cantidad * :precio
            ::oNE_ImporteDescuento:Value+= :descuento
            IF :descuento>0
               ::oNE_TotalGeneral:Value+= :total
            ELSE
               ::oNE_TotalGeneral:Value+= :total
            ENDIF
         ENDIF
         :Skip()
      ENDDO
   END WITH
   ::oNE_TotalGeneral:Value:= (::oNE_Sumatoria:Value-::oNE_ImporteDescuento:Value) +::oNE_ImporteIVA:Value
   // Con el encabezado en Edit/Append no se graba por fuera: GB_AceptarClick asigna
   // los totales al dataset y hace un solo Update() (si no, Xailer avisa que
   // sumatoria y total cambiaron despues del Edit).
   IF lGrabarTotales .AND. !( ::oSQLHistorico:lOnEdit() .OR. ::oSQLHistorico:lOnAppend() )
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

      // Siempre la factura que se esta capturando; el registro actual de la lista
      // solo se usa fuera de captura (cuando no hay folio de captura).
      IF HB_ISCHAR( ::cFolioCaptura ) .AND. !Empty( ::cFolioCaptura ) .AND. ValType( ::dFechaCaptura ) == "D"
         cFolioUpd:= ::cFolioCaptura
         dFechaUpd:= ::dFechaCaptura
      ELSE
         cFolioUpd:= ::oSQLHistorico:folio_factura
         dFechaUpd:= ::oSQLHistorico:fecha_factura
      ENDIF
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
                              cFolioUpd, ;
                              DToS(dFechaUpd), ;
                              AppData:cIDCompany )
      AppData:oMySQLMain:Execute( cSQLQuery )
      oSQLCliente:Close()
      oSQLCliente:= NIL
      ::oSQLHistorico:RefreshCurrent()
   ENDIF
   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyFolioFactura() CLASS TFormFacturaRozep

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:folio_factura )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormFacturaRozep

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:uuid )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormFacturaRozep

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:rfc_cliente )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearComplementoPago() CLASS TFormFacturaRozep

  IF ::oSQLHistorico:tipo_comprobante=="P"
     AvisoGrande( "LA FACTURA SELECCIONADA, NO CORRESPONDE PARA APLICAR COMPLENTO DE PAGOS..", "CFDI 4.0")
     RETURN .F.
  ENDIF
  ::oBrwFacturasMod:cargo:= ::oSQLHistorico:folio_factura
  ::AddFacturaPagos(444)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormFacturaRozep
  LOCAL nn,cSQLQuery,oSQLDoctosR,aClientes,aID_Cliente,aFormasPago

  IF nDesdeMenu == NIL
     nDesdeMenu:= 555
  ENDIF

  ::oTimerCount:Stop()

  Wait_On("Conectando..")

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
  Wait_Off()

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

  ::oED_RfcPagos:Value:= ::oSQLHistorico:RFC_CLIENTE
  ::oNE_FolioFacturaPagos:Value := ::oSQLEmpresas:fol_facturas + 1
  ::oNE_ComprobantePagos:Value:= "<P>  Pagos"
  ::oNE_HoraFacturaPagos:Value:= Time()
  ::oED_FechaCfdiPagos:SetFocus(.T.)

 RETURN NIL


//------------------------------------------------------------------------------
METHOD EditarFechaHora() CLASS TFormFacturaRozep
  LOCAL cSQLQuery,lEditarCliente,dFecha,cHora,nRecno,lSeModifico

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
       :oNE_TimeFactura:cTime:= ::oBrwFacturasMod:oDataSet:hora_factura
       :oNE_FolioActual:Value:= ::oBrwFacturasMod:oDataSet:folio_factura
       :ShowModal()
       IF :nModalResult == mrOK
          lEditarCliente:= .T.
          dFecha:= :oED_FechaFactura:dValue
          cHora:= :oNE_TimeFactura:cTime
       ENDIF
  END WITH
  IF lEditarCliente
     lSeModifico:= .F.
     nRecno:= ::oBrwFacturasMod:oDataSet:Recno()
     cSQLQuery:= "UPDATE facturas_detalle SET "+;
                 "fecha_factura='"+DToS(dFecha)+"' WHERE "+ ;
                 "id_empresa='"+::oBrwFacturasMod:oDataSet:id_empresa+"' AND "+;
                 "folio_factura='"+::oBrwFacturasMod:oDataSet:folio_factura+"' AND "+;
                 "fecha_factura='"+DToS(::oBrwFacturasMod:oDataSet:fecha_factura)+"'"
     lSeModifico:= AppData:oMySQLMain:Execute(cSQLQuery)
     IF lSeModifico
        cSQLQuery:= "UPDATE det_complemento_pagos SET "+;
                    "fecha_factura='"+DToS(dFecha)+"' WHERE "+ ;
                    "id_empresa='"+::oBrwFacturasMod:oDataSet:id_empresa+"' AND "+;
                    "folio_factura='"+::oBrwFacturasMod:oDataSet:folio_factura+"' AND "+;
                    "fecha_factura='"+DToS(::oBrwFacturasMod:oDataSet:fecha_factura)+"'"
        lSeModifico:= AppData:oMySQLMain:Execute(cSQLQuery)

        cSQLQuery:= "UPDATE facturas_historico SET "+;
                    "fecha_factura='"+DToS(dFecha)+"',"+;
                    "hora_factura='"+cHora+"' WHERE "+ ;
                    "id_empresa='"+::oBrwFacturasMod:oDataSet:id_empresa+"' AND "+;
                    "folio_factura='"+::oBrwFacturasMod:oDataSet:folio_factura+"' AND "+;
                    "fecha_factura='"+DToS(::oBrwFacturasMod:oDataSet:fecha_factura)+"'"
        AppData:oMySQLMain:Execute(cSQLQuery)
        // ::oBtnRefresh:Click()
        ::oSQLHistorico:RefreshCurrent()
     ELSE
        AvisoGrande("NO SE PUDO ACTUALIZAR LA FECHA y HORA.. VUELVA A INTENTARLO","Oregano-CFDI")
     ENDIF

  ENDIF

 RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormFacturaRozep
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
     Wait_On("Actualizando los datos del cliente..")
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                 "id_cliente='"+cID_Cliente+"' AND "+;
                 "nif='"+cRFC_Cliente+"'"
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
      Wait_Off()
  ENDIF
  ::oTimerCount:Enable()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnUndoGlobalClick( oSender ) CLASS TFormFacturaRozep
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
METHOD BtnGrabarFacturaGlobalClick( oSender ) CLASS TFormFacturaRozep
  LOCAL oEmpresa,cSQLQuery,lNuevo,nFolioFactura,nIVA,nLastFolio,nLen,aLastFolios,aFolios
  LOCAL cNombre,nPosCrlf,nCuantasVentas,nVenta,nTotFacturado,cTipoSoftware,nErrorCode
  LOCAL cFileVentas,cMES_ANIO ,cDirXML,cFilePropinas,nn,nLenArray,lNuevaFacturaGlobal,oSQLFacturaGlobal
  LOCAL cNumeroMes,cPeriocidad,cFormaPago

  lNuevo:= .F. // ymwepzrrzkadtyfb
  IF ::oRM_Ventas:nIndex==0
     AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO DE LAS <NOTAS>")
     ::oRM_Ventas:SetFocus(.T.)
     RETURN .F.
  ENDIF
  IF ::oCbxFormaPagoGlobal:nIndex== 0 .AND. ::oCbxFormaPagoGlobal:Cargo=="00"
     AvisoGrande( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO")
     ::oCbxFormaPagoGlobal:SetFocus(.T.)
     RETURN .F.
  ENDIF
  Wait_On("Grabando factura Global..", "CFDI Vs 4.0")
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
     ::oSQLEmpresas:Refresh()
     nFolioFactura:= ::oSQLEmpresas:fol_facturas + 1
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
     ::oSQLEmpresas:fol_facturas:= nFolioFactura
     ::oSQLEmpresas:Update()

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
     nFolioFactura:= oSQLFacturaGlobal:folio_factura
   ENDIF
   cFormaPago:= ::oCbxFormaPagoGlobal:aItems[::oCbxFormaPagoGlobal:nIndex]
   cFormaPago:= Left( cFormaPago, 2 )

   cNumeroMes:= ::oCbxNumeroMes:aItems[::oCbxNumeroMes:nIndex]
   cNumeroMes:= Left( cNumeroMes,2)

   cPeriocidad:= ::oCbxPeriocidad:aItems[::oCbxPeriocidad:nIndex]
   cPeriocidad:= Left(cPeriocidad,2)

   oSQLFacturaGlobal:numero_mes:= cNumeroMes
   oSQLFacturaGlobal:periocidad:= cPeriocidad
   oSQLFacturaGlobal:numero_anio:= AllTrim(Str(::oED_NumeroAnio:Value))

	oSQLFacturaGlobal:fecha_factura:= ::oED_FechaFacturaGlobal:Value
	oSQLFacturaGlobal:hora_factura:= ::oNE_TimeFacturaGlobal:cTime
	oSQLFacturaGlobal:fecha_venta:= ::oED_FechaNotasVenta:Value
	oSQLFacturaGlobal:fecha_pago:= ::oED_FechaNVFinal:Value
	oSQLFacturaGlobal:forma_pago:= ::oCbxFormaPagoGlobal:Cargo
	oSQLFacturaGlobal:cuenta_pago:= ""
	oSQLFacturaGlobal:condiciones_pago:= ::oED_CondicionPago:Value
	oSQLFacturaGlobal:id_cliente:= ::oNE_IDClienteGlobal:Value
	oSQLFacturaGlobal:rfc_cliente:= ::oED_RfcClienteGlobal:Value
   oSQLFacturaGlobal:nom_cliente:= "VENTAS AL PUBLICO EN GENERAL"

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
         ::oSQLDetalle:precio:= ::oBrwNotasDeVenta:aArrayData[nn,6]
         ::oSQLDetalle:subtotal:= ::oBrwNotasDeVenta:aArrayData[nn,6]
         ::oSQLDetalle:total:= ::oBrwNotasDeVenta:aArrayData[nn,9]
         ::oSQLDetalle:precio_iva:= ::oBrwNotasDeVenta:aArrayData[nn,6]
         ::oSQLDetalle:subtotal_coniva:= ::oBrwNotasDeVenta:aArrayData[nn,6]
         ::oSQLDetalle:iva_importe:= ::oBrwNotasDeVenta:aArrayData[nn,8]
         ::oSQLDetalle:descuento:= ::oBrwNotasDeVenta:aArrayData[nn,7]
         ::oSQLDetalle:subtotal_descuentos:= ::oBrwNotasDeVenta:aArrayData[nn,7]
         ::oSQLDetalle:Update()
      NEXT nn
   ENDIF
   ::oSQLDetalle:Refresh()

   ::CalculaTotalGlobal(.T.)

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
                StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )
   cDirXML:= SetGetDirXML( cMES_ANIO )

   cFileVentas:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

   ft_SaveArr( ::oBrwNotasDeVenta:aArrayData, cFileVentas, @nErrorCode )
   Wait_Off()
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
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )

RETURN Nil

//------------------------------------------------------------------------------
METHOD RM_VentasChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaRozep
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
           ::oCbxFormaPagoGlobal:nIndex:= 1
           ::oCbxFormaPagoGlobal:Cargo:= "01"
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-00"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL EN "+;
                          "EFECTIVO, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
     CASE nIndex==4
           Wait_On("Filtrando ventas con Tarjetas..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,5]>0
                 AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oCbxFormaPagoGlobal:nIndex:= 0
           ::oCbxFormaPagoGlobal:Cargo:= "00"
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-01"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON PAGO "+;
                          "DE TARJETAS, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
     CASE oSender:nIndex==6
          Wait_On("Todas las ventas..", "CFDI 4.0")
           ::oCbxFormaPagoGlobal:nIndex:= 22
           ::oCbxFormaPagoGlobal:Cargo:= "99"
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-03"
           ::oED_DescripcionGlobal:Value:= "VENTA AL PUBLICO EN GENERAL CON PAGOS "+;
                          "VARIOS, SEGUN RELACION DE NOTAS "+;
                          "ANEXA A LA MISMA CORRESPONDIENTE AL DIA "+DToC(::oED_FechaNotasVenta:Value)
          ::oBrwNotasDeVenta:aArrayData:= ::aSales
  END CASE
  ::oNE_SubTGlobalSIA:Value:= 0
  ::oNE_IvaGlobalSIA:Value:= 0
  ::oNE_TotalGlobalSIA:Value:= 0
  aTotales:= {0,0,0,0,0}
  ::oBrwNotasDeVenta:Refresh(.T.)
  nLenArray:= Len(::oBrwNotasDeVenta:aArrayData)
  FOR nn:= 1 TO nLenArray
      aTotales[1]+= ::oBrwNotasDeVenta:aArrayData[nn,4] //EFECTIVO
      aTotales[2]+= ::oBrwNotasDeVenta:aArrayData[nn,5] //Tarjetas
      aTotales[3]+= ::oBrwNotasDeVenta:aArrayData[nn,6] //SubTotal
      aTotales[4]+= ::oBrwNotasDeVenta:aArrayData[nn,8] //iva
      aTotales[5]+= ::oBrwNotasDeVenta:aArrayData[nn,9] //Total
      ::oBrwNotasDeVenta:aCols[2]:cFooter := "Totales-:"
      ::oBrwNotasDeVenta:aCols[4]:cFooter := Transform( aTotales[1],"999,999.99")
      ::oBrwNotasDeVenta:aCols[5]:cFooter := Transform( aTotales[2],"999,999.99")
      ::oBrwNotasDeVenta:aCols[6]:cFooter := Transform( aTotales[3],"999,999.99")
      ::oBrwNotasDeVenta:aCols[8]:cFooter := Transform( aTotales[4],"999,999.99")
      ::oBrwNotasDeVenta:aCols[9]:cFooter := Transform( aTotales[5],"999,999.99")

      ::oNE_SubTGlobalSIA:Value+= ::oBrwNotasDeVenta:aArrayData[nn,6]
      ::oNE_IvaGlobalSIA:Value += ::oBrwNotasDeVenta:aArrayData[nn,8]
      ::oNE_TotalGlobalSIA:Value+= ::oBrwNotasDeVenta:aArrayData[nn,9]

      ::oNE_ImporteSAT:Value:= ::oNE_TotalGlobalSIA:Value // - ::oNE_DesctoGlobalSIA:Value

  NEXT nn
  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CalculaTotalGlobal( lGrabarTotales ) CLASS TFormFacturaRozep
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
METHOD BtnEditarConceptoClick( oSender ) CLASS TFormFacturaRozep

   ::oNE_SubTGlobalSIA:lEnabled:= .T.
   ::oED_Concepto:lEnabled:= .T.
   ::oNE_IvaGlobalSIA:lEnabled:= .T.
   ::oNE_TotalGlobalSIA:lEnabled:= .T.
   ::oED_DescripcionGlobal:lEnabled:= .T.
   ::oNE_SubTGlobalSIA:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveConceptoClick( oSender ) CLASS TFormFacturaRozep
   ::oNE_SubTGlobalSIA:lEnabled:= .F.
   ::oNE_IvaGlobalSIA:lEnabled:= .F.
   ::oNE_TotalGlobalSIA:lEnabled:= .F.
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
   ::oBrwNotasDeVenta:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddDRClick( oSender ) CLASS TFormFacturaRozep
   LOCAL cSQLQuery,nTotal

   cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "id_empresa='" + ::oSQLHistorico:id_empresa + "' AND " + ;
              "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
   WITH OBJECT ::oSQLDoctosDR
        :Close()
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
       :nCapturaItem:= ::oSQLDoctosDR:RecCount()
       :oNE_RFC:Value:= ::oSQLHistorico:rfc_cliente
       :oNE_NombreCliente:Value:= ::oSQLHistorico:nom_cliente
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
METHOD BtnDelDRClick( oSender ) CLASS TFormFacturaRozep

  ::oBrwUUID_Main:Delete()
  IF ::oBrwUUID_Main:nLen>0
     ::oED_SaldoFactura:Value:= ::oED_SaldoFactura:Value + ::oSQLDoctosDR:importe_pago
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD OpenFolders( oSender ) CLASS TFormFacturaRozep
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
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturaRozep

   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
      :oFolderClientes:nIndex:= 1
      :lClienteSIA:= .F.
      :lVieneDeSIA:= .F.
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::cID_Cliente := :cID_Cliente
         ::oNE_ClaveCliente:Value := :cID_Cliente
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
  LOCAL cSQLQuery,aClientes,cRFC,cChar,nLenRFC,nMes,nDia,nn

  aClientes:= {}
  IF ( oNextCtl == ::oED_FormaDePago  ) .OR. ;
     ( oNextCtl == ::oGB_Aceptar    ) .OR. ;
     ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
     ( oNextCtl == ::oFolderPage8 )
     IF Empty(AllTrim( oSender:value ))
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
     ENDIF
     ::oNE_ClaveCliente:Value:= ""
     ::oNE_ClaveCliente:Value:= ""
     ::oNE_NombreCliente:Value:= ""
     ::oED_UsoCFDI:Value:= ""
     ::oED_Regimen:value:= ""
     ::oNE_UsoCFDI:Value:= ""
     ::oNE_RegimenReceptor:Value:=""
     // Adenda: se reinicia con cada cliente. Solo Liverpool (DLI931201MI9) la
     // vuelve a marcar mas abajo; asi no se queda la del cliente anterior.
     ::oCbxTipoAdenda:nIndex:= 1
     ::oCbxTipoAdenda:Refresh()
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
               :oFolderClientes:nIndex:= 1
               :lClienteSIA:= .F.
               :lVieneDeSIA:= .F.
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
             :lClienteSIA:= .F.
             :lVieneDeSIA:= .F.
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::cID_Cliente := :cID_Cliente
                ::oNE_ClaveCliente:Value:= :cID_Cliente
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
                    ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                    ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente

                    ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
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
                   ::oBV_Generico:lEnabled:= .T.
                ELSE
                  ::oED_Periocidad:value:= "01"
                  ::oED_YearGenerico:Value:= Year( Date() )
                  ::oED_NumeroDeMes:Value:= StrZero( Month( Date() ), 2 )
                  ::oBV_Generico:lEnabled:= .F.
                ENDIF
                IF oSender:value == "DLI931201MI9"
                   ::oCbxTipoAdenda:nIndex:= 2
                   ::oCbxTipoAdenda:Refresh()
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
           ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
           ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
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
              ::oBV_Generico:lEnabled:= .T.
              ::oED_Periocidad:lEnabled:= .T.
              ::oED_NumeroDeMes:lEnabled:=.T.
              ::oED_YearGenerico:lEnabled:=.T.
              ::oED_YearGenerico:Value:= Year( Date() )
              ::oED_NumeroDeMes:Value:= StrZero( Month( Date() ), 2 )
           ELSE
             ::oED_Periocidad:value:= "01"
             ::oED_YearGenerico:Value:= Year( Date() )
             ::oED_NumeroDeMes:Value:= StrZero( Month( Date() ), 2 )
             ::oBV_Generico:lEnabled:= .F.
           ENDIF
           IF oSender:value == "DLI931201MI9"
              ::oCbxTipoAdenda:nIndex:= 2
              ::oCbxTipoAdenda:Refresh()
           ENDIF
           RETURN .T.
        ELSE
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RFC:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                ENDIF
               :oFolderClientes:nIndex:= 1
               :lClienteSIA:= .F.
               :lVieneDeSIA:= .F.
                :oBtnBuscar:Click()
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveCliente:Value:= :cID_Cliente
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
                   IF ::oSQLClientes:RecCount()>0
                       ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                       ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                       ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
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
                      ::oBV_Generico:lEnabled:= .T.
                      ::oED_Periocidad:lEnabled:= .T.
                      ::oED_NumeroDeMes:lEnabled:=.T.
                      ::oED_YearGenerico:lEnabled:=.T.
                     ::oED_YearGenerico:Value:= Year( Date() )
                     ::oED_NumeroDeMes:Value:= StrZero( Month( Date() ), 2 )
                   ELSE
                     ::oED_Periocidad:value:= "01"
                     ::oED_YearGenerico:Value:= Year( Date() )
                     ::oED_NumeroDeMes:Value:= StrZero( Month( Date() ), 2 )
                     ::oBV_Generico:lEnabled:= .F.
                   ENDIF
                   IF oSender:value == "DLI931201MI9"
                      ::oCbxTipoAdenda:nIndex:= 2
                      ::oCbxTipoAdenda:Refresh()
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
  IF oSender:value == "DLI931201MI9"
     ::oCbxTipoAdenda:nIndex:= 2
     ::oCbxTipoAdenda:Refresh()
  ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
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
     AvisoGrande("No existe el USO de CFDI en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_UsoCFDI:Value:= oSQLUsoCFDI:nombre_usocfdi

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormFacturaRozep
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
METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormFacturaRozep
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
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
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
METHOD ModImprimir( oSender ) CLASS TFormFacturaRozep
   LOCAL cFileXML,cDirPDF,cMES_ANIO,cFilePDF

   IF ::oBrwFacturasMod:oDataSet:RecCount() > 0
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
METHOD PrinterCFDI_Carta( oSender, oNextCtl ) CLASS TFormFacturaRozep
  LOCAL hPes
//------------------------------------------------------------------------------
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

  cFilePDF:= cDirPDF + "\" + AllTrim(::oSQLEmpresas:nif) + AllTrim(::oSQLHistorico:folio_factura) + ".PDF"
  cFileQR := cDirXML + "\" + AllTrim(::oSQLEmpresas:nif) + AllTrim(::oSQLHistorico:folio_factura) + ".BMP"

  IF ::oSQLHistorico:uuid!=NIL
     IF !Empty(::oSQLHistorico:uuid)
        cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
                    "?id=" + AllTrim(::oSQLHistorico:uuid) + ;
                    "&re=" + AllTrim(oSQLEmpresas:nif)         + ;
                    "&rr=" + ALLTRIM(::oSQLHistorico:rfc_cliente)  + ;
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
     oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi.fr3" )
  ELSE
     oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi.fr3" )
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

  IF ! HB_FileExists( Application:cDirectory + "sumatrapdf.exe" )
      nError:= wapi_ShellExecute( 0, 'open', cFilePDF, , 0, 0 )
      IF nError=0
         WITH OBJECT TFormViewPDF():New(Self)
              :cFilePDF:= cFilePDF
              :nShowMode:= smMAXIMIZE
              :ShowModal()
         END WITH
      ENDIF
  ENDIF

  RETURN NIL

//------------------------------------------------------------------------------
METHOD PrinterCFDI_Rollo( oSender, oNextCtl ) CLASS TFormFacturaRozep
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
            AllTrim(::oSQLHistorico:folio_factura) + ".BMP"
  cCadenaQR:= ""
  IF ::oSQLHistorico:uuid!=NIL .AND. !Empty( ::oSQLHistorico:uuid )
     cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
                 "?id=" + AllTrim(::oSQLHistorico:uuid) + ;
                 "&re=" + AllTrim(oSQLEmpresas:nif)         + ;
                 "&rr=" + ALLTRIM(::oSQLHistorico:rfc_cliente)  + ;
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
METHOD ED_SubTotalPagoExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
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
METHOD BtnCambiarFechaClick( oSender ) CLASS TFormFacturaRozep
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

METHOD BtnCheckBoxClick( oSender ) CLASS TFormFacturaRozep
   LOCAL cSQLQuery, aClientes

   oSender:lPushed := !oSender:lPushed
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
   ELSE
      ::oED_RFC:Value:= Space( 20 )
   ENDIF
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormFacturaRozep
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
METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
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
METHOD ED_MetodoDePagoBtnClick( oSender, Value ) CLASS TFormFacturaRozep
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
METHOD ED_MetodoDePagoExit( oSender, oNextCtl ) CLASS TFormFacturaRozep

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
  ELSEIF oSender:value=="PPD"
     ::oNE_MetodoDePago:Value:= "Pago en parcialidades o diferido"
  ELSE
     AvisoGrande("No existe el metódo de pago en el catalog del SAT" )
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_TipoDeImpuestoBtnClick( oSender, Value ) CLASS TFormFacturaRozep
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
METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl ) CLASS TFormFacturaRozep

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
METHOD ED_DiasCreditoExit( oSender, oNextCtl ) CLASS TFormFacturaRozep

   IF oSender:value > 0
      ::oNE_FechaPago:Value := ::oED_FechaFactura:Value + oSender:value
   ELSE
      ::oNE_FechaPago:Value := Date()
   ENDIF
   IF ::oED_RFC:Value=="XAXX010101000"
      ::oED_Periocidad:SetFocus(.T.)
      ::oED_NumeroDeMes:Value:= StrZero( Month( ::oED_FechaFactura:Value ), 2 )
      ::oED_YearGenerico:Value:= Year( ::oED_FechaFactura:Value )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIPagosBtnClick( oSender, Value ) CLASS TFormFacturaRozep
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
METHOD ED_RegimenPagosBtnClick( oSender, Value ) CLASS TFormFacturaRozep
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
METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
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
     AvisoGrande("No existe el USO de CFDI en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_NombreUsoPagos:Value:= oSQLUsoCFDI:nombre_usocfdi

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenPagosExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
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
METHOD CbxFormaPagoGlobalChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaRozep
   oSender:cargo:= SubStr( oSender:aItems[nIndex], 2, 2 )
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFormaPagoGlobalExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
   oSender:cargo:= SubStr( oSender:aItems[oSender:nIndex], 2, 2 )
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxMetodoPagoExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxDetalleFoliosChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaRozep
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
METHOD CbxIVAChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaRozep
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
METHOD ED_FechaNotasVentaExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
   ::oBtnOkFacturaGlobal:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnExcelClick( oSender ) CLASS TFormFacturaRozep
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
METHOD ED_RfcPagosExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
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
               :oFolderClientes:nIndex:= 1
               :lClienteSIA:= .F.
               :lVieneDeSIA:= .F.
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
            :oFolderClientes:nIndex:= 1
            :lClienteSIA:= .F.
            :lVieneDeSIA:= .F.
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
               :oFolderClientes:nIndex:= 1
               :lClienteSIA:= .F.
               :lVieneDeSIA:= .F.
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
METHOD BtnNotasItemClick( oSender ) CLASS TFormFacturaRozep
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
METHOD ED_IVAExit( oSender, oNextCtl ) CLASS TFormFacturaRozep

   IF ::oED_RFC:Value=="XAXX010101000"
      ::oED_Periocidad:SetFocus(.T.)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD PDF_ConFolio( oSender ) CLASS TFormFacturaRozep

   ::Generar_PDF(77,.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD Generar_PDF_SinFolio( oSender ) CLASS TFormFacturaRozep
   ::Generar_PDF(55,.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaRozep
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
    cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
                 "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
                 "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                 "master.por_cancelar='S' ORDER BY master.folio_factura"
 ELSE
    IF nIndex==4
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
    ELSE
       cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico AS master " + ;
                    "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente WHERE " + ;
                    "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                    "master.fecha_factura>='" + cFechaUno + "' AND " + ;
                    "master.fecha_factura<='" + cFechaDos + "' AND " +  ;
                    "master.estatus='P' ORDER BY master.folio_factura"
    ENDIF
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

METHOD BtnNewClick( oSender ) CLASS TFormFacturaRozep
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

METHOD BtnBrowseItems( oSender ) CLASS TFormFacturaRozep
   /*
   WITH OBJECT TFormItemsDetalle():New( Self )
      :ShowModal()
   END WITH
   */
RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnDelClick( oSender ) CLASS TFormFacturaRozep

   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF
   ::oSQLDetalle:Delete()
   ::CalculaTotal(.T.)

RETURN NIL

//------------------------------------------------------------------------------

METHOD BtnNotasClick( oSender ) CLASS TFormFacturaRozep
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
METHOD BtnComplementoINEClick( oSender ) CLASS TFormFacturaRozep
   WITH OBJECT TFormINE()
        :cID_FACTURA:= IF( ValType(::oNE_FolioFactura:Value)="N",;
                           AllTrim(Str(::oNE_FolioFactura:Value)), ;
                           AllTrim(::oNE_FolioFactura:Value) )
        :New()
        :ShowModal()
   END WITH
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDRsClick( oSender ) CLASS TFormFacturaRozep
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
METHOD GB_AceptarClick( oSender ) CLASS TFormFacturaRozep
   LOCAL cSQLQuery,oSQLCliente,cNotas,cNumeroMes,cPeriocidad,cNumeroAnio,cTipoCFDI
   LOCAL nn,dFechaPedido,cFolioPedido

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

   IF ::oED_RFC:Value=="XAXX010101000"
      cTipoCFDI:= "Global"
   ENDIF

   IF ::oGB_Aceptar:Cargo=="EditRecord"
      IF ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Cancel()
      ENDIF
      // Un solo Edit/Update sobre la factura que se edita, con su version actual de
      // la base y los totales recalculados del detalle ya grabado.
      IF !Empty( ::cFolioCaptura ) .AND. ;
         !PosicionarFacturaRozep( Self, ::cFolioCaptura, ::dFechaCaptura )
         AvisoGrande( "No se pudo localizar la factura " + ::cFolioCaptura + " en la lista." + CRLF + ;
                  "No se grabó. Vuelva a dar Aceptar.", "CFDI 4.0" )
         RETURN .F.
      ENDIF
      ::oSQLHistorico:RefreshCurrent()
      ::CalculaTotal( .F. )
      ::oSQLHistorico:Edit()
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:ESTATUS:= "P"
      ::oSQLHistorico:SEND_EMAIL:= "N"
      ::oSQLHistorico:VIGENTE:= "S"
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      // Publico en general con o sin acento en la U.
      IF At( "PUBLICO EN GENERAL", Upper( ::oNE_NombreCliente:cText ) ) > 0 .OR. ;
         At( "PÚBLICO EN GENERAL", Upper( ::oNE_NombreCliente:cText ) ) > 0
         ::oSQLHistorico:TIPO_CFDI:= "Global"
         ::oSQLHistorico:TIPO_FACTURA:= "Global"
      ELSE
         ::oSQLHistorico:TIPO_FACTURA:= "Clientes"
         // tipo_cfdi se queda en Normal: Editar_Factura solo abre Normal, Global y Pagos.
      ENDIF
      ::oSQLHistorico:TIPO_CONSUMO:= "No Aplica"
      ::oSQLHistorico:FACTURA_DELDIA:= "No Aplica"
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
      IF ::oED_Periocidad:Value!=NIL .AND. !Empty(::oED_Periocidad:Value)
         ::oSQLHistorico:periocidad:= ::oED_Periocidad:Value
      ELSE
         ::oSQLHistorico:periocidad:= ""
      ENDIF
      IF ::oED_NumeroDeMes:Value!=NIL .AND. !Empty(::oED_NumeroDeMes:Value)
         ::oSQLHistorico:numero_mes:= ::oED_NumeroDeMes:Value
      ELSE
         ::oSQLHistorico:numero_mes:= ""
      ENDIF
      IF ::oED_YearGenerico:Value!=NIL .AND. !Empty(::oED_YearGenerico:Value)
         ::oSQLHistorico:numero_anio:= ::oED_YearGenerico:Value
      ELSE
         ::oSQLHistorico:numero_anio:= Year(Date())
      ENDIF
      ::oSQLHistorico:fecha_pago   := ::oNE_FechaPago:value
      ::oSQLHistorico:dias_credito := ::oED_DiasCredito:value
      ::oSQLHistorico:iva_porciento:= ::oED_IVA:Value
      // La adenda se graba como esta en pantalla (se reinicia al cambiar de cliente).
      ::oSQLHistorico:tipo_adenda:= IF( ::oCbxTipoAdenda:nIndex==2, "Liverpool", "Ninguna" )
      // Totales y cliente en el mismo Update (antes los grababa CalculaTotal por fuera).
      ::oSQLHistorico:sumatoria := ::oNE_Sumatoria:Value
      ::oSQLHistorico:iva       := ::oNE_ImporteIVA:Value
      ::oSQLHistorico:total     := ::oNE_TotalGeneral:Value
      ::oSQLHistorico:descuentos:= ::oNE_ImporteDescuento:Value
      IF !Empty( ::oED_RFC:Value )
         ::oSQLHistorico:rfc_cliente:= ::oED_RFC:Value
      ENDIF
      IF !Empty( ::oNE_ClaveCliente:Value )
         ::oSQLHistorico:id_cliente := ::oNE_ClaveCliente:Value
      ENDIF
      IF !Empty( ::oNE_NombreCliente:Value )
         ::oSQLHistorico:nom_cliente:= ::oNE_NombreCliente:Value
      ENDIF
      IF ! CandadoUUID( ::oSQLHistorico )   // no grabar sobre un CFDI timbrado (NC B00048125, 24-dic-2026)
         RETURN .F.
      ENDIF
      IF !::oSQLHistorico:Update()
         AvisoGrande( "No fue posible grabar la factura " + AllTrim( ::oSQLHistorico:folio_factura ) + "." + CRLF + ;
                  "La factura sigue abierta: revise y vuelva a dar Aceptar.", "CFDI 4.0" )
         RETURN .F.
      ENDIF
   ENDIF

   // Solo con la adenda Liverpool marcada: con otro cliente la orden capturada antes
   // no debe volver a poner tipo_adenda='Liverpool'.
   IF ::oCbxTipoAdenda:nIndex==2 .AND. ;
      !Empty( ::oED_NumeroOrden:Value) .and. !Empty(::oED_FechaOrden:Value)
      TEXT INTO cSQLQuery
         UPDATE facturas_historico SET
         tipo_adenda=?, numero_orden=?, fecha_orden=?, numero_recibo=?, fecha_recibo=?
         WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
      ENDTEXT
      FOR nn:= 1 TO Len( ::oBrwPedidosFolios:aArrayData )
          dFechaPedido:= ::oBrwPedidosFolios:aArrayData[nn,1]
          cFolioPedido:= ::oBrwPedidosFolios:aArrayData[nn,2]
      NEXT

      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                  "Liverpool", ;
                  ::oED_NumeroOrden:Value, ;
                  DToS(::oED_FechaOrden:Value),;
                  ::oED_NumeroRecibo:Value,;
                  DToS(::oED_FechaRecibo:Value ),;
                  ::oNE_FolioFactura:Value,;
                  DToS(::oED_FechaFactura:Value),;
                  AppData:cIDCompany )

      AppData:oMySQLMain:Execute( cSQLQuery )

   ENDIF

   ::oSQLHistorico:Refresh()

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
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )
   ::oBrwFacturasMod:SetFocus(.T.)
   ::oBrwFacturasMod:GoRight()
   ::oBrwFacturasMod:GoLeft()
   ::oGB_Aceptar:Cargo:= ""
   ::cFolioCaptura:= ""
   ::dFechaCaptura:= NIL
   ::oTimerCount:Enable()   // termino la captura: el panel vuelve a actualizarse

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormFacturaRozep
   LOCAL lEditando

   lEditando:= ::oGB_Aceptar:Cargo=="EditRecord"
   ::oGB_Aceptar:Cargo:= ""
   ::oFolderPage2:lEnabled:= .F.
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   // El detalle importado o borrado durante la edicion ya esta en la base, pero sus
   // totales no (se graban en Aceptar). Grabarlos con el cliente original de la factura.
   IF lEditando .AND. !Empty( ::cFolioCaptura ) .AND. ;
      PosicionarFacturaRozep( Self, ::cFolioCaptura, ::dFechaCaptura )
      ::oSQLHistorico:RefreshCurrent()
      ::oED_RFC:Value          := ::oSQLHistorico:rfc_cliente
      ::oNE_ClaveCliente:Value := ::oSQLHistorico:id_cliente
      ::oNE_NombreCliente:Value:= ::oSQLHistorico:nom_cliente
      ::CalculaTotal( .T. )
   ENDIF
   ::cFolioCaptura:= ""
   ::dFechaCaptura:= NIL
   ::oTabCtrl:nIndex := 1
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   ::oFolderPage2:lEnabled  := .F.
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   ::oBrwFacturasMod:SetFocus(.T.)
   ::oBrwFacturasMod:GoRight()
   ::oTimerCount:Enable()   // termino la captura: el panel vuelve a actualizarse

RETURN NIL

//------------------------------------------------------------------------------

METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormFacturaRozep

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------

METHOD ED_PeriocidadBtnClick( oSender, Value ) CLASS TFormFacturaRozep
  LOCAL cSQLQuery,oCata,oSQLTabla,nn,aPeriocidad

  aPeriocidad:= { "01 Diario", ;
                  "02 Semanal", ;
                  "03 Quincenal", ;
                  "04 Mensual",;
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
            :nLen := 30
       END WITH
       :Open()
       FOR nn:= 1 TO 5
          :AddNew()
          :id_periodo:= Left( aPeriocidad[nn], 2 )
          :nombre_periodo:= SubStr( aPeriocidad[nn], 4 )
          :Update()
       NEXT
       :GoTop()
   END WITH

  oCata:= TFormHelpTablas():New( Self )
  oCata:cTableName:=  "TIPOS_IVA"
  oCata:cText:= "Tipos de periocidad"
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
            :nWidth     := 150
            :oDataField := "nombre_periodo"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla:Clone()
  END
  oCata:nLeft+=150
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_Periocidad:Value:= oCata:cID_Codigo
     ::oNE_Periocidad:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_PeriocidadExit( oSender, oNextCtl ) CLASS TFormFacturaRozep

  IF oSender:value=="01"
     ::oNE_Periocidad:Value:= "Diario"
  ELSEIF oSender:value=="02"
     ::oNE_Periocidad:Value:= "Semanal"
  ELSEIF oSender:value=="03"
     ::oNE_Periocidad:Value:= "Quincenal"
  ELSEIF oSender:value=="04"
     ::oNE_Periocidad:Value:= "Mensual"
  ELSEIF oSender:value=="05"
     ::oNE_Periocidad:Value:= "Bimestral"
  ELSE
     IF ( oNextCtl == ::oCbxTipoComprobante  ) .OR. ;
        ( oNextCtl == ::oED_FechaFactura    ) .OR. ;
        ( oNextCtl == ::oED_RFC ) .OR. ;
        ( oNextCtl == ::oED_FormaDePago ) .OR. ;
        ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
        ( oNextCtl == ::oED_UsoCFDI ) .OR. ;
        ( oNextCtl == ::oED_Regimen ) .OR. ;
        ( oNextCtl == ::oED_CondicionPago ) .OR. ;
        ( oNextCtl == ::oED_IVA ) .OR. ;
        ( oNextCtl == ::oED_DiasCredito ) .OR. ;
        ( oNextCtl == ::oED_Descuento ) .OR. ;
        ( oNextCtl == ::oED_Periocidad ) .OR. ;
        ( oNextCtl == ::oED_TipoDeImpuesto )
         RETURN .T.
     ELSE
        AvisoGrande("No existe el tipo de Periocidad" )
        RETURN .F.
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_NumeroDeMesExit( oSender, oNextCtl ) CLASS TFormFacturaRozep

  IF oSender:value=="01"
     ::oNE_NumeroDeMes:Value:= "Enero"
  ELSEIF oSender:value=="02"
     ::oNE_NumeroDeMes:Value:= "Febrero"
  ELSEIF oSender:value=="03"
     ::oNE_NumeroDeMes:Value:= "Marzo"
  ELSEIF oSender:value=="04"
     ::oNE_NumeroDeMes:Value:= "Abril"
  ELSEIF oSender:value=="05"
     ::oNE_NumeroDeMes:Value:= "Mayo"
  ELSEIF oSender:value=="06"
     ::oNE_NumeroDeMes:Value:= "Junio"
  ELSEIF oSender:value=="07"
     ::oNE_NumeroDeMes:Value:= "Julio"
  ELSEIF oSender:value=="08"
     ::oNE_NumeroDeMes:Value:= "Agosto"
  ELSEIF oSender:value=="09"
     ::oNE_NumeroDeMes:Value:= "Septiembre"
  ELSEIF oSender:value=="10"
     ::oNE_Periocidad:Value:= "Octubre"
  ELSEIF oSender:value=="11"
     ::oNE_NumeroDeMes:Value:= "Noviembre"
  ELSEIF oSender:value=="12"
     ::oNE_NumeroDeMes:Value:= "Diciembre"
  ELSE
     IF ( oNextCtl == ::oCbxTipoComprobante  ) .OR. ;
        ( oNextCtl == ::oED_FechaFactura    ) .OR. ;
        ( oNextCtl == ::oED_RFC ) .OR. ;
        ( oNextCtl == ::oED_FormaDePago ) .OR. ;
        ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
        ( oNextCtl == ::oED_UsoCFDI ) .OR. ;
        ( oNextCtl == ::oED_Regimen ) .OR. ;
        ( oNextCtl == ::oED_CondicionPago ) .OR. ;
        ( oNextCtl == ::oED_IVA ) .OR. ;
        ( oNextCtl == ::oED_DiasCredito ) .OR. ;
        ( oNextCtl == ::oED_Descuento ) .OR. ;
        ( oNextCtl == ::oED_Periocidad ) .OR. ;
        ( oNextCtl == ::oED_TipoDeImpuesto )
         RETURN .T.
     ELSE
        AvisoGrande("No existe el MES!" )
        RETURN .F.
     ENDIF
  ENDIF

RETURN Nil


//------------------------------------------------------------------------------
METHOD ED_NumeroDeMesBtnClick( oSender, Value ) CLASS TFormFacturaRozep
  LOCAL cSQLQuery,oCata,oSQLTabla,nn,aMeses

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

   WITH OBJECT oSQLTabla:= TMemDataSet():New( Self )
       :lAbortOnErrors:= .F.
       :lDisplayErrors:= .T.
       :lReadOnly:= .F.
       :Create()
       WITH OBJECT :AddField( "id_mes" )
            :cType:= "C"
            :nLen := 3
       END WITH
       WITH OBJECT :AddField( "nombre_mes" )
            :cType:= "C"
            :nLen := 30
       END WITH
       :Open()
       FOR nn:= 1 TO 12
          :AddNew()
          :id_mes:= Left( aMeses[nn], 2 )
          :nombre_mes:= SubStr( aMeses[nn], 4 )
          :Update()
       NEXT
       :GoTop()
   END WITH

  oCata:= TFormHelpTablas():New( Self )
  oCata:cTableName:=  "TIPOS_IVA"
  oCata:cText:= "Meses del año"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_mes"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 150
            :oDataField := "nombre_mes"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla:Clone()
  END
  oCata:nLeft+=150
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_NumeroDeMes:Value:= oCata:cID_Codigo
     ::oNE_NumeroDeMes:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_YearGenericoExit( oSender, oNextCtl ) CLASS TFormFacturaRozep

  IF ( oNextCtl == ::oCbxTipoComprobante  ) .OR. ;
     ( oNextCtl == ::oED_FechaFactura    ) .OR. ;
     ( oNextCtl == ::oED_RFC ) .OR. ;
     ( oNextCtl == ::oED_FormaDePago ) .OR. ;
     ( oNextCtl == ::oED_MetodoDePago ) .OR. ;
     ( oNextCtl == ::oED_UsoCFDI ) .OR. ;
     ( oNextCtl == ::oED_Regimen ) .OR. ;
     ( oNextCtl == ::oED_CondicionPago ) .OR. ;
     ( oNextCtl == ::oED_IVA ) .OR. ;
     ( oNextCtl == ::oED_DiasCredito ) .OR. ;
     ( oNextCtl == ::oED_Descuento ) .OR. ;
     ( oNextCtl == ::oED_Periocidad ) .OR. ;
     ( oNextCtl == ::oED_NumeroDeMes ) .OR. ;
     ( oNextCtl == ::oED_YearGenerico ) .OR. ;
     ( oNextCtl == ::oED_TipoDeImpuesto )
      RETURN .T.
  ENDIF

   IF !::lAddChg .AND. ::lEditarFactura
      ::oBtnAddItem:SetFocus(.t.)
      ::oBtnAddItem:Click()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddItemClick( oSender ) CLASS TFormFacturaRozep
   LOCAL cFolio

   IF At("P", ::oED_FolioPedidos:Value )==0
      cFolio:= "P"+StrZero( Val(::oED_FolioPedidos:Value),6)
   ELSE
      cFolio:= AllTrim(::oED_FolioPedidos:Value)
   ENDIF

   WITH OBJECT ::oBrwPedidosFolios
      :AddRow( { ::oDE_FechaPedidos:Value, cFolio } )
      :Refresh( .t. )
      :GoBottom()
      :SetFocus()
   END WITH
   ::oDE_FechaPedidos:Value:= CTOD( "" )
   ::oED_FolioPedidos:Value:= ""
   ::oDE_FechaPedidos:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelItemClick( oSender ) CLASS TFormFacturaRozep

   IF ::oBrwPedidosFolios:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF

  ::oBrwPedidosFolios:DelRow()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImportarPedidosClick( oSender ) CLASS TFormFacturaRozep
   LOCAL cSQLQuery,oSQLPedidos,oSQLDetalle,cFolio,aCLientes,oEmpresa,lExecutar
   LOCAL nFolioFactura,nLastFolio,aLastFolios,nLen,aFolios,cSerieFactura,nn
   LOCAL cFolioFactura,dFechaFactura
   LOCAL nRenOk,nRenFallo

   IF Len( ::oBrwPedidosFolios:aArrayData ) == 0
      RETURN .F.
   ENDIF
   // Factura que se esta capturando, no el registro actual de la lista (puede moverse).
   cFolioFactura:= IF( HB_ISCHAR( ::cFolioCaptura ), ::cFolioCaptura, "" )
   dFechaFactura:= ::dFechaCaptura
   // Encabezado creado por la captura manual de renglones (BrwDetallePartidas):
   // deja su folio en oNE_FolioFactura:Cargo y la fecha es la de la pantalla.
   IF Empty( cFolioFactura ) .AND. !::oSQLHistorico:lOnAppend() .AND. ;
      HB_ISCHAR( ::oNE_FolioFactura:Cargo ) .AND. !Empty( ::oNE_FolioFactura:Cargo ) .AND. ;
      ValType( ::oED_FechaFactura:Value ) == "D"
      cFolioFactura:= AllTrim( ::oNE_FolioFactura:Cargo )
      dFechaFactura:= ::oED_FechaFactura:Value
      ::cFolioCaptura:= cFolioFactura
      ::dFechaCaptura:= dFechaFactura
   ENDIF
   nRenOk:= 0 ; nRenFallo:= 0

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

   FOR nn:= 1 TO Len( ::oBrwPedidosFolios:aArrayData )

       cSQLQuery:= "SELECT * FROM pedidos_historico WHERE "+;
                   "id_empresa='"+ AppData:cIDCompany + "' and "+;
                   "fecha_pedido='" + DToS(::oBrwPedidosFolios:aArrayData[nn,1])+ "' and "+ ;
                   "folio_pedido='" + AllTrim(::oBrwPedidosFolios:aArrayData[nn,2]) + "'"
       oSQLPedidos:= AppData:oMySQLMain:Query( cSQLQuery )
       oSQLPedidos:nCursorLocation:= adUseClient
       oSQLPedidos:nCursorType:= adOpenDynamic
       oSQLPedidos:nLockType:= adLockOptimistic
       oSQLPedidos:Open()

       IF oSQLPedidos:RecCount()==0
          Wait_Off()
          AvisoGrande("No existe el Pedido Seleccionado"+CRLF+;
                  "Fecha: "+ DToC(::oBrwPedidosFolios:aArrayData[nn,1])+;
                  "  Folio: "+::oBrwPedidosFolios:aArrayData[nn,2], "CFDI 4.0")
          LOOP
       ENDIF
       cSQLQuery:= "SELECT * FROM pedidos_detalle WHERE "+;
                   "id_empresa='"+ AppData:cIDCompany + "' and "+;
                   "fecha_pedido='" + DToS(::oBrwPedidosFolios:aArrayData[nn,1])+ "' and "+ ;
                   "folio_pedido='" + ::oBrwPedidosFolios:aArrayData[nn,2] + "'"
       oSQLDetalle:= AppData:oMySQLMain:Query( cSQLQuery )
       oSQLDetalle:nCursorLocation:= adUseClient
       oSQLDetalle:nCursorType:= adOpenDynamic
       oSQLDetalle:nLockType:= adLockOptimistic
       oSQLDetalle:Open()

       WaitOnMeter("Importando Productos del Pedido: "+;
         AllTrim(::oBrwPedidosFolios:aArrayData[nn,2]),"Conectando..", oSQLDetalle:RecCount() )

       AppData:oWaitOnMeter:nValue:= 0

       cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
       oEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
       oEmpresa:nCursorLocation:= adUseClient
       oEmpresa:nCursorType:= adOpenDynamic
       oEmpresa:nLockType:= adLockOptimistic
       oEmpresa:Open()

       ::oSQLEmpresas:Refresh()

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
          ::oSQLHistorico:id_empresa:= AppData:cIDCompany

          IF !EMPTY(::oSQLEmpresas:serie_factura) .AND. ::oSQLEmpresas:serie_factura1!=NIL
             ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                             StrZero(nFolioFactura,6)
             ::oNE_FolioFactura:Cargo:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                             StrZero(nFolioFactura,6)
          ELSE
             ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,6)
             ::oNE_FolioFactura:Cargo:= StrZero(nFolioFactura,6)
          ENDIF

          ::oSQLHistorico:fecha_factura:= ::oED_FechaFactura:Value
          ::oSQLHistorico:hora_factura:= Time()
          ::oSQLHistorico:id_cliente := ::oNE_ClaveCliente:Value
          ::oSQLHistorico:rfc_cliente:= ::oED_RFC:Value
          ::oSQLHistorico:tipo_cfdi:= "Normal"
          ::oSQLHistorico:fecha_factura:= ::oED_FechaFactura:Value
          ::oSQLHistorico:estatus:= "P"
          ::oSQLHistorico:send_email:= "N"
          ::oSQLHistorico:vigente:= "S"
          ::oSQLHistorico:fecha_venta:= Date()
          ::oSQLHistorico:iva_porciento:= 0
          ::oSQLHistorico:iva:= 0

          IF ::oCbxTipoAdenda:nIndex==1
             ::oSQLHistorico:tipo_adenda:= "Ninguna"
          ELSE
             ::oSQLHistorico:tipo_adenda:= "Liverpool"
          ENDIF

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

          ::oSQLHistorico:USO_CFDI:= ::oED_UsoCFDI:Value
          ::oSQLHistorico:REGIMEN_RECEPTOR:= ::oED_Regimen:Value
          ::oSQLHistorico:forma_pago:= ::oED_FormaDePago:value
          ::oSQLHistorico:metodo_pago:= ::oED_MetodoDePago:value
          ::oSQLHistorico:tipo_impuesto:= ::oED_TipoDeImpuesto:value

          IF oSQLPedidos:FieldExist("numero_orden")
             IF oSQLPedidos:numero_orden!=NIL
                ::oSQLHistorico:numero_orden:= ::oED_NumeroOrden:Value
             ENDIF
          ENDIF

          IF oSQLPedidos:FieldExist("numero_recibo")
             IF oSQLPedidos:numero_recibo!=NIL
                ::oSQLHistorico:numero_recibo:= ::oED_NumeroRecibo:Value
             ENDIF
          ENDIF

          IF oSQLPedidos:FieldExist("fecha_orden")
             IF oSQLPedidos:fecha_orden!=NIL
                ::oSQLHistorico:fecha_orden:= ::oED_FechaOrden:Value
             ENDIF
          ENDIF

          IF oSQLPedidos:FieldExist("fecha_recibo")
             IF oSQLPedidos:fecha_recibo!=NIL
                ::oSQLHistorico:fecha_recibo:= ::oED_FechaRecibo:Value
             ENDIF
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
          // El folio y la fecha de la factura nueva se guardan ANTES del Update():
          // despues del Update() el dataset puede quedar en otro registro.
          cFolioFactura:= AllTrim( ::oSQLHistorico:folio_factura )
          dFechaFactura:= ::oSQLHistorico:fecha_factura
          IF ! CandadoUUID( ::oSQLHistorico )   // no grabar sobre un CFDI timbrado (NC B00048125, 24-dic-2026)
             RETURN .F.
          ENDIF
          IF !::oSQLHistorico:Update()
             Wait_Off()
             AvisoGrande( "No fue posible crear el encabezado de la factura " + cFolioFactura + "." + CRLF + ;
                      "No se importó ningún renglón.", "Importar pedidos" )
             RETURN .F.
          ENDIF
          ::cFolioCaptura:= cFolioFactura
          ::dFechaCaptura:= dFechaFactura
          IF !PosicionarFacturaRozep( Self, cFolioFactura, dFechaFactura )
             Wait_Off()
             AvisoGrande( "Se creó el encabezado de la factura " + cFolioFactura + ;
                      " (" + DToC( dFechaFactura ) + "), pero no se pudo localizar en la lista." + CRLF + ;
                      "No se importó ningún renglón, para no grabarlos en otra factura.", "Importar pedidos" )
             RETURN .F.
          ENDIF

      ENDIF // aqui
      IF Empty( cFolioFactura ) .OR. ValType( dFechaFactura ) != "D"
         Wait_Off()
         AvisoGrande( "No se sabe a qué factura importar los renglones." + CRLF + ;
                  "No se importó ningún renglón.", "Importar pedidos" )
         RETURN .F.
      ENDIF
      nFolioFactura:= cFolioFactura
      WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT * FROM facturas_detalle " + ;
                      "WHERE '0' ORDER BY id_empresa,folio_factura"
           :Close()
           :lOpen:= .T.
           IF !:lOpen
              Wait_Off()
              AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                       :cLastError, "Error de conexion.." )
              RETURN NIL
           ENDIF
      END WITH

      oSQLDetalle:GoTop()
      DO WHILE !oSQLDetalle:EOF()
         ++AppData:oWaitOnMeter:nValue

         ::oSQLDetalle:AddNew()
         ::oSQLDetalle:id_empresa:= AppData:cIDCompany
         ::oSQLDetalle:folio_factura:= cFolioFactura
         ::oSQLDetalle:fecha_factura:= dFechaFactura
         ::oSQLDetalle:id_item := oSQLDetalle:id_item
         ::oSQLDetalle:nom_item:= oSQLDetalle:nombre_item
         ::oSQLDetalle:descripcion_item:= oSQLDetalle:descripcion_item
         ::oSQLDetalle:unidad  := oSQLDetalle:unidad
         ::oSQLDetalle:unidad_sat:= oSQLDetalle:unidad_sat
         ::oSQLDetalle:clave_sat:= oSQLDetalle:clave_sat
         ::oSQLDetalle:tipo_iva:= oSQLDetalle:tipo_iva
         ::oSQLDetalle:cantidad:= oSQLDetalle:cantidad
         ::oSQLDetalle:precio  := oSQLDetalle:precio
         ::oSQLDetalle:precio_iva:= oSQLDetalle:precio_iva
         ::oSQLDetalle:precio_descto:= oSQLDetalle:precio_descto
         ::oSQLDetalle:descto1 := oSQLDetalle:descto1
         ::oSQLDetalle:descuento:= oSQLDetalle:descuento
         ::oSQLDetalle:subtotal:= oSQLDetalle:subtotal
         ::oSQLDetalle:subtotal_coniva:= oSQLDetalle:subtotal
         ::oSQLDetalle:iva_importe:= oSQLDetalle:iva_importe
         ::oSQLDetalle:total   := oSQLDetalle:total
         IF ::oSQLDetalle:Update()
            ++nRenOk
         ELSE
            ++nRenFallo
         ENDIF
         oSQLDetalle:Skip()
         ::oBrwDetalle:Refresh()
      ENDDO
      Wait_Off()
   NEXT
   oSQLDetalle:= NIL
   oEmpresa   := NIL
   oSQLPedidos:= NIL

   WITH OBJECT ::oSQLDetalle
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM facturas_detalle " + ;
                   "WHERE "+;
                   "id_empresa='"  + AppData:cIDCompany + "' and " + ;
                   "folio_factura='" + cFolioFactura + "' and "+;
                   "fecha_factura='" + DToS(dFechaFactura) + "' "+;
                   "ORDER BY id_empresa,folio_factura"
        :Close()
        :lOpen:= .T.
        IF !:lOpen
           Wait_Off()
           AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                    :cLastError, "Error de conexion.." )
           RETURN NIL
        ENDIF
   END WITH

   ::oSQLDetalle:Refresh()

   Wait_Off()
   IF nRenFallo > 0
      AvisoGrande( "No se pudieron grabar " + AllTrim( Str( nRenFallo ) ) + " renglones de los pedidos " + ;
               "en la factura " + cFolioFactura + "." + CRLF + ;
               "Se grabaron " + AllTrim( Str( nRenOk ) ) + ". Revise el detalle antes de timbrar.", "Importar pedidos" )
   ENDIF
   ::CalculaTotal(.T.)
   ::oBrwDetalle:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
// Deja oSQLHistorico en la factura cFolio/dFecha. Si no esta en el dataset (por
// ejemplo, su fecha queda fuera del filtro de la lista), amplia el filtro de
// fechas, vuelve a abrir la lista y la busca otra vez.
STATIC FUNCTION PosicionarFacturaRozep( oForm, cFolio, dFecha )
   LOCAL oDS, nVuelta

   oDS   := oForm:oSQLHistorico
   cFolio:= AllTrim( cFolio )
   FOR nVuelta:= 1 TO 2
      IF nVuelta == 2
         IF ValType( oForm:oED_FechaUnoFiltro:Value ) != "D" .OR. dFecha < oForm:oED_FechaUnoFiltro:Value
            oForm:oED_FechaUnoFiltro:Value:= dFecha
         ENDIF
         IF ValType( oForm:oED_FechaDosFiltro:Value ) != "D" .OR. dFecha > oForm:oED_FechaDosFiltro:Value
            oForm:oED_FechaDosFiltro:Value:= dFecha
         ENDIF
         WITH OBJECT oDS
              :oDataSource:= AppData:oMySQLMain
              :Close()
              :cSelect:= "SELECT " + oForm:ColsHistorico() + " FROM facturas_historico master " + ;
                         "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente "+;
                         "WHERE "+;
                         "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                         "master.fecha_factura>='" + DToS(oForm:oED_FechaUnoFiltro:Value) + "' AND " + ;
                         "master.fecha_factura<='" + DToS(oForm:oED_FechaDosFiltro:Value) + "' "+;
                         "ORDER BY master.fecha_factura,master.folio_factura"
              :lOpen := .T.
              IF !:lOpen
                 RETURN .F.
              ENDIF
         END WITH
      ENDIF
      IF AllTrim( hb_ValToStr( oDS:folio_factura ) ) == cFolio .AND. oDS:fecha_factura == dFecha
         RETURN .T.
      ENDIF
      oDS:GoTop()
      DO WHILE !oDS:Eof()
         IF AllTrim( hb_ValToStr( oDS:folio_factura ) ) == cFolio .AND. oDS:fecha_factura == dFecha
            RETURN .T.
         ENDIF
         oDS:Skip()
      ENDDO
   NEXT

RETURN .F.

//------------------------------------------------------------------------------
METHOD ED_FechaReciboExit( oSender, oNextCtl ) CLASS TFormFacturaRozep
  ::oBrwDetalle:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasModDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect ) CLASS TFormFacturaRozep

   SelectObject( hDC, ::oFont:Handle ) // selecciona font por defecto

   WITH OBJECT oCol
        ::oFontBrw:lBold:= .T.
        SelectObject( hDC, ::oFontBrw:Handle ) // cambio el font en casos especificos
   END WITH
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

METHOD BrwFacturasModContextMenu( oSender, nX, nY, oCol, nIndex ) CLASS TFormFacturaRozep

   oSender:Showpopupmenu( ::oPM_BrowseMain, nX, nY )

RETURN Nil

//------------------------------------------------------------------------------

METHOD BrwFacturasModChange( oSender, lRowChanged ) CLASS TFormFacturaRozep

   // En captura el timer queda apagado; ver TimerCountTimer.
   IF ::oFolderPage2:lEnabled
      RETURN Nil
   ENDIF

   IF ::oBrwFacturasMod:oDataSet:RecCount() == 1 .OR. lRowChanged
      ::oTimerCount:Enable()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnEjecutarClick( oSender ) CLASS TFormFacturaRozep

   // MEDICION TEMPORAL (ModMedicion.prg)
   MedirIni( "Rozep: cargar browse" )

   Wait_On("Ejcutando filtro de facturas emitidas..")
   WITH OBJECT ::oSQLHistorico
        :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico master " + ;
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
   // oSQLDetalle y oSQLItems son datasets vacios (WHERE 0): solo se reabren si no
   // estan abiertos, si otro metodo les cambio la consulta o si tienen renglones.
   // Cada apertura son 2 consultas (SHOW COLUMNS + SELECT).
   WITH OBJECT ::oSQLDetalle
      IF !( :lOpen .AND. :cSelect == "SELECT * FROM facturas_detalle WHERE 0 ORDER BY folio_factura" .AND. :RecCount() == 0 )
        :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY folio_factura"
        :lOpen := .T.
        IF !:lOpen
           Wait_Off()
           AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
           :cLastError, "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
      ENDIF
   END WITH
   WITH OBJECT ::oSQLDetalleMain
      :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE '0'"
      :lOpen := .T.
      IF !:lOpen
         :Close()
      ENDIF
   END WITH
   WITH OBJECT ::oSQLItems
     IF !( :lOpen .AND. :cSelect == "SELECT * FROM cat_articulos WHERE '0'" .AND. :RecCount() == 0 )
       :Close()   // antes de oDataSource: si no, se reabre con la consulta anterior
       :oDataSource := AppData:oMySQLMain
       :cSelect:= "SELECT * FROM cat_articulos WHERE '0'"
       :lOpen := .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir el catalogo de Items", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
     ENDIF
   END WITH
   Wait_Off()
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )
   ::oBrwFacturasMod:SetFocus(.T.)

   // MEDICION TEMPORAL (ModMedicion.prg)
   MedirFin( "Rozep: cargar browse", "registros=" + hb_NToS( ::oSQLHistorico:RecCount() ) )

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnDoctosClick( oSender ) CLASS TFormFacturaRozep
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

METHOD BtnFilterFacturasClick( oSender ) CLASS TFormFacturaRozep
  LOCAL cSQLQuery

  cSQLQuery:=""
  WITH OBJECT TFormBuscarCliente():New(self)
       :oED_Clave:Value:= Space(20)
       :oED_NombreCliente:value:= Space(5)
       :RequestState()
       :ShowModal()
       IF :nModalResult == mrOK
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
          IF !EMPTY( ALLTRIM( :oED_UUID:value ) )
             IF LEN( cSQLQuery ) > 0
                cSQLQuery+= " AND uuid LIKE '%" + ALLTRIM(:oED_UUID:value) + "%'"
             ELSE
                cSQLQuery+= "SELECT * FROM facturas_historico WHERE uuid "+;
                            "LIKE '%" + ALLTRIM(:oED_UUID:value) + "%' "+;
                            "ORDER BY fecha_factura,folio_factura"
             ENDIF
          ENDIF
          IF :oRM_TipoFactura:nIndex> 0
             IF :oRM_TipoFactura:nIndex == 1
                cSQLQuery+= "SELECT * FROM facturas_historico WHERE tipo_comprobante='I' "+;
                             "ORDER BY fecha_factura,folio_factura"
             ELSEIF :oRM_TipoFactura:nIndex == 2
                cSQLQuery+= "SELECT * FROM facturas_historico WHERE tipo_comprobante='E' "+;
                             "ORDER BY fecha_factura,folio_factura"
             ELSEIF :oRM_TipoFactura:nIndex == 3
                cSQLQuery+= "SELECT * FROM facturas_historico WHERE tipo_comprobante='T' "+;
                             "ORDER BY fecha_factura,folio_factura"
             ELSEIF :oRM_TipoFactura:nIndex == 4
                cSQLQuery+= "SELECT * FROM facturas_historico WHERE tipo_comprobante='N' "+;
                             "ORDER BY fecha_factura,folio_factura"
             ELSEIF :oRM_TipoFactura:nIndex == 5
                cSQLQuery+= "SELECT * FROM facturas_historico WHERE tipo_comprobante='P' "+;
                             "ORDER BY fecha_factura,folio_factura"
             ELSEIF :oRM_TipoFactura:nIndex == 6
                cSQLQuery:= "SELECT " + ::ColsHistorico() + " FROM facturas_historico master " + ;
                            "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente "+;
                            "WHERE "+;
                            "master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                            "master.fecha_factura>='" + DToS(::oED_FechaUnoFiltro:Value) + "' AND " + ;
                            "master.fecha_factura<='" + DToS(::oED_FechaDosFiltro:Value) + "' "+;
                            "ORDER BY master.fecha_factura,master.folio_factura"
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

METHOD BtnEditDomicilioClick( oSender ) CLASS TFormFacturaRozep
   ::EditarDatosCliente()
RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnStatusCancelClick( oSender ) CLASS TFormFacturaRozep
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

METHOD BtnObservacionesClick( oSender ) CLASS TFormFacturaRozep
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
METHOD BtnObservacionesDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormFacturaRozep

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormDestroy( oSender ) CLASS TFormFacturaRozep

   ::oFontBrw:End()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDisenioClick( oSender ) CLASS TFormFacturaRozep
  LOCAL hPes
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,cFormaPago
  LOCAL cTotalLetras,cCadenaQR,cMes_Anio,cXML,nPos1,nPos2,cNoCertificado,cFileBMP
  LOCAL cLugarExpedicion,cDomiCliente,oSQLClientes,cNombreSuc,cRazonSuc,cFechaTimbrado
  LOCAL cFechaEmision,cDirPDF,cFilePDF,cDirXML,cFileQR,cFileXML,cRegimenReceptor,cTipoComprobante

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

  cFilePDF:= cDirPDF + "\" + AllTrim(::oSQLEmpresas:nif) + AllTrim(::oSQLHistorico:folio_factura) + ".PDF"
  cFileQR := cDirXML + "\" + AllTrim(::oSQLEmpresas:nif) + AllTrim(::oSQLHistorico:folio_factura) + ".BMP"

  IF ::oSQLHistorico:uuid!=NIL
     IF !Empty(::oSQLHistorico:uuid)
        cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
                    "?id=" + AllTrim(::oSQLHistorico:uuid) + ;
                    "&re=" + AllTrim(oSQLEmpresas:nif)         + ;
                    "&rr=" + ALLTRIM(::oSQLHistorico:rfc_cliente)  + ;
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
     oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-formato-isr.fr3" )
  ELSE
     oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-formato.fr3" )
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
METHOD ED_CondicionPagoBtnClick( oSender, Value ) CLASS TFormFacturaRozep

   WITH OBJECT TFormDescripItems():New()
      :oMEMO_Nombre:Value:= ::oED_CondicionPago:Value
      :oGroupBox2:Hide()
      :ShowModal()
      IF :nModalResult == mrOK
         ::oED_CondicionPago:Value:= AllTrim( :oMEMO_Nombre:Value )
         ::oLB_CondicionPago:cText:= AllTrim( :oMEMO_Nombre:Value )
      ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasModDblClick( oSender, nKeyFlags, oCol, nIndex ) CLASS TFormFacturaRozep

   ::Editar_Factura()

RETURN Nil

//------------------------------------------------------------------------------
