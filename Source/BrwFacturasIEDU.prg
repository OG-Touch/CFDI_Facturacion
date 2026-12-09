/*
 * Proyecto: SoftAdmin
 * Fichero: AbmFacturas.prg
 * Descripción:
 * Autor:
 * Fecha: 23/11/2009
 */

#include "Xailer.ch"
#include "fileio.ch"

STATIC nLenPagos

CLASS TFormFacturasEDU FROM TForm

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
   COMPONENT oLabel103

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
   COMPONENT oBV_Adorno1
   COMPONENT oNE_FolioFactura
   COMPONENT oNE_HoraFactura
   COMPONENT oED_RFC
   COMPONENT oCbxMetodoPago
   COMPONENT oCbxFormaPago
   COMPONENT oLB_IVA
   COMPONENT oED_IVA
   COMPONENT oBevel12
   COMPONENT oNE_ClaveCliente
   COMPONENT oGB_Aceptar
   COMPONENT oGB_Cancelar
   COMPONENT oArrayBrowse1Column1
   COMPONENT oNE_PorCienIVA
   COMPONENT oBrwDetalleColumn3
   COMPONENT oBV_StatusTimbrado
   COMPONENT oLB_StatusTimbrado
   COMPONENT oBevel13
   COMPONENT oLB_Sucursal
   COMPONENT oED_CondicionPago
   COMPONENT oTimerCount
   COMPONENT oBrwDetalleColumn6
   COMPONENT oSQLiteDS
   COMPONENT oLabel147
   COMPONENT oCbxTipoComprobante
   COMPONENT oLabel148
   COMPONENT oCbxTipoImpuesto
   COMPONENT oBV_MenuLeft
   COMPONENT oBtnAddItem
   COMPONENT oBtnDelItem
   COMPONENT oMemo_Notes
   COMPONENT oLabel149
   COMPONENT oBtnObs
   COMPONENT oBevel15
   COMPONENT oLabel151
   COMPONENT oMemDSUUID
   COMPONENT oDBBrowse2Column1
   COMPONENT oDBBrowse2Column2
   COMPONENT oDBBrowse2Column3
   COMPONENT oDBBrowse2Column4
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
   COMPONENT oBtnRefresh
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
   COMPONENT oDBBrowse2Column12
   COMPONENT oLabel332
   COMPONENT oImgFactura
   COMPONENT oPM_BrowseMain
   COMPONENT oLabel335
   COMPONENT oLabel336
   COMPONENT oSQLPagos
   COMPONENT oBrwUUIDColumn1
   COMPONENT oSQLDoctosDR
   COMPONENT oNE_NombreCliente
   COMPONENT oNE_CodeCliente
   COMPONENT oLabel46
   COMPONENT oLabel44
   COMPONENT oNombre
   COMPONENT oLabel45
   COMPONENT oCURP
   COMPONENT oCbxNivel
   COMPONENT oLabel47
   COMPONENT oLabel48
   COMPONENT oREVOE
   COMPONENT oCbxMatricula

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
   METHOD AddFactura( oSender )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD TabCtrlKeyDown( oSender, nKey, nFlags )
   METHOD EditarDatosCliente(oSender)
   METHOD ModFiltraFacturas( oSender )
   METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwFacturasChange( oSender, lBookMarkChanged )
   METHOD BrwFacturasColumn1GetData( oSender, @Value, @nImage )
   METHOD BrwFacturasColumn2GetData( oSender, @Value, @nImage )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
   METHOD ImprimirFactura( oSender )
   METHOD Timbrar_XML( oSender )
   METHOD Cancelar_CFDI( oSender )
   METHOD Cancelar_Folio()
   METHOD CalculaLinea( nLinea, lRefresh )
   METHOD CalculaTotal( lRefreshBrowse, lGetDto )
   METHOD ReCalcularIVA( oSender )
   METHOD RellenaCliente( @aClientes )
   METHOD GB_AceptarClick( oSender )
   METHOD GB_CancelarClick( oSender )
   METHOD NE_TotalVentaExit( oSender, oNextCtl )
   METHOD Generar_PDF( oSender )
   METHOD VerArchivoXML( oSender )
   METHOD OpenFolderPDF( oSender )
   METHOD OPenFolderXML( oSender )
   METHOD SendEmail( oSender )
   METHOD CambiarTotales( oSender )
   METHOD TimerCountTimer( oSender )
   METHOD SaveSalesDayOG( oSender )
   METHOD CbxMetodoPagoExit( oSender, oNextCtl )
   METHOD BtnNewClick( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnNotasItemClick( oSender )
   METHOD BrwFacturasColumn3GetData( oSender, @Value, @nImage )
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
   METHOD BtnRefreshClick( oSender )
   METHOD CbxMesEjercicioChange( oSender, nIndex, nOldIndex )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )

   METHOD GenerarPDFtoEmail()
   METHOD AddFactura( oSender )
   METHOD BrwDetalleCheckState( oSender )
   METHOD CopyFolioFactura( oSender )
   METHOD CopyUUID( oSender )
   METHOD CopyRFC( oSender )
   METHOD CrearComplementoPago( oSender )
   METHOD DBBrowse2RClick( oSender, nKeys, nCol, nRow )

ENDCLASS

#include "BrwFacturasIEDU.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturasEDU
  LOCAL nTop,nLeft,nWidth,nHeight,nEle,oSQLPagos,cFechaUno,cFechaDos,aFacturas,aFacs
  LOCAL dFecha,dFechaUno,dFechaDos,aMeses,nMes,nMesActual,cMes,cSQLQuery,aYears, nPos
  LOCAL cID_Caja,aCajas,nLenCajas,nn,aMenus,cField,aFormasPago

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
  // ::oParent:oBV_ToolBar:lEnabled:= .F.
  // ::oParent:oBV_ToolBar:Hide()
  ::oParent:oTabsMenu:lEnabled:= .F.
  ::oParent:oTabsMenu:Hide()
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='total_cargos' AND "+;
              "TABLE_NAME='facturas_historico' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:=  AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField!='total_cargos'
     cSQLQuery:= "ALTER TABLE facturas_historico "+ ;
                 "ADD COLUMN total_cargos DECIMAL(13,3) NULL DEFAULT '0.000'," +;
                 "ADD COLUMN total_abonos DECIMAL(13,3) NULL DEFAULT '0.000'," +;
                 "ADD COLUMN total_saldos DECIMAL(13,3) NULL DEFAULT '0.000'"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  ::SetBounds( 0, 0, ::oParent:oMdiClient:nWidth, ::oParent:oMdiClient:nHeight )
  DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )

  ::oPM_BrowseMain:aItems[1]:OnClick:= {|| ::EditarDatosCliente() }
  ::oPM_BrowseMain:aItems[3]:OnClick:= {|| ::CopyFolioFactura() }
  ::oPM_BrowseMain:aItems[5]:OnClick:= {|| ::CopyUUID() }
  ::oPM_BrowseMain:aItems[7]:OnClick:= {|| ::CopyRFC() }
  ::oPM_BrowseMain:aItems[9]:OnClick:= {|| ::CrearComplementoPago() }

  ::oLB_Sucursal:cText := Application:oMainForm:oLBExEmpresa:cText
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
   WITH OBJECT ::oSQLHistorico
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM facturas_historico WHERE " + ;
                   "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                   "month(fecha_factura)='" + AllTrim(Str(Month( Date() ))) + "' " + ;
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
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM facturas_detalle WHERE 0 ORDER BY id_empresa,folio_factura"
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
         :cLastError, "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END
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
         Wait_Off()
         MsgStop( "ERROR: No es posible abrir el catalogo de Items", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END
   Wait_Off()
   ::oSQLHistorico:GoTop()
   ::oTabCtrl:nIndex:= 1
   WITH OBJECT ::oCbxTipoComprobante
        :aItems:= { "(I)-Ingreso", "(E)-Egreso", "(T)-Traslado", ;
                    "(N)-Nómina", "(P)-Pago" }
        :aItemsBound:= { "I", "E", "T", "N", "P" }
        :Value:= "I"
   END WITH
   cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
   aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)
   WITH OBJECT ::oCbxFormaPago
        :aItems:= ArrayCol( aFormasPago, 1, 2 )
        :aItemsBound:= ArrayCol( aFormasPago, 1 )
        :Value:= ::oSQLEmpresas:FORMA_PAGO
   END WITH
   WITH OBJECT ::oCbxMetodoPago
      :aItems:= { "PUE Pago en una sola exhibición", ;
                  "PIP Pago inicial y parcialidades", ;
                  "PPD Pago en parcialidades o diferido"}
      :aItemsBound := { "PUE", "PIP", "PPD" }
      :Value:= "PPD"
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
   WITH OBJECT ::oCbxTipoIvaPartida
        :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
   END WITH
   Wait_Off()
   nLenPagos:= Len( ::oCbxFormaPago:aItems )
   ::oTabCtrl:nIndex := 1
   ::oFolderPage2:lEnabled  := .F.
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   nMesActual := Month( Date() )
   ::nDevice := 1
   ::oED_FechaFactura:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormFacturasEDU

   ::oSQLHistorico:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()

   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()
   // ::oParent:oBV_ToolBar:lEnabled:= .T.
   // ::oParent:oBV_ToolBar:Show()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturasEDU
   Wait_Off()
   ::oDBBrowse2:GoBottom()
   ::oDBBrowse2:SetFocus()
   ::oTimerCount:lEnabled := .T.
RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasEDU

   IF ::oSQLHistorico:tipo_cfdi="Normal"
      ::EditarFactura()
      ::oSQLHistorico:RefreshCurrent()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFactura(cTipoDeFactura) CLASS TFormFacturasEDU
   LOCAL nn,aCajas,nLenCajas,cSQLQuery,cID_Caja

   Wait_On("Conectando..")
   IF cTipoDeFactura=NIL
      cTipoDeFactura:= "Ingreso"
   ENDIF
   IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
      Wait_Off()
      MsgStop( "Limite de folios CFDI Asignados" )
      RETURN .F.
   ENDIF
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
   Wait_Off()
   ::oTabCtrl:nIndex:= 2
   ::oFolderPage2:lEnabled:= .F.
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
   ::oBV_Items:lEnabled:= .T.
   ::oBV_Head:lEnabled    := .T.
   ::oBtnAddItem:lEnabled := .T.
   ::oBtnDelItem:lEnabled := .T.

   ::oFolderPage2:Show()
   ::oNE_FolioFactura:Value := ::oSQLEmpresas:fol_facturas + 1
   ::oNE_HoraFactura:Value := Time()

   ::oSQLHistorico:AddNew()
   ::oSQLHistorico:CONDICIONES_PAGO:= "CONTADO"
   ::oSQLHistorico:FECHA_VENTA:= Date()
   ::oSQLHistorico:HORA_FACTURA := Time()
   ::oED_RFC:Value:= ""
   ::oED_IVA:Value:= 0
   IF ::oSQLEmpresas:iva > 0
      ::oED_IVA:Value:= ::oSQLEmpresas:iva
   ENDIF
   ::oLB_IVA:cText:= AllTrim( Str( ::oSQLEmpresas:iva, 5, 0 ) ) + " % I.V.A."
   IF ::oSQLEmpresas:forma_pago != NIL
      WITH OBJECT ::oCbxFormaPago
          :Value:= ::oSQLEmpresas:FORMA_PAGO
      END WITH
   ENDIF
   WITH OBJECT ::oCbxTipoComprobante
        :Value:= "I"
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
   ENDIF
   ::oED_UsoCFDI:OnExit()
   WITH OBJECT ::oCbxTipoIvaPartida
        :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
        :nIndex:= 1
   END WITH
   WITH OBJECT ::oCbxNivel
        :aItems:= { "Preescolar", ;
                    "Primaria", ;
                    "Secundaria", ;
                    "Profesional técnico", ;
                    "Bachillerato o su equivalente" }
   END WITH
   ::oNE_Sumatoria:Value   := 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value := 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_SubIVA:Value      := 0
   ::oNE_TotalGeneral:Value := 0

   ::oNE_CodeCliente:Value  := ""
   ::oNE_NombreCliente:Value := ""
   ::oNE_ClaveCliente:Value := ""
   ::oED_CondicionPago:Value := "CONTADO"
   ::oED_FechaFactura:Value := Date()
   ::nCapturaItem:= 0
   ::oED_IdItem:value:= Space(20)
   ::oED_CantidadItem:Value:= 1
   ::oED_CostoItem:Value:= 0
   ::oED_DesctoItem:Value:= 0
   ::oED_Unidad:Value:= PadR("No Aplica",20)
   ::oED_NombreItem:Value:= ""
   ::oBV_MenuLeft:lEnabled:= .F.
   ::oCbxEjercicio:lEnabled:= .F.
   ::oED_FechaFactura:Refresh()
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormFacturasEDU
   LOCAL aDetalle, nSubTotal, nIVA, nTotal, nImporteIVA, lTieneIVA, lMasIVA, nPerIVA
   LOCAL cSQLQuery, aSQLQuery, aClientes, nLenItems

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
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
                   "pais " + ;                // 13
                   "FROM cat_clientes " + ;
                   "WHERE nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + ;
                   "' AND id_cliente='" + AllTrim( ::oSQLHistorico:ID_CLIENTE ) + "'"
   ELSE
      cSQLQuery:= "SELECT id_cliente," + ;          // 1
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
                  "pais " + ;                // 13
                  "FROM cat_clientes WHERE "+;
                  "nif='" + AllTrim(::oSQLHistorico:RFC_CLIENTE) + "'"
   ENDIF
   aClientes := AppData:oMySQLMain:QueryArray( cSQLQuery )
   Wait_Off()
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
      ::oNE_CodeCliente:Value  := aClientes[ 1, 2 ]
      ::oNE_NombreCliente:Value := aClientes[ 1, 3 ] + CRLF + ;
         AllTrim( aClientes[ 1, 4 ] ) + " " + ;
         AllTrim( aClientes[ 1, 5 ] ) + " " + ;
         AllTrim( aClientes[ 1, 6 ] ) + " " + ;
         AllTrim( aClientes[ 1, 7 ] ) + CRLF + ;
         AllTrim( aClientes[ 1, 8 ] ) + " " + ;
         AllTrim( aClientes[ 1, 9 ] ) + " " + AllTrim( aClientes[ 1, 10 ] ) + " " + ;
         AllTrim( aClientes[ 1, 11 ] )
   ENDIF
   nIVA := 0
   IF ::oED_IVA:Value > 0
      nIVA := 1 + ( ::oED_IVA:Value / 100 )
   ENDIF
   ::lAddChg := .F.
   ::lEditarFactura:= .T.
   ::oNE_FolioFactura:Value := ::oSQLHistorico:FOLIO_FACTURA
   ::oNE_ClaveCliente:Value := ::oSQLHistorico:ID_CLIENTE
   ::oED_RFC:Value:= ::oSQLHistorico:RFC_CLIENTE
   IF ::oSQLEmpresas:iva > 0
      ::oLB_IVA:cText := AllTrim( Str( ::oSQLEmpresas:iva, 5, 0 ) ) + " % I.V.A."
   ELSE
      ::oLB_IVA:cText := AllTrim( Str( ::oED_IVA:value, 5, 0 ) ) + " % I.V.A."
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                 "FROM facturas_detalle AS detalle " + ;
                 "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                 "WHERE detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' and " + ;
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
   ::oTabCtrl:nIndex := 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.
   ::oFolderPage2:Show()
   IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
      IF ! ::oSQLHistorico:lOnEdit()
         ::oSQLHistorico:Edit()
      ENDIF
      ::nCapturaItem:=0
      ::lAddItems:= .T.
      ::oBV_Head:lEnabled := .T.
      ::oBV_Items:lEnabled:= .T.
      ::oED_RFC:SetFocus()
   ELSE
      ::oCbxEjercicio:lEnabled:= .F.
      ::oBV_Head:lEnabled := .F.
      ::oBtnAddItem:lEnabled := .F.
      ::oBtnDelItem:lEnabled := .T.
      ::oLB_StatusTimbrado:cText := "Factura Timbrada"
   ENDIF
   ::CalculaTotal(.F.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD ModFiltraFacturas( oSender ) CLASS TFormFacturasEDU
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
      ::oSQLHistorico:Refresh()
      ::oSQLHistorico:GoBottom(.T.)
      ::oDBBrowse2:Refresh()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturasEDU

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
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturasEDU
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  aClientes:= {}
  IF ( oNextCtl == ::oCbxFormaPago  ) .OR. ;
     ( oNextCtl == ::oGB_Aceptar    ) .OR. ;
     ( oNextCtl == ::oCbxMetodoPago )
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
                      "precio,uso_cfdi," + ;     // 12,13
                      "pais " + ;                // 13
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
                    "precio,uso_cfdi," + ;     // 12,13
                    "pais "    + ;             // 13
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
                            "precio,uso_cfdi," + ;     // 12,13
                            "pais "    + ;             // 13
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
                               "precio,uso_cfdi," + ;     // 12,13
                               "pais "    + ;             // 13
                               "FROM cat_clientes WHERE "+;
                               "nif='"  + oSender:value + "' AND "+;
                               "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
                   aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
                   ::RellenaCliente( @aClientes )
                   ::lRfcOk:= .T.
                   oSender:lFocused:= .F.
                   oSender:Refresh()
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
                                  "precio,uso_cfdi," + ;     // 12,13
                                  "pais "    + ;             // 13
                                  "FROM cat_clientes WHERE "+;
                                  "nif='"  + oSender:value + "' AND "+;
                                  "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
                      aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
                      ::RellenaCliente( @aClientes )
                      ::lRfcOk:= .T.
                      oSender:lFocused:= .F.
                      oSender:Refresh()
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
METHOD RellenaCliente(aClientes) CLASS TFormFacturasEDU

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
     aClientes[1,13]:= "P01"
  ENDIF
  IF aClientes[1,14] == NIL
     aClientes[1,14]:= "MEXICO"
  ENDIF
  ::oNE_CodeCliente:Value:= aClientes[1,1]
  ::oNE_NombreCliente:Value:= aClientes[1,3]
  IF Empty(aClientes[1,13])
      ::oED_UsoCFDI:Value:= "P01"
  ELSE
      ::oED_UsoCFDI:Value:= aClientes[1,13]
  ENDIF
  ::lRfcOk:= .T.

  RETURN .T.

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormFacturasEDU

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
   ENDIF
   IF ::oSQLPagos:lOnAppend() .OR. ::oSQLPagos:lOnEdit()
      ::oSQLPagos:Cancel()
   ENDIF
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarDatosCliente() CLASS TFormFacturasEDU

  Wait_On("Recuperando datos del cliente..", "CFDI 4.0")
  WITH OBJECT ::oSQLClientes
      :oDataSource := AppData:oMySQLMain
      :cSelect    := "SELECT * FROM cat_clientes WHERE id_cliente='"+::oSQLHistorico:id_cliente+"'"
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         MsgStop( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
  END WITH
  WITH OBJECT TAbcClientes():New(Self)
       ::oSQLClientes:Edit()
       :oClave:lEnabled:= .F.
       :oED_Nombre:SetFocus()
       :ShowModal()
       IF :nModalResult == mrOK
          IF ::oSQLClientes:lOnEdit()
             ::oSQLClientes:Update()
          ENDIF
       ENDIF
  END WITH
  IF ::oSQLClientes:lOnEdit() .OR. ::oSQLClientes:lOnAppend()
     ::oSQLClientes:Cancel()
  ENDIF
  ::oSQLClientes:Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormFacturasEDU
   ::Close()
RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormFacturasEDU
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
   nIVA := 0
   IF ::oED_IVA:value > 0
      nIVA := 1 + ( ::oED_IVA:value / 100 )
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

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasChange( oSender, lBookMarkChanged ) CLASS TFormFacturasEDU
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
   // 12345678
   // 99999999
   IF lBookMarkChanged .OR. ::oSQLHistorico:RecCount()=1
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
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormFacturasEDU

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormFacturasEDU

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
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormFacturasEDU

   LOCAL nDescto, nSubTotal, nDescuento, nSubDescto, nImporteIVA

   WITH OBJECT ::oSQLDetalle
      nDescto    := :DESCTO1
      nSubTotal  := :CANTIDAD * :PRECIO
      nDescuento := IF( nDescto > 0, ( nSubTotal * ( nDescto / 100 ) ), 0 )
      nSubDescto := nSubTotal - nDescuento
      nImporteIVA := 0
      IF :IVA_PORCIENTO > 0
         nImporteIVA := nSubDescto * ( :IVA_PORCIENTO / 100 )
      ENDIF
      :Edit()
      :DESCUENTO := nDescuento
      :SUBTOTAL := nSubTotal
      :SUBTOTAL_DESCUENTOS := nSubTotal - nSubDescto
      :IVA_IMPORTE := nImporteIVA
      :TOTAL    := nSubDescto + nImporteIVA
      :Update()
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormFacturasEDU
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, aClientes

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   ::oNE_PorCienDescto:Value := ::oSQLHistorico:DESCTO1
   ::oNE_PorCienIVA:Value   := ::oSQLHistorico:IVA_PORCIENTO
   ::oNE_Sumatoria:Value   := 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value := 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_SubIVA:Value      := 0
   ::oNE_TotalGeneral:Value := 0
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
         IF ::oSQLDetalle:subtotal_coniva>0
            ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal_coniva
            ::oNE_ImporteIVA:Value += ::oSQLDetalle:iva_importe
            ::oNE_TotalGeneral:Value += ( ::oSQLDetalle:subtotal_coniva + ::oSQLDetalle:iva_importe )
         ELSE
            ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal
            ::oNE_ImporteIVA:Value += 0
            ::oNE_TotalGeneral:Value += ::oSQLDetalle:subtotal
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
   ::oNE_TotalGeneral:Value:= ::oNE_TotalGeneral:Value

   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImprimirFactura( oSender ) CLASS TFormFacturasEDU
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
RETURN NIL

//------------------------------------------------------------------------------
METHOD Timbrar_XML( oSender ) CLASS TFormFacturasEDU
   LOCAL lTimbrado,oSQLRecno,cSQLQuery

   lTimbrado := .F.
   IF ::oDBBrowse2:nRowSel > 0
      IF ::oSQLHistorico:RecCount() > 0
         IF ::oSQLHistorico:UUID == NIL .OR. Empty( ::oSQLHistorico:UUID )
            IF MsgNoYes( "DESEA GENERAR y TIMBRAR LA FACTURA ELECTRONICA" )
               cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
                           "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+;
                           "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"' AND "+;
                           "id_empresa='"+::oSQLHistorico:id_empresa+"'"
               oSQLRecno:= AppData:oMySQLMain:Query(cSQLQuery)
               oSQLRecno:Open()
               lTimbrado:= CrearCfdi40(oSQLRecno)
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
METHOD VerArchivoXML( oSender ) CLASS TFormFacturasEDU
   LOCAL cMES_ANIO, cDirXML, cDirPDF, cFileXML, cFilePDF, cFileQR1, cFileQR2, lGenerar
   LOCAL cPDFBrowser

   IF ::oSQLHistorico:RecCount() > 0
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturasEDU
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explorer", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturasEDU
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   ShellExecute(, "explorer", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturasEDU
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
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormFacturasEDU

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD ReCalcularIVA( oSender ) CLASS TFormFacturasEDU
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
METHOD Cancelar_CFDI( oSender ) CLASS TFormFacturasEDU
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
  Wait_Off()
  cNameDir_TMP:= Application:cDirectory + "EMPRESAS"
  cNameDir_TMP:= cNameDir_TMP + "\" + AllTrim( cRFC_Emisor )
  IF !hb_DirExists( cNameDir_TMP )
     MAKEDIR( cNameDir_TMP )
  ENDIF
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

        Wait_On("Cancelando.. " +cUUID )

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

              Wait_Off()

              MsgAlert( "CANCELACION EXITOSA!")

              ::oSQLHistorico:RefreshCurrent()
              ::oDBBrowse2:Refresh()
           ENDIF
        ENDIF
        Wait_Off()
     ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormFacturasEDU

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

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasEDU

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormFacturasEDU

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormFacturasEDU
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
      ::oSQLHistorico:UpDate()
   ENDIF

   ::CalculaTotal( .T. )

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
   ::oDBBrowse2:GoRight()
   ::oDBBrowse2:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD CambiarTotales( oSender ) CLASS TFormFacturasEDU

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
         ::oSQLHistorico:SUMATORIA := :oNE_Sumatoria:Value
         ::oSQLHistorico:IVA       := :oNE_ImporteIVA:Value
         ::oSQLHistorico:SUBTOTAL_IVA := :oNE_TotalGeneral:Value
         ::oSQLHistorico:TOTAL     := :oNE_TotalGeneral:Value
         ::oSQLHistorico:DESCUENTOS := 0
         ::oSQLHistorico:SUBTOTAL_DESCUENTO := 0
         ::oSQLHistorico:IVA_PORCIENTO := 16
         IF ::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Update()
         ENDIF
         ::oBV_Totales:Redraw()
      ENDIF
      :Close()
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD TimerCountTimer( oSender ) CLASS TFormFacturasEDU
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
METHOD SaveSalesDayOG( nTotalVentas, lFolios, lTieneIVA, cFolios ) CLASS TFormFacturasEDU
 LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, nFolioPedido, oEmpresa
 LOCAL nSubTotal, aLastFolios, nFolio, nLen, aFolios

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
                     "pais "        + ;          // 13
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
                     "pais "        + ;          // 13
                     "FROM cat_clientes WHERE nif='" + AllTrim(::oED_RFC:Value) + "'"
      ENDIF
   aClientes := AppData:oMySQLMain:QueryArray( cSQLQuery )
   IF aClientes != NIL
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
      ENDIF
   ELSE
      aClientes := { { "","","","","","","",0,"","","","1" } }
      MsgStop( "El cliente no existe en el Catalogo, Por favor Verifique.." )
      RETURN .F.
   ENDIF
   cSQLQuery := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   oEmpresa := AppData:oMySQLMain:Query( cSQLQuery )
   oEmpresa:Open()
   IF ::oSQLHistorico:lOnAppend()
      ::oSQLEmpresas:refresh()
      nFolioFactura := ::oSQLEmpresas:FOL_FACTURAS + 1
      ::oSQLEmpresas:Edit()
      ::oSQLEmpresas:FOL_FACTURAS := nFolioFactura
      ::oSQLEmpresas:Update()
      cSQLQuery := "SELECT id_empresa,folio_factura FROM facturas_historico " + ;
         "ORDER BY id_empresa,folio_factura"
      aLastFolios := AppData:oMySQLMain:QueryArray( cSQLQuery )
      nLen := Len( aLastFolios )
      IF nLen > 0
         FOR EACH aFolios IN aLastFolios
            IF aFolios[ 1 ] == AppData:cIDCompany
               aFolios[ 2 ] := Val( aFolios[ 2 ] )
            ENDIF
         NEXT
         aLastFolios := ASort( aLastFolios,, , {| a1, a2 | a1[ 2 ] < a2[ 2 ] } )
         FOR EACH aFolios IN aLastFolios
            IF aFolios[ 1 ] == AppData:cIDCompany
               nFolioFactura := aFolios[ 2 ]
            ENDIF
         NEXT
      ELSE
         nFolioFactura := 1
      ENDIF
      IF ::oNE_FolioFactura:Value > nFolioFactura
         nFolioFactura := ::oNE_FolioFactura:Value
      ENDIF
      ::oSQLHistorico:ID_CLIENTE := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:RFC_CLIENTE := ::oED_RFC:Value
      IF ::oSQLEmpresas:NIF=="FUDF540827418"
         ::oSQLHistorico:folio_factura:= "A"+StrZero(nFolioFactura,8)
      ELSE
         ::oSQLHistorico:folio_factura:= "B"+StrZero(nFolioFactura,8)
      ENDIF
      // ::oSQLHistorico:FOLIO_FACTURA := "B"+StrZero( nFolioFactura, 6 )
      ::oSQLHistorico:Update()
   ENDIF
   IF aClientes != NIL
      IF Len( aClientes ) > 0
         IF !::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:Edit()
         ENDIF
         ::oSQLHistorico:nom_cliente := aClientes[ 1, 3 ]
         ::oSQLHistorico:dom_cliente := aClientes[ 1, 4 ]
         ::oSQLHistorico:num_int_cliente := aClientes[ 1, 5 ]
         ::oSQLHistorico:num_ext_cliente := aClientes[ 1, 6 ]
         ::oSQLHistorico:col_cliente := aClientes[ 1, 7 ]
         ::oSQLHistorico:codpos_cliente := aClientes[ 1, 8 ]
         ::oSQLHistorico:loc_cliente := aClientes[ 1, 9 ]
         ::oSQLHistorico:mun_cliente := aClientes[ 1, 10 ]
         ::oSQLHistorico:edo_cliente := aClientes[ 1, 11 ]
         IF ::oSQLHistorico:lOnEdit()
            ::oSQLHistorico:UpDate()
         ENDIF
      ENDIF
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect := "SELECT detalle.*,items.nombre_item " + ;
         "FROM facturas_detalle AS detalle " + ;
         "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
         "WHERE detalle.id_empresa='"  + ::oSQLHistorico:id_empresa + "' " + ;
         "AND detalle.folio_factura='" + ::oSQLHistorico:folio_factura + "' ORDER BY id_empresa,folio_factura"
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            Wait_Off()
            MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
               :cLastError, "Error de conexion.." )
            RETURN NIL
         ENDIF
      ENDIF
   END WITH
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa   := ::oSQLHistorico:id_empresa
   ::oSQLDetalle:folio_factura := ::oSQLHistorico:folio_factura
   ::oSQLDetalle:fecha_factura := ::oSQLHistorico:fecha_factura
   IF lTieneIVA
      nIVA := nTotalVentas - ( nTotalVentas / 1.16 )
   ELSE
      nIVA := 0
   ENDIF
   nSubTotal := nTotalVentas - nIVA
   ::oSQLDetalle:id_item := "VTASPUB"
   ::oSQLDetalle:nom_item := "VENTAS AL PUBLICO EN GENERAL"
   ::oSQLDetalle:descripcion_item := IF( lFolios, cFolios, "" )
   ::oSQLDetalle:unidad := "NO APLICA"
   ::oSQLDetalle:tipo_iva := IF( lTieneIVA, "IVA Incluido", "Sin IVA" )
   ::oSQLDetalle:cantidad := 1
   ::oSQLDetalle:precio := nTotalVentas
   ::oSQLDetalle:precio_iva := nSubTotal
   ::oSQLDetalle:precio_descto := 0
   ::oSQLDetalle:descto1 := 0
   ::oSQLDetalle:descuento := 0
   ::oSQLDetalle:subtotal := nSubTotal
   IF lTieneIVA
      ::oSQLDetalle:iva_importe := nIVA
      ::oSQLDetalle:total := nTotalVentas
   ELSE
      ::oSQLDetalle:iva_importe := 0.00
      ::oSQLDetalle:total := nTotalVentas
   ENDIF
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD Generar_PDF( oSender ) CLASS TFormFacturasEDU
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
      handle := hb_FCreate(cFileXML, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
      IF handle == F_ERROR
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

      cfdi_destruir( hXML )

   ENDIF
   WITH OBJECT TFacturaPDF():Create()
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

RETURN NIL

//------------------------------------------------------------------------------
METHOD GenerarPDFtoEmail() CLASS TFormFacturasEDU
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXMl,handle,cXMLBody

   cMes_Anio:= Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"

   cFileXMl:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLHistorico:SERIE ) + ;
               AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
   IF !hb_FileExists(cFileXMl)
      handle := hb_FCreate(cFileXMl, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
      IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
      ENDIF
      cXMLBody:= Alltrim(::oSQLHistorico:XML_PAC)
      FWrite( handle,cXMLBody,Len(cXMLBody) )
      FClose( handle )
   ELSE
      IF ::oSQLHistorico:XML_PAC!=NIL
         IF !Empty(Alltrim(::oSQLHistorico:XML_PAC))
            handle := hb_FCreate(cFileXMl, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
            IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
            ENDIF
            cXMLBody:= Alltrim(::oSQLHistorico:XML_PAC)
            FWrite( handle,cXMLBody,Len(cXMLBody) )
            FClose( handle )
         ENDIF
      ENDIF
   ENDIF
   WITH OBJECT TFacturaPDF():Create()
      :New( cFileXMl, cDirPDF, ::oSQLHistorico:PROPINA_VENTA)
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
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormFacturasEDU

RETURN NIL

//------------------------------------------------------------------------------
METHOD CbxMetodoPagoExit( oSender, oNextCtl ) CLASS TFormFacturasEDU
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormFacturasEDU
  LOCAL cSQLQuery, aItems

  ::lAddItem   := .T.
  ::oBtnDelItem:lEnabled  := .F.
  ::oBtnNotasItem:lEnabled:= .F.
  ::oBtnObs:lEnabled:= .F.
  ::oBtnDescuento:lEnabled:=.F.
  ::oBtnComplementoINE:lEnabled:= .F.

  ::oED_IdItem:Value  := Space(20)
  ::oED_CantidadItem:Value:= 1
  ::oED_CostoItem:value:= 0
  ::oED_DesctoItem:value:= 0
  ::oED_UnidadSat:Value:= "EA"
  ::oED_Unidad:Value:= "No Aplica"
  IF ::oED_IVA:Value==0
     ::oCbxTipoIvaPartida:cText:= "Sin IVA"
     ::oCbxTipoIvaPartida:nIndex:= 3
  ELSE
     ::oCbxTipoIvaPartida:cText:= "IVA Incluido"
     ::oCbxTipoIvaPartida:nIndex:= 1
  ENDIF
  ::oED_NombreItem:Value:= Space(50)
  ::oED_PrecioDescto:Value:= 0.00
  ::oED_PrecioIVA:Value:= 0.00
  ::oED_ImportePartida:Value:= 0.00

  ::oED_IdItem:SetFocus()
  ::RequestState()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormFacturasEDU

   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF
   ::oSQLDetalle:Delete()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormFacturasEDU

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
METHOD BrwFacturasColumn3GetData( oSender, Value, nImage ) CLASS TFormFacturasEDU
   DO CASE
      CASE Value == "S"; nImage := 6; Value := ""
      CASE Value == "X"; nImage := 3; Value := ""
      CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemExit( oSender, oNextCtl ) CLASS TFormFacturasEDU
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
      Wait_On("Buscando coincidencias de conceptos..","Conexión")
      oSender:value:= AllTrim(Upper( oSender:value ))
      cSQLQuery:= "SELECT * FROM cat_articulos WHERE "+;
                  "id_item='" + AllTrim(oSender:value) + "'"
      WITH OBJECT ::oSQLItems
           :Close()
           :cSelect:= cSQLQuery
           :lOpen:= .T.
      END
      Wait_Off()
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
      Wait_Off()
      cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
                  "id_unidad='"+::oSQLItems:unidad_sat+ "'"
      aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
      ::oED_NombreItem:value:= ::oSQLItems:nombre_item
      ::oED_CostoItem:Value:= ::oSQLItems:precio1
      ::oED_Unidad:Value:= ::oSQLItems:uni_entrada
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
METHOD ED_IdItemKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturasEDU
  IF nKey == VK_ESCAPE
     ::oBtnUndoPartida:Click()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemBtnClick( oSender, Value ) CLASS TFormFacturasEDU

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
METHOD ED_CantidadItemExit( oSender, oNextCtl ) CLASS TFormFacturasEDU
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
METHOD ED_CostoItemExit( oSender, oNextCtl ) CLASS TFormFacturasEDU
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
METHOD ED_DesctoItemExit( oSender, oNextCtl ) CLASS TFormFacturasEDU
   ::oED_PrecioDescto:Value:=  (oSender:value/100) * ::oED_CostoItem:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoIvaExit( oSender, oNextCtl ) CLASS TFormFacturasEDU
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
METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormFacturasEDU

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
METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormFacturasEDU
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
METHOD BtnCapturaClick( oSender ) CLASS TFormFacturasEDU
  LOCAL nFolCompra, nSubTotal, nImpTotal, nImpAuxi, nDescto1, nDescto2
  LOCAL nDescuentos, nNumCuenta, cNumCompra, nCostoReal
  LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, oEmpresa
  LOCAL aLastFolios, nFolio, nLen, aFolios, nLastFolio,nImporte

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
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
                 "precio FROM cat_clientes " + ;
                 "WHERE nif='" + ::oED_RFC:Value + "' AND "   + ;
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
                 "precio FROM cat_clientes WHERE nif='" + ::oED_RFC:Value + "'"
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
         IF !EMPTY(::oSQLEmpresas:serie_factura)
            ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                            StrZero(nFolioFactura,8)
         ELSE
            ::oSQLHistorico:folio_factura:= "B"+StrZero(nFolioFactura,8)
         ENDIF
         ::oSQLHistorico:id_empresa:= AppData:cIDCompany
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
      ENDIF // aqui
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
                 Wait_Off()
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
   ::oSQLDetalle:tipo_iva:= ::oCbxTipoIvaPartida:cText
   ::oSQLDetalle:cantidad:= ::oED_CantidadItem:Value
   ::oSQLDetalle:precio:= ::oED_CostoItem:Value
   ::oSQLDetalle:precio_iva:= ::oED_PrecioIVA:Value
   ::oSQLDetalle:precio_descto:= ::oED_PrecioDescto:Value
   ::oSQLDetalle:subtotal:= ::oED_CostoItem:Value * ::oED_CantidadItem:Value
   ::oSQLDetalle:total:= ::oED_CostoItem:Value * ::oED_CantidadItem:Value
   ::oSQLDetalle:unidad_sat:= ::oED_UnidadSat:Value
   ::oSQLDetalle:clave_sat:= ::oED_ClaveSAT:Value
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

   Wait_Off()
   ::nCapturaItem:= ::nCapturaItem + 1
  ::lAddItems:= .T.
  ::oBtnDelItem:lEnabled  := .F.
  ::oBtnNotasItem:lEnabled:= .F.
  ::oBtnObs:lEnabled:= .F.
  ::oBtnDescuento:lEnabled:=.F.
  ::oBtnComplementoINE:lEnabled:= .F.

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
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormFacturasEDU

   ::oFolderPage2:lEnabled:= .F.
   ::oFolderPage3:lEnabled:= .F.
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   IF ::oSQLPagos:lOnAppend() .OR. ::oSQLPagos:lOnEdit()
      ::oSQLPagos:Cancel()
   ENDIF
   ::oTabCtrl:nIndex := 1
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   ::lAddChg := .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerHoraFacturaTimer( oSender ) CLASS TFormFacturasEDU
   ::oNE_HoraFactura:Value:= Time()
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxEjercicioChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasEDU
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
            Wait_Off()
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
METHOD DBBrowse2Column1GetData( oSender, Value, nImage ) CLASS TFormFacturasEDU
   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column2GetData( oSender, Value, nImage ) CLASS TFormFacturasEDU
   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBBrowse2Column3GetData( oSender, Value, nImage ) CLASS TFormFacturasEDU
   DO CASE
   CASE Value == "S"; nImage := 6; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnRefreshClick( oSender ) CLASS TFormFacturasEDU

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
   ::oDBBrowse2:SetFocus()
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxMesEjercicioChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturasEDU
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
            Wait_Off()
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
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormFacturasEDU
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
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormFacturasEDU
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
METHOD BrwDetalleCheckState( oSender ) CLASS TFormFacturasEDU
   IF oSender:nLen>0
      IF ! ::oBV_MenuLeft:lEnabled
         ::oBV_MenuLeft:lEnabled:= .T.
      ENDIF
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CopyFolioFactura() CLASS TFormFacturasEDU

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:folio_factura )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyUUID() CLASS TFormFacturasEDU

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:uuid )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CopyRFC() CLASS TFormFacturasEDU

   WITH OBJECT TClipBoard():Create( Self )
      IF :Open()
         :Empty()
         :SetText( ::oSQLHistorico:rfc_cliente )
      ENDIF
      :Destroy()
   END

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearComplementoPago() CLASS TFormFacturasEDU

  ::AddFacturaPagos(444)

RETURN NIL

//------------------------------------------------------------------------------
METHOD DBBrowse2RClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturasEDU

   oSender:Showpopupmenu( ::oPM_BrowseMain, nCol, nRow )

RETURN Nil

//------------------------------------------------------------------------------
