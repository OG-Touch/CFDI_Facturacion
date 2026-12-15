/*
 * ModActualizarExe.prg
 * Actualizacion automatica del ejecutable desde una carpeta del servidor.
 *
 * ActualizarExeDesdeServidor() se llama al entrar al sistema (ModAcceso), despues
 * de conectar y de ActualizarEstructuraBD, antes de abrir pantallas.
 *
 *   - La carpeta esta en cat_empresas.ruta_actualizacion (paso 23 de
 *     ModEstructuraBD), p. ej. \\WINSERVER\Oregano. Vacia = no se revisa.
 *   - Si el exe de esa carpeta es MAS NUEVO (fecha de modificacion) que el que
 *     se esta ejecutando: se renombra el actual a *.old (Windows permite
 *     renombrar un exe abierto), se copia el nuevo, se abre y se cierra este.
 *     Nunca baja de version.
 *   - Si algo falla (red, permisos, copia incompleta) se deja el exe anterior,
 *     se avisa y el sistema SIGUE con la version que tiene.
 *   - Los *.old de una actualizacion anterior se borran al entrar.
 *   - Detalle en ACTUALIZAR_EXE.log, junto al exe.
 */
#include "Xailer.ch"

//------------------------------------------------------------------------------
FUNCTION ActualizarExeDesdeServidor()
   LOCAL cLocal, cDir, cNombre, cRuta, cRemoto, cViejo, aOld, aFile
   LOCAL tLocal, tRemoto, nRemoto, oErr, tViejo, tAnterior
   LOCAL lActualizado := .F.

   cDir    := Application:cDirectory
   cLocal  := cDir + hb_FNameNameExt( Application:cFilename )
   cNombre := hb_FNameName( cLocal )

   // El exe anterior quedo como *.old: este es la version nueva recien abierta.
   // Se borra y se avisa que la actualizacion termino (una sola vez: si todavia
   // no se puede borrar, se avisa en la siguiente entrada). Sirve tambien cuando
   // actualizo un exe anterior a la barra de avance.
   aOld := Directory( cDir + cNombre + "_*.old" )
   FOR EACH aFile IN aOld
      tViejo := NIL
      hb_FGetDateTime( cDir + aFile[ 1 ], @tViejo )
      IF FErase( cDir + aFile[ 1 ] ) == 0
         lActualizado := .T.
         IF tViejo != NIL .AND. ( tAnterior == NIL .OR. tViejo > tAnterior )
            tAnterior := tViejo
         ENDIF
      ENDIF
   NEXT
   IF lActualizado
      ActualizarExeLog( "Version nueva abierta (" + ExeFechaVersion() + ")" )
      Wait_Off()
      InfoGrande( "Actualización realizada." + CRLF + CRLF + ;
                  "El sistema ya tiene la versión del " + ExeFechaVersion() + "." + ;
                  IIF( tAnterior == NIL, "", CRLF + "Versión anterior: " + ;
                       hb_TToC( tAnterior, "DD/MM/YYYY", "HH:MM" ) + "." ), ;
                  "Actualización" )
      Wait_On( "Buscando actualizaciones del sistema..", "Oregano, Software" )
   ENDIF

   // Carpeta del servidor. Si la columna no existe todavia (paso 23 sin aplicar)
   // no se revisa.
   cRuta := ""
   TRY
      IF Val( hb_ValToStr( AppData:oMySQLMain:QueryValue( ;
            "SELECT COUNT(*) FROM information_schema.columns " + ;
            "WHERE table_schema=DATABASE() AND table_name='cat_empresas' " + ;
            "AND column_name='ruta_actualizacion'" ) ) ) == 1
         // Una empresa por base: la primera con ruta (aqui cIDCompany aun puede
         // ser la clave del .ini).
         cRuta := AppData:oMySQLMain:QueryValue( ;
                  "SELECT ruta_actualizacion FROM cat_empresas " + ;
                  "WHERE COALESCE(ruta_actualizacion,'')<>'' LIMIT 1" )
      ENDIF
   CATCH oErr
      ActualizarExeLog( "No se pudo leer ruta_actualizacion: " + hb_ValToStr( oErr:Description ) )
      cRuta := ""
   END TRY
   IF ! HB_ISCHAR( cRuta ) .OR. Empty( cRuta )
      RETURN .F.
   ENDIF
   cRuta := AllTrim( cRuta )
   IF Right( cRuta, 1 ) != "\"
      cRuta += "\"
   ENDIF
   cRemoto := cRuta + hb_FNameNameExt( cLocal )

   // Se esta ejecutando desde la misma carpeta del servidor: nada que copiar.
   IF Upper( cRemoto ) == Upper( cLocal )
      RETURN .F.
   ENDIF
   IF ! hb_FileExists( cRemoto )
      ActualizarExeLog( "No se encontro " + cRemoto )
      RETURN .F.
   ENDIF
   IF ! hb_FGetDateTime( cRemoto, @tRemoto ) .OR. ! hb_FGetDateTime( cLocal, @tLocal )
      ActualizarExeLog( "No se pudo leer la fecha de " + cRemoto + " o de " + cLocal )
      RETURN .F.
   ENDIF
   // Solo si el del servidor es mas nuevo (2 segundos de margen por redondeo de
   // fechas entre sistemas de archivos).
   IF tRemoto <= tLocal + ( 2 / 86400 )
      RETURN .F.
   ENDIF
   nRemoto := hb_FSize( cRemoto )
   IF nRemoto <= 0
      ActualizarExeLog( "Tamano invalido de " + cRemoto )
      RETURN .F.
   ENDIF

   ActualizarExeLog( "Actualizando " + cLocal + " (" + hb_TToC( tLocal ) + ") con " + ;
                     cRemoto + " (" + hb_TToC( tRemoto ) + ")" )
   Wait_Off()
   InfoGrande( "Hay una versión nueva del sistema (del " + hb_TToC( tRemoto, "DD/MM/YYYY", "HH:MM" ) + ")." + CRLF + CRLF + ;
               "Se va a actualizar y volverá a abrirse solo. Tarda unos segundos;" + CRLF + ;
               "no cierre el sistema ni apague el equipo.", "Actualización" )

   // Avance de 1 a 10 (la copia es una sola operacion: la barra avanza por pasos).
   WaitOnMeter( "Actualización realizada. Abriendo el sistema...", "Actualizando el sistema", 10 )
   ActExePaso( 1, "Preparando la actualización..." )

   // 1. Renombrar el exe actual (abierto) a *.old
   ActExePaso( 2, "Respaldando la versión actual..." )
   cViejo := cDir + cNombre + "_" + DToS( Date() ) + StrTran( Time(), ":", "" ) + ".old"
   IF FRename( cLocal, cViejo ) != 0
      ActualizarExeLog( "No se pudo renombrar " + cLocal + " (FError " + hb_NToS( FError() ) + ")" )
      Wait_Off()
      MsgStop( "No se pudo actualizar el sistema: no hay permiso para modificar" + CRLF + ;
               cDir + CRLF + CRLF + ;
               "Se continuará con la versión actual. Avise a soporte.", "Actualización" )
      RETURN .F.
   ENDIF

   // 2. Copiar el nuevo (CopyFile conserva la fecha del original)
   ActExePaso( 4, "Copiando la versión nueva desde el servidor..." )
   IF ! OREGANO_COPIAREXE( cRemoto, cLocal ) .OR. hb_FSize( cLocal ) != nRemoto
      ActualizarExeLog( "Fallo la copia de " + cRemoto + "; se regresa el exe anterior" )
      FErase( cLocal )
      FRename( cViejo, cLocal )
      Wait_Off()
      MsgStop( "No se pudo copiar la versión nueva desde" + CRLF + cRuta + CRLF + CRLF + ;
               "Se continuará con la versión actual. Avise a soporte.", "Actualización" )
      RETURN .F.
   ENDIF
   ActExePaso( 8, "Verificando la copia..." )

   // 3. Abrir el nuevo y cerrar este (el nuevo avisa "Actualizacion realizada")
   ActExePaso( 10, "Actualización realizada. Abriendo el sistema..." )
   hb_idleSleep( 1.5 )
   ActualizarExeLog( "Actualizado; se abre la version nueva" )
   Wait_Off()
   IF ! OREGANO_ABRIREXE( cLocal, cDir )
      ActualizarExeLog( "No se pudo abrir " + cLocal )
      MsgInfo( "El sistema se actualizó. Vuelva a abrirlo.", "Actualización" )
   ENDIF
   Application:Terminate()
   QUIT

RETURN .T.

//------------------------------------------------------------------------------
// Fecha y hora del exe que se esta ejecutando ("15/12/2026 10:32"); va en el
// titulo de la ventana principal y en el aviso de actualizacion realizada.
//------------------------------------------------------------------------------
FUNCTION ExeFechaVersion()
   LOCAL tFecha

   IF hb_FGetDateTime( Application:cDirectory + hb_FNameNameExt( Application:cFilename ), @tFecha )
      RETURN hb_TToC( tFecha, "DD/MM/YYYY", "HH:MM" )
   ENDIF

RETURN ""

//------------------------------------------------------------------------------
// Avance de la ventana de actualizacion (WaitOnMeter de Messages.prg).
//------------------------------------------------------------------------------
STATIC FUNCTION ActExePaso( nPaso, cTexto )

   TRY
      IF ValType( AppData:oWaitOnMeter ) == "O"
         AppData:oWaitOnMeter:nValue := nPaso
      ENDIF
      IF ValType( AppData:oWaitSay ) == "O"
         AppData:oWaitSay:cText := cTexto
      ENDIF
      ProcessMessages()
   CATCH
   END TRY

RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION ActualizarExeLog( cTexto )
   LOCAL cFile := Application:cDirectory + "ACTUALIZAR_EXE.log"
   LOCAL nH

   IF hb_FileExists( cFile )
      nH := FOpen( cFile, 1 )   // FO_WRITE
      IF nH >= 0
         FSeek( nH, 0, 2 )      // FS_END
      ENDIF
   ELSE
      nH := FCreate( cFile )
   ENDIF
   IF nH >= 0
      FWrite( nH, DToC( Date() ) + " " + Time() + " " + Left( NetName(), 40 ) + " " + cTexto + CRLF )
      FClose( nH )
   ENDIF

RETURN NIL

#pragma BEGINDUMP
#include <windows.h>
#include <shellapi.h>
#include "hbapi.h"

/* OREGANO_COPIAREXE( cOrigen, cDestino ) -> lOk. No sobrescribe. */
HB_FUNC( OREGANO_COPIAREXE )
{
   hb_retl( CopyFileA( hb_parc( 1 ), hb_parc( 2 ), TRUE ) != 0 );
}

/* OREGANO_ABRIREXE( cExe, cCarpeta ) -> lOk */
HB_FUNC( OREGANO_ABRIREXE )
{
   HINSTANCE h = ShellExecuteA( NULL, "open", hb_parc( 1 ), NULL, hb_parc( 2 ), SW_SHOWNORMAL );
   hb_retl( (HB_PTRUINT) h > 32 );
}
#pragma ENDDUMP
