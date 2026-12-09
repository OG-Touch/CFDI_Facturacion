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

STATIC nLenPagos

CLASS TFormFacturasTPV FROM TForm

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
   COMPONENT oLabel76
   COMPONENT oLabel77
   COMPONENT oLabel80
   COMPONENT oLabel79
   COMPONENT oLabel78
   COMPONENT oLabel82
   COMPONENT oLabel83
   COMPONENT oLabel94
   COMPONENT oLabel93
   COMPONENT oLabel96
   COMPONENT oLabel98
   COMPONENT oLabel97
   COMPONENT oLabel85
   COMPONENT oLabel86
   COMPONENT oLabel87
   COMPONENT oLabel88
   COMPONENT oLabel89
   COMPONENT oLabel90
   COMPONENT oLabel91
   COMPONENT oLabel100
   COMPONENT oLabel101
   COMPONENT oLabel103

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
   COMPONENT oNE_Sumatoria
   COMPONENT oNE_PorCienDescto
   COMPONENT oNE_ImporteDescuento
   COMPONENT oNE_SubDescuento
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_TotalGeneral
   COMPONENT oBevel8
   COMPONENT oNE_SubIVA
   COMPONENT oSP_DatosCliente
   COMPONENT oBV_Adorno1
   COMPONENT oNE_FolioFactura
   COMPONENT oNE_HoraFactura
   COMPONENT oED_RFC
   COMPONENT oCbxMetodoPago
   COMPONENT oCbxFormaPago
   COMPONENT oLB_IVA
   COMPONENT oED_IVA
   COMPONENT oED_Descuento
   COMPONENT oED_DiasCredito
   COMPONENT oNE_FechaPago
   COMPONENT oBV_Escuelas
   COMPONENT oBevel12
   COMPONENT oNE_ClaveCliente
   COMPONENT oGB_Aceptar
   COMPONENT oGB_Cancelar
   COMPONENT oBV_Clientes
   COMPONENT oNE_CodeCliente
   COMPONENT oNE_Domicilio
   COMPONENT oNE_Colonia
   COMPONENT oNE_Localidad
   COMPONENT oNE_Municipio
   COMPONENT oNE_Estado
   COMPONENT oNE_Pais
   COMPONENT oNE_CP
   COMPONENT oNE_NombreCliente
   COMPONENT oArrayBrowse1Column1
   COMPONENT oNE_PorCienIVA
   COMPONENT oBtnCheckBox
   COMPONENT oBrwDetalleColumn3
   COMPONENT oBV_StatusTimbrado
   COMPONENT oLB_StatusTimbrado
   COMPONENT oBevel13
   COMPONENT oLB_Sucursal
   COMPONENT oED_CondicionPago
   COMPONENT oTimerCount
   COMPONENT oBrwDetalleColumn6
   COMPONENT oBtnCambiarFecha
   COMPONENT oSQLiteDS
   COMPONENT oGroupBox1
   COMPONENT oCheckbox1
   COMPONENT oCheckbox2
   COMPONENT oCheckbox3
   COMPONENT oLabel147
   COMPONENT oCbxTipoComprobante
   COMPONENT oLabel148
   COMPONENT oCbxTipoImpuesto
   COMPONENT oBV_MenuLeft
   COMPONENT oBtnAddItem
   COMPONENT oBtnDelItem
   COMPONENT oBtnNotasItem
   COMPONENT oBtnDescuento
   COMPONENT oBtnComplementoINE
   COMPONENT oMemo_Notes
   COMPONENT oLabel149
   COMPONENT oBtnObs
   COMPONENT oBevel15
   COMPONENT oLabel151
   COMPONENT oBevel16
   COMPONENT oBV_VentasOG
   COMPONENT oBV_PropinasOG
   COMPONENT oLabel146
   COMPONENT oNE_ImportePropina
   COMPONENT oBtnBrowseDetalle
   COMPONENT oMemDSUUID
   COMPONENT oFolderPage3
   COMPONENT oFolderPage4
   COMPONENT oBevel21
   COMPONENT oBevel22
   COMPONENT oDBBrowse2Column1
   COMPONENT oDBBrowse2Column2
   COMPONENT oDBBrowse2Column3
   COMPONENT oDBBrowse2Column4
   COMPONENT oBevel45
   COMPONENT oBevel46
   COMPONENT oLabel176
   COMPONENT oLabel177
   COMPONENT oLabel184
   COMPONENT oLabel178
   COMPONENT oLabel180
   COMPONENT oLabel179
   COMPONENT oLabel185
   COMPONENT oLabel186
   COMPONENT oBevel47
   COMPONENT oBevel49
   COMPONENT oNE_FolioFacturaGlobal
   COMPONENT oNE_IDClienteGlobal
   COMPONENT oNE_TimeFacturaGlobal
   COMPONENT oED_FechaFacturaGlobal
   COMPONENT oED_RfcClienteGlobal
   COMPONENT oCbxTipoDoctoGlobal
   COMPONENT oCbxFormaPagoGlobal
   COMPONENT oCbxMetodoPagoGlobal
   COMPONENT oCbxTipoIvaGlobal
   COMPONENT oCbxUsoCfdiGlobal
   COMPONENT oBtnOkFacturaGlobal
   COMPONENT oBevel50
   COMPONENT oLabel285
   COMPONENT oED_FechaNotasVenta
   COMPONENT oPM_TipoCFDI
   COMPONENT oBevel17
   COMPONENT oLabel152
   COMPONENT oBtnFacturaDirecta
   COMPONENT oLB_FacturaDirecta
   COMPONENT oBV_DatosCaja
   COMPONENT oLabel111
   COMPONENT oLabel113
   COMPONENT oLabel143
   COMPONENT oCbxCajas
   COMPONENT oED_FechaVenta
   COMPONENT oED_FolioVenta
   COMPONENT oED_TotalVentaOG
   COMPONENT oBtnNumeroCaja
   COMPONENT oBtnImportarVenta
   COMPONENT oBtnFechaNotaVenta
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
   COMPONENT oRE_LeerPDF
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
   COMPONENT oLabel272
   COMPONENT oLabel273
   COMPONENT oLabel282
   COMPONENT oNE_TotalGlobal
   COMPONENT oNE_IvaGlobal
   COMPONENT oNE_SubTotalGlobal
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
   COMPONENT oED_FechaFactura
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
   COMPONENT oLabel131
   COMPONENT oLabel132
   COMPONENT oLabel133
   COMPONENT oLabel139
   COMPONENT oLabel140
   COMPONENT oLabel150
   COMPONENT oNE_FolioFiscal
   COMPONENT oNE_FechaTimbrado
   COMPONENT oNE_MetodoPago
   COMPONENT oNE_FormaPago
   COMPONENT oNE_FechaEmision
   COMPONENT oGB_NotaDeVenta
   COMPONENT oLabel156
   COMPONENT oLabel157
   COMPONENT oNE_DateSale
   COMPONENT oNE_NumberSale
   COMPONENT oLabel158
   COMPONENT oNE_TotalSale
   COMPONENT oLabel164
   COMPONENT oMemo_Correos
   COMPONENT oDBBrowse2
   COMPONENT oSQLHistorico
   COMPONENT oSQLItems
   COMPONENT oFolderGlobal
   COMPONENT oFolderPage5
   COMPONENT oFolderPage7
   COMPONENT oFolderPage6
   COMPONENT oBrwNotasDeVenta
   COMPONENT oBrwNotasDeVentaColumn9
   COMPONENT oBrwPropinas
   COMPONENT oBevel58
   COMPONENT oBrwCFDIsPublico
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
   COMPONENT oBevel59
   COMPONENT oRM_Ventas
   COMPONENT oLabel315
   COMPONENT oNE_ClaveItemGlobal
   COMPONENT oBtnRefresh
   COMPONENT oNE_NoIdentificacion
   COMPONENT oLabel316
   COMPONENT oED_UsoCFDI
   COMPONENT oNE_UsoCFDI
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
   COMPONENT oChkQuitarPonerIVA
   COMPONENT oDBBrowse2Column12
   COMPONENT oLabel317
   COMPONENT oBevel61
   COMPONENT oBtnEditarConcepto
   COMPONENT oBtnSaveConcepto
   COMPONENT oBV_ImgOG
   COMPONENT oLabel318
   COMPONENT oNE_Facturado
   COMPONENT oLabel319
   COMPONENT oED_FechaNVFinal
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
   COMPONENT oNE_NoDeVentas
   COMPONENT oLabel346
   COMPONENT oPM_BrowseMain

   DATA lAddChg,lClosed,lRfcOk,lEditarFactura,lExisteVenta,lAddItems  INIT .F.
   DATA aNotas,aRemisiones,aCuartos,aCajas,aSales INIT {}
   DATA cID_Cliente,nDevice,aTerminales,nSumaDeIVA,cType_Customer,nCapturaItem

   METHOD GrabarDetalle( aData )
   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD FormShow( oSender )
   METHOD CerrarFacturas( oSender )

   METHOD EditarFactura( oSender )
   METHOD EditFacturaGlobal( oSender )
   METHOD EditDiasCreditoExit( oSender, oNextCtl )
   METHOD AddFacturaGlobal( oSender )
   METHOD AddFacturaPagos( oSender )

   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD ClaveRFCBtnClick( oSender, Value )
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
   METHOD ReCalcularIVA( oSender )
   METHOD RellenaCliente( @aClientes )
   METHOD GB_AceptarClick( oSender )
   METHOD GB_CancelarClick( oSender )
   METHOD BV_EscuelasCheckState( oSender )
   METHOD NE_TotalVentaExit( oSender, oNextCtl )
   METHOD Generar_PDF( oSender )
   METHOD VerArchivoXML( oSender )
   METHOD OpenFolderPDF( oSender )
   METHOD OPenFolderXML( oSender )
   METHOD SendEmail( oSender )
   METHOD CambiarTotales( oSender )
   METHOD TimerCountTimer( oSender )
   METHOD CbxMetodoPagoExit( oSender, oNextCtl )
   METHOD BtnCheckBoxClick( oSender )
   METHOD BtnCambiarFechaClick( oSender )
   METHOD BtnNewClick( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnNotasItemClick( oSender )
   METHOD BtnComplementoINEClick( oSender )
   METHOD BV_SiaPedidosCheckState( oSender )
   METHOD BtnVentasDelDiaClick( oSender )
   METHOD CbxTipoComprobanteExit( oSender, oNextCtl )
   METHOD BrwFacturasColumn3GetData( oSender, @Value, @nImage )
   METHOD BtnBrowseItems( oSender )
   METHOD BtnFacturaDirectaClick( oSender )
   METHOD LB_FacturaDirectaClick( oSender )
   METHOD ED_FolioVentaExit( oSender, oNextCtl )
   METHOD BtnNumeroCajaClick( oSender )
   METHOD BtnImportarVentaClick( oSender )
   METHOD BtnFechaNotaVentaClick( oSender )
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
   METHOD RM_VentasChange( oSender, nIndex, nOldIndex )
   METHOD BtnGrabarFacturaGlobalClick( oSender )
   METHOD BtnRefreshClick( oSender )
   METHOD CbxMesEjercicioChange( oSender, nIndex, nOldIndex )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD ChkQuitarPonerIVAChange( oSender )
   METHOD BrwPropinasColumn4PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit )

   METHOD GenerarPDFtoEmail()
   METHOD BtnEditarConceptoClick( oSender )
   METHOD BtnSaveConceptoClick( oSender )
   METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags )
   METHOD BrwPropinasKeyDown( oSender, nKey, nFlags )
   METHOD ModImprimirFormato( oSender )
   METHOD ED_FechaNotasVentaExit( oSender, oNextCtl )
   METHOD ED_RfcPagosBtnClick( oSender, Value )
   METHOD ED_RfcPagosExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIPagosBtnClick( oSender, Value )
   METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl )
   METHOD BtnAddDRClick( oSender )
   METHOD BtnGrabarPagosClick( oSender )
   METHOD ED_FolioFacturaPagosExit( oSender, oNextCtl )
   METHOD BtnOkDRClick( oSender )
   METHOD BtnUndoDRClick( oSender )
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

ENDCLASS

#include "BrwFacturasTPV.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturasTPV
  LOCAL nTop, nLeft, nWidth, nHeight, nEle, oSQLPagos, cFechaUno, cFechaDos, aFacturas, aFacs
  LOCAL dFecha, dFechaUno, dFechaDos, aMeses, nMes, nMesActual, cMes, cSQLQuery, aYears, nPos
  LOCAL cID_Caja, aCajas, nLenCajas, nn, aMenus,cDataType

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
  ::oParent:oBV_ToolBar:lEnabled:= .F.
  ::oParent:oBV_ToolBar:Hide()
  DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )
  ::oLB_Sucursal:cText := Application:oMainForm:oLBExEmpresa:cText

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

  dFechaUno:= BoM( Date() )
  dFechaDos:= EoM( Date() )
  cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
  cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )

   ::oPM_TipoCFDI:aItems[1]:OnClick:= {|| ::AddFactura("Ingreso"), ::oTimerCount:Enable() }
   ::oPM_TipoCFDI:aItems[3]:OnClick:= {|| ::AddFactura("Cafe"), ::oTimerCount:Enable() }
   ::oPM_TipoCFDI:aItems[5]:OnClick:= {|| ::AddFactura("Egreso"), ::oTimerCount:Enable() }
   ::oPM_TipoCFDI:aItems[7]:OnClick:= {|| ::AddFacturaGlobal(), ::oTimerCount:Enable()  }
   ::oPM_TipoCFDI:aItems[9]:OnClick:= {|| ::AddFacturaPagos(), ::oTimerCount:Enable() }

  ::oPM_BrowseMain:aItems[1]:OnClick:= {|| ::EditarDatosCliente() }
  ::oPM_BrowseMain:aItems[3]:OnClick:= {|| ::CopyFolioFactura() }
  ::oPM_BrowseMain:aItems[5]:OnClick:= {|| ::CopyUUID() }
  ::oPM_BrowseMain:aItems[7]:OnClick:= {|| ::CopyRFC() }
  ::oPM_BrowseMain:aItems[9]:OnClick:= {|| ::CrearComplementoPago() }

   WITH OBJECT ::oSQLEmpresas
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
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
                   "month(fecha_factura)='" + AllTrim(Str(Month( Date() ))) + "' " + ;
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
   WITH OBJECT ::oSQLItems
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM cat_articulos WHERE '0'"
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir el catalogo de Items", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   WaitOff()
   ::oSQLHistorico:GoTop()
   ::oTabCtrl:nIndex:= 1
   WITH OBJECT ::oCbxTipoComprobante
        :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                    "(N)-Nómina", "(P)-Pago" }
        :aItemsBound:= { "I", "E", "T", "N", "P" }
        :Value:= "I"
   END WITH
   WITH OBJECT ::oCbxFormaPago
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
         :aItems:= { "Consumo de Alimentos", "Consumo Detallado", "Detallado Sin IVA" }
         :aItemsBound := { "Consumo", "Detallado", "Cafe" }
         :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxTipoIvaGeneral
        :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
   END WITH
   WITH OBJECT ::oCbxTipoIvaPartida
        :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
   END WITH
   WaitOff()
   nLenPagos:= Len( ::oCbxFormaPago:aItems )
   ::oTabCtrl:nIndex := 1
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .F.
   ::oFolderPage4:lEnabled:= .F.
   ::oBV_Escuelas:lEnabled:= .F.
   ::oBtnImportarVenta:lEnabled := .F.
   ::oBtnVentasDelDia:lEnabled:= .F.
   ::oBtnVentasDelDia:nClrGlow:= clWhite
   ::oBtnVentasDelDia:nClrInnerBorder:= 0x828282
   ::oBtnVentasDelDia:nClrOuterBorder:= 0xDFF8FF
   ::oBtnVentasDelDia:nClrPane:= 0x525252
   ::oBtnVentasDelDia:nClrShine:= 0xF2F2F2
   ::oBtnVentasDelDia:Refresh()

   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   nMesActual := Month( Date() )

   ::oNE_ImportePropina:Value:= 0
   ::nDevice := 1

   ::oED_FechaFactura:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormFacturasTPV

   ::oSQLHistorico:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()

   ::oParent:oBV_ToolBar:lEnabled:= .T.
   ::oParent:oBV_ToolBar:Show()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturasTPV
   WaitOff()
   ::oDBBrowse2:GoBottom()
   ::oDBBrowse2:SetFocus()
   ::oTimerCount:lEnabled:= .T.
RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasTPV

   IF ::oSQLHistorico:tipo_cfdi="Normal"
      ::EditarFactura()
      ::oSQLHistorico:RefreshCurrent()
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
METHOD AddFactura(cTipoDeFactura) CLASS TFormFacturasTPV
   LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja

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
   ::oED_FechaVenta:lEnabled:= .F.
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
             :lAutoReconnect:= .T.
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
      WaitOff()
      cSQLQuery:= "SELECT id_terminal,area_venta,id_empresa FROM cat_terminales " + ;
                  "WHERE area_venta='Caja'"
      aCajas:= AppData:oDSOreGTouch:QueryArray( cSQLQuery )
      IF aCajas != NIL
         ::aCajas := {}
         nLenCajas := Len( aCajas )
         FOR nn := 1 TO nLenCajas
            AAdd( ::aCajas, { aCajas[ nn, 1 ], aCajas[ nn, 2 ], aCajas[ nn, 3 ] } )
            ::oCbxCajas:AddItem( aCajas[ nn, 1 ] + " <" + aCajas[ nn, 3 ] + ">" )
         NEXT nn
         ::oCbxCajas:nIndex:= 1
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
   ::oNE_FolioFactura:Value := ::oSQLEmpresas:fol_facturas + 1
   ::oNE_HoraFactura:Value := Time()

   ::oSQLHistorico:AddNew()
   ::oSQLHistorico:CONDICIONES_PAGO:= "CONTADO"
   ::oSQLHistorico:FECHA_VENTA:= Date()
   ::oSQLHistorico:HORA_FACTURA := Time()
   ::oED_RFC:Value:= ""
   IF ::oSQLEmpresas:forma_pago != NIL
      WITH OBJECT ::oCbxFormaPago
          :Value:= ::oSQLEmpresas:FORMA_PAGO
      END WITH
   ENDIF
   WITH OBJECT ::oCbxTipoComprobante
        IF cTipoDeFactura=="Ingreso"
           :Value:= "I"
        ELSE
           :Value:= "E"
        ENDIF
   END WITH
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
            :aItems:= { "Consumo de Alimentos", "Consumo Detallado", "Café Molido" }
            :aItemsBound := { "Consumo", "Detallado", "Cafe" }
            :nIndex:= 3
            ::oBtnTipoConsumo:lEnabled:= .F.
            ::oBtnNumeroCaja:lEnabled:= .F.
         ELSE
            :aItems:= { "Consumo de Alimentos", "Consumo Detallado", "Café Molido" }
            :aItemsBound:= { "Consumo", "Detallado", "Cafe"}
            :nIndex:= 1
         ENDIF
   END WITH

   ::oNE_Sumatoria:Value   := 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value := 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_SubIVA:Value      := 0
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
   ::oED_DiasCredito:lEnabled := .F.
   ::oED_CondicionPago:Value := "CONTADO"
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
   ::oBtnFacturaDirecta:lPushed:= .F.
   ::oCbxEjercicio:lEnabled:= .F.
   ::oCbxTipoConsumo:lEnabled:= .F.
   ::oCbxCajas:lEnabled:= .F.
   // ::oED_FechaVenta:lEnabled:= .F.
   ::oCbxTipoIvaGeneral:lEnabled:= .F.
   ::oED_FechaFactura:Refresh()
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormFacturasTPV
   LOCAL aDetalle, nSubTotal, nIVA, nTotal, nImporteIVA, lTieneIVA, lMasIVA, nPerIVA
   LOCAL cSQLQuery, aSQLQuery, aClientes, nLenItems

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
   IF !::oDBBrowse2:nRowSel > 0
      RETURN .F.
   ENDIF
   ::oToolBar:lEnabled := .F.
   IF !Empty( AllTrim( ::oSQLHistorico:ID_CLIENTE ) )
      cSQLQuery := "SELECT id_cliente," + ;          // 1
                   "nif,"        +  ;         // 2
                   "nombre_cliente,"  + ;     // 3
                   "domicilio,"  + ;          // 4
                   "no_interior," + ;          // 5
                   "no_exterior," + ;         // 6
                   "colonia,"    + ;          // 7
                   "cod_postal," + ;          // 8
                   "localidad,"  + ;          // 9
                   "municipio,"  + ;          // 10
                   "estado," + ;              // 11
                   "precio," + ;              // 12
                   "pais,uso_cfdi " + ;       // 13
                   "FROM cat_clientes " + ;
                   "WHERE nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + ;
                   "' AND id_cliente='" + AllTrim( ::oSQLHistorico:ID_CLIENTE ) + "'"
   ELSE
      cSQLQuery := "SELECT id_cliente," + ;          // 1
                  "nif,"        +  ;         // 2
                  "nombre_cliente,"  + ;     // 3
                  "domicilio,"  + ;          // 4
                  "no_interior," + ;          // 5
                  "no_exterior," + ;         // 6
                  "colonia,"    + ;          // 7
                  "cod_postal," + ;          // 8
                  "localidad,"  + ;          // 9
                  "municipio,"  + ;          // 10
                  "estado," + ;              // 11
                  "precio," + ;              // 12
                  "pais,uso_cfdi " + ;                // 13
         "FROM cat_clientes WHERE "+;
         "nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + "'"
   ENDIF
   aClientes := AppData:oMySQLMain:QueryArray( cSQLQuery )
   WaitOff()
   IF Len( aClientes ) > 0
      IF aClientes[ 1, 2 ] == NIL
         aClientes[ 1, 2 ] := ""
      ENDIF
      IF aClientes[ 1, 3 ] == NIL
         aClientes[ 1, 3 ] := ""
      ENDIF
      IF aClientes[ 1, 4 ] == NIL
         aClientes[ 1, 4 ] := ""
      ENDIF
      IF aClientes[ 1, 5 ] == NIL
         aClientes[ 1, 5 ] := ""
      ENDIF
      IF aClientes[ 1, 6 ] == NIL
         aClientes[ 1, 6 ] := ""
      ENDIF
      IF aClientes[ 1, 7 ] == NIL
         aClientes[ 1, 7 ] := ""
      ENDIF
      IF aClientes[ 1, 8 ] == NIL
         aClientes[ 1, 8 ] := 0
      ENDIF
      IF aClientes[ 1, 9 ] == NIL
         aClientes[ 1, 9 ] := ""
      ENDIF
      IF aClientes[ 1, 10 ] == NIL
         aClientes[ 1, 10 ] := ""
      ENDIF
      IF aClientes[ 1, 11 ] == NIL
         aClientes[ 1, 11 ] := ""
      ENDIF
      IF aClientes[ 1, 12 ] == NIL
         aClientes[ 1, 12 ] := "1"
      ENDIF
      IF aClientes[ 1, 13 ] == NIL
         aClientes[ 1, 13 ]:= "MEXICO"
      ENDIF
      ::oNE_CodeCliente:Value  := aClientes[ 1, 2 ]
      ::oNE_NombreCliente:Value := aClientes[ 1, 3 ]
      ::oNE_Domicilio:Value := AllTrim( aClientes[ 1, 4 ] ) + "  " + AllTrim( aClientes[ 1, 5 ] ) + " " + AllTrim( aClientes[ 1, 6 ] )
      ::oNE_Colonia:Value  := AllTrim( aClientes[ 1, 7 ] )
      ::oNE_CP:Value := aClientes[ 1, 8 ]
      ::oNE_Localidad:Value := AllTrim( aClientes[ 1, 9 ] ) + " " + AllTrim( aClientes[ 1, 10 ] ) + " " + AllTrim( aClientes[ 1, 11 ] )
      ::oNE_Estado:Value := AllTrim( aClientes[ 1, 11 ] )
      ::oNE_Pais:Value := AllTrim( aClientes[ 1, 13 ] )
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
      IF ! ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Edit()
      ENDIF
      IF ::oBrwDetalle:nLen == 0
         ::oED_FolioVenta:lEnabled := .T.
         ::oBtnImportarVenta:lEnabled := .T.
      ENDIF
      ::oBV_MenuLeft:lEnabled:= .t.
      ::nCapturaItem:=0
      ::lAddItems:= .T.
      ::oBV_Head:lEnabled := .T.
      ::oED_RFC:SetFocus()
   ELSE
      ::oBtnImportarVenta:lEnabled:= .F.
      ::oBV_Head:lEnabled := .F.
      ::oBtnAddItem:lEnabled := .T.
      ::oBtnDelItem:lEnabled := .T.
      ::oLB_StatusTimbrado:cText := "Factura Timbrada"
   ENDIF
   ::oCbxEjercicio:lEnabled:= .F.
   ::oCbxTipoConsumo:lEnabled:= .F.
   ::oCbxCajas:lEnabled:= .F.
   ::oED_FechaVenta:lEnabled:= .F.

   ::CalculaTotal(.F.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaGlobal( oSender ) CLASS TFormFacturasTPV
  LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja,aID_Cliente

  ::oTimerCount:Stop()
  WaitOn("Conectando..")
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
             :lAutoReconnect:= .T.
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
   cSQLQuery:= "SELECT id_cliente,nif FROM cat_clientes WHERE nif='XAXX010101000'"
   aID_Cliente:= AppData:oMySQLMain:QueryArray( cSQLQuery )

   WaitOff()
   ::oTabCtrl:nIndex:= 3
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .T.
   ::oFolderPage4:lEnabled:= .F.
   ::oFolderGlobal:nIndex:= 1
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
     ::oSQLHistorico:Cancel()
   ENDIF
   ::oNE_FolioFacturaGlobal:Value:= ::oSQLEmpresas:fol_facturas + 1
   ::oED_FechaFacturaGlobal:Value:= Date()
   ::oNE_TimeFacturaGlobal:Value:= Time()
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
   ::oED_FechaFacturaGlobal:Value:= Date()
   ::oED_RfcClienteGlobal:Value:= "XAXX010101000"
   ::oED_RfcClienteGlobal:lEnabled:= .F.
   ::oNE_IDClienteGlobal:Value:= aID_Cliente[1,1]
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oED_FechaNotasVenta:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditFacturaGlobal( oSender ) CLASS TFormFacturasTPV
  LOCAL nn,cSQLQuery,cMES_ANIO,cDirXML,cFileVentas,cFilePropinas,nErrorCode

  ::oTimerCount:Stop()
  WaitOn("Conectando..")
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
             :lAutoReconnect:= .T.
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
   ::oNE_TimeFacturaGlobal:Value:= Time()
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

   cFileVentas:= cDirXML + "\" + ;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:SERIE ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".VTA"

   cFilePropinas:= cDirXML + "\" + ;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:SERIE ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PRO"

   ::oBrwNotasDeVenta:aArrayData:= {}
   ::oBrwPropinas:aArrayData:= {}
   IF Hb_FileExists(cFileVentas)
      ::oBrwNotasDeVenta:aArrayData:= ft_RestArr( cFileVentas, /* @ */ nErrorCode )
   ENDIF
   IF Hb_FileExists(cFilePropinas)
      ::oBrwPropinas:aArrayData:= ft_RestArr( cFilePropinas, /* @ */ nErrorCode )
   ENDIF
   ::oRM_Ventas:nIndex:= 0

   ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::oChkQuitarPonerIVA:lChecked:= .F.
   ::oChkQuitarPonerIVA:Redraw()
   ::oBrwPropinas:Refresh(.T.)
   ::oBrwNotasDeVenta:Refresh(.T.)

   ::oED_FechaFacturaGlobal:Value:= ::oSQLHistorico:fecha_factura
   ::oED_RfcClienteGlobal:Value:= ::oSQLHistorico:rfc_cliente
   ::oED_RfcClienteGlobal:lEnabled:= .F.
   ::oNE_IDClienteGlobal:Value:= ::oSQLHistorico:id_cliente
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oNE_SubTotalGlobal:Value:= ::oSQLHistorico:sumatoria
   ::oNE_IvaGlobal:Value:= ::oSQLHistorico:iva
   ::oNE_TotalGlobal:Value:= ::oSQLHistorico:total
   ::oNE_NoIdentificacion:Value:= ::oSQLDetalle:nom_item
   ::oBrwNotasDeVenta:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormFacturasTPV
  LOCAL nn,cSQLQuery,oSQLDoctosR,aClientes,aID_Cliente

  IF nDesdeMenu == NIL
     nDesdeMenu:= 555
  ENDIF
  WaitOn("Conectando..")
  ::oTimerCount:Stop()

  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE '0'"
  oSQLDoctosR:= AppData:oMySQLMain:Query( cSQLQuery )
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
METHOD ModFiltraFacturas( oSender ) CLASS TFormFacturasTPV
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
      ::oSQLHistorico:Refresh()
      ::oSQLHistorico:GoBottom(.T.)
      ::oDBBrowse2:Refresh()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturasTPV

   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::cID_Cliente := :cID_Cliente
         ::oNE_ClaveCliente:Value := :cID_Cliente
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  aClientes:= {}
  IF ( oNextCtl == ::oCbxFormaPago  ) .OR. ;
     ( oNextCtl == ::oGB_Aceptar    ) .OR. ;
     ( oNextCtl == ::oCbxMetodoPago ) .OR. ;
     ( oNextCtl == ::oCbxTipoConsumo ) .OR. ;
     ( oNextCtl == ::oED_FechaVenta ) .OR. ;
     ( oNextCtl == ::oED_FolioVenta ) .OR. ;
     ( oNextCtl == ::oED_TotalVentaOG ) .OR. ;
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
     IF !Empty( AllTrim( ::oNE_ClaveCliente:Value ) )
         cSQLQuery := "SELECT id_cliente," + ;          // 1
                      "nif,"        +  ;         // 2
                      "nombre_cliente,"  + ;     // 3
                      "domicilio,"  + ;          // 4
                      "no_interior," + ;          // 5
                      "no_exterior," + ;         // 6
                      "colonia,"    + ;          // 7
                      "cod_postal," + ;          // 8
                      "localidad,"  + ;          // 9
                      "municipio,"  + ;          // 10
                      "estado," + ;              // 11
                      "precio," + ;              // 12
                      "pais,uso_cfdi " + ;                // 13
                      "FROM cat_clientes WHERE " + ;
                      "nif='" + oSender:value + "' AND "+;
                      "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value) + "'"
     ELSE
        cSQLQuery:= "SELECT id_cliente," + ;   // 1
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
                    "precio," + ;              // 12
                    "pais,uso_cfdi "    + ;             // 13
                    "FROM cat_clientes " + ;
                    "WHERE nif='"  + oSender:value + "'"
     ENDIF
     aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
     IF aClientes==NIL
        WITH OBJECT TFormHelpClientes():New(Self)
             IF !Empty( AllTrim(::oED_RFC:Value) )
                :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
             ENDIF
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::cID_Cliente := :cID_Cliente
                ::oNE_ClaveCliente:Value :=  :cID_Cliente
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
                            "precio," + ;              // 12
                            "pais,uso_cfdi "    + ;             // 13
                            "FROM cat_clientes WHERE "+;
                            "nif='"  + oSender:value + "' AND "+;
                            "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
                aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
                ::RellenaCliente( @aClientes )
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
                     ::oED_FechaVenta:SetFocus(.T.)
                  ENDIF
                ENDIF
                RETURN .T.
             ENDIF
         END WITH
     ELSE
        IF Len(aClientes)=0
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RFC:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                ENDIF
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveCliente:Value :=  :cID_Cliente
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
                               "precio," + ;              // 12
                               "pais,uso_cfdi "    + ;             // 13
                               "FROM cat_clientes WHERE "+;
                               "nif='"  + oSender:value + "' AND "+;
                               "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
                   aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
                   ::RellenaCliente( @aClientes )
                   ::lRfcOk:= .T.
                   oSender:lFocused:= .F.
                   oSender:Refresh()
                   IF !::lAddChg .and. ::lEditarFactura
                      ::oCbxFormaPago:SetFocus(.T.)
                   ELSE
                     IF AppData:oAdsDSMain == NIL
                        ::oED_FolioVenta:SetFocus(.T.)
                     ELSE
                        ::oED_FechaVenta:SetFocus(.T.)
                     ENDIF
                   ENDIF
                   RETURN .T.
                ENDIF
            END WITH
            oSender:SetFocus()
            ::lRfcOk:= .F.
            RETURN .F.
        ELSE
           IF Len(aClientes)=1
              ::RellenaCliente( @aClientes )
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
                          ::oED_FechaVenta:SetFocus(.T.)
                       ELSE
                          ::oED_FechaVenta:lEnabled:= .F.
                          ::oED_FolioVenta:SetFocus(.T.)
                       ENDIF
                    ELSE
                       ::oED_FechaVenta:lEnabled:= .F.
                       ::oED_FolioVenta:SetFocus(.T.)
                    ENDIF
                 ENDIF
              ENDIF
              RETURN .T.
           ELSE
              WITH OBJECT TFormHelpClientes():New(Self)
                   IF !Empty( AllTrim(::oED_RFC:Value) )
                      :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                   ENDIF
                   :ShowModal()
                   IF :nModalResult == mrOK
                      oSender:Value:= :cRFC_Cliente
                      ::cID_Cliente := :cID_Cliente
                      ::oNE_ClaveCliente:Value :=  :cID_Cliente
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
                                  "precio," + ;              // 12
                                  "pais,uso_cfdi "    + ;             // 13
                                  "FROM cat_clientes WHERE "+;
                                  "nif='"  + oSender:value + "' AND "+;
                                  "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
                      aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
                      ::RellenaCliente( @aClientes )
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
                                   ::oED_FechaVenta:SetFocus(.T.)
                                ELSE
                                   ::oED_FechaVenta:lEnabled:= .F.
                                   ::oED_FolioVenta:SetFocus(.T.)
                                ENDIF
                             ELSE
                                ::oED_FechaVenta:lEnabled:= .F.
                                ::oED_FolioVenta:SetFocus(.T.)
                             ENDIF
                          ENDIF
                      ENDIF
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

RETURN .T.

//------------------------------------------------------------------------------
METHOD RellenaCliente(aClientes) CLASS TFormFacturasTPV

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
  IF aClientes[1,13] == NIL
     aClientes[1,13]:= "MEXICO"
  ENDIF
  IF aClientes[1,14] == NIL
     aClientes[1,14]:= "P01"
  ENDIF
  ::oNE_CodeCliente:Value:= aClientes[1,1]
  ::oNE_NombreCliente:Value:= aClientes[1,3]
  ::oNE_Domicilio:Value:= AllTrim( aClientes[1,4] )
  // ::oNE_NumExt:Value:= AllTrim( aClientes[1,5] ) + " " + AllTrim( aClientes[1,6] )
  ::oNE_Colonia:Value:= AllTrim( aClientes[1,7] )
  ::oNE_CP:Value:= aClientes[1,8]
  ::oNE_Localidad:Value:= AllTrim( aClientes[1,9] )
  ::oNE_Municipio:Value:= AllTrim( aClientes[1,10] )
  ::oNE_Estado:Value:= AllTrim( aClientes[1,11] )
  ::oNE_Pais:value:= AllTrim( aClientes[1,13] )
  ::oED_UsoCFDI:Value:= aClientes[1,14]
  ::lRfcOk:= .T.

  RETURN .T.

//------------------------------------------------------------------------------
METHOD EditDiasCreditoExit( oSender, oNextCtl ) CLASS TFormFacturasTPV

   IF oSender:value > 0
      ::oNE_FechaPago:Value := ::oDateFactura:Value + oSender:value
   ELSE
      ::oNE_FechaPago:Value := ""
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormFacturasTPV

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
METHOD CerrarFacturas( oSender ) CLASS TFormFacturasTPV

   ::Close()
   IF AppData:oAdsDSMain!=NIL
      IF ValType(AppData:oAdsDSMain)='O'
         AppData:oAdsDSMain:lConnected:= .F.
         AppData:oAdsDSMain:= NIL
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormFacturasTPV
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
METHOD BrwFacturasChange( oSender, lBookMarkChanged ) CLASS TFormFacturasTPV
   LOCAL cSQLQuery, aPagos, nn, nLenPagos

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
   IF lBookMarkChanged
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
      ENDIF
      IF ::oSQLHistorico:CORREO!=NIL
         ::oMEMO_Correos:Value:= StrTran(::oSQLHistorico:CORREO,",",CRLF)
      ELSE
         ::oMEMO_Correos:Value:= ""
      ENDIF
      IF ::oSQLHistorico:METODO_PAGO!=NIL
         IF !Empty(::oSQLHistorico:METODO_PAGO)
            FOR nn:= 1 TO nLenPagos
                IF Left(aPagos[nn],2)==AllTrim(::oSQLHistorico:METODO_PAGO)
                   ::oNE_MetodoPago:Value:= aPagos[nn]
                ENDIF
            NEXT nn
         ENDIF
      ENDIF
      ::oNE_DateSale:Value:= ::oSQLHistorico:fecha_venta
      ::oNE_NumberSale:Value:= ::oSQLHistorico:folio_venta
      ::oNE_TotalSale:Value:= ::oSQLHistorico:total_venta
      ::oNE_Facturado:Value:= ::oSQLHistorico:total
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormFacturasTPV

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormFacturasTPV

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
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormFacturasTPV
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
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormFacturasTPV
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, aClientes

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   ::oNE_PorCienDescto:Value := ::oSQLHistorico:descto1
   ::oNE_PorCienIVA:Value   := ::oSQLHistorico:iva_porciento
   ::oNE_Sumatoria:Value   := 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value := 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_SubIVA:Value      := 0
   ::oNE_TotalGeneral:Value := 0

   //::oNE_SubISH:Value      := 0
   // ::oNE_PorCienISH:Value   := ::oSQLHistorico:ISH_PORCIENTO
   // ::oNE_ImporteISH:Value  := 0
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
            ::oNE_TotalGeneral:Value += ::oSQLDetalle:total
         ELSE
            ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal_coniva
            ::oNE_ImporteIVA:Value += ::oSQLDetalle:iva_importe
            ::oNE_TotalGeneral:Value += ( ::oSQLDetalle:subtotal_coniva + ::oSQLDetalle:iva_importe )
         ENDIF
         :Skip()
      ENDDO
   END WITH
   ::oNE_TotalGeneral:Value := ::oNE_Sumatoria:Value + ::oNE_ImporteIVA:Value
   IF lGrabarTotales
      cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente FROM cat_clientes WHERE "+;
                  "nif='"  + ::oED_RFC:value + "' AND "+;
                  "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
      aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )

      cSQLQuery:= "UPDATE facturas_historico SET "+;
                  "nom_cliente='"+aClientes[1,3]+"', "+;
                  "sumatoria='"+ AllTrim(Str(::oNE_Sumatoria:Value))+"',"+;
                  "iva='"+ AllTrim(Str(::oNE_ImporteIVA:Value))+"',"+;
                  "total='"+ AllTrim(Str(::oNE_TotalGeneral:Value))+"',"+;
                  "descuentos='"+ AllTrim(Str(::oNE_ImporteDescuento:Value))+"' "+;
                  "WHERE "+;
                  "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                  "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                  "id_empresa='"+::oSQLHistorico:id_empresa+"'"
      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oSQLHistorico:RefreshCurrent()
   ENDIF
   ::oNE_ImporteIVA:nClrPane      := IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteDescuento:nClrPane := IF( ::oNE_ImporteDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubDescuento:nClrPane    := IF( ::oNE_SubDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_PorCienIVA:nClrPane      := IF( ::oNE_PorCienIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteIVA:nClrPane      := IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubIVA:nClrPane          := IF( ::oNE_SubIVA:Value > 0, clWhite, 0xEBEBEB )
   // ::oNE_SubISH:nClrPane          := IF( ::oNE_SubISH:Value > 0, clWhite, 0xEBEBEB )
   // ::oNE_ImporteISH:nClrPane      := IF( ::oNE_ImporteISH:Value > 0, clWhite, 0xEBEBEB )
   // ::oNE_PorCienISH:nClrPane      := IF( ::oNE_PorCienISH:Value > 0, clWhite, 0xEBEBEB )

   // ::oED_TotalVentaOG:Value := ::oSQLHistorico:TOTAL_VENTA
   ::oNE_TotalGeneral:Value:= ::oNE_TotalGeneral:Value + ::oNE_ImportePropina:Value

   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD Timbrar_XML( oSender ) CLASS TFormFacturasTPV
   LOCAL lTimbrado,oSQLRecno,cSQLQuery

   lTimbrado := .F.
   IF ::oDBBrowse2:nRowSel > 0
      IF ::oSQLHistorico:RecCount() > 0
         IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
            IF MsgNoYes( "DESEA GENERAR y TIMBRAR LA FACTURA ELECTRONICA" )
               // lTimbrado := Crear_CFDI( ::oSQLHistorico:FOLIO_FACTURA, ::cType_Customer )
               cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
                           "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                           "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                           "id_empresa='"+::oSQLHistorico:id_empresa+"'"
               oSQLRecno:= AppData:oMySQLMain:Query(cSQLQuery)
               oSQLRecno:Open()
               lTimbrado:= CrearCfdi33( oSQLRecno )
               IF lTimbrado
                  ::Generar_PDF( oSender )
               ENDIF
               oSQLRecno:Close()
               oSQLRecno:= NIL
            ENDIF
            ::oSQLHistorico:Refresh()
            ::oDBBrowse2:Refresh()
         ELSE
            wapi_messagebox( , "FACTURA TIMBRADA", "FACTURA CFDI" )
         ENDIF
      ENDIF
   ENDIF
   // CFDI33132
RETURN NIL

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormFacturasTPV
   LOCAL cMES_ANIO, cDirXML, cDirPDF, cFileXML, cFilePDF, cFileQR1, cFileQR2, lGenerar
   LOCAL cPDFBrowser

   IF ::oSQLHistorico:RecCount() > 0
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturasTPV
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explore", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturasTPV
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   ShellExecute(, "explore", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturasTPV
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
         ::oSQLHistorico:Refresh()
         ::oSQLHistorico:GoTo(nRecNo)
         MsgAlert( "Se ha enviado la factura al correo: "+::oSQLHistorico:correo )
      ENDIF
      :Close()
   END WITH
   IF lEnviado
      cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                  "id_cliente='"+::oSQLHistorico:ID_CLIENTE+"' AND "+;
                  "nif='"+::oSQLHistorico:RFC_CLIENTE+"'"
      oClientes:= AppData:oMySqlMain:Query(cSQLQuery)
      oClientes:Open()
      oClientes:Edit()
      oClientes:EMAIL:= cCorreos
      oClientes:Update()
      ::oSQLHistorico:RefreshCurrent()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormFacturasTPV

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD ReCalcularIVA( oSender ) CLASS TFormFacturasTPV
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
METHOD Cancelar_CFDI( oSender ) CLASS TFormFacturasTPV
  LOCAL cUUID,cSQLQuery,oSQLEmpresa,cFileResponse,cParams,cRespuesta,nPosFecha,dAcuseRecibo
  LOCAL cCommand,oWSh,cNameDir_TMP,cRFC_Emisor,cDir_TMP,lRetorno,xRetorno
  LOCAL cPassword,cKeyWord,oSQLClaves

  lRetorno:= .F.
     WITH OBJECT TFormPassword():New()
           :ShowModal()
           IF :nModalResult == mrOK
              cKeyWord:= AllTrim(:oEditPassword:Value)
              cSQLQuery:= "SELECT nip,nip_detectado,id_empleado,nom_empleado,categoria "+;
                          "FROM empleados"
              oSQLClaves:= AppData:oDSOreGTouch:Query( cSQLQuery )
              oSQLClaves:Open()
              oSQLClaves:GoTop()
              DO WHILE !oSQLClaves:EoF()
                 IF oSQLClaves:nip!=NIL
                    cPassword:= Decryptar256( oSQLClaves:nip, 22, ConexionClave( 5 ) ) //AllTrim(oSQLClaves:nip)
                    IF AllTrim(cKeyWord)==Alltrim(cPassword)
                       IF oSQLClaves:CATEGORIA =="Gerente" .OR. oSQLClaves:CATEGORIA=="Supervisor"
                          lRetorno:= .T.
                          EXIT
                       ENDIF
                    ENDIF
                 ENDIF
                 oSQLClaves:Skip()
              ENDDO
           ENDIF
     END WITH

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
           ENDIF
        ENDIF
        WaitOff()
     ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnCheckBoxClick( oSender ) CLASS TFormFacturasTPV
   LOCAL cSQLQuery, aClientes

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
      ::oBtnVentasDelDia:lEnabled:= .T.
      ::oBtnVentasDelDia:nClrGlow:= clWhite
      ::oBtnVentasDelDia:nClrInnerBorder:= 0x00CAFD
      ::oBtnVentasDelDia:nClrOuterBorder:= 0xDFF8FF
      ::oBtnVentasDelDia:nClrPane:= 0x00BDEC
      ::oBtnVentasDelDia:nClrShine:= 0x1AD1FF
      ::oBtnVentasDelDia:Refresh()
   ELSE
      ::oED_RFC:Value:= Space( 20 )
      ::oBtnImportarVenta:lEnabled := .F.
      ::oBtnVentasDelDia:lEnabled:= .F.
      ::oBtnVentasDelDia:nClrGlow:= clWhite
      ::oBtnVentasDelDia:nClrInnerBorder:= 0x828282
      ::oBtnVentasDelDia:nClrOuterBorder:= 0xDFF8FF
      ::oBtnVentasDelDia:nClrPane:= 0x525252
      ::oBtnVentasDelDia:nClrShine:= 0xF2F2F2
      ::oBtnVentasDelDia:Refresh()
   ENDIF
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormFacturasTPV

   ::oFolderPage2:lEnabled:= .F.
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   ::oTabCtrl:nIndex := 1
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   ::oFolderPage2:lEnabled  := .F.
   ::oBV_Escuelas:lEnabled  := .F.
   ::oBtnImportarVenta:lEnabled := .F.
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   ::oNE_ImportePropina:Value:= 0
   ::oDBBrowse2:SetFocus(.T.)
   ::oDBBrowse2:GoRight()

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasTPV

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormFacturasTPV

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormFacturasTPV
   LOCAL cSQLQuery,oSQLCliente

   IF ::oBrwDetalle:nLen = 0
      MsgStop( "NO HAY DETALLE DE CONCEPTO y/o PRODUCTOS" )
      RETURN .F.
   ENDIF
   IF Empty(::oED_UsoCFDI:Value)
      MsgStop( "EL USO DEL CFDI NO DEBE DE QUEDAR VACIO" )
      ::oED_UsoCFDI:SetFocus(.T.)
   ENDIF
   IF ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Update()
   ENDIF
   ::CalculaTotal(.T.)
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
   ::oDBBrowse2:SetFocus(.T.)
   ::oDBBrowse2:GoRight()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BV_EscuelasCheckState( oSender ) CLASS TFormFacturasTPV

   LOCAL aControls, aContrl

   FOR EACH aContrl IN oSender:aControls
      IF aContrl:iskindof( "TLabel" )
         IF oSender:lEnabled
            aContrl:nClrText := clWindowText
         ELSE
            aContrl:nClrText := 0x5B5B5B
         ENDIF
      ENDIF
   NEXT

RETURN NIL

//------------------------------------------------------------------------------
METHOD CambiarTotales( oSender ) CLASS TFormFacturasTPV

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
METHOD Generar_PDF( oSender ) CLASS TFormFacturasTPV
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid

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

      cString:= "UPDATE facturas_historico SET " + ;
                "fecha_timbrado= X'" + StringToHex( aCFDI[ 7 ] ) + "'," + ;
                "cadena_original='"  + aCFDI[ 1 ] + "'," +;
                "cadena_timbre='"    + aCFDI[ 2 ] + "'," +;
                "sello_cfdi='"       + aCFDI[ 3 ] + "'," +;
                "sello_timbre='"     + aCFDI[ 4 ] + "'," +;
                "certificado_sat='"  + aCFDI[ 6 ] + "'," +;
                "certificado_cfdi='" + aCFDI[ 5 ] + "'," +;
                "uuid='"             + aCFDI[ 9 ] + "'," + ;
                "estatus='T',"       +;
                "vigente='S',"       + ;
                "xml_pac='"+ MemoRead(cFileXML) + "' WHERE " + ;
                "folio_factura='" + ::oSQLHistorico:folio_factura + "' AND "+ ;
                "id_empresa='" + ::oSQLHistorico:id_empresa + "'"
      AppData:oMySQLMain:Execute(cString)

      cfdi_destruir( hXML )

   ENDIF
   WITH OBJECT TFacturaPDF():Create()
      :New( cFileXML, cDirPDF, ::oSQLHistorico:PROPINA_VENTA)
      cFilePDF := :cFilePDF
      IF ::oSQLHistorico:VIGENTE == "X"
         :lCancelada:= .T.
      ENDIF
      IF :ImprimeFactura()
         :End( .F. )
      ENDIF
      IF HB_ISPOINTER( :pPdf )
         HPDF_Free( :pPdf )
      ENDIF
      wapi_ShellExecute( 0, 'open', cFilePDF, , 0, 0 )
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD GenerarPDFtoEmail() CLASS TFormFacturasTPV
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
      IF :ImprimeFactura()
         :End( .F. )
      ENDIF
      IF HB_ISPOINTER( :pPdf )
         HPDF_Free( :pPdf )
      ENDIF
   END WITH

RETURN cFilePDF

//------------------------------------------------------------------------------
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormFacturasTPV

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnCambiarFechaClick( oSender ) CLASS TFormFacturasTPV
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
METHOD CbxMetodoPagoExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
RETURN Nil


//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormFacturasTPV
  LOCAL cSQLQuery, aItems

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
METHOD BtnDelClick( oSender ) CLASS TFormFacturasTPV

   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF
   ::oSQLDetalle:Delete()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormFacturasTPV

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
METHOD BtnComplementoINEClick( oSender ) CLASS TFormFacturasTPV
   WITH OBJECT TFormINE()
        :cID_FACTURA:= IF( ValType(::oNE_FolioFactura:Value)="N",;
                           AllTrim(Str(::oNE_FolioFactura:Value)), ;
                           AllTrim(::oNE_FolioFactura:Value) )
        :New()
        :ShowModal()
   END WITH
RETURN Nil

//------------------------------------------------------------------------------
METHOD BV_SiaPedidosCheckState( oSender ) CLASS TFormFacturasTPV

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
METHOD BtnVentasDelDiaClick( oSender ) CLASS TFormFacturasTPV
   LOCAL cSQLQuery,oSQLVentas,cTipoSoftware,lFacturar,cQueFacturar,nSubTotal,nIVA,nTotal
   LOCAL nPrecio,aClientes,aFolios,aLastFolios,nLen,nLastFolio,nFolioFactura,oEmpresa
   LOCAL aPedidos,aPropinas,nn,nImporte,nTotalFacturado,nTotalTarjeta,nTotalEfectivo
   LOCAL nFacturado,nSaldoFactura

   WaitOn("BUSCANDO VENTAS...")
   ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNotasVenta:Value
   cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   IF cTipoSoftware=="OT"  // 4377
      IF !Empty(::oED_FechaNVFinal:Value)
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta>='" + DToS( ::oED_FechaNotasVenta:Value ) +"' AND "+ ;
                     "fecha_venta<='" + DToS( ::oED_FechaNVFinal:Value ) +"' AND "+ ;
                     "ORDER BY fecha_venta,folio_venta"
      ELSE
         cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                     "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) +"' "+ ;
                     "ORDER BY fecha_venta,folio_venta"
      ENDIF
      oSQLVentas:= AppData:oDSOreGTouch:Query( cSQLQuery )
      oSQLVentas:Open()
      IF oSQLVentas:RecCount() <= 0
         WaitOff()
         MsgStop( "NO HAY VENTAS CON LA FECHA DE VENTAS" + CRLF + cSQLQuery )
      ENDIF
      WaitOff()
      ::oBrwNotasDeVenta:aArrayData:= {}
      ::oBrwPropinas:aArrayData:= {}
      oSQLVentas:GoTop()
      DO WHILE !oSQLVentas:EOF()
         nTotalFacturado:= 0
         nTotalTarjeta:= 0
         nTotalEfectivo:= 0
         IF oSQLVentas:sta_venta == "CANCELADA"
            oSQLVentas:skip()
            LOOP
         ENDIF
         IF oSQLVentas:propina_tarjeta > 0
            AAdd( ::oBrwPropinas:aArrayData, ;
                  { DToC(oSQLVentas:fecha_venta),;
                    oSQLVentas:folio_venta, ;
                    oSQLVentas:tot_venta, ;
                    oSQLVentas:propina_tarjeta, ;
                    oSQLVentas:tipo_tarjeta, " "} )
         ENDIF
         IF oSQLVentas:tot_facturado > 0
            IF oSQLVentas:tot_facturado=oSQLVentas:tot_venta
               oSQLVentas:skip()
               LOOP
            ENDIF
         ENDIF
         DO CASE
            CASE oSQLVentas:tot_tarjeta > 0 .AND. oSQLVentas:tot_efectivo = 0
                 IF oSQLVentas:tot_facturado > 0
                    nTotalFacturado:= oSQLVentas:tot_facturado
                    nTotalTarjeta:= oSQLVentas:tot_tarjeta
                 ELSE
                    nTotalTarjeta:= oSQLVentas:tot_tarjeta
                 ENDIF
            CASE oSQLVentas:tot_tarjeta > 0 .AND. oSQLVentas:tot_efectivo > 0
                 IF oSQLVentas:tot_facturado > 0
                    nTotalFacturado:= oSQLVentas:tot_facturado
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
                 ENDIF
            CASE oSQLVentas:tot_tarjeta=0 .AND. oSQLVentas:tot_efectivo>0
                 IF oSQLVentas:tot_facturado > 0
                    nTotalFacturado:= oSQLVentas:tot_facturado
                    nTotalEfectivo:= oSQLVentas:tot_efectivo-oSQLVentas:tot_facturado
                 ELSE
                    nTotalEfectivo:= oSQLVentas:tot_efectivo
                 ENDIF
            OTHER
                 IF oSQLVentas:tot_facturado > 0
                    nTotalFacturado:= oSQLVentas:tot_facturado
                    nTotalEfectivo:= oSQLVentas:tot_efectivo-oSQLVentas:tot_facturado
                 ELSE
                    nTotalEfectivo:= oSQLVentas:tot_efectivo
                 ENDIF
         END CASE
         AAdd( ::oBrwNotasDeVenta:aArrayData, ;
               { DToC(oSQLVentas:fecha_venta),;
                 oSQLVentas:folio_venta, ;
                 IF(oSQLVentas:tot_venta==0,oSQLVentas:subtotal,oSQLVentas:tot_venta), ;
                 nTotalEfectivo, ;
                 nTotalTarjeta, ;
                 oSQLVentas:tipo_tarjeta, ;
                 oSQLVentas:tot_facturado, ;
                 nTotalFacturado, " "} )
         oSQLVentas:Skip()
       ENDDO
   ELSEIF cTipoSoftware=="OG"
      ::oBrwNotasDeVenta:aArrayData:= {}
      ::oBrwPropinas:aArrayData:= {}
      IF !Empty(::oED_FechaNVFinal:Value)
         ::FilterDatesOG()
         WaitOff()
         ::oRM_Ventas:nIndex:= 0
         ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
         ::oChkQuitarPonerIVA:lChecked:= .F.
         ::oChkQuitarPonerIVA:Redraw()
         ::oBrwPropinas:Refresh(.T.)
         ::oBrwNotasDeVenta:Refresh(.T.)
         ::oBrwNotasDeVenta:SetFocus(.T.)
         RETURN .T.
      ELSE
         cSQLQuery:= "SELECT * FROM VTAXMESH WHERE FECHA=%1 ORDER BY FECHA,CUENTA"
         IF ! ADSRunSQL( "vtaxmesh", cSQLQuery, {::oED_FechaNotasVenta:Value}, AppData:oAdsDSMain:hConnect )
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
         IF nFacturado <= 0
            nFacturado:= vtaxmesh->TOTAL
         ENDIF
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
               { vtaxmesh->fecha,;
                 vtaxmesh->cuenta, ;
                 IF(vtaxmesh->total==0,vtaxmesh->subtotal,vtaxmesh->total), ;
                 nTotalEfectivo, ;
                 nTotalTarjeta, ;
                 vtaxmesh->tipo_tarjeta, ;
                 nFacturado, ;
                 nTotalFacturado, " "} )
         vtaxmesh->( DbSkip() )
       ENDDO
   ENDIF
   WaitOff()
   ::oRM_Ventas:nIndex:= 0
   ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
   ::oChkQuitarPonerIVA:lChecked:= .F.
   ::oChkQuitarPonerIVA:Redraw()
   ::oBrwPropinas:Refresh(.T.)
   ::oBrwNotasDeVenta:Refresh(.T.)
   ::oBrwNotasDeVenta:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD CbxTipoComprobanteExit( oSender, oNextCtl ) CLASS TFormFacturasTPV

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
      ::oCbxFormaPago:lEnabled:= .F.
      ::oCbxMetodoPago:lEnabled:= .F.
      ::oED_UsoCFDI:Value:= "P01"
      ::oED_UsoCFDI:lEnabled:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn3GetData( oSender, Value, nImage ) CLASS TFormFacturasTPV
   DO CASE
      CASE Value == "S"; nImage := 6; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBrowseItems( oSender ) CLASS TFormFacturasTPV

   WITH OBJECT TFormItemsDetalle():New( Self )
      :ShowModal()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFacturaDirectaClick( oSender ) CLASS TFormFacturasTPV
   LOCAL cSQLQuery, aClientes,cKeyWord,oSQLClaves,lRetorno,cPassword

  lRetorno:= .F.
     WITH OBJECT TFormPassword():New()
           :ShowModal()
           IF :nModalResult == mrOK
              cKeyWord:= AllTrim(:oEditPassword:Value)
              cSQLQuery:= "SELECT nip,nip_detectado,id_empleado,nom_empleado,categoria "+;
                          "FROM empleados"
              oSQLClaves:= AppData:oDSOreGTouch:Query( cSQLQuery )
              oSQLClaves:Open()
              oSQLClaves:GoTop()
              DO WHILE !oSQLClaves:EoF()
                 IF oSQLClaves:nip!=NIL
                    cPassword:= Decryptar256( oSQLClaves:nip, 22, ConexionClave( 5 ) ) //AllTrim(oSQLClaves:nip)
                    IF AllTrim(cKeyWord)==Alltrim(cPassword)
                       IF oSQLClaves:CATEGORIA =="Gerente" .OR. oSQLClaves:CATEGORIA=="Supervisor"
                          lRetorno:= .T.
                          EXIT
                       ENDIF
                    ENDIF
                 ENDIF
                 oSQLClaves:Skip()
              ENDDO
           ENDIF
     END WITH

  IF !lRetorno
     RETURN .F.
  ENDIF
   oSender:lPushed := !oSender:lPushed
   IF oSender:lPushed
      IF ::oSQLEmpresas:iva > 0
         ::oED_IVA:Value:= ::oSQLEmpresas:iva
      ELSE
         ::oED_IVA:Value:= 16
      ENDIF
      ::oBV_DatosCaja:lEnabled:= .F.
      ::oBV_Items:lEnabled:= .T.
      ::oBV_MenuLeft:lEnabled:= .T.
      ::oED_FolioVenta:lFocused:= .F.
      ::oED_FolioVenta:Refresh()
      ::oLabel111:nClrText:= clGray
      ::oLabel112:nClrText:= clGray
      ::oLabel113:nClrText:= clGray
      ::oLabel128:nClrText:= clGray
      ::oLabel143:nClrText:= clGray
      ::oLabel153:nClrText:= clGray
      IF ::lRfcOk
         ::oED_IdItem:SetFocus(.T.)
         ::oED_IdItem:Redraw()
      ELSE
         ::oED_RFC:SetFocus(.T.)
         ::oED_IdItem:lFocused:= .F.
      ENDIF
   ELSE
      ::oBV_DatosCaja:lEnabled:= .T.
      ::oBV_Items:lEnabled:= .F.
      ::oBV_MenuLeft:lEnabled:= .T.
      ::oLabel111:nClrText:= clBlack
      ::oLabel112:nClrText:= clBlack
      ::oLabel113:nClrText:= clBlack
      ::oLabel128:nClrText:= clBlack
      ::oLabel143:nClrText:= clBlack
      ::oLabel153:nClrText:= clBlack
      IF ::lRfcOk
         ::oED_FolioVenta:SetFocus(.T.)
         ::oED_FolioVenta:Redraw()
         ::oED_IdItem:lFocused:= .F.
      ELSE
         ::oED_RFC:SetFocus(.T.)
         ::oED_IdItem:lFocused:= .F.
      ENDIF
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD LB_FacturaDirectaClick( oSender ) CLASS TFormFacturasTPV
   LOCAL cSQLQuery, aClientes,lRetorno,cKeyWord,cPassWord,oSQLClaves

  lRetorno:= .F.
  WITH OBJECT TFormPassword():New()
        :ShowModal()
        IF :nModalResult == mrOK
           cKeyWord:= AllTrim(:oEditPassword:Value)
           cSQLQuery:= "SELECT nip,nip_detectado,id_empleado,nom_empleado,categoria "+;
                       "FROM empleados"
           oSQLClaves:= AppData:oDSOreGTouch:Query( cSQLQuery )
           oSQLClaves:Open()
           oSQLClaves:GoTop()
           DO WHILE !oSQLClaves:EoF()
              IF oSQLClaves:nip!=NIL
                 cPassWord:= Decryptar256( oSQLClaves:nip, 22, ConexionClave( 5 ) ) //AllTrim(oSQLClaves:nip)
                 IF AllTrim(cKeyWord)==Alltrim(cPassWord)
                    IF oSQLClaves:CATEGORIA =="Gerente" .OR. oSQLClaves:CATEGORIA=="Supervisor"
                       lRetorno:= .T.
                       EXIT
                    ENDIF
                 ENDIF
              ENDIF
              oSQLClaves:Skip()
           ENDDO
        ENDIF
  END WITH
  IF !lRetorno
     RETURN .F.
  ENDIF
  ::oBtnFacturaDirecta:lPushed := !::oBtnFacturaDirecta:lPushed
  IF ::oBtnFacturaDirecta:lPushed
     ::oBV_DatosCaja:lEnabled:= .F.
     ::oBV_Items:lEnabled:= .T.
     ::oBV_MenuLeft:lEnabled:= .T.
     IF ::oSQLEmpresas:iva > 0
        ::oED_IVA:Value:= ::oSQLEmpresas:iva
     ELSE
        ::oED_IVA:Value:= 16
     ENDIF
     ::oED_FolioVenta:lFocused:= .F.
     ::oED_FolioVenta:Refresh()
     ::oLabel111:nClrText:= clGray
     ::oLabel112:nClrText:= clGray
     ::oLabel113:nClrText:= clGray
     ::oLabel128:nClrText:= clGray
     ::oLabel143:nClrText:= clGray
     ::oLabel153:nClrText:= clGray
     IF ::lRfcOk
        ::oED_IdItem:SetFocus(.T.)
        ::oED_IdItem:Redraw()
     ELSE
        ::oED_RFC:SetFocus(.T.)
        ::oED_IdItem:lFocused:= .F.
     ENDIF
  ELSE
     ::oBV_DatosCaja:lEnabled:= .T.
     ::oBV_Items:lEnabled:= .F.
     ::oBV_MenuLeft:lEnabled:= .T.
     ::oLabel111:nClrText:= clBlack
     ::oLabel112:nClrText:= clBlack
     ::oLabel113:nClrText:= clBlack
     ::oLabel128:nClrText:= clBlack
     ::oLabel143:nClrText:= clBlack
     ::oLabel153:nClrText:= clBlack
     IF ::lRfcOk
        ::oED_FolioVenta:SetFocus(.T.)
        ::oED_FolioVenta:Redraw()
        ::oED_IdItem:lFocused:= .F.
     ELSE
        ::oED_RFC:SetFocus(.T.)
        ::oED_IdItem:lFocused:= .F.
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FolioVentaExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
   LOCAL lReturn, nCuenta

   ::lExisteVenta := .F.
   ::oED_FolioVenta:Cargo:= .F.
   IF ( oNextCtl == ::oED_FechaVenta ) .OR. ;
         ( oNextCtl == ::oCbxTipoConsumo ) .OR. ;
         ( oNextCtl == ::oCbxCajas ) .OR. ;
         ( oNextCtl == ::oGB_Cancelar ) .OR. ;
         ( oNextCtl == ::oBtnTipoConsumo) .OR. ;
         ( oNextCtl == ::oBtnNumeroCaja) .OR. ;
         ( oNextCtl == ::oBtnFechaNotaVenta) .OR. ;
         ( oNextCtl == ::oBtnFacturaDirecta ) .OR. ;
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
               ::oBtnImportarVenta:SetFocus(.T.)
            ELSE
               ::oBtnImportarVenta:lEnabled:= .F.
            ENDIF
            RETURN lReturn
         ENDCASE
   ENDIF

RETURN .F.

//------------------------------------------------------------------------------
METHOD BtnNumeroCajaClick( oSender ) CLASS TFormFacturasTPV
   oSender:lPushed := !oSender:lPushed
   IF oSender:lPushed
      ::oCbxCajas:lEnabled:= .T.
      ::oCbxCajas:SetFocus(.T.)
   ELSE
      ::oCbxCajas:lEnabled:= .F.
      ::oED_FolioVenta:SetFocus(.T.)
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImportarVentaClick( oSender ) CLASS TFormFacturasTPV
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
   ::oSQLHistorico:Refresh()
   ::oDBBrowse2:GoBottom()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnFechaNotaVentaClick( oSender ) CLASS TFormFacturasTPV
  LOCAL oSQLClaves,cSQLQuery,lRetorno,cKeyWord,cPassword

  lRetorno:= .F.
  WITH OBJECT TFormPassword():New()
        :ShowModal()
        IF :nModalResult == mrOK
           cKeyWord:= AllTrim(:oEditPassword:Value)
           cSQLQuery:= "SELECT * FROM usuarios"
           oSQLClaves:= AppData:oDSOreGTouch:Query( cSQLQuery )
           oSQLClaves:Open()
           oSQLClaves:GoTop()
           DO WHILE !oSQLClaves:EoF()
              IF oSQLClaves:nip!=NIL
                 cPassword:= Decryptar256( oSQLClaves:nip, 22, ConexionClave( 5 ) ) //AllTrim(oSQLClaves:nip)
                 IF AllTrim(cKeyWord)==Alltrim(cPassword)
                   IF oSQLClaves:tipo_usuario=="Supervisor" .OR. ;
                      oSQLClaves:tipo_usuario=="Administrador" .OR. ;
                      oSQLClaves:tipo_usuario=="Jefe Piso"
                      lRetorno:= .T.
                      EXIT
                   ENDIF
                 ENDIF
              ENDIF
              oSQLClaves:Skip()
           ENDDO
        ENDIF
  END WITH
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
METHOD ED_IdItemExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
  LOCAL oWait, cID_Item, oSQLItems, cSQLQuery, nFieldPos,cMedida,aUnidades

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
      cSQLQuery:= "SELECT * FROM cat_articulos WHERE "+;
                  "id_item='" + AllTrim(oSender:value) + "'"
      WITH OBJECT ::oSQLItems
           :Close()
           :cSelect:= cSQLQuery
           :lOpen:= .T.
      END
      WaitOff()
      IF ::oSQLItems:RecCount()== 0
         WITH OBJECT TFormHlpArticulos():New()
              IF !Empty( oSender:Value )
                 :oEditBuscar:Value:= AllTrim(oSender:Value)
              ENDIF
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
      cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
                  "id_unidad='"+::oSQLItems:unidad_sat+ "'"
      aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
      ::oED_NombreItem:value:= ::oSQLItems:nombre_item
      ::oED_CostoItem:Value:= ::oSQLItems:precio1
      ::oED_UnidadSat:Value:= ::oSQLItems:unidad_sat
      ::oED_ClaveSAT:Value:= ::oSQLItems:clave_sat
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
METHOD ED_IdItemKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasTPV
  IF nKey == VK_ESCAPE
     ::oBtnUndoPartida:Click()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemBtnClick( oSender, Value ) CLASS TFormFacturasTPV

   WITH OBJECT TFormHlpArticulos():New()
        :oFP_Unidades:lEnabled:= .F.
        :oFolderItems:nIndex:= 1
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
METHOD ED_CantidadItemExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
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
METHOD ED_CostoItemExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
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
METHOD ED_DesctoItemExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
   ::oED_PrecioDescto:Value:=  (oSender:value/100) * ::oED_CostoItem:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoIvaExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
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
METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormFacturasTPV

   WITH OBJECT TFormHlpArticulos():New()
        :oFP_Items:lEnabled:= .F.
        :oFP_Sat:lEnabled:= .F.
        :oFolderItems:nIndex:= 3
        :oBtnNew:lEnabled:= .F.
        :oBtnEdit:lEnabled:= .F.
        :oBtnErase:lEnabled:= .F.
        :ShowModal()
        IF :nModalResult = mrOK
           oSender:Value:= PadR(:cID_item,20)
        ENDIF
        :Close()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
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
METHOD BtnCapturaClick( oSender ) CLASS TFormFacturasTPV
  LOCAL nFolCompra, nSubTotal, nImpTotal, nImpAuxi, nDescto1, nDescto2
  LOCAL nDescuentos, nNumCuenta, cNumCompra, nCostoReal
  LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, oEmpresa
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
  cSQLQuery:= "SELECT id_item,nombre_item FROM cat_articulos "+ ;
               "WHERE id_item='" + ::oED_IdItem:value + "'"
  aItem:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  IF ( aItem == NIL ) .OR. ( Len( aItem ) = 0 )
     WaitOff()
     MsgAlert("Artículo NO existe en la tabla... por favor verifique")
     RETURN .F.
  ENDIF
  IF !Empty( AllTrim(::oNE_ClaveCliente:Value) )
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
                 "precio," + ;              // 12
                 "pais,uso_cfdi FROM cat_clientes WHERE " + ;
                 "nif='" + ::oED_RFC:Value + "' AND "   + ;
                 "id_cliente='"+ AllTrim(::oNE_ClaveCliente:Value) + "'"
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
                 "precio," + ;              // 12
                 "pais,uso_cfdi FROM cat_clientes WHERE "+;
                 "nif='" + ::oED_RFC:Value + "'"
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
         ::oSQLHistorico:FOLIO_FACTURA:= "B"+StrZero(nFolioFactura,8)
         ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
         ::oSQLHistorico:HORA_FACTURA:= Time()
         ::oSQLHistorico:ID_CLIENTE := ::oNE_ClaveCliente:Value
         ::oSQLHistorico:RFC_CLIENTE:= ::oED_RFC:Value
         ::oSQLHistorico:TIPO_CFDI:= "Normal"
         ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
         ::oSQLHistorico:ESTATUS:= "P"
         ::oSQLHistorico:SEND_EMAIL:= "N"
         ::oSQLHistorico:VIGENTE:= "S"
         ::oSQLHistorico:FECHA_VENTA:= Date()
         ::oSQLHistorico:TIPO_CFDI:= "Normal"

         IF ::oCbxTipoIvaPartida:nIndex=3 .OR. ::oCbxTipoIvaPartida:cText= "Sin IVA"
            ::oSQLHistorico:IVA_PORCIENTO:= 0
            ::oSQLHistorico:IVA:= 0
         ENDIF
         IF aClientes != NIL
            IF Len(aClientes) > 0
               ::oSQLHistorico:nom_cliente:= aClientes[1, 3]
               ::oSQLHistorico:dom_cliente:= aClientes[1, 4]
               ::oSQLHistorico:num_int_cliente:= aClientes[1, 5]
               ::oSQLHistorico:num_ext_cliente:= aClientes[1, 6]
               ::oSQLHistorico:col_cliente:= aClientes[1, 7]
               ::oSQLHistorico:codpos_cliente:= aClientes[1, 8]
               ::oSQLHistorico:loc_cliente:= aClientes[1, 9]
               ::oSQLHistorico:mun_cliente:= aClientes[1,10]
               ::oSQLHistorico:edo_cliente:= aClientes[1,11]
            ENDIF
         ENDIF
         ::oSQLHistorico:Update()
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
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormFacturasTPV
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

  ::CalculaTotal()

  ::oBtnCaptura:lEnabled:= .F.
  ::oBtnCancelCaptura:lEnabled:= .F.

  ::oBrwDetalle:SetFocus()

  ::oBtnSave:lEnabled    := .T.
  ::oBtnCancelar:lEnabled:= .T.
  ::oBtnAddItem:lEnabled := .T.
  ::oBtnDelItem:lEnabled := .T.

  ::lAddItem:= .F.

  WaitOff()

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerCountTimer( oSender ) CLASS TFormFacturasTPV
   LOCAL cSQLQuery, nRecs, dFechaUno, dFechaDos, cFechaUno, cFechaDos

   dFechaUno:= BoM( Date() )
   dFechaDos:= EoM( Date() )
   cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
   cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )
   cSQLQuery:= "SELECT count(*) FROM facturas_historico WHERE " + ;
                "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                "fecha_factura>='" + cFechaUno + "' AND " + ;
                "fecha_factura<='" + cFechaDos + "'"
   nRecs := AppData:oMySQLMain:QueryValue( cSQLQuery )
   IF ValType( nRecs ) = "N"
      IF nRecs != ::oSQLHistorico:RecCount()
         ::oSQLHistorico:Refresh()
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD TimerHoraFacturaTimer( oSender ) CLASS TFormFacturasTPV
   ::oNE_HoraFactura:Value:= Time()
   ::oNE_TimeFacturaGlobal:Value:= Time()
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxEjercicioChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasTPV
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
METHOD DBBrowse2Column1GetData( oSender, Value, nImage ) CLASS TFormFacturasTPV
   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column2GetData( oSender, Value, nImage ) CLASS TFormFacturasTPV
   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column3GetData( oSender, Value, nImage ) CLASS TFormFacturasTPV
   DO CASE
   CASE Value == "S"; nImage := 6; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUndoGlobalClick( oSender ) CLASS TFormFacturasTPV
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
METHOD BrwNotasDeVentaColumn9GetData( oSender, Value, nImage ) CLASS TFormFacturasTPV

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPropinasColumn5GetData( oSender, Value, nImage ) CLASS TFormFacturasTPV
  LOCAL nLenRows

  nLenRows:= Len( ::oBrwPropinas:aArrayData )
  IF nLenRows > 0
     nImage:= If( ::oBrwPropinas:aArrayData[::oBrwPropinas:nArrayAt,6] == "S", 1, 2 )
     Value := ""
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD RM_VentasChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasTPV
  LOCAL nn,nLenArray,aTotales,aSales,cFolios

  IF ::oFolderGlobal:nIndex!= 1
     ::oFolderGlobal:nIndex:= 1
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
           ::oED_DescripcionGlobal:Value:= "Venta"
     CASE nIndex==2
           WaitOn("Filtrando ventas con Tarjetas de Débito..")
           nLenArray:= Len( ::aSales )
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,6]="Debito"
                  AAdd( ::oBrwNotasDeVenta:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
           ::oNE_ClaveItemGlobal:Value:= "GLOBAL-01"
           ::oED_DescripcionGlobal:Value:= "Venta"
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
           ::oED_DescripcionGlobal:Value:= "Venta"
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
           ::oED_DescripcionGlobal:Value:= "Venta"
     CASE oSender:nIndex==5
          ::oNE_ClaveItemGlobal:Value:= "GLOBAL-05"
          ::oED_DescripcionGlobal:Value:= "Propinas con Tarjetas "+CRLF+"Folios: "
          ::oCbxFormaPagoGlobal:nIndex:= 20
     CASE oSender:nIndex==6
          WaitOn("Todas las ventas..", "CFDI 3.3")
          ::oBrwNotasDeVenta:aArrayData:= ::aSales
          ::oNE_ClaveItemGlobal:Value:= "GLOBAL-06"
          ::oED_DescripcionGlobal:Value:= "Venta"
          ::oCbxFormaPagoGlobal:nIndex:= 20
  END CASE
  aTotales:= {0,0,0,0}
  IF oSender:nIndex!=5
     ::oBrwNotasDeVenta:Refresh(.T.)
     nLenArray:= Len(::oBrwNotasDeVenta:aArrayData)
     FOR nn:= 1 TO nLenArray
         aTotales[1]+= ::oBrwNotasDeVenta:aArrayData[nn,4] //EFECTIVO
         aTotales[2]+= ::oBrwNotasDeVenta:aArrayData[nn,5] //Tarjetas
         ::oBrwNotasDeVenta:aCols[2]:cFooter := "Totales-:"
         ::oBrwNotasDeVenta:aCols[4]:cFooter := Transform( aTotales[1],"999,999.99")
         ::oBrwNotasDeVenta:aCols[5]:cFooter := Transform( aTotales[2],"999,999.99")
         ::oNE_NoIdentificacion:Value:= "PUB-00"
     NEXT nn
  ENDIF
  DO CASE
     CASE oSender:nIndex==1
          ::oNE_SubTotalGlobal:Value:= aTotales[1] /* / 1.16  */
          ::oNE_IVAGlobal:Value:= 0.00 //::oNE_SubTotalGlobal:Value *.16
          ::oNE_TotalGlobal:Value:= aTotales[1]
     CASE oSender:nIndex==2
          ::oNE_SubTotalGlobal:Value:= aTotales[2] /* / 1.16  */
          ::oNE_IVAGlobal:Value:= 0.00 // ::oNE_SubTotalGlobal:Value *.16
          ::oNE_TotalGlobal:Value:= aTotales[2]
     CASE oSender:nIndex==3
          ::oNE_SubTotalGlobal:Value:= aTotales[2] /* / 1.16 */
          ::oNE_IVAGlobal:Value:= 0.00 // ::oNE_SubTotalGlobal:Value *.16
          ::oNE_TotalGlobal:Value:= aTotales[2]
     CASE oSender:nIndex==4
          ::oNE_SubTotalGlobal:Value:= aTotales[2] /*  / 1.16  */
          ::oNE_IVAGlobal:Value:= 0.00 // ::oNE_SubTotalGlobal:Value *.16
          ::oNE_TotalGlobal:Value:= aTotales[2]
     CASE oSender:nIndex==5
          nLenArray:= Len(::oBrwPropinas:aArrayData)
         ::oNE_NoIdentificacion:Value:= "PUB-00"
          FOR nn:= 1 TO nLenArray
              aTotales[3]+= ::oBrwPropinas:aArrayData[nn,3] // TARJETAS
              aTotales[4]+= ::oBrwPropinas:aArrayData[nn,4] // PROPINAS
              ::oBrwPropinas:aCols[2]:cFooter := "Totales-:"
              ::oBrwPropinas:aCols[3]:cFooter := Transform( aTotales[3],"999,999.99")
              ::oBrwPropinas:aCols[4]:cFooter := Transform( aTotales[4],"999,999.99")
              ::oED_DescripcionGlobal:Value += AllTrim(Str(::oBrwPropinas:aArrayData[nn,2]))+","
          NEXT nn
          ::oFolderGlobal:nIndex:= 2
          ::oNE_SubTotalGlobal:Value:= aTotales[4]
          ::oNE_IVAGlobal:Value:= 0.00
          ::oNE_TotalGlobal:Value:= aTotales[4]
          ::oBrwPropinas:SetFocus(.T.)
     CASE oSender:nIndex==6
          ::oNE_SubTotalGlobal:Value:= aTotales[2]
          ::oNE_IVAGlobal:Value:= 0.00
          ::oNE_TotalGlobal:Value:= aTotales[2]
  END CASE
  WaitOff()
  ::oED_DescripcionGlobal:Value:= SubStr(::oED_DescripcionGlobal:Value,1,Len(::oED_DescripcionGlobal:Value)-1)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarFacturaGlobalClick( oSender ) CLASS TFormFacturasTPV
  LOCAL oEmpresa,cSQLQuery,lNuevo,nFolioFactura,nIVA,nLastFolio,nLen,aLastFolios,aFolios
  LOCAL cNombre,nPosCrlf,nCuantasVentas,nVenta,nTotFacturado,cTipoSoftware,nErrorCode
  LOCAL cFileVentas,cMES_ANIO ,cDirXML,cFilePropinas

  lNuevo:= .F.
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
	  ::oSQLHistorico:serie:= ""
	  ::oSQLHistorico:folio_factura:= "B"+StrZero(nFolioFactura,8)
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

	::oSQLHistorico:fecha_factura:= ::oED_FechaFacturaGlobal:Value
	::oSQLHistorico:hora_factura:= Time()
	::oSQLHistorico:fecha_venta:= ::oED_FechaNotasVenta:Value
	::oSQLHistorico:fecha_pago:= ::oED_FechaNVFinal:Value
	::oSQLHistorico:forma_pago:= Left( ::oCbxFormaPagoGlobal:cText,2)
	::oSQLHistorico:cuenta_pago:= ""
	::oSQLHistorico:condiciones_pago:= ""
	::oSQLHistorico:id_cliente:= ::oNE_IDClienteGlobal:Value
	::oSQLHistorico:rfc_cliente:= ::oED_RfcClienteGlobal:Value
   ::oSQLHistorico:nom_cliente:= "VENTAS AL PUBLICO EN GENERAL"
	::oSQLHistorico:sumatoria:= ::oNE_SubTotalGlobal:Value
	::oSQLHistorico:iva_porciento:= 0.00 // 160000
	::oSQLHistorico:iva:= ::oNE_IVAGlobal:Value
	::oSQLHistorico:total:= ::oNE_TotalGlobal:Value
	::oSQLHistorico:total_venta:= ::oNE_TotalGlobal:Value
   IF !Empty(::oED_FechaNVFinal:Value)
      ::oSQLHistorico:fecha_pago:= ::oED_FechaNVFinal:Value
   ENDIF
   ::oSQLHistorico:Update()

   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa:= AppData:cIDCompany
   ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
   ::oSQLDetalle:fecha_factura:= ::oED_FechaFacturaGlobal:Value
   ::oSQLDetalle:id_item:= "PUB-00"
   ::oSQLDetalle:nom_item:= ::oED_DescripcionGlobal:value
   ::oSQLDetalle:descripcion_item:= ""
   ::oSQLDetalle:unidad:= ""
   ::oSQLDetalle:unidad_sat:= "ACT"
   ::oSQLDetalle:clave_sat:= "01010101"
   ::oSQLDetalle:tipo_iva:= "IVA Incluido"
   ::oSQLDetalle:cantidad:= 1
   ::oSQLDetalle:precio:= ::oNE_SubTotalGlobal:Value
   ::oSQLDetalle:subtotal:= ::oNE_SubTotalGlobal:Value
   ::oSQLDetalle:total:= ::oNE_TotalGlobal:Value
   IF ::oNE_IvaGlobal:Value > 0
      ::oSQLDetalle:precio_iva:= ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:subtotal_coniva:= ::oNE_SubTotalGlobal:Value
      ::oSQLDetalle:iva_importe:= ::oNE_IvaGlobal:value
      ::oSQLDetalle:iva_porciento:= 0.160000
   ELSE
      ::oSQLDetalle:precio_iva:= 0.00
      ::oSQLDetalle:subtotal_coniva:= 0.00
      ::oSQLDetalle:iva_importe:= 0.00
      ::oSQLDetalle:iva_porciento:= 0.00
   ENDIF
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:Update()

   nCuantasVentas:= Len( ::oBrwNotasDeVenta:aArrayData )
   cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )
   nErrorCode:= 0

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
                StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMES_ANIO )

   cFileVentas:= cDirXML + "\" + ;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:SERIE ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".VTA"

   cFilePropinas:= cDirXML + "\" + ;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:SERIE ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PRO"

   ft_SaveArr( ::oBrwNotasDeVenta:aArrayData, cFileVentas, @nErrorCode )
   ft_SaveArr( ::oBrwPropinas:aArrayData, cFilePropinas, @nErrorCode )

   WaitOn("Actualizando ventas facturadas")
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
                /*
                cSQLQuery:= "UPDATE mesas_historico SET " + ;
                            "tot_facturado='" + AllTrim(Str(nTotFacturado,15,2)) + "'," + ;
                            "id_cliente='"+::oED_RfcClienteGlobal:Value+"' WHERE " + ;
                            "folio_venta='" + AllTrim(Str(::oBrwNotasDeVenta:aArrayData[nVenta,2],15,2)) + "' AND " + ;
                            "fecha_venta='" + DToS( ::oED_FechaNotasVenta:Value ) + "'"
               AppData:oDSOreGTouch:Execute( cSQLQuery )
               */
            NEXT
      RECOVER
            WaitOff()
            MsgStop( "Ha ocurrido un Error en el Servidor..", "Error de Conexión" )
            AppData:oMySQLMain:RollBackTrans()
           ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
           ::oFolderPage3:lEnabled:= .F.
           ::oTabCtrl:nIndex:= 1
           ::oBrwNotasDeVenta:Zap()
            ::oBrwPropinas:Zap()
            RETURN .T.
      END SEQUENCE
      AppData:oMySQLMain:CommitTrans()
   ELSE
   ENDIF
   WaitOff()
   ::oED_FechaNotasVenta:Value:= CToD("  /  /    ")
   ::oFolderPage3:lEnabled:= .F.
   ::oTabCtrl:nIndex:= 1
   ::oBrwNotasDeVenta:Zap()
   ::oBrwPropinas:Zap()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnRefreshClick( oSender ) CLASS TFormFacturasTPV

   WITH OBJECT ::oSQLHistorico
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM facturas_historico WHERE " + ;
                   "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                   "month(fecha_factura)='" + AllTrim(Str(Month( Date() ))) + "' " + ;
                   "ORDER BY fecha_factura,folio_factura"
        :lOpen := .T.
   END
   ::oSQLHistorico:Refresh()
   ::oSQLHistorico:GoBottom()
   ::oDBBrowse2:SetFocus()
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxMesEjercicioChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasTPV
 LOCAL cSQLQuery, aYears, aFacturas, aFacs, nPos, dFechaUno, dFechaDos, cFechaUno, cFechaDos
 LOCAL dFecha, nMes, nMesActual, aMeses

 dFecha:= "01/" + StrZero( nIndex, 2 ) + "/" + ::oCbxEjercicio:cText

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

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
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
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormFacturasTPV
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
METHOD ChkQuitarPonerIVAChange( oSender ) CLASS TFormFacturasTPV
  LOCAL nImporteIVA,nSubTotal

  IF oSender:lChecked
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
METHOD BrwPropinasColumn4PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormFacturasTPV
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
METHOD BrwNotasDeVentaColumn6PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormFacturasTPV
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]>0
     IF !::oBrwNotasDeVenta:IsMultipleEdit() .and. !lCanceled
         ::oBrwNotasDeVenta:SetValue( 6, Value )
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaColumn6Edit( oSender, Value, lMultiEdit ) CLASS TFormFacturasTPV
  IF ::oBrwNotasDeVenta:aArrayData[::oBrwNotasDeVenta:nArrayAt ,5]=0
     RETURN .F.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditarConceptoClick( oSender ) CLASS TFormFacturasTPV
   ::oNE_SubTotalGlobal:lEnabled:= .T.
   ::oNE_IvaGlobal:lEnabled:= .T.
   ::oNE_TotalGlobal:lEnabled:= .T.
   ::oED_DescripcionGlobal:lEnabled:= .T.
   ::oNE_SubTotalGlobal:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveConceptoClick( oSender ) CLASS TFormFacturasTPV
   ::oNE_SubTotalGlobal:lEnabled:= .F.
   ::oNE_IvaGlobal:lEnabled:= .F.
   ::oNE_TotalGlobal:lEnabled:= .F.
   ::oED_DescripcionGlobal:lEnabled:= .F.
   ::oBrwNotasDeVenta:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwNotasDeVentaKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasTPV
  LOCAL nLenArray,nn, aTotales

  IF nKey== VK_DELETE
     aTotales:= {0,0}
     IF MsgYesNo( "ESTÁ SEGURO DE ELIMINAR LA VENTA?", "Borrar Venta CFDI 3.3" )
        WaitOn("Actualizando relación de folios y totales", "CFDI 3.3")
        ::oBrwNotasDeVenta:Delete()
        nLenArray:= Len(::oBrwNotasDeVenta:aArrayData)
        FOR nn:= 1 TO nLenArray
            aTotales[1]+= ::oBrwNotasDeVenta:aArrayData[nn,4] //EFECTIVO
            aTotales[2]+= ::oBrwNotasDeVenta:aArrayData[nn,5] //Tarjetas
            ::oBrwNotasDeVenta:aCols[2]:cFooter := "Totales-:"
            ::oBrwNotasDeVenta:aCols[4]:cFooter := Transform( aTotales[1],"999,999.99")
            ::oBrwNotasDeVenta:aCols[5]:cFooter := Transform( aTotales[2],"999,999.99")
            ::oNE_NoIdentificacion:Value:= "PUB-00"
        NEXT nn
        WaitOff()
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPropinasKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasTPV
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
METHOD ModImprimirFormato( oSender ) CLASS TFormFacturasTPV
   LOCAL cFileXML,cDirPDF,cMES_ANIO,cFilePDF

   IF ::oDBBrowse2:nRowSel > 0
      cMES_ANIO:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
                  StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

      cDirPDF:= SetGetDirPDF( cMES_ANIO ) + "\"
      cFileXML:= ""
      WITH OBJECT TFacturaPDF():Create()
         :oSQLFacturas:= ::oSQLHistorico:Clone()
         :oSQLDetalle:= ::oSQLDetalleMain:Clone()
         IF ::oSQLHistorico:FieldExist("PROPINA_VENTA")
            :New( cFileXML, cDirPDF, ::oSQLHistorico:PROPINA_VENTA)
         ELSE
            :New( cFileXML, cDirPDF )
         ENDIF
         cFilePDF := :cFilePDF
         IF ::oSQLHistorico:VIGENTE == "X"
            :lCancelada:= .T.
         ENDIF
         IF ::oSQLHistorico:tipo_comprobante="P"
            :cEsComplemento:= "SI"
         ENDIF
         IF :ImprimeFactura()
            :End( .F. )
         ENDIF
         IF HB_ISPOINTER( :pPdf )
            HPDF_Free( :pPdf )
         ENDIF
         wapi_ShellExecute( 0, 'open', cFilePDF, , 0, 0 )
      END WITH
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaNotasVentaExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
   ::oBtnOkFacturaGlobal:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RfcPagosBtnClick( oSender, Value ) CLASS TFormFacturasTPV
   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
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
METHOD ED_RfcPagosExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  aClientes:= {}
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
         cSQLQuery := "SELECT id_cliente," + ;          // 1
                      "nif,"        +  ;         // 2
                      "nombre_cliente,"  + ;     // 3
                      "domicilio,"  + ;          // 4
                      "no_interior," + ;          // 5
                      "no_exterior," + ;         // 6
                      "colonia,"    + ;          // 7
                      "cod_postal," + ;          // 8
                      "localidad,"  + ;          // 9
                      "municipio,"  + ;          // 10
                      "estado," + ;              // 11
                      "precio," + ;              // 12
                      "pais,uso_cfdi " + ;                // 13
                      "FROM cat_clientes WHERE " + ;
                      "nif='" + oSender:value + "' AND "+;
                      "id_cliente='" + AllTrim(::oNE_ClaveClientePagos:Value) + "'"
     ELSE
        cSQLQuery:= "SELECT id_cliente," + ;   // 1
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
                    "precio," + ;              // 12
                    "pais,uso_cfdi "    + ;             // 13
                    "FROM cat_clientes " + ;
                    "WHERE nif='"  + oSender:value + "'"
     ENDIF
     aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
     IF aClientes==NIL
        WITH OBJECT TFormHelpClientes():New(Self)
             IF !Empty( AllTrim(::oED_RfcPagos:Value) )
                :oEditBuscar:Value:= AllTrim(::oED_RfcPagos:Value)
             ENDIF
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::cID_Cliente := :cID_Cliente
                ::oNE_ClaveClientePagos:Value :=  :cID_Cliente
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
                            "precio," + ;              // 12
                            "pais,uso_cfdi "    + ;             // 13
                            "FROM cat_clientes WHERE "+;
                            "nif='"  + oSender:value + "' AND "+;
                            "id_cliente='" + AllTrim(::oNE_ClaveClientePagos:Value ) + "'"
                aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
                ::RellenaCliente( @aClientes )
                ::lRfcOk:= .T.
                oSender:lFocused:= .F.
                oSender:Refresh()
                ::oNE_NombreClientePagos:Value:= AllTrim(aClientes[1,1])+CRLF+;
                                 AllTrim(aClientes[1,2])+CRLF+;
                                 AllTrim(aClientes[1,3])
                RETURN .T.
             ENDIF
         END WITH
     ELSE
        IF Len(aClientes)=0
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RfcPagos:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RfcPagos:Value)
                ENDIF
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveClientePagos:Value :=  :cID_Cliente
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
                               "precio," + ;              // 12
                               "pais,uso_cfdi "    + ;             // 13
                               "FROM cat_clientes WHERE "+;
                               "nif='"  + oSender:value + "' AND "+;
                               "id_cliente='" + AllTrim(::oNE_ClaveClientePagos:Value ) + "'"
                   aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
                   ::RellenaCliente( @aClientes )
                   ::lRfcOk:= .T.
                   oSender:lFocused:= .F.
                   oSender:Refresh()
                ::oNE_NombreClientePagos:Value:= AllTrim(aClientes[1,1])+CRLF+;
                                 AllTrim(aClientes[1,2])+CRLF+;
                                 AllTrim(aClientes[1,3])
                   RETURN .T.
                ENDIF
            END WITH
            oSender:SetFocus()
            ::lRfcOk:= .F.
            RETURN .F.
        ELSE
           IF Len(aClientes)=1
              ::RellenaCliente( @aClientes )
              oSender:SetFocus()
              ::lRfcOk:= .T.
              oSender:lFocused:= .F.
              oSender:Refresh()
                ::oNE_NombreClientePagos:Value:= AllTrim(aClientes[1,1])+CRLF+;
                                 AllTrim(aClientes[1,2])+CRLF+;
                                 AllTrim(aClientes[1,3])
              RETURN .T.
           ELSE
              WITH OBJECT TFormHelpClientes():New(Self)
                   IF !Empty( AllTrim(::oED_RfcPagos:Value) )
                      :oEditBuscar:Value:= AllTrim(::oED_RfcPagos:Value)
                   ENDIF
                   :ShowModal()
                   IF :nModalResult == mrOK
                      oSender:Value:= :cRFC_Cliente
                      ::cID_Cliente := :cID_Cliente
                      ::oNE_ClaveClientePagos:Value :=  :cID_Cliente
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
                                  "precio," + ;              // 12
                                  "pais,uso_cfdi "    + ;             // 13
                                  "FROM cat_clientes WHERE "+;
                                  "nif='"  + oSender:value + "' AND "+;
                                  "id_cliente='" + AllTrim(::oNE_ClaveClientePagos:Value ) + "'"
                      aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
                      ::RellenaCliente( @aClientes )
                      ::lRfcOk:= .T.
                      oSender:lFocused:= .F.
                      oSender:Refresh()
                      ::oNE_NombreClientePagos:Value:= AllTrim(aClientes[1,1])+CRLF+;
                                 AllTrim(aClientes[1,2])+CRLF+;
                                 AllTrim(aClientes[1,3])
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

METHOD ED_UsoCFDIPagosBtnClick( oSender, Value ) CLASS TFormFacturasTPV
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
METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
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
METHOD BtnAddDRClick( oSender ) CLASS TFormFacturasTPV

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
METHOD BtnGrabarPagosClick( oSender ) CLASS TFormFacturasTPV
  LOCAL nFolCompra, nSubTotal, nImpTotal, nImpAuxi, nDescto1, nDescto2
  LOCAL nDescuentos, nNumCuenta, cNumCompra, nCostoReal,oSQLDoctos
  LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, oEmpresa
  LOCAL aLastFolios,nFolio,nLen,aFolios,nLastFolio,nImporte,oSQLDoctosR

  IF ::oSQLDoctosDR:RecCount()=0
     MsgStop("Es necesario que capture los Documentos Relacionados al pago", "CFDI 3.3")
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
                 "precio," + ;              // 11
                 "pais,uso_cfdi FROM cat_clientes WHERE " + ;
                 "nif='" + ::oED_RfcPagos:Value + "' AND "   + ;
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
                 "precio," + ;              // 11
                 "pais,uso_cfdi FROM cat_clientes WHERE "+;
                 "nif='" + ::oED_RfcPagos:Value + "'"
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
         ::oSQLPagos:folio_factura:= "B"+StrZero(nFolioFactura,6)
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
   ::oSQLHistorico:Refresh()
   ::oDBBrowse2:GoRight()
   ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FolioFacturaPagosExit( oSender, oNextCtl ) CLASS TFormFacturasTPV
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
METHOD BtnOkDRClick( oSender ) CLASS TFormFacturasTPV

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
METHOD BtnUndoDRClick( oSender ) CLASS TFormFacturasTPV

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
METHOD BrwNotasDeVentaClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasTPV
   ::oNE_SubTotalGlobal:lEnabled:= .F.
   ::oNE_IvaGlobal:lEnabled:= .F.
   ::oNE_TotalGlobal:lEnabled:= .F.
   ::oED_DescripcionGlobal:lEnabled:= .F.
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2RClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasTPV

   oSender:Showpopupmenu( ::oPM_BrowseMain, nCol, nRow )

RETURN Nil

//------------------------------------------------------------------------------
METHOD CopyFolioFactura() CLASS TFormFacturasTPV

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:folio_factura )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormFacturasTPV

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:uuid )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormFacturasTPV

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:rfc_cliente )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearComplementoPago() CLASS TFormFacturasTPV

  IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
     // ::AddFacturaPagos(444)
  ELSE
     ::Generar_PDF()
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormFacturasTPV
  LOCAL cSQLQuery,lEditarCliente

  IF ::oSQLHistorico:UUID != NIL
     IF !Empty( ::oSQLHistorico:UUID )
        ::Generar_PDF()
        RETURN NIL
     ENDIF
  ENDIF
  lEditarCliente:= .F.
  WaitOn("Recuperando datos del cliente..", "CFDI 3.3")
  WITH OBJECT ::oSQLClientes
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM cat_clientes WHERE id_cliente='"+::oSQLHistorico:id_cliente+"'"
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
  END WITH
  WITH OBJECT TAbcClientes():New(Self)
       ::oSQLClientes:Edit()
       :oClave:lEnabled:= .F.
       :oED_RFC:SetFocus()
       :ShowModal()
       IF :nModalResult == mrOK
          IF ::oSQLClientes:lOnEdit()
             ::oSQLClientes:Update()
          ENDIF
          lEditarCliente:= .T.
       ENDIF
  END WITH
  IF ::oSQLClientes:lOnEdit() .OR. ::oSQLClientes:lOnAppend()
     ::oSQLClientes:Cancel()
  ENDIF
  IF lEditarCliente
     cSQLQuery:= "UPDATE facturas_historico SET "+;
                 "rfc_cliente='"+ AllTrim(::oSQLClientes:nif)+"',"+;
                 "nom_cliente='"+ AllTrim(::oSQLClientes:nombre_cliente)+"',"+;
                 "dom_cliente='"+ AllTrim(::oSQLClientes:domicilio)+"',"+;
                 "num_ext_cliente='"+ AllTrim(::oSQLClientes:no_exterior)+"',"+;
                 "num_int_cliente='"+ AllTrim(::oSQLClientes:no_interior)+"',"+;
                 "col_cliente='"+ AllTrim(::oSQLClientes:colonia)+"',"+;
                 "codpos_cliente='"+ AllTrim(::oSQLClientes:cod_postal)+"',"+;
                 "loc_cliente='"+ AllTrim(::oSQLClientes:localidad)+"',"+;
                 "mun_cliente='"+ AllTrim(::oSQLClientes:municipio)+"',"+;
                 "edo_cliente='"+ AllTrim(::oSQLClientes:estado)+"',"+;
                 "pais_cliente='"+ AllTrim(::oSQLClientes:pais)+"',"+;
                 "correo='"+ AllTrim(::oSQLClientes:email)+"',"+;
                 "email='"+ AllTrim(::oSQLClientes:email)+"' "+;
                 "WHERE "+;
                 "id_empresa='"+::oSQLHistorico:id_empresa+"' AND "+ ;
                 "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+ ;
                 "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+ "'"

          AppData:oMySQLMain:Execute( cSQLQuery )
          ::oSQLHistorico:RefreshCurrent()
  ENDIF
  ::oSQLClientes:Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ToolBarItem2Click( oSender ) CLASS TFormFacturasTPV
   ::AddFactura()
RETURN Nil

//------------------------------------------------------------------------------
METHOD GMailoAuth20( oSender ) CLASS TFormFacturasTPV
RETURN NIL

//------------------------------------------------------------------------------
