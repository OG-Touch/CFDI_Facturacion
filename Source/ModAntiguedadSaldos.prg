/*
 * ModAntiguedadSaldos.prg
 * Reporte de antigüedad de saldos de Cuentas por Cobrar (solo lectura).
 * Se abre desde Cobranza PPD (botón "Antigüedad de saldos").
 *
 * AntiguedadSaldos()
 *
 * Por cliente: saldo, por vencer, 1-30, 31-60, 61-90 y más de 90 días según
 * el vencimiento de cada cargo, vencido, límite de crédito y situación
 * (BLOQUEADO / EXCEDIDO). Ordenado por vencido, de mayor a menor.
 *
 * Saldo de cada cargo:
 *   - corte hoy (o después): saldo_documento, el mismo que usa Cobranza PPD;
 *   - corte anterior: importe del cargo menos sus abonos no cancelados con
 *     fecha_movimiento hasta el corte (igual que el estado de cuenta).
 * Cargos CANCELADO no cuentan: así quedan fuera las remisiones canceladas, las
 * facturadas por ticket (ModRemisionFactura cierra su cargo) y los cargos de
 * facturas que nunca se timbraron (script 30).
 * Vencimiento: fecha_vencimiento o, si no hay, fecha + días de crédito.
 * Límite y bloqueo: cat_clientes.limite (0 = sin límite) y bloqueado = 'SI'.
 * Exportar: Excel del resumen y del detalle de un cliente (carpeta Excel) y PDF
 * del resumen con Reportes\AntiguedadSaldos-CxC.fr3.
 * Estado de cuenta del cliente: EstadoCuentaClienteCxC() de ModCobranzaPPD.prg.
 * Cartera por vendedor: Excel con nombre, dirección y teléfono de los clientes.
 */
#include "Xailer.ch"

#define ANT_ANCHO   1380
#define ANT_ALTO    780
#define ANT_MARGEN  16
#define ANT_TITULO  "Antigüedad de saldos"
// Opciones del filtro de situación; 2 a 5 son iguales (en mayúsculas) a hFila[ "situacion" ].
// Columnas de la lista: nombre (para "Orden:") y llave de hFila, en el orden de AddColumn.
#define ANT_COLUMNAS  { "Clave", "Cliente", "RFC", "Saldo", "Por vencer", "1-30", "31-60", "61-90", "+90", "Vencido", "Límite", "Situación" }
#define ANT_CAMPOS    { "id_cliente", "nombre", "rfc", "saldo", "por_vencer", "r1", "r2", "r3", "r4", "vencido", "limite", "situacion" }
#define ANT_SITUACIONES { "Todos", "Al corriente", "Con vencido", "Excedido", "Bloqueado", "Excedido o bloqueado" }

//------------------------------------------------------------------------------
FUNCTION AntiguedadSaldos()

   LOCAL oForm, oPanel, oLV, oFont, oFontB, oFontTit, oFontTot, oFontF, oFontFB
   LOCAL h, nY, nX, nAnchoTot, aTot, n, aVend, aV, cClaveSes, nPos

   oFont    := TFont():Create( "Segoe UI", 10, 0, 400 )
   oFontB   := TFont():Create( "Segoe UI", 10, 0, 700 )
   oFontTit := TFont():Create( "Segoe UI", 14, 0, 700 )
   oFontTot := TFont():Create( "Segoe UI", 13, 0, 700 )
   oFontF   := TFont():Create( "Segoe UI", 12, 0, 400 )
   oFontFB  := TFont():Create( "Segoe UI", 12, 0, 700 )

   h := { "filas" => {}, "vendedores" => {}, "tot" => {}, "desc" => "", "ordCol" => 0, "ordAsc" => .F. }

   WITH OBJECT oForm := TForm():New( Application:oMainForm )
      :SetClientSize( ANT_ANCHO, ANT_ALTO )
      :cText     := ANT_TITULO + " - Cuentas por cobrar"
      :lCentered := .T.
      :Create()
   END
   h[ "form" ] := oForm

   nY := 12
   WITH OBJECT TLabel():New( oForm )
      :SetBounds( ANT_MARGEN, nY, ANT_ANCHO - 2 * ANT_MARGEN, 28 )
      :cText := "Antigüedad de saldos por cliente (según el vencimiento de cada documento)"
      :lParentFont := .F.
      :oFont := oFontTit
      :Create()
   END
   nY += 40

   // ---- Filtros (letra 12: los equipos de MOEL tienen poca resolucion)
   nX := ANT_MARGEN
   ANT_Etiqueta( oForm, nX, nY + 6, 54, "Corte:", oFontFB )
   nX += 56
   WITH OBJECT h[ "edCorte" ] := TDateEdit():New( oForm )
      :SetBounds( nX, nY, 145, 34 )
      :lParentFont := .F.
      :oFont := oFontF
      :Create()
   END
   h[ "edCorte" ]:Value := Date()
   nX += 157

   ANT_Etiqueta( oForm, nX, nY + 6, 84, "Vendedor:", oFontFB )
   nX += 86
   WITH OBJECT h[ "cbxVend" ] := TCombobox():New( oForm )
      :SetBounds( nX, nY, 250, 34 )
      :lParentFont := .F.
      :oFont := oFontF
      :nStyle := csDROPDOWNLIST
      :Create()
   END
   aVend := ANT_Vendedores()
   h[ "vendedores" ] := aVend
   FOR EACH aV IN aVend
      h[ "cbxVend" ]:AddItem( aV[ 2 ] )
   NEXT
   h[ "cbxVend" ]:nIndex := 1
   // Etapa 2 (PIN/roles): el VENDEDOR que abrio Facturas solo ve sus documentos;
   // el combo queda fijo en su clave y el filtro se agrega siempre en ANT_Cargar.
   h[ "filtroSesion" ] := FiltroVendedorSesion( "FACTURAS", "c.id_vendedor" )
   cClaveSes := ClaveVendedorSesion( "FACTURAS" )
   IF cClaveSes != NIL
      nPos := AScan( aVend, {| a | Val( cClaveSes ) > 0 .AND. Val( a[ 1 ] ) == Val( cClaveSes ) } )
      IF nPos > 0
         h[ "cbxVend" ]:nIndex := nPos
      ENDIF
      h[ "cbxVend" ]:lEnabled := .F.
   ENDIF
   nX += 262

   ANT_Etiqueta( oForm, nX, nY + 6, 66, "Cliente:", oFontFB )
   nX += 68
   WITH OBJECT h[ "edCliente" ] := TEdit():New( oForm )
      :SetBounds( nX, nY, 200, 34 )
      :lParentFont := .F.
      :oFont := oFontF
      :Value := ""
      :Create()
   END
   nX += 212

   ANT_Etiqueta( oForm, nX, nY + 6, 44, "Tipo:", oFontFB )
   nX += 46
   WITH OBJECT h[ "cbxTipo" ] := TCombobox():New( oForm )
      :SetBounds( nX, nY, 145, 34 )
      :lParentFont := .F.
      :oFont := oFontF
      :nStyle := csDROPDOWNLIST
      :Create()
   END
   h[ "cbxTipo" ]:AddItem( "Todos" )
   h[ "cbxTipo" ]:AddItem( "Facturas" )
   h[ "cbxTipo" ]:AddItem( "Remisiones" )
   h[ "cbxTipo" ]:nIndex := 1
   nX += 157

   WITH OBJECT h[ "chkVencidos" ] := TCheckbox():New( oForm )
      :SetBounds( nX, nY + 5, 140, 26 )
      :cText := "Solo vencidos"
      :lParentFont := .F.
      :oFont := oFontF
      :Create()
   END
   nX += 146

   WITH OBJECT TButton():New( oForm )
      :SetBounds( nX, nY - 1, ANT_ANCHO - ANT_MARGEN - nX, 36 )
      :cText := "Actualizar"
      :lParentFont := .F.
      :oFont := oFontFB
      :OnClick := {|| ANT_Refrescar( h ) }
      :Create()
   END
   nY += 48

   // ---- Totales generales (como las tarjetas de Cobranza PPD)
   aTot := { "Saldo total", "Por vencer", "1 a 30 días", "31 a 60 días", ;
             "61 a 90 días", "Más de 90 días", "Vencido" }
   nAnchoTot := Int( ( ANT_ANCHO - 2 * ANT_MARGEN - 6 * 8 ) / 7 )
   h[ "tot" ] := Array( Len( aTot ) )
   FOR n := 1 TO Len( aTot )
      nX := ANT_MARGEN + ( n - 1 ) * ( nAnchoTot + 8 )
      WITH OBJECT TLabel():New( oForm )
         :SetBounds( nX, nY, nAnchoTot, 20 )
         :cText := aTot[ n ]
         :lParentFont := .F.
         :oFont := oFont
         :nAlignment := taCENTER
         :Create()
      END
      WITH OBJECT h[ "tot" ][ n ] := TLabel():New( oForm )
         :SetBounds( nX, nY + 20, nAnchoTot, 28 )
         :cText := "0.00"
         :lParentFont := .F.
         :oFont := oFontTot
         :nAlignment := taCENTER
         :nClrText := IIF( n >= 4, RGB( 180, 30, 30 ), IIF( n == 3, RGB( 190, 110, 0 ), RGB( 30, 30, 30 ) ) )
         :Create()
      END
   NEXT
   nY += 56

   WITH OBJECT h[ "lblResumen" ] := TLabel():New( oForm )
      :SetBounds( ANT_MARGEN, nY + 8, ANT_ANCHO - 2 * ANT_MARGEN - 330, 22 )
      :cText := ""
      :lParentFont := .F.
      :oFont := oFontB
      :Create()
   END

   // Situación: filtra lo ya calculado, sin volver a leer.
   ANT_Etiqueta( oForm, ANT_ANCHO - ANT_MARGEN - 300, nY + 6, 86, "Situación:", oFontFB )
   WITH OBJECT h[ "cbxSit" ] := TCombobox():New( oForm )
      :SetBounds( ANT_ANCHO - ANT_MARGEN - 210, nY, 210, 34 )
      :lParentFont := .F.
      :oFont := oFontF
      :nStyle := csDROPDOWNLIST
      :Create()
   END
   FOR EACH aV IN ANT_SITUACIONES
      h[ "cbxSit" ]:AddItem( aV )
   NEXT
   h[ "cbxSit" ]:nIndex := 1
   h[ "cbxSit" ]:OnChange := {|| ANT_Mostrar( h ) }
   nY += 40

   // ---- Lista por cliente
   WITH OBJECT oLV := TListView():New( oForm )
      :SetBounds( ANT_MARGEN, nY, ANT_ANCHO - 2 * ANT_MARGEN, ANT_ALTO - nY - 64 )
      :lParentFont := .F.
      :oFont := oFont
      :lFullRowSelect := .T.
      :lGridLines := .T.
      :lSingleSel := .T.
      :Create()
   END
   oLV:nView := lvDETAILS
   oLV:AddColumn( "Clave", 95 )
   oLV:AddColumn( "Cliente", 240 )
   oLV:AddColumn( "RFC", 120 )
   oLV:AddColumn( "Saldo", 100, taRIGHT )
   oLV:AddColumn( "Por vencer", 95, taRIGHT )
   oLV:AddColumn( "1-30", 92, taRIGHT )
   oLV:AddColumn( "31-60", 92, taRIGHT )
   oLV:AddColumn( "61-90", 92, taRIGHT )
   oLV:AddColumn( "+90", 92, taRIGHT )
   oLV:AddColumn( "Vencido", 100, taRIGHT )
   oLV:AddColumn( "Límite", 95, taRIGHT )
   oLV:AddColumn( "Situación", 125 )
   // Doble clic: documentos del cliente (WM_LBUTTONDBLCLK de TControl).
   oLV:OnDblClick := {|| ANT_Detalle( h ) }
   // BLOQUEADO en rojo y EXCEDIDO en naranja (todo el renglón).
   oLV:OnDrawCell := {| o, oItem, nCol, nClrText, nClrPane, hDC, aRect, nStage | ;
                        ANT_ColorFila( oItem, @nClrText, nStage ) }
   // Clic en el encabezado: ordena por esa columna (otro clic invierte).
   oLV:OnColumnClick := {| o, nCol | ANT_Ordenar( h, nCol ), NIL }
   h[ "lv" ] := oLV

   WITH OBJECT oPanel := TPanel():New( oForm )
      :SetBounds( 0, ANT_ALTO - 56, ANT_ANCHO, 56 )
      :nAlign := alBOTTOM
      :Create()
   END

   WITH OBJECT TButton():New( oPanel )
      :SetBounds( ANT_MARGEN, 10, 260, 36 )
      :cText := "Ver documentos del cliente"
      :lParentFont := .F.
      :oFont := oFontB
      :OnClick := {|| ANT_Detalle( h ) }
      :Create()
   END

   // Cierra esta ventana y deja Cobranza PPD filtrada por el cliente.
   WITH OBJECT TButton():New( oPanel )
      :SetBounds( ANT_MARGEN + 270, 10, 210, 36 )
      :cText := "Ver en Cobranza PPD"
      :lParentFont := .F.
      :oFont := oFontB
      :OnClick := {|| ANT_IrCobranza( h, oForm ) }
      :Create()
   END

   // Catalogo de clientes del vendedor del combo (Excel), tengan saldo o no.
   WITH OBJECT TButton():New( oPanel )
      :SetBounds( ANT_MARGEN + 490, 10, 220, 36 )
      :cText := "Cartera por vendedor"
      :lParentFont := .F.
      :oFont := oFontB
      :OnClick := {|| ANT_CarteraVendedor( h ) }
      :Create()
   END

   WITH OBJECT TButton():New( oPanel )
      :SetBounds( ANT_ANCHO - ANT_MARGEN - 130 - 2 * 160 - 190, 10, 180, 36 )
      :cText := "Estado de cuenta"
      :lParentFont := .F.
      :oFont := oFontB
      :OnClick := {|| ANT_EstadoCuenta( h, ANT_ClienteSel( h ) ) }
      :Create()
   END

   WITH OBJECT TButton():New( oPanel )
      :SetBounds( ANT_ANCHO - ANT_MARGEN - 130 - 2 * 160, 10, 150, 36 )
      :cText := "Exportar a Excel"
      :lParentFont := .F.
      :oFont := oFontB
      :OnClick := {|| ANT_ExcelResumen( h ) }
      :Create()
   END

   WITH OBJECT TButton():New( oPanel )
      :SetBounds( ANT_ANCHO - ANT_MARGEN - 130 - 160, 10, 150, 36 )
      :cText := "Imprimir (PDF)"
      :lParentFont := .F.
      :oFont := oFontB
      :OnClick := {|| ANT_Imprimir( h ) }
      :Create()
   END

   WITH OBJECT TButton():New( oPanel )
      :SetBounds( ANT_ANCHO - ANT_MARGEN - 130, 10, 130, 36 )
      :cText := "Cerrar"
      :lParentFont := .F.
      :oFont := oFont
      :nModalResult := mrCANCEL
      :lCancel := .T.
      :Create()
   END

   ANT_Refrescar( h )

   oForm:ShowModal()
   oForm:End()

// Cliente elegido con "Ver en Cobranza PPD" (hash con id_cliente, nombre y rfc) o NIL.
RETURN IIF( hb_HHasKey( h, "irCobranza" ), h[ "irCobranza" ], NIL )

//------------------------------------------------------------------------------
STATIC FUNCTION ANT_IrCobranza( h, oForm )

   LOCAL hCli := ANT_ClienteSel( h )

   IF hCli == NIL
      RETURN NIL
   ENDIF
   h[ "irCobranza" ] := hCli
   oForm:Close()

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Etiqueta( oForm, nX, nY, nAncho, cTexto, oFont )

   WITH OBJECT TLabel():New( oForm )
      :SetBounds( nX, nY, nAncho, 22 )
      :cText := cTexto
      :lParentFont := .F.
      :oFont := oFont
      :Create()
   END

RETURN NIL

//------------------------------------------------------------------------------
// Vuelve a leer con los filtros y llena totales y lista.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Refrescar( h )

   LOCAL dCorte := h[ "edCorte" ]:Value

   IF ValType( dCorte ) != "D" .OR. Empty( dCorte )
      dCorte := Date()
      h[ "edCorte" ]:Value := dCorte
   ENDIF

   Wait_On( "Calculando la antigüedad de saldos..", ANT_TITULO )
   h[ "todas" ] := ANT_Cargar( h, dCorte )
   Wait_Off()
   IF h[ "ordCol" ] > 0
      ANT_AplicarOrden( h )
   ENDIF

   ANT_Mostrar( h )

RETURN NIL

//------------------------------------------------------------------------------
// Llena lista y totales con los clientes de la situación elegida. Excel, PDF,
// detalle y estado de cuenta usan h[ "filas" ], o sea, lo que se ve.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Mostrar( h )

   LOCAL oLV := h[ "lv" ], hFila, aSum := { 0, 0, 0, 0, 0, 0, 0 }, n, nDocs := 0
   LOCAL dCorte := h[ "corte" ], nSit := h[ "cbxSit" ]:nIndex, cSit := ""
   LOCAL nBloq := 0, nExced := 0, cResumen

   IF ! hb_HHasKey( h, "todas" )
      RETURN NIL
   ENDIF
   IF nSit > 1 .AND. nSit <= Len( ANT_SITUACIONES )
      cSit := ANT_SITUACIONES[ nSit ]
   ELSE
      nSit := 1
   ENDIF

   h[ "filas" ] := {}
   FOR EACH hFila IN h[ "todas" ]
      DO CASE
      CASE nSit == 1
      CASE nSit == 6 .AND. hFila[ "situacion" ] $ "BLOQUEADO,EXCEDIDO"
      CASE nSit >= 2 .AND. nSit <= 5 .AND. hFila[ "situacion" ] == Upper( cSit )
      OTHERWISE
         LOOP
      ENDCASE
      AAdd( h[ "filas" ], hFila )
   NEXT
   h[ "desc" ] := h[ "descBase" ] + IIF( nSit > 1, "   Situación: " + cSit, "" )

   oLV:DeleteAllItems()
   FOR EACH hFila IN h[ "filas" ]
      IF hFila[ "situacion" ] == "BLOQUEADO"
         nBloq++
      ELSEIF hFila[ "situacion" ] == "EXCEDIDO"
         nExced++
      ENDIF
      aSum[ 1 ] += hFila[ "saldo" ]
      aSum[ 2 ] += hFila[ "por_vencer" ]
      aSum[ 3 ] += hFila[ "r1" ]
      aSum[ 4 ] += hFila[ "r2" ]
      aSum[ 5 ] += hFila[ "r3" ]
      aSum[ 6 ] += hFila[ "r4" ]
      aSum[ 7 ] += hFila[ "vencido" ]
      nDocs     += hFila[ "docs" ]
      oLV:AddItem( hFila[ "id_cliente" ], 0, 0, 0, ;
                   { hFila[ "nombre" ], ;
                     hFila[ "rfc" ], ;
                     ANT_Mon( hFila[ "saldo" ] ), ;
                     ANT_Mon( hFila[ "por_vencer" ] ), ;
                     ANT_Mon( hFila[ "r1" ] ), ;
                     ANT_Mon( hFila[ "r2" ] ), ;
                     ANT_Mon( hFila[ "r3" ] ), ;
                     ANT_Mon( hFila[ "r4" ] ), ;
                     ANT_Mon( hFila[ "vencido" ] ), ;
                     IIF( hFila[ "limite" ] > 0, ANT_Mon( hFila[ "limite" ] ), "" ), ;
                     hFila[ "situacion" ] } )
   NEXT

   FOR n := 1 TO Len( aSum )
      h[ "tot" ][ n ]:cText := ANT_Mon( aSum[ n ] )
   NEXT
   cResumen := "Corte al " + DToC( dCorte ) + ":  " + ;
               hb_NToS( Len( h[ "filas" ] ) ) + IIF( Len( h[ "filas" ] ) == 1, " cliente", " clientes" ) + ;
               ", " + hb_NToS( nDocs ) + IIF( nDocs == 1, " documento", " documentos" ) + " con saldo."
   IF nBloq + nExced > 0
      cResumen += "  Bloqueados: " + hb_NToS( nBloq ) + ", excedidos: " + hb_NToS( nExced ) + "."
   ENDIF
   IF dCorte < Date()
      cResumen += "  (Saldo reconstruido con los abonos al corte.)"
   ENDIF
   IF h[ "ordCol" ] > 0
      cResumen += "  Orden: " + ANT_COLUMNAS[ h[ "ordCol" ] ] + ;
                  IIF( h[ "ordAsc" ], " (menor a mayor)", " (mayor a menor)" ) + "."
   ENDIF
   h[ "lblResumen" ]:cText := cResumen

RETURN NIL

//------------------------------------------------------------------------------
// Clic en el encabezado de la columna nCol (1 = Clave ... 12 = Situación).
// Textos empiezan de A a Z; importes de mayor a menor. Otro clic invierte.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Ordenar( h, nCol )

   IF ! HB_ISNUMERIC( nCol ) .OR. nCol < 1 .OR. nCol > Len( ANT_CAMPOS ) .OR. ! hb_HHasKey( h, "todas" )
      RETURN NIL
   ENDIF
   IF h[ "ordCol" ] == nCol
      h[ "ordAsc" ] := ! h[ "ordAsc" ]
   ELSE
      h[ "ordCol" ] := nCol
      h[ "ordAsc" ] := ( nCol <= 3 .OR. nCol == 12 )
   ENDIF
   ANT_AplicarOrden( h )
   ANT_Mostrar( h )

RETURN NIL

//------------------------------------------------------------------------------
// Ordena h[ "todas" ] por la columna elegida; empates por nombre del cliente.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_AplicarOrden( h )

   LOCAL cCampo := ANT_CAMPOS[ h[ "ordCol" ] ], lAsc := h[ "ordAsc" ]

   ASort( h[ "todas" ],,, {| a, b | ANT_Antes( a, b, cCampo, lAsc ) } )

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Antes( a, b, cCampo, lAsc )

   LOCAL xA := a[ cCampo ], xB := b[ cCampo ]

   IF HB_ISNUMERIC( xA )
      xA := Round( xA, 2 )
      xB := Round( xB, 2 )
   ELSE
      xA := Upper( AllTrim( xA ) )
      xB := Upper( AllTrim( xB ) )
   ENDIF
   IF xA == xB
      RETURN Upper( a[ "nombre" ] ) < Upper( b[ "nombre" ] )
   ENDIF

RETURN IIF( lAsc, xA < xB, xA > xB )

//------------------------------------------------------------------------------
// OnDrawCell de la lista: color del texto según la situación (última columna).
// Devuelve 1 (CDRF_NEWFONT) cuando cambia el color; NIL deja el normal.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_ColorFila( oItem, nClrText, nStage )

   LOCAL aData, cSit

   IF nStage != 0x00010001 .OR. ! HB_ISOBJECT( oItem )   // CDDS_ITEMPREPAINT
      RETURN NIL
   ENDIF
   aData := oItem:aData
   IF ! HB_ISARRAY( aData ) .OR. Empty( aData )
      RETURN NIL
   ENDIF
   cSit := ATail( aData )
   DO CASE
   CASE cSit == "BLOQUEADO"
      nClrText := RGB( 200, 0, 0 )
   CASE cSit == "EXCEDIDO"
      nClrText := RGB( 215, 110, 0 )
   OTHERWISE
      RETURN NIL
   ENDCASE

RETURN 1

//------------------------------------------------------------------------------
// Una fila (hash) por cliente con saldo al corte, según los filtros.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Cargar( h, dCorte )

   LOCAL oConn := AppData:oMySQLMain
   LOCAL cInterno, cFiltro := "", cSQL, aRows, hRow, hFila, aFilas := {}
   LOCAL hCredito, cLlave, aCred, cCliente, cLike, nVend, nTipo

   // Filtros sobre el cargo
   nTipo := h[ "cbxTipo" ]:nIndex
   IF nTipo == 2
      cFiltro += " AND UPPER(COALESCE(c.origen,'')) <> 'REMISION'"
   ELSEIF nTipo == 3
      cFiltro += " AND UPPER(COALESCE(c.origen,'')) = 'REMISION'"
   ENDIF
   nVend := h[ "cbxVend" ]:nIndex
   IF nVend > 1 .AND. nVend <= Len( h[ "vendedores" ] )
      cFiltro += " AND c.id_vendedor = " + hb_NToS( Val( h[ "vendedores" ][ nVend ][ 1 ] ) )
   ENDIF
   cFiltro += hb_HGetDef( h, "filtroSesion", "" )
   cCliente := AllTrim( hb_ValToStr( h[ "edCliente" ]:Value ) )
   IF ! Empty( cCliente )
      cLike := "%" + cCliente + "%"
      cFiltro += " " + oConn:BuildSQLSt( "AND ( c.nombre_cliente LIKE ? OR c.rfc_cliente LIKE ? OR c.id_cliente = ? )", ;
                                   cLike, cLike, cCliente )
   ENDIF

   // Se guardan para que el detalle use exactamente lo que se ve en la lista.
   h[ "corte" ]   := dCorte
   h[ "filtro" ]  := cFiltro
   // Descripción de los filtros para Excel y PDF (lo que se cargó, no lo que se ve).
   h[ "descBase" ] := "Vendedor: " + IIF( nVend > 1 .AND. nVend <= Len( h[ "vendedores" ] ), h[ "vendedores" ][ nVend ][ 2 ], "Todos" ) + ;
                  "   Tipo: " + { "Todos", "Facturas", "Remisiones" }[ Max( 1, Min( 3, nTipo ) ) ] + ;
                  IIF( Empty( cCliente ), "", "   Cliente: " + cCliente ) + ;
                  IIF( h[ "chkVencidos" ]:lChecked, "   Solo vencidos", "" )
   cInterno := ANT_SQLCargos( dCorte, cFiltro )

   cSQL := oConn:BuildSQLSt( ;
      "SELECT x.id_cliente, x.rfc_cliente, MAX(x.nombre_cliente) AS nombre, COUNT(*) AS docs, " + ;
      "SUM(x.saldo_corte) AS saldo, " + ;
      "SUM(CASE WHEN x.vence IS NULL OR x.vence >= ? THEN x.saldo_corte ELSE 0 END) AS por_vencer, " + ;
      "SUM(CASE WHEN DATEDIFF(?, x.vence) BETWEEN 1 AND 30 THEN x.saldo_corte ELSE 0 END) AS r1, " + ;
      "SUM(CASE WHEN DATEDIFF(?, x.vence) BETWEEN 31 AND 60 THEN x.saldo_corte ELSE 0 END) AS r2, " + ;
      "SUM(CASE WHEN DATEDIFF(?, x.vence) BETWEEN 61 AND 90 THEN x.saldo_corte ELSE 0 END) AS r3, " + ;
      "SUM(CASE WHEN DATEDIFF(?, x.vence) > 90 THEN x.saldo_corte ELSE 0 END) AS r4 " + ;
      "FROM ( ", dCorte, dCorte, dCorte, dCorte, dCorte ) + cInterno + ;
      " ) x GROUP BY x.id_cliente, x.rfc_cliente"

   aRows := oConn:QueryArrayHash( cSQL )
   IF ! HB_ISARRAY( aRows )
      AvisoGrande( "No se pudo calcular la antigüedad de saldos." + CRLF + ANT_Txt( oConn:cLastError ), ANT_TITULO )
      RETURN aFilas
   ENDIF

   // Límite y bloqueo de los clientes (cat_clientes por RFC + clave)
   hCredito := { => }
   aCred := oConn:QueryArrayHash( ;
               "SELECT id_cliente, nif, bloqueado, limite FROM cat_clientes " + ;
               "WHERE COALESCE(limite,0) > 0 OR UPPER(TRIM(COALESCE(bloqueado,''))) = 'SI'" )
   IF HB_ISARRAY( aCred )
      FOR EACH hRow IN aCred
         cLlave := Upper( ANT_Txt( hRow[ "nif" ] ) ) + "|" + ANT_Txt( hRow[ "id_cliente" ] )
         hCredito[ cLlave ] := { Upper( ANT_Txt( hRow[ "bloqueado" ] ) ) == "SI", ANT_Num( hRow[ "limite" ] ) }
      NEXT
   ENDIF

   FOR EACH hRow IN aRows
      hFila := { "id_cliente" => ANT_Txt( hRow[ "id_cliente" ] ), ;
                 "rfc"        => ANT_Txt( hRow[ "rfc_cliente" ] ), ;
                 "nombre"     => ANT_Txt( hRow[ "nombre" ] ), ;
                 "docs"       => ANT_Num( hRow[ "docs" ] ), ;
                 "saldo"      => ANT_Num( hRow[ "saldo" ] ), ;
                 "por_vencer" => ANT_Num( hRow[ "por_vencer" ] ), ;
                 "r1"         => ANT_Num( hRow[ "r1" ] ), ;
                 "r2"         => ANT_Num( hRow[ "r2" ] ), ;
                 "r3"         => ANT_Num( hRow[ "r3" ] ), ;
                 "r4"         => ANT_Num( hRow[ "r4" ] ), ;
                 "limite"     => 0, ;
                 "bloqueado"  => .F., ;
                 "situacion"  => "" }
      hFila[ "vencido" ] := hFila[ "r1" ] + hFila[ "r2" ] + hFila[ "r3" ] + hFila[ "r4" ]
      IF h[ "chkVencidos" ]:lChecked .AND. hFila[ "vencido" ] < 0.005
         LOOP
      ENDIF
      cLlave := Upper( hFila[ "rfc" ] ) + "|" + hFila[ "id_cliente" ]
      IF hb_HHasKey( hCredito, cLlave )
         hFila[ "bloqueado" ] := hCredito[ cLlave ][ 1 ]
         hFila[ "limite" ]    := hCredito[ cLlave ][ 2 ]
      ENDIF
      DO CASE
      CASE hFila[ "bloqueado" ]
         hFila[ "situacion" ] := "BLOQUEADO"
      CASE hFila[ "limite" ] > 0 .AND. Round( hFila[ "saldo" ], 2 ) > hFila[ "limite" ]
         hFila[ "situacion" ] := "EXCEDIDO"
      CASE hFila[ "vencido" ] >= 0.005
         hFila[ "situacion" ] := "CON VENCIDO"
      OTHERWISE
         hFila[ "situacion" ] := "AL CORRIENTE"
      ENDCASE
      AAdd( aFilas, hFila )
   NEXT

   // Vencido de mayor a menor; luego saldo
   ASort( aFilas,,, {| a, b | IIF( Round( a[ "vencido" ], 2 ) == Round( b[ "vencido" ], 2 ), ;
                                  a[ "saldo" ] > b[ "saldo" ], a[ "vencido" ] > b[ "vencido" ] ) } )

RETURN aFilas

//------------------------------------------------------------------------------
// SELECT de los cargos con saldo al corte (un renglón por cargo): id_fila,
// id_cliente, rfc_cliente, nombre_cliente, folio_factura, fecha_factura,
// origen, importe_cargo, vence y saldo_corte. cFiltro: condiciones sobre c.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_SQLCargos( dCorte, cFiltro )

   LOCAL oConn := AppData:oMySQLMain, cEmp := AllTrim( AppData:cIDCompany )
   LOCAL cVenc, cCols

   cVenc := "COALESCE(c.fecha_vencimiento, DATE_ADD(c.fecha_factura, INTERVAL COALESCE(c.dias_credito,0) DAY))"
   cCols := "c.id_fila, c.id_cliente, c.rfc_cliente, c.nombre_cliente, c.folio_factura, c.fecha_factura, " + ;
            "COALESCE(c.origen,'') AS origen, COALESCE(c.importe_cargo,0) AS importe_cargo, " + cVenc + " AS vence, "

   // Corte hoy: el saldo vivo del cargo (el mismo de Cobranza PPD).
   IF dCorte >= Date()
      RETURN oConn:BuildSQLSt( ;
         "SELECT " + cCols + "c.saldo_documento AS saldo_corte " + ;
         "FROM mov_clientes_detalle c " + ;
         "WHERE c.id_empresa = ? AND c.tipo_movimiento = 'CARGO' " + ;
         "AND COALESCE(c.estatus,'') <> 'CANCELADO' AND c.saldo_documento > 0 " + cFiltro, cEmp )
   ENDIF

   // Corte anterior: importe menos los abonos hasta el corte.
RETURN oConn:BuildSQLSt( ;
         "SELECT " + cCols + ;
         "c.importe_cargo - COALESCE(SUM(a.importe_abono),0) AS saldo_corte " + ;
         "FROM mov_clientes_detalle c " + ;
         "LEFT JOIN mov_clientes_detalle a ON a.id_empresa = c.id_empresa " + ;
         "AND a.id_fila_relacionada = c.id_fila AND a.tipo_movimiento = 'ABONO' " + ;
         "AND COALESCE(a.estatus,'') <> 'CANCELADO' AND a.fecha_movimiento <= ? " + ;
         "WHERE c.id_empresa = ? AND c.tipo_movimiento = 'CARGO' " + ;
         "AND COALESCE(c.estatus,'') <> 'CANCELADO' AND c.fecha_factura <= ? " + cFiltro + ;
         " GROUP BY c.id_fila, c.id_cliente, c.rfc_cliente, c.nombre_cliente, c.folio_factura, " + ;
         "c.fecha_factura, c.origen, c.fecha_vencimiento, c.dias_credito, c.importe_cargo " + ;
         "HAVING saldo_corte > 0.005", dCorte, cEmp, dCorte )

//------------------------------------------------------------------------------
// Documentos con saldo del cliente seleccionado (mismo corte y filtros con que
// se cargó la lista).
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Detalle( h )

   LOCAL oConn := AppData:oMySQLMain, hCli, dCorte, cSQL, aRows, hRow
   LOCAL oForm, oLV, oFont, oFontB, oFontTit, nY, cTipo, nDias, nPagado, nSaldo
   LOCAL nTotal := 0, nTotPagado := 0, nTotSaldo := 0, nTotVencido := 0, aDocs := {}

   IF ( hCli := ANT_ClienteSel( h ) ) == NIL
      RETURN NIL
   ENDIF
   dCorte := h[ "corte" ]

   cSQL := oConn:BuildSQLSt( "SELECT x.*, DATEDIFF(?, x.vence) AS dias FROM ( ", dCorte ) + ;
           ANT_SQLCargos( dCorte, h[ "filtro" ] + ;
              " " + oConn:BuildSQLSt( "AND c.id_cliente = ? AND c.rfc_cliente = ?", hCli[ "id_cliente" ], hCli[ "rfc" ] ) ) + ;
           " ) x ORDER BY x.vence IS NULL, x.vence, x.fecha_factura, x.folio_factura"

   Wait_On( "Leyendo los documentos de " + hCli[ "nombre" ] + "..", ANT_TITULO )
   aRows := oConn:QueryArrayHash( cSQL )
   Wait_Off()
   IF ! HB_ISARRAY( aRows )
      AvisoGrande( "No se pudieron leer los documentos." + CRLF + ANT_Txt( oConn:cLastError ), ANT_TITULO )
      RETURN NIL
   ENDIF

   oFont    := TFont():Create( "Segoe UI", 10, 0, 400 )
   oFontB   := TFont():Create( "Segoe UI", 10, 0, 700 )
   oFontTit := TFont():Create( "Segoe UI", 13, 0, 700 )

   WITH OBJECT oForm := TForm():New( Application:oMainForm )
      :SetClientSize( 1140, 620 )
      :cText     := ANT_TITULO + " - " + hCli[ "nombre" ]
      :lCentered := .T.
      :Create()
   END

   nY := 12
   WITH OBJECT TLabel():New( oForm )
      :SetBounds( ANT_MARGEN, nY, 1140 - 2 * ANT_MARGEN, 26 )
      :cText := hCli[ "id_cliente" ] + "  " + hCli[ "nombre" ] + "  (" + hCli[ "rfc" ] + ")"
      :lParentFont := .F.
      :oFont := oFontTit
      :Create()
   END
   nY += 30
   WITH OBJECT TLabel():New( oForm )
      :SetBounds( ANT_MARGEN, nY, 1140 - 2 * ANT_MARGEN, 22 )
      :cText := "Corte al " + DToC( dCorte ) + ".  Límite: " + ;
                IIF( hCli[ "limite" ] > 0, ANT_Mon( hCli[ "limite" ] ), "sin límite" ) + ;
                ".  Situación: " + hCli[ "situacion" ]
      :lParentFont := .F.
      :oFont := oFont
      :nClrText := IIF( hCli[ "situacion" ] $ "BLOQUEADO,EXCEDIDO", RGB( 180, 30, 30 ), RGB( 30, 30, 30 ) )
      :Create()
   END
   nY += 30

   WITH OBJECT oLV := TListView():New( oForm )
      :SetBounds( ANT_MARGEN, nY, 1140 - 2 * ANT_MARGEN, 620 - nY - 100 )
      :lParentFont := .F.
      :oFont := oFont
      :lFullRowSelect := .T.
      :lGridLines := .T.
      :lSingleSel := .T.
      :Create()
   END
   oLV:nView := lvDETAILS
   oLV:AddColumn( "Folio", 120 )
   oLV:AddColumn( "Tipo", 90 )
   oLV:AddColumn( "Fecha", 95 )
   oLV:AddColumn( "Vencimiento", 105 )
   oLV:AddColumn( "Días vencido", 100, taRIGHT )
   oLV:AddColumn( "Total", 120, taRIGHT )
   oLV:AddColumn( "Pagado", 120, taRIGHT )
   oLV:AddColumn( "Saldo", 120, taRIGHT )
   oLV:AddColumn( "Antigüedad", 210 )

   FOR EACH hRow IN aRows
      cTipo   := IIF( Upper( ANT_Txt( hRow[ "origen" ] ) ) == "REMISION", "Remisión", "Factura" )
      nSaldo  := ANT_Num( hRow[ "saldo_corte" ] )
      nPagado := ANT_Num( hRow[ "importe_cargo" ] ) - nSaldo
      IF Abs( nPagado ) < 0.005
         nPagado := 0
      ENDIF
      nDias := ANT_Num( hRow[ "dias" ] )
      nTotal     += ANT_Num( hRow[ "importe_cargo" ] )
      nTotPagado += nPagado
      nTotSaldo  += nSaldo
      IF nDias > 0
         nTotVencido += nSaldo
      ENDIF
      oLV:AddItem( ANT_Txt( hRow[ "folio_factura" ] ), 0, 0, 0, ;
                   { cTipo, ;
                     ANT_Fecha( hRow[ "fecha_factura" ] ), ;
                     ANT_Fecha( hRow[ "vence" ] ), ;
                     IIF( nDias > 0, hb_NToS( nDias ), "" ), ;
                     ANT_Mon( ANT_Num( hRow[ "importe_cargo" ] ) ), ;
                     ANT_Mon( nPagado ), ;
                     ANT_Mon( nSaldo ), ;
                     ANT_Rango( nDias, hRow[ "vence" ] ) } )
      AAdd( aDocs, { ANT_Txt( hRow[ "folio_factura" ] ), cTipo, ANT_Fecha( hRow[ "fecha_factura" ] ), ;
                     ANT_Fecha( hRow[ "vence" ] ), IIF( nDias > 0, nDias, NIL ), ;
                     ANT_Num( hRow[ "importe_cargo" ] ), nPagado, nSaldo, ANT_Rango( nDias, hRow[ "vence" ] ) } )
   NEXT
   nY += oLV:nHeight + 8

   WITH OBJECT TLabel():New( oForm )
      :SetBounds( ANT_MARGEN, nY, 1140 - 2 * ANT_MARGEN, 24 )
      :cText := hb_NToS( Len( aRows ) ) + IIF( Len( aRows ) == 1, " documento", " documentos" ) + ;
                ".   Total: " + ANT_Mon( nTotal ) + "   Pagado: " + ANT_Mon( nTotPagado ) + ;
                "   Saldo: " + ANT_Mon( nTotSaldo ) + "   Vencido: " + ANT_Mon( nTotVencido )
      :lParentFont := .F.
      :oFont := oFontB
      :Create()
   END

   WITH OBJECT TButton():New( oForm )
      :SetBounds( 1140 - ANT_MARGEN - 130 - 160 - 190, 620 - 50, 180, 36 )
      :cText := "Estado de cuenta"
      :lParentFont := .F.
      :oFont := oFontB
      :OnClick := {|| ANT_EstadoCuenta( h, hCli ) }
      :Create()
   END

   WITH OBJECT TButton():New( oForm )
      :SetBounds( 1140 - ANT_MARGEN - 130 - 160, 620 - 50, 150, 36 )
      :cText := "Exportar a Excel"
      :lParentFont := .F.
      :oFont := oFontB
      :OnClick := {|| ANT_ExcelDetalle( h, hCli, aDocs, { nTotal, nTotPagado, nTotSaldo } ) }
      :Create()
   END

   WITH OBJECT TButton():New( oForm )
      :SetBounds( 1140 - ANT_MARGEN - 130, 620 - 50, 130, 36 )
      :cText := "Cerrar"
      :lParentFont := .F.
      :oFont := oFont
      :nModalResult := mrCANCEL
      :lCancel := .T.
      :Create()
   END

   oForm:ShowModal()
   oForm:End()

RETURN NIL

//------------------------------------------------------------------------------
// Cliente seleccionado en la lista (hash de h["filas"]) o NIL con aviso.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_ClienteSel( h )

   LOCAL aSel := h[ "lv" ]:GetSelection()

   IF Empty( aSel ) .OR. aSel[ 1 ]:nIndex < 1 .OR. aSel[ 1 ]:nIndex > Len( h[ "filas" ] )
      AvisoGrande( "Seleccione un cliente de la lista.", ANT_TITULO )
      RETURN NIL
   ENDIF

RETURN h[ "filas" ][ aSel[ 1 ]:nIndex ]

//------------------------------------------------------------------------------
// Estado de cuenta del cliente: el mismo de Cobranza PPD (ModCobranzaPPD.prg,
// EstadoCuentaClienteCxC). Es al día de hoy y con todos sus documentos, sin
// los filtros de esta pantalla.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_EstadoCuenta( h, hCli )

   IF hCli == NIL
      RETURN NIL
   ENDIF
   IF h[ "corte" ] < Date()
      AvisoGrande( "El estado de cuenta muestra los saldos al día de hoy, no al corte del " + ;
                   DToC( h[ "corte" ] ) + ".", ANT_TITULO )
   ENDIF
   EstadoCuentaClienteCxC( hCli[ "id_cliente" ], hCli[ "nombre" ], hCli[ "rfc" ] )

RETURN NIL

//------------------------------------------------------------------------------
// Excel del resumen por cliente (lo que está en la lista).
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_ExcelResumen( h )

   LOCAL aCols, aData := {}, aTot, hFila, n

   IF Empty( h[ "filas" ] )
      AvisoGrande( "No hay clientes con saldo para exportar.", ANT_TITULO )
      RETURN NIL
   ENDIF

   aCols := { { "Clave", 70, "C" }, { "Cliente", 260, "C" }, { "RFC", 105, "C" }, { "Docs", 45, "E" }, ;
              { "Saldo", 95, "N" }, { "Por vencer", 95, "N" }, { "1 a 30", 90, "N" }, { "31 a 60", 90, "N" }, ;
              { "61 a 90", 90, "N" }, { "Más de 90", 90, "N" }, { "Vencido", 95, "N" }, ;
              { "Límite", 95, "N" }, { "Situación", 105, "C" } }
   aTot := { NIL, NIL, NIL, 0, 0, 0, 0, 0, 0, 0, 0, NIL, NIL }

   FOR EACH hFila IN h[ "filas" ]
      AAdd( aData, { hFila[ "id_cliente" ], hFila[ "nombre" ], hFila[ "rfc" ], hFila[ "docs" ], ;
                     hFila[ "saldo" ], hFila[ "por_vencer" ], hFila[ "r1" ], hFila[ "r2" ], ;
                     hFila[ "r3" ], hFila[ "r4" ], hFila[ "vencido" ], ;
                     IIF( hFila[ "limite" ] > 0, hFila[ "limite" ], NIL ), hFila[ "situacion" ] } )
      FOR n := 4 TO 11
         aTot[ n ] += ATail( aData )[ n ]
      NEXT
   NEXT

   ANT_Excel( "AntiguedadSaldos_" + DToS( h[ "corte" ] ), "Antiguedad", ;
              { "ANTIGÜEDAD DE SALDOS - CORTE AL " + DToC( h[ "corte" ] ), h[ "desc" ], ;
                hb_NToS( Len( aData ) ) + " clientes" }, aCols, aData, aTot )

RETURN NIL

//------------------------------------------------------------------------------
// Excel de los documentos de un cliente (ventana de detalle).
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_ExcelDetalle( h, hCli, aDocs, aT )

   LOCAL aCols

   IF Empty( aDocs )
      AvisoGrande( "El cliente no tiene documentos con saldo.", ANT_TITULO )
      RETURN NIL
   ENDIF

   aCols := { { "Folio", 95, "C" }, { "Tipo", 70, "C" }, { "Fecha", 75, "C" }, { "Vencimiento", 80, "C" }, ;
              { "Días vencido", 65, "E" }, { "Total", 95, "N" }, { "Pagado", 95, "N" }, { "Saldo", 95, "N" }, ;
              { "Antigüedad", 150, "C" } }

   ANT_Excel( "AntiguedadSaldos_" + ANT_NomArchivo( hCli[ "id_cliente" ] ) + "_" + DToS( h[ "corte" ] ), "Documentos", ;
              { "ANTIGÜEDAD DE SALDOS - CORTE AL " + DToC( h[ "corte" ] ), ;
                hCli[ "id_cliente" ] + "  " + hCli[ "nombre" ] + "  (" + hCli[ "rfc" ] + ")", ;
                "Límite: " + IIF( hCli[ "limite" ] > 0, ANT_Mon( hCli[ "limite" ] ), "sin límite" ) + ;
                "   Situación: " + hCli[ "situacion" ] + "   " + h[ "desc" ] }, ;
              aCols, aDocs, { NIL, NIL, NIL, NIL, NIL, aT[ 1 ], aT[ 2 ], aT[ 3 ], NIL } )

RETURN NIL

//------------------------------------------------------------------------------
// Cartera de clientes por vendedor (Excel): nombre, RFC, dirección y teléfono.
// Vendedor: el del cliente (cat_clientes.id_vendedor); si no tiene ('NO' o
// vacío), el de su venta más reciente con vendedor (facturas timbradas o cargos
// de CxC, que incluyen remisiones). La columna "Vendedor tomado de" lo dice.
// Respeta el combo Vendedor (Todos = todos los clientes, sin vendedor al final).
// Dos formas: "Dirección y teléfono" (solo nombre, dirección, ciudad y teléfono,
// como lo pidió MOEL) o "Completa" (además clave, RFC y de dónde salió el vendedor).
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_CarteraVendedor( h )

   LOCAL oConn := AppData:oMySQLMain, aCli, aRows, hRow, hUlt := { => }, hNom := { => }
   LOCAL aV, aData := {}, nVend, nFiltro := 0, cNomFiltro := "Todos", cClaveSes
   LOCAL cLlave, nClave, cOrigen, cDom, cCiudad, cTel, cVend, lSimple, aSimple, aCols, aRow, nOpcion

   // 1 = Dirección y teléfono, 2 = Completa, 0 = Cancelar o la X (no hace nada).
   nOpcion := ElegirAccion( "Cartera por vendedor", ;
                 { "¿Qué cartera de clientes quiere?", "", ;
                   "Dirección y teléfono: solo nombre del cliente, dirección, ciudad y teléfono.", ;
                   "Completa: además clave, RFC y de dónde se tomó el vendedor." }, ;
                 "Dirección y teléfono", "Completa", "Cancelar" )
   IF nOpcion != 1 .AND. nOpcion != 2
      RETURN NIL
   ENDIF
   lSimple := ( nOpcion == 1 )

   nVend := h[ "cbxVend" ]:nIndex
   IF nVend > 1 .AND. nVend <= Len( h[ "vendedores" ] )
      nFiltro    := Val( h[ "vendedores" ][ nVend ][ 1 ] )
      cNomFiltro := h[ "vendedores" ][ nVend ][ 2 ]
   ENDIF
   // Etapa 2: el VENDEDOR de la sesión solo ve sus clientes.
   cClaveSes := ClaveVendedorSesion( "FACTURAS" )
   IF cClaveSes != NIL .AND. Val( cClaveSes ) > 0
      nFiltro := Val( cClaveSes )
   ENDIF
   FOR EACH aV IN h[ "vendedores" ]
      IF Val( aV[ 1 ] ) > 0
         hNom[ Val( aV[ 1 ] ) ] := aV[ 2 ]
      ENDIF
   NEXT

   Wait_On( "Leyendo clientes..", ANT_TITULO )
   aCli := oConn:QueryArrayHash( ;
      "SELECT id_cliente, nif, nombre_cliente, domicilio, no_exterior, no_interior, colonia, " + ;
      "cod_postal, localidad, municipio, ciudad, estado, telefono1, telefono2, id_vendedor " + ;
      "FROM cat_clientes ORDER BY nombre_cliente" )
   // Venta más reciente con vendedor de cada cliente (RFC + clave).
   aRows := oConn:QueryArrayHash( ;
      "SELECT id_cliente, rfc_cliente, TRIM(id_vendedor) AS vend, MAX(fecha_factura) AS fecha " + ;
      "FROM facturas_historico WHERE tipo_comprobante = 'I' AND estatus = 'T' " + ;
      "AND COALESCE(id_vendedor,'') <> '' AND TRIM(id_vendedor) <> 'NO' " + ;
      "GROUP BY id_cliente, rfc_cliente, TRIM(id_vendedor)" )
   ANT_UltVendedor( hUlt, aRows )
   aRows := oConn:QueryArrayHash( ;
      "SELECT id_cliente, rfc_cliente, id_vendedor AS vend, MAX(fecha_factura) AS fecha " + ;
      "FROM mov_clientes_detalle WHERE tipo_movimiento = 'CARGO' " + ;
      "AND COALESCE(estatus,'') <> 'CANCELADO' AND COALESCE(id_vendedor,0) > 0 " + ;
      "GROUP BY id_cliente, rfc_cliente, id_vendedor" )
   ANT_UltVendedor( hUlt, aRows )
   Wait_Off()

   IF ! HB_ISARRAY( aCli )
      AvisoGrande( "No se pudo leer el catálogo de clientes." + CRLF + ANT_Txt( oConn:cLastError ), ANT_TITULO )
      RETURN NIL
   ENDIF

   FOR EACH hRow IN aCli
      // Sin público en general (RFC genéricos): no son cartera de un vendedor.
      IF Empty( ANT_Txt( hRow[ "nombre_cliente" ] ) ) .OR. ;
         AScan( { "XAXX010101000", "XEXX010101000" }, {| c | c == Upper( ANT_Txt( hRow[ "nif" ] ) ) } ) > 0
         LOOP
      ENDIF
      nClave  := Val( ANT_Txt( hRow[ "id_vendedor" ] ) )
      cOrigen := "Cliente"
      IF nClave <= 0
         cOrigen := ""
         cLlave  := Upper( ANT_Txt( hRow[ "nif" ] ) ) + "|" + ANT_Txt( hRow[ "id_cliente" ] )
         IF hb_HHasKey( hUlt, cLlave )
            nClave  := hUlt[ cLlave ][ 1 ]
            cOrigen := "Venta del " + DToC( SToD( hUlt[ cLlave ][ 2 ] ) )
         ENDIF
      ENDIF
      IF nFiltro > 0 .AND. nClave != nFiltro
         LOOP
      ENDIF

      cVend := "SIN VENDEDOR"
      IF nClave > 0
         cVend := IIF( hb_HHasKey( hNom, nClave ), hNom[ nClave ], "Clave " + hb_NToS( nClave ) )
      ENDIF
      cDom := ANT_Txt( hRow[ "domicilio" ] )
      IF ! Empty( ANT_Txt( hRow[ "no_exterior" ] ) )
         cDom += " " + ANT_Txt( hRow[ "no_exterior" ] )
      ENDIF
      IF ! Empty( ANT_Txt( hRow[ "no_interior" ] ) )
         cDom += " Int. " + ANT_Txt( hRow[ "no_interior" ] )
      ENDIF
      cCiudad := ANT_Txt( hRow[ "municipio" ] )
      IF Empty( cCiudad )
         cCiudad := ANT_Txt( hRow[ "ciudad" ] )
      ENDIF
      IF Empty( cCiudad )
         cCiudad := ANT_Txt( hRow[ "localidad" ] )
      ENDIF
      cTel := ANT_Txt( hRow[ "telefono1" ] )
      IF ! Empty( ANT_Txt( hRow[ "telefono2" ] ) )
         cTel += IIF( Empty( cTel ), "", " / " ) + ANT_Txt( hRow[ "telefono2" ] )
      ENDIF

      AAdd( aData, { cVend, ANT_Txt( hRow[ "id_cliente" ] ), ANT_Txt( hRow[ "nombre_cliente" ] ), ;
                     ANT_Txt( hRow[ "nif" ] ), cDom, ANT_Txt( hRow[ "colonia" ] ), ;
                     ANT_Txt( hRow[ "cod_postal" ] ), cCiudad, ANT_Txt( hRow[ "estado" ] ), cTel, cOrigen } )
   NEXT

   IF Empty( aData )
      AvisoGrande( "No hay clientes del vendedor " + cNomFiltro + ".", ANT_TITULO )
      RETURN NIL
   ENDIF

   // Por vendedor (SIN VENDEDOR al final) y luego por nombre del cliente.
   ASort( aData,,, {| a, b | IIF( a[ 1 ] == b[ 1 ], a[ 3 ] < b[ 3 ], ;
                             IIF( a[ 1 ] == "SIN VENDEDOR", .F., ;
                             IIF( b[ 1 ] == "SIN VENDEDOR", .T., a[ 1 ] < b[ 1 ] ) ) ) } )

   IF lSimple
      aCols := { { "Cliente", 260, "C" }, { "Domicilio", 240, "C" }, { "Colonia", 160, "C" }, ;
                 { "Ciudad", 150, "C" }, { "Estado", 120, "C" }, { "C.P.", 50, "C" }, { "Telefono", 130, "C" } }
      IF nFiltro == 0
         hb_AIns( aCols, 1, { "Vendedor", 150, "C" }, .T. )
      ENDIF
      aSimple := {}
      FOR EACH aRow IN aData
         IF nFiltro == 0
            AAdd( aSimple, { aRow[ 1 ], aRow[ 3 ], aRow[ 5 ], aRow[ 6 ], aRow[ 8 ], aRow[ 9 ], aRow[ 7 ], aRow[ 10 ] } )
         ELSE
            AAdd( aSimple, { aRow[ 3 ], aRow[ 5 ], aRow[ 6 ], aRow[ 8 ], aRow[ 9 ], aRow[ 7 ], aRow[ 10 ] } )
         ENDIF
      NEXT
      ANT_Excel( "ClientesVendedor_" + ANT_NomArchivo( cNomFiltro ), "Clientes", ;
                 { IIF( nFiltro == 0, "CLIENTES POR VENDEDOR", "CLIENTES DE " + Upper( cNomFiltro ) ), ;
                   hb_NToS( Len( aSimple ) ) + " clientes   Al " + DToC( Date() ) }, aCols, aSimple, NIL )
      RETURN NIL
   ENDIF

   ANT_Excel( "CarteraClientes_" + ANT_NomArchivo( cNomFiltro ), "Cartera", ;
              { "CARTERA DE CLIENTES POR VENDEDOR", ;
                "Vendedor: " + cNomFiltro + "   " + hb_NToS( Len( aData ) ) + " clientes   Al " + DToC( Date() ), ;
                "Vendedor tomado de: Cliente = el del catalogo; Venta del ... = el de su venta mas reciente (el cliente no tiene vendedor)" }, ;
              { { "Vendedor", 150, "C" }, { "Clave", 70, "C" }, { "Cliente", 250, "C" }, { "RFC", 105, "C" }, ;
                { "Domicilio", 230, "C" }, { "Colonia", 150, "C" }, { "C.P.", 50, "C" }, ;
                { "Municipio / ciudad", 140, "C" }, { "Estado", 110, "C" }, { "Telefono", 120, "C" }, ;
                { "Vendedor tomado de", 120, "C" } }, aData, NIL )

RETURN NIL

//------------------------------------------------------------------------------
// Guarda en hUlt[ RFC|clave ] := { clave vendedor, AAAAMMDD } la venta más reciente.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_UltVendedor( hUlt, aRows )

   LOCAL hRow, nClave, cLlave, cFecha, x

   IF ! HB_ISARRAY( aRows )
      RETURN NIL
   ENDIF
   FOR EACH hRow IN aRows
      nClave := Val( ANT_Txt( hRow[ "vend" ] ) )
      IF nClave <= 0
         LOOP
      ENDIF
      x := hRow[ "fecha" ]
      DO CASE
      CASE ValType( x ) == "D"
         cFecha := DToS( x )
      CASE ValType( x ) == "T"
         cFecha := DToS( hb_TToD( x ) )
      OTHERWISE
         cFecha := Left( StrTran( ANT_Txt( x ), "-", "" ), 8 )
      ENDCASE
      cLlave := Upper( ANT_Txt( hRow[ "rfc_cliente" ] ) ) + "|" + ANT_Txt( hRow[ "id_cliente" ] )
      IF ! hb_HHasKey( hUlt, cLlave ) .OR. cFecha > hUlt[ cLlave ][ 2 ]
         hUlt[ cLlave ] := { nClave, cFecha }
      ENDIF
   NEXT

RETURN NIL

//------------------------------------------------------------------------------
// Hoja de Excel (XML Spreadsheet, como el reporte de remisiones).
// aCols: { encabezado, ancho, tipo }  tipo C texto, N importe, E entero.
// aTot: un valor por columna o NIL; va en el renglón TOTALES.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Excel( cBase, cHoja, aTit, aCols, aData, aTot )

   LOCAL oXml, oSheet, oStyle, cDir, cArchivo, nLinea, aRow, n, x, lOk := .F.

   cDir := Application:cDirectory + "Excel"
   TRY
      IF ! hb_DirExists( cDir )
         MAKEDIR( cDir )
      ENDIF
   CATCH
   END TRY
   IF ! hb_DirExists( cDir )
      AvisoGrande( "No se pudo crear la carpeta " + cDir, ANT_TITULO )
      RETURN .F.
   ENDIF
   // La hora en el nombre: si el anterior sigue abierto en Excel no se pisa.
   cArchivo := cDir + "\" + cBase + "_" + StrTran( Time(), ":", "" ) + ".xml"

   Wait_On( "Generando hoja de Excel..", ANT_TITULO )
   TRY
      oXml := ExcelWriterXML():New( cArchivo )
      oXml:setOverwriteFile( .T. )

      oStyle := oXml:addStyle( "textLeft" )
      oStyle:alignHorizontal( "Left" )
      oStyle:alignVertical( "Center" )
      oStyle:fontSize( 10 )

      oStyle := oXml:addStyle( "textLeftBold" )
      oStyle:alignHorizontal( "Left" )
      oStyle:alignVertical( "Center" )
      oStyle:fontSize( 10 )
      oStyle:setFontBold()

      oStyle := oXml:addStyle( "Titulo" )
      oStyle:alignHorizontal( "Left" )
      oStyle:alignVertical( "Center" )
      oStyle:fontSize( 14 )
      oStyle:setFontBold()

      oStyle := oXml:addStyle( "Cabecera" )
      oStyle:alignHorizontal( "Center" )
      oStyle:alignVertical( "Center" )
      oStyle:fontSize( 10 )
      oStyle:setFontBold()
      oStyle:bgColor( "lightblue" )
      oStyle:alignWraptext()

      oStyle := oXml:addStyle( "numberRight" )
      oStyle:alignHorizontal( "Right" )
      oStyle:alignVertical( "Center" )
      oStyle:setNumberFormat( "#,##0.00" )
      oStyle:fontSize( 10 )

      oStyle := oXml:addStyle( "numberRightBold" )
      oStyle:alignHorizontal( "Right" )
      oStyle:alignVertical( "Center" )
      oStyle:setNumberFormat( "#,##0.00" )
      oStyle:fontSize( 10 )
      oStyle:setFontBold()

      oStyle := oXml:addStyle( "intRight" )
      oStyle:alignHorizontal( "Right" )
      oStyle:alignVertical( "Center" )
      oStyle:setNumberFormat( "0" )
      oStyle:fontSize( 10 )

      oStyle := oXml:addStyle( "intRightBold" )
      oStyle:alignHorizontal( "Right" )
      oStyle:alignVertical( "Center" )
      oStyle:setNumberFormat( "0" )
      oStyle:fontSize( 10 )
      oStyle:setFontBold()

      oSheet := oXml:addSheet( cHoja )
      FOR n := 1 TO Len( aCols )
         oSheet:columnWidth( n, aCols[ n ][ 2 ] )
      NEXT

      nLinea := 1
      FOR n := 1 TO Len( aTit )
         oSheet:writeString( nLinea, 1, ANT_XlsTxt( aTit[ n ] ), IIF( n == 1, "Titulo", "textLeftBold" ) )
         oSheet:cellMerge( nLinea, 1, Len( aCols ) - 1, 0 )
         nLinea++
      NEXT
      nLinea++

      FOR n := 1 TO Len( aCols )
         oSheet:writeString( nLinea, n, ANT_XlsTxt( aCols[ n ][ 1 ] ), "Cabecera" )
      NEXT
      nLinea++

      FOR EACH aRow IN aData
         FOR n := 1 TO Len( aCols )
            x := aRow[ n ]
            IF x == NIL
               LOOP
            ENDIF
            DO CASE
            CASE aCols[ n ][ 3 ] == "N"
               oSheet:writeNumber( nLinea, n, Round( x, 2 ), "numberRight" )
            CASE aCols[ n ][ 3 ] == "E"
               oSheet:writeNumber( nLinea, n, x, "intRight" )
            OTHERWISE
               oSheet:writeString( nLinea, n, ANT_XlsTxt( x ), "textLeft" )
            ENDCASE
         NEXT
         nLinea++
      NEXT

      IF aTot != NIL
         oSheet:writeString( nLinea, 1, "TOTALES", "textLeftBold" )
         FOR n := 1 TO Len( aTot )
            IF aTot[ n ] != NIL
               oSheet:writeNumber( nLinea, n, IIF( aCols[ n ][ 3 ] == "E", aTot[ n ], Round( aTot[ n ], 2 ) ), ;
                                   IIF( aCols[ n ][ 3 ] == "E", "intRightBold", "numberRightBold" ) )
            ENDIF
         NEXT
      ENDIF

      oXml:writeData( cArchivo )
      lOk := File( cArchivo )
   CATCH
      lOk := .F.
   END TRY
   Wait_Off()

   IF ! lOk
      AvisoGrande( "No fue posible generar el archivo:" + CRLF + CRLF + cArchivo, ANT_TITULO )
      RETURN .F.
   ENDIF

   IF ShellExecute( 0, "open", "excel.exe", '"' + cArchivo + '"', NIL, 1 ) <= 32
      AvisoGrande( "El archivo se generó, pero no fue posible abrir Microsoft Excel." + CRLF + ;
                   "Archivo: " + cArchivo, ANT_TITULO )
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// PDF del resumen por cliente con Reportes\AntiguedadSaldos-CxC.fr3 (el mismo
// formato del módulo de CxC). Los filtros van junto a la fecha de corte.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Imprimir( h )

   LOCAL oConn := AppData:oMySQLMain, oSQLEmpresas, oMem, oFR, hFila, cReporte, cCorte

   IF Empty( h[ "filas" ] )
      AvisoGrande( "No hay clientes con saldo para imprimir.", ANT_TITULO )
      RETURN NIL
   ENDIF
   cReporte := Application:cDirectory + "Reportes\AntiguedadSaldos-CxC.fr3"
   IF ! File( cReporte )
      AvisoGrande( "No se encontró el formato del reporte:" + CRLF + cReporte, ANT_TITULO )
      RETURN NIL
   ENDIF

   oSQLEmpresas := oConn:Query( oConn:BuildSQLSt( "SELECT * FROM cat_empresas WHERE id_empresa = ?", AppData:cIdCompany ) )
   oSQLEmpresas:nCursorLocation := adUseClient
   oSQLEmpresas:nCursorType     := adOpenDynamic
   oSQLEmpresas:nLockType       := adLockOptimistic
   oSQLEmpresas:Open()
   IF ! oSQLEmpresas:lOpen .OR. oSQLEmpresas:Eof()
      AvisoGrande( "No fue posible consultar los datos de la empresa.", ANT_TITULO )
      RETURN NIL
   ENDIF
   oSQLEmpresas:GoTop()

   WITH OBJECT oMem := TMemDataSet():New( h[ "form" ] )
      :lAbortOnErrors := .F.
      :lDisplayErrors := .T.
      :lReadOnly := .F.
      :Create()
      WITH OBJECT :AddField( "as_id_cliente" )
         :cType := "C"
         :nLen  := 20
      END WITH
      WITH OBJECT :AddField( "as_nombre" )
         :cType := "C"
         :nLen  := 120
      END WITH
      ANT_CampoImporte( oMem, "as_vigente" )
      ANT_CampoImporte( oMem, "as_1a30" )
      ANT_CampoImporte( oMem, "as_31a60" )
      ANT_CampoImporte( oMem, "as_61a90" )
      ANT_CampoImporte( oMem, "as_mas90" )
      ANT_CampoImporte( oMem, "as_saldo" )
      :Open()
      FOR EACH hFila IN h[ "filas" ]
         :AddNew()
         :as_id_cliente := hFila[ "id_cliente" ]
         :as_nombre     := hFila[ "nombre" ]
         :as_vigente    := Round( hFila[ "por_vencer" ], 2 )
         :as_1a30       := Round( hFila[ "r1" ], 2 )
         :as_31a60      := Round( hFila[ "r2" ], 2 )
         :as_61a90      := Round( hFila[ "r3" ], 2 )
         :as_mas90      := Round( hFila[ "r4" ], 2 )
         :as_saldo      := Round( hFila[ "saldo" ], 2 )
         :Update()
      NEXT
      :GoTop()
   END WITH

   // El texto va entre comillas simples en la variable del reporte.
   cCorte := StrTran( DToC( h[ "corte" ] ) + "     " + h[ "desc" ], "'", "" )

   oFR := frReportManager():New()
   SetXailerDS( oFR, "empresas", oSQLEmpresas )
   SetXailerDS( oFR, "antiguedad_saldos", oMem )
   oFR:LoadFromFile( cReporte )
   oFR:AddVariable( "CARTA", "cFechaCorte", "'" + cCorte + "'" )
   oFR:AddVariable( "CARTA", "hImgLogo", "'" + Application:cDirectory + "Bitmaps\logo.jpg'" )
   oFR:SetTitle( ANT_TITULO )
   oFR:PreviewOptions:SetAllowEdit( .F. )
   oFR:ShowReport()
   oFR:ClearDataSets()
   oFR:DestroyFr()

   oSQLEmpresas:Close()
   TRY
      oMem:Close()
   CATCH
   END TRY

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION ANT_CampoImporte( oMem, cCampo )

   WITH OBJECT oMem:AddField( cCampo )
      :cType := "N"
      :nLen  := 15
      :nDec  := 2
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
// Texto para la hoja: ExcelWriterXML quita los acentos, pero no la Ñ.
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_XlsTxt( c )
// El XML sale sin declarar codificacion (Excel lo lee como UTF-8): solo ASCII.
   LOCAL cTxt := ANT_Txt( c ), cOut := "", n, cCar, nPos
   LOCAL cCon := "ÁÉÍÓÚÜÑáéíóúüñ"
   LOCAL cSin := "AEIOUUNaeiouun"

   FOR n := 1 TO Len( cTxt )
      cCar := SubStr( cTxt, n, 1 )
      IF Asc( cCar ) > 127
         nPos := At( cCar, cCon )
         cCar := IIF( nPos > 0, SubStr( cSin, nPos, 1 ), " " )
      ELSEIF Asc( cCar ) < 32
         cCar := " "
      ENDIF
      cOut += cCar
   NEXT

RETURN cOut

//------------------------------------------------------------------------------
STATIC FUNCTION ANT_NomArchivo( c )

   LOCAL cRet := "", cCar, n

   c := ANT_Txt( c )
   FOR n := 1 TO Len( c )
      cCar := SubStr( c, n, 1 )
      IF ( cCar >= "A" .AND. cCar <= "Z" ) .OR. ( cCar >= "a" .AND. cCar <= "z" ) .OR. IsDigit( cCar )
         cRet += cCar
      ENDIF
   NEXT

RETURN IIF( Empty( cRet ), "cliente", cRet )

//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Rango( nDias, xVence )

   DO CASE
   CASE Empty( ANT_Fecha( xVence ) )
      RETURN "SIN VENCIMIENTO"
   CASE nDias <= 0
      RETURN "POR VENCER"
   CASE nDias <= 30
      RETURN "VENCIDO 1 A 30 DÍAS"
   CASE nDias <= 60
      RETURN "VENCIDO 31 A 60 DÍAS"
   CASE nDias <= 90
      RETURN "VENCIDO 61 A 90 DÍAS"
   ENDCASE

RETURN "VENCIDO MÁS DE 90 DÍAS"

//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Fecha( x )
   IF ValType( x ) == "C" .AND. Len( AllTrim( x ) ) >= 10 .AND. SubStr( x, 5, 1 ) == "-"
      x := SToD( StrTran( Left( x, 10 ), "-", "" ) )
   ENDIF
   IF ValType( x ) == "D"
      RETURN IIF( Empty( x ), "", DToC( x ) )
   ENDIF
RETURN ANT_Txt( x )

//------------------------------------------------------------------------------
// { clave, nombre } de cat_empleados; la 1 es "Todos".
//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Vendedores()

   LOCAL aVend := { { "", "Todos" } }, aEmp, hEmp, cClave

   aEmp := AppData:oMySQLMain:QueryArrayHash( ;
              "SELECT id_empleado, nombre_empleado FROM cat_empleados ORDER BY nombre_empleado" )
   IF HB_ISARRAY( aEmp )
      FOR EACH hEmp IN aEmp
         cClave := ANT_Txt( hEmp[ "id_empleado" ] )
         IF Val( cClave ) > 0
            AAdd( aVend, { cClave, ANT_Txt( hEmp[ "nombre_empleado" ] ) } )
         ENDIF
      NEXT
   ENDIF

RETURN aVend

//------------------------------------------------------------------------------
STATIC FUNCTION ANT_Mon( n )
RETURN AllTrim( Transform( Round( n, 2 ), "999,999,999.99" ) )

STATIC FUNCTION ANT_Txt( x )
   IF x == NIL
      RETURN ""
   ENDIF
RETURN AllTrim( IIF( HB_ISCHAR( x ), x, hb_ValToStr( x ) ) )

STATIC FUNCTION ANT_Num( x )
   IF HB_ISNUMERIC( x )
      RETURN x
   ENDIF
   IF x == NIL
      RETURN 0
   ENDIF
RETURN Val( hb_ValToStr( x ) )