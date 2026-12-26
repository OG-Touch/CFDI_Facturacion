/*
 * OreganoCancelar.prg
 * Cancelacion de CFDI 4.0 ante el SAT con VirtualXML (VXML_CancelaCFDI2022), el mismo
 * procedimiento que usa BrwFacturasSIA.prg. Sustituye a cfdi_cancelar() de LibFacturista
 * en BrwFacturasBudget.prg y BrwFacturasHonorarios.prg.
 */
#include "Xailer.ch"

// Consulta de estatus del CFDI (SOAP, sin token).
#define CANCELAR_URL_ESTATUS_SAT      "https://consultaqr.facturaelectronica.sat.gob.mx/ConsultaCFDIService.svc"
// Pruebas: servicio que emula SW (URL por confirmar con la primera prueba).
#define CANCELAR_URL_ESTATUS_PRUEBAS  "https://api.test.sw.com.mx/ConsultaCFDIService.svc"

//------------------------------------------------------------------------------
// Pide el motivo, solicita la cancelacion y consulta el estado en el SAT.
//
// Devuelve la ruta del acuse si el SAT confirma la cancelacion (codigo 202).
// Devuelve "" si no se cancelo, si sigue pendiente de aceptacion o si el usuario desistio.
// Quien llama decide que hacer con su registro: solo debe marcarlo cancelado si recibe la ruta.
//------------------------------------------------------------------------------
FUNCTION CancelarCFDI_SAT( oParent, cUUID, cFolio, cRFCReceptor, nTotal, cNombre )
   LOCAL cMotivo := "", lCancelar := .F.
   LOCAL cRFC_Emisor, cDir_TMP, cFileLog, cAcuseXML
   LOCAL cFolioSust := ""
   LOCAL hRes

   IF !HB_ISCHAR( cUUID ) .OR. At( "-", cUUID ) == 0
      RETURN ""
   ENDIF
   cUUID  := AllTrim( cUUID )
   cFolio := IIF( HB_ISCHAR( cFolio ), AllTrim( cFolio ), "" )

   // Motivo de cancelacion
   WITH OBJECT TFormCancelarCFDI():New( oParent )
      :ShowModal()
      IF :nModalResult == mrOK
         cMotivo   := :oBrwMotivos:aGridData[ :oBrwMotivos:nIndex, 1 ]
         lCancelar := .T.
      ENDIF
   END WITH
   IF !lCancelar
      RETURN ""
   ENDIF

   // Motivo 01: requiere el UUID del CFDI que sustituye al que se cancela.
   IF AllTrim( cMotivo ) == "01"
      cFolioSust := PedirUUIDSustituto( cUUID )
      IF Empty( cFolioSust )
         RETURN ""
      ENDIF
   ENDIF

   // Carpeta de acuses y bitacoras
   cRFC_Emisor := CancelarCadena( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                     "SELECT nif FROM cat_empresas WHERE id_empresa=?", AppData:cIDCompany ) ) )
   cDir_TMP := Application:cDirectory + "EMPRESAS\" + cRFC_Emisor + "\CANCELACIONES"
   IF !hb_DirExists( cDir_TMP )
      hb_DirBuild( cDir_TMP )
   ENDIF
   cFileLog  := cDir_TMP + "\" + cUUID + "_Folio_" + cFolio + ".LOG"
   cAcuseXML := cDir_TMP + "\" + cUUID + "_Folio_" + cFolio + ".XML"

   IF !CancelarConfirmar( cFolio, cUUID, cRFCReceptor, nTotal, cMotivo, cFolioSust, cNombre )
      RETURN ""
   ENDIF

   Wait_On( "Cancelando.. " + cUUID )
   hRes := CancelarUUID_PAC( cUUID, cMotivo, cFolioSust, cRFCReceptor, nTotal, cFileLog, cAcuseXML )
   Wait_Off()

   MostrarResultadoCancelacion( hRes, cFolio, cUUID, cAcuseXML )

   // Solo con cancelacion confirmada.
   IF hRes[ "resultado" ] == 202
      RETURN cAcuseXML
   ENDIF

   RETURN ""

//------------------------------------------------------------------------------
// Confirmacion antes de cancelar ante el SAT (irreversible: Enter = Regresar).
// Usa ConfirmarAccion (ModConfirmarAccion.prg) con llamada dinamica: si el
// ejecutable no la incluye (FyV se compila aparte), pregunta con MsgNoYes.
//------------------------------------------------------------------------------
STATIC FUNCTION CancelarConfirmar( cFolio, cUUID, cRFC, nTotal, cMotivo, cUUIDSust, cNombre )
   LOCAL aLineas := {}, cDesMotivo

   cMotivo := AllTrim( hb_ValToStr( cMotivo ) )
   DO CASE
   CASE cMotivo == "01"
      cDesMotivo := "01 Con errores, con relación"
   CASE cMotivo == "02"
      cDesMotivo := "02 Con errores, sin relación"
   CASE cMotivo == "03"
      cDesMotivo := "03 No se llevó a cabo la operación"
   CASE cMotivo == "04"
      cDesMotivo := "04 Operación nominativa en factura global"
   OTHERWISE
      cDesMotivo := cMotivo
   ENDCASE

   IF !hb_IsFunction( "CONFIRMARACCION" )
      RETURN PreguntaGrandeNo( "ESTA SEGURO QUE DESEA CANCELAR EL CFDI" + CRLF + CRLF + ;
                       "Folio: " + cFolio + CRLF + "UUID: " + cUUID + CRLF + ;
                       "Motivo: " + cDesMotivo, "Cancelación de UUID" )
   ENDIF

   AAdd( aLineas, { "Folio", cFolio, "V" } )
   AAdd( aLineas, { "UUID", cUUID } )
   AAdd( aLineas, { "RFC receptor", IIF( HB_ISCHAR( cRFC ), AllTrim( cRFC ), "" ) } )
   IF HB_ISCHAR( cNombre ) .AND. !Empty( cNombre )
      AAdd( aLineas, { "Cliente", AllTrim( cNombre ), "V" } )
   ENDIF
   IF HB_ISNUMERIC( nTotal )
      AAdd( aLineas, { "Total", nTotal, .T. } )
   ENDIF
   AAdd( aLineas, { "Motivo", cDesMotivo, "V" } )
   IF HB_ISCHAR( cUUIDSust ) .AND. !Empty( cUUIDSust )
      AAdd( aLineas, { "UUID que sustituye", cUUIDSust } )
   ENDIF
   AAdd( aLineas, "" )
   IF PacEsPruebas()
      AAdd( aLineas, "AMBIENTE DE PRUEBAS del PAC." )
   ENDIF
   AAdd( aLineas, "La cancelación ante el SAT no se puede deshacer. Si el receptor debe " + ;
                  "aceptarla, queda pendiente (reloj naranja) hasta que responda." )

RETURN Do( "CONFIRMARACCION", "Cancelar ante el SAT el CFDI " + cFolio, aLineas, ;
           "Cancelar CFDI", "Regresar", .T. )

//------------------------------------------------------------------------------
// Una sola ventana con el resultado de la cancelacion (en lugar del mensaje del
// PAC mas "CANCELACION EXITOSA" de cada pantalla):
//   202 -> cancelacion exitosa (folio, UUID, estado en el SAT, acuse).
//   201 -> en proceso: el receptor debe aceptarla; la factura sigue vigente.
//   otro -> aviso de que no se cancelo, con el mensaje del PAC.
// Llamada dinamica a ModConfirmarAccion: si el exe no la incluye (FyV), MsgInfo.
//------------------------------------------------------------------------------
FUNCTION MostrarResultadoCancelacion( hRes, cFolio, cUUID, cAcuse )
   LOCAL nResult := hRes[ "resultado" ]
   LOCAL cMensaje := AllTrim( hb_ValToStr( hRes[ "mensaje" ] ) )
   LOCAL cEstado  := AllTrim( hb_ValToStr( hRes[ "estado" ] ) )
   LOCAL aHecho := {}, aPend := {}

   cFolio := IIF( HB_ISCHAR( cFolio ), AllTrim( cFolio ), "" )
   cUUID  := IIF( HB_ISCHAR( cUUID ), AllTrim( cUUID ), "" )

   IF !hb_IsFunction( "RESULTADOACCION" )
      InfoGrande( cMensaje + IIF( Empty( cEstado ), "", CRLF + CRLF + "Consulta en el SAT: " + cEstado ), ;
               "Cancelación de CFDI" )
      RETURN NIL
   ENDIF

   // 202: el PAC ya confirmo la cancelacion. La consulta de estatus del SAT es
   // aparte y suele tardar minutos en reflejarla (o no responde): no mostrar
   // "no fue posible consultar" ni "vigente" como si algo hubiera fallado.
   IF nResult == 202 .AND. !( "CANCEL" $ Upper( cEstado ) )
      cEstado := "Cancelado (confirmado por el PAC). La consulta del SAT puede tardar " + ;
                 "unos minutos en mostrarlo."
   ENDIF

   IF nResult == 202 .OR. nResult == 201
      AAdd( aHecho, { "Folio", cFolio, "V" } )
      AAdd( aHecho, { "UUID", cUUID } )
      IF !Empty( cEstado )
         AAdd( aHecho, { "Estado en el SAT", cEstado, "V" } )
      ENDIF
      IF !Empty( hb_ValToStr( hRes[ "pac" ] ) )
         AAdd( aHecho, { "PAC", hb_ValToStr( hRes[ "pac" ] ) } )
      ENDIF
      IF !Empty( cMensaje )
         AAdd( aHecho, "" )
         AAdd( aHecho, "Respuesta del PAC: " + cMensaje )
      ENDIF
   ENDIF

   DO CASE
   CASE nResult == 202
      IF HB_ISCHAR( cAcuse ) .AND. !Empty( cAcuse ) .AND. hb_FileExists( cAcuse ) .AND. hb_FSize( cAcuse ) > 0
         AAdd( aHecho, "" )
         AAdd( aHecho, "Acuse guardado en: " + cAcuse )
      ELSE
         AAdd( aHecho, "" )
         AAdd( aHecho, "No se pudo descargar el acuse del PAC. La cancelación sí quedó; " + ;
                       "el acuse se puede bajar después del portal del PAC." )
      ENDIF
      Do( "RESULTADOACCION", "Cancelación exitosa: CFDI " + cFolio, aHecho )
   CASE nResult == 201
      AAdd( aPend, "El receptor debe aceptar la cancelación. La factura sigue VIGENTE " + ;
                   "(reloj naranja) hasta que responda; consulte el estatus más tarde." )
      Do( "RESULTADOACCION", "Cancelación en proceso: CFDI " + cFolio, aHecho, aPend )
   OTHERWISE
      Do( "AVISOGRANDE", "Folio: " + cFolio + CRLF + "UUID: " + cUUID + CRLF + CRLF + cMensaje + ;
                         IIF( Empty( cEstado ), "", CRLF + CRLF + "Consulta en el SAT: " + cEstado ), ;
          "No se canceló el CFDI " + cFolio )
   ENDCASE

   RETURN NIL

//------------------------------------------------------------------------------
// Cancelacion central (pendiente #27). Elige el PAC con EsPacSW():
//   - SW Sapiens: POST /cfdi33/cancel/csd con el CSD de cat_empresas y el token
//     sw_token. 201 = solicitud recibida (NO es cancelacion): se consulta el
//     estatus y solo si dice "Cancelado" se toma como 202. 202 de SW =
//     previamente cancelado.
//   - VirtualXML: VXML_CancelaCFDI2022 (dos llamadas) como siempre.
// Regresa hash: resultado (202 cancelado confirmado, 201 pendiente, otro error),
// mensaje, estado (texto de la consulta) y pac.
// Con 201 marca facturas_historico.por_cancelar='S' (motivo, folio sustituto y
// fecha si existen esas columnas). No toca estatus, vigente ni CxC.
//------------------------------------------------------------------------------
FUNCTION CancelarUUID_PAC( cUUID, cMotivo, cFolioSust, cRFCReceptor, nTotal, cFileLog, cAcuseXML )
   LOCAL aEmpresa, hEmpresa, cProveedor, hRes

   cUUID        := AllTrim( cUUID )
   cMotivo      := AllTrim( hb_ValToStr( cMotivo ) )
   cFolioSust   := IIF( HB_ISCHAR( cFolioSust ), AllTrim( cFolioSust ), "" )
   cRFCReceptor := IIF( HB_ISCHAR( cRFCReceptor ), AllTrim( cRFCReceptor ), "" )
   nTotal       := IIF( HB_ISNUMERIC( nTotal ), nTotal, 0 )

   hRes := { "resultado" => -3, "mensaje" => "", "estado" => "", "pac" => "" }

   aEmpresa := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT nif, file_cer, file_key, password_cer, proveedor_pac, sw_token " + ;
                  "FROM cat_empresas WHERE id_empresa=?", AppData:cIDCompany ) )
   IF !HB_ISARRAY( aEmpresa ) .OR. Len( aEmpresa ) != 1
      hRes[ "mensaje" ] := "No se encontraron los datos fiscales de la empresa."
      RETURN hRes
   ENDIF
   hEmpresa   := aEmpresa[ 1 ]
   cProveedor := CancelarCadena( HB_HGetDef( hEmpresa, "proveedor_pac", "" ) )

   IF EsPacSW( cProveedor )
      hRes := CancelarSW( hEmpresa, PacEsPruebas( cProveedor ), cUUID, cMotivo, cFolioSust, ;
                          cRFCReceptor, nTotal, cFileLog, cAcuseXML )
   ELSE
      hRes := CancelarVXML( hEmpresa, cProveedor, cUUID, cMotivo, cFolioSust, ;
                            cRFCReceptor, nTotal, cFileLog, cAcuseXML )
   ENDIF

   IF hRes[ "resultado" ] == 201
      IF !MarcarPorCancelar( cUUID, "S", cMotivo, cFolioSust )
         hRes[ "mensaje" ] += CRLF + CRLF + "Aviso: no se pudo marcar como 'por cancelar' " + ;
                              "(falta la columna por_cancelar). Consulte el estatus de cancelación más tarde."
      ENDIF
   ELSEIF hRes[ "resultado" ] == 202
      MarcarPorCancelar( cUUID, "N" )
   ENDIF

   RETURN hRes

//------------------------------------------------------------------------------
STATIC FUNCTION CancelarVXML( hEmpresa, cProveedor, cUUID, cMotivo, cFolioSust, cRFCReceptor, nTotal, cFileLog, cAcuseXML )
   LOCAL hRes := { "resultado" => -3, "mensaje" => "", "estado" => "", "pac" => "VirtualXML" }
   LOCAL cRFC_Emisor, cCer, cKey, cPass, cUser, cUserDemo, nPos, cFileIni, nResult, nEstado

   cRFC_Emisor := CancelarRfcEmisor( cUUID )
   cCer        := CancelarCadena( HB_HGetDef( hEmpresa, "file_cer", "" ) )
   cKey        := CancelarCadena( HB_HGetDef( hEmpresa, "file_key", "" ) )
   cPass       := CancelarCadena( HB_HGetDef( hEmpresa, "password_cer", "" ) )

   // Primero el ambiente (despues de la @) y luego el usuario
   nPos      := At( "@", cProveedor )
   cUserDemo := AmbienteVirtualXML( IIF( nPos > 0, SubStr( cProveedor, nPos + 1 ), "" ) )
   cUser     := IIF( nPos > 0, Left( cProveedor, nPos - 1 ), cProveedor )
   cFileIni  := hb_FNameExtSet( cFileLog, ".INI" )

   // Primera llamada: solicitud. Segunda llamada: confirmacion (igual que en SIA).
   nResult := VXML_CancelaCFDI2022( cUser, cRFC_Emisor, cMotivo, cUUID, cFolioSust, ;
                                    cCer, cKey, cPass, cUserDemo, cFileIni, cFileLog )
   IF nResult != 202
      nResult := VXML_CancelaCFDI2022( cUser, cRFC_Emisor, cMotivo, cUUID, cFolioSust, ;
                                       cCer, cKey, cPass, cUserDemo, cFileIni, cFileLog )
   ENDIF
   nEstado := VXML_ConsultaEstadoCFDI( cRFC_Emisor, cRFCReceptor, AllTrim( Str( nTotal ) ), cUUID, cFileLog )

   // Con 202 se descarga el acuse del PAC (VXML_x86.dll sep-2026). Si falla, la cancelacion
   // sigue valida: solo no queda el archivo (MostrarResultadoCancelacion lo avisa).
   IF nResult == 202 .AND. HB_ISCHAR( cAcuseXML ) .AND. !Empty( cAcuseXML )
      TRY
         VXML_RecuperaAcuseCancelacion( cUser, cRFC_Emisor, cUUID, ;
                                        hb_FNameExtSet( cFileLog, "" ) + "_ACUSE.INI", ;
                                        cAcuseXML, cFileLog, "" )
      CATCH
      END TRY
   ENDIF

   hRes[ "resultado" ] := nResult
   hRes[ "estado" ]    := CancelarEstado( nEstado )
   hRes[ "mensaje" ]   := CancelarTextoResultado( nResult, CancelarMensaje( nResult ) )
   RETURN hRes

//------------------------------------------------------------------------------
STATIC FUNCTION CancelarSW( hEmpresa, lPruebas, cUUID, cMotivo, cFolioSust, cRFCReceptor, nTotal, cFileLog, cAcuseXML )
   LOCAL hRes := { "resultado" => -3, "mensaje" => "", "estado" => "", "pac" => "SW Sapiens" }
   LOCAL cRFC_Emisor, cCer, cKey, cPass, cToken, oClient, cResp, hResp, hData, xUUID, xCodigo
   LOCAL cMsgSW, hEst, cAcuse, cK

   cRFC_Emisor := CancelarRfcEmisor( cUUID )
   cCer        := CancelarCadena( HB_HGetDef( hEmpresa, "file_cer", "" ) )
   cKey        := CancelarCadena( HB_HGetDef( hEmpresa, "file_key", "" ) )
   cPass       := CancelarCadena( HB_HGetDef( hEmpresa, "password_cer", "" ) )
   cToken      := CancelarCadena( HB_HGetDef( hEmpresa, "sw_token", "" ) )

   IF Empty( cToken )
      hRes[ "mensaje" ] := "La empresa no tiene configurado el token de SW Sapiens (cat_empresas.sw_token)."
      RETURN hRes
   ENDIF
   IF !hb_FileExists( cCer ) .OR. !hb_FileExists( cKey )
      hRes[ "mensaje" ] := "No se encontraron los archivos del CSD:" + CRLF + cCer + CRLF + cKey
      RETURN hRes
   ENDIF

   oClient := swsapien_New( "", "", cRFC_Emisor, lPruebas, .F. )
   oClient:cToken     := cToken
   oClient:lSslVerify := .T.

   cResp := oClient:CancelCsdB64( cUUID, cRFC_Emisor, hb_base64Encode( hb_MemoRead( cCer ) ), ;
                                  hb_base64Encode( hb_MemoRead( cKey ) ), cPass, cMotivo, cFolioSust )

   // Respuesta guardada para revision (sin contrasena, CSD ni token completo).
   CancelarGuardarJSON( cFileLog, lPruebas, cRFC_Emisor, cUUID, cMotivo, cFolioSust, cToken, ;
                        IIF( HB_ISCHAR( cResp ), cResp, oClient:cLastErrorMsg ) )

   IF !HB_ISCHAR( cResp ) .OR. Empty( cResp )
      hRes[ "mensaje" ] := "Sin respuesta de SW Sapiens. " + CancelarUtf8( oClient:cLastErrorMsg )
      RETURN hRes
   ENDIF

   hResp := NIL
   hb_jsonDecode( cResp, @hResp )
   IF !HB_ISHASH( hResp )
      hRes[ "mensaje" ] := "No se pudo interpretar la respuesta de SW Sapiens."
      RETURN hRes
   ENDIF

   cMsgSW := AllTrim( hb_ValToStr( HB_HGetDef( hResp, "message", "" ) ) + " " + ;
                      hb_ValToStr( HB_HGetDef( hResp, "messageDetail", "" ) ) )
   cMsgSW := CancelarUtf8( cMsgSW )      // SW responde en UTF-8
   hData  := HB_HGetDef( hResp, "data", NIL )

   // Codigo del UUID: data.uuid = { "<uuid>": "201" } (o { code, message } en V2).
   xCodigo := NIL
   IF HB_ISHASH( hData )
      xUUID := HB_HGetDef( hData, "uuid", NIL )
      IF HB_ISHASH( xUUID )
         FOR EACH cK IN hb_HKeys( xUUID )
            IF Upper( AllTrim( cK ) ) == Upper( cUUID )
               xCodigo := xUUID[ cK ]
            ENDIF
         NEXT
      ENDIF
      cAcuse := HB_HGetDef( hData, "acuse", NIL )
      IF HB_ISCHAR( cAcuse ) .AND. !Empty( cAcuse ) .AND. HB_ISCHAR( cAcuseXML )
         hb_MemoWrit( cAcuseXML, cAcuse )
      ENDIF
   ENDIF
   IF HB_ISHASH( xCodigo )
      IF Empty( cMsgSW )
         cMsgSW := AllTrim( hb_ValToStr( HB_HGetDef( xCodigo, "message", "" ) ) + " " + ;
                            hb_ValToStr( HB_HGetDef( xCodigo, "description", "" ) ) )
      ENDIF
      xCodigo := HB_HGetDef( xCodigo, "code", NIL )
   ENDIF
   IF HB_ISCHAR( xCodigo )
      xCodigo := Val( xCodigo )
   ENDIF

   IF !( Lower( hb_ValToStr( HB_HGetDef( hResp, "status", "" ) ) ) == "success" ) .OR. !HB_ISNUMERIC( xCodigo )
      hRes[ "resultado" ] := IIF( HB_ISNUMERIC( xCodigo ), xCodigo, -3 )
      hRes[ "mensaje" ]   := "SW Sapiens no aceptó la solicitud" + ;
                             IIF( HB_ISNUMERIC( xCodigo ), " (código " + hb_NToS( xCodigo ) + ")", "" ) + ;
                             "." + IIF( Empty( cMsgSW ), "", CRLF + cMsgSW )
      RETURN hRes
   ENDIF

   hRes[ "resultado" ] := xCodigo

   // 201 = solicitud recibida: solo la consulta confirma la cancelacion.
   IF xCodigo == 201 .OR. xCodigo == 202
      hEst := ConsultarEstatusCFDI( cUUID, lPruebas, cFileLog )
      hRes[ "estado" ] := hEst[ "texto" ]
      IF xCodigo == 201 .AND. Upper( hEst[ "estado" ] ) == "CANCELADO"
         hRes[ "resultado" ] := 202
      ENDIF
   ENDIF

   hRes[ "mensaje" ] := CancelarTextoResultado( hRes[ "resultado" ], ;
                           "Código " + hb_NToS( xCodigo ) + IIF( Empty( cMsgSW ), "", ": " + cMsgSW ) )
   RETURN hRes

//------------------------------------------------------------------------------
// Consulta de estatus ante el SAT (SOAP ConsultaCFDIService, sin token).
// Pruebas: el servicio que emula SW. Regresa hash: estado (Vigente/Cancelado/
// No Encontrado), escancelable, estatuscancelacion, texto (para el usuario).
//------------------------------------------------------------------------------
FUNCTION ConsultarEstatusCFDI( cUUID, lPruebas, cFileLog )
   LOCAL hEst := { "estado" => "", "escancelable" => "", "estatuscancelacion" => "", "codigo" => "", "texto" => "" }
   LOCAL hPar, oClient, cResp, cUrl, cExpr, cArchivo

   hPar := CancelarParamsConsulta( cUUID )
   cUrl := IIF( lPruebas, CANCELAR_URL_ESTATUS_PRUEBAS, CANCELAR_URL_ESTATUS_SAT )

   oClient := swsapien_New( "", "", hPar[ "re" ], lPruebas, .F. )
   oClient:lSslVerify := .T.
   cResp := oClient:StatusCfdi( hPar[ "re" ], hPar[ "rr" ], hPar[ "tt" ], hPar[ "id" ], hPar[ "fe" ], cUrl )

   IF !HB_ISCHAR( cResp ) .OR. Empty( cResp )
      hEst[ "texto" ] := "no fue posible consultar."
   ELSE
      hEst[ "codigo" ]             := CancelarTag( cResp, "CodigoEstatus" )
      hEst[ "estado" ]             := CancelarTag( cResp, "Estado" )
      hEst[ "escancelable" ]       := CancelarTag( cResp, "EsCancelable" )
      hEst[ "estatuscancelacion" ] := CancelarTag( cResp, "EstatusCancelacion" )
      hEst[ "texto" ] := IIF( Empty( hEst[ "estado" ] ), "sin estado (" + hEst[ "codigo" ] + ")", hEst[ "estado" ] ) + ;
                         IIF( Empty( hEst[ "estatuscancelacion" ] ), "", " / " + hEst[ "estatuscancelacion" ] ) + ;
                         IIF( Empty( hEst[ "escancelable" ] ), "", " / " + hEst[ "escancelable" ] )
   ENDIF

   IF HB_ISCHAR( cFileLog )
      hb_MemoWrit( hb_FNameExtSet( cFileLog, ".ESTATUS.xml" ), IIF( HB_ISCHAR( cResp ), cResp, hb_ValToStr( oClient:cLastErrorMsg ) ) )
      // Peticion y resultado de cada consulta, para comparar.
      cExpr := "?re=" + hPar[ "re" ] + "&rr=" + hPar[ "rr" ] + "&tt=" + hPar[ "tt" ] + ;
               "&id=" + hPar[ "id" ] + IIF( Empty( hPar[ "fe" ] ), "", "&fe=" + hPar[ "fe" ] )
      cArchivo := hb_FNameExtSet( cFileLog, ".ESTATUS.log" )
      hb_MemoWrit( cArchivo, IIF( hb_FileExists( cArchivo ), hb_MemoRead( cArchivo ), "" ) + ;
                   DToC( Date() ) + " " + Time() + "  datos de: " + hPar[ "origen" ] + CRLF + ;
                   "URL      : " + cUrl + CRLF + ;
                   "Expresion: " + cExpr + CRLF + ;
                   "Codigo   : " + hEst[ "codigo" ] + CRLF + ;
                   "Resultado: " + hEst[ "texto" ] + CRLF + CRLF )
   ENDIF
   RETURN hEst

//------------------------------------------------------------------------------
// Parametros de la consulta (re, rr, tt, id, fe) de UN solo lugar para todos.
// Primero del CFDI timbrado (xml_pac): Emisor Rfc, Receptor Rfc, Total tal como
// esta en el XML y los ultimos 8 del Sello del comprobante (sello del emisor).
// Sin xml_pac: de facturas_historico (rfc_cliente, total, sello_cfdi) y el RFC
// de la empresa. Todo sin espacios ni saltos de linea.
//------------------------------------------------------------------------------
FUNCTION CancelarParamsConsulta( cUUID )
   LOCAL hPar := { "re" => "", "rr" => "", "tt" => "", "id" => "", "fe" => "", "origen" => "BD" }
   LOCAL aFac, hFac, cHex, cXml := "", cSello, nTotal

   cUUID := CancelarLimpio( cUUID )
   hPar[ "id" ] := cUUID

   aFac := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT rfc_cliente AS rr, total AS tt, sello_cfdi AS sello, HEX(xml_pac) AS xmlhex " + ;
              "FROM facturas_historico WHERE id_empresa=? AND uuid=? LIMIT 1", ;
              AppData:cIDCompany, cUUID ) )
   IF HB_ISARRAY( aFac ) .AND. Len( aFac ) > 0
      hFac := aFac[ 1 ]
      cHex := HB_HGetDef( hFac, "xmlhex", "" )
      IF HB_ISCHAR( cHex ) .AND. !Empty( cHex )
         cXml := hb_HexToStr( cHex )
      ENDIF
   ENDIF

   IF !Empty( cXml ) .AND. At( Upper( cUUID ), Upper( cXml ) ) > 0
      hPar[ "origen" ] := "XML"
      hPar[ "re" ] := Upper( CancelarLimpio( CancelarAttrXml( cXml, "<cfdi:Emisor", "Rfc" ) ) )
      hPar[ "rr" ] := Upper( CancelarLimpio( CancelarAttrXml( cXml, "<cfdi:Receptor", "Rfc" ) ) )
      hPar[ "tt" ] := CancelarLimpio( CancelarAttrXml( cXml, "<cfdi:Comprobante", "Total" ) )
      cSello       := CancelarLimpio( CancelarAttrXml( cXml, "<cfdi:Comprobante", "Sello" ) )
      hPar[ "fe" ] := Right( cSello, 8 )
   ELSE
      hPar[ "re" ] := Upper( CancelarLimpio( RfcEmisorFiscal( .F. ) ) )
      IF hFac != NIL
         hPar[ "rr" ] := Upper( CancelarLimpio( HB_HGetDef( hFac, "rr", "" ) ) )
         nTotal       := CancelarNumero( HB_HGetDef( hFac, "tt", 0 ) )
         hPar[ "tt" ] := AllTrim( Str( nTotal, 18, 2 ) )
         cSello       := CancelarLimpio( HB_HGetDef( hFac, "sello", "" ) )
         hPar[ "fe" ] := Right( cSello, 8 )
      ENDIF
   ENDIF
   RETURN hPar

// Texto sin espacios, tabuladores ni saltos de linea.
STATIC FUNCTION CancelarLimpio( xValor )
   LOCAL c := IIF( HB_ISCHAR( xValor ), xValor, IIF( xValor == NIL, "", hb_ValToStr( xValor ) ) )
   c := StrTran( c, Chr( 13 ), "" )
   c := StrTran( c, Chr( 10 ), "" )
   c := StrTran( c, Chr( 9 ), "" )
   c := StrTran( c, " ", "" )
   RETURN c

// Atributo de la primera etiqueta que empieza con cEtiqueta.
STATIC FUNCTION CancelarAttrXml( cXml, cEtiqueta, cAttr )
   LOCAL nIni := At( cEtiqueta, cXml ), nFin, cTag, nPos
   IF nIni == 0
      RETURN ""
   ENDIF
   nFin := hb_At( ">", cXml, nIni )
   cTag := SubStr( cXml, nIni, IIF( nFin > 0, nFin - nIni, 4000 ) )
   // Atributos en varias lineas: saltos y tabuladores cuentan como espacio.
   cTag := StrTran( StrTran( StrTran( cTag, Chr( 13 ), " " ), Chr( 10 ), " " ), Chr( 9 ), " " )
   nPos := At( " " + cAttr + '="', cTag )
   IF nPos == 0
      RETURN ""
   ENDIF
   cTag := SubStr( cTag, nPos + Len( cAttr ) + 3 )
   RETURN Left( cTag, At( '"', cTag ) - 1 )

//------------------------------------------------------------------------------
// Texto de una etiqueta del XML de respuesta, con o sin prefijo (a:Estado).
STATIC FUNCTION CancelarTag( cXml, cTag )
   LOCAL nIni, nFin
   nIni := At( ":" + cTag + ">", cXml )
   IF nIni > 0
      nIni += Len( cTag ) + 2
   ELSE
      nIni := At( "<" + cTag + ">", cXml )
      IF nIni == 0
         RETURN ""
      ENDIF
      nIni += Len( cTag ) + 2
   ENDIF
   nFin := hb_At( "</", cXml, nIni )
   IF nFin == 0
      RETURN ""
   ENDIF
   // La respuesta viene en UTF-8 ("Cancelable sin aceptaci" + Chr(195) + Chr(179) + "n").
   RETURN AllTrim( CancelarUtf8( SubStr( cXml, nIni, nFin - nIni ) ) )

//------------------------------------------------------------------------------
// Mensaje para el usuario segun el resultado final.
STATIC FUNCTION CancelarTextoResultado( nResultado, cDetalle )
   DO CASE
   CASE nResultado == 202
      RETURN "Cancelado ante el SAT."
   CASE nResultado == 201
      RETURN "Solicitud enviada. El receptor debe aceptar la cancelación (hasta 3 días hábiles)." + ;
             " Consulte el estatus después."
   ENDCASE
   RETURN "No se canceló. " + cDetalle

//------------------------------------------------------------------------------
// Respuesta de SW en un .json junto a la bitacora, sin datos sensibles.
STATIC FUNCTION CancelarGuardarJSON( cFileLog, lPruebas, cRFC, cUUID, cMotivo, cFolioSust, cToken, cResp )
   LOCAL hLog := { => }
   IF !HB_ISCHAR( cFileLog )
      RETURN NIL
   ENDIF
   hLog[ "ambiente" ]         := IIF( lPruebas, "pruebas", "produccion" )
   hLog[ "endpoint" ]         := "/cfdi33/cancel/csd"
   hLog[ "rfc" ]              := cRFC
   hLog[ "uuid" ]             := cUUID
   hLog[ "motivo" ]           := cMotivo
   hLog[ "foliosustitucion" ] := cFolioSust
   hLog[ "password" ]         := "****"
   hLog[ "b64Cer" ]           := "****"
   hLog[ "b64Key" ]           := "****"
   hLog[ "token" ]            := "****" + Right( cToken, 6 )
   hLog[ "fecha" ]            := DToS( Date() ) + " " + Time()
   hb_MemoWrit( hb_FNameExtSet( cFileLog, ".SW.json" ), ;
                hb_jsonEncode( hLog, .T. ) + Chr(13) + Chr(10) + "RESPUESTA:" + Chr(13) + Chr(10) + hb_ValToStr( cResp ) )
   RETURN NIL

//------------------------------------------------------------------------------
// por_cancelar: 'S' mientras la cancelacion espera respuesta; 'N' al terminar.
// Motivo, folio sustituto y fecha solo si existen esas columnas.
FUNCTION MarcarPorCancelar( cUUID, cValor, cMotivo, cFolioSust )
   LOCAL cSQL, aCols

   aCols := AppData:oMySQLMain:QueryArray( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA=? AND TABLE_NAME='facturas_historico' " + ;
               "AND COLUMN_NAME IN ('por_cancelar','cancel_motivo','cancel_folio_sustitucion','cancel_fecha_solicitud')", ;
               AppData:oMySQLMain:cDataBase ) )
   IF !HB_ISARRAY( aCols ) .OR. AScan( aCols, {|a| Lower( hb_ValToStr( IIF( HB_ISARRAY( a ), a[1], a ) ) ) == "por_cancelar" } ) == 0
      RETURN .F.
   ENDIF

   cSQL := "UPDATE facturas_historico SET por_cancelar=" + IIF( cValor == "S", "'S'", "'N'" )
   IF cValor == "S"
      IF AScan( aCols, {|a| Lower( hb_ValToStr( IIF( HB_ISARRAY( a ), a[1], a ) ) ) == "cancel_motivo" } ) > 0
         cSQL += ", cancel_motivo=" + "'" + StrTran( Left( hb_ValToStr( cMotivo ), 2 ), "'", "" ) + "'"
      ENDIF
      IF AScan( aCols, {|a| Lower( hb_ValToStr( IIF( HB_ISARRAY( a ), a[1], a ) ) ) == "cancel_folio_sustitucion" } ) > 0
         cSQL += ", cancel_folio_sustitucion=" + "'" + StrTran( Left( IIF( HB_ISCHAR( cFolioSust ), cFolioSust, "" ), 40 ), "'", "" ) + "'"
      ENDIF
      IF AScan( aCols, {|a| Lower( hb_ValToStr( IIF( HB_ISARRAY( a ), a[1], a ) ) ) == "cancel_fecha_solicitud" } ) > 0
         cSQL += ", cancel_fecha_solicitud=NOW()"
      ENDIF
   ENDIF
   cSQL += AppData:oMySQLMain:BuildSQLSt( " WHERE id_empresa=? AND uuid=?", AppData:cIDCompany, cUUID )
   RETURN AppData:oMySQLMain:Execute( cSQL )

//------------------------------------------------------------------------------
STATIC FUNCTION CancelarMensaje( nResult )
   DO CASE
   CASE nResult == 201
      RETURN "Se solicitó la cancelación; queda pendiente de que el receptor la acepte."
   CASE nResult == 202
      RETURN "El CFDI quedó CANCELADO."
   CASE nResult == 203
      RETURN "UUID no encontrado o no corresponde al emisor."
   CASE nResult == 204
      RETURN "UUID no aplicable para cancelación."
   CASE nResult == 205
      RETURN "UUID no existe."
   CASE nResult == 206
      RETURN "UUID no corresponde a un CFDI del sector primario."
   CASE nResult == 301
      RETURN "XML mal formado."
   CASE nResult == 302
      RETURN "Sello mal formado o inválido."
   CASE nResult == 303
      RETURN "Sello no corresponde al emisor."
   CASE nResult == 304
      RETURN "Certificado revocado o caduco."
   CASE nResult == 305
      RETURN "Certificado inválido."
   CASE nResult == 310
      RETURN "Uso de certificado de e.firma inválido."
   CASE nResult == 311
      RETURN "Clave de motivo de cancelación no válida."
   CASE nResult == 312
      RETURN "UUID no relacionado de acuerdo a la clave de motivo de cancelación."
   CASE nResult == -1
      RETURN "El CFDI ya se encuentra cancelado."
   CASE nResult == -2
      RETURN "El CFDI no se encuentra en los registros del SAT."
   CASE nResult == -3
      RETURN "Error de comunicación o del servicio de cancelación del SAT."
   ENDCASE
   RETURN "Resultado no esperado: " + IIF( HB_ISNUMERIC( nResult ), AllTrim( Str( nResult ) ), "sin respuesta" )

//------------------------------------------------------------------------------
STATIC FUNCTION CancelarEstado( nEstado )
   DO CASE
   CASE !HB_ISNUMERIC( nEstado )
      RETURN "no fue posible consultar."
   CASE nEstado == 0
      RETURN "CFDI vigente en los registros del SAT."
   CASE nEstado == -1
      RETURN "CFDI no encontrado en los registros del SAT."
   CASE nEstado == -2
      RETURN "CFDI CANCELADO en los registros del SAT."
   CASE nEstado == 204
      RETURN "UUID no aplicable para cancelación."
   ENDCASE
   RETURN "no fue posible consultar (servicio no disponible)."

//------------------------------------------------------------------------------
STATIC FUNCTION CancelarCadena( xValor )
   IF HB_ISCHAR( xValor )
      RETURN AllTrim( xValor )
   ENDIF
   RETURN ""

//------------------------------------------------------------------------------
// Ambiente para VirtualXML (szServer). En cat_empresas.proveedor_pac guardamos
// usuario@pruebas, por eso se convierte:
//   pruebas/demo/test -> "demo" (servidor de pruebas de VirtualXML)
//   cualquier otro    -> ""     (produccion)
// Produccion va VACIO a proposito: es lo que siempre recibio VirtualXML en los
// clientes instalados (por un error al separar proveedor_pac nunca llego otro
// valor). "produccion" tambien funciono (Rozep, Liverpool 24-nov), pero para la
// instalacion de MOEL (28-nov) se deja exactamente lo probado por anos.
// Quien pregunte si es pruebas debe comparar con "demo", nunca con "produccion".
//------------------------------------------------------------------------------
FUNCTION AmbienteVirtualXML( cAmbiente )

   cAmbiente := IIF( HB_ISCHAR( cAmbiente ), Lower( AllTrim( cAmbiente ) ), "" )

   IF cAmbiente == "pruebas" .OR. cAmbiente == "demo" .OR. cAmbiente == "test"
      RETURN "demo"
   ENDIF

   RETURN ""

//------------------------------------------------------------------------------
// Motivo 01: UUID del CFDI que sustituye al que se cancela.
//
// No se captura a mano: la sustituta se relaciona antes de timbrarse y queda en
// det_complemento_pagos (folio_factura/fecha_factura = documento nuevo; uuid =
// CFDI relacionado; tipo_relacion_cfdi). Se buscan los renglones con uuid = CFDI
// a cancelar y relacion 04, y se toma el UUID del documento nuevo en
// facturas_historico, solo si esta timbrado y vigente.
// REP sustituto: la liga esta en facturas_historico.cfdi_sustituye.
//
// Uno: se confirma. Varios: lista para elegir. Ninguno: se avisa que primero se
// timbre la sustituta con relacion 04.
// Devuelve "" si no hay sustituta o el usuario desiste; en ese caso NO se cancela.
//------------------------------------------------------------------------------
FUNCTION PedirUUIDSustituto( cUUIDOriginal )

   LOCAL cSQL, aDocs, aREPs, hDoc, aValidos, aLista, nOpcion, nPendientes
   LOCAL cUUIDDoc, cEstatus, cVigente, cFolioOrig
   LOCAL bFec := {| x | IIF( ValType( x ) == "D", DToC( x ), AllTrim( hb_ValToStr( x ) ) ) }
   LOCAL bImp := {| x | AllTrim( Transform( IIF( ValType( x ) == "N", x, Val( hb_ValToStr( x ) ) ), "999,999,999.99" ) ) }

   cUUIDOriginal := IIF( HB_ISCHAR( cUUIDOriginal ), AllTrim( cUUIDOriginal ), "" )

   IF Empty( cUUIDOriginal )
      RETURN ""
   ENDIF

   // Documentos que relacionan este CFDI con tipo 04 (sustitucion).
   cSQL := AppData:oMySQLMain:BuildSQLSt( ;
      "SELECT DISTINCT d.folio_factura, d.fecha_factura, " + ;
      "h.uuid AS uuid_nuevo, h.estatus, h.vigente, h.total, h.nom_cliente " + ;
      "FROM det_complemento_pagos d " + ;
      "LEFT JOIN facturas_historico h " + ;
      "   ON h.id_empresa = d.id_empresa " + ;
      "  AND h.folio_factura = d.folio_factura " + ;
      "  AND h.fecha_factura = d.fecha_factura " + ;
      "WHERE d.id_empresa = ? " + ;
      "  AND d.uuid = ? " + ;
      "  AND d.tipo_relacion_cfdi = '04' " + ;
      "ORDER BY d.fecha_factura, d.folio_factura", ;
      AppData:cIDCompany, ;
      cUUIDOriginal )

   aDocs := AppData:oMySQLMain:QueryArrayHash( cSQL )

   IF ! HB_ISARRAY( aDocs )
      aDocs := {}
   ENDIF

   // REP sustitutos generados desde Cuentas por Cobrar.
   IF ColumnaCfdiSustituye() == .T.
      aREPs := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT folio_factura, fecha_factura, uuid AS uuid_nuevo, estatus, vigente, " + ;
                  "total, nom_cliente FROM facturas_historico " + ;
                  "WHERE id_empresa=? AND cfdi_sustituye=? ORDER BY fecha_factura, folio_factura", ;
                  AppData:cIDCompany, cUUIDOriginal ) )
      IF HB_ISARRAY( aREPs )
         FOR EACH hDoc IN aREPs
            AAdd( aDocs, hDoc )
         NEXT
      ENDIF
   ENDIF

   // Solo los timbrados y vigentes, y nunca el mismo CFDI que se cancela.
   aValidos    := {}
   nPendientes := 0

   FOR EACH hDoc IN aDocs

      cUUIDDoc := IIF( ValType( hDoc[ "uuid_nuevo" ] ) == "C", AllTrim( hDoc[ "uuid_nuevo" ] ), "" )
      cEstatus := Upper( AllTrim( hb_ValToStr( hDoc[ "estatus" ] ) ) )
      cVigente := Upper( AllTrim( hb_ValToStr( hDoc[ "vigente" ] ) ) )

      IF Empty( cUUIDDoc ) .OR. ;
         cEstatus == "X" .OR. cEstatus == "C" .OR. cVigente == "X" .OR. ;
         Upper( cUUIDDoc ) == Upper( cUUIDOriginal )
         nPendientes++
         LOOP
      ENDIF

      AAdd( aValidos, hDoc )

   NEXT

   // Ninguna sustituta timbrada: no se cancela.
   IF Len( aValidos ) == 0

      // Al timbrar un REP sustituto la pantalla queda en el: es facil cancelar el
      // sustituto en lugar del original. Se dice cual es el que se cancela.
      cFolioOrig := REPOriginalVigenteCxC( cUUIDOriginal )
      IF HB_ISCHAR( cFolioOrig ) .AND. ! Empty( cFolioOrig )
         AvisoGrande( "Este REP es el SUSTITUTO: es el que se queda vigente." + CRLF + CRLF + ;
                  "El que debe cancelar con motivo 01 es el original: " + AllTrim( cFolioOrig ) + "." + CRLF + ;
                  "Selecciónelo en Ultimas facturas y vuelva a oprimir Cancelar." + CRLF + CRLF + ;
                  "No se hizo ninguna solicitud de cancelación.", ;
                  "Cancelación de CFDI" )
         RETURN ""
      ENDIF

      AvisoGrande( "Motivo 01: no hay un CFDI sustituto timbrado y vigente con relación 04 " + ;
               "para este documento." + CRLF + CRLF + ;
               IIF( nPendientes > 0, ;
                    "Hay " + hb_NToS( nPendientes ) + " documento(s) con relación 04 " + ;
                    "sin timbrar o cancelados." + CRLF + CRLF, "" ) + ;
               "Primero timbre la factura sustituta con relación 04 (Sustitución de " + ;
               "los CFDI previos) y después cancele con motivo 01." + CRLF + CRLF + ;
               "No se hizo ninguna solicitud de cancelación.", ;
               "Cancelación de CFDI" )
      RETURN ""
   ENDIF

   // Una: confirmar.
   IF Len( aValidos ) == 1

      hDoc := aValidos[ 1 ]

      IF ! PreguntaGrande( "Motivo 01: el CFDI que sustituye al que se cancela es:" + CRLF + CRLF + ;
                     "Folio: " + AllTrim( hb_ValToStr( hDoc[ "folio_factura" ] ) ) + ;
                     "   Fecha: " + Eval( bFec, hDoc[ "fecha_factura" ] ) + CRLF + ;
                     "Cliente: " + AllTrim( hb_ValToStr( hDoc[ "nom_cliente" ] ) ) + CRLF + ;
                     "Total: " + Eval( bImp, hDoc[ "total" ] ) + CRLF + ;
                     "UUID: " + AllTrim( hDoc[ "uuid_nuevo" ] ) + CRLF + CRLF + ;
                     "¿Usar este CFDI como sustituto?", ;
                     "CFDI sustituto" )
         AvisoGrande( "No se hizo ninguna solicitud de cancelación.", "Cancelación de CFDI" )
         RETURN ""
      ENDIF

      RETURN AllTrim( hDoc[ "uuid_nuevo" ] )

   ENDIF

   // Varias: elegir una.
   aLista := {}

   FOR EACH hDoc IN aValidos
      AAdd( aLista, { AllTrim( hb_ValToStr( hDoc[ "folio_factura" ] ) ), ;
                      Eval( bFec, hDoc[ "fecha_factura" ] ), ;
                      AllTrim( hb_ValToStr( hDoc[ "nom_cliente" ] ) ), ;
                      Eval( bImp, hDoc[ "total" ] ), ;
                      AllTrim( hDoc[ "uuid_nuevo" ] ) } )
   NEXT

   nOpcion := MsgArray( aLista, ;
                        { "Folio", "Fecha", "Cliente", "Total", "UUID" }, ;
                        "Motivo 01: hay " + hb_NToS( Len( aValidos ) ) + ;
                        " CFDI timbrados que sustituyen a este documento (relación 04). " + ;
                        "Elija el sustituto.", ;
                        "CFDI sustituto", .T., .F. )

   IF nOpcion == 0
      AvisoGrande( "No se hizo ninguna solicitud de cancelación.", "Cancelación de CFDI" )
      RETURN ""
   ENDIF

   RETURN AllTrim( aValidos[ nOpcion ][ "uuid_nuevo" ] )

//------------------------------------------------------------------------------
// Revisa ante el SAT una cancelacion solicitada (o cualquier CFDI timbrado de
// la empresa activa) y aplica el resultado:
//   - Cancelado: estatus X, vigente X, por_cancelar N, acuse = respuesta de la
//     consulta; CxC: REP de CxC -> CancelarPagoCxC (con motivo 01 NO se
//     revierten los abonos); factura -> CancelarFacturaCxC.
//   - Solicitud rechazada: por_cancelar N.
//   - En proceso / vigente: sin cambios (sigue por_cancelar S).
// Siempre registra cancel_ultima_consulta si la columna existe.
// Regresa hash: resultado (CANCELADO, RECHAZADA, EN PROCESO, VIGENTE, ERROR),
// texto (para el usuario), cambio (.T. si se modifico el registro) y folio.
// Lo usan "Consultar estatus de cancelacion" y la revision de pendientes.
//------------------------------------------------------------------------------
FUNCTION RevisarCancelacionPendiente( cUUID )
   LOCAL hRes := { "resultado" => "ERROR", "texto" => "", "cambio" => .F., "folio" => "" }
   LOCAL aEmp, cNif, cProveedor, aFac, hFac, cFolio, cDir, cFileLog, hEst, nEstado
   LOCAL cEstado, cEstatusCanc, cMotivo, cNotas := ""
   LOCAL lPruebas, lSW, hPar, cCodigo

   cUUID := IIF( HB_ISCHAR( cUUID ), AllTrim( cUUID ), "" )
   IF Empty( cUUID ) .OR. At( "-", cUUID ) == 0
      hRes[ "texto" ] := "El registro no tiene UUID: no está timbrado."
      RETURN hRes
   ENDIF

   aEmp := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT nif, proveedor_pac FROM cat_empresas WHERE id_empresa=?", AppData:cIDCompany ) )
   IF !HB_ISARRAY( aEmp ) .OR. Len( aEmp ) != 1
      hRes[ "texto" ] := "No se encontraron los datos fiscales de la empresa."
      RETURN hRes
   ENDIF
   cNif       := Upper( CancelarCadena( HB_HGetDef( aEmp[ 1 ], "nif", "" ) ) )
   cProveedor := CancelarCadena( HB_HGetDef( aEmp[ 1 ], "proveedor_pac", "" ) )
   lSW        := EsPacSW( cProveedor )
   lPruebas   := PacEsPruebas( cProveedor )

   aFac := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT * FROM facturas_historico WHERE id_empresa=? AND uuid=? LIMIT 1", ;
              AppData:cIDCompany, cUUID ) )
   IF !HB_ISARRAY( aFac ) .OR. Len( aFac ) == 0
      hRes[ "texto" ] := "No se encontró el UUID " + cUUID + " en el histórico."
      RETURN hRes
   ENDIF
   hFac   := aFac[ 1 ]
   cFolio := AllTrim( hb_ValToStr( HB_HGetDef( hFac, "folio_factura", "" ) ) )
   cMotivo:= AllTrim( hb_ValToStr( HB_HGetDef( hFac, "cancel_motivo", "" ) ) )
   hRes[ "folio" ] := cFolio

   IF Upper( AllTrim( hb_ValToStr( HB_HGetDef( hFac, "estatus", "" ) ) ) ) == "X"
      MarcarPorCancelar( cUUID, "N" )
      hRes[ "resultado" ] := "CANCELADO"
      hRes[ "texto" ]     := "El folio " + cFolio + " ya estaba marcado como cancelado."
      RETURN hRes
   ENDIF

   // Parametros de la consulta del propio CFDI (xml_pac): el RFC emisor es el
   // del comprobante, no el de la empresa activa.
   hPar := CancelarParamsConsulta( cUUID )

   cDir := Application:cDirectory + "EMPRESAS\" + IIF( Empty( hPar[ "re" ] ), cNif, hPar[ "re" ] ) + "\CANCELACIONES"
   IF !hb_DirExists( cDir )
      hb_DirBuild( cDir )
   ENDIF
   cFileLog := cDir + "\" + cUUID + "_Folio_" + cFolio + ".LOG"

   // Consulta: SW (pruebas: servicio que emula SW) o SAT en produccion.
   // VirtualXML en pruebas: su propia consulta.
   cCodigo := ""
   IF lSW .OR. !lPruebas
      hEst := ConsultarEstatusCFDI( cUUID, lSW .AND. lPruebas, cFileLog )
      cEstado      := Upper( hEst[ "estado" ] )
      cEstatusCanc := hEst[ "estatuscancelacion" ]
      cCodigo      := hEst[ "codigo" ]
   ELSE
      nEstado := VXML_ConsultaEstadoCFDI( hPar[ "re" ], hPar[ "rr" ], hPar[ "tt" ], cUUID, cFileLog )
      cEstado      := IIF( nEstado == -2, "CANCELADO", IIF( nEstado == 0, "VIGENTE", IIF( nEstado == -1, "NO ENCONTRADO", "" ) ) )
      cEstatusCanc := ""
   ENDIF

   MarcarUltimaConsulta( cUUID )

   DO CASE
   CASE cEstado == "CANCELADO"
      AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE facturas_historico SET estatus='X', vigente='X', acuse_sat=? WHERE id_empresa=? AND uuid=?", ;
         hb_FNameExtSet( cFileLog, ".ESTATUS.xml" ), AppData:cIDCompany, cUUID ) )
      MarcarPorCancelar( cUUID, "N" )
      hRes[ "cambio" ] := .T.

      // Cuentas por Cobrar (mismo efecto que al cancelar desde SIA).
      cNotas += AplicarCancelacionCxC( cUUID, cMotivo )
      hRes[ "resultado" ] := "CANCELADO"
      hRes[ "texto" ]     := "Folio " + cFolio + ": cancelado ante el SAT." + cNotas

   CASE "RECHAZ" $ Upper( cEstatusCanc )
      MarcarPorCancelar( cUUID, "N" )
      hRes[ "cambio" ]    := .T.
      hRes[ "resultado" ] := "RECHAZADA"
      hRes[ "texto" ]     := "Folio " + cFolio + ": el receptor rechazó la cancelación. El CFDI sigue vigente."

   CASE cEstado == "VIGENTE"
      IF AllTrim( hb_ValToStr( HB_HGetDef( hFac, "por_cancelar", "" ) ) ) == "S" .OR. "PROCESO" $ Upper( cEstatusCanc )
         hRes[ "resultado" ] := "EN PROCESO"
         hRes[ "texto" ]     := "Folio " + cFolio + ": la cancelación sigue en proceso" + ;
                                IIF( Empty( cEstatusCanc ), "", " (" + cEstatusCanc + ")" ) + "."
      ELSE
         hRes[ "resultado" ] := "VIGENTE"
         hRes[ "texto" ]     := "Folio " + cFolio + ": vigente ante el SAT; no hay cancelación en proceso."
      ENDIF

   CASE cEstado == "NO ENCONTRADO"
      hRes[ "texto" ] := "Folio " + cFolio + ": el SAT no encontró el CFDI con esos datos " + ;
                         "(UUID, RFC, total o sello)." + IIF( Empty( cCodigo ), "", CRLF + cCodigo )

   OTHERWISE
      hRes[ "texto" ] := "Folio " + cFolio + ": no fue posible consultar el estatus" + ;
                         IIF( Empty( cCodigo ), "", " (" + cCodigo + ")" ) + ". Intente más tarde."
   ENDCASE

   RETURN hRes

//------------------------------------------------------------------------------
STATIC FUNCTION CancelarNumero( xValor )
   IF HB_ISNUMERIC( xValor )
      RETURN xValor
   ENDIF
   RETURN Val( hb_ValToStr( xValor ) )

//------------------------------------------------------------------------------
// cancel_ultima_consulta = NOW(), solo si existe la columna.
STATIC FUNCTION MarcarUltimaConsulta( cUUID )
   LOCAL nCuenta := AppData:oMySQLMain:QueryValue( ;
                       "SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA=DATABASE() " + ;
                       "AND TABLE_NAME='facturas_historico' AND COLUMN_NAME='cancel_ultima_consulta'" )
   IF Val( hb_ValToStr( nCuenta ) ) > 0
      AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
         "UPDATE facturas_historico SET cancel_ultima_consulta=NOW() WHERE id_empresa=? AND uuid=?", ;
         AppData:cIDCompany, cUUID ) )
   ENDIF
   RETURN NIL

//------------------------------------------------------------------------------
// RFC emisor para cancelar: el del CFDI timbrado (xml_pac); si no hay XML, el
// RFC fiscal de la empresa (certificado o nif).
STATIC FUNCTION CancelarRfcEmisor( cUUID )
   LOCAL cRfc := CancelarParamsConsulta( cUUID )[ "re" ]
   RETURN IIF( Empty( cRfc ), Upper( AllTrim( RfcEmisorFiscal( .F. ) ) ), cRfc )

//------------------------------------------------------------------------------
// Cancelacion solicitada y pendiente del receptor (por_cancelar='S').
// Regresa la fecha de la solicitud como dd/mm/aaaa ("" si no se guardo), o
// NIL si el CFDI no tiene una cancelacion en proceso.
//------------------------------------------------------------------------------
FUNCTION CancelacionEnProceso( cUUID )
   LOCAL aFac, xFecha, cFecha := ""

   aFac := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT por_cancelar AS pc, cancel_fecha_solicitud AS fs, estatus AS st " + ;
              "FROM facturas_historico WHERE id_empresa=? AND uuid=? LIMIT 1", ;
              AppData:cIDCompany, AllTrim( hb_ValToStr( cUUID ) ) ) )
   IF !HB_ISARRAY( aFac ) .OR. Len( aFac ) == 0
      RETURN NIL
   ENDIF
   IF !( AllTrim( hb_ValToStr( HB_HGetDef( aFac[ 1 ], "pc", "" ) ) ) == "S" ) .OR. ;
      Upper( AllTrim( hb_ValToStr( HB_HGetDef( aFac[ 1 ], "st", "" ) ) ) ) == "X"
      RETURN NIL
   ENDIF
   xFecha := HB_HGetDef( aFac[ 1 ], "fs", NIL )
   DO CASE
   CASE ValType( xFecha ) == "T"
      xFecha := DToS( hb_TToD( xFecha ) )
      cFecha := Right( xFecha, 2 ) + "/" + SubStr( xFecha, 5, 2 ) + "/" + Left( xFecha, 4 )
   CASE ValType( xFecha ) == "D" .AND. !Empty( xFecha )
      xFecha := DToS( xFecha )
      cFecha := Right( xFecha, 2 ) + "/" + SubStr( xFecha, 5, 2 ) + "/" + Left( xFecha, 4 )
   CASE HB_ISCHAR( xFecha ) .AND. Len( AllTrim( xFecha ) ) >= 10
      cFecha := SubStr( xFecha, 9, 2 ) + "/" + SubStr( xFecha, 6, 2 ) + "/" + Left( xFecha, 4 )
   ENDCASE
   RETURN cFecha

//------------------------------------------------------------------------------
// Efecto en Cuentas por Cobrar de un CFDI ya CANCELADO ante el SAT (202 o
// consulta con Estado Cancelado). Lo usan SIA (Cancelar_CFDI) y
// RevisarCancelacionPendiente, para que los dos caminos hagan lo mismo:
//   - REP (tipo P): CancelarPagoCxC de cada pago CxC del complemento (revierte
//     abonos y reconstruye el maestro). Motivo 01 (sustitucion): no se revierte.
//     Tampoco, con cualquier motivo, si el pago ya lo ampara otro REP.
//   - Factura / NC: CancelarFacturaCxC (empresas con CxC en uso, CxCEnUso()).
// Regresa las notas para el usuario ("" si no hubo nada que hacer).
//------------------------------------------------------------------------------
FUNCTION AplicarCancelacionCxC( cUUID, cMotivo )
   LOCAL aFac, hFac, cTipo, aPagos, hPago, nIdPago, cErrCxC, cNotas := ""
   LOCAL nRevertidos, xUUIDPago

   cUUID   := AllTrim( hb_ValToStr( cUUID ) )
   cMotivo := AllTrim( hb_ValToStr( cMotivo ) )

   aFac := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT folio_factura, fecha_factura, tipo_comprobante FROM facturas_historico " + ;
              "WHERE id_empresa=? AND uuid=? LIMIT 1", AppData:cIDCompany, cUUID ) )
   IF !HB_ISARRAY( aFac ) .OR. Len( aFac ) == 0
      RETURN ""
   ENDIF
   hFac  := aFac[ 1 ]
   cTipo := Upper( AllTrim( hb_ValToStr( HB_HGetDef( hFac, "tipo_comprobante", "" ) ) ) )

   IF cTipo == "P"
      // Por si al timbrar el sustituto no se pudo pasar el pago al UUID nuevo.
      IF cMotivo == "01"
         xUUIDPago := SustitutoTimbradoDe( cUUID )
         IF !Empty( xUUIDPago )
            ActualizarPagosCxCDeREP( xUUIDPago, .F. )
         ENDIF
      ENDIF
      aPagos := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                   "SELECT DISTINCT id_pago_cxc FROM det_complemento_pagos " + ;
                   "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? AND id_pago_cxc > 0", ;
                   AppData:cIDCompany, HB_HGetDef( hFac, "folio_factura", "" ), HB_HGetDef( hFac, "fecha_factura", "" ) ) )
      IF HB_ISARRAY( aPagos )
         FOR EACH hPago IN aPagos
            nIdPago := CancelarNumero( hPago[ "id_pago_cxc" ] )
            xUUIDPago := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                            "SELECT uuid_pago FROM mov_clientes_pagos WHERE id_empresa=? AND id_pago=?", ;
                            AppData:cIDCompany, nIdPago ) )
            xUUIDPago := IIF( HB_ISCHAR( xUUIDPago ), AllTrim( xUUIDPago ), "" )
            IF !Empty( xUUIDPago ) .AND. !( Upper( xUUIDPago ) == Upper( cUUID ) )
               cNotas += CRLF + "Pago CxC " + hb_NToS( nIdPago ) + ": lo ampara otro REP (" + xUUIDPago + "), " + ;
                         "los abonos NO se revirtieron."
            ELSEIF cMotivo == "01"
               cNotas += CRLF + "Pago CxC " + hb_NToS( nIdPago ) + ": motivo 01 (sustitución), " + ;
                         "los abonos NO se revirtieron."
            ELSEIF !CancelarPagoCxC( nIdPago, "CANCELACION FISCAL UUID " + cUUID, .T. )
               cNotas += CRLF + "Pago CxC " + hb_NToS( nIdPago ) + ": no se pudo actualizar Cuentas por Cobrar."
            ELSE
               cNotas += CRLF + "Pago CxC " + hb_NToS( nIdPago ) + ": abonos revertidos."
            ENDIF
         NEXT
      ENDIF
   ELSEIF cTipo == "E"
      // Nota de credito: se revierten sus abonos en CxC (RevertirNotaCreditoCxC,
      // ModCxCUtilidades.prg). Con cualquier motivo: la NC que la sustituye
      // tiene otro UUID y su propio abono.
      IF CxCEnUso()
         cErrCxC     := ""
         nRevertidos := 0
         IF !RevertirNotaCreditoCxC( cUUID, cMotivo, @cErrCxC, @nRevertidos )
            cNotas += CRLF + "Nota de crédito: no se pudo revertir su abono en Cuentas por Cobrar: " + cErrCxC
         ELSEIF nRevertidos > 0
            cNotas += CRLF + "Nota de crédito: " + hb_NToS( nRevertidos ) + " abono(s) en Cuentas por Cobrar " + ;
                      "revertido(s); se recalculó el saldo de la factura."
         ENDIF
      ENDIF
   ELSEIF CxCEnUso()                 // aunque la licencia este vencida
      cErrCxC := ""
      IF !CancelarFacturaCxC( cUUID, cMotivo, @cErrCxC )
         AgregarObservacionFacturaCxC( cUUID, "Factura cancelada ante el SAT; no se pudo cancelar el cargo: " + ;
                                       cErrCxC + " UUID " + cUUID + ". Motivo " + cMotivo + "." )
         cNotas += CRLF + "No se pudo cancelar su cargo en Cuentas por Cobrar: " + cErrCxC
      ENDIF
   ENDIF

   // Factura de ingreso: las remisiones de su ticket dejan de estar facturadas y
   // el cargo que se les cerro se reactiva; si hay otra factura vigente con esos
   // tickets (la sustituta) se vuelven a ligar a ella (ModRemisionFactura.prg).
   IF cTipo == "I"
      cErrCxC := RevertirRemisionesFactura( cUUID )
      IF ! Empty( cErrCxC )
         cNotas += CRLF + cErrCxC
      ENDIF
   ENDIF

   RETURN cNotas

//------------------------------------------------------------------------------
// Textos que vienen del SAT o de SW: llegan en UTF-8 y el sistema trabaja en
// ES850, asi que se convierten a Windows-1252 (ESWIN) explicitamente. Si el
// texto no es UTF-8 valido se deja como esta.
//------------------------------------------------------------------------------
FUNCTION CancelarUtf8( cTexto )
   IF HB_ISCHAR( cTexto ) .AND. hb_StrIsUTF8( cTexto )
      RETURN hb_UTF8ToStr( cTexto, "ESWIN" )
   ENDIF
   RETURN hb_ValToStr( cTexto )

//------------------------------------------------------------------------------
// Revisa ante el SAT las cancelaciones pendientes (por_cancelar='S') de la
// empresa activa, una por una, con RevisarCancelacionPendiente: la misma del
// menu contextual. Con resultado Cancelado aplica CxC con AplicarCancelacionCxC
// (REP: CancelarPagoCxC, que revierte abonos y reconstruye el maestro, salvo
// motivo 01; factura/NC: CancelarFacturaCxC si CxCEnUso()).
// nHoras: no vuelve a consultar las que se consultaron hace menos de nHoras
// (0 = todas). No pide contrasena ni abre pantallas: solo el avance (Wait_On).
// Regresa hash: total, canceladas, rechazadas, en_proceso, otras, cambios
// (.T. si algun CFDI cambio de estatus) y texto (resumen para el usuario).
//------------------------------------------------------------------------------
FUNCTION RevisarCancelacionesPendientes( nHoras )
   LOCAL hSum := { "total" => 0, "canceladas" => 0, "rechazadas" => 0, "en_proceso" => 0, ;
                   "otras" => 0, "cambios" => .F., "texto" => "", "texto_cambios" => "" }
   LOCAL aPend, hFila, hRes, nI := 0, cDetalle := "", cSQL, cFolio, oErr
   LOCAL cDetCambios := "" // solo canceladas y rechazadas

   nHoras := IIF( HB_ISNUMERIC( nHoras ), Int( nHoras ), 0 )

   IF !CancelarColumnasRevision()
      hSum[ "texto" ] := "La base de datos no tiene las columnas de cancelación pendiente " + ;
                         "(por_cancelar, cancel_ultima_consulta)."
      RETURN hSum
   ENDIF

   cSQL := "SELECT uuid, folio_factura FROM facturas_historico " + ;
           "WHERE id_empresa=? AND por_cancelar='S' AND COALESCE(estatus,'')<>'X' AND uuid LIKE '%-%' "
   IF nHoras > 0
      cSQL += "AND ( cancel_ultima_consulta IS NULL OR " + ;
              "cancel_ultima_consulta < NOW() - INTERVAL " + hb_NToS( nHoras ) + " HOUR ) "
   ENDIF
   cSQL += "ORDER BY cancel_fecha_solicitud, folio_factura"

   aPend := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( cSQL, AppData:cIDCompany ) )
   IF !HB_ISARRAY( aPend ) .OR. Len( aPend ) == 0
      hSum[ "texto" ] := "No hay cancelaciones pendientes por revisar."
      RETURN hSum
   ENDIF
   hSum[ "total" ] := Len( aPend )

   FOR EACH hFila IN aPend
      nI++
      cFolio := AllTrim( hb_ValToStr( HB_HGetDef( hFila, "folio_factura", "" ) ) )
      Wait_Off()
      Wait_On( "Revisando cancelaciones pendientes: " + hb_NToS( nI ) + " de " + hb_NToS( hSum[ "total" ] ) + ;
               "  (folio " + cFolio + ")" )
      TRY
         hRes := RevisarCancelacionPendiente( AllTrim( hb_ValToStr( HB_HGetDef( hFila, "uuid", "" ) ) ) )
      CATCH oErr
         hRes := { "resultado" => "ERROR", "cambio" => .F., ;
                   "texto" => "Folio " + cFolio + ": error al consultar (" + hb_ValToStr( oErr:Description ) + ")." }
      END TRY

      IF hRes[ "cambio" ]
         hSum[ "cambios" ] := .T.
      ENDIF
      DO CASE
      CASE hRes[ "resultado" ] == "CANCELADO"
         hSum[ "canceladas" ]++
         cDetalle += CRLF + hRes[ "texto" ]
         cDetCambios += CRLF + hRes[ "texto" ]
      CASE hRes[ "resultado" ] == "RECHAZADA"
         hSum[ "rechazadas" ]++
         cDetalle += CRLF + hRes[ "texto" ]
         cDetCambios += CRLF + hRes[ "texto" ]
      CASE hRes[ "resultado" ] == "EN PROCESO"
         hSum[ "en_proceso" ]++
      OTHERWISE
         hSum[ "otras" ]++
         cDetalle += CRLF + hRes[ "texto" ]
      ENDCASE
   NEXT
   Wait_Off()

   hSum[ "texto" ] := "Cancelaciones pendientes revisadas: " + hb_NToS( hSum[ "total" ] ) + CRLF + CRLF + ;
                      "Canceladas: " + hb_NToS( hSum[ "canceladas" ] ) + CRLF + ;
                      "Rechazadas por el receptor: " + hb_NToS( hSum[ "rechazadas" ] ) + CRLF + ;
                      "Siguen en proceso: " + hb_NToS( hSum[ "en_proceso" ] ) + CRLF + ;
                      "Sin respuesta o con error: " + hb_NToS( hSum[ "otras" ] ) + ;
                      IIF( Empty( cDetalle ), "", CRLF + cDetalle ) + CRLF + CRLF + ;
                      "En la lista: rojo = cancelado, naranja = cancelación en proceso."

   // Solo lo que cambio (para la revision al entrar al sistema).
   IF hSum[ "canceladas" ] + hSum[ "rechazadas" ] > 0
      hSum[ "texto_cambios" ] := "Canceladas: " + hb_NToS( hSum[ "canceladas" ] ) + CRLF + ;
                                 "Rechazadas por el receptor: " + hb_NToS( hSum[ "rechazadas" ] ) + CRLF + ;
                                 cDetCambios + CRLF + CRLF + ;
                                 "Siguen en proceso: " + hb_NToS( hSum[ "en_proceso" ] )
   ENDIF
   RETURN hSum

//------------------------------------------------------------------------------
// Revision automatica al entrar al sistema (CFDI_OREGANO.prg, una sola vez por
// sesion): todas las facturas de la empresa con por_cancelar='S', de cualquier
// formulario (SIA, Rozep, OG, SOS...). Mientras consulta muestra el aviso de
// espera; el mensaje solo aparece si alguna quedo cancelada o rechazada
// (si todas siguen en proceso o no hubo respuesta, no muestra nada).
// Regresa el hash de RevisarCancelacionesPendientes (o NIL si no se reviso).
//------------------------------------------------------------------------------
FUNCTION RevisarCancelacionesAutomatica()
   LOCAL hSum, nPend

   IF !CancelarColumnasRevision()
      RETURN NIL
   ENDIF

   nPend := CancelarNumero( AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
               "SELECT COUNT(*) FROM facturas_historico WHERE id_empresa=? AND por_cancelar='S' " + ;
               "AND COALESCE(estatus,'')<>'X' AND uuid LIKE '%-%'", AppData:cIDCompany ) ) )
   IF nPend == 0
      RETURN NIL
   ENDIF

   hSum := RevisarCancelacionesPendientes( 0 )
   Wait_Off()
   IF !Empty( hSum[ "texto_cambios" ] )
      InfoGrande( hSum[ "texto_cambios" ], "Cancelaciones con respuesta del SAT" )
   ENDIF
   RETURN hSum

//------------------------------------------------------------------------------
STATIC FUNCTION CancelarColumnasRevision()
   LOCAL nCols := AppData:oMySQLMain:QueryValue( ;
                     "SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() " + ;
                     "AND TABLE_NAME='facturas_historico' " + ;
                     "AND COLUMN_NAME IN ('por_cancelar','cancel_fecha_solicitud','cancel_ultima_consulta')" )
   RETURN CancelarNumero( nCols ) == 3

//------------------------------------------------------------------------------
// Funciones de pantalla comunes a los formularios de facturacion (SIA, Rozep,
// OG, SOS) para las cancelaciones pendientes (201, por_cancelar='S').
//------------------------------------------------------------------------------

// .T. si el registro actual del dataset esta timbrado con la cancelacion
// solicitada y pendiente del receptor (icono reloj de arena, texto naranja).
FUNCTION CfdiPorCancelar( oDS )
   IF oDS == NIL .OR. !oDS:FieldExist( "por_cancelar" )
      RETURN .F.
   ENDIF
   RETURN AllTrim( hb_ValToStr( oDS:estatus ) ) == "T" .AND. ;
          AllTrim( hb_ValToStr( oDS:por_cancelar ) ) == "S"

// Color del texto por estatus de cancelacion del registro actual:
// rojo = cancelado, naranja = cancelacion en proceso, NIL = ninguno de los dos.
FUNCTION CfdiColorCancelacion( oDS )
   IF oDS == NIL
      RETURN NIL
   ENDIF
   IF AllTrim( hb_ValToStr( oDS:estatus ) ) == "X"
      RETURN ClrCancelado()
   ENDIF
   IF CfdiPorCancelar( oDS )
      RETURN ClrCancelEnProceso()
   ENDIF
   RETURN NIL

//------------------------------------------------------------------------------
// "Consultar estatus de cancelacion" del menu contextual: consulta ante el SAT
// con RevisarCancelacionPendiente (aplica el resultado, CxC incluido) y muestra
// el texto. Si quedo cancelado, refresca la pantalla de CxC abierta.
// Regresa el hash de RevisarCancelacionPendiente, o NIL si no hay UUID.
// Quien llama refresca su renglon.
//------------------------------------------------------------------------------
FUNCTION ConsultarCancelacionCFDI( cUUID, cFolio )
   LOCAL hRes

   cUUID  := AllTrim( hb_ValToStr( cUUID ) )
   cFolio := AllTrim( hb_ValToStr( cFolio ) )
   IF Empty( cUUID ) .OR. At( "-", cUUID ) == 0
      AvisoGrande( "El folio " + cFolio + " no está timbrado.", "Estatus de cancelación" )
      RETURN NIL
   ENDIF

   Wait_On( "Consultando estatus ante el SAT.. " + cUUID )
   hRes := RevisarCancelacionPendiente( cUUID )
   Wait_Off()

   InfoGrande( hRes[ "texto" ] + CRLF + CRLF + ;
            "En la lista: rojo = cancelado, naranja = cancelación en proceso.", "Estatus de cancelación" )

   IF hRes[ "resultado" ] == "CANCELADO" .AND. hRes[ "cambio" ]
      CxCRefrescarPantallaAbierta()
   ENDIF
   RETURN hRes

//------------------------------------------------------------------------------
// Antes de mandar una cancelacion: si ya hay una solicitud en proceso no se
// manda otra; se ofrece consultar el estatus. Regresa .T. si hay una en proceso
// (quien llama NO debe cancelar); hRes (por referencia) trae el resultado de la
// consulta si el usuario la pidio, o NIL.
//------------------------------------------------------------------------------
FUNCTION CancelacionEnProcesoConsultar( cUUID, cFolio, hRes )
   LOCAL cFechaSol := CancelacionEnProceso( cUUID )

   hRes := NIL
   IF cFechaSol == NIL
      RETURN .F.
   ENDIF
   IF PreguntaGrande( "Ya hay una solicitud de cancelación en proceso para el folio " + ;
                AllTrim( hb_ValToStr( cFolio ) ) + ;
                IIF( Empty( cFechaSol ), "", " (solicitada el " + cFechaSol + ")" ) + "." + CRLF + CRLF + ;
                "¿Consultar el estatus ante el SAT?", "Cancelación de CFDI" )
      hRes := ConsultarCancelacionCFDI( cUUID, cFolio )
   ENDIF
   RETURN .T.
