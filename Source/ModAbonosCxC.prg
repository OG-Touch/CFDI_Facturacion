/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModAbonosCxC.prg
 * Descripción:
 * Autor:
 * Fecha: 20/10/2026
 */

#include "Xailer.ch"

CLASS TFormAbonosCxC FROM TForm

   DATA lGuardandoAbono INIT .F.

   // Cliente indicado por la pantalla que abre el formulario.
   DATA cIdCliente     INIT ""
   DATA cNombreCliente INIT ""
   DATA cRFCCliente    INIT ""
   // Folio del documento en el que queda el cursor al abrir (Remisiones, boton
   // Abonos, 2026-12-14). Vacio: el primero, como siempre.
   DATA cFolioInicial  INIT ""

   // Abierto desde el menu "Complemento de Pago" de SIA: al aplicar el abono
   // se ofrece generar (y timbrar) el complemento de ese pago.
   DATA lDesdeSIA         INIT .F.
   DATA nIdPagoGrabado    INIT 0
   DATA cFolioComplemento INIT ""
   DATA lTimbrarAhora     INIT .F.

   // Ventana de resultado (ResultadoAccion): la muestra Abonos, o SIA despues
   // de timbrar el complemento (ResultadoAbonoCxC).
   DATA aResHecho         INIT {}
   DATA aResPendiente     INIT {}
   DATA lGenerarComp      INIT .F.
   DATA nFacturasPPD      INIT 0

   // Barra espaciadora: id_fila de las facturas marcadas, en el orden en que
   // se marcaron (la ultima puede quedar parcial).
   DATA aMarcadas         INIT {}

   // .T.: el importe recibido se formo sumando lo marcado con la barra o
   // capturado en Aplicar, sin capturarlo antes (2026-12-14).
   DATA lRecibidoSuma     INIT .F.
   // Excedente del deposito que queda como saldo a favor del cliente
   // (cxc_saldo_favor). Lo fija ValidarAbono; 0 = el pago se aplica completo.
   DATA nSaldoFavor       INIT 0
   // Aplicar un saldo a favor (cxc_saldo_favor.id_saldo): fecha, forma de pago
   // y referencia son las del deposito original y el importe recibido es lo
   // disponible; lo que no se aplique sigue disponible. 0 = pago normal.
   DATA nIdSaldoFavor     INIT 0
   DATA nSaldoFavorDisp   INIT 0

   COMPONENT oFontBrw AS TFont

   COMPONENT oShape1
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
   COMPONENT oBevel4
   COMPONENT oLabel4
   COMPONENT oLabel5
   COMPONENT oBevel5
   COMPONENT oED_FechaPago
   COMPONENT oBevel6
   COMPONENT oED_FormaDePago
   COMPONENT oNE_FormaDePago
   COMPONENT oLabel6
   COMPONENT oBevel7
   COMPONENT oED_CondicionPago
   COMPONENT oSH_Botones
   COMPONENT oShape4
   COMPONENT oBrwPendientes
   COMPONENT oBtnCancelAbono
   COMPONENT oBtnGrabarAbono
   COMPONENT oBevel8
   COMPONENT oED_ImporteRecibido
   COMPONENT oBevel9
   COMPONENT oBevel10
   COMPONENT oED_ImporteAplicado
   COMPONENT oBevel11
   COMPONENT oED_AbonoRecibido
   COMPONENT oLabel8
   COMPONENT oLabel9
   COMPONENT oSQLDetalleAbonos
   COMPONENT oShape5
   COMPONENT oBrwDetallePagos
   COMPONENT oED_ImporteAplicado
   COMPONENT oBevel12
   COMPONENT oED_Diferencia
   COMPONENT oLabel10
   COMPONENT oMemDetalleAbonos
   COMPONENT oLabel7
   COMPONENT oChkDistribuir
   COMPONENT oBrwDetallePagosColumn1

   METHOD CreateForm()
   METHOD ED_FormaDePagoBtnClick( oSender, Value )
   METHOD ED_FormaDePagoExit( oSender, oNextCtl )
   METHOD ED_CondicionPagoBtnClick( oSender, Value )
   METHOD FormInitialize( oSender )
   METHOD FormShow( oSender )
   METHOD BrwDetallePagosDrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect )
   METHOD FormClose( oSender, @lClose )
   METHOD BtnGrabarAbonoClick( oSender )
   METHOD BtnCancelAbonoClick( oSender )

   METHOD DistribuirAbono()
   METHOD LimpiarDistribucion()
   METHOD CalcularAplicado()
   METHOD AplicarAbono()
   METHOD ValidarAbono()
   METHOD ActualizarMaestroCxC()
   METHOD ChkDistribuirChange( oSender, lNewValue )
   METHOD BrwDetallePagosColumn5PostEdit( oSender, Value, lCanceled, nKey )
   METHOD ED_ImporteRecibidoExit( oSender, oNextCtl )
   METHOD CargarDocumentosAbonos()
   METHOD OfrecerComplemento()
   METHOD BrwDetallePagosKeyDown( oSender, nKey, nFlags )
   METHOD MarcarDocumento()
   METHOD ConfirmarAbono( lGenerar )
   METHOD ModoSuma()
   METHOD SumarRecibido()
   METHOD CargarSaldoFavor()

ENDCLASS

#include "ModAbonosCxC.xfm"

//------------------------------------------------------------------------------

METHOD FormInitialize( oSender ) CLASS TFormAbonosCxC

   LOCAL cSQLQuery := ""

   HB_SYMBOL_UNUSED( oSender )

   // Sin ajustes por codigo al tamano de la pantalla: la ventana queda como se
   // diseno (decision del usuario 2026-12-11; el ajuste para 1024 x 768 dejaba
   // los botones fuera de la ventana).

   // ------------------------------------------------------------
   // Datos del cliente seleccionado en el Maestro.
   // ------------------------------------------------------------
   // Si la pantalla que abre el formulario indica el cliente (Cuentas x
   // Cobrar o Estado de Cuenta), se usa ese; si no, el del Maestro.
   IF ! Empty( ::cIdCliente )
      ::oNE_ClaveCliente:Value  := ::cIdCliente
      ::oLB_NombreCliente:cText := ::cNombreCliente
      ::oNE_RFC:Value           := ::cRFCCliente
   ELSE
      ::oNE_ClaveCliente:Value := ::oParent:oSQLMaestro:id_cliente
      ::oLB_NombreCliente:cText := ::oParent:oSQLMaestro:nombre_cliente
      ::oNE_RFC:Value := ::oParent:oSQLMaestro:rfc_cliente
   ENDIF
   ::oED_FechaPago:Value := Date()

   // Aplicar saldo a favor: datos del deposito original, sin cambiarlos.
   IF ::nIdSaldoFavor > 0
      ::CargarSaldoFavor()
   ENDIF

   // ------------------------------------------------------------
   // Consulta de documentos pendientes.
   // ------------------------------------------------------------
   cSQLQuery := ;
      "SELECT " + ;
      "id_fila, " + ;
      "clave_movimiento, " + ;
      "folio_factura, " + ;
      "uuid, " + ;
      "fecha_factura, " + ;
      "fecha_vencimiento, " + ;
      "importe_cargo, " + ;
      "importe_abono, " + ;
      "saldo_documento, " + ;
      "estatus " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? " + ;
      "AND id_cliente=? " + ;
      "AND tipo_movimiento='CARGO' " + ;
      "AND COALESCE(estatus,'') " + ;
      "NOT IN ('CANCELADO','LIQUIDADO','LIQUIDADA') " + ;
      "AND saldo_documento > 0 " + ;
      "ORDER BY fecha_vencimiento,fecha_factura,folio_factura"

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      cSQLQuery, ;
      AppData:cIDCompany, ;
      AllTrim( ::oNE_ClaveCliente:Value ) )

   // ------------------------------------------------------------
   // Abrir consulta MariaDB.
   // ------------------------------------------------------------
   WITH OBJECT ::oSQLDetalleAbonos

      IF :lOpen
         :Close()
      ENDIF

      :oDataSource := AppData:oMySQLMain
      :cSelect     := cSQLQuery
      :lOpen       := .T.

      IF ! :lOpen

         AvisoGrande( ;
            "No es posible abrir los documentos del cliente.", ;
            "Abonos a clientes" )

         RETURN .F.

      ENDIF

   END WITH

   // ------------------------------------------------------------
   // Crear estructura del dataset en memoria.
   // ------------------------------------------------------------
   WITH OBJECT ::oMemDetalleAbonos

      WITH OBJECT :AddField( "id_fila" )
         :cType := "N"
         :nLen  := 20
      END WITH

      WITH OBJECT :AddField( "clave_movimiento" )
         :cType := "C"
         :nLen  := 100
      END WITH

      WITH OBJECT :AddField( "folio_factura" )
         :cType := "C"
         :nLen  := 20
      END WITH

      WITH OBJECT :AddField( "uuid" )
         :cType := "C"
         :nLen  := 50
      END WITH

      WITH OBJECT :AddField( "fecha_factura" )
         :cType := "D"
         :nLen  := 10
      END WITH

      WITH OBJECT :AddField( "fecha_vencimiento" )
         :cType := "D"
         :nLen  := 10
      END WITH

      WITH OBJECT :AddField( "importe_cargo" )
         :cType := "N"
         :nLen  := 15
         :nDec  := 2
      END WITH

      WITH OBJECT :AddField( "importe_abono" )
         :cType := "N"
         :nLen  := 15
         :nDec  := 2
      END WITH

      WITH OBJECT :AddField( "saldo_documento" )
         :cType := "N"
         :nLen  := 15
         :nDec  := 2
      END WITH

      WITH OBJECT :AddField( "estatus" )
         :cType := "C"
         :nLen  := 15
      END WITH

      WITH OBJECT :AddField( "aplicar" )
         :cType := "N"
         :nLen  := 15
         :nDec  := 2
      END WITH

      :Open()

   END WITH

   // ------------------------------------------------------------
   // Copiar documentos pendientes al dataset en memoria.
   // ------------------------------------------------------------
   IF ! ::CargarDocumentosAbonos()

      AvisoGrande( ;
         "No fue posible preparar los documentos pendientes.", ;
         "Abonos a clientes" )

      RETURN .F.

   ENDIF

   // ------------------------------------------------------------
   // Configuración visual del Browse.
   // ------------------------------------------------------------
   ::oFontBrw := TFont():Create( "Consolas", 11, 0, 400 )

   ::oBrwDetallePagos:aCols[5]:oGridEdit:oFont := ;
      TFont():Create( "Consolas", 12, 0, 580 )

   // Barra espaciadora: marcar facturas; marcadas resaltadas.
   ::oBrwDetallePagos:OnKeyDown  := "BrwDetallePagosKeyDown"
   // OnDrawCell va en cada columna, en el .xfm (TDBBrowse no lo tiene).

   ::oBrwDetallePagos:Redraw()

RETURN Nil

/*-----------------------------------------------------------------------------------------------*/
METHOD FormShow( oSender ) CLASS TFormAbonosCxC

   HB_SYMBOL_UNUSED( oSender )

   // Los documentos ya fueron cargados en FormInitialize().
   // No repetir la carga al mostrar el formulario.

   // Con la ventana ya visible, refrescar el browse para que muestre
   // los renglones del TMemDataSet sin esperar a que se presione una tecla.
   // Licencia de CxC: sin licencia vigente no se graban abonos.
   ::oBtnGrabarAbono:lEnabled := CxCOperacionPermitida( .F. ) .AND. ;
                                 ( ::nIdSaldoFavor == 0 .OR. ::nSaldoFavorDisp >= 0.01 )

   IF ::oMemDetalleAbonos:lOpen .AND. ::oMemDetalleAbonos:RecCount() > 0
      ::oMemDetalleAbonos:GoTop()
      // Cursor en el documento indicado (si sigue con saldo; si no, el primero).
      IF ! Empty( ::cFolioInicial )
         DO WHILE ! ::oMemDetalleAbonos:Eof() .AND. ;
                  ! ( AllTrim( hb_ValToStr( ::oMemDetalleAbonos:folio_factura ) ) == AllTrim( ::cFolioInicial ) )
            ::oMemDetalleAbonos:Skip()
         ENDDO
         IF ::oMemDetalleAbonos:Eof()
            ::oMemDetalleAbonos:GoTop()
         ENDIF
      ENDIF
   ENDIF

   // Cuantos documentos se cargaron (sirve para distinguir en la PC del
   // cliente un problema de datos de un problema de pintado).
   ::cText := IIF( ::nIdSaldoFavor > 0, ;
                   "Aplicar saldo a favor de " + AllTrim( Transform( ::nSaldoFavorDisp, "999,999,999.99" ) ) + " (", ;
                   "Abonos de clientes a Facturas (" ) + ;
              hb_NToS( IIF( ::oMemDetalleAbonos:lOpen, ::oMemDetalleAbonos:RecCount(), 0 ) ) + ;
              " documentos)"

   // Pintar el browse sin depender de que el usuario cambie el foco
   // (antes solo se veia despues de dar TAB en la fecha).
   ::oBrwDetallePagos:SetFocus()
   ::oBrwDetallePagos:Refresh()
   ::oBrwDetallePagos:Redraw()
   IF ::nIdSaldoFavor == 0
      ::oED_FechaPago:SetFocus()
   ELSE
      ::CalcularAplicado()   // recibido = disponible del saldo a favor
   ENDIF

   IF ::oMemDetalleAbonos:RecCount() == 0
      InfoGrande( "El cliente " + AllTrim( ::oNE_ClaveCliente:Value ) + ;
               " no tiene facturas ni remisiones con saldo pendiente.", ;
               "Abonos a clientes" )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoBtnClick( oSender, Value ) CLASS TFormAbonosCxC
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_formaspago ORDER BY id_formaspago"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:=  "FORMAS_PAGO"
  oCata:cText:= "Catálogo Formas de Pagos"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_formaspago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_pago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_FormaDePago:Value:= oCata:cID_Codigo
     ::oNE_FormaDePago:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaDePagoExit( oSender, oNextCtl ) CLASS TFormAbonosCxC
  LOCAL cValor,cSQLQuery

  IF ( oNextCtl == ::oED_CondicionPago  ) .OR. ;
     ( oNextCtl == ::oED_ImporteRecibido )
     IF Empty(AllTrim( oSender:value ))
        RETURN .F.
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+oSender:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cValor==NIL
     AvisoGrande("No existe la forma de pago en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_FormaDePago:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CondicionPagoBtnClick( oSender, Value ) CLASS TFormAbonosCxC

   WITH OBJECT TFormDescripItems():New()
      :oMEMO_Nombre:Value:= ::oED_CondicionPago:Value
      // :oMEMO_Descripcion:Value:= ::oSQLDetalle:descripcion_item
      :oGroupBox2:Hide()
      :ShowModal()
      IF :nModalResult == mrOK
         ::oED_CondicionPago:Value:= AllTrim( :oMEMO_Nombre:Value )
         ::oLB_CondicionPago:cText:= AllTrim( :oMEMO_Nombre:Value )
      ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
// Facturas marcadas con la barra espaciadora: verde; la ultima marcada, si
// quedo parcial (aplicar menor que su saldo), en naranja.
METHOD BrwDetallePagosDrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormAbonosCxC

   LOCAL nPos, nAplicar

   HB_SYMBOL_UNUSED( oSender )

   IF Len( ::aMarcadas ) == 0 .OR. ::oMemDetalleAbonos:Eof()
      RETURN Nil
   ENDIF

   // Celda del cursor: se dejan los colores de la seleccion (letra blanca
   // sobre azul). Las demas celdas del renglon seleccionado tambien traen letra
   // blanca: con fondo verde o naranja se pone letra negra.
   IF lHighLite
      RETURN Nil
   ENDIF

   nPos := AScan( ::aMarcadas, ::oMemDetalleAbonos:id_fila )
   IF nPos == 0
      RETURN Nil
   ENDIF

   nAplicar := ::oMemDetalleAbonos:aplicar
   IF nAplicar == NIL
      nAplicar := 0
   ENDIF

   IF nPos == Len( ::aMarcadas ) .AND. ;
      Round( nAplicar, 2 ) < Round( ::oMemDetalleAbonos:saldo_documento, 2 )
      nClrPane := RGB( 255, 214, 153 )      // parcial
   ELSE
      nClrPane := RGB( 200, 235, 200 )      // marcada
   ENDIF
   nClrText := clBlack

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormAbonosCxC

   ::oFontBrw:End()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarAbonoClick( oSender ) CLASS TFormAbonosCxC

   LOCAL lGuardado, lGenerar := .F.

   HB_SYMBOL_UNUSED( oSender )

   // Evita reentradas por doble clic o procesamiento de mensajes.
   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      RETURN NIL
   ENDIF

   IF ::lGuardandoAbono
      RETURN Nil
   ENDIF

   ::lGuardandoAbono := .T.

   // Validaciones ANTES de preguntar (falta aplicar, excede, forma de pago).
   IF ! ::ValidarAbono()
      ::lGuardandoAbono := .F.
      RETURN Nil
   ENDIF

   // Una sola confirmacion con el detalle; con facturas PPD (desde SIA) se
   // elige con el boton si ademas se genera y timbra el complemento.
   IF ! ::ConfirmarAbono( @lGenerar )
      ::lGuardandoAbono := .F.
      RETURN Nil
   ENDIF
   ::lGenerarComp := lGenerar

   lGuardado := ::AplicarAbono()

   ::lGuardandoAbono := .F.

   IF lGuardado
      IF ::lDesdeSIA .AND. ::lGenerarComp
         ::OfrecerComplemento()
      ELSEIF ::nFacturasPPD > 0
         AAdd( ::aResPendiente, "El pago queda en Pagos sin complemento: genere y timbre el " + ;
                                "complemento antes del día 5 del mes siguiente." )
      ENDIF
      // Si hay complemento que timbrar, el resultado lo muestra la pantalla
      // que abrio Abonos, despues de timbrar (ResultadoAbonoCxC).
      IF Empty( ::cFolioComplemento )
         ResultadoAccion( "Abono aplicado", ::aResHecho, ::aResPendiente )
      ENDIF
      ::nModalResult := mrOK
      ::Close()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelAbonoClick( oSender ) CLASS TFormAbonosCxC


   ::oFontBrw:End()

RETURN Nil

//------------------------------------------------------------------------------
METHOD DistribuirAbono() CLASS TFormAbonosCxC

   LOCAL nImporte
   LOCAL nRestante
   LOCAL nAplicar
   LOCAL nSaldo

   ::aMarcadas := {}

   nImporte  := ::oED_ImporteRecibido:Value
   nRestante := nImporte

   IF nImporte <= 0
      ::LimpiarDistribucion()
      RETURN NIL
   ENDIF

   ::oMemDetalleAbonos:GoTop()

   DO WHILE ! ::oMemDetalleAbonos:Eof()

      nSaldo := ::oMemDetalleAbonos:saldo_documento

      IF nRestante > 0
         nAplicar := Round( Min( nSaldo, nRestante ), 2 )
      ELSE
         nAplicar := 0
      ENDIF

      ::oMemDetalleAbonos:Edit()
      ::oMemDetalleAbonos:aplicar := nAplicar
      ::oMemDetalleAbonos:Update()

      // Redondeo a centavos: sin el, al liquidar justo las primeras facturas
      // quedaba un residuo (1E-12) que se aplicaba a la siguiente con 0.00 y el
      // complemento salia con BaseDR 0.00 (GML, pago 30, 2026-12-11).
      nRestante := Round( nRestante - nAplicar, 2 )

      ::oMemDetalleAbonos:Skip()

   ENDDO
   ::oMemDetalleAbonos:GoTop()

   ::CalcularAplicado()

RETURN NIL

//------------------------------------------------------------------------------
METHOD LimpiarDistribucion() CLASS TFormAbonosCxC

   LOCAL aRegistro

   ::aMarcadas := {}

   FOR EACH aRegistro IN ::oMemDetalleAbonos:aData
      aRegistro[ 11 ] := 0
   NEXT

   ::oMemDetalleAbonos:GoTop()

   ::CalcularAplicado()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CalcularAplicado() CLASS TFormAbonosCxC

   LOCAL nAplicado := 0
   LOCAL aRegistro

   FOR EACH aRegistro IN ::oMemDetalleAbonos:aData

      IF aRegistro[ 11 ] != NIL
         nAplicado := nAplicado + aRegistro[ 11 ]
      ENDIF

   NEXT

   ::oBrwDetallePagos:Refresh()
   ::oBrwDetallePagos:Redraw()

   ::oED_AbonoRecibido:Value   := ::oED_ImporteRecibido:Value
   ::oED_ImporteAplicado:Value := nAplicado
   ::oED_Diferencia:Value      := ::oED_ImporteRecibido:Value - nAplicado

RETURN NIL

//------------------------------------------------------------------------------
METHOD ChkDistribuirChange( oSender, lNewValue ) CLASS TFormAbonosCxC

  IF oSender:lChecked
     ::DistribuirAbono()
  ELSE
     ::LimpiarDistribucion()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetallePagosColumn5PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormAbonosCxC
   LOCAL nFila
   LOCAL nSaldo
   LOCAL nRecibido
   LOCAL nAplicadoOtros := 0
   LOCAL n
   LOCAL nValorAnterior
   LOCAL lSuma

   // Si salió con ESC, no hacemos nada
   IF lCanceled
      RETURN NIL
   ENDIF

   nFila          := ::oMemDetalleAbonos:RecNo()
   nValorAnterior := ::oMemDetalleAbonos:aData[ nFila, 11 ]
   nSaldo         := ::oMemDetalleAbonos:saldo_documento
   nRecibido      := ::oED_ImporteRecibido:Value

   // ------------------------------------------------------------
   // No permitir edición manual estando en distribución automática
   // ------------------------------------------------------------

   IF ::oChkDistribuir:lChecked
      InfoGrande( "Desmarque la distribución automática para modificar " + ;
               "manualmente los importes a aplicar." )

      Value := nValorAnterior
      RETURN NIL
   ENDIF

   // ------------------------------------------------------------
   // Primero debe existir un importe recibido
   // ------------------------------------------------------------
   // Sin importe recibido (o formado por la suma): lo capturado aqui suma.
   lSuma := ::ModoSuma()
   IF ! lSuma .AND. ( ::oED_ImporteRecibido:Value == NIL .OR. ;
      ::oED_ImporteRecibido:Value <= 0 )

      InfoGrande( ;
         "Primero capture el importe recibido.", ;
         "Abono de cliente" )

      lCanceled := .T.

      ::oED_ImporteRecibido:SetFocus()

      RETURN NIL

   ENDIF

   // ------------------------------------------------------------
   // No permitir valores negativos
   // ------------------------------------------------------------
   IF Value < 0
      InfoGrande( "El importe a aplicar no puede ser negativo." )

      Value := nValorAnterior
      RETURN NIL
   ENDIF

   // ------------------------------------------------------------
   // No aplicar más que el saldo del documento
   // ------------------------------------------------------------
   IF Value > nSaldo
      InfoGrande( "El importe a aplicar no puede ser mayor al saldo " + ;
               "del documento." )

      Value := nValorAnterior
      RETURN NIL
   ENDIF

   // ------------------------------------------------------------
   // Sumar lo aplicado en los OTROS documentos.
   // Excluimos la fila que estamos editando.
   // ------------------------------------------------------------
   FOR n := 1 TO Len( ::oMemDetalleAbonos:aData )

      IF n != nFila
         IF ::oMemDetalleAbonos:aData[ n, 11 ] != NIL
            nAplicadoOtros += ::oMemDetalleAbonos:aData[ n, 11 ]
         ENDIF
      ENDIF

   NEXT n

   // ------------------------------------------------------------
   // No permitir aplicar más dinero del recibido
   // ------------------------------------------------------------
   IF ! lSuma .AND. ( nAplicadoOtros + Value ) > nRecibido

      InfoGrande( "El total aplicado no puede ser mayor al importe recibido." )

      Value := nValorAnterior
      RETURN NIL

   ENDIF

   // ------------------------------------------------------------
   // Todo correcto: guardar nuevo valor
   // ------------------------------------------------------------
   ::oMemDetalleAbonos:aData[ nFila, 11 ] := Value

   // Marcada con la barra espaciadora y puesta en 0 a mano: se desmarca.
   IF Value == 0
      n := AScan( ::aMarcadas, ::oMemDetalleAbonos:aData[ nFila, 1 ] )
      IF n > 0
         hb_ADel( ::aMarcadas, n, .T. )
      ENDIF
   ENDIF

   IF lSuma
      ::SumarRecibido()
   ELSE
      ::CalcularAplicado()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Validaciones del abono, antes de preguntar si se aplica. AplicarAbono las
// vuelve a revisar (defensa) con los mismos datos.
//------------------------------------------------------------------------------
METHOD ValidarAbono() CLASS TFormAbonosCxC

   LOCAL nRecibido := ::oED_ImporteRecibido:Value
   LOCAL nAplicado := 0
   LOCAL nDiferencia
   LOCAL aRegistro

   IF ValType( nRecibido ) != "N" .OR. nRecibido <= 0
      InfoGrande( "Capture el importe recibido.", "Abono de cliente" )
      ::oED_ImporteRecibido:SetFocus( .T. )
      RETURN .F.
   ENDIF

   IF Empty( ::oED_FormaDePago:Value )
      InfoGrande( "Capture la forma de pago.", "Abono de cliente" )
      ::oED_FormaDePago:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // Una sola factura sin importe en Aplicar (no se salio del importe con
   // Tab): se llena aqui con MIN( recibido, saldo ).
   IF Len( ::oMemDetalleAbonos:aData ) == 1 .AND. ;
      !( ValType( ::oMemDetalleAbonos:aData[ 1, 11 ] ) == "N" .AND. ::oMemDetalleAbonos:aData[ 1, 11 ] > 0 )
      ::DistribuirAbono()
   ENDIF

   // Importes a aplicar en centavos: un residuo menor a 0.005 queda en 0 y
   // esa factura no entra en el abono ni en el complemento.
   FOR EACH aRegistro IN ::oMemDetalleAbonos:aData
      IF ValType( aRegistro[ 11 ] ) == "N"
         aRegistro[ 11 ] := Round( aRegistro[ 11 ], 2 )
      ENDIF
   NEXT

   FOR EACH aRegistro IN ::oMemDetalleAbonos:aData
      IF ValType( aRegistro[ 11 ] ) == "N" .AND. aRegistro[ 11 ] > 0
         nAplicado += aRegistro[ 11 ]
      ENDIF
   NEXT

   IF nAplicado <= 0
      InfoGrande( "No se ha aplicado el abono a ningún documento." + CRLF + CRLF + ;
               "Capture el importe en la columna Aplicar o marque " + ;
               "Distribuir automáticamente.", "Abono de cliente" )
      RETURN .F.
   ENDIF

   nRecibido   := Round( nRecibido, 2 )
   nAplicado   := Round( nAplicado, 2 )
   nDiferencia := Round( nRecibido - nAplicado, 2 )

   // Aplicar saldo a favor: lo que no se aplique sigue disponible.
   IF ::nIdSaldoFavor > 0
      ::nSaldoFavor := 0
      IF nDiferencia <= -0.01
         InfoGrande( "Lo aplicado excede el saldo a favor disponible por " + ;
                  AllTrim( Transform( -nDiferencia, "999,999,999.99" ) ) + "." + CRLF + CRLF + ;
                  "Disponible: " + AllTrim( Transform( nRecibido, "999,999,999.99" ) ) + CRLF + ;
                  "Aplicado: " + AllTrim( Transform( nAplicado, "999,999,999.99" ) ), "Aplicar saldo a favor" )
         RETURN .F.
      ENDIF
      RETURN .T.
   ENDIF

   // Recibido mayor que lo aplicado: con la tabla de saldo a favor (paso 31) se
   // ofrece dejar la diferencia como saldo a favor del cliente; sin ella, como
   // antes (hay que aplicar todo).
   ::nSaldoFavor := 0
   IF nDiferencia >= 0.01 .AND. SaldoFavorDisponibleBD()
      IF ! ConfirmarAccion( "Falta aplicar " + AllTrim( Transform( nDiferencia, "999,999,999.99" ) ), ;
                            { { "Recibido", nRecibido }, ;
                              { "Aplicado a documentos", nAplicado }, ;
                              { "Diferencia", nDiferencia, .T. }, ;
                              "", ;
                              "La diferencia puede quedar como SALDO A FAVOR del cliente en Cuentas por " + ;
                              "Cobrar, para aplicarla después a otra factura.", ;
                              "No entra en el complemento de pago (REP): el REP ampara solo lo aplicado a facturas.", ;
                              "", ;
                              { "Si fue un error de captura, elija Regresar y corrija el importe recibido.", NIL, "A" } }, ;
                            "Dejar como saldo a favor", "Regresar", .T. )
         RETURN .F.
      ENDIF
      ::nSaldoFavor := nDiferencia
      RETURN .T.
   ENDIF

   IF nDiferencia >= 0.01
      InfoGrande( "Falta aplicar " + AllTrim( Transform( nDiferencia, "999,999,999.99" ) ) + ;
               " del importe recibido." + CRLF + CRLF + ;
               "Recibido: " + AllTrim( Transform( nRecibido, "999,999,999.99" ) ) + CRLF + ;
               "Aplicado: " + AllTrim( Transform( nAplicado, "999,999,999.99" ) ) + CRLF + CRLF + ;
               "Si el importe recibido es mayor que el saldo de los documentos, " + ;
               "capture solo lo que se aplica.", "Abono de cliente" )
      RETURN .F.
   ENDIF

   IF nDiferencia <= -0.01
      InfoGrande( "Lo aplicado excede el importe recibido por " + ;
               AllTrim( Transform( -nDiferencia, "999,999,999.99" ) ) + "." + CRLF + CRLF + ;
               "Recibido: " + AllTrim( Transform( nRecibido, "999,999,999.99" ) ) + CRLF + ;
               "Aplicado: " + AllTrim( Transform( nAplicado, "999,999,999.99" ) ), "Abono de cliente" )
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD AplicarAbono() CLASS TFormAbonosCxC

   LOCAL nRecibido
   LOCAL nAplicado := 0
   LOCAL nDiferencia
   LOCAL nIdPago
   LOCAL nParcialidad
   LOCAL nSaldoActual
   LOCAL nNuevoSaldo
   LOCAL nAplicar
   LOCAL nProcesadas := 0
   LOCAL nEsperadas := 0

   LOCAL aRegistro
   LOCAL aCargo
   LOCAL hCargo

   LOCAL cSQL
   LOCAL cSQLQuery
   LOCAL cFolio := ""
   LOCAL aSaldo
   LOCAL nDispSaldo
   LOCAL nIdAbono
   LOCAL cClaveMovimiento
   LOCAL cConcepto
   LOCAL cNuevoEstatus
   LOCAL cPasoError := ""
   LOCAL cDocumento
   LOCAL hDocumentos := {=>}

   SesionBDLatin1()   // tras una reconexion automatica la sesion ya no es latin1

   // ------------------------------------------------------------
   // Importe recibido
   // ------------------------------------------------------------
   nRecibido := ::oED_ImporteRecibido:Value

   IF ValType( nRecibido ) != "N" .OR. nRecibido <= 0
      InfoGrande( "Capture el importe recibido." )
      RETURN .F.
   ENDIF

   // ------------------------------------------------------------
   // Calcular nuevamente el importe aplicado desde el TMemDataSet
   // ------------------------------------------------------------
   FOR EACH aRegistro IN ::oMemDetalleAbonos:aData

      IF ValType( aRegistro[ 11 ] ) == "N" .AND. aRegistro[ 11 ] > 0

         nAplicado += aRegistro[ 11 ]
         nEsperadas++

      ENDIF

   NEXT

   IF nAplicado <= 0
      InfoGrande( "No se ha aplicado el abono a ningún documento." )
      RETURN .F.
   ENDIF

   nRecibido  := Round( nRecibido, 2 )
   nAplicado := Round( nAplicado, 2 )
   nDiferencia := Round( nRecibido - nAplicado, 2 )

   // La diferencia solo puede ser el saldo a favor que se acepto en ValidarAbono.
   // Con saldo a favor la diferencia sigue disponible (no puede ser negativa).
   IF IIF( ::nIdSaldoFavor > 0, nDiferencia <= -0.01, Abs( nDiferencia - ::nSaldoFavor ) >= 0.01 )
      InfoGrande( "El importe recibido debe quedar aplicado completamente." )
      RETURN .F.
   ENDIF

   IF Empty( ::oED_FormaDePago:Value )
      InfoGrande( "Capture la forma de pago." )
      RETURN .F.
   ENDIF

   // ============================================================
   // A PARTIR DE AQUÍ TODO ES UNA SOLA TRANSACCIÓN
   // ============================================================
   // No permitir dos aplicaciones al mismo documento en un solo pago.
   // La clave incluye el folio completo, conservando ceros iniciales.
   FOR EACH aRegistro IN ::oMemDetalleAbonos:aData
      IF ValType( aRegistro[ 11 ] ) == "N" .AND. aRegistro[ 11 ] > 0
         cDocumento := AllTrim( aRegistro[ 3 ] )
         IF Empty( cDocumento ) .OR. HB_HHasKey( hDocumentos, cDocumento )
            AvisoGrande( "Existe un folio vacío o duplicado en las aplicaciones: " + ;
                     cDocumento, "Abono no registrado" )
            RETURN .F.
         ENDIF
         hDocumentos[ cDocumento ] := .T.
      ENDIF
   NEXT

   AppData:oMySQLMain:BeginTrans()

   BEGIN SEQUENCE

      // ---------------------------------------------------------
      // 0. Saldo a favor que se aplica: bloquearlo y revisar que
      //    siga activo y alcance (otro usuario lo pudo aplicar).
      // ---------------------------------------------------------
      IF ::nIdSaldoFavor > 0
         aSaldo := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT disponible, estatus FROM cxc_saldo_favor " + ;
            "WHERE id_empresa = ? AND id_saldo = ? AND id_cliente = ? FOR UPDATE", ;
            AppData:cIDCompany, ::nIdSaldoFavor, ::oNE_ClaveCliente:Value ) )
         IF ! HB_ISARRAY( aSaldo ) .OR. Len( aSaldo ) != 1 .OR. ;
            !( AllTrim( hb_ValToStr( aSaldo[ 1 ][ "estatus" ] ) ) == "ACTIVO" )
            cPasoError := "El saldo a favor " + HB_NToS( ::nIdSaldoFavor ) + " ya no está activo."
            BREAK
         ENDIF
         nDispSaldo := Round( Val( hb_ValToStr( aSaldo[ 1 ][ "disponible" ] ) ), 2 )
         IF Round( nAplicado - nDispSaldo, 2 ) >= 0.01
            cPasoError := "El saldo a favor disponible ahora es " + ;
                          AllTrim( Transform( nDispSaldo, "999,999,999.99" ) ) + ;
                          " (otro usuario lo pudo aplicar). Cierre y vuelva a abrir."
            BREAK
         ENDIF
      ENDIF

      // ---------------------------------------------------------
      // 1. Registrar cabecera del pago
      // ---------------------------------------------------------
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "INSERT INTO mov_clientes_pagos " + ;
         "( id_empresa, id_cliente, rfc_cliente, nombre_cliente, " + ;
         "fecha_pago, importe_pago, forma_pago, referencia, estatus ) " + ;
         "VALUES ( ?, ?, ?, ?, ?, ?, ?, ?, ? )", ;
         AppData:cIDCompany, ;
         ::oNE_ClaveCliente:Value, ;
         ::oNE_RFC:Value, ;
         ::oLB_NombreCliente:cText, ;
         ::oED_FechaPago:Value, ;
         nAplicado, ;   // sin el saldo a favor: el pago es lo aplicado (abonos y REP)
         ::oED_FormaDePago:Value, ;
         ::oED_CondicionPago:Value, ;
         "PENDIENTE" )

      IF ! AppData:oMySQLMain:Execute( cSQL )
         cPasoError := "No fue posible registrar la cabecera del pago." + ;
                       CRLF + AppData:oMySQLMain:cLastError
         BREAK
      ENDIF

      // ---------------------------------------------------------
      // 2. Obtener id_pago
      // ---------------------------------------------------------
      nIdPago := AppData:oMySQLMain:QueryValue( ;
                           "SELECT LAST_INSERT_ID()" )

      IF nIdPago == NIL .OR. nIdPago <= 0
         cPasoError := "No fue posible obtener el identificador del pago."
         BREAK
      ENDIF

      // ---------------------------------------------------------
      // 3. Recorrer las aplicaciones del TMemDataSet
      // ---------------------------------------------------------
      FOR EACH aRegistro IN ::oMemDetalleAbonos:aData

         nAplicar := aRegistro[ 11 ]

         IF nAplicar != NIL .AND. nAplicar > 0

            // IMPORTANTE:
            // folio_factura se conserva exactamente como viene.
            // Ejemplo: "00028578"
            cFolio := aRegistro[ 3 ]

            // ----------------------------------------------------
            // Volver a consultar el CARGO real en MariaDB.
            //
            // Esto evita trabajar con un saldo que pudo cambiar
            // desde que se abrió la ventana.
            // ----------------------------------------------------
            cSQLQuery := ;
               "SELECT id_fila, id_cliente, rfc_cliente, " + ;
               "nombre_cliente, folio_factura, uuid, " + ;
               "fecha_factura, forma_pago, dias_credito, " + ;
               "id_vendedor, fecha_vencimiento, saldo_documento, " + ;
               "origen " + ;
               "FROM mov_clientes_detalle " + ;
               "WHERE id_fila = ? " + ;
               "AND id_empresa = ? " + ;
               "AND id_cliente = ? " + ;
               "AND tipo_movimiento = 'CARGO' " + ;
               "FOR UPDATE"

            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
                        cSQLQuery, ;
                        aRegistro[ 1 ], ;
                        AppData:cIDCompany, ;
                        ::oNE_ClaveCliente:Value )

            aCargo := AppData:oMySQLMain:QueryArrayHash( cSQL )

            IF Len( aCargo ) != 1
               cPasoError := ;
                  "No se encontró un único CARGO para la factura " + ;
                  cFolio + "."
               BREAK
            ENDIF

            hCargo := aCargo[ 1 ]

            nSaldoActual := hCargo[ "saldo_documento" ]

            // ----------------------------------------------------
            // Validar contra el saldo REAL de MariaDB
            // ----------------------------------------------------
            IF nAplicar > nSaldoActual

               cPasoError := ;
                  "El importe a aplicar supera el saldo actual " + ;
                  "de la factura " + cFolio + "."

               BREAK

            ENDIF

            // ----------------------------------------------------
            // Nuevo saldo
            // ----------------------------------------------------
            nNuevoSaldo := nSaldoActual - nAplicar

            IF Abs( nNuevoSaldo ) < 0.01
               nNuevoSaldo := 0
            ENDIF

            IF nNuevoSaldo == 0
               cNuevoEstatus := "LIQUIDADA"
            ELSE
               cNuevoEstatus := "PARCIAL"
            ENDIF

            // ----------------------------------------------------
            // 4. Calcular número de parcialidad
            // ----------------------------------------------------
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT COALESCE(MAX(num_parcialidad),0) + 1 " + ;
               "FROM mov_clientes_detalle " + ;
               "WHERE id_empresa = ? " + ;
               "AND id_fila_relacionada = ? " + ;
               "AND tipo_movimiento = 'ABONO' " + ;
               "AND COALESCE(estatus,'') <> 'CANCELADO'", ;
               AppData:cIDCompany, ;
               hCargo[ "id_fila" ] )

            nParcialidad := AppData:oMySQLMain:QueryValue( cSQL )

            IF nParcialidad == NIL .OR. nParcialidad <= 0

               cPasoError := ;
                  "No se pudo calcular la parcialidad de la factura " + ;
                  cFolio + "."

               BREAK

            ENDIF

            // ----------------------------------------------------
            // 5. Clave única del movimiento
            // ----------------------------------------------------
            cClaveMovimiento := ;
               "ABONO|" + HB_NToS( nIdPago ) + "|" + ;
               HB_NToS( hCargo[ "id_fila" ] )

            // Concepto segun el origen del CARGO
            IF AllTrim( HB_HGetDef( hCargo, "origen", "" ) ) == "REMISION"
               cConcepto := "ABONO A REMISION " + hCargo[ "folio_factura" ]
            ELSE
               cConcepto := "ABONO A FACTURA " + hCargo[ "folio_factura" ]
            ENDIF

            // ----------------------------------------------------
            // 6. Insertar movimiento ABONO
            // ----------------------------------------------------
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "INSERT INTO mov_clientes_detalle " + ;
               "( clave_movimiento, id_empresa, id_cliente, " + ;
               "rfc_cliente, nombre_cliente, folio_factura, uuid, " + ;
               "fecha_factura, forma_pago, dias_credito, id_vendedor, " + ;
               "fecha_movimiento, tipo_movimiento, origen, concepto, " + ;
               "fecha_vencimiento, importe_cargo, importe_abono, " + ;
               "saldo_documento, id_fila_relacionada, uuid_relacionado, " + ;
               "id_pago, num_parcialidad, estatus, " + ;
               "subtotal, descuento, iva, total ) " + ;
               "VALUES ( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, " + ;
               "?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ? )", ;
               cClaveMovimiento, ;
               AppData:cIDCompany, ;
               hCargo[ "id_cliente" ], ;
               hCargo[ "rfc_cliente" ], ;
               hCargo[ "nombre_cliente" ], ;
               hCargo[ "folio_factura" ], ;
               hCargo[ "uuid" ], ;
               hCargo[ "fecha_factura" ], ;
               ::oED_FormaDePago:Value, ;
               hCargo[ "dias_credito" ], ;
               hCargo[ "id_vendedor" ], ;
               ::oED_FechaPago:Value, ;
               "ABONO", ;
               "PAGO", ;
               cConcepto, ;
               hCargo[ "fecha_vencimiento" ], ;
               0, ;
               nAplicar, ;
               nNuevoSaldo, ;
               hCargo[ "id_fila" ], ;
               hCargo[ "uuid" ], ;
               nIdPago, ;
               nParcialidad, ;
               cNuevoEstatus, ;
               0, ;
               0, ;
               0, ;
               0 )

            IF ! AppData:oMySQLMain:Execute( cSQL )

               cPasoError := ;
                  "Falló el registro del ABONO de la factura " + ;
                  cFolio + CRLF + ;
                  AppData:oMySQLMain:cLastError

               BREAK

            ENDIF

            // ----------------------------------------------------
            // 6b. Saldo a favor: la aplicacion a este documento,
            //     con el abono que se acaba de insertar.
            // ----------------------------------------------------
            IF ::nIdSaldoFavor > 0

               nIdAbono := AppData:oMySQLMain:QueryValue( "SELECT LAST_INSERT_ID()" )

               cSQL := AppData:oMySQLMain:BuildSQLSt( ;
                  "INSERT INTO cxc_saldo_favor_aplicacion " + ;
                  "( id_empresa, id_saldo, id_fila_cargo, folio_documento, importe, " + ;
                  "fecha, id_abono, estatus, aplicado_por, fecha_alta ) " + ;
                  "VALUES ( ?, ?, ?, ?, ?, CURDATE(), ?, 'ACTIVO', ?, NOW() )", ;
                  AppData:cIDCompany, ;
                  ::nIdSaldoFavor, ;
                  hCargo[ "id_fila" ], ;
                  hCargo[ "folio_factura" ], ;
                  nAplicar, ;
                  nIdAbono, ;
                  Abo_UsuarioActual() )

               IF ! AppData:oMySQLMain:Execute( cSQL )
                  cPasoError := "No fue posible registrar la aplicación del saldo a favor a " + ;
                                cFolio + "." + CRLF + AppData:oMySQLMain:cLastError
                  BREAK
               ENDIF

            ENDIF

            // ----------------------------------------------------
            // 7. Actualizar el CARGO original
            // ----------------------------------------------------
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET " + ;
               "saldo_documento = ?, " + ;
               "estatus = ? " + ;
               "WHERE id_fila = ? " + ;
               "AND id_empresa = ? " + ;
               "AND id_cliente = ? " + ;
               "AND tipo_movimiento = 'CARGO' " + ;
               "AND saldo_documento >= ?", ;
               nNuevoSaldo, ;
               cNuevoEstatus, ;
               hCargo[ "id_fila" ], ;
               AppData:cIDCompany, ;
               ::oNE_ClaveCliente:Value, ;
               nAplicar )

            IF ! AppData:oMySQLMain:Execute( cSQL )

               cPasoError := ;
                  "Falló la actualización del CARGO de la factura " + ;
                  cFolio + CRLF + ;
                  AppData:oMySQLMain:cLastError

               BREAK

            ENDIF

            IF AppData:oMySQLMain:nAffectedRows != 1

               cPasoError := ;
                  "La actualización de la factura " + cFolio + ;
                  " modificó " + ;
                  AllTrim( Str( AppData:oMySQLMain:nAffectedRows ) ) + ;
                  " registros."

               BREAK

            ENDIF

            nProcesadas++

         ENDIF

      NEXT

      // ---------------------------------------------------------
      // 8. Deben haberse procesado TODAS las aplicaciones
      // ---------------------------------------------------------
      IF nProcesadas != nEsperadas

         IF Empty( cPasoError )
            cPasoError := ;
               "No se procesaron todas las aplicaciones del pago."
         ENDIF

         BREAK

      ENDIF

      // ---------------------------------------------------------
      // Aquí incorporaremos inmediatamente la actualización
      // de mov_clientes_maestro.
      // ---------------------------------------------------------

      // ---------------------------------------------------------
      // 9. Todo correcto
      // ---------------------------------------------------------

      // ---------------------------------------------------------
      // 8b. Saldo a favor aplicado: restar lo aplicado. estatus va
      //     primero porque MariaDB usa el valor ya cambiado en las
      //     asignaciones siguientes.
      // ---------------------------------------------------------
      IF ::nIdSaldoFavor > 0
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "UPDATE cxc_saldo_favor SET " + ;
            "estatus = IF( ROUND( disponible - ?, 2 ) < 0.01, 'APLICADO', 'ACTIVO' ), " + ;
            "disponible = ROUND( disponible - ?, 2 ) " + ;
            "WHERE id_empresa = ? AND id_saldo = ? AND estatus = 'ACTIVO' " + ;
            "AND ROUND( disponible - ?, 2 ) > -0.01", ;
            nAplicado, nAplicado, AppData:cIDCompany, ::nIdSaldoFavor, nAplicado )
         IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 1
            cPasoError := "No fue posible descontar lo aplicado del saldo a favor." + ;
                          CRLF + AppData:oMySQLMain:cLastError
            BREAK
         ENDIF
      ENDIF

      // ---------------------------------------------------------
      // 9a. Excedente del deposito: saldo a favor del cliente. No
      // entra en el pago (importe_pago = aplicado) ni en el REP.
      // ---------------------------------------------------------
      IF ::nSaldoFavor > 0
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "INSERT INTO cxc_saldo_favor " + ;
            "( id_empresa, id_cliente, rfc_cliente, nombre_cliente, fecha, origen, " + ;
            "id_pago, forma_pago, referencia, importe, disponible, estatus, " + ;
            "observacion, capturado_por, fecha_alta ) " + ;
            "VALUES ( ?, ?, ?, ?, ?, 'PAGO_EXCEDENTE', ?, ?, ?, ?, ?, 'ACTIVO', ?, ?, NOW() )", ;
            AppData:cIDCompany, ;
            ::oNE_ClaveCliente:Value, ;
            ::oNE_RFC:Value, ;
            Left( AllTrim( ::oLB_NombreCliente:cText ), 250 ), ;
            ::oED_FechaPago:Value, ;
            nIdPago, ;
            ::oED_FormaDePago:Value, ;
            IIF( HB_ISCHAR( ::oED_CondicionPago:Value ), Left( AllTrim( ::oED_CondicionPago:Value ), 100 ), "" ), ;
            ::nSaldoFavor, ;
            ::nSaldoFavor, ;
            "Excedente del pago CxC " + HB_NToS( nIdPago ), ;
            Abo_UsuarioActual() )

         IF ! AppData:oMySQLMain:Execute( cSQL )
            cPasoError := "No fue posible registrar el saldo a favor del cliente." + ;
                          CRLF + AppData:oMySQLMain:cLastError
            BREAK
         ENDIF
      ENDIF

      IF ! ::ActualizarMaestroCxC()

         cPasoError := ;
            "No fue posible actualizar el maestro de cuentas por cobrar."

         BREAK

      ENDIF

      AppData:oMySQLMain:CommitTrans()

   RECOVER

      AppData:oMySQLMain:RollBackTrans()

      AvisoGrande( ;
         "No fue posible registrar el abono." + CRLF + CRLF + ;
         "Factura: " + cFolio + CRLF + ;
         "Aplicaciones procesadas: " + ;
         AllTrim( Str( nProcesadas ) ) + CRLF + CRLF + ;
         cPasoError + CRLF + CRLF + ;
         "No se realizó ningún cambio.", ;
         "Error al registrar abono" )

      RETURN .F.

   END SEQUENCE

   // Resultado: se muestra al final, con lo del complemento si lo hay.
   ::aResHecho := { { "Cliente", AllTrim( hb_ValToStr( ::oNE_ClaveCliente:Value ) ) + " " + ;
                                 AllTrim( ::oLB_NombreCliente:cText ), "V" }, ;
                    { "Pago CxC No.", AllTrim( Str( nIdPago ) ), "V" }, ;
                    { "Fecha del pago", ::oED_FechaPago:Value, "V" }, "" }
   FOR EACH aRegistro IN ::oMemDetalleAbonos:aData
      IF ValType( aRegistro[ 11 ] ) == "N" .AND. aRegistro[ 11 ] > 0
         AAdd( ::aResHecho, { Abo_TextoDocumento( aRegistro ), aRegistro[ 11 ] } )
      ENDIF
   NEXT
   IF ::nSaldoFavor > 0
      AAdd( ::aResHecho, { "Aplicado a documentos", nAplicado } )
      AAdd( ::aResHecho, { "Saldo a favor del cliente", ::nSaldoFavor } )
      AAdd( ::aResHecho, { "Total recibido", nRecibido, .T. } )
   ELSEIF ::nIdSaldoFavor > 0
      AAdd( ::aResHecho, { "Aplicado del saldo a favor", nAplicado, .T. } )
      AAdd( ::aResHecho, { "Saldo a favor que sigue disponible", Round( nRecibido - nAplicado, 2 ) } )
   ELSE
      AAdd( ::aResHecho, { "Abono aplicado", nRecibido, .T. } )
   ENDIF
   ::aResPendiente := {}

   ::nIdPagoGrabado := nIdPago

RETURN .T.

//------------------------------------------------------------------------------
METHOD ActualizarMaestroCxC() CLASS TFormAbonosCxC

   // El calculo del maestro CxC esta centralizado en ModCxCUtilidades.prg.
   // Los CARGOS y ABONOS con estatus CANCELADO no suman.

RETURN ActualizarMaestroCxC( ::oNE_ClaveCliente:Value )

//------------------------------------------------------------------------------
METHOD ED_ImporteRecibidoExit( oSender, oNextCtl ) CLASS TFormAbonosCxC

   IF Empty(::oED_FormaDePago:Value)
      AvisoGrande("Es necesario que capture la forma de pago" )
      ::oED_FormaDePago:SetFocus(.T.)
      RETURN .F.
   ENDIF

   // Una sola factura: Aplicar = MIN( recibido, saldo ), sin marcar
   // "Distribuir automaticamente".
   IF Len( ::oMemDetalleAbonos:aData ) == 1
      ::DistribuirAbono()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CargarDocumentosAbonos() CLASS TFormAbonosCxC

   LOCAL oSQL := ::oSQLDetalleAbonos
   LOCAL oMem := ::oMemDetalleAbonos

   // ------------------------------------------------------------
   // Verificar que ambos datasets estén abiertos.
   // ------------------------------------------------------------
   IF ! oSQL:lOpen .OR. ! oMem:lOpen
      RETURN .F.
   ENDIF

   // ------------------------------------------------------------
   // Sin documentos pendientes no hay nada que transferir.
   // ------------------------------------------------------------
   IF oSQL:RecCount() == 0
      RETURN .T.
   ENDIF

   oSQL:GoTop()

   DO WHILE ! oSQL:Eof()

      // ---------------------------------------------------------
      // Agregar documento al dataset en memoria.
      // ---------------------------------------------------------
      oMem:Append()

      oMem:id_fila           := oSQL:id_fila
      oMem:clave_movimiento  := oSQL:clave_movimiento
      oMem:folio_factura     := oSQL:folio_factura
      oMem:uuid              := oSQL:uuid
      oMem:fecha_factura     := oSQL:fecha_factura
      oMem:fecha_vencimiento := oSQL:fecha_vencimiento
      oMem:importe_cargo     := oSQL:importe_cargo
      oMem:importe_abono     := oSQL:importe_abono
      oMem:saldo_documento   := oSQL:saldo_documento
      oMem:estatus           := oSQL:estatus

      // El usuario indicará cuánto aplicar a este documento.
      oMem:aplicar := 0

      oMem:UpDate()

      oSQL:Skip()

   ENDDO

   // ------------------------------------------------------------
   // Posicionar en el primer documento.
   // ------------------------------------------------------------
   IF oMem:RecCount() > 0
      oMem:GoTop()
   ENDIF

   ::oBrwDetallePagos:Redraw()

RETURN .T.

//------------------------------------------------------------------------------

//------------------------------------------------------------------------------
// Solo desde SIA (lDesdeSIA) y si en la confirmacion se eligio el boton
// "Generar y timbrar el complemento": genera el complemento del pago recien
// grabado sin preguntar ni avisar (lo dice la ventana de resultado). Deja
// cFolioComplemento y lTimbrarAhora para que SIA lo timbre y muestre el
// resultado con ResultadoAbonoCxC().
//------------------------------------------------------------------------------
METHOD OfrecerComplemento() CLASS TFormAbonosCxC

   LOCAL cFolio := "", lTransaccion := .F., lGenerado := .F.
   LOCAL oError, cDetalle := ""

   ::cFolioComplemento := ""
   ::lTimbrarAhora     := .F.

   IF ValType( ::nIdPagoGrabado ) != "N" .OR. ::nIdPagoGrabado <= 0
      RETURN NIL
   ENDIF

   // Licencia de CxC primero, antes de cualquier otra pantalla.
   IF ! CxCOperacionPermitida()
      AAdd( ::aResPendiente, "No se generó el complemento de pago." )
      AAdd( ::aResPendiente, "El pago queda en Pagos sin complemento: genere y timbre el " + ;
                             "complemento antes del día 5 del mes siguiente." )
      RETURN NIL
   ENDIF

   Wait_On( "Generando complemento de pago... un momento, por favor" )

   TRY
      lGenerado := GenerarComplementoPagoCxC( { ::nIdPagoGrabado }, @lTransaccion, @cFolio, .T. )
   CATCH oError
      IF lTransaccion
         AppData:oMySQLMain:RollBackTrans()
         lTransaccion := .F.
      ENDIF

      IF ValType( oError ) == "O"
         cDetalle := oError:Description + " " + hb_ValToStr( oError:Operation )
      ELSE
         cDetalle := hb_ValToStr( oError )
      ENDIF
      lGenerado := .F.
   END TRY

   Wait_Off()

   IF ValType( lGenerado ) != "L" .OR. ! lGenerado .OR. Empty( cFolio )
      AAdd( ::aResPendiente, "NO se generó el complemento de pago" + ;
                             IIF( Empty( cDetalle ), ".", ": " + AllTrim( cDetalle ) ) )
      AAdd( ::aResPendiente, "El pago queda en Pagos sin complemento: genere y timbre el " + ;
                             "complemento antes del día 5 del mes siguiente." )
      RETURN NIL
   ENDIF

   ::cFolioComplemento := AllTrim( cFolio )
   ::lTimbrarAhora     := .T.
   AAdd( ::aResHecho, { "Complemento de pago generado", "folio " + ::cFolioComplemento } )

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwDetallePagosKeyDown( oSender, nKey, nFlags ) CLASS TFormAbonosCxC

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( nFlags )

   IF nKey == VK_SPACE
      ::MarcarDocumento()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Barra espaciadora sobre una factura del detalle:
// - Sin marcar: se marca y recibe MIN( su saldo, lo que queda por aplicar ).
//   Se reparte en el ORDEN EN QUE SE MARCAN, no por vencimiento.
// - Ya marcada: se desmarca y su importe regresa a "por aplicar". Las marcadas
//   despues no se recalculan solas.
// "Aplicar" sigue editable a mano. Con "Distribuir automaticamente" marcado
// no se usa.
//------------------------------------------------------------------------------
METHOD MarcarDocumento() CLASS TFormAbonosCxC

   LOCAL oMem := ::oMemDetalleAbonos
   LOCAL nFila, nIdFila, nPos, nRecibido, nOtros, nRestante, nSaldo, n

   IF ! oMem:lOpen .OR. oMem:RecCount() == 0 .OR. oMem:Eof()
      RETURN Nil
   ENDIF

   IF ::oChkDistribuir:lChecked
      InfoGrande( "Desmarque la distribución automática para marcar facturas " + ;
               "con la barra espaciadora.", "Abono de cliente" )
      RETURN Nil
   ENDIF

   nFila   := oMem:RecNo()
   nIdFila := oMem:aData[ nFila, 1 ]
   nPos    := AScan( ::aMarcadas, nIdFila )

   // Sin importe recibido (o formado por la suma): se marca con todo su saldo
   // y el importe recibido es la suma de lo marcado.
   IF ::ModoSuma()
      IF nPos > 0
         hb_ADel( ::aMarcadas, nPos, .T. )
         oMem:aData[ nFila, 11 ] := 0
      ELSE
         oMem:aData[ nFila, 11 ] := Round( oMem:aData[ nFila, 9 ], 2 )
         AAdd( ::aMarcadas, nIdFila )
      ENDIF
      ::SumarRecibido()
      RETURN Nil
   ENDIF

   nRecibido := ::oED_ImporteRecibido:Value

   IF nPos > 0
      // Desmarcar: su importe regresa a "por aplicar".
      hb_ADel( ::aMarcadas, nPos, .T. )
      oMem:aData[ nFila, 11 ] := 0
   ELSE
      // Lo aplicado en las demas facturas (marcadas o capturadas a mano).
      nOtros := 0
      FOR n := 1 TO Len( oMem:aData )
         IF n != nFila .AND. oMem:aData[ n, 11 ] != NIL
            nOtros += oMem:aData[ n, 11 ]
         ENDIF
      NEXT

      nRestante := Round( nRecibido - nOtros, 2 )
      IF nRestante <= 0
         InfoGrande( "Ya no queda importe por aplicar." + CRLF + ;
                  "Desmarque una factura o corrija los importes a aplicar.", "Abono de cliente" )
         RETURN Nil
      ENDIF

      nSaldo := Round( oMem:aData[ nFila, 9 ], 2 )
      oMem:aData[ nFila, 11 ] := Min( nSaldo, nRestante )
      AAdd( ::aMarcadas, nIdFila )
   ENDIF

   ::CalcularAplicado()

RETURN Nil

//------------------------------------------------------------------------------
// Confirmacion unica de Registrar abono (ConfirmarAccion): cliente, fecha,
// forma de pago, cada documento con lo que se le aplica y el total. Si alguna
// factura es PPD y Abonos se abrio desde SIA, hay dos botones: "Aplicar y
// timbrar" y "Solo registrar el abono" (lGenerar, por referencia), con un aviso de
// que el complemento se timbra de inmediato. Enter = Regresar.
//------------------------------------------------------------------------------
METHOD ConfirmarAbono( lGenerar ) CLASS TFormAbonosCxC

   LOCAL aLineas, aRegistro, nRecibido, xPPD, cTitulo
   LOCAL lSuma, nOpcion, nAplicadoSF

   nRecibido      := Round( ::oED_ImporteRecibido:Value, 2 )
   lSuma          := ::lRecibidoSuma .AND. nRecibido == Abo_TotalAplicado( ::oMemDetalleAbonos:aData )
   ::nFacturasPPD := 0

   // El importe salio de sumar lo marcado: se pide escribir el del deposito
   // para confirmar que coincide (no aplica al usar saldo a favor).
   IF lSuma .AND. ::nIdSaldoFavor == 0 .AND. ! Abo_ConfirmarDeposito( nRecibido )
      RETURN .F.
   ENDIF

   aLineas := { { "Cliente", AllTrim( hb_ValToStr( ::oNE_ClaveCliente:Value ) ) + " " + ;
                             AllTrim( ::oLB_NombreCliente:cText ), "V" }, ;
                { "Fecha del pago", ::oED_FechaPago:Value, "V" }, ;
                { "Forma de pago", AllTrim( hb_ValToStr( ::oED_FormaDePago:Value ) ) + " " + ;
                                   AllTrim( hb_ValToStr( ::oNE_FormaDePago:Value ) ), "V" } }
   IF HB_ISCHAR( ::oED_CondicionPago:Value ) .AND. ! Empty( ::oED_CondicionPago:Value )
      AAdd( aLineas, { "Referencia", AllTrim( ::oED_CondicionPago:Value ) } )
   ENDIF
   AAdd( aLineas, "" )

   FOR EACH aRegistro IN ::oMemDetalleAbonos:aData
      IF ValType( aRegistro[ 11 ] ) == "N" .AND. aRegistro[ 11 ] > 0
         AAdd( aLineas, { Abo_TextoDocumento( aRegistro ), aRegistro[ 11 ] } )
         IF HB_ISCHAR( aRegistro[ 4 ] ) .AND. ! Empty( aRegistro[ 4 ] )
            xPPD := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT COUNT(*) FROM facturas_historico " + ;
               "WHERE id_empresa = ? AND uuid = ? " + ;
               "  AND UPPER(COALESCE(metodo_pago,'')) LIKE 'PPD%' " + ;
               "  AND COALESCE(estatus,'') NOT IN ('X','C')", ;
               AppData:cIdCompany, AllTrim( aRegistro[ 4 ] ) ) )
            IF Val( hb_ValToStr( xPPD ) ) > 0
               ::nFacturasPPD++
            ENDIF
         ENDIF
      ENDIF
   NEXT
   IF ::nSaldoFavor > 0
      AAdd( aLineas, { "Saldo a favor del cliente", ::nSaldoFavor } )
      AAdd( aLineas, { "Total recibido", nRecibido, .T. } )
   ELSEIF ::nIdSaldoFavor > 0
      nAplicadoSF := Abo_TotalAplicado( ::oMemDetalleAbonos:aData )
      AAdd( aLineas, { "Total aplicado del saldo a favor", nAplicadoSF, .T. } )
      AAdd( aLineas, { "Sigue disponible", Round( nRecibido - nAplicadoSF, 2 ) } )
      AAdd( aLineas, "" )
      AAdd( aLineas, "El pago se registra con la fecha, forma de pago y referencia del depósito " + ;
                     "original; su complemento (REP) se genera como el de cualquier pago." )
   ELSE
      AAdd( aLineas, { "Total del abono", nRecibido, .T. } )
   ENDIF
   IF lSuma
      AAdd( aLineas, "" )
      AAdd( aLineas, "El importe recibido es la suma de los documentos marcados. " + ;
                     "Verifique que sea lo que llegó en el depósito o la transferencia." )
   ENDIF

   lGenerar := .F.
   cTitulo  := "Aplicar abono de " + AllTrim( Transform( nRecibido, "999,999,999.99" ) )
   IF ::nIdSaldoFavor > 0
      cTitulo := "Aplicar saldo a favor: " + AllTrim( Transform( nAplicadoSF, "999,999,999.99" ) )
   ENDIF

   IF ::lDesdeSIA .AND. ::nFacturasPPD > 0
      AAdd( aLineas, "" )
      AAdd( aLineas, { "APLICAR Y TIMBRAR: el complemento de pago se timbra DE INMEDIATO, " + ;
                       "sin otra pregunta.", NIL, "A" } )
      IF PacEsPruebas()
         AAdd( aLineas, "AMBIENTE DE PRUEBAS del PAC: no tiene validez fiscal." )
      ELSE
         AAdd( aLineas, "Si el pago está mal, hay que cancelar el complemento ante el SAT." )
      ENDIF
      AAdd( aLineas, "" )
      AAdd( aLineas, { "SOLO REGISTRAR EL ABONO: no se crea ningún complemento ni factura.", NIL, "A" } )
      AAdd( aLineas, "El pago queda en Cobranza PPD, en Pagos sin complemento, para generar y " + ;
                     "timbrar su complemento después." )
      nOpcion  := ElegirAccion( cTitulo, aLineas, "Aplicar y timbrar", "Solo registrar el abono", "Regresar", lSuma )
      lGenerar := ( nOpcion == 1 )
      RETURN nOpcion > 0
   ENDIF

RETURN ConfirmarAccion( cTitulo, aLineas, "Aplicar abono", "Regresar", lSuma )

//------------------------------------------------------------------------------
// .T. si lo marcado o capturado en Aplicar debe formar el importe recibido:
// no hay importe, o el que hay salio de la suma y nadie lo cambio a mano.
//------------------------------------------------------------------------------
METHOD ModoSuma() CLASS TFormAbonosCxC

   LOCAL nRecibido := ::oED_ImporteRecibido:Value

   IF ValType( nRecibido ) != "N" .OR. Round( nRecibido, 2 ) <= 0
      RETURN .T.
   ENDIF

RETURN ::lRecibidoSuma .AND. Round( nRecibido, 2 ) == Abo_TotalAplicado( ::oMemDetalleAbonos:aData )

//------------------------------------------------------------------------------
// Importe recibido = suma de la columna Aplicar.
//------------------------------------------------------------------------------
METHOD SumarRecibido() CLASS TFormAbonosCxC

   ::oED_ImporteRecibido:Value := Abo_TotalAplicado( ::oMemDetalleAbonos:aData )
   ::lRecibidoSuma := .T.
   ::CalcularAplicado()

RETURN Nil

//------------------------------------------------------------------------------
// Aplicar saldo a favor: lee el saldo ::nIdSaldoFavor y pone los datos del
// deposito original (fecha, forma de pago, referencia) y lo disponible como
// importe recibido, sin poder cambiarlos. Si no se puede aplicar, avisa y deja
// ::nSaldoFavorDisp en 0 (FormShow deshabilita Grabar).
//------------------------------------------------------------------------------
METHOD CargarSaldoFavor() CLASS TFormAbonosCxC

   LOCAL aSaldo, hSaldo, xFecha, xNombre

   ::nSaldoFavorDisp := 0

   aSaldo := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_cliente, fecha, forma_pago, referencia, disponible, estatus " + ;
      "FROM cxc_saldo_favor WHERE id_empresa = ? AND id_saldo = ?", ;
      AppData:cIDCompany, ::nIdSaldoFavor ) )

   IF ! HB_ISARRAY( aSaldo ) .OR. Len( aSaldo ) != 1
      AvisoGrande( "No se encontró el saldo a favor " + HB_NToS( ::nIdSaldoFavor ) + ".", ;
                   "Aplicar saldo a favor" )
      RETURN .F.
   ENDIF
   hSaldo := aSaldo[ 1 ]

   IF !( AllTrim( hb_ValToStr( hSaldo[ "id_cliente" ] ) ) == AllTrim( hb_ValToStr( ::oNE_ClaveCliente:Value ) ) )
      AvisoGrande( "El saldo a favor " + HB_NToS( ::nIdSaldoFavor ) + " es de otro cliente.", ;
                   "Aplicar saldo a favor" )
      RETURN .F.
   ENDIF

   IF !( AllTrim( hb_ValToStr( hSaldo[ "estatus" ] ) ) == "ACTIVO" ) .OR. ;
      Round( Val( hb_ValToStr( hSaldo[ "disponible" ] ) ), 2 ) < 0.01
      AvisoGrande( "El saldo a favor " + HB_NToS( ::nIdSaldoFavor ) + " ya no tiene importe disponible.", ;
                   "Aplicar saldo a favor" )
      RETURN .F.
   ENDIF

   ::nSaldoFavorDisp := Round( Val( hb_ValToStr( hSaldo[ "disponible" ] ) ), 2 )

   xFecha := hSaldo[ "fecha" ]
   IF HB_ISDATETIME( xFecha ) .AND. ! HB_ISDATE( xFecha )
      xFecha := hb_TToD( xFecha )
   ELSEIF HB_ISCHAR( xFecha )
      xFecha := hb_SToD( StrTran( Left( xFecha, 10 ), "-", "" ) )
   ENDIF
   IF HB_ISDATE( xFecha ) .AND. ! Empty( xFecha )
      ::oED_FechaPago:Value := xFecha
   ENDIF

   IF HB_ISCHAR( hSaldo[ "forma_pago" ] )
      ::oED_FormaDePago:Value := AllTrim( hSaldo[ "forma_pago" ] )
      xNombre := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT nombre_pago FROM cat_formaspago WHERE id_formaspago = ?", ;
         AllTrim( hSaldo[ "forma_pago" ] ) ) )
      IF HB_ISCHAR( xNombre )
         ::oNE_FormaDePago:Value := xNombre
      ENDIF
   ENDIF

   ::oED_CondicionPago:Value := IIF( HB_ISCHAR( hSaldo[ "referencia" ] ), AllTrim( hSaldo[ "referencia" ] ), "" )
   ::oED_ImporteRecibido:Value := ::nSaldoFavorDisp

   // El REP ampara el deposito original: estos datos no se cambian aqui.
   ::oED_FechaPago:lEnabled       := .F.
   ::oED_FormaDePago:lEnabled     := .F.
   ::oED_CondicionPago:lEnabled   := .F.
   ::oED_ImporteRecibido:lEnabled := .F.

RETURN .T.

//------------------------------------------------------------------------------
// .T. si la base ya tiene la tabla de saldo a favor (paso 31 de ModEstructuraBD).
// Se revisa una vez por sesion; sin la tabla, Registrar pago sigue como antes.
//------------------------------------------------------------------------------
FUNCTION SaldoFavorDisponibleBD()

   STATIC s_lHay := NIL
   LOCAL xCuenta

   IF s_lHay == NIL .OR. ! s_lHay
      xCuenta := AppData:oMySQLMain:QueryValue( ;
         "SELECT COUNT(*) FROM information_schema.tables " + ;
         "WHERE table_schema = DATABASE() AND table_name = 'cxc_saldo_favor'" )
      s_lHay := ( Val( hb_ValToStr( xCuenta ) ) > 0 )
   ENDIF

RETURN s_lHay

//------------------------------------------------------------------------------
// Usuario que registra: el del PIN de Facturas si lo hay; si no, el de Windows.
//------------------------------------------------------------------------------
STATIC FUNCTION Abo_UsuarioActual()

   LOCAL hUsu := UsuarioSesion( "FACTURAS" )

   IF HB_ISHASH( hUsu ) .AND. ! Empty( hb_HGetDef( hUsu, "usuario", "" ) )
      RETURN Left( AllTrim( hUsu[ "usuario" ] ), 30 )
   ENDIF

RETURN Left( GetEnv( "USERNAME" ), 30 )

//------------------------------------------------------------------------------
// Suma de la columna Aplicar, en centavos.
//------------------------------------------------------------------------------
STATIC FUNCTION Abo_TotalAplicado( aData )

   LOCAL nTotal := 0, aRegistro

   FOR EACH aRegistro IN aData
      IF ValType( aRegistro[ 11 ] ) == "N"
         nTotal += aRegistro[ 11 ]
      ENDIF
   NEXT

RETURN Round( nTotal, 2 )

//------------------------------------------------------------------------------
// Folio del documento y como queda: "B00044707  liquidada" o
// "B00044867  queda 1,725.55" (saldo antes del abono menos lo aplicado).
//------------------------------------------------------------------------------
STATIC FUNCTION Abo_TextoDocumento( aRegistro )

   LOCAL nQueda := 0

   IF ValType( aRegistro[ 9 ] ) == "N"
      nQueda := Round( aRegistro[ 9 ] - aRegistro[ 11 ], 2 )
   ENDIF

RETURN AllTrim( hb_ValToStr( aRegistro[ 3 ] ) ) + ;
       IIF( nQueda < 0.01, "  liquidada", "  queda " + AllTrim( Transform( nQueda, "999,999,999.99" ) ) )

//------------------------------------------------------------------------------
// Resultado de Registrar abono cuando se genero el complemento: lo llama la
// pantalla que abrio Abonos (SIA, Cobranza PPD) despues de intentar timbrarlo,
// para decir en una sola ventana si quedo timbrado.
//------------------------------------------------------------------------------
FUNCTION ResultadoAbonoCxC( aHecho, aPendiente, cFolio )

   LOCAL cUUID

   aHecho     := IIF( HB_ISARRAY( aHecho ), AClone( aHecho ), {} )
   aPendiente := IIF( HB_ISARRAY( aPendiente ), AClone( aPendiente ), {} )

   cUUID := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COALESCE(uuid,'') FROM facturas_historico " + ;
      "WHERE id_empresa = ? AND folio_factura = ? " + ;
      "ORDER BY fecha_factura DESC LIMIT 1", ;
      AppData:cIdCompany, AllTrim( cFolio ) ) )

   // Timbrado: el aviso de timbrado y el PDF ya lo dijeron; una ventana mas
   // despues de cerrar el PDF sobraba. Solo se avisa si NO quedo timbrado.
   IF HB_ISCHAR( cUUID ) .AND. ! Empty( cUUID )
      RETURN NIL
   ELSE
      AAdd( aPendiente, "El complemento " + AllTrim( cFolio ) + " NO quedó timbrado: " + ;
                        "tímbrelo desde Facturación SIA antes del día 5 del mes siguiente." )
   ENDIF

   ResultadoAccion( "Abono aplicado", aHecho, aPendiente )

RETURN NIL

//------------------------------------------------------------------------------
// Abo_ConfirmarDeposito( nSuma ) -> lOk
// Cuando el importe recibido salio de la suma de los documentos marcados, pide
// escribir el importe del deposito o transferencia. Si no coincide con la suma,
// avisa y regresa a la pantalla de abonos para corregir.
//------------------------------------------------------------------------------
STATIC FUNCTION Abo_ConfirmarDeposito( nSuma )

   LOCAL oForm, oPanel, oEdImporte, oBtnOk
   LOCAL oFont, oFontB, oFontTit, oFontImp
   LOCAL lOk, cTexto, nEscrito
   LOCAL nAncho := 560, nAlto := 300, nMargen := 24

   oFont    := TFont():Create( "Segoe UI", 11, 0, 400 )
   oFontB   := TFont():Create( "Segoe UI", 11, 0, 700 )
   oFontTit := TFont():Create( "Segoe UI", 14, 0, 700 )
   oFontImp := TFont():Create( "Segoe UI", 18, 0, 700 )

   WITH OBJECT oForm := TForm():New( Application:oMainForm )
      :SetClientSize( nAncho, nAlto )
      :cText     := "Importe del depósito"
      :lCentered := .T.
      :Create()
   END

   // Primero el importe: es el primer control con tabulador y recibe el foco.
   WITH OBJECT TLabel():New( oForm )
      :SetBounds( nMargen, 118, nAncho - 2 * nMargen, 24 )
      :cText := "Importe del depósito o transferencia:"
      :lParentFont := .F.
      :oFont := oFontB
      :Create()
   END

   WITH OBJECT oEdImporte := TEdit():New( oForm )
      :SetBounds( nMargen, 144, 260, 42 )
      :lParentFont := .F.
      :oFont := oFontImp
      :Value := ""
      :Create()
   END

   WITH OBJECT TLabel():New( oForm )
      :SetBounds( nMargen, 18, nAncho - 2 * nMargen, 30 )
      :cText := "Confirme el importe recibido"
      :lParentFont := .F.
      :oFont := oFontTit
      :nClrText := RGB( 20, 50, 100 )
      :Create()
   END

   WITH OBJECT TLabel():New( oForm )
      :SetBounds( nMargen, 54, nAncho - 2 * nMargen, 50 )
      :cText := "El importe recibido salió de sumar los documentos marcados. " + ;
                "Escriba el importe que llegó en el depósito o la transferencia, " + ;
                "tal como aparece en el banco."
      :lParentFont := .F.
      :oFont := oFont
      :nClrText := RGB( 90, 90, 90 )
      :Create()
   END

   WITH OBJECT oPanel := TPanel():New( oForm )
      :SetBounds( 0, nAlto - 64, nAncho, 64 )
      :nAlign := alBOTTOM
      :Create()
   END

   WITH OBJECT oBtnOk := TButton():New( oPanel )
      :SetBounds( nAncho - nMargen - 180, 12, 180, 40 )
      :cText := "Continuar"
      :lParentFont := .F.
      :oFont := oFontB
      :nModalResult := mrOK
      :lDefault := .T.
      :Create()
   END

   WITH OBJECT TButton():New( oPanel )
      :SetBounds( nAncho - nMargen - 180 - 16 - 140, 12, 140, 40 )
      :cText := "Regresar"
      :lParentFont := .F.
      :oFont := oFont
      :nModalResult := mrCANCEL
      :lCancel := .T.
      :Create()
   END

   // "Continuar" solo con un importe escrito.
   oBtnOk:lEnabled    := .F.
   oEdImporte:OnChange := {| o | oBtnOk:lEnabled := Abo_ImporteTexto( o:cText ) > 0 }

   oForm:ShowModal()
   lOk    := ( oForm:nModalResult == mrOK )
   cTexto := hb_ValToStr( oEdImporte:Value )
   oForm:End()

   IF ! lOk
      RETURN .F.
   ENDIF

   nEscrito := Abo_ImporteTexto( cTexto )
   IF Round( nEscrito, 2 ) != Round( nSuma, 2 )
      AvisoGrande( "EL IMPORTE ESCRITO NO COINCIDE CON LA SUMA DE LOS DOCUMENTOS MARCADOS." + CRLF + CRLF + ;
                   "Importe escrito: " + AllTrim( Transform( nEscrito, "999,999,999.99" ) ) + CRLF + ;
                   "Suma de los documentos: " + AllTrim( Transform( nSuma, "999,999,999.99" ) ) + CRLF + ;
                   "Diferencia: " + AllTrim( Transform( Round( nEscrito - nSuma, 2 ), "999,999,999.99" ) ) + CRLF + CRLF + ;
                   "Revise los documentos marcados o escriba el importe recibido en la pantalla de abonos.", ;
                   "Importe del depósito" )
      RETURN .F.
   ENDIF

RETURN .T.

// Texto escrito -> importe (acepta $, comas y espacios). 0 si no es un numero.
STATIC FUNCTION Abo_ImporteTexto( cTexto )
   LOCAL c := AllTrim( StrTran( StrTran( StrTran( hb_ValToStr( cTexto ), "$", "" ), ",", "" ), " ", "" ) )
   LOCAL nI, nPunto := 0
   IF Empty( c )
      RETURN 0
   ENDIF
   FOR nI := 1 TO Len( c )
      IF SubStr( c, nI, 1 ) == "."
         nPunto++
      ELSEIF !( SubStr( c, nI, 1 ) $ "0123456789" )
         RETURN 0
      ENDIF
   NEXT
   // Un punto como maximo y no mas de dos decimales.
   IF nPunto > 1 .OR. ( nPunto == 1 .AND. Len( c ) - At( ".", c ) > 2 )
      RETURN 0
   ENDIF
RETURN Val( c )