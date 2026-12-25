/*
 * Proyecto: CFDI_OREGANO
 * Fichero: BrwDetallePagos.prg
 * Descripción:
 * Autor:
 * Fecha: 14/08/2017
 */

#include "Xailer.ch"

STATIC nSubTotal,nTotal,nTotalSinIVA,nTotalConISR,nTotalISR,nTotalIVA

CLASS TFormDetallePagos FROM TDarkForm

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

   COMPONENT oBV_DatosGets
   COMPONENT oED_UUID
   COMPONENT oBevel4
   COMPONENT oLabel20
   COMPONENT oLabel26
   COMPONENT oLabel154
   COMPONENT oLabel321
   COMPONENT oBevel5
   COMPONENT oED_FolioFactura
   COMPONENT oLabel322
   COMPONENT oBevel8
   COMPONENT oED_IvaPago
   COMPONENT oLabel320
   COMPONENT oED_Parcialidad
   COMPONENT oBevel12
   COMPONENT oBevel14
   COMPONENT oBevel16
   COMPONENT oBevel15
   COMPONENT oLabel76
   COMPONENT oNE_Sumatoria
   COMPONENT oDbfFacturaD
   COMPONENT oDbfRemisionM
   COMPONENT oDbfRemisionD
   COMPONENT oDbfDSCajas
   COMPONENT oDbfDSItems
   COMPONENT oBV_Menu
   COMPONENT oBtnAddPago
   COMPONENT oBtnDelPago
   COMPONENT oBtnSalir
   COMPONENT oLabel325
   COMPONENT oBevel22
   COMPONENT oED_ImporteDocto
   COMPONENT oBevel24
   COMPONENT oED_ISRPago
   COMPONENT oBevel25
   COMPONENT oED_Moneda
   COMPONENT oLabel328
   COMPONENT oME_TipoCambio
   COMPONENT oLabel329
   COMPONENT oBevel26
   COMPONENT oDE_FechaPago
   COMPONENT oBevel27
   COMPONENT oLabel330
   COMPONENT oED_FormaPago
   COMPONENT oNE_FormaPago
   COMPONENT oED_TotalIVA
   COMPONENT oTF_Pagos
   COMPONENT oTFP_Principal
   COMPONENT oTFP_Opcional
   COMPONENT oBevel28
   COMPONENT oLabel332
   COMPONENT oLabel333
   COMPONENT oME_SaldoInsoluto
   COMPONENT oBrwUUID
   COMPONENT oBrwUUIDColumn1
   COMPONENT oBrwUUIDColumn2
   COMPONENT oBrwUUIDColumn3
   COMPONENT oBrwUUIDColumn4
   COMPONENT oBevel29
   COMPONENT oBevel30
   COMPONENT oLabel334
   COMPONENT oLabel335
   COMPONENT oBevel31
   COMPONENT oNE_RFC
   COMPONENT oNE_NombreCliente
   COMPONENT oBtnOkDR
   COMPONENT oBtnUndoDR
   COMPONENT oME_SaldoAnterior
   COMPONENT oED_PagoSinIVA
   COMPONENT oME_TotalConImpuestos
   COMPONENT oSQLPagos
   COMPONENT oLabel336
   COMPONENT oBevel32
   COMPONENT oED_IvaDelISR
   COMPONENT oED_SubTotalISR
   COMPONENT oLabel337
   COMPONENT oME_SubTotalISR
   COMPONENT oME_ImporteISR
   COMPONENT oLabel338

   DATA aCajas INIT {}
   DATA nCapturaItem,xFolioActual INIT 0
   DATA lCapturaSIA,cFolioInterno,cFolioFacturaPadre,cTipoFactura

   METHOD CreateForm()
   METHOD CalculaTotal()
   METHOD BtnSalirClick( oSender )
   METHOD FormShow( oSender )
   METHOD ED_FormaDePagoPagosBtnClick( oSender, Value )
   METHOD ED_FormaDePagoPagosExit( oSender, oNextCtl )
   METHOD ED_FolioFacturaExit( oSender, oNextCtl )
   METHOD BrwUUIDChange( oSender, lBookMarkChanged )
   METHOD BtnOkDRClick( oSender )
   METHOD BtnUndoDRClick( oSender )
   METHOD BtnAddPagoClick( oSender )
   METHOD BtnDelPagoClick( oSender )
   METHOD ED_IvaPagoExit( oSender, oNextCtl )
   METHOD ED_FolioFacturaBtnClick( oSender, Value )
   METHOD ED_ISRPagoExit( oSender, oNextCtl )
   METHOD ED_ImporteDoctoExit( oSender, oNextCtl )
   METHOD ED_ParcialidadExit( oSender, oNextCtl )
   METHOD FormInitialize( oSender )

ENDCLASS

#include "BrwDetallePagos.xfm"

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormDetallePagos

  ::oED_Moneda:Value:= "MXN"
  ::oME_TipoCambio:Value:= 1
  ::oDE_FechaPago:Value:= Date()
  IF !Empty(::cFolioInterno)
     ::oED_FolioFactura:Value:= ::cFolioInterno
  ENDIF
  IF ::nCapturaItem==0
     WITH OBJECT ::oParent:oParent:oSQLDetalleMain
          :oDataSource:= AppData:oMySQLMain
          IF ::cTipoFactura=="BUDGET"
             :cSelect:= "SELECT *FROM facturas_detalle_budget AS detalle WHERE '0'"
          ELSE
             :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                        "FROM facturas_detalle AS detalle " + ;
                        "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                        "WHERE '0'"
          ENDIF
          :Close()
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                      :cLastError, "Error de conexion.." )
             RETURN NIL
          ENDIF
     END WITH
  ELSE
     WITH OBJECT ::oParent:oParent:oSQLDetalleMain
          :oDataSource:= AppData:oMySQLMain
          IF ::cTipoFactura=="BUDGET"
             :cSelect:= "SELECT * FROM facturas_detalle_budget WHERE "+;
                        "id_empresa='"    + ::oParent:oParent:oSQLHistorico:id_empresa + "' AND " + ;
                        "folio_factura='" + ::oParent:oParent:oSQLHistorico:folio_factura + "'"
          ELSE
             :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                        "FROM facturas_detalle AS detalle " + ;
                        "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                        "WHERE detalle.id_empresa='"  + ::oParent:oParent:oSQLHistorico:id_empresa + "' AND " + ;
                        "detalle.folio_factura='" + ::oParent:oParent:oSQLHistorico:folio_factura + "'"
          ENDIF
          :Close()
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                      :cLastError, "Error de conexion.." )
             RETURN NIL
          ENDIF
     END WITH

     WITH OBJECT ::oSQLPagos
           :Close()
           :oDataSource:= AppData:oMySQLMain
            IF ::cTipoFactura=="BUDGET"
              :cSelect:= "SELECT * FROM facturas_budget " + ;
                         "WHERE id_empresa='"  + ::oParent:oParent:oSQLFacturas:id_empresa + "' AND " + ;
                         "folio_factura='" + ::oParent:oParent:oSQLFacturas:folio_factura  + "' AND " + ;
                         "fecha_factura='" + DToS(::oParent:oParent:oSQLFacturas:fecha_factura) + "'"
            ELSE
              :cSelect:= "SELECT * FROM facturas_historico " + ;
                         "WHERE id_empresa='"  + ::oParent:oParent:oSQLHistorico:id_empresa + "' AND " + ;
                         "folio_factura='" + ::oParent:oParent:oSQLHistorico:folio_factura  + "' AND " + ;
                         "fecha_factura='" + DToS(::oParent:oParent:oSQLHistorico:fecha_factura) + "'"
            ENDIF
           :lOpen := .T.
           IF !:lOpen
              Wait_Off()
              RETURN NIL
           ENDIF
     END WITH
  ENDIF
  Wait_Off()

  nSubTotal:= 0
  nTotal:= 0
  nTotalSinIVA:= 0
  nTotalIVA:= 0
  nTotalConISR:= 0
  nTotalISR:= 0

  ::oNE_Sumatoria:Value:= 0
  ::oBrwUUID:oDataSet:= ::oParent:oParent:oSQLDoctosDR
  ::oED_FolioFactura:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormDetallePagos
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
         rfc_cliente=?,nom_cliente=?, id_cliente=?, sumatoria=?, iva=?,
         total=?,descuentos=?,isr_retenido=? WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
      ENDTEXT
      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                              ::oParent:oParent:oED_RFC:Value, ;
                              ::oParent:oParent:oNE_NombreCliente:Value, ;
                              ::oParent:oParent:oNE_ClaveCliente:Value, ;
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
METHOD BtnSalirClick( oSender ) CLASS TFormDetallePagos
   LOCAL cSQLQuery

   IF ::oParent:oParent:oSQLDoctosDR:RecCount() == 0
      ::Close()
      ::End()
      RETURN NIL
   ENDIF

   IF !::oSQLPagos:FieldExist("FOLIO_FACTURA")
      ::Close()
      ::End()
      RETURN NIL
   ENDIF

   IF ::oParent:oParent:oSQLDetalleMain:RecCount() > 0
      IF ::cTipoFactura=="BUDGET"
         cSQLQuery:= "DELETE FROM facturas_detalle_budget WHERE "+;
                     "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                     "folio_factura='" + ::oSQLPagos:folio_factura + "'"
      ELSE
         cSQLQuery:= "DELETE FROM facturas_detalle WHERE "+;
                     "fecha_factura='" + DToS(::oSQLPagos:fecha_factura) + "' AND "+;
                     "folio_factura='" + ::oSQLPagos:folio_factura + "'"
      ENDIF
      AppData:oMySQLMain:Execute( cSQLQuery )
   ENDIF

   WITH OBJECT ::oParent:oParent:oSQLDetalleMain
        :oDataSource:= AppData:oMySQLMain
        IF ::cTipoFactura=="BUDGET"
           :cSelect:= "SELECT * FROM facturas_detalle_budget WHERE " + ;
                      "id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                      "folio_factura='" + ::oSQLPagos:folio_factura + "' ORDER BY folio_factura"
        ELSE
           :cSelect:= "SELECT * FROM facturas_detalle WHERE " + ;
                      "id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                      "folio_factura='" + ::oSQLPagos:folio_factura + "' ORDER BY folio_factura"
        ENDIF
        IF :lOpen
           :Close()
        ENDIF
        :lOpen:= .T.
   END WITH
   IF ::oParent:oParent:oSQLDetalleMain:lOnEdit() .OR. ;
      ::oParent:oParent:oSQLDetalleMain:lOnAppend()
      ::oParent:oParent:oSQLDetalleMain:Cancel()
   ENDIF

   ::oParent:oParent:oSQLDetalleMain:AddNew()

   ::oParent:oParent:oSQLDetalleMain:id_empresa:= AppData:cIDCompany
   ::oParent:oParent:oSQLDetalleMain:folio_factura:= ::cFolioFacturaPadre
   ::oParent:oParent:oSQLDetalleMain:fecha_factura:= ::oParent:oParent:oED_FechaCfdiPagos:Value

   ::oParent:oParent:oSQLDetalleMain:id_item:= "ACT01"
   ::oParent:oParent:oSQLDetalleMain:nom_item:= "Pago"
   ::oParent:oParent:oSQLDetalleMain:unidad:= "act"
   ::oParent:oParent:oSQLDetalleMain:tipo_iva:= "IVA incluido"
   ::oParent:oParent:oSQLDetalleMain:cantidad:= 1
   ::oParent:oParent:oSQLDetalleMain:unidad_sat:= "ACT"
   ::oParent:oParent:oSQLDetalleMain:clave_sat:= "84111506"

   ::oParent:oParent:oSQLDetalleMain:precio:= nTotal
   ::oParent:oParent:oSQLDetalleMain:precio_iva:= nTotalSinIVA
   ::oParent:oParent:oSQLDetalleMain:precio_descto:= 0
   ::oParent:oParent:oSQLDetalleMain:descto1:= 0
   ::oParent:oParent:oSQLDetalleMain:descuento:= 0
   ::oParent:oParent:oSQLDetalleMain:subtotal_descuentos:= 0
   ::oParent:oParent:oSQLDetalleMain:subtotal:= nTotal
   ::oParent:oParent:oSQLDetalleMain:subtotal_coniva:= nTotalSinIVA
   ::oParent:oParent:oSQLDetalleMain:iva_porciento:= ::oED_IvaPago:Value
   ::oParent:oParent:oSQLDetalleMain:iva_importe:= nTotalIVA
   ::oParent:oParent:oSQLDetalleMain:iva_retenido:= nTotalIVA
   ::oParent:oParent:oSQLDetalleMain:isr_retenido:= nTotalISR
   ::oParent:oParent:oSQLDetalleMain:total:= nTotal

   IF ::oED_ISRPago:Value>0
      ::oParent:oParent:oSQLDetalleMain:retener_isr:= ::oED_ISRPago:Value
      ::oParent:oParent:oSQLDetalleMain:isr_retenido:= nTotalISR
   ELSE
      ::oParent:oParent:oSQLDetalleMain:retener_isr:= 0
      ::oParent:oParent:oSQLDetalleMain:isr_retenido:= 0
   ENDIF

   ::oParent:oParent:oSQLDetalleMain:Update()

   ::Close()
   ::End()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoPagosBtnClick( oSender, Value ) CLASS TFormDetallePagos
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
     ::oED_FormaPago:Value:= oCata:cID_Codigo
     ::oNE_FormaPago:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoPagosExit( oSender, oNextCtl ) CLASS TFormDetallePagos
  LOCAL cSQLQuery,cValor

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+oSender:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cValor==NIL
     cValor:= ""
  ENDIF
  ::oNE_FormaPago:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FolioFacturaExit( oSender, oNextCtl ) CLASS TFormDetallePagos
   LOCAL cSQLQuery,oSQLPagos,nPorCiento,nSubTotal,nIVA,oSQLEmpresa,nLen,lHayNumero,nChar

   IF oNextCtl == ::oBtnSalir
      RETURN .T.
   ENDIF
   IF ( oNextCtl == ::oED_UUID  ) .OR. ;
      ( oNextCtl == ::oDE_FechaPago ) .OR. ;
      ( oNextCtl == ::oED_FormaPago ) .OR. ;
      ( oNextCtl == ::oED_Moneda ) .OR. ;
      ( oNextCtl == ::oED_Parcialidad ) .OR. ;
      ( oNextCtl == ::oME_SaldoInsoluto ) .OR. ;
      ( oNextCtl == ::oME_SaldoAnterior )
      IF ::cTipoFactura=="BUDGET"
         cSQLQuery:= "SELECT folio_factura,uuid,total,total_cargos,total_abonos,"+;
                     "total_saldos,rfc_cliente,num_parcialidad,id_cliente,"+;
                     "metodo_pago FROM facturas_budget WHERE "+;
                     "folio_factura='"+AllTrim(oSender:value)+"'"
      ELSE
         cSQLQuery:= "SELECT folio_factura,uuid,total,total_cargos,total_abonos,"+;
                     "total_saldos,rfc_cliente,num_parcialidad,id_cliente,"+;
                     "metodo_pago FROM facturas_historico WHERE "+;
                     "folio_factura='"+AllTrim(oSender:value)+"'"
      ENDIF
      oSQLPagos:= AppData:oMySQLMain:Query(cSQLQuery)
      oSQLPagos:nCursorLocation:= adUseClient
      oSQLPagos:nCursorType:= adOpenDynamic
      oSQLPagos:nLockType:= adLockOptimistic
      oSQLPagos:Open()

      IF oSQLPagos:RecCount()==0
         IF PreguntaGrande( "NO EXISTE EL FOLIO DE LA FACTURA, DESEA CONTINUAR?"+CRLF+cSQLQuery, "CANCELACION" )
         ELSE
            RETURN .F.
         ENDIF
      ENDIF

      IF oSQLPagos:RecCount() > 0
         ::oED_ImporteDocto:Value:= oSQLPagos:total
         ::oED_UUID:Value:= oSQLPagos:uuid
         IF oSQLPagos:num_parcialidad!=NIL
            IF oSQLPagos:num_parcialidad>0
               ::oED_Parcialidad:Value:= oSQLPagos:num_parcialidad
            ENDIF
         ENDIF
      ELSE
         IF ::oParent:oParent:oSQLDoctosDR:lOnAppend() .OR. ;
            ::oParent:oParent:oSQLDoctosDR:lOnEdit()
            ::oParent:oParent:oSQLDoctosDR:Cancel()
         ENDIF
         ::oParent:oParent:oSQLDoctosDR:AddNew()
         ::oED_UUID:Value:= ""
         ::oED_ImporteDocto:Value:= 0.00
         ::oED_Parcialidad:Value:= 1
      ENDIF
      oSQLPagos:End()
   ENDIF
   ::oBtnOkDR:lEnabled:= .T.
   ::oBtnUndoDR:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwUUIDChange( oSender, lBookMarkChanged ) CLASS TFormDetallePagos

  IF lBookMarkChanged .OR. ::oBrwUUID:nLen==1
     IF ::oBrwUUID:nLen > 0
        ::oED_FolioFactura:Value:= ::oParent:oParent:oSQLDoctosDR:folio_interno
        ::oED_Moneda:Value      := ::oParent:oParent:oSQLDoctosDR:moneda_pago
        ::oME_TipoCambio:Value  := ::oParent:oParent:oSQLDoctosDR:tipo_cambio_pago
        ::oED_UUID:Value        := ::oParent:oParent:oSQLDoctosDR:uuid
        ::oDE_FechaPago:Value   := ::oParent:oParent:oSQLDoctosDR:fecha_pago
        ::oED_Parcialidad:Value := ::oParent:oParent:oSQLDoctosDR:num_parcialidad
        ::oME_SaldoAnterior:Value:= ::oParent:oParent:oSQLDoctosDR:saldo_anterior
        ::oME_SaldoInsoluto:Value:= ::oParent:oParent:oSQLDoctosDR:saldo_insoluto
        ::oED_IvaPago:Value      := ::oParent:oParent:oSQLDoctosDR:iva_porciento
        ::oED_ISRPago:Value      := ::oParent:oParent:oSQLDoctosDR:isr_porciento
        // ::oED_TotalIVA:Value     := ::oParent:oParent:oSQLDoctosDR:iva_retenido
        // ::oED_ISRporRetener:Value:= ::oParent:oParent:oSQLDoctosDR:iva_retenido
        // ::oED_ImporteSinIVA:Value:= ::oParent:oParent:oSQLDoctosDR:subtotal_iva
        // ::oED_SubTotalISR:Value  := ::oParent:oParent:oSQLDoctosDR:subtotal_isr
        // ::oME_TotalSinRetencion:Value:= ::oParent:oParent:oSQLDoctosDR:subtotal_pago
        // ::oED_TotalIVA:Value:= ::oParent:oParent:oSQLDoctosDR:iva_pago
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkDRClick( oSender ) CLASS TFormDetallePagos
   LOCAL cSQLQuery,cValor,nFolioFactura,nLastFolio,aLastFolios,nLen,aFolios

   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+::oED_FormaPago:value+"'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)

   IF cValor==NIL
     AvisoGrande("No existe la forma de pago en el catalog del SAT" )
     ::oED_FormaPago:SetFocus(.T.)
     RETURN .F.
   ENDIF

   IF Empty( ::oDE_FechaPago:Value )
      AvisoGrande("No puede dejar vacío la fecha del pago" )
      ::oDE_FechaPago:SetFocus(.T.)
      RETURN .F.
   ENDIF

   IF ::oED_ImporteDocto:Value==0
      AvisoGrande("No puede dejar en CEROS el total o importe del pago" )
      ::oED_ImporteDocto:SetFocus(.T.)
      RETURN .F.
   ENDIF

   IF ::oParent:oParent:oSQLDoctosDR:lOnAppend() .OR. ::oParent:oParent:oSQLDoctosDR:lOnEdit()
      ::oParent:oParent:oSQLDoctosDR:Cancel()
   ENDIF

   IF ::oED_ISRPago:Value>0
      nTotal       += ::oED_ImporteDocto:Value
      nTotalSinIVA += ::oED_SubTotalISR:Value
      nTotalIVA    += ::oED_IvaDelISR:Value
      nTotalConISR += 0
      nTotalISR    += ::oME_ImporteISR:Value
   ELSE
      nTotal       += ::oED_ImporteDocto:Value
      nTotalSinIVA += ::oED_PagoSinIVA:Value
      nTotalIVA    += ::oED_TotalIVA:Value
      nTotalConISR += 0
      nTotalISR    += 0
   ENDIF

   IF ::nCapturaItem == 0
      ::oParent:oParent:oSQLEmpresas:refresh()
      IF ::oParent:oParent:oNE_FolioFacturaPagos:Cargo != "EditRecord"
         IF ::oSQLPagos:lOnAppend()
            nFolioFactura:= ::oParent:oParent:oSQLEmpresas:FOL_FACTURAS + 1
            nLastFolio:= 0
            IF ::cTipoFactura=="BUDGET"
               cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_budget "+;
                           "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                           "ORDER BY folio_factura"
            ELSE
               cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_historico "+;
                           "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                           "ORDER BY folio_factura"
            ENDIF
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
            ::oParent:oParent:oSQLEmpresas:Edit()
            IF ::cTipoFactura=="BUDGET"
               ::oParent:oParent:oSQLEmpresas:FOL_RENTA:= nFolioFactura
            ELSE
               ::oParent:oParent:oSQLEmpresas:FOL_FACTURAS:= nFolioFactura
            ENDIF
            ::oParent:oParent:oSQLEmpresas:Update()
            IF !EMPTY(::oParent:oParent:oSQLEmpresas:serie_factura)
               IF ::oParent:oParent:oSQLEmpresas:serie_factura!=NIL
                    IF ValType(nFolioFactura)=="N"
                       IF ::oParent:oParent:oSQLEmpresas:tipo_factura=="FYV" .OR. ::oParent:oParent:oSQLEmpresas:tipo_factura=="BUDGET"
                          ::oSQLPagos:folio_factura:= AllTrim(::oParent:oParent:oSQLEmpresas:serie_factura)+;
                                                      StrZero(nFolioFactura,6)
                          ::oParent:oParent:oNE_FolioFacturaPagos:Cargo:= AllTrim(::oParent:oParent:oSQLEmpresas:serie_factura)+;
                                                     StrZero(nFolioFactura,6)
                          ::cFolioFacturaPadre:= AllTrim(::oParent:oParent:oSQLEmpresas:serie_factura)+;
                                                 StrZero(nFolioFactura,6)
                       ELSE
                          ::oSQLPagos:folio_factura:= AllTrim(::oParent:oParent:oSQLEmpresas:serie_factura)+;
                                                      StrZero(nFolioFactura,8)
                          ::oParent:oParent:oNE_FolioFacturaPagos:Cargo:= AllTrim(::oParent:oParent:oSQLEmpresas:serie_factura)+;
                                                     StrZero(nFolioFactura,8)
                          ::cFolioFacturaPadre:= AllTrim(::oParent:oParent:oSQLEmpresas:serie_factura)+;
                                                      StrZero(nFolioFactura,8)
                       ENDIF
                    ELSE
                        ::oSQLPagos:folio_factura:= nFolioFactura
                        ::oParent:oParent:oNE_FolioFacturaPagos:Cargo:= nFolioFactura
                    ENDIF
               ENDIF
            ELSE
               IF ::oParent:oParent:oSQLEmpresas:tipo_factura=="FYV" .OR. ::oParent:oParent:oSQLEmpresas:tipo_factura=="BUDGET"
                  ::oSQLPagos:folio_factura:= StrZero(nFolioFactura,6)
                  ::oParent:oParent:oNE_FolioFacturaPagos:Cargo:= StrZero(nFolioFactura,6)
                  ::cFolioFacturaPadre:= StrZero(nFolioFactura,6)
               ELSE
                  ::cFolioFacturaPadre     := StrZero(nFolioFactura,8)
                  ::oSQLPagos:folio_factura:= StrZero(nFolioFactura,8)
                  ::oParent:oParent:oNE_FolioFacturaPagos:Cargo:= StrZero(nFolioFactura,8)
               ENDIF
            ENDIF

            ::oSQLPagos:id_empresa:= AppData:cIDCompany
            ::oSQLPagos:fecha_factura:=  ::oParent:oParent:oED_FechaCfdiPagos:Value
            ::oSQLPagos:fecha_pago:= ::oDE_FechaPago:Value
            ::oSQLPagos:hora_factura:= Time()
            ::oSQLPagos:id_cliente:=  ::oParent:oParent:oNE_ClaveClientePagos:Value
            ::oSQLPagos:rfc_cliente:= ::oParent:oParent:oED_RfcPagos:Value
            ::oSQLPagos:tipo_cfdi:= "Pagos"
            ::oSQLPagos:tipo_comprobante:= "P"
            ::oSQLPagos:estatus:= "P"
            ::oSQLPagos:send_email:= "N"
            ::oSQLPagos:vigente:= "S"
            ::oSQLPagos:iva_porciento:= 0
            ::oSQLPagos:iva:= 0
            ::oSQLPagos:regimen_receptor:= ::oParent:oParent:oED_RegimenPagos:value
            ::oSQLPagos:uso_cfdi:= "CP01"

            IF ::oSQLPagos:FieldExist("tipo_adenda")
               ::oSQLPagos:tipo_adenda:= "Ninguna"
            ENDIF

            IF ::oParent:oParent:oSQLClientes:RecCount()>0
               ::oSQLPagos:nom_cliente:= ::oParent:oParent:oSQLClientes:nombre_cliente
               ::oSQLPagos:dom_cliente:= ::oParent:oParent:oSQLClientes:domicilio
               ::oSQLPagos:num_int_cliente:= ""
               ::oSQLPagos:num_ext_cliente:= ""
               ::oSQLPagos:col_cliente:= ::oParent:oParent:oSQLClientes:colonia
               ::oSQLPagos:codpos_cliente:= ::oParent:oParent:oSQLClientes:cod_postal
               ::oSQLPagos:loc_cliente:= ::oParent:oParent:oSQLClientes:localidad
               ::oSQLPagos:mun_cliente:= ::oParent:oParent:oSQLClientes:municipio
               ::oSQLPagos:edo_cliente:= ::oParent:oParent:oSQLClientes:estado
            ENDIF
            ::oSQLPagos:Update()
         ENDIF
      ENDIF
   ELSE
      IF ::oSQLPagos:lOnEdit()
         ::oSQLPagos:regimen_receptor:= ::oParent:oParent:oED_RegimenPagos:value
         ::oSQLPagos:uso_cfdi:= "CP01"
         ::oSQLPagos:UpDate()
      ENDIF
   ENDIF

   Wait_Off()
   IF ::oParent:oParent:oSQLDoctosDR:lOnEdit() .OR. ::oParent:oParent:oSQLDoctosDR:lOnAppend()
      ::oParent:oParent:oSQLDoctosDR:Cancel()
   ENDIF

   IF ::oParent:oParent:oSQLDoctosDR:AddNew()
      ::oParent:oParent:oSQLDoctosDR:id_empresa:= AppData:cIDCompany

      IF ::oParent:oParent:oNE_FolioFacturaPagos:Cargo != "EditRecord"
         ::oParent:oParent:oSQLDoctosDR:folio_factura:= ::oSQLPagos:folio_factura
         ::oParent:oParent:oSQLDoctosDR:fecha_factura:= ::oSQLPagos:fecha_factura
      ELSE
         ::oParent:oParent:oSQLDoctosDR:folio_factura:= ::oParent:oParent:oNE_FolioFacturaPagos:value
         ::oParent:oParent:oSQLDoctosDR:fecha_factura:= ::oParent:oParent:oED_FechaCfdiPagos:Value
      ENDIF

      ::oParent:oParent:oSQLDoctosDR:folio_interno:= ::oED_FolioFactura:Value
      ::oParent:oParent:oSQLDoctosDR:fecha_pago:= ::oDE_FechaPago:Value
      ::oParent:oParent:oSQLDoctosDR:forma_pago:= ::oED_FormaPago:Value
      ::oParent:oParent:oSQLDoctosDR:uuid:= ::oED_UUID:Value
      ::oParent:oParent:oSQLDoctosDR:moneda_pago:= ::oED_Moneda:Value
      ::oParent:oParent:oSQLDoctosDR:tipo_cambio_pago:= ::oME_TipoCambio:Value
      ::oParent:oParent:oSQLDoctosDR:num_parcialidad:= ::oED_Parcialidad:Value
      ::oParent:oParent:oSQLDoctosDR:importe_pago:= ::oED_ImporteDocto:Value
      ::oParent:oParent:oSQLDoctosDR:saldo_anterior:= ::oME_SaldoAnterior:Value
      ::oParent:oParent:oSQLDoctosDR:saldo_insoluto:= ::oME_SaldoInsoluto:Value

      IF ::oED_ISRPago:Value > 0
         ::oParent:oParent:oSQLDoctosDR:iva_pago:= ::oED_TotalIVA:Value
         ::oParent:oParent:oSQLDoctosDR:iva_porciento:= ::oED_IvaPago:Value
         ::oParent:oParent:oSQLDoctosDR:iva_retenido:= ::oED_IvaDelISR:Value
         ::oParent:oParent:oSQLDoctosDR:isr_porciento:= ::oED_ISRPago:Value
         ::oParent:oParent:oSQLDoctosDR:isr_retenido:= ::oME_ImporteISR:Value
         ::oParent:oParent:oSQLDoctosDR:subtotal_iva:= ::oED_SubTotalISR:Value
         ::oParent:oParent:oSQLDoctosDR:subtotal_isr:= ::oME_ImporteISR:Value
         ::oParent:oParent:oSQLDoctosDR:subtotal_pago:= ::oED_ImporteDocto:Value
         ::oParent:oParent:oSQLDoctosDR:importe_pago:= ::oED_ImporteDocto:Value
      ELSE
         ::oParent:oParent:oSQLDoctosDR:iva_pago:= ::oED_TotalIVA:Value
         ::oParent:oParent:oSQLDoctosDR:iva_porciento:= ::oED_IvaPago:Value
         ::oParent:oParent:oSQLDoctosDR:iva_retenido:= 0
         ::oParent:oParent:oSQLDoctosDR:isr_porciento:= 0
         ::oParent:oParent:oSQLDoctosDR:isr_retenido:= 0
         ::oParent:oParent:oSQLDoctosDR:subtotal_iva:= ::oED_PagoSinIVA:Value
         ::oParent:oParent:oSQLDoctosDR:subtotal_isr:= 0
         ::oParent:oParent:oSQLDoctosDR:subtotal_pago:= ::oED_ImporteDocto:Value
         ::oParent:oParent:oSQLDoctosDR:importe_pago:= ::oED_ImporteDocto:Value
      ENDIF
      ::oParent:oParent:oSQLDoctosDR:Update()
   ENDIF
   ::oNE_Sumatoria:Value+= ::oED_ImporteDocto:Value
   ::nCapturaItem:= ::nCapturaItem + 1
   ::oBtnUndoDR:Click()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUndoDRClick( oSender ) CLASS TFormDetallePagos

   ::oED_FolioFactura:Value:= ""
   ::oED_Moneda:Value:= "MX"
   ::oME_TipoCambio:Value:= 1
   ::oED_UUID:Value:= ""
   ::oDE_FechaPago:Value:= ""
   ::oED_FormaPago:Value:= ""
   ::oED_Parcialidad:Value:= ""
   ::oME_SaldoAnterior:Value:= 0.00
   ::oME_SaldoInsoluto:Value:= 0.00
   ::oED_ImporteDocto:Value:= 0.00
   ::oED_IvaPago:Value:= 16.00
   ::oED_ISRPago:Value:= 0.00

   ::oME_TotalConImpuestos:Value:= 0.00
   ::oED_TotalIVA:Value    := 0.00
   ::oED_PagoSinIVA:Value  := 0.00
   ::oED_SubTotalISR:Value := 0.00
   ::oME_ImporteISR:Value  := 0.00
   ::oED_IvaDelISR:Value   := 0.00
   ::oME_SubTotalISR:Value := 0.00

   ::oED_FolioFactura:lEnabled:= .F.
   ::oED_Moneda:lEnabled:= .F.
   ::oME_TipoCambio:lEnabled:= .F.
   ::oED_UUID:lEnabled:= .F.
   ::oDE_FechaPago:lEnabled:= .F.
   ::oED_FormaPago:lEnabled:= .F.
   ::oED_Parcialidad:lEnabled:= .F.
   ::oME_SaldoAnterior:lEnabled:= .F.
   ::oME_SaldoInsoluto:lEnabled:= .F.
   ::oED_ImporteDocto:lEnabled:= .F.
   ::oED_IvaPago:lEnabled:= .F.
   ::oED_ISRPago:lEnabled:= .F.

   ::oBtnOkDR:lEnabled:= .F.
   ::oBtnUndoDR:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddPagoClick( oSender ) CLASS TFormDetallePagos

   IF ::oParent:oParent:oSQLDoctosDR:lOnAppend() .OR. ::oParent:oParent:oSQLDoctosDR:lOnEdit()
      ::oParent:oParent:oSQLDoctosDR:Cancel()
   ENDIF

   ::oED_FolioFactura:Value:= ""
   ::oED_Moneda:Value:= "MXN"
   ::oME_TipoCambio:Value:= 1.00
   ::oED_UUID:Value:= ""
   ::oDE_FechaPago:Value:= Date()
   ::oED_FormaPago:Value:= ""
   ::oED_Parcialidad:Value:= 1
   ::oME_SaldoAnterior:Value:= 0.00
   ::oME_SaldoInsoluto:Value:= 0.00
   ::oED_ImporteDocto:Value:= 0.00
   ::oED_IvaPago:Value:= 16.00
   ::oED_ISRPago:Value:= 0.00

   ::oED_FolioFactura:lEnabled:= .T.
   ::oED_Moneda:lEnabled:= .T.
   ::oME_TipoCambio:lEnabled:= .T.
   ::oED_UUID:lEnabled:= .T.
   ::oDE_FechaPago:lEnabled:= .T.
   ::oED_FormaPago:lEnabled:= .T.
   ::oED_Parcialidad:lEnabled:= .T.
   ::oME_SaldoAnterior:lEnabled:= .T.
   ::oME_SaldoInsoluto:lEnabled:= .T.
   ::oED_ImporteDocto:lEnabled:= .T.
   ::oED_IvaPago:lEnabled:= .T.
   ::oED_ISRPago:lEnabled:= .T.

   ::oED_FolioFactura:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelPagoClick( oSender ) CLASS TFormDetallePagos

  ::oBrwUUID:Delete()
  IF ::oBrwUUID:nLen>0
     ::oED_MontoDelPago:Value:= ::oED_MontoDelPago:Value + ::oSQLDoctosDR:importe_pago
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FolioFacturaBtnClick( oSender, Value ) CLASS TFormDetallePagos
   LOCAL cSQLQuery,aFacturas,aFactura

   cSQLQuery:= "SELECT vigente,tipo_comprobante,folio_factura,fecha_factura,sumatoria,descuentos,"+;
               "iva,total,uuid FROM facturas_historico WHERE rfc_cliente='"+::oNE_RFC:Value+"' AND "+;
               "estatus='T' ORDER BY fecha_factura"
   aFacturas:= AppData:oMySQLMain:QueryArray( cSQLQuery)
   WITH OBJECT TFormImportaFacturas():New(Self)
        :oLB_Cliente:cText:= "<"+AllTrim(::oNE_RFC:Value)+"> "+AllTrim(::oNE_NombreCliente:Value)
        :oBrwFacturas:aArrayData:= aFacturas
        :ShowModal()
        IF :nModalResult==mrYES
           IF :nSeleccionado>0
              aFactura:= :oBrwFacturas:aArrayData[:nSeleccionado]
           ENDIF
        ENDIF
   END WITH
   IF ValType( aFactura ) == "A"
      oSender:Value:= aFactura[3]
      ::oED_Moneda:Value:= "MX"
      ::oME_TipoCambio:Value:= 1
      ::oED_UUID:Value:= aFactura[9]
      ::oME_SaldoAnterior:Value:= aFactura[8]
      ::oED_ImporteDocto:Value:= aFactura[8]
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IvaPagoExit( oSender, oNextCtl ) CLASS TFormDetallePagos
   LOCAL nImporte,nIVA

   /*
   WITH OBJECT ::oCbxTipoIvaPartida
        :aItems:= { "IVA Incluido", "Sin IVA" }
        :nIndex:= 1
   END WITH
   */
   nImporte:= 0
   IF oSender:value > 0
      nIVA:=  1 + ( oSender:Value / 100 )
      nImporte:= ::oED_ImporteDocto:Value / nIVA
      ::oED_TotalIVA:Value:= ::oED_ImporteDocto:Value - nImporte
      ::oED_PagoSinIVA:Value:= nImporte
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ISRPagoExit( oSender, oNextCtl ) CLASS TFormDetallePagos
  LOCAL nRetenISR,nImporte,nIva,nSubTotal,nISR

  /*
   Precio = 4,837.20
   Factor = 1.1475

   4,837.20 / 1.1475 = 4,215,42     BASE DEL IVA EN XML
   4,215.42 * .16    =   674.47     IMPORTE IVA EN ELXML
                      ---------
                       4,889.89

   4,215.42 * 0.125 =     52.69    ISR EN XML

                       4,889.89
                     -    52.69
                      ==========
                       4,837.20

  */
  nRetenISR:= 0
  /*
  IF ::oED_IvaPago:Value==0 .AND. oSender:value > 0
     AvisoGrande( "Para calcular el ISR es necesario desglosar el IVA", "OreganoGourmet")
     ::oED_IvaPago:SetFocus()
     RETURN .T.
  ENDIF
  */
  IF ::oED_ISRPago:Value > 0
     IF ::oED_IvaPago:Value > 0
        ::oLabel337:cText:= "Factor 1.1475"
        nImporte:= ::oED_ImporteDocto:Value / 1.1475
        ::oED_SubTotalISR:Value := nImporte
        nIva:= ::oED_IvaPago:Value / 100
        ::oED_IvaDelISR:Value:= ::oED_SubTotalISR:Value * nIva
        ::oME_SubTotalISR:Value:= ::oED_SubTotalISR:Value +  ::oED_IvaDelISR:Value
        nISR:= ::oED_ISRPago:Value / 100
        ::oME_ImporteISR:Value:= ::oED_SubTotalISR:Value * nISR
     ELSE
        ::oLabel337:cText:= "Factor 0.9875"
        nImporte:= ::oED_ImporteDocto:Value / 0.9875
        ::oED_SubTotalISR:Value := nImporte
        nIva:= 0
        ::oED_IvaDelISR:Value:= ::oED_SubTotalISR:Value * nIva
        ::oME_SubTotalISR:Value:= ::oED_SubTotalISR:Value +  ::oED_IvaDelISR:Value
        nISR:= ::oED_ISRPago:Value / 100
        ::oME_ImporteISR:Value:= ::oED_SubTotalISR:Value * nISR
     ENDIF
     /*
     Codigo bueno
     nImporte:= ::oED_ImporteDocto:Value / 1.1475
     ::oED_SubTotalISR:Value := nImporte
     nIva:= ::oED_IvaPago:Value / 100
     ::oED_IvaDelISR:Value:= ::oED_SubTotalISR:Value * nIva
     ::oME_SubTotalISR:Value:= ::oED_SubTotalISR:Value +  ::oED_IvaDelISR:Value
     nISR:=  ::oED_ISRPago:Value / 100
     ::oME_ImporteISR:Value:= ::oED_SubTotalISR:Value * nISR
     */
  ENDIF

  ::oBtnOkDR:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ImporteDoctoExit( oSender, oNextCtl ) CLASS TFormDetallePagos

  ::oME_SaldoInsoluto:Value:= ::oME_SaldoAnterior:Value - ::oED_ImporteDocto:Value

  ::oBV_BtnsOkCancel:lEnabled:= .T.
  ::oBtnOkDR:lEnabled:= .T.
  ::oBtnUndoDR:lEnabled:= .T.
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ParcialidadExit( oSender, oNextCtl ) CLASS TFormDetallePagos

   ::oME_TotalConImpuestos:Value:= 0.00
   ::oED_PagoSinIVA:Value:= 0.00
   ::oED_SubTotalISR:Value:= 0.00
   ::oME_ImporteISR:Value:= 0.00
   ::oED_IvaDelISR:Value:= 0.00
   ::oME_SubTotalISR:Value:= 0.00
   ::oME_SaldoAnterior:Value:= ::oED_ImporteDocto:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormDetallePagos
   LOCAL cSQLQuery

   cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"

   ::cTipoFactura:= AppData:oMySQLMain:QueryValue( cSQLQuery )

RETURN Nil

//------------------------------------------------------------------------------
