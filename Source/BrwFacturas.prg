/*
 * Proyecto: SoftAdmin
 * Fichero: AbmFacturas.prg
 * Descripción:
 * Autor:
 * Fecha: 23/11/2009
 */

#include "Xailer.ch"
#include "fileio.ch"

CLASS TFormFacturas FROM TForm

   COMPONENT oSQLFacturas
   COMPONENT oSQLClientes
   COMPONENT oSQLItems
   COMPONENT oSQLDetalleMain
   COMPONENT oSQLEmpresas
   COMPONENT oSQLDetalle

   COMPONENT oPanel1
   COMPONENT oBrwFacturas
   COMPONENT oToolBar
   COMPONENT oBrwDetalleMain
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
   COMPONENT oLabel60
   COMPONENT oLabelEx1
   COMPONENT oLabel76
   COMPONENT oLabel77
   COMPONENT oLabel80
   COMPONENT oLabel79
   COMPONENT oLabel81
   COMPONENT oLabel78
   COMPONENT oLabel82
   COMPONENT oLabel83
   COMPONENT oLabel94
   COMPONENT oLabel93
   COMPONENT oLabel95
   COMPONENT oLabel96
   COMPONENT oLabel98
   COMPONENT oLabel97
   COMPONENT oLabel84
   COMPONENT oLabel85
   COMPONENT oLabel86
   COMPONENT oLabel87
   COMPONENT oLabel88
   COMPONENT oLabel89
   COMPONENT oLabel90
   COMPONENT oLabel91
   COMPONENT oLabel92
   COMPONENT oLabel100
   COMPONENT oLabel101
   COMPONENT oLabel103
   COMPONENT oLabel122
   COMPONENT oLabel111
   COMPONENT oLabel113
   COMPONENT oLabel104
   COMPONENT oLabel105
   COMPONENT oLabel131
   COMPONENT oLabel132
   COMPONENT oLabel133
   COMPONENT oLabel134
   COMPONENT oLabel143
   COMPONENT oLabel141
   COMPONENT oLabel139
   COMPONENT oLabel140
   COMPONENT oLabel144
   COMPONENT oLabel145

   COMPONENT oNombre
   COMPONENT oCalle
   COMPONENT oColonia
   COMPONENT oMunicipio
   COMPONENT oLocalidad
   COMPONENT oBevel1
   COMPONENT oBrwDetalle
   COMPONENT oEstado
   COMPONENT oLBDescripcion
   COMPONENT oNomina
   COMPONENT oBtnVehiculo
   COMPONENT oSQLReglones
   COMPONENT oTabMeses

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

   COMPONENT oME_Actual
   COMPONENT oME_Comprado
   COMPONENT oFolderPage2
   COMPONENT oBV_Head
   COMPONENT oBV_Totales
   COMPONENT oBV_MenuBotones
   COMPONENT oNE_Sumatoria
   COMPONENT oNE_PorCienDescto
   COMPONENT oNE_ImporteDescuento
   COMPONENT oNE_SubDescuento
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_ImporteISH
   COMPONENT oNE_TotalGeneral
   COMPONENT oBevel8
   COMPONENT oNE_SubIVA
   COMPONENT oNE_SubISH
   COMPONENT oNE_PorCienISH
   COMPONENT oSP_DatosCliente
   COMPONENT oBV_Adorno1
   COMPONENT oNE_FolioFactura
   COMPONENT oED_FechaFactura
   COMPONENT oNE_HoraFactura
   COMPONENT oCbxTipoFactura
   COMPONENT oED_RFC
   COMPONENT oCbxMetodoPago
   COMPONENT oCbxFormaPago
   COMPONENT oLB_IVA
   COMPONENT oED_IVA
   COMPONENT oED_Descuento
   COMPONENT oED_DiasCredito
   COMPONENT oNE_FechaPago
   COMPONENT oNE_CuentaPago
   COMPONENT oED_NumParcial
   COMPONENT oED_TotalParcial
   COMPONENT oBV_Escuelas
   COMPONENT oBevel12
   COMPONENT oBV_Timbrado
   COMPONENT oLB_MsgBottom
   COMPONENT oNE_ClaveCliente
   COMPONENT oGB_Aceptar
   COMPONENT oGB_Cancelar
   COMPONENT oNE_PrecioCliente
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
   COMPONENT oNE_NumExt
   COMPONENT oBV_SiaPedidos
   COMPONENT oED_FolioVenta
   COMPONENT oED_FechaVenta
   COMPONENT oBrwDetalleColumn3
   COMPONENT oLabel128
   COMPONENT oCbxTipoConsumo
   COMPONENT oNE_TotalVenta
   COMPONENT oLB_Notificaciones
   COMPONENT oLB_DescripItem
   COMPONENT oBV_Browses
   COMPONENT oSplitter4
   COMPONENT oBV_UUIDMain
   COMPONENT oNE_FolioFiscal
   COMPONENT oNE_FechaEmision
   COMPONENT oNE_FechaTimbrado
   COMPONENT oNE_SelloSAT
   COMPONENT oNE_MetodoPago
   COMPONENT oED_CuentaPago
   COMPONENT oDBEdit2
   COMPONENT oBrwDetalleMainColumn2
   COMPONENT oBV_StatusTimbrado
   COMPONENT oLB_StatusTimbrado
   COMPONENT oBevel13
   COMPONENT oCbxEjercicio
   COMPONENT oLB_Sucursal
   COMPONENT oCbxCajas
   COMPONENT oED_CondicionPago
   COMPONENT oNE_CondicionesDePago
   COMPONENT oChkRetenerIVA
   COMPONENT oBrwDetalleMainColumn5
   COMPONENT oChkRetenerISR
   COMPONENT oBrwDetalleColumn6
   COMPONENT oBtnCambiarFecha
   COMPONENT oAdsDataSource1
   COMPONENT oBevel14
   COMPONENT oBtnImportarDeOregano
   COMPONENT oLabel146
   COMPONENT oNE_ImportePropina
   COMPONENT oLabel112
   COMPONENT oCbxTipoDeIva
   COMPONENT oBtnImportarVenta
   COMPONENT oBtnImportarDeSQLite
   COMPONENT oSQLiteDS
   COMPONENT oGroupBox1
   COMPONENT oCheckbox1
   COMPONENT oCheckbox2
   COMPONENT oCheckbox3
   COMPONENT oLabel147
   COMPONENT oBV_BotonesItems
   COMPONENT oBtnAddItem
   COMPONENT oBtnEditItem
   COMPONENT oBtnDelItem
   COMPONENT oBtnNotasItem
   COMPONENT oBtnObservacion
   COMPONENT oBtnComplementoINE
   COMPONENT oLabel148
   COMPONENT oMEMO_Correos

   DATA lAddChg, lClosed, lRfcOk, lEditarFactura, lExisteVenta  INIT .F.
   DATA aNotas, aRemisiones, aCuartos, aCajas INIT {}
   DATA cID_Cliente, nDevice, aTerminales, nSumaDeIVA, cType_Customer

   METHOD GrabarDetalle( aData )

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BrwFacturasCreate( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD FormShow( oSender )
   METHOD AddFactura( oSender )
   METHOD EditarFactura( oSender )

   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD EditDiasCreditoExit( oSender, oNextCtl )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD TabMesesChange( oSender, nIndex, nFromTab )
   METHOD EditRecord()
   METHOD CerrarFacturas( oSender )
   METHOD ModFiltraFacturas( oSender )
   METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwFacturasChange( oSender, lBookMarkChanged )
   METHOD BrwFacturasColumn1GetData( oSender, @Value, @nImage )
   METHOD ImprimirFactura( oSender )
   METHOD ImprimirFormato( oSender )
   METHOD Timbrar_XML( oSender )
   METHOD Cancelar_CFDI( oSender )
   METHOD Cancelar_Folio()
   METHOD CalculaLinea( nLinea, lRefresh )
   METHOD CalculaTotal( lRefreshBrowse, lGetDto )
   METHOD Generar_PDF( oSender )
   METHOD VerArchivoXML( oSender )
   METHOD BVTimbradoClick( oSender )
   METHOD OpenFolderPDF( oSender )
   METHOD OPenFolderXML( oSender )
   METHOD SendEmail( oSender )
   METHOD Generar_PDF( oSender )
   METHOD BrwFacturasColumn2GetData( oSender, @Value, @nImage )

   METHOD ReCalcularIVA( oSender )
   METHOD BtnCheckBoxClick( oSender )
   METHOD GB_CancelarClick( oSender )
   METHOD BV_SiaPedidosCheckState( oSender )
   METHOD TabCtrlKeyDown( oSender, nKey, nFlags )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
   METHOD GB_AceptarClick( oSender )
   METHOD BV_EscuelasCheckState( oSender )
   METHOD ED_FolioVentaExit( oSender, oNextCtl )

   METHOD CbxTipoFacturaChange( oSender, nIndex, nOldIndex )
   METHOD CbxTipoFacturaExit( oSender, oNextCtl )
   METHOD BtnNotasItemClick( oSender )
   METHOD CbxEjercicioChange( oSender, nIndex, nOldIndex )

   METHOD CambiarTotales( oSender )

   METHOD SaveSalesDayOG( oSender )
   METHOD BrwFacturasRClick( oSender, nKeys, nCol, nRow )
   METHOD NE_TotalVentaExit( oSender, oNextCtl )

   METHOD ImportarTotalOG( oSender )
   METHOD ImportarVentasOG( oSender )
   METHOD GrabarDetalleOG( oSender )
   METHOD GrabarConsumoOG( oSender )
   METHOD ImportarTotalOGTouch( oSender )
   METHOD ImportarVentasOGTouch( oSender )
   METHOD GrabarDetalleOGTouch( oSender )
   METHOD GrabarConsumoOGTouch( oSender )
   METHOD BtnCambiarFechaClick( oSender )
   METHOD BtnImportarDeOreganoClick( oSender )
   METHOD BtnImportarVentaClick( oSender )
   METHOD CbxMetodoPagoExit( oSender, oNextCtl )
   METHOD BtnImportarDeSQLiteClick( oSender )
   METHOD GrabarFacturaEnOG( oSender )

   METHOD RellenaCliente( @aClientes )
   METHOD BrwFacturasColumn13GetData( oSender, @Value, @nImage )
   METHOD TesttVigencia( oSender )
   METHOD BtnNewClick( oSender )
   METHOD BtnEditClick( oSender )
   METHOD BtnEditCheckState( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnComplementoINEClick( oSender )

ENDCLASS

#include "BrwFacturas.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturas
   LOCAL nTop, nLeft, nWidth, nHeight, nEle, oSQLPagos, cFechaUno, cFechaDos, aFacturas, aFacs
   LOCAL dFecha, dFechaUno, dFechaDos, aMeses, nMes, nMesActual, cMes, cSQLQuery, aYears, nPos
   LOCAL cID_Caja, aCajas, nLenCajas, nn

   WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
   IF ! AppData:oSQLiteMain:Ping()
      WaitOff()
      IF !AppData:oSQLiteMain:ReConectar()
         MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
         RETURN .F.
      ENDIF
   ENDIF
   cSQLQuery:= "SELECT count(*) FROM mov_facturas WHERE " + ;
                "id_empresa='"   + AppData:cIDCompany + "' AND estatus='T'"
   ::oME_Comprado:Value:= AppData:oSQLiteMain:QueryValue( cSQLQuery )
   DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )

   aMeses := { "Enero", ;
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

   ::oLB_Sucursal:cText := Application:oMainForm:oLBExEmpresa:cText

   aYears:= {}
   cSQLQuery := "SELECT fecha_factura FROM mov_facturas " + ;
                "WHERE id_empresa='" + AppData:cIDCompany + "' ORDER BY fecha_factura,folio_factura"
   aFacturas := AppData:oSQLiteMain:QueryArray( cSQLQuery )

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

   dFechaUno:= BoM( Date() )
   dFechaDos:= EoM( Date() )
   cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
   cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )

   WITH OBJECT ::oSQLEmpresas
      :oDataSource:= AppData:oSQLiteMain
      :cSelect:= "SELECT * FROM empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END
   WITH OBJECT ::oSQLItems
      :oDataSource := AppData:oSQLiteMain
      :cSelect    := "SELECT * FROM articulos WHERE 0"
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir archivo de articulos", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END                       // 173-2056
   WITH OBJECT ::oSQLFacturas
      :oDataSource := AppData:oSQLiteMain
      :cSelect:= "SELECT master.*,catclien.* FROM mov_facturas AS master " + ;
                 "INNER JOIN clientes catclien ON master.id_cliente=catclien.id_cliente" + ;
                 " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
                 " AND master.fecha_factura>='" + cFechaUno + "'" + ;
                 " AND master.fecha_factura<='" + cFechaDos + "'" + ;
                 " ORDER BY master.fecha_factura,master.folio_factura"
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir el archivo de facturas" + hb_eol() + ;
            :cLastError, ;
            "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oSQLiteMain
      :cSelect    := "SELECT * FROM det_facturas WHERE 0 ORDER BY id_empresa,folio_factura"
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
            :cLastError, "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END
   WITH OBJECT ::oSQLDetalleMain
      :oDataSource := AppData:oSQLiteMain
      :cSelect:= "SELECT FROM det_facturas WHERE '0'"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         :Close()
      ENDIF
   END WITH
   WITH OBJECT ::oSQLClientes
      :oDataSource := AppData:oSQLiteMain
      :cSelect    := "SELECT * FROM clientes ORDER BY id_cliente"
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         MsgStop( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END
   WaitOff()
   WITH OBJECT ::oCbxMetodoPago
        :aItems := { "01 Efectivo", ;                             // 01
                     "02 Cheque nominativo", ;                    // 02
                     "03 Transferencia electrónica de fondos", ;  // 03
                     "04 Tarjeta de Crédito", ;                   // 04
                     "05 Monedero Electrónico", ;                 // 05
                     "06 Dinero Electrónico", ;                   // 06
                     "08 Vales de despensa", ;                    // 08
                     "28 Tarjeta de Débito", ;                    // 28
                     "29 Tarjeta de Servicio", ;                  // 29
                     "99 Otros" }                                 // 99
      :aItemsBound := { "01", ;
                        "02", ;
                        "03", ;
                        "04", ;
                        "05", ;
                        "06", ;
                        "08", ;
                        "28", ;
                        "29", ;
                        "99" }
   END WITH
   WITH OBJECT ::oCbxTipoFactura
      :aItems     := { "Oregano Touch", ;
                       "Oregano Gourmet", ;
                       "Normal directa" }
      :aItemsBound := { "Oregano Touch", ;
                        "Oregano Gourmet", ;
                        "Normal directa" }
   END WITH
   WITH OBJECT ::oCbxFormaPago
      :aItems:= { "Pago en una sola exhibición", "Parcialidades" }
      :aItemsBound:= { "Pago en una sola exhibición", "Parcialidades" }
   END WITH
   WITH OBJECT ::oCbxTipoConsumo
      :aItems:= { "Consumo", "Detallado" }
      :aItemsBound:= { "Consumo", "Detallado" }
   END WITH
   WITH OBJECT ::oCbxTipoDeIva
        :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
   END WITH
   WaitOff()
   IF ::oSQLEmpresas:NIF == "MACI6811069T8"
      ::oCbxMetodoPago:nIndex:= 1
      ::oCbxMetodoPago:lEnabled:= .F.
      ::oCbxTipoConsumo:nIndex:= 1
      ::oCbxTipoConsumo:lEnabled:= .F.
   ENDIF
   ::oTabCtrl:nIndex := 1
   ::oFolderPage2:lEnabled  := .F.
   ::oBV_Escuelas:lEnabled  := .F.
   ::oBV_SiaPedidos:lEnabled := .F.
   ::oBtnImportarVenta:lEnabled := .F.
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   nMesActual := Month( Date() )
   FOR nMes := 1 TO nMesActual
      ::oTabMeses:AddItem( aMeses[ nMes ] )
   NEXT nMes
   IF ::oSQLEmpresas:NIF!="MACI6811069T8"
      ::oBrwFacturas:aCols[3]:hide()
   ENDIF
   ::oTabMeses:nIndex := nMesActual
   ::oNE_ImportePropina:Value:= 0
   ::nDevice := 1
   ::oED_FechaFactura:SetFocus()

RETURN NIL

//-----------------------------------------------------------------------------
METHOD BrwFacturasCreate( oSender ) CLASS TFormFacturas
   oSender:oDataSet := ::oSqlFacturas
RETURN NIL

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormFacturas

   ::oSQLFacturas:Close()
   ::oSQLDetalle:Close()
   ::oSQLEmpresas:Close()
   ::oParent:oReBar1:Show()

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturas
   LOCAL cSQLQuery,aCajas,cID_Caja, nn, nLenCajas

   IF ::oSQLEmpresas:tipo_factura == "Oregano Gourmet"
      WaitOn( "Accesando a las ventas de OREGANO-GOURMET","Conectandose...", "Recuperando_48" )
      IF ! ChkConnection( Self )
         WaitOff()
         RETURN .F.
      ENDIF
      aCajas:= {}
      cSQLQuery := "SELECT * FROM terminal"
      IF ! ADSRunSQL( "cajas", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         WaitOff()
         MsgStop( "NO EXISTEN CAJAS DEFINIDAS EN OREGANO-GOURMET.., POR FAVOR VERIFIQUE", "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      DBSelectArea("cajas");DBGoTop()
      DO WHILE !Eof()
         AAdd( aCajas, {cajas->ID,cajas->DESCRIP} )
         cajas->( DBSkip() )
      ENDDO
      WaitOff()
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
         IF ::oSQLEmpresas:NIF == "MACI6811069T8"
            IF Upper(GetComputerName())="PEDIDOSB1-PC"
               ::oCbxCajas:nIndex:= 2
            ELSE
               ::oCbxCajas:nIndex:= 1
            ENDIF
         ELSE
            ::oCbxCajas:nIndex:= 1
         ENDIF
      ENDIF
      WaitOff()
   ENDIF
   ::oBrwFacturas:GoBottom()
   ::oBrwFacturas:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturas

   ::EditarFactura()

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddFactura( oSender ) CLASS TFormFacturas
  LOCAL aButtons, cTipoFactura

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
  IF ! AppData:oSQLiteMain:Ping()
     WaitOff()
     IF !AppData:oSQLiteMain:ReConectar()
        MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
        RETURN .F.
     ENDIF
  ENDIF
   IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
      WaitOff()
      MsgStop( "Limite de folios CFDI Asignados" )
      RETURN .F.
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oSQLiteMain
      :cSelect:= "SELECT * FROM det_facturas WHERE 0 ORDER BY id_empresa,folio_factura"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         WaitOff()
         :Close()
         RETURN NIL
      ENDIF
   END
   IF ::oSQLEmpresas:tipo_factura == "Oregano Gourmet"
      IF ! ChkConnection( Self )
         WaitOff()
         RETURN .F.
      ENDIF
   ENDIF
   IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Cancel()
   ENDIF

   ::lEditarFactura := .F.
   ::oToolBar:lEnabled := .F.
   ::oTabCtrl:nIndex := 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.
   ::oFolderPage2:SetFocus()
   ::oBV_Head:lEnabled    := .T.
   ::oBtnAddItem:lEnabled := .T.
   ::oBtnEditItem:lEnabled := .F.
   ::oBtnDelItem:lEnabled := .T.
   ::oBtnCheckBox:lPushed := .F.
   ::oBV_SiaPedidos:lEnabled := .F.
   ::oBtnImportarVenta:lEnabled:= .F.
   ::oFolderPage2:Show()
   ::oBV_BotonesItems:lEnabled:= .F.
   ::lExisteVenta:= .F.
   ::lAddChg := .T.

   ::oNE_FolioFactura:Value := ::oSQLEmpresas:fol_facturas + 1
   ::oNE_HoraFactura:Value := Time()

   ::oED_IVA:Value := ::oSQLEmpresas:iva
   ::oLB_IVA:cText := AllTrim( Str( ::oSQLEmpresas:iva, 5, 2 ) ) + "% I.V.A."

   ::oSQLFacturas:AddNew()
   ::oSQLFacturas:ID_EMPRESA   := AppData:cIDCompany
   ::oSQLFacturas:FECHA_FACTURA := Date()
   ::oSQLFacturas:FECHA_VENTA  := Date()
   ::oSQLFacturas:HORA_FACTURA := Time()
   ::oSQLFacturas:ESTATUS      := "P"
   ::oSQLFacturas:VIGENTE      := "N"
   ::oSQLFacturas:SEND_EMAIL   := "N"
   ::oSQLFacturas:CONDICIONES_PAGO := "CONTADO"
   ::oSQLFacturas:IVA_PORCIENTO := ::oSQLEmpresas:iva

   IF ::oSQLEmpresas:tipo_factura != NIL
      ::oSQLFacturas:tipo_factura := ::oSQLEmpresas:tipo_factura
   ENDIF
   IF ::oSQLEmpresas:metodo_pago != NIL
      ::oSQLFacturas:metodo_pago:= ::oSQLEmpresas:metodo_pago
      ::oCbxMetodoPago:Value:= ::oSQLEmpresas:metodo_pago
   ENDIF
   WaitOff()

   ::oNE_Sumatoria:Value   := 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value := 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_SubIVA:Value      := 0
   ::oNE_ImporteISH:Value  := 0
   ::oNE_SubISH:Value      := 0
   ::oNE_TotalGeneral:Value := 0
   ::cID_Cliente:= ""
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

   ::oED_FechaFactura:Refresh()
   ::oCbxTipoFactura:SetFocus()
   ::oED_RFC:SetFocus()

   IF ::oSQLEmpresas:NIF == "MACI6811069T8"
      IF Upper( GetComputerName() )== "CAJAB1-PC" .OR. ;
         Upper( GetComputerName() )== "OFICINA-PC"
         ::oBV_BotonesItems:lEnabled:= .T.
      ENDIF
   ELSE
      ::oBV_BotonesItems:lEnabled:= .T.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormFacturas
   LOCAL aDetalle, nSubTotal, nIVA, nTotal, nImporteIVA, lTieneIVA, lMasIVA, nPerIVA
   LOCAL cSQLQuery, aSQLQuery, aClientes, nLenItems

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
  IF ! AppData:oSQLiteMain:Ping()
     WaitOff()
     IF !AppData:oSQLiteMain:ReConectar()
        MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
        RETURN .F.
     ENDIF
  ENDIF
   IF !::oBrwFacturas:nRowSel > 0
      RETURN .F.
   ENDIF
   ::oToolBar:lEnabled := .F.
   IF !Empty( AllTrim( ::oSQLFacturas:ID_CLIENTE ) )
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
                   "FROM clientes " + ;
                   "WHERE nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + ;
                   "' AND id_cliente='" + AllTrim( ::oSQLFacturas:ID_CLIENTE ) + "'"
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
         "pais " + ;                // 13
         "FROM clientes WHERE nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
   ENDIF
   aClientes := AppData:oSQLiteMain:QueryArray( cSQLQuery )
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
      ::oNE_CodeCliente:Value  := aClientes[ 1, 2 ]
      ::oNE_NombreCliente:Value := aClientes[ 1, 3 ]
      ::oNE_Domicilio:Value := AllTrim( aClientes[ 1, 4 ] ) + "  " + AllTrim( aClientes[ 1, 5 ] ) + " " + AllTrim( aClientes[ 1, 6 ] )
      ::oNE_Colonia:Value  := AllTrim( aClientes[ 1, 7 ] )
      ::oNE_CP:Value := aClientes[ 1, 8 ]
      ::oNE_Localidad:Value := AllTrim( aClientes[ 1, 9 ] ) + " " + AllTrim( aClientes[ 1, 10 ] ) + " " + AllTrim( aClientes[ 1, 11 ] )
      ::oNE_Estado:Value := AllTrim( aClientes[ 1, 11 ] )
      ::oNE_Pais:Value := AllTrim( aClientes[ 1, 13 ] )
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
   ::oLB_IVA:cText := AllTrim( Str( ::oSQLEmpresas:iva, 5, 2 ) ) + "% I.V.A."
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oSQLiteMain
      :cSelect    := "SELECT detalle.*,items.nombre_item " + ;
         "FROM det_facturas AS detalle " + ;
         "LEFT JOIN articulos AS items ON detalle.id_item = items.id_item " + ;
         "WHERE detalle.id_empresa='"  + ::oSQLFacturas:id_empresa + "'" + ;
         " AND detalle.folio_factura='" + ::oSQLFacturas:folio_factura + "' ORDER BY id_empresa,folio_factura"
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
   IF ( ::oSQLFacturas:PRECIO_CLIENTE != NIL ) .OR. !Empty( ::oSQLFacturas:PRECIO_CLIENTE )
      ::oNE_PrecioCliente:Value := ::oSQLFacturas:PRECIO_CLIENTE
   ELSE
      ::oNE_PrecioCliente:Value := "1"
   ENDIF
   ::oTabCtrl:nIndex := 2
   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.
   ::CbxTipoFacturaChange( ::oCbxTipoFactura )
   ::oFolderPage2:Show()
   IF ::oSQLFacturas:UUID == NIL .OR. Empty( ::oSQLFacturas:UUID )
      IF ! ::oSQLFacturas:lOnEdit()
         ::oSQLFacturas:Edit()
         ::oChkRetenerIVA:value := ::oSQLFacturas:retener_iva
         ::oChkRetenerISR:value := ::oSQLFacturas:retener_isr
      ENDIF
      IF ::oBrwDetalle:nLen == 0
         ::oBV_SiaPedidos:lEnabled := .T.
         ::oCbxTipoConsumo:lEnabled := .T.
         ::oED_FechaVenta:lEnabled := .T.
         ::oED_FolioVenta:lEnabled := .T.
         ::oBtnImportarVenta:lEnabled := .T.
      ENDIF
      ::oBV_Head:lEnabled := .T.
      ::oChkRetenerIVA:Value := ::oSQLFacturas:retener_iva
      ::oED_RFC:SetFocus()
   ELSE
      ::oBtnImportarVenta:lEnabled:= .F.
      ::oBV_Head:lEnabled := .F.
      ::oBtnAddItem:lEnabled := .F.
      ::oBtnEditItem:lEnabled := .F.
      ::oBtnDelItem:lEnabled := .T.
      ::oLB_StatusTimbrado:cText := "Factura Timbrada"
      ::CalculaTotal(.F.)
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD ModFiltraFacturas( oSender ) CLASS TFormFacturas
   LOCAL cSQLQuery, nLenTab, lOkPress, dFechaInicial, dFechaFinal, cIDCliente
   LOCAL cFechaUno, cFechaDos, cRFCliente,cFolioFactura

   nLenTab := Len( ::oTabMeses:aItems )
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
   ::oTabMeses:AddItem( "Facturas Filtradas" )
   ::oTabMeses:nIndex := nLenTab + 1
   cSQLQuery:= ""
   IF !Empty(dFechaInicial) .and. !Empty(dFechaFinal)
      cSQLQuery:= "SELECT master.*,catclien.* FROM mov_facturas AS master " + ;
                  "LEFT JOIN clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                  "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                  "master.fecha_factura>='" + DToS(dFechaInicial) + "' AND " + ;
                  "master.fecha_factura<='" + DToS(dFechaFinal) + "' " + ;
                  "ORDER BY master.folio_factura"
      IF !Empty(cRFCliente)
         cSQLQuery:= "SELECT master.*,catclien.* FROM mov_facturas AS master " + ;
                    "LEFT JOIN clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                    "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                    "master.fecha_factura>='" + DToS(dFechaInicial) + "' AND " + ;
                    "master.fecha_factura<='" + DToS(dFechaFinal) + "' AND " + ;
                    "master.rfc_cliente='" + cRFCliente + "'" + ;
                    "ORDER BY master.folio_factura"
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT master.*,catclien.* FROM mov_facturas AS master " + ;
                        "LEFT JOIN clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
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
         cSQLQuery:= "SELECT master.*,catclien.* FROM mov_facturas AS master " + ;
                     "LEFT JOIN clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                     "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                     "master.rfc_cliente='" + cRFCliente + "' " + ;
                     "ORDER BY master.folio_factura"
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT master.*,catclien.* FROM mov_facturas AS master " + ;
                        "LEFT JOIN clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                        "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                        "master.rfc_cliente='" + cRFCliente + "' AND " + ;
                        "master.folio_factura='" + cFolioFactura + "'"
         ENDIF
      ELSE
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT master.*,catclien.* FROM mov_facturas AS master " + ;
                       "LEFT JOIN clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                       "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                       "master.folio_factura='" + cFolioFactura + "'"
         ENDIF
      ENDIF
   ENDIF
   IF !Empty(AllTrim(cSQLQuery))
        WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
        IF ! AppData:oSQLiteMain:Ping()
           WaitOff()
           IF !AppData:oSQLiteMain:ReConectar()
              MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
              RETURN .F.
           ENDIF
        ENDIF
      WITH OBJECT ::oSQLFacturas
         :oDataSource:= AppData:oSQLiteMain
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
      ::oSQLFacturas:Refresh()
      ::oBrwFacturas:Refresh()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturas

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
  IF ! AppData:oSQLiteMain:Ping()
     WaitOff()
     IF !AppData:oSQLiteMain:ReConectar()
        MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
        RETURN .F.
     ENDIF
  ENDIF
  WaitOff()
   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT THlpClientes():New( Self )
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
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturas
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  IF ! AppData:oSQLiteMain:Ping()
      MsgStop( "LA CONEXION CON EL SERVIDOR SE PERDIO..(MySQL)", "SoftAdmin" )
      RETURN .F.
  ENDIF
  aClientes:= {}
  IF ( oNextCtl == ::oCbxFormaPago  ) .OR. ;
     ( oNextCtl == ::oGB_Aceptar    ) .OR. ;
     ( oNextCtl == ::oCbxMetodoPago ) .OR. ;
     ( oNextCtl == ::oCbxTipoConsumo ) .OR. ;
     ( oNextCtl == ::oED_FechaVenta ) .OR. ;
     ( oNextCtl == ::oED_FolioVenta ) .OR. ;
     ( oNextCtl == ::oNE_TotalVenta ) .OR. ;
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
                      "pais " + ;                // 13
                      "FROM clientes WHERE " + ;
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
                    "pais "    + ;             // 13
                    "FROM clientes " + ;
                    "WHERE nif='"  + oSender:value + "'"
     ENDIF
     aClientes:= AppData:oSQLiteMain:QueryArray( cSQLQuery )
     IF aClientes==NIL
        WITH OBJECT THlpClientes():New(Self)
             IF !Empty( AllTrim(::oED_RFC:Value) )
                :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
             ENDIF
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::cID_Cliente := :cID_Cliente
                ::oNE_ClaveCliente:Value :=  :cID_Cliente
                ::oNE_PrecioCliente:Value:= :cPrecioVenta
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
                            "pais "    + ;             // 13
                            "FROM clientes WHERE "+;
                            "nif='"  + oSender:value + "' AND "+;
                            "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
                aClientes:= AppData:oSQLiteMain:QueryArray( cSQLQuery )
                ::RellenaCliente( @aClientes )
                ::lRfcOk:= .T.
                oSender:lFocused:= .F.
                oSender:Refresh()
                ::oED_FolioVenta:SetFocus(.T.)
                RETURN .T.
             ENDIF
         END WITH
     ELSE
        IF Len(aClientes)=0
           WITH OBJECT THlpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RFC:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                ENDIF
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveCliente:Value :=  :cID_Cliente
                   ::oNE_PrecioCliente:Value:= :cPrecioVenta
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
                               "pais "    + ;             // 13
                               "FROM clientes WHERE "+;
                               "nif='"  + oSender:value + "' AND "+;
                               "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
                   aClientes:= AppData:oSQLiteMain:QueryArray( cSQLQuery )
                   ::RellenaCliente( @aClientes )
                   ::lRfcOk:= .T.
                   oSender:lFocused:= .F.
                   oSender:Refresh()
                   ::oED_FolioVenta:SetFocus(.T.)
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
              ::oED_FolioVenta:SetFocus(.T.)
              RETURN .T.
           ELSE
              WITH OBJECT THlpClientes():New(Self)
                   IF !Empty( AllTrim(::oED_RFC:Value) )
                      :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                   ENDIF
                   :ShowModal()
                   IF :nModalResult == mrOK
                      oSender:Value:= :cRFC_Cliente
                      ::cID_Cliente := :cID_Cliente
                      ::oNE_ClaveCliente:Value :=  :cID_Cliente
                      ::oNE_PrecioCliente:Value:= :cPrecioVenta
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
                                  "pais "    + ;             // 13
                                  "FROM clientes WHERE "+;
                                  "nif='"  + oSender:value + "' AND "+;
                                  "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
                      aClientes:= AppData:oSQLiteMain:QueryArray( cSQLQuery )
                      ::RellenaCliente( @aClientes )
                      ::lRfcOk:= .T.
                      oSender:lFocused:= .F.
                      oSender:Refresh()
                      ::oED_FolioVenta:SetFocus(.T.)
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
     IF (::oNE_PrecioCliente:Value== NIL) .OR. Empty(::oNE_PrecioCliente:Value)
          ::oNE_PrecioCliente:Valuea:= "1"
     ENDIF
  ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD RellenaCliente(aClientes) CLASS TFormFacturas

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
  ::oNE_CodeCliente:Value:= aClientes[1,1]
  ::oNE_NombreCliente:Value:= aClientes[1,3]
  ::oNE_Domicilio:Value:= AllTrim( aClientes[1,4] )
  ::oNE_NumExt:Value:= AllTrim( aClientes[1,5] ) + " " + AllTrim( aClientes[1,6] )
  ::oNE_Colonia:Value:= AllTrim( aClientes[1,7] )
  ::oNE_CP:Value:= aClientes[1,8]
  ::oNE_Localidad:Value:= AllTrim( aClientes[1,9] )
  ::oNE_Municipio:Value:= AllTrim( aClientes[1,10] )
  ::oNE_Estado:Value:= AllTrim( aClientes[1,11] )
  ::oNE_Pais:value:= AllTrim( aClientes[1,13] )
  ::lRfcOk:= .T.
  // ::cID_Cliente:= aClientes[1,1]
  // ::oNE_ClaveCliente:Value := aClientes[1,1]
  // ::oNE_PrecioCliente:Value:= aClientes[1,12]

  RETURN .T.

//------------------------------------------------------------------------------
METHOD EditDiasCreditoExit( oSender, oNextCtl ) CLASS TFormFacturas

   IF oSender:value > 0
      ::oNE_FechaPago:Value := ::oDateFactura:Value + oSender:value
   ELSE
      ::oNE_FechaPago:Value := ""
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormFacturas

   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   IF nIndex == 1
      ::oFolderPage2:lEnabled:= .F.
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
METHOD TabMesesChange( oSender, nIndex, nFromTab ) CLASS TFormFacturas
   LOCAL cMes, dFecha, oTab, dFechaUno, dFechaDos, cFechaUno, cFechaDos, aTabs

   WaitOn( "Filtrando datos.. un momento", "Conectando.." )
   dFecha := CToD( "01/" + StrZero( nIndex, 2 ) + "/" + ::oCbxEjercicio:cText  )

   dFechaUno := BoM( dFecha )
   dFechaDos := EoM( dFecha )

   cFechaUno := StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
   cFechaDos := StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )

   WITH OBJECT ::oSQLFacturas
      :oDataSource := AppData:oSQLiteMain
      :cSelect    := "SELECT master.*,catclien.* FROM mov_facturas AS master " + ;
         "LEFT JOIN clientes catclien ON master.id_cliente=catclien.id_cliente" + ;
         " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
         " AND master.fecha_factura>='" + cFechaUno + "'" + ;
         " AND master.fecha_factura<='" + cFechaDos + "'" + ;
         " ORDER BY master.folio_factura"
      :Close()
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            MsgStop( "ERROR: No es posible abrir el archivo de Facturas", "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      ENDIF
   END
   ::oSQLFacturas:Refresh()
   ::oSQLFacturas:GoBottom()
   WaitOff()
   ::oBrwFacturas:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD EditRecord() CLASS TFormFacturas
RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormFacturas
   ::Close()
RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormFacturas
   LOCAL aLine, nSubTotal, nIVA, nTotal, nLenAlumnos, cUnidad, nDescuento
   LOCAL nSubTotalReglon, nDescuentoReglon, nTotalReglon, nLenNotas, nImporteIVA
   LOCAL cMarca, cDepto, nSuma, lSuma, lTieneNomina, nImpuestoNom, aData

   aData := ::oBrwDetalle:aArrayData
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oSQLiteMain
      :cSelect    := "SELECT * FROM det_facturas " + ;
                     "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                     "folio_factura='"    + ::oSQLFacturas:folio_factura + "' ORDER BY folio_factura"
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
   IF ::oSQLEmpresas:iva > 0
      nIVA := 1 + ( ::oSQLEmpresas:iva / 100 )
   ELSE
      nIVA := 0
   ENDIF
   WITH OBJECT ::oSQLDetalle
      IF :RecCount() > 0
         AppData:oSQLiteMain:Execute( "DELETE FROM det_facturas " + ;
            "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
            "WHERE folio_factura='" + ::oSQLFacturas:folio_factura + "'" )
         ::oSQLDetalle:Refresh()
      ENDIF
      IF aData != NIL
         FOR EACH aLine IN aData
            IF aLine[ 4 ] > 0
               cUnidad := AppData:oSQLiteMain:QueryValue( "SELECT uni_entrada FROM articulos WHERE id_item='" + AllTrim( aLine[ 1 ] ) + "'"  )
               ::oSQLDetalle:AddNew()
               ::oSQLDetalle:id_empresa   := ::oSQLFacturas:id_empresa
               ::oSQLDetalle:folio_factura := ::oSQLFacturas:folio_factura
               ::oSQLDetalle:fecha_factura := ::oSQLFacturas:fecha_factura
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
               ::oSQLDetalle:iva      := nImporteIVA
               ::oSQLDetalle:total    := nTotalReglon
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
   WITH OBJECT ::oSQLFacturas
      IF nIVA > 0
         nSubTotal  := nTotal / nIVA
         nImporteIVA := nTotal - nSubTotal
      ELSE
         nImporteIVA := 0
      ENDIF
      :Edit()
      :SUBTOTAL := nSubTotal
      :IVA     := nIVA
      :TOTAL   := nTotal
      :Update()
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasChange( oSender, lBookMarkChanged ) CLASS TFormFacturas
   LOCAL cSQLQuery, aPagos, nn, nLenPagos

   aPagos:= { "01 Efectivo", ;                             // 01
              "02 Cheque nominativo", ;                    // 02
              "03 Transferencia electrónica de fondos", ;  // 03
              "04 Tarjeta de Crédito", ;                   // 04
              "05 Monedero Electrónico", ;                 // 05
              "06 Dinero Electrónico", ;                   // 06
              "08 Vales de despensa", ;                    // 08
              "28 Tarjeta de Débito", ;                    // 28
              "29 Tarjeta de Servicio", ;                  // 29
              "99 Otros" }                                 // 99
   nLenPagos:= Len(aPagos)
   IF lBookMarkChanged
      IF ::oBrwFacturas:nLen>0
         cSQLQuery := "SELECT detalle.*,items.nombre_item " + ;
                      "FROM det_facturas AS detalle " + ;
                      "LEFT JOIN articulos AS items ON detalle.id_item = items.id_item " + ;
                      "WHERE detalle.id_empresa='"  + ::oSQLFacturas:id_empresa + "'" + ;
                      " AND detalle.folio_factura='" + ::oSQLFacturas:folio_factura + "'"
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
      FOR nn:= 1 TO nLenPagos
          IF Left(aPagos[nn],2)==AllTrim(::oSQLFacturas:METODO_PAGO)
             ::oNE_MetodoPago:Value:= aPagos[nn]
          ENDIF
      NEXT nn
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormFacturas

   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormFacturas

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
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormFacturas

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
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormFacturas
   LOCAL nRecNo, nSubTotal, nIva

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   ::oNE_PorCienDescto:Value := ::oSQLFacturas:DESCTO1
   ::oNE_PorCienIVA:Value   := ::oSQLFacturas:IVA_PORCIENTO
   ::oNE_PorCienISH:Value   := ::oSQLFacturas:ISH_PORCIENTO

   ::oNE_Sumatoria:Value   := 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value := 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_SubIVA:Value      := 0
   ::oNE_ImporteISH:Value  := 0
   ::oNE_SubISH:Value      := 0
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
         ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal_coniva
         ::oNE_ImporteIVA:Value += ::oSQLDetalle:iva_importe
         ::oNE_TotalGeneral:Value += ( ::oSQLDetalle:subtotal_coniva + ::oSQLDetalle:iva_importe )
         :Skip()
      ENDDO
   END WITH
   ::oNE_TotalGeneral:Value := ::oNE_Sumatoria:Value + ::oNE_ImporteIVA:Value
   IF lGrabarTotales
      IF !::oSQLFacturas:lOnEdit()
         ::oSQLFacturas:Edit()
      ENDIF
      ::oSQLFacturas:SUMATORIA := ::oNE_Sumatoria:Value
      ::oSQLFacturas:IVA       := ::oNE_ImporteIVA:Value
      ::oSQLFacturas:TOTAL     := ::oNE_TotalGeneral:Value
      ::oSQLFacturas:DESCUENTOS := ::oNE_ImporteDescuento:Value

      IF ::oSQLFacturas:lOnEdit()
         ::oSQLFacturas:Update()
      ENDIF
   ENDIF
   ::oNE_ImporteIVA:nClrPane      := IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteDescuento:nClrPane := IF( ::oNE_ImporteDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubDescuento:nClrPane    := IF( ::oNE_SubDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_PorCienIVA:nClrPane      := IF( ::oNE_PorCienIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteIVA:nClrPane      := IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubIVA:nClrPane          := IF( ::oNE_SubIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_PorCienISH:nClrPane      := IF( ::oNE_PorCienISH:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubISH:nClrPane          := IF( ::oNE_SubISH:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteISH:nClrPane      := IF( ::oNE_ImporteISH:Value > 0, clWhite, 0xEBEBEB )

   ::oNE_TotalVenta:Value := ::oSQLFacturas:TOTAL_VENTA
   ::oNE_TotalGeneral:Value:= ::oNE_TotalGeneral:Value + ::oNE_ImportePropina:Value

   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImprimirFactura( oSender ) CLASS TFormFacturas

   IF ::oBrwFacturas:nRowSel > 0
      ::ImprimirFormato( .T. )
   ENDIF

RETURN NIL

#include "pscript.ch"
//------------------------------------------------------------------------------
METHOD ImprimirFormato( lDialogo ) CLASS TFormFacturas
   LOCAL h, hXML, hNode, cMes_Anio, xVarAuxiliar, cCadenaQR, hCFDI, nn, hIndex, hFile
   LOCAL cDirXML, cFileQR, cFilePDF, cDirPdf, nLinea, nLenDetalle, oXML, oMIter, nTotalHojas
   LOCAL cID_Clave, cID_Descrip, cID_Cantidad, cID_Unidad, cID_Precio, cID_Importe, aDetalle
   LOCAL nReglon, cFileXML, cFechaFactura, nHoja, nHojas, cDescrip, cSQLQuery, nWidth

   IF ! AppData:oSQLiteMain:Ping()
      MsgStop( "LA CONEXION CON EL SERVIDOR SE PERDIO..(MySQL)", "SoftAdmin" )
      RETURN .F.
   ENDIF
   IF lDialogo = NIL
      lDialogo := .F.
   ENDIF
   WaitOn( "Imprimiendo..." )
   cFechaFactura := AllTrim( Str( Year(::oSQLFacturas:fecha_factura ) ) ) + ;
                    StrZero( Month( ::oSQLFacturas:fecha_factura ), 2 ) + ;
                    StrZero( Day( ::oSQLFacturas:fecha_factura ), 2 ) + "T" + ::oSQLFacturas:hora_factura
   hCFDI := { => }
   hCFDI[ "cfdi_subtotal" ] := ::oSQLFacturas:sumatoria
   hCFDI[ "cfdi_importe_iva" ] := ::oSQLFacturas:iva
   hCFDI[ "cfdi_descuento" ] := ::oSQLFacturas:descuentos
   hCFDI[ "cfdi_total" ] := ::oSQLFacturas:total
   hCFDI[ "cfdi_fecha" ] := cFechaFactura
   hCFDI[ "cfdi_forma_pago" ] := ::oSQLFacturas:forma_pago
   hCFDI[ "cfdi_metodo_pago" ] := ::oSQLFacturas:metodo_pago
   hCFDI[ "cfdi_condicion_pago" ] := ::oSQLFacturas:condiciones_pago
   hCFDI[ "cfdi_cuenta_pago" ] := ::oSQLFacturas:cuenta_pago

   hCFDI[ "cfdi_lugar_exp" ] := ::oSQLEmpresas:loc_expedicion
   hCFDI[ "cfdi_regimen" ] := ::oSQLEmpresas:regimen_fiscal
   hCFDI[ "cfdi_nombre_empresa" ] := ::oSQLEmpresas:nombre
   hCFDI[ "cfdi_rfc_empresa" ] := ::oSQLEmpresas:nif
   hCFDI[ "cfdi_calle_empresa" ] := ::oSQLEmpresas:calle
   hCFDI[ "cfdi_noext_empresa" ] := ::oSQLEmpresas:no_ext
   hCFDI[ "cfdi_noint_empresa" ] := ::oSQLEmpresas:no_int
   hCFDI[ "cfdi_col_empresa" ] := ::oSQLEmpresas:colonia
   hCFDI[ "cfdi_cp_empresa" ] := ::oSQLEmpresas:codpos
   hCFDI[ "cfdi_loc_empresa" ] := ::oSQLEmpresas:localidad
   hCFDI[ "cfdi_mun_empresa" ] := ::oSQLEmpresas:municipio
   hCFDI[ "cfdi_edo_empresa" ] := ::oSQLEmpresas:estado
   hCFDI[ "cfdi_pais_empresa" ] := IF( ::oSQLEmpresas:pais != NIL, ::oSQLEmpresas:pais, "MEXICO" )

   hCFDI[ "cfdi_nombre_cliente" ] := ::oSQLFacturas:nom_cliente
   hCFDI[ "cfdi_rfc_cliente" ] := ::oSQLFacturas:rfc_cliente
   hCFDI[ "cfdi_calle_cliente" ] := ::oSQLFacturas:dom_cliente
   hCFDI[ "cfdi_noext_cliente" ] := ::oSQLFacturas:num_ext_cliente
   hCFDI[ "cfdi_noint_cliente" ] := ::oSQLFacturas:num_int_cliente
   hCFDI[ "cfdi_col_cliente" ] := ::oSQLFacturas:col_cliente
   hCFDI[ "cfdi_cp_cliente" ] := ::oSQLFacturas:codpos_cliente
   hCFDI[ "cfdi_loc_cliente" ] := ::oSQLFacturas:loc_cliente
   hCFDI[ "cfdi_mun_cliente" ] := ::oSQLFacturas:mun_cliente
   hCFDI[ "cfdi_edo_cliente" ] := ::oSQLFacturas:edo_cliente
   hCFDI[ "cfdi_pais_cliente" ] := ::oSQLFacturas:pais_cliente
   hCFDI[ "cfdi_uuid" ] := ::oSQLFacturas:uuid
   hCFDI[ "cfdi_fecha_timbre" ] := ::oSQLFacturas:fecha_timbrado
   hCFDI[ "cfdi_certi_cfd" ] := ::oSQLFacturas:certificado_cfdi
   hCFDI[ "cfdi_certi_sat" ] := ::oSQLFacturas:certificado_sat
   hCFDI[ "cfdi_sello_sat" ] := ::oSQLFacturas:sello_cfdi
   hCFDI[ "cfdi_sello_cfd" ] := ::oSQLFacturas:sello_timbre
   hCFDI[ "cfdi_cadena" ] := ::oSQLFacturas:cadena_timbre
   IF ::oSQLFacturas:retener_iva
      hCFDI[ "cfdi_iva_retenido" ] := ::oSQLFacturas:iva
   ELSE
      hCFDI[ "cfdi_iva_retenido" ] := ""
   ENDIF
   IF ::oSQLFacturas:retener_isr
      hCFDI[ "cfdi_isr_retenido" ] := ::oSQLFacturas:sumatoria * 0.10
   ELSE
      hCFDI[ "cfdi_isr_retenido" ] := ""
   ENDIF

   cMes_Anio := Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMes_Anio )
   cDirPdf := SetGetDirPDF( cMes_Anio )

   cFileQR := cDirXML + "\" + ;
      AllTrim( ::oSQLEmpresas:NIF ) + ;
      AllTrim( ::oSQLFacturas:SERIE ) + ;
      AllTrim( ::oSQLFacturas:FOLIO_FACTURA ) + ".BMP"

   PSInit()
   IF lDialogo
      IF !PSPrintDialog()
         WaitOff()
         RETURN NIL
      ENDIF
   ENDIF
   PSSetFontName( "Consolas" )
   PSSetPageSize( DMPAPER_LETTER )
   PsSetUnit( APS_MILL )
   PSSetDevice( DEV_PREVIEW )
   PSBeginDoc( 0, "FACTURA ELECTRONICA NO.: " + ::oSQLFacturas:FOLIO_FACTURA )

   Head_Factura( hCFDI, Self )

   PSSetFontName( "Consolas" )
   nReglon := 0
   nTotalHojas := 1
   ::oSQLDetalleMain:GoTop()
   DO WHILE !::oSQLDetalleMain:Eof()
      ++nReglon
      nWidth := PSGetTextWidth( ::oSQLDetalleMain:nom_item )
      IF nReglon > 80
         ++nTotalHojas
         nReglon := 0
      ENDIF
      IF nWidth >= 60
         ++nReglon
         ++nReglon
      ENDIF
      ::oSQLDetalleMain:Skip()
   ENDDO

   nLinea := 64.5
   nHoja := 0
   nReglon := 0
   ::oSQLDetalleMain:GoTop()
   DO WHILE !::oSQLDetalleMain:Eof()
      ++nReglon

      IF nReglon > 80
         ++nHoja
         PSFrame( nLinea + .5, 5, nLinea + 5.5, 212, 0, APS_NONE, RGB( 201,201,201 ) )
         @ nLinea + 1,  10 TextOut "HOJA: " + Transform( nHoja, '99' ) + " de " + Transform( nTotalHojas, '999' ) JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
         @ nLinea + 1, 140 TextOut "CONTINUA EN LA SIGUIENTE HOJA -->" JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
         PSNewPage()
         Head_Factura( hCFDI, Self )
         PSSetFontName( "Consolas" )
         nLinea := 64.5
         nReglon := 0
      ELSE
         IF nReglon >= 60 .AND. nHoja > 1
            ++nHoja
            PSFrame( nLinea + .5, 5, nLinea + 5.5, 212, 0, APS_NONE, RGB( 201,201,201 ) )
            @ nLinea + 1,  10 TextOut "HOJA: " + Transform( nHoja, '99' ) + " de " + Transform( nTotalHojas, '999' ) JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
            @ nLinea + 1, 140 TextOut "CONTINUA EN LA SIGUIENTE HOJA -->" JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
            PSNewPage()
            Head_Factura( hCFDI, Self )
            PSSetFontName( "Consolas" )
            nLinea := 64.5
            nReglon := 0
         ENDIF
      ENDIF
      cDescrip := ::oSQLDetalleMain:nom_item
      nWidth := PSGetTextWidth( cDescrip )

      // @ nLinea, 02 TEXTOUT Transform(nReglon,'999') JUSTIFY APS_LEFT POINT 8
      @ nLinea, 07 TEXTOUT IF( ::oSQLDetalleMain:id_item != NIL, ::oSQLDetalleMain:id_item, "" ) JUSTIFY APS_LEFT POINT 10
      @ nLinea, 23 TEXTOUT IF( ::oSQLDetalleMain:unidad != NIL, ::oSQLDetalleMain:unidad, "" ) JUSTIFY APS_LEFT POINT 8

      IF nWidth >= 60
         @ nLinea, 41 TO nLinea + 10, 148 TEXTBOX cDescrip JUSTIFY APS_LEFT THICKNESS 0 POINT 8
      ELSE
         @ nLinea, 41 TEXTOUT cDescrip JUSTIFY APS_LEFT POINT 8
      ENDIF

      @ nLinea, 162 TEXTOUT IF( ::oSQLDetalleMain:cantidad != NIL, ::oSQLDetalleMain:cantidad, 0 ) JUSTIFY APS_RIGHT   PICTURE '999,999,999' POINT 10

      IF ::oSQLDetalleMain:tipo_iva = 'IVA Incluido'
         IF ::oSQLDetalleMain:precio_iva > 0
            @ nLinea, 181 TEXTOUT ::oSQLDetalleMain:precio_iva JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 10
            @ nLinea, 205 TEXTOUT ::oSQLDetalleMain:subtotal_coniva JUSTIFY APS_DECIMAL PICTURE '999,999,999.99' POINT 10
         ELSE
            @ nLinea, 181 TEXTOUT ::oSQLDetalleMain:precio JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 10
            @ nLinea, 205 TEXTOUT ::oSQLDetalleMain:subtotal JUSTIFY APS_DECIMAL PICTURE '999,999,999.99' POINT 10
         ENDIF
      ELSEIF ::oSQLDetalleMain:tipo_iva = 'Mas IVA'
         @ nLinea, 181 TEXTOUT ::oSQLDetalleMain:precio JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 10
         @ nLinea, 205 TEXTOUT ::oSQLDetalleMain:subtotal JUSTIFY APS_DECIMAL PICTURE '999,999,999.99' POINT 10
      ELSE
         @ nLinea, 181 TEXTOUT ::oSQLDetalleMain:precio JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 10
         @ nLinea, 205 TEXTOUT ::oSQLDetalleMain:subtotal JUSTIFY APS_DECIMAL PICTURE '999,999,999.99' POINT 10
      ENDIF
      /*
      @ nLinea,181 TEXTOUT ::oSQLDetalleMain:precio JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 10
      @ nLinea,205 TEXTOUT ::oSQLDetalleMain:subtotal JUSTIFY APS_DECIMAL PICTURE '999,999,999.99' POINT 10
      IF ::oSQLDetalleMain:subtotal_coniva > 0
         @ nLinea,205 TEXTOUT ::oSQLDetalleMain:subtotal_coniva JUSTIFY APS_DECIMAL PICTURE '999,999,999.99' POINT 10
      ELSE
         @ nLinea,205 TEXTOUT ::oSQLDetalleMain:subtotal JUSTIFY APS_DECIMAL PICTURE '999,999,999.99' POINT 10
      ENDIF
      */

      IF nWidth >= 60
         nLinea += 7
         ++nReglon
         ++nReglon
      ELSE
         nLinea += 3
      ENDIF
      // nLinea+=3.4
      ::oSQLDetalleMain:Skip()
   ENDDO
   IF ::oSQLFacturas:uuid != NIL
      IF !Empty( ::oSQLFacturas:uuid )
         cCadenaQR := "?re=" + AllTrim( ::oSQLEmpresas:nif ) + ;
            "&rr=" + AllTrim( ::oSQLFacturas:rfc_cliente ) + ;
            "&tt=" + AllTrim( Str( ::oSQLFacturas:total ) ) + ;
            "&id=" + AllTrim( ::oSQLFacturas:uuid )
         IF File( cFileQR )
            FErase( cFileQR )
         ENDIF
         Generar_QR( cFileQR, cCadenaQR )
      ENDIF
   ELSE
      cFileQR := Application:cDirectory + "\BITMAPS\WithOutSeal.PNG"
   ENDIF

   IF  nReglon >= 60
      ++nHoja
      PSFrame( nLinea + .5, 5, nLinea + 5.5, 212, 0, APS_NONE, RGB( 201,201,201 ) )
      @ nLinea + 1,  10 TextOut "HOJA: " + Transform( nHoja, '99' ) + " de " + Transform( nTotalHojas, '999' ) JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
      @ nLinea + 1, 140 TextOut "CONTINUA EN LA SIGUIENTE HOJA -->" JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
      PSNewPage()
      Head_Factura( hCFDI, Self )
      PSSetFontName( "Consolas" )
      nLinea := 64.5
      nReglon := 0
   ENDIF
   IF ::oSQLFacturas:retener_isr
      Foot_Retenciones( cFileQR, hCFDI )
   ELSE
      Foot_Factura( cFileQR, hCFDI )
   ENDIF
   WaitOff()

   PSEndDoc()

RETURN NIL

//------------------------------------------------------------------------------
STATIC PROCEDURE Head_Factura( hCFD, Self )

   //------------------------------------------------------------------------------
   LOCAL cDomicilio, cTelefono, cDomCliente

   cDomicilio := hCFD[ "cfdi_calle_empresa" ] + " "
   IF hCFD[ "cfdi_noint_empresa" ] != NIL
      IF !Empty( AllTrim( hCFD[ "cfdi_noint_empresa" ] ) )
         IF hCFD[ "cfdi_noext_empresa" ] != NIL
            IF !Empty( AllTrim( hCFD[ "cfdi_noext_empresa" ] ) )
               cDomicilio +=  AllTrim( hCFD[ "cfdi_noint_empresa" ] ) +  " " + ;
                  AllTrim( hCFD[ "cfdi_noext_empresa" ] )
            ENDIF
         ELSE
            cDomicilio += AllTrim( hCFD[ "cfdi_noint_empresa" ] )
         ENDIF
      ENDIF
   ELSE
      IF hCFD[ "cfdi_noext_empresa" ] != NIL
         IF !Empty( AllTrim( hCFD[ "cfdi_noext_empresa" ] ) )
            cDomicilio +=  AllTrim( hCFD[ "cfdi_noext_empresa" ] )
         ENDIF
      ENDIF
   ENDIF
   IF hCFD[ "cfdi_col_empresa" ] != NIL
      IF !Empty( AllTrim( hCFD[ "cfdi_col_empresa" ] ) )
         cDomicilio += CRLF + hCFD[ "cfdi_col_empresa" ] + " " + hCFD[ "cfdi_cp_empresa" ] + CRLF
      ENDIF
   ENDIF
   IF hCFD[ "cfdi_loc_empresa" ] != NIL
      IF !Empty( AllTrim( hCFD[ "cfdi_loc_empresa" ] ) )
         IF hCFD[ "cfdi_mun_empresa" ] != NIL
            IF !Empty( AllTrim( hCFD[ "cfdi_mun_empresa" ] ) )
               cDomicilio +=  AllTrim( hCFD[ "cfdi_loc_empresa" ] ) +  " " + AllTrim( hCFD[ "cfdi_mun_empresa" ] )
            ENDIF
         ELSE
            cDomicilio += AllTrim( hCFD[ "cfdi_loc_empresa" ] )
         ENDIF
      ENDIF
   ELSE
      IF hCFD[ "cfdi_mun_empresa" ] != NIL
         IF !Empty( AllTrim( hCFD[ "cfdi_mun_empresa" ] ) )
            cDomicilio +=  AllTrim( hCFD[ "cfdi_mun_empresa" ] )
         ENDIF
      ENDIF
   ENDIF
   cDomicilio += hCFD[ "cfdi_edo_empresa" ] + " " + hCFD[ "cfdi_pais_empresa" ]

   cDomCliente := hCFD[ "cfdi_nombre_cliente" ] + CRLF
   cDomCliente += hCFD[ "cfdi_calle_cliente" ]

   IF !Empty( hCFD[ "cfdi_noint_cliente" ] )
      IF !Empty( hCFD[ "cfdi_noext_cliente" ] )
         cDomCliente +=  " " + AllTrim( hCFD[ "cfdi_noint_cliente" ] ) +  " " + AllTrim( hCFD[ "cfdi_noext_cliente" ] )
      ELSE
         cDomCliente += " " + AllTrim( hCFD[ "cfdi_noint_cliente" ] )
      ENDIF
   ELSE
      IF !Empty( AllTrim( hCFD[ "cfdi_noext_cliente" ] ) )
         cDomCliente +=  " " + AllTrim( hCFD[ "cfdi_noext_cliente" ] )
      ENDIF
   ENDIF

   cDomCliente += CRLF
   IF hCFD[ "cfdi_col_cliente" ] != NIL
      IF !Empty( AllTrim( hCFD[ "cfdi_col_cliente" ] ) )
         cDomCliente += hCFD[ "cfdi_col_cliente" ] + " CP." + hCFD[ "cfdi_cp_cliente" ]
      ELSE
         cDomCliente += " CP." + hCFD[ "cfdi_cp_cliente" ]
      ENDIF
   ENDIF

   cDomCliente += CRLF
   IF hCFD[ "cfdi_loc_cliente" ] != NIL
      IF !Empty( AllTrim( hCFD[ "cfdi_loc_cliente" ] ) )
         IF hCFD[ "cfdi_mun_cliente" ] != NIL
            IF !Empty( AllTrim( hCFD[ "cfdi_mun_cliente" ] ) )
               cDomCliente +=  " " + AllTrim( hCFD[ "cfdi_loc_cliente" ] ) +  " " + AllTrim( hCFD[ "cfdi_mun_cliente" ] )
            ENDIF
         ELSE
            cDomCliente += " " + AllTrim( hCFD[ "cfdi_loc_cliente" ] )
         ENDIF
      ELSE
         IF hCFD[ "cfdi_mun_cliente" ] != NIL
            IF !Empty( AllTrim( hCFD[ "cfdi_mun_cliente" ] ) )
               cDomCliente +=  " " + AllTrim( hCFD[ "cfdi_mun_cliente" ] )
            ENDIF
         ENDIF
      ENDIF
   ELSE
      IF hCFD[ "cfdi_mun_cliente" ] != NIL
         IF !Empty( AllTrim( hCFD[ "cfdi_mun_cliente" ] ) )
            cDomCliente +=  " " + AllTrim( hCFD[ "cfdi_mun_cliente" ] )
         ENDIF
      ENDIF
   ENDIF
   cDomCliente += " " + hCFD[ "cfdi_edo_cliente" ] + " " + hCFD[ "cfdi_pais_cliente" ]

   PSBitmap( 5, 5, 37, 50, "Bitmaps\logo.jpg",, .F. )

   PSFrame( 10, 145, 15, 212, 0, APS_NONE, RGB( 201,201,201 ) )
   PSFrame( 20, 145, 25, 212, 0, APS_NONE, RGB( 201,201,201 ) )
   PSFrame( 30, 145, 35, 212, 0, APS_NONE, RGB( 201,201,201 ) )
   PSFrame( 40, 145, 45, 212, 0, APS_NONE, RGB( 201,201,201 ) )
   PSFrame( 52.5, 145, 57.5, 212, 0, APS_NONE, RGB( 201,201,201 ) )

   PSFrame( 40,  5, 45, 50, 0, APS_NONE, RGB( 201,201,201 ) )
   PSFrame( 58,  5, 63.5, 212, 0, APS_NONE, RGB( 201,201,201 ) )
   PSLine( 58, 5, 58, 212, 0.5, RGB( 0,0,0 ) )

   PSSetFontName( "Arial" )
   @    5, 165 TextOut "Folio No." JUSTIFY APS_LEFT POINT 12 STYLE APS_BOLD
   @ 10.6, 147 TextOut "Comprobante Fiscal Digital a Través de Internet" JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD
   @ 20.5, 148 TextOut "Serie del Certificado del Sello Digital del SAT"  JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD
   @ 30.5, 147 TextOut "Serie del Certificado del Sello Digital del Emisor" JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD
   @ 40.5, 153 TextOut "Fecha,Hora de Emisión y Certificación"       JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD
   @   40,   9 TextOut "Cliente (Receptor)" JUSTIFY APS_LEFT POINT 12 STYLE APS_BOLD
   @ 45.5, 149 TextOut "Emisión" JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD
   @ 48.5, 149 TextOut "Certificación" JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD
   PSSetFontName( "Consolas" )

   @  5, 55 TEXTOUT ::oSQLEmpresas:nombre_comercial POINT 12 STYLE APS_BOLD FONT "Arial"
   @ 10.5, 55 TEXTOUT ::oSQLEmpresas:nombre POINT 8 FONT "Arial" STYLE APS_BOLD
   @ 14, 55 TEXTOUT ::oSQLEmpresas:nif POINT 8 FONT "Arial" STYLE APS_BOLD
   @ 17.5, 55 TO 36.5, 140 TEXTBOX hb_OEMToANSI( cDomicilio )  JUSTIFY APS_LEFT SIZE 8 THICKNESS 0 FONT "Arial"
   @ 37, 5 TEXTOUT ::oSQLEmpresas:regimen_fiscal POINT 8 FONT "Arial"

   @ 52.7, 151 TEXTOUT hCFD[ "cfdi_forma_pago" ] POINT 12 FONT "Arial"

   cTelefono := ""
   IF ::oSQLEmpresas:telefono1 != NIL
      IF !Empty( AllTrim( ::oSQLEmpresas:telefono1 ) )
         IF ::oSQLEmpresas:telefono2 != NIL
            IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
               cTelefono +=  "Teléfonos: " + AllTrim( ::oSQLEmpresas:telefono1 ) +  " " + AllTrim( ::oSQLEmpresas:telefono2 )
            ENDIF
         ELSE
            cTelefono += "Teléfonos: " + AllTrim( ::oSQLEmpresas:telefono1 )
         ENDIF
      ENDIF
   ELSE
      IF ::oSQLEmpresas:telefono2 != NIL
         IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
            cTelefono +=  AllTrim( ::oSQLEmpresas:telefono2 )
         ENDIF
      ENDIF
   ENDIF
   @ 16, 55 TEXTOUT cTelefono POINT 10 FONT "Arial"
   @  5, 200 TextOut Val( ::oSQLFacturas:folio_factura ) JUSTIFY APS_RIGHT PICTURE '999999' POINT 12 STYLE APS_BOLD
   @ 40, 55 TEXTOUT "RFC: " + ::oSQLFacturas:rfc_cliente POINT 12 STYLE APS_BOLD

   @ 45, 5 TO 57.5, 140 TEXTBOX hb_OEMToANSI( cDomCliente )  JUSTIFY APS_LEFT SIZE 10 THICKNESS 0 FONT "Consolas"

   @ 15.5, 143 TextOut hCFD[ "cfdi_uuid" ] JUSTIFY APS_LEFT POINT 10 COLOR APS_BLUE STYLE APS_BOLD
   @ 25.5, 160 TextOut hCFD[ "cfdi_certi_sat" ] JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
   @ 35.5, 160 TextOut hCFD[ "cfdi_certi_cfd" ] JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
   @ 45, 167 TextOut hCFD[ "cfdi_fecha" ] JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
   @ 48, 167 TextOut hCFD[ "cfdi_fecha_timbre" ] JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD

   @ 58.5, 10 TEXTOUT "CLAVE" JUSTIFY APS_LEFT POINT 12
   @ 58.5, 24 TEXTOUT "UNIDAD" JUSTIFY APS_LEFT POINT 12
   @ 58.5, 40 TEXTOUT "DESCRIPCION DEL ARTICULO y/o CONCEPTO" JUSTIFY APS_LEFT POINT 12
   @ 58.5, 149.5 TEXTOUT "CANTIDAD" JUSTIFY APS_LEFT POINT 10
   @ 58.5, 171 TEXTOUT "PRECIO" JUSTIFY APS_LEFT POINT 12
   @ 58.5, 193 TEXTOUT "IMPORTE" JUSTIFY APS_LEFT POINT 12

RETURN

//------------------------------------------------------------------------------
STATIC PROCEDURE Foot_Factura( cFileQR, hCFD )

   //------------------------------------------------------------------------------
   LOCAL nLineaHorz, nLinea, cLetras

   IF ValType( hCFD[ "cfdi_total" ] ) = 'C'
      hCFD[ "cfdi_total" ] := Val( hCFD[ "cfdi_total" ] )
   ENDIF
   IF ValType( hCFD[ "cfdi_subtotal" ] ) = 'C'
      hCFD[ "cfdi_subtotal" ] := Val( hCFD[ "cfdi_subtotal" ] )
   ENDIF
   IF ValType( hCFD[ "cfdi_importe_iva" ] ) = 'C'
      hCFD[ "cfdi_importe_iva" ] := Val( hCFD[ "cfdi_importe_iva" ] )
   ENDIF
   IF ValType( hCFD[ "cfdi_total" ] ) = 'C'
      hCFD[ "cfdi_total" ] := Val( hCFD[ "cfdi_total" ] )
   ENDIF
   IF ValType( hCFD[ "cfdi_iva_retenido" ] ) = 'C'
      IF !Empty( hCFD[ "cfdi_iva_retenido" ] )
         hCFD[ "cfdi_iva_retenido" ] := Val( hCFD[ "cfdi_iva_retenido" ] )
      ENDIF
   ENDIF
   IF ValType( hCFD[ "cfdi_isr_retenido" ] ) = 'C'
      IF !Empty( hCFD[ "cfdi_isr_retenido" ] )
         hCFD[ "cfdi_isr_retenido" ] := Val( hCFD[ "cfdi_isr_retenido" ] )
      ENDIF
   ENDIF

   nLinea := 210
   nLinea += 0.9
   PSLine( nLinea, 5, nLinea, 212, 0.5, RGB( 0,0,0 ) )
   nLinea += .1
   PSFrame( nLinea,  5, nLinea + 5, 181.5, 0, APS_NONE, RGB( 201,201,201 ) )
   PSFrame( nLinea, 182, nLinea + 5, 212, 0, APS_NONE, RGB( 201,201,201 ) )

   IF ValType( hCFD[ "cfdi_iva_retenido" ] ) = "N"
      IF hCFD[ "cfdi_iva_retenido" ] > 0
         cLetras := Num2Letras( hCFD[ "cfdi_subtotal" ] )
      ELSE
         cLetras := Num2Letras( hCFD[ "cfdi_total" ] )
      ENDIF
   ELSE
      cLetras := Num2Letras( hCFD[ "cfdi_total" ] )
   ENDIF

   @ nLinea + .5, 7 TextOut cLetras JUSTIFY APS_LEFT POINT 8

   @ nLinea + .1, 205 TextOut hCFD[ "cfdi_subtotal" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 12 STYLE APS_BOLD
   @ nLinea + .1, 180 TextOut "SUBTOTAL" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD

   nLinea += 5.5

   PSFrame( nLinea, 182, nLinea + 5, 212, 0, APS_NONE, RGB( 201,201,201 ) )
   @ nLinea, 7 TextOut "METODO DE PAGO:" JUSTIFY APS_LEFT POINT 10 STYLE APS_UNDERLINE
   @ nLinea, 37 TextOut hCFD[ "cfdi_metodo_pago" ] JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
   @ nLinea, 78 TextOut "CUENTA DE PAGO:" JUSTIFY APS_LEFT POINT 10 STYLE APS_UNDERLINE
   @ nLinea, 110 TextOut hCFD[ "cfdi_cuenta_pago" ] JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD

   // http://www.calculadorasat.com/calcular-isr

   IF ValType( hCFD[ "cfdi_iva_retenido" ] ) = "N"
      IF hCFD[ "cfdi_iva_retenido" ] > 0
         @ nLinea + 0.3, 205 TextOut hCFD[ "cfdi_importe_iva" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 12 STYLE APS_BOLD
         @ nLinea + 0.3, 180 TextOut "I.V.A." JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
      ELSE
         @ nLinea + 0.3, 205 TextOut hCFD[ "cfdi_descuento" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 12 STYLE APS_BOLD
         @ nLinea + 0.3, 180 TextOut "DESCUENTO" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
      ENDIF
   ELSE
      @ nLinea + 0.3, 205 TextOut hCFD[ "cfdi_descuento" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 12 STYLE APS_BOLD
      @ nLinea + 0.3, 180 TextOut "DESCUENTO" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
   ENDIF

   nLinea += 5.5

   PSFrame( nLinea, 182, nLinea + 5, 212, 0, APS_NONE, RGB( 201,201,201 ) )
   @ nLinea + 1.5, 7 TextOut "SELLO DIGITAL DEL CFDI" JUSTIFY APS_LEFT POINT 10 STYLE APS_UNDERLINE

   IF ValType( hCFD[ "cfdi_iva_retenido" ] ) = "N"
      IF hCFD[ "cfdi_iva_retenido" ] > 0
         @ nLinea + 0.3, 205 TextOut hCFD[ "cfdi_iva_retenido" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 12 STYLE APS_BOLD
         @ nLinea + 1.5, 180 TextOut "IVA RETENIDO" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
      ELSE
         @ nLinea + 0.3, 205 TextOut hCFD[ "cfdi_importe_iva" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 12 STYLE APS_BOLD
         @ nLinea + 1.5, 180 TextOut "I.V.A" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
      ENDIF
   ELSE
      @ nLinea + 0.3, 205 TextOut hCFD[ "cfdi_importe_iva" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 12 STYLE APS_BOLD
      @ nLinea + 1.5, 180 TextOut "I.V.A" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
   ENDIF
   nLinea += 5.5
   @ nLinea, 7 TO nLinea + 12, 150 TEXTBOX hCFD[ "cfdi_sello_cfd" ] JUSTIFY APS_LEFT SIZE 8 THICKNESS 0

   PSFrame( nLinea, 182, nLinea + 5, 212, 0, APS_NONE, RGB( 201,201,201 ) )

   IF ValType( hCFD[ "cfdi_iva_retenido" ] ) = "N"
      @ nLinea + .3, 205 TextOut hCFD[ "cfdi_subtotal" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 12 STYLE APS_BOLD
   ELSE
      @ nLinea + .3, 205 TextOut hCFD[ "cfdi_total" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 12 STYLE APS_BOLD
   ENDIF
   @ nLinea + .3, 180 TextOut "T O T A L" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
   nLinea += 8
   @ nLinea, 7 TextOut "SELLO DIGITAL DEL SAT" JUSTIFY APS_LEFT POINT 10 STYLE APS_UNDERLINE
   nLinea += 2
   PSBitmap( nLinea - 1, 177, nLinea + 29.7, 212, cFileQR,, .F. )
   nLinea += 2
   @ nLinea, 7 TO nLinea + 10, 170 TEXTBOX hCFD[ "cfdi_sello_sat" ] JUSTIFY APS_LEFT SIZE 8 THICKNESS 0
   nLinea += 9
   @ nLinea, 7 TextOut "CADENA ORIGINAL DEL COMPLEMENTO DE CERTIFICACION DIGITAL DEL SAT" JUSTIFY APS_LEFT POINT 10 STYLE APS_UNDERLINE
   nLinea += 4
   @ nLinea, 7 TO nLinea + 10, 170 TEXTBOX hCFD[ "cfdi_cadena" ] JUSTIFY APS_LEFT SIZE 8 THICKNESS 0
   nLinea += 12
   @ nLinea, 7 TextOut "ESTE DOCUMENTO ES UNA REPRESENTACION IMPRESA DE UN COMPROBANTE FISCAL DIGITAL A TRAVES DE INTERNET" JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD COLOR APS_GRAY

RETURN

//------------------------------------------------------------------------------
STATIC PROCEDURE Foot_Retenciones( cFileQR, hCFD )

   //------------------------------------------------------------------------------
   LOCAL nLineaHorz, nLinea, cLetras, nLinea1, nTotal

   IF ValType( hCFD[ "cfdi_total" ] ) = 'C'
      hCFD[ "cfdi_total" ] := Val( hCFD[ "cfdi_total" ] )
   ENDIF
   IF ValType( hCFD[ "cfdi_subtotal" ] ) = 'C'
      hCFD[ "cfdi_subtotal" ] := Val( hCFD[ "cfdi_subtotal" ] )
   ENDIF
   IF ValType( hCFD[ "cfdi_importe_iva" ] ) = 'C'
      hCFD[ "cfdi_importe_iva" ] := Val( hCFD[ "cfdi_importe_iva" ] )
   ENDIF
   IF ValType( hCFD[ "cfdi_total" ] ) = 'C'
      hCFD[ "cfdi_total" ] := Val( hCFD[ "cfdi_total" ] )
   ENDIF
   IF ValType( hCFD[ "cfdi_iva_retenido" ] ) = 'C'
      IF !Empty( hCFD[ "cfdi_iva_retenido" ] )
         hCFD[ "cfdi_iva_retenido" ] := Val( hCFD[ "cfdi_iva_retenido" ] )
      ENDIF
   ENDIF
   IF ValType( hCFD[ "cfdi_isr_retenido" ] ) = 'C'
      IF !Empty( hCFD[ "cfdi_isr_retenido" ] )
         hCFD[ "cfdi_isr_retenido" ] := Val( hCFD[ "cfdi_isr_retenido" ] )
      ENDIF
   ENDIF

   IF hCFD[ "cfdi_iva_retenido" ] > 0
      hCFD[ "cfdi_total" ] := hCFD[ "cfdi_subtotal" ]
   ENDIF
   IF hCFD[ "cfdi_isr_retenido" ] > 0
      hCFD[ "cfdi_total" ] := hCFD[ "cfdi_total" ] -hCFD[ "cfdi_isr_retenido" ]
   ENDIF

   nLinea := 210
   nLinea1 := 210

   nLinea += 0.9
   nLinea1 += 0.9
   PSLine( nLinea, 5, nLinea, 212, 0.5, RGB( 0,0,0 ) )
   nLinea += .1
   nLinea1 += .1
   PSFrame( nLinea,  5, nLinea + 5, 181.5, 0, APS_NONE, RGB( 201,201,201 ) )
   PSFrame( nLinea, 182, nLinea + 5, 212, 0, APS_NONE, RGB( 201,201,201 ) )

   //-----------------------------------------------------------------------

   cLetras := Num2Letras( hCFD[ "cfdi_total" ] )
   @ nLinea1 + .5, 7 TextOut cLetras JUSTIFY APS_LEFT POINT 8

   @ nLinea1 + .5, 205 TextOut hCFD[ "cfdi_subtotal" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 10 STYLE APS_BOLD
   @ nLinea1 + .5, 180 TextOut "SUMATORIA" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD

   nLinea1 += 5.3

   PSFrame( nLinea1, 182, nLinea1 + 4, 212, 0, APS_NONE, RGB( 201,201,201 ) )

   // http://www.calculadorasat.com/calcular-isr

   @ nLinea1 + 0.1, 180 TextOut "I.V.A." JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
   @ nLinea1 + 0.1, 205 TextOut hCFD[ "cfdi_importe_iva" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 10 STYLE APS_BOLD

   nLinea1 += 4.3

   PSFrame( nLinea1, 182, nLinea1 + 4, 212, 0, APS_NONE, RGB( 201,201,201 ) )

   @ nLinea1 + 0.15, 180 TextOut "SUB-TOTAL" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
   @ nLinea1 + 0.15, 205 TextOut hCFD[ "cfdi_subtotal" ] + hCFD[ "cfdi_importe_iva" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 10 STYLE APS_BOLD

   nLinea1 += 4.3

   PSFrame( nLinea1, 182, nLinea1 + 4, 212, 0, APS_NONE, RGB( 201,201,201 ) )

   @ nLinea1 + .15, 180 TextOut "IVA RETENIDO" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
   @ nLinea1 + .15, 205 TextOut hCFD[ "cfdi_iva_retenido" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 10 STYLE APS_BOLD

   nLinea1 += 4.4

   PSFrame( nLinea1, 182, nLinea1 + 4, 212, 0, APS_NONE, RGB( 201,201,201 ) )
   @ nLinea1 + .15, 180 TextOut "ISR RETENIDO" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
   @ nLinea1 + .15, 205 TextOut hCFD[ "cfdi_isr_retenido" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 10 STYLE APS_BOLD

   nLinea1 += 4.4

   PSFrame( nLinea1, 182, nLinea1 + 4, 212, 0, APS_NONE, RGB( 201,201,201 ) )
   @ nLinea1 + .15, 180 TextOut "T O T A L" JUSTIFY APS_RIGHT POINT 10 STYLE APS_BOLD
   @ nLinea1 + .15, 205 TextOut hCFD[ "cfdi_total" ] JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 10 STYLE APS_BOLD

   //-----------------------------------------------------------------------

   nLinea += 5.5
   @ nLinea, 37 TextOut hCFD[ "cfdi_metodo_pago" ] JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
   @ nLinea, 110 TextOut hCFD[ "cfdi_cuenta_pago" ] JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD
   @ nLinea, 7 TextOut "METODO DE PAGO:" JUSTIFY APS_LEFT POINT 10 STYLE APS_UNDERLINE
   @ nLinea, 78 TextOut "CUENTA DE PAGO:" JUSTIFY APS_LEFT POINT 10 STYLE APS_UNDERLINE

   // http://www.calculadorasat.com/calcular-isr

   nLinea += 5.5
   @ nLinea + 1.5, 7 TextOut "SELLO DIGITAL DEL CFDI" JUSTIFY APS_LEFT POINT 10 STYLE APS_UNDERLINE
   nLinea += 5.5
   @ nLinea, 7 TO nLinea + 12, 150 TEXTBOX hCFD[ "cfdi_sello_cfd" ] JUSTIFY APS_LEFT SIZE 8 THICKNESS 0
   nLinea += 5.5
   nLinea += 5.5
   nLinea += 8

   @ nLinea, 7 TextOut "SELLO DIGITAL DEL SAT" JUSTIFY APS_LEFT POINT 10 STYLE APS_UNDERLINE
   nLinea += 2
   PSBitmap( nLinea - 1, 177, nLinea + 29.7, 212, cFileQR,, .F. )
   nLinea += 2
   @ nLinea, 7 TO nLinea + 10, 170 TEXTBOX hCFD[ "cfdi_sello_sat" ] JUSTIFY APS_LEFT SIZE 8 THICKNESS 0
   nLinea += 9
   @ nLinea, 7 TextOut "CADENA ORIGINAL DEL COMPLEMENTO DE CERTIFICACION DIGITAL DEL SAT" JUSTIFY APS_LEFT POINT 10 STYLE APS_UNDERLINE
   nLinea += 4
   @ nLinea, 7 TO nLinea + 10, 170 TEXTBOX hCFD[ "cfdi_cadena" ] JUSTIFY APS_LEFT SIZE 8 THICKNESS 0
   nLinea += 12
   @ nLinea, 7 TextOut "ESTE DOCUMENTO ES UNA REPRESENTACION IMPRESA DE UN COMPROBANTE FISCAL DIGITAL A TRAVES DE INTERNET" JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD COLOR APS_GRAY

RETURN

//------------------------------------------------------------------------------
METHOD Timbrar_XML( oSender ) CLASS TFormFacturas
   LOCAL lTimbrado

   lTimbrado := .F.
   IF ::oBrwFacturas:nRowSel > 0
      IF ::oSQLFacturas:RecCount() > 0
         IF ::oSQLFacturas:UUID == NIL .OR. Empty( ::oSQLFacturas:UUID )
            IF MsgNoYes( "DESEA GENERAR y TIMBRAR LA FACTURA ELECTRONICA" )
               lTimbrado := Crear_CFDI( ::oSQLFacturas:FOLIO_FACTURA, ::cType_Customer )
               IF lTimbrado
                  IF ::oSQLEmpresas:tipo_factura == "Oregano Gourmet"
                     ::GrabarFacturaEnOG()
                  ENDIF
                  ::Generar_PDF( oSender )
               ENDIF
            ENDIF
            ::oSQLFacturas:RefreshCurrent()
            ::oBrwFacturas:Refresh()
         ELSE
            wapi_messagebox( , "FACTURA TIMBRADA", "FACTURA CFDI" )
         ENDIF
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormFacturas
   LOCAL cMES_ANIO, cDirXML, cDirPDF, cFileXML, cFilePDF, cFileQR1, cFileQR2, lGenerar
   LOCAL cPDFBrowser

   IF ::oSQLFacturas:RecCount() > 0
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BVTimbradoClick( oSender ) CLASS TFormFacturas

   wapi_messagebox( , "EN CONSTRUCCION", "FACTURA CFDI" )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormFacturas
   LOCAL cMES_ANIO, cDirPDF

   cMES_ANIO := Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )

   cDirPDF := SetGetDirPDF( cMES_ANIO )

   ShellExecute(, "explore", cDirPDF,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormFacturas
   LOCAL cMES_ANIO, cDirXML

   cMES_ANIO := Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
      StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )

   cDirXML := SetGetDirXML( cMES_ANIO )

   ShellExecute(, "explore", cDirXML,,, SW_SHOWNORMAL )

RETURN NIL

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormFacturas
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
         MsgStop( "EL Archivo XML no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
                  cFileXML + CRLF + " GENERE el PDF! y despues ENVIE" )
         RETURN .F.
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
   WITH OBJECT TFormBlat():New()
      :oSMTP_Server:value   := ::oSQLEmpresas:SMTP_SERVER
      :oSMTP_Port:value     := ::oSQLEmpresas:SMTP_PORT
      :oSMTP_UserName:value := ::oSQLEmpresas:SMTP_USER
      :oSMTP_Password:value := ::oSQLEmpresas:SMTP_PASSWORD
      :oRM_Auntenticar:nIndex := ::oSQLEmpresas:SMTP_AUNTENTICAR
      :oRM_SSL:nIndex        := ::oSQLEmpresas:SMTP_SSL
      :oRM_BlatMail:nIndex   := ::oSQLEmpresas:SMTP_BLATMAIL
      :oCHK_UsarBlatMail:lChecked := ::oSQLEmpresas:SMTP_USARBLATMAIL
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

      cBodyEmail := AllTrim( ::oSQLEmpresas:SMTP_BODY )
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
         ::oSQLFacturas:email:= cCorreos
         ::oSQLFacturas:Update()
         cSQLQuery := "SELECT * FROM clientes WHERE " + ;
                      "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "' AND " + ;
                      "id_cliente='" + AllTrim(::oSQLFacturas:ID_CLIENTE) + "'"
         oClientes := AppData:oSQLiteMain:Query( cSQLQuery )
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
FUNCTION SetXailerDS( oFrManager, cFrAlias, oDataSet )

   //------------------------------------------------------------------------------
   LOCAL cStr := '', x

   FOR x := 1 TO oDataSet:FieldCount()
      cStr += oDataSet:FieldName( x ) + ";"
   NEXT

   oFrManager:SetUserDataSet( cFrAlias, cStr, ;
      {|| oDataSet:GoTop()  }, ;
      {|| oDataSet:Skip( 1 )  }, ;
      {|| oDataSet:Skip( -1 ) }, ;
      {|| oDataSet:Eof()    }, ;
      {| cField | oDataSet:oFieldByName( cField ) } )

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormFacturas

   DO CASE
   CASE Value == "N"; nImage := 4; Value := ""
   CASE Value == "S"; nImage := 5; Value := ""
   CASE Value == "" ; nImage := 4; Value := ""
   CASE Value == " "; nImage := 4; Value := ""
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD ReCalcularIVA( oSender ) CLASS TFormFacturas

   //------------------------------------------------------------------------------
   LOCAL nPrecio, nImporte, nIVA, nFor, nValorIVA, nRecNo, cSQLQuery, xQueryValue

   IF ::oED_Iva:Value <= 0
      ::oED_Iva:Value := 0
      RETURN .F.
   ENDIF
   nIVA := ::oED_Iva:Value

   DO CASE
   CASE oSender:cText == "Regresar Precio del catalogo Partida Seleccionada"
      nRecNo := ::oSQLDetalle:RecNo()
      cSQLQuery := "SELECT precio FROM articulos WHERE id_item='" + ::oSQLDetalle:ID_ITEM + "'"
      xQueryValue := AppData:oSQLiteMain:QueryArray( cSQLQuery )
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
METHOD Cancelar_CFDI( oSender ) CLASS TFormFacturas
  LOCAL cUUID,cSQLQuery,oSQLEmpresa,cFileResponse,cParams,cRespuesta,nPosFecha,dAcuseRecibo
  LOCAL cCommand,oWSh,cNameDir_TMP,cRFC_Emisor,cDir_TMP,lRetorno,xRetorno

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
  IF ! AppData:oSQLiteMain:Ping()
     WaitOff()
     IF !AppData:oSQLiteMain:ReConectar()
        MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
        RETURN .F.
     ENDIF
  ENDIF
  WaitOff()
  lRetorno:= .F.
  WITH OBJECT TFormPassword():New()
       :ShowModal()
       IF :nModalResult == mrOK
          IF :oEditPassword:value == "Cfdi18462"
             lRetorno:= .T.
          ENDIF
       ENDIF
  END WITH
  IF !lRetorno
     RETURN .F.
  ENDIF
  cSQLQuery  := "SELECT nif FROM empresas"
  cRFC_Emisor:= AppData:oSQLiteMain:QueryValue( cSQLQuery )
  WaitOff()
  cNameDir_TMP:= Application:cDirectory + "EMPRESAS"
  cNameDir_TMP:= cNameDir_TMP + "\" + AllTrim( cRFC_Emisor )
  IF !hb_DirExists( cNameDir_TMP )
     MAKEDIR( cNameDir_TMP )
  ENDIF
  cDir_TMP:= cNameDir_TMP + "\CANCELACIONES"
  IF !hb_DirExists( cDir_TMP )
     MAKEDIR( cDir_TMP )
  ENDIF
  IF At("-",::oSQLFacturas:uuid)>0
     cUUID:= AllTrim(::oSQLFacturas:uuid)
     cFileResponse:= cDir_TMP + "\Cancelacion_"+cUUID+".txt"
     cSQLQuery:= "SELECT * FROM empresas "+ ;
                 "WHERE id_empresa='" + AllTrim(::oSQLFacturas:id_empresa) + "'"
     oSQLEmpresa:= AppData:oSQLiteMain:Query( cSQLQuery )
     oSQLEmpresa:Open()
     IF MsgNoYes( "ESTA SEGURO QUE DESEA CANCELAR EL CFDI", "Cancelación de UUID" )

        WaitOn("Cancelando.. " +cUUID )

        cCommand:= Application:cDirectory + 'facturista --cancelar '+ ;
                   'RFC=' + AllTrim(oSQLEmpresa:NIF) + ;
                   ';UUID='+ cUUID +" 2>"+cFileResponse

        OpenCommandMsDos(cCommand)

        /*
        oWSh:= CreateObject("WScript.Shell")
        xRetorno:= oWSh:Run( "%comspec% /c "+cCommand+" 2>"+cFileResponse , 0 , .T.)
        WaitOff()
        IF xRetorno > 0 .and. xRetorno <= 32
           MsgStop("Erro Win_Run(): " + Str(xRetorno) )
           RETURN .F.
        ENDIF
        oWSh:= NIL
        */
        IF hb_FileExists( cFileResponse )
           cFileResponse:= MemoRead( AllTrim(cFileResponse) )
           IF At( "EstatusUUID>201", cFileResponse ) > 0

              cSQLQuery:= "UPDATE mov_facturas SET "+;
                          "acuse_sat=X'" + StringToHex(cFileResponse) + "'," + ;
                          "vigente='X' WHERE "+;
                          "uuid='" + cUUID + "' AND "+ ;
                          "id_empresa='" + AppData:cIDCompany + "'"

              AppData:oSQLiteMain:Execute(cSQLQuery)

              MsgStop( "CANCELACION EXITOSA!")

              ::oSQLFacturas:RefreshCurrent()
              ::oBrwFacturas:Refresh()
              cSQLQuery:= "SELECT * FROM facturae WHERE "+;
                          "ejercicio='"+StrZero(Year(::oSQLFacturas:fecha_factura),4)+"' and "+;
                          "fol_factu='"+AllTrim(::oSQLFacturas:FOLIO_FACTURA)+"' AND "+;
                          "fol_cuenta='"+AllTrim(::oSQLFacturas:FOLIO_VENTA)+"'"

              ADSRunSQL( "facturm", cSQLQuery,, AppData:oAdsDSMain:hConnect )

              DBSelectArea("facturm"); DBGoTop()
              IF facturm->( RecCount() ) == 1
                 IF RecordLock( "facturm" )
                    facturm->( DBDelete() )
                    facturm->( DBUnlock() )
                 ENDIF
              ENDIF
              facturm->( DBCloseArea() )
           ENDIF
        ENDIF
        WaitOff()
     ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnCheckBoxClick( oSender ) CLASS TFormFacturas
   LOCAL cSQLQuery, aClientes

   oSender:lPushed := !oSender:lPushed
   IF oSender:lPushed
      ::oED_RFC:Value := "XAXX010101000"
      ::oED_RFC:Refresh()
      cSQLQuery := "SELECT id_cliente FROM clientes WHERE "+;
                   "nif='" + AllTrim(::oED_RFC:value) + "'"
      ::oNE_ClaveCliente:Value:= AppData:oSQLiteMain:QueryValue( cSQLQuery )
      IF ::oNE_ClaveCliente:Value==NIL
         ::oNE_ClaveCliente:Value:= ""
      ENDIF
      IF ::oCbxTipoFactura:Value == "Oregano Gourmet"
         ::oCbxCajas:lEnabled := .T.
         ::oED_FolioVenta:lEnabled := .T.
         ::oED_FechaVenta:Value := Date()
      ENDIF
      ::oCbxTipoDeIva:nIndex:= 3
      ::oCbxCajas:lEnabled:= .F.
      ::oED_RFC:SetFocus()
      // ::oED_RFC:OnExit(,::oCbxMetodoPago)
      RETURN NIL
   ELSE
      ::oCbxTipoDeIva:nIndex:= 1
      ::oED_RFC:Value := Space( 20 )
      IF ::oCbxTipoFactura:value == "Oregano Gourmet"
         ::oCbxCajas:lEnabled := .T.
         ::oED_FolioVenta:lEnabled := .T.
      ENDIF
      ::oBtnImportarVenta:lEnabled := .F.
   ENDIF
   ::oED_RFC:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormFacturas

   IF ::oBrwDetalle:nLen = 0
      ::oSQLFacturas:Delete()
      ::oSQLEmpresas:Refresh()
      ::oSQLEmpresas:Edit()
      ::oSQLEmpresas:FOL_FACTURAS:= ::oSQLEmpresas:FOL_FACTURAS
      ::oSQLEmpresas:Update()
      ::oSQLEmpresas:Refresh()
   ENDIF

   ::oFolderPage2:lEnabled:= .F.
   IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Cancel()
   ENDIF
   ::oTabCtrl:nIndex := 1
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   ::oFolderPage2:lEnabled  := .F.
   ::oBV_Escuelas:lEnabled  := .F.
   ::oBV_SiaPedidos:lEnabled := .F.
   ::oBtnImportarVenta:lEnabled := .F.
   ::lAddChg := .F.
   ::cType_Customer := "PFoPM"
   ::oNE_ImportePropina:Value:= 0

RETURN NIL

//------------------------------------------------------------------------------
METHOD BV_SiaPedidosCheckState( oSender ) CLASS TFormFacturas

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
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormFacturas

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormFacturas

   ::oLB_MsgBottom:cText  := ::oSQLDetalle:NOM_ITEM
   ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormFacturas
   LOCAL cSQLQuery,oSQLCliente

   IF ::oBrwDetalle:nLen = 0
      MsgStop( "NO HAY DETALLE DE CONCEPTO y/o PRODUCTOS" )
      RETURN .F.
   ENDIF
   IF ::oNE_ClaveCliente:Value == NIL
      MsgStop( "ES NECESARIO QUE PASE POR EL RFC.. PARA OBTENER LOS DATOS DEL CLIENTE", "Factura CFDI" )
      RETURN .F.
   ENDIF
   cSQLQuery:= "SELECT id_cliente," + ;          // 1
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
               "FROM clientes WHERE "+;
               "nif='"  + ::oED_RFC:Value + "' AND "+;
               "id_cliente='"+ AllTrim(::oNE_ClaveCliente:Value) + "'"
   oSQLCliente:= AppData:oSQLiteMain:Query( cSQLQuery )
   oSQLCliente:Open()
   IF oSQLCliente:RecCount()==0
      MsgStop("HA OCURRIDO UN ERROR CON LA CLAVE DEL CLIENTE, POR FAVOR SELECCIONELO DE NUEVO",;
              "Clave Cliente" )
      oSQLCliente:= NIL
      ::oED_RFC:SetFocus()
      RETURN .F.
   ENDIF
   IF ! ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Edit()
   ENDIF
   IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:id_cliente:= ::oNE_ClaveCliente:Value
      ::oSQLFacturas:nom_cliente:= oSQLCliente:NOMBRE_CLIENTE
      ::oSQLFacturas:dom_cliente:= oSQLCliente:DOMICILIO
      ::oSQLFacturas:num_int_cliente:= oSQLCliente:NO_INTERIOR
      ::oSQLFacturas:num_ext_cliente:= oSQLCliente:NO_EXTERIOR
      ::oSQLFacturas:col_cliente:= oSQLCliente:COLONIA
      ::oSQLFacturas:codpos_cliente:= oSQLCliente:COD_POSTAL
      ::oSQLFacturas:loc_cliente:= oSQLCliente:LOCALIDAD
      ::oSQLFacturas:mun_cliente:= oSQLCliente:MUNICIPIO
      ::oSQLFacturas:edo_cliente:= oSQLCliente:ESTADO
      ::oSQLFacturas:pais_cliente:= oSQLCliente:PAIS
      IF ::oNE_PrecioCliente:Value != NIL
         IF ::oSQLFacturas:PRECIO_CLIENTE != ""
            ::oSQLFacturas:PRECIO_CLIENTE := ::oNE_PrecioCliente:Value
         ENDIF
      ENDIF
   ENDIF
   ::CalculaTotal( .T. )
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
   ::oBrwFacturas:GoRight()
   ::oBrwDetalleMain:Refresh()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BV_EscuelasCheckState( oSender ) CLASS TFormFacturas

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

//-------------------------oNextCtl-----------------------------------------------------
METHOD ED_FolioVentaExit( oSender, oNextCtl ) CLASS TFormFacturas
   LOCAL lReturn, nCuenta

   ::lExisteVenta := .F.
   IF ( oNextCtl == ::oED_FechaVenta ) .OR. ;
         ( oNextCtl == ::oCbxTipoConsumo ) .OR. ;
         ( oNextCtl == ::oCbxCajas )
      RETURN NIL
   ENDIF
   IF !Empty( oSender:value )
      DO CASE
   CASE ::oCbxTipoFactura:value == "Oregano Gourmet"
         /*
         IF ::oSQLEmpresas:NIF == "MACI6811069T8"
            IF Upper(GetComputerName())="PEDIDOSB1-PC"
               cID_Caja:= ::aCajas[ 2, 1]
            ELSE
               cID_Caja:= ::aCajas[::oCbxCajas:nIndex, 1]
            ENDIF
         ENDIF
         nCuenta := Val( ::oED_FolioVenta:Value )
         cFechaVenta := DToC( ::oED_FechaVenta:Value )
         cSQLQuery := "SELECT * FROM vtaxmesh WHERE " + ;
                      "fecha='" + cFechaVenta + "' AND " + ;
                      "cajas='" + cID_Caja + "' AND " + ;
                      "cuenta=" + AllTrim(Str(nCuenta))
         ADSRunSQL( "ventasfac", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         DBSelectArea("ventasfac")

         IF ventasfac->SALDO_FAC == 0
           IF MsgNoYes( "LA CUENTA YA SE ENCUENTRA FACTURADA, DESEA VOLVER A FACTURARLA", ;
                        "OreganoGourmet" ) == IDYES
              aAutoriza:= PideSupervisor()
              IF ! aAutoriza[1]
                 RETURN .F.
              ENDIF
              IF RecordLock( "VENTASFAC" )
                 ventasfac->SALDO_FAC:= ventasfac->TOTAL
                 ventasfac->( DBUnlock() )
              ENDIF
           ELSE
              RETURN .F.
           ENDIF
         ENDIF
         */

         lReturn := ::ImportarTotalOG()
         ::lExisteVenta := lReturn
         RETURN lReturn
      CASE ::oCbxTipoFactura:value == "Oregano Touch"
         lReturn := ::ImportarTotalOGTouch()
         ::lExisteVenta := lReturn
         RETURN lReturn
      ENDCASE
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnImportarVentaClick( oSender ) CLASS TFormFacturas
   LOCAL lExisteVenta, xValorRet

   IF Empty(::oNE_TotalVenta:Value) .OR. (::oNE_TotalVenta:Value==0)
      xValorRet:= ::oED_FolioVenta:OnExit(::oED_FolioVenta,oSender )
      IF ValType( xValorRet)="L"
         IF !xValorRet
            ::oNE_TotalVenta:SetFocus(.T.)
            RETURN .F.
         ENDIF
      ENDIF
   ENDIF
   WaitOn("Grabando datos..." )
   lExisteVenta := .F.
   xValorRet:= .F.
   DO CASE
      CASE ::oCbxTipoFactura:value == "Oregano Gourmet"
         xValorRet:= ::ImportarVentasOG()
         ::oBrwDetalle:SetFocus()
      CASE ::oCbxTipoFactura:value == "Oregano Touch"
         ::ImportarVentasOGTouch()
         ::oBrwDetalle:SetFocus()
   ENDCASE
   WaitOff()
   IF xValorRet
      ::oBV_BotonesItems:lEnabled:= .T.
   ENDIF
   oSender:lEnabled:= .F.

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImportarVentasOG( oSender ) CLASS TFormFacturas
   LOCAL cSQLQuery, nIVA, nImporte, xTimeOut, aClientes, nFolioFactura, cID_Caja
   LOCAL cTiempo, aDetalle, cSalida, cFechaVenta, nCuenta

   IF ! ChkConnection( Self )
      RETURN .F.
   ENDIF
   IF ::oSQLEmpresas:NIF == "MACI6811069T8"
      IF Upper(GetComputerName())="PEDIDOSB1-PC"
         cID_Caja:= ::aCajas[ 2, 1]
      ELSE
         cID_Caja:= ::aCajas[::oCbxCajas:nIndex, 1]
      ENDIF
   ENDIF
   nCuenta := Val( ::oED_FolioVenta:Value )
   cFechaVenta := DToC( ::oED_FechaVenta:Value )

   WaitOn( "Grabando Factura.." )
   IF ::oCbxTipoConsumo:cText == "Consumo"
      BEGIN SEQUENCE
            AppData:oSQLiteMain:BeginTrans()
            ::GrabarConsumoOG()
            WaitOff()
      RECOVER
            WaitOff()
            MsgStop( "Ha ocurrido un Error en el Servidor, Capturar la Venta.."+ CRLF +;
                     "Vuelva aplicar en unos momentos..", "Error de Conexión" )
            AppData:oSQLiteMain:RollBackTrans()
            RETURN .F.
      END SEQUENCE
      ::lExisteVenta:= .T.
      AppData:oSQLiteMain:CommitTrans()
   ELSE
      IF ::oCbxTipoConsumo:cText == "Detallado"
         cSQLQuery := "SELECT * FROM DETXMESH WHERE " + ;
                      "FECHA='" + cFechaVenta + "' AND " + ;
                      "CAJAS='" + cID_Caja + "' AND " + ;
                      "CUENTA=" + AllTrim( Str(nCuenta) )
         IF ! ADSRunSQL( "DETALLE", cSQLQuery,, AppData:oAdsDSMain:hConnect )
            WaitOff()
            MsgStop( "NO EXISTEN PRODUCTOS EN LA VENTA.., POR FAVOR VERIFIQUE EL FOLIO", "OreganoGoourmet" )
            RETURN .F.
         ENDIF
         DBSelectArea("detalle");ordSetFocus( "FECHAFACTURA" )
         DO WHILE !Eof()
            ::GrabarDetalleOG()
            detalle->( DbSkip() )
         ENDDO
      ENDIF
   ENDIF
   IF !::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Edit()
   ENDIF
   ::oSQLFacturas:fecha_venta:= CToD(ventasfac->FECHA)
   ::oSQLFacturas:total_venta:= ventasfac->TOTAL
   ::oSQLFacturas:clave_caja:= ventasfac->CAJAS
   IF ::oSQLEmpresas:NIF == "MACI6811069T8"
      DO CASE
         CASE Upper(GetComputerName())="PC-BASE2"
              ::oSQLFacturas:HABITACION:= "Base 2"
         CASE Upper(GetComputerName())="BASE4-PC"
              ::oSQLFacturas:HABITACION:= "Base 4"
         CASE Upper(GetComputerName())="CAJAB1-PC"
              ::oSQLFacturas:HABITACION:= "Base 1"
         CASE Upper(GetComputerName())="PEDIDOSB1-PC" //PedidosB1-PC
              ::oSQLFacturas:HABITACION:= "Domi 1"
         CASE Upper(GetComputerName())="OFICINA-PC"
              ::oSQLFacturas:HABITACION:= "Matriz"
         OTHER
              ::oSQLFacturas:HABITACION:= GetComputerName()
      ENDCASE
   ENDIF
   ::oSQLFacturas:Update()

   cSQLQuery := "SELECT * FROM vtaxmesh WHERE " + ;
                "fecha='" + cFechaVenta + "' AND " + ;
                "cajas='" + cID_Caja + "' AND " + ;
                "cuenta=" + AllTrim(Str(nCuenta))
   ADSRunSQL( "ventasfac", cSQLQuery,, AppData:oAdsDSMain:hConnect )
   DBSelectArea("ventasfac")
   IF RecordLock("ventasfac")
      ventasfac->SALDO_FAC:= ventasfac->SALDO_FAC - ::oNE_TotalVenta:value
      ventasfac->FACTURADO:= "X"
      ventasfac->( DBUnlock() )
   ENDIF
   cSQLQuery:= "SELECT * FROM facturae WHERE "+;
               "ejercicio='"+StrZero(Year(::oSQLFacturas:fecha_factura),4)+"' and "+;
               "fol_factu='"+AllTrim(::oSQLFacturas:FOLIO_FACTURA)+"'"
   ADSRunSQL( "facturm", cSQLQuery,, AppData:oAdsDSMain:hConnect )
   DBSelectArea("facturm")
   IF AddRecord("facturm")
      facturM->EJERCICIO := StrZero( Year(::oSQLFacturas:FECHA_FACTURA), 4 )
      facturM->SERIE     := AllTrim(::oSQLFacturas:HABITACION)
      facturM->FOL_FACTU := AllTrim(::oSQLFacturas:FOLIO_FACTURA)
      facturM->FEC_FACTU := ::oSQLFacturas:FECHA_FACTURA
      facturM->HORA_FACTU:= ::oSQLFacturas:HORA_FACTURA
      facturM->TIP_FACTU := ::oSQLFacturas:TIPO_CONSUMO
      facturM->CON_IVA   := IF( ::oSQLFacturas:IVA > 0, "S", "N" )
      facturM->TIP_IVA   := "1"
      facturM->CAJA      := ventasfac->CAJAS
      facturM->TURNO     := ventasfac->TURNO
      facturM->FOL_CUENTA:= AllTrim(Str(nCuenta))
      facturM->CUENTA_TARJETA:= ventasfac->NUM_TARJETA
      facturM->FORMA_PAGO:= "PAGO EN UNA SOLA EXHIBICION"
      facturM->FEC_CUENTA:= CToD(ventasfac->FECHA)
      facturM->IMP_CUENTA:= ventasfac->TOTAL
      facturM->RFC_CLIEN := ::oSQLFacturas:RFC_CLIENTE
      facturM->SAT_CLIEN := ::oSQLFacturas:RFC_CLIENTE
      facturM->NOM1_CLIEN:= ::oSQLFacturas:NOM_CLIENTE
      facturM->NOM2_CLIEN:= ""
      facturM->DOM1_CLIEN:= ::oSQLFacturas:DOM_CLIENTE
      facturM->DOM2_CLIEN:= ""
      facturM->NUM_INT   := ""
      facturM->NUM_EXT   := ""
      facturM->COL_CLIEN := ""
      facturM->COP_CLIEN := ""
      facturM->LOC_CLIEN := ""
      facturM->MUN_CLIEN := ""
      facturM->CIU_CLIEN := ""
      facturM->EDO_CLIEN := ""
      facturM->PAIS_CLIEN:= ""
      facturM->SUBTOTAL  := ::oSQLFacturas:SUMATORIA
      facturM->IVA       := ::oSQLFacturas:IVA
      facturM->TOTAL     := ::oSQLFacturas:TOTAL
      facturM->RECNO_CLIENTE:= 0
      facturM->STATUS    := "A"
      facturM->CAJERO    := ""
      facturM->( DBUnlock() )
   ENDIF
   ::CalculaTotal( .T. )
   WaitOff()

RETURN .T.

//------------------------------------------------------------------------------
METHOD ImportarTotalOG( oSender ) CLASS TFormFacturas
//------------------------------------------------------------------------------
   LOCAL cSQLQuery,aParams,xTimeOut,aAutoriza,dFechaFactura,cID_Caja,cCuenta
   LOCAL cFechaVenta,nTotFacturado,aVigencia

   IF Len( ::oCbxCajas:aItems ) = 0
      ::oCbxCajas:SetFocus()
      RETURN .F.
   ENDIF
   WaitOn( "Buscando cuenta en Oregano Gourmnet.." )
   IF ::oSQLEmpresas:NIF == "MACI6811069T8"
      IF Upper(GetComputerName())="PEDIDOSB1-PC"
         cID_Caja:= ::aCajas[ 2, 1]
      ELSE
         cID_Caja:= ::aCajas[::oCbxCajas:nIndex, 1]
      ENDIF
   ELSE
      cID_Caja:= ::aCajas[ 1, 1]
   ENDIF
   cCuenta:= AllTrim(Str(Val(::oED_FolioVenta:Value)))
   cFechaVenta:= DToC(::oED_FechaVenta:Value)
   nTotFacturado:= 0
   IF !Empty( AllTrim( ::oED_FolioVenta:Value ) )
      cSQLQuery:= "SELECT * FROM empresa"
      IF ! ADSRunSQL( "setups", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         WaitOff()
         RETURN .F.
      ENDIF
      IF cID_Caja!="01"
         cSQLQuery:= "SELECT * FROM vtaxpedh WHERE " + ;
                     "fecha='" + cFechaVenta + "' AND " + ;
                     "cajas='" + cID_Caja + "' AND " + ;
                     "cuenta=" + cCuenta
      ELSE
         cSQLQuery:= "SELECT * FROM vtaxmesh WHERE " + ;
                     "fecha='" + cFechaVenta + "' AND " + ;
                     "cajas='" + cID_Caja + "' AND " + ;
                     "cuenta=" + cCuenta
      ENDIF
      IF ! ADSRunSQL( "ventasfac", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         WaitOff()
         MsgStop( "No Existe el Número de Venta.., Por Favor Verifique el Folio"+CRLF+;
                  cSQLQuery, "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      dbSelectArea( "ventasfac" )
      IF RecCount() = 0
         WaitOff()
         MsgStop( "No Existe el Número de Venta.., Por Favor Verifique el Folio"+CRLF+;
                  cSQLQuery, "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      /*
      IF ventasfac->STATUS != "B"
         WaitOff()
         MsgStop( "La Venta No Ha Sido Cobrada, En Oregano-Gourmet", "Factura-Electrónica" )
         RETURN .F.
      ENDIF
      */
      IF !Empty( setups->TIMEOUTFAC )
         xTimeOut := TimeDiff( ventasfac->SALIDA, Left( Time(),5 )  )
         IF xTimeOut > setups->TIMEOUTFAC
            WaitOff()
            MsgStop( "Venta Fuera de Tiempo para Facturación", "Oregano software..." )
            RETURN .F.
         ENDIF
      ENDIF
      aVigencia:= ft_Elapsed( CTOD(ventasfac->FECHA), ::oED_FechaFactura:Value, ;
                              ventasfac->SALIDA+":00", Time() )
      IF aVigencia[2,2] > 36
         WaitOff()
         MsgStop( "VENTA FUERA DE TIEMPO PARA FACTURACIÓN", "Oregano software..." )
         RETURN .F.
      ENDIF
      cSQLQuery:= "SELECT * FROM facturae WHERE "+;
                  "ejercicio='"+StrZero(Year(::oSQLFacturas:fecha_factura),4)+"' and "+;
                  "fol_cuenta='"+cCuenta+"'"
      IF ! ADSRunSQL( "facturadas", cSQLQuery,, AppData:oAdsDSMain:hConnect )
      ENDIF
      DBSelectArea( "facturadas"); DBGoTop()
      DO WHILE !Eof()
         nTotFacturado:= nTotFacturado + facturadas->TOTAL
         DBSkip()
      ENDDO
      IF ventasfac->TOTAL==nTotFacturado
         WaitOff()
         MsgStop( "La Cuenta ya se Encuentra Facturada en su Totalidad"+CRLF+;
                  "Total Venta: "+AllTrim(Str(ventasfac->TOTAL))+ " Total Facturado: "+AllTrim(Str(nTotFacturado)) , "Oregano software..." )
         RETURN .F.
      ENDIF
      IF cID_Caja!="01"
         cSQLQuery := "SELECT * FROM detxpedh WHERE " + ;
                      "fecha='" + cFechaVenta + "' AND " + ;
                      "cajas='" + cID_Caja + "' AND " + ;
                      "cuenta=" + cCuenta
      ELSE
         cSQLQuery := "SELECT * FROM detxmesh WHERE " + ;
                      "fecha='" + cFechaVenta + "' AND " + ;
                      "cajas='" + cID_Caja + "' AND " + ;
                      "cuenta=" + cCuenta
      ENDIF
      IF ! ADSRunSQL( "detalle", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         WaitOff()
         MsgStop( "No Existen Productos en la Venta..,Por Favor Verifique el Folio", "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      WaitOff()
      IF cID_Caja!="01"
         ::oNE_TotalVenta:Value:= ventasfac->SALDO_FAC
         ::oNE_ImportePropina:Value:= ventasfac->propitar
      ELSE
         ::oNE_TotalVenta:Value:= ventasfac->SALDO_FAC
         ::oNE_ImportePropina:Value:= ventasfac->propitar
         ::oED_CuentaPago:Value:= ventasfac->num_tarjeta
         IF ventasfac->tipo_tarjeta="Debito"
            ::oCbxMetodoPago:nIndex:= 8
         ELSEIF ventasfac->tipo_tarjeta="Credito"
            ::oCbxMetodoPago:nIndex:= 4
         ENDIF
      ENDIF
      ::oNE_TotalVenta:Refresh()
      IF ventasfac->SALDO_FAC <= 0
         MsgStop( "Venta ya facturada..,Por Favor Verifique el Folio"+CRLF+;
                  "Saldo por Facturar: "+AllTrim(Str(ventasfac->SALDO_FAC)), "OreganoGoourmet" )
         RETURN .F.
      ENDIF
   ENDIF
   ::oBtnImportarVenta:lEnabled:= .T.

RETURN .T.

//------------------------------------------------------------------------------
METHOD ImportarTotalOGTouch( oSender ) CLASS TFormFacturas
   LOCAL cSQLQuery, oSQLVenta

   cSQLQuery := "SELECT * FROM mesas_historico WHERE " + ;
                "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
                "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
   oSQLVenta := AppData:oDSOreGTouch:Query( cSQLQuery )
   oSQLVenta:Open()
   IF oSQLVenta:RecCount() > 0
      ::oNE_TotalVenta:Value := oSQLVenta:subtotal
      ::oNE_ImportePropina:Value:= oSQLVenta:propina_tarjeta
      ::oED_CuentaPago:Value:= oSQLVenta:numero_tarjeta
      IF oSQLVenta:tipo_tarjeta="Debito"
         ::oCbxMetodoPago:nIndex:= 8
      ELSEIF oSQLVenta:tipo_tarjeta="Credito"
         ::oCbxMetodoPago:nIndex:= 4
      ENDIF
      ::oNE_TotalVenta:Refresh()
   ELSE
      MsgStop( "EL FOLIO DE VENTA, NO EXISTE EN LA FECHA INDICADA" )
      RETURN .F.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImportarVentasOGTouch( oSender ) CLASS TFormFacturas
   LOCAL cSQLQuery,nIVA,nImporte,xTimeOut,aClientes,nFolioFactura,cID_Caja
   LOCAL cTiempo,aDetalle,cSalida,cFechaVenta,nCuenta,oSQLVentas

   WaitOn( "Grabando Factura.." )
   IF ::oCbxTipoConsumo:cText == "Consumo"
      ::GrabarConsumoOGTouch()
   ELSE
      IF ::oCbxTipoConsumo:cText == "Detallado"
      ENDIF
   ENDIF
   cSQLQuery := "SELECT tot_facturado FROM mesas_historico WHERE " + ;
                "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
                "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
   nImporte:= AppData:oDSOreGTouch:QueryValue( cSQLQuery )
   IF ValType( nImporte )="N"
      nImporte:= nImporte + ::oNE_TotalVenta:Value
      cSQLQuery := "UPDATE mesas_historico SET " + ;
                   "tot_facturado='" + AllTrim(Str(nImporte) ) + "' " + ;
                   "WHERE " + ;
                   "folio_venta='" + AllTrim( ::oED_FolioVenta:Value ) + "' AND " + ;
                   "fecha_venta='" + DToS( ::oED_FechaVenta:Value ) + "'"
      AppData:oDSOreGTouch:Execute( cSQLQuery )
   ENDIF
   IF !::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Edit()
   ENDIF
   ::oSQLFacturas:total_venta:= ::oNE_TotalVenta:Value
   ::oSQLFacturas:propina_venta:= ::oNE_ImportePropina:Value
   ::oSQLFacturas:Update()

   ::CalculaTotal( .T. )

   WaitOff()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalleOG( cTipoConsumo ) CLASS TFormFacturas
//------------------------------------------------------------------------------
   LOCAL cSQLQuery, aClientes, nIVA, nImporte, cFolioFactura, lHayProducto, aReglones
   LOCAL nPrecioIVA,nFolioFactura,nLastFolio,aLastFolios,aFolios,nLen

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF

   IF ::oSQLFacturas:lOnAppend()
      IF !Empty( AllTrim(::oNE_ClaveCliente:value) )
         cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente,domicilio,no_interior,"+ ;
                            "no_exterior,colonia,cod_postal,localidad,municipio," + ;
                            "estado,precio FROM clientes WHERE nif='" + ::oED_RFC:value + "' AND "   + ;
                            "id_cliente='"+ AllTrim(::oNE_ClaveCliente:value) + "'"
      ELSE
         cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente,domicilio,no_interior,"+ ;          // 5
                            "no_exterior,colonia,cod_postal,localidad,municipio,"  + ;          // 10
                            "estado,precio FROM clientes WHERE nif='" + ::oED_RFC:value + "'"
      ENDIF
      nFolioFactura:= ::oSQLEmpresas:FOL_FACTURAS + 1
      nLastFolio:= 0
      cSQLQuery:= "SELECT id_empresa,folio_factura FROM mov_facturas "+;
                  "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                  "ORDER BY id_empresa,folio_factura"
      aLastFolios:= AppData:oSQLiteMain:QueryArray( cSQLQuery )
      nLen:= Len( aLastFolios)
      IF nLen > 0
         FOR EACH aFolios IN aLastFolios
             IF aFolios[1]==AppData:cIDCompany
                aFolios[2]:= Val(aFolios[2])
             ENDIF
         NEXT
         aLastFolios:= ASORT( aLastFolios,, , { | a1,a2 | a1[2] < a2[2] } )
         FOR EACH aFolios IN aLastFolios
             IF aFolios[1] == AppData:cIDCompany
                nLastFolio:= aFolios[2]
             ENDIF
         NEXT
         IF nLastFolio > nFolioFactura
            nFolioFactura:= nLastFolio
         ENDIF
      ENDIF
      ::oSQLEmpresas:Edit()
      ::oSQLEmpresas:FOL_FACTURAS:= nFolioFactura
      ::oSQLEmpresas:Update()
      ::oSQLFacturas:ID_CLIENTE := ::oNE_ClaveCliente:value
      ::oSQLFacturas:RFC_CLIENTE:= ::oED_RFC:value
      ::oSQLFacturas:FOLIO_FACTURA:= StrZero(nFolioFactura,8)
      ::oSQLFacturas:HORA_FACTURA := Time()
      IF ::oNE_ClaveCliente:Value!= NIL
         cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente,domicilio,no_interior,"+ ;          // 5
                     "no_exterior,colonia,cod_postal,localidad,municipio,estado," + ;              // 11
                     "precio,pais "    + ;             // 13
                     "FROM clientes " + ;
                     "WHERE nif='"  + ::oED_RFC:value + "' AND "+;
                     "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
      ELSE
           cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente,domicilio,no_interior,"+ ;          // 5
                       "no_exterior,colonia,cod_postal,localidad,municipio,estado," + ;              // 11
                       "precio,pais " + ;
                       "FROM clientes WHERE nif='" + ::oED_RFC:value + "'"
      ENDIF
      aClientes:= AppData:oSQLiteMain:QueryArray( cSQLQuery )
      IF Len( aClientes ) > 0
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
            ::oSQLFacturas:nom_cliente:= aClientes[1, 3]
            ::oSQLFacturas:dom_cliente:= aClientes[1, 4]
            ::oSQLFacturas:num_int_cliente:= aClientes[1, 5]
            ::oSQLFacturas:num_ext_cliente:= aClientes[1, 6]
            ::oSQLFacturas:col_cliente:= aClientes[1, 7]
            ::oSQLFacturas:codpos_cliente:= aClientes[1, 8]
            ::oSQLFacturas:loc_cliente:= aClientes[1, 9]
            ::oSQLFacturas:mun_cliente:= aClientes[1,10]
            ::oSQLFacturas:edo_cliente:= aClientes[1,11]
            ::oSQLFacturas:precio_cliente:= aClientes[1,12]
            ::oSQLFacturas:pais_cliente:= aClientes[1,13]
      ENDIF
      ::oSQLFacturas:Update()
   ENDIF
   cSQLQuery:= "SELECT iva,precio,producto,unidad FROM catprodu "+;
               "WHERE producto='"+ AllTrim(detalle->PRODUCTO) + "'"
   aReglones:= AppData:oAdsDSMain:QueryArray( cSQLQuery )

   cSQLQuery:= "SELECT id_item FROM articulos WHERE id_item='"+ AllTrim(detalle->PRODUCTO) + "'"
   cSQLQuery:= AppData:oSQLiteMain:QueryValue(cSQLQuery)
   IF cSQLQuery == NIL
      ::oSQLItems:AddNew()
      ::oSQLItems:id_item    := detalle->PRODUCTO
      ::oSQLItems:nombre_item:= detalle->NOMB_PROD
      ::oSQLItems:uni_entrada:= detalle->IMPORTE
      ::oSQLItems:Update()
   ENDIF
   /*-------------------------------------------------------*/
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa   := ::oSQLFacturas:id_empresa
   ::oSQLDetalle:folio_factura:= ::oSQLFacturas:folio_factura
   ::oSQLDetalle:fecha_factura:= ::oSQLFacturas:fecha_factura
   /*-------------------------------------------------------*/
   lHayProducto:= .F.
   IF aReglones != NIL
      IF Len( aReglones ) > 0
         lHayProducto:= .T.
      ENDIF
   ENDIF
   ::oSQLDetalle:cantidad:= detalle->CANTIDAD
   ::oSQLDetalle:id_item := detalle->PRODUCTO
   ::oSQLDetalle:nom_item:= detalle->NOMB_PROD
   IF lHayProducto
      ::oSQLDetalle:tipo_iva:= IF( aReglones[1,1]="S","IVA Incluido", "Sin IVA" )
      ::oSQLDetalle:unidad:= IF( At("MOLIDO",detalle->NOMB_PROD)>0,"KILO","NO APLICA" )
      nPrecioIVA:= ( detalle->PRECIO / 1.16 )
      nIVA      := detalle->PRECIO - nPrecioIVA
   ELSE
      ::oSQLDetalle:tipo_iva:= "IVA Incluido"
      ::oSQLDetalle:unidad:= IF( At("MOLIDO",detalle->NOMB_PROD)>0,"KILO", ;
                                 "NO APLICA" )
      nPrecioIVA:= detalle->PRECIO
      nIVA      := 0
   ENDIF
   ::oSQLDetalle:cantidad  := detalle->CANTIDAD
   ::oSQLDetalle:precio    := Round(detalle->PRECIO,3)
   ::oSQLDetalle:precio_iva:= Round(nPrecioIVA,3)
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:descto1  := 0
   ::oSQLDetalle:descuento:= 0
   ::oSQLDetalle:subtotal:= Round(detalle->PRECIO,3) * detalle->CANTIDAD
   ::oSQLDetalle:subtotal_descuentos:= 0
   ::oSQLDetalle:subtotal_coniva:= Round(nPrecioIVA,3) * detalle->CANTIDAD
   ::oSQLDetalle:iva_importe:= Round(nIVA,3) * detalle->CANTIDAD
   ::oSQLDetalle:total:= detalle->IMPORTE
   ::oSQLDetalle:UpDate()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarConsumoOG() CLASS TFormFacturas
   LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, oEmpresa,nImporte
   LOCAL nSubTotal, aLastFolios, nFolio, nLen, aFolios, nLastFolio, nPrecioIVA

  WaitOn("Grabando datos en sistema..", "Oregano, Software")
  IF ! AppData:oSQLiteMain:Ping()
     WaitOff()
     IF !AppData:oSQLiteMain:ReConectar()
        MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
        RETURN .F.
     ENDIF
  ENDIF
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
                  "pais "        + ;          // 13
                  "FROM clientes " + ;
                  "WHERE nif='"  + AllTrim(::oED_RFC:Value) + "' AND "+;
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
                  "FROM clientes WHERE nif='" + AllTrim(::oED_RFC:Value) + "'"
   ENDIF
   aClientes := AppData:oSQLiteMain:QueryArray( cSQLQuery )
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
      ELSE
         aClientes := { { "","","","","","","",0,"","","","1" } }
         MsgStop("NO EXISTE EL RFC EN EL CATALOGO DE CLIENTES")
         RETURN .F.
      ENDIF
   ELSE
      WaitOff()
      aClientes := { { "","","","","","","",0,"","","","1" } }
      MsgStop("NO EXISTE EL RFC EN EL CATALOGO DE CLIENTES")
      RETURN .F.
   ENDIF
   ::oNE_CodeCliente:Value  := aClientes[ 1, 1 ]
   ::oNE_NombreCliente:Value := aClientes[ 1, 3 ]
   ::oNE_Domicilio:Value := AllTrim( aClientes[ 1, 4 ] )
   ::oNE_NumExt:Value   := AllTrim( aClientes[ 1, 5 ] ) + " " + AllTrim( aClientes[ 1, 6 ] )
   ::oNE_Colonia:Value  := AllTrim( aClientes[ 1, 7 ] )
   ::oNE_CP:Value := aClientes[ 1, 8 ]
   ::oNE_Localidad:Value := AllTrim( aClientes[ 1, 9 ] )
   ::oNE_Municipio:Value := AllTrim( aClientes[ 1, 10 ] )
   ::oNE_Estado:Value   := AllTrim( aClientes[ 1, 11 ] )
   ::oNE_Pais:value     := AllTrim( aClientes[ 1, 13 ] )
   ::lRfcOk             := .T.
   ::cID_Cliente        := aClientes[ 1, 1 ]
   ::oNE_ClaveCliente:Value := aClientes[ 1, 1 ]
   ::oNE_PrecioCliente:Value := aClientes[ 1, 12 ]

   cSQLQuery := "SELECT * FROM empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   oEmpresa := AppData:oSQLiteMain:Query( cSQLQuery )
   oEmpresa:Open()
   IF ::oSQLFacturas:lOnAppend()
      ::oSQLEmpresas:refresh()
      nFolioFactura := ::oSQLEmpresas:FOL_FACTURAS + 1
      nLastFolio := 0
      cSQLQuery := "SELECT id_empresa,folio_factura FROM mov_facturas " + ;
                   "WHERE id_empresa='" + AppData:cIDCompany + "' " + ;
                   "ORDER BY id_empresa,folio_factura"
      aLastFolios := AppData:oSQLiteMain:QueryArray( cSQLQuery )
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
               nLastFolio := aFolios[ 2 ]
            ENDIF
         NEXT
         IF nLastFolio > nFolioFactura
            nFolioFactura := nLastFolio
         ELSE
            IF nLastFolio==nFolioFactura
               nFolioFactura := nLastFolio+1
            ENDIF
         ENDIF
      ENDIF
      ::oSQLEmpresas:Edit()
      ::oSQLEmpresas:FOL_FACTURAS := nFolioFactura
      ::oSQLEmpresas:Update()
      ::oSQLFacturas:ID_CLIENTE := ::oNE_ClaveCliente:Value
      ::oSQLFacturas:RFC_CLIENTE := ::oED_RFC:Value
      ::oSQLFacturas:FOLIO_FACTURA := StrZero( nFolioFactura, 8 )
      IF aClientes != NIL
         IF Len( aClientes ) > 0
            ::oSQLFacturas:nom_cliente := aClientes[ 1, 3 ]
            ::oSQLFacturas:dom_cliente := aClientes[ 1, 4 ]
            ::oSQLFacturas:num_int_cliente := aClientes[ 1, 5 ]
            ::oSQLFacturas:num_ext_cliente := aClientes[ 1, 6 ]
            ::oSQLFacturas:col_cliente := aClientes[ 1, 7 ]
            ::oSQLFacturas:codpos_cliente := aClientes[ 1, 8 ]
            ::oSQLFacturas:loc_cliente := aClientes[ 1, 9 ]
            ::oSQLFacturas:mun_cliente := aClientes[ 1, 10 ]
            ::oSQLFacturas:edo_cliente := aClientes[ 1, 11 ]
         ENDIF
      ENDIF
      ::oSQLFacturas:Update()
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oSQLiteMain
      :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                  "FROM det_facturas AS detalle " + ;
                  "LEFT JOIN articulos AS items ON detalle.id_item = items.id_item " + ;
                  "WHERE detalle.id_empresa='"  + ::oSQLFacturas:id_empresa + "' " + ;
                  "AND detalle.folio_factura='" + ::oSQLFacturas:folio_factura + "' ORDER BY id_empresa,folio_factura"
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            WaitOff()
            MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
               :cLastError, "Error de conexion.." )
            RETURN NIL
         ENDIF
      ENDIF
   END WITH
   IF ::oCbxTipoDeIva:nIndex == 1
      nIVA:=  1 + ( ::oSQLEmpresas:IVA / 100 )
      nImporte:= ::oNE_TotalVenta:value / nIVA
      nPrecioIVA:= nImporte
   ELSEIF ::oCbxTipoDeIva:nIndex == 2
      nIVA:=  ::oNE_TotalVenta:value * ( ::oSQLEmpresas:IVA / 100 )
      nImporte:= ::oNE_TotalVenta:value + nIVA
      nPrecioIVA:= nImporte
   ELSEIF ::oCbxTipoDeIva:nIndex == 3
      nPrecioIVA:= ::oNE_TotalVenta:value
      nIVA:=  0
      nImporte:= ::oNE_TotalVenta:value
   ENDIF
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa   := ::oSQLFacturas:id_empresa
   ::oSQLDetalle:folio_factura := ::oSQLFacturas:folio_factura
   ::oSQLDetalle:fecha_factura := ::oSQLFacturas:fecha_factura
   ::oSQLDetalle:id_item := "CONSU-00"
   ::oSQLDetalle:nom_item := "CONSUMO DE ALIMENTOS"
   ::oSQLDetalle:tipo_iva := "IVA Incluido"
   ::oSQLDetalle:unidad := "NO APLICA"

   ::oSQLDetalle:tipo_iva:= ::oCbxTipoDeIva:cText
   ::oSQLDetalle:cantidad:= 1
   ::oSQLDetalle:precio:= ::oNE_TotalVenta:value
   ::oSQLDetalle:precio_iva:= nPrecioIVA
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:descto1   := 0
   ::oSQLDetalle:descuento := 0

   IF ::oCbxTipoDeIva:cText == "IVA Incluido"
      nIVA:=  ::oNE_TotalVenta:value - nPrecioIVA
      ::oSQLDetalle:iva_importe:= nIVA * 1
      ::oSQLDetalle:total:= nPrecioIVA * 1
      ::oSQLDetalle:subtotal:= ::oNE_TotalVenta:value
      ::oSQLDetalle:subtotal_coniva:= nPrecioIVA * 1

   ELSEIF ::oCbxTipoDeIva:cText == "Mas IVA"
      nIVA:=  ::oNE_TotalVenta:value * ( ::oSQLEmpresas:IVA / 100 )
      ::oSQLDetalle:iva_importe:= nIVA * 1
      ::oSQLDetalle:total:= ::oNE_TotalVenta:value * 1
      ::oSQLDetalle:subtotal:= ::oNE_TotalVenta:value
      ::oSQLDetalle:subtotal_coniva:= ::oNE_TotalVenta:value * 1

   ELSEIF ::oCbxTipoDeIva:cText == "Sin IVA"
      ::oSQLDetalle:iva_importe:= 0
      ::oSQLDetalle:total:= ::oNE_TotalVenta:value
      ::oSQLDetalle:subtotal:= ::oNE_TotalVenta:value
      ::oSQLDetalle:subtotal_coniva:= ::oNE_TotalVenta:value
   ENDIF
   ::oSQLDetalle:Update()
   WaitOff()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarDetalleOGTouch( cTipoConsumo ) CLASS TFormFacturas
//------------------------------------------------------------------------------
   LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, oEmpresa
   LOCAL nSubTotal, aLastFolios, nFolio, nLen, aFolios, nLastFolio, nPrecioIVA

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
  IF ! AppData:oSQLiteMain:Ping()
     WaitOff()
     IF !AppData:oSQLiteMain:ReConectar()
        MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
        RETURN .F.
     ENDIF
  ENDIF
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
                     "pais "        + ;          // 13
                     "FROM clientes " + ;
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
                     "FROM clientes WHERE nif='" + AllTrim(::oED_RFC:Value) + "'"
      ENDIF
   aClientes := AppData:oSQLiteMain:QueryArray( cSQLQuery )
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
      ELSE
         WaitOff()
         aClientes := { { "","","","","","","",0,"","","","1" } }
         MsgStop("NO EXISTE EL RFC EN EL CATALOGO DE CLIENTES")
         RETURN .F.
      ENDIF
   ELSE
      WaitOff()
      aClientes := { { "","","","","","","",0,"","","","1" } }
      MsgStop("NO EXISTE EL RFC EN EL CATALOGO DE CLIENTES")
      RETURN .F.
   ENDIF
   ::oNE_CodeCliente:Value  := aClientes[ 1, 1 ]
   ::oNE_NombreCliente:Value := aClientes[ 1, 3 ]
   ::oNE_Domicilio:Value := AllTrim( aClientes[ 1, 4 ] )
   ::oNE_NumExt:Value   := AllTrim( aClientes[ 1, 5 ] ) + " " + AllTrim( aClientes[ 1, 6 ] )
   ::oNE_Colonia:Value  := AllTrim( aClientes[ 1, 7 ] )
   ::oNE_CP:Value := aClientes[ 1, 8 ]
   ::oNE_Localidad:Value := AllTrim( aClientes[ 1, 9 ] )
   ::oNE_Municipio:Value := AllTrim( aClientes[ 1, 10 ] )
   ::oNE_Estado:Value   := AllTrim( aClientes[ 1, 11 ] )
   ::oNE_Pais:value     := AllTrim( aClientes[ 1, 13 ] )
   ::lRfcOk             := .T.
   ::cID_Cliente        := aClientes[ 1, 1 ]
   ::oNE_ClaveCliente:Value := aClientes[ 1, 1 ]
   ::oNE_PrecioCliente:Value := aClientes[ 1, 12 ]

   cSQLQuery := "SELECT * FROM empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   oEmpresa := AppData:oSQLiteMain:Query( cSQLQuery )
   oEmpresa:Open()
   WaitOff()
   IF ::oSQLFacturas:lOnAppend()
      ::oSQLEmpresas:refresh()
      nFolioFactura := ::oSQLEmpresas:FOL_FACTURAS + 1
      nLastFolio := 0
      cSQLQuery := "SELECT id_empresa,folio_factura FROM mov_facturas " + ;
         "WHERE id_empresa='" + AppData:cIDCompany + "' " + ;
         "ORDER BY id_empresa,folio_factura"
      aLastFolios := AppData:oSQLiteMain:QueryArray( cSQLQuery )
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
               nLastFolio := aFolios[ 2 ]
            ENDIF
         NEXT
         IF nLastFolio > nFolioFactura
            nFolioFactura := nLastFolio
         ENDIF
      ENDIF
      ::oSQLEmpresas:Edit()
      ::oSQLEmpresas:FOL_FACTURAS := nFolioFactura
      ::oSQLEmpresas:Update()

      ::oSQLFacturas:ID_CLIENTE := ::oNE_ClaveCliente:Value
      ::oSQLFacturas:RFC_CLIENTE := ::oED_RFC:Value
      ::oSQLFacturas:FOLIO_FACTURA := StrZero( nFolioFactura, 8 )

      IF aClientes != NIL
         IF Len( aClientes ) > 0
            ::oSQLFacturas:nom_cliente := aClientes[ 1, 3 ]
            ::oSQLFacturas:dom_cliente := aClientes[ 1, 4 ]
            ::oSQLFacturas:num_int_cliente := aClientes[ 1, 5 ]
            ::oSQLFacturas:num_ext_cliente := aClientes[ 1, 6 ]
            ::oSQLFacturas:col_cliente := aClientes[ 1, 7 ]
            ::oSQLFacturas:codpos_cliente := aClientes[ 1, 8 ]
            ::oSQLFacturas:loc_cliente := aClientes[ 1, 9 ]
            ::oSQLFacturas:mun_cliente := aClientes[ 1, 10 ]
            ::oSQLFacturas:edo_cliente := aClientes[ 1, 11 ]
         ENDIF
      ENDIF
      ::oSQLFacturas:Update()
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oSQLiteMain
      :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                  "FROM det_facturas AS detalle " + ;
                  "LEFT JOIN articulos AS items ON detalle.id_item = items.id_item " + ;
                  "WHERE detalle.id_empresa='"  + ::oSQLFacturas:id_empresa + "' " + ;
                  "AND detalle.folio_factura='" + ::oSQLFacturas:folio_factura + "' ORDER BY id_empresa,folio_factura"
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            WaitOff()
            MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
               :cLastError, "Error de conexion.." )
            RETURN NIL
         ENDIF
      ENDIF
   END WITH

   IF ::lAddEdit
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa   := ::oSQLFacturas:id_empresa
      ::oSQLDetalle:folio_factura := ::oSQLFacturas:folio_factura
      ::oSQLDetalle:fecha_factura := ::oSQLFacturas:fecha_factura
   ELSE
      ::oSQLDetalle:Edit()
   ENDIF

   nPrecioIVA := ( ::oNE_TotalVenta:value / 1.16 )

   ::oSQLDetalle:id_item := "CONSU-00"
   ::oSQLDetalle:nom_item := "CONSUMO DE ALIMENTOS"
   ::oSQLDetalle:tipo_iva := "IVA Incluido"
   ::oSQLDetalle:unidad := "NO APLICA"

   ::oSQLDetalle:cantidad := 1
   ::oSQLDetalle:precio := ::oNE_TotalVenta:value
   ::oSQLDetalle:precio_iva := nPrecioIVA
   ::oSQLDetalle:precio_descto := 0
   ::oSQLDetalle:descto1 := 0
   ::oSQLDetalle:descuento := 0
   ::oSQLDetalle:subtotal := nPrecioIVA
   ::oSQLDetalle:subtotal_descuentos := 0
   ::oSQLDetalle:subtotal_coniva := nPrecioIVA
   ::oSQLDetalle:iva_importe := ::oNE_TotalVenta:value - nPrecioIVA
   ::oSQLDetalle:total := ::oNE_TotalVenta:Value

   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD GrabarConsumoOGTouch() CLASS TFormFacturas
   LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, oEmpresa,nImporte
   LOCAL nSubTotal, aLastFolios, nFolio, nLen, aFolios, nLastFolio, nPrecioIVA

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
  IF ! AppData:oSQLiteMain:Ping()
     WaitOff()
     IF !AppData:oSQLiteMain:ReConectar()
        MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
        RETURN .F.
     ENDIF
  ENDIF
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
                  "pais "        + ;          // 13
                  "FROM clientes " + ;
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
                  "FROM clientes WHERE nif='" + AllTrim(::oED_RFC:Value) + "'"
   ENDIF
   aClientes := AppData:oSQLiteMain:QueryArray( cSQLQuery )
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
   ENDIF
   cSQLQuery := "SELECT * FROM empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   oEmpresa := AppData:oSQLiteMain:Query( cSQLQuery )
   oEmpresa:Open()
   WaitOff()
   IF ::oSQLFacturas:lOnAppend()
      ::oSQLEmpresas:refresh()
      nFolioFactura := ::oSQLEmpresas:FOL_FACTURAS + 1
      nLastFolio := 0
      cSQLQuery := "SELECT id_empresa,folio_factura FROM mov_facturas " + ;
                   "WHERE id_empresa='" + AppData:cIDCompany + "' " + ;
                   "ORDER BY id_empresa,folio_factura"
      aLastFolios := AppData:oSQLiteMain:QueryArray( cSQLQuery )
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
               nLastFolio := aFolios[ 2 ]
            ENDIF
         NEXT
         IF nLastFolio > nFolioFactura
            nFolioFactura := nLastFolio
         ENDIF
      ENDIF
      ::oSQLEmpresas:Edit()
      ::oSQLEmpresas:FOL_FACTURAS := nFolioFactura
      ::oSQLEmpresas:Update()

      ::oSQLFacturas:ID_CLIENTE := ::cID_Cliente
      ::oSQLFacturas:RFC_CLIENTE := ::oED_RFC:Value
      ::oSQLFacturas:FOLIO_FACTURA := StrZero( nFolioFactura, 8 )

      IF aClientes != NIL
         IF Len( aClientes ) > 0
            ::oSQLFacturas:nom_cliente := aClientes[ 1, 3 ]
            ::oSQLFacturas:dom_cliente := aClientes[ 1, 4 ]
            ::oSQLFacturas:num_int_cliente := aClientes[ 1, 5 ]
            ::oSQLFacturas:num_ext_cliente := aClientes[ 1, 6 ]
            ::oSQLFacturas:col_cliente := aClientes[ 1, 7 ]
            ::oSQLFacturas:codpos_cliente := aClientes[ 1, 8 ]
            ::oSQLFacturas:loc_cliente := aClientes[ 1, 9 ]
            ::oSQLFacturas:mun_cliente := aClientes[ 1, 10 ]
            ::oSQLFacturas:edo_cliente := aClientes[ 1, 11 ]
         ENDIF
      ENDIF
      ::oSQLFacturas:Update()
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oSQLiteMain
      :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                  "FROM det_facturas AS detalle " + ;
                  "LEFT JOIN articulos AS items ON detalle.id_item = items.id_item " + ;
                  "WHERE detalle.id_empresa='"  + ::oSQLFacturas:id_empresa + "' " + ;
                  "AND detalle.folio_factura='" + ::oSQLFacturas:folio_factura + "' ORDER BY id_empresa,folio_factura"
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            WaitOff()
            MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
               :cLastError, "Error de conexion.." )
            RETURN NIL
         ENDIF
      ENDIF
   END WITH
   IF ::oCbxTipoDeIva:nIndex == 1
      nIVA:=  1 + ( ::oSQLEmpresas:IVA / 100 )
      nImporte:= ::oNE_TotalVenta:value / nIVA
      nPrecioIVA:= nImporte
   ELSEIF ::oCbxTipoDeIva:nIndex == 2
      nIVA:=  ::oNE_TotalVenta:value * ( ::oSQLEmpresas:IVA / 100 )
      nImporte:= ::oNE_TotalVenta:value + nIVA
      nPrecioIVA:= nImporte
   ELSEIF ::oCbxTipoDeIva:nIndex == 3
      nPrecioIVA:= ::oNE_TotalVenta:value
      nIVA:=  0
      nImporte:= ::oNE_TotalVenta:value
   ENDIF
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa   := ::oSQLFacturas:id_empresa
   ::oSQLDetalle:folio_factura := ::oSQLFacturas:folio_factura
   ::oSQLDetalle:fecha_factura := ::oSQLFacturas:fecha_factura
   ::oSQLDetalle:id_item := "CONSU-00"
   ::oSQLDetalle:nom_item := "CONSUMO DE ALIMENTOS"
   ::oSQLDetalle:tipo_iva := "IVA Incluido"
   ::oSQLDetalle:unidad := "NO APLICA"

   ::oSQLDetalle:tipo_iva:= ::oCbxTipoDeIva:cText
   ::oSQLDetalle:cantidad:= 1
   ::oSQLDetalle:precio:= ::oNE_TotalVenta:value
   ::oSQLDetalle:precio_iva:= nPrecioIVA
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:descto1   := 0
   ::oSQLDetalle:descuento := 0

   IF ::oCbxTipoDeIva:cText == "IVA Incluido"
      nIVA:=  ::oNE_TotalVenta:value - nPrecioIVA
      ::oSQLDetalle:iva_importe:= nIVA * 1
      ::oSQLDetalle:total:= nPrecioIVA * 1
      ::oSQLDetalle:subtotal_coniva:= nPrecioIVA * 1

   ELSEIF ::oCbxTipoDeIva:cText == "Mas IVA"
      nIVA:=  ::oNE_TotalVenta:value * ( ::oSQLEmpresas:IVA / 100 )
      ::oSQLDetalle:iva_importe:= nIVA * 1
      ::oSQLDetalle:total:= ::oNE_TotalVenta:value * 1
      ::oSQLDetalle:subtotal_coniva:= ::oNE_TotalVenta:value * 1

   ELSEIF ::oCbxTipoDeIva:cText == "Sin IVA"
      ::oSQLDetalle:iva_importe:= 0
      ::oSQLDetalle:total:= ::oNE_TotalVenta:value
      ::oSQLDetalle:subtotal_coniva:= ::oNE_TotalVenta:value
   ENDIF
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CbxTipoFacturaChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturas
   LOCAL oSQLCajas, cSQLQuery, aCajas, nLenCajas, nn, cID_CAJA

   DO CASE
   CASE ::oCbxTipoFactura:value == "Oregano Gourmet" .OR. ;
         ::oCbxTipoFactura:value == "Oregano Touch"
         ::oSP_DatosCliente:lEnabled := .T.
         ::oSP_DatosCliente:Open()

         ::oED_Descuento:lEnabled := .F.
         ::oED_DiasCredito:lEnabled := .F.

         IF ::lAddChg .AND. !::lEditarFactura
            ::oBV_SIAPedidos:lEnabled := .T.
         ENDIF
         IF ::oED_RFC:Value == "XAXX010101000"
            ::oCbxCajas:lEnabled := .T.
            ::oED_FolioVenta:lEnabled := .T.
            RETURN .T.
         ENDIF
         IF ::oCbxTipoFactura:value == "Oregano Touch"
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
         ELSEIF ::oCbxTipoFactura:value == "Oregano Gourmet"
            IF ! ChkConnection( Self )
               WaitOff()
               RETURN .F.
            ENDIF
            IF ::aCajas=NIL
               IF Len(::aCajas)=0
                  ::aCajas:= {}
                  ::oCbxCajas:aItems:= {}
                  cSQLQuery:= "SELECT id,descrip FROM terminal ORDER BY id"
                  aCajas:= AppData:oAdsDSMain:QueryArray( cSQLQuery )
                  cID_CAJA:= "@"
                  IF aCajas!=NIL
                     nLenCajas:= Len( aCajas )
                     FOR nn:= 1 TO nLenCajas
                         IF cID_CAJA != aCajas[nn,1]
                            AAdd( ::aCajas, { aCajas[nn,1], aCajas[nn,2] } )
                            ::oCbxCajas:AddItem(aCajas[nn,1]+" "+aCajas[nn,2] )
                            cID_CAJA:= aCajas[nn,1]
                         ENDIF
                     NEXT nn
                     IF ::oSQLEmpresas:NIF == "MACI6811069T8"
                        IF Upper(GetComputerName())="PEDIDOSB1-PC"
                           ::oCbxCajas:nIndex:= 2
                        ELSE
                           ::oCbxCajas:nIndex:= 1
                        ENDIF
                     ELSE
                        ::oCbxCajas:nIndex:= 1
                     ENDIF
                  ENDIF
               ENDIF
            ENDIF
         ENDIF
         ::RequestState()

   CASE ::oCbxTipoFactura:value == "Normal directa"

      ::oSP_DatosCliente:lEnabled := .T.
      //::oSP_Constructoras:Close()
      //::oSP_TotalesConstrucion:Close()
      ::oSP_DatosCliente:Open()
      ::oBV_SIAPedidos:lEnabled := .F.
      ::oCbxTipoConsumo:lEnabled := .F.

      ::oED_Descuento:lEnabled := .T.
      ::oED_DiasCredito:lEnabled := .T.

   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD CbxTipoFacturaExit( oSender, oNextCtl ) CLASS TFormFacturas

   ::CbxTipoFacturaChange( ::oCbxTipoFactura )

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormFacturas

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
METHOD CbxEjercicioChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturas
   LOCAL cSQLQuery, aYears, aFacturas, aFacs, nPos, dFechaUno, dFechaDos, cFechaUno, cFechaDos
   LOCAL dFecha, nMes, nMesActual, aMeses

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
  IF ! AppData:oSQLiteMain:Ping()
     WaitOff()
     IF !AppData:oSQLiteMain:ReConectar()
        MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
        RETURN .F.
     ENDIF
  ENDIF
   aMeses := { "Enero", ;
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

   dFecha   := "01/" + StrZero( Month( Date() ), 2 ) + "/" + oSender:cText

   dFechaUno := BoM( CToD( dFecha ) )
   dFechaDos := EoM( CToD( dFecha ) )

   cFechaUno := StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero( Month( dFechaUno ), 2 ) + "-" + StrZero( Day( dFechaUno ), 2 )
   cFechaDos := StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero( Month( dFechaDos ), 2 ) + "-" + StrZero( Day( dFechaDos ), 2 )

   ::oTabMeses:aItems := {}

   IF Str( Year( Date() ), 4 ) != oSender:cText
      FOR nMes := 1 TO 12
         ::oTabMeses:AddItem( aMeses[ nMes ] )
      NEXT nMes
      ::oTabMeses:nIndex := Month( Date() )
   ELSE
      nMesActual := Month( Date() )
      FOR nMes := 1 TO nMesActual
         ::oTabMeses:AddItem( aMeses[ nMes ] )
      NEXT nMes
      ::oTabMeses:nIndex := nMesActual
   ENDIF

   WITH OBJECT ::oSQLFacturas
      :oDataSource := AppData:oSQLiteMain
      :cSelect    := "SELECT master.*,catclien.* FROM mov_facturas AS master " + ;
         "LEFT JOIN clientes catclien ON master.id_cliente=catclien.id_cliente" + ;
         " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
         " AND master.fecha_factura>='" + cFechaUno + "'" + ;
         " AND master.fecha_factura<='" + cFechaDos + "'" + ;
         " ORDER BY master.folio_factura"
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
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oSQLiteMain
      :cSelect    := "SELECT * FROM det_facturas WHERE 0"
      :Close()
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            WaitOff()
            MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
               :cLastError, "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      ENDIF
   END
   WaitOff()
   ::oBrwFacturas:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CambiarTotales( oSender ) CLASS TFormFacturas

   WITH OBJECT TFormSubTotales():New()
      :oNE_Sumatoria:Value := ::oNE_Sumatoria:Value
      :oNE_PorCienIVA:Value := 16
      :oNE_ImporteIVA:Value := ::oNE_ImporteIVA:Value
      :oNE_TotalGeneral:Value := ::oNE_TotalGeneral:Value
      :ShowModal()
      IF :nModalResult == mrOK
         IF !::oSQLFacturas:lOnEdit()
            ::oSQLFacturas:Edit()
         ENDIF
         ::oSQLFacturas:SUMATORIA := :oNE_Sumatoria:Value
         ::oSQLFacturas:IVA       := :oNE_ImporteIVA:Value
         ::oSQLFacturas:SUBTOTAL_IVA := :oNE_TotalGeneral:Value
         ::oSQLFacturas:TOTAL     := :oNE_TotalGeneral:Value

         ::oSQLFacturas:DESCUENTOS := 0
         ::oSQLFacturas:SUBTOTAL_DESCUENTO := 0
         ::oSQLFacturas:IVA_PORCIENTO := 16
         ::oSQLFacturas:ISH_PORCIENTO := 0
         ::oSQLFacturas:SUBTOTAL_ISH := 0
         ::oSQLFacturas:ISH          := 0
         IF ::oSQLFacturas:lOnEdit()
            ::oSQLFacturas:Update()
         ENDIF
         ::oBV_Totales:Redraw()
      ENDIF
      :Close()
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD SaveSalesDayOG( nTotalVentas, lFolios, lTieneIVA, cFolios ) CLASS TFormFacturas
 LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, nFolioPedido, oEmpresa
 LOCAL nSubTotal, aLastFolios, nFolio, nLen, aFolios

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
  IF ! AppData:oSQLiteMain:Ping()
     WaitOff()
     IF !AppData:oSQLiteMain:ReConectar()
        MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
        RETURN .F.
     ENDIF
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
                     "pais "        + ;          // 13
                     "FROM clientes " + ;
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
                     "FROM clientes WHERE nif='" + AllTrim(::oED_RFC:Value) + "'"
      ENDIF
   aClientes := AppData:oSQLiteMain:QueryArray( cSQLQuery )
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
      WaitOff()
      aClientes := { { "","","","","","","",0,"","","","1" } }
      MsgStop( "El cliente no existe en el Catalogo, Por favor Verifique.." )
      RETURN .F.
   ENDIF
   cSQLQuery := "SELECT * FROM empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   oEmpresa := AppData:oSQLiteMain:Query( cSQLQuery )
   oEmpresa:Open()
   IF ::oSQLFacturas:lOnAppend()
      ::oSQLEmpresas:refresh()
      nFolioFactura := ::oSQLEmpresas:FOL_FACTURAS + 1
      ::oSQLEmpresas:Edit()
      ::oSQLEmpresas:FOL_FACTURAS := nFolioFactura
      ::oSQLEmpresas:Update()
      cSQLQuery := "SELECT id_empresa,folio_factura FROM mov_facturas " + ;
         "ORDER BY id_empresa,folio_factura"
      aLastFolios := AppData:oSQLiteMain:QueryArray( cSQLQuery )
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
      ::oSQLFacturas:ID_CLIENTE := ::oNE_ClaveCliente:Value
      ::oSQLFacturas:RFC_CLIENTE := ::oED_RFC:Value
      ::oSQLFacturas:FOLIO_FACTURA := StrZero( nFolioFactura, 8 )
      ::oSQLFacturas:Update()
   ENDIF
   IF aClientes != NIL
      IF Len( aClientes ) > 0
         IF !::oSQLFacturas:lOnEdit()
            ::oSQLFacturas:Edit()
         ENDIF
         ::oSQLFacturas:nom_cliente := aClientes[ 1, 3 ]
         ::oSQLFacturas:dom_cliente := aClientes[ 1, 4 ]
         ::oSQLFacturas:num_int_cliente := aClientes[ 1, 5 ]
         ::oSQLFacturas:num_ext_cliente := aClientes[ 1, 6 ]
         ::oSQLFacturas:col_cliente := aClientes[ 1, 7 ]
         ::oSQLFacturas:codpos_cliente := aClientes[ 1, 8 ]
         ::oSQLFacturas:loc_cliente := aClientes[ 1, 9 ]
         ::oSQLFacturas:mun_cliente := aClientes[ 1, 10 ]
         ::oSQLFacturas:edo_cliente := aClientes[ 1, 11 ]
         IF ::oSQLFacturas:lOnEdit()
            ::oSQLFacturas:UpDate()
         ENDIF
      ENDIF
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oSQLiteMain
      :cSelect := "SELECT detalle.*,items.nombre_item " + ;
         "FROM det_facturas AS detalle " + ;
         "LEFT JOIN articulos AS items ON detalle.id_item = items.id_item " + ;
         "WHERE detalle.id_empresa='"  + ::oSQLFacturas:id_empresa + "' " + ;
         "AND detalle.folio_factura='" + ::oSQLFacturas:folio_factura + "' ORDER BY id_empresa,folio_factura"
      IF :lOpen
         :Close()
      ENDIF
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            WaitOff()
            MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
               :cLastError, "Error de conexion.." )
            RETURN NIL
         ENDIF
      ENDIF
   END WITH
   WaitOff()
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa   := ::oSQLFacturas:id_empresa
   ::oSQLDetalle:folio_factura := ::oSQLFacturas:folio_factura
   ::oSQLDetalle:fecha_factura := ::oSQLFacturas:fecha_factura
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
METHOD Generar_PDF( oSender ) CLASS TFormFacturas
   LOCAL cFilePDF,cMes_Anio,cDirXML,cDirPDF,cFileXMl,handle,cXMLBody

   cMes_Anio:= Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
               StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   cDirPDF:= SetGetDirPDF( cMes_Anio ) + "\"

   cFileXMl:= cDirXML + "\" +;
               AllTrim( ::oSQLEmpresas:NIF ) + ;
               AllTrim( ::oSQLFacturas:SERIE ) + ;
               AllTrim( ::oSQLFacturas:FOLIO_FACTURA ) + ".XML"
   IF !hb_FileExists(cFileXMl)
      handle := hb_FCreate(cFileXMl, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
      IF handle == F_ERROR
         // MsgStop("No fue posible crear el XML")
         // RETURN .F.
      ENDIF
      cXMLBody:= Alltrim(::oSQLFacturas:XML_PAC)
      FWrite( handle,cXMLBody,Len(cXMLBody) )
      FClose( handle )
   ELSE
      IF ::oSQLFacturas:XML_PAC!=NIL
         IF !Empty(Alltrim(::oSQLFacturas:XML_PAC))
            handle := hb_FCreate(cFileXMl, FC_NORMAL, FO_DENYNONE + FO_READWRITE )
            IF handle == F_ERROR
               // MsgStop("No fue posible crear el XML")
               // RETURN .F.
            ENDIF
            cXMLBody:= Alltrim(::oSQLFacturas:XML_PAC)
            FWrite( handle,cXMLBody,Len(cXMLBody) )
            FClose( handle )
         ENDIF
      ENDIF
   ENDIF
   //
   WITH OBJECT TFacturaPDF():Create()
      :New( cFileXMl, cDirPDF, ::oSQLFacturas:PROPINA_VENTA)
      cFilePDF := :cFilePDF
      IF ::oSQLFacturas:VIGENTE == "X"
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
METHOD BrwFacturasRClick( oSender, nKeys, nCol, nRow ) CLASS TFormFacturas
   LOCAL hXML, xVarAuxiliar, hCFD, cFileXML, cMes_Anio, cDirXML

   IF MsgNoYes( "Desea recuperar los datos del XML" )

      cMes_Anio := Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA ) ) + "_" + ;
         StrZero( Year( ::oSQLFacturas:FECHA_FACTURA ), 4 )

      cDirXML := SetGetDirXML( cMes_Anio )

      cFileXML := cDirXML + "\" + AllTrim( ::oSQLEmpresas:NIF ) + ;
         AllTrim( ::oSQLFacturas:SERIE ) + ;
         AllTrim( ::oSQLFacturas:FOLIO_FACTURA ) + ".XML"

      hXML := 0
      IF !hb_FileExists( cFileXML )
         MsgStop( "ERROR! No Existe! el archivo XML" + CRLF + cFileXML )
         RETURN .F.
      ENDIF

      hXML := cfdi_xml_cargar( hXML, cFileXML )
      IF ! HB_ISPOINTER( hXML )
         MsgStop( "ERROR! No es posible abrir el archivo XML" + CRLF + cFileXML )
         RETURN .F.
      ENDIF

      IF ! HB_ISPOINTER( hXML )
         MsgStop( "ERROR! No es posible abrir el archivo XML" + CRLF + cFileXML )
         RETURN .F.
      ENDIF

      hCFD := { => }

      hCFD[ "cfdi_certi_cfd" ] := ""
      hCFD[ "cfdi_certi_sat" ] := ""
      hCFD[ "cfdi_sello_sat" ] := ""
      hCFD[ "cfdi_sello_cfd" ] := ""
      hCFD[ "cfdi_cadena" ] := ""

      xVarAuxiliar := cfdi_xml_atributo( hXML, "cfdi:Comprobante", "noCertificado" )
      IF !Empty( xVarAuxiliar )
         hCFD[ "cfdi_certi_cfd" ] := xVarAuxiliar
      ENDIF

      ::oSQLFacturas:Edit()
      ::oSQLFacturas:cadena_timbre := cfdi_cadena_original_sat( hXML )
      ::oSQLFacturas:sello_cfdi := cfdi_sello_cfd( hXML )
      ::oSQLFacturas:sello_timbre := cfdi_sello_sat( hXML )
      ::oSQLFacturas:certificado_cfdi := hCFD[ "cfdi_certi_cfd" ]
      ::oSQLFacturas:certificado_sat := cfdi_numero_certificado_sat( hXML )
      ::oSQLFacturas:fecha_timbrado := cfdi_fecha_timbrado( hXML )
      ::oSQLFacturas:uuid := cfdi_uuid( hXML )
      ::oSQLFacturas:cadena_original := cfdi_cadena_original_sat( hXML )
      ::oSQLFacturas:UpDate()

   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD NE_TotalVentaExit( oSender, oNextCtl ) CLASS TFormFacturas
   ::oBtnImportarVenta:SetFocus(.t.)
RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnCambiarFechaClick( oSender ) CLASS TFormFacturas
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
METHOD BtnImportarDeOreganoClick( oSender ) CLASS TFormFacturas
  LOCAL cFecha,cSQLQuery

  WaitOn("Conectando con Oregano-Gourmet")
  IF ! ChkConnection( Self )
     WaitOff()
     RETURN .F.
  ENDIF
  IF !ADSRunSQL( "maestro", "SELECT * FROM facturae ORDER BY ejercicio",, AppData:oAdsDSMain:hConnect )
     MsgStop("NO SE PUEDE ABRIR EL ARVCHIVO MAESTRO DE OREGANO")
     RETURN NIL
  ENDIF
  WaitOff()
  WaitOn("Importando facturas..")
  DBSelectArea("MAESTRO");DBGoTop()

  DO WHILE !Eof()
     cFecha:= SubStr(DToC(maestro->FEC_FACTU),4,2)+"/"+;
              SubStr(DToC(maestro->FEC_FACTU),1,2)+"/"+;
              SubStr(DToC(maestro->FEC_FACTU),7,4)
     IF maestro->EJERCICIO=="2015" .OR. maestro->EJERCICIO=="2016"
        cSQLQuery:= "INSERT INTO mov_facturas (" + ;
              "id_empresa,"+;
              "serie,"+;
              "folio_factura,"+;
              "fecha_factura,"+;
              "hora_factura,"+;
              "tipo_factura,"+;
              "tipo_consumo,"+;
              "forma_pago,"+;
              "metodo_pago,"+;
              "cuenta_pago,"+;
              "condiciones_pago,"+;
              "rfc_cliente,"+;
              "nom_cliente,"+;
              "dom_cliente,"+;
              "num_ext_cliente,"+;
              "num_int_cliente,"+;
              "col_cliente,"+;
              "codpos_cliente,"+;
              "loc_cliente,"+;
              "mun_cliente,"+;
              "edo_cliente,"+;
              "pais_cliente,"+;
              "iva_porciento,"+;
              "sumatoria,"+;
              "descuentos,"+;
              "iva,"+;
              "total,"+;
              "estatus,"+;
              "cadena_original,"+;
              "cadena_timbre,"+;
              "sello_cfdi,"+;
              "sello_timbre,"+;
              "certificado_cfdi,"+;
              "certificado_sat,"+;
              "fecha_timbrado,"+;
              "uuid,"+;
              "fecha_timbre,"+;
              "folio_venta,"+;
              "fecha_venta,"+;
              "total_venta,"+;
              "clave_caja )"
    cSQLQuery+= " VALUES('" + ;
                 AppData:cIDCompany+"','"+;
                 AllTrim(maestro->SERIE)+"','"+;
                 maestro->FOL_FACTU+"','"+;
                 dtos(maestro->FEC_FACTU)+"','"+;
                 maestro->HORA_FACTU+"','"+;
                 "Oregano Gourmet"+"','"+;
                 "Consumo"+"','"+;
                 AllTrim(maestro->FORMA_PAGO)+"','"+;
                 AllTrim(maestro->METODO_PAGO)+"','"+;
                 AllTrim(maestro->CUENTA_TARJETA)+"','"+;
                 "CONTADO"+"','"+;
                 maestro->RFC_CLIEN+"','"+;
                 AllTrim(maestro->NOM1_CLIEN)+AllTrim(maestro->NOM2_CLIEN)+"','"+;
                 AllTrim(maestro->DOM1_CLIEN)+AllTrim(maestro->DOM2_CLIEN)+"','"+;
                 maestro->NUM_EXT+"','"+;
                 maestro->NUM_INT+"','"+;
                 maestro->COL_CLIEN+"','"+;
                 AllTrim(maestro->COP_CLIEN)+"','"+;
                 maestro->LOC_CLIEN+"','"+;
                 maestro->MUN_CLIEN+"','"+;
                 maestro->EDO_CLIEN+"','"+;
                 maestro->PAIS_CLIEN+"','"+;
                 "16"+"','"+;
                 alltrim(str(maestro->SUBTOTAL))+"','"+;
                 alltrim(str(maestro->DESCUENTO))+"','"+;
                 alltrim(str(maestro->IVA))+"','"+;
                 alltrim(str(maestro->TOTAL))+"','"+;
                 IF(!Empty(maestro->UUID),"T", "P" )+"','"+;
                 maestro->cCADENAORIGINAL+"','"+;
                 maestro->cCADENATIMBRE+"','"+;
                 maestro->cSELLO+"','"+;
                 maestro->cSELLOSAT+"','"+;
                 maestro->cCERTSAT+"','"+;
                 maestro->cCERTNUMBER+"','"+;
                 maestro->cFECHATIMBRE+"','"+;
                 maestro->UUID+"','"+;
                 maestro->cFECHATIMBRE+"','"+;
                 maestro->FOL_CUENTA+"','"+;
                 IF(!Empty(maestro->FEC_CUENTA),;
                    dtos(maestro->FEC_CUENTA),;
                    dtos(maestro->FEC_FACTU) )+"','"+;
                 AllTrim(Str(maestro->IMP_CUENTA))+"','"+;
                 maestro->CAJA + "')"
        AppData:oSQLiteMain:Execute( cSQLQuery )
        ::oSQLFacturas:Refresh()
        //::oBrwFacturas:Refresh()
        /*

VALUES('SUC01','C         ','14615   ',
'20130721',
'09:53:06',
'Oregano Gourmet',
'Consumo',
'PAGO EN UNA SOLA EXHIBICION                       ',
'EFECTIVO                                          ','                    ','CONTADO','','ACO031008638        ','ACUICOLA LAS CONCHITAS SC DE RL DE CV                                                               ','CARRETERA CARDENAS LA AZUCENA 3RA SECC. KM 75                                                       ','S/N       ','          ','AZUCENA 3ERA SECC                       ','86500','                                        ','H. CARDENAS                             ','TABASCO                                 ','MEXICO                                  ','16','226.72','0.00','36.28','263.00','A','','','','','                                                                                                    ','                                                                                                    ','                                                  ','','                                                                                                    ','                                                  ','274255 ','20130721',' [ 2] = Tipo: N Valor: 263.00
        ::oSQLFacturas:AddNew()
        ::oSQLFacturas:id_empresa:= AppData:cIDCompany
        ::oSQLFacturas:serie:= maestro->SERIE
        ::oSQLFacturas:folio_factura:= maestro->FOL_FACTU
        ::oSQLFacturas:fecha_factura:= maestro->FEC_FACTU
        ::oSQLFacturas:hora_factura:= maestro->HORA_FACTU
        ::oSQLFacturas:tipo_factura:= "Oregano Gourmet"
        ::oSQLFacturas:tipo_consumo:= "Consumo"
        ::oSQLFacturas:forma_pago:= maestro->FORMA_PAGO
        ::oSQLFacturas:metodo_pago:= maestro->METODO_PAGO
        ::oSQLFacturas:cuenta_pago:= maestro->CUENTA_TARJETA
        ::oSQLFacturas:condiciones_pago:= "CONTADO"
        ::oSQLFacturas:id_cliente:= ""
        ::oSQLFacturas:rfc_cliente:= maestro->RFC_CLIEN
        ::oSQLFacturas:nom_cliente:= maestro->NOM1_CLIEN + maestro->NOM2_CLIEN
        ::oSQLFacturas:dom_cliente:= maestro->DOM1_CLIEN+maestro->DOM2_CLIEN
        ::oSQLFacturas:num_ext_cliente:= maestro->NUM_EXT
        ::oSQLFacturas:num_int_cliente:= maestro->NUM_INT
        ::oSQLFacturas:col_cliente:= maestro->COL_CLIEN
        ::oSQLFacturas:codpos_cliente:= AllTrim(maestro->COP_CLIEN)
        ::oSQLFacturas:loc_cliente:= maestro->LOC_CLIEN
        ::oSQLFacturas:mun_cliente:= maestro->MUN_CLIEN
        ::oSQLFacturas:edo_cliente:= maestro->EDO_CLIEN
        ::oSQLFacturas:pais_cliente:= maestro->PAIS_CLIEN
        ::oSQLFacturas:iva_porciento:= 16
        ::oSQLFacturas:sumatoria:= maestro->SUBTOTAL
        ::oSQLFacturas:descuentos:= maestro->DESCUENTO
        ::oSQLFacturas:iva:= maestro->IVA
        ::oSQLFacturas:total:= maestro->TOTAL
        ::oSQLFacturas:estatus:= "A"
        ::oSQLFacturas:cadena_original:= maestro->cCADENAORIGINAL
        ::oSQLFacturas:cadena_timbre:= maestro->cCADENATIMBRE
        ::oSQLFacturas:sello_cfdi:= maestro->cSELLO
        ::oSQLFacturas:sello_timbre:= maestro->cSELLOSAT
        ::oSQLFacturas:certificado_cfdi:= maestro->cCERTSAT
        ::oSQLFacturas:certificado_sat:= maestro->cCERTNUMBER
        ::oSQLFacturas:fecha_timbrado:= maestro->cFECHATIMBRE
        ::oSQLFacturas:hora_timbrado:= ""
        ::oSQLFacturas:uuid:= maestro->UUID
        ::oSQLFacturas:fecha_timbre:= maestro->cFECHATIMBRE
        ::oSQLFacturas:folio_venta:= maestro->FOL_CUENTA
        ::oSQLFacturas:fecha_venta:= maestro->FEC_CUENTA
        ::oSQLFacturas:total_venta:= maestro->IMP_CUENTA
        ::oSQLFacturas:clave_caja:= maestro->CAJA
        ::oSQLFacturas:Update()
        */
     ENDIF
     maestro->( DBSkip() )
  ENDDO
  WaitOff()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxMetodoPagoExit( oSender, oNextCtl ) CLASS TFormFacturas

   IF oSender:value=="04" .OR. oSender:value=="28"
      IF ::oED_RFC:Value=="XAXX010101000"
         ::oED_CuentaPago:Value:= "NO IDENTIFICADO"
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImportarDeSQLiteClick( oSender ) CLASS TFormFacturas
   LOCAL oSQLiteEmpresas,oSQLiteFacturas,oSQLiteDetalle,oSQLiteClientes,dTimbrado
   LOCAL cNameField,nPosField,nLenSTRUCT,xValor,nField,cSQLQuery,nPosType,cFolFactura

   WaitOn("Importando información de SQLite")
   WITH OBJECT ::oSQLiteDS
        //:Connect:= "C:\facturaelectronica\DataBase\FacturaCFDI.db"
        :cConnect:= "H:\DataBase\FacturaCFDI.db"
        :lConnected:= .T.
   END WITH
   /*
   cSQLQuery:= "SELECT * FROM empresas ORDER BY id_empresa"
   oSQLiteEmpresas:= ::oSQLiteDS:Query(cSQLQuery)
   oSQLiteEmpresas:Open()
   nLenSTRUCT:= Len(oSQLiteEmpresas:aFields)
   DO WHILE !oSQLiteEmpresas:EoF()
      ::oSQLEmpresas:AddNew()
      FOR nField:=1 TO nLenSTRUCT
          cNameField:= oSQLiteEmpresas:aFields[nField]:cName
          IF ::oSQLEmpresas:FieldExist(cNameField)
             xValor:= oSQLiteEmpresas:FieldGetByName(cNameField)
             nPosField:= ::oSQLEmpresas:FieldPos(cNameField)
             ::oSQLEmpresas:FieldPut(nPosField,xValor)
          ENDIF
      NEXT
      ::oSQLEmpresas:Update()
      oSQLiteEmpresas:Skip()
   ENDDO
   ::oSQLEmpresas:Refresh()
   */
   cSQLQuery:= "SELECT * FROM mov_facturas ORDER BY id_empresa,folio_factura"
   oSQLiteFacturas:= ::oSQLiteDS:Query(cSQLQuery)
   oSQLiteFacturas:Open()
   nLenSTRUCT:= Len(oSQLiteFacturas:aFields)
   DO WHILE !oSQLiteFacturas:EoF()
      ::oSQLFacturas:AddNew()
      FOR nField:=1 TO nLenSTRUCT
          cNameField:= oSQLiteFacturas:aFields[nField]:cName
          nPosType:= oSQLiteFacturas:FieldPos(cNameField)
          IF ::oSQLFacturas:FieldExist(cNameField)
             IF oSQLiteFacturas:FieldSQLType(nPosType)== "DATE"
                IF cNameField=="fecha_factura"
                   xValor:= oSQLiteFacturas:FieldGetByName("fecha_timbrado")
                   nPosField:= ::oSQLFacturas:FieldPos(cNameField)
                   xValor:= SubStr(xValor, 1, At("T",xValor)-1)
                   xValor:= Right(xValor,2)+"-"+SubStr(xValor,6,2)+"-"+Left(xValor,4)
                   dTimbrado:= CToD(xValor)
                   cFolFactura:= oSQLiteFacturas:folio_factura
                   IF At(".",cFolFactura)>0
                      cFolFactura:= StrZero( Val(oSQLiteFacturas:folio_factura),8 )
                   ENDIF
                   ::oSQLFacturas:fecha_factura:= xValor
                ELSE
                   xValor:= oSQLiteFacturas:FieldGetByName(cNameField)
                   IF !Empty(Right( DToC(xValor),4))
                      xValor:= oSQLiteFacturas:FieldGetByName(cNameField)
                      nPosField:= ::oSQLFacturas:FieldPos(cNameField)
                      ::oSQLFacturas:FieldPut(nPosField,xValor)
                   ENDIF
                ENDIF
             ELSE
                xValor:= oSQLiteFacturas:FieldGetByName(cNameField)
                nPosField:= ::oSQLFacturas:FieldPos(cNameField)
                ::oSQLFacturas:FieldPut(nPosField,xValor)
             ENDIF // huimanguillo 01 917 37 525 00 romana santiago
          ENDIF
      NEXT
      ::oSQLFacturas:Update()
      cSQLQuery:= "UPDATE mov_facturas (fecha_factura) "+;
                  "VALUES('" + DToS(dTimbrado) +"') WHERE "+;
                  "folio_factura='"+cFolFactura+"' AND "+;
                  "fecha_factura<>'"+DToS(dTimbrado)+"'"
      AppData:oSQLiteMain:Execute( cSQLQuery )
      ::oSQLFacturas:Refresh()
      oSQLiteFacturas:Skip()

   ENDDO
   oSQLiteFacturas:Close()
   ::oSQLFacturas:Refresh()
   WaitOff()

RETURN Nil

//------------------------------------------------------------------------------
METHOD GrabarFacturaEnOG( oSender ) CLASS TFormFacturas
   LOCAL cSQLQuery,nTotFacturado

   IF ::oSQLFacturas:folio_venta=NIL
      RETURN .F.
   ENDIF
   IF Empty(::oSQLFacturas:folio_venta)
      RETURN .F.
   ENDIF
   /*
   cSQLQuery:= "SELECT * FROM facturae WHERE " + ;
               "ejercicio='" + StrZero(Year(::oSQLFacturas:fecha_factura)) + "' AND " + ;
               "fec_cuenta='" + DToC(::oSQLFacturas:fecha_venta) + "' AND " + ;
               "fol_cuenta=" + AllTrim(Str(::oSQLFacturas:folio_venta)) + "'"
   IF ! ADSRunSQL( "facturadas", cSQLQuery,, AppData:oAdsDSMain:hConnect )
   ENDIF
   nTotFacturado:= 0
   DBSelectArea( "facturadas"); DBGoTop()
   DO WHILE !Eof()
      nTotFacturado:= nTotFacturado + facturadas->TOTAL
      DBSkip()
   ENDDO
   */
  RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn13GetData( oSender, Value, nImage ) CLASS TFormFacturas
   DO CASE
   CASE Value == "S"; nImage := 6; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   CASE Value == "N"; nImage := 7; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD TesttVigencia( oSender ) CLASS TFormFacturas
   LOCAL aVigencia, dStart, dEnd, cTimeStart, cTimeEnd

   dStart := hb_SToD( "20170218" )
   dEnd   := hb_SToD( "20170219" )
   cTimeStart := "12:00:00"
   cTimeEnd   := Time()

   aVigencia:= ft_Elapsed( dStart, dEnd, cTimeStart, cTimeEnd )

   MsgArray( aVigencia )

RETURN Nil

//------------------------------------------------------------------------------
FUNCTION ft_Elapsed( dStart, dEnd, cTimeStart, cTimeEnd )

   LOCAL nTotalSec, nCtr, nConstant, nTemp, aRetVal[ 4 ][ 2 ]

   IF HB_ISSTRING( dStart )
      cTimeStart := dStart
      dStart     := Date()
   ELSEIF ! HB_ISDATE( dStart )
      dStart     := Date()
   ENDIF
   IF HB_ISSTRING( dEnd )
      cTimeEnd := dEnd
      dEnd     := Date()
   ELSEIF ! HB_ISDATE( dEnd )
      dEnd     := Date()
   ENDIF

   IF ! HB_ISSTRING( cTimeStart )
      cTimeStart := "00:00:00"
   ENDIF
   IF ! HB_ISSTRING( cTimeEnd )
      cTimeEnd   := "00:00:00"
   ENDIF
   nTotalSec := ( dEnd - dStart ) * 86400 + ;
                  Val( cTimeEnd ) *  3600 + ;
                  Val( SubStr( cTimeEnd, At( ":", cTimeEnd ) + 1, 2 ) ) * 60 + ;
                  iif( RAt( ":", cTimeEnd ) == At( ":", cTimeEnd ), 0, ;
                  Val( SubStr( cTimeEnd, RAt( ":", cTimeEnd ) + 1 ) ) ) - ;
                  Val( cTimeStart ) * 3600 - ;
                  Val( SubStr( cTimeStart, At( ":", cTimeStart ) + 1, 2 ) ) * 60 - ;
                  iif( RAt( ":", cTimeStart ) == At( ":", cTimeStart ), 0, ;
                  Val( SubStr( cTimeStart, RAt( ":", cTimeStart ) + 1 ) ) )

   nTemp := nTotalSec
   FOR nCtr := 1 TO 4
      nConstant := iif( nCtr == 1, 86400, iif( nCtr == 2, 3600, iif( nCtr == 3, 60, 1 ) ) )
      aRetVal[ nCtr ][ 1 ] := Int( nTemp / nConstant )
      aRetVal[ nCtr ][ 2 ] := nTotalSec / nConstant
      nTemp -= aRetVal[ nCtr ][ 1 ] * nConstant
   NEXT

   RETURN aRetVal

//------------------------------------------------------------------------------
FUNCTION OpenCommandMsDos( cCommand )
   Local lOk,oShell,xReturn

   lOk:= .t.
   TRY
      oShell:= CreateObject( "WScript.Shell" )
   CATCH
      lOk:=.F.
   END
   IF lOk
      TRY
         xReturn:= oShell:Run( "%ComSpec% /C " + cCommand, 0, .T. )
      CATCH
         lOk:=.f.
         IF xReturn > 0 .and. xReturn <= 32
            MsgStop("Error Windows Run(): " + Str(xReturn) )
         ENDIF
      END
   ENDIF
   oShell:= NIL

RETURN lOk

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormFacturas
   LOCAL cSQLQuery, aItems

  WaitOn("Aperturando tablas del sistema..", "Oregano, Software")
  IF ! AppData:oSQLiteMain:Ping()
     WaitOff()
     IF !AppData:oSQLiteMain:ReConectar()
        MsgStop( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
        RETURN .F.
     ENDIF
  ENDIF
   IF ::oSQLEmpresas:NIF == "MACI6811069T8"
      IF Upper( GetComputerName() ) != "CAJAB1-PC" .AND. ;
         Upper( GetComputerName() ) != "OFICINA-PC"
         WaitOff()
         MsgStop( "Solo en Caja de <Base1> o en <Oficina> Pueden hacer facturas Externas" )
         ::oGB_Cancelar:Click()
         RETURN .F.
      ENDIF
   ENDIF
   IF Empty( AllTrim( ::oED_RFC:Value ) )
      ::oED_RFC:SetFocus()
      WaitOff()
      RETURN .F.
   ENDIF
   cSQLQuery := "SELECT * FROM det_facturas " + ;
                "WHERE id_empresa='"  + ::oSQLFacturas:id_empresa + "'" + ;
                " AND folio_factura='" + ::oSQLFacturas:folio_factura + "' AND 0"
   aItems := AppData:oSQLiteMain:QueryArray( cSQLQuery )
   WaitOff()
   WITH OBJECT TFormPartidas()
      :oSQLEmpresas := ::oSQLEmpresas
      :oSQLFacturas := ::oSQLFacturas
      :oSQLDetalle := ::oSQLDetalle
      :lAddEdit := .T.
      :New()
      :oNE_Cliente := ::oNE_ClaveCliente:Value
      :oNE_RFC := ::oED_RFC:Value
      :nIVA_Empresa := ::oED_IVA:Value
      :oNE_PUCliente := ::oNE_PrecioCliente:Value
      :oED_Precio:Value := 0.00
      IF Len( aItems ) > 0
         :nCaptura := Len( aItems )
      ENDIF
      :ShowModal()
      IF :nModalResult == mrOK
         ::CalculaTotal( .T. )
         :Close()
         ::oBrwDetalle:SetFocus()
      ELSE
         IF :nCaptura > 0
            ::CalculaTotal( .T. )
         ENDIF
         :Close()
      ENDIF
   END WITH
   ::oBtnAddItem:lEnabled   := .T.
   ::oBtnEditItem:lEnabled  := .T.
   ::oBtnDelItem:lEnabled   := .T.
   ::oBtnNotasItem:lEnabled := .T.

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnEditClick( oSender ) CLASS TFormFacturas
   LOCAL cSQLQuery, aItems, nRecno

   nRecno := ::oSQLDetalle:RecNo()
   cSQLQuery := "SELECT id_item,nombre_item,precio0,precio1,precio2,precio3,precio4,precio5,unidad,iva FROM articulos " + ;
      "WHERE id_item='" + ::oSQLDetalle:id_item + "'"
   aItems := AppData:oSQLiteMain:QueryArray( cSQLQuery )

   IF ( aItems == NIL ) .OR. ( Len( aItems ) = 0 )
      MsgAlert( "Artículo NO existe en la tabla... por favor verifique" )
      RETURN .F.
   ENDIF
   WITH OBJECT TFormPartidas()
      :oSQLEmpresas := ::oSQLEmpresas
      :oSQLFacturas := ::oSQLFacturas
      :oSQLDetalle := ::oSQLDetalle
      :oNE_Cliente := ::oNE_ClaveCliente:Value
      :oNE_RFC := ::oED_RFC:Value
      :lAddEdit := .F.
      :nIVA_Empresa := ::oED_IVA:Value
      :oNE_PUCliente := ::oNE_PrecioCliente:Value
      :New()
      :oED_Nombre:Value := ::oSQLDetalle:nom_item
      :oED_Clave:Value := ::oSQLDetalle:id_item
      :oCbxUnidad:cText := ::oSQLDetalle:unidad
      :oED_Cantidad:Value := ::oSQLDetalle:cantidad
      :oED_Precio:Value  := aItems[ 1, 3 ]
      :oNE_PrecioIVA:Value := ::oSQLDetalle:precio_iva
      :oED_PorCienDescto:Value := ::oSQLDetalle:descto1
      :oNE_ImpDescto:Value    := ::oSQLDetalle:descuento
      :oNE_TotalPartida:Value := ::oSQLDetalle:total
      :oBtnNext:lEnabled := .F.
      :nCaptura := 1
      :ShowModal()
      IF :nModalResult == mrOK
         ::CalculaTotal()
         :Close()
      ELSE
         IF :nCaptura > 0
            ::CalculaTotal()
         ENDIF
         :Close()
      ENDIF
   END WITH
   ::oSQLDetalle:GoTo( nRecno )
   ::oBtnAddItem:lEnabled   := .T.
   ::oBtnEditItem:lEnabled  := .T.
   ::oBtnDelItem:lEnabled   := .T.
   ::oBtnNotasItem:lEnabled := .T.

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnEditCheckState( oSender ) CLASS TFormFacturas

RETURN ::oBrwDetalle:nLen > 0 .AND. !::lClosed

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormFacturas

   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF
   ::oSQLDetalle:Delete()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnComplementoINEClick( oSender ) CLASS TFormFacturas
   WITH OBJECT TFormINE()
        :cID_FACTURA:= IF( ValType(::oNE_FolioFactura:Value)="N",;
                           AllTrim(Str(::oNE_FolioFactura:Value)), ;
                           AllTrim(::oNE_FolioFactura:Value) )
        :New()
        :ShowModal()
   END WITH
RETURN Nil

//------------------------------------------------------------------------------
