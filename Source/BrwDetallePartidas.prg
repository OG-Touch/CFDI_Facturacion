/*
 * Proyecto: CFDI_OREGANO
 * Fichero: BrwDetallePartidas.prg
 * Descripción:
 * Autor:
 * Fecha: 14/08/2017
 */

#include "Xailer.ch"

CLASS TFormItemsDetalle FROM TDarkForm

   COMPONENT oBV_Items
   COMPONENT oBV_BtnsOkCancel
   COMPONENT oBevel2
   COMPONENT oBrwDetalleColumn1
   COMPONENT oBrwDetalleColumn2
   COMPONENT oBrwDetalleColumn3
   COMPONENT oBrwDetalleColumn4
   COMPONENT oBrwDetalleColumn5
   COMPONENT oBrwDetalleColumn6
   COMPONENT oBrwDetalleColumn7
   COMPONENT oBrwDetalleColumn8
   COMPONENT oBrwDetalleColumn9
   COMPONENT oBrwDetalleColumn10
   COMPONENT oBrwDetalleColumn11

   COMPONENT oSQLItems
   COMPONENT oBV_DatosGets
   COMPONENT oED_NombreItem
   COMPONENT oBtnBmp1
   COMPONENT oBtnBmp2
   COMPONENT oBevel4
   COMPONENT oLabel20
   COMPONENT oLabel26
   COMPONENT oLabel23
   COMPONENT oLabel154
   COMPONENT oLabel160
   COMPONENT oLabel321
   COMPONENT oBevel5
   COMPONENT oED_IdItem
   COMPONENT oLabel322
   COMPONENT oBevel7
   COMPONENT oED_CantidadItem
   COMPONENT oBevel8
   COMPONENT oED_IvaConcepto
   COMPONENT oLabel320
   COMPONENT oBevel9
   COMPONENT oED_DesctoItem
   COMPONENT oBevel10
   COMPONENT oBtnOkPartida
   COMPONENT oBtnUndoPartida
   COMPONENT oBevel11
   COMPONENT oED_ClaveSAT
   COMPONENT oNE_NombreUnidad
   COMPONENT oBevel12
   COMPONENT oED_UnidadSat
   COMPONENT oBevel14
   COMPONENT oBrwDetalle
   COMPONENT oBevel16
   COMPONENT oBevel15
   COMPONENT oLabel76
   COMPONENT oLabel77
   COMPONENT oLabel80
   COMPONENT oLabel79
   COMPONENT oLabel83
   COMPONENT oLabel78
   COMPONENT oNE_Sumatoria
   COMPONENT oBevel17
   COMPONENT oNE_PorCienDescto
   COMPONENT oNE_ImporteDescuento
   COMPONENT oNE_SubDescuento
   COMPONENT oBevel18
   COMPONENT oNE_PorCienIVA
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_SubIVA
   COMPONENT oNE_TotalGeneral
   COMPONENT oSQLDetalle
   COMPONENT oBevel19
   COMPONENT oBtnAddPartida
   COMPONENT oBtnDelPartida
   COMPONENT oBtnSalir
   COMPONENT oLabel325
   COMPONENT oBevel22
   COMPONENT oED_ImportePartida
   COMPONENT oLabel327
   COMPONENT oBevel23
   COMPONENT oNE_ImporteISR
   COMPONENT oNE_PorCienISR
   COMPONENT oBevel24
   COMPONENT oED_ISRpartida
   COMPONENT oED_SubTotSinIVA
   COMPONENT oLabel155
   COMPONENT oED_Unidad
   COMPONENT oED_PrecioDescto
   COMPONENT oED_ISRporRetener
   COMPONENT oED_SubTotalISR
   COMPONENT oLabel162
   COMPONENT oNE_NombreClaveSAT
   COMPONENT oBevel25
   COMPONENT oLabel328
   COMPONENT oED_CostoItem
   COMPONENT oLabel22
   COMPONENT oED_SubTotalPartida
   COMPONENT oLabel329
   COMPONENT oED_PrecioSinIVA
   COMPONENT oLabel330
   COMPONENT oED_ImporteIVA
   COMPONENT oBevel26
   COMPONENT oLabel331
   COMPONENT oED_SubTotDescto
   COMPONENT oNE_ImporteDescto
   COMPONENT oLabel332
   COMPONENT oLabel333

   DATA aCajas INIT {}
   DATA nCapturaItem,xFolioActual INIT 0
   DATA lCapturaSIA

   DATA lNotaCreditoAuto INIT .F.
   DATA cIdItemNC        INIT ""
   DATA nImporteNC       INIT 0

   METHOD CreateForm()
   METHOD BtnCapturaClick( oSender )
   METHOD BtnCancelCapturaClick( oSender )
   METHOD ED_IdItemExit( oSender, oNextCtl )
   METHOD ED_IdItemKeyDown( oSender, nKey, nFlags )
   METHOD ED_IdItemBtnClick( oSender, Value )
   METHOD ED_CantidadItemExit( oSender, oNextCtl )
   METHOD ED_IvaConceptoExit( oSender, oNextCtl )
   METHOD ED_CostoItemExit( oSender, oNextCtl )
   METHOD ED_DesctoItemExit( oSender, oNextCtl )
   METHOD ED_UnidadSatBtnClick( oSender, Value )
   METHOD ED_UnidadSatExit( oSender, oNextCtl )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
   METHOD FormInitialize( oSender )
   METHOD CalculaTotal()
   METHOD BtnAddPartidaClick( oSender )
   METHOD BtnSalirClick( oSender )
   METHOD FormShow( oSender )
   METHOD BuscarItemsCFDI()
   METHOD ED_ISRpartidaExit( oSender, oNextCtl )
   METHOD BtnDelPartidaClick( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD GrabarNotaCredito()

ENDCLASS

#include "BrwDetallePartidas.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormItemsDetalle

   Wait_On("Abriendo tablas y archivos DBF's..", "OreganoGourmet CFDI")
   ::oBV_DatosGets:lEnabled:= .F.
   ::oBV_BtnsOkCancel:lEnabled:= .F.
   ::nCapturaItem:= 0
   ::lCapturaSIA:= .F.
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
   ::oED_IdItem:Cargo:= "..."
   ::oBtnSalir:Cargo:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormItemsDetalle

  ::oNE_Sumatoria:Value:= 0
  ::oNE_ImporteDescuento:Value:= 0
  ::oNE_ImporteIVA:Value:= 0
  ::oNE_SubDescuento:Value:= 0
  ::oNE_TotalGeneral:Value:= 0
  ::oNE_SubIVA:Value:= 0
  IF ::nCapturaItem==0
     ::oED_CantidadItem:Value:= 1
     ::oED_CostoItem:Value:= 0
     ::oED_SubTotalPartida:Value:= 0
     ::oED_IvaConcepto:Value:= 16
     ::oED_PrecioSinIVA:Value:= 0
     ::oED_SubTotSinIVA:Value:= 0
     ::oED_ImporteIVA:Value:= 0
     ::oED_DesctoItem:Value:= 0
     ::oED_PrecioDescto:Value:= 0
     ::oNE_ImporteDescto:Value:= 0
     ::oED_ISRpartida:Value:= 0
     ::oED_ISRporRetener:Value:= 0
     ::oED_SubTotalISR:= 0
     ::oED_ImportePartida:Value:= 0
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
             AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                      :cLastError, "Error de conexion.." )
             RETURN NIL
          ENDIF
     END WITH
     ::xFolioActual:= ::oParent:oParent:oNE_FolioFactura:value
  ELSE
     WITH OBJECT ::oSQLDetalle
          :oDataSource:= AppData:oMySQLMain
          :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                     "FROM facturas_detalle AS detalle " + ;
                     "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                     "WHERE detalle.id_empresa='"  + ::oParent:oParent:oSQLHistorico:id_empresa + "' AND " + ;
                     "detalle.folio_factura='" + ::oParent:oParent:oSQLHistorico:folio_factura + "'"
          :Close()
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                      :cLastError, "Error de conexion.." )
             RETURN NIL
          ENDIF
     END WITH
  ENDIF
  IF !::oParent:oParent:lAddChg .AND. ::oParent:oParent:lEditarFactura
     ::xFolioActual:= ::oParent:oParent:oSQLHistorico:folio_factura
  ENDIF

  Wait_Off()
  ::oED_IdItem:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCapturaClick( oSender ) CLASS TFormItemsDetalle
  LOCAL nFolCompra, nSubTotal, nImpTotal, nImpAuxi, nDescto1, nDescto2,nPrecio
  LOCAL nDescuentos, nNumCuenta, cNumCompra, nCostoReal,nCantidad,nImporteIVA
  LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, oSQLEmpresas,nDescuento
  LOCAL aLastFolios, nFolio, nLen, aFolios, nLastFolio,nImporte,nPrecioDescto
  LOCAL nPrecioIVA,nImpDescto

  IF EMPTY( ::oED_IdItem:value )
     Wait_Off()
     AvisoGrande( "Es necesario que capture la Clave del Artículo..." )
     ::oED_IdItem:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_UnidadSat:Value)
     Wait_Off()
     AvisoGrande( "Es necesario que capture la Unidad según el Catalogo del SAT..." )
     ::oED_UnidadSat:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_NombreItem:Value)
     Wait_Off()
     AvisoGrande( "Es necesario que capture el nombre o descripción del Concepto..." )
     ::oED_NombreItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CostoItem:Value=0
     Wait_Off()
     AvisoGrande( "El precio del Concepto es <CERO>,por favor verifique..." )
     ::oED_CostoItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CantidadItem:Value=0
     Wait_Off()
     AvisoGrande( "El campo <Cantidad> del Concepto es <CERO>,por favor verifique..." )
     ::oED_CantidadItem:SetFocus()
     RETURN NIL
  ENDIF
  Wait_On("Grabando registro en la base de datos..", "Oregano, Software")
  IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:Cancel()
  ENDIF
  cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
  oSQLEmpresas:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLEmpresas:nCursorLocation:= adUseClient
  oSQLEmpresas:nCursorType:= adOpenDynamic
  oSQLEmpresas:nLockType:= adLockOptimistic

  oSQLEmpresas:Open()
  IF ::nCapturaItem == 0
     oSQLEmpresas:refresh()
     IF !Empty( AllTrim( ::oParent:oParent:oNE_ClaveCliente:Value ) )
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
                      "WHERE nif='"  + ::oParent:oParent:oED_RFC:Value + "' AND "+;
                      "id_cliente='" + AllTrim( ::oParent:oParent:oNE_ClaveCliente:Value ) + "'"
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
                     "FROM cat_clientes WHERE nif='" + AllTrim(::oParent:oParent:oED_RFC:Value) + "'"
     ENDIF
     WITH OBJECT ::oParent:oParent:oSQLClientes
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= cSQLQuery
         :Close()
         :lOpen := .T.
     END WITH
     IF ::oParent:oParent:oSQLHistorico:lOnAppend()
        nFolioFactura:= oSQLEmpresas:FOL_FACTURAS + 1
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
        oSQLEmpresas:Edit()
        oSQLEmpresas:FOL_FACTURAS:= nFolioFactura
        oSQLEmpresas:Update()
        IF !EMPTY(oSQLEmpresas:serie_factura)
           ::oParent:oParent:oSQLHistorico:serie:= oSQLEmpresas:serie_factura
           ::oParent:oParent:oSQLHistorico:folio_factura:= AllTrim(oSQLEmpresas:serie_factura)+;
                                             StrZero(nFolioFactura,8)
           ::oParent:oParent:oNE_FolioFactura:Cargo:= AllTrim(oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)

        ELSE
           ::oParent:oParent:oSQLHistorico:serie:= ""
           ::oParent:oParent:oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
           ::oParent:oParent:oNE_FolioFactura:Cargo:= StrZero(nFolioFactura,8)
        ENDIF
        ::xFolioActual:= ::oParent:oParent:oNE_FolioFactura:Cargo

        ::oParent:oParent:oSQLHistorico:ID_EMPRESA:= AppData:cIDCompany
        ::oParent:oParent:oSQLHistorico:FECHA_FACTURA:= ::oParent:oParent:oED_FechaFactura:Value
        ::oParent:oParent:oSQLHistorico:HORA_FACTURA:= Time()
        ::oParent:oParent:oSQLHistorico:ID_CLIENTE := ::oParent:oParent:oNE_ClaveCliente:Value
        ::oParent:oParent:oSQLHistorico:RFC_CLIENTE:= ::oParent:oParent:oED_RFC:Value
        ::oParent:oParent:oSQLHistorico:NOM_CLIENTE:= ::oParent:oParent:oNE_RazonSocial:value
        ::oParent:oParent:oSQLHistorico:TIPO_CFDI:= "Normal"
        ::oParent:oParent:oSQLHistorico:FECHA_FACTURA:= ::oParent:oParent:oED_FechaFactura:Value
        ::oParent:oParent:oSQLHistorico:ESTATUS:= "P"
        ::oParent:oParent:oSQLHistorico:SEND_EMAIL:= "N"
        ::oParent:oParent:oSQLHistorico:VIGENTE:= "S"
        ::oParent:oParent:oSQLHistorico:FECHA_VENTA:= Date()
        IF ::oParent:oParent:oED_RFC:value=="XAXX010101000"
           ::oParent:oParent:oSQLHistorico:TIPO_CFDI:= "Global"
        ELSE
           ::oParent:oParent:oSQLHistorico:TIPO_CFDI:= "Normal"
        ENDIF
        ::oParent:oParent:oSQLHistorico:TIPO_FACTURA:= "Clientes"
        ::oParent:oParent:oSQLHistorico:tipo_consumo:= "No Aplica"
        ::oParent:oParent:oSQLHistorico:factura_deldia:= "No Aplica"

        IF ::lCapturaSIA
           ::oParent:oParent:oSQLHistorico:fecha_pago:= ::oParent:oParent:oNE_FechaPago:value
           ::oParent:oParent:oSQLHistorico:dias_credito:= ::oParent:oParent:oED_DiasCredito:value
           ::oParent:oParent:oSQLHistorico:id_vendedor:= ::oParent:oParent:oED_Vendedor:value
        ENDIF

        DO CASE
            CASE ::oParent:oParent:oCbxTipoComprobante:nIndex==1
                 ::oParent:oParent:oSQLHistorico:tipo_comprobante:= "I"
            CASE ::oParent:oParent:oCbxTipoComprobante:nIndex==2
                 ::oParent:oParent:oSQLHistorico:tipo_comprobante:= "E"
            CASE ::oParent:oParent:oCbxTipoComprobante:nIndex==3
                 ::oParent:oParent:oSQLHistorico:tipo_comprobante:= "T"
            CASE ::oParent:oParent:oCbxTipoComprobante:nIndex==4
                 ::oParent:oParent:oSQLHistorico:tipo_comprobante:= "N"
            CASE ::oParent:oParent:oCbxTipoComprobante:nIndex==5
                 ::oParent:oParent:oSQLHistorico:tipo_comprobante:= "P"
        ENDCASE
        ::oParent:oParent:oSQLHistorico:forma_pago      := ::oParent:oParent:oED_FormaDePago:Value
        ::oParent:oParent:oSQLHistorico:metodo_pago     := ::oParent:oParent:oED_MetodoDePago:Value
        ::oParent:oParent:oSQLHistorico:tipo_impuesto   := ::oParent:oParent:oED_TipoDeImpuesto:Value
        ::oParent:oParent:oSQLHistorico:uso_cfdi        := ::oParent:oParent:oED_UsoCFDI:Value
        ::oParent:oParent:oSQLHistorico:regimen_receptor:= ::oParent:oParent:oED_Regimen:Value
        ::oParent:oParent:oSQLHistorico:condiciones_pago:= ::oParent:oParent:oED_CondicionPago:Value
        ::oParent:oParent:oSQLHistorico:periocidad      := '00'
        ::oParent:oParent:oSQLHistorico:numero_mes      := StrZero( Month(Date()), 2 )
        ::oParent:oParent:oSQLHistorico:numero_anio     := StrZero( Year(Date()), 4 )

        IF ! ::lCapturaSIA
            ::oParent:oParent:oSQLHistorico:USO_CFDI:= ::oParent:oParent:oED_UsoCFDI:Value
            ::oParent:oParent:oSQLHistorico:REGIMEN_RECEPTOR:= ::oParent:oParent:oED_Regimen:Value
        ENDIF

        IF ::oParent:oParent:oSQLClientes:RecCount()>0
           ::oParent:oParent:oSQLHistorico:dom_cliente:= ::oParent:oParent:oSQLClientes:domicilio
           ::oParent:oParent:oSQLHistorico:num_int_cliente:= ""
           ::oParent:oParent:oSQLHistorico:num_ext_cliente:= ""
           ::oParent:oParent:oSQLHistorico:col_cliente:= ::oParent:oParent:oSQLClientes:colonia
           ::oParent:oParent:oSQLHistorico:codpos_cliente:= ::oParent:oParent:oSQLClientes:cod_postal
           ::oParent:oParent:oSQLHistorico:loc_cliente:= ::oParent:oParent:oSQLClientes:localidad
           ::oParent:oParent:oSQLHistorico:mun_cliente:= ::oParent:oParent:oSQLClientes:municipio
           ::oParent:oParent:oSQLHistorico:edo_cliente:= ::oParent:oParent:oSQLClientes:estado
        ENDIF
        ::oParent:oParent:oSQLHistorico:Update()
     ENDIF
  ENDIF
  // El folio de la partida es el texto del folio (serie + numero). Si el
  // encabezado ya estaba grabado (NC con conceptos, o captura sobre una
  // factura ya creada) xFolioActual quedaba con el numero de oNE_FolioFactura
  // (47448 en lugar de B00047448) y el SELECT del detalle tronaba (BASE/1081).
  IF ! HB_ISCHAR( ::xFolioActual ) .OR. Empty( ::xFolioActual )
     IF ! ::oParent:oParent:oSQLHistorico:lOnAppend() .AND. ;
        HB_ISCHAR( ::oParent:oParent:oSQLHistorico:folio_factura ) .AND. ;
        ! Empty( ::oParent:oParent:oSQLHistorico:folio_factura )
        ::xFolioActual := AllTrim( ::oParent:oParent:oSQLHistorico:folio_factura )
     ELSEIF HB_ISCHAR( ::oParent:oParent:oNE_FolioFactura:Cargo ) .AND. ;
            ! Empty( ::oParent:oParent:oNE_FolioFactura:Cargo )
        ::xFolioActual := AllTrim( ::oParent:oParent:oNE_FolioFactura:Cargo )
     ENDIF
  ENDIF
  IF ! HB_ISCHAR( ::xFolioActual ) .OR. Empty( ::xFolioActual )
     oSQLEmpresas:End()
     Wait_Off()
     AvisoGrande( "No se pudo determinar el folio del documento; la partida no se grabo." )
     RETURN NIL
  ENDIF
  ::oSQLDetalle:AddNew()
  ::oSQLDetalle:id_empresa   := AppData:cIDCompany
  ::oSQLDetalle:fecha_factura:= ::oParent:oParent:oED_FechaFactura:Value
  ::oSQLDetalle:folio_factura:= ::xFolioActual
  ::oSQLDetalle:id_item      := ::oED_IdItem:Value
  ::oSQLDetalle:nom_item     := ::oED_NombreItem:Value
  ::oSQLDetalle:unidad       := ::oED_Unidad:Value
  ::oSQLDetalle:unidad_sat   := ::oED_UnidadSat:Value
  ::oSQLDetalle:clave_sat    := ::oED_ClaveSAT:Value
  ::oSQLDetalle:tipo_iva     := "IVA Incluido"
  ::oSQLDetalle:cantidad     := ::oED_CantidadItem:value
  ::oSQLDetalle:precio       := ::oED_CostoItem:Value
  ::oSQLDetalle:subtotal     := ::oED_SubTotalPartida:Value
  ::oSQLDetalle:iva_porciento:= ::oED_IvaConcepto:Value
  ::oSQLDetalle:precio_iva   := ::oED_PrecioSinIVA:Value
  ::oSQLDetalle:iva_importe  :=  ::oED_ImporteIVA:Value
  ::oSQLDetalle:subtotal_coniva:= ::oED_SubTotSinIVA:Value
  ::oSQLDetalle:precio_descto:= ::oED_PrecioDescto:Value
  ::oSQLDetalle:descto1:= ::oED_DesctoItem:Value
  ::oSQLDetalle:descuento:= ::oNE_ImporteDescto:Value
  ::oSQLDetalle:subtotal_descuentos:= ::oED_SubTotDescto:Value
  ::oSQLDetalle:total:= ::oED_ImportePartida:Value
  ::oSQLDetalle:retener_isr  := ::oED_ISRpartida:Value
  ::oSQLDetalle:isr_retenido := ::oED_ISRporRetener:Value
  ::oSQLDetalle:rfc_alumno   := "MANUAL"
  ::oSQLDetalle:Update()
  oSQLEmpresas:End()
  oSQLEmpresas:= NIL
  /*
  ::oNE_Sumatoria:Value+=  ::oSQLDetalle:subtotal_coniva
  ::oNE_ImporteIVA:Value+= ::oSQLDetalle:iva_importe
  ::oNE_SubIVA:Value   +=     ::oSQLDetalle:subtotal
  ::oNE_ImporteDescuento:Value+= ::oSQLDetalle:descuento
  ::oNE_SubDescuento:Value+= ::oSQLDetalle:subtotal_descuentos
  ::oNE_TotalGeneral:Value+= ::oSQLDetalle:total
  */
  ::nCapturaItem:= ::nCapturaItem + 1
  ::oED_IdItem:Cargo:= "..."
  ::oED_IdItem:Value:= Space(20)
  ::oED_NombreItem:Value:= Space(50)
  ::oED_UnidadSat:Value:= Space(20)
  ::oED_Unidad:Value:= "No Aplica"

  ::oED_CantidadItem:Value:= 1
  ::oED_CostoItem:Value:= 0
  ::oED_SubTotalPartida:Value:= 0
  ::oED_IvaConcepto:Value:= 16
  ::oED_PrecioSinIVA:Value:= 0
  ::oED_SubTotSinIVA:Value:= 0
  ::oED_ImporteIVA:Value:= 0
  ::oED_DesctoItem:Value:= 0
  ::oED_PrecioDescto:Value:= 0
  ::oNE_ImporteDescto:Value:= 0
  ::oED_ISRpartida:Value:= 0
  ::oED_ISRporRetener:Value:= 0
  ::oED_SubTotalISR:= 0
  ::oED_ImportePartida:Value:= 0

  Wait_Off()
  ::CalculaTotal(.T.)
  IF ::nCapturaItem==1
     WITH OBJECT ::oParent:oParent:oSQLDetalle
          :close()
          :oDataSource:= AppData:oMySQLMain
          :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                     "FROM facturas_detalle AS detalle " + ;
                     "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                     "detalle.fecha_factura='"+DToS(::oParent:oParent:oED_FechaFactura:Value)+"' AND "+;
                     "detalle.folio_factura='" + ::xFolioActual + "'"
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                      :cLastError, "Error de conexion.." )
             RETURN NIL
          ENDIF
     END WITH
     ::oParent:oParent:oBrwDetalle:Refresh()
  ELSE
     ::oParent:oParent:oSQLDetalle:Refresh()
     ::oParent:oParent:oBrwDetalle:Refresh()
  ENDIF
  ::oED_IdItem:nMaxLength:= 20
  ::oED_IdItem:Value:= Space(20)
  ::oED_IdItem:SetFocus()

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormItemsDetalle
  LOCAL nSuma, nSubTotal, nDescuentos, nIva, nTotal, aItems, aDetalle, cQuery, nTotFlete, nIvaFlete
  LOCAL nFactorFlete, nFactorUtilidad, nCostoReal, nPrecioSugerido, nUtilidad

  Wait_On( "Actualizando datos en el servidor... por favor espere un momento" )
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
  Wait_Off()
  ::oBrwDetalle:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemExit( oSender, oNextCtl ) CLASS TFormItemsDetalle
  LOCAL oWait, cID_Item, oSQLItems, cSQLQuery, nFieldPos,cMedida,aUnidades

  IF !EMPTY( Alltrim(oSender:value) )
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_DesctoItem .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_IvaConcepto .OR. ;
         oNextCtl == ::oED_CostoItem .OR. ;
         oNextCtl == ::oED_NombreItem
      ELSE
         IF oNextCtl == ::oBtnUndoPartida .OR. oNextCtl ==::oBtnSalir
            RETURN NIL
         ENDIF
         ::oBtnUndoPartida:Click()
         oNextCtl:SetFocus()
         RETURN NIL
      ENDIF
      oSender:value:= Upper(oSender:value)
      IF ::lCapturaSIA
         oSender:Value:= PadR( AllTrim(Upper(oSender:value )), 20 )
         AppData:oDbfDSItems:OrdSetFocus(1)
         IF !AppData:oDbfDSItems:Seek( Alltrim(oSender:value) )
            ::BuscarItemsCFDI()
            RETURN .T.
         ENDIF
         IF AppData:oDbfDSItems:unidad_sat==NIL .OR. Empty(AppData:oDbfDSItems:unidad_sat)
            AvisoGrande("EL Concepto o artículo no tiene <unidad> SAT")
            RETURN .F.
         ENDIF
         IF AppData:oDbfDSItems:clave_sat==NIL .OR. Empty(AppData:oDbfDSItems:clave_sat)
            AvisoGrande("EL Concepto o artículo no tiene <clave> SAT")
            RETURN .F.
         ENDIF
         IF AppData:oDbfDSItems:FieldExist("DESCRIPCIO")
            ::oED_NombreItem:value:= AppData:oDbfDSItems:descripcio
         ELSEIF AppData:oDbfDSItems:FieldExist("TITULO")
            ::oED_NombreItem:value:= AppData:oDbfDSItems:titulo
         ENDIF
         ::oED_CostoItem:Value:= AppData:oDbfDSItems:precio
         ::oED_UnidadSat:Value:= AppData:oDbfDSItems:unidad_sat
         ::oED_ClaveSAT:Value:= AppData:oDbfDSItems:clave_sat

         cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
                     "id_unidad='"+AllTrim(AppData:oDbfDSItems:unidad_sat)+ "'"
         aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
         IF ValType(aUnidades)="A"
            IF Len( aUnidades ) > 0
               ::oNE_NombreUnidad:Value:= aUnidades[1,1]
               ::oED_UnidadSat:cTooltipTitle:=aUnidades[1,1]
               ::oED_UnidadSat:cTooltip:=aUnidades[1,2]
            ENDIF
         ENDIF
         RETURN .T.
      ELSE
         MySQLPingSesionBD()
         oSender:value:= PadR( AllTrim(Upper(oSender:value )), 20 )
         cSQLQuery:= "SELECT * FROM cat_articulos WHERE id_item='" + ;
         AllTrim(oSender:value) + "'"
         WITH OBJECT ::oSQLItems
              :Close()
              :oDataSource:= AppData:oMySqlMain
              :cSelect:= cSQLQuery
              :lOpen:= .T.
         END
         Wait_Off()
         IF ::oSQLItems:RecCount()== 0
            WITH OBJECT TFormHlpArticulos():New(Self)
                 :oFP_Unidades:lEnabled:= .F.
                 :oFP_Sat:lEnabled:= .F.
                 :oFP_Unidades:lEnabled:= .F.
                 // :oFP_SIA:lEnabled:= .F.
                 :oFolderItems:nIndex:= 1
                 IF !Empty( oSender:Value )
                    :oEditBuscar:Value:= AllTrim(oSender:Value)
                 ENDIF
                 :ShowModal()
                 IF :nModalResult = mrOK
                    oSender:Value:= PadR( :cID_Item ,20)
                    ::oED_Unidad:Value:= :cUNI_Item
                    ::oED_NombreItem:Value:= :cNOM_Item
                    ::oED_CostoItem:Value:= :nPU_Item
                    ::oED_UnidadSAT:Value:= :cUNI_SAT
                    ::oED_ClaveSAT:Value:= :cID_SAT
                 ENDIF
            END WITH
            ::SetFocus(.T.)
            oSender:SetFocus(.T.)
            RETURN NIL
         ENDIF
         cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
                     "id_unidad='"+::oSQLItems:unidad_sat+ "'"
         aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
         ::oED_NombreItem:value:= ::oSQLItems:nombre_item
         ::oED_CostoItem:Value:= ::oSQLItems:precio1
         ::oED_UnidadSat:Value:= ::oSQLItems:unidad_sat
         ::oED_ClaveSAT:Value:= ::oSQLItems:clave_sat
         ::oED_Unidad:Value:= ::oSQLItems:unidad
         IF ValType(aUnidades)="A"
            IF Len( aUnidades ) > 0
               ::oNE_NombreUnidad:Value:= aUnidades[1,1]
               ::oED_UnidadSat:cTooltipTitle:=aUnidades[1,1]
               ::oED_UnidadSat:cTooltip:=aUnidades[1,2]
            ENDIF
         ENDIF
         oSender:SetFocus(.T.)
         RETURN .T.
      ENDIF
  ELSE
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_DesctoItem .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_NombreItem
         AvisoGrande( "ES NECESARIO CAPTURAR UN CODIGO DE CONCEPTO..." )
         RETURN .F.
     ENDIF
  ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_IdItemKeyDown( oSender, nKey, nFlags ) CLASS TFormItemsDetalle

  IF nKey == VK_ESCAPE
     ::oBtnUndoPartida:Click()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemBtnClick( oSender, Value ) CLASS TFormItemsDetalle

   IF ::lCapturaSIA
      WITH OBJECT TFormArticuloSIA():New(Self)
           IF !Empty( oSender:Value )
              :oEditBuscar:= AllTrim(oSender:Value)
           ENDIF
           :ShowModal()
           IF :nModalResult = mrOK
              oSender:Value:= PadR(:cID_item,20)
              ::oED_NombreItem:Value:= :cNOM_Item
              ::oED_CostoItem:Value:= :nPU_Item
              // ::oED_Unidad:Value:= :cUNI_Item
              ::oED_UnidadSAT:Value:= :cUNI_SAT
              ::oED_ClaveSAT:Value:= :cCLAVE_SAT
           ENDIF
           :Close()
      END WITH
   ELSE
      WITH OBJECT TFormHlpArticulos():New(Self)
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
              ::oED_UnidadSAT:Value:= :cUNI_SAT
              ::oED_ClaveSAT:Value:= :cID_SAT
           ENDIF
      END WITH
      ::SetFocus(.T.)
      oSender:SetFocus(.T.)
      RETURN NIL
   ENDIF
   ::SetFocus(.T.)
   oSender:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CantidadItemExit( oSender, oNextCtl ) CLASS TFormItemsDetalle
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte,nPrecioSinIVA
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   IF oNextCtl == ::oBtnUndoPartida
      RETURN NIL
   ENDIF
   ::oED_SubTotDescto:Value:= 0
   IF ::oED_CostoItem:Value > 0
      ::oED_SubTotalPartida:Value:=  ::oED_CostoItem:Value * ::oED_CantidadItem:Value
      IF ::oED_IvaConcepto:Value > 0
         nIVA:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         ::oED_PrecioSinIVA:Value:= ::oED_CostoItem:Value / nIVA
         ::oED_SubTotSinIVA:Value:= ::oED_SubTotalPartida:Value / nIVA
         ::oED_ImporteIVA:Value  := ::oED_SubTotalPartida:Value - ::oED_SubTotSinIVA:Value
      ELSE
         ::oED_PrecioSinIVA:Value:= ::oED_CostoItem:Value
         ::oED_SubTotSinIVA:Value:= ::oED_SubTotalPartida:Value
         ::oED_ImporteIVA:Value  := 0
      ENDIF
      ::oED_ImportePartida:Value := ::oED_SubTotSinIVA:Value
      IF ::oED_DesctoItem:Value > 0
         nPrecioDescto:= ::oED_PrecioSinIVA:Value * ( ::oED_DesctoItem:Value / 100 )
         ::oED_PrecioDescto:Value:= ::oED_PrecioSinIVA:Value -  nPrecioDescto

         nPrecioDescto:= ::oED_SubTotSinIVA:Value * ( ::oED_DesctoItem:Value / 100 )
         ::oNE_ImporteDescto:Value:= nPrecioDescto
         ::oED_SubTotDescto:Value:= ::oED_SubTotSinIVA:Value - ::oNE_ImporteDescto:Value
         ::oED_ImportePartida:Value := ::oED_SubTotDescto:Value
      ENDIF
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CostoItemExit( oSender, oNextCtl ) CLASS TFormItemsDetalle
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte,nPrecioSinIVA
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   ::oED_SubTotDescto:Value:= 0
   IF ::oED_CostoItem:Value > 0
      ::oED_SubTotalPartida:Value:=  ::oED_CostoItem:Value * ::oED_CantidadItem:Value
      IF ::oED_IvaConcepto:Value > 0
         nIVA:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         ::oED_PrecioSinIVA:Value:= ::oED_CostoItem:Value / nIVA
         ::oED_SubTotSinIVA:Value:= ::oED_SubTotalPartida:Value / nIVA
         ::oED_ImporteIVA:Value  := ::oED_SubTotalPartida:Value - ::oED_SubTotSinIVA:Value
      ELSE
         ::oED_PrecioSinIVA:Value:= ::oED_CostoItem:Value
         ::oED_SubTotSinIVA:Value:= ::oED_SubTotalPartida:Value
         ::oED_ImporteIVA:Value  := 0
      ENDIF
      ::oED_ImportePartida:Value := ::oED_SubTotSinIVA:Value
      IF ::oED_DesctoItem:Value > 0
         nPrecioDescto:= ::oED_PrecioSinIVA:Value * ( ::oED_DesctoItem:Value / 100 )
         ::oED_PrecioDescto:Value:= ::oED_PrecioSinIVA:Value -  nPrecioDescto

         nPrecioDescto:= ::oED_SubTotSinIVA:Value * ( ::oED_DesctoItem:Value / 100 )
         ::oNE_ImporteDescto:Value:= nPrecioDescto
         ::oED_SubTotDescto:Value:= ::oED_SubTotSinIVA:Value - ::oNE_ImporteDescto:Value
         ::oED_ImportePartida:Value := ::oED_SubTotDescto:Value
      ENDIF
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IvaConceptoExit( oSender, oNextCtl ) CLASS TFormItemsDetalle
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte,nPrecioSinIVA
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   IF oNextCtl == ::oBtnUndoPartida
      RETURN NIL
   ENDIF
   ::oED_SubTotDescto:Value:= 0
   IF ::oED_CostoItem:Value > 0
      ::oED_SubTotalPartida:Value:=  ::oED_CostoItem:Value * ::oED_CantidadItem:Value
      IF ::oED_IvaConcepto:Value > 0
         nIVA:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         ::oED_PrecioSinIVA:Value:= ::oED_CostoItem:Value / nIVA
         ::oED_SubTotSinIVA:Value:= ::oED_SubTotalPartida:Value / nIVA
         ::oED_SubTotSinIVA:Value:= Round(::oED_SubTotSinIVA:Value,2)
      ELSE
         ::oED_PrecioSinIVA:Value:= ::oED_CostoItem:Value
         ::oED_SubTotSinIVA:Value:= ::oED_SubTotalPartida:Value
         ::oED_ImporteIVA:Value  := 0
      ENDIF
      IF ::oED_DesctoItem:Value > 0
         nPrecioDescto:= ::oED_PrecioSinIVA:Value * ( ::oED_DesctoItem:Value / 100 )
         nPrecioDescto:= Round(nPrecioDescto,2)
         ::oED_PrecioDescto:Value:= ::oED_PrecioSinIVA:Value -  nPrecioDescto

         nPrecioDescto:= ::oED_SubTotSinIVA:Value * ( ::oED_DesctoItem:Value / 100 )
         ::oNE_ImporteDescto:Value:= nPrecioDescto

         ::oED_SubTotDescto:Value:= ::oED_SubTotSinIVA:Value - ::oNE_ImporteDescto:Value
         ::oED_ImportePartida:Value := ::oED_SubTotDescto:Value
      ENDIF
      // ::oED_ImporteIVA:Value  := ::oED_SubTotalPartida:Value - ::oED_SubTotSinIVA:Value
      // ::oED_ImportePartida:Value := ::oED_SubTotSinIVA:Value
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_DesctoItemExit( oSender, oNextCtl ) CLASS TFormItemsDetalle
   LOCAL nImporteDescto,nSubTotal,nTotal,nIVA,nImporte,nImporteSinIVA,nImporteIva
   LOCAL nPrecioDescto,nPrecioSinIVA,nImpDescto,cImporte,cEntero,cDecimal,cSubTotalIVA

   IF oNextCtl == ::oBtnUndoPartida
      RETURN NIL
   ENDIF
   ::oED_SubTotDescto:Value:= 0
   IF ::oED_CostoItem:Value > 0
      ::oED_SubTotalPartida:Value:=  ::oED_CostoItem:Value * ::oED_CantidadItem:Value
      IF ::oED_IvaConcepto:Value > 0
         nIVA:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         ::oED_PrecioSinIVA:Value:= ::oED_CostoItem:Value / nIVA
         ::oED_PrecioSinIVA:Value:= Round(::oED_PrecioSinIVA:Value,2)
         ::oED_SubTotSinIVA:Value:= ::oED_SubTotalPartida:Value / nIVA
         ::oED_SubTotSinIVA:Value:= Round(::oED_SubTotSinIVA:Value,2)
      ELSE
         ::oED_PrecioSinIVA:Value:= ::oED_CostoItem:Value
         ::oED_SubTotSinIVA:Value:= ::oED_SubTotalPartida:Value
         ::oED_ImporteIVA:Value  := 0
      ENDIF
      IF ::oED_DesctoItem:Value > 0
         nPrecioDescto:= ::oED_PrecioSinIVA:Value * ( ::oED_DesctoItem:Value / 100 )
         nPrecioDescto:= Round(nPrecioDescto,2)
         ::oED_PrecioDescto:Value:= ::oED_PrecioSinIVA:Value -  nPrecioDescto

         nPrecioDescto:= ::oED_SubTotSinIVA:Value * ( ::oED_DesctoItem:Value / 100 )
         ::oNE_ImporteDescto:Value:= nPrecioDescto

         ::oED_SubTotDescto:Value:= ::oED_SubTotSinIVA:Value - ::oNE_ImporteDescto:Value

         ::oED_ImporteIVA:Value:= ::oED_SubTotDescto:Value * 0.16
         ::oED_ImporteIVA:Value:= Round(::oED_ImporteIVA:Value,2)

         ::oED_ImportePartida:Value := ::oED_SubTotDescto:Value + ::oED_ImporteIVA:Value
      ELSE
         ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
      ENDIF
      // ::oED_ImporteIVA:Value  := ::oED_SubTotalPartida:Value - ::oED_SubTotSinIVA:Value
      // ::oED_ImportePartida:Value := ::oED_SubTotSinIVA:Value
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormItemsDetalle

   WITH OBJECT TFormHlpArticulos():New(Self)
        :oFP_Items:lEnabled:= .F.
        :oFP_Sat:lEnabled:= .F.
        :oFolderItems:nIndex:= 3
        :oBtnNew:lEnabled:= .F.
        :oBtnEdit:lEnabled:= .F.
        :oBtnErase:lEnabled:= .F.
        :oEditBuscar:Value:= oSender:Value
        :ShowModal()
        IF :nModalResult = mrOK
           oSender:Value:= PadR(:cID_item,20)
        ENDIF
   END WITH
   oSender:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormItemsDetalle
  LOCAL cSQLQuery,cUnidad

  IF !EMPTY( Alltrim(oSender:value) )
     IF oNextCtl == ::oBtnUndoPartida
        RETURN NIL
     ENDIF
     cSQLQuery:= "SELECT id_unidad FROM cat_unidades_sat "+;
                 "WHERE id_unidad='"+AllTrim(oSender:value)+"'"
     cUnidad:= AppData:oMySQLMain:QueryValue(cSQLQuery)
     IF cUnidad=NIL
        AvisoGrande( "UNIDAD NO EXISTE EN EL CATALOGO DE SAT", "No existe Unidad" )
        RETURN .F.
     ENDIF
  ENDIF
  ::oBtnOkPartida:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormItemsDetalle

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormItemsDetalle
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, oSQLCliente
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA,nISR

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   ::oNE_PorCienDescto:Value:= ::oParent:oParent:oSQLHistorico:descto1
   ::oNE_PorCienIVA:Value:= ::oParent:oParent:oSQLHistorico:iva_porciento
   ::oNE_Sumatoria:Value:= 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value:= 0
   ::oNE_ImporteIVA:Value:= 0
   ::oNE_SubIVA:Value:= 0
   ::oNE_TotalGeneral:Value:= 0
   ::oNE_SubIVA:Value:= 0

   nIva:= 0
   nISR:= 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         IF :iva_porciento>0
            IF :descuento>0
               cImporte:= AllTrim(Str(:subtotal))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_Sumatoria:Value += val(cSubTotalIVA)

               cImporte:= AllTrim(Str(:iva_importe))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_ImporteIVA:Value += Val(cSubTotalIVA)

               cImporte:= AllTrim(Str(:descuento))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_ImporteDescuento:Value+= Val(cSubTotalIVA)
            ELSE
               cImporte:= AllTrim(Str(:subtotal_coniva))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_Sumatoria:Value += val(cSubTotalIVA)

               cImporte:= AllTrim(Str(:iva_importe))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_ImporteIVA:Value += Val(cSubTotalIVA)

            ENDIF
         ELSE
            cImporte:= AllTrim(Str(:precio))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal
            ::oNE_Sumatoria:Value+= Val(cSubTotalIVA)

            cImporte:= AllTrim(Str(:precio))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal
            ::oNE_TotalGeneral:Value+= Val(cSubTotalIVA)

            cImporte:= AllTrim(Str(:descuento))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal
            ::oNE_ImporteDescuento:Value+= Val(cSubTotalIVA)
         ENDIF
         IF :isr_retenido > 0
            nISR+= :isr_retenido
         ELSE
            nISR+= 0
         ENDIF

         cImporte:= AllTrim(Str(:total))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oNE_TotalGeneral:Value+= Val(cSubTotalIVA)
         IF :fecha_factura != ::oParent:oParent:oED_FechaFactura:Value
            :Edit()
            :fecha_factura:= ::oParent:oParent:oED_FechaFactura:Value
            :Update()
         ENDIF
         :Skip()
      ENDDO
   END WITH
   ::oNE_TotalGeneral:Value:= (::oNE_Sumatoria:Value-::oNE_ImporteDescuento:Value) +::oNE_ImporteIVA:Value
   IF lGrabarTotales
      TEXT INTO cSQLQuery
         UPDATE facturas_historico SET
         sumatoria=?,iva=?,total=?,descuentos=?,isr_retenido=?
         WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
      ENDTEXT
      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                              AllTrim(Str(::oNE_Sumatoria:Value)), ;
                              AllTrim(Str(::oNE_ImporteIVA:Value)), ;
                              AllTrim(Str(::oNE_TotalGeneral:Value)), ;
                              AllTrim(Str(::oNE_ImporteDescuento:Value)), ;
                              AllTrim(Str(nISR)), ;
                              ::oParent:oParent:oSQLHistorico:folio_factura, ;
                              DToS(::oParent:oParent:oSQLHistorico:fecha_factura), ;
                              ::oParent:oParent:oSQLHistorico:id_empresa )
      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oParent:oParent:oSQLHistorico:RefreshCurrent()
   ENDIF
   IF ::oParent:oParent:oSQLHistorico:lOnEdit()
      ::oParent:oParent:oSQLHistorico:Cancel()
   ENDIF

   ::oParent:oParent:oNE_Sumatoria:value:= ::oNE_Sumatoria:Value
   ::oParent:oParent:oNE_ImporteDescuento:Value:= ::oNE_ImporteDescuento:Value
   ::oParent:oParent:oNE_SubDescuento:Value:= ::oNE_SubDescuento:Value
   ::oParent:oParent:oNE_ImporteIVA:value:= ::oNE_ImporteIVA:Value
   ::oParent:oParent:oNE_SubIVA:value    := ::oNE_SubIVA:Value
   ::oParent:oParent:oNE_TotalGeneral:value:= ::oNE_TotalGeneral:Value

   ::oNE_ImporteIVA:nClrPane       := IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteDescuento:nClrPane := IF( ::oNE_ImporteDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubDescuento:nClrPane     := IF( ::oNE_SubDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_PorCienIVA:nClrPane       := IF( ::oNE_PorCienIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteIVA:nClrPane       := IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubIVA:nClrPane           := IF( ::oNE_SubIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_TotalGeneral:Value        := ::oNE_TotalGeneral:Value

   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnAddPartidaClick( oSender ) CLASS TFormItemsDetalle

  ::oBV_DatosGets:lEnabled:= .T.

  ::oED_IdItem:Cargo:= "..."
  ::oED_IdItem:Value  := Space(20)
  ::oED_UnidadSat:Value:= "EA"
  ::oED_Unidad:Value:= "No Aplica"
  ::oED_NombreItem:Value:= Space(50)

  ::oED_CantidadItem:Value:= 1
  ::oED_CostoItem:Value:= 0
  ::oED_SubTotalPartida:Value:= 0
  ::oED_IvaConcepto:Value:= 0
  ::oED_PrecioSinIVA:Value:= 0
  ::oED_SubTotSinIVA:Value:= 0
  ::oED_ImporteIVA:Value:= 0
  ::oED_DesctoItem:Value:= 0
  ::oED_PrecioDescto:Value:= 0
  ::oNE_ImporteDescto:Value:= 0
  ::oED_ISRpartida:Value:= 0
  ::oED_ISRporRetener:Value:= 0
  ::oED_SubTotalISR:= 0
  ::oED_ImportePartida:Value:= 0

  ::oED_IdItem:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSalirClick( oSender ) CLASS TFormItemsDetalle

   oSender:cargo:= .T.
   ::oParent:oParent:oSQLDetalle:Refresh()
   ::oParent:oParent:oBrwDetalle:refresh()
   ::oParent:oParent:oBrwDetalle:SetFocus(.T.)
   ::Close()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BuscarItemsCFDI() CLASS TFormItemsDetalle
   LOCAL cSQLQuery,aUnidades

   MySQLPingSesionBD()

   ::oED_IdItem:value:= AllTrim(Upper( ::oED_IdItem:value ))
   cSQLQuery:= "SELECT * FROM cat_articulos WHERE id_item='" + AllTrim(::oED_IdItem:value) + "'"
   WITH OBJECT ::oSQLItems
        :Close()
        :oDataSource:= AppData:oMySqlMain
        :cSelect:= cSQLQuery
        :lOpen:= .T.
   END
   Wait_Off()
   IF ::oSQLItems:RecCount()== 0
      WITH OBJECT TFormHlpArticulos():New(Self)
           :oFP_Unidades:lEnabled:= .F.
           :oFP_Sat:lEnabled:= .F.
           :oFP_Unidades:lEnabled:= .F.
           :oFolderItems:nIndex:= 1
           IF !Empty( ::oED_IdItem:Value )
              :oEditBuscar:Value:= AllTrim(::oED_IdItem:Value)
           ENDIF
           :ShowModal()
           IF :nModalResult = mrOK
              ::oED_IdItem:Value:= PadR( :cID_Item ,20)
              ::oED_NombreItem:Value:= :cNOM_Item
              ::oED_CostoItem:Value:= :nPU_Item
           ENDIF
      END WITH
      ::oED_IdItem:SetFocus(.T.)
      RETURN .F.
   ENDIF
   Wait_Off()
   cSQLQuery:= "SELECT nombre_unidad FROM cat_unidades_sat WHERE "+;
               "id_unidad='"+AllTrim(::oSQLItems:unidad_sat)+ "'"

   ::oNE_NombreUnidad:Value:= AppData:oMySqlMain:QueryValue(cSQLQuery)

   ::oED_NombreItem:value:= ::oSQLItems:nombre_item
   ::oED_CostoItem:Value:= ::oSQLItems:precio1
   ::oED_UnidadSat:Value:= ::oSQLItems:unidad_sat
   ::oED_ClaveSAT:Value:= ::oSQLItems:clave_sat
   ::oED_Unidad:Value:= ::oSQLItems:unidad

   cSQLQuery:= "SELECT nombre_producto FROM cat_productos_sat WHERE "+;
               "id_producto='" + AllTrim(::oSQLItems:clave_sat) + "'"
   ::oNE_NombreClaveSAT:Value:= AppData:oMySQLMain:QueryValue(cSQLQuery)
   ::oED_IdItem:SetFocus(.T.)

   RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_ISRpartidaExit( oSender, oNextCtl ) CLASS TFormItemsDetalle
  LOCAL nRetenISR,nImporte,nIva,nSubTotal

  /*
   280 / 1.1475  = 244.00
    41.38 * .16  =  39.04
                   ---------
                    283.04
   283.04 * 0.0125 -  3.04
                   --------
                    280.00

  -------------------------
  200 / 1.1475    = 174.291
  174.29 * .16    =  27.886
                   ---------
        SubTotal    202.177
 202.17 * 0.0125   -  2.572
                   --------
  */

  nRetenISR:= 0
  /*
  IF ::oED_IvaConcepto:Value==0 .AND. oSender:value > 0
     AvisoGrande( "Para calcular el ISR es necesario desglosar el IVA", "OreganoGourmet")
     ::oED_IvaConcepto:SetFocus()
     RETURN .T.
  ENDIF
  */
  ::oED_ISRporRetener:Value:= 0
  IF ::oED_ISRpartida:Value > 0
     IF ::oED_IvaConcepto:Value > 0
        nImporte:= ::oED_CostoItem:Value / 1.1475
        nImporte:= nImporte

        ::oED_CostoItem:Value:= nImporte
        ::oED_CostoItem:nClrText:= clBlue

        nIva    := nImporte * ( ::oED_IvaConcepto:Value/100 )
        ::oED_ImporteIVA:Value:= nIva

        nSubTotal:= nImporte + nIva
        //::oED_PrecioSinIVA:Value:= nSubTotal

        nRetenISR:= nImporte * (::oED_ISRpartida:Value/100)
        ::oED_ISRporRetener:Value:= nRetenISR
        ::oED_SubTotalISR:Value:= nSubTotal - nRetenISR
        ::oED_ImportePartida:Value:= nSubTotal - nRetenISR
     ELSE
        nImporte:= ::oED_CostoItem:Value
        nRetenISR:= nImporte * (::oED_ISRpartida:Value/100)
        nSubTotal:= nImporte - nRetenISR

        ::oED_ISRporRetener:Value:= nRetenISR
        ::oED_CostoItem:Value:= nImporte
        ::oED_CostoItem:nClrText:= clBlue

        ::oED_SubTotalISR:Value:= nSubTotal
        ::oED_ImportePartida:Value:= nSubTotal

     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelPartidaClick( oSender ) CLASS TFormItemsDetalle

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormItemsDetalle

  IF !::oBtnSalir:Cargo
     AvisoGrande( "Para cerrar la ventana y actualizar los datos es necesario precionar el botón <Salir>")
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD GrabarNotaCredito() CLASS TFormItemsDetalle

   LOCAL cSQLQuery
   LOCAL aUnidades
   LOCAL lGrabado := .F.

   IF Empty( AllTrim( ::cIdItemNC ) )
      AvisoGrande( "NO SE SELECCIONÓ EL CONCEPTO DE LA NOTA DE CRÉDITO.", ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   IF ::nImporteNC <= 0
      AvisoGrande( "EL IMPORTE DE LA NOTA DE CRÉDITO DEBE SER MAYOR A CERO.", ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   MySQLPingSesionBD()

   cSQLQuery:= AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_articulos WHERE id_item=?", ;
      AllTrim( ::cIdItemNC ) )

   WITH OBJECT ::oSQLItems
      :Close()
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= cSQLQuery
      :lOpen:= .T.
   END

   IF ::oSQLItems:RecCount() == 0
      AvisoGrande( "NO EXISTE EL CONCEPTO " + AllTrim( ::cIdItemNC ) + ;
               " EN EL CATÁLOGO DE ARTÍCULOS.", ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   IF Empty( ::oSQLItems:unidad_sat )
      AvisoGrande( "EL CONCEPTO NO TIENE UNIDAD SAT.", "Nota de Crédito" )
      RETURN .F.
   ENDIF

   IF Empty( ::oSQLItems:clave_sat )
      AvisoGrande( "EL CONCEPTO NO TIENE CLAVE SAT.", "Nota de Crédito" )
      RETURN .F.
   ENDIF

   // Datos fiscales del concepto.
   ::oED_IdItem:Value     := PadR( AllTrim( ::oSQLItems:id_item ), 20 )
   ::oED_NombreItem:Value := ::oSQLItems:nombre_item
   ::oED_Unidad:Value     := ::oSQLItems:unidad
   ::oED_UnidadSat:Value  := ::oSQLItems:unidad_sat
   ::oED_ClaveSAT:Value   := ::oSQLItems:clave_sat

   cSQLQuery:= AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT nombre_unidad,descrip_unidad " + ;
      "FROM cat_unidades_sat WHERE id_unidad=?", ;
      AllTrim( ::oSQLItems:unidad_sat ) )

   aUnidades:= AppData:oMySQLMain:QueryArray( cSQLQuery )

   IF ValType( aUnidades ) == "A" .AND. Len( aUnidades ) > 0
      ::oNE_NombreUnidad:Value      := aUnidades[1,1]
      ::oED_UnidadSat:cTooltipTitle := aUnidades[1,1]
      ::oED_UnidadSat:cTooltip      := aUnidades[1,2]
   ENDIF

   // Una sola partida por Nota de Crédito.
   ::oED_CantidadItem:Value := 1

   // El importe aplicado es TOTAL IVA incluido.
   ::oED_CostoItem:Value := ::nImporteNC

   // Mismo IVA configurado en TFormFacturaSIA.
   ::oED_IvaConcepto:Value := ::oParent:oParent:oED_IVA:Value

   ::oED_DesctoItem:Value  := 0
   ::oED_ISRpartida:Value  := 0
   ::oED_ISRporRetener:Value:= 0

   // La ventana no se muestra: FormShow no corre. Lo que BtnCapturaClick
   // necesita de FormShow (el folio de la partida) se fija aqui igual que alli.
   IF ValType( ::xFolioActual ) != "C"
      ::xFolioActual := ::oParent:oParent:oNE_FolioFactura:Value
   ENDIF
   IF ! ::oParent:oParent:lAddChg .AND. ::oParent:oParent:lEditarFactura
      ::xFolioActual := ::oParent:oParent:oSQLHistorico:folio_factura
   ENDIF

   // Mismo calculo de BrwDetallePartidas. oBtnOkPartida es el boton que
   // dispara BtnCapturaClick en el .xfm (oBtnCaptura nunca existio).
   ::ED_CantidadItemExit( ::oED_CantidadItem, ::oBtnOkPartida )

   // Y la grabacion actual: encabezado + folio + facturas_detalle.
   // BtnCapturaClick regresa .T. solo si grabo.
   lGrabado := ( ::BtnCapturaClick( ::oBtnOkPartida ) == .T. )

   // Cierre interno: sin el aviso de "presione el boton <Salir>" de FormClose.
   ::oBtnSalir:Cargo := .T.

RETURN lGrabado

//------------------------------------------------------------------------------
