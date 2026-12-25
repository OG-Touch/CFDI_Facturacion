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

STATIC b_mxml_error := .F.
STATIC s_mxml_error := ''

/*********************************************************************
GENERA PDF
*********************************************************************/
CLASS TPDF_Basico FROM TImprimePDF

    DATA nEndBody INIT 23   // Limite donde tiene que llegar las lineas de la factura
    DATA cFilePDF,cFileXML,cFileQR,cFileIMG,cPathPDF,lExisteXML,cNotasObs,cFolioTicket
    DATA hCFD,hXML,hRaiz,cFolioFactura,cNombreComercial,lCancelada,cEsComplemento
    DATA oSQLEmpresas,oSQLFacturas,oSQLDetalle,nCFDI_Propina,hHash,nISR_Ret,nIVA_Ret
    DATA cPdf2Zip

    DATA lExisteVendedor INIT .F.
    DATA cPdf2Zip INIT .F.

    METHOD Create( ) INLINE Self
    METHOD New( cFile )

    METHOD XmlExists()
    METHOD LoadXmlData()
    METHOD InitHASH()
    METHOD ReseteaLinea()
    METHOD ImprimeFactura()

    METHOD Head_Factura()
    METHOD Body_Factura()
    METHOD Foot_Factura()

    METHOD Head_ISR()
    METHOD Rows_ISR()
    METHOD Foot_ISR()

    METHOD Rows_Factura()
    METHOD Rows_Detalle()

ENDCLASS

*********************************************************************
METHOD New(cFileXML,cPathPDF,nTotPropina) CLASS TPDF_Basico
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

  ::cFileQR:= cPath + cName + ".XML.PNG"

  ::oSQLEmpresas:= AppData:oMySQLMain:Query(cSQLQuery)
  ::oSQLEmpresas:nCursorLocation:= adUseClient
  ::oSQLEmpresas:nCursorType:= adOpenDynamic
  ::oSQLEmpresas:nLockType:= adLockOptimistic
  ::oSQLEmpresas:Open()
  ::cNombreComercial:= ::oSQLEmpresas:NOMBRE_COMERCIAL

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
METHOD ImprimeFactura() CLASS TPDF_Basico
*********************************************************************

  ::lExisteXML:= ::XmlExists()

  HB_CDPSELECT( "UTF8EX" )

  IF ::lExisteXML
     ::LoadXmlData()
  ELSE
     ::LoadSQLData()
  ENDIF
  IF ::cEsComplemento=="ISR-OG"
     ::Head_ISR()
  ELSE
     IF ::cEsComplemento=="SI"
        ::Head_ComplePagos()
     ELSE
        ::Head_Factura()
     ENDIF
  ENDIF

  ::Body_Factura()

  IF ::cEsComplemento=="NO"
       ::Foot_Factura()
  ELSEIF ::cEsComplemento=="ISR-OG"
       ::Foot_ISR()
  ELSE
      ::Foot_ComplePagos()
  ENDIF
  IF ::lCancelada
     ::CMSAY( 15.00, 6, "C A N C E L A D O", ::aFonts[2], 40, (128/255), (128/255), (128/255), 45 )
  ENDIF

  HB_CDPSELECT("ES850")

RETURN .T.

*********************************************************************
METHOD Body_Factura() CLASS TPDF_Basico
*********************************************************************
  LOCAL hNode, hIndex, nLenDetalle

  ::nLinea:= 6.45

  IF ::cEsComplemento=="NO"
     IF ::lExisteXML
        ::Rows_Factura()
     ELSE
        ::Rows_Detalle()
     ENDIF
  ELSEIF ::cEsComplemento=="BUDGET" .OR. ;
         ::cEsComplemento=="ISR-OG" .OR. ;
         ::cEsComplemento=="HONORARIOS"
     IF ::lExisteXML
        ::Rows_Arrendamiento()
     ELSE
        ::Rows_DetalleBudget()
     ENDIF
  ELSE
     IF ::lExisteXML
        ::Rows_ComplePagos()
     ENDIF
  ENDIF

RETURN Nil

*******************************************************************************
// Lineas de Albaran Cliente
*******************************************************************************
METHOD Rows_Factura() CLASS TPDF_Basico
  LOCAL hNode, hIndex, nReglon, nLenDetalle, nn, nLinea, nStart, nWidth, cDescrip
  LOCAL cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio,cID_Importe
  LOCAL cID_ClaveSAT, cID_UnidadSAT,cID_NombreSAT,cSQLQuery,aConceptos,nTotPartidas
  LOCAL hConceptos,hImpuesto,hTraslado,hRetencion,cNombreUnidad,cRetorno,lPijama
  LOCAL aTraslados,aRetencion,xImpuestos,cBase,cNombre,lPrimero,cID_Descto,nLastRow
  LOCAL lPrimeraHoja,nPagina

  lPijama:= .F.
  ::nLinea:= 6.8
  nLinea:= ::nLinea

  hNode:= xml_node( ::hXML,"cfdi:Conceptos")
  IF cfdi_xml_valido( hNode )
     nLenDetalle:= xml_node_children_number(hNode)
     nReglon:= 0
     FOR nn=1 to nLenDetalle
         hIndex:= xml_node_by_index(hNode,nn)
         IF cfdi_xml_valido( hIndex )
            IF !Empty(xml_node_attribute(hIndex,"Descripcion"))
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
         hIndex:= xml_node_by_index(hNode,nn)
         if cfdi_xml_valido( hIndex )
            IF !Empty(xml_node_attribute(hIndex,"Descripcion"))
               IF lPrimeraHoja
                  lPrimeraHoja:= .F.
                  ::nLinea:= 6.8
                  ::Head_Factura()
                  nLinea:= ::nLinea
                  lPijama:= .F.
                  nReglon:= 0
                  ++nPagina
               ENDIF
               IF nReglon >= 34
                  UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                  UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                  ::AddPage() // Nueva Pagina
                  ::Head_Factura()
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

               cID_ClaveSAT:= xml_node_attribute(hIndex,"ClaveProdServ")
               cID_UnidadSAT:= xml_node_attribute(hIndex,"ClaveUnidad")
               cID_Clave:= xml_node_attribute(hIndex,"NoIdentificacion")
               cID_Descrip:= xml_node_attribute(hIndex,"Descripcion")
               cID_Cantidad:= xml_node_attribute(hIndex,"Cantidad")
               cID_Unidad:= xml_node_attribute(hIndex,"Unidad")
               cID_Precio:= xml_node_attribute(hIndex,"ValorUnitario")
               cID_Importe:= xml_node_attribute(hIndex,"Importe")
               cID_Descto:= xml_node_attribute(hIndex,"Descuento")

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
               hImpuesto:= xml_node( hIndex,"cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado")
               aTraslados:= {"","","","",""}
               IF !Empty(xml_node_attribute(hImpuesto,"Base"))
                  aTraslados[1]:= xml_node_attribute(hImpuesto,"Base")
               ENDIF
               IF !Empty(xml_node_attribute(hImpuesto,"Impuesto") )
                  aTraslados[2]:= xml_node_attribute(hImpuesto,"Impuesto")
               ENDIF
               IF !Empty(xml_node_attribute(hImpuesto,"TipoFactor"))
                  aTraslados[3]:= xml_node_attribute(hImpuesto,"TipoFactor")
               ENDIF
               IF !Empty(xml_node_attribute(hImpuesto,"TasaOCuota") )
                  aTraslados[4]:= xml_node_attribute(hImpuesto,"TasaOCuota")
               ENDIF
               IF !Empty(xml_node_attribute(hImpuesto,"Importe"))
                  aTraslados[5]:=xml_node_attribute(hImpuesto,"Importe")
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
                        ::nLinea:= 6.8
                        ::Head_Factura()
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
               nLinea += 0.35
               ::nLinea:= nLinea

               IF nTotPartidas > 34 // .AND. nTotPartidas < 34
                  IF nReglon >= 34
                     UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                     UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                     ::AddPage() // Nueva Pagina
                     ::Head_Factura()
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
                           ::Head_Factura()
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
                     ::Head_Factura()
                     ::nLinea:= 6.8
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
        ::Head_Factura()
     ENDIF
     IF !Empty( ::hCFD["cfdi_tiporelacion"] )
        nLinea += 0.50
        UTILPDF ::oUtil nLinea, 3.00 SAY "Documentos Relacionados: " FONT ::aFonts[2] SIZE 8
        nLinea += 0.35
        UTILPDF ::oUtil nLinea, 3.50 SAY "Tipo de Relación: " FONT ::aFonts[2] SIZE 7
        UTILPDF ::oUtil nLinea, 7.00 SAY ::hCFD["cfdi_tiporelacion"] FONT ::aFonts[2] SIZE 7
        nLinea += 0.35
        UTILPDF ::oUtil nLinea, 3.50 SAY "UUIDs Relacionados: " FONT ::aFonts[2] SIZE 7
        hNode:= xml_node( ::hXML,"cfdi:CfdiRelacionados")
        IF cfdi_xml_valido( hNode )
           nLenDetalle:= xml_node_children_number(hNode)
           FOR nn=1 to nLenDetalle
               hIndex:= xml_node_by_index(hNode,nn)
               if cfdi_xml_valido( hIndex )
                  cID_Clave:= xml_node_attribute(hIndex,"UUID")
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
METHOD Head_Factura() CLASS TPDF_Basico
*********************************************************************
  LOCAL cDomEmpresa,cTelefono,cColEmpresa,cMunEmpresa,cEdoEmpresa,cNombre
  LOCAL cMunCliente,cEdoCliente,cColCliente,cSQLQuery,cFileIMG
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

  cDomEmpresa:= ""
  cColEmpresa:=""
  cMunCliente:=""
  cEdoCliente:=""
  cDomiCliente:=""
  cColCliente:=""
  cEdoEmpresa:=""

  IF oSQLClientes:id_cliente!=NIL
     cDomiCliente:= oSQLClientes:nombre_cliente + Space(10) + " Cliente No. " +AllTrim(oSQLClientes:id_cliente)
  ELSE
    IF oSQLClientes:nombre_cliente!=NIL
       cDomiCliente:= oSQLClientes:nombre_cliente
    ENDIF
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
  cFileIMG:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  cFileIMG:= AllTrim(STRTRAN( cFileIMG, "\", "/" ))

  IF Hb_FileExists( cFileIMG )
     UTILPDF ::oUtil 1,0.5 IMAGE (cFileIMG) SIZE 3.0,2.5 JPG
  ELSE
     cFileIMG:= STRTRAN(Application:cDirectory+"Bitmaps/logo.jpg", "\", "/" )
     IF Hb_FileExists(cFileIMG)
        UTILPDF ::oUtil 1,0.5 IMAGE (cFileIMG) SIZE 3.0,2.5 JPG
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

  UTILPDF ::oUtil 1.45,3.8 SAY ::cNombreComercial FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 1.73,3.8 SAY ::hCFD["cfdi_nombre_empresa"] FONT ::aFonts[6] SIZE 8

  UTILPDF ::oUtil 2.00,3.8 SAY "RFC EMISOR:" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.00,5.8 SAY ::hCFD["cfdi_rfc_empresa"] FONT ::aFonts[6] SIZE 8

  UTILPDF ::oUtil 3.7,3.0 SAY "Régimen fiscal" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.7,4.95 SAY ::hCFD["cfdi_regimen"] FONT ::aFonts[6] SIZE 7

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
        cTelefono+=  ",  "+AllTrim(::oSQLEmpresas:telefono2)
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

  UTILPDF ::oUtil 4.08, 5.75 SAY "Regimen fiscal" FONT ::aFonts[5] SIZE 6
  // ::CMSAYRECT(3.5, 7.25,::hCFD["cfdi_regimen_cliente"], ::aFonts[6], 7,,,,,4.08,7.25,4.0,14.00,1)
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
METHOD Foot_Factura CLASS TPDF_Basico
*********************************************************************
  LOCAL nLineaHorz,nLinea,cLetras,cTexto,cSello,nStart,cImageQR,nMenos,nSellos
  LOCAL nRowFoot,nLineaQR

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
        ::oSQLFacturas:Edit()
        ::oSQLFacturas:sumatoria:= ::hCFD["cfdi_subtotal"]
        ::oSQLFacturas:descuentos:= ::hCFD["cfdi_descuento"]
        ::oSQLFacturas:iva:= ::hCFD["cfdi_importe_iva"]
        ::oSQLFacturas:total:= ::hCFD["cfdi_total"]
        ::oSQLFacturas:UpDate()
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

  nRowFoot:= 21.85-nMenos-1.5

  IF ::oSQLFacturas:NOTAS!=NIL
     IF !Empty(::oSQLFacturas:NOTAS)
        ::CMSAYRECT(nRowFoot, 0.80,AllTrim(::oSQLFacturas:NOTAS), ::aFonts[2], 7,,,,,nRowFoot,0.80,nRowFoot+1,21.00,1)
     ENDIF
  ENDIF

  nRowFoot:= 21.85-nMenos-0.35

  UTILPDF ::oUtil nRowFoot, 2.0 SAY "CFDI versión " + ::hCFD["cfdi_version"] + " RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)

  UTILPDF ::oUtil nRowFoot+.25, 4.3 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)

  UTILPDF ::oUtil LINEA 21.85-nMenos,0.5 TO 21.91-nMenos,21.2 WITDH 0.1

  UTILPDF ::oUtil BOX 22-nMenos   ,  0.5 TO 22.5-nMenos ,18.15 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 22-nMenos   ,18.20 TO 22.5-nMenos ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 22.55-nMenos,18.20 TO 23-nMenos   ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 23.05-nMenos,18.20 TO 23.55-nMenos,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 23.6-nMenos ,18.20 TO 24.1-nMenos ,21.20 FILLRGB (201/255),(201/255),(201/255)

  ::CMSAYRECT(22.07-nMenos, 17.5, Transform(::hCFD["cfdi_subtotal"],'9,999,999.99'), ::aFonts[2],11,,,,,22.07-nMenos,17.5,22.60-nMenos,21,2)
  ::CMSAYRECT(22.57-nMenos, 17.5, Transform(::hCFD["cfdi_descuento"],'9,999,999.99'), ::aFonts[2],11,,,,,22.57-nMenos,17.5,23.10-nMenos,21,2)
  ::CMSAYRECT(23.12-nMenos, 17.5, Transform(::hCFD["cfdi_importe_iva"],'99,999,999.99'), ::aFonts[2],11,,,,,23.12-nMenos,17.5,23.65-nMenos,21,2)
  ::CMSAYRECT(23.67-nMenos, 17.5, Transform(::hCFD["cfdi_total"],'99,999,999.99'), ::aFonts[2],11,,,,,23.67-nMenos,17.5,24.2-nMenos,21,2)

  UTILPDF ::oUtil 22.80-nMenos, 1 SAY "MÃ©todo de pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.10-nMenos, 1 SAY "Forma de pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.42-nMenos, 1 SAY "Condiciones pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.75-nMenos, 1 SAY "Tipo de moneda" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 22.80-nMenos, 3.30 SAY ::hCFD["cfdi_metodo_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.10-nMenos, 3.30 SAY ::hCFD["cfdi_forma_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.42-nMenos, 3.30 SAY ::hCFD["cfdi_condicion_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.75-nMenos, 3.30 SAY "MXN" FONT ::aFonts[6] SIZE 7

  UTILPDF ::oUtil  22.35-nMenos, 16.50 SAY "SubTotal->" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil  22.90-nMenos, 16.25 SAY "Descuento" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil  23.40-nMenos, 14.90 SAY "002 <IVA> Tasa 0.16000" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil  23.95-nMenos, 16.50 SAY "T o t a l->" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 22.35-nMenos, 0.7 SAY cLetras FONT ::aFonts[2] SIZE 8

  IF ::oSQLEmpresas:tipo_factura=="OG" .OR. ::oSQLEmpresas:tipo_factura=="OT"
     UTILPDF ::oUtil 23.23-nSellos, 0.7 SAY "Sello Digital CFDI" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 24.65-nSellos, 0.7 SAY "Sello Digital SAT" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 26.25-nSellos, 0.7 SAY "Cadena original del complemento de certificacion digital del sat" FONT ::aFonts[6] SIZE 8

     UTILPDF ::oUtil 28.25-nSellos, 2.0 SAY "CFDI versión " + ::hCFD["cfdi_version"] + " RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[5] SIZE 7 // COLOR RGB (128/255),(128/255),(128/255)
     UTILPDF ::oUtil 28.55-nSellos, 2.0 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
             FONT ::aFonts[5] SIZE 7 // COLOR RGB (128/255),(128/255),(128/255)
  ELSE
     nSellos:= .55
     UTILPDF ::oUtil 24.15-nMenos, 0.7 SAY "Sello Digital SAT" FONT ::aFonts[6] SIZE 6
     nLineaQR:= 24.15-nMenos
     nLineaQR:= nLineaQR + 0.35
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

  cImageQR:= STRTRAN(::cFileQR, "\", "/" )

  // cImageQR:= STRTRAN(Application:cDirectory+"Bitmaps/WithOutSeal.jpg", "\", "/" )

  // UTILPDF ::oUtil nLineaQR,16.25 IMAGE (cImageQR) SIZE 4.5,4.0 PNG

  ::oUtil:SayImage( nLineaQR,16.25,4.5,4.0,(cImageQR),.F.,.T. )

RETURN Nil

*******************************************************************************
// Lineas de Albaran Cliente
*******************************************************************************
METHOD Rows_Detalle() CLASS TPDF_Basico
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
            ::Head_Factura()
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
     ::Head_Factura()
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

*********************************************************************
METHOD Head_ISR() CLASS TPDF_Basico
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
        cTelefono+=  ",  "+AllTrim(::oSQLEmpresas:telefono2)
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
METHOD Foot_ISR CLASS TPDF_Basico
*********************************************************************
  LOCAL nLineaHorz, nLinea, cLetras, cTexto, cSello, nStart, cCadenaQR,nMenos,nSellos
  LOCAL nRowFoot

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

  nRowFoot:= 21.85-nMenos-1.5

  IF ::oSQLFacturas:NOTAS!=NIL
     IF !Empty(::oSQLFacturas:NOTAS)
        ::CMSAYRECT(nRowFoot, 0.80,AllTrim(::oSQLFacturas:NOTAS), ::aFonts[2], 7,,,,,nRowFoot,0.80,nRowFoot+1,21.00,1)
     ENDIF
  ENDIF

  nRowFoot:= 21.85-nMenos-0.35

  UTILPDF ::oUtil nRowFoot, 2.0 SAY "CFDI versión " + ::hCFD["cfdi_version"] + " RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)

  UTILPDF ::oUtil nRowFoot+.25, 4.3 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)

  UTILPDF ::oUtil LINEA 21.85-nMenos,0.5 TO 21.91-nMenos,21.2 WITDH 0.1

  UTILPDF ::oUtil BOX 22-nMenos  ,  0.5 TO 22.5-nMenos ,18.15 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 22-nMenos  ,18.20 TO 22.5-nMenos ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 22.55-nMenos,18.20 TO 23-nMenos   ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 23.05-nMenos,18.20 TO 23.55-nMenos,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 23.6-nMenos ,18.20 TO 24.1-nMenos ,21.20 FILLRGB (201/255),(201/255),(201/255)

  UTILPDF ::oUtil 22.35-nMenos, 0.7 SAY cLetras FONT ::aFonts[2] SIZE 8
  UTILPDF ::oUtil 22.35-nMenos, 16.50 SAY "Sumatoria" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 22.90-nMenos, 14.90 SAY "002 <IVA> Tasa 0.16000" FONT ::aFonts[6] SIZE 8
  IF ::cEsComplemento=="HONORARIOS"
     UTILPDF ::oUtil 22.90-nMenos, 14.90 SAY "001 <isr> Tasa 0.1000" FONT ::aFonts[6] SIZE 8
  ELSEIF ::cEsComplemento=="ISR-OG"
     UTILPDF ::oUtil 23.40-nMenos, 14.90 SAY "001 <isr> Tasa 0.0125" FONT ::aFonts[6] SIZE 8
  ENDIF
  UTILPDF ::oUtil  23.95-nMenos, 16.50 SAY "T o t a l->" FONT ::aFonts[6] SIZE 8

  ::CMSAYRECT(22.07-nMenos, 17.5, Transform(::hCFD["cfdi_subtotal"],'9,999,999.99'), ::aFonts[2],11,,,,,22.07-nMenos,17.5,22.60-nMenos,21,2)
  ::CMSAYRECT(22.57-nMenos, 17.5, Transform(::hCFD["cfdi_importe_iva"],'9,999,999.99'), ::aFonts[2],11,,,,,22.57-nMenos,17.5,23.10-nMenos,21,2)
  ::nISR_Ret:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Impuestos","TotalImpuestosRetenidos" )
  IF !Empty( ::nISR_Ret )
     ::nISR_Ret:= Val( ::nISR_Ret )
  ENDIF
  ::CMSAYRECT(23.12-nMenos, 17.5, Transform(::nISR_Ret,'99,999,999.99'), ::aFonts[2],11,,,,,23.12-nMenos,17.5,23.65-nMenos,21,2)
  ::CMSAYRECT(23.67-nMenos, 17.5, Transform(::hCFD["cfdi_total"],'99,999,999.99'), ::aFonts[2],11,,,,,23.67-nMenos,17.5,24.2-nMenos,21,2)

  UTILPDF ::oUtil 22.80-nMenos, 1 SAY "Método de pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.10-nMenos, 1 SAY "Forma de pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.42-nMenos, 1 SAY "Condiciones pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.75-nMenos, 1 SAY "Tipo de moneda" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 22.80-nMenos, 3.30 SAY ::hCFD["cfdi_metodo_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.10-nMenos, 3.30 SAY ::hCFD["cfdi_forma_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.42-nMenos, 3.30 SAY ::hCFD["cfdi_condicion_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.75-nMenos, 3.30 SAY "MXN" FONT ::aFonts[6] SIZE 7

  IF ::oSQLEmpresas:tipo_factura=="OG" .OR. ::oSQLEmpresas:tipo_factura=="OT"
     UTILPDF ::oUtil 23.23-nSellos, 0.7 SAY "Sello Digital CFDI" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 24.65-nSellos, 0.7 SAY "Sello Digital SAT" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 26.25-nSellos, 0.7 SAY "Cadena original del complemento de certificacion digital del sat" FONT ::aFonts[6] SIZE 8

     UTILPDF ::oUtil 28.25-nSellos, 2.0 SAY "CFDI versión " + ::hCFD["cfdi_version"] + " RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[5] SIZE 7 // COLOR RGB (128/255),(128/255),(128/255)
     UTILPDF ::oUtil 28.55-nSellos, 2.0 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
             FONT ::aFonts[5] SIZE 7 // COLOR RGB (128/255),(128/255),(128/255)
  ELSE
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

  ::DrawQR( cCadenaQR, 26-nMenos,17.00, 28.5-nMenos, 20.5 )

RETURN Nil

//------------------------------------------------------------------------------
METHOD Rows_ISR() CLASS TPDF_Basico
  LOCAL hNode, hIndex, nReglon, nLenDetalle, nn, nLinea, nStart, nWidth, cDescrip
  LOCAL cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio,cID_Importe
  LOCAL cID_ClaveSAT, cID_UnidadSAT,cID_NombreSAT,cSQLQuery,aConceptos,nTotPartidas
  LOCAL hConceptos,hImpuesto,hTraslado,hRetencion,cNombreUnidad,cRetorno,lPijama
  LOCAL aTraslados,aRetencion,xImpuestos,cBase,cNombre,lPrimero,cID_Descto,nLastRow
  LOCAL lPrimeraHoja,nPagina

  lPijama:= .F.
  ::nLinea:= 6.8
  nLinea:= ::nLinea
  hNode:= xml_node( ::hXML,"cfdi:Conceptos")
  IF cfdi_xml_valido( hNode )
     nLenDetalle:= xml_node_children_number(hNode)
     nReglon:= 0
     FOR nn=1 to nLenDetalle
         hIndex:= xml_node_by_index(hNode,nn)
         IF cfdi_xml_valido( hIndex )
            IF !Empty(xml_node_attribute(hIndex,"Descripcion"))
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
         hIndex:= xml_node_by_index(hNode,nn)
         if cfdi_xml_valido( hIndex )
            IF !Empty(xml_node_attribute(hIndex,"Descripcion"))
               IF lPrimeraHoja
                  lPrimeraHoja:= .F.
                  ::nLinea:= 6.8
                  ::Head_Factura()
                  nLinea:= ::nLinea
                  lPijama:= .F.
                  nReglon:= 0
                  ++nPagina
               ENDIF
               IF nReglon >= 34
                  UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                  UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                  ::AddPage() // Nueva Pagina
                  ::Head_Factura()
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

               cID_ClaveSAT:= xml_node_attribute(hIndex,"ClaveProdServ")
               cID_UnidadSAT:= xml_node_attribute(hIndex,"ClaveUnidad")
               cID_Clave:= xml_node_attribute(hIndex,"NoIdentificacion")
               cID_Descrip:= xml_node_attribute(hIndex,"Descripcion")
               cID_Cantidad:= xml_node_attribute(hIndex,"Cantidad")
               cID_Unidad:= xml_node_attribute(hIndex,"Unidad")
               cID_Precio:= xml_node_attribute(hIndex,"ValorUnitario")
               cID_Importe:= xml_node_attribute(hIndex,"Importe")
               cID_Descto:= xml_node_attribute(hIndex,"Descuento")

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
               hImpuesto:= xml_node( hIndex,"cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado")
               aTraslados:= {"","","","",""}
               IF !Empty(xml_node_attribute(hImpuesto,"Base"))
                  aTraslados[1]:= xml_node_attribute(hImpuesto,"Base")
               ENDIF
               IF !Empty(xml_node_attribute(hImpuesto,"Impuesto") )
                  aTraslados[2]:= xml_node_attribute(hImpuesto,"Impuesto")
               ENDIF
               IF !Empty(xml_node_attribute(hImpuesto,"TipoFactor"))
                  aTraslados[3]:= xml_node_attribute(hImpuesto,"TipoFactor")
               ENDIF
               IF !Empty(xml_node_attribute(hImpuesto,"TasaOCuota") )
                  aTraslados[4]:= xml_node_attribute(hImpuesto,"TasaOCuota")
               ENDIF
               IF !Empty(xml_node_attribute(hImpuesto,"Importe"))
                  aTraslados[5]:=xml_node_attribute(hImpuesto,"Importe")
               ENDIF
               // RETENCIONES
               hImpuesto:= xml_node( hIndex,"cfdi:Impuestos/cfdi:Retenciones/cfdi:Retencion")
               aRetencion:= {"","","","",""}

               IF !Empty(xml_node_attribute(hImpuesto,"Base"))
                  aRetencion[1]:= xml_node_attribute(hImpuesto,"Base")
               ENDIF

               IF !Empty(xml_node_attribute(hImpuesto,"Impuesto") )
                  aRetencion[2]:= xml_node_attribute(hImpuesto,"Impuesto")
               ENDIF

               IF !Empty(xml_node_attribute(hImpuesto,"TipoFactor"))
                  aRetencion[3]:= xml_node_attribute(hImpuesto,"TipoFactor")
               ENDIF

               IF !Empty(xml_node_attribute(hImpuesto,"TasaOCuota") )
                  aRetencion[4]:= xml_node_attribute(hImpuesto,"TasaOCuota")
               ENDIF

               IF !Empty(xml_node_attribute(hImpuesto,"Importe"))
                  aRetencion[5]:=xml_node_attribute(hImpuesto,"Importe")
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
                        ::nLinea:= 6.8
                        ::Head_Factura()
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
                     ::Head_Factura()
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
                           ::Head_Factura()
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
                     ::Head_Factura()
                     ::nLinea:= 6.8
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
        ::Head_Factura()
     ENDIF
     IF !Empty( ::hCFD["cfdi_tiporelacion"] )
        nLinea += 0.50
        UTILPDF ::oUtil nLinea, 3.00 SAY "Documentos Relacionados: " FONT ::aFonts[2] SIZE 8
        nLinea += 0.35
        UTILPDF ::oUtil nLinea, 3.50 SAY "Tipo de Relación: " FONT ::aFonts[2] SIZE 7
        UTILPDF ::oUtil nLinea, 7.00 SAY ::hCFD["cfdi_tiporelacion"] FONT ::aFonts[2] SIZE 7
        nLinea += 0.35
        UTILPDF ::oUtil nLinea, 3.50 SAY "UUIDs Relacionados: " FONT ::aFonts[2] SIZE 7
        hNode:= xml_node( ::hXML,"cfdi:CfdiRelacionados")
        IF cfdi_xml_valido( hNode )
           nLenDetalle:= xml_node_children_number(hNode)
           FOR nn=1 to nLenDetalle
               hIndex:= xml_node_by_index(hNode,nn)
               if cfdi_xml_valido( hIndex )
                  cID_Clave:= xml_node_attribute(hIndex,"UUID")
                  UTILPDF ::oUtil nLinea, 7.00 SAY cID_Clave FONT ::aFonts[2] SIZE 7
                  nLinea += 0.25
               ENDIF
           NEXT
        ENDIF
     ENDIF
     nLinea += 0.25
  ENDIF
RETURN NIL

*******************************************************************************
/* Reseteamos valores */
*******************************************************************************
METHOD ReseteaLinea() CLASS TPDF_Basico
   ::nLinea:= 10.5 // Comenzamos de nuevo lineas de factura
Return Nil

*******************************************************************************
/* Validamos si el XML existe en disco */
*******************************************************************************
METHOD XmlExists() CLASS TPDF_Basico
  LOCAL hH,pRoot

  hH:= 0

  IF !hb_FileExists( ::cFileXML )
     RETURN .F.
  ENDIF

  ::hXML:= cfdi_xml_cargar( hH, ::cFileXML )
  if ! cfdi_xml_valido( ::hXML )
     AvisoGrande( "ERROR! No es posible abrir el archivo XML" + CRLF + ::cFileXML )
     RETURN .F.
  ENDIF
  if ! cfdi_xml_valido( ::hXML )
     AvisoGrande( "ERROR! No es posible abrir el archivo XML" + CRLF + ::cFileXML )
     RETURN .F.
  ENDIF
  pRoot := mxmlLoadString( NIL, hb_MemoRead( ::cFileXML ),  @type_cb() )

  ::hHash := XMLtoHash( pRoot )

  ::InitHASH()

RETURN .T.

*******************************************************************************
METHOD InitHASH() CLASS TPDF_Basico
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
  ::hCFD["cfdi_propina"]:= 0

  ::hCFD["cfdi_periocidad"]:= ""
  ::hCFD["cfdi_meses"]:= ""
  ::hCFD["cfdi_año"]:= ""
  ::hCFD["cfdi_rfcpac"]:= ""

  RETURN NIL

*******************************************************************************
/* Cargamos el HASH con los datos del XML */
*******************************************************************************
METHOD LoadXmlData() CLASS TPDF_Basico
  LOCAL xVarAuxiliar,aFormaPago,aMetodoPago,nn,nLenPagos,aRegimen,aUsoCFD,aRelacion
  LOCAL nLenRelacion,cSQLQuery,aPeriocidad,aMeses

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

  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "Version" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_version"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "SubTotal" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_subtotal"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Importe" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_importe_iva"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "Descuento" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_descuento"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "Total" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_total"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "Fecha" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_fecha"]:= xVarAuxiliar
  ENDIF

  nLenPagos:= Len(aFormaPago)
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "FormaPago" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_forma_pago"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aFormaPago[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_forma_pago"]:= aFormaPago[nn,1]+ " " + aFormaPago[nn,2]
         ENDIF
     NEXT nn
  ENDIF

  nLenPagos:= Len(aMetodoPago)
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "MetodoPago" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_metodo_pago"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF Left(aMetodoPago[nn],3)==xVarAuxiliar
            ::hCFD["cfdi_metodo_pago"]:= aMetodoPago[nn]
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "CondicionesDePago" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_condicion_pago"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "NumCtaPago" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_cuenta_pago"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "LugarExpedicion" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_lugar_exp"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "Folio" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_folio_factura"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante", "TipoDeComprobante" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_comprobante"]:= xVarAuxiliar
  ENDIF

  nLenRelacion:= Len(aRelacion)
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:CfdiRelacionados", "TipoRelacion" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_tiporelacion"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenRelacion
         IF Left(aRelacion[nn],2)==xVarAuxiliar
            ::hCFD["cfdi_tiporelacion"]:= aRelacion[nn]
         ENDIF
     NEXT nn
  ENDIF

  nLenPagos:= Len(aRegimen)
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Emisor", "RegimenFiscal" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_regimen"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aRegimen[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_regimen"]:= aRegimen[nn,1]+" "+hb_utf8tostr( aRegimen[nn,2] )
         ENDIF
     NEXT nn
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Emisor", "Nombre" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_nombre_empresa"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Emisor", "Rfc" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_rfc_empresa"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Receptor", "Nombre" )
  IF !Empty( xVarAuxiliar )
     xVarAuxiliar:= hb_strToUTF8(xVarAuxiliar)
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(xVarAuxiliar,"&amp;",'&',)
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&quot;",'"' )
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&lt;",'<' )
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&gt;",'>' )
     ::hCFD["cfdi_nombre_cliente"]:= StrTran(::hCFD["cfdi_nombre_cliente"],"&apos;","'" )
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Receptor", "Rfc" )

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
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Receptor", "UsoCFDI" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_uso_cliente"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aUsoCFD[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_uso_cliente"]:= aUsoCFD[nn,1]+" "+aUsoCFD[nn,2]
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Receptor", "DomicilioFiscalReceptor" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_codpos_cliente"]:= xVarAuxiliar
  ENDIF
  nLenPagos:= Len(aRegimen)
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Receptor", "RegimenFiscalReceptor" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_regimen_cliente"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aRegimen[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_regimen_cliente"]:= aRegimen[nn,1]+" "+aRegimen[nn,2]
         ENDIF
     NEXT nn
  ENDIF

  nLenPagos:= Len(aPeriocidad)
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Periodicidad" )
  IF !Empty( xVarAuxiliar )
     FOR nn:= 1 TO nLenPagos
         IF Left(aPeriocidad[nn],2)==xVarAuxiliar
            ::hCFD["cfdi_periocidad"]:= Left(aPeriocidad[nn],2)+ " " + ;
                                        SubStr( aPeriocidad[nn],4 )
         ENDIF
     NEXT nn
  ENDIF

  nLenPagos:= Len(aMeses)
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Meses" )
  IF !Empty( xVarAuxiliar )
     FOR nn:= 1 TO nLenPagos
         IF Left(aMeses[nn],2)==xVarAuxiliar
            ::hCFD["cfdi_meses"]:= Left(aMeses[nn],2)+ " " + ;
                                        SubStr( aMeses[nn],4 )
         ENDIF
     NEXT nn
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:InformacionGlobal", "Año" )
  IF !Empty(xVarAuxiliar)
     ::hCFD["cfdi_año"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante","NoCertificado" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_certi_cfd"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","UUID" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_uuid"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","FechaTimbrado" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_fecha_timbre"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","NoCertificadoSAT" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_certi_sat"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloCFD" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_sello_sat"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","SelloSAT" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_sello_cfd"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Importe" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_iva_retenido"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","Importe" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_isr_retenido"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","impuesto" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_impuesto_iva"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Impuestos/cfdi:Traslados/cfdi:Traslado","TipoFactor" )
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_factor_iva"]:= xVarAuxiliar
  ENDIF
  ::hCFD["cfdi_cadena"]:= cfdi_cadena_original_sat( ::hXML )

  ::hCFD["cfdi_rfcpac"]:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/tfd:TimbreFiscalDigital","RfcProvCertif" )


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
FUNCTION type_cb( node ) ;  RETURN MXML_OPAQUE
