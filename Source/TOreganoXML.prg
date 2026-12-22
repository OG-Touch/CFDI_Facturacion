/* Generador XML CFDI independiente de LibFacturista.
   Compatible con las llamadas existentes de Mod_Cfdi40.prg.
   Los nodos son arrays por referencia: { nombre, atributos, hijos, texto }.
*/
#include "Xailer.ch"
#include "Fileio.ch"

// Ultimo error de timbrado (cfdi_timbrar / cfdi_error)
STATIC s_cErrorCFDI := ""
STATIC s_lTimbrarSilencioso := .F.

/*-----------------------------------------------------------------------------------------------*/
FUNCTION OXML_Crear()
   RETURN { "#document", {}, {}, "" }

/*-----------------------------------------------------------------------------------------------*/
FUNCTION OXML_Destruir( aDocumento )
   aDocumento := NIL
   RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
FUNCTION OXML_Nodo( aBase, cRuta, cAtributos, cTexto )
   LOCAL aPartes, aActual, aHijo, cParte, n, i, lUltimo
   LOCAL cNombre, cDatos

   IF !HB_ISARRAY( aBase ) .OR. !HB_ISCHAR( cRuta )
      RETURN NIL
   ENDIF
   IF cAtributos == NIL
      cAtributos := ""
   ENDIF
   IF cTexto == NIL
      cTexto := ""
   ENDIF

   aPartes := hb_ATokens( cRuta, "/" )
   aActual := aBase
   FOR n := 1 TO Len( aPartes )
      cParte := AllTrim( aPartes[ n ] )
      IF Empty( cParte )
         LOOP
      ENDIF
      lUltimo := ( n == Len( aPartes ) )
      IF Right( cParte, 2 ) == "--"
         cParte := Left( cParte, Len( cParte ) - 2 )
      ENDIF
      IF !lUltimo .AND. aActual[ 1 ] == cParte
         LOOP
      ENDIF
      IF !lUltimo
         aHijo := NIL
         FOR i := Len( aActual[ 3 ] ) TO 1 STEP -1
            IF aActual[ 3 ][ i ][ 1 ] == cParte
               aHijo := aActual[ 3 ][ i ]
               EXIT
            ENDIF
         NEXT
         IF aHijo == NIL
            aHijo := { cParte, {}, {}, "" }
            AAdd( aActual[ 3 ], aHijo )
         ENDIF
      ELSE
         aHijo := { cParte, {}, {}, "" }
         AAdd( aActual[ 3 ], aHijo )
      ENDIF
      aActual := aHijo
   NEXT

   // Atributos de la API anterior: nombre=valor|nombre=valor.
   // La notacion "/=" indica texto del nodo.
   FOR EACH cDatos IN hb_ATokens( cAtributos, "|" )
      cDatos := AllTrim( cDatos )
      IF Empty( cDatos )
         LOOP
      ENDIF
      i := At( "=", cDatos )
      IF i == 0
         LOOP
      ENDIF
      cNombre := AllTrim( Left( cDatos, i - 1 ) )
      cDatos := AllTrim( SubStr( cDatos, i + 1 ) )
      IF cNombre == "/"
         aActual[ 4 ] := cDatos
      ELSEIF Right( cNombre, 2 ) == " /"
         // Notacion de LibFacturista: "detallista:campo /= valor"
         OXML_Nodo( aActual, AllTrim( Left( cNombre, Len( cNombre ) - 2 ) ), "", cDatos )
      ELSEIF !Empty( cNombre )
         AAdd( aActual[ 2 ], { cNombre, cDatos } )
      ENDIF
   NEXT
   IF !Empty( cTexto )
      aActual[ 4 ] := cTexto
   ENDIF
   RETURN aActual

/*-----------------------------------------------------------------------------------------------*/
FUNCTION OXML_Guardar( aDocumento, cArchivo, nOpciones )
   LOCAL cXml, aRaiz
   HB_SYMBOL_UNUSED( nOpciones )
   IF !HB_ISARRAY( aDocumento ) .OR. Len( aDocumento[ 3 ] ) == 0
      RETURN .F.
   ENDIF
   aRaiz := aDocumento[ 3 ][ 1 ]
   IF aRaiz[ 1 ] != "cfdi:Comprobante"
      RETURN .F.
   ENDIF

   IF OXML_TienePrefijo( aRaiz, "pago20:" )
      OXML_Atributo( aRaiz, "xmlns:pago20", "http://www.sat.gob.mx/Pagos20" )
      OXML_Atributo( aRaiz, "xsi:schemaLocation", ;
         "http://www.sat.gob.mx/cfd/4 http://www.sat.gob.mx/sitio_internet/cfd/4/cfdv40.xsd " + ;
         "http://www.sat.gob.mx/Pagos20 http://www.sat.gob.mx/sitio_internet/cfd/Pagos/Pagos20.xsd" )
   ENDIF

   // Issue v1 de SW realiza sellado y timbrado: campos obligatorios vacios.
   OXML_Atributo( aRaiz, "Sello", "" )
   OXML_Atributo( aRaiz, "Certificado", "" )
   OXML_Atributo( aRaiz, "NoCertificado", "" )

   cXml := '<?xml version="1.0" encoding="UTF-8"?>' + Chr( 10 ) + OXML_Serializar( aRaiz )

   // Los datos provienen de Xailer/Windows (ESWIN).
   cXml := hb_StrToUTF8( cXml, "ESWIN" )

   // Escritura binaria exacta: no agregar EOF DOS (Chr(26)).
   RETURN OXML_EscribirBinario( cArchivo, cXml )

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION OXML_EscribirBinario( cArchivo, cContenido )
   LOCAL nHandle, nEscritos, nBytes

   nHandle := FCreate( cArchivo )
   IF nHandle == F_ERROR
      RETURN .F.
   ENDIF

   nBytes := Len( cContenido )
   nEscritos := FWrite( nHandle, cContenido, nBytes )
   FClose( nHandle )

   IF nEscritos != nBytes
      FErase( cArchivo )
      RETURN .F.
   ENDIF

   RETURN .T.

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION OXML_Atributo( aNodo, cNombre, cValor )
   LOCAL n
   FOR n := 1 TO Len( aNodo[ 2 ] )
      IF aNodo[ 2 ][ n ][ 1 ] == cNombre
         aNodo[ 2 ][ n ][ 2 ] := cValor
         RETURN NIL
      ENDIF
   NEXT
   AAdd( aNodo[ 2 ], { cNombre, cValor } )
   RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION OXML_Serializar( aNodo )
   LOCAL cXml := "<" + aNodo[ 1 ], aAtributo, aHijo
   FOR EACH aAtributo IN aNodo[ 2 ]
      cXml += " " + aAtributo[ 1 ] + '="' + OXML_Escapar( aAtributo[ 2 ] ) + '"'
   NEXT
   IF Len( aNodo[ 3 ] ) == 0 .AND. Empty( aNodo[ 4 ] )
      RETURN cXml + "/>"
   ENDIF
   cXml += ">" + OXML_Escapar( aNodo[ 4 ] )
   FOR EACH aHijo IN aNodo[ 3 ]
      cXml += OXML_Serializar( aHijo )
   NEXT
   RETURN cXml + "</" + aNodo[ 1 ] + ">"

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION OXML_Escapar( cValor )
   // Normaliza entidades preescapadas que ya entregan las rutinas fiscales.
   cValor := StrTran( cValor, "&amp;", "&" )
   cValor := StrTran( cValor, "&quot;", '"' )
   cValor := StrTran( cValor, "&apos;", "'" )
   cValor := StrTran( cValor, "&lt;", "<" )
   cValor := StrTran( cValor, "&gt;", ">" )
   cValor := StrTran( cValor, "&", "&amp;" )
   cValor := StrTran( cValor, '"', "&quot;" )
   cValor := StrTran( cValor, "'", "&apos;" )
   cValor := StrTran( cValor, "<", "&lt;" )
   cValor := StrTran( cValor, ">", "&gt;" )
   RETURN cValor

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION OXML_TienePrefijo( aNodo, cPrefijo )
   LOCAL aHijo
   IF Left( aNodo[ 1 ], Len( cPrefijo ) ) == cPrefijo
      RETURN .T.
   ENDIF
   FOR EACH aHijo IN aNodo[ 3 ]
      IF OXML_TienePrefijo( aHijo, cPrefijo )
         RETURN .T.
      ENDIF
   NEXT
   RETURN .F.

/*===============================================================================================
   LECTURA DE XML: reemplazo en Harbour de las funciones de lectura de LibFacturista.

   Conservan el mismo nombre y los mismos parametros, asi los formularios no cambian:

      cfdi_xml_cargar( nReservado, cArchivo )      -> documento leido, o NIL si no se pudo leer
      cfdi_xml_valido( hXML )                      -> .T. si es un documento o nodo valido
                                                      (sustituye a hb_isPointer( hXML ))
      cfdi_xml_atributo( hXML, cRuta, cAtributo )  -> valor del atributo, o "" si no existe
      cfdi_cadena_original_sat( hXML )             -> cadena original del Timbre Fiscal Digital
      cfdi_cadena_original( hXML )                 -> "" (ver nota)
      cfdi_destruir( hXML )                        -> libera el documento

   Las rutas son como en LibFacturista: "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital".
   Nombres de nodos y atributos sin distinguir mayusculas ("fecha" encuentra "Fecha").
   Los valores se entregan en la pagina de codigos de Windows (ESWIN), igual que el resto del sistema.

   Nota: la cadena original del Comprobante requiere la transformacion XSLT del SAT.
   El timbrado con SW Sapiens (Mod_Cfdi40.prg) ya la registra vacia; aqui se mantiene igual.

   IMPORTANTE: con estas funciones ya no debe enlazarse la libreria facturista en el proyecto,
   porque tendria funciones con los mismos nombres.
===============================================================================================*/

FUNCTION cfdi_xml_cargar( nReservado, cArchivo )
   LOCAL cXml

   HB_SYMBOL_UNUSED( nReservado )

   IF !HB_ISCHAR( cArchivo ) .OR. !hb_FileExists( cArchivo )
      RETURN NIL
   ENDIF

   cXml := hb_MemoRead( cArchivo )
   IF Empty( cXml )
      RETURN NIL
   ENDIF

   RETURN OXML_Parsear( cXml )

/*-----------------------------------------------------------------------------------------------*/
// Acepta un documento leido con cfdi_xml_cargar() o cualquiera de sus nodos.
FUNCTION cfdi_xml_valido( hXML )
   IF !HB_ISARRAY( hXML ) .OR. Len( hXML ) != 4
      RETURN .F.
   ENDIF
   IF !HB_ISCHAR( hXML[ 1 ] ) .OR. !HB_ISARRAY( hXML[ 2 ] ) .OR. !HB_ISARRAY( hXML[ 3 ] )
      RETURN .F.
   ENDIF
   IF hXML[ 1 ] == "#document" .AND. Len( hXML[ 3 ] ) == 0
      RETURN .F.
   ENDIF
   RETURN .T.

/*-----------------------------------------------------------------------------------------------*/
FUNCTION cfdi_destruir( hXML )
   HB_SYMBOL_UNUSED( hXML )
   RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
FUNCTION cfdi_xml_atributo( hXML, cRuta, cAtributo )
   LOCAL aNodo

   IF !cfdi_xml_valido( hXML ) .OR. !HB_ISCHAR( cAtributo )
      RETURN ""
   ENDIF

   aNodo := OXML_Buscar( hXML, cRuta )
   IF aNodo == NIL
      RETURN ""
   ENDIF

   RETURN OXML_ValorAtributo( aNodo, cAtributo )

/*-----------------------------------------------------------------------------------------------*/
FUNCTION cfdi_cadena_original( hXML )
   HB_SYMBOL_UNUSED( hXML )
   RETURN ""

/*-----------------------------------------------------------------------------------------------*/
FUNCTION cfdi_cadena_original_sat( hXML )
   LOCAL aTFD, cCadena, cValor, cAtributo

   IF !cfdi_xml_valido( hXML )
      RETURN ""
   ENDIF

   aTFD := OXML_Buscar( hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital" )
   IF aTFD == NIL
      RETURN ""
   ENDIF

   // Orden de cadenaoriginal_TFD_1_1.xslt del SAT. Leyenda es opcional.
   // Resultado: ||Version|UUID|FechaTimbrado|RfcProvCertif|SelloCFD|NoCertificadoSAT||
   cCadena := "|"
   FOR EACH cAtributo IN { "Version", "UUID", "FechaTimbrado", "RfcProvCertif", ;
                           "Leyenda", "SelloCFD", "NoCertificadoSAT" }
      cValor := OXML_ValorAtributo( aTFD, cAtributo )
      IF cAtributo == "Leyenda" .AND. Empty( cValor )
         LOOP
      ENDIF
      cCadena += "|" + OXML_NormalizarEspacios( cValor )
   NEXT

   RETURN cCadena + "||"

/*-----------------------------------------------------------------------------------------------*/
// Convierte el texto XML en la misma estructura de nodos que usa OXML_Nodo():
// { nombre, { {atributo, valor}, ... }, { hijos }, texto }
STATIC FUNCTION OXML_Parsear( cXml )
   LOCAL aDocumento := { "#document", {}, {}, "" }
   LOCAL aPila := { aDocumento }
   LOCAL aPadre, aNodo
   LOCAL nPos := 1, nLen, nIni, nFin
   LOCAL cEtiqueta, cTexto, lCierra

   // Marca de orden de bytes UTF-8
   IF Left( cXml, 3 ) == Chr( 239 ) + Chr( 187 ) + Chr( 191 )
      cXml := SubStr( cXml, 4 )
   ENDIF

   nLen := Len( cXml )

   DO WHILE nPos <= nLen

      nIni := hb_At( "<", cXml, nPos )
      IF nIni == 0
         EXIT
      ENDIF

      // Texto entre etiquetas
      IF nIni > nPos
         cTexto := AllTrim( SubStr( cXml, nPos, nIni - nPos ) )
         IF !Empty( cTexto )
            aPadre := ATail( aPila )
            aPadre[ 4 ] += OXML_Texto( cTexto )
         ENDIF
      ENDIF

      DO CASE
      CASE SubStr( cXml, nIni, 4 ) == "<!--"
         nFin := hb_At( "-->", cXml, nIni + 4 )
         IF nFin == 0
            RETURN NIL
         ENDIF
         nPos := nFin + 3

      CASE SubStr( cXml, nIni, 9 ) == "<![CDATA["
         nFin := hb_At( "]]>", cXml, nIni + 9 )
         IF nFin == 0
            RETURN NIL
         ENDIF
         aPadre := ATail( aPila )
         aPadre[ 4 ] += hb_UTF8ToStr( SubStr( cXml, nIni + 9, nFin - nIni - 9 ), "ESWIN" )
         nPos := nFin + 3

      CASE SubStr( cXml, nIni, 2 ) == "<?"
         nFin := hb_At( "?>", cXml, nIni + 2 )
         IF nFin == 0
            RETURN NIL
         ENDIF
         nPos := nFin + 2

      CASE SubStr( cXml, nIni, 2 ) == "<!"
         nFin := hb_At( ">", cXml, nIni + 2 )
         IF nFin == 0
            RETURN NIL
         ENDIF
         nPos := nFin + 1

      CASE SubStr( cXml, nIni, 2 ) == "</"
         nFin := hb_At( ">", cXml, nIni + 2 )
         IF nFin == 0
            RETURN NIL
         ENDIF
         IF Len( aPila ) > 1
            ASize( aPila, Len( aPila ) - 1 )
         ENDIF
         nPos := nFin + 1

      OTHERWISE
         nFin := OXML_FinEtiqueta( cXml, nIni + 1 )
         IF nFin == 0
            RETURN NIL
         ENDIF
         cEtiqueta := SubStr( cXml, nIni + 1, nFin - nIni - 1 )
         lCierra := ( Right( cEtiqueta, 1 ) == "/" )
         IF lCierra
            cEtiqueta := Left( cEtiqueta, Len( cEtiqueta ) - 1 )
         ENDIF
         aNodo := OXML_LeerEtiqueta( cEtiqueta )
         aPadre := ATail( aPila )
         AAdd( aPadre[ 3 ], aNodo )
         IF !lCierra
            AAdd( aPila, aNodo )
         ENDIF
         nPos := nFin + 1

      ENDCASE

   ENDDO

   IF Len( aDocumento[ 3 ] ) == 0
      RETURN NIL
   ENDIF

   RETURN aDocumento

/*-----------------------------------------------------------------------------------------------*/
// Posicion del ">" que cierra la etiqueta, ignorando los que esten dentro de comillas.
STATIC FUNCTION OXML_FinEtiqueta( cXml, nDesde )
   LOCAL n, c
   LOCAL cComilla := ""

   FOR n := nDesde TO Len( cXml )
      c := SubStr( cXml, n, 1 )
      IF cComilla == ""
         IF c == '"' .OR. c == "'"
            cComilla := c
         ELSEIF c == ">"
            RETURN n
         ENDIF
      ELSEIF c == cComilla
         cComilla := ""
      ENDIF
   NEXT

   RETURN 0

/*-----------------------------------------------------------------------------------------------*/
// Recibe el contenido de una etiqueta de apertura (sin "<" ni ">") y devuelve el nodo.
STATIC FUNCTION OXML_LeerEtiqueta( cEtiqueta )
   LOCAL aNodo, nPos, nLen, nIgual, nFin
   LOCAL cAtributo, cComilla

   // Los saltos de linea dentro de una etiqueta equivalen a espacios
   cEtiqueta := StrTran( cEtiqueta, Chr( 13 ), " " )
   cEtiqueta := StrTran( cEtiqueta, Chr( 10 ), " " )
   cEtiqueta := AllTrim( StrTran( cEtiqueta, Chr( 9 ), " " ) )

   nPos := At( " ", cEtiqueta )
   IF nPos == 0
      RETURN { cEtiqueta, {}, {}, "" }
   ENDIF

   aNodo := { Left( cEtiqueta, nPos - 1 ), {}, {}, "" }
   nLen  := Len( cEtiqueta )

   DO WHILE nPos <= nLen

      DO WHILE nPos <= nLen .AND. SubStr( cEtiqueta, nPos, 1 ) == " "
         nPos++
      ENDDO
      IF nPos > nLen
         EXIT
      ENDIF

      nIgual := hb_At( "=", cEtiqueta, nPos )
      IF nIgual == 0
         EXIT
      ENDIF
      cAtributo := AllTrim( SubStr( cEtiqueta, nPos, nIgual - nPos ) )

      nPos := nIgual + 1
      DO WHILE nPos <= nLen .AND. SubStr( cEtiqueta, nPos, 1 ) == " "
         nPos++
      ENDDO

      cComilla := SubStr( cEtiqueta, nPos, 1 )
      IF !( cComilla == '"' .OR. cComilla == "'" )
         EXIT
      ENDIF

      nFin := hb_At( cComilla, cEtiqueta, nPos + 1 )
      IF nFin == 0
         EXIT
      ENDIF

      AAdd( aNodo[ 2 ], { cAtributo, OXML_Texto( SubStr( cEtiqueta, nPos + 1, nFin - nPos - 1 ) ) } )
      nPos := nFin + 1

   ENDDO

   RETURN aNodo

/*-----------------------------------------------------------------------------------------------*/
// Decodifica entidades XML y convierte de UTF-8 a la pagina de codigos de Windows.
STATIC FUNCTION OXML_Texto( cValor )
   LOCAL nIni, nFin, cEntidad, cCaracter

   nIni := At( "&", cValor )
   DO WHILE nIni > 0

      nFin := hb_At( ";", cValor, nIni + 1 )
      IF nFin == 0
         EXIT
      ENDIF

      cEntidad  := SubStr( cValor, nIni + 1, nFin - nIni - 1 )
      cCaracter := NIL

      DO CASE
      CASE cEntidad == "amp"
         cCaracter := "&"
      CASE cEntidad == "lt"
         cCaracter := "<"
      CASE cEntidad == "gt"
         cCaracter := ">"
      CASE cEntidad == "quot"
         cCaracter := '"'
      CASE cEntidad == "apos"
         cCaracter := "'"
      CASE Upper( Left( cEntidad, 2 ) ) == "#X"
         cCaracter := hb_UTF8Chr( hb_HexToNum( SubStr( cEntidad, 3 ) ) )
      CASE Left( cEntidad, 1 ) == "#"
         cCaracter := hb_UTF8Chr( Val( SubStr( cEntidad, 2 ) ) )
      ENDCASE

      IF cCaracter == NIL
         nIni := hb_At( "&", cValor, nIni + 1 )
      ELSE
         cValor := Left( cValor, nIni - 1 ) + cCaracter + SubStr( cValor, nFin + 1 )
         nIni := hb_At( "&", cValor, nIni + Len( cCaracter ) )
      ENDIF

   ENDDO

   RETURN hb_UTF8ToStr( cValor, "ESWIN" )

/*-----------------------------------------------------------------------------------------------*/
// Localiza un nodo por ruta "nodo/nodo/nodo" a partir del documento.
STATIC FUNCTION OXML_Buscar( aDocumento, cRuta )
   LOCAL aActual := aDocumento
   LOCAL aHijo, cParte, cNombre
   LOCAL lEncontrado
   LOCAL lAvanzo := .F.

   IF !HB_ISCHAR( cRuta )
      RETURN NIL
   ENDIF

   FOR EACH cParte IN hb_ATokens( cRuta, "/" )
      cNombre := Upper( AllTrim( cParte ) )
      IF Empty( cNombre )
         LOOP
      ENDIF
      lEncontrado := .F.
      FOR EACH aHijo IN aActual[ 3 ]
         IF Upper( aHijo[ 1 ] ) == cNombre
            aActual     := aHijo
            lEncontrado := .T.
            EXIT
         ENDIF
      NEXT
      IF !lEncontrado
         RETURN NIL
      ENDIF
      lAvanzo := .T.
   NEXT

   RETURN IIF( lAvanzo, aActual, NIL )

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION OXML_ValorAtributo( aNodo, cNombre )
   LOCAL aAtributo

   cNombre := Upper( AllTrim( cNombre ) )
   FOR EACH aAtributo IN aNodo[ 2 ]
      IF Upper( aAtributo[ 1 ] ) == cNombre
         RETURN aAtributo[ 2 ]
      ENDIF
   NEXT

   RETURN ""

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION OXML_NormalizarEspacios( cValor )

   cValor := StrTran( cValor, Chr( 13 ), " " )
   cValor := StrTran( cValor, Chr( 10 ), " " )
   cValor := AllTrim( StrTran( cValor, Chr( 9 ), " " ) )
   DO WHILE "  " $ cValor
      cValor := StrTran( cValor, "  ", " " )
   ENDDO

   RETURN cValor

/*===============================================================================================
   NAVEGACION POR NODOS (Mod_PDF_Basico.prg, ModXml2SQLPDF.prg)

      xml_node( hXML, cRuta )                  -> nodo, o NIL si no existe.
                                                  Con un documento, la ruta puede empezar en
                                                  "cfdi:Comprobante/..." o directamente en sus hijos
                                                  ("cfdi:Conceptos"), como en LibFacturista.
      xml_node_children_number( hNodo )        -> cuantos hijos tiene el nodo
      xml_node_by_index( hNodo, nIndice )      -> hijo numero nIndice (1, 2, 3...), o NIL
      xml_node_attribute( hNodo, cAtributo )   -> valor del atributo, o ""
===============================================================================================*/

FUNCTION xml_node( hXML, cRuta )
   LOCAL aNodo

   IF !cfdi_xml_valido( hXML )
      RETURN NIL
   ENDIF

   aNodo := OXML_Buscar( hXML, cRuta )

   // Ruta relativa al elemento raiz (cfdi:Comprobante)
   IF aNodo == NIL .AND. hXML[ 1 ] == "#document" .AND. Len( hXML[ 3 ] ) > 0
      aNodo := OXML_Buscar( hXML[ 3 ][ 1 ], cRuta )
   ENDIF

   RETURN aNodo

/*-----------------------------------------------------------------------------------------------*/
FUNCTION xml_node_children_number( hNodo )
   IF !cfdi_xml_valido( hNodo )
      RETURN 0
   ENDIF
   RETURN Len( hNodo[ 3 ] )

/*-----------------------------------------------------------------------------------------------*/
FUNCTION xml_node_by_index( hNodo, nIndice )
   IF !cfdi_xml_valido( hNodo ) .OR. !HB_ISNUMERIC( nIndice )
      RETURN NIL
   ENDIF
   IF nIndice < 1 .OR. nIndice > Len( hNodo[ 3 ] )
      RETURN NIL
   ENDIF
   RETURN hNodo[ 3 ][ nIndice ]

/*-----------------------------------------------------------------------------------------------*/
FUNCTION xml_node_attribute( hNodo, cAtributo )
   IF !cfdi_xml_valido( hNodo ) .OR. !HB_ISCHAR( cAtributo )
      RETURN ""
   ENDIF
   RETURN OXML_ValorAtributo( hNodo, cAtributo )

/*===============================================================================================
   CONSTRUCCION Y TIMBRADO (BrwFacturasBudget.prg, BrwFacturasHonorarios.prg)

   Mismas llamadas que LibFacturista, pero el timbrado se hace con SW Sapiens, igual que
   SW_Sapiens_Cfdi40() en Mod_Cfdi40.prg:

      cfdi_crear()                                   -> documento nuevo (OXML_Crear)
      xml_node_create( hBase, cRuta, cAtrib, cTexto) -> crea un nodo (OXML_Nodo)
      cfdi_xml_guardar( hXML, cArchivo, nOpciones )  -> graba el XML (OXML_Guardar)
      cfdi_sellar_pkcs8( hXML, cKey, cPass, cCer, cArchivoSalida, nOpciones )
            -> graba el XML listo para SW. SW Sapiens lo sella con el CSD que la empresa tiene
               cargado en su cuenta, por eso aqui no se usa la llave. Devuelve 1 si se grabo.
      cfdi_timbrar( hXML, cArchivoSellado, cArchivoXML, xNoUsado, cParametros )
            -> envia el XML a SW Sapiens (Issue), graba el CFDI timbrado en cArchivoXML y deja
               hXML con el contenido timbrado. Devuelve .T. / .F.
               Usa cat_empresas.proveedor_pac (sw-sapiens@produccion o @pruebas) y sw_token.
      cfdi_error( hXML )                             -> texto del ultimo error
===============================================================================================*/

FUNCTION cfdi_crear()
   s_cErrorCFDI := ""
   RETURN OXML_Crear()

/*-----------------------------------------------------------------------------------------------*/
FUNCTION xml_node_create( hBase, cRuta, cAtributos, cTexto )
   RETURN OXML_Nodo( hBase, cRuta, cAtributos, cTexto )

/*-----------------------------------------------------------------------------------------------*/
FUNCTION cfdi_xml_guardar( hXML, cArchivo, nOpciones )
   IF !OXML_Guardar( hXML, cArchivo, nOpciones )
      s_cErrorCFDI := "No fue posible grabar el XML: " + IIF( HB_ISCHAR( cArchivo ), cArchivo, "" )
      RETURN .F.
   ENDIF
   RETURN .T.

/*-----------------------------------------------------------------------------------------------*/
FUNCTION cfdi_sellar_pkcs8( hXML, cArchivoKey, cPassword, cArchivoCer, cArchivoSalida, nOpciones )

   HB_SYMBOL_UNUSED( cArchivoKey )
   HB_SYMBOL_UNUSED( cPassword )
   HB_SYMBOL_UNUSED( cArchivoCer )

   s_cErrorCFDI := ""

   IF !OXML_Guardar( hXML, cArchivoSalida, nOpciones )
      s_cErrorCFDI := "No fue posible grabar el XML para timbrar: " + ;
                      IIF( HB_ISCHAR( cArchivoSalida ), cArchivoSalida, "" )
      RETURN 0
   ENDIF

   RETURN 1

/*-----------------------------------------------------------------------------------------------*/
FUNCTION cfdi_timbrar( hXML, cArchivoSellado, cArchivoXML, xNoUsado, cParametros )
   LOCAL aEmpresa, aTimbrado
   LOCAL cRFC, cPAC, cAmbiente, cToken, cXml, cResponse, cDetalle
   LOCAL nPos, lPruebas, oClient

   HB_SYMBOL_UNUSED( xNoUsado )
   HB_SYMBOL_UNUSED( cParametros )

   s_cErrorCFDI := ""

   IF !HB_ISCHAR( cArchivoSellado ) .OR. !hb_FileExists( cArchivoSellado )
      s_cErrorCFDI := "No existe el XML a timbrar: " + IIF( HB_ISCHAR( cArchivoSellado ), cArchivoSellado, "" )
      RETURN .F.
   ENDIF

   // Datos de timbrado de la empresa
   aEmpresa := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                  "SELECT nif, proveedor_pac, sw_token FROM cat_empresas WHERE id_empresa=?", ;
                  AppData:cIDCompany ) )

   IF !HB_ISARRAY( aEmpresa ) .OR. Len( aEmpresa ) != 1
      s_cErrorCFDI := "No se encontraron los datos de timbrado de la empresa " + AppData:cIDCompany + "."
      RETURN .F.
   ENDIF

   cRFC   := OXML_Cadena( HB_HGetDef( aEmpresa[ 1 ], "nif", "" ) )
   cPAC   := OXML_Cadena( HB_HGetDef( aEmpresa[ 1 ], "proveedor_pac", "" ) )
   cToken := OXML_Cadena( HB_HGetDef( aEmpresa[ 1 ], "sw_token", "" ) )

   nPos      := At( "@", cPAC )
   cAmbiente := IIF( nPos > 0, SubStr( cPAC, nPos + 1 ), "" )
   cPAC      := IIF( nPos > 0, Left( cPAC, nPos - 1 ), cPAC )

   IF !( cPAC == "sw-sapiens" )
      s_cErrorCFDI := "El proveedor de timbrado configurado es '" + cPAC + "'." + CRLF + ;
                      "Configure en la empresa el proveedor PAC como:" + CRLF + ;
                      "   sw-sapiens@produccion   o   sw-sapiens@pruebas"
      RETURN .F.
   ENDIF

   IF Empty( cToken )
      s_cErrorCFDI := "La empresa no tiene configurado el token de SW Sapiens (cat_empresas.sw_token)."
      RETURN .F.
   ENDIF

   lPruebas := !( cAmbiente == "produccion" )

   cXml := hb_MemoRead( cArchivoSellado )

   oClient := swsapien_New( "", "", cRFC, lPruebas, .F. )
   oClient:cToken     := cToken
   oClient:lSslVerify := .T.
   oClient:lDebug     := .F.

   cResponse := oClient:Issue( cXml )

   IF !HB_ISCHAR( cResponse ) .OR. ;
      At( "<cfdi:Comprobante", cResponse ) == 0 .OR. ;
      At( "TimbreFiscalDigital", cResponse ) == 0

      cDetalle := OXML_Cadena( oClient:cLastErrorMsg )
      IF Empty( cDetalle )
         cDetalle := OXML_Cadena( oClient:cLastResponse )
      ENDIF
      s_cErrorCFDI := "SW Sapiens no entrego el CFDI timbrado." + CRLF + cDetalle
      oClient:Destroy()
      RETURN .F.
   ENDIF

   oClient:Destroy()
   oClient := NIL

   // Conservar los bytes del XML tal como los entrega SW, sin EOF DOS
   DO WHILE Len( cResponse ) > 0 .AND. Right( cResponse, 1 ) == Chr( 26 )
      cResponse := Left( cResponse, Len( cResponse ) - 1 )
   ENDDO

   IF !OXML_EscribirBinario( cArchivoXML, cResponse )
      s_cErrorCFDI := "SW timbro el CFDI, pero no se pudo grabar el XML en:" + CRLF + ;
                      IIF( HB_ISCHAR( cArchivoXML ), cArchivoXML, "" ) + CRLF + ;
                      "NO vuelva a timbrar esta factura."
      RETURN .F.
   ENDIF

   // hXML queda con el CFDI timbrado (para cfdi_cadena_original_sat( hXML ))
   aTimbrado := OXML_Parsear( cResponse )
   IF HB_ISARRAY( hXML ) .AND. Len( hXML ) == 4 .AND. HB_ISARRAY( aTimbrado )
      hXML[ 3 ] := aTimbrado[ 3 ]
   ENDIF

   RETURN .T.

/*-----------------------------------------------------------------------------------------------*/
FUNCTION cfdi_error( hXML )
   HB_SYMBOL_UNUSED( hXML )
   RETURN s_cErrorCFDI

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION OXML_Cadena( xValor )
   IF HB_ISCHAR( xValor )
      RETURN AllTrim( xValor )
   ENDIF
   RETURN ""

/*===============================================================================================
   REGLA UNICA DE PAC (timbrar, cancelar y consultar estado)

   cat_empresas.proveedor_pac = "usuario@ambiente"
      usuario "sw-sapiens"           -> SW Sapiens
      cualquier otro usuario         -> VirtualXML (OreganoSoft-PAC, cahs, ...)
      ambiente "produccion"          -> produccion; cualquier otro (test, pruebas) -> pruebas

   Sin parametro se lee proveedor_pac de la empresa activa (AppData:cIDCompany).
===============================================================================================*/

FUNCTION EsPacSW( cProveedorPac )
   RETURN Lower( PacUsuario( cProveedorPac ) ) == "sw-sapiens"

/*-----------------------------------------------------------------------------------------------*/
// Texto antes de la @ (usuario del PAC), sin espacios.
FUNCTION PacUsuario( cProveedorPac )
   LOCAL cPAC := PacProveedor( cProveedorPac )
   LOCAL nPos := At( "@", cPAC )
   RETURN AllTrim( IIF( nPos > 0, Left( cPAC, nPos - 1 ), cPAC ) )

/*-----------------------------------------------------------------------------------------------*/
// Texto despues de la @ (produccion, test, pruebas...), en minusculas.
FUNCTION PacAmbiente( cProveedorPac )
   LOCAL cPAC := PacProveedor( cProveedorPac )
   LOCAL nPos := At( "@", cPAC )
   RETURN Lower( AllTrim( IIF( nPos > 0, SubStr( cPAC, nPos + 1 ), "" ) ) )

/*-----------------------------------------------------------------------------------------------*/
// .T. salvo que el ambiente sea exactamente "produccion": un error de captura nunca
// timbra ni cancela en produccion.
FUNCTION PacEsPruebas( cProveedorPac )
   RETURN !( PacAmbiente( cProveedorPac ) == "produccion" )

/*-----------------------------------------------------------------------------------------------*/
STATIC FUNCTION PacProveedor( cProveedorPac )
   LOCAL xValor

   IF HB_ISCHAR( cProveedorPac )
      RETURN AllTrim( cProveedorPac )
   ENDIF
   xValor := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                "SELECT proveedor_pac FROM cat_empresas WHERE id_empresa=?", AppData:cIDCompany ) )

   RETURN IIF( HB_ISCHAR( xValor ), AllTrim( xValor ), "" )

/*-----------------------------------------------------------------------------------------------*/
// RFC fiscal del emisor de la empresa activa, en este orden:
//   a) el del certificado CSD (cat_empresas.file_cer, subject del .cer);
//   b) si no se puede leer, cat_empresas.nif.
// Si a) y nif no coinciden avisa UNA vez por empresa en la sesion
// (configuracion inconsistente) y usa el del certificado.
// Para un CFDI ya timbrado (consulta, cancelacion, QR) se usa el RFC emisor
// de su XML, no esta funcion.
FUNCTION RfcEmisorFiscal( lAvisar )
   STATIC s_aAvisadas := {}
   LOCAL aEmp, cNif := "", cCer := "", cRfcCer := ""

   lAvisar := !( lAvisar == .F. )

   aEmp := AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT nif, file_cer FROM cat_empresas WHERE id_empresa=? LIMIT 1", AppData:cIDCompany ) )
   IF HB_ISARRAY( aEmp ) .AND. Len( aEmp ) > 0
      cNif := Upper( AllTrim( hb_ValToStr( hb_HGetDef( aEmp[ 1 ], "nif", "" ) ) ) )
      cCer := AllTrim( hb_ValToStr( hb_HGetDef( aEmp[ 1 ], "file_cer", "" ) ) )
   ENDIF

   cRfcCer := RfcDelCertificado( cCer )
   IF Empty( cRfcCer )
      RETURN cNif
   ENDIF

   IF !Empty( cNif ) .AND. !( cNif == cRfcCer ) .AND. lAvisar .AND. ;
      AScan( s_aAvisadas, {| c | c == AppData:cIDCompany } ) == 0
      AAdd( s_aAvisadas, AppData:cIDCompany )
      MsgInfo( "Configuración inconsistente de la empresa:" + CRLF + CRLF + ;
               "RFC del certificado (CSD): " + cRfcCer + CRLF + ;
               "RFC capturado en la empresa: " + cNif + CRLF + CRLF + ;
               "Se usará el RFC del certificado. Revise los datos de la empresa.", ;
               "RFC del emisor" )
   ENDIF
   RETURN cRfcCer

/*-----------------------------------------------------------------------------------------------*/
// RFC del subject de un certificado .cer (DER) del SAT: atributo
// x500UniqueIdentifier (OID 2.5.4.45 = 06 03 55 04 2D), valor "RFC / CURP" o
// "RFC / RFC representante". El emisor del SAT tambien lo trae, pero va antes
// (issuer); el del subject es el ultimo. "" si no se puede leer.
FUNCTION RfcDelCertificado( cArchivo )
   LOCAL cDer, cOid := Chr( 6 ) + Chr( 3 ) + Chr( 85 ) + Chr( 4 ) + Chr( 45 )
   LOCAL nPos, nLen, nIni, cValor

   IF !HB_ISCHAR( cArchivo ) .OR. Empty( cArchivo ) .OR. !hb_FileExists( cArchivo )
      RETURN ""
   ENDIF
   cDer := hb_MemoRead( cArchivo )
   nPos := RAt( cOid, cDer )
   IF nPos == 0
      RETURN ""
   ENDIF
   nIni := nPos + Len( cOid ) + 1          // salta la etiqueta del texto (0x13, 0x0C...)
   nLen := Asc( SubStr( cDer, nIni, 1 ) )
   nIni++
   IF nLen == 0x81                         // largo en forma larga de un byte
      nLen := Asc( SubStr( cDer, nIni, 1 ) )
      nIni++
   ELSEIF nLen > 0x81
      RETURN ""
   ENDIF
   cValor := SubStr( cDer, nIni, nLen )
   IF "/" $ cValor
      cValor := Left( cValor, At( "/", cValor ) - 1 )
   ENDIF
   cValor := Upper( AllTrim( cValor ) )
   IF Len( cValor ) < 12 .OR. Len( cValor ) > 13
      RETURN ""
   ENDIF
   RETURN cValor

/*-----------------------------------------------------------------------------------------------*/
// PAC con el que se timbra y su ambiente, para que el usuario lo vea:
//   "SW Sapiens (producción)", "VirtualXML (pruebas)"...
// Sin cProveedorPac se lee el de la empresa activa.
FUNCTION PacTextoTimbrado( cProveedorPac )
   LOCAL lSW := EsPacSW( cProveedorPac )
   RETURN IIF( lSW, "SW Sapiens", "VirtualXML" ) + ;
          IIF( PacTimbraEnPruebas( cProveedorPac, lSW ), " (pruebas)", " (producción)" )

// Mismo criterio que usa cada PAC al timbrar: SW -> PacEsPruebas (todo lo que no
// sea "produccion"); VirtualXML -> AmbienteVirtualXML (solo pruebas/demo/test).
FUNCTION PacTimbraEnPruebas( cProveedorPac, lSW )
   IF lSW
      RETURN PacEsPruebas( cProveedorPac )
   ENDIF
   RETURN AmbienteVirtualXML( PacAmbiente( cProveedorPac ) ) == "demo"

// Etiqueta "PAC: ..." (oLB_PAC del .xfm de cada pantalla de facturas y del menu
// principal): azul marino en produccion, naranja en pruebas.
FUNCTION PacMostrarEtiqueta( oLbl )
   LOCAL lPruebas, cPAC

   IF oLbl == NIL
      RETURN NIL
   ENDIF
   cPAC     := PacProveedor()      // una sola lectura de cat_empresas (antes 4)
   lPruebas := PacTimbraEnPruebas( cPAC, EsPacSW( cPAC ) )
   oLbl:nClrText := IIF( lPruebas, RGB( 204, 102, 0 ), clNavy )
   oLbl:cText    := "PAC: " + PacTextoTimbrado( cPAC )
   RETURN oLbl

/*-----------------------------------------------------------------------------------------------*/
// Timbra el CFDI del formulario con el PAC de cat_empresas.proveedor_pac (regla unica
// para SIA, Rozep, OG y SOS):
//   sw-sapiens@...  -> SW Sapiens; pruebas salvo que el ambiente sea "produccion".
//   otro usuario    -> VirtualXML con la rutina del formulario (bVirtualXML).
FUNCTION TimbrarConPAC( oForm, bVirtualXML )
   LOCAL cPAC := AllTrim( hb_ValToStr( oForm:oSQLEmpresas:proveedor_pac ) )

   IF EsPacSW( cPAC )
      // SW no usa cErrorTimbrar: limpiarlo para no arrastrar el error de un intento anterior.
      AppData:cErrorTimbrar := NIL
      RETURN SW_Sapiens_Cfdi40( oForm, PacEsPruebas( cPAC ) )
   ENDIF
   RETURN Eval( bVirtualXML )

/*-----------------------------------------------------------------------------------------------*/
// Timbrado sin la ventana de resultado (timbrar varias facturas a la vez: el formulario
// muestra un resumen al final). Sin parametro solo consulta; con parametro lo cambia.
// Devuelve el valor anterior.
FUNCTION TimbrarSilencioso( lNuevo )
   LOCAL lAnterior := s_lTimbrarSilencioso

   IF HB_ISLOGICAL( lNuevo )
      s_lTimbrarSilencioso := lNuevo
   ENDIF
   RETURN lAnterior

/*-----------------------------------------------------------------------------------------------*/
// Timbrado desatendido: "Timbrar y apagar" de OG (timbrar varias en silencio con AppData:lApagarPC).
// Ningun mensaje debe esperar Aceptar: se anota en OG_TIMBRAR_VARIAS.log y se sigue (2026-12-22).
FUNCTION TimbrarDesatendido()
   LOCAL lApagar := .F.

   IF ! s_lTimbrarSilencioso
      RETURN .F.
   ENDIF
   TRY
      lApagar := ( AppData:lApagarPC == .T. )
   CATCH
      lApagar := .F.
   END TRY
   RETURN lApagar

/*-----------------------------------------------------------------------------------------------*/
// Anota en OG_TIMBRAR_VARIAS.log un mensaje que no se mostro (timbrado desatendido).
FUNCTION LogDesatendido( cTitulo, xTexto )
   LOCAL cArch := hb_DirBase() + "OG_TIMBRAR_VARIAS.log", nH, cTexto

   cTexto := OXML_DesatTexto( xTexto )
   cTexto := StrTran( StrTran( cTexto, Chr( 13 ) + Chr( 10 ), " | " ), Chr( 10 ), " | " )
   nH := IIF( File( cArch ), FOpen( cArch, FO_READWRITE ), FCreate( cArch ) )
   IF nH != F_ERROR
      FSeek( nH, 0, FS_END )
      FWrite( nH, DToC( Date() ) + " " + Time() + "  Mensaje sin mostrar (desatendido): [" + ;
                  AllTrim( hb_ValToStr( cTitulo ) ) + "] " + AllTrim( cTexto ) + Chr( 13 ) + Chr( 10 ) )
      FClose( nH )
   ENDIF
   RETURN NIL

STATIC FUNCTION OXML_DesatTexto( x )
   LOCAL cTexto := ""

   IF HB_ISARRAY( x )
      AEval( x, {| e | cTexto += OXML_DesatTexto( e ) + " " } )
      RETURN AllTrim( cTexto )
   ENDIF
   IF x == NIL
      RETURN ""
   ENDIF
   RETURN hb_ValToStr( x )

/*-----------------------------------------------------------------------------------------------*/
// DesatendidoIniciar() / DesatendidoTerminar(): mientras dura el timbrado desatendido, cada 2 s
// busca los mensajes de Windows (MsgStop, MsgInfo, MsgYesNo: ventanas "#32770") de este programa,
// los anota en el log y los cierra con No / Cancelar / Aceptar (en una pregunta gana el No).
#pragma BEGINDUMP
#include <windows.h>
#include <stdio.h>
#include <string.h>
#include "hbapi.h"

static UINT_PTR s_idDesatendido = 0;

static void DesatLog( HWND hDlg )
{
   char szArch[ MAX_PATH + 40 ], szTit[ 256 ], szTxt[ 2048 ];
   char * p;
   FILE * f;
   SYSTEMTIME st;

   GetModuleFileNameA( NULL, szArch, MAX_PATH );
   p = strrchr( szArch, '\\' );
   if( p )
      *( p + 1 ) = 0;
   strcat( szArch, "OG_TIMBRAR_VARIAS.log" );
   szTit[ 0 ] = 0;
   szTxt[ 0 ] = 0;
   GetWindowTextA( hDlg, szTit, sizeof( szTit ) );
   GetDlgItemTextA( hDlg, 0xFFFF, szTxt, sizeof( szTxt ) );
   for( p = szTxt; *p; p++ )
      if( *p == '\r' || *p == '\n' )
         *p = ' ';
   f = fopen( szArch, "ab" );
   if( f )
   {
      GetLocalTime( &st );
      fprintf( f, "%02d/%02d/%04d %02d:%02d:%02d  Mensaje cerrado solo (desatendido): [%s] %s\r\n",
               st.wDay, st.wMonth, st.wYear, st.wHour, st.wMinute, st.wSecond, szTit, szTxt );
      fclose( f );
   }
}

static BOOL CALLBACK DesatEnum( HWND hWnd, LPARAM lParam )
{
   char szClase[ 32 ];
   int nId;

   ( void ) lParam;
   if( IsWindowVisible( hWnd ) && GetClassNameA( hWnd, szClase, sizeof( szClase ) ) &&
       strcmp( szClase, "#32770" ) == 0 )
   {
      if( GetDlgItem( hWnd, IDNO ) )
         nId = IDNO;
      else if( GetDlgItem( hWnd, IDCANCEL ) )
         nId = IDCANCEL;
      else
         nId = IDOK;
      DesatLog( hWnd );
      PostMessage( hWnd, WM_COMMAND, MAKEWPARAM( nId, BN_CLICKED ), ( LPARAM ) GetDlgItem( hWnd, nId ) );
   }
   return TRUE;
}

static VOID CALLBACK DesatTimer( HWND hWnd, UINT uMsg, UINT_PTR idEvent, DWORD dwTime )
{
   ( void ) hWnd; ( void ) uMsg; ( void ) idEvent; ( void ) dwTime;
   EnumThreadWindows( GetCurrentThreadId(), DesatEnum, 0 );
}

HB_FUNC( DESATENDIDOINICIAR )
{
   if( ! s_idDesatendido )
      s_idDesatendido = SetTimer( NULL, 0, 2000, DesatTimer );
}

HB_FUNC( DESATENDIDOTERMINAR )
{
   if( s_idDesatendido )
   {
      KillTimer( NULL, s_idDesatendido );
      s_idDesatendido = 0;
   }
}
#pragma ENDDUMP
