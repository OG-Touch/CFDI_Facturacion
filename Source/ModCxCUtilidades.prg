/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModCxCUtilidades.prg
 * Descripción:
 * Autor:
 * Fecha: 22/10/2026
 */

#include "Xailer.ch"

// Estructura de CxC revisada en esta sesion (CxCRevisarEstructura).
STATIC s_lEstructuraCxC := .F.
// Pantalla de CxC abierta, para refrescarla (CxCRefrescarPantallaAbierta).
STATIC s_oPantallaCxC := NIL

//------------------------------------------------------------------------------
FUNCTION VerFacturaPDFCxC( cUUID, oParent )

   LOCAL oFR
   LOCAL oSQLFactura
   LOCAL oSQLDetalle
   LOCAL oSQLEmpresas
   LOCAL oSQLClientes
   LOCAL oSQLRegimen
   LOCAL oSQLUsoCFDI
   LOCAL oSQLMetodo

   LOCAL cSQLQuery
   LOCAL cMes_Anio
   LOCAL cDirPDF
   LOCAL cDirXML
   LOCAL cFilePDF
   LOCAL cFileQR
   LOCAL cFileBMP

   LOCAL cCadenaQR
   LOCAL cXML
   LOCAL cNoCertificado
   LOCAL cFechaTimbrado
   LOCAL cLugarExpedicion
   LOCAL cDomiCliente
   LOCAL cEmpresaDomicilio
   LOCAL cEmpresaMunicipio
   LOCAL cNombreSuc
   LOCAL cRazonSuc
   LOCAL cRegimenFiscal
   LOCAL cRegimenReceptor
   LOCAL cUsoCFDI
   LOCAL cMetodoPago
   LOCAL cFormaPago
   LOCAL cTotalLetras
   LOCAL cFechaEmision

   LOCAL nPos1
   LOCAL nPos2
   LOCAL nError

   // ---------------------------------------------------------------
   // Validar UUID
   // ---------------------------------------------------------------
   IF cUUID == NIL .OR. Empty( AllTrim( cUUID ) )
      InfoGrande( "No se recibió el UUID del documento." )
      RETURN NIL
   ENDIF

   // ---------------------------------------------------------------
   // Buscar solamente la factura solicitada
   // ---------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM facturas_historico " + ;
      "WHERE id_empresa = ? AND uuid = ?", ;
      AppData:cIdCompany, ;
      cUUID )

   oSQLFactura := AppData:oMySQLMain:Query( cSQLQuery )
   oSQLFactura:nCursorLocation := adUseClient
   oSQLFactura:nCursorType     := adOpenDynamic
   oSQLFactura:nLockType       := adLockOptimistic
   oSQLFactura:Open()

   IF oSQLFactura:Eof()
      InfoGrande( "No se encontró la factura solicitada." )
      oSQLFactura:Close()
      RETURN NIL
   ENDIF

   oSQLFactura:GoTop()

   // ---------------------------------------------------------------
   // Empresa
   // ---------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_empresas WHERE id_empresa = ?", ;
      AppData:cIdCompany )

   oSQLEmpresas := AppData:oMySQLMain:Query( cSQLQuery )
   oSQLEmpresas:nCursorLocation := adUseClient
   oSQLEmpresas:nCursorType     := adOpenDynamic
   oSQLEmpresas:nLockType       := adLockOptimistic
   oSQLEmpresas:Open()

   IF ! oSQLEmpresas:lOpen .OR. oSQLEmpresas:Eof()
      AvisoGrande( "No fue posible consultar los datos de la empresa." )
      oSQLFactura:Close()
      RETURN NIL
   ENDIF

   oSQLEmpresas:GoTop()

   // ---------------------------------------------------------------
   // Detalle de la factura
   // ---------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT detalle.*, items.nombre_item " + ;
      "FROM facturas_detalle AS detalle " + ;
      "LEFT JOIN cat_articulos AS items " + ;
      "ON detalle.id_item = items.id_item " + ;
      "WHERE detalle.id_empresa = ? " + ;
      "AND detalle.folio_factura = ? " + ;
      "AND detalle.fecha_factura = ?", ;
      AppData:cIdCompany, ;
      oSQLFactura:folio_factura, ;
      oSQLFactura:fecha_factura )

   oSQLDetalle := AppData:oMySQLMain:Query( cSQLQuery )
   oSQLDetalle:nCursorLocation := adUseClient
   oSQLDetalle:nCursorType     := adOpenDynamic
   oSQLDetalle:nLockType       := adLockOptimistic
   oSQLDetalle:Open()

   IF ! oSQLDetalle:lOpen
      AvisoGrande( "No fue posible consultar el detalle de la factura." )
      oSQLEmpresas:Close()
      oSQLFactura:Close()
      RETURN NIL
   ENDIF

   // ---------------------------------------------------------------
   // Directorios / archivos
   // ---------------------------------------------------------------
   cMes_Anio := Upper( CMonth( oSQLFactura:fecha_factura ) ) + "_" + ;
                StrZero( Year( oSQLFactura:fecha_factura ), 4 )

   cDirXML := SetGetDirXML( cMes_Anio )
   cDirPDF := SetGetDirPDF( cMes_Anio )

   cFilePDF := cDirPDF + "\" + ;
               AllTrim( oSQLEmpresas:nif ) + ;
               AllTrim( oSQLFactura:folio_factura ) + ".PDF"

   cFileQR := cDirXML + "\" + ;
              AllTrim( oSQLEmpresas:nif ) + ;
              AllTrim( oSQLFactura:folio_factura ) + ".BMP"

   // ---------------------------------------------------------------
   // QR
   // ---------------------------------------------------------------
   IF oSQLFactura:uuid != NIL .AND. ;
      ! Empty( AllTrim( oSQLFactura:uuid ) )

      cCadenaQR := ;
         "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx" + ;
         "?id=" + AllTrim( oSQLFactura:uuid ) + ;
         "&re=" + AllTrim( oSQLEmpresas:nif ) + ;
         "&rr=" + AllTrim( oSQLFactura:rfc_cliente ) + ;
         "&tt=" + AllTrim( Str( oSQLFactura:total ) ) + ;
         "&fe=" + Right( AllTrim( oSQLFactura:sello_timbre ), 8 )

      SaveCode( cCadenaQR, cFileQR )

   ENDIF

   // ---------------------------------------------------------------
   // Certificado y fecha de timbrado
   // Conservamos la misma lógica de PrinterCFDI_Carta()
   // ---------------------------------------------------------------
   cNoCertificado := ""

   IF oSQLFactura:xml_pac != NIL

      cXML  := oSQLFactura:xml_pac
      nPos1 := At( "NoCertificado=", cXML )

      IF nPos1 > 0
         nPos1 := nPos1 + 15
         nPos2 := At( "Sello=", cXML )

         IF nPos2 > nPos1
            nPos2 := nPos2 - 2
            cNoCertificado := SubStr( cXML, nPos1, nPos2 - nPos1 )
         ENDIF
      ENDIF

   ENDIF

   cFechaTimbrado := ""

   IF oSQLFactura:cadena_timbre != NIL
      cXML := oSQLFactura:cadena_timbre
      cFechaTimbrado := SubStr( cXML, 44, 19 )
   ENDIF

   // ---------------------------------------------------------------
   // Datos de empresa
   // ---------------------------------------------------------------
   cRazonSuc := ""

   IF oSQLEmpresas:nombre != NIL
      cRazonSuc := oSQLEmpresas:nombre
   ENDIF

   cNombreSuc := ""

   IF oSQLEmpresas:nombre_comercial != NIL
      cNombreSuc := oSQLEmpresas:nombre_comercial
   ENDIF

   cEmpresaDomicilio := oSQLEmpresas:domicilio

   IF oSQLEmpresas:colonia != NIL .AND. ;
      ! Empty( AllTrim( oSQLEmpresas:colonia ) )

      cEmpresaDomicilio += " " + oSQLEmpresas:colonia + ;
                           " CP. " + oSQLEmpresas:codpos
   ENDIF

   cEmpresaMunicipio := ""

   IF oSQLEmpresas:municipio != NIL
      cEmpresaMunicipio := AllTrim( oSQLEmpresas:municipio )
   ENDIF

   cEmpresaMunicipio += " " + ;
                        AllTrim( oSQLEmpresas:estado ) + " " + ;
                        AllTrim( oSQLEmpresas:pais )

   cLugarExpedicion := AllTrim( oSQLEmpresas:colonia ) + ", " + ;
                       AllTrim( oSQLEmpresas:municipio ) + " " + ;
                       AllTrim( oSQLEmpresas:estado )

   // ---------------------------------------------------------------
   // Régimen fiscal emisor
   // ---------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_regimen, nombre_regimen " + ;
      "FROM cat_regimenfiscal WHERE id_regimen = ?", ;
      oSQLEmpresas:regimen_fiscal )

   oSQLRegimen := AppData:oMySQLMain:Query( cSQLQuery )

   cRegimenFiscal := ""

   IF oSQLRegimen:lOpen .AND. ! oSQLRegimen:Eof()
      cRegimenFiscal := oSQLRegimen:id_regimen + " " + ;
                        oSQLRegimen:nombre_regimen
   ENDIF

   // ---------------------------------------------------------------
   // Cliente
   // ---------------------------------------------------------------
   IF oSQLFactura:id_cliente != NIL .AND. ;
      ! Empty( AllTrim( oSQLFactura:id_cliente ) )

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT * FROM cat_clientes " + ;
         "WHERE nif = ? AND id_cliente = ?", ;
         oSQLFactura:rfc_cliente, ;
         oSQLFactura:id_cliente )
   ELSE
      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT * FROM cat_clientes WHERE nif = ?", ;
         oSQLFactura:rfc_cliente )
   ENDIF

   oSQLClientes := AppData:oMySQLMain:Query( cSQLQuery )

   cDomiCliente := ""

   IF oSQLClientes:lOpen .AND. ! oSQLClientes:Eof()

      IF oSQLClientes:domicilio != NIL
         cDomiCliente := AllTrim( oSQLClientes:domicilio )
      ENDIF

      IF oSQLClientes:colonia != NIL .AND. ;
         ! Empty( AllTrim( oSQLClientes:colonia ) )

         cDomiCliente += " " + AllTrim( oSQLClientes:colonia )

         IF oSQLClientes:cod_postal != NIL .AND. ;
            ! Empty( oSQLClientes:cod_postal )

            cDomiCliente += " C.P. " + ;
                            AllTrim( oSQLClientes:cod_postal )
         ENDIF
      ENDIF

      IF oSQLClientes:localidad != NIL .AND. ;
         ! Empty( AllTrim( oSQLClientes:localidad ) )

         cDomiCliente += CRLF + ;
                         AllTrim( oSQLClientes:localidad )
      ENDIF

      IF oSQLClientes:municipio != NIL .AND. ;
         ! Empty( AllTrim( oSQLClientes:municipio ) )

         cDomiCliente += " " + ;
                         AllTrim( oSQLClientes:municipio )
      ENDIF

      IF oSQLClientes:estado != NIL .AND. ;
         ! Empty( AllTrim( oSQLClientes:estado ) )

         cDomiCliente += " " + ;
                         AllTrim( oSQLClientes:estado )
      ENDIF

      IF oSQLClientes:pais != NIL .AND. ;
         ! Empty( AllTrim( oSQLClientes:pais ) )

         cDomiCliente += " " + ;
                         AllTrim( oSQLClientes:pais )
      ENDIF

   ENDIF

   // ---------------------------------------------------------------
   // Régimen receptor
   // ---------------------------------------------------------------
   cRegimenReceptor := ""

   IF oSQLFactura:regimen_receptor != NIL .AND. ;
      ! Empty( oSQLFactura:regimen_receptor )

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT nombre_regimen FROM cat_regimenfiscal " + ;
         "WHERE id_regimen = ?", ;
         oSQLFactura:regimen_receptor )

      cRegimenReceptor := AppData:oMySQLMain:QueryValue( cSQLQuery )

      IF cRegimenReceptor != NIL
         cRegimenReceptor := oSQLFactura:regimen_receptor + " " + ;
                             cRegimenReceptor
      ELSE
         cRegimenReceptor := ""
      ENDIF

   ENDIF

   // ---------------------------------------------------------------
   // Uso CFDI
   // ---------------------------------------------------------------
   cUsoCFDI := ""

   IF oSQLFactura:uso_cfdi != NIL .AND. ;
      ! Empty( oSQLFactura:uso_cfdi )

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT id_usocfdi, nombre_usocfdi " + ;
         "FROM cat_usocfdi_sat WHERE id_usocfdi = ?", ;
         oSQLFactura:uso_cfdi )

      oSQLUsoCFDI := AppData:oMySQLMain:Query( cSQLQuery )

      IF oSQLUsoCFDI:lOpen .AND. ! oSQLUsoCFDI:Eof()
         cUsoCFDI := oSQLUsoCFDI:id_usocfdi + " " + ;
                     oSQLUsoCFDI:nombre_usocfdi
      ENDIF

   ENDIF

   // ---------------------------------------------------------------
   // Forma de pago SAT
   // ---------------------------------------------------------------
   cMetodoPago := ""

   IF oSQLFactura:forma_pago != NIL .AND. ;
      ! Empty( oSQLFactura:forma_pago )

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT id_formaspago, nombre_pago " + ;
         "FROM cat_formaspago WHERE id_formaspago = ?", ;
         oSQLFactura:forma_pago )

      oSQLMetodo := AppData:oMySQLMain:Query( cSQLQuery )

      IF oSQLMetodo:lOpen .AND. ! oSQLMetodo:Eof()
         cMetodoPago := oSQLMetodo:id_formaspago + " " + ;
                        oSQLMetodo:nombre_pago
      ENDIF

   ENDIF

   // ---------------------------------------------------------------
   // Método de pago
   // Mantengo los nombres utilizados por tu reporte original
   // ---------------------------------------------------------------
   cFormaPago := ""

   IF Left( oSQLFactura:metodo_pago, 3 ) == "PUE"
      cFormaPago := "PUE Pago en una sola exhibición"

   ELSEIF Left( oSQLFactura:metodo_pago, 3 ) == "PIP"
      cFormaPago := "PIP Pago inicial y parcialidades"

   ELSEIF Left( oSQLFactura:metodo_pago, 3 ) == "PPD"
      cFormaPago := "PPD Pago en parcialidades o diferido"

   ENDIF

   cTotalLetras := Num2Letras( oSQLFactura:total )

   cFechaEmision := DToS( oSQLFactura:fecha_factura ) + ;
                    "  " + oSQLFactura:hora_factura

   // ---------------------------------------------------------------
   // Logo
   // ---------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT path_logo FROM cat_empresas WHERE id_empresa = ?", ;
      AppData:cIdCompany )

   cFileBMP := AppData:oMySQLMain:QueryValue( cSQLQuery )

   IF cFileBMP != NIL
      cFileBMP := AllTrim( StrTran( cFileBMP, "/", "\" ) )
   ELSE
      cFileBMP := ""
   ENDIF

   IF ! Hb_FileExists( cFileBMP )
      cFileBMP := Application:cDirectory + "Bitmaps\logo.jpg"
   ENDIF

   // ---------------------------------------------------------------
   // FastReport
   // ---------------------------------------------------------------
   oFR := frReportManager():New()

   SetXailerDS( oFR, "empresas", oSQLEmpresas )
   SetXailerDS( oFR, "facturas", oSQLFactura )
   SetXailerDS( oFR, "detalle",  oSQLDetalle )

   oFR:SetTitle( "CFDI Carta" )

   oFR:LoadFromFile( ;
      Application:cDirectory + "Reportes\cfdi-refaccionarias.fr3" )

   // ---------------------------------------------------------------
   // Variables FastReport
   // ---------------------------------------------------------------
   IF At( CRLF, cEmpresaDomicilio ) > 0
      oFR:AddVariable( "CARTA", "cEmpresaDomicilio", ;
                       cEmpresaDomicilio )
   ELSE
      oFR:AddVariable( "CARTA", "cEmpresaDomicilio", ;
                       "'" + cEmpresaDomicilio + "'" )
   ENDIF

   IF At( CRLF, cEmpresaMunicipio ) > 0
      oFR:AddVariable( "CARTA", "cEmpresaMunicipio", ;
                       cEmpresaMunicipio )
   ELSE
      oFR:AddVariable( "CARTA", "cEmpresaMunicipio", ;
                       "'" + cEmpresaMunicipio + "'" )
   ENDIF

   IF At( CRLF, cDomiCliente ) > 0
      oFR:AddVariable( "CARTA", "cDomiCliente", ;
                       cDomiCliente )
   ELSE
      oFR:AddVariable( "CARTA", "cDomiCliente", ;
                       "'" + cDomiCliente + "'" )
   ENDIF

   oFR:AddVariable( "CARTA", "cNombreSuc", ;
                    "'" + cNombreSuc + "'" )

   oFR:AddVariable( "CARTA", "cRazonSuc", ;
                    "'" + cRazonSuc + "'" )

   oFR:AddVariable( "CARTA", "cRegimenFiscal", ;
                    "'" + cRegimenFiscal + "'" )

   oFR:AddVariable( "CARTA", "cRegimenReceptor", ;
                    "'" + cRegimenReceptor + "'" )

   oFR:AddVariable( "CARTA", "cUsoCfdi", ;
                    "'" + cUsoCFDI + "'" )

   oFR:AddVariable( "CARTA", "cFechaTimbrado", ;
                    "'" + cFechaTimbrado + "'" )

   oFR:AddVariable( "CARTA", "cMetodoDePago", ;
                    "'" + cMetodoPago + "'" )

   oFR:AddVariable( "CARTA", "cFormaDePago", ;
                    "'" + cFormaPago + "'" )

   oFR:AddVariable( "CARTA", "cTotal", ;
                    "'" + cTotalLetras + "'" )

   oFR:AddVariable( "CARTA", "hImgLogo", ;
                    "'" + cFileBMP + "'" )

   oFR:AddVariable( "CARTA", "hQRCode", ;
                    "'" + cFileQR + "'" )

   oFR:AddVariable( "CARTA", "cNoCertificado", ;
                    "'" + cNoCertificado + "'" )

   oFR:AddVariable( "CARTA", "cLugarExpedicion", ;
                    "'" + cLugarExpedicion + "'" )

   oFR:AddVariable( "CARTA", "cFechaDeEmision", ;
                    "'" + cFechaEmision + "'" )

   // ---------------------------------------------------------------
   // Exportar PDF
   // ---------------------------------------------------------------
   oFR:PreviewOptions:SetAllowEdit( .F. )

   oFR:PrintOptions:SetShowDialog( .F. )

   oFR:SetProperty( "PDFExport", "ShowDialog", .F. )
   oFR:SetProperty( "PDFExport", "Compressed", .T. )
   oFR:SetProperty( "PDFExport", "EmbeddedFonts", .T. )
   oFR:SetProperty( "PDFExport", "OpenAfterExport", .F. )
   oFR:SetProperty( "PDFExport", "PrintOptimized", .T. )
   oFR:SetProperty( "PDFExport", "ShowProgress", .T. )
   oFR:SetProperty( "PDFExport", "Background", .T. )

   oFR:SetProperty( "PDFExport", "Title", ;
                    "Oregano-Soft, CFDI 4.0" )

   oFR:SetProperty( "PDFExport", "Subject", ;
                    "Factura: " + oSQLFactura:folio_factura )

   oFR:SetProperty( "PDFExport", "Author", ;
                    "Gabriel Ornelas" )

   oFR:SetProperty( "PDFExport", "Creator", ;
                    "Oregano-Soft, CFDI 4.0" )

   oFR:SetProperty( "PDFExport", "DefaultPath", cDirPDF )
   oFR:SetProperty( "PDFExport", "OverWritePrompt", .F. )
   oFR:SetProperty( "PDFExport", "FileName", cFilePDF )

   oFR:PrepareReport()
   // oFR:DoExport( "PDFExport" )
   // oFR:DesignReport()
   oFR:ShowReport()

  // oFR:DoExport("PDFExport")


   // ---------------------------------------------------------------
   // Liberar FastReport
   // ---------------------------------------------------------------
   oFR:ClearDataSets()
   oFR:DestroyFr()

   // ---------------------------------------------------------------
   // Mostrar PDF
   // ---------------------------------------------------------------
   IF HB_FileExists( cFilePDF )

      IF ! HB_FileExists( ;
         Application:cDirectory + "sumatrapdf.exe" )

         nError := wapi_ShellExecute( ;
            0, "open", cFilePDF, , 0, 0 )

         IF nError == 0

            WITH OBJECT TFormViewPDF()
               :cFilePDF := cFilePDF
               :New( oParent )
               :nShowMode := smMAXIMIZE
               :ShowModal()
            END

         ENDIF

      ELSE

         WITH OBJECT TFormViewPDF()
            :cFilePDF := cFilePDF
            :New( oParent )
            :nShowMode := smMAXIMIZE
            :ShowModal()
         END

      ENDIF

   ELSE

      AvisoGrande( "No fue posible generar el PDF de la factura." )

   ENDIF

   // ---------------------------------------------------------------
   // Cerrar datasets locales
   // ---------------------------------------------------------------
   IF oSQLMetodo != NIL
      oSQLMetodo:Close()
   ENDIF

   IF oSQLUsoCFDI != NIL
      oSQLUsoCFDI:Close()
   ENDIF

   IF oSQLRegimen != NIL
      oSQLRegimen:Close()
   ENDIF

   IF oSQLClientes != NIL
      oSQLClientes:Close()
   ENDIF

   oSQLDetalle:Close()
   oSQLEmpresas:Close()
   oSQLFactura:Close()

RETURN NIL

//------------------------------------------------------------------------------
FUNCTION ActualizarMaestroCxC( cIdCliente )

   LOCAL cSQL
   LOCAL aDatos
   LOCAL hDatos

   LOCAL cRFC           := ""
   LOCAL cNombre        := ""

   LOCAL nCargos        := 0
   LOCAL nAbonos        := 0
   LOCAL nSaldo         := 0
   LOCAL nSaldoVencido  := 0
   LOCAL nDiasCredito   := 0

   LOCAL dUltimaCompra  := NIL
   LOCAL dUltimoAbono   := NIL

   LOCAL nExiste        := 0

   IF cIdCliente == NIL .OR. Empty( cIdCliente )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // Reconstruir saldos del cliente desde mov_clientes_detalle.
   // Los movimientos CANCELADOS no tienen efecto financiero.
   // -------------------------------------------------------------------------

   cSQL := ;
      "SELECT " + ;
      "   SUM(CASE WHEN tipo_movimiento = 'CARGO' " + ;
      "                 AND estatus <> 'CANCELADO' " + ;
      "            THEN importe_cargo ELSE 0 END) AS cargos, " + ;
      "   SUM(CASE WHEN tipo_movimiento = 'ABONO' " + ;
      "                 AND estatus <> 'CANCELADO' " + ;
      "            THEN importe_abono ELSE 0 END) AS abonos, " + ;
      "   SUM(CASE WHEN tipo_movimiento = 'CARGO' " + ;
      "                 AND estatus <> 'CANCELADO' " + ;
      "            THEN saldo_documento ELSE 0 END) AS saldo, " + ;
      "   SUM(CASE WHEN tipo_movimiento = 'CARGO' " + ;
      "                 AND estatus <> 'CANCELADO' " + ;
      "                 AND saldo_documento > 0 " + ;
      "                 AND fecha_vencimiento < ? " + ;
      "            THEN saldo_documento ELSE 0 END) AS saldo_vencido, " + ;
      "   MAX(CASE WHEN tipo_movimiento = 'CARGO' " + ;
      "                 AND estatus <> 'CANCELADO' " + ;
      "            THEN fecha_factura ELSE NULL END) AS ultima_compra, " + ;
      "   MAX(CASE WHEN tipo_movimiento = 'ABONO' " + ;
      "                 AND estatus <> 'CANCELADO' " + ;
      "            THEN fecha_movimiento ELSE NULL END) AS ultimo_abono " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "  AND id_cliente = ?"

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      cSQL, ;
      Date(), ;
      AppData:cIdCompany, ;
      cIdCliente )

   aDatos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF Len( aDatos ) == 0
      RETURN .F.
   ENDIF

   hDatos := aDatos[ 1 ]

   IF hDatos[ "cargos" ] != NIL
      nCargos := hDatos[ "cargos" ]
   ENDIF

   IF hDatos[ "abonos" ] != NIL
      nAbonos := hDatos[ "abonos" ]
   ENDIF

   IF hDatos[ "saldo" ] != NIL
      nSaldo := hDatos[ "saldo" ]
   ENDIF

   IF hDatos[ "saldo_vencido" ] != NIL
      nSaldoVencido := hDatos[ "saldo_vencido" ]
   ENDIF

   dUltimaCompra := hDatos[ "ultima_compra" ]
   dUltimoAbono  := hDatos[ "ultimo_abono" ]

   // -------------------------------------------------------------------------
   // Obtener datos generales del último CARGO activo.
   // De aquí obtenemos también los días de crédito.
   // -------------------------------------------------------------------------

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT rfc_cliente, nombre_cliente, dias_credito " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "  AND id_cliente = ? " + ;
      "  AND tipo_movimiento = 'CARGO' " + ;
      "  AND estatus <> 'CANCELADO' " + ;
      "ORDER BY fecha_factura DESC, id_fila DESC " + ;
      "LIMIT 1", ;
      AppData:cIdCompany, ;
      cIdCliente )

   aDatos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   // -------------------------------------------------------------------------
   // Si el cliente solo tiene CARGOS cancelados, tomar RFC, nombre y dias
   // de credito del ultimo CARGO aunque este cancelado.
   // -------------------------------------------------------------------------

   IF Len( aDatos ) == 0

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT rfc_cliente, nombre_cliente, dias_credito " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE id_empresa = ? " + ;
         "  AND id_cliente = ? " + ;
         "  AND tipo_movimiento = 'CARGO' " + ;
         "ORDER BY fecha_factura DESC, id_fila DESC " + ;
         "LIMIT 1", ;
         AppData:cIdCompany, ;
         cIdCliente )

      aDatos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   ENDIF

   IF Len( aDatos ) > 0

      IF aDatos[ 1 ][ "rfc_cliente" ] != NIL
         cRFC := AllTrim( aDatos[ 1 ][ "rfc_cliente" ] )
      ENDIF

      IF aDatos[ 1 ][ "nombre_cliente" ] != NIL
         cNombre := AllTrim( aDatos[ 1 ][ "nombre_cliente" ] )
      ENDIF

      IF aDatos[ 1 ][ "dias_credito" ] != NIL
         nDiasCredito := aDatos[ 1 ][ "dias_credito" ]
      ENDIF

   ENDIF

   // -------------------------------------------------------------------------
   // ¿Ya existe el cliente en maestro?
   // -------------------------------------------------------------------------

   nExiste := AppData:oMySQLMain:QueryValue( ;
      AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT COUNT(*) " + ;
         "FROM mov_clientes_maestro " + ;
         "WHERE id_empresa = ? " + ;
         "  AND id_cliente = ?", ;
         AppData:cIdCompany, ;
         cIdCliente ) )

   IF nExiste == NIL
      nExiste := 0
   ENDIF

   // -------------------------------------------------------------------------
   // INSERT
   // -------------------------------------------------------------------------

   IF nExiste == 0

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "INSERT INTO mov_clientes_maestro (" + ;
         "id_empresa, " + ;
         "id_cliente, " + ;
         "rfc_cliente, " + ;
         "nombre_cliente, " + ;
         "ultima_compra, " + ;
         "limite_credito, " + ;
         "dias_credito, " + ;
         "cargos, " + ;
         "abonos, " + ;
         "saldo, " + ;
         "saldo_vencido, " + ;
         "ultimo_abono, " + ;
         "fecha_actualizacion" + ;
         ") VALUES (" + ;
         "?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW()" + ;
         ")", ;
         AppData:cIdCompany, ;
         cIdCliente, ;
         cRFC, ;
         cNombre, ;
         dUltimaCompra, ;
         0, ;
         nDiasCredito, ;
         nCargos, ;
         nAbonos, ;
         nSaldo, ;
         nSaldoVencido, ;
         dUltimoAbono )

      IF ! AppData:oMySQLMain:Execute( cSQL )
         RETURN .F.
      ENDIF

   // -------------------------------------------------------------------------
   // UPDATE
   // -------------------------------------------------------------------------

   ELSE

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE mov_clientes_maestro " + ;
         "SET rfc_cliente = COALESCE( NULLIF( ?, '' ), rfc_cliente ), " + ;
         "    nombre_cliente = COALESCE( NULLIF( ?, '' ), nombre_cliente ), " + ;
         "    ultima_compra = ?, " + ;
         "    dias_credito = ?, " + ;
         "    cargos = ?, " + ;
         "    abonos = ?, " + ;
         "    saldo = ?, " + ;
         "    saldo_vencido = ?, " + ;
         "    ultimo_abono = ?, " + ;
         "    fecha_actualizacion = NOW() " + ;
         "WHERE id_empresa = ? " + ;
         "  AND id_cliente = ?", ;
         cRFC, ;
         cNombre, ;
         dUltimaCompra, ;
         nDiasCredito, ;
         nCargos, ;
         nAbonos, ;
         nSaldo, ;
         nSaldoVencido, ;
         dUltimoAbono, ;
         AppData:cIdCompany, ;
         cIdCliente )

      IF ! AppData:oMySQLMain:Execute( cSQL )
         RETURN .F.
      ENDIF

   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
FUNCTION CancelarPagoCxC( nIdPago, cMotivo, lCancelacionFiscal, lSinTimbrar, cError )

   LOCAL cSQL
   LOCAL aPago
   LOCAL hPago
   LOCAL aAplicaciones
   LOCAL hAplicacion
   LOCAL aCargo

   LOCAL cIdCliente
   LOCAL cEstatusPago
   LOCAL cUUID
   LOCAL cEstatusCargo

   LOCAL nIdFilaCargo
   LOCAL nTotalDocumento
   LOCAL nAbonadoActivo
   LOCAL nNuevoSaldo
   LOCAL hUUIDProcesados := {=>}
   LOCAL cFolioFactura
   LOCAL lTieneUUID
   LOCAL cClaveDocumento
   LOCAL aREPs := {}
   LOCAL aREP

   DEFAULT cMotivo            TO "CANCELACION ADMINISTRATIVA"
   DEFAULT lCancelacionFiscal TO .F.
   // lSinTimbrar: eliminar un pago en COMPLEMENTO GENERADO cuyo REP no se timbro;
   // sus REP pasan a 'C' (descartados) en la misma transaccion.
   DEFAULT lSinTimbrar        TO .F.
   cError := ""

   IF nIdPago == NIL .OR. nIdPago <= 0
      RETURN .F.
   ENDIF

   // La lectura y los bloqueos pertenecen a la misma transaccion.
   IF ! AppData:oMySQLMain:BeginTrans()
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // Leer nuevamente el encabezado del pago.
   // -------------------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_pago, id_cliente, estatus, uuid_pago " + ;
      "FROM mov_clientes_pagos " + ;
      "WHERE id_empresa = ? " + ;
      "  AND id_pago = ? FOR UPDATE", ;
      AppData:cIdCompany, ;
      nIdPago )

   aPago := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF Len( aPago ) == 0
      AppData:oMySQLMain:RollBackTrans()
      RETURN .F.
   ENDIF

   hPago := aPago[ 1 ]

   cIdCliente  := hPago[ "id_cliente" ]
   cEstatusPago := ""

   IF hPago[ "estatus" ] != NIL
      cEstatusPago := Upper( AllTrim( hPago[ "estatus" ] ) )
   ENDIF

   // -------------------------------------------------------------------------
   // Si ya está completamente cancelado localmente, no hay nada que hacer.
   // -------------------------------------------------------------------------
   IF cEstatusPago == "CANCELADO"
      AppData:oMySQLMain:RollBackTrans()
      RETURN .T.
   ENDIF

   // -------------------------------------------------------------------------
   // Cancelación administrativa:
   // solamente puede partir de PENDIENTE.
   //
   // Cancelación fiscal:
   // solamente debe llegar aquí DESPUÉS de que VirtualXML confirmó 202.
   // Normalmente estará TIMBRADO.
   // -------------------------------------------------------------------------
   IF lSinTimbrar .AND. ! lCancelacionFiscal

      IF ! RevisarEliminarPagoSinTimbrarCxC( nIdPago, .T., @aREPs, @cError )
         AppData:oMySQLMain:RollBackTrans()
         RETURN .F.
      ENDIF

   ELSEIF ! lCancelacionFiscal

      IF cEstatusPago != "PENDIENTE"
         AppData:oMySQLMain:RollBackTrans()
         RETURN .F.
      ENDIF

   ELSE

      IF cEstatusPago != "TIMBRADO"
         AppData:oMySQLMain:RollBackTrans()
         RETURN .F.
      ENDIF

   ENDIF

   // -------------------------------------------------------------------------
   // Aplicaciones todavía activas de este pago.
   // -------------------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila, uuid, folio_factura, importe_abono " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "  AND id_cliente = ? " + ;
      "  AND id_pago = ? " + ;
      "  AND tipo_movimiento = 'ABONO' " + ;
      "  AND estatus <> 'CANCELADO' " + ;
      "ORDER BY id_fila FOR UPDATE", ;
      AppData:cIdCompany, ;
      cIdCliente, ;
      nIdPago )

   aAplicaciones := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF Len( aAplicaciones ) == 0
      AppData:oMySQLMain:RollBackTrans()
      RETURN .F.
   ENDIF

   // =========================================================================
   // TODO LO FINANCIERO SE HACE EN UNA SOLA TRANSACCION
   // =========================================================================
   // Transaccion iniciada antes de leer el encabezado.

   // =========================================================================
   // 1. CANCELAR TODAS LAS APLICACIONES DEL PAGO
   // =========================================================================
   FOR EACH hAplicacion IN aAplicaciones

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE mov_clientes_detalle " + ;
         "SET estatus = 'CANCELADO' " + ;
         "WHERE id_empresa = ? " + ;
         "  AND id_fila = ? " + ;
         "  AND id_cliente = ? " + ;
         "  AND tipo_movimiento = 'ABONO' " + ;
         "  AND estatus <> 'CANCELADO'", ;
         AppData:cIdCompany, ;
         hAplicacion[ "id_fila" ], ;
         cIdCliente )

      IF ! AppData:oMySQLMain:Execute( cSQL )

         AppData:oMySQLMain:RollBackTrans()
         RETURN .F.

      ENDIF

   NEXT

   // =========================================================================
   // 2. RECONSTRUIR LOS CARGOS AFECTADOS
   //
   // No hacemos:
   // saldo = saldo + abono_cancelado
   //
   // Reconstruimos desde:
   //
   // TOTAL DEL CARGO - SUMA DE ABONOS ACTIVOS
   //
   // Esto permite cancelar pagos fuera de orden.
   // =========================================================================
   FOR EACH hAplicacion IN aAplicaciones

      // Los CFDI se identifican por UUID; las remisiones, por folio.
      cUUID := HB_HGetDef( hAplicacion, "uuid", "" )
      cFolioFactura := HB_HGetDef( hAplicacion, "folio_factura", "" )

      IF ValType( cUUID ) != "C"
         cUUID := ""
      ENDIF
      IF ValType( cFolioFactura ) != "C"
         cFolioFactura := ""
      ENDIF

      cUUID := AllTrim( cUUID )
      cFolioFactura := AllTrim( cFolioFactura )
      lTieneUUID := ! Empty( cUUID )

      IF ! lTieneUUID .AND. Empty( cFolioFactura )
         AppData:oMySQLMain:RollBackTrans()
         RETURN .F.
      ENDIF

      IF lTieneUUID
         cClaveDocumento := "U:" + Upper( cUUID )
      ELSE
         cClaveDocumento := "F:" + Upper( cFolioFactura )
      ENDIF

      IF HB_HHasKey( hUUIDProcesados, cClaveDocumento )
         LOOP
      ENDIF
      hUUIDProcesados[ cClaveDocumento ] := .T.

      IF lTieneUUID
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT id_fila, total " + ;
            "FROM mov_clientes_detalle " + ;
            "WHERE id_empresa = ? AND id_cliente = ? " + ;
            "AND uuid = ? AND tipo_movimiento = 'CARGO' " + ;
            "AND estatus <> 'CANCELADO' " + ;
            "ORDER BY id_fila LIMIT 1 FOR UPDATE", ;
            AppData:cIdCompany, cIdCliente, cUUID )
      ELSE
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT id_fila, total " + ;
            "FROM mov_clientes_detalle " + ;
            "WHERE id_empresa = ? AND id_cliente = ? " + ;
            "AND folio_factura = ? " + ;
            "AND (uuid IS NULL OR uuid = '') " + ;
            "AND tipo_movimiento = 'CARGO' " + ;
            "AND estatus <> 'CANCELADO' " + ;
            "ORDER BY id_fila LIMIT 1 FOR UPDATE", ;
            AppData:cIdCompany, cIdCliente, cFolioFactura )
      ENDIF

      aCargo := AppData:oMySQLMain:QueryArrayHash( cSQL )

      IF Len( aCargo ) == 0

         AppData:oMySQLMain:RollBackTrans()
         RETURN .F.

      ENDIF

      nIdFilaCargo    := aCargo[ 1 ][ "id_fila" ]
      nTotalDocumento := aCargo[ 1 ][ "total" ]

      // ----------------------------------------------------------------------
      // Total de ABONOS que siguen activos para esta factura.
      // ----------------------------------------------------------------------
      IF lTieneUUID
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT COALESCE(SUM(importe_abono),0) " + ;
            "FROM mov_clientes_detalle " + ;
            "WHERE id_empresa = ? AND id_cliente = ? " + ;
            "AND uuid = ? AND tipo_movimiento = 'ABONO' " + ;
            "AND estatus <> 'CANCELADO'", ;
            AppData:cIdCompany, cIdCliente, cUUID )
      ELSE
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT COALESCE(SUM(importe_abono),0) " + ;
            "FROM mov_clientes_detalle " + ;
            "WHERE id_empresa = ? AND id_cliente = ? " + ;
            "AND folio_factura = ? " + ;
            "AND (uuid IS NULL OR uuid = '') " + ;
            "AND tipo_movimiento = 'ABONO' " + ;
            "AND estatus <> 'CANCELADO'", ;
            AppData:cIdCompany, cIdCliente, cFolioFactura )
      ENDIF

      nAbonadoActivo := AppData:oMySQLMain:QueryValue( cSQL )

      IF nAbonadoActivo == NIL
         nAbonadoActivo := 0
      ENDIF

      nNuevoSaldo := nTotalDocumento - nAbonadoActivo

      // Protección contra diferencias de centavos/datos anómalos.
      IF nNuevoSaldo < 0
         nNuevoSaldo := 0
      ENDIF

      IF nNuevoSaldo > nTotalDocumento
         nNuevoSaldo := nTotalDocumento
      ENDIF

      IF nNuevoSaldo <= 0
         cEstatusCargo := "LIQUIDADA"
      ELSE
         cEstatusCargo := "PENDIENTE"
      ENDIF

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE mov_clientes_detalle " + ;
         "SET saldo_documento = ?, " + ;
         "    estatus = ? " + ;
         "WHERE id_empresa = ? " + ;
         "  AND id_fila = ? " + ;
         "  AND id_cliente = ?", ;
         nNuevoSaldo, ;
         cEstatusCargo, ;
         AppData:cIdCompany, ;
         nIdFilaCargo, ;
         cIdCliente )

      IF ! AppData:oMySQLMain:Execute( cSQL )

         AppData:oMySQLMain:RollBackTrans()
         RETURN .F.

      ENDIF

   NEXT

   // =========================================================================
   // 3. CANCELAR ENCABEZADO
   //
   // Conservamos:
   //    uuid_pago
   //    fecha_timbrado
   //
   // porque forman parte del historial fiscal.
   // =========================================================================
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "UPDATE mov_clientes_pagos " + ;
      "SET estatus = 'CANCELADO', " + ;
      "    fecha_cancelacion = NOW(), " + ;
      "    motivo_cancelacion = ? " + ;
      "WHERE id_empresa = ? " + ;
      "  AND id_pago = ? " + ;
      "  AND estatus = ?", ;
      cMotivo, ;
      AppData:cIdCompany, ;
      nIdPago, ;
      cEstatusPago )

   IF ! AppData:oMySQLMain:Execute( cSQL )

      AppData:oMySQLMain:RollBackTrans()
      RETURN .F.

   ENDIF

   // =========================================================================
   // 3b. REP SIN TIMBRAR -> 'C' (solo lSinTimbrar). El registro y su folio se
   //     conservan; det_complemento_pagos no se toca (las consultas ignoran 'C').
   // =========================================================================
   FOR EACH aREP IN aREPs

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE facturas_historico SET estatus = 'C' " + ;
         "WHERE id_empresa = ? AND folio_factura = ? AND fecha_factura = ? " + ;
         "  AND COALESCE(uuid,'') = '' AND estatus NOT IN ('C','X','T')", ;
         AppData:cIdCompany, aREP[ 1 ], aREP[ 2 ] )

      IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows < 1
         cError := "No fue posible descartar el REP " + aREP[ 1 ] + "."
         AppData:oMySQLMain:RollBackTrans()
         RETURN .F.
      ENDIF

   NEXT

   // =========================================================================
   // 3c. SALDO A FAVOR que dejo este pago (excedente del deposito): se cancela
   //     con el pago. Si ya se aplico a facturas, la cancelacion administrativa
   //     no procede (primero se cancela la aplicacion).
   // =========================================================================
   IF ! CxC_CancelarSaldoFavorPago( nIdPago, cMotivo, lCancelacionFiscal, @cError )

      AppData:oMySQLMain:RollBackTrans()
      RETURN .F.

   ENDIF

   // =========================================================================
   // 3d. SALDO A FAVOR QUE USO este pago (Aplicar saldo a favor): lo aplicado
   //     regresa al saldo y sus aplicaciones quedan canceladas.
   // =========================================================================
   IF ! CxC_RegresarSaldoFavorAplicado( nIdPago, @cError )

      AppData:oMySQLMain:RollBackTrans()
      RETURN .F.

   ENDIF

   // =========================================================================
   // 4. RECONSTRUIR MAESTRO
   // =========================================================================
   IF ! ActualizarMaestroCxC( cIdCliente )

      AppData:oMySQLMain:RollBackTrans()
      RETURN .F.

   ENDIF

   IF ! AppData:oMySQLMain:CommitTrans()
      AppData:oMySQLMain:RollBackTrans()
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// RevisarEliminarPagoSinTimbrarCxC( nIdPago, lBloquear, @aREPs, @cError ) -> lOk
//
// Revisa si un pago en COMPLEMENTO GENERADO (REP generado y SIN timbrar) se
// puede eliminar: el pago no tiene UUID y ninguno de sus REP esta timbrado ni
// ampara otros pagos. aREPs regresa los REP a descartar: { folio, fecha }.
// Los REP ya en C/X se ignoran. Con lBloquear lee con FOR UPDATE (dentro de la
// transaccion de CancelarPagoCxC).
// Sin JOIN: det_complemento_pagos y facturas_historico tienen collations distintas.
//------------------------------------------------------------------------------
FUNCTION RevisarEliminarPagoSinTimbrarCxC( nIdPago, lBloquear, aREPs, cError )

   LOCAL cLock := IIF( lBloquear == .T., " FOR UPDATE", "" )
   LOCAL aPago, aDocs, hDoc, aFact, hFact, cFolio, cEstatus, cUUID, nOtros

   aREPs  := {}
   cError := ""

   IF ! HB_ISNUMERIC( nIdPago ) .OR. nIdPago <= 0
      cError := "No existe un pago válido."
      RETURN .F.
   ENDIF

   aPago := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT estatus, uuid_pago FROM mov_clientes_pagos " + ;
               "WHERE id_empresa=? AND id_pago=?" + cLock, ;
               AppData:cIdCompany, nIdPago ) )

   IF ! HB_ISARRAY( aPago ) .OR. Len( aPago ) == 0
      cError := "No se encontró el pago No. " + hb_NToS( nIdPago ) + "."
      RETURN .F.
   ENDIF

   cEstatus := Upper( AllTrim( hb_ValToStr( HB_HGetDef( aPago[ 1 ], "estatus", "" ) ) ) )
   cUUID    := HB_HGetDef( aPago[ 1 ], "uuid_pago", "" )
   cUUID    := IIF( HB_ISCHAR( cUUID ), AllTrim( cUUID ), "" )

   IF ! Empty( cUUID ) .OR. cEstatus == "TIMBRADO"
      cError := "El complemento de este pago ya está timbrado." + CRLF + ;
                "Use Cancelar complemento (cancelación ante el SAT)."
      RETURN .F.
   ENDIF

   IF cEstatus != "COMPLEMENTO GENERADO"
      cError := "Solo se puede eliminar así un pago en COMPLEMENTO GENERADO." + CRLF + ;
                "Estatus actual: " + cEstatus
      RETURN .F.
   ENDIF

   aDocs := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT DISTINCT folio_factura, fecha_factura FROM det_complemento_pagos " + ;
               "WHERE id_empresa=? AND id_pago_cxc=?", AppData:cIdCompany, nIdPago ) )

   IF ! HB_ISARRAY( aDocs )
      cError := "No fue posible consultar el complemento del pago."
      RETURN .F.
   ENDIF

   FOR EACH hDoc IN aDocs

      cFolio := AllTrim( hb_ValToStr( HB_HGetDef( hDoc, "folio_factura", "" ) ) )

      aFact := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT estatus, uuid FROM facturas_historico " + ;
                  "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=?" + cLock, ;
                  AppData:cIdCompany, hDoc[ "folio_factura" ], hDoc[ "fecha_factura" ] ) )

      IF ! HB_ISARRAY( aFact )
         cError := "No fue posible consultar el REP " + cFolio + "."
         RETURN .F.
      ENDIF

      FOR EACH hFact IN aFact

         cEstatus := Upper( AllTrim( hb_ValToStr( HB_HGetDef( hFact, "estatus", "" ) ) ) )
         cUUID    := HB_HGetDef( hFact, "uuid", "" )
         cUUID    := IIF( HB_ISCHAR( cUUID ), AllTrim( cUUID ), "" )

         IF ! Empty( cUUID ) .OR. cEstatus == "T"
            cError := "El REP " + cFolio + " ya está timbrado." + CRLF + ;
                      "Use Cancelar complemento (cancelación ante el SAT)."
            RETURN .F.
         ENDIF

         IF cEstatus == "C" .OR. cEstatus == "X"
            LOOP
         ENDIF

         // Un REP con otros pagos no se puede descartar solo para este.
         nOtros := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                      "SELECT COUNT(*) FROM det_complemento_pagos " + ;
                      "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? " + ;
                      "AND COALESCE(id_pago_cxc,0)<>?", ;
                      AppData:cIdCompany, hDoc[ "folio_factura" ], hDoc[ "fecha_factura" ], nIdPago ) )
         IF ! HB_ISNUMERIC( nOtros ) .OR. nOtros > 0
            cError := "El REP " + cFolio + " incluye otros pagos." + CRLF + ;
                      "No se puede eliminar solo este pago; revíselo con soporte."
            RETURN .F.
         ENDIF

         AAdd( aREPs, { cFolio, hDoc[ "fecha_factura" ] } )

      NEXT

   NEXT

RETURN .T.

// =========================================================================
// Integración inicial de cartera fiscal CxC
//
// Periodo histórico:
//    Desde 01/12/2025
//    Hasta 31/10/2026 inclusive.
//
// Ninguna factura ni Complemento de Pago posterior al 31/10/2026
// interviene en el cálculo del saldo inicial.
// =========================================================================
FUNCTION MigrarCarteraFiscalCxC()

   LOCAL cSQL
   LOCAL cSQLQuery
   LOCAL cSQLInsert
   LOCAL oSQL

   LOCAL dFechaInicial := CToD( "01/12/2025" )
   LOCAL dFechaFinal   := CToD( "31/10/2026" )

   LOCAL nEncontradas := 0
   LOCAL nIntegradas  := 0
   LOCAL nExistentes  := 0
   LOCAL nSaldo       := 0
   LOCAL nMaestros    := 0

   LOCAL cClaveMovimiento
   LOCAL cUUID
   LOCAL cRFC
   LOCAL cNombre
   LOCAL cFormaPago
   LOCAL cIdVendedor

   LOCAL nDiasCredito
   LOCAL nSaldoInicial

   LOCAL aClientes
   LOCAL aCliente


   // ------------------------------------------------------------
   // Obtener cartera fiscal histórica pendiente al 31/10/2026.
   //
   // El último saldo insoluto considerado debe corresponder
   // únicamente a pagos realizados hasta dFechaFinal.
   // ------------------------------------------------------------

   cSQL := ;
      "SELECT " + ;
      "f.id_empresa, " + ;
      "f.id_cliente, " + ;
      "f.rfc_cliente, " + ;
      "f.nom_cliente, " + ;
      "f.folio_factura, " + ;
      "f.uuid, " + ;
      "f.fecha_factura, " + ;
      "f.id_vendedor, " + ;
      "f.forma_pago, " + ;
      "f.dias_credito, " + ;
      "DATE_ADD(f.fecha_factura, INTERVAL COALESCE(f.dias_credito,0) DAY) AS fecha_vencimiento, " + ;
      "f.sumatoria AS subtotal, " + ;
      "f.descuentos AS descuento, " + ;
      "f.iva, " + ;
      "f.total, " + ;
      "COALESCE( " + ;
      "( " + ;
      "SELECT d.saldo_insoluto " + ;
      "FROM det_complemento_pagos d " + ;
      "INNER JOIN facturas_historico cp " + ;
      "ON cp.id_empresa = d.id_empresa " + ;
      "AND cp.folio_factura = d.folio_factura " + ;
      "AND cp.tipo_cfdi = 'Pagos' " + ;
      "AND cp.tipo_comprobante = 'P' " + ;
      "AND cp.estatus = 'T' " + ;
      "AND cp.vigente = 'S' " + ;
      "WHERE d.id_empresa = f.id_empresa " + ;
      "AND d.uuid = f.uuid " + ;
      "AND d.fecha_pago <= ? " + ;
      "ORDER BY d.fecha_pago DESC, cp.fecha_timbrado DESC, d.saldo_insoluto ASC " + ;
      "LIMIT 1 " + ;
      "), " + ;
      "f.total " + ;
      ") AS saldo_inicial " + ;
      "FROM facturas_historico f " + ;
      "WHERE f.id_empresa = ? " + ;
      "AND f.tipo_cfdi = 'Normal' " + ;
      "AND f.metodo_pago LIKE '%PPD%' " + ;
      "AND f.estatus <> 'X' " + ;
      "AND f.vigente <> 'X' " + ;
      "AND f.fecha_factura >= ? " + ;
      "AND f.fecha_factura <= ? " + ;
      "HAVING saldo_inicial > 0.01 " + ;
      "ORDER BY f.id_cliente, f.fecha_factura, f.folio_factura"


   // ------------------------------------------------------------
   // Parámetros:
   //   1. Fecha máxima de los pagos históricos.
   //   2. Empresa.
   //   3. Fecha inicial.
   //   4. Fecha final.
   // ------------------------------------------------------------

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      cSQL, ;
      dFechaFinal, ;
      AppData:cIdCompany, ;
      dFechaInicial, ;
      dFechaFinal )


   Wait_On( "Iniciando integracion de CxC" )

   oSQL := AppData:oMySQLMain:Query( cSQLQuery )

   oSQL:nCursorLocation := adUseClient
   oSQL:nCursorType     := adOpenDynamic
   oSQL:nLockType       := adLockOptimistic

   oSQL:Open()

   IF ! oSQL:lOpen

      Wait_Off()

      AvisoGrande( ;
         "No fue posible obtener las facturas PPD para integrar a CxC.", ;
         "Integración CxC" )

      RETURN .F.

   ENDIF

   Wait_Off()


   // ------------------------------------------------------------
   // Confirmar integración.
   // ------------------------------------------------------------

   IF ! PreguntaGrande( ;
      "Se realizará la integración histórica de las facturas PPD a CxC." + ;
      CRLF + CRLF + ;
      "Empresa: " + AppData:cIdCompany + CRLF + ;
      "Fecha inicial: " + DToC( dFechaInicial ) + CRLF + ;
      "Fecha final: " + DToC( dFechaFinal ) + CRLF + CRLF + ;
      "Los documentos y pagos posteriores a esta fecha NO serán integrados." + ;
      CRLF + CRLF + ;
      "Este proceso modificará las tablas de CxC." + CRLF + CRLF + ;
      "¿Desea continuar?", ;
      "Integración CxC" )

      oSQL:Close()

      RETURN .F.

   ENDIF
   // ------------------------------------------------------------
   // Iniciar transacción.
   // ------------------------------------------------------------

   IF ! AppData:oMySQLMain:BeginTrans()

      oSQL:Close()

      AvisoGrande( ;
         "No fue posible iniciar la transacción de integración.", ;
         "Integración CxC" )

      RETURN .F.

   ENDIF


   // ------------------------------------------------------------
   // Recorrer las facturas históricas pendientes al corte.
   // ------------------------------------------------------------

   oSQL:GoTop()

   DO WHILE ! oSQL:Eof()

      nEncontradas++

      cUUID := ""

      IF oSQL:uuid != NIL
         cUUID := AllTrim( oSQL:uuid )
      ENDIF

      IF Empty( cUUID )
         oSQL:Skip()
         LOOP
      ENDIF


      // ---------------------------------------------------------
      // Misma clave utilizada por los CARGOS normales de factura.
      // ---------------------------------------------------------

      cClaveMovimiento := "FACTURA|" + cUUID


      // ---------------------------------------------------------
      // Evitar duplicar una factura que ya exista en CxC.
      // ---------------------------------------------------------

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT id_fila FROM mov_clientes_detalle " + ;
         "WHERE id_empresa=? " + ;
         "AND clave_movimiento=? " + ;
         "LIMIT 1", ;
         AppData:cIdCompany, ;
         cClaveMovimiento )

      IF AppData:oMySQLMain:QueryValue( cSQLQuery ) != NIL

         nExistentes++

         oSQL:Skip()
         LOOP

      ENDIF


      // ---------------------------------------------------------
      // Saldo de la factura exactamente al 31/10/2026.
      // ---------------------------------------------------------

      nSaldoInicial := oSQL:saldo_inicial

      IF nSaldoInicial == NIL
         nSaldoInicial := oSQL:total
      ENDIF

      nSaldoInicial := Round( nSaldoInicial, 2 )


      // ---------------------------------------------------------
      // Una factura totalmente liquidada al corte no forma parte
      // de la cartera inicial.
      // ---------------------------------------------------------

      IF nSaldoInicial <= 0.01
         oSQL:Skip()
         LOOP
      ENDIF


      // ---------------------------------------------------------
      // Normalizar campos que pueden contener NULL.
      // ---------------------------------------------------------

      cRFC := ""

      IF oSQL:rfc_cliente != NIL
         cRFC := AllTrim( oSQL:rfc_cliente )
      ENDIF


      cNombre := ""

      IF oSQL:nom_cliente != NIL
         cNombre := AllTrim( oSQL:nom_cliente )
      ENDIF


      cFormaPago := ""

      IF oSQL:forma_pago != NIL
         cFormaPago := AllTrim( oSQL:forma_pago )
      ENDIF


      cIdVendedor := ""

      IF oSQL:id_vendedor != NIL
         cIdVendedor := AllTrim( oSQL:id_vendedor )
      ENDIF


      nDiasCredito := 0

      IF oSQL:dias_credito != NIL
         nDiasCredito := oSQL:dias_credito
      ENDIF


      // ---------------------------------------------------------
      // Crear el CARGO histórico.
      //
      // importe_cargo   = total original de la factura.
      // saldo_documento = saldo real pendiente al 31/10/2026.
      //
      // No generamos aquí ABONOS históricos individuales.
      // El saldo_documento representa la fotografía de cartera
      // exactamente al cierre de la integración.
      // ---------------------------------------------------------

      cSQLInsert := ;
         "INSERT INTO mov_clientes_detalle (" + ;
         "clave_movimiento, " + ;
         "id_empresa, " + ;
         "id_cliente, " + ;
         "rfc_cliente, " + ;
         "nombre_cliente, " + ;
         "folio_factura, " + ;
         "uuid, " + ;
         "fecha_factura, " + ;
         "forma_pago, " + ;
         "dias_credito, " + ;
         "id_vendedor, " + ;
         "fecha_movimiento, " + ;
         "tipo_movimiento, " + ;
         "origen, " + ;
         "concepto, " + ;
         "fecha_vencimiento, " + ;
         "importe_cargo, " + ;
         "importe_abono, " + ;
         "saldo_documento, " + ;
         "num_parcialidad, " + ;
         "estatus, " + ;
         "subtotal, " + ;
         "descuento, " + ;
         "iva, " + ;
         "total" + ;
         ") VALUES (" + ;
         "?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?" + ;
         ")"


      cSQLInsert := AppData:oMySQLMain:BuildSQLSt( ;
         cSQLInsert, ;
         cClaveMovimiento, ;
         oSQL:id_empresa, ;
         oSQL:id_cliente, ;
         cRFC, ;
         cNombre, ;
         oSQL:folio_factura, ;
         cUUID, ;
         oSQL:fecha_factura, ;
         cFormaPago, ;
         nDiasCredito, ;
         cIdVendedor, ;
         oSQL:fecha_factura, ;
         "CARGO", ;
         "MIGRACION", ;
         "SALDO INICIAL CxC AL 31/10/2026", ;
         oSQL:fecha_vencimiento, ;
         oSQL:total, ;
         0, ;
         nSaldoInicial, ;
         0, ;
         "PENDIENTE", ;
         oSQL:subtotal, ;
         oSQL:descuento, ;
         oSQL:iva, ;
         oSQL:total )


      IF ! AppData:oMySQLMain:Execute( cSQLInsert )

         AppData:oMySQLMain:RollBackTrans()

         oSQL:Close()

         AvisoGrande( ;
            "Error integrando la factura " + ;
            AllTrim( oSQL:folio_factura ) + "." + ;
            CRLF + CRLF + ;
            AppData:oMySQLMain:cLastError, ;
            "Integración CxC" )

         RETURN .F.

      ENDIF


      nIntegradas++

      oSQL:Skip()

   ENDDO


   oSQL:Close()
   // ------------------------------------------------------------
   // Obtener los clientes que quedaron integrados.
   // ------------------------------------------------------------

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT DISTINCT id_cliente " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? " + ;
      "AND tipo_movimiento='CARGO' " + ;
      "AND origen='MIGRACION' " + ;
      "AND estatus<>'CANCELADO' " + ;
      "AND saldo_documento>0 " + ;
      "ORDER BY id_cliente", ;
      AppData:cIdCompany )

   aClientes := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   IF aClientes == NIL

      AppData:oMySQLMain:RollBackTrans()

      AvisoGrande( ;
         "No fue posible obtener los clientes integrados." + ;
         CRLF + CRLF + ;
         AppData:oMySQLMain:cLastError, ;
         "Integración CxC" )

      RETURN .F.

   ENDIF


   // ------------------------------------------------------------
   // Reconstruir mov_clientes_maestro.
   //
   // Se utiliza la función central de CxC para que cargos,
   // abonos, saldo y saldo vencido se calculen con las mismas
   // reglas utilizadas por el resto del sistema.
   // ------------------------------------------------------------

   FOR EACH aCliente IN aClientes

      IF ValType( aCliente ) == "H"

         IF HB_HHasKey( aCliente, "id_cliente" )

            IF ! Empty( aCliente[ "id_cliente" ] )

               IF ! ActualizarMaestroCxC( ;
                  AllTrim( aCliente[ "id_cliente" ] ) )

                  AppData:oMySQLMain:RollBackTrans()

                  AvisoGrande( ;
                     "No fue posible actualizar el maestro CxC del cliente " + ;
                     AllTrim( aCliente[ "id_cliente" ] ) + "." + ;
                     CRLF + CRLF + ;
                     AppData:oMySQLMain:cLastError, ;
                     "Integración CxC" )

                  RETURN .F.

               ENDIF

               nMaestros++

            ENDIF

         ENDIF

      ENDIF

   NEXT


   // ------------------------------------------------------------
   // Confirmar la integración completa.
   // ------------------------------------------------------------

   IF ! AppData:oMySQLMain:CommitTrans()

      AppData:oMySQLMain:RollBackTrans()

      AvisoGrande( ;
         "No fue posible confirmar la integración de CxC." + ;
         CRLF + CRLF + ;
         AppData:oMySQLMain:cLastError, ;
         "Integración CxC" )

      RETURN .F.

   ENDIF


   // ------------------------------------------------------------
   // Resultado final.
   // ------------------------------------------------------------

   InfoGrande( ;
      "INTEGRACIÓN HISTÓRICA CxC TERMINADA" + ;
      CRLF + CRLF + ;
      "Empresa: " + AppData:cIdCompany + CRLF + ;
      "Periodo: " + DToC( dFechaInicial ) + ;
      " al " + DToC( dFechaFinal ) + CRLF + CRLF + ;
      "Facturas encontradas: " + ;
      AllTrim( Str( nEncontradas ) ) + CRLF + ;
      "Facturas integradas: " + ;
      AllTrim( Str( nIntegradas ) ) + CRLF + ;
      "Facturas ya existentes: " + ;
      AllTrim( Str( nExistentes ) ) + CRLF + ;
      "Clientes actualizados: " + ;
      AllTrim( Str( nMaestros ) ) + CRLF + CRLF + ;
      "La integración quedó cerrada al 31/10/2026." + CRLF + ;
      "Los movimientos posteriores corresponden al nuevo CxC.", ;
      "Integración CxC" )


RETURN .T.

//------------------------------------------------------------------------------
FUNCTION IntegrarCarteraInicial()

   LOCAL cSQL
   LOCAL cSQLQuery
   LOCAL cPasoError := ""
   LOCAL cClaveMovimiento
   LOCAL cFolio := ""

   LOCAL aCargos
   LOCAL hCargo

   LOCAL nYaIntegrados
   LOCAL nDocumentos
   LOCAL nClientes
   LOCAL nProcesados := 0

   LOCAL nSaldoInicial
   LOCAL nSaldoCargo
   LOCAL nTotalIntegrado := 0

   LOCAL nPendientesFinal
   LOCAL nAbonosFinal
   LOCAL nSaldoFinal
   LOCAL nTotalAbonosFinal

   LOCAL dFechaIntegracion := CToD( "01/11/2026" )


   // ========================================================================
   // 1. PROTECCION CONTRA DOBLE EJECUCION
   // ========================================================================

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COUNT(*) " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "AND tipo_movimiento = 'ABONO' " + ;
      "AND origen = 'INTEGRACION'", ;
      AppData:cIDCompany )

   nYaIntegrados := AppData:oMySQLMain:QueryValue( cSQL )

   IF nYaIntegrados == NIL
      nYaIntegrados := 0
   ENDIF

   IF nYaIntegrados > 0

      AvisoGrande( ;
         "El proceso de integracion de cartera ya fue ejecutado." + ;
         CRLF + CRLF + ;
         "Se encontraron " + ;
         AllTrim( Str( nYaIntegrados ) ) + ;
         " movimientos ABONO INTEGRACION." + ;
         CRLF + CRLF + ;
         "Por seguridad el proceso no puede ejecutarse nuevamente.", ;
         "Integracion de cartera" )

      RETURN .F.

   ENDIF


   // ========================================================================
   // 2. OBTENER EXCLUSIVAMENTE LOS CARGOS GENERADOS POR LA MIGRACION
   //
   // MigrarCarteraFiscalCxC() ya genero la fotografia de cartera
   // exactamente al cierre del 31/10/2026.
   //
   // Esta funcion NO vuelve a consultar facturas_historico ni
   // det_complemento_pagos.
   // ========================================================================

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT " + ;
      "id_fila, id_empresa, id_cliente, rfc_cliente, nombre_cliente, " + ;
      "folio_factura, uuid, fecha_factura, forma_pago, dias_credito, " + ;
      "id_vendedor, fecha_vencimiento, saldo_documento " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "AND tipo_movimiento = 'CARGO' " + ;
      "AND origen = 'MIGRACION' " + ;
      "AND estatus <> 'CANCELADO' " + ;
      "AND saldo_documento > 0 " + ;
      "ORDER BY id_cliente, id_fila", ;
      AppData:cIDCompany )

   aCargos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF aCargos == NIL

      AvisoGrande( ;
         "No fue posible obtener los CARGOS de MIGRACION." + ;
         CRLF + CRLF + ;
         AppData:oMySQLMain:cLastError, ;
         "Integracion de cartera" )

      RETURN .F.

   ENDIF

   nDocumentos := Len( aCargos )


   // ========================================================================
   // 3. NO HAY NADA QUE INTEGRAR
   // ========================================================================

   IF nDocumentos == 0

      InfoGrande( ;
         "No existen CARGOS de MIGRACION pendientes de integrar.", ;
         "Integracion de cartera" )

      RETURN .F.

   ENDIF


   // ========================================================================
   // 4. CALCULAR EL SALDO REAL QUE SE VA A INTEGRAR
   // ========================================================================

   nSaldoInicial := 0

   FOR EACH hCargo IN aCargos

      IF hCargo[ "saldo_documento" ] != NIL
         nSaldoInicial += hCargo[ "saldo_documento" ]
      ENDIF

   NEXT

   nSaldoInicial := Round( nSaldoInicial, 2 )


   // ========================================================================
   // 5. CONTAR CLIENTES DIFERENTES
   // ========================================================================

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COUNT(DISTINCT id_cliente) " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "AND tipo_movimiento = 'CARGO' " + ;
      "AND origen = 'MIGRACION' " + ;
      "AND estatus <> 'CANCELADO' " + ;
      "AND saldo_documento > 0", ;
      AppData:cIDCompany )

   nClientes := AppData:oMySQLMain:QueryValue( cSQL )

   IF nClientes == NIL
      nClientes := 0
   ENDIF


   // ========================================================================
   // 6. VALIDACION DE CONSISTENCIA
   //
   // Ya NO utilizamos cantidades historicas fijas.
   // La cartera valida es exactamente la que acaba de generar
   // MigrarCarteraFiscalCxC().
   // ========================================================================

   IF nClientes <= 0 .OR. ;
      nDocumentos <= 0 .OR. ;
      nSaldoInicial <= 0

      AvisoGrande( ;
         "La cartera obtenida para integracion no es valida." + ;
         CRLF + CRLF + ;
         "Clientes encontrados: " + ;
         AllTrim( Str( nClientes ) ) + CRLF + ;
         "Documentos encontrados: " + ;
         AllTrim( Str( nDocumentos ) ) + CRLF + ;
         "Saldo encontrado: $" + ;
         Transform( nSaldoInicial, "999,999,999.99" ) + ;
         CRLF + CRLF + ;
         "No se realizo ningun cambio.", ;
         "Integracion de cartera" )

      RETURN .F.

   ENDIF


   // ========================================================================
   // 7. CONFIRMACION HUMANA
   // ========================================================================

   IF ! PreguntaGrande( ;
      "Se realizara la liquidacion tecnica de la cartera inicial." + ;
      CRLF + CRLF + ;
      "Corte historico: 31/10/2026" + CRLF + ;
      "Fecha de integracion: 01/11/2026" + ;
      CRLF + CRLF + ;
      "Clientes: " + ;
      AllTrim( Str( nClientes ) ) + CRLF + ;
      "Documentos: " + ;
      AllTrim( Str( nDocumentos ) ) + CRLF + ;
      "Importe: $" + ;
      Transform( nSaldoInicial, "999,999,999.99" ) + ;
      CRLF + CRLF + ;
      "Se generara un ABONO INTEGRACION por cada documento." + ;
      CRLF + ;
      "Los CARGOS de MIGRACION quedaran LIQUIDADOS." + ;
      CRLF + CRLF + ;
      "Los movimientos posteriores al 31/10/2026 no forman " + ;
      "parte de este proceso." + ;
      CRLF + CRLF + ;
      "Desea continuar?", ;
      "Integracion de cartera" )

      RETURN .F.

   ENDIF
   // ========================================================================
   // 8. A PARTIR DE AQUI TODO ES UNA SOLA TRANSACCION
   // ========================================================================

   cPasoError := "INICIAR TRANSACCION"

   IF ! AppData:oMySQLMain:BeginTrans()

      AvisoGrande( ;
         "No fue posible iniciar la transaccion." + ;
         CRLF + CRLF + ;
         AppData:oMySQLMain:cLastError, ;
         "Integracion de cartera" )

      RETURN .F.

   ENDIF


   // ========================================================================
   // 9. GENERAR UN ABONO INTEGRACION POR CADA CARGO DE MIGRACION
   //
   // Cada ABONO queda relacionado directamente con el CARGO mediante:
   //
   //    id_fila_relacionada = id_fila del CARGO
   //    uuid_relacionado    = uuid de la factura
   //
   // El importe del ABONO es exactamente el saldo_documento que tenia
   // el CARGO al cierre historico del 31/10/2026.
   // ========================================================================

   FOR EACH hCargo IN aCargos

      cFolio := ""

      IF hCargo[ "folio_factura" ] != NIL
         cFolio := AllTrim( hCargo[ "folio_factura" ] )
      ENDIF


      nSaldoCargo := 0

      IF hCargo[ "saldo_documento" ] != NIL
         nSaldoCargo := Round( hCargo[ "saldo_documento" ], 2 )
      ENDIF


      // --------------------------------------------------------------------
      // Por seguridad ignoramos cualquier CARGO sin saldo.
      // --------------------------------------------------------------------

      IF nSaldoCargo <= 0
         LOOP
      ENDIF


      // --------------------------------------------------------------------
      // Clave unica del movimiento de integracion.
      // --------------------------------------------------------------------

      cClaveMovimiento := ;
         "INTEGRACION|" + ;
         AppData:cIDCompany + "|" + ;
         AllTrim( Str( hCargo[ "id_fila" ] ) )


      // --------------------------------------------------------------------
      // Segunda proteccion contra duplicados.
      //
      // Aunque al inicio comprobamos que no existan movimientos de
      // INTEGRACION, verificamos individualmente cada CARGO antes de insertar.
      // --------------------------------------------------------------------

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT COUNT(*) " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE id_empresa = ? " + ;
         "AND clave_movimiento = ?", ;
         AppData:cIDCompany, ;
         cClaveMovimiento )

      nYaIntegrados := AppData:oMySQLMain:QueryValue( cSQL )

      IF nYaIntegrados == NIL
         nYaIntegrados := 0
      ENDIF

      IF nYaIntegrados > 0

         cPasoError := ;
            "MOVIMIENTO DE INTEGRACION DUPLICADO - " + cFolio

         AppData:oMySQLMain:RollBackTrans()

         AvisoGrande( ;
            "Se encontro un movimiento de integracion ya existente." + ;
            CRLF + CRLF + ;
            "Factura: " + cFolio + CRLF + ;
            "Clave: " + cClaveMovimiento + ;
            CRLF + CRLF + ;
            "No se realizo ningun cambio.", ;
            "Integracion de cartera" )

         RETURN .F.

      ENDIF


      // ====================================================================
      // 10. BLOQUEAR EL CARGO Y VOLVER A LEER SU SALDO
      //
      // No utilizamos cSQL continuado con comentarios intermedios.
      // ====================================================================

      cPasoError := "BLOQUEAR CARGO - " + cFolio

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT saldo_documento " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE id_empresa = ? " + ;
         "AND id_fila = ? " + ;
         "AND tipo_movimiento = 'CARGO' " + ;
         "AND origen = 'MIGRACION' " + ;
         "AND estatus <> 'CANCELADO' " + ;
         "FOR UPDATE", ;
         AppData:cIDCompany, ;
         hCargo[ "id_fila" ] )

      nSaldoCargo := AppData:oMySQLMain:QueryValue( cSQL )

      IF nSaldoCargo == NIL

         AppData:oMySQLMain:RollBackTrans()

         AvisoGrande( ;
            "No fue posible bloquear el CARGO de la factura " + ;
            cFolio + "." + ;
            CRLF + CRLF + ;
            "Paso: " + cPasoError, ;
            "Integracion de cartera" )

         RETURN .F.

      ENDIF

      nSaldoCargo := Round( nSaldoCargo, 2 )


      // --------------------------------------------------------------------
      // El saldo pudo cambiar entre la lectura inicial y el bloqueo.
      // Si ya esta liquidado no debemos generar otro ABONO.
      // --------------------------------------------------------------------

      IF nSaldoCargo <= 0
         LOOP
      ENDIF


      // ====================================================================
      // 11. INSERTAR ABONO TECNICO DE INTEGRACION
      // ====================================================================

      cPasoError := "INSERTAR ABONO INTEGRACION - " + cFolio

      cSQL := ;
         "INSERT INTO mov_clientes_detalle (" + ;
         "clave_movimiento, " + ;
         "id_empresa, " + ;
         "id_cliente, " + ;
         "rfc_cliente, " + ;
         "nombre_cliente, " + ;
         "folio_factura, " + ;
         "uuid, " + ;
         "fecha_factura, " + ;
         "forma_pago, " + ;
         "dias_credito, " + ;
         "id_vendedor, " + ;
         "fecha_movimiento, " + ;
         "tipo_movimiento, " + ;
         "origen, " + ;
         "concepto, " + ;
         "fecha_vencimiento, " + ;
         "importe_cargo, " + ;
         "importe_abono, " + ;
         "saldo_documento, " + ;
         "id_fila_relacionada, " + ;
         "uuid_relacionado, " + ;
         "num_parcialidad, " + ;
         "estatus, " + ;
         "subtotal, " + ;
         "descuento, " + ;
         "iva, " + ;
         "total" + ;
         ") VALUES (" + ;
         "?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?" + ;
         ")"


      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         cSQL, ;
         cClaveMovimiento, ;
         hCargo[ "id_empresa" ], ;
         hCargo[ "id_cliente" ], ;
         hCargo[ "rfc_cliente" ], ;
         hCargo[ "nombre_cliente" ], ;
         hCargo[ "folio_factura" ], ;
         hCargo[ "uuid" ], ;
         hCargo[ "fecha_factura" ], ;
         hCargo[ "forma_pago" ], ;
         hCargo[ "dias_credito" ], ;
         hCargo[ "id_vendedor" ], ;
         dFechaIntegracion, ;
         "ABONO", ;
         "INTEGRACION", ;
         "INTEGRACION CARTERA INICIAL", ;
         hCargo[ "fecha_vencimiento" ], ;
         0, ;
         nSaldoCargo, ;
         0, ;
         hCargo[ "id_fila" ], ;
         hCargo[ "uuid" ], ;
         0, ;
         "APLICADO", ;
         0, ;
         0, ;
         0, ;
         nSaldoCargo )


      IF ! AppData:oMySQLMain:Execute( cSQLQuery )

         AppData:oMySQLMain:RollBackTrans()

         AvisoGrande( ;
            "Error generando el ABONO de integracion." + ;
            CRLF + CRLF + ;
            "Factura: " + cFolio + CRLF + ;
            "Paso: " + cPasoError + ;
            CRLF + CRLF + ;
            AppData:oMySQLMain:cLastError, ;
            "Integracion de cartera" )

         RETURN .F.

      ENDIF


      // ====================================================================
      // 12. LIQUIDAR EL CARGO DE MIGRACION
      // ====================================================================

      cPasoError := "LIQUIDAR CARGO - " + cFolio

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE mov_clientes_detalle " + ;
         "SET saldo_documento = 0, estatus = 'LIQUIDADO' " + ;
         "WHERE id_empresa = ? " + ;
         "AND id_fila = ? " + ;
         "AND tipo_movimiento = 'CARGO' " + ;
         "AND origen = 'MIGRACION'", ;
         AppData:cIDCompany, ;
         hCargo[ "id_fila" ] )

      IF ! AppData:oMySQLMain:Execute( cSQLQuery )

         AppData:oMySQLMain:RollBackTrans()

         AvisoGrande( ;
            "Error liquidando el CARGO de migracion." + ;
            CRLF + CRLF + ;
            "Factura: " + cFolio + CRLF + ;
            "Paso: " + cPasoError + ;
            CRLF + CRLF + ;
            AppData:oMySQLMain:cLastError, ;
            "Integracion de cartera" )

         RETURN .F.

      ENDIF


      nProcesados++
      nTotalIntegrado += nSaldoCargo

   NEXT


   nTotalIntegrado := Round( nTotalIntegrado, 2 )

   // ========================================================================
   // 13. VALIDAR QUE SE PROCESARON TODOS LOS DOCUMENTOS
   // ========================================================================

   IF nProcesados != nDocumentos

      cPasoError := "VALIDAR DOCUMENTOS PROCESADOS"

      AppData:oMySQLMain:RollBackTrans()

      AvisoGrande( ;
         "La cantidad de documentos procesados no coincide " + ;
         "con la cartera inicial." + CRLF + CRLF + ;
         "Documentos esperados: " + ;
         AllTrim( Str( nDocumentos ) ) + CRLF + ;
         "Documentos procesados: " + ;
         AllTrim( Str( nProcesados ) ) + CRLF + CRLF + ;
         "No se realizo ningun cambio.", ;
         "Integracion de cartera" )

      RETURN .F.

   ENDIF


   // ========================================================================
   // 14. VALIDAR IMPORTE TOTAL INTEGRADO
   //
   // El total de los ABONOS INTEGRACION debe coincidir exactamente
   // con el saldo inicial obtenido antes de iniciar la transaccion.
   // ========================================================================

   IF Abs( nTotalIntegrado - nSaldoInicial ) > 0.01

      cPasoError := "VALIDAR IMPORTE INTEGRADO"

      AppData:oMySQLMain:RollBackTrans()

      AvisoGrande( ;
         "El importe integrado no coincide con la cartera inicial." + ;
         CRLF + CRLF + ;
         "Saldo esperado: $" + ;
         Transform( nSaldoInicial, "999,999,999.99" ) + CRLF + ;
         "Saldo integrado: $" + ;
         Transform( nTotalIntegrado, "999,999,999.99" ) + ;
         CRLF + CRLF + ;
         "No se realizo ningun cambio.", ;
         "Integracion de cartera" )

      RETURN .F.

   ENDIF


   // ========================================================================
   // 15. VALIDAR LOS ABONOS GENERADOS DENTRO DE LA TRANSACCION
   // ========================================================================

   cPasoError := "VALIDAR ABONOS DE INTEGRACION"

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COUNT(*) " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "AND tipo_movimiento = 'ABONO' " + ;
      "AND origen = 'INTEGRACION' " + ;
      "AND estatus <> 'CANCELADO'", ;
      AppData:cIDCompany )

   nAbonosFinal := AppData:oMySQLMain:QueryValue( cSQL )

   IF nAbonosFinal == NIL
      nAbonosFinal := 0
   ENDIF


   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COALESCE(SUM(importe_abono),0) " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "AND tipo_movimiento = 'ABONO' " + ;
      "AND origen = 'INTEGRACION' " + ;
      "AND estatus <> 'CANCELADO'", ;
      AppData:cIDCompany )

   nTotalAbonosFinal := AppData:oMySQLMain:QueryValue( cSQL )

   IF nTotalAbonosFinal == NIL
      nTotalAbonosFinal := 0
   ENDIF

   nTotalAbonosFinal := Round( nTotalAbonosFinal, 2 )


   IF nAbonosFinal != nDocumentos .OR. ;
      Abs( nTotalAbonosFinal - nSaldoInicial ) > 0.01

      AppData:oMySQLMain:RollBackTrans()

      AvisoGrande( ;
         "La validacion final de los ABONOS DE INTEGRACION fallo." + ;
         CRLF + CRLF + ;
         "Documentos esperados: " + ;
         AllTrim( Str( nDocumentos ) ) + CRLF + ;
         "Abonos generados: " + ;
         AllTrim( Str( nAbonosFinal ) ) + CRLF + ;
         "Importe esperado: $" + ;
         Transform( nSaldoInicial, "999,999,999.99" ) + CRLF + ;
         "Importe generado: $" + ;
         Transform( nTotalAbonosFinal, "999,999,999.99" ) + ;
         CRLF + CRLF + ;
         "No se realizo ningun cambio.", ;
         "Integracion de cartera" )

      RETURN .F.

   ENDIF


   // ========================================================================
   // 16. VALIDAR QUE NO QUEDE NINGUN CARGO MIGRACION CON SALDO
   // ========================================================================

   cPasoError := "VALIDAR CARGOS PENDIENTES"

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COUNT(*) " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "AND tipo_movimiento = 'CARGO' " + ;
      "AND origen = 'MIGRACION' " + ;
      "AND estatus <> 'CANCELADO' " + ;
      "AND saldo_documento > 0.01", ;
      AppData:cIDCompany )

   nPendientesFinal := AppData:oMySQLMain:QueryValue( cSQL )

   IF nPendientesFinal == NIL
      nPendientesFinal := 0
   ENDIF

   IF nPendientesFinal > 0

      AppData:oMySQLMain:RollBackTrans()

      AvisoGrande( ;
         "Quedaron CARGOS DE MIGRACION con saldo pendiente." + ;
         CRLF + CRLF + ;
         "Documentos pendientes: " + ;
         AllTrim( Str( nPendientesFinal ) ) + CRLF + CRLF + ;
         "No se realizo ningun cambio.", ;
         "Integracion de cartera" )

      RETURN .F.

   ENDIF


   // ========================================================================
   // 17. ACTUALIZAR MAESTRO CxC DE LOS CLIENTES INVOLUCRADOS
   // ========================================================================

   cPasoError := "ACTUALIZAR MAESTRO CxC"

   FOR EACH hCargo IN aCargos

      IF hCargo[ "id_cliente" ] != NIL

         IF ! Empty( hCargo[ "id_cliente" ] )

            IF ! ActualizarMaestroCxC( ;
               AllTrim( hCargo[ "id_cliente" ] ) )

               AppData:oMySQLMain:RollBackTrans()

               AvisoGrande( ;
                  "No fue posible actualizar el maestro CxC." + ;
                  CRLF + CRLF + ;
                  "Cliente: " + ;
                  AllTrim( hCargo[ "id_cliente" ] ) + ;
                  CRLF + CRLF + ;
                  AppData:oMySQLMain:cLastError, ;
                  "Integracion de cartera" )

               RETURN .F.

            ENDIF

         ENDIF

      ENDIF

   NEXT


   // ========================================================================
   // 18. VALIDAR SALDO FINAL DE LOS CARGOS MIGRACION
   // ========================================================================

   cPasoError := "VALIDAR SALDO FINAL"

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT COALESCE(SUM(saldo_documento),0) " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "AND tipo_movimiento = 'CARGO' " + ;
      "AND origen = 'MIGRACION' " + ;
      "AND estatus <> 'CANCELADO'", ;
      AppData:cIDCompany )

   nSaldoFinal := AppData:oMySQLMain:QueryValue( cSQL )

   IF nSaldoFinal == NIL
      nSaldoFinal := 0
   ENDIF

   nSaldoFinal := Round( nSaldoFinal, 2 )

   IF Abs( nSaldoFinal ) > 0.01

      AppData:oMySQLMain:RollBackTrans()

      AvisoGrande( ;
         "El saldo final de los CARGOS DE MIGRACION no es cero." + ;
         CRLF + CRLF + ;
         "Saldo encontrado: $" + ;
         Transform( nSaldoFinal, "999,999,999.99" ) + ;
         CRLF + CRLF + ;
         "No se realizo ningun cambio.", ;
         "Integracion de cartera" )

      RETURN .F.

   ENDIF


   // ========================================================================
   // 19. CONFIRMAR TRANSACCION
   // ========================================================================

   cPasoError := "CONFIRMAR TRANSACCION"

   IF ! AppData:oMySQLMain:CommitTrans()

      AppData:oMySQLMain:RollBackTrans()

      AvisoGrande( ;
         "No fue posible confirmar la integracion de cartera." + ;
         CRLF + CRLF + ;
         "Paso: " + cPasoError + CRLF + CRLF + ;
         AppData:oMySQLMain:cLastError, ;
         "Integracion de cartera" )

      RETURN .F.

   ENDIF


   // ========================================================================
   // 20. RESULTADO FINAL
   // ========================================================================

   InfoGrande( ;
      "INTEGRACION DE CARTERA TERMINADA" + ;
      CRLF + CRLF + ;
      "Corte historico: 31/10/2026" + CRLF + ;
      "Fecha de integracion: " + ;
      DToC( dFechaIntegracion ) + CRLF + CRLF + ;
      "Clientes: " + ;
      AllTrim( Str( nClientes ) ) + CRLF + ;
      "Documentos integrados: " + ;
      AllTrim( Str( nProcesados ) ) + CRLF + ;
      "Importe integrado: $" + ;
      Transform( nTotalIntegrado, "999,999,999.99" ) + ;
      CRLF + CRLF + ;
      "Los CARGOS de MIGRACION quedaron LIQUIDADOS." + CRLF + ;
      "Los ABONOS de INTEGRACION quedaron registrados." + CRLF + ;
      "La cartera historica quedo cerrada al 31/10/2026.", ;
      "Integracion de cartera" )


RETURN .T.


//------------------------------------------------------------------------------
FUNCTION ActualizarMaestroIntegracion()

   LOCAL aClientes
   LOCAL hCliente

   LOCAL cSQL
   LOCAL cSQLQuery

   LOCAL cIdCliente
   LOCAL cRFC
   LOCAL cNombre

   LOCAL nCargos
   LOCAL nAbonos
   LOCAL nSaldo
   LOCAL nSaldoVencido
   LOCAL nIdFila
   LOCAL nDiasCredito

   LOCAL dUltimaCompra
   LOCAL dUltimoAbono


   // ========================================================================
   // 1. OBTENER LOS CLIENTES AFECTADOS
   // ========================================================================
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT " + ;
      "id_cliente, " + ;
      "MAX(rfc_cliente) AS rfc_cliente, " + ;
      "MAX(nombre_cliente) AS nombre_cliente " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "AND tipo_movimiento = 'CARGO' " + ;
      "AND origen = 'MIGRACION' " + ;
      "GROUP BY id_cliente " + ;
      "ORDER BY id_cliente", ;
      AppData:cIDCompany )

   aClientes := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF Len( aClientes ) == 0
      RETURN .F.
   ENDIF


   // ========================================================================
   // 2. RECORRER CLIENTES
   // ========================================================================
   FOR EACH hCliente IN aClientes

      cIdCliente := hCliente[ "id_cliente" ]
      cRFC       := hCliente[ "rfc_cliente" ]
      cNombre    := hCliente[ "nombre_cliente" ]


      // ---------------------------------------------------------------------
      // CARGOS
      // ---------------------------------------------------------------------
      cSQLQuery := ;
         "SELECT COALESCE(SUM(importe_cargo),0) " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE id_empresa=? AND id_cliente=?"

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         cSQLQuery, ;
         AppData:cIDCompany, ;
         cIdCliente )

      nCargos := AppData:oMySQLMain:QueryValue( cSQL )

      IF nCargos == NIL
         nCargos := 0
      ENDIF


      // ---------------------------------------------------------------------
      // ABONOS
      // ---------------------------------------------------------------------
      cSQLQuery := ;
         "SELECT COALESCE(SUM(importe_abono),0) " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE id_empresa=? AND id_cliente=?"

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         cSQLQuery, ;
         AppData:cIDCompany, ;
         cIdCliente )

      nAbonos := AppData:oMySQLMain:QueryValue( cSQL )

      IF nAbonos == NIL
         nAbonos := 0
      ENDIF

      nSaldo := nCargos - nAbonos

      IF Abs( nSaldo ) < 0.01
         nSaldo := 0
      ENDIF


      // ---------------------------------------------------------------------
      // SALDO VENCIDO
      // ---------------------------------------------------------------------
      cSQLQuery := ;
         "SELECT COALESCE(SUM(saldo_documento),0) " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE id_empresa=? AND id_cliente=? AND " + ;
         "tipo_movimiento='CARGO' AND " + ;
         "saldo_documento>0 AND " + ;
         "fecha_vencimiento<?"

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         cSQLQuery, ;
         AppData:cIDCompany, ;
         cIdCliente, ;
         Date() )

      nSaldoVencido := AppData:oMySQLMain:QueryValue( cSQL )

      IF nSaldoVencido == NIL
         nSaldoVencido := 0
      ENDIF


      // ---------------------------------------------------------------------
      // ÚLTIMA COMPRA
      // ---------------------------------------------------------------------
      cSQLQuery := ;
         "SELECT MAX(fecha_factura) " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE id_empresa=? AND id_cliente=? AND " + ;
         "tipo_movimiento='CARGO'"

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         cSQLQuery, ;
         AppData:cIDCompany, ;
         cIdCliente )

      dUltimaCompra := AppData:oMySQLMain:QueryValue( cSQL )


      // ---------------------------------------------------------------------
      // DÍAS DE CRÉDITO
      // ---------------------------------------------------------------------
      cSQLQuery := ;
         "SELECT dias_credito " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE id_empresa=? AND id_cliente=? AND " + ;
         "tipo_movimiento='CARGO' " + ;
         "ORDER BY fecha_factura DESC, id_fila DESC LIMIT 1"

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         cSQLQuery, ;
         AppData:cIDCompany, ;
         cIdCliente )

      nDiasCredito := AppData:oMySQLMain:QueryValue( cSQL )

      IF nDiasCredito == NIL
         nDiasCredito := 0
      ENDIF


      // ---------------------------------------------------------------------
      // ÚLTIMO ABONO
      // ---------------------------------------------------------------------
      cSQLQuery := ;
         "SELECT MAX(fecha_movimiento) " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE id_empresa=? AND id_cliente=? AND " + ;
         "tipo_movimiento='ABONO'"

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         cSQLQuery, ;
         AppData:cIDCompany, ;
         cIdCliente )

      dUltimoAbono := AppData:oMySQLMain:QueryValue( cSQL )


      // ---------------------------------------------------------------------
      // BUSCAR MAESTRO
      // ---------------------------------------------------------------------
      cSQLQuery := ;
         "SELECT id_fila " + ;
         "FROM mov_clientes_maestro " + ;
         "WHERE id_empresa=? AND id_cliente=? LIMIT 1"

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         cSQLQuery, ;
         AppData:cIDCompany, ;
         cIdCliente )

      nIdFila := AppData:oMySQLMain:QueryValue( cSQL )


      // =====================================================================
      // 3. INSERTAR SI NO EXISTE
      // =====================================================================
      IF nIdFila == NIL

         cSQLQuery := ;
            "INSERT INTO mov_clientes_maestro (" + ;
            "id_empresa,id_cliente,rfc_cliente,nombre_cliente," + ;
            "ultima_compra,limite_credito,dias_credito," + ;
            "cargos,abonos,saldo,saldo_vencido,ultimo_abono," + ;
            "fecha_actualizacion" + ;
            ") VALUES (?,?,?,?,?,?,?,?,?,?,?,?,NOW())"

         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            cSQLQuery, ;
            AppData:cIDCompany, ;
            cIdCliente, ;
            cRFC, ;
            cNombre, ;
            dUltimaCompra, ;
            0, ;
            nDiasCredito, ;
            nCargos, ;
            nAbonos, ;
            nSaldo, ;
            nSaldoVencido, ;
            dUltimoAbono )


      // =====================================================================
      // 4. ACTUALIZAR SI YA EXISTE
      // =====================================================================
      ELSE

         cSQLQuery := ;
            "UPDATE mov_clientes_maestro SET " + ;
            "rfc_cliente=?," + ;
            "nombre_cliente=?," + ;
            "ultima_compra=?," + ;
            "dias_credito=?," + ;
            "cargos=?," + ;
            "abonos=?," + ;
            "saldo=?," + ;
            "saldo_vencido=?," + ;
            "ultimo_abono=?," + ;
            "fecha_actualizacion=NOW() " + ;
            "WHERE id_empresa=? AND id_cliente=?"

         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            cSQLQuery, ;
            cRFC, ;
            cNombre, ;
            dUltimaCompra, ;
            nDiasCredito, ;
            nCargos, ;
            nAbonos, ;
            nSaldo, ;
            nSaldoVencido, ;
            dUltimoAbono, ;
            AppData:cIDCompany, ;
            cIdCliente )

      ENDIF


      // =====================================================================
      // 5. EJECUTAR INSERT / UPDATE
      // =====================================================================
      IF ! AppData:oMySQLMain:Execute( cSQL )
         RETURN .F.
      ENDIF

   NEXT

RETURN .T.

//------------------------------------------------------------------------------
FUNCTION CancelarFacturaCxC( cUUID, cMotivo, cError )

   LOCAL cSQL
   LOCAL aCargos
   LOCAL hCargo
   LOCAL cIdCliente
   LOCAL aClientes := {}
   LOCAL nAbonosActivos
   LOCAL cObservacion

   DEFAULT cMotivo TO "CANCELACION FISCAL"

   // cError (por referencia) regresa el motivo cuando no se pudo cancelar.
   cError := ""

   IF cUUID == NIL
      cError := "La factura no tiene UUID."
      RETURN .F.
   ENDIF

   cUUID := AllTrim( cUUID )

   IF Empty( cUUID )
      cError := "La factura no tiene UUID."
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // TODOS los CARGOS activos con ese UUID, de cualquier origen.
   // COALESCE: un estatus NULL tambien es activo.
   //
   // Sin cargos activos: factura PUE (no esta en CxC) o ya cancelada.
   // La operacion es idempotente.
   // -------------------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila, id_cliente " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "  AND uuid = ? " + ;
      "  AND tipo_movimiento = 'CARGO' " + ;
      "  AND COALESCE(estatus,'') <> 'CANCELADO' " + ;
      "ORDER BY id_fila", ;
      AppData:cIdCompany, ;
      cUUID )

   IF Len( AppData:oMySQLMain:QueryArrayHash( cSQL ) ) == 0
      RETURN .T.
   ENDIF

   // =========================================================================
   // TRANSACCION
   // =========================================================================
   IF ! AppData:oMySQLMain:BeginTrans()
      cError := "No se pudo iniciar la transaccion en CxC."
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // Bloquear los CARGOS y volver a leerlos dentro de la transaccion.
   // -------------------------------------------------------------------------
   aCargos := AppData:oMySQLMain:QueryArrayHash( cSQL + " FOR UPDATE" )

   IF Len( aCargos ) == 0
      AppData:oMySQLMain:RollBackTrans()
      RETURN .T.
   ENDIF

   // -------------------------------------------------------------------------
   // Un CARGO con ABONOS activos NO puede desaparecer de CxC: primero deben
   // cancelarse los pagos/complementos. Si uno tiene abonos, no se cancela
   // ninguno.
   // -------------------------------------------------------------------------
   FOR EACH hCargo IN aCargos

      nAbonosActivos := AppData:oMySQLMain:QueryValue( ;
         AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT COUNT(*) " + ;
            "FROM mov_clientes_detalle " + ;
            "WHERE id_empresa = ? " + ;
            "  AND id_fila_relacionada = ? " + ;
            "  AND tipo_movimiento = 'ABONO' " + ;
            "  AND COALESCE(estatus,'') <> 'CANCELADO'", ;
            AppData:cIdCompany, ;
            hCargo[ "id_fila" ] ) )

      IF Val( hb_ValToStr( nAbonosActivos ) ) > 0
         cError := "El cargo (id_fila " + hb_ValToStr( hCargo[ "id_fila" ] ) + ;
                   ") tiene pagos aplicados en CxC."
         AppData:oMySQLMain:RollBackTrans()
         RETURN .F.
      ENDIF

   NEXT

   // -------------------------------------------------------------------------
   // Conservamos los movimientos como historial: NO borramos importe_cargo
   // ni total. Unicamente dejan de tener efecto financiero.
   // -------------------------------------------------------------------------
   cObservacion := "Cancelado por cancelacion de la factura ante el SAT. UUID " + ;
                   cUUID + ". Motivo " + AllTrim( cMotivo ) + "."

   IF Len( aCargos ) > 1
      cObservacion += " Habia " + hb_NToS( Len( aCargos ) ) + ;
                      " cargos activos con este UUID; se cancelaron todos."
   ENDIF

   cObservacion := TextoObservacionCxC( cObservacion )

   FOR EACH hCargo IN aCargos

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE mov_clientes_detalle " + ;
         "SET estatus = 'CANCELADO', " + ;
         "    saldo_documento = 0, " + ;
         "    concepto = ?, " + ;
         "    observaciones = RIGHT( CONCAT_WS( ' | ', observaciones, ? ), 500 ) " + ;
         "WHERE id_empresa = ? " + ;
         "  AND id_fila = ?", ;
         "FACTURA CANCELADA - " + AllTrim( cMotivo ), ;
         cObservacion, ;
         AppData:cIdCompany, ;
         hCargo[ "id_fila" ] )

      IF ! AppData:oMySQLMain:Execute( cSQL )
         cError := "No se pudo actualizar el cargo: " + AppData:oMySQLMain:cLastError
         AppData:oMySQLMain:RollBackTrans()
         RETURN .F.
      ENDIF

      // Clientes a recalcular (normalmente uno).
      cIdCliente := HB_HGetDef( hCargo, "id_cliente", "" )
      cIdCliente := IIF( ValType( cIdCliente ) == "C", AllTrim( cIdCliente ), "" )

      IF ! Empty( cIdCliente ) .AND. AScan( aClientes, cIdCliente ) == 0
         AAdd( aClientes, cIdCliente )
      ENDIF

   NEXT

   // -------------------------------------------------------------------------
   // Reconstruir maestro utilizando unicamente movimientos activos.
   // -------------------------------------------------------------------------
   FOR EACH cIdCliente IN aClientes
      IF ! ActualizarMaestroCxC( cIdCliente )
         cError := "No se pudo recalcular el maestro CxC del cliente " + cIdCliente + "."
         AppData:oMySQLMain:RollBackTrans()
         RETURN .F.
      ENDIF
   NEXT

   IF ! AppData:oMySQLMain:CommitTrans()
      cError := "No se pudo confirmar la cancelacion en CxC."
      AppData:oMySQLMain:RollBackTrans()
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
FUNCTION PuedeCancelarFacturaCxC( cUUID, cDetalle )

   LOCAL cSQL
   LOCAL aCargos
   LOCAL hCargo
   LOCAL nImporte
   LOCAL nSaldo
   LOCAL cFolio
   LOCAL nAbonos
   LOCAL aComplementos
   LOCAL hComp
   LOCAL cFolios := ""

   // cDetalle (por referencia) regresa por que no se puede cancelar.
   cDetalle := ""

   IF cUUID == NIL
      RETURN .F.
   ENDIF

   cUUID := AllTrim( cUUID )

   IF Empty( cUUID )
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 1. TODOS los CARGOS activos con ese UUID, de cualquier origen.
   //    COALESCE: un estatus NULL tambien es activo.
   // -------------------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila, folio_factura, importe_cargo, saldo_documento " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "  AND uuid = ? " + ;
      "  AND tipo_movimiento = 'CARGO' " + ;
      "  AND COALESCE(estatus,'') <> 'CANCELADO' " + ;
      "ORDER BY id_fila", ;
      AppData:cIdCompany, ;
      cUUID )

   aCargos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   FOR EACH hCargo IN aCargos

      nImporte := HB_HGetDef( hCargo, "importe_cargo", 0 )
      nSaldo   := HB_HGetDef( hCargo, "saldo_documento", 0 )
      cFolio   := HB_HGetDef( hCargo, "folio_factura", "" )
      nImporte := IIF( ValType( nImporte ) == "N", nImporte, 0 )
      nSaldo   := IIF( ValType( nSaldo ) == "N", nSaldo, 0 )
      cFolio   := IIF( ValType( cFolio ) == "C", AllTrim( cFolio ), "" )

      // Un saldo distinto del importe indica pagos o notas de credito.
      IF Abs( nSaldo - nImporte ) > 0.01
         cDetalle := "El cargo " + cFolio + " tiene saldo " + ;
                     AllTrim( Transform( nSaldo, "999,999,999.99" ) ) + " de " + ;
                     AllTrim( Transform( nImporte, "999,999,999.99" ) ) + "."
         RETURN .F.
      ENDIF

      // Abonos activos relacionados con este cargo.
      nAbonos := AppData:oMySQLMain:QueryValue( ;
         AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT COUNT(*) " + ;
            "FROM mov_clientes_detalle " + ;
            "WHERE id_empresa = ? " + ;
            "  AND id_fila_relacionada = ? " + ;
            "  AND tipo_movimiento = 'ABONO' " + ;
            "  AND COALESCE(estatus,'') <> 'CANCELADO'", ;
            AppData:cIdCompany, ;
            hCargo[ "id_fila" ] ) )

      IF Val( hb_ValToStr( nAbonos ) ) > 0
         cDetalle := "El cargo " + cFolio + " tiene " + ;
                     AllTrim( hb_ValToStr( nAbonos ) ) + " abono(s) activo(s)."
         RETURN .F.
      ENDIF

   NEXT

   // -------------------------------------------------------------------------
   // 2. Abonos activos con el mismo UUID (aunque no tengan
   //    id_fila_relacionada).
   // -------------------------------------------------------------------------
   nAbonos := AppData:oMySQLMain:QueryValue( ;
      AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT COUNT(*) " + ;
         "FROM mov_clientes_detalle " + ;
         "WHERE id_empresa = ? " + ;
         "  AND uuid = ? " + ;
         "  AND tipo_movimiento = 'ABONO' " + ;
         "  AND COALESCE(estatus,'') <> 'CANCELADO'", ;
         AppData:cIdCompany, ;
         cUUID ) )

   IF Val( hb_ValToStr( nAbonos ) ) > 0
      cDetalle := "Hay " + AllTrim( hb_ValToStr( nAbonos ) ) + ;
                  " abono(s) activo(s) con el UUID de la factura."
      RETURN .F.
   ENDIF

   // -------------------------------------------------------------------------
   // 3. Complementos de pago vigentes que relacionan la factura,
   //    generados desde CxC o a mano. X = cancelado SAT, C = cancelado.
   // -------------------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT DISTINCT h.folio_factura " + ;
      "FROM det_complemento_pagos d " + ;
      "INNER JOIN facturas_historico h " + ;
      "   ON h.id_empresa = d.id_empresa " + ;
      "  AND h.folio_factura = d.folio_factura " + ;
      "  AND h.fecha_factura = d.fecha_factura " + ;
      "WHERE d.id_empresa = ? " + ;
      "  AND d.uuid = ? " + ;
      "  AND COALESCE(h.estatus,'') NOT IN ('X','C') " + ;
      "ORDER BY h.folio_factura", ;
      AppData:cIdCompany, ;
      cUUID )

   aComplementos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF Len( aComplementos ) > 0
      FOR EACH hComp IN aComplementos
         cFolios += IIF( Empty( cFolios ), "", ", " ) + ;
                    AllTrim( hb_ValToStr( hComp[ "folio_factura" ] ) )
      NEXT
      cDetalle := "Complemento(s) de pago vigente(s): " + cFolios + "."
      RETURN .F.
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// .T. solo si la empresa activa trabaja con Cuentas por Cobrar.
// Hoy: RFC MOEL950228RS9 (la regla que tenia MenuCFDI:ModCargosAbonos).
// Facturacion la usa para no consultar ni modificar tablas de CxC en
// empresas sin CxC.
//------------------------------------------------------------------------------
FUNCTION CxCHabilitado()

   LOCAL cRFC

   IF ValType( AppData:cIdCompany ) != "C" .OR. Empty( AppData:cIdCompany )
      RETURN .F.
   ENDIF

   cRFC := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT nif FROM cat_empresas WHERE id_empresa=? LIMIT 1", ;
              AllTrim( AppData:cIdCompany ) ) )
   cRFC := IIF( ValType( cRFC ) == "C", Upper( AllTrim( cRFC ) ), "" )

   // Produccion: solo MOEL950228RS9.
   IF cRFC == "MOEL950228RS9"
      RETURN .T.
   ENDIF

   // Pruebas: tambien el emisor de pruebas XIA190128J61, solo si proveedor_pac
   // tiene un ambiente que no es produccion (usuario@pruebas, @test...).
   IF cRFC == "XIA190128J61" .AND. !Empty( PacAmbiente() ) .AND. PacEsPruebas()
      RETURN .T.
   ENDIF

RETURN .F.

//------------------------------------------------------------------------------
// Revisa la estructura de CxC una sola vez por sesion.
// Solo verifica que exista la columna observaciones; no ejecuta ALTER TABLE.
//------------------------------------------------------------------------------
FUNCTION CxCRevisarEstructura()

   LOCAL nTabla

   IF s_lEstructuraCxC
      RETURN .T.
   ENDIF

   IF ValType( AppData:oMySQLMain ) != "O"
      RETURN .F.
   ENDIF

   // Sin la tabla (empresa sin CxC o conexion aun no lista) no hay nada que
   // revisar. No se marca como revisada para volver a intentarlo despues.
   nTabla := AppData:oMySQLMain:QueryValue( ;
      "SELECT COUNT(*) FROM information_schema.tables " + ;
      "WHERE table_schema = DATABASE() AND table_name = 'mov_clientes_detalle'" )

   IF Val( hb_ValToStr( nTabla ) ) == 0
      RETURN .T.
   ENDIF

   // La columna se crea UNA sola vez con Scripts\CxC_observaciones.sql, sin
   // usuarios conectados. Un ALTER TABLE desde el programa se bloquea en red.
   IF ! CxCExisteColumnaObservaciones()
      MsgBoxOG( "Cuentas por Cobrar", ;
                "Es necesario crear manualmente la columna observaciones en la " + ;
                "tabla mov_clientes_detalle antes de usar Cuentas por Cobrar." + CRLF + CRLF + ;
                "Ejecute una sola vez el script Scripts\CxC_observaciones.sql, " + ;
                "sin usuarios conectados, y vuelva a intentarlo.", ;
                "COLUMNA FALTANTE",,, .F. )
      RETURN .F.
   ENDIF

   s_lEstructuraCxC := .T.

RETURN .T.

//------------------------------------------------------------------------------
// .T. si mov_clientes_detalle ya tiene la columna observaciones.
//------------------------------------------------------------------------------
STATIC FUNCTION CxCExisteColumnaObservaciones()

   LOCAL nColumna := AppData:oMySQLMain:QueryValue( ;
      "SELECT COUNT(*) FROM information_schema.columns " + ;
      "WHERE table_schema = DATABASE() " + ;
      "AND table_name = 'mov_clientes_detalle' " + ;
      "AND column_name = 'observaciones'" )

RETURN Val( hb_ValToStr( nColumna ) ) > 0

//------------------------------------------------------------------------------
// Texto de observacion: fecha, hora, texto y usuario@equipo de Windows.
// Se graba sin acentos (CxC_SinAcentos): la columna observaciones rechaza
// los caracteres de Windows-1252 y el UPDATE completo fallaba (paso con
// la cancelacion de B00047374: el cargo quedo vivo).
//------------------------------------------------------------------------------
FUNCTION TextoObservacionCxC( cTexto )

   LOCAL dHoy := Date()

RETURN CxC_SinAcentos( StrZero( Day( dHoy ), 2 ) + "/" + StrZero( Month( dHoy ), 2 ) + "/" + ;
       StrZero( Year( dHoy ), 4 ) + " " + Left( Time(), 5 ) + " " + ;
       AllTrim( cTexto ) + " " + ;
       GetEnv( "USERNAME" ) + "@" + GetEnv( "COMPUTERNAME" ) )

//------------------------------------------------------------------------------
// Cambia vocales acentuadas, enie y dieresis por su letra sin acento; cualquier
// otro caracter fuera de ASCII (comillas tipograficas, signos de apertura, etc.)
// se cambia por un espacio.
//------------------------------------------------------------------------------
STATIC FUNCTION CxC_SinAcentos( cTexto )

   LOCAL cRet := ""
   LOCAL cCar
   LOCAL n

   cTexto := hb_StrReplace( cTexto, "áéíóúÁÉÍÓÚñÑüÜ", "aeiouAEIOUnNuU" )

   FOR n := 1 TO Len( cTexto )
      cCar := SubStr( cTexto, n, 1 )
      cRet += IIF( Asc( cCar ) > 127, " ", cCar )
   NEXT

RETURN cRet

//------------------------------------------------------------------------------
// Agrega una observacion al CARGO de una factura (sin borrar las anteriores).
//------------------------------------------------------------------------------
FUNCTION AgregarObservacionFacturaCxC( cUUID, cTexto )

   LOCAL cSQL

   IF ValType( cUUID ) != "C" .OR. Empty( cUUID )
      RETURN .F.
   ENDIF

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "UPDATE mov_clientes_detalle " + ;
      "SET observaciones = RIGHT( CONCAT_WS( ' | ', observaciones, ? ), 500 ) " + ;
      "WHERE id_empresa = ? " + ;
      "  AND uuid = ? " + ;
      "  AND tipo_movimiento = 'CARGO' " + ;
      "  AND origen = 'FACTURA'", ;
      TextoObservacionCxC( cTexto ), ;
      AppData:cIdCompany, ;
      AllTrim( cUUID ) )

RETURN AppData:oMySQLMain:Execute( cSQL )

//------------------------------------------------------------------------------
// Genera UN complemento de pago (REP) para uno o varios pagos CxC PENDIENTES
// del mismo cliente. Solo entran abonos a facturas PPD vigentes; los abonos
// a remisiones se saltan. Devuelve .T. si se genero; cFolio (por referencia)
// recibe el folio. Lo usan TFormDetallePagoCxC y TFormComplementosCxC.
// lTransaccion se recibe por referencia para que el CATCH sepa si debe
// hacer RollBackTrans.
//------------------------------------------------------------------------------
// cUUIDSustituye (opcional): UUID del REP timbrado al que sustituye. Genera el
// mismo complemento con los abonos activos de sus pagos, que deben seguir
// TIMBRADO con ese UUID; el pago NO cambia de estatus. El UUID queda en
// facturas_historico.cfdi_sustituye (relacion 04).
//------------------------------------------------------------------------------
FUNCTION GenerarComplementoPagoCxC( aIdPagos, lTransaccion, cFolio, lSinAviso, cUUIDSustituye )

   LOCAL cSQLQuery, cSQL
   LOCAL aPago, aAplicaciones, aClientes, aEmpresa, aFactura
   LOCAL hPago, hApl, hCliente, hEmpresa, hFactura
   LOCAL aLastFolios, aFolio
   LOCAL nFolioFactura, nLastFolio, nLen
   LOCAL cFolioComplemento
   LOCAL dFechaComplemento
   LOCAL nImporte, nSaldoAnterior, nSaldoInsoluto
   LOCAL lREPTotal, nNCAnt
   LOCAL nIvaPorciento, nFactorIVA, nSubtotalIVA, nIVA
   LOCAL nSumatoria, nTotalIVA, nTotal, nIvaRetenido, nISRRetenido
   LOCAL aPagos, aAbonosPago, hPagoAux, nIdPago
   LOCAL dFechaPago, cReferencias, cPagos, cUUIDApl
   LOCAL nFacturasPago, nRemisiones, cMetodo, cEstatusFact
   LOCAL lSustituto, lPagoOk, cUUIDPago, cErrSust, nNCPost, cDoctos := ""

   cUUIDSustituye := IIF( HB_ISCHAR( cUUIDSustituye ), AllTrim( cUUIDSustituye ), "" )
   lSustituto     := ! Empty( cUUIDSustituye )

   lTransaccion := .F.

   // ---------------------------------------------------------------
   // 3. Pagos que ampara el complemento: uno o varios PENDIENTES del
   //    mismo cliente. Se procesan en orden de id_pago.
   // ---------------------------------------------------------------
   IF ! HB_ISARRAY( aIdPagos ) .OR. Len( aIdPagos ) == 0
      Wait_Off()
      AvisoGrande( "NO HAY PAGOS SELECCIONADOS PARA EL COMPLEMENTO.", ;
               "Complemento de Pago" )
      RETURN .F.
   ENDIF

   aIdPagos := ASort( AClone( aIdPagos ) )

   // Transaccion unica: bloquear pagos y luego empresa antes de asignar folio.
   IF !AppData:oMySQLMain:BeginTrans()
      Wait_Off()
      AvisoGrande( "NO FUE POSIBLE INICIAR LA TRANSACCION.", ;
               "Complemento de Pago" )
      RETURN .F.
   ENDIF

   lTransaccion := .T.

   aPagos        := {}
   aAplicaciones := {}
   cReferencias  := ""
   cPagos        := ""
   dFechaPago    := CToD( "" )
   nRemisiones   := 0

   FOR EACH nIdPago IN aIdPagos

      // Revalidar cada pago bajo bloqueo.
      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT * FROM mov_clientes_pagos " + ;
         "WHERE id_empresa=? AND id_pago=? FOR UPDATE", ;
         AppData:cIdCompany, nIdPago )
      aPago := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

      IF Len( aPago ) != 1
         AppData:oMySQLMain:RollBackTrans()
         lTransaccion := .F.
         Wait_Off()
         AvisoGrande( "EL PAGO " + hb_NToS( nIdPago ) + " NO ESTA DISPONIBLE.", ;
                  "Complemento de Pago" )
         RETURN .F.
      ENDIF

      hPagoAux := aPago[ 1 ]

      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT COUNT(*) FROM det_complemento_pagos " + ;
         "WHERE id_empresa=? AND id_pago_cxc=?", ;
         AppData:cIdCompany, nIdPago )

      IF lSustituto
         // Sustituto: el pago sigue TIMBRADO con el REP que se sustituye.
         cUUIDPago := IIF( HB_ISCHAR( hPagoAux[ "uuid_pago" ] ), AllTrim( hPagoAux[ "uuid_pago" ] ), "" )
         lPagoOk := Upper( AllTrim( hb_ValToStr( hPagoAux[ "estatus" ] ) ) ) == "TIMBRADO" .AND. ;
                    Upper( cUUIDPago ) == Upper( cUUIDSustituye )
      ELSE
         lPagoOk := Upper( AllTrim( hb_ValToStr( hPagoAux[ "estatus" ] ) ) ) == "PENDIENTE" .AND. ;
                    AppData:oMySQLMain:QueryValue( cSQLQuery ) == 0
      ENDIF

      IF ! lPagoOk
         AppData:oMySQLMain:RollBackTrans()
         lTransaccion := .F.
         Wait_Off()
         AvisoGrande( "EL PAGO " + hb_NToS( nIdPago ) + ;
                  IIF( lSustituto, " YA NO ESTA TIMBRADO CON EL REP QUE SE SUSTITUYE.", " YA FUE PROCESADO." ), ;
                  "Complemento de Pago" )
         RETURN .F.
      ENDIF

      // Todos los pagos deben ser del mismo cliente (mismo receptor).
      IF Len( aPagos ) > 0 .AND. ;
         ( AllTrim( hb_ValToStr( hPagoAux[ "id_cliente" ] ) ) != AllTrim( hb_ValToStr( aPagos[ 1 ][ "id_cliente" ] ) ) .OR. ;
           AllTrim( hb_ValToStr( hPagoAux[ "rfc_cliente" ] ) ) != AllTrim( hb_ValToStr( aPagos[ 1 ][ "rfc_cliente" ] ) ) )
         AppData:oMySQLMain:RollBackTrans()
         lTransaccion := .F.
         Wait_Off()
         AvisoGrande( "LOS PAGOS SELECCIONADOS NO SON DEL MISMO CLIENTE." + CRLF + ;
                  "Pago " + hb_NToS( nIdPago ) + ": " + AllTrim( hb_ValToStr( hPagoAux[ "id_cliente" ] ) ), ;
                  "Complemento de Pago" )
         RETURN .F.
      ENDIF

      // Aplicaciones (abonos) activas del pago.
      cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
         "SELECT * FROM mov_clientes_detalle " + ;
         "WHERE id_empresa=? AND id_pago=? " + ;
         "AND tipo_movimiento='ABONO' " + ;
         "AND COALESCE(estatus,'') <> 'CANCELADO' " + ;
         "ORDER BY id_fila", ;
         AppData:cIdCompany, nIdPago )

      aAbonosPago := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

      IF Len( aAbonosPago ) == 0
         AppData:oMySQLMain:RollBackTrans()
         lTransaccion := .F.
         Wait_Off()
         AvisoGrande( "EL PAGO " + hb_NToS( nIdPago ) + " NO TIENE FACTURAS APLICADAS.", ;
                  "Complemento de Pago" )
         RETURN .F.
      ENDIF

      nFacturasPago := 0

      FOR EACH hApl IN aAbonosPago

         // Aplicacion sin importe (residuo de redondeo): no va en el complemento;
         // el SAT rechaza BaseDR e ImpPagado en 0 (GML, pago 30, 2026-12-11).
         IF Round( IIF( ValType( hApl[ "importe_abono" ] ) == "N", hApl[ "importe_abono" ], 0 ), 2 ) <= 0
            LOOP
         ENDIF

         // Remision (abono sin UUID): no va en el complemento. El importe del
         // pago en el complemento es solo lo aplicado a facturas.
         cUUIDApl := IIF( ValType( hApl[ "uuid" ] ) $ "CM", AllTrim( hApl[ "uuid" ] ), "" )

         IF Empty( cUUIDApl )
            nRemisiones += IIF( ValType( hApl[ "importe_abono" ] ) == "N", hApl[ "importe_abono" ], 0 )
            LOOP
         ENDIF

         // Factura original: debe existir, estar vigente y ser PPD.
         cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT * FROM facturas_historico " + ;
            "WHERE id_empresa=? AND uuid=?", ;
            AppData:cIdCompany, ;
            cUUIDApl )

         aFactura := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

         IF Len( aFactura ) == 0
            AppData:oMySQLMain:RollBackTrans()
            lTransaccion := .F.
            Wait_Off()
            AvisoGrande( "NO SE ENCONTRO LA FACTURA " + ;
                     AllTrim( hb_ValToStr( hApl[ "folio_factura" ] ) ) + ;
                     " EN facturas_historico (pago " + hb_NToS( nIdPago ) + ").", ;
                     "Complemento de Pago" )
            RETURN .F.
         ENDIF

         hFactura     := aFactura[ 1 ]
         cMetodo      := Upper( AllTrim( hb_ValToStr( hFactura[ "metodo_pago" ] ) ) )
         cEstatusFact := Upper( AllTrim( hb_ValToStr( hFactura[ "estatus" ] ) ) )

         IF ! ( Left( cMetodo, 3 ) == "PPD" )
            AppData:oMySQLMain:RollBackTrans()
            lTransaccion := .F.
            Wait_Off()
            AvisoGrande( "LA FACTURA " + AllTrim( hb_ValToStr( hApl[ "folio_factura" ] ) ) + ;
                     " (pago " + hb_NToS( nIdPago ) + ") NO ES PPD." + CRLF + ;
                     "Metodo de pago: " + cMetodo + CRLF + CRLF + ;
                     "Solo las facturas PPD llevan complemento de pago.", ;
                     "Complemento de Pago" )
            RETURN .F.
         ENDIF

         IF cEstatusFact == "X" .OR. cEstatusFact == "C"
            AppData:oMySQLMain:RollBackTrans()
            lTransaccion := .F.
            Wait_Off()
            AvisoGrande( "LA FACTURA " + AllTrim( hb_ValToStr( hApl[ "folio_factura" ] ) ) + ;
                     " (pago " + hb_NToS( nIdPago ) + ") ESTA CANCELADA.", ;
                     "Complemento de Pago" )
            RETURN .F.
         ENDIF

         hb_HSet( hApl, "cxc_factura", hFactura )
         nFacturasPago++

         // Cada documento lleva la fecha, forma de pago e id de SU pago.
         hb_HSet( hApl, "cxc_id_pago", nIdPago )
         hb_HSet( hApl, "cxc_fecha_pago", hPagoAux[ "fecha_pago" ] )
         hb_HSet( hApl, "cxc_forma_pago", hPagoAux[ "forma_pago" ] )

         AAdd( aAplicaciones, hApl )

      NEXT

      IF nFacturasPago == 0
         AppData:oMySQLMain:RollBackTrans()
         lTransaccion := .F.
         Wait_Off()
         AvisoGrande( "EL PAGO " + hb_NToS( nIdPago ) + " SOLO TIENE REMISIONES." + CRLF + ;
                  "No lleva complemento de pago.", ;
                  "Complemento de Pago" )
         RETURN .F.
      ENDIF

      // Encabezado: fecha del pago mas reciente y referencias de todos.
      IF Empty( dFechaPago ) .OR. hPagoAux[ "fecha_pago" ] > dFechaPago
         dFechaPago := hPagoAux[ "fecha_pago" ]
      ENDIF

      IF ValType( hPagoAux[ "referencia" ] ) $ "CM" .AND. ! Empty( hPagoAux[ "referencia" ] )
         cReferencias += IIF( Empty( cReferencias ), "", ", " ) + AllTrim( hPagoAux[ "referencia" ] )
      ENDIF

      cPagos += IIF( Empty( cPagos ), "", ", " ) + hb_NToS( nIdPago )

      AAdd( aPagos, hPagoAux )

   NEXT

   // Sustituto: con los pagos ya bloqueados (dos PCs no pasan a la vez), el REP
   // original debe seguir vigente y sin otro sustituto.
   IF lSustituto
      cErrSust := RevisarREPSustituirCxC( cUUIDSustituye )
      IF ! Empty( cErrSust )
         AppData:oMySQLMain:RollBackTrans()
         lTransaccion := .F.
         Wait_Off()
         AvisoGrande( cErrSust, "REP sustituto" )
         RETURN .F.
      ENDIF
   ENDIF

   hPago := aPagos[ 1 ]

   // ---------------------------------------------------------------
   // 4. Leer cliente
   // ---------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_clientes " + ;
      "WHERE id_cliente=?", ;
      hPago["id_cliente"] )

   aClientes := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   IF Len( aClientes ) == 0
      AppData:oMySQLMain:RollBackTrans()
      lTransaccion := .F.
      Wait_Off()
      AvisoGrande( "NO SE ENCONTRO EL CLIENTE DEL PAGO.", ;
               "Complemento de Pago" )
      RETURN .F.
   ENDIF

   hCliente := aClientes[1]


   // ---------------------------------------------------------------
   // 5. Leer empresa
   // ---------------------------------------------------------------
   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_empresas WHERE id_empresa=? FOR UPDATE", ;
      AppData:cIdCompany )

   aEmpresa := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   IF Len( aEmpresa ) == 0
      AppData:oMySQLMain:RollBackTrans()
      Wait_Off()
      AvisoGrande( "NO SE ENCONTRO LA EMPRESA.", ;
               "Complemento de Pago" )
      RETURN .F.
   ENDIF

   hEmpresa := aEmpresa[1]

   // Criterio del saldo anterior del REP (cat_empresas.rep_saldo_anterior,
   // paso 20 de ModEstructuraBD). Sin la columna: TOTAL.
   lREPTotal := !( Upper( AllTrim( hb_ValToStr( HB_HGetDef( hEmpresa, "rep_saldo_anterior", "TOTAL" ) ) ) ) == "MENOS_NC" )

   // ---------------------------------------------------------------
   // 6. Determinar siguiente folio
   //
   //    Conservamos la misma filosofía que TFormFacturaSIA:
   //    fol_facturas + revisión del último folio realmente usado.
   // ---------------------------------------------------------------
   nFolioFactura := hEmpresa["fol_facturas"] + 1
   nLastFolio    := 0

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_empresa,folio_factura FROM facturas_historico " + ;
      "WHERE id_empresa=? ORDER BY folio_factura", ;
      AppData:cIdCompany )

   aLastFolios := AppData:oMySQLMain:QueryArray( cSQLQuery )
   nLen        := Len( aLastFolios )

   IF nLen > 0

      FOR EACH aFolio IN aLastFolios
         aFolio[2] := Val( aFolio[2] )
      NEXT

      aLastFolios := ASort( aLastFolios,,, ;
                           { |a1,a2| a1[2] < a2[2] } )

      FOR EACH aFolio IN aLastFolios
         nLastFolio := aFolio[2]
      NEXT

      IF nLastFolio > nFolioFactura
         nFolioFactura := nLastFolio
      ELSEIF nLastFolio == nFolioFactura
         nFolioFactura := nLastFolio + 1
      ENDIF

   ENDIF

   IF !Empty( hEmpresa["serie_factura"] )
      IF hEmpresa["tipo_factura"] == "FYV"
         cFolioComplemento := AllTrim( hEmpresa["serie_factura"] ) + ;
                              StrZero( nFolioFactura, 6 )
      ELSE
         cFolioComplemento := AllTrim( hEmpresa["serie_factura"] ) + ;
                              StrZero( nFolioFactura, 8 )
      ENDIF
   ELSE
      IF hEmpresa["tipo_factura"] == "FYV"
         cFolioComplemento := StrZero( nFolioFactura, 6 )
      ELSE
         cFolioComplemento := StrZero( nFolioFactura, 8 )
      ENDIF
   ENDIF

   dFechaComplemento := Date()

   // ---------------------------------------------------------------
   // Inicializar acumuladores
   // ---------------------------------------------------------------
   nSumatoria    := 0
   nTotalIVA     := 0
   nTotal        := 0
   nIvaRetenido  := 0
   nISRRetenido  := 0

   // ---------------------------------------------------------------
   // 7. Transacción iniciada antes de reservar el folio
   // ---------------------------------------------------------------
   // ---------------------------------------------------------------
   // 8. Crear encabezado facturas_historico
   //
   //    Primero lo dejamos con totales 0.
   //    Después de crear los documentos relacionados actualizamos
   //    los totales reales.
   // ---------------------------------------------------------------
   TEXT INTO cSQL
      INSERT INTO facturas_historico
      (
         id_empresa,
         folio_factura,
         fecha_factura,
         hora_factura,
         tipo_cfdi,
         fecha_pago,
         forma_pago_tickes,
         id_vendedor,
         id_cliente,
         rfc_cliente,
         nom_cliente,
         codpos_cliente,
         iva_porciento,
         sumatoria,
         descuentos,
         iva,
         total,
         isr_retenido,
         iva_retenido,
         estatus,
         vigente,
         tipo_comprobante,
         uso_cfdi,
         regimen_receptor,
         send_email,
         notas
      )
      VALUES
      (
         ?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?
      )
   ENDTEXT

   cSQL := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
      AppData:cIdCompany, ;
      cFolioComplemento, ;
      DToS( dFechaComplemento ), ;
      Time(), ;
      "Pagos", ;
      DToS( dFechaPago ), ;
      "<Sin Pago>", ;
      "0", ;
      hPago["id_cliente"], ;
      hPago["rfc_cliente"], ;
      hCliente["nombre_cliente"], ;
      hCliente["cod_postal"], ;
      0, ;
      0, ;
      0, ;
      0, ;
      0, ;
      0, ;
      0, ;
      "P", ;
      "S", ;
      "P", ;
      "CP01", ;
      hCliente["regimen_fiscal"], ;
      "N", ;
      Left( cReferencias, 60 ) ) // referencia es VARCHAR(60) en mov_clientes_pagos

   IF !AppData:oMySQLMain:Execute( cSQL )
      AppData:oMySQLMain:RollBackTrans()
      Wait_Off()
      AvisoGrande( "NO FUE POSIBLE CREAR EL ENCABEZADO DEL COMPLEMENTO.", ;
               "Complemento de Pago" )
      RETURN .F.
   ENDIF

   // Sustituto: UUID del REP original (relacion 04 al timbrar).
   IF lSustituto
      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE facturas_historico SET cfdi_sustituye=? " + ;
         "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=?", ;
         cUUIDSustituye, AppData:cIdCompany, cFolioComplemento, DToS( dFechaComplemento ) )
      IF ! AppData:oMySQLMain:Execute( cSQL ) .OR. AppData:oMySQLMain:nAffectedRows != 1
         AppData:oMySQLMain:RollBackTrans()
         lTransaccion := .F.
         Wait_Off()
         AvisoGrande( "NO FUE POSIBLE GRABAR EL UUID DEL REP QUE SE SUSTITUYE.", "REP sustituto" )
         RETURN .F.
      ENDIF
   ENDIF

   // ---------------------------------------------------------------
   // 9. Crear cada DoctoRelacionado
   // ---------------------------------------------------------------
   FOR EACH hApl IN aAplicaciones

      // ------------------------------------------------------------
      // Datos fiscales de la factura original (ya validada: PPD, vigente)
      // ------------------------------------------------------------
      hFactura := hApl["cxc_factura"]

      // ------------------------------------------------------------
      // Datos de la aplicación CxC
      // ------------------------------------------------------------
      nImporte       := hApl["importe_abono"]
      nSaldoInsoluto := hApl["saldo_documento"]
      nSaldoAnterior := nSaldoInsoluto + nImporte

      // Saldo anterior segun la empresa:
      //   MENOS_NC: el saldo de CxC, que ya trae restadas las NC aplicadas
      //             antes de este pago.
      //   TOTAL:    las NC no bajan el saldo del REP: se suman de vuelta las NC
      //             (abonos NOTA_CREDITO activos) anteriores a este abono; en la
      //             primera parcialidad el saldo anterior es el total.
      // El insoluto se mueve igual (ImpSaldoInsoluto = ImpSaldoAnt - ImpPagado).
      // El abono de la NC nunca entra al REP: no tiene id_pago.
      IF lREPTotal
         nNCAnt := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                      "SELECT COALESCE(SUM(importe_abono),0) FROM mov_clientes_detalle " + ;
                      "WHERE id_empresa=? AND id_fila_relacionada=? AND tipo_movimiento='ABONO' " + ;
                      "AND origen='NOTA_CREDITO' AND COALESCE(estatus,'')<>'CANCELADO' AND id_fila<?", ;
                      AppData:cIdCompany, hApl["id_fila_relacionada"], hApl["id_fila"] ) )
         nNCAnt := Round( CxCNumNC( nNCAnt ), 2 )
         nSaldoAnterior += nNCAnt
         nSaldoInsoluto += nNCAnt
      ENDIF

      // MENOS_NC: el abono guarda el saldo del momento del pago y no baja con
      // las NC aplicadas despues (pago registrado y NC hecha antes de generar
      // el complemento, o sustituto); se restan aqui. (Con TOTAL las NC no
      // cuentan en el saldo del REP: no hay nada que restar.)
      IF ! lREPTotal
         nNCPost := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                      "SELECT COALESCE(SUM(importe_abono),0) FROM mov_clientes_detalle " + ;
                      "WHERE id_empresa=? AND uuid=? AND tipo_movimiento='ABONO' " + ;
                      "AND origen='NOTA_CREDITO' AND COALESCE(estatus,'')<>'CANCELADO' AND id_fila>?", ;
                      AppData:cIdCompany, hApl["uuid"], hApl["id_fila"] ) )
         nNCPost := Round( CxCNumNC( nNCPost ), 2 )
         nSaldoAnterior -= nNCPost
         nSaldoInsoluto -= nNCPost
      ENDIF
      nSaldoAnterior := Round( nSaldoAnterior, 2 )
      nSaldoInsoluto := Round( nSaldoInsoluto, 2 )
      IF Abs( nSaldoInsoluto ) < 0.01
         nSaldoInsoluto := 0
      ENDIF

      IF nSaldoInsoluto < 0
         AppData:oMySQLMain:RollBackTrans()
         lTransaccion := .F.
         Wait_Off()
         AvisoGrande( "FACTURA " + AllTrim( hb_ValToStr( hApl["folio_factura"] ) ) + ;
                  ": EL PAGO (" + AllTrim( Transform( nImporte, "999,999,999.99" ) ) + ;
                  ") ES MAYOR QUE EL SALDO DESPUES DE LAS NOTAS DE CREDITO (" + ;
                  AllTrim( Transform( nSaldoAnterior, "999,999,999.99" ) ) + ")." + CRLF + CRLF + ;
                  "No se genero el " + IIF( lSustituto, "sustituto", "complemento" ) + ;
                  ". Revise el pago en Cuentas por Cobrar.", ;
                  IIF( lSustituto, "REP sustituto", "Complemento de pago" ) )
         RETURN .F.
      ENDIF

      IF lSustituto
         cDoctos += CRLF + AllTrim( hb_ValToStr( hApl["folio_factura"] ) ) + ;
                    ":  anterior " + AllTrim( Transform( nSaldoAnterior, "999,999,999.99" ) ) + ;
                    "   pagado " + AllTrim( Transform( nImporte, "999,999,999.99" ) ) + ;
                    "   insoluto " + AllTrim( Transform( nSaldoInsoluto, "999,999,999.99" ) )
      ENDIF

      // ------------------------------------------------------------
      // IVA
      //
      // Tomamos el porcentaje de la factura original.
      // Para las pruebas actuales es 16%.
      // ------------------------------------------------------------
      nIvaPorciento := hFactura["iva_porciento"]

      IF nIvaPorciento == NIL
         nIvaPorciento := 0
      ENDIF

      nFactorIVA := 1 + ( nIvaPorciento / 100 )

      IF nIvaPorciento > 0
         nSubtotalIVA := nImporte / nFactorIVA
         nIVA         := nImporte - nSubtotalIVA
      ELSE
         nSubtotalIVA := nImporte
         nIVA         := 0
      ENDIF

      // Mantener centavos igual que la captura actual
      nSubtotalIVA := Round( nSubtotalIVA, 2 )
      nIVA         := Round( nIVA, 2 )

      // ------------------------------------------------------------
      // Acumular para facturas_historico / facturas_detalle
      // ------------------------------------------------------------
      nSumatoria += nSubtotalIVA
      nTotalIVA  += nIVA
      nTotal     += nImporte

      // ------------------------------------------------------------
      // Insertar det_complemento_pagos
      // ------------------------------------------------------------
      TEXT INTO cSQL
         INSERT INTO det_complemento_pagos
         (
            id_empresa,
            folio_factura,
            fecha_factura,
            fecha_pago,
            folio_interno,
            uuid,
            forma_pago,
            moneda_pago,
            tipo_cambio_pago,
            num_parcialidad,
            iva_pago,
            iva_porciento,
            iva_retenido,
            isr_porciento,
            isr_retenido,
            subtotal_iva,
            subtotal_isr,
            subtotal_pago,
            importe_pago,
            saldo_anterior,
            saldo_insoluto,
            id_pago_cxc
         )
         VALUES
         (
            ?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?
         )
      ENDTEXT

      cSQL := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
         AppData:cIdCompany, ;
         cFolioComplemento, ;
         DToS( dFechaComplemento ), ;
         DToS( hApl["cxc_fecha_pago"] ), ;
         hApl["folio_factura"], ;
         hApl["uuid"], ;
         hApl["cxc_forma_pago"], ;
         "MXN", ;
         1, ;
         hApl["num_parcialidad"], ;
         nIVA, ;
         nIvaPorciento, ;
         0, ;
         0, ;
         0, ;
         nSubtotalIVA, ;
         0, ;
         nImporte, ;
         nImporte, ;
         nSaldoAnterior, ;
         nSaldoInsoluto, ;
         hApl["cxc_id_pago"] )

      IF !AppData:oMySQLMain:Execute( cSQL )
         AppData:oMySQLMain:RollBackTrans()

         Wait_Off()
         AvisoGrande( "ERROR AL CREAR EL DOCUMENTO RELACIONADO " + ;
                  AllTrim( hApl["folio_factura"] ) + ".", ;
                  "Complemento de Pago" )
         RETURN .F.
      ENDIF

   NEXT

   // ---------------------------------------------------------------
   // 10. Crear facturas_detalle
   //
   //     Un solo concepto ACT01 / Pago
   // ---------------------------------------------------------------
   TEXT INTO cSQL
      INSERT INTO facturas_detalle
      (
         id_empresa,
         folio_factura,
         fecha_factura,
         id_item,
         nom_item,
         tipo_iva,
         unidad,
         unidad_sat,
         clave_sat,
         cantidad,
         precio,
         precio_iva,
         precio_descto,
         descto1,
         descuento,
         subtotal,
         subtotal_descuentos,
         subtotal_coniva,
         iva_porciento,
         iva_importe,
         iva_retenido,
         isr_retenido,
         retener_iva,
         retener_isr,
         total
      )
      VALUES
      (
         ?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?
      )
   ENDTEXT

   cSQL := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
      AppData:cIdCompany, ;
      cFolioComplemento, ;
      DToS( dFechaComplemento ), ;
      "ACT01", ;
      "Pago", ;
      "IVA incluido", ;
      "act", ;
      "ACT", ;
      "84111506", ;
      1, ;
      nSumatoria, ;
      nSumatoria, ;
      0, ;
      0, ;
      0, ;
      nSumatoria, ;
      0, ;
      nSumatoria, ;
      16, ;
      nTotalIVA, ;
      nIvaRetenido, ;
      nISRRetenido, ;
      0, ;
      0, ;
      nTotal )

   IF !AppData:oMySQLMain:Execute( cSQL )
      AppData:oMySQLMain:RollBackTrans()

      Wait_Off()
      AvisoGrande( "NO FUE POSIBLE CREAR EL DETALLE DEL COMPLEMENTO.", ;
               "Complemento de Pago" )
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // 11. Actualizar totales del encabezado
   // ---------------------------------------------------------------
   TEXT INTO cSQL
      UPDATE facturas_historico SET
         sumatoria=?,
         descuentos=?,
         iva=?,
         total=?,
         isr_retenido=?,
         iva_retenido=?
      WHERE id_empresa=?
        AND folio_factura=?
        AND fecha_factura=?
   ENDTEXT

   cSQL := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
      nSumatoria, ;
      0, ;
      nTotalIVA, ;
      nTotal, ;
      nISRRetenido, ;
      nIvaRetenido, ;
      AppData:cIdCompany, ;
      cFolioComplemento, ;
      DToS( dFechaComplemento ) )

   IF !AppData:oMySQLMain:Execute( cSQL )
      AppData:oMySQLMain:RollBackTrans()

      Wait_Off()
      AvisoGrande( "NO FUE POSIBLE ACTUALIZAR LOS TOTALES DEL COMPLEMENTO.", ;
               "Complemento de Pago" )
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // 12. Actualizar consecutivo de la empresa
   // ---------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "UPDATE cat_empresas SET fol_facturas=? " + ;
      "WHERE id_empresa=?", ;
      nFolioFactura, ;
      AppData:cIdCompany )

   IF !AppData:oMySQLMain:Execute( cSQL )
      AppData:oMySQLMain:RollBackTrans()

      Wait_Off()
      AvisoGrande( "NO FUE POSIBLE ACTUALIZAR EL FOLIO DE FACTURACION.", ;
               "Complemento de Pago" )
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // 13. Marcar todos los pagos CxC del complemento
   //     (sustituto: siguen TIMBRADO con el REP original)
   // ---------------------------------------------------------------
   FOR EACH nIdPago IN aIdPagos

      IF lSustituto
         EXIT
      ENDIF

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE mov_clientes_pagos SET estatus=? " + ;
         "WHERE id_empresa=? AND id_pago=? AND estatus=?", ;
         "COMPLEMENTO GENERADO", ;
         AppData:cIdCompany, ;
         nIdPago, ;
         "PENDIENTE" )

      IF !AppData:oMySQLMain:Execute( cSQL )
         AppData:oMySQLMain:RollBackTrans()

         Wait_Off()
         AvisoGrande( "NO FUE POSIBLE ACTUALIZAR EL ESTATUS DEL PAGO " + hb_NToS( nIdPago ) + ".", ;
                  "Complemento de Pago" )
         RETURN .F.
      ENDIF

      IF AppData:oMySQLMain:nAffectedRows != 1
         AppData:oMySQLMain:RollBackTrans()
         Wait_Off()
         AvisoGrande( "EL ESTADO DEL PAGO " + hb_NToS( nIdPago ) + " NO SE ACTUALIZO.", ;
                  "Complemento de Pago" )
         RETURN .F.
      ENDIF

   NEXT

   // ---------------------------------------------------------------
   // 14. Confirmar todo
   // ---------------------------------------------------------------
   IF !AppData:oMySQLMain:CommitTrans()
      AppData:oMySQLMain:RollBackTrans()

      Wait_Off()
      AvisoGrande( "NO FUE POSIBLE CONFIRMAR LA GENERACION DEL COMPLEMENTO.", ;
               "Complemento de Pago" )
      RETURN .F.
   ENDIF

   lTransaccion := .F.

   Wait_Off()
   // lSinAviso: Registrar abono lo dice en su ventana de resultado.
   IF lSustituto
      InfoGrande( "REP SUSTITUTO GENERADO (SIN TIMBRAR)." + CRLF + CRLF + ;
               "Folio: " + cFolioComplemento + CRLF + ;
               "Sustituye a: " + cUUIDSustituye + CRLF + ;
               IIF( Len( aIdPagos ) > 1, "Pagos CxC: ", "Pago CxC: " ) + cPagos + CRLF + ;
               "Total: " + AllTrim( Transform( nTotal, "999,999,999.99" ) ) + CRLF + ;
               cDoctos + CRLF + CRLF + ;
               "Revise los saldos antes de timbrarlo. El REP original no se cancela " + ;
               "hasta que el sustituto este timbrado.", ;
               "REP sustituto" )
   ELSEIF ! HB_ISLOGICAL( lSinAviso ) .OR. ! lSinAviso
   InfoGrande( "COMPLEMENTO DE PAGO GENERADO CORRECTAMENTE." + CRLF + CRLF + ;
            IIF( Len( aIdPagos ) > 1, "Pagos CxC: ", "Pago CxC: " ) + cPagos + CRLF + ;
            "Folio: " + cFolioComplemento + CRLF + ;
            "Total: " + Transform( nTotal, "999,999,999.99" ) + ;
            IIF( nRemisiones > 0, CRLF + "Aplicado a remisiones (no entra): " + ;
                 Transform( nRemisiones, "999,999,999.99" ), "" ) + ;
            CRLF + CRLF + "Recuerde timbrarlo antes del dia 5 del mes siguiente.", ;
            "Complemento de Pago" )
   ENDIF

cFolio := cFolioComplemento

RETURN .T.

//------------------------------------------------------------------------------
// Despues de timbrar un REP (SW o VirtualXML): marca TIMBRADO sus pagos de CxC.
//
// Busca el REP por UUID en facturas_historico (no depende del dataset de la
// pantalla) y sus pagos por det_complemento_pagos.id_pago_cxc. Si el REP no
// tiene id_pago_cxc (complemento manual) no hace nada.
// No depende de CxCHabilitado(): si hay id_pago_cxc, el pago existe en CxC.
//
// Idempotente: solo cambia pagos en 'COMPLEMENTO GENERADO'. Un pago ya
// TIMBRADO con el mismo UUID no se toca ni se avisa.
// REP sustituto (cfdi_sustituye): ademas pasa al UUID nuevo los pagos TIMBRADO
// que tienen el UUID del REP original.
// NO genera ABONO, NO modifica saldos ni mov_clientes_maestro.
//
// lAvisar: .T. muestra MsgStop/MsgInfo si algo no se pudo marcar.
// Regresa .T. si todo quedo bien (o no aplicaba).
//------------------------------------------------------------------------------
FUNCTION ActualizarPagosCxCDeREP( cUUID, lAvisar )

   LOCAL aREP, hREP, cFolio, xFechaTim, aPagos, hPago, nIdPago
   LOCAL cSQL, aEstado, cEstatus, cUUIDPago
   LOCAL aAvisos := {}, cAvisos := ""
   LOCAL cOriginal, cSiguen

   lAvisar := ( lAvisar == .T. )
   cUUID   := IIF( HB_ISCHAR( cUUID ), AllTrim( cUUID ), "" )
   IF Empty( cUUID )
      RETURN .T.
   ENDIF

   aREP := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT folio_factura, fecha_factura, fecha_timbrado, tipo_comprobante " + ;
              "FROM facturas_historico WHERE id_empresa=? AND uuid=? LIMIT 1", ;
              AppData:cIdCompany, cUUID ) )
   IF !HB_ISARRAY( aREP ) .OR. Len( aREP ) == 0
      RETURN .T.
   ENDIF
   hREP := aREP[ 1 ]
   IF !( Upper( AllTrim( hb_ValToStr( hREP[ "tipo_comprobante" ] ) ) ) == "P" )
      RETURN .T.
   ENDIF
   cFolio    := AllTrim( hb_ValToStr( hREP[ "folio_factura" ] ) )
   xFechaTim := hREP[ "fecha_timbrado" ]
   IF xFechaTim == NIL .OR. Empty( xFechaTim )
      xFechaTim := hb_DateTime()
   ENDIF
   // facturas_historico la guarda como texto ISO (2026-11-24T06:15:08): formato DATETIME.
   IF HB_ISCHAR( xFechaTim )
      xFechaTim := StrTran( Left( AllTrim( xFechaTim ), 19 ), "T", " " )
   ENDIF

   aPagos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                "SELECT DISTINCT id_pago_cxc FROM det_complemento_pagos " + ;
                "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? " + ;
                "AND id_pago_cxc IS NOT NULL AND id_pago_cxc > 0", ;
                AppData:cIdCompany, hREP[ "folio_factura" ], hREP[ "fecha_factura" ] ) )
   IF !HB_ISARRAY( aPagos ) .OR. Len( aPagos ) == 0
      RETURN .T.   // complemento manual: sin liga a CxC
   ENDIF

   // REP sustituto: UUID del REP original ("" si no es sustituto).
   cOriginal := CfdiSustituyeDe( AppData:cIdCompany, hREP[ "folio_factura" ] )
   cOriginal := IIF( HB_ISCHAR( cOriginal ), cOriginal, "" )
   cSiguen   := IIF( Empty( cOriginal ), "siguen como COMPLEMENTO GENERADO.", ;
                                         "siguen con el UUID del REP original." )

   IF !AppData:oMySQLMain:BeginTrans()
      IF lAvisar
         AvisoGrande( "El complemento folio " + cFolio + " SÍ quedó timbrado, pero no fue posible " + ;
                  "iniciar la transacción para marcar sus pagos de Cuentas por Cobrar como TIMBRADO." + CRLF + CRLF + ;
                  "Los pagos " + cSiguen, "Complemento de Pago" )
      ENDIF
      RETURN .F.
   ENDIF

   FOR EACH hPago IN aPagos
      nIdPago := hPago[ "id_pago_cxc" ]
      nIdPago := IIF( HB_ISNUMERIC( nIdPago ), nIdPago, Val( hb_ValToStr( nIdPago ) ) )
      IF nIdPago <= 0
         LOOP
      ENDIF

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
                 "UPDATE mov_clientes_pagos SET uuid_pago=?, fecha_timbrado=?, estatus='TIMBRADO' " + ;
                 "WHERE id_empresa=? AND id_pago=? AND ( estatus='COMPLEMENTO GENERADO' " + ;
                 "OR ( ?<>'' AND estatus='TIMBRADO' AND UPPER(TRIM(uuid_pago))=? ) )", ;
                 cUUID, xFechaTim, AppData:cIdCompany, nIdPago, cOriginal, Upper( cOriginal ) )
      IF !AppData:oMySQLMain:Execute( cSQL )
         AppData:oMySQLMain:RollBackTrans()
         IF lAvisar
            AvisoGrande( "El complemento folio " + cFolio + " SÍ quedó timbrado, pero no fue posible " + ;
                     "actualizar el pago CxC No. " + hb_NToS( nIdPago ) + "." + CRLF + CRLF + ;
                     "Ningún pago de este complemento se actualizó; " + cSiguen + CRLF + ;
                     AppData:oMySQLMain:cLastError, "Complemento de Pago" )
         ENDIF
         RETURN .F.
      ENDIF
      IF AppData:oMySQLMain:nAffectedRows == 1
         LOOP
      ENDIF

      // 0 renglones: ¿ya estaba TIMBRADO con este mismo UUID?
      aEstado := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                    "SELECT estatus, uuid_pago FROM mov_clientes_pagos WHERE id_empresa=? AND id_pago=? LIMIT 1", ;
                    AppData:cIdCompany, nIdPago ) )
      IF !HB_ISARRAY( aEstado ) .OR. Len( aEstado ) == 0
         AAdd( aAvisos, "Pago " + hb_NToS( nIdPago ) + ": no existe en Cuentas por Cobrar." )
         LOOP
      ENDIF
      cEstatus  := Upper( AllTrim( hb_ValToStr( aEstado[ 1 ][ "estatus" ] ) ) )
      cUUIDPago := IIF( ValType( aEstado[ 1 ][ "uuid_pago" ] ) == "C", AllTrim( aEstado[ 1 ][ "uuid_pago" ] ), "" )
      IF cEstatus == "TIMBRADO" .AND. Upper( cUUIDPago ) == Upper( cUUID )
         LOOP
      ENDIF
      AAdd( aAvisos, "Pago " + hb_NToS( nIdPago ) + ": estatus " + cEstatus + ;
                     IIF( Empty( cUUIDPago ), "", ", UUID " + cUUIDPago ) )
   NEXT

   IF !AppData:oMySQLMain:CommitTrans()
      AppData:oMySQLMain:RollBackTrans()
      IF lAvisar
         AvisoGrande( "El complemento folio " + cFolio + " SÍ quedó timbrado, pero no fue posible " + ;
                  "confirmar la actualización de sus pagos de Cuentas por Cobrar." + CRLF + CRLF + ;
                  "Los pagos " + cSiguen, "Complemento de Pago" )
      ENDIF
      RETURN .F.
   ENDIF

   // Pagos en otro estatus (cancelados, pendientes o timbrados con otro UUID):
   // no se tocan, solo se avisa.
   IF Len( aAvisos ) > 0
      IF lAvisar
         AEval( aAvisos, {| c | cAvisos += c + CRLF } )
         InfoGrande( "El complemento folio " + cFolio + " quedó timbrado, pero estos pagos de " + ;
                  "Cuentas por Cobrar no se marcaron como TIMBRADO:" + CRLF + CRLF + cAvisos + CRLF + ;
                  "Revíselos en Cuentas por Cobrar.", "Complemento de Pago" )
      ENDIF
      RETURN .F.
   ENDIF

   RETURN .T.

//------------------------------------------------------------------------------
// Folio del REP vigente (estatus P o T, no cancelado) que ya ampara este pago
// de CxC; "" si no hay. Candado para no generar otro complemento.
//------------------------------------------------------------------------------
FUNCTION REPVigenteDePagoCxC( nIdPago )
   LOCAL aDocs, hDoc, cFolio
   // Sin JOIN: det_complemento_pagos y facturas_historico tienen collations distintas.
   aDocs := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT DISTINCT folio_factura, fecha_factura FROM det_complemento_pagos " + ;
               "WHERE id_empresa=? AND id_pago_cxc=?", AppData:cIdCompany, nIdPago ) )
   IF HB_ISARRAY( aDocs )
      FOR EACH hDoc IN aDocs
         cFolio := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                      "SELECT folio_factura FROM facturas_historico " + ;
                      "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? " + ;
                      "AND estatus IN ('P','T') AND COALESCE(vigente,'') <> 'X' LIMIT 1", ;
                      AppData:cIdCompany, hDoc[ "folio_factura" ], hDoc[ "fecha_factura" ] ) )
         IF HB_ISCHAR( cFolio ) .AND. !Empty( cFolio )
            RETURN AllTrim( cFolio )
         ENDIF
      NEXT
   ENDIF
   RETURN ""

//------------------------------------------------------------------------------
// REP sustituto: ids de los pagos de CxC que ampara el REP timbrado cUUID.
// {} si el REP no existe o no tiene liga con CxC.
//------------------------------------------------------------------------------
FUNCTION PagosDeREPCxC( cUUID )
   LOCAL aREP, aDocs, hDoc, aIds := {}
   // Sin JOIN: det_complemento_pagos y facturas_historico tienen collations distintas.
   aREP := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT folio_factura, fecha_factura FROM facturas_historico " + ;
              "WHERE id_empresa=? AND uuid=? LIMIT 1", AppData:cIdCompany, cUUID ) )
   IF HB_ISARRAY( aREP ) .AND. Len( aREP ) > 0
      aDocs := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT DISTINCT id_pago_cxc FROM det_complemento_pagos " + ;
                  "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? AND id_pago_cxc > 0", ;
                  AppData:cIdCompany, aREP[ 1 ][ "folio_factura" ], aREP[ 1 ][ "fecha_factura" ] ) )
      IF HB_ISARRAY( aDocs )
         FOR EACH hDoc IN aDocs
            AAdd( aIds, CxCNumNC( hDoc[ "id_pago_cxc" ] ) )
         NEXT
      ENDIF
   ENDIF
   RETURN aIds

//------------------------------------------------------------------------------
// REP sustituto: motivo por el que el REP cUUID no se puede sustituir ("" = si).
//------------------------------------------------------------------------------
FUNCTION RevisarREPSustituirCxC( cUUID )
   LOCAL aREP, cEstatus, cVigente, cFolio

   aREP := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT folio_factura, estatus, vigente, tipo_comprobante FROM facturas_historico " + ;
              "WHERE id_empresa=? AND uuid=? LIMIT 1", AppData:cIdCompany, cUUID ) )
   IF ! HB_ISARRAY( aREP ) .OR. Len( aREP ) == 0
      RETURN "No se encontró el REP timbrado " + cUUID + "."
   ENDIF

   cFolio   := AllTrim( hb_ValToStr( aREP[ 1 ][ "folio_factura" ] ) )
   cEstatus := Upper( AllTrim( hb_ValToStr( aREP[ 1 ][ "estatus" ] ) ) )
   cVigente := Upper( AllTrim( hb_ValToStr( aREP[ 1 ][ "vigente" ] ) ) )

   IF ! ( Upper( AllTrim( hb_ValToStr( aREP[ 1 ][ "tipo_comprobante" ] ) ) ) == "P" )
      RETURN "El folio " + cFolio + " no es un complemento de pago."
   ENDIF
   IF ! ( cEstatus == "T" ) .OR. cVigente == "X"
      RETURN "El REP " + cFolio + " no está timbrado y vigente (estatus " + cEstatus + ")."
   ENDIF
   IF CancelacionEnProceso( cUUID ) != NIL
      RETURN "El REP " + cFolio + " tiene una cancelación en proceso. Consulte primero su estatus."
   ENDIF

   // Un solo sustituto activo (sin timbrar o timbrado).
   cFolio := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                "SELECT folio_factura FROM facturas_historico " + ;
                "WHERE id_empresa=? AND cfdi_sustituye=? " + ;
                "AND estatus IN ('P','T') AND COALESCE(vigente,'') <> 'X' LIMIT 1", ;
                AppData:cIdCompany, cUUID ) )
   IF HB_ISCHAR( cFolio ) .AND. ! Empty( cFolio )
      RETURN "Este REP ya tiene un sustituto: folio " + AllTrim( cFolio ) + "." + CRLF + CRLF + ;
             "Si ese sustituto está mal y no se ha timbrado, descártelo en Facturas no timbradas " + ;
             "y genérelo de nuevo."
   ENDIF

   RETURN ""

//------------------------------------------------------------------------------
// Genera (sin timbrar) el REP que sustituye al REP timbrado cUUID: mismos pagos
// y abonos, saldos de hoy y relacion 04. Si el REP ampara varios pagos, el
// sustituto los lleva todos; el pago no cambia hasta timbrar el sustituto.
// nIdPago (opcional): pago desde el que se pide (Detalle del pago); debe estar
// en el REP. cFolio (por referencia): folio generado. Regresa .T. si se genero.
// Lo usan Detalle del pago y Cobranza PPD.
//------------------------------------------------------------------------------
FUNCTION GenerarSustitutoREPCxC( cUUID, nIdPago, cFolio )

   LOCAL aIdPagos, cError, cPagos := "", cDetalle, oError
   LOCAL lTransaccion := .F., lGenerado := .F., cCriterio

   cFolio := ""
   cUUID  := IIF( HB_ISCHAR( cUUID ), AllTrim( cUUID ), "" )
   IF Empty( cUUID )
      AvisoGrande( "El pago está TIMBRADO pero no tiene UUID.", "REP sustituto" )
      RETURN .F.
   ENDIF

   cError := RevisarREPSustituirCxC( cUUID )
   IF ! Empty( cError )
      AvisoGrande( cError, "REP sustituto" )
      RETURN .F.
   ENDIF

   aIdPagos := PagosDeREPCxC( cUUID )
   IF Len( aIdPagos ) == 0 .OR. ;
      ( HB_ISNUMERIC( nIdPago ) .AND. AScan( aIdPagos, {| n | n == nIdPago } ) == 0 )
      AvisoGrande( "El REP timbrado no está ligado a " + ;
               IIF( HB_ISNUMERIC( nIdPago ), "este pago", "ningún pago" ) + ;
               " de Cuentas por Cobrar." + CRLF + ;
               "No se puede generar el sustituto desde aquí.", "REP sustituto" )
      RETURN .F.
   ENDIF
   AEval( aIdPagos, {| n | cPagos += IIF( Empty( cPagos ), "", ", " ) + hb_NToS( n ) } )

   // El texto depende del criterio del saldo anterior de la empresa: solo con MENOS_NC
   // las notas de credito cambian los saldos (con TOTAL no se restan).
   cCriterio := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                   "SELECT rep_saldo_anterior FROM cat_empresas WHERE id_empresa=?", AppData:cIDCompany ) )
   cCriterio := Upper( AllTrim( hb_ValToStr( cCriterio ) ) )

   IF ! PreguntaGrandeNo( "El pago ya tiene un REP timbrado." + CRLF + CRLF + ;
                  "¿Generar un REP nuevo que lo SUSTITUYA (relación 04)?" + CRLF + CRLF + ;
                  "UUID original: " + cUUID + CRLF + ;
                  IIF( Len( aIdPagos ) > 1, "Pagos CxC incluidos: ", "Pago CxC: " ) + cPagos + CRLF + CRLF + ;
                  IIF( cCriterio == "MENOS_NC", ;
                       "Lleva los mismos pagos, con los saldos corregidos por las notas de crédito.", ;
                       "Lleva los mismos pagos y los mismos saldos (las notas de crédito no se restan)." ) + CRLF + ;
                  "Queda sin timbrar; Cuentas por Cobrar no cambia.", ;
                  "REP sustituto" )
      RETURN .F.
   ENDIF

   Wait_On( "Generando REP sustituto... un momento, por favor" )

   TRY
      lGenerado := GenerarComplementoPagoCxC( aIdPagos, @lTransaccion, @cFolio, .F., cUUID )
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

      AvisoGrande( "ERROR AL GENERAR EL REP SUSTITUTO." + CRLF + CRLF + ;
               AllTrim( cDetalle ), "REP sustituto" )
   END TRY

   Wait_Off()

   RETURN HB_ISLOGICAL( lGenerado ) .AND. lGenerado .AND. HB_ISCHAR( cFolio ) .AND. ! Empty( cFolio )

//------------------------------------------------------------------------------
// UUID del REP al que sustituye un documento ("" si no es un sustituto).
// Regresa NIL si no se pudo leer: quien timbra NO debe tomarlo como "".
// Si la base aun no tiene la columna no puede haber sustitutos: regresa "".
//------------------------------------------------------------------------------
FUNCTION CfdiSustituyeDe( cIdEmpresa, cFolio )
   LOCAL xUUID, lCol := ColumnaCfdiSustituye()

   IF lCol == NIL
      RETURN NIL
   ENDIF
   IF ! lCol
      RETURN ""
   ENDIF

   // MAX() siempre regresa un renglon y la | evita el texto vacio: si no llega
   // la |, la consulta fallo.
   xUUID := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT CONCAT('|',COALESCE(MAX(cfdi_sustituye),'')) FROM facturas_historico " + ;
               "WHERE id_empresa=? AND folio_factura=?", cIdEmpresa, cFolio ) )
   RETURN IIF( HB_ISCHAR( xUUID ) .AND. Left( xUUID, 1 ) == "|", AllTrim( SubStr( xUUID, 2 ) ), NIL )

//------------------------------------------------------------------------------
// ¿Existe facturas_historico.cfdi_sustituye? NIL si no se pudo consultar.
//------------------------------------------------------------------------------
FUNCTION ColumnaCfdiSustituye()
   LOCAL nCol := AppData:oMySQLMain:QueryValue( ;
                    "SELECT COUNT(*) FROM information_schema.columns WHERE table_schema=DATABASE() " + ;
                    "AND table_name='facturas_historico' AND column_name='cfdi_sustituye'" )
   RETURN IIF( nCol == NIL, NIL, Val( hb_ValToStr( nCol ) ) > 0 )

//------------------------------------------------------------------------------
// UUID del REP sustituto TIMBRADO y vigente del REP cUUID ("" si no hay).
//------------------------------------------------------------------------------
FUNCTION SustitutoTimbradoDe( cUUID )
   LOCAL xUUID
   IF !( ColumnaCfdiSustituye() == .T. )
      RETURN ""
   ENDIF
   xUUID := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT uuid FROM facturas_historico WHERE id_empresa=? AND cfdi_sustituye=? " + ;
               "AND estatus='T' AND COALESCE(vigente,'')<>'X' AND COALESCE(uuid,'')<>'' LIMIT 1", ;
               AppData:cIdCompany, cUUID ) )
   RETURN IIF( HB_ISCHAR( xUUID ), AllTrim( xUUID ), "" )

//------------------------------------------------------------------------------
// Si el REP cUUID es un sustituto y el REP original sigue vigente, folio del
// original; "" si no.
//------------------------------------------------------------------------------
FUNCTION REPOriginalVigenteCxC( cUUID )
   LOCAL xFolio, cOriginal
   xFolio := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                "SELECT folio_factura FROM facturas_historico WHERE id_empresa=? AND uuid=? LIMIT 1", ;
                AppData:cIdCompany, cUUID ) )
   IF ! HB_ISCHAR( xFolio )
      RETURN ""
   ENDIF
   cOriginal := CfdiSustituyeDe( AppData:cIdCompany, xFolio )
   IF ! HB_ISCHAR( cOriginal ) .OR. Empty( cOriginal )
      RETURN ""
   ENDIF
   xFolio := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                "SELECT folio_factura FROM facturas_historico WHERE id_empresa=? AND uuid=? " + ;
                "AND estatus='T' AND COALESCE(vigente,'')<>'X' LIMIT 1", AppData:cIdCompany, cOriginal ) )
   RETURN IIF( HB_ISCHAR( xFolio ), AllTrim( xFolio ), "" )

//------------------------------------------------------------------------------
// Candado de las OPERACIONES de CxC (abonos, complementos, cancelaciones).
// Va PRIMERO en cada boton, antes de contraseña, motivo o confirmacion.
// Hoy se apoya en CxCHabilitado(); con la licencia sera: VIGENTE, POR VENCER
// o GRACIA. Los procesos automaticos NO usan este candado.
//------------------------------------------------------------------------------
FUNCTION CxCOperacionPermitida( lAvisar )
   IF CxCHabilitado()
      RETURN .T.
   ENDIF
   IF !( lAvisar == .F. )
      AvisoGrande( "Módulo de Cuentas por Cobrar sin licencia vigente. Contacte a su proveedor.", ;
               "Cuentas por Cobrar" )
   ENDIF
   RETURN .F.

//------------------------------------------------------------------------------
// Si el REP de un pago de CxC tiene la cancelacion solicitada y pendiente
// (por_cancelar='S'), regresa { "uuid", "fecha" }; si no, NIL.
//------------------------------------------------------------------------------
FUNCTION RepPendienteCancelarCxC( nIdPago )
   LOCAL cUUID, cFecha
   cUUID := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT uuid_pago FROM mov_clientes_pagos WHERE id_empresa=? AND id_pago=?", ;
               AppData:cIdCompany, nIdPago ) )
   IF !HB_ISCHAR( cUUID ) .OR. Empty( cUUID )
      RETURN NIL
   ENDIF
   cFecha := CancelacionEnProceso( AllTrim( cUUID ) )
   IF cFecha == NIL
      RETURN NIL
   ENDIF
   RETURN { "uuid" => AllTrim( cUUID ), "fecha" => cFecha }

//------------------------------------------------------------------------------
// Colores de estatus en todo el sistema (SIA, CxC):
//   rojo oscuro = cancelado, naranja = cancelacion en proceso (por_cancelar='S').
//------------------------------------------------------------------------------
FUNCTION ClrCancelado()
   RETURN RGB( 176, 0, 32 )

FUNCTION ClrCancelEnProceso()
   RETURN RGB( 204, 102, 0 )

//------------------------------------------------------------------------------
// CxC en uso: la empresa trabaja con Cuentas por Cobrar (habilitada, o ya tiene
// movimientos). Lo usan los procesos automaticos (cancelaciones confirmadas,
// pagos de REP timbrados) para mantener CxC al dia aunque la licencia este
// vencida. NO abre pantallas ni pide contrasena; la pantalla y las operaciones
// del usuario usan CxCHabilitado() / CxCOperacionPermitida().
//------------------------------------------------------------------------------
FUNCTION CxCEnUso()
   LOCAL xUno := NIL

   IF CxCHabilitado()
      RETURN .T.
   ENDIF
   IF ValType( AppData:cIdCompany ) != "C" .OR. Empty( AppData:cIdCompany )
      RETURN .F.
   ENDIF

   TRY
      xUno := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                 "SELECT 1 FROM mov_clientes_detalle WHERE id_empresa=? LIMIT 1", ;
                 AllTrim( AppData:cIdCompany ) ) )
   CATCH
      xUno := NIL
   END TRY

   RETURN xUno != NIL

//------------------------------------------------------------------------------
// Pantalla de CxC abierta (TFormModCxC). Se registra en su FormShow y se quita
// en su FormClose, para refrescarla cuando un proceso de SIA cambia CxC en
// segundo plano (revision de cancelaciones pendientes, cancelacion confirmada).
//------------------------------------------------------------------------------
FUNCTION CxCPantallaAbierta( oForm )
   s_oPantallaCxC := oForm
   RETURN NIL

FUNCTION CxCPantallaCerrada( oForm )
   IF s_oPantallaCxC == oForm
      s_oPantallaCxC := NIL
   ENDIF
   RETURN NIL

FUNCTION CxCRefrescarPantallaAbierta()
   IF s_oPantallaCxC != NIL
      TRY
         s_oPantallaCxC:RecargarTrasOperacion()
      CATCH
         s_oPantallaCxC := NIL
      END TRY
   ENDIF
   RETURN NIL

//------------------------------------------------------------------------------
// Nota de crédito timbrada -> abono en Cuentas por Cobrar.
//
// Por cada factura relacionada con 01 (nota de crédito) o 03 (devolución) que
// tiene cargo activo en CxC, crea un ABONO origen NOTA_CREDITO por lo aplicado
// a esa factura (suma de importe_aplicado_cxc de sus renglones) y baja el
// saldo del cargo. Si la NC no trae importes y relaciona una sola factura, se
// aplica el total de la NC (misma regla que el script 14).
//
// - Sin pago ni complemento (id_pago NULL) y num_parcialidad 0: no genera REP
//   ni cuenta como parcialidad.
// - Clave única NC|uuid de la NC|id del cargo: si se llama otra vez
//   (recuperar timbrado, reparación) no duplica.
// - Si lo aplicado es mayor que el saldo del cargo, se aplica hasta el saldo
//   y se avisa. Facturas sin cargo (PUE, sin CxC) se omiten sin aviso.
// - Deja el id del cargo en id_fila_cxc de los renglones de la NC.
// - Todo en una transacción: si algo falla no queda nada a medias.
// La cancelación de la NC (reversa del abono) es aparte.
// Devuelve .F. si hubo un error.
//------------------------------------------------------------------------------
FUNCTION AplicarNotaCreditoCxC( cFolioNC, dFechaNC, lAvisar )

   LOCAL aNC, hNC, cUUIDNC, cFolioTxt, cFormaPago, nTotalNC
   LOCAL aFacturas, hFac, cUUIDFac, cFolioFac, nImporte
   LOCAL aCargos, hCargo, nIdCargo, nSaldo, nAplicar, nNuevoSaldo, cEstatus
   LOCAL cClave, cSQL, oErr, cCliente
   LOCAL aClientes := {}, aAvisos := {}, cAvisos := "", cError := ""
   LOCAL nAplicadas := 0
   LOCAL lTransaccion := .F.

   lAvisar := ( lAvisar == .T. )

   IF ! CxCEnUso()
      RETURN .T.
   ENDIF

   cFolioTxt := IIF( HB_ISCHAR( cFolioNC ), AllTrim( cFolioNC ), "" )
   IF Empty( cFolioTxt ) .OR. ! HB_ISDATE( dFechaNC )
      RETURN .T.
   ENDIF

   // ---------------------------------------------------------------
   // 1. La NC: tipo E, timbrada (T) y con UUID.
   // ---------------------------------------------------------------
   aNC := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
             "SELECT uuid, tipo_comprobante, estatus, forma_pago, total " + ;
             "FROM facturas_historico WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? LIMIT 1", ;
             AppData:cIdCompany, cFolioNC, dFechaNC ) )
   IF ! HB_ISARRAY( aNC ) .OR. Len( aNC ) == 0
      RETURN .T.
   ENDIF
   hNC := aNC[ 1 ]
   IF !( Upper( AllTrim( hb_ValToStr( hNC[ "tipo_comprobante" ] ) ) ) == "E" ) .OR. ;
      !( Upper( AllTrim( hb_ValToStr( hNC[ "estatus" ] ) ) ) == "T" )
      RETURN .T.
   ENDIF
   cUUIDNC := IIF( HB_ISCHAR( hNC[ "uuid" ] ), Upper( AllTrim( hNC[ "uuid" ] ) ), "" )
   IF Empty( cUUIDNC )
      RETURN .T.
   ENDIF
   cFormaPago := IIF( HB_ISCHAR( hNC[ "forma_pago" ] ), AllTrim( hNC[ "forma_pago" ] ), "" )
   nTotalNC   := Round( CxCNumNC( hNC[ "total" ] ), 2 )

   // ---------------------------------------------------------------
   // 2. Facturas relacionadas con 01 o 03 y lo aplicado a cada una.
   // ---------------------------------------------------------------
   aFacturas := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                   "SELECT UPPER(TRIM(uuid)) AS uuid_fac, MAX(TRIM(folio_interno)) AS folio_fac, " + ;
                   "SUM(COALESCE(importe_aplicado_cxc,0)) AS importe " + ;
                   "FROM det_complemento_pagos " + ;
                   "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? " + ;
                   "AND uuid IS NOT NULL AND TRIM(uuid)<>'' " + ;
                   "AND TRIM(COALESCE(tipo_relacion_cfdi,'')) IN ('01','03') " + ;
                   "GROUP BY UPPER(TRIM(uuid))", ;
                   AppData:cIdCompany, cFolioNC, dFechaNC ) )
   IF ! HB_ISARRAY( aFacturas ) .OR. Len( aFacturas ) == 0
      RETURN .T.
   ENDIF

   // ---------------------------------------------------------------
   // 3. Abonos, en una sola transacción.
   // ---------------------------------------------------------------
   TRY
      IF ! AppData:oMySQLMain:BeginTrans()
         cError := "No fue posible iniciar la transacción."
      ELSE
         lTransaccion := .T.
      ENDIF

      FOR EACH hFac IN aFacturas
         IF ! Empty( cError )
            EXIT
         ENDIF

         cUUIDFac  := AllTrim( hb_ValToStr( hFac[ "uuid_fac" ] ) )
         cFolioFac := IIF( HB_ISCHAR( hFac[ "folio_fac" ] ), AllTrim( hFac[ "folio_fac" ] ), "" )
         IF Empty( cFolioFac )
            cFolioFac := Left( cUUIDFac, 8 ) + "..."
         ENDIF

         nImporte := Round( CxCNumNC( hFac[ "importe" ] ), 2 )
         IF nImporte <= 0 .AND. Len( aFacturas ) == 1
            nImporte := nTotalNC
         ENDIF
         IF nImporte <= 0
            AAdd( aAvisos, "Factura " + cFolioFac + ": la NC no trae importe para esta factura; no se aplicó." )
            LOOP
         ENDIF

         // Cargo activo de la factura (bloqueado hasta el COMMIT).
         aCargos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                       "SELECT id_fila, id_cliente, rfc_cliente, nombre_cliente, folio_factura, uuid, " + ;
                       "fecha_factura, dias_credito, id_vendedor, fecha_vencimiento, saldo_documento " + ;
                       "FROM mov_clientes_detalle " + ;
                       "WHERE id_empresa=? AND tipo_movimiento='CARGO' AND UPPER(TRIM(uuid))=? " + ;
                       "AND (estatus IS NULL OR estatus<>'CANCELADO') " + ;
                       "ORDER BY id_fila FOR UPDATE", ;
                       AppData:cIdCompany, cUUIDFac ) )
         IF ! HB_ISARRAY( aCargos ) .OR. Len( aCargos ) == 0
            LOOP   // PUE o sin cargo en CxC: la NC no afecta CxC
         ENDIF
         IF Len( aCargos ) > 1
            AAdd( aAvisos, "Factura " + cFolioFac + ": tiene " + hb_NToS( Len( aCargos ) ) + ;
                           " cargos activos en CxC; no se aplicó." )
            LOOP
         ENDIF
         hCargo   := aCargos[ 1 ]
         nIdCargo := CxCNumNC( hCargo[ "id_fila" ] )
         cCliente := AllTrim( hb_ValToStr( hCargo[ "id_cliente" ] ) )

         // Ya aplicada (otra llamada): no se duplica.
         cClave := "NC|" + cUUIDNC + "|" + hb_NToS( nIdCargo )
         IF AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT id_fila FROM mov_clientes_detalle WHERE clave_movimiento=? LIMIT 1", cClave ) ) != NIL
            LOOP
         ENDIF

         nSaldo := Round( CxCNumNC( hCargo[ "saldo_documento" ] ), 2 )
         IF nSaldo <= 0
            AAdd( aAvisos, "Factura " + cFolioFac + ": ya no tiene saldo en CxC; la NC no se aplicó." )
            LOOP
         ENDIF

         nAplicar := Min( nImporte, nSaldo )
         IF nImporte > nSaldo + 0.005
            AAdd( aAvisos, "Factura " + cFolioFac + ": la NC aplica " + ;
                           AllTrim( Transform( nImporte, "999,999,999.99" ) ) + " y el saldo era " + ;
                           AllTrim( Transform( nSaldo, "999,999,999.99" ) ) + "; se aplicó solo el saldo." )
         ENDIF
         nNuevoSaldo := Round( nSaldo - nAplicar, 2 )
         IF Abs( nNuevoSaldo ) < 0.01
            nNuevoSaldo := 0
         ENDIF
         cEstatus := IIF( nNuevoSaldo == 0, "LIQUIDADA", "PARCIAL" )

         // ABONO de la NC: sin pago (id_pago NULL), parcialidad 0.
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
            "?, ?, ?, ?, ?, ?, ?, ?, NULL, 0, ?, 0, 0, 0, 0 )", ;
            cClave, ;
            AppData:cIdCompany, ;
            hCargo[ "id_cliente" ], ;
            hCargo[ "rfc_cliente" ], ;
            hCargo[ "nombre_cliente" ], ;
            hCargo[ "folio_factura" ], ;
            hCargo[ "uuid" ], ;
            hCargo[ "fecha_factura" ], ;
            cFormaPago, ;
            hCargo[ "dias_credito" ], ;
            hCargo[ "id_vendedor" ], ;
            dFechaNC, ;
            "ABONO", ;
            "NOTA_CREDITO", ;
            "NOTA DE CREDITO " + cFolioTxt, ;
            hCargo[ "fecha_vencimiento" ], ;
            0, ;
            nAplicar, ;
            nNuevoSaldo, ;
            nIdCargo, ;
            hCargo[ "uuid" ], ;
            cEstatus )
         IF ! AppData:oMySQLMain:Execute( cSQL )
            cError := "Factura " + cFolioFac + ": no se pudo grabar el abono." + CRLF + AppData:oMySQLMain:cLastError
            EXIT
         ENDIF

         // Saldo del cargo, solo si no cambió desde que se leyó.
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "UPDATE mov_clientes_detalle SET saldo_documento=?, estatus=? " + ;
            "WHERE id_fila=? AND id_empresa=? AND tipo_movimiento='CARGO' " + ;
            "AND ABS(saldo_documento-?)<0.005", ;
            nNuevoSaldo, cEstatus, nIdCargo, AppData:cIdCompany, nSaldo )
         IF ! AppData:oMySQLMain:Execute( cSQL )
            cError := "Factura " + cFolioFac + ": no se pudo actualizar el saldo del cargo." + CRLF + AppData:oMySQLMain:cLastError
            EXIT
         ENDIF
         IF AppData:oMySQLMain:nAffectedRows != 1
            cError := "Factura " + cFolioFac + ": el saldo del cargo cambió mientras se aplicaba la NC."
            EXIT
         ENDIF

         // Liga de los renglones de la NC con el cargo.
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "UPDATE det_complemento_pagos SET id_fila_cxc=? " + ;
            "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? AND UPPER(TRIM(uuid))=?", ;
            nIdCargo, AppData:cIdCompany, cFolioNC, dFechaNC, cUUIDFac )
         IF ! AppData:oMySQLMain:Execute( cSQL )
            cError := "Factura " + cFolioFac + ": no se pudo ligar la NC con el cargo." + CRLF + AppData:oMySQLMain:cLastError
            EXIT
         ENDIF

         nAplicadas++
         IF ! Empty( cCliente ) .AND. AScan( aClientes, cCliente ) == 0
            AAdd( aClientes, cCliente )
         ENDIF
      NEXT

      IF lTransaccion
         IF Empty( cError )
            IF ! AppData:oMySQLMain:CommitTrans()
               AppData:oMySQLMain:RollBackTrans()
               cError := "No fue posible confirmar la transacción."
            ENDIF
         ELSE
            AppData:oMySQLMain:RollBackTrans()
         ENDIF
         lTransaccion := .F.
      ENDIF

   CATCH oErr
      IF lTransaccion
         AppData:oMySQLMain:RollBackTrans()
      ENDIF
      cError := "Error: " + IIF( HB_ISOBJECT( oErr ), hb_ValToStr( oErr:Description ), "" )
   END TRY

   IF ! Empty( cError )
      IF lAvisar
         AvisoGrande( "La nota de crédito " + cFolioTxt + " SÍ quedó timbrada, pero NO se aplicó " + ;
                  "en Cuentas por Cobrar (no se grabó ningún abono)." + CRLF + CRLF + ;
                  cError + CRLF + CRLF + "Anote el folio y avise a sistemas.", "Cuentas por Cobrar" )
      ENDIF
      RETURN .F.
   ENDIF

   // ---------------------------------------------------------------
   // 4. Maestro de los clientes afectados y pantalla de CxC abierta.
   // ---------------------------------------------------------------
   IF nAplicadas > 0
      AEval( aClientes, {| c | ActualizarMaestroCxC( c ) } )
      CxCRefrescarPantallaAbierta()
   ENDIF

   IF lAvisar .AND. Len( aAvisos ) > 0
      AEval( aAvisos, {| c | cAvisos += c + CRLF } )
      InfoGrande( "Nota de crédito " + cFolioTxt + " en Cuentas por Cobrar:" + CRLF + CRLF + cAvisos, ;
               "Cuentas por Cobrar" )
   ENDIF

   RETURN .T.

//------------------------------------------------------------------------------
STATIC FUNCTION CxCNumNC( xValor )
   IF HB_ISNUMERIC( xValor )
      RETURN xValor
   ENDIF
   RETURN Val( hb_ValToStr( xValor ) )

//------------------------------------------------------------------------------
// Nota de crédito CANCELADA ante el SAT -> revierte sus abonos en CxC.
//
// Lo llama AplicarCancelacionCxC (OreganoCancelar.prg), que solo corre con la
// cancelación confirmada (202 o consulta con Estado Cancelado); con la
// cancelación pendiente (por_cancelar) no se llega aquí.
//
// - Abonos de la NC: los que tienen clave NC|uuid de la NC|id del cargo
//   (AplicarNotaCreditoCxC y el script 16). Quedan CANCELADO, no se borran.
// - Cada cargo afectado se recalcula como importe_cargo - abonos activos
//   (igual que CancelarPagoCxC): PENDIENTE, PARCIAL o LIQUIDADA.
// - Se revierte con cualquier motivo, también 01: el abono es de ESTA NC; la
//   NC que la sustituye tiene otro UUID y su propio abono.
// - Idempotente: sin abonos activos de la NC no hace nada.
// cError y nRevertidos por referencia. Devuelve .F. si hubo un error (no se
// cambia nada).
//------------------------------------------------------------------------------
FUNCTION RevertirNotaCreditoCxC( cUUIDNC, cMotivo, cError, nRevertidos )

   LOCAL cSQL, aAbonos, hAbono, aCargos, nIdCargo, nImporte, nAbonado, nSaldo
   LOCAL cEstatus, cObservacion, cCliente, oErr
   LOCAL aIdCargos := {}, aClientes := {}
   LOCAL lObservaciones, lTransaccion := .F.

   cError      := ""
   nRevertidos := 0
   cUUIDNC     := Upper( AllTrim( hb_ValToStr( cUUIDNC ) ) )
   cMotivo     := AllTrim( hb_ValToStr( cMotivo ) )

   IF Empty( cUUIDNC )
      RETURN .T.
   ENDIF

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_fila, id_fila_relacionada, id_cliente, importe_abono " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa=? AND tipo_movimiento='ABONO' " + ;
      "AND clave_movimiento LIKE ? " + ;
      "AND COALESCE(estatus,'')<>'CANCELADO' " + ;
      "ORDER BY id_fila", ;
      AppData:cIdCompany, "NC|" + cUUIDNC + "|%" )

   aAbonos := AppData:oMySQLMain:QueryArrayHash( cSQL )
   IF ! HB_ISARRAY( aAbonos ) .OR. Len( aAbonos ) == 0
      RETURN .T.
   ENDIF

   lObservaciones := CxCExisteColumnaObservaciones()
   cObservacion   := TextoObservacionCxC( "NC cancelada ante el SAT. UUID " + cUUIDNC + ;
                                          ". Motivo " + cMotivo + "." )

   TRY
      IF ! AppData:oMySQLMain:BeginTrans()
         cError := "No se pudo iniciar la transacción en CxC."
      ELSE
         lTransaccion := .T.
         // Releer y bloquear dentro de la transacción.
         aAbonos := AppData:oMySQLMain:QueryArrayHash( cSQL + " FOR UPDATE" )
         IF ! HB_ISARRAY( aAbonos )
            aAbonos := {}
         ENDIF
      ENDIF

      // 1. Abonos de la NC -> CANCELADO.
      FOR EACH hAbono IN aAbonos
         IF ! Empty( cError )
            EXIT
         ENDIF
         IF lObservaciones
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET estatus='CANCELADO', " + ;
               "observaciones = RIGHT( CONCAT_WS( ' | ', observaciones, ? ), 500 ) " + ;
               "WHERE id_empresa=? AND id_fila=? AND tipo_movimiento='ABONO'", ;
               cObservacion, AppData:cIdCompany, hAbono[ "id_fila" ] )
         ELSE
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET estatus='CANCELADO' " + ;
               "WHERE id_empresa=? AND id_fila=? AND tipo_movimiento='ABONO'", ;
               AppData:cIdCompany, hAbono[ "id_fila" ] )
         ENDIF
         IF ! AppData:oMySQLMain:Execute( cSQL )
            cError := "No se pudo cancelar el abono de la NC: " + AppData:oMySQLMain:cLastError
            EXIT
         ENDIF
         nRevertidos++

         nIdCargo := CxCNumNC( hAbono[ "id_fila_relacionada" ] )
         IF nIdCargo > 0 .AND. AScan( aIdCargos, nIdCargo ) == 0
            AAdd( aIdCargos, nIdCargo )
         ENDIF
         cCliente := AllTrim( hb_ValToStr( hAbono[ "id_cliente" ] ) )
         IF ! Empty( cCliente ) .AND. AScan( aClientes, cCliente ) == 0
            AAdd( aClientes, cCliente )
         ENDIF
      NEXT

      // 2. Cargos: importe_cargo - abonos activos.
      FOR EACH nIdCargo IN aIdCargos
         IF ! Empty( cError )
            EXIT
         ENDIF
         aCargos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                       "SELECT importe_cargo, estatus FROM mov_clientes_detalle " + ;
                       "WHERE id_empresa=? AND id_fila=? AND tipo_movimiento='CARGO' FOR UPDATE", ;
                       AppData:cIdCompany, nIdCargo ) )
         IF ! HB_ISARRAY( aCargos ) .OR. Len( aCargos ) == 0
            LOOP
         ENDIF
         // Cargo cancelado: no tiene efecto financiero, no se toca.
         IF Upper( AllTrim( hb_ValToStr( aCargos[ 1 ][ "estatus" ] ) ) ) == "CANCELADO"
            LOOP
         ENDIF
         nImporte := Round( CxCNumNC( aCargos[ 1 ][ "importe_cargo" ] ), 2 )
         nAbonado := Round( CxCNumNC( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                        "SELECT COALESCE(SUM(importe_abono),0) FROM mov_clientes_detalle " + ;
                        "WHERE id_empresa=? AND id_fila_relacionada=? AND tipo_movimiento='ABONO' " + ;
                        "AND COALESCE(estatus,'')<>'CANCELADO'", ;
                        AppData:cIdCompany, nIdCargo ) ) ), 2 )
         nSaldo := Round( nImporte - nAbonado, 2 )
         IF Abs( nSaldo ) < 0.01
            nSaldo := 0
         ENDIF
         DO CASE
         CASE nSaldo == 0
            cEstatus := "LIQUIDADA"
         CASE nAbonado > 0
            cEstatus := "PARCIAL"
         OTHERWISE
            cEstatus := "PENDIENTE"
         ENDCASE
         IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
                 "UPDATE mov_clientes_detalle SET saldo_documento=?, estatus=? " + ;
                 "WHERE id_empresa=? AND id_fila=? AND tipo_movimiento='CARGO'", ;
                 nSaldo, cEstatus, AppData:cIdCompany, nIdCargo ) )
            cError := "No se pudo recalcular el saldo del cargo: " + AppData:oMySQLMain:cLastError
            EXIT
         ENDIF
      NEXT

      IF lTransaccion
         IF Empty( cError )
            IF ! AppData:oMySQLMain:CommitTrans()
               AppData:oMySQLMain:RollBackTrans()
               cError := "No se pudo confirmar la transacción en CxC."
            ENDIF
         ELSE
            AppData:oMySQLMain:RollBackTrans()
         ENDIF
         lTransaccion := .F.
      ENDIF

   CATCH oErr
      IF lTransaccion
         AppData:oMySQLMain:RollBackTrans()
      ENDIF
      cError := "Error: " + IIF( HB_ISOBJECT( oErr ), hb_ValToStr( oErr:Description ), "" )
   END TRY

   IF ! Empty( cError )
      nRevertidos := 0
      RETURN .F.
   ENDIF

   AEval( aClientes, {| c | ActualizarMaestroCxC( c ) } )
   CxCRefrescarPantallaAbierta()

   RETURN .T.

//------------------------------------------------------------------------------
// Receptor completo antes de armar el XML (lo llama el timbrado de SIA).
//
// Si al CFDI sin timbrar le falta régimen fiscal, código postal o nombre del
// receptor, se toman:
//   1. del catálogo de clientes: por id_cliente (texto exacto, con ceros) y el
//      mismo RFC; si no, solo por RFC. Con renglones repetidos se prefiere el
//      que tiene régimen.
//   2. en un REP (tipo P), si todavía falta: de la factura relacionada
//      timbrada (det_complemento_pagos -> facturas_historico por UUID).
// Solo se llenan los datos que faltan y solo en CFDI sin UUID. Público en
// general (XAXX010101000) y factura global no se revisan.
// Si después de eso falta algo, regresa .F. y cError con el mensaje para el
// usuario: así no se manda al PAC un XML sin RegimenFiscalReceptor.
//------------------------------------------------------------------------------
FUNCTION CompletarReceptorCFDI( cFolio, dFecha, cError )

   LOCAL aFac, hFac, aCli, hCli, aRel, hRel, cSQL
   LOCAL cIdCliente, cRFC, cNombre, cCP, cRegimen, cTipo
   LOCAL cRegimen0, cCP0, cNombre0, cQuien

   cError := ""

   aFac := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT id_cliente, rfc_cliente, nom_cliente, codpos_cliente, regimen_receptor, " + ;
              "tipo_comprobante, tipo_cfdi, uuid " + ;
              "FROM facturas_historico WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? LIMIT 1", ;
              AppData:cIdCompany, cFolio, dFecha ) )
   IF ! HB_ISARRAY( aFac ) .OR. Len( aFac ) == 0
      RETURN .T.
   ENDIF
   hFac := aFac[ 1 ]

   IF ! Empty( CxCTxtRec( hFac[ "uuid" ] ) )
      RETURN .T.                       // ya timbrado
   ENDIF
   cRFC := Upper( CxCTxtRec( hFac[ "rfc_cliente" ] ) )
   IF cRFC == "XAXX010101000" .OR. Upper( CxCTxtRec( hFac[ "tipo_cfdi" ] ) ) == "GLOBAL"
      RETURN .T.
   ENDIF

   cIdCliente := CxCTxtRec( hFac[ "id_cliente" ] )
   cTipo      := Upper( CxCTxtRec( hFac[ "tipo_comprobante" ] ) )
   cNombre    := CxCTxtRec( hFac[ "nom_cliente" ] )
   cCP        := CxCTxtRec( hFac[ "codpos_cliente" ] )
   cRegimen   := CxCTxtRec( hFac[ "regimen_receptor" ] )
   cNombre0   := cNombre
   cCP0       := cCP
   cRegimen0  := cRegimen

   IF Empty( cRegimen ) .OR. Empty( cCP ) .OR. Empty( cNombre )

      // 1. Catálogo de clientes.
      aCli := {}
      IF ! Empty( cIdCliente ) .AND. ! Empty( cRFC )
         aCli := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                    "SELECT nombre_cliente, cod_postal, regimen_fiscal FROM cat_clientes " + ;
                    "WHERE id_cliente=? AND UPPER(TRIM(nif))=? " + ;
                    "ORDER BY ( regimen_fiscal IS NULL OR TRIM(regimen_fiscal)='' ) LIMIT 1", ;
                    cIdCliente, cRFC ) )
      ELSEIF ! Empty( cIdCliente )
         aCli := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                    "SELECT nombre_cliente, cod_postal, regimen_fiscal FROM cat_clientes " + ;
                    "WHERE id_cliente=? " + ;
                    "ORDER BY ( regimen_fiscal IS NULL OR TRIM(regimen_fiscal)='' ) LIMIT 1", ;
                    cIdCliente ) )
      ENDIF
      IF ( ! HB_ISARRAY( aCli ) .OR. Len( aCli ) == 0 ) .AND. ! Empty( cRFC )
         aCli := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                    "SELECT nombre_cliente, cod_postal, regimen_fiscal FROM cat_clientes " + ;
                    "WHERE UPPER(TRIM(nif))=? " + ;
                    "ORDER BY ( regimen_fiscal IS NULL OR TRIM(regimen_fiscal)='' ) LIMIT 1", ;
                    cRFC ) )
      ENDIF
      IF HB_ISARRAY( aCli ) .AND. Len( aCli ) > 0
         hCli := aCli[ 1 ]
         IF Empty( cRegimen )
            cRegimen := CxCTxtRec( hCli[ "regimen_fiscal" ] )
         ENDIF
         IF Empty( cCP )
            cCP := CxCTxtRec( hCli[ "cod_postal" ] )
         ENDIF
         IF Empty( cNombre )
            cNombre := CxCTxtRec( hCli[ "nombre_cliente" ] )
         ENDIF
      ENDIF

      // 2. REP: la factura relacionada timbrada.
      IF cTipo == "P" .AND. ( Empty( cRegimen ) .OR. Empty( cCP ) .OR. Empty( cNombre ) )
         aRel := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                    "SELECT f.regimen_receptor, f.codpos_cliente, f.nom_cliente " + ;
                    "FROM det_complemento_pagos d " + ;
                    "JOIN facturas_historico f ON CONVERT(f.id_empresa USING utf8mb4)=CONVERT(d.id_empresa USING utf8mb4) " + ;
                    "AND CONVERT(f.uuid USING utf8mb4)=CONVERT(d.uuid USING utf8mb4) " + ;
                    "WHERE d.id_empresa=? AND d.folio_factura=? AND d.fecha_factura=? " + ;
                    "AND f.estatus='T' AND COALESCE(d.uuid,'')<>'' " + ;
                    "ORDER BY f.fecha_factura DESC LIMIT 1", ;
                    AppData:cIdCompany, cFolio, dFecha ) )
         IF HB_ISARRAY( aRel ) .AND. Len( aRel ) > 0
            hRel := aRel[ 1 ]
            IF Empty( cRegimen )
               cRegimen := CxCTxtRec( hRel[ "regimen_receptor" ] )
            ENDIF
            IF Empty( cCP )
               cCP := CxCTxtRec( hRel[ "codpos_cliente" ] )
            ENDIF
            IF Empty( cNombre )
               cNombre := CxCTxtRec( hRel[ "nom_cliente" ] )
            ENDIF
         ENDIF
      ENDIF

      // Guardar lo que se completó (solo CFDI sin UUID).
      IF !( cRegimen == cRegimen0 .AND. cCP == cCP0 .AND. cNombre == cNombre0 )
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
                    "UPDATE facturas_historico SET regimen_receptor=?, codpos_cliente=?, nom_cliente=? " + ;
                    "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? " + ;
                    "AND (uuid IS NULL OR uuid='')", ;
                    IIF( Empty( cRegimen ), NIL, cRegimen ), IIF( Empty( cCP ), NIL, cCP ), ;
                    IIF( Empty( cNombre ), NIL, cNombre ), ;
                    AppData:cIdCompany, cFolio, dFecha )
         IF ! AppData:oMySQLMain:Execute( cSQL )
            cError := "No se pudieron actualizar los datos del receptor del CFDI " + AllTrim( cFolio ) + ;
                      ":" + CRLF + AppData:oMySQLMain:cLastError
            RETURN .F.
         ENDIF
      ENDIF
   ENDIF

   // 3. Validación antes de armar el XML.
   cQuien := "El cliente " + IIF( Empty( cNombre ), cIdCliente, cNombre ) + ;
             IIF( Empty( cIdCliente ), "", " (clave " + cIdCliente + ")" ) + ;
             IIF( Empty( cRFC ), "", ", RFC " + cRFC )
   IF Empty( cRegimen )
      cError += cQuien + ", no tiene régimen fiscal en el catálogo." + CRLF
   ENDIF
   IF Empty( cCP )
      cError += cQuien + ", no tiene código postal en el catálogo." + CRLF
   ENDIF
   IF Empty( cNombre )
      cError += "El cliente" + IIF( Empty( cIdCliente ), "", " con clave " + cIdCliente ) + ;
                " no tiene nombre en el catálogo." + CRLF
   ENDIF

   RETURN Empty( cError )

//------------------------------------------------------------------------------
STATIC FUNCTION CxCTxtRec( xValor )
   IF HB_ISCHAR( xValor )
      RETURN AllTrim( xValor )
   ENDIF
   IF xValor == NIL
      RETURN ""
   ENDIF
   RETURN AllTrim( hb_ValToStr( xValor ) )

//------------------------------------------------------------------------------
// "Agregar a Cuentas por Cobrar" de una factura que ya tiene REP timbrados:
// ABONO origen REP_PREVIO por lo pagado con esos REP, ligado al cargo.
//
// - Sin pago (id_pago NULL): no entra a ningun REP ni a "Pagos sin complemento".
// - num_parcialidad = la del ultimo REP: el siguiente abono que se capture
//   tendra la parcialidad que sigue (MAX + 1).
// - Clave unica REPPREV|uuid|id del cargo: no se duplica.
// - Se aplica hasta el saldo del cargo. Todo en una transaccion.
// cError por referencia. Devuelve .F. si hubo un error (no se cambia nada).
//------------------------------------------------------------------------------
FUNCTION AbonoPagosPreviosCxC( cUUID, nImporte, nParcialidad, dFecha, cFolios, cError )

   LOCAL aCargos, hCargo, nIdCargo, nSaldo, nAplicar, nNuevoSaldo, cEstatus
   LOCAL cClave, cSQL, oErr, cCliente := ""
   LOCAL lTransaccion := .F.

   cError   := ""
   cUUID    := Upper( AllTrim( hb_ValToStr( cUUID ) ) )
   nImporte := Round( CxCNumNC( nImporte ), 2 )
   IF Empty( cUUID ) .OR. nImporte <= 0
      RETURN .T.
   ENDIF
   IF ! HB_ISNUMERIC( nParcialidad ) .OR. nParcialidad < 0
      nParcialidad := 0
   ENDIF
   IF ! HB_ISDATE( dFecha ) .OR. Empty( dFecha )
      dFecha := Date()
   ENDIF

   TRY
      IF ! AppData:oMySQLMain:BeginTrans()
         cError := "No fue posible iniciar la transacción."
      ELSE
         lTransaccion := .T.

         aCargos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                       "SELECT id_fila, id_cliente, rfc_cliente, nombre_cliente, folio_factura, uuid, " + ;
                       "fecha_factura, dias_credito, id_vendedor, fecha_vencimiento, saldo_documento " + ;
                       "FROM mov_clientes_detalle " + ;
                       "WHERE id_empresa=? AND tipo_movimiento='CARGO' AND UPPER(TRIM(uuid))=? " + ;
                       "AND (estatus IS NULL OR estatus<>'CANCELADO') " + ;
                       "ORDER BY id_fila FOR UPDATE", ;
                       AppData:cIdCompany, cUUID ) )
         IF ! HB_ISARRAY( aCargos ) .OR. Len( aCargos ) != 1
            cError := "La factura no tiene un cargo activo único en Cuentas por Cobrar."
         ENDIF
      ENDIF

      IF Empty( cError )
         hCargo   := aCargos[ 1 ]
         nIdCargo := CxCNumNC( hCargo[ "id_fila" ] )
         cCliente := AllTrim( hb_ValToStr( hCargo[ "id_cliente" ] ) )
         cClave   := "REPPREV|" + cUUID + "|" + hb_NToS( nIdCargo )
         nSaldo   := Round( CxCNumNC( hCargo[ "saldo_documento" ] ), 2 )

         IF AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT id_fila FROM mov_clientes_detalle WHERE clave_movimiento=? LIMIT 1", cClave ) ) != NIL
            nSaldo := -1                       // ya existe: no se hace nada
         ENDIF
      ENDIF

      IF Empty( cError ) .AND. nSaldo > 0
         nAplicar    := Min( nImporte, nSaldo )
         nNuevoSaldo := Round( nSaldo - nAplicar, 2 )
         IF Abs( nNuevoSaldo ) < 0.01
            nNuevoSaldo := 0
         ENDIF
         cEstatus := IIF( nNuevoSaldo == 0, "LIQUIDADA", "PARCIAL" )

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
            "?, ?, ?, ?, ?, ?, ?, ?, NULL, ?, ?, 0, 0, 0, 0 )", ;
            cClave, ;
            AppData:cIdCompany, ;
            hCargo[ "id_cliente" ], ;
            hCargo[ "rfc_cliente" ], ;
            hCargo[ "nombre_cliente" ], ;
            hCargo[ "folio_factura" ], ;
            hCargo[ "uuid" ], ;
            hCargo[ "fecha_factura" ], ;
            "", ;
            hCargo[ "dias_credito" ], ;
            hCargo[ "id_vendedor" ], ;
            dFecha, ;
            "ABONO", ;
            "REP_PREVIO", ;
            "PAGOS PREVIOS CON REP", ;
            hCargo[ "fecha_vencimiento" ], ;
            0, ;
            nAplicar, ;
            nNuevoSaldo, ;
            nIdCargo, ;
            hCargo[ "uuid" ], ;
            nParcialidad, ;
            cEstatus )
         IF ! AppData:oMySQLMain:Execute( cSQL )
            cError := "No se pudo grabar el abono de pagos previos." + CRLF + AppData:oMySQLMain:cLastError
         ENDIF

         IF Empty( cError ) .AND. CxCExisteColumnaObservaciones()
            AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET observaciones=? WHERE clave_movimiento=?", ;
               TextoObservacionCxC( "Pagado con REP timbrados antes de agregar a CxC: " + cFolios ), cClave ) )
         ENDIF

         IF Empty( cError )
            cSQL := AppData:oMySQLMain:BuildSQLSt( ;
               "UPDATE mov_clientes_detalle SET saldo_documento=?, estatus=? " + ;
               "WHERE id_fila=? AND id_empresa=? AND tipo_movimiento='CARGO' " + ;
               "AND ABS(saldo_documento-?)<0.005", ;
               nNuevoSaldo, cEstatus, nIdCargo, AppData:cIdCompany, nSaldo )
            IF ! AppData:oMySQLMain:Execute( cSQL )
               cError := "No se pudo actualizar el saldo del cargo." + CRLF + AppData:oMySQLMain:cLastError
            ELSEIF AppData:oMySQLMain:nAffectedRows != 1
               cError := "El saldo del cargo cambió mientras se grababa el abono."
            ENDIF
         ENDIF
      ENDIF

      IF lTransaccion
         IF Empty( cError )
            IF ! AppData:oMySQLMain:CommitTrans()
               AppData:oMySQLMain:RollBackTrans()
               cError := "No fue posible confirmar la transacción."
            ENDIF
         ELSE
            AppData:oMySQLMain:RollBackTrans()
         ENDIF
         lTransaccion := .F.
      ENDIF

   CATCH oErr
      IF lTransaccion
         AppData:oMySQLMain:RollBackTrans()
      ENDIF
      cError := "Error: " + IIF( HB_ISOBJECT( oErr ), hb_ValToStr( oErr:Description ), "" )
   END TRY

   IF ! Empty( cError )
      RETURN .F.
   ENDIF

   IF ! Empty( cCliente )
      ActualizarMaestroCxC( cCliente )
   ENDIF
   CxCRefrescarPantallaAbierta()

   RETURN .T.

//------------------------------------------------------------------------------
// Saldo a favor que USO el pago nIdPago (pago creado con Aplicar saldo a favor),
// dentro de la transaccion de CancelarPagoCxC: cada aplicacion activa ligada a
// un abono del pago queda CANCELADO y su importe regresa al disponible del
// saldo (sin pasar del importe original), que vuelve a ACTIVO. Un saldo ya
// CANCELADO no se toca. Sin la tabla (paso 31) no hace nada.
//------------------------------------------------------------------------------
STATIC FUNCTION CxC_RegresarSaldoFavorAplicado( nIdPago, cError )

   LOCAL xCuenta, aAplic, hAplic, nImporte

   xCuenta := AppData:oMySQLMain:QueryValue( ;
      "SELECT COUNT(*) FROM information_schema.tables " + ;
      "WHERE table_schema = DATABASE() AND table_name = 'cxc_saldo_favor_aplicacion'" )
   IF Val( hb_ValToStr( xCuenta ) ) == 0
      RETURN .T.
   ENDIF

   aAplic := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT a.id_aplicacion, a.id_saldo, a.importe " + ;
      "FROM cxc_saldo_favor_aplicacion a " + ;
      "JOIN mov_clientes_detalle d ON d.id_empresa = a.id_empresa AND d.id_fila = a.id_abono " + ;
      "WHERE a.id_empresa = ? AND d.id_pago = ? AND a.estatus = 'ACTIVO' " + ;
      "FOR UPDATE", ;
      AppData:cIdCompany, nIdPago ) )
   IF ! HB_ISARRAY( aAplic )
      cError := "No fue posible revisar el saldo a favor que usó el pago " + hb_NToS( nIdPago ) + "."
      RETURN .F.
   ENDIF

   FOR EACH hAplic IN aAplic

      nImporte := Round( Val( hb_ValToStr( hAplic[ "importe" ] ) ), 2 )

      IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
            "UPDATE cxc_saldo_favor_aplicacion SET estatus = 'CANCELADO' " + ;
            "WHERE id_empresa = ? AND id_aplicacion = ? AND estatus = 'ACTIVO'", ;
            AppData:cIdCompany, hAplic[ "id_aplicacion" ] ) )
         cError := "No fue posible cancelar la aplicación del saldo a favor." + ;
                   CRLF + AppData:oMySQLMain:cLastError
         RETURN .F.
      ENDIF

      IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
            "UPDATE cxc_saldo_favor SET estatus = 'ACTIVO', " + ;
            "disponible = LEAST( importe, ROUND( disponible + ?, 2 ) ) " + ;
            "WHERE id_empresa = ? AND id_saldo = ? AND estatus <> 'CANCELADO'", ;
            nImporte, AppData:cIdCompany, hAplic[ "id_saldo" ] ) )
         cError := "No fue posible regresar el importe al saldo a favor " + ;
                   hb_ValToStr( hAplic[ "id_saldo" ] ) + "." + CRLF + AppData:oMySQLMain:cLastError
         RETURN .F.
      ENDIF

   NEXT

RETURN .T.

//------------------------------------------------------------------------------
// Saldo a favor (cxc_saldo_favor) que dejo el pago nIdPago, dentro de la
// transaccion de CancelarPagoCxC. Sin la tabla (paso 31) no hace nada.
//   - Sin aplicar (disponible = importe): pasa a CANCELADO con el motivo.
//   - Ya aplicado en parte o completo: la cancelacion administrativa regresa
//     .F. con cError; la fiscal (el REP ya se cancelo ante el SAT) no se
//     detiene: cancela lo disponible y deja la nota para revisarlo.
//------------------------------------------------------------------------------
STATIC FUNCTION CxC_CancelarSaldoFavorPago( nIdPago, cMotivo, lCancelacionFiscal, cError )

   LOCAL xCuenta, aSaldos, hSaldo, nImporte, nDisponible, cNota

   xCuenta := AppData:oMySQLMain:QueryValue( ;
      "SELECT COUNT(*) FROM information_schema.tables " + ;
      "WHERE table_schema = DATABASE() AND table_name = 'cxc_saldo_favor'" )
   IF Val( hb_ValToStr( xCuenta ) ) == 0
      RETURN .T.
   ENDIF

   aSaldos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_saldo, importe, disponible FROM cxc_saldo_favor " + ;
      "WHERE id_empresa = ? AND id_pago = ? AND estatus <> 'CANCELADO' FOR UPDATE", ;
      AppData:cIdCompany, nIdPago ) )
   IF ! HB_ISARRAY( aSaldos )
      cError := "No fue posible revisar el saldo a favor del pago " + hb_NToS( nIdPago ) + "."
      RETURN .F.
   ENDIF

   FOR EACH hSaldo IN aSaldos

      nImporte    := Val( hb_ValToStr( hSaldo[ "importe" ] ) )
      nDisponible := Val( hb_ValToStr( hSaldo[ "disponible" ] ) )
      cNota       := Left( hb_ValToStr( cMotivo ), 250 )

      IF Round( nImporte - nDisponible, 2 ) >= 0.01
         IF ! lCancelacionFiscal
            cError := "El pago dejó un saldo a favor de " + AllTrim( Transform( nImporte, "999,999,999.99" ) ) + ;
                      " y ya se aplicaron " + AllTrim( Transform( nImporte - nDisponible, "999,999,999.99" ) ) + ;
                      " a otras facturas." + CRLF + ;
                      "Primero cancele esas aplicaciones del saldo a favor y después el pago."
            RETURN .F.
         ENDIF
         cNota := Left( "YA TENIA APLICACIONES (REVISAR). " + cNota, 250 )
      ENDIF

      IF ! AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
            "UPDATE cxc_saldo_favor SET estatus = 'CANCELADO', disponible = 0, " + ;
            "cancelado_por = ?, fecha_cancelacion = NOW(), motivo_cancelacion = ? " + ;
            "WHERE id_empresa = ? AND id_saldo = ?", ;
            Left( GetEnv( "USERNAME" ), 30 ), cNota, ;
            AppData:cIdCompany, hSaldo[ "id_saldo" ] ) )
         cError := "No fue posible cancelar el saldo a favor del pago " + hb_NToS( nIdPago ) + "." + ;
                   CRLF + AppData:oMySQLMain:cLastError
         RETURN .F.
      ENDIF

   NEXT

RETURN .T.
