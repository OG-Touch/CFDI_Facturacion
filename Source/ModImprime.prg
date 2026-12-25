/*
 * Proyecto: CFDI
 * Fichero: ModImprime.prg
 * DescripciÃ³n:
 * Autor:
 * Fecha: 09/06/2015
 */

#include "hbmxml.ch"
#include "hbclass.ch"
#include "harupdf.ch"
#include "tutilpdf.ch"
#include "Xailer.ch"

// Columnas del detalle de la factura CFDI (Rows_Factura), en cm. Los numeros
// se imprimen en Courier-Bold 7: cada caracter mide 0.148 cm, "999,999.99" 1.48.
#define FAC_DES_I   5.00   // Descripcion
#define FAC_DES_F  10.10
#define FAC_CAN_I  10.15   // Cantidad
#define FAC_CAN_F  11.30
#define FAC_VU_I   11.35   // Valor unitario
#define FAC_VU_F   12.95
#define FAC_IMP_I  13.00   // Importe
#define FAC_IMP_F  14.50
#define FAC_DSC_I  14.55   // Descuento
#define FAC_DSC_F  15.90
#define FAC_SUB_I  15.95   // SubTotal (base del IVA)
#define FAC_SUB_F  17.45
#define FAC_IVA_I  17.50   // Importe IVA
#define FAC_IVA_F  19.00
#define FAC_TOT_I  19.05   // Total
#define FAC_TOT_F  21.10
#define FAC_LIM_HOJA 26.30  // Hojas intermedias: los conceptos llegan hasta aqui

STATIC b_mxml_error := .F.
STATIC s_mxml_error := ''

/*********************************************************************
GENERA PDF
*********************************************************************/
CLASS TFacturaPDF FROM TImprimePDF

    DATA nEndBody INIT 23   // Limite donde tiene que llegar las lineas de la factura
    DATA cFilePDF,cFileXML,cFileQR,cFileBMP,cPathPDF,lExisteXML,cNotasObs,cFolioTicket
    DATA hCFD,hXML,hRaiz,cFolioFactura,cNombreComercial,lCancelada,cEsComplemento
    DATA oSQLEmpresas,oSQLFacturas,oSQLDetalle,nCFDI_Propina,hHash,nISR_Ret,nIVA_Ret
    DATA cPdf2Zip,nSumatoria,nTotalIVA,nTotalFactura,nTotalDesctos

    DATA lExisteVendedor INIT .F.
    DATA lColumnasCFDI   INIT .F.   // .T.: titulos de columnas de Rows_Factura
    DATA nHoja           INIT 0     // Hoja actual (Rows_Factura)
    DATA nHojas          INIT 0     // Total de hojas; 0 = no imprimir "Hoja X de Y"
    DATA lSinXML         INIT .F.   // Timbrada sin XML: se imprime desde la BD
    DATA lVistaPrevia    INIT .F.   // Sin timbrar: VISTA PREVIA, sin QR (sin validez fiscal)
    DATA lMantenerAviso  INIT .F.   // .T.: el Wait_On sigue hasta que lo cierre quien llama
    DATA cPdf2Zip INIT .F.

    METHOD Create( ) INLINE Self
    METHOD New( cFile )

    METHOD XmlExists()
    METHOD LoadXmlData()
    METHOD LoadSQLData()
    METHOD InitHASH()
    METHOD ReseteaLinea()
    METHOD ImprimeFactura()

    METHOD Head_Factura()
    METHOD Body_Factura()
    METHOD Foot_Factura()
    METHOD Foot_Budget()
    METHOD Foot_ComplePagos()
    METHOD Head_Arrendamiento()
    METHOD Head_Pagos()
    METHOD Foot_Arrendamiento()

    METHOD Head_Factura_Bonito()
    METHOD Head_Pagos_Bonito( lContinua )

    METHOD Rows_Factura()
    METHOD Rows_Detalle()
    METHOD Rows_DetalleBudget()
    METHOD Rows_Pagos()
    METHOD Rows_Arrendamiento()

ENDCLASS

*********************************************************************
METHOD New(cFileXML,cPathPDF,nTotPropina) CLASS TFacturaPDF
  LOCAL cPath,cName,cExt,cDrive,cSQLQuery,cTableName,oSQLVendedor

  cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"

  ::nCFDI_Propina:= 0
  ::cFileXML:= cFileXML

  hb_FNameSplit( RTrim(::cFileXML), @cPath, @cName, @cExt, @cDrive )

  IF nTotPropina!=NIL
     ::nCFDI_Propina:= nTotPropina
  ENDIF
  IF cPathPDF=NIL
     ::cPathPDF:= cPath
  ELSE
     ::cPathPDF:= cPathPDF
  ENDIF

  ::lCancelada:= .F.
  ::cEsComplemento:= "NO"

  ::cFilePDF:= ::cPathPDF + cName + ".PDF"

  ::cFileQR:= cPath + cName + ".BMP"
  ::oSQLEmpresas:= AppData:oMySQLMain:Query(cSQLQuery)
  ::oSQLEmpresas:nCursorLocation:= adUseClient
  ::oSQLEmpresas:nCursorType:= adOpenDynamic
  ::oSQLEmpresas:nLockType:= adLockOptimistic
  ::oSQLEmpresas:Open()
  ::cNombreComercial:= AllTrim(::oSQLEmpresas:NOMBRE_COMERCIAL)

  cSQLQuery:= "SELECT table_name from INFORMATION_SCHEMA.TABLES WHERE "+;
              "TABLE_SCHEMA='" + AppData:oMySQLMain:cDataBase + "' AND "+;
              "TABLE_NAME='cat_empleados'"

  oSQLVendedor:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLVendedor:nCursorLocation:= adUseClient
  oSQLVendedor:nCursorType:= adOpenDynamic
  oSQLVendedor:nLockType:= adLockOptimistic
  oSQLVendedor:Open()

  IF oSQLVendedor:RecCount() > 0
     ::lExisteVendedor:= .T.
  ENDIF

  ::super:New( ::cFilePDF )

RETURN Self

*********************************************************************
METHOD ImprimeFactura() CLASS TFacturaPDF
*********************************************************************

  IIF( ::lMantenerAviso, NIL, Wait_Off() )

  ::lExisteXML:= ::XmlExists()

  HB_CDPSELECT( "UTF8EX" )

  IF ::lExisteXML
     ::LoadXmlData()
  ELSE
     ::LoadSQLData()
  ENDIF
  // Sin XML y sin UUID = documento sin timbrar: se imprime como vista previa.
  ::lVistaPrevia:= !::lExisteXML .AND. !::lSinXML .AND. OG_Fac_SinTimbrar( Self )
  // La factura (con XML o desde la BD) usa Rows_Factura y las columnas nuevas;
  // Budget, Honorarios e ISR-OG siguen con los titulos de antes.
  ::lColumnasCFDI:= ( ::cEsComplemento=="NO" )

  IF ::cEsComplemento=="BUDGET" .OR. ;
     ::cEsComplemento=="HONORARIOS" .OR. ;
     ::cEsComplemento=="ISR-OG"
     // ::Head_Arrendamiento()
     ::Head_Factura_bonito()
  ELSE
     IF ::cEsComplemento=="SI"
        // ::Head_Pagos()
        ::Head_Pagos_bonito()
     ELSE
        ::Head_Factura_Bonito()
     ENDIF
  ENDIF

  ::Body_Factura()

  IF ::cEsComplemento=="NO"
     ::Foot_Factura()
  ELSEIF ::cEsComplemento=="BUDGET" .OR. ;
         ::cEsComplemento=="HONORARIOS" .OR. ;
         ::cEsComplemento=="ISR-OG"
     IF ::lExisteXML
        ::Foot_Arrendamiento()
     ELSE
        ::Foot_Budget()
     ENDIF
  ELSE
     ::Foot_ComplePagos()
  ENDIF
  IF ::lCancelada
     ::CMSAY( 15.00, 6, "C A N C E L A D O", ::aFonts[2], 40, (128/255), (128/255), (128/255), 45 )
  ENDIF

  HB_CDPSELECT("ES850")

RETURN .T.

*********************************************************************
METHOD Body_Factura() CLASS TFacturaPDF
*********************************************************************
  LOCAL hNode, hIndex, nLenDetalle

  ::nLinea:= 6.45

  IF ::cEsComplemento=="NO"
     // Con XML o desde la BD: la misma rutina de conceptos.
     ::Rows_Factura()
  ELSEIF ::cEsComplemento=="BUDGET" .OR. ;
         ::cEsComplemento=="ISR-OG" .OR. ;
         ::cEsComplemento=="HONORARIOS"
     IF ::lExisteXML
        ::Rows_Arrendamiento()
     ELSE
        ::Rows_DetalleBudget()
     ENDIF
  ELSE
     // Con XML o desde la BD: la misma rutina del complemento.
     ::Rows_Pagos()
  ENDIF

RETURN Nil

*******************************************************************************
// Lineas de Albaran Cliente
*******************************************************************************
METHOD Rows_Factura() CLASS TFacturaPDF
  LOCAL nn, nLinea, nLineBegin, lPijama, nL
  LOCAL cID_NombreSAT, cNombreUnidad, aNombresSAT
  LOCAL aTraslados, aConceptos, hC
  LOCAL aRelacionados, nAltRel, aHoja, nHojas, lHojaExtra, nLimFin
  LOCAL nLinea0, nUlt, nCol, nDes, cClave, nTam, nAncho

  IF ::hCFD["cfdi_rfc_empresa"]=="MOEL950228RS9" .OR. ::hCFD["cfdi_rfc_empresa"]=="MOEC900220Q87"
     nLineBegin:= 6.28
  ELSE
     nLineBegin:= 6.10
  ENDIF
  ::nLinea:= nLineBegin
  nLinea:= ::nLinea

  ::nSumatoria   := 0
  ::nTotalIVA    := 0
  ::nTotalFactura:= 0
  ::nTotalDesctos:= 0

  // 1a pasada: los conceptos del XML o de la BD llegan en la misma estructura
  // (textos como en el XML); aqui se completan y se mide el alto de cada renglon.
  // Lineas: descripcion, luego catalogo SAT; la ultima lleva el impuesto.
  IF ::lExisteXML
     aConceptos:= OG_Fac_ConceptosXML( Self )
  ELSE
     aConceptos:= OG_Fac_ConceptosBD( Self )
  ENDIF
  IF aConceptos == NIL
     RETURN .F.
  ENDIF
  // Nombres de unidad y de producto SAT de toda la factura en 2 consultas (antes
  // eran 2 por renglon: con la base en un VPS cada consulta cuesta ~0.15 s).
  aNombresSAT:= OG_Fac_NombresSAT( aConceptos, ::hCFD["cfdi_rfc_cliente"] == "XAXX010101000" )
  FOR EACH hC IN aConceptos
      ::nSumatoria   += Val( hC["cantxml"] ) * Val( hC["precioxml"] )
      ::nTotalFactura+= hC["importe"]
      ::nTotalDesctos+= hC["descuento"]
      aTraslados:= hC["traslados"]
      IF !Empty(aTraslados[5])
         ::nTotalIVA+= Val(aTraslados[5])
      ENDIF

      cNombreUnidad:= HB_HGetDef( aNombresSAT[1], AllTrim( hb_ValToStr( hC["unidadsat"] ) ), NIL )
      hC["nombreunidad"]:= IIF( HB_ISCHAR( cNombreUnidad ), cNombreUnidad, "" )

      IF ::hCFD["cfdi_rfc_cliente"]!="XAXX010101000"
         cID_NombreSAT:= HB_HGetDef( aNombresSAT[2], AllTrim( hb_ValToStr( hC["clavesat"] ) ), NIL )
      ELSE
         cID_NombreSAT:= "Venta"
      ENDIF
      hC["nombresat"]:= cID_NombreSAT
      // Catalogo SAT partido al ancho de la columna; la clave generica 01010101 no lo lleva.
      hC["catalogo"]:= {}
      IF HB_ISCHAR( cID_NombreSAT ) .AND. !Empty( cID_NombreSAT ) .AND. AllTrim( hC["clavesat"] ) != "01010101"
         hC["catalogo"]:= OG_Fac_Partir( Self, AllTrim( cID_NombreSAT ), FAC_DES_F - FAC_DES_I, 2, 7 )
      ENDIF

      // Descripcion partida por el ancho real de la columna (todas las empresas).
      hC["lineas"]:= OG_Fac_Partir( Self, AllTrim( hC["descrip"] ), FAC_DES_F - FAC_DES_I, 2, 7 )
      // Alto: lineas de descripcion + lineas del catalogo (minimo una, la del impuesto).
      hC["alto"]  := 0.25 * ( Len( hC["lineas"] ) + Max( Len( hC["catalogo"] ), 1 ) - 1 ) + 0.35
  NEXT

  // Documentos relacionados: se leen antes para reservar su alto en la ultima hoja.
  IF ::lExisteXML
     aRelacionados:= OG_Fac_Relacionados( hb_memoRead( ::cFileXML ) )
  ELSE
     aRelacionados:= OG_Fac_RelacionadosBD( Self )
  ENDIF
  // Folio, fecha y total de cada UUID; mismo bloque que el REP.
  aRelacionados:= OG_Rel_Completar( Self, aRelacionados )
  nAltRel:= OG_Rel_Alto( aRelacionados )

  // Hoja de cada concepto. Las hojas intermedias llegan hasta FAC_LIM_HOJA;
  // la ultima solo hasta los totales (a media hoja en OG/OT, igual que Foot_Factura).
  nLimFin:= OG_Fac_LimiteFinal( Self )
  nHojas := 1
  lHojaExtra:= .F.
  aHoja:= OG_Fac_Paginar( aConceptos, nAltRel, nLineBegin, nLimFin, @nHojas, @lHojaExtra )

  // 2a pasada: dibujar.
  ::nHojas:= nHojas
  ::nHoja := 1
  ::nLinea:= nLineBegin
  ::Head_Factura_bonito()
  nLinea:= ::nLinea
  lPijama:= .F.
  FOR nn:= 1 TO Len( aConceptos )
      IF aHoja[ nn ] > ::nHoja
         OG_Fac_Continua( Self, nLinea, aHoja[ nn ] )
         ::AddPage() // Nueva Pagina
         ::nHoja:= aHoja[ nn ]
         ::nLinea:= nLineBegin
         ::Head_Factura_bonito()
         nLinea:= ::nLinea
         lPijama:= .F.
      ENDIF
      hC:= aConceptos[ nn ]
      aTraslados:= hC["traslados"]

      // Franja del alto completo del concepto.
      IF lPijama
         UTILPDF ::oUtil BOX nLinea-0.25,0.5 TO nLinea-0.28+hC["alto"], 21.2 FILLRGB (235/255),(235/255),(235/255)
      ENDIF
      lPijama:= !lPijama

      UTILPDF ::oUtil nLinea, 0.60 SAY hC["clavesat"] FONT ::aFonts[2] SIZE 6
      // No. identificacion: si no cabe antes de la clave de unidad, letra 5 y luego se recorta.
      cClave:= hC["clave"]
      nTam:= 6
      IF ::hCFD["cfdi_rfc_empresa"]=="ZEFA550613D51" .OR. ;
         ::hCFD["cfdi_rfc_empresa"]=="ZEQK7811074PA" .OR. ;
         ::hCFD["cfdi_rfc_empresa"]=="QURR600110TN6"
         nAncho:= 3.40 - 1.75 - 0.08
      ELSEIF hC["nombresat"]=="Venta"
         nAncho:= 3.85 - 1.75 - 0.08
      ELSE
         nAncho:= 3.75 - 1.75 - 0.08
      ENDIF
      IF OG_Fac_Ancho( Self, cClave, 2, nTam ) > nAncho
         nTam:= 5
         DO WHILE Len( cClave ) > 1 .AND. OG_Fac_Ancho( Self, cClave, 2, nTam ) > nAncho
            cClave:= Left( cClave, Len( cClave ) - 1 )
         ENDDO
      ENDIF
      UTILPDF ::oUtil nLinea, 1.75 SAY cClave FONT ::aFonts[2] SIZE nTam
      IF ::hCFD["cfdi_rfc_empresa"]=="ZEFA550613D51" .OR. ;
         ::hCFD["cfdi_rfc_empresa"]=="ZEQK7811074PA" .OR. ;
         ::hCFD["cfdi_rfc_empresa"]=="QURR600110TN6"
         UTILPDF ::oUtil nLinea, 3.40 SAY hC["unidadsat"] FONT ::aFonts[2] SIZE 7
      ELSE
         IF hC["nombresat"]=="Venta"
            UTILPDF ::oUtil nLinea, 3.85 SAY hC["unidadsat"] FONT ::aFonts[2] SIZE 7
         ELSE
            UTILPDF ::oUtil nLinea, 3.75 SAY hC["unidadsat"] FONT ::aFonts[2] SIZE 7
         ENDIF
      ENDIF
      IF !Empty(aTraslados[1])
         aTraslados[1]:= Val(aTraslados[1])
         OG_Pagos_Texto( Self, nLinea, FAC_SUB_I, FAC_SUB_F, OG_Fac_Importe( aTraslados[1] ), 2, 7, 2 )
      ENDIF
      // Cantidad: 2 a 3 decimales. Valor unitario: los del XML, 2 a 4.
      OG_Pagos_Texto( Self, nLinea, FAC_CAN_I, FAC_CAN_F, OG_Fac_Numero( hC["cantxml"], 2, 3, .F. ), 2, 7, 2 )
      OG_Pagos_Texto( Self, nLinea, FAC_VU_I,  FAC_VU_F,  OG_Fac_Numero( hC["precioxml"], 2, 4, .T. ), 2, 7, 2 )
      OG_Pagos_Texto( Self, nLinea, FAC_IMP_I, FAC_IMP_F, OG_Fac_Importe( hC["importe"] ), 2, 7, 2 )
      IF hC["descuento"]>0
         OG_Pagos_Texto( Self, nLinea, FAC_DSC_I, FAC_DSC_F, OG_Fac_Importe( hC["descuento"] ), 2, 6, 2 )
      ELSE
         OG_Pagos_Texto( Self, nLinea, FAC_DSC_I, FAC_DSC_F, "- - -", 6, 6, 2 )
      ENDIF
      IF !Empty(aTraslados[5])
         aTraslados[5]:= Val(aTraslados[5])
         OG_Pagos_Texto( Self, nLinea, FAC_IVA_I, FAC_IVA_F, OG_Fac_Importe( aTraslados[5] ), 2, 7, 2 )
      ENDIF
      IF !Empty(aTraslados[5]) .AND. !Empty(aTraslados[1])
         OG_Pagos_Texto( Self, nLinea, FAC_TOT_I, FAC_TOT_F, OG_Fac_Importe( aTraslados[5]+aTraslados[1] ), 2, 7, 2 )
      ELSEIF hC["descuento"]>0
         OG_Pagos_Texto( Self, nLinea, FAC_TOT_I, FAC_TOT_F, OG_Fac_Importe( hC["importe"]-hC["descuento"] ), 2, 7, 2 )
      ELSE
         OG_Pagos_Texto( Self, nLinea, FAC_TOT_I, FAC_TOT_F, OG_Fac_Importe( hC["importe"] ), 2, 7, 2 )
      ENDIF

      // Descripcion: los datos van en la primera linea, el resto debajo.
      nLinea0:= nLinea
      nDes:= Len( hC["lineas"] )
      FOR nL:= 1 TO nDes
         UTILPDF ::oUtil nLinea0 + 0.25 * ( nL - 1 ), FAC_DES_I SAY hC["lineas"][ nL ] FONT ::aFonts[2] SIZE 7
      NEXT
      // Catalogo SAT debajo de la descripcion, en las lineas que necesite.
      FOR nL:= 1 TO Len( hC["catalogo"] )
         UTILPDF ::oUtil nLinea0 + 0.25 * ( nDes + nL - 1 ), FAC_DES_I SAY hC["catalogo"][ nL ] FONT ::aFonts[2] SIZE 7
      NEXT

      // Nombre de la unidad: siempre en la 2a linea, bajo la clave de unidad.
      // Si es largo se recorre a la izquierda para no entrar en la descripcion.
      IF ::oSQLEmpresas:nif=="ZEFA550613D51" .OR. ;
         ::oSQLEmpresas:nif=="ZEQK7811074PA" .OR. ;
         ::oSQLEmpresas:nif=="QURR600110TN6"
         nCol:= 3.40
      ELSEIF hC["nombresat"]=="Venta"
         nCol:= 3.85
      ELSE
         nCol:= 3.75
      ENDIF
      IF !Empty( hC["nombreunidad"] )
         nCol:= Max( 0.60, Min( nCol, FAC_DES_I - 0.10 - OG_Fac_Ancho( Self, hC["nombreunidad"], 2, 7 ) ) )
         UTILPDF ::oUtil nLinea0 + 0.25, nCol SAY hC["nombreunidad"] FONT ::aFonts[2] SIZE 7
      ENDIF

      // Impuesto en la ultima linea del concepto, todo en el mismo renglon.
      nUlt:= nLinea0 + 0.25 * ( nDes + Max( Len( hC["catalogo"] ), 1 ) - 1 )
      IF !Empty( aTraslados[2] )
         UTILPDF ::oUtil nUlt+0.03, 13.00 SAY "Impuesto" FONT ::aFonts[6] SIZE 6
         UTILPDF ::oUtil nUlt+0.03, 14.70 SAY "Tipo Factor" FONT ::aFonts[6] SIZE 6
      ENDIF
      UTILPDF ::oUtil nUlt+0.03, 14.05 SAY aTraslados[2] FONT ::aFonts[2] SIZE 7
      UTILPDF ::oUtil nUlt+0.03, 15.95 SAY aTraslados[3] FONT ::aFonts[2] SIZE 7
      IF !Empty(aTraslados[4])
         aTraslados[4]:= Val(aTraslados[4])
         // Sin espacio inicial y con caja mas ancha: en 1.05 cm " 0.1600" bajaba de linea.
         OG_Pagos_Texto( Self, nUlt+0.03, 16.55, 17.95, AllTrim( Transform(aTraslados[4],'99.9999') ), 2, 7, 2 )
      ENDIF
      nLinea:= nUlt + 0.35
      ::nLinea:= nLinea
  NEXT

  // Los relacionados no caben sobre los totales: van en una hoja mas.
  IF lHojaExtra
     OG_Fac_Continua( Self, nLinea, ::nHoja + 1 )
     ::AddPage()
     ::nHoja++
     ::nLinea:= nLineBegin
     ::Head_Factura_bonito()
     nLinea:= ::nLinea
  ENDIF

  IF Len( aRelacionados ) > 0
     nLinea:= OG_Rel_Dibujar( Self, nLinea, aRelacionados, FAC_LIM_HOJA, ;
                {|n| OG_Fac_Continua( Self, n, ::nHoja + 1 ), ::AddPage(), ::nHoja++, ;
                     ::nLinea:= nLineBegin, ::Head_Factura_bonito(), nLineBegin } )
     ::nLinea:= nLinea
  ENDIF

RETURN NIL

*******************************************************************************
// Lineas de Albaran Cliente
*******************************************************************************
METHOD Rows_Arrendamiento() CLASS TFacturaPDF
  LOCAL hNode, hIndex, nReglon, nLenDetalle, nn, nLinea, nStart, nWidth, cDescrip
  LOCAL cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio,cID_Importe
  LOCAL cID_ClaveSAT, cID_UnidadSAT,cID_NombreSAT,cSQLQuery,aConceptos,nTotPartidas
  LOCAL hConceptos,hImpuesto,hTraslado,hRetencion,cNombreUnidad,cRetorno,lPijama
  LOCAL aTraslados,aRetencion,xImpuestos,cBase,cNombre,lPrimero,cID_Descto,nLastRow
  LOCAL lPrimeraHoja,nPagina,nLineBegin

  lPijama:= .F.
  IF ::hCFD["cfdi_rfc_empresa"]=="MOEL950228RS9" .OR. ::hCFD["cfdi_rfc_empresa"]=="MOEC900220Q87"
     // nLineBegin:= 6.80 ORIGINAL
     nLineBegin:= 6.30
  ELSE
     nLineBegin:= 6.10
  ENDIF
  ::nLinea:= nLineBegin
  nLinea:= ::nLinea
  hNode:= OG_XML_Nodo(  ::hXML,"cfdi:Conceptos")
  IF hb_isPointer( hNode )
     nLenDetalle:= OG_XML_Hijos( hNode)
     nReglon:= 0
     FOR nn=1 to nLenDetalle
         hIndex:= OG_XML_Indice( hNode,nn)
         IF hb_isPointer(hIndex)
            IF !Empty(OG_XML_Attr( hIndex,"Descripcion"))
               ++nReglon
            ENDIF
         ENDIF
     NEXT
     lPrimeraHoja:= .T.
     nTotPartidas:= nReglon
     nLastRow:= IF( nTotPartidas > 19, 70, 53 )
     nReglon:= 0
     nPagina:= 0
     FOR nn=1 to nLenDetalle
         hIndex:= OG_XML_Indice( hNode,nn)
         if hb_isPointer(hIndex)
            IF !Empty(OG_XML_Attr( hIndex,"Descripcion"))
               IF lPrimeraHoja
                  lPrimeraHoja:= .F.
                  ::nLinea:= nLineBegin
                  ::Head_Factura_bonito()
                  nLinea:= ::nLinea
                  lPijama:= .F.
                  nReglon:= 0
                  ++nPagina
               ENDIF
               IF nReglon >= 34
                  UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                  UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                  ::AddPage() // Nueva Pagina
                  ::Head_Factura_bonito()
                  ::nLinea:= nLineBegin
                  nLinea:= ::nLinea
                  nReglon:= 0
                  lPijama:= .F.
                  ++nPagina
               ENDIF
               ++nReglon
               IF lPijama
                  UTILPDF ::oUtil BOX nLinea-0.25,0.5 TO nLinea+0.32, 21.2 FILLRGB (235/255),(235/255),(235/255)
               ENDIF
               lPijama:= !lPijama

               cID_ClaveSAT:= OG_XML_Attr( hIndex,"ClaveProdServ")
               cID_UnidadSAT:= OG_XML_Attr( hIndex,"ClaveUnidad")
               cID_Clave:= OG_XML_Attr( hIndex,"NoIdentificacion")
               cID_Descrip:= OG_XML_Attr( hIndex,"Descripcion")
               cID_Cantidad:= OG_XML_Attr( hIndex,"Cantidad")
               cID_Unidad:= OG_XML_Attr( hIndex,"Unidad")
               cID_Precio:= OG_XML_Attr( hIndex,"ValorUnitario")
               cID_Importe:= OG_XML_Attr( hIndex,"Importe")
               cID_Descto:= OG_XML_Attr( hIndex,"Descuento")

               cID_ClaveSAT:= IF(cID_ClaveSAT!=NIL,cID_ClaveSAT, "")
               cID_UnidadSAT:= IF(cID_UnidadSAT!=NIL,cID_UnidadSAT, "")
               cID_Clave:= IF(cID_Clave!=NIL,cID_Clave, "")
               cID_Descrip:= IF(cID_Descrip!=NIL,cID_Descrip,"")
               cID_Cantidad:= IF(cID_Cantidad!=NIL,Val(cID_Cantidad),0)
               cID_Unidad:= IF(cID_Unidad!=NIL,cID_Unidad,"")
               cID_Precio:= IF(cID_Precio!=NIL,Val(cID_Precio),0)
               cID_Importe:= IF(cID_Importe!=NIL,Val(cID_Importe),0)
               cID_Descto:= IF(cID_Importe!=NIL,Val(cID_Descto),0)

               cSQLQuery:= "SELECT nombre_unidad FROM cat_unidades_sat "+;
                           "WHERE id_unidad='"+AllTrim(cID_UnidadSAT)+"'"
               cNombreUnidad:= AppData:oMySQLMain:QueryValue(cSQLQuery)
               IF cNombreUnidad=NIL
                  cNombreUnidad:= ""
               ENDIF
               // oeC7286zXr
               cSQLQuery:= "SELECT nombre_producto FROM cat_productos_sat WHERE "+;
                           "id_producto='" + cID_ClaveSAT + "'"

               IF ::hCFD["cfdi_rfc_cliente"]!="XAXX010101000"
                  cID_NombreSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)
               ELSE
                  cID_NombreSAT:= "Venta"
               ENDIF

               // UTILPDF ::oUtil nLinea, 0.02 SAY AllTrim(Transform(nReglon,"999")) FONT ::aFonts[2] SIZE 6

               UTILPDF ::oUtil nLinea, 0.60 SAY cID_ClaveSAT FONT ::aFonts[2] SIZE 6
               UTILPDF ::oUtil nLinea, 1.75 SAY cID_Clave FONT ::aFonts[2] SIZE 6
               IF ::hCFD["cfdi_rfc_empresa"]=="ZEFA550613D51" .OR. ;
                  ::hCFD["cfdi_rfc_empresa"]=="ZEQK7811074PA" .OR. ;
                  ::hCFD["cfdi_rfc_empresa"]=="QURR600110TN6"
                  UTILPDF ::oUtil nLinea, 3.40 SAY cID_UnidadSAT FONT ::aFonts[2] SIZE 7
               ELSE
                  IF cID_NombreSAT=="Venta"
                     UTILPDF ::oUtil nLinea, 3.85 SAY cID_UnidadSAT FONT ::aFonts[2] SIZE 7
                  ELSE
                     UTILPDF ::oUtil nLinea, 3.75 SAY cID_UnidadSAT FONT ::aFonts[2] SIZE 7
                  ENDIF
               ENDIF
               hImpuesto:= OG_XML_Nodo(  hIndex,"cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado")
               aTraslados:= {"","","","",""}
               IF !Empty(OG_XML_Attr( hImpuesto,"Base"))
                  aTraslados[1]:= OG_XML_Attr( hImpuesto,"Base")
               ENDIF
               IF !Empty(OG_XML_Attr( hImpuesto,"Impuesto") )
                  aTraslados[2]:= OG_XML_Attr( hImpuesto,"Impuesto")
               ENDIF
               IF !Empty(OG_XML_Attr( hImpuesto,"TipoFactor"))
                  aTraslados[3]:= OG_XML_Attr( hImpuesto,"TipoFactor")
               ENDIF
               IF !Empty(OG_XML_Attr( hImpuesto,"TasaOCuota") )
                  aTraslados[4]:= OG_XML_Attr( hImpuesto,"TasaOCuota")
               ENDIF
               IF !Empty(OG_XML_Attr( hImpuesto,"Importe"))
                  aTraslados[5]:=OG_XML_Attr( hImpuesto,"Importe")
               ENDIF
               // RETENCIONES
               hImpuesto:= OG_XML_Nodo(  hIndex,"cfdi:Impuestos/cfdi:Retenciones/cfdi:Retencion")
               aRetencion:= {"","","","",""}

               IF !Empty(OG_XML_Attr( hImpuesto,"Base"))
                  aRetencion[1]:= OG_XML_Attr( hImpuesto,"Base")
               ENDIF
               IF !Empty(OG_XML_Attr( hImpuesto,"Impuesto") )
                  aRetencion[2]:= OG_XML_Attr( hImpuesto,"Impuesto")
               ENDIF
               IF !Empty(OG_XML_Attr( hImpuesto,"TipoFactor"))
                  aRetencion[3]:= OG_XML_Attr( hImpuesto,"TipoFactor")
               ENDIF
               IF !Empty(OG_XML_Attr( hImpuesto,"TasaOCuota") )
                  aRetencion[4]:= OG_XML_Attr( hImpuesto,"TasaOCuota")
               ENDIF
               IF !Empty(OG_XML_Attr( hImpuesto,"Importe"))
                  aRetencion[5]:=OG_XML_Attr( hImpuesto,"Importe")
               ENDIF
               IF !Empty(aTraslados[1])
                  aTraslados[1]:= Val(aTraslados[1])
                  ::CMSAYRECT(nLinea-0.2, 16.80, Transform(aTraslados[1],'9,999.99'), ;
                                ::aFonts[2], 7,,,,,nLinea-0.2,16.80,nLinea-0.2,18.40,2)
               ENDIF
               IF ::oSQLEmpresas:nif=="ZEFA550613D51" .OR. ;
                  ::oSQLEmpresas:nif=="ZEQK7811074PA" .OR. ;
                  ::oSQLEmpresas:nif=="QURR600110TN6"
                  ::CMSAYRECT(nLinea-0.2, 11.30, Transform(cID_Cantidad,'9999.99'), ;
                                    ::aFonts[2], 7,,,,,nLinea-0.2,11.25,nLinea-0.2,12.5,2)
               ELSE
                  ::CMSAYRECT(nLinea-0.2, 11.70, Transform(cID_Cantidad,'9999'), ;
                                    ::aFonts[2], 7,,,,,nLinea-0.2,11.70,nLinea-0.2,12.5,2)
               ENDIF
               ::CMSAYRECT(nLinea-0.2, 12.5, Transform(cID_Precio,'999,999.99'), ;
                                 ::aFonts[2], 7,,,,,nLinea-0.2,12.5,nLinea-0.2,14.25,2)

               ::CMSAYRECT(nLinea-0.2, 14.40, AllTrim(Transform(cID_Importe,'999,999.99')), ;
                                 ::aFonts[2], 7,,,,,nLinea-0.2,14.40,nLinea-0.2,15.75,2)

               IF cID_Descto>0
                  ::CMSAYRECT(nLinea-0.2, 14.85, AllTrim(Transform(cID_Descto,'9,999,999.99')), ;
                                    ::aFonts[2], 6,,,,,nLinea-0.2,14.90,nLinea-0.2,17.10,2)
               ELSE
                  UTILPDF ::oUtil nLinea, 16.25 SAY "- - -" FONT ::aFonts[6] SIZE 6
               ENDIF
               IF !Empty(aTraslados[5])
                  aTraslados[5]:= Val(aTraslados[5])
                  ::CMSAYRECT(nLinea-0.2, 18.00, Transform(aTraslados[5],'99,999.99'), ;
                                ::aFonts[2], 7,,,,,nLinea-0.2,18.05,nLinea-0.2,19.70,2)
               ENDIF
               IF !Empty(aTraslados[5]) .AND. !Empty(aTraslados[1])
                  ::CMSAYRECT(nLinea-0.2, 19.00, Transform(aTraslados[5]+aTraslados[1],'999,999.99'), ;
                                ::aFonts[2], 7,,,,,nLinea-0.2,19.00,nLinea-0.2,21.00,2)
               ELSE
                  IF cID_Descto>0
                     ::CMSAYRECT(nLinea-0.2, 19.00, AllTrim(Transform(cID_Importe-cID_Descto,'999,999.99')), ;
                                       ::aFonts[2], 7,,,,,nLinea-0.2,19.00,nLinea-0.2,21.00,2)
                  ELSE
                     ::CMSAYRECT(nLinea-0.2, 19.00, AllTrim(Transform(cID_Importe,'999,999.99')), ;
                                       ::aFonts[2], 7,,,,,nLinea-0.2,19.00,nLinea-0.2,21.00,2)
                  ENDIF
               ENDIF
               IF ::hCFD["cfdi_rfc_empresa"]!="MOEL950228RS9" .AND. ;
                  ::hCFD["cfdi_rfc_empresa"]!="MOEC900220Q87"
                  IF Len( AllTrim(cID_Descrip)) > 47
                     lPrimero:= .T.
                     nStart:= 1
                     cNombre:= SUBSTR(AllTrim(cID_Descrip),1,47)
                     DO WHILE ! EMPTY(cNombre)
                        UTILPDF ::oUtil nLinea,5.00 SAY cNombre FONT ::aFonts[2] SIZE 7
                        IF nStart == 1
                           nStart:= 48
                        ELSE
                           nStart+= 80
                        ENDIF
                        cNombre:= SUBSTR(AllTrim(cID_Descrip),nStart,80)
                        nLinea+= 0.25
                     ENDDO
                     ++nReglon
                     IF nReglon > nLastRow
                        UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                        UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                        ::AddPage() // Nueva Pagina
                        ::nLinea:= nLineBegin
                        ::Head_Factura_bonito()
                        nLinea:= ::nLinea
                        nReglon:= 0
                        lPijama:= .F.
                        ++nPagina
                     ENDIF
                  ELSE
                     UTILPDF ::oUtil nLinea, 5.0 SAY SubStr( AllTrim(cID_Descrip), 1, 47 ) FONT ::aFonts[2] SIZE 7
                     nLinea += 0.25
                  ENDIF
               ELSE
                  UTILPDF ::oUtil nLinea, 5.0 SAY SubStr(AllTrim(cID_Descrip),1,47) FONT ::aFonts[2] SIZE 7
                  nLinea += 0.25
               ENDIF
               // UTILPDF ::oUtil nLinea, 0.5 SAY AllTrim(Str(nReglon)) FONT ::aFonts[2] SIZE 7
               IF ::oSQLEmpresas:nif=="ZEFA550613D51" .OR. ;
                  ::oSQLEmpresas:nif=="ZEQK7811074PA" .OR. ;
                  ::oSQLEmpresas:nif=="QURR600110TN6"
                  UTILPDF ::oUtil nLinea, 3.40 SAY cNombreUnidad FONT ::aFonts[2] SIZE 7
               ELSE
                  UTILPDF ::oUtil nLinea, 0.65 SAY cNombreUnidad FONT ::aFonts[2] SIZE 7
               ENDIF
               UTILPDF ::oUtil nLinea, 5.00 SAY AllTrim(cID_NombreSAT) FONT ::aFonts[2] SIZE 7

               IF !Empty( aTraslados[2] )
                  UTILPDF ::oUtil nLinea+0.03, 14.70 SAY "Impuesto" FONT ::aFonts[6] SIZE 6
                  UTILPDF ::oUtil nLinea+0.03, 16.60 SAY "Tipo Factor" FONT ::aFonts[6] SIZE 6
               ENDIF

               UTILPDF ::oUtil nLinea+0.03, 15.90 SAY aTraslados[2] FONT ::aFonts[2] SIZE 7
               UTILPDF ::oUtil nLinea+0.03, 18.00 SAY aTraslados[3] FONT ::aFonts[2] SIZE 7

               IF !Empty(aTraslados[4])
                  aTraslados[4]:= Val(aTraslados[4])
                  ::CMSAYRECT(nLinea-0.15, 18.50, Transform(aTraslados[4],'99.9999'), ;
                                ::aFonts[2], 7,,,,,nLinea-0.15,18.50,nLinea-0.15,19.55,2)
               ENDIF
               IF !Empty( aRetencion[2] )
                  IF !Empty(aTraslados[1])
                     nLinea += 0.25
                     ::nLinea:= nLinea
                  ENDIF
                  ::nLinea:= nLinea
                  UTILPDF ::oUtil nLinea+0.03, 14.68 SAY "Impuesto" FONT ::aFonts[6] SIZE 6
                  UTILPDF ::oUtil nLinea+0.03, 16.70 SAY "Tipo Factor" FONT ::aFonts[6] SIZE 6
                  UTILPDF ::oUtil nLinea+0.03, 18.65 SAY "Importe" FONT ::aFonts[6] SIZE 6
                  UTILPDF ::oUtil nLinea+0.03, 16.20 SAY "ISR" FONT ::aFonts[6] SIZE 6
                  UTILPDF ::oUtil nLinea+0.03, 15.70 SAY aRetencion[2] FONT ::aFonts[2] SIZE 7
                  UTILPDF ::oUtil nLinea+0.03, 17.95 SAY aRetencion[3] FONT ::aFonts[2] SIZE 7
                  IF !Empty(aRetencion[5])
                     aRetencion[5]:= Val(aRetencion[5])
                     ::CMSAYRECT(nLinea-0.15, 19, Transform(aRetencion[5],'99,999.99'), ;
                                   ::aFonts[2], 7,,,,,nLinea-0.15,19.00,nLinea-0.15,20.55,2)
                  ENDIF
               ENDIF
               nLinea += 0.35
               ::nLinea:= nLinea

               IF nTotPartidas > 34 // .AND. nTotPartidas < 34
                  IF nReglon >= 34
                     UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                     UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                     ::AddPage() // Nueva Pagina
                     ::Head_Factura_bonito()
                     ::nLinea:= nLineBegin
                     nLinea:= ::nLinea
                     nReglon:= 0
                     lPijama:= .F.
                     ++nPagina
                  ELSE
                     IF nPagina > 1
                        IF nReglon >= 22 //  .AND. nReglon < 34
                           UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                           UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                           ::AddPage() // Nueva Pagina
                           ::Head_Factura_bonito()
                           ::nLinea:= nLineBegin
                           nLinea:= ::nLinea
                           nReglon:= 0
                           lPijama:= .F.
                           ++nPagina
                        ENDIF
                     ENDIF
                  ENDIF
               ELSE
                  IF nReglon > 22 .AND. nReglon <= 34
                     UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                     UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                     ::AddPage() // Nueva Pagina
                     ::Head_Factura_bonito()
                     ::nLinea:= nLineBegin
                     nLinea:= ::nLinea
                     nReglon:= 0
                     lPijama:= .F.
                     ++nPagina
                  ENDIF
               ENDIF //
            ENDIF
         ENDIF
     NEXT
     IF nReglon > 40
        UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
        UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
        ::AddPage()
        ::Head_Factura_bonito()
     ENDIF
     IF !Empty( ::hCFD["cfdi_tiporelacion"] )
        nLinea += 0.50
        UTILPDF ::oUtil nLinea, 3.00 SAY "Documentos Relacionados: " FONT ::aFonts[2] SIZE 8
        nLinea += 0.35
        UTILPDF ::oUtil nLinea, 3.50 SAY "Tipo de Relación: " FONT ::aFonts[2] SIZE 7
        UTILPDF ::oUtil nLinea, 7.00 SAY ::hCFD["cfdi_tiporelacion"] FONT ::aFonts[2] SIZE 7
        nLinea += 0.35
        UTILPDF ::oUtil nLinea, 3.50 SAY "UUIDs Relacionados: " FONT ::aFonts[2] SIZE 7
        hNode:= OG_XML_Nodo(  ::hXML,"cfdi:CfdiRelacionados")
        IF hb_isPointer( hNode )
           nLenDetalle:= OG_XML_Hijos( hNode)
           FOR nn=1 to nLenDetalle
               hIndex:= OG_XML_Indice( hNode,nn)
               if hb_isPointer(hIndex)
                  cID_Clave:= OG_XML_Attr( hIndex,"UUID")
                  UTILPDF ::oUtil nLinea, 7.00 SAY cID_Clave FONT ::aFonts[2] SIZE 7
                  nLinea += 0.25
               ENDIF
           NEXT
        ENDIF
     ENDIF
     nLinea += 0.25
  ENDIF
RETURN NIL


*********************************************************************
FUNCTION Rows_Arrendamiento(Self)
*********************************************************************
  LOCAL hNode, hIndex, nReglon, nLenDetalle, nn, nLinea, nStart, nWidth, cDescrip
  LOCAL cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio,cID_Importe,nTop
  LOCAL cID_ClaveSAT, cID_UnidadSAT,cID_NombreSAT,cSQLQuery,aConceptos,cImpuesto,cTraslados
  LOCAL hConceptos,hImpuesto,hTraslado,hRetencion,cNombreUnidad,cRetorno,lPijama, nLineaDescrip
  LOCAL aTraslados,aRetencion,xImpuestos,cBase,cNombre,lPrimero,cID_Descto,nRet,nCol,lHayTraslados
  LOCAL cTrasladoBase,cTrasladoImpuesto,cTrasladoFactor,cTrasladoTasa,cTrasladoImporte,lHayRetenciones
  LOCAL cRetencionBase,cRetencionImpuesto,cRetencionFactor,cRetencionTasa,cRetencionImporte
  LOCAL lMemo,nTotPartidas,nLastRow,nFilaDescrip,nPagina,lPrimeraHoja

  cTraslados:= ""
  lPijama:= .F.
  lMemo:= .F.
  ::nLinea:= 6.8
  nLineaDescrip:= 6.8
  nLinea:= ::nLinea
  ::nISR_Ret:= 0
  ::nIVA_Ret:= 0

  hNode:= OG_XML_Nodo(  ::hXML,"cfdi:Conceptos")
  IF hb_isPointer( hNode )
     nLenDetalle:= OG_XML_Hijos( hNode)
     nReglon:= 0
     FOR nn=1 to nLenDetalle
         hIndex:= OG_XML_Indice( hNode,nn)
         IF hb_isPointer(hIndex)
            IF !Empty(OG_XML_Attr( hIndex,"Descripcion"))
               ++nReglon
            ENDIF
         ENDIF
     NEXT
     lPrimeraHoja:= .T.
     nTotPartidas:= nReglon
     nLastRow:= IF( nTotPartidas > 19, 70, 53 )
     nReglon:= 0
     nPagina:= 0

     FOR nn=1 to nLenDetalle
         hIndex:= OG_XML_Indice( hNode,nn)
         IF hb_isPointer(hIndex)
            IF Empty(OG_XML_Attr( hIndex,"Descripcion"))
               LOOP
            ENDIF
            IF lPrimeraHoja
               lPrimeraHoja:= .F.
               ::nLinea:= 6.8
               ::Head_Factura_bonito()
               nLinea:= ::nLinea
               lPijama:= .F.
               nReglon:= 0
               ++nPagina
            ENDIF
            IF nReglon >= 34
               UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
               UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
               ::AddPage() // Nueva Pagina
               ::Head_Factura_bonito()
               ::nLinea:= 6.8
               nLinea:= ::nLinea
               nReglon:= 0
               lPijama:= .F.
               ++nPagina
            ENDIF
            ++nReglon
            IF lPijama
               UTILPDF ::oUtil BOX nLinea-0.25,0.5 TO nLinea+0.32, 21.2 FILLRGB (235/255),(235/255),(235/255)
            ENDIF
            lPijama:= !lPijama
            /*
            ++nReglon
            IF nReglon > nLastRow
               UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
               UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
               ::AddPage() // Nueva Pagina
               ::nLinea:= 6.8
               ::Head_Factura()
               nLinea:= ::nLinea
               nReglon:= 0
               lPijama:= .F.
            ENDIF
            IF lPijama
               UTILPDF ::oUtil BOX nLinea-0.25,0.5 TO nLinea+0.54, 21.2 FILLRGB (235/255),(235/255),(235/255)
            ENDIF
            lPijama:= !lPijama
            */
            cID_ClaveSAT:= OG_XML_Attr( hIndex,"ClaveProdServ")
            cID_UnidadSAT:= OG_XML_Attr( hIndex,"ClaveUnidad")
            cID_Clave:= OG_XML_Attr( hIndex,"NoIdentificacion")
            cID_Descrip:= OG_XML_Attr( hIndex,"Descripcion")
            cID_Cantidad:= OG_XML_Attr( hIndex,"Cantidad")
            cID_Unidad:= OG_XML_Attr( hIndex,"Unidad")
            cID_Precio:= OG_XML_Attr( hIndex,"ValorUnitario")
            cID_Importe:= OG_XML_Attr( hIndex,"Importe")
            cID_Descto:= OG_XML_Attr( hIndex,"Descuento")

            cID_ClaveSAT:= IF(cID_ClaveSAT!=NIL,cID_ClaveSAT, "")
            cID_UnidadSAT:= IF(cID_UnidadSAT!=NIL,cID_UnidadSAT, "")
            cID_Clave:= IF(cID_Clave!=NIL,cID_Clave, "")
            cID_Descrip:= IF(cID_Descrip!=NIL,cID_Descrip,"")
            cID_Cantidad:= IF(cID_Cantidad!=NIL,Val(cID_Cantidad),0)
            cID_Unidad:= IF(cID_Unidad!=NIL,cID_Unidad,"")
            cID_Precio:= IF(cID_Precio!=NIL,Val(cID_Precio),0)
            cID_Importe:= IF(cID_Importe!=NIL,Val(cID_Importe),0)
            cID_Descto:= IF(cID_Importe!=NIL,Val(cID_Descto),0)

            cSQLQuery:= "SELECT nombre_unidad FROM cat_unidades_sat "+;
                        "WHERE id_unidad='"+AllTrim(cID_UnidadSAT)+"'"
            cNombreUnidad:= AppData:oMySQLMain:QueryValue(cSQLQuery)
            IF cNombreUnidad=NIL
               cNombreUnidad:= ""
            ENDIF

            cSQLQuery:= "SELECT nombre_producto FROM cat_productos_sat WHERE "+;
                        "id_producto='" + cID_ClaveSAT + "'"

            cID_NombreSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)

            UTILPDF ::oUtil nLinea, 2.10 SAY cID_Clave FONT ::aFonts[2] SIZE 6
            UTILPDF ::oUtil nLinea, 3.75 SAY cID_UnidadSAT FONT ::aFonts[2] SIZE 7

            ::CMSAYRECT(nLinea-0.2, 11.70, Transform(cID_Cantidad,'9999'), ;
                                 ::aFonts[2], 7,,,,,nLinea-0.2,11.70,nLinea-0.2,12.5,2)

            ::CMSAYRECT(nLinea-0.2, 12.5, Transform(cID_Precio,'999,999.99'), ;
                              ::aFonts[2], 7,,,,,nLinea-0.2,12.5,nLinea-0.2,14.25,2)

            ::CMSAYRECT(nLinea-0.2, 14.40, AllTrim(Transform(cID_Importe,'999,999.99')), ;
                              ::aFonts[2], 7,,,,,nLinea-0.2,14.40,nLinea-0.2,15.75,2)

            IF cID_Descto>0
               ::CMSAYRECT(nLinea-0.2, 14.85, AllTrim(Transform(cID_Descto,'9,999,999.99')), ;
                                 ::aFonts[2], 6,,,,,nLinea-0.2,14.90,nLinea-0.2,17.10,2)
            ELSE
               UTILPDF ::oUtil nLinea, 16.25 SAY "- - -" FONT ::aFonts[6] SIZE 6
            ENDIF
            UTILPDF ::oUtil nLinea, 0.65 SAY cNombreUnidad FONT ::aFonts[2] SIZE 7
            /*
            IF Len( AllTrim(cID_Descrip)) > 47
               nFilaDescrip:= nLinea
               lPrimero:= .T.
               nStart:= 1
               cNombre:= SUBSTR(AllTrim(cID_Descrip),1,47)
               ::nLinea:= nLinea
               DO WHILE ! EMPTY(cNombre)
                  UTILPDF ::oUtil nLinea,1.75 SAY cNombre FONT ::aFonts[2] SIZE 7
                  IF nStart == 1
                     nStart:= 48
                  ELSE
                     nStart+= 80
                  ENDIF
                  cNombre:= SUBSTR(AllTrim(cID_Descrip),nStart,80)
                  nLinea+= 0.25
               ENDDO
               // nLinea:= nFilaDescrip
               ++nReglon
            ELSE
               UTILPDF ::oUtil nLinea, 5.0 SAY AllTrim(cID_Descrip) FONT ::aFonts[2] SIZE 7
               nLinea += 0.25
               UTILPDF ::oUtil nLinea, 5.00 SAY AllTrim(cID_NombreSAT) FONT ::aFonts[2] SIZE 7 // AQUI
            ENDIF
            */
            IF Len( AllTrim(cID_Descrip)) > 47
               lPrimero:= .T.
               nStart:= 1
               cNombre:= SUBSTR(AllTrim(cID_Descrip),1,47)
               DO WHILE ! EMPTY(cNombre)
                  UTILPDF ::oUtil nLinea,5.00 SAY cNombre FONT ::aFonts[2] SIZE 7
                  IF nStart == 1
                     nStart:= 48
                  ELSE
                     nStart+= 80
                  ENDIF
                  cNombre:= SUBSTR(AllTrim(cID_Descrip),nStart,80)
                  nLinea+= 0.25
               ENDDO
               ++nReglon
               IF nReglon > nLastRow
                  UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                  UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                  ::AddPage() // Nueva Pagina
                  ::nLinea:= 6.8
                  ::Head_Factura_bonito()
                  nLinea:= ::nLinea
                  nReglon:= 0
                  lPijama:= .F.
                  ++nPagina
               ENDIF
            ELSE
               UTILPDF ::oUtil nLinea, 5.0 SAY SubStr( AllTrim(cID_Descrip), 1, 47 ) FONT ::aFonts[2] SIZE 7
               nLinea += 0.25
            ENDIF
            UTILPDF ::oUtil nLinea, 0.60 SAY cID_ClaveSAT FONT ::aFonts[2] SIZE 6
            UTILPDF ::oUtil nLinea, 5.00 SAY AllTrim(cID_NombreSAT) FONT ::aFonts[2] SIZE 7 // AQUI

            // nLinea += 0.25
            // ::nLinea:= nLinea
            // ++nReglon

            hImpuesto:= OG_XML_Nodo(  hIndex,"cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado")
            aTraslados:= {"","","","",""}
            IF !Empty(OG_XML_Attr( hImpuesto,"Base"))
               aTraslados[1]:= OG_XML_Attr( hImpuesto,"Base")
            ENDIF

            IF !Empty(OG_XML_Attr( hImpuesto,"Impuesto") )
               aTraslados[2]:= OG_XML_Attr( hImpuesto,"Impuesto")
            ENDIF

            IF !Empty(OG_XML_Attr( hImpuesto,"TipoFactor"))
               aTraslados[3]:= OG_XML_Attr( hImpuesto,"TipoFactor")
            ENDIF

            IF !Empty(OG_XML_Attr( hImpuesto,"TasaOCuota") )
               aTraslados[4]:= OG_XML_Attr( hImpuesto,"TasaOCuota")
            ENDIF

            IF !Empty(OG_XML_Attr( hImpuesto,"Importe"))
               aTraslados[5]:=OG_XML_Attr( hImpuesto,"Importe")
            ENDIF

            IF !Empty(aTraslados[1])
               aTraslados[1]:= Val(aTraslados[1])
               ::CMSAYRECT(nLinea-0.2, 16.80, Transform(aTraslados[1],'9,999.99'), ;
                             ::aFonts[2], 7,,,,,nLinea-0.2,16.80,nLinea-0.2,18.40,2)
            ENDIF

            // RETENCIONES
            hImpuesto:= OG_XML_Nodo(  hIndex,"cfdi:Impuestos/cfdi:Retenciones/cfdi:Retencion")
            aRetencion:= {"","","","",""}

            IF !Empty(OG_XML_Attr( hImpuesto,"Base"))
               aRetencion[1]:= OG_XML_Attr( hImpuesto,"Base")
            ENDIF

            IF !Empty(OG_XML_Attr( hImpuesto,"Impuesto") )
               aRetencion[2]:= OG_XML_Attr( hImpuesto,"Impuesto")
            ENDIF

            IF !Empty(OG_XML_Attr( hImpuesto,"TipoFactor"))
               aRetencion[3]:= OG_XML_Attr( hImpuesto,"TipoFactor")
            ENDIF

            IF !Empty(OG_XML_Attr( hImpuesto,"TasaOCuota") )
               aRetencion[4]:= OG_XML_Attr( hImpuesto,"TasaOCuota")
            ENDIF

            IF !Empty(OG_XML_Attr( hImpuesto,"Importe"))
               aRetencion[5]:=OG_XML_Attr( hImpuesto,"Importe")
            ENDIF

            IF !Empty(aTraslados[5])
               aTraslados[5]:= Val(aTraslados[5])
               ::CMSAYRECT(nLinea-0.2, 18.00, Transform(aTraslados[5],'99,999.99'), ;
                             ::aFonts[2], 7,,,,,nLinea-0.2,18.05,nLinea-0.2,19.70,2)
            ENDIF
            IF !Empty(aTraslados[5]) .AND. !Empty(aTraslados[1])
               ::CMSAYRECT(nLinea-0.2, 19.00, Transform(aTraslados[5]+aTraslados[1],'999,999.99'), ;
                             ::aFonts[2], 7,,,,,nLinea-0.2,19.00,nLinea-0.2,21.00,2)
            /*
            ELSE
               IF cID_Descto>0
                  ::CMSAYRECT(nLinea-0.2, 19.00, AllTrim(Transform(cID_Importe-cID_Descto,'999,999.99')), ;
                                    ::aFonts[2], 7,,,,,nLinea-0.2,19.00,nLinea-0.2,21.00,2)
               ELSE
                  ::CMSAYRECT(nLinea-0.2, 19.00, AllTrim(Transform(cID_Importe,'999,999.99')), ;
                                    ::aFonts[2], 7,,,,,nLinea-0.2,19.00,nLinea-0.2,21.00,2)
               ENDIF
            */
            ENDIF

            IF !Empty( aTraslados[1] )
               UTILPDF ::oUtil nLinea+0.03, 14.68 SAY "Impuesto" FONT ::aFonts[6] SIZE 6
               UTILPDF ::oUtil nLinea+0.03, 16.70 SAY "Tipo Factor" FONT ::aFonts[6] SIZE 6
               UTILPDF ::oUtil nLinea+0.03, 18.65 SAY "Importe:" FONT ::aFonts[6] SIZE 6
               UTILPDF ::oUtil nLinea+0.03, 16.20 SAY "IVA" FONT ::aFonts[6] SIZE 6
               UTILPDF ::oUtil nLinea+0.03, 15.70 SAY aTraslados[2] FONT ::aFonts[2] SIZE 7
               UTILPDF ::oUtil nLinea+0.03, 17.95 SAY aTraslados[3] FONT ::aFonts[2] SIZE 7
               IF !Empty(aTraslados[4])
                  aTraslados[4]:= Val(aTraslados[4])
                  ::CMSAYRECT(nLinea-0.15, 18.50, Transform(aTraslados[4],'99.9999'), ;
                                ::aFonts[2], 7,,,,,nLinea-0.15,19.00,nLinea-0.15,20.55,2)
               ENDIF
            ENDIF

            IF !Empty( aRetencion[2] )
               IF !Empty(aTraslados[1])
                  ++nReglon
                  nLinea += 0.25
                  ::nLinea:= nLinea
               ENDIF
               ::nLinea:= nLinea
               UTILPDF ::oUtil nLinea+0.03, 14.68 SAY "Impuesto" FONT ::aFonts[6] SIZE 6
               UTILPDF ::oUtil nLinea+0.03, 16.70 SAY "Tipo Factor" FONT ::aFonts[6] SIZE 6
               UTILPDF ::oUtil nLinea+0.03, 18.65 SAY "Importe" FONT ::aFonts[6] SIZE 6
               UTILPDF ::oUtil nLinea+0.03, 16.20 SAY "ISR" FONT ::aFonts[6] SIZE 6
               UTILPDF ::oUtil nLinea+0.03, 15.70 SAY aRetencion[2] FONT ::aFonts[2] SIZE 7
               UTILPDF ::oUtil nLinea+0.03, 17.95 SAY aRetencion[3] FONT ::aFonts[2] SIZE 7
               IF !Empty(aRetencion[5])
                  aRetencion[5]:= Val(aRetencion[5])
                  ::CMSAYRECT(nLinea-0.15, 19, Transform(aRetencion[5],'99,999.99'), ;
                                ::aFonts[2], 7,,,,,nLinea-0.15,19.00,nLinea-0.15,20.55,2)
               ENDIF
            ENDIF

            ++nReglon
            nLinea += 0.35
            ::nLinea:= nLinea
            /*
            IF nReglon > nLastRow
               UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
               UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
               ::AddPage() // Nueva Pagina
               ::Head_Factura()
               ::nLinea:= 6.8
               nLinea:= ::nLinea
               nReglon:= 0
               lPijama:= .F.
            ENDIF
            */
               IF nTotPartidas > 34 // .AND. nTotPartidas < 34
                  IF nReglon >= 34
                     UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                     UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                     ::AddPage() // Nueva Pagina
                     ::Head_Factura_bonito()
                     ::nLinea:= 6.8
                     nLinea:= ::nLinea
                     nReglon:= 0
                     lPijama:= .F.
                     ++nPagina
                  ELSE
                     IF nPagina > 1
                        IF nReglon >= 22 //  .AND. nReglon < 34
                           UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                           UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                           ::AddPage() // Nueva Pagina
                           ::Head_Factura_bonito()
                           ::nLinea:= 6.8
                           nLinea:= ::nLinea
                           nReglon:= 0
                           lPijama:= .F.
                           ++nPagina
                        ENDIF
                     ENDIF
                  ENDIF
               ELSE
                  IF nReglon > 22 .AND. nReglon <= 34
                     UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                     UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                     ::AddPage() // Nueva Pagina
                     ::Head_Factura_bonito()
                     ::nLinea:= 6.8
                     nLinea:= ::nLinea
                     nReglon:= 0
                     lPijama:= .F.
                     ++nPagina
                  ENDIF
               ENDIF //

         ENDIF
     NEXT
     IF lMemo
        // ::CMSAYRECT(nLinea, 5, AllTrim(cID_Descrip), ::aFonts[1], 7,,,,,nLinea,5,14.50,17,1)
     ENDIF
     nTop:= nLinea
     nLinea:= 14.50
     IF !Empty( ::hCFD["cfdi_tiporelacion"] )
        nLinea += 0.50
        UTILPDF ::oUtil nLinea, 3.00 SAY "Documentos Relacionados: " FONT ::aFonts[2] SIZE 8
        nLinea += 0.35
        UTILPDF ::oUtil nLinea, 3.50 SAY "Tipo de Relación: " FONT ::aFonts[2] SIZE 7
        UTILPDF ::oUtil nLinea, 7.00 SAY ::hCFD["cfdi_tiporelacion"] FONT ::aFonts[2] SIZE 7
        nLinea += 0.35
        UTILPDF ::oUtil nLinea, 3.50 SAY "UUIDs Relacionados: " FONT ::aFonts[2] SIZE 7
        hNode:= OG_XML_Nodo(  ::hXML,"cfdi:CfdiRelacionados")
        IF hb_isPointer( hNode )
           nLenDetalle:= OG_XML_Hijos( hNode)
           FOR nn=1 to nLenDetalle
               hIndex:= OG_XML_Indice( hNode,nn)
               if hb_isPointer(hIndex)
                  cID_Clave:= OG_XML_Attr( hIndex,"UUID")
                  UTILPDF ::oUtil nLinea, 7.00 SAY cID_Clave FONT ::aFonts[2] SIZE 7
                  nLinea += 0.25
               ENDIF
           NEXT
        ENDIF
     ENDIF
  ENDIF

RETURN NIL

*********************************************************************
METHOD Head_Factura() CLASS TFacturaPDF
*********************************************************************
  LOCAL cDomEmpresa,cTelefono,cColEmpresa,cMunEmpresa,cEdoEmpresa,cNombre
  LOCAL cMunCliente,cEdoCliente,cColCliente,cSQLQuery,cFileBMP
  LOCAl oSQLClientes,cDomiCliente

  IF ::oSQLFacturas:ID_CLIENTE!=NIL
     IF !Empty( AllTrim( ::oSQLFacturas:ID_CLIENTE ) )
        cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "' AND "+;
                     "id_cliente='" + AllTrim( ::oSQLFacturas:ID_CLIENTE ) + "'"
     ELSE
        IF ::oSQLFacturas:RFC_CLIENTE!=NIL
           cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
        ELSE
           cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='XAXX010101000'"
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLFacturas:RFC_CLIENTE!=NIL
        cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
     ELSE
        cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                     "nif='XAXX010101000'"
     ENDIF
  ENDIF
  oSQLClientes:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLClientes:nCursorLocation:= adUseClient
  oSQLClientes:nCursorType:= adOpenDynamic
  oSQLClientes:nLockType:= adLockOptimistic
  oSQLClientes:OPen()

  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AllTrim(AppData:oMySQLMain:QueryValue( cSQLQuery ))

  cDomEmpresa:= ""
  cColEmpresa:=""
  cMunCliente:=""
  cEdoCliente:=""
  cDomiCliente:=""
  cColCliente:=""
  cEdoEmpresa:=""
  /*
  IF oSQLClientes:id_cliente!=NIL
     cDomiCliente:= oSQLClientes:nombre_cliente + Space(10) + " Cliente No. " +AllTrim(oSQLClientes:id_cliente)
  ELSE
    IF oSQLClientes:nombre_cliente!=NIL
       cDomiCliente:= oSQLClientes:nombre_cliente
    ENDIF
  ENDIF
  */
  IF oSQLClientes:domicilio != NIL
     IF !Empty( AllTrim(oSQLClientes:domicilio) )
        cDomiCliente+= CRLF+AllTrim(oSQLClientes:domicilio)
     ENDIF
  ENDIF

  IF oSQLClientes:COLONIA != NIL
     IF !Empty( AllTrim(oSQLClientes:COLONIA) )
        cDomiCliente+= " " + AllTrim(oSQLClientes:COLONIA)
        IF oSQLClientes:COD_POSTAL != NIL
           IF !Empty(oSQLClientes:COD_POSTAL)
              cDomiCliente+= " C.P. " + AllTrim(oSQLClientes:COD_POSTAL) + " "
           ENDIF
        ENDIF
     ENDIF
  ENDIF

  IF oSQLClientes:LOCALIDAD != NIL
     IF !Empty(AllTrim(oSQLClientes:LOCALIDAD))
        cDomiCliente+= CRLF + AllTrim(oSQLClientes:LOCALIDAD)
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= " " + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ELSE
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ENDIF
  ELSE
     IF oSQLClientes:MUNICIPIO!=NIL
        IF !Empty(oSQLClientes:MUNICIPIO)
           cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
        ENDIF
     ENDIF
  ENDIF

  IF oSQLClientes:ESTADO!=NIL
     IF !Empty(oSQLClientes:ESTADO)
        cDomiCliente+= " " + AllTrim(oSQLClientes:ESTADO)
     ENDIF
  ENDIF

  IF oSQLClientes:PAIS!=NIL
     IF !Empty(oSQLClientes:PAIS)
        cDomiCliente+= " " + AllTrim(oSQLClientes:PAIS)
     ELSE
        cDomiCliente+= ""
     ENDIF
  ELSE
     cDomiCliente+= ""
  ENDIF

  cTelefono:=""

  IF ::oSQLEmpresas:telefono1 != NIL
     IF !Empty( AllTrim( ::oSQLEmpresas:telefono1 ) )
        IF ::oSQLEmpresas:telefono2 != NIL
           IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
              cTelefono+=  "Teléfonos: "+AllTrim( ::oSQLEmpresas:telefono1 ) +  " " + AllTrim( ::oSQLEmpresas:telefono2 )
           ENDIF
        ELSE
           cTelefono+= "Teléfonos: "+AllTrim( ::oSQLEmpresas:telefono1 )
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLEmpresas:telefono2 != NIL
        IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
           cTelefono+=  AllTrim( ::oSQLEmpresas:telefono2 )
        ENDIF
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  cFileBMP:= AllTrim(STRTRAN( cFileBMP, "\", "/" ))
  IF Hb_FileExists( cFileBMP )
     UTILPDF ::oUtil 1,0.5 IMAGE (cFileBMP) SIZE 3.0,2.5 JPG
  ELSE
     cFileBMP:= STRTRAN(Application:cDirectory+"Bitmaps/logo.jpg", "\", "/" )
     IF Hb_FileExists(cFileBMP)
        UTILPDF ::oUtil 1,0.5 IMAGE Application:cDirectory+"/Bitmaps/logo.jpg" SIZE 3.0,2.5 JPG
     ENDIF
  ENDIF

  UTILPDF ::oUtil BOX 1.0,14.50 TO 1.4,21.2 STROKE SIZE 0.5 COLOR (190/255),(192/255),(190/255) FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 1.8,14.50 TO 2.2,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 2.6,14.50 TO 3.0,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 3.4,14.50 TO 3.8,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 4.2,14.50 TO 4.6,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 5.8,0.5 TO 6.35, 21.2 FILLRGB (201/255),(201/255),(201/255)

  UTILPDF ::oUtil BOX 3.8,0.5 TO 4.2, 14.48 STROKE SIZE 0.01 FILLRGB (201/255),(201/255),(201/255)

  UTILPDF ::oUtil LINEA 5.8,0.5 TO 5.8,21.2 WITDH 0.1

  UTILPDF ::oUtil LINEA 1,14.50 TO 5.8,14.50 WITDH 0.5 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 1,21.20 TO 5.8,21.20 WITDH 0.5 COLOR (169/255),(169/255),(169/255)

  // LINEAS
  UTILPDF ::oUtil LINEA 5.05,14.50 TO 5.05,21.20 WITDH 0.35 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 5.40,14.50 TO 5.40,21.20 WITDH 0.35 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 1,0.52 TO 5.8,0.52 WITDH 0.5 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 1.02,0.55 TO 1.02,14.50 WITDH 0.5 COLOR (169/255),(169/255),(169/255)

  IF ::hCFD["cfdi_rfc_empresa"]=="MOEL950228RS9"
     UTILPDF ::oUtil 0.5,  1.00 SAY "Favor de realizar su pago poniendo como referencia su Número de Cliente" ;
             FONT ::aFonts[2] SIZE 7 COLOR RGB 86/255,86/255,86/255
     UTILPDF ::oUtil 0.5+0.30, 1.00 SAY "B A N C O M E R:" FONT ::aFonts[2] SIZE 7 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 3.50 SAY "NOMBRE" FONT ::aFonts[2] SIZE 8 COLOR RGB 202/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 10.00 SAY "CUENTA:" FONT ::aFonts[2] SIZE 8 COLOR RGB 202/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 15.25 SAY "CLABE:" FONT ::aFonts[2] SIZE 8 COLOR RGB 202/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 4.75 SAY "LUIS DONALDO MORENO ESQUINCA" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 11.25 SAY "047 265 8917  SUC 4785" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 16.50 SAY "0121 0000 4726 5891 71" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255
  ENDIF

  IF ::hCFD["cfdi_rfc_empresa"]=="MOLG630220BI9"
     UTILPDF ::oUtil 0.5,  1.00 SAY "Favor de realizar su pago poniendo como referencia su Número de Cliente" ;
             FONT ::aFonts[2] SIZE 7 COLOR RGB 86/255,86/255,86/255
     UTILPDF ::oUtil 0.5+0.30, 1.00 SAY "B A N C O M E R:" FONT ::aFonts[2] SIZE 7 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 3.50 SAY "NOMBRE" FONT ::aFonts[2] SIZE 8 COLOR RGB 202/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 10.00 SAY "CUENTA:" FONT ::aFonts[2] SIZE 8 COLOR RGB 202/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 15.25 SAY "CLABE:" FONT ::aFonts[2] SIZE 8 COLOR RGB 202/255,0/255,0/255

     UTILPDF ::oUtil 0.5+0.30, 4.75 SAY "GUTEMBER MORENO LAZARO" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 11.25 SAY "0108217351" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 16.50 SAY "0121 0000 1082 1735 12" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255

  ENDIF

  UTILPDF ::oUtil 1.70,17.50 SAY "FOLIO No." FONT ::aFonts[6] SIZE 7

  IF ::hCFD["cfdi_rfc_empresa"]=="MOLG630220BI9" .OR. ::hCFD["cfdi_rfc_empresa"]=="MOEL950228RS9"
     UTILPDF ::oUtil 1.70, 19.00 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[2] SIZE 9 COLOR RGB (150/255),(0/255),(0/255)
  ELSE
     UTILPDF ::oUtil 1.70, 19.00 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[2] SIZE 9 // COLOR RGB (150/255),(0/255),(0/255)
  ENDIF

  UTILPDF ::oUtil 1.48,3.8 SAY ::cNombreComercial FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 1.78,3.8 SAY ::hCFD["cfdi_nombre_empresa"] FONT ::aFonts[6] SIZE 8

  UTILPDF ::oUtil 2.08,3.8 SAY "RFC Emisor:" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.08,6.0 SAY ::hCFD["cfdi_rfc_empresa"] FONT ::aFonts[6] SIZE 8

  UTILPDF ::oUtil 3.63,2.0 SAY "Régimen fiscal" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.63,3.8 SAY ::hCFD["cfdi_regimen"] FONT ::aFonts[6] SIZE 7

  IF ::oSQLEmpresas:FieldExist("sucursal")
     IF ::oSQLEmpresas:sucursal!=NIL .AND. !Empty(::oSQLEmpresas:sucursal)
        UTILPDF ::oUtil 2.00,10.00 SAY "SUCURSAL" FONT ::aFonts[6] SIZE 7
        ::CMSAYRECT(2, 10, AllTrim(::oSQLEmpresas:sucursal), ::aFonts[5], 6,,,,,2.35,10,3.50,14,1)
     ENDIF
  ENDIF

  IF ::oSQLEmpresas:FieldExist("domicilio")
     UTILPDF ::oUtil 2.40,3.8 SAY AllTrim(::oSQLEmpresas:domicilio) FONT ::aFonts[5] SIZE 7
  ELSE
     UTILPDF ::oUtil 2.40,3.8 SAY AllTrim(::oSQLEmpresas:calle) FONT ::aFonts[5] SIZE 7
  ENDIF
  IF !Empty( AllTrim(::oSQLEmpresas:colonia) )
    UTILPDF ::oUtil 2.70,3.8 SAY AllTrim(::oSQLEmpresas:colonia)+ " CP: "+::oSQLEmpresas:codpos  FONT ::aFonts[5] SIZE 7
  ELSE
    UTILPDF ::oUtil 2.70,3.8 SAY "CP: "+::oSQLEmpresas:codpos  FONT ::aFonts[5] SIZE 7
  ENDIF
  UTILPDF ::oUtil 3.00,3.8 SAY AllTrim(::oSQLEmpresas:municipio)+ " " +AllTrim(::oSQLEmpresas:estado) FONT ::aFonts[5] SIZE 7
  cTelefono:= ""
  IF !Empty(::oSQLEmpresas:email)
     IF ::oSQLEmpresas:email!=NIL
        cTelefono:= AllTrim(::oSQLEmpresas:email)+ " "
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono1)
     IF ::oSQLEmpresas:telefono1!=NIL
        cTelefono+=  "TELEFONOS: "+AllTrim(::oSQLEmpresas:telefono1)
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono2)
     IF ::oSQLEmpresas:telefono2!=NIL
        // Solo si trae digitos (hay registros con ".." en telefono2).
        IF OG_Fac_TieneDigito( ::oSQLEmpresas:telefono2 )
           cTelefono+= IIF( Empty( cTelefono ), "", ",  " ) + AllTrim(::oSQLEmpresas:telefono2)
        ENDIF
     ENDIF
  ENDIF

  UTILPDF ::oUtil 3.30,3.8 SAY cTelefono FONT ::aFonts[5] SIZE 8

  IF ::hCFD["cfdi_comprobante"]=="P"
     UTILPDF ::oUtil 1.32,15 SAY "COMPLEMENTO DE RECEPCIÓN DE PAGOS" FONT ::aFonts[6] SIZE 8
  ELSEIF ::hCFD["cfdi_comprobante"]=="I"
     UTILPDF ::oUtil 1.32,16.00 SAY "Tipo CFDI" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 1.32,17.50 SAY "(I) INGRESO" FONT ::aFonts[6] SIZE 8 COLOR RGB (0/255),(0/255),(185/255)
  ELSEIF ::hCFD["cfdi_comprobante"]=="E"
     UTILPDF ::oUtil 1.32,16.00 SAY "Tipo CFDI" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 1.32,17.50 SAY "(E) EGRESO" FONT ::aFonts[6] SIZE 8 COLOR RGB (0/255),(0/255),(185/1255)
  ELSE
     UTILPDF ::oUtil 1.32,16.7 SAY "..." FONT ::aFonts[6] SIZE 7
  ENDIF
  IF ::hCFD["cfdi_rfc_empresa"]=="MOLG630220BI9"
     UTILPDF ::oUtil 2.10,11.00 SAY "gml.ventas@hotmail.com" FONT ::aFonts[5] SIZE 8
  ENDIF
  UTILPDF ::oUtil 2.10,14.7 SAY "Comprobante Fiscal Digital a Través de Internet" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 2.9,14.7 SAY "Serie del Certificado del Sello Digital del SAT" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.7,14.7 SAY "Serie del Certificado del Sello Digital del Emisor" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.50,15.3 SAY "Fecha,Hora de Emisión y Certificación" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.12,0.8 SAY "Facturado a: " FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 4.95,14.60 SAY "Emisión" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 5.45, 0.8 SAY "Domicilio fiscal" FONT ::aFonts[5] SIZE 7
  IF ::hCFD["cfdi_rfc_cliente"]=="XAXX010101000"
     UTILPDF ::oUtil 4.12,11.00 SAY "INFORMACION GLOBAL" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 4.50,11 SAY "Periocidad" FONT ::aFonts[5] SIZE 7
     UTILPDF ::oUtil 4.85,11 SAY "Meses"      FONT ::aFonts[5] SIZE 7
     UTILPDF ::oUtil 5.20,11 SAY "Año"        FONT ::aFonts[5] SIZE 7

     UTILPDF ::oUtil 4.50,12.35 SAY ::hCFD["cfdi_periocidad"] FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 4.85,12.35 SAY ::hCFD["cfdi_meses"]      FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 5.20,12.35 SAY ::hCFD["cfdi_año"]        FONT ::aFonts[6] SIZE 7
  ENDIF
  UTILPDF ::oUtil 5.45, 2.75 SAY ::hCFD["cfdi_codpos_cliente"] FONT ::aFonts[6] SIZE 7
  IF ::cFolioTicket!=NIL
     IF !Empty(::cFolioTicket) .AND. ::cFolioTicket!="Manual"
        UTILPDF ::oUtil 5.75, 11.55 SAY "Folio de Venta:" FONT ::aFonts[6] SIZE 6
        UTILPDF ::oUtil 5.75, 13.30 SAY ::cFolioTicket FONT ::aFonts[6] SIZE 7
     ENDIF
  ENDIF

  UTILPDF ::oUtil 5.30,14.60 SAY "Certificación" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 5.65,14.60 SAY "Uso de CFDI" FONT ::aFonts[5] SIZE 7

  IF ::oSQLFacturas:FieldExist("ID_VENDEDOR")
     IF ::oSQLFacturas:ID_VENDEDOR!=NIL
        IF ::lExisteVendedor
           UTILPDF ::oUtil 5.75,0.80 SAY "Vendedor" FONT ::aFonts[6] SIZE 7
           cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados WHERE "+;
                       "id_empleado='"+AllTrim(::oSQLFacturas:ID_VENDEDOR)+"'"
           cNombre:= AppData:oMySQLMain:QueryValue(cSQLQuery)
           IF cNombre!=NIL .and. !Empty(cNombre)
              UTILPDF ::oUtil 5.75,2.00 SAY AllTrim(::oSQLFacturas:ID_VENDEDOR)+" "+cNombre FONT ::aFonts[6] SIZE 7
           ENDIF
        ENDIF
     ENDIF
  ENDIF
  IF ::oSQLFacturas:DIAS_CREDITO!=NIL
     IF ::oSQLFacturas:DIAS_CREDITO>0
        UTILPDF ::oUtil 5.75,6.00 SAY "Días crédito: "+AllTrim(Str(::oSQLFacturas:DIAS_CREDITO))+ ;
                                      " Días. Vencimiento: "+;
                                      DToC(::oSQLFacturas:FECHA_FACTURA+::oSQLFacturas:DIAS_CREDITO) ;
                                      FONT ::aFonts[6] SIZE 7
     ENDIF
  ENDIF

  ::CMSAYRECT(4.35, 0.8, cDomiCliente, ::aFonts[5], 7,,,,,4.35,0.80,5.25,14.00,1)

  UTILPDF ::oUtil 4.12, 2.8 SAY ::hCFD["cfdi_rfc_cliente"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 4.55, 0.8 SAY ::hCFD["cfdi_nombre_cliente"] FONT ::aFonts[6] SIZE 9
  // @ 45, 5 TO 57.5, 140 TEXTBOX hb_OEMToANSI( cDomCliente )  JUSTIFY APS_LEFT SIZE 10 THICKNESS 0 FONT "Consolas"


  UTILPDF ::oUtil 4.08, 5.75 SAY "Regimen fiscal" FONT ::aFonts[5] SIZE 6
  // ::CMSAYRECT(3.5, 7.25,::hCFD["cfdi_regimen_cliente"], ::aFonts[6], 7,,,,,4.08,7.25,4.0,14.00,1)
  UTILPDF ::oUtil 4.08, 7.25 SAY ::hCFD["cfdi_regimen_cliente"] FONT ::aFonts[6] SIZE 6

  UTILPDF ::oUtil 2.50,14.8 SAY ::hCFD["cfdi_uuid"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 3.33,16.0 SAY ::hCFD["cfdi_certi_sat"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 4.13,16.0 SAY ::hCFD["cfdi_certi_cfd"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 4.95,16.7 SAY ::hCFD["cfdi_fecha"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 5.30,16.7 SAY ::hCFD["cfdi_fecha_timbre"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 5.65,16.7 SAY ::hCFD["cfdi_uso_cliente"] FONT ::aFonts[6] SIZE 8

  UTILPDF ::oUtil 6.05, 0.6 SAY "Clave" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.3, 0.6 SAY "Prod/Serv" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.05, 1.75 SAY "Número" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.3, 1.75 SAY "Identificación" FONT ::aFonts[6] SIZE 6

  UTILPDF ::oUtil 6.05, 3.75 SAY "Clave" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil  6.3, 3.75 SAY "Unidad" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.2, 12.00 SAY "Cantidad" FONT ::aFonts[6] SIZE 7
  IF ::cEsComplemento=="SI"
     UTILPDF ::oUtil 6.2,  5.00 SAY "Descripción" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 6.2,  6.50 SAY "Forma de Pago" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 6.2, 13.50 SAY "Importe Pago" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 6.2, 15.50 SAY "Moneda" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 6.2, 17.00 SAY "Fecha de Pago" FONT ::aFonts[6] SIZE 7
  ELSE
     UTILPDF ::oUtil 6.2, 5.00 SAY "Descripción del Concepto" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 6.05, 13.30 SAY "Valor" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 6.3, 13.30 SAY "Unitario" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 6.2, 14.80 SAY "Importe" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 6.2, 16.00 SAY "Descuento" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 6.2, 17.27 SAY "SubTotal" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 6.2, 18.45 SAY "Importe IVA" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 6.2, 19.95 SAY "T o t a l" FONT ::aFonts[6] SIZE 7
  ENDIF

RETURN NIL

*********************************************************************
METHOD Head_Factura_Bonito() CLASS TFacturaPDF
*********************************************************************
  LOCAL cDomEmpresa,cTelefono,cColEmpresa,cMunEmpresa,cEdoEmpresa,cNombre
  LOCAL cMunCliente,cEdoCliente,cColCliente,cSQLQuery,cFileBMP
  LOCAl oSQLClientes,cDomiCliente,cNombreCliente

  IF ::oSQLFacturas:ID_CLIENTE!=NIL
     IF !Empty( AllTrim( ::oSQLFacturas:ID_CLIENTE ) )
        cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "' AND "+;
                     "id_cliente='" + AllTrim( ::oSQLFacturas:ID_CLIENTE ) + "'"
     ELSE
        IF ::oSQLFacturas:RFC_CLIENTE!=NIL
           cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
        ELSE
           cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='XAXX010101000'"
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLFacturas:RFC_CLIENTE!=NIL
        cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
     ELSE
        cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                     "nif='XAXX010101000'"
     ENDIF
  ENDIF
  oSQLClientes:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLClientes:nCursorLocation:= adUseClient
  oSQLClientes:nCursorType:= adOpenDynamic
  oSQLClientes:nLockType:= adLockOptimistic
  oSQLClientes:OPen()

  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AllTrim(AppData:oMySQLMain:QueryValue( cSQLQuery ))

  cDomEmpresa:= ""
  cColEmpresa:=""
  cMunCliente:=""
  cEdoCliente:=""
  cDomiCliente:=""
  cColCliente:=""
  cEdoEmpresa:=""

  /*
  IF oSQLClientes:id_cliente!=NIL
     cDomiCliente:= oSQLClientes:nombre_cliente + Space(10) + " Cliente No. " +AllTrim(oSQLClientes:id_cliente)
  ELSE
    IF oSQLClientes:nombre_cliente!=NIL
       cDomiCliente:= oSQLClientes:nombre_cliente
    ENDIF
  ENDIF
  */

  IF oSQLClientes:domicilio != NIL
     IF !Empty( AllTrim(oSQLClientes:domicilio) )
        cDomiCliente+= AllTrim(oSQLClientes:domicilio)
     ENDIF
  ENDIF

  IF oSQLClientes:COLONIA != NIL
     IF !Empty( AllTrim(oSQLClientes:COLONIA) )
        cDomiCliente+= " " + AllTrim(oSQLClientes:COLONIA)
        IF oSQLClientes:COD_POSTAL != NIL
           IF !Empty(oSQLClientes:COD_POSTAL)
              cDomiCliente+= " C.P. " + AllTrim(oSQLClientes:COD_POSTAL) + " "
           ENDIF
        ENDIF
     ENDIF
  ENDIF

  IF oSQLClientes:LOCALIDAD != NIL
     IF !Empty(AllTrim(oSQLClientes:LOCALIDAD))
        cDomiCliente+= " " + AllTrim(oSQLClientes:LOCALIDAD)
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ELSE
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO) // EL BUENOI
           ENDIF
        ENDIF
     ENDIF
  ELSE
     IF oSQLClientes:MUNICIPIO!=NIL
        IF !Empty(oSQLClientes:MUNICIPIO)
           cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
        ENDIF
     ENDIF
  ENDIF

  IF oSQLClientes:ESTADO!=NIL
     IF !Empty(oSQLClientes:ESTADO)
        // Coma entre municipio y estado (salia "TEAPATABASCO").
        cDomiCliente+= IIF( Empty( cDomiCliente ) .OR. Right( cDomiCliente, 1 ) == Chr(10), "", ", " ) + AllTrim(oSQLClientes:ESTADO)
     ENDIF
  ENDIF

  IF oSQLClientes:PAIS!=NIL
     IF !Empty(oSQLClientes:PAIS)
        cDomiCliente+= " " + AllTrim(oSQLClientes:PAIS)
     ELSE
        cDomiCliente+= ""
     ENDIF
  ELSE
     cDomiCliente+= ""
  ENDIF

  cTelefono:=""

  IF ::oSQLEmpresas:telefono1 != NIL
     IF !Empty( AllTrim( ::oSQLEmpresas:telefono1 ) )
        IF ::oSQLEmpresas:telefono2 != NIL
           IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
              cTelefono+=  "Teléfonos: "+AllTrim( ::oSQLEmpresas:telefono1 ) +  " " + AllTrim( ::oSQLEmpresas:telefono2 )
           ENDIF
        ELSE
           cTelefono+= "Teléfonos: "+AllTrim( ::oSQLEmpresas:telefono1 )
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLEmpresas:telefono2 != NIL
        IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
           cTelefono+=  AllTrim( ::oSQLEmpresas:telefono2 )
        ENDIF
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  cFileBMP:= AllTrim(STRTRAN( cFileBMP, "\", "/" ))

  IF Hb_FileExists( cFileBMP )
     UTILPDF ::oUtil 0.35,0.5 IMAGE (cFileBMP) SIZE 3.0,2.5 JPG
  ELSE
     cFileBMP:= STRTRAN(Application:cDirectory+"Bitmaps/logo.jpg", "\", "/" )
     IF Hb_FileExists(cFileBMP)
        UTILPDF ::oUtil 0.35,0.5 IMAGE Application:cDirectory+"/Bitmaps/logo.jpg" SIZE 3.0,2.5 JPG
     ENDIF
  ENDIF
  /*
  cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"tipocfdi.jpg"
  ::oUtil:SayImage( 0.52,14.00, 0.50, 0.45, cFileBMP, .T., .F. )
  */
  cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"pagos.jpg"
  ::oUtil:SayImage( 3.10, 15.50, 0.90, 0.75, cFileBMP, .T., .F. )

  cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"numero.jpg"
  ::oUtil:SayImage( 0.60,18.70, 0.45, 0.40, cFileBMP, .T., .F. )

  cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"domicilio.jpg"
  ::oUtil:SayImage( 2.33, 3.35, 0.60, 0.45, cFileBMP, .T., .F. )

  UTILPDF ::oUtil LINEA 0.50,12.50 TO 0.50,21.50 WITDH 1 COLOR (128/255),(128/255),(0/255)
  UTILPDF ::oUtil LINEA 1.08,12.50 TO 1.08,21.50 WITDH 1 COLOR (128/255),(128/255),(0/255)

  UTILPDF ::oUtil LINEA 3.47,14.00 TO 3.47,15.35 WITDH 1 COLOR (128/255),(128/255),(0/255) // Pagos
  UTILPDF ::oUtil LINEA 3.47,19.85 TO 3.47,21.50 WITDH 1 COLOR (128/255),(128/255),(0/255) // Pagos

  IF !Empty( AllTrim(::oSQLEmpresas:colonia) )
    cDomEmpresa+= AllTrim(::oSQLEmpresas:colonia)+ " CP: "+::oSQLEmpresas:codpos
  ELSE
    cDomEmpresa+= "CP: "+::oSQLEmpresas:codpos
  ENDIF
  cDomEmpresa+= "  "+ AllTrim(::oSQLEmpresas:municipio)+ ", " +AllTrim(::oSQLEmpresas:estado)
  cTelefono:= ""
  IF !Empty(::oSQLEmpresas:telefono1)
     IF ::oSQLEmpresas:telefono1!=NIL
        cTelefono+=  AllTrim(::oSQLEmpresas:telefono1)
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono2)
     IF ::oSQLEmpresas:telefono2!=NIL
        // Solo si trae digitos (hay registros con ".." en telefono2).
        IF OG_Fac_TieneDigito( ::oSQLEmpresas:telefono2 )
           cTelefono+= IIF( Empty( cTelefono ), "", ",  " ) + AllTrim(::oSQLEmpresas:telefono2)
        ENDIF
     ENDIF
  ENDIF

  IF ::hCFD["cfdi_rfc_empresa"]=="MOEL950228RS9" .OR. ::hCFD["cfdi_rfc_empresa"]=="MOEC900220Q87"
     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"clientes.jpg"
     ::oUtil:SayImage( 3.25, 0.25, 0.60, 0.50, cFileBMP, .T., .F. )

     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"whatsapp.jpg"
     ::oUtil:SayImage( 2.83,4.0, 0.27, 0.30, cFileBMP, .T., .F. )

     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"arroba.jpg"
     ::oUtil:SayImage( 2.83,7.50, 0.27, 0.30, cFileBMP, .T., .F. )

     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"uuid.jpg"
     ::oUtil:SayImage( 1.18,12.85, 0.90,1.00, cFileBMP, .T., .F. )

     UTILPDF ::oUtil LINEA 3.17,0.10 TO 3.17,12.50 WITDH 1 COLOR (128/255),(128/255),(0/255) // CLIENTE
     UTILPDF ::oUtil LINEA 5.05,0.10 TO 5.05,21.50 WITDH 1 COLOR (128/255),(128/255),(0/255)
     UTILPDF ::oUtil BOX 5.45,0.25 TO 6.00, 21.2 FILLRGB (201/255),(201/255),(201/255)

     UTILPDF ::oUtil 3.45,1.00 SAY "R.F.C. Receptor:"  FONT ::aFonts[5] SIZE 7
     UTILPDF ::oUtil 3.45,9.50 SAY "Domicilio fiscal:" FONT ::aFonts[5] SIZE 7
     UTILPDF ::oUtil 4.58,0.25 SAY "Régimen Fiscal:"   FONT ::aFonts[5] SIZE 7
     UTILPDF ::oUtil 4.90,0.25 SAY "Uso del CFDI:"     FONT ::aFonts[5] SIZE 7
     // RECEpTOR
     UTILPDF ::oUtil 3.45,3.00 SAY ::hCFD["cfdi_rfc_cliente"] FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 3.45,11.25 SAY ::hCFD["cfdi_codpos_cliente"] FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 3.75,1.00 SAY ::hCFD["cfdi_nombre_cliente"] FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 4.58,2.25 SAY ::hCFD["cfdi_regimen_cliente"] FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 4.90,2.00 SAY ::hCFD["cfdi_uso_cliente"] FONT ::aFonts[6] SIZE 7

     UTILPDF ::oUtil 5.70, 0.6 SAY "Clave" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 5.90, 0.6 SAY "Prod/Serv" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 5.70, 1.75 SAY "Número" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 5.90, 1.75 SAY "Identificación" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 5.70, 3.75 SAY "Clave" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 5.90, 3.75 SAY "Unidad" FONT ::aFonts[6] SIZE 6
     IF !::lColumnasCFDI
        UTILPDF ::oUtil 5.70, 13.30 SAY "Valor" FONT ::aFonts[6] SIZE 7      // Arriba
        UTILPDF ::oUtil 5.90, 13.30 SAY "Unitario" FONT ::aFonts[6] SIZE 7   // Abajo
        UTILPDF ::oUtil 5.79, 12.00 SAY "Cantidad" FONT ::aFonts[6] SIZE 7
     ENDIF
     UTILPDF ::oUtil 5.79, 5.00 SAY "Descripción del Concepto" FONT ::aFonts[6] SIZE 7
     IF ::lColumnasCFDI
        OG_Fac_Titulos( Self, 5.70, 5.90, 5.79, 7 )
     ELSE
        UTILPDF ::oUtil 5.79, 14.80 SAY "Importe" FONT ::aFonts[6] SIZE 7
        UTILPDF ::oUtil 5.79, 16.00 SAY "Descuento" FONT ::aFonts[6] SIZE 6
        UTILPDF ::oUtil 5.79, 17.27 SAY "SubTotal" FONT ::aFonts[6] SIZE 7
        UTILPDF ::oUtil 5.79, 18.45 SAY "Importe IVA" FONT ::aFonts[6] SIZE 6
        UTILPDF ::oUtil 5.79, 19.95 SAY "T o t a l" FONT ::aFonts[6] SIZE 7
     ENDIF

     IF ::oSQLEmpresas:FieldExist("domicilio")
        UTILPDF ::oUtil 2.55,4.0 SAY AllTrim(::oSQLEmpresas:domicilio) FONT ::aFonts[5] SIZE 6
     ELSE
        UTILPDF ::oUtil 2.55,4.0 SAY AllTrim(::oSQLEmpresas:calle) FONT ::aFonts[5] SIZE 6
     ENDIF

     IF !Empty(::oSQLEmpresas:email)
        IF ::oSQLEmpresas:email!=NIL
           UTILPDF ::oUtil 3.07,7.90 SAY ::oSQLEmpresas:email FONT ::aFonts[5] SIZE 7
        ENDIF
     ENDIF
     UTILPDF ::oUtil 2.80,4.0 SAY cDomEmpresa FONT ::aFonts[5] SIZE 6
     UTILPDF ::oUtil 3.07,4.35 SAY cTelefono FONT ::aFonts[5] SIZE 6

     ::CMSAYRECT(3.83, 1.0, cDomiCliente, ::aFonts[5], 6,,,,,3.83,1.0,5.25,18.00,1)

  ELSE
     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"clientes.jpg"
     ::oUtil:SayImage( 3.50, 0.25, 0.60, 0.68, cFileBMP, .T., .F. )

     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"whatsapp.jpg"
     ::oUtil:SayImage( 2.90,4.0, 0.27, 0.30, cFileBMP, .T., .F. )

     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"arroba.jpg"
     ::oUtil:SayImage( 2.90,7.50, 0.27, 0.30, cFileBMP, .T., .F. )
     /*
     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"uuid.jpg"
     ::oUtil:SayImage( 1.25,12.50, 1.15,1.25, cFileBMP, .T., .F. )
     */
     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"uuid.jpg"
     ::oUtil:SayImage( 1.25,12.85, 0.90,1.00, cFileBMP, .T., .F. )

     cNombreCliente:= ::hCFD["cfdi_nombre_cliente"]

     UTILPDF ::oUtil LINEA 3.27,0.90 TO 3.27,12.50 WITDH 1 COLOR (128/255),(128/255),(0/255) // CLIENTE
     UTILPDF ::oUtil LINEA 5.10,0.10 TO 5.10,21.50 WITDH 1 COLOR (128/255),(128/255),(0/255) // LINE UP CONCEPTO
     UTILPDF ::oUtil LINEA 5.75,0.10 TO 5.75,21.50 WITDH 1 COLOR (128/255),(128/255),(0/255) // LINE DOWN CONCEPTO

     UTILPDF ::oUtil BOX 5.15,0.25 TO 5.70, 21.2 FILLRGB (201/255),(201/255),(201/255)

     UTILPDF ::oUtil 3.60,1.00 SAY "R.F.C. Receptor:"  FONT ::aFonts[5] SIZE 7
     UTILPDF ::oUtil 3.60,5.65 SAY "Domicilio fiscal:" FONT ::aFonts[5] SIZE 7
     UTILPDF ::oUtil 4.68,0.25 SAY "Régimen Fiscal:"   FONT ::aFonts[5] SIZE 7
     UTILPDF ::oUtil 4.95,0.25 SAY "Uso del CFDI:"     FONT ::aFonts[5] SIZE 7

     UTILPDF ::oUtil 3.60,3.00 SAY ::hCFD["cfdi_rfc_cliente"] FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 3.60,7.50 SAY ::hCFD["cfdi_codpos_cliente"] FONT ::aFonts[6] SIZE 7
     IF Len(AllTrim(cNombreCliente))>80
        ::CMSAYRECT(3.65, 1.0, cNombreCliente, ::aFonts[6], 7,,,,,3.65,1.0,5.00,13.00,1)
     ELSE
        UTILPDF ::oUtil 3.89,1.00 SAY cNombreCliente FONT ::aFonts[6] SIZE 7
     ENDIF
     UTILPDF ::oUtil 4.68,2.25 SAY ::hCFD["cfdi_regimen_cliente"] FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil 4.95,2.00 SAY ::hCFD["cfdi_uso_cliente"] FONT ::aFonts[6] SIZE 7

     UTILPDF ::oUtil 5.40, 0.6 SAY "Clave" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 5.60, 0.6 SAY "Prod/Serv" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 5.40, 1.75 SAY "Número" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 5.60, 1.75 SAY "Identificación" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 5.40, 3.75 SAY "Clave" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 5.60, 3.75 SAY "Unidad" FONT ::aFonts[6] SIZE 6
     IF !::lColumnasCFDI
        UTILPDF ::oUtil 5.40, 13.30 SAY "Valor" FONT ::aFonts[6] SIZE 6      // Arriba
        UTILPDF ::oUtil 5.60, 13.30 SAY "Unitario" FONT ::aFonts[6] SIZE 6   // Abajo
        UTILPDF ::oUtil 5.47, 12.00 SAY "Cantidad" FONT ::aFonts[6] SIZE 6
     ENDIF
     UTILPDF ::oUtil 5.47, 5.00 SAY "Descripción del Concepto" FONT ::aFonts[6] SIZE 6
     IF ::lColumnasCFDI
        OG_Fac_Titulos( Self, 5.40, 5.60, 5.47, 6 )
     ELSE
        UTILPDF ::oUtil 5.47, 14.80 SAY "Importe" FONT ::aFonts[6] SIZE 6
        UTILPDF ::oUtil 5.47, 16.00 SAY "Descuento" FONT ::aFonts[6] SIZE 6
        UTILPDF ::oUtil 5.47, 17.27 SAY "SubTotal" FONT ::aFonts[6] SIZE 6
        UTILPDF ::oUtil 5.47, 18.45 SAY "Importe IVA" FONT ::aFonts[6] SIZE 6
        UTILPDF ::oUtil 5.47, 19.95 SAY "T o t a l" FONT ::aFonts[6] SIZE 6
     ENDIF

     IF ::oSQLEmpresas:FieldExist("domicilio")
        UTILPDF ::oUtil 2.58,4.0 SAY AllTrim(::oSQLEmpresas:domicilio) FONT ::aFonts[5] SIZE 6
     ELSE
        UTILPDF ::oUtil 2.58,4.0 SAY AllTrim(::oSQLEmpresas:calle) FONT ::aFonts[5] SIZE 6
     ENDIF

     UTILPDF ::oUtil 2.83,4.0 SAY cDomEmpresa FONT ::aFonts[5] SIZE 6
     UTILPDF ::oUtil 3.17,4.35 SAY cTelefono FONT ::aFonts[5] SIZE 6
     IF !Empty(::oSQLEmpresas:email)
        IF ::oSQLEmpresas:email!=NIL
           UTILPDF ::oUtil 3.17,7.90 SAY ::oSQLEmpresas:email FONT ::aFonts[5] SIZE 7
        ENDIF
     ENDIF

     ::CMSAYRECT(3.97,1.00, cDomiCliente, ::aFonts[5], 6,,,,,3.97,1.00,5.25,18.00,1)

  ENDIF
  UTILPDF ::oUtil 1.65, 3.50 SAY "R.F.C Emisor:" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 1.95, 3.50 SAY "Lugar de Expedición:" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 2.25, 3.50 SAY "Régimen fiscal" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 1.40,14.00 SAY "Fecha de Emisión" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 1.80,14.00 SAY "Folio CFDI" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 2.20,14.00 SAY "Fecha de Certificación" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 2.60,14.00 SAY "Certificado Digital del SAT" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.00,14.00 SAY "Certificado Digital del Emisor" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 3.55,16.50 SAY "Información del Pago" FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 4.05,14.00 SAY "Método de Pago:" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.35,14.00 SAY "Forma de Pago:"  FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.65,14.00 SAY "Tipo de Moneda:" FONT ::aFonts[5] SIZE 7
  IF !( ::hCFD["cfdi_comprobante"]=="E" )  // Egreso: sin condicion de pago
     UTILPDF ::oUtil 4.95,14.00 SAY "Condición pago:" FONT ::aFonts[5] SIZE 7
  ENDIF

  IF ::hCFD["cfdi_comprobante"]=="P"
     UTILPDF ::oUtil 0.90,14.70 SAY "Complemento de recepción de pagos" FONT ::aFonts[6] SIZE 8
  ELSEIF ::hCFD["cfdi_comprobante"]=="I"
     UTILPDF ::oUtil 0.90,15.75 SAY "(I) Ingreso" FONT ::aFonts[6] SIZE 10 COLOR RGB (0/255),(0/255),(185/255)
  ELSEIF ::hCFD["cfdi_comprobante"]=="E"
     UTILPDF ::oUtil 0.90,14.70 SAY "(E) Egreso" FONT ::aFonts[6] SIZE 10 COLOR RGB (0/255),(0/255),(185/1255)
  ELSE
     UTILPDF ::oUtil 0.90,14.70 SAY "..." FONT ::aFonts[6] SIZE 10
  ENDIF
  IF ::hCFD["cfdi_rfc_empresa"]=="MOLG630220BI9" .OR. ::hCFD["cfdi_rfc_empresa"]=="MOEL950228RS9"
     UTILPDF ::oUtil 0.90, 19.30 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[6] SIZE 9 COLOR RGB (150/255),(0/255),(0/255)
  ELSE
     UTILPDF ::oUtil 0.90, 19.30 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[6] SIZE 9 // COLOR RGB (150/255),(0/255),(0/255)
  ENDIF

  IF ::hCFD["cfdi_rfc_empresa"]=="MOLG630220BI9" .OR. ::hCFD["cfdi_rfc_empresa"]=="MOEL950228RS9"
     UTILPDF ::oUtil 0.90, 19.30 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[6] SIZE 9 COLOR RGB (150/255),(0/255),(0/255)
  ELSE
     UTILPDF ::oUtil 0.90, 19.30 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[6] SIZE 9 // COLOR RGB (150/255),(0/255),(0/255)
  ENDIF
  // Documento timbrado impreso desde la BD porque no hay XML.
  OG_Fac_MarcaVistaPrevia( Self )
  IF ::lSinXML
     UTILPDF ::oUtil 0.95, 11.50 SAY "Reimpresión sin XML" FONT ::aFonts[5] SIZE 7 COLOR RGB (150/255),(0/255),(0/255)
  ENDIF
  // Rows_Factura llena nHojas; los demas formatos lo dejan en 0.
  IF ::nHojas > 0
     UTILPDF ::oUtil 0.50, 19.30 SAY "Hoja " + hb_NToS( ::nHoja ) + " de " + hb_NToS( ::nHojas ) FONT ::aFonts[5] SIZE 7
  ENDIF
  UTILPDF ::oUtil 0.95,3.5 SAY ::cNombreComercial FONT ::aFonts[6] SIZE 12
  UTILPDF ::oUtil 1.30,3.5 SAY ::hCFD["cfdi_nombre_empresa"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 1.65,5.25 SAY ::hCFD["cfdi_rfc_empresa"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.25,5.25 SAY ::hCFD["cfdi_regimen"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 1.95,5.95 SAY ::hCFD["cfdi_lugar_exp"] FONT ::aFonts[6] SIZE 7

  UTILPDF ::oUtil 1.40,17.50 SAY OG_Pagos_FechaHead( ::hCFD["cfdi_fecha"], .T. ) FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 1.80,15.50 SAY ::hCFD["cfdi_uuid"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.20,17.50 SAY OG_Pagos_FechaHead( ::hCFD["cfdi_fecha_timbre"], .T. ) FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.60,17.50 SAY ::hCFD["cfdi_certi_sat"] FONT ::aFonts[6] SIZE 8 // Sello Digital SAT
  UTILPDF ::oUtil 3.00,17.50 SAY ::hCFD["cfdi_certi_cfd"] FONT ::aFonts[6] SIZE 8  //Certificado Emisor

  UTILPDF ::oUtil 4.05,16.00 SAY ::hCFD["cfdi_metodo_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 4.35,16.00 SAY ::hCFD["cfdi_forma_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 4.65,16.00 SAY "MXN" FONT ::aFonts[6] SIZE 7
  IF !( ::hCFD["cfdi_comprobante"]=="E" )  // Egreso: sin condicion de pago
     UTILPDF ::oUtil 4.95,16.00 SAY ::hCFD["cfdi_condicion_pago"] FONT ::aFonts[6] SIZE 7
  ENDIF
  /*
  IF ::oSQLEmpresas:FieldExist("sucursal")
     IF ::oSQLEmpresas:sucursal!=NIL .AND. !Empty(::oSQLEmpresas:sucursal)
        UTILPDF ::oUtil 2.00,10.00 SAY "SUCURSAL" FONT ::aFonts[6] SIZE 7
        ::CMSAYRECT(2, 10, AllTrim(::oSQLEmpresas:sucursal), ::aFonts[5], 6,,,,,2.35,10,3.50,14,1)
     ENDIF
  ENDIF
  */
  IF ::hCFD["cfdi_rfc_cliente"]=="XAXX010101000"
     IF ::hCFD["cfdi_periocidad"]!=NIL .AND. !Empty(::hCFD["cfdi_periocidad"])
        UTILPDF ::oUtil 3.55,11.00 SAY "INFORMACION GLOBAL" FONT ::aFonts[6] SIZE 7
        UTILPDF ::oUtil 3.93,11 SAY "Periocidad" FONT ::aFonts[5] SIZE 7
        UTILPDF ::oUtil 4.28,11 SAY "Meses"      FONT ::aFonts[5] SIZE 7
        UTILPDF ::oUtil 4.63,11 SAY "Año"        FONT ::aFonts[5] SIZE 7
        UTILPDF ::oUtil 3.93,12.35 SAY ::hCFD["cfdi_periocidad"] FONT ::aFonts[6] SIZE 7
        UTILPDF ::oUtil 4.28,12.35 SAY ::hCFD["cfdi_meses"]      FONT ::aFonts[6] SIZE 7
        UTILPDF ::oUtil 4.63,12.35 SAY ::hCFD["cfdi_año"]        FONT ::aFonts[6] SIZE 7
     ENDIF
  ENDIF

  // Egreso (nota de credito): sin Folio Venta.
  IF ::cFolioTicket!=NIL .AND. !( ::hCFD["cfdi_comprobante"]=="E" )
     IF !Empty(::cFolioTicket) .AND. ::cFolioTicket!="Manual"
        IF ::hCFD["cfdi_rfc_empresa"]=="MOEL950228RS9" .OR. ::hCFD["cfdi_rfc_empresa"]=="MOEC900220Q87"
           UTILPDF ::oUtil 5.35, 11.0 SAY "Folio Venta:" FONT ::aFonts[5] SIZE 6
           UTILPDF ::oUtil 5.35, 12.25 SAY ::cFolioTicket FONT ::aFonts[6] SIZE 6
        ELSE
           // Arriba de la linea de titulos (5.10): en 5.35 se encimaba con "Cantidad".
           UTILPDF ::oUtil 4.95, 10.00 SAY "Folio Venta:" FONT ::aFonts[5] SIZE 6
           UTILPDF ::oUtil 4.95, 11.25 SAY ::cFolioTicket FONT ::aFonts[6] SIZE 6
        ENDIF
     ENDIF
  ENDIF

  IF ::hCFD["cfdi_rfc_empresa"]=="MOEL950228RS9"  .AND. ::hCFD["cfdi_rfc_cliente"]!="XAXX010101000"
     IF ::oSQLFacturas:FieldExist("ID_VENDEDOR")
        IF ::oSQLFacturas:ID_VENDEDOR!=NIL
           IF ::lExisteVendedor
              UTILPDF ::oUtil 5.35,0.25 SAY "Vendedor" FONT ::aFonts[5] SIZE 7
              cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados WHERE "+;
                          "id_empleado='"+AllTrim(::oSQLFacturas:ID_VENDEDOR)+"'"
              cNombre:= AppData:oMySQLMain:QueryValue(cSQLQuery)
              IF cNombre!=NIL .and. !Empty(cNombre)
                 UTILPDF ::oUtil 5.35,1.50 SAY AllTrim(::oSQLFacturas:ID_VENDEDOR)+" "+cNombre FONT ::aFonts[6] SIZE 7
              ENDIF
           ENDIF
        ENDIF
     ENDIF
     IF ::oSQLFacturas:DIAS_CREDITO!=NIL
        IF ::oSQLFacturas:DIAS_CREDITO>0
           IF ::lExisteVendedor
              UTILPDF ::oUtil 5.35,6.00 SAY "Días crédito:" FONT ::aFonts[5] SIZE 7
              UTILPDF ::oUtil 5.35,8.00 SAY "Vencimiento:" FONT ::aFonts[5] SIZE 7
           ELSE
              UTILPDF ::oUtil 5.35,0.25 SAY "Días crédito:" FONT ::aFonts[5] SIZE 7
              UTILPDF ::oUtil 5.35,8.00 SAY "Vencimiento:" FONT ::aFonts[5] SIZE 7
           ENDI
           UTILPDF ::oUtil 5.35,7.50 SAY AllTrim(Transform(::oSQLFacturas:DIAS_CREDITO,'999')) FONT ::aFonts[6] SIZE 7
           UTILPDF ::oUtil 5.35,9.50 SAY DToC(::oSQLFacturas:FECHA_FACTURA+::oSQLFacturas:DIAS_CREDITO) FONT ::aFonts[6] SIZE 7

        ENDIF
     ENDIF
     UTILPDF ::oUtil 4.95,10.00 SAY "Cliente No." FONT ::aFonts[5] SIZE 7
     UTILPDF ::oUtil 4.95,11.25 SAY ::oSQLFacturas:id_cliente FONT ::aFonts[6] SIZE 7
  ENDIF

  IF ::hCFD["cfdi_rfc_empresa"]=="MOEC900220Q87" .AND. ::hCFD["cfdi_rfc_cliente"]!="XAXX010101000"
     /*
     UTILPDF ::oUtil 0.5,  1.00 SAY "Favor de realizar su pago poniendo como referencia su Número de Cliente" ;
             FONT ::aFonts[2] SIZE 7 COLOR RGB 86/255,86/255,86/255
     UTILPDF ::oUtil 0.5+0.30, 1.00 SAY "B A N C O M E R:" FONT ::aFonts[2] SIZE 7 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 3.50 SAY "NOMBRE" FONT ::aFonts[2] SIZE 8 COLOR RGB 202/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 10.00 SAY "CUENTA:" FONT ::aFonts[2] SIZE 8 COLOR RGB 202/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 15.25 SAY "CLABE:" FONT ::aFonts[2] SIZE 8 COLOR RGB 202/255,0/255,0/255

     UTILPDF ::oUtil 0.5+0.30, 4.75 SAY "GUTEMBER MORENO LAZARO" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 11.25 SAY "0108217351" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil 0.5+0.30, 16.50 SAY "0121 0000 1082 1735 12" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255
     */
  ENDIF

  // ::CMSAYRECT(4.35, 0.8, cDomiCliente, ::aFonts[5], 7,,,,,4.35,0.80,5.25,14.00,1)

RETURN NIL

*********************************************************************
METHOD Head_Pagos_Bonito( lContinua ) CLASS TFacturaPDF
*********************************************************************
  LOCAL cDomEmpresa,cTelefono,cColEmpresa,cMunEmpresa,cEdoEmpresa,cNombre
  LOCAL cMunCliente,cEdoCliente,cColCliente,cSQLQuery,cFileBMP
  LOCAl oSQLClientes,cDomiCliente

  // Documento timbrado impreso desde la BD porque no hay XML.
  OG_Fac_MarcaVistaPrevia( Self )
  IF ::lSinXML
     UTILPDF ::oUtil 0.40, 12.80 SAY "Reimpresión sin XML" FONT ::aFonts[5] SIZE 7 COLOR RGB (150/255),(0/255),(0/255)
  ENDIF
  // lContinua: hoja 2 en adelante del complemento; sin el renglon de conceptos.
  IF ValType( lContinua ) != "L"
     lContinua := .F.
  ENDIF

  IF ::oSQLFacturas:ID_CLIENTE!=NIL
     IF !Empty( AllTrim( ::oSQLFacturas:ID_CLIENTE ) )
        cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "' AND "+;
                     "id_cliente='" + AllTrim( ::oSQLFacturas:ID_CLIENTE ) + "'"
     ELSE
        IF ::oSQLFacturas:RFC_CLIENTE!=NIL
           cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
        ELSE
           cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='XAXX010101000'"
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLFacturas:RFC_CLIENTE!=NIL
        cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
     ELSE
        cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                     "nif='XAXX010101000'"
     ENDIF
  ENDIF
  oSQLClientes:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLClientes:nCursorLocation:= adUseClient
  oSQLClientes:nCursorType:= adOpenDynamic
  oSQLClientes:nLockType:= adLockOptimistic
  oSQLClientes:OPen()

  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AllTrim(AppData:oMySQLMain:QueryValue( cSQLQuery ))

  cDomEmpresa:= ""
  cColEmpresa:=""
  cMunCliente:=""
  cEdoCliente:=""
  cDomiCliente:=""
  cColCliente:=""
  cEdoEmpresa:=""

  /*
  IF oSQLClientes:id_cliente!=NIL
     cDomiCliente:= oSQLClientes:nombre_cliente + Space(10) + " Cliente No. " +AllTrim(oSQLClientes:id_cliente)
  ELSE
    IF oSQLClientes:nombre_cliente!=NIL
       cDomiCliente:= oSQLClientes:nombre_cliente
    ENDIF
  ENDIF
  */

  IF oSQLClientes:domicilio != NIL
     IF !Empty( AllTrim(oSQLClientes:domicilio) )
        cDomiCliente+= CRLF+AllTrim(oSQLClientes:domicilio)
     ENDIF
  ENDIF

  IF oSQLClientes:COLONIA != NIL
     IF !Empty( AllTrim(oSQLClientes:COLONIA) )
        cDomiCliente+= " " + AllTrim(oSQLClientes:COLONIA)
        IF oSQLClientes:COD_POSTAL != NIL
           IF !Empty(oSQLClientes:COD_POSTAL)
              cDomiCliente+= " C.P. " + AllTrim(oSQLClientes:COD_POSTAL) + " "
           ENDIF
        ENDIF
     ENDIF
  ENDIF

  IF oSQLClientes:LOCALIDAD != NIL
     IF !Empty(AllTrim(oSQLClientes:LOCALIDAD))
        cDomiCliente+= CRLF + AllTrim(oSQLClientes:LOCALIDAD)
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= " " + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ELSE
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ENDIF
  ELSE
     IF oSQLClientes:MUNICIPIO!=NIL
        IF !Empty(oSQLClientes:MUNICIPIO)
           cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
        ENDIF
     ENDIF
  ENDIF

  IF oSQLClientes:ESTADO!=NIL
     IF !Empty(oSQLClientes:ESTADO)
        cDomiCliente+= " " + AllTrim(oSQLClientes:ESTADO)
     ENDIF
  ENDIF

  IF oSQLClientes:PAIS!=NIL
     IF !Empty(oSQLClientes:PAIS)
        cDomiCliente+= " " + AllTrim(oSQLClientes:PAIS)
     ELSE
        cDomiCliente+= ""
     ENDIF
  ELSE
     cDomiCliente+= ""
  ENDIF

  cTelefono:=""

  IF ::oSQLEmpresas:telefono1 != NIL
     IF !Empty( AllTrim( ::oSQLEmpresas:telefono1 ) )
        IF ::oSQLEmpresas:telefono2 != NIL
           IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
              cTelefono+=  "Teléfonos: "+AllTrim( ::oSQLEmpresas:telefono1 ) +  " " + AllTrim( ::oSQLEmpresas:telefono2 )
           ENDIF
        ELSE
           cTelefono+= "Teléfonos: "+AllTrim( ::oSQLEmpresas:telefono1 )
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLEmpresas:telefono2 != NIL
        IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
           cTelefono+=  AllTrim( ::oSQLEmpresas:telefono2 )
        ENDIF
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  cFileBMP:= AllTrim(STRTRAN( cFileBMP, "\", "/" ))

  IF Hb_FileExists( cFileBMP )
     UTILPDF ::oUtil 0.35,0.5 IMAGE (cFileBMP) SIZE 3.0,2.5 JPG
  ELSE
     cFileBMP:= STRTRAN(Application:cDirectory+"Bitmaps/logo.jpg", "\", "/" )
     IF Hb_FileExists(cFileBMP)
        UTILPDF ::oUtil 0.35,0.5 IMAGE Application:cDirectory+"/Bitmaps/logo.jpg" SIZE 3.0,2.5 JPG
     ENDIF
  ENDIF
  cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"numero.jpg"
  ::oUtil:SayImage( 0.55,18.70, 0.45, 0.40, cFileBMP, .T., .F. )

  cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"domicilio.jpg"
  ::oUtil:SayImage( 2.33, 3.35, 0.60, 0.45, cFileBMP, .T., .F. )

  cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"clientes.jpg"
  ::oUtil:SayImage( 3.15, 0.25, 0.65, 0.65, cFileBMP, .T., .F. )

  cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"whatsapp.jpg"
  ::oUtil:SayImage( 2.83,4.0, 0.27, 0.30, cFileBMP, .T., .F. )

  cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"arroba.jpg"
  ::oUtil:SayImage( 2.83,7.50, 0.27, 0.30, cFileBMP, .T., .F. )

  UTILPDF ::oUtil LINEA 0.50,12.50 TO 0.50,21.50 WITDH 1 COLOR (128/255),(128/255),(0/255)
  UTILPDF ::oUtil LINEA 1.00,12.50 TO 1.00,21.50 WITDH 1 COLOR (128/255),(128/255),(0/255)

  UTILPDF ::oUtil LINEA 3.20,0.90 TO 3.20,12.50 WITDH 1 COLOR (128/255),(128/255),(0/255) // CLIENTE
  UTILPDF ::oUtil LINEA 4.44,0.10 TO 4.44,21.20 WITDH 1 COLOR (128/255),(128/255),(0/255)

  IF ! lContinua
     UTILPDF ::oUtil LINEA 5.55,0.10 TO 5.55,21.20 WITDH 0.5 COLOR (128/255),(128/255),(0/255) // Concepto

     UTILPDF ::oUtil BOX 4.50,0.5 TO 5.05, 21.20 FILLRGB (201/255),(201/255),(201/255) // Encabezado de partidas
  ENDIF

  UTILPDF ::oUtil 1.65, 3.50 SAY "R.F.C Emisor:" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 1.95, 3.50 SAY "Lugar de Expedición:" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 2.25, 3.50 SAY "Régimen fiscal" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 1.40,14.00 SAY "Fecha de Emisión" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 1.80,14.00 SAY "Folio CFDI" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 2.20,14.00 SAY "Fecha de Certificación" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 2.60,14.00 SAY "Certificado Digital del SAT" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.00,14.00 SAY "Certificado Digital del Emisor" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 3.47,1.00 SAY "R.F.C. Receptor:"  FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.47,5.65 SAY "Domicilio fiscal:" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.03,0.25 SAY "Régimen Fiscal:"   FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.33,0.25 SAY "Uso del CFDI:"     FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 0.85,12.80 SAY "Complemento de recepción de pagos" FONT ::aFonts[6] SIZE 8
  IF ::hCFD["cfdi_rfc_empresa"]=="MOLG630220BI9" .OR. ::hCFD["cfdi_rfc_empresa"]=="MOEL950228RS9"
     UTILPDF ::oUtil 0.85, 19.30 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[6] SIZE 9 COLOR RGB (150/255),(0/255),(0/255)
  ELSE
     UTILPDF ::oUtil 0.85, 19.30 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[6] SIZE 9 // COLOR RGB (150/255),(0/255),(0/255)
  ENDIF
  IF !Empty(::oSQLEmpresas:email)
     IF ::oSQLEmpresas:email!=NIL
        UTILPDF ::oUtil 3.07,7.90 SAY ::oSQLEmpresas:email FONT ::aFonts[5] SIZE 7
     ENDIF
  ENDIF

  UTILPDF ::oUtil 0.95,3.50 SAY ::cNombreComercial FONT ::aFonts[6] SIZE 12
  UTILPDF ::oUtil 1.30,3.50 SAY ::hCFD["cfdi_nombre_empresa"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 1.65,5.25 SAY ::hCFD["cfdi_rfc_empresa"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.25,5.25 SAY ::hCFD["cfdi_regimen"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 1.95,5.95 SAY ::hCFD["cfdi_lugar_exp"] FONT ::aFonts[6] SIZE 7

  UTILPDF ::oUtil 1.40,17.50 SAY OG_Pagos_FechaHead( ::hCFD["cfdi_fecha"] ) FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 1.80,15.50 SAY ::hCFD["cfdi_uuid"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.20,17.50 SAY OG_Pagos_FechaHead( ::hCFD["cfdi_fecha_timbre"] ) FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.60,17.50 SAY ::hCFD["cfdi_certi_sat"] FONT ::aFonts[6] SIZE 8 // Sello Digital SAT
  UTILPDF ::oUtil 3.00,17.50 SAY ::hCFD["cfdi_certi_cfd"] FONT ::aFonts[6] SIZE 8  //Certificado Emisor
  // RECEpTOR
  UTILPDF ::oUtil 3.47,3.00 SAY ::hCFD["cfdi_rfc_cliente"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 3.75,3.00 SAY ::hCFD["cfdi_nombre_cliente"] FONT ::aFonts[6] SIZE 7

  UTILPDF ::oUtil 3.47,7.50 SAY ::hCFD["cfdi_codpos_cliente"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 4.03,2.25 SAY ::hCFD["cfdi_regimen_cliente"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 4.33,2.00 SAY ::hCFD["cfdi_uso_cliente"] FONT ::aFonts[6] SIZE 7

  /*
  IF ::oSQLEmpresas:FieldExist("sucursal")
     IF ::oSQLEmpresas:sucursal!=NIL .AND. !Empty(::oSQLEmpresas:sucursal)
        UTILPDF ::oUtil 2.00,10.00 SAY "SUCURSAL" FONT ::aFonts[6] SIZE 7
        ::CMSAYRECT(2, 10, AllTrim(::oSQLEmpresas:sucursal), ::aFonts[5], 6,,,,,2.35,10,3.50,14,1)
     ENDIF
  ENDIF
  */
  IF ::oSQLEmpresas:FieldExist("domicilio")
     UTILPDF ::oUtil 2.55,4.0 SAY AllTrim(::oSQLEmpresas:domicilio) FONT ::aFonts[5] SIZE 6
  ELSE
     UTILPDF ::oUtil 2.55,4.0 SAY AllTrim(::oSQLEmpresas:calle) FONT ::aFonts[5] SIZE 6
  ENDIF
  IF !Empty( AllTrim(::oSQLEmpresas:colonia) )
    cDomEmpresa+= AllTrim(::oSQLEmpresas:colonia)+ " CP: "+::oSQLEmpresas:codpos
  ELSE
    cDomEmpresa+= "CP: "+::oSQLEmpresas:codpos
  ENDIF
  cDomEmpresa+= "  "+ AllTrim(::oSQLEmpresas:municipio)+ ", " +AllTrim(::oSQLEmpresas:estado)
  cTelefono:= ""
  IF !Empty(::oSQLEmpresas:telefono1)
     IF ::oSQLEmpresas:telefono1!=NIL
        cTelefono+=  AllTrim(::oSQLEmpresas:telefono1)
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono2)
     IF ::oSQLEmpresas:telefono2!=NIL
        // Solo si trae digitos (hay registros con ".." en telefono2).
        IF OG_Fac_TieneDigito( ::oSQLEmpresas:telefono2 )
           cTelefono+= IIF( Empty( cTelefono ), "", ",  " ) + AllTrim(::oSQLEmpresas:telefono2)
        ENDIF
     ENDIF
  ENDIF
  UTILPDF ::oUtil 2.80,4.0 SAY cDomEmpresa FONT ::aFonts[5] SIZE 6
  UTILPDF ::oUtil 3.07,4.35 SAY cTelefono FONT ::aFonts[5] SIZE 6

  IF ! lContinua
     UTILPDF ::oUtil 4.83, 1.0 SAY "Número Identificación" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 4.83, 3.75 SAY "Clave unidad" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 4.83, 12.00 SAY "Cantidad" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 4.83,  5.50 SAY "Descripción" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil 4.83, 13.50 SAY "Objeto de impuesto" FONT ::aFonts[6] SIZE 6
  ENDIF

RETURN NIL


*********************************************************************
METHOD Head_Arrendamiento() CLASS TFacturaPDF
*********************************************************************
  LOCAL cDomEmpresa,cTelefono,cColEmpresa,cMunEmpresa,cEdoEmpresa,cNombre
  LOCAL cMunCliente,cEdoCliente,cColCliente,cSQLQuery,cFileBMP
  LOCAl oSQLClientes,cDomiCliente

  IF ::oSQLFacturas:ID_CLIENTE!=NIL
     IF !Empty( AllTrim( ::oSQLFacturas:ID_CLIENTE ) )
        cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "' AND "+;
                     "id_cliente='" + AllTrim( ::oSQLFacturas:ID_CLIENTE ) + "'"
     ELSE
        IF ::oSQLFacturas:RFC_CLIENTE!=NIL
           cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
        ELSE
           cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='XAXX010101000'"
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLFacturas:RFC_CLIENTE!=NIL
        cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
     ELSE
        cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                     "nif='XAXX010101000'"
     ENDIF
  ENDIF
  oSQLClientes:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLClientes:nCursorLocation:= adUseClient
  oSQLClientes:nCursorType:= adOpenDynamic
  oSQLClientes:nLockType:= adLockOptimistic
  oSQLClientes:OPen()

  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AllTrim(AppData:oMySQLMain:QueryValue( cSQLQuery ))

  cDomEmpresa:= ""
  cColEmpresa:=""
  cMunCliente:=""
  cEdoCliente:=""
  cDomiCliente:=""
  cColCliente:=""
  cEdoEmpresa:=""
  cDomiCliente:= NIL
  IF cDomiCliente==NIL .OR. Empty(cDomiCliente)
     cDomiCliente:= oSQLClientes:nombre_cliente
  ENDIF
  IF cDomiCliente==NIL .OR. Empty(cDomiCliente)
     cDomiCliente:= ""
  ENDIF
  IF oSQLClientes:domicilio != NIL
     IF !Empty( AllTrim(oSQLClientes:domicilio) )
        cDomiCliente+= CRLF+AllTrim(oSQLClientes:domicilio)
     ENDIF
  ENDIF
  IF oSQLClientes:COLONIA != NIL
     IF !Empty( AllTrim(oSQLClientes:COLONIA) )
        cDomiCliente+= " " + AllTrim(oSQLClientes:COLONIA)
        IF oSQLClientes:COD_POSTAL != NIL
           IF !Empty(oSQLClientes:COD_POSTAL)
              cDomiCliente+= " C.P. " + AllTrim(oSQLClientes:COD_POSTAL) + " "
           ENDIF
        ENDIF
     ENDIF
  ENDIF
  IF oSQLClientes:LOCALIDAD != NIL
     IF !Empty(AllTrim(oSQLClientes:LOCALIDAD))
        cDomiCliente+= CRLF + AllTrim(oSQLClientes:LOCALIDAD)
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= " " + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ELSE
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ENDIF
  ELSE
     IF oSQLClientes:MUNICIPIO!=NIL
        IF !Empty(oSQLClientes:MUNICIPIO)
           cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
        ENDIF
     ENDIF
  ENDIF
  IF oSQLClientes:ESTADO!=NIL
     IF !Empty(oSQLClientes:ESTADO)
        cDomiCliente+= " " + AllTrim(oSQLClientes:ESTADO)
     ENDIF
  ENDIF
  IF oSQLClientes:PAIS!=NIL
     IF !Empty(oSQLClientes:PAIS)
        cDomiCliente+= " " + AllTrim(oSQLClientes:PAIS)
     ELSE
        cDomiCliente+= ""
     ENDIF
  ELSE
     cDomiCliente+= ""
  ENDIF
  cTelefono:=""
  IF ::oSQLEmpresas:telefono1 != NIL
     IF !Empty( AllTrim( ::oSQLEmpresas:telefono1 ) )
        IF ::oSQLEmpresas:telefono2 != NIL
           IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
              cTelefono+=  "Teléfonos: "+AllTrim( ::oSQLEmpresas:telefono1 ) +  " " + AllTrim( ::oSQLEmpresas:telefono2 )
           ENDIF
        ELSE
           cTelefono+= "Teléfonos: "+AllTrim( ::oSQLEmpresas:telefono1 )
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLEmpresas:telefono2 != NIL
        IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
           cTelefono+=  AllTrim( ::oSQLEmpresas:telefono2 )
        ENDIF
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  cFileBMP:= AllTrim(STRTRAN( cFileBMP, "\", "/" ))
  IF Hb_FileExists( cFileBMP )
     UTILPDF ::oUtil 1,0.5 IMAGE (cFileBMP) SIZE 3.0,2.5 JPG
  ELSE
     cFileBMP:= STRTRAN(Application:cDirectory+"Bitmaps/logo.jpg", "\", "/" )
     IF Hb_FileExists(cFileBMP)
        UTILPDF ::oUtil 1,0.5 IMAGE Application:cDirectory+"/Bitmaps/logo.jpg" SIZE 3.0,2.5 JPG
     ENDIF
  ENDIF
  UTILPDF ::oUtil BOX 1.0,14.50 TO 1.4,21.2 STROKE SIZE 0.5 COLOR (190/255),(192/255),(190/255) FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 1.8,14.50 TO 2.2,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 2.6,14.50 TO 3.0,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 3.4,14.50 TO 3.8,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 4.2,14.50 TO 4.6,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 5.8,0.5 TO 6.35, 21.2 FILLRGB (201/255),(201/255),(201/255)

  UTILPDF ::oUtil BOX 3.8,0.5 TO 4.2, 14.48 STROKE SIZE 0.01 FILLRGB (201/255),(201/255),(201/255)

  UTILPDF ::oUtil LINEA 5.8,0.5 TO 5.8,21.2 WITDH 0.1

  UTILPDF ::oUtil LINEA 1,14.50 TO 5.8,14.50 WITDH 0.5 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 1,21.20 TO 5.8,21.20 WITDH 0.5 COLOR (169/255),(169/255),(169/255)

  // LINEAS
  UTILPDF ::oUtil LINEA 5.05,14.50 TO 5.05,21.20 WITDH 0.35 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 5.40,14.50 TO 5.40,21.20 WITDH 0.35 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 1,0.52 TO 5.8,0.52 WITDH 0.5 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 1.02,0.55 TO 1.02,14.50 WITDH 0.5 COLOR (169/255),(169/255),(169/255)

  UTILPDF ::oUtil 1.70,17.50 SAY "FOLIO No." FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 1.70, 19.00 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[2] SIZE 9 // COLOR RGB (150/255),(0/255),(0/255)

  UTILPDF ::oUtil 1.45,3.8 SAY ::cNombreComercial FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 1.73,3.8 SAY ::hCFD["cfdi_nombre_empresa"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.00,3.8 SAY "RFC EMISOR:" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.00,5.8 SAY ::hCFD["cfdi_rfc_empresa"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 3.7,3.0 SAY "Régimen fiscal" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.7,4.80 SAY ::hCFD["cfdi_regimen"] FONT ::aFonts[6] SIZE 7

  IF ::oSQLEmpresas:FieldExist("sucursal")
     IF ::oSQLEmpresas:sucursal!=NIL .AND. !Empty(::oSQLEmpresas:sucursal)
        UTILPDF ::oUtil 2.00,10.00 SAY AllTrim(::oSQLEmpresas:sucursal) FONT ::aFonts[6] SIZE 7
     ENDIF
  ENDIF

  IF ::oSQLEmpresas:FieldExist("domicilio")
     UTILPDF ::oUtil 2.40,3.8 SAY AllTrim(::oSQLEmpresas:domicilio) FONT ::aFonts[5] SIZE 7
  ELSE
     UTILPDF ::oUtil 2.40,3.8 SAY AllTrim(::oSQLEmpresas:calle) FONT ::aFonts[5] SIZE 7
  ENDIF
  IF !Empty( AllTrim(::oSQLEmpresas:colonia) )
    UTILPDF ::oUtil 2.70,3.8 SAY AllTrim(::oSQLEmpresas:colonia)+ " CP: "+::oSQLEmpresas:codpos  FONT ::aFonts[5] SIZE 7
  ELSE
    UTILPDF ::oUtil 2.70,3.8 SAY "CP: "+::oSQLEmpresas:codpos  FONT ::aFonts[5] SIZE 7
  ENDIF
  UTILPDF ::oUtil 3.00,3.8 SAY AllTrim(::oSQLEmpresas:municipio)+ " " +AllTrim(::oSQLEmpresas:estado) FONT ::aFonts[5] SIZE 7
  cTelefono:= ""
  IF !Empty(::oSQLEmpresas:email)
     IF ::oSQLEmpresas:email!=NIL
        cTelefono:= AllTrim(::oSQLEmpresas:email)+ " "
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono1)
     IF ::oSQLEmpresas:telefono1!=NIL
        cTelefono+=  "TELEFONOS: "+AllTrim(::oSQLEmpresas:telefono1)
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono2)
     IF ::oSQLEmpresas:telefono2!=NIL
        // Solo si trae digitos (hay registros con ".." en telefono2).
        IF OG_Fac_TieneDigito( ::oSQLEmpresas:telefono2 )
           cTelefono+= IIF( Empty( cTelefono ), "", ",  " ) + AllTrim(::oSQLEmpresas:telefono2)
        ENDIF
     ENDIF
  ENDIF

  UTILPDF ::oUtil 3.30,3.8 SAY cTelefono FONT ::aFonts[5] SIZE 8

  IF ::hCFD["cfdi_comprobante"]=="P"
     UTILPDF ::oUtil 1.32,15 SAY "COMPLEMENTO DE RECEPCIÓN DE PAGOS" FONT ::aFonts[6] SIZE 8
  ELSEIF ::hCFD["cfdi_comprobante"]=="I"
     UTILPDF ::oUtil 1.32,15.60 SAY "Tipo CFDI" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 1.32,17.00 SAY "(I) INGRESO" FONT ::aFonts[6] SIZE 8 COLOR RGB (0/255),(0/255),(0/185)
  ELSEIF ::hCFD["cfdi_comprobante"]=="E"
     UTILPDF ::oUtil 1.32,15.60 SAY "Tipo CFDI" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 1.32,17.00 SAY "(E) EGRESO" FONT ::aFonts[6] SIZE 8 COLOR RGB (0/255),(0/255),(0/185)
  ELSE
     UTILPDF ::oUtil 1.32,16.7 SAY "..." FONT ::aFonts[6] SIZE 7
  ENDIF

  IF ::hCFD["cfdi_rfc_empresa"]=="MOLG630220BI9"
     UTILPDF ::oUtil 2.10,11.00 SAY "gml.ventas@hotmail.com" FONT ::aFonts[5] SIZE 8
  ENDIF
  UTILPDF ::oUtil 2.10,14.7 SAY "Comprobante Fiscal Digital a Través de Internet" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 2.9,14.7 SAY "Serie del Certificado del Sello Digital del SAT" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.7,14.7 SAY "Serie del Certificado del Sello Digital del Emisor" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.50,15.3 SAY "Fecha,Hora de Emisión y Certificación" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.12,0.8 SAY "Facturado a: " FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 4.95,14.60 SAY "Emisión" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 5.45, 0.8 SAY "Domicilio fiscal" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 5.45, 2.75 SAY ::hCFD["cfdi_codpos_cliente"] FONT ::aFonts[6] SIZE 7

  IF ::cFolioTicket!=NIL
     IF !Empty(::cFolioTicket) .AND. ::cFolioTicket!="Manual"
        UTILPDF ::oUtil 5.75, 11.55 SAY "Folio de Venta:" FONT ::aFonts[6] SIZE 6
        UTILPDF ::oUtil 5.75, 13.30 SAY ::cFolioTicket FONT ::aFonts[6] SIZE 7
     ENDIF
  ENDIF

  UTILPDF ::oUtil 5.30,14.60 SAY "Certificación" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 5.65,14.60 SAY "Uso de CFDI" FONT ::aFonts[5] SIZE 7

  IF ::oSQLFacturas:FieldExist("ID_VENDEDOR")
     IF ::oSQLFacturas:ID_VENDEDOR!=NIL
        IF ::lExisteVendedor
           UTILPDF ::oUtil 5.75,0.90 SAY "Vendedor" FONT ::aFonts[6] SIZE 7
           cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados WHERE "+;
                       "id_empleado='"+AllTrim(::oSQLFacturas:ID_VENDEDOR)+"'"
           cNombre:= AppData:oMySQLMain:QueryValue(cSQLQuery)
           IF cNombre!=NIL .and. !Empty(cNombre)
              UTILPDF ::oUtil 5.75,2.25 SAY AllTrim(::oSQLFacturas:ID_VENDEDOR)+" "+cNombre FONT ::aFonts[6] SIZE 7
           ENDIF
        ENDIF
     ENDIF
  ENDIF
  IF ::oSQLFacturas:DIAS_CREDITO!=NIL
     IF ::oSQLFacturas:DIAS_CREDITO>0
        UTILPDF ::oUtil 5.75,6.00 SAY "Días crédito: "+AllTrim(Str(::oSQLFacturas:DIAS_CREDITO))+ ;
                                    " Días. Vencimiento: "+;
                                      DToC(::oSQLFacturas:FECHA_FACTURA+::oSQLFacturas:DIAS_CREDITO) ;
                                      FONT ::aFonts[6] SIZE 7
     ENDIF
  ENDIF

  ::CMSAYRECT(4.35, 0.8, cDomiCliente, ::aFonts[5], 7,,,,,4.35,0.80,5.25,14.00,1)

  UTILPDF ::oUtil 4.12, 3.0 SAY ::hCFD["cfdi_rfc_cliente"] FONT ::aFonts[6] SIZE 9

  UTILPDF ::oUtil 4.08, 5.75 SAY "Régimen fiscal" FONT ::aFonts[5] SIZE 6
  UTILPDF ::oUtil 4.10, 7.25 SAY ::hCFD["cfdi_regimen_cliente"] FONT ::aFonts[6] SIZE 6

  UTILPDF ::oUtil 2.50,14.8 SAY ::hCFD["cfdi_uuid"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 3.33,16.0 SAY ::hCFD["cfdi_certi_sat"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 4.13,16.0 SAY ::hCFD["cfdi_certi_cfd"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 4.95,16.7 SAY ::hCFD["cfdi_fecha"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 5.30,16.7 SAY ::hCFD["cfdi_fecha_timbre"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 5.65,16.7 SAY ::hCFD["cfdi_uso_cliente"] FONT ::aFonts[6] SIZE 8

  UTILPDF ::oUtil 6.05, 0.6 SAY "Clave" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.3, 0.6 SAY "Prod/Serv" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.05, 1.75 SAY "Número" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.3, 1.75 SAY "Identificación" FONT ::aFonts[6] SIZE 6

  UTILPDF ::oUtil 6.05, 3.75 SAY "Clave" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil  6.3, 3.75 SAY "Unidad" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.2, 12.00 SAY "Cantidad" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.2, 5.00 SAY "Descripción del Concepto" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.05, 13.30 SAY "Valor" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.3, 13.30 SAY "Unitario" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.2, 14.80 SAY "Importe" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.2, 16.00 SAY "Descuento" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.2, 17.27 SAY "SubTotal" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.2, 18.45 SAY "Importe IVA" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.2, 19.95 SAY "T o t a l" FONT ::aFonts[6] SIZE 7

RETURN NIL


*********************************************************************
METHOD Head_Pagos() CLASS TFacturaPDF
*********************************************************************
  LOCAL cDomEmpresa,cTelefono,cColEmpresa,cMunEmpresa,cEdoEmpresa,cNombre
  LOCAL cMunCliente,cEdoCliente,cColCliente,cSQLQuery,cFileBMP
  LOCAl oSQLClientes,cDomiCliente

  IF ::oSQLFacturas:ID_CLIENTE!=NIL
     IF !Empty( AllTrim( ::oSQLFacturas:ID_CLIENTE ) )
        cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "' AND "+;
                     "id_cliente='" + AllTrim( ::oSQLFacturas:ID_CLIENTE ) + "'"
     ELSE
        IF ::oSQLFacturas:RFC_CLIENTE!=NIL
           cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
        ELSE
           cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                        "nif='XAXX010101000'"
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLFacturas:RFC_CLIENTE!=NIL
        cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                     "nif='" + AllTrim(::oSQLFacturas:RFC_CLIENTE) + "'"
     ELSE
        cSQLQuery := "SELECT * FROM cat_clientes WHERE "+;
                     "nif='XAXX010101000'"
     ENDIF
  ENDIF

  oSQLClientes:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLClientes:nCursorLocation:= adUseClient
  oSQLClientes:nCursorType:= adOpenDynamic
  oSQLClientes:nLockType:= adLockOptimistic
  oSQLClientes:OPen()

  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AllTrim(AppData:oMySQLMain:QueryValue( cSQLQuery ))

  cDomEmpresa:= ""
  cColEmpresa:=""
  cMunCliente:=""
  cEdoCliente:=""
  cDomiCliente:=""
  cColCliente:=""
  cEdoEmpresa:=""
  cDomiCliente:= NIL

  IF cDomiCliente==NIL .OR. Empty(cDomiCliente)
     cDomiCliente:= oSQLClientes:nombre_cliente
  ENDIF
  IF cDomiCliente==NIL .OR. Empty(cDomiCliente)
     cDomiCliente:= ""
  ENDIF
  IF oSQLClientes:domicilio != NIL
     IF !Empty( AllTrim(oSQLClientes:domicilio) )
        cDomiCliente+= CRLF+AllTrim(oSQLClientes:domicilio)
     ENDIF
  ENDIF
  IF oSQLClientes:COLONIA != NIL
     IF !Empty( AllTrim(oSQLClientes:COLONIA) )
        cDomiCliente+= " " + AllTrim(oSQLClientes:COLONIA)
        IF oSQLClientes:COD_POSTAL != NIL
           IF !Empty(oSQLClientes:COD_POSTAL)
              cDomiCliente+= " C.P. " + AllTrim(oSQLClientes:COD_POSTAL) + " "
           ENDIF
        ENDIF
     ENDIF
  ENDIF
  IF oSQLClientes:LOCALIDAD != NIL
     IF !Empty(AllTrim(oSQLClientes:LOCALIDAD))
        cDomiCliente+= CRLF + AllTrim(oSQLClientes:LOCALIDAD)
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= " " + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ELSE
        IF oSQLClientes:MUNICIPIO!=NIL
           IF !Empty(oSQLClientes:MUNICIPIO)
              cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
           ENDIF
        ENDIF
     ENDIF
  ELSE
     IF oSQLClientes:MUNICIPIO!=NIL
        IF !Empty(oSQLClientes:MUNICIPIO)
           cDomiCliente+= CRLF + AllTrim(oSQLClientes:MUNICIPIO)
        ENDIF
     ENDIF
  ENDIF
  IF oSQLClientes:ESTADO!=NIL
     IF !Empty(oSQLClientes:ESTADO)
        cDomiCliente+= " " + AllTrim(oSQLClientes:ESTADO)
     ENDIF
  ENDIF
  IF oSQLClientes:PAIS!=NIL
     IF !Empty(oSQLClientes:PAIS)
        cDomiCliente+= " " + AllTrim(oSQLClientes:PAIS)
     ELSE
        cDomiCliente+= ""
     ENDIF
  ELSE
     cDomiCliente+= ""
  ENDIF
  cTelefono:=""
  IF ::oSQLEmpresas:telefono1 != NIL
     IF !Empty( AllTrim( ::oSQLEmpresas:telefono1 ) )
        IF ::oSQLEmpresas:telefono2 != NIL
           IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
              cTelefono+=  "Teléfonos: "+AllTrim( ::oSQLEmpresas:telefono1 ) +  " " + AllTrim( ::oSQLEmpresas:telefono2 )
           ENDIF
        ELSE
           cTelefono+= "Teléfonos: "+AllTrim( ::oSQLEmpresas:telefono1 )
        ENDIF
     ENDIF
  ELSE
     IF ::oSQLEmpresas:telefono2 != NIL
        IF !Empty( AllTrim( ::oSQLEmpresas:telefono2 ) )
           cTelefono+=  AllTrim( ::oSQLEmpresas:telefono2 )
        ENDIF
     ENDIF
  ENDIF
  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  cFileBMP:= AllTrim(STRTRAN( cFileBMP, "\", "/" ))
  IF Hb_FileExists( cFileBMP )
     UTILPDF ::oUtil 1,0.5 IMAGE (cFileBMP) SIZE 3.0,2.5 JPG
  ELSE
     cFileBMP:= STRTRAN(Application:cDirectory+"Bitmaps/logo.jpg", "\", "/" )
     IF Hb_FileExists(cFileBMP)
        UTILPDF ::oUtil 1,0.5 IMAGE Application:cDirectory+"/Bitmaps/logo.jpg" SIZE 3.0,2.5 JPG
     ENDIF
  ENDIF

  UTILPDF ::oUtil BOX 1.0,14.50 TO 1.4,21.2 STROKE SIZE 0.5 COLOR (190/255),(192/255),(190/255) FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 1.8,14.50 TO 2.2,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 2.6,14.50 TO 3.0,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 3.4,14.50 TO 3.8,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 4.2,14.50 TO 4.6,21.2 FILLRGB (220/255),(220/255),(220/255)
  UTILPDF ::oUtil BOX 5.8,0.5 TO 6.35, 21.2 FILLRGB (201/255),(201/255),(201/255)

  UTILPDF ::oUtil BOX 3.8,0.5 TO 4.2, 14.48 STROKE SIZE 0.01 FILLRGB (201/255),(201/255),(201/255)

  UTILPDF ::oUtil LINEA 5.8,0.5 TO 5.8,21.2 WITDH 0.1

  UTILPDF ::oUtil LINEA 1,14.50 TO 5.8,14.50 WITDH 0.5 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 1,21.20 TO 5.8,21.20 WITDH 0.5 COLOR (169/255),(169/255),(169/255)

  // LINEAS
  UTILPDF ::oUtil LINEA 5.05,14.50 TO 5.05,21.20 WITDH 0.35 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 5.40,14.50 TO 5.40,21.20 WITDH 0.35 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 1,0.52 TO 5.8,0.52 WITDH 0.5 COLOR (169/255),(169/255),(169/255)
  UTILPDF ::oUtil LINEA 1.02,0.55 TO 1.02,14.50 WITDH 0.5 COLOR (169/255),(169/255),(169/255)

  UTILPDF ::oUtil 1.70,17.50 SAY "FOLIO No." FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 1.70,19.00 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[2] SIZE 9 // COLOR RGB (150/255),(0/255),(0/255)

  UTILPDF ::oUtil 1.45,3.8 SAY ::cNombreComercial FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 1.73,3.8 SAY ::hCFD["cfdi_nombre_empresa"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.00,3.8 SAY "RFC EMISOR:" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.00,5.8 SAY ::hCFD["cfdi_rfc_empresa"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 3.7,3.0 SAY "Régimen fiscal" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.7,4.80 SAY ::hCFD["cfdi_regimen"] FONT ::aFonts[6] SIZE 7

  IF ::oSQLEmpresas:FieldExist("sucursal")
     IF ::oSQLEmpresas:sucursal!=NIL .AND. !Empty(::oSQLEmpresas:sucursal)
        UTILPDF ::oUtil 2.00,10.00 SAY AllTrim(::oSQLEmpresas:sucursal) FONT ::aFonts[6] SIZE 7
     ENDIF
  ENDIF

  IF ::oSQLEmpresas:FieldExist("domicilio")
     UTILPDF ::oUtil 2.40,3.8 SAY AllTrim(::oSQLEmpresas:domicilio) FONT ::aFonts[5] SIZE 7
  ELSE
     UTILPDF ::oUtil 2.40,3.8 SAY AllTrim(::oSQLEmpresas:calle) FONT ::aFonts[5] SIZE 7
  ENDIF
  IF !Empty( AllTrim(::oSQLEmpresas:colonia) )
    UTILPDF ::oUtil 2.70,3.8 SAY AllTrim(::oSQLEmpresas:colonia)+ " CP: "+::oSQLEmpresas:codpos  FONT ::aFonts[5] SIZE 7
  ELSE
    UTILPDF ::oUtil 2.70,3.8 SAY "CP: "+::oSQLEmpresas:codpos  FONT ::aFonts[5] SIZE 7
  ENDIF
  UTILPDF ::oUtil 3.00,3.8 SAY AllTrim(::oSQLEmpresas:municipio)+ " " +AllTrim(::oSQLEmpresas:estado) FONT ::aFonts[5] SIZE 7
  cTelefono:= ""
  IF !Empty(::oSQLEmpresas:email)
     IF ::oSQLEmpresas:email!=NIL
        cTelefono:= AllTrim(::oSQLEmpresas:email)+ " "
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono1)
     IF ::oSQLEmpresas:telefono1!=NIL
        cTelefono+=  "TELEFONOS: "+AllTrim(::oSQLEmpresas:telefono1)
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono2)
     IF ::oSQLEmpresas:telefono2!=NIL
        // Solo si trae digitos (hay registros con ".." en telefono2).
        IF OG_Fac_TieneDigito( ::oSQLEmpresas:telefono2 )
           cTelefono+= IIF( Empty( cTelefono ), "", ",  " ) + AllTrim(::oSQLEmpresas:telefono2)
        ENDIF
     ENDIF
  ENDIF

  UTILPDF ::oUtil 3.30,3.8 SAY cTelefono FONT ::aFonts[5] SIZE 8

  IF ::hCFD["cfdi_comprobante"]=="P"
     UTILPDF ::oUtil 1.32,15 SAY "Complemento de Recepción de Pagos" FONT ::aFonts[6] SIZE 8
  ELSEIF ::hCFD["cfdi_comprobante"]=="I"
     UTILPDF ::oUtil 1.32,14.8 SAY "Comprobante de Ingreso" FONT ::aFonts[6] SIZE 8
  ELSEIF ::hCFD["cfdi_comprobante"]=="E"
     UTILPDF ::oUtil 1.32,14.8 SAY "Comprobante de Egreso" FONT ::aFonts[6] SIZE 8
  ELSE
     UTILPDF ::oUtil 1.32,16.7 SAY "..." FONT ::aFonts[6] SIZE 7
  ENDIF
  IF ::hCFD["cfdi_rfc_empresa"]=="MOLG630220BI9"
     UTILPDF ::oUtil 2.10,11.00 SAY "gml.ventas@hotmail.com" FONT ::aFonts[5] SIZE 8
  ENDIF
  UTILPDF ::oUtil 2.10,14.7 SAY "Comprobante Fiscal Digital a Través de Internet" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 2.9,14.7 SAY "Serie del Certificado del Sello Digital del SAT" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.7,14.7 SAY "Serie del Certificado del Sello Digital del Emisor" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.50,15.3 SAY "Fecha,Hora de Emisión y Certificación" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.12,0.8 SAY "Facturado a: " FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 4.95,14.60 SAY "Emisión" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 5.45, 0.8 SAY "Domicilio fiscal" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 5.45, 2.75 SAY ::hCFD["cfdi_codpos_cliente"] FONT ::aFonts[6] SIZE 7
  IF ::cFolioTicket!=NIL
     IF !Empty(::cFolioTicket) .AND. ::cFolioTicket!="Manual"
        UTILPDF ::oUtil 5.75, 11.55 SAY "Folio de Venta:" FONT ::aFonts[6] SIZE 6
        UTILPDF ::oUtil 5.75, 13.30 SAY ::cFolioTicket FONT ::aFonts[6] SIZE 7
     ENDIF
  ENDIF
  UTILPDF ::oUtil 5.30,14.60 SAY "Certificación" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 5.65,14.60 SAY "Uso de CFDI" FONT ::aFonts[5] SIZE 7

  ::CMSAYRECT(4.35, 0.8, cDomiCliente, ::aFonts[5], 7,,,,,4.35,0.80,5.25,14.00,1)

  UTILPDF ::oUtil 4.12, 3.0 SAY ::hCFD["cfdi_rfc_cliente"] FONT ::aFonts[6] SIZE 9

  UTILPDF ::oUtil 4.08, 5.75 SAY "Régimen fiscal" FONT ::aFonts[5] SIZE 6
  // ::CMSAYRECT(3.5, 7.25,::hCFD["cfdi_regimen_cliente"], ::aFonts[6], 7,,,,,4.08,7.25,4.0,14.00,1)
  UTILPDF ::oUtil 4.10, 7.25 SAY ::hCFD["cfdi_regimen_cliente"] FONT ::aFonts[6] SIZE 6

  UTILPDF ::oUtil 2.50,14.8 SAY ::hCFD["cfdi_uuid"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 3.33,16.0 SAY ::hCFD["cfdi_certi_sat"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 4.13,16.0 SAY ::hCFD["cfdi_certi_cfd"] FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 4.95,16.7 SAY ::hCFD["cfdi_fecha"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 5.30,16.7 SAY ::hCFD["cfdi_fecha_timbre"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 5.65,16.7 SAY ::hCFD["cfdi_uso_cliente"] FONT ::aFonts[6] SIZE 8

  // UTILPDF ::oUtil 6.05, 0.6 SAY "Clave" FONT ::aFonts[6] SIZE 6
  // UTILPDF ::oUtil 6.3, 0.6 SAY "Prod/Serv" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.2, 1.0 SAY "Número Identificación" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.2, 3.75 SAY "Clave unidad" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.2, 12.00 SAY "Cantidad" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.2,  5.50 SAY "Descripción" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.2, 13.50 SAY "Objeto de impuesto" FONT ::aFonts[6] SIZE 6

  // UTILPDF ::oUtil 6.05, 13.30 SAY "Moneda" FONT ::aFonts[6] SIZE 7
  /*
  UTILPDF ::oUtil 6.3, 13.30 SAY "Unitario" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.2, 15.00 SAY "SubTotal" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.2, 16.60 SAY "Importe IVA" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.2, 18.70 SAY "T o t a l" FONT ::aFonts[6] SIZE 7
  */

RETURN NIL

/*------------------------------------------------------------------------------*/
METHOD Rows_Pagos() CLASS TFacturaPDF
  LOCAL nLinea, cSQLQuery, aFormasDePago, hD, hC, hPago, hDocto
  LOCAL nn, nPago, nLimite, nAlto, aResumen, aRet, aCol, cForma, nDoctos
  LOCAL bImp := {| x | AllTrim( Transform( x, "999,999,999.99" ) ) }

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
  aFormasDePago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  ::nLinea:= 5.35
  nLinea:= ::nLinea

  // Datos del complemento en la misma estructura, del XML o de la BD.
  IF ::lExisteXML
     hD:= OG_Pagos_DatosXML( Self )
  ELSE
     hD:= OG_Pagos_DatosBD( Self )
  ENDIF

  // Concepto (84111506 / ACT / Pago).
  FOR EACH hC IN hD["conceptos"]
     UTILPDF ::oUtil nLinea, 1.95 SAY hC["clavesat"] FONT ::aFonts[2] SIZE 7
     UTILPDF ::oUtil nLinea, 4.0 SAY hC["unidadsat"] FONT ::aFonts[2] SIZE 7
     UTILPDF ::oUtil nLinea, 5.00 SAY Left(hC["descrip"],35) FONT ::aFonts[2] SIZE 7
     UTILPDF ::oUtil nLinea, 13.50 SAY hC["objeto"] FONT ::aFonts[2] SIZE 7
     ::CMSAYRECT(nLinea-0.2, 11.75, Transform(hC["cantidad"],'9999.99'), ;
                       ::aFonts[2], 7,,,,,nLinea-0.2,11.75,nLinea-0.2,13,2)
     nLinea += 0.4
     ::nLinea:= nLinea
  NEXT

  nLinea:= nLinea + 0.25
  ::nLinea:= nLinea

  // Resumen: total, base e IVA 16%, numero de pagos y de documentos.
  nDoctos:= 0
  AEval( hD["pagos"], {|h| nDoctos+= Len( h["doctos"] ) } )
  aResumen := { { "Total de pagos", Eval( bImp, hD["total"] ) }, ;
                { "Base IVA 16%",   Eval( bImp, hD["base16"] ) }, ;
                { "IVA 16%",        Eval( bImp, hD["iva16"] ) }, ;
                { "Pagos",          hb_NToS( Len( hD["pagos"] ) ) }, ;
                { "Documentos",     hb_NToS( nDoctos ) } }
  // Retenciones: solo las que existen.
  FOR EACH aRet IN hD["retenciones"]
     AAdd( aResumen, { aRet[ 1 ], Eval( bImp, aRet[ 2 ] ) } )
  NEXT

  aCol := { 0.70, 3.50, 6.30, 8.80, 10.60, 12.80, 15.40, 18.00 }
  UTILPDF ::oUtil nLinea,0.70 SAY "Resumen del complemento de pago" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil nLinea,6.20 SAY "Versión 2.0" FONT ::aFonts[5] SIZE 6
  FOR nn := 1 TO Min( Len( aResumen ), Len( aCol ) )
     UTILPDF ::oUtil nLinea+0.38, aCol[ nn ] SAY aResumen[ nn ][ 1 ] FONT ::aFonts[5] SIZE 6
     UTILPDF ::oUtil nLinea+0.76, aCol[ nn ] SAY aResumen[ nn ][ 2 ] FONT ::aFonts[6] SIZE 9
  NEXT
  nLinea += 1.06

  nLinea := OG_Pagos_TituloTabla( Self, nLinea )

  // Limite inferior para renglones; deja lugar al aviso "Continúa...".
  nLimite := 26.2

  FOR nPago := 1 TO Len( hD["pagos"] )
     hPago  := hD["pagos"][ nPago ]
     cForma := OG_Pagos_FormaPago( hPago["forma"], aFormasDePago )

     // Franja del pago y al menos un documento en la misma hoja.
     IF nLinea + 0.80 > nLimite
        nLinea := OG_Pagos_NuevaHoja( Self, nLinea, .T. )
     ENDIF
     nLinea := OG_Pagos_Franja( Self, nLinea, nPago, Len( hD["pagos"] ), hPago["fecha"], cForma, hPago["moneda"], hPago["monto"], .F. )

     FOR EACH hDocto IN hPago["doctos"]
        nAlto := 0.33 + IIF( Empty( hDocto["retenciones"] ), 0, 0.28 )
        IF nLinea + nAlto > nLimite
           nLinea := OG_Pagos_NuevaHoja( Self, nLinea, .T. )
           nLinea := OG_Pagos_Franja( Self, nLinea, nPago, Len( hD["pagos"] ), hPago["fecha"], cForma, hPago["moneda"], hPago["monto"], .T. )
        ENDIF

        // Una sola linea por factura.
        nLinea += 0.33
        UTILPDF ::oUtil nLinea, 0.70 SAY hDocto["folio"] FONT ::aFonts[6] SIZE 7
        UTILPDF ::oUtil nLinea, 2.60 SAY hDocto["uuid"]  FONT ::aFonts[5] SIZE 6.5
        OG_Pagos_Texto( Self, nLinea,  7.10,  8.50, hDocto["parcialidad"],          5, 7, 3 )
        OG_Pagos_Texto( Self, nLinea,  8.60, 11.20, Eval( bImp, hDocto["saldoant"] ), 5, 7, 2 )
        OG_Pagos_Texto( Self, nLinea, 11.40, 14.00, Eval( bImp, hDocto["pagado"] ),   6, 7, 2 )
        OG_Pagos_Texto( Self, nLinea, 14.20, 16.80, Eval( bImp, hDocto["insoluto"] ), 5, 7, 2 )
        OG_Pagos_Texto( Self, nLinea, 17.00, 19.10, Eval( bImp, hDocto["iva"] ),      5, 7, 2 )
        OG_Pagos_Texto( Self, nLinea, 19.30, 21.00, hDocto["objeto"],               5, 7, 3 )
        IF ! Empty( hDocto["retenciones"] )
           nLinea += 0.28
           UTILPDF ::oUtil nLinea, 2.60 SAY hDocto["retenciones"] FONT ::aFonts[5] SIZE 6
        ENDIF
        UTILPDF ::oUtil LINEA nLinea+0.10,0.5 TO nLinea+0.10,21.2 WITDH 0.1 COLOR (200/255),(200/255),(200/255)
     NEXT

     nLinea += 0.17
  NEXT

  // CFDI relacionados (p. ej. 04 sustitucion): no son documentos pagados.
  IF Len( hD["relacionados"] ) > 0
     nLinea:= OG_Rel_Dibujar( Self, nLinea, OG_Rel_Completar( Self, hD["relacionados"] ), nLimite, ;
                              {|n| OG_Pagos_NuevaHoja( Self, n, .F. ) } )
  ENDIF

  // Los sellos (Foot_ComplePagos) ocupan unos 8.6 cm desde ::nLinea; si no
  // caben en esta hoja, van en una hoja nueva con el mismo encabezado.
  IF nLinea + 8.6 > 27.2
     nLinea := OG_Pagos_NuevaHoja( Self, nLinea, .F. )
  ENDIF

  ::nLinea:= nLinea

RETURN NIL

//------------------------------------------------------------------------------
// Auxiliares de Rows_Pagos (PDF del complemento de pago).
//------------------------------------------------------------------------------

// Texto alineado en un rectangulo: nJustify 1 izquierda, 2 derecha, 3 centro.
// nLinea es la linea base, igual que en UTILPDF ... SAY.
STATIC FUNCTION OG_Pagos_Texto( oPDF, nLinea, nIzq, nDer, cTexto, nFont, nSize, nJustify )
  LOCAL nTop := nLinea - ( nSize * 0.0286 )
  oPDF:CMSAYRECT( nTop, nIzq, cTexto, oPDF:aFonts[ nFont ], nSize,,,,, nTop, nIzq, nTop, nDer, nJustify )
RETURN NIL

// Encabezado de la tabla de documentos relacionados. Devuelve la linea siguiente.
STATIC FUNCTION OG_Pagos_TituloTabla( oPDF, nLinea )
  LOCAL nTxt := nLinea + 0.28
  UTILPDF oPDF:oUtil BOX nLinea,0.5 TO nLinea+0.40,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF oPDF:oUtil nTxt, 0.70 SAY "Folio" FONT oPDF:aFonts[6] SIZE 6
  UTILPDF oPDF:oUtil nTxt, 2.60 SAY "UUID"  FONT oPDF:aFonts[6] SIZE 6
  OG_Pagos_Texto( oPDF, nTxt,  7.10,  8.50, "Parcialidad",    6, 6, 3 )
  OG_Pagos_Texto( oPDF, nTxt,  8.60, 11.20, "Saldo anterior", 6, 6, 2 )
  OG_Pagos_Texto( oPDF, nTxt, 11.40, 14.00, "Importe pagado", 6, 6, 2 )
  OG_Pagos_Texto( oPDF, nTxt, 14.20, 16.80, "Saldo insoluto", 6, 6, 2 )
  OG_Pagos_Texto( oPDF, nTxt, 17.00, 19.10, "IVA",            6, 6, 2 )
  OG_Pagos_Texto( oPDF, nTxt, 19.30, 21.00, "Obj. imp.",      6, 6, 3 )
RETURN nLinea + 0.45

// Franja de color de un pago20:Pago. Devuelve la linea siguiente.
STATIC FUNCTION OG_Pagos_Franja( oPDF, nLinea, nPago, nPagos, cFecha, cForma, cMoneda, nMonto, lContinua )
  LOCAL nTxt := nLinea + 0.30
  UTILPDF oPDF:oUtil BOX nLinea,0.5 TO nLinea+0.42,21.20 FILLRGB (231/255),(231/255),(200/255)
  UTILPDF oPDF:oUtil LINEA nLinea,0.5 TO nLinea,21.2 WITDH 0.5 COLOR (128/255),(128/255),(0/255)
  UTILPDF oPDF:oUtil nTxt, 0.70 SAY "Pago " + hb_NToS( nPago ) + " de " + hb_NToS( nPagos ) + ;
                                    IIF( lContinua, " (cont.)", "" ) FONT oPDF:aFonts[6] SIZE 8
  UTILPDF oPDF:oUtil nTxt, 4.10 SAY "Fecha:" FONT oPDF:aFonts[5] SIZE 6
  UTILPDF oPDF:oUtil nTxt, 4.95 SAY cFecha FONT oPDF:aFonts[6] SIZE 7
  UTILPDF oPDF:oUtil nTxt, 7.50 SAY "Forma de pago:" FONT oPDF:aFonts[5] SIZE 6
  UTILPDF oPDF:oUtil nTxt, 9.10 SAY Left( cForma, 40 ) FONT oPDF:aFonts[6] SIZE 7
  UTILPDF oPDF:oUtil nTxt,14.70 SAY "Moneda:" FONT oPDF:aFonts[5] SIZE 6
  UTILPDF oPDF:oUtil nTxt,15.60 SAY cMoneda FONT oPDF:aFonts[6] SIZE 7
  UTILPDF oPDF:oUtil nTxt,17.75 SAY "Monto:" FONT oPDF:aFonts[5] SIZE 6
  OG_Pagos_Texto( oPDF, nTxt, 18.40, 21.00, AllTrim( Transform( nMonto, "999,999,999.99" ) ), 6, 8, 2 )
RETURN nLinea + 0.42

// Cierra la hoja con "Continúa..." y abre otra con el encabezado del complemento.
// Con lTabla repite el encabezado de la tabla. Devuelve la linea donde seguir.
STATIC FUNCTION OG_Pagos_NuevaHoja( oPDF, nLinea, lTabla )
  UTILPDF oPDF:oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
  UTILPDF oPDF:oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT oPDF:aFonts[10] SIZE 8
  oPDF:AddPage()
  oPDF:Head_Pagos_Bonito( .T. )
  nLinea := 4.65
  IF lTabla
     nLinea := OG_Pagos_TituloTabla( oPDF, nLinea )
  ENDIF
RETURN nLinea

// "2026-11-02T10:45:03" -> "02/11/2026 10:45" (con lSegundos: "02/11/2026 10:45:03").
STATIC FUNCTION OG_Pagos_Fecha( cFecha, lSegundos )
  cFecha := AllTrim( cFecha )
  IF lSegundos == .T. .AND. Len( cFecha ) >= 19 .AND. SubStr( cFecha, 5, 1 ) == "-"
     RETURN SubStr( cFecha, 9, 2 ) + "/" + SubStr( cFecha, 6, 2 ) + "/" + Left( cFecha, 4 ) + ;
            " " + SubStr( cFecha, 12, 8 )
  ENDIF
  IF Len( cFecha ) >= 16 .AND. SubStr( cFecha, 5, 1 ) == "-"
     RETURN SubStr( cFecha, 9, 2 ) + "/" + SubStr( cFecha, 6, 2 ) + "/" + Left( cFecha, 4 ) + ;
            " " + SubStr( cFecha, 12, 5 )
  ENDIF
RETURN cFecha

// Fecha del encabezado del complemento: si es texto ISO se muestra como en
// los pagos (dd/mm/aaaa hh:mm); cualquier otro valor se deja igual.
STATIC FUNCTION OG_Pagos_FechaHead( xFecha, lSegundos )
  IF HB_ISCHAR( xFecha )
     RETURN OG_Pagos_Fecha( xFecha, lSegundos )
  ENDIF
RETURN xFecha

// Clave de forma de pago con su nombre del catalogo: "03 Transferencia ...".
STATIC FUNCTION OG_Pagos_FormaPago( cClave, aFormas )
  LOCAL aFila
  cClave := AllTrim( cClave )
  IF HB_ISARRAY( aFormas )
     FOR EACH aFila IN aFormas
        IF HB_ISARRAY( aFila ) .AND. Len( aFila ) >= 2 .AND. ;
           AllTrim( hb_ValToStr( aFila[ 1 ] ) ) == cClave
           RETURN cClave + " " + AllTrim( hb_ValToStr( aFila[ 2 ] ) )
        ENDIF
     NEXT
  ENDIF
RETURN cClave

/*------------------------------------------------------------------------------*/
METHOD Foot_ComplePagos CLASS TFacturaPDF
  LOCAL nLineaHorz,nLinea,cLetras,cTexto,cSello,nStart,cCadenaQR,nMenos,nSellos
  LOCAL cMontoDePago

  IF ValType(::hCFD["cfdi_total"])='C'
     ::hCFD["cfdi_total"]:= Val(::hCFD["cfdi_total"])
  ENDIF
  IF ValType(::hCFD["cfdi_subtotal"])='C'
     ::hCFD["cfdi_subtotal"]:= Val(::hCFD["cfdi_subtotal"])
  ENDIF
  IF ValType(::hCFD["cfdi_importe_iva"])='C'
     ::hCFD["cfdi_importe_iva"]:= Val(::hCFD["cfdi_importe_iva"])
  ENDIF
  IF ValType(::hCFD["cfdi_total"])='C'
     ::hCFD["cfdi_total"]:= Val(::hCFD["cfdi_total"])
  ENDIF
  IF ValType(::hCFD["cfdi_iva_retenido"])='C'
     IF !Empty(::hCFD["cfdi_iva_retenido"])
        ::hCFD["cfdi_iva_retenido"]:= Val(::hCFD["cfdi_iva_retenido"])
     ENDIF
  ENDIF
  IF ValType(::hCFD["cfdi_isr_retenido"])='C'
     IF !Empty(::hCFD["cfdi_isr_retenido"])
        ::hCFD["cfdi_isr_retenido"]:= Val(::hCFD["cfdi_isr_retenido"])
     ENDIF
  ENDIF
  nLinea:= ::nLinea+2.5

  cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
              "?id=" + AllTrim( ::hCFD["cfdi_uuid"] ) + ;
              "&re=" + AllTrim( ::hCFD["cfdi_rfc_empresa"])         + ;
              "&rr=" + ALLTRIM( ::hCFD["cfdi_rfc_cliente"])  + ;
              "&tt=" + AllTrim( Str(::hCFD["cfdi_total"]) ) + ;
              "&fe=" + Right(AllTrim(::hCFD["cfdi_sello_sat"]),8)
  IF File( ::cFileQR )
     FErase( ::cFileQR )
  ENDIF

  IF !::lVistaPrevia
     ::DrawQR( cCadenaQR, nLinea+2.5,17.00, nLinea+4, 20.5 )
  ENDIF

  UTILPDF ::oUtil nLinea, 0.7 SAY "Sello Digital CFDI" FONT ::aFonts[6] SIZE 7
  nLinea:= nLinea+0.35
  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_sello_cfd"],nStart,90)
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 8
     nStart+= 90
     cSello:= SUBSTR(::hCFD["cfdi_sello_cfd"], nStart,90)
     nLinea+= 0.30
  ENDDO

  nLinea:= nLinea+0.30
  UTILPDF ::oUtil nLinea, 0.7 SAY "Sello Digital SAT" FONT ::aFonts[6] SIZE 7
  nLinea:= nLinea+0.35
  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_sello_sat"],nStart,90)
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 8
     nStart+= 90
     cSello:= SUBSTR(::hCFD["cfdi_sello_sat"], nStart,90)
     nLinea+= 0.30
  ENDDO

  nLinea:= nLinea+0.30
  UTILPDF ::oUtil nLinea, 0.7 SAY "Cadena original del complemento de certificacion digital del sat" FONT ::aFonts[6] SIZE 7
  nLinea:= nLinea+0.35
  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_cadena"],nStart,95)
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 8
     nStart+= 95
     cSello:= SUBSTR(::hCFD["cfdi_cadena"], nStart,95)
     nLinea+= 0.30
  ENDDO
  nLinea:= nLinea+0.5
  /*
  00055269
  UTILPDF ::oUtil nLinea-0.25, 2.50 SAY "CFDI versión " + ::hCFD["cfdi_version"] + " RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)
  */
  UTILPDF ::oUtil nLinea, 4.3 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)

RETURN Nil

*********************************************************************
METHOD Foot_Arrendamiento CLASS TFacturaPDF
*********************************************************************
  LOCAL nLineaHorz, nLinea, cLetras, cTexto, cSello, nStart, cCadenaQR,nMenos,nSellos
  LOCAL nRowFoot,cFileBMP,cDisposicion,cNorma,cLeyenda,cNotas,nPos,nPos2

  IF ValType(::hCFD["cfdi_total"])='C'
     ::hCFD["cfdi_total"]:= Val(::hCFD["cfdi_total"])
  ENDIF
  IF ValType(::hCFD["cfdi_subtotal"])='C'
     ::hCFD["cfdi_subtotal"]:= Val(::hCFD["cfdi_subtotal"])
  ENDIF
  IF ValType(::hCFD["cfdi_importe_iva"])='C'
     ::hCFD["cfdi_importe_iva"]:= Val(::hCFD["cfdi_importe_iva"])
  ENDIF
  IF ValType(::hCFD["cfdi_total"])='C'
     ::hCFD["cfdi_total"]:= Val(::hCFD["cfdi_total"])
  ENDIF
  IF ValType(::hCFD["cfdi_iva_retenido"])='C'
     IF !Empty(::hCFD["cfdi_iva_retenido"])
        ::hCFD["cfdi_iva_retenido"]:= Val(::hCFD["cfdi_iva_retenido"])
     ENDIF
  ENDIF
  IF ValType(::hCFD["cfdi_isr_retenido"])='C'
     IF !Empty(::hCFD["cfdi_isr_retenido"])
        ::hCFD["cfdi_isr_retenido"]:= Val(::hCFD["cfdi_isr_retenido"])
     ENDIF
  ENDIF
  IF ValType(::hCFD["cfdi_descuento"])='C'
     IF !Empty(::hCFD["cfdi_descuento"])
        ::hCFD["cfdi_descuento"]:= Val(::hCFD["cfdi_descuento"])
     ENDIF
  ENDIF
  IF ::oSQLFacturas:lOnEdit()
     ::oSQLFacturas:Cancel()
  ENDIF
  IF ::oSQLEmpresas:tipo_factura!="OG" .and. ::oSQLEmpresas:tipo_factura!="OT"
     nMenos:= 1.5
     nSellos:= 0.5
  ELSE
     nMenos:= 10
     nSellos:= 9
  ENDIF
  cLetras:= Num2Letras( ::hCFD["cfdi_total"] )

  nRowFoot:= 21.85-nMenos-0.35
  /*
  UTILPDF ::oUtil nRowFoot, 2.0 SAY "CFDI versión " + ::hCFD["cfdi_version"] + " RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)
  */
  UTILPDF ::oUtil nRowFoot+.25, 4.3 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)

  UTILPDF ::oUtil LINEA 21.85-nMenos,0.5 TO 21.91-nMenos,21.2 WITDH 0.1

  UTILPDF ::oUtil BOX 22-nMenos  ,  0.5 TO 22.5-nMenos ,18.15 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 22-nMenos  ,18.20 TO 22.5-nMenos ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 22.55-nMenos,18.20 TO 23-nMenos   ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 23.05-nMenos,18.20 TO 23.55-nMenos,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 23.6-nMenos ,18.20 TO 24.1-nMenos ,21.20 FILLRGB (201/255),(201/255),(201/255)

  nRowFoot:= 22.90-nMenos

  UTILPDF ::oUtil 22.35-nMenos, 0.7 SAY cLetras FONT ::aFonts[2] SIZE 8
  UTILPDF ::oUtil 22.35-nMenos, 16.50 SAY "Sumatoria" FONT ::aFonts[6] SIZE 8
  IF ::hCFD["cfdi_importe_iva"] > 0
     UTILPDF ::oUtil 22.90-nMenos, 14.90 SAY "002 <IVA> Tasa 0.16000" FONT ::aFonts[6] SIZE 8
  ELSE
     UTILPDF ::oUtil 22.90-nMenos, 14.90 SAY "002 <IVA> Tasa 0.00000" FONT ::aFonts[6] SIZE 8
  ENDIF
  IF ::cEsComplemento=="HONORARIOS"
     UTILPDF ::oUtil 22.90-nMenos, 14.90 SAY "001 <isr> Tasa 0.1000" FONT ::aFonts[6] SIZE 8
  ELSEIF ::cEsComplemento=="ISR-OG"
     UTILPDF ::oUtil 23.40-nMenos, 14.90 SAY "001 <isr> Tasa 0.0125" FONT ::aFonts[6] SIZE 8
  ENDIF
  UTILPDF ::oUtil  23.95-nMenos, 16.50 SAY "T o t a l->" FONT ::aFonts[6] SIZE 8

  IF !Empty( ::hCFD["cfdi_version_ley"] )
     cNotas:= "LEYENDA FISCAL Versión:"+::hCFD["cfdi_version_ley"]+CRLF
     cNotas+= "Disposición: "+ ::hCFD["cfdi_disposicion"]+" Norma: "+::hCFD["cfdi_norma"]+CRLF
     cNotas+= ::hCFD["cfdi_leyenda"]
     ::CMSAYRECT(nRowFoot-1, 0.80,AllTrim(cNotas), ::aFonts[2], 7,,,,,nRowFoot,0.80,nRowFoot+1,21.00,1)
  ELSE
     IF !Empty(::oSQLFacturas:NOTAS)
        ::CMSAYRECT(nRowFoot-1, 0.80,AllTrim(::oSQLFacturas:NOTAS), ::aFonts[2], 7,,,,,nRowFoot,0.80,nRowFoot+1,21.00,1)
     ENDIF
  ENDIF

  ::CMSAYRECT(22.07-nMenos, 17.5, Transform(::hCFD["cfdi_subtotal"],'9,999,999.99'), ::aFonts[2],11,,,,,22.07-nMenos,17.5,22.60-nMenos,21,2)
  ::CMSAYRECT(22.57-nMenos, 17.5, Transform(::hCFD["cfdi_importe_iva"],'9,999,999.99'), ::aFonts[2],11,,,,,22.57-nMenos,17.5,23.10-nMenos,21,2)
  ::nISR_Ret:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Impuestos","TotalImpuestosRetenidos" )
  IF !Empty( ::nISR_Ret )
     ::nISR_Ret:= Val( ::nISR_Ret )
  ENDIF
  ::CMSAYRECT(23.12-nMenos, 17.5, Transform(::nISR_Ret,'99,999,999.99'), ::aFonts[2],11,,,,,23.12-nMenos,17.5,23.65-nMenos,21,2)
  ::CMSAYRECT(23.67-nMenos, 17.5, Transform(::hCFD["cfdi_total"],'99,999,999.99'), ::aFonts[2],11,,,,,23.67-nMenos,17.5,24.2-nMenos,21,2)

  IF ::oSQLEmpresas:tipo_factura=="OG" .OR. ::oSQLEmpresas:tipo_factura=="OT"
     UTILPDF ::oUtil 23.23-nSellos, 0.7 SAY "Sello Digital CFDI" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 24.65-nSellos, 0.7 SAY "Sello Digital SAT" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 26.25-nSellos, 0.7 SAY "Cadena original del complemento de certificacion digital del sat" FONT ::aFonts[6] SIZE 8
     /*
     UTILPDF ::oUtil 28.25-nSellos, 2.0 SAY "CFDI versión " + ::hCFD["cfdi_version"] + " RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[5] SIZE 7 // COLOR RGB (128/255),(128/255),(128/255)
     */
     UTILPDF ::oUtil 28.55-nSellos, 2.0 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
             FONT ::aFonts[5] SIZE 7 // COLOR RGB (128/255),(128/255),(128/255)
  ELSE
     nSellos:= .55
     UTILPDF ::oUtil 24.15-nMenos, 0.7 SAY "Sello Digital SAT" FONT ::aFonts[6] SIZE 6
  ENDIF
  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_sello_cfd"],nStart,100)
  nLinea:= 23.50-nSellos
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 7
     nStart+= 100
     cSello:= SUBSTR(::hCFD["cfdi_sello_cfd"], nStart,100)
     nLinea+= 0.30
  ENDDO

  IF ::oSQLEmpresas:tipo_factura!="OG" .and. ::oSQLEmpresas:tipo_factura!="OT"
     nSellos:= -0.90
     nRowFoot:= 22.15-nSellos

     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"sello.jpg"
     ::oUtil:SayImage( nRowFoot,15.65, 0.80,1.00, cFileBMP, .T., .F. )

     UTILPDF ::oUtil 23.23-nSellos, 0.7 SAY "Sello Digital CFDI" FONT ::aFonts[6] SIZE 6
     nSellos:= 0.25
  ENDIF

  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_sello_sat"],nStart,100)
  IF ::oSQLEmpresas:tipo_factura!="OG" .and. ::oSQLEmpresas:tipo_factura!="OT"
     nLinea:= 24.66-nSellos
  ELSE
     nLinea:= 24.95-nSellos
  ENDIF

  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 7
     nStart+= 100
     cSello:= SUBSTR(::hCFD["cfdi_sello_sat"], nStart,100)
     nLinea+= 0.30
  ENDDO

  IF ::oSQLEmpresas:tipo_factura!="OG" .and. ::oSQLEmpresas:tipo_factura!="OT"
     nSellos:= 0.50
     nRowFoot:= 25.80-nSellos
     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"cadena.jpg"
     ::oUtil:SayImage( nRowFoot,15.65, 0.80,1.00, cFileBMP, .T., .F. )

     UTILPDF ::oUtil 26.15-nSellos, 0.7 SAY "Cadena original del complemento de certificacion digital del sat" FONT ::aFonts[6] SIZE 6
     nSellos:= 0.50
  ENDIF

  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_cadena"],nStart,100)
  nLinea:= 26.50-nSellos
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 7
     nStart+= 100
     cSello:= SUBSTR(::hCFD["cfdi_cadena"], nStart,100)
     nLinea+= 0.30
  ENDDO

  cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
              "?id=" + AllTrim( ::hCFD["cfdi_uuid"] ) + ;
              "&re=" + AllTrim( ::hCFD["cfdi_rfc_empresa"])         + ;
              "&rr=" + ALLTRIM( ::hCFD["cfdi_rfc_cliente"])  + ;
              "&tt=" + AllTrim( Str(::hCFD["cfdi_total"]) ) + ;
              "&fe=" + Right(AllTrim(::hCFD["cfdi_sello_sat"]),8)

  IF File( ::cFileQR )
     FErase( ::cFileQR )
  ENDIF

  IF !::lVistaPrevia
     ::DrawQR( cCadenaQR, 26-nMenos,17.00, 28.5-nMenos, 20.5 )
  ENDIF

RETURN Nil


*********************************************************************
METHOD Foot_Budget CLASS TFacturaPDF
*********************************************************************
  LOCAL nLineaHorz, nLinea, cLetras, cTexto, cSello, nStart, cCadenaQR,nMenos,nSellos

  nMenos:= 10
  nSellos:= 9
  cLetras:= Num2Letras( ::hCFD["cfdi_total"] )

  UTILPDF ::oUtil LINEA 14.75,0.5 TO 14.75,21.2 WITDH 0.1
  /*
  UTILPDF ::oUtil 15.00, 2.0 SAY "CFDI versión "+ ::hCFD["cfdi_version"] +  " RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)
  */
  UTILPDF ::oUtil 15.25, 4.3 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)


  UTILPDF ::oUtil BOX 16   , 0.5  TO 16.5 ,18.15 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 16   ,18.20 TO 16.5 ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 16.55,18.20 TO 17   ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 17.05,18.20 TO 17.55,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 17.6 ,18.20 TO 18.1 ,21.20 FILLRGB (201/255),(201/255),(201/255)

  UTILPDF ::oUtil 16.35, 16.50 SAY "Sumatoria" FONT ::aFonts[6] SIZE 8
  IF  ::hCFD["cfdi_importe_iva"]==0
         UTILPDF ::oUtil 16.90, 15.40 SAY "002 <iva> Tasa: 0.0000" FONT ::aFonts[6] SIZE 7
  ELSE
         UTILPDF ::oUtil 16.90, 15.40 SAY "002 <iva> Tasa 0.16000" FONT ::aFonts[6] SIZE 7
  ENDIF
  IF ::cEsComplemento=="HONORARIOS"
         UTILPDF ::oUtil 17.40, 15.40 SAY "001 <isr> Tasa 0.1000" FONT ::aFonts[6] SIZE 7
  ELSEIF ::cEsComplemento=="ISR-OG"
         UTILPDF ::oUtil 17.40, 15.40 SAY "001 <isr> Tasa 0.0125" FONT ::aFonts[6] SIZE 7
  ENDIF

  UTILPDF ::oUtil 17.95, 16.50 SAY "T O T A L" FONT ::aFonts[6] SIZE 8

  ::CMSAYRECT(16.07, 17.5, ;
             Transform(::hCFD["cfdi_subtotal"],'9,999,999.99'),;
             ::aFonts[2],11,,,,,16.07,17.5,22.50,21,2)
  ::CMSAYRECT(16.56, 17.5, ;
             Transform(::hCFD["cfdi_importe_iva"],'9,999,999.99'),;
             ::aFonts[2],11,,,,,16.55,17.5,23.00,21,2)

  ::nISR_Ret:= ::oSQLFacturas:retener_isr
  ::CMSAYRECT(17.10, 17.5, ;
             Transform(::nISR_Ret,'99,999,999.99'),;
             ::aFonts[2],11,,,,,17.10,17.5,23.57,21,2)

  ::CMSAYRECT(17.65, 17.5, ;
             Transform(::hCFD["cfdi_total"],'99,999,999.99'),;
             ::aFonts[2],11,,,,,17.65,17.5,24.00,21,2)

  UTILPDF ::oUtil 16.35, 0.7 SAY cLetras FONT ::aFonts[2] SIZE 8

  UTILPDF ::oUtil 16.80, 1 SAY "Método de pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 17.10, 1 SAY "Forma de pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 17.42, 1 SAY "Condiciones pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 17.75, 1 SAY "Tipo de moneda" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 16.80, 3.30 SAY ::hCFD["cfdi_metodo_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 17.10, 3.30 SAY ::hCFD["cfdi_forma_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 17.42, 3.30 SAY ::hCFD["cfdi_condicion_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 17.75, 3.30 SAY "MXN" FONT ::aFonts[6] SIZE 7

  UTILPDF ::oUtil 18.45, 0.7 SAY "Sello Digital CFDI" FONT ::aFonts[6] SIZE 7
  nLinea:= 18.75
  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_sello_cfd"],nStart,90)
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 8
     nStart+= 90
     cSello:= SUBSTR(::hCFD["cfdi_sello_cfd"], nStart,90)
     nLinea+= 0.30
  ENDDO

  nLinea:= nLinea+0.30
  UTILPDF ::oUtil nLinea, 0.7 SAY "Sello Digital SAT" FONT ::aFonts[6] SIZE 7
  nLinea:= nLinea+0.35
  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_sello_sat"],nStart,90)
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 8
     nStart+= 90
     cSello:= SUBSTR(::hCFD["cfdi_sello_sat"], nStart,90)
     nLinea+= 0.30
  ENDDO

  nLinea:= nLinea+0.30
  UTILPDF ::oUtil nLinea, 0.7 SAY "Cadena original del complemento de certificación digital del sat" FONT ::aFonts[6] SIZE 7
  nLinea:= nLinea+0.35
  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_cadena"],nStart,95)
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 8
     nStart+= 95
     cSello:= SUBSTR(::hCFD["cfdi_cadena"], nStart,95)
     nLinea+= 0.30
  ENDDO

  cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
              "?id=" + AllTrim( ::hCFD["cfdi_uuid"] ) + ;
              "&re=" + AllTrim( ::hCFD["cfdi_rfc_empresa"])         + ;
              "&rr=" + ALLTRIM( ::hCFD["cfdi_rfc_cliente"])  + ;
              "&tt=" + AllTrim( Str(::hCFD["cfdi_total"]) ) + ;
              "&fe=" + Right(AllTrim(::hCFD["cfdi_sello_sat"]),8)
  IF File( ::cFileQR )
     FErase( ::cFileQR )
  ENDIF

  IF !::lVistaPrevia
     ::DrawQR( cCadenaQR, 20.5,17.00, 23, 20.5 )
  ENDIF

RETURN Nil

*********************************************************************
METHOD Rows_DetalleBudget() CLASS TFacturaPDF
*********************************************************************
  LOCAL hNode, hIndex, nReglon, nLenDetalle, nn, nLinea, nStart, nWidth, cDescrip
  LOCAL cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio,cID_Importe
  LOCAL cID_ClaveSAT, cID_UnidadSAT,cID_NombreSAT,cSQLQuery,aConceptos,oSQLComplePagos
  LOCAL hConceptos,hImpuesto,hTraslado,hRetencion,cNombreUnidad,cRetorno
  LOCAL aTraslados,aRetencion,xImpuestos,cBase,cNombre,lPrimero,oSQLItems,lDescrip

  aTraslados:= {}
  aRetencion:= {}
  ::nLinea:= 6.8
  nReglon:= 0
  nLinea:= ::nLinea
  lDescrip:= .F.
  ::oSQLDetalle:GoTop()
  DO WHILE !::oSQLDetalle:EOF()
      IF !Empty(::oSQLDetalle:nom_item)
         ++nReglon
         IF nReglon > 65
            UTILPDF ::oUtil BOX nLinea-0.05,0.5 TO nLinea+0.45,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
            UTILPDF ::oUtil nLinea+0.35,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 10
            ::AddPage() // Nueva Pagina
            ::Head_Factura_bonito()
            ::nLinea:= 6.8
            nLinea:= ::nLinea
            nReglon:= 0
         ENDIF
         cSQLQuery:= "SELECT * FROM cat_articulos WHERE "+;
                     "id_item='" + ::oSQLDetalle:id_item + "'"
         oSQLItems:= AppData:oMySQLMain:Query(cSQLQuery)
         oSQLItems:Open()

         cID_ClaveSAT:= oSQLItems:clave_sat
         cID_UnidadSAT:= oSQLItems:unidad_sat
         cID_Clave:= oSQLItems:id_item
         cID_Descrip:= IF( oSQLItems:nombre_item==NIL, ::oSQLDetalle:nom_item, oSQLItems:nombre_item )
         cID_Cantidad:= ::oSQLDetalle:cantidad
         cID_Unidad:= oSQLItems:unidad
         cID_Precio:= ::oSQLDetalle:precio
         cID_Importe:= ::oSQLDetalle:total
         cNombreUnidad:= ""
         cID_NombreSAT:= ""
         IF cID_UnidadSAT!=NIL
            cSQLQuery:= "SELECT nombre_unidad FROM cat_unidades_sat "+;
                        "WHERE id_unidad='"+AllTrim(cID_UnidadSAT)+"'"
            cNombreUnidad:= AppData:oMySQLMain:QueryValue(cSQLQuery)
         ENDIF
         IF cID_ClaveSAT!=NIL
         cSQLQuery:= "SELECT nombre_producto FROM cat_productos_sat WHERE "+;
                     "id_producto='" + cID_ClaveSAT + "'"
         cID_NombreSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)
         ENDIF
         UTILPDF ::oUtil nLinea, 0.60 SAY cID_ClaveSAT FONT ::aFonts[2] SIZE 7
         UTILPDF ::oUtil nLinea, 1.95 SAY cID_Clave FONT ::aFonts[2] SIZE 7
         UTILPDF ::oUtil nLinea, 3.85 SAY cID_UnidadSAT FONT ::aFonts[2] SIZE 7

         ::CMSAYRECT(nLinea-0.2, 11.70, Transform(cID_Cantidad,'9999'), ;
                           ::aFonts[2], 7,,,,,nLinea-0.2,11.70,nLinea-0.2,12.5,2)

         ::CMSAYRECT(nLinea-0.2, 12.5, Transform(cID_Precio,'999,999.99'), ;
                           ::aFonts[2], 7,,,,,nLinea-0.2,12.5,nLinea-0.2,14.25,2)

         ::CMSAYRECT(nLinea-0.2, 19.00, AllTrim(Transform(cID_Importe,'999,999.99')), ;
                           ::aFonts[2], 7,,,,,nLinea-0.2,19.00,nLinea-0.2,21.00,2)

         IF Len( AllTrim(cID_Descrip)) > 35
            lPrimero:= .T.
            nStart:= 1
            cNombre:= SUBSTR(AllTrim(cID_Descrip),1,35)
            UTILPDF ::oUtil nLinea,6.80 SAY cNombre FONT ::aFonts[2] SIZE 7
            cNombre:= SUBSTR(AllTrim(cID_Descrip),36)
            nLinea+= 0.25
            UTILPDF ::oUtil nLinea,6.80 SAY cNombre FONT ::aFonts[2] SIZE 7
            nLinea+= 0.25
         ELSE
            UTILPDF ::oUtil nLinea, 6.80 SAY Left(cID_Descrip,35) FONT ::aFonts[2] SIZE 7
            nLinea += 0.25
         ENDIF
         IF cNombreUnidad=NIL
            cNombreUnidad:= "Sin Unidad SAT"
         ENDIF
         IF cNombreUnidad=="ACT"
            UTILPDF ::oUtil nLinea, 4.10 SAY cNombreUnidad FONT ::aFonts[2] SIZE 7
         ELSE
            UTILPDF ::oUtil nLinea, 3.85 SAY cNombreUnidad FONT ::aFonts[2] SIZE 7
         ENDIF
         IF cID_NombreSAT=NIL
            cID_NombreSAT:= "Sin Clave SAT"
         ENDIF
         UTILPDF ::oUtil nLinea, 6.80 SAY Left(cID_NombreSAT,35) FONT ::aFonts[2] SIZE 7
         nLinea += 0.25
         IF !Empty( ::oSQLDetalle:descripcion_item )
            ::CMSAYRECT(nLinea, 3.85, AllTrim(::oSQLDetalle:descripcion_item), ::aFonts[2], 7,,,,,nLinea,3.85,14.50,17,1)
            lDescrip:= .T.
         ENDIF
         nLinea += 0.4
         ::nLinea:= nLinea
      ENDIF
      ::oSQLDetalle:Skip()
  ENDDO
  IF nReglon >= 45 .AND. nReglon < 55
               UTILPDF ::oUtil BOX nLinea-0.05,0.5 TO nLinea+0.45,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
               UTILPDF ::oUtil nLinea+0.35,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 10
     ::AddPage()
     ::Head_Factura_bonito()
  ENDIF
  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "fecha_factura='"+DToS(::oSQLFacturas:fecha_factura)+"' AND "+;
              "folio_factura='"+::oSQLFacturas:folio_factura+"' AND "+;
              "id_empresa='"+::oSQLFacturas:id_empresa+"'"
  oSQLComplePagos:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLComplePagos:nCursorLocation:= adUseClient
  oSQLComplePagos:nCursorType:= adOpenDynamic
  oSQLComplePagos:nLockType:= adLockOptimistic
  oSQLComplePagos:Open()
  oSQLComplePagos:GoTop()
  IF oSQLComplePagos:RecCount() > 0
     IF lDescrip
        nLinea+= 3
     ENDIF
        UTILPDF ::oUtil nLinea, 3.00 SAY "Documentos Relacionados: " FONT ::aFonts[2] SIZE 8
        DO WHILE !oSQLComplePagos:EOF()
           nLinea += 0.30
           UTILPDF ::oUtil nLinea, 3.50 SAY "Tipo de Relación: " FONT ::aFonts[2] SIZE 7
           UTILPDF ::oUtil nLinea, 7.00 SAY oSQLComplePagos:tipo_relacion_cfdi FONT ::aFonts[2] SIZE 7
           nLinea += 0.30
           UTILPDF ::oUtil nLinea, 3.50 SAY "UUIDs Relacionados: " FONT ::aFonts[2] SIZE 7
           UTILPDF ::oUtil nLinea, 7.00 SAY oSQLComplePagos:UUID FONT ::aFonts[2] SIZE 7
           nLinea += 0.25
           oSQLComplePagos:Skip()
        ENDDO
  ENDIF

RETURN NIL


*********************************************************************
METHOD Foot_Factura CLASS TFacturaPDF
*********************************************************************
  LOCAL nLineaHorz,nLinea,cLetras,cTexto,cSello,nStart,cCadenaQR,nMenos,nSellos
  LOCAL nRowFoot,cFileBMP,nRowCuenta
  LOCAL aNotas,aImp,cRet,nL

  IF ValType(::hCFD["cfdi_total"])='C'
     ::hCFD["cfdi_total"]:= Val(::hCFD["cfdi_total"])
  ENDIF
  IF ValType(::hCFD["cfdi_subtotal"])='C'
     ::hCFD["cfdi_subtotal"]:= Val(::hCFD["cfdi_subtotal"])
  ENDIF
  IF ValType(::hCFD["cfdi_importe_iva"])='C'
     ::hCFD["cfdi_importe_iva"]:= Val(::hCFD["cfdi_importe_iva"])
  ENDIF
  IF ValType(::hCFD["cfdi_total"])='C'
     ::hCFD["cfdi_total"]:= Val(::hCFD["cfdi_total"])
  ENDIF
  IF ValType(::hCFD["cfdi_iva_retenido"])='C'
     IF !Empty(::hCFD["cfdi_iva_retenido"])
        ::hCFD["cfdi_iva_retenido"]:= Val(::hCFD["cfdi_iva_retenido"])
     ENDIF
  ENDIF
  IF ValType(::hCFD["cfdi_isr_retenido"])='C'
     IF !Empty(::hCFD["cfdi_isr_retenido"])
        ::hCFD["cfdi_isr_retenido"]:= Val(::hCFD["cfdi_isr_retenido"])
     ENDIF
  ENDIF
  IF ValType(::hCFD["cfdi_descuento"])='C'
     IF !Empty(::hCFD["cfdi_descuento"])
        ::hCFD["cfdi_descuento"]:= Val(::hCFD["cfdi_descuento"])
     ENDIF
  ENDIF
  IF ::oSQLFacturas:lOnEdit()
     ::oSQLFacturas:Cancel()
  ENDIF
  IF ::oSQLEmpresas:tipo_factura!="OG" .and. ::oSQLEmpresas:tipo_factura!="OT"
     IF !::cPdf2Zip
        // UPDATE directo por la llave y no Edit()/Update() del dataset: XmlExists()
        // puede haber guardado xml_pac despues de leerlo y Xailer cancela el Update.
        AppData:oMySQLMain:Execute( AppData:oMySQLMain:BuildSQLSt( ;
           "UPDATE facturas_historico SET sumatoria=?, descuentos=?, iva=?, total=? " + ;
           "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=?", ;
           IIF( HB_ISNUMERIC( ::hCFD["cfdi_subtotal"] ), ::hCFD["cfdi_subtotal"], 0 ), ;
           IIF( HB_ISNUMERIC( ::hCFD["cfdi_descuento"] ), ::hCFD["cfdi_descuento"], 0 ), ;
           IIF( HB_ISNUMERIC( ::hCFD["cfdi_importe_iva"] ), ::hCFD["cfdi_importe_iva"], 0 ), ;
           IIF( HB_ISNUMERIC( ::hCFD["cfdi_total"] ), ::hCFD["cfdi_total"], 0 ), ;
           OG_Fac_Empresa( Self ), ::oSQLFacturas:folio_factura, ::oSQLFacturas:fecha_factura ) )
     ENDIF
     nMenos:= 1.5
     nSellos:= 0.5
  ELSE
     IF ::hCFD["cfdi_rfc_cliente"]=="XAXX010101000"
        nMenos:= 1.5
        nSellos:= 0.5
     ELSE
        nMenos:= 10
        nSellos:= 9
     ENDIF
  ENDIF
  cLetras:= Num2Letras( ::hCFD["cfdi_total"] )

  aImp:= OG_Fac_Impuestos( Self )
  nRowFoot:= 21.85-nMenos-1.5

  nRowFoot:= 21.85-nMenos-0.35

  UTILPDF ::oUtil nRowFoot+.25, 4.3 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)

  UTILPDF ::oUtil LINEA 21.85-nMenos,0.5 TO 21.91-nMenos,21.2 WITDH 0.1

  UTILPDF ::oUtil BOX 22-nMenos   ,  0.5 TO 22.5-nMenos ,18.15 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 22-nMenos   ,18.20 TO 22.5-nMenos ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 22.55-nMenos ,18.20 TO 23-nMenos  ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 23.05-nMenos ,18.20 TO 23.55-nMenos,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 23.6-nMenos  ,18.20 TO 24.1-nMenos ,21.20 FILLRGB (201/255),(201/255),(201/255)

  IF ::hCFD["cfdi_descuento"] > 0
     UTILPDF ::oUtil BOX 24.16-nMenos ,18.20 TO 24.66-nMenos,21.20 FILLRGB (201/255),(201/255),(201/255)
     UTILPDF ::oUtil  22.35-nMenos, 16.50 SAY "SubTotal->" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil  22.90-nMenos, 16.50 SAY "Descuentos" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil  23.45-nMenos, 15.25 SAY "Subtotal Descuentos" FONT ::aFonts[6] SIZE 8
     // Impuestos del XML: "IVA 16%", "IVA 16% / IVA 0%", "IVA Exento"...
     OG_Pagos_Texto( Self, 24.00-nMenos, 10.00, 18.10, aImp[1][1] + IIF( Len( aImp[1] ) > 1, " / " + aImp[1][2], "" ) + IIF( Len( aImp[1] ) > 2, " ...", "" ), 6, 8, 2 )
     UTILPDF ::oUtil  24.55-nMenos, 16.50 SAY "T o t a l->" FONT ::aFonts[6] SIZE 8
     ::CMSAYRECT(22.07-nMenos, 17.5, Transform(::hCFD["cfdi_subtotal"],'9,999,999.99'), ::aFonts[2],11,,,,,22.07-nMenos,17.5,22.07-nMenos,21,2)
     ::CMSAYRECT(22.57-nMenos, 17.5, Transform(::hCFD["cfdi_descuento"],'9,999,999.99'), ::aFonts[2],11,,,,,22.57-nMenos,17.5,22.57-nMenos,21,2)
     ::CMSAYRECT(23.12-nMenos, 17.5, Transform(::hCFD["cfdi_subtotal"]-::hCFD["cfdi_descuento"],'9,999,999.99'), ::aFonts[2],11,,,,,23.12-nMenos,17.5,23.12-nMenos,21,2)
     ::CMSAYRECT(23.67-nMenos, 17.5, Transform(::hCFD["cfdi_importe_iva"],'99,999,999.99'), ::aFonts[2],11,,,,,23.67-nMenos,17.5,23.67-nMenos,21,2)
     ::CMSAYRECT(24.22-nMenos, 17.5, Transform(::hCFD["cfdi_total"],'99,999,999.99'), ::aFonts[2],11,,,,,24.22-nMenos,17.5,24.22-nMenos,21,2)
  ELSE
     UTILPDF ::oUtil  22.35-nMenos, 16.50 SAY "SubTotal->" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil  22.90-nMenos, 16.25 SAY "Descuento" FONT ::aFonts[6] SIZE 8
     // Impuestos del XML: "IVA 16%", "IVA 16% / IVA 0%", "IVA Exento"...
     OG_Pagos_Texto( Self, 23.40-nMenos, 10.00, 18.10, aImp[1][1] + IIF( Len( aImp[1] ) > 1, " / " + aImp[1][2], "" ) + IIF( Len( aImp[1] ) > 2, " ...", "" ), 6, 8, 2 )
     UTILPDF ::oUtil  23.95-nMenos, 16.50 SAY "T o t a l->" FONT ::aFonts[6] SIZE 8
     // UTILPDF ::oUtil 22.35-nMenos, 0.7 SAY cLetras FONT ::aFonts[2] SIZE 8
     ::CMSAYRECT(22.07-nMenos, 17.5, Transform(::hCFD["cfdi_subtotal"],'9,999,999.99'), ::aFonts[2],11,,,,,22.07-nMenos,17.5,22.60-nMenos,21,2)
     ::CMSAYRECT(22.57-nMenos, 17.5, Transform(::hCFD["cfdi_descuento"],'9,999,999.99'), ::aFonts[2],11,,,,,22.57-nMenos,17.5,23.10-nMenos,21,2)
     ::CMSAYRECT(23.12-nMenos, 17.5, Transform(::hCFD["cfdi_importe_iva"],'99,999,999.99'), ::aFonts[2],11,,,,,23.12-nMenos,17.5,23.65-nMenos,21,2)
     ::CMSAYRECT(23.67-nMenos, 17.5, Transform(::hCFD["cfdi_total"],'99,999,999.99'), ::aFonts[2],11,,,,,23.67-nMenos,17.5,24.2-nMenos,21,2)
  ENDIF
  UTILPDF ::oUtil 22.35-nMenos, 0.7 SAY cLetras FONT ::aFonts[2] SIZE 8
  // Retenciones (el Total ya viene neto): "Ret. ISR 10%: 1,000.00".
  IF Len( aImp[2] ) > 0
     cRet:= ""
     AEval( aImp[2], {|a| cRet+= IIF( Empty( cRet ), "", "   " ) + a[1] + ": " + AllTrim( Transform( a[2], '99,999,999.99' ) ) } )
     UTILPDF ::oUtil 22.80-nMenos, 0.7 SAY cRet FONT ::aFonts[2] SIZE 8
  ENDIF

  // Leyenda fiscal / NOTAS: arriba de la linea del pie, sin encimarse con el
  // importe con letra. Rows_Factura reserva su alto (OG_Fac_LimiteFinal).
  aNotas:= OG_Fac_Notas( Self )
  FOR nL:= 1 TO Len( aNotas )
     UTILPDF ::oUtil 21.42-nMenos-0.30*( Len( aNotas ) - nL ), 0.80 SAY aNotas[ nL ] FONT ::aFonts[2] SIZE 8
  NEXT
  /*
  IF ::oSQLFacturas:NOTAS!=NIL
     IF !Empty(::oSQLFacturas:NOTAS)
        nRowFoot:= 22.60-nMenos
        ::CMSAYRECT(nRowFoot, 0.80,AllTrim(::oSQLFacturas:NOTAS), ::aFonts[2], 8,,,,,nRowFoot,0.80,nRowFoot+1,21.00,1)
     ENDIF
  ENDIF
  */

  IF ::hCFD["cfdi_rfc_empresa"]=="MOEL950228RS9" // .OR. ::hCFD["cfdi_rfc_empresa"]=="MOEC900220Q87"
        nRowCuenta:= 22.35-nMenos+0.45

        cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"banco.jpg"
        ::oUtil:SayImage( nRowCuenta, 0.50, 0.60, 0.50, cFileBMP, .T., .F. )

        UTILPDF ::oUtil nRowCuenta,1.50 SAY "Favor de realizar su pago poniendo como referencia su Número de Cliente" ;
                FONT ::aFonts[2] SIZE 7 COLOR RGB 86/255,86/255,86/255
        UTILPDF ::oUtil nRowCuenta+0.45,1.50 SAY "BANCOMER" FONT ::aFonts[2] SIZE 7 COLOR RGB 0/255,0/255,0/255
        UTILPDF ::oUtil nRowCuenta+0.25,3.00 SAY "NOMBRE:" FONT ::aFonts[2]  SIZE 7 COLOR RGB 137/255,58/255,39/255
        UTILPDF ::oUtil nRowCuenta+0.50,3.00 SAY "CUENTA:" FONT ::aFonts[2]  SIZE 7 COLOR RGB 137/255,58/255,39/255
        UTILPDF ::oUtil nRowCuenta+0.75,3.00 SAY "CLABE:" FONT ::aFonts[2]   SIZE 7 COLOR RGB 137/255,58/255,39/255

        UTILPDF ::oUtil nRowCuenta+0.25,4.30 SAY "LUIS DONALDO MORENO ESQUINCA" FONT ::aFonts[2] SIZE 7
        UTILPDF ::oUtil nRowCuenta+0.50,4.30 SAY "047 265 8917  SUC 4785" FONT ::aFonts[2] SIZE 7
        UTILPDF ::oUtil nRowCuenta+0.75,4.30 SAY "0121 0000 4726 5891 71" FONT ::aFonts[2] SIZE 7

  ENDIF

  IF ::oSQLEmpresas:tipo_factura=="OG" .OR. ::oSQLEmpresas:tipo_factura=="OT"
     nRowFoot:= 24.00-nSellos

     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"sello.jpg"
     ::oUtil:SayImage( nRowFoot,15.68, 0.80,1.00, cFileBMP, .T., .F. )

     UTILPDF ::oUtil 23.23-nSellos, 0.7 SAY "Sello Digital CFDI" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 24.65-nSellos, 0.7 SAY "Sello Digital SAT" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 26.25-nSellos, 0.7 SAY "Cadena original del complemento de certificacion digital del sat" FONT ::aFonts[6] SIZE 8

     nRowFoot:= 25.55-nSellos
     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"cadena.jpg"
     ::oUtil:SayImage( nRowFoot+0.5,15.70, 0.80,1.00, cFileBMP, .T., .F. )
     /*
     UTILPDF ::oUtil 28.25-nSellos, 2.0 SAY "CFDI versión " + ::hCFD["cfdi_version"] + " RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[5] SIZE 7
     UTILPDF ::oUtil 28.55-nSellos, 2.0 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
             FONT ::aFonts[5] SIZE 7
     */
  ELSE
     nRowFoot:= 25.55
     nSellos:= .55
     UTILPDF ::oUtil 24.15-nMenos, 0.7 SAY "Sello Digital SAT" FONT ::aFonts[6] SIZE 6
  ENDIF
  //
  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_sello_cfd"],nStart,100)
  nLinea:= 23.50-nSellos
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 7
     nStart+= 100
     cSello:= SUBSTR(::hCFD["cfdi_sello_cfd"], nStart,100)
     nLinea+= 0.30
  ENDDO

  IF ::oSQLEmpresas:tipo_factura!="OG" .and. ::oSQLEmpresas:tipo_factura!="OT"
     nSellos:= -0.90
     nRowFoot:= 22.15-nSellos

     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"sello.jpg"
     ::oUtil:SayImage( nRowFoot,15.65, 0.80,1.00, cFileBMP, .T., .F. )
     UTILPDF ::oUtil 23.23-nSellos, 0.7 SAY "Sello Digital CFDI" FONT ::aFonts[6] SIZE 6
     nSellos:= 0.25
  ENDIF

  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_sello_sat"],nStart,100)
  IF ::oSQLEmpresas:tipo_factura!="OG" .and. ::oSQLEmpresas:tipo_factura!="OT"
     nLinea:= 24.66-nSellos
  ELSE
     nLinea:= 24.95-nSellos
  ENDIF
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 7
     nStart+= 100
     cSello:= SUBSTR(::hCFD["cfdi_sello_sat"], nStart,100)
     nLinea+= 0.30
  ENDDO

  IF ::oSQLEmpresas:tipo_factura!="OG" .and. ::oSQLEmpresas:tipo_factura!="OT"
     nSellos:= 0.50
     nRowFoot:= 25.50-nSellos
     cFileBMP:= Application:cDirectory + hb_ps()+"bitmaps"+ hb_ps()+"formatos"+ hb_ps()+"cadena.jpg"
     ::oUtil:SayImage( nRowFoot+0.5,15.65, 0.80,1.00, cFileBMP, .T., .F. )
     UTILPDF ::oUtil 26.15-nSellos, 0.7 SAY "Cadena original del complemento de certificacion digital del sat" FONT ::aFonts[6] SIZE 6
     nSellos:= 0.50
  ENDIF
  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_cadena"],nStart,100)
  nLinea:= 26.50-nSellos
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 7
     nStart+= 100
     cSello:= SUBSTR(::hCFD["cfdi_cadena"], nStart,100)
     nLinea+= 0.30
  ENDDO

  cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
              "?id=" + AllTrim( ::hCFD["cfdi_uuid"] ) + ;
              "&re=" + AllTrim( ::hCFD["cfdi_rfc_empresa"])         + ;
              "&rr=" + ALLTRIM( ::hCFD["cfdi_rfc_cliente"])  + ;
              "&tt=" + AllTrim( Str(::hCFD["cfdi_total"]) ) + ;
              "&fe=" + Right(AllTrim(::hCFD["cfdi_sello_sat"]),8)

  IF File( ::cFileQR )
     FErase( ::cFileQR )
  ENDIF
  // Generar_QR( ::cFileQR, cCadenaQR )
  IF ::lVistaPrevia
     // Sin timbrar: sin QR.
  ELSEIF ::oSQLEmpresas:tipo_empresa=="OT"
     ::DrawQR( cCadenaQR, 15.10,17.15,18.50,20.55 )
  ELSE
     ::DrawQR( cCadenaQR, 27,17,27,18 )
  ENDIF

RETURN Nil

*******************************************************************************
// Lineas de Albaran Cliente
*******************************************************************************
METHOD Rows_Detalle() CLASS TFacturaPDF
  LOCAL hNode, hIndex, nReglon, nLenDetalle, nn, nLinea, nStart, nWidth, cDescrip
  LOCAL cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio,cID_Importe
  LOCAL cID_ClaveSAT, cID_UnidadSAT,cID_NombreSAT,cSQLQuery,aConceptos,oSQLComplePagos
  LOCAL hConceptos,hImpuesto,hTraslado,hRetencion,cNombreUnidad,cRetorno
  LOCAL aTraslados,aRetencion,xImpuestos,cBase,cNombre,lPrimero,oSQLItems

  aTraslados:= {}
  aRetencion:= {}
  ::nLinea:= 6.8
  nReglon:= 0
  nLinea:= ::nLinea

  ::oSQLDetalle:GoTop()
  DO WHILE !::oSQLDetalle:EOF()
      IF !Empty(::oSQLDetalle:nom_item)
         ++nReglon
         IF nReglon > 65
            UTILPDF ::oUtil BOX nLinea-0.05,0.5 TO nLinea+0.45,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
            UTILPDF ::oUtil nLinea+0.35,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 10
            ::AddPage() // Nueva Pagina
            ::Head_Factura_bonito()
            ::nLinea:= 6.8
            nLinea:= ::nLinea
            nReglon:= 0
         ENDIF
         cSQLQuery:= "SELECT * FROM cat_articulos WHERE "+;
                     "id_item='" + ::oSQLDetalle:id_item + "'"
         oSQLItems:= AppData:oMySQLMain:Query(cSQLQuery)
         oSQLItems:Open()

         cID_ClaveSAT:= oSQLItems:clave_sat
         cID_UnidadSAT:= oSQLItems:unidad_sat
         cID_Clave:= oSQLItems:id_item
         cID_Descrip:= IF( oSQLItems:nombre_item==NIL, ::oSQLDetalle:nom_item, oSQLItems:nombre_item )
         cID_Cantidad:= ::oSQLDetalle:cantidad
         cID_Unidad:= oSQLItems:unidad
         cID_Precio:= ::oSQLDetalle:precio
         cID_Importe:= ::oSQLDetalle:total
         cNombreUnidad:= ""
         cID_NombreSAT:= ""
         IF cID_UnidadSAT!=NIL
            cSQLQuery:= "SELECT nombre_unidad FROM cat_unidades_sat "+;
                        "WHERE id_unidad='"+AllTrim(cID_UnidadSAT)+"'"
            cNombreUnidad:= AppData:oMySQLMain:QueryValue(cSQLQuery)
         ENDIF
         IF cID_ClaveSAT!=NIL
         cSQLQuery:= "SELECT nombre_producto FROM cat_productos_sat WHERE "+;
                     "id_producto='" + cID_ClaveSAT + "'"
         cID_NombreSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)
         ENDIF
         UTILPDF ::oUtil nLinea, 0.60 SAY cID_ClaveSAT FONT ::aFonts[2] SIZE 7
         UTILPDF ::oUtil nLinea, 1.95 SAY cID_Clave FONT ::aFonts[2] SIZE 7
         UTILPDF ::oUtil nLinea, 3.85 SAY cID_UnidadSAT FONT ::aFonts[2] SIZE 7
         IF ::oSQLEmpresas:tipo_factura=="FYV"
            ::CMSAYRECT(nLinea-0.2, 11.75, Transform(cID_Cantidad,'9999.99'), ;
                              ::aFonts[2], 7,,,,,nLinea-0.2,11.75,nLinea-0.2,13,2)
         ELSE
            ::CMSAYRECT(nLinea-0.2, 11.75, Transform(cID_Cantidad,'9999'), ;
                              ::aFonts[2], 7,,,,,nLinea-0.2,11.75,nLinea-0.2,13,2)
         ENDIF
         ::CMSAYRECT(nLinea-0.2, 12.5, Transform(cID_Precio,'999,999.99'), ;
                           ::aFonts[2], 7,,,,,nLinea-0.2,12.5,nLinea-0.2,14.25,2)

         ::CMSAYRECT(nLinea-0.2, 14.50, AllTrim(Transform(cID_Importe,'9,999,999.99')), ;
                           ::aFonts[2], 7,,,,,nLinea-0.2,14.50,nLinea-0.2,15.75,2)
         IF Len( AllTrim(cID_Descrip)) > 35
            lPrimero:= .T.
            nStart:= 1
            cNombre:= SUBSTR(AllTrim(cID_Descrip),1,35)
            UTILPDF ::oUtil nLinea,6.80 SAY cNombre FONT ::aFonts[2] SIZE 7
            cNombre:= SUBSTR(AllTrim(cID_Descrip),36)
            nLinea+= 0.25
            UTILPDF ::oUtil nLinea,6.80 SAY cNombre FONT ::aFonts[2] SIZE 7
            nLinea+= 0.25
         ELSE
            UTILPDF ::oUtil nLinea, 6.80 SAY Left(cID_Descrip,35) FONT ::aFonts[2] SIZE 7
            nLinea += 0.25
         ENDIF
         IF cNombreUnidad=NIL
            cNombreUnidad:= "Sin Unidad SAT"
         ENDIF
         IF cNombreUnidad=="ACT"
            UTILPDF ::oUtil nLinea, 4.10 SAY cNombreUnidad FONT ::aFonts[2] SIZE 7
         ELSE
            UTILPDF ::oUtil nLinea, 3.85 SAY cNombreUnidad FONT ::aFonts[2] SIZE 7
         ENDIF
         IF cID_NombreSAT=NIL
            cID_NombreSAT:= "Sin Clave SAT"
         ENDIF
         UTILPDF ::oUtil nLinea, 6.80 SAY Left(cID_NombreSAT,35) FONT ::aFonts[2] SIZE 7
         nLinea += 0.4
         ::nLinea:= nLinea
      ENDIF
      ::oSQLDetalle:Skip()
  ENDDO
  IF nReglon >= 45 .AND. nReglon < 55
               UTILPDF ::oUtil BOX nLinea-0.05,0.5 TO nLinea+0.45,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
               UTILPDF ::oUtil nLinea+0.35,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 10
     ::AddPage()
     ::Head_Factura_bonito()
  ENDIF
  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "fecha_factura='"+DToS(::oSQLFacturas:fecha_factura)+"' AND "+;
              "folio_factura='"+::oSQLFacturas:folio_factura+"' AND "+;
              "id_empresa='"+::oSQLFacturas:id_empresa+"'"
  oSQLComplePagos:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLComplePagos:nCursorLocation:= adUseClient
  oSQLComplePagos:nCursorType:= adOpenDynamic
  oSQLComplePagos:nLockType:= adLockOptimistic
  oSQLComplePagos:Open()
  oSQLComplePagos:GoTop()
  IF oSQLComplePagos:RecCount() > 0
        nLinea += 0.50
        UTILPDF ::oUtil nLinea, 3.00 SAY "Documentos Relacionados: " FONT ::aFonts[2] SIZE 8
        DO WHILE !oSQLComplePagos:EOF()
           nLinea += 0.35
           UTILPDF ::oUtil nLinea, 3.50 SAY "Tipo de RelaciÃ³n: " FONT ::aFonts[2] SIZE 7
           UTILPDF ::oUtil nLinea, 7.00 SAY oSQLComplePagos:tipo_relacion_cfdi FONT ::aFonts[2] SIZE 7
           nLinea += 0.35
           UTILPDF ::oUtil nLinea, 3.50 SAY "UUIDs Relacionados: " FONT ::aFonts[2] SIZE 7
           UTILPDF ::oUtil nLinea, 7.00 SAY oSQLComplePagos:UUID FONT ::aFonts[2] SIZE 7
           nLinea += 0.25
           oSQLComplePagos:Skip()
        ENDDO
  ENDIF


RETURN NIL


*******************************************************************************
/* Reseteamos valores */
*******************************************************************************
METHOD ReseteaLinea() CLASS TFACTURAPDF
   ::nLinea:= 10.5 // Comenzamos de nuevo lineas de factura
Return Nil

*******************************************************************************
/* Validamos si el XML existe en disco */
*******************************************************************************
METHOD XmlExists() CLASS TFacturaPDF
  LOCAL cXML:= "", lArchivo

  ::lSinXML:= .F.
  lArchivo:= hb_FileExists( ::cFileXML )
  IF !lArchivo
     // Sin archivo: si la BD tiene el XML timbrado (xml_pac) se regenera
     // el .xml en su carpeta y se imprime con la rutina con XML.
     cXML:= OG_Fac_XmlPac( Self )
     IF Empty( cXML )
        // Timbrada sin XML en ningun lado: se imprime desde la BD.
        ::lSinXML:= !Empty( OG_Fac_UUID( Self ) )
        RETURN .F.
     ENDIF
     hb_DirBuild( hb_FNameDir( ::cFileXML ) )
     hb_MemoWrit( ::cFileXML, cXML )
  ELSE
     cXML := hb_MemoRead( ::cFileXML )
  ENDIF
  // Algunos archivos creados con MemoWrit terminan en EOF DOS (0x1A).
  DO WHILE Len( cXML ) > 0 .AND. Right( cXML, 1 ) == Chr( 26 )
     cXML := Left( cXML, Len( cXML ) - 1 )
  ENDDO

  ::hXML := mxmlLoadString( NIL, cXML, @type_cb() )
  IF !hb_IsPointer( ::hXML )
     AvisoGrande( "No es posible interpretar el XML:" + CRLF + ::cFileXML )
     RETURN .F.
  ENDIF

  // Hay archivo pero la BD no tiene su copia: guardarla (asi se llenan las viejas).
  IF lArchivo
     OG_Fac_GuardarPac( Self, cXML )
  ENDIF

  ::hHash := {=>}
  ::InitHASH()
RETURN .T.

*******************************************************************************
/* Validamos si el XML existe en disco */
*******************************************************************************
METHOD LoadSQLData() CLASS TFacturaPDF
  LOCAL xVarAuxiliar,nn,nLenPagos,aUsoCFD,aFormaPago,aMetodoPago,aRegimen,cSQLQuery
  LOCAL aPeriocidad,aMeses

  ::InitHASH()

  aPeriocidad:= { "01 Diario", ;
                  "02 Semanal", ;
                  "03 Quincenal", ;
                  "04 Mensual",;
                  "05 Bimestral" }
  aMeses:= { "01 Enero", ;
             "02 Febrero", ;
             "03 Marzo", ;
             "04 Abrl", ;
             "05 Mayo", ;
             "06 Junio", ;
             "07 Julio", ;
             "08 Agosto", ;
             "09 Septiembre", ;
             "10 Octubre", ;
             "11 Noviembre", ;
             "12 Diciembre" }

  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat"
  aUsoCFD:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_regimen,nombre_regimen FROM cat_regimenfiscal"
  aRegimen:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
  aFormaPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  aMetodoPago:= { "PUE Pago en una sola exhibición", ;
                  "PIP Pago inicial y parcialidades", ;
                  "PPD Pago en parcialidades o diferido"}

  xVarAuxiliar:= ::oSQLFacturas:sumatoria
  IF  xVarAuxiliar ==NIL
        xVarAuxiliar := 0
  ENDIF
   ::hCFD["cfdi_subtotal"]:= xVarAuxiliar

  xVarAuxiliar:= ::oSQLFacturas:iva
  IF  xVarAuxiliar ==NIL
        xVarAuxiliar := 0
  ENDIF
  ::hCFD["cfdi_importe_iva"]:= xVarAuxiliar

  xVarAuxiliar:= ::oSQLFacturas:descuentos
  IF  xVarAuxiliar ==NIL
        xVarAuxiliar := 0
  ENDIF
  ::hCFD["cfdi_descuento"]:= xVarAuxiliar

  xVarAuxiliar:= ::oSQLFacturas:total
  IF xVarAuxiliar ==NIL
     xVarAuxiliar := 0
  ENDIF
  ::hCFD["cfdi_total"]:= xVarAuxiliar

  xVarAuxiliar:= ::oSQLFacturas:fecha_factura
  IF xVarAuxiliar ==NIL
     xVarAuxiliar := 0
  ENDIF
  ::hCFD["cfdi_fecha"]:= xVarAuxiliar

  nLenPagos:= Len(aFormaPago)
  xVarAuxiliar:= ::oSQLFacturas:forma_pago
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_forma_pago"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aFormaPago[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_forma_pago"]:= aFormaPago[nn,1]+ " " + aFormaPago[nn,2]
         ENDIF
     NEXT nn
  ENDIF

  nLenPagos:= Len(aMetodoPago)
  xVarAuxiliar:= ::oSQLFacturas:metodo_pago
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_metodo_pago"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF Left(aMetodoPago[nn],3)==xVarAuxiliar
            ::hCFD["cfdi_metodo_pago"]:= aMetodoPago[nn]
         ENDIF
     NEXT nn
  ENDIF

  xVarAuxiliar:= ::oSQLFacturas:condiciones_pago
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_condicion_pago"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ::oSQLFacturas:cuenta_pago
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_cuenta_pago"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ::oSQLEmpresas:loc_expedicion
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_lugar_exp"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ::oSQLFacturas:folio_factura
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_folio_factura"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ::oSQLFacturas:tipo_comprobante
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_comprobante"]:= xVarAuxiliar
  ENDIF

  nLenPagos:= Len(aRegimen)
  xVarAuxiliar:= AllTrim(::oSQLEmpresas:regimen_fiscal)
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_regimen"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aRegimen[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_regimen"]:= aRegimen[nn,1]+ " " +aRegimen[nn,2]
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= ::oSQLEmpresas:nombre
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_nombre_empresa"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ::oSQLEmpresas:nif
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_rfc_empresa"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= ::oSQLFacturas:nom_cliente
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(xVarAuxiliar,"&amp;",'&',)
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&quot;",'"' )
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&lt;",'<' )
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&gt;",'>' )
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&apos;","'" )
  ENDIF
  xVarAuxiliar:= ::oSQLFacturas:rfc_cliente
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_rfc_cliente"]:= xVarAuxiliar
  ENDIF

  nLenPagos:= Len( aUsoCFD )
  IF ::oSQLFacturas:uso_cfdi!=NIL
     xVarAuxiliar:= AllTrim(::oSQLFacturas:uso_cfdi)
     IF !Empty( xVarAuxiliar )
        ::hCFD["cfdi_uso_cliente"]:= xVarAuxiliar
        FOR nn:= 1 TO nLenPagos
            IF aUsoCFD[nn,1]==xVarAuxiliar
               ::hCFD["cfdi_uso_cliente"]:= aUsoCFD[nn,1]+ " " + aUsoCFD[nn,2]
            ENDIF
        NEXT nn
     ENDIF
  ENDIF
  IF ::oSQLFacturas:rfc_cliente=="XAXX010101000"
     ::hCFD["cfdi_periocidad"]:= ::oSQLFacturas:periocidad
     ::hCFD["cfdi_meses"]:= ::oSQLFacturas:numero_mes
     ::hCFD["cfdi_año"]:= ::oSQLFacturas:numero_anio
  ENDIF
  nLenPagos:= Len( aPeriocidad )

  FOR nn:= 1 TO nLenPagos
      IF Left(aPeriocidad[nn],2)==::oSQLFacturas:periocidad
         ::hCFD["cfdi_periocidad"]:= Left(aPeriocidad[nn],2)+ " " + SubStr( aPeriocidad[nn],4 )
      ENDIF
  NEXT nn

  nLenPagos:= Len(aMeses)
  FOR nn:= 1 TO nLenPagos
      IF Left(aMeses[nn],2)==::oSQLFacturas:numero_mes
         ::hCFD["cfdi_meses"]:= Left(aMeses[nn],2)+ " " + SubStr( aMeses[nn],4 )
      ENDIF
  NEXT nn

  xVarAuxiliar:= ""
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_certi_cfd"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ""
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_uuid"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ""
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_fecha_timbre"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ""
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_certi_sat"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ""
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_sello_sat"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ""
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_sello_cfd"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ::oSQLFacturas:iva_retenido
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_iva_retenido"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ::oSQLFacturas:isr_retenido
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_isr_retenido"]:= xVarAuxiliar
  ENDIF
  ::hCFD["cfdi_cadena"]:= ""

  // Fecha de emision con hora (el encabezado la muestra dd/mm/aaaa hh:mm:ss).
  xVarAuxiliar:= OG_Fac_ISO( ::oSQLFacturas:fecha_factura, OG_Fac_Campo( ::oSQLFacturas, "hora_factura" ) )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_fecha"]:= xVarAuxiliar
  ENDIF

  // Receptor CFDI 4.0. Publico en general: 616 y el CP del lugar de expedicion.
  xVarAuxiliar:= OG_Fac_Campo( ::oSQLFacturas, "codpos_cliente" )
  IF HB_ISCHAR( xVarAuxiliar ) .AND. !Empty( xVarAuxiliar ) .AND. AllTrim( xVarAuxiliar ) != "0"
     ::hCFD["cfdi_codpos_cliente"]:= AllTrim( xVarAuxiliar )
  ELSEIF ::hCFD["cfdi_rfc_cliente"]=="XAXX010101000"
     ::hCFD["cfdi_codpos_cliente"]:= ::hCFD["cfdi_lugar_exp"]
  ENDIF
  xVarAuxiliar:= OG_Fac_Campo( ::oSQLFacturas, "regimen_receptor" )
  xVarAuxiliar:= IIF( HB_ISCHAR( xVarAuxiliar ), AllTrim( xVarAuxiliar ), "" )
  IF Empty( xVarAuxiliar ) .AND. ::hCFD["cfdi_rfc_cliente"]=="XAXX010101000"
     xVarAuxiliar:= "616"
  ENDIF
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_regimen_cliente"]:= xVarAuxiliar
     FOR nn:= 1 TO Len( aRegimen )
         IF aRegimen[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_regimen_cliente"]:= aRegimen[nn,1]+ " " +aRegimen[nn,2]
         ENDIF
     NEXT nn
  ENDIF

  // Datos del timbre (reimpresion de un documento timbrado sin XML).
  // Mismo acomodo que LoadXmlData: cfdi_sello_sat = sello del emisor (el QR
  // usa sus ultimos 8) y cfdi_sello_cfd = sello del SAT.
  xVarAuxiliar:= OG_Fac_Campo( ::oSQLFacturas, "uuid" )
  IF HB_ISCHAR( xVarAuxiliar ) .AND. !Empty( xVarAuxiliar )
     ::hCFD["cfdi_uuid"]        := AllTrim( xVarAuxiliar )
     ::hCFD["cfdi_fecha_timbre"]:= OG_Fac_ISO( OG_Fac_Campo( ::oSQLFacturas, "fecha_timbrado" ) )
     ::hCFD["cfdi_certi_cfd"]   := AllTrim( hb_ValToStr( OG_Fac_Campo( ::oSQLFacturas, "certificado_cfdi" ) ) )
     ::hCFD["cfdi_certi_sat"]   := AllTrim( hb_ValToStr( OG_Fac_Campo( ::oSQLFacturas, "certificado_sat" ) ) )
     ::hCFD["cfdi_sello_sat"]   := AllTrim( hb_ValToStr( OG_Fac_Campo( ::oSQLFacturas, "sello_cfdi" ) ) )
     ::hCFD["cfdi_sello_cfd"]   := AllTrim( hb_ValToStr( OG_Fac_Campo( ::oSQLFacturas, "sello_timbre" ) ) )
     ::hCFD["cfdi_cadena"]      := AllTrim( hb_ValToStr( OG_Fac_Campo( ::oSQLFacturas, "cadena_timbre" ) ) )
     ::hCFD["cfdi_version"]     := "4.0"
  ENDIF

  RETURN NIL


*******************************************************************************
METHOD InitHASH() CLASS TFacturaPDF
*******************************************************************************

  ::hCFD:= {=>}

  ::hCFD["cfdi_subtotal"]:= "0"
  ::hCFD["cfdi_descuento"]:= "0"
  ::hCFD["cfdi_importe_iva"]:= "0"
  ::hCFD["cfdi_total"]:= "0"
  ::hCFD["cfdi_fecha"]:= ""
  ::hCFD["cfdi_forma_pago"]:= ""
  ::hCFD["cfdi_metodo_pago"]:= ""
  ::hCFD["cfdi_condicion_pago"]:= ""
  ::hCFD["cfdi_cuenta_pago"]:= ""
  ::hCFD["cfdi_folio_factura"]:= ""
  ::hCFD["cfdi_uso"]:= ""
  ::hCFD["cfdi_comprobante"]:= ""
  ::hCFD["cfdi_tiporelacion"]:= ""
  ::hCFD["cfdi_version"]:= ""

  ::hCFD["cfdi_lugar_exp"]:= ""
  ::hCFD["cfdi_regimen"]:= ""
  ::hCFD["cfdi_nombre_empresa"]:= ""
  ::hCFD["cfdi_rfc_empresa"]:= ""
  ::hCFD["cfdi_noext_empresa"]:= ""
  ::hCFD["cfdi_noint_empresa"]:= ""
  ::hCFD["cfdi_col_empresa"]:= ""
  ::hCFD["cfdi_cp_empresa"]:= ""
  ::hCFD["cfdi_loc_empresa"]:= ""
  ::hCFD["cfdi_mun_empresa"]:= ""
  ::hCFD["cfdi_edo_empresa"]:= ""
  ::hCFD["cfdi_pais_empresa"]:= ""

  ::hCFD["cfdi_nombre_cliente"]:= ""
  ::hCFD["cfdi_rfc_cliente"]:= ""
  ::hCFD["cfdi_uso_cliente"]:= ""
  ::hCFD["cfdi_regimen_cliente"]:= ""
  ::hCFD["cfdi_codpos_cliente"]:= ""

  ::hCFD["cfdi_uuid"]:=""
  ::hCFD["cfdi_fecha_timbre"]:=""
  ::hCFD["cfdi_certi_cfd"]:=""
  ::hCFD["cfdi_certi_sat"]:=""
  ::hCFD["cfdi_sello_sat"]:=""
  ::hCFD["cfdi_sello_cfd"]:=""
  ::hCFD["cfdi_iva_retenido"]:= ""
  ::hCFD["cfdi_isr_retenido"]:= ""
  ::hCFD["cfdi_impuesto_iva"]:= ""
  ::hCFD["cfdi_factor_iva"]:= ""
  ::hCFD["cfdi_cadena"]:=""
  ::hCFD["cfdi_propina"]:= ::nCFDI_Propina

  ::hCFD["cfdi_periocidad"]:= ""
  ::hCFD["cfdi_meses"]:= ""
  ::hCFD["cfdi_año"]:= ""

  ::hCFD["cfdi_version_ley"]:= ""
  ::hCFD["cfdi_disposicion"]:= ""
  ::hCFD["cfdi_norma"]:= ""
  ::hCFD["cfdi_leyenda"]:= ""

  RETURN NIL

*******************************************************************************
/* Cargamos el HASH con los datos del XML */
*******************************************************************************
METHOD LoadXmlData() CLASS TFacturaPDF
  LOCAL xVarAuxiliar,aFormaPago,aMetodoPago,nn,nLenPagos,aRegimen,aUsoCFD,aRelacion
  LOCAL nLenRelacion,cSQLQuery,aPeriocidad,aMeses,cEstado,cMunicipio,oSQLcp

  aPeriocidad:= { "01 Diario", ;
                  "02 Semanal", ;
                  "03 Quincenal", ;
                  "04 Mensual",;
                  "05 Bimestral" }
  aMeses:= { "01 Enero", ;
             "02 Febrero", ;
             "03 Marzo", ;
             "04 Abrl", ;
             "05 Mayo", ;
             "06 Junio", ;
             "07 Julio", ;
             "08 Agosto", ;
             "09 Septiembre", ;
             "10 Octubre", ;
             "11 Noviembre", ;
             "12 Diciembre" }

  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat"
  aUsoCFD:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_regimen,nombre_regimen FROM cat_regimenfiscal"
  aRegimen:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
  aFormaPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
  aMetodoPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  aMetodoPago:= { "PUE Pago en una sola exhibición", ;
                  "PIP Pago inicial y parcialidades", ;
                  "PPD Pago en parcialidades o diferido"}

  aRelacion:= {"01 Nota de crédito de los documentos relacionados", ;
               "02 Nota de débito de los documentos relacionados",;
               "03 Devolución de mercancía sobre facturas o traslados previos", ;
               "04 Sustitución de los CFDI previos", ;
               "05 Traslados de mercancias facturados previamente", ;
               "06 Factura generada por los traslados previos", ;
               "07 CFDI por aplicación de anticipo" }

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "Version" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_version"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "SubTotal" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_subtotal"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Importe" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_importe_iva"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "Descuento" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_descuento"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "Total" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_total"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "Fecha" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_fecha"]:= xVarAuxiliar
  ENDIF

  nLenPagos:= Len(aFormaPago)
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "FormaPago" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_forma_pago"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aFormaPago[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_forma_pago"]:= aFormaPago[nn,1]+ " " + aFormaPago[nn,2]
         ENDIF
     NEXT nn
  ENDIF

  nLenPagos:= Len(aMetodoPago)
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "MetodoPago" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_metodo_pago"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF Left(aMetodoPago[nn],3)==xVarAuxiliar
            ::hCFD["cfdi_metodo_pago"]:= aMetodoPago[nn]
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "CondicionesDePago" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_condicion_pago"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "NumCtaPago" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_cuenta_pago"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "LugarExpedicion" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_lugar_exp"]:= xVarAuxiliar
     cEstado:= ""
     cMunicipio:= ""
     cSQLQuery:= "SELECT * FROM cat_codpos WHERE id_codpos='"+::hCFD["cfdi_lugar_exp"]+"'"
     oSQLcp:= AppData:oMySQLMain:Query(cSQLQuery)
     oSQLcp:nCursorLocation:= adUseClient
     oSQLcp:nCursorType:= adOpenDynamic
     oSQLcp:nLockType:= adLockOptimistic
     oSQLcp:Open()
     IF oSQLcp:RecCount() > 0
        cSQLQuery:= "SELECT nombre_estado FROM cat_estados WHERE "+;
                    "id_estado='"+oSQLcp:id_estado+"'"
        cEstado:= AppData:oMySQLMain:QueryValue(cSQLQuery)
        IF cEstado==NIL
           cEstado:= ""
        ENDIF
        IF !Empty(cEstado)
           cEstado:= Upper(cEstado)
           cSQLQuery:= "SELECT nombre_municipio FROM cat_municipios WHERE "+;
                       "id_estado='"+oSQLcp:id_estado+"' AND "+;
                       "id_municipio='"+oSQLcp:id_municipio+"'"
           cMunicipio:= AppData:oMySQLMain:QueryValue(cSQLQuery)
           IF cMunicipio=NIL
              cMunicipio:= ""
           ENDIF
        ENDIF
        ::hCFD["cfdi_lugar_exp"]:= ::hCFD["cfdi_lugar_exp"] + " " + cMunicipio+" " +cEstado
     ENDIF
  ENDIF

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "Folio" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_folio_factura"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante", "TipoDeComprobante" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_comprobante"]:= xVarAuxiliar
  ENDIF

  nLenRelacion:= Len(aRelacion)
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:CfdiRelacionados", "TipoRelacion" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_tiporelacion"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenRelacion
         IF Left(aRelacion[nn],2)==xVarAuxiliar
            ::hCFD["cfdi_tiporelacion"]:= aRelacion[nn]
         ENDIF
     NEXT nn
  ENDIF

  nLenPagos:= Len(aRegimen)
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Emisor", "RegimenFiscal" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_regimen"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aRegimen[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_regimen"]:= aRegimen[nn,1]+" "+hb_utf8tostr( aRegimen[nn,2] )
         ENDIF
     NEXT nn
  ENDIF

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Emisor", "Nombre" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_nombre_empresa"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Emisor", "Rfc" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_rfc_empresa"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Receptor", "Nombre" )
  IF !Empty( xVarAuxiliar )
     xVarAuxiliar:= hb_strToUTF8(xVarAuxiliar)
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(xVarAuxiliar,"&amp;",'&',)
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&quot;",'"' )
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&lt;",'<' )
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&gt;",'>' )
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&apos;","'" )
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Receptor", "Rfc" )

  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_rfc_cliente"]:= xVarAuxiliar
     xVarAuxiliar:= hb_strToUTF8(xVarAuxiliar)
     ::hCFD["cfdi_rfc_cliente"]:= StrTran(xVarAuxiliar,"&amp;",'&',)
     ::hCFD["cfdi_rfc_cliente"]:= StrTran(::hCFD["cfdi_rfc_cliente"],"&quot;",'"' )
     ::hCFD["cfdi_rfc_cliente"]:= StrTran(::hCFD["cfdi_rfc_cliente"],"&lt;",'<' )
     ::hCFD["cfdi_rfc_cliente"]:= StrTran(::hCFD["cfdi_rfc_cliente"],"&gt;",'>' )
     ::hCFD["cfdi_rfc_cliente"]:= StrTran(::hCFD["cfdi_rfc_cliente"],"&apos;","'" )
  ENDIF

  nLenPagos:= Len( aUsoCFD )
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Receptor", "UsoCFDI" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_uso_cliente"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aUsoCFD[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_uso_cliente"]:= aUsoCFD[nn,1]+" "+aUsoCFD[nn,2]
         ENDIF
     NEXT nn
  ENDIF

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Receptor", "DomicilioFiscalReceptor" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_codpos_cliente"]:= xVarAuxiliar
     /*
     cEstado:= ""
     cMunicipio:= ""
     cSQLQuery:= "SELECT * FROM cat_codpos WHERE id_codpos='"+::hCFD["cfdi_codpos_cliente"]+"'"
     oSQLcp:= AppData:oMySQLMain:Query(cSQLQuery)
     oSQLcp:nCursorLocation:= adUseClient
     oSQLcp:nCursorType:= adOpenDynamic
     oSQLcp:nLockType:= adLockOptimistic
     oSQLcp:Open()
     IF oSQLcp:RecCount() > 0
        cSQLQuery:= "SELECT nombre_estado FROM cat_estados WHERE "+;
                    "id_estado='"+oSQLcp:id_estado+"'"
        cEstado:= AppData:oMySQLMain:QueryValue(cSQLQuery)
        IF cEstado==NIL
           cEstado:= ""
        ENDIF
        IF !Empty(cEstado)
           cEstado:= Upper(cEstado)
           cSQLQuery:= "SELECT nombre_municipio FROM cat_municipios WHERE "+;
                       "id_estado='"+oSQLcp:id_estado+"' AND "+;
                       "id_municipio='"+oSQLcp:id_municipio+"'"
           cMunicipio:= AppData:oMySQLMain:QueryValue(cSQLQuery)
           IF cMunicipio=NIL
              cMunicipio:= ""
           ENDIF
        ENDIF
        ::hCFD["cfdi_codpos_cliente"]:= ::hCFD["cfdi_codpos_cliente"] + " " + cMunicipio+" " +cEstado
     ENDIF
     */
  ENDIF

  nLenPagos:= Len(aRegimen)
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Receptor", "RegimenFiscalReceptor" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_regimen_cliente"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aRegimen[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_regimen_cliente"]:= aRegimen[nn,1]+" "+aRegimen[nn,2]
         ENDIF
     NEXT nn
  ENDIF

  nLenPagos:= Len(aPeriocidad)
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Periodicidad" )
  IF !Empty( xVarAuxiliar )
     FOR nn:= 1 TO nLenPagos
         IF Left(aPeriocidad[nn],2)==xVarAuxiliar
            ::hCFD["cfdi_periocidad"]:= Left(aPeriocidad[nn],2)+ " " + ;
                                        SubStr( aPeriocidad[nn],4 )
         ENDIF
     NEXT nn
  ENDIF

  nLenPagos:= Len(aMeses)
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Meses" )
  IF !Empty( xVarAuxiliar )
     FOR nn:= 1 TO nLenPagos
         IF Left(aMeses[nn],2)==xVarAuxiliar
            ::hCFD["cfdi_meses"]:= Left(aMeses[nn],2)+ " " + ;
                                        SubStr( aMeses[nn],4 )
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Año" )
  IF !Empty(xVarAuxiliar)
     ::hCFD["cfdi_año"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante","NoCertificado" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_certi_cfd"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","UUID" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_uuid"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","FechaTimbrado" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_fecha_timbre"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","NoCertificadoSAT" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_certi_sat"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloCFD" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_sello_sat"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloSAT" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_sello_cfd"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Importe" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_iva_retenido"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Importe" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_isr_retenido"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","impuesto" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_impuesto_iva"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","TipoFactor" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_factor_iva"]:= xVarAuxiliar
  ENDIF
  ::hCFD["cfdi_cadena"]:= OG_XML_CadenaSAT( ::hXML )

  xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Complemento/leyendasFisc:LeyendasFiscales","version" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_version_ley"]:= xVarAuxiliar
     xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Complemento/leyendasFisc:LeyendasFiscales/leyendasFisc:Leyenda","disposicionFiscal" )
     ::hCFD["cfdi_disposicion"]:= xVarAuxiliar
     xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Complemento/leyendasFisc:LeyendasFiscales/leyendasFisc:Leyenda","norma" )
     ::hCFD["cfdi_norma"]:= xVarAuxiliar
     xVarAuxiliar:= OG_XML_Atributo(  ::hXML, "cfdi:Comprobante/cfdi:Complemento/leyendasFisc:LeyendasFiscales/leyendasFisc:Leyenda","textoLeyenda" )
     ::hCFD["cfdi_leyenda"]:= xVarAuxiliar
  ENDIF

Return Nil

*******************************************************************************
FUNCTION XMLtoHash( pRoot, cElement )
   Local pNode, hNext
   Local Map := {=>}

   if empty( cElement )
      pNode := pRoot
   else
      pNode := mxmlFindElement( pRoot, pRoot, cElement, NIL, NIL, MXML_DESCEND )
   endif
   IF Empty( pNode )
      RETURN Map
   ENDIF

   hNext := mxmlWalkNext( pNode, pNode, MXML_DESCEND )
   Map :=  NodeToHash( hNext )

  return Map

*******************************************************************************
STATIC FUNCTION NodeToHash( node  )
   Local hNext
   Local hHashChild := {=>}
   Local hHash := {=>}
   Local node2

   WHILE node != NIL

         IF mxmlGetType( node ) == MXML_ELEMENT
            if HB_HHASKEY( hHash, mxmlGetElement( node ) )
               if valtype( hHash[ mxmlGetElement( node ) ] ) <> "A"
                  hHash[ mxmlGetElement( node ) ] := mxmlGetOpaque( node )
               else
                 // Es un array, por lo tanto, no lo tocamos
               endif
            else
               hHash[ mxmlGetElement( node ) ] :=  mxmlGetOpaque( node )
            endif
            if empty( mxmlGetOpaque( node ) ) // Miramos dentro
               hNext := mxmlWalkNext( node, node, MXML_DESCEND )
               if hNext != NIL
                  hHashChild :=  NodeToHash( hNext  )
                  // Correcion de Posible bug. Un elemento con espacios en blanco, deja descender un nivel!, cuando no debería!
                  // example  <element> </element>
                  if hHashChild != NIL .and. !empty( hHashChild )
                     if empty( hHash[ mxmlGetElement( node ) ] )
                        hHash[ mxmlGetElement( node ) ] := {}
                     endif

                     if HB_MXMLGETATTRSCOUNT( node ) > 0
                        hHashChild[ mxmlGetElement( node ) + "@attr"] := HB_MXMLGETATTRS( node )
                      endif
                      AADD( hHash[ mxmlGetElement( node ) ], hHashChild )
                  endif
                else
                   if HB_MXMLGETATTRSCOUNT( node ) > 0
                     if empty( hHash[ mxmlGetElement( node ) ] )
                        hHash[ mxmlGetElement( node ) ] := {}
                     endif
                     AADD( hHash[ mxmlGetElement( node ) ], HB_MXMLGETATTRS( node ) )
                   endif
                 endif
            else
               if HB_MXMLGETATTRSCOUNT( node ) > 0
                  hHash[ mxmlGetElement( node ) + "@attr"] := HB_MXMLGETATTRS( node )
               endif
            endif
         ENDIF

         node := mxmlGetNextSibling( node )

   END WHILE

return hHash


*******************************************************************************
// Lector CFDI basado exclusivamente en Harbour Mini-XML.
// No altera el XML ni depende de LibFacturista.
*******************************************************************************
STATIC FUNCTION OG_XML_Raiz( pXML )
  LOCAL pNode := pXML, pHijo
  IF !hb_IsPointer( pNode )
     RETURN NIL
  ENDIF
  IF mxmlGetType( pNode ) != MXML_ELEMENT
     pNode := OG_XML_PrimerElemento( mxmlGetFirstChild( pNode ) )
  ENDIF
  // Mini-XML carga la declaracion <?xml ...?> como un elemento cuyo nombre
  // empieza con "?", y el resto del documento queda como hijo suyo. En ese
  // caso se baja a su primer hijo ELEMENT (o al siguiente hermano si no tiene
  // hijos) para devolver siempre el elemento raiz real: cfdi:Comprobante.
  // Un nodo que ya es elemento real (p. ej. un cfdi:Concepto) se devuelve igual.
  DO WHILE hb_IsPointer( pNode ) .AND. OG_XML_EsDeclaracion( pNode )
     pHijo := OG_XML_PrimerElemento( mxmlGetFirstChild( pNode ) )
     IF hb_IsPointer( pHijo )
        pNode := pHijo
     ELSE
        pNode := OG_XML_PrimerElemento( mxmlGetNextSibling( pNode ) )
     ENDIF
  ENDDO
RETURN pNode

// Primer nodo ELEMENT a partir de pNode (incluido), recorriendo hermanos.
STATIC FUNCTION OG_XML_PrimerElemento( pNode )
  DO WHILE hb_IsPointer( pNode )
     IF mxmlGetType( pNode ) == MXML_ELEMENT
        RETURN pNode
     ENDIF
     pNode := mxmlGetNextSibling( pNode )
  ENDDO
RETURN NIL

// .T. si el elemento es la declaracion <?xml ...?> (o <!-- -->, <!DOCTYPE>).
STATIC FUNCTION OG_XML_EsDeclaracion( pNode )
  LOCAL cNombre := mxmlGetElement( pNode ), c1
  IF !HB_ISCHAR( cNombre ) .OR. Empty( cNombre )
     RETURN .F.
  ENDIF
  c1 := Left( cNombre, 1 )
RETURN c1 == "?" .OR. c1 == "!"

STATIC FUNCTION OG_XML_Nombre( pNode )
  IF hb_IsPointer( pNode ) .AND. mxmlGetType( pNode ) == MXML_ELEMENT
     RETURN mxmlGetElement( pNode )
  ENDIF
RETURN ""

STATIC FUNCTION OG_XML_Attr( pNode, cAtributo )
  LOCAL cValor
  IF !hb_IsPointer( pNode )
     RETURN ""
  ENDIF
  cValor := mxmlElementGetAttr( pNode, cAtributo )
RETURN IIF( HB_ISCHAR( cValor ), cValor, "" )

STATIC FUNCTION OG_XML_Hijos( pNode )
  LOCAL n := 0, pHijo
  IF !hb_IsPointer( pNode )
     RETURN 0
  ENDIF
  pHijo := mxmlGetFirstChild( pNode )
  DO WHILE hb_IsPointer( pHijo )
     IF mxmlGetType( pHijo ) == MXML_ELEMENT
        n++
     ENDIF
     pHijo := mxmlGetNextSibling( pHijo )
  ENDDO
RETURN n

STATIC FUNCTION OG_XML_Indice( pNode, nIndice )
  LOCAL n := 0, pHijo
  IF !hb_IsPointer( pNode ) .OR. nIndice < 1
     RETURN NIL
  ENDIF
  pHijo := mxmlGetFirstChild( pNode )
  DO WHILE hb_IsPointer( pHijo )
     IF mxmlGetType( pHijo ) == MXML_ELEMENT
        n++
        IF n == nIndice
           RETURN pHijo
        ENDIF
     ENDIF
     pHijo := mxmlGetNextSibling( pHijo )
  ENDDO
RETURN NIL

STATIC FUNCTION OG_XML_Hijo( pNode, cNombre )
  LOCAL pHijo
  IF !hb_IsPointer( pNode )
     RETURN NIL
  ENDIF
  pHijo := mxmlGetFirstChild( pNode )
  DO WHILE hb_IsPointer( pHijo )
     IF OG_XML_Nombre( pHijo ) == cNombre
        RETURN pHijo
     ENDIF
     pHijo := mxmlGetNextSibling( pHijo )
  ENDDO
RETURN NIL

STATIC FUNCTION OG_XML_Nodo( pXML, cRuta )
  LOCAL aRuta := hb_ATokens( cRuta, "/" ), pNodo := OG_XML_Raiz( pXML )
  LOCAL n, nInicio := 1
  IF !hb_IsPointer( pNodo ) .OR. Len( aRuta ) == 0
     RETURN NIL
  ENDIF
  IF aRuta[ 1 ] == OG_XML_Nombre( pNodo )
     nInicio := 2
  ENDIF
  FOR n := nInicio TO Len( aRuta )
     pNodo := OG_XML_Hijo( pNodo, aRuta[ n ] )
     IF !hb_IsPointer( pNodo )
        RETURN NIL
     ENDIF
  NEXT
RETURN pNodo

STATIC FUNCTION OG_XML_Atributo( pXML, cRuta, cAtributo )
RETURN OG_XML_Attr( OG_XML_Nodo( pXML, cRuta ), cAtributo )

STATIC FUNCTION OG_XML_CadenaSAT( pXML )
  LOCAL pTFD := OG_XML_Nodo( pXML, ;
                  "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital" )
  IF !hb_IsPointer( pTFD )
     RETURN ""
  ENDIF
  // Cadena original TFD 1.1: versión, UUID, fecha, RFC PAC,
  // sello CFDI y certificado SAT; RfcProvCertif obligatorio.
RETURN "||" + OG_XML_Attr( pTFD, "Version" ) + "|" + ;
       OG_XML_Attr( pTFD, "UUID" ) + "|" + ;
       OG_XML_Attr( pTFD, "FechaTimbrado" ) + "|" + ;
       OG_XML_Attr( pTFD, "RfcProvCertif" ) + "|" + ;
       OG_XML_Attr( pTFD, "SelloCFD" ) + "|" + ;
       OG_XML_Attr( pTFD, "NoCertificadoSAT" ) + "||"

/*-----------------------------------------------------------------------------
 * Auxiliares del detalle de la factura CFDI (Rows_Factura / Head_Factura_Bonito)
 *---------------------------------------------------------------------------*/

// Titulos de las columnas numericas, alineados a la derecha como los valores.
STATIC FUNCTION OG_Fac_Titulos( oPDF, nArriba, nAbajo, nMedio, nSize )
  OG_Pagos_Texto( oPDF, nMedio,  FAC_CAN_I - 0.20, FAC_CAN_F, "Cantidad",    6, nSize, 2 )
  OG_Pagos_Texto( oPDF, nArriba, FAC_VU_I,  FAC_VU_F,  "Valor",       6, nSize, 2 )
  OG_Pagos_Texto( oPDF, nAbajo,  FAC_VU_I,  FAC_VU_F,  "Unitario",    6, nSize, 2 )
  OG_Pagos_Texto( oPDF, nMedio,  FAC_IMP_I, FAC_IMP_F, "Importe",     6, nSize, 2 )
  OG_Pagos_Texto( oPDF, nMedio,  FAC_DSC_I, FAC_DSC_F, "Descuento",   6, 6,     2 )
  OG_Pagos_Texto( oPDF, nMedio,  FAC_SUB_I, FAC_SUB_F, "SubTotal",    6, nSize, 2 )
  OG_Pagos_Texto( oPDF, nMedio,  FAC_IVA_I, FAC_IVA_F, "Importe IVA", 6, 6,     2 )
  OG_Pagos_Texto( oPDF, nMedio,  FAC_TOT_I, FAC_TOT_F, "T o t a l",   6, nSize, 2 )
RETURN NIL

// Importe con 2 decimales y separador de miles.
STATIC FUNCTION OG_Fac_Importe( nValor )
RETURN AllTrim( Transform( IIF( HB_ISNUMERIC( nValor ), nValor, 0 ), '999,999,999.99' ) )

// Numero con los decimales del texto del XML (sin ceros sobrantes), entre
// nMin y nMax. Ej. (2,4): "4.165000" -> 4.165, "4.16" -> 4.16, "4" -> 4.00.
STATIC FUNCTION OG_Fac_Numero( cXML, nMin, nMax, lMiles )
  LOCAL nDec := nMin, nPos, cDec
  cXML := IIF( HB_ISCHAR( cXML ), AllTrim( cXML ), "0" )
  nPos := At( ".", cXML )
  IF nPos > 0
     cDec := SubStr( cXML, nPos + 1 )
     DO WHILE Len( cDec ) > 0 .AND. Right( cDec, 1 ) == "0"
        cDec := Left( cDec, Len( cDec ) - 1 )
     ENDDO
     nDec := Max( nMin, Min( nMax, Len( cDec ) ) )
  ENDIF
RETURN AllTrim( Transform( Val( cXML ), IIF( lMiles, "999,999,999,999", "999999999999" ) + "." + Replicate( "9", nDec ) ) )

// .T. si el texto trae al menos un digito.
STATIC FUNCTION OG_Fac_TieneDigito( cTexto )
  LOCAL n
  IF HB_ISCHAR( cTexto )
     FOR n := 1 TO Len( cTexto )
        IF IsDigit( SubStr( cTexto, n, 1 ) )
           RETURN .T.
        ENDIF
     NEXT
  ENDIF
RETURN .F.

// Ancho en cm de un texto con la fuente y tamano indicados.
STATIC FUNCTION OG_Fac_Ancho( oPDF, cTexto, nFont, nSize )
  LOCAL nAncho
  IF oPDF:lUTF8toISO
     cTexto := hb_UTF8ToStr( cTexto )
  ENDIF
  oPDF:GSave()
  oPDF:SetFont( oPDF:aFonts[ nFont ], nSize )
  nAncho := oPDF:POINTS2CMS( HPDF_Page_TextWidth( oPDF:Page_Active, cTexto ) )
  oPDF:GRestore()
RETURN nAncho

// Parte un texto en lineas que caben en nAncho cm, por palabras. Una palabra
// mas ancha que la columna se corta. Siempre regresa al menos una linea.
// Nombres de catalogo SAT de todos los conceptos de una factura, en una consulta
// por catalogo (IN). Regresa { hUnidades, hProductos } con la clave sin espacios
// como llave. lPublico: publico en general no usa el nombre del producto.
STATIC FUNCTION OG_Fac_NombresSAT( aConceptos, lPublico )
  LOCAL hUni:= { => }, hProd:= { => }, aUni:= {}, aProd:= {}, hC, cClave, aFilas, aF

  FOR EACH hC IN aConceptos
     cClave:= AllTrim( hb_ValToStr( hC["unidadsat"] ) )
     IF !Empty( cClave ) .AND. AScan( aUni, cClave ) == 0
        AAdd( aUni, cClave )
     ENDIF
     cClave:= AllTrim( hb_ValToStr( hC["clavesat"] ) )
     IF !lPublico .AND. !Empty( cClave ) .AND. AScan( aProd, cClave ) == 0
        AAdd( aProd, cClave )
     ENDIF
  NEXT

  IF Len( aUni ) > 0
     aFilas:= AppData:oMySQLMain:QueryArray( "SELECT id_unidad, nombre_unidad FROM cat_unidades_sat " + ;
                                             "WHERE id_unidad IN (" + OG_Fac_ListaIN( aUni ) + ")" )
     IF HB_ISARRAY( aFilas )
        FOR EACH aF IN aFilas
           hUni[ AllTrim( hb_ValToStr( aF[1] ) ) ]:= aF[2]
        NEXT
     ENDIF
  ENDIF
  IF Len( aProd ) > 0
     aFilas:= AppData:oMySQLMain:QueryArray( "SELECT id_producto, nombre_producto FROM cat_productos_sat " + ;
                                             "WHERE id_producto IN (" + OG_Fac_ListaIN( aProd ) + ")" )
     IF HB_ISARRAY( aFilas )
        FOR EACH aF IN aFilas
           hProd[ AllTrim( hb_ValToStr( aF[1] ) ) ]:= aF[2]
        NEXT
     ENDIF
  ENDIF
  RETURN { hUni, hProd }

// 'a','b','c' para IN (...), con las comillas escapadas.
STATIC FUNCTION OG_Fac_ListaIN( aValores )
  LOCAL cLista:= "", cV
  FOR EACH cV IN aValores
     cLista+= IIF( Empty( cLista ), "", "," ) + "'" + StrTran( StrTran( cV, "\", "\\" ), "'", "''" ) + "'"
  NEXT
  RETURN cLista

STATIC FUNCTION OG_Fac_Partir( oPDF, cTexto, nAncho, nFont, nSize )
  LOCAL aLineas := {}, aPalabras, cPalabra, cResto, cLinea := "", cPrueba, nCorte
  cTexto := IIF( HB_ISCHAR( cTexto ), cTexto, "" )
  cTexto := AllTrim( StrTran( StrTran( cTexto, Chr( 13 ), " " ), Chr( 10 ), " " ) )
  aPalabras := hb_ATokens( cTexto, " " )
  FOR EACH cPalabra IN aPalabras
     IF Empty( cPalabra )
        LOOP
     ENDIF
     cPrueba := IIF( Empty( cLinea ), cPalabra, cLinea + " " + cPalabra )
     IF OG_Fac_Ancho( oPDF, cPrueba, nFont, nSize ) <= nAncho
        cLinea := cPrueba
     ELSE
        IF ! Empty( cLinea )
           AAdd( aLineas, cLinea )
        ENDIF
        cResto := cPalabra
        DO WHILE Len( cResto ) > 1 .AND. OG_Fac_Ancho( oPDF, cResto, nFont, nSize ) > nAncho
           nCorte := Len( cResto ) - 1
           DO WHILE nCorte > 1 .AND. OG_Fac_Ancho( oPDF, Left( cResto, nCorte ), nFont, nSize ) > nAncho
              nCorte--
           ENDDO
           AAdd( aLineas, Left( cResto, nCorte ) )
           cResto := SubStr( cResto, nCorte + 1 )
        ENDDO
        cLinea := cResto
     ENDIF
  NEXT
  IF ! Empty( cLinea ) .OR. Len( aLineas ) == 0
     AAdd( aLineas, cLinea )
  ENDIF
RETURN aLineas

*******************************************************************************
// Paso B: paginacion de Rows_Factura por alto real.
*******************************************************************************
// Hasta donde pueden llegar los conceptos en la ultima hoja. Misma regla que
// Foot_Factura (nMenos): OG/OT con receptor distinto de XAXX010101000 dibujan
// totales y sellos a media hoja.
STATIC FUNCTION OG_Fac_LimiteFinal( oPDF )
  LOCAL nMenos:= 1.5
  IF ( oPDF:oSQLEmpresas:tipo_factura=="OG" .OR. oPDF:oSQLEmpresas:tipo_factura=="OT" ) .AND. ;
     oPDF:hCFD["cfdi_rfc_cliente"]!="XAXX010101000"
     nMenos:= 10
  ENDIF
  // La leyenda "Este documento es una representacion impresa..." va en 21.75-nMenos.
  // Las notas van justo arriba de esa leyenda (Foot_Factura).
  RETURN 21.40 - nMenos - 0.30 * Len( OG_Fac_Notas( oPDF ) )

// Regresa la hoja de cada concepto. Un concepto nunca se parte entre hojas.
// nHojas y lHojaExtra (por referencia): total de hojas y si los relacionados
// y los totales necesitan una hoja aparte.
STATIC FUNCTION OG_Fac_Paginar( aConceptos, nAltRel, nLineBegin, nLimFin, nHojas, lHojaExtra )
  LOCAL aHoja:= Array( Len( aConceptos ) )
  LOCAL nResto:= nAltRel
  LOCAL nL:= nLineBegin
  LOCAL nn

  AEval( aConceptos, {|h| nResto+= h["alto"] } )
  nHojas:= 1
  FOR nn:= 1 TO Len( aConceptos )
     // Hoja nueva solo si lo que falta no cabe sobre los totales y este
     // concepto tampoco cabe hasta el margen de abajo.
     IF nL - 0.25 + nResto > nLimFin .AND. ;
        nL - 0.25 + aConceptos[nn]["alto"] > FAC_LIM_HOJA .AND. ;
        nL > nLineBegin
        ++nHojas
        nL:= nLineBegin
     ENDIF
     aHoja[nn]:= nHojas
     nL    += aConceptos[nn]["alto"]
     nResto-= aConceptos[nn]["alto"]
  NEXT
  lHojaExtra:= ( nL - 0.25 + nAltRel > nLimFin )
  IF lHojaExtra
     ++nHojas
  ENDIF
  RETURN aHoja

// Franja al pie de una hoja intermedia.
STATIC FUNCTION OG_Fac_Continua( oPDF, nLinea, nHojaSig )
  UTILPDF oPDF:oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
  UTILPDF oPDF:oUtil nLinea+0.30,14.0 SAY "Continúa en la hoja " + hb_NToS( nHojaSig ) FONT oPDF:aFonts[10] SIZE 8
  RETURN NIL

// CfdiRelacionados del XML: { { TipoRelacion, { UUID, ... } }, ... }
STATIC FUNCTION OG_Fac_Relacionados( cXml )
  LOCAL aRel:= {}
  LOCAL nIni, nFin, nPos, cBloque, cTipo, aUUID

  IF !HB_ISCHAR( cXml )
     RETURN aRel
  ENDIF
  nIni:= At( "<cfdi:CfdiRelacionados", cXml )
  DO WHILE nIni > 0
     cXml:= SubStr( cXml, nIni )
     nFin:= At( "</cfdi:CfdiRelacionados>", cXml )
     IF nFin == 0
        EXIT
     ENDIF
     cBloque:= Left( cXml, nFin - 1 )
     cTipo:= ""
     nPos:= At( 'TipoRelacion="', cBloque )
     IF nPos > 0
        cTipo:= SubStr( cBloque, nPos + 14, 2 )
     ENDIF
     aUUID:= {}
     nPos:= At( 'UUID="', cBloque )
     DO WHILE nPos > 0
        AAdd( aUUID, SubStr( cBloque, nPos + 6, 36 ) )
        cBloque:= SubStr( cBloque, nPos + 6 )
        nPos:= At( 'UUID="', cBloque )
     ENDDO
     AAdd( aRel, { cTipo, aUUID } )
     cXml:= SubStr( cXml, nFin + 24 )
     nIni:= At( "<cfdi:CfdiRelacionados", cXml )
  ENDDO
  RETURN aRel

*******************************************************************************
// Paso C: notas arriba del pie y etiquetas legibles de impuestos.
*******************************************************************************
// Lineas de la leyenda fiscal o de las NOTAS (lo mismo que imprimia Foot_Factura).
STATIC FUNCTION OG_Fac_Notas( oPDF )
  LOCAL aLineas:= {}, cTexto:= "", cParte, cNotas

  IF !Empty( oPDF:hCFD["cfdi_version_ley"] )
     cTexto:= "LEYENDA FISCAL Versión:" + oPDF:hCFD["cfdi_version_ley"] + Chr(10) + ;
              "Disposición: " + oPDF:hCFD["cfdi_disposicion"] + " Norma: " + oPDF:hCFD["cfdi_norma"] + Chr(10) + ;
              oPDF:hCFD["cfdi_leyenda"]
  ELSE
     cNotas:= oPDF:oSQLFacturas:NOTAS
     IF HB_ISCHAR( cNotas )
        cTexto:= cNotas
     ENDIF
  ENDIF
  cTexto:= AllTrim( StrTran( cTexto, Chr(13), "" ) )
  IF Empty( cTexto )
     RETURN aLineas
  ENDIF
  FOR EACH cParte IN hb_ATokens( cTexto, Chr(10) )
     IF !Empty( cParte )
        AEval( OG_Fac_Partir( oPDF, AllTrim( cParte ), 20.20, 2, 8 ), {|c| AAdd( aLineas, c ) } )
     ENDIF
  NEXT
  // Tope para no comerse la hoja con notas muy largas.
  IF Len( aLineas ) > 8
     ASize( aLineas, 8 )
  ENDIF
  RETURN aLineas

// "0.160000" -> "16%", "0.106667" -> "10.6667%"
STATIC FUNCTION OG_Fac_Porc( cTasa )
  LOCAL c:= AllTrim( Str( Val( cTasa ) * 100, 12, 4 ) )
  IF "." $ c
     DO WHILE Right( c, 1 ) == "0"
        c:= Left( c, Len( c ) - 1 )
     ENDDO
     IF Right( c, 1 ) == "."
        c:= Left( c, Len( c ) - 1 )
     ENDIF
  ENDIF
  RETURN c + "%"

STATIC FUNCTION OG_Fac_NomImp( cClave )
  DO CASE
  CASE cClave == "001"
     RETURN "ISR"
  CASE cClave == "002"
     RETURN "IVA"
  CASE cClave == "003"
     RETURN "IEPS"
  ENDCASE
  RETURN cClave

// Valor de un atributo dentro del texto de una etiqueta XML.
STATIC FUNCTION OG_Fac_AttrTxt( cTag, cNombre )
  LOCAL nPos:= At( " " + cNombre + '="', cTag )
  IF nPos == 0
     RETURN ""
  ENDIF
  cTag:= SubStr( cTag, nPos + Len( cNombre ) + 3 )
  RETURN Left( cTag, At( '"', cTag ) - 1 )

// Etiquetas de impuestos del comprobante:
// { { "IVA 16%", ... }, { { "Ret. ISR 10%", nImporte }, ... } }
// Traslados del nodo Impuestos del comprobante; retenciones de los conceptos
// (en el comprobante no traen tasa). Sin XML: por importes de la BD.
STATIC FUNCTION OG_Fac_Impuestos( oPDF )
  LOCAL aTras:= {}, aRet:= {}, cXml:= "", cConc, cImp, cTag, cEtq, nPos, nFin, nAt

  IF HB_ISCHAR( oPDF:cFileXML ) .AND. File( oPDF:cFileXML )
     cXml:= hb_memoRead( oPDF:cFileXML )
  ENDIF
  nPos:= At( "</cfdi:Conceptos>", cXml )
  IF nPos == 0
     IF HB_ISNUMERIC( oPDF:hCFD["cfdi_importe_iva"] ) .AND. oPDF:hCFD["cfdi_importe_iva"] > 0
        AAdd( aTras, "IVA 16%" )
     ELSE
        AAdd( aTras, "IVA 0%" )
     ENDIF
     IF HB_ISNUMERIC( oPDF:hCFD["cfdi_isr_retenido"] ) .AND. oPDF:hCFD["cfdi_isr_retenido"] > 0
        AAdd( aRet, { "Ret. ISR", oPDF:hCFD["cfdi_isr_retenido"] } )
     ENDIF
     IF HB_ISNUMERIC( oPDF:hCFD["cfdi_iva_retenido"] ) .AND. oPDF:hCFD["cfdi_iva_retenido"] > 0
        AAdd( aRet, { "Ret. IVA", oPDF:hCFD["cfdi_iva_retenido"] } )
     ENDIF
     RETURN { aTras, aRet }
  ENDIF
  cConc:= Left( cXml, nPos )

  // Traslados del comprobante
  cImp:= SubStr( cXml, nPos )
  nFin:= At( "</cfdi:Impuestos>", cImp )
  IF At( "<cfdi:Impuestos", cImp ) > 0 .AND. nFin > 0
     cImp:= Left( cImp, nFin )
     nAt:= At( "<cfdi:Traslado ", cImp )
     DO WHILE nAt > 0
        cImp:= SubStr( cImp, nAt )
        cTag:= Left( cImp, At( ">", cImp ) )
        IF OG_Fac_AttrTxt( cTag, "TipoFactor" ) == "Exento"
           cEtq:= OG_Fac_NomImp( OG_Fac_AttrTxt( cTag, "Impuesto" ) ) + " Exento"
        ELSE
           cEtq:= OG_Fac_NomImp( OG_Fac_AttrTxt( cTag, "Impuesto" ) ) + " " + OG_Fac_Porc( OG_Fac_AttrTxt( cTag, "TasaOCuota" ) )
        ENDIF
        IF AScan( aTras, cEtq ) == 0
           AAdd( aTras, cEtq )
        ENDIF
        cImp:= SubStr( cImp, 2 )
        nAt:= At( "<cfdi:Traslado ", cImp )
     ENDDO
  ENDIF
  IF Len( aTras ) == 0
     AAdd( aTras, "IVA 0%" )
  ENDIF

  // Retenciones de los conceptos, sumadas por impuesto y tasa
  nAt:= At( "<cfdi:Retencion ", cConc )
  DO WHILE nAt > 0
     cConc:= SubStr( cConc, nAt )
     cTag:= Left( cConc, At( ">", cConc ) )
     cEtq:= "Ret. " + OG_Fac_NomImp( OG_Fac_AttrTxt( cTag, "Impuesto" ) ) + " " + OG_Fac_Porc( OG_Fac_AttrTxt( cTag, "TasaOCuota" ) )
     nPos:= AScan( aRet, {|a| a[1] == cEtq } )
     IF nPos == 0
        AAdd( aRet, { cEtq, 0 } )
        nPos:= Len( aRet )
     ENDIF
     aRet[ nPos ][ 2 ]+= Val( OG_Fac_AttrTxt( cTag, "Importe" ) )
     cConc:= SubStr( cConc, 2 )
     nAt:= At( "<cfdi:Retencion ", cConc )
  ENDDO
  RETURN { aTras, aRet }

*******************************************************************************
// Impresion de documentos timbrados con el XML guardado en la BD (xml_pac).
// Solo factura ("NO") y complemento de pago ("SI"), tabla facturas_historico.
*******************************************************************************
// Valor de un campo del registro, "" si el campo no existe o viene NIL.
STATIC FUNCTION OG_Fac_Campo( oDS, cCampo )
  LOCAL xValor:= ""
  IF oDS != NIL .AND. oDS:FieldExist( cCampo )
     xValor:= __objSendMsg( oDS, cCampo )
  ENDIF
  RETURN IIF( xValor == NIL, "", xValor )

// Documento sin timbrar: el registro de facturas_historico no tiene UUID.
STATIC FUNCTION OG_Fac_SinTimbrar( oPDF )
  LOCAL cUUID:= OG_Fac_Campo( oPDF:oSQLFacturas, "uuid" )
  IF oPDF:oSQLFacturas == NIL .OR. !oPDF:oSQLFacturas:FieldExist( "uuid" )
     RETURN .F.
  ENDIF
  RETURN !HB_ISCHAR( cUUID ) .OR. Empty( cUUID ) .OR. At( "-", cUUID ) == 0

// Marca de agua de la vista previa; va en el encabezado para salir en cada hoja
// (se dibuja antes que el contenido, en color claro).
STATIC FUNCTION OG_Fac_MarcaVistaPrevia( oPDF )
  IF !oPDF:lVistaPrevia
     RETURN NIL
  ENDIF
  oPDF:CMSAY( 19.00, 3.20, "VISTA PREVIA", oPDF:aFonts[2], 60, (215/255), (215/255), (215/255), 45 )
  oPDF:CMSAY( 20.60, 6.20, "SIN VALIDEZ FISCAL", oPDF:aFonts[2], 30, (215/255), (215/255), (215/255), 45 )
  UTILPDF oPDF:oUtil 0.40, 9.00 SAY "VISTA PREVIA - SIN VALIDEZ FISCAL (no timbrado)" FONT oPDF:aFonts[6] SIZE 8 COLOR RGB (180/255),(0/255),(0/255)
  RETURN NIL

// UUID del registro si es factura o REP de facturas_historico; "" si no aplica.
STATIC FUNCTION OG_Fac_UUID( oPDF )
  LOCAL cUUID
  IF !( oPDF:cEsComplemento == "NO" .OR. oPDF:cEsComplemento == "SI" )
     RETURN ""
  ENDIF
  cUUID:= OG_Fac_Campo( oPDF:oSQLFacturas, "uuid" )
  RETURN IIF( HB_ISCHAR( cUUID ), AllTrim( cUUID ), "" )

STATIC FUNCTION OG_Fac_Empresa( oPDF )
  LOCAL cEmpresa:= OG_Fac_Campo( oPDF:oSQLFacturas, "id_empresa" )
  RETURN IIF( HB_ISCHAR( cEmpresa ) .AND. !Empty( cEmpresa ), cEmpresa, AppData:cIDCompany )

// XML timbrado guardado en xml_pac (bytes tal cual, via HEX). "" si no hay o
// si no corresponde al UUID del registro.
STATIC FUNCTION OG_Fac_XmlPac( oPDF )
  LOCAL cUUID:= OG_Fac_UUID( oPDF ), cHex, cXml:= ""
  IF Empty( cUUID )
     RETURN ""
  ENDIF
  cHex:= AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
            "SELECT HEX(xml_pac) FROM facturas_historico WHERE id_empresa=? AND folio_factura=? AND uuid=? LIMIT 1", ;
            OG_Fac_Empresa( oPDF ), oPDF:oSQLFacturas:folio_factura, cUUID ) )
  IF HB_ISCHAR( cHex ) .AND. !Empty( cHex )
     cXml:= hb_HexToStr( cHex )
  ENDIF
  IF At( Upper( cUUID ), Upper( cXml ) ) == 0
     cXml:= ""
  ENDIF
  RETURN cXml

// Si el registro esta timbrado, el XML es el suyo y xml_pac esta vacio, lo guarda.
STATIC FUNCTION OG_Fac_GuardarPac( oPDF, cXml )
  LOCAL cUUID:= OG_Fac_UUID( oPDF ), nLargo
  IF Empty( cUUID ) .OR. At( Upper( cUUID ), Upper( cXml ) ) == 0
     RETURN NIL
  ENDIF
  nLargo:= AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT IFNULL(LENGTH(xml_pac),0) FROM facturas_historico WHERE id_empresa=? AND folio_factura=? AND uuid=? LIMIT 1", ;
              OG_Fac_Empresa( oPDF ), oPDF:oSQLFacturas:folio_factura, cUUID ) )
  IF !HB_ISNUMERIC( nLargo )
     nLargo:= Val( hb_ValToStr( nLargo ) )
  ENDIF
  IF nLargo == 0
     GuardarXmlPac( "facturas_historico", oPDF:oSQLFacturas:folio_factura, OG_Fac_Empresa( oPDF ), cXml, .T. )
  ENDIF
  RETURN NIL

// Fecha/hora de la BD como texto ISO "aaaa-mm-ddThh:mm:ss" (fecha_timbrado
// puede venir como texto, fecha o fecha-hora).
STATIC FUNCTION OG_Fac_ISO( xFecha, cHora )
  DO CASE
  CASE HB_ISCHAR( xFecha )
     RETURN StrTran( AllTrim( xFecha ), " ", "T" )
  CASE ValType( xFecha ) == "T"
     RETURN StrTran( hb_TToC( xFecha, "YYYY-MM-DD", "HH:MM:SS" ), " ", "T" )
  CASE ValType( xFecha ) == "D" .AND. !Empty( xFecha )
     RETURN Transform( DToS( xFecha ), "@R 9999-99-99" ) + ;
            IIF( HB_ISCHAR( cHora ) .AND. !Empty( cHora ), "T" + AllTrim( cHora ), "" )
  ENDCASE
  RETURN ""

*******************************************************************************
// Paso E: conceptos de la factura para Rows_Factura, del XML o de la BD.
// Cada concepto es un hash con: clavesat, unidadsat, clave, descrip,
// cantxml, precioxml (texto: definen los decimales), importe, descuento
// (numericos, importe SIN IVA) y traslados {Base, Impuesto, TipoFactor,
// TasaOCuota, Importe} como texto. Regresa NIL si no se puede leer.
*******************************************************************************
STATIC FUNCTION OG_Fac_ConceptosXML( oPDF )
  LOCAL hNode, hIndex, hImpuesto, nLenDetalle, nn, hC, aTraslados, xValor
  LOCAL aConceptos:= {}

  // Localizar Conceptos sin depender de la ruta del documento Mini-XML.
  hNode := OG_XML_Nodo( oPDF:hXML, "cfdi:Comprobante/cfdi:Conceptos" )
  IF !hb_IsPointer( hNode )
     hNode := mxmlFindElement( oPDF:hXML, oPDF:hXML, ;
                              "cfdi:Conceptos", NIL, NIL, MXML_DESCEND )
  ENDIF
  IF !hb_IsPointer( hNode )
     AvisoGrande( "El CFDI no contiene el nodo cfdi:Conceptos." )
     RETURN NIL
  ENDIF
  nLenDetalle := OG_XML_Hijos( hNode )
  IF nLenDetalle == 0
     AvisoGrande( "No se encontraron conceptos dentro del CFDI." )
     RETURN NIL
  ENDIF

  FOR nn=1 to nLenDetalle
      hIndex:= OG_XML_Indice( hNode,nn)
      IF !hb_isPointer(hIndex)
         LOOP
      ENDIF
      IF Empty(OG_XML_Attr( hIndex,"Descripcion"))
         LOOP
      ENDIF
      hC:= {=>}
      xValor:= OG_XML_Attr( hIndex,"ClaveProdServ")
      hC["clavesat"] := IIF( HB_ISCHAR( xValor ), xValor, "" )
      xValor:= OG_XML_Attr( hIndex,"ClaveUnidad")
      hC["unidadsat"]:= IIF( HB_ISCHAR( xValor ), xValor, "" )
      xValor:= OG_XML_Attr( hIndex,"NoIdentificacion")
      hC["clave"]    := IIF( HB_ISCHAR( xValor ), xValor, "" )
      xValor:= OG_XML_Attr( hIndex,"Descripcion")
      hC["descrip"]  := IIF( HB_ISCHAR( xValor ), xValor, "" )
      // Texto original del XML: define los decimales que se muestran.
      xValor:= OG_XML_Attr( hIndex,"Cantidad")
      hC["cantxml"]  := IIF( HB_ISCHAR( xValor ), xValor, "0" )
      xValor:= OG_XML_Attr( hIndex,"ValorUnitario")
      hC["precioxml"]:= IIF( HB_ISCHAR( xValor ), xValor, "0" )
      xValor:= OG_XML_Attr( hIndex,"Importe")
      hC["importe"]  := IIF( HB_ISCHAR( xValor ), Val( xValor ), 0 )
      xValor:= OG_XML_Attr( hIndex,"Descuento")
      hC["descuento"]:= IIF( HB_ISCHAR( xValor ), Val( xValor ), 0 )

      // Traslado: {Base, Impuesto, TipoFactor, TasaOCuota, Importe} como texto del XML.
      hImpuesto:= OG_XML_Nodo(  hIndex,"cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado")
      aTraslados:= {0,"","",0,0}
      IF !Empty(OG_XML_Attr( hImpuesto,"Base"))
         aTraslados[1]:= OG_XML_Attr( hImpuesto,"Base")
      ENDIF
      IF !Empty(OG_XML_Attr( hImpuesto,"Impuesto") )
         aTraslados[2]:= OG_XML_Attr( hImpuesto,"Impuesto")
      ENDIF
      IF !Empty(OG_XML_Attr( hImpuesto,"TipoFactor"))
         aTraslados[3]:= OG_XML_Attr( hImpuesto,"TipoFactor")
      ENDIF
      IF !Empty(OG_XML_Attr( hImpuesto,"TasaOCuota") )
         aTraslados[4]:= OG_XML_Attr( hImpuesto,"TasaOCuota")
      ENDIF
      IF !Empty(OG_XML_Attr( hImpuesto,"Importe"))
         aTraslados[5]:=OG_XML_Attr( hImpuesto,"Importe")
      ENDIF
      hC["traslados"]:= aTraslados
      AAdd( aConceptos, hC )
  NEXT
  RETURN aConceptos

// Numero de un campo del detalle; 0 si no existe o viene NIL.
STATIC FUNCTION OG_Fac_Num( oDS, cCampo )
  LOCAL xValor:= OG_Fac_Campo( oDS, cCampo )
  IF HB_ISCHAR( xValor )
     xValor:= Val( xValor )
  ENDIF
  RETURN IIF( HB_ISNUMERIC( xValor ), xValor, 0 )

// Importe como texto con 2 decimales, como lo manda el timbrado.
STATIC FUNCTION OG_Fac_Txt2( nValor )
  RETURN AllTrim( Str( nValor, 15, 2 ) )

// Conceptos desde facturas_detalle con los mismos campos que el timbrado
// (CrearConceptosDeCfdi / ConceptosCfdiGlobal de Mod_Cfdi40.prg):
// - Con IVA y descuento: precio / subtotal (MANUAL: precio_iva / subtotal_coniva),
//   base subtotal_descuentos. Con IVA sin descuento: precio_iva / subtotal_coniva
//   (con ISR retenido: precio / subtotal). Sin IVA: precio / subtotal, tasa 0.
// - Global (publico en general): sin renglones en cero; precio_iva / subtotal_coniva.
STATIC FUNCTION OG_Fac_ConceptosBD( oPDF )
  LOCAL oDS:= oPDF:oSQLDetalle, aConceptos:= {}, hC, cDescrip, cCant
  LOCAL lGlobal, lIVA, lISR, lManual, nDescto, nPrecio, nImporte, nBase, nTasa, nIVA

  IF oDS == NIL
     RETURN aConceptos
  ENDIF
  lGlobal:= ( AllTrim( hb_ValToStr( OG_Fac_Campo( oPDF:oSQLFacturas, "tipo_cfdi" ) ) ) == "Global" .OR. ;
              oPDF:hCFD["cfdi_rfc_cliente"] == "XAXX010101000" )

  oDS:GoTop()
  DO WHILE !oDS:Eof()
     IF Empty( OG_Fac_Campo( oDS, "nom_item" ) ) .OR. ;
        ( lGlobal .AND. ( OG_Fac_Num( oDS, "subtotal" ) <= 0 .OR. OG_Fac_Num( oDS, "precio" ) <= 0 ) )
        oDS:Skip()
        LOOP
     ENDIF
     nDescto:= OG_Fac_Num( oDS, "descuento" )
     nIVA   := OG_Fac_Num( oDS, "iva_importe" )
     lIVA   := nIVA > 0 .AND. ( lGlobal .OR. OG_Fac_Num( oDS, "iva_porciento" ) > 0 )
     lISR   := OG_Fac_Num( oDS, "retener_isr" ) > 0 .AND. OG_Fac_Num( oDS, "isr_retenido" ) > 0
     lManual:= AllTrim( hb_ValToStr( OG_Fac_Campo( oDS, "rfc_alumno" ) ) ) == "MANUAL"

     DO CASE
     CASE lGlobal .AND. lIVA
        nPrecio := OG_Fac_Num( oDS, "precio_iva" )
        nImporte:= OG_Fac_Num( oDS, "subtotal_coniva" )
        nBase   := nImporte
     CASE lIVA .AND. nDescto > 0
        nPrecio := OG_Fac_Num( oDS, IIF( lManual, "precio_iva", "precio" ) )
        nImporte:= OG_Fac_Num( oDS, IIF( lManual, "subtotal_coniva", "subtotal" ) )
        nBase   := OG_Fac_Num( oDS, "subtotal_descuentos" )
     CASE lIVA .AND. lISR
        nPrecio := OG_Fac_Num( oDS, "precio" )
        nImporte:= OG_Fac_Num( oDS, "subtotal" )
        nBase   := nImporte
     CASE lIVA
        nPrecio := OG_Fac_Num( oDS, "precio_iva" )
        nImporte:= OG_Fac_Num( oDS, "subtotal_coniva" )
        nBase   := nImporte
     CASE !lISR .AND. nDescto > 0 .AND. lManual .AND. !lGlobal
        nPrecio := OG_Fac_Num( oDS, "precio_iva" )
        nImporte:= OG_Fac_Num( oDS, "subtotal_coniva" )
        nBase   := OG_Fac_Num( oDS, "subtotal" )
     OTHERWISE
        nPrecio := OG_Fac_Num( oDS, "precio" )
        nImporte:= OG_Fac_Num( oDS, "subtotal" )
        nBase   := nImporte
     ENDCASE
     IF nBase <= 0
        nBase:= nImporte - nDescto
     ENDIF

     nTasa:= 0
     IF lIVA
        nTasa:= OG_Fac_Num( oDS, "iva_porciento" )
        IF nTasa > 1
           nTasa:= nTasa / 100
        ENDIF
        IF nTasa <= 0
           nTasa:= 0.16
        ENDIF
     ELSE
        nIVA:= 0
     ENDIF

     cDescrip:= AllTrim( hb_ValToStr( OG_Fac_Campo( oDS, "nom_item" ) ) )
     IF !Empty( OG_Fac_Campo( oDS, "descripcion_item" ) )
        cDescrip+= " " + AllTrim( hb_ValToStr( OG_Fac_Campo( oDS, "descripcion_item" ) ) )
     ENDIF
     // Cantidad con 3 decimales; si el tercero es cero, con 2.
     cCant:= AllTrim( Str( OG_Fac_Num( oDS, "cantidad" ), 15, 3 ) )
     IF Right( cCant, 1 ) == "0"
        cCant:= Left( cCant, Len( cCant ) - 1 )
     ENDIF

     hC:= {=>}
     hC["clavesat"] := TextoCFDI( OG_Fac_Campo( oDS, "clave_sat" ) )
     hC["unidadsat"]:= TextoCFDI( OG_Fac_Campo( oDS, "unidad_sat" ) )
     hC["clave"]    := TextoCFDI( OG_Fac_Campo( oDS, "id_item" ) )
     hC["descrip"]  := cDescrip
     hC["cantxml"]  := cCant
     hC["precioxml"]:= AllTrim( Str( nPrecio, 15, 4 ) )  // 2 a 4 decimales al imprimir
     hC["importe"]  := nImporte
     hC["descuento"]:= nDescto
     hC["traslados"]:= { OG_Fac_Txt2( nBase ), "002", "Tasa", AllTrim( Str( nTasa, 8, 6 ) ), OG_Fac_Txt2( nIVA ) }
     AAdd( aConceptos, hC )
     oDS:Skip()
  ENDDO
  oDS:GoTop()
  RETURN aConceptos

*******************************************************************************
// Paso E: datos del complemento de pago para Rows_Pagos, del XML o de la BD.
// Hash con: conceptos {{clavesat, unidadsat, descrip, cantidad, objeto}},
// total, base16, iva16, retenciones {{etiqueta, importe}},
// pagos {{fecha, forma (clave), moneda, monto, doctos}} donde cada docto es
// {folio, uuid, parcialidad, saldoant, pagado, insoluto, iva, objeto, retenciones}
// y relacionados {{TipoRelacion, {UUID, ...}}}.
*******************************************************************************
STATIC FUNCTION OG_Pagos_Nuevo()
  LOCAL hD:= {=>}
  hD["conceptos"]   := {}
  hD["total"]       := 0
  hD["base16"]      := 0
  hD["iva16"]       := 0
  hD["retenciones"] := {}
  hD["pagos"]       := {}
  hD["relacionados"]:= {}
  RETURN hD

STATIC FUNCTION OG_Pagos_Objeto( cObjeto )
  DO CASE
  CASE cObjeto == "01"
     RETURN "01 No objeto de impuesto"
  CASE cObjeto == "02"
     RETURN "02 Si objeto de impuesto"
  ENDCASE
  RETURN cObjeto

STATIC FUNCTION OG_Pagos_DatosXML( oPDF )
  LOCAL hD:= OG_Pagos_Nuevo(), hNode, hIndex, hTotales, hPago, hDocto, hNodoImp, hImp
  LOCAL nn, nPago, nDocto, nImp, hC, hP, hDR, cTipoCambio, cSerie, cFolio, cValor, aRet, xValor

  hNode:= OG_XML_Nodo( oPDF:hXML, "cfdi:Conceptos" )
  IF hb_isPointer( hNode )
     FOR nn:= 1 TO OG_XML_Hijos( hNode )
        hIndex:= OG_XML_Indice( hNode, nn )
        IF hb_isPointer( hIndex ) .AND. !Empty( OG_XML_Attr( hIndex, "Descripcion" ) )
           hC:= {=>}
           xValor:= OG_XML_Attr( hIndex, "ClaveProdServ" )
           hC["clavesat"] := IIF( HB_ISCHAR( xValor ), xValor, "" )
           xValor:= OG_XML_Attr( hIndex, "ClaveUnidad" )
           hC["unidadsat"]:= IIF( HB_ISCHAR( xValor ), xValor, "" )
           xValor:= OG_XML_Attr( hIndex, "Descripcion" )
           hC["descrip"]  := IIF( HB_ISCHAR( xValor ), xValor, "" )
           xValor:= OG_XML_Attr( hIndex, "Cantidad" )
           hC["cantidad"] := IIF( HB_ISCHAR( xValor ), Val( xValor ), 0 )
           xValor:= OG_XML_Attr( hIndex, "ObjetoImp" )
           hC["objeto"]   := OG_Pagos_Objeto( IIF( HB_ISCHAR( xValor ), xValor, "" ) )
           AAdd( hD["conceptos"], hC )
        ENDIF
     NEXT
  ENDIF

  // Complemento de pago 2.0: totales y nodos pago20:Pago (todos, no solo el primero).
  hTotales := OG_XML_Nodo( oPDF:hXML, "cfdi:Comprobante/cfdi:Complemento/pago20:Pagos/pago20:Totales" )
  hD["total"] := Val( OG_XML_Attr( hTotales, "MontoTotalPagos" ) )
  hD["base16"]:= Val( OG_XML_Attr( hTotales, "TotalTrasladosBaseIVA16" ) )
  hD["iva16"] := Val( OG_XML_Attr( hTotales, "TotalTrasladosImpuestoIVA16" ) )
  FOR EACH aRet IN { { "TotalRetencionesIVA",  "Retención IVA"  }, ;
                     { "TotalRetencionesISR",  "Retención ISR"  }, ;
                     { "TotalRetencionesIEPS", "Retención IEPS" } }
     cValor := OG_XML_Attr( hTotales, aRet[ 1 ] )
     IF ! Empty( cValor )
        AAdd( hD["retenciones"], { aRet[ 2 ], Val( cValor ) } )
     ENDIF
  NEXT

  hNode := OG_XML_Nodo( oPDF:hXML, "cfdi:Comprobante/cfdi:Complemento/pago20:Pagos" )
  IF hb_isPointer( hNode )
     FOR nPago := 1 TO OG_XML_Hijos( hNode )
        hPago := OG_XML_Indice( hNode, nPago )
        IF !( OG_XML_Nombre( hPago ) == "pago20:Pago" )
           LOOP
        ENDIF
        hP:= {=>}
        hP["fecha"] := OG_Pagos_Fecha( OG_XML_Attr( hPago, "FechaPago" ) )
        hP["forma"] := OG_XML_Attr( hPago, "FormaDePagoP" )
        hP["moneda"]:= AllTrim( OG_XML_Attr( hPago, "MonedaP" ) )
        cTipoCambio := AllTrim( OG_XML_Attr( hPago, "TipoCambioP" ) )
        IF ! Empty( cTipoCambio ) .AND. Val( cTipoCambio ) != 1
           hP["moneda"] += "  T.C. " + cTipoCambio
        ENDIF
        hP["monto"] := Val( OG_XML_Attr( hPago, "Monto" ) )
        hP["doctos"]:= {}
        FOR nDocto := 1 TO OG_XML_Hijos( hPago )
           hDocto := OG_XML_Indice( hPago, nDocto )
           IF !( OG_XML_Nombre( hDocto ) == "pago20:DoctoRelacionado" )
              LOOP
           ENDIF
           // Folio en mayusculas (el XML puede traerlo en minusculas).
           cSerie := Upper( AllTrim( OG_XML_Attr( hDocto, "Serie" ) ) )
           cFolio := Upper( AllTrim( OG_XML_Attr( hDocto, "Folio" ) ) )
           IF ! Empty( cSerie ) .AND. !( Left( cFolio, Len( cSerie ) ) == cSerie )
              cFolio := cSerie + cFolio
           ENDIF
           hDR:= {=>}
           hDR["folio"]      := cFolio
           hDR["uuid"]       := AllTrim( OG_XML_Attr( hDocto, "IdDocumento" ) )
           hDR["parcialidad"]:= AllTrim( OG_XML_Attr( hDocto, "NumParcialidad" ) )
           hDR["saldoant"]   := Val( OG_XML_Attr( hDocto, "ImpSaldoAnt" ) )
           hDR["pagado"]     := Val( OG_XML_Attr( hDocto, "ImpPagado" ) )
           hDR["insoluto"]   := Val( OG_XML_Attr( hDocto, "ImpSaldoInsoluto" ) )
           hDR["objeto"]     := AllTrim( OG_XML_Attr( hDocto, "ObjetoImpDR" ) )
           // IVA: ImporteDR de los TrasladoDR con impuesto 002.
           hDR["iva"] := 0
           hNodoImp := OG_XML_Nodo( hDocto, "pago20:ImpuestosDR/pago20:TrasladosDR" )
           FOR nImp := 1 TO OG_XML_Hijos( hNodoImp )
              hImp := OG_XML_Indice( hNodoImp, nImp )
              IF AllTrim( OG_XML_Attr( hImp, "ImpuestoDR" ) ) == "002"
                 hDR["iva"] += Val( OG_XML_Attr( hImp, "ImporteDR" ) )
              ENDIF
           NEXT
           // Retenciones: solo si existen en el XML.
           hDR["retenciones"] := ""
           hNodoImp := OG_XML_Nodo( hDocto, "pago20:ImpuestosDR/pago20:RetencionesDR" )
           FOR nImp := 1 TO OG_XML_Hijos( hNodoImp )
              hImp   := OG_XML_Indice( hNodoImp, nImp )
              cValor := AllTrim( OG_XML_Attr( hImp, "ImpuestoDR" ) )
              hDR["retenciones"] += IIF( Empty( hDR["retenciones"] ), "Retenciones:  ", "     " ) + ;
                              IIF( cValor == "001", "ISR", IIF( cValor == "002", "IVA", IIF( cValor == "003", "IEPS", cValor ) ) ) + ;
                              " " + AllTrim( Transform( Val( OG_XML_Attr( hImp, "ImporteDR" ) ), "999,999,999.99" ) )
           NEXT
           AAdd( hP["doctos"], hDR )
        NEXT
        AAdd( hD["pagos"], hP )
     NEXT
  ENDIF

  hD["relacionados"]:= OG_Fac_Relacionados( hb_memoRead( oPDF:cFileXML ) )
  RETURN hD

// Valor de un hash de QueryArrayHash sin importar mayusculas; "" si no esta.
STATIC FUNCTION OG_Pagos_H( h, cCampo )
  LOCAL xValor:= ""
  IF hb_HHasKey( h, cCampo )
     xValor:= h[ cCampo ]
  ELSEIF hb_HHasKey( h, Upper( cCampo ) )
     xValor:= h[ Upper( cCampo ) ]
  ENDIF
  RETURN IIF( xValor == NIL, "", xValor )

STATIC FUNCTION OG_Pagos_HN( h, cCampo )
  LOCAL xValor:= OG_Pagos_H( h, cCampo )
  IF HB_ISCHAR( xValor )
     xValor:= Val( xValor )
  ENDIF
  RETURN IIF( HB_ISNUMERIC( xValor ), xValor, 0 )

// Fecha de la BD (fecha o texto aaaa-mm-dd) como dd/mm/aaaa.
STATIC FUNCTION OG_Pagos_FechaBD( xFecha )
  IF ValType( xFecha ) == "D" .OR. ValType( xFecha ) == "T"
     xFecha:= DToS( xFecha )
     RETURN IIF( Empty( xFecha ), "", Right( xFecha, 2 ) + "/" + SubStr( xFecha, 5, 2 ) + "/" + Left( xFecha, 4 ) )
  ENDIF
  xFecha:= AllTrim( hb_ValToStr( xFecha ) )
  IF Len( xFecha ) >= 10 .AND. SubStr( xFecha, 5, 1 ) == "-"
     RETURN SubStr( xFecha, 9, 2 ) + "/" + SubStr( xFecha, 6, 2 ) + "/" + Left( xFecha, 4 )
  ENDIF
  RETURN xFecha

// Complemento desde det_complemento_pagos del registro actual (empresa, folio
// y fecha del REP), sin depender de mov_clientes_pagos.
// - Pagos: agrupados por fecha_pago + forma_pago + moneda_pago + id_pago_cxc;
//   monto = suma de importe_pago del grupo.
// - IVA: iva_pago (si viene en 0, iva_retenido); base: subtotal_iva (si viene
//   en 0, subtotal_pago). Objeto 02 si hay IVA, base IVA o ISR; si no 01.
// - tipo_relacion_cfdi '04' (sustitucion) no es documento pagado: va en relacionados.
STATIC FUNCTION OG_Pagos_DatosBD( oPDF )
  LOCAL hD:= OG_Pagos_Nuevo(), hC, aFilas, hF, hP, hDR, cClave, nPos, aClaves:= {}
  LOCAL nIVA, nBase, nISR, nISRTot:= 0, cMoneda, cTipoRel, nRel

  hC:= {=>}
  hC["clavesat"] := "84111506"
  hC["unidadsat"]:= "ACT"
  hC["descrip"]  := "Pago"
  hC["cantidad"] := 1
  hC["objeto"]   := OG_Pagos_Objeto( "01" )
  AAdd( hD["conceptos"], hC )

  aFilas:= AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT * FROM det_complemento_pagos WHERE id_empresa=? AND folio_factura=? AND fecha_factura=?", ;
              OG_Fac_Empresa( oPDF ), oPDF:oSQLFacturas:folio_factura, oPDF:oSQLFacturas:fecha_factura ) )
  IF !HB_ISARRAY( aFilas )
     RETURN hD
  ENDIF

  FOR EACH hF IN aFilas
     cTipoRel:= AllTrim( hb_ValToStr( OG_Pagos_H( hF, "tipo_relacion_cfdi" ) ) )
     IF cTipoRel == "04"
        nRel:= AScan( hD["relacionados"], {|a| a[1] == cTipoRel } )
        IF nRel == 0
           AAdd( hD["relacionados"], { cTipoRel, {} } )
           nRel:= Len( hD["relacionados"] )
        ENDIF
        AAdd( hD["relacionados"][ nRel ][ 2 ], AllTrim( hb_ValToStr( OG_Pagos_H( hF, "uuid" ) ) ) )
        LOOP
     ENDIF

     cMoneda:= AllTrim( hb_ValToStr( OG_Pagos_H( hF, "moneda_pago" ) ) )
     IF Empty( cMoneda )
        cMoneda:= "MXN"
     ENDIF
     cClave:= hb_ValToStr( OG_Pagos_H( hF, "fecha_pago" ) ) + "|" + ;
              AllTrim( hb_ValToStr( OG_Pagos_H( hF, "forma_pago" ) ) ) + "|" + cMoneda + "|" + ;
              hb_NToS( OG_Pagos_HN( hF, "id_pago_cxc" ) )
     nPos:= AScan( aClaves, {|c| c == cClave } )
     IF nPos == 0
        hP:= {=>}
        hP["fecha"] := OG_Pagos_FechaBD( OG_Pagos_H( hF, "fecha_pago" ) )
        hP["forma"] := AllTrim( hb_ValToStr( OG_Pagos_H( hF, "forma_pago" ) ) )
        hP["moneda"]:= cMoneda
        hP["monto"] := 0
        hP["doctos"]:= {}
        AAdd( hD["pagos"], hP )
        AAdd( aClaves, cClave )
        nPos:= Len( aClaves )
     ENDIF
     hP:= hD["pagos"][ nPos ]

     nIVA:= OG_Pagos_HN( hF, "iva_pago" )
     IF nIVA <= 0
        nIVA:= OG_Pagos_HN( hF, "iva_retenido" )
     ENDIF
     nBase:= OG_Pagos_HN( hF, "subtotal_iva" )
     IF nBase <= 0 .AND. nIVA > 0
        nBase:= OG_Pagos_HN( hF, "subtotal_pago" )
     ENDIF
     nISR:= OG_Pagos_HN( hF, "isr_retenido" )

     hDR:= {=>}
     hDR["folio"]      := Upper( AllTrim( hb_ValToStr( OG_Pagos_H( hF, "folio_interno" ) ) ) )
     hDR["uuid"]       := AllTrim( hb_ValToStr( OG_Pagos_H( hF, "uuid" ) ) )
     hDR["parcialidad"]:= hb_NToS( Max( OG_Pagos_HN( hF, "num_parcialidad" ), 1 ) )
     hDR["saldoant"]   := OG_Pagos_HN( hF, "saldo_anterior" )
     hDR["pagado"]     := OG_Pagos_HN( hF, "importe_pago" )
     hDR["insoluto"]   := OG_Pagos_HN( hF, "saldo_insoluto" )
     hDR["iva"]        := nIVA
     hDR["objeto"]     := IIF( nIVA > 0 .OR. nBase > 0 .OR. nISR > 0, "02", "01" )
     hDR["retenciones"]:= IIF( nISR > 0, "Retenciones:  ISR " + AllTrim( Transform( nISR, "999,999,999.99" ) ), "" )
     AAdd( hP["doctos"], hDR )

     hP["monto"]  += hDR["pagado"]
     hD["total"]  += hDR["pagado"]
     IF nIVA > 0
        hD["base16"] += nBase
        hD["iva16"]  += nIVA
     ENDIF
     nISRTot += nISR
  NEXT
  IF nISRTot > 0
     AAdd( hD["retenciones"], { "Retención ISR", nISRTot } )
  ENDIF
  RETURN hD

// CFDI relacionados de una factura desde la BD: los renglones de
// (sin ORDER BY, igual que el timbrado; id_unique no existe en todas las bases)
// det_complemento_pagos con el folio y fecha de la factura (de ahi los toma
// el timbrado: TipoRelacion = tipo_relacion_cfdi, UUID = uuid).
// Mismo formato que OG_Fac_Relacionados: { { TipoRelacion, { UUID, ... } }, ... }
STATIC FUNCTION OG_Fac_RelacionadosBD( oPDF )
  LOCAL aRel:= {}, aFilas, hF, cTipo, cUUID, nPos

  aFilas:= AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
              "SELECT tipo_relacion_cfdi, uuid FROM det_complemento_pagos " + ;
              "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=?", ;
              OG_Fac_Empresa( oPDF ), oPDF:oSQLFacturas:folio_factura, oPDF:oSQLFacturas:fecha_factura ) )
  IF !HB_ISARRAY( aFilas )
     RETURN aRel
  ENDIF
  FOR EACH hF IN aFilas
     cUUID:= AllTrim( hb_ValToStr( OG_Pagos_H( hF, "uuid" ) ) )
     IF Empty( cUUID )
        LOOP
     ENDIF
     cTipo:= AllTrim( hb_ValToStr( OG_Pagos_H( hF, "tipo_relacion_cfdi" ) ) )
     nPos:= AScan( aRel, {|a| a[1] == cTipo } )
     IF nPos == 0
        AAdd( aRel, { cTipo, {} } )
        nPos:= Len( aRel )
     ENDIF
     AAdd( aRel[ nPos ][ 2 ], cUUID )
  NEXT
  RETURN aRel

*******************************************************************************
// CFDI relacionados: un solo bloque para factura (I/E) y REP, con o sin XML,
// con el estilo de la tabla de pagos del REP (titulo gris, franja por tipo
// de relacion y un renglon por documento).
*******************************************************************************
// Catalogo c_TipoRelacion (CFDI 4.0).
STATIC FUNCTION OG_Rel_Nombre( cTipo )
  DO CASE
  CASE cTipo == "01"
     RETURN "Nota de crédito de los documentos relacionados"
  CASE cTipo == "02"
     RETURN "Nota de débito de los documentos relacionados"
  CASE cTipo == "03"
     RETURN "Devolución de mercancía sobre facturas o traslados previos"
  CASE cTipo == "04"
     RETURN "Sustitución de los CFDI previos"
  CASE cTipo == "05"
     RETURN "Traslados de mercancías facturados previamente"
  CASE cTipo == "06"
     RETURN "Factura generada por los traslados previos"
  CASE cTipo == "07"
     RETURN "CFDI por aplicación de anticipo"
  ENDCASE
  RETURN ""

// { { TipoRelacion, { UUID, ... } } } ->
// { { tipo, nombre, { {uuid, folio, fecha, total, lExiste, nAplicado} }, lAplicado } }
// En Egreso (nota de credito), salvo sustitucion (04), cada documento lleva lo
// aplicado en esta NC (suma de importe_aplicado_cxc de det_complemento_pagos por
// UUID). Es informativo: en el CFDI solo va el UUID. Un UUID repetido sale una vez.
STATIC FUNCTION OG_Rel_Completar( oPDF, aRel )
  LOCAL aSal:= {}, aGrupo, cUUID, aDocs, aFila, h, lAplicado, nAplicado, aVistos
  LOCAL aTipos:= {}, nPos

  // Un solo grupo por tipo de relacion (XML o BD): el XML de VirtualXML trae un
  // nodo CfdiRelacionados por cada UUID; se juntan por TipoRelacion.
  FOR EACH aGrupo IN aRel
     nPos:= AScan( aTipos, {|a| a[1] == aGrupo[1] } )
     IF nPos == 0
        AAdd( aTipos, { aGrupo[1], {} } )
        nPos:= Len( aTipos )
     ENDIF
     AEval( aGrupo[2], {|c| AAdd( aTipos[ nPos ][ 2 ], c ) } )
  NEXT

  FOR EACH aGrupo IN aTipos
     aDocs:= {}
     aVistos:= {}
     lAplicado:= AllTrim( hb_ValToStr( oPDF:hCFD["cfdi_comprobante"] ) ) == "E" .AND. !( aGrupo[1] == "04" )
     FOR EACH cUUID IN aGrupo[2]
        IF AScan( aVistos, Upper( AllTrim( cUUID ) ) ) > 0
           LOOP
        ENDIF
        AAdd( aVistos, Upper( AllTrim( cUUID ) ) )
        nAplicado:= 0
        IF lAplicado
           nAplicado:= OG_Rel_Aplicado( oPDF, cUUID )
        ENDIF
        aFila:= AppData:oMySQLMain:QueryArrayHash( AppData:oMySQLMain:BuildSQLSt( ;
                   "SELECT folio_factura, fecha_factura, total FROM facturas_historico " + ;
                   "WHERE id_empresa=? AND uuid=? LIMIT 1", OG_Fac_Empresa( oPDF ), cUUID ) )
        IF HB_ISARRAY( aFila ) .AND. Len( aFila ) > 0
           h:= aFila[1]
           AAdd( aDocs, { cUUID, ;
                          Upper( AllTrim( hb_ValToStr( OG_Pagos_H( h, "folio_factura" ) ) ) ), ;
                          OG_Pagos_FechaBD( OG_Pagos_H( h, "fecha_factura" ) ), ;
                          OG_Pagos_HN( h, "total" ), .T., nAplicado } )
        ELSE
           AAdd( aDocs, { cUUID, "", "", 0, .F., nAplicado } )
        ENDIF
     NEXT
     AAdd( aSal, { aGrupo[1], OG_Rel_Nombre( aGrupo[1] ), aDocs, lAplicado } )
  NEXT
  RETURN aSal

// Importe aplicado a un CFDI relacionado en este documento (renglones de
// det_complemento_pagos de la NC con ese UUID; puede haber varios conceptos).
STATIC FUNCTION OG_Rel_Aplicado( oPDF, cUUID )
  LOCAL xSuma:= 0
  TRY
     xSuma:= AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
                "SELECT COALESCE(SUM(importe_aplicado_cxc),0) FROM det_complemento_pagos " + ;
                "WHERE id_empresa=? AND folio_factura=? AND fecha_factura=? AND UPPER(TRIM(uuid))=?", ;
                OG_Fac_Empresa( oPDF ), oPDF:oSQLFacturas:folio_factura, ;
                oPDF:oSQLFacturas:fecha_factura, Upper( AllTrim( cUUID ) ) ) )
  CATCH
     xSuma:= 0
  END TRY
  RETURN IIF( HB_ISNUMERIC( xSuma ), xSuma, Val( hb_ValToStr( xSuma ) ) )

// Alto del bloque (para reservarlo en la ultima hoja).
STATIC FUNCTION OG_Rel_Alto( aRel )
  LOCAL nAlto:= 0
  IF Len( aRel ) > 0
     nAlto:= 0.30 + 0.45
     AEval( aRel, {|a| nAlto+= 0.42 + 0.33 * Len( a[3] ) + 0.17 } )
  ENDIF
  RETURN nAlto

// Barra de titulo gris, como OG_Pagos_TituloTabla. Con lAplicado (NC) lleva
// tambien la columna "Aplicado en esta NC".
STATIC FUNCTION OG_Rel_Titulo( oPDF, nLinea, lAplicado )
  LOCAL nTxt := nLinea + 0.28
  UTILPDF oPDF:oUtil BOX nLinea,0.5 TO nLinea+0.40,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF oPDF:oUtil nTxt,  0.70 SAY "Tipo de relación" FONT oPDF:aFonts[6] SIZE 6
  UTILPDF oPDF:oUtil nTxt,  2.60 SAY "Serie-Folio"      FONT oPDF:aFonts[6] SIZE 6
  UTILPDF oPDF:oUtil nTxt,  4.70 SAY "UUID"             FONT oPDF:aFonts[6] SIZE 6
  UTILPDF oPDF:oUtil nTxt, 10.60 SAY "Fecha"            FONT oPDF:aFonts[6] SIZE 6
  IF lAplicado
     OG_Pagos_Texto( oPDF, nTxt, 14.60, 17.60, "Total de la factura", 6, 6, 2 )
     OG_Pagos_Texto( oPDF, nTxt, 18.00, 21.00, "Aplicado en esta NC", 6, 6, 2 )
  ELSE
     OG_Pagos_Texto( oPDF, nTxt, 17.40, 21.00, "Total de la factura", 6, 6, 2 )
  ENDIF
RETURN nLinea + 0.45

// Franja de un tipo de relacion, como OG_Pagos_Franja.
STATIC FUNCTION OG_Rel_Franja( oPDF, nLinea, aGrupo, lContinua )
  LOCAL nTxt := nLinea + 0.30
  UTILPDF oPDF:oUtil BOX nLinea,0.5 TO nLinea+0.42,21.20 FILLRGB (231/255),(231/255),(200/255)
  UTILPDF oPDF:oUtil LINEA nLinea,0.5 TO nLinea,21.2 WITDH 0.5 COLOR (128/255),(128/255),(0/255)
  UTILPDF oPDF:oUtil nTxt, 0.70 SAY aGrupo[1] + "  " + aGrupo[2] + IIF( lContinua, " (cont.)", "" ) FONT oPDF:aFonts[6] SIZE 8
  OG_Pagos_Texto( oPDF, nTxt, 16.00, 21.00, hb_NToS( Len( aGrupo[3] ) ) + ;
                  IIF( Len( aGrupo[3] ) == 1, " documento", " documentos" ), 5, 6, 2 )
RETURN nLinea + 0.42

// Dibuja el bloque desde nLinea. bNuevaHoja( nLinea ) cierra la hoja, abre
// otra y regresa la linea donde seguir. Regresa la linea final.
STATIC FUNCTION OG_Rel_Dibujar( oPDF, nLinea, aRel, nLimite, bNuevaHoja )
  LOCAL aGrupo, aDoc
  LOCAL lAplicado
  IF Len( aRel ) == 0
     RETURN nLinea
  ENDIF
  // Columna "Aplicado en esta NC" si algun grupo la lleva (Egreso, salvo 04).
  lAplicado := AScan( aRel, {|a| Len( a ) >= 4 .AND. a[4] } ) > 0
  nLinea += 0.30
  IF nLinea + 0.45 + 0.42 + 0.33 > nLimite
     nLinea := Eval( bNuevaHoja, nLinea )
  ENDIF
  nLinea := OG_Rel_Titulo( oPDF, nLinea, lAplicado )
  FOR EACH aGrupo IN aRel
     // Franja y al menos un documento en la misma hoja.
     IF nLinea + 0.42 + 0.33 > nLimite
        nLinea := Eval( bNuevaHoja, nLinea )
        nLinea := OG_Rel_Titulo( oPDF, nLinea, lAplicado )
     ENDIF
     nLinea := OG_Rel_Franja( oPDF, nLinea, aGrupo, .F. )
     FOR EACH aDoc IN aGrupo[3]
        IF nLinea + 0.33 > nLimite
           nLinea := Eval( bNuevaHoja, nLinea )
           nLinea := OG_Rel_Titulo( oPDF, nLinea, lAplicado )
           nLinea := OG_Rel_Franja( oPDF, nLinea, aGrupo, .T. )
        ENDIF
        nLinea += 0.33
        UTILPDF oPDF:oUtil nLinea,  2.60 SAY aDoc[2]   FONT oPDF:aFonts[6] SIZE 7
        UTILPDF oPDF:oUtil nLinea,  4.70 SAY aDoc[1]   FONT oPDF:aFonts[5] SIZE 6.5
        IF aDoc[5]
           UTILPDF oPDF:oUtil nLinea, 10.60 SAY aDoc[3] FONT oPDF:aFonts[5] SIZE 7
           IF lAplicado
              OG_Pagos_Texto( oPDF, nLinea, 14.60, 17.60, AllTrim( Transform( aDoc[4], "999,999,999.99" ) ), 5, 7, 2 )
           ELSE
              OG_Pagos_Texto( oPDF, nLinea, 18.40, 21.00, AllTrim( Transform( aDoc[4], "999,999,999.99" ) ), 5, 7, 2 )
           ENDIF
        ENDIF
        // Lo aplicado en esta NC (solo si se capturo importe para esa factura).
        IF Len( aGrupo ) >= 4 .AND. aGrupo[4] .AND. Len( aDoc ) >= 6 .AND. aDoc[6] > 0
           OG_Pagos_Texto( oPDF, nLinea, 18.00, 21.00, AllTrim( Transform( aDoc[6], "999,999,999.99" ) ), 5, 7, 2 )
        ENDIF
        UTILPDF oPDF:oUtil LINEA nLinea+0.10,0.5 TO nLinea+0.10,21.2 WITDH 0.1 COLOR (200/255),(200/255),(200/255)
     NEXT
     nLinea += 0.17
  NEXT
  RETURN nLinea
