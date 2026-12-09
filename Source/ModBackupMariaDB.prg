/*
 * Proyecto: CFDI_OREGANO
 * Fichero:  ModBackupMariaDB.prg
 * Descripcion: Respaldo automatico de la base de datos MariaDB (AppData:oMySQLMain)
 *              hacia una carpeta local y, si esta configurada/detectada, hacia una
 *              carpeta sincronizada en la nube (Google Drive / OneDrive / Dropbox).
 *
 *              Objetivo: que el catalogo de clientes y demas datos no se pierdan
 *              si la PC del cliente se formatea, ya que las facturas timbradas
 *              quedan en el portal del SAT pero el resto de la informacion (clientes,
 *              precios, historico interno, etc.) solo vive en esta base de datos.
 *
 *              Se genera un archivo .sql en texto plano (DROP TABLE + CREATE TABLE +
 *              INSERT) que se puede restaurar en cualquier servidor MariaDB/MySQL
 *              nuevo simplemente importandolo (ej: con HeidiSQL, phpMyAdmin, o
 *              "mysql -u root -p basedatos < archivo.sql").
 *
 *              No depende de mysqldump.exe ni de ninguna herramienta externa: usa
 *              unicamente la conexion MariaDB que la aplicacion ya tiene abierta.
 *
 * Uso:      Llamar a RespaldoMariaDB_Ejecutar() antes de cerrar el programa.
 *           Ya esta conectado en MenuCFDI.prg (METHOD FormClose y METHOD ButtonEx8Click).
 *
 *           Tambien se puede forzar manualmente (por ejemplo desde un boton de menu)
 *           llamando RespaldoMariaDB_Ejecutar( .T. ) para saltarse el "ya se hizo hoy".
 *
 * Configuracion: se crea/usa el archivo RespaldoDB.ini junto al ejecutable, seccion
 *           [Respaldo]:
 *              Activo=1|0            -> activa/desactiva el respaldo automatico
 *              RutaNube=<carpeta>    -> carpeta sincronizada en la nube (vacio = autodetectar
 *                                       Google Drive / OneDrive / Dropbox en el perfil del usuario)
 *              RutaLocal=<carpeta>   -> donde guardar la copia local (vacio = Respaldos\ junto al exe)
 *              DiasRetencion=15      -> cuantos dias de respaldos conservar (se borran los mas viejos)
 *              UltimoRespaldo=       -> se actualiza solo, informativo
 *
 * Autor:    Generado con ayuda de Claude para Gabriel Ornelas (Asistencia en Sistemas
 *           de Informacion), a partir del codigo existente del proyecto.
 * Fecha:    17/08/2026
 */

#include "Xailer.ch"
#include "FileIO.ch"
#include "directry.ch"

#define RESPALDO_MAX_FILAS_POR_INSERT    300
#define RESPALDO_DIAS_RETENCION_DEFAULT  15

//------------------------------------------------------------------------------
// Punto de entrada principal. Debe llamarse ANTES de cerrar la conexion MySQL
// y ANTES de Application:Terminate().
//
// lForzar  -> .T. ignora el control de "ya se hizo hoy" y corre de todas formas
//             (util para un boton de "Respaldar ahora" en el menu, si se agrega).
//
// Nunca lanza un error hacia arriba: cualquier problema se registra en
// RespaldoDB_Log.txt y la funcion regresa .F., para no impedir jamas que el
// programa se cierre normalmente.
//------------------------------------------------------------------------------
FUNCTION RespaldoMariaDB_Ejecutar( lForzar )
   LOCAL oIni, cCarpetaNube, cCarpetaLocal, nDiasRetencion
   LOCAL cArchivo, cIdEmpresa, lOk := .F., lContinuar := .T.
   LOCAL oError, oErrorVolcado

   DEFAULT lForzar TO .F.

   // OJO: esta version NO usa RETURN dentro del TRY/CATCH -- este compilador
   // (Harbour/Xailer) no permite "RETURN from within of SEQUENCE code".
   // En su lugar se usa la bandera lContinuar para saltarse el resto del
   // bloque cuando ya no hay nada que hacer.

   TRY

      IF AppData:oMySQLMain == NIL .OR. !AppData:oMySQLMain:lConnected
         RespaldoMariaDB_Log( "Respaldo omitido: no hay conexion activa a MariaDB (AppData:oMySQLMain)." )
         lContinuar := .F.
      ENDIF

      IF lContinuar
         oIni := RespaldoMariaDB_GetIni()
         IF oIni:GetEntry( "Respaldo", "Activo" ) == "0"
            lContinuar := .F.
         ENDIF
      ENDIF

      IF lContinuar
         // OJO: no usar IIF() aqui -- IIF() evalua sus 3 parametros SIEMPRE
         // (es una funcion normal, no un operador perezoso), asi que
         // AllTrim(AppData:cIdCompany) tronaria si cIdCompany viniera NIL.
         IF Empty( AppData:cIdCompany )
            cIdEmpresa := "GENERAL"
         ELSE
            cIdEmpresa := AllTrim( AppData:cIdCompany )
         ENDIF
         cCarpetaLocal  := RespaldoMariaDB_CarpetaLocal( oIni )
         cCarpetaNube   := RespaldoMariaDB_CarpetaNube( oIni )
         nDiasRetencion := Val( oIni:GetEntry( "Respaldo", "DiasRetencion" ) )
         IF nDiasRetencion <= 0
            nDiasRetencion := RESPALDO_DIAS_RETENCION_DEFAULT
         ENDIF

         IF !lForzar .AND. RespaldoMariaDB_YaHechoHoy( cCarpetaLocal, cIdEmpresa )
            lOk       := .T.     // ya existe un respaldo de hoy: no repetirlo en cada cierre
            lContinuar:= .F.
         ENDIF
      ENDIF

      IF lContinuar
         cArchivo := cCarpetaLocal + "Respaldo_" + cIdEmpresa + "_" + ;
                     DToS( Date() ) + "_" + StrTran( Time(), ":", "" ) + ".sql"

         Wait_On( "Generando respaldo de seguridad de la base de datos..." )

         // Igual que en ModXML2SQL.prg: hay que apagar el bombeo de mensajes
         // mientras se hacen varias consultas seguidas sobre la misma conexion,
         // si no MariaDB tira "Commands out of sync [# 2014]" porque algo
         // (el propio Wait_On, un timer, etc.) reentra y dispara otra consulta
         // antes de que se termine de leer el resultado de la anterior.
         AppData:oMySQLMain:lAllowProcessMessages := .F.

         TRY
            lOk := RespaldoMariaDB_Volcar( cArchivo )
         CATCH oErrorVolcado
            lOk := .F.
            RespaldoMariaDB_Log( "ERROR generando el respaldo: " + oErrorVolcado:Description )
         END

         AppData:oMySQLMain:lAllowProcessMessages := .T.

         Wait_Off()

         IF lOk
            RespaldoMariaDB_Log( "Respaldo local generado correctamente: " + cArchivo )

            IF !Empty( cCarpetaNube )
               IF hb_DirExists( cCarpetaNube )
                  IF hb_FCopy( cArchivo, cCarpetaNube + hb_FNameNameExt( cArchivo ) ) == 0
                     RespaldoMariaDB_Log( "Copiado a carpeta en la nube: " + cCarpetaNube )
                  ELSE
                     RespaldoMariaDB_Log( "AVISO: no se pudo copiar el respaldo a la carpeta en la nube: " + cCarpetaNube )
                  ENDIF
               ELSE
                  RespaldoMariaDB_Log( "AVISO: la carpeta en la nube configurada/detectada no existe: " + cCarpetaNube )
               ENDIF
            ELSE
               RespaldoMariaDB_Log( "AVISO: no hay carpeta en la nube configurada ni detectada (revisa RutaNube en RespaldoDB.ini). Solo se guardo copia local." )
            ENDIF

            oIni:SetEntry( "Respaldo", "UltimoRespaldo", DToC( Date() ) + " " + Time() )

            RespaldoMariaDB_Limpiar( cCarpetaLocal, cIdEmpresa, nDiasRetencion )
            IF !Empty( cCarpetaNube ) .AND. hb_DirExists( cCarpetaNube )
               RespaldoMariaDB_Limpiar( cCarpetaNube, cIdEmpresa, nDiasRetencion )
            ENDIF
         ENDIF
      ENDIF

   CATCH oError
      Wait_Off()
      lOk := .F.
      RespaldoMariaDB_Log( "ERROR inesperado en RespaldoMariaDB_Ejecutar: " + oError:Description )
   END

RETURN lOk

//------------------------------------------------------------------------------
// Vuelca toda la base de datos activa (AppData:oMySQLMain) a un archivo .sql
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_Volcar( cArchivo )
   LOCAL nHandle, aTablas, aFilaTabla, cTabla, oErrorTabla

   nHandle := FCreate( cArchivo )
   IF nHandle == -1
      RespaldoMariaDB_Log( "No se pudo crear el archivo de respaldo: " + cArchivo )
      RETURN .F.
   ENDIF

   RespaldoMariaDB_Escribe( nHandle, "-- Respaldo automatico de MariaDB" + CRLF )
   RespaldoMariaDB_Escribe( nHandle, "-- Empresa: " + AllTrim( AppData:cIdCompany ) + "   Fecha: " + DToC( Date() ) + " " + Time() + CRLF )
   RespaldoMariaDB_Escribe( nHandle, "-- Generado automaticamente por CFDI_OREGANO (ModBackupMariaDB.prg)" + CRLF + CRLF )
   RespaldoMariaDB_Escribe( nHandle, "SET NAMES 'latin1';" + CRLF )
   RespaldoMariaDB_Escribe( nHandle, "SET FOREIGN_KEY_CHECKS=0;" + CRLF + CRLF )

   aTablas := AppData:oMySQLMain:QueryArray( "SHOW TABLES" )
   IF aTablas == NIL
      aTablas := {}
   ENDIF

   FOR EACH aFilaTabla IN aTablas
      cTabla := aFilaTabla[1]
      TRY
         RespaldoMariaDB_VolcarTabla( nHandle, cTabla )
      CATCH oErrorTabla
         RespaldoMariaDB_Log( "AVISO: fallo el respaldo de la tabla '" + cTabla + "': " + oErrorTabla:Description )
      END
   NEXT

   RespaldoMariaDB_Escribe( nHandle, CRLF + "SET FOREIGN_KEY_CHECKS=1;" + CRLF )

   FClose( nHandle )

RETURN .T.

//------------------------------------------------------------------------------
// Vuelca una tabla individual: DROP + CREATE (via SHOW CREATE TABLE) + INSERT
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_VolcarTabla( nHandle, cTabla )
   LOCAL aCreate, cCreateSQL, aCols, aFilaCol, aDatos
   LOCAL cListaCols, cColsClause, aTipos, n, nCol, nEnLote, cLinea, cTipoActual

   // --- Estructura exacta de la tabla (la genera el propio motor MariaDB) ---
   aCreate := AppData:oMySQLMain:QueryArray( "SHOW CREATE TABLE `" + cTabla + "`" )
   IF aCreate == NIL .OR. Len( aCreate ) == 0
      RespaldoMariaDB_Log( "AVISO: no se obtuvo estructura de la tabla '" + cTabla + "'" )
      RETURN NIL
   ENDIF
   cCreateSQL := aCreate[1][2]

   RespaldoMariaDB_Escribe( nHandle, "-- ----------------------------------------" + CRLF )
   RespaldoMariaDB_Escribe( nHandle, "-- Tabla: " + cTabla + CRLF )
   RespaldoMariaDB_Escribe( nHandle, "DROP TABLE IF EXISTS `" + cTabla + "`;" + CRLF )
   RespaldoMariaDB_Escribe( nHandle, cCreateSQL + ";" + CRLF + CRLF )

   // --- Nombres y tipos de columnas, en el orden fisico de la tabla ---
   aCols := AppData:oMySQLMain:QueryArray( "SHOW COLUMNS FROM `" + cTabla + "`" )
   IF aCols == NIL
      aCols := {}
   ENDIF

   cListaCols := ""
   aTipos     := {}
   FOR EACH aFilaCol IN aCols
      cListaCols += IIF( Empty( cListaCols ), "", "," ) + "`" + aFilaCol[1] + "`"
      AAdd( aTipos, Lower( aFilaCol[2] ) )    // ej: "varchar(50)", "decimal(10,2)", "blob", "tinyint(1)"
   NEXT

   // --- Datos ---
   aDatos := AppData:oMySQLMain:QueryArray( "SELECT * FROM `" + cTabla + "`" )
   IF aDatos == NIL
      aDatos := {}
   ENDIF

   IF Len( aDatos ) == 0
      RespaldoMariaDB_Escribe( nHandle, "-- (sin registros)" + CRLF + CRLF )
      RETURN NIL
   ENDIF

   // Si por alguna razon no se pudo leer SHOW COLUMNS, se hace INSERT sin
   // lista de columnas (posicional, igual que SELECT * respeta el orden fisico)
   cColsClause := IIF( Empty( cListaCols ), "", " (" + cListaCols + ")" )

   nEnLote := 0
   FOR n := 1 TO Len( aDatos )

      IF nEnLote == 0
         IF n > 1
            RespaldoMariaDB_Escribe( nHandle, ";" + CRLF )
         ENDIF
         RespaldoMariaDB_Escribe( nHandle, "INSERT INTO `" + cTabla + "`" + cColsClause + " VALUES" + CRLF )
      ELSE
         RespaldoMariaDB_Escribe( nHandle, "," + CRLF )
      ENDIF

      cLinea := "("
      FOR nCol := 1 TO Len( aDatos[n] )
         IF nCol > 1
            cLinea += ","
         ENDIF
         // OJO: no usar IIF() aqui -- evaluaria aTipos[nCol] aunque nCol
         // se saliera del rango, y eso truena ("Bound error") en Harbour.
         IF nCol <= Len( aTipos )
            cTipoActual := aTipos[nCol]
         ELSE
            cTipoActual := ""
         ENDIF
         cLinea += RespaldoMariaDB_ValorSQL( aDatos[n][nCol], cTipoActual )
      NEXT
      cLinea += ")"
      RespaldoMariaDB_Escribe( nHandle, cLinea )

      nEnLote++
      IF nEnLote >= RESPALDO_MAX_FILAS_POR_INSERT
         nEnLote := 0
      ENDIF
   NEXT
   RespaldoMariaDB_Escribe( nHandle, ";" + CRLF + CRLF )

RETURN NIL

//------------------------------------------------------------------------------
// Convierte un valor Harbour (ya tipado por el driver de MariaDB) a su
// representacion literal en SQL, lista para un INSERT.
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_ValorSQL( xValor, cTipoCol )
   LOCAL cTipo := ValType( xValor )

   DEFAULT cTipoCol TO ""

   IF xValor == NIL
      RETURN "NULL"
   ENDIF

   DO CASE
   CASE cTipo == "C" .OR. cTipo == "M"
      IF "blob" $ cTipoCol .OR. "binary" $ cTipoCol
         IF Empty( xValor )
            RETURN "NULL"
         ENDIF
         RETURN "0x" + RespaldoMariaDB_Str2Hex( xValor )
      ENDIF
      RETURN "'" + RespaldoMariaDB_EscapaTexto( xValor ) + "'"

   CASE cTipo == "N"
      RETURN RespaldoMariaDB_NumSQL( xValor )

   CASE cTipo == "D"
      IF Empty( xValor )
         RETURN "NULL"
      ENDIF
      RETURN "'" + StrZero( Year( xValor ), 4 ) + "-" + StrZero( Month( xValor ), 2 ) + "-" + StrZero( Day( xValor ), 2 ) + "'"

   CASE cTipo == "T"
      RETURN "'" + hb_TToC( xValor, "YYYY-MM-DD", "HH:MM:SS" ) + "'"

   CASE cTipo == "L"
      RETURN IIF( xValor, "1", "0" )

   OTHERWISE
      RETURN "NULL"
   ENDCASE

RETURN "NULL"

//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_EscapaTexto( cTexto )

   cTexto := StrTran( cTexto, "\", "\\" )
   cTexto := StrTran( cTexto, "'", "\'" )
   cTexto := StrTran( cTexto, Chr(13), "\r" )
   cTexto := StrTran( cTexto, Chr(10), "\n" )
   cTexto := StrTran( cTexto, Chr(0), "" )

RETURN cTexto

//------------------------------------------------------------------------------
// Convierte texto binario (blob) a hexadecimal, sin depender de funciones
// hb_* que pudieran no existir en todas las versiones de Harbour.
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_Str2Hex( cTexto )
   LOCAL cHex := "", n, nByte
   LOCAL cDigitos := "0123456789ABCDEF"

   FOR n := 1 TO Len( cTexto )
      nByte := Asc( SubStr( cTexto, n, 1 ) )
      cHex  += SubStr( cDigitos, Int( nByte / 16 ) + 1, 1 ) + SubStr( cDigitos, ( nByte % 16 ) + 1, 1 )
   NEXT

RETURN cHex

//------------------------------------------------------------------------------
// Convierte un numero a texto SQL sin depender de SET DECIMAL / SET FIXED
// (que la aplicacion cambia globalmente) y sin perder precision en importes.
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_NumSQL( nValor )
   LOCAL cTexto

   IF nValor == Int( nValor ) .AND. Abs( nValor ) < 1000000000000000
      cTexto := AllTrim( Str( nValor, 18, 0 ) )
   ELSE
      cTexto := AllTrim( Str( nValor, 24, 8 ) )
      DO WHILE Right( cTexto, 1 ) == "0"
         cTexto := Left( cTexto, Len( cTexto ) - 1 )
      ENDDO
      IF Right( cTexto, 1 ) == "."
         cTexto += "0"
      ENDIF
   ENDIF

RETURN cTexto

//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_Escribe( nHandle, cTexto )
RETURN FWrite( nHandle, cTexto, Len( cTexto ) )

//------------------------------------------------------------------------------
// Ya se genero un respaldo hoy para esta empresa? (evita repetirlo en cada
// cierre del programa si el usuario abre/cierra varias veces al dia)
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_YaHechoHoy( cCarpetaLocal, cIdEmpresa )
   LOCAL aArchivos

   IF !hb_DirExists( cCarpetaLocal )
      RETURN .F.
   ENDIF

   aArchivos := hb_DirScan( cCarpetaLocal + "Respaldo_" + cIdEmpresa + "_" + DToS( Date() ) + "*.sql" )

RETURN ( aArchivos != NIL .AND. Len( aArchivos ) > 0 )

//------------------------------------------------------------------------------
// Borra respaldos (de esta empresa) mas viejos que nDiasRetener, en la
// carpeta indicada (se usa tanto para la carpeta local como para la nube)
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_Limpiar( cCarpeta, cIdEmpresa, nDiasRetener )
   LOCAL aArchivos, cArchivo, cFechaTxt, dFecha, nPrefijo

   IF !hb_DirExists( cCarpeta )
      RETURN NIL
   ENDIF

   aArchivos := hb_DirScan( cCarpeta + "Respaldo_" + cIdEmpresa + "_*.sql" )
   IF aArchivos == NIL
      RETURN NIL
   ENDIF

   nPrefijo := Len( "Respaldo_" + cIdEmpresa + "_" ) + 1

   FOR EACH cArchivo IN aArchivos
      cFechaTxt := SubStr( cArchivo, nPrefijo, 8 )     // YYYYMMDD
      IF Len( cFechaTxt ) == 8 .AND. IsDigit( SubStr( cFechaTxt, 1, 1 ) )
         dFecha := CToD( SubStr( cFechaTxt, 5, 2 ) + "/" + SubStr( cFechaTxt, 7, 2 ) + "/" + SubStr( cFechaTxt, 1, 4 ) )
         IF !Empty( dFecha ) .AND. dFecha < ( Date() - nDiasRetener )
            TRY
               FErase( cCarpeta + cArchivo )
            CATCH
            END
         ENDIF
      ENDIF
   NEXT

RETURN NIL

//------------------------------------------------------------------------------
// Carpeta local donde se arma el .sql antes de copiarlo a la nube
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_CarpetaLocal( oIni )
   LOCAL cCarpeta := oIni:GetEntry( "Respaldo", "RutaLocal" )

   IF Empty( cCarpeta )
      cCarpeta := Application:cDirectory + "Respaldos\"
   ENDIF
   IF Right( cCarpeta, 1 ) != "\"
      cCarpeta += "\"
   ENDIF

   RespaldoMariaDB_CrearCarpeta( cCarpeta )

RETURN cCarpeta

//------------------------------------------------------------------------------
// Carpeta en la nube: usa RutaNube del ini si esta configurada; si no,
// intenta detectar Google Drive / OneDrive / Dropbox en el perfil de Windows.
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_CarpetaNube( oIni )
   LOCAL cCarpeta := oIni:GetEntry( "Respaldo", "RutaNube" )
   LOCAL cPerfil, aCandidatos, cCand

   IF !Empty( cCarpeta )
      IF Right( cCarpeta, 1 ) != "\"
         cCarpeta += "\"
      ENDIF
      RespaldoMariaDB_CrearCarpeta( cCarpeta )
      RETURN cCarpeta
   ENDIF

   cCarpeta := ""
   cPerfil  := GetEnv( "USERPROFILE" )
   IF !Empty( cPerfil )
      aCandidatos := { "Google Drive", "GoogleDrive", "OneDrive", "Dropbox" }
      FOR EACH cCand IN aCandidatos
         IF hb_DirExists( cPerfil + "\" + cCand )
            cCarpeta := cPerfil + "\" + cCand + "\RespaldosCFDI\"
            EXIT
         ENDIF
      NEXT

      // OneDrive de cuenta empresarial no se llama "OneDrive" a secas, sino
      // "OneDrive - NombreDeLaEmpresa" -- se busca por si el caso exacto no aplico
      IF Empty( cCarpeta )
         cCarpeta := RespaldoMariaDB_BuscaCarpetaOneDriveEmpresa( cPerfil )
      ENDIF
   ENDIF

   IF !Empty( cCarpeta )
      RespaldoMariaDB_CrearCarpeta( cCarpeta )
   ENDIF

RETURN cCarpeta

//------------------------------------------------------------------------------
// Busca "OneDrive - NombreDeLaEmpresa" (asi se llama la carpeta cuando el
// OneDrive es de una cuenta empresarial/M365, en vez de "OneDrive" a secas)
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_BuscaCarpetaOneDriveEmpresa( cPerfil )
   LOCAL aCarpetas, cNombre

   aCarpetas := hb_DirScan( cPerfil + "\OneDrive*", "D" )
   IF aCarpetas != NIL
      FOR EACH cNombre IN aCarpetas
         IF hb_DirExists( cPerfil + "\" + cNombre )
            RETURN cPerfil + "\" + cNombre + "\RespaldosCFDI\"
         ENDIF
      NEXT
   ENDIF

RETURN ""

//------------------------------------------------------------------------------
// Crea una carpeta (y las carpetas padre necesarias) si no existe
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_CrearCarpeta( cCarpeta )
   LOCAL aPartes, cAcum := "", cParte

   IF hb_DirExists( cCarpeta )
      RETURN .T.
   ENDIF

   aPartes := hb_ATokens( cCarpeta, "\" )
   FOR EACH cParte IN aPartes
      IF Empty( cParte )
         LOOP
      ENDIF
      cAcum += cParte + "\"
      IF !hb_DirExists( cAcum )
         MAKEDIR( cAcum )
      ENDIF
   NEXT

RETURN hb_DirExists( cCarpeta )

//------------------------------------------------------------------------------
// Abre (o crea con valores por defecto) RespaldoDB.ini junto al ejecutable
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_GetIni()
   LOCAL oIni
   LOCAL cArchivoIni := Application:cDirectory + "RespaldoDB.ini"

   oIni := TIni():New( cArchivoIni )

   IF Empty( oIni:GetEntry( "Respaldo", "Activo" ) )
      oIni:SetEntry( "Respaldo", "Activo", "1" )
   ENDIF
   IF Empty( oIni:GetEntry( "Respaldo", "DiasRetencion" ) )
      oIni:SetEntry( "Respaldo", "DiasRetencion", AllTrim( Str( RESPALDO_DIAS_RETENCION_DEFAULT ) ) )
   ENDIF
   IF oIni:GetEntry( "Respaldo", "RutaNube" ) == NIL
      oIni:SetEntry( "Respaldo", "RutaNube", "" )
   ENDIF
   IF oIni:GetEntry( "Respaldo", "RutaLocal" ) == NIL
      oIni:SetEntry( "Respaldo", "RutaLocal", "" )
   ENDIF

RETURN oIni

//------------------------------------------------------------------------------
// Registra un mensaje con fecha/hora en RespaldoDB_Log.txt (junto al ejecutable)
//------------------------------------------------------------------------------
STATIC FUNCTION RespaldoMariaDB_Log( cMensaje )
   LOCAL nHandle
   LOCAL cArchivoLog := Application:cDirectory + "RespaldoDB_Log.txt"

   TRY
      IF !hb_FileExists( cArchivoLog )
         nHandle := FCreate( cArchivoLog )
      ELSE
         nHandle := FOpen( cArchivoLog, FO_WRITE )
         IF nHandle != -1
            FSeek( nHandle, 0, FS_END )
         ENDIF
      ENDIF
      IF nHandle != -1
         FWrite( nHandle, DToC( Date() ) + " " + Time() + " - " + cMensaje + CRLF )
         FClose( nHandle )
      ENDIF
   CATCH
   END

RETURN NIL
