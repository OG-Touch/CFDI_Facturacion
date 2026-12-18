/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModDetallePagoCxC.prg
 * Descripción:
 * Autor:
 * Fecha: 21/10/2026
 */

#include "Xailer.ch"

CLASS TFormDetallePagoCxC FROM TForm

   COMPONENT oSH_Titulo
   COMPONENT oLabel1
   COMPONENT oShape2
   COMPONENT oBevel1
   COMPONENT oLabel2
   COMPONENT oLabel3
   COMPONENT oBevel2
   COMPONENT oNE_ClaveCliente
   COMPONENT oLB_NombreCliente
   COMPONENT oBevel3
   COMPONENT oNE_RFC
   COMPONENT oShape3
   COMPONENT oLabel4
   COMPONENT oShape4
   COMPONENT oBevel4
   COMPONENT oBevel5
   COMPONENT oLabel5
   COMPONENT oLabel6
   COMPONENT oLabel7
   COMPONENT oBevel6
   COMPONENT oNE_IdPago
   COMPONENT oLabel8
   COMPONENT oED_FechaPago
   COMPONENT oBevel7
   COMPONENT oNE_FormaPago
   COMPONENT oLB_FormaPago
   COMPONENT oNE_Referencia
   COMPONENT oLabel9
   COMPONENT oBevel8
   COMPONENT oNE_ImporteRecibido
   COMPONENT oBevel9
   COMPONENT oLabel11
   COMPONENT oLB_UUID
   COMPONENT oShape5
   COMPONENT oLabel12
   COMPONENT oBrwDetallePagos
   COMPONENT oShape6
   COMPONENT oBtnCerrarPagos
   COMPONENT oSQLPago
   COMPONENT oSQLDetallePago
   COMPONENT oBrwDetallePagosColumn1
   COMPONENT oBrwDetallePagosColumn5
   COMPONENT oLabel10
   COMPONENT oNE_Estatus
   COMPONENT oLabel13
   COMPONENT oNE_TotalAplicado
   COMPONENT oBtnCrearComplementoPago
   COMPONENT oBtnCancelarPago
   COMPONENT oBtnCancelarComplemento
   COMPONENT oBtnImprimirRecibo
   COMPONENT oBrwDetallePagosColumn6
   COMPONENT oBrwDetallePagosColumn8
   COMPONENT oLabel14
   COMPONENT oED_MotivoCancelacion
   COMPONENT oBtnAplicarCancelacion
   COMPONENT oBrwDetallePagosColumn4

   DATA nIdPago
   DATA lPagoCancelado INIT .F.
   DATA lCancelEnProceso INIT .F.     // REP con cancelacion solicitada (por_cancelar='S')
   DATA cUUIDCancelProceso INIT ""
   DATA cTextoCancelarREP INIT ""     // texto original del boton
   DATA nClrEstatus                   // color original del estatus
   DATA cTextoCancelarPago INIT ""    // texto original del boton Cancelar pago
   DATA cTextoCrearREP INIT ""        // texto original del boton Crear complemento
   METHOD GenerarSustitutoREP( cUUID )
   METHOD EliminarPagoSinTimbrar( cMotivo )
   METHOD ConsultarCancelacionREP()

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormShow( oSender )
   METHOD BtnCerrarPagosClick( oSender )
   METHOD BtnCancelarPagoClick( oSender )
   METHOD BtnCrearComplementoPagoClick( oSender )
   METHOD BtnCancelarComplementoClick()
   METHOD BtnImprimirReciboClick( oSender )
   METHOD BtnAplicarCancelacionClick( oSender )

ENDCLASS

#include "ModDetallePagoCxC.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormDetallePagoCxC
  LOCAL cSQL, cSQLQuery, cValor, cEstPago

  // ------------------------------------------------------------
  // Encabezado del pago
  // ------------------------------------------------------------
   cSQL := ;
      "SELECT id_pago, id_empresa, id_cliente, rfc_cliente, " + ;
      "nombre_cliente, fecha_pago, importe_pago, forma_pago, " + ;
      "referencia, observaciones, uuid_pago, fecha_timbrado, estatus, " + ;
      "fecha_cancelacion, motivo_cancelacion " + ;
      "FROM mov_clientes_pagos " + ;
      "WHERE id_empresa = ? " + ;
      "AND id_pago = ?"

  cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
                                              AppData:cIDCompany, ;
                                              ::nIdPago )

  WITH OBJECT ::oSQLPago
     :oDataSource := AppData:oMySQLMain
     :cSelect     := cSQLQuery
     IF :lOpen
        :Close()
     ENDIF
     :lOpen := .T.
     IF ! :lOpen
        MsgStop( "No fue posible consultar el pago.", ;
                 "Cuentas por Cobrar" )
        ::Close()
        RETURN NIL
     ENDIF
  END
  IF ::oSQLPago:RecCount() == 0
     MsgStop( "No se encontró el pago solicitado.", ;
              "Cuentas por Cobrar" )
     ::Close()
     RETURN NIL
  ENDIF

  // ------------------------------------------------------------
  // Aplicaciones de este pago
  //
  // Los abonos CANCELADOS de un pago vigente (p. ej. un pago reaplicado a
  // otra factura) no se muestran ni suman. Si el pago esta cancelado se
  // muestra todo lo que tuvo.
  // ------------------------------------------------------------
  cEstPago := Upper( AllTrim( hb_ValToStr( ::oSQLPago:estatus ) ) )

  cSQL := ;
     "SELECT " + ;
     "CASE " + ;
     "   WHEN c.uuid IS NULL OR c.uuid = '' THEN 'REMISION' " + ;
     "   ELSE 'FACTURA' " + ;
     "END AS tipo, " + ;
     "a.folio_factura, " + ;
     "a.fecha_factura, " + ;
     "c.importe_cargo AS importe_documento, " + ;
     "( c.importe_cargo - a.saldo_documento ) AS pagado, " + ;
     "a.importe_abono, " + ;
     "a.saldo_documento, " + ;
     "a.num_parcialidad, " + ;
     "a.estatus " + ;
     "FROM mov_clientes_detalle AS a " + ;
     "LEFT JOIN mov_clientes_detalle AS c " + ;
     "ON c.id_empresa = a.id_empresa " + ;
     "AND c.id_cliente = a.id_cliente " + ;
     "AND c.tipo_movimiento = 'CARGO' " + ;
     "AND ( " + ;
     "      ( a.uuid IS NOT NULL AND a.uuid <> '' AND c.uuid = a.uuid ) " + ;
     "      OR " + ;
     "      ( ( a.uuid IS NULL OR a.uuid = '' ) " + ;
     "        AND c.folio_factura = a.folio_factura ) " + ;
     "    ) " + ;
     "WHERE a.id_empresa = ? " + ;
     "AND a.id_pago = ? " + ;
     "AND a.tipo_movimiento = 'ABONO' " + ;
     "AND ( COALESCE(a.estatus,'') <> 'CANCELADO' OR ? = 'CANCELADO' ) " + ;
     "ORDER BY a.id_fila"

  cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
                                              AppData:cIDCompany, ;
                                              ::nIdPago, ;
                                              cEstPago )

  WITH OBJECT ::oSQLDetallePago

     :oDataSource := AppData:oMySQLMain
     :cSelect     := cSQLQuery

     IF :lOpen
        :Close()
     ENDIF

     :lOpen := .T.

     IF ! :lOpen
        MsgStop( "No fue posible consultar las aplicaciones del pago.", ;
                 "Cuentas por Cobrar" )
        RETURN NIL
     ENDIF

 END
 // ------------------------------------------------------------
  // Mostrar encabezado
  // ------------------------------------------------------------
  ::oNE_ClaveCliente:Value  := ::oSQLPago:id_cliente
  ::oLB_NombreCliente:cText := ::oSQLPago:nombre_cliente
  ::oNE_RFC:Value           := ::oSQLPago:rfc_cliente
  ::oNE_IdPago:Value        := ::oSQLPago:id_pago
  ::oED_FechaPago:Value     := ::oSQLPago:fecha_pago
  ::oNE_FormaPago:Value     := ::oSQLPago:forma_pago
  ::oNE_Referencia:Value    := ::oSQLPago:referencia
  ::oNE_ImporteRecibido:Value := ::oSQLPago:importe_pago
  ::oNE_Estatus:Value       := ::oSQLPago:estatus

  IF ::oSQLPago:uuid_pago == NIL .OR. Empty( ::oSQLPago:uuid_pago )
     ::oLB_UUID:cText := "—"
  ELSE
     ::oLB_UUID:cText := ::oSQLPago:uuid_pago
  ENDIF

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+::oNE_FormaPago:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cValor==NIL
     cValor:="No existe la forma de pago en el catalog del SAT"
  ENDIF
  ::oLB_FormaPago:cText:= cValor

  // ------------------------------------------------------------
  // Total aplicado
  // ------------------------------------------------------------
  ::oNE_TotalAplicado:Value := AppData:oMySQLMain:QueryValue( ;
       AppData:oMySQLMain:BuildSQLSt( ;
          "SELECT COALESCE(SUM(importe_abono),0) " + ;
          "FROM mov_clientes_detalle " + ;
          "WHERE id_empresa = ? " + ;
          "AND id_pago = ? " + ;
          "AND tipo_movimiento = 'ABONO' " + ;
          "AND ( COALESCE(estatus,'') <> 'CANCELADO' OR ? = 'CANCELADO' )", ;
          AppData:cIDCompany, ;
          ::nIdPago, ;
          cEstPago ) )

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormDetallePagoCxC

   LOCAL cEstatus := ""
   LOCAL hPend

   ::oBtnCancelarPago:lEnabled          := .F.
   ::oBtnCrearComplementoPago:lEnabled := .F.
   ::oBtnCancelarComplemento:lEnabled  := .F.
   ::oBtnImprimirRecibo:lEnabled:= .T.

   // Texto y color originales (la cancelacion en proceso los cambia).
   IF Empty( ::cTextoCancelarREP )
      ::cTextoCancelarREP := ::oBtnCancelarComplemento:cText
      ::nClrEstatus := ::oNE_Estatus:nClrText
   ENDIF
   ::oBtnCancelarComplemento:cText := ::cTextoCancelarREP
   IF Empty( ::cTextoCancelarPago )
      ::cTextoCancelarPago := ::oBtnCancelarPago:cText
   ENDIF
   ::oBtnCancelarPago:cText := ::cTextoCancelarPago
   IF Empty( ::cTextoCrearREP )
      ::cTextoCrearREP := ::oBtnCrearComplementoPago:cText
   ENDIF
   ::oBtnCrearComplementoPago:cText := ::cTextoCrearREP
   ::oNE_Estatus:nClrText := ::nClrEstatus
   ::lCancelEnProceso := .F.

   ::oLabel14:nClrText:= 0x858585
   ::oED_MotivoCancelacion:Value:= ""
   ::oED_MotivoCancelacion:lEnabled:= .F.
   ::oBtnAplicarCancelacion:lEnabled:= .F.

   IF ::oNE_Estatus:Value != NIL

      cEstatus := Upper( AllTrim( ::oNE_Estatus:Value ) )

      DO CASE

      CASE cEstatus == "PENDIENTE"

         ::oBtnCancelarPago:lEnabled          := .T.
         ::oBtnCrearComplementoPago:lEnabled := .T.

      CASE cEstatus == "COMPLEMENTO GENERADO"

         // Candado: si ya hay un REP vigente (P o T) para este pago, no se
         // permite crear otro.
         ::oBtnCrearComplementoPago:lEnabled := Empty( REPVigenteDePagoCxC( ::nIdPago ) )

         // REP generado y SIN timbrar (pago sin UUID): se puede eliminar el pago;
         // el REP queda descartado. Las revisiones van en RevisarEliminarPagoSinTimbrarCxC.
         IF ! HB_ISCHAR( ::oSQLPago:uuid_pago ) .OR. Empty( ::oSQLPago:uuid_pago )
            ::oBtnCancelarPago:cText    := "Eliminar pago (REP sin timbrar)"
            ::oBtnCancelarPago:lEnabled := .T.
         ENDIF

      CASE cEstatus == "TIMBRADO"

         ::oBtnCancelarComplemento:lEnabled := .T.

         // Cancelacion del REP solicitada y pendiente (201): no se manda otra,
         // el boton consulta el estatus.
         hPend := RepPendienteCancelarCxC( ::nIdPago )
         IF hPend != NIL
            ::lCancelEnProceso   := .T.
            ::cUUIDCancelProceso := hPend[ "uuid" ]
            ::oBtnCancelarComplemento:cText := "Consultar estatus de cancelación"
            ::oNE_Estatus:Value := "TIMBRADO - CANCELACIÓN EN PROCESO" + ;
                                   IIF( Empty( hPend[ "fecha" ] ), "", " (solicitada el " + hPend[ "fecha" ] + ")" )
            ::oNE_Estatus:nClrText := ClrCancelEnProceso()
         ELSE
            // REP timbrado: el mismo boton genera el REP que lo sustituye (04).
            ::oBtnCrearComplementoPago:cText    := "Generar REP sustituto (relación 04)"
            ::oBtnCrearComplementoPago:lEnabled := .T.
         ENDIF

      CASE cEstatus == "CANCELADO"

         // Todo deshabilitado.
         ::oNE_Estatus:nClrText := ClrCancelado()

      ENDCASE

   ENDIF

   // Licencia de CxC: sin licencia vigente no hay operaciones.
   IF ! CxCOperacionPermitida( .F. )
      ::oBtnCancelarPago:lEnabled          := .F.
      ::oBtnCrearComplementoPago:lEnabled := .F.
      ::oBtnCancelarComplemento:lEnabled  := .F.
      ::oBtnAplicarCancelacion:lEnabled   := .F.
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnCrearComplementoPagoClick() CLASS TFormDetallePagoCxC

   LOCAL cSQLQuery
   LOCAL aPago, hPago
   LOCAL lTransaccion := .F.
   LOCAL oError
   LOCAL cDetalle

   // ---------------------------------------------------------------
   // 1. Validar pago
   // ---------------------------------------------------------------
   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   IF ::nIdPago == NIL .OR. ::nIdPago <= 0
      MsgStop( "NO EXISTE UN PAGO VALIDO PARA GENERAR EL COMPLEMENTO.", ;
               "Cuentas por Cobrar" )
      RETURN NIL
   ENDIF

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM mov_clientes_pagos " + ;
      "WHERE id_empresa=? AND id_pago=?", ;
      AppData:cIdCompany, ;
      ::nIdPago )

   aPago := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   IF Len( aPago ) == 0
      MsgStop( "NO SE ENCONTRO EL PAGO EN CUENTAS POR COBRAR.", ;
               "Complemento de Pago" )
      RETURN NIL
   ENDIF

   hPago := aPago[1]

   // REP ya timbrado: se ofrece el sustituto con relacion 04.
   IF Upper( AllTrim( hPago["estatus"] ) ) == "TIMBRADO"
      ::GenerarSustitutoREP( hPago["uuid_pago"] )
      RETURN NIL
   ENDIF

   IF Upper( AllTrim( hPago["estatus"] ) ) != "PENDIENTE"
      MsgStop( "ESTE PAGO YA NO ESTA PENDIENTE." + CRLF + ;
               "Estatus: " + AllTrim( hPago["estatus"] ), ;
               "Complemento de Pago" )
      RETURN NIL
   ENDIF

   // ---------------------------------------------------------------
   // 2. Validar que no exista ya un complemento para este pago
   // ---------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COUNT(*) FROM det_complemento_pagos " + ;
      "WHERE id_empresa=? AND id_pago_cxc=?", ;
      AppData:cIdCompany, ;
      ::nIdPago )

   IF AppData:oMySQLMain:QueryValue( cSQLQuery ) > 0
      MsgStop( "ESTE PAGO YA TIENE UN COMPLEMENTO GENERADO.", ;
               "Complemento de Pago" )
      RETURN NIL
   ENDIF

   // ---------------------------------------------------------------
   // Confirmar generación fiscal del Complemento de Pago
   // ---------------------------------------------------------------
   IF ! MsgYesNo( ;
      "¿REALMENTE DESEA CREAR Y GENERAR EL COMPLEMENTO DE PAGO FISCAL (SAT)?" + ;
      CRLF + CRLF + ;
      "Pago CxC No. " + AllTrim( Str( ::nIdPago ) ) + CRLF + ;
      "Importe: " + Transform( hPago["importe_pago"], "999,999,999.99" ) + ;
      CRLF + CRLF + ;
      "Esta operación generará el documento fiscal correspondiente.", ;
      "Generar Complemento de Pago" )

      RETURN NIL

   ENDIF

   // ---------------------------------------------------------------
   // Generar el complemento con aviso de espera.
   // Wait_Off() se ejecuta en todos los caminos: exito, error, BREAK
   // y CATCH. Si no, el formulario queda deshabilitado.
   // ---------------------------------------------------------------
   Wait_On( "Generando complemento de pago... un momento, por favor" )

   TRY
      GenerarComplementoPagoCxC( { ::nIdPago }, @lTransaccion )
   CATCH oError
      Wait_Off()

      // Un error a medio proceso no debe dejar la transaccion abierta.
      IF lTransaccion
         AppData:oMySQLMain:RollBackTrans()
         lTransaccion := .F.
      ENDIF

      IF ValType( oError ) == "O"
         cDetalle := oError:Description + " " + hb_ValToStr( oError:Operation )
      ELSE
         cDetalle := hb_ValToStr( oError )
      ENDIF

      MsgStop( "ERROR AL GENERAR EL COMPLEMENTO DE PAGO." + CRLF + CRLF + ;
               AllTrim( cDetalle ), "Complemento de Pago" )
   END TRY

   Wait_Off()

RETURN NIL

//------------------------------------------------------------------------------
// Genera (sin timbrar) el REP que sustituye al timbrado de este pago: mismos
// pagos y abonos, saldos de hoy y relacion 04 con el UUID original. Si el REP
// ampara varios pagos, el sustituto los lleva todos. El pago no cambia.
//------------------------------------------------------------------------------
METHOD GenerarSustitutoREP( cUUID ) CLASS TFormDetallePagoCxC

   LOCAL aIdPagos, cError, cPagos := "", cDetalle, oError
   LOCAL lTransaccion := .F.

   cUUID := IIF( HB_ISCHAR( cUUID ), AllTrim( cUUID ), "" )
   IF Empty( cUUID )
      MsgStop( "El pago está TIMBRADO pero no tiene UUID.", "REP sustituto" )
      RETURN NIL
   ENDIF

   cError := RevisarREPSustituirCxC( cUUID )
   IF ! Empty( cError )
      MsgStop( cError, "REP sustituto" )
      RETURN NIL
   ENDIF

   aIdPagos := PagosDeREPCxC( cUUID )
   IF AScan( aIdPagos, {| n | n == ::nIdPago } ) == 0
      MsgStop( "El REP timbrado no está ligado a este pago de Cuentas por Cobrar." + CRLF + ;
               "No se puede generar el sustituto desde aquí.", "REP sustituto" )
      RETURN NIL
   ENDIF
   AEval( aIdPagos, {| n | cPagos += IIF( Empty( cPagos ), "", ", " ) + hb_NToS( n ) } )

   IF ! MsgNoYes( "Este pago ya tiene un REP timbrado." + CRLF + CRLF + ;
                  "¿Generar un REP nuevo que lo SUSTITUYA (relación 04)?" + CRLF + CRLF + ;
                  "UUID original: " + cUUID + CRLF + ;
                  IIF( Len( aIdPagos ) > 1, "Pagos CxC incluidos: ", "Pago CxC: " ) + cPagos + CRLF + CRLF + ;
                  "Lleva los mismos pagos, con los saldos corregidos por las notas de crédito." + CRLF + ;
                  "Queda sin timbrar; Cuentas por Cobrar no cambia.", ;
                  "REP sustituto" )
      RETURN NIL
   ENDIF

   Wait_On( "Generando REP sustituto... un momento, por favor" )

   TRY
      GenerarComplementoPagoCxC( aIdPagos, @lTransaccion, NIL, .F., cUUID )
   CATCH oError
      Wait_Off()

      IF lTransaccion
         AppData:oMySQLMain:RollBackTrans()
         lTransaccion := .F.
      ENDIF

      IF ValType( oError ) == "O"
         cDetalle := oError:Description + " " + hb_ValToStr( oError:Operation )
      ELSE
         cDetalle := hb_ValToStr( oError )
      ENDIF

      MsgStop( "ERROR AL GENERAR EL REP SUSTITUTO." + CRLF + CRLF + ;
               AllTrim( cDetalle ), "REP sustituto" )
   END TRY

   Wait_Off()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnCerrarPagosClick( oSender ) CLASS TFormDetallePagoCxC
   ::End()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelarPagoClick( oSender ) CLASS TFormDetallePagoCxC

   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   IF ::nIdPago == NIL .OR. ::nIdPago <= 0

      MsgStop( "No existe un pago válido para cancelar." )
      RETURN NIL

   ENDIF

   IF ::oNE_Estatus:Value == NIL .OR. ;
      !( Upper( AllTrim( ::oNE_Estatus:Value ) ) == "PENDIENTE" .OR. ;
         Upper( AllTrim( ::oNE_Estatus:Value ) ) == "COMPLEMENTO GENERADO" )

      MsgStop( "Este pago no puede cancelarse administrativamente." )
      RETURN NIL

   ENDIF
   // Eliminar pago con REP sin timbrar: el motivo se captura limpio.
   IF Upper( AllTrim( ::oNE_Estatus:Value ) ) == "COMPLEMENTO GENERADO"
      ::oED_MotivoCancelacion:Value := ""
   ENDIF
   ::oED_MotivoCancelacion:lEnabled := .T.
   ::oLabel14:nClrText:= clBlack
   ::oED_MotivoCancelacion:SetFocus(.T.)
   ::oBtnAplicarCancelacion:lEnabled:= .T.

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnCancelarComplementoClick( oSender ) CLASS TFormDetallePagoCxC

   LOCAL cSQL,oSQLEmpresas
   LOCAL aPago
   LOCAL hPago

   LOCAL cUUID
   LOCAL cMotivo := ""
   LOCAL cFolioSust := ""
   LOCAL lCancelar := .F.

   LOCAL cRFC_Emisor
   LOCAL cCer
   LOCAL cKey
   LOCAL cPass

   LOCAL cUserXML_PAC
   LOCAL cUserDemo
   LOCAL nPos

   LOCAL cNameDir_TMP
   LOCAL cDir_TMP
   LOCAL cFileIni
   LOCAL cFileLog

   LOCAL nResult1
   LOCAL nResult2
   LOCAL hRes, aFact, cRFCReceptor, nTotal, cFolioOrig, cNotasCxC

   // =========================================================================
   // PAGO
   // =========================================================================
   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   // Cancelacion ya solicitada y pendiente: consultar en lugar de mandar otra.
   IF ::lCancelEnProceso
      ::ConsultarCancelacionREP()
      RETURN NIL
   ENDIF

   IF ::nIdPago == NIL .OR. ::nIdPago <= 0

      MsgStop( "No existe un pago válido." )
      RETURN NIL

   ENDIF

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_pago, id_cliente, uuid_pago, estatus " + ;
      "FROM mov_clientes_pagos " + ;
      "WHERE id_empresa = ? " + ;
      "  AND id_pago = ?", ;
      AppData:cIdCompany, ;
      ::nIdPago )

   aPago := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF Len( aPago ) == 0

      MsgStop( "No fue posible localizar el pago." )
      RETURN NIL

   ENDIF

   hPago := aPago[ 1 ]

   // -------------------------------------------------------------------------
   // Localmente debe continuar TIMBRADO.
   //
   // Si SAT ya fue cancelado pero MariaDB falló anteriormente, precisamente
   // seguirá TIMBRADO y podremos recuperar CxC mediante el resultado 202.
   // -------------------------------------------------------------------------
   IF hPago[ "estatus" ] == NIL .OR. ;
      Upper( AllTrim( hPago[ "estatus" ] ) ) != "TIMBRADO"

      MsgStop( ;
         "Solamente un Complemento de Pago TIMBRADO puede " + ;
         "cancelarse fiscalmente." )

      RETURN NIL

   ENDIF

   IF hPago[ "uuid_pago" ] == NIL .OR. ;
      Empty( hPago[ "uuid_pago" ] )

      MsgStop( ;
         "El pago está marcado como TIMBRADO pero no contiene UUID." )

      RETURN NIL

   ENDIF

   cUUID := AllTrim( hPago[ "uuid_pago" ] )

   IF At( "-", cUUID ) == 0

      MsgStop( "El UUID del Complemento no es válido." )
      RETURN NIL

   ENDIF

   // El pago ya apunta al REP sustituto: aqui se cancelaria el nuevo, no el
   // original. Primero se cancela el original, con motivo 01.
   cFolioOrig := REPOriginalVigenteCxC( cUUID )
   IF ! Empty( cFolioOrig )

      MsgStop( "Este pago ya tiene un REP sustituto, y el REP original (folio " + cFolioOrig + ;
               ") sigue vigente." + CRLF + CRLF + ;
               "Desde aquí se cancelaría el sustituto, no el original." + CRLF + CRLF + ;
               "Cancele el folio " + cFolioOrig + " en Facturas, con motivo 01.", ;
               "Cancelación de Complemento de Pago" )
      RETURN NIL

   ENDIF

   cSQL:= "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
   oSQLEmpresas:= AppData:oMySQLMain:Query(cSQL)
   oSQLEmpresas:nCursorLocation:= adUseClient
   oSQLEmpresas:nCursorType:= adOpenDynamic
   oSQLEmpresas:nLockType:= adLockOptimistic
   oSQLEmpresas:Open()
   oSQLEmpresas:GoTop()

   IF ! oSQLEmpresas:lOpen .OR. oSQLEmpresas:Eof()
      MsgStop( "No fue posible obtener los datos fiscales de la empresa." )
      RETURN NIL
   ENDIF

   // =========================================================================
   // MOTIVO SAT
   // =========================================================================
   WITH OBJECT TFormCancelarCFDI():New( Self )

      :ShowModal()

      IF :nModalResult == mrOK

         cMotivo := AllTrim( ;
            :oBrwMotivos:aGridData[ :oBrwMotivos:nIndex, 1 ] )

         lCancelar := .T.

      ENDIF

   END WITH
   ::SetFocus(.T.)

   IF ! lCancelar
      RETURN NIL
   ENDIF

   // -------------------------------------------------------------------------
   // Motivo 01: requiere el UUID del CFDI que sustituye al complemento.
   // Sin el, no se manda ninguna solicitud.
   // -------------------------------------------------------------------------
   cFolioSust := ""

   IF cMotivo == "01"
      cFolioSust := PedirUUIDSustituto( cUUID )
      IF Empty( cFolioSust )
         RETURN NIL
      ENDIF
   ENDIF

   // =========================================================================
   // DATOS FISCALES
   // =========================================================================
   cRFC_Emisor := AllTrim( oSQLEmpresas:NIF )
   cCer        := AllTrim( oSQLEmpresas:file_cer )
   cKey        := AllTrim( oSQLEmpresas:file_key )
   cPass       := AllTrim( oSQLEmpresas:password_cer )

   // =========================================================================
   // DIRECTORIO
   // =========================================================================
   cNameDir_TMP := Application:cDirectory + ;
                   "EMPRESAS\" + ;
                   cRFC_Emisor

   cDir_TMP := cNameDir_TMP + "\CANCELACIONES"

   IF ! hb_DirExists( cDir_TMP )
      MAKEDIR( cDir_TMP )
   ENDIF

   cFileIni := cDir_TMP + "\" + ;
               cUUID + "_Pago_" + ;
               LTrim( Str( ::nIdPago ) ) + ".INI"

   cFileLog := cDir_TMP + "\" + ;
               cUUID + "_Pago_" + ;
               LTrim( Str( ::nIdPago ) ) + ".LOG"

   // =========================================================================
   // CONFIRMACION
   // =========================================================================
   IF ! MsgNoYes( ;
      "ESTA SEGURO QUE DESEA CANCELAR EL COMPLEMENTO DE PAGO" + ;
      CRLF + CRLF + ;
      "UUID:" + CRLF + ;
      cUUID, ;
      "Cancelación de Complemento de Pago" )

      RETURN NIL

   ENDIF

   // RFC receptor y total para la consulta de estatus ante el SAT.
   cRFCReceptor := ""
   nTotal       := 0
   aFact := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT rfc_cliente, total FROM facturas_historico WHERE id_empresa=? AND uuid=? LIMIT 1", ;
               AppData:cIDCompany, cUUID ) )
   IF HB_ISARRAY( aFact ) .AND. Len( aFact ) > 0
      cRFCReceptor := AllTrim( hb_ValToStr( HB_HGetDef( aFact[ 1 ], "rfc_cliente", "" ) ) )
      nTotal       := HB_HGetDef( aFact[ 1 ], "total", 0 )
      nTotal       := IIF( HB_ISNUMERIC( nTotal ), nTotal, Val( hb_ValToStr( nTotal ) ) )
   ENDIF

   Wait_On( "Cancelando Complemento de Pago..." )

   // =========================================================================
   // CANCELACION CENTRAL (#27): SW o VirtualXML segun proveedor_pac.
   //
   // 202 = cancelacion confirmada, incluido "ya estaba cancelado" (la
   // contingencia: el SAT cancelo pero MariaDB fallo antes de actualizar CxC).
   // En ese caso no se pide otra cancelacion y se recupera CxC abajo.
   // 201 = pendiente del receptor: por_cancelar='S' y CxC NO se toca.
   // =========================================================================
   hRes := CancelarUUID_PAC( cUUID, cMotivo, cFolioSust, cRFCReceptor, nTotal, ;
                             cFileLog, hb_FNameExtSet( cFileLog, ".XML" ) )
   nResult2 := hRes[ "resultado" ]

   Wait_Off()

   // =========================================================================
   // 201: la solicitud existe, pero NO consideramos todavia cancelado el pago.
   // =========================================================================
   IF nResult2 == 201

      MsgInfo( ;
         hRes[ "mensaje" ] + ;
         CRLF + CRLF + ;
         "Cuentas por Cobrar NO fue modificada." + ;
         CRLF + ;
         "El pago continuará con estado TIMBRADO.", ;
         "Cancelación pendiente" )

      RETURN NIL

   ENDIF

   // =========================================================================
   // CUALQUIER COSA DISTINTA DE 202: NO TOCAR CxC
   // =========================================================================
   IF nResult2 != 202

      MsgStop( ;
         hRes[ "mensaje" ] + ;
         CRLF + CRLF + ;
         "Cuentas por Cobrar NO fue modificada." )

      RETURN NIL

   ENDIF

   // =========================================================================
   // 202
   //
   // CANCELACION FISCAL CONFIRMADA.
   // AHORA Y SOLO AHORA TOCAMOS CxC.
   // =========================================================================
   AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
      "UPDATE facturas_historico SET estatus='X', vigente='X' WHERE id_empresa=? AND uuid=?", ;
      AppData:cIDCompany, cUUID ) )

   // Motivo 01: el pago sigue valido, lo ampara el sustituto. No se revierte.
   IF cMotivo == "01"

      cNotasCxC := AplicarCancelacionCxC( cUUID, cMotivo )
      ::oBtnCancelarComplemento:lEnabled := .F.

      MsgInfo( "El Complemento de Pago fue cancelado por sustitución (motivo 01)." + ;
               CRLF + CRLF + "UUID: " + cUUID + CRLF + cNotasCxC, ;
               "Cancelación terminada" )
      RETURN NIL

   ENDIF

   IF ! CancelarPagoCxC( ;
      ::nIdPago, ;
      "CANCELACION FISCAL UUID " + cUUID, ;
      .T. )

      MsgStop( ;
         "ATENCION:" + ;
         CRLF + CRLF + ;
         "El Complemento de Pago YA fue cancelado fiscalmente," + ;
         CRLF + ;
         "pero no fue posible actualizar Cuentas por Cobrar." + ;
         CRLF + CRLF + ;
         "La operación de CxC fue revertida para evitar datos parciales." + ;
         CRLF + CRLF + ;
         "Puede intentar nuevamente desde esta misma pantalla." + ;
         CRLF + ;
         "VirtualXML reconocerá que el UUID ya está cancelado." )

      RETURN NIL

   ENDIF

   // =========================================================================
   // TODO CORRECTO
   // =========================================================================
   ::lPagoCancelado := .T.

   ::oNE_Estatus:Value := "CANCELADO"
   ::oNE_Estatus:nClrText := ClrCancelado()

   ::oBtnCancelarPago:lEnabled          := .F.
   ::oBtnCrearComplementoPago:lEnabled := .F.
   ::oBtnCancelarComplemento:lEnabled  := .F.

   MsgInfo( ;
      "El Complemento de Pago fue cancelado correctamente." + ;
      CRLF + CRLF + ;
      "UUID: " + cUUID + ;
      CRLF + CRLF + ;
      "Las aplicaciones fueron revertidas en Cuentas por Cobrar.", ;
      "Cancelación terminada" )

RETURN NIL

//------------------------------------------------------------------------------
//------------------------------------------------------------------------------
// El REP del pago tiene la cancelacion en proceso: en lugar de mandar otra
// solicitud se consulta el estatus (misma consulta que SIA). Cancelado ->
// RevisarCancelacionPendiente aplica CancelarPagoCxC segun el motivo y marca el
// REP X/X; Rechazada -> por_cancelar N y se vuelve a habilitar Cancelar.
//------------------------------------------------------------------------------
METHOD ConsultarCancelacionREP() CLASS TFormDetallePagoCxC
   LOCAL hRes, cEstatus

   Wait_On( "Consultando estatus ante el SAT.. " + ::cUUIDCancelProceso )
   hRes := RevisarCancelacionPendiente( ::cUUIDCancelProceso )
   Wait_Off()

   MsgInfo( hRes[ "texto" ], "Estatus de cancelación" )

   // Volver a leer el estatus del pago y redibujar los botones.
   cEstatus := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT estatus FROM mov_clientes_pagos WHERE id_empresa=? AND id_pago=?", ;
                  AppData:cIdCompany, ::nIdPago ) )
   ::oNE_Estatus:Value := AllTrim( hb_ValToStr( cEstatus ) )
   IF Upper( ::oNE_Estatus:Value ) == "CANCELADO"
      ::lPagoCancelado := .T.
   ENDIF
   ::FormShow( NIL )

RETURN NIL

METHOD BtnImprimirReciboClick( oSender ) CLASS TFormDetallePagoCxC

   LOCAL oFR
   LOCAL cArchivoFR
   LOCAL cSQLQuery

   LOCAL aEmpresa
   LOCAL hEmpresa

   LOCAL cEmpresa
   LOCAL cNombreComercial
   LOCAL cRFCEmpresa
   LOCAL cDomicilio
   LOCAL cTelefono
   LOCAL cEmail

   LOCAL cFormaPago
   LOCAL cDecripFormaPago
   LOCAL hImgLogo

   // ------------------------------------------------------------
   // Validar información del pago
   // ------------------------------------------------------------
   IF ! ::oSQLPago:lOpen .OR. ::oSQLPago:Eof
      MsgStop( "No existe información del pago para imprimir.", ;
               "Recibo de pago" )
      RETURN NIL
   ENDIF

   IF ! ::oSQLDetallePago:lOpen .OR. ::oSQLDetallePago:Eof
      MsgStop( "El pago no tiene aplicaciones para imprimir.", ;
               "Recibo de pago" )
      RETURN NIL
   ENDIF


   // ------------------------------------------------------------
   // Obtener datos de la empresa
   // ------------------------------------------------------------
   cSQLQuery := ;
      "SELECT nombre, nombre_comercial, nif, domicilio, colonia, " + ;
      "municipio, estado, pais, codpos, telefono1, email, path_logo " + ;
      "FROM cat_empresas " + ;
      "WHERE id_empresa = ?"

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
                   cSQLQuery, ;
                   AppData:cIDCompany )

   aEmpresa := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   IF Len( aEmpresa ) == 0
      MsgStop( "No se encontraron los datos de la empresa.", ;
               "Recibo de pago" )
      RETURN NIL
   ENDIF

   hEmpresa := aEmpresa[ 1 ]


   // ------------------------------------------------------------
   // Preparar datos de la empresa
   // ------------------------------------------------------------
   cEmpresa         := AllTrim( hEmpresa[ "nombre" ] )
   cNombreComercial := AllTrim( hEmpresa[ "nombre_comercial" ] )
   cRFCEmpresa      := AllTrim( hEmpresa[ "nif" ] )

   cDomicilio := AllTrim( hEmpresa[ "domicilio" ] )

   IF ! Empty( hEmpresa[ "colonia" ] )
      cDomicilio += ", " + AllTrim( hEmpresa[ "colonia" ] )
   ENDIF

   IF ! Empty( hEmpresa[ "municipio" ] )
      cDomicilio += ", " + AllTrim( hEmpresa[ "municipio" ] )
   ENDIF

   IF ! Empty( hEmpresa[ "estado" ] )
      cDomicilio += ", " + AllTrim( hEmpresa[ "estado" ] )
   ENDIF

   IF ! Empty( hEmpresa[ "codpos" ] )
      cDomicilio += " C.P. " + AllTrim( hEmpresa[ "codpos" ] )
   ENDIF

   cTelefono := AllTrim( hEmpresa[ "telefono1" ] )
   cEmail    := AllTrim( hEmpresa[ "email" ] )


   // ------------------------------------------------------------
   // Obtener descripción de la forma de pago
   // ------------------------------------------------------------
   cFormaPago := AllTrim( ::oSQLPago:forma_pago )

   cSQLQuery := ;
      "SELECT nombre_pago " + ;
      "FROM cat_formaspago " + ;
      "WHERE id_formaspago = '" + cFormaPago + "'"

   cDecripFormaPago := AppData:oMySQLMain:QueryValue( cSQLQuery )

   IF cDecripFormaPago == NIL
      cDecripFormaPago := ""
   ELSE
      cDecripFormaPago := AllTrim( cDecripFormaPago )
   ENDIF


   // ------------------------------------------------------------
   // Armar descripción completa
   // Ejemplo: 01 - Efectivo
   // ------------------------------------------------------------
   IF Empty( cDecripFormaPago )
      cDecripFormaPago := cFormaPago
   ELSE
      cDecripFormaPago := cFormaPago + " - " + cDecripFormaPago
   ENDIF


   // ------------------------------------------------------------
   // Logotipo
   // ------------------------------------------------------------
   hImgLogo := Application:cDirectory + "Bitmaps\logo.jpg"


   // ------------------------------------------------------------
   // Proteger apóstrofes para las variables de FastReport
   // ------------------------------------------------------------
   cEmpresa         := StrTran( cEmpresa,         "'", "''" )
   cNombreComercial := StrTran( cNombreComercial, "'", "''" )
   cRFCEmpresa      := StrTran( cRFCEmpresa,      "'", "''" )
   cDomicilio       := StrTran( cDomicilio,       "'", "''" )
   cTelefono        := StrTran( cTelefono,         "'", "''" )
   cEmail           := StrTran( cEmail,            "'", "''" )
   cDecripFormaPago := StrTran( cDecripFormaPago, "'", "''" )


   // ------------------------------------------------------------
   // Archivo FastReport
   // ------------------------------------------------------------
   cArchivoFR := Application:cDirectory + ;
                 "Reportes\ReciboPagoCxC.fr3"

   IF ! File( cArchivoFR )
      MsgStop( "No se encontró el formato del recibo:" + CRLF + ;
               cArchivoFR, ;
               "Recibo de pago" )
      RETURN NIL
   ENDIF


   // ------------------------------------------------------------
   // Crear FastReport
   // ------------------------------------------------------------
   oFR := frReportManager():New()


   // ------------------------------------------------------------
   // Registrar DataSets
   //
   // IMPORTANTE:
   // Antes de LoadFromFile()
   // ------------------------------------------------------------
   SetXailerDS( oFR, "pago", ;
                ::oSQLPago )

   SetXailerDS( oFR, "aplicaciones", ;
                ::oSQLDetallePago )


   // ------------------------------------------------------------
   // Cargar reporte
   // ------------------------------------------------------------
   oFR:LoadFromFile( cArchivoFR )

   // ------------------------------------------------------------
   // Variables del recibo
   // ------------------------------------------------------------
   oFR:AddVariable( "RECIBO", "cEmpresa", ;
                    ( "'" + cEmpresa + "'" ) )

   oFR:AddVariable( "RECIBO", "cNombreComercial", ;
                    ( "'" + cNombreComercial + "'" ) )

   oFR:AddVariable( "RECIBO", "cRFCEmpresa", ;
                    ( "'" + cRFCEmpresa + "'" ) )

   oFR:AddVariable( "RECIBO", "cDomicilio", ;
                    ( "'" + cDomicilio + "'" ) )

   oFR:AddVariable( "RECIBO", "cTelefono", ;
                    ( "'" + cTelefono + "'" ) )

   oFR:AddVariable( "RECIBO", "cEmail", ;
                    ( "'" + cEmail + "'" ) )

   oFR:AddVariable( "RECIBO", "cFormPago", ;
                    ( "'" + cDecripFormaPago + "'" ) )

   oFR:AddVariable( "RECIBO", "hImgLogo", ;
                    ( "'" + hImgLogo + "'" ) )

   // ------------------------------------------------------------
   // Mostrar Preview
   // ------------------------------------------------------------
   // oFR:PrepareReport()
   // oFR:DesignReport()
   oFR:ShowReport()

   // ------------------------------------------------------------
   // Limpiar variables de FastReport
   // ------------------------------------------------------------
   cEmpresa         := ""
   cNombreComercial := ""
   cRFCEmpresa      := ""
   cDomicilio       := ""
   cTelefono        := ""
   cEmail           := ""
   cDecripFormaPago := ""
   hImgLogo         := ""

   oFR:AddVariable( "RECIBO", "cEmpresa", ;
                    ( "'" + cEmpresa + "'" ) )

   oFR:AddVariable( "RECIBO", "cNombreComercial", ;
                    ( "'" + cNombreComercial + "'" ) )

   oFR:AddVariable( "RECIBO", "cRFCEmpresa", ;
                    ( "'" + cRFCEmpresa + "'" ) )

   oFR:AddVariable( "RECIBO", "cDomicilio", ;
                    ( "'" + cDomicilio + "'" ) )

   oFR:AddVariable( "RECIBO", "cTelefono", ;
                    ( "'" + cTelefono + "'" ) )

   oFR:AddVariable( "RECIBO", "cEmail", ;
                    ( "'" + cEmail + "'" ) )

   oFR:AddVariable( "RECIBO", "cFormPago", ;
                    ( "'" + cDecripFormaPago + "'" ) )

   oFR:AddVariable( "RECIBO", "hImgLogo", ;
                    ( "'" + hImgLogo + "'" ) )

   oFR:ClearDataSets()
   oFR:DestroyFr()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnAplicarCancelacionClick( oSender ) CLASS TFormDetallePagoCxC
   LOCAL cMotivo

   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   cMotivo:= ::oED_MotivoCancelacion:Value

   // El motivo es obligatorio
   // ------------------------------------------------------------
   IF Empty( cMotivo )

      MsgInfo( "Capture el motivo de la cancelación.", ;
               "Cancelación administrativa" )

      ::oED_MotivoCancelacion:SetFocus()

      RETURN NIL

   ENDIF

   // Pago con REP generado y SIN timbrar: Eliminar pago no timbrado.
   IF ::oNE_Estatus:Value != NIL .AND. Upper( AllTrim( ::oNE_Estatus:Value ) ) == "COMPLEMENTO GENERADO"
      ::EliminarPagoSinTimbrar( cMotivo )
      RETURN NIL
   ENDIF

   IF ! MsgYesNo( ;
      "¿Desea cancelar el pago No. " + ;
      LTrim( Str( ::nIdPago ) ) + "?" + ;
      CRLF + CRLF + ;
      "Las aplicaciones realizadas a las facturas serán revertidas." )

      RETURN NIL

   ENDIF

   IF ! CancelarPagoCxC( ;
      ::nIdPago, ;
      ::oED_MotivoCancelacion:Value, ;
      .F. )

      MsgStop( ;
         "No fue posible cancelar el pago." + ;
         CRLF + CRLF + ;
         "La operación fue revertida y no quedaron cambios parciales." )

      RETURN NIL

   ENDIF

   ::lPagoCancelado := .T.

   ::oNE_Estatus:Value := "CANCELADO"
   ::oNE_Estatus:nClrText := ClrCancelado()

   ::oBtnCancelarPago:lEnabled          := .F.
   ::oBtnCrearComplementoPago:lEnabled := .F.
   ::oBtnCancelarComplemento:lEnabled  := .F.

   ::oED_MotivoCancelacion:lEnabled := .F.
   ::oBtnAplicarCancelacion:lEnabled := .F.
   ::oLabel14:nClrText := 0x858585

   MsgInfo( ;
      "El pago No. " + ;
      LTrim( Str( ::nIdPago ) ) + ;
      " fue cancelado correctamente." )

RETURN Nil

//------------------------------------------------------------------------------

//------------------------------------------------------------------------------
// Eliminar un pago en COMPLEMENTO GENERADO cuyo REP NO se timbro (pago mal
// capturado). Cancela sus aplicaciones, recalcula las facturas y descarta el
// REP (estatus 'C'), todo en CancelarPagoCxC( ..., lSinTimbrar = .T. ).
// Con AutorizarOperacion y bitacora_autorizaciones.
//------------------------------------------------------------------------------
METHOD EliminarPagoSinTimbrar( cMotivo ) CLASS TFormDetallePagoCxC

   LOCAL aREPs     := {}
   LOCAL aREP
   LOCAL cError    := ""
   LOCAL cFolios   := ""
   LOCAL cAutorizo := ""
   LOCAL cNombre, nImporte, hDatos, aLineas

   cMotivo  := AllTrim( StrTran( StrTran( hb_ValToStr( cMotivo ), "?", "" ), "¿", "" ) )
   cNombre  := AllTrim( hb_ValToStr( ::oSQLPago:nombre_cliente ) )
   nImporte := ::oSQLPago:importe_pago

   IF ! RevisarEliminarPagoSinTimbrarCxC( ::nIdPago, .F., @aREPs, @cError )
      AvisoGrande( cError, "Eliminar pago no timbrado" )
      RETURN .F.
   ENDIF

   FOR EACH aREP IN aREPs
      cFolios += IIF( Empty( cFolios ), "", ", " ) + aREP[ 1 ]
   NEXT

   aLineas := { { "Pago CxC No.", hb_NToS( ::nIdPago ), "V" }, ;
                { "Cliente", cNombre, "V" }, ;
                { "Fecha del pago", ::oSQLPago:fecha_pago }, ;
                { "Importe", nImporte, .T. }, ;
                { "REP sin timbrar", IIF( Empty( cFolios ), "(ninguno vigente)", cFolios ), "V" }, ;
                "", ;
                "Se cancelan las aplicaciones del pago y las facturas regresan a su saldo anterior.", ;
                "El REP queda descartado (no se timbra) y su folio no se vuelve a usar.", ;
                "", ;
                "Motivo: " + cMotivo }

   IF ! ConfirmarAccion( "Eliminar pago no timbrado", aLineas, "Eliminar pago", "Regresar", .T. )
      RETURN .F.
   ENDIF

   hDatos := { "tipo_documento"  => "PAGO CXC", ;
               "folio"           => hb_NToS( ::nIdPago ), ;
               "fecha_documento" => ::oSQLPago:fecha_pago, ;
               "id_cliente"      => AllTrim( hb_ValToStr( ::oSQLPago:id_cliente ) ), ;
               "rfc_cliente"     => AllTrim( hb_ValToStr( ::oSQLPago:rfc_cliente ) ), ;
               "importe"         => nImporte, ;
               "motivo"          => "REP " + IIF( Empty( cFolios ), "-", cFolios ) + " SIN TIMBRAR: " + cMotivo }

   IF ! AutorizarOperacion( "ELIMINAR_PAGO_SIN_TIMBRAR", @cAutorizo, hDatos )
      RETURN .F.
   ENDIF

   IF ! CancelarPagoCxC( ::nIdPago, ;
                         Left( "PAGO ELIMINADO, REP " + IIF( Empty( cFolios ), "-", cFolios ) + ;
                               " SIN TIMBRAR: " + cMotivo, 250 ), ;
                         .F., .T., @cError )
      AvisoGrande( IIF( Empty( cError ), "No fue posible eliminar el pago.", cError ) + CRLF + CRLF + ;
                   "La operación se revirtió; no quedaron cambios.", "Eliminar pago no timbrado" )
      RETURN .F.
   ENDIF

   ::lPagoCancelado := .T.

   ::oNE_Estatus:Value    := "CANCELADO"
   ::oNE_Estatus:nClrText := ClrCancelado()

   ::oBtnCancelarPago:lEnabled         := .F.
   ::oBtnCrearComplementoPago:lEnabled := .F.
   ::oBtnCancelarComplemento:lEnabled  := .F.

   ::oED_MotivoCancelacion:lEnabled  := .F.
   ::oBtnAplicarCancelacion:lEnabled := .F.
   ::oLabel14:nClrText := 0x858585

   ResultadoAccion( "Pago eliminado", ;
                    { { "Pago CxC No.", hb_NToS( ::nIdPago ), "V" }, ;
                      { "Cliente", cNombre, "V" }, ;
                      { "Importe", nImporte, .T. }, ;
                      { "REP descartado", IIF( Empty( cFolios ), "(ninguno vigente)", cFolios ), "V" } }, ;
                    { "Si el pago es correcto con otros datos, vuelva a capturarlo en Abonos." } )

RETURN .T.

