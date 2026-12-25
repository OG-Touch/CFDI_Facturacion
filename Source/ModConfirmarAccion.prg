/*
 * ModConfirmarAccion.prg
 * Ventanas de confirmacion y de resultado para acciones importantes (en lugar
 * de MsgYesNo / MsgInfo, que los usuarios aceptan sin leer).
 *
 * ConfirmarAccion( cTitulo, aLineas, cTextoOk, cTextoCancelar, lIrreversible,
 *                  cOpcion, @lOpcion ) -> lOk
 *   - Letra grande, titulo en negritas, lineas de detalle.
 *   - Botones con el verbo de la accion ("Aplicar abono", "Regresar").
 *   - lIrreversible: el boton de la accion NO es el de Enter (Enter = Regresar)
 *     y se habilita despues de 1 segundo.
 *   - cOpcion: casilla opcional (p. ej. "Timbrar el complemento al terminar");
 *     su valor inicial y final va en lOpcion (por referencia).
 *
 * ElegirAccion( cTitulo, aLineas, cTexto1, cTexto2, cTextoCancelar, lIrreversible ) -> nOpcion
 *   - Dos acciones, cada una con su boton: 1 = cTexto1, 2 = cTexto2, 0 = regresar.
 *   - Enter = regresar: hay que elegir la accion a proposito.
 *
 * ResultadoAccion( cTitulo, aHecho, aPendiente ) -> NIL
 *   - Que se hizo y que quedo pendiente, con un solo boton "Aceptar".
 *
 * AvisoGrande( xTexto, cTitulo )      -> NIL   (en lugar de MsgStop / MsgAlert)
 * InfoGrande( xTexto, cTitulo )       -> NIL   (en lugar de MsgInfo)
 * PreguntaGrande( xTexto, cTitulo, cSi, cNo, lEnterNo ) -> lSi  (MsgYesNo / MsgNoYes)
 *   - Mismo texto que los Msg*: los CRLF separan renglones; titulo grande.
 *   - lEnterNo: Enter = No (como MsgNoYes).
 * PreguntaGrandeNo( xTexto, cTitulo ) -> lSi   (en lugar de MsgNoYes: Enter = No)
 *
 * Formato de aLineas / aHecho / aPendiente (cada elemento):
 *   "texto"                       renglon de texto (se parte si es largo)
 *   ""                            renglon en blanco
 *   { "Etiqueta", xValor }        etiqueta a la izquierda y valor a la derecha
 *                                 (numero -> 999,999,999.99; fecha -> dd/mm/aaaa)
 *   { "Etiqueta", xValor, .T. }   igual, en negritas (totales)
 *   { "Etiqueta", xValor, "V" }  solo el valor en negritas (cliente, fecha...)
 *   { "texto", NIL, "A" }        aviso: texto en negritas rojas
 *   La columna de etiquetas se ajusta a la etiqueta mas larga, para dejarle
 *   mas espacio al valor (nombres largos de clientes).
 *
 * Las validaciones van ANTES de llamar a ConfirmarAccion.
 */
#include "Xailer.ch"

#define CONF_ANCHO      760
#define CONF_MARGEN     24
#define CONF_RENGLON    27
#define CONF_CARACTERES 62

STATIC s_lPreguntarPDF := .F.   // ResultadoTimbradoCFDI: ofrecer "Ver PDF"
STATIC s_lVerPDF       := .T.   // lo que contesto el usuario

//------------------------------------------------------------------------------
FUNCTION ConfirmarAccion( cTitulo, aLineas, cTextoOk, cTextoCancelar, lIrreversible, cOpcion, lOpcion )

   LOCAL lOk

   DEFAULT cTextoOk       TO "Aceptar"
   DEFAULT cTextoCancelar TO "Regresar"
   DEFAULT lIrreversible  TO .F.
   DEFAULT lOpcion        TO .F.

   lOk := ConfVentana( cTitulo, aLineas, NIL, cTextoOk, cTextoCancelar, lIrreversible, cOpcion, @lOpcion )

   RETURN lOk

//------------------------------------------------------------------------------
FUNCTION ElegirAccion( cTitulo, aLineas, cTexto1, cTexto2, cTextoCancelar, lIrreversible )

   LOCAL nBoton := 0

   DEFAULT cTextoCancelar TO "Regresar"
   DEFAULT lIrreversible  TO .F.

   ConfVentana( cTitulo, aLineas, NIL, cTexto1, cTextoCancelar, lIrreversible, NIL, NIL, NIL, .T., ;
                cTexto2, @nBoton )

   RETURN nBoton

//------------------------------------------------------------------------------
FUNCTION ResultadoAccion( cTitulo, aHecho, aPendiente )

   LOCAL aLineas := {}

   IF HB_ISARRAY( aHecho ) .AND. Len( aHecho ) > 0
      AEval( aHecho, {| x | AAdd( aLineas, x ) } )
   ENDIF

   ConfVentana( cTitulo, aLineas, aPendiente, "Aceptar", NIL, .F., NIL, NIL )

   RETURN NIL

//------------------------------------------------------------------------------
// Reemplazos de MsgStop / MsgInfo / MsgYesNo con la ventana grande.
//------------------------------------------------------------------------------
FUNCTION AvisoGrande( xTexto, cTitulo )

   // Texto que no cabe en el monitor: mensaje normal de Windows.
   IF ! ConfCabeTexto( xTexto )
      MsgStop( xTexto, cTitulo )
      RETURN NIL
   ENDIF

   ConfVentana( IIF( HB_ISCHAR( cTitulo ) .AND. ! Empty( cTitulo ), cTitulo, "Aviso" ), ;
                ConfLineasTexto( xTexto ), NIL, "Aceptar", NIL, .F., NIL, NIL, RGB( 170, 20, 20 ), .F. )

   RETURN NIL

//------------------------------------------------------------------------------
FUNCTION InfoGrande( xTexto, cTitulo )

   IF ! ConfCabeTexto( xTexto )
      MsgInfo( xTexto, cTitulo )
      RETURN NIL
   ENDIF

   ConfVentana( IIF( HB_ISCHAR( cTitulo ) .AND. ! Empty( cTitulo ), cTitulo, "Información" ), ;
                ConfLineasTexto( xTexto ), NIL, "Aceptar", NIL, .F., NIL, NIL, NIL, .F. )

   RETURN NIL

//------------------------------------------------------------------------------
FUNCTION PreguntaGrande( xTexto, cTitulo, cSi, cNo, lEnterNo )

   DEFAULT cSi      TO "Sí"
   DEFAULT cNo      TO "No"
   DEFAULT lEnterNo TO .F.

   // Texto que no cabe en el monitor: pregunta normal de Windows.
   IF ! ConfCabeTexto( xTexto )
      RETURN IIF( lEnterNo, MsgNoYes( xTexto, cTitulo ), MsgYesNo( xTexto, cTitulo ) )
   ENDIF

   RETURN ConfVentana( IIF( HB_ISCHAR( cTitulo ) .AND. ! Empty( cTitulo ), cTitulo, "Confirmar" ), ;
                       ConfLineasTexto( xTexto ), NIL, cSi, cNo, .F., NIL, NIL, NIL, lEnterNo )

//------------------------------------------------------------------------------
// Como MsgNoYes: Enter = No.
//------------------------------------------------------------------------------
FUNCTION PreguntaGrandeNo( xTexto, cTitulo )
RETURN PreguntaGrande( xTexto, cTitulo, NIL, NIL, .T. )

//------------------------------------------------------------------------------
// Confirmacion antes de timbrar un CFDI de facturas_historico (Rozep, SOS):
// tipo de documento, folio, fecha, RFC, cliente, metodo de pago, total y
// ambiente del PAC. Las validaciones van antes. No es irreversible (Enter = Timbrar).
//------------------------------------------------------------------------------
FUNCTION ConfirmarTimbradoCFDI( oHist )
   LOCAL cTipo := "", cDoc, cFolio, aLineas := {}

   IF oHist:FieldExist( "tipo_comprobante" ) .AND. HB_ISCHAR( oHist:tipo_comprobante )
      cTipo := AllTrim( oHist:tipo_comprobante )
   ENDIF
   DO CASE
   CASE cTipo == "E"
      cDoc := "nota de crédito"
   CASE cTipo == "P"
      cDoc := "complemento de pago"
   CASE cTipo == "T"
      cDoc := "traslado"
   OTHERWISE
      cDoc := "factura"
   ENDCASE
   cFolio := IIF( HB_ISCHAR( oHist:folio_factura ), AllTrim( oHist:folio_factura ), "" )

   AAdd( aLineas, { "Folio", cFolio, "V" } )
   AAdd( aLineas, { "Fecha", oHist:fecha_factura } )
   AAdd( aLineas, { "RFC", IIF( HB_ISCHAR( oHist:rfc_cliente ), AllTrim( oHist:rfc_cliente ), "" ) } )
   AAdd( aLineas, { "Cliente", IIF( HB_ISCHAR( oHist:nom_cliente ), AllTrim( oHist:nom_cliente ), "" ), "V" } )
   IF cTipo $ "I " .AND. oHist:FieldExist( "metodo_pago" ) .AND. HB_ISCHAR( oHist:metodo_pago ) .AND. ;
      ! Empty( oHist:metodo_pago )
      AAdd( aLineas, { "Método de pago", AllTrim( oHist:metodo_pago ) } )
   ENDIF
   IF cTipo != "P" .AND. oHist:FieldExist( "total" ) .AND. HB_ISNUMERIC( oHist:total )
      AAdd( aLineas, { "Total", oHist:total, .T. } )
   ENDIF
   AAdd( aLineas, "" )
   IF PacEsPruebas()
      AAdd( aLineas, "AMBIENTE DE PRUEBAS del PAC: el CFDI no tiene validez fiscal." )
   ELSE
      AAdd( aLineas, "Se timbra ante el SAT. Ya timbrado, solo se anula con una cancelación." )
   ENDIF

   RETURN ConfirmarAccion( "Timbrar " + cDoc + " " + cFolio, aLineas, "Timbrar", "Regresar", .F. )

//------------------------------------------------------------------------------
// "Timbrado exitoso" con los botones "Ver PDF" y "Cerrar". La pantalla llama
// TimbradoPreguntarPDF() antes de timbrar y TimbradoVerPDF() despues: .F. solo si
// el usuario eligio Cerrar. Las que no lo llaman conservan el boton Aceptar.
//------------------------------------------------------------------------------
FUNCTION TimbradoPreguntarPDF()

   s_lPreguntarPDF := .T.
   s_lVerPDF       := .T.

   RETURN NIL

//------------------------------------------------------------------------------
FUNCTION TimbradoVerPDF()

   LOCAL lVer := s_lVerPDF

   s_lPreguntarPDF := .F.
   s_lVerPDF       := .T.

   RETURN lVer

//------------------------------------------------------------------------------
// Ventana de resultado despues de timbrar (SW Sapiens y VirtualXML; SIA, OG,
// Rozep, SOS): documento, folio, cliente, RFC, total, UUID, fecha-hora y ambiente.
//------------------------------------------------------------------------------
FUNCTION ResultadoTimbradoCFDI( oHist, cFolio, cUUID, cRFC, cFecha, lPruebas, cPAC )
   LOCAL cTipo := "", cDoc, aHecho := {}

   cFolio := IIF( HB_ISCHAR( cFolio ), AllTrim( cFolio ), "" )
   IF oHist:FieldExist( "tipo_comprobante" ) .AND. HB_ISCHAR( oHist:tipo_comprobante )
      cTipo := AllTrim( oHist:tipo_comprobante )
   ENDIF
   DO CASE
   CASE cTipo == "E"
      cDoc := "Nota de crédito"
   CASE cTipo == "P"
      cDoc := "Complemento de pago"
   CASE cTipo == "T"
      cDoc := "Traslado"
   OTHERWISE
      cDoc := "Factura"
   ENDCASE

   AAdd( aHecho, { "Folio", cFolio, "V" } )
   IF HB_ISCHAR( oHist:nom_cliente )
      AAdd( aHecho, { "Cliente", AllTrim( oHist:nom_cliente ), "V" } )
   ENDIF
   AAdd( aHecho, { "RFC", IIF( HB_ISCHAR( cRFC ), AllTrim( cRFC ), "" ) } )
   IF cTipo != "P" .AND. HB_ISNUMERIC( oHist:total )
      AAdd( aHecho, { "Total", oHist:total, .T. } )
   ENDIF
   AAdd( aHecho, { "UUID", IIF( HB_ISCHAR( cUUID ), AllTrim( cUUID ), "" ) } )
   AAdd( aHecho, { "Fecha-hora", IIF( HB_ISCHAR( cFecha ), AllTrim( cFecha ), "" ) } )
   AAdd( aHecho, "" )
   IF lPruebas
      AAdd( aHecho, "AMBIENTE DE PRUEBAS de " + cPAC + ": el CFDI no tiene validez fiscal." )
   ELSE
      AAdd( aHecho, "Timbrado ante el SAT con " + cPAC + " (producción)." )
   ENDIF

   IF s_lPreguntarPDF
      AAdd( aHecho, "" )
      AAdd( aHecho, "¿Quiere ver el PDF?" )
      s_lVerPDF := ConfVentana( "Timbrado exitoso: " + cDoc + " " + cFolio, aHecho, NIL, ;
                                "Ver PDF", "Cerrar", .F., NIL, NIL )
   ELSE
      ResultadoAccion( "Timbrado exitoso: " + cDoc + " " + cFolio, aHecho )
   ENDIF

   RETURN NIL

//------------------------------------------------------------------------------
// .T. si el texto cabe en la ventana grande sin salirse del monitor (el boton
// Aceptar quedaria fuera). 154 = titulo, margenes y boton; 90 = barra de titulo
// y barra de tareas.
//------------------------------------------------------------------------------
STATIC FUNCTION ConfCabeTexto( xTexto )

   LOCAL nRenglones := 0

   AEval( ConfLineasTexto( xTexto ), {| c | nRenglones += Len( ConfPartir( c, CONF_CARACTERES ) ) } )

   RETURN 154 + nRenglones * CONF_RENGLON + 90 <= Screen:nHeight

//------------------------------------------------------------------------------
// Texto de un Msg* -> renglones (los CRLF separan renglones).
//------------------------------------------------------------------------------
STATIC FUNCTION ConfLineasTexto( xTexto )

   LOCAL cTexto := IIF( HB_ISCHAR( xTexto ), xTexto, ConfValor( xTexto ) )
   LOCAL aLineas

   cTexto  := StrTran( StrTran( cTexto, Chr( 13 ) + Chr( 10 ), Chr( 10 ) ), Chr( 13 ), Chr( 10 ) )
   aLineas := hb_ATokens( cTexto, Chr( 10 ) )
   AEval( aLineas, {| c, n | aLineas[ n ] := RTrim( c ) } )

   RETURN aLineas
//------------------------------------------------------------------------------
// Arma y muestra la ventana. Con cTextoCancelar NIL solo hay un boton.
// cTextoOk2: segunda accion; nBoton (por referencia) = 1, 2 o 0 (regresar).
//------------------------------------------------------------------------------
STATIC FUNCTION ConfVentana( cTitulo, aLineas, aPendiente, cTextoOk, cTextoCancelar, lIrreversible, cOpcion, lOpcion, nClrTitulo, lEnterNo, cTextoOk2, nBoton )

   LOCAL oForm, oPanel, oBtnOk, oBtnOk2, oBtnCancel, oChk, oTimer, oLbl
   LOCAL oFont, oFontB, oFontTit
   LOCAL aRenglones := {}, aRen, nY, nAlto, lOk, x, lSegunda := .F.
   LOCAL nAnchoBtnOk, nAnchoBtnOk2, nAnchoBtnCan, nCol

   IF ! HB_ISARRAY( aLineas )
      aLineas := {}
   ENDIF
   // Timbrado desatendido ("Timbrar y apagar" de OG): no se espera Aceptar; se anota en el log.
   IF TimbrarDesatendido()
      LogDesatendido( cTitulo, { aLineas, aPendiente } )
      RETURN .F.
   ENDIF
   // Con un aviso de Wait_On en pantalla la ventana quedaba atras del aviso y
   // la pantalla duena deshabilitada: no se podia dar Aceptar (25-dic-2026,
   // timbrar NC con la pantalla de CxC abierta). Se quita el aviso antes.
   IF Wait_Activo()
      Wait_Off()
   ENDIF
   // lEnterNo: Enter = boton de cancelar, sin el aviso de accion irreversible.
   lEnterNo := HB_ISLOGICAL( lEnterNo ) .AND. lEnterNo .AND. HB_ISCHAR( cTextoCancelar )

   // Renglones: { tipo, texto, valor, negrita, color }   tipo: T texto, P par
   FOR EACH x IN aLineas
      ConfAgregar( aRenglones, x, NIL )
   NEXT
   IF HB_ISARRAY( aPendiente ) .AND. Len( aPendiente ) > 0
      AAdd( aRenglones, { "T", "", NIL, .F., NIL } )
      AAdd( aRenglones, { "T", "Queda pendiente:", NIL, .T., RGB( 150, 80, 0 ) } )
      FOR EACH x IN aPendiente
         ConfAgregar( aRenglones, x, RGB( 150, 80, 0 ) )
      NEXT
   ENDIF
   IF lIrreversible
      AAdd( aRenglones, { "T", "", NIL, .F., NIL } )
      AAdd( aRenglones, { "T", "Esta acción no se puede deshacer.", NIL, .T., RGB( 170, 20, 20 ) } )
   ENDIF

   oFont      := TFont():Create( "Segoe UI", 12, 0, 400 )
   oFontB     := TFont():Create( "Segoe UI", 12, 0, 700 )
   oFontTit   := TFont():Create( "Segoe UI", 15, 0, 700 )

   nAlto := 20 + 40 + 10 + Len( aRenglones ) * CONF_RENGLON + ;
            IIF( HB_ISCHAR( cOpcion ), 44, 0 ) + 20 + 64

   WITH OBJECT oForm := TForm():New( Application:oMainForm )
      :SetClientSize( CONF_ANCHO, nAlto )
      :cText    := IIF( HB_ISCHAR( cTitulo ), cTitulo, "Confirmar" )
      :lCentered := .T.
      :Create()
   END

   // Titulo
   WITH OBJECT oLbl := TLabel():New( oForm )
      :SetBounds( CONF_MARGEN, 20, CONF_ANCHO - 2 * CONF_MARGEN, 36 )
      :cText       := IIF( HB_ISCHAR( cTitulo ), cTitulo, "" )
      :lParentFont := .F.
      :oFont       := oFontTit
      :nClrText    := IIF( HB_ISNUMERIC( nClrTitulo ), nClrTitulo, IIF( lIrreversible, RGB( 150, 20, 20 ), RGB( 20, 50, 100 ) ) )
      :Create()
   END

   // Columna de etiquetas: lo que ocupa la mas larga (unos 10 pixeles por
   // letra), entre 140 y 330; el resto es para el valor.
   nCol := 0
   FOR EACH aRen IN aRenglones
      IF aRen[ 1 ] == "P"
         nCol := Max( nCol, Len( aRen[ 2 ] ) )
      ENDIF
   NEXT
   nCol := Min( 330, Max( 140, nCol * 10 + 20 ) )

   nY := 20 + 40 + 10
   FOR EACH aRen IN aRenglones
      IF aRen[ 1 ] == "P"
         WITH OBJECT TLabel():New( oForm )
            :SetBounds( CONF_MARGEN, nY, nCol, CONF_RENGLON )
            :cText       := aRen[ 2 ]
            :lParentFont := .F.
            :oFont       := IIF( aRen[ 4 ], oFontB, oFont )
            IF aRen[ 5 ] != NIL
               :nClrText := aRen[ 5 ]
            ENDIF
            :Create()
         END
         WITH OBJECT TLabel():New( oForm )
            :SetBounds( CONF_MARGEN + nCol, nY, CONF_ANCHO - 2 * CONF_MARGEN - nCol, CONF_RENGLON )
            :cText       := aRen[ 3 ]
            :nAlignment  := taRIGHT
            :lParentFont := .F.
            :oFont       := IIF( aRen[ 4 ] .OR. aRen[ 6 ], oFontB, oFont )
            IF aRen[ 5 ] != NIL
               :nClrText := aRen[ 5 ]
            ENDIF
            :Create()
         END
      ELSE
         WITH OBJECT TLabel():New( oForm )
            :SetBounds( CONF_MARGEN, nY, CONF_ANCHO - 2 * CONF_MARGEN, CONF_RENGLON )
            :cText       := aRen[ 2 ]
            :lParentFont := .F.
            :oFont       := IIF( aRen[ 4 ], oFontB, oFont )
            IF aRen[ 5 ] != NIL
               :nClrText := aRen[ 5 ]
            ENDIF
            :Create()
         END
      ENDIF
      nY += CONF_RENGLON
   NEXT

   // Casilla opcional
   IF HB_ISCHAR( cOpcion )
      nY += 8
      // TCheckBoxMod: casilla mas grande que TCheckbox, mas visible.
      WITH OBJECT oChk := TCheckBoxMod():New( oForm )
         :SetBounds( CONF_MARGEN, nY, CONF_ANCHO - 2 * CONF_MARGEN, 32 )
         :cText       := cOpcion
         :lParentFont := .F.
         :oFont       := oFontB
         :lChecked    := ( lOpcion == .T. )
         :Create()
      END
      nY += 36
   ENDIF

   // Botones
   WITH OBJECT oPanel := TPanel():New( oForm )
      :SetBounds( 0, nAlto - 64, CONF_ANCHO, 64 )
      :nAlign := alBOTTOM
      :Create()
   END

   nAnchoBtnOk  := Max( 160, Len( cTextoOk ) * 10 + 40 )
   nAnchoBtnOk2 := IIF( HB_ISCHAR( cTextoOk2 ), Max( 160, Len( cTextoOk2 ) * 10 + 40 ) + 16, 0 )
   nAnchoBtnCan := IIF( HB_ISCHAR( cTextoCancelar ), Max( 130, Len( cTextoCancelar ) * 10 + 40 ), 0 )
   nBoton       := 0

   WITH OBJECT oBtnOk := TButton():New( oPanel )
      :SetBounds( CONF_ANCHO - CONF_MARGEN - nAnchoBtnOk, 12, nAnchoBtnOk, 40 )
      :cText        := cTextoOk
      :lParentFont  := .F.
      :oFont        := oFontB
      :nModalResult := mrOK
      :lDefault     := ( ! lIrreversible .AND. ! lEnterNo ) .OR. ! HB_ISCHAR( cTextoCancelar )
      :Create()
   END

   // Segunda accion: cierra igual que la primera; lSegunda dice cual fue.
   IF HB_ISCHAR( cTextoOk2 )
      WITH OBJECT oBtnOk2 := TButton():New( oPanel )
         :SetBounds( CONF_ANCHO - CONF_MARGEN - nAnchoBtnOk - nAnchoBtnOk2, 12, nAnchoBtnOk2 - 16, 40 )
         :cText       := cTextoOk2
         :lParentFont := .F.
         :oFont       := oFontB
         :OnClick     := {|| lSegunda := .T., oForm:nModalResult := mrOK, oForm:Close() }
         :Create()
      END
   ENDIF

   IF HB_ISCHAR( cTextoCancelar )
      WITH OBJECT oBtnCancel := TButton():New( oPanel )
         :SetBounds( CONF_ANCHO - CONF_MARGEN - nAnchoBtnOk - nAnchoBtnOk2 - 16 - nAnchoBtnCan, 12, nAnchoBtnCan, 40 )
         :cText        := cTextoCancelar
         :lParentFont  := .F.
         :oFont        := oFont
         :nModalResult := mrCANCEL
         :lCancel      := .T.
         :lDefault     := lIrreversible .OR. lEnterNo
         :Create()
      END
   ENDIF

   // Accion irreversible: el boton se habilita despues de 1 segundo.
   IF lIrreversible .AND. HB_ISCHAR( cTextoCancelar )
      oBtnOk:lEnabled := .F.
      IF HB_ISOBJECT( oBtnOk2 )
         oBtnOk2:lEnabled := .F.
      ENDIF
      WITH OBJECT oTimer := TTimer():New( oForm )
         :nInterval := 1000
         :OnTimer   := {|| oTimer:Stop(), oBtnOk:lEnabled := .T., ;
                             IIF( HB_ISOBJECT( oBtnOk2 ), oBtnOk2:lEnabled := .T., NIL ) }
         :Create()
      END
      oTimer:Enable()
      oBtnCancel:SetFocus()
   ELSEIF HB_ISOBJECT( oBtnCancel ) .AND. ( lIrreversible .OR. lEnterNo )
      oBtnCancel:SetFocus()
   ELSE
      oBtnOk:SetFocus()
   ENDIF

   oForm:ShowModal()
   lOk := ( oForm:nModalResult == mrOK )
   IF lOk
      nBoton := IIF( lSegunda, 2, 1 )
   ENDIF
   IF HB_ISOBJECT( oChk )
      lOpcion := oChk:lChecked
   ENDIF
   IF HB_ISOBJECT( oTimer )
      oTimer:Stop()
   ENDIF
   oForm:End()

   RETURN lOk

//------------------------------------------------------------------------------
// Un elemento de aLineas -> uno o mas renglones.
//------------------------------------------------------------------------------
STATIC FUNCTION ConfAgregar( aRenglones, x, nColor )

   LOCAL cTexto, cValor, lNegrita, lValorNeg, aPartes, c

   // Aviso: texto en negritas rojas.
   IF HB_ISARRAY( x ) .AND. Len( x ) >= 3 .AND. HB_ISCHAR( x[ 3 ] ) .AND. x[ 3 ] == "A"
      FOR EACH c IN ConfPartir( x[ 1 ], CONF_CARACTERES )
         AAdd( aRenglones, { "T", c, NIL, .T., RGB( 170, 20, 20 ) } )
      NEXT
      RETURN NIL
   ENDIF

   IF HB_ISARRAY( x )
      cTexto   := IIF( Len( x ) >= 1 .AND. HB_ISCHAR( x[ 1 ] ), x[ 1 ], "" )
      cValor   := IIF( Len( x ) >= 2, ConfValor( x[ 2 ] ), "" )
      lNegrita  := Len( x ) >= 3 .AND. HB_ISLOGICAL( x[ 3 ] ) .AND. x[ 3 ]
      lValorNeg := Len( x ) >= 3 .AND. HB_ISCHAR( x[ 3 ] ) .AND. x[ 3 ] == "V"
      AAdd( aRenglones, { "P", cTexto, cValor, lNegrita, nColor, lValorNeg } )
      RETURN NIL
   ENDIF

   cTexto  := IIF( HB_ISCHAR( x ), x, ConfValor( x ) )
   aPartes := ConfPartir( cTexto, CONF_CARACTERES )
   FOR EACH c IN aPartes
      AAdd( aRenglones, { "T", c, NIL, .F., nColor } )
   NEXT

   RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION ConfValor( x )
   DO CASE
   CASE x == NIL
      RETURN ""
   CASE HB_ISNUMERIC( x )
      RETURN AllTrim( Transform( x, "999,999,999.99" ) )
   CASE HB_ISDATE( x )
      RETURN DToC( x )
   CASE HB_ISCHAR( x )
      RETURN x
   ENDCASE
   RETURN AllTrim( hb_ValToStr( x ) )

//------------------------------------------------------------------------------
// Parte un texto en renglones de nMax caracteres como maximo (por espacios).
//------------------------------------------------------------------------------
STATIC FUNCTION ConfPartir( cTexto, nMax )

   LOCAL aPartes := {}, cLinea := "", cPalabra, n

   IF Len( cTexto ) <= nMax
      RETURN { cTexto }
   ENDIF

   cTexto := StrTran( cTexto, CRLF, " " )
   DO WHILE ! Empty( cTexto )
      n := At( " ", cTexto )
      IF n == 0
         cPalabra := cTexto
         cTexto   := ""
      ELSE
         cPalabra := Left( cTexto, n - 1 )
         cTexto   := SubStr( cTexto, n + 1 )
      ENDIF
      // Palabra mas larga que el renglon (errores del PAC, rutas): se corta.
      DO WHILE Len( cPalabra ) > nMax
         IF ! Empty( cLinea )
            AAdd( aPartes, cLinea )
            cLinea := ""
         ENDIF
         AAdd( aPartes, Left( cPalabra, nMax ) )
         cPalabra := SubStr( cPalabra, nMax + 1 )
      ENDDO
      IF Len( cLinea ) + 1 + Len( cPalabra ) > nMax .AND. ! Empty( cLinea )
         AAdd( aPartes, cLinea )
         cLinea := cPalabra
      ELSE
         cLinea := IIF( Empty( cLinea ), cPalabra, cLinea + " " + cPalabra )
      ENDIF
   ENDDO
   IF ! Empty( cLinea )
      AAdd( aPartes, cLinea )
   ENDIF

   RETURN aPartes
