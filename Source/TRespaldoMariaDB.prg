/*
 * Proyecto: CFDI_OREGANO
 * Fichero: TRespaldoMariaDB.prg
 * Descripci?n:
 * Autor:
 * Fecha: 02/10/2026
 */

#include "Xailer.ch"

//==============================================================================
// TRespaldoMariaDB
//
// Respaldo MariaDB local -> MariaDB remoto
//
// ORIGEN:
//    AppData:oMySQLMain
//
// CONFIGURACION:
//    INI con el mismo nombre del ejecutable:
//
//    [BACKUP]
//    SERVIDOR=
//    PUERTO=3306
//    USUARIO=
//    PASSWORD=
//    DATABASE=
//
// Si DATABASE est? vac?o:
//    <base_local>_backup
//
// FUNCIONAMIENTO:
//    - Crea la base remota si no existe.
//    - Crea las tablas remotas si no existen.
//    - Conserva estructura, PK, ?ndices, AUTO_INCREMENT, etc.
//    - INSERT de registros nuevos.
//    - UPDATE de registros existentes.
//    - NUNCA elimina registros del servidor remoto.
//    - Cada tabla se procesa dentro de su propia transacci?n.
//    - Muestra progreso mediante WaitOnMeter().
//==============================================================================

CLASS TRespaldoMariaDB

   //---------------------------------------------------------------------------
   // Conexiones
   //---------------------------------------------------------------------------

   DATA oLocal
   DATA oLocalBackup
   DATA oRemoto

   //---------------------------------------------------------------------------
   // Configuraci?n VPS
   //---------------------------------------------------------------------------

   DATA cServidorRemoto INIT ""
   DATA cUsuarioRemoto  INIT ""
   DATA cPasswordRemoto INIT ""
   DATA nPuertoRemoto   INIT 3306

   //---------------------------------------------------------------------------
   // Bases
   //---------------------------------------------------------------------------

   DATA cDataBaseLocal  INIT ""
   DATA cDataBaseBackup INIT ""

   //---------------------------------------------------------------------------
   // Estad?sticas
   //---------------------------------------------------------------------------

   DATA nTablasCreadas INIT 0
   DATA nInsertados    INIT 0
   DATA nActualizados  INIT 0
   DATA nErrores       INIT 0

   DATA cUltimoError INIT ""

   //---------------------------------------------------------------------------
   // Constructor / proceso principal
   //---------------------------------------------------------------------------

   METHOD New( oLocal )
   METHOD Ejecutar()

   //---------------------------------------------------------------------------
   // Configuraci?n
   //---------------------------------------------------------------------------

   METHOD LeerParametros()
   METHOD GetIniEntry( oIni, cSection, cEntry )
   METHOD HayServidorRemoto()

   //---------------------------------------------------------------------------
   // Conexiones
   //---------------------------------------------------------------------------

   METHOD ObtenerNombreBase()
   METHOD ConectarLocalBackup()
   METHOD CerrarLocalBackup()
   METHOD ConectarRemoto()
   METHOD CerrarRemoto()

   //---------------------------------------------------------------------------
   // Estructura
   //---------------------------------------------------------------------------

   METHOD CrearBaseBackup()
   METHOD ObtenerTablas()
   METHOD ExisteTablaRemota( cTabla )
   METHOD CrearTablaRemota( cTabla )
   METHOD CrearTablaControl()

   //---------------------------------------------------------------------------
   // Sincronizaci?n
   //---------------------------------------------------------------------------

   METHOD ContarRegistros( aTablas )

   METHOD ObtenerColumnas( cTabla )
   METHOD ObtenerPrimaryKey( cTabla )

   METHOD SincronizarTabla( cTabla )

   METHOD CrearSQLInsertUpdate( cTabla, hRegistro, ;
                                aColumnas, aPrimaryKey )

   METHOD ValorSQL( xValor )

   //---------------------------------------------------------------------------
   // Control
   //---------------------------------------------------------------------------

   METHOD ActualizarControl( cTabla, nInsert, nUpdate, cError )

ENDCLASS


//==============================================================================
// New()
//==============================================================================

METHOD New( oLocal ) CLASS TRespaldoMariaDB

   ::oLocal := oLocal

RETURN Self


//==============================================================================
// GetIniEntry()
//==============================================================================

METHOD GetIniEntry( oIni, cSection, cEntry ) CLASS TRespaldoMariaDB

   LOCAL xValue

   xValue := oIni:GetEntry( cSection, cEntry )

   IF ValType( xValue ) != "C"
      RETURN ""
   ENDIF

IF Upper( cEntry ) == "PASSWORD"
      RETURN xValue
   ENDIF

RETURN AllTrim( xValue )


//==============================================================================
// LeerParametros()
//==============================================================================

METHOD LeerParametros() CLASS TRespaldoMariaDB

   LOCAL oIni
   LOCAL cIniFile
   LOCAL cPuerto

   ::cServidorRemoto := ""
   ::cUsuarioRemoto  := ""
   ::cPasswordRemoto := ""
   ::cDataBaseBackup := ""
   ::nPuertoRemoto   := 3306

   //---------------------------------------------------------------------------
   // INI con el mismo nombre del ejecutable.
   //---------------------------------------------------------------------------

   cIniFile := FileSetExtension( Application:cFilename, ".ini" )

   //---------------------------------------------------------------------------
   // Sin INI = respaldo no configurado.
   //---------------------------------------------------------------------------

   IF ! File( cIniFile )
      RETURN .T.
   ENDIF

   WITH OBJECT oIni := TIni():New( cIniFile )

      ::cServidorRemoto := ;
         ::GetIniEntry( oIni, "BACKUP", "SERVIDOR" )

      ::cUsuarioRemoto := ;
         ::GetIniEntry( oIni, "BACKUP", "USUARIO" )

      ::cPasswordRemoto := ;
         ::GetIniEntry( oIni, "BACKUP", "PASSWORD" )

      ::cDataBaseBackup := ;
         ::GetIniEntry( oIni, "BACKUP", "DATABASE" )

      cPuerto := ;
         ::GetIniEntry( oIni, "BACKUP", "PUERTO" )

   END WITH

   IF Val( cPuerto ) > 0
      ::nPuertoRemoto := Val( cPuerto )
   ENDIF

RETURN .T.


//==============================================================================
// HayServidorRemoto()
//==============================================================================

METHOD HayServidorRemoto() CLASS TRespaldoMariaDB

RETURN ! Empty( ::cServidorRemoto )


//==============================================================================
// ObtenerNombreBase()
//==============================================================================

METHOD ObtenerNombreBase() CLASS TRespaldoMariaDB

   ::cDataBaseLocal := AllTrim( ::oLocal:cDataBase )

   IF Empty( ::cDataBaseLocal )

      ::cUltimoError := ;
         "La conexi?n local no tiene una base de datos seleccionada."

      ::nErrores++

      RETURN .F.

   ENDIF

   IF Empty( ::cDataBaseBackup )
      ::cDataBaseBackup := ::cDataBaseLocal + "_backup"
   ENDIF

RETURN .T.


//==============================================================================
// ConectarLocalBackup()
//
// Abre una segunda conexi?n a la misma MariaDB local.
// AppData:oMySQLMain queda completamente fuera de las consultas del respaldo.
//==============================================================================

METHOD ConectarLocalBackup() CLASS TRespaldoMariaDB

   ::oLocalBackup := NIL

   WITH OBJECT ::oLocalBackup := TMariaDbDataSource():New()

      :cHost          := ::oLocal:cHost
      :cUser          := ::oLocal:cUser
      :cPassword      := ::oLocal:cPassword
      :cDataBase      := ::cDataBaseLocal
      :nPort          := ::oLocal:nPort
      :lConnected     := .F.
      :lDisplayErrors := .F.
      :lAutoReconnect := .T.
      :Create()

   END WITH

   IF ! ::oLocalBackup:Connect()

      ::cUltimoError := ;
         "No fue posible abrir la conexi?n local exclusiva para el respaldo." + ;
         CRLF + CRLF + ;
         "Servidor: " + ::oLocal:cHost + CRLF + ;
         "Base: " + ::cDataBaseLocal + CRLF + ;
         "MariaDB: " + ::oLocalBackup:cLastError

      ::nErrores++
      RETURN .F.

   ENDIF

   IF ! ::oLocalBackup:Execute( "SET NAMES 'latin1'" )
      ::cUltimoError := ;
         "Error estableciendo SET NAMES latin1 en la conexi?n local de respaldo." + ;
         CRLF + ::oLocalBackup:cLastError
      ::nErrores++
      ::CerrarLocalBackup()
      RETURN .F.
   ENDIF

   IF ! ::oLocalBackup:Execute( "SET CHARACTER SET 'latin1'" )
      ::cUltimoError := ;
         "Error estableciendo CHARACTER SET latin1 en la conexi?n local de respaldo." + ;
         CRLF + ::oLocalBackup:cLastError
      ::nErrores++
      ::CerrarLocalBackup()
      RETURN .F.
   ENDIF

   IF ! ::oLocalBackup:Execute( "SET SESSION wait_timeout=64000" )
      ::cUltimoError := ;
         "Error estableciendo wait_timeout en la conexi?n local de respaldo." + ;
         CRLF + ::oLocalBackup:cLastError
      ::nErrores++
      ::CerrarLocalBackup()
      RETURN .F.
   ENDIF

   IF ! ::oLocalBackup:Execute( "SET SESSION interactive_timeout=64000" )
      ::cUltimoError := ;
         "Error estableciendo interactive_timeout en la conexi?n local de respaldo." + ;
         CRLF + ::oLocalBackup:cLastError
      ::nErrores++
      ::CerrarLocalBackup()
      RETURN .F.
   ENDIF

   IF ! ::oLocalBackup:Execute( "SET SESSION sql_big_selects=1" )
      ::cUltimoError := ;
         "Error estableciendo sql_big_selects en la conexi?n local de respaldo." + ;
         CRLF + ::oLocalBackup:cLastError
      ::nErrores++
      ::CerrarLocalBackup()
      RETURN .F.
   ENDIF

RETURN .T.


//==============================================================================
// CerrarLocalBackup()
//==============================================================================

METHOD CerrarLocalBackup() CLASS TRespaldoMariaDB

   IF ::oLocalBackup != NIL

      IF ::oLocalBackup:lConnected
         ::oLocalBackup:Disconnect()
      ENDIF

      ::oLocalBackup := NIL

   ENDIF

RETURN NIL


//==============================================================================
// ConectarRemoto()
//==============================================================================
METHOD ConectarRemoto() CLASS TRespaldoMariaDB

   ::oRemoto := NIL

   WITH OBJECT ::oRemoto := TMariaDbDataSource():New()

      :cHost          := ::cServidorRemoto
      :cUser          := ::cUsuarioRemoto
      :cPassword      := ::cPasswordRemoto

      //-----------------------------------------------------------------------
      // La base de respaldo todav?a puede no existir.
      //-----------------------------------------------------------------------

      :cDataBase      := ""

      :nPort          := ::nPuertoRemoto

      :lConnected     := .F.
      :lDisplayErrors := .F.
      :lAutoReconnect := .T.

      :Create()

   END WITH

   IF ! ::oRemoto:Connect()

      ::cUltimoError := ;
         "No fue posible conectar con el servidor de respaldo." + ;
         CRLF + CRLF + ;
         "Servidor: " + ::cServidorRemoto + CRLF + ;
         "Puerto: " + LTrim( Str( ::nPuertoRemoto ) ) + CRLF + ;
         "Usuario: " + ::cUsuarioRemoto + CRLF + CRLF + ;
         "MariaDB: " + ::oRemoto:cLastError

      ::nErrores++

      RETURN .F.

   ENDIF

   //---------------------------------------------------------------------------
   // Mantenemos el mismo juego de caracteres utilizado actualmente
   // por Facturaci?n.
   //---------------------------------------------------------------------------

   IF ! ::oRemoto:Execute( "SET NAMES 'latin1'" )

      ::cUltimoError := ;
         "Error estableciendo SET NAMES latin1." + ;
         CRLF + ::oRemoto:cLastError

      ::nErrores++

      RETURN .F.

   ENDIF

   IF ! ::oRemoto:Execute( "SET CHARACTER SET 'latin1'" )

      ::cUltimoError := ;
         "Error estableciendo CHARACTER SET latin1." + ;
         CRLF + ::oRemoto:cLastError

      ::nErrores++

      RETURN .F.

   ENDIF

RETURN .T.


//==============================================================================
// CrearBaseBackup()
//==============================================================================

METHOD CrearBaseBackup() CLASS TRespaldoMariaDB

   LOCAL cSQL

   cSQL := ;
      "CREATE DATABASE IF NOT EXISTS `" + ;
      ::cDataBaseBackup + "` " + ;
      "CHARACTER SET utf8mb4 " + ;
      "COLLATE utf8mb4_spanish_ci"

   IF ! ::oRemoto:Execute( cSQL )

      ::cUltimoError := ;
         "No fue posible crear la base de respaldo: " + ;
         ::cDataBaseBackup + CRLF + ;
         ::oRemoto:cLastError

      ::nErrores++

      RETURN .F.

   ENDIF

RETURN .T.


//==============================================================================
// ObtenerTablas()
//==============================================================================

METHOD ObtenerTablas() CLASS TRespaldoMariaDB

   LOCAL cSQL

   cSQL := ;
      "SELECT TABLE_NAME AS tabla " + ;
      "FROM INFORMATION_SCHEMA.TABLES " + ;
      "WHERE TABLE_SCHEMA = " + ;
      ::ValorSQL( ::cDataBaseLocal ) + " " + ;
      "AND TABLE_TYPE = 'BASE TABLE' " + ;
      "ORDER BY TABLE_NAME"

RETURN ::oLocalBackup:QueryArrayHash( cSQL )


//==============================================================================
// ExisteTablaRemota()
//==============================================================================

METHOD ExisteTablaRemota( cTabla ) CLASS TRespaldoMariaDB

   LOCAL cSQL
   LOCAL aDatos

   cSQL := ;
      "SELECT TABLE_NAME AS tabla " + ;
      "FROM INFORMATION_SCHEMA.TABLES " + ;
      "WHERE TABLE_SCHEMA = " + ;
      ::ValorSQL( ::cDataBaseBackup ) + " " + ;
      "AND TABLE_NAME = " + ;
      ::ValorSQL( cTabla )

   aDatos := ::oRemoto:QueryArrayHash( cSQL )

RETURN ValType( aDatos ) == "A" .AND. Len( aDatos ) > 0


//==============================================================================
// CrearTablaRemota()
//
// SHOW CREATE TABLE conserva:
//    - tipos
//    - PRIMARY KEY
//    - ?ndices
//    - AUTO_INCREMENT
//    - charset
//    - collation
//    - engine
//==============================================================================

METHOD CrearTablaRemota( cTabla ) CLASS TRespaldoMariaDB

   LOCAL aCreate
   LOCAL hCreate
   LOCAL cCreate

   LOCAL cBuscar
   LOCAL cReemplazar

   //---------------------------------------------------------------------------
   // Ya existe.
   //---------------------------------------------------------------------------

   IF ::ExisteTablaRemota( cTabla )
      RETURN .T.
   ENDIF

   //---------------------------------------------------------------------------
   // Obtener estructura original.
   //---------------------------------------------------------------------------

   aCreate := ::oLocalBackup:QueryArrayHash( ;
      "SHOW CREATE TABLE `" + cTabla + "`" )

   IF ValType( aCreate ) != "A" .OR. Len( aCreate ) == 0

      ::cUltimoError := ;
         "No fue posible obtener la estructura de " + ;
         cTabla

      ::nErrores++

      RETURN .F.

   ENDIF

   hCreate := aCreate[ 1 ]

   //---------------------------------------------------------------------------
   // SHOW CREATE TABLE normalmente devuelve esta clave.
   //---------------------------------------------------------------------------

   cCreate := ;
      HB_HGetDef( hCreate, "Create Table", "" )

   //---------------------------------------------------------------------------
   // Protecci?n por si el driver la devuelve en min?sculas.
   //---------------------------------------------------------------------------

   IF Empty( cCreate )

      cCreate := ;
         HB_HGetDef( hCreate, "create table", "" )

   ENDIF

   IF Empty( cCreate )

      ::cUltimoError := ;
         "SHOW CREATE TABLE no devolvi? la estructura de " + ;
         cTabla

      ::nErrores++

      RETURN .F.

   ENDIF

   //---------------------------------------------------------------------------
   // Cambiar:
   //
   // CREATE TABLE `facturas_historico`
   //
   // por:
   //
   // CREATE TABLE IF NOT EXISTS
   // `base_backup`.`facturas_historico`
   //---------------------------------------------------------------------------

   cBuscar := ;
      "CREATE TABLE `" + cTabla + "`"

   cReemplazar := ;
      "CREATE TABLE IF NOT EXISTS `" + ;
      ::cDataBaseBackup + "`.`" + ;
      cTabla + "`"

   cCreate := ;
      StrTran( ;
         cCreate, ;
         cBuscar, ;
         cReemplazar )

   //---------------------------------------------------------------------------
   // Crear en VPS.
   //---------------------------------------------------------------------------

   IF ! ::oRemoto:Execute( cCreate )

      ::cUltimoError := ;
         "No fue posible crear la tabla remota " + ;
         cTabla + CRLF + ;
         ::oRemoto:cLastError

      ::nErrores++

      RETURN .F.

   ENDIF

   ::nTablasCreadas++

RETURN .T.


//==============================================================================
// CrearTablaControl()
//==============================================================================

METHOD CrearTablaControl() CLASS TRespaldoMariaDB

   LOCAL cSQL

   cSQL := ;
      "CREATE TABLE IF NOT EXISTS `" + ;
      ::cDataBaseBackup + "`.`backup_control` (" + ;
      "`tabla` VARCHAR(100) NOT NULL," + ;
      "`fecha_respaldo` DATETIME DEFAULT NULL," + ;
      "`registros_insert` INT NOT NULL DEFAULT 0," + ;
      "`registros_update` INT NOT NULL DEFAULT 0," + ;
      "`ultimo_error` TEXT DEFAULT NULL," + ;
      "PRIMARY KEY (`tabla`)" + ;
      ") ENGINE=InnoDB " + ;
      "DEFAULT CHARSET=utf8mb4 " + ;
      "COLLATE=utf8mb4_spanish_ci"

   IF ! ::oRemoto:Execute( cSQL )

      ::cUltimoError := ;
         "No fue posible crear backup_control." + ;
         CRLF + ::oRemoto:cLastError

      ::nErrores++

      RETURN .F.

   ENDIF

RETURN .T.


//==============================================================================
// ObtenerColumnas()
//==============================================================================

METHOD ObtenerColumnas( cTabla ) CLASS TRespaldoMariaDB

   LOCAL cSQL

   cSQL := ;
      "SELECT COLUMN_NAME AS columna " + ;
      "FROM INFORMATION_SCHEMA.COLUMNS " + ;
      "WHERE TABLE_SCHEMA = " + ;
      ::ValorSQL( ::cDataBaseLocal ) + " " + ;
      "AND TABLE_NAME = " + ;
      ::ValorSQL( cTabla ) + " " + ;
      "ORDER BY ORDINAL_POSITION"

RETURN ::oLocalBackup:QueryArrayHash( cSQL )


//==============================================================================
// ObtenerPrimaryKey()
//
// Funciona tambi?n con PK compuestas.
//==============================================================================

METHOD ObtenerPrimaryKey( cTabla ) CLASS TRespaldoMariaDB

   LOCAL cSQL

   cSQL := ;
      "SELECT COLUMN_NAME AS columna " + ;
      "FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE " + ;
      "WHERE TABLE_SCHEMA = " + ;
      ::ValorSQL( ::cDataBaseLocal ) + " " + ;
      "AND TABLE_NAME = " + ;
      ::ValorSQL( cTabla ) + " " + ;
      "AND CONSTRAINT_NAME = 'PRIMARY' " + ;
      "ORDER BY ORDINAL_POSITION"

RETURN ::oLocalBackup:QueryArrayHash( cSQL )


//==============================================================================
// ContarRegistros()
//
// Calcula nMax para WaitOnMeter.
//
// S?lo cuenta tablas que tengan PRIMARY KEY, porque ?nicamente esas tablas
// ser?n sincronizadas.
//==============================================================================

METHOD ContarRegistros( aTablas ) CLASS TRespaldoMariaDB

   LOCAL hTabla
   LOCAL cTabla

   LOCAL aPrimaryKey
   LOCAL aCuenta

   LOCAL nTotal := 0
   LOCAL nCuenta

   FOR EACH hTabla IN aTablas

      cTabla := ;
         HB_HGetDef( hTabla, "tabla", "" )

      IF Empty( cTabla )
         LOOP
      ENDIF

      //-----------------------------------------------------------------------
      // Esta tabla solamente existe en el respaldo.
      //---------------------------------------------------------------------------

      IF Lower( cTabla ) == "backup_control"
         LOOP
      ENDIF

      //-----------------------------------------------------------------------
      // Debe existir una PK.
      //---------------------------------------------------------------------------

      aPrimaryKey := ;
         ::ObtenerPrimaryKey( cTabla )

      IF ValType( aPrimaryKey ) != "A" .OR. ;
         Len( aPrimaryKey ) == 0

         LOOP

      ENDIF

      //-----------------------------------------------------------------------
      // Contar registros.
      //---------------------------------------------------------------------------

      aCuenta := ::oLocalBackup:QueryArrayHash( ;
         "SELECT COUNT(*) AS total " + ;
         "FROM `" + cTabla + "`" )

      IF ValType( aCuenta ) == "A" .AND. ;
         Len( aCuenta ) > 0

         nCuenta := ;
            HB_HGetDef( ;
               aCuenta[ 1 ], ;
               "total", ;
               0 )

         //--------------------------------------------------------------------
         // Dependiendo del driver COUNT(*) podr?a regresar num?rico
         // o car?cter.
         //--------------------------------------------------------------------

         IF ValType( nCuenta ) == "C"
            nCuenta := Val( nCuenta )
         ENDIF

         IF ValType( nCuenta ) == "N"
            nTotal += nCuenta
         ENDIF

      ENDIF

   NEXT

RETURN nTotal


//==============================================================================
// ValorSQL()
//
// Convierte un valor Harbour a un literal SQL.
//==============================================================================

METHOD ValorSQL( xValor ) CLASS TRespaldoMariaDB

   LOCAL cTipo

   cTipo := ValType( xValor )

   DO CASE

   //---------------------------------------------------------------------------
   // NIL
   //---------------------------------------------------------------------------

   CASE cTipo == "U"

      RETURN "NULL"

   //---------------------------------------------------------------------------
   // Character / Memo
   //---------------------------------------------------------------------------

   CASE cTipo == "C" .OR. cTipo == "M"

      RETURN "'" + ;
         StrTran( xValor, "'", "''" ) + "'"

   //---------------------------------------------------------------------------
   // Num?rico
   //---------------------------------------------------------------------------

   CASE cTipo == "N"

      RETURN LTrim( Str( xValor ) )

   //---------------------------------------------------------------------------
   // Fecha
   //---------------------------------------------------------------------------

   CASE cTipo == "D"

      IF Empty( xValor )
         RETURN "NULL"
      ENDIF

      RETURN "'" + ;
         StrZero( Year( xValor ), 4 ) + "-" + ;
         StrZero( Month( xValor ), 2 ) + "-" + ;
         StrZero( Day( xValor ), 2 ) + "'"

   //---------------------------------------------------------------------------
   // L?gico
   //---------------------------------------------------------------------------

   CASE cTipo == "L"

      IF xValor
         RETURN "1"
      ENDIF

      RETURN "0"

   ENDCASE

RETURN "NULL"


//==============================================================================
// CrearSQLInsertUpdate()
//
// Genera:
//
// INSERT INTO tabla (...)
// VALUES (...)
// ON DUPLICATE KEY UPDATE ...
//
// Las columnas de la PRIMARY KEY NO se modifican.
//
// IMPORTANTE:
//    Aqu? no existe DELETE.
//==============================================================================

METHOD CrearSQLInsertUpdate( cTabla, hRegistro, ;
                             aColumnas, aPrimaryKey ) ;
                             CLASS TRespaldoMariaDB

   LOCAL cSQL

   LOCAL cCampos  := ""
   LOCAL cValores := ""
   LOCAL cUpdate  := ""

   LOCAL cCampo
   LOCAL xValor

   LOCAL hPK := {=>}
   LOCAL hCol

   LOCAL n

   //---------------------------------------------------------------------------
   // Crear HASH de las columnas que forman la PK.
   //---------------------------------------------------------------------------

   FOR EACH hCol IN aPrimaryKey

      cCampo := ;
         HB_HGetDef( hCol, "columna", "" )

      IF ! Empty( cCampo )

         hPK[ Lower( cCampo ) ] := .T.

      ENDIF

   NEXT

   //---------------------------------------------------------------------------
   // Construir campos / valores / UPDATE.
   //---------------------------------------------------------------------------

   FOR n := 1 TO Len( aColumnas )

      cCampo := ;
         HB_HGetDef( ;
            aColumnas[ n ], ;
            "columna", ;
            "" )

      IF Empty( cCampo )
         LOOP
      ENDIF

      //-----------------------------------------------------------------------
      // Separadores.
      //---------------------------------------------------------------------------

      IF ! Empty( cCampos )

         cCampos  += ","
         cValores += ","

      ENDIF

      //-----------------------------------------------------------------------
      // Campo.
      //---------------------------------------------------------------------------

      cCampos += ;
         "`" + cCampo + "`"

      //-----------------------------------------------------------------------
      // Valor.
      //---------------------------------------------------------------------------

      xValor := ;
         HB_HGetDef( ;
            hRegistro, ;
            cCampo, ;
            NIL )

      cValores += ;
         ::ValorSQL( xValor )

      //-----------------------------------------------------------------------
      // Las columnas PK no se modifican.
      //---------------------------------------------------------------------------

      IF ! HB_HHasKey( hPK, Lower( cCampo ) )

         IF ! Empty( cUpdate )
            cUpdate += ","
         ENDIF

         cUpdate += ;
            "`" + cCampo + "`=VALUES(`" + ;
            cCampo + "`)"

      ENDIF

   NEXT

   //---------------------------------------------------------------------------
   // INSERT
   //---------------------------------------------------------------------------

   cSQL := ;
      "INSERT INTO `" + ;
      ::cDataBaseBackup + "`.`" + ;
      cTabla + "` (" + ;
      cCampos + ") VALUES (" + ;
      cValores + ")"

   //---------------------------------------------------------------------------
   // UPDATE si ya existe.
   //---------------------------------------------------------------------------

   IF ! Empty( cUpdate )

      cSQL += ;
         " ON DUPLICATE KEY UPDATE " + ;
         cUpdate

   ENDIF

RETURN cSQL


//==============================================================================
// SincronizarTabla()
//
// - Obtiene columnas.
// - Obtiene PK.
// - Lee registros.
// - START TRANSACTION.
// - INSERT / UPDATE.
// - COMMIT.
//
// La barra avanza +1 por cada registro.
// ProcessMessages() se ejecuta cada 10 registros.
//==============================================================================

METHOD SincronizarTabla( cTabla ) CLASS TRespaldoMariaDB

   LOCAL aColumnas
   LOCAL aPrimaryKey
   LOCAL aRegistros

   LOCAL hRegistro
   LOCAL cSQL

   LOCAL nProcesados := 0
   LOCAL nProcess    := 0

   LOCAL nInsert := 0
   LOCAL nUpdate := 0

   //---------------------------------------------------------------------------
   // Columnas
   //---------------------------------------------------------------------------

   aColumnas := ;
      ::ObtenerColumnas( cTabla )

   IF ValType( aColumnas ) != "A" .OR. ;
      Len( aColumnas ) == 0

      ::cUltimoError := ;
         "No fue posible obtener las columnas de la tabla " + ;
         cTabla

      ::nErrores++

      ::ActualizarControl( ;
         cTabla, ;
         0, ;
         0, ;
         ::cUltimoError )

      RETURN .F.

   ENDIF

   //---------------------------------------------------------------------------
   // Primary Key
   //---------------------------------------------------------------------------

   aPrimaryKey := ;
      ::ObtenerPrimaryKey( cTabla )

   //---------------------------------------------------------------------------
   // Sin PK no sincronizamos los datos.
   //
   // La estructura ya habr? quedado creada en el VPS.
   //---------------------------------------------------------------------------

   IF ValType( aPrimaryKey ) != "A" .OR. ;
      Len( aPrimaryKey ) == 0

      ::ActualizarControl( ;
         cTabla, ;
         0, ;
         0, ;
         "La tabla no tiene PRIMARY KEY." )

      RETURN .T.

   ENDIF

   //---------------------------------------------------------------------------
   // Informar tabla actual.
   //---------------------------------------------------------------------------

   IF AppData:oWaitSay != NIL

      AppData:oWaitSay:cText := ;
         "Respaldando tabla: " + cTabla

   ENDIF

   ProcessMessages()

   //---------------------------------------------------------------------------
   // Leer registros locales.
   //---------------------------------------------------------------------------

   aRegistros := ;
      ::oLocalBackup:QueryArrayHash( ;
         "SELECT * FROM `" + ;
         cTabla + "`" )

   IF ValType( aRegistros ) != "A"

      ::cUltimoError := ;
         "No fue posible leer los registros de la tabla " + ;
         cTabla

      ::nErrores++

      ::ActualizarControl( ;
         cTabla, ;
         0, ;
         0, ;
         ::cUltimoError )

      RETURN .F.

   ENDIF

   //---------------------------------------------------------------------------
   // Tabla vac?a.
   //---------------------------------------------------------------------------

   IF Len( aRegistros ) == 0

      ::ActualizarControl( ;
         cTabla, ;
         0, ;
         0, ;
         "" )

      RETURN .T.

   ENDIF

   //---------------------------------------------------------------------------
   // Transacci?n por tabla.
   //---------------------------------------------------------------------------

   IF ! ::oRemoto:Execute( "START TRANSACTION" )

      ::cUltimoError := ;
         "No fue posible iniciar la transacci?n de " + ;
         cTabla + CRLF + ;
         ::oRemoto:cLastError

      ::nErrores++

      ::ActualizarControl( ;
         cTabla, ;
         0, ;
         0, ;
         ::cUltimoError )

      RETURN .F.

   ENDIF

   //---------------------------------------------------------------------------
   // Registros
   //---------------------------------------------------------------------------

   FOR EACH hRegistro IN aRegistros

      cSQL := ;
         ::CrearSQLInsertUpdate( ;
            cTabla, ;
            hRegistro, ;
            aColumnas, ;
            aPrimaryKey )

      //-----------------------------------------------------------------------
      // Ejecutar INSERT / UPDATE.
      //---------------------------------------------------------------------------

      IF ! ::oRemoto:Execute( cSQL )

         //---------------------------------------------------------------
         // Revertir solamente esta tabla.
         //---------------------------------------------------------------

         ::oRemoto:Execute( "ROLLBACK" )

         ::cUltimoError := ;
            "Error sincronizando tabla " + ;
            cTabla + CRLF + ;
            ::oRemoto:cLastError

         ::nErrores++

         ::ActualizarControl( ;
            cTabla, ;
            nInsert, ;
            nUpdate, ;
            ::cUltimoError )

         RETURN .F.

      ENDIF

      //-----------------------------------------------------------------------
      // Registro correctamente procesado.
      //---------------------------------------------------------------------------

      ++nProcesados

      //-----------------------------------------------------------------------
      // La barra avanza SIEMPRE uno por registro.
      //---------------------------------------------------------------------------

      IF AppData:oWaitOnMeter != NIL

         ++AppData:oWaitOnMeter:nValue

      ENDIF

      //-----------------------------------------------------------------------
      // Procesar mensajes Windows cada 10 registros.
      //---------------------------------------------------------------------------

      ++nProcess

      IF nProcess >= 10

         ProcessMessages()

         nProcess := 0

      ENDIF

   NEXT

   //---------------------------------------------------------------------------
   // Mostrar tambi?n el ?ltimo bloque si no fue m?ltiplo de 10.
   //---------------------------------------------------------------------------

   IF nProcess > 0
      ProcessMessages()
   ENDIF

   //---------------------------------------------------------------------------
   // Confirmar tabla.
   //---------------------------------------------------------------------------

   IF ! ::oRemoto:Execute( "COMMIT" )

      ::oRemoto:Execute( "ROLLBACK" )

      ::cUltimoError := ;
         "No fue posible confirmar el respaldo de " + ;
         cTabla + CRLF + ;
         ::oRemoto:cLastError

      ::nErrores++

      ::ActualizarControl( ;
         cTabla, ;
         0, ;
         0, ;
         ::cUltimoError )

      RETURN .F.

   ENDIF

   //---------------------------------------------------------------------------
   // Por ahora este contador representa registros procesados mediante UPSERT.
   //
   // No estamos diciendo todav?a que todos hayan cambiado realmente.
   //---------------------------------------------------------------------------

   nUpdate := nProcesados

   ::nActualizados += nProcesados

   //---------------------------------------------------------------------------
   // Control
   //---------------------------------------------------------------------------

   ::ActualizarControl( ;
      cTabla, ;
      nInsert, ;
      nUpdate, ;
      "" )

RETURN .T.


//==============================================================================
// ActualizarControl()
//==============================================================================

METHOD ActualizarControl( cTabla, nInsert, nUpdate, cError ) ;
                         CLASS TRespaldoMariaDB

   LOCAL cSQL

   cSQL := ;
      "INSERT INTO `" + ;
      ::cDataBaseBackup + "`.`backup_control` " + ;
      "(tabla,fecha_respaldo,registros_insert," + ;
      "registros_update,ultimo_error) VALUES (" + ;
      ::ValorSQL( cTabla ) + "," + ;
      "NOW()," + ;
      LTrim( Str( nInsert ) ) + "," + ;
      LTrim( Str( nUpdate ) ) + "," + ;
      ::ValorSQL( cError ) + ")" + ;
      " ON DUPLICATE KEY UPDATE " + ;
      "fecha_respaldo=NOW()," + ;
      "registros_insert=VALUES(registros_insert)," + ;
      "registros_update=VALUES(registros_update)," + ;
      "ultimo_error=VALUES(ultimo_error)"

   ::oRemoto:Execute( cSQL )

RETURN NIL


//==============================================================================
// CerrarRemoto()
//==============================================================================

METHOD CerrarRemoto() CLASS TRespaldoMariaDB

   IF ::oRemoto != NIL

      IF ::oRemoto:lConnected

         ::oRemoto:Disconnect()

      ENDIF

      ::oRemoto := NIL

   ENDIF

RETURN NIL


//==============================================================================
// Ejecutar()
//
// PROCESO COMPLETO
//==============================================================================

METHOD Ejecutar() CLASS TRespaldoMariaDB

   LOCAL aTablas
   LOCAL hTabla
   LOCAL cTabla

   LOCAL nTotalRegistros := 0

   LOCAL lOk   := .T.
   LOCAL lWait := .F.

   //---------------------------------------------------------------------------
   // Reiniciar estad?sticas.
   //---------------------------------------------------------------------------

   ::nTablasCreadas := 0
   ::nInsertados    := 0
   ::nActualizados  := 0
   ::nErrores       := 0

   ::cUltimoError := ""

   //---------------------------------------------------------------------------
   // Leer INI.
   //---------------------------------------------------------------------------

   IF ! ::LeerParametros()
      RETURN .F.
   ENDIF

   //---------------------------------------------------------------------------
   // SERVIDOR vac?o = respaldo desactivado.
   //---------------------------------------------------------------------------

   IF ! ::HayServidorRemoto()
      RETURN .T.
   ENDIF

   //---------------------------------------------------------------------------
   // Verificar conexi?n local.
   //---------------------------------------------------------------------------

   IF ::oLocal == NIL

      ::cUltimoError := ;
         "No existe una conexi?n v?lida con la base local."

      ::nErrores++

      RETURN .F.

   ENDIF

   //---------------------------------------------------------------------------
   // Obtener base local.
   //---------------------------------------------------------------------------

   IF ! ::ObtenerNombreBase()
      RETURN .F.
   ENDIF

   //---------------------------------------------------------------------------
   // Abrir conexi?n local exclusiva para el respaldo.
   //---------------------------------------------------------------------------

   IF ! ::ConectarLocalBackup()
      RETURN .F.
   ENDIF

   //---------------------------------------------------------------------------
   // Conectar VPS.
   //---------------------------------------------------------------------------

   IF ! ::ConectarRemoto()
      ::CerrarLocalBackup()
      RETURN .F.
   ENDIF

   //---------------------------------------------------------------------------
   // Crear base de respaldo.
   //---------------------------------------------------------------------------

   IF ! ::CrearBaseBackup()

      ::CerrarRemoto()
      ::CerrarLocalBackup()

      RETURN .F.

   ENDIF

   //---------------------------------------------------------------------------
   // Crear tabla administrativa.
   //---------------------------------------------------------------------------

   IF ! ::CrearTablaControl()

      ::CerrarRemoto()
      ::CerrarLocalBackup()

      RETURN .F.

   ENDIF

   //---------------------------------------------------------------------------
   // Obtener tablas locales.
   //---------------------------------------------------------------------------

   aTablas := ;
      ::ObtenerTablas()

   IF ValType( aTablas ) != "A"

      ::cUltimoError := ;
         "No fue posible obtener las tablas de la base local."

      ::nErrores++

      ::CerrarRemoto()
      ::CerrarLocalBackup()

      RETURN .F.

   ENDIF

   //---------------------------------------------------------------------------
   // Calcular total GLOBAL de registros.
   //
   // ?ste ser? nMax de TProgressBar.
   //---------------------------------------------------------------------------

   nTotalRegistros := ;
      ::ContarRegistros( aTablas )

   //---------------------------------------------------------------------------
   // Abrir WaitOnMeter.
   //
   // Si la base estuviera vac?a usamos 1 para evitar nMax = 0.
   //---------------------------------------------------------------------------

   WaitOnMeter( ;
      "Preparando respaldo de Facturaci?n...", ;
      "Respaldo remoto", ;
      Max( nTotalRegistros, 1 ) )

   lWait := .T.

   //---------------------------------------------------------------------------
   // Configurar nuestro TProgressBar modificado.
   //---------------------------------------------------------------------------

   IF AppData:oWaitOnMeter != NIL

      AppData:oWaitOnMeter:nValue := 0

      AppData:oWaitOnMeter:cText := ;
         "Procesando registro %1 de %2"

   ENDIF

   ProcessMessages()

   //---------------------------------------------------------------------------
   // Desactivar FK temporalmente.
   //
   // Esto permite crear/sincronizar tablas independientemente del orden
   // de sus relaciones.
   //---------------------------------------------------------------------------

   IF ! ::oRemoto:Execute( ;
      "SET FOREIGN_KEY_CHECKS=0" )

      ::cUltimoError := ;
         "No fue posible desactivar FOREIGN_KEY_CHECKS." + ;
         CRLF + ::oRemoto:cLastError

      ::nErrores++

      lOk := .F.

   ENDIF

   //===========================================================================
   // PRIMERA PASADA
   //
   // Crear/verificar TODAS las estructuras.
   //===========================================================================

   IF lOk

      FOR EACH hTabla IN aTablas

         cTabla := ;
            HB_HGetDef( ;
               hTabla, ;
               "tabla", ;
               "" )

         IF Empty( cTabla )
            LOOP
         ENDIF

         //--------------------------------------------------------------------
         // backup_control es administrativa.
         //---------------------------------------------------------------------------

         IF Lower( cTabla ) == "backup_control"
            LOOP
         ENDIF

         //--------------------------------------------------------------------
         // Mostrar tabla actual.
         //---------------------------------------------------------------------------

         IF AppData:oWaitSay != NIL

            AppData:oWaitSay:cText := ;
               "Verificando estructura: " + ;
               cTabla

         ENDIF

         ProcessMessages()

         //--------------------------------------------------------------------
         // Crear tabla si no existe.
         //---------------------------------------------------------------------------

         IF ! ::CrearTablaRemota( cTabla )

            lOk := .F.

            EXIT

         ENDIF

      NEXT

   ENDIF

   //===========================================================================
   // SEGUNDA PASADA
   //
   // Sincronizar informaci?n.
   //===========================================================================

   IF lOk

      FOR EACH hTabla IN aTablas

         cTabla := ;
            HB_HGetDef( ;
               hTabla, ;
               "tabla", ;
               "" )

         IF Empty( cTabla )
            LOOP
         ENDIF

         IF Lower( cTabla ) == "backup_control"
            LOOP
         ENDIF

         //--------------------------------------------------------------------
         // Sincronizaci?n completa de esta tabla.
         //---------------------------------------------------------------------------

         IF ! ::SincronizarTabla( cTabla )

            lOk := .F.

            EXIT

         ENDIF

      NEXT

   ENDIF

   //---------------------------------------------------------------------------
   // Restaurar comprobaci?n de FK.
   //---------------------------------------------------------------------------

   IF ::oRemoto != NIL

      IF ::oRemoto:lConnected

         ::oRemoto:Execute( ;
            "SET FOREIGN_KEY_CHECKS=1" )

      ENDIF

   ENDIF

   //---------------------------------------------------------------------------
   // Finalizando.
   //---------------------------------------------------------------------------

   IF lOk

      IF AppData:oWaitSay != NIL

         AppData:oWaitSay:cText := ;
            "Finalizando respaldo..."

      ENDIF

      //-----------------------------------------------------------------------
      // Si todo termin? correctamente, llevar la barra al final.
      //
      // Esto tambi?n cubre una base completamente vac?a donde usamos nMax=1.
      //---------------------------------------------------------------------------

      IF AppData:oWaitOnMeter != NIL

         AppData:oWaitOnMeter:nValue := ;
            AppData:oWaitOnMeter:nMax

      ENDIF

      ProcessMessages()

   ENDIF

   //---------------------------------------------------------------------------
   // Cerrar WaitOnMeter.
   //
   // Despu?s de abrirlo, ?ste es nuestro ?nico punto de cierre.
   //---------------------------------------------------------------------------

   IF lWait
      Wait_Off()
   ENDIF

   //---------------------------------------------------------------------------
   // Cerrar conexi?n VPS.
   //---------------------------------------------------------------------------

   ::CerrarRemoto()
   ::CerrarLocalBackup()

RETURN lOk