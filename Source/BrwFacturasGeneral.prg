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

CLASS TFormFacturaGeneral FROM TForm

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
   COMPONENT oNE_IVAsia
   COMPONENT oNE_TotalSIA
   COMPONENT oLabel141
   COMPONENT oED_FechaUnoFiltro
   COMPONENT oLabel314
   COMPONENT oED_FechaDosFiltro
   COMPONENT oBtnEjecutar
   COMPONENT oLabel362
   COMPONENT oLB_IVA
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
   COMPONENT oBtnStatusCancel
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
   COMPONENT oBV_Generico
   COMPONENT oBevel187
   COMPONENT oED_Periocidad
   COMPONENT oNE_Periocidad
   COMPONENT oBevel188
   COMPONENT oED_NumeroDeMes
   COMPONENT oNE_NumeroDeMes
   COMPONENT oBevel183
   COMPONENT oED_YearGenerico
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
   COMPONENT oLabel434
   COMPONENT oLabel435
   COMPONENT oLabel436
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
   COMPONENT oLabel357
   COMPONENT oLabel445
   COMPONENT oNE_RazonSocial
   COMPONENT oLabel446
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
   COMPONENT oBtnDecimales
   COMPONENT oLB_CondicionPago
   COMPONENT oBtnDisenio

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
   METHOD Timbrar_XML( oSender )
   METHOD Cancelar_CFDI( oSender )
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
   METHOD ImportarVentas(oSender)
   METHOD GrabarVentas(oSender)
   METHOD ImportarTotal(oSender)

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
   METHOD BtnAddDRClick( oSender )
   METHOD EditarComplementoPago( oSender )
   METHOD BtnDelDRClick( oSender )
   METHOD OpenFolders( oSender )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD BtnEjecutarClick( oSender )
   METHOD ModImprimir( oSender )
   METHOD PrinterCFDI_Carta()
   METHOD PrinterCFDI_Rollo()
   METHOD BtnDoctosClick( oSender )
   METHOD CrearComplementoPago( oSender )
   METHOD ED_SubTotalPagoExit( oSender, oNextCtl )
   METHOD BtnCambiarFechaClick( oSender )
   METHOD BtnCheckBoxClick( oSender )

   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD ED_RegimenExit( oSender, oNextCtl )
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
   METHOD ED_FechaNotasVentaExit( oSender, oNextCtl )
   METHOD ED_RfcPagosExit( oSender, oNextCtl )
   METHOD ED_PeriocidadBtnClick( oSender, Value )
   METHOD ED_PeriocidadExit( oSender, oNextCtl )
   METHOD ED_NumeroDeMesExit( oSender, oNextCtl )
   METHOD ED_NumeroDeMesBtnClick( oSender, Value )
   METHOD ED_YearGenericoExit( oSender, oNextCtl )
   METHOD ED_FolioVentaExit( oSender, oNextCtl )
   METHOD ED_DiasCreditoExit( oSender, oNextCtl )

   METHOD CbxFormaPagoGlobalChange( oSender, nIndex, nOldIndex )
   METHOD CbxFormaPagoGlobalExit( oSender, oNextCtl )
   METHOD CbxMetodoPagoExit( oSender, oNextCtl )
   METHOD CbxDetalleFoliosChange( oSender, nIndex, nOldIndex )
   METHOD CbxIVAChange( oSender, nIndex, nOldIndex )

   METHOD BtnVentasDelDiaClick( oSender )
   METHOD BtnExcelClick( oSender )
   METHOD BtnFilterFacturasClick( oSender )
   METHOD BtnEditDomicilioClick( oSender )
   METHOD PDF_ConFolio( oSender )
   METHOD BtnStatusCancelClick( oSender )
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
   METHOD BtnImportarVentaClick( oSender )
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
   METHOD BtnDecimalesClick( oSender )
   METHOD BrwFacturasModDblClick( oSender, nKeyFlags, oCol, nIndex )
   METHOD BtnFechaHoraClick( oSender )
   METHOD BtnDisenioClick( oSender )

ENDCLASS

#include "BrwFacturasGeneral.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturaGeneral
  LOCAL nTop,nLeft,nWidth,nHeight,nEle,oSQLPagos,cFechaUno,cFechaDos,aFacturas,aFacs
  LOCAL dFecha,dFechaUno,dFechaDos,aMeses,nMes,nMesActual,cMes,cSQLQuery,aYears, nPos
  LOCAL cID_Caja,aCajas,nLenCajas,nn,aMenus,aFormasPago,cField,cDataType,nValor,cFieldName
  LOCAL aTablesName,lFoundTable

  ::nContadoRec:= 0
  AppData:oMySqlMain:lAllowProcessMessages := .F.

  ::oFontBrw:= TFont():Create( "Consolas", 12, 0, 600 )

  WaitOnMeter("Actualizando las estructuras de las tablas del sistema..","Conectando..", 29 )

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='tipo_relacion_cfdi' AND "+;
              "TABLE_NAME='det_complemento_pagos' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)

  IF cField==NIL
     cSQLQuery:= "ALTER TABLE det_complemento_pagos "+ ;
                 "ADD COLUMN tipo_relacion_cfdi VARCHAR(2) DEFAULT NULL AFTER num_parcialidad"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  lFoundTable:= .F.
  cSQLQuery:= "select table_name from INFORMATION_SCHEMA.TABLES "+ ;
              "where TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  aTablesName:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  FOR nn:= 1 TO Len( aTablesName )
      IF aTablesName[nn,1]== "cat_empleados"
         lFoundTable:= .T.
      ENDIF
  NEXT nn

  IF !lFoundTable
     ++Appdata:oWaitOnMeter:nValue    // 1
     TEXT INTO cSQLQuery
       CREATE TABLE IF NOT EXISTS cat_empleados (
         id_empresa VARCHAR(5) NOT NULL COLLATE 'utf8mb3_spanish_ci',
         id_empleado VARCHAR(10) NOT NULL COLLATE 'utf8mb3_spanish_ci',
         nombre_empleado VARCHAR(100) NOT NULL COLLATE 'utf8mb3_spanish_ci',
         calle VARCHAR(100) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         no_interior VARCHAR(10) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         no_exterior VARCHAR(10) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         colonia VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         cod_pos VARCHAR(5) NULL DEFAULT '0' COLLATE 'utf8mb3_spanish_ci',
         localidad VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         municipio VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         estado VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         pais VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         zona VARCHAR(20) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         telefono VARCHAR(25) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         celular VARCHAR(25) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         contacto VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         referencia VARCHAR(60) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         plazo_credito INT(11) NULL DEFAULT '0',
         descuento INT(11) NULL DEFAULT '0',
         limite INT(11) NULL DEFAULT '0',
         precio VARCHAR(1) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         email VARCHAR(80) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         ultima_compra DATE NULL DEFAULT NULL,
         total_compra INT(11) NULL DEFAULT '0',
         ultimo_pedido DATE NULL DEFAULT NULL,
         rfc VARCHAR(20) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         curp VARCHAR(30) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
         comision DECIMAL(15,3) NULL DEFAULT '0.000',
         comision_ventas DECIMAL(15,3) NULL DEFAULT '0.000',
         haber_mensual DECIMAL(15,3) NULL DEFAULT '0.000',
         saldo_actual DECIMAL(15,3) NULL DEFAULT '0.000',
         PRIMARY KEY (id_empleado)
       ) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci ROW_FORMAT=DYNAMIC;
     ENDTEXT

     IF ! AppData:oMySQLMain:Execute( cSQLQuery )
        MsgStop( AppData:oMySQLMain:LastError )
     ENDIF
  ENDIF

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue    // 1
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='id_vendedor' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)

  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN id_vendedor VARCHAR(10) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER id_cliente"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue    // 1
  cSQLQuery:= "SELECT DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE "+;
              "COLUMN_NAME='cadena_original' AND TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField!="text"
     cSQLQuery:= "ALTER TABLE facturas_historico MODIFY COLUMN cadena_original LONGTEXT"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue   // 2
  cSQLQuery:= "SELECT DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE "+;
              "COLUMN_NAME='cadena_timbre' AND TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField!="text"
     cSQLQuery:= "ALTER TABLE facturas_historico MODIFY COLUMN cadena_timbre LONGTEXT"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue   // 3
  cSQLQuery:= "SELECT DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE "+;
              "COLUMN_NAME='xml_pac' AND TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField!="mediumblob"
     cSQLQuery:= "ALTER TABLE facturas_historico MODIFY COLUMN xml_pac MEDIUMBLOB"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue   // 4
  cSQLQuery:= "SELECT data_type FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='retener_iva' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField=="tinyint"
     cSQLQuery:= "ALTER TABLE facturas_historico MODIFY retener_iva DECIMAL(13,3)"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 5
  cSQLQuery:= "SELECT data_type FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='retener_isr' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField=="tinyint"
     cSQLQuery:= "ALTER TABLE facturas_historico MODIFY retener_isr DECIMAL(13,3)"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 6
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 7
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 8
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 9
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 10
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 10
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 11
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 12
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 13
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 14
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 15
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 16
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 17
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 18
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 19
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 20
  cSQLQuery:= "SELECT NUMERIC_SCALE FROM INFORMATION_SCHEMA.COLUMNS WHERE "+;
              "COLUMN_NAME='cantidad' AND TABLE_NAME='facturas_detalle' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  nValor:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF nValor==2
     cSQLQuery:= "ALTER TABLE facturas_detalle "+;
                 "MODIFY COLUMN cantidad DECIMAL(12,3)"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 21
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 22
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 23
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 24
  cSQLQuery:= "SELECT DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE "+ ;
              "COLUMN_NAME='numero_anio' AND TABLE_NAME='facturas_historico'"
  cDataType:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cDataType!=NIL
     IF Upper(cDataType)=="VARCHAR"
        // cSQLQuery:= "ALTER TABLE facturas_historico MODIFY COLUMN numero_anio INT"
        // AppData:oMySQLMain:Execute( cSQLQuery )
     ENDIF
  ENDIF

//------------------------------------------------------------------------------
  // ++Appdata:oWaitOnMeter:nValue  // 25
  // cSQLQuery:= "DELETE FROM facturas_historico WHERE folio_factura=''"
  // AppData:oMySQLMain:Execute(cSQLQuery)
  // cSQLQuery:= "DELETE FROM facturas_historico WHERE column_name IS NULL"

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 26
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

//------------------------------------------------------------------------------
  ++Appdata:oWaitOnMeter:nValue  // 27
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
   Wait_Off()

//------------------------------------------------------------------------------
  ++AppData:oWaitOnMeter:nValue  // 28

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
METHOD FormClose( oSender, lClose ) CLASS TFormFacturaGeneral

   ::oSQLHistorico:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()

   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()
   // ::oParent:oBV_ToolBar:lEnabled:= .T.
   // ::oParent:oBV_ToolBar:Show()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturaGeneral

   ::oBtnEjecutar:Click()
   Wait_Off()
   ::oBrwFacturasMod:GoBottom()
   ::oBrwFacturasMod:SetFocus(.T.)

   ::oBrwDetalleMain:oFooter:oFont:= TFont():Create( "Consolas",10, 1, 580 )

   ::oTimerCount:lEnabled := .T.

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarComplementoPago( oSender ) CLASS TFormFacturaGeneral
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
METHOD AddFactura() CLASS TFormFacturaGeneral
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
   IF AllTrim(::oSQLEmpresas:NIF)=="MOEL950228RS9"
      ::oED_CondicionPago:Value := "CREDITO"
   ELSE
      ::oED_CondicionPago:Value := "CONTADO"
   ENDIF
   ::oGB_Aceptar:Cargo:= "AddRecord"

   ::oBV_Generico:lEnabled:= .F.

   ::oED_RFC:Value:= Space(20)
   ::oED_FormaDePago:value:= ""
   ::oED_MetodoDePago:Value:= "PUE"
   ::oED_TipoDeImpuesto:Value:= "002"
   ::oCbxTipoComprobante:nIndex:= 1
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
METHOD Editar_Factura( oSender ) CLASS TFormFacturaGeneral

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
      IF ( ::oSQLHistorico:tipo_factura=="Cliente" .OR. ;
           ::oSQLHistorico:tipo_factura=="Clientes" .OR. ;
           ::oSQLHistorico:tipo_factura=="Normal" )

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
         ::Generar_PDF(77,.T.)
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormFacturaGeneral
  LOCAL aDetalle,nSubTotal,nIVA,nTotal,nImporteIVA,lTieneIVA,lMasIVA, nPerIVA
  LOCAL cSQLQuery,aSQLQuery,aClientes,nLenItems,aFormasPago,nn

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
  ::oED_FechaFactura:Value := ::oSQLHistorico:FECHA_FACTURA
  ::oED_DiasCredito:Value  := ::oSQLHistorico:DIAS_CREDITO
  ::oNE_FechaPago:Value    := ::oSQLHistorico:FECHA_PAGO
  ::oED_Vendedor:Value     := ::oSQLHistorico:ID_VENDEDOR
  ::oED_Periocidad:Value   := ::oSQLHistorico:PERIOCIDAD
  ::oED_NumeroDeMes:Value  := ::oSQLHistorico:numero_mes
  ::oED_YearGenerico:Value := ::oSQLHistorico:numero_anio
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
            MsgStop( "ERROR: No es posible abrir archivo de artículos de la facturas", "Error de conexion.." )
            RETURN .F.
         ENDIF
      ENDIF
   END WITH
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
   ::oED_FechaVenta:lEnabled:= .F.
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

   ::oGB_Aceptar:Cargo:= "EditRecord"

   IF ::oCbxTipoComprobante:nIndex==0
      MsgStop( "ES NECESARIO QUE SELECCIONES EL TIPO DE CFDI o COMPROBANTE..","OreganoGourmet")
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
METHOD AddFacturaGlobal( oSender ) CLASS TFormFacturaGeneral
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
METHOD EditFacturaGlobal( oSender ) CLASS TFormFacturaGeneral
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
METHOD ModFiltraFacturas( oSender ) CLASS TFormFacturaGeneral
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
METHOD RellenaCliente() CLASS TFormFacturaGeneral

  ::lRfcOk:= .T.

  RETURN .T.

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormFacturaGeneral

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

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditRecord() CLASS TFormFacturaGeneral
RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormFacturaGeneral

   ::Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormFacturaGeneral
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
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormFacturaGeneral

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormFacturaGeneral

   IF ::oSQLHistorico:estatus == "C"
      IF MsgYesNo( "DESEA VOLVER ACTIVAR LA FACTURA?", "CANCELACION" )
         ::oSQLHistorico:Edit()
         ::oSQLHistorico:estatus := "A"
         ::oSQLHistorico:Update()
         ::oBrwFacturasMod:RefreshCurrent()
      ENDIF
   ELSE
      IF MsgYesNo( "DESEA CANCELAR LA FACTURA?", "CANCELACION" )
         ::oSQLHistorico:Edit()
         ::oSQLHistorico:estatus := "C"
         ::oSQLHistorico:Update()
         ::oBrwFacturasMod:RefreshCurrent()
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormFacturaGeneral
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
METHOD Timbrar_XML( oSender ) CLASS TFormFacturaGeneral

   ::Timbrar_vs40()

RETURN NIL

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormFacturaGeneral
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
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturaGeneral
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explorer", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturaGeneral
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   ShellExecute(, "explorer", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturaGeneral
   LOCAL cMes_Anio,cDirXML,cFileXML,cDirPDF,cFilePDF,nCorreo,aCorreos,nCuantos,nRecNo
   LOCAL lEnviado,cCorreos,oClientes,cSQLQuery,cBodyEmail,xValor,cCorreoSeleccionado
   LOCAL cCorreoEnviado,Handle,cXMLBody

   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      MsgStop("ES NECESARIO TIMBRAR LA FACTURA ANTES DE ENVIAR POR CORREO..","OreganoGourmet,")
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
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormFacturaGeneral

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD ReCalcularIVA( oSender ) CLASS TFormFacturaGeneral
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
METHOD Cancelar_CFDI( oSender ) CLASS TFormFacturaGeneral
  LOCAL cAcuse, cUUID, cSQLQuery

  // Cancelacion ante el SAT con VirtualXML, igual que BrwFacturasSIA (OreganoCancelar.prg).
  // Solo se marca cancelada si el SAT confirma (202). Si queda pendiente de aceptacion
  // del receptor (201), la factura sigue vigente y se puede volver a cancelar despues.
  IF ValType( ::oSQLHistorico:uuid ) != "C" .OR. At( "-", ::oSQLHistorico:uuid ) == 0
     RETURN NIL
  ENDIF
  cUUID := AllTrim( ::oSQLHistorico:uuid )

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
     MsgBoxOG( "Factura", "La Cancelación del CFDI " + cUUID + CRLF + cAcuse, "CANCELACIÓN EXITOSA!",,, .F. )
     ::oSQLHistorico:RefreshCurrent()
     ::oBrwFacturasMod:Refresh()
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturaGeneral

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         // MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CambiarTotales( oSender ) CLASS TFormFacturaGeneral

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
METHOD Generar_PDF(nConFolio,lOpenPDF) CLASS TFormFacturaGeneral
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
METHOD GenerarPDFtoEmail() CLASS TFormFacturaGeneral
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
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral

RETURN NIL

//------------------------------------------------------------------------------
METHOD BV_SiaPedidosCheckState( oSender ) CLASS TFormFacturaGeneral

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
METHOD CbxTipoComprobanteExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral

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
METHOD BrwFacturasColumn3GetData( oSender, Value, nImage ) CLASS TFormFacturaGeneral
   DO CASE
      CASE Value == "S"; nImage := 6; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormFacturaGeneral
  LOCAL nSuma, nSubTotal, nDescuentos, nIva, nTotal, aItems, aDetalle, cQuery, nTotFlete, nIvaFlete
  LOCAL nFactorFlete, nFactorUtilidad, nCostoReal, nPrecioSugerido, nUtilidad
  LOCAL oSQLPagos,cSQLQuery,nTotalSinIVA,nTotalIVA,nTotalISR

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
  ::oFolderPage2:lEnabled:= .F.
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

  nTotal:= 0
  nTotalSinIVA:= 0
  nTotalIVA:= 0
  nTotalISR:= 0

  IF oSQLPagos:RecCount() > 0
     DO WHILE !oSQLPagos:EoF()

        nTotal       += oSQLPagos:importe_pago
        nTotalSinIVA += oSQLPagos:subtotal_iva
        nTotalIVA    += oSQLPagos:iva_retenido
        nTotalISR    += oSQLPagos:subtotal_isr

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

  IF !::oToolBar:lEnabled
     ::oToolBar:lEnabled := .T.
  ENDIF

  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage3:lEnabled:= .F.
  ::oFolderPage4:lEnabled:= .F.
  ::oFolderPage8:lEnabled:= .T.
  ::oTabCtrl:nIndex:= 1

  ::oSQLHistorico:Refresh()
  ::oBrwFacturasMod:Refresh()
  ::oBrwFacturasMod:SetFocus(.T.)

  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerCountTimer( oSender ) CLASS TFormFacturaGeneral
   LOCAL cSQLQuery,nRecs,dFechaUno,dFechaDos,cFechaUno,cFechaDos,nResult,aPagos,aDocs
   LOCAL nIva,nSumatoria,nImporteIVA,nSubTotal,nDescuentos,lActualizar,nISR
   LOCAL nImporte,nImporteConDescto

   ::oTimerCount:Stop()
   IF ::oBrwFacturasMod:oDataSet:RecCount()=0
      RETURN NIL   // impor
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
         :Skip()
      ENDDO
      :RestoreState(.T.)
   END WITH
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

   IF ::oSQLHistorico:METODO_PAGO!=NIL
      IF !Empty(::oSQLHistorico:METODO_PAGO)
      ENDIF
   ENDIF

   ::oBrwDetalleMain:aCols[6]:cFooter := Transform( nSumatoria, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[7]:cFooter := Transform( nDescuentos, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[8]:cFooter := Transform( nISR, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[9]:cFooter := Transform( nImporteIVA, "9,999,999.99" )
   ::oBrwDetalleMain:aCols[11]:cFooter:= Transform( nSubTotal, "9,999,999.99" )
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

RETURN NIL

//------------------------------------------------------------------------------
METHOD TimerHoraFacturaTimer( oSender ) CLASS TFormFacturaGeneral
   ::oNE_HoraFactura:Value:= Time()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage ) CLASS TFormFacturaGeneral

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormFacturaGeneral
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]>0
     IF !::oBrwNotasDeVenta:IsMultipleEdit() .and. !lCanceled
         ::oBrwNotasDeVenta:SetValue( 6, Value )
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit ) CLASS TFormFacturaGeneral
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]=0
     RETURN .F.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturaGeneral
   IF nKey== VK_DELETE
      ::oBrwNotasDeVenta:Delete()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD ImportarVentas( aSales ) CLASS TFormFacturaGeneral
   LOCAL cCaja, nRemision, cQuery, nn, nLenArray,aPartidas,nRec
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
   nRec:= 0
   ::oDbfRemisionD:OrdSetFocus(1)
   ::oDbfRemisionM:OrdSetFocus(3)
   IF ::oDbfRemisionM:Seek( cCaja + Str( nRemision, 7 ) )
      IF ::oDbfFacturaD:Seek( cCaja + Str( nRemision, 7) )
         ::oDbfRemisionM:Edit()
         ::oDbfRemisionM:factura:= "S"
         ::oDbfRemisionM:Update()
         DO WHILE ::oDbfFacturaD:CLA_CAJA + Str(::oDbfFacturaD:NFOLIO,7) == ;
                  ::oDbfRemisionM:CLA_CAJA + Str(::oDbfRemisionM:NFOLIO,7)
            ::GrabarVentas()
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
METHOD GrabarVentas() CLASS TFormFacturaGeneral
   LOCAL cSQLQuery, aClientes, nIVA, nImporte, nFolioFactura, nPrecioDescto
   LOCAL nPrecioItem, nImporteDescto, nSubTotDescto, nPrecioIVA, nDescuento, cTipoDeIVA
   LOCAL nTotalConIVA, nTotalSinIVA, nLastFolio, aFolios, aLastFolios, nLen, nn
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA,nCostoReal,nImporteIVA
   LOCAL nSubTotal,nISRporRetener,nSubTotalISR,nRetenISR,nImportePartida

   Wait_On("Grabando datos en sistema..", "Oregano, Software")
   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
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
      ::oSQLHistorico:estatus    := "P"
      ::oSQLHistorico:send_email := "N"
      ::oSQLHistorico:vigente    := "S"
      IF ::oED_RFC:Value=="XAXX010101000"
         ::oSQLHistorico:tipo_cfdi:= "Global"
      ELSE
         ::oSQLHistorico:tipo_cfdi:= "Normal"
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
      ::oSQLHistorico:forma_pago      := ::oED_FormaDePago:Value
      ::oSQLHistorico:metodo_pago     := ::oED_MetodoDePago:Value
      ::oSQLHistorico:tipo_impuesto   := ::oED_TipoDeImpuesto:Value
      ::oSQLHistorico:uso_cfdi        := ::oED_UsoCFDI:Value
      ::oSQLHistorico:regimen_receptor:= ::oED_Regimen:Value
      ::oSQLHistorico:condiciones_pago:= ::oED_CondicionPago:Value
      IF Empty(::oED_Periocidad:Value) .OR. ::oED_Periocidad:Value==NIL
         ::oED_Periocidad:Value:= '00'
      ENDIF
      IF Empty(::oED_NumeroDeMes:Value) .OR. ::oED_NumeroDeMes:Value==NIL
         ::oED_NumeroDeMes:Value:= StrZero( Month(Date()), 2 )
      ENDIF
      IF Empty(::oED_YearGenerico:Value) .OR. ::oED_YearGenerico:Value==NIL
         ::oED_YearGenerico:Value:= StrZero( Year(Date()), 4 )
      ENDIF
      ::oSQLHistorico:periocidad      := ::oED_Periocidad:Value
      ::oSQLHistorico:numero_mes      := ::oED_NumeroDeMes:Value
      ::oSQLHistorico:numero_anio     := ::oED_YearGenerico:Value
      IF Empty(::oNE_FechaPago:Value) .OR. ::oNE_FechaPago:Value==NIL
         ::oSQLHistorico:fecha_pago   := Date()
      ELSE
         ::oSQLHistorico:fecha_pago   := ::oNE_FechaPago:Value
      ENDIF
      ::oSQLHistorico:dias_credito := ::oED_DiasCredito:value
      ::oSQLHistorico:id_vendedor  := ::oED_Vendedor:value
      ::oSQLHistorico:iva_porciento:= ::oED_IVA:Value

      IF !::lAddOther
         ::oSQLHistorico:fecha_venta := ::oDbfRemisionM:FECHA
         ::oSQLHistorico:total_venta := ::oDbfRemisionM:TOTAL
         ::oSQLHistorico:clave_caja  := ::oDbfRemisionM:CLA_CAJA
         ::oSQLHistorico:sumatoria   := ::oDbfRemisionM:SUBTOTAL
         ::oSQLHistorico:iva         := ::oDbfRemisionM:IVA
         ::oSQLHistorico:descuentos  := ::oDbfRemisionM:TDESCTO
         ::oSQLHistorico:total       := ::oDbfRemisionM:TOTAL
         IF ::oDbfRemisionM:FieldExist("ISR")
            IF ::oDbfRemisionM:ISR>0
               ::oSQLHistorico:isr_retenido:= ::oDbfRemisionM:ISR
               ::oSQLHistorico:retener_isr := 0.0125
            ENDIF
         ENDIF
         IF ::oDbfRemisionM:FieldExist("REMISION")
            ::oSQLHistorico:folio_venta:= AllTrim(Str(::oDbfRemisionM:REMISION))
         ELSE
            ::oSQLHistorico:folio_venta:= AllTrim(Str( ::oDbfRemisionM:NFOLIO))
         ENDIF
      ELSE
         ::oSQLHistorico:sumatoria += ::oDbfRemisionM:SUBTOTAL
         ::oSQLHistorico:iva       += ::oDbfRemisionM:IVA
         ::oSQLHistorico:descuentos+= ::oDbfRemisionM:TDESCTO
         ::oSQLHistorico:total     += ::oDbfRemisionM:TOTAL
         IF ::oDbfRemisionM:FieldExist("ISR")
            IF ::oDbfRemisionM:ISR>0
               ::oSQLHistorico:isr_retenido:= ::oDbfRemisionM:ISR
               ::oSQLHistorico:retener_isr := 0.0125
            ENDIF
         ENDIF
         IF ::oDbfRemisionM:FieldExist("REMISION")
            ::oSQLHistorico:folio_venta+= "-"+AllTrim(Str(::oDbfRemisionM:REMISION))
         ELSE
            ::oSQLHistorico:folio_venta+= "-"+AllTrim(Str( ::oDbfRemisionM:NFOLIO))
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
      ::oSQLHistorico:Update()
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
   ::oSQLDetalle:id_empresa   := AppData:cIDCompany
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
   ::oSQLDetalle:clave_sat := ::oDbfFacturaD:clave_sat
   ::oSQLDetalle:unidad    := ::oDbfFacturaD:UNIDAD
   ::oSQLDetalle:cantidad  := ::oDbfFacturaD:CANTIDAD
   ::oSQLDetalle:precio    := ::oDbfFacturaD:PRECIO

   ::oSQLDetalle:precio_descto:= 0.00 // ::oDbfFacturaD:PRECIO_DES
   ::oSQLDetalle:descto1:= 0.00 // ::oDbfFacturaD:DESCTO_POR
   ::oSQLDetalle:descuento:= ::oDbfFacturaD:DESCTO
   ::oSQLDetalle:subtotal_descuentos:= ::oDbfFacturaD:IMPOR_IVA

   IF ::oDbfFacturaD:FieldExist("ISR")
      IF ::oDbfFacturaD:ISR>0
         ::oSQLDetalle:retener_isr:=  0.0125
         ::oSQLDetalle:isr_retenido:= ::oDbfFacturaD:ISR
      ENDIF
   ENDIF
   IF ::oDbfFacturaD:EXENTO=="S"
      ::oSQLDetalle:tipo_iva       := "Sin IVA"
      ::oSQLDetalle:precio_iva     := ::oDbfFacturaD:PRECIO
      ::oSQLDetalle:subtotal_coniva:= 0
      ::oSQLDetalle:iva_importe    := 0
      ::oSQLDetalle:iva_porciento  := 0
      ::oSQLDetalle:subtotal       := ::oDbfFacturaD:SUBTOTAL
      ::oSQLDetalle:total          := ::oDbfFacturaD:IMPORTE
   ELSE
      ::oSQLDetalle:tipo_iva       := "IVA Incluido"
      ::oSQLDetalle:precio_iva     := ::oDbfFacturaD:PRECIO
      ::oSQLDetalle:subtotal_coniva:= ::oDbfFacturaD:IMPOR_IVA
      ::oSQLDetalle:iva_importe    := ::oDbfFacturaD:IVA_IMPORT
      ::oSQLDetalle:iva_porciento  := ::oDbfFacturaD:IVA_PORCEN
      ::oSQLDetalle:total          := ::oDbfFacturaD:IMPORTE
      ::oSQLDetalle:subtotal       := ::oDbfFacturaD:SUBTOTAL
   ENDIF

   ::oSQLDetalle:Update()
   ::oSQLItems:Close()
   ::oBtnImportarVenta:Cargo:= .T.

   ::oNE_Sumatoria:Value       += ::oDbfFacturaD:SUBTOTAL
   ::oNE_ImporteDescuento:Value+= ::oDbfFacturaD:DESCTO
   ::oNE_SubDescuento:Value    += (::oDbfFacturaD:SUBTOTAL-::oDbfFacturaD:DESCTO)

   IF ::oDbfFacturaD:EXENTO=="S"
   ELSE
      ::oNE_ImporteIVA:Value+= ::oDbfFacturaD:IVA_IMPORT
   ENDIF
   ::oNE_SubIVA:Value:= 0
   ::oNE_TotalGeneral:Value+= ::oDbfFacturaD:IMPORTE

   RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormFacturaGeneral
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
            ::oNE_SubTotalSIA:Value+= :cantidad * :precio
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
METHOD ImportarTotal( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
METHOD CopyFolioFactura() CLASS TFormFacturaGeneral

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:folio_factura )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormFacturaGeneral

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:uuid )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormFacturaGeneral

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:rfc_cliente )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearComplementoPago() CLASS TFormFacturaGeneral

  IF ::oSQLHistorico:tipo_comprobante=="P"
     MsgStop( "LA FACTURA SELECCIONADA, NO CORRESPONDE PARA APLICAR COMPLENTO DE PAGOS..", "CFDI 4.0")
     RETURN .F.
  ENDIF
  ::oBrwFacturasMod:cargo:= ::oSQLHistorico:folio_factura
  ::AddFacturaPagos(444)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormFacturaGeneral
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

  ::oED_RfcPagos:Value:= ::oSQLHistorico:rfc_cliente
  ::oED_RegimenPagos:Value:= ::oSQLHistorico:regimen_receptor
  ::oNE_FolioFacturaPagos:Value := ::oSQLEmpresas:fol_facturas + 1
  ::oNE_ComprobantePagos:Value:= "<P>  Pagos"
  ::oNE_HoraFacturaPagos:Value:= Time()
  ::oED_FechaCfdiPagos:SetFocus(.T.)

 RETURN NIL


//------------------------------------------------------------------------------
METHOD EditarFechaHora() CLASS TFormFacturaGeneral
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
METHOD EditarDatosCliente() CLASS TFormFacturaGeneral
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
             MsgStop( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
             :Close()
             RETURN NIL
          ENDIF
      END WITH
      IF ::oSQLClientes:RecCount()>0
         IF ::oSQLClientes:nif == "XAXX010101000"
            cTipoCFDI   := "Global"
            cTipoFactura:= "Global"
         ELSE
            cTipoCFDI   := "Normal"
            cTipoFactura:= "Clientes"
         ENDIF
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
METHOD BtnUndoGlobalClick( oSender ) CLASS TFormFacturaGeneral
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
METHOD BtnGrabarFacturaGlobalClick( oSender ) CLASS TFormFacturaGeneral
  LOCAL oEmpresa,cSQLQuery,lNuevo,nFolioFactura,nIVA,nLastFolio,nLen,aLastFolios,aFolios
  LOCAL cNombre,nPosCrlf,nCuantasVentas,nVenta,nTotFacturado,cTipoSoftware,nErrorCode
  LOCAL cFileVentas,cMES_ANIO ,cDirXML,cFilePropinas,nn,nLenArray,lNuevaFacturaGlobal,oSQLFacturaGlobal
  LOCAL cNumeroMes,cPeriocidad,cFormaPago

  lNuevo:= .F. // ymwepzrrzkadtyfb
  IF ::oRM_Ventas:nIndex==0
     MsgStop( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO DE LAS <NOTAS>")
     ::oRM_Ventas:SetFocus(.T.)
     RETURN .F.
  ENDIF
  IF ::oCbxFormaPagoGlobal:nIndex== 0 .AND. ::oCbxFormaPagoGlobal:Cargo=="00"
     MsgStop( "ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO")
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
	oSQLFacturaGlobal:condiciones_pago:= "CONTADO"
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
         :lDisplayErrors:= .T.
         IF !:lOpen
            Wait_Off()
            MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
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
METHOD RM_VentasChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaGeneral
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
  aTotales:= {0,0,0,0,0,0}
  ::oBrwNotasDeVenta:Refresh(.T.)
  nLenArray:= Len(::oBrwNotasDeVenta:aArrayData)

  FOR nn:= 1 TO nLenArray
      aTotales[1]+= ::oBrwNotasDeVenta:aArrayData[nn,4]  // Efectivo
      aTotales[2]+= ::oBrwNotasDeVenta:aArrayData[nn,5]  // Tarjetas
      aTotales[3]+= ::oBrwNotasDeVenta:aArrayData[nn,6]  // Subtotal
      aTotales[4]+= ::oBrwNotasDeVenta:aArrayData[nn,7]  // Descuentos
      aTotales[5]+= ::oBrwNotasDeVenta:aArrayData[nn,8]  // IVA
      aTotales[6]+= ::oBrwNotasDeVenta:aArrayData[nn,9]  // TOTAL


      ::oBrwNotasDeVenta:aCols[2]:cFooter := "Totales-:"
      ::oBrwNotasDeVenta:aCols[4]:cFooter := Transform( aTotales[1],"999,999.99")
      ::oBrwNotasDeVenta:aCols[5]:cFooter := Transform( aTotales[2],"999,999.99")
      ::oBrwNotasDeVenta:aCols[6]:cFooter := Transform( aTotales[3],"999,999.99")
      ::oBrwNotasDeVenta:aCols[7]:cFooter := Transform( aTotales[4],"999,999.99")
      ::oBrwNotasDeVenta:aCols[8]:cFooter := Transform( aTotales[5],"999,999.99")
      ::oBrwNotasDeVenta:aCols[9]:cFooter := Transform( aTotales[6],"999,999.99")

      ::oNE_SubTGlobalSIA:Value += ::oBrwNotasDeVenta:aArrayData[nn,6]
      ::oNE_IvaGlobalSIA:Value  += ::oBrwNotasDeVenta:aArrayData[nn,8]
      ::oNE_TotalGlobalSIA:Value+= ::oBrwNotasDeVenta:aArrayData[nn,9]

      ::oNE_ImporteSAT:Value:= ::oNE_TotalGlobalSIA:Value // - ::oNE_DesctoGlobalSIA:Value

  NEXT nn
  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CalculaTotalGlobal( lGrabarTotales ) CLASS TFormFacturaGeneral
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
METHOD BtnAddDRClick( oSender ) CLASS TFormFacturaGeneral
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
       :oNE_RFC:Value:= ::oED_RfcPagos:Value
       :oNE_NombreCliente:Value:= ::oNoEdit9:Value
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
METHOD BtnDelDRClick( oSender ) CLASS TFormFacturaGeneral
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
METHOD OpenFolders( oSender ) CLASS TFormFacturaGeneral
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
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturaGeneral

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
         ::oNE_ClaveCliente:Value:= :cID_Cliente
         ::oNE_RazonSocial:Value:= :cNOM_Cliente
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
  LOCAL cSQLQuery,aClientes,cRFC,cChar,nLenRFC,nMes,nDia,nn,cHTML

  aClientes:= {}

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
                   ::oBV_Generico:lEnabled:= .T.
                   ::oNE_RazonSocial:lEnabled:= .T.
                   ::oNE_RazonSocial:nClrPane:= clWindow
                   ::oNE_RazonSocial:nClrText:= 0xC40000
                   ::oNE_RazonSocial:SetFocus(.T.)
                ELSE
                  ::oED_Periocidad:value:= "01"
                  ::oED_YearGenerico:Value:= 2023
                  ::oED_NumeroDeMes:Value:= StrZero( Month( Date() ), 2 )
                  ::oBV_Generico:lEnabled:= .F.
                ENDIF
                RETURN .T.
             ENDIF
          END WITH
     ELSE
        IF ::oSQLClientes:RecCount()==1
           oSender:SetFocus()
           oSender:lFocused:= .F.
           oSender:Refresh()
           ::lRfcOk:= .T.
           ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
           ::oNE_RazonSocial:Value:= ::oSQLClientes:nombre_cliente
           ::oLBE_NombreCliente:cText:= cHTML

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
           IF ::oED_TipoDeImpuesto:value=="001"
              ::oNE_TipoDeImpuesto:Value:= "ISR"
           ELSEIF ::oED_TipoDeImpuesto:value=="002"
              ::oNE_TipoDeImpuesto:Value:= "IVA"
           ELSEIF ::oED_TipoDeImpuesto:value=="003"
              ::oNE_TipoDeImpuesto:Value:= "IEPS"
           ENDIF
           IF oSender:value=="XAXX010101000"
              ::oBV_Generico:lEnabled:= .T.
              ::oNE_RazonSocial:lEnabled:= .T.
              ::oNE_RazonSocial:nClrPane:= clWindow
              ::oNE_RazonSocial:nClrText:= 0xC40000
              ::oNE_RazonSocial:SetFocus(.T.)
           ELSE
             ::oED_Periocidad:value:= "01"
             ::oED_YearGenerico:Value:= 2023
             ::oED_NumeroDeMes:Value:= StrZero( Month( Date() ), 2 )
             ::oBV_Generico:lEnabled:= .F.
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
                      ::oNE_RazonSocial:Value:= ::oSQLClientes:nombre_cliente
                      ::oLBE_NombreCliente:cText:= cHTML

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
                   MsgStop( "3 " + ::oNE_RazonSocial:Value )
                   IF oSender:value=="XAXX010101000"
                      ::oBV_Generico:lEnabled:= .T.
                      ::oNE_RazonSocial:lEnabled:= .T.
                      ::oNE_RazonSocial:nClrPane:= clWindow
                      ::oNE_RazonSocial:nClrText:= 0xC40000
                      ::oNE_RazonSocial:SetFocus(.T.)
                   ELSE
                     ::oED_Periocidad:value:= "01"
                     ::oED_YearGenerico:Value:= 2023
                     ::oED_NumeroDeMes:Value:= StrZero( Month( Date() ), 2 )
                     ::oBV_Generico:lEnabled:= .F.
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
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormFacturaGeneral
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
METHOD BtnEjecutarClick( oSender ) CLASS TFormFacturaGeneral

   Wait_On("Ejcutando filtro de facturas emitidas..")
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
   Wait_Off()
   ::oBrwFacturasMod:PostMsg( WM_SETFOCUS )
   ::oBrwFacturasMod:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormFacturaGeneral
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
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
METHOD ModImprimir( oSender ) CLASS TFormFacturaGeneral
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
METHOD PrinterCFDI_Carta( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
  Wait_Off()

  oFR:DoExport("PDFExport")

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
METHOD PrinterCFDI_Rollo( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
METHOD BtnDoctosClick( oSender ) CLASS TFormFacturaGeneral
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
METHOD ED_SubTotalPagoExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
METHOD BtnCambiarFechaClick( oSender ) CLASS TFormFacturaGeneral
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
METHOD BtnCheckBoxClick( oSender ) CLASS TFormFacturaGeneral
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
      cSQLQuery := "SELECT nombre_cliente FROM cat_clientes WHERE "+;
                   "nif='" + AllTrim(::oED_RFC:value) + "'"
      ::oNE_RazonSocial:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery )
      IF ::oNE_RazonSocial:Value==NIL
         ::oNE_RazonSocial:Value:= "PUBLICO EN GENERAL"
      ENDIF
   ELSE
      ::oED_RFC:Value:= Space( 20 )
      ::oBtnImportarVenta:lEnabled := .F.
   ENDIF
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormFacturaGeneral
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
METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
METHOD ED_MetodoDePagoBtnClick( oSender, Value ) CLASS TFormFacturaGeneral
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
METHOD ED_MetodoDePagoExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral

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
     MsgStop("No existe el metódo de pago en el catalog del SAT" )
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_TipoDeImpuestoBtnClick( oSender, Value ) CLASS TFormFacturaGeneral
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
METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral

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
METHOD ED_VendedorBtnClick( oSender, Value ) CLASS TFormFacturaGeneral

   WITH OBJECT TFormHlpEmpleados():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_Empleado
          ::oNE_Vendedor:Value:= :cNAME_Empleado
       ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_VendedorExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
   cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados WHERE "+;
               "id_empleado='"+AllTrim(oSender:value)+"'"
   cNombre:= AppData:oMySQLMain:QueryValue(cSQLQuery)
   IF cNombre==NIL .OR. Empty(cNombre)
      cNombre:= "NO EXISTE VENDEDOR EN EL CATALOGO"
   ENDIF
   ::oNE_Vendedor:Value:= cNombre
   ::oED_FolioVenta:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIPagosBtnClick( oSender, Value ) CLASS TFormFacturaGeneral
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
METHOD ED_RegimenPagosBtnClick( oSender, Value ) CLASS TFormFacturaGeneral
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
METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
METHOD ED_RegimenPagosExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
     MsgStop("No existe el REGIMEN en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_NombreRegimenPagos:Value:= cRegimen

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFormaPagoGlobalChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaGeneral
   oSender:cargo:= SubStr( oSender:aItems[nIndex], 2, 2 )
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFormaPagoGlobalExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
   oSender:cargo:= SubStr( oSender:aItems[oSender:nIndex], 2, 2 )
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxMetodoPagoExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxDetalleFoliosChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaGeneral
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
METHOD CbxIVAChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaGeneral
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
METHOD ED_FechaNotasVentaExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
   ::oBtnOkFacturaGlobal:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVentasDelDiaClick( oSender ) CLASS TFormFacturaGeneral
   LOCAL cSQLQuery,oSQLVentas,cTipoSoftware,lFacturar,cQueFacturar,nSubTotal,nIVA,nTotal
   LOCAL nPrecio,aClientes,aFolios,aLastFolios,nLen,nLastFolio,nFolioFactura,oEmpresa
   LOCAL aPedidos,aPropinas,nn,nImporte,nTotalFacturado,nTotalTarjeta,nTotalEfectivo
   LOCAL nFacturado,nSaldoFactura,cPathNTX,cPathDBF,oDbfRemisionM, oNtxDataSource
   LOCAL nEfectivo,bCondicion,nDesctos,lFecha2Vacio,cHoras,cFolios,nSegundos,aVentas

   Wait_On("BUSCANDO VENTAS...")

   cHoras:= Intervalo72Hrs(Date(),Time(),::oED_FechaNotasVenta:Value,Time())
   nSegundos:= TimeAsSeconds(cHoras)
   IF nSegundos > 259200 // 72 Horas
      MsgStop( "La fecha de ventas, esta fuera del rango de 72 hrs. "+CRLF+;
               "Se usará la fecha actual como fecha de la factura..", ;
               "Fecha fuera de Rango")
      ::oED_FechaFacturaGlobal:Value:= Date()
   ELSE
      ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNotasVenta:Value
   ENDIF
   IF ::oED_FechaNVFinal:Value==::oED_FechaNotasVenta:Value
      ::oED_FechaNVFinal:Value:= CToD("  /  /    ")
   ENDIF
   /*
   IF Upper(GetComputerName())=="JORGE"
      cPathDBF:= "C:\SIADBF"
      cPathNTX:= "C:\SIADBF"
   ELSE
      cSQLQuery:= "SELECT sia_dbf FROM cat_empresas "+ ;
                  "WHERE id_empresa='" + AppData:cIDCompany + "'"
      cPathDBF:= AppData:oMySQLMain:QueryValue( cSQLQuery )

      cSQLQuery:= "SELECT sia_ntx FROM cat_empresas "+ ;
                  "WHERE id_empresa='" + AppData:cIDCompany + "'"
      cPathNTX:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   ENDIF
   */
   ::oBtnGrabarFacturaGlobal:lEnabled:= .T.
   /*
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
      MsgStop("NO EXISTE LA RUTA DE LOS ARCHIVOS DE SIA", "CFDI 4.0")
      RETURN .F.
   ENDIF
   DBSelectArea("ventasia"); DbSetOrder(1)
   IF !DBSeek( DToS(::oED_FechaNotasVenta:Value) )
      Wait_Off()
      MsgStop("NO EXITEN VENTAS EN SIA, CON LA FECHA: "+DToC(::oED_FechaNotasVenta:Value) )
      ::oED_FechaNotasVenta:SetFocus(.T.)
      RETURN .F.
   ENDIF
   */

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
   IF Empty(::oED_FechaNVFinal:Value)
      lFecha2Vacio:= .T.
      ::oED_FechaNVFinal:Value:= ::oED_FechaNotasVenta:Value
   ENDIF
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
      nEfectivo:= 0
      nSubTotal:= 0
      nDesctos:= 0
      nImporte:= 0
      nIVA:= ventasia->IVA

      IF ::oCbxIVA:nIndex== 1
         nSubTotal:= ventasia->TOTAL
         nIVA:= 0
      ELSE
         IF ventasia->TARJETA > 0
            nEfectivo:= ventasia->TOTAL - ventasia->TARJETA
         ELSE
            nEfectivo:= ventasia->CONTADO
         ENDIF
      ENDIF

      nSubTotal:= ventasia->SUB_IVA
      nDesctos:= ventasia->TDESCTO
      nIVA:= ventasia->IVA
      nImporte:= ventasia->TOTAL

      AAdd( ::oBrwNotasDeVenta:aArrayData, ;
            { DToC(ventasia->FECHA), ;
              ventasia->CLA_CAJA, ;
              Transform(ventasia->NFOLIO,"9999999"), ;
              nEfectivo, ;
              ventasia->TARJETA, ;
              nSubTotal, ;
              nDesctos, ;
              nIVA, ;
              nImporte, ;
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
METHOD BtnExcelClick( oSender ) CLASS TFormFacturaGeneral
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
  MsgAlert("DATOS IMPORTADOS")

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RfcPagosExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
METHOD BtnFilterFacturasClick( oSender ) CLASS TFormFacturaGeneral
  LOCAL cSQLQuery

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
          MsgMemo( cSQLQuery, "PRIMER BLOQUE" )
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
          MsgMemo( cSQLQuery, "SEGUNDO BLOQUE" )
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
              ::oBrwFacturasMod:SetFocus()
          ENDIF
       ELSE
          :RequestState()
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormFacturaGeneral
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
METHOD BtnEditDomicilioClick( oSender ) CLASS TFormFacturaGeneral
   ::EditarDatosCliente()
RETURN Nil

//------------------------------------------------------------------------------
METHOD PDF_ConFolio( oSender ) CLASS TFormFacturaGeneral

   ::Generar_PDF(77,.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD Generar_PDF_SinFolio( oSender ) CLASS TFormFacturaGeneral

   ::Generar_PDF(55,.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnStatusCancelClick( oSender ) CLASS TFormFacturaGeneral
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

METHOD CbxFiltroEspecialChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaGeneral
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
    IF nIndex==4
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
    ELSE
       cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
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
            MsgStop( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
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
METHOD BtnObservacionesClick( oSender ) CLASS TFormFacturaGeneral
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
METHOD BtnObservacionesDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormFacturaGeneral

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnEditarConceptoClick( oSender ) CLASS TFormFacturaGeneral

   ::oNE_SubTGlobalSIA:lEnabled:= .T.
   ::oED_Concepto:lEnabled:= .T.
   ::oNE_IvaGlobalSIA:lEnabled:= .T.
   ::oNE_TotalGlobalSIA:lEnabled:= .T.
   ::oED_DescripcionGlobal:lEnabled:= .T.
   ::oNE_SubTGlobalSIA:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnSaveConceptoClick( oSender ) CLASS TFormFacturaGeneral
   ::oNE_SubTGlobalSIA:lEnabled:= .F.
   ::oNE_IvaGlobalSIA:lEnabled:= .F.
   ::oNE_TotalGlobalSIA:lEnabled:= .F.
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_Concepto:lEnabled:= .F.
   ::oBrwNotasDeVenta:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormFacturaGeneral
  LOCAL cSQLQuery,aItems,nRegistros

  nRegistros:= ::oSQLDetalle:RecCount()
  ::lAddItems:= .T.
  WITH OBJECT TFormItemsDetalle():New( Self )
       :oBV_DatosGets:lEnabled:= .T.
       :oBV_BtnsOkCancel:lEnabled:= .T.
       :nCapturaItem:= nRegistros
       :oBtnAddPartida:lEnabled:= .F.
       :oBtnDelPartida:lEnabled:= .F.
       :lCapturaSIA:= .F.
       :oED_IvaConcepto:Value:= ::oED_IVA:Value
       :oED_IdItem:SetFocus(.T.)
       :ShowModal()
  END WITH
  ::oSQLDetalle:Refresh()

RETURN NIL

//------------------------------------------------------------------------------

METHOD BtnBrowseItems( oSender ) CLASS TFormFacturaGeneral
   /*
   WITH OBJECT TFormItemsDetalle():New( Self )
      :ShowModal()
   END WITH
   */
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormFacturaGeneral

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
METHOD BtnNotasClick( oSender ) CLASS TFormFacturaGeneral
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

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnComplementoINEClick( oSender ) CLASS TFormFacturaGeneral
   WITH OBJECT TFormINE()
        :cID_FACTURA:= IF( ValType(::oNE_FolioFactura:Value)="N",;
                           AllTrim(Str(::oNE_FolioFactura:Value)), ;
                           AllTrim(::oNE_FolioFactura:Value) )
        :New()
        :ShowModal()
   END WITH
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDRsClick( oSender ) CLASS TFormFacturaGeneral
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
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormFacturaGeneral

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_PeriocidadBtnClick( oSender, Value ) CLASS TFormFacturaGeneral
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
METHOD ED_PeriocidadExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral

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
        ( oNextCtl == ::oED_Vendedor ) .OR. ;
        ( oNextCtl == ::oED_Periocidad ) .OR. ;
        ( oNextCtl == ::oED_TipoDeImpuesto )
         RETURN .T.
     ELSE
        MsgStop("No existe el tipo de Periocidad" )
        RETURN .F.
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_NumeroDeMesExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral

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
        ( oNextCtl == ::oED_Vendedor ) .OR. ;
        ( oNextCtl == ::oED_Periocidad ) .OR. ;
        ( oNextCtl == ::oED_TipoDeImpuesto )
         RETURN .T.
     ELSE
        MsgStop("No existe el MES!" )
        RETURN .F.
     ENDIF
  ENDIF

RETURN Nil


//------------------------------------------------------------------------------
METHOD ED_NumeroDeMesBtnClick( oSender, Value ) CLASS TFormFacturaGeneral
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
METHOD ED_YearGenericoExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral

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
     ( oNextCtl == ::oED_Vendedor ) .OR. ;
     ( oNextCtl == ::oED_Periocidad ) .OR. ;
     ( oNextCtl == ::oED_NumeroDeMes ) .OR. ;
     ( oNextCtl == ::oED_YearGenerico ) .OR. ;
     ( oNextCtl == ::oED_TipoDeImpuesto )
      RETURN .T.
  ENDIF

   ::oED_FolioVenta:SetFocus(.T.)
   IF !::lAddChg .AND. ::lEditarFactura
      ::oBtnAddItem:SetFocus(.t.)
      ::oBtnAddItem:Click()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImportarVentaClick( oSender ) CLASS TFormFacturaGeneral
  LOCAL lExisteVenta

  IF ::oCbxCajas:nIndex==0
     MsgStop( "NO EXISTE UNA CAJA SELECCIONADA.. POR FAVOR VERIFIQUE LA RUTA DE <SIA>..","Oregano Facturación")
     ::oCbxCajas:SetFocus(.T.)
     RETURN NIL
  ENDIF
  IF Empty( ::oED_FolioVenta:Value )
      ::oBtnAddItem:SetFocus(.t.)
      ::oBtnAddItem:Click()
      RETURN .T.
  ENDIF
  IF ::oSQLEmpresas:nif == "MOEL950228RS9"
     IF Empty(::oED_Vendedor:Value)
        IF !MsgNoYes("El campo <VENDEDOR> esta vacío.. desea continuar","Oregano Software")
           ::oED_Vendedor:SetFocus(.T.)
           RETURN .F.
        ENDIF
     ENDIF
     IF ::oED_DiasCredito:Value==0
        IF !MsgNoYes("El campo <DÍAS DE CRÉDITO> esta vacío.. desea continuar","Oregano Software")
           ::oED_DiasCredito:SetFocus(.T.)
           RETURN .F.
         ENDIF
     ENDIF
  ENDIF
  IF ::oCbxTipoComprobante:nIndex==0
     MsgStop( "ES NECESARIO QUE SELECCIONE EL <TIPO DE COMPROBANTE>..","Oregano Facturación")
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
  lExisteVenta:= ::ImportarVentas()
  IF lExisteVenta
     ::oSQLDetalle:GoTop()
     ::oED_TotalVentaOG:lEnabled:= .F.
     ::oBrwDetalle:SetFocus()
  ENDIF
  ::oCbxCajas:lEnabled:= .F.
  ::oED_FolioVenta:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FolioVentaExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral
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
         ( oNextCtl == ::oED_RFC ) .OR. ;
         ( oNextCtl == ::oBtnBorrarDetalle )
      RETURN NIL
   ELSEIF ( oNextCtl == ::oGB_Aceptar )
      IF !::lAddChg .AND. ::lEditarFactura
         RETURN .T.
      ENDIF
   ENDIF
   IF !Empty( oSender:value )
      lReturn:= ::ImportarTotal()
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
METHOD GB_AceptarClick( oSender ) CLASS TFormFacturaGeneral
   LOCAL cSQLQuery,oSQLCliente,cNotas,cNumeroMes,cPeriocidad,cNumeroAnio,cTipoCFDI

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
   cNumeroMes := ""
   cPeriocidad:= ""
   cNumeroAnio:= "0"
   cTipoCFDI:= "Normal"
   IF ::oED_RFC:Value=="XAXX010101000"
      cTipoCFDI:= "Global"
      cSQLQuery:= "UPDATE facturas_historico "+;
                  "SET nom_cliente='"+ ::oNE_RazonSocial:Value+"' WHERE "+;
                  "folio_factura='" + ::oSQLHistorico:folio_factura      +"' AND "+;
                  "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura)+"'"
      AppData:oMySQLMain:Execute(cSQLQuery)
      ::oSQLHistorico:RefreshCurrent()
   ENDIF
   IF ::oGB_Aceptar:Cargo=="EditRecord"
      IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Cancel()
      ENDIF
      ::oSQLHistorico:Edit()
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:ESTATUS:= "P"
      ::oSQLHistorico:SEND_EMAIL:= "N"
      ::oSQLHistorico:VIGENTE:= "S"
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:TIPO_FACTURA:= "Clientes"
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
      ::oSQLHistorico:periocidad      := ::oED_Periocidad:Value
      ::oSQLHistorico:numero_mes      := ::oED_NumeroDeMes:Value
      ::oSQLHistorico:numero_anio     := ::oED_YearGenerico:Value

      ::oSQLHistorico:fecha_pago   := ::oNE_FechaPago:value
      ::oSQLHistorico:dias_credito := ::oED_DiasCredito:value
      ::oSQLHistorico:id_vendedor  := ::oED_Vendedor:value
      ::oSQLHistorico:iva_porciento:= ::oED_IVA:Value
      ::oSQLHistorico:Update()

   ENDIF
   ::oSQLHistorico:RefreshCurrent()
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

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormFacturaGeneral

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

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnBorrarDetalleClick( oSender ) CLASS TFormFacturaGeneral
   LOCAL cSQLQuery

   IF MsgYesNo( "DESEA ELIMINAR LOS CONCEPTOS DE LA FACTURA?", "CANCELACION" )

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
      ::oBntOtroFolioSIA:lEnabled:= .F.

      ::oBV_DatosCaja:lEnabled:= .T.
      ::oBV_VentasOG:lEnabled:= .T.
      ::oBtnImportarVenta:lEnabled := .T.
      ::oCbxCajas:lEnabled:= .T.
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
METHOD BntOtroFolioSIAClick( oSender ) CLASS TFormFacturaGeneral

   ::lAddOther:= .T.
   ::oBV_DatosCaja:lEnabled:= .T.
   ::oBV_VentasOG:lEnabled:= .T.
   ::oBtnImportarVenta:lEnabled := .T.
   ::oCbxCajas:lEnabled:= .T.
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
METHOD ED_DiasCreditoExit( oSender, oNextCtl ) CLASS TFormFacturaGeneral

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
METHOD Timbrar_VirtualXML( oSender ) CLASS TFormFacturaGeneral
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
      IF !MsgNoYes( "TIENE CONFIGURADO EL ENTORNO PARA GRABAR LOS XMLs EN UN EQUIPO REMOTO o DE RED.."+CRLF+;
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
         MsgStop("POR ALGUNA RAZON SE PERDIO EL NOMBRE DEL CLIENTE EN LA FACTURA..")
         RETURN .F.
      ENDIF
      IF !MsgBoxOG( "Timbrar Factura Electónica Versión 4.0", ;
                    "FOLIO.: "+::oSQLHistorico:folio_factura+CRLF+;
                    "FECHA.: "+DToC(::oSQLHistorico:fecha_factura)+CRLF+;
                    "RFC...: "+::oSQLHistorico:rfc_cliente+CRLF+;
                    "NOMBRE: "+::oSQLHistorico:nom_cliente,,"YESNO" )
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
       lTimbrado:= VXML_CFDI( Self )
       Wait_Off()
       IF lTimbrado
          Wait_On( "Generando PDF...")
          ::oSQLHistorico:RefreshCurrent()
          ::Generar_PDF()
          Wait_Off()
       ENDIF
       oSQLRecno:= NIL
       ::oTimerCount:Enable()
   ELSE
       MsgStop("FACTURA TIMBRADA..","OreganoSoft")
   ENDIF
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

RETURN Nil

//------------------------------------------------------------------------------
METHOD PDF_VirtualXML( oSender ) CLASS TFormFacturaGeneral
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError,cSQLQuery,nConFolio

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
      Wait_Off()
      MsgStop( "El Archivo XML: "+ CRLF+ cFileXML+ CRLF+ "NO EXISTE!!", "Oregano Software" )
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
      Wait_Off()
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
METHOD BrwFacturasModDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect ) CLASS TFormFacturaGeneral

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
         CASE cValue == "T"; nImage := 4; cValue := ""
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
   IF ::oSQLHistorico:estatus == "X"
      // nClrPane:= 0xB9CBD2
      nClrText:= clRed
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
METHOD BrwFacturasModContextMenu( oSender, nX, nY, oCol, nIndex ) CLASS TFormFacturaGeneral

   oSender:Showpopupmenu( ::oPM_BrowseMain, nX, nY )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasModChange( oSender, lRowChanged ) CLASS TFormFacturaGeneral

   IF ::oBrwFacturasMod:oDataSet:RecCount() == 1 .OR. lRowChanged
      ::oTimerCount:Enable()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormDestroy( oSender ) CLASS TFormFacturaGeneral

   ::oFontBrw:End()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CondicionPagoBtnClick( oSender, Value ) CLASS TFormFacturaGeneral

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
STATIC FUNCTION RecalcularDecimales(Self)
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
METHOD BtnDecimalesClick( oSender ) CLASS TFormFacturaGeneral

  IF Empty(::oSQLHistorico:folio_venta) .AND. ::oSQLHistorico:total_venta==0
     IF ::oSQLHistorico:descuentos==0
        RecalcularDecimales(Self)
        ::Timbrar_VirtualXML()
     ENDIF
  ENDIF

  ::oBrwFacturasMod:SetFocus(.T.)
  ::oBrwFacturasMod:GoUp()
  ::oBrwFacturasMod:GoDown()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasModDblClick( oSender, nKeyFlags, oCol, nIndex ) CLASS TFormFacturaGeneral

   ::Editar_Factura()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFechaHoraClick( oSender ) CLASS TFormFacturaGeneral

   ::EditarFechaHora()

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnDisenioClick( oSender ) CLASS TFormFacturaGeneral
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
     cRegimenReceptor:= ::oSQLHistorico:regimen_receptor+" "+cRegimenReceptor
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
