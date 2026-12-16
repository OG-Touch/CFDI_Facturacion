/*
 * ModFacturasNoTimbradas.prg
 * Facturas que nunca se timbraron (sin UUID): lista con casillas para
 * DESCARTARLAS. No se borran: quedan con estatus 'D' y los datos del descarte
 * (descarte_fecha, descarte_usuario, descarte_motivo; paso 25 de
 * ModEstructuraBD) y se pueden consultar en la vista "Descartadas".
 *
 * FacturasNoTimbradas() -> nDescartadas   (el que llama refresca su lista)
 *
 * Una factura NO se puede descartar si:
 *   - tiene una cancelacion en proceso (por_cancelar = 'S');
 *   - guardo XML del PAC (xml_pac): pudo timbrarse; usar Recuperar;
 *   - hay XML timbrado en la carpeta del mes (RFC + folio + .XML, el mismo
 *     nombre que usa el timbrado);
 *   - es un REP ligado a un pago de CxC (id_pago_cxc): va por CxC, "eliminar
 *     pago sin timbrar" (un REP sustituto sin timbrar SI se puede descartar:
 *     su pago sigue amparado por el REP original);
 *   - tiene movimientos activos en CxC con su folio.
 * El PAC (SW) y el SAT solo se consultan por UUID: sin UUID no se puede
 * confirmar ahi. Por eso se pide revisar el portal del PAC antes de descartar.
 *
 * Descartar pide motivo (obligatorio) y AutorizarOperacion("DESCARTAR_FACTURA").
 * Si el ticket de SIA de una factura descartada quedo marcado FACTURA = "S"
 * (se marca al IMPORTAR el ticket) y ninguna otra factura vigente lo tiene,
 * pregunta si se regresa a "N" para poder facturarlo despues.
 */
#include "Xailer.ch"

#define FNT_ANCHO   1200
#define FNT_ALTO    720
#define FNT_MARGEN  16
#define FNT_TITULO  "Facturas no timbradas"

//------------------------------------------------------------------------------
FUNCTION FacturasNoTimbradas()

   LOCAL oForm, oPanel, oLV
   LOCAL oFont, oFontB, oFontTit, oFontLista
   LOCAL h, nY, cNif

   IF ! FNT_HayColumnas()
      AvisoGrande( "Falta actualizar la estructura de la base de datos (paso 25: datos del descarte)." + CRLF + ;
                   "Salga del sistema y vuelva a entrar; si el aviso sigue, revise el log de estructura.", ;
                   FNT_TITULO )
      RETURN 0
   ENDIF

   cNif := Upper( FNT_Txt( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT nif FROM cat_empresas WHERE id_empresa=? LIMIT 1", AllTrim( AppData:cIDCompany ) ) ) ) )

   h := { "filas" => {}, "mapa" => { => }, "nif" => cNif, "descartadas" => 0, "vista" => 1 }

   oFont      := TFont():Create( "Segoe UI", 10, 0, 400 )
   oFontB     := TFont():Create( "Segoe UI", 10, 0, 700 )
   oFontTit   := TFont():Create( "Segoe UI", 14, 0, 700 )
   oFontLista := TFont():Create( "Segoe UI", 10, 0, 400 )

   WITH OBJECT oForm := TForm():New( Application:oMainForm )
      :SetClientSize( FNT_ANCHO, FNT_ALTO )
      :cText     := FNT_TITULO
      :lCentered := .T.
      :Create()
   END

   nY := 12
   WITH OBJECT TLabel():New( oForm )
      :SetBounds( FNT_MARGEN, nY, FNT_ANCHO - 2 * FNT_MARGEN, 28 )
      :cText := "Facturas que nunca se timbraron (sin UUID)"
      :lParentFont := .F.
      :oFont := oFontTit
      :Create()
   END
   nY += 32

   WITH OBJECT TLabel():New( oForm )
      :SetBounds( FNT_MARGEN, nY, FNT_ANCHO - 2 * FNT_MARGEN, 40 )
      :cText := "Descartar NO borra la factura: queda como DESCARTADA y sale de las listas. Solo se pueden marcar " + ;
                "las que no tienen XML del PAC, XML timbrado en la carpeta ni movimientos en Cuentas por Cobrar. " + ;
                "Sin UUID el PAC no se puede consultar desde aquí: antes de descartar, revise en el portal del PAC " + ;
                "que esos folios no estén timbrados."
      :lParentFont := .F.
      :oFont := oFont
      :lMultiLine := .T.
      :lAutoSize := .F.
      :nClrText := RGB( 150, 80, 0 )
      :Create()
   END
   nY += 46

   WITH OBJECT h[ "cbx" ] := TCombobox():New( oForm )
      :SetBounds( FNT_MARGEN, nY, 240, 28 )
      :lParentFont := .F.
      :oFont := oFont
      :nStyle := csDROPDOWNLIST
      :Create()
   END
   h[ "cbx" ]:AddItem( "Pendientes (sin timbrar)" )
   h[ "cbx" ]:AddItem( "Descartadas" )
   h[ "cbx" ]:nIndex := 1
   h[ "cbx" ]:OnChange := {|| FNT_Refrescar( h ) }

   WITH OBJECT h[ "btnMarcar" ] := TButton():New( oForm )
      :SetBounds( FNT_MARGEN + 256, nY - 1, 220, 30 )
      :cText := "Marcar las que se pueden"
      :lParentFont := .F.
      :oFont := oFont
      :OnClick := {|| FNT_MarcarTodas( h, .T. ) }
      :Create()
   END

   WITH OBJECT h[ "btnDesmarcar" ] := TButton():New( oForm )
      :SetBounds( FNT_MARGEN + 484, nY - 1, 150, 30 )
      :cText := "Desmarcar todas"
      :lParentFont := .F.
      :oFont := oFont
      :OnClick := {|| FNT_MarcarTodas( h, .F. ) }
      :Create()
   END

   WITH OBJECT TButton():New( oForm )
      :SetBounds( FNT_MARGEN + 642, nY - 1, 120, 30 )
      :cText := "Actualizar"
      :lParentFont := .F.
      :oFont := oFont
      :OnClick := {|| FNT_Refrescar( h ) }
      :Create()
   END
   nY += 38

   WITH OBJECT oLV := TListView():New( oForm )
      :SetBounds( FNT_MARGEN, nY, FNT_ANCHO - 2 * FNT_MARGEN, FNT_ALTO - nY - 150 )
      :lParentFont := .F.
      :oFont := oFontLista
      :lCheckBoxes := .T.
      :lFullRowSelect := .T.
      :lGridLines := .T.
      :lSingleSel := .T.
      :OnCheckStateChanged := {| o, oItem | FNT_CambioMarca( h, oItem ) }
      :Create()
   END
   oLV:nView := lvDETAILS
   oLV:AddColumn( "Folio", 110 )
   oLV:AddColumn( "Fecha", 85 )
   oLV:AddColumn( "Tipo", 90 )
   oLV:AddColumn( "Cliente", 270 )
   oLV:AddColumn( "Importe", 105, taRIGHT )
   oLV:AddColumn( "Ticket SIA", 110 )
   oLV:AddColumn( "Situación", 370 )
   h[ "lv" ] := oLV
   nY += oLV:nHeight + 8

   WITH OBJECT h[ "lblResumen" ] := TLabel():New( oForm )
      :SetBounds( FNT_MARGEN, nY, FNT_ANCHO - 2 * FNT_MARGEN, 22 )
      :cText := ""
      :lParentFont := .F.
      :oFont := oFontB
      :Create()
   END
   nY += 28

   WITH OBJECT h[ "lblMotivo" ] := TLabel():New( oForm )
      :SetBounds( FNT_MARGEN, nY, 330, 22 )
      :cText := "Motivo del descarte (obligatorio):"
      :lParentFont := .F.
      :oFont := oFontB
      :Create()
   END
   nY += 24

   WITH OBJECT h[ "edMotivo" ] := TEdit():New( oForm )
      :SetBounds( FNT_MARGEN, nY, FNT_ANCHO - 2 * FNT_MARGEN, 28 )
      :lParentFont := .F.
      :oFont := oFont
      :Value := ""
      :Create()
   END

   WITH OBJECT oPanel := TPanel():New( oForm )
      :SetBounds( 0, FNT_ALTO - 56, FNT_ANCHO, 56 )
      :nAlign := alBOTTOM
      :Create()
   END

   WITH OBJECT h[ "btnDescartar" ] := TButton():New( oPanel )
      :SetBounds( FNT_ANCHO - FNT_MARGEN - 240, 10, 240, 36 )
      :cText := "Descartar seleccionadas"
      :lParentFont := .F.
      :oFont := oFontB
      :OnClick := {|| FNT_Descartar( h ) }
      :Create()
   END

   WITH OBJECT TButton():New( oPanel )
      :SetBounds( FNT_ANCHO - FNT_MARGEN - 240 - 16 - 130, 10, 130, 36 )
      :cText := "Cerrar"
      :lParentFont := .F.
      :oFont := oFont
      :nModalResult := mrCANCEL
      :lCancel := .T.
      :Create()
   END

   FNT_Refrescar( h )

   oForm:ShowModal()
   oForm:End()

RETURN h[ "descartadas" ]

//------------------------------------------------------------------------------
// Vuelve a leer la vista elegida y llena la lista.
//------------------------------------------------------------------------------
STATIC FUNCTION FNT_Refrescar( h )

   LOCAL lDesc := ( h[ "cbx" ]:nIndex == 2 ), oLV := h[ "lv" ], hFila, cSituacion

   h[ "vista" ] := IIF( lDesc, 2, 1 )
   Wait_On( "Revisando facturas no timbradas..", FNT_TITULO )
   h[ "filas" ] := FNT_Cargar( lDesc, h[ "nif" ] )
   Wait_Off()

   h[ "mapa" ] := { => }
   oLV:DeleteAllItems()
   FOR EACH hFila IN h[ "filas" ]
      h[ "mapa" ][ hFila[ "folio" ] ] := hFila
      IF lDesc
         cSituacion := "DESCARTADA " + FNT_FechaTxt( hFila[ "descarte_fecha" ] ) + " " + ;
                       hFila[ "descarte_usuario" ] + ": " + hFila[ "descarte_motivo" ]
      ELSEIF Empty( hFila[ "bloqueo" ] )
         cSituacion := "SE PUEDE DESCARTAR"
      ELSE
         cSituacion := "NO: " + hFila[ "bloqueo" ]
      ENDIF
      oLV:AddItem( hFila[ "folio" ], 0, 0, 0, ;
                   { FNT_FechaTxt( hFila[ "fecha" ] ), ;
                     FNT_TipoTxt( hFila[ "tipo" ] ), ;
                     hFila[ "cliente" ], ;
                     AllTrim( Transform( hFila[ "total" ], "999,999,999.99" ) ), ;
                     FNT_Lista( hFila[ "tickets" ] ), ;
                     cSituacion }, .F. )
   NEXT

   h[ "btnMarcar" ]:lEnabled    := ! lDesc
   h[ "btnDesmarcar" ]:lEnabled := ! lDesc
   h[ "btnDescartar" ]:lEnabled := ! lDesc
   h[ "edMotivo" ]:lEnabled     := ! lDesc
   h[ "lblMotivo" ]:lEnabled    := ! lDesc
   FNT_Resumen( h )

RETURN NIL

//------------------------------------------------------------------------------
// Lee las facturas de la vista: pendientes (sin UUID, no T/X/D) o descartadas.
// Cada fila es un hash; "bloqueo" dice por que no se puede descartar ("" = si).
//------------------------------------------------------------------------------
STATIC FUNCTION FNT_Cargar( lDescartadas, cNif )

   LOCAL oConn := AppData:oMySQLMain, cEmp := AllTrim( AppData:cIDCompany )
   LOCAL cFiltro, aRows, aTk, hRow, hFila, aFilas := {}, hTickets := { => }, hCxC := { => }
   LOCAL hDirs := { => }, aCxC, cFolio

   cFiltro := "f.id_empresa=? AND COALESCE(f.uuid,'')='' AND " + ;
              IIF( lDescartadas, "f.estatus='D'", "COALESCE(f.estatus,'') NOT IN ('T','X','D')" )

   aRows := oConn:QueryArrayHash( oConn:BuildSQLSt( ;
               "SELECT f.folio_factura, f.fecha_factura, f.tipo_comprobante, f.rfc_cliente, f.nom_cliente, " + ;
               "f.total, f.clave_caja, COALESCE(LENGTH(f.xml_pac),0) AS bytes_pac, " + ;
               "COALESCE((SELECT MAX(p.id_pago_cxc) FROM det_complemento_pagos p WHERE p.id_empresa=f.id_empresa " + ;
               "AND p.folio_factura=f.folio_factura AND p.fecha_factura=f.fecha_factura),0) AS id_pago_cxc, " + ;
               "COALESCE(f.por_cancelar,'N') AS por_cancelar, COALESCE(f.cfdi_sustituye,'') AS cfdi_sustituye, " + ;
               "f.descarte_fecha, f.descarte_usuario, f.descarte_motivo " + ;
               "FROM facturas_historico f WHERE " + cFiltro + ;
               " ORDER BY f.fecha_factura DESC, f.folio_factura DESC", cEmp ) )
   IF ! HB_ISARRAY( aRows )
      RETURN aFilas
   ENDIF

   // Tickets de SIA de sus partidas.
   aTk := oConn:QueryArrayHash( oConn:BuildSQLSt( ;
             "SELECT f.folio_factura, GROUP_CONCAT(DISTINCT TRIM(d.matricula_alumno) " + ;
             "ORDER BY TRIM(d.matricula_alumno) SEPARATOR ',') AS tickets " + ;
             "FROM facturas_historico f " + ;
             "JOIN facturas_detalle d ON d.id_empresa=f.id_empresa AND d.folio_factura=f.folio_factura " + ;
             "WHERE " + cFiltro + " AND TRIM(COALESCE(d.matricula_alumno,'')) REGEXP '^[0-9]*[1-9][0-9]*$' " + ;
             "GROUP BY f.folio_factura", cEmp ) )
   IF HB_ISARRAY( aTk )
      FOR EACH hRow IN aTk
         hTickets[ Upper( FNT_Txt( hRow[ "folio_factura" ] ) ) ] := hb_ATokens( FNT_Txt( hRow[ "tickets" ] ), "," )
      NEXT
   ENDIF

   // Folios con movimientos activos en CxC (no de remision).
   IF ! lDescartadas .AND. CxCHabilitado()
      aCxC := oConn:QueryArrayHash( oConn:BuildSQLSt( ;
                 "SELECT DISTINCT TRIM(folio_factura) AS folio FROM mov_clientes_detalle " + ;
                 "WHERE id_empresa=? AND COALESCE(estatus,'')<>'CANCELADO' AND COALESCE(origen,'')<>'REMISION'", cEmp ) )
      IF HB_ISARRAY( aCxC )
         FOR EACH hRow IN aCxC
            hCxC[ Upper( FNT_Txt( hRow[ "folio" ] ) ) ] := .T.
         NEXT
      ENDIF
   ENDIF

   FOR EACH hRow IN aRows
      cFolio := FNT_Txt( hRow[ "folio_factura" ] )
      hFila := { "folio"            => cFolio, ;
                 "fecha"            => FNT_Fecha( hRow[ "fecha_factura" ] ), ;
                 "tipo"             => Upper( FNT_Txt( hRow[ "tipo_comprobante" ] ) ), ;
                 "rfc"              => FNT_Txt( hRow[ "rfc_cliente" ] ), ;
                 "cliente"          => FNT_Txt( hRow[ "nom_cliente" ] ), ;
                 "total"            => FNT_Num( hRow[ "total" ] ), ;
                 "caja"             => FNT_Txt( hRow[ "clave_caja" ] ), ;
                 "bytes_pac"        => FNT_Num( hRow[ "bytes_pac" ] ), ;
                 "id_pago_cxc"      => FNT_Num( hRow[ "id_pago_cxc" ] ), ;
                 "cfdi_sustituye"   => FNT_Txt( hRow[ "cfdi_sustituye" ] ), ;
                 "por_cancelar"     => Upper( FNT_Txt( hRow[ "por_cancelar" ] ) ), ;
                 "descarte_fecha"   => hRow[ "descarte_fecha" ], ;
                 "descarte_usuario" => FNT_Txt( hRow[ "descarte_usuario" ] ), ;
                 "descarte_motivo"  => FNT_Txt( hRow[ "descarte_motivo" ] ), ;
                 "tickets"          => hb_HGetDef( hTickets, Upper( cFolio ), {} ), ;
                 "bloqueo"          => "" }
      IF ! lDescartadas
         hFila[ "bloqueo" ] := FNT_Bloqueo( hFila, cNif, hCxC, hDirs )
      ENDIF
      AAdd( aFilas, hFila )
   NEXT

RETURN aFilas

//------------------------------------------------------------------------------
// Por que no se puede descartar ("" = se puede).
//------------------------------------------------------------------------------
STATIC FUNCTION FNT_Bloqueo( hFila, cNif, hCxC, hDirs )

   LOCAL cMes, cDir

   IF hFila[ "por_cancelar" ] == "S"
      RETURN "CANCELACION EN PROCESO"
   ENDIF
   IF hFila[ "bytes_pac" ] > 0
      RETURN "TIENE XML DEL PAC (USE RECUPERAR TIMBRADO)"
   ENDIF
   IF hFila[ "tipo" ] == "P" .AND. hFila[ "id_pago_cxc" ] > 0 .AND. Empty( hFila[ "cfdi_sustituye" ] )
      RETURN "REP LIGADO A UN PAGO DE CXC (ELIMINE EL PAGO EN CXC)"
   ENDIF
   IF hb_HHasKey( hCxC, Upper( hFila[ "folio" ] ) )
      RETURN "TIENE MOVIMIENTOS EN CUENTAS POR COBRAR"
   ENDIF
   IF ! Empty( hFila[ "fecha" ] ) .AND. ! Empty( cNif )
      cMes := Upper( CMonth( hFila[ "fecha" ] ) ) + "_" + StrZero( Year( hFila[ "fecha" ] ), 4 )
      IF ! hb_HHasKey( hDirs, cMes )
         hDirs[ cMes ] := SetGetDirXML( cMes )
      ENDIF
      cDir := hDirs[ cMes ]
      IF HB_ISCHAR( cDir ) .AND. hb_FileExists( cDir + "\" + cNif + hFila[ "folio" ] + ".XML" )
         RETURN "HAY XML TIMBRADO EN LA CARPETA (USE RECUPERAR TIMBRADO)"
      ENDIF
   ENDIF

RETURN ""

//------------------------------------------------------------------------------
// Una factura que no se puede descartar no se deja marcar.
//------------------------------------------------------------------------------
STATIC FUNCTION FNT_CambioMarca( h, oItem )

   LOCAL hFila

   IF oItem != NIL .AND. oItem:lChecked
      hFila := hb_HGetDef( h[ "mapa" ], oItem:cText, NIL )
      IF h[ "vista" ] == 2 .OR. hFila == NIL .OR. ! Empty( hFila[ "bloqueo" ] )
         oItem:lChecked := .F.
         MessageBeep()
      ENDIF
   ENDIF
   FNT_Resumen( h )

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION FNT_MarcarTodas( h, lMarcar )

   LOCAL oItem, hFila

   FOR EACH oItem IN h[ "lv" ]:aItems
      hFila := hb_HGetDef( h[ "mapa" ], oItem:cText, NIL )
      IF lMarcar
         IF hFila != NIL .AND. Empty( hFila[ "bloqueo" ] ) .AND. ! oItem:lChecked
            oItem:lChecked := .T.
         ENDIF
      ELSEIF oItem:lChecked
         oItem:lChecked := .F.
      ENDIF
   NEXT
   FNT_Resumen( h )

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION FNT_Marcadas( h )

   LOCAL aMarcadas := {}, oItem, hFila

   FOR EACH oItem IN h[ "lv" ]:aItems
      IF oItem:lChecked
         hFila := hb_HGetDef( h[ "mapa" ], oItem:cText, NIL )
         IF hFila != NIL .AND. Empty( hFila[ "bloqueo" ] )
            AAdd( aMarcadas, hFila )
         ENDIF
      ENDIF
   NEXT

RETURN aMarcadas

//------------------------------------------------------------------------------
STATIC FUNCTION FNT_Resumen( h )

   LOCAL hFila, nTotal := 0, nPueden := 0, nImporte := 0, aMarcadas, cTexto

   FOR EACH hFila IN h[ "filas" ]
      nTotal++
      IF Empty( hFila[ "bloqueo" ] )
         nPueden++
      ENDIF
   NEXT

   IF h[ "vista" ] == 2
      cTexto := hb_NToS( nTotal ) + " facturas descartadas."
   ELSE
      aMarcadas := FNT_Marcadas( h )
      AEval( aMarcadas, {| x | nImporte += x[ "total" ] } )
      cTexto := hb_NToS( nTotal ) + " sin timbrar   ·   " + hb_NToS( nPueden ) + " se pueden descartar   ·   " + ;
                hb_NToS( Len( aMarcadas ) ) + " marcadas (" + AllTrim( Transform( nImporte, "999,999,999.99" ) ) + ")"
   ENDIF
   h[ "lblResumen" ]:cText := cTexto

RETURN NIL

//------------------------------------------------------------------------------
// Descarta las marcadas: motivo, confirmacion, autorizacion, UPDATE por
// factura (vuelve a validar contra la base) y tickets de SIA.
//------------------------------------------------------------------------------
STATIC FUNCTION FNT_Descartar( h )

   LOCAL aMarcadas, cMotivo, cAutorizo := "", nImporte := 0, hFila, hNueva, aNuevas, hNuevas := { => }
   LOCAL aHechas := {}, aPendiente := {}, cUsuario, cSQL, aHecho, aTk, cLinea

   IF h[ "vista" ] == 2
      RETURN NIL
   ENDIF

   aMarcadas := FNT_Marcadas( h )
   IF Len( aMarcadas ) == 0
      AvisoGrande( "Marque las facturas que se van a descartar.", FNT_TITULO )
      RETURN NIL
   ENDIF

   cMotivo := AllTrim( hb_ValToStr( h[ "edMotivo" ]:Value ) )
   IF Len( cMotivo ) < 10
      AvisoGrande( "Capture el motivo del descarte (por lo menos 10 letras).", FNT_TITULO )
      h[ "edMotivo" ]:SetFocus()
      RETURN NIL
   ENDIF
   cMotivo := Left( AutorizacionTextoLimpio( cMotivo ), 250 )

   AEval( aMarcadas, {| y | nImporte += y[ "total" ] } )

   IF ! ConfirmarAccion( "Descartar facturas no timbradas", ;
           { { "Facturas", hb_NToS( Len( aMarcadas ) ), "V" }, ;
             { "Importe", nImporte, "V" }, ;
             { "De la", FNT_FolioRango( aMarcadas ), "V" }, ;
             { "Motivo", cMotivo, "V" }, ;
             "", ;
             "No se borran: quedan como DESCARTADAS y salen de las listas.", ;
             "Revise antes en el portal del PAC que esos folios no estén timbrados." }, ;
           "Descartar", "Regresar", .F. )
      RETURN NIL
   ENDIF

   IF ! AutorizarOperacion( "DESCARTAR_FACTURA", @cAutorizo, ;
           { "tipo_documento" => "FACTURA", ;
             "folio"          => Left( FNT_FolioRango( aMarcadas ), 40 ), ;
             "importe"        => nImporte, ;
             "motivo"         => hb_NToS( Len( aMarcadas ) ) + " facturas: " + cMotivo } )
      RETURN NIL
   ENDIF

   cUsuario := Left( AllTrim( cAutorizo ) + "/" + AllTrim( GetEnv( "USERNAME" ) ), 30 )

   // Validar otra vez con lo que hay en la base en este momento.
   Wait_On( "Descartando facturas..", FNT_TITULO )
   aNuevas := FNT_Cargar( .F., h[ "nif" ] )
   FOR EACH hNueva IN aNuevas
      hNuevas[ hNueva[ "folio" ] ] := hNueva
   NEXT

   FOR EACH hFila IN aMarcadas
      hNueva := hb_HGetDef( hNuevas, hFila[ "folio" ], NIL )
      IF hNueva == NIL
         AAdd( aPendiente, hFila[ "folio" ] + ": ya no está pendiente (se timbró, canceló o descartó)" )
         LOOP
      ENDIF
      IF ! Empty( hNueva[ "bloqueo" ] )
         AAdd( aPendiente, hFila[ "folio" ] + ": " + hNueva[ "bloqueo" ] )
         LOOP
      ENDIF
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
                 "UPDATE facturas_historico SET estatus='D', descarte_fecha=NOW(), " + ;
                 "descarte_usuario=?, descarte_motivo=? " + ;
                 "WHERE id_empresa=? AND folio_factura=? AND COALESCE(uuid,'')='' " + ;
                 "AND COALESCE(estatus,'') NOT IN ('T','X','D') AND COALESCE(LENGTH(xml_pac),0)=0", ;
                 cUsuario, cMotivo, AllTrim( AppData:cIDCompany ), hFila[ "folio" ] )
      IF ! AppData:oMySQLMain:Execute( cSQL )
         AAdd( aPendiente, hFila[ "folio" ] + ": error al grabar (" + FNT_Txt( AppData:oMySQLMain:cLastError ) + ")" )
      ELSEIF AppData:oMySQLMain:nAffectedRows != 1
         AAdd( aPendiente, hFila[ "folio" ] + ": no se cambió (alguien más la modificó)" )
      ELSE
         AAdd( aHechas, hNueva )
      ENDIF
   NEXT
   Wait_Off()

   aHecho := { { "Facturas descartadas", hb_NToS( Len( aHechas ) ), .T. } }
   IF Len( aHechas ) > 0
      nImporte := 0
      AEval( aHechas, {| y | nImporte += y[ "total" ] } )
      AAdd( aHecho, { "Importe", nImporte } )
      aTk := FNT_TicketsSIA( aHechas )
      IF Len( aTk ) > 0
         AAdd( aHecho, "" )
         FOR EACH cLinea IN aTk
            AAdd( aHecho, cLinea )
         NEXT
      ENDIF
   ENDIF

   ResultadoAccion( FNT_TITULO, aHecho, aPendiente )

   h[ "descartadas" ] += Len( aHechas )
   h[ "edMotivo" ]:Value := ""
   FNT_Refrescar( h )

RETURN NIL

//------------------------------------------------------------------------------
// Busca el ticket en SIAMVENT solo por el indice 3 (CLA_CAJA + Str(NFOLIO,7)).
// No usa SIA_BuscarTicket: si el indice no lo encuentra, aquella recorre todo
// el DBF (muy lento en red) y la pantalla parece congelada.
//------------------------------------------------------------------------------
STATIC FUNCTION FNT_SeekTicket( cCaja, nFolio )

   LOCAL lOk := .F.

   cCaja := AllTrim( IIF( HB_ISCHAR( cCaja ), cCaja, "" ) )
   IF Empty( cCaja ) .OR. ! HB_ISNUMERIC( nFolio ) .OR. nFolio <= 0
      RETURN .F.
   ENDIF
   IF AppData:oDbfRemisionM == NIL .OR. ! AppData:oDbfRemisionM:lOpen
      RETURN .F.
   ENDIF
   TRY
      AppData:oDbfRemisionM:OrdSetFocus( 3 )
      lOk := AppData:oDbfRemisionM:Seek( cCaja + Str( nFolio, 7 ) )
   CATCH
      lOk := .F.
   END TRY

RETURN lOk

//------------------------------------------------------------------------------
// Tickets de SIA de las facturas descartadas que quedaron marcados FACTURA="S"
// y que ninguna otra factura vigente (no X ni D) tiene: pregunta si se
// regresan a "N". Devuelve renglones para el resultado.
//------------------------------------------------------------------------------
STATIC FUNCTION FNT_TicketsSIA( aHechas )

   LOCAL oConn := AppData:oMySQLMain, cEmp := AllTrim( AppData:cIDCompany )
   LOCAL hFila, cTicket, cClave, hVistos := { => }, aCand := {}, aLineas := {}
   LOCAL nOtras, cLista := "", aCambio, nCambiados := 0, aFallas := {}
   LOCAL nEnOtra := 0, cMarca

   FOR EACH hFila IN aHechas
      FOR EACH cTicket IN hFila[ "tickets" ]
         cTicket := AllTrim( cTicket )
         cClave  := hFila[ "caja" ] + "|" + cTicket
         IF Empty( cTicket ) .OR. hb_HHasKey( hVistos, cClave )
            LOOP
         ENDIF
         hVistos[ cClave ] := .T.

         nOtras := FNT_Num( oConn:QueryValue( oConn:BuildSQLSt( ;
                      "SELECT COUNT(*) FROM facturas_historico f " + ;
                      "JOIN facturas_detalle d ON d.id_empresa=f.id_empresa AND d.folio_factura=f.folio_factura " + ;
                      "WHERE f.id_empresa=? AND TRIM(COALESCE(f.clave_caja,''))=? AND TRIM(d.matricula_alumno)=? " + ;
                      "AND COALESCE(f.estatus,'') NOT IN ('X','D')", cEmp, hFila[ "caja" ], cTicket ) ) )
         IF nOtras > 0
            nEnOtra++
            LOOP
         ENDIF

         IF ! FNT_SeekTicket( hFila[ "caja" ], Val( cTicket ) )
            AAdd( aFallas, "Ticket " + cTicket + " caja " + hFila[ "caja" ] + ": no se pudo revisar en SIA" )
            LOOP
         ENDIF
         cMarca := ""
         TRY
            cMarca := Upper( FNT_Txt( AppData:oDbfRemisionM:FACTURA ) )
         CATCH
            AAdd( aFallas, "Ticket " + cTicket + " caja " + hFila[ "caja" ] + ": no se pudo leer la marca en SIA" )
         END TRY
         IF cMarca == "S"
            AAdd( aCand, { hFila[ "caja" ], cTicket, hFila[ "folio" ] } )
            cLista += CRLF + "   Ticket " + cTicket + "  caja " + hFila[ "caja" ] + "  (factura " + hFila[ "folio" ] + ")"
         ENDIF
      NEXT
   NEXT

   IF nEnOtra > 0
      AAdd( aLineas, hb_NToS( nEnOtra ) + " ticket(s) de SIA siguen en otra factura: se dejan como están." )
   ENDIF

   IF Len( aCand ) > 0
      IF PreguntaGrande( "Estos tickets de SIA quedaron marcados como facturados (FACTURA = S) " + ;
                         "y ya no tienen otra factura:" + CRLF + cLista + CRLF + CRLF + ;
                         "¿Regresarlos a sin facturar (N) para poder facturarlos después?", ;
                         "Tickets de SIA", "Regresar a N", "Dejarlos así" )
         FOR EACH aCambio IN aCand
            IF FNT_SeekTicket( aCambio[ 1 ], Val( aCambio[ 2 ] ) )
               TRY
                  AppData:oDbfRemisionM:Edit()
                  AppData:oDbfRemisionM:FACTURA := "N"
                  AppData:oDbfRemisionM:Update()
                  nCambiados++
               CATCH
                  AAdd( aFallas, "Ticket " + aCambio[ 2 ] + " caja " + aCambio[ 1 ] + ": no se pudo cambiar en SIA" )
               END TRY
            ELSE
               AAdd( aFallas, "Ticket " + aCambio[ 2 ] + " caja " + aCambio[ 1 ] + ": no se encontró en SIA" )
            ENDIF
         NEXT
         AAdd( aLineas, { "Tickets de SIA regresados a N", hb_NToS( nCambiados ) } )
      ELSE
         AAdd( aLineas, hb_NToS( Len( aCand ) ) + " ticket(s) de SIA se dejaron marcados como facturados." )
      ENDIF
   ENDIF

   AEval( aFallas, {| c | AAdd( aLineas, c ) } )

RETURN aLineas

//------------------------------------------------------------------------------
// .T. si facturas_historico ya tiene las columnas del descarte (paso 25).
//------------------------------------------------------------------------------
STATIC FUNCTION FNT_HayColumnas()

   LOCAL nCols

   nCols := FNT_Num( AppData:oMySQLMain:QueryValue( ;
               "SELECT COUNT(*) FROM information_schema.COLUMNS " + ;
               "WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='facturas_historico' " + ;
               "AND COLUMN_NAME IN ('descarte_fecha','descarte_usuario','descarte_motivo')" ) )

RETURN nCols == 3

//------------------------------------------------------------------------------
// Utilerias.
//------------------------------------------------------------------------------
STATIC FUNCTION FNT_FolioRango( aFilas )

   LOCAL cMin := "", cMax := "", hFila

   FOR EACH hFila IN aFilas
      IF Empty( cMin ) .OR. hFila[ "folio" ] < cMin
         cMin := hFila[ "folio" ]
      ENDIF
      IF hFila[ "folio" ] > cMax
         cMax := hFila[ "folio" ]
      ENDIF
   NEXT

RETURN IIF( cMin == cMax, cMin, cMin + " a la " + cMax )

STATIC FUNCTION FNT_TipoTxt( cTipo )

   DO CASE
   CASE cTipo == "I"
      RETURN "Ingreso"
   CASE cTipo == "E"
      RETURN "Nota crédito"
   CASE cTipo == "P"
      RETURN "Pago (REP)"
   ENDCASE

RETURN cTipo

STATIC FUNCTION FNT_Lista( aLista )

   LOCAL cRes := "", c

   FOR EACH c IN aLista
      cRes += IIF( Empty( cRes ), "", ", " ) + AllTrim( c )
   NEXT

RETURN cRes

STATIC FUNCTION FNT_FechaTxt( x )

   IF HB_ISDATETIME( x )
      RETURN DToC( hb_TToD( x ) )
   ENDIF
   IF HB_ISDATE( x )
      RETURN IIF( Empty( x ), "", DToC( x ) )
   ENDIF

RETURN FNT_Txt( x )

STATIC FUNCTION FNT_Fecha( x )

   IF HB_ISDATETIME( x )
      RETURN hb_TToD( x )
   ENDIF
   IF HB_ISDATE( x )
      RETURN x
   ENDIF
   IF HB_ISCHAR( x ) .AND. Len( AllTrim( x ) ) >= 10
      RETURN hb_SToD( StrTran( Left( AllTrim( x ), 10 ), "-", "" ) )
   ENDIF

RETURN CToD( "" )

STATIC FUNCTION FNT_Txt( x )

   IF x == NIL
      RETURN ""
   ENDIF
   IF HB_ISCHAR( x )
      RETURN AllTrim( x )
   ENDIF

RETURN AllTrim( hb_ValToStr( x ) )

STATIC FUNCTION FNT_Num( x )

   IF HB_ISNUMERIC( x )
      RETURN x
   ENDIF
   IF x == NIL
      RETURN 0
   ENDIF

RETURN Val( hb_ValToStr( x ) )
