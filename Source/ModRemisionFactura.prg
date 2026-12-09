/*
 * ModRemisionFactura.prg
 * Liga remision - factura por el ticket de SIA.
 *
 * MOEL factura importando el ticket de SIA en Facturas SIA; la remision del
 * mismo ticket puede tener cargo en CxC (origen REMISION). Sin esta liga el
 * cliente deberia dos veces lo mismo.
 *
 * Liga: el ticket (NFOLIO) que cada partida guarda en matricula_alumno, en
 * remisiones_detalle y en facturas_detalle. El encabezado solo guarda la caja
 * del primer ticket (clave_caja).
 *
 * LigarRemisionesFactura( cUUID, lAvisar ) -> cNotas
 *   Al timbrar una factura de ingreso (y al recuperar su timbrado). Para cada
 *   remision vigente con algun ticket de la factura:
 *   - sin cargo activo: queda FACTURADA (folio_factura_rel / uuid_factura_rel).
 *   - con cargo sin abonos: FACTURADA y su cargo se cierra (CANCELADO, saldo 0)
 *     con bitacora en cxc_bitacora_ajustes (origen FACTURA DE REMISION); la
 *     deuda queda solo en la factura.
 *   - con abonos: no se cambia nada; aviso para la contadora.
 *   - no se liga (aviso): cliente o caja distintos, ticket de la remision que
 *     no esta en la factura (parcial), varios cargos, ya ligada a otra factura.
 *   Idempotente: si ya esta ligada a este UUID no hace nada.
 *
 * RevertirRemisionesFactura( cUUID ) -> cNotas
 *   Al confirmarse la cancelacion de la factura: la remision regresa a su
 *   estado (sin factura) y el cargo que se cerro se reactiva con
 *   importe_cargo - abonos activos. Despues se busca otra factura vigente con
 *   sus tickets (p. ej. la sustituta, motivo 01) y se vuelve a ligar.
 *
 * Nada de esto toca el CFDI ni facturas_historico.
 */
#include "Xailer.ch"

#define RF_ORIGEN    "FACTURA DE REMISION"
#define RF_CATEGORIA "REMISION_FACTURADA"

STATIC s_lHayLiga := NIL

//------------------------------------------------------------------------------
FUNCTION LigarRemisionesFactura( cUUID, lAvisar )

   LOCAL aFac, hFac, aTickets, aRem, hRem, aVistas := {}, cFolioRem, cNotas := ""
   LOCAL cFolioFac := "", dFechaFac, cClienteFac, cCajaFac, cLista, cSQL, cNota, oErr

   DEFAULT lAvisar TO .T.

   cUUID := Upper( AllTrim( hb_ValToStr( cUUID ) ) )
   IF Empty( cUUID ) .OR. cUUID == "NIL" .OR. ! RF_HayLiga()
      RETURN ""
   ENDIF

   TRY
      aFac := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                 "SELECT folio_factura, fecha_factura, id_cliente, clave_caja, tipo_comprobante, estatus " + ;
                 "FROM facturas_historico WHERE id_empresa=? AND uuid=? LIMIT 1", ;
                 AppData:cIDCompany, cUUID ) )
      IF ! HB_ISARRAY( aFac ) .OR. Len( aFac ) == 0
         BREAK
      ENDIF
      hFac := aFac[ 1 ]
      IF !( RF_Txt( hFac[ "tipo_comprobante" ] ) == "I" ) .OR. !( RF_Txt( hFac[ "estatus" ] ) == "T" )
         BREAK
      ENDIF
      cFolioFac   := RF_Txt( hFac[ "folio_factura" ] )
      dFechaFac   := RF_Fecha( hFac[ "fecha_factura" ] )
      cClienteFac := RF_Txt( hFac[ "id_cliente" ] )
      cCajaFac    := RF_Txt( hFac[ "clave_caja" ] )

      aTickets := RF_TicketsFactura( cFolioFac )
      IF Len( aTickets ) == 0
         BREAK
      ENDIF
      cLista := RF_ListaSQL( aTickets )

      // Remisiones vigentes (no NC, no canceladas) con alguno de esos tickets,
      // del ano anterior a la factura hasta un mes despues.
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT DISTINCT r.folio_remision, r.fecha_remision " + ;
         "FROM remisiones_historico r " + ;
         "JOIN remisiones_detalle d ON d.id_empresa=r.id_empresa " + ;
         " AND d.folio_remision=r.folio_remision AND d.fecha_remision=r.fecha_remision " + ;
         "WHERE r.id_empresa=? AND r.fecha_remision BETWEEN ? AND ? " + ;
         "AND COALESCE(r.tipo_comprobante,'')<>'NC' " + ;
         "AND COALESCE(r.estatus,'') NOT IN ('X','C') AND COALESCE(r.vigente,'')<>'X' " + ;
         "AND COALESCE(r.estatus_cxc,'')<>'CANCELADA' " + ;
         "AND TRIM(d.matricula_alumno) IN (" + cLista + ")", ;
         AppData:cIDCompany, dFechaFac - 365, dFechaFac + 31 )
      aRem := AppData:oMySQLMain:QueryArrayHash( cSQL )
      IF ! HB_ISARRAY( aRem )
         aRem := {}
      ENDIF

      FOR EACH hRem IN aRem
         cFolioRem := RF_Txt( hRem[ "folio_remision" ] )
         IF AScan( aVistas, cFolioRem ) > 0
            LOOP
         ENDIF
         AAdd( aVistas, cFolioRem )
         cNota := RF_LigarUna( cFolioRem, RF_Fecha( hRem[ "fecha_remision" ] ), aTickets, ;
                               cUUID, cFolioFac, cClienteFac, cCajaFac )
         IF ! Empty( cNota )
            cNotas += IIF( Empty( cNotas ), "", CRLF ) + cNota
         ENDIF
      NEXT

   CATCH oErr
      // BREAK (nada que ligar) llega sin objeto de error.
      IF HB_ISOBJECT( oErr )
         cNotas += IIF( Empty( cNotas ), "", CRLF ) + "No se pudieron revisar las remisiones del ticket: " + ;
                   hb_ValToStr( oErr:Description )
      ENDIF
   END TRY

   IF lAvisar .AND. ! Empty( cNotas )
      InfoGrande( "Factura " + hb_ValToStr( cFolioFac ) + " - remisiones del mismo ticket de SIA:" + CRLF + cNotas, ;
                  "Remisiones facturadas" )
   ENDIF

RETURN cNotas

//------------------------------------------------------------------------------
// Liga una remision a la factura. Regresa la nota para el usuario ("" si ya
// estaba ligada a esta factura).
//------------------------------------------------------------------------------
STATIC FUNCTION RF_LigarUna( cFolioRem, dFechaRem, aTicketsFac, cUUID, cFolioFac, cClienteFac, cCajaFac )

   LOCAL aRem, hRem, aTicketsRem, cTicket, cFaltan := ""
   LOCAL aCargos, hCargo, nIdCargo := 0, nSaldo := 0, nImporte := 0, cEstatus := "", nAbonos
   LOCAL cError := "", lTrans := .F., oErr, cObs, cCliente

   aRem := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT id_cliente, clave_caja, folio_factura_rel, uuid_factura_rel " + ;
              "FROM remisiones_historico WHERE id_empresa=? AND folio_remision=? AND fecha_remision=? LIMIT 1", ;
              AppData:cIDCompany, cFolioRem, dFechaRem ) )
   IF ! HB_ISARRAY( aRem ) .OR. Len( aRem ) == 0
      RETURN ""
   ENDIF
   hRem     := aRem[ 1 ]
   cCliente := RF_Txt( hRem[ "id_cliente" ] )

   IF ! Empty( RF_Txt( hRem[ "folio_factura_rel" ] ) )
      IF Upper( RF_Txt( hRem[ "uuid_factura_rel" ] ) ) == cUUID
         RETURN ""
      ENDIF
      RETURN "Remisión " + cFolioRem + ": ya está ligada a la factura " + RF_Txt( hRem[ "folio_factura_rel" ] ) + ;
             ". No se cambió nada: revísela."
   ENDIF

   IF ! Empty( cClienteFac ) .AND. ! Empty( cCliente ) .AND. !( cCliente == cClienteFac )
      RETURN "Remisión " + cFolioRem + ": es de otro cliente (" + cCliente + "). No se ligó: revísela."
   ENDIF
   IF ! Empty( cCajaFac ) .AND. ! Empty( RF_Txt( hRem[ "clave_caja" ] ) ) .AND. !( RF_Txt( hRem[ "clave_caja" ] ) == cCajaFac )
      RETURN "Remisión " + cFolioRem + ": el ticket es de otra caja (" + RF_Txt( hRem[ "clave_caja" ] ) + "). No se ligó: revísela."
   ENDIF

   // Todos los tickets de la remision deben estar en la factura.
   aTicketsRem := RF_TicketsRemision( cFolioRem, dFechaRem )
   FOR EACH cTicket IN aTicketsRem
      IF AScan( aTicketsFac, cTicket ) == 0
         cFaltan += IIF( Empty( cFaltan ), "", ", " ) + cTicket
      ENDIF
   NEXT
   IF ! Empty( cFaltan )
      RETURN "Remisión " + cFolioRem + ": la factura no trae todos sus tickets (faltan " + cFaltan + "). " + ;
             "No se ligó: revísela."
   ENDIF

   // Cargo de la remision en CxC.
   aCargos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                 "SELECT id_fila, importe_cargo, saldo_documento, estatus FROM mov_clientes_detalle " + ;
                 "WHERE id_empresa=? AND tipo_movimiento='CARGO' AND origen='REMISION' " + ;
                 "AND COALESCE(estatus,'')<>'CANCELADO' AND folio_factura=?", ;
                 AppData:cIDCompany, cFolioRem ) )
   IF ! HB_ISARRAY( aCargos )
      aCargos := {}
   ENDIF
   IF Len( aCargos ) > 1
      RETURN "Remisión " + cFolioRem + ": tiene " + hb_NToS( Len( aCargos ) ) + " cargos en CxC. No se ligó: revísela."
   ENDIF
   IF Len( aCargos ) == 1
      hCargo   := aCargos[ 1 ]
      nIdCargo := RF_Num( hCargo[ "id_fila" ] )
      nImporte := RF_Num( hCargo[ "importe_cargo" ] )
      nSaldo   := Round( RF_Num( hCargo[ "saldo_documento" ] ), 2 )
      cEstatus := RF_Txt( hCargo[ "estatus" ] )
      nAbonos  := Round( RF_Num( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                     "SELECT COALESCE(SUM(importe_abono),0) FROM mov_clientes_detalle " + ;
                     "WHERE id_empresa=? AND tipo_movimiento='ABONO' AND id_fila_relacionada=? " + ;
                     "AND COALESCE(estatus,'')<>'CANCELADO'", AppData:cIDCompany, nIdCargo ) ) ), 2 )
      IF nAbonos > 0.005 .OR. nSaldo < nImporte - 0.005
         RETURN "Remisión " + cFolioRem + ": su cargo en CxC ya tiene abonos (" + ;
                AllTrim( Transform( nAbonos, "999,999,999.99" ) ) + ") y la factura " + cFolioFac + ;
                " tiene su propio cargo. No se cerró nada: lo decide la contadora."
      ENDIF
   ENDIF

   cObs := TextoObservacionCxC( "FACTURADA EN " + cFolioFac + " UUID " + cUUID )

   TRY
      IF ! AppData:oMySQLMain:BeginTrans()
         cError := "No se pudo iniciar la transacción."
         BREAK
      ENDIF
      lTrans := .T.

      IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
              "UPDATE remisiones_historico SET folio_factura_rel=?, uuid_factura_rel=? " + ;
              "WHERE id_empresa=? AND folio_remision=? AND fecha_remision=? " + ;
              "AND COALESCE(folio_factura_rel,'')=''", ;
              cFolioFac, cUUID, AppData:cIDCompany, cFolioRem, dFechaRem ) ) .OR. ;
         AppData:oMySQLMain:nAffectedRows != 1
         cError := "No se pudo marcar la remisión: " + hb_ValToStr( AppData:oMySQLMain:cLastError )
         BREAK
      ENDIF

      IF nIdCargo > 0
         IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
                 "INSERT INTO cxc_bitacora_ajustes ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, " + ;
                 "folio_factura, uuid, categoria, importe, saldo_anterior, estatus_anterior, saldo_nuevo, " + ;
                 "estatus_nuevo, usuario, observacion ) " + ;
                 "VALUES ( ?, ?, NOW(), ?, 'CARGO_CERRADO', ?, ?, ?, ?, ?, ?, ?, ?, 0, 'CANCELADO', ?, ? )", ;
                 AppData:cIDCompany, Left( "REMFAC-" + cFolioFac, 40 ), RF_ORIGEN, nIdCargo, nIdCargo, ;
                 cFolioRem, cUUID, RF_CATEGORIA, nSaldo, nSaldo, cEstatus, ;
                 Left( GetEnv( "USERNAME" ), 30 ), Left( "FACTURA " + cFolioFac, 250 ) ) )
            cError := "No se pudo grabar la bitácora: " + hb_ValToStr( AppData:oMySQLMain:cLastError )
            BREAK
         ENDIF
         IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
                 "UPDATE mov_clientes_detalle SET estatus='CANCELADO', saldo_documento=0, " + ;
                 "observaciones=RIGHT( CONCAT_WS( ' | ', observaciones, ? ), 500 ) " + ;
                 "WHERE id_empresa=? AND id_fila=? AND tipo_movimiento='CARGO' " + ;
                 "AND COALESCE(estatus,'')<>'CANCELADO'", ;
                 cObs, AppData:cIDCompany, nIdCargo ) ) .OR. ;
            AppData:oMySQLMain:nAffectedRows != 1
            cError := "No se pudo cerrar el cargo de la remisión: " + hb_ValToStr( AppData:oMySQLMain:cLastError )
            BREAK
         ENDIF
      ENDIF

      IF ! AppData:oMySQLMain:CommitTrans()
         cError := "No se pudo confirmar la transacción."
         BREAK
      ENDIF
      lTrans := .F.

   CATCH oErr
      IF Empty( cError ) .AND. HB_ISOBJECT( oErr )
         cError := hb_ValToStr( oErr:Description )
      ENDIF
   END TRY

   IF lTrans
      AppData:oMySQLMain:RollBackTrans()
   ENDIF

   IF ! Empty( cError )
      RETURN "Remisión " + cFolioRem + ": " + cError + " No se cambió nada."
   ENDIF

   IF nIdCargo > 0
      ActualizarMaestroCxC( cCliente )
      RETURN "Remisión " + cFolioRem + ": FACTURADA; su cargo en CxC (" + ;
             AllTrim( Transform( nSaldo, "999,999,999.99" ) ) + ") se cerró, la deuda queda en la factura " + cFolioFac + "."
   ENDIF

RETURN "Remisión " + cFolioRem + ": FACTURADA (no tenía cargo en CxC)."

//------------------------------------------------------------------------------
FUNCTION RevertirRemisionesFactura( cUUID )

   LOCAL aRem, hRem, aBit, hBit, cFolioRem, dFechaRem, cNotas := "", nIdCargo
   LOCAL nImporte, nAbonado, nSaldo, cEstatus, cObs, aClientes := {}, cCliente
   LOCAL aTickets := {}, cTicket, aOtras, hOtra, cError, lTrans, oErr

   cUUID := Upper( AllTrim( hb_ValToStr( cUUID ) ) )
   IF Empty( cUUID ) .OR. cUUID == "NIL" .OR. ! RF_HayLiga()
      RETURN ""
   ENDIF

   aRem := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT folio_remision, fecha_remision, id_cliente FROM remisiones_historico " + ;
              "WHERE id_empresa=? AND uuid_factura_rel=?", AppData:cIDCompany, cUUID ) )
   IF ! HB_ISARRAY( aRem ) .OR. Len( aRem ) == 0
      RETURN ""
   ENDIF

   cObs := TextoObservacionCxC( "FACTURA CANCELADA UUID " + cUUID + ": CARGO REACTIVADO" )

   FOR EACH hRem IN aRem
      cFolioRem := RF_Txt( hRem[ "folio_remision" ] )
      dFechaRem := RF_Fecha( hRem[ "fecha_remision" ] )
      cCliente  := RF_Txt( hRem[ "id_cliente" ] )
      cError    := ""
      lTrans    := .F.

      TRY
         IF ! AppData:oMySQLMain:BeginTrans()
            cError := "No se pudo iniciar la transacción."
            BREAK
         ENDIF
         lTrans := .T.

         IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
                 "UPDATE remisiones_historico SET folio_factura_rel=NULL, uuid_factura_rel=NULL " + ;
                 "WHERE id_empresa=? AND folio_remision=? AND fecha_remision=? AND uuid_factura_rel=?", ;
                 AppData:cIDCompany, cFolioRem, dFechaRem, cUUID ) )
            cError := "No se pudo quitar la factura de la remisión: " + hb_ValToStr( AppData:oMySQLMain:cLastError )
            BREAK
         ENDIF

         // Cargos que cerro esta factura (bitacora sin revertir).
         aBit := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                    "SELECT id, id_cargo FROM cxc_bitacora_ajustes " + ;
                    "WHERE id_empresa=? AND origen=? AND accion='CARGO_CERRADO' AND uuid=? " + ;
                    "AND folio_factura=? AND revertido='N'", ;
                    AppData:cIDCompany, RF_ORIGEN, cUUID, cFolioRem ) )
         IF ! HB_ISARRAY( aBit )
            aBit := {}
         ENDIF
         FOR EACH hBit IN aBit
            nIdCargo := RF_Num( hBit[ "id_cargo" ] )
            nImporte := Round( RF_Num( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                           "SELECT importe_cargo FROM mov_clientes_detalle WHERE id_empresa=? AND id_fila=? " + ;
                           "AND tipo_movimiento='CARGO'", AppData:cIDCompany, nIdCargo ) ) ), 2 )
            nAbonado := Round( RF_Num( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                           "SELECT COALESCE(SUM(importe_abono),0) FROM mov_clientes_detalle " + ;
                           "WHERE id_empresa=? AND tipo_movimiento='ABONO' AND id_fila_relacionada=? " + ;
                           "AND COALESCE(estatus,'')<>'CANCELADO'", AppData:cIDCompany, nIdCargo ) ) ), 2 )
            nSaldo := Round( nImporte - nAbonado, 2 )
            IF Abs( nSaldo ) < 0.01
               nSaldo := 0
            ENDIF
            DO CASE
            CASE nSaldo == 0
               cEstatus := "LIQUIDADA"
            CASE nAbonado > 0
               cEstatus := "PARCIAL"
            OTHERWISE
               cEstatus := "PENDIENTE"
            ENDCASE
            IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
                    "UPDATE mov_clientes_detalle SET estatus=?, saldo_documento=?, " + ;
                    "observaciones=RIGHT( CONCAT_WS( ' | ', observaciones, ? ), 500 ) " + ;
                    "WHERE id_empresa=? AND id_fila=? AND tipo_movimiento='CARGO'", ;
                    cEstatus, nSaldo, cObs, AppData:cIDCompany, nIdCargo ) ) .OR. ;
               ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
                    "UPDATE cxc_bitacora_ajustes SET revertido='S', fecha_reversa=NOW(), usuario_reversa=? " + ;
                    "WHERE id=?", Left( GetEnv( "USERNAME" ), 30 ), RF_Num( hBit[ "id" ] ) ) )
               cError := "No se pudo reactivar el cargo de la remisión: " + hb_ValToStr( AppData:oMySQLMain:cLastError )
               BREAK
            ENDIF
            cNotas += IIF( Empty( cNotas ), "", CRLF ) + "Remisión " + cFolioRem + ": su cargo en CxC se reactivó (" + ;
                      AllTrim( Transform( nSaldo, "999,999,999.99" ) ) + ")."
         NEXT

         IF ! AppData:oMySQLMain:CommitTrans()
            cError := "No se pudo confirmar la transacción."
            BREAK
         ENDIF
         lTrans := .F.

      CATCH oErr
         IF Empty( cError ) .AND. HB_ISOBJECT( oErr )
            cError := hb_ValToStr( oErr:Description )
         ENDIF
      END TRY

      IF lTrans
         AppData:oMySQLMain:RollBackTrans()
      ENDIF

      IF ! Empty( cError )
         cNotas += IIF( Empty( cNotas ), "", CRLF ) + "Remisión " + cFolioRem + ": " + cError + " Revísela."
         LOOP
      ENDIF

      cNotas += IIF( Empty( cNotas ), "", CRLF ) + "Remisión " + cFolioRem + ": ya no está facturada."
      IF ! Empty( cCliente ) .AND. AScan( aClientes, cCliente ) == 0
         AAdd( aClientes, cCliente )
      ENDIF
      FOR EACH cTicket IN RF_TicketsRemision( cFolioRem, dFechaRem )
         IF AScan( aTickets, cTicket ) == 0
            AAdd( aTickets, cTicket )
         ENDIF
      NEXT
   NEXT

   FOR EACH cCliente IN aClientes
      ActualizarMaestroCxC( cCliente )
   NEXT

   // Otra factura vigente con esos tickets (p. ej. la sustituta): se vuelve a ligar.
   IF Len( aTickets ) > 0
      aOtras := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                   "SELECT DISTINCT f.uuid FROM facturas_historico f " + ;
                   "JOIN facturas_detalle d ON d.id_empresa=f.id_empresa AND d.folio_factura=f.folio_factura " + ;
                   "WHERE f.id_empresa=? AND f.tipo_comprobante='I' AND f.estatus='T' " + ;
                   "AND COALESCE(f.uuid,'')<>'' AND UPPER(f.uuid)<>? AND f.fecha_factura>=? " + ;
                   "AND TRIM(d.matricula_alumno) IN (" + RF_ListaSQL( aTickets ) + ")", ;
                   AppData:cIDCompany, cUUID, Date() - 400 ) )
      IF HB_ISARRAY( aOtras )
         FOR EACH hOtra IN aOtras
            cError := LigarRemisionesFactura( RF_Txt( hOtra[ "uuid" ] ), .F. )
            IF ! Empty( cError )
               cNotas += CRLF + cError
            ENDIF
         NEXT
      ENDIF
   ENDIF

RETURN cNotas

//------------------------------------------------------------------------------
// .T. si la base tiene remisiones con factura relacionada (paso 21) y la
// bitacora de CxC (paso 19). Se revisa una vez por sesion.
//------------------------------------------------------------------------------
STATIC FUNCTION RF_HayLiga()

   IF s_lHayLiga == NIL
      TRY
         s_lHayLiga := Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( ;
                          "SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() " + ;
                          "AND ( ( TABLE_NAME='remisiones_historico' AND COLUMN_NAME='uuid_factura_rel' ) " + ;
                          "OR ( TABLE_NAME='cxc_bitacora_ajustes' AND COLUMN_NAME='revertido' ) )" ) ) ) == 2
      CATCH
         s_lHayLiga := .F.
      END TRY
   ENDIF

RETURN s_lHayLiga

//------------------------------------------------------------------------------
// Tickets (texto sin ceros a la izquierda) de las partidas de una factura.
//------------------------------------------------------------------------------
STATIC FUNCTION RF_TicketsFactura( cFolioFac )

   LOCAL aFilas := AppData:oMySQLMain:QueryArray( AppData:oMySQLMain:BuildSQLSt( ;
                      "SELECT DISTINCT TRIM(matricula_alumno) FROM facturas_detalle " + ;
                      "WHERE id_empresa=? AND folio_factura=?", AppData:cIDCompany, cFolioFac ) )

RETURN RF_TicketsDeFilas( aFilas )

//------------------------------------------------------------------------------
STATIC FUNCTION RF_TicketsRemision( cFolioRem, dFechaRem )

   LOCAL aFilas := AppData:oMySQLMain:QueryArray( AppData:oMySQLMain:BuildSQLSt( ;
                      "SELECT DISTINCT TRIM(matricula_alumno) FROM remisiones_detalle " + ;
                      "WHERE id_empresa=? AND folio_remision=? AND fecha_remision=?", ;
                      AppData:cIDCompany, cFolioRem, dFechaRem ) )

RETURN RF_TicketsDeFilas( aFilas )

//------------------------------------------------------------------------------
// Solo tickets numericos mayores que 0, como texto (Val -> hb_NToS).
//------------------------------------------------------------------------------
STATIC FUNCTION RF_TicketsDeFilas( aFilas )

   LOCAL aTickets := {}, aFila, cValor, nI, lNum, cTicket

   IF ! HB_ISARRAY( aFilas )
      RETURN aTickets
   ENDIF
   FOR EACH aFila IN aFilas
      cValor := RF_Txt( aFila[ 1 ] )
      lNum   := ! Empty( cValor ) .AND. Len( cValor ) <= 10
      FOR nI := 1 TO Len( cValor )
         IF ! IsDigit( SubStr( cValor, nI, 1 ) )
            lNum := .F.
            EXIT
         ENDIF
      NEXT
      IF lNum .AND. Val( cValor ) > 0
         cTicket := hb_NToS( Val( cValor ) )
         IF AScan( aTickets, cTicket ) == 0
            AAdd( aTickets, cTicket )
         ENDIF
      ENDIF
   NEXT

RETURN aTickets

//------------------------------------------------------------------------------
// Lista para IN (...): cada ticket tal cual y con ceros a la izquierda no se
// usa (matricula_alumno se graba con HB_NToS). Solo digitos: sin riesgo de SQL.
//------------------------------------------------------------------------------
STATIC FUNCTION RF_ListaSQL( aTickets )

   LOCAL cLista := "", cTicket

   FOR EACH cTicket IN aTickets
      cLista += IIF( Empty( cLista ), "", "," ) + "'" + cTicket + "'"
   NEXT

RETURN cLista

//------------------------------------------------------------------------------
STATIC FUNCTION RF_Txt( x )

   IF x == NIL
      RETURN ""
   ENDIF
   IF HB_ISCHAR( x )
      RETURN AllTrim( x )
   ENDIF

RETURN AllTrim( hb_ValToStr( x ) )

//------------------------------------------------------------------------------
STATIC FUNCTION RF_Num( x )

   IF HB_ISNUMERIC( x )
      RETURN x
   ENDIF

RETURN Val( RF_Txt( x ) )

//------------------------------------------------------------------------------
STATIC FUNCTION RF_Fecha( x )

   IF HB_ISDATE( x )
      RETURN x
   ENDIF
   IF HB_ISDATETIME( x )
      RETURN hb_TToD( x )
   ENDIF
   x := RF_Txt( x )
   IF Len( x ) >= 10 .AND. SubStr( x, 5, 1 ) == "-"
      RETURN hb_SToD( StrTran( Left( x, 10 ), "-", "" ) )
   ENDIF

RETURN CToD( x )
