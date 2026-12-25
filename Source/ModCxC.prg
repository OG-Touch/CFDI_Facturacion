/*
 * Proyecto: CFDI_OREGANO4=
 * Fichero: ModCxC.prg
 * Descripción:
 * Autor:
 * Fecha: 20/10/2026
 */

#include "Xailer.ch"

CLASS TFormModCxC FROM TForm

   COMPONENT oFontBrw AS TFont

   COMPONENT oBV_Menu
   COMPONENT oSQLEmpresas
   COMPONENT oTF_Clientes
   COMPONENT oTFP_Browse
   COMPONENT oTFP_EstadoCuenta
   COMPONENT oTFP_CargosAbonos
   COMPONENT oTabsFolderPage1
   COMPONENT oBevel17
   COMPONENT oBevel18
   COMPONENT oBevel19
   COMPONENT oNE_RfcCliente
   COMPONENT oNE_NombreCliente
   COMPONENT oNE_ClaveCliente
   COMPONENT oBevel20
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oSQLMaestro
   COMPONENT oSQLDetalle
   COMPONENT oBrwMaestro
   COMPONENT oBrwDetalle
   COMPONENT oSH_Body
   COMPONENT oShape1
   COMPONENT oSH_Titulo
   COMPONENT oLabel4
   COMPONENT oShape2
   COMPONENT oShape6
   COMPONENT oBrwCatClientes
   COMPONENT oShape7
   COMPONENT oBV_PanelCentral
   COMPONENT oShape8
   COMPONENT oBevel21
   COMPONENT oLabel5
   COMPONENT oED_FechaDeCorte
   COMPONENT oLabel6
   COMPONENT oShape9
   COMPONENT oBevel22
   COMPONENT oBevel23
   COMPONENT oBevel24
   COMPONENT oLabel7
   COMPONENT oLabel8
   COMPONENT oLabel9
   COMPONENT oBevel25
   COMPONENT oBevel26
   COMPONENT oBevel27
   COMPONENT oLB_NombreCliente
   COMPONENT oShape10
   COMPONENT oBevel28
   COMPONENT oBevel29
   COMPONENT oLabel10
   COMPONENT oLabel11
   COMPONENT oLabel12
   COMPONENT oShape11
   COMPONENT oBevel30
   COMPONENT oLabel13
   COMPONENT oBevel31
   COMPONENT oBevel32
   COMPONENT oLabel14
   COMPONENT oED_FechaDesde
   COMPONENT oLabel15
   COMPONENT oED_FechaHasta
   COMPONENT oBevel33
   COMPONENT oBtnConsultar
   COMPONENT oBtnTodasLasConsultas
   COMPONENT oShape12
   COMPONENT oBrwEdoCuenta
   COMPONENT oBevel34
   COMPONENT oLabel16
   COMPONENT oShape13
   COMPONENT oShape14
   COMPONENT oShape15
   COMPONENT oShape16
   COMPONENT oShape17
   COMPONENT oLabel17
   COMPONENT oShape18
   COMPONENT oBevel35
   COMPONENT oLabel18
   COMPONENT oBtnVerDocto
   COMPONENT oBtnVerPago
   COMPONENT oShape19
   COMPONENT oLabel19
   COMPONENT oLB_ResumenSaldoActual
   COMPONENT oLabel21
   COMPONENT oLB_ResumenSaldoVencido
   COMPONENT oLB_PorVencer
   COMPONENT oLB_ResumenPorVencer
   COMPONENT oLabel25
   COMPONENT oLB_Documentos
   COMPONENT oED_NombreBuscar
   COMPONENT oBtnImprimirEC
   COMPONENT oBtnGenerarPDF
   COMPONENT oShape20
   COMPONENT oLabel26
   COMPONENT oLabel27
   COMPONENT oLB_TotSaldoAnterior
   COMPONENT oShape21
   COMPONENT oLabel29
   COMPONENT oLB_TotCargosPeriodo
   COMPONENT oShape22
   COMPONENT oLabel31
   COMPONENT oLB_TotAbonosPeriodo
   COMPONENT oShape23
   COMPONENT oLabel33
   COMPONENT oLB_TotSaldoAlCorte
   COMPONENT oMemDSEdoCuenta
   COMPONENT oBrwEdoCuentaColumn4
   COMPONENT oBrwEdoCuentaColumn1
   COMPONENT oBrwEdoCuentaColumn6
   COMPONENT oBrwEdoCuentaColumn2
   COMPONENT oShape24
   COMPONENT oLabel34
   COMPONENT oLB_AntVigente
   COMPONENT oShape25
   COMPONENT oLabel36
   COMPONENT oLB_Ant1a30
   COMPONENT oShape26
   COMPONENT oLabel38
   COMPONENT oLB_Ant31a60
   COMPONENT oShape27
   COMPONENT oLabel40
   COMPONENT oLB_Ant61a90
   COMPONENT oShape28
   COMPONENT oLabel42
   COMPONENT oLB_AntMas90
   COMPONENT oBtnRegresar
   COMPONENT oBtnAbonos
   COMPONENT oBtnMovimientos
   COMPONENT oBtnEdoCuenta
   COMPONENT oMemDSClientesEC
   COMPONENT oBtnCerrarEdoCta
   COMPONENT oTimerClientesEdoCta
   COMPONENT oTimerDetalle
   COMPONENT oLabel43
   COMPONENT oBtnPagosRecibidos
   COMPONENT oBtnComplementos
   COMPONENT oBtnCarteraGeneral
   COMPONENT oBtnAntiguedadSaldos
   COMPONENT BtnMovimientosPeriodo
   COMPONENT oMemDSCartera
   COMPONENT oMemDSAntiguedad
   COMPONENT oMemDSMovPeriodo
   COMPONENT oOreganoCard1
   COMPONENT oLabel44
   COMPONENT oED_BuscarClienteMaestro
   COMPONENT oBtnBuscar
   COMPONENT oBtnEnviarCorreo
   COMPONENT oBtnHistorial
   COMPONENT oShape29
   COMPONENT oBevel36
   COMPONENT oLabel45
   COMPONENT oBevel39
   COMPONENT oSharpCarteraTotal
   COMPONENT oLabel46
   COMPONENT oLB_CarteraTotal
   COMPONENT oSharpCarteraVencida
   COMPONENT oSharpCarteraVigente
   COMPONENT oSharpClientesAtraso
   COMPONENT oLabel50
   COMPONENT oLB_CarteraVencida
   COMPONENT oLabel48
   COMPONENT oLB_CarteraVigente
   COMPONENT oLabel52
   COMPONENT oLB_ClientesAtrasados
   COMPONENT oShape34
   COMPONENT oLabel53
   COMPONENT oSharpPorVencer
   COMPONENT oLabel54
   COMPONENT oLB_CarteraPorVencer
   COMPONENT oSharp01a30
   COMPONENT oLabel55
   COMPONENT oLB_Cartera1a30
   COMPONENT oSharp31a60
   COMPONENT oLabel56
   COMPONENT oLB_Cartera31a60
   COMPONENT oSharp61a90
   COMPONENT oLabel57
   COMPONENT oLB_Cartera61a90
   COMPONENT oSharpMas90
   COMPONENT oLabel58
   COMPONENT oLB_CarteraMas90

   // Estado de Cuenta - Totales
   DATA nECSaldoAnterior INIT 0
   DATA nECCargosPeriodo INIT 0
   DATA nECAbonosPeriodo INIT 0
   DATA nECSaldoCorte    INIT 0

   // Resumen de cartera
   DATA nECSaldoActual    INIT 0
   DATA nECSaldoVencido   INIT 0
   DATA nECPorVencer      INIT 0
   DATA nECDocumentos     INIT 0

   // Antigüedad de saldos
   DATA nECVigente        INIT 0
   DATA nEC1a30           INIT 0
   DATA nEC31a60          INIT 0
   DATA nEC61a90          INIT 0
   DATA nECMas90          INIT 0

   // Estado de Cuenta - Resumen

   // Estado de Cuenta - Antigüedad

   DATA cFiltroAntiguedad INIT "TODOS"
   DATA cFolioBuscado     INIT ""   // numero de folio buscado: CargarDetalleCxC se coloca en el

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormShow( oSender )
   METHOD WMHotKey( nWParam, nLParam )
   METHOD CargarDetalleCxC()
   METHOD RecargarTrasOperacion()
   METHOD BrwMaestroChange( oSender, lRowChanged )
   METHOD BrwMaestroDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect )
   METHOD BrwDetalleDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect )
   METHOD BrwEdoCuentaDrawCell( oSender, @cText, @nClrText, @nClrPane, lHighLite, hDC, aRect )
   METHOD AplicarPagoPrueba1()
   METHOD TF_ClientesChange( oSender, nIndex, nFromTab )
   METHOD CargarEstadoCuentaCxC()
   METHOD BtnConsultarClick( oSender )
   METHOD BtnTodasLasConsultasClick( oSender )
   METHOD CargarResumenClienteCxC()
   METHOD ED_FechaDeCorteChange( oSender )
   METHOD DocumentosAbiertosClick( oSender )
   METHOD BtnVerPagoClick( oSender )
   METHOD BtnVerDoctoClick( oSender )
   METHOD BtnImprimirECClick( oSender )
   METHOD ImprimirEstadoCuentaCxC()
   METHOD BtnRegresarClick( oSender )
   METHOD BtnAbonosaClick( oSender )
   METHOD BtnMovimientosClick( oSender )
   METHOD BtnEdoCuentaClick( oSender )
   METHOD BtnGenerarPDFClick( oSender )
   METHOD GenerarPDFEstadoCuentaCxC()
   METHOD BtnCerrarEdoCtaClick( oSender )
   METHOD BrwCatClientesChange( oSender, lRowChanged )
   METHOD TimerClientesEdoCtaTimer( oSender )
   METHOD CambiarClienteEstadoCuenta()
   METHOD TimerDetalleTimer( oSender )
   METHOD BtnCarteraGeneralClick( oSender )
   METHOD CargarCarteraGeneralCxC()
   METHOD ImprimirCarteraGeneralCxC()
   METHOD BtnAntiguedadSaldosClick( oSender )
   METHOD CargarAntiguedadSaldosCxC()
   METHOD ImprimirAntiguedadSaldosCxC()
   METHOD BtnMovimientosPeriodoClick( oSender )
   METHOD ImprimirMovimientosPeriodoCxC()
   METHOD CargarMovimientosPeriodoCxC()
   METHOD ED_NombreBuscarChange( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD BtnBuscarClick( oSender )
   METHOD BtnEnviarCorreoClick( oSender )
   METHOD MIPagosRecibidosClick( oSender )
   METHOD MIComplementosClick( oSender )
   METHOD ActualizarIndicadoresCxC()
   METHOD ActualizarAntiguedadCxC()
   METHOD AplicarFiltroAntiguedad( cFiltro )
   METHOD CargarMaestroCxC( cBuscar, lActualizarResumen, lSinMensajes )
   METHOD LB_CarteraVencidaClick( oSender )
   METHOD LB_CarteraVigenteClick( oSender )
   METHOD LB_ClientesAtrasadosClick( oSender )
   METHOD LB_CarteraTotalClick( oSender )
   METHOD LB_CarteraPorVencerClick( oSender )
   METHOD LB_Cartera1a30Click( oSender )
   METHOD LB_Cartera31a60Click( oSender )
   METHOD LB_Cartera61a90Click( oSender )
   METHOD LB_CarteraMas90Click( oSender )
   METHOD ResaltarFiltroCxC()

ENDCLASS

#include "ModCxC.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormModCxC

  Wait_On( "Abriendo Cuentas por Cobrar..", "Oregano CFDI" )

  WITH OBJECT ::oMemDSEdoCuenta
      WITH OBJECT :AddField( "ec_id_fila" )
            :cType:= "N"
            :nLen := 15
      END WITH
      WITH OBJECT :AddField( "ec_id_pago" )
            :cType:= "N"
            :nLen := 15
      END WITH
      WITH OBJECT :AddField( "ec_tipo_movimiento" )
            :cType:= "C"
            :nLen := 20
      END WITH
      WITH OBJECT :AddField( "ec_uuid" )
            :cType:= "C"
            :nLen := 50
      END WITH
      WITH OBJECT :AddField( "ec_fecha" )
            :cType:= "D"
            :nLen := 10
      END WITH
      WITH OBJECT :AddField( "ec_vencimiento" )
            :cType:= "D"
            :nLen := 10
      END WITH
      WITH OBJECT :AddField( "ec_documento" )
            :cType:= "C"
            :nLen := 20
      END WITH
      WITH OBJECT :AddField( "ec_concepto" )
            :cType:= "C"
            :nLen := 30
      END WITH
      WITH OBJECT :AddField( "ec_cargo" )
            :cType:= "N"
            :nLen := 15
      END WITH
      WITH OBJECT :AddField( "ec_abono" )
            :cType:= "N"
            :nLen := 15
      END WITH
      WITH OBJECT :AddField( "ec_saldo" )
            :cType:= "N"
            :nLen := 15
      END WITH
      WITH OBJECT :AddField( "ec_observaciones" )
            :cType:= "C"
            :nLen := 500
      END WITH
      :Open()
  END WITH

  WITH OBJECT ::oMemDSClientesEC
      WITH OBJECT :AddField( "cl_id_cliente" )
            :cType:= "C"
            :nLen := 20
      END WITH
      WITH OBJECT :AddField( "cl_rfc_cliente" )
            :cType:= "C"
            :nLen := 20
      END WITH
      WITH OBJECT :AddField( "cl_nombre" )
            :cType:= "C"
            :nLen := 50
      END WITH
      :Open()
  END WITH

  WITH OBJECT ::oMemDSCartera
      WITH OBJECT :AddField( "cg_id_cliente" )
            :cType:= "C"
            :nLen := 20
      END WITH
      WITH OBJECT :AddField( "cg_nombre" )
            :cType:= "C"
            :nLen := 120
      END WITH
      WITH OBJECT :AddField( "cg_ultimo_abono" )
            :cType:= "D"
            :nLen := 10
      END WITH
      WITH OBJECT :AddField( "cg_saldo" )
            :cType:= "N"
            :nLen := 15
      END WITH
      WITH OBJECT :AddField( "cg_vencido" )
            :cType:= "N"
            :nLen := 15
      END WITH
      WITH OBJECT :AddField( "cg_por_vencer" )
            :cType:= "N"
            :nLen := 15
      END WITH
      :Open()

  END WITH

   WITH OBJECT ::oMemDSMovPeriodo

      WITH OBJECT :AddField( "mp_fecha" )
         :cType := "D"
         :nLen  := 10
      END WITH

      WITH OBJECT :AddField( "mp_id_cliente" )
         :cType := "C"
         :nLen  := 20
      END WITH

      WITH OBJECT :AddField( "mp_nombre" )
         :cType := "C"
         :nLen  := 120
      END WITH

      WITH OBJECT :AddField( "mp_tipo" )
         :cType := "C"
         :nLen  := 10
      END WITH

      WITH OBJECT :AddField( "mp_documento" )
         :cType := "C"
         :nLen  := 30
      END WITH

      WITH OBJECT :AddField( "mp_concepto" )
         :cType := "C"
         :nLen  := 120
      END WITH

      WITH OBJECT :AddField( "mp_cargo" )
         :cType := "N"
         :nLen  := 15
      END WITH

      WITH OBJECT :AddField( "mp_abono" )
         :cType := "N"
         :nLen  := 15
      END WITH

      :Open()

   END WITH

  WITH OBJECT ::oSQLEmpresas
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END

   WITH OBJECT ::oMemDSAntiguedad

      WITH OBJECT :AddField( "as_id_cliente" )
         :cType := "C"
         :nLen  := 20
      END WITH

      WITH OBJECT :AddField( "as_nombre" )
         :cType := "C"
         :nLen  := 120
      END WITH

      WITH OBJECT :AddField( "as_vigente" )
         :cType := "N"
         :nLen  := 15
      END WITH

      WITH OBJECT :AddField( "as_1a30" )
         :cType := "N"
         :nLen  := 15
      END WITH

      WITH OBJECT :AddField( "as_31a60" )
         :cType := "N"
         :nLen  := 15
      END WITH

      WITH OBJECT :AddField( "as_61a90" )
         :cType := "N"
         :nLen  := 15
      END WITH

      WITH OBJECT :AddField( "as_mas90" )
         :cType := "N"
         :nLen  := 15
      END WITH

      WITH OBJECT :AddField( "as_saldo" )
         :cType := "N"
         :nLen  := 15
      END WITH

      :Open()

  END WITH

  // Inicializar filtro de cartera
  ::cFiltroAntiguedad := "TODOS"

  IF ! ::CargarMaestroCxC()
     Wait_Off()
     ::Close()
     RETURN NIL
  ENDIF

  // Resaltar el indicador Cartera Total
  ::ResaltarFiltroCxC()

  ::oFontBrw:= TFont():Create( "Consolas", 12, 0, 400 )

  ::oTFP_EstadoCuenta:lEnabled:= .F.
  ::oTF_Clientes:nIndex:= 1
  ::oBrwMaestro:SetFocus()

   // ---------------------------------------------------------------
   // Inicializar totales para impresión / PDF
   // ---------------------------------------------------------------
   ::nECSaldoAnterior := 0
   ::nECCargosPeriodo := 0
   ::nECAbonosPeriodo := 0
   ::nECSaldoCorte    := 0

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormModCxC

 CxC_RegHotKey( ::Handle )
 // Para que SIA la refresque si cambia CxC en segundo plano.
 CxCPantallaAbierta( Self )

 Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CargarMaestroCxC( cBuscar, lActualizarResumen, lSinMensajes ) CLASS TFormModCxC

   LOCAL cSQLQuery
   LOCAL cFolio := "", cEstatus
   LOCAL cTextoBuscar
   LOCAL cFiltro := ""
   LOCAL cFecha := ""
   LOCAL cCondicion := ""

   DEFAULT cBuscar TO ""
   DEFAULT lActualizarResumen TO .T.
   // lSinMensajes: recarga en segundo plano (RecargarTrasOperacion, al timbrar o
   // cancelar desde otra pantalla): sin los avisos de "Buscar folio/cliente",
   // que salian a media operacion (25-dic-2026, NC B00048125).
   DEFAULT lSinMensajes TO .F.

   cTextoBuscar := StrTran( AllTrim( cBuscar ), "'", "''" )

   // Folio (44247, B44247 o B00044247; MOEL 2026-12-14): clientes que tienen ese
   // documento, con cualquier serie y ceros, sin el filtro de antiguedad; el
   // detalle se coloca en el.
   cFolio := CxC_FolioBuscado( cBuscar )
   ::cFolioBuscado := cFolio
   IF ! Empty( cFolio )
      cTextoBuscar := ""
   ENDIF

   // ------------------------------------------------------------
   // Expresión de vencimiento de cada documento.
   // ------------------------------------------------------------
   cFecha := ;
      "COALESCE(D.fecha_vencimiento, " + ;
      "DATE_ADD(D.fecha_factura, " + ;
      "INTERVAL COALESCE(D.dias_credito,0) DAY))"

   // ------------------------------------------------------------
   // Filtro seleccionado desde los indicadores.
   // ------------------------------------------------------------
   DO CASE

      CASE ::cFiltroAntiguedad == "VENCIDA"
         cCondicion := cFecha + " < CURDATE()"

      CASE ::cFiltroAntiguedad == "VIGENTE"
         cCondicion := "(" + cFecha + " >= CURDATE() OR " + ;
                       cFecha + " IS NULL)"

      CASE ::cFiltroAntiguedad == "ATRASO"
         cCondicion := cFecha + " < CURDATE()"

      CASE ::cFiltroAntiguedad == "POR_VENCER"
         cCondicion := "(" + cFecha + " >= CURDATE() OR " + ;
                       cFecha + " IS NULL)"

      CASE ::cFiltroAntiguedad == "01_30"
         cCondicion := "DATEDIFF(CURDATE()," + cFecha + ;
                       ") BETWEEN 1 AND 30"

      CASE ::cFiltroAntiguedad == "31_60"
         cCondicion := "DATEDIFF(CURDATE()," + cFecha + ;
                       ") BETWEEN 31 AND 60"

      CASE ::cFiltroAntiguedad == "61_90"
         cCondicion := "DATEDIFF(CURDATE()," + cFecha + ;
                       ") BETWEEN 61 AND 90"

      CASE ::cFiltroAntiguedad == "MAS_90"
         cCondicion := "DATEDIFF(CURDATE()," + cFecha + ;
                       ") > 90"

   ENDCASE

   // ------------------------------------------------------------
   // Consulta Maestro original.
   // ------------------------------------------------------------
   cSQLQuery := ;
      "SELECT M.id_fila, M.id_empresa, M.id_cliente, " + ;
      "M.rfc_cliente, M.nombre_cliente, M.ultima_compra, " + ;
      "M.dias_credito, M.cargos, M.abonos, M.saldo_vencido, M.saldo, " + ;
      "V.primer_vencimiento, " + ;
      "COALESCE(V.importe_vencido,0) AS importe_vencido, " + ;
      "CASE WHEN V.primer_vencimiento < CURDATE() " + ;
      "THEN DATEDIFF(CURDATE(), V.primer_vencimiento) " + ;
      "ELSE 0 END AS dias_vencidos, " + ;
      "CASE WHEN V.primer_vencimiento IS NULL THEN 'SIN PENDIENTES' " + ;
      "WHEN V.primer_vencimiento < CURDATE() THEN 'VENCIDO' " + ;
      "WHEN V.primer_vencimiento = CURDATE() THEN 'VENCE HOY' " + ;
      "ELSE 'VIGENTE' END AS estado_vencimiento, " + ;
      "COALESCE(V.remisiones_pend,0) AS remisiones_pend " + ;
      "FROM mov_clientes_maestro M " + ;
      "LEFT JOIN ( " + ;
      "SELECT id_empresa, id_cliente, " + ;
      "MIN(COALESCE(fecha_vencimiento, " + ;
      "DATE_ADD(fecha_factura, " + ;
      "INTERVAL COALESCE(dias_credito,0) DAY))) " + ;
      "AS primer_vencimiento, " + ;
      "COALESCE(SUM(CASE WHEN COALESCE(fecha_vencimiento, " + ;
      "DATE_ADD(fecha_factura, " + ;
      "INTERVAL COALESCE(dias_credito,0) DAY)) < CURDATE() " + ;
      "THEN saldo_documento ELSE 0 END),0) AS importe_vencido, " + ;
      "SUM(CASE WHEN origen='REMISION' THEN 1 ELSE 0 END) AS remisiones_pend " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE tipo_movimiento='CARGO' " + ;
      "AND COALESCE(estatus,'') NOT IN ('CANCELADO','LIQUIDADO') " + ;
      "AND saldo_documento > 0 " + ;
      "GROUP BY id_empresa,id_cliente " + ;
      ") V ON BINARY M.id_empresa=BINARY V.id_empresa " + ;
      "AND BINARY M.id_cliente=BINARY V.id_cliente " + ;
      "WHERE M.id_empresa=? "

   // ------------------------------------------------------------
   // Búsqueda normal por cliente, RFC o razón social.
   // ------------------------------------------------------------
   IF ! Empty( cTextoBuscar )

      cSQLQuery += ;
         "AND (M.id_cliente LIKE '%" + cTextoBuscar + "%' " + ;
         "OR M.rfc_cliente LIKE '%" + cTextoBuscar + "%' " + ;
         "OR M.nombre_cliente LIKE '%" + cTextoBuscar + "%') "

   ENDIF

   IF ! Empty( cFolio )
      cSQLQuery += AppData:oMySQLMain:BuildSQLSt( ;
         "AND EXISTS ( SELECT 1 FROM mov_clientes_detalle D " + ;
         "WHERE BINARY D.id_empresa=BINARY M.id_empresa " + ;
         "AND BINARY D.id_cliente=BINARY M.id_cliente " + ;
         "AND D.tipo_movimiento='CARGO' AND D.folio_factura REGEXP ? ) ", ;
         CxC_FolioRegExp( cFolio ) )
      cCondicion := ""
   ENDIF

   // ------------------------------------------------------------
   // Filtro interactivo por antigüedad.
   // ------------------------------------------------------------
   IF ! Empty( cCondicion )

      cFiltro := ;
         "AND EXISTS ( " + ;
         "SELECT 1 FROM mov_clientes_detalle D " + ;
         "WHERE BINARY D.id_empresa=BINARY M.id_empresa " + ;
         "AND BINARY D.id_cliente=BINARY M.id_cliente " + ;
         "AND D.tipo_movimiento='CARGO' " + ;
         "AND COALESCE(D.estatus,'') " + ;
         "NOT IN ('CANCELADO','LIQUIDADO') " + ;
         "AND D.saldo_documento > 0 " + ;
         "AND " + cCondicion + ;
         ") "

      cSQLQuery += cFiltro

   ENDIF

   cSQLQuery += ;
      "ORDER BY CASE WHEN V.primer_vencimiento IS NULL " + ;
      "THEN 1 ELSE 0 END, " + ;
      "V.primer_vencimiento ASC, M.nombre_cliente ASC"

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      cSQLQuery, AppData:cIDCompany )

   // ------------------------------------------------------------
   // Abrir Browse Maestro.
   // ------------------------------------------------------------
   WITH OBJECT ::oSQLMaestro

      IF :lOpen
         :Close()
      ENDIF

      :oDataSource := AppData:oMySQLMain
      :cSelect := cSQLQuery
      :lOpen := .T.

      IF ! :lOpen

         AvisoGrande( ;
            "No es posible abrir el maestro de Cuentas por Cobrar", ;
            "Cuentas por Cobrar" )

         RETURN .F.

      ENDIF

   END WITH

   // ------------------------------------------------------------
   // Los indicadores siempre muestran la cartera completa.
   // ------------------------------------------------------------
   IF lActualizarResumen
      ::ActualizarIndicadoresCxC()
      ::ActualizarAntiguedadCxC()
   ENDIF

   IF ::oSQLMaestro:RecCount() > 0

      ::oSQLMaestro:GoTop()
      ::CargarDetalleCxC()

      // Folio buscado sin saldo: no esta en el detalle (solo documentos con saldo).
      IF ! lSinMensajes .AND. ! Empty( cFolio ) .AND. ! CxC_FolioCoincide( ::oSQLDetalle:folio_factura, cFolio )
         cEstatus := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT COALESCE(estatus,'') FROM mov_clientes_detalle " + ;
            "WHERE id_empresa=? AND tipo_movimiento='CARGO' AND folio_factura REGEXP ? " + ;
            "ORDER BY id_fila DESC LIMIT 1", AppData:cIDCompany, CxC_FolioRegExp( cFolio ) ) )
         InfoGrande( "El documento con folio " + cFolio + " de " + ;
                  AllTrim( hb_ValToStr( ::oSQLMaestro:nombre_cliente ) ) + ;
                  " no tiene saldo pendiente" + ;
                  IIF( HB_ISCHAR( cEstatus ) .AND. ! Empty( cEstatus ), " (" + AllTrim( cEstatus ) + ")", "" ) + "." + ;
                  CRLF + CRLF + "Aquí solo se ven los documentos con saldo; consúltelo en el " + ;
                  "estado de cuenta del cliente.", "Buscar folio" )
      ENDIF

   ELSE

      IF ::oSQLDetalle:lOpen
         ::oSQLDetalle:Close()
      ENDIF

      // No mostrar mensaje cuando el filtro no tiene resultados.
      IF lSinMensajes
         // recarga en segundo plano: sin avisos
      ELSEIF ! Empty( cFolio )

         InfoGrande( "No hay ninguna factura o remisión con el folio " + cFolio + ;
                  " en Cuentas por Cobrar." + CRLF + CRLF + ;
                  "Aquí solo están las facturas PPD y las remisiones a crédito.", ;
                  "Buscar folio" )

      ELSEIF ::cFiltroAntiguedad == "TODOS" .AND. ;
         ! Empty( cBuscar )

         InfoGrande( ;
            "No se encontraron clientes que coincidan con:" + ;
            CRLF + CRLF + cBuscar, ;
            "Buscar cliente" )

      ENDIF

   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD CargarDetalleCxC() CLASS TFormModCxC
   LOCAL cSQLQuery

   IF ::oSQLMaestro:RecCount() == 0
      RETURN .F.
   ENDIF
   cSQLQuery := "SELECT id_fila, clave_movimiento, folio_factura, uuid, " + ;
                "fecha_factura, COALESCE(fecha_vencimiento, " + ;
                "DATE_ADD(fecha_factura, INTERVAL COALESCE(dias_credito,0) DAY)) " + ;
                "AS fecha_vencimiento, importe_cargo, " + ;
                "(importe_cargo-saldo_documento) AS importe_abono, " + ;
                "saldo_documento, estatus, origen, " + ;
                "CASE WHEN origen='REMISION' THEN 'REMISION' ELSE 'FACTURA' END AS tipo_documento, " + ;
                "CASE WHEN COALESCE(fecha_vencimiento, " + ;
                "DATE_ADD(fecha_factura, INTERVAL COALESCE(dias_credito,0) DAY)) < CURDATE() " + ;
                "THEN DATEDIFF(CURDATE(), COALESCE(fecha_vencimiento, " + ;
                "DATE_ADD(fecha_factura, INTERVAL COALESCE(dias_credito,0) DAY))) " + ;
                "ELSE 0 END AS dias_vencidos, " + ;
                "CASE WHEN COALESCE(fecha_vencimiento, " + ;
                "DATE_ADD(fecha_factura, INTERVAL COALESCE(dias_credito,0) DAY)) IS NULL " + ;
                "THEN 'SIN FECHA' " + ;
                "WHEN COALESCE(fecha_vencimiento, " + ;
                "DATE_ADD(fecha_factura, INTERVAL COALESCE(dias_credito,0) DAY)) < CURDATE() " + ;
                "THEN 'VENCIDO' " + ;
                "WHEN COALESCE(fecha_vencimiento, " + ;
                "DATE_ADD(fecha_factura, INTERVAL COALESCE(dias_credito,0) DAY)) = CURDATE() " + ;
                "THEN 'VENCE HOY' " + ;
                "ELSE 'VIGENTE' END AS estado_vencimiento " + ;
                "FROM mov_clientes_detalle " + ;
                "WHERE id_empresa=? AND id_cliente=? " + ;
                "AND tipo_movimiento='CARGO' " + ;
                "AND COALESCE(estatus,'') NOT IN ('CANCELADO','LIQUIDADO') " + ;
                "AND saldo_documento>0 " + ;
                "ORDER BY fecha_vencimiento IS NULL, fecha_vencimiento, " + ;
                "fecha_factura, folio_factura"

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( cSQLQuery, ;
                  ::oSQLMaestro:id_empresa, ::oSQLMaestro:id_cliente )

   WITH OBJECT ::oSQLDetalle
      IF :lOpen
         :Close()
      ENDIF
      :oDataSource := AppData:oMySQLMain
      :cSelect := cSQLQuery
      :lOpen := .T.
      IF ! :lOpen
         AvisoGrande( "No es posible abrir los documentos pendientes del cliente", ;
                  "Cuentas por Cobrar" )
         RETURN .F.
      ENDIF
   END WITH

   // Folio buscado: el cursor queda en ese documento si tiene saldo.
   IF ! Empty( ::cFolioBuscado )
      ::oSQLDetalle:GoTop()
      DO WHILE ! ::oSQLDetalle:Eof() .AND. ;
               ! CxC_FolioCoincide( ::oSQLDetalle:folio_factura, ::cFolioBuscado )
         ::oSQLDetalle:Skip()
      ENDDO
      IF ::oSQLDetalle:Eof()
         ::oSQLDetalle:GoTop()
      ENDIF
   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD BrwMaestroChange( oSender, lRowChanged ) CLASS TFormModCxC

   IF ::oBrwMaestro:oDataSet:RecCount() == 1 .OR. lRowChanged
      ::oTimerDetalle:Enable()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
 METHOD BrwMaestroDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect ) CLASS TFormModCxC
    LOCAL cEstado := ""
    LOCAL nDias   := 0
    LOCAL lRemision, nRemisiones

    // Clientes con remisiones pendientes en CxC: clave y nombre en azul (MOEL).
    nRemisiones := ::oSQLMaestro:remisiones_pend
    IF ValType( nRemisiones ) == "C"
       nRemisiones := Val( nRemisiones )
    ENDIF
    lRemision := ( ValType( nRemisiones ) == "N" .AND. nRemisiones > 0 )

    ::oFontBrw:lBold := .F.
    SelectObject( hDC, ::oFontBrw:Handle )

    DO CASE

    CASE oCol:cHeader == "Cliente"
       IF lRemision
          nClrText := RGB( 0, 70, 190 )
       ENDIF

    CASE oCol:cHeader == "Nombre / Razón social"
       ::oFontBrw:lBold := .T.
       SelectObject( hDC, ::oFontBrw:Handle )
       IF lRemision
          nClrText := RGB( 0, 70, 190 )
       ENDIF

    CASE oCol:cHeader == "Saldo"
       ::oFontBrw:lBold := .T.
       SelectObject( hDC, ::oFontBrw:Handle )

    CASE oCol:cHeader == "Primer Vencimiento"
       IF ValType( xValue ) == "D"
          cValue := IIF( Empty( xValue ), "", DToC( xValue ) )
       ELSEIF ValType( xValue ) == "C"
          cValue := IIF( Upper( AllTrim( xValue ) ) == "NIL", "", xValue )
       ELSE
          cValue := ""
       ENDIF

    CASE oCol:cHeader == "Días vencidos"
       IF ValType( xValue ) == "N"
          nDias := xValue
       ENDIF

       IF nDias > 0
          nClrText := RGB( 190, 35, 35 )
          ::oFontBrw:lBold := .T.
          SelectObject( hDC, ::oFontBrw:Handle )
       ENDIF

    CASE oCol:cHeader == "Estado"
       cEstado := Upper( AllTrim( cValue ) )

       DO CASE
       CASE cEstado == "VENCIDO"
          nClrText := RGB( 190, 35, 35 )
       CASE cEstado == "VENCE HOY"
          nClrText := RGB( 190, 115, 0 )
       CASE cEstado == "VIGENTE"
          nClrText := RGB( 25, 125, 65 )
       CASE cEstado == "SIN PENDIENTES"
          nClrText := RGB( 120, 120, 120 )
       ENDCASE

       ::oFontBrw:lBold := .T.
       SelectObject( hDC, ::oFontBrw:Handle )

    ENDCASE

 RETURN Nil


 //------------------------------------------------------------------------------
 METHOD BrwDetalleDrawCell( oSender, oCol, nIndex, xValue, cValue, nImage, nClrText, nClrPane, nState, hDC, aRect ) CLASS TFormModCxC
    LOCAL cEstado := ""
    LOCAL nDias   := 0
    LOCAL lRemision

    // Cargo de una remision (no de una factura): fecha y folio en azul,
    // igual que el cliente con remisiones en la lista de arriba.
    lRemision := ( ValType( ::oSQLDetalle:origen ) == "C" .AND. Upper( AllTrim( ::oSQLDetalle:origen ) ) == "REMISION" )

    ::oFontBrw:lBold := .F.
    SelectObject( hDC, ::oFontBrw:Handle )

    DO CASE

    CASE oCol:cHeader == "Fecha" .OR. oCol:cHeader == "Tipo"
       IF lRemision
          nClrText := RGB( 0, 70, 190 )
       ENDIF

    CASE oCol:cHeader == "Folio"
       ::oFontBrw:lBold := .T.
       SelectObject( hDC, ::oFontBrw:Handle )
       IF lRemision
          nClrText := RGB( 0, 70, 190 )
       ENDIF

    CASE oCol:cHeader == "Saldo"
       ::oFontBrw:lBold := .T.
       SelectObject( hDC, ::oFontBrw:Handle )

    CASE oCol:cHeader == "Días vencidos"
       IF ValType( xValue ) == "N"
          nDias := xValue
       ENDIF

       IF nDias > 0
          nClrText := RGB( 190, 35, 35 )
          ::oFontBrw:lBold := .T.
          SelectObject( hDC, ::oFontBrw:Handle )
       ENDIF

    CASE oCol:cHeader == "Estado vencimiento"
       cEstado := Upper( AllTrim( cValue ) )

       DO CASE
       CASE cEstado == "VENCIDO"
          nClrText := RGB( 190, 35, 35 )
       CASE cEstado == "VENCE HOY"
          nClrText := RGB( 190, 115, 0 )
       CASE cEstado == "VIGENTE"
          nClrText := RGB( 25, 125, 65 )
       CASE cEstado == "SIN PENDIENTES"
          nClrText := RGB( 120, 120, 120 )
       ENDCASE

       ::oFontBrw:lBold := .T.
       SelectObject( hDC, ::oFontBrw:Handle )

    ENDCASE

 RETURN Nil

//------------------------------------------------------------------------------
METHOD AplicarPagoPrueba1() CLASS TFormModCxC

   LOCAL nIdPago := 1
   LOCAL aAplicaciones
   LOCAL aAplicacion
   LOCAL aCargo
   LOCAL hCargo
   LOCAL cFolio
   LOCAL nAplicar
   LOCAL nSaldoActual
   LOCAL nNuevoSaldo
   LOCAL nParcialidad
   LOCAL cNuevoEstatus
   LOCAL cClaveMovimiento
   LOCAL cSQL,cPasoError,cSQLQuery,cSQL1
   LOCAL nProcesadas := 0

   // ------------------------------------------------------------
   // SOLO PARA RECUPERAR EL PAGO DE PRUEBA id_pago = 1.
   //
   // Después de comprobar el resultado, este método se elimina.
   // ------------------------------------------------------------
   aAplicaciones := { ;
      { "00028578", 1789.47 }, ;
      { "00028580", 1392.44 }, ;
      { "00028579", 1818.09 }  ;
   }
   AppData:oMySQLMain:BeginTrans()

   BEGIN SEQUENCE

      FOR EACH aAplicacion IN aAplicaciones

         cFolio   := aAplicacion[ 1 ]
         nAplicar := aAplicacion[ 2 ]

         // -------------------------------------------------------
         // Recuperar el CARGO original
         // -------------------------------------------------------
         cSQLQuery:= "SELECT id_fila, id_cliente, rfc_cliente, nombre_cliente, " + ;
                     "folio_factura, uuid, fecha_factura, forma_pago, " + ;
                     "dias_credito, id_vendedor, fecha_vencimiento, " + ;
                     "saldo_documento " + ;
                     "FROM mov_clientes_detalle " + ;
                     "WHERE id_empresa = ? " + ;
                     "AND folio_factura = ? " + ;
                     "AND tipo_movimiento = 'CARGO'"

         cSQL1 := AppData:oMySQLMain:BuildSQLSt( cSQLQuery, AppData:cIDCompany, cFolio )

         aCargo := AppData:oMySQLMain:QueryArrayHash( cSQL1 )

         // Debemos encontrar exactamente un CARGO
         IF Len( aCargo ) != 1
            cPasoError := "No se encontró un único CARGO para la factura " + cFolio + ;
                          ". Registros encontrados: " + AllTrim( Str( Len( aCargo ) ) )
            BREAK
         ENDIF

         hCargo := aCargo[ 1 ]

         nSaldoActual := hCargo[ "saldo_documento" ]

         // -------------------------------------------------------
         // Validaciones defensivas
         // -------------------------------------------------------
         IF nAplicar <= 0
            cPasoError := "Importe inválido en factura " + cFolio
            BREAK
         ENDIF

         IF nAplicar > nSaldoActual
            cPasoError := "El importe supera el saldo de la factura " + cFolio
            BREAK
         ENDIF

         // -------------------------------------------------------
         // Calcular nuevo saldo
         // -------------------------------------------------------
         nNuevoSaldo := nSaldoActual - nAplicar

         IF Abs( nNuevoSaldo ) < 0.01
            nNuevoSaldo := 0
         ENDIF

         IF nNuevoSaldo == 0
            cNuevoEstatus := "LIQUIDADA"
         ELSE
            cNuevoEstatus := "PARCIAL"
         ENDIF

         // -------------------------------------------------------
         // Calcular número de parcialidad
         // -------------------------------------------------------
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT COALESCE(MAX(num_parcialidad),0) + 1 " + ;
            "FROM mov_clientes_detalle " + ;
            "WHERE id_empresa = ? " + ;
            "AND uuid = ? " + ;
            "AND tipo_movimiento = 'ABONO' " + ;
            "AND COALESCE(estatus,'') <> 'CANCELADO'", ;
            { ;
               AppData:cIDCompany, ;
               hCargo[ "uuid" ] ;
            } )

         nParcialidad := AppData:oMySQLMain:QueryValue( cSQL )

         IF nParcialidad == NIL .OR. nParcialidad <= 0
            cPasoError := "No se pudo calcular la parcialidad de la factura " + cFolio
            BREAK
         ENDIF

         // -------------------------------------------------------
         // Clave única del movimiento
         // -------------------------------------------------------
         cClaveMovimiento := ;
            "ABONO|" + AllTrim( Str( nIdPago ) ) + "|" + ;
            hCargo[ "uuid" ]

         // -------------------------------------------------------
         // Insertar movimiento ABONO
         // -------------------------------------------------------
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "INSERT INTO mov_clientes_detalle " + ;
            "( clave_movimiento, id_empresa, id_cliente, " + ;
            "rfc_cliente, nombre_cliente, folio_factura, uuid, " + ;
            "fecha_factura, forma_pago, dias_credito, id_vendedor, " + ;
            "fecha_movimiento, tipo_movimiento, origen, concepto, " + ;
            "fecha_vencimiento, importe_cargo, importe_abono, " + ;
            "saldo_documento, id_pago, num_parcialidad, estatus, " + ;
            "subtotal, descuento, iva, total ) " + ;
            "VALUES ( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, " + ;
            "?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ? )", ;
            { ;
               cClaveMovimiento, ;
               AppData:cIDCompany, ;
               hCargo[ "id_cliente" ], ;
               hCargo[ "rfc_cliente" ], ;
               hCargo[ "nombre_cliente" ], ;
               hCargo[ "folio_factura" ], ;
               hCargo[ "uuid" ], ;
               hCargo[ "fecha_factura" ], ;
               "03", ;                              // pago id_pago=1
               hCargo[ "dias_credito" ], ;
               hCargo[ "id_vendedor" ], ;
               Date(), ;                            // prueba 21/10/2026
               "ABONO", ;
               "PAGO", ;
               "ABONO A FACTURA " + hCargo[ "folio_factura" ], ;
               hCargo[ "fecha_vencimiento" ], ;
               0, ;
               nAplicar, ;
               nNuevoSaldo, ;
               nIdPago, ;
               nParcialidad, ;
               cNuevoEstatus, ;
               0, ;
               0, ;
               0, ;
               0 ;
            } )

         IF ! AppData:oMySQLMain:Execute( cSQL )
            cPasoError := "Falló INSERT ABONO de la factura " + cFolio + CRLF + AppData:oMySQLMain:cLastError
            BREAK
         ENDIF

         // -------------------------------------------------------
         // Actualizar CARGO original
         // -------------------------------------------------------
         cSQL := AppData:oMySQLMain:BuildSQLSt( ;
            "UPDATE mov_clientes_detalle SET " + ;
            "saldo_documento = ?, " + ;
            "estatus = ? " + ;
            "WHERE id_fila = ? " + ;
            "AND id_empresa = ? " + ;
            "AND tipo_movimiento = 'CARGO'", ;
            { ;
               nNuevoSaldo, ;
               cNuevoEstatus, ;
               hCargo[ "id_fila" ], ;
               AppData:cIDCompany ;
            } )

         IF ! AppData:oMySQLMain:Execute( cSQL )
            cPasoError := "Falló UPDATE del CARGO de la factura " + cFolio + CRLF + AppData:oMySQLMain:cLastError
            BREAK
         ENDIF

         // El UPDATE tuvo que modificar exactamente el CARGO
         IF AppData:oMySQLMain:nAffectedRows != 1
            cPasoError := "El UPDATE de la factura " + cFolio + " modificó " + ;
                 AllTrim( Str( AppData:oMySQLMain:nAffectedRows ) ) + ;
                 " registros."
            BREAK
         ENDIF

         nProcesadas++

      NEXT

      // ---------------------------------------------------------
      // Para ESTA prueba sabemos que tienen que ser exactamente 3.
      // Si procesó 0, 1 o 2 hacemos ROLLBACK de todo.
      // ---------------------------------------------------------
      IF nProcesadas != Len( aAplicaciones )
         BREAK
      ENDIF

      AppData:oMySQLMain:CommitTrans()

   RECOVER

      AppData:oMySQLMain:RollBackTrans()
      MsgStop(cSQL1)
      MsgStop( ;
      "No fue posible aplicar completamente el pago de prueba." + CRLF + CRLF + ;
      "Factura: " + cFolio + CRLF + ;
      "Aplicaciones procesadas: " + AllTrim( Str( nProcesadas ) ) + CRLF + ;
      "Motivo: " + cPasoError + CRLF + CRLF + ;
      "Se revirtieron todos los cambios.", ;
      "Prueba CxC" )

      RETURN .F.

   END SEQUENCE

   MsgInfo( ;
      "Pago de prueba aplicado correctamente." + CRLF + ;
      "Aplicaciones realizadas: " + ;
      AllTrim( Str( nProcesadas ) ), ;
      "Prueba CxC" )

RETURN .T.

//------------------------------------------------------------------------------
METHOD TF_ClientesChange( oSender, nIndex, nFromTab ) CLASS TFormModCxC

   IF ::oTF_Clientes:nIndex!=2
      ::oTFP_EstadoCuenta:lEnabled:= .F.
      ::oTimerClientesEdoCta:Stop()
      ::oTimerDetalle:Enable()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CargarEstadoCuentaCxC( dDesde, dHasta ) CLASS TFormModCxC

   LOCAL cSQL
   LOCAL aMovimientos
   LOCAL hMov

   LOCAL dFecha

   LOCAL nCargo          := 0
   LOCAL nAbono          := 0
   LOCAL nSaldo          := 0
   LOCAL nCargosPeriodo  := 0
   LOCAL nAbonosPeriodo  := 0

   LOCAL lFiltrar        := ValType( dDesde ) == "D" .AND. ;
                            ValType( dHasta ) == "D"


   // -------------------------------------------------------------------------
   // ESTADO DE CUENTA
   //
   // A partir de ahora muestra únicamente documentos pendientes de pago.
   //
   // No mostramos los ABONOS como movimientos independientes.
   // El importe abonado de cada documento se obtiene de:
   //
   //    importe_cargo - saldo_documento
   //
   // -------------------------------------------------------------------------
   cSQL := ;
      "SELECT " + ;
      "id_fila, id_pago, tipo_movimiento, uuid, " + ;
      "fecha_factura AS fecha,fecha_vencimiento, " + ;
      "folio_factura, concepto, " + ;
      "importe_cargo, saldo_documento, observaciones " + ;
      "FROM mov_clientes_detalle " + ;
      "WHERE id_empresa = ? " + ;
      "AND id_cliente = ? " + ;
      "AND tipo_movimiento = 'CARGO' " + ;
      "AND saldo_documento > 0 " + ;
      "AND COALESCE(estatus,'') <> 'CANCELADO' "


   // -------------------------------------------------------------------------
   // Si estamos consultando un período, sólo mostramos documentos cuya
   // fecha de factura no sea posterior a la fecha Hasta.
   // -------------------------------------------------------------------------
   IF lFiltrar
      cSQL += "AND fecha_factura <= ? "
   ENDIF


   cSQL += "ORDER BY fecha_factura, id_fila"


   // -------------------------------------------------------------------------
   // Preparar consulta
   // -------------------------------------------------------------------------
   IF lFiltrar

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         cSQL, ;
         AppData:cIdCompany, ;
         ::oNE_ClaveCliente:Value, ;
         dHasta )

   ELSE

      cSQL := AppData:oMySQLMain:BuildSQLSt( ;
         cSQL, ;
         AppData:cIdCompany, ;
         ::oNE_ClaveCliente:Value )

   ENDIF


   aMovimientos := AppData:oMySQLMain:QueryArrayHash( cSQL )


   // -------------------------------------------------------------------------
   // Limpiar dataset
   // -------------------------------------------------------------------------
   ::oMemDSEdoCuenta:Zap()


   // -------------------------------------------------------------------------
   // Recorrer únicamente documentos pendientes
   // -------------------------------------------------------------------------
   FOR EACH hMov IN aMovimientos

      dFecha := hMov[ "fecha" ]

      nCargo := HB_HGetDef( hMov, "importe_cargo", 0 )

      nSaldo := HB_HGetDef( hMov, "saldo_documento", 0 )

      // ----------------------------------------------------------------------
      // Lo abonado al documento es la diferencia entre el importe original
      // y su saldo pendiente actual.
      // ----------------------------------------------------------------------
      nAbono := nCargo - nSaldo

      IF Abs( nAbono ) < 0.01
         nAbono := 0
      ENDIF


      // ----------------------------------------------------------------------
      // Si existe filtro de período, no mostrar documentos anteriores
      // a la fecha Desde.
      // ----------------------------------------------------------------------
      IF lFiltrar .AND. dFecha < dDesde
         LOOP
      ENDIF


      // ----------------------------------------------------------------------
      // Totales de los documentos mostrados
      // ----------------------------------------------------------------------
      nCargosPeriodo := nCargosPeriodo + nCargo
      nAbonosPeriodo := nAbonosPeriodo + nAbono


      // ----------------------------------------------------------------------
      // Agregar documento pendiente al TMemDataSet
      // ----------------------------------------------------------------------
      WITH OBJECT ::oMemDSEdoCuenta

         :AddNew()

         :ec_id_fila         := hMov[ "id_fila" ]
         :ec_id_pago         := hMov[ "id_pago" ]
         :ec_tipo_movimiento := hMov[ "tipo_movimiento" ]
         :ec_uuid            := hMov[ "uuid" ]
         :ec_fecha           := dFecha
         :ec_vencimiento     := hMov[ "fecha_vencimiento" ]
         :ec_documento       := hMov[ "folio_factura" ]
         :ec_concepto        := hMov[ "concepto" ]
         :ec_cargo           := nCargo
         :ec_abono           := nAbono
         :ec_saldo           := nSaldo
         :ec_observaciones   := IIF( ValType( hMov[ "observaciones" ] ) == "C", hMov[ "observaciones" ], "" )

         :Update()

      END

   NEXT


   // -------------------------------------------------------------------------
   // El saldo del Estado de Cuenta es ahora la suma de los saldos pendientes.
   // -------------------------------------------------------------------------
   nSaldo := nCargosPeriodo - nAbonosPeriodo

   IF Abs( nSaldo ) < 0.01
      nSaldo := 0
   ENDIF


   // -------------------------------------------------------------------------
   // Ya no manejamos saldo anterior como historial de movimientos.
   // El Estado de Cuenta representa exclusivamente la cartera pendiente
   // dentro del período seleccionado.
   // -------------------------------------------------------------------------
   ::nECSaldoAnterior := 0
   ::nECCargosPeriodo := nCargosPeriodo
   ::nECAbonosPeriodo := nAbonosPeriodo
   ::nECSaldoCorte    := nSaldo


   IF ::oMemDSEdoCuenta:RecCount() > 0
      ::oMemDSEdoCuenta:GoTop()
   ENDIF


   // -------------------------------------------------------------------------
   // Totales
   // -------------------------------------------------------------------------
   ::oLB_TotSaldoAnterior:cText := ;
      Transform( 0, "9,999,999,999.99" )

   ::oLB_TotCargosPeriodo:cText := ;
      Transform( nCargosPeriodo, "9,999,999,999.99" )

   ::oLB_TotAbonosPeriodo:cText := ;
      Transform( nAbonosPeriodo, "9,999,999,999.99" )

   ::oLB_TotSaldoAlCorte:cText := ;
      Transform( nSaldo, "9,999,999,999.99" )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnConsultarClick( oSender ) CLASS TFormModCxC

   LOCAL dDesde := ::oED_FechaDesde:Value
   LOCAL dHasta := ::oED_FechaHasta:Value

   IF Empty( dDesde ) .OR. Empty( dHasta )
      InfoGrande( "Indique las fechas Desde y Hasta." )
      RETURN Nil
   ENDIF

   IF dDesde > dHasta
      InfoGrande( "La fecha Desde no puede ser mayor que la fecha Hasta." )
      RETURN Nil
   ENDIF

   ::CargarEstadoCuentaCxC( dDesde, dHasta )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnTodasLasConsultasClick( oSender ) CLASS TFormModCxC

   ::oED_FechaDesde:Value := CToD( "" )
   ::oED_FechaHasta:Value := CToD( "" )

   ::CargarEstadoCuentaCxC()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CargarResumenClienteCxC( dFechaCorte ) CLASS TFormModCxC

   LOCAL cSQL
   LOCAL aResumen
   LOCAL hResumen

   LOCAL nSaldoActual        := 0
   LOCAL nSaldoVencido       := 0
   LOCAL nPorVencer          := 0
   LOCAL nDocumentosAbiertos := 0

   LOCAL nAntVigente := 0
   LOCAL nAnt1a30    := 0
   LOCAL nAnt31a60   := 0
   LOCAL nAnt61a90   := 0
   LOCAL nAntMas90   := 0

   // ---------------------------------------------------------------
   // Inicializar resumen para impresión / PDF
   // ---------------------------------------------------------------
   ::nECSaldoActual   := 0
   ::nECSaldoVencido  := 0
   ::nECPorVencer     := 0
   ::nECDocumentos    := 0

   ::nECVigente       := 0
   ::nEC1a30          := 0
   ::nEC31a60         := 0
   ::nEC61a90         := 0
   ::nECMas90         := 0

   IF ValType( dFechaCorte ) != "D" .OR. Empty( dFechaCorte )
      dFechaCorte := Date()
   ENDIF

   cSQL := ;
      "SELECT " + ;
      "COALESCE(SUM(x.saldo_corte),0) AS saldo_actual, " + ;
      "COALESCE(SUM(CASE " + ;
      "   WHEN x.fecha_vencimiento < ? " + ;
      "   THEN x.saldo_corte ELSE 0 END),0) AS saldo_vencido, " + ;
      "COALESCE(SUM(CASE " + ;
      "   WHEN x.fecha_vencimiento >= ? " + ;
      "   THEN x.saldo_corte ELSE 0 END),0) AS por_vencer, " + ;
      "COUNT(*) AS documentos_abiertos, " + ;
      "COALESCE(SUM(CASE " + ;
      "   WHEN x.fecha_vencimiento >= ? " + ;
      "   THEN x.saldo_corte ELSE 0 END),0) AS ant_vigente, " + ;
      "COALESCE(SUM(CASE " + ;
      "   WHEN DATEDIFF( ?, x.fecha_vencimiento ) BETWEEN 1 AND 30 " + ;
      "   THEN x.saldo_corte ELSE 0 END),0) AS ant_1_30, " + ;
      "COALESCE(SUM(CASE " + ;
      "   WHEN DATEDIFF( ?, x.fecha_vencimiento ) BETWEEN 31 AND 60 " + ;
      "   THEN x.saldo_corte ELSE 0 END),0) AS ant_31_60, " + ;
      "COALESCE(SUM(CASE " + ;
      "   WHEN DATEDIFF( ?, x.fecha_vencimiento ) BETWEEN 61 AND 90 " + ;
      "   THEN x.saldo_corte ELSE 0 END),0) AS ant_61_90, " + ;
      "COALESCE(SUM(CASE " + ;
      "   WHEN DATEDIFF( ?, x.fecha_vencimiento ) > 90 " + ;
      "   THEN x.saldo_corte ELSE 0 END),0) AS ant_mas_90 " + ;
      "FROM ( " + ;
      "   SELECT c.id_fila, c.uuid, c.fecha_factura, " + ;
      "          c.fecha_vencimiento, " + ;
      "          c.importe_cargo - COALESCE(SUM(a.importe_abono),0) AS saldo_corte " + ;
      "   FROM mov_clientes_detalle c " + ;
      "   LEFT JOIN mov_clientes_detalle a " + ;
      "      ON a.id_empresa = c.id_empresa " + ;
      "     AND a.id_fila_relacionada = c.id_fila " + ;
      "     AND a.tipo_movimiento = 'ABONO' " + ;
      "     AND COALESCE(a.estatus,'') <> 'CANCELADO' " + ;
      "     AND a.fecha_movimiento <= ? " + ;
      "   WHERE c.id_empresa = ? " + ;
      "     AND c.id_cliente = ? " + ;
      "     AND c.tipo_movimiento = 'CARGO' " + ;
      "     AND COALESCE(c.estatus,'') <> 'CANCELADO' " + ;
      "     AND c.fecha_factura <= ? " + ;
      "   GROUP BY c.id_fila, c.uuid, c.fecha_factura, " + ;
      "            c.fecha_vencimiento, c.importe_cargo " + ;
      "   HAVING saldo_corte > 0 " + ;
      ") x"

   cSQL := AppData:oMySQLMain:BuildSQLSt( cSQL, ;
                                          dFechaCorte, ; // vencido
                                          dFechaCorte, ; // por vencer
                                          dFechaCorte, ; // vigente
                                          dFechaCorte, ; // 1-30
                                          dFechaCorte, ; // 31-60
                                          dFechaCorte, ; // 61-90
                                          dFechaCorte, ; // +90
                                          dFechaCorte, ; // abonos hasta corte
                                          AppData:cIdCompany, ;
                                          ::oNE_ClaveCliente:Value, ;
                                          dFechaCorte )  // cargos hasta corte

   aResumen := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF Len( aResumen ) > 0

      hResumen := aResumen[ 1 ]

      nSaldoActual        := HB_HGetDef( hResumen, "saldo_actual", 0 )
      nSaldoVencido       := HB_HGetDef( hResumen, "saldo_vencido", 0 )
      nPorVencer          := HB_HGetDef( hResumen, "por_vencer", 0 )
      nDocumentosAbiertos := HB_HGetDef( hResumen, "documentos_abiertos", 0 )

      nAntVigente := HB_HGetDef( hResumen, "ant_vigente", 0 )
      nAnt1a30    := HB_HGetDef( hResumen, "ant_1_30", 0 )
      nAnt31a60   := HB_HGetDef( hResumen, "ant_31_60", 0 )
      nAnt61a90   := HB_HGetDef( hResumen, "ant_61_90", 0 )
      nAntMas90   := HB_HGetDef( hResumen, "ant_mas_90", 0 )

   ENDIF

   // ---------------------------------------------------------------
   // Guardar resumen para impresión / PDF
   // ---------------------------------------------------------------
   ::nECSaldoActual   := nSaldoActual
   ::nECSaldoVencido  := nSaldoVencido
   ::nECPorVencer     := nPorVencer
   ::nECDocumentos    := nDocumentosAbiertos

   ::nECVigente       := nAntVigente
   ::nEC1a30          := nAnt1a30
   ::nEC31a60         := nAnt31a60
   ::nEC61a90         := nAnt61a90
   ::nECMas90         := nAntMas90

   ::oLB_ResumenSaldoActual:cText := ;
      Transform( nSaldoActual, "9,999,999,999.99" )

   ::oLB_ResumenSaldoVencido:cText := ;
      Transform( nSaldoVencido, "9,999,999,999.99" )

   ::oLB_ResumenPorVencer:cText := ;
      Transform( nPorVencer, "9,999,999,999.99" )

   ::oLB_Documentos:cText := ;
      AllTrim( Str( nDocumentosAbiertos ) )

   ::oLB_AntVigente:cText := ;
      Transform( nAntVigente, "9,999,999,999.99" )

   ::oLB_Ant1a30:cText := ;
      Transform( nAnt1a30, "9,999,999,999.99" )

   ::oLB_Ant31a60:cText := ;
      Transform( nAnt31a60, "9,999,999,999.99" )

   ::oLB_Ant61a90:cText := ;
      Transform( nAnt61a90, "9,999,999,999.99" )

   ::oLB_AntMas90:cText := ;
      Transform( nAntMas90, "9,999,999,999.99" )

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaDeCorteChange( oSender ) CLASS TFormModCxC
   LOCAL dFechaCorte := ::oED_FechaDeCorte:Value

   IF ValType( dFechaCorte ) != "D" .OR. Empty( dFechaCorte )
      RETURN Nil
   ENDIF

   ::CargarResumenClienteCxC( dFechaCorte )

RETURN Nil

//------------------------------------------------------------------------------
METHOD DocumentosAbiertosClick( oSender ) CLASS TFormModCxC

   LOCAL dFechaCorte := ::oED_FechaDeCorte:Value

   IF ValType( dFechaCorte ) != "D" .OR. Empty( dFechaCorte )
      RETURN Nil
   ENDIF

   WITH OBJECT TFormDoctosAbiertos()
      :dFechaCorte := dFechaCorte
      :cIdCliente  := ::oNE_ClaveCliente:Value
      :New( Self )
      :ShowModal()
   END
   ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVerPagoClick( oSender ) CLASS TFormModCxC
   LOCAL nIdPago

   IF ! ::oMemDSEdoCuenta:lOpen .OR. ::oMemDSEdoCuenta:Eof()
      InfoGrande( "No hay ningún movimiento seleccionado." )
      RETURN Nil
   ENDIF

   // Solamente los movimientos ABONO tienen un pago asociado
   IF ::oMemDSEdoCuenta:ec_tipo_movimiento != "ABONO"
      InfoGrande( "El movimiento seleccionado corresponde a una factura." )
      RETURN Nil
   ENDIF

   nIdPago := ::oMemDSEdoCuenta:ec_id_pago

   IF Empty( nIdPago )
      InfoGrande( "El movimiento seleccionado no tiene un pago asociado." )
      RETURN Nil
   ENDIF

   WITH OBJECT TFormDetallePagoCxC()
      :nIdPago := nIdPago
      :New( Self )
      :ShowModal()
   END
   ::SetFocus(.T.)

   // El detalle puede haber cancelado el pago o su complemento: refrescar saldos.
   ::RecargarTrasOperacion()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnVerDoctoClick( oSender ) CLASS TFormModCxC
   LOCAL cUUID

   IF ! ::oMemDSEdoCuenta:lOpen .OR. ;
      ::oMemDSEdoCuenta:Eof()

      InfoGrande( "No hay ningún movimiento seleccionado." )
      RETURN NIL

   ENDIF

   cUUID := ::oMemDSEdoCuenta:ec_uuid

   IF cUUID == NIL .OR. Empty( AllTrim( cUUID ) )

      InfoGrande( ;
         "El movimiento seleccionado no tiene un documento fiscal asociado." )

      RETURN NIL

   ENDIF

   VerFacturaPDFCxC( cUUID, Self )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnImprimirECClick( oSender ) CLASS TFormModCxC

   ::ImprimirEstadoCuentaCxC(.F.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ImprimirEstadoCuentaCxC( lGenerarPDF ) CLASS TFormModCxC

   LOCAL oFR
   LOCAL oSQLEmpresas
   LOCAL cSQL
   LOCAL cClaveCliente
   LOCAL cPeriodo
   LOCAL cFechaCorte
   LOCAL cArchivoPDF := ""
   LOCAL hImgLogo

   IF lGenerarPDF == NIL
      lGenerarPDF := .F.
   ENDIF

   cClaveCliente := AllTrim( ::oNE_ClaveCliente:Value )
   cFechaCorte    := DToC( ::oED_FechaDeCorte:Value )

   IF ValType( ::oED_FechaDesde:Value ) == "D" .AND. ;
      ValType( ::oED_FechaHasta:Value ) == "D" .AND. ;
      ! Empty( ::oED_FechaDesde:Value ) .AND. ;
      ! Empty( ::oED_FechaHasta:Value )

      cPeriodo := DToC( ::oED_FechaDesde:Value ) + " al " + ;
                  DToC( ::oED_FechaHasta:Value )
   ELSE
      cPeriodo := "Todos los documentos pendientes"
   ENDIF

   // ---------------------------------------------------------------
   // Validaciones
   // ---------------------------------------------------------------
   IF Empty( ::oNE_ClaveCliente:Value )
      InfoGrande( "Seleccione un cliente." )
      RETURN ""
   ENDIF

   IF ! ::oMemDSEdoCuenta:lOpen .OR. ;
      ::oMemDSEdoCuenta:RecCount() == 0

      InfoGrande( "No hay movimientos para imprimir." )
      RETURN ""
   ENDIF

   // ---------------------------------------------------------------
   // Empresa
   // ---------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_empresas WHERE id_empresa = ?", ;
      AppData:cIdCompany )

   oSQLEmpresas := AppData:oMySQLMain:Query( cSQL )

   oSQLEmpresas:nCursorLocation := adUseClient
   oSQLEmpresas:nCursorType     := adOpenDynamic
   oSQLEmpresas:nLockType       := adLockOptimistic
   oSQLEmpresas:Open()

   IF ! oSQLEmpresas:lOpen .OR. oSQLEmpresas:Eof()
      AvisoGrande( "No fue posible consultar los datos de la empresa." )
      RETURN ""
   ENDIF

   oSQLEmpresas:GoTop()

   // ---------------------------------------------------------------
   // FastReport
   // ---------------------------------------------------------------
   oFR := frReportManager():New()

   SetXailerDS( oFR, "empresas", oSQLEmpresas )
   SetXailerDS( oFR, "estado_cuenta", ::oMemDSEdoCuenta )

   oFR:LoadFromFile( ;
      Application:cDirectory + "Reportes\EstadoCuenta-CxC.fr3" )

   oFR:AddVariable( "CARTA", "cClaveCliente", ;
                    ("'" + cClaveCliente + "'") )

   oFR:AddVariable( "CARTA", "cNombreCliente", ;
                    ("'" + AllTrim( ::oLB_NombreCliente:cText ) + "'") )

   oFR:AddVariable( "CARTA", "cRFCCliente", ;
                    ("'" + AllTrim( ::oNE_RfcCliente:Value ) + "'") )

   oFR:AddVariable( "CARTA", "cPeriodo", ;
                    ("'" + cPeriodo + "'") )

   oFR:AddVariable( "CARTA", "cFechaCorte", ;
                    ("'" + cFechaCorte + "'") )

   // Logotipo general de la empresa emisora.
   hImgLogo := Application:cDirectory + "Bitmaps\logo.jpg"
   oFR:AddVariable( "CARTA", "hImgLogo", ( "'" + hImgLogo + "'" ) )

   // ---------------------------------------------------------------
   // Totales del Estado de Cuenta
   // ---------------------------------------------------------------
   oFR:AddVariable( "CARTA", "nSaldoAnterior", ::nECSaldoAnterior )
   oFR:AddVariable( "CARTA", "nCargosPeriodo", ::nECCargosPeriodo )
   oFR:AddVariable( "CARTA", "nAbonosPeriodo", ::nECAbonosPeriodo )
   oFR:AddVariable( "CARTA", "nSaldoCorte",    ::nECSaldoCorte )

   // ---------------------------------------------------------------
   // Situación de cartera
   // ---------------------------------------------------------------
   oFR:AddVariable( "CARTA", "nSaldoVencido", ::nECSaldoVencido )
   oFR:AddVariable( "CARTA", "nPorVencer",    ::nECPorVencer )
   oFR:AddVariable( "CARTA", "nDocumentos",   ::nECDocumentos )

   // ---------------------------------------------------------------
   // Antigüedad de saldos
   // ---------------------------------------------------------------
   oFR:AddVariable( "CARTA", "nVigente", ::nECVigente )
   oFR:AddVariable( "CARTA", "n1a30",    ::nEC1a30 )
   oFR:AddVariable( "CARTA", "n31a60",   ::nEC31a60 )
   oFR:AddVariable( "CARTA", "n61a90",   ::nEC61a90 )
   oFR:AddVariable( "CARTA", "nMas90",   ::nECMas90 )

   oFR:SetTitle( "Estado de Cuenta" )

   // ---------------------------------------------------------------
   // Configuración del reporte
   // ---------------------------------------------------------------
   oFR:PreviewOptions:SetAllowEdit( .F. )

   // ---------------------------------------------------------------
   // Salida del Estado de Cuenta
   // ---------------------------------------------------------------
   IF lGenerarPDF

      cArchivoPDF := ::GenerarPDFEstadoCuentaCxC( oFR )

   ELSE

      oFR:PrepareReport()
      // oFR:DesignReport()
      oFR:ShowReport()

   ENDIF

   // ---------------------------------------------------------------
   // Liberar FastReport
   // ---------------------------------------------------------------
   oFR:ClearDataSets()
   oFR:DestroyFr()

   // ---------------------------------------------------------------
   // Liberar consulta empresa
   // ---------------------------------------------------------------
   oSQLEmpresas:Close()

RETURN cArchivoPDF

//------------------------------------------------------------------------------
METHOD BtnRegresarClick( oSender ) CLASS TFormModCxC

 ::oFontBrw:End()
 ::End()
 ::oParent:oTabsMenu:lEnabled:= .T.
 ::oParent:oTabsMenu:Show()

RETURN Nil

//------------------------------------------------------------------------------
//------------------------------------------------------------------------------
// Despues de una operacion que cambia saldos (abonos, detalle del pago:
// cancelaciones): recarga tarjetas, antiguedad, maestro, el renglon del
// cliente y sus documentos, conservando el cliente seleccionado.
//------------------------------------------------------------------------------
METHOD RecargarTrasOperacion() CLASS TFormModCxC

   LOCAL cBuscar    := AllTrim( hb_ValToStr( ::oED_BuscarClienteMaestro:Value ) )
   LOCAL cIdEmpresa := ""
   LOCAL cIdCliente := ""
   LOCAL lEdoCuenta := ( ::oTF_Clientes:nIndex == 2 )

   IF lEdoCuenta
      cIdEmpresa := AppData:cIDCompany
      cIdCliente := ::oNE_ClaveCliente:Value
   ELSEIF ::oSQLMaestro:lOpen .AND. ::oSQLMaestro:RecCount() > 0
      cIdEmpresa := ::oSQLMaestro:id_empresa
      cIdCliente := ::oSQLMaestro:id_cliente
   ENDIF

      // Recarga Maestro, Detalle e indicadores globales.
      IF ::CargarMaestroCxC( cBuscar, .T., .T. )

         // Recuperar el cliente si continúa en el filtro.
         ::oSQLMaestro:GoTop()

         DO WHILE ! ::oSQLMaestro:Eof()

            IF ::oSQLMaestro:id_empresa == cIdEmpresa .AND. ;
               ::oSQLMaestro:id_cliente == cIdCliente

               EXIT
            ENDIF

            ::oSQLMaestro:Skip()

         ENDDO

         IF ::oSQLMaestro:Eof()

            // El cliente ya no pertenece al filtro activo.
            IF ::oSQLMaestro:RecCount() > 0
               ::oSQLMaestro:GoTop()
            ENDIF

         ENDIF

         // Actualizar detalle del cliente seleccionado.
         IF ::oSQLMaestro:RecCount() > 0
            ::CargarDetalleCxC()
         ENDIF

      ENDIF

      // Estado de Cuenta: recargar documentos y resumen del cliente activo.
      IF lEdoCuenta
         IF ! Empty( ::oED_FechaDesde:Value ) .AND. ! Empty( ::oED_FechaHasta:Value )
            ::CargarEstadoCuentaCxC( ::oED_FechaDesde:Value, ::oED_FechaHasta:Value )
         ELSE
            ::CargarEstadoCuentaCxC()
         ENDIF
         ::CargarResumenClienteCxC( ::oED_FechaDeCorte:Value )
      ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAbonosaClick( oSender ) CLASS TFormModCxC

   LOCAL lActualizado := .F.
   LOCAL cBuscar      := ""
   LOCAL cIdEmpresa   := ""
   LOCAL cIdCliente   := ""
   LOCAL cNombreCliente := ""
   LOCAL cRFCCliente    := ""
   LOCAL lEdoCuenta     := .F.

   HB_SYMBOL_UNUSED( oSender )

   lEdoCuenta := ( ::oTF_Clientes:nIndex == 2 )

   IF lEdoCuenta

      // Estado de Cuenta: cliente activo de esa pestana.
      IF Empty( ::oNE_ClaveCliente:Value )
         InfoGrande( "Seleccione primero un cliente.", ;
                  "Abonos a clientes" )
         RETURN Nil
      ENDIF

      cIdEmpresa     := AppData:cIDCompany
      cIdCliente     := ::oNE_ClaveCliente:Value
      cNombreCliente := ::oLB_NombreCliente:cText
      cRFCCliente    := ::oNE_RfcCliente:Value

   ELSE

      IF ! ::oSQLMaestro:lOpen .OR. ;
         ::oSQLMaestro:RecCount() == 0

         InfoGrande( "Seleccione primero un cliente.", ;
                  "Abonos a clientes" )

         RETURN Nil
      ENDIF

      // Conservar el cliente seleccionado.
      cIdEmpresa     := ::oSQLMaestro:id_empresa
      cIdCliente     := ::oSQLMaestro:id_cliente
      cNombreCliente := ::oSQLMaestro:nombre_cliente
      cRFCCliente    := ::oSQLMaestro:rfc_cliente

   ENDIF

   // Conservar el texto de búsqueda.
   cBuscar := AllTrim( ::oED_BuscarClienteMaestro:Value )

   WITH OBJECT TFormAbonosCxC()

      // Cliente con el que trabaja el formulario de abonos.
      :cIdCliente     := cIdCliente
      :cNombreCliente := cNombreCliente
      :cRFCCliente    := cRFCCliente

      :New( Self )
      :ShowModal()

      lActualizado := :nModalResult == mrOK

      :Close()
      :End()

   END WITH
   ::SetFocus(.T.)

   IF lActualizado
      ::RecargarTrasOperacion()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnMovimientosClick( oSender ) CLASS TFormModCxC
   LOCAL oForm
   LOCAL cIdCliente
   LOCAL cNombreCliente
   LOCAL cRFCCliente

   //--------------------------------------------------------------------------
   // Determinar cliente según la pestaña activa
   //--------------------------------------------------------------------------

   IF ::oTF_Clientes:nIndex == 1

      // Maestro - Detalle
      IF ::oSQLMaestro:RecCount() == 0
         InfoGrande( "No existe un cliente seleccionado.", ;
                  "Cuentas por Cobrar" )
         RETURN NIL
      ENDIF

      cIdCliente     := ::oSQLMaestro:id_cliente
      cNombreCliente := ::oSQLMaestro:nombre_cliente
      cRFCCliente    := ::oSQLMaestro:rfc_cliente

   ELSEIF ::oTF_Clientes:nIndex == 2

      // Estado de Cuenta
      IF ::oMemDSClientesEC:RecCount() == 0
         InfoGrande( "No existe un cliente seleccionado.", ;
                  "Cuentas por Cobrar" )
         RETURN NIL
      ENDIF

      cIdCliente     := ::oMemDSClientesEC:cl_id_cliente
      cNombreCliente := ::oMemDSClientesEC:cl_nombre
      cRFCCliente    := ::oMemDSClientesEC:cl_rfc_cliente

   ELSE

      RETURN NIL

   ENDIF

   //--------------------------------------------------------------------------
   // Abrir movimientos con el cliente seleccionado
   //--------------------------------------------------------------------------

   WITH OBJECT oForm := TFormMovimientosCxC()

      :cIdCliente     := cIdCliente
      :cNombreCliente := cNombreCliente
      :cRFCCliente    := cRFCCliente

      :New( Self )
      :ShowModal()

      :Close()
      :End()

   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEdoCuentaClick( oSender ) CLASS TFormModCxC
   LOCAL nRecMaster

   IF ::oSQLMaestro:RecCount() == 0
      RETURN NIL
   ENDIF

   ::oTimerDetalle:Stop()

   nRecMaster := ::oSQLMaestro:Recno()
   ::oMemDSClientesEC:Zap()
   nRecMaster:= ::oSQLMaestro:Recno()

   ::oSQLMaestro:GoTop()
   DO WHILE ! ::oSQLMaestro:Eof()
      WITH OBJECT ::oMemDSClientesEC
         :AddNew()
         :cl_id_cliente := ::oSQLMaestro:id_cliente
         :cl_rfc_cliente := ::oSQLMaestro:rfc_cliente
         :cl_nombre     := ::oSQLMaestro:nombre_cliente
         :Update()
      END
      ::oSQLMaestro:Skip()
   ENDDO
   ::oSQLMaestro:GoTo(nRecMaster)

   IF ::oMemDSClientesEC:RecCount() > 0
      ::oMemDSClientesEC:GoTop()
      DO WHILE ! ::oMemDSClientesEC:Eof()
         IF ::oMemDSClientesEC:cl_id_cliente == ::oSQLMaestro:id_cliente
            EXIT
         ENDIF
         ::oMemDSClientesEC:Skip()
      ENDDO
   ENDIF

   ::oTimerClientesEdoCta:Stop()
   ::oTFP_EstadoCuenta:lEnabled:= .T.
   ::oTF_Clientes:nIndex:= 2

   ::oNE_ClaveCliente:Value := ::oSQLMaestro:id_cliente
   ::oLB_NombreCliente:cText:= ::oSQLMaestro:nombre_cliente
   ::oNE_RfcCliente:Value   := ::oSQLMaestro:rfc_cliente

   ::oED_FechaDesde:Value:= CToD("  /  /    " )
   ::oED_FechaHasta:Value:= CToD("  /  /    " )

   ::oED_FechaDeCorte:Value:= Date()

   ::CargarEstadoCuentaCxC()
   ::CargarResumenClienteCxC()

   ::oTimerClientesEdoCta:Enable()

RETURN Nil

//------------------------------------------------------------------------------
METHOD GenerarPDFEstadoCuentaCxC( oFR ) CLASS TFormModCxC

   LOCAL cDirPDF
   LOCAL cFilePDF
   LOCAL cArchivoPDF
   LOCAL cClaveCliente

   cClaveCliente := AllTrim( ::oNE_ClaveCliente:Value )

   // ---------------------------------------------------------------
   // Carpeta PDF del sistema
   //
   // Ejemplo:
   // C:\Oregano\PDF\
   // ---------------------------------------------------------------
   cDirPDF := Application:cDirectory + "PDF\"

   // ---------------------------------------------------------------
   // Crear carpeta PDF si todavía no existe
   // ---------------------------------------------------------------
   IF ! hb_DirExists( cDirPDF )

      IF hb_DirCreate( cDirPDF ) != 0

         AvisoGrande( ;
            "No fue posible crear la carpeta para los archivos PDF." + ;
            CRLF + CRLF + ;
            cDirPDF, ;
            "Estado de Cuenta" )

         RETURN ""

      ENDIF

   ENDIF

   // ---------------------------------------------------------------
   // Nombre del archivo
   //
   // Ejemplo:
   // EstadoCuenta_CTE01763_20261029.pdf
   // ---------------------------------------------------------------
   cFilePDF := "EstadoCuenta_" + ;
               cClaveCliente + "_" + ;
               DToS( Date() ) + ".pdf"

   // ---------------------------------------------------------------
   // Ruta completa
   // ---------------------------------------------------------------
   cArchivoPDF := cDirPDF + cFilePDF

   // ---------------------------------------------------------------
   // Configuración de impresión
   // ---------------------------------------------------------------
   oFR:PreviewOptions:SetAllowEdit( .F. )
   oFR:PrintOptions:SetShowDialog( .F. )

   // ---------------------------------------------------------------
   // Configuración del exportador PDF
   // ---------------------------------------------------------------
   oFR:SetProperty( "PDFExport", "ShowDialog",      .F. )
   oFR:SetProperty( "PDFExport", "Compressed",      .T. )
   oFR:SetProperty( "PDFExport", "EmbeddedFonts",   .T. )
   oFR:SetProperty( "PDFExport", "OpenAfterExport", .F. )
   oFR:SetProperty( "PDFExport", "PrintOptimized",  .T. )
   oFR:SetProperty( "PDFExport", "ShowProgress",    .F. )
   oFR:SetProperty( "PDFExport", "Background",      .T. )

   // ---------------------------------------------------------------
   // Propiedades del documento PDF
   // ---------------------------------------------------------------
   oFR:SetProperty( "PDFExport", "Title", ;
                    "Estado de Cuenta" )

   oFR:SetProperty( "PDFExport", "Subject", ;
                    "Estado de Cuenta - " + cClaveCliente )

   oFR:SetProperty( "PDFExport", "Author", ;
                    "Gabriel Ornelas" )

   oFR:SetProperty( "PDFExport", "Creator", ;
                    "Oregano Software" )

   // ---------------------------------------------------------------
   // Archivo destino
   // ---------------------------------------------------------------
   oFR:SetProperty( "PDFExport", "DefaultPath", ;
                    cDirPDF )

   oFR:SetProperty( "PDFExport", "OverWritePrompt", ;
                    .F. )

   oFR:SetProperty( "PDFExport", "FileName", ;
                    cFilePDF )

   // ---------------------------------------------------------------
   // Generar PDF bajo el agua
   // ---------------------------------------------------------------
   oFR:PrepareReport()
   oFR:DoExport( "PDFExport" )

   // ---------------------------------------------------------------
   // Verificar que FastReport realmente creó el archivo
   // ---------------------------------------------------------------
   IF ! File( cArchivoPDF )

      AvisoGrande( ;
         "No fue posible generar el archivo PDF del Estado de Cuenta." + ;
         CRLF + CRLF + ;
         cArchivoPDF, ;
         "Estado de Cuenta" )

      RETURN ""

   ENDIF

RETURN cArchivoPDF

//------------------------------------------------------------------------------
METHOD BtnGenerarPDFClick( oSender ) CLASS TFormModCxC

   ::ImprimirEstadoCuentaCxC( .T. )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCerrarEdoCtaClick( oSender ) CLASS TFormModCxC

   ::oTF_Clientes:nIndex:= 1
   ::oTimerClientesEdoCta:Stop()
   ::oTimerDetalle:Enable()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwCatClientesChange( oSender, lRowChanged ) CLASS TFormModCxC

   ::oTimerClientesEdoCta:Enable()

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerClientesEdoCtaTimer( oSender ) CLASS TFormModCxC

   ::oTimerClientesEdoCta:Stop()

   ::CambiarClienteEstadoCuenta()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CambiarClienteEstadoCuenta() CLASS TFormModCxC

   IF ::oMemDSClientesEC:RecCount() == 0
      RETURN NIL
   ENDIF

   // ---------------------------------------------------------------
   // Cliente seleccionado
   // ---------------------------------------------------------------
   ::oNE_ClaveCliente:Value := ::oMemDSClientesEC:cl_id_cliente
   ::oLB_NombreCliente:cText := ::oMemDSClientesEC:cl_nombre
   ::oNE_RfcCliente:Value   := AllTrim( ::oMemDSClientesEC:cl_rfc_cliente )

   // ---------------------------------------------------------------
   // Recargar Estado de Cuenta
   // ---------------------------------------------------------------
   ::CargarEstadoCuentaCxC()
   ::CargarResumenClienteCxC( ::oED_FechaDeCorte:Value )

RETURN NIL

//------------------------------------------------------------------------------
METHOD TimerDetalleTimer( oSender ) CLASS TFormModCxC

   ::oTimerDetalle:Stop()

   IF ! PingSesionBD()
      RETURN NIL
   ENDIF

   IF ::oSQLMaestro:RecCount() == 0
      RETURN NIL
   ENDIF

   ::CargarDetalleCxC()

RETURN Nil


//------------------------------------------------------------------------------
METHOD CargarCarteraGeneralCxC( dFechaCorte ) CLASS TFormModCxC

   LOCAL cSQLQuery
   LOCAL aCartera
   LOCAL hCartera
   LOCAL xUltimoAbono
   LOCAL cUltimoAbono

   IF dFechaCorte == NIL
      dFechaCorte := Date()
   ENDIF

   IF ::oMemDSCartera:RecCount() > 0
      ::oMemDSCartera:Zap()
   ENDIF

   cSQLQuery := ;
      "SELECT " + ;
      "   d.id_cliente, " + ;
      "   MAX(d.nombre_cliente) AS nombre_cliente, " + ;
      "   MAX(CASE WHEN d.tipo_movimiento = 'ABONO' " + ;
      "            THEN d.fecha_movimiento ELSE NULL END) AS ultimo_abono, " + ;
      "   SUM(CASE WHEN d.tipo_movimiento = 'CARGO' " + ;
      "                 AND d.saldo_documento > 0 " + ;
      "            THEN d.saldo_documento ELSE 0 END) AS saldo, " + ;
      "   SUM(CASE WHEN d.tipo_movimiento = 'CARGO' " + ;
      "                 AND d.saldo_documento > 0 " + ;
      "                 AND d.fecha_vencimiento < ? " + ;
      "            THEN d.saldo_documento ELSE 0 END) AS vencido, " + ;
      "   SUM(CASE WHEN d.tipo_movimiento = 'CARGO' " + ;
      "                 AND d.saldo_documento > 0 " + ;
      "                 AND d.fecha_vencimiento >= ? " + ;
      "            THEN d.saldo_documento ELSE 0 END) AS por_vencer " + ;
      "FROM mov_clientes_detalle d " + ;
      "WHERE d.id_empresa = ? " + ;
      "GROUP BY d.id_cliente " + ;
      "HAVING saldo > 0 " + ;
      "ORDER BY nombre_cliente"

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      cSQLQuery, ;
      dFechaCorte, ;
      dFechaCorte, ;
      AppData:cIdCompany )

   aCartera := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   FOR EACH hCartera IN aCartera

      xUltimoAbono := HB_HGetDef( hCartera, "ultimo_abono", NIL )
      cUltimoAbono := ""

      DO CASE

      CASE ValType( xUltimoAbono ) == "D"

         IF ! Empty( xUltimoAbono )
            cUltimoAbono := ;
               StrZero( Day( xUltimoAbono ), 2 ) + "/" + ;
               StrZero( Month( xUltimoAbono ), 2 ) + "/" + ;
               StrZero( Year( xUltimoAbono ), 4 )
         ENDIF

      CASE ValType( xUltimoAbono ) == "T"

         IF ! Empty( xUltimoAbono )
            cUltimoAbono := ;
               StrZero( Day( xUltimoAbono ), 2 ) + "/" + ;
               StrZero( Month( xUltimoAbono ), 2 ) + "/" + ;
               StrZero( Year( xUltimoAbono ), 4 )
         ENDIF

      CASE ValType( xUltimoAbono ) == "C"

         IF Len( AllTrim( xUltimoAbono ) ) >= 10 .AND. ;
            SubStr( xUltimoAbono, 5, 1 ) == "-"

            // MariaDB: YYYY-MM-DD -> DD/MM/YYYY
            IF Left( xUltimoAbono, 10 ) != "0000-00-00"
               cUltimoAbono := ;
                  SubStr( xUltimoAbono, 9, 2 ) + "/" + ;
                  SubStr( xUltimoAbono, 6, 2 ) + "/" + ;
                  Left( xUltimoAbono, 4 )
            ENDIF

         ENDIF

      ENDCASE

      WITH OBJECT ::oMemDSCartera

         :AddNew()

         :cg_id_cliente   := hCartera["id_cliente"]
         :cg_nombre       := hCartera["nombre_cliente"]
         :cg_ultimo_abono := cUltimoAbono
         :cg_saldo        := hCartera["saldo"]
         :cg_vencido      := hCartera["vencido"]
         :cg_por_vencer   := hCartera["por_vencer"]

         :Update()

      END

   NEXT

   IF ::oMemDSCartera:RecCount() > 0
      ::oMemDSCartera:GoTop()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnCarteraGeneralClick( oSender ) CLASS TFormModCxC

LOCAL dFechaCorte := Date()

   ::CargarCarteraGeneralCxC( dFechaCorte )

   IF ::oMemDSCartera:RecCount() == 0
      InfoGrande( "No existen clientes con saldo pendiente." )
      RETURN NIL
   ENDIF

   ::ImprimirCarteraGeneralCxC( dFechaCorte )

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImprimirCarteraGeneralCxC( dFechaCorte ) CLASS TFormModCxC

   LOCAL oFR
   LOCAL oSQLEmpresas
   LOCAL cSQL
   LOCAL cFechaCorte

   IF dFechaCorte == NIL
      dFechaCorte := Date()
   ENDIF

   cFechaCorte := DToC( dFechaCorte )

   // ---------------------------------------------------------------
   // Validaciones
   // ---------------------------------------------------------------
   IF ! ::oMemDSCartera:lOpen .OR. ;
      ::oMemDSCartera:RecCount() == 0

      InfoGrande( "No existen saldos pendientes para imprimir." )
      RETURN NIL

   ENDIF

   // ---------------------------------------------------------------
   // Empresa
   // ---------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_empresas WHERE id_empresa = ?", ;
      AppData:cIdCompany )

   oSQLEmpresas := AppData:oMySQLMain:Query( cSQL )

   oSQLEmpresas:nCursorLocation := adUseClient
   oSQLEmpresas:nCursorType     := adOpenDynamic
   oSQLEmpresas:nLockType       := adLockOptimistic
   oSQLEmpresas:Open()

   IF ! oSQLEmpresas:lOpen .OR. oSQLEmpresas:Eof()
      AvisoGrande( "No fue posible consultar los datos de la empresa." )
      RETURN NIL
   ENDIF

   oSQLEmpresas:GoTop()

   // ---------------------------------------------------------------
   // FastReport
   // ---------------------------------------------------------------
   oFR := frReportManager():New()

   SetXailerDS( oFR, "empresas", oSQLEmpresas )
   SetXailerDS( oFR, "cartera_general", ::oMemDSCartera )

   oFR:LoadFromFile( ;
      Application:cDirectory + "Reportes\CarteraGeneral-CxC.fr3" )

   oFR:AddVariable( "CARTA", "cFechaCorte", ;
                    ("'" + cFechaCorte + "'") )

   oFR:SetTitle( "Cartera General de Clientes" )

   oFR:PreviewOptions:SetAllowEdit( .F. )

   // ---------------------------------------------------------------
   // Vista previa
   // ---------------------------------------------------------------
   oFR:PrepareReport()
   // oFR:DesignReport()

   oFR:ShowReport()

   // ---------------------------------------------------------------
   // Liberar
   // ---------------------------------------------------------------
   oFR:ClearDataSets()
   oFR:DestroyFr()

   oSQLEmpresas:Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CargarAntiguedadSaldosCxC( dFechaCorte ) CLASS TFormModCxC

   LOCAL cSQLQuery
   LOCAL aAntiguedad
   LOCAL hRegistro

   IF dFechaCorte == NIL
      dFechaCorte := Date()
   ENDIF

   ::oMemDSAntiguedad:Zap()

   cSQLQuery := ;
      "SELECT " + ;
      "   d.id_cliente, " + ;
      "   MAX(d.nombre_cliente) AS nombre_cliente, " + ;
      "   SUM(CASE " + ;
      "       WHEN d.fecha_vencimiento >= ? " + ;
      "       THEN d.saldo_documento ELSE 0 END) AS vigente, " + ;
      "   SUM(CASE " + ;
      "       WHEN DATEDIFF(?, d.fecha_vencimiento) BETWEEN 1 AND 30 " + ;
      "       THEN d.saldo_documento ELSE 0 END) AS rango_1a30, " + ;
      "   SUM(CASE " + ;
      "       WHEN DATEDIFF(?, d.fecha_vencimiento) BETWEEN 31 AND 60 " + ;
      "       THEN d.saldo_documento ELSE 0 END) AS rango_31a60, " + ;
      "   SUM(CASE " + ;
      "       WHEN DATEDIFF(?, d.fecha_vencimiento) BETWEEN 61 AND 90 " + ;
      "       THEN d.saldo_documento ELSE 0 END) AS rango_61a90, " + ;
      "   SUM(CASE " + ;
      "       WHEN DATEDIFF(?, d.fecha_vencimiento) > 90 " + ;
      "       THEN d.saldo_documento ELSE 0 END) AS rango_mas90, " + ;
      "   SUM(d.saldo_documento) AS saldo " + ;
      "FROM mov_clientes_detalle d " + ;
      "WHERE d.id_empresa = ? " + ;
      "  AND d.tipo_movimiento = 'CARGO' " + ;
      "  AND d.saldo_documento > 0 " + ;
      "GROUP BY d.id_cliente " + ;
      "ORDER BY nombre_cliente"

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      cSQLQuery, ;
      dFechaCorte, ;
      dFechaCorte, ;
      dFechaCorte, ;
      dFechaCorte, ;
      dFechaCorte, ;
      AppData:cIdCompany )

   aAntiguedad := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   FOR EACH hRegistro IN aAntiguedad
      WITH OBJECT ::oMemDSAntiguedad
         :AddNew()
         :as_id_cliente := hRegistro["id_cliente"]
         :as_nombre     := hRegistro["nombre_cliente"]
         :as_vigente    := hRegistro["vigente"]
         :as_1a30       := hRegistro["rango_1a30"]
         :as_31a60      := hRegistro["rango_31a60"]
         :as_61a90      := hRegistro["rango_61a90"]
         :as_mas90      := hRegistro["rango_mas90"]
         :as_saldo      := hRegistro["saldo"]
         :Update()
      END
   NEXT

   IF ::oMemDSAntiguedad:RecCount() > 0
      ::oMemDSAntiguedad:GoTop()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnAntiguedadSaldosClick( oSender ) CLASS TFormModCxC

   LOCAL dFechaCorte := Date()

   ::CargarAntiguedadSaldosCxC( dFechaCorte )

   IF ::oMemDSAntiguedad:RecCount() == 0
      InfoGrande( "No existen saldos pendientes." )
      RETURN NIL
   ENDIF

   ::ImprimirAntiguedadSaldosCxC( dFechaCorte )

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImprimirAntiguedadSaldosCxC( dFechaCorte ) CLASS TFormModCxC

   LOCAL oFR
   LOCAL oSQLEmpresas
   LOCAL cSQL
   LOCAL cFechaCorte,hImgLogo

   IF dFechaCorte == NIL
      dFechaCorte := Date()
   ENDIF

   cFechaCorte := DToC( dFechaCorte )

   // -------------------------------------------------------------------------
   // Validar información a imprimir
   // -------------------------------------------------------------------------
   IF ! ::oMemDSAntiguedad:lOpen .OR. ;
      ::oMemDSAntiguedad:RecCount() == 0

      InfoGrande( "No existen saldos pendientes para imprimir." )
      RETURN NIL

   ENDIF

   // -------------------------------------------------------------------------
   // Datos de la empresa
   // -------------------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_empresas WHERE id_empresa = ?", ;
      AppData:cIdCompany )

   oSQLEmpresas := AppData:oMySQLMain:Query( cSQL )

   oSQLEmpresas:nCursorLocation := adUseClient
   oSQLEmpresas:nCursorType     := adOpenDynamic
   oSQLEmpresas:nLockType       := adLockOptimistic

   oSQLEmpresas:Open()

   IF ! oSQLEmpresas:lOpen .OR. oSQLEmpresas:Eof()

      AvisoGrande( "No fue posible consultar los datos de la empresa." )
      RETURN NIL

   ENDIF

   oSQLEmpresas:GoTop()

   hImgLogo:= Application:cDirectory + 'Bitmaps\logo.jpg'

   // -------------------------------------------------------------------------
   // FastReport
   // -------------------------------------------------------------------------
   oFR := frReportManager():New()

   SetXailerDS( oFR, "empresas", oSQLEmpresas )
   SetXailerDS( oFR, "antiguedad_saldos", ::oMemDSAntiguedad )

   oFR:LoadFromFile( ;
      Application:cDirectory + ;
      "Reportes\AntiguedadSaldos-CxC.fr3" )

   // -------------------------------------------------------------------------
   // Variables del reporte
   // -------------------------------------------------------------------------
   oFR:AddVariable( "CARTA", "cFechaCorte", ;
                    ("'" + cFechaCorte + "'") )

   oFR:AddVariable( "CARTA", "hImgLogo",  ("'"+hImgLogo+"'") )

   // -------------------------------------------------------------------------
   // Preview
   // -------------------------------------------------------------------------
   oFR:SetTitle( "Antigüedad de Saldos" )

   oFR:PreviewOptions:SetAllowEdit( .F. )

   // oFR:PrepareReport()
   // oFR:DesignReport()
   oFR:ShowReport()

   // -------------------------------------------------------------------------
   // Liberar
   // -------------------------------------------------------------------------
   oFR:ClearDataSets()
   oFR:DestroyFr()

   oSQLEmpresas:Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CargarMovimientosPeriodoCxC( dFechaDesde, dFechaHasta ) CLASS TFormModCxC

   LOCAL cSQLQuery
   LOCAL aMovimientos
   LOCAL hMov

   ::oMemDSMovPeriodo:Zap()

   cSQLQuery := ;
      "SELECT " + ;
      "   CASE " + ;
      "      WHEN d.tipo_movimiento = 'CARGO' THEN d.fecha_factura " + ;
      "      ELSE d.fecha_movimiento " + ;
      "   END AS fecha, " + ;
      "   d.id_cliente, " + ;
      "   d.nombre_cliente, " + ;
      "   d.tipo_movimiento, " + ;
      "   d.folio_factura, " + ;
      "   d.concepto, " + ;
      "   d.importe_cargo, " + ;
      "   d.importe_abono " + ;
      "FROM mov_clientes_detalle d " + ;
      "WHERE d.id_empresa = ? " + ;
      "  AND CASE " + ;
      "         WHEN d.tipo_movimiento = 'CARGO' THEN d.fecha_factura " + ;
      "         ELSE d.fecha_movimiento " + ;
      "      END BETWEEN ? AND ? " + ;
      "ORDER BY fecha, d.id_cliente, d.id_fila"

   cSQLQuery := AppData:oMySQLMain:BuildSQLSt( ;
      cSQLQuery, ;
      AppData:cIdCompany, ;
      dFechaDesde, ;
      dFechaHasta )

   aMovimientos := AppData:oMySQLMain:QueryArrayHash( cSQLQuery )

   FOR EACH hMov IN aMovimientos

      WITH OBJECT ::oMemDSMovPeriodo

         :AddNew()

         :mp_fecha      := hMov["fecha"]
         :mp_id_cliente := hMov["id_cliente"]
         :mp_nombre     := hMov["nombre_cliente"]
         :mp_tipo       := hMov["tipo_movimiento"]
         :mp_documento  := hMov["folio_factura"]
         :mp_concepto   := hMov["concepto"]
         :mp_cargo      := hMov["importe_cargo"]
         :mp_abono      := hMov["importe_abono"]

         :Update()

      END

   NEXT

   IF ::oMemDSMovPeriodo:RecCount() > 0
      ::oMemDSMovPeriodo:GoTop()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnMovimientosPeriodoClick( oSender ) CLASS TFormModCxC

   LOCAL dFechaHasta := Date()
   LOCAL dFechaDesde := Date() - Day( Date() ) + 1

   ::CargarMovimientosPeriodoCxC( dFechaDesde, dFechaHasta )

   IF ! ::oMemDSMovPeriodo:lOpen .OR. ;
      ::oMemDSMovPeriodo:RecCount() == 0

      InfoGrande( "No existen movimientos en el período seleccionado." )
      RETURN NIL

   ENDIF

   ::ImprimirMovimientosPeriodoCxC( dFechaDesde, dFechaHasta )

RETURN NIL

//------------------------------------------------------------------------------
METHOD ImprimirMovimientosPeriodoCxC( dFechaDesde, dFechaHasta ) CLASS TFormModCxC

   LOCAL oFR
   LOCAL oSQLEmpresas
   LOCAL cSQL
   LOCAL cPeriodo
   LOCAL hImgLogo

   // -------------------------------------------------------------------------
   // Validar información
   // -------------------------------------------------------------------------
   IF ! ::oMemDSMovPeriodo:lOpen .OR. ;
      ::oMemDSMovPeriodo:RecCount() == 0

      InfoGrande( "No existen movimientos para imprimir." )
      RETURN NIL

   ENDIF

   // -------------------------------------------------------------------------
   // Variables del reporte
   // -------------------------------------------------------------------------
   cPeriodo := DToC( dFechaDesde ) + " al " + DToC( dFechaHasta )

   hImgLogo := Application:cDirectory + "Bitmaps\logo.jpg"

   // -------------------------------------------------------------------------
   // Consultar empresa emisora
   // -------------------------------------------------------------------------
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_empresas WHERE id_empresa = ?", ;
      AppData:cIdCompany )

   oSQLEmpresas := AppData:oMySQLMain:Query( cSQL )

   oSQLEmpresas:nCursorLocation := adUseClient
   oSQLEmpresas:nCursorType     := adOpenDynamic
   oSQLEmpresas:nLockType       := adLockOptimistic

   oSQLEmpresas:Open()

   IF ! oSQLEmpresas:lOpen .OR. oSQLEmpresas:Eof()

      AvisoGrande( "No fue posible consultar los datos de la empresa." )
      RETURN NIL

   ENDIF

   oSQLEmpresas:GoTop()

   // -------------------------------------------------------------------------
   // FastReport
   // -------------------------------------------------------------------------
   oFR := frReportManager():New()

   SetXailerDS( oFR, "empresas", oSQLEmpresas )

   SetXailerDS( oFR, "movimientos_periodo", ::oMemDSMovPeriodo )

   oFR:LoadFromFile( ;
      Application:cDirectory + ;
      "Reportes\MovimientosPeriodo-CxC.fr3" )

   // -------------------------------------------------------------------------
   // Variables
   // -------------------------------------------------------------------------
   oFR:AddVariable( "CARTA", "cPeriodo", ;
                    "'" + cPeriodo + "'" )

   oFR:AddVariable( "CARTA", "hImgLogo", ;
                    "'" + hImgLogo + "'" )

   // -------------------------------------------------------------------------
   // Diseñador FastReport
   // -------------------------------------------------------------------------
   oFR:SetTitle( "Movimientos de Cuentas por Cobrar" )

   oFR:PreviewOptions:SetAllowEdit( .F. )

   // Abrir diseñador durante la integración del reporte
   // oFR:DesignReport()

   // Habilitar cuando el diseño esté terminado
   oFR:PrepareReport()
   // oFR:DesignReport()
   oFR:ShowReport()

   // -------------------------------------------------------------------------
   // Liberar recursos
   // -------------------------------------------------------------------------
   oFR:ClearDataSets()
   oFR:DestroyFr()

   oSQLEmpresas:Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_NombreBuscarChange( oSender ) CLASS TFormModCxC

   LOCAL cBuscar
   LOCAL cExpresion

   cBuscar := Upper( AllTrim( oSender:Value ) )

   IF Empty( cBuscar )
      ::oMemDSClientesEC:GoTop()
      ::oBrwCatClientes:Refresh()
      RETURN NIL
   ENDIF

   // Evitar problemas si el usuario escribe una comilla
   cBuscar := StrTran( cBuscar, "'", "''" )

   cExpresion := ;
      "'" + cBuscar + "' $ Upper(cl_id_cliente) .OR. " + ;
      "'" + cBuscar + "' $ Upper(cl_rfc_cliente) .OR. " + ;
      "'" + cBuscar + "' $ Upper(cl_nombre)"

   IF ::oMemDSClientesEC:Search( cExpresion )
      ::oBrwCatClientes:Refresh()
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormModCxC

   CxC_UnregHotKey( ::Handle )
   CxCPantallaCerrada( Self )

 ::End()
 ::oParent:oTabsMenu:lEnabled:= .T.
 ::oParent:oTabsMenu:Show()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBuscarClick( oSender ) CLASS TFormModCxC

   ::CargarMaestroCxC( ::oED_BuscarClienteMaestro:Value )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEnviarCorreoClick( oSender ) CLASS TFormModCxC

   LOCAL cArchivoPDF

   // ---------------------------------------------------------------
   // Validar que exista un cliente seleccionado en Maestro
   // ---------------------------------------------------------------
   IF ! ::oSQLMaestro:lOpen .OR. ::oSQLMaestro:RecCount() == 0

      InfoGrande( "No hay ningún cliente seleccionado." )

      RETURN Nil

   ENDIF

   // ---------------------------------------------------------------
   // Detener temporalmente el Timer del detalle
   // ---------------------------------------------------------------
   ::oTimerDetalle:Stop()

   // ---------------------------------------------------------------
   // Preparar internamente los datos del cliente seleccionado
   // para generar su Estado de Cuenta.
   //
   // No cambiamos de pestaña.
   // ---------------------------------------------------------------
   ::oNE_ClaveCliente:Value := ::oSQLMaestro:id_cliente
   ::oLB_NombreCliente:cText := ::oSQLMaestro:nombre_cliente
   ::oNE_RfcCliente:Value := ::oSQLMaestro:rfc_cliente

   // ---------------------------------------------------------------
   // Estado de Cuenta completo
   //
   // Sin rango de fechas = todos los movimientos.
   // Fecha de corte = hoy.
   // ---------------------------------------------------------------
   ::oED_FechaDesde:Value := CToD( "  /  /    " )
   ::oED_FechaHasta:Value := CToD( "  /  /    " )
   ::oED_FechaDeCorte:Value := Date()

   // ---------------------------------------------------------------
   // Cargar movimientos y resumen del cliente
   // ---------------------------------------------------------------
   ::CargarEstadoCuentaCxC()
   ::CargarResumenClienteCxC()

   // ---------------------------------------------------------------
   // Verificar que exista información para generar el reporte
   // ---------------------------------------------------------------
   IF ! ::oMemDSEdoCuenta:lOpen .OR. ;
      ::oMemDSEdoCuenta:RecCount() == 0

      InfoGrande( ;
         "El cliente seleccionado no tiene movimientos " + ;
         "para generar el Estado de Cuenta.", ;
         "Enviar Estado de Cuenta" )

      ::oTimerDetalle:Enable()

      RETURN Nil

   ENDIF

   // ---------------------------------------------------------------
   // Generar PDF bajo el agua
   //
   // ImprimirEstadoCuentaCxC(.T.) devuelve la ruta completa:
   //
   // Unidad:\CarpetaSistema\PDF\EstadoCuenta_Cliente_Fecha.pdf
   // ---------------------------------------------------------------
   cArchivoPDF := ::ImprimirEstadoCuentaCxC( .T. )

   IF Empty( cArchivoPDF )

      ::oTimerDetalle:Enable()

      RETURN Nil

   ENDIF

   // ---------------------------------------------------------------
   // Reactivar Timer del detalle
   // ---------------------------------------------------------------
   ::oTimerDetalle:Enable()

   // Abrir el formulario de correo con el Estado de Cuenta adjunto.
   WITH OBJECT TFormEnvioDeCorreo():New( Self )
      :nTipoDocumento := 3   // EMAIL_EDO_CUENTA
      :cIdCliente     := AllTrim( ::oSQLMaestro:id_cliente )
      :cNombreCliente := AllTrim( ::oSQLMaestro:nombre_cliente )
      :cRFCCliente    := AllTrim( ::oSQLMaestro:rfc_cliente )
      :cArchivoPDF    := cArchivoPDF
      :cArchivoXML    := ""
      :cFolioDocumento := "ESTADO DE CUENTA"
      :dFechaDocumento := Date()
      :CargarDocumento()
      :ShowModal()
      :End()
   END WITH
   ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ActualizarIndicadoresCxC() CLASS TFormModCxC

   LOCAL cSQL    := ""
   LOCAL aDatos  := {}
   LOCAL hDatos  := {=>}
   LOCAL nTotal   := 0
   LOCAL nVencido := 0
   LOCAL nVigente := 0
   LOCAL nClientes := 0

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT " + ;
      "COALESCE(SUM(D.saldo_documento),0) AS cartera_total, " + ;
      "COALESCE(SUM(CASE WHEN " + ;
      "COALESCE(D.fecha_vencimiento, " + ;
      "DATE_ADD(D.fecha_factura, INTERVAL COALESCE(D.dias_credito,0) DAY)) " + ;
      "< CURDATE() THEN D.saldo_documento ELSE 0 END),0) AS cartera_vencida, " + ;
      "COUNT(DISTINCT CASE WHEN " + ;
      "COALESCE(D.fecha_vencimiento, " + ;
      "DATE_ADD(D.fecha_factura, INTERVAL COALESCE(D.dias_credito,0) DAY)) " + ;
      "< CURDATE() THEN D.id_cliente ELSE NULL END) AS clientes_atraso " + ;
      "FROM mov_clientes_detalle D " + ;
      "WHERE D.id_empresa=? " + ;
      "AND D.tipo_movimiento='CARGO' " + ;
      "AND COALESCE(D.estatus,'') NOT IN ('CANCELADO','LIQUIDADO') " + ;
      "AND D.saldo_documento > 0", ;
      AppData:cIDCompany )

   aDatos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF ValType( aDatos ) != "A" .OR. Len( aDatos ) != 1
      RETURN .F.
   ENDIF

   hDatos := aDatos[1]

   nTotal    := Val( hb_ValToStr( HB_HGetDef( hDatos, "cartera_total", 0 ) ) )
   nVencido  := Val( hb_ValToStr( HB_HGetDef( hDatos, "cartera_vencida", 0 ) ) )
   nClientes := Val( hb_ValToStr( HB_HGetDef( hDatos, "clientes_atraso", 0 ) ) )

   nVigente := nTotal - nVencido

   ::oLB_CarteraTotal:cText    := Transform( nTotal,   "9,999,999,999.99" )
   ::oLB_CarteraVigente:cText  := Transform( nVigente, "9,999,999,999.99" )
   ::oLB_CarteraVencida:cText  := Transform( nVencido, "9,999,999,999.99" )
   ::oLB_ClientesAtrasados:cText := LTrim( Str( nClientes, 10, 0 ) )

RETURN .T.

//------------------------------------------------------------------------------
METHOD ActualizarAntiguedadCxC() CLASS TFormModCxC

   LOCAL cSQL       := ""
   LOCAL aDatos     := {}
   LOCAL hDatos     := {=>}
   LOCAL nPorVencer := 0
   LOCAL n01a30     := 0
   LOCAL n31a60     := 0
   LOCAL n61a90     := 0
   LOCAL nMas90     := 0

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT " + ;
      "COALESCE(SUM(CASE WHEN dias_atraso <= 0 OR dias_atraso IS NULL " + ;
      "THEN saldo_documento ELSE 0 END),0) AS por_vencer, " + ;
      "COALESCE(SUM(CASE WHEN dias_atraso BETWEEN 1 AND 30 " + ;
      "THEN saldo_documento ELSE 0 END),0) AS dias_01_30, " + ;
      "COALESCE(SUM(CASE WHEN dias_atraso BETWEEN 31 AND 60 " + ;
      "THEN saldo_documento ELSE 0 END),0) AS dias_31_60, " + ;
      "COALESCE(SUM(CASE WHEN dias_atraso BETWEEN 61 AND 90 " + ;
      "THEN saldo_documento ELSE 0 END),0) AS dias_61_90, " + ;
      "COALESCE(SUM(CASE WHEN dias_atraso > 90 " + ;
      "THEN saldo_documento ELSE 0 END),0) AS dias_mas_90 " + ;
      "FROM ( " + ;
      "SELECT D.saldo_documento, " + ;
      "DATEDIFF(CURDATE(), COALESCE(D.fecha_vencimiento, " + ;
      "DATE_ADD(D.fecha_factura, " + ;
      "INTERVAL COALESCE(D.dias_credito,0) DAY))) AS dias_atraso " + ;
      "FROM mov_clientes_detalle D " + ;
      "WHERE D.id_empresa=? " + ;
      "AND D.tipo_movimiento='CARGO' " + ;
      "AND COALESCE(D.estatus,'') NOT IN ('CANCELADO','LIQUIDADO') " + ;
      "AND D.saldo_documento > 0 " + ;
      ") AS C", ;
      AppData:cIDCompany )

   aDatos := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF ValType( aDatos ) != "A" .OR. Len( aDatos ) != 1
      RETURN .F.
   ENDIF

   hDatos := aDatos[1]

   nPorVencer := Val( hb_ValToStr( HB_HGetDef( hDatos, "por_vencer", 0 ) ) )
   n01a30     := Val( hb_ValToStr( HB_HGetDef( hDatos, "dias_01_30", 0 ) ) )
   n31a60     := Val( hb_ValToStr( HB_HGetDef( hDatos, "dias_31_60", 0 ) ) )
   n61a90     := Val( hb_ValToStr( HB_HGetDef( hDatos, "dias_61_90", 0 ) ) )
   nMas90     := Val( hb_ValToStr( HB_HGetDef( hDatos, "dias_mas_90", 0 ) ) )

   ::oLB_CarteraPorVencer:cText := Transform( nPorVencer, "9,999,999,999.99" )
   ::oLB_Cartera1a30:cText      := Transform( n01a30,     "9,999,999,999.99" )
   ::oLB_Cartera31a60:cText     := Transform( n31a60,     "9,999,999,999.99" )
   ::oLB_Cartera61a90:cText     := Transform( n61a90,     "9,999,999,999.99" )
   ::oLB_CarteraMas90:cText     := Transform( nMas90,     "9,999,999,999.99" )

RETURN .T.

//------------------------------------------------------------------------------
METHOD AplicarFiltroAntiguedad( cFiltro ) CLASS TFormModCxC

   LOCAL cBuscar := ""

   DEFAULT cFiltro TO "TODOS"

   ::cFiltroAntiguedad := cFiltro

   cBuscar := AllTrim( ::oED_BuscarClienteMaestro:Value )

   IF ::CargarMaestroCxC( cBuscar )
      ::ResaltarFiltroCxC()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD LB_CarteraVencidaClick( oSender ) CLASS TFormModCxC
  ::AplicarFiltroAntiguedad("VENCIDA")
RETURN Nil

//------------------------------------------------------------------------------
METHOD LB_CarteraVigenteClick( oSender ) CLASS TFormModCxC
   ::AplicarFiltroAntiguedad("VIGENTE")
RETURN Nil

//------------------------------------------------------------------------------
METHOD LB_ClientesAtrasadosClick( oSender ) CLASS TFormModCxC
   ::AplicarFiltroAntiguedad("ATRASO")
RETURN Nil

//------------------------------------------------------------------------------
METHOD LB_CarteraTotalClick( oSender ) CLASS TFormModCxC
   ::AplicarFiltroAntiguedad("TODOS")
RETURN Nil

//------------------------------------------------------------------------------
METHOD LB_CarteraPorVencerClick( oSender ) CLASS TFormModCxC
   ::AplicarFiltroAntiguedad( "POR_VENCER" )
RETURN Nil

//------------------------------------------------------------------------------
METHOD LB_Cartera1a30Click( oSender ) CLASS TFormModCxC

   ::AplicarFiltroAntiguedad( "01_30" )

RETURN Nil

//------------------------------------------------------------------------------
METHOD LB_Cartera31a60Click( oSender ) CLASS TFormModCxC

   ::AplicarFiltroAntiguedad("31_60")

RETURN Nil

//------------------------------------------------------------------------------
METHOD LB_Cartera61a90Click( oSender ) CLASS TFormModCxC

   ::AplicarFiltroAntiguedad("61_90")

RETURN Nil

//------------------------------------------------------------------------------
METHOD LB_CarteraMas90Click( oSender ) CLASS TFormModCxC

   ::AplicarFiltroAntiguedad("MAS_90")

RETURN Nil

//------------------------------------------------------------------------------
METHOD ResaltarFiltroCxC() CLASS TFormModCxC

   LOCAL aFiltros
   LOCAL aItem
   LOCAL oSharp

   LOCAL nColorNormal := RGB( 245, 245, 245 )
   LOCAL nColorActivo := RGB( 220, 235, 255 )

   aFiltros := { ;
      { ::oSharpCarteraTotal,   "TODOS" }, ;
      { ::oSharpCarteraVencida, "VENCIDA" }, ;
      { ::oSharpCarteraVigente, "VIGENTE" }, ;
      { ::oSharpClientesAtraso, "ATRASO" }, ;
      { ::oSharpPorVencer,      "POR_VENCER" }, ;
      { ::oSharp01a30,          "01_30" }, ;
      { ::oSharp31a60,          "31_60" }, ;
      { ::oSharp61a90,          "61_90" }, ;
      { ::oSharpMas90,          "MAS_90" } ;
   }

   FOR EACH aItem IN aFiltros

      oSharp := aItem[1]

      IF aItem[2] == ::cFiltroAntiguedad
         oSharp:nClrPane := nColorActivo
      ELSE
         oSharp:nClrPane := nColorNormal
      ENDIF

      oSharp:Redraw()

   NEXT

RETURN Nil

//------------------------------------------------------------------------------
METHOD MIPagosRecibidosClick( oSender ) CLASS TFormModCxC
   LOCAL dDesde := Date() - Day( Date() ) + 1
   LOCAL dHasta := Date()
   LOCAL cSQL, oDatos, oEmpresa, oFR, hImgLogo

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_pago, id_cliente, nombre_cliente, fecha_pago, " + ;
      "importe_pago, forma_pago, referencia, estatus " + ;
      "FROM mov_clientes_pagos " + ;
      "WHERE id_empresa = ? AND fecha_pago >= ? " + ;
      "AND fecha_pago < DATE_ADD( ?, INTERVAL 1 DAY ) " + ;
      "ORDER BY fecha_pago, id_pago", ;
      AppData:cIdCompany, dDesde, dHasta )

   oDatos := AppData:oMySQLMain:Query( cSQL )
   oDatos:nCursorLocation := adUseClient
   oDatos:nCursorType := adOpenDynamic
   oDatos:nLockType := adLockOptimistic
   oDatos:Open()
   IF ! oDatos:lOpen
      AvisoGrande( "No fue posible consultar los pagos recibidos." )
      RETURN NIL
   ENDIF
   IF oDatos:Eof()
      oDatos:Close()
      InfoGrande( "No existen pagos recibidos en el mes actual." )
      RETURN NIL
   ENDIF

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_empresas WHERE id_empresa = ?", ;
      AppData:cIdCompany )
   oEmpresa := AppData:oMySQLMain:Query( cSQL )
   oEmpresa:nCursorLocation := adUseClient
   oEmpresa:nCursorType := adOpenDynamic
   oEmpresa:nLockType := adLockOptimistic
   oEmpresa:Open()
   IF ! oEmpresa:lOpen .OR. oEmpresa:Eof()
      oDatos:Close()
      AvisoGrande( "No fue posible consultar la empresa." )
      RETURN NIL
   ENDIF

   oFR := frReportManager():New()

   SetXailerDS( oFR, "empresas", oEmpresa )
   SetXailerDS( oFR, "pagos_recibidos", oDatos )

   oFR:LoadFromFile( Application:cDirectory + ;
      "Reportes\PagosRecibidos-CxC.fr3" )

   oFR:AddVariable( "CARTA", "cPeriodo", ;
      "'" + DToC( dDesde ) + " al " + DToC( dHasta ) + "'" )

   // Logotipo general de la empresa emisora.
   hImgLogo := Application:cDirectory + "Bitmaps\logo.jpg"
   oFR:AddVariable( "CARTA", "hImgLogo", ( "'" + hImgLogo + "'" ) )

   oFR:SetTitle( "Relacion de pagos recibidos" )
   oFR:PreviewOptions:SetAllowEdit( .F. )
   oFR:PrepareReport()
   oFR:ShowReport()
   // oFR:DesignReport()
   oFR:ClearDataSets()

   hImgLogo:= ''
   oFR:AddVariable( "CARTA", "cPeriodo", '' )
   oFR:AddVariable( "CARTA", "hImgLogo", ( "'" + hImgLogo + "'" ) )

   oFR:DestroyFr()

   oDatos:Close()
   oEmpresa:Close()

RETURN NIL

//------------------------------------------------------------------------------
METHOD MIComplementosClick( oSender ) CLASS TFormModCxC
   LOCAL cSQL, oDatos, oEmpresa, oFR, hImgLogo

   // Incluye todos los pagos para identificar pendientes, timbrados
   // y cancelados sin confundir el estado administrativo con el fiscal.
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT id_pago, id_cliente, nombre_cliente, fecha_pago, " + ;
      "importe_pago, forma_pago, estatus, uuid_pago, fecha_timbrado " + ;
      "FROM mov_clientes_pagos " + ;
      "WHERE id_empresa = ? " + ;
      "ORDER BY fecha_pago DESC, id_pago DESC", ;
      AppData:cIdCompany )

   oDatos := AppData:oMySQLMain:Query( cSQL )
   oDatos:nCursorLocation := adUseClient
   oDatos:nCursorType := adOpenDynamic
   oDatos:nLockType := adLockOptimistic
   oDatos:Open()

   IF ! oDatos:lOpen
      AvisoGrande( "No fue posible consultar los complementos de pago." )
      RETURN NIL
   ENDIF

   IF oDatos:Eof()
      oDatos:Close()
      InfoGrande( "No existen pagos registrados." )
      RETURN NIL
   ENDIF

   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT * FROM cat_empresas WHERE id_empresa = ?", ;
      AppData:cIdCompany )
   oEmpresa := AppData:oMySQLMain:Query( cSQL )
   oEmpresa:nCursorLocation := adUseClient
   oEmpresa:nCursorType := adOpenDynamic
   oEmpresa:nLockType := adLockOptimistic
   oEmpresa:Open()

   IF ! oEmpresa:lOpen .OR. oEmpresa:Eof()
      oDatos:Close()
      AvisoGrande( "No fue posible consultar la empresa." )
      RETURN NIL
   ENDIF

   oFR := frReportManager():New()
   SetXailerDS( oFR, "empresas", oEmpresa )
   SetXailerDS( oFR, "complementos_pago", oDatos )

   oFR:LoadFromFile( Application:cDirectory + "Reportes\ComplementosPago-CxC.fr3" )

   // Logotipo general de la empresa emisora.
   hImgLogo := Application:cDirectory + "Bitmaps\logo.jpg"
   oFR:AddVariable( "CARTA", "hImgLogo", ( "'" + hImgLogo + "'" ) )

   oFR:SetTitle( "Control de complementos de pago" )
   oFR:PreviewOptions:SetAllowEdit( .F. )
   oFR:PrepareReport()
   oFR:ShowReport()
   // oFR:DesignReport()
   oFR:ClearDataSets()

   hImgLogo:= ''
   oFR:AddVariable( "CARTA", "hImgLogo", ( "'" + hImgLogo + "'" ) )

   oFR:DestroyFr()

   oDatos:Close()
   oEmpresa:Close()

RETURN NIL

//------------------------------------------------------------------------------

//------------------------------------------------------------------------------
METHOD WMHotKey( nWParam, nLParam ) CLASS TFormModCxC

   IF nWParam == 0xC0C
      CxCCambiarPassword()
      RETURN 0
   ENDIF

RETURN ::Super:WMHotKey( nWParam, nLParam )

//------------------------------------------------------------------------------
// Resalta los documentos que tienen observaciones (sin contar la nota interna
// del corte de saldos). El renglon seleccionado conserva el color de seleccion
// (si no, quedaba letra blanca sobre amarillo).
METHOD BrwEdoCuentaDrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormModCxC

   IF ! lHighLite .AND. CxC_ObsParaUsuario( ::oMemDSEdoCuenta:ec_observaciones )
      nClrPane := RGB( 255, 243, 205 )
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// .T. si la observacion tiene algo para el usuario. Las partes van separadas
// por " | "; "CORTE DE SALDOS ... (script 14)" es nota interna y no cuenta.
//------------------------------------------------------------------------------
STATIC FUNCTION CxC_ObsParaUsuario( xObs )

   LOCAL cParte

   IF ! HB_ISCHAR( xObs ) .OR. Empty( xObs )
      RETURN .F.
   ENDIF

   FOR EACH cParte IN hb_ATokens( xObs, "|" )
      cParte := Upper( AllTrim( cParte ) )
      IF ! Empty( cParte ) .AND. ! ( Left( cParte, 15 ) == "CORTE DE SALDOS" )
         RETURN .T.
      ENDIF
   NEXT

RETURN .F.

//------------------------------------------------------------------------------
// Numero de folio a partir de lo que se escribe en Buscar: solo numeros (44247)
// o una letra de serie y numeros (B44247, B00044247) -> "44247" (sin ceros a la
// izquierda). Otro texto (clave de cliente, RFC, nombre) -> "".
//------------------------------------------------------------------------------
FUNCTION CxC_FolioBuscado( xTexto )   // tambien ModCobranzaPPD
   LOCAL c, n

   IF ! HB_ISCHAR( xTexto )
      RETURN ""
   ENDIF
   c := Upper( AllTrim( xTexto ) )
   IF IsAlpha( Left( c, 1 ) )
      c := SubStr( c, 2 )
   ENDIF
   IF Empty( c ) .OR. Len( c ) > 10
      RETURN ""
   ENDIF
   FOR n := 1 TO Len( c )
      IF ! IsDigit( SubStr( c, n, 1 ) )
         RETURN ""
      ENDIF
   NEXT
   IF Val( c ) == 0
      RETURN ""
   ENDIF

RETURN hb_NToS( Val( c ) )

//------------------------------------------------------------------------------
// Expresion para folio_factura REGEXP: cualquier serie (letras), ceros a la
// izquierda y el numero exacto: 44247 -> B00044247, A00044247, 00044247, no
// B00144247.
//------------------------------------------------------------------------------
FUNCTION CxC_FolioRegExp( cNumero )   // tambien ModCobranzaPPD
RETURN "^[A-Za-z]*0*" + cNumero + "$"

//------------------------------------------------------------------------------
// .T. si el folio del documento (B00044247) es el numero buscado (44247).
//------------------------------------------------------------------------------
STATIC FUNCTION CxC_FolioCoincide( xFolio, cNumero )
   LOCAL c

   IF ! HB_ISCHAR( xFolio )
      RETURN .F.
   ENDIF
   c := Upper( AllTrim( xFolio ) )
   DO WHILE ! Empty( c ) .AND. IsAlpha( Left( c, 1 ) )
      c := SubStr( c, 2 )
   ENDDO

RETURN ! Empty( c ) .AND. Val( c ) == Val( cNumero ) .AND. ;
       Len( hb_NToS( Val( c ) ) ) == Len( cNumero )
