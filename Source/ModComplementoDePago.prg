/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModComplementoDePago.prg
 * Descripción:
 * Autor:
 * Fecha: 07/06/2023
 */

#include "Xailer.ch"

CLASS TFormComplementoPagos FROM TDarkForm

   COMPONENT oTabCtrl
   COMPONENT oFolderPage4
   COMPONENT oBevel51
   COMPONENT oBevel139
   COMPONENT oBevel140
   COMPONENT oBevel141
   COMPONENT oLabel396
   COMPONENT oLabel399
   COMPONENT oLabel429
   COMPONENT oBevel142
   COMPONENT oBevel143
   COMPONENT oNE_FolioFacturaPagos
   COMPONENT oBevel145
   COMPONENT oBevel170
   COMPONENT oED_PorCienIvaPagos
   COMPONENT oED_MontoDelPago
   COMPONENT oBV_ItemPagos
   COMPONENT oBevel71
   COMPONENT oLabel354
   COMPONENT oBtnAddDR
   COMPONENT oBtnDelDR
   COMPONENT oBrwUUID
   COMPONENT oBrwUUIDColumn1
   COMPONENT oBrwUUIDColumn2
   COMPONENT oBrwUUIDColumn3
   COMPONENT oBrwUUIDColumn4
   COMPONENT oBrwUUIDColumn5
   COMPONENT oBrwUUIDColumn6
   COMPONENT oBV_OkCancel
   COMPONENT oBtnOkPagos
   COMPONENT oBtnUndoPagos
   COMPONENT oBevel144
   COMPONENT oED_FechaCfdiPagos
   COMPONENT oNE_HoraFacturaPagos
   COMPONENT oLabel430
   COMPONENT oLabel397
   COMPONENT oBevel187
   COMPONENT oED_RfcPagos
   COMPONENT oLabel434
   COMPONENT oTF_Pagos
   COMPONENT oTabsFolderPage1
   COMPONENT oTabsFolderPage2
   COMPONENT oBevel162
   COMPONENT oLabel355
   COMPONENT oLabel342
   COMPONENT oLabel432
   COMPONENT oLabel324
   COMPONENT oBevel163
   COMPONENT oBevel164
   COMPONENT oED_FolioInternoPagos
   COMPONENT oLabel341
   COMPONENT oED_MonedaDR
   COMPONENT oLabel427
   COMPONENT oED_TipoCambioPagos
   COMPONENT oNE_UUID_Pagos
   COMPONENT oBevel179
   COMPONENT oED_FechaDePagoPagos
   COMPONENT oBevel165
   COMPONENT oED_Parcialidad_Pagos
   COMPONENT oNE_FormaDePagoPagos
   COMPONENT oED_FormaDePagoPagos
   COMPONENT oLabel433
   COMPONENT oGB_CamposOpcionales
   COMPONENT oBevel169
   COMPONENT oLabel173
   COMPONENT oLabel174
   COMPONENT oLabel337
   COMPONENT oLabel338
   COMPONENT oLabel175
   COMPONENT oED_NumOperacionPagos
   COMPONENT oED_RFCBancoEmisor
   COMPONENT oED_CuentaOrdenante
   COMPONENT oED_RFCBancoDestionp
   COMPONENT oED_CuentaBancariaReceptor
   COMPONENT oBevel188
   COMPONENT oLabel435
   COMPONENT oCbxTipoIvaPagos
   COMPONENT oLabel339
   COMPONENT oED_SubTotalPago
   COMPONENT oLabel425
   COMPONENT oED_IvaPago
   COMPONENT oLabel426
   COMPONENT oED_ImportePagado
   COMPONENT oLabel325
   COMPONENT oBevel167
   COMPONENT oED_SaldoAnt_Pagos
   COMPONENT oLabel326
   COMPONENT oED_SaldoIns_Pagos
   COMPONENT oBevel168
   COMPONENT oBtnUndoDR
   COMPONENT oBtnOkDR
   COMPONENT oNE_NombreCustomer
   COMPONENT oNE_IdCliente
   COMPONENT oSQLClientes

   PROPERTY nSlide INIT aniCENTER

   METHOD CreateForm()
   METHOD TabCtrlChange( oSender, nIndex, nFromTab )
   METHOD TabCtrlKeyDown( oSender, nKey, nFlags )
   METHOD BtnAddDRClick( oSender )
   METHOD BtnDelDRClick( oSender )
   METHOD BrwUUIDChange( oSender, lBookMarkChanged )
   METHOD BtnGrabarPagosClick( oSender )
   METHOD BtnCancelCapturaClick( oSender )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ED_RfcPagosExit( oSender, oNextCtl )
   METHOD ED_FolioFacturaPagosExit( oSender, oNextCtl )
   METHOD ED_FolioInternoPagosBtnClick( oSender, Value )
   METHOD ED_FormaDePagoPagosBtnClick( oSender, Value )
   METHOD ED_FormaDePagoPagosExit( oSender, oNextCtl )
   METHOD CbxTipoIvaPagosExit( oSender, oNextCtl )
   METHOD ED_ImportePagadoExit( oSender, oNextCtl )
   METHOD ED_SaldoIns_PagosExit( oSender, oNextCtl )
   METHOD BtnUndoDRClick( oSender )
   METHOD BtnOkDRClick( oSender )
   METHOD FormShow( oSender )
   METHOD ED_PorCienIvaPagosCreate( oSender )

ENDCLASS

#include "ModComplementoDePago.xfm"

//------------------------------------------------------------------------------

METHOD TabCtrlChange( oSender, nIndex, nFromTab ) CLASS TFormComplementoPagos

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
      ::oFolderPage3:lEnabled:= .F.
      ::oFolderPage4:lEnabled:= .F.
      ::oDBBrowse2:SetFocus(.T.)
   ENDIF
   IF ::oSQLHistorico:lOnAppend() .OR. ::oSQLHistorico:lOnEdit()
      ::oSQLHistorico:Cancel()
   ENDIF
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------

METHOD TabCtrlKeyDown( oSender, nKey, nFlags ) CLASS TFormComplementoPagos

   IF nKey == VK_F2
      IF oSender:nIndex == 2
         // MsgStop( "SE PRESIONO F2" )
      ENDIF
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------

METHOD BtnAddDRClick( oSender ) CLASS TFormComplementoPagos

   IF ::oED_PorCienIvaPagos:Value==0
      AvisoGrande( "ES NECESARIO QUE PONGA UN POR CIENTO DE IVA..","CFDI 4.0" )
      ::oED_PorCienIvaPagos:SetFocus(.T.)
      RETURN .F.
   ENDIF

   ::oED_FolioInternoPagos:lEnabled:= .T.
   ::oED_Parcialidad_Pagos:lEnabled:= .T.
   ::oED_ImportePagado:lEnabled:= .T.
   ::oED_SaldoAnt_Pagos:lEnabled:= .T.
   ::oED_SaldoIns_Pagos:lEnabled:= .T.
   IF ::oSQLDoctosDR:lOnAppend() .OR. ::oSQLDoctosDR:lOnEdit()
      ::oSQLDoctosDR:Cancel()
   ENDIF
   ::oSQLDoctosDR:AddNew()
   ::oED_FolioInternoPagos:SetFocus(.T.)
   ::oBtnOkDR:lEnabled:= .T.
   ::oBtnUndoDR:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnDelDRClick( oSender ) CLASS TFormComplementoPagos

  ::oBrwUUID:Delete()
  IF ::oBrwUUID:nLen>0
     ::oED_MontoDelPago:Value:= ::oED_MontoDelPago:Value + ::oSQLDoctosDR:importe_pago
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD BrwUUIDChange( oSender, lBookMarkChanged ) CLASS TFormComplementoPagos

  IF lBookMarkChanged .OR. ::oBrwUUID:nLen==1
     IF ::oBrwUUID:nLen > 0
        ::oED_FolioInternoPagos:Value:= ::oSQLDoctosDR:folio_interno
        ::oED_TipoCambioPagos:Value:= ::oSQLDoctosDR:tipo_cambio_pago
        ::oED_MonedaDR:Value:= ::oSQLDoctosDR:moneda_pago
        ::oNE_UUID_Pagos:Value:= ::oSQLDoctosDR:uuid
        ::oED_Parcialidad_Pagos:Value:= ::oSQLDoctosDR:num_parcialidad
        ::oED_SubTotalPago:Value:= ::oSQLDoctosDR:subtotal_pago
        ::oED_IvaPago:Value:= ::oSQLDoctosDR:iva_pago
        ::oED_ImportePagado:Value:= ::oSQLDoctosDR:importe_pago
        ::oED_SaldoAnt_Pagos:Value:= ::oSQLDoctosDR:saldo_anterior
        ::oED_SaldoIns_Pagos:Value:= ::oSQLDoctosDR:saldo_insoluto
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnGrabarPagosClick( oSender ) CLASS TFormComplementoPagos
  LOCAL nFolCompra,nSubTotal,nImpTotal,nImpAuxi,nDescto1,nDescto2
  LOCAL nDescuentos,nNumCuenta,cNumCompra,nCostoReal,oSQLDoctos,cValor
  LOCAL nFolioFactura,cSQLQuery,aItem,aClientes,nIVA,oEmpresa,nTotalPagos
  LOCAL aLastFolios,nFolio,nLen,aFolios,nLastFolio,nImporte,oSQLDoctosR

  IF ::oSQLDoctosDR:RecCount()=0
     AvisoGrande("Es necesario que capture los Documentos Relacionados al pago", "CFDI 4.0")
     RETURN .F.
  ENDIF

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+::oED_FormaDePagoPagos:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cValor==NIL
     AvisoGrande("No existe la forma de pago en el catalog del SAT" )
     ::oED_FormaDePagoPagos:SetFocus(.T.)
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
                 "precio FROM cat_clientes " + ;
                 "WHERE nif='" + ::oED_RfcPagos:Value + "' AND "   + ;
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
                 "precio FROM cat_clientes WHERE nif='" + ::oED_RfcPagos:Value + "'"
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
   oEmpresa:nCursorLocation:= adUseClient
   oEmpresa:nCursorType:= adOpenDynamic
   oEmpresa:nLockType:= adLockOptimistic
   oEmpresa:Open()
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

         IF !EMPTY(::oSQLEmpresas:serie_factura)
            IF ::oSQLEmpresas:serie_factura!=NIL
               IF ValType(nFolioFactura)=="N"
                  ::oSQLPagos:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                                  StrZero(nFolioFactura,8)
                  ::oNE_FolioFacturaPagos:Cargo:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                                  StrZero(nFolioFactura,8)
               ELSE
                  ::oSQLPagos:folio_factura:= nFolioFactura
                  ::oNE_FolioFacturaPagos:Cargo:= nFolioFactura
               ENDIF
            ENDIF
         ELSE
            ::oSQLPagos:folio_factura:= StrZero(nFolioFactura,8)
            ::oNE_FolioFacturaPagos:Cargo:= StrZero(nFolioFactura,8)
         ENDIF
         ::oSQLPagos:id_empresa:= AppData:cIDCompany
         ::oSQLPagos:folio_factura:= ::oNE_FolioFacturaPagos:Cargo
         ::oSQLPagos:fecha_factura:= ::oED_FechaCfdiPagos:Value
         ::oSQLPagos:fecha_pago:= ::oED_FechaCfdiPagos:Value
         ::oSQLPagos:hora_factura:= Time()
         ::oSQLPagos:id_cliente := ::oNE_ClaveClientePagos:Value
         ::oSQLPagos:rfc_cliente:= ::oED_RfcPagos:Value
         ::oSQLPagos:tipo_cfdi:= "Pagos"
         ::oSQLPagos:tipo_comprobante:= "P"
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
      IF ::lEditarPago
         cSQLQuery:= "DELETE FROM facturas_detalle WHERE "+;
                     "id_empresa='" + ::oSQLPagos:id_empresa + "' AND " + ;
                     "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                     "folio_factura='" + ::oSQLPagos:folio_factura + "'"
         AppData:oMySQLMain:Execute( cSQLQuery )
      ENDIF
      WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT * FROM facturas_detalle WHERE " + ;
                      "id_empresa='"  + ::oSQLPagos:id_empresa + "' AND " + ;
                      "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                      "folio_factura='" + ::oSQLPagos:folio_factura + "' ORDER BY folio_factura"
           IF :lOpen
              :Close()
           ENDIF
           :lOpen:= .T.
           IF !:lOpen
              Wait_Off()
              AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                       :cLastError, "Error de conexion.." )
              RETURN NIL
           ENDIF
      END WITH
   ELSE
      ::oSQLPagos:fecha_factura:= ::oED_FechaCfdiPagos:Value
      ::oSQLPagos:fecha_pago:= ::oED_FechaCfdiPagos:Value
      ::oSQLPagos:hora_factura:= Time()
      ::oSQLPagos:id_cliente := ::oNE_ClaveClientePagos:Value
      ::oSQLPagos:rfc_cliente:= ::oED_RfcPagos:Value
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
   ENDIF
   IF ::nCapturaItem == 0
      cSQLQuery:= "DELETE FROM facturas_detalle WHERE "+;
                  "id_empresa='" + ::oSQLPagos:id_empresa + "' AND " + ;
                  "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                  "folio_factura='" + ::oSQLPagos:folio_factura + "'"
      oSQLDoctosR:= AppData:oMySQLMain:Execute( cSQLQuery )
   ELSE
      IF ::lEditarPago
         cSQLQuery:= "DELETE FROM facturas_detalle WHERE "+;
                     "id_empresa='" + ::oSQLPagos:id_empresa + "' AND " + ;
                     "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                     "folio_factura='" + ::oSQLPagos:folio_factura + "'"
         oSQLDoctosR:= AppData:oMySQLMain:Execute( cSQLQuery )

         cSQLQuery:= "DELETE FROM det_complemento_pagos WHERE "+;
                     "id_empresa='" + ::oSQLPagos:id_empresa + "' AND " + ;
                     "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                     "folio_factura='" + ::oSQLPagos:folio_factura + "'"
         AppData:oMySQLMain:Execute( cSQLQuery )
      ENDIF
   ENDIF
   cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE '0'"
   oSQLDoctosR:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLDoctosR:nCursorLocation:= adUseClient
   oSQLDoctosR:nCursorType:= adOpenDynamic
   oSQLDoctosR:nLockType:= adLockOptimistic
   oSQLDoctosR:Open()

   nTotalPagos:= 0
   ::oSQLDoctosDR:GoTop()
   DO WHILE !::oSQLDoctosDR:Eof()
      oSQLDoctosR:AddNew()
      oSQLDoctosR:id_empresa   := AppData:cIDCompany
      oSQLDoctosR:folio_factura:= ::oNE_FolioFacturaPagos:Cargo
      oSQLDoctosR:fecha_factura:= ::oED_FechaCfdiPagos:Value

      oSQLDoctosR:fecha_pago:= ::oSQLDoctosDR:fecha_pago
      oSQLDoctosR:forma_pago:= ::oSQLDoctosDR:forma_pago
      oSQLDoctosR:metodo_pago:= ::oSQLDoctosDR:metodo_pago
      oSQLDoctosR:folio_interno:= ::oSQLDoctosDR:folio_interno
      oSQLDoctosR:uuid:= ::oSQLDoctosDR:uuid
      oSQLDoctosR:tipo_cambio_pago:= ::oSQLDoctosDR:tipo_cambio_pago
      oSQLDoctosR:num_parcialidad:= ::oSQLDoctosDR:num_parcialidad
      oSQLDoctosR:importe_pago:= ::oSQLDoctosDR:importe_pago
      oSQLDoctosR:saldo_anterior:= ::oSQLDoctosDR:saldo_anterior
      oSQLDoctosR:saldo_insoluto:= ::oSQLDoctosDR:saldo_insoluto
      oSQLDoctosR:subtotal_pago:= ::oSQLDoctosDR:subtotal_pago
      oSQLDoctosR:iva_pago:= ::oSQLDoctosDR:iva_pago
      oSQLDoctosR:Update()
      nTotalPagos:= nTotalPagos + ::oSQLDoctosDR:importe_pago

      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= AppData:cIDCompany
      ::oSQLDetalle:folio_factura:= ::oNE_FolioFacturaPagos:Cargo
      ::oSQLDetalle:fecha_factura:= ::oED_FechaCfdiPagos:value
      ::oSQLDetalle:id_item:= "ACT01"
      ::oSQLDetalle:nom_item:= "Pago - UUID: <"+;
         AllTrim(::oSQLDoctosDR:folio_interno)+ "  "+AllTrim(::oSQLDoctosDR:uuid)
      ::oSQLDetalle:unidad:= ""
      ::oSQLDetalle:tipo_iva:= "Sin IVA"
      ::oSQLDetalle:cantidad:= 1
      ::oSQLDetalle:precio:= ::oSQLDoctosDR:subtotal_pago
      ::oSQLDetalle:precio_iva:= ::oSQLDoctosDR:subtotal_pago
      ::oSQLDetalle:precio_descto:= 0
      ::oSQLDetalle:subtotal:= ::oSQLDoctosDR:subtotal_pago
      ::oSQLDetalle:total:= ::oSQLDoctosDR:importe_pago
      ::oSQLDetalle:unidad_sat:= "ACT"
      ::oSQLDetalle:clave_sat:= "84111506"
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal_descuentos:= 0
      ::oSQLDetalle:subtotal_coniva:= ::oSQLDoctosDR:subtotal_pago
      ::oSQLDetalle:iva_importe:= ::oSQLDoctosDR:iva_pago
      ::oSQLDetalle:Update()
      ::oSQLDoctosDR:Skip()
   ENDDO
   // ::oSQLPagos:Edit()
   // ::oSQLPagos:sumatoria:= nTotalPagos
   // ::oSQLPagos:total:= nTotalPagos
   // ::oSQLPagos:Update()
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
   IF !::lEditarPago
      ::oBtnEjecutar:Click()
      ::oTimerCount:Enable()
      ::oSQLHistorico:GoBottom()
   ENDIF
   ::lEditarPago:= .F.
   ::oDBBrowse2:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnCancelCapturaClick( oSender ) CLASS TFormComplementoPagos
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
  ::oED_FolioInternoPagos:lEnabled:= .F.
  ::oED_Parcialidad_Pagos:lEnabled:= .F.
  ::oED_ImportePagado:lEnabled:= .F.
  ::oED_SaldoAnt_Pagos:lEnabled:= .F.
  ::oED_SaldoIns_Pagos:lEnabled:= .F.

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
  ::oFolderPage3:lEnabled:= .F.
  ::oFolderPage4:lEnabled:= .F.
  ::oFolderPage8:lEnabled:= .T.
  ::oTabCtrl:nIndex:= 1
  ::oDBBrowse2:SetFocus(.T.)
  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------

METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormComplementoPagos

   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
      :lClienteSIA:= .F.
      :lVieneDeSIA:= .F.
      :oFolderPage1:lEnabled:= .T.
      :oFolderClientes:nIndex:= 1
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::oNE_IdCliente:Value:= :cID_Cliente
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_RfcPagosExit( oSender, oNextCtl ) CLASS TFormComplementoPagos
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  aClientes:= {}
  IF ( oNextCtl == ::oED_PorCienIvaPagos ) .OR. ;
     ( oNextCtl == ::oBtnAddDR )
     IF Empty(AllTrim( oSender:value ))
        oSender:SetFocus()
        RETURN .F.
     ENDIF
     nLenRFC:= Len( AllTrim(oSender:value) )
     cRFC   := AllTrim(oSender:value )
     DO CASE
       CASE nLenRFC == 13
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 5
                    IF !HB_IsChar( cChar )
                        AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        oSender:SetFocus()
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 7, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                AvisoGrande( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 7, 2 ) )
                oSender:SetFocus()
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 9, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 9, 2 ) )
                oSender:SetFocus()
                RETURN .F.
             ENDIF
       CASE nLenRFC == 12
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 4
                    IF !HB_IsChar( cChar )
                        AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        oSender:SetFocus()
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 6, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                AvisoGrande( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 6, 2 ) )
                oSender:SetFocus()
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 8, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 8, 2 ) )
                oSender:SetFocus()
                RETURN .F.
             ENDIF
       OTHER              // Betuel22082017
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RfcPagos:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RfcPagos:Value)
                ENDIF
               :lClienteSIA:= .F.
               :lVieneDeSIA:= .F.
               :oFolderPage1:lEnabled:= .T.
               :oFolderClientes:nIndex:= 1
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::oNE_IdCliente:Value:= :cID_Cliente
                ENDIF
           END WITH
           oSender:SetFocus()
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
             :lClienteSIA:= .F.
             :lVieneDeSIA:= .F.
             :oFolderPage1:lEnabled:= .T.
             :oFolderClientes:nIndex:= 1
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::oNE_IdCliente:Value := :cID_Cliente
                IF Empty(::oED_RegimenPagos:Value)
                   ::oED_RegimenPagos:Value:= :cID_Regimen
                ENDIF
                cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                            "nif='"  + oSender:value + "' AND "+;
                            "id_cliente='" + AllTrim(::oNE_IdCliente:Value:Value ) + "'"
                WITH OBJECT ::oSQLClientes
                   :oDataSource:= AppData:oMySQLMain
                   :cSelect:= cSQLQuery
                   :Close()
                   :lOpen := .T.
                END WITH
                oSender:lFocused:= .F.
                oSender:Refresh()
                IF ::oSQLClientes:RecCount()>0
                    ::oNE_IdCliente:Value:Value:= ::oSQLClientes:id_cliente
                    IF Empty(::oED_RegimenPagos:Value)
                       ::oED_RegimenPagos:Value:= :cID_Regimen
                    ENDIF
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
           oSender:lFocused:= .F.
           oSender:Refresh()
           ::oNE_IdCliente:Value:Value:= ::oSQLClientes:id_cliente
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
                :lClienteSIA:= .F.
                :lVieneDeSIA:= .F.
                :oFolderPage1:lEnabled:= .T.
                :oFolderClientes:nIndex:= 1
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::oNE_IdCliente:Value := :cID_Cliente
                   ::oNE_IdCliente:Refresh()
                   cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                               "nif='"  + oSender:value + "' AND "+;
                               "id_cliente='" + AllTrim(::oNE_IdCliente:Value ) + "'"
                   WITH OBJECT ::oSQLClientes
                      :oDataSource:= AppData:oMySQLMain
                      :cSelect:= cSQLQuery
                      :Close()
                      :lOpen := .T.
                   END WITH
                   oSender:lFocused:= .F.
                   oSender:Refresh()
                   IF ::oSQLClientes:RecCount()>0
                       ::oNE_IdCliente:Value:= ::oSQLClientes:id_cliente
                   ENDIF
                   RETURN .T.
                ENDIF
            END WITH
            RETURN .F.
        ENDIF //
        oSender:SetFocus()
        RETURN .F.
      ENDIF
  ENDIF
  // ::oNE_IdCliente:Value:Value:= ::oSQLClientes:id_cliente

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_FolioFacturaPagosExit( oSender, oNextCtl ) CLASS TFormComplementoPagos
   LOCAL cSQLQuery,oSQLPagos,nPorCiento,nSubTotal,nIVA

   ::oED_Parcialidad_Pagos:Value:= 1
   ::oED_SaldoAnt_Pagos:Value:= 0.00
   ::oED_SaldoIns_Pagos:Value:= 0.00
   ::oED_ImportePagado:Value:= 0.00
  IF ( oNextCtl == ::oNE_UUID_Pagos  ) .OR. ;
     ( oNextCtl == ::oBtnUndoPagos    ) .OR. ;
     ( oNextCtl == ::oED_FechaDePagoPagos ) .OR. ;
     ( oNextCtl == ::oED_FormaDePagoPagos ) .OR. ;
     ( oNextCtl == ::oED_FechaCfdiPagos ) .OR. ;
     ( oNextCtl == ::oED_MonedaDR ) .OR. ;
     ( oNextCtl == ::oED_TipoCambioPagos ) .OR. ;
     ( oNextCtl == ::oED_Parcialidad_Pagos ) .OR. ;
     ( oNextCtl == ::oCbxTipoIvaPagos ) .OR. ;
     ( oNextCtl == ::oED_SubTotalPago )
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
         AvisoGrande("NO EXISTE EL FOLIO, POR FAVOR VERIFIQUE"+CRLF+cSQLQuery, "CFDI 4.0")
         RETURN .F.
      ENDIF
      ::oNE_ClaveClientePagos:Value:= oSQLPagos:id_cliente
      ::oNE_UUID_Pagos:Value:= oSQLPagos:uuid
      ::oED_RfcPagos:Value:= oSQLPagos:rfc_cliente
      IF oSQLPagos:num_parcialidad!=NIL
         IF oSQLPagos:num_parcialidad>0
            ::oED_Parcialidad_Pagos:Value:= oSQLPagos:num_parcialidad
         ENDIF
      ENDIF
      ::oED_SaldoAnt_Pagos:Value:= oSQLPagos:total_saldos
      ::oED_SaldoIns_Pagos:Value:= 0.00
      ::oED_ImportePagado:Value:= oSQLPagos:total
      IF ::oED_PorCienIvaPagos:Value > 0
         nPorCiento:= 1 + ( ::oED_PorCienIvaPagos:Value / 100 )
         nSubTotal:= ::oED_ImportePagado:Value / nPorCiento
         nIVA:= ::oED_ImportePagado:Value - nSubTotal
         ::oED_SubTotalPago:Value:= nSubTotal
         ::oED_IvaPago:Value:= nIVA
      ENDIF
      oSQLPagos:End()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_FolioInternoPagosBtnClick( oSender, Value ) CLASS TFormComplementoPagos
  LOCAL cSQLQuery,aFacturas,nIndex

  cSQLQuery:= "SELECT folio_factura,fecha_factura,sumatoria,iva,total,uuid FROM facturas_historico WHERE "+;
              "rfc_cliente='"+::oED_RfcPagos:Value+"' AND "+;
              "estatus='P' AND "+ ;
              "(metodo_pago='PIP' OR metodo_pago='PPD') ORDER BY fecha_factura,folio_factura"
  aFacturas:= AppData:oMySQLMain:QueryArray( cSQLQuery)
  IF Len( aFacturas ) > 0
     WITH OBJECT TFormFacturasPagos():New(Self)
          :oBrwFacturasParaPagos:aArrayData:= aFacturas
          :oLB_Cliente:cText:= "<" + ::oED_RFC:Value + "> " + ::oNoEdit9:Value
          IF :nModalResult == mrOK
             nIndex:= :oBrwFacturasParaPagos:nArrayAt
             ::oED_FolioInternoPagos:Value:= :oBrwFacturasParaPagos:aArrayData[nIndex,1]
          ENDIF
     END WITH
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_FormaDePagoPagosBtnClick( oSender, Value ) CLASS TFormComplementoPagos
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
     ::oED_FormaDePagoPagos:Value:= oCata:cID_Codigo
     ::oNE_FormaDePagoPagos:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_FormaDePagoPagosExit( oSender, oNextCtl ) CLASS TFormComplementoPagos
  LOCAL cSQLQuery,cValor

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+oSender:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cValor==NIL
     cValor:= ""
  ENDIF
  ::oNE_FormaDePagoPagos:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------

METHOD CbxTipoIvaPagosExit( oSender, oNextCtl ) CLASS TFormComplementoPagos
   LOCAL nIva,nPorCiento,nSubTotal

   IF oSender:nIndex==1
      nPorCiento:= 1 + ( ::oED_PorCienIvaPagos:Value / 100 )
      nSubTotal:= ::oED_ImportePagado:Value / nPorCiento
      nIva:= ::oED_ImportePagado:Value - nSubTotal
      ::oED_SubTotalPago:Value:= nSubTotal
      ::oED_IvaPago:Value:= nIva
   ELSE
      ::oED_SubTotalPago:Value:= ::oED_ImportePagado:Value
      ::oED_IvaPago:Value:= 0
   ENDIF

RETURN Nil


//------------------------------------------------------------------------------

METHOD ED_ImportePagadoExit( oSender, oNextCtl ) CLASS TFormComplementoPagos
   LOCAL nIva,nPorCiento,nSubTotal

   IF ::oCbxTipoIvaPagos:nIndex==1
      nPorCiento:= 1 + ( ::oED_PorCienIvaPagos:Value / 100 )
      nSubTotal:= ::oED_ImportePagado:Value / nPorCiento
      nIva:= ::oED_ImportePagado:Value - nSubTotal
      ::oED_SubTotalPago:Value:= nSubTotal
      ::oED_IvaPago:Value:= nIva
   ELSE
      ::oED_SubTotalPago:Value:= ::oED_ImportePagado:Value
      ::oED_IvaPago:Value:= 0
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_SaldoIns_PagosExit( oSender, oNextCtl ) CLASS TFormComplementoPagos
  ::oBtnOkDR:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUndoDRClick( oSender ) CLASS TFormComplementoPagos

   ::oED_FolioInternoPagos:lEnabled:= .F.
   ::oED_Parcialidad_Pagos:lEnabled:= .F.
   ::oED_ImportePagado:lEnabled:= .F.
   ::oED_SaldoAnt_Pagos:lEnabled:= .F.
   ::oED_SaldoIns_Pagos:lEnabled:= .F.

   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnOkDRClick( oSender ) CLASS TFormComplementoPagos
  LOCAL cSQLQuery,cValor

   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+::oED_FormaDePagoPagos:value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF cValor==NIL
     AvisoGrande("No existe la forma de pago en el catalog del SAT" )
     ::oED_FormaDePagoPagos:SetFocus(.T.)
     RETURN .F.
   ENDIF
   IF Empty( ::oED_FechaDePagoPagos:Value )
      AvisoGrande("No puede dejar vacío la fecha del pago" )
      ::oED_FechaDePagoPagos:SetFocus(.T.)
      RETURN .F.
   ENDIF
   IF ::oSQLDoctosDR:lOnAppend()
      ::oSQLDoctosDR:id_empresa:= AppData:cIDCompany
      ::oSQLDoctosDR:folio_factura:= ::oNE_FolioFacturaPagos:Value
      ::oSQLDoctosDR:folio_interno:= ::oED_FolioInternoPagos:Value
      ::oSQLDoctosDR:fecha_factura:= ::oED_FechaCfdiPagos:Value
      ::oSQLDoctosDR:fecha_pago:= ::oED_FechaDePagoPagos:Value
      ::oSQLDoctosDR:forma_pago:= ::oED_FormaDePagoPagos:Value
      ::oSQLDoctosDR:uuid:= ::oNE_UUID_Pagos:Value
      ::oSQLDoctosDR:moneda_pago:= ::oED_MonedaDR:Value
      ::oSQLDoctosDR:tipo_cambio_pago:= 1.00
      ::oSQLDoctosDR:num_parcialidad:= 1
      ::oSQLDoctosDR:importe_pago:= ::oED_ImportePagado:Value
      ::oSQLDoctosDR:saldo_anterior:= ::oED_SaldoAnt_Pagos:Value
      ::oSQLDoctosDR:saldo_insoluto:= ::oED_SaldoIns_Pagos:Value
      ::oSQLDoctosDR:subtotal_pago:= ::oED_SubTotalPago:Value
      ::oSQLDoctosDR:iva_pago:= ::oED_IvaPago:Value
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

   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormComplementoPagos
   ::oBtnUndoDR:lEnabled:= .F.
   ::oBtnOkDR:lEnabled:= .F.
   ::oBevel163:lEnabled:= .F.
   ::oGB_CamposOpcionales:lEnabled:= .F.
   ::oTF_Pagos:nIndex:= 1
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_PorCienIvaPagosCreate( oSender ) CLASS TFormComplementoPagos
   oSender:oDataSet:= ::oParent:oParent:oSQLHistorico
RETURN Nil

//------------------------------------------------------------------------------
