/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModDoctosAbiertos.prg
 * Descripción:
 * Autor:
 * Fecha: 22/10/2026
 */

#include "Xailer.ch"

CLASS TFormDoctosAbiertos FROM TForm

   DATA dFechaCorte
   DATA cIdCliente

   COMPONENT oShape12
   COMPONENT oShape6
   COMPONENT oShape17
   COMPONENT oLB_Titulo
   COMPONENT oBrwDocumentos
   COMPONENT oBtnCerrar
   COMPONENT oSQLDocumentos
   COMPONENT oBevel1
   COMPONENT oLB_TotalDocumentos
   COMPONENT oLB_SaldoTotal

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD CargarDocumentosAbiertosCxC()

ENDCLASS

#include "ModDoctosAbiertos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormDoctosAbiertos

   ::CargarDocumentosAbiertosCxC()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CargarDocumentosAbiertosCxC() CLASS TFormDoctosAbiertos
   LOCAL cSQL
   LOCAL nDocumentos := 0
   LOCAL nSaldoTotal := 0

   cSQL := ;
      "SELECT " + ;
      "   c.id_fila, " + ;
      "   c.uuid, " + ;
      "   c.folio_factura, " + ;
      "   c.fecha_factura, " + ;
      "   c.fecha_vencimiento, " + ;
      "   c.dias_credito, " + ;
      "   c.importe_cargo AS importe_original, " + ;
      "   c.importe_cargo - COALESCE(SUM(a.importe_abono),0) AS saldo_corte " + ;
      "FROM mov_clientes_detalle c " + ;
      "LEFT JOIN mov_clientes_detalle a " + ;
      "   ON a.id_empresa = c.id_empresa " + ;
      "  AND a.id_fila_relacionada = c.id_fila " + ;
      "  AND a.tipo_movimiento = 'ABONO' " + ;
      "  AND COALESCE(a.estatus,'') <> 'CANCELADO' " + ;
      "  AND a.fecha_movimiento <= ? " + ;
      "WHERE c.id_empresa = ? " + ;
      "  AND c.id_cliente = ? " + ;
      "  AND c.tipo_movimiento = 'CARGO' " + ;
      "  AND COALESCE(c.estatus,'') <> 'CANCELADO' " + ;
      "  AND c.fecha_factura <= ? " + ;
      "GROUP BY c.id_fila, c.uuid, c.folio_factura, " + ;
      "         c.fecha_factura, c.fecha_vencimiento, " + ;
      "         c.dias_credito, c.importe_cargo " + ;
      "HAVING saldo_corte > 0 " + ;
      "ORDER BY c.fecha_vencimiento, c.fecha_factura, c.id_fila"

   cSQL := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
                                          ::dFechaCorte, ;
                                          AppData:cIdCompany, ;
                                          ::cIdCliente, ;
                                          ::dFechaCorte )

   WITH OBJECT ::oSQLDocumentos
      IF :lOpen
         :Close()
      ENDIF
      :oDataSource := AppData:oMySQLMain
      :cSelect     := cSQL
      :Open()
   END

   // ---------------------------------------------------------------
   // Totales de documentos abiertos
   // ---------------------------------------------------------------
   IF ::oSQLDocumentos:lOpen

      nDocumentos := ::oSQLDocumentos:RecCount()

      ::oSQLDocumentos:GoTop()

      DO WHILE ! ::oSQLDocumentos:Eof()

         nSaldoTotal += ::oSQLDocumentos:saldo_corte

         ::oSQLDocumentos:Skip()

      ENDDO

      IF nDocumentos > 0
         ::oSQLDocumentos:GoTop()
      ENDIF

   ENDIF

   ::oLB_TotalDocumentos:cText := "Documentos: "+ HB_NToS( nDocumentos )

   ::oLB_SaldoTotal:cText := "Saldo total:  $ "+ Transform( nSaldoTotal, "9,999,999,999.99" )

RETURN Nil

//------------------------------------------------------------------------------
