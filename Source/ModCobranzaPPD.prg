/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModCobranzaPPD.prg
 * Descripción: Centro de cobranza PPD embebido en la pestaña 3 de BrwFacturasSIA
 *              (solo empresas con CxCHabilitado()). Facturas PPD con su saldo
 *              y el estado de sus complementos de pago.
 * Autor:
 * Fecha: 21/11/2026
 *
 * Se embebe igual que Samples\FormInAForm de Xailer: un control que crea sus
 * hijos en CreateForm() y se alinea a todo su contenedor.
 */

#include "Xailer.ch"


// La clase base TFormEmbebidoOG esta en FormEmbebidoOG.prg, igual que
// SimulForm.prg de Samples\FormInAForm: aqui solo va la clase del formulario
// y sus controles como COMPONENT, para que el IDE lo pueda abrir.

//------------------------------------------------------------------------------
CLASS TCobranzaPPD FROM TFormEmbebidoOG

   COMPONENT oSQLPPD
   COMPONENT oBV_Titulo
   COMPONENT oLB_Titulo

   // Tarjetas (mismo estilo que ModCxC.prg)
   COMPONENT oBV_Tarjetas
   COMPONENT oSH_PorCobrar
   COMPONENT oLB_PorCobrarT
   COMPONENT oLB_PorCobrar
   COMPONENT oSH_Vencido
   COMPONENT oLB_VencidoT
   COMPONENT oLB_Vencido
   COMPONENT oSH_SinComp
   COMPONENT oLB_SinCompT
   COMPONENT oLB_SinComp
   COMPONENT oSH_SinTimbrar
   COMPONENT oLB_SinTimbrarT
   COMPONENT oLB_SinTimbrar

   // Filtros
   COMPONENT oBV_Filtros
   COMPONENT oLB_Mostrar
   COMPONENT oCbxFiltro
   COMPONENT oLB_Cliente
   COMPONENT oED_Cliente
   COMPONENT oBtnBuscar

   // Botones de cobranza (segunda fila)
   COMPONENT oBV_Botones
   COMPONENT oBtnRegistrarPago
   COMPONENT oBtnGenerarComp
   COMPONENT oBtnSustituto
   COMPONENT oBtnTimbrarComp
   COMPONENT oBtnVerComp
   COMPONENT oBtnEstadoCuenta

   COMPONENT oBrwPPD

   DATA oBtnAntiguedad                // boton creado en codigo (no esta en el .xfm)
   DATA oPM_PPD                       // menu de clic derecho, creado en codigo
   // Botones creados en codigo: Saldo a favor (verde con el importe si el
   // cliente de la factura tiene saldo disponible) y Mas opciones (oPM_PPD).
   DATA oBtnSaldoFavor
   DATA oBtnMasOpciones
   DATA cCliSaldoFavor INIT NIL       // cliente de la ultima consulta (NIL = volver a consultar)
   DATA oSIA                          // formulario de facturación SIA que lo contiene
   DATA oFontBrw
   DATA cFiltro   INIT "CON_SALDO"    // filtro activo (FiltrosPPD())
   // Panel "Pagos de la factura" (creado en codigo, no esta en el .xfm).
   DATA oBV_Pagos
   DATA oBV_PagosBtn
   DATA oLB_Pagos
   DATA oMemPagos
   DATA oBrwPagos
   DATA oBtnPagoGenerar
   DATA oBtnPagoTimbrar
   DATA oBtnPagoSustituto
   DATA oBtnPagoVerREP
   DATA oBtnPagoDetalle
   DATA lSinPagos INIT .F.            // .T. mientras Cargar() busca el renglon: no recargar pagos
   DATA lCargando INIT .F.            // evita recargar al cambiar el combo desde el código

   METHOD New( oParent, oSIA )
   METHOD CreateForm( lCreate )
   METHOD Cargar( nIdFila )
   METHOD ActualizarResumen()
   METHOD Filtrar( cFiltro )
   METHOD CbxFiltroChange()
   METHOD ResaltarTarjeta()
   METHOD BrwPPDDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect )
   METHOD HayFactura()
   METHOD BtnRegistrarPagoClick( nIdSaldoFavor )
   METHOD AplicarSaldoFavor()
   METHOD ColorSaldoFavor()
   METHOD BtnGenerarComplementoClick()
   METHOD BtnSustitutoClick()
   METHOD BtnTimbrarComplementoClick()
   METHOD BtnVerComplementosClick()
   METHOD BtnEstadoCuentaClick()
   METHOD TimbrarEnSIA( cFolio, dFecha, lSinPreguntar )
   METHOD Dataset()
   METHOD AbrirAntiguedad()
   METHOD VerCliente( hCli )
   METHOD MenuPPD( nX, nY, oControl )
   METHOD LiquidarSinComplemento()
   METHOD RevertirLiquidacion()
   METHOD CrearPanelPagos()
   METHOD CargarPagos()
   METHOD HayPago()
   METHOD ActivarBotonesPago()
   METHOD BrwPagosDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect )
   METHOD PagoGenerarClick()
   METHOD PagoTimbrarClick()
   METHOD PagoSustitutoClick()
   METHOD PagoVerREPClick()
   METHOD PagoDetalleClick()

ENDCLASS

#include "ModCobranzaPPD.xfm"

//------------------------------------------------------------------------------
METHOD New( oParent, oSIA ) CLASS TCobranzaPPD

   ::Super:New( oParent )
   ::oSIA := oSIA
   ::nAlign := alCLIENT
   ::CreateForm( .T. )
   // Fuente del browse para OnDrawCell. Se crea aqui y no en el .xfm: el IDE la
   // convierte en TFont():New( Self ) y TFont toma al dueño como impresora.
   ::oFontBrw := TFont():Create( "Segoe UI", 10, 0, 400 )

   // Eventos con bloque de código: los nombres de método en texto se buscan en el
   // formulario que contiene el control (SIA), no en esta clase.
   // Toda accion de la pestana pasa por la autorizacion de CxC de la ventana de
   // SIA (AutorizarCxC): si ya vencio (10 minutos sin uso) pide la contrasena.
   ::oLB_PorCobrar:OnClick   := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "CON_SALDO" ), NIL ) }
   ::oLB_PorCobrarT:OnClick  := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "CON_SALDO" ), NIL ) }
   ::oLB_Vencido:OnClick     := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "VENCIDAS" ), NIL ) }
   ::oLB_VencidoT:OnClick    := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "VENCIDAS" ), NIL ) }
   ::oLB_SinComp:OnClick     := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "PAGOS_PEND" ), NIL ) }
   ::oLB_SinCompT:OnClick    := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "PAGOS_PEND" ), NIL ) }
   ::oLB_SinTimbrar:OnClick  := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "SIN_TIMBRAR" ), NIL ) }
   ::oLB_SinTimbrarT:OnClick := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "SIN_TIMBRAR" ), NIL ) }
   // Toda la tarjeta filtra, no solo sus etiquetas (TShape tiene OnClick).
   ::oSH_PorCobrar:OnClick   := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "CON_SALDO" ), NIL ) }
   ::oSH_Vencido:OnClick     := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "VENCIDAS" ), NIL ) }
   ::oSH_SinComp:OnClick     := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "PAGOS_PEND" ), NIL ) }
   ::oSH_SinTimbrar:OnClick  := {|| IIF( ::oSIA:AutorizarCxC(), ::Filtrar( "SIN_TIMBRAR" ), NIL ) }
   ::oSH_PorCobrar:oCursor   := IDC_HAND
   ::oSH_Vencido:oCursor     := IDC_HAND
   ::oSH_SinComp:oCursor     := IDC_HAND
   ::oSH_SinTimbrar:oCursor  := IDC_HAND
   ::oCbxFiltro:OnChange     := {|| IIF( ::oSIA:AutorizarCxC(), ::CbxFiltroChange(), NIL ) }
   ::oBtnBuscar:OnClick      := {|| IIF( ::oSIA:AutorizarCxC(), ::Cargar(), NIL ) }
   ::oBtnRegistrarPago:OnClick := {|| IIF( ::oSIA:AutorizarCxC(), ::BtnRegistrarPagoClick(), NIL ) }
   ::oBtnGenerarComp:OnClick   := {|| IIF( ::oSIA:AutorizarCxC(), ::BtnGenerarComplementoClick(), NIL ) }
   ::oBtnSustituto:OnClick     := {|| IIF( ::oSIA:AutorizarCxC(), ::BtnSustitutoClick(), NIL ) }
   ::oBtnTimbrarComp:OnClick   := {|| IIF( ::oSIA:AutorizarCxC(), ::BtnTimbrarComplementoClick(), NIL ) }
   ::oBtnVerComp:OnClick       := {|| IIF( ::oSIA:AutorizarCxC(), ::BtnVerComplementosClick(), NIL ) }
   ::oBtnEstadoCuenta:OnClick  := {|| IIF( ::oSIA:AutorizarCxC(), ::BtnEstadoCuentaClick(), NIL ) }
   // Antigüedad de saldos (ModAntiguedadSaldos.prg): solo lectura, sin contraseña.
   // Se crea aqui y no en el .xfm para no tocar el formulario del IDE.
   WITH OBJECT ::oBtnAntiguedad := TGlassBtn():New( ::oBV_Botones )
      :SetBounds( 718, 1, 130, 44 )
      :cText := e"Antigüedad\rde saldos"
      :lMultiLine := .T.
      :nAlign := alLEFT
      :nAlignMarginLeft := 8
      :nAlignMarginTop := 1
      :nAlignMarginBottom := 1
      :lParentFont := .F.
      :oFont := TFont():Create( "Segoe UI Semibold", 10, 0, 400 )
      :nClrPane := 0xB9D9F0
      :nClrText := clBlack
      :oBitmaps := "AntiguedadSaldos_cxc_32"
      :nClrInnerBorder := 0x95C5E8
      :nClrShine := 0xE7F2FA
      :OnClick := {|| ::AbrirAntiguedad() }
      :Create()
   END

   // Saldo a favor y Mas opciones: visibles, para no depender del clic derecho.
   WITH OBJECT ::oBtnSaldoFavor := TGlassBtn():New( ::oBV_Botones )
      :SetBounds( 841, 1, 130, 44 )
      :cText := e"Saldo\ra favor"
      :lMultiLine := .T.
      :nAlign := alLEFT
      :nAlignMarginLeft := 8
      :nAlignMarginTop := 1
      :nAlignMarginBottom := 1
      :lParentFont := .F.
      :oFont := TFont():Create( "Segoe UI Semibold", 10, 0, 400 )
      :nClrPane := 0xB9D9F0
      :nClrText := clBlack
      :oBitmaps := "pago_24"
      :nClrInnerBorder := 0x95C5E8
      :nClrShine := 0xE7F2FA
      :OnClick := {|| IIF( ::oSIA:AutorizarCxC(), ::AplicarSaldoFavor(), NIL ) }
      :Create()
   END

   WITH OBJECT ::oBtnMasOpciones := TGlassBtn():New( ::oBV_Botones )
      :SetBounds( 964, 1, 130, 44 )
      :cText := e"Más\ropciones..."
      :lMultiLine := .T.
      :nAlign := alLEFT
      :nAlignMarginLeft := 8
      :nAlignMarginTop := 1
      :nAlignMarginBottom := 1
      :lParentFont := .F.
      :oFont := TFont():Create( "Segoe UI Semibold", 10, 0, 400 )
      :nClrPane := 0xB9D9F0
      :nClrText := clBlack
      :oBitmaps := "Config_24"
      :nClrInnerBorder := 0x95C5E8
      :nClrShine := 0xE7F2FA
      :OnClick := {|| ::MenuPPD( 0, ::oBtnMasOpciones:nHeight, ::oBtnMasOpciones ) }
      :Create()
   END

   ::oBrwPPD:OnDrawCell := {| oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect | ;
                           ::BrwPPDDrawCell( oSender, oCol, nIndex, xValue, cValue, @nImage, @nClrText, @nClrPane, nState, hDC, aRect ) }

   // Clic derecho sobre la factura (creado en codigo para no tocar el .xfm).
   WITH OBJECT ::oPM_PPD := TPopupMenu():New( Self )
      :nStyle := msOFFICE2007EX
      :Create()
      :AddItem( "Liquidar sin complemento de pago..." )
      :AddSeparator()
      :AddItem( "Revertir liquidación sin complemento..." )
      :AddSeparator()
      :AddItem( "Aplicar saldo a favor del cliente..." )
   END
   ::oPM_PPD:aItems[ 1 ]:OnClick := {|| IIF( ::oSIA:AutorizarCxC(), ::LiquidarSinComplemento(), NIL ) }
   ::oPM_PPD:aItems[ 3 ]:OnClick := {|| IIF( ::oSIA:AutorizarCxC(), ::RevertirLiquidacion(), NIL ) }
   ::oPM_PPD:aItems[ 5 ]:OnClick := {|| IIF( ::oSIA:AutorizarCxC(), ::AplicarSaldoFavor(), NIL ) }
   ::oBrwPPD:OnContextMenu := {| oSender, nX, nY | ::MenuPPD( nX, nY ) }

   // Pagos de la factura seleccionada, abajo de la lista (sin ir a CxC).
   ::CrearPanelPagos()
   // Xailer acomoda los controles en el orden de ::aControls: la lista (alCLIENT)
   // se creo antes, tomaba todo el espacio y tapaba el panel (alBOTTOM). Se pasa
   // al final para que tome lo que sobra; InsertControl vuelve a acomodar.
   ::RemoveControl( ::oBrwPPD )
   ::InsertControl( ::oBrwPPD )
   ::oBrwPPD:OnChange := {| oSender, lRowChanged | IIF( HB_ISLOGICAL( lRowChanged ) .AND. ! lRowChanged, NIL, ::CargarPagos() ) }

RETURN Self

//------------------------------------------------------------------------------
// Facturas PPD (cargos CxC con UUID) de la empresa activa según ::cFiltro y el
// texto de cliente, y el estado de sus complementos. Mismas reglas de cargo y
// vencimiento que ModCxC.prg. Las columnas id_empresa, folio_factura,
// fecha_factura, uuid, rfc_cliente y total son las que usa la barra de SIA.
//------------------------------------------------------------------------------
METHOD Cargar( nIdFila ) CLASS TCobranzaPPD

   LOCAL cSQL, cInterno := "", cExterno := "", cCliente, cLike, nPos, cFolio

   TEXT INTO cSQL
      SELECT x.*,
             COALESCE( NULLIF( CONCAT_WS( ' / ',
                IF( x.pagos_pendientes > 0, CONCAT( 'GENERAR ', CAST( x.pagos_pendientes AS CHAR ) ), NULL ),
                IF( x.pagos_generados  > 0, CONCAT( 'TIMBRAR ', CAST( x.pagos_generados AS CHAR ) ), NULL ),
                IF( x.pagos_timbrados  > 0, CONCAT( CAST( x.pagos_timbrados AS CHAR ),
                    IF( x.pagos_timbrados > 1, ' TIMBRADOS', ' TIMBRADO' ) ), NULL ) ), '' ),
                'SIN PAGOS' ) AS estado_complemento
      FROM (
         SELECT d.id_empresa, d.id_fila, d.id_cliente,
                d.folio_factura, d.fecha_factura, d.uuid,
                COALESCE(h.rfc_cliente,'') AS rfc_cliente,
                COALESCE(h.nom_cliente,'') AS nom_cliente,
                COALESCE(h.total, d.importe_cargo) AS total,
                d.importe_cargo,
                (d.importe_cargo - d.saldo_documento) AS pagado,
                d.saldo_documento,
                COALESCE(d.fecha_vencimiento,
                   DATE_ADD(d.fecha_factura, INTERVAL COALESCE(d.dias_credito,0) DAY)) AS fecha_vencimiento,
                CASE WHEN COALESCE(d.fecha_vencimiento,
                        DATE_ADD(d.fecha_factura, INTERVAL COALESCE(d.dias_credito,0) DAY)) < CURDATE()
                     THEN DATEDIFF(CURDATE(), COALESCE(d.fecha_vencimiento,
                        DATE_ADD(d.fecha_factura, INTERVAL COALESCE(d.dias_credito,0) DAY)))
                     ELSE 0 END AS dias_vencidos,
                CASE WHEN d.saldo_documento <= 0 OR COALESCE(d.estatus,'') = 'LIQUIDADO'
                     THEN 'LIQUIDADA'
                     WHEN COALESCE(d.fecha_vencimiento,
                        DATE_ADD(d.fecha_factura, INTERVAL COALESCE(d.dias_credito,0) DAY)) IS NULL
                     THEN 'SIN FECHA'
                     WHEN COALESCE(d.fecha_vencimiento,
                        DATE_ADD(d.fecha_factura, INTERVAL COALESCE(d.dias_credito,0) DAY)) < CURDATE()
                     THEN 'VENCIDO'
                     WHEN COALESCE(d.fecha_vencimiento,
                        DATE_ADD(d.fecha_factura, INTERVAL COALESCE(d.dias_credito,0) DAY)) = CURDATE()
                     THEN 'VENCE HOY'
                     ELSE 'VIGENTE' END AS estado_vencimiento,
                COALESCE(c.pagos_pendientes,0) AS pagos_pendientes,
                COALESCE(c.pagos_generados,0)  AS pagos_generados,
                COALESCE(c.pagos_timbrados,0)  AS pagos_timbrados
           FROM mov_clientes_detalle d
           LEFT JOIN facturas_historico h ON h.id_empresa = d.id_empresa AND h.uuid = d.uuid
           LEFT JOIN ( SELECT a.id_fila_relacionada,
                              COUNT(DISTINCT CASE WHEN p.estatus = 'PENDIENTE' THEN p.id_pago END) AS pagos_pendientes,
                              COUNT(DISTINCT CASE WHEN p.estatus = 'COMPLEMENTO GENERADO' THEN p.id_pago END) AS pagos_generados,
                              COUNT(DISTINCT CASE WHEN p.estatus = 'TIMBRADO' THEN p.id_pago END) AS pagos_timbrados
                         FROM mov_clientes_detalle a
                         JOIN mov_clientes_pagos p ON p.id_empresa = a.id_empresa AND p.id_pago = a.id_pago
                        WHERE a.id_empresa = ? AND a.tipo_movimiento = 'ABONO'
                          AND COALESCE(a.estatus,'') <> 'CANCELADO'
                        GROUP BY a.id_fila_relacionada ) c ON c.id_fila_relacionada = d.id_fila
          WHERE d.id_empresa = ?
            AND d.tipo_movimiento = 'CARGO'
            AND COALESCE(d.uuid,'') <> ''
            AND COALESCE(d.estatus,'') <> 'CANCELADO'
   ENDTEXT

   // Condiciones del filtro: dentro (sobre el cargo) y fuera (sobre lo calculado).
   DO CASE
   CASE ::cFiltro == "CON_SALDO"
      cInterno := " AND COALESCE(d.estatus,'') <> 'LIQUIDADO' AND d.saldo_documento > 0"
   CASE ::cFiltro == "VENCIDAS"
      cInterno := " AND COALESCE(d.estatus,'') <> 'LIQUIDADO' AND d.saldo_documento > 0"
      cExterno := " AND x.estado_vencimiento = 'VENCIDO'"
   CASE ::cFiltro == "PAGOS_PEND"
      cExterno := " AND x.pagos_pendientes > 0"
   CASE ::cFiltro == "SIN_TIMBRAR"
      cExterno := " AND x.pagos_generados > 0"
   CASE ::cFiltro == "LIQUIDADAS"
      cInterno := " AND ( COALESCE(d.estatus,'') = 'LIQUIDADO' OR d.saldo_documento <= 0 )"
   ENDCASE

   cCliente := AllTrim( hb_ValToStr( ::oED_Cliente:Value ) )
   // Un folio (44247, B44247, B00044247) se busca en todas las facturas PPD,
   // sin importar el filtro elegido; cualquier serie (ModCxC, 2026-12-14).
   cFolio := CxC_FolioBuscado( cCliente )
   IF ! Empty( cFolio )
      cInterno := ""
      cExterno := " AND x.folio_factura REGEXP ?"
   ELSEIF ! Empty( cCliente )
      cExterno += " AND ( x.nom_cliente LIKE ? OR x.rfc_cliente LIKE ? OR x.folio_factura LIKE ? )"
   ENDIF

   // Etapa 2 (PIN/roles): el vendedor que abrio Facturas solo ve sus facturas
   // (vendedor de la factura, como en Facturas SIA), tambien al buscar un folio.
   cInterno += FiltroVendedorSesion( "FACTURAS", "h.id_vendedor" )

   cSQL += cInterno + " ) AS x WHERE 1=1" + cExterno + ;
           " ORDER BY x.fecha_vencimiento IS NULL, x.fecha_vencimiento, x.fecha_factura, x.folio_factura"

   // Los ? van en orden: empresa de los pagos (LEFT JOIN c), empresa de las
   // facturas y, si hay texto de cliente, nombre, RFC y folio.
   // Sin comentarios -- dentro del TEXT: TEXT INTO junta las lineas y el comentario se come el resto.
   IF ! Empty( cFolio )
      cSQL := AppData:oMySQLMain:BuildSQLSt( cSQL, AppData:cIDCompany, AppData:cIDCompany, ;
                                             CxC_FolioRegExp( cFolio ) )
   ELSEIF Empty( cCliente )
      cSQL := AppData:oMySQLMain:BuildSQLSt( cSQL, AppData:cIDCompany, AppData:cIDCompany )
   ELSE
      cLike := "%" + cCliente + "%"
      cSQL := AppData:oMySQLMain:BuildSQLSt( cSQL, AppData:cIDCompany, AppData:cIDCompany, ;
                                             cLike, cLike, cLike )
   ENDIF

   Wait_On( "Cargando la cobranza PPD..." )

   WITH OBJECT ::oSQLPPD
      IF :lOpen
         :Close()
      ENDIF
      :oDataSource := AppData:oMySQLMain
      :cSelect := cSQL
      :lOpen := .T.
      IF ! :lOpen
         Wait_Off()
         AvisoGrande( "No es posible abrir las facturas PPD." + CRLF + :cLastError, "Cobranza PPD" )
         RETURN .F.
      ENDIF
   END WITH

   ::ActualizarResumen()

   Wait_Off()

   nPos := AScan( FiltrosPPD(), {|a| a[ 1 ] == ::cFiltro } )
   IF ! Empty( cFolio )
      ::oLB_Titulo:cText := "Facturas PPD - folio " + cCliente + " (todos los filtros): " + ;
                            Entero( ::oSQLPPD:RecCount() )
   ELSE
      ::oLB_Titulo:cText := "Facturas PPD - " + IIF( nPos > 0, FiltrosPPD()[ nPos ][ 2 ], ::cFiltro ) + ;
                            IIF( Empty( cCliente ), "", " - cliente: " + cCliente ) + ;
                            ": " + Entero( ::oSQLPPD:RecCount() )
   ENDIF
   ::ResaltarTarjeta()
   ::oBrwPPD:Refresh()

   IF ! Empty( cFolio ) .AND. ::oSQLPPD:RecCount() == 0
      InfoGrande( "No hay ninguna factura PPD con el folio " + cCliente + " en Cuentas por Cobrar." + CRLF + CRLF + ;
               "Las facturas PUE y las remisiones no aparecen en Cobranza PPD.", "Cobranza PPD" )
   ENDIF

   // Regresar a la factura en la que estaba (despues de generar, sustituir o
   // ver el detalle de un pago) y mostrar sus pagos.
   IF HB_ISNUMERIC( nIdFila ) .AND. nIdFila > 0 .AND. ::oSQLPPD:RecCount() > 0
      ::lSinPagos := .T.
      ::oSQLPPD:GoTop()
      DO WHILE ! ::oSQLPPD:Eof() .AND. NumeroValor( ::oSQLPPD:id_fila ) <> nIdFila
         ::oSQLPPD:Skip()
      ENDDO
      IF ::oSQLPPD:Eof()
         ::oSQLPPD:GoTop()
      ENDIF
      ::lSinPagos := .F.
      ::oBrwPPD:Refresh()
   ENDIF
   ::CargarPagos()

RETURN .T.

//------------------------------------------------------------------------------
// Tarjetas: un solo SELECT con SUM/COUNT sobre los cargos PPD y el conteo de
// pagos por estado. La fecha límite del REP es el día 5 del mes siguiente al
// pago más antiguo sin complemento.
//------------------------------------------------------------------------------
METHOD ActualizarResumen() CLASS TCobranzaPPD

   LOCAL cSQL, aDatos, hDatos, nPorCobrar, nNPorCobrar, nVencido, nNVencido
   LOCAL nPend, xLimite, dLimite, nSinTimbrar, cVend

   TEXT INTO cSQL
      SELECT
        COALESCE(SUM(CASE WHEN d.saldo_documento > 0 AND COALESCE(d.estatus,'') <> 'LIQUIDADO'
                          THEN d.saldo_documento END),0) AS por_cobrar,
        COUNT(CASE WHEN d.saldo_documento > 0 AND COALESCE(d.estatus,'') <> 'LIQUIDADO'
                   THEN 1 END) AS n_por_cobrar,
        COALESCE(SUM(CASE WHEN d.saldo_documento > 0 AND COALESCE(d.estatus,'') <> 'LIQUIDADO'
                           AND COALESCE(d.fecha_vencimiento,
                               DATE_ADD(d.fecha_factura, INTERVAL COALESCE(d.dias_credito,0) DAY)) < CURDATE()
                          THEN d.saldo_documento END),0) AS vencido,
        COUNT(CASE WHEN d.saldo_documento > 0 AND COALESCE(d.estatus,'') <> 'LIQUIDADO'
                    AND COALESCE(d.fecha_vencimiento,
                        DATE_ADD(d.fecha_factura, INTERVAL COALESCE(d.dias_credito,0) DAY)) < CURDATE()
                   THEN 1 END) AS n_vencido,
        ( SELECT COUNT(DISTINCT p.id_pago)
            FROM mov_clientes_pagos p
            JOIN mov_clientes_detalle a ON a.id_empresa = p.id_empresa AND a.id_pago = p.id_pago
                 AND a.tipo_movimiento = 'ABONO' AND COALESCE(a.estatus,'') <> 'CANCELADO'
                 AND COALESCE(a.uuid,'') <> ''
           WHERE p.id_empresa = ? AND p.estatus = 'PENDIENTE' #VEND_A# ) AS n_pend,
        ( SELECT DATE_ADD(LAST_DAY(MIN(p.fecha_pago)), INTERVAL 5 DAY)
            FROM mov_clientes_pagos p
            JOIN mov_clientes_detalle a ON a.id_empresa = p.id_empresa AND a.id_pago = p.id_pago
                 AND a.tipo_movimiento = 'ABONO' AND COALESCE(a.estatus,'') <> 'CANCELADO'
                 AND COALESCE(a.uuid,'') <> ''
           WHERE p.id_empresa = ? AND p.estatus = 'PENDIENTE' #VEND_A# ) AS limite_pend,
        ( SELECT COUNT(DISTINCT p.id_pago)
            FROM mov_clientes_pagos p
           WHERE p.id_empresa = ? AND p.estatus = 'COMPLEMENTO GENERADO' #VEND_P# ) AS n_sin_timbrar
      FROM mov_clientes_detalle d
      WHERE d.id_empresa = ?
        AND d.tipo_movimiento = 'CARGO'
        AND COALESCE(d.uuid,'') <> ''
        AND COALESCE(d.estatus,'') <> 'CANCELADO' #VEND_D#
   ENDTEXT

   cSQL := AppData:oMySQLMain:BuildSQLSt( cSQL, AppData:cIDCompany, AppData:cIDCompany, ;
                                          AppData:cIDCompany, AppData:cIDCompany )

   // Etapa 2 (PIN/roles): el vendedor que abrio Facturas solo cuenta sus facturas
   // y los pagos de ellas. Las marcas #VEND_x# se cambian despues de BuildSQLSt.
   cVend := FiltroVendedorSesion( "FACTURAS", "h.id_vendedor" )
   IF Empty( cVend )
      cSQL := StrTran( StrTran( StrTran( cSQL, "#VEND_A#", "" ), "#VEND_P#", "" ), "#VEND_D#", "" )
   ELSE
      cSQL := StrTran( cSQL, "#VEND_A#", ;
                 " AND EXISTS ( SELECT 1 FROM facturas_historico h WHERE h.id_empresa = a.id_empresa" + ;
                 " AND h.uuid = a.uuid" + cVend + ")" )
      cSQL := StrTran( cSQL, "#VEND_P#", ;
                 " AND EXISTS ( SELECT 1 FROM mov_clientes_detalle a" + ;
                 " JOIN facturas_historico h ON h.id_empresa = a.id_empresa AND h.uuid = a.uuid" + ;
                 " WHERE a.id_empresa = p.id_empresa AND a.id_pago = p.id_pago" + ;
                 " AND a.tipo_movimiento = 'ABONO' AND COALESCE(a.estatus,'') <> 'CANCELADO'" + cVend + ")" )
      cSQL := StrTran( cSQL, "#VEND_D#", ;
                 " AND EXISTS ( SELECT 1 FROM facturas_historico h WHERE h.id_empresa = d.id_empresa" + ;
                 " AND h.uuid = d.uuid" + cVend + ")" )
   ENDIF

   aDatos := AppData:oMySQLMain:QueryArrayHash( cSQL )
   IF ValType( aDatos ) != "A" .OR. Len( aDatos ) != 1
      RETURN .F.
   ENDIF
   hDatos := aDatos[ 1 ]

   nPorCobrar  := Val( hb_ValToStr( HB_HGetDef( hDatos, "por_cobrar", 0 ) ) )
   nNPorCobrar := Int( Val( hb_ValToStr( HB_HGetDef( hDatos, "n_por_cobrar", 0 ) ) ) )
   nVencido    := Val( hb_ValToStr( HB_HGetDef( hDatos, "vencido", 0 ) ) )
   nNVencido   := Int( Val( hb_ValToStr( HB_HGetDef( hDatos, "n_vencido", 0 ) ) ) )
   nPend       := Int( Val( hb_ValToStr( HB_HGetDef( hDatos, "n_pend", 0 ) ) ) )
   nSinTimbrar := Int( Val( hb_ValToStr( HB_HGetDef( hDatos, "n_sin_timbrar", 0 ) ) ) )

   xLimite := HB_HGetDef( hDatos, "limite_pend", NIL )
   DO CASE
   CASE ValType( xLimite ) == "D"
      dLimite := xLimite
   CASE ValType( xLimite ) == "C" .AND. Len( AllTrim( xLimite ) ) >= 10
      dLimite := hb_SToD( StrTran( Left( AllTrim( xLimite ), 10 ), "-", "" ) )
   OTHERWISE
      dLimite := CToD( "" )
   ENDCASE

   ::oLB_PorCobrarT:cText := "Por cobrar (" + Entero( nNPorCobrar ) + IIF( nNPorCobrar == 1, " factura)", " facturas)" )
   ::oLB_PorCobrar:cText  := Transform( nPorCobrar, "999,999,999.99" )
   ::oLB_VencidoT:cText   := "Vencido (" + Entero( nNVencido ) + ")"
   ::oLB_Vencido:cText    := Transform( nVencido, "999,999,999.99" )

   IF nPend > 0 .AND. ! Empty( dLimite )
      ::oLB_SinCompT:cText := "Sin complemento - límite " + Left( DToC( dLimite ), 5 )
      // Rojo si ya pasó el día 5 del pago más antiguo.
      ::oLB_SinCompT:nClrText := IIF( dLimite < Date(), RGB( 190, 35, 35 ), clBlack )
   ELSE
      ::oLB_SinCompT:cText := "Pagos sin complemento"
      ::oLB_SinCompT:nClrText := clBlack
   ENDIF
   ::oLB_SinComp:cText    := Entero( nPend ) + IIF( nPend == 1, " pago", " pagos" )
   ::oLB_SinTimbrarT:cText := "Complementos sin timbrar"
   ::oLB_SinTimbrar:cText := Entero( nSinTimbrar ) + IIF( nSinTimbrar == 1, " pago", " pagos" )

RETURN .T.

//------------------------------------------------------------------------------
// Tarjeta presionada: cambia el filtro (y el combo) y recarga.
//------------------------------------------------------------------------------
// Antigüedad de saldos; si ahí se eligió "Ver en Cobranza PPD", filtra por ese cliente.
//------------------------------------------------------------------------------
METHOD AbrirAntiguedad() CLASS TCobranzaPPD

   LOCAL hCli := AntiguedadSaldos()

   IF HB_ISHASH( hCli )
      ::VerCliente( hCli )
   ENDIF
   ::oSIA:SetFocus( .T. )

RETURN Nil

//------------------------------------------------------------------------------
// Facturas con saldo del cliente: busca por RFC (por nombre si el RFC es genérico).
//------------------------------------------------------------------------------
METHOD VerCliente( hCli ) CLASS TCobranzaPPD

   LOCAL cRFC := Upper( AllTrim( hb_ValToStr( hb_HGetDef( hCli, "rfc", "" ) ) ) )
   LOCAL cNombre := AllTrim( hb_ValToStr( hb_HGetDef( hCli, "nombre", "" ) ) )

   IF ! ::oSIA:AutorizarCxC()
      RETURN Nil
   ENDIF
   ::oED_Cliente:Value := IIF( Empty( cRFC ) .OR. cRFC $ "XAXX010101000,XEXX010101000", cNombre, cRFC )
   ::Filtrar( "CON_SALDO" )
   IF ::oSQLPPD:RecCount() == 0
      AvisoGrande( cNombre + " no tiene facturas PPD con saldo." + CRLF + ;
                   "Su saldo en Antigüedad puede ser de remisiones, que no aparecen en Cobranza PPD.", ;
                   "Cobranza PPD" )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD Filtrar( cFiltro ) CLASS TCobranzaPPD

   LOCAL nPos := AScan( FiltrosPPD(), {|a| a[ 1 ] == cFiltro } )

   ::cFiltro := cFiltro
   IF nPos > 0
      ::lCargando := .T.
      ::oCbxFiltro:nIndex := nPos
      ::lCargando := .F.
   ENDIF
   ::Cargar()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxFiltroChange() CLASS TCobranzaPPD

   LOCAL nPos

   IF ::lCargando
      RETURN Nil
   ENDIF
   nPos := ::oCbxFiltro:nIndex
   IF nPos >= 1 .AND. nPos <= Len( FiltrosPPD() )
      ::cFiltro := FiltrosPPD()[ nPos ][ 1 ]
      ::Cargar()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Resalta la tarjeta del filtro activo, igual que ModCxC:ResaltarFiltroCxC.
//------------------------------------------------------------------------------
METHOD ResaltarTarjeta() CLASS TCobranzaPPD

   LOCAL aTarjetas, aItem
   LOCAL nColorNormal := RGB( 245, 245, 245 )
   LOCAL nColorActivo := RGB( 220, 235, 255 )

   aTarjetas := { { ::oSH_PorCobrar,  "CON_SALDO"   }, ;
                  { ::oSH_Vencido,    "VENCIDAS"    }, ;
                  { ::oSH_SinComp,    "PAGOS_PEND"  }, ;
                  { ::oSH_SinTimbrar, "SIN_TIMBRAR" } }

   FOR EACH aItem IN aTarjetas
      aItem[ 1 ]:nClrPane := IIF( aItem[ 2 ] == ::cFiltro, nColorActivo, nColorNormal )
      aItem[ 1 ]:Redraw()
   NEXT

RETURN Nil

//------------------------------------------------------------------------------
// Colores del browse, mismo criterio que ModCxC:BrwDetalleDrawCell. Folio y
// saldo en negritas; días vencidos en rojo; Estado por vencimiento y
// Complemento por lo que falta hacer (rojo = pago sin complemento, naranja =
// complemento sin timbrar, verde = timbrado, gris = sin pagos).
//------------------------------------------------------------------------------
METHOD BrwPPDDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect ) CLASS TCobranzaPPD

   LOCAL cEstado, lNegrita := .F.

   DO CASE
   CASE oCol:cHeader == "Folio" .OR. oCol:cHeader == "Saldo"
      lNegrita := .T.

   CASE oCol:cHeader == "Días vencidos"
      IF ValType( xValue ) == "N" .AND. xValue > 0
         nClrText := RGB( 190, 35, 35 )
         lNegrita := .T.
      ENDIF

   CASE oCol:cHeader == "Estado"
      cEstado := Upper( AllTrim( hb_ValToStr( cValue ) ) )
      DO CASE
      CASE cEstado == "VENCIDO"
         nClrText := RGB( 190, 35, 35 )
      CASE cEstado == "VENCE HOY"
         nClrText := RGB( 190, 115, 0 )
      CASE cEstado == "VIGENTE"
         nClrText := RGB( 25, 125, 65 )
      OTHERWISE
         nClrText := RGB( 120, 120, 120 )
      ENDCASE
      lNegrita := .T.

   // Complemento: lo que falta y cuantos pagos ("GENERAR 1 / 1 TIMBRADO").
   // El color es el de lo mas urgente: generar (rojo), timbrar (naranja),
   // todo timbrado (verde).
   CASE oCol:cHeader == "Complemento"
      cEstado := Upper( AllTrim( hb_ValToStr( cValue ) ) )
      DO CASE
      CASE Left( cEstado, 7 ) == "GENERAR"
         nClrText := RGB( 190, 35, 35 )
      CASE Left( cEstado, 7 ) == "TIMBRAR"
         nClrText := RGB( 190, 115, 0 )
      CASE "TIMBRADO" $ cEstado
         nClrText := RGB( 25, 125, 65 )
      OTHERWISE
         nClrText := RGB( 120, 120, 120 )
      ENDCASE
      lNegrita := .T.
   ENDCASE

   ::oFontBrw:lBold := lNegrita
   SelectObject( hDC, ::oFontBrw:Handle )

RETURN Nil

//------------------------------------------------------------------------------
// Registro seleccionado, para DatasetActivo() de SIA.
//------------------------------------------------------------------------------
METHOD Dataset() CLASS TCobranzaPPD
RETURN ::oSQLPPD

//------------------------------------------------------------------------------
// .T. si hay una factura seleccionada; si no, avisa.
//------------------------------------------------------------------------------
METHOD HayFactura() CLASS TCobranzaPPD

   IF ! ::oSQLPPD:lOpen .OR. ::oSQLPPD:RecCount() == 0 .OR. ::oSQLPPD:Eof()
      AvisoGrande( "Seleccione una factura.", "Cobranza PPD" )
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Registrar pago: Abonos CxC con el cliente de la factura, igual que el menú
// Complemento de Pago de SIA. Al aplicar el abono, Abonos ofrece generar y
// timbrar el complemento; con Sí se timbra con el timbrado normal de SIA.
//------------------------------------------------------------------------------
METHOD BtnRegistrarPagoClick( nIdSaldoFavor ) CLASS TCobranzaPPD

   LOCAL cFolioNuevo := "", lTimbrar := .F., aResHecho := {}, aResPend := {}

   // nIdSaldoFavor (AplicarSaldoFavor): Abonos en modo aplicar saldo a favor.
   IF ! HB_ISNUMERIC( nIdSaldoFavor )
      nIdSaldoFavor := 0
   ENDIF

   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   IF ! ::HayFactura()
      RETURN Nil
   ENDIF

   WITH OBJECT TFormAbonosCxC()
      :cIdCliente     := AllTrim( hb_ValToStr( ::oSQLPPD:id_cliente ) )
      :cNombreCliente := AllTrim( hb_ValToStr( ::oSQLPPD:nom_cliente ) )
      :cRFCCliente    := AllTrim( hb_ValToStr( ::oSQLPPD:rfc_cliente ) )
      :lDesdeSIA      := .T.
      IF nIdSaldoFavor > 0
         :nIdSaldoFavor := nIdSaldoFavor
         :cFolioInicial := AllTrim( hb_ValToStr( ::oSQLPPD:folio_factura ) )
      ENDIF
      :New( ::oSIA )
      :ShowModal()
      cFolioNuevo := :cFolioComplemento
      lTimbrar    := :lTimbrarAhora
      aResHecho   := :aResHecho
      aResPend    := :aResPendiente
      :Close()
      :End()
   END WITH

   // El pago pudo dejar o usar saldo a favor: el boton se vuelve a consultar.
   ::cCliSaldoFavor := NIL
   ::ColorSaldoFavor()

   ::oSIA:SetFocus( .T. )

   IF HB_ISCHAR( cFolioNuevo ) .AND. ! Empty( cFolioNuevo ) .AND. HB_ISLOGICAL( lTimbrar ) .AND. lTimbrar
      ::TimbrarEnSIA( cFolioNuevo, Date(), .T. )   // timbrado: se queda en el complemento
   ELSE
      ::Cargar()
   ENDIF

   // Complemento generado: una sola ventana con el abono y si quedo timbrado.
   IF HB_ISCHAR( cFolioNuevo ) .AND. ! Empty( cFolioNuevo )
      ResultadoAbonoCxC( aResHecho, aResPend, cFolioNuevo )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// APLICAR SALDO A FAVOR (clic derecho en Cobranza PPD).
// Saldos a favor activos del cliente de la factura, del mas antiguo al mas
// nuevo; con varios se recorren con "Ver siguiente". El elegido se aplica en
// Abonos (modo saldo a favor): pago PENDIENTE con la fecha, forma de pago y
// referencia del deposito original; el REP se genera como cualquier pago.
//------------------------------------------------------------------------------
METHOD AplicarSaldoFavor() CLASS TCobranzaPPD

   LOCAL cCliente, aSaldos, hSaldo, aLineas, nI, nOpcion, nIdElegido := 0
   LOCAL xFecha, cTitulo

   SesionBDLatin1()   // tras una reconexion automatica la sesion ya no es latin1

   IF ! CxCOperacionPermitida()
      RETURN Nil
   ENDIF

   IF ! ::HayFactura()
      RETURN Nil
   ENDIF

   IF ! SaldoFavorDisponibleBD()
      AvisoGrande( "Esta base todavía no tiene la tabla de saldo a favor." + CRLF + CRLF + ;
                   "Cierre el sistema y vuelva a entrar para que se actualice la estructura.", ;
                   "Aplicar saldo a favor" )
      RETURN Nil
   ENDIF

   cCliente := AllTrim( hb_ValToStr( ::oSQLPPD:id_cliente ) )

   aSaldos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_saldo, fecha, origen, id_pago, forma_pago, referencia, importe, disponible " + ;
      "FROM cxc_saldo_favor " + ;
      "WHERE id_empresa = ? AND id_cliente = ? AND estatus = 'ACTIVO' AND disponible >= 0.01 " + ;
      "ORDER BY fecha, id_saldo", ;
      AppData:cIdCompany, cCliente ) )

   IF ! HB_ISARRAY( aSaldos )
      AvisoGrande( "No fue posible consultar el saldo a favor del cliente.", "Aplicar saldo a favor" )
      RETURN Nil
   ENDIF

   IF Len( aSaldos ) == 0
      InfoGrande( "El cliente " + cCliente + " " + AllTrim( hb_ValToStr( ::oSQLPPD:nom_cliente ) ) + ;
                  " no tiene saldo a favor disponible.", "Aplicar saldo a favor" )
      RETURN Nil
   ENDIF

   nI := 1
   DO WHILE nIdElegido == 0

      hSaldo := aSaldos[ nI ]
      xFecha := hSaldo[ "fecha" ]
      IF ! HB_ISDATE( xFecha )
         xFecha := Left( hb_ValToStr( xFecha ), 10 )
      ENDIF

      aLineas := { { "Cliente", cCliente + " " + AllTrim( hb_ValToStr( ::oSQLPPD:nom_cliente ) ), "V" }, ;
                   "", ;
                   { "Fecha del depósito", xFecha, "V" }, ;
                   { "Forma de pago", IIF( HB_ISCHAR( hSaldo[ "forma_pago" ] ), AllTrim( hSaldo[ "forma_pago" ] ), "" ) } }
      IF HB_ISCHAR( hSaldo[ "referencia" ] ) .AND. ! Empty( hSaldo[ "referencia" ] )
         AAdd( aLineas, { "Referencia", AllTrim( hSaldo[ "referencia" ] ) } )
      ENDIF
      IF ! Empty( hSaldo[ "id_pago" ] )
         AAdd( aLineas, { "Excedente del pago CxC No.", AllTrim( hb_ValToStr( hSaldo[ "id_pago" ] ) ) } )
      ENDIF
      AAdd( aLineas, { "Importe original", Val( hb_ValToStr( hSaldo[ "importe" ] ) ) } )
      AAdd( aLineas, { "Disponible", Val( hb_ValToStr( hSaldo[ "disponible" ] ) ), .T. } )
      AAdd( aLineas, "" )
      AAdd( aLineas, "Se abre Registrar pago con estos datos del depósito para elegir a qué facturas " + ;
                     "aplicarlo. Lo que no se aplique sigue disponible." )

      cTitulo := "Saldo a favor" + IIF( Len( aSaldos ) > 1, " (" + hb_NToS( nI ) + " de " + hb_NToS( Len( aSaldos ) ) + ")", "" )

      IF Len( aSaldos ) == 1
         nOpcion := IIF( ConfirmarAccion( cTitulo, aLineas, "Aplicar este saldo", "Regresar" ), 1, 0 )
      ELSE
         nOpcion := ElegirAccion( cTitulo, aLineas, "Aplicar este saldo", "Ver siguiente", "Regresar" )
      ENDIF

      DO CASE
      CASE nOpcion == 1
         nIdElegido := Val( hb_ValToStr( hSaldo[ "id_saldo" ] ) )
      CASE nOpcion == 2
         nI := IIF( nI >= Len( aSaldos ), 1, nI + 1 )
      OTHERWISE
         RETURN Nil
      ENDCASE

   ENDDO

   ::BtnRegistrarPagoClick( nIdElegido )

RETURN Nil

//------------------------------------------------------------------------------
// Boton Saldo a favor: verde con el importe disponible si el cliente de la
// factura seleccionada tiene saldo a favor activo; si no, normal. Solo consulta
// cuando cambia el cliente (::cCliSaldoFavor := NIL obliga a consultar).
//------------------------------------------------------------------------------
METHOD ColorSaldoFavor() CLASS TCobranzaPPD

   LOCAL cCliente := "", xTotal, nTotal := 0

   IF ::oBtnSaldoFavor == NIL
      RETURN Nil
   ENDIF

   IF ::oSQLPPD:lOpen .AND. ::oSQLPPD:RecCount() > 0 .AND. ! ::oSQLPPD:Eof()
      cCliente := AllTrim( hb_ValToStr( ::oSQLPPD:id_cliente ) )
   ENDIF

   IF HB_ISCHAR( ::cCliSaldoFavor ) .AND. ::cCliSaldoFavor == cCliente
      RETURN Nil
   ENDIF
   ::cCliSaldoFavor := cCliente

   IF ! Empty( cCliente ) .AND. SaldoFavorDisponibleBD()
      xTotal := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT COALESCE( SUM( disponible ), 0 ) FROM cxc_saldo_favor " + ;
         "WHERE id_empresa = ? AND id_cliente = ? AND estatus = 'ACTIVO' AND disponible >= 0.01", ;
         AppData:cIdCompany, cCliente ) )
      nTotal := Round( Val( hb_ValToStr( xTotal ) ), 2 )
   ENDIF

   WITH OBJECT ::oBtnSaldoFavor
      IF nTotal >= 0.01
         :cText           := "Saldo a favor" + Chr( 13 ) + AllTrim( Transform( nTotal, "999,999,999.99" ) )
         :nClrPane        := 0x3CB43C
         :nClrInnerBorder := 0x3CB43C
         :nClrShine       := 0xD8F5D8
      ELSE
         :cText           := "Saldo" + Chr( 13 ) + "a favor"
         :nClrPane        := 0xB9D9F0
         :nClrInnerBorder := 0x95C5E8
         :nClrShine       := 0xE7F2FA
      ENDIF
      :Refresh()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
// Generar complemento: pantalla de complementos CxC (uno con varios pagos).
//------------------------------------------------------------------------------
METHOD BtnGenerarComplementoClick() CLASS TCobranzaPPD

   LOCAL cFolio := ""

   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   WITH OBJECT TFormComplementosCxC():New( ::oSIA )
      :ShowModal()
      cFolio := :cFolioTimbrar
      :End()
   END WITH

   ::oSIA:SetFocus( .T. )

   // "Timbrar ahora" al generar: se timbra sin otra pregunta y se queda en el
   // complemento timbrado, igual que Registrar pago.
   IF HB_ISCHAR( cFolio ) .AND. ! Empty( cFolio )
      ::TimbrarEnSIA( cFolio, Date(), .T. )
   ELSE
      ::Cargar()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// REP sustituto (relacion 04) del complemento timbrado de la factura elegida,
// sin ir a Cuentas por Cobrar. Solo los REP vigentes: los que hoy amparan sus
// pagos (uuid_pago de pagos TIMBRADOS con abono activo a la factura); un REP ya
// sustituido no aparece porque su pago tiene el UUID del sustituto. Uno: directo;
// varios: se elige. Al final, Timbrar ahora / Timbrar despues.
//------------------------------------------------------------------------------
METHOD BtnSustitutoClick() CLASS TCobranzaPPD

   LOCAL aUUID, hU, aFila, aREP := {}, aLista, nOpcion, hREP, cFolio := "", cFolioFac

   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   IF ! ::HayFactura()
      RETURN Nil
   ENDIF

   cFolioFac := AllTrim( hb_ValToStr( ::oSQLPPD:folio_factura ) )

   aUUID := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT DISTINCT p.uuid_pago FROM mov_clientes_pagos p " + ;
      "JOIN mov_clientes_detalle a ON a.id_empresa = p.id_empresa AND a.id_pago = p.id_pago " + ;
      "WHERE a.id_empresa = ? AND a.id_fila_relacionada = ? AND a.tipo_movimiento = 'ABONO' " + ;
      "  AND COALESCE(a.estatus,'') <> 'CANCELADO' AND p.estatus = 'TIMBRADO' " + ;
      "  AND COALESCE(p.uuid_pago,'') <> ''", ;
      AppData:cIDCompany, ::oSQLPPD:id_fila ) )

   IF HB_ISARRAY( aUUID )
      FOR EACH hU IN aUUID
         aFila := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT folio_factura, fecha_factura, total, estatus, vigente FROM facturas_historico " + ;
            "WHERE id_empresa = ? AND uuid = ? LIMIT 1", ;
            AppData:cIDCompany, AllTrim( hb_ValToStr( hU[ "uuid_pago" ] ) ) ) )
         IF HB_ISARRAY( aFila ) .AND. Len( aFila ) > 0 .AND. ;
            Upper( AllTrim( hb_ValToStr( aFila[ 1 ][ "estatus" ] ) ) ) == "T" .AND. ;
            !( Upper( AllTrim( hb_ValToStr( aFila[ 1 ][ "vigente" ] ) ) ) == "X" )
            AAdd( aREP, { "folio" => AllTrim( hb_ValToStr( aFila[ 1 ][ "folio_factura" ] ) ), ;
                          "fecha" => aFila[ 1 ][ "fecha_factura" ], ;
                          "total" => NumeroValor( aFila[ 1 ][ "total" ] ), ;
                          "uuid"  => AllTrim( hb_ValToStr( hU[ "uuid_pago" ] ) ) } )
         ENDIF
      NEXT
   ENDIF

   IF Len( aREP ) == 0
      InfoGrande( "La factura " + cFolioFac + " no tiene complementos de pago (REP) timbrados " + ;
               "y vigentes ligados a sus pagos." + CRLF + CRLF + ;
               "El REP sustituto solo se hace sobre un REP ya timbrado.", "REP sustituto" )
      RETURN Nil
   ENDIF

   IF Len( aREP ) == 1
      hREP := aREP[ 1 ]
   ELSE
      aLista := {}
      FOR EACH hREP IN aREP
         AAdd( aLista, { hREP[ "folio" ], FechaTexto( hREP[ "fecha" ] ), ;
                         AllTrim( Transform( hREP[ "total" ], "999,999,999.99" ) ) } )
      NEXT
      nOpcion := MsgArray( aLista, { "REP", "Fecha", "Total" }, ;
                           "La factura " + cFolioFac + " tiene " + hb_NToS( Len( aREP ) ) + ;
                           " REP timbrados. Elija cuál sustituir.", ;
                           "REP sustituto", .T., .F. )
      IF ! HB_ISNUMERIC( nOpcion ) .OR. nOpcion == 0
         RETURN Nil
      ENDIF
      hREP := aREP[ nOpcion ]
   ENDIF

   // Misma generacion que Detalle del pago (pregunta, revisiones y saldos).
   IF ! GenerarSustitutoREPCxC( hREP[ "uuid" ], NIL, @cFolio )
      ::Cargar()
      RETURN Nil
   ENDIF

   IF PreguntaTimbrarSustituto( cFolio, hREP[ "folio" ], hREP[ "uuid" ] )
      ::TimbrarEnSIA( cFolio, Date(), .T. )
   ELSE
      ::Cargar()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Timbrar complemento: busca los complementos generados sin timbrar de la
// factura (det_complemento_pagos) y timbra el elegido con el timbrado normal
// de SIA, con su confirmación de siempre.
//------------------------------------------------------------------------------
METHOD BtnTimbrarComplementoClick() CLASS TCobranzaPPD

   LOCAL cSQL, aREP, aLista, hREP, nOpcion, cUUID

   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   IF ! ::HayFactura()
      RETURN Nil
   ENDIF

   cUUID := AllTrim( hb_ValToStr( ::oSQLPPD:uuid ) )

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT DISTINCT h.folio_factura, h.fecha_factura, h.total " + ;
      "FROM det_complemento_pagos d " + ;
      "INNER JOIN facturas_historico h " + ;
      "   ON h.id_empresa = d.id_empresa " + ;
      "  AND h.folio_factura = d.folio_factura " + ;
      "  AND h.fecha_factura = d.fecha_factura " + ;
      "WHERE d.id_empresa = ? " + ;
      "  AND d.uuid = ? " + ;
      "  AND COALESCE(h.uuid,'') = '' " + ;
      "  AND COALESCE(h.estatus,'') NOT IN ('X','C') " + ;
      "ORDER BY h.fecha_factura, h.folio_factura", ;
      AppData:cIDCompany, cUUID )

   aREP := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF ! HB_ISARRAY( aREP ) .OR. Len( aREP ) == 0
      InfoGrande( "La factura " + AllTrim( hb_ValToStr( ::oSQLPPD:folio_factura ) ) + ;
               " no tiene complementos de pago generados sin timbrar." + ;
               IIF( ::oSQLPPD:pagos_pendientes > 0, CRLF + CRLF + ;
                    "Tiene pagos sin complemento: use Generar complemento.", "" ), ;
               "Cobranza PPD" )
      RETURN Nil
   ENDIF

   IF Len( aREP ) == 1
      hREP := aREP[ 1 ]
   ELSE
      aLista := {}
      FOR EACH hREP IN aREP
         AAdd( aLista, { AllTrim( hb_ValToStr( hREP[ "folio_factura" ] ) ), ;
                         FechaTexto( hREP[ "fecha_factura" ] ) } )
      NEXT
      nOpcion := MsgArray( aLista, { "Complemento", "Fecha" }, ;
                           "La factura tiene " + hb_NToS( Len( aREP ) ) + ;
                           " complementos sin timbrar. Elija cuál timbrar.", ;
                           "Cobranza PPD", .T., .F. )
      IF ! HB_ISNUMERIC( nOpcion ) .OR. nOpcion == 0
         RETURN Nil
      ENDIF
      hREP := aREP[ nOpcion ]
   ENDIF

   ::TimbrarEnSIA( AllTrim( hb_ValToStr( hREP[ "folio_factura" ] ) ), ;
                   FechaValor( hREP[ "fecha_factura" ] ) )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVerComplementosClick() CLASS TCobranzaPPD

   ::oSIA:BtnVerComplementosClick()
   ::Cargar()

RETURN Nil

//------------------------------------------------------------------------------
// Estado de cuenta del cliente de la factura (EstadoCuentaClienteCxC).
//------------------------------------------------------------------------------
METHOD BtnEstadoCuentaClick() CLASS TCobranzaPPD

   IF ! ::HayFactura()
      RETURN Nil
   ENDIF

   EstadoCuentaClienteCxC( ::oSQLPPD:id_cliente, ;
                           AllTrim( hb_ValToStr( ::oSQLPPD:nom_cliente ) ), ;
                           AllTrim( hb_ValToStr( ::oSQLPPD:rfc_cliente ) ) )
   ::oSIA:SetFocus( .T. )

RETURN Nil

//------------------------------------------------------------------------------
// Estado de cuenta: imprime EstadoCuenta-CxC.fr3 del cliente con
// sus documentos pendientes al día de hoy, sin abrir Cuentas por Cobrar. Mismos
// datos que ModCxC (CargarEstadoCuentaCxC y CargarResumenClienteCxC): incluye
// todos los cargos del cliente con saldo, también remisiones. Para consultar
// por periodo o ver más detalle se usa el módulo completo de CxC.
// También lo usa Antigüedad de saldos (ModAntiguedadSaldos.prg).
//------------------------------------------------------------------------------
FUNCTION EstadoCuentaClienteCxC( xIdCliente, cNombre, cRFC )

   LOCAL cIdCliente, dCorte := Date()
   LOCAL cSQL, oSQLEC, oSQLEmpresas, aResumen, hRes := { => }, oFR
   LOCAL nCargos := 0, nAbonos := 0, nSaldo

   cIdCliente := AllTrim( hb_ValToStr( xIdCliente ) )
   cNombre    := AllTrim( IIF( HB_ISCHAR( cNombre ), cNombre, "" ) )
   cRFC       := AllTrim( IIF( HB_ISCHAR( cRFC ), cRFC, "" ) )

   Wait_On( "Preparando el estado de cuenta de " + cNombre + "..." )

   // Documentos pendientes: mismas columnas que oMemDSEdoCuenta de ModCxC.
   TEXT INTO cSQL
      SELECT id_fila AS ec_id_fila, id_pago AS ec_id_pago,
             tipo_movimiento AS ec_tipo_movimiento, uuid AS ec_uuid,
             fecha_factura AS ec_fecha, fecha_vencimiento AS ec_vencimiento,
             folio_factura AS ec_documento, concepto AS ec_concepto,
             importe_cargo AS ec_cargo,
             CASE WHEN ABS(importe_cargo - saldo_documento) < 0.01 THEN 0
                  ELSE importe_cargo - saldo_documento END AS ec_abono,
             saldo_documento AS ec_saldo,
             COALESCE(observaciones,'') AS ec_observaciones
        FROM mov_clientes_detalle
       WHERE id_empresa = ?
         AND id_cliente = ?
         AND tipo_movimiento = 'CARGO'
         AND saldo_documento > 0
         AND COALESCE(estatus,'') <> 'CANCELADO'
       ORDER BY fecha_factura, id_fila
   ENDTEXT

   oSQLEC := AppData:oMySQLMain:Query( ;
                AppData:oMySQLMain:BuildSQLSt( cSQL, AppData:cIdCompany, xIdCliente ) )
   oSQLEC:nCursorLocation := adUseClient
   oSQLEC:nCursorType     := adOpenDynamic
   oSQLEC:nLockType       := adLockOptimistic
   oSQLEC:Open()

   IF ! oSQLEC:lOpen .OR. oSQLEC:RecCount() == 0
      Wait_Off()
      InfoGrande( "El cliente " + cNombre + " no tiene documentos pendientes.", "Estado de cuenta" )
      RETURN Nil
   ENDIF

   oSQLEC:GoTop()
   DO WHILE ! oSQLEC:Eof()
      nCargos += NumeroValor( oSQLEC:ec_cargo )
      nAbonos += NumeroValor( oSQLEC:ec_abono )
      oSQLEC:Skip()
   ENDDO
   oSQLEC:GoTop()
   nSaldo := nCargos - nAbonos
   IF Abs( nSaldo ) < 0.01
      nSaldo := 0
   ENDIF

   // Situación de cartera y antigüedad al corte (igual que CargarResumenClienteCxC).
   TEXT INTO cSQL
      SELECT COALESCE(SUM(CASE WHEN x.fecha_vencimiento < ? THEN x.saldo_corte ELSE 0 END),0) AS saldo_vencido,
             COALESCE(SUM(CASE WHEN x.fecha_vencimiento >= ? THEN x.saldo_corte ELSE 0 END),0) AS por_vencer,
             COUNT(*) AS documentos_abiertos,
             COALESCE(SUM(CASE WHEN x.fecha_vencimiento >= ? THEN x.saldo_corte ELSE 0 END),0) AS ant_vigente,
             COALESCE(SUM(CASE WHEN DATEDIFF( ?, x.fecha_vencimiento ) BETWEEN 1 AND 30 THEN x.saldo_corte ELSE 0 END),0) AS ant_1_30,
             COALESCE(SUM(CASE WHEN DATEDIFF( ?, x.fecha_vencimiento ) BETWEEN 31 AND 60 THEN x.saldo_corte ELSE 0 END),0) AS ant_31_60,
             COALESCE(SUM(CASE WHEN DATEDIFF( ?, x.fecha_vencimiento ) BETWEEN 61 AND 90 THEN x.saldo_corte ELSE 0 END),0) AS ant_61_90,
             COALESCE(SUM(CASE WHEN DATEDIFF( ?, x.fecha_vencimiento ) > 90 THEN x.saldo_corte ELSE 0 END),0) AS ant_mas_90
        FROM ( SELECT c.id_fila, c.fecha_vencimiento,
                      c.importe_cargo - COALESCE(SUM(a.importe_abono),0) AS saldo_corte
                 FROM mov_clientes_detalle c
                 LEFT JOIN mov_clientes_detalle a
                   ON a.id_empresa = c.id_empresa
                  AND a.id_fila_relacionada = c.id_fila
                  AND a.tipo_movimiento = 'ABONO'
                  AND COALESCE(a.estatus,'') <> 'CANCELADO'
                  AND a.fecha_movimiento <= ?
                WHERE c.id_empresa = ?
                  AND c.id_cliente = ?
                  AND c.tipo_movimiento = 'CARGO'
                  AND COALESCE(c.estatus,'') <> 'CANCELADO'
                  AND c.fecha_factura <= ?
                GROUP BY c.id_fila, c.fecha_vencimiento, c.importe_cargo
               HAVING saldo_corte > 0 ) x
   ENDTEXT

   aResumen := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( cSQL, ;
                  dCorte, dCorte, dCorte, dCorte, dCorte, dCorte, dCorte, dCorte, ;
                  AppData:cIdCompany, xIdCliente, dCorte ) )
   IF HB_ISARRAY( aResumen ) .AND. Len( aResumen ) > 0
      hRes := aResumen[ 1 ]
   ENDIF

   oSQLEmpresas := AppData:oMySQLMain:Query( AppData:oMySQLMain:BuildSQLSt( ;
                      "SELECT * FROM cat_empresas WHERE id_empresa = ?", AppData:cIdCompany ) )
   oSQLEmpresas:nCursorLocation := adUseClient
   oSQLEmpresas:nCursorType     := adOpenDynamic
   oSQLEmpresas:nLockType       := adLockOptimistic
   oSQLEmpresas:Open()

   IF ! oSQLEmpresas:lOpen .OR. oSQLEmpresas:Eof()
      Wait_Off()
      oSQLEC:Close()
      AvisoGrande( "No fue posible consultar los datos de la empresa.", "Estado de cuenta" )
      RETURN Nil
   ENDIF
   oSQLEmpresas:GoTop()

   // Mismo reporte y variables que ModCxC:ImprimirEstadoCuentaCxC.
   oFR := frReportManager():New()
   SetXailerDS( oFR, "empresas", oSQLEmpresas )
   SetXailerDS( oFR, "estado_cuenta", oSQLEC )
   oFR:LoadFromFile( Application:cDirectory + "Reportes\EstadoCuenta-CxC.fr3" )

   oFR:AddVariable( "CARTA", "cClaveCliente",  TextoFR( cIdCliente ) )
   oFR:AddVariable( "CARTA", "cNombreCliente", TextoFR( cNombre ) )
   oFR:AddVariable( "CARTA", "cRFCCliente",    TextoFR( cRFC ) )
   oFR:AddVariable( "CARTA", "cPeriodo",       TextoFR( "Todos los documentos pendientes" ) )
   oFR:AddVariable( "CARTA", "cFechaCorte",    TextoFR( DToC( dCorte ) ) )
   oFR:AddVariable( "CARTA", "hImgLogo",       TextoFR( Application:cDirectory + "Bitmaps\logo.jpg" ) )

   oFR:AddVariable( "CARTA", "nSaldoAnterior", 0 )
   oFR:AddVariable( "CARTA", "nCargosPeriodo", nCargos )
   oFR:AddVariable( "CARTA", "nAbonosPeriodo", nAbonos )
   oFR:AddVariable( "CARTA", "nSaldoCorte",    nSaldo )

   oFR:AddVariable( "CARTA", "nSaldoVencido", NumeroValor( HB_HGetDef( hRes, "saldo_vencido", 0 ) ) )
   oFR:AddVariable( "CARTA", "nPorVencer",    NumeroValor( HB_HGetDef( hRes, "por_vencer", 0 ) ) )
   oFR:AddVariable( "CARTA", "nDocumentos",   Round( NumeroValor( HB_HGetDef( hRes, "documentos_abiertos", 0 ) ), 0 ) )

   oFR:AddVariable( "CARTA", "nVigente", NumeroValor( HB_HGetDef( hRes, "ant_vigente", 0 ) ) )
   oFR:AddVariable( "CARTA", "n1a30",    NumeroValor( HB_HGetDef( hRes, "ant_1_30", 0 ) ) )
   oFR:AddVariable( "CARTA", "n31a60",   NumeroValor( HB_HGetDef( hRes, "ant_31_60", 0 ) ) )
   oFR:AddVariable( "CARTA", "n61a90",   NumeroValor( HB_HGetDef( hRes, "ant_61_90", 0 ) ) )
   oFR:AddVariable( "CARTA", "nMas90",   NumeroValor( HB_HGetDef( hRes, "ant_mas_90", 0 ) ) )

   oFR:SetTitle( "Estado de Cuenta - " + cNombre )
   oFR:PreviewOptions:SetAllowEdit( .F. )

   Wait_Off()

   oFR:PrepareReport()
   oFR:ShowReport()

   oFR:ClearDataSets()
   oFR:DestroyFr()
   oSQLEmpresas:Close()
   oSQLEC:Close()

RETURN Nil

//------------------------------------------------------------------------------
// Localiza el folio en la pestaña 1 de SIA y lo timbra con su timbrado normal
// (pregunta y confirma como siempre). Se cambia a la pestaña 1 para que
// Timbrar_VirtualXML trabaje sobre ese folio y no sobre la factura de la
// cobranza. Si quedo timbrado se queda ahi, en el renglon del complemento; si
// no, regresa a la pestaña 3. La 3 se recarga al volver a entrar.
//------------------------------------------------------------------------------
METHOD TimbrarEnSIA( cFolio, dFecha, lSinPreguntar ) CLASS TCobranzaPPD

   LOCAL lTimbrado := .F.

   ::oSIA:oTF_Browses:nIndex := 1
   IF ::oSIA:IrAFactura( cFolio, dFecha )
      IF HB_ISLOGICAL( lSinPreguntar ) .AND. lSinPreguntar
         ::oSIA:TimbrarSinPreguntar()   // Registrar abono ya lo confirmo
      ELSE
         ::oSIA:Timbrar_VirtualXML()
      ENDIF
      lTimbrado := HB_ISCHAR( ::oSIA:oSQLHistorico:uuid ) .AND. ;
                   ! Empty( AllTrim( ::oSIA:oSQLHistorico:uuid ) )
   ENDIF

   IF lTimbrado
      ::oSIA:oBrwFacturasMod:Refresh()
      ::oSIA:oBrwFacturasMod:SetFocus( .T. )
   ELSE
      ::oSIA:oTF_Browses:nIndex := 3
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Panel "Pagos de la factura": abajo de la lista de facturas, con los pagos de
// la factura seleccionada, el estado de su complemento y botones que actuan
// sobre el pago elegido. Se crea en codigo para no tocar el .xfm.
//------------------------------------------------------------------------------
METHOD CrearPanelPagos() CLASS TCobranzaPPD

   LOCAL oFontBtn := TFont():Create( "Segoe UI Semibold", 9, 0, 400 )

   WITH OBJECT ::oMemPagos := TMemDataSet():New( Self )
      :lAbortOnErrors := .F.
      :lDisplayErrors := .T.
      :lReadOnly := .F.
      :Create()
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
         :nLen  := 40
      END WITH
      WITH OBJECT :AddField( "pg_importe" )
         :cType := "N"
         :nLen  := 15
         :nDec  := 2
      END WITH
      WITH OBJECT :AddField( "pg_aplicado" )
         :cType := "N"
         :nLen  := 15
         :nDec  := 2
      END WITH
      WITH OBJECT :AddField( "pg_estado" )
         :cType := "C"
         :nLen  := 20
      END WITH
      WITH OBJECT :AddField( "pg_rep" )
         :cType := "C"
         :nLen  := 20
      END WITH
      WITH OBJECT :AddField( "pg_rep_fecha" )
         :cType := "D"
         :nLen  := 10
      END WITH
      WITH OBJECT :AddField( "pg_uuid" )
         :cType := "C"
         :nLen  := 40
      END WITH
      :Open()
   END WITH

   WITH OBJECT ::oBV_Pagos := TBevel():New( Self )
      :SetBounds( 0, 345, 1304, 190 )
      :nAlign := alBOTTOM
      :nBorderStyle := bvNONE
      :Create()
   END

   WITH OBJECT ::oBV_PagosBtn := TBevel():New( ::oBV_Pagos )
      :SetBounds( 0, 0, 1304, 36 )
      :nAlign := alTOP
      :lTransparent := .T.
      :nBorderStyle := bvNONE
      :Create()
   END

   WITH OBJECT ::oLB_Pagos := TLabel():New( ::oBV_PagosBtn )
      :SetBounds( 10, 0, 300, 36 )
      :cText := "Pagos de la factura"
      :nAlign := alLEFT
      :nAlignMarginLeft := 10
      :lParentFont := .F.
      :oFont := TFont():Create( "Segoe UI Semibold", 11, 0, 400 )
      :nVAlignment := vaCENTER
      :Create()
   END

   ::oBtnPagoGenerar   := BotonPago( ::oBV_PagosBtn, 320, 150, "Generar complemento", oFontBtn, {|| IIF( ::oSIA:AutorizarCxC(), ::PagoGenerarClick(), NIL ) } )
   ::oBtnPagoTimbrar   := BotonPago( ::oBV_PagosBtn, 476, 150, "Timbrar complemento", oFontBtn, {|| IIF( ::oSIA:AutorizarCxC(), ::PagoTimbrarClick(), NIL ) } )
   ::oBtnPagoSustituto := BotonPago( ::oBV_PagosBtn, 632, 120, "REP sustituto",       oFontBtn, {|| IIF( ::oSIA:AutorizarCxC(), ::PagoSustitutoClick(), NIL ) } )
   ::oBtnPagoVerREP    := BotonPago( ::oBV_PagosBtn, 758, 100, "Ver REP",             oFontBtn, {|| IIF( ::oSIA:AutorizarCxC(), ::PagoVerREPClick(), NIL ) } )
   ::oBtnPagoDetalle   := BotonPago( ::oBV_PagosBtn, 864, 130, "Detalle del pago",    oFontBtn, {|| IIF( ::oSIA:AutorizarCxC(), ::PagoDetalleClick(), NIL ) } )

   WITH OBJECT ::oBrwPagos := TDbBrowseMod():New( ::oBV_Pagos )
      :SetBounds( 0, 36, 1304, 154 )
      :nAlign := alCLIENT
      :nBorderStyle := bvNONE
      WITH OBJECT TDbBrwColMod():New( ::oBrwPagos )
         :cHeader := "Pago"
         :cPicture := "9999999999"
         :nWidth := 70
         :nDataAlignment := taRIGHT
         :oDataField := "pg_id_pago"
         :Create()
      END
      WITH OBJECT TDbBrwColMod():New( ::oBrwPagos )
         :cHeader := "Fecha"
         :nWidth := 90
         :oDataField := "pg_fecha"
         :Create()
      END
      WITH OBJECT TDbBrwColMod():New( ::oBrwPagos )
         :cHeader := "Forma de pago"
         :nWidth := 170
         :oDataField := "pg_forma"
         :Create()
      END
      WITH OBJECT TDbBrwColMod():New( ::oBrwPagos )
         :cHeader := "Importe del pago"
         :cPicture := "9,999,999.99"
         :nWidth := 120
         :nDataAlignment := taRIGHT
         :oDataField := "pg_importe"
         :Create()
      END
      WITH OBJECT TDbBrwColMod():New( ::oBrwPagos )
         :cHeader := "Aplicado a la factura"
         :cPicture := "9,999,999.99"
         :nWidth := 140
         :nDataAlignment := taRIGHT
         :oDataField := "pg_aplicado"
         :Create()
      END
      WITH OBJECT TDbBrwColMod():New( ::oBrwPagos )
         :cHeader := "Complemento"
         :nWidth := 120
         :oDataField := "pg_estado"
         :Create()
      END
      WITH OBJECT TDbBrwColMod():New( ::oBrwPagos )
         :cHeader := "REP"
         :nWidth := 100
         :oDataField := "pg_rep"
         :Create()
      END
      WITH OBJECT TDbBrwColMod():New( ::oBrwPagos )
         :cHeader := "Fecha REP"
         :nWidth := 90
         :oDataField := "pg_rep_fecha"
         :Create()
      END
      WITH OBJECT TDbBrwColMod():New( ::oBrwPagos )
         :cHeader := "UUID del REP"
         :nWidth := 290
         :oDataField := "pg_uuid"
         :Create()
      END
      :nRowHeight := 25
      :nClrDivider := 0xE0B089
      :nClrHeaderPane := 0xEAEAEA
      :nClrHeaderHotPane := 0xDDDDDD
      :lColumnSeparator := .T.
      :lHotTrack := .F.
      :oDataSet := ::oMemPagos
      :Create()
   END

   ::oBrwPagos:OnDrawCell := {| oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect | ;
                             ::BrwPagosDrawCell( oSender, oCol, nIndex, xValue, cValue, @nImage, @nClrText, @nClrPane, nState, hDC, aRect ) }
   ::oBrwPagos:OnChange   := {|| ::ActivarBotonesPago() }
   ::oBrwPagos:OnDblClick := {|| IIF( ::oSIA:AutorizarCxC(), ::PagoDetalleClick(), NIL ) }

   ::ActivarBotonesPago()

RETURN Nil

//------------------------------------------------------------------------------
// Pagos (mov_clientes_pagos) con abono activo a la factura seleccionada y su
// complemento: POR GENERAR (PENDIENTE), POR TIMBRAR (COMPLEMENTO GENERADO) o
// TIMBRADO. Sin JOIN entre det_complemento_pagos y facturas_historico
// (collations distintas): el REP se busca aparte.
//------------------------------------------------------------------------------
METHOD CargarPagos() CLASS TCobranzaPPD

   LOCAL aPagos, hPago, cEstado, cUUID, cREP, dFechaREP, aREP, aDocs, hDoc

   IF ::lSinPagos .OR. ::oMemPagos == NIL
      RETURN Nil
   ENDIF

   ::oMemPagos:Zap()

   ::ColorSaldoFavor()

   IF ! ::oSQLPPD:lOpen .OR. ::oSQLPPD:RecCount() == 0 .OR. ::oSQLPPD:Eof()
      ::oLB_Pagos:cText := "Pagos de la factura"
      ::oBrwPagos:Refresh( .T. )
      ::ActivarBotonesPago()
      RETURN Nil
   ENDIF

   ::oLB_Pagos:cText := "Pagos de la factura " + AllTrim( hb_ValToStr( ::oSQLPPD:folio_factura ) )

   aPagos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT p.id_pago, p.fecha_pago, COALESCE(p.forma_pago,'') AS forma_pago, " + ;
      "       p.importe_pago, COALESCE(p.estatus,'') AS estatus, " + ;
      "       COALESCE(p.uuid_pago,'') AS uuid_pago, SUM(a.importe_abono) AS aplicado " + ;
      "FROM mov_clientes_detalle a " + ;
      "JOIN mov_clientes_pagos p ON p.id_empresa = a.id_empresa AND p.id_pago = a.id_pago " + ;
      "WHERE a.id_empresa = ? AND a.id_fila_relacionada = ? AND a.tipo_movimiento = 'ABONO' " + ;
      "  AND COALESCE(a.estatus,'') <> 'CANCELADO' " + ;
      "GROUP BY p.id_pago, p.fecha_pago, p.forma_pago, p.importe_pago, p.estatus, p.uuid_pago " + ;
      "ORDER BY p.fecha_pago, p.id_pago", ;
      AppData:cIDCompany, ::oSQLPPD:id_fila ) )

   IF HB_ISARRAY( aPagos )
      FOR EACH hPago IN aPagos

         cEstado   := Upper( AllTrim( hb_ValToStr( hPago[ "estatus" ] ) ) )
         cUUID     := AllTrim( hb_ValToStr( hPago[ "uuid_pago" ] ) )
         cREP      := ""
         dFechaREP := CToD( "" )

         DO CASE
         CASE cEstado == "TIMBRADO"
            IF ! Empty( cUUID )
               aREP := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT folio_factura, fecha_factura FROM facturas_historico " + ;
                  "WHERE id_empresa = ? AND uuid = ? LIMIT 1", AppData:cIDCompany, cUUID ) )
               IF HB_ISARRAY( aREP ) .AND. Len( aREP ) > 0
                  cREP      := AllTrim( hb_ValToStr( aREP[ 1 ][ "folio_factura" ] ) )
                  dFechaREP := FechaValor( aREP[ 1 ][ "fecha_factura" ] )
               ENDIF
            ENDIF

         CASE cEstado == "COMPLEMENTO GENERADO"
            cEstado := "POR TIMBRAR"
            cUUID   := ""
            // El complemento mas reciente del pago que siga sin timbrar.
            aDocs := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT DISTINCT folio_factura, fecha_factura FROM det_complemento_pagos " + ;
               "WHERE id_empresa = ? AND id_pago_cxc = ? " + ;
               "ORDER BY fecha_factura DESC, folio_factura DESC", ;
               AppData:cIDCompany, hPago[ "id_pago" ] ) )
            IF HB_ISARRAY( aDocs )
               FOR EACH hDoc IN aDocs
                  aREP := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                     "SELECT folio_factura FROM facturas_historico " + ;
                     "WHERE id_empresa = ? AND folio_factura = ? AND fecha_factura = ? " + ;
                     "  AND COALESCE(uuid,'') = '' AND COALESCE(estatus,'') NOT IN ('X','C','D') LIMIT 1", ;
                     AppData:cIDCompany, hDoc[ "folio_factura" ], hDoc[ "fecha_factura" ] ) )
                  IF HB_ISARRAY( aREP ) .AND. Len( aREP ) > 0
                     cREP      := AllTrim( hb_ValToStr( hDoc[ "folio_factura" ] ) )
                     dFechaREP := FechaValor( hDoc[ "fecha_factura" ] )
                     EXIT
                  ENDIF
               NEXT
            ENDIF

         CASE cEstado == "PENDIENTE"
            cEstado := "POR GENERAR"
            cUUID   := ""
         ENDCASE

         ::oMemPagos:Append()
         ::oMemPagos:pg_id_pago   := NumeroValor( hPago[ "id_pago" ] )
         ::oMemPagos:pg_fecha     := FechaValor( hPago[ "fecha_pago" ] )
         ::oMemPagos:pg_forma     := FormaPagoTexto( hb_ValToStr( hPago[ "forma_pago" ] ) )
         ::oMemPagos:pg_importe   := NumeroValor( hPago[ "importe_pago" ] )
         ::oMemPagos:pg_aplicado  := NumeroValor( hPago[ "aplicado" ] )
         ::oMemPagos:pg_estado    := cEstado
         ::oMemPagos:pg_rep       := cREP
         ::oMemPagos:pg_rep_fecha := dFechaREP
         ::oMemPagos:pg_uuid      := cUUID
         ::oMemPagos:Update()
      NEXT
   ENDIF

   // Refresh( .T. ): TDbBrowseMod guarda su propia lista de renglones y Append()
   // no le avisa; sin .T. los pagos estan cargados pero no se ven.
   ::oBrwPagos:Refresh( .T. )
   IF ::oMemPagos:RecCount() > 0
      ::oMemPagos:GoTop()
   ENDIF
   ::ActivarBotonesPago()

RETURN Nil

//------------------------------------------------------------------------------
// .T. si hay un pago seleccionado en el panel; si no, avisa.
//------------------------------------------------------------------------------
METHOD HayPago() CLASS TCobranzaPPD

   IF ::oMemPagos == NIL .OR. ::oMemPagos:RecCount() == 0 .OR. ::oMemPagos:Eof()
      InfoGrande( "La factura seleccionada no tiene pagos registrados." + CRLF + CRLF + ;
               "Use Registrar pago.", "Cobranza PPD" )
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Botones del panel segun el estado del pago seleccionado.
//------------------------------------------------------------------------------
METHOD ActivarBotonesPago() CLASS TCobranzaPPD

   LOCAL lHay := .F., cEstado := "", lREP := .F.

   IF ::oMemPagos != NIL .AND. ::oMemPagos:RecCount() > 0 .AND. ! ::oMemPagos:Eof()
      lHay    := .T.
      cEstado := AllTrim( ::oMemPagos:pg_estado )
      lREP    := ! Empty( AllTrim( ::oMemPagos:pg_rep ) )
   ENDIF

   ::oBtnPagoGenerar:lEnabled   := lHay .AND. cEstado == "POR GENERAR"
   ::oBtnPagoTimbrar:lEnabled   := lHay .AND. cEstado == "POR TIMBRAR" .AND. lREP
   ::oBtnPagoSustituto:lEnabled := lHay .AND. cEstado == "TIMBRADO" .AND. ! Empty( AllTrim( ::oMemPagos:pg_uuid ) )
   ::oBtnPagoVerREP:lEnabled    := lHay .AND. lREP
   ::oBtnPagoDetalle:lEnabled   := lHay

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPagosDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect ) CLASS TCobranzaPPD

   LOCAL cEstado, lNegrita := .F.

   DO CASE
   CASE oCol:cHeader == "Complemento"
      cEstado := Upper( AllTrim( hb_ValToStr( cValue ) ) )
      DO CASE
      CASE cEstado == "POR GENERAR"
         nClrText := RGB( 190, 35, 35 )
      CASE cEstado == "POR TIMBRAR"
         nClrText := RGB( 190, 115, 0 )
      CASE cEstado == "TIMBRADO"
         nClrText := RGB( 25, 125, 65 )
      OTHERWISE
         nClrText := RGB( 120, 120, 120 )
      ENDCASE
      lNegrita := .T.

   CASE oCol:cHeader == "Aplicado a la factura" .OR. oCol:cHeader == "REP"
      lNegrita := .T.
   ENDCASE

   ::oFontBrw:lBold := lNegrita
   SelectObject( hDC, ::oFontBrw:Handle )

RETURN Nil

//------------------------------------------------------------------------------
// Generar complemento del pago seleccionado (solo ese pago; si el pago se
// aplico a varias facturas, el complemento las incluye todas). Al final,
// Timbrar ahora / Timbrar despues, igual que Generar complemento.
//------------------------------------------------------------------------------
METHOD PagoGenerarClick() CLASS TCobranzaPPD

   LOCAL nIdPago, nIdFila, dFecha, dLimite, nFacturas, xCuenta
   LOCAL cFolio := "", lTransaccion := .F., lGenerado := .F., oError, cDetalle, cAviso := ""

   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   IF ! ::HayPago()
      RETURN Nil
   ENDIF

   nIdPago := ::oMemPagos:pg_id_pago
   IF ! AllTrim( ::oMemPagos:pg_estado ) == "POR GENERAR"
      InfoGrande( "El pago " + hb_NToS( nIdPago ) + " ya tiene complemento (" + ;
               AllTrim( ::oMemPagos:pg_estado ) + ").", "Cobranza PPD" )
      RETURN Nil
   ENDIF

   nIdFila := NumeroValor( ::oSQLPPD:id_fila )
   dFecha  := ::oMemPagos:pg_fecha

   // Facturas (con UUID) que ampara el pago.
   xCuenta := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COUNT(DISTINCT id_fila_relacionada) FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? AND id_pago = ? AND tipo_movimiento = 'ABONO' " + ;
      "  AND COALESCE(estatus,'') <> 'CANCELADO' AND COALESCE(uuid,'') <> ''", ;
      AppData:cIDCompany, nIdPago ) )
   nFacturas := NumeroValor( xCuenta )
   IF nFacturas > 1
      cAviso += CRLF + CRLF + "El pago se aplicó a " + Entero( nFacturas ) + ;
                " facturas: el complemento las incluye todas."
   ENDIF

   // Plazo del REP: dia 5 del mes siguiente al del pago.
   IF ! Empty( dFecha )
      dLimite := hb_Date( Year( dFecha ) + IIF( Month( dFecha ) == 12, 1, 0 ), ;
                          IIF( Month( dFecha ) == 12, 1, Month( dFecha ) + 1 ), 5 )
      IF dLimite < Date()
         cAviso += CRLF + CRLF + "ATENCION: ya pasó la fecha límite (" + DToC( dLimite ) + ")."
      ENDIF
   ENDIF

   IF ! PreguntaGrande( ;
      "¿REALMENTE DESEA CREAR Y GENERAR EL COMPLEMENTO DE PAGO FISCAL (SAT)?" + CRLF + CRLF + ;
      "Cliente: " + AllTrim( hb_ValToStr( ::oSQLPPD:nom_cliente ) ) + CRLF + ;
      "Pago: " + hb_NToS( nIdPago ) + " del " + DToC( dFecha ) + CRLF + ;
      "Importe del pago: " + AllTrim( Transform( ::oMemPagos:pg_importe, "999,999,999.99" ) ) + ;
      cAviso, "Generar Complemento de Pago" )
      RETURN Nil
   ENDIF

   // Wait_Off() en todos los caminos: exito, error y CATCH.
   Wait_On( "Generando complemento de pago... un momento, por favor" )

   TRY
      lGenerado := GenerarComplementoPagoCxC( { nIdPago }, @lTransaccion, @cFolio, .T. )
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
      AvisoGrande( "ERROR AL GENERAR EL COMPLEMENTO DE PAGO." + CRLF + CRLF + ;
               AllTrim( cDetalle ), "Complemento de Pago" )
   END TRY

   Wait_Off()

   IF HB_ISLOGICAL( lGenerado ) .AND. lGenerado .AND. HB_ISCHAR( cFolio ) .AND. ! Empty( cFolio )
      IF PreguntaGrande( "Complemento de pago " + AllTrim( cFolio ) + " generado (sin timbrar)." + CRLF + CRLF + ;
                         "Cliente: " + AllTrim( hb_ValToStr( ::oSQLPPD:nom_cliente ) ) + CRLF + ;
                         "Pago: " + hb_NToS( nIdPago ) + CRLF + CRLF + ;
                         IIF( PacEsPruebas(), "AMBIENTE DE PRUEBAS del PAC: no tiene validez fiscal.", ;
                              "Se timbra ante el SAT." ) + CRLF + CRLF + ;
                         "¿Timbrarlo ahora? Si elige Timbrar después, tímbrelo con Timbrar complemento " + ;
                         "antes del día 5 del mes siguiente.", ;
                         "Complemento de pago", "Timbrar ahora", "Timbrar después", .F. )
         ::TimbrarEnSIA( AllTrim( cFolio ), Date(), .T. )
         RETURN Nil
      ENDIF
   ENDIF

   ::Cargar( nIdFila )

RETURN Nil

//------------------------------------------------------------------------------
// Timbrar el complemento generado (sin timbrar) del pago seleccionado, con el
// timbrado normal de SIA y su confirmacion.
//------------------------------------------------------------------------------
METHOD PagoTimbrarClick() CLASS TCobranzaPPD

   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   IF ! ::HayPago()
      RETURN Nil
   ENDIF

   IF ! AllTrim( ::oMemPagos:pg_estado ) == "POR TIMBRAR"
      InfoGrande( "El pago " + hb_NToS( ::oMemPagos:pg_id_pago ) + " no tiene un complemento " + ;
               "por timbrar (" + AllTrim( ::oMemPagos:pg_estado ) + ").", "Cobranza PPD" )
      RETURN Nil
   ENDIF

   IF Empty( AllTrim( ::oMemPagos:pg_rep ) )
      AvisoGrande( "No se encontró el complemento generado del pago " + ;
               hb_NToS( ::oMemPagos:pg_id_pago ) + "." + CRLF + CRLF + ;
               "Revíselo en Detalle del pago.", "Cobranza PPD" )
      RETURN Nil
   ENDIF

   ::TimbrarEnSIA( AllTrim( ::oMemPagos:pg_rep ), ::oMemPagos:pg_rep_fecha )

RETURN Nil

//------------------------------------------------------------------------------
// REP sustituto (relacion 04) del REP timbrado del pago seleccionado.
//------------------------------------------------------------------------------
METHOD PagoSustitutoClick() CLASS TCobranzaPPD

   LOCAL nIdFila, nIdPago, cUUID, cFolioOrig, cFolio := ""

   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   IF ! ::HayPago()
      RETURN Nil
   ENDIF

   IF ! AllTrim( ::oMemPagos:pg_estado ) == "TIMBRADO" .OR. Empty( AllTrim( ::oMemPagos:pg_uuid ) )
      InfoGrande( "El REP sustituto solo se hace sobre un pago con REP timbrado.", "REP sustituto" )
      RETURN Nil
   ENDIF

   nIdFila    := NumeroValor( ::oSQLPPD:id_fila )
   nIdPago    := ::oMemPagos:pg_id_pago
   cUUID      := AllTrim( ::oMemPagos:pg_uuid )
   cFolioOrig := AllTrim( ::oMemPagos:pg_rep )

   // Misma generacion que Detalle del pago (pregunta, revisiones y saldos).
   IF ! GenerarSustitutoREPCxC( cUUID, nIdPago, @cFolio )
      ::Cargar( nIdFila )
      RETURN Nil
   ENDIF

   IF PreguntaTimbrarSustituto( cFolio, cFolioOrig, cUUID )
      ::TimbrarEnSIA( cFolio, Date(), .T. )
   ELSE
      ::Cargar( nIdFila )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Ver REP: el complemento del pago en Ultimas facturas (pestana 1), donde
// estan PDF, XML, correo y Cancelar.
//------------------------------------------------------------------------------
METHOD PagoVerREPClick() CLASS TCobranzaPPD

   IF ! ::HayPago()
      RETURN Nil
   ENDIF

   IF Empty( AllTrim( ::oMemPagos:pg_rep ) )
      InfoGrande( "El pago " + hb_NToS( ::oMemPagos:pg_id_pago ) + " no tiene complemento (REP)." + ;
               IIF( AllTrim( ::oMemPagos:pg_estado ) == "POR GENERAR", ;
                    CRLF + CRLF + "Use Generar complemento.", "" ), "Cobranza PPD" )
      RETURN Nil
   ENDIF

   ::oSIA:oTF_Browses:nIndex := 1
   IF ::oSIA:IrAFactura( AllTrim( ::oMemPagos:pg_rep ), ::oMemPagos:pg_rep_fecha )
      ::oSIA:oBrwFacturasMod:Refresh()
      ::oSIA:oBrwFacturasMod:SetFocus( .T. )
   ELSE
      ::oSIA:oTF_Browses:nIndex := 3
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Detalle del pago (ModDetallePagoCxC): facturas que paga, cancelar pago o
// REP, crear complemento. Al cerrar se recarga sobre la misma factura.
//------------------------------------------------------------------------------
METHOD PagoDetalleClick() CLASS TCobranzaPPD

   LOCAL nIdFila

   IF ! ::HayPago()
      RETURN Nil
   ENDIF

   nIdFila := NumeroValor( ::oSQLPPD:id_fila )

   WITH OBJECT TFormDetallePagoCxC()
      :nIdPago := ::oMemPagos:pg_id_pago
      :New( ::oSIA )
      :ShowModal()
   END WITH

   ::oSIA:SetFocus( .T. )
   // Cancelar el pago pudo regresar o cancelar saldo a favor: volver a consultarlo.
   ::cCliSaldoFavor := NIL
   ::Cargar( nIdFila )

RETURN Nil

//------------------------------------------------------------------------------
// Boton del panel de pagos (una linea, mismos colores que los de arriba).
//------------------------------------------------------------------------------
STATIC FUNCTION BotonPago( oParent, nLeft, nWidth, cTexto, oFont, bClick )

   LOCAL oBtn

   WITH OBJECT oBtn := TGlassBtn():New( oParent )
      :SetBounds( nLeft, 3, nWidth, 30 )
      :cText := cTexto
      :nAlign := alLEFT
      :nAlignMarginLeft := 6
      :nAlignMarginTop := 3
      :nAlignMarginBottom := 3
      :lParentFont := .F.
      :oFont := oFont
      :nClrPane := 0xB9D9F0
      :nClrText := clBlack
      :nClrInnerBorder := 0x95C5E8
      :nClrShine := 0xE7F2FA
      :OnClick := bClick
      :Create()
   END

RETURN oBtn

//------------------------------------------------------------------------------
// Forma de pago del SAT con su nombre (las mas usadas).
//------------------------------------------------------------------------------
STATIC FUNCTION FormaPagoTexto( cClave )

   LOCAL nPos, aFormas := { { "01", "Efectivo" }, { "02", "Cheque" }, ;
                            { "03", "Transferencia" }, { "04", "Tarjeta de crédito" }, ;
                            { "05", "Monedero electrónico" }, { "06", "Dinero electrónico" }, ;
                            { "08", "Vales de despensa" }, { "12", "Dación en pago" }, ;
                            { "15", "Condonación" }, { "17", "Compensación" }, ;
                            { "28", "Tarjeta de débito" }, { "29", "Tarjeta de servicios" }, ;
                            { "30", "Aplicación de anticipos" }, { "99", "Por definir" } }

   cClave := AllTrim( cClave )
   nPos := AScan( aFormas, {| a | a[ 1 ] == Left( cClave, 2 ) } )

RETURN IIF( nPos > 0 .AND. Len( cClave ) <= 2, cClave + " " + aFormas[ nPos ][ 2 ], cClave )

//------------------------------------------------------------------------------
// Pregunta despues de generar un REP sustituto: Timbrar ahora / despues.
//------------------------------------------------------------------------------
STATIC FUNCTION PreguntaTimbrarSustituto( cFolio, cFolioOrig, cUUID )
RETURN PreguntaGrande( "REP sustituto " + cFolio + " generado (sin timbrar)." + CRLF + CRLF + ;
                       "Sustituye a: " + cFolioOrig + CRLF + ;
                       "UUID original: " + cUUID + CRLF + CRLF + ;
                       IIF( PacEsPruebas(), "AMBIENTE DE PRUEBAS del PAC: no tiene validez fiscal.", ;
                            "Se timbra ante el SAT." ) + CRLF + CRLF + ;
                       "¿Timbrarlo ahora? Después de timbrarlo, cancele " + cFolioOrig + ;
                       " con motivo 01.", ;
                       "REP sustituto", "Timbrar ahora", "Timbrar después", .F. )

//------------------------------------------------------------------------------
STATIC FUNCTION FechaValor( xFecha )

   DO CASE
   CASE ValType( xFecha ) == "D"
      RETURN xFecha
   CASE ValType( xFecha ) == "T"
      RETURN hb_TToD( xFecha )
   CASE ValType( xFecha ) == "C" .AND. Len( AllTrim( xFecha ) ) >= 10
      RETURN hb_SToD( StrTran( Left( AllTrim( xFecha ), 10 ), "-", "" ) )
   ENDCASE

RETURN CToD( "" )

//------------------------------------------------------------------------------
STATIC FUNCTION FechaTexto( xFecha )
RETURN DToC( FechaValor( xFecha ) )

//------------------------------------------------------------------------------
// Conteo como texto sin decimales: los COUNT de MariaDB llegan con decimales
// (144.000) y hb_NToS/Int() los conservan.
//------------------------------------------------------------------------------
STATIC FUNCTION Entero( xValor )

   LOCAL nValor := IIF( ValType( xValor ) == "N", xValor, Val( hb_ValToStr( xValor ) ) )

RETURN LTrim( Str( Round( nValor, 0 ), 15, 0 ) )

//------------------------------------------------------------------------------
// Filtros: clave interna y texto del combo (mismo orden que :aItems del .xfm).
//------------------------------------------------------------------------------
STATIC FUNCTION FiltrosPPD()
RETURN { { "CON_SALDO",   "Con saldo"               }, ;
         { "VENCIDAS",    "Vencidas"                }, ;
         { "PAGOS_PEND",  "Pagos sin complemento"   }, ;
         { "SIN_TIMBRAR", "Complemento sin timbrar" }, ;
         { "LIQUIDADAS",  "Liquidadas"              }, ;
         { "TODAS",       "Todas"                   } }

//------------------------------------------------------------------------------
// Número desde un valor de consulta (puede llegar como texto).
//------------------------------------------------------------------------------
STATIC FUNCTION NumeroValor( xValor )
RETURN IIF( ValType( xValor ) == "N", xValor, Val( hb_ValToStr( xValor ) ) )

//------------------------------------------------------------------------------
// Texto como variable de FastReport: entre comillas simples y con las comillas
// del texto duplicadas (un nombre con apóstrofo rompería la expresión).
//------------------------------------------------------------------------------
STATIC FUNCTION TextoFR( cTexto )
RETURN "'" + StrTran( cTexto, "'", "''" ) + "'"

//------------------------------------------------------------------------------
// Menu de clic derecho de la lista de facturas PPD.
//------------------------------------------------------------------------------
METHOD MenuPPD( nX, nY, oControl ) CLASS TCobranzaPPD

   // oControl: el boton Mas opciones (el menu sale debajo de el); sin el, el
   // clic derecho sobre la lista.
   IF ::oSQLPPD:lOpen .AND. ::oSQLPPD:RecCount() > 0 .AND. ! ::oSQLPPD:Eof()
      IF oControl == NIL
         ::oBrwPPD:ShowPopupMenu( ::oPM_PPD, nX, nY )
      ELSE
         oControl:ShowPopupMenu( ::oPM_PPD, nX, nY )
      ENDIF
   ELSEIF oControl != NIL
      AvisoGrande( "Seleccione una factura.", "Cobranza PPD" )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// LIQUIDAR SIN COMPLEMENTO (clic derecho en Cobranza PPD).
//
// Cierra TODO el saldo de una factura PPD con un ABONO origen
// LIQUIDACION_SIN_REP que nunca entra a un REP:
//   - sin pago (id_pago NULL) y num_parcialidad 0;
//   - uuid e id_fila_relacionada del cargo (asi cuenta al recalcular saldos);
//   - clave LIQSINREP|id del cargo|fecha y hora.
// Pide fecha, forma de pago y observacion; autoriza con AutorizarOperacion
// ( "LIQUIDAR_SIN_COMPLEMENTO" ) y deja el abono y el saldo del cargo en
// cxc_bitacora_ajustes (lote LIQSINREP-folio-fecha) para poder revertirlo.
// No se permite con la factura cancelada o con cancelacion en proceso, ni si
// tiene pagos con el complemento sin timbrar.
//------------------------------------------------------------------------------
METHOD LiquidarSinComplemento() CLASS TCobranzaPPD

   LOCAL nIdCargo, hInfo := { => }, cError := ""
   LOCAL dFecha, cForma, cFormaTxt, cObs, cAutorizo := "", hDatos, aLineas
   LOCAL cStamp, cClave, cLote, cConcepto, cObsBD, cSQL, nIdAbono
   LOCAL lTrans := .F., lCorrecto := .F., oErr

   SesionBDLatin1()   // tras una reconexion automatica la sesion ya no es latin1

   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF
   IF ! ::HayFactura()
      RETURN NIL
   ENDIF

   nIdCargo := NumeroValor( ::oSQLPPD:id_fila )

   // 1. Revision previa, sin bloqueo.
   IF ! PPD_RevisarLiquidar( nIdCargo, .F., @hInfo, @cError )
      AvisoGrande( cError, "Liquidar sin complemento" )
      RETURN NIL
   ENDIF

   // 2. Fecha, forma de pago y observacion.
   IF ! PPD_PedirLiquidar( hInfo, @dFecha, @cForma, @cFormaTxt, @cObs )
      RETURN NIL
   ENDIF

   // 3. Confirmacion con el detalle.
   aLineas := { { "Factura", hInfo[ "folio" ], "V" }, ;
                { "Fecha factura", hInfo[ "fecha_factura" ] }, ;
                { "Cliente", hInfo[ "nombre" ], "V" }, ;
                "", ;
                { "Total del cargo", hInfo[ "importe_cargo" ] }, ;
                { "Saldo que se liquida", hInfo[ "saldo" ], .T. }, ;
                "", ;
                { "Fecha de liquidación", dFecha }, ;
                { "Forma de pago", cFormaTxt }, ;
                { "Observación", cObs }, ;
                "", ;
                "La factura queda LIQUIDADA en Cuentas por Cobrar. NO se genera complemento de pago (REP)." }
   IF ! ConfirmarAccion( "Liquidar sin complemento la factura " + hInfo[ "folio" ], aLineas, ;
                         "Liquidar", "Regresar", .T. )
      RETURN NIL
   ENDIF

   // 4. Autorizacion (contrasena de CxC; despues PIN) y su bitacora.
   hDatos := { "tipo_documento"  => "FACTURA", ;
               "folio"           => hInfo[ "folio" ], ;
               "fecha_documento" => hInfo[ "fecha_factura" ], ;
               "id_cliente"      => hInfo[ "id_cliente" ], ;
               "rfc_cliente"     => hInfo[ "rfc" ], ;
               "importe"         => hInfo[ "saldo" ], ;
               "motivo"          => "LIQUIDAR SIN REP " + DToC( dFecha ) + " FP " + cForma + ": " + cObs }
   IF ! AutorizarOperacion( "LIQUIDAR_SIN_COMPLEMENTO", @cAutorizo, hDatos )
      RETURN NIL
   ENDIF

   cStamp    := DToS( Date() ) + StrTran( Time(), ":", "" )
   cClave    := "LIQSINREP|" + hb_NToS( nIdCargo ) + "|" + cStamp
   cLote     := Left( "LIQSINREP-" + hInfo[ "folio" ] + "-" + cStamp, 40 )
   cConcepto := "LIQUIDACION SIN COMPLEMENTO"
   cObsBD    := Left( TextoObservacionCxC( "Liquidada sin REP. FP " + cForma + ". " + cObs ), 250 )

   // 5. Transaccion: se revisa otra vez con bloqueo y se aplica.
   TRY
      IF ! AppData:oMySQLMain:Execute( "START TRANSACTION" )
         cError := "No fue posible iniciar la transacción: " + AppData:oMySQLMain:cLastError
      ELSE
         lTrans := .T.

         BEGIN SEQUENCE

            IF ! PPD_RevisarLiquidar( nIdCargo, .T., @hInfo, @cError )
               BREAK
            ENDIF

            // Abono: datos del cargo, sin pago ni parcialidad.
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "INSERT INTO mov_clientes_detalle " + ;
               "( clave_movimiento, id_empresa, id_cliente, rfc_cliente, nombre_cliente, " + ;
               "folio_factura, uuid, fecha_factura, forma_pago, dias_credito, id_vendedor, " + ;
               "fecha_movimiento, tipo_movimiento, origen, concepto, fecha_vencimiento, " + ;
               "importe_cargo, importe_abono, saldo_documento, id_pago, id_fila_relacionada, " + ;
               "uuid_relacionado, num_parcialidad, estatus, subtotal, descuento, iva, total, " + ;
               "observaciones ) " + ;
               "SELECT ?, c.id_empresa, c.id_cliente, c.rfc_cliente, c.nombre_cliente, " + ;
               "c.folio_factura, c.uuid, c.fecha_factura, ?, c.dias_credito, c.id_vendedor, " + ;
               "?, 'ABONO', 'LIQUIDACION_SIN_REP', ?, c.fecha_vencimiento, " + ;
               "0, ?, 0, NULL, c.id_fila, " + ;
               "c.uuid, 0, 'LIQUIDADA', 0, 0, 0, 0, ? " + ;
               "FROM mov_clientes_detalle c " + ;
               "WHERE c.id_fila=? AND c.id_empresa=? AND c.tipo_movimiento='CARGO'", ;
               cClave, cForma, dFecha, cConcepto, hInfo[ "saldo" ], cObsBD, ;
               nIdCargo, AppData:cIDCompany )
            IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 1
               cError := "No fue posible registrar el abono en CxC: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF
            nIdAbono := NumeroValor( AppData:oMySQLMain:QueryValue( "SELECT LAST_INSERT_ID()" ) )

            // Saldo del cargo a 0 (solo si no cambio desde la lectura).
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET saldo_documento=0, estatus='LIQUIDADA' " + ;
               "WHERE id_fila=? AND id_empresa=? AND tipo_movimiento='CARGO' " + ;
               "AND ABS(saldo_documento - ?) < 0.005", ;
               nIdCargo, AppData:cIDCompany, hInfo[ "saldo" ] )
            IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 1
               cError := "No fue posible actualizar el saldo de la factura en CxC: " + ;
                         AppData:oMySQLMain:cLastError
               BREAK
            ENDIF

            // Bitacora: el abono creado y el saldo anterior del cargo (para revertir).
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "INSERT INTO cxc_bitacora_ajustes ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, " + ;
               "folio_factura, uuid, categoria, importe, saldo_anterior, estatus_anterior, saldo_nuevo, " + ;
               "estatus_nuevo, usuario, observacion ) VALUES " + ;
               "( ?, ?, NOW(), 'LIQUIDAR SIN COMPLEMENTO', 'ABONO_CREADO', ?, ?, ?, ?, 'LIQUIDACION_SIN_REP', ?, NULL, NULL, NULL, NULL, ?, ? ), " + ;
               "( ?, ?, NOW(), 'LIQUIDAR SIN COMPLEMENTO', 'CARGO_LIQUIDADO', ?, ?, ?, ?, 'LIQUIDACION_SIN_REP', ?, ?, ?, 0, 'LIQUIDADA', ?, ? )", ;
               AppData:cIDCompany, cLote, nIdAbono, nIdCargo, hInfo[ "folio" ], hInfo[ "uuid" ], hInfo[ "saldo" ], ;
               Left( GetEnv( "USERNAME" ), 30 ), cObsBD, ;
               AppData:cIDCompany, cLote, nIdCargo, nIdCargo, hInfo[ "folio" ], hInfo[ "uuid" ], hInfo[ "saldo" ], ;
               hInfo[ "saldo" ], hInfo[ "estatus" ], Left( GetEnv( "USERNAME" ), 30 ), cObsBD )
            IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 2
               cError := "No fue posible grabar la bitácora de CxC: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF

            ActualizarMaestroCxC( hInfo[ "id_cliente" ] )

            IF ! AppData:oMySQLMain:Execute( "COMMIT" )
               cError := "No fue posible confirmar la transacción: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF
            lTrans    := .F.
            lCorrecto := .T.

         END SEQUENCE
      ENDIF
   CATCH oErr
      cError := "Error al liquidar la factura: " + ;
                IIF( ValType( oErr ) == "O", oErr:Description + " " + hb_ValToStr( oErr:Operation ), hb_ValToStr( oErr ) )
   END TRY

   IF ! lCorrecto
      IF lTrans
         AppData:oMySQLMain:Execute( "ROLLBACK" )
      ENDIF
      AvisoGrande( cError + CRLF + CRLF + "No se hizo ningún cambio.", "Liquidar sin complemento" )
      RETURN NIL
   ENDIF

   ::Cargar()
   CxCRefrescarPantallaAbierta()

   ResultadoAccion( "Factura " + hInfo[ "folio" ] + " liquidada sin complemento", ;
                    { { "Cliente", hInfo[ "nombre" ], "V" }, ;
                      { "Importe liquidado", hInfo[ "saldo" ], .T. }, ;
                      { "Fecha", dFecha }, ;
                      { "Forma de pago", cFormaTxt }, ;
                      { "Saldo en Cuentas por Cobrar", 0, .T. } }, ;
                    { "No se generó complemento de pago (REP).", ;
                      "Lote de la bitácora: " + cLote } )

RETURN NIL

//------------------------------------------------------------------------------
// REVERTIR LIQUIDACION SIN COMPLEMENTO (clic derecho en Cobranza PPD).
//
// Cancela el abono LIQUIDACION_SIN_REP activo de la factura, recalcula el saldo
// del cargo (importe del cargo - abonos activos, como CancelarPagoCxC) y deja
// en cxc_bitacora_ajustes el abono cancelado y el saldo nuevo (lote
// LIQREV-folio-fecha); el lote de la liquidacion queda revertido='S'.
// Autoriza con AutorizarOperacion( "REVERTIR_LIQUIDACION" ).
//------------------------------------------------------------------------------
METHOD RevertirLiquidacion() CLASS TCobranzaPPD

   LOCAL nIdCargo, hLiq := { => }, cError := ""
   LOCAL cAutorizo := "", hDatos, aLineas
   LOCAL cStamp, cLote, cSQL, nAbonos, nSaldo, cEstatus
   LOCAL lTrans := .F., lCorrecto := .F., oErr

   SesionBDLatin1()   // tras una reconexion automatica la sesion ya no es latin1

   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF
   IF ! ::HayFactura()
      RETURN NIL
   ENDIF

   nIdCargo := NumeroValor( ::oSQLPPD:id_fila )

   IF ! PPD_RevisarReversa( nIdCargo, .F., @hLiq, @cError )
      AvisoGrande( cError, "Revertir liquidación" )
      RETURN NIL
   ENDIF

   aLineas := { { "Factura", hLiq[ "folio" ], "V" }, ;
                { "Cliente", hLiq[ "nombre" ], "V" }, ;
                "", ;
                { "Liquidada el", hLiq[ "fecha" ] }, ;
                { "Importe liquidado", hLiq[ "importe" ], .T. }, ;
                { "Forma de pago", hLiq[ "forma_pago" ] }, ;
                { "Observación", hLiq[ "observacion" ] }, ;
                "", ;
                "Se cancela la liquidación y la factura vuelve a tener saldo en Cuentas por Cobrar." }
   IF ! ConfirmarAccion( "Revertir la liquidación de la factura " + hLiq[ "folio" ], aLineas, ;
                         "Revertir liquidación", "Regresar", .T. )
      RETURN NIL
   ENDIF

   hDatos := { "tipo_documento"  => "FACTURA", ;
               "folio"           => hLiq[ "folio" ], ;
               "fecha_documento" => hLiq[ "fecha_factura" ], ;
               "id_cliente"      => hLiq[ "id_cliente" ], ;
               "rfc_cliente"     => hLiq[ "rfc" ], ;
               "importe"         => hLiq[ "importe" ], ;
               "motivo"          => "REVERTIR LIQUIDACION SIN REP DEL " + DToC( hLiq[ "fecha" ] ) }
   IF ! AutorizarOperacion( "REVERTIR_LIQUIDACION", @cAutorizo, hDatos )
      RETURN NIL
   ENDIF

   cStamp := DToS( Date() ) + StrTran( Time(), ":", "" )
   cLote  := Left( "LIQREV-" + hLiq[ "folio" ] + "-" + cStamp, 40 )

   TRY
      IF ! AppData:oMySQLMain:Execute( "START TRANSACTION" )
         cError := "No fue posible iniciar la transacción: " + AppData:oMySQLMain:cLastError
      ELSE
         lTrans := .T.

         BEGIN SEQUENCE

            IF ! PPD_RevisarReversa( nIdCargo, .T., @hLiq, @cError )
               BREAK
            ENDIF

            // Abono de la liquidacion: cancelado.
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET estatus='CANCELADO' " + ;
               "WHERE id_fila=? AND id_empresa=? AND tipo_movimiento='ABONO' " + ;
               "AND origen='LIQUIDACION_SIN_REP' AND COALESCE(estatus,'')<>'CANCELADO'", ;
               hLiq[ "id_abono" ], AppData:cIDCompany )
            IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 1
               cError := "No fue posible cancelar el abono de la liquidación: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF

            // Saldo = importe del cargo - abonos activos de la factura.
            nAbonos := NumeroValor( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT COALESCE(SUM(importe_abono),0) FROM mov_clientes_detalle " + ;
               "WHERE id_empresa=? AND tipo_movimiento='ABONO' AND COALESCE(estatus,'')<>'CANCELADO' " + ;
               "AND ( id_fila_relacionada=? OR ( uuid=? AND id_cliente=? ) )", ;
               AppData:cIDCompany, nIdCargo, hLiq[ "uuid" ], hLiq[ "id_cliente" ] ) ) )
            nSaldo := Round( hLiq[ "importe_cargo" ] - nAbonos, 2 )
            IF nSaldo < 0.01
               nSaldo := 0
            ENDIF
            IF nSaldo > hLiq[ "importe_cargo" ]
               nSaldo := hLiq[ "importe_cargo" ]
            ENDIF
            DO CASE
            CASE nSaldo == 0
               cEstatus := "LIQUIDADA"
            CASE nSaldo >= hLiq[ "importe_cargo" ]
               cEstatus := "PENDIENTE"
            OTHERWISE
               cEstatus := "PARCIAL"
            ENDCASE

            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET saldo_documento=?, estatus=? " + ;
               "WHERE id_fila=? AND id_empresa=? AND tipo_movimiento='CARGO'", ;
               nSaldo, cEstatus, nIdCargo, AppData:cIDCompany )
            IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows > 1
               cError := "No fue posible actualizar el saldo de la factura en CxC: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF

            // Bitacora de la reversa y lote original marcado como revertido.
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "INSERT INTO cxc_bitacora_ajustes ( id_empresa, lote, fecha, origen, accion, id_fila, id_cargo, " + ;
               "folio_factura, uuid, categoria, importe, saldo_anterior, estatus_anterior, saldo_nuevo, " + ;
               "estatus_nuevo, usuario, observacion ) VALUES " + ;
               "( ?, ?, NOW(), 'REVERTIR LIQUIDACION', 'ABONO_CANCELADO', ?, ?, ?, ?, 'LIQUIDACION_SIN_REP', ?, NULL, NULL, NULL, NULL, ?, ? ), " + ;
               "( ?, ?, NOW(), 'REVERTIR LIQUIDACION', 'CARGO_RECALCULADO', ?, ?, ?, ?, 'LIQUIDACION_SIN_REP', ?, ?, ?, ?, ?, ?, ? )", ;
               AppData:cIDCompany, cLote, hLiq[ "id_abono" ], nIdCargo, hLiq[ "folio" ], hLiq[ "uuid" ], hLiq[ "importe" ], ;
               Left( GetEnv( "USERNAME" ), 30 ), "Reversa de " + hLiq[ "lote" ], ;
               AppData:cIDCompany, cLote, nIdCargo, nIdCargo, hLiq[ "folio" ], hLiq[ "uuid" ], hLiq[ "importe" ], ;
               hLiq[ "saldo_cargo" ], hLiq[ "estatus_cargo" ], nSaldo, cEstatus, ;
               Left( GetEnv( "USERNAME" ), 30 ), "Reversa de " + hLiq[ "lote" ] )
            IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 2
               cError := "No fue posible grabar la bitácora de CxC: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF
            IF ! Empty( hLiq[ "lote" ] )
               AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
                  "UPDATE cxc_bitacora_ajustes SET revertido='S', fecha_reversa=NOW(), usuario_reversa=? " + ;
                  "WHERE id_empresa=? AND lote=?", ;
                  Left( GetEnv( "USERNAME" ), 30 ), AppData:cIDCompany, hLiq[ "lote" ] ) )
            ENDIF

            ActualizarMaestroCxC( hLiq[ "id_cliente" ] )

            IF ! AppData:oMySQLMain:Execute( "COMMIT" )
               cError := "No fue posible confirmar la transacción: " + AppData:oMySQLMain:cLastError
               BREAK
            ENDIF
            lTrans    := .F.
            lCorrecto := .T.

         END SEQUENCE
      ENDIF
   CATCH oErr
      cError := "Error al revertir la liquidación: " + ;
                IIF( ValType( oErr ) == "O", oErr:Description + " " + hb_ValToStr( oErr:Operation ), hb_ValToStr( oErr ) )
   END TRY

   IF ! lCorrecto
      IF lTrans
         AppData:oMySQLMain:Execute( "ROLLBACK" )
      ENDIF
      AvisoGrande( cError + CRLF + CRLF + "No se hizo ningún cambio.", "Revertir liquidación" )
      RETURN NIL
   ENDIF

   ::Cargar()
   CxCRefrescarPantallaAbierta()

   ResultadoAccion( "Liquidación de la factura " + hLiq[ "folio" ] + " revertida", ;
                    { { "Cliente", hLiq[ "nombre" ], "V" }, ;
                      { "Abono cancelado", hLiq[ "importe" ] }, ;
                      { "Saldo en Cuentas por Cobrar", nSaldo, .T. } }, ;
                    { "Lote de la bitácora: " + cLote } )

RETURN NIL

//------------------------------------------------------------------------------
// Busca la liquidacion sin complemento activa del cargo. Con lBloquear lee con
// FOR UPDATE. Llena hLiq con el abono y el cargo.
//------------------------------------------------------------------------------
STATIC FUNCTION PPD_RevisarReversa( nIdCargo, lBloquear, hLiq, cError )

   LOCAL cLock := IIF( lBloquear, " FOR UPDATE", "" )
   LOCAL aCargo, hC, aAbono, hA, xLote

   cError := ""
   aCargo := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila, id_cliente, rfc_cliente, nombre_cliente, folio_factura, uuid, fecha_factura, " + ;
      "importe_cargo, saldo_documento, estatus " + ;
      "FROM mov_clientes_detalle WHERE id_fila=? AND id_empresa=? AND tipo_movimiento='CARGO'" + cLock, ;
      nIdCargo, AppData:cIDCompany ) )
   IF ! HB_ISARRAY( aCargo ) .OR. Len( aCargo ) == 0
      cError := "No se encontró el cargo de la factura en Cuentas por Cobrar."
      RETURN .F.
   ENDIF
   hC := aCargo[ 1 ]

   aAbono := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila, fecha_movimiento, importe_abono, forma_pago, observaciones " + ;
      "FROM mov_clientes_detalle WHERE id_empresa=? AND tipo_movimiento='ABONO' " + ;
      "AND origen='LIQUIDACION_SIN_REP' AND id_fila_relacionada=? " + ;
      "AND COALESCE(estatus,'')<>'CANCELADO' ORDER BY id_fila DESC LIMIT 1" + cLock, ;
      AppData:cIDCompany, nIdCargo ) )
   IF ! HB_ISARRAY( aAbono ) .OR. Len( aAbono ) == 0
      cError := "La factura " + AllTrim( hb_ValToStr( HB_HGetDef( hC, "folio_factura", "" ) ) ) + ;
                " no tiene una liquidación sin complemento activa." + CRLF + CRLF + ;
                "Para ver las facturas liquidadas elija Liquidadas en Mostrar."
      RETURN .F.
   ENDIF
   hA := aAbono[ 1 ]

   hLiq := { "id_abono"      => NumeroValor( HB_HGetDef( hA, "id_fila", 0 ) ), ;
             "fecha"         => FechaValor( HB_HGetDef( hA, "fecha_movimiento", NIL ) ), ;
             "importe"       => Round( NumeroValor( HB_HGetDef( hA, "importe_abono", 0 ) ), 2 ), ;
             "forma_pago"    => AllTrim( hb_ValToStr( HB_HGetDef( hA, "forma_pago", "" ) ) ), ;
             "observacion"   => AllTrim( hb_ValToStr( HB_HGetDef( hA, "observaciones", "" ) ) ), ;
             "id_cliente"    => AllTrim( hb_ValToStr( HB_HGetDef( hC, "id_cliente", "" ) ) ), ;
             "rfc"           => AllTrim( hb_ValToStr( HB_HGetDef( hC, "rfc_cliente", "" ) ) ), ;
             "nombre"        => AllTrim( hb_ValToStr( HB_HGetDef( hC, "nombre_cliente", "" ) ) ), ;
             "folio"         => AllTrim( hb_ValToStr( HB_HGetDef( hC, "folio_factura", "" ) ) ), ;
             "uuid"          => AllTrim( hb_ValToStr( HB_HGetDef( hC, "uuid", "" ) ) ), ;
             "fecha_factura" => FechaValor( HB_HGetDef( hC, "fecha_factura", NIL ) ), ;
             "importe_cargo" => Round( NumeroValor( HB_HGetDef( hC, "importe_cargo", 0 ) ), 2 ), ;
             "saldo_cargo"   => Round( NumeroValor( HB_HGetDef( hC, "saldo_documento", 0 ) ), 2 ), ;
             "estatus_cargo" => Upper( AllTrim( hb_ValToStr( HB_HGetDef( hC, "estatus", "" ) ) ) ), ;
             "lote"          => "" }

   IF hLiq[ "estatus_cargo" ] == "CANCELADO"
      cError := "El cargo de la factura " + hLiq[ "folio" ] + " está cancelado."
      RETURN .F.
   ENDIF

   // Lote de la liquidacion (para marcarlo revertido).
   xLote := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT lote FROM cxc_bitacora_ajustes WHERE id_empresa=? AND accion='ABONO_CREADO' " + ;
      "AND categoria='LIQUIDACION_SIN_REP' AND id_fila=? ORDER BY id DESC LIMIT 1", ;
      AppData:cIDCompany, hLiq[ "id_abono" ] ) )
   IF HB_ISCHAR( xLote )
      hLiq[ "lote" ] := AllTrim( xLote )
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Revisa si el cargo se puede liquidar sin complemento. Con lBloquear lee con
// FOR UPDATE. Llena hInfo con el cargo y la factura.
//------------------------------------------------------------------------------
STATIC FUNCTION PPD_RevisarLiquidar( nIdCargo, lBloquear, hInfo, cError )

   LOCAL cLock := IIF( lBloquear, " FOR UPDATE", "" )
   LOCAL aCargo, hC, aFact, hF, nPend

   cError := ""
   aCargo := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila, id_cliente, rfc_cliente, nombre_cliente, folio_factura, uuid, fecha_factura, " + ;
      "importe_cargo, saldo_documento, estatus " + ;
      "FROM mov_clientes_detalle WHERE id_fila=? AND id_empresa=? AND tipo_movimiento='CARGO'" + cLock, ;
      nIdCargo, AppData:cIDCompany ) )
   IF ! HB_ISARRAY( aCargo ) .OR. Len( aCargo ) == 0
      cError := "No se encontró el cargo de la factura en Cuentas por Cobrar."
      RETURN .F.
   ENDIF
   hC := aCargo[ 1 ]

   hInfo := { "id_cargo"      => nIdCargo, ;
              "id_cliente"    => AllTrim( hb_ValToStr( HB_HGetDef( hC, "id_cliente", "" ) ) ), ;
              "rfc"           => AllTrim( hb_ValToStr( HB_HGetDef( hC, "rfc_cliente", "" ) ) ), ;
              "nombre"        => AllTrim( hb_ValToStr( HB_HGetDef( hC, "nombre_cliente", "" ) ) ), ;
              "folio"         => AllTrim( hb_ValToStr( HB_HGetDef( hC, "folio_factura", "" ) ) ), ;
              "uuid"          => AllTrim( hb_ValToStr( HB_HGetDef( hC, "uuid", "" ) ) ), ;
              "fecha_factura" => FechaValor( HB_HGetDef( hC, "fecha_factura", NIL ) ), ;
              "importe_cargo" => Round( NumeroValor( HB_HGetDef( hC, "importe_cargo", 0 ) ), 2 ), ;
              "saldo"         => Round( NumeroValor( HB_HGetDef( hC, "saldo_documento", 0 ) ), 2 ), ;
              "estatus"       => Upper( AllTrim( hb_ValToStr( HB_HGetDef( hC, "estatus", "" ) ) ) ) }

   DO CASE
   CASE hInfo[ "estatus" ] == "CANCELADO"
      cError := "El cargo de la factura " + hInfo[ "folio" ] + " está cancelado."
      RETURN .F.
   CASE hInfo[ "saldo" ] < 0.01
      cError := "La factura " + hInfo[ "folio" ] + " no tiene saldo: no hay nada que liquidar."
      RETURN .F.
   CASE Empty( hInfo[ "uuid" ] )
      cError := "El cargo de la factura " + hInfo[ "folio" ] + " no tiene UUID."
      RETURN .F.
   ENDCASE

   // La factura: vigente y sin cancelacion en proceso.
   aFact := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM facturas_historico WHERE id_empresa=? AND uuid=? LIMIT 1", ;
      AppData:cIDCompany, hInfo[ "uuid" ] ) )
   IF HB_ISARRAY( aFact ) .AND. Len( aFact ) > 0
      hF := aFact[ 1 ]
      IF Upper( AllTrim( hb_ValToStr( HB_HGetDef( hF, "vigente", "" ) ) ) ) == "X" .OR. ;
         Upper( AllTrim( hb_ValToStr( HB_HGetDef( hF, "estatus", "" ) ) ) ) == "X"
         cError := "La factura " + hInfo[ "folio" ] + " está cancelada."
         RETURN .F.
      ENDIF
      IF Upper( AllTrim( hb_ValToStr( HB_HGetDef( hF, "por_cancelar", "" ) ) ) ) == "S"
         cError := "La factura " + hInfo[ "folio" ] + " tiene una cancelación en proceso ante el SAT."
         RETURN .F.
      ENDIF
   ENDIF

   // Pagos de esta factura con el complemento sin timbrar: primero se resuelven.
   nPend := NumeroValor( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COUNT(DISTINCT p.id_pago) FROM mov_clientes_detalle a " + ;
      "JOIN mov_clientes_pagos p ON p.id_empresa=a.id_empresa AND p.id_pago=a.id_pago " + ;
      "WHERE a.id_empresa=? AND a.tipo_movimiento='ABONO' AND COALESCE(a.estatus,'')<>'CANCELADO' " + ;
      "AND a.id_fila_relacionada=? AND p.estatus IN ('PENDIENTE','COMPLEMENTO GENERADO')", ;
      AppData:cIDCompany, nIdCargo ) ) )
   IF nPend > 0
      cError := "La factura " + hInfo[ "folio" ] + " tiene " + hb_NToS( nPend ) + ;
                IIF( nPend == 1, " pago", " pagos" ) + " con el complemento sin timbrar." + CRLF + CRLF + ;
                "Timbre el complemento (o elimine el pago sin timbrar) antes de liquidarla."
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Ventana para capturar fecha, forma de pago y observacion de la liquidacion.
//------------------------------------------------------------------------------
STATIC FUNCTION PPD_PedirLiquidar( hInfo, dFecha, cForma, cFormaTxt, cObs )

   LOCAL aFormas := { { "01", "01 Efectivo" }, ;
                      { "02", "02 Cheque nominativo" }, ;
                      { "03", "03 Transferencia electrónica" }, ;
                      { "04", "04 Tarjeta de crédito" }, ;
                      { "28", "28 Tarjeta de débito" }, ;
                      { "99", "99 Otra (explíquela en la observación)" } }
   LOCAL oForm, oPanel, oEdFecha, oCbxForma, oEdObs, aF
   LOCAL oFont, oFontB, oFontTit
   LOCAL nY, lOk, nForma := 3
   LOCAL nAncho := 640, nAlto := 440, nMargen := 24

   dFecha := Date()
   cObs   := ""

   oFont    := TFont():Create( "Segoe UI", 11, 0, 400 )
   oFontB   := TFont():Create( "Segoe UI", 11, 0, 700 )
   oFontTit := TFont():Create( "Segoe UI", 14, 0, 700 )

   DO WHILE .T.

      WITH OBJECT oForm := TForm():New( Application:oMainForm )
         :SetClientSize( nAncho, nAlto )
         :cText     := "Liquidar sin complemento la factura " + hInfo[ "folio" ]
         :lCentered := .T.
         :Create()
      END

      nY := 18
      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 30 )
         :cText := "Liquidar sin complemento la factura " + hInfo[ "folio" ]
         :lParentFont := .F.
         :oFont := oFontTit
         :nClrText := RGB( 20, 50, 100 )
         :Create()
      END
      nY += 38

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Cliente: " + hInfo[ "nombre" ]
         :lParentFont := .F.
         :oFont := oFont
         :Create()
      END
      nY += 26

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Total: " + AllTrim( Transform( hInfo[ "importe_cargo" ], "999,999,999.99" ) ) + ;
                   "     Saldo que se liquida: " + AllTrim( Transform( hInfo[ "saldo" ], "999,999,999.99" ) )
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "No se genera complemento de pago (REP). Queda en la bitácora de CxC."
         :lParentFont := .F.
         :oFont := oFont
         :nClrText := RGB( 90, 90, 90 )
         :Create()
      END
      nY += 36

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, 200, 24 )
         :cText := "Fecha del pago:"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen + 200, nY, 300, 24 )
         :cText := "Forma de pago:"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT oEdFecha := TDateEdit():New( oForm )
         :SetBounds( nMargen, nY, 160, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :Create()
      END
      oEdFecha:Value := dFecha

      WITH OBJECT oCbxForma := TCombobox():New( oForm )
         :SetBounds( nMargen + 200, nY, nAncho - 2 * nMargen - 200, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :nStyle := csDROPDOWNLIST
         :Create()
      END
      FOR EACH aF IN aFormas
         oCbxForma:AddItem( aF[ 2 ] )
      NEXT
      oCbxForma:nIndex := nForma
      nY += 44

      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 24 )
         :cText := "Observación (obligatoria: por qué no lleva complemento):"
         :lParentFont := .F.
         :oFont := oFontB
         :Create()
      END
      nY += 26

      WITH OBJECT oEdObs := TEdit():New( oForm )
         :SetBounds( nMargen, nY, nAncho - 2 * nMargen, 30 )
         :lParentFont := .F.
         :oFont := oFont
         :Value := cObs
         :Create()
      END

      WITH OBJECT oPanel := TPanel():New( oForm )
         :SetBounds( 0, nAlto - 64, nAncho, 64 )
         :nAlign := alBOTTOM
         :Create()
      END

      WITH OBJECT TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 200, 12, 200, 40 )
         :cText := "Continuar"
         :lParentFont := .F.
         :oFont := oFontB
         :nModalResult := mrOK
         :Create()
      END

      WITH OBJECT TButton():New( oPanel )
         :SetBounds( nAncho - nMargen - 200 - 16 - 140, 12, 140, 40 )
         :cText := "Regresar"
         :lParentFont := .F.
         :oFont := oFont
         :nModalResult := mrCANCEL
         :lCancel := .T.
         :lDefault := .T.
         :Create()
      END

      oForm:ShowModal()
      lOk    := ( oForm:nModalResult == mrOK )
      dFecha := oEdFecha:Value
      nForma := oCbxForma:nIndex
      cObs   := Left( AllTrim( hb_ValToStr( oEdObs:Value ) ), 200 )
      oForm:End()

      IF ! lOk
         RETURN .F.
      ENDIF

      DO CASE
      CASE ! HB_ISDATE( dFecha ) .OR. Empty( dFecha )
         AvisoGrande( "Capture la fecha del pago.", "Liquidar sin complemento" )
         dFecha := Date()
      CASE dFecha > Date()
         AvisoGrande( "La fecha del pago no puede ser posterior a hoy.", "Liquidar sin complemento" )
      CASE HB_ISDATE( hInfo[ "fecha_factura" ] ) .AND. ! Empty( hInfo[ "fecha_factura" ] ) .AND. dFecha < hInfo[ "fecha_factura" ]
         AvisoGrande( "La fecha del pago no puede ser anterior a la factura (" + ;
                      DToC( hInfo[ "fecha_factura" ] ) + ").", "Liquidar sin complemento" )
      CASE nForma < 1 .OR. nForma > Len( aFormas )
         AvisoGrande( "Elija la forma de pago.", "Liquidar sin complemento" )
         nForma := 3
      CASE Len( cObs ) < 10
         AvisoGrande( "Capture la observación (al menos 10 letras): por qué esta factura se liquida " + ;
                      "sin complemento de pago.", "Liquidar sin complemento" )
      OTHERWISE
         EXIT
      ENDCASE
   ENDDO

   cForma    := aFormas[ nForma ][ 1 ]
   cFormaTxt := aFormas[ nForma ][ 2 ]

RETURN .T.
