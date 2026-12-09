/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModAdvantageDS.prg
 * Descripción:
 * Autor:
 * Fecha: 01/02/2022
 */

#include "Xailer.ch"

//------------------------------------------------------------------------------
FUNCTION GrabarConsumoGtWvW( Self AS CLASS TFormFacturasOG )
   LOCAL nFolioFactura,cSQLQuery,aItem,nIVA,oEmpresa,nImporte
   LOCAL nSubTotal, aLastFolios, nFolio, nLen, aFolios, nLastFolio, nPrecioIVA

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
   IF !Empty( AllTrim( ::oNE_ClaveCliente:Value ) )
      cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                   "nif='"  + AllTrim(::oED_RFC:Value) + "' AND "+;
                  "id_cliente='" + AllTrim( ::oNE_ClaveCliente:Value ) + "'"
   ELSE
      cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                   "nif='" + AllTrim(::oED_RFC:Value) + "'"
   ENDIF
   WITH OBJECT ::oSQLClientes
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= cSQLQuery
      :Close()
      :lOpen := .T.
   END WITH
   IF ::oSQLClientes:RecCount()==0
      MsgStop("NO EXISTE EL RFC EN EL CATALOGO DE CLIENTES")
      RETURN .F.
   ENDIF
   ::oNE_CodeCliente:Value  := ::oSQLClientes:id_cliente
   ::oNE_NombreCliente:Value := ::oSQLClientes:nombre_cliente
   ::lRfcOk             := .T.
   // ::cID_Cliente        := ::oSQLClientes:id_cliente
   // ::oNE_ClaveCliente:Value := ::oSQLClientes:id_cliente
   cSQLQuery := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
   oEmpresa := AppData:oMySQLMain:Query( cSQLQuery )
   oEmpresa:Open()
   IF ::oSQLHistorico:lOnAppend()
      ::oSQLEmpresas:refresh()
      nFolioFactura := ::oSQLEmpresas:FOL_FACTURAS + 1
      nLastFolio := 0
      cSQLQuery := "SELECT id_empresa,folio_factura FROM facturas_historico " + ;
                   "WHERE id_empresa='" + AppData:cIDCompany + "' " + ;
                   "ORDER BY id_empresa,folio_factura"
      aLastFolios := AppData:oMySQLMain:QueryArray( cSQLQuery )
      nLen := Len( aLastFolios )
      IF nLen > 0
         FOR EACH aFolios IN aLastFolios
             aFolios[ 2 ] := Val( aFolios[ 2 ] )
         NEXT
         aLastFolios := ASort( aLastFolios,, , {| a1, a2 | a1[ 2 ] < a2[ 2 ] } )
         FOR EACH aFolios IN aLastFolios
             nLastFolio := aFolios[ 2 ]
         NEXT
         IF nLastFolio > nFolioFactura
            nFolioFactura:= nLastFolio
         ELSE
            IF nLastFolio=nFolioFactura
               nFolioFactura:= nLastFolio + 1
            ENDIF
         ENDIF
      ENDIF
      ::oSQLEmpresas:Edit()
      ::oSQLEmpresas:FOL_FACTURAS := nFolioFactura
      ::oSQLEmpresas:Update()
      ::oSQLHistorico:id_empresa:= AppData:cIDCompany
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
      ENDIF
      ::oSQLHistorico:fecha_factura:= ::oED_FechaFactura:Value
      ::oSQLHistorico:hora_factura := Time()
      ::oSQLHistorico:id_cliente   := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:rfc_cliente  := ::oED_RFC:Value
      ::oSQLHistorico:estatus      := "P"
      ::oSQLHistorico:send_email   := "N"
      ::oSQLHistorico:vigente:= "S"
      ::oSQLHistorico:tipo_cfdi:= "Normal"
      ::oSQLHistorico:fecha_venta:= CToD(ventasfac->FECHA)
      ::oSQLHistorico:total_venta:= ventasfac->TOTAL
      ::oSQLHistorico:clave_caja:= ventasfac->CAJAS
      ::oSQLHistorico:folio_venta:= ventasfac->cuenta
      IF ::oSQLEmpresas:iva > 0
         ::oSQLHistorico:iva_porciento:= ::oSQLEmpresas:iva
      ELSE
         ::oSQLHistorico:iva_porciento:= 16
      ENDIF
      IF ::oSQLClientes:RecCount()>0
         ::oSQLHistorico:nom_cliente := ::oSQLClientes:nombre_cliente
         ::oSQLHistorico:dom_cliente := ::oSQLClientes:domicilio
         ::oSQLHistorico:num_int_cliente := ""
         ::oSQLHistorico:num_ext_cliente := ""
         ::oSQLHistorico:col_cliente := ::oSQLClientes:colonia
         ::oSQLHistorico:codpos_cliente := ::oSQLClientes:cod_postal
         ::oSQLHistorico:loc_cliente := ::oSQLClientes:localidad
         ::oSQLHistorico:mun_cliente := ::oSQLClientes:municipio
         ::oSQLHistorico:edo_cliente := ::oSQLClientes:estado
      ENDIF
      ::oSQLHistorico:Update()
      ::oSQLHistorico:Refresh()
   ENDIF
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect := "SELECT detalle.*,items.nombre_item " + ;
                  "FROM facturas_detalle AS detalle " + ;
                  "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item "+;
                  "WHERE fecha_factura='"+DToS(::oED_FechaFactura:value)+ "' AND "+;
                  "folio_factura='"+AllTrim(str(::oNE_FolioFactura:value))+"'"
      :Close()
      IF !:lOpen
         :lOpen := .T.
         IF !:lOpen
            MsgStop( "ERROR: No es posible abrir el archivo de Detalle de Facturas" + hb_eol() + ;
               :cLastError, "Error de conexion.." )
            RETURN NIL
         ENDIF
      ENDIF
   END WITH
   IF ::oSQLEmpresas:iva > 0
      nIVA:=  1 + ( ::oSQLEmpresas:iva / 100 )
      nImporte:= ::oED_TotalVentaOG:value / nIVA
      nPrecioIVA:= nImporte
   ELSE
      nPrecioIVA:= ::oED_TotalVentaOG:value
   ENDIF
   WITH OBJECT ::oSQLItems
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM cat_articulos WHERE id_item='CONSU-00'"
        :lOpen:= .T.
   END WITH
   IF ::oSQLItems:RecCount()=0
      MsgStop("ES NECESARIO CAPTURAR EL PRODUCTO O CONCEPTO EN EL CATALOGO"+CRLF+;
              "<CONSU-00> CONSUMO DE ALIMENTOS Unidad=H48 Clave=90101501")
      RETURN .F.
   ENDIF
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa:= ::oSQLHistorico:id_empresa
   ::oSQLDetalle:folio_factura:= StrZero(nFolioFactura,8)
   ::oSQLDetalle:fecha_factura:= ::oED_FechaFactura:Value
   IF ::oCbxTipoConsumo:Value == "Consumo" .OR. ;
      ::oCbxTipoConsumo:Value=="Detallado"
      ::oSQLDetalle:tipo_iva:= "IVA Incluido"
   ELSE
      ::oSQLDetalle:tipo_iva:= "Sin IVA"
   ENDIF
   ::oSQLDetalle:id_item:= ::oSQLItems:id_item
   ::oSQLDetalle:nom_item:= ::oSQLItems:nombre_item
   ::oSQLDetalle:unidad:= ::oSQLItems:unidad
   ::oSQLDetalle:unidad_sat:= ::oSQLItems:unidad_sat
   ::oSQLDetalle:clave_sat:= ::oSQLItems:clave_sat
   ::oSQLDetalle:cantidad:= 1
   ::oSQLDetalle:precio:= ::oED_TotalVentaOG:value
   ::oSQLDetalle:precio_iva:= nPrecioIVA
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:subtotal:= ::oED_TotalVentaOG:value
   ::oSQLDetalle:total:= ::oED_TotalVentaOG:value

   ::oSQLDetalle:descto1:= 0
   ::oSQLDetalle:descuento:= 0
   ::oSQLDetalle:subtotal_descuentos:= 0

   nIVA:= ::oED_TotalVentaOG:Value-nPrecioIVA

   ::oSQLDetalle:subtotal_coniva:= nPrecioIVA
   ::oSQLDetalle:iva_importe:= nIVA
   ::oSQLDetalle:iva_porciento:= ::oSQLEmpresas:IVA
   ::oSQLDetalle:Update()
   ::oSQLDetalle:Refresh()

RETURN NIL

//------------------------------------------------------------------------------
FUNCTION GrabarDetalleGtWvW( Self AS CLASS TFormFacturasOG )
//------------------------------------------------------------------------------
   LOCAL cSQLQuery,nIVA,nImporte,cFolioFactura,lHayProducto,aReglones
   LOCAL nPrecioIVA,nFolioFactura,nLastFolio,aLastFolios,aFolios,nLen,aUnidades

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF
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
      ::oSQLHistorico:ID_EMPRESA:= AppData:cIDCompany
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         ::oSQLHistorico:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oSQLHistorico:folio_factura:= StrZero(nFolioFactura,8)
      ENDIF
      ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
      ::oSQLHistorico:HORA_FACTURA:= Time()
      ::oSQLHistorico:ID_CLIENTE := ::oNE_ClaveCliente:Value
      ::oSQLHistorico:RFC_CLIENTE:= ::oED_RFC:Value
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
      ::oSQLHistorico:ESTATUS:= "P"
      ::oSQLHistorico:SEND_EMAIL:= "N"
      ::oSQLHistorico:VIGENTE:= "S"
      ::oSQLHistorico:FECHA_VENTA:= ::oED_FechaVenta:Value
      ::oSQLHistorico:TIPO_CFDI:= "Normal"
      ::oSQLHistorico:IVA_PORCIENTO:= 0
      ::oSQLHistorico:IVA:= 0

      ::oSQLHistorico:fecha_venta:= CToD(ventasfac->FECHA)
      ::oSQLHistorico:total_venta:= ventasfac->TOTAL
      ::oSQLHistorico:clave_caja:= ventasfac->CAJAS
      ::oSQLHistorico:folio_venta:= ventasfac->cuenta

      IF ::oSQLClientes:RecCount() > 0
         ::oSQLHistorico:nom_cliente := ::oSQLClientes:nombre_cliente
         ::oSQLHistorico:dom_cliente := ::oSQLClientes:domicilio
         ::oSQLHistorico:num_int_cliente := ""
         ::oSQLHistorico:num_ext_cliente := ""
         ::oSQLHistorico:col_cliente := ::oSQLClientes:colonia
         ::oSQLHistorico:codpos_cliente:= ::oSQLClientes:cod_postal
         ::oSQLHistorico:loc_cliente := ::oSQLClientes:localidad
         ::oSQLHistorico:mun_cliente := ::oSQLClientes:municipio
         ::oSQLHistorico:edo_cliente := ::oSQLClientes:estado
      ENDIF
      ::oSQLHistorico:Update()
   ENDIF
   WITH OBJECT ::oSQLItems
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= "SELECT * FROM cat_articulos WHERE clave_sat='" + AllTrim(productos->CLAVE_SAT) + "'"
        :lOpen:= .T.
   END WITH
   ::oSQLItems:GoTop()
   cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
               "id_unidad='"+::oSQLItems:unidad_sat+ "'"
   aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)

   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa:= ::oSQLHistorico:id_empresa
   ::oSQLDetalle:folio_factura:= ::oSQLHistorico:folio_factura
   ::oSQLDetalle:fecha_factura:= ::oSQLHistorico:fecha_factura
   ::oSQLDetalle:id_item:= ::oSQLItems:id_item
   ::oSQLDetalle:nom_item:= ::oSQLItems:nombre_item
   ::oSQLDetalle:unidad_sat:= ::oSQLItems:unidad_sat
   ::oSQLDetalle:clave_sat:= ::oSQLItems:clave_sat
   ::oSQLDetalle:tipo_iva:= "Sin IVA"
   ::oSQLDetalle:unidad:= productos->UNIDAD
   ::oSQLDetalle:cantidad:= detalle->CANTIDAD
   ::oSQLDetalle:precio:= detalle->P_VENTA
   ::oSQLDetalle:subtotal:= ( detalle->P_VENTA * detalle->CANTIDAD )
   ::oSQLDetalle:total:= ( detalle->P_VENTA * detalle->CANTIDAD )
   ::oSQLDetalle:precio_iva:= 0
   ::oSQLDetalle:precio_descto:= 0
   ::oSQLDetalle:descto1:= 0
   ::oSQLDetalle:descuento:= 0
   ::oSQLDetalle:subtotal_descuentos:= 0
   ::oSQLDetalle:subtotal_coniva:= 0
   ::oSQLDetalle:iva_importe:= 0
   ::oSQLDetalle:Update()

RETURN NIL

//------------------------------------------------------------------------------
FUNCTION ImportarTotalGtWvW( Self AS CLASS TFormFacturasOG )
//------------------------------------------------------------------------------
   LOCAL cSQLQuery,cSQLQueryDet,aParams,xTimeOut,aAutoriza,dFechaFactura,cID_Caja,cCuenta
   LOCAL cFechaVenta,nTotFacturado,aVigencia,lRefacturar,cKeyWord,cPassword
   LOCAL lPedirFormaPago,nReglon

   IF Len( ::oCbxCajas:aItems ) = 0
      ::oCbxCajas:SetFocus()
      RETURN .F.
   ENDIF
   IF Upper(GetComputerName())="PEDIDOSB1-PC"
      cID_Caja:= ::aCajas[ 2, 1]
   ELSE
      cID_Caja:= ::aCajas[::oCbxCajas:nIndex, 1]
   ENDIF
   cCuenta:= AllTrim(Str(::oED_FolioVenta:Value))
   cFechaVenta:= DToC(::oED_FechaVenta:Value)
   nTotFacturado:= 0
   IF !Empty( AllTrim( Str(::oED_FolioVenta:Value) ) )
      cSQLQuery:= "SELECT * FROM empresa"
      IF ! ADSRunSQL( "setups", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         RETURN .F.
      ENDIF
      IF cID_Caja!="01"
         cSQLQuery:= "SELECT * FROM vtaxpedh WHERE " + ;
                     "fecha='" + cFechaVenta + "' AND " + ;
                     "cajas='" + cID_Caja + "' AND " + ;
                     "cuenta=" + cCuenta

         cSQLQueryDet:= "SELECT * FROM detxpedh WHERE " + ;
                      "fecha='" + cFechaVenta + "' AND " + ;
                      "cajas='" + cID_Caja + "' AND " + ;
                      "cuenta=" + cCuenta
      ELSE
         cSQLQuery:= "SELECT * FROM vtaxmesh WHERE " + ;
                     "fecha='" + cFechaVenta + "' AND " + ;
                     "cajas='" + cID_Caja + "' AND " + ;
                     "cuenta=" + cCuenta
         cSQLQueryDet:= "SELECT * FROM detxmesh WHERE " + ;
                      "fecha='" + cFechaVenta + "' AND " + ;
                      "cajas='" + cID_Caja + "' AND " + ;
                      "cuenta=" + cCuenta
      ENDIF
      IF ! ADSRunSQL( "ventasfac", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         MsgStop( "No Existe el Número de Venta.., Por Favor Verifique el Folio"+CRLF+;
                  cSQLQuery, "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      IF ! ADSRunSQL( "detalle", cSQLQueryDet,, AppData:oAdsDSMain:hConnect )
         MsgStop( "No Existen Productos en la Venta..,Por Favor Verifique el Folio", "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      dbSelectArea( "ventasfac" )
      IF RecCount() = 0
         MsgStop( "No Existe el Número de Venta.., Por Favor Verifique el Folio"+CRLF+;
                  cSQLQuery, "OreganoGoourmet" )
         RETURN .F.
      ENDIF
      IF ventasfac->STATUS=="B"
      ELSE
         MsgStop( "La Venta No Ha Sido Cobrada, En Oregano-Gourmet", "CFDI 3.3" )
         RETURN .F.
      ENDIF
      lRefacturar:= .F.
      lRefacturar:= .F.
      IF ventasfac->SALDO_FAC<= 0
         IF MsgNoYes( "La Venta de Oregano-Gourmet ya se encuentra facturada"+CRLF+;
                      "en su Totalidad, Desea ReFacturar la Cuenta","CFDI-OreganoGourmet" )
            lRefacturar:= .F.
            WITH OBJECT TFormPassword():New()
                 :ShowModal()
                 IF :nModalResult == mrOK
                    cKeyWord:= AllTrim(:oEditPassword:Value)
                    IF Empty(cKeyWord)
                       RETURN .F.
                    ENDIF
                    cSQLQuery:= "SELECT * FROM usuarios"
                    IF ADSRunSQL( "usuarios", cSQLQuery,, AppData:oAdsDSMain:hConnect )
                       DbSelectArea( "usuarios" ); OrdSetFocus( "USUARIO1" ); DBGoTop()
                       DO WHILE !EOF()
                          cPassword:= Alltrim( SubStr( ENCRIPTA_OG( usuarios->PASSW, ConexionClave( 6 ) ), 1, 7 ) )
                          IF Left( usuarios->USUARIO, 5 ) == "AUTOR"
                             IF cPassword == cKeyWord
                                lRefacturar:= .T.
                                EXIT
                             ENDIF
                          ENDIF
                          DbSkip()
                      ENDDO
                    ENDIF
                    IF lRefacturar
                       ::oED_TotalVentaOG:Value:= ventasfac->TOTAL
                       IF ventasfac->tipo_tarjeta="Debito"
                          ::oED_FormaDePago:Value:= "28"
                          ::oED_FormaDePago:lEnabled:= .F.
                       ELSEIF ventasfac->tipo_tarjeta="Credito"
                          ::oED_FormaDePago:Value:= "04"
                          ::oED_FormaDePago:lEnabled:= .F.
                       ENDIF
                       IF RecordLock("ventasfac")
                           ventasfac->SALDO_FAC:= ventasfac->TOTAL
                           ventasfac->FACTURADO:= " "
                           ventasfac->( DBUnlock() )
                       ENDIF
                    ELSE
                      lRefacturar:= .F.
                      RETURN .F.
                    ENDIF
                 ENDIF
            END WITH
         ELSE
            lRefacturar:= .F.
            RETURN .F.
         ENDIF
      ENDIF
      lPedirFormaPago:= .F.
      IF ventasfac->EFECTIVO>0 .and. ventasfac->TARJETA>0
         lPedirFormaPago:= .T.
         ::oMemDSPagos:= TMemDataSet():Create( Self )
         WITH OBJECT ::oMemDSPagos
              WITH OBJECT :AddField( "id_pago" )
                  :cType:= "C"
                  :nLen := 2
              END WITH
              WITH OBJECT :AddField( "fecha_venta" )
                  :cType:= "D"
                  :nLen := 10
              END WITH
              WITH OBJECT :AddField( "id_mesa" )
                  :cType:= "C"
                  :nLen := 2
              END WITH
              WITH OBJECT :AddField( "folio_venta" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_efectivo" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_tarjetas" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_cheques" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_vales" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_transfer" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "tot_facturado" )
                  :cType:= "N"
                  :nLen := 12
              END WITH
              WITH OBJECT :AddField( "forma_pago" )
                  :cType:= "C"
                  :nLen := 15
              END WITH
              WITH OBJECT :AddField( "tipo_tarjeta" )
                  :cType:= "C"
                  :nLen := 15
              END WITH
              :Open()
         END WITH
         ::oMemDSPagos:AddNew()
         ::oMemDSPagos:id_mesa:= ventasfac->mesa
         ::oMemDSPagos:folio_venta:= ventasfac->cuenta
         ::oMemDSPagos:tot_efectivo:= ventasfac->efectivo
         ::oMemDSPagos:tot_tarjetas:= 0
         ::oMemDSPagos:tipo_tarjeta:= ventasfac->tipo_tarjeta
         ::oMemDSPagos:UpDate()
         ::oMemDSPagos:AddNew()
         ::oMemDSPagos:id_mesa:= ventasfac->mesa
         ::oMemDSPagos:folio_venta:= ventasfac->cuenta
         ::oMemDSPagos:tot_efectivo:= 0
         ::oMemDSPagos:tot_tarjetas:= ventasfac->tarjeta
         ::oMemDSPagos:tipo_tarjeta:= ventasfac->tipo_tarjeta
         ::oMemDSPagos:tot_cheques:= 0
         ::oMemDSPagos:UpDate()
      ENDIF
      IF lPedirFormaPago
         WITH OBJECT TFormPagosMixto()
              :oSQLPagoMixto:= ::oMemDSPagos
              :New(Self)
              :ShowModal()
              IF :nModalResult==mrOK
                 FOR nReglon:= 1 TO :oBrwPagosTiques:nLen
                     IF :oBrwPagosTiques:aArrayData[nReglon,6]=="S"
                        IF :oBrwPagosTiques:aArrayData[nReglon,5]>0
                           IF :oBrwPagosTiques:aArrayData[nReglon,7]=="Debito"
                              ::oED_FormaDePago:Value:= "28"
                              ::oED_FormaDePago:lEnabled:= .F.
                           ELSEIF :oBrwPagosTiques:aArrayData[nReglon,7]=="Credito"
                              ::oED_FormaDePago:Value:= "04"
                              ::oED_FormaDePago:lEnabled:= .F.
                           ENDIF
                           ::oED_TotalVentaOG:Value:= :oBrwPagosTiques:aArrayData[nReglon,5]
                           EXIT
                        ELSEIF :oBrwPagosTiques:aArrayData[nReglon,4]>0
                           ::oED_FormaDePago:Value:= "01"
                           ::oED_FormaDePago:lEnabled:= .F.
                        ENDIF
                     ENDIF
                 NEXT
              ELSE
                 ::oED_RFC:SetFocus(.T.)
                 RETURN .F.
              ENDIF
         END WITH
      ELSE
         IF cID_Caja!="01"
            IF lRefacturar
               ::oED_TotalVentaOG:Value:= ventasfac->TOTAL
            ELSE
               ::oED_TotalVentaOG:Value:= ventasfac->SALDO_FAC
            ENDIF
         ELSE
            IF lRefacturar
               ::oED_TotalVentaOG:Value:= ventasfac->TOTAL
            ELSE
               ::oED_TotalVentaOG:Value:= ventasfac->SALDO_FAC
            ENDIF
            IF ventasfac->tipo_tarjeta="Debito"
               ::oED_FormaDePago:Value:= "28"
               ::oED_FormaDePago:lEnabled:= .F.
            ELSEIF ventasfac->tipo_tarjeta="Credito"
               ::oED_FormaDePago:Value:= "04"
               ::oED_FormaDePago:lEnabled:= .F.
            ELSE
               ::oED_FormaDePago:Value:= "01"
               ::oED_FormaDePago:lEnabled:= .F.
            ENDIF
         ENDIF
         ::oED_TotalVentaOG:Refresh()
      ENDIF
   ENDIF
   ::oED_TotalVentaOG:lEnabled:= .T.

RETURN .T.

//------------------------------------------------------------------------------
FUNCTION ImportarGlobalGtWvW( Self AS CLASS TFormFacturasOG )
//------------------------------------------------------------------------------
  LOCAL nLen,nFolioInicial ,nFolioFinal,cFolios,nSubTotal,nIva,nTotalTarjeta,nSaldoFactura
  LOCAL nTotalEfectivo,nImporte,aVentas,cSQLQuery,nTotalFacturado,nFacturado

   ::oBrwNotasDeVenta:aArrayData:= {}
   ::oBrwPropinas:aArrayData:= {}
   ::oRM_Ventas:nIndex:= 0

   IF !Empty(::oED_FechaNVFinal:Value)
      ::oED_FechaFacturaGlobal:Value:= ::oED_FechaNVFinal:Value
      IF Date() > ::oED_FechaNVFinal:Value
         ::oBevel47:nClrPane:= 0x1E1ECA
         ::oLabel319:nClrText:= clWhite
         ::oBevel47:Refresh(.T.)
         ::oED_Concepto:Value:= "Ventas al Público del "+ ;
                                DToC(::oED_FechaNotasVenta:Value) + " AL "+;
                                DToC(::oED_FechaNVFinal:Value)
      ENDIF
      FilterDatesOG( Self )
      nLen:= Len(::oBrwNotasDeVenta:aArrayData)
      ::aSales:=   AClone( ::oBrwNotasDeVenta:aArrayData )
      ::aCredito:= AClone( ::oBrwNotasDeVenta:aArrayData )
      ::aDebito:=  AClone( ::oBrwNotasDeVenta:aArrayData )
      ::aCash:=    AClone( ::oBrwNotasDeVenta:aArrayData )

      ::oBrwPropinas:Refresh(.T.)
      ::oBrwNotasDeVenta:Refresh(.T.)
      ::oBrwNotasDeVenta:SetFocus(.T.)
      ::oNE_NoIdentificacion:Value:= AllTrim(Str(::oBrwNotasDeVenta:aArrayData[1,2]))+"-"+;
                                     AllTrim(Str(::oBrwNotasDeVenta:aArrayData[nLen,2]))

      nFolioInicial:= ::oBrwNotasDeVenta:aArrayData[1,2]
      nFolioFinal:= ::oBrwNotasDeVenta:aArrayData[1,2]-1
      cFolios:= ""
      nTotalEfectivo:= 0
      nTotalTarjeta:= 0
      nSaldoFactura:= 0
      nSubTotal:= 0
      nIva:= 0
      nImporte:= 0
      ::oNE_SubTotalGlobal:Value:= 0
      ::oNE_IvaGlobal:Value:= 0
      ::oNE_TotalGlobal:Value:= 0
      FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
          IF nFolioFinal+1 > aVentas[2]
             cFolios += AllTrim(Str(nFolioInicial))+"-"+AllTrim(Str(nFolioFinal) )+","
             nFolioInicial:= aVentas[2]
          ENDIF
          nFolioFinal:= aVentas[2]
          IF ::oCbxIVAGlobal:nIndex==1
             nSubTotal:= aVentas[8]
             nIva:= 0
             nImporte:= aVentas[8]
          ELSE
             nSubTotal:= ( aVentas[8] ) / 1.16
             nIva:= aVentas[8]-nSubTotal
             nImporte:= aVentas[8]
          ENDIF
          nTotalEfectivo+= aVentas[4]
          nTotalTarjeta+=aVentas[5]
          nSaldoFactura+=aVentas[8]
          ::oNE_SubTotalGlobal:Value+= nSubTotal
          ::oNE_IvaGlobal:Value+= nIva
          ::oNE_TotalGlobal:Value+=nImporte
      NEXT
      ::oBrwNotasDeVenta:aCols[4]:cFooter:= Transform(nTotalEfectivo,'9999,999.99')
      ::oBrwNotasDeVenta:aCols[5]:cFooter:= Transform(nTotalTarjeta,'9999,999.99')
      ::oBrwNotasDeVenta:aCols[8]:cFooter:= Transform(nSaldoFactura,'9999,999.99')
      IF ::oCbxDetalleFolios:nIndex==1
         cFolios:= ""
         ::oED_DescripcionGlobal:lEnabled:= .T.
         FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
             cFolios+= AllTrim(Str(aVentas[2]))+","
         NEXT
         cFolios:= SubStr(cFolios,1,Len(cFolios)-1 )
         ::oED_DescripcionGlobal:Value:= cFolios
         ::oED_DescripcionGlobal:lEnabled:= .F.
      ENDIF
      RETURN .T.
   ELSE
      cSQLQuery:= "SELECT * FROM VTAXMESH WHERE "+;
                  "FECHA='"+DToC(::oED_FechaNotasVenta:Value)+"' ORDER BY FECHA,CUENTA"
      IF ! ADSRunSQL( "vtaxmesh", cSQLQuery,, AppData:oAdsDSMain:hConnect )
         MsgStop( "No Existe Ventas.., Por Favor Verifique"+CRLF+cSQLQuery, "OreganoGoourmet" )
         RETURN .F.
      ENDIF
   ENDIF
   dbSelectArea( "vtaxmesh" )
   IF RecCount() = 0
      MsgStop( "No Existe Ventas.., Por Favor Verifique"+CRLF+cSQLQuery, "OreganoGoourmet" )
      RETURN .F.
   ENDIF
   ::oNE_NoDeVentas:Value:= vtaxmesh->( RecCount() )
   DBSelectArea("vtaxmesh");DBGoTop()
   DO WHILE !Eof()
      nTotalFacturado:= 0
      nTotalTarjeta:= 0
      nTotalEfectivo:= 0
      IF vtaxmesh->CIERRE== "X"
         vtaxmesh->( DBSkip() )
         LOOP
      ENDIF
      IF vtaxmesh->facturado="X"
         IF vtaxmesh->saldo_fac<=0
            vtaxmesh->( DBSkip() )
            LOOP
         ENDIF
      ENDIF
      nSaldoFactura:= vtaxmesh->TOTAL - vtaxmesh->saldo_fac
      nFacturado:= vtaxmesh->TOTAL - nSaldoFactura
      IF nSaldoFactura == 0 .AND. vtaxmesh->facturado=="X"
         vtaxmesh->( DBSkip() )  // dmlidqwmnzfiolxa hanasho
         LOOP
      ENDIF
      IF vtaxmesh->PROPITAR > 0
         AAdd( ::oBrwPropinas:aArrayData, ;
               { vtaxmesh->fecha,;
                 StrValueField(vtaxmesh->cuenta), ;
                 StrValueField(vtaxmesh->total), ;
                 StrValueField(vtaxmesh->propitar), ;
                 vtaxmesh->tipo_tarjeta, "", ;
                 "", ;
                 0.00 } )
      ENDIF
      DO CASE
         CASE vtaxmesh->tarjeta > 0 .AND. vtaxmesh->efectivo=0
              IF vtaxmesh->saldo_fac > 0
                 nTotalFacturado:= nFacturado
                 nTotalTarjeta:= vtaxmesh->tarjeta
              ELSE
                 nTotalTarjeta:= vtaxmesh->tarjeta
              ENDIF
         CASE vtaxmesh->tarjeta > 0 .AND. vtaxmesh->efectivo > 0
              IF vtaxmesh->saldo_fac > 0
                 nTotalFacturado:= vtaxmesh->saldo_fac
                 DO CASE
                    CASE vtaxmesh->tarjeta >= nFacturado
                         nTotalTarjeta:= 0
                         nTotalEfectivo:= vtaxmesh->efectivo
                    CASE vtaxmesh->efectivo >= nFacturado
                         nTotalTarjeta:= vtaxmesh->tarjeta
                         nTotalEfectivo:= vtaxmesh->efectivo - (nFacturado-vtaxmesh->tarjeta)
                    CASE vtaxmesh->efectivo < nFacturado .AND. vtaxmesh->tarjeta < nFacturado
                         nTotalTarjeta:= vtaxmesh->tarjeta
                         nTotalEfectivo:= vtaxmesh->efectivo
                 ENDCASE
              ELSE
                 nTotalTarjeta:= vtaxmesh->tarjeta
                 nTotalEfectivo:= vtaxmesh->efectivo
              ENDIF
         CASE vtaxmesh->tarjeta==0 .AND. vtaxmesh->efectivo>0
              IF nFacturado > 0
                 nTotalFacturado:= nFacturado
                 nTotalEfectivo:= vtaxmesh->efectivo-nFacturado
              ELSE
                 nTotalEfectivo:= vtaxmesh->efectivo
              ENDIF
              nTotalEfectivo:= vtaxmesh->efectivo
         OTHER
              IF nFacturado > 0
                 nTotalFacturado:= nFacturado
                 nTotalEfectivo:= vtaxmesh->efectivo-nFacturado
              ELSE
                 nTotalEfectivo:= vtaxmesh->efectivo
              ENDIF
      END CASE
      AAdd( ::oBrwNotasDeVenta:aArrayData, ;
            { vtaxmesh->fecha,;                                            // FECHA VENTA   1
              vtaxmesh->cuenta, ;                                          // FOLIO VENTA   2
              IF(vtaxmesh->total==0,vtaxmesh->subtotal,vtaxmesh->total), ; // TOTAL         3
              nTotalEfectivo, ;                                            // EFECTIVO      4
              nTotalTarjeta, ;                                             // TARJETA       5
              vtaxmesh->tipo_tarjeta, ;                                    // TIPO TARJETA  6
              0.00, ;                                                      // TRANSFERENCIA 7
              nFacturado, ;                                                // FACTURADO     8
              nTotalFacturado, ;                                           // SALDO FACTURA 9
              " ", ;                                                       // MARCADO       10
              " ",;                                                        // FOLIO FACTURA 11
              0.00,;                                                       // TOTAL KILOS   12
              0.00 } )                                                     // KILOS x FACTURAR 13
      vtaxmesh->( DbSkip() )
    ENDDO
    ::oNE_SubTotalGlobal:Value:= 0
    ::oNE_IvaGlobal:Value:= 0
    ::oNE_TotalGlobal:Value:=0

    nLen:= Len(::oBrwNotasDeVenta:aArrayData)

    ::aSales:= AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aCredito:= AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aDebito:= AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aCash:= AClone( ::oBrwNotasDeVenta:aArrayData )
    ::aTransfer:= AClone( ::oBrwNotasDeVenta:aArrayData )

    ::oBrwPropinas:Refresh(.T.)
    ::oBrwNotasDeVenta:Refresh(.T.)
    ::oBrwNotasDeVenta:SetFocus(.T.)

    FOR EACH aVentas IN ::oBrwNotasDeVenta:aArrayData
        IF ::oCbxIVAGlobal:nIndex==1
           nSubTotal:= aVentas[8]
           nIva:= 0
           nImporte:= aVentas[8]
        ELSE
           nSubTotal:= ( aVentas[8] ) / 1.16
           nIva:= aVentas[8]-nSubTotal
           nImporte:= aVentas[8]
        ENDIF
        ::oNE_SubTotalGlobal:Value+= nSubTotal
        ::oNE_IvaGlobal:Value+= nIva
        ::oNE_TotalGlobal:Value+=nImporte
    NEXT

 RETURN NIL

 //------------------------------------------------------------------------------
FUNCTION FilterDatesOG( Self AS CLASS TFormFacturasOG )
  LOCAL nDia, nDias, cSQLQuery,nTarjetas,nEfectivo
  LOCAL nFacturado,nSaldoFactura,nSubTotal,nIVA,nImporte,aVentas

  IF ::oED_FechaNotasVenta:Value > ::oED_FechaNVFinal:Value
     MsgStop( "El rango de fechas es Erroneo!", "CFDI 3.3")
     RETURN .F.
  ENDIF
  ::oNE_SubTotalGlobal:Value:= 0
  ::oNE_IvaGlobal:Value:= 0
  ::oNE_TotalGlobal:Value:= 0
  ::oNE_NoDeVentas:Value:= 0
  ::oNE_Facturado:Value:= 0

  ::oLB_Ads:cText:=  AppData:oAdsDSMain:cConnect
  nDias:= ::oED_FechaNVFinal:Value - ::oED_FechaNotasVenta:Value
  nSubTotal:=0
  nIVA:= 0
  nImporte:=0
  aVentas:= {}
  FOR nDia:= 0 TO nDias
      cSQLQuery:= "SELECT * FROM vtaxmesh WHERE "+;
                  "fecha=%1 AND cierre=%2 AND saldo_fac>%3 ORDER BY FECHA,CUENTA"
      IF ! ADSRunSQL( "vtaxmesh", cSQLQuery, ;
               {::oED_FechaNotasVenta:Value+nDia, 'N', 0}, AppData:oAdsDSMain:hConnect )
         LOOP
      ENDIF
      dbSelectArea( "vtaxmesh" ); DBGoTop()
      IF RecCount() = 0
         LOOP
      ENDIF
      nSubTotal:=0
      nIVA:= 0
      nImporte:=0
      ::oNE_NoDeVentas:Value+= vtaxmesh->( RecCount() )
      DBSelectArea("vtaxmesh");DBGoTop()
      DO WHILE !Eof()
         nFacturado:= 0
         nTarjetas:= 0
         nEfectivo:= 0
         IF vtaxmesh->PROPITAR > 0
            AAdd( ::oBrwPropinas:aArrayData, ;
                  { vtaxmesh->fecha,;
                    vtaxmesh->cuenta, ;
                    vtaxmesh->total, ;
                    vtaxmesh->propitar, ;
                    vtaxmesh->tipo_tarjeta, " "} )
         ENDIF
         IF vtaxmesh->TOTAL == vtaxmesh->saldo_fac
            vtaxmesh->( DBSkip() )
            LOOP
         ENDIF
         IF AllTrim(vtaxmesh->FACTURADO)="X" .OR. Empty( AllTrim(vtaxmesh->FACTURADO) )
            nFacturado:= vtaxmesh->TOTAL - vtaxmesh->saldo_fac
            IF nFacturado > 0
               IF vtaxmesh->tarjeta>0 .AND. vtaxmesh->efectivo=0
                  IF vtaxmesh->tarjeta>nFacturado
                     nTarjetas:= vtaxmesh->tarjeta-nFacturado
                  ELSE
                     nTarjetas:= vtaxmesh->tarjeta
                  ENDIF
               ELSEIF vtaxmesh->tarjeta=0 .AND. vtaxmesh->efectivo>0
                  IF vtaxmesh->efectivo>nFacturado
                     nEfectivo:= vtaxmesh->efectivo-nFacturado
                  ELSE
                     nEfectivo:= vtaxmesh->efectivo
                  ENDIF
               ELSEIF vtaxmesh->tarjeta>0 .AND. vtaxmesh->efectivo>0
                  IF vtaxmesh->tarjeta=nFacturado
                     nTarjetas:= 0
                     nEfectivo:= vtaxmesh->efectivo
                  ELSEIF vtaxmesh->efectivo=nFacturado
                     nEfectivo:= 0
                     nTarjetas:= vtaxmesh->tarjeta
                  ELSEIF (vtaxmesh->efectivo+vtaxmesh->tarjeta)=nFacturado
                     nEfectivo:= 0
                     nTarjetas:= 0
                  ENDIF
               ENDIF
            ELSE
               nFacturado:= 0
               nTarjetas:= vtaxmesh->tarjeta
               nEfectivo:= vtaxmesh->efectivo
            ENDIF
         ELSE
            nFacturado:= 0
            nTarjetas:= vtaxmesh->tarjeta
            nEfectivo:= vtaxmesh->efectivo
         ENDIF
         nSaldoFactura:= IF(vtaxmesh->total==0,vtaxmesh->subtotal,vtaxmesh->total)-nFacturado
         /*
         AAdd( ::oBrwNotasDeVenta:aArrayData, ;
               { vtaxmesh->fecha,;
                 vtaxmesh->cuenta, ;
                 IF(vtaxmesh->total==0,vtaxmesh->subtotal,vtaxmesh->total), ;
                 nEfectivo, ;
                 nTarjetas, ;
                 vtaxmesh->tipo_tarjeta, ;
                 nFacturado, ;
                 nSaldoFactura," "," " } )
         */
         AAdd( ::oBrwNotasDeVenta:aArrayData, ;
               { vtaxmesh->fecha,;                                            // FECHA VENTA   1
                 vtaxmesh->cuenta, ;                                          // FOLIO VENTA   2
                 IF(vtaxmesh->total==0,vtaxmesh->subtotal,vtaxmesh->total), ; // TOTAL         3
                 nEfectivo, ;                                            // EFECTIVO      4
                 nTarjetas, ;                                             // TARJETA       5
                 vtaxmesh->tipo_tarjeta, ;                                    // TIPO TARJETA  6
                 0.00, ;                                                      // TRANSFERENCIA 7
                 nFacturado, ;                                                // FACTURADO     8
                 nSaldoFactura, ;                                           // SALDO FACTURA 9
                 " ", ;                                                       // MARCADO       10
                 " ",;                                                        // FOLIO FACTURA 11
                 0.00,;                                                       // TOTAL KILOS   12
                 0.00 } )                                                     // KILOS x FACTURAR 13
         IF ::oCbxIVAGlobal:nIndex==1
            nSubTotal+= nSaldoFactura
            nIVA:= 0
            nImporte+= nSaldoFactura
         ELSE
            nSubTotal+= nSaldoFactura / 1.16
            nIVA+= nSaldoFactura-nSubTotal
            nImporte+= nSaldoFactura
         ENDIF
         ::oNE_Facturado:Value+= nFacturado
         vtaxmesh->( DbSkip() )
       ENDDO
      ::oNE_SubTotalGlobal:Value+= nSubTotal
      ::oNE_IvaGlobal:Value+= nIVA
      ::oNE_TotalGlobal:Value+=nImporte
      ::oNE_SubTotalGlobal:Refresh()
      ::oNE_IvaGlobal:Refresh()
      ::oNE_TotalGlobal:Refresh()
      ::oBrwPropinas:Refresh(.T.)
      ::oBrwNotasDeVenta:Refresh(.T.)
      vtaxmesh->( DBCloseArea() )
  NEXT
  RETURN NIL

