/*
 * Proyecto: CFDI_OREGANO
 * Fichero: Mod_ReciboHonorarios.prg
 * Descripción:
 * Autor:
 * Fecha: 20/05/2025
 */

#include "Xailer.ch"

CLASS TFormHonorarios FROM TForm

   COMPONENT oBevel81
   COMPONENT oLabel93
   COMPONENT oLabel94
   COMPONENT oLabel147
   COMPONENT oLabel96
   COMPONENT oLabel366
   COMPONENT oLabel97
   COMPONENT oLabel98
   COMPONENT oLabel148
   COMPONENT oLabel149
   COMPONENT oLabel365
   COMPONENT oLabel144
   COMPONENT oLabel364
   COMPONENT oBevel12
   COMPONENT oBtnCancelBudget
   COMPONENT oBtnOkBudget
   COMPONENT oBevel15
   COMPONENT oBevel76
   COMPONENT oLabel315
   COMPONENT oLabel153
   COMPONENT oLabel316
   COMPONENT oLabel155
   COMPONENT oCbxClaveSAT
   COMPONENT oED_Concepto
   COMPONENT oBevel77
   COMPONENT oED_UnidadSat
   COMPONENT oNE_NombreUnidad
   COMPONENT oBevel78
   COMPONENT oTotalRenta
   COMPONENT oBtnCalcularRecibo
   COMPONENT oBV_Totales
   COMPONENT oBevel8
   COMPONENT oLabel82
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
   COMPONENT oBevel82
   COMPONENT oNE_FolioFactura
   COMPONENT oBevel84
   COMPONENT oED_FechaFactura
   COMPONENT oNE_HoraFactura
   COMPONENT oCbxTipoComprobante
   COMPONENT oBevel86
   COMPONENT oED_RFC
   COMPONENT oNE_RazonSocial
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
   COMPONENT oBevel85
   COMPONENT oLB_IVA
   COMPONENT oED_IVA
   COMPONENT oLabel151
   COMPONENT oIVA_Retenido
   COMPONENT oLabel152
   COMPONENT oISR_Retenido
   COMPONENT oLB_CondicionPago
   COMPONENT oBtnCalculadora
   COMPONENT oNE_ClaveCliente
   COMPONENT oNE_PrecioCliente

   METHOD CreateForm()
   METHOD BtnOkBudgetClick( oSender )
   METHOD CbxClaveSATExit( oSender, oNextCtl )
   METHOD ED_UnidadSatBtnClick( oSender, Value )
   METHOD ED_UnidadSatExit( oSender, oNextCtl )
   METHOD BtnCalcularReciboClick( oSender )
   METHOD BtnCalcularReciboExit( oSender, oNextCtl )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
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
   METHOD ISR_RetenidoExit( oSender, oNextCtl )
   METHOD BtnCalculadoraClick( oSender )

ENDCLASS

#include "Mod_ReciboHonorarios.xfm"

//------------------------------------------------------------------------------
METHOD BtnOkBudgetClick( oSender ) CLASS TFormHonorarios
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
   IF ::oParent:oSQLFActuras:lOnAppend()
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
      ::oParent:oSQLFActuras:id_empresa:= AppData:cIDCompany
      IF !EMPTY(::oSQLEmpresas:serie_factura)
         ::oParent:oSQLFActuras:folio_factura:= AllTrim(::oSQLEmpresas:serie_factura)+;
                                         StrZero(nFolioFactura,8)
      ELSE
         ::oParent:oSQLFActuras:folio_factura:= "B"+StrZero(nFolioFactura,8)
      ENDIF
      ::oParent:oSQLFActuras:tipo_cfdi:= "Budget"
      ::oParent:oSQLFActuras:estatus:= "P"
      ::oParent:oSQLFActuras:send_email:= "N"
      ::oParent:oSQLFActuras:vigente:= "S"
      ::oParent:oSQLFActuras:fecha_venta:= Date()

      // ::oParent:oSQLFActuras:fecha_factura:= ::oED_FechaFactura:Value
      // ::oParent:oSQLFActuras:fecha_factura:= ::oED_FechaFactura:Value
      ::oParent:oSQLFActuras:hora_factura:= Time()
      ::oParent:oSQLFActuras:id_cliente := ::oNE_ClaveCliente:Value
      ::oParent:oSQLFActuras:rfc_cliente:= ::oED_RFC:Value
      ::oParent:oSQLFActuras:retener_isr:= ::oTotal_ISR:Value
      ::oParent:oSQLFActuras:retener_iva:= ::oTotal_IVA:Value
      ::oParent:oSQLFActuras:sumatoria:= ::oSumatoria:Value
      ::oParent:oSQLFActuras:iva:= ::oED_ImporteIVA:Value
      ::oParent:oSQLFActuras:total:= ::oTotal:Value
      /*
      IF ::oParent:oSQLFActuras:FieldExist("concepto_arrendamiento")
         ::oParent:oSQLFActuras:concepto_arrendamiento:= ::oED_Concepto:Value
      ELSE
         ::oParent:oSQLFActuras:notas:= ::oED_Concepto:Value
      ENDIF
      ::oParent:oSQLFActuras:cuenta_predial:= ::oED_CuentaPredial:Value
      ::oParent:oSQLFActuras:unidad_sat:= ::oED_UnidadSAT:Value
      */
      ::oParent:oSQLFActuras:clave_sat:= cClaveSAT
      IF ::oED_IVA:Value > 0
         ::oParent:oSQLFActuras:tipo_impuesto:= "002"
         ::oParent:oSQLFActuras:iva_poRciento:= ::oED_IVA:Value
      ENDIF
      IF ::oSQLClientes:RecCount()>0
         ::oParent:oSQLFActuras:nom_cliente := ::oSQLClientes:nombre_cliente
         ::oParent:oSQLFActuras:dom_cliente := ::oSQLClientes:domicilio
         ::oParent:oSQLFActuras:num_int_cliente := ""
         ::oParent:oSQLFActuras:num_ext_cliente := ""
         ::oParent:oSQLFActuras:col_cliente := ::oSQLClientes:colonia
         ::oParent:oSQLFActuras:codpos_cliente := ::oSQLClientes:cod_postal
         ::oParent:oSQLFActuras:loc_cliente := ::oSQLClientes:localidad
         ::oParent:oSQLFActuras:mun_cliente := ::oSQLClientes:municipio
         ::oParent:oSQLFActuras:edo_cliente := ::oSQLClientes:estado
      ENDIF
      ::oParent:oSQLFActuras:Update()
   ELSE
      cClaveSAT:= SubStr( ::oCbxClaveSAT:cText, 2, 8 )
      // ::oParent:oSQLFActuras:fecha_factura:= ::oED_FechaFactura:Value
      ::oParent:oSQLFActuras:fecha_factura:= ::oED_FechaFactura:Value
      ::oParent:oSQLFActuras:hora_factura:= Time()
      ::oParent:oSQLFActuras:id_cliente := ::oNE_ClaveCliente:Value
      ::oParent:oSQLFActuras:rfc_cliente:= ::oED_RFC:Value
      ::oParent:oSQLFActuras:retener_isr:= ::oTotal_ISR:Value
      ::oParent:oSQLFActuras:retener_iva:= ::oTotal_IVA:Value
      ::oParent:oSQLFActuras:sumatoria:= ::oSumatoria:Value
      ::oParent:oSQLFActuras:iva:= ::oED_ImporteIVA:Value
      ::oParent:oSQLFActuras:total:= ::oTotal:Value
      IF ::oParent:oSQLFActuras:FieldExist("concepto_arrendamiento")
         ::oParent:oSQLFActuras:concepto_arrendamiento:= ::oED_Concepto:Value
      ELSE
         ::oParent:oSQLFActuras:notas:= ::oED_Concepto:Value
      ENDIF
      ::oParent:oSQLFActuras:cuenta_predial:= ::oED_CuentaPredial:Value
      ::oParent:oSQLFActuras:unidad_sat:= ::oED_UnidadSAT:Value
      ::oParent:oSQLFActuras:clave_sat:= cClaveSAT
      ::oParent:oSQLFActuras:Update()
   ENDIF
   Wait_Off()
   IF ::oFolderPage2:lEnabled
      ::oFolderPage2:lEnabled := .F.
      IF ::oParent:oSQLFActuras:lOnAppend() .OR. ::oParent:oSQLFActuras:lOnEdit()
         ::oParent:oSQLFActuras:Cancel()
      ENDIF
      ::oTabCtrl:nIndex := 1
   ENDIF
   IF !::oToolBar:lEnabled
      ::oToolBar:lEnabled := .T.
   ENDIF
   ::oParent:oSQLFActuras:Refresh()
   ::oBrwFacturas:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------

METHOD CbxClaveSATExit( oSender, oNextCtl ) CLASS TFormHonorarios
   IF oSender:value=="85121600"
      ::oED_CuentaPredial:lEnabled:= .F.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormHonorarios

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

METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormHonorarios
  LOCAL cSQLQuery,cUnidad

  IF !EMPTY( Alltrim(oSender:value) )
     IF oNextCtl == ::oBtnCancelBudget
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

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnCalcularReciboClick( oSender ) CLASS TFormHonorarios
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

METHOD BtnCalcularReciboExit( oSender, oNextCtl ) CLASS TFormHonorarios
  ::oBtnOkBudget:SetFocus(.t.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormHonorarios

   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::oNE_ClaveCliente:Value := :cID_Cliente
         ::oNE_PrecioCliente:Value := :cPrecioVenta
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------

METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormHonorarios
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

METHOD ED_MetodoDePagoBtnClick( oSender, Value ) CLASS TFormHonorarios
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

METHOD ED_MetodoDePagoExit( oSender, oNextCtl ) CLASS TFormHonorarios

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
     AvisoGrande("No existe el metódo de pago en el catalog del SAT" )
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormHonorarios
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

METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormHonorarios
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
     AvisoGrande("No existe la forma de pago en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_FormaDePago:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_TipoDeImpuestoBtnClick( oSender, Value ) CLASS TFormHonorarios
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

METHOD ED_TipoDeImpuestoExit( oSender, oNextCtl ) CLASS TFormHonorarios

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
     AvisoGrande("No existe el tipo de impuresto en el catalog del SAT" )
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormHonorarios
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
     AvisoGrande("No existe el USO de CFDI en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_UsoCFDI:Value:= oSQLUsoCFDI:nombre_usocfdi

RETURN .T.

//------------------------------------------------------------------------------

METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormHonorarios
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

METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormHonorarios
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

METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormHonorarios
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
     AvisoGrande("No existe el REGIMEN en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_RegimenReceptor:Value:= cRegimen

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CondicionPagoBtnClick( oSender, Value ) CLASS TFormHonorarios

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

//------------------------------------------------------------------------------
METHOD ISR_RetenidoExit( oSender, oNextCtl ) CLASS TFormHonorarios
  ::oED_Concepto:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCalculadoraClick( oSender ) CLASS TFormHonorarios

   WITH OBJECT TFormCaculator():New( Self )
      :ShowModal()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
