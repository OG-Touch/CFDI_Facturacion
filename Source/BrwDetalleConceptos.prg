/*
 * Proyecto: CFDI_OREGANO
 * Fichero: BrwDetallePart
 idas.prg
 * Descripción:
 * Autor:
 * Fecha: 14/08/2017
 */

#include "Xailer.ch"

CLASS TFormItemsConceptos FROM TDarkForm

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
   COMPONENT oLabel155
   COMPONENT oLabel23
   COMPONENT oLabel154
   COMPONENT oLabel160
   COMPONENT oLabel321
   COMPONENT oBevel5
   COMPONENT oED_IdItem
   COMPONENT oBevel6
   COMPONENT oED_Unidad
   COMPONENT oLabel322
   COMPONENT oBevel7
   COMPONENT oED_CantidadItem
   COMPONENT oBevel8
   COMPONENT oED_IvaConcepto
   COMPONENT oLabel22
   COMPONENT oLabel320
   COMPONENT oED_CostoItem
   COMPONENT oBevel9
   COMPONENT oED_DesctoItem
   COMPONENT oLabel161
   COMPONENT oED_PrecioDescto
   COMPONENT oBevel10
   COMPONENT oED_PrecioSinIVA
   COMPONENT oED_ImportePartida
   COMPONENT oLabel162
   COMPONENT oBtnOkPartida
   COMPONENT oBtnUndoPartida
   COMPONENT oBevel11
   COMPONENT oED_ClaveSAT
   COMPONENT oNE_NombreUnidad
   COMPONENT oBevel12
   COMPONENT oED_UnidadSAT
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
   COMPONENT oDbfFacturaD
   COMPONENT oDbfRemisionM
   COMPONENT oDbfRemisionD
   COMPONENT oDbfDSCajas
   COMPONENT oDbfDSItems
   COMPONENT oNtxDataSource
   COMPONENT oSQLDetalle
   COMPONENT oBevel19
   COMPONENT oBtnAddPartida
   COMPONENT oBtnDelPartida
   COMPONENT oBtnSalir
   COMPONENT oNE_NombreClaveSAT

   DATA aCajas INIT {}
   DATA nCapturaItem,xFolioActual INIT 0
   DATA lCapturaSIA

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
   METHOD AbreDbfSIA()
   METHOD BtnCapturaClickOld()
   METHOD CalculaTotal()
   METHOD BtnAddPartidaClick( oSender )
   METHOD BtnSalirClick( oSender )
   METHOD FormShow( oSender )
   METHOD BuscarItemsCFDI()

ENDCLASS

#include "BrwDetalleConceptos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormItemsConceptos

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

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormItemsConceptos

  IF ::lCapturaSIA
     ::AbreDbfSIA()
  ENDIF
  IF ::nCapturaItem==0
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
             MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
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
METHOD BtnCapturaClick( oSender ) CLASS TFormItemsConceptos
  LOCAL nFolCompra, nSubTotal, nImpTotal, nImpAuxi, nDescto1, nDescto2,nPrecio
  LOCAL nDescuentos, nNumCuenta, cNumCompra, nCostoReal,nCantidad,nImporteIVA
  LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, oSQLEmpresas,nDescuento
  LOCAL aLastFolios, nFolio, nLen, aFolios, nLastFolio,nImporte,nPrecioDescto
  LOCAL nPrecioIVA,nImpDescto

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
     IF !Empty( AllTrim( ::oParent:oParent:oNE_CodeCliente:Value ) )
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
                      "id_cliente='" + AllTrim( ::oParent:oParent:oNE_CodeCliente:Value ) + "'"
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
           ::xFolioActual:= AllTrim(oSQLEmpresas:serie_factura)+StrZero(nFolioFactura,8)
           ::oParent:oParent:oNE_FolioFactura:Cargo:= AllTrim(oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)

        ELSE
           ::oParent:oParent:oSQLHistorico:serie:= ""
           ::oParent:oParent:oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
           ::xFolioActual:= StrZero(nFolioFactura,8)
           ::oParent:oParent:oNE_FolioFactura:Cargo:= StrZero(nFolioFactura,8)
        ENDIF
        ::oParent:oParent:oSQLHistorico:ID_EMPRESA:= AppData:cIDCompany
        ::oParent:oParent:oSQLHistorico:FECHA_FACTURA:= ::oParent:oParent:oED_FechaFactura:Value
        ::oParent:oParent:oSQLHistorico:HORA_FACTURA:= Time()
        ::oParent:oParent:oSQLHistorico:ID_CLIENTE := ::oParent:oParent:oNE_ClaveCliente:Value
        ::oParent:oParent:oSQLHistorico:RFC_CLIENTE:= ::oParent:oParent:oED_RFC:Value
        ::oParent:oParent:oSQLHistorico:TIPO_CFDI:= "Normal"
        ::oParent:oParent:oSQLHistorico:FECHA_FACTURA:= ::oParent:oParent:oED_FechaFactura:Value
        ::oParent:oParent:oSQLHistorico:ESTATUS:= "P"
        ::oParent:oParent:oSQLHistorico:SEND_EMAIL:= "N"
        ::oParent:oParent:oSQLHistorico:VIGENTE:= "S"
        ::oParent:oParent:oSQLHistorico:FECHA_VENTA:= Date()
        ::oParent:oParent:oSQLHistorico:TIPO_CFDI:= "Normal"
        ::oParent:oParent:oSQLHistorico:TIPO_FACTURA:= "Clientes"
        ::oParent:oParent:oSQLHistorico:TIPO_CONSUMO:= "No Apica"
        ::oParent:oParent:oSQLHistorico:FACTURA_DELDIA:= "No Apica"
        ::oParent:oParent:oSQLHistorico:FECHA_PAGO:= Date()
        IF ! ::lCapturaSIA
            ::oParent:oParent:oSQLHistorico:USO_CFDI:= ::oParent:oParent:oED_UsoCFDI:Value
            ::oParent:oParent:oSQLHistorico:REGIMEN_RECEPTOR:= ::oParent:oParent:oED_Regimen:Value
            // ::oParent:oParent:oSQLHistorico:forma_pago:= ::oParent:oParent:oED_FormaDePago:value
            // ::oParent:oParent:oSQLHistorico:metodo_pago:= ::oParent:oParent:oED_MetodoDePago:value
            // ::oParent:oParent:oSQLHistorico:tipo_impuesto:= ::oParent:oParent:oED_TipoDeImpuesto:value
        ENDIF
        IF ::oParent:oParent:oSQLClientes:RecCount()>0
           ::oParent:oParent:oSQLHistorico:nom_cliente:= ::oParent:oParent:oSQLClientes:nombre_cliente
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
  ELSE
     ::xFolioActual:= ::oParent:oParent:oSQLHistorico:folio_factura
  ENDIF
  nDescuento:= 0
  nPrecioDescto:= 0
  IF ::oED_DesctoItem:Value > 0
     IF ::oED_IvaConcepto:Value > 0
         nIVA:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         nPrecioIVA:= ::oED_PrecioDescto:Value / nIVA
         nIVA:= ( ::oED_IvaConcepto:Value / 100 )
         nImporteIVA:= nPrecioIVA * nIVA
         nImporteIVA:= nImporteIVA * ::oED_CantidadItem:value
         nDescuento:=  ( ::oED_CostoItem:Value - ::oED_PrecioDescto:Value )
         nSubTotal:= ( ::oED_ImportePartida:Value - nDescuento )
      ELSE
         nPrecioIVA:= 0
         nImporteIVA:= 0
         nSubTotal:= ::oED_ImportePartida:Value
      ENDIF
  ELSE
      IF ::oED_IvaConcepto:Value > 0
         nIVA:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         nPrecioIVA:= ::oED_CostoItem:Value / nIVA
         nImporteIVA:= nPrecioIVA * ( ::oED_IvaConcepto:Value / 100 )
         nImporteIVA:= nImporteIVA * ::oED_CantidadItem:value
         nSubTotal:= ::oED_ImportePartida:Value
      ELSE
         nPrecioIVA:= 0
         nImporteIVA:= 0
      ENDIF
  ENDIF
  ::oSQLDetalle:AddNew()
  ::oSQLDetalle:id_empresa:= AppData:cIDCompany
  ::oSQLDetalle:fecha_factura:= ::oParent:oParent:oED_FechaFactura:Value
  ::oSQLDetalle:folio_factura:= ::xFolioActual
  ::oSQLDetalle:id_item:= ::oED_IdItem:Value
  ::oSQLDetalle:nom_item:= ::oED_NombreItem:Value
  ::oSQLDetalle:unidad:= ::oED_Unidad:cText
  ::oSQLDetalle:unidad_sat:= ::oED_UnidadSat:Value
  ::oSQLDetalle:clave_sat:= ::oED_ClaveSAT:Value
  ::oSQLDetalle:tipo_iva:= "IVA Incluido"
  ::oSQLDetalle:cantidad:= ::oED_CantidadItem:value
  ::oSQLDetalle:precio:= ::oED_CostoItem:Value
  ::oSQLDetalle:precio_iva:= ::oED_PrecioSinIVA:Value
  ::oSQLDetalle:precio_descto:= ::oED_PrecioDescto:Value
  ::oSQLDetalle:subtotal:= ::oED_ImportePartida:Value
  ::oSQLDetalle:total:=  ::oED_ImportePartida:Value
  ::oSQLDetalle:descto1:= ::oED_DesctoItem:Value
  ::oSQLDetalle:descuento:= nDescuento
  ::oSQLDetalle:subtotal_descuentos:= nDescuento * ::oED_CantidadItem:value
  ::oSQLDetalle:subtotal_coniva:= ::oED_PrecioSinIVA:Value * ::oED_CantidadItem:value
  ::oSQLDetalle:iva_importe:=  ::oED_ImportePartida:Value - (::oED_PrecioSinIVA:Value * ::oED_CantidadItem:Value)
  ::oSQLDetalle:iva_porciento:= ::oED_IvaConcepto:Value
  ::oSQLDetalle:Update()
  oSQLEmpresas:End()
  oSQLEmpresas:= NIL
  ::nCapturaItem:= ::nCapturaItem + 1
  //::lAddItems:= .T.
  ::oED_IdItem:Value  := Space(20)
  ::oED_CantidadItem:Value:= 1
  ::oED_CostoItem:value:= 0
  ::oED_DesctoItem:value:= 0
  ::oED_UnidadSat:Value:= ""
  ::oED_ClaveSAT:Value:= ""
  ::oED_Unidad:Value:= ""
  ::oNE_NombreUnidad:Value:= ""
  ::oED_NombreItem:Value:= ""
  ::oED_PrecioDescto:Value:= 0.00
  ::oED_PrecioSinIVA:Value:= 0.00
  ::oED_ImportePartida:Value:= 0.00
  Wait_Off()
  ::CalculaTotal(.T.)
  IF ::nCapturaItem==1
     WITH OBJECT ::oParent:oParent:oSQLDetalle
          :close()
          :oDataSource:= AppData:oMySQLMain
          :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                     "FROM facturas_detalle AS detalle " + ;
                     "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                     "WHERE detalle.id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                     "detalle.folio_factura='" + ::xFolioActual + "'"
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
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
METHOD BtnCapturaClickOld( oSender ) CLASS TFormItemsConceptos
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
  cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
  oEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
  oEmpresa:Open()
  IF ::nCapturaItem == 0
     IF ::oParent:oSQLFacturas:lOnAppend()
        ::oSQLEmpresas:refresh()
        nFolioFactura:= ::oSQLEmpresas:FOL_FACTURAS + 1
        nLastFolio:= 0
        cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_historico "+;
                    "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                    "ORDER BY id_empresa,folio_factura"
        aLastFolios:= AppData:oMySQLMain:QueryArray( cSQLQuery )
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
              nFolioFactura := nLastFolio
           ELSE
              IF nLastFolio==nFolioFactura
                 nFolioFactura := nLastFolio+1
              ENDIF
           ENDIF
        ENDIF
        ::oSQLEmpresas:Edit()
        ::oSQLEmpresas:FOL_FACTURAS:= nFolioFactura
        ::oSQLEmpresas:Update()
        ::oParent:oSQLFacturas:ID_CLIENTE := ::oNE_ClaveCliente:Value
        ::oParent:oSQLFacturas:FOLIO_FACTURA:= StrZero(nFolioFactura,8)
        IF ::oCbxTipoIvaPartida:nIndex=3 .OR. ::oCbxTipoIvaPartida:cText= "Sin IVA"
           ::oParent:oSQLFacturas:IVA_PORCIENTO:= 0
           ::oParent:oSQLFacturas:IVA:= 0
        ENDIF
        IF aClientes != NIL
           IF Len(aClientes) > 0
              ::oParent:oSQLFacturas:nom_cliente:= aClientes[1, 3]
              ::oParent:oSQLFacturas:dom_cliente:= aClientes[1, 4]
              ::oParent:oSQLFacturas:num_int_cliente:= aClientes[1, 5]
              ::oParent:oSQLFacturas:num_ext_cliente:= aClientes[1, 6]
              ::oParent:oSQLFacturas:col_cliente:= aClientes[1, 7]
              ::oParent:oSQLFacturas:codpos_cliente:= aClientes[1, 8]
              ::oParent:oSQLFacturas:loc_cliente:= aClientes[1, 9]
              ::oParent:oSQLFacturas:mun_cliente:= aClientes[1,10]
              ::oParent:oSQLFacturas:edo_cliente:= aClientes[1,11]
           ENDIF
        ENDIF
        ::oParent:oSQLFacturas:Update()
     ENDIF
     WITH OBJECT ::oSQLDetalle
          :oDataSource:= AppData:oMySQLMain
          :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                     "FROM facturas_detalle AS detalle " + ;
                     "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                     "WHERE detalle.id_empresa='"  + ::oParent:oSQLFacturas:id_empresa + "' " + ;
                     "AND detalle.folio_factura='" + ::oParent:oSQLFacturas:folio_factura + "' ORDER BY id_empresa,folio_factura"
          :Close()
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                      :cLastError, "Error de conexion.." )
             RETURN NIL
          ENDIF
     END WITH
  ENDIF
  ::oSQLDetalle:AddNew()
  ::oSQLDetalle:id_empresa:= ::oParent:oSQLFacturas:id_empresa
  ::oSQLDetalle:folio_factura:= ::oParent:oSQLFacturas:folio_factura
  ::oSQLDetalle:fecha_factura:= ::oParent:oSQLFacturas:fecha_factura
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
     nIVA:= (::oED_CostoItem:Value * ::oED_CantidadItem:Value)-(::oED_PrecioIVA:Value*::oED_CantidadItem:Value)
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
  ::RequestState()

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormItemsConceptos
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
  Wait_Off()
  ::oBrwDetalle:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemExit( oSender, oNextCtl ) CLASS TFormItemsConceptos
  LOCAL oWait, cID_Item, oSQLItems, cSQLQuery, nFieldPos,cMedida,aUnidades

  IF !EMPTY( Alltrim(oSender:value) )
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_DesctoItem .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_NombreItem
      ELSE
         IF oNextCtl == ::oBtnUndoPartida
            RETURN NIL
         ENDIF
         ::oBtnUndoPartida:Click()
         oNextCtl:SetFocus()
         RETURN NIL
      ENDIF
      oSender:value:= Upper(oSender:value)
      Wait_On("Buscando coincidencias de conceptos..","Conexión")
      IF ::lCapturaSIA
         ::oDbfDSItems:OrdSetFocus(1)
         IF !::oDbfDSItems:Seek( Alltrim(oSender:value) )
            ::BuscarItemsCFDI()
            RETURN .T.
         ENDIF
         /*
            Wait_Off()
            WITH OBJECT TFormArticuloSIA():New(Self)
                 IF !Empty( ::oED_IdItem:Value )
                    :oEditBuscar:Value:= AllTrim(::oED_IdItem:Value)
                    :oRadioBuscar:nIndex:= 2
                    :oBtnBuscar:Click()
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
         */
         IF ::oDbfDSItems:unidad_sat==NIL .OR. Empty(::oDbfDSItems:unidad_sat)
            MsgStop("EL Concepto o artículo no tiene <unidad> SAT")
            RETURN .F.
         ENDIF
         IF ::oDbfDSItems:clave_sat==NIL .OR. Empty(::oDbfDSItems:clave_sat)
            MsgStop("EL Concepto o artículo no tiene <clave> SAT")
            RETURN .F.
         ENDIF
         IF ::oDbfDSItems:FieldExist("DESCRIPCIO")
            ::oED_NombreItem:value:= ::oDbfDSItems:descripcio
         ELSEIF ::oDbfDSItems:FieldExist("TITULO")
            ::oED_NombreItem:value:= ::oDbfDSItems:titulo
         ENDIF
         ::oED_CostoItem:Value:= ::oDbfDSItems:precio
         ::oED_UnidadSat:Value:= ::oDbfDSItems:unidad_sat
         ::oED_ClaveSAT:Value:= ::oDbfDSItems:clave_sat
         cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
                     "id_unidad='"+AllTrim(::oDbfDSItems:unidad_sat)+ "'"
         aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
         IF ValType(aUnidades)="A"
            IF Len( aUnidades ) > 0
               ::oNE_NombreUnidad:Value:= aUnidades[1,1]
               ::oED_UnidadSat:cTooltipTitle:=aUnidades[1,1]
               ::oED_UnidadSat:cTooltip:=aUnidades[1,2]
            ENDIF
         ENDIF
      ELSE
         MYSQL_PING( AppData:oMySQLMain:Handle )
         oSender:value:= AllTrim(Upper( oSender:value ))
         cSQLQuery:= "SELECT * FROM cat_articulos WHERE id_item='" + AllTrim(oSender:value) + "'"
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
                 :oFP_SIA:lEnabled:= .F.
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
            oSender:SetFocus(.T.)
            RETURN .F.
         ENDIF
         Wait_Off()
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
         RETURN .F.
      ENDIF
      Wait_Off()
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
METHOD ED_IdItemKeyDown( oSender, nKey, nFlags ) CLASS TFormItemsConceptos

  IF nKey == VK_ESCAPE
     ::oBtnUndoPartida:Click()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemBtnClick( oSender, Value ) CLASS TFormItemsConceptos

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
              ::oED_Unidad:Value:= :cUNI_Item
              ::oED_UnidadSAT:Value:= :cUNI_SAT
              ::oED_ClaveSAT:Value:= :cID_SAT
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
      RETURN .F.
   ENDIF
   oSender:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CantidadItemExit( oSender, oNextCtl ) CLASS TFormItemsConceptos
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte,cImporte,cEntero,cDecimal,cSubTotalIVA

   IF oNextCtl == ::oBtnUndoPartida
      RETURN NIL
   ENDIF

   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oED_IvaConcepto:Value > 0
            nIVA:=  1 + ( ::oED_IvaConcepto:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIVA
         ELSE
            nImporte:= ::oED_PrecioDescto:Value
         ENDIF
         cImporte:= AllTrim(Str(nImporte))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oED_PrecioSinIVA:Value:= Val( cSubTotalIVA )
      ENDIF
   ELSE
      nIVA:= 0
      nImporte:= 0
      IF ::oED_IvaConcepto:Value > 0
         nIVA:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIVA
      ELSE
         nImporte:= ::oED_CostoItem:Value
      ENDIF

      cImporte:= AllTrim(Str(nImporte))
      cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
      cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
      cSubTotalIVA:= cEntero+"."+cDecimal

      ::oED_PrecioDescto:Value:= 0
      ::oED_PrecioSinIVA:Value:= Val( cSubTotalIVA )

   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IvaConceptoExit( oSender, oNextCtl ) CLASS TFormItemsConceptos
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte,cImporte,cEntero,cDecimal,cSubTotalIVA

   IF oNextCtl == ::oBtnUndoPartida
      RETURN NIL
   ENDIF
   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oED_IvaConcepto:Value > 0
            nIva:=  1 + ( ::oED_IvaConcepto:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIva
         ELSE
            nImporte:= ::oED_PrecioDescto:Value
         ENDIF
         cImporte:= AllTrim(Str(nImporte))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oED_PrecioSinIVA:Value:= Val( cSubTotalIVA )
      ENDIF
   ELSE
      nIva:= 0
      nImporte:= 0
      IF ::oED_IvaConcepto:Value > 0
         nIva:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIva
      ELSE
         nImporte:= ::oED_CostoItem:Value
      ENDIF

      cImporte:= AllTrim(Str(nImporte))
      cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
      cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
      cSubTotalIVA:= cEntero+"."+cDecimal

      ::oED_PrecioDescto:Value:= 0
      ::oED_PrecioSinIVA:Value:= nImporte
      ::oED_PrecioSinIVA:Value:= Val( cSubTotalIVA )

   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CostoItemExit( oSender, oNextCtl ) CLASS TFormItemsConceptos
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte,cImporte,cEntero,cDecimal,cSubTotalIVA

   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oED_IvaConcepto:Value > 0
            nIva:=  1 + ( ::oED_IvaConcepto:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIva
         ELSE
            nImporte:= ::oED_PrecioDescto:Value
         ENDIF
         cImporte:= AllTrim(Str(nImporte))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oED_PrecioSinIVA:Value:= Val( cSubTotalIVA )

      ENDIF
   ELSE
      nIva:= 0
      nImporte:= 0
      IF ::oED_IvaConcepto:Value > 0
         nIva:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIva
      ELSE
         nImporte:= ::oED_CostoItem:Value
      ENDIF
      cImporte:= AllTrim(Str(nImporte))
      cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
      cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
      cSubTotalIVA:= cEntero+"."+cDecimal

      ::oED_PrecioDescto:Value:= 0
      ::oED_PrecioSinIVA:Value:= Val( cSubTotalIVA )

   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_DesctoItemExit( oSender, oNextCtl ) CLASS TFormItemsConceptos
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte,cImporte,cEntero,cDecimal,cSubTotalIVA

   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oED_IvaConcepto:Value > 0
            nIva:=  1 + ( ::oED_IvaConcepto:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIva
         ELSE
            nImporte:= ::oED_PrecioDescto:Value
         ENDIF
         cImporte:= AllTrim(Str(nImporte))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oED_PrecioSinIVA:Value:= Val( cSubTotalIVA )
      ENDIF
   ELSE
      nIva:= 0
      nImporte:= 0
      IF ::oED_IvaConcepto:Value > 0
         nIva:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIva
      ELSE
         nImporte:= ::oED_CostoItem:Value
      ENDIF
      cImporte:= AllTrim(Str(nImporte))
      cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
      cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
      cSubTotalIVA:= cEntero+"."+cDecimal

      ::oED_PrecioDescto:Value:= 0
      ::oED_PrecioSinIVA:Value:= Val( cSubTotalIVA )

   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormItemsConceptos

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
METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormItemsConceptos
  LOCAL cSQLQuery,cUnidad

  IF !EMPTY( Alltrim(oSender:value) )
     IF oNextCtl == ::oBtnUndoPartida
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
  ::oBtnOkPartida:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormItemsConceptos

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD AbreDbfSIA() CLASS TFormItemsConceptos
  LOCAL cSQLQuery,cPathDBF,cPathNTX,cID_Caja,nHd

  cSQLQuery:= "SELECT sia_dbf FROM cat_empresas "+ ;
              "WHERE id_empresa='" + AppData:cIDCompany + "'"
  cPathDBF:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  cSQLQuery:= "SELECT sia_ntx FROM cat_empresas "+ ;
              "WHERE id_empresa='" + AppData:cIDCompany + "'"
  cPathNTX:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF !Empty( AllTrim(cPathDBF) )
		nHd := FCreate( GetTempFilename(AllTrim(cPathDBF)) )
		IF FError() != 0
			MsgStop( "NO SE PUEDE TENER ACCESO A LA RUTA ESPECIFICADA.."+CRLF+AllTrim(cPathDBF))
			return ( .F. )
		ENDIF
      ::oNtxDataSource:cConnect:= AllTrim(cPathDBF)
      IF HB_FileExists( AllTrim(cPathDBF)+"\SIACARTI.DBF"  )
         WITH OBJECT ::oDbfDSItems
             :cName:= "SIACARTI.DBF"
             :aIdxFiles:= { AllTrim(cPathDBF) + "\SIACARTI.NTX", ;
                            AllTrim(cPathDBF) + "\SIACART2.NTX", ;
                            AllTrim(cPathDBF) + "\SIACART3.NTX", ;
                            AllTrim(cPathDBF) + "\SIACART4.NTX" }
             :lOpen:= .T.
             :OrdSetFocus(1)
         END WITH
      ELSE
         WITH OBJECT ::oDbfDSItems
             :cName:= "SIACLIBR.DBF"
             IF File( AllTrim(cPathDBF) + "\SIACLIBR.NTX" )
                :aIdxFiles:= { AllTrim(cPathDBF) + "\SIACLIBR.NTX", ;
                               AllTrim(cPathDBF) + "\SIACLIB3.NTX"}
             ENDIF
             :lOpen:= .T.
             :OrdSetFocus(1)
         END WITH
      ENDIF
     IF File( AllTrim(cPathDBF)+"\SIACCAJA.DBF"  )
        WITH OBJECT ::oDbfDSCajas
             :cName:= "SIACCAJA.DBF"
             IF File( AllTrim(cPathNTX) + "\SIACCAJA.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIACCAJA.NTX" }
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     IF File( AllTrim(cPathDBF)+"\SIADVENT.DBF" )
        WITH OBJECT ::oDbfFacturaD
             :cName:= "SIADVENT.DBF"
             IF File( AllTrim(cPathNTX) + "\SIADVENT.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIADVENT.NTX" }
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     IF File( AllTrim(cPathDBF)+"\SIAMVENT.DBF" )
        WITH OBJECT ::oDbfRemisionM
             :cName:= "SIAMVENT.DBF"
             IF File( AllTrim(cPathNTX) + "\SIAMVENT.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIAMVENT.NTX",;
                               AllTrim(cPathNTX) + "\SIAMVEN2.NTX",;
                               AllTrim(cPathNTX) + "\SIAMVEN3.NTX"}
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     IF File( AllTrim(cPathDBF)+"\SIADVENT.DBF" )
        WITH OBJECT ::oDbfRemisionD
             :cName:= "SIADVENT.DBF"
             IF File( AllTrim(cPathNTX) + "\SIADVENT.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIADVENT.NTX"}
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
   ENDIF

  RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormItemsConceptos
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, oSQLCliente
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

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

   nIva := 0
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
         rfc_cliente=?,nom_cliente=?, id_cliente=?, sumatoria=?, iva=?,
         total=?, descuentos=? WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
      ENDTEXT
      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                              ::oParent:oParent:oED_RFC:Value, ;
                              ::oParent:oParent:oNE_NombreCliente:Value, ;
                              ::oParent:oParent:oNE_ClaveCliente:Value, ;
                              AllTrim(Str(::oNE_Sumatoria:Value)), ;
                              AllTrim(Str(::oNE_ImporteIVA:Value)), ;
                              AllTrim(Str(::oNE_TotalGeneral:Value)), ;
                              AllTrim(Str(::oNE_ImporteDescuento:Value)), ;
                              ::oParent:oParent:oSQLHistorico:folio_factura, ;
                              DToS(::oParent:oParent:oSQLHistorico:fecha_factura), ;
                              ::oParent:oParent:oSQLHistorico:id_empresa )
      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oParent:oParent:oSQLHistorico:RefreshCurrent()
   ENDIF
   ::oNE_ImporteIVA:nClrPane:= IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteDescuento:nClrPane := IF( ::oNE_ImporteDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubDescuento:nClrPane:= IF( ::oNE_SubDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_PorCienIVA:nClrPane:= IF( ::oNE_PorCienIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteIVA:nClrPane:= IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubIVA:nClrPane:= IF( ::oNE_SubIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_TotalGeneral:Value:= ::oNE_TotalGeneral:Value

   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnAddPartidaClick( oSender ) CLASS TFormItemsConceptos

  ::oED_IdItem:Cargo:= "..."
  ::oED_IdItem:Value  := Space(20)
  ::oED_CantidadItem:Value:= 1
  ::oED_CostoItem:value:= 0
  ::oED_DesctoItem:value:= 0
  ::oED_UnidadSat:Value:= "EA"
  ::oED_Unidad:Value:= "No Aplica"
  ::oED_NombreItem:Value:= Space(50)
  ::oED_PrecioDescto:Value:= 0.00
  ::oED_PrecioSinIVA:Value:= 0.00
  ::oED_ImportePartida:Value:= 0.00

  ::oED_IdItem:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSalirClick( oSender ) CLASS TFormItemsConceptos
   ::oParent:oParent:oSQLDetalle:Refresh()
   ::oParent:oParent:oBrwDetalle:refresh()
   ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BuscarItemsCFDI() CLASS TFormItemsConceptos
   LOCAL cSQLQuery,aUnidades

   MYSQL_PING( AppData:oMySQLMain:Handle )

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
