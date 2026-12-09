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

STATIC nLenPagos

CLASS TFormFacturasFyV FROM TForm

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
   COMPONENT oBtnComplementoINE
   COMPONENT oMemo_Notes
   COMPONENT oBevel15
   COMPONENT oLabel151
   COMPONENT oBevel16
   COMPONENT oBtnBrowseDetalle
   COMPONENT oMemDSUUID
   COMPONENT oDBBrowse2Column1
   COMPONENT oDBBrowse2Column2
   COMPONENT oDBBrowse2Column3
   COMPONENT oDBBrowse2Column4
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
   COMPONENT oLabel103
   COMPONENT oBevel74
   COMPONENT oCbxTipoComprobante
   COMPONENT oED_CondicionPago
   COMPONENT oBevel75
   COMPONENT oNE_FolioFactura
   COMPONENT oBevel76
   COMPONENT oED_FechaFactura
   COMPONENT oNE_HoraFactura
   COMPONENT oBtnCambiarFecha
   COMPONENT oBevel77
   COMPONENT oED_RFC
   COMPONENT oBtnCheckBox
   COMPONENT oBevel78
   COMPONENT oED_UsoCFDI
   COMPONENT oNE_UsoCFDI
   COMPONENT oNE_ClaveCliente
   COMPONENT oBrwDetalleMain
   COMPONENT oLabel141
   COMPONENT oED_FechaUnoFiltro
   COMPONENT oLabel314
   COMPONENT oED_FechaDosFiltro
   COMPONENT oBtnEjecutar
   COMPONENT oBevel89
   COMPONENT oED_Regimen
   COMPONENT oNE_RegimenReceptor
   COMPONENT oLabel362
   COMPONENT oBevel80
   COMPONENT oED_IVA
   COMPONENT oLabel101
   COMPONENT oED_DiasCredito
   COMPONENT oNE_FechaPago
   COMPONENT oLB_IVA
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
   COMPONENT oLabel400
   COMPONENT oLabel401
   COMPONENT oCbxComprobante_Pagos
   COMPONENT oCbxFormaPago_Pagos
   COMPONENT oCbxMetodoPago_Pagos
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
   COMPONENT oED_PorCienIvaPagos
   COMPONENT oBevel63
   COMPONENT oBevel64
   COMPONENT oBtnImportarPedidos
   COMPONENT oBevel61
   COMPONENT oBevel67
   COMPONENT oED_FechaRecibo
   COMPONENT oBevel171
   COMPONENT oED_NumeroOrden
   COMPONENT oBevel172
   COMPONENT oED_FechaOrden
   COMPONENT oBevel173
   COMPONENT oED_NumeroRecibo
   COMPONENT oDBBrowse2Column13
   COMPONENT oCbxTipoAdenda
   COMPONENT oBevel175
   COMPONENT oLabel328
   COMPONENT oLabel334
   COMPONENT oLabel330
   COMPONENT oLabel331
   COMPONENT oLabel327
   COMPONENT oBevel176
   COMPONENT oED_FormaDePago
   COMPONENT oNE_FormaDePago
   COMPONENT oBevel177
   COMPONENT oED_MetodoDePago
   COMPONENT oNE_MetodoDePago
   COMPONENT oBevel178
   COMPONENT oED_TipoDeImpuesto
   COMPONENT oNE_TipoDeImpuesto
   COMPONENT oBrwDoctosRelColumn1
   COMPONENT oBrwDoctosRelColumn2
   COMPONENT oBrwDoctosRel
   COMPONENT oBevel88
   COMPONENT oLabel358
   COMPONENT oLabel359
   COMPONENT oLabel360
   COMPONENT oLabel361
   COMPONENT oBevel87
   COMPONENT oNE_SubTotalSIA
   COMPONENT oNE_DescuentoSIA
   COMPONENT oNE_IVAsia
   COMPONENT oNE_TotalSIA
   COMPONENT oNoEdit2
   COMPONENT oBtnDatosCFDI
   COMPONENT oLabel431
   COMPONENT oED_MontoDelPago
   COMPONENT oBrwPedidosFolios
   COMPONENT oBtnBmp1
   COMPONENT oBtnBmp2
   COMPONENT oBrwPedidosFoliosColumn1
   COMPONENT oBrwPedidosFoliosColumn2
   COMPONENT oDE_FechaPedidos
   COMPONENT oED_FolioPedidos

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
   METHOD EditarFactura( oSender )
   METHOD AddFactura( oSender )
   METHOD AddFacturaGlobal( oSender )
   METHOD ToolBarItemPagos( oSender )
   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD TabCtrlKeyDown( oSender, nKey, nFlags )
   METHOD EditRecord()
   METHOD ModFiltraFacturas( oSender )
   METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwFacturasChange( oSender, lBookMarkChanged )
   METHOD BrwFacturasColumn1GetData( oSender, @Value, @nImage )
   METHOD BrwFacturasColumn2GetData( oSender, @Value, @nImage )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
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
   METHOD Crear_PDF( oSender )
   METHOD VerArchivoXML( oSender )
   METHOD OpenFolderPDF( oSender )
   METHOD OPenFolderXML( oSender )
   METHOD SendEmail( oSender )
   METHOD CambiarTotales( oSender )
   METHOD TimerCountTimer( oSender )
   METHOD BtnNewClick( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnNotasItemClick( oSender )
   METHOD BtnComplementoINEClick( oSender )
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
   METHOD DBBrowse2RClick( oSender, nKeys, nCol, nRow )

   METHOD CopyFolioFactura( oSender )
   METHOD CopyUUID( oSender )
   METHOD CopyRFC( oSender )
   METHOD AddFacturaPagos( oSender )
   METHOD EditarDatosCliente(oSender)
   METHOD EditFacturaGlobal(oSender)
   METHOD BuscarClienteEnSia(oSender)
   METHOD BtnDRsClick( oSender )
   METHOD BtnAddDRClick( oSender )
   METHOD BtnGrabarPagosClick( oSender )
   METHOD EditarComplementoPago( oSender )
   METHOD BtnDelDRClick( oSender )
   METHOD DBBrowse2Column13DrawCell( oSender, @cText, @nClrText, @nClrPane, lHighLite, hDC, aRect )
   METHOD OpenFolders( oSender )
   METHOD ReportesDeFacturas(nReporte)
   METHOD BtnCambiarFechaClick( oSender )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD BtnCheckBoxClick( oSender )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD BtnEjecutarClick( oSender )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD ED_RegimenExit( oSender, oNextCtl )
   METHOD EditDiasCreditoExit( oSender, oNextCtl )
   METHOD ModImprimir( oSender )
   METHOD PrinterCFDI_Carta()
   METHOD BtnDoctosClick( oSender )
   METHOD ED_FolioFacturaPagosExit( oSender, oNextCtl )
   METHOD BtnOkDRClick( oSender )
   METHOD BtnUndoDRClick( oSender )
   METHOD CrearComplementoPago( oSender )
   METHOD BV_SiaPedidosCheckState( oSender )
   METHOD BtnImportarPedidosClick( oSender )
   METHOD ED_IVAExit( oSender, oNextCtl )
   METHOD Timbrar_CFDI()
   METHOD Timbrar_vs40()
   METHOD Timbrar_XML()
   METHOD TimbrarConPAC()
   METHOD ED_FormaDePagoBtnClick( oSender, Value )
   METHOD ED_FormaDePagoExit( oSender, oNextCtl )
   METHOD ED_MetodoDePagoBtnClick( oSender, Value )
   METHOD ED_MetodoDePagoExit( oSender, oNextCtl )
   METHOD ED_TipoDeImpuestoBtnClick( oSender, Value )
   METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl )
   METHOD Generar_PDF()
   METHOD ED_SaldoIns_PagosExit( oSender, oNextCtl )
   METHOD BrwUUIDChange( oSender, lBookMarkChanged )
   METHOD ED_FechaReciboExit( oSender, oNextCtl )
   METHOD RedondearTotales( oSender )
   METHOD CambiarFechaHora()
   METHOD BtnAddItemClick( oSender )
   METHOD BtnDelItemClick( oSender )

ENDCLASS

#include "BrwFacturasFyV.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturasFyV
  LOCAL nTop,nLeft,nWidth,nHeight,nEle,oSQLPagos,cFechaUno,cFechaDos,aFacturas,aFacs
  LOCAL dFecha,dFechaUno,dFechaDos,aMeses,nMes,nMesActual,cMes,cSQLQuery,aYears, nPos
  LOCAL cID_Caja,aCajas,nLenCajas,nn,aMenus,aFormasPago,cField,cDataType,nValor

  ::nContadoRec:= 0
  Wait_On("Actualizano las estructuras de las tablas del sistema..", "Oregano, Software")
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
              "WHERE COLUMN_NAME='ciudad_cliente' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)

  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN ciudad_cliente VARCHAR(50) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER mun_cliente"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='id_vendedor' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)

  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN id_vendedor VARCHAR(10) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER id_cliente"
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
  ::oPM_BrowseMain:aItems[3]:OnClick:= {|| ::CopyFolioFactura() }
  ::oPM_BrowseMain:aItems[5]:OnClick:= {|| ::CopyUUID() }
  ::oPM_BrowseMain:aItems[7]:OnClick:= {|| ::CopyRFC() }
  ::oPM_BrowseMain:aItems[9]:OnClick:= {|| ::CambiarFechaHora() }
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
   ::oFolderPage4:lEnabled:= .F.
   ::lAddChg:= .F.
   ::lAddOther:= .F.
   ::cType_Customer := "PFoPM"
   nMesActual := Month( Date() )
   ::nDevice := 1
   ::oED_FechaFactura:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormFacturasFyV

   ::oSQLHistorico:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()
   ::oSQLDetalleMain:Close()

   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()
   // ::oParent:oBV_ToolBar:lEnabled:= .T.
   // ::oParent:oBV_ToolBar:Show()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturasFyV

   ::oBtnEjecutar:Click()
   Wait_Off()
   ::oDBBrowse2:GoBottom()
   ::oDBBrowse2:SetFocus()
   ::oTimerCount:lEnabled := .T.

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasFyV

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
   Wait_Off()

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarComplementoPago( oSender ) CLASS TFormFacturasFyV
  LOCAL cSQLQuery,oSQLDoctoSR,aID_Cliente,aFormasPago

  ::oTabCtrl:nIndex:= 4
  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage4:lEnabled:= .T.
  IF ::oSQLPagos:lOnAppend() .OR. ::oSQLPagos:lOnEdit()
    ::oSQLPagos:Cancel()
  ENDIF
  ::oNE_FolioFacturaPagos:Value:= ::oSQLHistorico:folio_factura
  ::oED_FechaCfdiPagos:Value:= ::oSQLHistorico:fecha_factura
  ::oNE_HoraFacturaPagos:Value:= Time()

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
  ::nCapturaItem:= 0
  ::lEditarPago:= .T.
  IF ::oSQLPagos:lOnEdit()
     ::oSQLPagos:Cancel()
  ENDIF
  ::oBrwUUID:gotop()

  ::oSQLPagos:Edit()
  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
  aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  WITH OBJECT ::oCbxFormaPago_Pagos
       :aItems:= ArrayCol( aFormasPago, 1, 2 )
       :aItemsBound:= ArrayCol( aFormasPago, 1 )
       :nIndex:= 3
  END WITH

  WITH OBJECT ::oCbxMetodoPago_Pagos
      :aItems     := { "PUE Pago en una sola exhibición", ;
                       "PIP Pago inicial y parcialidades", ;
                       "PPD Pago en parcialidades o diferido", ;
                       "Sin Método de Pago" }
      :aItemsBound := { "PUE", "PIP", "PPD", "SMP" }
      :nIndex:= 3
  END WITH
  WITH OBJECT ::oCbxComprobante_Pagos
        :aItems:= { "(P)-Pago" }
        :aItemsBound:= { "P" }
  END WITH
  ::oCbxComprobante_Pagos:lEnabled:= .F.
  // ::oED_MonedaPagos:Value:= "XXX"
  ::oED_MonedaDR:Value:= "MXN"
  ::oCbxMetodoPagoDR:nIndex:= 3
  ::oTabCtrl:nIndex:= 3
  ::oBtnOkDR:lEnabled:= .F.
  ::oBtnUndoDR:lEnabled:= .F.
  ::nCapturaItem:= 1
  ::lEditarPago:= .T.
  ::oED_UsoCFDIPagos:Value:= "CP01"
  ::oNE_NombreUsoPagos:Value:= "Pagos"
  ::oED_UsoCFDIPagos:lEnabled:=.F.
  ::oED_FolioInternoPagos:Value:= ::oSQLPagos:folio_factura
  ::oED_FechaCfdiPagos:Value:= ::oSQLPagos:fecha_factura
  ::oED_RfcPagos:Value:= ::oSQLHistorico:rfc_cliente
   ::oED_MontoDelPago:Value:= ::oSQLHistorico:total
   ::oNE_ClaveClientePagos:Value:= ::oSQLHistorico:id_cliente
   ::oED_FechaCfdiPagos:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFactura() CLASS TFormFacturasFyV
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
        :nIndex:= 1
   END WITH
   cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
   aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

   WITH OBJECT ::oCbxTipoAdenda
        :aItems:= {"Ninguna","Liverpool" }
        :aItemsBound:= {"Ninguna", "Liverpool" }
        :nIndex:= 1
   END WITH
   ::oED_IVA:value:= ::oSQLEmpresas:iva
   IF ::oSQLEmpresas:iva > 0
      ::oLB_IVA:cText:= AllTrim( Str( ::oSQLEmpresas:iva, 5, 0 ) ) + " % I.V.A."
   ELSE
      ::oLB_IVA:cText:= AllTrim( Str( ::oED_IVA:value, 5, 0 ) ) + " % I.V.A."
   ENDIF
   ::oED_FormaDePago:value:= "99"
   ::oED_MetodoDePago:value:= "PUE"
   ::oED_TipoDeImpuesto:value:= "002"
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
   ::oED_DiasCredito:lEnabled := .T.
   ::oED_RFC:Value:= ""
   IF AllTrim(::oSQLEmpresas:NIF)=="MOEL950228RS9"
      ::oED_CondicionPago:Value := "CREDITO"
   ELSE
      ::oED_CondicionPago:Value := "CONTADO"
   ENDIF
  ::oBrwPedidosFolios:aCols[1]:oGridEdit:oFont:= TFont():Create( "Consolas", 12, 0, 580 )
  ::oBrwPedidosFolios:aCols[2]:oGridEdit:oFont:= TFont():Create( "Consolas", 12, 0, 580 )

   ::oED_FechaFactura:Value := Date()
   ::oED_DiasCredito:Value:= 0
   ::nCapturaItem:= 0
   ::lAddOther:= .F.
   ::oED_FechaFactura:Refresh()
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormFacturasFyV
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
      WITH OBJECT ::oCbxTipoComprobante
           :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                       "(N)-Nómina", "(P)-Pago" }
           :aItemsBound:= { "I", "E", "T", "N", "P" }
           :Value:= ::oSQLHistorico:tipo_comprobante
      END WITH
      WITH OBJECT ::oCbxTipoAdenda
           :aItems:= {"Ninguna","Liverpool" }
           :aItemsBound:= {"Ninguna", "Liverpool" }
           :Value:= IF( ::oSQLHistorico:tipo_adenda!=NIL,::oSQLHistorico:tipo_adenda,"Ninguna" )
      END WITH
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

      IF ::oSQLHistorico:id_cliente!=NIL
         cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                     "nif='"  + ::oSQLHistorico:rfc_cliente + "' AND "+;
                     "id_cliente='" + AllTrim(::oSQLHistorico:id_cliente) + "'"
      ELSE
         cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                     "nif='"  + ::oSQLHistorico:rfc_cliente + "'"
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
          ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
          ::oNE_Colonia:Value:= ::oSQLClientes:colonia
          ::oNE_CP:Value:= ::oSQLClientes:cod_postal
          ::oNE_Localidad:Value:= ::oSQLClientes:localidad
          ::oNE_Municipio:Value:= ::oSQLClientes:municipio
          ::oNE_Ciudad:Value:= ::oSQLClientes:ciudad
          ::oNE_Estado:Value:= ::oSQLClientes:estado
          ::oNE_Pais:Value:= ::oSQLClientes:pais
      ENDIF
      ::oED_FechaFactura:Value:= ::oSQLHistorico:fecha_factura
      ::oBV_MenuLeft:lEnabled:= .t.
      ::nCapturaItem:=0
      ::lAddItems:= .T.
      ::oBV_Head:lEnabled := .T.
      ::oBrwDetalle:SetFocus(.T.)
   ELSE
      ::oBV_Head:lEnabled := .F.
      ::oBtnAddItem:lEnabled := .T.
      ::oBtnDelItem:lEnabled := .T.
   ENDIF
   ::lEditarFactura:= .T.
   ::oED_NumeroOrden:Value:= ::oSQLHistorico:numero_orden
   ::oED_FechaOrden:Value:= ::oSQLHistorico:fecha_orden
   ::oED_NumeroRecibo:Value:= ::oSQLHistorico:numero_recibo
   ::oED_FechaRecibo:Value:= ::oSQLHistorico:fecha_recibo
   ::oED_FormaDePago:Value:= ::oSQLHistorico:forma_pago
   ::oED_MetodoDePago:Value:= ::oSQLHistorico:metodo_pago
   ::oED_TipoDeImpuesto:Value:= ::oSQLHistorico:tipo_impuesto
   ::oED_UsoCFDI:Value:= ::oSQLHistorico:uso_cfdi
   ::oED_Regimen:Value:= ::oSQLHistorico:regimen_receptor

   IF ::oED_MetodoDePago:value=="PUE"
      ::oNE_MetodoDePago:Value:= "Pago en una sola exhibición"
   ELSEIF ::oED_MetodoDePago:value=="PIP"
      ::oNE_MetodoDePago:Value:= "Pago inicial y parcialidades"
   ELSEIF ::oED_MetodoDePago:value=="PPD"
      ::oNE_MetodoDePago:Value:= "Pago en parcialidades o diferido"
   ELSE
      ::oNE_MetodoDePago:Value:= "** SIN CATALOGO **"
   ENDIF

   IF ::oED_MetodoDePago:value=="001"
      ::oNE_TipoDeImpuesto:Value:= "ISR"
   ELSEIF ::oED_MetodoDePago:value=="002"
      ::oNE_TipoDeImpuesto:Value:= "IVA"
   ELSEIF ::oED_MetodoDePago:value=="003"
      ::oNE_TipoDeImpuesto:Value:= "IEPS"
   ELSE
      ::oNE_TipoDeImpuesto:Value:= "** SIN CATALOGO **"
   ENDIF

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

   ::CalculaTotal(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaGlobal( oSender ) CLASS TFormFacturasFyV
  LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aID_Cliente,aFormasPago

  ::oTimerCount:Stop()
  Wait_On("Conectando..")
  IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
     Wait_Off()
     MsgStop( "Limite de folios CFDI Asignados" )
     RETURN .F.
  ENDIF
  // ::oRE_LeerPDF:LoadRTF(Application:cDirectory + "REPORTES\Factura Global 3.3.rtf",.T.)
  // ::oRE_LeerPDF:GoTop()
  cSQLQuery:= "SELECT id_cliente,nif FROM cat_clientes WHERE nif='XAXX010101000'"
  aID_Cliente:= AppData:oMySQLMain:QueryArray( cSQLQuery )
  Wait_Off()
  ::oTabCtrl:nIndex:= 3
  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage4:lEnabled:= .F.
  ::oFolderGlobal:nIndex:= 1
  IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
  ENDIF
  ::oNE_FolioFacturaGlobal:Value:= ::oSQLEmpresas:fol_facturas + 1
  ::oED_FechaFacturaGlobal:Value:= Date()
  ::oED_FechaNotasVenta:Value:= Date()
  ::oED_FechaNVFinal:Value:= CToD("  /  /    ")
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM facturas_detalle WHERE 0 ORDER BY folio_factura"
      :Close()
      :lOpen:= .T.
      IF !:lOpen
         Wait_Off()
         :Close()
         RETURN NIL
      ENDIF
   END WITH
   ::oSQLHistorico:AddNew()
  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
  aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  WITH OBJECT ::oCbxFormaPagoGlobal
       :aItems:= ArrayCol( aFormasPago, 1, 2 )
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
  ::oBrwNotasDeVenta:aArrayData:= {}
  ::oED_FechaFacturaGlobal:Value:= Date()
  ::oED_RfcClienteGlobal:Value:= "XAXX010101000"
  ::oED_RfcClienteGlobal:lEnabled:= .F.
  ::oNE_IDClienteGlobal:Value:= aID_Cliente[1,1]
  ::oED_FechaNotasVenta:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditFacturaGlobal( oSender ) CLASS TFormFacturasFyV
  LOCAL nn,cSQLQuery,cMES_ANIO,cDirXML,cFileVentas,cFilePropinas,nErrorCode,aFormasPago

  ::oTimerCount:Stop()
   ::oTabCtrl:nIndex:= 3
   ::oFolderPage8:lEnabled:= .F.
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage4:lEnabled:= .F.
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
   ENDIF
   ::oNE_FolioFacturaGlobal:Value:= ::oSQLHistorico:folio_factura
   ::oED_FechaFacturaGlobal:Value:= ::oSQLHistorico:fecha_factura
   ::oNE_TimeFacturaGlobal:Value:= Time()
   ::oED_FechaNotasVenta:Value:= ::oSQLHistorico:fecha_venta
   IF !Empty(::oSQLHistorico:fecha_pago)
      ::oED_FechaNVFinal:Value:= ::oSQLHistorico:fecha_pago
   ELSE
      ::oED_FechaNVFinal:Value:= CToD("  /  /    ")
   ENDIF
   ::oSQLHistorico:Edit()
   cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
   aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)
   WITH OBJECT ::oCbxFormaPagoGlobal
        :aItems:= ArrayCol( aFormasPago, 1, 2 )
        :aItemsBound:= ArrayCol( aFormasPago, 1 )
   END WITH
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

   cFileVentas:= cDirXML + "\" + ;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:SERIE ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".VTA"

   ::oBrwNotasDeVenta:aArrayData:= {}
   IF Hb_FileExists(cFileVentas)
      ::oBrwNotasDeVenta:aArrayData:= ft_RestArr( cFileVentas, /* @ */ nErrorCode )
   ENDIF
   ::oRM_Ventas:nIndex:= 0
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
METHOD ModFiltraFacturas( oSender ) CLASS TFormFacturasFyV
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
METHOD RellenaCliente() CLASS TFormFacturasFyV

  ::oNE_CodeCliente:Value:=""
  ::oNE_NombreCliente:Value:= ""
  ::lRfcOk:= .T.

  RETURN .T.

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormFacturasFyV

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
METHOD EditRecord() CLASS TFormFacturasFyV
RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormFacturasFyV
   ::Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormFacturasFyV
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
METHOD BrwFacturasChange( oSender, lBookMarkChanged ) CLASS TFormFacturasFyV
   LOCAL cSQLQuery,aPagos,nn,nLenPagos,oSQLPagos

   IF !::oSQLHistorico:lOpen
      RETURN NIL
   ENDIF
   IF lBookMarkChanged .OR. ::oSQLHistorico:Recno()==1
      IF ::oDBBrowse2:nLen>0
         cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                      "FROM facturas_detalle AS detalle " + ;
                      "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                      "WHERE "+;
                      "detalle.id_empresa='"    + ::oSQLHistorico:id_empresa + "' AND " + ;
                      "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                      "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
         WITH OBJECT ::oSQLDetalleMain
            :cSelect := cSQLQuery
            :Close()
            :lOpen := .T.
            IF !:lOpen
               :Close()
               MsgStop( "No se puede abrir DETALLES" )
            ENDIF
         END WITH
      ENDIF
      ::oNE_SubTotalSIA:Value:= ::oSQLHistorico:sumatoria
      ::oNE_DescuentoSIA:Value:= ::oSQLHistorico:descuentos
      ::oNE_IVASIA:Value:= ::oSQLHistorico:iva
      ::oNE_TotalSIA:Value:= ::oSQLHistorico:total
      IF ::oSQLHistorico:METODO_PAGO!=NIL
         IF !Empty(::oSQLHistorico:METODO_PAGO)
         ENDIF
      ENDIF
      IF ::oSQLHistorico:id_empresa!=NIL
         IF ::oSQLHistorico:fecha_factura!=NIL
            IF ::oSQLHistorico:folio_factura!=NIL
               cSQLQuery:= "SELECT folio_interno,uuid,importe_pago FROM det_complemento_pagos WHERE "+;
                           "id_empresa='" + ::oSQLHistorico:id_empresa + "' AND " + ;
                           "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
                           "folio_factura='" + ::oSQLHistorico:folio_factura + "'"
               aPagos:= AppData:oMySQLMain:QueryArray( cSQLQuery )
               IF aPagos!=NIL
                  ::oBrwDoctosRel:aArrayData:= aPagos
               ENDIF
            ENDIF
         ENDIF
      ENDIF
   ENDIF
   ::oTimerCount:Enable()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormFacturasFyV

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormFacturasFyV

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
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormFacturasFyV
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
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormFacturasFyV
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, oSQLCliente
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   ::oNE_PorCienDescto:Value:= ::oSQLHistorico:descto1
   ::oNE_PorCienIVA:Value:= ::oSQLHistorico:iva_porciento
   ::oNE_Sumatoria:Value:= 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value:= 0
   ::oNE_ImporteIVA:Value:= 0
   ::oNE_SubIVA:Value:= 0
   ::oNE_TotalGeneral:Value:= 0

   nIva := 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         IF ::oSQLDetalle:iva_porciento>0
            IF ::oSQLDetalle:descuento>0
               ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal // val(cSubTotalIVA)
               ::oNE_ImporteIVA:Value += ::oSQLDetalle:iva_importe // Val(cSubTotalIVA)
               ::oNE_ImporteDescuento:Value+= ::oSQLDetalle:descuento // Val(cSubTotalIVA)
            ELSE
               ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal_coniva // val(cSubTotalIVA)
               ::oNE_ImporteIVA:Value += ::oSQLDetalle:iva_importe // Val(cSubTotalIVA)
            ENDIF
         ELSE
            ::oNE_Sumatoria:Value+= ::oSQLDetalle:total // Val(cSubTotalIVA)
            ::oNE_TotalGeneral:Value+= ::oSQLDetalle:total // Val(cSubTotalIVA)
            ::oNE_ImporteDescuento:Value+= ::oSQLDetalle:descuento // Val(cSubTotalIVA)
         ENDIF
         ::oNE_TotalGeneral:Value+= ::oSQLDetalle:total // Val(cSubTotalIVA)
         IF :fecha_factura != ::oED_FechaFactura:Value
            :Edit()
            :fecha_factura:= ::oED_FechaFactura:Value
            :Update()
         ENDIF
         :Skip()
      ENDDO
   END WITH
   ::oNE_TotalGeneral:Value:= ( Round(::oNE_Sumatoria:Value,2)-::oNE_ImporteDescuento:Value) + ;
                                ::oNE_ImporteIVA:Value
   IF lGrabarTotales
      IF ::oSQLHistorico:lOnEdit() .OR. ::oSQLHistorico:lOnAppend()
         ::oSQLHistorico:Cancel()
      ENDIF
      TEXT INTO cSQLQuery
         UPDATE facturas_historico SET sumatoria=?, iva=?, total=?, descuentos=?
         WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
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
      ::oSQLHistorico:Refresh()
   ENDIF
   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD Timbrar_CFDI( oSender ) CLASS TFormFacturasFyV

  ::Timbrar_vs40()

  RETURN NIL

//------------------------------------------------------------------------------
METHOD Timbrar_vs40( oSender ) CLASS TFormFacturasFyV
   LOCAL lTimbrado,oSQLRecno,cSQLQuery,lVs40,cField_XML,lExistePath,nPos
   LOCAL cFileTMP,Handle

   lVs40:= .F.
   IF AppData:cCFDI40!=NIL
      IF AppData:cCFDI40=="Activado"
         lVs40:= .T.
      ENDIF
   ENDIF
   IF !lVs40
      MsgStop( "NO TIENE LICENCIA PARA LA VERSION CFDI 4.0", "OregaoGourmet, Software" )
      RETURN .F.
   ENDIF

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
             lTimbrado:= ::TimbrarConPAC()
             Wait_Off()
             IF lTimbrado
                Wait_On( "Generando PDF...")
                cSQLQuery:= "UPDATE cat_clientes SET constancia_fiscal='Aprobado' WHERE "+;
                            "id_cliente='"+::oSQLHistorico:id_cliente+"'"
                AppData:oMySQLMain:Execute(cSQLQuery)
                ::oSQLHistorico:RefreshCurrent()
                ::Generar_PDF(77,.T.)
                Wait_Off()
             ELSE
                cSQLQuery:= "UPDATE cat_clientes SET constancia_fiscal='Rechazado' WHERE "+;
                            "id_cliente='"+::oSQLHistorico:id_cliente+"'"
                AppData:oMySQLMain:Execute(cSQLQuery)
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
METHOD Timbrar_XML( oSender ) CLASS TFormFacturasFyV
   LOCAL lTimbrado,oSQLRecno,cSQLQuery

   lTimbrado := .F.
   IF ::oDBBrowse2:nRowSel > 0
      IF ::oSQLHistorico:RecCount() > 0
         IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
            IF !MsgBoxOG( "Timbrar Factura Electónica", ;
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
             lTimbrado:= ::TimbrarConPAC()
             Wait_Off()
             IF lTimbrado
                Wait_On( "Generando PDF...")
                cSQLQuery:= "UPDATE cat_clientes SET constancia_fiscal='Aprobado' WHERE "+;
                            "id_cliente='"+::oSQLHistorico:id_cliente+"'"
                AppData:oMySQLMain:Execute(cSQLQuery)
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
                cSQLQuery:= "UPDATE cat_clientes SET constancia_fiscal='Rechazado' WHERE "+;
                            "id_cliente='"+::oSQLClientes:id_cliente+"'"
                AppData:oMySQLMain:Execute(cSQLQuery)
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
// Timbra la factura seleccionada con el PAC configurado en cat_empresas.proveedor_pac,
// con el mismo procedimiento que BrwFacturasOG (Mod_Cfdi40.prg + TOreganoXML.prg).
// Sustituye a CrearCfdi40(), que dependia de la libreria facturista.
//
//    proveedor_pac = "sw-sapiens@produccion"  -> SW Sapiens, produccion
//    proveedor_pac = "sw-sapiens@pruebas"     -> SW Sapiens, pruebas
//------------------------------------------------------------------------------
METHOD TimbrarConPAC() CLASS TFormFacturasFyV
   LOCAL cSQLQuery,cUserXML_PAC,cUserDemo,nPos
   LOCAL lTimbrado := .F.

   // Detalle de la factura que se va a timbrar (misma consulta que BrwFacturasChange)
   cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                "FROM facturas_detalle AS detalle " + ;
                "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                "WHERE "+;
                "detalle.id_empresa='"    + ::oSQLHistorico:id_empresa + "' AND " + ;
                "detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+;
                "detalle.fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "'"
   WITH OBJECT ::oSQLDetalleMain
      :oDataSource := AppData:oMySQLMain
      :cSelect := cSQLQuery
      :Close()
      :lOpen := .T.
      IF !:lOpen
         :Close()
         Wait_Off()
         MsgStop( "No se puede abrir el detalle de la factura." )
         RETURN .F.
      ENDIF
   END WITH

   cUserXML_PAC:= AllTrim( ::oSQLEmpresas:proveedor_pac )
   nPos:= At( "@", cUserXML_PAC )
   cUserDemo:= IF( nPos > 0, SubStr( cUserXML_PAC, nPos+1 ), "" )
   cUserXML_PAC:= IF( nPos > 0, Left( cUserXML_PAC, nPos-1 ), cUserXML_PAC )

   IF cUserXML_PAC=="sw-sapiens"
      IF cUserDemo=="produccion"
         lTimbrado:= SW_Sapiens_Cfdi40( Self, .F. ) // timbrado de produccion
      ELSE
         lTimbrado:= SW_Sapiens_Cfdi40( Self, .T. ) // timbrado de pruebas
      ENDIF
   ELSE
      Wait_Off()
      MsgStop( "El proveedor de timbrado configurado es '" + AllTrim( ::oSQLEmpresas:proveedor_pac ) + "'." + CRLF + ;
               "Esta version timbra con SW Sapiens." + CRLF + CRLF + ;
               "Configure en la empresa el proveedor PAC como:" + CRLF + ;
               "   sw-sapiens@produccion   o   sw-sapiens@pruebas", ;
               "Timbrado CFDI 4.0" )
   ENDIF

RETURN lTimbrado

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormFacturasFyV
  LOCAL cDirXML,cFileXML,cCommand,cMes_Anio

  cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

  cDirXML := SetGetDirXML( cMes_Anio )

  cFileXML := cDirXML + "\" + ;
      AllTrim( ::oSQLEmpresas:NIF ) + ;
      IF(::oSQLHistorico:SERIE!=NIL, AllTrim( ::oSQLHistorico:SERIE ), "" ) + ;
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
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturasFyV
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   wapi_ShellExecute(0, "explore", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturasFyV
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   wapi_ShellExecute(0, "explore", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturasFyV
   LOCAL cMes_Anio,cDirXML,cFileXML,cDirPDF,cFilePDF,nCorreo,aCorreos,nCuantos,nRecNo
   LOCAL lEnviado,cCorreos,oClientes,cSQLQuery,cBodyEmail,xValor,cCorreoSeleccionado

   nCuantos := 0
   IF ::oDBBrowse2:nLen > 0
      nRecNo:= ::oSQLHistorico:Recno()
      cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
         StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

      cDirXML := SetGetDirXML( cMes_Anio )
      cDirPDF := SetGetDirPDF( cMes_Anio )

      cFileXML := cDirXML + "\" + ;
         AllTrim( ::oSQLEmpresas:NIF ) + ;
         AllTrim( ::oSQLHistorico:SERIE ) + ;
         AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"

      IF !File( cFileXML )
         MsgStop( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
                  cFileXML + CRLF + " GENERE el PDF! y despues ENVIE" )
         RETURN .F.
      ENDIF
      cFilePDF := cDirPDF + "\" + ;
         AllTrim( ::oSQLEmpresas:NIF ) + ;
         AllTrim( ::oSQLHistorico:SERIE ) + ;
         AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"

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
      :oMEMO_Body:Value := StrTran( cBodyEmail, "#FOLIO_FACTURA#", ::oSQLHistorico:FOLIO_FACTURA )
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
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormFacturasFyV

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD ReCalcularIVA( oSender ) CLASS TFormFacturasFyV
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
METHOD Cancelar_CFDI( oSender ) CLASS TFormFacturasFyV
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
                              ::oSQLHistorico:total )

  IF !Empty( cAcuse )
     cSQLQuery := AppData:oMySqlMain:BuildSQLSt( ;
                     "UPDATE facturas_historico SET acuse_sat=?,vigente='X' " + ;
                     "WHERE uuid=? AND id_empresa=?", cAcuse, cUUID, AppData:cIDCompany )
     AppData:oMySqlMain:Execute( cSQLQuery )
     MsgBoxOG( "Factura", "La Cancelación del CFDI " + cUUID + CRLF + cAcuse, "CANCELACIÓN EXITOSA!",,, .F. )
     ::oSQLHistorico:RefreshCurrent()
     ::oDBBrowse2:Refresh()
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormFacturasFyV

   ::oFolderPage2:lEnabled:= .F.
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   ::oTabCtrl:nIndex := 1
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   ::oFolderPage2:lEnabled  := .F.
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   ::oDBBrowse2:SetFocus(.T.)
   ::oDBBrowse2:GoRight()

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasFyV

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         // MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormFacturasFyV

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormFacturasFyV
   LOCAL cSQLQuery,oSQLCliente,dFechaPedido,cFolioPedido,nn

   IF ::oBrwDetalle:nLen==0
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
   IF Empty(::oED_NumeroRecibo:Value)
      ::oED_NumeroRecibo:Value:= ""
   ENDIF
   IF Empty( ::oED_FechaRecibo:Value )
      ::oED_FechaRecibo:Value:= Date()
   ENDIF
   IF Empty(::oED_NumeroOrden:Value)
      ::oED_NumeroOrden:Value:= ""
   ENDIF
   IF Empty( ::oED_FechaOrden:Value )
      ::oED_FechaOrden:Value:= Date()
   ENDIF
   TEXT INTO cSQLQuery
      UPDATE facturas_historico SET
      uso_cfdi=?, regimen_receptor=?, forma_pago=?, metodo_pago=?, tipo_impuesto=?, numero_orden=?,
      fecha_orden=?, numero_recibo=?, fecha_recibo=?
      WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
   ENDTEXT
   FOR nn:= 1 TO Len( ::oBrwPedidosFolios:aArrayData )
       dFechaPedido:= ::oBrwPedidosFolios:aArrayData[nn,1]
       cFolioPedido:= ::oBrwPedidosFolios:aArrayData[nn,2]
   NEXT
   cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
               ::oED_UsoCFDI:Value,::oED_Regimen:Value,::oED_FormaDePago:Value,;
               ::oED_MetodoDePago:Value,::oED_TipoDeImpuesto:Value,;
               ::oED_NumeroOrden:Value, ;
               DToS(::oED_FechaOrden:Value),;
               ::oED_NumeroRecibo:Value,;
               DToS(::oED_FechaRecibo:Value ),;
               ::oNE_FolioFactura:Value,;
               DToS(::oED_FechaFactura:Value),;
               AppData:cIDCompany )
   AppData:oMySQLMain:Execute( cSQLQuery )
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
METHOD CambiarTotales( oSender ) CLASS TFormFacturasFyV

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
METHOD Generar_PDF(nConFolio,lOpenPDF) CLASS TFormFacturasFyV
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,cMsgError,nError

   IF lOpenPDF==NIL
      lOpenPDF:= .F.
   ENDIF
   IF nConFolio==NIL
      nConFolio:= 77
   ENDIF
   Wait_On("Generando archivo PDF.. espere por favor")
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
                 aCFDI[7],aCFDI[1],aCFDI[2],aCFDI[3],aCFDI[4],aCFDI[6],aCFDI[5],aCFDI[9],;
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
      IF ::oSQLHistorico:VIGENTE == "X"
         :lCancelada:= .T.
      ENDIF
      IF ::oSQLHistorico:tipo_comprobante="P"
         :cEsComplemento:= "SI"
      ENDIF
      Wait_Off()
      IF :ImprimeFactura()
         :End( .F. )
      ENDIF
      IF HB_ISPOINTER( :pPdf )
         HPDF_Free( :pPdf )
      ENDIF
      IF lOpenPDF
         IF ! HB_FileExists( Application:cDirectory + "sumatrapdf.exe" )
            nError:= wapi_ShellExecute(0, 'open', cFilePDF, , 0, 0 )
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
METHOD GenerarPDFtoEmail() CLASS TFormFacturasFyV
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,hXML,lUUid

   cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"

   cFileXML:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLHistorico:SERIE ) + ;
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
      :New( cFileXML, cDirPDF, ::oSQLHistorico:PROPINA_VENTA)
      cFilePDF:= :cFilePDF
      IF ::oSQLHistorico:VIGENTE == "X"
         :lCancelada:= .T.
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
   END WITH

RETURN cFilePDF

//------------------------------------------------------------------------------
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormFacturasFyV

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormFacturasFyV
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
  ::oBrwDetalle:redraw()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormFacturasFyV

   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF
   ::oSQLDetalle:Delete()
   ::CalculaTotal(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormFacturasFyV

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
            ::oSQLDetalle:descripcion_item:= AllTrim( :oMEMO_Descripcion:value )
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
METHOD BtnComplementoINEClick( oSender ) CLASS TFormFacturasFyV
   WITH OBJECT TFormINE()
        :cID_FACTURA:= IF( ValType(::oNE_FolioFactura:Value)="N",;
                           AllTrim(Str(::oNE_FolioFactura:Value)), ;
                           AllTrim(::oNE_FolioFactura:Value) )
        :New()
        :ShowModal()
   END WITH
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoComprobanteExit( oSender, oNextCtl ) CLASS TFormFacturasFyV

   IF oSender:value=="N"
      ::oED_CondicionPago:Value:= ""
      ::oED_CondicionPago:lEnabled:= .F.
   ELSEIF oSender:value=="P" .OR. oSender:value=="T"
      IF oSender:value=="P"
      ENDIF
      ::oED_CondicionPago:Value:= ""
      ::oED_CondicionPago:lEnabled:= .F.
      ::oED_UsoCFDI:Value:= "P01"
      ::oED_UsoCFDI:lEnabled:= .F.
   ELSEIF oSender:value=="E"
      ::oED_UsoCFDI:Value:= "G02"
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn3GetData( oSender, Value, nImage ) CLASS TFormFacturasFyV
   DO CASE
      CASE Value == "S"; nImage := 6; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBrowseItems( oSender ) CLASS TFormFacturasFyV
   /*
   WITH OBJECT TFormItemsDetalle():New( Self )
      :ShowModal()
   END WITH
   */
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormFacturasFyV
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
  ::oFolderPage4:lEnabled:= .F.
  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerCountTimer( oSender ) CLASS TFormFacturasFyV
   LOCAL cSQLQuery, nRecs, dFechaUno, dFechaDos, cFechaUno, cFechaDos,nResult

   ::oTimerCount:Stop()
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
      ENDIF
      dFechaUno:= ::oED_FechaUnoFiltro:Value
      dFechaDos:= ::oED_FechaDosFiltro:Value
      cSQLQuery:= "SELECT count(*) FROM facturas_historico WHERE " + ;
                   "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                   "fecha_factura>='" + DToS(dFechaUno) + "' AND " + ;
                   "fecha_factura<='" + DToS(dFechaDos) + "' ORER BY "+;
                   "fecha_factura,folio_factura"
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
      ::oBrwDetalleMain:SaveState(.F.)
      WITH OBJECT ::oSQLClientes
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= cSQLQuery
         :Close()
         :lOpen := .T.
      END WITH
      ::oBrwDetalleMain:RestoreState(.T.)
      ::nContadoRec:= 0
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD TimerHoraFacturaTimer( oSender ) CLASS TFormFacturasFyV

   ::oNE_HoraFactura:Value:= Time()

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column1GetData( oSender, Value, nImage ) CLASS TFormFacturasFyV
   IF ValType(Value)=="C"
      DO CASE
      CASE Value == "P"; nImage := 1; Value := ""
      CASE Value == "T"; nImage := 2; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      ENDCASE
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column2GetData( oSender, Value, nImage ) CLASS TFormFacturasFyV
   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column3GetData( oSender, Value, nImage ) CLASS TFormFacturasFyV
   DO CASE
   CASE Value == "S"; nImage := 6; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage ) CLASS TFormFacturasFyV

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormFacturasFyV
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]>0
     IF !::oBrwNotasDeVenta:IsMultipleEdit() .and. !lCanceled
         ::oBrwNotasDeVenta:SetValue( 6, Value )
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit ) CLASS TFormFacturasFyV
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]=0
     RETURN .F.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2RClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasFyV

   oSender:Showpopupmenu( ::oPM_BrowseMain, nCol, nRow )

RETURN Nil

//------------------------------------------------------------------------------
METHOD CopyFolioFactura() CLASS TFormFacturasFyV

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:folio_factura )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormFacturasFyV

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:uuid )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormFacturasFyV

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:rfc_cliente )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearComplementoPago() CLASS TFormFacturasFyV

  ::oDBBrowse2:cargo:= ::oSQLHistorico:folio_factura
  ::AddFacturaPagos(444)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormFacturasFyV
  LOCAL nn,cSQLQuery,oSQLDoctosR,aClientes,aID_Cliente,aFormasPago

  IF nDesdeMenu == NIL
     nDesdeMenu:= 555
  ENDIF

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

  cSQLQuery:= "SELECT id_cliente,nif FROM cat_clientes WHERE nif='XAXX010101000'"
  aID_Cliente:= AppData:oMySQLMain:QueryArray( cSQLQuery )
   Wait_Off()
   ::oTabCtrl:nIndex:= 3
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
   WITH OBJECT ::oCbxFormaPago_Pagos
        :aItems:= ArrayCol( aFormasPago, 1, 2 )
        :aItemsBound:= ArrayCol( aFormasPago, 1 )
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxComprobante_Pagos
        :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                    "(N)-Nómina", "(P)-Pago" }
        :aItemsBound:= { "I", "E", "T", "N", "P" }
        :nIndex:= 5
   END WITH
   WITH OBJECT ::oCbxMetodoPago_Pagos
      :aItems:= { "PUE Pago en una sola exhibición", ;
                  "PIP Pago inicial y parcialidades", ;
                  "PPD Pago en parcialidades o diferido", ;
                  "Sin Método de Pago" }
      :aItemsBound := { "PUE", "PIP", "PPD", "SMP" }
      :Value:= "SMP"
   END WITH
   WITH OBJECT ::oCbxTipoIvaPagos
        :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
   END WITH
   ::oED_UsoCFDIPagos:Value:= "CP01"
   ::oNE_NombreUsoPagos:Value:= "Pagos"
   ::oED_UsoCFDIPagos:lEnabled:= .F.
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
   ::oED_MontoDelPago:Value:= 0
   ::nCapturaItem:= 0
   ::lEditarPago:= .F.
   ::oED_FolioInternoPagos:Value:= ""
   ::oNE_UUID_Pagos:Value:= ""
   IF nDesdeMenu==444
      IF ::oBrwUUID:nlen > 0
         ::oDBBrowse2:cargo:= ""
      ENDIF
      ::oED_RfcPagos:Value:= ::oSQLHistorico:rfc_cliente
      ::oED_FolioInternoPagos:Value:= ::oDBBrowse2:cargo
   ELSE
      ::oED_RfcPagos:Value:= Space(20)
   ENDIF
   ::oED_FechaCfdiPagos:SetFocus(.T.)
  RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormFacturasFyV
  LOCAL cSQLQuery,lEditarCliente,cFolioFactura,dFechaFactura,cID_Cliente,cRFC_Cliente

  ::oTimerCount:Stop()
  ::oSQLHistorico:RefreshCurrent()
  //
  IF ::oSQLHistorico:id_cliente!=NIL
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
               "nif='"  + ::oSQLHistorico:rfc_cliente + "' AND "+;
               "id_cliente='" + AllTrim(::oSQLHistorico:id_cliente) + "'"
  ELSE
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
               "nif='"  + ::oSQLHistorico:rfc_cliente + "'"
  ENDIF
  WITH OBJECT ::oSQLClientes
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= cSQLQuery
      :Close()
      :lOpen := .T.
  END WITH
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
METHOD CambiarFechaHora() CLASS TFormFacturasFyV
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
     // ::oBtnRefresh:Click()
     ::oSQLHistorico:RefreshCurrent()
     ::oDBBrowse2:oDataSet:RefreshCurrent()
  ENDIF
  RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaTotalGlobal( lGrabarTotales ) CLASS TFormFacturasFyV
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, aClientes
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   ::oNE_SubTGlobalSIA:Value:= 0
   ::oNE_IvaGlobalSIA:Value:= 0
   ::oNE_DesctoGlobalSIA:Value:= 0
   ::oNE_TotalGlobalSIA:Value:= 0
   nIva := 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         IF ::oSQLDetalle:iva_porciento>0
            IF ::oSQLDetalle:descuento>0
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
         :Skip()
      ENDDO
   END WITH
   ::oNE_TotalGlobalSIA:Value:= (::oNE_SubTGlobalSIA:Value-::oNE_DesctoGlobalSIA:Value) +::oNE_IvaGlobalSIA:Value
   //::oNE_TotalGlobalSIA:Value:= (::oNE_SubTGlobalSIA:Value-::oNE_DesctoGlobalSIA:Value) +::oNE_IvaGlobalSIA:Value
   IF lGrabarTotales
      cSQLQuery:= "UPDATE facturas_historico SET "+;
                  "sumatoria='"+ AllTrim(Str(::oNE_SubTGlobalSIA:Value))+"',"+;
                  "iva='"+ AllTrim(Str(::oNE_IvaGlobalSIA:Value))+"',"+;
                  "descuentos='"+ AllTrim(Str(::oNE_DesctoGlobalSIA:Value))+"', "+;
                  "total='"+ AllTrim(Str(::oNE_TotalGlobalSIA:Value))+"'"+;
                  "WHERE "+;
                  "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                  "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                  "id_empresa='"+::oSQLHistorico:id_empresa+"'"
      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oSQLHistorico:RefreshCurrent()
   ENDIF

   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD BuscarClienteEnSia() CLASS TFormFacturasFyV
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
METHOD BtnDRsClick( oSender ) CLASS TFormFacturasFyV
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
METHOD BtnAddDRClick( oSender ) CLASS TFormFacturasFyV

   ::oED_FolioInternoPagos:Value:= ""
   ::oNE_UUID_Pagos:Value:= ""
   ::oCbxMetodoPagoDR:nIndex:= 0
   ::oED_Parcialidad_Pagos:Value:= 1
   ::oED_SubTotalPago:Value:= 0
   ::oED_IvaPago:Value:= 0
   ::oED_ImportePagado:Value:= 0
   ::oED_SaldoAnt_Pagos:Value:= 0
   ::oED_SaldoIns_Pagos:Value:= 0

   ::oED_FolioInternoPagos:lEnabled:= .T.
   ::oED_Parcialidad_Pagos:lEnabled:= .T.
   ::oED_ImportePagado:lEnabled:= .T.
   ::oED_SaldoAnt_Pagos:lEnabled:= .T.
   ::oED_SaldoIns_Pagos:lEnabled:= .T.
   ::oCbxMetodoPagoDR:lEnabled:= .T.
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
   ::oBtnOkPagos:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarPagosClick( oSender ) CLASS TFormFacturasFyV
  LOCAL nFolCompra,nSumatoria,nTotalIva,nTotalPagos,oSQLDoctos
  LOCAL nFolioFactura,cSQLQuery,aItem,aClientes,oSQLEmpresa,dFechaFactura,xFolioFactura
  LOCAL aLastFolios,nFolio,nLen,aFolios,nLastFolio,nImporte,oSQLDoctosR

  IF ::oSQLDoctosDR:RecCount()=0
     MsgStop("Es necesario que capture los Documentos Relacionados al pago", "CFDI 4.0")
     RETURN .F.
  ENDIF
  Wait_On("Grabando complemento de pago..","CFDI 4.0")
  IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:Cancel()
  ENDIF
  IF !Empty( AllTrim( ::oNE_ClaveClientePagos:Value ) )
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
                   "WHERE nif='"  + ::oED_RfcPagos:Value + "' AND "+;
                   "id_cliente='" + AllTrim( ::oNE_ClaveClientePagos:Value ) + "'"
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
                  "FROM cat_clientes WHERE nif='" + AllTrim(::oED_RfcPagos:Value) + "'"
  ENDIF
  WITH OBJECT ::oSQLClientes
     :oDataSource:= AppData:oMySQLMain
     :cSelect:= cSQLQuery
     :Close()
     :lOpen := .T.
  END WITH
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

         ::oSQLPagos:id_empresa:= AppData:cIDCompany
         ::oSQLPagos:folio_factura:= "B"+StrZero(nFolioFactura,6)
         ::oSQLPagos:fecha_factura:= ::oED_FechaCfdiPagos:Value
         ::oSQLPagos:fecha_pago:= ::oED_FechaCfdiPagos:Value
         ::oSQLPagos:hora_factura:= Time()
         ::oSQLPagos:id_cliente:=  ::oNE_ClaveClientePagos:Value
         ::oSQLPagos:rfc_cliente:= ::oED_RfcPagos:Value
         ::oSQLPagos:tipo_cfdi:= "Pagos"
         ::oSQLPagos:tipo_comprobante:= "P"
         ::oSQLPagos:estatus:= "P"
         ::oSQLPagos:send_email:= "N"
         ::oSQLPagos:vigente:= "S"
         ::oSQLPagos:iva_porciento:= 0
         ::oSQLPagos:iva:= 0
         ::oSQLPagos:tipo_adenda:= "Ninguna"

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
      dFechaFactura:= ::oED_FechaCfdiPagos:Value
      xFolioFactura:= "B"+StrZero(nFolioFactura,6)

      WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT * FROM facturas_detalle WHERE " + ;
                      "id_empresa='"  + AppData:cIDCompany + "' AND " + ;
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
      dFechaFactura:= ::oED_FechaCfdiPagos:Value
      xFolioFactura:= ::oNE_FolioFacturaPagos:Value

      ::oSQLPagos:fecha_factura:= ::oED_FechaCfdiPagos:Value
      ::oSQLPagos:fecha_pago:= ::oED_FechaCfdiPagos:Value
      ::oSQLPagos:hora_factura:= Time()
      ::oSQLPagos:id_cliente := ::oNE_ClaveClientePagos:Value
      ::oSQLPagos:rfc_cliente:= ::oED_RfcPagos:Value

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
   ENDIF
   cSQLQuery:= "DELETE FROM facturas_detalle WHERE "+;
               "id_empresa='" + AppData:cIDCompany + "' AND " + ;
               "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
               "folio_factura='" + AllTrim(::oSQLHistorico:folio_factura) + "'"
   AppData:oMySQLMain:Execute( cSQLQuery )

   cSQLQuery:= "DELETE FROM det_complemento_pagos WHERE " +;
               "id_empresa='"    + AppData:cIDCompany + "' AND " + ;
               "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' AND "+;
               "folio_factura='" + AllTrim(::oSQLHistorico:folio_factura) + "'"
   AppData:oMySQLMain:Execute( cSQLQuery )

   cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE '0'"
   oSQLDoctosR:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLDoctosR:nCursorLocation:= adUseClient
   oSQLDoctosR:nCursorType:= adOpenDynamic
   oSQLDoctosR:nLockType:= adLockOptimistic
   oSQLDoctosR:Open()

   nSumatoria:= 0
   nTotalIva:= 0
   nTotalPagos:= 0

   ::oSQLDoctosDR:GoTop()
   DO WHILE !::oSQLDoctosDR:Eof()
      nSumatoria+= ::oSQLDoctosDR:subtotal_pago
      nTotalIva+= ::oSQLDoctosDR:iva_pago
      nTotalPagos+= ::oSQLDoctosDR:importe_pago

      oSQLDoctosR:AddNew()
      oSQLDoctosR:id_empresa:= AppData:cIDCompany
      oSQLDoctosR:folio_factura:= ::oSQLPagos:folio_factura
      oSQLDoctosR:fecha_factura:= ::oSQLPagos:fecha_factura
      oSQLDoctosR:folio_interno:= ::oSQLDoctosDR:folio_interno
      oSQLDoctosR:uuid:= ::oSQLDoctosDR:uuid
      oSQLDoctosR:metodo_pago:= ::oSQLDoctosDR:metodo_pago
      oSQLDoctosR:moneda_pago:= ::oSQLDoctosDR:moneda_pago
      oSQLDoctosR:tipo_cambio_pago:= ::oSQLDoctosDR:tipo_cambio_pago
      oSQLDoctosR:num_parcialidad:= ::oSQLDoctosDR:num_parcialidad
      oSQLDoctosR:importe_pago:= ::oSQLDoctosDR:importe_pago
      oSQLDoctosR:iva_pago:= ::oSQLDoctosDR:importe_pago
      oSQLDoctosR:subtotal_pago:= ::oSQLDoctosDR:subtotal_pago
      oSQLDoctosR:saldo_insoluto:= ::oSQLDoctosDR:saldo_insoluto
      oSQLDoctosR:Update()

      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= AppData:cIDCompany
      ::oSQLDetalle:folio_factura:= ::oSQLPagos:folio_factura
      ::oSQLDetalle:fecha_factura:= ::oSQLPagos:fecha_factura
      ::oSQLDetalle:id_item:= "ACT01"
      ::oSQLDetalle:nom_item:= "Pago - UUID: <"+;
         AllTrim(::oSQLDoctosDR:folio_interno)+ "  "+AllTrim(::oSQLDoctosDR:uuid)
      ::oSQLDetalle:unidad:= ""
      ::oSQLDetalle:tipo_iva:= "Sin IVA"
      ::oSQLDetalle:cantidad:= 1
      ::oSQLDetalle:precio:= ::oSQLDoctosDR:importe_pago
      ::oSQLDetalle:precio_iva:= 0
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:subtotal:= ::oSQLDoctosDR:importe_pago
      ::oSQLDetalle:total:= ::oSQLDoctosDR:importe_pago
      ::oSQLDetalle:unidad_sat:= "ACT"
      ::oSQLDetalle:clave_sat:= "84111506"
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal_descuentos:= 0
      ::oSQLDetalle:subtotal_coniva:= 0
      ::oSQLDetalle:iva_importe:= 0
      ::oSQLDetalle:Update()
      ::oSQLDoctosDR:Skip()
   ENDDO
   IF ::oSQLPagos:lOnAppend() .OR. ::oSQLPagos:lOnEdit()
      ::oSQLPagos:Cancel()
   ENDIF

   TEXT INTO cSQLQuery
      UPDATE facturas_historico SET
      sumatoria=?, iva=?, total=? WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
   ENDTEXT

   cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                           AllTrim(Str(nTotalPagos)), ;
                           AllTrim(Str(nTotalIva)), ;
                           AllTrim(Str(nTotalPagos)), ;
                           xFolioFactura, ;
                           DToS(dFechaFactura), ;
                           AppData:cIDCompany )
   AppData:oMySQLMain:Execute( cSQLQuery )
   Wait_Off()
   ::oSQLPagos:Refresh()
   ::oSQLHistorico:Refresh()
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
   ::lEditarPago:= .F.
   ::oBtnEjecutar:Click()
   ::oDBBrowse2:GoBottom()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelDRClick( oSender ) CLASS TFormFacturasFyV

  ::oBrwUUID:Delete()
  //::oED_MontoDelPago:Value:= ::oED_MontoDelPago:Value + ::oSQLDoctosDR:importe_pago

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column13DrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormFacturasFyV
   IF ::oSQLHistorico:tipo_comprobante == "P"
      SelectObject( hDC, ::oFontNegrita:Handle )
      nClrText:= 0xB30000
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD OpenFolders( oSender ) CLASS TFormFacturasFyV
  LOCAL cNameDIR,cSQLQuery
  STATIC cRFC_Emisor

  IF cRFC_Emisor==NIL
     cSQLQuery  := "SELECT nif FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
     cRFC_Emisor:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  ENDIF
  cNameDIR:= Application:cDirectory + "EMPRESAS"
  cNameDIR:= cNameDIR + "\" + AllTrim( cRFC_Emisor )
  cNameDIR:= cNameDIR + "\SAT"

  wapi_ShellExecute(0, "explore", cNameDIR,,, SW_SHOWNORMAL)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ReportesDeFacturas(nItem) CLASS TFormFacturasFyV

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
METHOD BtnCambiarFechaClick( oSender ) CLASS TFormFacturasFyV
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
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturasFyV
   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
      :lClienteSIA:= .F.
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::cID_Cliente := :cID_Cliente
         ::oNE_ClaveCliente:Value := :cID_Cliente
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturasFyV
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  aClientes:= {}
  IF ( oNextCtl == ::oED_FormaDePago ) .OR. ;
     ( oNextCtl == ::oED_MetodoDePago) .OR. ;
     ( oNextCtl == ::oED_TipoDeImpuesto) .OR. ;
     ( oNextCtl == ::oED_UsoCFDI) .OR. ;
     ( oNextCtl == ::oED_Regimen) .OR. ;
     ( oNextCtl == ::oGB_Aceptar    ) .OR. ;
     ( oNextCtl == ::oFolderPage8 ) .OR. ;
     ( oNextCtl == ::oCbxFormaPago_Pagos ) .OR. ;
     ( oNextCtl == ::oCbxMetodoPago_Pagos ) .OR. ;
     ( oNextCtl == ::oED_UsoCFDIPagos ) .OR. ;
     ( oNextCtl == ::oED_RegimenPagos ) .OR. ;
     ( oNextCtl == ::oED_PorCienIvaPagos )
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
                :lClienteSIA:= .T.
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
                 "WHERE nif='" + AllTrim(oSender:value) + "' AND "+;
                 "id_cliente='"+::oNE_ClaveCliente:Value+"'"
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
             :oFolderPage1:lEnabled:= .F.
             :oFolderClientes:nIndex:= 2
             :oFolderPage1:Hide()
             :lClienteSIA:= .T.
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
                IF ::oSQLClientes:RecCount()>0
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
                :oFolderPage1:lEnabled:= .F.
                :oFolderClientes:nIndex:= 2
                :oFolderPage1:Hide()
                :lClienteSIA:= .T.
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
                   IF ::oSQLClientes:RecCount()>0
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
METHOD BtnCheckBoxClick( oSender ) CLASS TFormFacturasFyV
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
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormFacturasFyV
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
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormFacturasFyV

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
METHOD BtnEjecutarClick( oSender ) CLASS TFormFacturasFyV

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

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormFacturasFyV

  WITH OBJECT TFormTablaSAT():New()
       :oFolderSAT:nIndex:= 3
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_item
          ::oNE_RegimenReceptor:Value:= :cNOM_Item
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormFacturasFyV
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
METHOD EditDiasCreditoExit( oSender, oNextCtl ) CLASS TFormFacturasFyV

   IF ( oNextCtl == ::oBrwPedidosFolios ) .OR. ;
      ( oNextCtl == ::oBtnBmp1 ) .OR.;
      ( oNextCtl == ::oBtnBmp2 ) .OR.;
      ( oNextCtl == ::oDE_FechaPedidos ) .OR.;
      ( oNextCtl == ::oED_FolioPedidos )
      RETURN .T.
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
   IF oSender:value > 0
      ::oNE_FechaPago:Value := ::oED_FechaFactura:Value + oSender:value
   ELSE
      ::oNE_FechaPago:Value := ""
   ENDIF
   IF ::oED_RFC:Value=="DLI931201MI9"
      ::oDE_FechaPedidos:SetFocus(.T.)
      RETURN .T.
   ENDIF
   ::oBtnAddItem:SetFocus(.t.)
   ::oBtnAddItem:Click()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ModImprimir( oSender ) CLASS TFormFacturasFyV
   LOCAL cFileXML,cDirPDF,cMES_ANIO,cFilePDF

   IF ::oDBBrowse2:nRowSel > 0
      WITH OBJECT TFormImprimirCFDI():New(Self)
           :ShowModal()
           IF :nModalResult==mrOK
              IF :nQueSeImprime == 888
                 ::PrinterCFDI_Carta()
              ELSEIF :nQueSeImprime == 777
              ENDIF
           ENDIF
      END WITH
   ENDIF

RETURN Nil

#include "fastreph.ch"

//------------------------------------------------------------------------------
METHOD PrinterCFDI_Carta( oSender, oNextCtl ) CLASS TFormFacturasFyV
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
METHOD BtnDoctosClick( oSender ) CLASS TFormFacturasFyV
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
METHOD ED_FolioFacturaPagosExit( oSender, oNextCtl ) CLASS TFormFacturasFyV
   LOCAL cSQLQuery,oSQLPagos,nParcialidad

   ::oED_Parcialidad_Pagos:Value:= 1
   ::oED_SaldoAnt_Pagos:Value:= 0.00
   ::oED_SaldoIns_Pagos:Value:= 0.00
   ::oED_ImportePagado:Value:= 0.00
   ::oED_SubTotalPago:Value:= 0.00
   ::oED_IvaPago:Value:= 0.00
  IF ( oNextCtl == ::oED_RfcPagos  ) .OR. ;
     ( oNextCtl == ::oBtnUndoPagos    ) .OR. ;
     ( oNextCtl == ::oCbxComprobante_Pagos ) .OR. ;
     ( oNextCtl == ::oED_FechaCfdiPagos ) .OR. ;
     ( oNextCtl == ::oED_MonedaDR ) .OR. ;
     ( oNextCtl == ::oED_Parcialidad_Pagos ) .OR. ;
     ( oNextCtl == ::oED_ImportePagado ) .OR. ;
     ( oNextCtl == ::oED_SaldoAnt_Pagos ) .OR. ;
     ( oNextCtl == ::oED_SaldoIns_Pagos ) .OR. ;
     ( oNextCtl == ::oCbxMetodoPagoDR )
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
      nParcialidad:= 1
      IF oSQLPagos:num_parcialidad!=NIL
         IF ValType( oSQLPagos:num_parcialidad ) == "N"
            IF oSQLPagos:num_parcialidad>0
               nParcialidad:= oSQLPagos:num_parcialidad
            ELSE
              nParcialidad:= 1
            ENDIF
         ELSE
            nParcialidad:= 1
         ENDIF
      ELSE
         nParcialidad:= 1
      ENDIF
      ::oNE_ClaveClientePagos:Value:= oSQLPagos:id_cliente
      ::oNE_UUID_Pagos:Value:= oSQLPagos:uuid
      ::oED_RfcPagos:Value:= oSQLPagos:rfc_cliente
      ::oED_Parcialidad_Pagos:Value:= nParcialidad
      ::oED_SaldoAnt_Pagos:Value:= oSQLPagos:total_saldos
      ::oED_SaldoIns_Pagos:Value:= 0.00
      ::oED_ImportePagado:Value:= oSQLPagos:total
      ::oED_SubTotalPago:Value:= oSQLPagos:total
      oSQLPagos:End()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkDRClick( oSender ) CLASS TFormFacturasFyV

   IF ::oSQLDoctosDR:lOnAppend() .OR. ::oSQLDoctosDR:lOnEdit()
      ::oSQLDoctosDR:id_empresa:= AppData:cIDCompany
      ::oSQLDoctosDR:folio_factura:= ::oNE_FolioFacturaPagos:Value
      ::oSQLDoctosDR:fecha_factura:= ::oED_FechaCfdiPagos:Value
      ::oSQLDoctosDR:folio_interno:= ::oED_FolioInternoPagos:Value
      ::oSQLDoctosDR:uuid:= ::oNE_UUID_Pagos:Value
      ::oSQLDoctosDR:moneda_pago:= ::oED_MonedaDR:Value
      ::oSQLDoctosDR:tipo_cambio_pago:= 1.00
      ::oSQLDoctosDR:num_parcialidad:= ::oED_Parcialidad_Pagos:Value
      ::oSQLDoctosDR:subtotal_pago:= ::oED_SubTotalPago:Value
      ::oSQLDoctosDR:iva_pago:= ::oED_IvaPago:Value
      ::oSQLDoctosDR:importe_pago:= ::oED_ImportePagado:Value
      ::oSQLDoctosDR:saldo_anterior:= ::oED_SaldoAnt_Pagos:Value
      ::oSQLDoctosDR:saldo_insoluto:= ::oED_SaldoIns_Pagos:Value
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
   ::oBtnOkPagos:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnUndoDRClick( oSender ) CLASS TFormFacturasFyV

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

METHOD BV_SiaPedidosCheckState( oSender ) CLASS TFormFacturasFyV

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

//------------------------------------------------------------------------------
METHOD BtnImportarPedidosClick( oSender ) CLASS TFormFacturasFyV
   LOCAL cSQLQuery,oSQLPedidos,oSQLDetalle,cFolio,aCLientes,oEmpresa,lExecutar
   LOCAL nFolioFactura,nLastFolio,aLastFolios,nLen,aFolios,cSerieFactura,nn

   IF Len( ::oBrwPedidosFolios:aArrayData ) == 0
      RETURN .F.
   ENDIF

   Wait_On("Importando pedidos..")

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
          MsgStop("No existe el Pedido Seleccionado"+CRLF+;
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
          ::oSQLHistorico:IVA_PORCIENTO:= 0
          ::oSQLHistorico:IVA:= 0
      	 // ::oSQLHistorico:tipo_comprobante:= "I"
          ::oSQLHistorico:USO_CFDI:= ::oED_UsoCFDI:Value
          ::oSQLHistorico:REGIMEN_RECEPTOR:= ::oED_Regimen:Value
          ::oSQLHistorico:forma_pago:= ::oED_FormaDePago:value
          ::oSQLHistorico:metodo_pago:= ::oED_MetodoDePago:value
          ::oSQLHistorico:tipo_impuesto:= ::oED_TipoDeImpuesto:value
          IF oSQLPedidos:FieldExist("numero_orden")
             IF oSQLPedidos:numero_orden!=NIL
                ::oSQLHistorico:numero_orden:= oSQLPedidos:numero_orden
             ENDIF
          ENDIF
          IF oSQLPedidos:FieldExist("numero_recibo")
             IF oSQLPedidos:numero_recibo!=NIL
                ::oSQLHistorico:numero_recibo:= oSQLPedidos:numero_recibo
             ENDIF
          ENDIF
          IF oSQLPedidos:FieldExist("fecha_orden")
             IF oSQLPedidos:fecha_orden!=NIL
                ::oSQLHistorico:fecha_orden:= oSQLPedidos:fecha_orden
             ENDIF
          ENDIF
          IF oSQLPedidos:FieldExist("fecha_recibo")
             IF oSQLPedidos:fecha_recibo!=NIL
                ::oSQLHistorico:fecha_recibo:= oSQLPedidos:fecha_recibo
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
      ENDIF // aqui

      WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT * FROM facturas_detalle " + ;
                      "WHERE "+;
                      "id_empresa='"  + ::oSQLHistorico:id_empresa + "' and " + ;
                      "folio_factura='" + ::oSQLHistorico:folio_factura + "' and "+;
                      "fecha_factura='" + DToS(::oSQLHistorico:fecha_factura) + "' "+;
                      "ORDER BY id_empresa,folio_factura"
           :Close()
           :lOpen:= .T.
           IF !:lOpen
              Wait_Off()
              MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                       :cLastError, "Error de conexion.." )
              RETURN NIL
           ENDIF
      END WITH

      oSQLDetalle:GoTop()
      DO WHILE !oSQLDetalle:EOF()
         ::oSQLDetalle:AddNew()
         ::oSQLDetalle:id_empresa:= ::oSQLHistorico:id_empresa
         ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
         ::oSQLDetalle:fecha_factura:= ::oSQLHistorico:fecha_factura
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
         ::oSQLDetalle:Update()
         oSQLDetalle:Skip()
         ::oBrwDetalle:Refresh()
      ENDDO

   NEXT
   oSQLDetalle:= NIL
   oEmpresa   := NIL
   oSQLPedidos:= NIL
   ::oSQLDetalle:Refresh()
   Wait_Off()
   ::CalculaTotal(.T.)
   ::oBrwDetalle:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IVAExit( oSender, oNextCtl ) CLASS TFormFacturasFyV

   ::oBtnAddItem:SetFocus(.t.)
   ::oBtnAddItem:Click()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormFacturasFyV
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
METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormFacturasFyV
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
METHOD ED_MetodoDePagoBtnClick( oSender, Value ) CLASS TFormFacturasFyV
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
METHOD ED_MetodoDePagoExit( oSender, oNextCtl ) CLASS TFormFacturasFyV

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
METHOD ED_TipoDeImpuestoBtnClick( oSender, Value ) CLASS TFormFacturasFyV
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
METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl ) CLASS TFormFacturasFyV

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
METHOD Crear_PDF( oSender ) CLASS TFormFacturasFyV
   ::Generar_PDF(77,.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_SaldoIns_PagosExit( oSender, oNextCtl ) CLASS TFormFacturasFyV
  ::oBtnOkDR:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwUUIDChange( oSender, lBookMarkChanged ) CLASS TFormFacturasFyV

  ::oED_FolioInternoPagos:Value:= ::oSQLDoctosDR:folio_interno
  ::oED_MonedaDR:Value:= ::oSQLDoctosDR:moneda_pago
  ::oNE_UUID_Pagos:Value:= ::oSQLDoctosDR:uuid
  ::oCbxMetodoPagoDR:Value:= ::oSQLDoctosDR:metodo_pago
  ::oED_Parcialidad_Pagos:Value:= ::oSQLDoctosDR:num_parcialidad
  ::oED_SubTotalPago:Value:= ::oSQLDoctosDR:subtotal_pago
  ::oED_IvaPago:Value:= ::oSQLDoctosDR:iva_pago
  ::oED_ImportePagado:Value:= ::oSQLDoctosDR:importe_pago
  ::oED_SaldoAnt_Pagos:Value:= ::oSQLDoctosDR:saldo_anterior
  ::oED_SaldoIns_Pagos:Value:= ::oSQLDoctosDR:saldo_insoluto

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaReciboExit( oSender, oNextCtl ) CLASS TFormFacturasFyV
  ::oBrwDetalle:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD RedondearTotales( oSender ) CLASS TFormFacturasFyV
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, oSQLCliente
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   IF MsgYesNo( "ESTE PROCESO SOLO REDONDEA LOS TOTALES DE LA FACTURA, DESEA CONTINUAR", "OreganoGourmet")

      nRecNo := ::oSQLDetalleMain:RecNo()

      ::oNE_SubTotalSIA:Value:= 0
      ::oNE_DescuentoSIA:Value := 0
      ::oNE_IVAsia:Value:= 0
      ::oNE_TotalSIA:Value:= 0

      nIva := 0
      WITH OBJECT ::oSQLDetalleMain
         :GoTop()
         DO WHILE ! :Eof()
            IF ::oSQLDetalleMain:iva_porciento>0
               IF ::oSQLDetalleMain:descuento>0
                  ::oNE_SubTotalSIA:Value += ::oSQLDetalleMain:subtotal // val(cSubTotalIVA)
                  ::oNE_IVAsia:Value += ::oSQLDetalleMain:iva_importe // Val(cSubTotalIVA)
                  ::oNE_DescuentoSIA:Value+= ::oSQLDetalleMain:descuento // Val(cSubTotalIVA)
               ELSE
                  ::oNE_SubTotalSIA:Value += ::oSQLDetalleMain:subtotal_coniva // val(cSubTotalIVA)
                  ::oNE_IVAsia:Value += ::oSQLDetalleMain:iva_importe // Val(cSubTotalIVA)
               ENDIF
            ELSE
               ::oNE_SubTotalSIA:Value+= ::oSQLDetalleMain:total // Val(cSubTotalIVA)
               ::oNE_TotalSIA:Value+= ::oSQLDetalleMain:total // Val(cSubTotalIVA)
               ::oNE_DescuentoSIA:Value+= ::oSQLDetalleMain:descuento // Val(cSubTotalIVA)
            ENDIF
            ::oNE_TotalSIA:Value+= ::oSQLDetalleMain:total // Val(cSubTotalIVA)
            IF :fecha_factura != ::oED_FechaFactura:Value
               :Edit()
               :fecha_factura:= ::oED_FechaFactura:Value
               :Update()
            ENDIF
            :Skip()
         ENDDO
      END WITH
      ::oNE_TotalSIA:Value:= ( Round(::oNE_SubTotalSIA:Value,2)-::oNE_DescuentoSIA:Value) + ;
                                     ::oNE_IVAsia:Value
      IF ::oSQLHistorico:lOnEdit() .OR. ::oSQLHistorico:lOnAppend()
         ::oSQLHistorico:Cancel()
      ENDIF
      TEXT INTO cSQLQuery
         UPDATE facturas_historico SET sumatoria=?, iva=?, total=?, descuentos=?
         WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
      ENDTEXT
      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                              AllTrim(Str(::oNE_SubTotalSIA:Value)), ;
                              AllTrim(Str(::oNE_IVAsia:Value)), ;
                              AllTrim(Str(::oNE_TotalSIA:Value)), ;
                              AllTrim(Str(::oNE_DescuentoSIA:Value)), ;
                              ::oSQLHistorico:folio_factura, ;
                              DToS(::oSQLHistorico:fecha_factura), ;
                              ::oSQLHistorico:id_empresa )
      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oSQLHistorico:Refresh()

      ::oSQLDetalleMain:GoTo( nRecNo )
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD ToolBarItemPagos( oSender ) CLASS TFormFacturasFyV
  ::AddFacturaPagos()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddItemClick( oSender ) CLASS TFormFacturasFyV
   LOCAL cFolio

   IF At("P", ::oED_FolioPedidos:Value )==0
      cFolio:= "P"+StrZero( Val(::oED_FolioPedidos:Value),6)
   ELSE
      cFolio:= ::oED_FolioPedidos:Value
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
METHOD BtnDelItemClick( oSender ) CLASS TFormFacturasFyV

   IF ::oBrwPedidosFolios:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF

  ::oBrwPedidosFolios:DelRow()

RETURN Nil

//------------------------------------------------------------------------------
