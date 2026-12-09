/*
 * Proyecto: TpvSoftAdmin
 * Fichero: ModImportarRemisiones.prg
 * Descripción:
 * Autor:
 * Fecha: 27/11/2012
 */

#include "Xailer.ch"

CLASS TFormImportarPedidos FROM TForm

   COMPONENT oBevel1
   COMPONENT oBevel3
   COMPONENT oLabel20
   COMPONENT oLabel6
   COMPONENT oLabel22
   COMPONENT oImage1
   COMPONENT oBevel4
   COMPONENT oBevel5
   COMPONENT oLabel1
   COMPONENT oBevel6
   COMPONENT oGroupBox1
   COMPONENT oBrwFiltro
   COMPONENT oFechaInicio
   COMPONENT oBtnRun
   COMPONENT oBtnUndo
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oSQLPedidos
   COMPONENT oBrwVentasColumn1
   COMPONENT oFechaFinal
   COMPONENT oBtnMarcar
   COMPONENT oRadioMenu1

   DATA aPedidos INIT {}
   DATA cRFC_Cliente, cStringPedidos, cCVE_cliente

   METHOD CreateForm()
   METHOD BtnUndoClick( oSender )
   METHOD BtnAceptarClick( oSender )
   METHOD BtnRunClick( oSender )
   METHOD FormInitialize( oSender )
   METHOD BrwFiltroColumn5GetData( oSender, @Value, @nImage )
   METHOD BtnMarcarClick( oSender )
   METHOD BrwFiltroKeyDown( oSender, nKey, nFlags )
   METHOD FormShow( oSender )

ENDCLASS

#include "ModImportarPedidos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormImportarPedidos

  ::oRadioMenu1:nIndex:= 1

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormImportarPedidos

  WITH OBJECT ::oSQLPedidos
       :oDataSource:= AppData:oMySQLMain
       :cSelect:= "SELECT id_empresa,rfc_cliente,fecha_pedido,folio_pedido,total,facturado "+;
                  "FROM pedidos_historico WHERE "+;
                  "id_empresa='"  + AppData:cIDCompany + "' AND " + ;
                  "rfc_cliente='" + ::cRFC_Cliente + "' AND " + ;
                  "id_cliente='"  + ::cCVE_Cliente + "' AND " + ;
                  "fecha_pedido>='"+DToS(::oFechaInicio:Value)+"' AND "+;
                  "fecha_pedido<='"+DToS(::oFechaFinal:Value)+"' "+;
                  "ORDER BY fecha_pedido"
       IF :lOpen
          :Close()
       ENDIF
       IF !:lOpen
          :lOpen:= .T.
       ENDIF
  END WITH
  ::aPedidos:= {}
  ::oSQLPedidos:GoTop()
  DO WHILE ! ::oSQLPedidos:Eof()
     AAdd( ::aPedidos, { ::oSQLPedidos:fecha_pedido, ;
                         ::oSQLPedidos:folio_pedido, ;
                         ::oSQLPedidos:total, ;
                         ::oSQLPedidos:facturado, "N" } )
     ::oSQLPedidos:Skip()
  ENDDO

  ::oBrwFiltro:aArrayData:= ::aPedidos
  ::RequestState()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUndoClick( oSender ) CLASS TFormImportarPedidos
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormImportarPedidos
   LOCAL cFolio,aReglon,nLenPedidos,nn

   IF ::oBrwFiltro:nArrayAt > 0
      nLenPedidos:= Len(::oBrwFiltro:aArrayData)
      ::aPedidos:= ::oBrwFiltro:aArrayData
      ::cStringPedidos:= ""
      FOR nn:= 1 TO nLenPedidos
          IF ::aPedidos[nn,5] == "S"
             ::cStringPedidos:= ::aPedidos[nn,2]
             EXIT
          ENDIF
      NEXT
   ENDIF
   ::Close()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnRunClick( oSender ) CLASS TFormImportarPedidos
  LOCAL cSQLQuery

  cSQLQuery:= ""
  DO CASE
     CASE ::oRadioMenu1:nIndex == 1
           cSQLQuery:= "SELECT id_empresa,fecha_pedido,folio_pedido,total,facturado,rfc_cliente,id_cliente "+;
                       "FROM pedidos_historico WHERE " + ;
                       "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                       "rfc_cliente='" + ::cRFC_Cliente    + "' AND " + ;
                       "id_cliente='"  + ::cCVE_cliente    + "'"
     CASE ::oRadioMenu1:nIndex == 2
           cSQLQuery:= "SELECT id_empresa,fecha_pedido,folio_pedido,total,facturado,rfc_cliente,id_cliente "+;
                       "FROM mov_pedidos " + ;
                       "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                       "rfc_cliente='" + ::cRFC_Cliente     + "' AND " + ;
                       "id_cliente='"  + ::cCVE_cliente     + "' AND facturado='N'"
     CASE ::oRadioMenu1:nIndex == 3
          IF Empty( ::oFechaInicio:Value ) .OR. Empty( ::oFechaFinal:Value )
             MsgStop( "FECHAS VACIAS..")
             RETURN .F.
          ENDIF
          cSQLQuery:= "SELECT id_empresa,fecha_pedido,folio_pedido,total,facturado,rfc_cliente,id_cliente "+;
                      "FROM pedidos_historico WHERE "+ ;
                      "id_empresa='" + AppData:cIDCompany + "' AND " + ;
                      "id_cliente='"       + ::cRFC_Cliente     + "' AND " + ;
                      "rfc_cliente='"      + ::cCVE_Cliente     + "' AND " + ;
                      "fecha_pedido>='"    + DToS( ::oFechaInicio:Value ) + "' AND " + ;
                      "fecha_final<='"     + DToS( ::oFechaFinal:Value ) + "'"
  END CASE
  IF Empty( cSQLQuery )
     MsgStop( "ES NECESARIO QUE MARQUE EL TIPO DE PEDIDO QUE DESEA IMPORTAR..")
     RETURN .F.
  ENDIF
  Wait_On("Obteniendo pedidos... por favor espere un momento" )
  WITH OBJECT ::oSQLPedidos
       :cSelect:= cSQLQuery
       :oDataSource:= AppData:oMySQLMain
       IF :lOpen
          :Close()
       ENDIF
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             MsgStop( "ERROR: No es posible abrir archivo de Pedidos", "Error de conexion.." )
             RETURN NIL
          ENDIF
       ENDIF
  END WITH
  ::oSQLPedidos:GoTop()
  ::oBrwFiltro:aArrayData:= {}
  DO WHILE ! ::oSQLPedidos:Eof()
     AAdd( ::oBrwFiltro:aArrayData, { ::oSQLPedidos:fecha_pedido, ;
                           ::oSQLPedidos:folio_pedido, ;
                           ::oSQLPedidos:total, ;
                           ::oSQLPedidos:facturado, "N" } )
     ::oSQLPedidos:Skip()
  ENDDO
  ::oBrwFiltro:Refresh()
Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFiltroColumn5GetData( oSender, Value, nImage ) CLASS TFormImportarPedidos
  LOCAL nLenRows

  nLenRows:= Len( ::oBrwFiltro:aArrayData )
  IF nLenRows > 0
     nImage:= If( ::oBrwFiltro:aArrayData[::oBrwFiltro:nArrayAt,5] == "S", 1, 2 )
     Value := ""
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnMarcarClick( oSender ) CLASS TFormImportarPedidos

   IF ::oBrwFiltro:aArrayData[::oBrwFiltro:nArrayAt,5] == "S"
      ::oBrwFiltro:aArrayData[::oBrwFiltro:nArrayAt,5]:= "N"
   ELSE
      ::oBrwFiltro:aArrayData[::oBrwFiltro:nArrayAt,5]:= "S"
   ENDIF
   ::oBrwFiltro:Refresh()
   ::oBrwFiltro:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFiltroKeyDown( oSender, nKey, nFlags ) CLASS TFormImportarPedidos

  DO CASE
    CASE nKey == VK_SPACE
         ::oBtnMarcar:Click()
  ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
