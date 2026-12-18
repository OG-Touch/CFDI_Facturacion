/*
 * Proyecto: CFDI_OREGANO
 * Fichero: BrwDetallePart
 idas.prg
 * Descripción:
 * Autor:
 * Fecha: 14/08/2017
 */

#include "Xailer.ch"

CLASS TFormItemsRemisiones FROM TDarkForm

   COMPONENT oBV_Items
   COMPONENT oBV_BtnsOkCancel
   COMPONENT oBevel2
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

   COMPONENT oSQLItems
   COMPONENT oBV_DatosGets
   COMPONENT oED_NombreItem
   COMPONENT oBtnBmp1
   COMPONENT oBtnBmp2
   COMPONENT oBevel4
   COMPONENT oLabel20
   COMPONENT oLabel26
   COMPONENT oLabel155
   COMPONENT oLabel23
   COMPONENT oLabel154
   COMPONENT oLabel160
   COMPONENT oLabel321
   COMPONENT oBevel5
   COMPONENT oED_IdItem
   COMPONENT oBevel6
   COMPONENT oED_Unidad
   COMPONENT oLabel322
   COMPONENT oBevel7
   COMPONENT oED_CantidadItem
   COMPONENT oBevel8
   COMPONENT oED_IvaConcepto
   COMPONENT oLabel22
   COMPONENT oLabel320
   COMPONENT oED_CostoItem
   COMPONENT oBevel9
   COMPONENT oED_DesctoItem
   COMPONENT oLabel161
   COMPONENT oED_PrecioDescto
   COMPONENT oBevel10
   COMPONENT oED_PrecioSinIVA
   COMPONENT oED_ImportePartida
   COMPONENT oLabel162
   COMPONENT oBtnOkPartida
   COMPONENT oBtnUndoPartida
   COMPONENT oBevel11
   COMPONENT oED_ClaveSAT
   COMPONENT oNE_NombreUnidad
   COMPONENT oBevel12
   COMPONENT oED_UnidadSAT
   COMPONENT oBevel14
   COMPONENT oBrwDetalle
   COMPONENT oBevel16
   COMPONENT oBevel15
   COMPONENT oLabel76
   COMPONENT oLabel77
   COMPONENT oLabel80
   COMPONENT oLabel79
   COMPONENT oLabel83
   COMPONENT oLabel78
   COMPONENT oNE_Sumatoria
   COMPONENT oBevel17
   COMPONENT oNE_PorCienDescto
   COMPONENT oNE_ImporteDescuento
   COMPONENT oNE_SubDescuento
   COMPONENT oBevel18
   COMPONENT oNE_PorCienIVA
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_SubIVA
   COMPONENT oNE_TotalGeneral
   COMPONENT oSQLDetalle
   COMPONENT oBevel19
   COMPONENT oBtnAddPartida
   COMPONENT oBtnDelPartida
   COMPONENT oBtnSalir

   DATA aCajas INIT {}
   DATA nCapturaItem,xFolioActual INIT 0
   DATA lCapturaSIA

   DATA lNotaCreditoAuto INIT .F.
   DATA cIdItemNC        INIT ""
   DATA nImporteNC       INIT 0
   DATA nIvaNC          INIT 0

   METHOD CreateForm()
   METHOD BtnCapturaClick( oSender )
   METHOD BtnCancelCapturaClick( oSender )
   METHOD ED_IdItemExit( oSender, oNextCtl )
   METHOD ED_IdItemKeyDown( oSender, nKey, nFlags )
   METHOD ED_IdItemBtnClick( oSender, Value )
   METHOD ED_CantidadItemExit( oSender, oNextCtl )
   METHOD ED_IvaConceptoExit( oSender, oNextCtl )
   METHOD ED_CostoItemExit( oSender, oNextCtl )
   METHOD ED_DesctoItemExit( oSender, oNextCtl )
   METHOD ED_UnidadSatBtnClick( oSender, Value )
   METHOD ED_UnidadSatExit( oSender, oNextCtl )
   METHOD BrwDetalleChange( oSender, lBookMarkChanged )
   METHOD FormInitialize( oSender )
   METHOD BtnCapturaClickOld()
   METHOD CalculaTotal()
   METHOD BtnAddPartidaClick( oSender )
   METHOD BtnSalirClick( oSender )
   METHOD FormShow( oSender )
   METHOD GrabarNotaCredito()
   METHOD ObtenerSiguienteFolioRemision()

ENDCLASS

#include "BrwPartidasRemisiones.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormItemsRemisiones

   Wait_On("Abriendo tablas y archivos DBF's..", "OreganoGourmet CFDI")
   ::oBV_DatosGets:lEnabled:= .F.
   ::oBV_BtnsOkCancel:lEnabled:= .F.
   ::nCapturaItem:= 0
   ::lCapturaSIA:= .F.
   WITH OBJECT ::oSQLDetalle
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM remisiones_detalle WHERE 0 ORDER BY folio_remision"
      :Close()
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         :Close()
         RETURN NIL
      ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormItemsRemisiones

  IF ::nCapturaItem==0
     WITH OBJECT ::oSQLDetalle
          :oDataSource:= AppData:oMySQLMain
          :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                     "FROM remisiones_detalle AS detalle " + ;
                     "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                     "WHERE '0'"
          :Close()
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                      :cLastError, "Error de conexion.." )
             RETURN NIL
          ENDIF
     END WITH
  ELSE
     WITH OBJECT ::oSQLDetalle
          :oDataSource:= AppData:oMySQLMain
          :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                     "FROM remisiones_detalle AS detalle " + ;
                     "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                     "WHERE detalle.id_empresa='"  + ::oParent:oParent:oSQLFacturas:id_empresa + "' AND " + ;
                     "detalle.folio_remision='" + ::oParent:oParent:oSQLFacturas:folio_remision + "'"
          :Close()
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                      :cLastError, "Error de conexion.." )
             RETURN NIL
          ENDIF
     END WITH
  ENDIF
  Wait_Off()
  ::oED_IdItem:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCapturaClick( oSender ) CLASS TFormItemsRemisiones

   LOCAL nSubTotal
   LOCAL nDescuento
   LOCAL nFolioRemision
   LOCAL nIVA
   LOCAL nPrecioIVA
   LOCAL nImporteIVA
   LOCAL cSQLQuery
   LOCAL oSQLEmpresas

   HB_SYMBOL_UNUSED( oSender )

   // -------------------------------------------------------------------------
   // Validaciones de la partida.
   // -------------------------------------------------------------------------
   IF Empty( ::oED_IdItem:Value )
      Wait_Off()
      AvisoGrande( "Es necesario que capture la Clave del Artículo..." )
      ::oED_IdItem:SetFocus()
      RETURN .F.
   ENDIF

   IF Empty( ::oED_UnidadSat:Value )
      Wait_Off()
      AvisoGrande( "Es necesario que capture la Unidad según el Catalogo del SAT..." )
      ::oED_UnidadSat:SetFocus()
      RETURN .F.
   ENDIF

   IF Empty( ::oED_NombreItem:Value )
      Wait_Off()
      AvisoGrande( "Es necesario que capture el nombre o descripción del Concepto..." )
      ::oED_NombreItem:SetFocus()
      RETURN .F.
   ENDIF

   IF ::oED_CostoItem:Value == 0
      Wait_Off()
      AvisoGrande( "El precio del Concepto es <CERO>, por favor verifique..." )
      ::oED_CostoItem:SetFocus()
      RETURN .F.
   ENDIF

   IF ::oED_CantidadItem:Value == 0
      Wait_Off()
      AvisoGrande( "El campo <Cantidad> del Concepto es <CERO>, por favor verifique..." )
      ::oED_CantidadItem:SetFocus()
      RETURN .F.
   ENDIF

   Wait_On( "Grabando registro en la base de datos..", ;
            "Oregano, Software" )

   IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
      ::oSQLDetalle:Cancel()
   ENDIF

   // -------------------------------------------------------------------------
   // Empresa.
   // -------------------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_empresas WHERE id_empresa=?", ;
      AppData:cIDCompany )

   oSQLEmpresas := AppData:oMySQLMain:Query( cSQLQuery )

   oSQLEmpresas:nCursorLocation := adUseClient
   oSQLEmpresas:nCursorType     := adOpenDynamic
   oSQLEmpresas:nLockType       := adLockOptimistic
   oSQLEmpresas:Open()

   IF ! oSQLEmpresas:lOpen .OR. oSQLEmpresas:RecCount() == 0

      Wait_Off()

      IF oSQLEmpresas != NIL
         oSQLEmpresas:End()
         oSQLEmpresas := NIL
      ENDIF

      AvisoGrande( "No fue posible recuperar los datos de la empresa.", ;
               "Remisiones" )

      RETURN .F.

   ENDIF

   // -------------------------------------------------------------------------
   // Primera partida: crear encabezado de la Remisión / NC.
   // -------------------------------------------------------------------------
   IF ::nCapturaItem == 0

      oSQLEmpresas:Refresh()

      // ----------------------------------------------------------------------
      // Cliente.
      // ----------------------------------------------------------------------
      IF ! Empty( AllTrim( ::oParent:oParent:oNE_CodeCliente:Value ) )

         cSQLQuery := ;
            "SELECT id_cliente,"       + ;
            "nif,"                     + ;
            "nombre_cliente,"          + ;
            "domicilio,"               + ;
            "no_interior,"             + ;
            "no_exterior,"             + ;
            "colonia,"                 + ;
            "cod_postal,"              + ;
            "localidad,"               + ;
            "municipio,"               + ;
            "estado,"                  + ;
            "precio,"                  + ;
            "pais,uso_cfdi "           + ;
            "FROM cat_clientes "       + ;
            "WHERE nif='" + ;
               ::oParent:oParent:oED_RFC:Value + "' AND " + ;
            "id_cliente='" + ;
               AllTrim( ::oParent:oParent:oNE_CodeCliente:Value ) + "'"

      ELSE

         cSQLQuery := ;
            "SELECT id_cliente,"       + ;
            "nif,"                     + ;
            "nombre_cliente,"          + ;
            "domicilio,"               + ;
            "no_interior,"             + ;
            "no_exterior,"             + ;
            "colonia,"                 + ;
            "cod_postal,"              + ;
            "localidad,"               + ;
            "municipio,"               + ;
            "estado,"                  + ;
            "precio,"                  + ;
            "pais,uso_cfdi "           + ;
            "FROM cat_clientes "       + ;
            "WHERE nif='" + ;
               AllTrim( ::oParent:oParent:oED_RFC:Value ) + "'"

      ENDIF

      WITH OBJECT ::oParent:oParent:oSQLClientes

         :oDataSource := AppData:oMySQLMain
         :cSelect     := cSQLQuery

         :Close()
         :lOpen := .T.

      END WITH

      // ----------------------------------------------------------------------
      // El encabezado sólo se crea cuando está en AddNew().
      // ----------------------------------------------------------------------
      IF ::oParent:oParent:oSQLFacturas:lOnAppend()

         // -------------------------------------------------------------------
         // Consecutivo exclusivo de Remisiones.
         //
         // Remisión normal y NC administrativa comparten:
         //
         //    cat_empresas.fol_remision
         //
         // Nunca se utiliza fol_facturas.
         // -------------------------------------------------------------------
         nFolioRemision := ::ObtenerSiguienteFolioRemision()

         IF nFolioRemision <= 0

            Wait_Off()

            oSQLEmpresas:End()
            oSQLEmpresas := NIL

            AvisoGrande( ;
               "No fue posible obtener el siguiente folio de Remisión.", ;
               "Remisiones" )

            RETURN .F.

         ENDIF

         // El consecutivo pudo modificar cat_empresas.
         oSQLEmpresas:Refresh()

         // -------------------------------------------------------------------
         // Construir folio definitivo.
         // -------------------------------------------------------------------
         IF ! Empty( oSQLEmpresas:serie_factura )

            ::oParent:oParent:oSQLFacturas:serie := ;
               oSQLEmpresas:serie_factura

            ::oParent:oParent:oSQLFacturas:folio_remision := ;
               AllTrim( oSQLEmpresas:serie_factura ) + ;
               StrZero( nFolioRemision, 8 )

            ::xFolioActual := ;
               AllTrim( oSQLEmpresas:serie_factura ) + ;
               StrZero( nFolioRemision, 8 )

         ELSE

            ::oParent:oParent:oSQLFacturas:serie := ""

            ::oParent:oParent:oSQLFacturas:folio_remision := ;
               StrZero( nFolioRemision, 8 )

            ::xFolioActual := ;
               StrZero( nFolioRemision, 8 )

         ENDIF

         // Folio de la remision en captura: lo usan los totales aunque la lista
         // se refresque y quede en otra remision (otra estacion grabando).
         ::oParent:oParent:cFolioCaptura := ::xFolioActual
         ::oParent:oParent:dFechaCaptura := ::oParent:oParent:oED_FechaFactura:Value

         // -------------------------------------------------------------------
         // Encabezado.
         // -------------------------------------------------------------------
         ::oParent:oParent:oSQLFacturas:ID_EMPRESA := ;
            AppData:cIDCompany

         ::oParent:oParent:oSQLFacturas:FECHA_REMISION := ;
            ::oParent:oParent:oED_FechaFactura:Value

         ::oParent:oParent:oSQLFacturas:HORA_REMISION := ;
            Time()

         ::oParent:oParent:oSQLFacturas:ID_CLIENTE := ;
            ::oParent:oParent:oNE_CodeCliente:Value

         ::oParent:oParent:oSQLFacturas:RFC_CLIENTE := ;
            IF( Empty( ::oParent:oParent:oSQLClientes:nif ) .OR. ;
                ::oParent:oParent:oSQLClientes:nif == NIL, ;
                "", ;
                ::oParent:oParent:oSQLClientes:nif )

         ::oParent:oParent:oSQLFacturas:TIPO_CFDI := ;
            "Normal"

         ::oParent:oParent:oSQLFacturas:ESTATUS := ;
            "P"

         ::oParent:oParent:oSQLFacturas:SEND_EMAIL := ;
            "N"

         ::oParent:oParent:oSQLFacturas:VIGENTE := ;
            "S"

         ::oParent:oParent:oSQLFacturas:FECHA_VENTA := ;
            Date()

         ::oParent:oParent:oSQLFacturas:TIPO_FACTURA := ;
            "Clientes"

         ::oParent:oParent:oSQLFacturas:FECHA_PAGO := ;
            Date()

         // -------------------------------------------------------------------
         // Datos del cliente.
         // -------------------------------------------------------------------
         IF ::oParent:oParent:oSQLClientes:RecCount() > 0

            ::oParent:oParent:oSQLFacturas:nom_cliente := ;
               ::oParent:oParent:oSQLClientes:nombre_cliente

            ::oParent:oParent:oSQLFacturas:dom_cliente := ;
               ::oParent:oParent:oSQLClientes:domicilio

            ::oParent:oParent:oSQLFacturas:num_int_cliente := ""
            ::oParent:oParent:oSQLFacturas:num_ext_cliente := ""

            ::oParent:oParent:oSQLFacturas:col_cliente := ;
               ::oParent:oParent:oSQLClientes:colonia

            ::oParent:oParent:oSQLFacturas:codpos_cliente := ;
               ::oParent:oParent:oSQLClientes:cod_postal

            ::oParent:oParent:oSQLFacturas:loc_cliente := ;
               ::oParent:oParent:oSQLClientes:localidad

            ::oParent:oParent:oSQLFacturas:mun_cliente := ;
               ::oParent:oParent:oSQLClientes:municipio

            ::oParent:oParent:oSQLFacturas:edo_cliente := ;
               ::oParent:oParent:oSQLClientes:estado

         ENDIF

         // -------------------------------------------------------------------
         // Nota de Crédito administrativa.
         //
         // Nace PENDIENTE y todavía NO afecta CxC.
         // -------------------------------------------------------------------
         IF ::oParent:oParent:oCbxTipoRemision:nIndex == 3

            ::oParent:oParent:oSQLFacturas:tipo_comprobante := ;
               "NC"

            ::oParent:oParent:oSQLFacturas:estatus := ;
               "PENDIENTE"

         ENDIF

         // -------------------------------------------------------------------
         // Grabar encabezado.
         //
         // Si falla aquí NO debemos continuar creando remisiones_detalle.
         // -------------------------------------------------------------------
         IF ! ::oParent:oParent:oSQLFacturas:Update()

            Wait_Off()

            oSQLEmpresas:End()
            oSQLEmpresas := NIL

            AvisoGrande( ;
               "No fue posible grabar el encabezado de la Remisión." + ;
               HB_EOL() + ;
               ::oParent:oParent:oSQLFacturas:cLastError, ;
               "Remisiones" )

            RETURN .F.

         ENDIF

      ENDIF

   ELSE

      ::xFolioActual := ;
         ::oParent:oParent:oSQLFacturas:folio_remision

   ENDIF

   // -------------------------------------------------------------------------
   // Calcular descuento e IVA de la partida.
   // -------------------------------------------------------------------------
   nDescuento  := 0
   nPrecioIVA  := 0
   nImporteIVA := 0
   nSubTotal   := 0

   IF ::oED_DesctoItem:Value > 0

      IF ::oED_IvaConcepto:Value > 0

         nIVA := 1 + ( ::oED_IvaConcepto:Value / 100 )

         nPrecioIVA := ;
            ::oED_PrecioDescto:Value / nIVA

         nIVA := ;
            ::oED_IvaConcepto:Value / 100

         nImporteIVA := ;
            nPrecioIVA * nIVA

         nImporteIVA := ;
            nImporteIVA * ::oED_CantidadItem:Value

         nDescuento := ;
            ::oED_CostoItem:Value - ;
            ::oED_PrecioDescto:Value

         nSubTotal := ;
            ::oED_ImportePartida:Value - nDescuento

      ELSE

         nPrecioIVA  := 0
         nImporteIVA := 0
         nSubTotal   := ::oED_ImportePartida:Value

      ENDIF

   ELSE

      IF ::oED_IvaConcepto:Value > 0

         nIVA := ;
            1 + ( ::oED_IvaConcepto:Value / 100 )

         nPrecioIVA := ;
            ::oED_CostoItem:Value / nIVA

         nImporteIVA := ;
            nPrecioIVA * ;
            ( ::oED_IvaConcepto:Value / 100 )

         nImporteIVA := ;
            nImporteIVA * ::oED_CantidadItem:Value

         nSubTotal := ;
            ::oED_ImportePartida:Value

      ELSE

         nPrecioIVA  := 0
         nImporteIVA := 0

      ENDIF

   ENDIF

   // -------------------------------------------------------------------------
   // Grabar detalle.
   // -------------------------------------------------------------------------
   ::oSQLDetalle:AddNew()

   ::oSQLDetalle:id_empresa := ;
      AppData:cIDCompany

   ::oSQLDetalle:fecha_remision := ;
      ::oParent:oParent:oED_FechaFactura:Value

   ::oSQLDetalle:folio_remision := ;
      ::xFolioActual

   ::oSQLDetalle:id_item := ;
      ::oED_IdItem:Value

   ::oSQLDetalle:nom_item := ;
      ::oED_NombreItem:Value

   ::oSQLDetalle:unidad := ;
      ::oED_Unidad:cText

   ::oSQLDetalle:unidad_sat := ;
      ::oED_UnidadSat:Value

   ::oSQLDetalle:clave_sat := ;
      ::oED_ClaveSAT:Value

   ::oSQLDetalle:tipo_iva := ;
      "IVA Incluido"

   ::oSQLDetalle:cantidad := ;
      ::oED_CantidadItem:Value

   ::oSQLDetalle:precio := ;
      IIF( ::lNotaCreditoAuto, ;
           Round( nPrecioIVA, 2 ), ;
           ::oED_CostoItem:Value )

   ::oSQLDetalle:precio_iva := ;
      ::oED_PrecioSinIVA:Value

   ::oSQLDetalle:precio_descto := ;
      ::oED_PrecioDescto:Value

   ::oSQLDetalle:subtotal := ;
       IIF( ::lNotaCreditoAuto, ;
            Round( ::oED_ImportePartida:Value - nImporteIVA, 2 ), ;
            ::oED_ImportePartida:Value )

   ::oSQLDetalle:total := ;
      ::oED_ImportePartida:Value

   ::oSQLDetalle:descto1 := ;
      ::oED_DesctoItem:Value

   ::oSQLDetalle:descuento := ;
      nDescuento

   ::oSQLDetalle:subtotal_descuentos := ;
      nDescuento * ::oED_CantidadItem:Value

   ::oSQLDetalle:subtotal_coniva := ;
      nPrecioIVA * ::oED_CantidadItem:Value

   ::oSQLDetalle:iva_importe := ;
      nImporteIVA

   ::oSQLDetalle:iva_porciento := ;
      ::oED_IvaConcepto:Value

   IF ! ::oSQLDetalle:Update()

      Wait_Off()

      oSQLEmpresas:End()
      oSQLEmpresas := NIL

      AvisoGrande( ;
         "No fue posible grabar el detalle de la Remisión." + ;
         HB_EOL() + ;
         ::oSQLDetalle:cLastError, ;
         "Remisiones" )

      RETURN .F.

   ENDIF

   oSQLEmpresas:End()
   oSQLEmpresas := NIL

   ::nCapturaItem := ::nCapturaItem + 1

   // -------------------------------------------------------------------------
   // Limpiar captura.
   // -------------------------------------------------------------------------
   ::oED_IdItem:Value          := Space( 20 )
   ::oED_CantidadItem:Value    := 1
   ::oED_CostoItem:Value       := 0
   ::oED_DesctoItem:Value      := 0
   ::oED_UnidadSat:Value       := ""
   ::oED_ClaveSAT:Value        := ""
   ::oED_Unidad:Value          := ""
   ::oNE_NombreUnidad:Value    := ""
   ::oED_NombreItem:Value      := ""
   ::oED_PrecioDescto:Value    := 0.00
   ::oED_PrecioSinIVA:Value    := 0.00
   ::oED_ImportePartida:Value  := 0.00

   Wait_Off()

   ::CalculaTotal( .T. )

   // -------------------------------------------------------------------------
   // Primera partida: abrir detalle definitivo del documento.
   // -------------------------------------------------------------------------
   IF ::nCapturaItem == 1

      WITH OBJECT ::oParent:oParent:oSQLDetalle

         :Close()

         :oDataSource := AppData:oMySQLMain

         :cSelect := ;
            "SELECT detalle.*,items.nombre_item " + ;
            "FROM remisiones_detalle AS detalle " + ;
            "LEFT JOIN cat_articulos AS items " + ;
            "ON detalle.id_item=items.id_item " + ;
            "WHERE detalle.id_empresa='" + ;
               AppData:cIDCompany + "' AND " + ;
            "detalle.folio_remision='" + ;
               ::xFolioActual + "'"

         :lOpen := .T.

         IF ! :lOpen

            Wait_Off()

            AvisoGrande( ;
               "ERROR: No es posible abrir el archivo de Detalle de Facturas" + ;
               HB_EOL() + ;
               :cLastError, ;
               "Error de conexion.." )

            RETURN .F.

         ENDIF

      END WITH

      ::oParent:oParent:oBrwDetalle:Refresh()

   ELSE

      ::oParent:oParent:oSQLDetalle:Refresh()
      ::oParent:oParent:oBrwDetalle:Refresh()

   ENDIF

   ::oED_IdItem:nMaxLength := 20
   ::oED_IdItem:Value      := Space( 20 )
   ::oED_IdItem:SetFocus()

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnCapturaClickOld( oSender ) CLASS TFormItemsRemisiones
  LOCAL nFolCompra, nSubTotal, nImpTotal, nImpAuxi, nDescto1, nDescto2
  LOCAL nDescuentos, nNumCuenta, cNumCompra, nCostoReal
  LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, oEmpresa
  LOCAL aLastFolios, nFolio, nLen, aFolios, nLastFolio,nImporte

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
  IF EMPTY( ::oED_IdItem:value )
     Wait_Off()
     AvisoGrande( "Es necesario que capture la Clave del Artículo..." )
     ::oED_IdItem:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_UnidadSat:Value)
     Wait_Off()
     AvisoGrande( "Es necesario que capture la Unidad según el Catalogo del SAT..." )
     ::oED_UnidadSat:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_NombreItem:Value)
     Wait_Off()
     AvisoGrande( "Es necesario que capture el nombre o descripción del Concepto..." )
     ::oED_NombreItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CostoItem:Value=0
     Wait_Off()
     AvisoGrande( "El precio del Concepto es <CERO>,por favor verifique..." )
     ::oED_CostoItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CantidadItem:Value=0
     Wait_Off()
     AvisoGrande( "El campo <Cantidad> del Concepto es <CERO>,por favor verifique..." )
     ::oED_CantidadItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:Cancel()
  ENDIF
  cSQLQuery:= "SELECT id_item,nombre_item FROM cat_articulos "+ ;
              "WHERE id_item='" + ::oED_IdItem:value + "'"
  aItem:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  IF ( aItem == NIL ) .OR. ( Len( aItem ) = 0 )
     Wait_Off()
     AvisoGrande("Artículo NO existe en la tabla... por favor verifique")
     RETURN .F.
  ENDIF
  cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
  oEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
  oEmpresa:Open()
  IF ::nCapturaItem == 0
     IF ::oParent:oSQLFacturas:lOnAppend()
        ::oSQLEmpresas:refresh()
        nFolioFactura:= ::oSQLEmpresas:FOL_FACTURAS + 1
        nLastFolio:= 0
        cSQLQuery:= "SELECT id_empresa,folio_remision FROM remisiones_historico "+;
                    "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                    "ORDER BY id_empresa,folio_remision"
        aLastFolios:= AppData:oMySQLMain:QueryArray( cSQLQuery )
        nLen:= Len( aLastFolios)
        IF nLen > 0
           FOR EACH aFolios IN aLastFolios
               IF aFolios[1]==AppData:cIDCompany
                  aFolios[2]:= Val(aFolios[2])
               ENDIF
           NEXT
           aLastFolios:= ASORT( aLastFolios,, , { | a1,a2 | a1[2] < a2[2] } )
           FOR EACH aFolios IN aLastFolios
               IF aFolios[1] == AppData:cIDCompany
                  nLastFolio:= aFolios[2]
               ENDIF
           NEXT
           IF nLastFolio > nFolioFactura
              nFolioFactura := nLastFolio
           ELSE
              IF nLastFolio==nFolioFactura
                 nFolioFactura := nLastFolio+1
              ENDIF
           ENDIF
        ENDIF
        ::oSQLEmpresas:Edit()
        ::oSQLEmpresas:FOL_FACTURAS:= nFolioFactura
        ::oSQLEmpresas:Update()
        ::oParent:oSQLFacturas:ID_CLIENTE := ::oNE_ClaveCliente:Value
        ::oParent:oSQLFacturas:folio_remision:= StrZero(nFolioFactura,8)
        IF ::oCbxTipoIvaPartida:nIndex=3 .OR. ::oCbxTipoIvaPartida:cText= "Sin IVA"
           ::oParent:oSQLFacturas:IVA_PORCIENTO:= 0
           ::oParent:oSQLFacturas:IVA:= 0
        ENDIF
        IF aClientes != NIL
           IF Len(aClientes) > 0
              ::oParent:oSQLFacturas:nom_cliente:= aClientes[1, 3]
              ::oParent:oSQLFacturas:dom_cliente:= aClientes[1, 4]
              ::oParent:oSQLFacturas:num_int_cliente:= aClientes[1, 5]
              ::oParent:oSQLFacturas:num_ext_cliente:= aClientes[1, 6]
              ::oParent:oSQLFacturas:col_cliente:= aClientes[1, 7]
              ::oParent:oSQLFacturas:codpos_cliente:= aClientes[1, 8]
              ::oParent:oSQLFacturas:loc_cliente:= aClientes[1, 9]
              ::oParent:oSQLFacturas:mun_cliente:= aClientes[1,10]
              ::oParent:oSQLFacturas:edo_cliente:= aClientes[1,11]
           ENDIF
        ENDIF
        ::oParent:oSQLFacturas:Update()
     ENDIF
     WITH OBJECT ::oSQLDetalle
          :oDataSource:= AppData:oMySQLMain
          :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                     "FROM remisiones_detalle AS detalle " + ;
                     "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                     "WHERE detalle.id_empresa='"  + ::oParent:oSQLFacturas:id_empresa + "' " + ;
                     "AND detalle.folio_remision='" + ::oParent:oSQLFacturas:folio_remision + "' ORDER BY id_empresa,folio_remision"
          :Close()
          :lOpen:= .T.
          IF !:lOpen
             Wait_Off()
             AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                      :cLastError, "Error de conexion.." )
             RETURN NIL
          ENDIF
     END WITH
  ENDIF
  ::oSQLDetalle:AddNew()
  ::oSQLDetalle:id_empresa:= ::oParent:oSQLFacturas:id_empresa
  ::oSQLDetalle:folio_remision:= ::oParent:oSQLFacturas:folio_remision
  ::oSQLDetalle:fecha_remision:= ::oParent:oSQLFacturas:fecha_remision
  ::oSQLDetalle:id_item:= ::oED_IdItem:Value
  ::oSQLDetalle:nom_item:= ::oED_NombreItem:Value
  ::oSQLDetalle:unidad:= ::oED_Unidad:cText
  ::oSQLDetalle:unidad_sat:= ::oED_UnidadSat:Value
  ::oSQLDetalle:clave_sat:= ::oED_ClaveSAT:Value
  ::oSQLDetalle:tipo_iva:= ::oCbxTipoIvaPartida:cText
  ::oSQLDetalle:cantidad:= ::oED_CantidadItem:Value
  ::oSQLDetalle:precio:= ::oED_CostoItem:Value
  ::oSQLDetalle:precio_iva:= ::oED_PrecioIVA:Value
  ::oSQLDetalle:precio_descto:= ::oED_PrecioDescto:Value
  ::oSQLDetalle:subtotal:= ::oED_CostoItem:Value * ::oED_CantidadItem:Value
  ::oSQLDetalle:total:= ::oED_CostoItem:Value * ::oED_CantidadItem:Value
  IF ::oED_DesctoItem:Value>0
     ::oSQLDetalle:descto1:= ::oED_DesctoItem:Value
     ::oSQLDetalle:descuento:= ::oED_CostoItem:Value-::oED_PrecioDescto:Value
     ::oSQLDetalle:subtotal_descuentos:= ::oED_PrecioDescto:Value * ::oED_CantidadItem:Value
  ELSE
     ::oSQLDetalle:descto1:= 0
     ::oSQLDetalle:descuento:= 0
     ::oSQLDetalle:subtotal_descuentos:= 0
  ENDIF
  IF ::oCbxTipoIvaPartida:cText= "Sin IVA"
     ::oSQLDetalle:subtotal_coniva:= 0
     ::oSQLDetalle:iva_importe:= 0
  ELSEIF ::oCbxTipoIvaPartida:cText= "IVA Incluido"
     nIVA:= (::oED_CostoItem:Value * ::oED_CantidadItem:Value)-(::oED_PrecioIVA:Value*::oED_CantidadItem:Value)
     ::oSQLDetalle:subtotal_coniva:= ::oED_PrecioIVA:Value * ::oED_CantidadItem:Value
     ::oSQLDetalle:iva_importe:= nIVA
     ::oSQLDetalle:iva_porciento:= ::oED_IVA:Value
  ELSE
  ENDIF
  ::oSQLDetalle:Update()
  Wait_Off()
  ::nCapturaItem:= ::nCapturaItem + 1
  ::lAddItems:= .T.
  ::oBtnDelItem:lEnabled  := .F.
  ::oBtnNotasItem:lEnabled:= .F.
  ::oBtnObs:lEnabled:= .F.
  ::oBtnDescuento:lEnabled:=.F.
  ::oBtnComplementoINE:lEnabled:= .F.

  ::oED_IdItem:Value  := Space(20)
  ::oED_CantidadItem:Value:= 1
  ::oED_CostoItem:value:= 0
  ::oED_DesctoItem:value:= 0
  ::oED_UnidadSat:Value:= ""
  ::oED_ClaveSAT:Value:= ""
  ::oED_Unidad:Value:= "No Aplica"
  ::oCbxTipoIvaPartida:cText:= "IVA Incluido"
  ::oCbxTipoIvaPartida:nIndex:= 1
  ::oED_NombreItem:Value:= Space(50)
  ::oED_PrecioDescto:Value:= 0.00
  ::oED_PrecioIVA:Value:= 0.00
  ::oED_ImportePartida:Value:= 0.00
  ::oED_IdItem:SetFocus()
  ::RequestState()

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormItemsRemisiones
  LOCAL nSuma, nSubTotal, nDescuentos, nIva, nTotal, aItems, aDetalle, cQuery, nTotFlete, nIvaFlete
  LOCAL nFactorFlete, nFactorUtilidad, nCostoReal, nPrecioSugerido, nUtilidad

  Wait_On( "Actualizando datos en el servidor... por favor espere un momento" )
  IF ! ConnectSesionBD()
      Wait_Off()
      AvisoGrande( "LA CONEXION CON EL SERVIDOR SE PERDIO..(MySQL)", "SoftAdmin" )
      RETURN .F.
  ENDIF
  IF ::oSqlDetalle:lOnAppend()
     ::oSqlDetalle:Cancel()
  ENDIF
  IF ::oSqlDetalle:lOnEdit()
     ::oSqlDetalle:Cancel()
  ENDIF
  Wait_Off()
  ::oBrwDetalle:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemExit( oSender, oNextCtl ) CLASS TFormItemsRemisiones
  LOCAL oWait, cID_Item, oSQLItems, cSQLQuery, nFieldPos,cMedida,aUnidades

  IF !EMPTY( Alltrim(oSender:value) )
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_DesctoItem .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_NombreItem
      ELSE
         IF oNextCtl == ::oFolderPage8
            RETURN NIL
         ENDIF
         ::oBtnUndoPartida:Click()
         oNextCtl:SetFocus()
         RETURN NIL
      ENDIF
      oSender:value:= Upper(oSender:value)
      Wait_On("Buscando coincidencias de conceptos..","Conexión")
      IF ::lCapturaSIA
         AppData:oDbfDSItems:OrdSetFocus(1)
         IF !AppData:oDbfDSItems:Seek( Alltrim(oSender:value) )
            Wait_Off()
            WITH OBJECT TFormHlpArticulos():New(Self)
                 :oFolderItems:nIndex:= 4
                 IF !Empty( ::oED_IdItem:Value )
                    :oEditBuscar:Value:= AllTrim(::oED_IdItem:Value)
                 ENDIF
                 :ShowModal()
                 IF :nModalResult = mrOK
                    oSender:Value:= PadR( :cID_Item ,20)
                    ::oED_NombreItem:Value:= :cNOM_Item
                    ::oED_CostoItem:Value:= :nPU_Item
                 ENDIF
            END WITH
            oSender:SetFocus(.T.)
            RETURN .F.
         ENDIF
         IF AppData:oDbfDSItems:unidad_sat==NIL .OR. Empty(AppData:oDbfDSItems:unidad_sat)
            AvisoGrande("EL Concepto o artículo no tiene <unidad> SAT")
            oSender:SetFocus(.T.)
            RETURN .F.
         ENDIF
         IF AppData:oDbfDSItems:clave_sat==NIL .OR. Empty(AppData:oDbfDSItems:clave_sat)
            AvisoGrande("EL Concepto o artículo no tiene <clave> SAT")
            oSender:SetFocus(.T.)
            RETURN .F.
         ENDIF
         IF AppData:oDbfDSItems:FieldExist("DESCRIPCIO")
            ::oED_NombreItem:value:= AppData:oDbfDSItems:descripcio
         ELSEIF AppData:oDbfDSItems:FieldExist("TITULO")
            ::oED_NombreItem:value:= AppData:oDbfDSItems:titulo
         ENDIF
         ::oED_CostoItem:Value:= AppData:oDbfDSItems:precio
         ::oED_UnidadSat:Value:= AppData:oDbfDSItems:unidad_sat
         ::oED_ClaveSAT:Value:= AppData:oDbfDSItems:clave_sat
         cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
                     "id_unidad='"+AllTrim(AppData:oDbfDSItems:unidad_sat)+ "'"
         aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
         IF ValType(aUnidades)="A"
            IF Len( aUnidades ) > 0
               ::oNE_NombreUnidad:Value:= aUnidades[1,1]
               ::oED_UnidadSat:cTooltipTitle:=aUnidades[1,1]
               ::oED_UnidadSat:cTooltip:=aUnidades[1,2]
            ENDIF
         ENDIF
      ELSE
         MySQLPingSesionBD()
         oSender:value:= AllTrim(Upper( oSender:value ))
         cSQLQuery:= "SELECT * FROM cat_articulos WHERE id_item='" + AllTrim(oSender:value) + "'"
         WITH OBJECT ::oSQLItems
              :Close()
              :oDataSource:= AppData:oMySqlMain
              :cSelect:= cSQLQuery
              :lOpen:= .T.
         END
         Wait_Off()
         IF ::oSQLItems:RecCount()== 0
            WITH OBJECT TFormHlpArticulos():New(Self)
                 :oFP_Unidades:lEnabled:= .F.
                 :oFP_Sat:lEnabled:= .F.
                 :oFP_Unidades:lEnabled:= .F.
                 // :oFP_SIA:lEnabled:= .F.
                 :oFolderItems:nIndex:= 1
                 IF !Empty( oSender:Value )
                    :oEditBuscar:Value:= AllTrim(oSender:Value)
                 ENDIF
                 :ShowModal()
                 IF :nModalResult = mrOK
                    oSender:Value:= PadR( :cID_Item ,20)
                    ::oED_NombreItem:Value:= :cNOM_Item
                    ::oED_CostoItem:Value:= :nPU_Item
                 ENDIF
            END WITH
            oSender:SetFocus(.T.)
            RETURN .F.
         ENDIF
         Wait_Off()
         cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
                     "id_unidad='"+::oSQLItems:unidad_sat+ "'"
         aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
         ::oED_NombreItem:value:= ::oSQLItems:nombre_item
         ::oED_CostoItem:Value:= ::oSQLItems:precio1
         ::oED_UnidadSat:Value:= ::oSQLItems:unidad_sat
         ::oED_ClaveSAT:Value:= ::oSQLItems:clave_sat
         IF ValType(aUnidades)="A"
            IF Len( aUnidades ) > 0
               ::oNE_NombreUnidad:Value:= aUnidades[1,1]
               ::oED_UnidadSat:cTooltipTitle:=aUnidades[1,1]
               ::oED_UnidadSat:cTooltip:=aUnidades[1,2]
            ENDIF
         ENDIF
      ENDIF
      Wait_Off()
  ELSE
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_DesctoItem .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_NombreItem
         AvisoGrande( "ES NECESARIO CAPTURAR UN CODIGO DE CONCEPTO...")
         oSender:SetFocus(.T.)
         RETURN .F.
     ENDIF
  ENDIF
  oSender:SetFocus(.T.)

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_IdItemKeyDown( oSender, nKey, nFlags ) CLASS TFormItemsRemisiones

  IF nKey == VK_ESCAPE
     ::oBtnUndoPartida:Click()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemBtnClick( oSender, Value ) CLASS TFormItemsRemisiones

   WITH OBJECT TFormHlpArticulos():New(Self)
        :oFP_Unidades:lEnabled:= .F.
        IF ::lCapturaSIA
           :oFolderItems:nIndex:= 4
        ELSE
           :oFolderItems:nIndex:= 1
        ENDIF
        IF !Empty( oSender:Value )
           :oEditBuscar:= AllTrim(oSender:Value)
        ENDIF
        :ShowModal()
        IF :nModalResult = mrOK
           oSender:Value:= PadR(:cID_item,20)
           ::oED_NombreItem:Value:= :cNOM_Item
           ::oED_CostoItem:Value:= :nPU_Item
           ::oED_Unidad:Value:= :cUNI_Item
        ENDIF
   END WITH
   oSender:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CantidadItemExit( oSender, oNextCtl ) CLASS TFormItemsRemisiones
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte

   IF oNextCtl == ::oBtnUndoPartida
      RETURN NIL
   ENDIF
   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oED_IvaConcepto:Value > 0
            nIVA:=  1 + ( ::oED_IvaConcepto:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIVA
         ELSE
            nImporte:= ::oED_PrecioDescto:Value
         ENDIF
         ::oED_PrecioSinIVA:Value:= nImporte
      ENDIF
   ELSE
      nIVA:= 0
      nImporte:= 0
      IF ::oED_IvaConcepto:Value > 0
         nIVA:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIVA
      ELSE
         nImporte:= ::oED_CostoItem:Value
      ENDIF
      ::oED_PrecioDescto:Value:= 0
      ::oED_PrecioSinIVA:Value:= nImporte
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IvaConceptoExit( oSender, oNextCtl ) CLASS TFormItemsRemisiones
   LOCAL nPrecioDescto,nImpDescto,nIva,nImporte

   IF oNextCtl == ::oBtnUndoPartida
      RETURN NIL
   ENDIF
   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oED_IvaConcepto:Value > 0
            nIva:=  1 + ( ::oED_IvaConcepto:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIva
         ELSE
            nImporte:= ::oED_PrecioDescto:Value
         ENDIF
         ::oED_PrecioSinIVA:Value:= nImporte
      ENDIF
   ELSE
      nIva:= 0
      nImporte:= 0
      IF ::oED_IvaConcepto:Value > 0
         nIva:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIva
      ELSE
         nImporte:= ::oED_CostoItem:Value
      ENDIF
      ::oED_PrecioDescto:Value:= 0
      ::oED_PrecioSinIVA:Value:= nImporte
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CostoItemExit( oSender, oNextCtl ) CLASS TFormItemsRemisiones
   LOCAL nImpDescto,nPrecioDescto,nIva,nImporte

   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         ::oED_PrecioSinIVA:Value:= nPrecioDescto * ::oED_CantidadItem:Value
      ENDIF
   ELSE
      nIva:=  1 + ( ::oED_IvaConcepto:Value / 100 )
      nImporte:= ::oED_CostoItem:Value / nIva
      ::oED_PrecioDescto:Value:= 0
      ::oED_PrecioSinIVA:Value:= nImporte * ::oED_CantidadItem:Value
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_DesctoItemExit( oSender, oNextCtl ) CLASS TFormItemsRemisiones
   LOCAL nPrecioDescto,nImpDescto,nIva,nImporte

   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oED_IvaConcepto:Value > 0
            nIva:=  1 + ( ::oED_IvaConcepto:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIva
         ELSE
            nImporte:= ::oED_PrecioDescto:Value
         ENDIF
         ::oED_PrecioSinIVA:Value:= nImporte
      ENDIF
   ELSE
      nIva:= 0
      nImporte:= 0
      IF ::oED_IvaConcepto:Value > 0
         nIva:=  1 + ( ::oED_IvaConcepto:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIva
      ELSE
         nImporte:= ::oED_CostoItem:Value
      ENDIF
      ::oED_PrecioDescto:Value:= 0
      ::oED_PrecioSinIVA:Value:= nImporte
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormItemsRemisiones

   WITH OBJECT TFormHlpArticulos():New(Self)
        :oFP_Items:lEnabled:= .F.
        :oFP_Sat:lEnabled:= .F.
        :oFolderItems:nIndex:= 3
        :oBtnNew:lEnabled:= .F.
        :oBtnEdit:lEnabled:= .F.
        :oBtnErase:lEnabled:= .F.
        :oEditBuscar:Value:= oSender:Value
        :ShowModal()
        IF :nModalResult = mrOK
           oSender:Value:= PadR(:cID_item,20)
        ENDIF
        :Close()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormItemsRemisiones
  LOCAL cSQLQuery,cUnidad

  IF !EMPTY( Alltrim(oSender:value) )
     IF oNextCtl == ::oBtnUndoPartida
        RETURN NIL
     ENDIF
     cSQLQuery:= "SELECT id_unidad FROM cat_unidades_sat "+;
                 "WHERE id_unidad='"+AllTrim(oSender:value)+"'"
     cUnidad:= AppData:oMySQLMain:QueryValue(cSQLQuery)
     IF cUnidad=NIL
        AvisoGrande( "UNIDAD NO EXISTE EN EL CATALOGO DE SAT", "No existe Unidad" )
        RETURN .F.
     ENDIF
  ENDIF
  ::oBtnOkPartida:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleChange( oSender, lBookMarkChanged ) CLASS TFormItemsRemisiones

   // ::oLB_DescripItem:cText := ::oSQLDetalle:DESCRIPCION_ITEM

RETURN NIL

//------------------------------------------------------------------------------
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormItemsRemisiones
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, oSQLCliente
   LOCAL cImporte,cEntero,cDecimal,cSubTotalIVA

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   ::oNE_PorCienDescto:Value:= ::oParent:oParent:oSQLFacturas:descto1
   ::oNE_PorCienIVA:Value:= ::oParent:oParent:oSQLFacturas:iva_porciento
   ::oNE_Sumatoria:Value:= 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value:= 0
   ::oNE_ImporteIVA:Value:= 0
   ::oNE_SubIVA:Value:= 0
   ::oNE_TotalGeneral:Value:= 0

   nIva := 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         IF :iva_porciento>0
            IF :descuento>0
               cImporte:= AllTrim(Str(:subtotal))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_Sumatoria:Value += val(cSubTotalIVA)

               cImporte:= AllTrim(Str(:iva_importe))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_ImporteIVA:Value += Val(cSubTotalIVA)

               cImporte:= AllTrim(Str(:descuento))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_ImporteDescuento:Value+= Val(cSubTotalIVA)
            ELSE
               cImporte:= AllTrim(Str(:subtotal_coniva))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_Sumatoria:Value += val(cSubTotalIVA)

               cImporte:= AllTrim(Str(:iva_importe))
               cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
               cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
               cSubTotalIVA:= cEntero+"."+cDecimal

               ::oNE_ImporteIVA:Value += Val(cSubTotalIVA)

            ENDIF
         ELSE
            cImporte:= AllTrim(Str(:precio))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal
            ::oNE_Sumatoria:Value+= Val(cSubTotalIVA)

            cImporte:= AllTrim(Str(:precio))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal
            ::oNE_TotalGeneral:Value+= Val(cSubTotalIVA)

            cImporte:= AllTrim(Str(:descuento))
            cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
            cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
            cSubTotalIVA:= cEntero+"."+cDecimal
            ::oNE_ImporteDescuento:Value+= Val(cSubTotalIVA)
         ENDIF
         cImporte:= AllTrim(Str(:total))
         cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
         cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
         cSubTotalIVA:= cEntero+"."+cDecimal
         ::oNE_TotalGeneral:Value+= Val(cSubTotalIVA)
         :Skip()
      ENDDO
   END WITH
   ::oNE_TotalGeneral:Value:= (::oNE_Sumatoria:Value-::oNE_ImporteDescuento:Value) +::oNE_ImporteIVA:Value
   IF lGrabarTotales
      TEXT INTO cSQLQuery
         UPDATE remisiones_historico SET
         rfc_cliente=?,nom_cliente=?, id_cliente=?, sumatoria=?, iva=?,
         total=?, descuentos=? WHERE folio_remision=? AND fecha_remision=? AND id_empresa=?
      ENDTEXT
      cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                              IF( empty(::oParent:oParent:oSQLClientes:nif) .or. ;
                                                         ::oParent:oParent:oSQLClientes:nif==NIL, "", ;
                                                         ::oParent:oParent:oSQLClientes:nif ), ;
                              ::oParent:oParent:oNE_NombreCliente:Value, ;
                              ::oParent:oParent:oNE_CodeCliente:Value, ;
                              AllTrim(Str(::oNE_Sumatoria:Value)), ;
                              AllTrim(Str(::oNE_ImporteIVA:Value)), ;
                              AllTrim(Str(::oNE_TotalGeneral:Value)), ;
                              AllTrim(Str(::oNE_ImporteDescuento:Value)), ;
                              ::oParent:oParent:oSQLFacturas:folio_remision, ;
                              DToS(::oParent:oParent:oSQLFacturas:FECHA_REMISION), ;
                              ::oParent:oParent:oSQLFacturas:id_empresa )
      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oParent:oParent:oSQLFacturas:RefreshCurrent()
   ENDIF
   ::oNE_ImporteIVA:nClrPane:= IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteDescuento:nClrPane := IF( ::oNE_ImporteDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubDescuento:nClrPane:= IF( ::oNE_SubDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_PorCienIVA:nClrPane:= IF( ::oNE_PorCienIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteIVA:nClrPane:= IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubIVA:nClrPane:= IF( ::oNE_SubIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_TotalGeneral:Value:= ::oNE_TotalGeneral:Value

   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnAddPartidaClick( oSender ) CLASS TFormItemsRemisiones

  ::oED_IdItem:Value  := Space(20)
  ::oED_CantidadItem:Value:= 1
  ::oED_CostoItem:value:= 0
  ::oED_DesctoItem:value:= 0
  ::oED_UnidadSat:Value:= "EA"
  ::oED_Unidad:Value:= "No Aplica"
  ::oED_NombreItem:Value:= Space(50)
  ::oED_PrecioDescto:Value:= 0.00
  ::oED_PrecioSinIVA:Value:= 0.00
  ::oED_ImportePartida:Value:= 0.00

  ::oED_IdItem:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSalirClick( oSender ) CLASS TFormItemsRemisiones
   ::oParent:oParent:oSQLDetalle:Refresh()
   ::oParent:oParent:oBrwDetalle:refresh()
   ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD GrabarNotaCredito() CLASS TFormItemsRemisiones

   LOCAL cIdItem      := ""
   LOCAL nTotal       := 0
   LOCAL nIvaPorciento:= 0
   LOCAL nFactorIVA   := 0
   LOCAL nPrecioSinIVA:= 0
   LOCAL cSQLQuery
   LOCAL oSQLItem
   LOCAL cNombreItem  := ""
   LOCAL cUnidad      := ""
   LOCAL cUnidadSAT   := ""
   LOCAL cClaveSAT    := ""

   // ---------------------------------------------------------------
   // Datos recibidos desde TFormRemisiones.
   // nImporteNC representa SIEMPRE el TOTAL aplicado.
   // ---------------------------------------------------------------
   IF ValType( ::cIdItemNC ) == "C"
      cIdItem := AllTrim( ::cIdItemNC )
   ENDIF

   IF ValType( ::nImporteNC ) == "N"
      nTotal := ::nImporteNC
   ENDIF

   IF Empty( cIdItem )
      AvisoGrande( "NO SE HA DEFINIDO EL CONCEPTO DE LA NOTA DE CRÉDITO.", ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   IF nTotal <= 0
      AvisoGrande( "EL IMPORTE DE LA NOTA DE CRÉDITO DEBE SER MAYOR A CERO.", ;
               "Nota de Crédito" )
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // Recuperar datos reales del concepto.
   // ---------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_articulos " + ;
      "WHERE id_item=? LIMIT 1", ;
      cIdItem )

   oSQLItem := AppData:oMySQLMain:Query( cSQLQuery )

   oSQLItem:nCursorLocation := adUseClient
   oSQLItem:nCursorType     := adOpenDynamic
   oSQLItem:nLockType       := adLockOptimistic
   oSQLItem:Open()

   IF ! oSQLItem:lOpen

      AvisoGrande( "NO FUE POSIBLE CONSULTAR EL CONCEPTO DE LA NOTA DE CRÉDITO." + ;
               CRLF + oSQLItem:cLastError, ;
               "Nota de Crédito" )

      oSQLItem:End()
      oSQLItem := NIL

      RETURN .F.

   ENDIF

   IF oSQLItem:RecCount() == 0

      oSQLItem:End()
      oSQLItem := NIL

      AvisoGrande( "NO EXISTE EL CONCEPTO [" + cIdItem + "] EN EL CATÁLOGO.", ;
               "Nota de Crédito" )

      RETURN .F.

   ENDIF

   oSQLItem:GoTop()

   // ---------------------------------------------------------------
   // Datos del concepto.
   // ---------------------------------------------------------------
   IF ValType( oSQLItem:nombre_item ) == "C"
      cNombreItem := AllTrim( oSQLItem:nombre_item )
   ENDIF

   IF ValType( oSQLItem:unidad ) == "C"
      cUnidad := AllTrim( oSQLItem:unidad )
   ENDIF

   IF ValType( oSQLItem:unidad_sat ) == "C"
      cUnidadSAT := AllTrim( oSQLItem:unidad_sat )
   ENDIF

   IF ValType( oSQLItem:clave_sat ) == "C"
      cClaveSAT := AllTrim( oSQLItem:clave_sat )
   ENDIF

   oSQLItem:End()
   oSQLItem := NIL

   // ---------------------------------------------------------------
   // NC administrativa.
   //
   // El importe capturado en Documentos Relacionados es TOTAL:
   //
   //    Total       2,000.000
   //    Subtotal    1,724.138
   //    IVA 16%       275.862
   //
   // BtnCapturaClick() hará nuevamente el cálculo definitivo del IVA
   // utilizando oED_IvaConcepto.
   // ---------------------------------------------------------------
   nIvaPorciento := ::nIvaNC
   nFactorIVA     := 1 + ( nIvaPorciento / 100 )
   nPrecioSinIVA  := nTotal / nFactorIVA

   // ---------------------------------------------------------------
   // Preparar TFormItemsRemisiones como captura normal.
   // ---------------------------------------------------------------
   ::lNotaCreditoAuto := .T.

   ::oED_IdItem:Value       := cIdItem
   ::oED_NombreItem:Value   := cNombreItem

   ::oED_CantidadItem:Value := 1

   // Precio capturado con IVA incluido.
   ::oED_CostoItem:Value    := nTotal

   ::oED_DesctoItem:Value   := 0
   ::oED_IvaConcepto:Value  := nIvaPorciento

   ::oED_Unidad:Value       := cUnidad
   ::oED_UnidadSat:Value    := cUnidadSAT
   ::oED_ClaveSAT:Value     := cClaveSAT

   // Sin descuento.
   ::oED_PrecioDescto:Value := nTotal

   // Precio sin IVA.
   ::oED_PrecioSinIVA:Value := nPrecioSinIVA

   // Importe final de la partida con IVA incluido.
   ::oED_ImportePartida:Value := nTotal

   // ---------------------------------------------------------------
   // BtnCapturaClick() conserva la lógica normal de Remisiones:
   //
   //   - genera serie + folio
   //   - crea remisiones_historico
   //   - crea remisiones_detalle
   //   - calcula IVA
   //   - recalcula totales
   //
   // La NC sigue PENDIENTE y todavía NO afecta CxC.
   // ---------------------------------------------------------------
   IF ::BtnCapturaClick( NIL ) != .T.
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD ObtenerSiguienteFolioRemision() CLASS TFormItemsRemisiones
RETURN ReservarFolioRemision()

//------------------------------------------------------------------------------
// Reserva el siguiente consecutivo de Remisiones (cat_empresas.fol_remision)
// con FOR UPDATE dentro de una transaccion: dos estaciones nunca obtienen el
// mismo folio. La usan la captura manual y la importacion de tickets de SIA
// (TFormRemisiones:GrabarVentasDeSIA). Regresa el numero o 0 si fallo.
//------------------------------------------------------------------------------
FUNCTION ReservarFolioRemision()

   LOCAL oSQLFolio
   LOCAL cSQLQuery
   LOCAL cSerie          := ""
   LOCAL cLikeSerie      := ""
   LOCAL nFolioEmpresa   := 0
   LOCAL nFolioHistorico := 0
   LOCAL nNuevoFolio     := 0
   LOCAL lTransaccion    := .F.

   // -------------------------------------------------------------------------
   // La fila de cat_empresas funciona como semáforo.
   // FOR UPDATE impide que dos estaciones reserven el mismo consecutivo.
   // -------------------------------------------------------------------------
   IF ! AppData:oMySQLMain:Execute( "START TRANSACTION" )
      RETURN 0
   ENDIF

   lTransaccion := .T.

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT fol_remision, serie_factura " + ;
      "FROM cat_empresas " + ;
      "WHERE id_empresa=? FOR UPDATE", ;
      AppData:cIDCompany )

   oSQLFolio := AppData:oMySQLMain:Query( cSQLQuery )

   oSQLFolio:nCursorLocation := adUseClient
   oSQLFolio:nCursorType     := adOpenStatic
   oSQLFolio:nLockType       := adLockReadOnly
   oSQLFolio:Open()

   IF ! oSQLFolio:lOpen .OR. oSQLFolio:RecCount() == 0

      IF lTransaccion
         AppData:oMySQLMain:Execute( "ROLLBACK" )
      ENDIF

      IF oSQLFolio != NIL
         oSQLFolio:End()
         oSQLFolio := NIL
      ENDIF

      RETURN 0

   ENDIF

   IF ValType( oSQLFolio:FOL_REMISION ) == "N"
      nFolioEmpresa := oSQLFolio:FOL_REMISION
   ENDIF

   IF ValType( oSQLFolio:SERIE_FACTURA ) == "C"
      cSerie := AllTrim( oSQLFolio:SERIE_FACTURA )
   ENDIF

   // -------------------------------------------------------------------------
   // Comprobar el último folio realmente existente.
   //
   // Ejemplo:
   //    B00028600 -> 28600
   //
   // Esto permite autocorregir cat_empresas.fol_remision si quedó atrasado.
   // -------------------------------------------------------------------------
   IF ! Empty( cSerie )

      cLikeSerie := cSerie + "%"

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT COALESCE(MAX(" + ;
         "CAST(SUBSTRING(folio_remision, ?) AS UNSIGNED)),0) AS ultimo " + ;
         "FROM remisiones_historico " + ;
         "WHERE id_empresa=? AND folio_remision LIKE ?", ;
         Len( cSerie ) + 1, ;
         AppData:cIDCompany, ;
         cLikeSerie )

   ELSE

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT COALESCE(MAX(" + ;
         "CAST(folio_remision AS UNSIGNED)),0) AS ultimo " + ;
         "FROM remisiones_historico " + ;
         "WHERE id_empresa=?", ;
         AppData:cIDCompany )

   ENDIF

   oSQLFolio:End()
   oSQLFolio := NIL

   oSQLFolio := AppData:oMySQLMain:Query( cSQLQuery )

   oSQLFolio:nCursorLocation := adUseClient
   oSQLFolio:nCursorType     := adOpenStatic
   oSQLFolio:nLockType       := adLockReadOnly
   oSQLFolio:Open()

   IF ! oSQLFolio:lOpen

      AppData:oMySQLMain:Execute( "ROLLBACK" )

      oSQLFolio:End()
      oSQLFolio := NIL

      RETURN 0

   ENDIF

   IF oSQLFolio:RecCount() > 0 .AND. ;
      ValType( oSQLFolio:ultimo ) == "N"

      nFolioHistorico := oSQLFolio:ultimo

   ENDIF

   oSQLFolio:End()
   oSQLFolio := NIL

   // -------------------------------------------------------------------------
   // Nunca retroceder el consecutivo.
   // -------------------------------------------------------------------------
   nNuevoFolio := Max( nFolioEmpresa, nFolioHistorico ) + 1

   // -------------------------------------------------------------------------
   // Reservar el nuevo consecutivo.
   // -------------------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "UPDATE cat_empresas SET fol_remision=? " + ;
      "WHERE id_empresa=?", ;
      nNuevoFolio, ;
      AppData:cIDCompany )

   IF ! AppData:oMySQLMain:Execute( cSQLQuery )

      AppData:oMySQLMain:Execute( "ROLLBACK" )

      RETURN 0

   ENDIF

   IF ! AppData:oMySQLMain:Execute( "COMMIT" )

      AppData:oMySQLMain:Execute( "ROLLBACK" )

      RETURN 0

   ENDIF

RETURN nNuevoFolio

//------------------------------------------------------------------------------
