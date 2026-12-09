/*
 * Proyecto: CFDI_OREGANO
 * Fichero: TMariaDBReconectar.prg
 * Descripción:
 * Autor:
 * Fecha: 20/10/2026
 */

#include "Xailer.ch"
//------------------------------------------------------------------------------
// TMariaDBDataSource
//
// Soporte de conexión / reconexión para MariaDB - MySQL
//
// Objetivos:
//   - Comprobar si la conexión sigue activa.
//   - Intentar reconectar cuando se haya perdido.
//   - Evitar que CheckError() reconecte automáticamente.
//   - NO repetir automáticamente una sentencia SQL que haya fallado.
//
// IMPORTANTE:
//   AsegurarConexion() garantiza la CONEXION.
//   No garantiza que una sentencia SQL anterior se haya ejecutado.
//------------------------------------------------------------------------------

CLASS TMariaDBDataSource FROM XMariaDBDataSource

   METHOD CheckError( cArgument, nStackLevel )
   METHOD Ping() INLINE ;
      IF( Empty( ::Handle ), ;
          .F., ;
          MYSQL_PING( ::Handle ) == 0 )
   METHOD AsegurarConexion( cArgument )
   METHOD ReConectar( cArgument )

ENDCLASS

//------------------------------------------------------------------------------
// CheckError()
//
// Manejo de errores reportados por MariaDB.
//
// IMPORTANTE:
// Aquí NO intentamos reconectar.
// La rutina que está realizando la operación decidirá si corresponde
// intentar recuperar la conexión.
//------------------------------------------------------------------------------
METHOD CheckError( cArgument, nStackLevel ) CLASS TMariaDBDataSource

   LOCAL cError := ""

   IF ::nLastError == 0
      RETURN NIL
   ENDIF

   IF ValType( cArgument ) == "C"
      cError := cArgument
   ENDIF

   // Evitar mensajes enormes si cArgument contiene una sentencia SQL.
   IF Len( cError ) > 4096
      cError := Left( cError, 4096 ) + "..."
   ENDIF

   DO CASE
   //--------------------------------------------------------------------------
   // Acceso denegado
   //--------------------------------------------------------------------------
   CASE ::nLastError == 1045

      MsgStop( "No se puede conectar con el Servidor." + CRLF + ;
               "Usuario o password incorrecto." )

   //--------------------------------------------------------------------------
   // Can't connect to MySQL server
   //--------------------------------------------------------------------------
   CASE ::nLastError == 2003

      // No hacemos nada aquí.
      // La operación llamadora podrá ejecutar AsegurarConexion().
      //--------------------------------------------------------------------------
      // MySQL server has gone away
      //--------------------------------------------------------------------------
   CASE ::nLastError == 2006

      // No reconectar desde CheckError().
      //--------------------------------------------------------------------------
      // Lost connection to MySQL server
      //--------------------------------------------------------------------------
   CASE ::nLastError == 2013

      // No reconectar desde CheckError().
      //--------------------------------------------------------------------------
      // Commands out of sync
      //--------------------------------------------------------------------------
   CASE ::nLastError == 2014

      // Lo dejamos bajo control de ReConectar().
      // No hacemos reconexión automática aquí.
      //--------------------------------------------------------------------------
      // Foreign Key
      // Cannot delete/update parent row
      //--------------------------------------------------------------------------
   CASE ::nLastError == 1451

      ::NewError( ::cLastError, ;
                  ::nLastError, ;
                  , ;
                  "MySQL:" + cError )

      //--------------------------------------------------------------------------
      // Foreign Key
      // Cannot add/update child row
      //--------------------------------------------------------------------------
   CASE ::nLastError == 1452

      ::NewError( ::cLastError, ;
                  ::nLastError, ;
                  , ;
                  "MySQL:" + cError )

      //--------------------------------------------------------------------------
      // Cualquier otro error
      //--------------------------------------------------------------------------
   OTHERWISE

      ::NewError( ::cLastError, ;
                  ::nLastError, ;
                  , ;
                  "MySQL:" + cError )

   ENDCASE

RETURN NIL

//------------------------------------------------------------------------------
// AsegurarConexion()
//
// Comprueba primero la conexión utilizando mysql_ping().
//
// Si está activa:
//      retorna .T.
//
// Si está caída:
//      intenta reconectar.
//
// NO ejecuta ni repite ninguna sentencia SQL.
//------------------------------------------------------------------------------
METHOD AsegurarConexion( cArgument ) CLASS TMariaDBDataSource

   //--------------------------------------------------------------------------
   // La conexión sigue viva.
   //--------------------------------------------------------------------------
   IF ::Ping()
      RETURN .T.
   ENDIF

   //--------------------------------------------------------------------------
   // La conexión está caída.
   // Intentamos recuperarla.
   //--------------------------------------------------------------------------
RETURN ::ReConectar( cArgument )

//------------------------------------------------------------------------------
// ReConectar()
//
// Intenta restablecer la conexión hasta 10 veces.
//
// Retorna:
//      .T. = conexión recuperada
//      .F. = no fue posible reconectar
//
// IMPORTANTE:
// Este método solamente recupera la CONEXION.
// No vuelve a ejecutar la sentencia SQL que provocó el error.
//------------------------------------------------------------------------------
METHOD ReConectar( cArgument ) CLASS TMariaDBDataSource

   LOCAL lSuccess := .F.
   LOCAL nIntento := 0
   LOCAL cError   := ""

   //--------------------------------------------------------------------------
   // Descripción de la operación que solicitó la reconexión.
   //--------------------------------------------------------------------------
   IF ValType( cArgument ) == "C"
      cError := cArgument
   ELSE
      cError := "<No es posible la Conexión>"
   ENDIF

   //--------------------------------------------------------------------------
   // Evitar mensajes excesivamente grandes.
   //--------------------------------------------------------------------------
   IF Len( cError ) > 4096
      cError := Left( cError, 4096 ) + "..."
   ENDIF

   //--------------------------------------------------------------------------
   // Cerramos la conexión anterior.
   //
   // Conservamos el comportamiento que ya tenías para el error 2014.
   // No quiero modificarlo hasta comprobarlo en tu versión de Xailer.
   //--------------------------------------------------------------------------
   IF ::nLastError != 2014
      ::Disconnect()
   ENDIF

   //--------------------------------------------------------------------------
   // Mostrar al usuario que estamos intentando recuperar la conexión.
   //--------------------------------------------------------------------------
   Wait_On( "Reconectando con el Servidor..." )

   ProcessMessages()

   //--------------------------------------------------------------------------
   // Hasta 10 intentos.
   //--------------------------------------------------------------------------
   FOR nIntento := 1 TO 10

      lSuccess := ::Connect()

      ProcessMessages()

      //------------------------------------------------------------------------
      // Reconexión exitosa.
      // Salimos inmediatamente.
      //------------------------------------------------------------------------
      IF lSuccess
         EXIT
      ENDIF

      //------------------------------------------------------------------------
      // Esperar 1 segundo antes del siguiente intento.
      // Sleep() trabaja en milisegundos.
      //------------------------------------------------------------------------
      Sleep( 1000 )

   NEXT

   Wait_Off()

   //--------------------------------------------------------------------------
   // No fue posible recuperar la conexión.
   //--------------------------------------------------------------------------
   IF ! lSuccess

      ::NewError( ::cLastError, ;
                  ::nLastError, ;
                  , ;
                  "MySQL:" + cError )

      RETURN .F.

   ENDIF

RETURN .T.