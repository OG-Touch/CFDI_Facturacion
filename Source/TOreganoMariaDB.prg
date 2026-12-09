/* Oregano Gourmet - DataSource MariaDB con diagnostico y reconexion controlada.
   No repite sentencias SQL fallidas. No reconecta durante una transaccion incierta.
   El diagnostico utiliza ModDiagnostico.prg (OreganoDiag).
*/
#include "Xailer.ch"

CLASS TOreganoMariaDB FROM TMariaDBDataSource

   DATA lReconectando INIT .F.
   DATA lConexionPerdida INIT .F.
   DATA lTransaccionActiva INIT .F.
   DATA lTransaccionIncierta INIT .F.
   DATA nMaxIntentos INIT 2

   METHOD Connect( cConnect )
   METHOD Execute( cQuery, cOperation, @aData, @aHeaders, lHash )
   METHOD CheckError( cArgument, nStackLevel )
   METHOD AsegurarConexion( cOrigen )
   METHOD ReConectar( cOrigen )

ENDCLASS

METHOD Connect( cConnect ) CLASS TOreganoMariaDB
   LOCAL lOk, nInicio := Seconds()

   OreganoDiag( "MariaDB", "CONNECT_INICIO" )

   lOk := ::Super:Connect( cConnect )
   IF lOk
      ::lConexionPerdida := .F.
   ENDIF

   OreganoDiag( "MariaDB", "CONNECT_FIN OK=" + IF( lOk, "SI", "NO" ) + ;
      " MS=" + OreganoSqlMs( nInicio ) )

RETURN lOk

METHOD Execute( cQuery, cOperation, aData, aHeaders, lHash ) CLASS TOreganoMariaDB
   LOCAL lOk, nInicio := Seconds(), cAccion := OreganoSqlAccion( cQuery )
   LOCAL lEsInicio := cAccion == "START" .OR. cAccion == "BEGIN"
   LOCAL lEsFin := cAccion == "COMMIT" .OR. cAccion == "ROLLBACK"

   // No iniciar consultas sobre una transaccion cuyo resultado se desconoce.
   IF ::lTransaccionIncierta
      OreganoDiag( "MariaDB", "SQL_BLOQUEADO TRANSACCION_INCIERTA " + cAccion )
      RETURN .F.
   ENDIF

   // Solo recuperar antes de una NUEVA operacion y fuera de transacciones.
   IF ::lConexionPerdida .AND. !::lReconectando
      IF ::lTransaccionActiva .OR. !::ReConectar( "ANTES_" + cAccion )
         OreganoDiag( "MariaDB", "SQL_SIN_CONEXION " + cAccion )
         RETURN .F.
      ENDIF
   ENDIF

   OreganoDiag( "MariaDB", "SQL_INICIO " + cAccion )
   lOk := ::Super:Execute( cQuery, cOperation, @aData, @aHeaders, lHash )
   OreganoDiag( "MariaDB", "SQL_FIN " + cAccion + ;
      " OK=" + IF( lOk, "SI", "NO" ) + " MS=" + OreganoSqlMs( nInicio ) )

   IF lOk
      IF lEsInicio
         ::lTransaccionActiva := .T.
      ELSEIF lEsFin
         ::lTransaccionActiva := .F.
      ENDIF
   ELSEIF ::lConexionPerdida .AND. ( ::lTransaccionActiva .OR. lEsFin )
      ::lTransaccionIncierta := .T.
      OreganoDiag( "MariaDB", "ALERTA TRANSACCION_INCIERTA " + cAccion )
   ENDIF
RETURN lOk

METHOD CheckError( cArgument, nStackLevel ) CLASS TOreganoMariaDB
   LOCAL nCodigo := ::nLastError
   LOCAL cDetalle := ::cLastError

   IF nCodigo != 0

      OreganoDiag( "MariaDB", "ERROR CODIGO=" + LTrim( Str( nCodigo ) ) + ;
         " DETALLE=" + Left( cDetalle, 250 ) )

      IF nCodigo == 2003 .OR. nCodigo == 2006 .OR. ;
         nCodigo == 2013 .OR. nCodigo == 2055
         ::lConexionPerdida := .T.
         IF ::lTransaccionActiva
            ::lTransaccionIncierta := .T.
            OreganoDiag( "MariaDB", "ALERTA TRANSACCION_INCIERTA" )
         ENDIF
      ENDIF

   ENDIF
   ::Super:CheckError( cArgument, nStackLevel )

RETURN NIL

METHOD AsegurarConexion( cOrigen ) CLASS TOreganoMariaDB
   IF ::lReconectando .OR. ::lTransaccionIncierta
      RETURN .F.
   ENDIF
   IF !Empty( ::Handle ) .AND. !::lConexionPerdida
      RETURN .T.
   ENDIF
RETURN ::ReConectar( cOrigen )

METHOD ReConectar( cOrigen ) CLASS TOreganoMariaDB
   LOCAL nIntento, lOk := .F., nInicio := Seconds()
   IF ::lReconectando .OR. ::lTransaccionActiva .OR. ::lTransaccionIncierta
      RETURN .F.
   ENDIF
   ::lReconectando := .T.
   OreganoDiag( "MariaDB", "RECONEXION_INICIO " + ;
      IF( ValType( cOrigen ) == "C", cOrigen, "" ) )
   FOR nIntento := 1 TO Max( 1, Min( ::nMaxIntentos, 3 ) )
      OreganoDiag( "MariaDB", "RECONEXION_INTENTO=" + LTrim( Str( nIntento ) ) )
      lOk := ::Connect()
      IF lOk
         EXIT
      ENDIF
   NEXT
   ::lReconectando := .F.
   ::lConexionPerdida := !lOk
   OreganoDiag( "MariaDB", "RECONEXION_FIN OK=" + IF( lOk, "SI", "NO" ) + ;
      " MS=" + OreganoSqlMs( nInicio ) )
RETURN lOk

STATIC FUNCTION OreganoSqlMs( nInicio )
   LOCAL nFin := Seconds()

RETURN LTrim( Str( Int( ( nFin - nInicio + ;
   IF( nFin < nInicio, 86400, 0 ) ) * 1000 ) ) )

STATIC FUNCTION OreganoSqlAccion( cSQL )
   LOCAL cTexto := ""
   LOCAL nPos

   IF ValType( cSQL ) == "C"
      cTexto := Upper( AllTrim( cSQL ) )
      nPos := At( " ", cTexto )
      IF nPos > 0
         cTexto := Left( cTexto, nPos - 1 )
      ENDIF
   ENDIF

RETURN Left( cTexto, 24 )
