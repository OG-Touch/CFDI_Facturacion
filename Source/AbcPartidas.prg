/*
 * Proyecto: FacturaCFDI
 * Fichero: AbcPartidas.prg
 * Descripción:
 * Autor:
 * Fecha: 01/06/14
 */

#include "Xailer.ch"

CLASS TFormPartidas FROM TForm

   COMPONENT oBevel2
   COMPONENT oBtnSave
   COMPONENT oBtnCancel
   COMPONENT oBevel4
   COMPONENT oLabel7
   COMPONENT oBV_Items
   COMPONENT oED_NombreItem
   COMPONENT oBevel5
   COMPONENT oLabel20
   COMPONENT oLabel163
   COMPONENT oLabel26
   COMPONENT oLabel22
   COMPONENT oLabel159
   COMPONENT oLabel160
   COMPONENT oBevel6
   COMPONENT oED_IdItem
   COMPONENT oBevel7
   COMPONENT oED_CantidadItem
   COMPONENT oLabel155
   COMPONENT oED_Unidad
   COMPONENT oBevel8
   COMPONENT oED_UnidadSat
   COMPONENT oNE_NombreUnidad
   COMPONENT oED_ClaveSAT
   COMPONENT oBevel9
   COMPONENT oED_CostoItem
   COMPONENT oLabel23
   COMPONENT oED_DesctoItem
   COMPONENT oLabel161
   COMPONENT oED_PrecioDescto
   COMPONENT oBevel10
   COMPONENT oCbxTipoIvaPartida
   COMPONENT oBevel11
   COMPONENT oED_PrecioIVA
   COMPONENT oLabel162
   COMPONENT oED_ImportePartida
   COMPONENT oLabel154

   DATA oSQLEmpresas, oSQLFacturas, oSQLDetalle, oNE_Cliente, oNE_RFC
   DATA nCaptura, nIVA_Empresa, oNE_PUCliente, lAddEdit

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnSaveClick( oSender )
   METHOD BtnCancelClick( oSender )
   METHOD FormShow( oSender )
   METHOD ED_IdItemExit( oSender, oNextCtl )
   METHOD ED_IdItemKeyDown( oSender, nKey, nFlags )
   METHOD ED_IdItemBtnClick( oSender, Value )
   METHOD ED_CantidadItemExit( oSender, oNextCtl )
   METHOD ED_UnidadSatBtnClick( oSender, Value )
   METHOD ED_UnidadSatExit( oSender, oNextCtl )
   METHOD ED_CostoItemExit( oSender, oNextCtl )
   METHOD ED_DesctoItemExit( oSender, oNextCtl )
   METHOD CbxTipoIvaExit( oSender, oNextCtl )

ENDCLASS

#include "AbcPartidas.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormPartidas
   LOCAL aArticulos, aRec, cSQLQuery, cRFC
              // 937 1391227
   WITH OBJECT ::oCbxUnidad
        :aItems:= { "NO APLICA", ;
                    "KILO", ;
                    "GRAMO", ;
                    "METRO LINEAL", ;
                    "METRO CUADRADO", ;
                    "METRO CÚBICO",;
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
                    "BOTELLA" }
   END WITH
   WITH OBJECT ::oCbxTipoIVA
        :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
   END WITH
   ::nCaptura:= 0
   ::oED_Cantidad:Value:= 1
   ::oED_Precio:Value  := 0.00
   ::oED_PorCienDescto:Value:= 0.00
   ::oNE_ImpDescto:Value:= 0.00
   ::oNE_PrecioDescuento:Value:= 0.00
   ::oNE_PrecioIVA:Value:= 0.00
   ::oNE_TotalPartida:Value:= 0.00
   IF ::lAddEdit
      ::oED_Clave:SetFocus()
   ELSE
      ::oED_Clave:lEnabled:= .F.
      ::oED_Nombre:SetFocus()
   ENDIF
   IF ::oSQLEmpresas:TIPO_EMPRESA=="Restaurantes"
      ::oED_Clave:Value:= "CONSU-00"
      ::oED_Clave:OnExit( ::oED_Clave, ::oED_Nombre )
      ::nIVA_Empresa:= 0
      ::oCbxTipoIVA:nIndex:= 1
      ::oED_PorCienDescto:lEnabled:= .F.
      ::oED_Precio:SetFocus()
   ELSE
      ::oED_Clave:SetFocus()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveClick( oSender ) CLASS TFormPartidas
  LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, oEmpresa
  LOCAL nSubTotal, aLastFolios, nFolio, nLen, aFolios, nLastFolio,nImporte

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
  IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:Cancel()
  ENDIF
  cSQLQuery:= "SELECT * FROM cat_productos_sat "+ ;
               "WHERE id_producto='" + ::oED_Clave:value + "'"
  aItem:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  IF ( aItem == NIL ) .OR. ( Len( aItem ) = 0 )
     Wait_Off()
     AvisoGrande("Artículo NO existe en la tabla... por favor verifique")
     RETURN .F.
  ENDIF
  IF !Empty( AllTrim(::oNE_Cliente) )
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
                 "WHERE nif='" + ::oNE_RFC + "' AND "   + ;
                 "id_cliente='"+ AllTrim(::oNE_Cliente) + "'"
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
                 "precio FROM cat_clientes WHERE nif='" + AllTrim(::oNE_RFC) + "'"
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

   IF ::oED_Precio:Value == 0
      ::oED_Precio:SetFocus()
   ENDIF
   IF ::oED_Cantidad:Value == 0
      ::oED_Cantidad:SetFocus()
   ENDIF
   IF ::nCaptura == 0
      IF ::oSQLFacturas:lOnAppend()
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

         ::oSQLFacturas:ID_CLIENTE := ::oNE_Cliente
         ::oSQLFacturas:RFC_CLIENTE:= ::oNE_RFC
         ::oSQLFacturas:FOLIO_FACTURA:= StrZero(nFolioFactura,8)

         IF aClientes != NIL
            IF Len(aClientes) > 0
               ::oSQLFacturas:nom_cliente:= aClientes[1, 3]
               ::oSQLFacturas:dom_cliente:= aClientes[1, 4]
               ::oSQLFacturas:num_int_cliente:= aClientes[1, 5]
               ::oSQLFacturas:num_ext_cliente:= aClientes[1, 6]
               ::oSQLFacturas:col_cliente:= aClientes[1, 7]
               ::oSQLFacturas:codpos_cliente:= aClientes[1, 8]
               ::oSQLFacturas:loc_cliente:= aClientes[1, 9]
               ::oSQLFacturas:mun_cliente:= aClientes[1,10]
               ::oSQLFacturas:edo_cliente:= aClientes[1,11]
            ENDIF
         ENDIF
         ::oSQLFacturas:Update()
      ENDIF
      WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                      "FROM facturas_detalle AS detalle " + ;
                      "LEFT JOIN cat_productos_sat AS items ON detalle.id_item = items.id_item " + ;
                      "WHERE detalle.id_empresa='"  + ::oSQLFacturas:id_empresa + "' " + ;
                      "AND detalle.folio_factura='" + ::oSQLFacturas:folio_factura + "' ORDER BY id_empresa,folio_factura"
           IF :lOpen
              :Close()
           ENDIF
           IF !:lOpen
              :lOpen:= .T.
              IF !:lOpen
                 Wait_Off()
                 AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                          :cLastError, "Error de conexion.." )
                 RETURN NIL
              ENDIF
           ENDIF
      END WITH
   ENDIF
   IF ::lAddEdit
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa   := ::oSQLFacturas:id_empresa
      ::oSQLDetalle:folio_factura:= ::oSQLFacturas:folio_factura
      ::oSQLDetalle:fecha_factura:= ::oSQLFacturas:fecha_factura
   ELSE
      ::oSQLDetalle:Edit()
   ENDIF
   IF ::oNE_TotalPartida:Value=0
      IF ::oCbxTipoIVA:nIndex == 1
         nIVA:=  1 + ( ::nIVA_Empresa / 100 )
         nImporte:= ::oED_Precio:Value / nIVA
         ::oNE_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIVA:nIndex == 2
         nIVA:=  ::oED_Precio:Value * ( ::nIVA_Empresa / 100 )
         nImporte:= ::oED_Precio:Value + nIVA
         ::oNE_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIVA:nIndex == 3
         ::oNE_PrecioIVA:Value:= ::oED_Precio:Value
      ENDIF
   ENDIF
   ::oSQLDetalle:id_item   := ::oED_Clave:Value
   ::oSQLDetalle:nom_item  := ::oED_Nombre:Value
   ::oSQLDetalle:unidad    := ::oCbxUnidad:cText
   ::oSQLDetalle:tipo_iva  := ::oCbxTipoIVA:cText
   ::oSQLDetalle:cantidad  := ::oED_Cantidad:Value
   ::oSQLDetalle:precio    := ::oED_Precio:Value
   ::oSQLDetalle:precio_iva:= ::oNE_PrecioIVA:Value
   ::oSQLDetalle:precio_descto:= ::oNE_PrecioDescuento:Value
   ::oSQLDetalle:descto1   := ::oED_PorCienDescto:Value
   ::oSQLDetalle:descuento := ::oNE_ImpDescto:Value

   IF ::oNE_PrecioDescuento:Value > 0
      nSubTotal:= ::oED_Cantidad:Value * ::oNE_PrecioDescuento:Value
      ::oSQLDetalle:subtotal:= nSubTotal
   ELSE
      nSubTotal:= ::oED_Cantidad:Value * ::oED_Precio:Value
      ::oSQLDetalle:subtotal:= nSubTotal
   ENDIF

   IF ::oCbxTipoIVA:cText == "IVA Incluido"
      nIVA:=  ::oED_Precio:Value - ::oNE_PrecioIVA:Value
      ::oSQLDetalle:iva_importe:= nIVA * ::oED_Cantidad:Value
      ::oSQLDetalle:total:= ::oNE_PrecioIVA:Value * ::oED_Cantidad:Value
      ::oSQLDetalle:subtotal_coniva:= ::oNE_PrecioIVA:Value * ::oED_Cantidad:Value
   ELSEIF ::oCbxTipoIVA:cText == "Mas IVA"
      nIVA:=  ::oED_Precio:Value * ( ::nIVA_Empresa / 100 )
      ::oSQLDetalle:iva_importe:= nIVA * ::oED_Cantidad:Value
      ::oSQLDetalle:total:= ::oED_Precio:Value * ::oED_Cantidad:Value
      ::oSQLDetalle:subtotal_coniva:= ::oNE_PrecioIVA:Value * ::oED_Cantidad:Value

   ELSEIF ::oCbxTipoIVA:cText == "Sin IVA"
      ::oSQLDetalle:iva_importe:= 0
      ::oSQLDetalle:total:= ::oED_Precio:Value * ::oED_Cantidad:Value
      ::oSQLDetalle:subtotal_coniva:= ::oED_Precio:Value * ::oED_Cantidad:Value
   ENDIF
   ::oSQLDetalle:Update()
  Wait_Off()

   ::nCaptura:= ::nCaptura + 1

   ::oED_Clave:Value:= Space(15)
   ::oED_Nombre:Value:= Space(100)

   ::oED_Cantidad:Value:= 1
   ::oED_Precio:Value:= 0.00
   ::oED_PorCienDescto:Value:= 0.00

   ::oNE_ImpDescto:Value:= 0.00
   ::oNE_PrecioDescuento:Value:= 0.00
   ::oNE_PrecioIVA:Value:= 0.00
   ::oNE_TotalPartida:Value:= 0.00

   ::oED_Clave:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelClick( oSender ) CLASS TFormPartidas

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormPartidas
   ::oCbxTipoIVA:nIndex:= 1
   ::oBtnSave:lEnabled:= .F.
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemExit( oSender, oNextCtl ) CLASS TFormPartidas
  LOCAL oWait, cID_Item, oSQLItems, cSQLQuery, nFieldPos,cMedida,aUnidades

  IF !EMPTY( Alltrim(oSender:value) )
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_DesctoItem .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_NombreItem
      ELSE
         IF oNextCtl == ::oGB_Cancelar
            RETURN NIL
         ENDIF
         ::oBtnUndoPartida:Click()
         oNextCtl:SetFocus()
         RETURN NIL
      ENDIF
      Wait_On("Buscando coincidencias de conceptos..","Conexión")
      oSender:value:= AllTrim(Upper( oSender:value ))
      cSQLQuery:= "SELECT * FROM cat_articulos WHERE "+;
                  "id_item='" + AllTrim(oSender:value) + "'"
      WITH OBJECT ::oSQLItems
           :Close()
           :cSelect:= cSQLQuery
           :lOpen:= .T.
      END
      Wait_Off()
      IF ::oSQLItems:RecCount()== 0
         WITH OBJECT TFormHlpArticulos():New()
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
                 ::oED_NombreItem:Value:= :cNOM_Item
                 ::oED_CostoItem:Value:= :nPU_Item
              ENDIF
              :Close()
         END WITH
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
      IF ValType(aUnidades)="A"
         IF Len( aUnidades ) > 0
            ::oNE_NombreUnidad:Value:= aUnidades[1,1]
            ::oED_UnidadSat:cTooltipTitle:=aUnidades[1,1]
            ::oED_UnidadSat:cTooltip:=aUnidades[1,2]
         ENDIF
      ENDIF
  ELSE
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_DesctoItem .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_NombreItem
         AvisoGrande( "ES NECESARIO CAPTURAR UN CODIGO DE CONCEPTO...")
         RETURN .F.
     ENDIF
  ENDIF

RETURN .T.

//------------------------------------------------------------------------------

METHOD ED_IdItemKeyDown( oSender, nKey, nFlags ) CLASS TFormPartidas
  IF nKey == VK_ESCAPE
     ::oBtnUndoPartida:Click()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemBtnClick( oSender, Value ) CLASS TFormPartidas

   WITH OBJECT TFormHlpArticulos():New()
        :oFP_Unidades:lEnabled:= .F.
        :oFP_Sat:lEnabled:= .F.
        :oFP_Unidades:lEnabled:= .F.
        // :oFP_SIA:lEnabled:= .F.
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
        ENDIF
        :Close()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CantidadItemExit( oSender, oNextCtl ) CLASS TFormPartidas
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte

   nTotal:= oSender:value * ::oED_CostoItem:Value
   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oCbxTipoIvaPartida:nIndex == 1
            nIVA:=  1 + ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
            nIVA:=  ::oED_PrecioDescto:Value * ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value + nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
            ::oED_PrecioIVA:Value:= ::oED_PrecioDescto:Value
         ENDIF
      ENDIF
   ELSE
      ::oED_PrecioDescto:Value:= 0
      IF ::oCbxTipoIvaPartida:nIndex == 1
         nIVA:=  1 + ( ::oED_IVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIVA
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
         nIVA:=  ::oED_CostoItem:Value * ( ::oED_IVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value + nIVA
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
         ::oED_PrecioIVA:Value:= ::oED_CostoItem:Value
      ENDIF
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormPartidas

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
METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormPartidas
  LOCAL cSQLQuery,cUnidad

  IF !EMPTY( Alltrim(oSender:value) )
     IF oNextCtl == ::oGB_Cancelar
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
METHOD ED_CostoItemExit( oSender, oNextCtl ) CLASS TFormPartidas
   LOCAL nImpDescto,nPrecioDescto,nIva,nImporte

   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  oSender:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= oSender:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oCbxTipoIvaPartida:nIndex == 2
            nIva:=  1 + ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIva
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
            nIva:=  ::oED_PrecioDescto:Value * ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value + nIva
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
            ::oED_PrecioIVA:Value:= ::oED_PrecioDescto:Value
         ENDIF
      ENDIF
   ELSE
      ::oED_PrecioDescto:Value:= 0
      IF ::oCbxTipoIvaPartida:nIndex == 1
         nIva:=  1 + ( ::oED_IVA:Value / 100 )
         nImporte:= oSender:Value / nIva
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
         nIva:=  oSender:Value * ( ::oED_IVA:Value / 100 )
         nImporte:= oSender:Value + nIva
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
         ::oED_PrecioIVA:Value:= ::oED_CostoItem:Value
      ENDIF
      ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_DesctoItemExit( oSender, oNextCtl ) CLASS TFormPartidas
   ::oED_PrecioDescto:Value:=  (oSender:value/100) * ::oED_CostoItem:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoIvaExit( oSender, oNextCtl ) CLASS TFormPartidas
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte

   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
        IF oSender:nIndex == 1
            nIVA:=  1 + ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF oSender:nIndex == 2
            nIVA:=  ::oED_PrecioDescto:Value * ( ::oED_IVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value + nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF oSender:nIndex == 3
            ::oED_PrecioIVA:Value:= ::oED_PrecioDescto:Value
         ENDIF
         ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
      ENDIF
   ELSE
      ::oED_PrecioDescto:Value:= 0
      nImporte:= 0
      IF oSender:nIndex == 1
         nIVA:=  1 + ( ::oED_IVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIVA
      ELSEIF oSender:nIndex == 2
         nIVA:=  ::oED_CostoItem:Value * ( ::oED_IVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value + nIVA
      ELSEIF oSender:nIndex == 3
         nImporte:= ::oED_CostoItem:Value
      ENDIF
      ::oED_PrecioIVA:Value:= nImporte
      ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
