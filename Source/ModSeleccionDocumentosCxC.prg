
/*
 * Proyecto: CFDI_OREGANO
 * Fichero : ModSeleccionDocumentosCxC.prg
 * Descripción:
 *    Selector de documentos pendientes de CxC para Notas de Crédito.
 *    Reutilizado a partir de ModImportarPedidos.
 */

#include "Xailer.ch"

CLASS TFormSeleccionDocumentosCxC FROM TForm

   COMPONENT oBevel1
   COMPONENT oBevel4
   COMPONENT oBevel5
   COMPONENT oLabel20
   COMPONENT oLabel6
   COMPONENT oLabel22
   COMPONENT oImage1
   COMPONENT oLabel1
   COMPONENT oBrwFiltro
   COMPONENT oBtnUndo
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oFechaFinal
   COMPONENT oBtnMarcar

   DATA aDocumentos       INIT {}
   DATA aSeleccionados INIT {}

   DATA cRFC_Cliente   INIT ""
   DATA cCVE_Cliente   INIT ""
   DATA cOrigen        INIT "FACTURA"

   METHOD CreateForm()
   METHOD BtnUndoClick( oSender )
   METHOD BtnAceptarClick( oSender )
   METHOD BtnRunClick( oSender )
   METHOD FormInitialize( oSender )
   METHOD BrwFiltroColumn5GetData( oSender, @Value, @nImage )
   METHOD BtnMarcarClick( oSender )
   METHOD BrwFiltroKeyDown( oSender, nKey, nFlags )
   METHOD FormShow( oSender )
   METHOD CargarDocumentos()

ENDCLASS

#include "ModSeleccionDocumentosCxC.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormSeleccionDocumentosCxC

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormSeleccionDocumentosCxC

   HB_SYMBOL_UNUSED( oSender )

   ::CargarDocumentos()
   ::oBrwFiltro:SetFocus( .T. )

RETURN NIL

//------------------------------------------------------------------------------
METHOD CargarDocumentos() CLASS TFormSeleccionDocumentosCxC

   LOCAL cSQLQuery := ""
   LOCAL cOrigen   := Upper( AllTrim( ::cOrigen ) )
   LOCAL aTmp      := {}
   LOCAL hDoc
   LOCAL hConCargo := {=>}
   LOCAL cUUID
   LOCAL xTotal
   LOCAL hNCs := {=>}

   IF Empty( AllTrim( ::cCVE_Cliente ) )

      AvisoGrande( "NO SE HA DEFINIDO EL CLIENTE.", ;
               "Documentos pendientes" )

      RETURN .F.

   ENDIF

   IF cOrigen != "FACTURA" .AND. cOrigen != "REMISION"

      AvisoGrande( "ORIGEN DE DOCUMENTO NO VALIDO.", ;
               "Documentos pendientes" )

      RETURN .F.

   ENDIF

   cSQLQuery := ;
      "SELECT id_fila,folio_factura,fecha_factura,total," + ;
             "saldo_documento,uuid " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=" + ;
         ClipValue2SQL( AppData:cIDCompany ) + ;
      " AND id_cliente=" + ;
         ClipValue2SQL( ::cCVE_Cliente ) + ;
      " AND tipo_movimiento='CARGO'" + ;
      " AND origen=" + ;
         ClipValue2SQL( cOrigen ) + ;
      " AND saldo_documento>0" + ;
      " AND (estatus IS NULL OR estatus<>'CANCELADO')" + ;
      " ORDER BY fecha_factura DESC,id_fila DESC"

   aTmp := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   ::aDocumentos := {}

   FOR EACH hDoc IN aTmp

      // Posiciones:
      // 1 Fecha
      // 2 Documento
      // 3 Total
      // 4 Saldo
      // 5 Marcado
      // 6 id_fila CxC
      // 7 UUID

      AAdd( ::aDocumentos, { ;
         hDoc["fecha_factura"], ;
         hDoc["folio_factura"], ;
         hDoc["total"], ;
         hDoc["saldo_documento"], ;
         "N", ;
         hDoc["id_fila"], ;
         hDoc["uuid"] } )

      IF HB_ISCHAR( hDoc["uuid"] )
         hConCargo[ Upper( AllTrim( hDoc["uuid"] ) ) ] := .T.
      ENDIF

   NEXT

   // NC de factura: también las facturas timbradas del cliente sin saldo en CxC
   // (PUE o ya liquidadas), con saldo 0 e id_fila 0: la NC las relaciona pero
   // no afecta CxC. Las 500 más recientes; las anteriores, escribiendo el folio.
   // Sin JOIN: las tablas pueden tener collations distintas.
   IF cOrigen == "FACTURA"

      aTmp := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT folio_factura,fecha_factura,total,uuid " + ;
         "FROM facturas_historico " + ;
         "WHERE id_empresa=? AND id_cliente=? AND estatus='T' " + ;
         "AND uuid IS NOT NULL AND uuid<>'' " + ;
         "AND COALESCE(tipo_comprobante,'I')='I' " + ;
         "ORDER BY fecha_factura DESC,folio_factura DESC LIMIT 500", ;
         AppData:cIDCompany, AllTrim( ::cCVE_Cliente ) ) )

      // Sin cargo: la columna Saldo muestra lo disponible para la NC (total
      // menos las NC timbradas a esa factura, igual que el tope de BrwDetalleDR).
      IF HB_ISARRAY( aTmp ) .AND. Len( aTmp ) > 0
         hNCs := Sel_NCTimbradasCliente( AllTrim( ::cCVE_Cliente ) )
      ENDIF

      IF HB_ISARRAY( aTmp )
         FOR EACH hDoc IN aTmp
            cUUID := Upper( AllTrim( hb_ValToStr( hDoc["uuid"] ) ) )
            IF ! HB_HHasKey( hConCargo, cUUID )
               xTotal := hDoc["total"]
               IF ! HB_ISNUMERIC( xTotal )
                  xTotal := Val( hb_ValToStr( xTotal ) )
               ENDIF
               AAdd( ::aDocumentos, { hDoc["fecha_factura"], hDoc["folio_factura"], ;
                                      xTotal, ;
                                      Max( Round( xTotal - IIF( HB_HHasKey( hNCs, cUUID ), hNCs[ cUUID ], 0 ), 2 ), 0 ), ;
                                      "N", 0, hDoc["uuid"] } )
            ENDIF
         NEXT
      ENDIF

      ASort( ::aDocumentos,,, {| a, b | ;
             IIF( HB_ISDATE( a[ 1 ] ), DToS( a[ 1 ] ), "" ) + hb_ValToStr( a[ 2 ] ) > ;
             IIF( HB_ISDATE( b[ 1 ] ), DToS( b[ 1 ] ), "" ) + hb_ValToStr( b[ 2 ] ) } )

      ::cText           := "SELECCIONE LA FACTURA PARA LA NOTA DE CRÉDITO"
      ::oLabel1:nWidth  := 690
      ::oLabel1:cText   := "Facturas del cliente. PUE o liquidada: saldo = total menos sus NC timbradas"

   ENDIF

   ::oBrwFiltro:aArrayData := ::aDocumentos
   ::oBrwFiltro:Refresh()
   ::RequestState()

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnUndoClick( oSender ) CLASS TFormSeleccionDocumentosCxC

   LOCAL n

   FOR n := 1 TO Len( ::oBrwFiltro:aArrayData )
      ::oBrwFiltro:aArrayData[n,5] := "N"
   NEXT

   ::oBrwFiltro:Refresh()
   ::oBrwFiltro:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormSeleccionDocumentosCxC

   LOCAL n

   ::aSeleccionados := {}

   FOR n := 1 TO Len( ::oBrwFiltro:aArrayData )

      IF ::oBrwFiltro:aArrayData[n,5] == "S"

         AAdd( ::aSeleccionados, { ;
            ::oBrwFiltro:aArrayData[n,6], ; // id_fila CxC
            ::oBrwFiltro:aArrayData[n,2], ; // folio
            ::oBrwFiltro:aArrayData[n,1], ; // fecha
            ::oBrwFiltro:aArrayData[n,3], ; // total
            ::oBrwFiltro:aArrayData[n,4], ; // saldo
            ::oBrwFiltro:aArrayData[n,7]  ; // uuid
         } )

      ENDIF

   NEXT

   IF Empty( ::aSeleccionados )
      AvisoGrande( "SELECCIONE AL MENOS UN DOCUMENTO.", "Documentos CxC" )
      ::oBrwFiltro:SetFocus()
      RETURN .F.
   ENDIF

   ::Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnRunClick( oSender ) CLASS TFormSeleccionDocumentosCxC

   HB_SYMBOL_UNUSED( oSender )

   // El selector vigente no dispone de controles de rango de fechas.
   // Recargar exclusivamente los documentos pendientes del cliente.
   IF ::CargarDocumentos()
      ::oBrwFiltro:SetFocus()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFiltroColumn5GetData( oSender, Value, nImage ) CLASS TFormSeleccionDocumentosCxC

   IF Len( ::oBrwFiltro:aArrayData ) > 0
      nImage := IF( ::oBrwFiltro:aArrayData[ ::oBrwFiltro:nArrayAt, 5 ] == "S", 1, 2 )
      Value  := ""
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnMarcarClick( oSender ) CLASS TFormSeleccionDocumentosCxC

   IF Len( ::oBrwFiltro:aArrayData ) == 0 .OR. ::oBrwFiltro:nArrayAt <= 0
      RETURN NIL
   ENDIF

   IF ::oBrwFiltro:aArrayData[ ::oBrwFiltro:nArrayAt, 5 ] == "S"
      ::oBrwFiltro:aArrayData[ ::oBrwFiltro:nArrayAt, 5 ] := "N"
   ELSE
      ::oBrwFiltro:aArrayData[ ::oBrwFiltro:nArrayAt, 5 ] := "S"
   ENDIF

   ::oBrwFiltro:Refresh()
   ::oBrwFiltro:SetFocus()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwFiltroKeyDown( oSender, nKey, nFlags ) CLASS TFormSeleccionDocumentosCxC

   DO CASE
   CASE nKey == VK_SPACE
      ::oBtnMarcar:Click()

   CASE nKey == VK_RETURN
      ::oBtnMarcar:Click()
   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
// Sel_NCTimbradasCliente( cCliente ) -> { UUID_FACTURA => importe }
// Lo que las notas de crédito timbradas (tipo E, estatus T) del cliente
// aplicaron a cada factura (det_complemento_pagos). Dos consultas para todo el
// cliente; sin JOIN porque las tablas pueden tener collations distintas.
//------------------------------------------------------------------------------
STATIC FUNCTION Sel_NCTimbradasCliente( cCliente )

   LOCAL hRes := {=>}, aNC, aDet, hR, cFolios := "", cFolio, cUUID, nImp

   aNC := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT folio_factura FROM facturas_historico " + ;
      "WHERE id_empresa=? AND id_cliente=? AND tipo_comprobante='E' AND estatus='T' " + ;
      "AND uuid IS NOT NULL AND uuid<>''", AppData:cIDCompany, cCliente ) )
   IF ! HB_ISARRAY( aNC ) .OR. Len( aNC ) == 0
      RETURN hRes
   ENDIF
   FOR EACH hR IN aNC
      cFolio := StrTran( StrTran( AllTrim( hb_ValToStr( hR[ "folio_factura" ] ) ), "\", "" ), "'", "" )
      IF ! Empty( cFolio )
         cFolios += IIF( Empty( cFolios ), "", "," ) + "'" + cFolio + "'"
      ENDIF
   NEXT
   IF Empty( cFolios )
      RETURN hRes
   ENDIF

   aDet := AppData:oMySQLMain:QueryArrayHash( ;
      "SELECT uuid, importe_pago, importe_aplicado_cxc FROM det_complemento_pagos " + ;
      "WHERE id_empresa=" + ClipValue2SQL( AppData:cIDCompany ) + " AND folio_factura IN (" + cFolios + ")" )
   IF ! HB_ISARRAY( aDet )
      RETURN hRes
   ENDIF
   FOR EACH hR IN aDet
      cUUID := Upper( AllTrim( hb_ValToStr( hR[ "uuid" ] ) ) )
      nImp  := Sel_Num( hR[ "importe_pago" ] )
      IF nImp <= 0
         nImp := Sel_Num( hR[ "importe_aplicado_cxc" ] )
      ENDIF
      IF ! Empty( cUUID ) .AND. ! ( cUUID == "NIL" ) .AND. nImp > 0
         hRes[ cUUID ] := IIF( HB_HHasKey( hRes, cUUID ), hRes[ cUUID ], 0 ) + nImp
      ENDIF
   NEXT

RETURN hRes

STATIC FUNCTION Sel_Num( x )
   IF HB_ISNUMERIC( x )
      RETURN x
   ENDIF
   IF HB_ISCHAR( x )
      RETURN Val( x )
   ENDIF
RETURN 0