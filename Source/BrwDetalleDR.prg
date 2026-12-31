/*
 * Proyecto: CFDI_OREGANO
 * Fichero: BrwDetallePartidas.prg
 * Descripción:
 * Autor:
 * Fecha: 14/08/2017
 */

#include "Xailer.ch"

CLASS TFormDetalleDR FROM TDarkForm

   COMPONENT oBV_Items
   COMPONENT oBV_BtnsOkCancel
   COMPONENT oBtnOkDR
   COMPONENT oBtnUndoDR
   COMPONENT oBevel3
   COMPONENT oBrwDetalleColumn1
   COMPONENT oBrwDetalleColumn2
   COMPONENT oBrwDetalleColumn3
   COMPONENT oBrwDetalleColumn4
   COMPONENT oBrwDetalleColumn5
   COMPONENT oBrwDetalleColumn6
   COMPONENT oBrwDetalleColumn7
   COMPONENT oBrwDetalleColumn8
   COMPONENT oBrwDetalleColumn9
   COMPONENT oBrwDetalleColumn10
   COMPONENT oBrwDetalleColumn11

   COMPONENT oNE_DoctoRel
   COMPONENT oBrwDRs
   COMPONENT oBrwDRsColumn1
   COMPONENT oBevel4
   COMPONENT oBtnAgregarDR
   COMPONENT oBtnBorrarDR
   COMPONENT oBtnSalirDR
   COMPONENT oNE_NombreCliente
   COMPONENT oBevel5
   COMPONENT oLabel346
   COMPONENT oLabel350
   COMPONENT oLabel347
   COMPONENT oLabel348
   COMPONENT oBevel6
   COMPONENT oNE_FolioFactura
   COMPONENT oBevel7
   COMPONENT oED_FolioFacDR
   COMPONENT oBevel8
   COMPONENT oNE_RFC
   COMPONENT oLabel351
   COMPONENT oNE_TotalFactura
   COMPONENT oBevel9
   COMPONENT oED_TipoRelacionDR
   COMPONENT oNE_TipoRelacionDR
   COMPONENT oLabel349
   COMPONENT oNE_FechaFactura
   COMPONENT oLabel352
   COMPONENT oLabel353
   COMPONENT oShape1
   COMPONENT oLabel354
   COMPONENT oBevel10
   COMPONENT oLabel355
   COMPONENT oNE_SaldoCxC
   COMPONENT oLabel356
   COMPONENT oNE_AplicarCxC
   COMPONENT oLabel20
   COMPONENT oLabel322
   COMPONENT oBevel11
   COMPONENT oED_IdItem
   COMPONENT oED_NombreItem
   COMPONENT oSQLDoctosDR
   COMPONENT oBrwDRsColumn3

   DATA nIdFilaCxC      INIT 0
   DATA cIdItemNC       INIT ""
   DATA cNombreItemNC   INIT ""

   DATA cFolioDocumento INIT ""
   DATA dFechaDocumento
   DATA lSoloConsulta   INIT .F.
   DATA lRemisionNC     INIT .F.

   DATA cIdCliente INIT ""
   DATA cAvisoSinCxC INIT ""   // folio ya avisado de que la NC no afecta CxC (no repetir)
   DATA lConConcepto    INIT .F.   // NC con concepto e importe (SIA, Remisiones)
   DATA lCxC            INIT .F.   // se consulta CxC (solo con concepto y CxCEnUso)
   DATA lCambiosDR       INIT .F.  // se agrego o quito un renglon (para cerrar con la X)
   DATA lColConcepto     INIT .F.  // la columna Concepto ya se agrego (FormShow corre mas de una vez)
   DATA lVariosConceptos INIT .F.  // NC de factura: la misma factura en varios renglones con distinto concepto

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnOkDRClick( oSender )
   METHOD BtnUndoDRClick( oSender )
   METHOD AddNewDR( oSender )
   METHOD BtnSalirDRClick( oSender )
   METHOD BtnBorrarDRClick( oSender )
   METHOD ED_FolioFacDRExit( oSender, oNextCtl )
   METHOD ED_TipoRelacionDRBtnClick( oSender, Value )
   METHOD ED_TipoRelacionDRExit( oSender, oNextCtl )
   METHOD ED_IdItemExit( oSender, oNextCtl )
   METHOD ED_IdItemKeyDown( oSender, nKey, nFlags )
   METHOD ED_IdItemBtnClick( oSender, Value )
   METHOD FormShow( oSender )
   METHOD ED_FolioFacDRClick( oSender )
   METHOD ED_FolioFacDRBtnClick( oSender, Value )

   METHOD BuscarDocumentoCxC( cFolio )
   METHOD CargarDocumentoCxC( nIdFilaCxC )
   METHOD SeleccionarDocumentoCxC()
   METHOD BuscarFactura( cFolio )
   METHOD AplicadoEnNC( cUUID, cFolio, cIdItem, nVeces, nImporte, nIguales )
   METHOD AgregarColumnaConcepto()
   METHOD MostrarTotalDR()
   METHOD TipoRelacionActual()
   METHOD TipoRelacionNC()
   METHOD TipoRelacionKeyDown( oSender, nKey, nFlags )
   METHOD AplicarCxCKeyDown( oSender, nKey, nFlags )
   METHOD FocoAceptar()
   METHOD LimpiarCaptura()
   METHOD FormCloseDR( oSender, lClose )

ENDCLASS

#include "BrwDetalleDR.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormDetalleDR

   HB_SYMBOL_UNUSED( oSender )

   ::nIdFilaCxC    := 0
   ::cIdItemNC     := ""
   ::cNombreItemNC := ""

   ::oBevel3:lEnabled          := .F.
   ::oBV_BtnsOkCancel:lEnabled := .F.

   ::oBrwDRs:oDataSet := ::oSQLDoctosDR

   ::oNE_SaldoCxC:Value   := 0
   ::oNE_AplicarCxC:Value := 0

   ::oED_IdItem:Value     := ""
   ::oED_NombreItem:Value := ""

   ::oED_IdItem:lEnabled     := .T.
   ::oED_NombreItem:lEnabled := .F.

   // Cerrar con la X: preguntar si se guardan los cambios.
   ::OnClose := "FormCloseDR"

   // Orden de captura: Folio -> Tipo Relacion -> Aplicar N.C -> Aceptar
   // (solo relacionar: Folio -> Tipo Relacion -> Aceptar).
   ::oED_TipoRelacionDR:OnKeyDown := {| o, nKey, nFlags | ::TipoRelacionKeyDown( o, nKey, nFlags ) }
   ::oNE_AplicarCxC:OnKeyDown     := {| o, nKey, nFlags | ::AplicarCxCKeyDown( o, nKey, nFlags ) }

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormDetalleDR

   HB_SYMBOL_UNUSED( oSender )

   // Documento propietario. Los formularios que llaman a la manera anterior
   // (Rozep, OG, SOS, General...) solo llenan oNE_FolioFactura/oNE_FechaFactura.
   IF Empty( ::cFolioDocumento ) .AND. ValType( ::oNE_FolioFactura:Value ) == "C"
      ::cFolioDocumento := AllTrim( ::oNE_FolioFactura:Value )
   ENDIF
   IF Empty( ::dFechaDocumento ) .AND. ValType( ::oNE_FechaFactura:Value ) == "D"
      ::dFechaDocumento := ::oNE_FechaFactura:Value
   ENDIF

   // Con concepto e importe: NC de SIA y de Remisiones. Los demás formularios
   // solo relacionan CFDI (folio, UUID y tipo de relación), como antes del 4-nov.
   IF ::lRemisionNC
      ::lConConcepto := .T.
   ENDIF

   // CxC solo se consulta en la NC con concepto y si la empresa usa CxC.
   ::lCxC := ::lConConcepto .AND. CxCEnUso()

   // NC de factura (SIA): varios conceptos sobre la misma factura, cada uno en
   // su renglon. La NC de remision sigue con un solo concepto.
   ::lVariosConceptos := ::lConConcepto .AND. ! ::lRemisionNC
   IF ::lVariosConceptos
      ::AgregarColumnaConcepto()
   ENDIF

   IF ! ::lConConcepto
      ::oED_IdItem:lEnabled     := .F.
      ::oED_NombreItem:lEnabled := .F.
      ::oNE_AplicarCxC:lEnabled := .F.
      ::oLabel354:cText         := "NO APLICA"
   ELSEIF ! ::lCxC
      ::oLabel354:cText         := "IMPORTE DE LA NOTA DE CRÉDITO"
   ENDIF

   IF ::lRemisionNC
      // NC administrativa de remisión: no requiere UUID ni relación SAT.
      ::cText := "Documentos relacionados - Nota de Crédito de Remisión"
      ::oED_TipoRelacionDR:lEnabled := .F.
      ::oNE_TipoRelacionDR:lEnabled := .F.
      ::oED_TipoRelacionDR:Value := ""
      ::oNE_TipoRelacionDR:Value := ""
   ENDIF

   IF ::lSoloConsulta
      // CFDI timbrado: documentos relacionados solamente para consulta.
      ::oBtnAgregarDR:lEnabled := .F.
      ::oBtnBorrarDR:lEnabled := .F.
      ::oBtnOkDR:lEnabled := .F.
      ::oBtnUndoDR:lEnabled := .F.
      ::oBevel3:lEnabled := .F.
      ::oBV_BtnsOkCancel:lEnabled := .F.
      ::oED_FolioFacDR:lEnabled := .F.
      ::oED_TipoRelacionDR:lEnabled := .F.
      ::oNE_AplicarCxC:lEnabled := .F.
      ::oED_IdItem:lEnabled := .F.
      ::oED_NombreItem:lEnabled := .F.
   ENDIF

   ::MostrarTotalDR()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnOkDRClick( oSender ) CLASS TFormDetalleDR
//------------------------------------------------------------------------------

   LOCAL nAplicar
   LOCAL nSaldoActual
   LOCAL nTotalFactura
   LOCAL nIvaPorciento
   LOCAL nFactorIVA
   LOCAL nSubtotalIVA
   LOCAL nImporteIVA
   LOCAL cTipoRelacion
   LOCAL nPrevio := 0
   LOCAL nVeces  := 0
   LOCAL nIguales := 0
   LOCAL nTope
   LOCAL cTope
   LOCAL nNCAnt  := 0
   LOCAL cNCAnt  := ""
   LOCAL lTopeNC := .F.

   HB_SYMBOL_UNUSED( oSender )

   IF ::lSoloConsulta
      RETURN .F.
   ENDIF

   // -----------------------------------------------------------------
   // Validar documento relacionado.
   // -----------------------------------------------------------------
   IF Empty( AllTrim( ::oED_FolioFacDR:Value ) )
      AvisoGrande( "DEBE INDICAR EL FOLIO DE LA FACTURA RELACIONADA.", ;
               "Documentos relacionados" )
      ::oED_FolioFacDR:SetFocus( .T. )
      RETURN .F.
   ENDIF

   IF ! ::lRemisionNC .AND. Empty( AllTrim( ::oNE_DoctoRel:Value ) )
      AvisoGrande( "LA FACTURA RELACIONADA NO TIENE UUID.", ;
               "Documentos relacionados" )
      ::oED_FolioFacDR:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // Un documento no se relaciona consigo mismo (OG 30-dic: la sustituta quedo
   // relacionada a ella misma; debia relacionar la factura que se cancela).
   IF Upper( AllTrim( ::oED_FolioFacDR:Value ) ) == Upper( AllTrim( DR_Txt( ::cFolioDocumento ) ) )
      AvisoGrande( "EL FOLIO " + AllTrim( ::oED_FolioFacDR:Value ) + " ES ESTE MISMO DOCUMENTO." + CRLF + CRLF + ;
               "Capture el folio de la factura ANTERIOR (la que se va a cancelar o a la que se " + ;
               "aplica la nota), no el de este documento.", ;
               "Documentos relacionados" )
      ::oED_FolioFacDR:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // -----------------------------------------------------------------
   // Tipo de relación SAT seleccionado por el usuario.
   // -----------------------------------------------------------------
   cTipoRelacion := AllTrim( ::oED_TipoRelacionDR:Value )

   IF ! ::lRemisionNC

      IF Empty( cTipoRelacion )
         AvisoGrande( "FALTA EL TIPO DE RELACIÓN CFDI." + CRLF + CRLF + ;
                  "Capture la clave (01 nota de crédito, 03 devolución, " + ;
                  "04 sustitución...) o búsquela con la lupa.", ;
                  "Documentos relacionados" )
         ::oED_TipoRelacionDR:SetFocus( .T. )
         RETURN .F.
      ENDIF

      IF AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT nombre_relacion FROM cat_tiporelacion_sat WHERE id_relacion=?", ;
            cTipoRelacion ) ) == NIL
         AvisoGrande( "EL TIPO DE RELACIÓN " + cTipoRelacion + " NO EXISTE EN EL CATÁLOGO DEL SAT." + CRLF + ;
                  "Búsquelo con la lupa.", ;
                  "Documentos relacionados" )
         ::oED_TipoRelacionDR:SetFocus( .T. )
         RETURN .F.
      ENDIF

      // En la NC todos los documentos llevan el mismo tipo de relacion: el
      // XML de SW arma un solo nodo CfdiRelacionados con el tipo del primero.
      IF ::lConConcepto .AND. ! Empty( ::TipoRelacionActual() ) .AND. ;
         !( ::TipoRelacionActual() == cTipoRelacion )
         AvisoGrande( "LOS DOCUMENTOS DE ESTA NOTA DE CRÉDITO TIENEN TIPO DE RELACIÓN " + ;
                  ::TipoRelacionActual() + "." + CRLF + ;
                  "Todos deben llevar el mismo tipo.", ;
                  "Documentos relacionados" )
         ::oED_TipoRelacionDR:SetFocus( .T. )
         RETURN .F.
      ENDIF

   ENDIF

   IF ::lRemisionNC
      cTipoRelacion := ""
   ENDIF

   // -----------------------------------------------------------------
   // Solo relación de CFDI (Rozep, OG, SOS, General, ingresos de SIA...):
   // igual que antes del 4-nov, sin concepto, importes ni CxC.
   // -----------------------------------------------------------------
   IF ! ::lConConcepto

      IF ::oSQLDoctosDR:lOnAppend() .OR. ::oSQLDoctosDR:lOnEdit()
         ::oSQLDoctosDR:Cancel()
      ENDIF

      // Sin concepto el mismo CFDI no se relaciona dos veces (cada clic en
      // Aceptar agregaba otro renglón igual).
      IF DR_YaEnLista( ::oSQLDoctosDR, AllTrim( ::oNE_DoctoRel:Value ), AllTrim( ::oED_FolioFacDR:Value ) )
         AvisoGrande( "ESE DOCUMENTO (" + AllTrim( ::oED_FolioFacDR:Value ) + ") YA EST~A~ EN LA LISTA DE RELACIONADOS.", ;
                  "Documentos relacionados" )
         ::oED_FolioFacDR:SetFocus( .T. )
         RETURN .F.
      ENDIF

      ::oSQLDoctosDR:AddNew()
      ::oSQLDoctosDR:id_empresa         := AppData:cIDCompany
      ::oSQLDoctosDR:folio_factura      := ::cFolioDocumento
      ::oSQLDoctosDR:fecha_factura      := ::dFechaDocumento
      ::oSQLDoctosDR:folio_interno      := AllTrim( ::oED_FolioFacDR:Value )
      ::oSQLDoctosDR:uuid               := AllTrim( ::oNE_DoctoRel:Value )
      ::oSQLDoctosDR:tipo_relacion_cfdi := cTipoRelacion
      ::oSQLDoctosDR:metodo_pago        := ""
      ::oSQLDoctosDR:moneda_pago        := ""
      ::oSQLDoctosDR:tipo_cambio_pago   := 1.00
      ::oSQLDoctosDR:num_parcialidad    := 1
      ::oSQLDoctosDR:importe_pago       := 0
      ::oSQLDoctosDR:saldo_anterior     := 0
      ::oSQLDoctosDR:saldo_insoluto     := 0
      ::oSQLDoctosDR:Update()
      ::lCambiosDR := .T.

      ::oNE_DoctoRel:Value       := ""
      ::oNE_TipoRelacionDR:Value := ""
      ::oED_FolioFacDR:Value     := ""
      ::oED_TipoRelacionDR:Value := ""
      ::oNE_RFC:Value            := ""
      ::oNE_NombreCliente:Value  := ""
      ::oNE_TotalFactura:Value   := 0
      ::oNE_FolioFactura:Value   := ::cFolioDocumento
      ::oNE_FechaFactura:Value   := ::dFechaDocumento
      ::oED_FolioFacDR:SetFocus( .T. )

      RETURN .T.

   ENDIF

   // Remisión: solo existe en CxC, siempre requiere su cargo.
   IF ::lRemisionNC .AND. ::nIdFilaCxC <= 0
      AvisoGrande( "NO SE ENCONTRÓ EL CARGO DE CUENTAS POR COBRAR " + ;
               "CORRESPONDIENTE A LA REMISIÓN.", ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   // -----------------------------------------------------------------
   // Validar concepto de Nota de Crédito.
   // -----------------------------------------------------------------
   ::cIdItemNC := AllTrim( ::oED_IdItem:Value )
   ::cNombreItemNC := AllTrim( ::oED_NombreItem:Value )

   IF Empty( ::cIdItemNC )
      AvisoGrande( "DEBE INDICAR EL CONCEPTO DE LA NOTA DE CRÉDITO.", ;
               "Nota de Crédito" )
      ::oED_IdItem:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // -----------------------------------------------------------------
   // Importe de la NC. Con cargo en CxC: hasta su saldo.
   // Sin cargo (empresa sin CxC, factura PUE o liquidada): hasta el
   // total de la factura; no afecta CxC (id_fila_cxc = 0).
   // -----------------------------------------------------------------
   nSaldoActual := ::oNE_SaldoCxC:Value
   nAplicar := ::oNE_AplicarCxC:Value

   IF nAplicar <= 0
      AvisoGrande( "EL IMPORTE DE LA NOTA DE CRÉDITO DEBE SER MAYOR A CERO.", ;
               "Nota de Crédito" )
      ::oNE_AplicarCxC:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // Lo ya capturado en esta NC para la misma factura (otros renglones): el
   // total aplicado a cada factura no puede pasar de su saldo (o de su total).
   // El mismo concepto puede repetirse en la misma factura (p. ej. dos
   // devoluciones de folios distintos de SIA); solo se pregunta si el renglón
   // es idéntico (mismo concepto e importe), que suele ser una captura doble.
   nPrevio := ::AplicadoEnNC( AllTrim( ::oNE_DoctoRel:Value ), AllTrim( ::oED_FolioFacDR:Value ), ;
                              ::cIdItemNC, @nVeces, nAplicar, @nIguales )
   IF nIguales > 0 .AND. ! PreguntaGrande( "Esa factura ya tiene un renglón con el concepto " + ::cIdItemNC + ;
                                         " y el mismo importe (" + AllTrim( Transform( nAplicar, "999,999,999.99" ) ) + ;
                                         ") en esta nota de crédito." + CRLF + CRLF + ;
                                         "¿Es otro documento (por ejemplo, otra devolución) y lo agrego de todos modos?", ;
                                         "Nota de Crédito", "Agregar", "No agregar", .T. )
      ::oNE_AplicarCxC:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // Con cargo en CxC: hasta su saldo. Sin cargo (empresa sin CxC, factura PUE
   // o liquidada): hasta el total de la factura; no afecta CxC (id_fila_cxc = 0).
   IF ::nIdFilaCxC > 0
      nTope := nSaldoActual
      cTope := "AL SALDO ACTUAL DEL DOCUMENTO"
   ELSE
      nTotalFactura := ::oNE_TotalFactura:Value
      IF ValType( nTotalFactura ) == "C"
         nTotalFactura := Val( nTotalFactura )
      ENDIF
      nTope := IIF( ValType( nTotalFactura ) == "N" .AND. nTotalFactura > 0, nTotalFactura, 0 )
      cTope := "AL TOTAL DE LA FACTURA"
      // Factura sin cargo (PUE o liquidada): se restan las NC ya timbradas a esa
      // factura en otras notas. Antes cada NC podia llegar hasta el total.
      IF nTope > 0 .AND. ! ::lRemisionNC
         nNCAnt := DR_NCAnteriores( AllTrim( ::oNE_DoctoRel:Value ), ::cFolioDocumento, @cNCAnt )
         IF nNCAnt > 0
            cTope := "AL DISPONIBLE DE LA FACTURA (total menos notas de crédito ya timbradas)" + CRLF + CRLF + ;
                     "Total de la factura: " + AllTrim( Transform( nTope, "999,999,999.99" ) ) + CRLF + ;
                     "Notas de crédito anteriores:" + CRLF + cNCAnt + ;
                     "Disponible para esta nota: " + AllTrim( Transform( Max( nTope - nNCAnt, 0 ), "999,999,999.99" ) )
            nTope   := Max( Round( nTope - nNCAnt, 2 ), 0 )
            lTopeNC := .T.
         ENDIF
      ENDIF
   ENDIF

   IF ( ::nIdFilaCxC > 0 .OR. nTope > 0 .OR. lTopeNC ) .AND. Round( nPrevio + nAplicar, 2 ) > Round( nTope, 2 )
      AvisoGrande( "EL IMPORTE DE LA NOTA DE CRÉDITO NO PUEDE SER MAYOR " + cTope + "." + ;
               IIF( nPrevio > 0, CRLF + CRLF + ;
                    "Ya aplicado a esta factura en esta NC: " + AllTrim( Transform( nPrevio, "999,999,999.99" ) ) + CRLF + ;
                    "Disponible: " + AllTrim( Transform( Max( nTope - nPrevio, 0 ), "999,999,999.99" ) ), "" ), ;
               "Nota de Crédito" )
      ::oNE_AplicarCxC:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // -----------------------------------------------------------------
   // Desglose fiscal IVA incluido.
   // Se conserva la precisión igual que BrwDetallePagos.
   // -----------------------------------------------------------------
   nIvaPorciento := 16.00
   nFactorIVA := 1 + ( nIvaPorciento / 100 )
   nSubtotalIVA := nAplicar / nFactorIVA
   nImporteIVA := nAplicar - nSubtotalIVA

   // -----------------------------------------------------------------
   // Cancelar cualquier edición pendiente del TMemDataSet.
   // -----------------------------------------------------------------
   IF ::oSQLDoctosDR:lOnAppend() .OR. ::oSQLDoctosDR:lOnEdit()
      ::oSQLDoctosDR:Cancel()
   ENDIF

   // -----------------------------------------------------------------
   // Crear documento relacionado.
   // -----------------------------------------------------------------
   IF ! ::oSQLDoctosDR:AddNew()
      AvisoGrande( "NO FUE POSIBLE AGREGAR EL DOCUMENTO RELACIONADO.", ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   // Documento propietario: Nota de Crédito.
   ::oSQLDoctosDR:id_empresa := AppData:cIDCompany
   ::oSQLDoctosDR:folio_factura := ::cFolioDocumento
   ::oSQLDoctosDR:fecha_factura := ::dFechaDocumento

   // Documento relacionado: factura original.
   ::oSQLDoctosDR:folio_interno := AllTrim( ::oED_FolioFacDR:Value )
   ::oSQLDoctosDR:uuid := AllTrim( ::oNE_DoctoRel:Value )

   // Tipo de relación seleccionado del catálogo SAT.
   ::oSQLDoctosDR:tipo_relacion_cfdi := cTipoRelacion

   // -----------------------------------------------------------------
   // Datos administrativos.
   // -----------------------------------------------------------------
   ::oSQLDoctosDR:fecha_pago := ::dFechaDocumento
   ::oSQLDoctosDR:moneda_pago := "MXN"
   ::oSQLDoctosDR:tipo_cambio_pago := 1
   ::oSQLDoctosDR:num_parcialidad := 0

   // -----------------------------------------------------------------
   // Desglose fiscal.
   // -----------------------------------------------------------------
   ::oSQLDoctosDR:iva_pago := nImporteIVA
   ::oSQLDoctosDR:iva_porciento := nIvaPorciento
   ::oSQLDoctosDR:iva_retenido := 0
   ::oSQLDoctosDR:isr_porciento := 0
   ::oSQLDoctosDR:isr_retenido := 0

   ::oSQLDoctosDR:subtotal_iva := nSubtotalIVA
   ::oSQLDoctosDR:subtotal_isr := 0
   ::oSQLDoctosDR:subtotal_pago := nAplicar
   ::oSQLDoctosDR:importe_pago := nAplicar

   // -----------------------------------------------------------------
   // Liga con Cuentas por Cobrar.
   // -----------------------------------------------------------------
   ::oSQLDoctosDR:id_fila_cxc := ::nIdFilaCxC
   ::oSQLDoctosDR:importe_aplicado_cxc := nAplicar

   // Concepto de este renglon (paso 18; sin la columna se sigue como antes).
   IF ::oSQLDoctosDR:FieldPos( "id_item_nc" ) > 0
      ::oSQLDoctosDR:FieldPut( ::oSQLDoctosDR:FieldPos( "id_item_nc" ), ::cIdItemNC )
   ENDIF
   IF ::oSQLDoctosDR:FieldPos( "nom_item_nc" ) > 0
      ::oSQLDoctosDR:FieldPut( ::oSQLDoctosDR:FieldPos( "nom_item_nc" ), ::cNombreItemNC )
   ENDIF

   ::oSQLDoctosDR:Update()
   ::lCambiosDR := .T.
   ::MostrarTotalDR()

   // Con un solo concepto (remision) queda fijo despues del primer documento;
   // en la NC de factura cada renglon lleva el suyo.
   IF ! ::lVariosConceptos
      ::oED_IdItem:lEnabled := .F.
   ENDIF
   ::oED_NombreItem:lEnabled := .F.

   // NC de factura: la captura queda en blanco y el foco en la lista; con
   // "Agregar" se captura el siguiente concepto.
   IF ::lVariosConceptos
      ::LimpiarCaptura()
      RETURN .T.
   ENDIF

   // Restaurar documento propietario.
   ::oNE_FolioFactura:Value := ::cFolioDocumento
   ::oNE_FechaFactura:Value := ::dFechaDocumento

   ::oBtnOkDR:lEnabled := .F.
   ::oBtnUndoDR:lEnabled := .F.

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnUndoDRClick( oSender ) CLASS TFormDetalleDR

   HB_SYMBOL_UNUSED( oSender )

   IF ::lSoloConsulta
      RETURN NIL
   ENDIF

   ::nIdFilaCxC:= 0
   ::oNE_DoctoRel:Value:= ""
   ::oNE_TipoRelacionDR:Value:= ""
   ::oNE_FolioFactura:Value:= ""
   ::oNE_FechaFactura:Value:= NIL
   ::oNE_RFC:Value:= ""
   ::oNE_TotalFactura:Value:= 0
   ::oNE_NombreCliente:Value:= ""
   ::oNE_SaldoCxC:Value:= 0
   ::oNE_AplicarCxC:Value:= 0
   ::oED_FolioFacDR:Value:= ""
   ::oED_TipoRelacionDR:Value:= ""
   ::oBevel3:lEnabled:= .F.
   ::oBV_BtnsOkCancel:lEnabled:= .F.
   ::oBrwDRs:SetFocus( .T. )

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddNewDR( oSender ) CLASS TFormDetalleDR

   HB_SYMBOL_UNUSED( oSender )

   IF ::lSoloConsulta
      RETURN NIL
   ENDIF

   // ---------------------------------------------------------------
   // Habilitar área de captura y botones Aceptar / Cancelar.
   // ---------------------------------------------------------------
   ::oBevel3:lEnabled          := .T.
   ::oBV_BtnsOkCancel:lEnabled := .T.
   ::oBtnOkDR:lEnabled         := .T.
   ::oBtnUndoDR:lEnabled       := .T.

   // ---------------------------------------------------------------
   // Limpiar datos del documento relacionado.
   // ---------------------------------------------------------------
   ::nIdFilaCxC := 0
   ::cAvisoSinCxC := ""

   ::oED_FolioFacDR:Value     := ""
   ::oNE_FechaFactura:Value   := NIL
   ::oNE_RFC:Value            := ""
   ::oNE_TotalFactura:Value   := 0
   ::oNE_DoctoRel:Value       := ""
   ::oNE_NombreCliente:Value  := ""

   ::oED_TipoRelacionDR:Value := ""
   ::oNE_TipoRelacionDR:Value := ""

   ::oNE_SaldoCxC:Value       := 0
   ::oNE_AplicarCxC:Value     := 0

   // ---------------------------------------------------------------
   // Solo relación de CFDI: sin concepto ni importe.
   // ---------------------------------------------------------------
   IF ! ::lConConcepto
      ::oED_IdItem:lEnabled     := .F.
      ::oED_NombreItem:lEnabled := .F.
      ::oNE_AplicarCxC:lEnabled := .F.
      ::oED_FolioFacDR:SetFocus( .T. )
      RETURN NIL
   ENDIF

   // ---------------------------------------------------------------
   // Concepto de la Nota de Crédito.
   //
   // Si ya existe concepto, se conserva.
   // Si todavía no existe, se habilita para capturarlo.
   // ---------------------------------------------------------------
   IF ! Empty( ::cIdItemNC ) .AND. ! ::lVariosConceptos

      ::oED_IdItem:Value     := ::cIdItemNC
      ::oED_NombreItem:Value := ::cNombreItemNC

      // Si ya existen documentos relacionados el concepto queda fijo.
      IF ::oSQLDoctosDR:RecCount() > 0 .AND. ! ::lVariosConceptos
         ::oED_IdItem:lEnabled := .F.
      ELSE
         ::oED_IdItem:lEnabled := .T.
      ENDIF

      ::oED_NombreItem:lEnabled := .F.

   ELSE

      ::oED_IdItem:Value     := ""
      ::oED_NombreItem:Value := ""

      ::oED_IdItem:lEnabled     := .T.
      ::oED_NombreItem:lEnabled := .F.

   ENDIF

   // ---------------------------------------------------------------
   // Primera captura:
   // comenzar por el concepto.
   //
   // Concepto ya definido:
   // comenzar directamente por la factura relacionada.
   // ---------------------------------------------------------------
   IF ::lRemisionNC
      ::oED_TipoRelacionDR:lEnabled := .F.
      ::oNE_TipoRelacionDR:lEnabled := .F.
   ENDIF

   // Sin documentos el concepto todavia se puede cambiar: empezar por el.
   IF Empty( ::cIdItemNC ) .OR. ::oSQLDoctosDR:RecCount() == 0 .OR. ::lVariosConceptos
      ::oED_IdItem:SetFocus( .T. )
   ELSE
      ::oED_FolioFacDR:SetFocus( .T. )
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnSalirDRClick( oSender ) CLASS TFormDetalleDR

   HB_SYMBOL_UNUSED( oSender )

   // Solo relacion de CFDI: siempre se clona, como antes del 4-nov (Rozep, OG,
   // SOS... recorren AppData:oMemDSPagos sin revisar si es NIL).
   IF ::oSQLDoctosDR:RecCount() > 0 .OR. ! ::lConConcepto
      AppData:oMemDSPagos := ::oSQLDoctosDR:Clone()
   ELSE
      AppData:oMemDSPagos := NIL
   ENDIF

   ::nModalResult := mrOK
   ::Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnBorrarDRClick( oSender ) CLASS TFormDetalleDR

   LOCAL cConcepto
   LOCAL nImporte

   HB_SYMBOL_UNUSED( oSender )

   IF ::lSoloConsulta
      RETURN NIL
   ENDIF

   IF ::oSQLDoctosDR:RecCount() == 0
      RETURN NIL
   ENDIF

   IF ::oSQLDoctosDR:lOnAppend() .OR. ::oSQLDoctosDR:lOnEdit()
      ::oSQLDoctosDR:Cancel()
   ENDIF

   // Confirmar antes de quitar el renglon (factura, concepto e importe).
   cConcepto := ""
   IF ::oSQLDoctosDR:FieldPos( "nom_item_nc" ) > 0
      cConcepto := DR_Txt( ::oSQLDoctosDR:FieldGet( ::oSQLDoctosDR:FieldPos( "nom_item_nc" ) ) )
   ENDIF
   nImporte := ::oSQLDoctosDR:importe_aplicado_cxc
   IF ! PreguntaGrande( "¿Quitar la factura " + DR_Txt( ::oSQLDoctosDR:folio_interno ) + ;
                  IIF( Empty( cConcepto ), "", " con el concepto " + cConcepto ) + ;
                  IIF( HB_ISNUMERIC( nImporte ) .AND. nImporte > 0, ;
                       " por " + AllTrim( Transform( nImporte, "999,999,999.99" ) ), "" ) + "?", ;
                  "Documentos relacionados" )
      RETURN NIL
   ENDIF

   ::oSQLDoctosDR:Delete()
   ::lCambiosDR := .T.

   ::MostrarTotalDR()

   IF ::oSQLDoctosDR:RecCount() == 0

      // Sin documentos relacionados el concepto vuelve a ser editable.
      ::cIdItemNC             := ""
      ::cNombreItemNC         := ""

      ::oED_IdItem:Value      := ""
      ::oED_NombreItem:Value  := ""

      ::oED_IdItem:lEnabled   := .T.

   ELSE

      ::oED_IdItem:lEnabled := ::lVariosConceptos

   ENDIF

RETURN NIL
//------------------------------------------------------------------------------
METHOD ED_FolioFacDRClick( oSender ) CLASS TFormDetalleDR

   HB_SYMBOL_UNUSED( oSender )

   // El selector de documentos con saldo solo existe con CxC.
   IF ::lCxC .AND. ! ::lSoloConsulta
      ::SeleccionarDocumentoCxC()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// Lupa de Folio Interno. Con CxC: documentos con saldo del cliente. Sin CxC:
// facturas timbradas (tipo I, con UUID) de la empresa y, si se conoce, del
// cliente; al elegir una se llena igual que al escribir el folio.
//------------------------------------------------------------------------------
METHOD ED_FolioFacDRBtnClick( oSender, Value ) CLASS TFormDetalleDR

   LOCAL cTabla := "facturas_historico"
   LOCAL cTipoFactura
   LOCAL oSQLTabla
   LOCAL cFolio := ""

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( Value )

   IF ::lSoloConsulta
      RETURN NIL
   ENDIF

   IF ::lCxC .OR. ::lRemisionNC
      ::SeleccionarDocumentoCxC()
      RETURN NIL
   ENDIF

   cTipoFactura := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT tipo_factura FROM cat_empresas WHERE id_empresa=?", AppData:cIDCompany ) )
   IF ValType( cTipoFactura ) == "C" .AND. Upper( AllTrim( cTipoFactura ) ) == "BUDGET"
      cTabla := "facturas_budget"
   ENDIF

   oSQLTabla := AppData:oMySQLMain:Query( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT folio_factura, fecha_factura, total, nom_cliente, uuid " + ;
      "FROM " + cTabla + " " + ;
      "WHERE id_empresa=? AND estatus='T' AND uuid IS NOT NULL AND uuid<>'' " + ;
      "AND COALESCE(tipo_comprobante,'I')='I'" + ;
      IIF( Empty( ::cIdCliente ), "", " AND id_cliente=" + ClipValue2SQL( ::cIdCliente ) ) + ;
      " ORDER BY fecha_factura DESC, folio_factura DESC LIMIT 500", ;
      AppData:cIDCompany ) )
   oSQLTabla:nCursorLocation := adUseClient
   oSQLTabla:nCursorType     := adOpenDynamic
   oSQLTabla:nLockType       := adLockOptimistic
   oSQLTabla:Open()

   IF ! oSQLTabla:lOpen .OR. oSQLTabla:RecCount() == 0
      InfoGrande( "No hay facturas timbradas" + ;
               IIF( Empty( ::cIdCliente ), "", " de este cliente" ) + ".", ;
               "Documentos relacionados" )
      ::oED_FolioFacDR:SetFocus( .T. )
      RETURN NIL
   ENDIF

   WITH OBJECT TFormHelpTablas():New( Self )
      :cTableName := "FACTURAS_DR"
      :cText      := "Facturas timbradas"
      :oBtnAgregar:lEnabled := .F.
      :oBtnEditar:lEnabled  := .F.
      :oBtnBorrar:lEnabled  := .F.
      WITH OBJECT :oBrwTabla
         :nColDividerStyle := blDARKGRAY
         :nHeaderHeight    := 22
         WITH OBJECT TDBBrwColumn():New( :oBrwTabla )
            :cHeader    := "Folio"
            :nWidth     := 100
            :oDataField := "folio_factura"
            :Create()
         END
         WITH OBJECT TDBBrwColumn():New( :oBrwTabla )
            :cHeader    := "Fecha"
            :nWidth     := 85
            :oDataField := "fecha_factura"
            :Create()
         END
         WITH OBJECT TDBBrwColumn():New( :oBrwTabla )
            :cHeader    := "Total"
            :nWidth     := 95
            :oDataField := "total"
            :Create()
         END
         WITH OBJECT TDBBrwColumn():New( :oBrwTabla )
            :cHeader    := "Cliente"
            :nWidth     := 260
            :oDataField := "nom_cliente"
            :Create()
         END
         :oDataSet := oSQLTabla
      END
      :oBrwTabla:SetFocus()
      IF :ShowModal() == mrOK
         cFolio := DR_Txt( oSQLTabla:folio_factura )
      ENDIF
   END WITH

   oSQLTabla:End()

   IF ! Empty( cFolio )
      ::oED_FolioFacDR:Value := cFolio
      ::BuscarFactura( cFolio )
   ENDIF
   ::oED_FolioFacDR:SetFocus( .T. )

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_FolioFacDRExit( oSender, oNextCtl ) CLASS TFormDetalleDR

   LOCAL cFolio := AllTrim( ::oED_FolioFacDR:Value )

   HB_SYMBOL_UNUSED( oSender )

   IF ::lSoloConsulta .OR. oNextCtl == ::oBtnUndoDR
      RETURN .T.
   ENDIF

   // ENTER/TAB sin capturar folio: con CxC abre los documentos pendientes
   // del cliente; sin CxC hay que escribir el folio.
   IF Empty( cFolio )
      IF ::lCxC
         ::SeleccionarDocumentoCxC()
      ENDIF
      RETURN .T.
   ENDIF

   // Remisión: solo existe en CxC (sin cambio).
   IF ::lRemisionNC
      IF ::BuscarDocumentoCxC( cFolio )
         ::oNE_AplicarCxC:SetFocus( .T. )
      ELSE
         ::SeleccionarDocumentoCxC()
      ENDIF
      RETURN .T.
   ENDIF

   // Factura: cualquier factura vigente (timbrada) del cliente. Encontrada,
   // sigue Tipo Relacion (en la NC ya viene con 01).
   IF ::BuscarFactura( cFolio )
      ::oED_TipoRelacionDR:SetFocus( .T. )
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Busca la factura relacionada en facturas_historico (facturas_budget en
// empresas BUDGET): de esta empresa, timbrada (estatus T), con UUID y, si se
// conoce el cliente, de ese cliente. En la NC con concepto y CxC, si la
// factura tiene cargo con saldo se liga; si no (PUE o liquidada) se avisa
// que la NC no afectará CxC.
//------------------------------------------------------------------------------
METHOD BuscarFactura( cFolio ) CLASS TFormDetalleDR

   LOCAL cTabla := "facturas_historico"
   LOCAL cTipoFactura
   LOCAL cSQL
   LOCAL aDoc
   LOCAL aCargo
   LOCAL xTotal
   LOCAL nNCAnt   := 0
   LOCAL cNCAnt   := ""
   LOCAL cNCAviso := ""

   ::nIdFilaCxC              := 0
   ::oNE_DoctoRel:Value      := ""
   ::oNE_RFC:Value           := ""
   ::oNE_NombreCliente:Value := ""
   ::oNE_TotalFactura:Value  := 0
   ::oNE_SaldoCxC:Value      := 0

   cTipoFactura := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT tipo_factura FROM cat_empresas WHERE id_empresa=?", AppData:cIDCompany ) )
   IF ValType( cTipoFactura ) == "C" .AND. Upper( AllTrim( cTipoFactura ) ) == "BUDGET"
      cTabla := "facturas_budget"
   ENDIF

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT folio_factura,fecha_factura,uuid,total,rfc_cliente,nom_cliente " + ;
      "FROM " + cTabla + " " + ;
      "WHERE id_empresa=? AND folio_factura=? AND estatus='T' " + ;
      "AND uuid IS NOT NULL AND uuid<>''" + ;
      IIF( Empty( ::cIdCliente ), "", " AND id_cliente=" + ClipValue2SQL( ::cIdCliente ) ) + ;
      " ORDER BY fecha_factura DESC LIMIT 1", ;
      AppData:cIDCompany, cFolio )

   aDoc := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF Empty( aDoc )
      AvisoGrande( "NO EXISTE LA FACTURA " + cFolio + " TIMBRADA Y VIGENTE" + ;
               IIF( Empty( ::cIdCliente ), "", " DE ESTE CLIENTE" ) + "." + CRLF + ;
               "POR FAVOR VERIFIQUE EL FOLIO.", ;
               "Documentos relacionados" )
      RETURN .F.
   ENDIF

   xTotal := aDoc[1]["total"]
   IF ValType( xTotal ) == "C"
      xTotal := Val( xTotal )
   ENDIF

   ::oNE_RFC:Value           := aDoc[1]["rfc_cliente"]
   ::oNE_NombreCliente:Value := aDoc[1]["nom_cliente"]
   ::oNE_TotalFactura:Value  := IIF( ValType( xTotal ) == "N", xTotal, 0 )
   ::oNE_DoctoRel:Value      := DR_Txt( aDoc[1]["uuid"] )
   IF ValType( aDoc[1]["fecha_factura"] ) == "D"
      ::oNE_FechaFactura:Value := aDoc[1]["fecha_factura"]
   ENDIF

   IF ::lCxC

      aCargo := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT id_fila,saldo_documento FROM mov_clientes_detalle " + ;
         "WHERE id_empresa=? AND tipo_movimiento='CARGO' " + ;
         "AND UPPER(TRIM(uuid))=? AND saldo_documento>0 " + ;
         "AND (estatus IS NULL OR estatus<>'CANCELADO') " + ;
         "ORDER BY id_fila DESC LIMIT 1", ;
         AppData:cIDCompany, Upper( AllTrim( ::oNE_DoctoRel:Value ) ) ) )

      // Sin cargo (PUE o liquidada): NC ya timbradas a esta factura.
      IF Empty( aCargo ) .AND. ::lConConcepto .AND. ! ::lRemisionNC
         nNCAnt := DR_NCAnteriores( AllTrim( ::oNE_DoctoRel:Value ), ::cFolioDocumento, @cNCAnt )
         IF nNCAnt > 0
            cNCAviso := CRLF + CRLF + "Ya tiene notas de crédito timbradas:" + CRLF + cNCAnt + ;
                        "Disponible para esta nota: " + ;
                        AllTrim( Transform( Max( ::oNE_TotalFactura:Value - nNCAnt, 0 ), "999,999,999.99" ) )
         ENDIF
      ENDIF

      IF ! Empty( aCargo )
         ::nIdFilaCxC         := aCargo[1]["id_fila"]
         ::oNE_SaldoCxC:Value := aCargo[1]["saldo_documento"]
      ELSEIF !( ::cAvisoSinCxC == cFolio )
         ::cAvisoSinCxC := cFolio
         InfoGrande( "Esta nota de crédito no afectará Cuentas por Cobrar." + CRLF + CRLF + ;
                  "La factura " + cFolio + " no tiene saldo pendiente en CxC " + ;
                  "(es PUE, ya está liquidada o no tiene cargo)." + cNCAviso, ;
                  "Nota de Crédito" )
      ENDIF

   ENDIF

   ::TipoRelacionNC()

RETURN .T.

//------------------------------------------------------------------------------
METHOD BuscarDocumentoCxC( cFolio ) CLASS TFormDetalleDR

   LOCAL cOrigen := IF( ::lRemisionNC, "REMISION", "FACTURA" )
   LOCAL cFolioBuscar
   LOCAL cSQL
   LOCAL aDoc

   cFolioBuscar := Upper( AllTrim( cFolio ) )

   // En Remisiones permitimos escribir R00028363 o 00028363.
   IF ::lRemisionNC .AND. Left( cFolioBuscar, 1 ) == "R"
      cFolioBuscar := SubStr( cFolioBuscar, 2 )
   ENDIF

   cSQL := ;
      "SELECT id_fila " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=" + ClipValue2SQL( AppData:cIDCompany ) + ;
        " AND id_cliente=" + ClipValue2SQL( ::cIdCliente ) + ;
        " AND tipo_movimiento='CARGO'" + ;
        " AND origen=" + ClipValue2SQL( cOrigen ) + ;
        " AND saldo_documento>0" + ;
        " AND (estatus IS NULL OR estatus<>'CANCELADO')" + ;
        " AND (folio_factura=" + ClipValue2SQL( cFolioBuscar ) + ;
             " OR CAST(folio_factura AS UNSIGNED)=" + ;
                  ClipValue2SQL( Val( cFolioBuscar ) ) + ")" + ;
      " ORDER BY id_fila DESC LIMIT 1"

   aDoc := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF Empty( aDoc )
      RETURN .F.
   ENDIF

   ::CargarDocumentoCxC( aDoc[1]["id_fila"] )

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_TipoRelacionDRBtnClick( oSender, Value ) CLASS TFormDetalleDR

  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_tiporelacion_sat ORDER BY id_relacion"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:=  "TIPO_RELACION"
  oCata:cText:= "Catálogo Tipos de Relación"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_relacion"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión relación"
            :nWidth     := 350
            :oDataField := "nombre_relacion"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_TipoRelacionDR:Value := oCata:cID_Codigo
     ::oNE_TipoRelacionDR:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_TipoRelacionDRExit( oSender, oNextCtl ) CLASS TFormDetalleDR
  LOCAL cValor,cSQLQuery

  IF ( oNextCtl == ::oNE_AplicarCxC  ) .OR. ;
     ( oNextCtl == ::oED_FolioFacDR    ) .OR. ;
     ( oNextCtl == ::oED_IdItem )
     IF Empty(AllTrim( oSender:value ))
        RETURN .T.
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT nombre_relacion FROM cat_tiporelacion_sat WHERE "+;
              "id_relacion='"+oSender:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cValor==NIL
     AvisoGrande("No existe el tipo de relación en el catalogo del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_TipoRelacionDR:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemExit( oSender, oNextCtl ) CLASS TFormDetalleDR

   LOCAL cSQLQuery
   LOCAL aItem

   HB_SYMBOL_UNUSED( oNextCtl )

   IF Empty( AllTrim( oSender:Value ) )
      ::cIdItemNC              := ""
      ::cNombreItemNC          := ""
      ::oED_NombreItem:Value   := ""
      RETURN .T.
   ENDIF

   oSender:Value := PadR( AllTrim( Upper( oSender:Value ) ), 20 )

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_item, nombre_item " + ;
      "FROM cat_articulos " + ;
      "WHERE id_item=? LIMIT 1", ;
      AllTrim( oSender:Value ) )

   aItem := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   IF Len( aItem ) == 0

      ::cIdItemNC             := ""
      ::cNombreItemNC         := ""
      ::oED_NombreItem:Value  := ""

      WITH OBJECT TFormHlpArticulos():New( Self )

         :oFP_Unidades:lEnabled := .F.
         :oFP_Sat:lEnabled      := .F.
         :oFolderItems:nIndex   := 1
         :lSoloNC              := .T.   // solo conceptos de nota de credito

         IF ! Empty( AllTrim( oSender:Value ) )
            :oEditBuscar:Value := AllTrim( oSender:Value )
         ENDIF

         :ShowModal()

         IF :nModalResult == mrOK

            ::cIdItemNC             := DR_Txt( :cID_Item )
            ::cNombreItemNC         := DR_Txt( :cNOM_Item )

            ::oED_IdItem:Value      := PadR( ::cIdItemNC, 20 )
            ::oED_NombreItem:Value  := ::cNombreItemNC

         ELSE

            ::oED_IdItem:Value := ""
            ::oED_IdItem:SetFocus( .T. )

         ENDIF

      END WITH

      RETURN NIL

   ENDIF

   ::cIdItemNC             := DR_Txt( aItem[1]["id_item"] )
   ::cNombreItemNC         := DR_Txt( aItem[1]["nombre_item"] )

   ::oED_IdItem:Value      := PadR( ::cIdItemNC, 20 )
   ::oED_NombreItem:Value  := ::cNombreItemNC

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_IdItemKeyDown( oSender, nKey, nFlags ) CLASS TFormDetalleDR

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( nFlags )

   IF nKey == VK_ESCAPE
      ::oED_IdItem:Value     := ""
      ::oED_NombreItem:Value := ""
      ::cIdItemNC            := ""
      ::cNombreItemNC        := ""
      RETURN 0
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_IdItemBtnClick( oSender, Value ) CLASS TFormDetalleDR

   HB_SYMBOL_UNUSED( Value )

   // Si ya existe por lo menos un documento relacionado,
   // el concepto de la Nota de Crédito ya no puede cambiar.
   IF ::oSQLDoctosDR:RecCount() > 0 .AND. ! ::lVariosConceptos
      RETURN NIL
   ENDIF

   WITH OBJECT TFormHlpArticulos():New( Self )

      :oFP_Unidades:lEnabled := .F.
      :oFP_Sat:lEnabled      := .F.
      :oFolderItems:nIndex   := 1
      :lSoloNC              := .T.   // solo conceptos de nota de credito

      IF ! Empty( AllTrim( oSender:Value ) )
         :oEditBuscar:Value := AllTrim( oSender:Value )
      ENDIF

      :ShowModal()

      IF :nModalResult == mrOK

         ::cIdItemNC            := DR_Txt( :cID_Item )
         ::cNombreItemNC        := DR_Txt( :cNOM_Item )

         ::oED_IdItem:Value     := PadR( ::cIdItemNC, 20 )
         ::oED_NombreItem:Value := ::cNombreItemNC

      ENDIF

   END WITH

   ::SetFocus( .T. )
   ::oED_IdItem:SetFocus( .T. )

RETURN NIL

//------------------------------------------------------------------------------
METHOD CargarDocumentoCxC( nIdFilaCxC ) CLASS TFormDetalleDR

   LOCAL cSQLQuery
   LOCAL oSQLCxC

   IF nIdFilaCxC <= 0
      RETURN .F.
   ENDIF

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila,id_cliente,rfc_cliente,nombre_cliente," + ;
      "folio_factura,uuid,fecha_factura,total,saldo_documento " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? AND id_fila=? " + ;
      "AND tipo_movimiento='CARGO' " + ;
      "AND saldo_documento>0 " + ;
      "AND (estatus IS NULL OR estatus<>'CANCELADO') LIMIT 1", ;
      AppData:cIDCompany, ;
      nIdFilaCxC )

   oSQLCxC := AppData:oMySQLMain:Query( cSQLQuery )

   oSQLCxC:nCursorLocation := adUseClient
   oSQLCxC:nCursorType     := adOpenDynamic
   oSQLCxC:nLockType       := adLockOptimistic
   oSQLCxC:Open()

   IF !oSQLCxC:lOpen .OR. oSQLCxC:RecCount() == 0

      IF oSQLCxC:lOpen
         oSQLCxC:End()
      ENDIF

      oSQLCxC := NIL

      RETURN .F.

   ENDIF

   // El id_fila será la relación real entre la NC y el CARGO.
   ::nIdFilaCxC := oSQLCxC:id_fila

   ::oED_FolioFacDR:Value    := DR_Txt( oSQLCxC:folio_factura )
   ::oNE_FechaFactura:Value  := oSQLCxC:fecha_factura
   ::oNE_RFC:Value           := oSQLCxC:rfc_cliente
   ::oNE_NombreCliente:Value := oSQLCxC:nombre_cliente
   ::oNE_TotalFactura:Value  := oSQLCxC:total
   ::oNE_SaldoCxC:Value      := oSQLCxC:saldo_documento
   ::oNE_AplicarCxC:Value    := 0

   IF ::lRemisionNC

      // Remisión administrativa: no existe relación UUID/SAT.
      ::oNE_DoctoRel:Value := ""

   ELSE

      // Factura: conservamos el UUID requerido por la NC fiscal.
      ::oNE_DoctoRel:Value := DR_Txt( oSQLCxC:uuid )
      ::TipoRelacionNC()

   ENDIF

   oSQLCxC:End()
   oSQLCxC := NIL

RETURN .T.

//------------------------------------------------------------------------------
METHOD SeleccionarDocumentoCxC() CLASS TFormDetalleDR

   LOCAL cOrigen := IF( ::lRemisionNC, "REMISION", "FACTURA" )
   LOCAL aSeleccionados := {}
   LOCAL nIdFilaCxC := 0

   IF Empty( DR_Txt( ::cIdCliente ) )

      AvisoGrande( "NO SE HA DEFINIDO EL CLIENTE PARA BUSCAR SUS DOCUMENTOS.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   WITH OBJECT TFormSeleccionDocumentosCxC():New( Self )

      :cCVE_Cliente := DR_Txt( ::cIdCliente )
      :cOrigen      := cOrigen

      :ShowModal()

      // El selector puede devolver varios, pero en esta captura
      // procesamos uno porque cada relación requiere su importe aplicado.
      IF Len( :aSeleccionados ) > 0

         aSeleccionados := :aSeleccionados

      ENDIF

   END WITH

   IF Empty( aSeleccionados )
      ::oED_FolioFacDR:SetFocus( .T. )
      RETURN .F.
   ENDIF

   // Posición 1 = id_fila del CARGO original en CxC.
   nIdFilaCxC := aSeleccionados[1,1]

   // Factura sin saldo en CxC (PUE o liquidada): igual que escribir su folio.
   IF ! ::lRemisionNC .AND. nIdFilaCxC == 0
      ::oED_FolioFacDR:Value := DR_Txt( aSeleccionados[1,2] )
      ::oNE_AplicarCxC:Value := 0
      IF ::BuscarFactura( DR_Txt( aSeleccionados[1,2] ) )
         ::oED_TipoRelacionDR:SetFocus( .T. )
         RETURN .T.
      ENDIF
      ::oED_FolioFacDR:SetFocus( .T. )
      RETURN .F.
   ENDIF

   IF !::CargarDocumentoCxC( nIdFilaCxC )

      AvisoGrande( "NO FUE POSIBLE CARGAR EL DOCUMENTO SELECCIONADO.", ;
               "Nota de Crédito" )

      ::oED_FolioFacDR:SetFocus( .T. )

      RETURN .F.

   ENDIF

   // Factura: sigue Tipo Relacion (ya viene con 01); remision: el importe.
   IF ::lRemisionNC
      ::oNE_AplicarCxC:SetFocus( .T. )
   ELSE
      ::oED_TipoRelacionDR:SetFocus( .T. )
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Tipo de relacion de los documentos ya capturados en esta NC ("" si no hay).
//------------------------------------------------------------------------------
METHOD TipoRelacionActual() CLASS TFormDetalleDR

   LOCAL cTipo := ""
   LOCAL nRecNo

   IF ::oSQLDoctosDR:RecCount() == 0
      RETURN ""
   ENDIF

   nRecNo := ::oSQLDoctosDR:RecNo()
   ::oSQLDoctosDR:GoTop()
   DO WHILE ! ::oSQLDoctosDR:Eof() .AND. Empty( cTipo )
      cTipo := DR_Txt( ::oSQLDoctosDR:tipo_relacion_cfdi )
      ::oSQLDoctosDR:Skip()
   ENDDO
   ::oSQLDoctosDR:GoTo( nRecNo )

RETURN cTipo

//------------------------------------------------------------------------------
// NC de factura: al encontrar la factura, si Tipo Relacion esta vacio se llena
// con el de los documentos ya capturados o con 01 (nota de credito). Se puede
// cambiar (p. ej. 03 devolucion).
//------------------------------------------------------------------------------
METHOD TipoRelacionNC() CLASS TFormDetalleDR

   LOCAL cTipo
   LOCAL cNombre

   IF ! ::lConConcepto .OR. ::lRemisionNC .OR. ::lSoloConsulta
      RETURN NIL
   ENDIF
   IF ! Empty( AllTrim( hb_ValToStr( ::oED_TipoRelacionDR:Value ) ) )
      RETURN NIL
   ENDIF

   cTipo := ::TipoRelacionActual()
   IF Empty( cTipo )
      cTipo := "01"
   ENDIF
   cNombre := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                 "SELECT nombre_relacion FROM cat_tiporelacion_sat WHERE id_relacion=?", cTipo ) )

   ::oED_TipoRelacionDR:Value := cTipo
   ::oNE_TipoRelacionDR:Value := IIF( HB_ISCHAR( cNombre ), cNombre, "" )

RETURN NIL

//------------------------------------------------------------------------------
// ENTER en Tipo Relacion: a Aplicar N.C (NC) o a Aceptar (solo relacionar).
// La validacion del tipo la hace ED_TipoRelacionDRExit al salir.
//------------------------------------------------------------------------------
METHOD TipoRelacionKeyDown( oSender, nKey, nFlags ) CLASS TFormDetalleDR

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( nFlags )

   IF nKey == VK_RETURN
      IF ::lConConcepto .AND. ::oNE_AplicarCxC:lEnabled
         ::oNE_AplicarCxC:SetFocus( .T. )
      ELSE
         ::FocoAceptar()
      ENDIF
      RETURN 0
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// ENTER en Aplicar N.C: a Aceptar (palomita).
//------------------------------------------------------------------------------
METHOD AplicarCxCKeyDown( oSender, nKey, nFlags ) CLASS TFormDetalleDR

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( nFlags )

   IF nKey == VK_RETURN
      ::FocoAceptar()
      RETURN 0
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD FocoAceptar() CLASS TFormDetalleDR

   TRY
      ::oBtnOkDR:SetFocus( .T. )
   CATCH
   END TRY

RETURN NIL

//------------------------------------------------------------------------------
// Cerrar con la X (sin "Salir"): si hubo cambios, pregunta si se guardan. Sí =
// igual que "Salir" (se graban al regresar); No = se descartan.
//------------------------------------------------------------------------------
METHOD FormCloseDR( oSender, lClose ) CLASS TFormDetalleDR

   HB_SYMBOL_UNUSED( oSender )
   HB_SYMBOL_UNUSED( lClose )

   IF ::nModalResult == mrOK .OR. ! ::lCambiosDR .OR. ::lSoloConsulta
      RETURN NIL
   ENDIF

   IF ::oSQLDoctosDR:lOnAppend() .OR. ::oSQLDoctosDR:lOnEdit()
      ::oSQLDoctosDR:Cancel()
   ENDIF

   IF PreguntaGrande( "Hizo cambios en los documentos relacionados." + CRLF + CRLF + ;
                "¿Guardarlos? (No = descartar los cambios)", "Documentos relacionados" )
      IF ::oSQLDoctosDR:RecCount() > 0 .OR. ! ::lConConcepto
         AppData:oMemDSPagos := ::oSQLDoctosDR:Clone()
      ELSE
         AppData:oMemDSPagos := NIL
      ENDIF
      ::nModalResult := mrOK
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
// Deja en blanco la captura del documento relacionado (concepto, factura, tipo
// e importe), apaga el area como Deshacer y pone el foco en la lista.
//------------------------------------------------------------------------------
METHOD LimpiarCaptura() CLASS TFormDetalleDR

   ::nIdFilaCxC := 0

   ::oED_IdItem:Value         := ""
   ::oED_NombreItem:Value     := ""
   ::oED_FolioFacDR:Value     := ""
   ::oNE_DoctoRel:Value       := ""
   ::oNE_RFC:Value            := ""
   ::oNE_NombreCliente:Value  := ""
   ::oNE_TotalFactura:Value   := 0
   ::oNE_SaldoCxC:Value       := 0
   ::oNE_AplicarCxC:Value     := 0
   ::oED_TipoRelacionDR:Value := ""
   ::oNE_TipoRelacionDR:Value := ""

   // Documento propietario (estos controles tambien muestran la factura).
   ::oNE_FolioFactura:Value := ::cFolioDocumento
   ::oNE_FechaFactura:Value := ::dFechaDocumento

   ::oBevel3:lEnabled          := .F.
   ::oBV_BtnsOkCancel:lEnabled := .F.

   ::oBrwDRs:Refresh()
   ::oBrwDRs:SetFocus( .T. )

RETURN NIL

//------------------------------------------------------------------------------
// Suma de lo ya aplicado en esta NC a la misma factura (mismo UUID; sin UUID,
// remision: mismo folio). nVeces (por referencia): renglones de esa factura que
// ya tienen el concepto cIdItem; nIguales (por referencia): de esos, los que
// ademas tienen el importe nImporte.
//------------------------------------------------------------------------------
METHOD AplicadoEnNC( cUUID, cFolio, cIdItem, nVeces, nImporte, nIguales ) CLASS TFormDetalleDR

   LOCAL nSuma    := 0
   LOCAL nRecNo
   LOCAL nPosItem := ::oSQLDoctosDR:FieldPos( "id_item_nc" )
   LOCAL lMisma

   nVeces   := 0
   nIguales := 0
   IF ::oSQLDoctosDR:RecCount() == 0
      RETURN 0
   ENDIF

   nRecNo := ::oSQLDoctosDR:RecNo()
   ::oSQLDoctosDR:GoTop()
   DO WHILE ! ::oSQLDoctosDR:Eof()
      IF ! Empty( cUUID )
         lMisma := Upper( DR_Txt( ::oSQLDoctosDR:uuid ) ) == Upper( cUUID )
      ELSE
         lMisma := Upper( DR_Txt( ::oSQLDoctosDR:folio_interno ) ) == Upper( cFolio )
      ENDIF
      IF lMisma
         IF HB_ISNUMERIC( ::oSQLDoctosDR:importe_aplicado_cxc )
            nSuma += ::oSQLDoctosDR:importe_aplicado_cxc
         ENDIF
         IF nPosItem > 0 .AND. ! Empty( cIdItem ) .AND. ;
            Upper( DR_Txt( ::oSQLDoctosDR:FieldGet( nPosItem ) ) ) == Upper( AllTrim( cIdItem ) )
            nVeces++
            IF HB_ISNUMERIC( nImporte ) .AND. HB_ISNUMERIC( ::oSQLDoctosDR:importe_aplicado_cxc ) .AND. ;
               Round( ::oSQLDoctosDR:importe_aplicado_cxc, 2 ) == Round( nImporte, 2 )
               nIguales++
            ENDIF
         ENDIF
      ENDIF
      ::oSQLDoctosDR:Skip()
   ENDDO
   ::oSQLDoctosDR:GoTo( nRecNo )

RETURN nSuma

//------------------------------------------------------------------------------
// NC de factura: columna "Concepto" en la lista de documentos (solo si la base
// ya tiene nom_item_nc, paso 18). Se hace lugar angostando la del UUID.
//------------------------------------------------------------------------------
METHOD AgregarColumnaConcepto() CLASS TFormDetalleDR

   IF ::lColConcepto .OR. ::oSQLDoctosDR:FieldPos( "nom_item_nc" ) == 0
      RETURN NIL
   ENDIF
   ::lColConcepto := .T.

   // Que quepa sin barra horizontal: 87 + 170 + 120 + 150 + 20 = 547.
   TRY
      ::oBrwDRs:aCols[ 2 ]:nWidth := 170
   CATCH
   END TRY

   WITH OBJECT TDBBrwColumn():New( ::oBrwDRs )
      :lParentFont := .F.
      :oFont       := TFont():Create( "Consolas", 11, 0, 400 )
      :cHeader     := "Concepto"
      :nWidth      := 150
      :oDataField  := "nom_item_nc"
      :Create()
   END

RETURN NIL

//------------------------------------------------------------------------------
// NC: total aplicado al pie de la lista, para compararlo con la nota antes de
// salir. Se actualiza al abrir, agregar y quitar. Solo relacionar: sin pie.
//------------------------------------------------------------------------------
METHOD MostrarTotalDR() CLASS TFormDetalleDR

   LOCAL nSuma := 0
   LOCAL nRecNo

   IF ! ::lConConcepto
      RETURN NIL
   ENDIF

   IF ::oSQLDoctosDR:RecCount() > 0
      nRecNo := ::oSQLDoctosDR:RecNo()
      ::oSQLDoctosDR:GoTop()
      DO WHILE ! ::oSQLDoctosDR:Eof()
         IF HB_ISNUMERIC( ::oSQLDoctosDR:importe_aplicado_cxc )
            nSuma += Round( ::oSQLDoctosDR:importe_aplicado_cxc, 2 )
         ENDIF
         ::oSQLDoctosDR:Skip()
      ENDDO
      ::oSQLDoctosDR:GoTo( nRecNo )
   ENDIF

   IF ! ::oBrwDRs:lFooter
      ::oBrwDRs:lFooter := .T.
   ENDIF
   ::oBrwDRs:aCols[ 2 ]:cFooter := "TOTAL"
   ::oBrwDRs:aCols[ 3 ]:cFooter := AllTrim( Transform( nSuma, "999,999,999.99" ) )

RETURN NIL

//------------------------------------------------------------------------------
//------------------------------------------------------------------------------
// Texto sin espacios de un valor que puede venir NIL (columna NULL en la BD)
// o de otro tipo. Sustituye a AllTrim() donde el dato no es seguro.
//------------------------------------------------------------------------------
STATIC FUNCTION DR_Txt( x )
   IF HB_ISCHAR( x )
      RETURN AllTrim( x )
   ENDIF
   IF x == NIL
      RETURN ""
   ENDIF
RETURN AllTrim( hb_ValToStr( x ) )

//------------------------------------------------------------------------------
// DR_NCAnteriores( cUUID, cFolioNC, @cDetalle ) -> nImporte
// Suma de lo que otras notas de crédito TIMBRADAS (tipo E, estatus T) aplicaron
// a la factura cUUID (det_complemento_pagos), sin contar la NC que se captura
// (cFolioNC). cDetalle: un renglón por NC con folio e importe.
// Sin JOIN: las tablas pueden tener collations distintas.
//------------------------------------------------------------------------------
STATIC FUNCTION DR_NCAnteriores( cUUID, cFolioNC, cDetalle )
   LOCAL aDR, hR, aNC, cFolio, xImp
   LOCAL hFolios := {=>}
   LOCAL nSuma   := 0

   cDetalle := ""
   IF Empty( cUUID )
      RETURN 0
   ENDIF

   aDR := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT folio_factura,importe_pago,importe_aplicado_cxc FROM det_complemento_pagos " + ;
      "WHERE id_empresa=? AND UPPER(TRIM(uuid))=? AND folio_factura<>?", ;
      AppData:cIDCompany, Upper( AllTrim( cUUID ) ), DR_Txt( cFolioNC ) ) )
   IF ! HB_ISARRAY( aDR ) .OR. Empty( aDR )
      RETURN 0
   ENDIF

   FOR EACH hR IN aDR
      cFolio := DR_Txt( hR[ "folio_factura" ] )
      xImp   := DR_Num( hR[ "importe_pago" ] )
      IF xImp <= 0
         xImp := DR_Num( hR[ "importe_aplicado_cxc" ] )
      ENDIF
      IF ! Empty( cFolio ) .AND. xImp > 0
         hFolios[ cFolio ] := IIF( HB_HHasKey( hFolios, cFolio ), hFolios[ cFolio ], 0 ) + xImp
      ENDIF
   NEXT

   FOR EACH cFolio IN hb_HKeys( hFolios )
      aNC := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT folio_factura FROM facturas_historico " + ;
         "WHERE id_empresa=? AND folio_factura=? AND tipo_comprobante='E' AND estatus='T' " + ;
         "AND uuid IS NOT NULL AND uuid<>'' LIMIT 1", ;
         AppData:cIDCompany, cFolio ) )
      IF HB_ISARRAY( aNC ) .AND. ! Empty( aNC )
         nSuma    += hFolios[ cFolio ]
         cDetalle += "   " + cFolio + "   " + AllTrim( Transform( hFolios[ cFolio ], "999,999,999.99" ) ) + CRLF
      ENDIF
   NEXT

RETURN Round( nSuma, 2 )

STATIC FUNCTION DR_YaEnLista( oDS, cUUID, cFolio )

   LOCAL nRecNo, lHay := .F.

   IF oDS:RecCount() == 0
      RETURN .F.
   ENDIF
   nRecNo := oDS:RecNo()
   oDS:GoTop()
   DO WHILE ! oDS:Eof()
      IF IIF( Empty( cUUID ), Upper( DR_Txt( oDS:folio_interno ) ) == Upper( cFolio ), ;
                              Upper( DR_Txt( oDS:uuid ) ) == Upper( cUUID ) )
         lHay := .T.
         EXIT
      ENDIF
      oDS:Skip()
   ENDDO
   oDS:GoTo( nRecNo )

RETURN lHay

//------------------------------------------------------------------------------
STATIC FUNCTION DR_Num( x )
   IF HB_ISNUMERIC( x )
      RETURN x
   ENDIF
   IF HB_ISCHAR( x )
      RETURN Val( x )
   ENDIF
RETURN 0