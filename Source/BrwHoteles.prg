/*
 * Proyecto: SoftAdmin
 * Fichero: AbmFacturas.prg
 * Descripción:
 * Autor:
 * Fecha: 23/11/2009
 */

#include "Xailer.ch"

CLASS TFormHoteles FROM TForm

   COMPONENT oSQLFacturas
   COMPONENT oSQLClientes
   COMPONENT oSQLItems
   COMPONENT oSQLDetalle
   COMPONENT oSQLEmpresas

   COMPONENT oPanel1
   COMPONENT oBrwFacturas
   COMPONENT oBrwDetalle
   COMPONENT oToolBar
   COMPONENT oSplitter2
   COMPONENT oBrwDetalleMain
   COMPONENT oTabCtrl
   COMPONENT oBevel1
   COMPONENT oBVHead
   COMPONENT oBVBottom

   COMPONENT oFolderPage1
   COMPONENT oFolderPage2

   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oLabel3
   COMPONENT oLabel4
   COMPONENT oLabel5
   COMPONENT oLabel6
   COMPONENT oLabel7
   COMPONENT oLabel8
   COMPONENT oLabel9
   COMPONENT oLabel11
   COMPONENT oLabel12
   COMPONENT oLabel13
   COMPONENT oLabel14
   COMPONENT oLabel15
   COMPONENT oLabel16
   COMPONENT oLabel28
   COMPONENT oLabel29
   COMPONENT oLabel30
   COMPONENT oLabel33
   COMPONENT oLabel34
   COMPONENT oLabel40
   COMPONENT oLabel42
   COMPONENT oLabel43
   COMPONENT oLabel44
   COMPONENT oLabelIVA

   COMPONENT oEditFolio
   COMPONENT oCbxTipoFactura
   COMPONENT oDateFactura
   COMPONENT oCbxFormaPago
   COMPONENT oIva
   COMPONENT oDescto
   COMPONENT oDiasCredito
   COMPONENT oDatePago
   COMPONENT oNombre
   COMPONENT oCalle
   COMPONENT oColonia
   COMPONENT oMunicipio
   COMPONENT oLocalidad
   COMPONENT oBevel1
   COMPONENT oSplitter1
   COMPONENT oSplitter2
   COMPONENT oBrwDetalle
   COMPONENT oBtnAddItem
   COMPONENT oBtnEdit
   COMPONENT oBtnDel
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oEstado
   COMPONENT oClaveRFC
   COMPONENT oLBDescripcion
   COMPONENT oBtnNotas
   COMPONENT oCuentaPago
   COMPONENT oBrwDetalleColumn4
   COMPONENT oLabelEx1
   COMPONENT oNomina
   COMPONENT oBtnVehiculo
   COMPONENT oBevel2
   COMPONENT oLabel37
   COMPONENT oSubTotal
   COMPONENT oLabel39
   COMPONENT oDescuento
   COMPONENT oLabel38
   COMPONENT oTotalIVA
   COMPONENT oLabel45
   COMPONENT oTotal
   COMPONENT oPagoInicial
   COMPONENT oLabel46
   COMPONENT oPagoFinal
   COMPONENT oLabel47
   COMPONENT oFolioVenta
   COMPONENT oLabel48
   COMPONENT oFechaVenta
   COMPONENT oBrwFacturasColumn2
   COMPONENT oBrwFacturasColumn6
   COMPONENT oBrwFacturasColumn7
   COMPONENT oSQLReglones
   COMPONENT oBrwFacturasColumn9
   COMPONENT oTabMeses
   COMPONENT oBevel3
   COMPONENT oLabel49
   COMPONENT oLabel50
   COMPONENT oLabel51
   COMPONENT oLabel52
   COMPONENT oLabel53
   COMPONENT oNE_Cliente
   COMPONENT oNE_Domicilio
   COMPONENT oNE_Colonia
   COMPONENT oNE_Localidad
   COMPONENT oNE_CP
   COMPONENT oLabel54
   COMPONENT oLabel55
   COMPONENT oFechaPedido
   COMPONENT oFolioPedido
   COMPONENT oNE_Hora
   COMPONENT oCbxMetodoPago
   COMPONENT oNotas
   COMPONENT oBrwDetalleColumn2
   COMPONENT oNotasFactura
   COMPONENT oBrwFacturasColumn5
   COMPONENT oIDCaja

   COMPONENT oNtxDataSource
   COMPONENT oLB_ISH
   COMPONENT oTotalImpuestoLocal
   COMPONENT oBVHotel
   COMPONENT oLabel56
   COMPONENT oEditHabitacion
   COMPONENT oLabel57
   COMPONENT oFechaEntrada
   COMPONENT oLabel58
   COMPONENT oFechaSalida
   COMPONENT oBrwDetalleColumn5
   COMPONENT oBrwDetalleColumn7
   COMPONENT oBtnSaveRoom
   COMPONENT oBtnRoom
   COMPONENT oDbfDSRemision
   COMPONENT oDbfDSClientes
   COMPONENT oEditClaveCliente
   COMPONENT oPrecioCliente
   COMPONENT oBVTimbrado
   COMPONENT oLabel59
   COMPONENT oPopupMenu
   COMPONENT oDbfDSMasterRem

   DATA lAddChg, lClosed, lRfcOk, lEditarFactura  INIT .F.
   DATA aNotas, aRemisiones, aCuartos INIT {}
   DATA cPrecioCliente INIT "1"
   DATA cID_Cliente, nDevice

   METHOD GrabarDetalle( aData )

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BrwFacturasCreate( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD FormShow( oSender )
   METHOD AddFactura( oSender )
   METHOD EditarFactura( oSender )

   METHOD CbxTipoFacturaExit( oSender, oNextCtl )
   METHOD CbxTipoPagoExit( oSender, oNextCtl )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD EditDiasCreditoExit( oSender, oNextCtl )
   METHOD FechaVentaExit( oSender, oNextCtl )
   METHOD FolioVentaExit( oSender, oNextCtl )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD EditBtnObsBtnClick( oSender, Value )

   METHOD BtnNewClick( oSender )
   METHOD BtnEditClick( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnNotasClick( oSender )
   METHOD BtnCancelarClick( oSender )
   METHOD BtnEditCheckState( oSender )
   METHOD BtnDelCheckState( oSender )
   METHOD BtnAceptarClick( oSender )

   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD TabMesesChange( oSender, nIndex, nFromTab )

   METHOD AddRecordNew()
   METHOD EditRecord()
   METHOD ChkArticulo()
   METHOD CerrarFacturas( oSender )

   METHOD ModFiltraFacturas( oSender )
   METHOD CbxFormaPagoChange( oSender, nIndex, nOldIndex )
   METHOD CbxMetodoPagoChange( oSender, nIndex, nOldIndex )
   METHOD HlpArticulos( oSender, Value )

   METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwFacturasChange( oSender, lBookMarkChanged )
   METHOD BrwFacturasColumn1GetData( oSender, @Value, @nImage )
   METHOD BrwDetalleColumn1PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwDetalleColumn2PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwDetalleColumn4PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwDetalleColumn7PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwDetalleColumn4Exit( oSender, oGridEdit, oNextCtl )
   METHOD BrwDetalleColumn1Exit( oSender, oGridEdit, oNextCtl )
   METHOD BrwDetalleColumn1Edit( oSender, Value, lMultiEdit )
   METHOD BrwDetalleColumn3Create( oSender )
   METHOD BrwDetalleColumn3PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwDetalleColumn5Exit( oSender, oGridEdit, oNextCtl )
   METHOD BrwDetalleColumn5PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwDetalleColumn7Exit( oSender, oGridEdit, oNextCtl )
   METHOD BrwDetalleCheckState( oSender )
   METHOD BrwDetallePastEof( oSender )
   METHOD BrwDetallePostEdit( oSender, lCanceled, nKey )

   METHOD ImprimirFactura( oSender )
   METHOD FacturaImpresa( oSender )

   METHOD ModImportarPedidos( oSender, Value )

   METHOD LinesCFDI()

   METHOD Timbrar_XML( oSender )
   METHOD Generar_PDF_32( oSender )
   METHOD Cancelar_CFDI( oSender )
   METHOD Cancelar_Folio()

   METHOD GetDescuento()
   METHOD CalculaLinea( nLinea, lRefresh )
   METHOD CalculaTotal( lRefreshBrowse, lGetDto )

   METHOD BtnRoomClick( oSender )
   METHOD BtnSaveRoomClick( oSender )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
   METHOD Generar_PDF_32( oSender )
   METHOD BrwDetalleKeyUp( oSender, nKey, nFlags )
   METHOD VerArchivoXML( oSender )
   METHOD BVTimbradoClick( oSender )

   METHOD OpenFolderPDF( oSender )
   METHOD OPenFolderXML( oSender )
   METHOD SendEmail( oSender )
   METHOD IDCajaExit( oSender, oNextCtl )


ENDCLASS

#include "BrwHoteles.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormHoteles
  LOCAL nTop, nLeft, nWidth, nHeight, nEle, oSQLPagos, cFechaUno, cFechaDos
  LOCAL dFecha, dFechaUno, dFechaDos, aMeses, nMes, nMesActual, cMes, cSQLQuery

  // ::SetBounds( 0, 0, ::oParent:oMdiClient:nWidth, ::oParent:oMdiClient:nHeight )
  DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )

  aMeses:= { "Enero","Febrero","Marzo","Abril","Mayo","Junio","Julio","Agosto",;
             "Septiembre","Octubre","Noviembre","Diciembre","" }

  dFechaUno:= BoM( Date() )
  dFechaDos:= EoM( Date() )
  cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero(Month( dFechaUno ),2) + "-" + StrZero( Day( dFechaUno ), 2 )
  cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero(Month( dFechaDos ),2) + "-" + StrZero( Day( dFechaDos ), 2 )

  WaitOn( "Recuperando información del servidor","Conectandose...", "Recuperando_48" )
  /*
  cSQLQuery:= "UPDATE mov_hoteles SET estatus='T' " + ;
              "WHERE id_empresa='"   + AppData:cIDCompany + "' " + ;
              "AND fecha_factura>='" + cFechaUno + "' " + ;
              "AND fecha_factura<='" + cFechaDos + "' AND trim(coalesce(uuid, '')) <>''"

  AppData:oSQLiteMain:Execute( cSQLQuery )
  */
  WITH OBJECT ::oSQLEmpresas
    :oDataSource:= AppData:oSQLiteMain
    :cSelect    := "SELECT * FROM empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          WaitOff()
          MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END
  WITH OBJECT ::oSQLItems
    :oDataSource:= AppData:oSQLiteMain
    :cSelect    := "SELECT * FROM articulos WHERE 0"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          WaitOff()
          MsgStop( "ERROR: No es posible abrir archivo de articulos", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END

  WITH OBJECT ::oSQLFacturas
    :oDataSource:= AppData:oSQLiteMain
    :cSelect    := "SELECT master.*,catclien.* FROM mov_hoteles AS master "+ ;
                   "LEFT JOIN clientes catclien ON master.id_cliente=catclien.id_cliente"+;
                   " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
                   " AND master.fecha_factura>='" + cFechaUno + "'" + ;
                   " AND master.fecha_factura<='" + cFechaDos + "'" + ;
                   " ORDER BY master.folio_factura"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          WaitOff()
          MsgStop( "ERROR: No es posible abrir el archivo de facturas"+ HB_EOL() + ;
                   :cLastError, ;
                   "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END

  WITH OBJECT ::oSQLDetalle
    :oDataSource:= AppData:oSQLiteMain
    :cSelect    := "SELECT * FROM det_hoteles WHERE 0"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          WaitOff()
          MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                   :cLastError, "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END

  WITH OBJECT ::oSQLClientes
    :oDataSource:= AppData:oSQLiteMain
    :cSelect    := "SELECT * FROM clientes ORDER BY id_cliente"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          WaitOff()
          MsgStop( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END

  IF !Empty( AllTrim(::oSQLEmpresas:SIA_DBF) )
     ::oNtxDataSource:cConnect:=AllTrim(::oSQLEmpresas:SIA_DBF)
     IF File( AllTrim(::oSQLEmpresas:SIA_DBF)+"\SIACCLIE.DBF"  )
        WITH OBJECT ::oDbfDSClientes
             :oDataSource:= ::oNtxDataSource
             :cName      := "SIACCLIE.DBF"
             :aIdxFiles  := { AllTrim(::oSQLEmpresas:SIA_NTX) + "\SIACCLIE.NTX", ;
                              AllTrim(::oSQLEmpresas:SIA_NTX) + "\SIACCLI2.NTX", ;
                              AllTrim(::oSQLEmpresas:SIA_NTX) + "\SIACCLI3.NTX" }
             :lOpen      := .T.
        END WITH
     ENDIF
     IF File( AllTrim(::oSQLEmpresas:SIA_DBF)+"\SIADFACT.DBF" )
        WITH OBJECT ::oDbfDSRemision
             :oDataSource:= ::oNtxDataSource
             :cName      := "SIADFACT.DBF"
             :aIdxFiles  := { AllTrim(::oSQLEmpresas:SIA_NTX) + "\SIADFACT.NTX" }
             :lOpen      := .T.
        END WITH
     ENDIF
     IF File( AllTrim(::oSQLEmpresas:SIA_DBF)+"\SIAMVENT.DBF" )
        WITH OBJECT ::oDbfDSMasterRem
             :oDataSource:= ::oNtxDataSource
             :cName      := "SIAMVENT.DBF"
             :aIdxFiles  := { AllTrim(::oSQLEmpresas:SIA_NTX) + "\SIAMVEN3.NTX" }
             :lOpen      := .T.
        END WITH
     ENDIF
  ENDIF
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
       :aItems     := { "Directa", ;
                        "Nota de Venta", ;
                        "Factura del Día", ;
                        "Pedido de Cliente", ;
                        "Sistemas SIA", ;
                        "Oregano Gourmet" }
       :aItemsBound:= { "1", "2", "3", "4", "5", "6" }
  END WITH
  WITH OBJECT ::oCbxFormaPago
       :aItems     := { "Pago en una sola exhibición", ;
                        "Parcialidades" }
       :aItemsBound:= { "Pago en una sola exhibición", ;
                        "Parcialidades" }
  END WITH
  WaitOff()

  ::oPopupMenu:aItems[1]:OnClick:= "OpenFolderPDF"
  ::oPopupMenu:aItems[3]:OnClick:= "OpenFolderXML"

  ::oTabCtrl:nIndex:= 1
  ::oFolderPage2:lEnabled  := .F.

  ::oFolioVenta:lEnabled:= .F.
  ::oFechaVenta:lEnabled:= .F.
  ::oFolioPedido:lEnabled:= .F.
  ::oFechaPedido:lEnabled:= .F.

  ::oEditClaveCliente:Value:= .F.

  ::oCuentaPago:lEnabled:= .F.
  ::oIDCaja:lEnabled:= .F.

  ::oTotalImpuestoLocal:lEnabled:= .F.
  ::oLB_ISH:lEnabled:= .F.

  ::oPagoInicial:lEnabled:= .F.
  ::oPagoFinal:lEnabled:= .F.
  ::oBVHotel:lEnabled:= .F.
  ::lAddChg:= .F.

  nMesActual:= Month( Date() )
  FOR nMes:= 1 TO nMesActual
      // cMes:= Upper( Left( aMeses[nMes], 3 ) ) + "_24"
      ::oTabMeses:AddItem( aMeses[nMes] )
  NEXT nMes
  ::oTabMeses:nIndex:= nMesActual
  ::oCbxMetodoPago:nIndex:= 0

  ::nDevice:= 1

  ::oBVTimbrado:Hide()

RETURN Nil

//-----------------------------------------------------------------------------
METHOD BrwFacturasCreate( oSender ) CLASS TFormHoteles
   oSender:oDataSet:= ::oSqlFacturas
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormHoteles

 ::oSQLFacturas:Close()
 ::oSQLDetalle:Close()
 ::oSQLEmpresas:Close()

 ::oParent:oReBar1:Show()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormHoteles
   ::oBrwFacturas:SetFocus()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormHoteles

  ::EditarFactura()

RETURN Nil

//------------------------------------------------------------------------------
METHOD AddFactura( oSender ) CLASS TFormHoteles
  LOCAL aButtons

  IF ::oSQLFacturas:lOnAppend() .OR. ::oSQLFacturas:lOnEdit()
     ::oSQLFacturas:Cancel()
  ENDIF
  ::oToolBar:lEnabled:= .F.
  ::oBVTimbrado:Hide()
  ::oTotalImpuestoLocal:lEnabled:= .T.
  ::oLB_ISH:lEnabled:= .T.
  ::oBVHotel:lEnabled:= .T.
  ::oBtnRoom:lEnabled:= .T.

  ::oTabCtrl:nIndex:= 2
  ::lAddChg:= .T.
  ::lEditarFactura:= .F.
  ::oBVHead:lEnabled:= .T.
  ::oFolderPage2:lEnabled:= .T.
  ::oFolderPage2:SetFocus()

  ::oBtnAddItem:lEnabled:= .T.
  ::oBtnEdit:lEnabled:= .T.
  ::oBtnDel:lEnabled:= .T.

  ::oEditFolio:Value:= ::oSQLEmpresas:fol_facturas + 1
  ::oIva:Value      := ::oSQLEmpresas:iva
  ::oLabelIVA:cText := AllTrim( Str( ::oSQLEmpresas:iva, 5, 2 ) ) + "% I.V.A."
  ::oIva:Value      := ::oSQLEmpresas:iva
  ::oNE_Hora:Value  := Time()

  ::oSQLFacturas:AddNew()

  ::oBrwDetalle:aArrayData:= {}

  ::oSQLFacturas:ID_EMPRESA   := AppData:cIDCompany
  ::oSQLFacturas:FOLIO_FACTURA:= ::oEditFolio:Value
  ::oSQLFacturas:FOLIO_FACTURA:= ::oEditFolio:Value
  ::oSQLFacturas:FECHA_FACTURA:= Date()
  ::oSQLFacturas:HORA_FACTURA := Time()
  ::oSQLFacturas:ESTATUS      := "P"
  ::oSQLFacturas:IVA_PORCIENTO:= ::oSQLEmpresas:iva

RETURN Nil

//------------------------------------------------------------------------------
METHOD EditarFactura( oSender ) CLASS TFormHoteles
  LOCAL aDetalle, nSubTotal, nIVA, nTotal, nImporteIVA, lTieneIVA, lMasIVA, nPerIVA
  LOCAL cSQLQuery, aSQLQuery, aClientes, nLenItems

  IF !::oBrwFacturas:nRowSel > 0
     RETURN .F.
  ENDIF
  ::oNotas:Value:= ""

  ::oToolBar:lEnabled:= .F.

  IF !Empty( AllTrim( ::oSQLFacturas:ID_CLIENTE ) )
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
                        "precio FROM clientes " + ;
                        "WHERE nif='" + ::oSQLFacturas:RFC_CLIENTE + ;
                        "' AND id_cliente='"+ AllTrim(::oSQLFacturas:ID_CLIENTE ) + "'"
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
                        "precio FROM clientes WHERE nif='" + ::oSQLFacturas:RFC_CLIENTE + "'"
  ENDIF

  aClientes:= AppData:oSQLiteMain:QueryArray( cSQLQuery )

  IF ::oBrwFacturas:nLen == 0
     MsgBeep()
     RETURN NIL
  ENDIF
  IF ::oSQLEmpresas:iva > 0
     nIVA:= 1 + ( ::oSQLEmpresas:iva / 100 )
  ELSE
     nIVA:= 0
  ENDIF
  ::lAddChg:= .F.

  ::lEditarFactura:= .T.

  ::oEditFolio:Value:= ::oSQLFacturas:FOLIO_FACTURA
  ::oLabelIVA:cText:= AllTrim( Str( ::oSQLEmpresas:iva, 5, 2 ) ) + "% I.V.A."
  IF ::oSQLFacturas:NOTAS != NIL
     IF !Empty( AllTrim(::oSQLFacturas:NOTAS ) )
        ::oNotasFactura:Value:= ::oSQLFacturas:NOTAS
     ELSE
        ::oNotasFactura:Value:= "Observaciones a la Factura"
     ENDIF
  ELSE
     ::oNotasFactura:Value:= " "
  ENDIF
  aDetalle:= {}
  WITH OBJECT ::oSQLReglones
       :oDataSource:= AppData:oSQLiteMain
       :cSelect    := "SELECT detalle.*,items.nombre_item "+;
                      "FROM det_hoteles AS detalle " + ;
                      "LEFT JOIN articulos AS items ON detalle.id_item = items.id_item " + ;
                      "WHERE detalle.id_empresa='"  + ::oSQLFActuras:id_empresa + "'" + ;
                      " AND detalle.folio_factura='" + ::oSQLFacturas:folio_factura + "'"
       IF :lOpen
          :Close()
       ENDIF
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             MsgStop( "ERROR: No es posible abrir archivo de artículos de la facturas", "Error de conexion.." )
             RETURN .F.
          ENDIF
       ENDIF
  END WITH

  aDetalle:={}
  ::aCuartos:= {}
  ::aNotas  := {}
  WITH OBJECT ::oSQLReglones
       :GoTop()
       nTotal:= 0
       nSubTotal:= 0
       lTieneIVA:= .F.
       lMasIVA  := .F.
       nPerIVA  := 0
       DO WHILE !:Eof()
          cSQLQuery:= "SELECT tiene_iva,mas_iva,iva FROM articulos " + ;
                     "WHERE id_item='" + :ID_ITEM + "'"

          aSQLQuery:= AppData:oSQLiteMain:QueryArray( cSQLQuery )

          IF aSQLQuery != NIL
             nLenItems:= Len( aSQLQuery )
             IF nLenItems > 0
                IF aSQLQuery[1,1] != NIL
                   lTieneIVA:= aSQLQuery[1,1]
                ENDIF
                IF aSQLQuery[1,2] != NIL
                   lMasIVA:= aSQLQuery[1,2]
                ENDIF
                IF aSQLQuery[1,3] != NIL
                   nPerIVA:= aSQLQuery[1,3]
                ENDIF
                nTotal+=  ::oSQLReglones:TOTAL
                AADD( aDetalle, { :ID_ITEM, ;
                                  :NOMBRE_ITEM, ;
                                  :UNIDAD, ;
                                  :CANTIDAD, ;
                                  :PRECIO, ;
                                  :SUBTOTAL, ;
                                  0, ;
                                  0, ;
                                  :IVA, ;
                                  :TOTAL, ;
                                  lTieneIVA, ;
                                  lMasIVA, ;
                                  nPerIVA } )
                  AAdd( ::aCuartos, { :HABITACION, :FECHA_ENTRADA, :FECHA_SALIDA }  )
                  AAdd( ::aNotas, :descripcion_item )
             ENDIF
          ENDIF
          :Skip()
       ENDDO
       IF Len( ::aNotas ) > 0
          // ::oBrwDetalle:nDataLines:= 2
          // ::oBrwDetalle:nRowHeight:= 40
          // ::oBrwDetalle:aArrayData:= {}
       ENDIF

 END WITH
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
     ::oNE_Cliente:Value  := "<" + aClientes[1,2] + "> " + aClientes[1,3]
     ::oNE_Domicilio:Value:= AllTrim( aClientes[1,4] ) + "  " + AllTrim( aClientes[1,5] ) + " " + AllTrim( aClientes[1,6] )
     ::oNE_Colonia:Value  := AllTrim( aClientes[1,7] )
     ::oNE_CP:Value:= aClientes[1,8]
     ::oNE_Localidad:Value:= AllTrim( aClientes[1,9] ) + " " + AllTrim( aClientes[1,10] ) + " " + AllTrim( aClientes[1,11] )
     // ::cPrecioCliente     := aClientes[1,12]
     // ::cID_Cliente        := aClientes[1,1]
     // ::oPrecioCliente:Value:= aClientes[1,12]
 ENDIF

 IF ( ::oSQLFacturas:PRECIO_CLIENTE != NIL ) .OR. !Empty( ::oSQLFacturas:PRECIO_CLIENTE )
    ::cPrecioCliente:= ::oSQLFacturas:PRECIO_CLIENTE
 ELSE
    ::cPrecioCliente:= "1"
 ENDIF

 ::oSubTotal:Value:= ::oSQLFacturas:SUBTOTAL
 ::oTotalIVA:Value:= ::oSQLFacturas:IVA
 ::oTotalImpuestoLocal:Value:= ::oSQLFacturas:ISH
 ::oTotal:Value   := ::oSQLFacturas:TOTAL

 ::oTabCtrl:nIndex:= 2
 ::oFolderPage2:lEnabled:= .T.
 ::oFolderPage2:SetFocus()
 ::oBrwDetalle:aArrayData:= aDetalle

 IF ::oSQLFacturas:UUID == NIL .OR. Empty( ::oSQLFacturas:UUID )
    ::oBVTimbrado:Hide()
    ::oSQLFacturas:Edit()
    ::oBVHead:lEnabled:= .T.
    ::oBtnAddItem:lEnabled:= .T.
    ::oBtnEdit:lEnabled:= .T.
    ::oBtnDel:lEnabled:= .T.
 ELSE
    ::oBVTimbrado:Show()
    ::oBVHead:lEnabled:= .F.
    ::oBtnAddItem:lEnabled:= .F.
    ::oBtnEdit:lEnabled:= .F.
    ::oBtnDel:lEnabled:= .F.
 ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoPagoExit( oSender, oNextCtl ) CLASS TFormHoteles

   IF oSender:nIndex == 1
      ::oDiasCredito:lEnabled:= .F.
   ELSE
      ::oDiasCredito:lEnabled:= .T.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CbxFormaPagoChange( oSender, nIndex, nOldIndex ) CLASS TFormHoteles

   IF oSender:nIndex == 2
      ::oPagoInicial:lEnabled:= .T.
      ::oPagoFinal:lEnabled:= .T.
   ELSE
      ::oPagoInicial:lEnabled:= .F.
      ::oPagoFinal:lEnabled:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoFacturaExit( oSender, oNextCtl ) CLASS TFormHoteles

  IF oSender:nIndex == 3   // FACTURA DEL DIA
     ::oClaveRFC:Value:= "XAXX010101000"

  ELSEIF oSender:nIndex == 2 // NOTA DE VENTA
     ::oFolioVenta:lEnabled:= .T.
     ::oFechaVenta:lEnabled:= .T.

  ELSEIF oSender:nIndex == 4 // PEDIDOS DE CLIENTES

     ::oFolioPedido:lEnabled:= .T.
     ::oFechaPedido:lEnabled:= .T.

     ::oFolioVenta:lEnabled := .F.
     ::oFechaVenta:lEnabled := .F.
     ::oIva:lEnabled:= .F.
     ::oDescto:lEnabled:= .F.
     ::oDiasCredito:lEnabled:= .F.

  ELSEIF oSender:nIndex == 5 // PEDIDOS DE SIA-LIBROS

     ::oIDCaja:lEnabled:= .T.
     ::oFolioVenta:lEnabled := .T.
     ::oFechaVenta:lEnabled := .T.
     ::oFolioPedido:lEnabled:= .F.
     ::oFechaPedido:lEnabled:= .F.

     ::oIva:lEnabled:= .F.
     ::oDescto:lEnabled:= .F.
     ::oDiasCredito:lEnabled:= .F.

  ELSE                     // FACTURA DIRECTA
     ::oFolioVenta:lEnabled   := .F.
     ::oFechaVenta:lEnabled   := .F.
     ::oFolioPedido:lEnabled   := .F.
     ::oFechaPedido:lEnabled   := .F.

  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxMetodoPagoChange( oSender, nIndex, nOldIndex ) CLASS TFormHoteles

    IF nIndex != 4 .AND. nIndex != 9
       ::oCuentaPago:lEnabled:= .T.
    ELSE
       ::oCuentaPago:lEnabled:= .F.
    ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ModFiltraFacturas( oSender ) CLASS TFormHoteles
  LOCAL cSQLQuery

  WITH OBJECT TFormFilter():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          IF :oCbxAnios:nIndex > 1
          ELSE
          ENDIF
          :Close()
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormHoteles

  IF ::oCbxTipoFactura:nIndex == 5 // PEDIDOS DE SIA-LIBROS
  ELSE
     WITH OBJECT THlpClientes()
          :New(Self)
          :ShowModal()
          IF :nModalResult == mrOK
             oSender:Value:= :cRFC_Cliente
             ::cID_Cliente := :cID_Cliente
             ::oEditClaveCliente:Value:=  :cID_Cliente
             ::oPrecioCliente:Value:= :cPrecioVenta
          ENDIF
     END WITH
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormHoteles
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  aClientes:= {}

  IF ( oNextCtl == ::oCbxFormaPago  ) .OR. ;
     ( oNextCtl == ::oBtnAceptar    )   .OR. ;
     ( oNextCtl == ::oCbxMetodoPago ) .OR. ;
     ( oNextCtl == ::oIDCaja        ) .OR. ;
     ( oNextCtl == ::oFolioPedido   )

     IF Empty(AllTrim( ::oClaveRFC:value ))
        MsgStop( "NO PUEDE DEJAR EL R.F.C. EN BLANCO" )
        ::oClaveRFC:SetFocus()
        ::lRfcOk:= .F.
        RETURN .F.
     ENDIF

     nLenRFC:= Len( AllTrim(::oClaveRFC:value) )
     cRFC   := AllTrim( ::oClaveRFC:value )

     // OEMG680314RR7
     DO CASE
       CASE nLenRFC == 13
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 5
                    IF !HB_IsChar( cChar )
                        MsgStop( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        ::oClaveRFC:SetFocus()
                        ::lRfcOk:= .F.
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 7, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                MsgStop( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 7, 2 ) )
                ::oClaveRFC:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 9, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                MsgStop( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 9, 2 ) )
                ::oClaveRFC:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
       CASE nLenRFC == 12
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 4
                    IF !HB_IsChar( cChar )
                        MsgStop( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        ::oClaveRFC:SetFocus()
                        ::lRfcOk:= .F.
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 6, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                MsgStop( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 6, 2 ) )
                ::oClaveRFC:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 8, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                MsgStop( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 8, 2 ) )
                ::oClaveRFC:SetFocus()
                ::lRfcOk:= .F.
                RETURN .F.
             ENDIF
        OTHER
          MsgStop( "R.F.C. MAL FORMADO POR FAVOR VERIFIQUE.." )
          ::oClaveRFC:SetFocus()
          ::lRfcOk:= .F.
          RETURN .F.
     ENDCASE
     IF !Empty( AllTrim(::oEditClaveCliente:Value ) )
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
                           "precio FROM clientes " + ;
                           "WHERE nif='" + ::oClaveRFC:value + "' AND id_cliente='"+ AllTrim(::oEditClaveCliente:Value ) + "'"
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
                           "precio FROM clientes WHERE nif='" + ::oClaveRFC:value + "'"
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
        ::oNE_Cliente:Value  := "<" + aClientes[1,2] + "> " + aClientes[1,3]
        ::oNE_Domicilio:Value:= AllTrim( aClientes[1,4] ) + "  " + AllTrim( aClientes[1,5] ) + " " + AllTrim( aClientes[1,6] )
        ::oNE_Colonia:Value  := AllTrim( aClientes[1,7] )
        ::oNE_CP:Value:= aClientes[1,8]
        ::oNE_Localidad:Value:= AllTrim( aClientes[1,9] ) + " " + AllTrim( aClientes[1,10] ) + " " + AllTrim( aClientes[1,11] )
        ::cPrecioCliente     := aClientes[1,12]
        ::lRfcOk             := .T.
        ::cID_Cliente       := aClientes[1,1]
        ::oEditClaveCliente:Value:= aClientes[1,1]
     ELSE
        ::lRfcOk             := .F.
        MsgStop( "EL R.F.C. NO SE ENCUENTRA EN EL CATALOGO DE CLIENTES.."+ HB_EOL() + ;
                 "POR FAVOR VERIFIQUE..", "RFC NO ENCONTRADO" )
        RETURN .F.
     ENDIF
     IF ( ::cPrecioCliente == NIL ) .OR. Empty( ::cPrecioCliente )
        ::cPrecioCliente:= "1"
     ENDIF

  ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD EditDiasCreditoExit( oSender, oNextCtl ) CLASS TFormHoteles

  IF oSender:value > 0
     ::oDatePago:Value:= ::oDateFactura:Value + oSender:value
  ELSE
     ::oDatePago:Value:= ""
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormHoteles

   WITH OBJECT ::oBrwDetalle
        AAdd( ::aCuartos, { "", "", "" } )
        :AddRow( { "", "", "", 1, 0, 0, 0, 0, 0, 0, .F., .F., 0 } )
        :Refresh( .t. )
        :GoBottom()
        :SetFocus()
        :Edit()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditClick( oSender ) CLASS TFormHoteles

   WITH OBJECT ::oBrwDetalle
        :SetFocus()
        :Edit()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormHoteles

   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF

  ::oBrwDetalle:DelRow()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNotasClick( oSender ) CLASS TFormHoteles

   WITH OBJECT TFormNotas():New(Self)
        IF !Empty( AllTrim( ::aNotas[ ::oBrwDetalle:nArrayAt ] ) )
           :oNotas:value:=  ::aNotas[ ::oBrwDetalle:nArrayAt ]
        ENDIF
        :ShowModal()
        IF :nModalResult == mrOK
           ::aNotas[ ::oBrwDetalle:nArrayAt ]:= :oNotas:value
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormHoteles

  ::oBVTimbrado:Hide()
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

RETURN Nil

//------------------------------------------------------------------------------
METHOD TabMesesChange( oSender, nIndex, nFromTab ) CLASS TFormHoteles
  LOCAL cMes, dFecha, oTab, dFechaUno, dFechaDos, cFechaUno, cFechaDos

  WaitOn("CONECTANDO CON EL SERVIDOR","Conectando..")

  dFecha:= CToD( "01/" + StrZero( nIndex, 2 ) + "/" + Str( Year(Date()),4 )  )

  dFechaUno:= BoM( dFecha )
  dFechaDos:= EoM( dFecha )
  cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero(Month( dFechaUno ),2) + "-" + StrZero( Day( dFechaUno ), 2 )
  cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero(Month( dFechaDos ),2) + "-" + StrZero( Day( dFechaDos ), 2 )

  WITH OBJECT ::oSQLFacturas
    :oDataSource:= AppData:oSQLiteMain
    :cSelect    := "SELECT master.*,catclien.* FROM mov_hoteles AS master "+ ;
                   "LEFT JOIN clientes catclien ON master.id_cliente=catclien.id_cliente"+;
                   " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
                   " AND master.fecha_factura>='" + cFechaUno + "'" + ;
                   " AND master.fecha_factura<='" + cFechaDos + "'" + ;
                   " ORDER BY master.folio_factura"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          MsgStop( "ERROR: No es posible abrir el archivo de Facturas", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END
  ::oSQLFacturas:Refresh()
  WaitOff()
  ::oBrwFacturas:Refresh(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormHoteles
  LOCAL aLine, cSQLQuery, aReglon, aDatos, nTotRecord, cID_Cliente, nPos1, nPos2, nCuantos
  LOCAL cMetodoDePago, cPrecioAnt, aClientes, nFolioFactura
  LOCAL nSumatoria, nSubTotal, nDescuentos, nIVA, nTotal

  /*
  IF ! ::lAddChg
     IF ::oSQLFacturas:UUID != NIL .OR. !Empty( ::oSQLFacturas:UUID )
        ::oSQLDetalle:GoTop()
        aDatos:= ::oBrwDetalle:aArrayData
        DO WHILE !::oSQLDetalle:Eof()
           ::oSQLDetalle:Skip()
        ENDDO
     ENDIF
  ENDIF
  */

  IF !::ClaveRFCExit()
     RETURN .F.
  ENDIF

  IF Len( ::oBrwDetalle:aArrayData ) == 0
     wapi_messagebox( ,"NO HAY ARTICULOS O CONCEPTOS PARA FACTURAR..", "FACTURA CFDI")
     RETURN .F.
  ENDIF

  WaitOn( "Grabando datos.." )
  nTotRecord:= ::oSQLFacturas:RecCount()

  IF !Empty( AllTrim(::oEditClaveCliente:Value ) )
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
                        "precio FROM clientes " + ;
                        "WHERE nif='" + ::oClaveRFC:value + "' AND id_cliente='"+ AllTrim(::oEditClaveCliente:Value ) + "'"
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
                        "precio FROM clientes WHERE nif='" + ::oClaveRFC:value + "'"
   ENDIF
   aClientes:= AppData:oSQLiteMain:QueryArray( cSQLQuery )
   IF ! ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Edit()
   ENDIF
   IF aClientes != NIL
      IF Len(aClientes) > 0
         IF aClientes[1,3] != NIL
            ::oSQLFacturas:nom_cliente    := aClientes[1, 3]
         ENDIF
         IF aClientes[1,4] != NIL
            ::oSQLFacturas:dom_cliente    := aClientes[1, 4]
         ENDIF
         IF aClientes[1,5] != NIL
            ::oSQLFacturas:num_int_cliente:= aClientes[1, 5]
         ENDIF
         IF aClientes[1,6] != NIL
            ::oSQLFacturas:num_ext_cliente:= aClientes[1, 6]
         ENDIF
         IF aClientes[1,7] != NIL
            ::oSQLFacturas:col_cliente    := aClientes[1, 7]
         ENDIF
         IF aClientes[1,8] != NIL
            ::oSQLFacturas:codpos_cliente    := aClientes[1, 8]
         ENDIF
         IF aClientes[1,9] != NIL
            ::oSQLFacturas:loc_cliente    := aClientes[1, 9]
         ENDIF
         IF aClientes[1,10] != NIL
            ::oSQLFacturas:mun_cliente    := aClientes[1,10]
         ENDIF
         IF aClientes[1,11] != NIL
            ::oSQLFacturas:edo_cliente    := aClientes[1,11]
         ENDIF
         IF ::cPrecioCliente != NIL
            IF ::oSQLFacturas:PRECIO_CLIENTE != ""
               ::oSQLFacturas:PRECIO_CLIENTE:= ::cPrecioCliente
            ENDIF
         ENDIF
      ENDIF
   ENDIF
   IF ::oSQLFacturas:lOnAppend()
      IF ::lAddChg
         nFolioFactura:= ::oSQLEmpresas:FOL_FACTURAS + 1
         ::oSQLEmpresas:Edit()
         ::oSQLEmpresas:FOL_FACTURAS:= nFolioFactura
         ::oSQLEmpresas:Update()
      ENDIF
      ::oSQLFacturas:ID_CLIENTE   := ::cID_Cliente
      ::oSQLFacturas:FOLIO_FACTURA:= StrZero( nFolioFactura, 6 )
      ::oSQLFacturas:Update()
   ENDIF
   IF  ::oSQLFacturas:lOnEdit()
      ::oSQLFacturas:Update()
   ENDIF
   WITH OBJECT ::oSQLDetalle
        :oDataSource:= AppData:oSQLiteMain
        :cSelect    := "SELECT * FROM det_hoteles WHERE id_empresa='" + ::oSQLFacturas:id_empresa + "'" +;
                       " AND folio_factura='" + ::oSQLFacturas:folio_factura + "'"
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
   aDatos:= ::oBrwDetalle:aArrayData
   WITH OBJECT ::oSQLDetalle
        IF :RecCount() > 0
            cSQLQuery:= "DELETE FROM det_hoteles WHERE id_empresa='" + ;
                        ::oSQLFacturas:id_empresa + "'" + ;
                        " AND folio_factura='"    + ::oSQLFacturas:folio_factura + "'"
            AppData:oSQLiteMain:Execute( cSQLQuery )
            :Refresh()
        ENDIF
        IF aDatos != NIL
           nSumatoria   := 0
           nSubTotal    := 0
           nDescuentos  := 0
           nIVA         := 0
           nTotal       := 0
           FOR EACH aReglon IN aDatos
               IF aReglon[ 4 ] > 0
                  IF ValType( aReglon[ 5 ] ) == "N" .AND. ValType( aReglon[ 4 ] ) == "N"
                     nSumatoria+= ( aReglon[ 4 ] * aReglon[ 5 ] )
                  ENDIF
                  nDescuentos  += aReglon[ 8 ]
                  nIVA         += aReglon[ 9 ]
                  IF ValType( aReglon[ 10 ] ) == "N" .AND. ValType( aReglon[ 9 ] ) == "N"
                      nTotal   += ( aReglon[10 ] + aReglon[ 9 ] )
                  ENDIF
                  ::oSQLDetalle:AddNew()
                  ::oSQLDetalle:id_empresa  := ::oSQLFacturas:id_empresa
                  ::oSQLDetalle:folio_factura:= ::oSQLFacturas:folio_factura
                  ::oSQLDetalle:fecha_factura:= ::oSQLFacturas:fecha_factura
                  // ::oSQLDetalle:id_linea:= StrZero( aLine:__EnumIndex() , 2 )
                  ::oSQLDetalle:id_item   := aReglon[ 1 ]
                  ::oSQLDetalle:nom_item  := aReglon[ 2 ]
                  ::oSQLDetalle:unidad    := aReglon[ 3 ]
                  ::oSQLDetalle:cantidad  := aReglon[ 4 ]
                  ::oSQLDetalle:precio    := aReglon[ 5 ]
                  ::oSQLDetalle:subtotal  := aReglon[ 6 ]
                  ::oSQLDetalle:descto1   := aReglon[ 7 ]
                  ::oSQLDetalle:descuento := aReglon[ 8 ]
                  ::oSQLDetalle:iva       := aReglon[ 9 ]
                  ::oSQLDetalle:total     := aReglon[10 ]
                  //IF !Empty( ::aNotas[ aReglon:__EnumIndex() ] )
                  //   ::oSQLDetalle:descripcion_item:= ::aNotas[ aReglon:__EnumIndex() ]
                  //ENDIF
                  IF ::aCuartos != NIL
                     IF Len( ::aCuartos ) > 0
                        ::oSQLDetalle:HABITACION   := ::aCuartos[aReglon:__EnumIndex(),1]
                        ::oSQLDetalle:FECHA_ENTRADA:= ::aCuartos[aReglon:__EnumIndex(),2]
                        ::oSQLDetalle:FECHA_SALIDA := ::aCuartos[aReglon:__EnumIndex(),3]
                     ENDIF
                  ENDIF
                  ::oSQLDetalle:Update()
               ENDIF
           NEXT
        ENDIF
        // ::CalcularSumas()
   END WITH

   WITH OBJECT ::oSQLFacturas
        IF ::oSQLFacturas:TIPO_FACTURA != "5"
           IF ! :lOnEdit()
              :Edit()
           ENDIF
           IF At("Observaciones a la Factura", ::oNotasFactura:value) == 0
              :NOTAS:= ::oNotasFactura:Value
           ENDIF
           // :ID_CLIENTE := ::cID_Cliente
           :SUMATORIA  := nSumatoria
           :DESCUENTOS := nDescuentos
           :SUBTOTAL   := nSumatoria
           :IVA        := ::oTotalIVA:Value
           :TOTAL      := ::oTotal:Value
           :ISH:= ::oTotalImpuestoLocal:Value
           IF :lOnEdit()
              :Update()
              wapi_messagebox( ,"SE ACTUALIZO LA FACTURA CORRECTAMENTE!", "FACTURA CFDI")
           ENDIF
        ELSE
           IF ! :lOnEdit()
              :Edit()
           ENDIF
           :SUMATORIA  := nSumatoria
           :DESCUENTOS := ::oDescuento:Value
           :SUBTOTAL   := ::oSubTotal:Value
           :IVA        := ::oTotalIVA:Value
           :TOTAL      := ::oTotal:Value
           IF :lOnEdit()
              :Update()
              wapi_messagebox( ,"SE ACTUALIZO LA FACTURA CORRECTAMENTE!", "FACTURA CFDI")
           ENDIF
        ENDIF
   END WITH
   WaitOff()

   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled:= .T.
   ENDIF

   ::lEditarFactura:= .F.
   IF !::oToolBar:lEnabled
        ::oToolBar:lEnabled:= .T.
   ENDIF
   ::oBrwDetalle:aArrayData:= {}
   ::oFolderPage2:lEnabled := .F.
   ::oEditFolio:lEnabled   := .F.
   ::lAddChg:= .F.
   ::oBtnAceptar:lEnabled:= .F.
   ::oTabCtrl:nIndex:= 1
   ::oBrwFacturas:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD AddRecordNew() CLASS TFormHoteles
   LOCAL nFolioFac, aRemi, cSQLQuery, aDetalle

   WaitOn( "Guardando datos en el servidor..")
   nFolioFac:= ::oSQLEmpresas:FOL_FACTURAS + 1

   ::oSQLEmpresas:FastEdit()
   ::oSQLEmpresas:fol_facturas := nFolioFac
   ::oSQLEmpresas:FastUpdate()

   ::oSQLFacturas:folio_factura:= STRZERO( nFolioFac, 10 )
   ::oSQLFacturas:id_empresa   := ::oSQLEmpresas:id_empresa
   ::oSQLFacturas:estatus      := "A"
   ::oSQLFacturas:hora_factura := Time()
   ::oSQLFacturas:metodo_pago  := ::oCbxMetodoPago:cText
   ::oSQLFacturas:Update()

   IF ::oCbxTipoFactura:nIndex == 3 // FACTURA DEL DIA
      IF Len(::aRemisiones) > 0
         FOR EACH aRemi IN ::aRemisiones
             cSQLQuery:= "UPDATE mov_ventas SET "+ ;
                         "folio_factura='" + ::oSQLFacturas:folio_factura + "', " + ;
                         "fecha_factura='" + DToS(::oSQLFacturas:fecha_factura) + "', " + ;
                         "tipo_factura='"  + ::oSQLFacturas:tipo_factura + "' " + ;
                         "WHERE "+ ;
                         "id_empresa='"   + aRemi[1] + "' AND " + ;
                         "folio_ventas='" + aRemi[2] + "' AND " + ;
                         "fecha_venta='"  + DToS(aRemi[3]) + "'"

             AppData:oSQLiteMain:Execute( cSQLQuery )
         NEXT
      ENDIF
   ELSEIF ::oCbxTipoFactura:nIndex == 4 // FACTURA DE NOTA DE VENTA
      IF Val(::oFolioVenta:Value) > 0
         cSQLQuery:= "SELECT folio_factura,fecha_factura FROM mov_ventas "+;
                     "WHERE id_empresa='"+ AppData:cIDCompany + "' AND "+;
                     "folio_ventas='"+ ::oFolioVenta:Value + "'"

         aDetalle:= AppData:oSQLiteMain:QueryArray( cSQLQuery )
         IF aDetalle != NIL
            IF Len(aDetalle) == 0
               wapi_messagebox( ,"EL FOLIO DE VENTAS NO EXISTE.. POR FAVOR VERIFIQUE", "FACTURA CFDI")
               RETURN .F.
            ENDIF
         ELSE
            wapi_messagebox( ,"EL FOLIO DE VENTAS NO EXISTE.. POR FAVOR VERIFIQUE", "FACTURA CFDI")
            RETURN .F.
         ENDIF

         cSQLQuery:= "UPDATE mov_ventas SET "+ ;
                     "folio_factura='" + ::oSQLFacturas:folio_factura + "', " + ;
                     "fecha_factura='" + DToS(::oSQLFacturas:fecha_factura) + "', " + ;
                     "tipo_factura='" + ::oSQLFacturas:tipo_factura + "' " + ;
                     "WHERE "+ ;
                     "id_empresa='"   + AppData:cIDCompany + "' AND " + ;
                     "folio_ventas='" + ::oFolioVenta:Value + "' AND " + ;
                     "fecha_venta='"  + DToS(::oFechaVenta) + "'"

          AppData:oSQLiteMain:Execute( cSQLQuery )

      ENDIF
   ENDIF

   ::GrabarDetalle()

   WaitOff()

   RETURN NIL

//------------------------------------------------------------------------------
METHOD EditRecord() CLASS TFormHoteles
 RETURN NIL

//------------------------------------------------------------------------------
METHOD ChkArticulo( oGridEdit ) CLASS TFormHoteles
   LOCAL aSQLQuery, cCmdQuery, nPrecioVenta, nIva, nDescto, nImporteIVA
   LOCAL nISH, nPrecio, nSubTotal, nLinea

   IF !::oBrwDetalle:lEditMode
      RETURN NIL
   ENDIF

   nDescto     := 0
   nPrecioVenta:= 0
   nImporteIVA := 0

   ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 11 ] := .F.
   ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 12 ] := .F.
   ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ] := 0

   cCmdQuery:= "SELECT nombre_item," + ;  // 1
                      "precio"      +::cPrecioCliente + ","+ ; // 2
                      "tiene_iva,"  + ; // 3
                      "uni_entrada,"+;  // 4
                      "mas_iva,"    +;  // 5
                      "iva "        +;  // 6
                      "FROM articulos WHERE id_item='" + oGridEdit:value + "'"

   aSQLQuery:= AppData:oSQLiteMain:QueryArray( cCmdQuery )
   IF Len( aSQLQuery ) > 0
      IF !EMPTY( aSQLQuery[1,1] )
          IF aSQLQuery[1,2] != NIL
             nPrecioVenta:= aSQLQuery[1,2]
          ENDIF
      ENDIF
      IF aSQLQuery[1,3] != NIL
         nISH:= 0
         nIva:= 0
         nImporteIVA:= 0
         nSubTotal:= 0
         IF aSQLQuery[1,3]    // EL ARTICULO TIENE IVA
            ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 11 ] := .T.
            IF aSQLQuery[1,6] != NIL
               IF aSQLQuery[1,6] > 0
                  ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ]:= aSQLQuery[1,6]
               ELSE
                  ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ]:= ::oSQLEmpresas:IVA
               ENDIF
            ELSE
               ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ]:= ::oSQLEmpresas:IVA
            ENDIF
            IF aSQLQuery[1,5] != NIL
               IF aSQLQuery[1,5]    // LOS PRECIOS YA INCLUYEN IVA
                  ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 12 ] := .T.
               ENDIF
            ELSE
               ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 12 ] := .F.
            ENDIF
         ENDIF
         IF ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 11 ] // TIENE IVA
              IF ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 12 ] // LOS PRECIOS YA TIENEN IVA
                 IF ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ] != NIL
                    IF ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ] > 0
                       nISH:= ( ::oSQLEmpresas:ISH / 100 )
                       nIva:= 1 + ( ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ] / 100 )
                       nPrecioVenta:= aSQLQuery[1,2] / ( nIva + nISH )

                        nIva:= ( ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ] / 100 )
                        nImporteIVA:= aSQLQuery[1,2] *  nIva
                    ELSE
                       nIva:= ::oIva:value / 100
                       nImporteIVA:= aSQLQuery[1,2] *  nIva
                    ENDIF
                 ENDIF
              ELSE
                 IF ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ] != NIL
                    nLinea:= ::oBrwDetalle:nArrayAt
                    nSubTotal:= ::oBrwDetalle:GetValue( 6, nLinea )
                    IF ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ] > 0
                       nIva:= ( ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ] / 100 )
                       nImporteIVA:= nSubTotal *  nIva
                    ELSE
                       nIva:= ::oIva:value / 100
                       nImporteIVA:= nSubTotal *  nIva
                    ENDIF
                 ENDIF
              ENDIF
         ELSE
            nIva:= 0
            nImporteIVA:= 0
            nPrecioVenta:= aSQLQuery[1,2]
         ENDIF
      ENDIF
   ENDIF
   IF Len( aSQLQuery ) > 0
      WITH OBJECT ::oBrwDetalle
           :SetValue( 2, aSQLQuery[1,1] )
           :SetValue( 3, aSQLQuery[1,4] )
           :SetValue( 5, nPrecioVenta )
           /*
           ::GetDescuento()
           ::CalculaLinea()
           ::CalculaTotal( .f. )
           */
      END WITH
   ELSE
      oGridEdit:Value := ""
      WITH OBJECT ::oBrwDetalle
         IF :nLen > 0
            :SetValue( 2, "" )
            :SetValue( 3, "" )
            :SetValue( 4, 0 )
            :SetValue( 5, 0 )
            :SetValue( 6, 0 )
            :SetValue( 7, 0 )
            :SetValue( 8, 0 )
            :SetValue( 9, 0 )
         ENDIF
      END WITH
      Tone( 100, .1 )
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnCancelarClick( oSender ) CLASS TFormHoteles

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
METHOD EditBtnObsBtnClick( oSender, Value ) CLASS TFormHoteles

   WITH OBJECT TFormNotas():New(Self)
        :oNotas:Value:= Value
        :ShowModal()
        IF :nModalResult == mrOK
           oSender:Value:= :oNotas:Value
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD CerrarFacturas( oSender ) CLASS TFormHoteles

  ::Close()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FechaVentaExit( oSender, oNextCtl ) CLASS TFormHoteles

RETURN Nil

//------------------------------------------------------------------------------
METHOD HlpArticulos( oSender, Value ) CLASS TFormHoteles

  WITH OBJECT TFormHlpArticulos():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          Value:= :cID_item
          ::oBrwDetalle:SetValue( 1, :cID_item )
          ::oBrwDetalle:SetValue( 2, :cNOM_Item )
          ::oBrwDetalle:SetValue( 3, :cUNI_Item )
          ::oBrwDetalle:SetValue( 5, :nPU_Item )
          /*
          ::GetDescuento()
          ::CalculaLinea()
          ::CalculaTotal( .T. )
          */
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD GrabarDetalle() CLASS TFormHoteles
   LOCAL aLine, nSubTotal, nIVA, nTotal, nLenAlumnos, cUnidad, nDescuento
   LOCAL nSubTotalReglon, nDescuentoReglon, nTotalReglon, nLenNotas, nImporteIVA
   LOCAL cMarca, cDepto, nSuma, lSuma, lTieneNomina, nImpuestoNom, aData

   aData:= ::oBrwDetalle:aArrayData
   WITH OBJECT ::oSQLDetalle
       :oDataSource:= AppData:oSQLiteMain
       :cSelect    := "SELECT * FROM det_hoteles " + ;
                      "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                      "folio_factura='"    + ::oSQLFacturas:folio_factura + "' ORDER BY folio_factura"
       IF :lOpen
          :Close()
       ENDIF
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             MsgStop( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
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
           AppData:oSQLiteMain:Execute( "DELETE FROM det_hoteles " + ;
                                         "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                                         "WHERE folio_factura='" + ::oSQLFacturas:folio_factura + "'" )
           ::oSQLDetalle:Refresh()
        ENDIF
        IF aData != NIL
           FOR EACH aLine IN aData
               IF aLine[ 4 ] > 0
                  cUnidad:= AppData:oSQLiteMain:QueryValue( "SELECT uni_entrada FROM articulos WHERE id_item='" + AllTrim( aLine[ 1 ] )+ "'"  )
                  ::oSQLDetalle:AddNew()
                  ::oSQLDetalle:id_empresa   := ::oSQLFacturas:id_empresa
                  ::oSQLDetalle:folio_factura:= ::oSQLFacturas:folio_factura
                  ::oSQLDetalle:fecha_factura:= ::oSQLFacturas:fecha_factura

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
STATIC PROCEDURE LinesBodyCFDI( nFilas )
//------------------------------------------------------------------------------
  RETURN

//------------------------------------------------------------------------------
METHOD BrwFacturasChange( oSender, lBookMarkChanged ) CLASS TFormHoteles

   IF lBookMarkChanged
      WITH OBJECT ::oSQLDetalle
          :oDataSource:= AppData:oSQLiteMain
          :cSelect    := "SELECT detalle.*,items.nombre_item "+;
                         "FROM det_hoteles AS detalle " + ;
                         "LEFT JOIN articulos AS items ON detalle.id_item = items.id_item " + ;
                         "WHERE detalle.id_empresa='"  + ::oSQLFActuras:id_empresa + "'" + ;
                         " AND detalle.folio_factura='" + ::oSQLFacturas:folio_factura + "'"
          IF :lOpen
             :Close()
          ENDIF
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                MsgStop( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
                RETURN .F.
             ENDIF
          ENDIF
      END WITH
      WITH OBJECT ::oBrwDetalleMain:aCols[2]
           IF ::oSQLFacturas:tipo_factura="3"
              ::oBrwDetalleMain:nDataLines:= 4
              :oDataField:= "descripcion_item"
           ELSE
              ::oBrwDetalleMain:nDataLines:= 1
              :oDataField:= "nombre_item"
           ENDIF
      END WITH
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD LinesCFDI( nFilas ) CLASS TFormHoteles
//------------------------------------------------------------------------------
  RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFacturasColumn1GetData( oSender, Value, nImage ) CLASS TFormHoteles

   DO CASE
      CASE Value == "P"; nImage:= 1; Value:=""
      CASE Value == "T"; nImage:= 2; Value:=""
      CASE Value == "X"; nImage:= 3; Value:=""
      OTHER
           nImage:= 1
  ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD FolioVentaExit( oSender, oNextCtl ) CLASS TFormHoteles
   IF ::oCbxTipoFactura:nIndex == 5 .AND. !Empty(::oIDCaja:Value)
   ELSE
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD Cancelar_Folio( oSender ) CLASS TFormHoteles

   IF ::oSQLFacturas:estatus == "C"
      IF MsgYesNo("DESEA VOLVER ACTIVAR LA FACTURA?", "CANCELACION" )
         ::oSQLFacturas:Edit()
         ::oSQLFacturas:estatus:= "A"
         ::oSQLFacturas:Update()
         ::oBrwFacturas:RefreshCurrent()
      ENDIF
   ELSE
      IF MsgYesNo("DESEA CANCELAR LA FACTURA?", "CANCELACION" )
         ::oSQLFacturas:Edit()
         ::oSQLFacturas:estatus:= "C"
         ::oSQLFacturas:Update()
         ::oBrwFacturas:RefreshCurrent()
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditCheckState( oSender ) CLASS TFormHoteles

RETURN ::oBrwDetalle:nLen > 0 .and. !::lClosed


//------------------------------------------------------------------------------
METHOD BtnDelCheckState( oSender ) CLASS TFormHoteles

RETURN ::oBrwDetalle:nLen > 0 .and. !::lClosed

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn1PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormHoteles

   IF !::oBrwDetalle:IsMultipleEdit() .and. !lCanceled
      ::oBrwDetalle:SetValue( 1, Value )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn2PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormHoteles

   If !::oBrwDetalle:IsMultipleEdit() .and. !lCanceled
      ::oBrwDetalle:SetValue( 2, Value )
   Endif

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn4PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormHoteles

   If !::oBrwDetalle:IsMultipleEdit() .and. !lCanceled
      ::oBrwDetalle:SetValue( 4, Value )
      ::CalculaLinea()
      ::CalculaTotal( .f. )
   Endif

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn7PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormHoteles
   LOCAL  nLenBrw

   IF !::oBrwDetalle:IsMultipleEdit() .and. !lCanceled
      ::oBrwDetalle:SetValue( 7, Value )
      ::CalculaLinea()
      ::CalculaTotal( .f. )

   ENDIF
   WITH OBJECT ::oBrwDetalle
        nLenBrw:= LEN( :aArrayData )
        IF :nArrayAt == nLenBrw
        ELSE
           :GoDown()
           :GoLeftMost()
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn4Exit( oSender, oGridEdit, oNextCtl ) CLASS TFormHoteles

   ::CalculaLinea()
   ::CalculaTotal( .F. )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn1Exit( oSender, oGridEdit, oNextCtl ) CLASS TFormHoteles

   ::ChkArticulo( oGridEdit )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn1Edit( oSender, Value, lMultiEdit ) CLASS TFormHoteles

   if ::lClosed
      return .f.
   Endif

RETURN Nil

// #include "hbcurl.ch"

//------------------------------------------------------------------------------
FUNCTION fHttpExecute(cxml)
   return nil

//------------------------------------------------------------------------------
METHOD ModImportarPedidos( oSender, Value ) CLASS TFormHoteles
   LOCAL aPedis, cSQLQuery, aDetalle, aReglones, aReglon, aRecord, aClientes

   WITH OBJECT TFormImportarPedidos()
        :cRFC_Cliente:= ::oClaveRFC:Value
        :cCVE_cliente:= ::oEditClaveCliente:Value
        :New()
        :ShowModal()
        IF :nModalResult == mrOK
           ::oFolioPedido:Value:= :cStringPedidos
           IF Len( :aPedidos ) > 0
              aReglones:= {}
              FOR EACH aPedis IN :aPedidos
                  IF aPedis[5] == "S"
                     cSQLQuery:= "SELECT id_item,nom_item,unidad,cantidad,precio,subtotal,descto1,"+ ;
                                 "descuento,iva,total,id_empresa,folio_pedido,id_linea "+ ;
                                 "FROM det_pedidos "+;
                                 "WHERE id_empresa='"+ AppData:cIDCompany + "' AND "+;
                                 "id_cliente='"      + ::oEditClaveCliente:Value  + "' AND " + ;
                                 "rfc_cliente='"     + ::oClaveRFC:Value + "' AND " + ;
                                 "folio_pedido='"+ aPedis[2] + "'"
                     aDetalle:= AppData:oSQLiteMain:QueryArray( cSQLQuery )
                     IF ValType( aDetalle ) == "A"
                        IF Len( aDetalle ) > 0
                           AAdd( aReglones, aDetalle )
                        ENDIF
                     ENDIF
                  ENDIF
              NEXT
              IF Len( aReglones ) > 0
                 ::oBrwDetalle:aArrayData:= {}
                 FOR EACH aReglon IN aReglones
                     FOR EACH aRecord IN aReglon
                     AAdd( ::oBrwDetalle:aArrayData, ;
                           { aRecord[1], ;  // Clave
                             aRecord[2], ;  // Nombre
                             aRecord[3], ;  // Unidad
                             aRecord[4], ;  // Cantidad
                             aRecord[5], ;  // Precio
                             aRecord[6], ;  // subtotal
                             aRecord[7], ;  // descto1
                             aRecord[8], ;  // Descuentos
                             aRecord[9], ;  // iva
                             aRecord[10] } )// total
                     NEXT
                 NEXT
                 FOR EACH aPedis IN :aPedidos
                     IF aPedis[5] == "S"
                        cSQLQuery:= "UPDATE mov_pedidos SET facturado='S'"+ ;
                                    "WHERE id_empresa='"+ AppData:cIDCompany + "' AND "+;
                                    "id_cliente='"      + ::oEditClaveCliente:Value  + "' AND " + ;
                                    "rfc_cliente='"     + ::oClaveRFC:Value + "' AND " + ;
                                    "folio_pedido='"    + aPedis[2] + "'"

                        aDetalle:= AppData:oSQLiteMain:Execute( cSQLQuery )
                      ENDIF
                 NEXT
                 ::oBrwDetalle:Refresh()
                 ::CalculaTotal( .F. )
              ENDIF
           ENDIF
        ENDIF
        :Close()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn3Create( oSender ) CLASS TFormHoteles
   WITH OBJECT oSender
          :nEditType      := beLISTBOX
          :aEditListText  := { "KILO", ;
                               "GRAMO", ;
                               "METRO LINEAL", ;
                               "METRO CUADRADO", ;
                               "METRO CUBICO",;
                               "PIEZA", ;
                               "CABEZA", ;
                               "LITRO", ;
                               "PAR", ;
                               "KILOWATT", ;
                               "MILLAR", ;
                               "JUEGO", ;
                               "KILOWATT/HORA", ;
                               "TONELADA", ;
                               "BARRIL", ;
                               "GRAMO NETO", ;
                               "DECENAS", ;
                               "CIENTOS", ;
                               "DOCENAS", ;
                               "CAJA", ;
                               "BOTELLA", ;
                               "NO APLICA" }

          :aEditListBound := { "KILO", "GRAMO", "METRO LINEAL", "METRO CUADRADO", "METRO CUBICO",;
                               "PIEZA", "CABEZA", "LITRO", "PAR", "KILOWATT", "MILLAR", "JUEGO", ;
                               "KILOWATT/HORA", "TONELADA", "BARRIL", "GRAMO NETO", "DECENAS", ;
                               "CIENTOS", "DOCENAS", "CAJA", "BOTELLA", "NO APLICA" }
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn3PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormHoteles

   IF !::oBrwDetalle:IsMultipleEdit() .and. !lCanceled
      ::oBrwDetalle:SetValue( 3, Value )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn5Exit( oSender, oGridEdit, oNextCtl ) CLASS TFormHoteles

   ::CalculaLinea()
   ::CalculaTotal( .f. )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn5PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormHoteles

   If !::oBrwDetalle:IsMultipleEdit() .and. !lCanceled
      ::oBrwDetalle:SetValue( 5, Value )
      ::CalculaLinea()
      ::CalculaTotal( .f. )
   Endif

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleColumn7Exit( oSender, oGridEdit, oNextCtl ) CLASS TFormHoteles
   ::CalculaTotal( .f. )
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleCheckState( oSender ) CLASS TFormHoteles
  IF ::oBrwDetalle:nLen > 0
     IF ! ::oBtnAceptar:lEnabled
        ::oBtnAceptar:lEnabled:= .T.
     ENDIF
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetallePastEof( oSender ) CLASS TFormHoteles

   WITH OBJECT ::oBrwDetalle
              // clave, nombre, unidad, cantidad, precio, subtotal, D1, DESCTOS, IVA, TOTAL
        AAdd( ::aCuartos, { "", "", "" } )
       :AddRow( { "", "", "", 1, 0, 0, 0, 0, 0, 0, .F., .F., 0 } )
       :Refresh( .t. )
       :GoBottom()
       :SetFocus()
       :Edit()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetallePostEdit( oSender, lCanceled, nKey ) CLASS TFormHoteles

   WITH OBJECT oSender
      IF oSender:IsMultipleEdit()
         IF Empty( :aCols[ 1 ]:Value )
            :DelRow()
         ELSEIF !lCanceled
            :SetValue( 1, :aCols[ 1 ]:Value ) // clave
            :SetValue( 3, :aCols[ 3 ]:Value ) // unidad
            :SetValue( 4, :aCols[ 4 ]:Value ) // cantidad
            :SetValue( 5, :aCols[ 5 ]:Value ) // precio5
            :SetValue( 7, :aCols[ 7 ]:Value ) // % des
         ENDIF
      ENDIF
   END WITH

RETURN Nil

//--------------------------------------------------------------------------
METHOD GetDescuento( nLinea, lRefresh ) CLASS TFormHoteles
   LOCAL nDto

   DEFAULT nLinea   TO ::oBrwDetalle:nArrayAt
   DEFAULT lRefresh TO .t.

   nDto := 0

   IF !Empty( ::oDescto:Value )
      nDto:= ::oDescto:Value
   ENDIF

   WITH OBJECT ::oBrwDetalle
      IF :GetValue( 7, nLinea ) != nDto
         :SetValue( 7, nDto, nLinea )
         :aArrayData[ nLinea, 7 ] := nDto
         IF lRefresh
            :Refresh()
         ENDIF
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaLinea( nLinea, lRefresh ) CLASS TFormHoteles
   Local nPrecio, nCantidad, nDescto, nSubTotal, nTotal, nIVA, nDescuento, nImporte
   LOCAL nImporteIVA, nPrecioVenta, nISH

   DEFAULT lRefresh TO .t.

   WITH OBJECT ::oBrwDetalle
        DEFAULT nLinea TO :nArrayAt
        nIVA       := 0
        nDescto    := 0
        nDescuento := 0
        nImporteIVA:= 0
        nTotal     := 0

        // nTotal    := Round ( nCantidad * nPrecio  * ( ( 100 - nDto ) / 100 ), 2 )

        nCantidad := :GetValue( 4, nLinea )
        nPrecio   := :GetValue( 5, nLinea )
        nDescto   := :GetValue( 7, nLinea )

        IF ValType( nCantidad ) != "N"
           nCantidad:= 0
        ENDIF
        IF ValType( nPrecio ) != "N"
           nPrecio:= 0
        ENDIF

        nImporte  := nCantidad * nPrecio

        :SetValue( 6, nImporte, nLinea )
        :SetValue( 8, nDescuento, nLinea )

        nSubTotal:= nImporte - nDescuento

        IF ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ] != NIL
           IF ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ] > 0
              nImporteIVA:= nSubTotal * ( ::oBrwDetalle:aArrayData[ ::oBrwDetalle:nArrayAt, 13 ] / 100 )
           ENDIF
        ENDIF

        :SetValue(  9, nImporteIVA, nLinea )
        :SetValue( 10, nSubTotal, nLinea )

        IF lRefresh
           :Refresh()
        ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaTotal( lRefreshBrw, lGetDto, lSIA ) CLASS TFormHoteles
   LOCAL nTotal := 0, nFor, nSumaSubTotal, nSumaIVA, nSumaDesctos, nSumaTotal
   LOCAL nSumaImporte, nImpuestoISH

   DEFAULT lRefreshBrw TO .f.
   DEFAULT lGetDto TO .f.
   DEFAULT lSIA TO .F.

   ::oSubTotal:value:= 0
   ::oTotalIVA:value:= 0
   ::oDescuento:value:= 0
   ::oTotal:value:= 0

   nSumaSubTotal:= 0
   nSumaIVA     := 0
   nSumaDesctos := 0
   nSumaTotal   := 0
   nSumaImporte := 0
   nImpuestoISH := 0

   WITH OBJECT ::oBrwDetalle
        FOR nFor := 1 To Len( :aArrayData )
           IF lGetDto
              // ::GetDescuento( nFor, .F. )
           ENDIF
           // nSumaSubTotal+= :GetValue( 10, nFor )
           nSumaSubTotal+= :GetValue( 6, nFor )
           nSumaDesctos += :GetValue( 8, nFor )
           IF ::oSQLEmpresas:IVA > 0
              nSumaIVA  += :GetValue( 9, nFor )
           ENDIF
           nSumaTotal   += :GetValue( 10, nFor )
        NEXT
        IF lRefreshBrw
           :Refresh()
        ENDIF
        ::oSubTotal:value  := nSumaSubTotal
        IF ::oCbxTipoFactura:nIndex == 5
           IF ::oDbfDSMasterRem:Seek( AllTrim(::oIDCaja:value) + Str( ::oFolioVenta:Value, 7 ) )
              nSumaIVA          := ::oDbfDSMasterRem:IVA
              nSumaDesctos      := ::oDbfDSMasterRem:TDESCTO
              nSumaTotal        := ( nSumaSubTotal - nSumaDesctos ) + nSumaIVA
           ELSE
              nSumaIVA          := 0
              nSumaDesctos      := 0
              nSumaTotal        := 0
           ENDIF
           ::oTotalIVA:Value := nSumaIVA
           ::oDescuento:value:= nSumaDesctos
           ::oTotal:Value    := nSumaTotal
        ELSE
           ::oDescuento:value := nSumaDesctos
           IF ::oSQLEmpresas:IVA > 0
              ::oTotalIVA:Value  := nSumaIVA
           ENDIF
           ::oTotal:Value:= nSumaSubTotal+nSumaIVA
        ENDIF
   END WITH
   nImpuestoISH:= nSumaTotal * ( ::oSQLEmpresas:ISH / 100 )
   ::oTotalImpuestoLocal:Value:= Round(nImpuestoISH,2)
   ::oTotal:Value   := Round(nSumaSubTotal + nSumaIVA + nImpuestoISH,2)

RETURN NIL


//------------------------------------------------------------------------------
METHOD ImprimirFactura( oSender ) CLASS TFormHoteles

    ::nDevice:= 1

    ::FacturaImpresa( oSender )

RETURN Nil

//------------------------------------------------------------------------------
METHOD Timbrar_XML( oSender ) CLASS TFormHoteles
  LOCAL lTimbrado

  lTimbrado:= .F.
  IF ::oBrwFacturas:nRowSel > 0
     IF ::oSQLFacturas:RecCount() > 0
        IF ::oSQLFacturas:UUID == NIL .OR. Empty( ::oSQLFacturas:UUID )
           IF MsgNoYes( "DESEA GENERAR y TIMBRAR LA FACTURA ELECTRONICA" )
              lTimbrado:= Crear_CFDI_Hoteles( ::oSQLFacturas:FOLIO_FACTURA)
           ENDIF
           IF lTimbrado

              ::nDevice:= 2
              ::FacturaImpresa( oSender )

           ENDIF
           ::oSQLFacturas:Refresh()
           ::oBrwFacturas:Refresh()
        ELSE
           wapi_messagebox( ,"FACTURA TIMBRADA", "FACTURA CFDI" )
        ENDIF
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD Cancelar_CFDI() CLASS TFormHoteles
  LOCAL cRespuesta

  IF MsgNoYes( "DESEA CONTINUAR CON EL PROCESO DE CANCELACION DEL CFDI" + HB_EOL() + ;
               "RFC: < "+ AllTrim(::oSQLFacturas:RFC_CLIENTE) + ">  CLIENTE: "+ AllTrim(::oSQLFacturas:NOM_CLIENTE) )
     IF MsgNoYes( "ESTA SEGURO QUE DESEA CANCELAR EL CFDI" + HB_EOL() + ;
                   "RFC: < "+ AllTrim(::oSQLFacturas:RFC_CLIENTE) + ">  CLIENTE: "+ AllTrim(::oSQLFacturas:NOM_CLIENTE) )
        WaitOn( "Enviando cancelacion UUID: "+AllTrim(::oSQLFacturas:UUID) )

        WaitOff()
        cRespuesta:= AllTrim(MemoRead("ultimaCancelacion.txt"))

        wapi_messagebox( ,cRespuesta, "Respuesta del SAT" )
        IF At( "CANCELADO CORRECTAMENTE", cRespuesta ) > 0
           ::oSQLFacturas:Edit()
           ::oSQLFacturas:ESTATUS:= "X"
           ::oSQLFacturas:Update()
        ENDIF

     ENDIF
  ENDIF

  RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnRoomClick( oSender ) CLASS TFormHoteles

  ::oBVHotel:lEnabled:= .T.
  ::oEditHabitacion:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveRoomClick( oSender ) CLASS TFormHoteles

   ::aCuartos[ ::oBrwDetalle:nArrayAt, 1 ]:= ::oEditHabitacion:Value
   ::aCuartos[ ::oBrwDetalle:nArrayAt, 2 ]:= ::oFechaEntrada:Value
   ::aCuartos[ ::oBrwDetalle:nArrayAt, 3 ]:= ::oFechaSalida:Value
   ::oBVHotel:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormHoteles

   IF lBookMarkChanged
      //::oNotas:Value:= ::aNotas[ ::oBrwDetalle:nArrayAt ]
      IF ::aCuartos != NIL
         IF Len( ::aCuartos ) > 0
            ::oEditHabitacion:Value:= ::aCuartos[ ::oBrwDetalle:nArrayAt, 1 ]
            ::oFechaEntrada:Value  := ::aCuartos[ ::oBrwDetalle:nArrayAt, 2 ]
            ::oFechaSalida:Value   := ::aCuartos[ ::oBrwDetalle:nArrayAt, 3 ]
         ENDIF
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleKeyUp( oSender, nKey, nFlags ) CLASS TFormHoteles
 IF nKey == VK_DOWN

 ENDIF
RETURN Nil


#INCLUDE "FastRepH.ch"

/*-----------------------------------------------------------------------------------------------*/
METHOD FacturaImpresa() CLASS TFormHoteles
/*-----------------------------------------------------------------------------------------------*/
 LOCAL cNumero, cFechaFactura, cLugarExpedicion, cNombreCliente, xVarAuxiliar, h, hXML, cMes_Anio, oFR
 LOCAL cDirXML, cFileXML, cDomCliente, cFileQR, cFilePDF, x, cStr, cSelect, np, nCol, aDetalle, cDirPDF
 LOCAL nLenDetalle, cEmpresaNombre, cEmpresaRazon, cEmpresaRFC, cEmpresaCalle, cEmpresaColonia, cCadenaOriginal
 LOCAL cEmpresaLocalidad, cEmpresaTelefono, cFolioFactura, cFolioFiscal, cFechaTimbrado, cClienteRFC, cNameDir
 LOCAL cCertificadoSAT, cCertificadoCFD, cSelloCFD, cSelloSAT, cFormaDePago, cMetodoDePago, cCuentaDePago
 LOCAL cSubTotalFactura, cIvaFactura, cTotalFactura, cCadenaQR, cImpuestoISH, cEmpresaRegimen, cObservaciones
 LOCAL lPathXML, lPathPDF

 cEmpresaNombre:= ""
 cEmpresaRazon := ""
 cEmpresaRFC   := ""
 cEmpresaCalle := ""
 cEmpresaColonia:= ""
 cEmpresaLocalidad:= ""
 cEmpresaTelefono := ""
 cEmpresaRegimen  := ""
 cFolioFactura    := ""
 cFolioFiscal     := ""
 cFolioFiscal     := ""
 cFechaTimbrado   := ""
 cCertificadoSAT  := ""
 cCertificadoCFD  := ""
 cSelloCFD        := ""
 cSelloSAT        := ""
 cFormaDePago     := ""
 cMetodoDePago    := ""
 cCuentaDePago    := ""
 cClienteRFC      := ""
 cCadenaOriginal  := ""
 cSubTotalFactura := ""
 cIvaFactura      := ""
 cTotalFactura    := ""
 cImpuestoISH     := ""
 cNombreCliente   := ""
 cObservaciones   := ""

  cSelect:= "SELECT id_item,unidad,nom_item,cantidad,precio,total," + ;
                   "habitacion,fecha_entrada,fecha_salida FROM det_hoteles " + ;
           "WHERE id_empresa='"  + ::oSQLFacturas:id_empresa + "' " + ;
           "AND folio_factura='" + ::oSQLFacturas:folio_factura + "'"

  aDetalle:= AppData:oSQLiteMain:QueryArray( cSelect )

  cMes_Anio:= Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA) ) + "_" + ;
             StrZero( YEAR( ::oSQLFacturas:FECHA_FACTURA), 4 )

  cDirXML:= SetGetDirXML( cMes_Anio )
  cDirPDF:= SetGetDirPDF( cMes_Anio )

  cFileQR    := cDirXML + "\" + ;
                AllTrim( ::oSQLEmpresas:NIF) + ;
                AllTrim( ::oSQLFacturas:SERIE) + ;
                AllTrim( ::oSQLFacturas:FOLIO_FACTURA) + ".BMP"

  cFileXML   := cDirXML + "\" + ;
                AllTrim( ::oSQLEmpresas:NIF) + ;
                AllTrim( ::oSQLFacturas:SERIE) + ;
                AllTrim( ::oSQLFacturas:FOLIO_FACTURA) + ".XML"

  h:= 0
  hXML:= cfdi_xml_cargar( h, cFileXML )
  if ! hb_isPointer( hXML )
     MsgStop( "ERROR! No es posible abrir el archivo XML" + CRLF + cFileXML )
     RETURN .F.
  ENDIF

  IF cfdi_uuid( hXML ) != NIL
     IF !Empty( AllTrim( cfdi_uuid( hXML ) ) )
        cCadenaQR:= "?re=" + AllTrim(::oSQLEmpresas:NIF)         + ;
                    "&rr=" + ALLTRIM(::oSQLFacturas:RFC_CLIENTE)  + ;
                    "&tt=" + AllTrim(Str(::oSQLFacturas:TOTAL)) + ;
                    "&id=" + cfdi_uuid( hXML )
        IF File( cFileQR )
           FErase( cFileQR )
        ENDIF
        Generar_QR( cFileQR, cCadenaQR )
      ELSE
        cFileQR:= Application:cDirectory + "\BITMAPS\WithOutSeal.PNG"
      ENDIF
  ELSE
     cFileQR:= Application:cDirectory + "\BITMAPS\WithOutSeal.PNG"
  ENDIF

  IF ::oSQLFacturas:NOTAS != NIL
     cObservaciones:= AllTrim( ::oSQLFacturas:NOTAS )
  ENDIF

 cEmpresaNombre:= ::oSQLEmpresas:NOMBRE
 cEmpresaRazon := ::oSQLEmpresas:NOMBRE_COMERCIAL
 cEmpresaRFC   := ::oSQLEmpresas:NIF
 cEmpresaCalle := ::oSQLEmpresas:CALLE

 IF ::oSQLEmpresas:NO_EXT != NIL
    cEmpresaCalle+= " "+::oSQLEmpresas:NO_EXT
 ENDIF
 IF ::oSQLEmpresas:NO_INT != NIL
    cEmpresaCalle+= " "+::oSQLEmpresas:NO_INT
 ENDIF
 cEmpresaColonia:= ::oSQLEmpresas:COLONIA + " CP: " + ::oSQLEmpresas:CODPOS
 cEmpresaCalle  += " " + cEmpresaColonia

 cEmpresaLocalidad:= ::oSQLEmpresas:LOCALIDAD + " " + ::oSQLEmpresas:MUNICIPIO
 cEmpresaLocalidad+= " "+ ::oSQLEmpresas:ESTADO + ", " + ::oSQLEmpresas:PAIS
 cEmpresaTelefono := ::oSQLEmpresas:TELEFONO1 + " " + ::oSQLEmpresas:TELEFONO2

 cNumero:= Num2Letras( ::oSQLFacturas:TOTAL )
 cClienteRFC:= ::oSQLFacturas:RFC_CLIENTE
 cNombreCliente:= AllTrim(::oSQLFacturas:NOM_CLIENTE)

 cFechaFactura:= SUBSTR( DToC(::oSQLFacturas:FECHA_FACTURA),7,4) +"-" + ;
                 SUBSTR( DToC(::oSQLFacturas:FECHA_FACTURA),4,2) + "-"+ ;
                 SubStr( DToC(::oSQLFacturas:FECHA_FACTURA),1,2) + "T" + ::oSQLFacturas:HORA_FACTURA

 cDomCliente:= AllTrim(::oSQLFacturas:DOM_CLIENTE)

 cLugarExpedicion:= AllTrim(::oSQLEmpresas:MUNICIPIO) +", " + ;
                    AllTrim(::oSQLEmpresas:ESTADO)

  IF !Empty(::oSQLFacturas:NUM_EXT_CLIENTE)
     cDomCliente+= " " + AllTrim(::oSQLFacturas:NUM_EXT_CLIENTE)
  ENDIF
  IF !Empty(::oSQLFacturas:NUM_INT_CLIENTE)
     cDomCliente+= " " + AllTrim(::oSQLFacturas:NUM_INT_CLIENTE)
  ENDIF
  IF !Empty(::oSQLFacturas:COL_CLIENTE)
      cDomCliente+= CRLF + AllTrim(::oSQLFacturas:COL_CLIENTE)
  ENDIF
  IF !Empty(::oSQLFacturas:CODPOS_CLIENTE)
      cDomCliente+= " " + AllTrim(::oSQLFacturas:CODPOS_CLIENTE)
  ENDIF
  IF !Empty(::oSQLFacturas:LOC_CLIENTE)
      cDomCliente+= CRLF + AllTrim(::oSQLFacturas:LOC_CLIENTE)
  ENDIF
  IF !Empty(::oSQLFacturas:MUN_CLIENTE)
      cDomCliente+= " " + AllTrim(::oSQLFacturas:MUN_CLIENTE)
  ENDIF
  IF !Empty(::oSQLFacturas:EDO_CLIENTE)
      cDomCliente+= " " + AllTrim(::oSQLFacturas:EDO_CLIENTE)
  ENDIF

  cSubTotalFactura := AllTrim(Str(::oSQLFacturas:SUBTOTAL,14,2))
  cIvaFactura      := AllTrim(Str(::oSQLFacturas:IVA,14,2))
  cTotalFactura    := AllTrim(Str(::oSQLFacturas:TOTAL,14,2))
  cImpuestoISH     := AllTrim(Str(::oSQLFacturas:ISH,14,2))

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante", "subTotal" )
 IF !Empty( xVarAuxiliar )
    cSubTotalFactura:= xVarAuxiliar
 ENDIF

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado", "importe" )
 IF !Empty( xVarAuxiliar )
    cIvaFactura:= xVarAuxiliar
 ENDIF

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante", "total" )
 IF !Empty( xVarAuxiliar )
    cTotalFactura:= xVarAuxiliar
 ENDIF

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante", "fecha" )
 IF !Empty( xVarAuxiliar )
    cFechaFactura:= xVarAuxiliar
 ENDIF

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante", "formaDePago" )
 IF !Empty( xVarAuxiliar )
    cFormaDePago:= xVarAuxiliar
 ENDIF

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante", "metodoDePago" )
 IF !Empty( xVarAuxiliar )
    cMetodoDePago:= xVarAuxiliar
 ENDIF

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante", "NumCtaPago" )
 IF !Empty( xVarAuxiliar )
    cCuentaDePago:= xVarAuxiliar
 ENDIF

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante", "LugarExpedicion" )
 IF !Empty( xVarAuxiliar )
    cLugarExpedicion:= xVarAuxiliar
 ENDIF

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante","noCertificado" )
 IF !Empty( xVarAuxiliar )
    cCertificadoCFD:= xVarAuxiliar
 ENDIF

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Emisor/cfdi:RegimenFiscal", "Regimen" )
 IF !Empty( xVarAuxiliar )
     cEmpresaRegimen:= xVarAuxiliar
 ENDIF

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Receptor", "nombre" )
 IF !Empty( xVarAuxiliar )
     cNombreCliente:= xVarAuxiliar
 ENDIF

 xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Receptor/cfdi:Domicilio", "calle" )
 IF !Empty( xVarAuxiliar )
     cDomCliente:= xVarAuxiliar
 ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Receptor/cfdi:Domicilio", "noExterior" )
  IF !Empty( xVarAuxiliar )
     cDomCliente+= " " + xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Receptor/cfdi:Domicilio", "noInterior" )
  IF !Empty( xVarAuxiliar )
     cDomCliente+= " " + xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Receptor/cfdi:Domicilio", "colonia" )
  IF !Empty( xVarAuxiliar )
      cDomCliente+= " " + xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Receptor/cfdi:Domicilio",  "codigoPostal" )
  IF !Empty( xVarAuxiliar )
     cDomCliente+= " " + xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Receptor/cfdi:Domicilio",  "municipio" )
  IF !Empty( xVarAuxiliar )
     cDomCliente+= " " + xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Receptor/cfdi:Domicilio", "estado" )
  IF !Empty( xVarAuxiliar )
     cDomCliente+= " " + xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Receptor/cfdi:Domicilio","pais" )
  IF !Empty( xVarAuxiliar )
     cDomCliente+= " " + xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","UUID" )
  IF !Empty( xVarAuxiliar )
     cFolioFiscal:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","FechaTimbrado" )
  IF !Empty( xVarAuxiliar )
     cFechaTimbrado:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","noCertificadoSAT" )
  IF !Empty( xVarAuxiliar )
     cCertificadoSAT:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","selloCFD" )
  IF !Empty( xVarAuxiliar )
     cSelloCFD:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","selloSAT" )
  IF !Empty( xVarAuxiliar )
     cSelloSAT:= xVarAuxiliar
  ENDIF

  cCadenaOriginal:= cfdi_cadena_original( hXML )
  cImpuestoISH   := AllTrim(Str(::oSQLFacturas:ISH,12,2))

  cFolioFactura:= Alltrim(::oSQLFacturas:SERIE) +  " " + ::oSQLFacturas:FOLIO_FACTURA
  nLenDetalle:= Len( aDetalle )

  oFR := frReportManager():New()

  oFR:LoadLangRes( "Reportes\Spanish.xml" )
  oFR:SetIcon( 1 )

  oFR:SetTitle( "Factura Electrónica" )

  oFR:SetUserDataSet( "DETALLE","ID_ITEM;UNIDAD;NOM_ITEM;CANTIDAD;PRECIO;TOTAL;HABITA;ENTRADA;SALIDA",;
                    {||np:= 1}, ;                   //--> bGoTop
                    {||np++ }, ;              //--> bSkipPlus
                    {||np-- }, ;              //--> bSkipMinus
                    {||np > nLenDetalle }, ;        //--> bCheckEOF
                    {|aField|nCol := IIF( aField == "ID_ITEM", 1,;
                                    IIF( aField == "UNIDAD",  2,;
                                    IIF( aField == "NOM_ITEM",3,;
                                    IIF( aField == "CANTIDAD",4,;
                                    IIF( aField == "PRECIO",  5,;
                                    IIF( aField == "TOTAL",   6, ;
                                    IIF( aField == "HABITA",  7, ;
                                    IIF( aField == "ENTRADA", 8, ;
                                    IIF( aField == "SALIDA",  9, ))))))))), ;
                                    aDetalle[np, nCol] } )

  oFR:LoadFromFile( "Reportes\CFDI_HOTELES.FR3" )

  oFR:AddVariable( "CFDI", "cObservaciones", ("'" + cObservaciones + "'") )
  oFR:AddVariable( "CFDI", "cNombreCliente", ("'" + cNombreCliente + "'") )
  oFR:AddVariable( "CFDI", "cFechaEmision",  ("'" + cFechaFactura + "'") )
  oFR:AddVariable( "CFDI", "cDomCliente"  ,  ("'" + cDomCliente + "'") )
  oFR:AddVariable( "CFDI", "cExpedicion"  ,  ("'" + cLugarExpedicion + "'") )
  oFR:AddVariable( "CFDI", "cQRFile"      ,  ("'" + cFileQR + "'"  ) )
  oFR:AddVariable( "CFDI", "cNumeroLetras",  ("'" + cNumero + "'" )  )

  oFR:AddVariable( "CFDI", "cEmpresaNombre", ("'" + cEmpresaNombre + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaRazon",  ("'" + cEmpresaRazon + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaRFC",    ("'" + cEmpresaRFC + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaCalle",  ("'" + cEmpresaCalle + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaColonia",  ("'" + cEmpresaColonia + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaLocalidad",  ("'" + cEmpresaLocalidad + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaTelefono",  ("'" + cEmpresaTelefono + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaRegimen",  ("'" + cEmpresaRegimen + "'" )  )

  oFR:AddVariable( "CFDI", "cFolioFactura",  ("'" + cFolioFactura + "'" )  )
  oFR:AddVariable( "CFDI", "cFolioFiscal",  ("'" + cFolioFiscal + "'" )  )
  oFR:AddVariable( "CFDI", "cFechaTimbrado",  ("'" + cFechaTimbrado + "'" )  )
  oFR:AddVariable( "CFDI", "cCertificadoSAT",  ("'" + cCertificadoSAT + "'" )  )
  oFR:AddVariable( "CFDI", "cCertificadoCFD",  ("'" + cCertificadoCFD + "'" )  )
  oFR:AddVariable( "CFDI", "cSelloCFD",  ("'" + cSelloCFD + "'" )  )
  oFR:AddVariable( "CFDI", "cSelloSAT",  ("'" + cSelloSAT + "'" )  )
  oFR:AddVariable( "CFDI", "cFormaDePago",  ("'" + cFormaDePago  + "'" )  )
  oFR:AddVariable( "CFDI", "cMetodoDePago",  ("'" + cMetodoDePago  + "'" )  )
  oFR:AddVariable( "CFDI", "cCuentaDePago",  ("'" + cCuentaDePago  + "'" )  )
  oFR:AddVariable( "CFDI", "cClienteRFC",  ("'" + cClienteRFC  + "'" )  )
  oFR:AddVariable( "CFDI", "cCadenaOriginal",  ("'" + cCadenaOriginal + "'" )  )
  oFR:AddVariable( "CFDI", "cSubTotalFactura",  ("'" + cSubTotalFactura  + "'" )  )
  oFR:AddVariable( "CFDI", "cIvaFactura",  ("'" + cIvaFactura  + "'" )  )
  oFR:AddVariable( "CFDI", "cImpuestoISH", ("'" + cImpuestoISH + "'") )
  oFR:AddVariable( "CFDI", "cTotalFactura",  ("'" + cTotalFactura + "'" )  )

  oFR:AddFunction( "Function Left( aParam: String, nCount : Integer ): String", "[x]Harbour", "Extracts characters from the left side of a string" )
  oFR:AddFunction( "Function Round( nNumber: Double, nDecimals : Integer ): Double", "[x]Harbour", "Rounds a numeric value to a specified number of digits " )
  oFR:AddFunction( "Function CStr( uValue : Variant ): String", "[x]Harbour", "Converts a value to a character string." )
  oFR:AddFunction( "Function SubStr( cValue : String, nStart : Integer, nCount : Integer ): String", "[x]Harbour", "Extracts a substring from a character string." )
  oFR:AddFunction( "Function At( cSearch : String, cString : String, , nStart : Integer, nEnd : Integer ): Integer", "Locates the position of a substring within a character string" )
  oFR:AddFunction( "Function OemToAnsi( cCadena : String ) : String" , "[x]Harbour", "Convierte una cadena de Oem a Ansi"  )
  oFR:AddFunction( "Function AnsiToOem( cCadena : String  ) : String" , "[x]Harbour", "Convierte una cadena de Ansi a Oem"  )
  oFR:AddFunction( "Function HB_UTF8TOSTR( cString : String, cCPID : String = EmptyVar) : String" , "[x]Harbour", "Convierte UTF8 a CP" )
  oFR:AddFunction( "Function HB_STRTOUTF8( cString : String, cCPID : String = EmptyVar) : String" , "[x]Harbour", "Convierte CP a UTF8" )
  oFR:AddFunction( "Function Val( cNumber : String ) : Integer","[x]Harbour", "Convierte un string en un numérico" )

  oFR:SetProperty( "PDFExport", "Compressed", .T. )
  oFR:SetProperty( "PDFExport", "EmbeddedFonts", .T. )
  oFR:SetProperty( "PDFExport" ,"PrintOptimized",.T.)
  oFR:SetProperty( "PDFExport", "OpenAfterExport", .F. )
  oFR:SetProperty( "PDFExport", "Outline", .T. )
  oFR:SetProperty( "PDFExport", "Title", "CFDI: "+cFolioFiscal )
  oFR:SetProperty( "PDFExport", "Author", AllTrim( ::oSQLEmpresas:NOMBRE ) )
  oFR:SetProperty( "PDFExport", "Subject", "Factura Electrónica" )
  oFR:SetProperty( "PDFExport", "Creator", AllTrim( ::oSQLEmpresas:NOMBRE_COMERCIAL ) )

  oFR:PreviewOptions:SetAllowEdit(.F.)

  oFR:PreviewOptions:SetButtons(FR_PB_PRINT + FR_PB_EXPORT + FR_PB_ZOOM + FR_PB_FIND + FR_PB_OUTLINE + FR_PB_PAGESETUP + FR_PB_TOOLS + FR_PB_EDIT +FR_PB_NAVIGATOR + 2048)
  oFR:PreviewOptions:SetZoomMode(FR_ZM_WHOLEPAGE)

  IF ::nDevice == 1
     oFR:ShowReport()
     // oFR:DesignReport()
  ELSE
    cFilePDF:= cDirPDF + "\" + ;
                   AllTrim( ::oSQLEmpresas:NIF) + ;
                   AllTrim( ::oSQLFacturas:SERIE) + ;
                   AllTrim( ::oSQLFacturas:FOLIO_FACTURA) + ".PDF"

    oFR:PrepareReport()
    oFR:SetProperty( "PDFExport" ,"FileName", cFilePDF )
    oFR:SetProperty( "PDFExport" ,"ShowDialog",.f.)
    oFR:SetProperty( "PDFExport" ,"ShowProgress",.f.)

    oFR:DoExport( "PDFExport" )
  ENDIF
  oFR:ClearDataSets()

  cEmpresaNombre   := ""
  cEmpresaRazon    := ""
  cEmpresaRFC      := ""
  cEmpresaCalle    := ""
  cEmpresaColonia  := ""
  cEmpresaLocalidad:= ""
  cEmpresaTelefono := ""
  cEmpresaRegimen  := ""

  cFolioFactura    := ""
  cFolioFiscal     := ""
  cFolioFiscal     := ""
  cFechaTimbrado   := ""
  cCertificadoSAT  := ""
  cCertificadoCFD  := ""
  cSelloCFD        := ""
  cSelloSAT        := ""
  cFormaDePago     := ""
  cMetodoDePago    := ""
  cCuentaDePago    := ""
  cClienteRFC      := ""
  cCadenaOriginal  := ""
  cSubTotalFactura := ""
  cIvaFactura      := ""
  cTotalFactura    := ""
  cImpuestoISH     := ""
  cNombreCliente   := ""
  cObservaciones   := ""

  oFR:AddVariable( "CFDI", "cObservaciones", ("'" + cObservaciones + "'") )
  oFR:AddVariable( "CFDI", "cNombreCliente", ("'" + cNombreCliente + "'") )
  oFR:AddVariable( "CFDI", "cFechaEmision",  ("'" + cFechaFactura + "'") )
  oFR:AddVariable( "CFDI", "cDomCliente"  ,  ("'" + cDomCliente + "'") )
  oFR:AddVariable( "CFDI", "cExpedicion"  ,  ("'" + cLugarExpedicion + "'") )
  oFR:AddVariable( "CFDI", "cQRFile"      ,  ("'" + cFileQR + "'"  ) )
  oFR:AddVariable( "CFDI", "cNumeroLetras",  ("'" + cNumero + "'" )  )

  oFR:AddVariable( "CFDI", "cEmpresaNombre", ("'" + cEmpresaNombre + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaRazon",  ("'" + cEmpresaRazon + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaRFC",    ("'" + cEmpresaRFC + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaCalle",  ("'" + cEmpresaCalle + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaColonia",  ("'" + cEmpresaColonia + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaLocalidad",  ("'" + cEmpresaLocalidad + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaTelefono",  ("'" + cEmpresaTelefono + "'" )  )
  oFR:AddVariable( "CFDI", "cEmpresaRegimen",  ("'" + cEmpresaRegimen + "'" )  )

  oFR:AddVariable( "CFDI", "cFolioFactura",  ("'" + cFolioFactura + "'" )  )
  oFR:AddVariable( "CFDI", "cFolioFiscal",  ("'" + cFolioFiscal + "'" )  )
  oFR:AddVariable( "CFDI", "cFechaTimbrado",  ("'" + cFechaTimbrado + "'" )  )
  oFR:AddVariable( "CFDI", "cCertificadoSAT",  ("'" + cCertificadoSAT + "'" )  )
  oFR:AddVariable( "CFDI", "cCertificadoCFD",  ("'" + cCertificadoCFD + "'" )  )
  oFR:AddVariable( "CFDI", "cSelloCFD",  ("'" + cSelloCFD + "'" )  )
  oFR:AddVariable( "CFDI", "cSelloSAT",  ("'" + cSelloSAT + "'" )  )
  oFR:AddVariable( "CFDI", "cFormaDePago",  ("'" + cFormaDePago  + "'" )  )
  oFR:AddVariable( "CFDI", "cMetodoDePago",  ("'" + cMetodoDePago  + "'" )  )
  oFR:AddVariable( "CFDI", "cCuentaDePago",  ("'" + cCuentaDePago  + "'" )  )
  oFR:AddVariable( "CFDI", "cClienteRFC",  ("'" + cClienteRFC  + "'" )  )
  oFR:AddVariable( "CFDI", "cCadenaOriginal",  ("'" + cCadenaOriginal + "'" )  )
  oFR:AddVariable( "CFDI", "cSubTotalFactura",  ("'" + cSubTotalFactura  + "'" )  )
  oFR:AddVariable( "CFDI", "cIvaFactura",  ("'" + cIvaFactura  + "'" )  )
  oFR:AddVariable( "CFDI", "cImpuestoISH", ("'" + cImpuestoISH + "'") )
  oFR:AddVariable( "CFDI", "cTotalFactura",  ("'" + cTotalFactura + "'" )  )

  oFR:DestroyFr()

RETURN Nil

//------------------------------------------------------------------------------
METHOD Generar_PDF_32( oSender ) CLASS TFormHoteles
  LOCAL cMES_ANIO, cDirXML, cDirPDF, cFileXML, cFilePDF, cFileQR1, cFileQR2, lGenerar
  LOCAL cPDFBrowser

  IF ::oSQLFacturas:RecCount() > 0

     cMES_ANIO:= Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA) ) + "_" + ;
                 StrZero( YEAR( ::oSQLFacturas:FECHA_FACTURA), 4 )

     cDirXML:= SetGetDirXML( cMES_ANIO )
     cDirPDF:= SetGetDirPDF( cMES_ANIO )

     cFilePDF:= cDirPDF + "\" + ;
                   AllTrim(::oSQLEmpresas:NIF) + ;
                   AllTrim(::oSQLFacturas:SERIE) + ;
                   AllTrim(::oSQLFacturas:FOLIO_FACTURA) + ".PDF"

     cPDFBrowser:= "file://" + ;
                   cDirPDF + "\" + ;
                   AllTrim(::oSQLEmpresas:NIF) + ;
                   AllTrim(::oSQLFacturas:SERIE) + ;
                   AllTrim(::oSQLFacturas:FOLIO_FACTURA) + ".PDF"

     cFileQR1:= cDirXML + "\" + ;
               AllTrim(::oSQLEmpresas:NIF) + ;
               AllTrim(::oSQLFacturas:SERIE) + ;
               AllTrim(::oSQLFacturas:FOLIO_FACTURA) + ".BMP"

     IF !File( cFilePDF )
        ::nDevice:= 2
        ::FacturaImpresa()
     ELSE
        FErase( cFilePDF )
        ::nDevice:= 2
        ::FacturaImpresa()
     ENDIF
     WITH OBJECT TFormViewPDF():New(Self)
          :oOcx:Navigate( cPDFBrowser )
          :oNoEdit:value:= cPDFBrowser
          :ShowModal()
     END WITH

  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD VerArchivoXML( oSender ) CLASS TFormHoteles
  LOCAL cMES_ANIO, cDirXML, cDirPDF, cFileXML, cFilePDF, cFileQR1, cFileQR2, lGenerar
  LOCAL cPDFBrowser

  IF ::oSQLFacturas:RecCount() > 0
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BVTimbradoClick( oSender ) CLASS TFormHoteles
   wapi_messagebox( ,"EN CONSTRUCCION", "FACTURA CFDI" )
RETURN Nil

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormHoteles
  LOCAL cMES_ANIO, cDirPDF

  cMES_ANIO:= Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA) ) + "_" + ;
              StrZero( YEAR( ::oSQLFacturas:FECHA_FACTURA), 4 )

  cDirPDF:= SetGetDirPDF( cMES_ANIO )

  ShellExecute(, "explore", cDirPDF,,, SW_SHOWNORMAL)

RETURN Nil

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormHoteles
  LOCAL cMES_ANIO, cDirXML

  cMES_ANIO:= Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA) ) + "_" + ;
              StrZero( YEAR( ::oSQLFacturas:FECHA_FACTURA), 4 )

  cDirXML:= SetGetDirXML( cMES_ANIO )

  ShellExecute(, "explore", cDirXML,,, SW_SHOWNORMAL)

RETURN Nil

//------------------------------------------------------------------------------
METHOD SendEmail( oSender ) CLASS TFormHoteles
  LOCAL cMes_Anio, cDirXML, cFileXML, cDirPDF, cFilePDF, nCorreo, aCorreos, nCuantos
  LOCAL lEnviado

  cMes_Anio:= Upper( CMonth( ::oSQLFacturas:FECHA_FACTURA) ) + "_" + ;
              StrZero( YEAR( ::oSQLFacturas:FECHA_FACTURA), 4 )

  cDirXML:= SetGetDirXML( cMes_Anio )
  cDirPDF:= SetGetDirPDF( cMes_Anio )

  cFileXML:= cDirXML + "\" + ;
             AllTrim(::oSQLEmpresas:NIF) + ;
             AllTrim(::oSQLFacturas:SERIE) + ;
             AllTrim(::oSQLFacturas:FOLIO_FACTURA) + ".XML"

  IF !File( cFileXML )
     MsgStop( "EL Archivo XML no existe..!!" + CRLF + cFileXML)
     RETURN NIL
  ENDIF

  cFilePDF:= cDirPDF + "\" + ;
             AllTrim(::oSQLEmpresas:NIF) + ;
             AllTrim(::oSQLFacturas:SERIE) + ;
             AllTrim(::oSQLFacturas:FOLIO_FACTURA) + ".PDF"

  IF !File( cFilePDF )
     MsgStop( "EL Archivo PDF no existe..!!" + CRLF + cFilePDF )
     RETURN NIL
  ENDIF

  nCuantos:= 0
  IF ::oSQLFacturas:EMAIL != NIL
     IF !Empty( ::oSQLFacturas:EMAIL )
        aCorreos:= hb_ATokens( ::oSQLFacturas:EMAIL, "," )
        nCuantos:= lEn( aCorreos )
     ENDIF
  ENDIF

  WITH OBJECT TFormBlat():New()
       :oEditAddress:value:= ::oSQLEmpresas:SMTP_USER
       :oEditSubject:value:= "ENVIO CFDI "
       :oEditPass:value   := ::oSQLEmpresas:SMTP_PASSWORD
       IF nCuantos > 0
          FOR nCorreo:= 1 TO nCuantos
              :oListBox:AddItem( AllTrim(aCorreos[nCorreo]) )
          NEXT nCorreo
       ENDIF
       // :oEditRecAddress:value:=
       :oEditName:aItems := { AllTrim(::oSQLEmpresas:nombre), AllTrim(::oSQLEmpresas:nombre_comercial ) }
       :oLBFiles:AddItem( cFileXML )
       :oLBFiles:AddItem( cFilePDF )
       :oMemoMsg:Value:= AllTrim(::oSQLEmpresas:smtp_body)
       :ShowModal()
       lEnviado:= :lSending
       :Close()
       IF lEnviado
          ::oSQLFacturas:Edit()
          ::oSQLFacturas:send_email:= "S"
          ::oSQLFacturas:Update()
       ENDIF
  END WITH


RETURN Nil

//------------------------------------------------------------------------------
METHOD IDCajaExit( oSender, oNextCtl ) CLASS TFormHoteles
   oSender:value:= Upper( oSender:value )
RETURN Nil

//------------------------------------------------------------------------------
