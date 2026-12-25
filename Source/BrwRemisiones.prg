/*
 * Proyecto: SoftAdmin
 * Fichero: AbmFacturas.prg
 * Descripción:
 * Autor:
 * Fecha: 23/11/2009
 */

#include "Xailer.ch"
#INCLUDE "FastRepH.ch"

STATIC dFecha_Global,xFolio_Global

#define REMISION_DIRECTA     1
#define REMISION_SIA         2
#define REMISION_NC          3

CLASS TFormRemisiones FROM TForm

   COMPONENT oSQLFacturas
   COMPONENT oSQLClientes
   COMPONENT oSQLItems
   COMPONENT oSQLDetalleMain
   COMPONENT oSQLEmpresas
   COMPONENT oSQLDetalle

   COMPONENT oPanel1
   COMPONENT oBV_Periodo
   COMPONENT oBtnHoy
   COMPONENT oBtnTres
   COMPONENT oBtnSiete

   COMPONENT oBtnMes
   COMPONENT oBtnMesAnt
   COMPONENT oBtnRango
   COMPONENT oLB_Desde
   COMPONENT oDE_Desde
   COMPONENT oLB_Hasta
   COMPONENT oDE_Hasta
   COMPONENT oLB_Resumen
   COMPONENT oBV_Filtros
   COMPONENT oLB_Estado
   COMPONENT oCbxEstado
   COMPONENT oLB_Vendedor
   COMPONENT oCbxVendedor
   COMPONENT oLB_Buscar
   COMPONENT oED_Buscar
   COMPONENT oBtnBuscar
   COMPONENT oBV_Tarjetas
   COMPONENT oSH_RemPeriodo
   COMPONENT oLB_RemPeriodoT
   COMPONENT oLB_RemPeriodo
   COMPONENT oSH_RemPend
   COMPONENT oLB_RemPendT
   COMPONENT oLB_RemPend
   COMPONENT oSH_RemVenc
   COMPONENT oLB_RemVencT
   COMPONENT oLB_RemVenc
   COMPONENT oSH_RemFact
   COMPONENT oLB_RemFactT
   COMPONENT oLB_RemFact
   COMPONENT oSplitterRem
   COMPONENT oBV_Botones
   COMPONENT oBtnNueva
   COMPONENT oBtnAbrir
   COMPONENT oBtnAplicarCxC
   COMPONENT oBtnFacturar
   COMPONENT oBtnCancelarRem
   COMPONENT oBtnImprimir
   COMPONENT oBtnRepVentas
   COMPONENT oBtnMas
   COMPONENT oBtnSalir
   COMPONENT oPM_Mas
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
   COMPONENT oBV_MenuBotones
   COMPONENT oBevel12
   COMPONENT oGB_Aceptar
   COMPONENT oGB_Cancelar
   COMPONENT oArrayBrowse1Column1
   COMPONENT oBrwDetalleColumn3
   COMPONENT oLB_Notificaciones
   COMPONENT oBV_Browses
   COMPONENT oBV_UUIDMain
   COMPONENT oBrwDetalleMainColumn2
   COMPONENT oBevel13
   COMPONENT oLB_Sucursal
   COMPONENT oBrwFacturasColumn4
   COMPONENT oBV_MenuLeft
   COMPONENT oBtnAddItem
   COMPONENT oBtnDelItem
   COMPONENT oBtnEditItem
   COMPONENT oBtnNotasItem
   COMPONENT oBrwDetalleMainColumn1
   COMPONENT oDbfDSItems
   COMPONENT oBevel17
   COMPONENT oLabel93
   COMPONENT oLabel94
   COMPONENT oLabel147
   COMPONENT oLabel148
   COMPONENT oLabel95
   COMPONENT oLabel96
   COMPONENT oBevel18
   COMPONENT oBevel19
   COMPONENT oNE_FolioFactura
   COMPONENT oNE_PrecioCliente
   COMPONENT oBevel20
   COMPONENT oED_FechaFactura
   COMPONENT oNE_HoraFactura
   COMPONENT oBevel21
   COMPONENT oED_FechaVigencia
   COMPONENT oBevel22
   COMPONENT oED_Vendedor
   COMPONENT oNE_Vendedor
   COMPONENT oCbxTipoRemision
   COMPONENT oED_RFC
   COMPONENT oBrwFacturasColumn3
   COMPONENT oBevel30
   COMPONENT oED_IVA
   COMPONENT oLB_IVA
   COMPONENT oTimerCount
   COMPONENT oBrwDetalleMain
   COMPONENT oBrwDetalleMainColumn3
   COMPONENT oBrwDetalleMainColumn4
   COMPONENT oBrwDetalleMainColumn5
   COMPONENT oBrwDetalleMainColumn6
   COMPONENT oBrwDetalleMainColumn7
   COMPONENT oLabel144
   COMPONENT oLabel146
   COMPONENT oLabel116
   COMPONENT oBevel25
   COMPONENT oCbxCondiciones
   COMPONENT oBevel26
   COMPONENT oED_DiasCredito
   COMPONENT oLabel322
   COMPONENT oED_FechaDePago
   COMPONENT oED_Observacion
   COMPONENT oLabel113
   COMPONENT oBV_Clientes
   COMPONENT oBevel36
   COMPONENT oLabel76
   COMPONENT oLabel77
   COMPONENT oLabel80
   COMPONENT oLabel79
   COMPONENT oLabel78
   COMPONENT oBevel37
   COMPONENT oNE_Sumatoria
   COMPONENT oNE_SubDescuento
   COMPONENT oNE_TotalGeneral
   COMPONENT oBevel40
   COMPONENT oLabel85
   COMPONENT oLabel86
   COMPONENT oLabel87
   COMPONENT oLabel88
   COMPONENT oLabel90
   COMPONENT oBevel41
   COMPONENT oNE_CodeCliente
   COMPONENT oNE_NombreCliente
   COMPONENT oBevel42
   COMPONENT oNE_Domicilio
   COMPONENT oLabel122
   COMPONENT oNE_NumExt
   COMPONENT oBevel43
   COMPONENT oNE_Colonia
   COMPONENT oLabel92
   COMPONENT oNE_CP
   COMPONENT oBevel44
   COMPONENT oNE_Localidad
   COMPONENT oLabel89
   COMPONENT oNE_Municipio
   COMPONENT oBevel45
   COMPONENT oNE_Estado
   COMPONENT oLabel91
   COMPONENT oNE_Pais
   COMPONENT oBevel46
   COMPONENT oBevel47
   COMPONENT oNE_ImporteDescuento
   COMPONENT oBevel48
   COMPONENT oNE_ImporteIVA
   COMPONENT oBV_SistemasSIA
   COMPONENT oBevel38
   COMPONENT oED_FechaVenta
   COMPONENT oLabel111
   COMPONENT oCbxCajas
   COMPONENT oBevel39
   COMPONENT oED_FolioVenta
   COMPONENT oLabel329
   COMPONENT oNE_TotalVenta
   COMPONENT oBtnImportarVenta
   COMPONENT oBanner1
   COMPONENT oBevel190
   COMPONENT oBtnBorrarDetalle
   COMPONENT oBntOtroFolioSIA
   COMPONENT oLabel330
   COMPONENT oLabel336
   COMPONENT oLabel337
   COMPONENT oED_DiasVigencia
   COMPONENT oLabel338
   COMPONENT oPM_AplicarCxC
   COMPONENT oBrwFacturasColumn11

   DATA lAddChg,lClosed,lRfcOk,lEditarFactura,lExisteVenta  INIT .F.
   // Remision en captura (folio y fecha). Las partidas y los totales se graban
   // con estos datos y no con el renglon de la lista (oSQLFacturas), que puede
   // moverse a otra remision al refrescarse si otra estacion graba al mismo tiempo.
   DATA cFolioCaptura INIT ""
   DATA dFechaCaptura INIT NIL
   DATA aNotas,aRemisiones,aCuartos,aCajas,aTerminales,aFoliosVenta INIT {}
   DATA cID_Cliente,nDevice,nSumaDeIVA,nContadorRec,nCuantosPDF,lAddOther
   DATA cIdItemNC       INIT ""
   DATA cNombreItemNC   INIT ""
   DATA nImporteNC      INIT 0

   // Lista de remisiones con filtros (en lugar de pestanas por mes).
   DATA nPeriodo        INIT 3           // 1 hoy, 2 3 dias, 3 7 dias, 4 mes, 5 mes anterior, 6 rango
   DATA aVendedores     INIT {}          // { clave, nombre } del combo (1 = Todos)
   // Boton Abonos (MOEL 2026-12-14): contrasena de CxC de esta ventana; hora del
   // ultimo uso, NIL = sin autorizar. Vence a los 10 minutos sin uso (como SIA).
   DATA tAccesoCxC      INIT NIL
   DATA oBtnAbonos      INIT NIL
   METHOD AbonosRemision()
   DATA hVendedores     INIT { => }      // clave -> nombre, para la columna
   METHOD PrepararFiltros()
   METHOD PeriodoClick( nPeriodo )
   METHOD AplicarRango()
   METHOD ResaltarPeriodo()
   DATA lCargando       INIT .F.         // cambio de combo por codigo: no recargar
   DATA lOcultarResumen INIT .F.         // cat_empresas.ocultar_resumen_remisiones = SI
   DATA lResumenVisible INIT .T.         // tarjetas e importe a la vista
   DATA oBtnVerResumen                   // "Ver resumen" (solo con lOcultarResumen)
   DATA oTimerResumen                    // vuelve a ocultar tras 10 min sin uso
   DATA cLineaResumen   INIT ""          // "Del ... al ... · N remisiones" sin importe
   DATA nImporteLista   INIT 0           // importe de lo que muestra la lista
   DATA nAltoPanel      INIT 0           // alto de oPanel1 con las tarjetas
   METHOD CargarTarjetas()
   METHOD TarjetaClick( nEstado )
   METHOD ResaltarTarjeta()
   METHOD MostrarResumen( lVer )
   METHOD BtnVerResumenClick()
   // Remision APLICADA sin abonos abierta para editar (pedido 2026-12-10): al
   // terminar se ajusta su cargo en CxC al nuevo total. NIL si no aplica.
   DATA hCargoEdicion   INIT NIL
   METHOD SincronizarCargoRemision()
   METHOD RevisarResumen()
   // Totales de la remision seleccionada, debajo de sus articulos (2026-12-19):
   // { Subtotal, Descuento, IVA, Total }, controles TNoEdit.
   DATA aNE_TotRem      INIT {}
   METHOD CrearTotalesRem()
   METHOD MostrarTotalesRem()
   METHOD PrepararBotones()
   METHOD AbrirRemision()
   METHOD BtnMasClick()
   METHOD BrwFacturasKeyDown( oSender, nKey, nFlags )
   METHOD BrwFacturasContextMenu( oSender, nX, nY, oCol, nIndex )
   METHOD SeleccionarRemision( cFolio, dFecha )
   METHOD BuscarEnLista( cFolio, dFecha )
   METHOD FiltroRemisiones( lConEstado )
   METHOD CargarRemisiones()
   METHOD BrwRemVendedorGetData( oSender, Value, nImage )
   METHOD BrwRemCondicionesGetData( oSender, Value, nImage )
   METHOD BrwRemDiasGetData( oSender, Value, nImage )
   METHOD BrwRemEstadoGetData( oSender, Value, nImage )
   METHOD BrwRemEstadoDrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect )
   METHOD BrwRemCxCGetData( oSender, Value, nImage )
   METHOD BrwRemCxCDrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect )


   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BrwFacturasCreate( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD FormShow( oSender )
   METHOD AddFactura( oSender )
   METHOD EditarFactura( oSender )

   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD EditRecord()
   METHOD CerrarFacturas( oSender )
   METHOD ModFiltraFacturas( oSender )
   METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwFacturasChange( oSender, lBookMarkChanged )
   METHOD BrwFacturasColumn1GetData( oSender, @Value, @nImage )
   METHOD ImprimirFactura( oSender )
   METHOD ImprimirFormato( oSender )
   METHOD Cancelar_Folio()
   METHOD CalculaLinea( nLinea, lRefresh )
   METHOD CalculaTotal( lGrabarTotales, lSinRecargar )
   METHOD OpenFolderPDF( oSender )
   METHOD CrearZIPs( oSender )
   METHOD SendEmail( oSender )

   METHOD BrwFacturasColumn2GetData( oSender, @Value, @nImage )
   METHOD BrwFacturasColumn11GetData( oSender, @Value, @nImage )

   METHOD GB_CancelarClick( oSender )
   METHOD TabCtrlKeyDown( oSender, nKey, nFlags )
   METHOD GB_AceptarClick( oSender )

   METHOD ImportarVentasDeSIA(oSender)
   METHOD GrabarVentasDeSIA(oSender)

   METHOD Remision2PDF( oSender )
   METHOD ImportarTotalSIA(oSender,oNextCtl )
   METHOD BtnNewClick( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnEditClick( oSender )
   METHOD BtnEditCheckState( oSender )
   METHOD BtnNotasItemClick( oSender )
   METHOD VentasPorVendedor( oSender )
   METHOD ED_VendedorBtnClick( oSender, Value )
   METHOD ED_VendedorExit( oSender, oNextCtl )
   METHOD CargarVendedorCliente()
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD TimerCountTimer( oSender )
   METHOD CbxTipoRemisionExit( oSender, oNextCtl )
   METHOD ED_DiasCreditoExit( oSender, oNextCtl )
   METHOD ED_ObservacionExit( oSender, oNextCtl )
   METHOD ED_FechaVentaExit( oSender, oNextCtl )
   METHOD ED_FolioVentaExit( oSender, oNextCtl )
   METHOD BtnImportarVentaClick( oSender )
   METHOD CbxTipoRemisionChange( oSender, nIndex, nOldIndex )
   METHOD BuscarClientePorNombre(cNombre)
   METHOD BtnBorrarDetalleClick( oSender )
   METHOD BntOtroFolioSIAClick( oSender )
   METHOD ED_DiasVigenciaExit( oSender, oNextCtl )
   METHOD AplicarDiasCredito()
   METHOD LimpiarCapturaRemision()
   METHOD BtnBloquearClienteClick( oSender )
   METHOD ED_FechaFacturaExit( oSender, oNextCtl )
   METHOD ReportesRemisiones( oSender )
   METHOD CancelarRemision( oSender )
    METHOD CancelarRemisionCxC( cFolio )
   METHOD DevolucionRemision()
   METHOD CancelarDevolucionRemision()
   METHOD Reporteador( oSender )
   METHOD DoReportPDF( oSender )
   METHOD DoReportEXCEL( oSender )
   METHOD GenerarCargoCxC()
   METHOD NotasDeCredito( oSender )
   METHOD CbxTipoRemisionaExit( oSender, oNextCtl )
   METHOD GrabarDetalle( aData )
   METHOD GenerarPartidaNotaCredito( cIdItem, nTotal )
   METHOD GrabarDocumentosRelacionadosNC()
   METHOD HabilitarAplicarNC( lEnabled )
   METHOD ActualizarMaestroCxC()
   METHOD AplicarRemision( lAlGuardar )
   METHOD AplicarNotaCredito()
   METHOD ToolBarItem20Click( oSender )

ENDCLASS

#include "BrwRemisiones.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormRemisiones
  LOCAL nTop, nLeft, nWidth, nHeight, nEle, oSQLPagos, cFechaUno, cFechaDos, aFacturas, aFacs
  LOCAL dFecha, dFechaUno, dFechaDos, aMeses, nMes, nMesActual, cMes, cSQLQuery, aYears, nPos
  LOCAL cID_Caja, aCajas, nLenCajas, nn, aMenus, cPathDBF, cPathNTX,aFormasPago

  AppData:oMySQLMain:lAllowProcessMessages := .F.

  ::nContadorRec:= 0

  // IVA y Dias credito: el Tab se los salta; Dias credito ademas es de solo lectura
  // (Dias credito = Dias vigencia, AplicarDiasCredito; IVA = el de la empresa).
  Rem_FueraDeTab( ::oED_IVA, .F. )          // editable con el mouse (NC de remision)
  Rem_FueraDeTab( ::oED_DiasCredito, .T. )
  Rem_FueraDeTab( ::oCbxCondiciones, .F. )   // se llena sola con Dias vigencia (editable con el mouse)

  // ::oParent:oBV_ToolBar:lEnabled:= .F.
  // ::oParent:oBV_ToolBar:Hide()
  ::oParent:oTabsMenu:lEnabled:= .F.
  ::oParent:oTabsMenu:Hide()

  // DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )
  ::SetBounds( 0, 0, ::oParent:oMdiClient:nWidth, ::oParent:oMdiClient:nHeight )
  // Al volver de otra ventana o programa la ventana a veces queda restaurada
  // (mas chica, se ve el logo de la principal abajo): se vuelve a maximizar.
  ::OnActivate := {|| IIF( IsZoomed( ::Handle ), NIL, ::Maximize() ), NIL }
  // F2 tambien cuando ningun control tiene el cursor.
  ::OnKeyDown := {| o, nKey | IIF( nKey == VK_F2, ::TabCtrlKeyDown( ::oTabCtrl, nKey, 0 ), NIL ) }


  ::oPM_AplicarCxC:aItems[1]:OnClick:= {|| ::AplicarRemision() }
  ::oPM_AplicarCxC:aItems[3]:OnClick:= {|| ::AplicarNotaCredito() }
  // ::oPM_AplicarCxC:aItems[1]:nImage:= 1
  // ::oPM_AplicarCxC:aItems[3]:nImage:= 2
   ::oPM_AplicarCxC:aItems[1]:cMessage := ;
      "Aplica la Remision seleccionada y genera el cargo en Cuentas por Cobrar"

   ::oPM_AplicarCxC:aItems[3]:cMessage := ;
      "Aplica la Nota de Credito seleccionada al saldo de la Remision relacionada"

  aMeses:= { "Enero",;
             "Febrero",;
             "Marzo",;
             "Abril",;
             "Mayo",;
             "Junio",;
             "Julio",;
             "Agosto",;
             "Septiembre",;
             "Octubre",;
             "Noviembre",;
             "Diciembre", "" }

  ::oLB_Sucursal:cText:= Application:oMainForm:oLBExEmpresa:cText

  WITH OBJECT ::oSQLEmpresas
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
    IF :lOpen
       :Close()
    ENDIF
    :lOpen:= .T.
  END
  WITH OBJECT ::oSQLItems
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM cat_articulos WHERE 0"
    :lOpen:= .T.
  END
  WITH OBJECT ::oSQLDetalle
    :oDataSource:= AppData:oMySQLMain
    :cSelect:= "SELECT * FROM remisiones_detalle WHERE 0 ORDER BY id_empresa,folio_remision"
    :lOpen:= .T.
  END

  AppData:oDbfDSCajas:OrdSetFocus(1)
  AppData:oDbfDSCajas:GoTop()
  cID_Caja:= "@"
  DO WHILE !AppData:oDbfDSCajas:Eof()
     IF cID_Caja != AppData:oDbfDSCajas:clave
        AAdd( ::aCajas,{AppData:oDbfDSCajas:clave, AppData:oDbfDSCajas:DESCRIPCIO } )
        ::oCbxCajas:AddItem(AppData:oDbfDSCajas:clave+" "+AppData:oDbfDSCajas:DESCRIPCIO )
        cID_Caja:= AppData:oDbfDSCajas:clave
     ENDIF
     AppData:oDbfDSCajas:Skip()
   ENDDO
   ::oCbxCajas:nIndex:= 1
  ::oTabCtrl:nIndex:= 1
  ::oFolderPage2:lEnabled  := .F.
  ::lAddChg:= .F.
  ::nDevice:= 1
  WITH OBJECT ::oCbxTipoRemision
       :aItems := { "Directa", "Sistemas SIA", "Nota de crédito" }
       :nIndex := REMISION_SIA
  END WITH
  WITH OBJECT ::oCbxCondiciones
       :aItems:= {"CONTADO","CREDITO"}
       :nIndex:= 1
  END WITH
  ::lAddOther:= .F.

  // Lista: ultimos 7 dias por omision.
  ::PrepararFiltros()
  ::PrepararBotones()
  ::CargarRemisiones()

  ::oBrwFacturas:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormRemisiones
   ::nCuantosPDF:= 0
   wait_off()
   // Ya con la ventana a la vista: vuelve a aplicar resumen oculto/visible (al
   // mostrarse la pagina los controles hijos pueden volver a aparecer).
   ::MostrarResumen( ::lResumenVisible )
   ::oSQLFacturas:GoTop()
   ::oBrwFacturas:SetFocus()
RETURN Nil

//-----------------------------------------------------------------------------
METHOD BrwFacturasCreate( oSender ) CLASS TFormRemisiones
   oSender:oDataSet:= ::oSqlFacturas
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormRemisiones

 ::SincronizarCargoRemision()
 ::oSQLFacturas:Close()
 ::oSQLDetalle:Close()
 ::oSQLEmpresas:Close()

   // ::oParent:oBV_ToolBar:lEnabled:= .T.
   // ::oParent:oBV_ToolBar:Show()
   ::oParent:oTabsMenu:lEnabled:= .T.
   ::oParent:oTabsMenu:Show()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormRemisiones
  ::lEditarFactura:=.T.
  ::EditarFactura()
RETURN Nil

//------------------------------------------------------------------------------
METHOD AddFactura( oSender ) CLASS TFormRemisiones
  LOCAL aButtons, cTipoFactura

  IF ::oSQLEmpresas:fol_actual > ::oSQLEmpresas:fol_asignados
     AvisoGrande( "Limite de folios CFDI Asignados" )
     RETURN .F.
  ENDIF

  WITH OBJECT ::oSQLDetalle
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM remisiones_detalle WHERE 0 ORDER BY id_empresa,folio_remision"
    :Close()
    :lOpen:= .T.
    IF !:lOpen
       :Close()
       RETURN NIL
    ENDIF
  END
  IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
     ::oSQLFacturas:Cancel()
  ENDIF
  ::oToolBar:lEnabled:= .F.

  ::oTabCtrl:nIndex:= 2
  ::oFolderPage2:Hide()
  ::oFolderPage2:lEnabled:= .T.
  ::oFolderPage2:SetFocus()

  ::oBV_Head:lEnabled    := .T.
  ::oBtnAddItem:lEnabled := .T.
  ::oBtnEditItem:lEnabled:= .F.
  ::oBtnDelItem:lEnabled := .F.
  ::oFolderPage2:Show()
  ::lAddChg:= .T.
  ::lAddOther:= .F.
  ::lEditarFactura:= .F.
  ::aFoliosVenta:= {}
  ::cFolioCaptura:= ""
  ::dFechaCaptura:= NIL
  ::oNE_FolioFactura:Value:= ::oSQLEmpresas:fol_remision + 1
  ::oNE_HoraFactura:Value := Time()

  ::oED_FechaVigencia:Value:= Date()
  ::oED_Vendedor:Value:= ""
  ::oED_Vendedor:Cargo:= NIL   // vendedor del catalogo del cliente (al elegirlo)
  ::oED_FolioVenta:Value:= Space(10)   // como Facturacion SIA (antes quedaba el anterior)
  ::oED_DiasVigencia:Value:= 0
  ::oED_IVA:Value:= 16
  ::oED_DiasCredito:Value:= 0
  ::oNE_PrecioCliente:Value:= 0
  ::LimpiarCapturaRemision()   // no dejar datos de la remision anterior

  ::oSQLFacturas:AddNew()
  WITH OBJECT ::oCbxTipoRemision
       :nIndex := REMISION_SIA
  END WITH
  WITH OBJECT ::oCbxCondiciones
       :nIndex:= 1
  END WITH
  ::oED_IVA:value:= ::oSQLEmpresas:iva
  IF ::oSQLEmpresas:iva > 0
     ::oLB_IVA:cText:= AllTrim( Str( ::oSQLEmpresas:iva, 5, 0 ) ) + " % I.V.A."
  ELSE
     ::oLB_IVA:cText:= AllTrim( Str( ::oED_IVA:value, 5, 0 ) ) + " % I.V.A."
  ENDIF
  ::oTimerCount:Stop()
   ::lAddOther:= .F.
  ::oSQLFacturas:id_empresa   := AppData:cIDCompany
  ::oSQLFacturas:folio_remision:= ::oNE_FolioFactura:Value
  ::oSQLFacturas:fecha_remision:= Date()
  ::oSQLFacturas:fecha_venta  := Date()
  ::oSQLFacturas:hora_remision := Time()
  ::oSQLFacturas:estatus      := "P"
  ::oSQLFacturas:send_email   := "N"
  ::oSQLFacturas:iva_porciento:= ::oSQLEmpresas:iva
  ::oED_FechaVigencia:Value:= Date()
  ::oED_FechaFactura:Value:= Date()
  ::AplicarDiasCredito()
  ::oED_FechaFactura:Refresh()
  ::oCbxTipoRemision:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormRemisiones

   LOCAL aDetalle
   LOCAL nSubTotal
   LOCAL nIVA
   LOCAL nTotal
   LOCAL nImporteIVA
   LOCAL lTieneIVA
   LOCAL lMasIVA
   LOCAL nPerIVA
   LOCAL cSQLQuery
   LOCAL aSQLQuery
   LOCAL aClientes
   LOCAL nLenItems

   LOCAL cTipoComprobante := ""
   LOCAL cEstatus         := ""
   LOCAL lNotaCredito     := .F.
   LOCAL lSoloConsulta    := .F.
   LOCAL lConAbonos       := .F.
   LOCAL hCargo, cAutorizo := "", cFolioRem

   HB_SYMBOL_UNUSED( oSender )

   IF ! ::oBrwFacturas:nRowSel > 0
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // Determinar tipo y estado del documento seleccionado.
   // -------------------------------------------------------------------------
   IF ::oSQLFacturas:tipo_comprobante != NIL
      cTipoComprobante := Upper( AllTrim( ::oSQLFacturas:tipo_comprobante ) )
   ENDIF

   IF ::oSQLFacturas:estatus != NIL
      cEstatus := Upper( AllTrim( ::oSQLFacturas:estatus ) )
   ENDIF

   lNotaCredito := ( cTipoComprobante == "NC" )

   // -------------------------------------------------------------------------
   // Una NC APLICADA o CANCELADA solamente puede consultarse.
   // -------------------------------------------------------------------------
   IF lNotaCredito .AND. ;
      ( cEstatus == "APLICADA" .OR. cEstatus == "CANCELADA" )

      lSoloConsulta := .T.

   ENDIF

   // -------------------------------------------------------------------------
   // Remision con cargo vivo en CxC (pedido 2026-12-10):
   //   - con abonos: solo consulta (corregir con Devolucion / ajuste o cancelar);
   //   - sin abonos: se edita con autorizacion y al terminar se ajusta el cargo
   //     (SincronizarCargoRemision).
   // -------------------------------------------------------------------------
   ::hCargoEdicion := NIL
   IF ! lNotaCredito .AND. ! lSoloConsulta
      cFolioRem := RemCxCTexto( ::oSQLFacturas:folio_remision )
      hCargo    := Rem_CargoActivo( cFolioRem )
      IF hCargo != NIL
         IF hCargo[ "abonos" ] > 0 .OR. Round( hCargo[ "saldo" ], 2 ) < Round( hCargo[ "importe" ], 2 )
            lSoloConsulta := .T.
            lConAbonos    := .T.
            InfoGrande( "La remisión " + cFolioRem + " ya tiene abonos en Cuentas por Cobrar:" + CRLF + ;
                        "se abre solo para consulta." + CRLF + CRLF + ;
                        "Para corregir el importe use Más > Devolución / ajuste, o cancele la remisión" + CRLF + ;
                        "y vuelva a capturarla.", "Remisiones" )
         ELSE
            IF ! AutorizarOperacion( "EDITAR_REMISION_APLICADA", @cAutorizo, ;
                    { "tipo_documento"  => "REMISION", ;
                      "folio"           => cFolioRem, ;
                      "fecha_documento" => ::oSQLFacturas:fecha_remision, ;
                      "id_cliente"      => hCargo[ "id_cliente" ], ;
                      "rfc_cliente"     => RemCxCTexto( ::oSQLFacturas:rfc_cliente ), ;
                      "importe"         => hCargo[ "importe" ], ;
                      "motivo"          => "Editar remisión aplicada a CxC (cargo " + hb_NToS( hCargo[ "id_fila" ] ) + ")" } )
               RETURN .F.
            ENDIF
            ::hCargoEdicion := { "id_fila"    => hCargo[ "id_fila" ], ;
                                 "folio"      => cFolioRem, ;
                                 "fecha"      => ::oSQLFacturas:fecha_remision, ;
                                 "id_cliente" => hCargo[ "id_cliente" ], ;
                                 "importe"    => hCargo[ "importe" ], ;
                                 "autorizo"   => cAutorizo }
         ENDIF
      ENDIF
   ENDIF

   // -------------------------------------------------------------------------
   // Cancelar cualquier estado previo del dataset.
   // -------------------------------------------------------------------------
   IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Cancel()
   ENDIF

   // -------------------------------------------------------------------------
   // Datos del cliente.
   // -------------------------------------------------------------------------
   IF ::oSQLClientes:RecCount() > 0

      ::oNE_CodeCliente:Value   := ::oSQLClientes:id_cliente
      ::oNE_NombreCliente:Value := ::oSQLClientes:nombre_cliente
      ::oNE_Domicilio:Value     := ::oSQLClientes:domicilio
      ::oNE_Colonia:Value       := ::oSQLClientes:colonia
      ::oNE_CP:Value            := ::oSQLClientes:cod_postal
      ::oNE_Localidad:Value     := ::oSQLClientes:localidad
      ::oNE_Estado:Value        := ::oSQLClientes:estado
      ::oNE_Pais:Value          := "MÉXICO"

   ENDIF

   ::lEditarFactura := .T.
   ::lAddOther      := .F.

   ::oToolBar:lEnabled := .F.

   IF ::oSQLEmpresas:iva > 0
      nIVA := 1 + ( ::oSQLEmpresas:iva / 100 )
   ELSE
      nIVA := 0
   ENDIF

   ::lAddOther      := .F.
   ::lAddChg        := .F.
   ::lEditarFactura := .T.

   ::aFoliosVenta := {}

   ::oNE_FolioFactura:Value := ::oSQLFacturas:FOLIO_REMISION
   ::oNE_CodeCliente:Value  := ::oSQLClientes:ID_CLIENTE

   dFecha_Global := ::oSQLFacturas:fecha_remision
   xFolio_Global := ::oSQLFacturas:folio_remision
   ::cFolioCaptura := AllTrim( ::oSQLFacturas:folio_remision )
   ::dFechaCaptura := ::oSQLFacturas:fecha_remision

   // -------------------------------------------------------------------------
   // Cargar detalle del documento.
   // -------------------------------------------------------------------------
   WITH OBJECT ::oSQLDetalle

      :oDataSource := AppData:oMySQLMain

      :cSelect := ;
         "SELECT detalle.*,items.nombre_item " + ;
         "FROM remisiones_detalle AS detalle " + ;
         "LEFT JOIN cat_articulos AS items " + ;
         "ON detalle.id_item = items.id_item " + ;
         "WHERE detalle.id_empresa='" + ;
         ::oSQLFacturas:id_empresa + "' AND " + ;
         "detalle.folio_remision='" + ;
         ::oSQLFacturas:folio_remision + "' AND " + ;
         "detalle.fecha_remision='" + ;
         DToS( ::oSQLFacturas:fecha_remision ) + "' " + ;
         "ORDER BY id_empresa,folio_remision"

      IF :lOpen
         :Close()
      ENDIF

      IF ! :lOpen

         :lOpen := .T.

         IF ! :lOpen

            AvisoGrande( ;
               "ERROR: No es posible abrir archivo de artículos de la facturas", ;
               "Error de conexion.." )

            RETURN .F.

         ENDIF

      ENDIF

   END WITH

   ::aCuartos := {}

   // -------------------------------------------------------------------------
   // Precio del cliente.
   // -------------------------------------------------------------------------
   IF ( ::oSQLFacturas:PRECIO_CLIENTE != NIL ) .OR. ;
      ! Empty( ::oSQLFacturas:PRECIO_CLIENTE )

      ::oNE_PrecioCliente:Value := ::oSQLFacturas:PRECIO_CLIENTE

   ELSE

      ::oNE_PrecioCliente:Value := "1"

   ENDIF

   // -------------------------------------------------------------------------
   // Mostrar pestaña de captura / consulta.
   // -------------------------------------------------------------------------
   ::oTabCtrl:nIndex := 2

   ::oFolderPage2:Hide()
   ::oFolderPage2:lEnabled := .T.

   ::oNE_Sumatoria:Value         := ::oSQLFacturas:SUMATORIA
   ::oNE_ImporteDescuento:Value  := ::oSQLFacturas:DESCUENTOS
   ::oNE_SubDescuento:Value      := ;
      ( ::oSQLFacturas:TOTAL - ::oSQLFacturas:IVA )
   ::oNE_ImporteIVA:Value        := ::oSQLFacturas:IVA
   ::oNE_TotalGeneral:Value      := ::oSQLFacturas:TOTAL

   ::oFolderPage2:Show()

   // -------------------------------------------------------------------------
   // NOTA DE CRÉDITO APLICADA / CANCELADA.
   //
   // Se permite consultar el documento pero no modificar:
   //   - encabezado
   //   - partidas
   //   - documentos relacionados
   // -------------------------------------------------------------------------
   IF lSoloConsulta

      ::oBV_Head:lEnabled       := .F.
      ::oBtnAddItem:lEnabled    := .F.
      ::oBtnEditItem:lEnabled   := .F.
      ::oBtnDelItem:lEnabled    := .F.
      ::oBtnNotasItem:lEnabled  := .F.

      IF lConAbonos

         ::oLB_StatusTimbrado:cText := ;
            "Remisión con abonos en CxC: solo consulta"

      ELSEIF cEstatus == "APLICADA"

         ::oLB_StatusTimbrado:cText := ;
            "Nota de Crédito Aplicada"

      ELSE

         ::oLB_StatusTimbrado:cText := ;
            "Nota de Crédito Cancelada"

      ENDIF

   ELSE

      // ----------------------------------------------------------------------
      // Flujo normal existente:
      //
      // - Remisión sin UUID       -> editable
      // - NC PENDIENTE            -> editable
      // - Documento con UUID      -> solamente consulta
      // ----------------------------------------------------------------------
      IF ::oSQLFacturas:UUID == NIL .OR. ;
         Empty( ::oSQLFacturas:UUID )

         IF ! ::oSQLFacturas:lOnEdit()
            ::oSQLFacturas:Edit()
         ENDIF

         ::oBV_Head:lEnabled      := .T.
         ::oBtnAddItem:lEnabled   := .T.
         ::oBtnEditItem:lEnabled  := .T.
         ::oBtnDelItem:lEnabled   := .T.
         ::oBtnNotasItem:lEnabled := .T.

         ::oED_FechaFactura:SetFocus()

      ELSE

         ::oBV_Head:lEnabled      := .F.
         ::oBtnAddItem:lEnabled   := .F.
         ::oBtnEditItem:lEnabled  := .F.
         ::oBtnDelItem:lEnabled   := .F.
         ::oBtnNotasItem:lEnabled := .F.

         ::oLB_StatusTimbrado:cText := "Factura Timbrada"

      ENDIF

   ENDIF

   ::oTimerCount:Stop()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ModFiltraFacturas( oSender ) CLASS TFormRemisiones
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
      cSQLQuery:= "SELECT master.*,catclien.* FROM remisiones_historico AS master " + ;
                  "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                  "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                  "master.fecha_remision>='" + DToS(dFechaInicial) + "' AND " + ;
                  "master.fecha_remision<='" + DToS(dFechaFinal) + "' " + ;
                  "ORDER BY master.folio_remision"
      IF !Empty(cRFCliente)
         cSQLQuery:= "SELECT master.*,catclien.* FROM remisiones_historico AS master " + ;
                    "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                    "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                    "master.fecha_remision>='" + DToS(dFechaInicial) + "' AND " + ;
                    "master.fecha_remision<='" + DToS(dFechaFinal) + "' AND " + ;
                    "master.rfc_cliente='" + cRFCliente + "'" + ;
                    "ORDER BY master.folio_remision"
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT master.*,catclien.* FROM remisiones_historico AS master " + ;
                        "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                        "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                        "master.fecha_remision>='" + DToS(dFechaInicial) + "' AND " + ;
                        "master.fecha_remision<='" + DToS(dFechaFinal) + "' AND " + ;
                        "master.rfc_cliente='" + cRFCliente + "' AND " + ;
                        "master.folio_remision='" + cFolioFactura + "'"
         ENDIF
      ELSE
      ENDIF
   ELSE
      IF !Empty(cRFCliente)
         cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                     "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                     "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                     "master.rfc_cliente='" + cRFCliente + "' " + ;
                     "ORDER BY master.folio_remision"
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                        "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                        "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                        "master.rfc_cliente='" + cRFCliente + "' AND " + ;
                        "master.folio_remision='" + cFolioFactura + "'"
         ENDIF
      ELSE
         IF !Empty(cFolioFactura)
            cSQLQuery:= "SELECT master.*,catclien.* FROM facturas_historico AS master " + ;
                       "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
                       "WHERE master.id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                       "master.folio_remision='" + cFolioFactura + "'"
         ENDIF
      ENDIF
   ENDIF
   IF !Empty(AllTrim(cSQLQuery))
      Wait_On("Filtrando clientes..", "Oregano, Software")
      WITH OBJECT ::oSQLFacturas
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= cSQLQuery
         :Close()
         :lOpen := .T.
         IF !:lOpen
            Wait_Off(); ::Enable()
            AvisoGrande( "ERROR: No es posible abrir el archivo de Facturas", "Error de conexion.." )
            ::Close()
            RETURN NIL
         ENDIF
      END
      Wait_Off(); ::Enable()
      ::oSQLFacturas:GoBottom(.T.)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormRemisiones

  IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled:= .T.
  ENDIF
  IF nIndex == 1
     IF ::oFolderPage2:lEnabled
        ::oFolderPage2:lEnabled:= .F.
     ENDIF
  ENDIF
  IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
     ::oSQLFacturas:Cancel()
  ENDIF
  IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled:= .T.
  ENDIF
  ::oBrwFacturas:Refresh()
  IF nIndex == 1
     ::oTimerCount:Enable()   // regreso a la lista: se dejo la captura
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD EditRecord() CLASS TFormRemisiones
 RETURN NIL

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormRemisiones

  ::Close()
  ::End()

RETURN Nil

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormRemisiones
   LOCAL aLine, nSubTotal, nIVA, nTotal, nLenAlumnos, cUnidad, nDescuento
   LOCAL nSubTotalReglon, nDescuentoReglon, nTotalReglon, nLenNotas, nImporteIVA
   LOCAL cMarca, cDepto, nSuma, lSuma, lTieneNomina, nImpuestoNom, aData

   aData:= ::oBrwDetalle:aArrayData
   WITH OBJECT ::oSQLDetalle
       :oDataSource:= AppData:oMySQLMain
       :cSelect    := "SELECT * FROM remisiones_detalle " + ;
                      "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                      "folio_remision='"    + ::oSQLFacturas:folio_remision + "' ORDER BY folio_remision"
       IF :lOpen
          :Close()
       ENDIF
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             AvisoGrande( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
             RETURN .F.
          ENDIF
       ENDIF
   END WITH

   ::oSQLDetalle:GoTop()
   nSubTotal:= 0
   nTotal   := 0
   nSubTotalReglon := 0
   nDescuentoReglon:= 0
   nTotalReglon    := 0
   nLenNotas       := Len( ::aNotas )
   IF ::oSQLEmpresas:iva > 0
      nIVA:= 1 + ( ::oSQLEmpresas:iva / 100 )
   ELSE
      nIVA:= 0
   ENDIF
   WITH OBJECT ::oSQLDetalle
        IF :RecCount() > 0
           AppData:oMySQLMain:Execute( "DELETE FROM remisiones_detalle " + ;
                                         "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                                         "WHERE folio_remision='" + ::oSQLFacturas:folio_remision + "'" )
           ::oSQLDetalle:Refresh()
        ENDIF
        IF aData != NIL
           FOR EACH aLine IN aData
               IF aLine[ 4 ] > 0
                  cUnidad:= AppData:oMySQLMain:QueryValue( "SELECT uni_entrada FROM cat_articulos WHERE id_item='" + AllTrim( aLine[ 1 ] )+ "'"  )
                  ::oSQLDetalle:AddNew()
                  ::oSQLDetalle:id_empresa   := ::oSQLFacturas:id_empresa
                  ::oSQLDetalle:folio_remision:= ::oSQLFacturas:folio_remision
                  ::oSQLDetalle:fecha_remision:= ::oSQLFacturas:fecha_remision

                  nSubTotalReglon:= aLine[ 4 ]*aLine[ 5 ]
                  nDescuentoReglon:=  0
                  IF aLine[ 7 ] > 0
                     nDescuentoReglon:= nSubTotalReglon * ( aLine[ 7 ] / 100 )
                  ENDIF

                  nTotalReglon:= nSubTotalReglon - nDescuentoReglon
                  IF nIVA > 0
                     nSubTotal  := nTotalReglon / nIVA
                     nImporteIVA:= nTotalReglon - nSubTotal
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
                  ::oSQLDetalle:descuentos:= nDescuentoReglon
                  ::oSQLDetalle:iva      := nImporteIVA
                  ::oSQLDetalle:total    := nTotalReglon
                  IF cUnidad != NIL
                     ::oSQLDetalle:unidad:= cUnidad
                  ELSE
                     ::oSQLDetalle:unidad:= "NO APLICA"
                  ENDIF
                  IF aLine:__enumIndex() <= nLenNotas
                     ::oSQLDetalle:descripcion_item:= ::aNotas[ aLine:__enumIndex() ]
                  ENDIF
                  ::oSQLDetalle:Update()
                  nSubTotal+= nSubTotalReglon
                  nTotal   += nTotalReglon
               ENDIF
            NEXT
            // ::Calcular()
         ENDIF
   END WITH
   WITH OBJECT ::oSQLFacturas
         IF nIVA > 0
            nSubTotal  := nTotal / nIVA
            nImporteIVA:= nTotal - nSubTotal
         ELSE
            nImporteIVA := 0
         ENDIF
        :Edit()
        :SUBTOTAL:= nSubTotal
        :IVA     := nIVA
        :TOTAL   := nTotal
        :Update()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasChange( oSender, lBookMarkChanged ) CLASS TFormRemisiones

   // En captura el timer queda apagado; ver TimerCountTimer.
   IF ::oFolderPage2:lEnabled
      RETURN Nil
   ENDIF

   IF ::oBrwFacturas:nLen== 1 .OR. lBookMarkChanged
      ::oTimerCount:Enable()
   ENDIF

RETURN Nil


METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormRemisiones

   LOCAL cTipoComprobante := ""
   LOCAL cEstatus         := ""

   HB_SYMBOL_UNUSED( oSender )

   IF ::oSQLFacturas:tipo_comprobante != NIL
      cTipoComprobante := Upper( AllTrim( ::oSQLFacturas:tipo_comprobante ) )
   ENDIF

   IF ::oSQLFacturas:estatus != NIL
      cEstatus := Upper( AllTrim( ::oSQLFacturas:estatus ) )
   ENDIF

   Value := ""

   // ---------------------------------------------------------------
   // Notas de Credito: conservar el comportamiento actual.
   // ---------------------------------------------------------------
   IF cTipoComprobante == "NC"

      DO CASE
      CASE cEstatus == "PENDIENTE"
         nImage := 9

      CASE cEstatus == "APLICADA"
         nImage := 7

      CASE cEstatus == "CANCELADA"
         nImage := 3

      OTHERWISE
         nImage := 1
      ENDCASE

      RETURN NIL

   ENDIF

   // STA representa exclusivamente el documento/PDF.
   DO CASE
   CASE cEstatus == "P"
      nImage := 1
   CASE cEstatus == "T"
      nImage := 6
   CASE cEstatus == "X" // .OR. cEstatus == "C" .OR. cEstatus == "V"
      nImage := 3
   OTHERWISE
      nImage := 1
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormRemisiones

   IF ::oSQLFacturas:estatus == "C"
      IF PreguntaGrande("DESEA VOLVER ACTIVAR LA FACTURA?", "CANCELACION" )
         ::oSQLFacturas:Edit()
         ::oSQLFacturas:estatus:= "A"
         ::oSQLFacturas:Update()
         ::oBrwFacturas:RefreshCurrent()
      ENDIF
   ELSE
      IF PreguntaGrande("DESEA CANCELAR LA FACTURA?", "CANCELACION" )
         ::oSQLFacturas:Edit()
         ::oSQLFacturas:estatus:= "C"
         ::oSQLFacturas:Update()
         ::oBrwFacturas:RefreshCurrent()
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormRemisiones
   LOCAL nDescto, nSubTotal, nDescuento, nSubDescto, nImporteIVA

   WITH OBJECT ::oSQLDetalle
        nDescto    := :DESCTO1
        nSubTotal  := :CANTIDAD * :PRECIO
        nDescuento := IF( nDescto > 0, ( nSubTotal * ( nDescto / 100) ), 0 )
        nSubDescto := nSubTotal - nDescuento
        nImporteIVA:= 0
        IF :IVA_PORCIENTO > 0
           nImporteIVA:= nSubDescto * ( :IVA_PORCIENTO / 100 )
        ENDIF
        :Edit()
        :DESCUENTO:= nDescuento
        :SUBTOTAL := nSubTotal
        :SUBTOTAL_DESCUENTOS:= nSubTotal - nSubDescto
        :IVA_IMPORTE:= nImporteIVA
        :TOTAL    := nSubDescto + nImporteIVA
        :Update()
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImprimirFactura( oSender ) CLASS TFormRemisiones

  IF ::oBrwFacturas:nRowSel > 0
    ::nDevice:= 2
    ::ImprimirFormato()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormRemisiones
  LOCAL cMES_ANIO, cDirPDF

  cMES_ANIO:= Upper( CMonth( ::oSQLFacturas:FECHA_remision) ) + "_" + ;
              StrZero( YEAR( ::oSQLFacturas:FECHA_remision), 4 )

  cDirPDF:= SetGetDirPDFRemis( cMES_ANIO )

  ShellExecute(, "explorer", cDirPDF,,, SW_SHOWNORMAL)

RETURN Nil

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormRemisiones
   LOCAL cMes_Anio, cDirPDF, cFilePDF, cSQLQuery, cEnviadoA := ""
   LOCAL cFolio, dFecha, cRFC, cIdCli

   HB_SYMBOL_UNUSED( oSender )

   IF ::oBrwFacturas:nLen == 0 .OR. ::oSQLFacturas:Eof()
      InfoGrande( "No hay remisiones para enviar por correo.", "Enviar correo" )
      RETURN NIL
   ENDIF

   cFolio := AllTrim( hb_ValToStr( ::oSQLFacturas:FOLIO_remision ) )
   dFecha := ::oSQLFacturas:FECHA_remision
   cRFC   := IIF( HB_ISCHAR( ::oSQLFacturas:rfc_cliente ), AllTrim( ::oSQLFacturas:rfc_cliente ), "" )
   cIdCli := IIF( HB_ISCHAR( ::oSQLFacturas:id_cliente ), AllTrim( ::oSQLFacturas:id_cliente ), "" )

   cMes_Anio := Upper( CMonth( dFecha ) ) + "_" + StrZero( Year( dFecha ), 4 )
   cDirPDF   := SetGetDirPDFRemis( cMes_Anio )
   cFilePDF  := cDirPDF + "\" + AllTrim( ::oSQLEmpresas:NIF ) + "-NR" + cFolio + ".PDF"

   IF ! File( cFilePDF )
      AvisoGrande( "EL Archivo PDF no existe..!" + ::oSQLEmpresas:ID_EMPRESA + CRLF + ;
                   cFilePDF + CRLF + " GENERE el PDF! y despues ENVIE" )
      RETURN .F.
   ENDIF

   // Paso 7 de correo: modulo generico (Gmail, SMTP propio o Correo Oregano segun
   // la configuracion de la empresa). Antes: TFormBlatNew con CDO y la contrasena
   // en texto plano. Los correos del cliente los carga y guarda TFormEnvioDeCorreo.
   WITH OBJECT TFormEnvioDeCorreo():New( Self )
      :nTipoDocumento  := 4          // EMAIL_REMISION (ModEnvioDeCorreo.prg)
      :cIdCliente      := cIdCli
      :cNombreCliente  := AllTrim( hb_ValToStr( ::oSQLFacturas:nom_cliente ) )
      :cRFCCliente     := cRFC
      :cFolioDocumento := cFolio
      :dFechaDocumento := dFecha
      :cArchivoXML     := ""
      :cArchivoPDF     := cFilePDF
      :aDestinatarios  := {}
      :CargarDocumento()
      :ShowModal()
      cEnviadoA := :cEnviadoA
   END WITH

   IF ! Empty( cEnviadoA )
      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE remisiones_historico SET send_email='S', correo=? " + ;
         "WHERE id_empresa=? AND folio_remision=? AND fecha_remision=?", ;
         Left( cEnviadoA, 250 ), ::oSQLEmpresas:id_empresa, ::oSQLFacturas:folio_remision, dFecha )
      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oSQLFacturas:RefreshCurrent()
   ENDIF

   ::SetFocus( .T. )
RETURN NIL

//------------------------------------------------------------------------------
//------------------------------------------------------------------------------
METHOD BrwFacturasColumn11GetData( oSender, Value, nImage ) CLASS TFormRemisiones

   LOCAL cEstado := "PENDIENTE"
   LOCAL cTipo   := ""

   HB_SYMBOL_UNUSED( oSender )

   IF ::oSQLFacturas:estatus_cxc != NIL
      cEstado := Upper( AllTrim( ::oSQLFacturas:estatus_cxc ) )
   ENDIF

   IF ::oSQLFacturas:tipo_comprobante != NIL
      cTipo := Upper( AllTrim( ::oSQLFacturas:tipo_comprobante ) )
   ENDIF

   // En NC, el estado de aplicacion sigue en estatus.
   IF cTipo == "NC" .AND. ::oSQLFacturas:estatus != NIL
      cEstado := Upper( AllTrim( ::oSQLFacturas:estatus ) )
   ENDIF

   Value := ""

   DO CASE
   CASE cEstado == "APLICADA"
      nImage := 7
   CASE cEstado == "CANCELADA"
      nImage := 3
   OTHERWISE
      nImage := 9
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn2GetData( oSender, Value, nImage ) CLASS TFormRemisiones

  DO CASE
      CASE Value == "N"; nImage:= 4; Value:=""
      CASE Value == "S"; nImage:= 5; Value:=""
      CASE Value == "" ; nImage:= 4; Value:=""
      CASE Value == " "; nImage:= 4; Value:=""
  ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD GB_CancelarClick( oSender ) CLASS TFormRemisiones

  // Las partidas se graban al capturarlas: aunque se cancele, el cargo se ajusta.
  ::SincronizarCargoRemision()

  IF ::oFolderPage2:lEnabled
     ::oFolderPage2:lEnabled:= .F.
     IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
        ::oSQLFacturas:Cancel()
     ENDIF
     // La lista muestra el total que quedo grabado.
     IF ::oSQLFacturas:lOpen .AND. ::oSQLFacturas:RecCount() > 0
        ::oSQLFacturas:RefreshCurrent()
        ::oBrwFacturas:RefreshCurrent()
     ENDIF
     ::oTabCtrl:nIndex:= 1
  ENDIF
  IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled:= .T.
  ENDIF
  ::oTimerCount:Enable()

RETURN Nil

//------------------------------------------------------------------------------
METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormRemisiones

   // La tecla llega aqui desde el control que tiene el cursor. TEditMod no abre
   // su ayuda con F2 (TEditBtn si): RFC y vendedor se atienden aqui.
   IF nKey == VK_F2
      IF oSender:nIndex == 1
         ::AddFactura()
      ELSEIF ::oActiveControl == ::oED_RFC
         ::ClaveRFCBtnClick( ::oED_RFC )
      ELSEIF ::oActiveControl == ::oED_Vendedor
         ::ED_VendedorBtnClick( ::oED_Vendedor )
      ELSE
         ::BtnNewClick()
      ENDIF
      RETURN 0
   ENDIF

   IF oSender:nIndex==2
      DO CASE
         CASE nKey == VK_F3
              ::BtnDelClick()
         CASE nKey == VK_F4
              ::BtnEditClick()
         CASE nKey == VK_F5
              ::BtnNotasItemClick()
         CASE nKey == VK_F6
              ::BtnDescuentoClick()
      END CASE
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormRemisiones

   LOCAL cSQLQuery
   LOCAL cFoliosVenta
   LOCAL nn
   LOCAL cFolioSel, dFechaSel
   LOCAL lCredito, cCreIdCli, cCreRFC
   LOCAL cCapturo, cVendCli, cVendDoc, lDisplay

   HB_SYMBOL_UNUSED( oSender )

   IF ::oNE_CodeCliente:Value == NIL
      AvisoGrande( ;
         "ES NECESARIO QUE PASE POR EL RFC.. PARA OBTENER LOS DATOS DEL CLIENTE", ;
         "Remisiones" )
      RETURN .F.
   ENDIF

   // Quien captura (control de credito etapa 2): con usuarios activos se pide su
   // PIN; si no se da, la captura sigue abierta. Sin usuarios cCapturo = "".
   cCapturo := UsuarioQueCaptura( "Grabar remisión - PIN de quien captura" )
   IF cCapturo == NIL
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // Guardar cambios del documento.
   //
   // Tanto REMISION como NC nacen PENDIENTES.
   // Ningún documento afecta CxC desde este método.
   // -------------------------------------------------------------------------
   IF ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Update()
   ENDIF

   ::oSQLFacturas:RefreshCurrent()

   // Datos para el control de credito (antes de que CalculaTotal refresque la lista).
   lCredito  := ( Upper( AllTrim( hb_ValToStr( ::oSQLFacturas:condiciones_pago ) ) ) == "CREDITO" ) .AND. ;
                ! ( Upper( AllTrim( hb_ValToStr( ::oSQLFacturas:tipo_comprobante ) ) ) == "NC" ) .AND. ;
                ::oCbxTipoRemision:nIndex != REMISION_NC
   cCreIdCli := AllTrim( hb_ValToStr( ::oSQLFacturas:id_cliente ) )
   cCreRFC   := AllTrim( hb_ValToStr( ::oSQLFacturas:rfc_cliente ) )

   // Remision capturada: al terminar se recarga la lista y se queda en ella.
   cFolioSel := RemCxCTexto( ::oSQLFacturas:folio_remision )
   dFechaSel := ::oSQLFacturas:fecha_remision
   IF Empty( cFolioSel ) .AND. HB_ISCHAR( ::oNE_FolioFactura:Cargo )
      cFolioSel := AllTrim( ::oNE_FolioFactura:Cargo )
      dFechaSel := ::oED_FechaFactura:Value
   ENDIF

   // -------------------------------------------------------------------------
   // Folios de venta.
   // -------------------------------------------------------------------------
   IF Len( ::aFoliosVenta ) > 0

      cFoliosVenta := ""

      FOR nn := 1 TO Len( ::aFoliosVenta )

         IF Empty( cFoliosVenta )

            cFoliosVenta := ::aFoliosVenta[nn]

         ELSE

            IF At( ::aFoliosVenta[nn], cFoliosVenta ) == 0
               cFoliosVenta += "-" + ::aFoliosVenta[nn]
            ENDIF

         ENDIF

      NEXT

      cSQLQuery := ;
         "UPDATE remisiones_historico SET " + ;
         "folio_venta='" + cFoliosVenta + "' WHERE " + ;
         "folio_remision='" + ::oNE_FolioFactura:Cargo + "' AND " + ;
         "fecha_remision='" + DToS( ::oED_FechaFactura:Value ) + "' AND " + ;
         "id_empresa='" + AppData:cIDCompany + "'"

      AppData:oMySQLMain:Execute( cSQLQuery )

   ENDIF

   // Vendedor del cliente (Cargo, al elegir el cliente; NIL al editar) y el de la
   // remision: si son distintos queda en la bitacora quien lo cambio.
   cVendCli := IIF( HB_ISCHAR( ::oED_Vendedor:Cargo ), Rem_ClaveVendedor( ::oED_Vendedor:Cargo ), "" )
   cVendDoc := Rem_ClaveVendedor( ::oED_Vendedor:Value )

   // Vendedor al catalogo del cliente SOLO si el cliente no tenia (Cargo = el del
   // catalogo al elegir el cliente, "" = sin vendedor). Si ya tenia, no se cambia.
   IF HB_ISCHAR( ::oED_Vendedor:Cargo ) .AND. Empty( ::oED_Vendedor:Cargo ) .AND. ;
      ! Empty( Rem_ClaveVendedor( ::oED_Vendedor:Value ) ) .AND. ;
      ! Empty( AllTrim( hb_ValToStr( ::oNE_CodeCliente:Value ) ) )

      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt( "UPDATE cat_clientes SET id_vendedor=? WHERE id_cliente=?", ;
                  Rem_ClaveVendedor( ::oED_Vendedor:Value ), AllTrim( hb_ValToStr( ::oNE_CodeCliente:Value ) ) )
      AppData:oMySqlMain:Execute(cSQLQuery)
      ::oED_Vendedor:Cargo := Rem_ClaveVendedor( ::oED_Vendedor:Value )   // ya lo tiene

   ENDIF

   // -------------------------------------------------------------------------
   // Recargar detalle del documento actual.
   // -------------------------------------------------------------------------
   WITH OBJECT ::oSQLDetalle

      :oDataSource := AppData:oMySQLMain

      :cSelect := ;
         "SELECT * FROM remisiones_detalle WHERE " + ;
         "id_empresa='" + ::oSQLFacturas:id_empresa + "' AND " + ;
         "folio_remision='" + ::oSQLFacturas:folio_remision + "' AND " + ;
         "fecha_remision='" + DToS( ::oSQLFacturas:fecha_remision ) + "'"

      :Close()
      :lOpen := .T.

   END WITH

   ::CalculaTotal( .T. )

   // capturado_por: el primero que la grabo con su PIN (no se sobreescribe).
   IF ! Empty( cCapturo ) .AND. ! Empty( cFolioSel )
      lDisplay := AppData:oMySQLMain:lDisplayErrors
      AppData:oMySQLMain:lDisplayErrors := .F.
      AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE remisiones_historico SET capturado_por=? " + ;
         "WHERE id_empresa=? AND folio_remision=? AND fecha_remision=? AND COALESCE(capturado_por,'')=''", ;
         cCapturo, AppData:cIDCompany, cFolioSel, DToS( dFechaSel ) ) )
      AppData:oMySQLMain:lDisplayErrors := lDisplay
   ENDIF
   IF ! Empty( cVendCli ) .AND. ! ( cVendDoc == cVendCli ) .AND. ! Empty( cFolioSel )
      BitacoraRegistro( "CAMBIO_VENDEDOR", cCapturo, ;
         { "tipo_documento" => "REMISION", "folio" => cFolioSel, "fecha_documento" => dFechaSel, ;
           "id_cliente" => cCreIdCli, "rfc_cliente" => cCreRFC, ;
           "motivo" => "Vendedor del cliente " + cVendCli + ", en la remision " + ;
                       IIF( Empty( cVendDoc ), "sin vendedor", cVendDoc ) } )
   ENDIF

   // Remision aplicada editada: el cargo en CxC toma el nuevo total.
   ::SincronizarCargoRemision()

   // Control de credito (ModAutorizaciones): remision A CREDITO.
   // AVISO: informa y sigue. BLOQUEO: solo con autorizacion (queda en la remision);
   // sin ella la captura sigue abierta.
   IF lCredito .AND. ! Empty( cFolioSel )
      IF ! ControlCreditoDocumento( "REMISION", cFolioSel, dFechaSel, cCreIdCli, cCreRFC, ;
                                    ::oNE_TotalGeneral:Value, .F. )
         RETURN .F.
      ENDIF
   ENDIF

   // -------------------------------------------------------------------------
   // IMPORTANTE:
   //
   // Aquí ya NO se genera movimiento CxC.
   //
   // REMISION:
   //    Queda PENDIENTE hasta ejecutar "Aplicar Remisión".
   //
   // NOTA DE CREDITO:
   //    Queda PENDIENTE hasta ejecutar "Aplicar Nota de Crédito".
   // -------------------------------------------------------------------------

   // -------------------------------------------------------------------------
   // Cerrar captura.
   // -------------------------------------------------------------------------
   IF ::oFolderPage2:lEnabled

      IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
         ::oSQLFacturas:Cancel()
      ENDIF

      ::oFolderPage2:lEnabled := .F.

   ENDIF

   ::oTabCtrl:nIndex := 1

   IF ! ::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF

   // Recargar lista y tarjetas y quedar en la remision capturada.
   ::SeleccionarRemision( cFolioSel, dFechaSel )
   ::oBrwFacturas:SetFocus( .T. )

   // Remision a credito: preguntar si se aplica a CxC ahora (si se olvida, queda
   // Aplicar a CxC > Aplicar remision). Solo si la lista quedo en esa remision.
   IF lCredito .AND. ! Empty( cFolioSel ) .AND. ;
      Upper( RemCxCTexto( ::oSQLFacturas:folio_remision ) ) == Upper( cFolioSel )
      ::AplicarRemision( .T. )
   ENDIF

   ::oTimerCount:Enable()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnImportarVentaClick( oSender ) CLASS TFormRemisiones
  LOCAL lExisteVenta,nTopBalon,nLeftBalon

  lExisteVenta:= .F.
  Wait_On("Importando Artículos de Sistemas SIA..","OreganoSoftware")
  lExisteVenta:= ::ImportarVentasDeSIA()
  Wait_Off()
  ::lAddOther:= .F.
  IF lExisteVenta
     ::oNE_TotalVenta:lEnabled := .f.
     ::oBrwDetalle:SetFocus()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ImportarVentasDeSIA( aSales ) CLASS TFormRemisiones
   LOCAL cCaja, nRemision, cQuery, nn, nLenArray,aPartidas,nRecordDBF
   LOCAL nIVA, nImporte, nPrecioDescto,nTotalConIVA,nTotalSinIVA,nProcess
   LOCAL nPrecioItem,nImporteDescto,nSubTotDescto,nPrecioIVA,nDescuento,cTipoDeIVA

   aPartidas:= {}

   Application:lBusy:= .T.
   cCaja:= ::aCajas[ ::oCbxCajas:nIndex, 1 ]
   nRemision:= Rem_FolioVenta( ::oED_FolioVenta:Value )
   nProcess:= 0
   AppData:oDbfRemisionD:OrdSetFocus(1)
   AppData:oDbfRemisionM:OrdSetFocus(3)
   IF AppData:oDbfRemisionM:Seek( cCaja + Str( nRemision, 7 ) )
      IF AppData:oDbfFacturaD:Seek( cCaja + Str( nRemision, 7 ) )
         nRecordDBF:= 0
         DO WHILE AppData:oDbfFacturaD:CLA_CAJA + Str( AppData:oDbfFacturaD:NFOLIO, 7 ) == ;
                  AppData:oDbfRemisionM:CLA_CAJA + Str( AppData:oDbfRemisionM:NFOLIO, 7 )
            ++nRecordDBF
            ++nProcess
            IF ::GrabarVentasDeSIA(nRecordDBF) == .F.
               Application:lBusy:= .F.
               RETURN .F.
            ENDIF
            ::oBrwDetalle:Refresh()
            IF nProcess>5
               ProcessMessages()
               nProcess:= 0
            ENDIF
            AppData:oDbfFacturaD:Skip()
         ENDDO
         WITH OBJECT ::oSQLDetalle
            :oDataSource := AppData:oMySQLMain
            :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                        "FROM remisiones_detalle AS detalle " + ;
                        "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                        "WHERE "+;
                        "detalle.id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                        "detalle.folio_remision='" + ::cFolioCaptura + "' AND "+;
                        "detalle.fecha_remision='" + DToS(::dFechaCaptura) + "' ORDER BY id_empresa,folio_remision"
            :Close()
            :lOpen := .T.
         END WITH
         IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
            ::oSQLFacturas:Cancel()
         ENDIF
         ::CalculaTotal(.T.)
      ELSE
         Application:lBusy:= .F.
         AvisoGrande( "NO EXISTE EL DETALLE DE LA FACTURA EN SIA: " + hb_NToS( Rem_FolioVenta( ::oED_FolioVenta:Value ) ) + " EN LA CAJA: "+ cCaja, ;
                  "Aviso del Sistema")
         RETURN .F.
      ENDIF
   ELSE
      Application:lBusy:= .F.
      AvisoGrande( "NO EXISTE EL FOLIO DE REMISION: " + hb_NToS( Rem_FolioVenta( ::oED_FolioVenta:Value ) ) + " EN LA CAJA: "+ cCaja, ;
               "Aviso del Sistema")
      RETURN .F.
   ENDIF
   Application:lBusy:= .F.

RETURN .T.

//------------------------------------------------------------------------------
METHOD GrabarVentasDeSIA(nRecord_SIA) CLASS TFormRemisiones
   LOCAL cSQLQuery,aClientes,nIVA,nImporte,nFolioFactura,nPrecioDescto
   LOCAL nPrecioItem,nImporteDescto,nSubTotDescto,nPrecioIVA,nDescuento,cTipoDeIVA
   LOCAL nTotalConIVA,nTotalSinIVA,nLastFolio,aFolios,aLastFolios,nLen,nn
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA,nRecnoFactura

   IF nRecord_SIA==NIL
      nRecord_SIA:= 1
   ENDIF
   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
   ::oNE_Sumatoria:Value:= 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value := 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_TotalGeneral:Value := 0
   ::lRfcOk:= .T.
   IF ::oSQLFacturas:lOnAppend()
      // Folio reservado con FOR UPDATE (ReservarFolioRemision, BrwPartidasRemisiones):
      // antes se calculaba sin bloqueo y dos estaciones podian obtener el mismo.
      nFolioFactura := ReservarFolioRemision()
      IF nFolioFactura <= 0
         ::oSQLFacturas:Cancel()
         AvisoGrande( "No fue posible reservar el folio de la remision. Intente de nuevo.", "Remisiones" )
         RETURN .F.
      ENDIF
      ::oSQLEmpresas:Refresh()

      ::oNE_FolioFactura:Cargo     := "B"+StrZero(nFolioFactura,8)

      ::oSQLFacturas:id_empresa    := AppData:cIDCompany
      ::oSQLFacturas:folio_remision:= "B"+StrZero(nFolioFactura,8)
      ::oSQLFacturas:fecha_remision:= ::oED_FechaFactura:Value
      ::oSQLFacturas:hora_remision := Time()
      ::oSQLFacturas:id_cliente    := ::oSQLClientes:id_cliente
      ::oSQLFacturas:rfc_cliente   := IF( ::oSQLClientes:nif!=NIL .AND. !Empty(::oSQLClientes:nif),::oSQLClientes:nif,::oSQLClientes:id_cliente)
      ::oSQLFacturas:nom_cliente   := ::oSQLClientes:nombre_cliente
      ::oSQLFacturas:estatus       := "P"
      ::oSQLFacturas:estatus_cxc   := "PENDIENTE"
      ::oSQLFacturas:send_email    := "N"
      ::oSQLFacturas:vigente       := "S"
      ::oSQLFacturas:tipo_cfdi     := "Normal"
      ::oSQLFacturas:fecha_vigencia:= ::oED_FechaVigencia:Value
      DO CASE
      CASE ::oCbxTipoRemision:nIndex == REMISION_DIRECTA
         ::oSQLFacturas:tipo_remision := "Directa"
      CASE ::oCbxTipoRemision:nIndex == REMISION_SIA
         ::oSQLFacturas:tipo_remision := "Sistemas SIA"
      CASE ::oCbxTipoRemision:nIndex == REMISION_NC
         ::oSQLFacturas:tipo_remision := "Nota de crédito"
      ENDCASE
      ::oSQLFacturas:condiciones_pago:= IF( ::oCbxCondiciones:nIndex==1,"CONTADO", "CREDITO" )
      ::oSQLFacturas:id_vendedor   := ::oED_Vendedor:Value
      ::oSQLFacturas:dia_credito   := ::oED_DiasVigencia:Value
      ::oSQLFacturas:iva_porciento := ::oED_IVA:Value
      ::oSQLFacturas:dias_credito  := ::oED_DiasCredito:Value
      ::oSQLFacturas:precio_cliente:= IF( !Empty(::oNE_PrecioCliente:Value),Val(::oNE_PrecioCliente:Value),0)
      ::oSQLFacturas:descto1       := 0
      ::oSQLFacturas:descuentos    := ::oNE_ImporteDescuento:Value
      ::oSQLFacturas:subtotal_descuento:= ::oNE_Sumatoria:Value-::oNE_ImporteDescuento:Value
      ::oSQLFacturas:iva           := ::oNE_ImporteIVA:Value
      ::oSQLFacturas:subtotal_iva  := 0
      ::oSQLFacturas:total         := ::oNE_TotalGeneral:Value
      ::oSQLFacturas:iva_retenido  := 0
      ::oSQLFacturas:retener_iva   := 0
      IF Len(AllTrim(::oSQLFacturas:folio_venta)) >= 90
         ::oSQLFacturas:folio_venta:= ""
      ENDIF
      IF !::lAddOther
         ::oSQLFacturas:fecha_venta:= AppData:oDbfRemisionM:FECHA
         ::oSQLFacturas:total_venta:= AppData:oDbfRemisionM:TOTAL
         ::oSQLFacturas:clave_caja := AppData:oDbfRemisionM:CLA_CAJA
      ELSE
         ::oSQLFacturas:total_venta+= AppData:oDbfRemisionM:TOTAL
      ENDIF
      IF AppData:oDbfRemisionM:FieldExist("REMISION")
         AAdd(::aFoliosVenta,AllTrim(Str(AppData:oDbfRemisionM:REMISION)) )
      ELSE
         AAdd(::aFoliosVenta,AllTrim(Str( AppData:oDbfRemisionM:NFOLIO)) )
      ENDIF
      IF ::oSQLClientes:RecCount() > 0
         ::oSQLFacturas:dom_cliente    := ::oSQLClientes:domicilio
         ::oSQLFacturas:num_int_cliente:= ""
         ::oSQLFacturas:num_ext_cliente:= ""
         ::oSQLFacturas:col_cliente    := ::oSQLClientes:colonia
         ::oSQLFacturas:codpos_cliente := ::oSQLClientes:cod_postal
         ::oSQLFacturas:loc_cliente    := ::oSQLClientes:localidad
         ::oSQLFacturas:mun_cliente    := ::oSQLClientes:municipio
         ::oSQLFacturas:edo_cliente    := ::oSQLClientes:estado
      ENDIF
      ::oSQLFacturas:Update()
      nRecnoFactura:= ::oSQLFacturas:Recno()
      dFecha_Global:= ::oSQLFacturas:fecha_remision
      xFolio_Global:= ::oSQLFacturas:folio_remision
      ::cFolioCaptura:= AllTrim( ::oSQLFacturas:folio_remision )
      ::dFechaCaptura:= ::oSQLFacturas:fecha_remision
   ENDIF
   IF ::lAddOther
      IF AppData:oDbfRemisionM:FieldExist("REMISION")
         AAdd(::aFoliosVenta,AllTrim(Str(AppData:oDbfRemisionM:REMISION)) )
      ELSE
         AAdd(::aFoliosVenta,AllTrim(Str( AppData:oDbfRemisionM:NFOLIO)) )
      ENDIF
   ENDIF
   cSQLQuery:= "SELECT * FROM cat_articulos WHERE "+;
               "id_item='"+AllTrim(AppData:oDbfFacturaD:CODIGO)+"'"
   WITH OBJECT ::oSQLItems
        :Close()
        :cSelect:= cSQLQuery
        :lOpen:= .T.
   END WITH
   IF ::oSQLItems:RecCount()=0
      ::oSQLItems:AddNew()
      ::oSQLItems:id_item:= AllTrim(AppData:oDbfFacturaD:CODIGO)
      ::oSQLItems:nombre_item:= AllTrim(AppData:oDbfFacturaD:DESCRIPCIO)
      ::oSQLItems:uni_entrada:= AppData:oDbfFacturaD:UNIDAD
      ::oSQLItems:unidad_sat:= AppData:oDbfFacturaD:UNIDAD_SAT
      ::oSQLItems:clave_sat:= AppData:oDbfFacturaD:CLAVE_SAT
      ::oSQLItems:precio0:= AppData:oDbfFacturaD:PRECIO
      ::oSQLItems:Update()
   ENDIF
   /*-------------------------------------------------------*/
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa:= AppData:cIDCompany
   IF Empty( ::cFolioCaptura )
      ::cFolioCaptura:= AllTrim( ::oSQLFacturas:folio_remision )
      ::dFechaCaptura:= ::oSQLFacturas:fecha_remision
   ENDIF
   ::oSQLDetalle:folio_remision:= ::cFolioCaptura
   ::oSQLDetalle:fecha_remision:= ::dFechaCaptura
   /*-------------------------------------------------------*/
   ::oSQLDetalle:id_item:= AppData:oDbfFacturaD:CODIGO
   ::oSQLDetalle:nom_item:= AppData:oDbfFacturaD:DESCRIPCIO
   ::oSQLDetalle:unidad_sat:= AppData:oDbfFacturaD:unidad_sat
   ::oSQLDetalle:clave_sat:= AppData:oDbfFacturaD:clave_sat

   IF AppData:oDbfFacturaD:IVA_PORCEN > 0
      ::oSQLDetalle:tipo_iva:= "IVA Incluido"
   ELSE
      ::oSQLDetalle:tipo_iva:= "Sin IVA"
   ENDIF

   ::oSQLDetalle:unidad:= AppData:oDbfFacturaD:UNIDAD
   ::oSQLDetalle:cantidad:= AppData:oDbfFacturaD:CANTIDAD
   ::oSQLDetalle:precio:= AppData:oDbfFacturaD:PRECIO
   ::oSQLDetalle:precio_descto:= 0.00 // AppData:oDbfFacturaD:PRECIO_DES
   ::oSQLDetalle:descto1:= 0.00 // AppData:oDbfFacturaD:DESCTO_POR
   ::oSQLDetalle:descuento:= AppData:oDbfFacturaD:DESCTO
   ::oSQLDetalle:subtotal_descuentos:= AppData:oDbfFacturaD:CANTIDAD*AppData:oDbfFacturaD:DESCTO
   ::oSQLDetalle:precio_iva:= AppData:oDbfFacturaD:PRECIO
   ::oSQLDetalle:subtotal_coniva:= AppData:oDbfFacturaD:IMPOR_IVA
   ::oSQLDetalle:iva_importe:= AppData:oDbfFacturaD:IVA_IMPORT
   ::oSQLDetalle:iva_porciento:= AppData:oDbfFacturaD:IVA_PORCEN
   ::oSQLDetalle:total:= AppData:oDbfFacturaD:IMPORTE
   ::oSQLDetalle:subtotal:= AppData:oDbfFacturaD:SUBTOTAL
   ::oSQLDetalle:matricula_alumno:= HB_NToS(AppData:oDbfFacturaD:NFOLIO)
   ::oSQLDetalle:Update()
   ::oSQLItems:Close()
   ::oBtnImportarVenta:Cargo:= .T.

   ::oSQLFacturas:Recno(nRecnoFactura)

   cImporte:= AllTrim(Str(AppData:oDbfFacturaD:SUBTOTAL))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
   cSubTotalIVA:= cEntero+"."+cDecimal
   ::oNE_Sumatoria:Value+= Val(cSubTotalIVA)

   cImporte:= AllTrim(Str(AppData:oDbfFacturaD:DESCTO))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
   cSubTotalIVA:= cEntero+"."+cDecimal
   ::oNE_ImporteDescuento:Value+= Val(cSubTotalIVA)

   cImporte:= AllTrim(Str((AppData:oDbfFacturaD:SUBTOTAL-AppData:oDbfFacturaD:DESCTO)))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
   cSubTotalIVA:= cEntero+"."+cDecimal
   ::oNE_SubDescuento:Value+= Val(cSubTotalIVA)

   cImporte:= AllTrim(Str(AppData:oDbfFacturaD:IVA_IMPORT))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
   cSubTotalIVA:= cEntero+"."+cDecimal
   ::oNE_ImporteIVA:Value+= Val(cSubTotalIVA)

   cImporte:= AllTrim(Str(AppData:oDbfFacturaD:IMPORTE))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
   cSubTotalIVA:= cEntero+"."+cDecimal
   ::oNE_TotalGeneral:Value+= Val(cSubTotalIVA)

   RETURN NIL

//------------------------------------------------------------------------------
// lSinRecargar: graba el total sin recargar la lista (a media captura).
METHOD CalculaTotal( lGrabarTotales, lSinRecargar ) CLASS TFormRemisiones
   LOCAL nRecNo, nSubTotal, nIva,cSQLQuery

   DEFAULT lGrabarTotales TO .F.
   DEFAULT lSinRecargar TO .F.

   nRecNo:= ::oSQLDetalle:Recno()

   ::oNE_Sumatoria:Value   := 0
   ::oNE_ImporteDescuento:Value:= 0
   ::oNE_SubDescuento:Value:= 0
   ::oNE_ImporteIVA:Value  := 0
   ::oNE_TotalGeneral:Value:= 0

   nIva:= 0
   WITH OBJECT ::oSQLDetalle
        :GoTop()
        DO WHILE ! :Eof()
           IF :iva_importe>0
              ::oNE_Sumatoria:Value+= RemisionSubtotalLinea( ::oSQLDetalle )
              ::oNE_ImporteIVA:Value+= :iva_importe
              IF :descuento>0
                 ::oNE_TotalGeneral:Value+= :total
              ELSE
                 ::oNE_TotalGeneral:Value+= :total
              ENDIF
              ::oNE_ImporteDescuento:Value+= :descuento
           ELSE
              ::oNE_Sumatoria:Value+= RemisionSubtotalLinea( ::oSQLDetalle )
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
   IF lGrabarTotales
      TEXT INTO cSQLQuery
         UPDATE remisiones_historico SET
                sumatoria=?, iva=?, descuentos=?, subtotal_descuento=?, total=?
                WHERE folio_remision=? AND fecha_remision=? AND id_empresa=?
      ENDTEXT
      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                              AllTrim(Str(::oNE_Sumatoria:Value)), ;
                              AllTrim(Str(::oNE_ImporteIVA:Value)), ;
                              AllTrim(Str(::oNE_ImporteDescuento:Value)), ;
                              AllTrim(Str(::oNE_SubDescuento:Value)), ;
                              AllTrim(Str(::oNE_TotalGeneral:value)), ;
                              IIF( ( ::lAddChg .OR. ::lEditarFactura ) .AND. ! Empty( ::cFolioCaptura ), ::cFolioCaptura, ::oSQLFacturas:folio_remision ), ;
                              DToS( IIF( ( ::lAddChg .OR. ::lEditarFactura ) .AND. ! Empty( ::cFolioCaptura ), ::dFechaCaptura, ::oSQLFacturas:fecha_remision ) ), ;
                              AppData:cIDCompany )
      AppData:oMySQLMain:Execute( cSQLQuery )
      IF ! lSinRecargar
         ::oSQLFacturas:Refresh()
         // El Refresh puede dejar la lista en otra remision (otra estacion grabo una).
         IF ( ::lAddChg .OR. ::lEditarFactura ) .AND. ! Empty( ::cFolioCaptura )
            ::BuscarEnLista( ::cFolioCaptura, ::dFechaCaptura )
         ENDIF
      ENDIF
   ENDIF
   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD CrearZIPs( oSender ) CLASS TFormRemisiones

   WITH OBJECT TFormZip():New()
        :ShowModal()
        IF :nModalResult == mrOK
           // :cStringPedidos
        ENDIF
        :Close()
   END WITH

 RETURN NIL

//------------------------------------------------------------------------------
METHOD ImprimirFormato(oSender) CLASS TFormRemisiones
/*-----------------------------------------------------------------------------------------------*/

  IF ! ConnectSesionBD()
    AvisoGrande( "LA CONEXION CON EL SERVIDOR SE PERDIO..(MySQL)", "SoftAdmin" )
    RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD Remision2PDF( oSender ) CLASS TFormRemisiones
   LOCAL cFilePDF,nError,cSQLQuery

   WITH OBJECT TRemisionPDF():Create()
        :New( ::oSQLEmpresas, ::oSQLFacturas, ::oSQLDetalleMain )
        cFilePDF:= :cFilePDF
        IF !Empty(::oSQLFacturas:folio_venta)
           :cFolioTicket:= ::oSQLFacturas:folio_venta
        ENDIF
        IF :ImprimeRemision()
           :End( .F. )
        ENDIF
        IF hb_isPointer( :pPdf )
           HPDF_Free( :pPdf )
        ENDIF
         IF ! HB_FileExists( Application:cDirectory + "sumatrapdf.exe" )
            wapi_ShellExecute( 0, 'open', cFilePDF, , 0, 0 )
         ELSE
            WITH OBJECT TFormViewPDF():New(Self)
                 :cFilePDF:= cFilePDF
                 :nShowMode:= smMAXIMIZE
                 :ShowModal()
            END WITH
         ENDIF
         cSQLQuery:= "UPDATE remisiones_historico SET estatus='T' WHERE "+;
                     "id_empresa='"+::oSQLEmpresas:id_empresa+"' AND "+ ;
                     "folio_remision='"+::oSQLFacturas:folio_remision+"' AND "+ ;
                     "fecha_remision='"+DToS(::oSQLFacturas:fecha_remision)+"'"
         AppData:oMySqlMain:Execute(cSQLQuery)
         ::oSQLFacturas:RefreshCurrent()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ImportarTotalSIA( oSender, oNextCtl ) CLASS TFormRemisiones
   LOCAL cSQLQuery,oSQLVenta,oSQLClaves,lRefacturar,cPassword,cKeyWord,nReglon
   LOCAL oSQLPagos,lPedirFormaPago,cCaja,nRemision,cError

   Application:lBusy:= .T.
   cCaja:= ::aCajas[ ::oCbxCajas:nIndex, 1 ]
   // Folio del ticket como numero (el campo es de texto; Val como en Facturacion).
   nRemision:= Rem_FolioVenta( ::oED_FolioVenta:Value )
   AppData:oDbfRemisionD:OrdSetFocus(1)
   AppData:oDbfRemisionM:OrdSetFocus(3)
   IF nRemision <= 0
      Application:lBusy:= .F.
      ::oED_FolioVenta:SetFocus(.T.)
      RETURN .F.
   ENDIF
   // Caja + folio con la misma funcion que Facturacion (SIA_BuscarTicket).
   IF SIA_BuscarTicket( cCaja, nRemision, @cError )
      ::oNE_TotalVenta:Value:= AppData:oDbfRemisionM:TOTAL
      ::oNE_TotalVenta:Refresh()
      ::oBtnImportarVenta:lEnabled:= .T.
   ELSE
      Application:lBusy:= .F.
      AvisoGrande( cError, "Aviso del Sistema" )
      ::oBtnImportarVenta:lEnabled:= .F.
      RETURN .F.
   ENDIF
   Application:lBusy:= .F.

   RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormRemisiones

   LOCAL nRegistros

   IF Empty( AllTrim( ::oED_RFC:Value ) )
      ::oED_RFC:SetFocus()
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // Nota de Crédito:
   // No captura partidas normales.
   // Abre documentos relacionados mediante BrwDetalleDR.
   // -------------------------------------------------------------------------
   IF ::oCbxTipoRemision:nIndex == REMISION_NC
      ::NotasDeCredito( oSender )
      RETURN NIL
   ENDIF

   // -------------------------------------------------------------------------
   // Remisión Directa / Sistemas SIA:
   // Conserva exactamente la captura actual de partidas.
   // -------------------------------------------------------------------------
   nRegistros := ::oSQLDetalle:RecCount()

   WITH OBJECT TFormItemsRemisiones():New( Self )

      :oBV_DatosGets:lEnabled      := .T.
      :oBV_BtnsOkCancel:lEnabled   := .T.
      :nCapturaItem                := nRegistros
      :oBtnAddPartida:lEnabled     := .F.
      :oBtnDelPartida:lEnabled     := .F.
      :lCapturaSIA                 := .T.
      :oED_IvaConcepto:Value       := ::oED_IVA:Value

      :oED_IdItem:SetFocus( .T. )
      :ShowModal()

   END WITH

   ::oSQLDetalle:Refresh()

   ::oBtnAddItem:lEnabled   := .T.
   ::oBtnEditItem:lEnabled  := .T.
   ::oBtnDelItem:lEnabled   := .T.
   ::oBtnNotasItem:lEnabled := .T.

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormRemisiones

  IF ::oBrwdetalle:nLen == 0
     MsgBeep()
     RETURN NIL
  ENDIF
  // Solo consulta (con abonos en CxC, timbrada, NC aplicada): F3 no borra.
  IF ! ::oBV_Head:lEnabled
     MsgBeep()
     RETURN NIL
  ENDIF
  IF PreguntaGrande("Seguro de <Eliminar> el Concepto seleccionado?","Eliminar",,,.T.)
     ::oSQLDetalle:Delete()
     // El concepto ya se borro en la base: se graba el total en el momento. Antes
     // solo al Aceptar; con Cancelar la lista quedaba con el total anterior.
     IF ::oSQLDetalle:Eof() .AND. ::oSQLDetalle:RecCount() > 0
        ::oSQLDetalle:GoBottom()   // se borro el ultimo concepto
     ENDIF
     ::CalculaTotal( .T., .T. )
     ::oBrwDetalle:Refresh()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditClick( oSender ) CLASS TFormRemisiones
  LOCAL cSQLQuery, aItems, nRecno

  nRecno:= ::oSQLDetalle:Recno()

  cSQLQuery:= "SELECT id_item,nombre_item,precio0,precio1,precio2,precio3,precio4,precio5,unidad,iva FROM cat_articulos "+ ;
              "WHERE id_item='" + ::oSQLDetalle:id_item + "'"

  aItems:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  IF ( aItems == NIL ) .OR. ( Len( aItems ) = 0 )
     AvisoGrande("Artículo NO existe en la tabla... por favor verifique")
     RETURN .F.
  ENDIF

  WITH OBJECT TFormPartidas()
       :oSQLEmpresas:= ::oSQLEmpresas
       :oSQLFacturas:= ::oSQLFacturas
       :oSQLDetalle := ::oSQLDetalle
       :oNE_Cliente := ::oNE_CodeCliente:Value
       :oNE_RFC:= ::oED_RFC:Value
       :lAddEdit:= .F.
       :oNE_PUCliente:=::oNE_PrecioCliente:Value
       :New()
       :oED_Nombre:Value:= ::oSQLDetalle:nom_item
       :oED_Clave:Value:= ::oSQLDetalle:id_item
       :oED_Unidad:Value:= ::oSQLDetalle:unidad
       :oED_Cantidad:Value:= ::oSQLDetalle:cantidad
       :oED_Precio:Value:= aItems[1,3]
       :oNE_PrecioIVA:Value:= ::oSQLDetalle:precio_iva
       :oED_PorCienDescto:Value:= ::oSQLDetalle:descto1
       :oNE_ImpDescto:Value:= ::oSQLDetalle:descuento
       :oNE_TotalPartida:Value:= ::oSQLDetalle:total
       :oBtnNext:lEnabled:= .F.
       :nCaptura:= 1
       :ShowModal()
       // .T.,.T.: la partida ya se grabo, el total tambien (ver BtnDelClick).
       IF :nModalResult == mrOK
          ::CalculaTotal( .T., .T. )
          :Close()
       ELSE
          IF :nCaptura > 0
             ::CalculaTotal( .T., .T. )
          ENDIF
          :Close()
       ENDIF
  END WITH
  ::oSQLDetalle:GoTo(nRecno)

  ::oBtnAddItem:lEnabled   := .T.
  ::oBtnEditItem:lEnabled  := .T.
  ::oBtnDelItem:lEnabled   := .T.
  ::oBtnNotasItem:lEnabled := .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditCheckState( oSender ) CLASS TFormRemisiones

RETURN ::oBrwDetalle:nLen > 0 .and. !::lClosed

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormRemisiones

  WITH OBJECT TFormDescripItems():New()
       :oMEMO_Nombre:value:= ::oSQLDetalle:nom_item
       :oMEMO_Descripcion:value:= ::oSQLDetalle:descripcion_item
       :ShowModal()
       IF :nModalResult == mrOK
          IF !Empty( AllTrim(:oMEMO_Nombre:value) )
             IF ! ::oSQLDetalle:lOnEdit()
                  ::oSQLDetalle:Edit()
             ENDIF
             ::oSQLDetalle:nom_item:= AllTrim(:oMEMO_Nombre:value)
             ::oSQLDetalle:descripcion_item:= AllTrim(:oMEMO_Descripcion:value)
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
METHOD VentasPorVendedor( oSender ) CLASS TFormRemisiones

   WITH OBJECT TFormRepMensual():New( Self )
        :oGB_Cliente:Hide()
        :lPorCliente:= .F.
        :lFacsCanceladas:= .F.
        :cTipoCFDI:= "Remisiones"
        :oFolder1:nIndex:= 1
        :oED_FechaDesde:SetFocus()
        :ShowModal()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_VendedorBtnClick( oSender, Value ) CLASS TFormRemisiones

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
// Vendedor del cliente desde su catalogo ("" o "NO" = sin vendedor). Cargo
// guarda el del catalogo: al grabar, si el cliente no tenia vendedor se guarda
// el elegido en la remision; si ya tenia, el catalogo no se cambia.
//------------------------------------------------------------------------------
METHOD CargarVendedorCliente() CLASS TFormRemisiones

   LOCAL cVend := Rem_ClaveVendedor( ::oSQLClientes:id_vendedor )
   LOCAL cNombre

   ::oED_Vendedor:Cargo    := cVend
   ::oED_Vendedor:lEnabled := .T.

   IF Empty( cVend )
      ::oED_Vendedor:Value := ""
      ::oNE_Vendedor:Value := ""
   ELSE
      ::oED_Vendedor:Value := cVend
      cNombre := Rem_NombreVendedor( cVend )
      ::oNE_Vendedor:Value := IIF( Empty( cNombre ), "EMPLEADO " + cVend + " NO EXISTE", cNombre )
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_VendedorExit( oSender, oNextCtl ) CLASS TFormRemisiones
  LOCAL cSQLQuery, cNombre

  // Clave normalizada (5 con 00005; "NO" = vacia), como en cat_empleados.
  cSQLQuery:= Rem_ClaveVendedor( oSender:value )
  IF Empty( cSQLQuery )
     AvisoGrande("NO PUEDE DEJAR LA CLAVE DEL VENDEDOR EN BLANCO!")
     RETURN .F.
  ENDIF
  oSender:value:= cSQLQuery
  cNombre:= Rem_NombreVendedor( cSQLQuery )
  IF Empty( cNombre )
     AvisoGrande("NO EXISTE EL VENDEDOR " + cSQLQuery + " EN EL CATÁLOGO DE EMPLEADOS.")
     RETURN .F.
  ENDIF
  ::oNE_Vendedor:Value:= cNombre

  // Despues del vendedor sigue Observacion: IVA, Condiciones (sale de Dias
  // vigencia) y Dias credito estan fuera del Tab. Si eligio otro control con el
  // mouse, se respeta.
  IF oNextCtl == NIL .OR. oNextCtl == ::oED_IVA .OR. oNextCtl == ::oCbxCondiciones .OR. ;
     oNextCtl == ::oED_DiasCredito
     ::oED_Observacion:SetFocus(.T.)
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormRemisiones
   LOCAL lRetorno

   IF ! HayNumeros(oSender:Value)
       oSender:Value:= PadR(oSender:Value,80)
       lRetorno:= ::BuscarClientePorNombre(oSender:Value)
       oSender:Value:= PadR(oSender:Value,80)
       oSender:ReDraw()
       ::SetFocus(.T.)
       RETURN lRetorno
   ENDIF
   WITH OBJECT TFormHelpClientes():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          IF :cID_Cliente==NIL .OR. Empty(:cID_Cliente)
             AvisoGrande("ES NECESARIO QUE SELECCIONE UN CLIENTE...","Oregano-CFDI")
             RETURN .F.
          ENDIF
          oSender:Value:= :cRFC_Cliente
          ::cID_Cliente := :cID_Cliente
          ::oNE_CodeCliente:Value :=  :cID_Cliente
          ::oNE_PrecioCliente:Value:= :cPrecioVenta
       ENDIF
   END WITH
   oSender:Value:= PadR(oSender:Value,80)
   ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormRemisiones
  LOCAL cSQLQuery,aClientes,cRFC,cChar,nLenRFC,nMes,nDia,lRetorno

  aClientes:= {}

  IF ( oNextCtl == ::oGB_Aceptar    )
     IF Empty(AllTrim( oSender:value ))
        AvisoGrande( "NO PUEDE DEJAR EL R.F.C. EN BLANCO" )
        oSender:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
     ENDIF
  ENDIF
  IF ( oNextCtl == ::oGB_Cancelar    )
     RETURN .T.
  ENDIF
  IF ! HayNumeros(oSender:value)
      oSender:value:= PadR(oSender:value,80)
      lRetorno:= ::BuscarClientePorNombre(oSender:value)
      oSender:value:= PadR(oSender:value,80)
      IF lRetorno
         IF ::oCbxTipoRemision:nIndex == REMISION_NC
            ::oED_Vendedor:SetFocus( .T. )   // IVA esta fuera del Tab
         ENDIF
      ENDIF
      RETURN lRetorno
  ENDIF

  nLenRFC:= Len( AllTrim(oSender:value) )
  cRFC   := AllTrim(oSender:value )

  // OEMG680314RR7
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
     OTHER
       AvisoGrande( "R.F.C. MAL FORMADO POR FAVOR VERIFIQUE.." )
       oSender:SetFocus()
       ::lRfcOk:= .F.
       RETURN .F.
  ENDCASE
  IF ::oNE_CodeCliente:Value!=NIL .AND. !Empty(::oNE_CodeCliente:Value)
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE nombre_cliente='"+AllTrim(::oNE_CodeCliente:Value)+"'"
  ELSE
     cSQLQuery:= "SELECT * FROM cat_clientes WHERE nombre_cliente='"+AllTrim(oSender:Value)+"'"
  ENDIF
  ::oSQLClientes:= AppData:oMySqlMain:Query(cSQLQuery)
  ::oSQLClientes:nCursorLocation:= adUseClient
  ::oSQLClientes:nCursorType:= adOpenDynamic
  ::oSQLClientes:nLockType:= adLockOptimistic
  ::oSQLClientes:Open()

  IF ::oSQLClientes:RecCount()>0
     ::oNE_CodeCliente:Value  := ::oSQLClientes:id_cliente
     ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
     ::oNE_Domicilio:Value    := ::oSQLClientes:domicilio
     ::oNE_Colonia:Value      := ::oSQLClientes:colonia
     ::oNE_CP:Value           := ::oSQLClientes:cod_postal
     ::oNE_Localidad:Value    := ::oSQLClientes:localidad
     ::oNE_Estado:Value       := ::oSQLClientes:estado
     ::oNE_Pais:Value         := "MÉXICO"
     ::lRfcOk                 := .T.

     // Vendedor del catalogo del cliente (antes: id_vendedor=!NIL truena/omitia).
     ::CargarVendedorCliente()

  ELSE
     ::oED_Vendedor:Value   := ""
     ::oED_Vendedor:lEnabled:= .T.
     ::oNE_Vendedor:Value   := ""
     ::lRfcOk:= .F.
     AvisoGrande( "EL R.F.C. NO SE ENCUENTRA EN EL CATALOGO DE CLIENTES.."+ HB_EOL() + ;
              "POR FAVOR VERIFIQUE..", "RFC NO ENCONTRADO" )
     RETURN .F.
  ENDIF
  IF ( ::oNE_PrecioCliente:Value == NIL ) .OR. Empty( ::oNE_PrecioCliente:Value )
       ::oNE_PrecioCliente:Value:= "1"
  ENDIF
  ::SetFocus(.T.)

  IF ::oCbxTipoRemision:nIndex == REMISION_NC
     ::oED_Vendedor:SetFocus( .T. )   // IVA esta fuera del Tab
  ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD BuscarClientePorNombre( cNombreCliente ) CLASS TFormRemisiones
  LOCAL cSQLQuery

  cSQLQuery:= "SELECT * FROM cat_clientes WHERE nombre_cliente='"+AllTrim(cNombreCliente)+"'"
  ::oSQLClientes:= AppData:oMySqlMain:Query(cSQLQuery)
  ::oSQLClientes:nCursorLocation:= adUseClient
  ::oSQLClientes:nCursorType:= adOpenDynamic
  ::oSQLClientes:nLockType:= adLockOptimistic
  ::oSQLClientes:Open()

  IF ::oSQLClientes:RecCount()==0
     WITH OBJECT TFormHelpClientes()
          :New( Self )
          :lNombreCliente:= .T.
          IF !Empty( AllTrim( cNombreCliente ) )
             :oEditBuscar:Value := AllTrim(cNombreCliente)
          ENDIF
          :lClienteSIA:= .F.
          :lVieneDeSIA:= .T.
          :ShowModal()
          IF :nModalResult == mrOK
             IF :cID_Cliente==NIL .OR. Empty(:cID_Cliente)
                AvisoGrande("ES NECESARIO QUE SELECCIONE UN CLIENTE...","Oregano-CFDI")
                RETURN .F.
             ENDIF
             cSQLQuery:= "SELECT * FROM cat_clientes WHERE id_cliente='"+:cID_Cliente+"'"
             ::oSQLClientes:= AppData:oMySqlMain:Query(cSQLQuery)
             ::oSQLClientes:nCursorLocation:= adUseClient
             ::oSQLClientes:nCursorType:= adOpenDynamic
             ::oSQLClientes:nLockType:= adLockOptimistic
             ::oSQLClientes:Open()
             IF !Empty(::oSQLClientes:nif)
                IF HayNumeros(::oSQLClientes:nif)
                   ::oED_RFC:Value:= ::oSQLClientes:nif
                ELSE
                   ::oED_RFC:Value:= ::oSQLClientes:nombre_cliente
                ENDIF
             ELSE
                ::oED_RFC:Value:= ::oSQLClientes:nombre_cliente
             ENDIF
             ::oNE_CodeCliente:Value  := ::oSQLClientes:id_cliente
             ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
             ::oNE_Domicilio:Value:= ::oSQLClientes:domicilio
             ::oNE_Colonia:Value  := ::oSQLClientes:colonia
             ::oNE_CP:Value       := ::oSQLClientes:cod_postal
             ::oNE_Localidad:Value:= ::oSQLClientes:localidad
             ::oNE_Estado:Value   := ::oSQLClientes:estado
             ::oNE_Pais:Value     := "MÉXICO"
          ENDIF
          :End()
          :oParent:End()
     END WITH
     ::SetFocus(.T.)
     RETURN .F.
  ELSE
     IF ::oSQLClientes:bloqueado=="SI"
        MsgBoxOG( "Clientes", ; // cTexto
                  "EL cliente : "+::oSQLClientes:id_cliente + " Nombre: "+ ::oSQLClientes:nombre_cliente+CRLF+;
                  "seleccionado se encuentra BLOQUEADO!","Cliente Bloqueado!",,,.F.)
        RETURN .F.
     ENDIF
     IF !Empty(::oSQLClientes:nif)
        IF HayNumeros(::oSQLClientes:nif)
           ::oED_RFC:Value:= ::oSQLClientes:nif
        ELSE
           ::oED_RFC:Value:= ::oSQLClientes:nombre_cliente
        ENDIF
     ELSE
        ::oED_RFC:Value:= ::oSQLClientes:nombre_cliente
     ENDIF
     ::oNE_CodeCliente:Value  := ::oSQLClientes:id_cliente
     ::oNE_NombreCliente:Value:= ::oSQLClientes:nombre_cliente
     ::oNE_Domicilio:Value    := ::oSQLClientes:domicilio
     ::oNE_Colonia:Value      := ::oSQLClientes:colonia
     ::oNE_CP:Value           := ::oSQLClientes:cod_postal
     ::oNE_Localidad:Value    := ::oSQLClientes:localidad
     ::oNE_Estado:Value       := ::oSQLClientes:estado
     ::oNE_Pais:Value         := "MÉXICO"
     ::oED_Vendedor:lEnabled  := .T.

     // Vendedor del catalogo del cliente ("NO" = sin vendedor).
     ::CargarVendedorCliente()
     RETURN .T.
  ENDIF

RETURN .f.

//------------------------------------------------------------------------------
// Control visible fuera del orden de tabulacion (y de solo lectura si se pide). Si el
// control no tiene lTabStop/lReadOnly, se deshabilita (tambien se lo salta el Tab).
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_FueraDeTab( oCtl, lSoloLectura )
   LOCAL lOk := .F.

   TRY
      oCtl:lTabStop := .F.
      IF lSoloLectura
         oCtl:lReadOnly := .T.
      ENDIF
      lOk := .T.
   CATCH
   END TRY
   IF ! lOk
      oCtl:lEnabled := .F.
   ENDIF

   RETURN NIL

//------------------------------------------------------------------------------
// Clave de vendedor normalizada: "" si viene vacia o "NO" (asi esta en
// cat_clientes cuando no tiene vendedor); si es numerica, a 5 digitos con
// ceros (cat_empleados usa 00005).
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_ClaveVendedor( x )
   LOCAL c, n, lDigitos := .T.

   IF x == NIL
      RETURN ""
   ENDIF
   c := AllTrim( IIF( HB_ISCHAR( x ), x, hb_ValToStr( x ) ) )
   IF Empty( c ) .OR. Upper( c ) == "NO"
      RETURN ""
   ENDIF
   FOR n := 1 TO Len( c )
      IF ! IsDigit( SubStr( c, n, 1 ) )
         lDigitos := .F.
         EXIT
      ENDIF
   NEXT
   IF lDigitos .AND. Len( c ) <= 5
      c := StrZero( Val( c ), 5 )
   ENDIF
   RETURN c

// Nombre del vendedor en cat_empleados ("" si no existe).
STATIC FUNCTION Rem_VendedorDelUsuario()

   // Control de credito etapa 2: el usuario que abrio Remisiones con su PIN
   // (UsuarioSesion, ModAutorizaciones). Si su rol es VENDEDOR devuelve su clave
   // de vendedor y solo ve lo suyo; los demas roles, o sin usuarios, "" (todas).
   // La usan FiltroRemisiones (lista y tarjetas) y ReportesRemisiones.
   LOCAL hUsu := UsuarioSesion( "REMISIONES" )

   IF HB_ISHASH( hUsu ) .AND. hb_HGetDef( hUsu, "rol", "" ) == "VENDEDOR"
      RETURN Rem_ClaveVendedor( hb_HGetDef( hUsu, "id_vendedor", "" ) )
   ENDIF

RETURN ""

//------------------------------------------------------------------------------
STATIC FUNCTION Rem_NombreVendedor( cClave )
   LOCAL xNombre

   IF Empty( cClave )
      RETURN ""
   ENDIF
   xNombre := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                 "SELECT nombre_empleado FROM cat_empleados WHERE id_empleado=?", cClave ) )
   RETURN IIF( HB_ISCHAR( xNombre ), AllTrim( xNombre ), "" )

//------------------------------------------------------------------------------
// Folio del ticket de SIA como numero (0 si esta vacio). El campo es de texto
// con picture 9999999999; puede llegar numerico (antes "otro folio" ponia 0).
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_FolioVenta( x )
   IF HB_ISNUMERIC( x )
      RETURN Int( x )
   ENDIF
   IF HB_ISCHAR( x )
      RETURN Int( Val( AllTrim( x ) ) )
   ENDIF
   RETURN 0

//------------------------------------------------------------------------------
STATIC FUNCTION HayNumeros(cRfc)
  LOCAL lHayNumero,nChar,nLen

  lHayNumero:= .F.
  nLen:= Len(cRfc)
  FOR nChar:= 1 TO nLen
      IF HB_IsNumeric( SubStr( cRfc, nChar, 1 ) )
         lHayNumero:= .T.
      ENDIF
  NEXT

RETURN lHayNumero

//------------------------------------------------------------------------------
METHOD TimerCountTimer( oSender ) CLASS TFormRemisiones

   LOCAL cSQLQuery
   LOCAL nRecs
   LOCAL dFechaUno
   LOCAL dFechaDos
   LOCAL nResult

   LOCAL dFecha

   LOCAL cTipoComprobante := ""
   LOCAL cEstatusNC       := ""
   LOCAL lMismoCliente

   HB_SYMBOL_UNUSED( oSender )

   ::oTimerCount:Stop()

   // Durante la captura (Nuevo/Editar) no se toca la lista: con el AddNew
   // pendiente el timer releia el renglon y el detalle. Mismo caso que la NC
   // B00048125 grabada sobre B00047913 en Facturas SIA (24-dic-2026).
   // Se vuelve a encender al grabar, cancelar o regresar a la lista.
   IF ::oFolderPage2:lEnabled .OR. ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
      RETURN NIL
   ENDIF

   // -------------------------------------------------------------------------
   // Aplicar NC inicia siempre deshabilitado.
   // Solamente una NC PENDIENTE podrá habilitarlo.
   // -------------------------------------------------------------------------
   ::HabilitarAplicarNC( .F. )

   // Con la lista vacia (filtro o tarjeta sin remisiones) los campos son NIL:
   // limpiar el detalle. nLen del browse puede seguir con el
   // valor de la consulta anterior; se revisa el dataset.
   IF ! ::oSQLFacturas:lOpen .OR. ::oSQLFacturas:RecCount() == 0 .OR. ::oSQLFacturas:Eof()
      IF ::oSQLDetalleMain:lOpen
         ::oSQLDetalleMain:Close()
         ::oBrwDetalleMain:Refresh()
      ENDIF
      ::MostrarTotalesRem()
      RETURN NIL
   ENDIF

   ++::nContadorRec

   IF ::nContadorRec > 30

      nResult := MySQLPingSesionBD()

      IF nResult != 0

         AvisoGrande( "La conexión con el servidor se perdio.. se cerrará" )

         IF ValType( ::oTimer ) == "O"
            ::Sender:End()
         ENDIF

         ::End()

         RETURN .F.

      ENDIF

      ::nContadorRec := 0

   ENDIF

   IF ::oBrwFacturas:nLen > 0

      // ----------------------------------------------------------------------
      // Control del TToolButton "Aplicar NC".
      //
      // Remisión normal  -> Deshabilitado
      // NC PENDIENTE     -> Habilitado
      // NC APLICADA      -> Deshabilitado
      // NC CANCELADA     -> Deshabilitado
      // ----------------------------------------------------------------------
      cTipoComprobante := ""
      cEstatusNC       := ""

      IF ::oSQLFacturas:tipo_comprobante != NIL
         cTipoComprobante := ;
            Upper( AllTrim( ::oSQLFacturas:tipo_comprobante ) )
      ENDIF

      IF ::oSQLFacturas:estatus != NIL
         cEstatusNC := ;
            Upper( AllTrim( ::oSQLFacturas:estatus ) )
      ENDIF

      ::HabilitarAplicarNC( ;
         cTipoComprobante == "NC" .AND. ;
         cEstatusNC == "PENDIENTE" )

      // ----------------------------------------------------------------------
      // Cargar cliente.
      // ----------------------------------------------------------------------
      // Por clave; sin clave, por RFC. Una remision sin clave ni RFC (NULL) ya no
      // truena en AllTrim (BASE/2022 reportado 2026-12-10): busca nif='' y no halla nada.
      IF ! Empty( RemCxCTexto( ::oSQLFacturas:ID_CLIENTE ) )
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( "SELECT * FROM cat_clientes WHERE id_cliente=?", ;
                                                     RemCxCTexto( ::oSQLFacturas:ID_CLIENTE ) )
      ELSE
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( "SELECT * FROM cat_clientes WHERE nif=?", ;
                                                     RemCxCTexto( ::oSQLFacturas:RFC_CLIENTE ) )
      ENDIF

      // Solo si cambia el cliente (cada recarga son consultas al servidor).
      IF ! Empty( RemCxCTexto( ::oSQLFacturas:ID_CLIENTE ) )
         lMismoCliente := ::oSQLClientes:lOpen .AND. ::oSQLClientes:RecCount() == 1 .AND. ;
                          RemCxCTexto( ::oSQLClientes:id_cliente ) == RemCxCTexto( ::oSQLFacturas:ID_CLIENTE )
      ELSE
         lMismoCliente := ::oSQLClientes:lOpen .AND. ::oSQLClientes:RecCount() == 1 .AND. ;
                          RemCxCTexto( ::oSQLClientes:nif ) == RemCxCTexto( ::oSQLFacturas:RFC_CLIENTE )
      ENDIF

      IF ! lMismoCliente
         ::oSQLClientes := AppData:oMySqlMain:Query( cSQLQuery )

         ::oSQLClientes:nCursorLocation := adUseClient
         ::oSQLClientes:nCursorType     := adOpenDynamic
         ::oSQLClientes:nLockType       := adLockOptimistic

         ::oSQLClientes:Open()
      ENDIF

      // ----------------------------------------------------------------------
      // Cargar detalle de la Remisión / Nota de Crédito seleccionada.
      // ----------------------------------------------------------------------
      cSQLQuery := ;
         "SELECT detalle.*,items.nombre_item " + ;
         "FROM remisiones_detalle AS detalle " + ;
         "LEFT JOIN cat_articulos AS items " + ;
         "ON detalle.id_item = items.id_item " + ;
         "WHERE " + ;
         "detalle.id_empresa='" + ;
         ::oSQLFacturas:id_empresa + "' AND " + ;
         "detalle.folio_remision='" + ;
         ::oSQLFacturas:folio_remision + "' AND " + ;
         "detalle.fecha_remision='" + ;
         DToS( ::oSQLFacturas:fecha_remision ) + "'"

      WITH OBJECT ::oSQLDetalleMain

         :Close()     // antes de oDataSource: si no, se reabre con la consulta anterior
         :oDataSource := AppData:oMySQLMain
         :cSelect     := cSQLQuery

         :lOpen := .T.

         IF ! :lOpen

            :Close()

            AvisoGrande( ;
               "No se puede abrir DETALLES" )

         ENDIF

      END WITH

      ::MostrarTotalesRem()

   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CbxTipoRemisionExit( oSender, oNextCtl ) CLASS TFormRemisiones

   // Es el OnExit de Condiciones (no de Tipo de remision). Antes, con CONTADO
   // brincaba a Folio Venta y se saltaba Observacion; ahora sigue el orden normal.
   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( oNextCtl )

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_DiasCreditoExit( oSender, oNextCtl ) CLASS TFormRemisiones

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( oNextCtl )

   // Contado = 0 dias (antes no se permitia el 0). Normalmente lo llena la vigencia.
   ::oED_FechaDePago:Value:= DateString( ::oED_FechaFactura:Value + ::oED_DiasCredito:Value, .F. )
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ObservacionExit( oSender, oNextCtl ) CLASS TFormRemisiones

   IF ::oCbxTipoRemision:nIndex == REMISION_NC
      ::oBtnAddItem:SetFocus( .T. )
      ::oBtnAddItem:Click()
      RETURN .T.
   ENDIF

  // Venta de SIA: sigue Fecha/Folio de venta. Directa: el panel de SIA esta
  // apagado, sigue Agregar concepto.
  IF ::oCbxTipoRemision:nIndex == REMISION_SIA
     ::oED_FechaVenta:SetFocus(.T.)
  ELSE
     ::oBtnAddItem:SetFocus(.T.)
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaVentaExit( oSender, oNextCtl ) CLASS TFormRemisiones
  ::oED_FolioVenta:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FolioVentaExit( oSender, oNextCtl ) CLASS TFormRemisiones
   LOCAL lReturn

   ::lExisteVenta := .F.
   ::oED_FolioVenta:Cargo := .F.

   // Nota de crédito: no utiliza folio de venta SIA.
   IF ::oCbxTipoRemision:nIndex == REMISION_NC
      ::oBtnImportarVenta:lEnabled := .F.
      RETURN .T.
   ENDIF

   // Como Facturacion SIA: solo no se busca si regresa a Fecha/Caja, al cliente o
   // cancela. Antes tambien con Tipo de remision, Condiciones o la pagina 1, y al
   // dar ENTER el foco caia en uno de ellos: el folio no se buscaba.
   IF ( oNextCtl == ::oED_FechaVenta ) .OR. ;
         ( oNextCtl == ::oCbxCajas ) .OR. ;
         ( oNextCtl == ::oGB_Cancelar ) .OR. ;
         ( oNextCtl == ::oED_RFC ) .OR. ;
         ( oNextCtl == ::oED_Vendedor )
      RETURN NIL
   ELSEIF oNextCtl == ::oGB_Aceptar
      IF ::oBrwDetalle:oDataSet:RecCount() > 0
         RETURN .T.
      ELSEIF !::lAddChg .AND. ::lEditarFactura
         RETURN .T.
      ENDIF
   ENDIF

   IF !Empty( oSender:Value )
      lReturn := ::ImportarTotalSIA()
      ::lExisteVenta := lReturn

      IF ::lExisteVenta
         ::oBtnImportarVenta:lEnabled := .T.
         ::oED_FolioVenta:Cargo := .T.
         ::oBtnImportarVenta:SetFocus( .T. )
      ELSE
         ::oBtnImportarVenta:lEnabled := .F.
      ENDIF

      RETURN lReturn
   ENDIF

RETURN .F.

//------------------------------------------------------------------------------
METHOD CbxTipoRemisionChange( oSender, nIndex, nOldIndex ) CLASS TFormRemisiones

   DO CASE
   CASE nIndex == REMISION_DIRECTA
      ::oBV_SistemasSIA:lEnabled   := .F.
      ::oED_FolioVenta:lEnabled    := .F.
      ::oED_FechaVenta:lEnabled    := .F.
      ::oBtnImportarVenta:lEnabled := .F.

   CASE nIndex == REMISION_SIA
      ::oBV_SistemasSIA:lEnabled   := .T.
      ::oED_FolioVenta:lEnabled    := .T.
      ::oED_FechaVenta:lEnabled    := .T.
      ::oBtnImportarVenta:lEnabled := .F.

   CASE nIndex == REMISION_NC
      ::oBV_SistemasSIA:lEnabled   := .F.
      ::oED_FolioVenta:lEnabled    := .F.
      ::oED_FechaVenta:lEnabled    := .F.
      ::oBtnImportarVenta:lEnabled := .F.
      ::lExisteVenta := .F.
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBorrarDetalleClick( oSender ) CLASS TFormRemisiones
   LOCAL cSQLQuery

   IF PreguntaGrande( "DESEA ELIMINAR LOS CONCEPTOS DE LA FACTURA?", "CANCELACION" )

      cSQLQuery:= "DELETE FROM remisiones_detalle WHERE " + ;
                  "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                  "folio_remision='" + ::oSQLFacturas:folio_remision + "' AND "+;
                  "fecha_remision='" + DToS(::oSQLFacturas:fecha_remision) + "'"
      AppData:oMySQLMain:Execute(cSQLQuery)

      cSQLQuery:= "UPDATE remisiones_historico SET "+;
                  "sumatoria='0',iva='0',descuentos='0',total='0',folio_venta='' "+;
                  "WHERE "+;
                  "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                  "folio_remision='" + ::oSQLFacturas:folio_remision + "' AND "+;
                  "fecha_remision='" + DToS(::oSQLFacturas:fecha_remision) + "'"
      AppData:oMySQLMain:Execute(cSQLQuery)

      ::oSQLFacturas:Refresh()

      WITH OBJECT ::oSQLDetalle
            :oDataSource:= AppData:oMySQLMain
            :cSelect:= "SELECT detalle.*,items.nombre_item " + ;
                       "FROM remisiones_detalle AS detalle " + ;
                       "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                       "detalle.id_empresa='"  + ::oSQLFacturas:id_empresa + "' AND " + ;
                       "detalle.folio_remision='" + ::oSQLFacturas:folio_remision + "' AND "+;
                       "detalle.fecha_remision='" + DToS(::oSQLFacturas:fecha_remision) + "' ORDER BY folio_remision"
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
      ::oBtnImportarVenta:lEnabled := .T.
      ::oCbxCajas:lEnabled:= .T.
      ::oED_FechaVenta:lEnabled:= .T.
      ::oED_FolioVenta:lEnabled:= .T.
      ::oED_FolioVenta:Value:= ""
      ::oED_FechaVenta:Value:= Date()
      ::oED_FolioVenta:Redraw()
      ::oED_FolioVenta:lFocused:= .T.
      ::oNE_TotalVenta:Value:= 0.00
      ::oED_FolioVenta:SetFocus(.T.)

   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BntOtroFolioSIAClick( oSender ) CLASS TFormRemisiones

   ::Enable()
   ::oBV_SistemasSIA:lEnabled:= .T.
   ::lAddOther:= .T.
   ::oBtnImportarVenta:lEnabled := .T.
   ::oCbxCajas:lEnabled:= .T.
   ::oED_FechaVenta:lEnabled:= .T.
   ::oED_FolioVenta:lEnabled:= .T.
   ::oED_FolioVenta:Value:= Space(10)
   ::oED_FechaVenta:Redraw()
   ::oED_FolioVenta:Redraw()
   ::oNE_TotalVenta:Value:= 0.00
   ::oED_FolioVenta:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
// Nueva remision: deja en blanco lo que quedaba de la remision anterior
// (cliente, vendedor, observaciones, totales y venta de SIA).
//------------------------------------------------------------------------------
METHOD LimpiarCapturaRemision() CLASS TFormRemisiones

   // Cliente: hay que volver a elegirlo (la grabacion usa oSQLClientes).
   ::oED_RFC:Value           := ""
   ::oNE_CodeCliente:Value   := ""
   ::oNE_NombreCliente:Value := ""
   ::oNE_Domicilio:Value     := ""
   ::oNE_NumExt:Value        := ""
   ::oNE_Colonia:Value       := ""
   ::oNE_CP:Value            := ""
   ::oNE_Localidad:Value     := ""
   ::oNE_Municipio:Value     := ""
   ::oNE_Estado:Value        := ""
   ::oNE_Pais:Value          := ""
   ::lRfcOk                  := .F.

   ::oNE_Vendedor:Value      := ""
   ::oED_Observacion:Value   := ""

   // Totales
   ::oNE_Sumatoria:Value        := 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value     := 0
   ::oNE_ImporteIVA:Value       := 0
   ::oNE_TotalGeneral:Value     := 0

   // Venta de SIA
   ::oED_FechaVenta:Value       := Date()
   ::oNE_TotalVenta:Value       := 0
   ::oED_FolioVenta:Cargo       := .F.
   ::lExisteVenta               := .F.
   ::oBtnImportarVenta:lEnabled := .F.

   ::oBrwDetalle:Refresh()

RETURN NIL

//------------------------------------------------------------------------------
// Dias de vigencia = dias de credito. Vigencia > 0: CREDITO; 0: CONTADO.
// Dias credito, Fecha vigencia y Fecha de pago salen de la vigencia y de la
// fecha de la remision (CxC toma dias_credito: GenerarCargoCxC).
//------------------------------------------------------------------------------
METHOD AplicarDiasCredito() CLASS TFormRemisiones

   LOCAL nDias := ::oED_DiasVigencia:Value
   LOCAL dFecha := ::oED_FechaFactura:Value

   IF ValType( nDias ) != "N"
      nDias := Val( hb_ValToStr( nDias ) )
   ENDIF
   IF nDias < 0
      nDias := 0
   ENDIF
   IF ValType( dFecha ) != "D" .OR. Empty( dFecha )
      dFecha := Date()
   ENDIF

   ::oCbxCondiciones:nIndex := IIF( nDias > 0, 2, 1 )
   ::oCbxCondiciones:Redraw()

   ::oED_DiasCredito:Value   := nDias
   ::oED_FechaVigencia:Value := dFecha + nDias
   ::oED_FechaDePago:Value   := DateString( dFecha + nDias, .F. )

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_DiasVigenciaExit( oSender, oNextCtl ) CLASS TFormRemisiones

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( oNextCtl )

   // Condiciones, Dias credito, Fecha vigencia y Fecha de pago salen de la vigencia.
   ::AplicarDiasCredito()
   ::oED_FechaVenta:Value:= ::oED_FechaFactura:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBloquearClienteClick( oSender ) CLASS TFormRemisiones
   LOCAL cBloquear,cIDcliente,cRFC,cNombre,cSQLQuery

   WITH OBJECT TFormBloquearRFC():New(Self)
        IF ::oSQLFacturas:RecCount()>0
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
           cIDcliente:= :oNE_ClaveCliente:value
           cRFC:= :oED_RFC:Value
           cNombre:= :oED_NombreCiente:Value
        ENDIF
        :End()
        :oParent:End()
   END WITH
   IF Empty(cRFC) .OR. cRFC==NIL
      cRFC:= ""
   ENDIF
   IF cBloquear=="SI"
      IF !Empty(cRFC)
         cSQLQuery:= "UPDATE cat_clientes SET bloqueado='SI' WHERE nif='" +cRFC +"'"
         IF AppData:oMySqlMain:Execute(cSQLQuery)
            MsgBoxOG( "Clientes", ; // cTexto
                      "Cliente.: "+ cIDcliente+ CRLF+;
                      "RFC.....: "+ cRFC      + CRLF+;  // cMessage
                      "NOMBRE..: "+ cNombre   + CRLF,"ha sido BLOQUEADO!!",,,.F.)
         ENDIF
      ENDIF
   ELSEIF cBloquear=="NO"
      IF !Empty(cRFC)
         cSQLQuery:= "UPDATE cat_clientes SET bloqueado='NO' WHERE nif='" +cRFC +"'"
         IF AppData:oMySqlMain:Execute(cSQLQuery)
            MsgBoxOG( "Clientes", ; // cTexto
                      "Cliente.: "+ cIDcliente+ CRLF+;
                      "RFC.....: "+ cRFC      + CRLF+;  // cMessage
                      "NOMBRE..: "+ cNombre   + CRLF,"ha sido DES-BLOQUEADO!!",,,.F.)
         ENDIF
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaFacturaExit( oSender, oNextCtl ) CLASS TFormRemisiones
  ::oED_RFC:Value:= ""
  // Cambio de fecha: recalcular Fecha vigencia y Fecha de pago con los mismos dias.
  ::AplicarDiasCredito()
RETURN Nil

//------------------------------------------------------------------------------
METHOD ReportesRemisiones( oSender ) CLASS TFormRemisiones

   LOCAL cSQL := "", cSQLQuery := "", cFiltros := ""
   LOCAL cRFCliente := "", cRFCReporte := ""
   LOCAL cVendedor := "", cVendReporte := ""
   LOCAL dFechaInicial := CToD( "" ), dFechaFinal := CToD( "" )
   LOCAL nTipoReporte := 1, nTipoSalida := 1
   LOCAL lOkPress := .F., oSQLRemisiones := NIL
   LOCAL cCampos, cRemisiones, cFacturas, cFiltrosFactura
   LOCAL oSQLCanceladas := NIL, cCancFiltros, cCancSQL, cMotivo, aCnt, nCanc := 0, nImpCanc := 0
   LOCAL lVerCanc := .F., cAutorizo := ""

   WITH OBJECT TFormFilter():New( Self )
      :ShowModal()
      IF :nModalResult == mrOK
         lOkPress     := .T.
         dFechaInicial := :oED_FechaInicial:Value
         dFechaFinal   := :oED_FechaFinal:Value
         nTipoReporte  := :oRM_TipoReporte:nIndex
         nTipoSalida   := :oRadioMenu:nIndex
         cRFCliente    := AllTrim( :oED_RFC:Value )
         cVendedor     := AllTrim( :oED_Vendedor:Value )
         IF ! Empty( cRFCliente )
            cRFCReporte := cRFCliente + " - " + AllTrim( :oNE_NombreCliente:Value )
         ENDIF
         IF ! Empty( cVendedor )
            cVendReporte := cVendedor + " - " + AllTrim( :oNE_Vendedor:Value )
         ENDIF
         :Close()
      ENDIF
   END WITH

   IF ! lOkPress
      RETURN .F.
   ENDIF

   // Etapa 2 (PIN/roles): el vendedor solo saca reportes de sus remisiones.
   IF ! Empty( Rem_VendedorDelUsuario() )
      cVendedor    := Rem_VendedorDelUsuario()
      cVendReporte := cVendedor + " - " + Rem_NombreVendedor( cVendedor )
   ENDIF

   IF Empty( dFechaInicial ) .OR. Empty( dFechaFinal ) .OR. ;
      dFechaInicial > dFechaFinal
      AvisoGrande( "Indique un rango de fechas valido.", "Reporte de ventas" )
      RETURN .F.
   ENDIF

   IF nTipoReporte < 1 .OR. nTipoReporte > 3
      AvisoGrande( "Seleccione Remisiones, Facturas o Consolidado.", "Reporte de ventas" )
      RETURN .F.
   ENDIF

   // Empresa que oculta el resumen a los empleados (MOEL): el reporte de ventas,
   // en todas sus variantes, tambien pide autorizacion (bitacora REPORTE_VENTAS).
   IF ::lOcultarResumen .AND. ! AutorizarOperacion( "REPORTE_VENTAS", @cAutorizo, ;
         { "tipo_documento" => "REMISION", ;
           "motivo" => { "Remisiones", "Facturas", "Consolidado" }[ nTipoReporte ] + ;
                       IIF( nTipoSalida == 1, " PDF", " Excel" ) + ;
                       " del " + DToC( dFechaInicial ) + " al " + DToC( dFechaFinal ) + ;
                       IIF( Empty( cRFCliente ), "", " cliente " + cRFCliente ) + ;
                       IIF( Empty( cVendedor ), "", " vendedor " + cVendedor ) } )
      RETURN .F.
   ENDIF

   // Proyeccion compatible con RepMensualRemisiones.fr3 y ExcelWriterXML.
   // El prefijo identifica las facturas sin modificar el formato del reporte.
   // Las NC de remision (devoluciones) restan: folio NC-... e importe negativo.
   cCampos := "master.fecha_remision AS fecha_remision, " + ;
              "IF( COALESCE(master.tipo_comprobante,'')='NC', " + ;
              "CONCAT('NC-', master.folio_remision), master.folio_remision ) AS folio_remision, " + ;
              "master.rfc_cliente AS rfc_cliente, " + ;
              "master.nom_cliente AS nom_cliente, " + ;
              "master.id_vendedor AS id_vendedor, " + ;
              "master.condiciones_pago AS condiciones_pago, " + ;
              "IF( COALESCE(master.tipo_comprobante,'')='NC', -ABS(master.total), master.total ) AS total "

   // Sin canceladas (misma regla que la lista y las tarjetas de Remisiones;
   // la NC cancelada queda con estatus CANCELADA).
   cFiltros := "WHERE master.id_empresa = ? " + ;
               "AND master.fecha_remision >= ? " + ;
               "AND master.fecha_remision <= ? " + ;
               "AND COALESCE(master.estatus,'') NOT IN ('X','C','CANCELADA') " + ;
               "AND COALESCE(master.vigente,'')<>'X' " + ;
               "AND COALESCE(master.estatus_cxc,'')<>'CANCELADA' "

   IF ! Empty( cRFCliente )
      cFiltros += "AND master.rfc_cliente = ? "
   ENDIF
   IF ! Empty( cVendedor )
      cFiltros += "AND master.id_vendedor = ? "
   ENDIF

   cRemisiones := "SELECT " + cCampos + ;
                  "FROM remisiones_historico AS master " + cFiltros

   // Facturas: normalizar fecha_factura y folio_factura para el reporte.
   // Solo timbradas con UUID: sin canceladas (X) ni las que no se timbraron (P).
   cFiltrosFactura := "WHERE master.tipo_comprobante = 'I' " + ;
                      "AND master.estatus = 'T' AND COALESCE(master.uuid,'')<>'' " + ;
                      "AND master.id_empresa = ? " + ;
                      "AND master.fecha_factura >= ? " + ;
                      "AND master.fecha_factura <= ? "
   IF ! Empty( cRFCliente )
      cFiltrosFactura += "AND master.rfc_cliente = ? "
   ENDIF
   IF ! Empty( cVendedor )
      cFiltrosFactura += "AND master.id_vendedor = ? "
   ENDIF

   cFacturas := "SELECT master.fecha_factura AS fecha_remision, " + ;
                "CONCAT('FAC-', master.folio_factura) AS folio_remision, " + ;
                "master.rfc_cliente AS rfc_cliente, " + ;
                "master.nom_cliente AS nom_cliente, " + ;
                "master.id_vendedor AS id_vendedor, " + ;
                "master.condiciones_pago AS condiciones_pago, " + ;
                "master.total AS total " + ;
                "FROM facturas_historico AS master " + cFiltrosFactura

   DO CASE
   CASE nTipoReporte == 1
      cSQL := cRemisiones
   CASE nTipoReporte == 2
      cSQL := cFacturas
   CASE nTipoReporte == 3
      // Consolidado documental: ambos documentos se contabilizan.
      // No deduplicar sin una relacion comprobada factura/remision.
      cSQL := "SELECT * FROM ( " + cRemisiones + ;
              " UNION ALL " + cFacturas + " ) AS documentos "
   ENDCASE

   IF nTipoReporte == 3
      cSQL += "ORDER BY fecha_remision, folio_remision"
   ELSEIF nTipoReporte == 2
      cSQL += "ORDER BY master.fecha_factura, master.folio_factura"
   ELSE
      cSQL += "ORDER BY master.fecha_remision, master.folio_remision"
   ENDIF

   // UNION ALL repite los parametros de cada SELECT en el mismo orden.
   DO CASE
   CASE nTipoReporte == 3
      DO CASE
      CASE ! Empty( cRFCliente ) .AND. ! Empty( cVendedor )
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal, cRFCliente, cVendedor, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal, cRFCliente, cVendedor )
      CASE ! Empty( cRFCliente )
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal, cRFCliente, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal, cRFCliente )
      CASE ! Empty( cVendedor )
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal, cVendedor, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal, cVendedor )
      OTHERWISE
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal )
      ENDCASE
   OTHERWISE
      DO CASE
      CASE ! Empty( cRFCliente ) .AND. ! Empty( cVendedor )
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal, cRFCliente, cVendedor )
      CASE ! Empty( cRFCliente )
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal, cRFCliente )
      CASE ! Empty( cVendedor )
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal, cVendedor )
      OTHERWISE
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
            AppData:cIDCompany, dFechaInicial, dFechaFinal )
      ENDCASE
   ENDCASE

   Wait_On( "Consultando documentos...", "Oregano, Software" )
   oSQLRemisiones := AppData:oMySQLMain:Query( cSQLQuery )
   oSQLRemisiones:nCursorLocation := adUseClient
   oSQLRemisiones:nCursorType     := adOpenDynamic
   oSQLRemisiones:nLockType       := adLockReadOnly
   oSQLRemisiones:Open()
   Wait_Off()

   IF ! oSQLRemisiones:lOpen
      AvisoGrande( "No fue posible consultar los documentos.", "Reporte de ventas" )
      oSQLRemisiones:End()
      RETURN .F.
   ENDIF

   // Remisiones canceladas del periodo (mismos filtros): seccion aparte al
   // final del reporte, sin sumar a las ventas. Se pregunta si se muestran.
   // El PDF siempre necesita el dataset "canceladas" (vacio si se ocultan).
   cCancFiltros := "WHERE master.id_empresa = ? " + ;
                   "AND master.fecha_remision >= ? " + ;
                   "AND master.fecha_remision <= ? " + ;
                   "AND ( COALESCE(master.estatus,'') IN ('X','C','CANCELADA') " + ;
                   "OR COALESCE(master.vigente,'')='X' " + ;
                   "OR COALESCE(master.estatus_cxc,'')='CANCELADA' ) "
   IF ! Empty( cRFCliente )
      cCancFiltros += "AND master.rfc_cliente = ? "
   ENDIF
   IF ! Empty( cVendedor )
      cCancFiltros += "AND master.id_vendedor = ? "
   ENDIF

   IF nTipoReporte != 2
      aCnt := AppData:oMySQLMain:QueryArrayHash( Rem_SQLFiltroVentas( ;
                 "SELECT COUNT(*) AS n, COALESCE(SUM(ABS(master.total)),0) AS imp " + ;
                 "FROM remisiones_historico AS master " + cCancFiltros, ;
                 dFechaInicial, dFechaFinal, cRFCliente, cVendedor ) )
      IF HB_ISARRAY( aCnt ) .AND. Len( aCnt ) > 0
         nCanc    := Rem_Num( HB_HGetDef( aCnt[ 1 ], "n", 0 ) )
         nImpCanc := Rem_Num( HB_HGetDef( aCnt[ 1 ], "imp", 0 ) )
      ENDIF
      IF nCanc > 0
         lVerCanc := PreguntaGrande( ;
            "En el periodo hay " + hb_NToS( Int( nCanc ) ) + " remisiones canceladas por " + ;
            AllTrim( Transform( nImpCanc, "999,999,999.99" ) ) + "." + CRLF + CRLF + ;
            "No suman a las ventas. ¿Mostrarlas en una sección aparte al final del reporte?", ;
            "Reporte de ventas", "Mostrarlas", "Ocultarlas" )
      ENDIF
   ENDIF

   // Motivo: el de la autorizacion de la cancelacion (bitacora_autorizaciones).
   IF Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( ;
           "SELECT COUNT(*) FROM information_schema.TABLES " + ;
           "WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bitacora_autorizaciones'" ) ) ) > 0
      cMotivo := "COALESCE( ( SELECT b.motivo FROM bitacora_autorizaciones b " + ;
                 "WHERE CONVERT( b.id_empresa USING utf8mb4 ) = CONVERT( master.id_empresa USING utf8mb4 ) " + ;
                 "AND b.operacion='CANCELAR_REMISION' AND b.resultado='AUTORIZADA' " + ;
                 "AND CONVERT( b.folio USING utf8mb4 ) = CONVERT( TRIM(master.folio_remision) USING utf8mb4 ) " + ;
                 "ORDER BY b.id DESC LIMIT 1 ), 'SIN MOTIVO REGISTRADO' )"
   ELSE
      cMotivo := "'SIN MOTIVO REGISTRADO'"
   ENDIF

   cCancSQL := "SELECT master.fecha_remision AS fecha_remision, " + ;
               "IF( COALESCE(master.tipo_comprobante,'')='NC', " + ;
               "CONCAT('NC-', master.folio_remision), master.folio_remision ) AS folio_remision, " + ;
               "master.rfc_cliente AS rfc_cliente, " + ;
               "master.nom_cliente AS nom_cliente, " + ;
               "ABS(master.total) AS total, " + ;
               "IF( COALESCE(master.tipo_comprobante,'')='NC', 'NOTA DE CREDITO CANCELADA', " + ;
               cMotivo + " ) AS motivo " + ;
               "FROM remisiones_historico AS master " + cCancFiltros + ;
               IIF( lVerCanc, "", "AND 1=0 " ) + ;
               "ORDER BY master.fecha_remision, master.folio_remision"

   oSQLCanceladas := AppData:oMySQLMain:Query( Rem_SQLFiltroVentas( cCancSQL, ;
                        dFechaInicial, dFechaFinal, cRFCliente, cVendedor ) )
   oSQLCanceladas:nCursorLocation := adUseClient
   oSQLCanceladas:nCursorType     := adOpenDynamic
   oSQLCanceladas:nLockType       := adLockReadOnly
   oSQLCanceladas:Open()

   IF ! oSQLCanceladas:lOpen
      AvisoGrande( "No fue posible consultar las remisiones canceladas.", "Reporte de ventas" )
      oSQLCanceladas:End()
      oSQLRemisiones:End()
      RETURN .F.
   ENDIF

   DO CASE
   CASE nTipoSalida == 1
      ::DoReportPDF( oSQLRemisiones, dFechaInicial, dFechaFinal, ;
                     cRFCReporte, cVendReporte, nTipoReporte, oSQLCanceladas )
   CASE nTipoSalida == 2
      ::DoReportEXCEL( oSQLRemisiones, dFechaInicial, dFechaFinal, ;
                       cRFCReporte, cVendReporte, nTipoReporte, oSQLCanceladas )
   ENDCASE

   oSQLCanceladas:End()
   oSQLCanceladas := NIL
   oSQLRemisiones:End()
   oSQLRemisiones := NIL
   ::oSQLFacturas:GoBottom( .T. )

RETURN NIL

//------------------------------------------------------------------------------
// Parametros de una consulta del reporte de ventas (un solo SELECT): empresa,
// fechas y, si vienen, RFC y vendedor, en ese orden.
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_SQLFiltroVentas( cSQL, dIni, dFin, cRFC, cVend )

   DO CASE
   CASE ! Empty( cRFC ) .AND. ! Empty( cVend )
      RETURN AppData:oMySQLMain:BuildSQLSt( cSQL, AppData:cIDCompany, dIni, dFin, cRFC, cVend )
   CASE ! Empty( cRFC )
      RETURN AppData:oMySQLMain:BuildSQLSt( cSQL, AppData:cIDCompany, dIni, dFin, cRFC )
   CASE ! Empty( cVend )
      RETURN AppData:oMySQLMain:BuildSQLSt( cSQL, AppData:cIDCompany, dIni, dFin, cVend )
   ENDCASE

RETURN AppData:oMySQLMain:BuildSQLSt( cSQL, AppData:cIDCompany, dIni, dFin )

//------------------------------------------------------------------------------
METHOD CancelarRemision( oSender ) CLASS TFormRemisiones

   LOCAL cSQLQuery         := ""
   LOCAL cFolio            := ""
   LOCAL cTipoComprobante  := ""
   LOCAL cEstatusNC        := ""
   LOCAL cIdCliente        := ""
   LOCAL cRFCCliente       := ""
   LOCAL cNombreCliente    := ""
   LOCAL cFolioRemision    := ""
   LOCAL cPasoError        := ""

   LOCAL aMovimientos      := {}
   LOCAL aMovimiento
   LOCAL aDatos            := {}

   LOCAL nIdAbono          := 0
   LOCAL nIdCargo          := 0
   LOCAL nImporteNC        := 0
   LOCAL nSaldoActual      := 0
   LOCAL nImporteCargo     := 0
   LOCAL nSaldoRestaurado  := 0
   LOCAL nProcesados       := 0
   LOCAL nEsperados        := 0

   LOCAL lTransaccion      := .F.
   LOCAL lCorrecto         := .F.

   HB_SYMBOL_UNUSED( oSender )

   // -------------------------------------------------------------------------
   // Debe existir un documento seleccionado.
   // -------------------------------------------------------------------------
   IF ::oSQLFacturas:RecCount() == 0
      RETURN .F.
   ENDIF

   IF ValType( ::oSQLFacturas:folio_remision ) == "C"
      cFolio := AllTrim( ::oSQLFacturas:folio_remision )
   ENDIF

   IF Empty( cFolio )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // Leer directamente el documento real desde remisiones_historico.
   //
   // NO usamos tipo_comprobante ni estatus del dataset del Browse para
   // decidir si es Remisión o NC.
   // -------------------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT " + ;
      "tipo_comprobante," + ;
      "estatus," + ;
      "id_cliente," + ;
      "rfc_cliente," + ;
      "nom_cliente " + ;
      "FROM remisiones_historico " + ;
      "WHERE id_empresa=? " + ;
      "AND folio_remision=?", ;
      AppData:cIDCompany, ;
      cFolio )

   aDatos := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   IF ValType( aDatos ) != "A" .OR. Len( aDatos ) != 1

      AvisoGrande( ;
         "NO FUE POSIBLE LOCALIZAR EL DOCUMENTO " + ;
         cFolio + " EN REMISIONES_HISTORICO.", ;
         "Cancelar Remisión" )

      ::oBrwFacturas:SetFocus( .T. )

      RETURN .F.

   ENDIF
   cTipoComprobante := Upper( RemCxCTexto( ;
      HB_HGetDef( aDatos[ 1 ], "tipo_comprobante", "" ) ) )

   cEstatusNC := Upper( RemCxCTexto( ;
      HB_HGetDef( aDatos[ 1 ], "estatus", "" ) ) )

   cIdCliente := RemCxCTexto( ;
      HB_HGetDef( aDatos[ 1 ], "id_cliente", "" ) )

   cRFCCliente := RemCxCTexto( ;
      HB_HGetDef( aDatos[ 1 ], "rfc_cliente", "" ) )

   cNombreCliente := RemCxCTexto( ;
      HB_HGetDef( aDatos[ 1 ], "nom_cliente", "" ) )
   /*
   cTipoComprobante := AllTrim(::oSQLFacturas:tipo_comprobante)
   cEstatusNC := AllTrim(::oSQLFacturas:estatus)
   cIdCliente := ::oSQLFacturas:id_cliente
   cRFCCliente := ::oSQLFacturas:rfc_cliente
   cNombreCliente := ::oSQLFacturas:nom_cliente
    */
   // =========================================================================
   // NOTA DE CRÉDITO DE REMISIÓN
   // =========================================================================

   IF cTipoComprobante == "NC"

      // ----------------------------------------------------------------------
      // NC ya CANCELADA.
      // ----------------------------------------------------------------------
      IF cEstatusNC == "CANCELADA"

         AvisoGrande( ;
            "LA NOTA DE CRÉDITO " + cFolio + ;
            " YA SE ENCUENTRA CANCELADA.", ;
            "Cancelar Nota de Crédito" )

         ::HabilitarAplicarNC( .F. )
         ::oBrwFacturas:SetFocus( .T. )

         RETURN .F.

      ENDIF

      // ======================================================================
      // NC PENDIENTE
      //
      // No ha afectado CxC. Solamente se cambia a CANCELADA.
      // ======================================================================
      IF cEstatusNC == "PENDIENTE"

         // ======================================================================
         // NC PENDIENTE - Confirmación de cancelación
         // ======================================================================
         IF ! PreguntaGrande( ;
            "CANCELAR NOTA DE CRÉDITO" + CRLF + CRLF + ;
            "Folio: " + cFolio + CRLF + ;
            "Cliente: " + cNombreCliente + CRLF + CRLF + ;
            "Esta Nota de Crédito se encuentra PENDIENTE." + CRLF + CRLF + ;
            "Todavía NO ha sido aplicada y por lo tanto " + ;
            "NO ha afectado las Cuentas por Cobrar." + CRLF + CRLF + ;
            "Al continuar con la cancelación:" + CRLF + CRLF + ;
            "  - La Nota de Crédito quedará con estatus CANCELADA." + CRLF + ;
            "  - No se modificará el saldo de las Remisiones relacionadas." + CRLF + ;
            "  - No se generará ningún movimiento en Cuentas por Cobrar." + CRLF + CRLF + ;
            "¿Está seguro que desea CANCELAR esta Nota de Crédito?", ;
            "Confirmar cancelación de Nota de Crédito" )

            ::oBrwFacturas:SetFocus( .T. )

            RETURN .F.

      ENDIF

         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
            "UPDATE remisiones_historico SET " + ;
            "estatus='CANCELADA', estatus_cxc='CANCELADA' " + ;
            "WHERE id_empresa=? " + ;
            "AND folio_remision=? " + ;
            "AND tipo_comprobante='NC' " + ;
            "AND estatus='PENDIENTE'", ;
            AppData:cIDCompany, ;
            cFolio )

         IF ! AppData:oMySQLMain:Execute( cSQLQuery )

            AvisoGrande( ;
               "NO FUE POSIBLE CANCELAR LA NOTA DE CRÉDITO." + ;
               CRLF + CRLF + ;
               AppData:oMySQLMain:cLastError, ;
               "Cancelar Nota de Crédito" )

            RETURN .F.

         ENDIF

         IF AppData:oMySQLMain:nAffectedRows != 1

            AvisoGrande( ;
               "LA NOTA DE CRÉDITO NO PUDO CAMBIARSE " + ;
               "DE PENDIENTE A CANCELADA.", ;
               "Cancelar Nota de Crédito" )

            RETURN .F.

         ENDIF

         ::oSQLFacturas:RefreshCurrent()
         ::oBrwFacturas:Refresh()

         ::HabilitarAplicarNC( .F. )
         ::oBrwFacturas:SetFocus( .T. )

         InfoGrande( ;
            "NOTA DE CRÉDITO CANCELADA CORRECTAMENTE." + ;
            CRLF + CRLF + ;
            "Folio: " + cFolio, ;
            "Cancelar Nota de Crédito" )

         RETURN .T.

      ENDIF

      // ----------------------------------------------------------------------
      // Una NC solamente puede continuar si está APLICADA.
      // ----------------------------------------------------------------------
      IF cEstatusNC != "APLICADA"

         AvisoGrande( ;
            "EL ESTATUS ACTUAL DE LA NOTA DE CRÉDITO " + ;
            "NO PERMITE SU CANCELACIÓN." + CRLF + CRLF + ;
            "Estatus: " + cEstatusNC, ;
            "Cancelar Nota de Crédito" )

         RETURN .F.

      ENDIF
      IF Empty( cIdCliente )

         AvisoGrande( ;
            "LA NOTA DE CRÉDITO NO TIENE CLIENTE ASOCIADO.", ;
            "Cancelar Nota de Crédito" )

         RETURN .F.

      ENDIF
      // ======================================================================
      // NC APLICADA - Confirmación de cancelación
      // ======================================================================
      IF ! PreguntaGrande( ;
         "CANCELAR NOTA DE CRÉDITO" + CRLF + CRLF + ;
         "Folio: " + cFolio + CRLF + ;
         "Cliente: " + cNombreCliente + CRLF + CRLF + ;
         "Esta Nota de Crédito ya fue APLICADA." + CRLF + CRLF + ;
         "Al continuar con la cancelación:" + CRLF + CRLF + ;
         "  - Se cancelará la aplicación de la Nota de Crédito." + CRLF + ;
         "  - Se restaurará el saldo de las Remisiones relacionadas." + CRLF + ;
         "  - Se revertirá su efecto en Cuentas por Cobrar." + CRLF + ;
         "  - La Nota de Crédito quedará con estatus CANCELADA." + CRLF + CRLF + ;
         "Los movimientos generados se conservarán como historial." + CRLF + CRLF + ;
         "¿Está seguro que desea CANCELAR esta Nota de Crédito?", ;
         "Confirmar cancelación de Nota de Crédito" )
         ::oBrwFacturas:SetFocus( .T. )
         RETURN .F.
      ENDIF

      // ----------------------------------------------------------------------
      // Recuperar los ABONOS realmente generados por esta NC.
      // ----------------------------------------------------------------------
      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT " + ;
         "id_fila," + ;
         "id_fila_relacionada," + ;
         "importe_abono," + ;
         "folio_factura," + ;
         "estatus " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE id_empresa=? " + ;
         "AND id_cliente=? " + ;
         "AND folio_factura=? " + ;
         "AND tipo_movimiento='ABONO' " + ;
         "AND origen='NC_REMISION' " + ;
         "ORDER BY id_fila", ;
         AppData:cIDCompany, ;
         cIdCliente, ;
         cFolio )

      aMovimientos := ;
         AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

      IF ValType( aMovimientos ) != "A" .OR. ;
         Len( aMovimientos ) == 0

         AvisoGrande( ;
            "NO SE ENCONTRARON LOS MOVIMIENTOS DE CxC " + ;
            "GENERADOS POR LA NOTA DE CRÉDITO " + ;
            cFolio + ".", ;
            "Cancelar Nota de Crédito" )

         RETURN .F.

      ENDIF

      nEsperados := Len( aMovimientos )

      // ----------------------------------------------------------------------
      // Validación previa.
      // ----------------------------------------------------------------------
      FOR EACH aMovimiento IN aMovimientos

         nIdAbono := ;
            HB_HGetDef( aMovimiento, "id_fila", 0 )

         nIdCargo := ;
            HB_HGetDef( aMovimiento, ;
                        "id_fila_relacionada", 0 )

         nImporteNC := ;
            HB_HGetDef( aMovimiento, ;
                        "importe_abono", 0 )

         IF nIdAbono <= 0 .OR. ;
            nIdCargo <= 0 .OR. ;
            nImporteNC <= 0

            AvisoGrande( ;
               "SE ENCONTRÓ UN MOVIMIENTO DE CxC INVÁLIDO " + ;
               "ASOCIADO A LA NOTA DE CRÉDITO.", ;
               "Cancelar Nota de Crédito" )

            RETURN .F.

         ENDIF

         IF Upper( AllTrim( ;
            HB_HGetDef( aMovimiento, ;
                        "estatus", "" ) ) ) == "CANCELADO"

            AvisoGrande( ;
               "UNO DE LOS ABONOS DE LA NOTA DE CRÉDITO " + ;
               "YA SE ENCUENTRA CANCELADO.", ;
               "Cancelar Nota de Crédito" )

            RETURN .F.

         ENDIF

      NEXT

      // ======================================================================
      // TRANSACCIÓN
      // ======================================================================
      IF ! AppData:oMySQLMain:Execute( "START TRANSACTION" )

         AvisoGrande( ;
            "NO FUE POSIBLE INICIAR LA TRANSACCIÓN." + ;
            CRLF + ;
            AppData:oMySQLMain:cLastError, ;
            "Cancelar Nota de Crédito" )

         RETURN .F.

      ENDIF

      lTransaccion := .T.

      BEGIN SEQUENCE

         // -------------------------------------------------------------------
         // Bloquear nuevamente la NC.
         // -------------------------------------------------------------------
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT estatus " + ;
            "FROM remisiones_historico " + ;
            "WHERE id_empresa=? " + ;
            "AND folio_remision=? " + ;
            "AND tipo_comprobante='NC' " + ;
            "FOR UPDATE", ;
            AppData:cIDCompany, ;
            cFolio )

         aDatos := ;
            AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

         IF ValType( aDatos ) != "A" .OR. ;
            Len( aDatos ) != 1

            cPasoError := ;
               "No fue posible bloquear el encabezado " + ;
               "de la Nota de Crédito."

            BREAK

         ENDIF

         IF Upper( AllTrim( ;
            HB_HGetDef( aDatos[ 1 ], ;
                        "estatus", "" ) ) ) != "APLICADA"

            cPasoError := ;
               "La Nota de Crédito ya no se encuentra " + ;
               "en estado APLICADA."

            BREAK

         ENDIF

         // ===================================================================
         // Revertir cada ABONO de la NC.
         // ===================================================================
         FOR EACH aMovimiento IN aMovimientos

            nIdAbono := ;
               HB_HGetDef( aMovimiento, ;
                           "id_fila", 0 )

            nIdCargo := ;
               HB_HGetDef( aMovimiento, ;
                           "id_fila_relacionada", 0 )

            // ----------------------------------------------------------------
            // Bloquear ABONO.
            // ----------------------------------------------------------------
            cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT " + ;
               "id_fila," + ;
               "importe_abono," + ;
               "estatus " + ;
               "FROM mov_clientes_detalle " + ;
               "WHERE id_fila=? " + ;
               "AND id_empresa=? " + ;
               "AND id_cliente=? " + ;
               "AND tipo_movimiento='ABONO' " + ;
               "AND origen='NC_REMISION' " + ;
               "FOR UPDATE", ;
               nIdAbono, ;
               AppData:cIDCompany, ;
               cIdCliente )

            aDatos := ;
               AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

            IF ValType( aDatos ) != "A" .OR. ;
               Len( aDatos ) != 1

               cPasoError := ;
                  "No fue posible bloquear el ABONO " + ;
                  AllTrim( Str( nIdAbono ) ) + "."

               BREAK

            ENDIF

            IF Upper( AllTrim( ;
               HB_HGetDef( aDatos[ 1 ], ;
                           "estatus", "" ) ) ) == "CANCELADO"

               cPasoError := ;
                  "El ABONO " + ;
                  AllTrim( Str( nIdAbono ) ) + ;
                  " ya se encuentra cancelado."

               BREAK

            ENDIF

            nImporteNC := ;
               HB_HGetDef( aDatos[ 1 ], ;
                           "importe_abono", 0 )

            IF nImporteNC <= 0

               cPasoError := ;
                  "El ABONO " + ;
                  AllTrim( Str( nIdAbono ) ) + ;
                  " tiene un importe inválido."

               BREAK

         ENDIF
                     // ----------------------------------------------------------------
            // Bloquear CARGO original de la Remisión.
            // ----------------------------------------------------------------
            cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT " + ;
               "id_fila," + ;
               "folio_factura," + ;
               "importe_cargo," + ;
               "saldo_documento " + ;
               "FROM mov_clientes_detalle " + ;
               "WHERE id_fila=? " + ;
               "AND id_empresa=? " + ;
               "AND id_cliente=? " + ;
               "AND tipo_movimiento='CARGO' " + ;
               "AND origen='REMISION' " + ;
               "FOR UPDATE", ;
               nIdCargo, ;
               AppData:cIDCompany, ;
               cIdCliente )

            aDatos := ;
               AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

            IF ValType( aDatos ) != "A" .OR. ;
               Len( aDatos ) != 1

               cPasoError := ;
                  "No fue posible localizar el CARGO " + ;
                  "original relacionado con el ABONO " + ;
                  AllTrim( Str( nIdAbono ) ) + "."

               BREAK

            ENDIF

            cFolioRemision := ;
               AllTrim( ;
                  HB_HGetDef( aDatos[ 1 ], ;
                              "folio_factura", "" ) )

            nSaldoActual := ;
               HB_HGetDef( aDatos[ 1 ], ;
                           "saldo_documento", 0 )

            nImporteCargo := ;
               HB_HGetDef( aDatos[ 1 ], ;
                           "importe_cargo", 0 )

            // ----------------------------------------------------------------
            // Restaurar exactamente lo aplicado por esta NC.
            // ----------------------------------------------------------------
            nSaldoRestaurado := ;
               nSaldoActual + nImporteNC

            // Tolerancia de un centavo por posibles redondeos.
            IF nSaldoRestaurado > ( nImporteCargo + 0.01 )

               cPasoError := ;
                  "El saldo restaurado de la Remisión " + ;
                  cFolioRemision + ;
                  " superaría el importe original " + ;
                  "del CARGO."

               BREAK

            ENDIF

            IF nSaldoRestaurado > nImporteCargo
               nSaldoRestaurado := nImporteCargo
            ENDIF

            // ----------------------------------------------------------------
            // Restaurar saldo del CARGO original.
            // ----------------------------------------------------------------
            cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET " + ;
               "saldo_documento=?, " + ;
               "estatus='PENDIENTE' " + ;
               "WHERE id_fila=? " + ;
               "AND id_empresa=? " + ;
               "AND id_cliente=? " + ;
               "AND tipo_movimiento='CARGO' " + ;
               "AND origen='REMISION'", ;
               nSaldoRestaurado, ;
               nIdCargo, ;
               AppData:cIDCompany, ;
               cIdCliente )

            IF ! AppData:oMySQLMain:Execute( cSQLQuery )

               cPasoError := ;
                  "No fue posible restaurar el saldo " + ;
                  "de la Remisión " + ;
                  cFolioRemision + "." + CRLF + ;
                  AppData:oMySQLMain:cLastError

               BREAK

            ENDIF

            IF AppData:oMySQLMain:nAffectedRows != 1

               cPasoError := ;
                  "La restauración de la Remisión " + ;
                  cFolioRemision + ;
                  " modificó " + ;
                  AllTrim( Str( ;
                     AppData:oMySQLMain:nAffectedRows ) ) + ;
                  " registros."

               BREAK

            ENDIF

            // ----------------------------------------------------------------
            // El ABONO se conserva como historial.
            // Solamente cambia a CANCELADO.
            // ----------------------------------------------------------------
            cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET " + ;
               "estatus='CANCELADO' " + ;
               "WHERE id_fila=? " + ;
               "AND id_empresa=? " + ;
               "AND id_cliente=? " + ;
               "AND tipo_movimiento='ABONO' " + ;
               "AND origen='NC_REMISION' " + ;
               "AND estatus<>'CANCELADO'", ;
               nIdAbono, ;
               AppData:cIDCompany, ;
               cIdCliente )

            IF ! AppData:oMySQLMain:Execute( cSQLQuery )

               cPasoError := ;
                  "No fue posible cancelar el ABONO " + ;
                  AllTrim( Str( nIdAbono ) ) + "." + ;
                  CRLF + ;
                  AppData:oMySQLMain:cLastError

               BREAK

            ENDIF

            IF AppData:oMySQLMain:nAffectedRows != 1

               cPasoError := ;
                  "La cancelación del ABONO " + ;
                  AllTrim( Str( nIdAbono ) ) + ;
                  " modificó " + ;
                  AllTrim( Str( ;
                     AppData:oMySQLMain:nAffectedRows ) ) + ;
                  " registros."

               BREAK

            ENDIF

            nProcesados++

         NEXT

         // -------------------------------------------------------------------
         // Cualquier error dentro del FOR provoca ROLLBACK.
         // -------------------------------------------------------------------
         IF ! Empty( cPasoError )
            BREAK
         ENDIF

         IF nProcesados != nEsperados

            cPasoError := ;
               "No se procesaron todos los movimientos " + ;
               "de la Nota de Crédito."

            BREAK

         ENDIF

         // -------------------------------------------------------------------
         // Recalcular maestro CxC.
         // -------------------------------------------------------------------
         IF ! ::ActualizarMaestroCxC( cIdCliente )

            cPasoError := ;
               "No fue posible actualizar el maestro " + ;
               "de Cuentas por Cobrar."

            BREAK

         ENDIF

         // -------------------------------------------------------------------
         // Finalmente NC -> CANCELADA.
         // -------------------------------------------------------------------
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
            "UPDATE remisiones_historico SET " + ;
            "estatus='CANCELADA', estatus_cxc='CANCELADA' " + ;
            "WHERE id_empresa=? " + ;
            "AND folio_remision=? " + ;
            "AND tipo_comprobante='NC' " + ;
            "AND estatus='APLICADA'", ;
            AppData:cIDCompany, ;
            cFolio )

         IF ! AppData:oMySQLMain:Execute( cSQLQuery )

            cPasoError := ;
               "No fue posible cambiar la Nota de Crédito " + ;
               "a CANCELADA." + CRLF + ;
               AppData:oMySQLMain:cLastError

            BREAK

         ENDIF

         IF AppData:oMySQLMain:nAffectedRows != 1

            cPasoError := ;
               "La Nota de Crédito no pudo cambiarse " + ;
               "de APLICADA a CANCELADA."

            BREAK

         ENDIF

         // -------------------------------------------------------------------
         // Todo correcto.
         // -------------------------------------------------------------------
         IF ! AppData:oMySQLMain:Execute( "COMMIT" )

            cPasoError := ;
               "No fue posible confirmar la transacción." + ;
               CRLF + ;
               AppData:oMySQLMain:cLastError

            BREAK

         ENDIF

         lTransaccion := .F.
         lCorrecto    := .T.

      END SEQUENCE

      // ======================================================================
      // ROLLBACK
      // ======================================================================
      IF ! lCorrecto

         IF lTransaccion
            AppData:oMySQLMain:Execute( "ROLLBACK" )
         ENDIF

         AvisoGrande( ;
            "NO FUE POSIBLE CANCELAR LA NOTA DE CRÉDITO " + ;
            cFolio + "." + CRLF + CRLF + ;
            cPasoError + CRLF + CRLF + ;
            "NO SE REALIZÓ NINGÚN CAMBIO.", ;
            "Cancelar Nota de Crédito" )

         RETURN .F.

      ENDIF

      // ----------------------------------------------------------------------
      // Refrescar documento.
      // ----------------------------------------------------------------------
      ::oSQLFacturas:RefreshCurrent()
      ::oBrwFacturas:Refresh()

      ::HabilitarAplicarNC( .F. )

      ::oBrwFacturas:SetFocus( .T. )

      InfoGrande( ;
         "NOTA DE CRÉDITO CANCELADA CORRECTAMENTE." + ;
         CRLF + CRLF + ;
         "Folio: " + cFolio + CRLF + ;
         "Movimientos revertidos: " + ;
         AllTrim( Str( nProcesados ) ), ;
         "Cancelar Nota de Crédito" )

      RETURN .T.
    ELSE
       // La cancelacion de Remision se controla por estatus_cxc.
       RETURN ::CancelarRemisionCxC( cFolio )

   ENDIF


   ::oSQLFacturas:RefreshCurrent()
   ::oBrwFacturas:Refresh()
   ::oBrwFacturas:SetFocus( .T. )

RETURN NIL

METHOD CancelarRemisionCxC( cFolio ) CLASS TFormRemisiones

   LOCAL hInfo      := { => }
   LOCAL hDatos
   LOCAL cError     := ""
   LOCAL cMotivo    := ""
   LOCAL cSustituta := ""
   LOCAL cAutorizo  := ""
   LOCAL cSQL       := ""
   LOCAL dFecha
   LOCAL lCorrecto  := .F.
   LOCAL lTrans     := .F.
   LOCAL oErr

   IF Empty( cFolio )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 1. Revision previa, sin bloqueo: si no se puede cancelar se avisa antes
   //    de pedir motivo y contrasena.
   // -------------------------------------------------------------------------
   IF ! Rem_RevisarCancelacion( cFolio, .F., @hInfo, @cError )
      AvisoGrande( cError, "Cancelar remisión" )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 2. Motivo (obligatorio) y remision que la sustituye (opcional).
   // -------------------------------------------------------------------------
   IF ! Rem_PedirMotivoCancelacion( cFolio, hInfo, @cMotivo, @cSustituta )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 3. Autorizacion (hoy contrasena de CxC; despues PIN). Queda en
   //    bitacora_autorizaciones: remision, cliente, importe, motivo con la
   //    sustituta, quien autorizo, fecha, equipo y usuario de Windows.
   // -------------------------------------------------------------------------
   hDatos := { "tipo_documento"  => "REMISION", ;
               "folio"           => cFolio, ;
               "fecha_documento" => hInfo[ "fecha" ], ;
               "id_cliente"      => hInfo[ "id_cliente" ], ;
               "rfc_cliente"     => hInfo[ "rfc_cliente" ], ;
               "importe"         => hInfo[ "total" ], ;
               "motivo"          => cMotivo + ;
                                    IIF( Empty( cSustituta ), "", " | SUSTITUYE: " + cSustituta ) }

   IF ! AutorizarOperacion( "CANCELAR_REMISION", @cAutorizo, hDatos )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 4. Transaccion: se revisa todo otra vez, con bloqueo, y se aplica.
   // -------------------------------------------------------------------------
   TRY

      IF ! AppData:oMySQLMain:Execute( "START TRANSACTION" )
         cError := "No fue posible iniciar la transacción: " + AppData:oMySQLMain:cLastError
      ELSE
         lTrans := .T.

         BEGIN SEQUENCE

            IF ! Rem_RevisarCancelacion( cFolio, .T., @hInfo, @cError )
               BREAK
            ENDIF

            // Cargo en CxC (origen REMISION): misma logica de siempre.
            IF hInfo[ "cargos" ] == 1
               cSQL := AppData:oMySQLMain:BuildSQLSt( ;
                  "UPDATE mov_clientes_detalle SET " + ;
                  "estatus='CANCELADO', saldo_documento=0 " + ;
                  "WHERE id_fila=? AND id_empresa=? " + ;
                  "AND tipo_movimiento='CARGO' AND origen='REMISION' " + ;
                  "AND estatus<>'CANCELADO'", ;
                  hInfo[ "id_cargo" ], AppData:cIDCompany )
               IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 1
                  cError := "No fue posible cancelar el cargo en CxC: " + AppData:oMySQLMain:cLastError
                  BREAK
               ENDIF
            ENDIF

            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE remisiones_historico SET " + ;
               "estatus='X', vigente='X', estatus_cxc='CANCELADA' " + ;
               "WHERE id_empresa=? AND folio_remision=? " + ;
               "AND (tipo_comprobante IS NULL OR tipo_comprobante<>'NC') " + ;
               "AND estatus_cxc=?", ;
               AppData:cIDCompany, cFolio, hInfo[ "estatus_cxc" ] )
            IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 1
               cError := "No fue posible cancelar la remisión: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF

            IF hInfo[ "cargos" ] == 1
               IF ! ::ActualizarMaestroCxC( hInfo[ "id_cliente" ] )
                  cError := "No fue posible actualizar el saldo del cliente en CxC."
                  BREAK
               ENDIF
            ENDIF

            IF ! AppData:oMySQLMain:Execute( "COMMIT" )
               cError := "No fue posible confirmar la transacción: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF
            lTrans    := .F.
            lCorrecto := .T.

         END SEQUENCE
      ENDIF

   CATCH oErr
      cError := "Error al cancelar la remisión: " + ;
                IIF( ValType( oErr ) == "O", oErr:Description + " " + hb_ValToStr( oErr:Operation ), hb_ValToStr( oErr ) )
   END TRY

   IF ! lCorrecto
      IF lTrans
         AppData:oMySQLMain:Execute( "ROLLBACK" )
      ENDIF
      AvisoGrande( cError + CRLF + CRLF + "No se hizo ningún cambio.", "Cancelar remisión" )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // Recargar lista y tarjetas; la remision queda en gris (CANCELADA).
   dFecha := hInfo[ "fecha" ]
   ::CargarRemisiones()
   ::BuscarEnLista( cFolio, dFecha )
   ::oBrwFacturas:SetFocus( .T. )

   InfoGrande( "La remisión " + cFolio + " quedó CANCELADA." + CRLF + CRLF + ;
            IIF( hInfo[ "cargos" ] == 1, ;
                 "Se canceló su cargo en Cuentas por Cobrar.", ;
                 "No tenía cargo en Cuentas por Cobrar." ) + ;
            IIF( Empty( cSustituta ), "", CRLF + "Sustituida por: " + cSustituta ), ;
            "Cancelar remisión" )

RETURN .T.

//------------------------------------------------------------------------------
// Revisa si una remision (no NC) se puede cancelar. Con lBloquear lee con
// FOR UPDATE (dentro de la transaccion). Llena hInfo con los datos de la
// remision y de su cargo en CxC. Regresa .F. con el motivo en cError.
//
// No se puede cancelar si:
//   - ya esta cancelada, o esta facturada (folio_factura_rel);
//   - tiene NC de remision pendientes o aplicadas;
//   - su cargo en CxC tiene abonos activos o el saldo ya no es el importe
//     (primero se cancelan esas aplicaciones);
//   - figura APLICADA sin cargo, o tiene varios cargos.
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_RevisarCancelacion( cFolio, lBloquear, hInfo, cError )

   LOCAL cLock := IIF( lBloquear, " FOR UPDATE", "" )
   LOCAL aDatos, hRem, aCargos, nAbonos, nNC
   LOCAL cTipo, cEstatus, cEstado, cVigente, cFactura

   hInfo  := { "id_cliente" => "", "rfc_cliente" => "", "nombre" => "", "total" => 0, ;
               "fecha" => CToD( "" ), "estatus_cxc" => "", "cargos" => 0, ;
               "id_cargo" => 0, "saldo" => 0 }
   cError := ""

   aDatos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT tipo_comprobante, estatus, estatus_cxc, vigente, id_cliente, rfc_cliente, " + ;
      "nom_cliente, total, fecha_remision, folio_factura_rel " + ;
      "FROM remisiones_historico " + ;
      "WHERE id_empresa=? AND folio_remision=?" + cLock, ;
      AppData:cIDCompany, cFolio ) )

   IF ! HB_ISARRAY( aDatos ) .OR. Len( aDatos ) != 1
      cError := "No se encontró la remisión " + cFolio + "."
      RETURN .F.
   ENDIF

   hRem     := aDatos[ 1 ]
   cTipo    := Upper( RemCxCTexto( HB_HGetDef( hRem, "tipo_comprobante", "" ) ) )
   cEstatus := Upper( RemCxCTexto( HB_HGetDef( hRem, "estatus", "" ) ) )
   cEstado  := Upper( RemCxCTexto( HB_HGetDef( hRem, "estatus_cxc", "" ) ) )
   cVigente := Upper( RemCxCTexto( HB_HGetDef( hRem, "vigente", "" ) ) )
   cFactura := RemCxCTexto( HB_HGetDef( hRem, "folio_factura_rel", "" ) )

   hInfo[ "id_cliente" ]  := RemCxCTexto( HB_HGetDef( hRem, "id_cliente", "" ) )
   hInfo[ "rfc_cliente" ] := RemCxCTexto( HB_HGetDef( hRem, "rfc_cliente", "" ) )
   hInfo[ "nombre" ]      := RemCxCTexto( HB_HGetDef( hRem, "nom_cliente", "" ) )
   hInfo[ "total" ]       := Rem_Num( HB_HGetDef( hRem, "total", 0 ) )
   hInfo[ "fecha" ]       := HB_HGetDef( hRem, "fecha_remision", CToD( "" ) )
   hInfo[ "estatus_cxc" ] := cEstado

   IF cTipo == "NC"
      cError := "Las notas de crédito usan su propia cancelación."
      RETURN .F.
   ENDIF

   IF cEstado == "CANCELADA" .OR. cVigente == "X" .OR. cEstatus == "X" .OR. cEstatus == "C"
      cError := "La remisión " + cFolio + " ya está cancelada."
      RETURN .F.
   ENDIF

   IF ! Empty( cFactura )
      cError := "La remisión " + cFolio + " ya está facturada (factura " + cFactura + ")." + CRLF + ;
                "No se puede cancelar."
      RETURN .F.
   ENDIF

   IF cEstado != "PENDIENTE" .AND. cEstado != "APLICADA" .AND. cEstado != "NO_APLICA"
      cError := "Estatus de CxC no permitido para cancelar: " + IIF( Empty( cEstado ), "(vacío)", cEstado )
      RETURN .F.
   ENDIF

   // Notas de credito de remision ligadas (pendientes o aplicadas).
   nNC := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COUNT(*) FROM remisiones_historico " + ;
      "WHERE id_empresa=? AND id_cliente=? AND tipo_comprobante='NC' " + ;
      "AND estatus IN ('PENDIENTE','APLICADA') AND folio_relacionado=?", ;
      AppData:cIDCompany, hInfo[ "id_cliente" ], cFolio ) )
   IF ! HB_ISNUMERIC( nNC )
      cError := "No fue posible revisar las notas de crédito de la remisión."
      RETURN .F.
   ENDIF
   IF nNC > 0
      cError := "La remisión " + cFolio + " tiene " + hb_NToS( nNC ) + ;
                " nota(s) de crédito pendiente(s) o aplicada(s)." + CRLF + ;
                "Cancele primero esas notas de crédito."
      RETURN .F.
   ENDIF

   // Cargos en CxC, incluso cancelados (para no tratar como pendiente un
   // documento que ya tuvo cartera).
   aCargos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila, importe_cargo, saldo_documento, estatus " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? AND folio_factura=? " + ;
      "AND origen='REMISION' AND tipo_movimiento='CARGO'" + cLock, ;
      AppData:cIDCompany, cFolio ) )
   IF ! HB_ISARRAY( aCargos )
      cError := "No fue posible consultar el cargo de la remisión en CxC."
      RETURN .F.
   ENDIF

   IF Len( aCargos ) > 1
      cError := "La remisión " + cFolio + " tiene varios cargos en CxC. Revísela con soporte."
      RETURN .F.
   ENDIF

   IF Len( aCargos ) == 1

      IF Upper( RemCxCTexto( HB_HGetDef( aCargos[ 1 ], "estatus", "" ) ) ) == "CANCELADO"
         cError := "El cargo de la remisión " + cFolio + " en CxC ya está cancelado. Revísela con soporte."
         RETURN .F.
      ENDIF

      hInfo[ "cargos" ]   := 1
      hInfo[ "id_cargo" ] := HB_HGetDef( aCargos[ 1 ], "id_fila", 0 )
      hInfo[ "saldo" ]    := Rem_Num( HB_HGetDef( aCargos[ 1 ], "saldo_documento", 0 ) )

      IF hInfo[ "id_cargo" ] <= 0 .OR. Empty( hInfo[ "id_cliente" ] )
         cError := "El cargo en CxC no tiene identificador o cliente válido."
         RETURN .F.
      ENDIF

      nAbonos := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT COUNT(*) FROM mov_clientes_detalle " + ;
         "WHERE id_empresa=? AND tipo_movimiento='ABONO' " + ;
         "AND COALESCE(estatus,'')<>'CANCELADO' " + ;
         "AND (id_fila_relacionada=? OR (folio_factura=? AND id_cliente=?))", ;
         AppData:cIDCompany, hInfo[ "id_cargo" ], cFolio, hInfo[ "id_cliente" ] ) )
      IF ! HB_ISNUMERIC( nAbonos )
         cError := "No fue posible consultar los abonos de la remisión."
         RETURN .F.
      ENDIF

      IF nAbonos > 0 .OR. ;
         Abs( hInfo[ "saldo" ] - Rem_Num( HB_HGetDef( aCargos[ 1 ], "importe_cargo", 0 ) ) ) > 0.01
         cError := "La remisión " + cFolio + " tiene abonos aplicados en Cuentas por Cobrar." + CRLF + CRLF + ;
                   "Primero cancele los pagos que la abonan (Cuentas por Cobrar > pago > Cancelar pago) " + ;
                   "y después cancele la remisión."
         RETURN .F.
      ENDIF

   ELSEIF cEstado == "APLICADA"
      cError := "La remisión " + cFolio + " figura APLICADA pero no tiene cargo en CxC. Revísela con soporte."
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Ventana para cancelar una remision: datos de la remision, motivo
// (obligatorio) y folio de la remision que la sustituye (opcional; si se
// captura debe existir, no estar cancelada y no ser la misma).
// Regresa .F. si el usuario regresa sin cancelar.
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_PedirMotivoCancelacion( cFolio, hInfo, cMotivo, cSustituta )

   LOCAL oForm, oPanel, oEdMotivo, oEdSust, oBtnOk, oBtnCan
   LOCAL oFont, oFontB, oFontTit
   LOCAL nY, lOk, aSust, hSust, cEstSust, cCliSust
   LOCAL nAncho := 640, nMargen := 24

   cMotivo    := ""
   cSustituta := ""

   oFont    := TFont():Create( "Segoe UI", 11, 0, 400 )
   oFontB   := TFont():Create( "Segoe UI", 11, 0, 700 )
   oFontTit := TFont():Create( "Segoe UI", 14, 0, 700 )

   DO WHILE .T.

      WITH OBJECT oForm := TForm():New( Application:oMainForm )
         :SetClientSize( nAncho, 400 )
         :cText     := "Cancelar remisión " + cFolio
         :lCentered := .T.
         :Create()
      END

      nY := 18
      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 30 )
         :cText := "Cancelar remisión " + cFolio
         :lParentFont := .F.
         :oFont := oFontTit
         :nClrText := RGB( 150, 20, 20 )
         :Create()
      END
      nY += 38

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Cliente: " + hInfo[ "nombre" ]
         :lParentFont := .F.
         :oFont := oFont
         :Create()
      END
      nY += 26

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Fecha: " + IIF( HB_ISDATE( hInfo[ "fecha" ] ), DToC( hInfo[ "fecha" ] ), "" ) + ;
                   "     Importe: " + AllTrim( Transform( hInfo[ "total" ], "999,999,999.99" ) )
         :lParentFont := .F.
         :oFont := oFont
         :Create()
      END
      nY += 26

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := IIF( hInfo[ "cargos" ] == 1, ;
                        "Se cancelará también su cargo en Cuentas por Cobrar.", ;
                        "No tiene cargo en Cuentas por Cobrar." )
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 38

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Motivo de la cancelación (obligatorio):"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT oEdMotivo := TEdit():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :Value := cMotivo
         :Create()
      END
      nY += 44

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Folio de la remisión que la sustituye (opcional):"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT oEdSust := TEdit():New( oForm )
         :SetBounds( nMargen, nY, 220, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :Value := cSustituta
         :Create()
      END

      WITH OBJECT oPanel := TPanel():New( oForm )
         :SetBounds( 0, 400 - 64, nAncho, 64 )
         :nAlign := alBOTTOM
         :Create()
      END

      WITH OBJECT oBtnOk := TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 200, 12, 200, 40 )
         :cText := "Cancelar remisión"
         :lParentFont := .F.
         :oFont := oFontB
         :nModalResult := mrOK
         :Create()
      END

      WITH OBJECT oBtnCan := TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 200 - 16 - 140, 12, 140, 40 )
         :cText := "Regresar"
         :lParentFont := .F.
         :oFont := oFont
         :nModalResult := mrCANCEL
         :lCancel := .T.
         :lDefault := .T.
         :Create()
      END

      oEdMotivo:SetFocus()
      oForm:ShowModal()
      lOk        := ( oForm:nModalResult == mrOK )
      cMotivo    := Left( AllTrim( hb_ValToStr( oEdMotivo:Value ) ), 400 )
      cSustituta := Upper( AllTrim( hb_ValToStr( oEdSust:Value ) ) )
      oForm:End()

      IF ! lOk
         RETURN .F.
      ENDIF

      IF Empty( cMotivo )
         AvisoGrande( "Capture el motivo de la cancelación.", "Cancelar remisión" )
         LOOP
      ENDIF

      IF Empty( cSustituta )
         EXIT
      ENDIF

      IF cSustituta == Upper( AllTrim( cFolio ) )
         AvisoGrande( "La remisión que la sustituye no puede ser la misma.", "Cancelar remisión" )
         LOOP
      ENDIF

      aSust := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT folio_remision, tipo_comprobante, estatus, estatus_cxc, vigente, id_cliente, nom_cliente " + ;
         "FROM remisiones_historico WHERE id_empresa=? AND folio_remision=?", ;
         AppData:cIDCompany, cSustituta ) )

      IF ! HB_ISARRAY( aSust ) .OR. Len( aSust ) == 0
         AvisoGrande( "No existe la remisión " + cSustituta + "." + CRLF + ;
                  "Escriba el folio completo (por ejemplo B00030710) o déjelo vacío.", ;
                  "Cancelar remisión" )
         LOOP
      ENDIF

      hSust    := aSust[ 1 ]
      cEstSust := Upper( RemCxCTexto( HB_HGetDef( hSust, "estatus", "" ) ) )
      cCliSust := RemCxCTexto( HB_HGetDef( hSust, "id_cliente", "" ) )

      IF Upper( RemCxCTexto( HB_HGetDef( hSust, "tipo_comprobante", "" ) ) ) == "NC"
         AvisoGrande( "El folio " + cSustituta + " es una nota de crédito, no una remisión.", "Cancelar remisión" )
         LOOP
      ENDIF

      IF cEstSust == "X" .OR. cEstSust == "C" .OR. ;
         Upper( RemCxCTexto( HB_HGetDef( hSust, "vigente", "" ) ) ) == "X" .OR. ;
         Upper( RemCxCTexto( HB_HGetDef( hSust, "estatus_cxc", "" ) ) ) == "CANCELADA"
         AvisoGrande( "La remisión " + cSustituta + " está cancelada; no puede sustituir a otra.", "Cancelar remisión" )
         LOOP
      ENDIF

      IF ! ( cCliSust == hInfo[ "id_cliente" ] )
         IF ! PreguntaGrande( "La remisión " + cSustituta + " es de otro cliente:" + CRLF + ;
                        RemCxCTexto( HB_HGetDef( hSust, "nom_cliente", "" ) ) + CRLF + CRLF + ;
                        "¿Usarla de todos modos como sustituta?", "Cancelar remisión" )
            LOOP
         ENDIF
      ENDIF

      EXIT

   ENDDO

RETURN .T.

//------------------------------------------------------------------------------
// DEVOLUCION / AJUSTE DE REMISION (no fiscal; una remision no es CFDI).
//
// Baja el saldo del cargo de la remision en CxC con un ABONO origen
// DEVOLUCION_REMISION:
//   - folio_factura = folio de la REMISION (asi CancelarPagoCxC lo cuenta al
//     recalcular el saldo) e id_fila_relacionada = id del cargo;
//   - sin pago (id_pago NULL) y num_parcialidad 0: nunca entra a un REP;
//   - clave DEVREM|id del cargo|folio de la devolucion en el punto de venta
//     (no se puede registrar dos veces el mismo folio en la misma remision).
//   - descuento por pronto pago: mismo abono, sin folio del punto de venta;
//     concepto DESCUENTO PRONTO PAGO y clave DEVREM|id del cargo|DPP fecha
//     (uno por fecha en la misma remision).
// No se permite si la remision esta cancelada o facturada (ahi va NC fiscal
// sobre la factura), ni si no tiene cargo con saldo en CxC.
// Autoriza con AutorizarOperacion( "DEVOLUCION_REMISION" ); la bitacora queda
// en bitacora_autorizaciones.
//------------------------------------------------------------------------------
METHOD DevolucionRemision() CLASS TFormRemisiones

   LOCAL hInfo     := { => }
   LOCAL hDatos
   LOCAL cFolio    := ""
   LOCAL cError    := ""
   LOCAL cFolioPV  := ""
   LOCAL cMotivo   := ""
   LOCAL cAutorizo := ""
   LOCAL cClave, cConcepto, cObs, cEstatus, cSQL, cNombre
   LOCAL lDescuento := .F.
   LOCAL nImporte  := 0
   LOCAL nNuevo    := 0
   LOCAL dFecha    := Date()
   LOCAL dFechaRem
   LOCAL lCorrecto := .F.
   LOCAL lTrans    := .F.
   LOCAL oErr

   IF ! ::oSQLFacturas:lOpen .OR. ::oSQLFacturas:RecCount() == 0 .OR. ::oSQLFacturas:Eof()
      AvisoGrande( "Seleccione una remisión de la lista.", "Devolución / ajuste" )
      RETURN .F.
   ENDIF

   cFolio := RemCxCTexto( ::oSQLFacturas:folio_remision )
   IF Empty( cFolio )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 1. Revision previa, sin bloqueo.
   // -------------------------------------------------------------------------
   IF ! Rem_RevisarDevolucion( cFolio, .F., @hInfo, @cError )
      AvisoGrande( cError, "Devolución / ajuste" )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 2. Tipo, fecha, importe, folio del punto de venta y motivo.
   // -------------------------------------------------------------------------
   IF ! Rem_PedirDevolucion( cFolio, hInfo, @dFecha, @nImporte, @cFolioPV, @cMotivo, @lDescuento )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   IF lDescuento
      cClave    := "DEVREM|" + hb_NToS( hInfo[ "id_cargo" ] ) + "|DPP " + DToS( dFecha )
      cConcepto := "DESCUENTO PRONTO PAGO"
   ELSE
      cClave    := "DEVREM|" + hb_NToS( hInfo[ "id_cargo" ] ) + "|" + Left( cFolioPV, 20 )
      cConcepto := "DEVOLUCION PV " + cFolioPV
   ENDIF
   cConcepto := Left( cConcepto + " A REMISION " + cFolio, 100 )
   cNombre   := Rem_NombreAjuste( cConcepto )
   cObs      := Left( Rem_TextoSQL( cMotivo ), 250 )

   // -------------------------------------------------------------------------
   // 3. Autorizacion (contrasena de CxC; despues PIN) y bitacora.
   // -------------------------------------------------------------------------
   hDatos := { "tipo_documento"  => "REMISION", ;
               "folio"           => cFolio, ;
               "fecha_documento" => hInfo[ "fecha" ], ;
               "id_cliente"      => hInfo[ "id_cliente" ], ;
               "rfc_cliente"     => hInfo[ "rfc_cliente" ], ;
               "importe"         => nImporte, ;
               "motivo"          => IIF( lDescuento, "DESCUENTO PRONTO PAGO", "DEVOLUCION PV " + cFolioPV ) + " DEL " + DToC( dFecha ) + ": " + cMotivo }

   IF ! AutorizarOperacion( "DEVOLUCION_REMISION", @cAutorizo, hDatos )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 4. Transaccion: se revisa otra vez con bloqueo y se aplica.
   // -------------------------------------------------------------------------
   TRY

      IF ! AppData:oMySQLMain:Execute( "START TRANSACTION" )
         cError := "No fue posible iniciar la transacción: " + AppData:oMySQLMain:cLastError
      ELSE
         lTrans := .T.

         BEGIN SEQUENCE

            IF ! Rem_RevisarDevolucion( cFolio, .T., @hInfo, @cError )
               BREAK
            ENDIF

            IF nImporte > hInfo[ "saldo" ] + 0.005
               cError := "El importe (" + AllTrim( Transform( nImporte, "999,999,999.99" ) ) + ;
                         ") es mayor que el saldo actual de la remisión (" + ;
                         AllTrim( Transform( hInfo[ "saldo" ], "999,999,999.99" ) ) + ")."
               BREAK
            ENDIF

            IF Rem_Num( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT COUNT(*) FROM mov_clientes_detalle WHERE clave_movimiento=?", cClave ) ) ) > 0
               IF lDescuento
                  cError := "La remisión " + cFolio + " ya tiene un descuento por pronto pago del " + ;
                            DToC( dFecha ) + "."
               ELSE
                  cError := "Ya existe una devolución con el folio " + cFolioPV + ;
                            " en la remisión " + cFolio + "."
               ENDIF
               BREAK
            ENDIF

            nNuevo := Round( hInfo[ "saldo" ] - nImporte, 2 )
            IF nNuevo < 0.01
               nNuevo := 0
            ENDIF
            cEstatus := IIF( nNuevo == 0, "LIQUIDADA", "PARCIAL" )

            // Abono: datos del cargo, sin pago ni parcialidad.
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "INSERT INTO mov_clientes_detalle " + ;
               "( clave_movimiento, id_empresa, id_cliente, rfc_cliente, nombre_cliente, " + ;
               "folio_factura, uuid, fecha_factura, forma_pago, dias_credito, id_vendedor, " + ;
               "fecha_movimiento, tipo_movimiento, origen, concepto, fecha_vencimiento, " + ;
               "importe_cargo, importe_abono, saldo_documento, id_pago, id_fila_relacionada, " + ;
               "uuid_relacionado, num_parcialidad, estatus, subtotal, descuento, iva, total, " + ;
               "observaciones ) " + ;
               "SELECT ?, c.id_empresa, c.id_cliente, c.rfc_cliente, c.nombre_cliente, " + ;
               "c.folio_factura, c.uuid, c.fecha_factura, '', c.dias_credito, c.id_vendedor, " + ;
               "?, 'ABONO', 'DEVOLUCION_REMISION', ?, c.fecha_vencimiento, " + ;
               "0, ?, ?, NULL, c.id_fila, " + ;
               "c.uuid, 0, ?, 0, 0, 0, 0, " + ;
               "? " + ;
               "FROM mov_clientes_detalle c " + ;
               "WHERE c.id_fila=? AND c.id_empresa=? " + ;
               "AND c.tipo_movimiento='CARGO' AND c.origen='REMISION'", ;
               cClave, dFecha, cConcepto, nImporte, nNuevo, cEstatus, cObs, ;
               hInfo[ "id_cargo" ], AppData:cIDCompany )
            IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 1
               cError := "No fue posible registrar el movimiento en CxC: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF

            // Saldo nuevo del cargo (solo si no cambio desde la lectura).
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET saldo_documento=?, estatus=? " + ;
               "WHERE id_fila=? AND id_empresa=? " + ;
               "AND tipo_movimiento='CARGO' AND origen='REMISION' " + ;
               "AND ABS(saldo_documento - ?) < 0.005", ;
               nNuevo, cEstatus, hInfo[ "id_cargo" ], AppData:cIDCompany, hInfo[ "saldo" ] )
            IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 1
               cError := "No fue posible actualizar el saldo de la remisión en CxC: " + ;
                         AppData:oMySQLMain:cLastError
               BREAK
            ENDIF

            IF ! ::ActualizarMaestroCxC( hInfo[ "id_cliente" ] )
               cError := "No fue posible actualizar el saldo del cliente en CxC."
               BREAK
            ENDIF

            IF ! AppData:oMySQLMain:Execute( "COMMIT" )
               cError := "No fue posible confirmar la transacción: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF
            lTrans    := .F.
            lCorrecto := .T.

         END SEQUENCE
      ENDIF

   CATCH oErr
      cError := "Error al registrar el movimiento: " + ;
                IIF( ValType( oErr ) == "O", oErr:Description + " " + hb_ValToStr( oErr:Operation ), hb_ValToStr( oErr ) )
   END TRY

   IF ! lCorrecto
      IF lTrans
         AppData:oMySQLMain:Execute( "ROLLBACK" )
      ENDIF
      AvisoGrande( cError + CRLF + CRLF + "No se hizo ningún cambio.", "Devolución / ajuste" )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   dFechaRem := hInfo[ "fecha" ]
   ::CargarRemisiones()
   ::BuscarEnLista( cFolio, dFechaRem )
   ::oBrwFacturas:SetFocus( .T. )

   InfoGrande( "Movimiento registrado en la remisión " + cFolio + "." + CRLF + CRLF + ;
            cNombre + CRLF + ;
            "Importe: " + AllTrim( Transform( nImporte, "999,999,999.99" ) ) + CRLF + ;
            "Saldo anterior: " + AllTrim( Transform( hInfo[ "saldo" ], "999,999,999.99" ) ) + CRLF + ;
            "Saldo nuevo: " + AllTrim( Transform( nNuevo, "999,999,999.99" ) ) + ;
            IIF( nNuevo == 0, "  (LIQUIDADA)", "" ), ;
            "Devolución / ajuste" )

RETURN .T.

//------------------------------------------------------------------------------
// Revisa si a una remision se le puede registrar una devolucion. Con
// lBloquear lee con FOR UPDATE. Llena hInfo con la remision y su cargo.
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_RevisarDevolucion( cFolio, lBloquear, hInfo, cError, lCancelar )

   LOCAL cLock := IIF( lBloquear, " FOR UPDATE", "" )
   LOCAL aDatos, hRem, aCargos
   LOCAL cEstatus, cEstado, cVigente, cFactura

   // lCancelar: revision para Cancelar devolucion (no exige saldo).
   lCancelar := HB_ISLOGICAL( lCancelar ) .AND. lCancelar

   hInfo  := { "id_cliente" => "", "rfc_cliente" => "", "nombre" => "", "total" => 0, ;
               "fecha" => CToD( "" ), "id_cargo" => 0, "importe_cargo" => 0, "saldo" => 0 }
   cError := ""

   aDatos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT tipo_comprobante, estatus, estatus_cxc, vigente, id_cliente, rfc_cliente, " + ;
      "nom_cliente, total, fecha_remision, folio_factura_rel " + ;
      "FROM remisiones_historico " + ;
      "WHERE id_empresa=? AND folio_remision=?" + cLock, ;
      AppData:cIDCompany, cFolio ) )

   IF ! HB_ISARRAY( aDatos ) .OR. Len( aDatos ) != 1
      cError := "No se encontró la remisión " + cFolio + "."
      RETURN .F.
   ENDIF

   hRem     := aDatos[ 1 ]
   cEstatus := Upper( RemCxCTexto( HB_HGetDef( hRem, "estatus", "" ) ) )
   cEstado  := Upper( RemCxCTexto( HB_HGetDef( hRem, "estatus_cxc", "" ) ) )
   cVigente := Upper( RemCxCTexto( HB_HGetDef( hRem, "vigente", "" ) ) )
   cFactura := RemCxCTexto( HB_HGetDef( hRem, "folio_factura_rel", "" ) )

   hInfo[ "id_cliente" ]  := RemCxCTexto( HB_HGetDef( hRem, "id_cliente", "" ) )
   hInfo[ "rfc_cliente" ] := RemCxCTexto( HB_HGetDef( hRem, "rfc_cliente", "" ) )
   hInfo[ "nombre" ]      := RemCxCTexto( HB_HGetDef( hRem, "nom_cliente", "" ) )
   hInfo[ "total" ]       := Rem_Num( HB_HGetDef( hRem, "total", 0 ) )
   hInfo[ "fecha" ]       := HB_HGetDef( hRem, "fecha_remision", CToD( "" ) )

   IF Upper( RemCxCTexto( HB_HGetDef( hRem, "tipo_comprobante", "" ) ) ) == "NC"
      cError := "El folio " + cFolio + " es una nota de crédito. Seleccione la remisión."
      RETURN .F.
   ENDIF

   IF cEstado == "CANCELADA" .OR. cVigente == "X" .OR. cEstatus == "X" .OR. cEstatus == "C"
      cError := "La remisión " + cFolio + " está cancelada."
      RETURN .F.
   ENDIF

   IF ! Empty( cFactura )
      cError := "La remisión " + cFolio + " ya está facturada (factura " + cFactura + ")." + CRLF + CRLF + ;
                IIF( lCancelar, "Sus devoluciones ya no se pueden cancelar desde Remisiones.", ;
                "La devolución va como nota de crédito (CFDI de egreso) sobre la factura, en Facturas." )
      RETURN .F.
   ENDIF

   aCargos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila, importe_cargo, saldo_documento " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? AND folio_factura=? " + ;
      "AND origen='REMISION' AND tipo_movimiento='CARGO' " + ;
      "AND COALESCE(estatus,'')<>'CANCELADO'" + cLock, ;
      AppData:cIDCompany, cFolio ) )

   IF ! HB_ISARRAY( aCargos )
      cError := "No fue posible consultar el cargo de la remisión en CxC."
      RETURN .F.
   ENDIF

   IF Len( aCargos ) == 0
      cError := "La remisión " + cFolio + " no tiene cargo en Cuentas por Cobrar." + CRLF + CRLF + ;
                "Si es a crédito, primero use Aplicar a CxC > Aplicar remisión."
      RETURN .F.
   ENDIF

   IF Len( aCargos ) > 1
      cError := "La remisión " + cFolio + " tiene varios cargos en CxC. Revísela con soporte."
      RETURN .F.
   ENDIF

   hInfo[ "id_cargo" ]      := HB_HGetDef( aCargos[ 1 ], "id_fila", 0 )
   hInfo[ "importe_cargo" ] := Rem_Num( HB_HGetDef( aCargos[ 1 ], "importe_cargo", 0 ) )
   hInfo[ "saldo" ]         := Rem_Num( HB_HGetDef( aCargos[ 1 ], "saldo_documento", 0 ) )

   IF hInfo[ "id_cargo" ] <= 0 .OR. Empty( hInfo[ "id_cliente" ] )
      cError := "El cargo en CxC no tiene identificador o cliente válido."
      RETURN .F.
   ENDIF

   IF ! lCancelar .AND. hInfo[ "saldo" ] < 0.01
      cError := "La remisión " + cFolio + " no tiene saldo pendiente en CxC."
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Ventana de la devolucion / descuento: tipo, fecha, importe, folio del punto
// de venta (solo en devoluciones) y motivo. Regresa .F. si el usuario regresa.
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_PedirDevolucion( cFolio, hInfo, dFecha, nImporte, cFolioPV, cMotivo, lDescuento )

   LOCAL oForm, oPanel, oCbxTipo, oEdFecha, oEdImporte, oEdFolioPV, oEdMotivo, oBtn
   LOCAL oFont, oFontB, oFontTit
   LOCAL nY, lOk, cImporte := ""
   LOCAL nAncho := 640, nAlto := 540, nMargen := 24, nTipo := 1

   dFecha   := Date()
   nImporte := 0
   cFolioPV := ""
   cMotivo  := ""
   lDescuento := .F.

   DO WHILE .T.

      // Fuentes nuevas en cada vuelta: oForm:End() destruye las de sus controles.
      oFont    := TFont():Create( "Segoe UI", 11, 0, 400 )
      oFontB   := TFont():Create( "Segoe UI", 11, 0, 700 )
      oFontTit := TFont():Create( "Segoe UI", 14, 0, 700 )

      WITH OBJECT oForm := TForm():New( Application:oMainForm )
         :SetClientSize( nAncho, nAlto )
         :cText     := "Devolución / ajuste de la remisión " + cFolio
         :lCentered := .T.
         :Create()
      END

      nY := 18
      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 30 )
         :cText := "Devolución / ajuste de la remisión " + cFolio
         :lParentFont := .F.
         :oFont := oFontTit
         :nClrText := RGB( 20, 50, 100 )
         :Create()
      END
      nY += 38

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Cliente: " + hInfo[ "nombre" ]
         :lParentFont := .F.
         :oFont := oFont
         :Create()
      END
      nY += 26

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Importe de la remisión: " + AllTrim( Transform( hInfo[ "importe_cargo" ], "999,999,999.99" ) ) + ;
                   "     Saldo actual: " + AllTrim( Transform( hInfo[ "saldo" ], "999,999,999.99" ) )
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "No es fiscal: no se timbra. Baja el saldo de la remisión en Cuentas por Cobrar."
         :lParentFont := .F.
         :oFont := oFont
         :nClrText := RGB( 90, 90, 90 )
         :Create()
      END
      nY += 36

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "¿Qué va a registrar?"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT oCbxTipo := TCombobox():New( oForm )
         :SetBounds( nMargen, nY, 400, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :nStyle := csDROPDOWNLIST
         :Create()
      END
      oCbxTipo:AddItem( "Devolución de mercancía" )
      oCbxTipo:AddItem( "Descuento por pronto pago" )
      oCbxTipo:nIndex := nTipo
      nY += 44

      // Fecha e importe en el mismo renglon.
      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, 200, 24 )
         :cText := "Fecha:"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen + 240, nY, 200, 24 )
         :cText := "Importe en pesos:"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT oEdFecha := TDateEdit():New( oForm )
         :SetBounds( nMargen, nY, 160, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :Create()
      END
      oEdFecha:Value := dFecha

      WITH OBJECT oEdImporte := TEdit():New( oForm )
         :SetBounds( nMargen + 240, nY, 160, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :Value := cImporte
         :Create()
      END
      nY += 44

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Folio de la devolución en el punto de venta (por ejemplo FA 4660):"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT oEdFolioPV := TEdit():New( oForm )
         :SetBounds( nMargen, nY, 220, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :Value := cFolioPV
         :Create()
      END
      nY += 44

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Motivo:"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT oEdMotivo := TEdit():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :Value := cMotivo
         :Create()
      END

      // En un descuento no hay folio del punto de venta.
      Rem_AjustarTipo( nTipo, oEdFolioPV, oEdMotivo )
      oCbxTipo:OnChange := {| oSender, nIndex | Rem_AjustarTipo( nIndex, oEdFolioPV, oEdMotivo ), NIL }

      WITH OBJECT oPanel := TPanel():New( oForm )
         :SetBounds( 0, nAlto - 64, nAncho, 64 )
         :nAlign := alBOTTOM
         :Create()
      END

      WITH OBJECT oBtn := TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 200, 12, 200, 40 )
         :cText := "Registrar"
         :lParentFont := .F.
         :oFont := oFontB
         :nModalResult := mrOK
         :Create()
      END

      WITH OBJECT TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 200 - 16 - 140, 12, 140, 40 )
         :cText := "Regresar"
         :lParentFont := .F.
         :oFont := oFont
         :nModalResult := mrCANCEL
         :lCancel := .T.
         :lDefault := .T.
         :Create()
      END

      oForm:ShowModal()
      lOk      := ( oForm:nModalResult == mrOK )
      nTipo    := oCbxTipo:nIndex
      dFecha   := oEdFecha:Value
      cImporte := AllTrim( hb_ValToStr( oEdImporte:Value ) )
      cFolioPV := Upper( AllTrim( Rem_TextoSQL( hb_ValToStr( oEdFolioPV:Value ) ) ) )
      cMotivo  := Left( AllTrim( hb_ValToStr( oEdMotivo:Value ) ), 400 )
      oForm:End()

      IF ! lOk
         RETURN .F.
      ENDIF

      lDescuento := ( nTipo == 2 )
      IF lDescuento
         cFolioPV := ""
      ENDIF

      nImporte := Round( Val( StrTran( StrTran( cImporte, ",", "" ), "$", "" ) ), 2 )

      DO CASE
      CASE nTipo != 1 .AND. nTipo != 2
         AvisoGrande( "Seleccione si es devolución o descuento.", "Devolución / ajuste" )
         nTipo := 1
      CASE ! HB_ISDATE( dFecha ) .OR. Empty( dFecha )
         AvisoGrande( "Capture la fecha.", "Devolución / ajuste" )
         dFecha := Date()
      CASE dFecha > Date()
         AvisoGrande( "La fecha no puede ser posterior a hoy.", "Devolución / ajuste" )
      CASE HB_ISDATE( hInfo[ "fecha" ] ) .AND. ! Empty( hInfo[ "fecha" ] ) .AND. dFecha < hInfo[ "fecha" ]
         AvisoGrande( "La fecha no puede ser anterior a la remisión (" + ;
                  DToC( hInfo[ "fecha" ] ) + ").", "Devolución / ajuste" )
      CASE nImporte <= 0
         AvisoGrande( IIF( lDescuento, "Capture el importe del descuento en pesos (no el porcentaje).", "Capture el importe de la devolución." ), "Devolución / ajuste" )
      CASE nImporte > hInfo[ "saldo" ] + 0.005
         AvisoGrande( "El importe no puede ser mayor que el saldo actual (" + ;
                  AllTrim( Transform( hInfo[ "saldo" ], "999,999,999.99" ) ) + ").", "Devolución / ajuste" )
      CASE ! lDescuento .AND. Empty( cFolioPV )
         AvisoGrande( "Capture el folio de la devolución en el punto de venta.", "Devolución / ajuste" )
      CASE Empty( cMotivo )
         AvisoGrande( "Capture el motivo.", "Devolución / ajuste" )
      OTHERWISE
         EXIT
      ENDCASE

   ENDDO

RETURN .T.

//------------------------------------------------------------------------------
// Cambia la ventana segun el tipo: 1 devolucion, 2 descuento por pronto pago
// (sin folio del punto de venta y con el motivo ya puesto, se puede cambiar).
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_AjustarTipo( nTipo, oEdFolioPV, oEdMotivo )

   LOCAL cMotivo := AllTrim( hb_ValToStr( oEdMotivo:Value ) )

   IF HB_ISNUMERIC( nTipo ) .AND. nTipo == 2
      oEdFolioPV:Value    := ""
      oEdFolioPV:lEnabled := .F.
      IF Empty( cMotivo )
         oEdMotivo:Value := "DESCUENTO POR PRONTO PAGO"
      ENDIF
   ELSE
      oEdFolioPV:lEnabled := .T.
      IF cMotivo == "DESCUENTO POR PRONTO PAGO"
         oEdMotivo:Value := ""
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// Cancelar devolucion / ajuste de una remision (no fiscal). Cancela el abono
// DEVOLUCION_REMISION y recalcula el saldo del cargo desde sus abonos activos.
//------------------------------------------------------------------------------
METHOD CancelarDevolucionRemision() CLASS TFormRemisiones

   LOCAL hInfo     := { => }
   LOCAL aDev      := {}
   LOCAL hDev, hDatos
   LOCAL cFolio    := ""
   LOCAL cError    := ""
   LOCAL cMotivo   := ""
   LOCAL cAutorizo := ""
   LOCAL cNombre, cEstatus, cSQL
   LOCAL nSel      := 0
   LOCAL nIdAbono  := 0
   LOCAL nImporte  := 0
   LOCAL nTotal    := 0
   LOCAL nAbonado  := 0
   LOCAL nNuevo    := 0
   LOCAL nSaldoAnt := 0
   LOCAL dFechaDev
   LOCAL dFechaRem
   LOCAL lCorrecto := .F.
   LOCAL lTrans    := .F.
   LOCAL oErr

   IF ! ::oSQLFacturas:lOpen .OR. ::oSQLFacturas:RecCount() == 0 .OR. ::oSQLFacturas:Eof()
      AvisoGrande( "Seleccione una remisión de la lista.", "Cancelar devolución" )
      RETURN .F.
   ENDIF

   cFolio := RemCxCTexto( ::oSQLFacturas:folio_remision )
   IF Empty( cFolio )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 1. Revision previa, sin bloqueo: remision, cargo y devoluciones activas.
   // -------------------------------------------------------------------------
   IF ! Rem_RevisarCancDevolucion( cFolio, .F., 0, @hInfo, @aDev, @cError )
      AvisoGrande( cError, "Cancelar devolución" )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 2. Devolucion a cancelar y motivo.
   // -------------------------------------------------------------------------
   IF ! Rem_PedirCancDevolucion( cFolio, hInfo, aDev, @nSel, @cMotivo )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   hDev      := aDev[ nSel ]
   nIdAbono  := HB_HGetDef( hDev, "id_fila", 0 )
   nImporte  := Rem_Num( HB_HGetDef( hDev, "importe_abono", 0 ) )
   dFechaDev := HB_HGetDef( hDev, "fecha_movimiento", CToD( "" ) )
   cNombre   := Rem_NombreAjuste( HB_HGetDef( hDev, "concepto", "" ) )

   // -------------------------------------------------------------------------
   // 3. Autorizacion (contrasena de CxC; despues PIN) y bitacora.
   // -------------------------------------------------------------------------
   hDatos := { "tipo_documento"  => "REMISION", ;
               "folio"           => cFolio, ;
               "fecha_documento" => hInfo[ "fecha" ], ;
               "id_cliente"      => hInfo[ "id_cliente" ], ;
               "rfc_cliente"     => hInfo[ "rfc_cliente" ], ;
               "importe"         => nImporte, ;
               "motivo"          => "CANCELA " + Upper( Rem_TextoSQL( cNombre ) ) + " DEL " + ;
                                    IIF( HB_ISDATE( dFechaDev ), DToC( dFechaDev ), "" ) + ": " + cMotivo }

   IF ! AutorizarOperacion( "CANCELAR_DEVOLUCION_REMISION", @cAutorizo, hDatos )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 4. Transaccion: se revisa otra vez con bloqueo y se aplica.
   // -------------------------------------------------------------------------
   TRY

      IF ! AppData:oMySQLMain:Execute( "START TRANSACTION" )
         cError := "No fue posible iniciar la transacción: " + AppData:oMySQLMain:cLastError
      ELSE
         lTrans := .T.

         BEGIN SEQUENCE

            IF ! Rem_RevisarCancDevolucion( cFolio, .T., nIdAbono, @hInfo, @aDev, @cError )
               BREAK
            ENDIF

            nImporte  := Rem_Num( HB_HGetDef( aDev[ 1 ], "importe_abono", 0 ) )
            nSaldoAnt := hInfo[ "saldo" ]
            nTotal    := hInfo[ "importe_cargo" ]

            // Abono cancelado. La clave cambia para que el mismo folio del
            // punto de venta se pueda volver a capturar (clave unica).
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle " + ;
               "SET estatus='CANCELADO', clave_movimiento=?, " + ;
               "observaciones=LEFT(CONCAT(COALESCE(observaciones,''), ' | CANCELADA ', ?, ': ', ?), 250) " + ;
               "WHERE id_fila=? AND id_empresa=? " + ;
               "AND tipo_movimiento='ABONO' AND origen='DEVOLUCION_REMISION' " + ;
               "AND COALESCE(estatus,'')<>'CANCELADO'", ;
               "DEVREMX|" + hb_NToS( nIdAbono ), DToC( Date() ), Left( Rem_TextoSQL( cMotivo ), 150 ), ;
               nIdAbono, AppData:cIDCompany )
            IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 1
               cError := "No fue posible cancelar la devolución en CxC: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF

            // Saldo = importe del cargo - abonos activos (como CancelarPagoCxC).
            nAbonado := Rem_Num( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT COALESCE(SUM(importe_abono),0) FROM mov_clientes_detalle " + ;
               "WHERE id_empresa=? AND tipo_movimiento='ABONO' " + ;
               "AND COALESCE(estatus,'')<>'CANCELADO' " + ;
               "AND ( id_fila_relacionada=? " + ;
               "   OR ( id_cliente=? AND folio_factura=? AND (uuid IS NULL OR uuid='') ) )", ;
               AppData:cIDCompany, hInfo[ "id_cargo" ], hInfo[ "id_cliente" ], cFolio ) ) )

            nNuevo := Round( nTotal - nAbonado, 2 )
            IF nNuevo < 0.01
               nNuevo := 0
            ENDIF

            IF Abs( nNuevo - Round( nSaldoAnt + nImporte, 2 ) ) > 0.01
               cError := "El saldo recalculado de la remisión (" + ;
                         AllTrim( Transform( nNuevo, "999,999,999.99" ) ) + ;
                         ") no coincide con el saldo actual más la devolución (" + ;
                         AllTrim( Transform( nSaldoAnt + nImporte, "999,999,999.99" ) ) + ")." + CRLF + ;
                         "Revísela con soporte."
               BREAK
            ENDIF

            DO CASE
            CASE nNuevo == 0
               cEstatus := "LIQUIDADA"
            CASE Abs( nNuevo - nTotal ) < 0.005
               cEstatus := "PENDIENTE"
            OTHERWISE
               cEstatus := "PARCIAL"
            ENDCASE

            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET saldo_documento=?, estatus=? " + ;
               "WHERE id_fila=? AND id_empresa=? " + ;
               "AND tipo_movimiento='CARGO' AND origen='REMISION' " + ;
               "AND ABS(saldo_documento - ?) < 0.005", ;
               nNuevo, cEstatus, hInfo[ "id_cargo" ], AppData:cIDCompany, nSaldoAnt )
            IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 1
               cError := "No fue posible actualizar el saldo de la remisión en CxC: " + ;
                         AppData:oMySQLMain:cLastError
               BREAK
            ENDIF

            IF ! ::ActualizarMaestroCxC( hInfo[ "id_cliente" ] )
               cError := "No fue posible actualizar el saldo del cliente en CxC."
               BREAK
            ENDIF

            IF ! AppData:oMySQLMain:Execute( "COMMIT" )
               cError := "No fue posible confirmar la transacción: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF
            lTrans    := .F.
            lCorrecto := .T.

         END SEQUENCE
      ENDIF

   CATCH oErr
      cError := "Error al cancelar la devolución: " + ;
                IIF( ValType( oErr ) == "O", oErr:Description + " " + hb_ValToStr( oErr:Operation ), hb_ValToStr( oErr ) )
   END TRY

   IF ! lCorrecto
      IF lTrans
         AppData:oMySQLMain:Execute( "ROLLBACK" )
      ENDIF
      AvisoGrande( cError + CRLF + CRLF + "No se hizo ningún cambio.", "Cancelar devolución" )
      ::oBrwFacturas:SetFocus( .T. )
      RETURN .F.
   ENDIF

   dFechaRem := hInfo[ "fecha" ]
   ::CargarRemisiones()
   ::BuscarEnLista( cFolio, dFechaRem )
   ::oBrwFacturas:SetFocus( .T. )

   InfoGrande( "Movimiento cancelado en la remisión " + cFolio + "." + CRLF + CRLF + ;
            cNombre + CRLF + ;
            "Importe: " + AllTrim( Transform( nImporte, "999,999,999.99" ) ) + CRLF + ;
            "Saldo anterior: " + AllTrim( Transform( nSaldoAnt, "999,999,999.99" ) ) + CRLF + ;
            "Saldo nuevo: " + AllTrim( Transform( nNuevo, "999,999,999.99" ) ) + ;
            IIF( nNuevo == 0, "  (LIQUIDADA)", "" ), ;
            "Cancelar devolución" )

RETURN .T.

//------------------------------------------------------------------------------
// Revisa si se puede cancelar una devolucion de la remision. Llena hInfo
// (remision y cargo) y aDev con las devoluciones activas del cargo. Con
// nIdAbono > 0 solo deja esa devolucion en aDev (y falla si ya no esta activa).
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_RevisarCancDevolucion( cFolio, lBloquear, nIdAbono, hInfo, aDev, cError )

   LOCAL cLock := IIF( lBloquear, " FOR UPDATE", "" )
   LOCAL cSQL

   aDev := {}

   IF ! Rem_RevisarDevolucion( cFolio, lBloquear, @hInfo, @cError, .T. )
      RETURN .F.
   ENDIF

   cSQL := "SELECT id_fila, fecha_movimiento, importe_abono, concepto " + ;
           "FROM mov_clientes_detalle " + ;
           "WHERE id_empresa=? AND tipo_movimiento='ABONO' " + ;
           "AND origen='DEVOLUCION_REMISION' AND id_fila_relacionada=? " + ;
           "AND COALESCE(estatus,'')<>'CANCELADO'"
   IF nIdAbono > 0
      cSQL += " AND id_fila=" + hb_NToS( nIdAbono )
   ENDIF
   cSQL += " ORDER BY id_fila" + cLock

   aDev := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( cSQL, ;
              AppData:cIDCompany, hInfo[ "id_cargo" ] ) )

   IF ! HB_ISARRAY( aDev )
      aDev   := {}
      cError := "No fue posible consultar las devoluciones de la remisión en CxC."
      RETURN .F.
   ENDIF

   IF Len( aDev ) == 0
      IF nIdAbono > 0
         cError := "La devolución ya no está activa (otro usuario pudo cancelarla)."
      ELSE
         cError := "La remisión " + cFolio + " no tiene devoluciones activas."
      ENDIF
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Folio del punto de venta a partir del concepto del abono
// ("DEVOLUCION PV FA 4660 A REMISION B00030100" -> "FA 4660").
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_FolioPVDevolucion( xConcepto )

   LOCAL cTexto := AllTrim( RemCxCTexto( xConcepto ) ), nPos

   IF Left( cTexto, 14 ) == "DEVOLUCION PV "
      cTexto := SubStr( cTexto, 15 )
   ENDIF
   nPos := At( " A REMISION ", cTexto )
   IF nPos > 0
      cTexto := Left( cTexto, nPos - 1 )
   ENDIF

RETURN AllTrim( cTexto )

//------------------------------------------------------------------------------
// Nombre para mostrar, a partir del concepto del abono: "Descuento por pronto
// pago" o "Devolución, folio PV FA 4660".
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_NombreAjuste( xConcepto )

   IF Left( AllTrim( RemCxCTexto( xConcepto ) ), 21 ) == "DESCUENTO PRONTO PAGO"
      RETURN "Descuento por pronto pago"
   ENDIF

RETURN "Devolución, folio PV " + Rem_FolioPVDevolucion( xConcepto )

//------------------------------------------------------------------------------
// Ventana para cancelar una devolucion: cual (si hay varias) y motivo.
// Regresa .F. si el usuario regresa.
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_PedirCancDevolucion( cFolio, hInfo, aDev, nSel, cMotivo )

   LOCAL oForm, oPanel, oCbxDev, oEdMotivo, oBtn, hDev
   LOCAL oFont, oFontB, oFontTit
   LOCAL nY, lOk, dFecha
   LOCAL nAncho := 640, nAlto := 400, nMargen := 24

   nSel    := IIF( Len( aDev ) == 1, 1, 0 )
   cMotivo := ""

   DO WHILE .T.

      // Fuentes nuevas en cada vuelta: oForm:End() destruye las de sus controles.
      oFont    := TFont():Create( "Segoe UI", 11, 0, 400 )
      oFontB   := TFont():Create( "Segoe UI", 11, 0, 700 )
      oFontTit := TFont():Create( "Segoe UI", 14, 0, 700 )

      WITH OBJECT oForm := TForm():New( Application:oMainForm )
         :SetClientSize( nAncho, nAlto )
         :cText     := "Cancelar devolución de la remisión " + cFolio
         :lCentered := .T.
         :Create()
      END

      nY := 18
      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 30 )
         :cText := "Cancelar devolución de la remisión " + cFolio
         :lParentFont := .F.
         :oFont := oFontTit
         :nClrText := RGB( 20, 50, 100 )
         :Create()
      END
      nY += 38

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Cliente: " + hInfo[ "nombre" ]
         :lParentFont := .F.
         :oFont := oFont
         :Create()
      END
      nY += 26

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Importe de la remisión: " + AllTrim( Transform( hInfo[ "importe_cargo" ], "999,999,999.99" ) ) + ;
                   "     Saldo actual: " + AllTrim( Transform( hInfo[ "saldo" ], "999,999,999.99" ) )
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Al cancelar, el saldo de la remisión sube por ese importe."
         :lParentFont := .F.
         :oFont := oFont
         :nClrText := RGB( 90, 90, 90 )
         :Create()
      END
      nY += 36

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Devolución o descuento a cancelar:"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT oCbxDev := TCombobox():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :nStyle := csDROPDOWNLIST
         :Create()
      END
      FOR EACH hDev IN aDev
         dFecha := HB_HGetDef( hDev, "fecha_movimiento", CToD( "" ) )
         oCbxDev:AddItem( Rem_NombreAjuste( HB_HGetDef( hDev, "concepto", "" ) ) + ;
                          "   -   " + IIF( HB_ISDATE( dFecha ), DToC( dFecha ), "" ) + ;
                          "   -   " + AllTrim( Transform( Rem_Num( HB_HGetDef( hDev, "importe_abono", 0 ) ), "999,999,999.99" ) ) )
      NEXT
      IF nSel > 0
         oCbxDev:nIndex := nSel
      ENDIF
      nY += 44

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Motivo de la cancelación:"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT oEdMotivo := TEdit():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :Value := cMotivo
         :Create()
      END

      WITH OBJECT oPanel := TPanel():New( oForm )
         :SetBounds( 0, nAlto - 64, nAncho, 64 )
         :nAlign := alBOTTOM
         :Create()
      END

      WITH OBJECT oBtn := TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 200, 12, 200, 40 )
         :cText := "Cancelar devolución"
         :lParentFont := .F.
         :oFont := oFontB
         :nModalResult := mrOK
         :Create()
      END

      WITH OBJECT TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 200 - 16 - 140, 12, 140, 40 )
         :cText := "Regresar"
         :lParentFont := .F.
         :oFont := oFont
         :nModalResult := mrCANCEL
         :lCancel := .T.
         :lDefault := .T.
         :Create()
      END

      oForm:ShowModal()
      lOk     := ( oForm:nModalResult == mrOK )
      nSel    := oCbxDev:nIndex
      cMotivo := Left( AllTrim( hb_ValToStr( oEdMotivo:Value ) ), 400 )
      oForm:End()

      IF ! lOk
         RETURN .F.
      ENDIF

      DO CASE
      CASE ! HB_ISNUMERIC( nSel ) .OR. nSel < 1 .OR. nSel > Len( aDev )
         AvisoGrande( "Seleccione la devolución o el descuento a cancelar.", "Cancelar devolución" )
         nSel := 0
      CASE Empty( cMotivo )
         AvisoGrande( "Capture el motivo de la cancelación.", "Cancelar devolución" )
      OTHERWISE
         EXIT
      ENDCASE

   ENDDO

RETURN .T.

//------------------------------------------------------------------------------
// Texto libre para SQL con BuildSQLSt: sin acentos ni signos de
// interrogacion (? es el marcador de parametro).
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_TextoSQL( xTexto )

   LOCAL cTexto := AllTrim( hb_ValToStr( xTexto ) ), nI, cRes := "", cCar

   cTexto := hb_StrReplace( cTexto, { 'á' => 'a', 'é' => 'e', 'í' => 'i', 'ó' => 'o', 'ú' => 'u', ;
                                      'Á' => 'A', 'É' => 'E', 'Í' => 'I', 'Ó' => 'O', 'Ú' => 'U', ;
                                      'ñ' => 'n', 'Ñ' => 'N', 'ü' => 'u', 'Ü' => 'U', '?' => '', '¿' => '' } )
   FOR nI := 1 TO Len( cTexto )
      cCar := SubStr( cTexto, nI, 1 )
      cRes += IIF( Asc( cCar ) > 127, ' ', cCar )
   NEXT

RETURN cRes

//------------------------------------------------------------------------------
METHOD DoReportPDF( oSQLFacturas,dFechaUno,dFechaDos,cRFC,cIdVendedor,nTipoReporte,oSQLCanceladas ) CLASS TFormRemisiones
  LOCAL oSQLEmpresas,cSQLQuery,cRazonSuc,cEmpresaDomicilio,cEmpresaMunicipio,oFR,hImgLogo,cNombreSuc
  LOCAL cDirPDF,cPeriodo,cArchivoFR

  BEGIN SEQUENCE
     cDirPDF:= Application:cDirectory + "PDF"
     IF !hb_DirExists( cDirPDF )
        MAKEDIR( cDirPDF )
     ENDIF
  RECOVER
     AvisoGrande( "HA OCURRIDO UN ERROR, AL CREAR LA CARPETA TEMPORAL.."+ CRLF +;
              "DE IMPRESION..VUELVA A INTENTARLO", "Error de Escritura en Disco" )
     RETURN .F.
  END SEQUENCE

  IF cRFC==NIL
     cRFC:= ""
  ENDIF
  IF cIdVendedor==NIL
     cIdVendedor:= ""
  ENDIF
  cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  oSQLEmpresas:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLEmpresas:nCursorLocation:= adUseClient
  oSQLEmpresas:nCursorType:= adOpenDynamic
  oSQLEmpresas:nLockType:= adLockOptimistic
  oSQLEmpresas:Open()
  oSQLEmpresas:GoTop()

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

  hImgLogo:= Application:cDirectory + 'Bitmaps\logo.jpg'

  DO CASE
  CASE nTipoReporte == 1
     cPeriodo := "REPORTE DE REMISIONES POR VENDEDOR"
  CASE nTipoReporte == 2
     cPeriodo := "REPORTE DE FACTURAS POR VENDEDOR"
  CASE nTipoReporte == 3
     cPeriodo := "REPORTE CONSOLIDADO DE REMISIONES Y FACTURAS POR VENDEDOR"
  OTHERWISE
     cPeriodo := "REPORTE DE VENTAS POR VENDEDOR"
  ENDCASE

  cPeriodo += " DEL " + DToC( dFechaUno ) + " AL " + DToC( dFechaDos )

   cArchivoFR := Application:cDirectory + ;
                 "Reportes\RepMensualRemisiones.fr3"

  oFR := frReportManager():New()

  SetXailerDS( oFR, "empresas"  , oSQLEmpresas )
  SetXailerDS( oFR, "remisiones", oSQLFacturas )
  // Remisiones canceladas del periodo (seccion aparte; vacio si se ocultan).
  IF oSQLCanceladas != NIL
     SetXailerDS( oFR, "canceladas", oSQLCanceladas )
  ENDIF

  oFR:LoadFromFile( cArchivoFR )

  oFR:AddVariable( "REMISION", "cPeriodo", ("'"  + cPeriodo + "'") )
  oFR:AddVariable( "REMISION", "cRFC",     ("'"  + cRFC + "'") )
  oFR:AddVariable( "REMISION", "cVendedor", ("'" + cIdVendedor + "'") )
  oFR:AddVariable( "REMISION", "hImgLogo",  ("'" + hImgLogo+"'") )
  oFR:AddVariable( "REMISION", "cEmpresaDomicilio", ;
                 "'" + cEmpresaDomicilio + "'" )

  oFR:SetTitle( cPeriodo )

  oFR:PreviewOptions:SetAllowEdit(.F.)
  oFR:printOptions:SetShowDialog(.F.)

  oFR:SetProperty("PDFExport", "ShowDialog", .F.)
  oFR:SetProperty("PDFExport", "Compressed", .T.)
  oFR:SetProperty("PDFExport", "EmbeddedFonts", .T.)
  oFR:SetProperty("PDFExport", "OpenAfterExport", .T.)
  oFR:SetProperty("PDFExport", "PrintOptimized", .T.)
  oFR:SetProperty("PDFExport", "ShowProgress", .T.)
  oFR:SetProperty("PDFExport", "Background", .T.)
  oFR:SetProperty("PDFExport", "Title", "Oregano-Soft, CFDI 4.0")
  oFR:SetProperty("PDFExport", "Subject", cPeriodo )
  oFR:SetProperty("PDFExport", "Author", "Gabriel Ornelas")
  oFR:SetProperty("PDFExport", "Creator", "Oregano-Soft, CFDI 4.0")
  oFR:SetProperty("PDFExport", "DefaultPath", cDirPDF )
  oFR:SetProperty("PDFExport", "OverWritePrompt", .F.)

  oFR:PrepareReport()

  oFR:PreviewOptions:SetButtons(FR_PB_PRINT + FR_PB_EXPORT + FR_PB_ZOOM + FR_PB_FIND + FR_PB_OUTLINE + FR_PB_PAGESETUP + FR_PB_TOOLS + FR_PB_EDIT +FR_PB_NAVIGATOR + 2048)
  oFR:PreviewOptions:SetZoomMode(1.70)
  Wait_Off()

  // oFR:DesignReport()
  oFR:ShowReport()
  // oFR:DoExport("PDFExport")

  cEmpresaDomicilio:= ""
  cEmpresaMunicipio:= ""
  hImgLogo:= ""

  oFR:ClearDataSets()
  oFR:DestroyFr()

RETURN NIL

//------------------------------------------------------------------------------
METHOD DoReportEXCEL( oSQLFacturas, dFechaUno, dFechaDos, cRFC, cIdVendedor, nTipoReporte, oSQLCanceladas ) CLASS TFormRemisiones

   LOCAL oXml, oSheet, oStyle
   LOCAL cDirExcel, cArchivo
   LOCAL cPeriodo
   LOCAL nLinea
   LOCAL nTotal := 0
   LOCAL nRegistros := 0
   LOCAL cCondicion
   LOCAL cCliente
   LOCAL cVendedor
   LOCAL nCanc, nImpCanc

   // ---------------------------------------------------------------
   // Valores por omisión
   // ---------------------------------------------------------------
   IF cRFC == NIL
      cRFC := ""
   ENDIF

   IF cIdVendedor == NIL
      cIdVendedor := ""
   ENDIF

   // ---------------------------------------------------------------
   // Carpeta de salida
   // ---------------------------------------------------------------
   BEGIN SEQUENCE

      cDirExcel := Application:cDirectory + "Excel"

      IF ! hb_DirExists( cDirExcel )
         MAKEDIR( cDirExcel )
      ENDIF

   RECOVER

      AvisoGrande( ;
         "HA OCURRIDO UN ERROR AL CREAR LA CARPETA DE EXPORTACION." + CRLF + ;
         "VUELVA A INTENTARLO.", ;
         "Error de Escritura en Disco" )

      RETURN .F.

   END SEQUENCE

   // ---------------------------------------------------------------
   // Nombre del archivo
   // ---------------------------------------------------------------
   cArchivo := cDirExcel + ;
               "\Remisiones_" + ;
               DToS( dFechaUno ) + "_" + ;
               DToS( dFechaDos ) + ".xml"

   cPeriodo := ;
      "REPORTE DE " + ;
      IIF( nTipoReporte == 1, "REMISIONES", ;
           IIF( nTipoReporte == 2, "FACTURAS", "CONSOLIDADO DOCUMENTAL" ) ) + ;
      " DEL " + ;
      DToC( dFechaUno ) + ;
      " AL " + ;
      DToC( dFechaDos )

   // ---------------------------------------------------------------
   // Crear archivo Excel XML
   // ---------------------------------------------------------------
   oXml := ExcelWriterXML():New( cArchivo )
   oXml:setOverwriteFile( .T. )

   // ---------------------------------------------------------------
   // ESTILOS
   // ---------------------------------------------------------------

   // Texto normal
   oStyle := oXml:addStyle( "textLeft" )
   oStyle:alignHorizontal( "Left" )
   oStyle:alignVertical( "Center" )
   oStyle:fontSize( 10 )

   // Texto centrado
   oStyle := oXml:addStyle( "textCenter" )
   oStyle:alignHorizontal( "Center" )
   oStyle:alignVertical( "Center" )
   oStyle:fontSize( 10 )

   // Texto negrita
   oStyle := oXml:addStyle( "textLeftBold" )
   oStyle:alignHorizontal( "Left" )
   oStyle:alignVertical( "Center" )
   oStyle:fontSize( 10 )
   oStyle:setFontBold()

   // Título
   oStyle := oXml:addStyle( "Titulo" )
   oStyle:alignHorizontal( "Center" )
   oStyle:alignVertical( "Center" )
   oStyle:fontSize( 14 )
   oStyle:setFontBold()

   // Encabezado de columnas
   oStyle := oXml:addStyle( "Cabecera" )
   oStyle:alignHorizontal( "Center" )
   oStyle:alignVertical( "Center" )
   oStyle:fontSize( 10 )
   oStyle:setFontBold()
   oStyle:bgColor( "lightblue" )
   oStyle:alignWraptext()

   // Importe
   oStyle := oXml:addStyle( "numberRight" )
   oStyle:alignHorizontal( "Right" )
   oStyle:alignVertical( "Center" )
   oStyle:setNumberFormat( "#,##0.00" )
   oStyle:fontSize( 10 )

   // Importe total
   oStyle := oXml:addStyle( "numberRightBold" )
   oStyle:alignHorizontal( "Right" )
   oStyle:alignVertical( "Center" )
   oStyle:setNumberFormat( "#,##0.00" )
   oStyle:fontSize( 10 )
   oStyle:setFontBold()

   // ---------------------------------------------------------------
   // Hoja
   // ---------------------------------------------------------------
   oSheet := oXml:addSheet( IIF( nTipoReporte == 1, "Remisiones", ;
              IIF( nTipoReporte == 2, "Facturas", "Consolidado" ) ) )

   // ---------------------------------------------------------------
   // Anchos
   // ---------------------------------------------------------------
   oSheet:columnWidth( 1,  40 )     // No.
   oSheet:columnWidth( 2,  75 )     // Fecha
   oSheet:columnWidth( 3,  90 )     // Remision
   oSheet:columnWidth( 4, 100 )     // RFC
   oSheet:columnWidth( 5, 260 )     // Cliente
   oSheet:columnWidth( 6,  90 )     // Condicion
   oSheet:columnWidth( 7, 100 )     // Vendedor
   oSheet:columnWidth( 8, 100 )     // Importe

   nLinea := 1

   // ---------------------------------------------------------------
   // TITULO
   // ---------------------------------------------------------------
   oSheet:writeString( nLinea, 1, ;
                       IIF( nTipoReporte == 1, "REPORTE DE REMISIONES", ;
                         IIF( nTipoReporte == 2, "REPORTE DE FACTURAS", ;
                              "CONSOLIDADO DOCUMENTAL" ) ), ;
                       "Titulo" )

   oSheet:cellMerge( nLinea, 1, 7, 0 )

   nLinea++

   oSheet:writeString( nLinea, 1, cPeriodo, "Titulo" )
   oSheet:cellMerge( nLinea, 1, 7, 0 )

   nLinea += 2

   // ---------------------------------------------------------------
   // FILTROS
   // ---------------------------------------------------------------
   IF Empty( cRFC )
      oSheet:writeString( nLinea, 1, "RFC: TODOS", "textLeftBold" )
   ELSE
      oSheet:writeString( nLinea, 1, ;
                         "RFC: " + cRFC, ;
                         "textLeftBold" )
   ENDIF

   oSheet:cellMerge( nLinea, 1, 3, 0 )

   IF Empty( cIdVendedor )
      oSheet:writeString( nLinea, 5, ;
                         "VENDEDOR: TODOS", ;
                         "textLeftBold" )
   ELSE
      oSheet:writeString( nLinea, 5, ;
                         "VENDEDOR: " + cIdVendedor, ;
                         "textLeftBold" )
   ENDIF

   oSheet:cellMerge( nLinea, 5, 3, 0 )

   nLinea += 2

   // ---------------------------------------------------------------
   // ENCABEZADOS
   // ---------------------------------------------------------------
   oSheet:writeString( nLinea, 1, "No.",       "Cabecera" )
   oSheet:writeString( nLinea, 2, "Fecha",     "Cabecera" )
   oSheet:writeString( nLinea, 3, "Remision",  "Cabecera" )
   oSheet:writeString( nLinea, 4, "RFC",       "Cabecera" )
   oSheet:writeString( nLinea, 5, "Cliente",   "Cabecera" )
   oSheet:writeString( nLinea, 6, "Condicion", "Cabecera" )
   oSheet:writeString( nLinea, 7, "Vendedor",  "Cabecera" )
   oSheet:writeString( nLinea, 8, "Importe",   "Cabecera" )

   // ---------------------------------------------------------------
   // DETALLE
   // ---------------------------------------------------------------
   oSQLFacturas:GoTop()

   DO WHILE ! oSQLFacturas:Eof

      nLinea++
      nRegistros++

      cCliente   := ""
      cVendedor  := ""
      cCondicion := ""

      IF oSQLFacturas:nom_cliente != NIL
         cCliente := AllTrim( oSQLFacturas:nom_cliente )
      ENDIF

      IF oSQLFacturas:id_vendedor != NIL
         cVendedor := AllTrim( oSQLFacturas:id_vendedor )
      ENDIF

      IF oSQLFacturas:condiciones_pago != NIL
         cCondicion := AllTrim( oSQLFacturas:condiciones_pago )
      ENDIF

      // Número
      oSheet:writeNumber( nLinea, 1, nRegistros )

      // Fecha
      oSheet:writeString( nLinea, 2, ;
                         DToC( oSQLFacturas:fecha_remision ), ;
                         "textCenter" )

      // Folio
      oSheet:writeString( nLinea, 3, ;
                         AllTrim( oSQLFacturas:folio_remision ), ;
                         "textLeft" )

      // RFC
      IF oSQLFacturas:rfc_cliente == NIL
         oSheet:writeString( nLinea, 4, "", "textLeft" )
      ELSE
         oSheet:writeString( nLinea, 4, ;
                            AllTrim( oSQLFacturas:rfc_cliente ), ;
                            "textLeft" )
      ENDIF

      // Cliente
      oSheet:writeString( nLinea, 5, cCliente, "textLeft" )

      // Contado / Credito
      oSheet:writeString( nLinea, 6, cCondicion, "textCenter" )

      // Vendedor
      oSheet:writeString( nLinea, 7, cVendedor, "textCenter" )

      // Importe
      oSheet:writeNumber( nLinea, 8, ;
                         oSQLFacturas:total, ;
                         "numberRight" )

      nTotal += oSQLFacturas:total

      oSQLFacturas:Skip()

   ENDDO

   // ---------------------------------------------------------------
   // TOTAL
   // ---------------------------------------------------------------
   nLinea += 2

   oSheet:writeString( nLinea, 5, ;
                       "TOTAL VENTAS:", ;
                       "textLeftBold" )

   oSheet:cellMerge( nLinea, 5, 2, 0 )

   oSheet:writeNumber( nLinea, 8, ;
                       nTotal, ;
                       "numberRightBold" )

   // ---------------------------------------------------------------
   // TOTAL DOCUMENTOS
   // ---------------------------------------------------------------
   nLinea++

   oSheet:writeString( nLinea, 5, ;
                       "TOTAL REMISIONES:", ;
                       "textLeftBold" )

   oSheet:cellMerge( nLinea, 5, 2, 0 )

   oSheet:writeNumber( nLinea, 8, nRegistros )

   // ---------------------------------------------------------------
   // REMISIONES CANCELADAS DEL PERIODO (aparte, no suman a las ventas)
   // ---------------------------------------------------------------
   IF oSQLCanceladas != NIL .AND. oSQLCanceladas:RecCount() > 0

      nLinea += 3

      oSheet:writeString( nLinea, 1, ;
                          "REMISIONES CANCELADAS EN EL PERIODO (NO SUMAN A LAS VENTAS)", ;
                          "textLeftBold" )
      oSheet:cellMerge( nLinea, 1, 7, 0 )

      nLinea++

      oSheet:writeString( nLinea, 1, "No.",       "Cabecera" )
      oSheet:writeString( nLinea, 2, "Fecha",     "Cabecera" )
      oSheet:writeString( nLinea, 3, "Documento", "Cabecera" )
      oSheet:writeString( nLinea, 4, "RFC",       "Cabecera" )
      oSheet:writeString( nLinea, 5, "Cliente",   "Cabecera" )
      oSheet:writeString( nLinea, 6, "Motivo",    "Cabecera" )
      oSheet:cellMerge( nLinea, 6, 1, 0 )
      oSheet:writeString( nLinea, 8, "Importe",   "Cabecera" )

      nCanc    := 0
      nImpCanc := 0

      oSQLCanceladas:GoTop()

      DO WHILE ! oSQLCanceladas:Eof()

         nLinea++
         nCanc++

         oSheet:writeNumber( nLinea, 1, nCanc )
         oSheet:writeString( nLinea, 2, DToC( oSQLCanceladas:fecha_remision ), "textCenter" )
         oSheet:writeString( nLinea, 3, RemCxCTexto( oSQLCanceladas:folio_remision ), "textLeft" )
         oSheet:writeString( nLinea, 4, RemCxCTexto( oSQLCanceladas:rfc_cliente ), "textLeft" )
         oSheet:writeString( nLinea, 5, RemCxCTexto( oSQLCanceladas:nom_cliente ), "textLeft" )
         oSheet:writeString( nLinea, 6, RemCxCTexto( oSQLCanceladas:motivo ), "textLeft" )
         oSheet:cellMerge( nLinea, 6, 1, 0 )
         oSheet:writeNumber( nLinea, 8, Rem_Num( oSQLCanceladas:total ), "numberRight" )

         nImpCanc += Rem_Num( oSQLCanceladas:total )

         oSQLCanceladas:Skip()

      ENDDO

      nLinea += 2

      oSheet:writeString( nLinea, 5, "TOTAL CANCELADAS (NO SUMA):", "textLeftBold" )
      oSheet:cellMerge( nLinea, 5, 2, 0 )
      oSheet:writeNumber( nLinea, 8, nImpCanc, "numberRightBold" )

   ENDIF

   // ---------------------------------------------------------------
   // Generar archivo
   // ---------------------------------------------------------------
   oXml:writeData( cArchivo )

   IF File( cArchivo )

      // Abrir XML Spreadsheet directamente con Microsoft Excel.
      // No depende de la asociacion de archivos .xml en Windows.

      IF ShellExecute( 0, "open", "excel.exe", '"' + cArchivo + '"', NIL, 1 ) <= 32
         AvisoGrande( "El reporte se genero correctamente, pero no fue posible abrir Microsoft Excel." + CRLF + ;
                  "Archivo: " + cArchivo, "Exportar a Excel" )
      ENDIF

   ELSE

      AvisoGrande( ;
         "No fue posible generar el archivo:" + CRLF + CRLF + ;
         cArchivo, ;
         "Exportar a Excel" )

      RETURN .F.

   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD Reporteador( oSender ) CLASS TFormRemisiones
  LOCAL oFR,hImgLogo,cSQLQuery,oSQLEmpresas,cEmpresaDomicilio,cEmpresaMunicipio
  LOCAL oSQLUsoCFDI,oSQLRegimen,cUsoCFDI,cRegimenFiscal,cMetodoPago,oSQLMetodo,cFormaPago
  LOCAL cTotalLetras,cCadenaQR,cMes_Anio,cXML,nPos1,nPos2,cNoCertificado,cFilePDF
  LOCAL cLugarExpedicion,cDomiCliente,oSQLClientes,cNombreSuc,cRazonSuc,cFechaTimbrado
  LOCAL cFechaEmision,cDirPDF,cDirXML,cFileQR,cFileXML,nError,cRegimenReceptor,cTipoComprobante
  LOCAL cPeriodo := ""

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

  cTotalLetras:= Num2Letras( ::oSQLFacturas:total)

  cFechaEmision:= DToS(::oSQLFacturas:fecha_factura)+"  "+::oSQLFacturas:hora_factura
  hImgLogo:= Application:cDirectory + 'Bitmaps\logo.jpg'

  oFR := frReportManager():New()

  SetXailerDS( oFR, "empresas", oSQLEmpresas )
  SetXailerDS( oFR, "facturas", ::oSQLFacturas )
  SetXailerDS( oFR, "detalle", ::oSQLDetalleMain )

  oFR:SetTitle( cPeriodo )

  oFR:LoadFromFile( "Reportes\remisiones.fr3" )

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
  oFR:SetProperty("PDFExport", "Subject", "Factura: "+::oSQLFacturas:folio_factura )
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
  //oFR:ShowReport()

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

  oFR:AddVariable( "CARTA", "cNombreSuc",  ("'"+cNombreSuc+"'") )
  oFR:AddVariable( "CARTA", "cRazonSuc",  ("'"+cRazonSuc+"'") )
  oFR:AddVariable( "CARTA", "hImgLogo",  ("'"+hImgLogo+"'") )
  oFR:AddVariable( "CARTA", "cLugarExpedicion",  ("'"+cLugarExpedicion+"'") )
  oFR:AddVariable( "CARTA", "cFechaDeEmision",("'"+cFechaEmision+"'") )

  oFR:ClearDataSets()
  oFR:DestroyFr()

RETURN Nil


//------------------------------------------------------------------------------
METHOD NotasDeCredito( oSender ) CLASS TFormRemisiones

   LOCAL oSQLDoctos
   LOCAL cSQLQuery
   LOCAL cIdCliente    := ""
   LOCAL cIdItemNC     := ""
   LOCAL cNombreItemNC := ""
   LOCAL cObservacion  := ""
   LOCAL cNotas        := ""
   LOCAL cFolioNC      := ""
   LOCAL nTotalNC      := 0

   HB_SYMBOL_UNUSED( oSender )

   // ---------------------------------------------------------------
   // Limpiar cualquier captura anterior.
   // ---------------------------------------------------------------
   AppData:oMemDSPagos := NIL

   IF ValType( ::oNE_CodeCliente:Value ) == "C"
      cIdCliente := AllTrim( ::oNE_CodeCliente:Value )
   ENDIF

   // ---------------------------------------------------------------
   // Estructura temporal para Documentos Relacionados.
   // ---------------------------------------------------------------
   cSQLQuery := "SELECT * FROM det_complemento_pagos WHERE 0"

   oSQLDoctos := AppData:oMySQLMain:Query( cSQLQuery )

   oSQLDoctos:nCursorLocation := adUseClient
   oSQLDoctos:nCursorType     := adOpenDynamic
   oSQLDoctos:nLockType       := adLockOptimistic
   oSQLDoctos:Open()

   IF ! oSQLDoctos:lOpen

      AvisoGrande( "NO FUE POSIBLE ABRIR det_complemento_pagos." + CRLF + ;
               oSQLDoctos:cLastError, ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // Capturar concepto y documentos relacionados.
   // ---------------------------------------------------------------
   WITH OBJECT TFormDetalleDR():New( Self )

      :lRemisionNC := .T.
      :cIdCliente  := cIdCliente

      // La NC todavía no tiene folio definitivo.
      :dFechaDocumento := ::oED_FechaFactura:Value
      :cFolioDocumento := ""

      :oNE_FechaFactura:Value := ::oED_FechaFactura:Value
      :oNE_FolioFactura:Value := ""

      :oSQLDoctosDR:GetStructFrom( oSQLDoctos )
      :oSQLDoctosDR:Open()

      :ShowModal()

      IF :nModalResult != mrOK

         oSQLDoctos:End()
         oSQLDoctos := NIL

         AppData:oMemDSPagos := NIL

         RETURN .F.

      ENDIF

      IF ValType( :cIdItemNC ) == "C"
         cIdItemNC := AllTrim( :cIdItemNC )
      ENDIF

      IF ValType( :cNombreItemNC ) == "C"
         cNombreItemNC := AllTrim( :cNombreItemNC )
      ENDIF

   END WITH

   oSQLDoctos:End()
   oSQLDoctos := NIL

   // ---------------------------------------------------------------
   // BtnSalirDRClick() dejó el Clone definitivo aquí.
   // ---------------------------------------------------------------
   IF AppData:oMemDSPagos == NIL

      AvisoGrande( "NO SE CAPTURARON DOCUMENTOS RELACIONADOS.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   IF ! AppData:oMemDSPagos:lOpen
      AppData:oMemDSPagos:Open()
   ENDIF

   IF AppData:oMemDSPagos:RecCount() == 0

      AppData:oMemDSPagos := NIL

      AvisoGrande( "NO SE CAPTURARON DOCUMENTOS RELACIONADOS.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // Obtener importe total aplicado.
   // ---------------------------------------------------------------
   AppData:oMemDSPagos:GoTop()

   DO WHILE ! AppData:oMemDSPagos:Eof()

      IF ValType( AppData:oMemDSPagos:importe_aplicado_cxc ) == "N"
         nTotalNC += AppData:oMemDSPagos:importe_aplicado_cxc
      ENDIF

      AppData:oMemDSPagos:Skip()

   ENDDO

   AppData:oMemDSPagos:GoTop()

   // ---------------------------------------------------------------
   // Validaciones.
   // ---------------------------------------------------------------
   IF Empty( cIdItemNC )

      AppData:oMemDSPagos := NIL

      AvisoGrande( "ES NECESARIO SELECCIONAR EL CONCEPTO DE LA NOTA DE CRÉDITO.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   IF nTotalNC <= 0

      AppData:oMemDSPagos := NIL

      AvisoGrande( "ES NECESARIO CAPTURAR UN IMPORTE A APLICAR.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // Conservar datos de la NC.
   // ---------------------------------------------------------------
   ::cIdItemNC     := cIdItemNC
   ::cNombreItemNC := cNombreItemNC
   ::nImporteNC    := nTotalNC

   // ---------------------------------------------------------------
   // notas = concepto + observación.
   // ---------------------------------------------------------------
   IF ValType( ::oED_Observacion:Value ) == "C"
      cObservacion := AllTrim( ::oED_Observacion:Value )
   ENDIF

   cNotas := cNombreItemNC

   IF ! Empty( cObservacion )

      // Evitar duplicar el concepto cuando oED_Observacion
      // contiene exactamente el mismo texto.
      IF Upper( cObservacion ) != Upper( cNombreItemNC )

         IF ! Empty( cNotas )
            cNotas += CRLF
         ENDIF

         cNotas += cObservacion

      ENDIF

   ENDIF

   // ---------------------------------------------------------------
   // Crear remisiones_historico + remisiones_detalle.
   //
   // La Nota de Crédito nace PENDIENTE.
   // Todavía NO se afecta mov_clientes_detalle.
   // ---------------------------------------------------------------
   IF ! ::GenerarPartidaNotaCredito( cIdItemNC, nTotalNC )

      AppData:oMemDSPagos := NIL

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // Recuperar el folio definitivo generado para la NC.
   // ---------------------------------------------------------------
   IF ValType( ::oSQLFacturas:folio_remision ) == "C"
      cFolioNC := AllTrim( ::oSQLFacturas:folio_remision )
   ENDIF

   IF Empty( cFolioNC )

      AppData:oMemDSPagos := NIL

      AvisoGrande( "NO FUE POSIBLE RECUPERAR EL FOLIO DE LA NOTA DE CRÉDITO.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // Actualizar encabezado definitivo.
   // ---------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "UPDATE remisiones_historico SET " + ;
      "tipo_comprobante=?, estatus=?, notas=? " + ;
      "WHERE id_empresa=? AND folio_remision=?", ;
      "NC", ;
      "PENDIENTE", ;
      cNotas, ;
      AppData:cIDCompany, ;
      cFolioNC )

   IF ! AppData:oMySQLMain:Execute( cSQLQuery )

      AppData:oMemDSPagos := NIL

      AvisoGrande( "NO FUE POSIBLE ACTUALIZAR EL ENCABEZADO DE LA NOTA DE CRÉDITO.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // Persistir documentos relacionados.
   // ---------------------------------------------------------------
   IF ! ::GrabarDocumentosRelacionadosNC()

      AppData:oMemDSPagos := NIL

      AvisoGrande( "NO FUE POSIBLE GRABAR LOS DOCUMENTOS RELACIONADOS " + ;
               "DE LA NOTA DE CRÉDITO.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // Refrescar histórico.
   // ---------------------------------------------------------------
   ::oSQLFacturas:Refresh()

   // ---------------------------------------------------------------
   // Posicionarnos exactamente sobre la NC recién creada.
   //
   // Refresh() puede cambiar el registro actual, por lo que buscamos
   // nuevamente el folio que acabamos de generar.
   // ---------------------------------------------------------------
   IF ::oSQLFacturas:RecCount() > 0

      ::oSQLFacturas:GoTop()

      DO WHILE ! ::oSQLFacturas:Eof()

         IF AllTrim( ::oSQLFacturas:folio_remision ) == cFolioNC
            EXIT
         ENDIF

         ::oSQLFacturas:Skip()

      ENDDO

   ENDIF

   // ---------------------------------------------------------------
   // Cargar exclusivamente el detalle de la NC.
   //
   // No hacemos Refresh() sobre el detalle anterior porque ese
   // dataset todavía puede estar apuntando a la Remisión desde
   // donde se inició la captura.
   // ---------------------------------------------------------------
   WITH OBJECT ::oSQLDetalle

      :Close()

      :oDataSource := AppData:oMySQLMain

      :cSelect := ;
         "SELECT detalle.*,items.nombre_item " + ;
         "FROM remisiones_detalle AS detalle " + ;
         "LEFT JOIN cat_articulos AS items " + ;
         "ON detalle.id_item=items.id_item " + ;
         "WHERE detalle.id_empresa='" + AppData:cIDCompany + "' AND " + ;
         "detalle.folio_remision='" + cFolioNC + "'"

      :lOpen := .T.

      IF ! :lOpen

         AppData:oMemDSPagos := NIL

         AvisoGrande( "NO FUE POSIBLE CARGAR EL DETALLE DE LA NOTA DE CRÉDITO." + ;
                  CRLF + :cLastError, ;
                  "Nota de Crédito" )

         RETURN .F.

      ENDIF

   END WITH

   // ---------------------------------------------------------------
   // Actualizar los Browses manteniendo visible la NC recién creada.
   // ---------------------------------------------------------------
   ::oBrwFacturas:Refresh()
   ::oBrwDetalle:Refresh()

   // ---------------------------------------------------------------
   // Los documentos relacionados ya quedaron persistidos.
   // ---------------------------------------------------------------
   AppData:oMemDSPagos := NIL

RETURN .T.

//------------------------------------------------------------------------------
METHOD CbxTipoRemisionaExit( oSender, oNextCtl ) CLASS TFormRemisiones

   IF ::oCbxTipoRemision:nIndex == REMISION_NC
      ::oED_RFC:SetFocus( .T. )
      RETURN .T.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD GenerarPartidaNotaCredito( cIdItem, nTotal ) CLASS TFormRemisiones

   LOCAL lGrabado := .F.
   LOCAL cIdItemNC := ""

   IF ValType( cIdItem ) == "C"
      cIdItemNC := AllTrim( cIdItem )
   ENDIF

   IF Empty( cIdItemNC )
      RETURN .F.
   ENDIF

   IF ValType( nTotal ) != "N" .OR. nTotal <= 0
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // TFormItemsRemisiones se utiliza únicamente como motor de
   // grabación. No se muestra al usuario.
   // ---------------------------------------------------------------
   WITH OBJECT TFormItemsRemisiones():New( Self )

      // Una NC nueva todavía no tiene partidas.
      :nCapturaItem := 0
      :lCapturaSIA  := .F.

      :lNotaCreditoAuto := .T.
      :cIdItemNC        := cIdItemNC
      :nImporteNC       := nTotal
       :nIvaNC          := ::oED_IVA:Value

      lGrabado := :GrabarNotaCredito()

      :Close()

   END WITH

   IF ! lGrabado
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // BtnCapturaClick() reabre oSQLDetalle después de crear
   // la primera partida.
   // ---------------------------------------------------------------
   ::oSQLDetalle:Refresh()
   ::oBrwDetalle:Refresh()

   ::cIdItemNC  := cIdItemNC
   ::nImporteNC := nTotal

RETURN .T.

//------------------------------------------------------------------------------
METHOD GrabarDocumentosRelacionadosNC() CLASS TFormRemisiones

   LOCAL oSQLDoctos
   LOCAL cSQLQuery
   LOCAL cFolioNC := ""
   LOCAL cFolioOrigen, nPorcentaje, nAplicado, nSubtotal, nIVA, cConsulta

   IF AppData:oMemDSPagos == NIL
      RETURN .F.
   ENDIF

   IF ! AppData:oMemDSPagos:lOpen
      AppData:oMemDSPagos:Open()
   ENDIF

   IF AppData:oMemDSPagos:RecCount() == 0
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // Folio definitivo de la NC recién creada.
   // ---------------------------------------------------------------
   IF ValType( ::oSQLFacturas:folio_remision ) == "C"
      cFolioNC := AllTrim( ::oSQLFacturas:folio_remision )
   ENDIF

   IF Empty( cFolioNC )

      AvisoGrande( "NO SE HA GENERADO EL FOLIO DE LA NOTA DE CRÉDITO.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   // ---------------------------------------------------------------
   // Dataset vacío con la estructura real.
   // ---------------------------------------------------------------
   cSQLQuery := "SELECT * FROM det_complemento_pagos WHERE 0"

   oSQLDoctos := AppData:oMySQLMain:Query( cSQLQuery )

   oSQLDoctos:nCursorLocation := adUseClient
   oSQLDoctos:nCursorType     := adOpenDynamic
   oSQLDoctos:nLockType       := adLockOptimistic
   oSQLDoctos:Open()

   IF ! oSQLDoctos:lOpen

      AvisoGrande( "NO FUE POSIBLE ABRIR det_complemento_pagos." + CRLF + ;
               oSQLDoctos:cLastError, ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   AppData:oMemDSPagos:GoTop()

   DO WHILE ! AppData:oMemDSPagos:Eof()

      nPorcentaje := ::oED_IVA:Value

      nAplicado := Round( AppData:oMemDSPagos:importe_aplicado_cxc, 2 )

      nSubtotal := Round( nAplicado / ;
                          ( 1 + nPorcentaje / 100 ), 2 )

      nIVA := Round( nAplicado - nSubtotal, 2 )

      IF ! oSQLDoctos:AddNew()

         oSQLDoctos:End()
         oSQLDoctos := NIL

         RETURN .F.

      ENDIF

      // ------------------------------------------------------------
      // Documento propietario = Nota de Crédito de Remisión.
      // ------------------------------------------------------------
      oSQLDoctos:id_empresa    := AppData:cIDCompany
      oSQLDoctos:folio_factura := cFolioNC
      oSQLDoctos:fecha_factura := ::oED_FechaFactura:Value

      // ------------------------------------------------------------
      // Remisión relacionada.
      //
      // folio_interno contiene el folio de la remisión seleccionada.
      // La NC de remisión es administrativa: UUID y relación SAT
      // quedan vacíos.
      // ------------------------------------------------------------
      oSQLDoctos:folio_interno := ;
         AppData:oMemDSPagos:folio_interno

      oSQLDoctos:uuid := ""
      oSQLDoctos:tipo_relacion_cfdi := ""

      // ------------------------------------------------------------
      // Valores neutros porque esto NO es complemento de pago.
      // ------------------------------------------------------------
      oSQLDoctos:metodo_pago      := ""
      oSQLDoctos:forma_pago       := ""
      oSQLDoctos:moneda_pago      := ""
      oSQLDoctos:tipo_cambio_pago := 1.00
      oSQLDoctos:num_parcialidad  := 0

      oSQLDoctos:iva_pago        := nIVA
      oSQLDoctos:iva_porciento   := nPorcentaje
      oSQLDoctos:iva_retenido    := 0
      oSQLDoctos:isr_porciento   := 0
      oSQLDoctos:isr_retenido    := 0
      oSQLDoctos:subtotal_iva    := nSubtotal
      oSQLDoctos:subtotal_isr    := 0
      oSQLDoctos:subtotal_pago   := nSubtotal
      oSQLDoctos:importe_pago    := nAplicado
      oSQLDoctos:saldo_anterior  := 0
      oSQLDoctos:saldo_insoluto  := 0

      // ------------------------------------------------------------
      // Estos dos campos son los importantes para BtnAplicarNC().
      //
      // id_fila_cxc:
      //    id_fila del CARGO original de la remisión.
      //
      // importe_aplicado_cxc:
      //    importe reservado por esta NC.
      // ------------------------------------------------------------
      oSQLDoctos:id_fila_cxc := ;
         AppData:oMemDSPagos:id_fila_cxc

      oSQLDoctos:importe_aplicado_cxc := ;
         AppData:oMemDSPagos:importe_aplicado_cxc

      IF ! oSQLDoctos:Update()

         oSQLDoctos:End()
         oSQLDoctos := NIL

         RETURN .F.

      ENDIF

      AppData:oMemDSPagos:Skip()

   ENDDO

   oSQLDoctos:End()
   oSQLDoctos := NIL

RETURN .T.

//------------------------------------------------------------------------------
METHOD GenerarCargoCxC() CLASS TFormRemisiones

   LOCAL cSQL
   LOCAL cSQLQuery
   LOCAL aDatos
   LOCAL hRemision

   LOCAL cFolio
   LOCAL cClaveMovimiento
   LOCAL cCondiciones
   LOCAL cIdCliente
   LOCAL cRFC
   LOCAL cNombre

   LOCAL nDiasCredito
   LOCAL nIdVendedor
   LOCAL nSubtotal
   LOCAL nDescuento
   LOCAL nIVA
   LOCAL nTotal
   LOCAL nExiste

   LOCAL dFechaRemision
   LOCAL dFechaVencimiento

   // -------------------------------------------------------------------------
   // Leer la remisión ya grabada.
   // -------------------------------------------------------------------------

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT " + ;
      "   id_cliente, " + ;
      "   rfc_cliente, " + ;
      "   nom_cliente, " + ;
      "   folio_remision, " + ;
      "   fecha_remision, " + ;
      "   condiciones_pago, " + ;
      "   dias_credito, " + ;
      "   id_vendedor, " + ;
      "   sumatoria, " + ;
      "   descuentos, " + ;
      "   iva, " + ;
      "   total, " + ;
      "   estatus, " + ;
      "   estatus_cxc, " + ;
      "   vigente " + ;
      "FROM remisiones_historico " + ;
      "WHERE id_empresa = ? " + ;
      "  AND folio_remision = ? " + ;
      "LIMIT 1", ;
      AppData:cIdCompany, ;
      xFolio_Global )

   aDatos := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   IF Len( aDatos ) == 0
      RETURN .F.
   ENDIF

   hRemision := aDatos[ 1 ]

   // -------------------------------------------------------------------------
   // Normalizar datos.
   // -------------------------------------------------------------------------

   cFolio := ""
   IF hRemision[ "folio_remision" ] != NIL
      cFolio := AllTrim( hRemision[ "folio_remision" ] )
   ENDIF

   cCondiciones := ""
   IF hRemision[ "condiciones_pago" ] != NIL
      cCondiciones := Upper( AllTrim( hRemision[ "condiciones_pago" ] ) )
   ENDIF

   cIdCliente := ""
   IF hRemision[ "id_cliente" ] != NIL
      cIdCliente := AllTrim( hRemision[ "id_cliente" ] )
   ENDIF

   cRFC := ""
   IF hRemision[ "rfc_cliente" ] != NIL
      cRFC := AllTrim( hRemision[ "rfc_cliente" ] )
   ENDIF

   cNombre := ""
   IF hRemision[ "nom_cliente" ] != NIL
      cNombre := AllTrim( hRemision[ "nom_cliente" ] )
   ENDIF

   nDiasCredito := 0
   IF hRemision[ "dias_credito" ] != NIL
      nDiasCredito := hRemision[ "dias_credito" ]
   ENDIF

   nIdVendedor := 0
   IF hRemision[ "id_vendedor" ] != NIL
      nIdVendedor := hRemision[ "id_vendedor" ]
   ENDIF

   nSubtotal := 0
   IF hRemision[ "sumatoria" ] != NIL
      nSubtotal := hRemision[ "sumatoria" ]
   ENDIF

   nDescuento := 0
   IF hRemision[ "descuentos" ] != NIL
      nDescuento := hRemision[ "descuentos" ]
   ENDIF

   nIVA := 0
   IF hRemision[ "iva" ] != NIL
      nIVA := hRemision[ "iva" ]
   ENDIF

   nTotal := 0
   IF hRemision[ "total" ] != NIL
      nTotal := hRemision[ "total" ]
   ENDIF

   dFechaRemision := hRemision[ "fecha_remision" ]

   // -------------------------------------------------------------------------
   // Solamente las remisiones a crédito generan CxC.
   // -------------------------------------------------------------------------

   IF cCondiciones != "CREDITO"
      RETURN .T.
   ENDIF

   IF nDiasCredito <= 0
      RETURN .T.
   ENDIF

   IF Empty( cIdCliente )
      RETURN .F.
   ENDIF

   IF Empty( cFolio )
      RETURN .F.
   ENDIF

   IF dFechaRemision == NIL
      RETURN .F.
   ENDIF

   IF nTotal <= 0
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // Una remisión cancelada/no vigente no debe generar cartera.
   // -------------------------------------------------------------------------

   IF hRemision[ "estatus" ] != NIL
      IF Upper( AllTrim( hRemision[ "estatus" ] ) ) $ "C,X"
         RETURN .T.
      ENDIF
   ENDIF

   IF hRemision[ "vigente" ] != NIL
      IF Upper( AllTrim( hRemision[ "vigente" ] ) ) == "X"
         RETURN .T.
      ENDIF
   ENDIF

   // -------------------------------------------------------------------------
   // Identidad administrativa.
   //
   // NO usamos UUID porque la remisión no es CFDI.
   // -------------------------------------------------------------------------

   cClaveMovimiento := ;
      "REMISION|" + ;
      AppData:cIdCompany + "|" + ;
      cFolio

   // -------------------------------------------------------------------------
   // Protección contra duplicados.
   // -------------------------------------------------------------------------

   nExiste := AppData:oMySQLMain:QueryValue( ;
      AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT COUNT(*) " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE clave_movimiento = ?", ;
         cClaveMovimiento ) )

   IF nExiste == NIL
      nExiste := 0
   ENDIF

   IF nExiste > 0
      RETURN .T.
   ENDIF

   // -------------------------------------------------------------------------
   // Vencimiento.
   // -------------------------------------------------------------------------

   dFechaVencimiento := dFechaRemision + nDiasCredito

   // -------------------------------------------------------------------------
   // Crear CARGO.
   // -------------------------------------------------------------------------

   cSQL := ;
      "INSERT INTO mov_clientes_detalle (" + ;
      "clave_movimiento, " + ;
      "id_empresa, " + ;
      "id_cliente, " + ;
      "rfc_cliente, " + ;
      "nombre_cliente, " + ;
      "folio_factura, " + ;
      "uuid, " + ;
      "fecha_factura, " + ;
      "forma_pago, " + ;
      "dias_credito, " + ;
      "id_vendedor, " + ;
      "fecha_movimiento, " + ;
      "tipo_movimiento, " + ;
      "origen, " + ;
      "concepto, " + ;
      "fecha_vencimiento, " + ;
      "importe_cargo, " + ;
      "importe_abono, " + ;
      "saldo_documento, " + ;
      "id_pago, " + ;
      "uuid_pago, " + ;
      "num_parcialidad, " + ;
      "estatus, " + ;
      "subtotal, " + ;
      "descuento, " + ;
      "iva, " + ;
      "total" + ;
      ") VALUES (" + ;
      "?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, " + ;
      "?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?" + ;
      ")"

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      cSQL, ;
      cClaveMovimiento, ;          // clave_movimiento
      AppData:cIdCompany, ;        // id_empresa
      cIdCliente, ;                // id_cliente
      cRFC, ;                      // rfc_cliente
      cNombre, ;                   // nombre_cliente
      cFolio, ;                    // folio_factura
      "", ;                        // uuid
      dFechaRemision, ;            // fecha_factura
      "", ;                        // forma_pago
      nDiasCredito, ;              // dias_credito
      nIdVendedor, ;               // id_vendedor
      dFechaRemision, ;            // fecha_movimiento
      "CARGO", ;                   // tipo_movimiento
      "REMISION", ;                // origen
      "REMISION A CREDITO", ;      // concepto
      dFechaVencimiento, ;         // fecha_vencimiento
      nTotal, ;                    // importe_cargo
      0, ;                         // importe_abono
      nTotal, ;                    // saldo_documento
      NIL, ;                       // id_pago
      NIL, ;                       // uuid_pago
      0, ;                         // num_parcialidad
      "PENDIENTE", ;               // estatus
      nSubtotal, ;                 // subtotal
      nDescuento, ;                // descuento
      nIVA, ;                      // iva
      nTotal )                     // total

   IF ! AppData:oMySQLMain:Execute( cSQLQuery )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // Reconstruir maestro del cliente.
   // -------------------------------------------------------------------------

   IF ! ActualizarMaestroCxC( cIdCliente )
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD HabilitarAplicarNC( lEnabled ) CLASS TFormRemisiones

   LOCAL oButton

   DEFAULT lEnabled TO .F.

   FOR EACH oButton IN ::oToolBar:aItems

      IF ValType( oButton ) == "O" .AND. ;
         Upper( AllTrim( oButton:cText ) ) == "APLICAR NC"

         oButton:lEnabled := lEnabled
         EXIT

      ENDIF

   NEXT

RETURN NIL

//------------------------------------------------------------------------------
METHOD ActualizarMaestroCxC( cIdCliente ) CLASS TFormRemisiones

   LOCAL cSQLQuery       := ""
   LOCAL cIdEmpresa      := AppData:cIDCompany
   LOCAL cRFCCliente     := ""
   LOCAL cNombreCliente  := ""
   LOCAL dUltimaCompra   := Date()
   LOCAL nDiasCredito    := 0
   LOCAL nCargos         := 0
   LOCAL nAbonos         := 0
   LOCAL nSaldo          := 0
   LOCAL nSaldoVencido   := 0
   LOCAL nIdFila         := NIL
   LOCAL aDatos          := {}

   IF Empty( cIdCliente )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // Obtener datos del cliente desde el último documento disponible.
   // -------------------------------------------------------------------------
   cSQLQuery := AppData:oMySqlMain:BuildSQLSt( ;
      "SELECT " + ;
      "rfc_cliente," + ;
      "nom_cliente," + ;
      "fecha_remision," + ;
      "dias_credito " + ;
      "FROM remisiones_historico " + ;
      "WHERE id_empresa=? " + ;
      "AND id_cliente=? " + ;
      "ORDER BY fecha_remision DESC, folio_remision DESC " + ;
      "LIMIT 1", ;
      cIdEmpresa, ;
      cIdCliente )

   aDatos := AppData:oMySqlMain:QueryArrayHash( cSQLQuery )

   IF ValType( aDatos ) == "A" .AND. Len( aDatos ) > 0

      cRFCCliente := AllTrim( ;
         HB_HGetDef( aDatos[ 1 ], "rfc_cliente", "" ) )

      cNombreCliente := AllTrim( ;
         HB_HGetDef( aDatos[ 1 ], "nom_cliente", "" ) )

      dUltimaCompra := ;
         HB_HGetDef( aDatos[ 1 ], "fecha_remision", Date() )

      nDiasCredito := ;
         HB_HGetDef( aDatos[ 1 ], "dias_credito", 0 )

   ENDIF

   // -------------------------------------------------------------------------
   // CARGOS activos.
   // -------------------------------------------------------------------------
   cSQLQuery := AppData:oMySqlMain:BuildSQLSt( ;
      "SELECT COALESCE(SUM(importe_cargo),0) " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? " + ;
      "AND id_cliente=? " + ;
      "AND tipo_movimiento='CARGO' " + ;
      "AND estatus<>'CANCELADO'", ;
      cIdEmpresa, ;
      cIdCliente )

   nCargos := AppData:oMySqlMain:QueryValue( cSQLQuery )

   IF nCargos == NIL
      nCargos := 0
   ENDIF

   // -------------------------------------------------------------------------
   // ABONOS activos.
   //
   // Fundamental para cancelación de NC:
   // los ABONOS NC_REMISION con estatus CANCELADO permanecen como historial,
   // pero ya no afectan el saldo del cliente.
   // -------------------------------------------------------------------------
   cSQLQuery := AppData:oMySqlMain:BuildSQLSt( ;
      "SELECT COALESCE(SUM(importe_abono),0) " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? " + ;
      "AND id_cliente=? " + ;
      "AND tipo_movimiento='ABONO' " + ;
      "AND estatus<>'CANCELADO'", ;
      cIdEmpresa, ;
      cIdCliente )

   nAbonos := AppData:oMySqlMain:QueryValue( cSQLQuery )

   IF nAbonos == NIL
      nAbonos := 0
   ENDIF

   // -------------------------------------------------------------------------
   // Saldo general.
   // -------------------------------------------------------------------------
   nSaldo := nCargos - nAbonos

   // -------------------------------------------------------------------------
   // Saldo vencido: solamente CARGOS activos con saldo pendiente.
   // -------------------------------------------------------------------------
   cSQLQuery := AppData:oMySqlMain:BuildSQLSt( ;
      "SELECT COALESCE(SUM(saldo_documento),0) " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? " + ;
      "AND id_cliente=? " + ;
      "AND tipo_movimiento='CARGO' " + ;
      "AND estatus<>'CANCELADO' " + ;
      "AND saldo_documento>0 " + ;
      "AND fecha_vencimiento<?", ;
      cIdEmpresa, ;
      cIdCliente, ;
      Date() )

   nSaldoVencido := AppData:oMySqlMain:QueryValue( cSQLQuery )

   IF nSaldoVencido == NIL
      nSaldoVencido := 0
   ENDIF

   // -------------------------------------------------------------------------
   // Buscar cliente en maestro.
   // -------------------------------------------------------------------------
   cSQLQuery := AppData:oMySqlMain:BuildSQLSt( ;
      "SELECT id_fila " + ;
      "FROM mov_clientes_maestro " + ;
      "WHERE id_empresa=? " + ;
      "AND id_cliente=? " + ;
      "LIMIT 1", ;
      cIdEmpresa, ;
      cIdCliente )

   nIdFila := AppData:oMySqlMain:QueryValue( cSQLQuery )

   // -------------------------------------------------------------------------
   // Crear maestro si todavía no existe.
   // -------------------------------------------------------------------------
   IF nIdFila == NIL

      cSQLQuery := AppData:oMySqlMain:BuildSQLSt( ;
         "INSERT INTO mov_clientes_maestro (" + ;
         "id_empresa," + ;
         "id_cliente," + ;
         "rfc_cliente," + ;
         "nombre_cliente," + ;
         "ultima_compra," + ;
         "limite_credito," + ;
         "dias_credito," + ;
         "cargos," + ;
         "abonos," + ;
         "saldo," + ;
         "saldo_vencido," + ;
         "fecha_actualizacion" + ;
         ") VALUES (?,?,?,?,?,?,?,?,?,?,?,NOW())", ;
         cIdEmpresa, ;
         cIdCliente, ;
         cRFCCliente, ;
         cNombreCliente, ;
         dUltimaCompra, ;
         0, ;
         nDiasCredito, ;
         nCargos, ;
         nAbonos, ;
         nSaldo, ;
         nSaldoVencido )

   ELSE

      // ----------------------------------------------------------------------
      // Actualizar maestro existente.
      // ----------------------------------------------------------------------
      cSQLQuery := AppData:oMySqlMain:BuildSQLSt( ;
         "UPDATE mov_clientes_maestro SET " + ;
         "rfc_cliente=?," + ;
         "nombre_cliente=?," + ;
         "ultima_compra=?," + ;
         "dias_credito=?," + ;
         "cargos=?," + ;
         "abonos=?," + ;
         "saldo=?," + ;
         "saldo_vencido=?," + ;
         "fecha_actualizacion=NOW() " + ;
         "WHERE id_empresa=? " + ;
         "AND id_cliente=?", ;
         cRFCCliente, ;
         cNombreCliente, ;
         dUltimaCompra, ;
         nDiasCredito, ;
         nCargos, ;
         nAbonos, ;
         nSaldo, ;
         nSaldoVencido, ;
         cIdEmpresa, ;
         cIdCliente )

   ENDIF

RETURN AppData:oMySqlMain:Execute( cSQLQuery )

//------------------------------------------------------------------------------
METHOD AplicarRemision( lAlGuardar ) CLASS TFormRemisiones

   LOCAL cSQLQuery
   LOCAL cFolio          := ""
   LOCAL cTipoDocumento  := ""
   LOCAL cEstatus        := ""
   LOCAL cEstadoDocumento := ""
   LOCAL cCondiciones    := ""
   LOCAL cIdCliente      := ""
   LOCAL nExisteCargo    := 0
   LOCAL aLineas
   LOCAL cNomCliente     := ""
   LOCAL nTotalRem       := 0

   SesionBDLatin1()   // tras una reconexion automatica la sesion ya no es latin1

   // lAlGuardar: llamada al guardar la remision (GB_AceptarClick).
   lAlGuardar := HB_ISLOGICAL( lAlGuardar ) .AND. lAlGuardar

   // -------------------------------------------------------------------------
   // Validar selección.
   // -------------------------------------------------------------------------
   IF ::oSQLFacturas:RecCount() == 0
      AvisoGrande( ;
         "NO HAY UNA REMISIÓN SELECCIONADA.", ;
         "Aplicar Remisión" )
      RETURN NIL
   ENDIF

   IF ::oSQLFacturas:folio_remision != NIL
      cFolio := AllTrim( ::oSQLFacturas:folio_remision )
   ENDIF

   IF ::oSQLFacturas:tipo_comprobante != NIL
      cTipoDocumento := ;
         Upper( AllTrim( ::oSQLFacturas:tipo_comprobante ) )
   ENDIF

   IF ::oSQLFacturas:estatus_cxc != NIL
      cEstatus := Upper( AllTrim( ::oSQLFacturas:estatus_cxc ) )
   ENDIF

   IF ::oSQLFacturas:estatus != NIL
      cEstadoDocumento := Upper( AllTrim( ::oSQLFacturas:estatus ) )
   ENDIF

   IF ::oSQLFacturas:condiciones_pago != NIL
      cCondiciones := ;
         Upper( AllTrim( ::oSQLFacturas:condiciones_pago ) )
   ENDIF

   IF ::oSQLFacturas:id_cliente != NIL
      cIdCliente := AllTrim( ::oSQLFacturas:id_cliente )
   ENDIF

   IF Empty( cFolio )
      AvisoGrande( ;
         "NO FUE POSIBLE OBTENER EL FOLIO DE LA REMISIÓN.", ;
         "Aplicar Remisión" )
      RETURN NIL
   ENDIF

   // Al guardar solo se pregunta si esta PENDIENTE, a credito y vigente.
   // Si ya esta APLICADA no se pregunta: el cargo no se duplica.
   IF lAlGuardar
      IF cTipoDocumento == "NC" .OR. cEstatus != "PENDIENTE" .OR. ;
         cCondiciones != "CREDITO" .OR. Empty( cIdCliente ) .OR. ;
         cEstadoDocumento == "X" .OR. cEstadoDocumento == "C"
         RETURN NIL
      ENDIF
   ENDIF

   // -------------------------------------------------------------------------
   // Una NC solamente puede aplicarse desde "Aplicar Nota de Crédito".
   // -------------------------------------------------------------------------
   IF cTipoDocumento == "NC"
      AvisoGrande( ;
         "EL DOCUMENTO SELECCIONADO ES UNA NOTA DE CRÉDITO." + ;
         CRLF + CRLF + ;
         "Utilice la opción Aplicar Nota de Crédito.", ;
         "Aplicar Remisión" )
      RETURN NIL
   ENDIF

   // -------------------------------------------------------------------------
   // Validar estado.
   //
   // También aceptamos "P" por compatibilidad con remisiones históricas.
   // -------------------------------------------------------------------------
   IF cEstatus == "APLICADA"

      InfoGrande( ;
         "LA REMISIÓN " + cFolio + " YA SE ENCUENTRA APLICADA.", ;
         "Aplicar Remisión" )

      RETURN NIL

   ENDIF

   IF cEstadoDocumento == "X" .OR. cEstadoDocumento == "C" .OR. ;
      cEstatus == "CANCELADA"

      AvisoGrande( ;
         "LA REMISIÓN " + cFolio + " SE ENCUENTRA CANCELADA.", ;
         "Aplicar Remisión" )

      RETURN NIL

   ENDIF

   IF cEstatus != "PENDIENTE"

      AvisoGrande( ;
         "LA REMISIÓN NO SE ENCUENTRA PENDIENTE." + ;
         CRLF + CRLF + ;
         "Estatus actual: " + cEstatus, ;
         "Aplicar Remisión" )

      RETURN NIL

   ENDIF

   // -------------------------------------------------------------------------
   // Solamente las remisiones a crédito generan CxC.
   // -------------------------------------------------------------------------
   IF cCondiciones != "CREDITO"

      AvisoGrande( ;
         "LA REMISIÓN " + cFolio + " NO ES A CRÉDITO." + ;
         CRLF + CRLF + ;
         "Solamente las remisiones a crédito pueden aplicarse a CxC.", ;
         "Aplicar Remisión" )

      RETURN NIL

   ENDIF

   IF Empty( cIdCliente )

      AvisoGrande( ;
         "LA REMISIÓN NO TIENE UN CLIENTE VÁLIDO.", ;
         "Aplicar Remisión" )

      RETURN NIL

   ENDIF

   // Control de credito en BLOQUEO: sin autorizacion no se genera el cargo en CxC.
   IF ! ControlCreditoDocumento( "REMISION", cFolio, ::oSQLFacturas:fecha_remision, cIdCliente, ;
                                 AllTrim( hb_ValToStr( ::oSQLFacturas:rfc_cliente ) ), ;
                                 ::oSQLFacturas:total, .T. )
      RETURN NIL
   ENDIF

   // -------------------------------------------------------------------------
   // Confirmación.
   // -------------------------------------------------------------------------
   cNomCliente := RemCxCTexto( ::oSQLFacturas:nom_cliente )
   nTotalRem   := Rem_Num( ::oSQLFacturas:total )

   aLineas := { { "Remisión", cFolio, "V" }, ;
                { "Cliente", cNomCliente, "V" }, ;
                { "Fecha", ::oSQLFacturas:fecha_remision }, ;
                { "Importe a crédito", nTotalRem, .T. }, ;
                "", ;
                "Se generará el cargo en Cuentas por Cobrar." }
   IF lAlGuardar
      AAdd( aLineas, "Si la deja pendiente, puede aplicarla después con Aplicar a CxC > Aplicar remisión." )
   ENDIF

   IF ! ConfirmarAccion( IIF( lAlGuardar, "¿Aplicar la remisión a Cuentas por Cobrar ahora?", ;
                                          "Aplicar remisión a Cuentas por Cobrar" ), ;
                         aLineas, "Aplicar a CxC", IIF( lAlGuardar, "Dejar pendiente", "Regresar" ) )

      RETURN NIL

   ENDIF

   // -------------------------------------------------------------------------
   // Guardar folio seleccionado para GenerarCargoCxC().
   //
   // Actualmente GenerarCargoCxC() obtiene la Remisión utilizando
   // xFolio_Global.
   // -------------------------------------------------------------------------
   xFolio_Global := cFolio

   // -------------------------------------------------------------------------
   // Revisar si el CARGO ya existe.
   //
   // Esto es importante para las remisiones de noviembre recuperadas
   // mediante el script de integración.
   // -------------------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COUNT(*) " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? " + ;
      "AND folio_factura=? " + ;
      "AND tipo_movimiento='CARGO' " + ;
      "AND origen='REMISION' " + ;
      "AND estatus<>'CANCELADO'", ;
      AppData:cIDCompany, ;
      cFolio )

   nExisteCargo := AppData:oMySQLMain:QueryValue( cSQLQuery )

   IF nExisteCargo == NIL
      nExisteCargo := 0
   ENDIF

   // -------------------------------------------------------------------------
   // Si todavía no existe, generar el CARGO.
   // -------------------------------------------------------------------------
   IF nExisteCargo == 0

      IF ! ::GenerarCargoCxC()

         AvisoGrande( ;
            "NO FUE POSIBLE GENERAR EL CARGO DE LA REMISIÓN " + ;
            cFolio + "." + ;
            CRLF + CRLF + ;
            AppData:oMySQLMain:cLastError, ;
            "Aplicar Remisión" )

         RETURN NIL

      ENDIF

   ELSE

      // ----------------------------------------------------------------------
      // El CARGO ya existía, por ejemplo por el script de recuperación.
      // Reconstruimos el maestro antes de marcar la Remisión como aplicada.
      // ----------------------------------------------------------------------
      IF ! ActualizarMaestroCxC( cIdCliente )

         AvisoGrande( ;
            "EL CARGO DE LA REMISIÓN YA EXISTE, PERO NO FUE POSIBLE " + ;
            "ACTUALIZAR EL MAESTRO DE CxC." + ;
            CRLF + CRLF + ;
            AppData:oMySQLMain:cLastError, ;
            "Aplicar Remisión" )

         RETURN NIL

      ENDIF

   ENDIF

   // GenerarCargoCxC no crea el cargo si la remision no tiene dias de credito:
   // sin cargo no se marca APLICADA.
   IF Rem_Num( AppData:oMySQLMain:QueryValue( cSQLQuery ) ) == 0
      AvisoGrande( "LA REMISIÓN " + cFolio + " NO GENERÓ CARGO EN CxC." + ;
               CRLF + CRLF + ;
               "Revise que tenga días de crédito mayores a 0.", ;
               "Aplicar Remisión" )
      RETURN NIL
   ENDIF

   // -------------------------------------------------------------------------
   // El CARGO existe correctamente.
   // La Remisión pasa de PENDIENTE -> APLICADA.
   // -------------------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "UPDATE remisiones_historico " + ;
      "SET estatus_cxc='APLICADA' " + ;
      "WHERE id_empresa=? " + ;
      "AND folio_remision=? " + ;
      "AND (tipo_comprobante IS NULL OR tipo_comprobante<>'NC') " + ;
      "AND estatus_cxc='PENDIENTE'", ;
      AppData:cIDCompany, ;
      cFolio )

   IF ! AppData:oMySQLMain:Execute( cSQLQuery )

      AvisoGrande( ;
         "EL CARGO FUE GENERADO, PERO NO FUE POSIBLE MARCAR " + ;
         "LA REMISIÓN COMO APLICADA." + ;
         CRLF + CRLF + ;
         AppData:oMySQLMain:cLastError, ;
         "Aplicar Remisión" )

      RETURN NIL

   ENDIF

   // -------------------------------------------------------------------------
   // Refrescar interfaz.
   // -------------------------------------------------------------------------
   ::oSQLFacturas:Refresh()
   ::oBrwFacturas:Refresh()

   ResultadoAccion( "Remisión aplicada a Cuentas por Cobrar", ;
                    { { "Remisión", cFolio, "V" }, ;
                      { "Cliente", cNomCliente, "V" }, ;
                      { "Cargo registrado", nTotalRem, .T. } } )

RETURN NIL


//------------------------------------------------------------------------------
METHOD AplicarNotaCredito() CLASS TFormRemisiones

   ::BtnAplicarNC( NIL )

RETURN NIL
//------------------------------------------------------------------------------
STATIC FUNCTION RemCxCTexto( xValor )

   IF ValType( xValor ) == "C"
      RETURN AllTrim( xValor )
   ENDIF

RETURN ""

//------------------------------------------------------------------------------
METHOD ToolBarItem20Click( oSender ) CLASS TFormRemisiones

RETURN Nil

//------------------------------------------------------------------------------

//------------------------------------------------------------------------------
// LISTA DE REMISIONES CON FILTROS (paso 1 del redisenio; antes pestanas por mes)
//
// La consulta trae solo el periodo filtrado (indice id_empresa + fecha_remision,
// paso 21 de ModEstructuraBD). Estado de una remision (no NC):
//   CANCELADA  estatus X/C, vigente X o estatus_cxc CANCELADA
//   FACTURADA  folio_factura_rel con valor (lo llenara "Facturar", etapa 2)
//   VENCIDA    sin facturar y fecha_vigencia (caducidad) anterior a hoy
//   PENDIENTE  sin facturar y caducidad hoy o despues (o sin caducidad)
// Las NC se ven solo con "Todas", con su estado (NC PENDIENTE/APLICADA/CANCELADA).
//------------------------------------------------------------------------------
METHOD PrepararFiltros() CLASS TFormRemisiones

   LOCAL aEmp, hEmp, cClave, cNombre, oItem

   // Vendedores (una consulta al abrir).
   ::aVendedores := { { "", "Todos" } }
   ::hVendedores := { => }
   aEmp := AppData:oMySQLMain:QueryArrayHash( ;
              "SELECT id_empleado, nombre_empleado FROM cat_empleados ORDER BY nombre_empleado" )
   IF HB_ISARRAY( aEmp )
      FOR EACH hEmp IN aEmp
         cClave  := Rem_ClaveVendedor( HB_HGetDef( hEmp, "id_empleado", "" ) )
         cNombre := RemCxCTexto( HB_HGetDef( hEmp, "nombre_empleado", "" ) )
         IF ! Empty( cClave ) .AND. ! HB_HHasKey( ::hVendedores, cClave )
            ::hVendedores[ cClave ] := cNombre
            AAdd( ::aVendedores, { cClave, cNombre } )
         ENDIF
      NEXT
   ENDIF
   ::oCbxVendedor:aItems := {}
   AEval( ::aVendedores, {| a | ::oCbxVendedor:AddItem( a[ 2 ] ) } )
   ::oCbxVendedor:nIndex := 1

   ::oCbxEstado:nIndex := 1

   // Eventos (bloques de codigo: los controles estan en el .xfm sin eventos).
   ::oBtnHoy:OnClick    := {|| ::PeriodoClick( 1 ) }
   ::oBtnTres:OnClick   := {|| ::PeriodoClick( 2 ) }
   ::oBtnSiete:OnClick  := {|| ::PeriodoClick( 3 ) }
   ::oBtnMes:OnClick    := {|| ::PeriodoClick( 4 ) }
   ::oBtnMesAnt:OnClick := {|| ::PeriodoClick( 5 ) }
   ::oBtnRango:OnClick  := {|| ::PeriodoClick( 6 ) }
   ::oBtnBuscar:OnClick := {|| ::CargarRemisiones() }
   ::oCbxEstado:OnChange   := {|| IIF( ::lCargando, NIL, ::CargarRemisiones() ) }
   // Tarjetas: clic en cualquier parte filtra por ese estado.
   ::oSH_RemPeriodo:OnClick  := {|| ::TarjetaClick( 1 ) }
   ::oLB_RemPeriodoT:OnClick := {|| ::TarjetaClick( 1 ) }
   ::oLB_RemPeriodo:OnClick  := {|| ::TarjetaClick( 1 ) }
   ::oSH_RemPend:OnClick     := {|| ::TarjetaClick( 2 ) }
   ::oLB_RemPendT:OnClick    := {|| ::TarjetaClick( 2 ) }
   ::oLB_RemPend:OnClick     := {|| ::TarjetaClick( 2 ) }
   ::oSH_RemVenc:OnClick     := {|| ::TarjetaClick( 4 ) }
   ::oLB_RemVencT:OnClick    := {|| ::TarjetaClick( 4 ) }
   ::oLB_RemVenc:OnClick     := {|| ::TarjetaClick( 4 ) }
   ::oSH_RemFact:OnClick     := {|| ::TarjetaClick( 3 ) }
   ::oLB_RemFactT:OnClick    := {|| ::TarjetaClick( 3 ) }
   ::oLB_RemFact:OnClick     := {|| ::TarjetaClick( 3 ) }
   ::oSH_RemPeriodo:oCursor  := IDC_HAND
   ::oSH_RemPend:oCursor     := IDC_HAND
   ::oSH_RemVenc:oCursor     := IDC_HAND
   ::oSH_RemFact:oCursor     := IDC_HAND

   // Resumen (tarjetas e importe) oculto si la empresa lo pide (MOEL). Se ve
   // con "Ver resumen" y contrasena; se oculta al cerrar la ventana o tras
   // 10 minutos sin usar teclado ni raton.
   ::lOcultarResumen := Rem_OcultarResumen()
   IF ::lOcultarResumen
      // En la barra de botones, despues de "Mas" (alineado como los demas).
      WITH OBJECT ::oBtnVerResumen := TGlassBtn():New( ::oBV_Botones )
         :SetBounds( ::oBtnMas:nLeft + ::oBtnMas:nWidth + 4, 2, 130, 36 )
         :cText := "Ver resumen"
         :nAlign := alLEFT
         :nAlignMarginLeft := 4
         :nAlignMarginTop := 2
         :nAlignMarginBottom := 2
         :lParentFont := .F.
         :oFont := TFont():Create( "Segoe UI Semibold", 10, 0, 400 )
         :nClrPane := 0x48848A
         :nClrText := clBlack
         :nClrInnerBorder := 0x48848A
         :nClrShine := 0xD8E8E9
         :OnClick := {|| ::BtnVerResumenClick() }
         :Create()
      END
      WITH OBJECT ::oTimerResumen := TTimer():New( Self )
         :nInterval := 30000
         :OnTimer := {|| ::RevisarResumen() }
         :Create()
      END
   ENDIF
   ::MostrarResumen( ! ::lOcultarResumen )

   // Periodo Del/Al: boton "Aplicar" junto a la fecha final y Enter en las
   // fechas (antes habia que usar la lupa de Buscar).
   // Posicion fija (sin nAlign): con alineacion automatica no aparecia en esta
   // linea. La etiqueta "Del ... al" (alCLIENT) se recorre para dejarle lugar.
   ::oLB_Resumen:nAlignMarginLeft := ::oLB_Resumen:nAlignMarginLeft + 92
   WITH OBJECT TGlassBtn():New( ::oBV_Periodo )
      :SetBounds( ::oDE_Hasta:nLeft + ::oDE_Hasta:nWidth + 10, 1, 80, 34 )
      :cText := "Filtrar"
      :lParentFont := .F.
      :oFont := TFont():Create( "Segoe UI Semibold", 10, 0, 400 )
      :nClrPane := 0x48848A
      :nClrText := clBlack
      :nClrInnerBorder := 0x48848A
      :nClrShine := 0xD8E8E9
      :OnClick := {|| ::AplicarRango() }
      :Create()
   END
   ::oDE_Desde:OnKeyDown := {| o, nKey | IIF( nKey == VK_RETURN, ::AplicarRango(), NIL ) }
   ::oDE_Hasta:OnKeyDown := {| o, nKey | IIF( nKey == VK_RETURN, ::AplicarRango(), NIL ) }

   ::CrearTotalesRem()

   // Cancelar remision: deshabilitado por ahora (se rehace en la Etapa 2).
   FOR EACH oItem IN ::oToolBar:aItems
      IF HB_ISOBJECT( oItem ) .AND. Upper( AllTrim( hb_ValToStr( oItem:cText ) ) ) == "CANCELAR"
         oItem:lEnabled := .F.
      ENDIF
   NEXT
   ::oCbxVendedor:OnChange := {|| IIF( ::lCargando, NIL, ::CargarRemisiones() ) }
   ::oED_Buscar:OnKeyDown  := {| o, nKey | IIF( nKey == VK_RETURN, ::CargarRemisiones(), ;
                                            IIF( nKey == VK_F2, ( ::AddFactura(), 0 ), NIL ) ) }

   // Ultimos 7 dias.
   ::nPeriodo := 3
   ::oDE_Hasta:Value := Date()
   ::oDE_Desde:Value := Date() - 6
   ::ResaltarPeriodo()

RETURN Nil

//------------------------------------------------------------------------------
// Boton de periodo: pone las fechas y recarga. "Rango" solo pasa el foco a las
// fechas; se carga con el boton Buscar.
//------------------------------------------------------------------------------
METHOD PeriodoClick( nPeriodo ) CLASS TFormRemisiones

   LOCAL dHoy := Date()

   ::nPeriodo := nPeriodo

   DO CASE
   CASE nPeriodo == 1
      ::oDE_Desde:Value := dHoy
      ::oDE_Hasta:Value := dHoy
   CASE nPeriodo == 2
      ::oDE_Desde:Value := dHoy - 2
      ::oDE_Hasta:Value := dHoy
   CASE nPeriodo == 3
      ::oDE_Desde:Value := dHoy - 6
      ::oDE_Hasta:Value := dHoy
   CASE nPeriodo == 4
      ::oDE_Desde:Value := BoM( dHoy )
      ::oDE_Hasta:Value := EoM( dHoy )
   CASE nPeriodo == 5
      ::oDE_Desde:Value := BoM( BoM( dHoy ) - 1 )
      ::oDE_Hasta:Value := EoM( BoM( dHoy ) - 1 )
   ENDCASE

   ::ResaltarPeriodo()

   IF nPeriodo == 6
      ::oDE_Desde:SetFocus()
      RETURN Nil
   ENDIF

   ::CargarRemisiones()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ResaltarPeriodo() CLASS TFormRemisiones

   LOCAL aBtn := { ::oBtnHoy, ::oBtnTres, ::oBtnSiete, ::oBtnMes, ::oBtnMesAnt, ::oBtnRango }
   LOCAL n

   FOR n := 1 TO Len( aBtn )
      IF n == ::nPeriodo
         aBtn[ n ]:nClrPane        := 0x0080FF
         aBtn[ n ]:nClrInnerBorder := 0x0060D0
         aBtn[ n ]:nClrShine       := 0xB0D8FF
         aBtn[ n ]:nClrText        := clWhite
      ELSE
         aBtn[ n ]:nClrPane        := 0x48848A
         aBtn[ n ]:nClrInnerBorder := 0x48848A
         aBtn[ n ]:nClrShine       := 0xD8E8E9
         aBtn[ n ]:nClrText        := clBlack
      ENDIF
      aBtn[ n ]:Refresh()
   NEXT

RETURN Nil

//------------------------------------------------------------------------------
// WHERE de la lista: empresa, periodo, vendedor, busqueda y (si lConEstado) el
// estado del combo. Las tarjetas (paso 2) lo usaran sin el estado.
//------------------------------------------------------------------------------
METHOD FiltroRemisiones( lConEstado ) CLASS TFormRemisiones

   LOCAL cWhere, dDesde, dHasta, dTmp, nVend, cClave, cBuscar, cLike, cVendUsuario, cFolio

   DEFAULT lConEstado TO .T.

   // Busqueda por folio (MOEL 2026-12-14): solo numeros (35678) o B y numeros se
   // buscan como el folio B00035678 en TODAS las fechas, sin el estado ni el
   // vendedor de los combos. Antes solo dentro del periodo (7 dias) y la remision
   // de otra fecha no aparecia. El vendedor con PIN sigue viendo solo las suyas.
   // El folio del ticket de SIA (folio_venta) ya no entra en la busqueda: solo
   // datos de la remision (2026-12-20).
   cFolio := Rem_FolioBuscado( ::oED_Buscar:Value )
   IF ! Empty( cFolio )
      cWhere := AppData:oMySQLMain:BuildSQLSt( "master.id_empresa=?" + ;
                   " AND master.folio_remision=?", ;
                   AppData:cIDCompany, cFolio )
      cVendUsuario := Rem_VendedorDelUsuario()
      IF ! Empty( cVendUsuario )
         cWhere += AppData:oMySQLMain:BuildSQLSt( " AND TRIM(master.id_vendedor) IN (?,?)", ;
                      cVendUsuario, hb_NToS( Val( cVendUsuario ) ) )
      ENDIF
      RETURN cWhere
   ENDIF

   dDesde := ::oDE_Desde:Value
   dHasta := ::oDE_Hasta:Value
   IF Empty( dDesde )
      dDesde := Date()
   ENDIF
   IF Empty( dHasta )
      dHasta := dDesde
   ENDIF
   IF dDesde > dHasta
      dTmp   := dDesde            // intercambiar
      dDesde := dHasta
      dHasta := dTmp
   ENDIF

   cWhere := "master.id_empresa='" + AppData:cIDCompany + "'" + ;
             " AND master.fecha_remision>='" + Rem_FechaSQL( dDesde ) + "'" + ;
             " AND master.fecha_remision<='" + Rem_FechaSQL( dHasta ) + "'"

   // Encabezados vacios que deja "Nuevo" (total 0, sin cliente ni partidas; 30 en
   // la copia de MOEL, 2026-12-10): no se muestran ni cuentan en las tarjetas.
   cWhere += " AND NOT ( COALESCE(master.total,0)=0" + ;
             " AND COALESCE(TRIM(master.id_cliente),'')=''" + ;
             " AND COALESCE(TRIM(master.rfc_cliente),'')='' )"

   IF lConEstado .AND. ::oCbxEstado:nIndex >= 2 .AND. ::oCbxEstado:nIndex <= 6
      cWhere += " AND " + Rem_CondEstado( ::oCbxEstado:nIndex )
   ENDIF

   // Vendedor: la clave puede estar guardada con o sin ceros (00005 / 5).
   nVend := ::oCbxVendedor:nIndex
   IF nVend > 1 .AND. nVend <= Len( ::aVendedores )
      cClave := ::aVendedores[ nVend, 1 ]
      cWhere += AppData:oMySQLMain:BuildSQLSt( " AND TRIM(master.id_vendedor) IN (?,?)", ;
                   cClave, hb_NToS( Val( cClave ) ) )
   ENDIF

   // Etapa 2 (PIN/roles): el vendedor solo ve sus remisiones, sin importar el combo.
   cVendUsuario := Rem_VendedorDelUsuario()
   IF ! Empty( cVendUsuario )
      cWhere += AppData:oMySQLMain:BuildSQLSt( " AND TRIM(master.id_vendedor) IN (?,?)", ;
                   cVendUsuario, hb_NToS( Val( cVendUsuario ) ) )
   ENDIF

   cBuscar := AllTrim( hb_ValToStr( ::oED_Buscar:Value ) )
   IF ! Empty( cBuscar ) .AND. !( cBuscar == "NIL" )
      cLike  := "%" + cBuscar + "%"
      cWhere += AppData:oMySQLMain:BuildSQLSt( ;
                   " AND ( master.nom_cliente LIKE ? OR master.rfc_cliente LIKE ? " + ;
                   "OR master.folio_remision LIKE ? )", ;
                   cLike, cLike, cLike )
   ENDIF

RETURN cWhere

//------------------------------------------------------------------------------
// Carga la lista con los filtros. Una consulta; la mas reciente arriba.
//------------------------------------------------------------------------------
METHOD CargarRemisiones() CLASS TFormRemisiones

   LOCAL cSQL, dDesde, dHasta, nRecs, nImporte, cFolio

   // cxc_cargos / cxc_saldo: cargo de la remision en CxC (columna CxC).
   // Los cargos de remisiones se agrupan UNA vez y se unen por folio. Antes eran
   // dos subconsultas por renglon con CONVERT sobre la columna de CxC (sin
   // indice): con rangos grandes la pantalla se congelaba unos segundos.
   cSQL := "SELECT master.*,catclien.*, " + ;
           "COALESCE(cxr.cxc_cargos,0) AS cxc_cargos, COALESCE(cxr.cxc_saldo,0) AS cxc_saldo " + ;
           "FROM remisiones_historico AS master " + ;
           "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente " + ;
           "LEFT JOIN ( SELECT CONVERT(cx.folio_factura USING utf8mb4) AS folio_cxc, " + ;
                       "COUNT(*) AS cxc_cargos, COALESCE(SUM(cx.saldo_documento),0) AS cxc_saldo " + ;
                       "FROM mov_clientes_detalle cx " + ;
                       "WHERE cx.id_empresa='" + AppData:cIDCompany + "' " + ;
                       "AND cx.tipo_movimiento='CARGO' AND cx.origen='REMISION' " + ;
                       "AND COALESCE(cx.estatus,'')<>'CANCELADO' " + ;
                       "GROUP BY CONVERT(cx.folio_factura USING utf8mb4) ) cxr " + ;
           "ON cxr.folio_cxc = CONVERT(master.folio_remision USING utf8mb4)" + ;
           " WHERE " + ::FiltroRemisiones( .T. ) + ;
           " ORDER BY master.fecha_remision, master.folio_remision"   // ascendente (pedido 2026-12-09)

   ::oTimerCount:Stop()

   // Cerrar ANTES de oDataSource (si no, se reabre con la consulta anterior).
   WITH OBJECT ::oSQLFacturas
      :Close()
      :oDataSource := AppData:oMySQLMain
      :cSelect     := cSQL
      :lOpen       := .T.
      IF ! :lOpen
         AvisoGrande( "No es posible abrir las remisiones." + CRLF + hb_ValToStr( :cLastError ), ;
                  "Remisiones" )
         RETURN .F.
      ENDIF
      :GoTop()
   END WITH

   dDesde := Min( ::oDE_Desde:Value, ::oDE_Hasta:Value )
   dHasta := Max( ::oDE_Desde:Value, ::oDE_Hasta:Value )
   nRecs  := ::oSQLFacturas:RecCount()
   // Busqueda por folio: no usa el periodo (FiltroRemisiones), la linea lo dice.
   cFolio := Rem_FolioBuscado( ::oED_Buscar:Value )
   IF ! Empty( cFolio )
      ::cLineaResumen := "Folio " + cFolio + " · todas las fechas" + ;
                         " · " + hb_NToS( nRecs ) + IIF( nRecs == 1, " remisión", " remisiones" )
   ELSE
      ::cLineaResumen := "Del " + Rem_FechaCorta( dDesde ) + " al " + Rem_FechaCorta( dHasta ) + ;
                         " · " + hb_NToS( nRecs ) + IIF( nRecs == 1, " remisión", " remisiones" )
   ENDIF

   // Tarjetas (una consulta) e importe de lo que muestra la lista; el importe
   // solo con el resumen a la vista (MostrarResumen arma la linea).
   nImporte := ::CargarTarjetas()
   ::nImporteLista := nImporte
   ::MostrarResumen( ::lResumenVisible )

   ::oBrwFacturas:Refresh()
   ::oTimerCount:Enable()

RETURN .T.

//------------------------------------------------------------------------------
METHOD BrwRemVendedorGetData( oSender, Value, nImage ) CLASS TFormRemisiones

   LOCAL cClave := Rem_ClaveVendedor( ::oSQLFacturas:id_vendedor )

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( nImage )

   Value := IIF( Empty( cClave ), "", HB_HGetDef( ::hVendedores, cClave, cClave ) )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwRemCondicionesGetData( oSender, Value, nImage ) CLASS TFormRemisiones

   LOCAL nDias

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( nImage )

   IF Upper( RemCxCTexto( ::oSQLFacturas:condiciones_pago ) ) == "CREDITO"
      nDias := ::oSQLFacturas:dias_credito
      nDias := IIF( HB_ISNUMERIC( nDias ), nDias, Val( RemCxCTexto( nDias ) ) )
      Value := "CRÉDITO " + hb_NToS( Int( nDias ) ) + " días"
   ELSE
      Value := "CONTADO"
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Dias para la caducidad: solo en remisiones pendientes o vencidas (negativo).
//------------------------------------------------------------------------------
METHOD BrwRemDiasGetData( oSender, Value, nImage ) CLASS TFormRemisiones

   LOCAL cEstado := Rem_EstadoRemision( ::oSQLFacturas )
   LOCAL dCad    := ::oSQLFacturas:fecha_vigencia

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( nImage )

   IF ( cEstado == "PENDIENTE" .OR. cEstado == "VENCIDA" ) .AND. HB_ISDATE( dCad ) .AND. ! Empty( dCad )
      Value := hb_NToS( dCad - Date() )
   ELSE
      Value := ""
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Columna CxC: si la remision esta en Cuentas por Cobrar y cuanto debe.
//   SIN APLICAR  a credito, vigente, sin facturar y sin cargo en CxC
//   saldo        tiene cargo con saldo
//   LIQUIDADA    cargo en 0
//   REVISAR      mas de un cargo activo
//   (vacio)      contado, NC o cancelada
// cxc_cargos y cxc_saldo vienen de la consulta de la lista (CargarRemisiones).
//------------------------------------------------------------------------------
METHOD BrwRemCxCGetData( oSender, Value, nImage ) CLASS TFormRemisiones

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( nImage )

   Value := Rem_TextoCxC( ::oSQLFacturas )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwRemCxCDrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormRemisiones

   LOCAL cValor := Upper( AllTrim( hb_ValToStr( cText ) ) )

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( lHighLite )
   HB_SYMBOL_UNUSED( hDC )
   HB_SYMBOL_UNUSED( aRect )

   DO CASE
   CASE cValor == "SIN APLICAR"
      nClrText := RGB( 150, 70, 0 )
      nClrPane := RGB( 255, 215, 170 )
   CASE cValor == "LIQUIDADA"
      nClrText := RGB( 20, 100, 45 )
      nClrPane := RGB( 205, 240, 210 )
   CASE cValor == "REVISAR"
      nClrText := RGB( 150, 20, 20 )
      nClrPane := RGB( 250, 210, 210 )
   CASE ! Empty( cValor )
      // Saldo en gris: es lo que falta cobrar, no el importe de la remision.
      nClrText := RGB( 128, 128, 128 )
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
STATIC FUNCTION Rem_TextoCxC( oDS )

   LOCAL cEstado, nCargos, nSaldo, oErr

   cEstado := Rem_EstadoRemision( oDS )
   IF cEstado == "CANCELADA" .OR. Left( cEstado, 2 ) == "NC"
      RETURN ""
   ENDIF

   // ModFiltraFacturas (filtro viejo) abre la lista sin estos campos.
   TRY
      nCargos := Rem_Num( oDS:cxc_cargos )
      nSaldo  := Rem_Num( oDS:cxc_saldo )
   CATCH oErr
      HB_SYMBOL_UNUSED( oErr )
      RETURN ""
   END TRY

   DO CASE
   CASE nCargos > 1
      RETURN "REVISAR"
   CASE nCargos == 1
      IF nSaldo < 0.01
         RETURN "LIQUIDADA"
      ENDIF
      RETURN AllTrim( Transform( nSaldo, "999,999,999.99" ) )
   CASE Upper( RemCxCTexto( oDS:condiciones_pago ) ) == "CREDITO" .AND. cEstado != "FACTURADA"
      RETURN "SIN APLICAR"
   ENDCASE

RETURN ""

//------------------------------------------------------------------------------
// FROM/WHERE del cargo activo en CxC de la remision master (subconsultas de la
// lista, de la columna CxC y del filtro "Sin aplicar a CxC"). CONVERT: las dos
// tablas pueden tener distinta collation.
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_SQLCargoCxC()
RETURN "FROM mov_clientes_detalle cx " + ;
       "WHERE cx.id_empresa='" + AppData:cIDCompany + "' " + ;
       "AND CONVERT(cx.folio_factura USING utf8mb4)=CONVERT(master.folio_remision USING utf8mb4) " + ;
       "AND cx.tipo_movimiento='CARGO' AND cx.origen='REMISION' " + ;
       "AND COALESCE(cx.estatus,'')<>'CANCELADO'"
//------------------------------------------------------------------------------
METHOD BrwRemEstadoGetData( oSender, Value, nImage ) CLASS TFormRemisiones

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( nImage )

   Value := Rem_EstadoRemision( ::oSQLFacturas )

RETURN Nil

//------------------------------------------------------------------------------
// Color del estado: PENDIENTE ambar, FACTURADA verde, VENCIDA rojo, CANCELADA gris.
//------------------------------------------------------------------------------
METHOD BrwRemEstadoDrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormRemisiones

   LOCAL cEstado := Upper( AllTrim( hb_ValToStr( cText ) ) )

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( lHighLite )
   HB_SYMBOL_UNUSED( hDC )
   HB_SYMBOL_UNUSED( aRect )

   DO CASE
   CASE "CANCELADA" $ cEstado
      nClrText := RGB( 110, 110, 110 )
      nClrPane := RGB( 225, 225, 225 )
   CASE "VENCIDA" $ cEstado
      nClrText := RGB( 150, 20, 20 )
      nClrPane := RGB( 250, 210, 210 )
   CASE "FACTURADA" $ cEstado .OR. "APLICADA" $ cEstado .OR. "PAGADA" $ cEstado
      nClrText := RGB( 20, 100, 45 )
      nClrPane := RGB( 205, 240, 210 )
   CASE "PENDIENTE" $ cEstado
      nClrText := RGB( 135, 85, 0 )
      nClrPane := RGB( 255, 230, 170 )
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
// Estado de la remision del registro actual (ver la regla arriba de PrepararFiltros).
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_EstadoRemision( oDS )

   LOCAL cTipo, cEstatus, cCxC, cVigente, cFactura, dCad

   cTipo    := Upper( RemCxCTexto( oDS:tipo_comprobante ) )
   cEstatus := Upper( RemCxCTexto( oDS:estatus ) )

   IF cTipo == "NC"
      IF Empty( cEstatus )
         RETURN "NC"
      ENDIF
      RETURN "NC " + cEstatus
   ENDIF

   cCxC     := Upper( RemCxCTexto( oDS:estatus_cxc ) )
   cVigente := Upper( RemCxCTexto( oDS:vigente ) )
   cFactura := RemCxCTexto( oDS:folio_factura_rel )
   dCad     := oDS:fecha_vigencia

   DO CASE
   CASE cEstatus == "X" .OR. cEstatus == "C" .OR. cVigente == "X" .OR. cCxC == "CANCELADA"
      RETURN "CANCELADA"
   CASE ! Empty( cFactura )
      RETURN "FACTURADA"
   CASE HB_ISDATE( dCad ) .AND. ! Empty( dCad ) .AND. dCad < Date()
      // Liquidada en CxC: ya no esta vencida (MOEL 2026-12-14, B00028583).
      IF Rem_LiquidadaCxC( oDS )
         RETURN "PAGADA"
      ENDIF
      RETURN "VENCIDA"
   ENDCASE

RETURN "PENDIENTE"

//------------------------------------------------------------------------------
// .T. si la remision tiene un solo cargo activo en CxC y esta en 0 (columna CxC
// LIQUIDADA). cxc_cargos y cxc_saldo vienen de la consulta de la lista.
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_LiquidadaCxC( oDS )

   LOCAL lLiquidada := .F., oErr

   // ModFiltraFacturas (filtro viejo) abre la lista sin estos campos.
   TRY
      lLiquidada := Rem_Num( oDS:cxc_cargos ) == 1 .AND. Rem_Num( oDS:cxc_saldo ) < 0.01
   CATCH oErr
      HB_SYMBOL_UNUSED( oErr )
   END TRY

RETURN lLiquidada

//------------------------------------------------------------------------------
// Folio de remision a partir de lo que se escribe en Buscar: solo numeros
// (35678) o B y numeros (b35678, B00035678) -> "B00035678" ("B" + 8 digitos,
// como se graba). Cualquier otro texto (nombre, RFC) -> "".
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_FolioBuscado( xTexto )
   LOCAL c, n

   IF ! HB_ISCHAR( xTexto )
      RETURN ""
   ENDIF
   c := Upper( AllTrim( xTexto ) )
   IF Left( c, 1 ) == "B"
      c := SubStr( c, 2 )
   ENDIF
   IF Empty( c ) .OR. Len( c ) > 8
      RETURN ""
   ENDIF
   FOR n := 1 TO Len( c )
      IF ! IsDigit( SubStr( c, n, 1 ) )
         RETURN ""
      ENDIF
   NEXT
   IF Val( c ) == 0
      RETURN ""
   ENDIF

RETURN "B" + StrZero( Val( c ), 8 )

//------------------------------------------------------------------------------
STATIC FUNCTION Rem_FechaSQL( d )
RETURN StrZero( Year( d ), 4 ) + "-" + StrZero( Month( d ), 2 ) + "-" + StrZero( Day( d ), 2 )

//------------------------------------------------------------------------------
STATIC FUNCTION Rem_FechaCorta( d )
   IF ! HB_ISDATE( d ) .OR. Empty( d )
      RETURN ""
   ENDIF
RETURN StrZero( Day( d ), 2 ) + "/" + StrZero( Month( d ), 2 )

//------------------------------------------------------------------------------
// Tarjetas del periodo (mismos filtros de periodo, vendedor y busqueda; sin el
// estado): cantidad e importe de Remisiones del periodo (sin canceladas ni NC),
// Pendientes de facturar, Vencidas y Facturadas. Una sola consulta. Regresa el
// importe de lo que muestra la lista (sin NC; sin canceladas, salvo que se
// filtren las canceladas).
//------------------------------------------------------------------------------
METHOD CargarTarjetas() CLASS TFormRemisiones

   LOCAL aRows, hRow, cLista, nEstado := ::oCbxEstado:nIndex, aTar, a, cSQL

   aTar := { { 1, ::oLB_RemPeriodoT, ::oLB_RemPeriodo, "Remisiones del periodo" }, ;
             { 2, ::oLB_RemPendT,    ::oLB_RemPend,    "Pendientes de facturar" }, ;
             { 4, ::oLB_RemVencT,    ::oLB_RemVenc,    "Vencidas" }, ;
             { 3, ::oLB_RemFactT,    ::oLB_RemFact,    "Facturadas" } }

   IF nEstado >= 2 .AND. nEstado <= 6
      cLista := Rem_CondEstado( nEstado )
   ELSE
      cLista := Rem_CondEstado( 1 )
   ENDIF

   cSQL := "SELECT "
   FOR EACH a IN aTar
      cSQL += "SUM(CASE WHEN " + Rem_CondEstado( a[ 1 ] ) + " THEN 1 ELSE 0 END) AS n" + hb_NToS( a[ 1 ] ) + ", " + ;
              "SUM(CASE WHEN " + Rem_CondEstado( a[ 1 ] ) + " THEN master.total ELSE 0 END) AS i" + hb_NToS( a[ 1 ] ) + ", "
   NEXT
   cSQL += "SUM(CASE WHEN " + cLista + " THEN master.total ELSE 0 END) AS ilista " + ;
           "FROM remisiones_historico AS master WHERE " + ::FiltroRemisiones( .F. )

   aRows := AppData:oMySQLMain:QueryArrayHash( cSQL )
   hRow  := IIF( HB_ISARRAY( aRows ) .AND. Len( aRows ) > 0, aRows[ 1 ], { => } )

   FOR EACH a IN aTar
      a[ 2 ]:cText := a[ 4 ] + " (" + hb_NToS( Int( Rem_Num( HB_HGetDef( hRow, "n" + hb_NToS( a[ 1 ] ), 0 ) ) ) ) + ")"
      a[ 3 ]:cText := AllTrim( Transform( Rem_Num( HB_HGetDef( hRow, "i" + hb_NToS( a[ 1 ] ), 0 ) ), "999,999,999.99" ) )
   NEXT

   ::ResaltarTarjeta()

RETURN Rem_Num( HB_HGetDef( hRow, "ilista", 0 ) )

//------------------------------------------------------------------------------
// Aplica las fechas Del/Al escritas a mano (periodo "Rango").
//------------------------------------------------------------------------------
METHOD AplicarRango() CLASS TFormRemisiones

   IF Empty( ::oDE_Desde:Value ) .OR. Empty( ::oDE_Hasta:Value )
      AvisoGrande( "Indique las dos fechas del periodo.", "Remisiones" )
      RETURN Nil
   ENDIF
   ::nPeriodo := 6
   ::ResaltarPeriodo()
   ::CargarRemisiones()
   ::oBrwFacturas:SetFocus( .T. )

RETURN Nil

//------------------------------------------------------------------------------
// Muestra u oculta el resumen: tarjetas y el importe de la linea "Del ... al".
// Con lVer .F. se quitan del todo (la lista ocupa su lugar).
//------------------------------------------------------------------------------
METHOD MostrarResumen( lVer ) CLASS TFormRemisiones

   ::lResumenVisible := lVer
   ::oBV_Tarjetas:lVisible := lVer
   // El panel de arriba tiene alto fijo: sin tarjetas se encoge lo que miden.
   IF ::nAltoPanel <= 0
      ::nAltoPanel := ::oPanel1:nHeight
   ENDIF
   ::oPanel1:nHeight := IIF( lVer, ::nAltoPanel, ;
                             ::nAltoPanel - ::oBV_Tarjetas:nHeight - ::oBV_Tarjetas:nAlignMarginTop )
   ::oLB_Resumen:cText := ::cLineaResumen + ;
                          IIF( lVer .AND. ! Empty( ::cLineaResumen ), ;
                               " · $ " + AllTrim( Transform( ::nImporteLista, "999,999,999.99" ) ), "" )
   IF ::oBtnVerResumen != NIL
      ::oBtnVerResumen:cText := IIF( lVer, "Ocultar resumen", "Ver resumen" )
   ENDIF
   IF ::oTimerResumen != NIL
      IF lVer
         ::oTimerResumen:Enable()
      ELSE
         ::oTimerResumen:Stop()
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// "Ver resumen": pide autorizacion (bitacora VER_RESUMEN_REMISIONES). Con el
// resumen a la vista el boton lo oculta, sin contrasena.
//------------------------------------------------------------------------------
METHOD BtnVerResumenClick() CLASS TFormRemisiones

   LOCAL cAutorizo := ""

   IF ::lResumenVisible
      ::MostrarResumen( .F. )
      RETURN Nil
   ENDIF

   IF AutorizarOperacion( "VER_RESUMEN_REMISIONES", @cAutorizo, ;
                          { "tipo_documento" => "REMISION", "motivo" => ::cLineaResumen } )
      ::MostrarResumen( .T. )
   ENDIF
   ::oBrwFacturas:SetFocus( .T. )

RETURN Nil

//------------------------------------------------------------------------------
// Cada 30 s con el resumen a la vista: si nadie ha usado teclado ni raton en
// 10 minutos (GetLastInputInfo de Windows) se vuelve a ocultar.
//------------------------------------------------------------------------------
METHOD RevisarResumen() CLASS TFormRemisiones

   IF ::lResumenVisible .AND. ::lOcultarResumen .AND. REM_SEGUNDOSINACTIVO() >= 600
      ::MostrarResumen( .F. )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Barra de totales debajo de los articulos de la remision seleccionada, con el
// mismo acomodo que la pantalla de edicion.
//------------------------------------------------------------------------------
METHOD CrearTotalesRem() CLASS TFormRemisiones

   LOCAL oBV_Barra, oBV_Importes, oBV_Textos, oNE
   LOCAL aTextos := { "Subtotal", "Descuento", "I.V.A.", "Total" }
   LOCAL n

   WITH OBJECT oBV_Barra := TBevel():New( ::oBV_UUIDMain )
      :SetBounds( 0, ::oBV_UUIDMain:nHeight - 116, ::oBV_UUIDMain:nWidth, 116 )
      :nAlign := alBOTTOM
      :nClrPane := 0xEDF8F8
      :nBorderStyle := bvNONE
      :Create()
   END

   // El primero alineado a la derecha queda en la orilla.
   WITH OBJECT oBV_Importes := TBevel():New( oBV_Barra )
      :SetBounds( ::oBV_UUIDMain:nWidth - 170, 0, 160, 116 )
      :nAlign := alRIGHT
      :nAlignMarginRight := 10
      :lTransparent := .T.
      :nBorderStyle := bvNONE
      :Create()
   END

   WITH OBJECT oBV_Textos := TBevel():New( oBV_Barra )
      :SetBounds( ::oBV_UUIDMain:nWidth - 270, 0, 94, 116 )
      :nAlign := alRIGHT
      :nAlignMarginRight := 6
      :lTransparent := .T.
      :nBorderStyle := bvNONE
      :Create()
   END

   ::aNE_TotRem := {}
   FOR n := 1 TO Len( aTextos )
      WITH OBJECT TLabel():New( oBV_Textos )
         :SetBounds( 0, 4 + ( n - 1 ) * 28, 94, 24 )
         :cText := aTextos[ n ]
         :nAlign := alTOP
         :nAlignMarginTop := 4
         :lParentFont := .F.
         :oFont := TFont():Create( "Segoe UI Semibold", IIF( n == 4, 13, 11 ), 0, 400 )
         :nClrText := IIF( n == 4, 0xB90000, clBlack )
         :nAlignment := taRIGHT
         :nVAlignment := vaCENTER
         :lAutoSize := .F.
         :Create()
      END
      WITH OBJECT oNE := TNoEdit():New( oBV_Importes )
         :SetBounds( 0, 4 + ( n - 1 ) * 28, 160, 24 )
         :nAlign := alTOP
         :nAlignMarginTop := 4
         :lParentFont := .F.
         :oFont := TFont():Create( "Consolas", 14, 0, 700 )
         :nClrText := 0xA00000
         :nClrPane := clWhite
         :nAlignment := taRIGHT
         :cPicture := "999,999,999.99"
         :Create()
      END
      AAdd( ::aNE_TotRem, oNE )
   NEXT

   // Xailer acomoda los controles en el orden en que se crearon: la lista
   // (alCLIENT) tomaba todo el espacio y tapaba la barra. Se pasa al final para
   // que tome lo que sobra (igual que en ModCobranzaPPD).
   ::oBV_UUIDMain:RemoveControl( ::oBrwDetalleMain )
   ::oBV_UUIDMain:InsertControl( ::oBrwDetalleMain )

RETURN NIL

//------------------------------------------------------------------------------
// Totales de la remision seleccionada: suma de sus articulos (igual que al
// editarla y que el PDF). El total sale en rojo si no es igual al Importe de
// la lista. Sin consultas: usa los articulos ya cargados en el panel derecho.
//------------------------------------------------------------------------------
METHOD MostrarTotalesRem() CLASS TFormRemisiones

   LOCAL nSubtotal  := 0
   LOCAL nDescuento := 0
   LOCAL nIva       := 0
   LOCAL nTotal     := 0
   LOCAL oDS        := ::oSQLDetalleMain

   IF Len( ::aNE_TotRem ) < 4
      RETURN NIL
   ENDIF

   // Sin remision seleccionada o sin articulos cargados.
   IF ! oDS:lOpen .OR. ! ::oSQLFacturas:lOpen .OR. ::oSQLFacturas:RecCount() == 0
      AEval( ::aNE_TotRem, {| o | o:Value := NIL } )
      RETURN NIL
   ENDIF

   IF oDS:RecCount() > 0
      oDS:GoTop()
      DO WHILE ! oDS:Eof()
         nSubtotal  += RemisionSubtotalLinea( oDS )
         nDescuento += Rem_Num( oDS:descuento )
         nIva       += Rem_Num( oDS:iva_importe )
         nTotal     += Rem_Num( oDS:total )
         oDS:Skip()
      ENDDO
      oDS:GoTop()
      ::oBrwDetalleMain:Refresh()
   ENDIF

   ::aNE_TotRem[ 1 ]:Value := nSubtotal
   ::aNE_TotRem[ 2 ]:Value := nDescuento
   ::aNE_TotRem[ 3 ]:Value := nIva
   ::aNE_TotRem[ 4 ]:nClrText := IIF( Round( Abs( nTotal - Rem_Num( ::oSQLFacturas:total ) ), 2 ) > 0.01, ;
                                      clRed, 0xA00000 )
   ::aNE_TotRem[ 4 ]:Value := nTotal
   ::aNE_TotRem[ 4 ]:Refresh()

RETURN NIL

//------------------------------------------------------------------------------
// Clic en una tarjeta: pone ese estado en el combo y recarga.
//------------------------------------------------------------------------------
METHOD TarjetaClick( nEstado ) CLASS TFormRemisiones

   ::lCargando := .T.
   ::oCbxEstado:nIndex := nEstado
   ::lCargando := .F.
   ::CargarRemisiones()

RETURN Nil

//------------------------------------------------------------------------------
// Tarjeta del estado del combo en azul claro (Todas = Remisiones del periodo).
//------------------------------------------------------------------------------
METHOD ResaltarTarjeta() CLASS TFormRemisiones

   LOCAL aTar := { { ::oSH_RemPeriodo, 1 }, { ::oSH_RemPend, 2 }, ;
                   { ::oSH_RemVenc, 4 }, { ::oSH_RemFact, 3 } }
   LOCAL a

   FOR EACH a IN aTar
      a[ 1 ]:nClrPane := IIF( a[ 2 ] == ::oCbxEstado:nIndex, RGB( 220, 235, 255 ), RGB( 245, 245, 245 ) )
      a[ 1 ]:Redraw()
   NEXT

RETURN Nil

//------------------------------------------------------------------------------
// Condicion SQL de cada estado (alias master):
//   1 del periodo (sin canceladas ni NC), 2 pendientes, 3 facturadas,
//   4 vencidas, 5 canceladas. Misma regla que Rem_EstadoRemision.
//   6 sin aplicar a CxC: a credito, vigente, sin facturar y sin cargo en CxC.
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_CondEstado( nEstado )

   LOCAL cNoNC := "COALESCE(master.tipo_comprobante,'')<>'NC'"
   LOCAL cCanc := "( COALESCE(master.estatus,'') IN ('X','C') OR COALESCE(master.vigente,'')='X' " + ;
                  "OR COALESCE(master.estatus_cxc,'')='CANCELADA' )"
   LOCAL cFact := "COALESCE(master.folio_factura_rel,'')<>''"

   DO CASE
   CASE nEstado == 1
      RETURN "( " + cNoNC + " AND NOT " + cCanc + " )"
   CASE nEstado == 2
      RETURN "( " + cNoNC + " AND NOT " + cCanc + " AND NOT " + cFact + ;
             " AND ( master.fecha_vigencia IS NULL OR master.fecha_vigencia>=CURDATE() ) )"
   CASE nEstado == 3
      RETURN "( " + cNoNC + " AND NOT " + cCanc + " AND " + cFact + " )"
   CASE nEstado == 4
      // Sin las liquidadas en CxC (estado PAGADA).
      RETURN "( " + cNoNC + " AND NOT " + cCanc + " AND NOT " + cFact + ;
             " AND master.fecha_vigencia<CURDATE()" + ;
             " AND NOT EXISTS ( SELECT 1 " + Rem_SQLCargoCxC() + " AND COALESCE(cx.saldo_documento,0)<0.01 ) )"
   CASE nEstado == 5
      RETURN "( " + cNoNC + " AND " + cCanc + " )"
   CASE nEstado == 6
      RETURN "( " + cNoNC + " AND NOT " + cCanc + " AND NOT " + cFact + ;
             " AND UPPER(TRIM(COALESCE(master.condiciones_pago,'')))='CREDITO' " + ;
             " AND NOT EXISTS ( SELECT 1 " + Rem_SQLCargoCxC() + " ) )"
   ENDCASE

RETURN "1=1"

//------------------------------------------------------------------------------
STATIC FUNCTION Rem_Num( x )
   IF HB_ISNUMERIC( x )
      RETURN x
   ENDIF
RETURN Val( hb_ValToStr( x ) )

//------------------------------------------------------------------------------
// Boton Abonos: abre Abonos de CxC (TFormAbonosCxC) con el cliente de la
// remision seleccionada, como desde Cuentas por Cobrar. La remision debe estar
// en CxC (Aplicar a CxC) y con saldo. Pide la contrasena de CxC (vale 10
// minutos en esta ventana). Al grabar el abono se recarga la lista.
//------------------------------------------------------------------------------
METHOD AbonosRemision() CLASS TFormRemisiones

   LOCAL cFolio, dFecha, aCargo, hCargo, nSaldo, lActualizado := .F.

   IF ! ::oSQLFacturas:lOpen .OR. ::oSQLFacturas:RecCount() == 0 .OR. ::oSQLFacturas:Eof()
      AvisoGrande( "NO HAY UNA REMISIÓN SELECCIONADA.", "Abonos" )
      RETURN NIL
   ENDIF
   cFolio := AllTrim( hb_ValToStr( IIF( ::oSQLFacturas:folio_remision == NIL, "", ::oSQLFacturas:folio_remision ) ) )
   dFecha := ::oSQLFacturas:fecha_remision
   IF Empty( cFolio )
      AvisoGrande( "NO FUE POSIBLE OBTENER EL FOLIO DE LA REMISIÓN.", "Abonos" )
      RETURN NIL
   ENDIF

   // Cargo de la remision en CxC (el cliente se toma de CxC, como lo grabo Aplicar).
   aCargo := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_cliente, nombre_cliente, rfc_cliente, saldo_documento, estatus " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? AND tipo_movimiento='CARGO' AND origen='REMISION' " + ;
      "AND folio_factura=? AND COALESCE(estatus,'')<>'CANCELADO' " + ;
      "ORDER BY id_fila DESC LIMIT 1", AppData:cIDCompany, cFolio ) )
   IF ! HB_ISARRAY( aCargo ) .OR. Len( aCargo ) == 0
      AvisoGrande( "LA REMISIÓN " + cFolio + " NO ESTÁ EN CUENTAS POR COBRAR." + CRLF + CRLF + ;
                   "Primero use el botón Aplicar a CxC.", "Abonos" )
      RETURN NIL
   ENDIF
   hCargo := aCargo[ 1 ]
   nSaldo := HB_HGetDef( hCargo, "saldo_documento", 0 )
   nSaldo := IIF( HB_ISNUMERIC( nSaldo ), nSaldo, Val( hb_ValToStr( nSaldo ) ) )
   IF nSaldo <= 0
      AvisoGrande( "LA REMISIÓN " + cFolio + " YA NO TIENE SALDO EN CUENTAS POR COBRAR (" + ;
                   AllTrim( hb_ValToStr( HB_HGetDef( hCargo, "estatus", "" ) ) ) + ").", "Abonos" )
      RETURN NIL
   ENDIF

   // Contrasena de CxC: la misma regla que el modulo y la Cobranza PPD de SIA.
   IF ::tAccesoCxC == NIL .OR. ( hb_DateTime() - ::tAccesoCxC ) * 86400 >= 600
      ::tAccesoCxC := NIL
      IF ! CxCValidarAcceso()
         RETURN NIL
      ENDIF
   ENDIF
   ::tAccesoCxC := hb_DateTime()

   WITH OBJECT TFormAbonosCxC()
      :cIdCliente     := AllTrim( hb_ValToStr( HB_HGetDef( hCargo, "id_cliente", "" ) ) )
      :cNombreCliente := AllTrim( hb_ValToStr( HB_HGetDef( hCargo, "nombre_cliente", "" ) ) )
      :cRFCCliente    := AllTrim( hb_ValToStr( HB_HGetDef( hCargo, "rfc_cliente", "" ) ) )
      :cFolioInicial  := cFolio     // cursor en esta remision
      :New( Self )
      :ShowModal()
      lActualizado := ( :nModalResult == mrOK )
      :Close()
      :End()
   END WITH
   ::SetFocus( .T. )

   // Columna CxC y saldo al dia; se regresa a la misma remision.
   IF lActualizado
      ::CargarRemisiones()
      ::BuscarEnLista( cFolio, dFecha )
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// Botones de la lista (en lugar de la barra de herramientas, que se oculta).
// Lo demas va en el menu "Mas", que tambien sale con clic derecho en la lista.
// Facturar queda deshabilitado hasta la Etapa 2; Cancelar remision ya funciona.
//------------------------------------------------------------------------------
METHOD PrepararBotones() CLASS TFormRemisiones

   ::oToolBar:Hide()
   // La barra de arriba solo mostraba el nombre de la empresa, que ya sale
   // abajo en la ventana principal: se quita para ganar alto (pantallas de
   // 1024 x 768 en MOEL); los botones quedan hasta arriba.
   ::oBevel1:Hide()

   ::oBtnNueva:OnClick     := {|| ::AddFactura() }
   ::oBtnAbrir:OnClick     := {|| ::AbrirRemision() }
   ::oBtnImprimir:OnClick  := {|| ::ImprimirFactura() }
   ::oBtnRepVentas:OnClick := {|| ::ReportesRemisiones() }   // "Reportes de remisiones"
   ::oBtnAplicarCxC:OnClick := {|| ::AplicarRemision() }
   ::oBtnMas:OnClick       := {|| ::BtnMasClick() }
   ::oBtnSalir:OnClick     := {|| ::CerrarFacturas() }
   ::oBtnFacturar:lEnabled    := .F.
   ::oBtnCancelarRem:OnClick  := {|| ::CancelarRemision() }
   ::oBtnCancelarRem:lEnabled := .T.

   // Abonos: abre los abonos de CxC del cliente de la remision sin salir de
   // Remisiones (MOEL 2026-12-14). Solo con Cuentas por Cobrar.
   IF CxCHabilitado()
      WITH OBJECT ::oBtnAbonos := TGlassBtn():New( ::oBV_Botones )
         :SetBounds( ::oBtnAplicarCxC:nLeft + ::oBtnAplicarCxC:nWidth + 2, 2, 85, 36 )
         :cText := "Abonos"
         :nAlign := alLEFT
         :nAlignMarginLeft := 4
         :nAlignMarginTop := 2
         :nAlignMarginBottom := 2
         :lParentFont := .F.
         :oFont := TFont():Create( "Segoe UI Semibold", 10, 0, 400 )
         :nClrPane := 0x48848A
         :nClrText := clBlack
         :nClrInnerBorder := 0x48848A
         :nClrShine := 0xD8E8E9
         :OnClick := {|| ::AbonosRemision() }
         :Create()
      END
   ENDIF

   ::oPM_Mas:aItems[ 1 ]:OnClick := {|| ::Remision2PDF() }
   ::oPM_Mas:aItems[ 3 ]:OnClick := {|| ::SendEmail() }
   // "Aplicar nota de credito" se quito: llamaba a BtnAplicarNC, que no existe.
   // "Nueva nota de credito" (N C) se cambio por Devolucion / ajuste (no fiscal):
   // N C tomaba el cliente del panel de captura y su NC nunca se aplicaba a CxC.
   ::oPM_Mas:aItems[ 5 ]:OnClick := {|| ::DevolucionRemision() }
   ::oPM_Mas:aItems[ 6 ]:OnClick := {|| ::CancelarDevolucionRemision() }
   ::oPM_Mas:aItems[ 8 ]:OnClick := {|| ::BtnBloquearClienteClick() }

   // F2 = nueva remision, Enter = abrir la seleccionada: OnKeyDown de la
   // lista en el .xfm (BrwFacturasKeyDown); asignado aqui no llegaba el Enter.

RETURN Nil

//------------------------------------------------------------------------------
METHOD AbrirRemision() CLASS TFormRemisiones

   IF ! ::oSQLFacturas:lOpen .OR. ::oSQLFacturas:RecCount() == 0 .OR. ::oSQLFacturas:Eof()
      RETURN Nil
   ENDIF

   ::lEditarFactura := .T.
   ::EditarFactura()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnMasClick() CLASS TFormRemisiones

   ::oBtnMas:ShowPopupMenu( ::oPM_Mas, 0, ::oBtnMas:nHeight )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasKeyDown( oSender, nKey, nFlags ) CLASS TFormRemisiones

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( nFlags )

   DO CASE
   CASE nKey == VK_F2
      ::AddFactura()
      RETURN 0   // que no siga a TabCtrlKeyDown (ya en la captura)
   CASE nKey == VK_RETURN
      ::AbrirRemision()
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasContextMenu( oSender, nX, nY, oCol, nIndex ) CLASS TFormRemisiones

   HB_SYMBOL_UNUSED( oCol )
   HB_SYMBOL_UNUSED( nIndex )

   oSender:ShowPopupMenu( ::oPM_Mas, nX, nY )

RETURN Nil

//------------------------------------------------------------------------------
// Despues de capturar o editar: recarga lista y tarjetas y se coloca en la
// remision. Si no entra en los filtros, los quita (estado, vendedor, busqueda)
// y, si hace falta, lleva el periodo a su fecha.
//------------------------------------------------------------------------------
METHOD SeleccionarRemision( cFolio, dFecha ) CLASS TFormRemisiones

   LOCAL dDesde, dHasta

   ::CargarRemisiones()

   IF Empty( cFolio ) .OR. ::BuscarEnLista( cFolio, dFecha )
      RETURN Nil
   ENDIF

   ::lCargando := .T.
   ::oCbxEstado:nIndex   := 1
   ::oCbxVendedor:nIndex := 1
   ::oED_Buscar:Value    := ""
   ::lCargando := .F.

   dDesde := Min( ::oDE_Desde:Value, ::oDE_Hasta:Value )
   dHasta := Max( ::oDE_Desde:Value, ::oDE_Hasta:Value )
   IF HB_ISDATE( dFecha ) .AND. ! Empty( dFecha ) .AND. ( dFecha < dDesde .OR. dFecha > dHasta )
      IF dFecha >= Date() - 6 .AND. dFecha <= Date()
         ::nPeriodo        := 3
         ::oDE_Desde:Value := Date() - 6
         ::oDE_Hasta:Value := Date()
      ELSE
         ::nPeriodo        := 6
         ::oDE_Desde:Value := dFecha
         ::oDE_Hasta:Value := Max( dFecha, Date() )
      ENDIF
      ::ResaltarPeriodo()
   ENDIF

   ::CargarRemisiones()
   ::BuscarEnLista( cFolio, dFecha )

RETURN Nil

//------------------------------------------------------------------------------
// Coloca la lista en la remision cFolio (y dFecha si viene). .F. si no esta.
//------------------------------------------------------------------------------
METHOD BuscarEnLista( cFolio, dFecha ) CLASS TFormRemisiones

   LOCAL nRec := 0

   IF Empty( cFolio ) .OR. ! ::oSQLFacturas:lOpen .OR. ::oSQLFacturas:RecCount() == 0
      RETURN .F.
   ENDIF

   WITH OBJECT ::oSQLFacturas
      :GoTop( .F. )
      DO WHILE ! :Eof()
         IF RemCxCTexto( :folio_remision ) == AllTrim( cFolio ) .AND. ;
            ( ! HB_ISDATE( dFecha ) .OR. Empty( dFecha ) .OR. :fecha_remision == dFecha )
            nRec := :RecNo()
            EXIT
         ENDIF
         :Skip( 1, .F. )
      ENDDO
      IF nRec > 0
         :GoTo( nRec )
      ELSE
         :GoTop()
      ENDIF
   END WITH

   ::oBrwFacturas:Refresh()

RETURN nRec > 0

//------------------------------------------------------------------------------
// .T. si la empresa oculta el resumen de Remisiones a los empleados
// (cat_empresas.ocultar_resumen_remisiones = 'SI', pasos 26 y 27 de
// ModEstructuraBD). Oculto por omision: solo 'NO' lo deja a la vista.
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_OcultarResumen()

   LOCAL aEmp

   aEmp := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT * FROM cat_empresas WHERE id_empresa = ?", AppData:cIdCompany ) )
   IF ! HB_ISARRAY( aEmp ) .OR. Len( aEmp ) == 0
      RETURN .T.
   ENDIF

RETURN !( Upper( AllTrim( RemCxCTexto( HB_HGetDef( aEmp[ 1 ], "ocultar_resumen_remisiones", "SI" ) ) ) ) == "NO" )

//------------------------------------------------------------------------------
// Segundos desde la ultima tecla o movimiento del raton en el equipo.
//------------------------------------------------------------------------------
//------------------------------------------------------------------------------
// Ajusta el cargo en CxC de la remision aplicada que se edito (::hCargoEdicion)
// al total grabado de la remision. Solo si el cargo sigue sin abonos; deja
// bitacora en cxc_bitacora_ajustes (CARGO_AJUSTADO) y reconstruye el maestro.
//------------------------------------------------------------------------------
METHOD SincronizarCargoRemision() CLASS TFormRemisiones

   LOCAL h := ::hCargoEdicion, hCargo, aRem, nTotal, nAnterior, cObs

   ::hCargoEdicion := NIL
   IF ! HB_ISHASH( h )
      RETURN NIL
   ENDIF

   aRem := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT sumatoria, descuentos, iva, total FROM remisiones_historico " + ;
              "WHERE id_empresa=? AND folio_remision=? AND fecha_remision=?", ;
              AppData:cIDCompany, h[ "folio" ], h[ "fecha" ] ) )
   IF ! HB_ISARRAY( aRem ) .OR. Empty( aRem )
      RETURN NIL
   ENDIF
   nTotal := Round( Rem_Num( aRem[ 1 ][ "total" ] ), 2 )

   hCargo := Rem_CargoActivo( h[ "folio" ] )
   IF hCargo == NIL .OR. hCargo[ "id_fila" ] != h[ "id_fila" ]
      RETURN NIL
   ENDIF
   nAnterior := Round( hCargo[ "importe" ], 2 )
   IF nTotal == nAnterior
      RETURN NIL
   ENDIF

   IF hCargo[ "abonos" ] > 0 .OR. Round( hCargo[ "saldo" ], 2 ) != nAnterior
      AvisoGrande( "La remisión " + h[ "folio" ] + " recibió abonos en CxC mientras se editaba:" + CRLF + ;
                   "el cargo NO se ajustó (sigue en " + Transform( nAnterior, "999,999,999.99" ) + ;
                   " y la remisión quedó en " + Transform( nTotal, "999,999,999.99" ) + ")." + CRLF + ;
                   "Revíselo con Cuentas por Cobrar.", "Remisiones" )
      RETURN NIL
   ENDIF
   IF nTotal <= 0
      AvisoGrande( "La remisión " + h[ "folio" ] + " quedó en 0: el cargo en CxC NO se ajustó." + CRLF + ;
                   "Si ya no procede, cancele la remisión.", "Remisiones" )
      RETURN NIL
   ENDIF

   cObs := "EDICION DE REMISION: " + hb_NToS( nAnterior ) + " -> " + hb_NToS( nTotal ) + ;
           IIF( Empty( h[ "autorizo" ] ), "", " AUTORIZO " + h[ "autorizo" ] )

   IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
           "UPDATE mov_clientes_detalle SET importe_cargo=?, total=?, subtotal=?, descuento=?, iva=?, " + ;
           "saldo_documento=?, observaciones=RIGHT( CONCAT_WS( ' | ', observaciones, ? ), 500 ) " + ;
           "WHERE id_empresa=? AND id_fila=? AND tipo_movimiento='CARGO' " + ;
           "AND COALESCE(estatus,'')<>'CANCELADO' AND ROUND(importe_cargo,2)=? " + ;
           "AND ROUND(saldo_documento,2)=ROUND(importe_cargo,2)", ;
           nTotal, nTotal, Rem_Num( aRem[ 1 ][ "sumatoria" ] ), Rem_Num( aRem[ 1 ][ "descuentos" ] ), ;
           Rem_Num( aRem[ 1 ][ "iva" ] ), nTotal, cObs, AppData:cIDCompany, h[ "id_fila" ], nAnterior ) ) .OR. ;
      AppData:oMySQLMain:nAffectedRows != 1
      AvisoGrande( "No se pudo ajustar el cargo en CxC de la remisión " + h[ "folio" ] + "." + CRLF + ;
                   hb_ValToStr( AppData:oMySQLMain:cLastError ), "Remisiones" )
      RETURN NIL
   ENDIF

   AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
      "INSERT INTO cxc_bitacora_ajustes ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, " + ;
      "folio_factura, uuid, categoria, importe, saldo_anterior, estatus_anterior, saldo_nuevo, " + ;
      "estatus_nuevo, usuario, observacion ) " + ;
      "VALUES ( ?, ?, NOW(), 'EDICION REMISION', 'CARGO_AJUSTADO', ?, ?, ?, '', 'REMISION', ?, ?, ?, ?, ?, ?, ? )", ;
      AppData:cIDCompany, Left( "REMEDIT-" + h[ "folio" ], 40 ), h[ "id_fila" ], h[ "id_fila" ], h[ "folio" ], ;
      nTotal, nAnterior, hCargo[ "estatus" ], nTotal, hCargo[ "estatus" ], ;
      Left( GetEnv( "USERNAME" ), 30 ), Left( cObs, 250 ) ) )

   ActualizarMaestroCxC( h[ "id_cliente" ] )

   InfoGrande( "El cargo en Cuentas por Cobrar de la remisión " + h[ "folio" ] + " se actualizó:" + CRLF + CRLF + ;
               "Antes:  " + Transform( nAnterior, "999,999,999.99" ) + CRLF + ;
               "Ahora:  " + Transform( nTotal, "999,999,999.99" ), "Remisiones" )

RETURN NIL

//------------------------------------------------------------------------------
// Cargo vivo (no cancelado) de la remision en CxC, o NIL. Abonos activos ligados
// por id_fila_relacionada o, en abonos viejos sin liga, por folio.
//------------------------------------------------------------------------------
STATIC FUNCTION Rem_CargoActivo( cFolio )

   LOCAL aRows

   IF Empty( cFolio )
      RETURN NIL
   ENDIF
   aRows := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT c.id_fila, c.id_cliente, c.importe_cargo, c.saldo_documento, c.estatus, " + ;
      "( SELECT COUNT(*) FROM mov_clientes_detalle a WHERE a.id_empresa=c.id_empresa " + ;
      "AND a.tipo_movimiento='ABONO' AND COALESCE(a.estatus,'')<>'CANCELADO' " + ;
      "AND ( a.id_fila_relacionada=c.id_fila OR ( COALESCE(a.id_fila_relacionada,0)=0 " + ;
      "AND a.folio_factura=c.folio_factura ) ) ) AS abonos " + ;
      "FROM mov_clientes_detalle c WHERE c.id_empresa=? AND c.folio_factura=? " + ;
      "AND c.tipo_movimiento='CARGO' AND c.origen='REMISION' AND COALESCE(c.estatus,'')<>'CANCELADO' " + ;
      "ORDER BY c.id_fila LIMIT 1", AppData:cIDCompany, cFolio ) )
   IF ! HB_ISARRAY( aRows ) .OR. Empty( aRows )
      RETURN NIL
   ENDIF

RETURN { "id_fila"    => Int( Rem_Num( aRows[ 1 ][ "id_fila" ] ) ), ;
         "id_cliente" => RemCxCTexto( aRows[ 1 ][ "id_cliente" ] ), ;
         "importe"    => Rem_Num( aRows[ 1 ][ "importe_cargo" ] ), ;
         "saldo"      => Rem_Num( aRows[ 1 ][ "saldo_documento" ] ), ;
         "estatus"    => RemCxCTexto( aRows[ 1 ][ "estatus" ] ), ;
         "abonos"     => Int( Rem_Num( aRows[ 1 ][ "abonos" ] ) ) }

#pragma BEGINDUMP
#include <windows.h>
#include "hbapi.h"

HB_FUNC( REM_SEGUNDOSINACTIVO )
{
   LASTINPUTINFO lii;
   lii.cbSize = sizeof( LASTINPUTINFO );
   if( GetLastInputInfo( &lii ) )
      hb_retnl( ( long ) ( ( GetTickCount() - lii.dwTime ) / 1000 ) );
   else
      hb_retnl( 0 );
}
#pragma ENDDUMP
