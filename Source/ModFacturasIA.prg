/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModFacturasIA.prg
 * Descripción:
 * Autor:
 * Fecha: 26/05/2022
 */

#include "Xailer.ch"
#include "Metro.ch"

CLASS TFormFacturaIA FROM TDarkForm

   COMPONENT oBevel1
   COMPONENT oBtnCancelar
   COMPONENT oBtnAceptar
   COMPONENT oGroupBox1
   COMPONENT oBevel70
   COMPONENT oLabel131
   COMPONENT oLabel139
   COMPONENT oBevel71
   COMPONENT oBevel73
   COMPONENT oED_FormaDePago
   COMPONENT oNE_FormaDePago
   COMPONENT oBevel74
   COMPONENT oLabel154
   COMPONENT oED_RFC
   COMPONENT oNE_NombreCliente
   COMPONENT oLabel155
   COMPONENT oLabel156
   COMPONENT oBevel75
   COMPONENT oED_SubTotal
   COMPONENT oLabelEx1
   COMPONENT oNE_ClaveCliente
   COMPONENT oLabel157
   COMPONENT oBtnCheckBox
   COMPONENT oBevel76
   COMPONENT oRM_Iva
   COMPONENT oChkRandom
   COMPONENT oLabel158
   COMPONENT oED_TotalIVA
   COMPONENT oLabel159
   COMPONENT oED_TotalFactura
   COMPONENT oBevel72
   COMPONENT oED_FechaInicial
   COMPONENT oLabel153
   COMPONENT oED_FechaFinal
   COMPONENT oBtnBuscarFolio
   COMPONENT oBevel77
   COMPONENT oED_Folio
   COMPONENT oRM_Folios
   COMPONENT oBevel78
   COMPONENT oED_FechaFactura
   COMPONENT oLabel160
   COMPONENT oLabel132
   COMPONENT oBevel79
   COMPONENT oLabel161

   PROPERTY nSlide INIT aniCENTER

   METHOD CreateForm()
   METHOD ED_FormaDePagoBtnClick( oSender, Value )
   METHOD ED_FormaDePagoExit( oSender, oNextCtl )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ClaveRFCExit( oSender, oNextCtl )
   METHOD BtnCheckBoxClick( oSender )
   METHOD FormInitialize( oSender )
   METHOD BtnAceptarClick( oSender )
   METHOD ChkRandomChange( oSender )
   METHOD RM_IvaChange( oSender, nIndex, nOldIndex )
   METHOD FormShow( oSender )
   METHOD ED_SubTotalExit( oSender, oNextCtl )
   METHOD BtnBuscarFolioClick( oSender )
   METHOD RM_FoliosChange( oSender, nIndex, nOldIndex )

ENDCLASS

#include "ModFacturasIA.xfm"

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormFacturaIA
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
     ::oED_FormaDePago:Value:= oCata:cID_Codigo
     ::oNE_FormaDePago:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormFacturaIA
  LOCAL cValor,cSQLQuery

  IF ( oNextCtl == ::oED_Folio  ) .OR. ;
     ( oNextCtl == ::oRM_Folios    ) .OR. ;
     ( oNextCtl == ::oED_FechaInicial ) .OR. ;
     ( oNextCtl == ::oED_FechaFinal ) .OR. ;
     ( oNextCtl == ::oED_FormaDePago ) .OR. ;
     ( oNextCtl == ::oBtnBuscarFolio ) .OR. ;
     ( oNextCtl == ::oED_SubTotal ) .OR. ;
     ( oNextCtl == ::oRM_Iva ) .OR. ;
     ( oNextCtl == ::oBtnAceptar )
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
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFacturaIA

   // Judith1526   Tramite SAT 161000145412
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value:= AllTrim( ::oED_RFC:Value )
      ENDIF
      :oFolderClientes:nIndex:= 1
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::oNE_ClaveCliente:Value := :cID_Cliente
         ::oNE_NombreCliente:Value:= :cNOM_Cliente
         ::oED_RFC:SetFocus(.T.)
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ClaveRFCExit( oSender, oNextCtl ) CLASS TFormFacturaIA
  LOCAL cSQLQuery,cRFC,cChar,nLenRFC,nMes,nDia,oSQLClientes

  IF ( oNextCtl == ::oED_Folio  ) .OR. ;
     ( oNextCtl == ::oRM_Folios    ) .OR. ;
     ( oNextCtl == ::oED_FechaInicial ) .OR. ;
     ( oNextCtl == ::oED_FechaFinal ) .OR. ;
     ( oNextCtl == ::oED_FormaDePago ) .OR. ;
     ( oNextCtl == ::oBtnBuscarFolio ) .OR. ;
     ( oNextCtl == ::oED_SubTotal ) .OR. ;
     ( oNextCtl == ::oRM_Iva ) .OR. ;
     ( oNextCtl == ::oBtnAceptar )
     IF Empty(AllTrim( oSender:value ))
        oSender:SetFocus()
        RETURN .F.
     ENDIF
     nLenRFC:= Len( AllTrim(oSender:value) )
     cRFC   := AllTrim(oSender:value )
     DO CASE
        CASE cRFC == "XAXX010101000"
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
     oSQLClientes:= AppData:oMySQLMain:Query( cSQLQuery )
     oSQLClientes:nCursorLocation:= adUseClient
     oSQLClientes:nCursorType:= adOpenDynamic
     oSQLClientes:nLockType:= adLockOptimistic
     oSQLClientes:OPen()
     IF oSQLClientes:RecCount()==0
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
                ::oNE_ClaveCliente:Refresh()
                IF ::oNE_ClaveCliente:Value==NIL
                   oSQLClientes:= NIL
                   AvisoGrande("EL CLIENTE NO SE ENCUENTRA REGISTRADO!","Oregano-CFDI")
                   RETURN .F.
                ENDIF
                oSQLClientes:= NIL
                oSender:lFocused:= .F.
                oSender:Refresh()
                RETURN .T.
             ENDIF
          END WITH
     ELSE
        IF oSQLClientes:RecCount()==1
           oSender:SetFocus()
           oSender:lFocused:= .F.
           oSender:Refresh()
           oSQLClientes:= NIL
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
                   ::cID_Cliente := :cID_Cliente
                   ::oNE_ClaveCliente:Value:= :cID_Cliente
                   ::oNE_ClaveCliente:Refresh()
                   oSender:lFocused:= .F.
                   oSender:Refresh()
                   oSQLClientes:= NIL
                   RETURN .T.
                ENDIF
            END WITH
            oSQLClientes:= NIL
            RETURN .F.
        ENDIF
        oSender:SetFocus()
        RETURN .F.
     ENDIF
  ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnCheckBoxClick( oSender ) CLASS TFormFacturaIA
   LOCAL cSQLQuery,oSQLClientes,cRFC_Cliente,cID_Cliente

   oSender:lPushed := !oSender:lPushed
   IF oSender:lPushed
      ::oED_RFC:Value := "XAXX010101000"
      ::oED_RFC:Refresh()
      cSQLQuery := "SELECT nif FROM cat_clientes WHERE nif='XAXX010101000'"
      cRFC_Cliente:= AppData:oMySQLMain:QueryValue( cSQLQuery )
      IF cRFC_Cliente==NIL
         cSQLQuery := "SELECT * FROM cat_clientes WHERE '0'"
         oSQLClientes:= AppData:oMySQLMain:Query(cSQLQuery)
         oSQLClientes:nCursorLocation:= adUseClient
         oSQLClientes:nCursorType:= adOpenDynamic
         oSQLClientes:nLockType:= adLockOptimistic
         oSQLClientes:Open()
         oSQLClientes:AddNew()
         oSQLClientes:id_empresa:= AppData:cIdCompany
         oSQLClientes:id_cliente:= nLastClientes()
         oSQLClientes:nif:= "XAXX010101000"
         oSQLClientes:curp:= ""
         oSQLClientes:nombre_cliente:= "VENTAS AL PUBLICO EN GENERAL"
         oSQLClientes:domicilio:= ""
         oSQLClientes:no_interior:= ""
         oSQLClientes:no_exterior:= ""
         oSQLClientes:colonia:= ""
         oSQLClientes:cod_postal:= ""
         oSQLClientes:localidad:= ""
         oSQLClientes:municipio:= ""
         oSQLClientes:estado:= ""
         oSQLClientes:pais:= ""
         oSQLClientes:zona:= ""
         oSQLClientes:telefono1:= ""
         oSQLClientes:telefono2:= ""
         oSQLClientes:contacto:= ""
         oSQLClientes:referencia:= ""
         oSQLClientes:precio:= '1'
         oSQLClientes:email:= ""
         oSQLClientes:ultima_compra:= Date()
         oSQLClientes:ultimo_pedido:= Date()
         oSQLClientes:Update()
         ::oNE_ClaveCliente:Value:= oSQLClientes:id_cliente
         ::oNE_NombreCliente:Value:= oSQLClientes:nombre_cliente
         oSQLClientes:Close()
         oSQLClientes:= NIL
      ELSE
         cSQLQuery := "SELECT * FROM cat_clientes WHERE nif='XAXX010101000'"
         oSQLClientes:= AppData:oMySQLMain:Query(cSQLQuery)
         oSQLClientes:nCursorLocation:= adUseClient
         oSQLClientes:nCursorType:= adOpenDynamic
         oSQLClientes:nLockType:= adLockOptimistic
         oSQLClientes:Open()
         IF oSQLClientes:id_cliente==NIL
            oSQLClientes:Edit()
            oSQLClientes:id_cliente:= nLastClientes()
            oSQLClientes:Update()
         ENDIF
         ::oNE_ClaveCliente:Value:= oSQLClientes:id_cliente
         ::oNE_NombreCliente:Value:= oSQLClientes:nombre_cliente
         oSQLClientes:Close()
         oSQLClientes:= NIL
         ::oED_Folio:SetFocus(.T.)
      ENDIF
   ELSE
      ::oED_RFC:Value:= Space( 20 )
      ::oNE_NombreCliente:Value:= ""
      ::oNE_ClaveCliente:Value:= ""
   ENDIF
   ::oED_RFC:SetFocus(.T.)

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFacturaIA
   ::oRM_Folios:nIndex:= 0
   ::oED_FechaFactura:Value:= Date()
   ::oED_RFC:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormFacturaIA
   LOCAL nFolioFactura,nLastFolio,cSQLQuery,nTotalIVA,nPrecioIVA,nIVA,nLen,oSQLDetalle,nFolioFinal
   LOCAL oSQLHistorico,oSQLClientes,oSQLEmpresas,cConcepto,aFolios,aFacturas,nn,nSigue,nFolioInicial
   LOCAL cValor

   IF ::oED_SubTotal:Value==0 .AND. ::oED_TotalFactura:Value==0
      RETURN .F.
   ENDIF
   IF ::oED_Folio:Value==NIL .OR.  Empty(::oED_Folio:Value)
      RETURN .F.
   ENDIF
   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
               "id_formaspago='" + ::oED_FormaDePago:Value + "'"
   cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
   IF cValor==NIL
      AvisoGrande("No existe la forma de pago en el catalog del SAT" )
      RETURN .F.
   ENDIF
   Wait_On("Creando factura nueva.. un momento por favor")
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
                   "pais,uso_cfdi "        + ;          // 13
                   "FROM cat_clientes " + ;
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
                  "pais,uso_cfdi "        + ;          // 13
                  "FROM cat_clientes WHERE nif='" + AllTrim(::oED_RFC:Value) + "'"
   ENDIF
   oSQLClientes:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLClientes:nCursorLocation:= adUseClient
   oSQLClientes:nCursorType:= adOpenDynamic
   oSQLClientes:nLockType:= adLockOptimistic
   oSQLClientes:OPen()

   cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"

   oSQLEmpresas:= AppData:oMySQLMain:Query(cSQLQuery)
   oSQLEmpresas:nCursorLocation:= adUseClient
   oSQLEmpresas:nCursorType:= adOpenDynamic
   oSQLEmpresas:nLockType:= adLockOptimistic
   oSQLEmpresas:Open()

   ::oED_Folio:Value:= ""
   cSQLQuery:= "SELECT folio_factura FROM facturas_historico WHERE "+;
               "fecha_factura>='"+DToS(::oED_FechaInicial:Value)+"' AND "+;
               "fecha_factura<='"+DToS(::oED_FechaFinal:Value)+"' "+;
               "ORDER BY folio_factura"
   aFacturas:= AppData:oMySQLMain:QueryArray( cSQLQuery )
   nLen:= Len( aFacturas )
   FOR nn:=1 TO nLen
       IF !IsDigit( Left( aFacturas[nn,1], 1 ) )
          aFacturas[nn,1]:= Val( SubStr( aFacturas[nn,1], 2 ) )
       ELSE
          aFacturas[nn,1]:= Val( aFacturas[nn,1] )
       ENDIF
   NEXT
   nSigue:= aFacturas[1,1] - 1
   nFolioFinal:= aFacturas[nLen]
   FOR nn:= 1 TO nLen
       nFolioInicial:= aFacturas[nn,1]
       ++nSigue
       IF nFolioInicial != nSigue
          ::oED_Folio:Value:= nSigue
          EXIT
       ENDIF
   NEXT
   Wait_Off()
   IF Empty( ::oED_Folio:Value )
      AvisoGrande( "NO HAY CONSECUTIVOS BRINCADOS..")
      RETURN .F.
   ENDIF
   nFolioFinal:= nSigue
   cSQLQuery:= "SELECT * FROM facturas_historico WHERE '0'"
   oSQLHistorico:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLHistorico:nCursorLocation:= adUseClient
   oSQLHistorico:nCursorType:= adOpenDynamic
   oSQLHistorico:nLockType:= adLockOptimistic
   oSQLHistorico:OPen()

   oSQLHistorico:AddNew()
   IF !EMPTY(oSQLEmpresas:serie_factura)
      oSQLHistorico:folio_factura:= AllTrim(oSQLEmpresas:serie_factura)+StrZero(nFolioFinal,8)
   ELSE
      oSQLHistorico:folio_factura:= StrZero(nFolioFinal,8)
   ENDIF

   oSQLHistorico:ID_EMPRESA:= AppData:cIDCompany
   oSQLHistorico:FECHA_FACTURA:= ::oED_FechaFactura:Value
   oSQLHistorico:HORA_FACTURA:= IF( ::oED_FechaFactura:Value!=Date(),"23:59:45", Time() )
   oSQLHistorico:ID_CLIENTE := IF(::oNE_ClaveCliente:Value!=NIL .AND. ;
                                 !Empty(::oNE_ClaveCliente:Value), ::oNE_ClaveCliente:Value, "" )
   oSQLHistorico:RFC_CLIENTE:= ::oED_RFC:Value


   oSQLHistorico:estatus:= "P"
   oSQLHistorico:vigente:= "S"
   oSQLHistorico:send_email:= "N"
   oSQLHistorico:tipo_comprobante:= "I"
   oSQLHistorico:tipo_factura:= "Clientes"
   oSQLHistorico:tipo_cfdi:= "Normal"
   oSQLHistorico:tipo_consumo:= "Consumo"
   oSQLHistorico:factura_deldia:= ""
   oSQLHistorico:tipo_impuesto:= "002"
   oSQLHistorico:metodo_pago:= "PUE"
   oSQLHistorico:uso_cfdi:= "P01"
   oSQLHistorico:forma_pago:= ::oED_FormaDePago:Value
   oSQLHistorico:condiciones_pago:= "CONTADO"

   oSQLHistorico:serie:= IF( ( oSQLEmpresas:serie_factura!=NIL .AND. ;
                               !Empty(oSQLEmpresas:serie_factura) ), oSQLEmpresas:serie_factura, "" )

   oSQLHistorico:sumatoria:= ::oED_SubTotal:Value
   oSQLHistorico:iva:= ::oED_TotalIVA:Value
   oSQLHistorico:total:= ::oED_TotalFactura:Value
   oSQLHistorico:descuentos:= 0
   oSQLHistorico:isr_retenido:= 0
   oSQLHistorico:retener_isr:= 0

   oSQLHistorico:factura_deldia:=""
   IF oSQLClientes:RecCount()>0
      oSQLHistorico:nom_cliente:= oSQLClientes:nombre_cliente
      oSQLHistorico:dom_cliente:= oSQLClientes:domicilio
      oSQLHistorico:num_int_cliente:= ""
      oSQLHistorico:num_ext_cliente:= ""
      oSQLHistorico:col_cliente:= oSQLClientes:colonia
      oSQLHistorico:codpos_cliente:= oSQLClientes:cod_postal
      oSQLHistorico:loc_cliente:= oSQLClientes:localidad
      oSQLHistorico:mun_cliente:= oSQLClientes:municipio
      oSQLHistorico:edo_cliente:= oSQLClientes:estado
   ENDIF
   oSQLHistorico:Update()

   cSQLQuery:= "SELECT * FROM facturas_detalle WHERE '0'"
   oSQLDetalle:= AppData:oMySQLMain:Query( cSQLQuery )
   oSQLDetalle:nCursorLocation:= adUseClient
   oSQLDetalle:nCursorType:= adOpenDynamic
   oSQLDetalle:nLockType:= adLockOptimistic
   oSQLDetalle:OPen()

   oSQLDetalle:AddNew()
   oSQLDetalle:id_empresa:= AppData:cIDCompany

   IF !EMPTY(oSQLEmpresas:serie_factura)
      oSQLDetalle:folio_factura:= AllTrim(oSQLEmpresas:serie_factura)+StrZero(nFolioFinal,8)
   ELSE
      oSQLDetalle:folio_factura:= StrZero(nFolioFinal,8)
   ENDIF

   oSQLDetalle:fecha_factura:= ::oED_FechaFactura:Value
   oSQLDetalle:id_item:= "CONSU-00"
   oSQLDetalle:nom_item:= "CONSUMO DE ALIMENTOS"
   oSQLDetalle:unidad:= "NO APLICA"
   oSQLDetalle:unidad_sat:= "E48"
   oSQLDetalle:clave_sat:= "90101501"
   oSQLDetalle:tipo_iva:= IF(::oED_TotalIVA:Value>0,"IVA Incluido","Sin IVA")
   oSQLDetalle:cantidad:= 1

   oSQLDetalle:precio:= ::oED_SubTotal:value
   oSQLDetalle:precio_iva:= ::oED_SubTotal:value
   oSQLDetalle:precio_descto:= 0
   oSQLDetalle:descto1:= 0
   oSQLDetalle:descuento:= 0
   oSQLDetalle:subtotal:= ::oED_SubTotal:value
   oSQLDetalle:subtotal_descuentos:= 0
   oSQLDetalle:subtotal_coniva:= ::oED_SubTotal:value
   oSQLDetalle:iva_porciento:= 16
   oSQLDetalle:iva_importe:= ::oED_TotalIVA:Value
   oSQLDetalle:total:=  ::oED_TotalFactura:Value
   oSQLDetalle:matricula_alumno:= "Consumo"
   oSQLDetalle:Update()
   Wait_Off()
   ::Close()

RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkRandomChange( oSender ) CLASS TFormFacturaIA
   LOCAL nRandom

   IF oSender:lChecked
      nRandom:= HB_Random( 99, 201 )
      ::oED_SubTotal:Value:= nRandom
      ::oED_SubTotal:Cargo:= nRandom
   ELSE
      ::oED_SubTotal:Value:= 0.00
      ::oED_SubTotal:Cargo:= 0.00
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD RM_IvaChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaIA
   LOCAL nIVA,nSubTotal,nPrecioIVA,nTotalMasIVA

   IF nIndex== 1
      // nIVA:=  1 + ( 16 / 100 )
      nPrecioIVA:= ::oED_SubTotal:Value / 1.16
      nPrecioIVA:= Round( nPrecioIVA, 2 )

      ::oED_SubTotal:Value:= nPrecioIVA
      ::oED_TotalIVA:Value:= ::oED_SubTotal:Cargo - nPrecioIVA
      ::oED_TotalFactura:Value:= ::oED_SubTotal:Cargo
   ELSE
      ::oED_SubTotal:Value:= IF(::oED_SubTotal:Cargo!=NIL,::oED_SubTotal:Cargo,::oED_SubTotal:Value)
      ::oED_TotalIVA:Value:= 0.00
      ::oED_TotalFactura:Value:= IF(::oED_SubTotal:Cargo!=NIL,::oED_SubTotal:Cargo,::oED_SubTotal:Value)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormFacturaIA
   ::oRM_Iva:nIndex:= 0
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_SubTotalExit( oSender, oNextCtl ) CLASS TFormFacturaIA
   oSender:cargo:= oSender:value
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBuscarFolioClick( oSender ) CLASS TFormFacturaIA
  LOCAL cSQLQuery,oSQLEmpresas,nFolioFactura,nLastFolio,oSQLClientes,nLen,aFolios,aLastFolios
  LOCAL aFacturas,nFolioInicial,nFolioFinal,nFolio,nSigue,nn

  IF ::oRM_Folios:nIndex==1
     Wait_On("Buscando folios brincados o sin uso..")
     ::oED_Folio:Value:= ""
     cSQLQuery:= "SELECT folio_factura FROM facturas_historico WHERE "+;
                 "fecha_factura>='"+DToS(::oED_FechaInicial:Value)+"' AND "+;
                 "fecha_factura<='"+DToS(::oED_FechaFinal:Value)+"' "+;
                 "ORDER BY folio_factura"
     aFacturas:= AppData:oMySQLMain:QueryArray( cSQLQuery )
     nLen:= Len( aFacturas )
     FOR nn:=1 TO nLen
         IF !IsDigit( Left( aFacturas[nn,1], 1 ) )
            aFacturas[nn,1]:= Val( SubStr( aFacturas[nn,1], 2 ) )
         ELSE
            aFacturas[nn,1]:= Val( aFacturas[nn,1] )
         ENDIF
     NEXT
     nSigue:= aFacturas[1,1] - 1
     nFolioFinal:= aFacturas[nLen]
     FOR nn:= 1 TO nLen
         nFolioInicial:= aFacturas[nn,1]
         ++nSigue
         IF nFolioInicial != nSigue
            ::oED_Folio:Value:= nSigue
            EXIT
         ENDIF
     NEXT
     Wait_Off()
     IF Empty( ::oED_Folio:Value )
        AvisoGrande( "NO HAY CONSECUTIVOS BRINCADOS..")
     ENDIF
  ELSEIF ::oRM_Folios:nIndex==2
     Wait_On("Buscando ultimo folio consecutivo..")
     cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
     oSQLEmpresas:= AppData:oMySQLMain:Query( cSQLQuery )
     oSQLEmpresas:nCursorLocation:= adUseClient
     oSQLEmpresas:nCursorType:= adOpenDynamic
     oSQLEmpresas:nLockType:= adLockOptimistic
     oSQLEmpresas:OPen()
     oSQLEmpresas:refresh()
     nFolioFactura:= oSQLEmpresas:FOL_FACTURAS + 1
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
     Wait_Off()
     ::oED_Folio:Value:= nFolioFactura
  ELSE
     AvisoGrande("ES NECESARIO QUE SELECCIONE COMO QUIERE GENERAR EL FOLIO..")
     RETURN .F.
  ENDIF
  ::oED_FormaDePago:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD RM_FoliosChange( oSender, nIndex, nOldIndex ) CLASS TFormFacturaIA

   IF nIndex == 1
      ::oED_FechaInicial:Value:= BoM( Date() )
      ::oED_FechaFinal:Value:= Date()
   ELSE
      ::oED_FechaInicial:Value:= CTOD( "" )
      ::oED_FechaFinal:Value:= CTOD( "" )
   ENDIF
   ::oED_FechaInicial:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
