/*
 * Proyecto: SoftAdmin
 * Fichero: AbmTablas.prg
 * Descripción:
 * Autor:
 * Fecha: 18/07/2009
 */

#include "Xailer.ch"
#include "Metro.ch"

CLASS TFormAbcTablas FROM TDarkForm

   COMPONENT oBevel1
   COMPONENT oED_Nombre
   COMPONENT nTabla
   COMPONENT oBevel2
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oBevel3
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oBevel4
   COMPONENT oED_Clave

   PROPERTY nSlide INIT aniCENTER
   DATA lSalir, nTabla

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD ClaveExit( oSender, oNextCtl )

ENDCLASS

#include "AbcTablas.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormAbcTablas
   ::lSalir:= .F.
   ::oED_Clave:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ClaveExit( oSender, oNextCtl ) CLASS TFormAbcTablas
  LOCAL cQuery, cSQLQuery, cMensaje

  IF Empty(oSender:value)
     cMensaje:= "No puede dejar vacío o en blancos la clave"
  ENDIF
  DO CASE
     CASE ::nTabla == 1
          cSQLQuery:= "SELECT id_formaspago FROM cat_formaspago WHERE "+;
                      "id_formaspago='" + oSender:value + "'"
          cQuery:= AppData:oMySQLMain:QueryValue(cSQLQuery)
          cMensaje:= "La clave "+ oSender:value + " de la forma de pago ya existe"
     CASE ::nTabla == 2
          cSQLQuery:= "SELECT id_usocfdi FROM cat_usocfdi_sat WHERE "+;
                      "id_usocfdi='" + oSender:value + "'"
          cQuery:= AppData:oMySQLMain:QueryValue(cSQLQuery)
          cMensaje:= "La clave "+ oSender:value + " del uso de cfdi ya existe"
     CASE ::nTabla == 3
          cSQLQuery:= "SELECT id_regimen FROM cat_regimenfiscal WHERE "+;
                      "id_regimen='" + oSender:value + "'"
          cQuery:= AppData:oMySQLMain:QueryValue(cSQLQuery)
          cMensaje:= "La clave "+ oSender:value + " del regimen fiscal ya existe"
  ENDCASE
  IF cQuery == oSender:value
     AvisoGrande( cMensaje )
     ::oClave:value:= Space(3)
     ::oClave:Refresh()
     RETURN .F.
  ENDIF

RETURN .T.

//------------------------------------------------------------------------------
