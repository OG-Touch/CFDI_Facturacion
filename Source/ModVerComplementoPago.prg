/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModVerComplementoPago.prg
 * Descripción:
 * Autor:
 * Fecha: 23/10/2026
 */

#include "Xailer.ch"

CLASS TFormVerComplementoPago FROM TForm

   COMPONENT oBevel139
   COMPONENT oBevel141
   COMPONENT oLabel396
   COMPONENT oLabel398
   COMPONENT oLabel399
   COMPONENT oLabel444
   COMPONENT oBevel142
   COMPONENT oBevel143
   COMPONENT oNE_FolioFacturaPagos
   COMPONENT oBevel189
   COMPONENT oNE_ComprobantePagos
   COMPONENT oBevel145
   COMPONENT oED_RfcPagos
   COMPONENT oBevel170
   COMPONENT oED_SaldoFactura
   COMPONENT oLabel397
   COMPONENT oED_FechaCfdiPagos
   COMPONENT oBevel2
   COMPONENT oBtnSave
   COMPONENT oBrwUUID_Main
   COMPONENT oBrwUUID_MainColumn1
   COMPONENT oBrwUUID_MainColumn2
   COMPONENT oBrwUUID_MainColumn3
   COMPONENT oBrwUUID_MainColumn4
   COMPONENT oBrwUUID_MainColumn5
   COMPONENT oBrwUUID_MainColumn6
   COMPONENT oBrwUUID_MainColumn7
   COMPONENT oMemDSPagos
   COMPONENT oTabsFolder
   COMPONENT oTFP_Complementos
   COMPONENT oTFP_RelacionCxC
   COMPONENT oShape1
   COMPONENT oShape2
   COMPONENT oShape3
   COMPONENT oBtnCerrarHistoria
   COMPONENT oBrwHistorial
   COMPONENT oBevel190
   COMPONENT oLB_Titulo
   COMPONENT oShape4
   COMPONENT oLB_Fecha
   COMPONENT oLB_Estatus
   COMPONENT oBevel191
   COMPONENT oBevel192
   COMPONENT oBevel193
   COMPONENT oBevel194
   COMPONENT oLabel445
   COMPONENT oLabel446
   COMPONENT oLabel447
   COMPONENT oBevel195
   COMPONENT oBevel196
   COMPONENT oBevel197
   COMPONENT oBevel198
   COMPONENT oLB_CargoOriginal
   COMPONENT oLB_AbonosVigentes
   COMPONENT oLB_SaldoActual

   DATA nIdFilaCargo INIT 0
   DATA oSQLRelacion

   METHOD CargarRelacionCxC()
   METHOD CargarComplementos()
   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnCerrarHistoriaClick( oSender )
   METHOD MostrarRelacionCxC( nIdFila )
   METHOD BrwHistorialDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect )

ENDCLASS

#include "ModVerComplementoPago.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormVerComplementoPago

   DO CASE

   CASE Upper( ::oParent:ClassName() ) == "TFORMMOVIMIENTOSCXC"

      ::nIdFilaCargo := ::oParent:oSQLMovtos:id_fila

      ::oTFP_Complementos:lEnabled:= .F.

      ::oTabsFolder:nIndex := 2

      ::CargarRelacionCxC()

   OTHERWISE

      ::oTFP_RelacionCxC:lEnabled:= .F.

      ::oTabsFolder:nIndex := 1

      ::CargarComplementos()

   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
METHOD CargarRelacionCxC() CLASS TFormVerComplementoPago

   LOCAL cSQL, cQuery, oCargo, nCargo, nSaldo, nAbonos
   LOCAL cEmpresa, cFolio, cCliente, cFecha, cEstado, cOrigen

   IF ValType( ::nIdFilaCargo ) != "N" .OR. ::nIdFilaCargo <= 0
      RETURN .F.
   ENDIF
   cSQL := "SELECT id_empresa, id_cliente, folio_factura, " + ;
           "DATE_FORMAT(fecha_factura,'%d/%m/%Y') AS fecha_texto, " + ;
           "importe_cargo, saldo_documento, estatus, origen " + ;
           "FROM mov_clientes_detalle " + ;
           "WHERE id_fila=" + HB_NToS( ::nIdFilaCargo )+;
           " AND tipo_movimiento='CARGO'"

   cQuery := cSQL

   oCargo := AppData:oMySQLMain:Query( cQuery )

   IF oCargo == NIL
      AvisoGrande( ;
         "ERROR EN CargarRelacionCxC()" + CRLF + CRLF + ;
         "La consulta del CARGO devolvio NIL." + CRLF + ;
         "ID_FILA: " + HB_NToS( ::nIdFilaCargo ) + CRLF + CRLF + ;
         "SQL ejecutado:" + CRLF + cQuery, ;
         "Relacion CxC - Error de consulta" )

      RETURN .F.
   ENDIF

   // Abrir el cursor antes de consultar sus registros.
   IF ! oCargo:lOpen
      oCargo:Open()
   ENDIF

   IF ! oCargo:lOpen
      AvisoGrande( "No fue posible abrir la consulta del CARGO.", "Relacion CxC" )
      oCargo:End()
      RETURN .F.
   ENDIF

   oCargo:GoTop()

   IF oCargo:RecCount() == 0

      oCargo:End()

      AvisoGrande( ;
         "ERROR EN CargarRelacionCxC()" + CRLF + CRLF + ;
         "No se encontro el CARGO seleccionado." + CRLF + ;
         "ID_FILA: " + HB_NToS( ::nIdFilaCargo ) + CRLF + CRLF + ;
         "SQL ejecutado:" + CRLF + cQuery, ;
         "Relacion CxC - Consulta del CARGO" )

      RETURN .F.

   ENDIF

   cEmpresa := oCargo:id_empresa
   cCliente := oCargo:id_cliente
   cFolio   := oCargo:folio_factura
   cFecha   := oCargo:fecha_texto
   cEstado  := oCargo:estatus
   cOrigen  := Upper( AllTrim( oCargo:origen ) )
   nCargo   := oCargo:importe_cargo
   nSaldo   := oCargo:saldo_documento

   oCargo:End()

   // Vinculacion por id_fila_relacionada y por folio de NC.
   // Se incluyen ABONOS cancelados para conservar el historial.
cSQL := "SELECT D.id_fila, " + ;
           "CASE WHEN D.tipo_movimiento='CARGO' THEN " + ;
           "CONCAT(CASE WHEN D.origen='FACTURA' THEN 'FACTURA ' " + ;
           "ELSE 'REMISION ' END,D.folio_factura) " + ;
           "WHEN D.origen='NC_REMISION' THEN " + ;
           "CONCAT('NC ',D.folio_factura) " + ;
           "ELSE CONCAT('ABONO ',D.folio_factura,' - ',COALESCE(D.concepto,'')) " + ;
           "END AS documento, " + ;
           "CASE WHEN D.tipo_movimiento='CARGO' THEN D.importe_cargo " + ;
           "ELSE D.importe_abono END AS importe, " + ;
           "D.estatus, D.tipo_movimiento, D.importe_abono " + ;
           "FROM mov_clientes_detalle D " + ;
           "WHERE D.id_empresa=? AND D.id_cliente=? " + ;
           "AND (D.id_fila=? OR (D.tipo_movimiento='ABONO' AND " + ;
           "(D.id_fila_relacionada=? OR EXISTS (" + ;
           "SELECT 1 FROM remisiones_historico R " + ;
           "WHERE CONVERT(R.id_empresa USING utf8mb3) COLLATE utf8mb3_spanish_ci = " + ;
           "CONVERT(D.id_empresa USING utf8mb3) COLLATE utf8mb3_spanish_ci " + ;
           "AND CONVERT(R.folio_remision USING utf8mb3) COLLATE utf8mb3_spanish_ci = " + ;
           "CONVERT(D.folio_factura USING utf8mb3) COLLATE utf8mb3_spanish_ci " + ;
           "AND R.folio_relacionado = ? " + ;
           "AND R.tipo_comprobante='NC' " + ;
           ")))) ORDER BY D.id_fila"

   cQuery := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
      cEmpresa, cCliente, ::nIdFilaCargo, ::nIdFilaCargo, cFolio )

   ::oSQLRelacion := AppData:oMySQLMain:Query( cQuery )

   IF ::oSQLRelacion == NIL
      AvisoGrande( "No fue posible consultar los movimientos relacionados.", "Relacion CxC" )
      RETURN .F.
   ENDIF

   IF ! ::oSQLRelacion:lOpen
      ::oSQLRelacion:Open()
   ENDIF

   nAbonos := 0
   ::oSQLRelacion:GoTop()
   DO WHILE ! ::oSQLRelacion:Eof()
      IF ::oSQLRelacion:tipo_movimiento == "ABONO" .AND. ;
         Upper( AllTrim( ::oSQLRelacion:estatus ) ) != "CANCELADO"
         nAbonos += ::oSQLRelacion:importe_abono
      ENDIF
      ::oSQLRelacion:Skip()
   ENDDO
   ::oSQLRelacion:GoTop()

   ::oLB_Titulo:cText         := IIF( cOrigen == "FACTURA", "Factura ", "Remision " ) + cFolio
   ::oLB_Fecha:cText          := cFecha + " - Credito"
   ::oLB_CargoOriginal:cText  := Transform( nCargo, "999,999,999.99" )
   ::oLB_AbonosVigentes:cText := Transform( nAbonos, "999,999,999.99" )
   ::oLB_SaldoActual:cText    := Transform( nSaldo, "999,999,999.99" )
   ::oLB_Estatus:cText        := IIF( Upper( AllTrim( cEstado ) ) == "CANCELADO", ;
                                    "Cancelado", IIF( nSaldo <= 0, "Sin saldo", "Pendiente de cobro" ) )

   // Los campos de las columnas deben ser documento, importe y estatus.
   ::oBrwHistorial:oDataSet := ::oSQLRelacion
   ::oBrwHistorial:Redraw()

RETURN .T.

//------------------------------------------------------------------------------
METHOD CargarComplementos() CLASS TFormVerComplementoPago
  LOCAL cSQLQuery,oSQLDoctosDR,nTotalPagos,nPosField,nField,cNameField,nLenFields

  nTotalPagos:= 0
  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "id_empresa='" +  ::oParent:oSQLHistorico:id_empresa + "' AND " + ;
              "fecha_factura='" + DToS(::oParent:oSQLHistorico:fecha_factura) + "' AND "+;
              "folio_factura='" + ::oParent:oSQLHistorico:folio_factura + "'"

  oSQLDoctosDR:= AppData:oMySqlMain:Query(cSQLQuery)
  oSQLDoctosDR:nCursorLocation:= adUseClient
  oSQLDoctosDR:nCursorType:= adOpenDynamic
  oSQLDoctosDR:nLockType:= adLockOptimistic

  WITH OBJECT oSQLDoctosDR
        :Close()
        :oDataSource:= AppData:oMySQLMain
        :cSelect:= cSQLQuery
        :lOpen := .T.
  END WITH

  IF oSQLDoctosDR:RecCount() == 0
     oSQLDoctosDR:End()
     oSQLDoctosDR:= NIL
     RETURN NIL
  ENDIF

  oSQLDoctosDR:GoTop()
  DO WHILE !oSQLDoctosDR:Eof()
     nTotalPagos += oSQLDoctosDR:subtotal_pago
     oSQLDoctosDR:Skip()
  ENDDO

  WITH OBJECT ::oMemDSPagos
       :GetStructFrom(oSQLDoctosDR)
       :Open()
  END WITH

  oSQLDoctosDR:GoTop()
  nLenFields:= oSQLDoctosDR:FieldCount()
  DO WHILE ! oSQLDoctosDR:Eof()
     ::oMemDSPagos:AddNew()
     FOR nField:= 1 TO nLenFields
         cNameField:= oSQLDoctosDR:FieldName( nField )
         nPosField:= ::oMemDSPagos:FieldPos( cNameField )
         IF nPosField > 0
            ::oMemDSPagos:FieldPut( nPosField, oSQLDoctosDR:FieldGet( nField ) )
         ENDIF
     NEXT nField
     ::oMemDSPagos:Update()
     oSQLDoctosDR:Skip()
  ENDDO
  ::oMemDSPagos:GoTop()
  ::oNE_FolioFacturaPagos:Value:= ::oParent:oSQLHistorico:folio_factura
  ::oED_FechaCfdiPagos:Value   := ::oParent:oSQLHistorico:fecha_factura
  ::oNE_ComprobantePagos:Value := ::oParent:oSQLHIstorico:tipo_comprobante+ " Pagos"
  ::oED_RfcPagos:Value         := ::oParent:oSQLHistorico:rfc_cliente
  ::oED_SaldoFactura:Value     := nTotalPagos


RETURN Nil

//------------------------------------------------------------------------------
METHOD MostrarRelacionCxC( nIdFila ) CLASS TFormVerComplementoPago

   ::nIdFilaCargo := nIdFila

   ::oTabsFolder:nIndex := 2

   ::CargarRelacionCxC()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnCerrarHistoriaClick( oSender ) CLASS TFormVerComplementoPago

   ::End()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwHistorialDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect ) CLASS TFormVerComplementoPago

   IF Upper( AllTrim( oCol:cHeader ) ) == "ESTATUS"

      DO CASE

      CASE Upper( AllTrim( cValue ) ) == "APLICADO"
         nClrText := 0x006B35      // Verde oscuro
         // nClrPane := 0xE2F3E8      // Verde suave

      CASE Upper( AllTrim( cValue ) ) == "CANCELADO"
         nClrText := 0x0000C0      // Rojo
         // nClrPane := 0xE6E6FF      // Rojo suave

      CASE Upper( AllTrim( cValue ) ) == "PENDIENTE"
         nClrText := 0x0077CC      // Naranja
         // nClrPane := 0xDDF2FF      // Naranja suave

      CASE Upper( AllTrim( cValue ) ) == "LIQUIDADO"
         nClrText := 0x805000      // Azul oscuro
         // nClrPane := 0xF5E8DA      // Azul suave

      ENDCASE

   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
