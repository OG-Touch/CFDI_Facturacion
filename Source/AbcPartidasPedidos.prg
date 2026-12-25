/*
 * Proyecto: FacturaCFDI
 * Fichero: AbcPartidasPedidos.prg
 * Descripción:
 * Autor:
 * Fecha: 01/06/14
 */

#include "Xailer.ch"

CLASS TFormPartidasPedidos FROM TForm

   COMPONENT oBevel2
   COMPONENT oBtnSave
   COMPONENT oBtnCancel
   COMPONENT oBevel4
   COMPONENT oLabel7
   COMPONENT oGroupBox1
   COMPONENT oLabel8
   COMPONENT oLabel9
   COMPONENT oLabel10
   COMPONENT oLabel11
   COMPONENT oLabel12
   COMPONENT oED_Clave
   COMPONENT oED_Cantidad
   COMPONENT oED_Precio
   COMPONENT oED_PorCienDescto
   COMPONENT oNE_ImpDescto
   COMPONENT oED_Nombre
   COMPONENT oLabel15
   COMPONENT oNE_TotalPartida
   COMPONENT oCbxUnidad
   COMPONENT oLabel16
   COMPONENT oBtnDescripcion
   COMPONENT oLabel17
   COMPONENT oCbxTipoIVA
   COMPONENT oLabel18
   COMPONENT oNE_PrecioIVA
   COMPONENT oLabel19
   COMPONENT oNE_PrecioDescuento
   COMPONENT oLabel20
   COMPONENT oLabel21
   COMPONENT oLabel22
   COMPONENT oLabel23
   COMPONENT oLabel24
   COMPONENT oLabel25
   COMPONENT oBtnNext

   DATA oSQLEmpresas, oSQLPedidos, oSQLDetalle, oNE_Cliente, oNE_RFC
   DATA nCaptura, nIVA_Empresa, oNE_PUCliente, lAddEdit

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnSaveClick( oSender )
   METHOD BtnCancelClick( oSender )
   METHOD ED_ClaveBtnClick( oSender, Value )
   METHOD ED_ClaveExit( oSender, oNextCtl )
   METHOD ED_CantidadExit( oSender, oNextCtl )
   METHOD ED_PorCienDesctoExit( oSender, oNextCtl )
   METHOD CbxTipoIVAChange( oSender, nIndex, nOldIndex )
   METHOD CbxTipoIVAExit( oSender, oNextCtl )
   METHOD BtnNextClick( oSender )

ENDCLASS

#include "AbcPartidasPedidos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormPartidasPedidos
   LOCAL aArticulos, aRec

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
        :aItems:= { "IVA Incluido", "Sin IVA" }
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
   ::nIVA_Empresa:= 0

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveClick( oSender ) CLASS TFormPartidasPedidos
   LOCAL nFolioPedido, cSQLQuery, aItem, aClientes, nIVA, oEmpresa
   LOCAL nSubTotal, aLastFolios, nFolio

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
   cSQLQuery:= "SELECT id_producto,nombre_producto FROM cat_productos_sat "+ ;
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
                  "precio FROM cat_clientes WHERE nif='" + ::oNE_RFC + "'"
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
   oEmpresa:Open()
   Wait_Off()
   IF ::oED_Precio:Value == 0
      ::oED_Precio:SetFocus()
   ENDIF
   IF ::oED_Cantidad:Value == 0
      ::oED_Cantidad:SetFocus()
   ENDIF
   IF ::nCaptura == 0
      IF ::oSQLPedidos:lOnAppend()
         ::oSQLEmpresas:refresh()
         nFolioPedido:= ::oSQLEmpresas:FOL_PEDIDOS + 1
         ::oSQLEmpresas:Edit()
         ::oSQLEmpresas:FOL_PEDIDOS:= nFolioPedido
         ::oSQLEmpresas:Update()

         cSQLQuery:= "SELECT id_empresa,max(folio_pedido) FROM mov_pedidos "+;
                     "GROUP BY id_empresa"
         aLastFolios:= AppData:oMySQLMain:QueryArray( cSQLQuery )
         FOR nFolio:= 1 TO Len(aLastFolios)
             IF aLastFolios[nFolio,2] == AppData:cIDCompany
                nFolioPedido:= aLastFolios[nFolio,2]
             ENDIF
         NEXT
         ::oSQLPedidos:ID_CLIENTE := ::oNE_Cliente
         ::oSQLPedidos:RFC_CLIENTE:= ::oNE_RFC
         ::oSQLPedidos:FOLIO_PEDIDO:= StrZero(nFolioPedido,8)
         ::oSQLPedidos:Update()
      ENDIF
      IF aClientes != NIL
         IF Len(aClientes) > 0
            IF !::oSQLPedidos:lOnEdit()
               ::oSQLPedidos:Edit()
            ENDIF
            ::oSQLPedidos:nom_cliente:= aClientes[1, 3]
            ::oSQLPedidos:dom_cliente:= aClientes[1, 4]
            ::oSQLPedidos:num_int_cliente:= aClientes[1, 5]
            ::oSQLPedidos:num_ext_cliente:= aClientes[1, 6]
            ::oSQLPedidos:col_cliente:= aClientes[1, 7]
            ::oSQLPedidos:codpos_cliente:= aClientes[1, 8]
            ::oSQLPedidos:loc_cliente:= aClientes[1, 9]
            ::oSQLPedidos:mun_cliente:= aClientes[1,10]
            ::oSQLPedidos:edo_cliente:= aClientes[1,11]
            IF ::oSQLPedidos:lOnEdit()
               ::oSQLPedidos:UpDate()
            ENDIF
         ENDIF
      ENDIF
      WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                      "FROM det_pedidos AS detalle " + ;
                      "LEFT JOIN cat_productos_sat AS items ON detalle.id_item = items.id_item " + ;
                      "WHERE detalle.id_empresa='"  + ::oSQLPedidos:id_empresa + "' " + ;
                      "AND detalle.folio_pedido='" + ::oSQLPedidos:folio_pedido + "' ORDER BY id_empresa,folio_pedido"
           IF :lOpen
              :Close()
           ENDIF
           IF !:lOpen
              :lOpen:= .T.
              IF !:lOpen
                 Wait_Off()
                 AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Pedidos"+ HB_EOL() + ;
                          :cLastError, "Error de conexion.." )
                 RETURN NIL
              ENDIF
           ENDIF
      END WITH
   ENDIF
   IF ::lAddEdit
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= ::oSQLPedidos:id_empresa
      ::oSQLDetalle:folio_pedido:= ::oSQLPedidos:folio_pedido
      ::oSQLDetalle:fecha_pedido:= ::oSQLPedidos:fecha_pedido
   ELSE
      ::oSQLDetalle:Edit()
   ENDIF
   IF ::oCbxTipoIVA:cText == "IVA Incluido"
      nIVA:= ::oNE_PrecioIVA:Value * 0.16
   ELSE
      nIVA:= 0
   ENDIF
   ::oSQLDetalle:id_item   := ::oED_Clave:Value
   ::oSQLDetalle:nom_item  := ::oED_Nombre:Value
   ::oSQLDetalle:unidad    := ::oCbxUnidad:cText
   ::oSQLDetalle:tipo_iva  := ::oCbxTipoIVA:cText
   ::oSQLDetalle:cantidad  := ::oED_Cantidad:Value
   ::oSQLDetalle:precio    := ::oNE_PrecioIVA:Value
   ::oSQLDetalle:precio_iva:= ::oNE_PrecioIVA:Value
   ::oSQLDetalle:precio_descto:= ::oNE_PrecioDescuento:Value
   ::oSQLDetalle:descto1   := ::oED_PorCienDescto:Value
   ::oSQLDetalle:descuento := ::oNE_ImpDescto:Value

   IF ::oNE_PrecioDescuento:Value > 0
      nSubTotal:= ::oED_Cantidad:Value * ::oNE_PrecioDescuento:Value
      ::oSQLDetalle:subtotal:= nSubTotal
   ELSE
      nSubTotal:= ::oED_Cantidad:Value * ::oNE_PrecioIVA:Value
      ::oSQLDetalle:subtotal:= nSubTotal
   ENDIF

   IF ::oCbxTipoIVA:cText == "IVA Incluido"
      ::oSQLDetalle:iva_importe:= nIVA
      ::oSQLDetalle:total:= nSubTotal + nIVA
   ELSE
      ::oSQLDetalle:iva_importe:= 0.00
      ::oSQLDetalle:total:= nSubTotal
   ENDIF

   ::oSQLDetalle:Update()
   ::nCaptura:= ::nCaptura + 1

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelClick( oSender ) CLASS TFormPartidasPedidos

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ClaveBtnClick( oSender, Value ) CLASS TFormPartidasPedidos

  WITH OBJECT TFormHlpArticulos():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_item
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ClaveExit( oSender, oNextCtl ) CLASS TFormPartidasPedidos
  LOCAL cSQLQuery, aItem, oSQLItems

  oSender:Value:= PadR( AllTrim(::oED_Clave:Value), 20 )
                 //      1      2           3       4        5       6      7       8           9      10
  cSQLQuery:= "SELECT * FROM cat_productos_sat WHERE id_item='" + oSender:Value + "'"
  oSQLItems:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLItems:Open()

  IF ( oSQLItems == NIL ) .OR. ( oSQLItems:RecCount() = 0 )
     AvisoGrande("Artículo: " + AllTrim(oSender:Value) + " NO existe en la tabla... por favor verifique")
     RETURN .F.
  ENDIF
  DO CASE
     CASE ::oNE_PUCliente == "0"
          ::oED_Precio:Value:= oSQLItems:PRECIO1
     CASE ::oNE_PUCliente == "1"
          ::oED_Precio:Value:= oSQLItems:PRECIO1
     CASE ::oNE_PUCliente == "2"
          ::oED_Precio:Value:= oSQLItems:PRECIO2
     CASE ::oNE_PUCliente == "3"
          ::oED_Precio:Value:= oSQLItems:PRECIO3
     CASE ::oNE_PUCliente == "4"
          ::oED_Precio:Value:= oSQLItems:PRECIO4
     OTHER
          ::oED_Precio:Value:= oSQLItems:PRECIO0
  ENDCASE
  ::oED_Nombre:Value:= oSQLItems:nombre_item
  IF oSQLItems:unidad = NIL
     IF oSQLItems:uni_entrada = NIL
        ::oCbxUnidad:cText:="NO APLICA"
     ELSE
        ::oCbxUnidad:cText:= oSQLItems:uni_entrada
     ENDIF
  ELSE
     IF Empty(oSQLItems:unidad)
        ::oCbxUnidad:cText:= oSQLItems:uni_entrada
     ELSE
        ::oCbxUnidad:cText:= oSQLItems:unidad
     ENDIF
  ENDIF
  IF oSQLItems:tiene_iva = NIL
     ::oCbxTipoIVA:cText:= "Sin IVA"
  ELSE
     IF oSQLItems:tiene_iva
        ::oCbxTipoIVA:cText:= "IVA Incluido"
     ELSE
        ::oCbxTipoIVA:cText:= "Sin IVA"
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CantidadExit( oSender, oNextCtl ) CLASS TFormPartidasPedidos
   LOCAL nImporte

   IF ::oED_PorCienDescto:Value > 0
      nImporte:= ::oNE_PrecioIVA:Value * ( ::oED_PorCienDescto:Value / 100 )
      ::oNE_ImpDescto:Value:= nImporte
      ::oNE_PrecioDescuento:Value:= ::oNE_PrecioIVA:Value - ::oNE_ImpDescto:Value
      nImporte:= ::oED_Cantidad:Value * ::oNE_PrecioDescuento:Value
      ::oNE_TotalPartida:Value:= nImporte
   ELSE
      ::oNE_ImpDescto:Value:= 0.00
   ENDIF

   ::oNE_TotalPartida:Value:= Round(oSender:value * ::oNE_PrecioIVA:Value,3)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_PorCienDesctoExit( oSender, oNextCtl ) CLASS TFormPartidasPedidos
   LOCAL nImporte

   IF ::oED_PorCienDescto:Value > 0
      nImporte:= ::oNE_PrecioIVA:Value * ( ::oED_PorCienDescto:Value / 100 )
      ::oNE_ImpDescto:Value:= nImporte
      ::oNE_PrecioDescuento:Value:= ::oNE_PrecioIVA:Value - ::oNE_ImpDescto:Value
      nImporte:= ::oED_Cantidad:Value * ::oNE_PrecioDescuento:Value
      ::oNE_TotalPartida:Value:= nImporte
   ELSE
      ::oNE_ImpDescto:Value:= 0.00
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoIVAChange( oSender, nIndex, nOldIndex ) CLASS TFormPartidasPedidos
   LOCAL nImporte, nIVA

   IF oSender:nIndex == 1
      nIVA:=  1 + ( ::nIVA_Empresa / 100 )
      nImporte:= ::oED_Precio:Value / nIVA
      ::oNE_PrecioIVA:Value:= nImporte
   ELSEIF oSender:nIndex == 2
      ::oNE_PrecioIVA:Value:= ::oED_Precio:Value
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoIVAExit( oSender, oNextCtl ) CLASS TFormPartidasPedidos
   LOCAL nImporte, nIVA

   IF oSender:cText == "IVA Incluido"
      nIVA:=  1 + ( ::nIVA_Empresa / 100 )
      nImporte:= ::oED_Precio:Value / nIVA
      ::oNE_PrecioIVA:Value:= nImporte
   ELSE
      ::oNE_PrecioIVA:Value:= ::oED_Precio:Value
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNextClick( oSender ) CLASS TFormPartidasPedidos
   LOCAL nFolioPedido, cSQLQuery, aItem, aClientes, nIVA, oEmpresa
   LOCAL nSubTotal, aLastFolios, nLen, aFolios

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
   cSQLQuery:= "SELECT id_item,nombre_item,precio0,precio1,precio2,precio3,precio4,precio5,unidad,iva FROM cat_productos_sat "+ ;
               "WHERE id_item='" + ::oED_Clave:value + "'"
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
                  "precio FROM cat_clientes WHERE nif='" + ::oNE_RFC + "'"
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
   oEmpresa:Open()
   Wait_Off()
   IF ::oED_Precio:Value == 0
      ::oED_Precio:SetFocus()
   ENDIF
   IF ::oED_Cantidad:Value == 0
      ::oED_Cantidad:SetFocus()
   ENDIF
   IF ::nCaptura == 0
      IF ::oSQLPedidos:lOnAppend()
         ::oSQLEmpresas:refresh()
         nFolioPedido:= ::oSQLEmpresas:FOL_PEDIDOS + 1
         ::oSQLEmpresas:Edit()
         ::oSQLEmpresas:FOL_PEDIDOS:= nFolioPedido
         ::oSQLEmpresas:Update()
         cSQLQuery:= "SELECT id_empresa,folio_pedido FROM mov_pedidos "+;
                     "ORDER BY id_empresa,folio_pedido"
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
                   nFolioPedido:= aFolios[2]
                ENDIF
            NEXT
         ELSE
            nFolioPedido:= 1
         ENDIF
         ::oSQLPedidos:ID_CLIENTE:= ::oNE_Cliente
         ::oSQLPedidos:RFC_CLIENTE:= ::oNE_RFC
         ::oSQLPedidos:FOLIO_PEDIDO:= StrZero(nFolioPedido,8)
         ::oSQLPedidos:Update()
      ENDIF
      IF aClientes != NIL
         IF Len(aClientes) > 0
            IF !::oSQLPedidos:lOnEdit()
               ::oSQLPedidos:Edit()
            ENDIF
            ::oSQLPedidos:nom_cliente:= aClientes[1, 3]
            ::oSQLPedidos:dom_cliente:= aClientes[1, 4]
            ::oSQLPedidos:num_int_cliente:= aClientes[1, 5]
            ::oSQLPedidos:num_ext_cliente:= aClientes[1, 6]
            ::oSQLPedidos:col_cliente:= aClientes[1, 7]
            ::oSQLPedidos:codpos_cliente:= aClientes[1, 8]
            ::oSQLPedidos:loc_cliente:= aClientes[1, 9]
            ::oSQLPedidos:mun_cliente:= aClientes[1,10]
            ::oSQLPedidos:edo_cliente:= aClientes[1,11]
            IF ::oSQLPedidos:lOnEdit()
               ::oSQLPedidos:UpDate()
            ENDIF
         ENDIF
      ENDIF
      WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                      "FROM det_pedidos AS detalle " + ;
                      "LEFT JOIN cat_productos_sat AS items ON detalle.id_item = items.id_item " + ;
                      "WHERE detalle.id_empresa='"  + ::oSQLPedidos:id_empresa + "' " + ;
                      "AND detalle.folio_pedido='" + ::oSQLPedidos:folio_pedido + "' ORDER BY id_empresa,folio_pedido"
           IF :lOpen
              :Close()
           ENDIF
           IF !:lOpen
              :lOpen:= .T.
              IF !:lOpen
                 Wait_Off()
                 AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Pedidos"+ HB_EOL() + ;
                          :cLastError, "Error de conexion.." )
                 RETURN NIL
              ENDIF
           ENDIF
      END WITH
   ENDIF
   IF ::lAddEdit
      ::oSQLDetalle:AddNew()
      ::oSQLDetalle:id_empresa:= ::oSQLPedidos:id_empresa
      ::oSQLDetalle:folio_pedido:= ::oSQLPedidos:folio_pedido
      ::oSQLDetalle:fecha_pedido:= ::oSQLPedidos:fecha_pedido
   ELSE
      ::oSQLDetalle:Edit()
   ENDIF
   IF ::oCbxTipoIVA:cText == "IVA Incluido"
      nIVA:= ::oNE_PrecioIVA:Value * 0.16
   ELSE
      nIVA:= 0
   ENDIF
   ::oSQLDetalle:id_item   := ::oED_Clave:Value
   ::oSQLDetalle:nom_item  := ::oED_Nombre:Value
   ::oSQLDetalle:unidad    := ::oCbxUnidad:cText
   ::oSQLDetalle:tipo_iva  := ::oCbxTipoIVA:cText
   ::oSQLDetalle:cantidad  := ::oED_Cantidad:Value
   ::oSQLDetalle:precio    := ::oNE_PrecioIVA:Value
   ::oSQLDetalle:precio_iva:= ::oNE_PrecioIVA:Value
   ::oSQLDetalle:precio_descto:= ::oNE_PrecioDescuento:Value
   ::oSQLDetalle:descto1   := ::oED_PorCienDescto:Value
   ::oSQLDetalle:descuento := ::oNE_ImpDescto:Value

   IF ::oNE_PrecioDescuento:Value > 0
      nSubTotal:= ::oED_Cantidad:Value * ::oNE_PrecioDescuento:Value
      ::oSQLDetalle:subtotal:= nSubTotal
   ELSE
      nSubTotal:= ::oED_Cantidad:Value * ::oNE_PrecioIVA:Value
      ::oSQLDetalle:subtotal:= nSubTotal
   ENDIF

   IF ::oCbxTipoIVA:cText == "IVA Incluido"
      ::oSQLDetalle:iva_importe:= nIVA
      ::oSQLDetalle:total:= nSubTotal + nIVA
   ELSE
      ::oSQLDetalle:iva_importe:= 0.00
      ::oSQLDetalle:total:= nSubTotal
   ENDIF
   ::oSQLDetalle:Update()
   ::nCaptura:= ::nCaptura + 1

   ::oED_Clave:Value        := Space(15)
   ::oED_Nombre:Value       := Space(100)

   ::oED_Cantidad:Value:= 1
   ::oED_Precio:Value  := 0.00
   ::oED_PorCienDescto:Value:= 0.00

   ::oNE_ImpDescto:Value:= 0.00
   ::oNE_PrecioDescuento:Value:= 0.00
   ::oNE_PrecioIVA:Value:= 0.00
   ::oNE_TotalPartida:Value:= 0.00

   ::oED_Clave:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
