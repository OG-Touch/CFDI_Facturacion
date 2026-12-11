/*
 * Proyecto: SoftAdmin
 * Fichero: AbmFacturas.prg
 * Descripción:
 * Autor:
 * Fecha: 23/11/2009
 */

#include "Xailer.ch"
#include "FileIO.ch"

CLASS TFormFacturasBudget FROM TForm

   COMPONENT oSQLFacturas
   COMPONENT oSQLClientes
   COMPONENT oSQLItems
   COMPONENT oSQLEmpresas
   COMPONENT oSQLDetalle

   COMPONENT oPanel1
   COMPONENT oBrwFacturas
   COMPONENT oToolBar
   COMPONENT oTabCtrl
   COMPONENT oBevel1

   COMPONENT oFolderPage1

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
   COMPONENT oLabel82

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

   COMPONENT oBrwFacturasColumn2
   COMPONENT oBrwFacturasColumn6
   COMPONENT oBrwFacturasColumn7
   COMPONENT oBrwFacturasColumn9
   COMPONENT oBrwDetalleColumn2
   COMPONENT oBrwDetalleColumn4
   COMPONENT oBrwFacturasColumn5
   COMPONENT oBrwDetalleColumn5
   COMPONENT oBrwDetalleColumn7
   COMPONENT oBrwFacturasColumn1
   COMPONENT oBrwDetalle

   COMPONENT oFolderPage2
   COMPONENT oBV_Head
   COMPONENT oBV_Totales
   COMPONENT oBevel8
   COMPONENT oSP_DatosCliente
   COMPONENT oBV_Adorno1
   COMPONENT oBV_Clientes
   COMPONENT oNE_CodeCliente
   COMPONENT oNE_NombreCliente
   COMPONENT oArrayBrowse1Column1
   COMPONENT oBrwDetalleColumn3
   COMPONENT oBV_Browses
   COMPONENT oBV_UUIDMain
   COMPONENT oBrwDetalleMainColumn2
   COMPONENT oBevel13
   COMPONENT oLB_Sucursal
   COMPONENT oTimerCount
   COMPONENT oBrwDetalleMainColumn5
   COMPONENT oBrwDetalleColumn6
   COMPONENT oSQLiteDS
   COMPONENT oBevel12
   COMPONENT oBtnOkBudget
   COMPONENT oBtnCancelBudget
   COMPONENT oBV_StatusTimbrado
   COMPONENT oLB_StatusTimbrado
   COMPONENT oBevel15
   COMPONENT oED_Concepto
   COMPONENT oED_CuentaPredial
   COMPONENT oBV_ImgOG
   COMPONENT oCbxClaveSAT
   COMPONENT oBrwDetalleMainColumn8
   COMPONENT oBrwUUIDColumn1
   COMPONENT oBrwUUIDColumn2
   COMPONENT oBrwUUIDColumn3
   COMPONENT oBrwUUIDColumn4
   COMPONENT oBrwUUIDColumn5
   COMPONENT oBrwUUIDColumn6
   COMPONENT oBrwUUIDColumn7
   COMPONENT oPM_TipoCFDI
   COMPONENT oPM_Reportes
   COMPONENT oPM_BrowseMain
   COMPONENT oSQLPagos
   COMPONENT oBevel76
   COMPONENT oLabel315
   COMPONENT oLabel153
   COMPONENT oLabel316
   COMPONENT oLabel154
   COMPONENT oLabel155
   COMPONENT oBevel77
   COMPONENT oBevel78
   COMPONENT oTotalRenta
   COMPONENT oBtnCalcularRecibo
   COMPONENT oBevel79
   COMPONENT oLabel76
   COMPONENT oLabel79
   COMPONENT oLabel80
   COMPONENT oLabel156
   COMPONENT oLabel157
   COMPONENT oLabel78
   COMPONENT oBevel80
   COMPONENT oSumatoria
   COMPONENT oED_ImporteIVA
   COMPONENT oSubTotal
   COMPONENT oTotal_ISR
   COMPONENT oTotal_IVA
   COMPONENT oTotal
   COMPONENT oBevel81
   COMPONENT oLabel93
   COMPONENT oLabel94
   COMPONENT oLabel147
   COMPONENT oLabel96
   COMPONENT oLabel97
   COMPONENT oLabel98
   COMPONENT oLabel148
   COMPONENT oLabel149
   COMPONENT oLabel144
   COMPONENT oBevel83
   COMPONENT oBevel82
   COMPONENT oNE_FolioFactura
   COMPONENT oNE_ClaveCliente
   COMPONENT oNE_PrecioCliente
   COMPONENT oBevel84
   COMPONENT oED_FechaFactura
   COMPONENT oNE_HoraFactura
   COMPONENT oCbxTipoComprobante
   COMPONENT oBevel85
   COMPONENT oLB_IVA
   COMPONENT oED_IVA
   COMPONENT oLabel151
   COMPONENT oIVA_Retenido
   COMPONENT oLabel152
   COMPONENT oISR_Retenido
   COMPONENT oLabel364
   COMPONENT oBevel86
   COMPONENT oED_RFC
   COMPONENT oNE_NombreUnidad
   COMPONENT oED_UnidadSat
   COMPONENT oLabel141
   COMPONENT oED_FechaUnoFiltro
   COMPONENT oLabel314
   COMPONENT oED_FechaDosFiltro
   COMPONENT oBtnEjecutar
   COMPONENT oLabel365
   COMPONENT oBevel177
   COMPONENT oED_MetodoDePago
   COMPONENT oNE_MetodoDePago
   COMPONENT oBevel176
   COMPONENT oED_FormaDePago
   COMPONENT oNE_FormaDePago
   COMPONENT oBevel178
   COMPONENT oED_TipoDeImpuesto
   COMPONENT oNE_TipoDeImpuesto
   COMPONENT oBevel179
   COMPONENT oED_UsoCFDI
   COMPONENT oNE_UsoCFDI
   COMPONENT oBevel89
   COMPONENT oED_Regimen
   COMPONENT oNE_RegimenReceptor
   COMPONENT oED_CondicionPago
   COMPONENT oBtnDoctos
   COMPONENT oBevel180
   COMPONENT oBevel72
   COMPONENT oLabel131
   COMPONENT oLabel132
   COMPONENT oLabel133
   COMPONENT oLabel139
   COMPONENT oLabel150
   COMPONENT oLabel140
   COMPONENT oLabel357
   COMPONENT oBevel74
   COMPONENT oLabel358
   COMPONENT oLabel359
   COMPONENT oLabel360
   COMPONENT oLabel361
   COMPONENT oLabel362
   COMPONENT oLabel363
   COMPONENT oNE_FolioFiscal
   COMPONENT oBevel73
   COMPONENT oNE_FechaEmision
   COMPONENT oDBEdit2
   COMPONENT oNE_FechaTimbrado
   COMPONENT oNE_MetodoPago
   COMPONENT oNE_CuentaPago
   COMPONENT oNE_FormaPago
   COMPONENT oDBEdit3
   COMPONENT oBevel75
   COMPONENT oNE_Sumatoria
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_Subtotal
   COMPONENT oNE_ImporteISR
   COMPONENT oNE_Importe23
   COMPONENT oNE_TotalFactura
   COMPONENT oBevel181
   COMPONENT oLabel366
   COMPONENT oBrwDoctosRel
   COMPONENT oBrwDoctosRelColumn1
   COMPONENT oBrwDoctosRelColumn2
   COMPONENT oBrwDoctosRelColumn3
   COMPONENT oBrwDoctosRelColumn4
   COMPONENT oBrwDoctosRelColumn5
   COMPONENT oFolderPage3
   COMPONENT oBevel51
   COMPONENT oBevel139
   COMPONENT oBevel141
   COMPONENT oLabel396
   COMPONENT oLabel397
   COMPONENT oLabel398
   COMPONENT oLabel399
   COMPONENT oLabel403
   COMPONENT oLabel404
   COMPONENT oLabel444
   COMPONENT oBevel142
   COMPONENT oBevel143
   COMPONENT oNE_FolioFacturaPagos
   COMPONENT oBevel144
   COMPONENT oED_FechaCfdiPagos
   COMPONENT oNE_HoraFacturaPagos
   COMPONENT oLabel430
   COMPONENT oBevel189
   COMPONENT oNE_ComprobantePagos
   COMPONENT oBevel145
   COMPONENT oED_RfcPagos
   COMPONENT oBevel147
   COMPONENT oED_UsoCFDIPagos
   COMPONENT oNE_NombreUsoPagos
   COMPONENT oBevel146
   COMPONENT oED_RegimenPagos
   COMPONENT oNE_NombreRegimenPagos
   COMPONENT oBevel170
   COMPONENT oED_SaldoFactura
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
   COMPONENT oNE_ClaveClientePagos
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
   COMPONENT oBV_ItemPagos
   COMPONENT oBevel71
   COMPONENT oLabel354
   COMPONENT oBtnAddDR
   COMPONENT oBtnDelDR
   COMPONENT oBV_OkCancel
   COMPONENT oBtnUndoPagos
   COMPONENT oBrwUUID_Main
   COMPONENT oBrwUUID_MainColumn1
   COMPONENT oBrwUUID_MainColumn2
   COMPONENT oBrwUUID_MainColumn3
   COMPONENT oBrwUUID_MainColumn4
   COMPONENT oBrwUUID_MainColumn5
   COMPONENT oBrwUUID_MainColumn6
   COMPONENT oBrwUUID_MainColumn7
   COMPONENT oBrwUUID_MainColumn8
   COMPONENT oBrwUUID_MainColumn9
   COMPONENT oBrwUUID_MainColumn10
   COMPONENT oBrwUUID_MainColumn11
   COMPONENT oBrwUUID_MainColumn12
   COMPONENT oBrwUUID_MainColumn13
   COMPONENT oBrwUUID_MainColumn14
   COMPONENT oBrwUUID_MainColumn15
   COMPONENT oBrwUUID_MainColumn16
   COMPONENT oSQLDoctosDR
   COMPONENT oBevel190
   COMPONENT oBrwDetalleMain
   COMPONENT oBrwDetalleMainColumn1
   COMPONENT oSQLDetalleMain

   DATA lAddChg,lClosed,lRfcOk,lEditarFactura,lExisteVenta,lAddItems,lAddOther,lEditarPago  INIT .F.
   DATA aNotas,aRemisiones,aCuartos,aCajas INIT {}
   DATA cID_Cliente,nDevice,aTerminales,nSumaDeIVA,cType_Customer,hPtr,nCapturaItem

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD FormShow( oSender )
   METHOD AddFactura( oSender )
   METHOD EditarFactura( oSender )
   METHOD EditarComplementoPago()

   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD EditRecord()
   METHOD CerrarFacturas( oSender )
   METHOD ModFiltraFacturas( oSender )
   METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwFacturasColumn1GetData( oSender, @Value, @nImage )

   METHOD ImprimirFactura( oSender )
   METHOD Timbrar_XML( oSender )
   METHOD CrearCfdi_Budget(oSender)
   METHOD Cancelar_CFDI( oSender )
   METHOD Cancelar_Folio()
   METHOD Generar_PDF( oSender )
   METHOD VerArchivoXML( oSender )
   METHOD OpenFolderPDF( oSender )
   METHOD OPenFolderXML( oSender )
   METHOD SendEmail( oSender )

   METHOD Generar_PDF( oSender )
   METHOD ImprimirFormato()
   METHOD BrwFacturasColumn2GetData( oSender, @Value, @nImage )

   METHOD TabCtrlKeyDown( oSender, nKey, nFlags )

   METHOD TimerCountTimer( oSender )
   METHOD BtnOkBudgetClick( oSender )
   METHOD BtnCancelBudgetClick( oSender )
   METHOD CbxClaveSATExit( oSender, oNextCtl )

   METHOD CopyFolioFactura( oSender )
   METHOD CopyUUID( oSender )
   METHOD CopyRFC( oSender )
   METHOD EditarDatosCliente(oSender)
   METHOD AddFacturaPagos( oSender )
   METHOD BtnCalcularReciboClick( oSender )
   METHOD BtnCalcularReciboExit( oSender, oNextCtl )
   METHOD ISR_RetenidoExit( oSender, oNextCtl )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD RellenarRFC(oSQLCliente)
   METHOD ED_UnidadSatBtnClick( oSender, Value )
   METHOD ED_UnidadSatExit( oSender, oNextCtl )
   METHOD BrwFacturasRClick( oSender, nKeys, nCol, nRow )
   METHOD BtnEjecutarClick( oSender )
   METHOD BrwFacturasChange( oSender, lBookMarkChanged )
   METHOD CambiarFechaHora()
   METHOD FolderPage1Close( oSender, nX, nY )
   METHOD ED_MetodoDePagoBtnClick( oSender, Value )
   METHOD ED_MetodoDePagoExit( oSender, oNextCtl )
   METHOD ED_FormaDePagoBtnClick( oSender, Value )
   METHOD ED_FormaDePagoExit( oSender, oNextCtl )
   METHOD ED_TipoDeImpuestoBtnClick( oSender, Value )
   METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD ED_RegimenExit( oSender, oNextCtl )
   METHOD ED_CondicionPagoBtnClick( oSender, Value )
   METHOD BtnDoctosClick( oSender )
   METHOD ED_RfcPagosExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIPagosBtnClick( oSender, Value )
   METHOD ED_RegimenPagosBtnClick( oSender, Value )
   METHOD ED_RegimenPagosExit( oSender, oNextCtl )
   METHOD BtnAddDRClick( oSender )
   METHOD BtnDelDRClick( oSender )
   METHOD BtnCancelCapturaClick( oSender )
   METHOD ComplementoDePagos( oSender )

ENDCLASS

#include "BrwFacturasBudget.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturasBudget
   LOCAL nTop, nLeft, nWidth, nHeight, nEle, oSQLPagos, cFechaUno, cFechaDos, aFacturas, aFacs
   LOCAL dFecha, dFechaUno, dFechaDos, aMeses, nMes, nMesActual, cMes, cSQLQuery, aYears, nPos
   LOCAL cID_Caja, aCajas, nLenCajas, nn,aFormasPago,cField

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")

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

  // ::oParent:oBV_ToolBar:lEnabled:= .F.
  // ::oParent:oBV_ToolBar:Hide()

  ::oParent:oTabsMenu:lEnabled:= .F.
  ::oParent:oTabsMenu:Hide()

   DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )

  ::oED_FechaUnoFiltro:Value:= Date()-8
  ::oED_FechaDosFiltro:Value:= Date()

   ::oLB_Sucursal:cText := Application:oMainForm:oLBExEmpresa:cText

   dFechaUno:= BoM( Date() )
   dFechaDos:= EoM( Date() )
   cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
   cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )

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
   END
   WITH OBJECT ::oSQLItems
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT * FROM cat_productos_sat WHERE 0"
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         MsgStop( "ERROR: No es posible abrir archivo de articulos", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END WITH
   WITH OBJECT ::oSQLFacturas
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= "SELECT master.*,catclien.* FROM facturas_budget AS master " + ;
            "INNER JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente" + ;
            " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
            " AND master.fecha_factura>='" + cFechaUno + "'" + ;
            " AND master.fecha_factura<='" + cFechaDos + "'" + ;
            " ORDER BY master.fecha_factura,master.folio_factura"
         :lOpen := .T.
         IF !:lOpen
            Wait_Off()
            MsgStop( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
               :cLastError, ;
               "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
   END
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
   WITH OBJECT ::oSQLPagos
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM facturas_budget WHERE '0'"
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

  ::oPM_TipoCFDI:aItems[1]:OnClick:= {|| ::AddFactura(), ::oTimerCount:Enable() }
  ::oPM_TipoCFDI:aItems[3]:OnClick:= {|| ::CrearComplementoPago(666), ::oTimerCount:Enable() }

  ::oPM_BrowseMain:aItems[1]:OnClick:= {|| ::EditarDatosCliente() }
  ::oPM_BrowseMain:aItems[3]:OnClick:= {|| ::CopyFolioFactura() }
  ::oPM_BrowseMain:aItems[5]:OnClick:= {|| ::CopyUUID() }
  ::oPM_BrowseMain:aItems[7]:OnClick:= {|| ::CopyRFC() }
  ::oPM_BrowseMain:aItems[9]:OnClick:= {|| ::CrearComplementoPago() }
  ::oPM_BrowseMain:aItems[11]:OnClick:= {|| ::CambiarFechaHora() }

  ::oPM_Reportes:aItems[1]:OnClick:= {|| ::ReportesDeFacturas(1) }
  ::oPM_Reportes:aItems[3]:OnClick:= {|| ::ReportesDeFacturas(2) }
  ::oPM_Reportes:aItems[5]:OnClick:= {|| ::ReportesDeFacturas(3) }

  ::oPM_Reportes:aItems[1]:nImage:= 1
  ::oPM_Reportes:aItems[3]:nImage:= 2
  ::oPM_Reportes:aItems[5]:nImage:= 3

   Wait_Off()
   WITH OBJECT ::oCbxTipoComprobante
        :aItems:= { "(I)-Ingreso", ;
                    "(E)-Egreso", ;
                    "(T)-Traslado", ;
                    "(N)-Nómina", ;
                    "(P)-Pago" }
        :nIndex:= 1
   END WITH

   WITH OBJECT ::oCbxClaveSAT
        :aItems:= {"<85121600> Servicios médicos de doctores especialistas", ;
                   "<80131500> Alquiler y arrendamiento de propiedades o edificaciones (Arrendamiento de bienes inmuebles)", ;
                   "<80131501> Arrendamiento de residencias, Renta de casa habitación", ;
                   "<80131502> Arrendamiento de instalaciones comerciales o industriales, Renta de local comercial",;
                   "<80131503> Arrendamientos de tierras, Renta de terreno", ;
                   "<80131504> Servicio de alojamiento temporal offshore",;
                   "<80131505> Renta o alquiler de oficinas portátiles o modulares, Servicio de arrendamiento de oficinas portátiles o modulares", ;
                   "<80131506> Renta o alquiler de baños portátiles, Servicio de arrendamiento de baños portátiles" }
        :Cargo:= { "85121600","80131500", "80131501", "80131502", "80131503", "80131504", "80131505", "80131506" }
        :nIndex:= 4
   END WITH

   Wait_Off()
   ::oTabCtrl:nIndex := 1
   ::oFolderPage2:lEnabled  := .F.
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   nMesActual := Month( Date() )
   ::nDevice := 1

RETURN NIL

//-----------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormFacturasBudget

   ::oTimerCount:Disable()

   ::oSQLFacturas:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()

   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()

   ::End()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturasBudget

   ::oBtnEjecutar:Click()
   ::oBrwFacturas:GoBottom()
   ::oBrwFacturas:SetFocus()
   ::oTimerCount:lEnabled := .T.

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasBudget

   ::oSQLFacturas:RefreshCurrent()
   IF ::oSQLFacturas:tipo_cfdi=="I"
      IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
         ::oSQLFacturas:Cancel()
      ENDIF
      IF ::oSQLFacturas:UUID==NIL .OR. Empty( ::oSQLFacturas:UUID )
         IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
            ::oSQLFacturas:Cancel()
         ENDIF
         ::EditarFactura()
         ::oSQLFacturas:RefreshCurrent()
      ELSE
         ::Generar_PDF(77,.T.)
      ENDIF
   ELSEIF ::oSQLFacturas:tipo_cfdi=="Pagos"
      IF ::oSQLFacturas:UUID == NIL .OR. Empty( ::oSQLFacturas:UUID )
         IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
            ::oSQLFacturas:Cancel()
         ENDIF
         ::EditarComplementoPago()
         ::oSQLFacturas:RefreshCurrent()
      ELSE
         IF ::oSQLDetalleMain:RecCount()>0
            ::Generar_PDF(77,.T.)
         ELSE
            ::EditarComplementoPago()
            ::oBrwFacturas:GoUp()
            ::oBrwFacturas:GoDown()
         ENDIF
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFactura( oSender ) CLASS TFormFacturasBudget
   LOCAL aButtons, cTipoFactura

   Wait_On("Conectando..")
   IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
      Wait_Off()
      MsgStop( "Limite de folios CFDI Asignados" )
      RETURN .F.
   ENDIF
   Wait_Off()
   IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Cancel()
   ENDIF
   ::lEditarFactura := .F.
   ::lAddChg:= .T.
   ::oToolBar:lEnabled:= .F.
   ::oFolderPage2:lEnabled:= .T.
   ::oBV_Head:lEnabled:= .T.
   ::oTabCtrl:nIndex := 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:SetFocus()
   ::oFolderPage2:Show()
   ::oNE_FolioFactura:Value := ::oSQLEmpresas:fol_budget + 1
   ::oNE_HoraFactura:Value := Time()
   ::oED_IVA:Value:= 16.00

   ::oSQLFacturas:AddNew()
   ::oSQLFacturas:id_empresa:= AppData:cIDCompany
   ::oSQLFacturas:fecha_venta:= Date()
   ::oSQLFacturas:hora_factura := Time()
   ::oSQLFacturas:estatus:= "P"
   ::oSQLFacturas:send_email:= "N"
   ::oSQLFacturas:condiciones_pago := "CONTADO"
   ::oSQLFacturas:iva_porciento := ::oSQLEmpresas:iva
   ::oCbxClaveSAT:nIndex:= 4
   ::oED_UnidadSAT:Value:= "E48"

   ::oISR_Retenido:Value:= 10.00 // ::oSQLEmpresas:isr_retenido
   ::oIVA_Retenido:Value:= 10.66 // ::oSQLEmpresas:iva_retenido

   IF ::oSQLEmpresas:registro_patronal!=NIL
      IF !Empty(::oSQLEmpresas:registro_patronal)
         ::oED_CuentaPredial:Value:= ::oSQLEmpresas:registro_patronal
      ENDIF
   ENDIF

   ::oSumatoria:Value   := 0
   ::oSubTotal:Value := 0
   ::oTotal_ISR:Value:= 0
   ::oTotal_IVA:Value:= 0
   ::oTotal:Value:= 0
   ::oTotalRenta:Value:= 0

   ::oNE_CodeCliente:Value  := ""
   ::oNE_NombreCliente:Value := ""
   ::oNE_NombreUnidad:Value:= "Unidad de Servicio"
   ::oED_CondicionPago:Value := "CONTADO"
   ::oED_TipoDeImpuesto:Value:= "002"
   ::oED_MetodoDePago:Value:= "PUE"

   ::oED_FechaFactura:Value := Date()
   ::oED_FechaFactura:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormFacturasBudget
   LOCAL aDetalle, nSubTotal, nIVA, nTotal, nImporteIVA, lTieneIVA, lMasIVA, nPerIVA
   LOCAL cSQLQuery, aSQLQuery, aClientes, nLenItems

   IF !::oBrwFacturas:nRowSel > 0
      RETURN .F.
   ENDIF
   ::oToolBar:lEnabled := .F.
   IF !Empty( AllTrim( ::oSQLFacturas:ID_CLIENTE ) )
      cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
                   "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "' AND "+;
                   "id_cliente='" + AllTrim( ::oSQLFacturas:ID_CLIENTE ) + "'"
   ELSE
      cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                   "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
   ENDIF
   WITH OBJECT ::oSQLClientes
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= cSQLQuery
      :Close()
      :lOpen := .T.
   END WITH
   Wait_Off()
   IF ::oSQLClientes:RecCount()>0
      ::RellenarRFC()
   ENDIF
   IF ::oSQLEmpresas:iva > 0
      nIVA := 1 + ( ::oSQLEmpresas:iva / 100 )
   ELSE
      nIVA := 0
   ENDIF
   ::lAddChg := .F.
   ::lEditarFactura:= .T.
   ::oNE_FolioFactura:Value := ::oSQLFacturas:FOLIO_FACTURA
   ::oNE_ClaveCliente:Value := ::oSQLFacturas:ID_CLIENTE
   IF ( ::oSQLFacturas:PRECIO_CLIENTE != NIL ) .OR. !Empty( ::oSQLFacturas:PRECIO_CLIENTE )
      ::oNE_PrecioCliente:Value := ::oSQLFacturas:PRECIO_CLIENTE
   ELSE
      ::oNE_PrecioCliente:Value := "1"
   ENDIF
   ::oTabCtrl:nIndex := 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.
   ::oFolderPage2:Show()

   WITH OBJECT ::oCbxTipoComprobante
        :aItems:= { "(I)-Ingreso", ;
                    "(E)-Egreso", ;
                    "(T)-Traslado", ;
                    "(N)-Nómina", ;
                    "(P)-Pago" }
        :nIndex:= 1
   END WITH

   WITH OBJECT ::oCbxClaveSAT
        :aItems:= {"<85121600> Servicios médicos de doctores especialistas", ;
                   "<80131500> Alquiler y arrendamiento de propiedades o edificaciones (Arrendamiento de bienes inmuebles)", ;
                   "<80131501> Arrendamiento de residencias, Renta de casa habitación", ;
                   "<80131502> Arrendamiento de instalaciones comerciales o industriales, Renta de local comercial",;
                   "<80131503> Arrendamientos de tierras, Renta de terreno", ;
                   "<80131504> Servicio de alojamiento temporal offshore",;
                   "<80131505> Renta o alquiler de oficinas portátiles o modulares, Servicio de arrendamiento de oficinas portátiles o modulares", ;
                   "<80131506> Renta o alquiler de baños portátiles, Servicio de arrendamiento de baños portátiles" }
        :Cargo:= { "85121600","80131500", "80131501", "80131502", "80131503", "80131504", "80131505", "80131506" }
        :nIndex:= 4
   END WITH
   ::oED_FechaFactura:Cargo:= ::oSQLFacturas:fecha_factura
   ::oED_FechaFactura:Value:= ::oSQLFacturas:fecha_factura
   ::oED_RFC:Value:= ::oSQLFacturas:rfc_cliente
   ::oED_MetodoDePago:Value:= ::oSQLFacturas:metodo_pago
   ::oED_FormaDePago:Value := ::oSQLFacturas:forma_pago
   ::oED_TipoDeImpuesto:Value := ::oSQLFacturas:tipo_impuesto
   ::oED_UsoCFDI:Value:= ::oSQLFacturas:uso_cfdi
   ::oED_Regimen:Value:= ::oSQLFacturas:regimen_receptor
   ::oED_CondicionPago:Value:= ::oSQLFacturas:condiciones_pago
   ::oED_Concepto:Value := ::oSQLFacturas:concepto_arrendamiento
   ::oED_UnidadSat:Value:= ::oSQLFacturas:unidad_sat
   ::oED_CuentaPredial:Value:= ::oSQLFacturas:cuenta_predial

   ::oED_IVA:Value:= ::oSQLFacturas:iva_porciento
   ::oISR_Retenido:Value:= ::oSQLFacturas:isr_retenido
   ::oIVA_Retenido:Value:= ::oSQLFacturas:iva_retenido
   ::oTotalRenta:Value:= ::oSQLFacturas:SUMATORIA

   ::oSumatoria:Value:= ::oSQLFacturas:SUMATORIA
   ::oED_ImporteIVA:Value:= ::oSQLFacturas:IVA
   ::oSubTotal:Value:= ::oSQLFacturas:SUMATORIA+::oSQLFacturas:IVA
   ::oTotal_ISR:Value:= ::oSQLFacturas:RETENER_ISR
   ::oTotal_IVA:Value:= ::oSQLFacturas:RETENER_IVA

   IF ::oSQLFacturas:UUID == NIL .OR. Empty( ::oSQLFacturas:UUID )
      ::oSQLFacturas:Refresh()
      IF ::oSQLFacturas:lOnEdit()
         ::oSQLFacturas:Cancel()
      ENDIF
      ::oSQLFacturas:Edit()
      ::oBV_Head:lEnabled := .T.
      ::oED_FechaFactura:lEnabled:= .F.
      ::oED_RFC:SetFocus(.t.)

   ELSE
      ::oBV_Head:lEnabled := .F.
      ::oLB_StatusTimbrado:cText := "Factura Timbrada"
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarComplementoPago( oSender ) CLASS TFormFacturasBudget
  LOCAL cSQLQuery,oSQLDoctoSR,aID_Cliente,aFormasPago

  ::oTimerCount:Stop()
  ::oTabCtrl:nIndex:= 3
  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage3:lEnabled:= .T.

  cSQLQuery:= "SELECT * FROM facturas_budget WHERE "+;
              "id_empresa='" + ::oSQLFacturas:id_empresa + "' AND " + ;
              "fecha_factura='" + DToS(::oSQLFacturas:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLFacturas:folio_factura + "'"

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
METHOD ModFiltraFacturas( oSender ) CLASS TFormFacturasBudget
   LOCAL cSQLQuery, nLenTab, lOkPress, dFechaInicial, dFechaFinal, cIDCliente
   LOCAL cFechaUno, cFechaDos, cRFCliente,cFolioFactura

   lOkPress := .F.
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
   IF dFechaInicial!=NIL .and. !Empty(dFechaInicial)
      IF dFechaFinal!=NIL .and. !Empty(dFechaFinal)
         cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_budget AS master " + ;
                     "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente" + ;
                     " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
                     " AND master.fecha_factura>='" + DToS(dFechaInicial) + "'" + ;
                     " AND master.fecha_factura<='" + DToS(dFechaFinal) + "'" + ;
                     " ORDER BY master.folio_factura"
         IF cRFCliente!=NIL .and. !Empty(cRFCliente)
            cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_budget AS master " + ;
                       "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente" + ;
                       " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
                       " AND master.fecha_factura>='" + DToS(dFechaInicial) + "'" + ;
                       " AND master.fecha_factura<='" + DToS(dFechaFinal) + "'" + ;
                       " AND master.rfc_cliente='" + cRFCliente + "'" + ;
                       " ORDER BY master.folio_factura"
            IF cFolioFactura!=NIL .and. !Empty(cFolioFactura)
               cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_budget AS master " + ;
                          "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente" + ;
                          " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
                          " AND master.fecha_factura>='" + DToS(dFechaInicial) + "'" + ;
                          " AND master.fecha_factura<='" + DToS(dFechaFinal) + "'" + ;
                          " AND master.rfc_cliente='" + cRFCliente + "'" + ;
                          " AND master.folio_factura='" + cFolioFactura + "'"
            ENDIF
         ELSE
         ENDIF
      ENDIF
   ELSE
      IF cRFCliente!=NIL .and. !Empty(cRFCliente)
         cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_budget AS master " + ;
                     "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente" + ;
                     " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
                     " AND master.fecha_factura>='" + DToS(dFechaInicial) + "'" + ;
                     " AND master.fecha_factura<='" + DToS(dFechaFinal) + "'" + ;
                     " AND master.rfc_cliente='" + cRFCliente + "'" + ;
                     " ORDER BY master.folio_factura"
         IF cFolioFactura!=NIL .and. !Empty(cFolioFactura)
            cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_budget AS master " + ;
                        "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente" + ;
                        " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
                        " AND master.fecha_factura>='" + DToS(dFechaInicial) + "'" + ;
                        " AND master.fecha_factura<='" + DToS(dFechaFinal) + "'" + ;
                        " AND master.rfc_cliente='" + cRFCliente + "'" + ;
                        " AND master.folio_factura='" + cFolioFactura + "'"
         ENDIF
      ELSE
      ENDIF
   ENDIF
   IF !Empty(AllTrim(cSQLQuery))
      WITH OBJECT ::oSQLFacturas
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= cSQLQuery
         :Close()
         :lOpen := .T.
         IF !:lOpen
            MsgStop( "ERROR: No es posible abrir el archivo de Facturas", "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      END
      ::oSQLFacturas:Refresh()
      ::oBrwFacturas:Refresh()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormFacturasBudget

   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   IF nIndex == 1
      ::oFolderPage2:lEnabled:= .F.
      ::oFolderPage3:lEnabled:= .F.
      IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
         ::oSQLFacturas:Cancel()
      ENDIF
      IF !::oToolBar:lEnabled
         ::oToolBar:lEnabled := .T.
      ENDIF
   ENDIF
   IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Cancel()
   ENDIF
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditRecord() CLASS TFormFacturasBudget
RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormFacturasBudget
   ::Close()
RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormFacturasBudget

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormFacturasBudget

   IF ::oSQLFacturas:estatus == "C"
      IF MsgYesNo( "DESEA VOLVER ACTIVAR LA FACTURA?", "CANCELACION" )
         ::oSQLFacturas:Edit()
         ::oSQLFacturas:estatus := "A"
         ::oSQLFacturas:Update()
         ::oBrwFacturas:RefreshCurrent()
      ENDIF
   ELSE
      IF MsgYesNo( "DESEA CANCELAR LA FACTURA?", "CANCELACION" )
         ::oSQLFacturas:Edit()
         ::oSQLFacturas:estatus := "C"
         ::oSQLFacturas:Update()
         ::oBrwFacturas:RefreshCurrent()
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImprimirFactura( oSender ) CLASS TFormFacturasBudget
   IF ::oBrwFacturas:nRowSel > 0
      ::ImprimirFormato( .T. )
   ENDIF
RETURN NIL

#include "fastreph.ch"

//------------------------------------------------------------------------------
METHOD ImprimirFormato( oSender ) CLASS TFormFacturasBudget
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

  cMes_Anio:= Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )

  cDirXML:= SetGetDirXML( cMes_Anio )
  cDirPDF:= SetGetDirPDF( cMes_Anio )

  cFilePDF:= cDirPDF + "\" + AllTrim(::oSQLEmpresas:nif) + AllTrim(::oSQLFacturas:folio_factura) + ".PDF"
  cFileQR := cDirXML + "\" + AllTrim(::oSQLEmpresas:nif) + AllTrim(::oSQLFacturas:folio_factura) + ".BMP"

  IF ::oSQLFacturas:uuid!=NIL
     IF !Empty(::oSQLFacturas:uuid)
        cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
                    "?id=" + AllTrim(::oSQLFacturas:uuid) + ;
                    "&re=" + AllTrim(oSQLEmpresas:nif)         + ;
                    "&rr=" + ALLTRIM(::oSQLFacturas:rfc_cliente)  + ;
                    "&tt=" + AllTrim( Str(::oSQLFacturas:total) ) + ;
                    "&fe=" + Right(AllTrim(::oSQLFacturas:sello_timbre),8)
        SaveCode(cCadenaQR,cFileQR)
     ENDIF
  ENDIF

  cLugarExpedicion:= AllTrim(oSQLEmpresas:COLONIA)+", "+;
                     AllTrim(oSQLEmpresas:MUNICIPIO)+" " + AllTrim(oSQLEmpresas:ESTADO)
  cNoCertificado:= ""
  IF ::oSQLFacturas:xml_pac!=NIL
     cXML:= ::oSQLFacturas:xml_pac
     nPos1:= At( "NoCertificado=", cXML )
     nPos1:= nPos1+15
     nPos2:= At( "Sello=",cXML )
     nPos2:= nPos2 - 2
     cNoCertificado:= SubStr(cXML,nPos1,nPos2-nPos1 )
  ENDIF
  cFechaTimbrado:= ""
  IF ::oSQLFacturas:cadena_timbre!=NIL
     cXML:= ::oSQLFacturas:cadena_timbre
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
  IF ::oSQLFacturas:ID_CLIENTE!=NIL
     IF !Empty( AllTrim( ::oSQLFacturas:ID_CLIENTE ) )
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE " + ;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "' AND "+;
                     "id_cliente='" + AllTrim( ::oSQLFacturas:ID_CLIENTE ) + "'"
     ELSE
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
     ENDIF
  ELSE
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                 "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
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
  IF ::oSQLFacturas:regimen_receptor!=NIL
     cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                 "id_regimen='" + ::oSQLFacturas:regimen_receptor + "'"
     cRegimenReceptor:= AppData:oMySQLMain:QueryValue( cSQLQuery )
     cRegimenReceptor:= ::oSQLFacturas:regimen_receptor+" "+cRegimenReceptor
     IF cRegimenReceptor=NIL
        cRegimenReceptor:= ""
     ENDIF
  ENDIF

  IF ::oSQLFacturas:uso_cfdi!= NIL .AND. !Empty(::oSQLFacturas:uso_cfdi)
     cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
                 "id_usocfdi='" + ::oSQLFacturas:uso_cfdi + "'"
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
  IF ::oSQLFacturas:forma_pago!= NIL .AND. !Empty(::oSQLFacturas:forma_pago)
     cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago WHERE "+;
                 "id_formaspago='" + ::oSQLFacturas:forma_pago + "'"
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
  cTotalLetras:= Num2Letras( ::oSQLFacturas:total)
  cFormaPago:= ""
  IF ::oSQLFacturas:metodo_pago!=NIL
     IF Left(::oSQLFacturas:metodo_pago,3)=="PUE"
        cFormaPago:="PUE Pago en una sola exhibición"
     ELSEIF Left(::oSQLFacturas:metodo_pago,3)=="PIP"
        cFormaPago:="PIP Pago inicial y parcialidades"
     ELSEIF Left(::oSQLFacturas:metodo_pago,3)=="PPD"
        cFormaPago:="PPD Pago en parcialidades o diferido"
     ENDIF
  ENDIF
  DO CASE
     CASE ::oSQLFacturas:tipo_comprobante == "I"; cTipoComprobante := "I- Ingreso"
     CASE ::oSQLFacturas:tipo_comprobante == "E"; cTipoComprobante := "E- Egreso"
     CASE ::oSQLFacturas:tipo_comprobante == "T"; cTipoComprobante := "T- Traslado"
     CASE ::oSQLFacturas:tipo_comprobante == "N"; cTipoComprobante := "N- Nómina"
     CASE ::oSQLFacturas:tipo_comprobante == "P"; cTipoComprobante := "P- Pago"
  ENDCASE

  cFechaEmision:= DToS(::oSQLFacturas:fecha_factura)+"  "+::oSQLFacturas:hora_factura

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
  SetXailerDS( oFR, "facturas", ::oSQLFacturas )
  //SetXailerDS( oFR, "detalle", ::oSQLDetalleMain )

  oFR:SetTitle( "CFDI Carta" )
                                                     //
  IF ::oSQLFacturas:isr_retenido > 0
     oFR:LoadFromFile( Application:cDirectory+"Reportes\cfdi-rentas-isr.fr3" )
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
  oFR:SetProperty("PDFExport", "Subject", "Factura: "+::oSQLFacturas:folio_factura )
  oFR:SetProperty("PDFExport", "Author", "Gabriel Ornelas")
  oFR:SetProperty("PDFExport", "Creator", "Oregano-Soft, CFDI 4.0")
  oFR:SetProperty("PDFExport", "DefaultPath", cDirPDF )
  oFR:SetProperty("PDFExport", "OverWritePrompt", .F.)
  oFR:SetProperty("PDFExport", "FileName", cFilePDF )
  oFR:PrepareReport()

  oFR:PreviewOptions:SetButtons(FR_PB_PRINT + FR_PB_EXPORT + FR_PB_ZOOM + FR_PB_FIND + FR_PB_OUTLINE + FR_PB_PAGESETUP + FR_PB_TOOLS + FR_PB_EDIT +FR_PB_NAVIGATOR + 2048)
  oFR:PreviewOptions:SetZoomMode(1.70)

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
   RETURN NIL

//------------------------------------------------------------------------------
METHOD Timbrar_XML( oSender ) CLASS TFormFacturasBudget
   LOCAL lTimbrado,oSQLRecno,cSQLQuery,lVs40,cField_XML,lExistePath,nPos
   LOCAL cFileTMP,Handle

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
     ENDIF
   ENDIF
   IF !lExistePath
      IF !MsgNoYes( "TIENE CONFIGURADO EL ENTORNO PARA GRABAR LOS XMLs EN UN EQUIPO REMOTO o DE RED.."+CRLF+;
                    "VERIFIQUE QUE TIENE ACCESO A ESE EQUIPO.. EN LA SIGUIENTE VENTANA.. PUEDE VERIFICARLO"+CRLF+;
                    "SI DESEA CONTINUAR LOS XMLs SE GRABARAN EN LA CARPETA \EMPRESAS\RFC emisor (su rfc)\SAT\XML\"+CRLF+;
                    "Continuar.....", "OreganoSoftware CFDI 4.0")
         ShellExecute(, "explorer", cField_XML,,, SW_SHOWNORMAL)
         RETURN .F.
      ENDIF
   ENDIF
   lTimbrado := .F.
   IF ::oBrwFacturas:nRowSel > 0
      IF ::oSQLFacturas:RecCount() > 0
         IF ::oSQLFacturas:UUID == NIL .OR. Empty( ::oSQLFacturas:UUID )
            IF !MsgBoxOG( "Timbrar Factura Electónica Versión 4.0", ;
                      "RFC...: "+::oSQLFacturas:rfc_cliente+CRLF+;
                      "NOMBRE: "+::oSQLFacturas:nom_cliente,,"YESNO" )
                  RETURN .F.
             ENDIF
             ::oTimerCount:Stop()
             // lTimbrado := Crear_CFDI( ::oSQLFacturas:FOLIO_FACTURA, ::cType_Customer )
             // Sin el error de un intento anterior (se usa abajo para la constancia).
             AppData:cErrorTimbrar:= NIL
             Wait_On("Iniciando timbrado.. Por Favor Espere..","CFDI Oregano")
             IF ::oSQLFacturas:tipo_cfdi=="Pagos"
                lTimbrado:= VXML_Pagos_Budget(Self) // ::CrearCfdi_Budget(oSQLRecno)
             ELSE
                lTimbrado:= VXML_Budget(Self) // ::CrearCfdi_Budget(oSQLRecno)
             ENDIF
             Wait_Off()
             IF lTimbrado
                Wait_On( "Generando PDF...")
                cSQLQuery:= "UPDATE cat_clientes SET constancia_fiscal='Aprobado' WHERE "+;
                            "id_cliente='"+::oSQLFacturas:id_cliente+"'"
                AppData:oMySQLMain:Execute(cSQLQuery)
                ::oSQLFacturas:RefreshCurrent()
                ::Generar_PDF(77,.T.)
                Wait_Off()
             ELSE
                // Solo si el SAT rechazo los datos fiscales del receptor, y con el cliente
                // de la factura (antes usaba ::oSQLClientes, que puede ser otro cliente).
                IF ErrorDeConstancia( AppData:cErrorTimbrar )
                   AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
                      "UPDATE cat_clientes SET constancia_fiscal='Rechazado' WHERE id_cliente=?", ;
                      ::oSQLFacturas:id_cliente ) )
                ENDIF
             ENDIF
             ::oTimerCount:Enable()
         ELSE
            wapi_messagebox( , "FACTURA TIMBRADA", "FACTURA CFDI" )
         ENDIF
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormFacturasBudget
   LOCAL cMES_ANIO, cDirXML, cDirPDF, cFileXML, cFilePDF, cFileQR1, cFileQR2, lGenerar
   LOCAL cPDFBrowser

   IF ::oSQLFacturas:RecCount() > 0
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturasBudget
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explorer", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturasBudget
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   ShellExecute(, "explore", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturasBudget
   LOCAL cMes_Anio, cDirXML, cFileXML, cDirPDF, cFilePDF, nCorreo, aCorreos, nCuantos
   LOCAL lEnviado, cCorreos, oClientes, cSQLQuery, cBodyEmail

   nCuantos := 0
   IF ::oBrwFacturas:nLen > 0
      cMes_Anio := Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
         StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )

      cDirXML := SetGetDirXML( cMes_Anio )
      cDirPDF := SetGetDirPDF( cMes_Anio )

      cFileXML := cDirXML + "\" + ;
         AllTrim( ::oSQLEmpresas:NIF ) + ;
         AllTrim( ::oSQLFacturas:SERIE ) + ;
         AllTrim( ::oSQLFacturas:FOLIO_FACTURA ) + ".XML"

      IF !File( cFileXML )
         MsgStop( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + cFileXML )
      ENDIF
      cFilePDF := cDirPDF + "\" + ;
         AllTrim( ::oSQLEmpresas:NIF ) + ;
         AllTrim( ::oSQLFacturas:SERIE ) + ;
         AllTrim( ::oSQLFacturas:FOLIO_FACTURA ) + ".PDF"

      IF !File( cFilePDF )
         MsgStop( "EL Archivo PDF no existe..!!" + CRLF + cFilePDF )
      ENDIF

      nCuantos := 0
      IF ::oSQLFacturas:EMAIL != NIL
         IF !Empty( ::oSQLFacturas:EMAIL )
            aCorreos := hb_ATokens( ::oSQLFacturas:EMAIL, "," )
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
      :oED_Asunto:value := "ENVIO CFDI Folio interno de la empresa: <" + AllTrim( ::oSQLFacturas:FOLIO_FACTURA ) + ">"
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
      :oMEMO_Body:Value := StrTran( cBodyEmail, "#FOLIO_FACTURA#", ::oSQLFacturas:FOLIO_FACTURA )
      :oED_Destinatario:SetFocus()
      :ShowModal()
      lEnviado := :lSending

      IF lEnviado
         nCuantos := Len( :oLsB_Destinatarios:aItems )
         IF nCuantos > 0
            cCorreos := ""
            IF nCuantos > 1
               FOR nCorreo := 1 TO nCuantos
                  cCorreos += :oLsB_Destinatarios:aItems[ nCorreo ] + ","
               NEXT nCorreo
            ELSE
               cCorreos += :oLsB_Destinatarios:aItems[ nCuantos ]
            ENDIF
         ENDIF
         ::oSQLFacturas:Edit()
         ::oSQLFacturas:send_email := "S"
         ::oSQLFacturas:email := cCorreos
         ::oSQLFacturas:Update()

         cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
            "nif='" + ::oSQLFacturas:RFC_CLIENTE + "' AND " + ;
            "id_cliente='" + AllTrim( ::oSQLFacturas:ID_CLIENTE ) + "'"

         oClientes := AppData:oMySQLMain:Query( cSQLQuery )
         IF oClientes:RecCount() > 0
            oClientes:Edit()
            oClientes:email := cCorreos
            oClientes:UpDate()
         ENDIF
      ENDIF
      :Close()
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormFacturasBudget

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_CFDI( oSender ) CLASS TFormFacturasBudget
  LOCAL cAcuse

  // Cancelacion ante el SAT con el mismo procedimiento que BrwFacturasSIA
  // (OreganoCancelar.prg). Solo se marca cancelada si el SAT lo confirma.
  IF ValType( ::oSQLFacturas:uuid ) != "C" .OR. At( "-", ::oSQLFacturas:uuid ) == 0
     RETURN NIL
  ENDIF

  cAcuse := CancelarCFDI_SAT( Self, ;
                              AllTrim( ::oSQLFacturas:uuid ), ;
                              AllTrim( ::oSQLFacturas:folio_factura ), ;
                              AllTrim( ::oSQLFacturas:rfc_cliente ), ;
                              ::oSQLFacturas:total, ;
                              ::oSQLFacturas:nom_cliente )

  IF !Empty( cAcuse )
     ::oSQLFacturas:Edit()
     ::oSQLFacturas:acuse_sat:= cAcuse
     ::oSQLFacturas:estatus:= "X"
     ::oSQLFacturas:Update()
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasBudget
   IF nKey == VK_F2
      IF oSender:nIndex == 2
         MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF
RETURN NIL

//------------------------------------------------------------------------------
METHOD TimerCountTimer( oSender ) CLASS TFormFacturasBudget
   LOCAL cSQLQuery, nRecs, dFechaUno, dFechaDos, cFechaUno, cFechaDos,aPagos,cFechaFactura

   dFechaUno:= BoM( Date() )
   dFechaDos:= EoM( Date() )
   cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
   cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )
   cSQLQuery:= "SELECT count(*) FROM facturas_budget WHERE " + ;
                "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                "fecha_factura>='" + cFechaUno + "' AND " + ;
                "fecha_factura<='" + cFechaDos + "'"
   nRecs := AppData:oMySQLMain:QueryValue( cSQLQuery )
   IF ValType( nRecs ) = "N"
      IF nRecs != ::oSQLFacturas:RecCount()
         ::oSQLFacturas:Refresh()
      ENDIF
   ENDIF
   IF ::oSQLFacturas:RecCount()>0
      ::oBrwDoctosRel:aArrayData:= {}
      IF ::oSQLFacturas:fecha_factura!=NIL
         IF ::oSQLFacturas:folio_factura!=NIL
            cFechaFactura:= ::oSQLFacturas:fecha_factura
            IF ValType( ::oSQLFacturas:fecha_factura ) == "D"
               cFechaFactura:= DToS(::oSQLFacturas:fecha_factura)
            ENDIF
            cSQLQuery:= "SELECT folio_factura,uuid,subtotal_pago,iva_pago,importe_pago,tipo_relacion_cfdi FROM det_complemento_pagos WHERE "+;
                        "id_empresa='" + ::oSQLFacturas:id_empresa + "' AND " + ;
                        "fecha_factura='" + cFechaFactura + "' AND "+;
                        "folio_factura='" + ::oSQLFacturas:folio_factura + "'"
            aPagos:= AppData:oMySQLMain:QueryArray( cSQLQuery )
            IF aPagos!=NIL
               IF Len( aPagos ) > 0
                  ::oBrwDoctosRel:aArrayData:= aPagos
               ENDIF
            ENDIF
         ENDIF
      ENDIF
      ::oBrwDoctosRel:Redraw()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD Generar_PDF( oSender ) CLASS TFormFacturasBudget
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXML,handle,cXMLBody,aCFDI,cString
   LOCAL hXML,lUUid,nError,nSQLRecno,cSQLQuery,lOPen

   ::oSQLFacturas:RefreshCurrent()

   nSQLRecno:= ::oSQLFacturas:RecNo()
   Wait_On("Generando archivo PDF.. espere por favor")
   cMes_Anio:= Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )
   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"

   cFileXML:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLFacturas:FOLIO_FACTURA ) + ".XML"
   lUUid:= .F.
   IF !hb_FileExists(cFileXML)
      IF ::oSQLFacturas:XML_PAC!=NIL
         IF !Empty(Alltrim(::oSQLFacturas:XML_PAC))
            handle := hb_FCreate(cFileXML, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
            IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
            ENDIF
            cXMLBody:= Alltrim(::oSQLFacturas:XML_PAC)
            FWrite( handle,cXMLBody,Len(cXMLBody) )
            FClose( handle )
         ENDIF
      ENDIF
   ELSE
      IF ::oSQLFacturas:UUID!=NIL
         IF Empty(AllTrim(::oSQLFacturas:UUID))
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
      // Las facturas de renta viven en facturas_budget. Antes se grababa en
      // facturas_historico y se pisaba la factura normal con el mismo folio.
      TEXT INTO cString
        UPDATE facturas_budget SET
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
                 "T", "S", MemoRead(cFileXML), ::oSQLFacturas:folio_factura,::oSQLFacturas:id_empresa )
      AppData:oMySQLMain:Execute(cString)
      cfdi_destruir( hXML )
   ENDIF
   WITH OBJECT TFacturaPDF():Create()
      :New( cFileXML, cDirPDF, ::oSQLFacturas:PROPINA_VENTA)
      cFilePDF := :cFilePDF
      cSQLQuery:= "SELECT * FROM facturas_budget WHERE "+;
                  "folio_factura='"+::oSQLFacturas:folio_factura+"' AND "+;
                  "fecha_factura='"+DToS(::oSQLFacturas:fecha_factura)+"' AND "+;
                  "id_empresa='"+::oSQLFacturas:id_empresa+"'"
      :oSQLFacturas:= AppData:oMySQLMain:Query(cSQLQuery)
      :oSQLFacturas:nCursorLocation:= adUseClient
      :oSQLFacturas:nCursorType:= adOpenDynamic
      :oSQLFacturas:nLockType:= adLockOptimistic
      :oSQLFacturas:Open()

      IF ::oSQLFacturas:NOTAS!=NIL
         IF !Empty(::oSQLFacturas:NOTAS)
            :cNotasObs:= ::oSQLFacturas:NOTAS
         ENDIF
      ENDIF

      :cFolioTicket:= ""

      IF ::oSQLFacturas:VIGENTE == "X"
         :lCancelada:= .T.
      ENDIF

      IF ::oSQLFacturas:tipo_comprobante="P"
         :cEsComplemento:= "SI"
      ELSE
         IF ::oSQLFacturas:isr_retenido!=NIL
            IF ValType( ::oSQLFacturas:isr_retenido ) == "N"
               IF ::oSQLFacturas:isr_retenido > 0
                  :cEsComplemento:="ISR-OG"
                  IF ::oSQLFacturas:folio_venta!=NIL
                     IF !Empty(::oSQLFacturas:folio_venta)
                        :cFolioTicket:= ::oSQLFacturas:folio_venta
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
      ::oSQLFacturas:RefreshCurrent()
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
   ::SetFocus()
   ::oSQLFacturas:GoTo(nSQLRecno)
   ::oBrwFacturas:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnOkBudgetClick( oSender ) CLASS TFormFacturasBudget
  LOCAL cSQLQuery,oEmpresa,aClientes,cClaveSAT
  LOCAL nFolioFactura,nLastFolio,nLen,aLastFolios,aFolios,cTipoComprobante

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
  IF !Empty( AllTrim(::oNE_ClaveCliente:Value) )
     cSQLQuery:= "SELECT * FROM cat_clientes " + ;
                 "WHERE nif='" + ::oED_RFC:Value + "' AND "   + ;
                 "id_cliente='"+ AllTrim(::oNE_ClaveCliente:Value) + "'"
  ELSE
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE nif='" + ::oED_RFC:Value + "'"
  ENDIF
   WITH OBJECT ::oSQLClientes
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= cSQLQuery
      :Close()
      :lOpen := .T.
   END WITH
   Wait_Off()
   IF ::oSQLClientes:RecCount()>0
      ::RellenarRFC()
   ENDIF

   DO CASE
      CASE ::oCbxTipoComprobante:nIndex==1;cTipoComprobante:= "I"
      CASE ::oCbxTipoComprobante:nIndex==2;cTipoComprobante:= "E"
      CASE ::oCbxTipoComprobante:nIndex==3;cTipoComprobante:= "T"
      CASE ::oCbxTipoComprobante:nIndex==4;cTipoComprobante:= "N"
      CASE ::oCbxTipoComprobante:nIndex==4;cTipoComprobante:= "P"
   END CASE

   cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
   oEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
   oEmpresa:Open()
   ::oSQLEmpresas:refresh()
   IF ::oSQLFacturas:lOnAppend()
      nFolioFactura:= ::oSQLEmpresas:fol_budget + 1
      nLastFolio:= 0
      cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_budget "+;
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
      cClaveSAT:= SubStr( ::oCbxClaveSAT:cText, 2, 8 )
      ::oSQLEmpresas:Edit()
      ::oSQLEmpresas:fol_budget:= nFolioFactura
      ::oSQLEmpresas:Update()
      ::oSQLFacturas:id_empresa:= AppData:cIDCompany
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         ::oSQLFacturas:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oSQLFacturas:folio_factura:= StrZero(nFolioFactura,8)
      ENDIF
      ::oSQLFacturas:fecha_factura:= DToS(::oED_FechaFactura:Value)
      ::oSQLFacturas:hora_factura:= Time()

      ::oSQLFacturas:tipo_cfdi:= "Budget"
      ::oSQLFacturas:estatus  := "P"
      ::oSQLFacturas:send_email:= "N"
      ::oSQLFacturas:vigente  := "S"
      ::oSQLFacturas:fecha_venta:= Date()
      ::oSQLFacturas:tipo_factura:= "RENTAS"
      ::oSQLFacturas:fecha_pago:= Date()
      ::oSQLFacturas:tipo_cfdi:= "I"
      ::oSQLFacturas:tipo_comprobante:= cTipoComprobante

      ::oSQLFacturas:forma_pago:= ::oED_FormaDePago:Value
      ::oSQLFacturas:metodo_pago:= ::oED_MetodoDePago:Value
      ::oSQLFacturas:concepto_arrendamiento:= ::oED_Concepto:Value
      ::oSQLFacturas:cuenta_predial:= ::oED_CuentaPredial:Value
      ::oSQLFacturas:unidad_sat:= ::oED_UnidadSat:Value
      ::oSQLFacturas:uso_cfdi:= ::oED_UsoCFDI:Value
      ::oSQLFacturas:regimen_receptor:= ::oED_Regimen:Value

      ::oSQLFacturas:id_cliente := ::oNE_ClaveCliente:Value
      ::oSQLFacturas:rfc_cliente:= ::oED_RFC:Value
      ::oSQLFacturas:retener_isr:= ::oTotal_ISR:Value
      ::oSQLFacturas:retener_iva:= ::oTotal_IVA:Value
      ::oSQLFacturas:sumatoria:= ::oSumatoria:Value
      ::oSQLFacturas:iva:= ::oED_ImporteIVA:Value
      ::oSQLFacturas:total:= ::oTotal:Value

      ::oSQLFacturas:isr_retenido:= ::oISR_Retenido:Value
      ::oSQLFacturas:iva_retenido:= ::oIVA_Retenido:Value
      /*
      IF ::oSQLFacturas:FieldExist("concepto_arrendamiento")
         ::oSQLFacturas:concepto_arrendamiento:= ::oED_Concepto:Value
      ELSE
         ::oSQLFacturas:notas:= ::oED_Concepto:Value
      ENDIF
      ::oSQLFacturas:cuenta_predial:= ::oED_CuentaPredial:Value
      ::oSQLFacturas:unidad_sat:= ::oED_UnidadSAT:Value
      */
      ::oSQLFacturas:clave_sat:= cClaveSAT
      IF ::oED_IVA:Value > 0
         ::oSQLFacturas:tipo_impuesto:= "002"
         ::oSQLFacturas:iva_poRciento:= ::oED_IVA:Value
      ENDIF
      IF ::oSQLClientes:RecCount()>0
         ::oSQLFacturas:nom_cliente := ::oSQLClientes:nombre_cliente
         ::oSQLFacturas:dom_cliente := ::oSQLClientes:domicilio
         ::oSQLFacturas:num_int_cliente := ""
         ::oSQLFacturas:num_ext_cliente := ""
         ::oSQLFacturas:col_cliente := ::oSQLClientes:colonia
         ::oSQLFacturas:codpos_cliente := ::oSQLClientes:cod_postal
         ::oSQLFacturas:loc_cliente := ::oSQLClientes:localidad
         ::oSQLFacturas:mun_cliente := ::oSQLClientes:municipio
         ::oSQLFacturas:edo_cliente := ::oSQLClientes:estado
      ENDIF
      ::oSQLFacturas:Update()
   ELSE
      ::oSQLFacturas:Cancel()
      cClaveSAT:= SubStr( ::oCbxClaveSAT:cText, 2, 8 )
      IF ::oTotal_ISR:Value!=NIL
         IF Empty(::oTotal_ISR:Value)
            ::oTotal_ISR:Value:= 0.00
         ENDIF
      ELSE
         ::oTotal_ISR:Value:= 0.00
      ENDIF
      IF ::oTotal_IVA:Value!=NIL
         IF Empty(::oTotal_IVA:Value)
            ::oTotal_IVA:Value:= 0.00
         ENDIF
      ELSE
         ::oTotal_IVA:Value:= 0.00
      ENDIF
      cSQLQuery:= "UPDATE facturas_budget SET "+;
                  "hora_factura='"+Time()+"', "+;
                  "forma_pago='"  + ::oED_FormaDePago:Value  +"', "+;
                  "metodo_pago='" + ::oED_MetodoDePago:Value +"', "+;
                  "uso_cfdi='"    + ::oED_UsoCFDI:Value      +"', "+;
                  "regimen_receptor='"+::oED_Regimen:Value   +"', "+;
                  "tipo_comprobante='"+cTipoComprobante      +"', "+;
                  "concepto_arrendamiento='"+::oED_Concepto:Value +"', "+;
                  "cuenta_predial='"+ ::oED_CuentaPredial:Value   +"', "+;
                  "unidad_sat='"    + ::oED_UnidadSat:Value       +"', "+;
                  "clave_sat= '"    + cClaveSAT                   +"', "+;
                  "concepto_arrendamiento='"+ ::oED_Concepto:Value+"', "+;
                  "rfc_cliente='" + ::oED_RFC:Value               +"', "+;
                  "id_cliente='"  + ::oNE_ClaveCliente:Value      +"', "+;
                  "isr_retenido='" + AllTrim(Str(::oISR_Retenido:Value,12,2))    + "', "+;
                  "iva_retenido='" + AllTrim(Str(::oIVA_Retenido:Value,12,2)) + "', "+;
                  "retener_isr='" + AllTrim(Str(::oTotal_ISR:Value,12,2))  + "', "+;
                  "retener_iva='" + AllTrim(Str(::oTotal_IVA:Value,12,2))     + "', "+;
                  "sumatoria='"   + AllTrim(Str(::oSumatoria:Value,12,2))     + "', "+;
                  "iva='"         + AllTrim(Str(::oED_ImporteIVA:Value,12,2)) + "', "+;
                  "total='"       + AllTrim(Str(::oTotal:Value,12,2))         + "'  "+;
                  "WHERE folio_factura='"+::oNE_FolioFactura:Value+"' AND "+;
                  "fecha_factura='"+DToS(::oED_FechaFactura:Value)+"'"

     AppData:oMySQLMain:Execute( cSQLQuery )
      /*
      ::oSQLFacturas:hora_factura:= Time()
      ::oSQLFacturas:forma_pago:= ::oED_FormaDePago:Value
      ::oSQLFacturas:metodo_pago:= ::oED_MetodoDePago:Value
      ::oSQLFacturas:uso_cfdi:= ::oED_UsoCFDI:Value
      ::oSQLFacturas:regimen_receptor:= ::oED_Regimen:Value

      ::oSQLFacturas:concepto_arrendamiento:= ::oED_Concepto:Value
      ::oSQLFacturas:cuenta_predial:= ::oED_CuentaPredial:Value
      ::oSQLFacturas:unidad_sat:= ::oED_UnidadSat:Value

      ::oSQLFacturas:id_cliente := ::oNE_ClaveCliente:Value
      ::oSQLFacturas:rfc_cliente:= ::oED_RFC:Value

      ::oSQLFacturas:retener_isr:= ::oTotal_ISR:Value
      ::oSQLFacturas:retener_iva:= ::oTotal_IVA:Value
      ::oSQLFacturas:sumatoria  := ::oSumatoria:Value
      ::oSQLFacturas:iva        := ::oED_ImporteIVA:Value
      ::oSQLFacturas:total      := ::oTotal:Value

      IF ::oSQLFacturas:FieldExist("concepto_arrendamiento")
         ::oSQLFacturas:concepto_arrendamiento:= ::oED_Concepto:Value
      ELSE
         ::oSQLFacturas:notas:= ::oED_Concepto:Value
      ENDIF
      ::oSQLFacturas:cuenta_predial:= ::oED_CuentaPredial:Value
      ::oSQLFacturas:unidad_sat:= ::oED_UnidadSAT:Value
      ::oSQLFacturas:clave_sat:= cClaveSAT
      ::oSQLFacturas:Update()
      */
   ENDIF
   Wait_Off()
   IF ::oFolderPage2:lEnabled
      ::oFolderPage2:lEnabled := .F.
      IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
         ::oSQLFacturas:Cancel()
      ENDIF
      ::oTabCtrl:nIndex := 1
   ENDIF
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   ::oSQLFacturas:Refresh()
   ::oBrwFacturas:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelBudgetClick( oSender ) CLASS TFormFacturasBudget
  IF ::oFolderPage2:lEnabled
     ::oFolderPage2:lEnabled:= .F.
     IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
        ::oSQLFacturas:Cancel()
     ENDIF
     ::oTabCtrl:nIndex:= 1
  ENDIF
  IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled:= .T.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CrearCfdi_Budget(oSQLFactura)  CLASS TFormFacturasBudget
  LOCAL cMes_Anio,cSerieFactura,cFechaFactura,cString,cNombre,cRFC,nSellado,cPAC,cConcepto
  LOCAL cFileQR,cFileXML,cFilePDF,cFileTMP,cDirTMP,cDirXML,cDirPDF,cXMLSellado,hXML
  LOCAL cCuentaDePago,cDescuento,cCondicionesPago,lSeTimbro,aCFDI,cErrorTimbrado,hNode
  LOCAL lValidarXML,oSQLDetalle,cSQLQuery,cSchema1,cSchema2,cSchema3,cSchema4,cFolioInterno
  LOCAL cSubTotal,nPosDecimal,nTotalRetenido,nMinimo,nImpuesto,nIvaRet,nISRret


  Wait_On( "Creando archivo XML..")
  WITH OBJECT oSQLDetalle:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END WITH
  cMes_Anio:= Upper( CMonth( oSQLFactura:fecha_factura) ) + "_" + ;
              StrZero( YEAR( oSQLFactura:fecha_factura), 4 )

  cDirXML:= SetGetDirXML( cMes_Anio )
  cDirPDF:= SetGetDirPDF( cMes_Anio )
  cDirTMP:= SetGetDirTMP( cMes_Anio )

  cSerieFactura:= IF( oSQLFactura:serie != NIL, AllTrim( oSQLFactura:serie ), "" )
  cFechaFactura:= SubStr( DToC(oSQLFactura:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(oSQLFactura:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_factura  ),1,2 )+ "T" + ;
                  oSQLFactura:hora_factura

  cFileQR:= cDirXML + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(oSQLFactura:folio_factura) + ".BMP"

  cFileXML:= cDirXML + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(oSQLFactura:folio_factura) + ".XML"

  cFileTMP:= cDirTMP + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(oSQLFactura:folio_factura) + "_TMP.XML"

  cXMLSellado:= cDirTMP + "\" + ;
                AllTrim(::oSQLEmpresas:nif) + ;
                cSerieFactura + ;
                AllTrim(oSQLFactura:folio_factura) + "_SEAL.XML"

  cCondicionesPago:= ""
  IF oSQLFactura:condiciones_pago != NIL
     IF !Empty(oSQLFactura:condiciones_pago)
        cCondicionesPago:= oSQLFactura:condiciones_pago
     ENDIF
  ENDIF

  ::hPtr:= cfdi_crear()

  cFechaFactura:= SubStr( DToC(oSQLFactura:fecha_factura  ),7,4 )+"-"+;
                  SUBSTR( DToC(oSQLFactura:fecha_factura  ),4,2 )+"-"+;
                  SubStr( DToC(oSQLFactura:fecha_factura  ),1,2 )+ "T" + ;
                  oSQLFactura:hora_factura


  cSchema1:= "http://www.sat.gob.mx/cfd/4"
  cSchema2:= "http://www.w3.org/2001/XMLSchema-instance"
  cSchema4:= "http://www.sat.gob.mx/cfd/4 "+;
             "http://www.sat.gob.mx/sitio_internet/cfd/4/cfdv40.xsd"

  cString:= "xmlns:cfdi=" + cSchema1 + " | "+;
            "xmlns:xsi=" + cSchema2 + " | "+;
            "xsi:schemaLocation=" + cSchema4 + " | " + ;
            "Version=4.0 | "+ ;
            "Folio=" + AllTrim(oSQLFactura:folio_factura)+" | "+;
            "Fecha=" + cFechaFactura+" | "+;
            "SubTotal=" + AllTrim(Str(oSQLFactura:sumatoria,15,2)) + " | "+;
            "Moneda=MXN | " + ;
            "Total=" + AllTrim(Str(oSQLFactura:total,15,2) ) + " | "+;
            "TipoDeComprobante="+ AllTrim(oSQLFactura:tipo_comprobante)+" | "+;
            "FormaPago=" + AllTrim(oSQLFactura:forma_pago)  +" | "+;
            "MetodoPago=" + AllTrim(oSQLFactura:metodo_pago) +" | "+;
            "CondicionesDePago="+ AllTrim(oSQLFactura:condiciones_pago)+" | "+;
            "LugarExpedicion="  + ::oSQLEmpresas:loc_expedicion +" | "+;
            "Exportacion=01"

  hNode:= xml_node_create(::hPtr, "cfdi:Comprobante", cString, "")

  cNombre:= StrTran( AllTrim(::oSQLEmpresas:nombre),'&',"&amp;")
  cNombre:= StrTran(cNombre, 'Ñ',"&Ntilde;" )

  IF ::oSQLEmpresas:FieldExist("RFC")
     cRFC:= StrTran(AllTrim(::oSQLEmpresas:RFC),'&',"&amp;")
     cString:= "Rfc="+ cRFC + " | "+;
               "Nombre="+cNombre+ " | "+;
               "RegimenFiscal="+AllTrim(::oSQLEmpresas:regimen_fiscal)
  ELSE
     cRFC:= StrTran(AllTrim(::oSQLEmpresas:NIF),'&',"&amp;")
     cString:= "Rfc="+cRFC+ " | "+;
               "Nombre="+cNombre+ " | "+;
               "RegimenFiscal="+AllTrim(::oSQLEmpresas:regimen_fiscal)
  ENDIF

  xml_node_create(::hPtr, "cfdi:Comprobante/cfdi:Emisor", cString, "")

  cRFC:= StrTran(AllTrim(oSQLFactura:rfc_cliente),'&',"&amp;")
  cNombre:= StrTran(AllTrim(oSQLFactura:nom_cliente),'&',"&amp;")

  IF oSQLFactura:regimen_receptor!=NIL
     cString:= "Rfc="+cRFC+ " | "+;
               "Nombre="+cNombre+ " | "+;
               "UsoCFDI="+AllTrim(oSQLFactura:uso_cfdi)   + " | "+;
               "DomicilioFiscalReceptor="+oSQLFactura:codpos_cliente + " | "+;
               "RegimenFiscalReceptor="+oSQLFactura:regimen_receptor
  ELSE
     cString:= "Rfc="+cRFC+ " | "+;
               "Nombre="+cNombre+ " | "+;
               "UsoCFDI="+AllTrim(oSQLFactura:uso_cfdi)   + " | "+;
               "DomicilioFiscalReceptor="+oSQLFactura:codpos_cliente + " | "+;
               "RegimenFiscalReceptor="
  ENDIF
  xml_node_create(::hPtr, "cfdi:Comprobante/cfdi:Receptor", cString, "")
  IF oSQLFactura:FieldExist("concepto_arrendamiento")
     cConcepto:= oSQLFactura:concepto_arrendamiento
  ELSE
     cConcepto:= oSQLFactura:notas
  ENDIF
  IF ::oCbxClaveSAT:value=="85121600"
     cString:= "ClaveProdServ=" + AllTrim(oSQLFactura:clave_sat)+"|"+ ;
               "NoIdentificacion=RH-01|"+ ;
               "Cantidad=1|"+ ;
               "ClaveUnidad=" + AllTrim(oSQLFactura:unidad_sat)+"|"+;
               "Unidad=No Aplica|"+;
               "Descripcion=" + AllTrim(oSQLFactura:concepto_arrendamiento )+"|"+;
               "ValorUnitario=" + AllTrim(Str(oSQLFactura:sumatoria,15,2))+"|"+;
               "Importe=" + AllTrim(Str(oSQLFactura:sumatoria,15,2))+"|"+;
               "ObjetoImp=02"
  ELSE
     cString:= "ClaveProdServ=" + AllTrim(oSQLFactura:clave_sat)+"|"+ ;
               "NoIdentificacion=RENTA-01|"+ ;
               "Cantidad=1|"+ ;
               "ClaveUnidad=" + AllTrim(oSQLFactura:unidad_sat)+"|"+;
               "Unidad=No Aplica|"+;
               "Descripcion=" + AllTrim(oSQLFactura:concepto_arrendamiento )+"|"+;
               "ValorUnitario=" + AllTrim(Str(oSQLFactura:sumatoria,15,2))+"|"+;
               "Importe=" + AllTrim(Str(oSQLFactura:sumatoria,15,2))+"|"+;
               "ObjetoImp=02"
  ENDIF
  hNode:= xml_node_create(::hPtr, "cfdi:Comprobante/cfdi:Conceptos/cfdi:Concepto", cString, "")

  IF oSQLFactura:iva>0
     cSubTotal:= AllTrim(Str(oSQLFactura:iva),15,2)
     nPosDecimal:= At( ".",cSubTotal)
     cSubTotal:= SubStr(cSubTotal,1,nPosDecimal)+SubStr(cSubTotal,nPosDecimal+1,2)

     cString:= "Base="+ AllTrim(Str(oSQLFactura:sumatoria,15,2)) + " | "+;
               "Impuesto=002 | "+;
               "TipoFactor=Tasa | "+;
               "TasaOCuota=0.160000 | "+;
               "Importe=" +cSubTotal
     xml_node_create(hNode, "cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado", cString, "")
  ENDIF
  nTotalRetenido:= 0
  IF oSQLFactura:retener_isr>0
     nMinimo:= oSQLFactura:sumatoria-0.005
     nImpuesto:= oSQLFactura:isr_retenido/100
     nISRret:= nMinimo * nImpuesto
     nTotalRetenido:= nISRret
     cString:= "Base="+ AllTrim(Str(oSQLFactura:sumatoria,15,2)) + " | "+;
               "Impuesto=001 | "+;
               "TipoFactor=Tasa | "+;
               "TasaOCuota="+AllTrim(Transform(nImpuesto,"9.9999")) +"|"+;
               "Importe="   +AllTrim(Str(nISRret,15,2))
     xml_node_create(hNode, "cfdi:Impuestos/cfdi:Retenciones/cfdi:Retencion", cString, "")
  ENDIF

  IF oSQLFactura:retener_iva>0
     nMinimo:= oSQLFactura:sumatoria-0.005
     nImpuesto:= oSQLFactura:iva_retenido/100
     nIvaRet:= nMinimo * nImpuesto
     nTotalRetenido+= nIvaRet
     cString:= "Base="+ AllTrim(Str(oSQLFactura:sumatoria,15,2)) + " | "+;
               "Impuesto=002 | "+;
               "TipoFactor=Tasa | "+;
               "TasaOCuota="+AllTrim(Transform(nImpuesto,"9.9999")) +"|"+;
               "Importe="   +AllTrim(Str(nIvaRet,15,2))
     xml_node_create(hNode, "cfdi:Impuestos/cfdi:Retenciones/cfdi:Retencion", cString, "")
  ENDIF

  IF oSQLFactura:cuenta_predial!=NIL
     IF !Empty(AllTrim(oSQLFactura:cuenta_predial))
        cString:= "Numero="+ AllTrim(oSQLFactura:cuenta_predial)
        xml_node_create(hNode, "cfdi:CuentaPredial", cString, "")
     ENDIF
  ENDIF

  IF nTotalRetenido > 0
     cString:= "TotalImpuestosRetenidos="+AllTrim(Str(nTotalRetenido,15,2)) + "|"+;
               "TotalImpuestosTrasladados="+AllTrim(Str(oSQLFactura:iva,15,2))
     hNode:= xml_node_create(::hPtr, "cfdi:Comprobante/cfdi:Impuestos",cString,"")
  ELSE
     cString:= "TotalImpuestosTrasladados="+AllTrim(Str(oSQLFactura:iva,15,2))
     hNode:= xml_node_create(::hPtr, "cfdi:Comprobante/cfdi:Impuestos",cString,"")
  ENDIF

  IF oSQLFactura:retener_isr > 0
     cString:= "Impuesto=001 | "+;
               "Importe=" +AllTrim(Str(nISRret,15,2))
     xml_node_create(hNode, "cfdi:Retenciones/cfdi:Retencion", cString, "")
  ENDIF

  IF oSQLFactura:retener_iva > 0
     cString:= "Impuesto=002 | "+;
               "Importe=" +AllTrim(Str(nIvaRet,15,2))
     xml_node_create(hNode, "cfdi:Retenciones/cfdi:Retencion", cString, "")
  ENDIF

  IF oSQLFactura:iva > 0
     cSubTotal:= AllTrim(Str(oSQLFactura:iva),15,2)
     nPosDecimal:= At( ".",cSubTotal)
     cSubTotal:= SubStr(cSubTotal,1,nPosDecimal)+SubStr(cSubTotal,nPosDecimal+1,2)

     cString:= "Base="+ AllTrim(Str(oSQLFactura:sumatoria,15,2)) + " | "+;
               "Impuesto=002 | "+;
               "TipoFactor=Tasa | "+;
               "TasaOCuota=0.160000 | "+;
               "Importe=" +cSubTotal
     xml_node_create(hNode, "cfdi:Traslados/cfdi:Traslado", cString, "")
  ENDIF

  cfdi_xml_guardar(::hPtr, cFileTMP, 0 )

  nSellado:= cfdi_sellar_pkcs8(::hPtr, AllTrim( ::oSQLEmpresas:file_key), ;
                                       AllTrim( ::oSQLEmpresas:password_cer), ;
                                       AllTrim( ::oSQLEmpresas:file_cer), ;
                                       cXMLSellado, 0)
  Wait_Off()
  IF nSellado > 0
     Wait_On( "Timbrando CFDI 4.0 con el proveedor...")
     lSeTimbro:= cfdi_timbrar( ::hPtr,cXMLSellado,cFileXML,,"RFC="+AllTrim(::oSQLEmpresas:nif) )
     Wait_Off()
     IF lSeTimbro
        hXML:= cfdi_xml_cargar( 0, cFileXML )
        aCFDI:= { "", "", "", "", "", "", "", "", "", "" }
        aCFDI[ 1]:= cfdi_cadena_original( ::hPtr )
        aCFDI[ 2]:= cfdi_cadena_original_sat( ::hPtr )
        aCFDI[ 3]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloCFD" )
        aCFDI[ 4]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloSAT" )
        aCFDI[ 5]:= "" // cfdi_numero_certificado(h)
        aCFDI[ 6]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","NoCertificadoSAT" )
        aCFDI[ 7]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","FechaTimbrado" )
        aCFDI[ 8]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante", "Fecha" )
        aCFDI[ 9]:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","UUID" )
        cFolioInterno:= cfdi_xml_atributo( hXML, "cfdi:Comprobante", "Folio" )

        MsgBoxOG( "Timbre Fiscal",;
                  "Folio: " + cFolioInterno+CRLF+;
                  "UUID Fiscal: "+aCFDI[ 9 ]+CRLF+;
                  "FECHA-HORA: " + aCFDI[ 7 ], "Sellado y Timbrado exitoso!")

        cString:= "UPDATE facturas_budget SET " + ;
                  "fecha_timbrado= X'" + StringToHex( aCFDI[ 7 ] ) + "'," + ;
                  "cadena_original='"  + aCFDI[ 1 ] + "'," +;
                  "cadena_timbre='"    + aCFDI[ 2 ] + "'," +;
                  "sello_cfdi='"       + aCFDI[ 3 ] + "'," +;
                  "sello_timbre='"     + aCFDI[ 4 ] + "'," +;
                  "certificado_sat='"  + aCFDI[ 6 ] + "'," +;
                  "certificado_cfdi='" + aCFDI[ 5 ] + "'," +;
                  "uuid='"+ aCFDI[ 9 ] + "'," + ;
                  "estatus='T',"+;
                  "vigente='S'," + ;
                  "xml_pac='"+ MemoRead(cFileXML) + "' WHERE " + ;
                  "folio_factura='" + oSQLFactura:folio_factura + "' AND "+ ;
                  "id_empresa='" + AppData:cIDCompany + "'"

        AppData:oMySQLMain:Execute(cString)

        cfdi_destruir( ::hPtr )
        cfdi_destruir( hXML )
        RETURN .T.
     ELSE
         Wait_Off()
         cErrorTimbrado:= cfdi_error( ::hPtr )
         IF Empty(cErrorTimbrado)
            cErrorTimbrado:= CRLF+"Error indefinido de la DLL :( "
         ENDIF
         MsgMemo(cErrorTimbrado, "ERROR! de Timbrado <Timbrar_CFDI>", .F.)
     ENDIF
  ELSE
     cErrorTimbrado:= cfdi_error( ::hPtr )
     MsgStop( "ERROR AL SELLAR!"+CRLF+cErrorTimbrado, "No se pudo Sellar")
  ENDIF

  RETURN .F.

//------------------------------------------------------------------------------
METHOD CbxClaveSATExit( oSender, oNextCtl ) CLASS TFormFacturasBudget
   IF oSender:value=="85121600"
      ::oED_CuentaPredial:lEnabled:= .F.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormFacturasBudget
  LOCAL cSQLQuery,lEditarCliente,cFolioFactura,dFechaFactura,cID_Cliente,cRFC_Cliente

  ::oTimerCount:Stop()
  ::oSQLFacturas:RefreshCurrent()
  //
  IF ::oSQLFacturas:id_cliente!=NIL
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
               "nif='"  + ::oSQLFacturas:rfc_cliente + "' AND "+;
               "id_cliente='" + AllTrim(::oSQLFacturas:id_cliente) + "'"
  ELSE
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
               "nif='"  + ::oSQLFacturas:rfc_cliente + "'"
  ENDIF
  WITH OBJECT ::oSQLClientes
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= cSQLQuery
      :Close()
      :lOpen := .T.
  END WITH
  lEditarCliente:= .F.
  cFolioFactura:= ::oSQLFacturas:folio_factura
  dFechaFactura:= ::oSQLFacturas:fecha_factura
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
         cSQLQuery:= "UPDATE facturas_budget SET "+;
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
                     "id_empresa='"          + AppData:cIDCompany  +"' AND "+;
                     "estatus='P'"
         AppData:oMySQLMain:Execute(cSQLQuery)
         ::oSQLFacturas:Refresh()
         ::oSQLClientes:Close()
      ENDIF
  ENDIF
  ::oTimerCount:Enable()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyFolioFactura() CLASS TFormFacturasBudget

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLFacturas:folio_factura )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormFacturasBudget

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLFacturas:uuid )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormFacturasBudget

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLFacturas:rfc_cliente )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CambiarFechaHora() CLASS TFormFacturasBudget
  LOCAL cSQLQuery,lEditarCliente,dFecha,cHora,nRecno

  IF ::oSQLFacturas:UUID!=NIL
     IF !Empty(AllTrim(::oSQLFacturas:UUID))
        MsgStop( "La Factura esta <TIMBRADA>..", "SoftAdmin" )
        RETURN NIL
     ENDIF
  ENDIF
  lEditarCliente:= .F.
  WITH OBJECT TFormRangoFechas():New(Self)
       :oED_FechaFactura:Value:= ::oSQLFacturas:fecha_factura
       :oNE_TimeFactura:cTime:= ::oSQLFacturas:hora_factura
       :ShowModal()
       IF :nModalResult == mrOK
          lEditarCliente:= .T.
          dFecha:= :oED_FechaFactura:Value
          cHora:= :oNE_TimeFactura:cTime
       ENDIF
  END WITH
  IF lEditarCliente
     cSQLQuery:= "UPDATE facturas_budget SET "+;
                 "fecha_factura='"+DToS(dFecha)+"',"+;
                 "hora_factura='"+cHora+"' WHERE "+ ;
                 "id_empresa='"+::oBrwFacturas:oDataSet:id_empresa       +"' AND "+;
                 "folio_factura='"+::oBrwFacturas:oDataSet:folio_factura +"' AND "+;
                 "fecha_factura='"+DToS(::oBrwFacturas:oDataSet:fecha_factura)+"'"
     AppData:oMySQLMain:Execute(cSQLQuery)
     ::oSQLFacturas:RefreshCurrent()
     ::oBtnEjecutar:Click()
     // ::oBrwFacturas:oDataSet:RefreshCurrent()
  ENDIF
  RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnCalcularReciboClick( oSender ) CLASS TFormFacturasBudget
   LOCAL cIVA_retenido,cISR_retenido, cImporte, cEntero, cDecimal
   LOCAL nISR_retenido,nIVA_retenido

   IF ::oIVA_Retenido:Value > 0
      cImporte:= AllTrim(Str( ::oIVA_Retenido:Value / 100 ))
      cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
      cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,4 )
   ENDIF

   IF ::oIVA_Retenido:Value > 0
      nIVA_retenido:= ::oIVA_Retenido:Value / 100
   ELSE
      nIVA_retenido:= 0
   ENDIF

   cImporte:= AllTrim(Str( ::oISR_Retenido:Value / 100 ))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,4 )

   IF ::oISR_Retenido:Value > 0
      nISR_retenido:= ::oISR_Retenido:Value / 100
   ELSE
      nISR_retenido:= 0
   ENDIF

   ::oSumatoria:Value:= ::oTotalRenta:Value
   ::oED_ImporteIVA:Value:= ::oTotalRenta:Value * ( ::oED_IVA:Value / 100 )
   ::oSubTotal:Value := ::oSumatoria:Value + ::oED_ImporteIVA:Value
   ::oTotal_ISR:Value:= ::oTotalRenta:Value * nISR_retenido
   ::oTotal_IVA:Value:= ::oTotalRenta:Value * nIVA_retenido
   ::oTotal:Value:= ( ::oSubTotal:Value - ::oTotal_ISR:Value ) - ::oTotal_IVA:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCalcularReciboExit( oSender, oNextCtl ) CLASS TFormFacturasBudget
  ::oBtnOkBudget:SetFocus(.t.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ISR_RetenidoExit( oSender, oNextCtl ) CLASS TFormFacturasBudget
  ::oED_Concepto:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturasBudget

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
         ::oNE_PrecioCliente:Value := :cPrecioVenta
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturasBudget
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  IF ( oNextCtl == ::oED_MetodoDePago  ) .OR. ;
     ( oNextCtl == ::oED_FormaDePago    ) .OR. ;
     ( oNextCtl == ::oED_TipoDeImpuesto ) .OR. ;
     ( oNextCtl == ::oED_UsoCFDI ) .OR. ;
     ( oNextCtl == ::oED_Regimen ) .OR. ;
     ( oNextCtl == ::oED_CondicionPago ) .OR. ;
     ( oNextCtl == ::oFolderPage1 )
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
                ::oED_CuentaPredial:Value:= :cID_Predial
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
                WITH OBJECT ::oCbxTipoComprobante
                    :Value:= "I"
                END WITH
                WITH OBJECT ::oCbxMetodoPago
                   :Value:= "PUE"
                END WITH
                IF !::lAddChg .and. ::lEditarFactura
                   ::oCbxFormaPago:SetFocus(.T.)
                ELSE
                   ::oED_UsoCFDI:SetFocus(.T.)
                ENDIF
                IF ::oSQLClientes:RecCount()>0
                   ::RellenarRFC()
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
           ::RellenarRFC()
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
                   ::oED_CuentaPredial:Value:= :cID_Predial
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
                   ENDIF
                   IF ::oSQLClientes:RecCount()>0
                      ::RellenarRFC()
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
METHOD RellenarRFC( oSender, oNextCtl ) CLASS TFormFacturasBudget
    ::oNE_NombreCliente:Value:= ""
  IF ::oSQLClientes:nombre_cliente != NIL
     ::oNE_NombreCliente:Value:=::oSQLClientes:nombre_cliente
  ENDIF
  IF ::oSQLClientes:domicilio!=NIL
     ::oNE_NombreCliente:Value+= CRLF+::oSQLClientes:domicilio
     IF ::oSQLClientes:colonia!=NIL
        ::oNE_NombreCliente:Value+= " "+::oSQLClientes:colonia
     ENDIF
     IF ::oSQLClientes:cod_postal!=NIL
        ::oNE_NombreCliente:Value+= " CP."+::oSQLClientes:cod_postal
     ENDIF
  ELSE
     IF ::oSQLClientes:colonia!=NIL
        ::oNE_NombreCliente:Value+= CRLF +::oSQLClientes:colonia
     ENDIF
     IF ::oSQLClientes:cod_postal!=NIL
        ::oNE_NombreCliente:Value+= " CP."+::oSQLClientes:cod_postal
     ENDIF
  ENDIF
  IF ::oSQLClientes:localidad!=NIL
     ::oNE_NombreCliente:Value+= CRLF+::oSQLClientes:localidad
    IF ::oSQLClientes:municipio!=NIL
       ::oNE_NombreCliente:Value+= " "+::oSQLClientes:municipio
    ENDIF
  ELSE
    IF ::oSQLClientes:municipio!=NIL
       ::oNE_NombreCliente:Value+= CRLF+::oSQLClientes:municipio
    ENDIF
  ENDIF
  IF ::oSQLClientes:estado!=NIL
     ::oNE_NombreCliente:Value+= CRLF+::oSQLClientes:estado
     IF ::oSQLClientes:pais!=NIL
        ::oNE_NombreCliente:Value+= " "+::oSQLClientes:pais
     ENDIF
  ENDIF
RETURN NIL

METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormFacturasBudget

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
METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormFacturasBudget
  LOCAL cSQLQuery,cUnidad

  IF !EMPTY( Alltrim(oSender:value) )
     IF oNextCtl == ::oBtnCancelBudget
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
METHOD BrwFacturasRClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasBudget

   oSender:Showpopupmenu( ::oPM_BrowseMain, nCol, nRow )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEjecutarClick( oSender ) CLASS TFormFacturasBudget

   Wait_On("Filtrando registros del rango del fechas Seleccionado")
   WITH OBJECT ::oSQLFacturas
        :oDataSource:= AppData:oMySQLMain
        :Close()
        :cSelect:= "SELECT master.*,catclien.* FROM facturas_budget master " + ;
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
   Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasChange( oSender, lBookMarkChanged ) CLASS TFormFacturasBudget
   LOCAL nIva,nSuma,cSQLQuery,nSumatoria,nImporteIVA,nSubTotal,nDescuentos
   LOCAL nISR,nImporte

   nIva:= IF( ::oSQLFacturas:iva==NIL,0,::oSQLFacturas:iva)
   nSuma:= IF( ::oSQLFacturas:sumatoria==NIL,0,::oSQLFacturas:sumatoria)

   IF lBookMarkChanged .OR. ::oSQLFacturas:Recno()==1
      ::oNE_Sumatoria:Value:= ::oSQLFacturas:SUMATORIA
      ::oNE_ImporteIVA:Value:= ::oSQLFacturas:iva
      ::oNE_Subtotal:Value  := 0
      ::oNE_ImporteISR:Value:= ::oSQLFacturas:retener_isr
      ::oNE_Importe23:Value := ::oSQLFacturas:retener_iva
      ::oNE_TotalFactura:Value:= ::oSQLFacturas:total
      cSQLQuery := "SELECT * FROM facturas_detalle_budget WHERE "+;
                   "id_empresa='"  + ::oSQLFacturas:id_empresa + "' AND " + ;
                   "folio_factura='" + ::oSQLFacturas:folio_factura + "' AND "+;
                   "fecha_factura='" + DToS(::oSQLFacturas:fecha_factura) + "'"
      WITH OBJECT ::oSQLDetalleMain
           :oDataSource:= AppData:oMySQLMain
           :cSelect := cSQLQuery
           :Close()
           :lOpen := .T.
           IF !:lOpen
              :Close()
           ENDIF
      END WITH
      ::oBrwFacturas:SetFocus(.T.)
   ENDIF
   ::oTimerCount:Enable()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FolderPage1Close( oSender, nX, nY ) CLASS TFormFacturasBudget
   RETURN .F.
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_MetodoDePagoBtnClick( oSender, Value ) CLASS TFormFacturasBudget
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
  oCata:nTop:= oSender:nTop + 200
  oCata:nLeft:= oSender:nLeft + oSender:nWidth + 100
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
METHOD ED_MetodoDePagoExit( oSender, oNextCtl ) CLASS TFormFacturasBudget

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

METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormFacturasBudget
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
  oCata:nTop:= oSender:nTop + 200
  oCata:nLeft:= oSender:nLeft + oSender:nWidth + 100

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
METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormFacturasBudget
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

METHOD ED_TipoDeImpuestoBtnClick( oSender, Value ) CLASS TFormFacturasBudget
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
  oCata:nTop:= oSender:nTop + 200
  oCata:nLeft:= oSender:nLeft + oSender:nWidth + 100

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
METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl ) CLASS TFormFacturasBudget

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
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormFacturasBudget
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

METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormFacturasBudget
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
  oCata:nTop:= oSender:nTop + 200
  oCata:nLeft:= oSender:nLeft + oSender:nWidth + 100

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

METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormFacturasBudget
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
  oCata:nTop:= oSender:nTop + 200
  oCata:nLeft:= oSender:nLeft + oSender:nWidth + 100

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
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormFacturasBudget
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

METHOD ED_CondicionPagoBtnClick( oSender, Value ) CLASS TFormFacturasBudget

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
METHOD BtnDoctosClick( oSender ) CLASS TFormFacturasBudget
  LOCAL cSQLQuery,oSQLPagos,oSQLDoctosR

  IF ::oSQLFacturas:RecCount()==0
     RETURN .F.
  ENDIF
  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "id_empresa='" + ::oSQLFacturas:id_empresa + "' AND " + ;
              "fecha_factura='" + DToS(::oSQLFacturas:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLFacturas:folio_factura + "'"
  oSQLPagos:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLPagos:nCursorLocation:= adUseClient
  oSQLPagos:nCursorType:= adOpenDynamic
  oSQLPagos:nLockType:= adLockOptimistic
  oSQLPagos:Open()
  WITH OBJECT TFormDetalleDR()
       :nTop:= oSender:nTop + 20
       :nLeft:= oSender:nLeft + 150
       :New()
       :oNE_FechaFactura:Value:= ::oSQLFacturas:fecha_factura
       :oNE_FolioFactura:Value:= ::oSQLFacturas:folio_factura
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
                      "id_empresa='" + ::oSQLFacturas:id_empresa + "' AND " + ;
                      "fecha_factura='" + DToS(::oSQLFacturas:fecha_factura) + "' AND "+;
                      "folio_factura='" + ::oSQLFacturas:folio_factura + "'"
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
  ::oBrwFacturas:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_RfcPagosExit( oSender, oNextCtl ) CLASS TFormFacturasBudget
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  aClientes:= {}
  IF ( oNextCtl == ::oED_UsoCFDIPagos ) .OR. ;
     ( oNextCtl == ::oFolderPage1 ) .OR. ;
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
METHOD ED_UsoCFDIPagosExit( oSender, oNextCtl ) CLASS TFormFacturasBudget
  LOCAL cSQLQuery,oSQLUsoCFDI

  IF ( oNextCtl == ::oED_FechaCfdiPagos    ) .OR. ;
     ( oNextCtl == ::oED_RfcPagos ) .OR. ;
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
     MsgStop("No existe el USO de CFDI en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_NombreUsoPagos:Value:= oSQLUsoCFDI:nombre_usocfdi

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_UsoCFDIPagosBtnClick( oSender, Value ) CLASS TFormFacturasBudget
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
METHOD ED_RegimenPagosBtnClick( oSender, Value ) CLASS TFormFacturasBudget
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
METHOD ED_RegimenPagosExit( oSender, oNextCtl ) CLASS TFormFacturasBudget
  LOCAL cSQLQuery,cRegimen

  IF ( oNextCtl == ::oED_FechaCfdiPagos    ) .OR. ;
     ( oNextCtl == ::oED_RfcPagos ) .OR. ;
     ( oNextCtl == ::oED_UsoCFDIPagos ) .OR. ;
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
METHOD BtnAddDRClick( oSender ) CLASS TFormFacturasBudget
   LOCAL cSQLQuery,nTotal

   cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "id_empresa='" + ::oSQLFacturas:id_empresa + "' AND " + ;
              "fecha_factura='" + DToS(::oSQLFacturas:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLFacturas:folio_factura + "'"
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
       :cFolioInterno:= ::oSQLFacturas:folio_factura
       IF ::oNE_FolioFacturaPagos:Cargo== "EditRecord"
          :cFolioFacturaPadre:= ::oSQLFacturas:folio_factura
       ENDIF
       IF ::oSQLDoctosDR:RecCount() == 0
           WITH OBJECT :oSQLPagos
                 :Close()
                 :oDataSource:= AppData:oMySQLMain
                 :cSelect:= "SELECT * FROM facturas_budget WHERE '0'"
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
   ::oSQLFacturas:Refresh()
   IF ::oSQLDoctosDR:RecCount()>0
      ::oBrwUUID_Main:oDataSet:= ::oSQLDoctosDR
      ::oBrwUUID_Main:Refresh()
      ::oBrwUUID_Main:GoTop()
      ::oSQLFacturas:GoBottom()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelDRClick( oSender ) CLASS TFormFacturasBudget

  ::oBrwUUID_Main:Delete()
  IF ::oBrwUUID_Main:nLen>0
     ::oED_SaldoFactura:Value:= ::oED_SaldoFactura:Value + ::oSQLDoctosDR:importe_pago
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormFacturasBudget
  LOCAL nSuma,nSubTotal,nDescuentos,aItems,aDetalle,cQuery,nTotFlete,nIvaFlete
  LOCAL nFactorFlete,nFactorUtilidad,nCostoReal,nPrecioSugerido,nUtilidad
  LOCAL oSQLPagos,cSQLQuery,nTotalSinIVA,nTotalIVA,nTotalISR
  LOCAL nSumatoria,nIva,nIvaRetenido,nISR,nISRretenido,nTotal

  IF ! AppData:oMySQLMain:Connect()
      Wait_Off()
      MsgStop( "LA CONEXION CON EL SERVIDOR SE PERDIO..(MySQL)", "SoftAdmin" )
      RETURN .F.
  ENDIF

  IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
     ::oSQLFacturas:Cancel()
  ENDIF

  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "fecha_factura='" + DToS(::oSQLFacturas:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oSQLFacturas:folio_factura + "'"
  oSQLPagos:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLPagos:nCursorLocation:= adUseClient
  oSQLPagos:nCursorType:= adOpenDynamic
  oSQLPagos:nLockType:= adLockOptimistic
  oSQLPagos:Open()

  IF oSQLPagos:RecCount() > 0
     cSQLQuery:= "DELETE FROM facturas_detalle_budget WHERE "+;
                 "fecha_factura='" + DToS(::oSQLFacturas:fecha_factura) + "' AND "+;
                 "folio_factura='" + ::oSQLFacturas:folio_factura + "'"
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
        ::oSQLDetalleMain:folio_factura:= ::oSQLFacturas:folio_factura
        ::oSQLDetalleMain:fecha_factura:= ::oSQLFacturas:fecha_factura

        ::oSQLDetalleMain:id_item := "ACT01"
        ::oSQLDetalleMain:nom_item:= "Pago"
        ::oSQLDetalleMain:unidad  := "act"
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

     TEXT INTO cSQLQuery
         UPDATE facturas_budget SET
         sumatoria=?,
         iva=?,
         retener_iva=?,
         retener_isr=?,
         total=? WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
     ENDTEXT
     cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                              AllTrim(Str(nSumatoria)), ;
                              AllTrim(Str(nIva)), ;
                              AllTrim(Str(nIvaRetenido)), ;
                              AllTrim(Str(nISRretenido)), ;
                              AllTrim(Str(nTotal)), ;
                              ::oSQLFacturas:folio_factura, ;
                              DToS(::oSQLFacturas:fecha_factura), ;
                              ::oSQLFacturas:id_empresa )
      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oSQLFacturas:Refresh()

  ENDIF

  IF !::oToolBar:lEnabled
     ::oToolBar:lEnabled := .T.
  ENDIF

  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage3:lEnabled:= .F.
  ::oFolderPage1:lEnabled:= .T.
  ::oTabCtrl:nIndex:= 1

  IF ::oNE_FolioFacturaPagos:Cargo != "EditRecord"
     ::oBevel1:Disable()
     ::oBtnEjecutar:Cargo:= "nowait"
     ::oBtnEjecutar:Click()
  ELSE
     ::oBrwFacturas:Refresh()
  ENDIF
  ::oBrwFacturas:SetFocus(.T.)
  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ComplementoDePagos( oSender ) CLASS TFormFacturasBudget

  IF ::oSQLFacturas:tipo_comprobante=="P"
     MsgStop( "LA FACTURA SELECCIONADA, NO CORRESPONDE PARA APLICAR COMPLENTO DE PAGOS..", "CFDI 4.0")
     RETURN .F.
  ENDIF

  ::oBrwFacturas:cargo:= ::oSQLFacturas:folio_factura
  ::AddFacturaPagos(444)

RETURN Nil

//------------------------------------------------------------------------------
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormFacturasBudget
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

  ::oFolderPage1:lEnabled:= .T.
  ::oFolderPage2:lEnabled:= .F.
  ::oFolderPage3:lEnabled:= .T.

  ::oTabCtrl:nIndex:= 3

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
  aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  ::oED_FechaCfdiPagos:Value:= Date()

  ::oED_UsoCFDIPagos:Value:= "CP01"
  ::oED_UsoCFDIPagos:lEnabled:= .F.
  ::oED_UsoCFDIPagos:OnExit()

  ::nCapturaItem:= 0
  ::lEditarPago:= .F.

  ::oED_RfcPagos:Value:= ::oSQLFacturas:RFC_CLIENTE
  ::oNE_FolioFacturaPagos:Value := ::oSQLEmpresas:fol_renta + 1
  ::oNE_ComprobantePagos:Value:= "<P>  Pagos"
  ::oNE_HoraFacturaPagos:Value:= Time()
  ::oED_FechaCfdiPagos:SetFocus(.T.)

 RETURN NIL


//------------------------------------------------------------------------------

//------------------------------------------------------------------------------
// .T. si el error del PAC es por los datos de la constancia del receptor:
// RFC no inscrito, nombre, codigo postal o regimen fiscal que no corresponden.
STATIC FUNCTION ErrorDeConstancia( cError )
   LOCAL cCodigo

   IF !HB_ISCHAR( cError ) .OR. Empty( cError )
      RETURN .F.
   ENDIF
   FOR EACH cCodigo IN { "CFDI40144", "CFDI40145", "CFDI40147", "CFDI40157", "CFDI40158" }
      IF At( cCodigo, cError ) > 0
         RETURN .T.
      ENDIF
   NEXT

RETURN .F.
