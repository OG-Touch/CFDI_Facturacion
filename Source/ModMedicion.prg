/*
 * ModMedicion.prg  (TEMPORAL: diagnostico de lentitud con base en VPS)
 *
 * Solo mide si existe MEDIR.txt junto al ejecutable; sin ese archivo no hace
 * nada (ni una consulta). Escribe en MEDICION.log junto al ejecutable:
 *   fecha hora | parte | segundos | consultas | KB recibidos | nota
 *
 * Consultas y KB salen del propio servidor (SHOW SESSION STATUS de la conexion
 * AppData:oMySQLMain): Questions = sentencias que mando el programa (incluye las
 * de los datasets del browse) y Bytes_sent = bytes que el servidor le mando.
 * A cada lectura se le resta la propia consulta de estado.
 *
 * Uso:  MedirIni( "Rozep: cargar browse" ) ... MedirFin( "Rozep: cargar browse", cNota )
 *       MedirNota( cParte, cTexto ) agrega un texto a la nota de una parte abierta.
 */
#include "Xailer.ch"

STATIC s_lActivo := NIL
STATIC s_hPartes := NIL

//------------------------------------------------------------------------------
FUNCTION MedirActivo()
   IF s_lActivo == NIL
      s_lActivo := hb_FileExists( Application:cDirectory + "MEDIR.txt" )
      s_hPartes := { => }
   ENDIF
   RETURN s_lActivo

//------------------------------------------------------------------------------
FUNCTION MedirIni( cParte )
   LOCAL aC
   IF !MedirActivo()
      RETURN NIL
   ENDIF
   aC := MedirContadores()
   s_hPartes[ cParte ] := { hb_MilliSeconds(), aC[ 1 ], aC[ 2 ], "", aC[ 1 ], hb_MilliSeconds(), 0 }
   RETURN NIL

//------------------------------------------------------------------------------
FUNCTION MedirNota( cParte, cTexto )
   IF !MedirActivo() .OR. !hb_HHasKey( s_hPartes, cParte )
      RETURN NIL
   ENDIF
   s_hPartes[ cParte ][ 4 ] += IIF( Empty( s_hPartes[ cParte ][ 4 ] ), "", "; " ) + hb_ValToStr( cTexto )
   RETURN NIL

//------------------------------------------------------------------------------
// Marca intermedia: agrega a la nota "etiqueta: N consultas, S s" desde la marca
// anterior (o desde MedirIni). Cada marca cuesta una consulta de estado, que se
// descuenta del conteo pero no del tiempo.
FUNCTION MedirPaso( cParte, cEtiqueta )
   LOCAL aP, aC, nAhora
   IF !MedirActivo() .OR. !hb_HHasKey( s_hPartes, cParte )
      RETURN NIL
   ENDIF
   aP := s_hPartes[ cParte ]
   aC := MedirContadores()
   nAhora := hb_MilliSeconds()
   aP[ 4 ] += IIF( Empty( aP[ 4 ] ), "", "; " ) + cEtiqueta + ": " + ;
              hb_NToS( aC[ 1 ] - aP[ 5 ] - 1 ) + "q " + LTrim( Str( ( nAhora - aP[ 6 ] ) / 1000, 7, 3 ) ) + "s"
   aP[ 5 ] := aC[ 1 ]
   aP[ 6 ] := nAhora
   aP[ 7 ]++
   RETURN NIL

//------------------------------------------------------------------------------
FUNCTION MedirFin( cParte, cNota )
   LOCAL aIni, aC, nSeg, nQ, nKB, cLinea, cArchivo, cTexto
   IF !MedirActivo() .OR. !hb_HHasKey( s_hPartes, cParte )
      RETURN NIL
   ENDIF
   aIni := s_hPartes[ cParte ]
   hb_HDel( s_hPartes, cParte )
   aC   := MedirContadores()
   nSeg := ( hb_MilliSeconds() - aIni[ 1 ] ) / 1000
   nQ   := aC[ 1 ] - aIni[ 2 ] - 1 - aIni[ 7 ]  // sin los SHOW STATUS (final y pasos)
   nKB  := ( aC[ 2 ] - aIni[ 3 ] ) / 1024
   cTexto := aIni[ 4 ]
   IF HB_ISCHAR( cNota ) .AND. !Empty( cNota )
      cTexto += IIF( Empty( cTexto ), "", "; " ) + cNota
   ENDIF
   cLinea := DToS( Date() ) + " " + Time() + " | " + PadR( cParte, 32 ) + " | " + ;
             Str( nSeg, 8, 3 ) + " s | " + Str( nQ, 5 ) + " consultas | " + ;
             Str( nKB, 10, 1 ) + " KB | " + cTexto + Chr( 13 ) + Chr( 10 )
   cArchivo := Application:cDirectory + "MEDICION.log"
   hb_MemoWrit( cArchivo, IIF( hb_FileExists( cArchivo ), hb_MemoRead( cArchivo ), "" ) + cLinea )
   RETURN NIL

//------------------------------------------------------------------------------
// { Questions, Bytes_sent } de la sesion actual.
STATIC FUNCTION MedirContadores()
   LOCAL aFilas, aF, nQ := 0, nB := 0
   TRY
      aFilas := AppData:oMySQLMain:QueryArray( ;
                   "SHOW SESSION STATUS WHERE Variable_name IN ('Questions','Bytes_sent')" )
      IF HB_ISARRAY( aFilas )
         FOR EACH aF IN aFilas
            IF Upper( hb_ValToStr( aF[ 1 ] ) ) == "QUESTIONS"
               nQ := Val( hb_ValToStr( aF[ 2 ] ) )
            ELSE
               nB := Val( hb_ValToStr( aF[ 2 ] ) )
            ENDIF
         NEXT
      ENDIF
   CATCH
   END TRY
   RETURN { nQ, nB }
