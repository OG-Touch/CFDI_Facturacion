/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModMovimientosCxC.prg
 * Descripción:
 * Autor:
 * Fecha: 21/10/2026
 */

#include "Xailer.ch"

CLASS TFormMovimientosCxC FROM TForm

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
   COMPONENT oED_Desde
   COMPONENT oLabel5
   COMPONENT oED_Hasta
   COMPONENT oShape4
   COMPONENT oBrwMovtos
   COMPONENT oBtnTodos
   COMPONENT oShape5
   COMPONENT oBtnVerPagos
   COMPONENT oBtnRegresar
   COMPONENT oSQLMovtos
   COMPONENT oBrwMovtosColumn5
   COMPONENT oBtnFiltrarFechas
   COMPONENT oBtnVerRelacionCxC

   DATA dDesdeActual INIT CToD( "" )
   DATA dHastaActual INIT CToD( "" )

   DATA cIdCliente
   DATA cNombreCliente
   DATA cRFCCliente

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormShow( oSender )
   METHOD BtnFiltrarFechasClick( oSender )
   METHOD CargarMovimientosCxC()
   METHOD BtnTodosClick( oSender )
   METHOD BtnVerPagosClick( oSender )
   METHOD BtnVerRelacionCxCClick( oSender )
   METHOD BrwMovtosDrawCell( oSender, @cText, @nClrText, @nClrPane, lHighLite, hDC, aRect )

ENDCLASS

#include "ModMovimientosCxC.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormMovimientosCxC
   LOCAL cSQL, cSQLQuery

   ::oNE_ClaveCliente:Value := ::cIdCliente
   ::oLB_NombreCliente:cText:= ::cNombreCliente
   ::oNE_RFC:Value          := ::cRFCCliente

   ::CargarMovimientosCxC()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormMovimientosCxC

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFiltrarFechasClick( oSender ) CLASS TFormMovimientosCxC
  LOCAL dDesde := ::oED_Desde:Value
  LOCAL dHasta := ::oED_Hasta:Value

  IF ! Empty( dDesde ) .AND. ! Empty( dHasta )

     IF dDesde > dHasta
        AvisoGrande( "La fecha Desde no puede ser mayor que la fecha Hasta.", ;
                 "Movimientos de CxC" )
        ::oED_Desde:SetFocus()
        RETURN NIL
     ENDIF

  ENDIF

  ::CargarMovimientosCxC( dDesde, dHasta )

RETURN Nil

//------------------------------------------------------------------------------
METHOD CargarMovimientosCxC( dDesde, dHasta ) CLASS TFormMovimientosCxC

   LOCAL cSQL, cSQLQuery

   DEFAULT dDesde TO CToD( "" )
   DEFAULT dHasta TO CToD( "" )

   ::dDesdeActual := dDesde
   ::dHastaActual := dHasta

   cSQL := ;
      "SELECT id_fila, id_pago, " + ;
      "CASE " + ;
      "   WHEN tipo_movimiento = 'CARGO' THEN fecha_factura " + ;
      "   ELSE fecha_movimiento " + ;
      "END AS fecha, " + ;
      "tipo_movimiento, folio_factura, concepto, " + ;
      "importe_cargo, importe_abono, saldo_documento, " + ;
      "num_parcialidad, estatus, uuid, id_cliente, observaciones " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "AND id_cliente = ? "

   // ------------------------------------------------------------
   // Filtro opcional por fechas.
   // ------------------------------------------------------------
   IF ! Empty( dDesde )

      cSQL += ;
         "AND ((tipo_movimiento = 'CARGO' AND fecha_factura >= ?) " + ;
         "OR (tipo_movimiento <> 'CARGO' AND fecha_movimiento >= ?)) "

   ENDIF

   IF ! Empty( dHasta )

      cSQL += ;
         "AND ((tipo_movimiento = 'CARGO' AND fecha_factura <= ?) " + ;
         "OR (tipo_movimiento <> 'CARGO' AND fecha_movimiento <= ?)) "

   ENDIF

   // ------------------------------------------------------------
   // Orden cronológico real de los movimientos.
   //
   // fecha:
   //    Ordena primero por el día del movimiento.
   //
   // id_fila:
   //    Dentro del mismo día conserva el orden real de creación:
   //       CARGO
   //       ABONO / PAGO
   //       ABONO / NC
   //       ABONO / NC
   //
   // No ordenar por folio_factura porque las NC tienen su propio
   // folio y quedarían separadas del orden cronológico.
   // ------------------------------------------------------------
   cSQL += ;
      "ORDER BY fecha ASC, id_fila ASC"

   // ------------------------------------------------------------
   // Construir SQL según los parámetros utilizados.
   // ------------------------------------------------------------
   DO CASE

   CASE ! Empty( dDesde ) .AND. ! Empty( dHasta )

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         cSQL, ;
         AppData:cIDCompany, ;
         ::oNE_ClaveCliente:Value, ;
         dDesde, ;
         dHasta )

   CASE ! Empty( dDesde )

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         cSQL, ;
         AppData:cIDCompany, ;
         ::oNE_ClaveCliente:Value, ;
         dDesde )

   CASE ! Empty( dHasta )

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         cSQL, ;
         AppData:cIDCompany, ;
         ::oNE_ClaveCliente:Value, ;
         dHasta )

   OTHERWISE

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         cSQL, ;
         AppData:cIDCompany, ;
         ::oNE_ClaveCliente:Value )

   ENDCASE

   // ------------------------------------------------------------
   // Abrir movimientos.
   // ------------------------------------------------------------
   WITH OBJECT ::oSQLMovtos

      :oDataSource := AppData:oMySQLMain
      :cSelect     := cSQLQuery

      IF :lOpen
         :Close()
      ENDIF

      :lOpen := .T.

      IF ! :lOpen

         Wait_Off()

         AvisoGrande( ;
            "ERROR: No es posible abrir archivo de movimientos de CxC", ;
            "Error de conexion.." )

         RETURN .F.

      ENDIF

   END WITH

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnTodosClick( oSender ) CLASS TFormMovimientosCxC

  ::oED_Desde:Value := CToD( "" )
  ::oED_Hasta:Value := CToD( "" )

  ::CargarMovimientosCxC()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVerPagosClick( oSender ) CLASS TFormMovimientosCxC
  LOCAL nIdPago,oFormPago

  IF ! ::oSQLMovtos:lOpen .OR. ::oSQLMovtos:Eof()
     RETURN NIL
  ENDIF

  IF ::oSQLMovtos:tipo_movimiento <> "ABONO"
     InfoGrande( "El movimiento seleccionado no corresponde a un pago.", ;
              "Movimientos de CxC" )
     RETURN NIL
  ENDIF

  nIdPago:= ::oSQLMovtos:id_pago

  IF nIdPago == NIL .OR. nIdPago <= 0
     AvisoGrande( "El movimiento no tiene asociado un ID de pago.", ;
              "Movimientos de CxC" )
     RETURN NIL
  ENDIF

  WITH OBJECT oFormPago:= TFormDetallePagoCxC()
       :nIdPago:= nIdPago
       :New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
       ENDIF
  END WITH

   IF oFormPago:lPagoCancelado
      ::CargarMovimientosCxC( ::dDesdeActual, ::dHastaActual )
   ENDIF

  ::oBrwMovtos:Redraw()
  ::SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVerRelacionCxCClick( oSender ) CLASS TFormMovimientosCxC
   LOCAL oForm

   IF ::oSQLMovtos:Eof() .OR. ::oSQLMovtos:Bof()
      InfoGrande( "No hay un movimiento seleccionado." )
      RETURN NIL
   ENDIF

   IF Upper( AllTrim( ::oSQLMovtos:tipo_movimiento ) ) != "CARGO"
      InfoGrande( "Seleccione un CARGO de factura o remisión." )
      RETURN NIL
   ENDIF

   WITH OBJECT oForm := TFormVerComplementoPago():New( Self )
      :ShowModal()
   END WITH

RETURN NIL

//------------------------------------------------------------------------------

//------------------------------------------------------------------------------
// Resalta los movimientos que tienen observaciones.
METHOD BrwMovtosDrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormMovimientosCxC

   // Fondo amarillo con letra negra: el renglon seleccionado trae letra
   // blanca en todas sus celdas y sobre el amarillo no se veia. La celda del
   // cursor (lHighLite) conserva los colores de la seleccion.
   IF ! lHighLite .AND. ValType( ::oSQLMovtos:observaciones ) == "C" .AND. ! Empty( ::oSQLMovtos:observaciones )
      nClrPane := RGB( 255, 243, 205 )
      nClrText := clBlack
   ENDIF

   // Cancelado en rojo, igual que SIA.
   IF ! lHighLite .AND. Upper( AllTrim( hb_ValToStr( ::oSQLMovtos:estatus ) ) ) == "CANCELADO"
      nClrText := ClrCancelado()
   ENDIF

RETURN Nil
