/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModCrearFacturaDeli.prg
 * Descripción:
 * Autor:
 * Fecha: 25/06/2023
 */

#include "Xailer.ch"

CLASS TFormDeliRappi FROM TDarkForm

   COMPONENT oGroupBoxMod1
   COMPONENT oBevel1
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oBevel2
   COMPONENT oBevel3
   COMPONENT oLabel3
   COMPONENT oBevel4
   COMPONENT oEDM_RfcDeli
   COMPONENT oNE_RazonSocial
   COMPONENT oBevel5
   COMPONENT oED_Concepto
   COMPONENT oMemo_Concepto
   COMPONENT oLabel4
   COMPONENT oBevel6
   COMPONENT oEDM_Fecha1
   COMPONENT oLabel5
   COMPONENT oLabel6
   COMPONENT oEDM_Importe
   COMPONENT oBtnOkPartida
   COMPONENT oBtnUndoPartida
   COMPONENT oGB_Aceptar
   COMPONENT oGB_Cancelar
   COMPONENT oLabel7
   COMPONENT oNE_ClaveCliente
   COMPONENT oSQLClientes
   COMPONENT oSQLItems
   COMPONENT oLabel8
   COMPONENT oNE_UnidadSAT
   COMPONENT oLabel9
   COMPONENT oNE_ClaveSAT
   COMPONENT oBrwModFacturas
   COMPONENT oLabel10
   COMPONENT oEDM_FechaFactura
   COMPONENT oBtnAddPago
   COMPONENT oLabel11
   COMPONENT oNE_FolioFactura
   COMPONENT oME_Totales
   COMPONENT oBrwModFacturasColumn3
   COMPONENT oBtnDelPago
   COMPONENT oLabel12
   COMPONENT oEDM_Fecha2

   PROPERTY nSlide INIT aniCENTER

   METHOD CreateForm()
   METHOD GB_AceptarDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD EDM_RfcDeliBtnClick( oSender, nX, nY )
   METHOD EDM_RfcDeliExit( oSender, oNextCtl )
   METHOD ED_ConceptoBtnClick( oSender, nX, nY )
   METHOD ED_ConceptoExit( oSender, oNextCtl )
   METHOD FormShow( oSender )
   METHOD EDM_FechaFacturaExit( oSender, oNextCtl )
   METHOD BtnOkPartidaClick( oSender )
   METHOD GB_AceptarClick( oSender )
   METHOD BtnAddPagoClick( oSender )
   METHOD BrwModFacturasCheckState( oSender )
   METHOD BtnDelPagoClick( oSender )
   METHOD CalculaTotal()

ENDCLASS

#include "ModCrearFacturaDeli.xfm"

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormDeliRappi
   LOCAL oSQLEmpresa,cSQLQuery

   ::oGB_Aceptar:lEnabled:= .F.
   ::oBtnOkPartida:lEnabled:= .F.
   ::oBtnUndoPartida:lEnabled:= .F.
   ::oEDM_FechaPago:lEnabled:= .F.
   ::oEDM_Importe:lEnabled:= .F.
   ::oEDM_FechaFactura:Value:= Date()

   cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
   oSQLEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
   oSQLEmpresa:nCursorLocation:= adUseClient
   oSQLEmpresa:nCursorType    := adOpenDynamic
   oSQLEmpresa:nLockType      := adLock
   oSQLEmpresa:Open()

   ::oNE_FolioFactura:Value:= oSQLEmpresa:FOL_FACTURAS + 1

   oSQLEmpresa:= NIL

RETURN Nil

//------------------------------------------------------------------------------
METHOD GB_AceptarDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormDeliRappi
   MsgStop( "UN SOLO CLICK o UN <ENTER> ES SUFICIENTE..", "CUAL ES LA PRISA..")
RETURN Nil

//------------------------------------------------------------------------------
METHOD EDM_RfcDeliBtnClick( oSender, nX, nY ) CLASS TFormDeliRappi

   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value:= AllTrim( oSender:Value )
      ENDIF
      :oFolderClientes:nIndex:= 1
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::oNE_ClaveCliente:Value := :cID_Cliente
         ::oNE_RazonSocial:Value:= :cNOM_Cliente
      ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD EDM_RfcDeliExit( oSender, oNextCtl ) CLASS TFormDeliRappi
  LOCAL cSQLQuery,cRFC,cChar,nLenRFC,nMes,nDia

  IF ( oNextCtl == ::oED_Concepto ) .OR. ;
     ( oNextCtl == ::oEDM_FechaFactura ) .OR. ;
     ( oNextCtl == ::oEDM_FechaPago ) .OR. ;
     ( oNextCtl == ::oEDM_Importe )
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
                        MsgStop( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        oSender:SetFocus()
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 7, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                MsgStop( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 7, 2 ) )
                oSender:SetFocus()
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 9, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                MsgStop( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 9, 2 ) )
                oSender:SetFocus()
                RETURN .F.
             ENDIF
       CASE nLenRFC == 12
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 4
                    IF !HB_IsChar( cChar )
                        MsgStop( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        oSender:SetFocus()
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 6, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                MsgStop( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 6, 2 ) )
                oSender:SetFocus()
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 8, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                MsgStop( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 8, 2 ) )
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
             IF !Empty( AllTrim(::oEDM_RfcDeli:Value) )
                :oEditBuscar:Value:= AllTrim(::oEDM_RfcDeli:Value)
             ENDIF
             :lClienteSIA:= .F.
             :lVieneDeSIA:= .F.
             :oFolderPage1:lEnabled:= .T.
             :oFolderClientes:nIndex:= 1
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::oNE_ClaveCliente:Value := :cID_Cliente
                ::oNE_RazonSocial:Value:= :cNOM_Cliente
                IF Empty(::oED_RegimenPagos:Value)
                   ::oED_RegimenPagos:Value:= :cID_Regimen
                ENDIF
                cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                            "nif='"  + oSender:value + "' AND "+;
                            "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
                WITH OBJECT ::oSQLClientes
                   :oDataSource:= AppData:oMySQLMain
                   :cSelect:= cSQLQuery
                   :Close()
                   :lOpen := .T.
                END WITH
                oSender:lFocused:= .F.
                oSender:Refresh()
                IF ::oSQLClientes:RecCount()>0
                    ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                    ::oNE_RazonSocial:Value:= :cNOM_Cliente
                ENDIF
                ::oED_Concepto:Cargo:=""
                RETURN .T.
             ENDIF
          END WITH
     ELSE
        IF ::oSQLClientes:RecCount()==1
           oSender:SetFocus()
           oSender:lFocused:= .F.
           oSender:Refresh()
           ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
           ::oNE_RazonSocial:Value:= ::oSQLClientes:nombre_cliente
           ::oED_Concepto:Cargo:=""
           RETURN .T.
        ELSE
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oEDM_RfcDeli:Value) )
                   :oEditBuscar:Value:= AllTrim(::oEDM_RfcDeli:Value)
                ENDIF
                :lClienteSIA:= .F.
                :lVieneDeSIA:= .F.
                :oFolderPage1:lEnabled:= .T.
                :oFolderClientes:nIndex:= 1
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::oNE_ClaveCliente:Value := :cID_Cliente
                   ::oNE_RazonSocial:Value:= :cNOM_Cliente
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
                   oSender:lFocused:= .F.
                   oSender:Refresh()
                   IF ::oSQLClientes:RecCount()>0
                       ::oNE_ClaveCliente:Value:= ::oSQLClientes:id_cliente
                       ::oNE_RazonSocial:Value:= :cNOM_Cliente
                   ENDIF
                   ::oED_Concepto:Cargo:=""
                   RETURN .T.
                ENDIF
            END WITH
            RETURN .F.
        ENDIF //
        oSender:SetFocus()
        RETURN .F.
      ENDIF
  ENDIF
  ::oED_Concepto:Cargo:=""

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_ConceptoBtnClick( oSender, nX, nY ) CLASS TFormDeliRappi
   LOCAL cSQLQuery,cTipoSoftware

   WITH OBJECT TFormHlpArticulos():New()
        :oFP_Unidades:lEnabled:= .F.
        :oFP_Sat:lEnabled:= .F.
        :oFP_Unidades:lEnabled:= .F.
        :oFolderItems:nIndex:= 1
        :cInterfaz:= "OGA"
        cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
                    "id_empresa='" + AppData:cIDCompany + "'"
        cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )
        IF cTipoSoftware=="OT"
           :cInterfaz:= "OGT"
        ENDIF
        IF !Empty( oSender:Value )
           :oEditBuscar:= AllTrim(oSender:Value)
        ENDIF
        :ShowModal()
        IF :nModalResult = mrOK
           oSender:Value:= PadR(:cID_item,20)
           ::oED_NombreItem:Value:= :cNOM_Item
           ::oED_CostoItem:Value:= :nPU_Item
           ::oED_Unidad:Value:= IF( Empty(:cUNI_Item),"NO APLICA",:cUNI_Item)
        ENDIF
   END WITH
   oSender:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ConceptoExit( oSender, oNextCtl ) CLASS TFormDeliRappi
  LOCAL oWait, cID_Item, oSQLItems, cSQLQuery, nFieldPos,cMedida,aUnidades
  LOCAL cTipoSoftware

  IF !EMPTY( Alltrim(oSender:value) )
      IF oNextCtl == ::oEDM_FechaPago .OR. ;
         oNextCtl == ::oEDM_Importe
         RETURN NIL
      ENDIF
      Wait_On("Buscando coincidencias de conceptos..","Conexión")
      MYSQL_PING( AppData:oMySQLMain:Handle )
      oSender:value:= AllTrim(Upper( oSender:value ))
      cSQLQuery:= "SELECT * FROM cat_articulos WHERE "+;
                  "id_item='" + AllTrim(oSender:value) + "'"
      WITH OBJECT ::oSQLItems
           :Close()
           :oDataSource:= AppData:oMySqlMain
           :cSelect:= cSQLQuery
           :lOpen:= .T.
      END
      Wait_Off()
      IF ::oSQLItems:RecCount()== 0
         WITH OBJECT TFormHlpArticulos():New()
              :oFP_Unidades:lEnabled:= .F.
              :oFP_Sat:lEnabled:= .F.
              :oFP_Unidades:lEnabled:= .F.
              :oFolderItems:nIndex:= 1
              IF !Empty( oSender:Value )
                 :oEditBuscar:Value:= AllTrim(oSender:Value)
              ENDIF
              :cInterfaz:= "OGT"
              :ShowModal()
              IF :nModalResult = mrOK
                 oSender:Value:= PadR( :cID_Item ,20)
                 ::oMemo_Concepto:Value:= :cNOM_Item
                 ::oED_Concepto:Cargo:= :cNOM_Item
              ENDIF
         END WITH
         oSender:SetFocus(.T.)
         RETURN .F.
      ENDIF
      Wait_Off()
      cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
                  "id_unidad='"+::oSQLItems:unidad_sat+ "'"
      aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
      ::oMemo_Concepto:value:= ::oSQLItems:nombre_item
      ::oED_Concepto:Cargo  := ::oSQLItems:nombre_item
      ::oNE_UnidadSAT:Value := ::oSQLItems:unidad_sat
      ::oNE_ClaveSAT:Value  := ::oSQLItems:clave_sat
  ENDIF
  ::oBtnAddPago:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD EDM_FechaFacturaExit( oSender, oNextCtl ) CLASS TFormDeliRappi
   LOCAL dFecha,cDia,cMes,cAnio

   DEFAULT dFecha TO oSender:value

   IF ValType( dFecha ) == 'C'
      dFecha:= CtoD( dFecha )
   ENDIF
   cDia := Ltrim( Str( day(dFecha) ) ) + "-"
   cMes := UPPER( CMonth( dFecha )) + "-"
   cAnio:= ltrim(str(year(dFecha)))

   ::oMemo_Concepto:Value:= ::oED_Concepto:Cargo + " CORRESPONDIENTE AL " +cDia+cMes+cAnio

   ::oBtnOkPartida:lEnabled:= .T.
   ::oBtnUndoPartida:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkPartidaClick( oSender ) CLASS TFormDeliRappi
   LOCAL nImporteIVA,nImporte,nSubTotal,nRec

   nSubTotal:= ::oEDM_Importe:Value / 1.16
   nImporteIVA:= ::oEDM_Importe:Value - nSubTotal

   WITH OBJECT ::oBrwModFacturas
        AAdd( :aArrayData, { DToC(::oEDM_FechaPago:Value),;
                             ::oMemo_Concepto:Value, ;
                             nSubTotal, ;
                             nImporteIVA, ;
                             ::oEDM_Importe:Value} )
   END WITH
  ::oBrwModFacturas:Refresh()

  ::oME_Totales:Value:= 0
  FOR nRec:= 1 TO ::oBrwModFacturas:nLen
      ::oME_Totales:Value+= ::oBrwModFacturas:aArrayData[nRec,5]
  NEXT

  ::oEDM_FechaPago:Value:= CTOD( "" )
  ::oEDM_Importe:Value:= 0

  ::oBtnOkPartida:lEnabled:= .F.
  ::oBtnUndoPartida:lEnabled:= .F.
  ::oEDM_FechaPago:lEnabled:= .F.
  ::oEDM_Importe:lEnabled:= .F.

  ::oBrwModFacturas:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD GB_AceptarClick( oSender ) CLASS TFormDeliRappi
  LOCAL nFolCompra,nSubTotal,nImpTotal,nImpAuxi,nDescto1,nDescto2,nDescuentos,nNumCuenta
  LOCAL cNumCompra,nCostoReal,nFolioFactura,cSQLQuery,aItem,nIVA,oSQLEmpresa,aLastFolios
  LOCAL nFolio,nLen,aFolios,nLastFolio,nImporte,nPrecioIVA,nTotalIVA,nRec,oSQLFacturas
  LOCAL oSQLDetalle

   Wait_On("Creando y Grabando Factura DELI..", "Oregano, Software")
   MYSQL_PING( AppData:oMySQLMain:Handle )
   cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
   oSQLEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
   oSQLEmpresa:nCursorLocation:= adUseClient
   oSQLEmpresa:nCursorType    := adOpenDynamic
   oSQLEmpresa:nLockType      := adLock
   oSQLEmpresa:Open()

   nFolioFactura:= oSQLEmpresa:FOL_FACTURAS + 1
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

   oSQLEmpresa:Edit()
   oSQLEmpresa:FOL_FACTURAS:= nFolioFactura
   oSQLEmpresa:Update()

   IF !EMPTY(oSQLEmpresa:serie_factura)
      ::oNE_FolioFactura:Value:= AllTrim(oSQLEmpresa:serie_factura)+;
                                      StrZero(nFolioFactura,8)
   ELSE
      ::oNE_FolioFactura:Value:= StrZero(nFolioFactura,8)
   ENDIF
   cSQLQuery:= "SELECT * FROM facturas_historico WHERE '0'"

   oSQLFacturas:= AppData:oMySQLMain:Query(cSQLQuery)
   oSQLFacturas:nCursorLocation:= adUseClient
   oSQLFacturas:nCursorType    := adOpenDynamic
   oSQLFacturas:nLockType      := adLock
   oSQLFacturas:Open()

   oSQLFacturas:AddNew()
   oSQLFacturas:id_empresa:= AppData:cIDCompany
   oSQLFacturas:folio_factura:= ::oNE_FolioFactura:Value
   oSQLFacturas:fecha_factura:= ::oEDM_FechaFactura:Value
   oSQLFacturas:hora_factura:= Time()
   oSQLFacturas:id_cliente := ::oSQLClientes:id_cliente
   oSQLFacturas:rfc_cliente:= ::oEDM_RfcDeli:Value

   oSQLFacturas:tipo_comprobante:='I'
   oSQLFacturas:forma_pago      := '03'
   oSQLFacturas:metodo_pago     := 'PUE'
   oSQLFacturas:tipo_impuesto   := '002'
   oSQLFacturas:uso_cfdi        := 'G03'
   oSQLFacturas:regimen_receptor:= '601'

   oSQLFacturas:tipo_consumo:= "Consumo"
   oSQLFacturas:condiciones_pago := "CONTADO"
   oSQLFacturas:tipo_cfdi   := "Normal"
   oSQLFacturas:estatus     := "P"
   oSQLFacturas:send_email  := "N"
   oSQLFacturas:vigente     := "S"
   oSQLFacturas:tipo_factura:= "Clientes"
   oSQLFacturas:periocidad  := ''
   oSQLFacturas:numero_anio := Year( Date() )
   oSQLFacturas:numero_mes  := ''
   oSQLFacturas:tipo_cfdi   := 'Normal'
   oSQLFacturas:fecha_venta :=  Date()
   oSQLFacturas:folio_venta :=  0
   oSQLFacturas:total_venta :=  0
   oSQLFacturas:clave_caja  :=  GetComputerName()
   oSQLFacturas:anticipo_concepto:= ""

   oSQLFacturas:nom_cliente:= ::oSQLClientes:nombre_cliente
   oSQLFacturas:dom_cliente:= ::oSQLClientes:domicilio
   oSQLFacturas:num_int_cliente:= ""
   oSQLFacturas:num_ext_cliente:= ""
   oSQLFacturas:col_cliente:= ::oSQLClientes:colonia
   oSQLFacturas:codpos_cliente:= ::oSQLClientes:cod_postal
   oSQLFacturas:loc_cliente:= ::oSQLClientes:localidad
   oSQLFacturas:mun_cliente:= ::oSQLClientes:municipio
   oSQLFacturas:edo_cliente:= ::oSQLClientes:estado
   oSQLFacturas:Update()

   ::oParent:oParent:oSQLHistorico:Refresh()

   cSQLQuery:= "SELECT * FROM facturas_detalle WHERE "+;
               "id_empresa='"    + AppData:cIDCompany + "' AND " + ;
               "fecha_factura='" + DToS(::oEDM_FechaFactura:Value) + "' AND "+;
               "folio_factura='" + ::oNE_FolioFactura:Value + "' ORDER BY id_empresa,folio_factura"

   oSQLDetalle:= AppData:oMySQLMain:Query(cSQLQuery)
   oSQLDetalle:nCursorLocation:= adUseClient
   oSQLDetalle:nCursorType    := adOpenDynamic
   oSQLDetalle:nLockType      := adLock
   oSQLDetalle:Open()

   FOR nRec:= 1 TO ::oBrwModFacturas:nLen

      oSQLDetalle:AddNew()
      oSQLDetalle:ID_EMPRESA   := AppData:cIDCompany
      oSQLDetalle:FOLIO_FACTURA:= ::oNE_FolioFactura:Value
      oSQLDetalle:FECHA_FACTURA:= ::oEDM_FechaFactura:Value

      oSQLDetalle:id_item   := ::oED_Concepto:Value
      oSQLDetalle:nom_item  := ::oBrwModFacturas:aArrayData[nRec,2]
      oSQLDetalle:unidad    := "SERVICIO"
      oSQLDetalle:unidad_sat:= ::oNE_UnidadSAT:Value
      oSQLDetalle:clave_sat := ::oNE_ClaveSAT:Value
      oSQLDetalle:tipo_iva  := "IVA Incluido"
      oSQLDetalle:habitacion:= ""

      oSQLDetalle:cantidad  := 1

      oSQLDetalle:precio      := ::oBrwModFacturas:aArrayData[nRec,3]
      oSQLDetalle:precio_iva  := ::oBrwModFacturas:aArrayData[nRec,3]
      oSQLDetalle:precio_descto:= 0
      oSQLDetalle:descto1     := 0
      oSQLDetalle:descuento   := 0
      oSQLDetalle:subtotal    := ::oBrwModFacturas:aArrayData[nRec,5]
      oSQLDetalle:subtotal_descuentos:= 0
      oSQLDetalle:subtotal_coniva:= ::oBrwModFacturas:aArrayData[nRec,3]
      oSQLDetalle:iva_porciento:= 0.16
      oSQLDetalle:iva_importe  := ::oBrwModFacturas:aArrayData[nRec,4]
      oSQLDetalle:total        := ::oBrwModFacturas:aArrayData[nRec,5]
      oSQLDetalle:retener_isr  := 0
      oSQLDetalle:isr_retenido := 0

      oSQLDetalle:Update()

   NEXT

   ::CalculaTotal( .T. )

   Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddPagoClick( oSender ) CLASS TFormDeliRappi

  ::oEDM_FechaPago:lEnabled:= .T.
  ::oEDM_Importe:lEnabled:= .T.

  ::oEDM_FechaPago:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwModFacturasCheckState( oSender ) CLASS TFormDeliRappi

   IF ::oBrwModFacturas:nLen>0
      IF !::oGB_Aceptar:lEnabled
         ::oGB_Aceptar:lEnabled:= .T.
      ENDIF
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelPagoClick( oSender ) CLASS TFormDeliRappi
  LOCAL nRec

  ::oBrwModFacturas:Delete()
  ::oME_Totales:Value:= 0
  FOR nRec:= 1 TO ::oBrwModFacturas:nLen
      ::oME_Totales:Value+= ::oBrwModFacturas:aArrayData[nRec,5]
  NEXT

RETURN Nil

//------------------------------------------------------------------------------
METHOD CalculaTotal() CLASS TFormDeliRappi
   LOCAL nRec,cSQLQuery

   ::oParent:oParent:oSQLDetalle:Refresh()

   ::oParent:oParent:oNE_Sumatoria:Value   := 0
   ::oParent:oParent:oNE_ImporteIVA:Value  := 0
   ::oParent:oParent:oNE_TotalGeneral:Value := 0
   ::oParent:oParent:oNE_ImporteISR:Value:= 0
   ::oParent:oParent:oNE_TotalGeneral:Value:= 0
   ::oParent:oParent:oNE_SubTotal:Value:= 0


   FOR nRec:= 1 TO ::oBrwModFacturas:nLen
       ::oParent:oParent:oNE_Sumatoria:Value   += ::oBrwModFacturas:aArrayData[nRec,3]
       ::oParent:oParent:oNE_ImporteIVA:Value  += ::oBrwModFacturas:aArrayData[nRec,4]
       ::oParent:oParent:oNE_TotalGeneral:Value+= ::oBrwModFacturas:aArrayData[nRec,5]
   NEXT

   TEXT INTO cSQLQuery
      UPDATE facturas_historico SET
             sumatoria=?, iva=?, total=?, descuentos=?, isr_retenido=?, retener_isr=?
             WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
   ENDTEXT
   cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                           AllTrim(Str(::oParent:oParent:oNE_Sumatoria:Value)), ;
                           AllTrim(Str(::oParent:oParent:oNE_ImporteIVA:Value)), ;
                           AllTrim(Str(::oParent:oParent:oNE_TotalGeneral:Value)), ;
                           '0', ;
                           '0', ;
                           '0',;
                           ::oNE_FolioFactura:value, ;
                           DToS(::oEDM_FechaFactura:Value), ;
                           AppData:cIDCompany )
   AppData:oMySQLMain:Execute( cSQLQuery )

   ::oParent:oParent:oSQLHistorico:Refresh()

RETURN NIL

//------------------------------------------------------------------------------
