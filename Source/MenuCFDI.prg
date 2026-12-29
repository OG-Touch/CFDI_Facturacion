
/*
 * Proyecto: TpvCajas
 * Fichero: MenuPrincipal.prg
 * Descripciï¿½n:
 * Autor:
 * Fecha: 22/08/2011
 */

#include "Xailer.ch"
#include "simpleio.ch"
#include "directry.ch"
#include "Metro.ch"
#include "fileio.ch"

CLASS TFormMenu FROM TForm

   COMPONENT oEBMain

   COMPONENT oSBMain
   COMPONENT oStatusBar1Panel1
   COMPONENT oStatusBar1Panel2
   COMPONENT oStatusBar1Panel3
   COMPONENT oStatusBar1Panel4
   COMPONENT oSBMainPanel3
   COMPONENT oSBMainPanel2
   COMPONENT oOLCajaItem4
   COMPONENT oSBMainPanel5
   COMPONENT oSBMainPanel1
   COMPONENT oSBMainPanel6
   COMPONENT oSplitButton1
   COMPONENT oBtnBmp2
   COMPONENT oBtnBmpNomina
   COMPONENT oBtnBmp4
   COMPONENT oBtnBmp5
   COMPONENT oBtnBmp6
   COMPONENT oBtnBmp7
   COMPONENT oSQLiteDSOld
   COMPONENT oPopMenuReportes
   COMPONENT oTabsMenu
   COMPONENT oBevel1
   COMPONENT oLBExEmpresa
   COMPONENT oLB_PAC
   COMPONENT oPopupMenuTools
   COMPONENT oPopupMenuClientes
   COMPONENT oPM_vsCFDI
   COMPONENT oWebDS

   DATA lYaSeCerro,oMenuFAC

   METHOD CreateForm()
   METHOD FormInitialize( oSender )

   METHOD ModArticulos( oSender, oMenu )
   METHOD SalirDelPrograma( oSender )

   METHOD RepFacturasPorCliente( oSender, oMenu )
   METHOD RepFacturasEmitidas( oSender, oMenu )
   METHOD ModPedidos( oSender )
   METHOD ModSQLite( oSender )

   METHOD ConfigurarEmpresas( oSender, nItem )
   METHOD SeleccionarEmpresa( oSender,nItem )
   METHOD ModRemisiones( oSender, nItem )
   METHOD ModReportesNew( oSender )
   METHOD ModCustomers()
   METHOD ModCargosAbonos()

   METHOD OpenFolderPDF(oSender)
   METHOD OpenFolderXML(oSender)
   METHOD OpenXml2SQL(oSender)
   METHOD OpenXml2Totales(oSender)
   METHOD ActualizaCargosAbonos(oSender)

   METHOD FormClose( oSender, @lClose )
   METHOD TabsMenuClick( oSender, nIndex, nX, nY )
   METHOD TabsMenuDrawTab( oSender, nIndex, @cText, @nImage, @nClrText, @nClrPane, nState, hDC, aRect )
   METHOD TabsMenuDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD DisenioFormatoFactura()
   METHOD ProcesarTotales()
   METHOD AbreDbfSIA()
   METHOD ModFacturacion( oSender, nX, nY )

   METHOD SalirRespaldar()
   METHOD EjecutaRespaldo()
   METHOD IntegrarFacturasPPDCxC()

ENDCLASS

#include "MenuCFDI.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormMenu

   ::oWebDS:cCryptKey := ConexionClave( 3 )
   CxCCrearTabla()

   /*
   IF ::oWebDS:Connect()
      AvisoGrande("conectado")
   ELSE
      AvisoGrande(::oWebDS:cLastError)
   ENDIF
   */

   AppData:lApagarPC:= .F.

   ::oPM_vsCFDI:aItems[1]:OnClick:= {|| ::SalirRespaldar(1) }
   ::oPM_vsCFDI:aItems[3]:OnClick:= {|| ::SalirRespaldar(2) }
   ::oPM_vsCFDI:aItems[5]:OnClick:= {|| ::SalirRespaldar(3) }
   ::oPM_vsCFDI:aItems[1]:nImage:= 1
   ::oPM_vsCFDI:aItems[3]:nImage:= 2
   ::oPM_vsCFDI:aItems[5]:nImage:= 3
   ::oPM_vsCFDI:aItems[1]:cMessage:= "Salir del Sistema"
   ::oPM_vsCFDI:aItems[3]:cMessage:= "Salir y Realizar respaldo"
   ::oPM_vsCFDI:aItems[5]:cMessage:= "Salir, Realizar respaldo y Apagar la computadora"


   ::oPopupMenuTools:aItems[1]:OnClick:= {|| GenerarPDFdeXML() }
   ::oPopupMenuTools:aItems[3]:OnClick:= {|| EmpakarPDFyXML() }
   ::oPopupMenuTools:aItems[5]:OnClick:= {|| MetaData2Xls() }
   ::oPopupMenuTools:aItems[7]:OnClick:= {|| ::OpenXml2SQL() }
   ::oPopupMenuTools:aItems[9]:OnClick:= {|| ::OpenXml2Totales() }
   ::oPopupMenuTools:aItems[11]:OnClick:= {|| ::ProcesarTotales() }
   ::oPopupMenuTools:aItems[13]:OnClick:= {|| ::IntegrarFacturasPPDCxC() }

   ::oPopupMenuTools:aItems[1]:cMessage:= "Genera archivos PDF de los achivos XML de los CFDI's"
   ::oPopupMenuTools:aItems[3]:cMessage:= "Crear archivo ZIP de xml y pdf"
   ::oPopupMenuTools:aItems[5]:cMessage:= "Convierte el Archivo MetaData del SAT a Formato Excel"
   ::oPopupMenuTools:aItems[7]:cMessage:= "Actualiza los registros de la base de datos (MySQL) con la información de los XML's"
   ::oPopupMenuTools:aItems[9]:cMessage:= "Actualiza los totales de las facturas con la información de los XML's"
   ::oPopupMenuTools:aItems[11]:cMessage:= "Recalcula los totales de las facturas"
   ::oPopupMenuTools:aItems[13]:cMessage:= "Realiza la Integración/Migración de PPD a CxC"

   ::oPopupMenuTools:aItems[1]:nImage:= 1
   ::oPopupMenuTools:aItems[3]:nImage:= 2
   ::oPopupMenuTools:aItems[5]:nImage:= 3
   ::oPopupMenuTools:aItems[7]:nImage:= 4
   ::oPopupMenuTools:aItems[9]:nImage:= 6
   ::oPopupMenuTools:aItems[11]:nImage:= 5
   ::oPopupMenuTools:aItems[13]:nImage:= 7

   ::oPopMenuReportes:aItems[1]:OnClick:= {|| ::ModReportesNew(1) }
   ::oPopMenuReportes:aItems[3]:OnClick:= {|| ::OpenFolderXML() }
   ::oPopMenuReportes:aItems[5]:OnClick:= {|| ::OpenFolderPDF() }
   // ::oPopMenuReportes:aItems[7]:OnClick:= {|| /* ::ActualizaCargosAbonos() */ }

   ::oPopMenuReportes:aItems[1]:nImage:= 1
   ::oPopMenuReportes:aItems[3]:nImage:= 2
   ::oPopMenuReportes:aItems[5]:nImage:= 3
   ::oPopMenuReportes:aItems[7]:nImage:= 4

   ::oPopMenuReportes:aItems[1]:cMessage:= "Reporte de facturas emitidas por rango de fecha"
   ::oPopMenuReportes:aItems[3]:cMessage:= "Abrir la carpeta donde estan todos los archivos XML de facturas"
   ::oPopMenuReportes:aItems[5]:cMessage:= "Abrir la carpeta donde estan todos los archivos PDF de facturas"
   ::oPopMenuReportes:aItems[7]:cMessage:= "Procesar cargos y abonos de Clientes"

   ::oPopupMenuClientes:aItems[1]:OnClick:= {|| ::ModCustomers(1) }
   ::oPopupMenuClientes:aItems[3]:OnClick:= {|| ::ModCargosAbonos()  }

   ::oPopupMenuClientes:aItems[1]:nImage:= 1
   ::oPopupMenuClientes:aItems[3]:nImage:= 2

   ::oPopupMenuClientes:aItems[1]:cMessage:= "Catálogo de clientes"
   ::oPopupMenuClientes:aItems[3]:cMessage:= "Histórico de Cargos y Abonos.. Solo facturas <PPD>"

   IF hb_FileExists("Bitmaps\logo.jpg")
     //::oImgLogo:oPicture:= TPicture():LoadFromFile("Bitmaps\logo.jpg")
     //::oImgLogo:Refresh()
   ENDIF

   ::oTabsMenu:nTabsClrPane := 0xAFD0D3
   ::oTabsMenu:nTabsClrPaneSel := 0x86B7BB
   ::oTabsMenu:nTabsClrPaneHot := 0x86B7BB
   ::oTabsMenu:nTabsClrPen := 0x5A9FA5
   ::oTabsMenu:nTabsClrTextSel := clBlack
   ::oTabsMenu:Redraw()

   IF AppData:cCFDI40=="Activado"
      ::oFlatBtn1:Show()
   ENDIF
   ::oTabsMenu:nIndex:= 1

RETURN Nil

//------------------------------------------------------------------------------
METHOD ConfigurarEmpresas( oSender, nItem ) CLASS TFormMenu

  ::oTabsMenu:lEnabled:= .F.
  IF ! ChkFormOpened( "TFormSucursales" )
     WITH OBJECT TFormSucursales():New( Self )
          :Show()
     END WITH
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ModArticulos( oSender, oMenu ) CLASS TFormMenu
  LOCAL cSQLQuery,oSQLEmpresa

  ::oTabsMenu:lEnabled:= .F.
  IF ! ChkFormOpened( "TFormItems" )
     WITH OBJECT TFormItems():New( Self )
          :Show()
     END WITH
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ModCustomers( oSender, oMenu ) CLASS TFormMenu

  ::oTabsMenu:lEnabled:= .F.
  IF ! ChkFormOpened( "TFormModClientes" )
     WITH OBJECT TFormModClientes():New( Self )
          :Show()
     END WITH
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ModCargosAbonos( oSender, oMenu ) CLASS TFormMenu
   LOCAL lPremium

   // No crear una segunda instancia del modulo.
   IF ChkFormOpened( "TFormModCxC" ) .OR. ;
      ChkFormOpened( "TFormDashBoardCxC" )
      RETURN NIL
   ENDIF

   // Solo empresas con Cuentas por Cobrar (CxCHabilitado, ModCxCUtilidades).
   IF ! CxCHabilitado()
      RETURN NIL
   ENDIF

   // La autorizacion de CxC es independiente del resto del sistema.
   IF ! CxCValidarAcceso()
      RETURN NIL
   ENDIF

   // Estructura de CxC (columna observaciones). Sin ella las pantallas fallan.
   IF ! CxCRevisarEstructura()
      RETURN NIL
   ENDIF

   // lPremium := CxCWebView2Disponible()
   lPremium:= .F.
   ::oTabsMenu:lEnabled := .F.

   IF lPremium
      ::oTabsMenu:nTabsClrPane := 0xDCCBB6
      ::oTabsMenu:nTabsClrPaneSel := 0xD6AE94
      ::oTabsMenu:nTabsClrPaneHot := 0xD6AE94
      ::oTabsMenu:nTabsClrPen := 0xCA9673
      ::oTabsMenu:nTabsClrTextSel := clBlack
      ::oTabsMenu:Redraw()
      WITH OBJECT TFormDashBoardCxC():New( Self )
         :oPagesDB:nIndex := 1
         :oBrwMaestro:SetFocus( .T. )
         :Show()
      END WITH
      ::oTabsMenu:nTabsClrPane := 0xAFD0D3
      ::oTabsMenu:nTabsClrPaneSel := 0x86B7BB
      ::oTabsMenu:nTabsClrPaneHot := 0x86B7BB
      ::oTabsMenu:nTabsClrPen := 0x5A9FA5
      ::oTabsMenu:nTabsClrTextSel := clBlack
      ::oTabsMenu:Redraw()
   ELSE
      ::oTabsMenu:nTabsClrPane := 0xAFD0D3
      ::oTabsMenu:nTabsClrPaneSel := 0x86B7BB
      ::oTabsMenu:nTabsClrPaneHot := 0x86B7BB
      ::oTabsMenu:nTabsClrPen := 0x5A9FA5
      ::oTabsMenu:nTabsClrTextSel := clBlack
      ::oTabsMenu:Redraw()
      WITH OBJECT TFormModCxC():New( Self )
         :oTF_Clientes:nIndex := 1
         :oBrwMaestro:SetFocus( .T. )
         :Show()
      END WITH
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD ModFacturacion( oSender,nItem ) CLASS TFormMenu
  LOCAL cSQLQuery,oSQLEmpresa,cTipoSoftware,lFoundTable,aTablesName,nn,aFormasPago,aDataFormasPago
  LOCAL cFinkok,nValor,lApagar,cField

  Wait_On("Actualizando las estructuras de las tablas del sistema..","Conectando..")

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='id_vendedor' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)

  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN id_vendedor VARCHAR(10) DEFAULT '0' AFTER precio"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='mail_proveedor' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)

  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN mail_proveedor VARCHAR(20) DEFAULT ''"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='mail_client_id' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)

  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN mail_client_id  VARCHAR(255) DEFAULT ''"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='mail_secret_id' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)

  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN mail_secret_id VARCHAR(255) DEFAULT ''"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='sw_token' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)

  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN sw_token TEXT NULL"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='mail_token' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)

  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN mail_token TEXT NULL"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='id_pago_cxc' AND "+;
              "TABLE_NAME='det_complemento_pagos' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)

  IF cField==NIL
     cSQLQuery:= "ALTER TABLE det_complemento_pagos "+;
                 "ADD COLUMN id_pago_cxc INT NULL AFTER uuid"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  // Indices que usa el browse de facturas al cambiar de renglon.
  RevisarIndicesFacturacion()

  cSQLQuery:= "SELECT CHARACTER_MAXIMUM_LENGTH FROM INFORMATION_SCHEMA.COLUMNS WHERE "+;
              "COLUMN_NAME='proveedor_pac' AND TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  nValor:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF nValor<=30
     cSQLQuery:= "ALTER TABLE cat_empresas MODIFY proveedor_pac VARCHAR(50)"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  lFoundTable:= .F.
  cSQLQuery:= "select table_name from INFORMATION_SCHEMA.TABLES "+ ;
              "where TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  aTablesName:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  FOR nn:= 1 TO Len( aTablesName )
      IF aTablesName[nn,1]== "cat_formaspago"
         lFoundTable:= .T.
      ENDIF
  NEXT nn
  IF !lFoundTable
     cSQLQuery:= "CREATE TABLE IF NOT EXISTS cat_formaspago "
     cSQLQuery+= "("
     cSQLQuery+= "id_formaspago VARCHAR(2) NOT NULL COLLATE utf8_spanish_ci,"
     cSQLQuery+= "nombre_pago VARCHAR(50) NOT NULL COLLATE utf8_spanish_ci,"
     cSQLQuery+= "user_bitacora VARCHAR(20),"
     cSQLQuery+= "date_bitacora DATE,"
     cSQLQuery+= "time_bitacora TIME,"
     cSQLQuery+= "PRIMARY KEY (id_formaspago) "
     cSQLQuery+= ") "
     cSQLQuery+= "COLLATE=utf8_spanish_ci "
     cSQLQuery+= "ENGINE=InnoDB;"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  lFoundTable:= .F.
  cSQLQuery:= "select table_name from INFORMATION_SCHEMA.TABLES "+ ;
              "where TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  aTablesName:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  FOR nn:= 1 TO Len( aTablesName )
      IF aTablesName[nn,1]== "mov_clientes_detalle"
         lFoundTable:= .T.
      ENDIF
  NEXT nn
  IF !lFoundTable
      TEXT INTO cSQLQuery
         CREATE TABLE mov_clientes_detalle (
            id_fila INT(11) NOT NULL AUTO_INCREMENT,
            id_empresa VARCHAR(5) NOT NULL COLLATE 'utf8mb3_spanish_ci',
            id_cliente VARCHAR(10) NOT NULL COLLATE 'utf8mb3_spanish_ci',
            rfc_cliente VARCHAR(20) NOT NULL COLLATE 'utf8mb3_spanish_ci',
            nombre_cliente VARCHAR(100) NOT NULL COLLATE 'utf8mb3_spanish_ci',
            folio_factura VARCHAR(20) NOT NULL COLLATE 'utf8mb3_spanish_ci',
            uuid VARCHAR(50) NOT NULL COLLATE 'utf8mb3_spanish_ci',
            fecha_factura DATE NOT NULL,
            forma_pago VARCHAR(10) NULL DEFAULT NULL COLLATE 'utf8mb3_spanish_ci',
            dias_credito INT(11) NULL DEFAULT NULL,
            id_vendedor INT(11) NULL DEFAULT NULL,
            fecha_movimiento DATE NULL DEFAULT NULL,
            importe_cargo DECIMAL(15,2) NULL DEFAULT '0.00',
            importe_abono DECIMAL(15,2) NULL DEFAULT '0.00',
            subtotal DECIMAL(15,2) NULL DEFAULT '0.00',
            descuento DECIMAL(15,2) NULL DEFAULT '0.00',
            iva DECIMAL(15,2) NULL DEFAULT '0.00',
            total DECIMAL(15,2) NULL DEFAULT '0.00',
            PRIMARY KEY (id_fila) USING BTREE
         )
         COLLATE='utf8mb3_spanish_ci'
         ENGINE=InnoDB
         ROW_FORMAT=DYNAMIC;
      ENDTEXT
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  lFoundTable:= .F.
  cSQLQuery:= "select table_name from INFORMATION_SCHEMA.TABLES "+ ;
              "where TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  aTablesName:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  FOR nn:= 1 TO Len( aTablesName )
      IF aTablesName[nn,1]== "mov_clientes_maestro"
         lFoundTable:= .T.
      ENDIF
  NEXT nn

  IF !lFoundTable
      TEXT INTO cSQLQuery
         CREATE TABLE mov_clientes_maestro (
            id_fila INT(11) NOT NULL AUTO_INCREMENT,
            id_empresa VARCHAR(5) NOT NULL COLLATE 'utf8mb3_spanish_ci',
            id_cliente VARCHAR(10) NOT NULL COLLATE 'utf8mb3_spanish_ci',
            rfc_cliente VARCHAR(20) NOT NULL COLLATE 'utf8mb3_spanish_ci',
            nombre_cliente VARCHAR(100) NOT NULL COLLATE 'utf8mb3_spanish_ci',
            ultima_compra DATE NULL DEFAULT NULL,
            cargos DECIMAL(20,2) NULL DEFAULT '0.00',
            abonos DECIMAL(20,2) NULL DEFAULT '0.00',
            saldo DECIMAL(20,2) NULL DEFAULT '0.00',
            PRIMARY KEY (id_fila) USING BTREE
         )
         COLLATE='utf8mb3_spanish_ci'
         ENGINE=InnoDB
         ROW_FORMAT=DYNAMIC;
      ENDTEXT
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  aFormasPago:= {"01 Efectivo", ;
                 "02 Cheque nominativo", ;
                 "03 Transferencia electrónica de fondos", ;
                 "04 Tarjeta de crédito", ;
                 "05 Monedero electrónico", ;
                 "06 Dinero electrónico", ;
                 "08 Vales de despensa", ;
                 "12 Daciï¿½n en pago", ;
                 "13 Pago por subrogación", ;
                 "14 Pago por consignación", ;
                 "15 Condonación", ;
                 "17 Compensación", ;
                 "23 Novación", ;
                 "24 Confusión", ;
                 "25 Remisión de deuda", ;
                 "26 Prescripción o caducidad", ;
                 "27 A satisfacción del acreedor", ;
                 "28 Tarjeta de débito", ;
                 "29 Tarjeta de servicios", ;
                 "99 Por definir"}
  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
  aDataFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  IF Len(aDataFormasPago)=0
     FOR nn:= 1 TO Len( aFormasPago )
         cSQLQuery:= "INSERT INTO cat_formaspago (id_formaspago,nombre_pago) "
         cSQLQuery+= "VALUE( '"+SubStr(aFormasPago[nn],1,2) + "','" + SubStr(aFormasPago[nn],4)+"' )"
         AppData:oMySQLMain:Execute(cSQLQuery)
     NEXT nn
  ENDIF

  cSQLQuery:= "SELECT CHARACTER_MAXIMUM_LENGTH FROM INFORMATION_SCHEMA.COLUMNS WHERE "+;
              "COLUMN_NAME='id_usocfdi' AND TABLE_NAME='cat_usocfdi_sat' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  nValor:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF nValor < 4
     cSQLQuery:= "ALTER TABLE cat_usocfdi_sat MODIFY id_usocfdi VARCHAR(4)"
     AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  Wait_Off()

  ::oTabsMenu:lEnabled:= .F.

  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
              "id_empresa='" + AppData:cIDCompany + "'"

  // Si tipo_factura viene NULL o vacio, se decide por tipo_empresa.
  cTipoSoftware:= TipoSoftwareEmpresa( AppData:oMySQLMain:QueryValue( cSQLQuery ) )

  IF cTipoSoftware=="OT" .OR. cTipoSoftware=="OG"
     IF AppData:cRentas=="RENTA"
        IF ! ChkFormOpened( "TFormFacturasBudget" )
           WITH OBJECT ::oMenuFAC:= TFormFacturasBudget():New(Self)
                :Show()
           END WITH
        ENDIF
     ELSE
        lApagar:= .F.
        IF ! ChkFormOpened( "TFormFacturasOG" )
           WITH OBJECT TFormFacturasOG():New(Self)
                :Show()
                IF :nModalResult == mrOK
                ENDIF
           END WITH
        ENDIF
     ENDIF
     ::SetFocus(.T.)

  ELSEIF cTipoSoftware=="SIA"
        // ::oFlatBtn2:HIde()
      WaitOnMeter("Actualizando Tablas del Sistema y Abriendo DBFs SIA","Conectando..", 34 )
      IF AppData:oNtxDataSource==NIL
         WITH OBJECT AppData:oNtxDataSource := TNtxDataSource():New( Self )
            :lOptimize := .F.
            :nLockScheme := dlCLIP
            :nMemoSize := 64
            :Create()
         END
         WITH OBJECT AppData:oDbfFacturaD := TDbfDataSet():Create( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         WITH OBJECT AppData:oDbfRemisionM := TDbfDataSet():Create( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         WITH OBJECT AppData:oDbfRemisionD := TDbfDataSet():Create( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         WITH OBJECT AppData:oDbfClientes := TDbfDataSet():Create( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         WITH OBJECT AppData:oDbfDSCajas := TDbfDataSet():Create( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         WITH OBJECT AppData:oDbfDSItems := TDbfDataSet():New( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         ::AbreDbfSIA()
     ENDIF
     IF ! ChkFormOpened( "TFormFacturaSIA" )
        // Control de credito etapa 2: con usuarios activos, PIN de quien abre
        // Facturas (el VENDEDOR solo ve lo suyo). Sin usuarios no pide nada.
        Wait_Off()
        IF IdentificarUsuarioPantalla( "FACTURAS", "Facturación - PIN de usuario" )
        // El Wait_Off de arriba (para pedir el PIN) quita la barra de avance
        // y FormInitialize la usa: se vuelve a mostrar antes de abrir.
        WaitOnMeter("Actualizando Tablas del Sistema y Abriendo DBFs SIA","Conectando..", 34 )
        WITH OBJECT ::oMenuFAC:= TFormFacturaSIA():New(Self)
             :nShowMode:= smMAXIMIZE
             :Show()
        END WITH
        ENDIF
     ENDIF
     Wait_Off()
  ELSEIF cTipoSoftware=="SOS"
     IF ! ChkFormOpened( "TFormFacturaSOS" )
        WITH OBJECT ::oMenuFAC:= TFormFacturaSOS():New(Self)
             :Show()
        END WITH
     ENDIF
  ELSEIF cTipoSoftware=="FYV" .OR. cTipoSoftware=="ROZEP"
     IF AppData:cRentas=="RENTA"
        IF ! ChkFormOpened( "TFormFacturasBudget" )
           WITH OBJECT ::oMenuFAC:= TFormFacturasBudget():New(Self)
                :Show()
           END WITH
        ENDIF
     ELSE
        IF ! ChkFormOpened( "TFormFacturaRozep" )
           WITH OBJECT ::oMenuFAC:= TFormFacturaRozep():New(Self)
                :Show()
           END WITH
        ENDIF
     ENDIF
  ELSEIF cTipoSoftware=="RECIBOS"
     /*
        IF ! ChkFormOpened( "TFormFacturaHonorarios" )
           WITH OBJECT ::oMenuFAC:= TFormFacturaHonorarios():New(Self)
                :Show()
           END WITH
        ENDIF
     */
  ELSEIF cTipoSoftware=="BUDGET"
     IF ! ChkFormOpened( "TFormFacturasBudget" )
        WITH OBJECT ::oMenuFAC:= TFormFacturasBudget():New(Self)
             :Show()
        END WITH
     ENDIF
  ELSEIF cTipoSoftware=="MEDS"
     /*
     IF ! ChkFormOpened( "TFormFacturasMedicos" )
        WITH OBJECT ::oMenuFAC:= TFormFacturasMedicos():New(Self)
             :Show()
        END WITH
     ENDIF
     */
  ELSE
     IF ! ChkFormOpened( "TFormFacturaGeneral" )
        WITH OBJECT ::oMenuFAC:= TFormFacturaGeneral():New(Self)
             :Show()
        END WITH
     ENDIF
  ENDIF
  ::SetFocus(.T.)
  ::oTabsMenu:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD AbreDbfSIA() CLASS TFormMenu
   LOCAL cSQLQuery,cPathDBF,cPathNTX,cID_Caja,nHd

   cSQLQuery:= "SELECT sia_dbf FROM cat_empresas "+ ;
               "WHERE id_empresa='" + AppData:cIDCompany + "'"
   cPathDBF:= AppData:oMySQLMain:QueryValue( cSQLQuery )

   cSQLQuery:= "SELECT sia_ntx FROM cat_empresas "+ ;
               "WHERE id_empresa='" + AppData:cIDCompany + "'"
   cPathNTX:= AppData:oMySQLMain:QueryValue( cSQLQuery )

   IF !Empty( AllTrim(cPathDBF) )
		// Si la unidad de red (Z:) quedo desconectada, la reconecta.
		IF !RutaSIADisponible( cPathDBF )
			// MsgStop( "NO SE PUEDE TENER ACCESO A LA RUTA ESPECIFICADA DE SISTEMA <SIA>.."+CRLF+AllTrim(cPathDBF))
			return ( .F. )
		ENDIF

      AppData:oNtxDataSource:cConnect:= AllTrim(cPathDBF)

      IF HB_FileExists( AllTrim(cPathDBF)+"\SIACARTI.DBF"  )
         WITH OBJECT AppData:oDbfDSItems
             :oDataSource:= AppData:oNtxDataSource
             :cName:= "SIACARTI.DBF"
             IF File( AllTrim(cPathDBF) + "\SIACARTI.NTX" ) .AND. ;
                File( AllTrim(cPathDBF) + "\SIACART2.NTX" ) .AND. ;
                File( AllTrim(cPathDBF) + "\SIACART3.NTX" ) .AND. ;
                File( AllTrim(cPathDBF) + "\SIACART4.NTX" )
                :aIdxFiles:= { AllTrim(cPathDBF) + "\SIACARTI.NTX", ;
                               AllTrim(cPathDBF) + "\SIACART2.NTX", ;
                               AllTrim(cPathDBF) + "\SIACART3.NTX", ;
                               AllTrim(cPathDBF) + "\SIACART4.NTX" }
             ENDIF
             :lOpen:= .T.
             :OrdSetFocus(1)
         END WITH
      ELSE
         WITH OBJECT AppData:oDbfDSItems
             :oDataSource:= AppData:oNtxDataSource
             :cName:= "SIACLIBR.DBF"
             IF File( AllTrim(cPathDBF) + "\SIACLIBR.NTX" )
                :aIdxFiles:= { AllTrim(cPathDBF) + "\SIACLIBR.NTX", ;
                               AllTrim(cPathDBF) + "\SIACLIB3.NTX"}
             ENDIF
             :lOpen:= .T.
             :OrdSetFocus(1)
         END WITH
      ENDIF
      IF File( AllTrim(cPathDBF)+"\SIACCLIE.DBF"  )
         WITH OBJECT AppData:oDbfClientes
             :oDataSource:= AppData:oNtxDataSource
             :cName:= "SIACCLIE.DBF"
             IF File( AllTrim(cPathNTX) + "\SIACCLIE.NTX" ) .AND. ;
                File( AllTrim(cPathNTX) + "\SIACCLI2.NTX" ) .AND. ;
                File( AllTrim(cPathNTX) + "\SIACCLI3.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIACCLIE.NTX", ;
                                 AllTrim(cPathNTX) + "\SIACCLI2.NTX", ;
                                 AllTrim(cPathNTX) + "\SIACCLI3.NTX" }
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     IF File( AllTrim(cPathDBF)+"\SIACCAJA.DBF"  )
        WITH OBJECT AppData:oDbfDSCajas
             :oDataSource:= AppData:oNtxDataSource
             :cName:= "SIACCAJA.DBF"
             IF File( AllTrim(cPathNTX) + "\SIACCAJA.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIACCAJA.NTX" }
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     IF File( AllTrim(cPathDBF)+"\SIADVENT.DBF" )
        WITH OBJECT AppData:oDbfFacturaD
             :oDataSource:= AppData:oNtxDataSource
             :cName:= "SIADVENT.DBF"
             IF File( AllTrim(cPathNTX) + "\SIADVENT.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIADVENT.NTX" }
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     IF File( AllTrim(cPathDBF)+"\SIAMVENT.DBF" )
        WITH OBJECT AppData:oDbfRemisionM
             :oDataSource:= AppData:oNtxDataSource
             :cName:= "SIAMVENT.DBF"
             IF File( AllTrim(cPathNTX) + "\SIAMVENT.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIAMVENT.NTX",;
                               AllTrim(cPathNTX) + "\SIAMVEN2.NTX",;
                               AllTrim(cPathNTX) + "\SIAMVEN3.NTX"}
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
     IF File( AllTrim(cPathDBF)+"\SIADVENT.DBF" )
        WITH OBJECT AppData:oDbfRemisionD
             :oDataSource:= AppData:oNtxDataSource
             :cName:= "SIADVENT.DBF"
             IF File( AllTrim(cPathNTX) + "\SIADVENT.NTX" )
                :aIdxFiles:= { AllTrim(cPathNTX) + "\SIADVENT.NTX"}
             ENDIF
             :lOpen:= .T.
        END WITH
     ENDIF
   ELSE
      DBCloseAll()
      ::Close()
      AvisoGrande("ES NECESARIO SELECCIONAR LA RUTA DE LOS ARCHIVOS DBF's", "CFDI 4.0")
      RETURN .F.
   ENDIF

  RETURN NIL

//------------------------------------------------------------------------------
METHOD RepFacturasEmitidas( oSender, oMenu ) CLASS TFormMenu

  IF ! ChkFormOpened( "TFormRepMensual" )
     WITH OBJECT TFormRepMensual():New( Self )
          :lPorCliente:= .F.
          :ShowModal()
     END WITH
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD RepFacturasPorCliente( oSender, oMenu ) CLASS TFormMenu

  IF ! ChkFormOpened( "TFormRepMensual" )
     WITH OBJECT TFormRepMensual():New( Self )
          :lPorCliente:= .T.
          :ShowModal()
     END WITH
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ModPedidos( oSender ) CLASS TFormMenu
  LOCAL cSQLQuery,cTipoSoftware

  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
              "id_empresa='" + AppData:cIDCompany + "'"

  // Si tipo_factura viene NULL o vacio, se decide por tipo_empresa.
  cTipoSoftware:= TipoSoftwareEmpresa( AppData:oMySQLMain:QueryValue( cSQLQuery ) )

  IF cTipoSoftware=="OT" .OR. cTipoSoftware=="OG"
  ELSE
     IF ::oMenuFAC!=NIL
        ::oMenuFAC:Close()
        ::oMenuFAC:= NIL
     ENDIF
  ENDIF
  ::oTabsMenu:lEnabled:= .F.
  IF ! ChkFormOpened( "TFormPedidos" )
     WITH OBJECT TFormPedidos():New( Self )
          :Show()
     END WITH
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD SeleccionarEmpresa( oSender ) CLASS TFormMenu
  LOCAL oForm, nForms, aForms
  LOCAL nAscan, cSelect, aEmpresa, cDomicilio

  aForms:= Application:oMainForm:oMdiClient:aForms
  nForms:= Len( aForms )
  IF nForms > 0
     Application:oMainForm:oMdiClient:CloseAll()
  ENDIF
  AppData:oMySQLCFDI:= NIL
  AppData:oDSOreGTouch:= NIL
  AppData:oMySQLMain:= NIL

  IF TFormAcceso():New( Application ):ShowModal() != mrOK
      Application:oMainForm:Close()
  ELSE
      cSelect:= "SELECT nif,nombre,domicilio,pais FROM cat_empresas "+ ;
                "WHERE id_empresa='" + AppData:cIdCompany + "'"
      aEmpresa:= AppData:oMySQLMain:QueryArray( cSelect )
      cDomicilio:= "<"+aEmpresa[1,1]+"> "+aEmpresa[1,2]+" "
      cDomicilio+= aEmpresa[1,3]
      Application:oMainForm:oSBMain:aItems[2]:cText:= "<" + AppData:cIdCompany + "> " + AppData:cNameCompany
      Application:oMainForm:oLBExEmpresa:cText:= cDomicilio
      Application:oMainForm:SetFocus()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ModRemisiones( oSender, nItem ) CLASS TFormMenu
  LOCAL lFoundTable,cSQLQuery,nn,aTablesName

  lFoundTable:= .F.
  cSQLQuery:= "SELECT table_name from INFORMATION_SCHEMA.TABLES "+ ;
              "where TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  aTablesName:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  FOR nn:= 1 TO Len( aTablesName )
      IF aTablesName[nn,1]== "remisiones_historico"
         lFoundTable:= .T.
      ENDIF
  NEXT nn
  IF !lFoundTable
     MsgBoxOG( "Tabla de remisiones",;
               "No se encuentra la tabla de remisiones en la Base de Datos")
     RETURN .F.
  ENDIF
  // Control de credito etapa 2: con usuarios activos, PIN de quien abre Remisiones
  // (el VENDEDOR solo ve lo suyo). Sin usuarios no pide nada.
  IF ! ChkFormOpened( "TFormRemisiones" ) .AND. ;
     ! IdentificarUsuarioPantalla( "REMISIONES", "Remisiones - PIN de usuario" )
     RETURN .F.
  ENDIF
  ::oTabsMenu:lEnabled:= .F.
  IF ! ChkFormOpened( "TFormRemisiones" )

      IF AppData:oNtxDataSource==NIL
         WITH OBJECT AppData:oNtxDataSource := TNtxDataSource():New( Self )
            :lOptimize := .F.
            :nLockScheme := dlCLIP
            :nMemoSize := 64
            :Create()
         END
         WITH OBJECT AppData:oDbfFacturaD := TDbfDataSet():Create( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         WITH OBJECT AppData:oDbfRemisionM := TDbfDataSet():Create( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         WITH OBJECT AppData:oDbfRemisionD := TDbfDataSet():Create( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         WITH OBJECT AppData:oDbfClientes := TDbfDataSet():Create( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         WITH OBJECT AppData:oDbfDSCajas := TDbfDataSet():Create( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         WITH OBJECT AppData:oDbfDSItems := TDbfDataSet():New( Self )
            :oDataSource := AppData:oNtxDataSource
            :cProcess := "SIA"
            :Create()
         END
         ::AbreDbfSIA()
     ENDIF
     Wait_On("Recuperando histórico de Remisiones del servidor..","Conectando..")
     WITH OBJECT TFormRemisiones():New( Self )
          :Show()
     END WITH
  ENDIF
  // Sin ::SetFocus() del menu: Remisiones no es ventana MDI y el menu le quitaba
  // el cursor al abrirla (F2 y Enter no hacian nada hasta dar clic en la lista).

RETURN Nil

//------------------------------------------------------------------------------
METHOD SalirDelPrograma( oSender ) CLASS TFormMenu
   ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD ModReportesNew( nItem ) CLASS TFormMenu
// Facturas por Perï¿½odo
// Facturas por Clientes
// Facturas Canceladas

   DO CASE
   CASE nItem == 1
        WITH OBJECT TFormRepMensual():New( Self )
             :lPorCliente:= .F.
             :ShowModal()
        END WITH
      CASE nItem == 2
           WITH OBJECT TFormRepMensual():New( Self )
                :oFolder1:nIndex:= 1
                :lPorCliente:= .T.
                :ShowModal()
           END WITH
      CASE nItem == 3
           WITH OBJECT TFormRepMensual():New( Self )
                :lPorCliente:= .F.
                :lFacsCanceladas:= .T.
                :oFolder1:nIndex:= 1
                :ShowModal()
           END WITH
      CASE nItem == 4
           ::GenerarPDFdeXML()
   ENDCASE
   ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD OpenFolderPDF( oSender ) CLASS TFormMenu
  LOCAL cDirPDF,cNameDIR,cRFC_Emisor,cSQLQuery

  cSQLQuery  := "SELECT nif FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cRFC_Emisor:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  cNameDIR:= Application:cDirectory + "EMPRESAS"
  cNameDIR:= cNameDIR + "\" + AllTrim( cRFC_Emisor )
  cNameDIR:= cNameDIR + "\SAT"

  cDirPDF:= cNameDIR + "\PDF"

  ShellExecute(, "explore", cDirPDF,,, SW_SHOWNORMAL)

RETURN Nil

//------------------------------------------------------------------------------
METHOD OpenFolderXML( oSender ) CLASS TFormMenu
  LOCAL cDirXML,cNameDIR,cRFC_Emisor,cSQLQuery

  cSQLQuery  := "SELECT nif FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cRFC_Emisor:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  cNameDIR:= Application:cDirectory + "EMPRESAS"
  cNameDIR:= cNameDIR + "\" + AllTrim( cRFC_Emisor )
  cNameDIR:= cNameDIR + "\SAT"

  cDirXML:= cNameDIR + "\XML"

  ShellExecute(, "explore", cDirXML,,, SW_SHOWNORMAL)

RETURN Nil

//------------------------------------------------------------------------------
FUNCTION ChkFormOpened( cNameForm )
  local nAscan
  Local aForms := Application:aForms

  nAscan := aScan( aForms , {|o| o:ClassName() == cNameForm } )
  If nAscan > 0
     aForms[nAscan]:SetFocus()
  ENDIF

  RETURN ( nAscan > 0 )

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormMenu

   // RespaldoMariaDB_Ejecutar()     // respaldo automatico de la base de datos antes de salir
   ::End()
   Application:Terminate()
   QUIT

RETURN Nil

//------------------------------------------------------------------------------
METHOD TabsMenuClick( oSender, nIndex, nX, nY ) CLASS TFormMenu

   IF nIndex == -1
      InfoGrande( "New tab required!" )
   ENDIF
   IF nIndex == 2
      ::ShowPopupMenu( ::oPopupMenuClientes,nX-80,nY+23)
   ENDIF
   IF nIndex == 8
      ::ShowPopupMenu( ::oPopMenuReportes,nX-80,nY+23)
   ENDIF
   IF nIndex == 10
      ::ShowPopupMenu( ::oPopupMenuTools,nX-80,nY+23)
   ENDIF
   IF nIndex == 11
      ::ShowPopupMenu( ::oPM_vsCFDI,nX-80,nY+23)
   ENDIF


RETURN Nil

//------------------------------------------------------------------------------
METHOD TabsMenuDrawTab( oSender, nIndex, cText, nImage, nClrText, nClrPane, nState, hDC, aRect ) CLASS TFormMenu
   LOCAL hBrush
   LOCAL aColors := {0x737373, 0x4986E7, 0x16A765, 0xE9B330, 0xA479E2, 0x930093, 0xFF8080, 0x0080FF, 0xFF8000, 0xDE38DA, 0x76C056 }

   IF (nState == tsHOT .OR. nState == tsSELECTED) .AND. nIndex > 0
      // nImage += 5
      hBrush := CreateSolidBrush( aColors[ nIndex ] )
      FillRect( hDC, { aRect[ rtLEFT ], aRect[ rtTOP ], aRect[ rtRIGHT ], aRect[ rtTOP ] + 3 }, hBrush )
      DeleteObject( hBrush )
      aRect[ rtTOP ] += 5
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD TabsMenuDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormMenu
  AvisoGrande("UN CLICK ES SUFICIENTE!!")
RETURN Nil

#include "fastreph.ch"
//------------------------------------------------------------------------------
METHOD DisenioFormatoFactura()
RETURN NIL

//------------------------------------------------------------------------------
METHOD ProcesarTotales() CLASS TFormMenu

  WITH OBJECT TFomrProcesarTotales():New(Self)
       :Show()
  END WITH

  RETURN NIL

//------------------------------------------------------------------------------
METHOD ActualizaCargosAbonos() CLASS TFormMenu
  LOCAL oSQLFacturas,oSQLCargos,oSQLAbonos,oSQLPagos,oSQLMaestro,cSQLQuery,oSQLCliente

  cSQLQuery:= "SELECT * FROM facturas_historico "+;
              "WHERE forma_pago='99' AND metodo_pago='PPD' AND NOT (uuid IS NULL OR uuid = '') AND "+;
              "YEAR(fecha_factura)>='2025' ORDER BY fecha_factura"

  oSQLFacturas:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLFacturas:nCursorLocation:= adUseClient
  oSQLFacturas:nCursorType:= adOpenDynamic
  oSQLFacturas:nLockType:= adLockOptimistic
  oSQLFacturas:Open()
  oSQLFacturas:GoTop()

  WaitOnMeter("Actualizando CARGOS de facturas a crédito..","Conectando..", oSQLFacturas:RecCount() )

  DO WHILE !oSQLFacturas:EoF()
     ++AppData:oWaitOnMeter:nValue

     cSQLQuery:= "SELECT * FROM mov_clientes_maestro WHERE rfc_cliente='"+oSQLFacturas:rfc_cliente+"'"
     oSQLMaestro:= AppData:oMySQLMain:Query( cSQLQuery )
     oSQLMaestro:nCursorLocation:= adUseClient
     oSQLMaestro:nCursorType:= adOpenDynamic
     oSQLMaestro:nLockType:= adLockOptimistic
     oSQLMaestro:Open()

     IF oSQLMaestro:RecCount()==0
        oSQLMaestro:AddNew()
        oSQLMaestro:id_empresa    := oSQLFacturas:id_empresa
        oSQLMaestro:id_cliente    := oSQLFacturas:id_cliente
        oSQLMaestro:rfc_cliente   := oSQLFacturas:rfc_cliente
        oSQLMaestro:nombre_cliente:= oSQLFacturas:nom_cliente
        oSQLMaestro:ultima_compra := oSQLFacturas:fecha_factura
        oSQLMaestro:cargos        := oSQLFacturas:total
        oSQLMaestro:abonos        := 0
        oSQLMaestro:saldo         := oSQLFacturas:total
        oSQLMaestro:UpDate()
     ELSE
        oSQLMaestro:Edit()
        oSQLMaestro:ultima_compra:= oSQLFacturas:fecha_factura
        oSQLMaestro:cargos:= oSQLMaestro:cargos + oSQLFacturas:total
        oSQLMaestro:abonos:= 0
        oSQLMaestro:saldo := oSQLMaestro:saldo + oSQLFacturas:total
        oSQLMaestro:UpDate()
     ENDIF

     cSQLQuery:= "SELECT * FROM mov_clientes_detalle WHERE "+;
                 "folio_factura='" + oSQLFacturas:folio_factura       + "' AND "+;
                 "fecha_factura='" + DToS(oSQLFacturas:fecha_factura) + "' AND "+;
                 "rfc_cliente='"   + oSQLFacturas:rfc_cliente         + "' AND "+;
                 "id_cliente='"    + oSQLFacturas:rfc_cliente          + "'"

     oSQLCargos:= AppData:oMySQLMain:Query( cSQLQuery )
     oSQLCargos:nCursorLocation:= adUseClient
     oSQLCargos:nCursorType:= adOpenDynamic
     oSQLCargos:nLockType:= adLockOptimistic
     oSQLCargos:Open()

     IF oSQLCargos:RecCount()==0
        IF !Empty(oSQLFacturas:uuid) .AND. oSQLFacturas:uuid!=NIL
           oSQLCargos:AddNew()
           oSQLCargos:id_empresa   := oSQLFacturas:id_empresa
           oSQLCargos:id_cliente   := oSQLFacturas:id_cliente
           oSQLCargos:rfc_cliente  := oSQLFacturas:rfc_cliente
           oSQLCargos:folio_factura:= oSQLFacturas:folio_factura
           oSQLCargos:uuid         := oSQLFacturas:uuid
           oSQLCargos:fecha_factura:= oSQLFacturas:fecha_factura
           oSQLCargos:forma_pago   := oSQLFacturas:forma_pago
           oSQLCargos:dias_credito := oSQLFacturas:dias_credito
           oSQLCargos:id_vendedor  := oSQLFacturas:id_vendedor
           oSQLCargos:fecha_movimiento:= Date()
           oSQLCargos:importe_cargo:= oSQLFacturas:total
           oSQLCargos:importe_abono:= 0
           oSQLCargos:subtotal     := oSQLFacturas:sumatoria
           oSQLCargos:descuento    := oSQLFacturas:descuentos
           oSQLCargos:iva          := oSQLFacturas:iva
           oSQLCargos:total        := oSQLFacturas:total
           oSQLCargos:UpDate()
        ENDIF
     ENDIF
     oSQLFacturas:Skip()
  ENDDO
  Wait_Off()

  cSQLQuery:= "SELECT * FROM mov_clientes_detalle WHERE importe_cargo>'0' ORDER BY rfc_cliente"

  oSQLCargos:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLCargos:nCursorLocation:= adUseClient
  oSQLCargos:nCursorType:= adOpenDynamic
  oSQLCargos:nLockType:= adLockOptimistic
  oSQLCargos:Open()
  oSQLCargos:GoTop()
  WaitOnMeter("Actualizando ABONOS complementos de pagos..","Conectando..", oSQLCargos:RecCount() )
  oSQLCargos:GoTop()
  DO WHILE !oSQLCargos:EoF()

     cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE uuid='"+oSQLCargos:uuid+"'"
     oSQLPagos:= AppData:oMySQLMain:Query( cSQLQuery )
     oSQLPagos:nCursorLocation:= adUseClient
     oSQLPagos:nCursorType:= adOpenDynamic
     oSQLPagos:nLockType:= adLockOptimistic
     oSQLPagos:Open()

     IF oSQLPagos:RecCount()>0

        ++AppData:oWaitOnMeter:nValue

        cSQLQuery:= "SELECT * FROM mov_clientes_detalle WHERE uuid='"+ oSQLPagos:uuid+"'"
        oSQLAbonos:= AppData:oMySQLMain:Query( cSQLQuery )
        oSQLAbonos:nCursorLocation:= adUseClient
        oSQLAbonos:nCursorType:= adOpenDynamic
        oSQLAbonos:nLockType:= adLockOptimistic
        oSQLAbonos:Open()

        IF oSQLAbonos:RecCount()==0
           oSQLAbonos:AddNew()
           oSQLAbonos:id_empresa   := oSQLPagos:id_empresa
           oSQLAbonos:id_cliente   := oSQLCargos:id_cliente
           oSQLAbonos:rfc_cliente  := oSQLCargos:rfc_cliente
           oSQLAbonos:fecha_factura:= IF( oSQLPagos:fecha_pago!=NIL .OR. !Empty(oSQLPagos:fecha_pago), ;
                                          oSQLPagos:fecha_pago,oSQLPagos:fecha_factura)
           oSQLAbonos:folio_factura:= oSQLPagos:folio_interno
           oSQLAbonos:uuid         := oSQLPagos:uuid
           oSQLAbonos:forma_pago   := oSQLPagos:forma_pago
           oSQLAbonos:dias_credito := 0   // oSQLPagos:forma_pago
           oSQLAbonos:id_vendedor  := ""  // oSQLPagos:id_vendedor
           oSQLAbonos:fecha_movimiento:= Date()
           oSQLAbonos:importe_cargo:= 0
           oSQLAbonos:importe_abono:= oSQLPagos:importe_pago
           oSQLAbonos:subtotal     := oSQLPagos:subtotal_pago
           oSQLAbonos:descuento    := 0
           oSQLAbonos:iva          := oSQLPagos:iva_pago
           oSQLAbonos:total        := oSQLPagos:importe_pago
           oSQLAbonos:UpDate()

           cSQLQuery:= "SELECT * FROM mov_clientes_maestro WHERE rfc_cliente='"+oSQLCargos:rfc_cliente+"'"
           oSQLMaestro:= AppData:oMySQLMain:Query( cSQLQuery )
           oSQLMaestro:nCursorLocation:= adUseClient
           oSQLMaestro:nCursorType:= adOpenDynamic
           oSQLMaestro:nLockType:= adLockOptimistic
           oSQLMaestro:Open()
           IF oSQLMaestro:RecCount()>0
              oSQLMaestro:Edit()
              oSQLMaestro:abonos:= oSQLMaestro:abonos + oSQLPagos:importe_pago
              oSQLMaestro:saldo := oSQLMaestro:cargos - (oSQLMaestro:abonos + oSQLPagos:importe_pago)
              oSQLMaestro:UpDate()
           ENDIF
        ENDIF
     ENDIF
     oSQLCargos:Skip()

  ENDDO
  oSQLCargos:= NIL
  oSQLAbonos:= NIL
  oSQLCliente:= NIL
  oSQLPagos:= NIL
  oSQLMaestro:= NIL
  Wait_Off()

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION Var2Str( xValue )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cType  := ValType( xValue )
  LOCAL cValue := "''"

  DO CASE
  CASE cType == "C"
     cValue := "'" + xValue + "'"
  CASE cType == "N"
     cValue := AllTrim( hb_CStr( xValue ) )
  CASE cType == "L"
     cValue := IIf( xValue, 'True', 'False' )
  CASE cType == "D"
     cValue := "'" + DToC( xValue ) + "'"
  ENDCASE

  RETURN cValue

// ---------------------------------------------------------------------------------------------------------------
FUNCTION RecordLock(cAlias,nSecs,lEspera)
/*-----------------------------------------------------------------------------------------------*/
  LOCAL lVret := .F.
  LOCAL lError := .F.
  LOCAL nTimer , oSay ,oFont

  IF cAlias = NIL
     cAlias:= Alias( Select() )
  ENDIF
  IF nSecs = NIL
     nSecs := 5
  ENDIF
  IF lEspera = NIL
     lEspera := .T.
  ENDIF
  nTimer := SECONDS() + nSecs
  DO WHILE  !lError
     lError := (cAlias)->(RLOCK())
     IF lError
        lVret := .T.
     ELSE
        IF !lEspera
           IF SECONDS() >= nTimer
              IF MsgRetryCancel("No se encuentra disponible el registro.. Ocupado por otro usuario" ,"Aviso del Sistema")
                 nTimer := SECONDS() + nSecs
              ELSE
                 lError := .T.
              ENDIF
           ENDIF
        ELSE
           InfoGrande( "No se encuentra disponible el registro.. Ocupado por otro usuario", "Aviso del Sistema")
           nTimer := SECONDS() + nSecs
        ENDIF
     ENDIF
  ENDDO
  RETURN (lVret)

//------------------------------------------------------------------------------
FUNCTION ChkPassword( oSender )
   LOCAL lRetorno

   lRetorno:= .F.
   WITH OBJECT TFormPassword():New()
        :ShowModal()
        IF :nModalResult == mrOK
           IF :oEditPassword:value == CxCPasswordInicial()
              lRetorno:= .T.
           ENDIF
        ENDIF
   END WITH

   RETURN lRetorno

//------------------------------------------------------------------------------
FUNCTION ChkAutorizacion( oSender )
   LOCAL lRetorno

   lRetorno:= .F.
   WITH OBJECT TFormPassword():New()
        :ShowModal()
        IF :nModalResult == mrOK
           IF :oEditPassword:value == CxCPasswordInicial()
              lRetorno:= .T.
           ENDIF
        ENDIF
   END WITH

   RETURN lRetorno

//------------------------------------------------------------------------------
FUNCTION CxCPasswordInicial()
RETURN "GML112026"

//------------------------------------------------------------------------------
METHOD ModSQLite( oSender ) CLASS TFormMenu
  LOCAL cSQLQuery, aTablas, aCampos, aHeaders

  aTablas:={}
  aCampos:= {}
  cSQLQuery:= "select name from sqlite_master where type = 'table'"
  // AppData:oMySQLMain:Execute(cSQLQuery,,aTablas)
  aTablas:= AppData:oMySQLMain:QueryArray(cSQLQuery,@aHeaders)
  MsgArray( aTablas, aHeaders )

  // AppData:oMySQLMain:Execute("pragma table_info(mov_facturas)",,aCampos)
  cSQLQuery:= "pragma table_info(mov_facturas)"
  aCampos:= AppData:oMySQLMain:QueryArray(cSQLQuery,@aHeaders)
  MsgArray( aCampos, aHeaders )

  aCampos:= ListaCampos("mov_facturas", "SQLITE")

RETURN NIL

//------------------------------------------------------------------------------
METHOD OpenXml2SQL(nProceso)  CLASS TFormMenu
  LOCAL cPathXMLPortal,aXMLs,nFiles

  cPathXMLPortal:= ""
  WITH OBJECT TFormXML2SQL():New(Application:oActiveform)
       :cText:= "Importar XML's a la base de datos MySQL"
       :oCbxMeses:SetFocus(.T.)
       :oCbxMeses:Redraw()
       :ShowModal()
       IF :nModalResult=mrOK
          IF !Empty(:oED_PathFolder:value)
              cPathXMLPortal:= AllTrim( :oED_PathFolder:Value )
          ENDIF
       ENDIF
       :End()
       :oParent:End()
  END WITH
  IF !Empty(cPathXMLPortal)
     aXMLs:= hb_DirScan( cPathXMLPortal, "*.XML" )
     nFiles:= Len(aXMLs)
     IF nFiles==0
        AvisoGrande("No existen archivos XML en la carpeta seleccionada..")
        RETURN NIL
     ENDIF
     WaitOnMeter("Registrando facturas XMLs timbrados","XML 2 SQL",nFiles )
     Appdata:oWaitOnMeter:nValue:= 0
     LeerArchivosXML(aXMLs,cPathXMLPortal,1)
     Wait_Off()
     ::SetFocus(.T.)
     AvisoGrande("PROCESO REALIZADO!.. Se verificaron "+AllTrim(Str( Len(aXMLs) ))+ " facturas"  )
ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD OpenXml2Totales(nProceso)  CLASS TFormMenu    //
  LOCAL cPathXMLPortal,aXMLs,nFiles

  cPathXMLPortal:= ""
  WITH OBJECT TFormXML2SQL():New(Application:oActiveform)
       :cText:= "Actualizar los <TOTALES> de los XMLs a El histórico de facturas"
       :oCbxEjercicio:SetFocus(.T.)
       :ShowModal()
       IF :nModalResult=mrOK
          IF !Empty(:oED_PathFolder:value)
              cPathXMLPortal:= AllTrim( :oED_PathFolder:Value )
          ENDIF
       ENDIF
       :End()
       :oParent:End()
  END WITH
  IF !Empty(cPathXMLPortal)
     aXMLs:= hb_DirScan( cPathXMLPortal, "*.XML" )
     nFiles:= Len(aXMLs)
     IF nFiles==0
        AvisoGrande("No existen archivos XML en la carpeta seleccionada..")
        RETURN NIL
     ENDIF
     WaitOnMeter("Actalizando facturas con Totales de los XMLs timbrados","XML 2 SQL",nFiles )
     Appdata:oWaitOnMeter:nValue:= 0
     LeerArchivosXML(aXMLs,cPathXMLPortal,2)
     Wait_Off()
     ::SetFocus(.T.)
     AvisoGrande("PROCESO REALIZADO!.. Se verificaron "+AllTrim(Str( Len(aXMLs) ))+ " facturas"  )
ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD SalirRespaldar(nApagar) CLASS TFormMenu
   LOCAL oSQLVentas,oSQLFacturas,cSQLQuery,cValor,cCommand

   IF nApagar == 1
      ::Close()
      ::End()
      Application:Terminate()
      QUIT
   ELSEIF nApagar == 2
      ::EjecutaRespaldo()
      ::Close()
      ::End()
      Application:Terminate()
      QUIT
   ELSE
      ::EjecutaRespaldo()
      ::Close()
      ::End()
      Application:Terminate()
      QUIT
      cCommand:= 'shutdown.exe /s /t 15'
      OpenCommandMsDos(cCommand)
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD EjecutaRespaldo(nApagar) CLASS TFormMenu
   LOCAL oBackup

   oBackup := TRespaldoMariaDB():New( AppData:oMySQLMain )

   IF ! oBackup:Ejecutar()
     MsgBoxOG( "Error! en Respaldo", ; // cTexto
               oBackup:cUltimoError,;
               "No se pudo realizar el Respaldo!",,,.T.)

   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD IntegrarFacturasPPDCxC() CLASS TFormMenu

   IF PreguntaGrande( ;
      "DESEA REALMENTE ACTIVAR EL BOTON <NUCLEAR>!!!", ;
      "EXPLOSION" )

      IF MigrarCarteraFiscalCxC()
         IntegrarCarteraInicial()
      ENDIF

   ENDIF

RETURN .T.

//------------------------------------------------------------------------------
// Crea los indices que faltan para el browse de facturas. Cada vez que el
// usuario cambia de factura se consulta el detalle, los documentos
// relacionados y el cliente; sin estos indices cada movimiento recorria la
// tabla completa. Tambien el de facturas_historico.uuid (CxC, cancelacion).
// Solo crea los que no existen (una consulta a INFORMATION_SCHEMA); la primera
// vez puede tardar unos segundos. Mismo contenido que
// Scripts\indices_browse_sia.sql y Scripts\facturas_historico_idx_uuid.sql.
STATIC FUNCTION RevisarIndicesFacturacion()
   LOCAL aIndices, aExisten, aTablas, aTipo, aIdx, cCampos, cTipo, lDisplay
   LOCAL cBase := AppData:oMySQLMain:cDataBase

   // { tabla, nombre del indice, columnas }
   aIndices := { ;
      { "facturas_detalle",      "idx_empresa_folio_fecha", "id_empresa, folio_factura, fecha_factura" }, ;
      { "det_complemento_pagos", "idx_empresa_folio_fecha", "id_empresa, folio_factura, fecha_factura" }, ;
      { "det_complemento_pagos", "idx_empresa_uuid",        "id_empresa, uuid" }, ;
      { "cat_clientes",          "idx_nif",                 "nif" }, ;
      { "facturas_historico",    "idx_empresa_uuid",        "id_empresa, uuid" } }

   aTablas := AppData:oMySQLMain:QueryArray( AppData:oMySQLMain:BuildSQLSt( ;
                 "SELECT LOWER(TABLE_NAME) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA=?", cBase ) )
   aExisten := AppData:oMySQLMain:QueryArray( AppData:oMySQLMain:BuildSQLSt( ;
                 "SELECT DISTINCT CONCAT(LOWER(TABLE_NAME),'.',LOWER(INDEX_NAME)) " + ;
                 "FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA=?", cBase ) )

   IF ! HB_ISARRAY( aTablas ) .OR. ! HB_ISARRAY( aExisten )
      RETURN NIL
   ENDIF

   FOR EACH aIdx IN aIndices

      // Tabla que no existe en esta base, o indice que ya existe.
      IF AScan( aTablas, {| a | a[ 1 ] == aIdx[ 1 ] } ) == 0 .OR. ;
         AScan( aExisten, {| a | a[ 1 ] == aIdx[ 1 ] + "." + aIdx[ 2 ] } ) > 0
         LOOP
      ENDIF

      cCampos := aIdx[ 3 ]

      // Si uuid es TEXT/MEDIUMTEXT el indice necesita prefijo.
      IF "uuid" $ cCampos
         aTipo := AppData:oMySQLMain:QueryArray( AppData:oMySQLMain:BuildSQLSt( ;
                     "SELECT LOWER(DATA_TYPE) FROM INFORMATION_SCHEMA.COLUMNS " + ;
                     "WHERE TABLE_SCHEMA=? AND TABLE_NAME=? AND COLUMN_NAME='uuid'", ;
                     cBase, aIdx[ 1 ] ) )
         IF ! HB_ISARRAY( aTipo ) .OR. Len( aTipo ) == 0
            LOOP
         ENDIF
         cTipo := aTipo[ 1 ][ 1 ]
         IF "text" $ cTipo .OR. "blob" $ cTipo
            cCampos := StrTran( cCampos, "uuid", "uuid(36)" )
         ENDIF
      ENDIF

      // Sin IF NOT EXISTS (MariaDB 5.5 no lo tiene; ya se reviso arriba en
      // STATISTICS). Sin mensaje si falla: un indice no es indispensable.
      lDisplay := AppData:oMySQLMain:lDisplayErrors
      AppData:oMySQLMain:lDisplayErrors := .F.
      AppData:oMySQLMain:Execute( "CREATE INDEX " + aIdx[ 2 ] + ;
                                  " ON " + aIdx[ 1 ] + " ( " + cCampos + " )" )
      AppData:oMySQLMain:lDisplayErrors := lDisplay

   NEXT

RETURN NIL

//------------------------------------------------------------------------------
// Tipo de formulario de facturacion de la empresa activa.
// Usa cat_empresas.tipo_factura tal como viene. Si es NULL o vacio, decide
// por cat_empresas.tipo_empresa (p. ej. ROZEP), para no depender de que
// cada cliente tenga capturado tipo_factura.
STATIC FUNCTION TipoSoftwareEmpresa( xTipoFactura )
   LOCAL xTipoEmpresa

   IF HB_ISCHAR( xTipoFactura ) .AND. ! Empty( xTipoFactura )
      RETURN xTipoFactura
   ENDIF

   xTipoEmpresa:= AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                     "SELECT tipo_empresa FROM cat_empresas WHERE id_empresa=?", ;
                     AppData:cIDCompany ) )

   IF HB_ISCHAR( xTipoEmpresa )
      RETURN Upper( AllTrim( xTipoEmpresa ) )
   ENDIF

RETURN ""

//------------------------------------------------------------------------------
// RutaSIADisponible( cPath ) -> lOk
// Revisa que se pueda escribir en la carpeta de SIA (cat_empresas.sia_dbf).
// Si no se puede y es una unidad de red (Z:) que Windows dejo desconectada
// (al arrancar sin red, o por inactividad), la vuelve a conectar con la ruta
// que Windows tiene guardada para esa letra y revisa de nuevo.
// La usan Menu, Facturas SIA, Creditos SIA y Detalle de conceptos.
//------------------------------------------------------------------------------
FUNCTION RutaSIADisponible( cPath )
   LOCAL nRes

   cPath := IIF( HB_ISCHAR( cPath ), AllTrim( cPath ), "" )
   IF Empty( cPath )
      RETURN .T.
   ENDIF
   IF RutaSIAEscribible( cPath )
      RETURN .T.
   ENDIF
   IF SubStr( cPath, 2, 1 ) == ":" .AND. IsAlpha( cPath )
      nRes := OREGANO_RECONECTARUNIDAD( Left( cPath, 2 ) )
      IF nRes == 0 .AND. RutaSIAEscribible( cPath )
         RETURN .T.
      ENDIF
      // A veces el primer acceso solo "despierta" la unidad: segundo intento.
      hb_idleSleep( 1 )
      IF RutaSIAEscribible( cPath )
         RETURN .T.
      ENDIF
   ENDIF
   RETURN .F.

// Crea y borra un archivo temporal (antes se creaba y se quedaba abierto).
STATIC FUNCTION RutaSIAEscribible( cPath )
   LOCAL cArch, nHd

   cArch := GetTempFilename( cPath )
   nHd := FCreate( cArch )
   IF nHd == -1 .OR. FError() != 0
      RETURN .F.
   ENDIF
   FClose( nHd )
   FErase( cArch )
   RETURN .T.

//------------------------------------------------------------------------------
// Detecta WebView2 Evergreen Runtime registrado en HKLM o HKCU.
// Se revisan ambas vistas del registro en Windows de 64 bits.
#pragma BEGINDUMP
#include <windows.h>
#include <winnetwk.h>
#include <string.h>
#include "hbapi.h"

/* OREGANO_RECONECTARUNIDAD( "Z:" ) -> nError (0 = reconectada)
   Toma la ruta \\servidor\recurso que Windows guarda para la letra
   (WNetGetConnection, o HKCU\Network\Z) y la vuelve a conectar con las
   credenciales guardadas. mpr.dll se carga en tiempo de ejecucion para no
   agregar librerias al proyecto. */
typedef DWORD ( WINAPI * PF_ORE_WNETGET )( LPCSTR, LPSTR, LPDWORD );
typedef DWORD ( WINAPI * PF_ORE_WNETADD2 )( LPNETRESOURCEA, LPCSTR, LPCSTR, DWORD );
typedef DWORD ( WINAPI * PF_ORE_WNETCANCEL2 )( LPCSTR, DWORD, BOOL );

HB_FUNC( OREGANO_RECONECTARUNIDAD )
{
   const char * cLetra = hb_parc( 1 );
   char szLocal[ 3 ];
   char szClave[ 16 ];
   char szRemoto[ MAX_PATH + 1 ];
   DWORD nLen = sizeof( szRemoto );
   DWORD nTipo = 0;
   DWORD nEstado, nRes = ( DWORD ) -4;
   HKEY hKey;
   HMODULE hMpr;
   PF_ORE_WNETGET pGet;
   PF_ORE_WNETADD2 pAdd;
   PF_ORE_WNETCANCEL2 pCancel;
   NETRESOURCEA nr;

   if( ! cLetra || hb_parclen( 1 ) < 2 || cLetra[ 1 ] != ':' )
   {
      hb_retnl( -1 );
      return;
   }
   szLocal[ 0 ] = cLetra[ 0 ];
   szLocal[ 1 ] = ':';
   szLocal[ 2 ] = '\0';

   hMpr = LoadLibraryA( "mpr.dll" );
   if( ! hMpr )
   {
      hb_retnl( -2 );
      return;
   }
   pGet    = ( PF_ORE_WNETGET ) GetProcAddress( hMpr, "WNetGetConnectionA" );
   pAdd    = ( PF_ORE_WNETADD2 ) GetProcAddress( hMpr, "WNetAddConnection2A" );
   pCancel = ( PF_ORE_WNETCANCEL2 ) GetProcAddress( hMpr, "WNetCancelConnection2A" );
   if( ! pGet || ! pAdd || ! pCancel )
   {
      FreeLibrary( hMpr );
      hb_retnl( -3 );
      return;
   }

   szRemoto[ 0 ] = '\0';
   nEstado = pGet( szLocal, szRemoto, &nLen );
   if( szRemoto[ 0 ] == '\0' )
   {
      /* Unidad persistente que no se conecto al iniciar sesion */
      szClave[ 0 ] = '\0';
      strcpy( szClave, "Network\\" );
      szClave[ 8 ] = szLocal[ 0 ];
      szClave[ 9 ] = '\0';
      if( RegOpenKeyExA( HKEY_CURRENT_USER, szClave, 0, KEY_READ, &hKey ) == ERROR_SUCCESS )
      {
         nLen = sizeof( szRemoto ) - 1;
         if( RegQueryValueExA( hKey, "RemotePath", NULL, &nTipo, ( LPBYTE ) szRemoto, &nLen ) != ERROR_SUCCESS ||
             nTipo != REG_SZ )
            szRemoto[ 0 ] = '\0';
         szRemoto[ sizeof( szRemoto ) - 1 ] = '\0';
         RegCloseKey( hKey );
      }
   }

   if( szRemoto[ 0 ] != '\0' )
   {
      memset( &nr, 0, sizeof( nr ) );
      nr.dwType       = RESOURCETYPE_DISK;
      nr.lpLocalName  = szLocal;
      nr.lpRemoteName = szRemoto;
      nRes = pAdd( &nr, NULL, NULL, 0 );
      if( ( nRes == ERROR_ALREADY_ASSIGNED || nRes == ERROR_DEVICE_ALREADY_REMEMBERED ) &&
          nEstado != NO_ERROR )
      {
         /* La letra quedo "recordada" pero sin conexion: se suelta solo en
            esta sesion (sin CONNECT_UPDATE_PROFILE, Windows la sigue
            recordando) y se conecta de nuevo. */
         pCancel( szLocal, 0, FALSE );
         nRes = pAdd( &nr, NULL, NULL, 0 );
      }
   }

   FreeLibrary( hMpr );
   hb_retnl( ( long ) nRes );
}

static BOOL cxc_check_webview2_key( HKEY root, REGSAM view )
{
   static const char * subkey =
      "SOFTWARE\\Microsoft\\EdgeUpdate\\Clients\\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}";
   HKEY key;
   char version[ 128 ];
   DWORD type = 0;
   DWORD size = sizeof( version );
   LONG status;

   status = RegOpenKeyExA( root, subkey, 0, KEY_READ | view, &key );
   if( status != ERROR_SUCCESS )
      return FALSE;

   status = RegQueryValueExA( key, "pv", NULL, &type,
                             (LPBYTE) version, &size );
   RegCloseKey( key );

   if( status != ERROR_SUCCESS || type != REG_SZ || size == 0 )
      return FALSE;

   version[ sizeof( version ) - 1 ] = '\0';
   return version[ 0 ] != '\0' && strcmp( version, "0.0.0.0" ) != 0;
}

HB_FUNC( CXCWEBVIEW2DISPONIBLE )
{
   BOOL found = FALSE;
   found = cxc_check_webview2_key( HKEY_LOCAL_MACHINE, KEY_WOW64_32KEY ) ||
           cxc_check_webview2_key( HKEY_CURRENT_USER, KEY_WOW64_32KEY ) ||
           cxc_check_webview2_key( HKEY_LOCAL_MACHINE, KEY_WOW64_64KEY ) ||
           cxc_check_webview2_key( HKEY_CURRENT_USER, KEY_WOW64_64KEY );
   hb_retl( found );
}
#pragma ENDDUMP


//------------------------------------------------------------------------------
