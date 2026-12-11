/*
 * Proyecto: SoftAdmin
 * Fichero: AbmFacturas.prg
 * Descripción:
 * Autor:
 * Fecha: 23/11/2009
 */

#include "Xailer.ch"
#include "FileIO.ch"

CLASS TFormFacturaHonorarios FROM TForm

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
   COMPONENT oNE_CuentaPago
   COMPONENT oArrayBrowse1Column1
   COMPONENT oBrwDetalleColumn3
   COMPONENT oBV_Browses
   COMPONENT oBV_UUIDMain
   COMPONENT oNE_FolioFiscal
   COMPONENT oNE_FechaTimbrado
   COMPONENT oNE_MetodoPago
   COMPONENT oBrwDetalleMainColumn2
   COMPONENT oBevel13
   COMPONENT oLB_Sucursal
   COMPONENT oTimerCount
   COMPONENT oBrwDetalleMainColumn5
   COMPONENT oBrwDetalleColumn6
   COMPONENT oSQLiteDS
   COMPONENT oNE_FormaPago
   COMPONENT oBevel12
   COMPONENT oBtnOkBudget
   COMPONENT oBtnCancelBudget
   COMPONENT oBV_StatusTimbrado
   COMPONENT oLB_StatusTimbrado
   COMPONENT oBevel15
   COMPONENT oED_Concepto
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
   COMPONENT oSQLDoctosDR
   COMPONENT oSQLPagos
   COMPONENT oDBEdit3
   COMPONENT oBevel72
   COMPONENT oLabel131
   COMPONENT oLabel132
   COMPONENT oLabel133
   COMPONENT oLabel139
   COMPONENT oLabel150
   COMPONENT oLabel140
   COMPONENT oLabel357
   COMPONENT oBevel73
   COMPONENT oNE_FechaEmision
   COMPONENT oDBEdit2
   COMPONENT oLabel358
   COMPONENT oLabel359
   COMPONENT oLabel360
   COMPONENT oLabel361
   COMPONENT oLabel362
   COMPONENT oLabel363
   COMPONENT oBevel74
   COMPONENT oBevel75
   COMPONENT oNE_Sumatoria
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_Subtotal
   COMPONENT oNE_ImporteISR
   COMPONENT oNE_Importe23
   COMPONENT oNE_TotalFactura
   COMPONENT oBevel76
   COMPONENT oLabel315
   COMPONENT oLabel153
   COMPONENT oLabel316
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
   COMPONENT oNE_RazonSocial
   COMPONENT oLabel366

   DATA lAddChg,lClosed,lRfcOk,lEditarFactura,lExisteVenta,lAddItems,lAddOther,lEditarPago  INIT .F.
   DATA aNotas,aRemisiones,aCuartos,aCajas INIT {}
   DATA cID_Cliente,nDevice,aTerminales,nSumaDeIVA,cType_Customer,hPtr,nCapturaItem

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD FormShow( oSender )
   METHOD AddFactura( oSender )
   METHOD EditarFactura( oSender )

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
   METHOD BrwFacturasColumn2GetData( oSender, @Value, @nImage )


   METHOD TimerCountTimer( oSender )
   METHOD BtnOkBudgetClick( oSender )
   METHOD BtnCancelBudgetClick( oSender )
   METHOD CbxClaveSATExit( oSender, oNextCtl )

   METHOD CopyFolioFactura( oSender )
   METHOD CopyUUID( oSender )
   METHOD CopyRFC( oSender )
   METHOD CrearComplementoPago( oSender )
   METHOD EditarDatosCliente(oSender)
   METHOD AddFacturaPagos( oSender )
   METHOD EditarComplementoPago(oSender)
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

ENDCLASS

#include "BrwFacturasHonorarios.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturaHonorarios
   LOCAL nTop, nLeft, nWidth, nHeight, nEle, oSQLPagos, cFechaUno, cFechaDos, aFacturas, aFacs
   LOCAL dFecha, dFechaUno, dFechaDos, aMeses, nMes, nMesActual, cMes, cSQLQuery, aYears, nPos
   LOCAL cID_Caja, aCajas, nLenCajas, nn,aFormasPago

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
  // ::oParent:oBV_ToolBar:lEnabled:= .F.
  // ::oParent:oBV_ToolBar:Hide()

  ::oParent:oTabsMenu:lEnabled:= .F.
  ::oParent:oTabsMenu:Hide()

   DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )

  ::oED_FechaUnoFiltro:Value:= Date()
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
   ::oTabCtrl:nIndex := 1
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   nMesActual := Month( Date() )
   ::nDevice := 1

RETURN NIL

//-----------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormFacturaHonorarios

   ::oSQLFacturas:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()

   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()

   // ::oParent:oBV_ToolBar:lEnabled:= .T.
   // ::oParent:oBV_ToolBar:Show()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturaHonorarios

   ::oBtnEjecutar:Click()
   ::oBrwFacturas:GoBottom()
   ::oBrwFacturas:SetFocus()
   ::oTimerCount:lEnabled := .T.

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturaHonorarios

      ::oSQLFacturas:RefreshCurrent()
      IF ::oSQLFacturas:UUID == NIL .OR. Empty( ::oSQLFacturas:UUID )
         ::EditarFactura()
         ::oSQLFacturas:RefreshCurrent()
      ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFactura( oSender ) CLASS TFormFacturaHonorarios
   LOCAL aButtons, cTipoFactura

   Wait_On("Conectando..")
   Wait_Off()
   IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Cancel()
   ENDIF
   ::oToolBar:lEnabled:= .F.

   IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Cancel()
   ENDIF
   ::oSQLFacturas:AddNew()

   ::oNE_Sumatoria:Value:= 0
   ::oNE_ImporteIVA:Value := 0
   ::oNE_Subtotal:Value:= 0
   ::oNE_ImporteISR:Value:= 0
   ::oNE_Importe23:Value:= 0
   ::oNE_TotalFactura:Value:= 0

   WITH OBJECT TFormHonorarios():New(Self)
        :oNE_FolioFactura:Value := ::oSQLEmpresas:fol_facturas + 1
        :oNE_HoraFactura:Value := Time()
        :oED_FechaFactura:Value:= Date()
        WITH OBJECT :oCbxTipoComprobante
             :aItems:= { "Ingreso", "Egreso", "Traslado", "Nómina", "Pago" }
             :nIndex:= 1
        END WITH
        :oCbxTipoComprobante:SetFocus(.T.)
        :ShowModal()
        IF :nModalResult == mrYES
        ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormFacturaHonorarios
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

   ::oSumatoria:Value:= ::oSQLFacturas:SUMATORIA
   ::oED_ImporteIVA:Value:= ::oSQLFacturas:IVA
   ::oSubTotal:Value:= ::oSQLFacturas:SUMATORIA+::oSQLFacturas:IVA
   ::oTotal_ISR:Value:= ::oSQLFacturas:RETENER_ISR
   ::oTotal_IVA:Value:= ::oSQLFacturas:RETENER_IVA
   ::oTotal:Value:= ::oSQLFacturas:TOTAL

   IF ::oSQLFacturas:UUID == NIL .OR. Empty( ::oSQLFacturas:UUID )
      ::oSQLFacturas:Refresh()
      IF ::oSQLFacturas:lOnEdit()
         ::oSQLFacturas:Cancel()
      ENDIF
      ::oSQLFacturas:Edit()
      ::oBV_Head:lEnabled := .T.
      ::oED_FechaFactura:SetFocus()
   ELSE
      ::oBV_Head:lEnabled := .F.
      ::oLB_StatusTimbrado:cText := "Factura Timbrada"
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD ModFiltraFacturas( oSender ) CLASS TFormFacturaHonorarios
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
METHOD EditRecord() CLASS TFormFacturaHonorarios
RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormFacturaHonorarios
   ::Close()
RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormFacturaHonorarios

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormFacturaHonorarios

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
METHOD ImprimirFactura( oSender ) CLASS TFormFacturaHonorarios
   IF ::oBrwFacturas:nRowSel > 0
      ::ImprimirFormato( .T. )
   ENDIF
RETURN NIL

//------------------------------------------------------------------------------
METHOD Timbrar_XML( oSender ) CLASS TFormFacturaHonorarios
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
             Wait_On("Iniciando timbrado.. Por Favor Espere..","CFDI Oregano")

             lTimbrado:= VXML_Budget(Self) // ::CrearCfdi_Budget(oSQLRecno)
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

RETURN NIL

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormFacturaHonorarios
   LOCAL cMES_ANIO, cDirXML, cDirPDF, cFileXML, cFilePDF, cFileQR1, cFileQR2, lGenerar
   LOCAL cPDFBrowser

   IF ::oSQLFacturas:RecCount() > 0
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturaHonorarios
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explorer", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturaHonorarios
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   ShellExecute(, "explore", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturaHonorarios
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
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormFacturaHonorarios

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_CFDI( oSender ) CLASS TFormFacturaHonorarios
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
METHOD TimerCountTimer( oSender ) CLASS TFormFacturaHonorarios
   LOCAL cSQLQuery, nRecs, dFechaUno, dFechaDos, cFechaUno, cFechaDos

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

RETURN NIL

//------------------------------------------------------------------------------
METHOD Generar_PDF( oSender ) CLASS TFormFacturaHonorarios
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
METHOD BtnOkBudgetClick( oSender ) CLASS TFormFacturaHonorarios
  LOCAL cSQLQuery,oEmpresa,aClientes,cClaveSAT
  LOCAL nFolioFactura,nLastFolio,nLen,aLastFolios,aFolios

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
         ::oSQLFacturas:folio_factura:= "B"+StrZero(nFolioFactura,8)
      ENDIF
      ::oSQLFacturas:tipo_cfdi:= "Budget"
      ::oSQLFacturas:estatus:= "P"
      ::oSQLFacturas:send_email:= "N"
      ::oSQLFacturas:vigente:= "S"
      ::oSQLFacturas:fecha_venta:= Date()

      // ::oSQLFacturas:fecha_factura:= ::oED_FechaFactura:Value
      // ::oSQLFacturas:fecha_factura:= ::oED_FechaFactura:Value
      ::oSQLFacturas:hora_factura:= Time()
      ::oSQLFacturas:id_cliente := ::oNE_ClaveCliente:Value
      ::oSQLFacturas:rfc_cliente:= ::oED_RFC:Value
      ::oSQLFacturas:retener_isr:= ::oTotal_ISR:Value
      ::oSQLFacturas:retener_iva:= ::oTotal_IVA:Value
      ::oSQLFacturas:sumatoria:= ::oSumatoria:Value
      ::oSQLFacturas:iva:= ::oED_ImporteIVA:Value
      ::oSQLFacturas:total:= ::oTotal:Value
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
      cClaveSAT:= SubStr( ::oCbxClaveSAT:cText, 2, 8 )
      // ::oSQLFacturas:fecha_factura:= ::oED_FechaFactura:Value
      ::oSQLFacturas:fecha_factura:= ::oED_FechaFactura:Value
      ::oSQLFacturas:hora_factura:= Time()
      ::oSQLFacturas:id_cliente := ::oNE_ClaveCliente:Value
      ::oSQLFacturas:rfc_cliente:= ::oED_RFC:Value
      ::oSQLFacturas:retener_isr:= ::oTotal_ISR:Value
      ::oSQLFacturas:retener_iva:= ::oTotal_IVA:Value
      ::oSQLFacturas:sumatoria:= ::oSumatoria:Value
      ::oSQLFacturas:iva:= ::oED_ImporteIVA:Value
      ::oSQLFacturas:total:= ::oTotal:Value
      IF ::oSQLFacturas:FieldExist("concepto_arrendamiento")
         ::oSQLFacturas:concepto_arrendamiento:= ::oED_Concepto:Value
      ELSE
         ::oSQLFacturas:notas:= ::oED_Concepto:Value
      ENDIF
      ::oSQLFacturas:cuenta_predial:= ::oED_CuentaPredial:Value
      ::oSQLFacturas:unidad_sat:= ::oED_UnidadSAT:Value
      ::oSQLFacturas:clave_sat:= cClaveSAT
      ::oSQLFacturas:Update()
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
METHOD BtnCancelBudgetClick( oSender ) CLASS TFormFacturaHonorarios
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
METHOD CrearCfdi_Budget(oSQLFactura)  CLASS TFormFacturaHonorarios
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
METHOD CbxClaveSATExit( oSender, oNextCtl ) CLASS TFormFacturaHonorarios
   IF oSender:value=="85121600"
      ::oED_CuentaPredial:lEnabled:= .F.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormFacturaHonorarios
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
                     "estatus='P'"
         AppData:oMySQLMain:Execute(cSQLQuery)
         ::oSQLFacturas:Refresh()
         ::oSQLClientes:Close()
      ENDIF
  ENDIF
  ::oTimerCount:Enable()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyFolioFactura() CLASS TFormFacturaHonorarios

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLFacturas:folio_factura )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormFacturaHonorarios

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLFacturas:uuid )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormFacturaHonorarios

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLFacturas:rfc_cliente )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CambiarFechaHora() CLASS TFormFacturaHonorarios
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
METHOD CrearComplementoPago(nDeDonde) CLASS TFormFacturaHonorarios

  ::AddFacturaPagos(nDeDonde)

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFacturaPagos(nDesdeMenu) CLASS TFormFacturaHonorarios
  LOCAL nn,cSQLQuery,oSQLDoctosR,aClientes,aID_Cliente

  IF nDesdeMenu == NIL
     nDesdeMenu:= 555
  ENDIF
  IF nDesdeMenu==444
     IF ::oBrwFacturas:nLen == 0
        RETURN .F.
     ENDIF
  ENDIF
  Wait_On("Conectando..")
  ::oED_FolioInternoPagos:Value:= ""
  ::oNE_UUID_Pagos:Value:= ""
  ::oED_MonedaDR:Value:= ""
  ::oCbxMetodoPagoDR:lEnabled:= .F.

  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE '0'"
  oSQLDoctosR:= AppData:oMySQLMain:Query( cSQLQuery )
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
   ::oED_TipoCambioPagos:Value:= ""
   ::oED_MonedaPagos:lEnabled:= .F.
   ::oED_TipoCambioPagos:lEnabled:= .F.
   ::oED_FolioInternoPagos:lEnabled:= .F.
   ::oED_Parcialidad_Pagos:lEnabled:= .F.
   ::oED_ImportePagado:lEnabled:= .F.
   ::oED_SaldoAnt_Pagos:lEnabled:= .F.
   ::oED_SaldoIns_Pagos:lEnabled:= .F.
   ::oED_MonedaDR:lEnabled:= .F.

   ::oLabel324:nClrText:= 0x5F5F5F
   ::oLabel339:nClrText:= 0x5F5F5F
   ::oLabel325:nClrText:= 0x5F5F5F
   ::oLabel326:nClrText:= 0x5F5F5F
   ::oLabel341:nClrText:= 0x5F5F5F
   ::oLabel343:nClrText:= 0x5F5F5F

   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.
   ::nCapturaItem:= 0
   ::lEditarPago:= .F.
   ::oED_MontoDelPago:Value:= 0
   IF nDesdeMenu==444
      ::oED_FolioInternoPagos:Value:= ::oSQLFacturas:folio_factura
      ::oNE_UUID_Pagos:Value:= ::oSQLFacturas:uuid
      ::oED_RfcPagos:Value:= ::oSQLFacturas:rfc_cliente
      ::oNE_ClaveClientePagos:Value:= ::oSQLFacturas:id_cliente
      ::oNE_NombreClientePagos:Value:= AllTrim(::oSQLFacturas:id_cliente)+CRLF+;
                                       AllTrim(::oSQLFacturas:rfc_cliente)+CRLF+;
                                       AllTrim(::oSQLFacturas:nom_cliente)
   ELSE
      ::oED_FolioInternoPagos:Value:= ""
      ::oNE_UUID_Pagos:Value:= ""
      ::oED_RfcPagos:Value:= Space(20)
   ENDIF

  RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarComplementoPago( oSender ) CLASS TFormFacturaHonorarios
  LOCAL cSQLQuery,oSQLDoctoSR,aID_Cliente

  Wait_On("Conectando..")
  cSQLQuery:= "SELECT id_cliente,nif FROM cat_clientes WHERE nif='XAXX010101000'"
  aID_Cliente:= AppData:oMySQLMain:QueryArray( cSQLQuery )

   Wait_Off()
   ::oTabCtrl:nIndex:= 4
   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage4:lEnabled:= .T.
   IF ::oSQLPagos:lOnAppend() .OR. ::oSQLPagos:lOnEdit()
     ::oSQLPagos:Cancel()
   ENDIF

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
   IF ::oSQLDoctosDR:lOpen
      ::oSQLDoctosDR:Close()
   ENDIF
   cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
               "id_empresa='" + ::oSQLPagos:id_empresa + "' AND " + ;
               "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
               "folio_factura='" + ::oSQLPagos:folio_factura + "'"
   oSQLDoctoSR:= AppData:oMySQLMain:Query( cSQLQuery )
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
   ::nCapturaItem:= 1
   ::lEditarPago:= .T.
   ::oSQLPagos:Edit()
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
   END WITH
   WITH OBJECT ::oCbxMetodoPago_Pagos
      :aItems     := { "PUE Pago en una sola exhibición", ;
                       "PIP Pago inicial y parcialidades", ;
                       "PPD Pago en parcialidades o diferido", ;
                       "Sin Método de Pago" }
      :aItemsBound := { "PUE", "PIP", "PPD", "SMP" }
   END WITH
   WITH OBJECT ::oCbxComprobante_Pagos
        :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                    "(N)-Nómina", "(P)-Pago" }
        :aItemsBound:= { "I", "E", "T", "N", "P" }
   END WITH
   ::oCbxComprobante_Pagos:lEnabled:= .F.
   ::oED_MonedaPagos:Value:= "XXX"
   ::oED_MonedaDR:Value:= "MXN"
   ::oCbxMetodoPagoDR:nIndex:= 3
   ::oED_TipoCambioPagos:Value:= ""
   ::oED_MonedaPagos:lEnabled:= .F.
   ::oED_TipoCambioPagos:lEnabled:= .F.
   ::oED_FolioInternoPagos:lEnabled:= .F.
   ::oED_Parcialidad_Pagos:lEnabled:= .F.
   ::oED_ImportePagado:lEnabled:= .F.
   ::oED_SaldoAnt_Pagos:lEnabled:= .F.
   ::oED_SaldoIns_Pagos:lEnabled:= .F.
   ::oED_MonedaDR:lEnabled:= .F.

   ::oLabel320:nClrText:= 0x5F5F5F
   ::oLabel324:nClrText:= 0x5F5F5F
   ::oLabel339:nClrText:= 0x5F5F5F
   ::oLabel325:nClrText:= 0x5F5F5F
   ::oLabel326:nClrText:= 0x5F5F5F
   ::oLabel341:nClrText:= 0x5F5F5F
   ::oLabel343:nClrText:= 0x5F5F5F

   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.
   ::nCapturaItem:= 1
   ::lEditarPago:= .T.
   ::oED_FolioInternoPagos:Value:= ::oSQLPagos:folio_factura
   ::oED_FechaCfdiPagos:Value:= ::oSQLPagos:fecha_factura
   ::oED_FechaPagoPagos:Value:= ::oSQLPagos:fecha_pago
   ::oED_RfcPagos:Value:= ::oSQLFacturas:rfc_cliente
   ::oED_MontoDelPago:Value:= ::oSQLFacturas:total
   ::oNE_ClaveClientePagos:Value:= ::oSQLFacturas:id_cliente
   ::oNE_NombreClientePagos:Value:= AllTrim(::oSQLFacturas:id_cliente)+CRLF+;
                                    AllTrim(::oSQLFacturas:rfc_cliente)+CRLF+;
                                    AllTrim(::oSQLFacturas:nom_cliente)
   ::oED_FechaCfdiPagos:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnCalcularReciboClick( oSender ) CLASS TFormFacturaHonorarios
   LOCAL cIVA_retenido,cISR_retenido, cImporte, cEntero, cDecimal
   LOCAL nISR_retenido,nIVA_retenido

   cImporte:= AllTrim(Str( ::oIVA_Retenido:Value / 100 ))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,4 )

   IF ::oIVA_Retenido:Value > 0
      nIVA_retenido:= 0.1066 // Val(cEntero+"."+cDecimal)
   ELSE
      nIVA_retenido:= 0
   ENDIF

   cImporte:= AllTrim(Str( ::oISR_Retenido:Value / 100 ))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,4 )

   IF ::oISR_Retenido:Value > 0
      nISR_retenido:= 0.10 // Val(cEntero+"."+cDecimal)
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
METHOD BtnCalcularReciboExit( oSender, oNextCtl ) CLASS TFormFacturaHonorarios
  ::oBtnOkBudget:SetFocus(.t.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ISR_RetenidoExit( oSender, oNextCtl ) CLASS TFormFacturaHonorarios
  ::oED_Concepto:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturaHonorarios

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
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturaHonorarios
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
           IF !::lAddChg .and. ::lEditarFactura
              ::oCbxFormaPago:SetFocus(.T.)
           ENDIF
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
METHOD RellenarRFC( oSender, oNextCtl ) CLASS TFormFacturaHonorarios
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

METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormFacturaHonorarios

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
METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormFacturaHonorarios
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
METHOD BrwFacturasRClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturaHonorarios

   oSender:Showpopupmenu( ::oPM_BrowseMain, nCol, nRow )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEjecutarClick( oSender ) CLASS TFormFacturaHonorarios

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

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasChange( oSender, lBookMarkChanged ) CLASS TFormFacturaHonorarios
   LOCAL nIva,nSuma

   nIva:= IF( ::oSQLFacturas:iva==NIL,0,::oSQLFacturas:iva)
   nSuma:= IF( ::oSQLFacturas:sumatoria==NIL,0,::oSQLFacturas:sumatoria)
   IF lBookMarkChanged .OR. ::oSQLFacturas:Recno()==1
      ::oNE_Sumatoria:Value:= nSuma
      ::oNE_ImporteIVA:Value:= ::oSQLFacturas:iva
      ::oNE_Subtotal:Value:= nSuma + nIva
      ::oNE_ImporteISR:Value:= ::oSQLFacturas:retener_isr
      ::oNE_Importe23:Value:= ::oSQLFacturas:retener_iva
      ::oNE_TotalFactura:Value:= ::oSQLFacturas:total
      IF ::oSQLFacturas:METODO_PAGO!=NIL
         IF !Empty(::oSQLFacturas:METODO_PAGO)
         ENDIF
      ENDIF
   ENDIF
   ::oTimerCount:Enable()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FolderPage1Close( oSender, nX, nY ) CLASS TFormFacturaHonorarios
   RETURN .F.
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_MetodoDePagoBtnClick( oSender, Value ) CLASS TFormFacturaHonorarios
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

METHOD ED_MetodoDePagoExit( oSender, oNextCtl ) CLASS TFormFacturaHonorarios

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

METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormFacturaHonorarios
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

METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormFacturaHonorarios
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

METHOD ED_TipoDeImpuestoBtnClick( oSender, Value ) CLASS TFormFacturaHonorarios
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

METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl ) CLASS TFormFacturaHonorarios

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

METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormFacturaHonorarios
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

METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormFacturaHonorarios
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

METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormFacturaHonorarios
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

METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormFacturaHonorarios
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

METHOD ED_CondicionPagoBtnClick( oSender, Value ) CLASS TFormFacturaHonorarios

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
//------------------------------------------------------------------------------
