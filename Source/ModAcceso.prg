/*
 * Proyecto: OreganoGourmet
 * Fichero: ModAcceso.prg
 * Descripción:
 * Autor:                                       <
 * Fecha: 16/10/2012
 */

#include "Xailer.ch"
#include "Metro.ch"

CLASS TFormAcceso FROM TDarkForm

   COMPONENT oBVTop
   COMPONENT oLabel1
   COMPONENT oCircularImage
   COMPONENT oBevel6
   COMPONENT oLabel2
   COMPONENT oCbxEmpresas
   COMPONENT oLB_Host
   COMPONENT oBVBottom
   COMPONENT oBtnBmp1
   COMPONENT oBtnBmp2
   COMPONENT oSQLEmpresas
   COMPONENT oSQLiteDS
   COMPONENT oSQLTable
   COMPONENT oBevel7

   PROPERTY nSlide INIT aniCENTER
   DATA aUsuarios
   DATA aEmpresas

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormShow( oSender )
   METHOD BtnBmp1Click( oSender )
   METHOD CbxEmpresasChange( oSender, nIndex, nOldIndex )
   METHOD CbxEmpresasExit( oSender, oNextCtl )
   METHOD ConectarConServidor()
   METHOD BtnBmp1DblClick( oSender, nKeyFlags, nPosX, nPosY )

ENDCLASS

#include "ModAcceso.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormAcceso
  LOCAL aElementos,aEle,aNomCompany,aUsuarios,cSQLQuery,cField,oPicture,cFileBMP

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")

  IF !hb_fileExists(Application:cDirectory+"DataBase\Parametros.db"  )
  ELSE
     WITH OBJECT ::oSQLiteDS
          :cPassword := ConexionClave( 1 )
          :cConnect:= "DataBase\Parametros.db"
     END WITH
  ENDIF
  oPicture:= NIL

  IF hb_FileExists(Application:cDirectory + "Bitmaps\logo.jpg")
     oPicture:= TPicture():Create(Application:cDirectory + "Bitmaps\logo.jpg")
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormAcceso
  LOCAL aElementos,aEle,aNomCompany,aUsuarios,cSQLQuery,cField,oSQLTemp,lHayLista,cIniFile
  LOCAL cID,cNombreComercial,cServer,cSotftware,cHost,cUser,cPassword,cDataBase,cOrden,cSoftware

  IF !hb_fileExists(Application:cDirectory+"DataBase\Parametros.db"  )
     cIniFile:= FileSetExtension( Application:cFilename, ".ini" )
     IF !hb_fileExists(cIniFile)
        cID             := "MAT00"
        cNombreComercial:= "EMPRESA DEMOSTRACION"
        cServer         := "localhost"
        cSotftware      := "CFDI"
        cHost           := "localhost"
        cUser           := "root"
        cPassword       := ConexionClave( 4 )
        cDataBase       := "cfdi_oreganosoft_demo"
        cOrden          := "1"
        WITH OBJECT TIni():New( cIniFile )
             :AddSection("EmpresaSucursal")
             :SetEntry("EmpresaSucursal","Clave","MAT00")
             :SetEntry("EmpresaSucursal","RazonSocial","EMPRESA DEMOSTRACION")
             :SetEntry("EmpresaSucursal","ServerIP","localhost")
             :SetEntry("EmpresaSucursal","TipoSoft","CFDI")
             :SetEntry("EmpresaSucursal","Host","localhost")
             :SetEntry("EmpresaSucursal","User","root")
             :SetEntry("EmpresaSucursal","Password",cPassword)
             :SetEntry("EmpresaSucursal","DataBase","cfdi_oreganosoft_demo")
             :SetEntry("EmpresaSucursal","Orden","1")
        END WITH
     ELSE
        WITH OBJECT TIni():New( cIniFile )
             cID             := :GetEntry("EmpresaSucursal","Clave")
             cNombreComercial:= :GetEntry("EmpresaSucursal","RazonSocial")
             cServer         := :GetEntry("EmpresaSucursal","ServerIP")
             cSotftware      := :GetEntry("EmpresaSucursal","TipoSoft")
             cHost           := :GetEntry("EmpresaSucursal","Host")
             cUser           := :GetEntry("EmpresaSucursal","User")
             cPassword       := :GetEntry("EmpresaSucursal","Password")
             cDataBase       := :GetEntry("EmpresaSucursal","DataBase")
             cOrden          := :GetEntry("EmpresaSucursal","Orden")
        END WITH
     ENDIF
     ::aEmpresas:= {}
     aNomCompany:= {}
     AADD( ::aEmpresas ,{ cID, ;
                          cNombreComercial,;
                          cServer,;
                          cSoftware, ;
                          cHost,;
                          cUser,;
                          cPassword,;
                          cDataBase,;
                          cOrden ;
                          } )
     AADD( aNomCompany, cID + " " + cNombreComercial )
     WITH OBJECT ::oCbxEmpresas
          :aItems:= aNomCompany
     END WITH
     ::oCbxEmpresas:nIndex:= 1
     Wait_Off()
     ::oCbxEmpresas:SetFocus()
     RETURN NIL
  ENDIF

  lHayLista:= .F.
  oSQLTemp:= ::oSQLiteDS:Query("SELECT * FROM host")
  oSQLTemp:nCursorLocation:= adUseClient
  oSQLTemp:nCursorType:= adOpenDynamic
  oSQLTemp:nLockType:= adLockOptimistic
  oSQLTemp:Open()
  IF oSQLTemp:FieldExist("ORDEN_LISTA")
     lHayLista:= .T.
  ENDIF
  oSQLTemp:= NIL
  ::aEmpresas:= {}
  aNomCompany:= {}
  AppData:cRentas:= ""
  WITH OBJECT ::oSQLTable
       :oDataSource:= ::oSQLiteDS
       IF lHayLista
         :cSelect:= "SELECT * FROM host WHERE software='CFDI' ORDER BY orden_lista"
       ELSE
         :cSelect:= "SELECT * FROM host WHERE software='CFDI'"
       ENDIF
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
             ::Close()
             RETURN NIL
          ENDIF
       ENDIF
  END

  ::aEmpresas:= {}
  aNomCompany:= {}

  DO WHILE ! ::oSQLTable:Eof()
     IF ::oSQLTable:FieldExist("RENTA")
        AADD( ::aEmpresas , { ::oSQLTable:id_empresa, ;
                              ::oSQLTable:nombre_comercial,;
                              ::oSQLTable:server,;
                              ::oSQLTable:software, ;
                              ::oSQLTable:host,;
                              ::oSQLTable:user,;
                              ::oSQLTable:password,;
                              ::oSQLTable:database,;
                              ::oSQLTable:orden_lista, ;
                              ::oSQLTable:renta;
                             } )
     ELSE
        AADD( ::aEmpresas , { ::oSQLTable:id_empresa, ;
                              ::oSQLTable:nombre_comercial,;
                              ::oSQLTable:server,;
                              ::oSQLTable:software, ;
                              ::oSQLTable:host,;
                              ::oSQLTable:user,;
                              ::oSQLTable:password,;
                              ::oSQLTable:database,;
                              ::oSQLTable:orden_lista ;
                             } )
     ENDIF
     AADD( aNomCompany, ::oSQLTable:id_empresa + "  " + ::oSQLTable:nombre_comercial )
     ::oSQLTable:Skip()
  ENDDO
  WITH OBJECT ::oCbxEmpresas
       :aItems:= aNomCompany
  END WITH
  Wait_Off()
  ::oCbxEmpresas:nIndex:= 1
  ::oCbxEmpresas:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBmp1Click( oSender ) CLASS TFormAcceso
  LOCAL oSQLCFDI,cRFC_Emisor,cSQLQuery,oSQLiteDS,oSQLTable,lDSconectado,cTipoFactura
  local cField,lConectado

  lConectado:= ::ConectarConServidor()
  IF !lConectado
     Wait_Off()
     Application:Terminate()
     QUIT
  ENDIF
  AppData:cIdCompany  := ::aEmpresas[::oCbxEmpresas:nIndex,1]
  AppData:cNameCompany:= ::aEmpresas[::oCbxEmpresas:nIndex,2]
  AppData:cTipoEmpresa:= ::aEmpresas[::oCbxEmpresas:nIndex,4]

  cSQLQuery  := "SELECT nif FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cRFC_Emisor:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cRFC_Emisor==NIL
     MsgStop( "LA CLAVE DE LA EMPRESA NO COICIDE")
     RETURN .F.
  ENDIF

  AppData:cCFDI40:= "Activado"

  IF ::aEmpresas[::oCbxEmpresas:nIndex,5] == "OG"
     AppData:oMySQLCFDI:= NIL
     Wait_Off()
     RETURN .T.
  ENDIF

  IF !hb_fileExists(Application:cDirectory+"DataBase\Parametros.db"  )
     RETURN .T.
  ENDIF

  WITH OBJECT oSQLiteDS:= TSQLiteDataSource():New( Self )
      :cPassword := ConexionClave( 1 )
      :lDateAsString := .T.
      :cConnect:= "DataBase\Parametros.db"
      :Create()
  END WITH

  #pragma TEXTHIDDEN(0)

  cSQLQuery:= "SELECT * FROM host WHERE software='OGTOUCH' ORDER BY orden_lista"

  oSQLTable:= oSQLiteDS:Query(cSQLQuery)
  oSQLTable:nCursorLocation:= adUseClient
  oSQLTable:nCursorType:= adOpenDynamic
  oSQLTable:nLockType:= adLockOptimistic
  oSQLTable:Open()
  oSQLTable:GoTop()

  AppData:lExisteOG:= .F.
  AppData:oDSOreGTouch:= NIL

  IF oSQLTable:RecCount()>0
     AppData:lExisteOG:= .T.
  ELSE
     RETURN .T.
  ENDIF

  IF AppData:lExisteOG
     AppData:aEmpresas:= {}
     DO WHILE ! oSQLTable:Eof()
        IF oSQLTable:orden_lista == ::oCbxEmpresas:nIndex
           AADD(AppData:aEmpresas, { oSQLTable:id_empresa, ;
                                     oSQLTable:nombre_comercial,;
                                     oSQLTable:server,;
                                     oSQLTable:software, ;
                                     oSQLTable:host,;
                                     oSQLTable:user,;
                                     oSQLTable:password,;
                                     oSQLTable:database,;
                                  } )
        ENDIF
        oSQLTable:Skip()
     ENDDO

     WITH OBJECT AppData:oDSOreGTouch:= TMariaDBDataSource():New()
         :cDataBase:= AllTrim(AppData:aEmpresas[1,8])
         :cHost    := AllTrim(AppData:aEmpresas[1,5])
         :cUser    := AllTrim(AppData:aEmpresas[1,6])
         :cPassword:= AllTrim(AppData:aEmpresas[1,7])
         :nPort     := 3306
         :nTimeOut  := 1000
         :lConnected:= .F.
         :lDisplayErrors:= .T.
          :lAutoReconnect:= .T.
         :Create()
     END WITH

     IF ! AppData:oDSOreGTouch:Connect()
         MsgStop( "NO ES POSIBLE LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                  "POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+;
                  AppData:oDSOreGTouch:LastError(), "AppData:oDSOreGTouch:Connect()-SoftAdmin" )
        AppData:oDSOreGTouch:= NIL
        RETURN .F.
     ENDIF
     IF AppData:oDSOreGTouch:IsError()
         MsgStop( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
                  "DE MESAS. POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+;
                  AppData:oDSOreGTouch:LastError(), "AppData:oDSOreGTouch:IsError()-SoftAdmin" )
     ENDIF
     IF ! AppData:oDSOreGTouch:Execute( "USE " +AppData:oDSOreGTouch:cDataBase )
        MsgStop( "NO FUE POSIBLE ABRIR LA BASE DE DATOS <OREGANO TOUCH>","OreganoGourmet, Facturación" )
     ENDIF
  ENDIF

  If !AppData:oDSOreGTouch:Execute("SET NAMES 'latin1'")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <latin1>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  If !AppData:oDSOreGTouch:Execute("SET SESSION wait_timeout=28880")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <wait_timeout>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  If !AppData:oDSOreGTouch:Execute("SET SESSION interactive_timeout=28880")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <interactive_timeout>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  If !AppData:oDSOreGTouch:Execute("SET SESSION sql_big_selects=1")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <sql_big_selects=1>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  If !AppData:oDSOreGTouch:Execute("SET @lower_case_table_names=1")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <set @lower_case_table_names=1>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  If !AppData:oDSOreGTouch:Execute("SET NAMES 'latin1'")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <SET lc_time_names>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  ENDIF

  If !AppData:oDSOreGTouch:Execute("SET lc_time_names = 'es_ES'")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <SET lc_time_names>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  ENDIF

  If !AppData:oDSOreGTouch:Execute("SET innodb_lock_wait_timeout=100")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <SET innodb_lock_wait_timeout=100>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxEmpresasChange( oSender, nIndex, nOldIndex ) CLASS TFormAcceso

  AppData:cIdCompany:= ::aEmpresas[nIndex,1]
  AppData:cNameCompany:= ::aEmpresas[nIndex,2]
  IF Len( ::aEmpresas[ nIndex ] ) == 10
     AppData:cRentas:= ::aEmpresas[nIndex,10]
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxEmpresasExit( oSender, oNextCtl ) CLASS TFormAcceso
  LOCAL cSQLQuery

  IF oNextCtl == ::oBtnBmp2
     RETURN .T.
  ENDIF
  AppData:cIdCompany  := ::aEmpresas[::oCbxEmpresas:nIndex,1]
  AppData:cNameCompany:= ::aEmpresas[::oCbxEmpresas:nIndex,2]
  IF Len( ::aEmpresas[::oCbxEmpresas:nIndex ] ) == 10
     AppData:cRentas:= ::aEmpresas[::oCbxEmpresas:nIndex,10]
  ENDIF
  ::oLB_Host:cText:= ::aEmpresas[::oCbxEmpresas:nIndex,5]+" "+::aEmpresas[::oCbxEmpresas:nIndex,8]

RETURN Nil

//------------------------------------------------------------------------------
METHOD ConectarConServidor( oSender ) CLASS TFormAcceso
  LOCAL cSQLQuery,cField,oSQLEmpresas

  // Avisos de espera: sin ellos la pantalla parecia congelada al entrar.
  Wait_On( "Conectando con el servidor de datos..", "Oregano, Software" )

  WITH OBJECT AppData:oMySQLMain:= TMariaDbDataSource():New()
       :cHost:= ::aEmpresas[::oCbxEmpresas:nIndex,5]
       :cUser:= ::aEmpresas[::oCbxEmpresas:nIndex,6]
       :cPassword:= ::aEmpresas[::oCbxEmpresas:nIndex,7]
       :cDataBase:= ::aEmpresas[::oCbxEmpresas:nIndex,8]
       :nPort:= 3306
       :lConnected:= .F.
       :lDisplayErrors:= .T.
       :lAutoReconnect:= .T.
       :Create()
  END WITH

  IF ! AppData:oMySQLMain:Connect()
     Wait_Off()
     IF ! AppData:oMySQLMain:Ping()
        MsgStop("No es posible realizar la conexión con el Servidor de Datos" + ;
                 Hb_OsNewLine() + AppData:oMySQLMain:cHost + hb_osNewLine() + ;
                 "*"+AppData:oMySQLMain:cUser+"*"+CRLF+;
                 "MySQL Error: "+AppData:oMySQLMain:cLastError, "--Facturación CFDI 4.0 , Gourmet SoftWare--" )
         ::Close()
         RETURN .F.
      ENDIF
  ENDIF

  If !AppData:oMySQLMain:Execute("SET NAMES 'latin1'")
      Wait_Off()
      MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <latin1>",'Error de conexión')
      AppData:lLogInSystem:= .F.
      ::Close()
      RETURN .F.
  Endif

  If !AppData:oMySQLMain:Execute("SET CHARACTER SET 'latin1'")
      Wait_Off()
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <latin1>",'Error de conexión')
     ::Close()
     RETURN .F.
  Endif

  cSQLQuery := "USE "+AllTrim(::aEmpresas[::oCbxEmpresas:nIndex,8])
  IF !AppData:oMySQLMain:Execute( cSQLQuery )
      Wait_Off()
     MsgStop( "No fue posible crear la Base de Datos del Sistema, Por favor verifique" + ;
                 Hb_OsNewLine() + AllTrim(::aEmpresas[::oCbxEmpresas:nIndex,5]) + hb_osNewLine() + ;
                "que las Conexiones de Red o de Internet estén habilitadas" )
     ::Close()
     RETURN .F.
  ENDIF

  If !AppData:oMySQLMain:Execute("SET SESSION wait_timeout=64000")
      Wait_Off()
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <wait_timeout>",'Error de conexión')
     ::Close()
     RETURN .F.
  Endif

  If !AppData:oMySQLMain:Execute("SET SESSION interactive_timeout=64000")
      Wait_Off()
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <interactive_timeout>",'Error de conexión')
     ::Close()
     RETURN .F.
  Endif

  If !AppData:oMySQLMain:Execute("SET SESSION sql_big_selects=1")
      Wait_Off()
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <sql_big_selects=1>",'Error de conexión')
     ::Close()
     RETURN .F.
  Endif

  If !AppData:oMySQLMain:Execute("SET @lower_case_table_names=1")
      Wait_Off()
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <set @lower_case_table_names=1>",'Error de conexión')
     ::Close()
     RETURN .F.
  Endif

  If !AppData:oMySQLMain:Execute("SET lc_time_names = 'es_ES'")
      Wait_Off()
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <SET lc_time_names>",'Error de conexión')
     ::Close()
     RETURN .F.
  Endif

  If !AppData:oMySQLMain:Execute("SET NAMES 'latin1'")
     Wait_Off()
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <latin1>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  If !AppData:oMySQLMain:Execute("SET innodb_lock_wait_timeout=100")
     Wait_Off()
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <SET innodb_lock_wait_timeout=100>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  ENDIF

  // Cambios de estructura pendientes (ModEstructuraBD.prg). Si falla, avisa y sigue.
  Wait_On( "Revisando la base de datos..", "Oregano, Software" )
  ActualizarEstructuraBD()

  // Si en la carpeta del servidor hay un exe mas nuevo, se copia y se reabre
  // (ModActualizarExe.prg). Si falla, avisa y sigue con esta version.
  Wait_On( "Buscando actualizaciones del sistema..", "Oregano, Software" )
  ActualizarExeDesdeServidor()

  // Copia cifrada de las credenciales de correo (OreganoSMTP.prg). No toca las
  // columnas viejas y nunca detiene la entrada; detalle en EMPRESAS\CORREO.log.
  Wait_On( "Cargando los datos de la empresa..", "Oregano, Software" )
  CorreoMigrarCredenciales()

  WITH OBJECT ::oSQLEmpresas
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM cat_empresas"
    :lOpen:= .T.
    IF !:lOpen
       Wait_Off()
       MsgStop( "ERROR: No es posible abrir el archivo de empresas", "Error de conexion.." )
       ::Close()
       RETURN .F.
    ENDIF
  END
  ::oSQLEmpresas:GoTop()

  cSQLQuery:= "SELECT * FROM cat_empresas"
  oSQLEmpresas:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLEmpresas:nCursorLocation:= adUseClient
  oSQLEmpresas:nCursorType:= adOpenDynamic
  oSQLEmpresas:nLockType:= adLockOptimistic
  oSQLEmpresas:Open()
  oSQLEmpresas:GoTop()

  AppData:cIdCompany  := oSQLEmpresas:id_empresa
  AppData:cNameCompany:= oSQLEmpresas:nombre_comercial
  AppData:cTipoEmpresa:= oSQLEmpresas:tipo_factura
  AppData:oMySQLMain:lDisplayErrors:= .T.

  oSQLEmpresas:= NIL

  ::oLB_Host:cText:= AppData:oMySQLMain:cHost + " " + AppData:oMySQLMain:cDataBase

  // ------------------------------------------------------------
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='retener_isr' AND "+;
              "TABLE_NAME='facturas_detalle' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_detalle "+ ;
                 "ADD COLUMN retener_isr DECIMAL(12,5) DEFAULT '0.00' "+;
                 "AFTER iva_importe"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  // ------------------------------------------------------------
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='retener_iva' AND "+;
              "TABLE_NAME='facturas_detalle' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_detalle "+ ;
                 "ADD COLUMN retener_iva DECIMAL(12,3) DEFAULT '0.00' "+;
                 "AFTER iva_importe"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  // ------------------------------------------------------------
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='isr_retenido' AND "+;
              "TABLE_NAME='facturas_detalle' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_detalle "+ ;
                 "ADD COLUMN isr_retenido DECIMAL(12,3) DEFAULT '0.00' "+;
                 "AFTER iva_importe"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  // ------------------------------------------------------------
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='iva_retenido' AND "+;
              "TABLE_NAME='facturas_detalle' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE facturas_detalle "+ ;
                 "ADD COLUMN iva_retenido DECIMAL(12,3) DEFAULT '0.00' "+;
                 "AFTER iva_importe"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  // ------------------------------------------------------------
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='cambiar_forma_pago' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN cambiar_forma_pago VARCHAR(2) DEFAULT 'NO' COLLATE 'utf8_general_ci' "+;
                 "AFTER serie_factura"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='tipo_papel' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN tipo_papel VARCHAR(15) DEFAULT 'Rollo' COLLATE 'utf8_general_ci' "+;
                 "AFTER serie_factura"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='facturar_propinas' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN facturar_propinas VARCHAR(2) DEFAULT 'SI' COLLATE 'utf8_general_ci' "+;
                 "AFTER serie_factura"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='facturar_comision' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cField:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN facturar_comision VARCHAR(2) DEFAULT 'SI' COLLATE 'utf8_general_ci' "+;
                 "AFTER serie_factura"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  Wait_Off()

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnBmp1DblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormAcceso
   MsgStop("1 Click es suficiente!")
RETURN Nil

//------------------------------------------------------------------------------
