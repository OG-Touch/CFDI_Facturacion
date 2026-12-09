/*
 * Proyecto: SoftAdmin
 * Fichero: Splash.prg
 * Descripción:
 * Autor:
 * Fecha: 18/02/2009
 */

#include "Xailer.ch"
                       // Smapa *?+{18462#_og@%
CLASS TFormSplash FROM TForm

   COMPONENT oPBar
   COMPONENT oSQLiteDS
   COMPONENT oSQLTable

   DATA lEntrar

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormShow( oSender )

ENDCLASS

#include "TSplash.xfm"                  // cfdi_gaa200617nd2_vs40

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormSplash

  Application:lAutoScale:= .T.
  WITH OBJECT ::oSQLiteDS
       :cPassword := ConexionClave( 1 )
       :cConnect:= "DataBase\Parametros.db"
  END WITH

  RETURN .T.

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormSplash
  LOCAL oError,cCmdQuery,cMsgError,n,cMarca,cDepto,cLinea,oSQLQuery,aEmpresa,cMySQLPassword
  LOCAL ii,oSQLTable,cMySQLServer,cIniFile,oIniFile,cIDSucursal,aTablas,nLenTablas
  LOCAL cMySQLServerOG,cMySQLPasswordOG,lDSConectado

  WITH OBJECT ::oSQLTable
       :oDataSource:= ::oSQLiteDS
       :cSelect:= "SELECT * FROM host WHERE software='CFDI'"
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
             ::Close()
             RETURN NIL
          ENDIF
       ENDIF
  END
  lDSConectado:= .F.
  ::lEntrar:= .T.

  ::oSQLTable:GoTop()
  DO WHILE !::oSQLTable:Eof()
     ::oPBar:nValue++
     WITH OBJECT AppData:oMySQLMain:= TMariaDBDataSource():New()
          :cDataBase:= AllTrim(::oSQLTable:DATABASE)
          :cHost    := AllTrim(::oSQLTable:HOST)
          :cUser    := AllTrim(::oSQLTable:USER)
          :cPassword:= AllTrim(::oSQLTable:PASSWORD)
          :nPort     := 3306
          :nTimeOut  := 1000                  // cielo199
          :lConnected:= .F.
          :lAutoReconnect:= .T.
          :lDisplayErrors:= .T.
          :Create()
     END WITH
     IF AppData:oMySQLMain:Connect()
        lDSConectado:= .T.
        EXIT
     ENDIF
     MsgStop( "EL SERVIDOR ESTA! CAIDO.. SE INTENTARA CON EL SERVIDOR AUXILIAR: "+CRLF + ;
              AppData:oMySQLMain:cLastError )
     AppData:oMySQLMain:= NIL
     ::Close()
     Application:Terminate()
     QUIT
     EXIT
     ::oSQLTable:Skip()
  ENDDO

  ::oPBar:nValue++              // Gabo@18462
  IF AppData:oMySQLMain:IsError() .OR. !lDSConectado
      MsgStop( "NO ES POSIBLE CREAR LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
               "POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
               AppData:oMySQLMain:LastError()+CRLF+;
               cMySQLServer, "AppData:oMySQLMain:IsError()-SoftAdmin" )
      ::lEntrar:= .F.
      ::Close()
      Application:Terminate()
      QUIT
      RETURN .F.
  ENDIF

  ::oPBar:nValue++
  IF ! AppData:oMySQLMain:Connect()
      MsgStop( "NO ES POSIBLE LA CONEXION CON EL SERVIDOR DE DATOS (MySQL)" + CRLF + ;
               "POR FAVOR, REVISE SUS CONEXIONES DE RED..."+CRLF+::oSQLTable:SOFTWARE+CRLF+;
               AppData:oMySQLMain:LastError(), "AppData:oMySQLMain:Connect()-SoftAdmin" )
      ::lEntrar:= .F.
      ::Close()
      Application:Terminate()
      QUIT
      RETURN .F.
  ENDIF

  ::oPBar:nValue++
  IF !AppData:oMySQLMain:Execute( "USE "+AppData:oMySQLMain:cDataBase )
     MsgStop( "NO ES POSIBLE ABRIR LA BASE DE DATOS EN EL SERVIDOR (MySQL)" + Hb_OsNewLine() + ;
              "POR FAVOR, REVISE SUS CONEXIONES DE RED...", "USE <database> -SoftAdmin" )
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  ENDIF

  If !AppData:oMySQLMain:Execute("SET NAMES 'latin1'")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <latin1>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  ::oPBar:nValue++
  If !AppData:oMySQLMain:Execute("SET SESSION wait_timeout=28880")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <wait_timeout>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  ::oPBar:nValue++
  If !AppData:oMySQLMain:Execute("SET SESSION interactive_timeout=28880")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <interactive_timeout>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  ::oPBar:nValue++
  If !AppData:oMySQLMain:Execute("SET innodb_lock_wait_timeout=150")
     MsgStop( "Error al intentar establecer la variable <SET innodb_lock_wait_timeout>",'Error de conexión')
     AppData:lLogInSystem:= .F.
     // ::End()
     RETURN .F.
  Endif

  ::oPBar:nValue++
  If !AppData:oMySQLMain:Execute("SET SESSION sql_big_selects=1")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <sql_big_selects=1>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  ::oPBar:nValue++
  If !AppData:oMySQLMain:Execute("SET @lower_case_table_names=1")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <set @lower_case_table_names=1>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  ::oPBar:nValue++
  If !AppData:oMySQLMain:Execute("SET lc_time_names = 'es_ES'")
     MsgStop( "ERROR AL INTENTAR ESTABLECER LA VARIABLE <SET lc_time_names>",'Error de conexión')
     ::lEntrar:= .F.
     Application:Terminate()
     QUIT
     RETURN .F.
  Endif

  ::Close()

  RETURN .T.

//------------------------------------------------------------------------------
FUNCTION ListaCampos(cFrom, cSQLMotor)
   Local aCampos :={}, nItem:=1

   If cSQLMotor == "SQLITE"
      AppData:oMySQLMain:Execute("pragma table_info("+cFrom+")",,aCampos)

      For nItem:=1 to len(aCampos)
         aCampos[nItem,1]:=Lower(aCampos[nItem,2])
         aCampos[nItem,2]:=Alltrim(Lower(aCampos[nItem,3]))
      Next
   Else
      AppData:oSqlSource:Execute("show columns from "+Lower(cFrom),,aCampos)
   Endif

   For nItem:=1 to Len(aCampos)
      //Longitudes
      aCampos[nItem,3]:=Val(SubStr(aCampos[nItem,2],At("(",aCampos[nItem,2])+1))
      aCampos[nItem,3]:=If(aCampos[nItem,2]="date",8,aCampos[nItem,3])
      aCampos[nItem,3]:=If(aCampos[nItem,2]="tinyint(1)" .Or. aCampos[nItem,2]="boolean",1,aCampos[nItem,3])
      aCampos[nItem,3]:=If(aCampos[nItem,2]="integer" ,10,aCampos[nItem,3])
      aCampos[nItem,3]:=If(aCampos[nItem,2]="longtext",10,aCampos[nItem,3])
      //Decimales
      aCampos[nItem,4]:=If(At(",",aCampos[nItem,2])>0, Val(SubStr(aCampos[nItem,2],At(",",aCampos[nItem,2])+1)), 0)
      //Tipos
      Do Case
         Case At("char",aCampos[nItem,2])>0
            aCampos[nItem,2]:="C"
         Case At("date",aCampos[nItem,2])>0
            aCampos[nItem,2]:="D"
         Case At("tinyint(1)",aCampos[nItem,2])>0 .Or. At("boolean",aCampos[nItem,2])>0
            aCampos[nItem,2]:="L"
         Case At("longtext",aCampos[nItem,2])>0
            aCampos[nItem,2]:="M"
         Case At("longblob",aCampos[nItem,2])>0
            aCampos[nItem,2]:="M"
         Case At("int",aCampos[nItem,2])>0 .Or. At("double",aCampos[nItem,2])>0.Or. At("float",aCampos[nItem,2])>0
            aCampos[nItem,2]:="N"
         Otherwise
         MsgStop("Function ListaCampos() campo "+aCampos[nItem,1]+" de tipo SQL "+aCampos[nItem,2]+" no procesado" )
      EndCase

   Next

Return aCampos