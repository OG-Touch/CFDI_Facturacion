/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModComplementosCxC.prg
 * Descripción: Generar UN complemento de pago (REP) para varios pagos
 *              PENDIENTES del mismo cliente, marcados con casilla.
 * Autor:
 * Fecha: 18/11/2026
 */

#include "Xailer.ch"

// Posiciones de los campos de ::oMemPagos (orden de AddField).
#define PG_SEL         1
#define PG_ID_PAGO     2
#define PG_FECHA       3
#define PG_FORMA       4
#define PG_REFERENCIA  5
#define PG_IMPORTE     6
#define PG_FACTURAS    7
#define PG_REMISIONES  8
#define PG_LIMITE      9

CLASS TFormComplementosCxC FROM TForm

   // Clave SAT de forma de pago -> nombre (cat_formaspago).
   DATA hFormasPago INIT { => }

   // Folio generado que se pidio timbrar ahora: lo timbra Cobranza PPD al cerrar.
   DATA cFolioTimbrar INIT ""

   COMPONENT oMemClientes
   COMPONENT oMemPagos
   COMPONENT oSH_Titulo
   COMPONENT oLB_Titulo
   COMPONENT oSH_Botones
   COMPONENT oBtnCerrar
   COMPONENT oBtnGenerar
   COMPONENT oBtnMarcarTodos
   COMPONENT oBtnDesmarcar
   COMPONENT oLB_Resumen
   COMPONENT oSH_Clientes
   COMPONENT oLB_Clientes
   COMPONENT oBrwClientes
   COMPONENT oSH_Pagos
   COMPONENT oLB_Cliente
   COMPONENT oLB_Ayuda
   COMPONENT oBrwPagos

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormShow( oSender )
   METHOD BrwClientesChange( oSender, lBookMarkChanged )
   METHOD BrwPagosSelGetData( oSender, Value, nImage )
   METHOD BrwPagosDrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect )
   METHOD BrwPagosDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwPagosKeyDown( oSender, nKey, nFlags )
   METHOD BtnMarcarTodosClick( oSender )
   METHOD BtnDesmarcarClick( oSender )
   METHOD BtnGenerarClick( oSender )
   METHOD BtnCerrarClick( oSender )

   METHOD CargarClientes()
   METHOD CargarPagos()
   METHOD MarcarPago()
   METHOD MarcarTodos( lMarcar )
   METHOD ActualizarResumen()

ENDCLASS

#include "ModComplementosCxC.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormComplementosCxC

   LOCAL aFormas, aForma

   HB_SYMBOL_UNUSED( oSender )

   // ------------------------------------------------------------
   // Clientes con pagos PENDIENTES (sin complemento).
   // ------------------------------------------------------------
   WITH OBJECT ::oMemClientes

      WITH OBJECT :AddField( "cl_id_cliente" )
         :cType := "C"
         :nLen  := 20
      END WITH

      WITH OBJECT :AddField( "cl_nombre" )
         :cType := "C"
         :nLen  := 150
      END WITH

      WITH OBJECT :AddField( "cl_rfc" )
         :cType := "C"
         :nLen  := 15
      END WITH

      WITH OBJECT :AddField( "cl_pagos" )
         :cType := "N"
         :nLen  := 6
      END WITH

      WITH OBJECT :AddField( "cl_total" )
         :cType := "N"
         :nLen  := 15
         :nDec  := 2
      END WITH

      :Open()

   END WITH

   // ------------------------------------------------------------
   // Pagos del cliente. El orden de los campos es el de PG_*.
   // pg_sel: "S" marcado, "N" sin marcar, "-" no se puede marcar
   // (solo remisiones).
   // ------------------------------------------------------------
   WITH OBJECT ::oMemPagos

      WITH OBJECT :AddField( "pg_sel" )
         :cType := "C"
         :nLen  := 1
      END WITH

      WITH OBJECT :AddField( "pg_id_pago" )
         :cType := "N"
         :nLen  := 10
      END WITH

      WITH OBJECT :AddField( "pg_fecha" )
         :cType := "D"
         :nLen  := 10
      END WITH

      WITH OBJECT :AddField( "pg_forma" )
         :cType := "C"
         :nLen  := 60
      END WITH

      WITH OBJECT :AddField( "pg_referencia" )
         :cType := "C"
         :nLen  := 60
      END WITH

      WITH OBJECT :AddField( "pg_importe" )
         :cType := "N"
         :nLen  := 15
         :nDec  := 2
      END WITH

      WITH OBJECT :AddField( "pg_facturas" )
         :cType := "N"
         :nLen  := 15
         :nDec  := 2
      END WITH

      WITH OBJECT :AddField( "pg_remisiones" )
         :cType := "N"
         :nLen  := 15
         :nDec  := 2
      END WITH

      WITH OBJECT :AddField( "pg_limite" )
         :cType := "D"
         :nLen  := 10
      END WITH

      :Open()

   END WITH

   // ------------------------------------------------------------
   // Nombres de las formas de pago del SAT.
   // ------------------------------------------------------------
   aFormas := AppData:oMySQLMain:QueryArray( ;
      "SELECT id_formaspago, nombre_pago FROM cat_formaspago" )

   IF HB_ISARRAY( aFormas )
      FOR EACH aForma IN aFormas
         ::hFormasPago[ AllTrim( hb_ValToStr( aForma[ 1 ] ) ) ] := ;
            AllTrim( hb_ValToStr( aForma[ 2 ] ) )
      NEXT
   ENDIF

   ::CargarClientes()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormComplementosCxC

   HB_SYMBOL_UNUSED( oSender )

   // Con la ventana visible, refrescar para que se vean los renglones
   // del TMemDataSet sin esperar a que se presione una tecla.
   // Licencia de CxC: sin licencia vigente no se generan complementos.
   ::oBtnGenerar:lEnabled := CxCOperacionPermitida( .F. )

   IF ::oMemClientes:RecCount() > 0
      ::oMemClientes:GoTop()
   ENDIF
   ::oBrwClientes:Refresh()

   ::CargarPagos()

   IF ::oMemClientes:RecCount() == 0
      InfoGrande( "No hay pagos pendientes de complemento.", ;
               "Complemento de Pago" )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CargarClientes() CLASS TFormComplementosCxC

   LOCAL cSQL, aClientes, hCliente

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_cliente, " + ;
      "MAX(nombre_cliente) AS nombre_cliente, " + ;
      "MAX(rfc_cliente) AS rfc_cliente, " + ;
      "COUNT(*) AS pagos, " + ;
      "COALESCE(SUM(importe_pago),0) AS total " + ;
      "FROM mov_clientes_pagos " + ;
      "WHERE id_empresa = ? " + ;
      "AND estatus = 'PENDIENTE' " + ;
      "AND EXISTS ( SELECT 1 FROM mov_clientes_detalle a " + ;      // solo pagos con
      "WHERE a.id_empresa = mov_clientes_pagos.id_empresa " + ;     // abono a factura:
      "AND a.id_pago = mov_clientes_pagos.id_pago " + ;             // las remisiones
      "AND a.tipo_movimiento = 'ABONO' " + ;                         // no llevan REP
      "AND COALESCE(a.estatus,'') <> 'CANCELADO' " + ;
      "AND COALESCE(a.uuid,'') <> '' ) " + ;
      "GROUP BY id_cliente " + ;
      "ORDER BY nombre_cliente", ;
      AppData:cIdCompany )

   aClientes := AppData:oMySQLMain:QueryArrayHash( cSQL )

   ::oMemClientes:Zap()

   IF HB_ISARRAY( aClientes )
      FOR EACH hCliente IN aClientes
         ::oMemClientes:Append()
         ::oMemClientes:cl_id_cliente := TextoCxC( hCliente[ "id_cliente" ] )
         ::oMemClientes:cl_nombre     := TextoCxC( hCliente[ "nombre_cliente" ] )
         ::oMemClientes:cl_rfc        := TextoCxC( hCliente[ "rfc_cliente" ] )
         ::oMemClientes:cl_pagos      := NumeroCxC( hCliente[ "pagos" ] )
         ::oMemClientes:cl_total      := NumeroCxC( hCliente[ "total" ] )
         ::oMemClientes:Update()
      NEXT
   ENDIF

   IF ::oMemClientes:RecCount() > 0
      ::oMemClientes:GoTop()
   ENDIF

   ::oBrwClientes:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CargarPagos() CLASS TFormComplementosCxC

   LOCAL cSQL, aPagos, hPago, cIdCliente, cForma, nFacturas

   ::oMemPagos:Zap()

   IF ::oMemClientes:RecCount() == 0 .OR. ::oMemClientes:Eof()
      ::oLB_Cliente:cText := "Pagos sin complemento"
      ::oBrwPagos:Refresh()
      ::ActualizarResumen()
      RETURN Nil
   ENDIF

   cIdCliente := AllTrim( ::oMemClientes:cl_id_cliente )

   ::oLB_Cliente:cText := cIdCliente + "  " + AllTrim( ::oMemClientes:cl_nombre ) + ;
                          "   RFC: " + AllTrim( ::oMemClientes:cl_rfc )

   // ------------------------------------------------------------
   // Pagos PENDIENTES del cliente con lo aplicado a facturas (abonos
   // con UUID) y a remisiones (sin UUID). Solo lo de facturas entra
   // al complemento.
   // ------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT p.id_pago, p.fecha_pago, p.forma_pago, p.referencia, " + ;
      "p.importe_pago, " + ;
      "COALESCE(SUM(CASE WHEN COALESCE(a.uuid,'') <> '' " + ;
      "THEN a.importe_abono END),0) AS a_facturas, " + ;
      "COALESCE(SUM(CASE WHEN a.id_fila IS NOT NULL AND COALESCE(a.uuid,'') = '' " + ;
      "THEN a.importe_abono END),0) AS a_remisiones, " + ;
      "COUNT(CASE WHEN COALESCE(a.uuid,'') <> '' THEN 1 END) AS n_facturas " + ;
      "FROM mov_clientes_pagos p " + ;
      "LEFT JOIN mov_clientes_detalle a " + ;
      "ON a.id_empresa = p.id_empresa " + ;
      "AND a.id_pago = p.id_pago " + ;
      "AND a.tipo_movimiento = 'ABONO' " + ;
      "AND COALESCE(a.estatus,'') <> 'CANCELADO' " + ;
      "WHERE p.id_empresa = ? " + ;
      "AND p.id_cliente = ? " + ;
      "AND p.estatus = 'PENDIENTE' " + ;
      "GROUP BY p.id_pago, p.fecha_pago, p.forma_pago, p.referencia, p.importe_pago " + ;
      "ORDER BY p.fecha_pago, p.id_pago", ;
      AppData:cIdCompany, ;
      cIdCliente )

   aPagos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF HB_ISARRAY( aPagos )
      FOR EACH hPago IN aPagos

         cForma := TextoCxC( hPago[ "forma_pago" ] )
         IF hb_HHasKey( ::hFormasPago, cForma )
            cForma := cForma + " " + ::hFormasPago[ cForma ]
         ENDIF

         nFacturas := NumeroCxC( hPago[ "n_facturas" ] )

         // Pago solo de remisiones: no lleva complemento.
         IF nFacturas == 0
            LOOP
         ENDIF

         ::oMemPagos:Append()
         ::oMemPagos:pg_sel        := IIF( nFacturas > 0, "N", "-" )
         ::oMemPagos:pg_id_pago    := NumeroCxC( hPago[ "id_pago" ] )
         ::oMemPagos:pg_fecha      := hPago[ "fecha_pago" ]
         ::oMemPagos:pg_forma      := cForma
         ::oMemPagos:pg_referencia := IIF( ValType( hPago[ "referencia" ] ) $ "CM", ;
                                           AllTrim( hPago[ "referencia" ] ), "" )
         ::oMemPagos:pg_importe    := NumeroCxC( hPago[ "importe_pago" ] )
         ::oMemPagos:pg_facturas   := NumeroCxC( hPago[ "a_facturas" ] )
         ::oMemPagos:pg_remisiones := NumeroCxC( hPago[ "a_remisiones" ] )
         ::oMemPagos:pg_limite     := FechaLimiteREP( hPago[ "fecha_pago" ] )
         ::oMemPagos:Update()

      NEXT
   ENDIF

   IF ::oMemPagos:RecCount() > 0
      ::oMemPagos:GoTop()
   ENDIF

   ::oBrwPagos:Refresh()
   ::ActualizarResumen()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesChange( oSender, lBookMarkChanged ) CLASS TFormComplementosCxC

   HB_SYMBOL_UNUSED( oSender )

   IF lBookMarkChanged
      ::CargarPagos()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPagosSelGetData( oSender, Value, nImage ) CLASS TFormComplementosCxC

   HB_SYMBOL_UNUSED( oSender )

   DO CASE
   CASE Value == "S"
      nImage := 1
      Value  := ""
   CASE Value == "N"
      nImage := 2
      Value  := ""
   OTHERWISE
      // Solo remisiones: sin casilla.
      Value  := ""
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPagosDrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormComplementosCxC

   HB_SYMBOL_UNUSED( oSender )

   IF ::oMemPagos:RecCount() == 0
      RETURN Nil
   ENDIF

   // Celda del cursor: se dejan los colores de la seleccion (letra blanca
   // sobre azul). Las demas celdas del renglon seleccionado tambien traen letra
   // blanca: con fondo rosa se pone letra negra.
   IF lHighLite
      RETURN Nil
   ENDIF

   // Ya paso la fecha limite del REP (dia 5 del mes siguiente).
   IF ! Empty( ::oMemPagos:pg_limite ) .AND. ::oMemPagos:pg_limite < Date()
      nClrPane := RGB( 255, 221, 221 )
      nClrText := clBlack
   ENDIF

   // Solo remisiones: en gris (no entra al complemento).
   IF ::oMemPagos:pg_sel == "-"
      nClrText := RGB( 140, 140, 140 )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPagosDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormComplementosCxC

   HB_SYMBOL_UNUSED( oSender )

   ::MarcarPago()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPagosKeyDown( oSender, nKey, nFlags ) CLASS TFormComplementosCxC

   HB_SYMBOL_UNUSED( oSender )

   IF nKey == VK_SPACE
      ::MarcarPago()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD MarcarPago() CLASS TFormComplementosCxC

   IF ::oMemPagos:RecCount() == 0 .OR. ::oMemPagos:Eof()
      RETURN Nil
   ENDIF

   IF ::oMemPagos:pg_sel == "-"
      InfoGrande( "El pago " + hb_NToS( ::oMemPagos:pg_id_pago ) + ;
               " solo tiene remisiones: no lleva complemento de pago.", ;
               "Complemento de Pago" )
      RETURN Nil
   ENDIF

   ::oMemPagos:Edit()
   ::oMemPagos:pg_sel := IIF( ::oMemPagos:pg_sel == "S", "N", "S" )
   ::oMemPagos:Update()

   ::oBrwPagos:Refresh()
   ::ActualizarResumen()

RETURN Nil

//------------------------------------------------------------------------------
METHOD MarcarTodos( lMarcar ) CLASS TFormComplementosCxC

   LOCAL aRegistro

   FOR EACH aRegistro IN ::oMemPagos:aData
      IF aRegistro[ PG_SEL ] != "-"
         aRegistro[ PG_SEL ] := IIF( lMarcar, "S", "N" )
      ENDIF
   NEXT

   IF ::oMemPagos:RecCount() > 0
      ::oMemPagos:GoTop()
   ENDIF

   ::oBrwPagos:Refresh()
   ::ActualizarResumen()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnMarcarTodosClick( oSender ) CLASS TFormComplementosCxC

   HB_SYMBOL_UNUSED( oSender )

   ::MarcarTodos( .T. )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDesmarcarClick( oSender ) CLASS TFormComplementosCxC

   HB_SYMBOL_UNUSED( oSender )

   ::MarcarTodos( .F. )

RETURN Nil

//------------------------------------------------------------------------------
METHOD ActualizarResumen() CLASS TFormComplementosCxC

   LOCAL aRegistro
   LOCAL nMarcados := 0, nFacturas := 0, nRemisiones := 0

   FOR EACH aRegistro IN ::oMemPagos:aData
      IF aRegistro[ PG_SEL ] == "S"
         nMarcados++
         nFacturas   += NumeroCxC( aRegistro[ PG_FACTURAS ] )
         nRemisiones += NumeroCxC( aRegistro[ PG_REMISIONES ] )
      ENDIF
   NEXT

   ::oLB_Resumen:cText := "Marcados: " + hb_NToS( nMarcados ) + ;
      "    Complemento: " + AllTrim( Transform( nFacturas, "999,999,999.99" ) ) + ;
      IIF( nRemisiones > 0, ;
           "    Remisiones (no entra): " + AllTrim( Transform( nRemisiones, "999,999,999.99" ) ), ;
           "" )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGenerarClick( oSender ) CLASS TFormComplementosCxC

   LOCAL aRegistro, aIdPagos := {}, aVencidos := {}
   LOCAL nFacturas := 0, nRemisiones := 0
   LOCAL lTransaccion := .F.
   LOCAL cFolio := "", lGenerado := .F.
   LOCAL oError, cDetalle, cAviso

   HB_SYMBOL_UNUSED( oSender )

   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   FOR EACH aRegistro IN ::oMemPagos:aData
      IF aRegistro[ PG_SEL ] == "S"
         AAdd( aIdPagos, NumeroCxC( aRegistro[ PG_ID_PAGO ] ) )
         nFacturas   += NumeroCxC( aRegistro[ PG_FACTURAS ] )
         nRemisiones += NumeroCxC( aRegistro[ PG_REMISIONES ] )
         IF ! Empty( aRegistro[ PG_LIMITE ] ) .AND. aRegistro[ PG_LIMITE ] < Date()
            AAdd( aVencidos, hb_NToS( NumeroCxC( aRegistro[ PG_ID_PAGO ] ) ) + ;
                             " (limite " + DToC( aRegistro[ PG_LIMITE ] ) + ")" )
         ENDIF
      ENDIF
   NEXT

   IF Len( aIdPagos ) == 0
      InfoGrande( "Marque los pagos que ampara el complemento.", ;
               "Complemento de Pago" )
      RETURN Nil
   ENDIF

   cAviso := ""
   IF Len( aVencidos ) > 0
      cAviso := CRLF + CRLF + "ATENCION: ya paso la fecha limite de:" + CRLF
      AEval( aVencidos, {| c | cAviso += "   Pago " + c + CRLF } )
   ENDIF

   IF ! PreguntaGrande( ;
      "¿REALMENTE DESEA CREAR Y GENERAR EL COMPLEMENTO DE PAGO FISCAL (SAT)?" + ;
      CRLF + CRLF + ;
      "Cliente: " + AllTrim( ::oMemClientes:cl_id_cliente ) + " " + ;
                    AllTrim( ::oMemClientes:cl_nombre ) + CRLF + ;
      "Pagos: " + hb_NToS( Len( aIdPagos ) ) + CRLF + ;
      "Importe del complemento: " + AllTrim( Transform( nFacturas, "999,999,999.99" ) ) + ;
      IIF( nRemisiones > 0, CRLF + "Aplicado a remisiones (no entra): " + ;
                            AllTrim( Transform( nRemisiones, "999,999,999.99" ) ), "" ) + ;
      cAviso, ;
      "Generar Complemento de Pago" )

      RETURN Nil

   ENDIF

   // Wait_Off() en todos los caminos: exito, error, BREAK y CATCH.
   Wait_On( "Generando complemento de pago... un momento, por favor" )

   TRY
      // Sin su aviso: aqui se pregunta si se timbra ahora.
      lGenerado := GenerarComplementoPagoCxC( aIdPagos, @lTransaccion, @cFolio, .T. )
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

      AvisoGrande( "ERROR AL GENERAR EL COMPLEMENTO DE PAGO." + CRLF + CRLF + ;
               AllTrim( cDetalle ), "Complemento de Pago" )
   END TRY

   Wait_Off()

   // Generado: timbrar ahora (Cobranza PPD lo timbra al cerrar esta ventana)
   // o despues con Timbrar complemento.
   IF HB_ISLOGICAL( lGenerado ) .AND. lGenerado .AND. HB_ISCHAR( cFolio ) .AND. ! Empty( cFolio )
      IF PreguntaGrande( "Complemento de pago " + AllTrim( cFolio ) + " generado (sin timbrar)." + CRLF + CRLF + ;
                         "Cliente: " + AllTrim( ::oMemClientes:cl_id_cliente ) + " " + ;
                                       AllTrim( ::oMemClientes:cl_nombre ) + CRLF + ;
                         "Pagos: " + hb_NToS( Len( aIdPagos ) ) + CRLF + ;
                         "Importe del complemento: " + AllTrim( Transform( nFacturas, "999,999,999.99" ) ) + ;
                         IIF( nRemisiones > 0, CRLF + "Aplicado a remisiones (no entra): " + ;
                              AllTrim( Transform( nRemisiones, "999,999,999.99" ) ), "" ) + CRLF + CRLF + ;
                         IIF( PacEsPruebas(), "AMBIENTE DE PRUEBAS del PAC: no tiene validez fiscal.", ;
                              "Se timbra ante el SAT." ) + CRLF + CRLF + ;
                         "¿Timbrarlo ahora? Si elige Timbrar después, tímbrelo con Timbrar complemento " + ;
                         "antes del día 5 del mes siguiente.", ;
                         "Complemento de pago", "Timbrar ahora", "Timbrar después", .F. )
         ::cFolioTimbrar := AllTrim( cFolio )
         ::Close()
         RETURN Nil
      ENDIF
   ENDIF

   // Recargar: los pagos del complemento ya no estan PENDIENTES.
   ::CargarClientes()
   ::CargarPagos()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCerrarClick( oSender ) CLASS TFormComplementosCxC

   HB_SYMBOL_UNUSED( oSender )

RETURN Nil

//------------------------------------------------------------------------------
// Fecha limite del REP: dia 5 del mes siguiente al del pago.
//------------------------------------------------------------------------------
STATIC FUNCTION FechaLimiteREP( dFecha )

   LOCAL nMes, nAnio

   IF ValType( dFecha ) != "D" .OR. Empty( dFecha )
      RETURN CToD( "" )
   ENDIF

   nMes  := Month( dFecha ) + 1
   nAnio := Year( dFecha )

   IF nMes > 12
      nMes  := 1
      nAnio++
   ENDIF

RETURN hb_SToD( StrZero( nAnio, 4 ) + StrZero( nMes, 2 ) + "05" )

//------------------------------------------------------------------------------
// Valor numerico de una columna de QueryArrayHash (puede venir como texto).
//------------------------------------------------------------------------------
STATIC FUNCTION NumeroCxC( xValor )

   IF ValType( xValor ) == "N"
      RETURN xValor
   ENDIF

RETURN Val( hb_ValToStr( xValor ) )

//------------------------------------------------------------------------------
// Texto de una columna de QueryArrayHash; NULL -> "".
//------------------------------------------------------------------------------
STATIC FUNCTION TextoCxC( xValor )

   IF ValType( xValor ) $ "CM"
      RETURN AllTrim( xValor )
   ENDIF

   IF ValType( xValor ) == "N"
      RETURN hb_NToS( xValor )
   ENDIF

RETURN ""
