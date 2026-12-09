/*
 * Proyecto: CFDI
 * Fichero: ModImprime.prg
 * Descripción:
 * Autor:
 * Fecha: 09/06/2015
 */

#include "hbmxml.ch"
#include "hbclass.ch"
#include "harupdf.ch"
#include "tutilpdf.ch"
#include "Xailer.ch"

/*********************************************************************
GENERA PDF
*********************************************************************/
CLASS TFacturaPDF FROM TImprimePDF

    DATA nEndBody INIT 23   // Limite donde tiene que llegar las lineas de la factura
    DATA cFilePDF,cFileXML,cFileQR,cFileBMP,cPathPDF,lExisteXML,cNotasObs,cFolioTicket
    DATA hCFD,hXML,hRaiz,cFolioFactura,cNombreComercial,lCancelada,cEsComplemento
    DATA oSQLEmpresas,oSQLFacturas,oSQLDetalle,nCFDI_Propina,hHash,nISR_Ret,nIVA_Ret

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
    METHOD Rows_Factura()
    METHOD Rows_Detalle()

    METHOD Head_Arrendamiento()
    METHOD Rows_Arrendamiento()
    METHOD Foot_Arrendamiento()

    METHOD Rows_ComplePagos()
    METHOD Foot_ComplePagos()

ENDCLASS

*********************************************************************
METHOD New(cFileXML,cPathPDF,nTotPropina) CLASS TFacturaPDF
  LOCAL cPath,cName,cExt,cDrive,cSQLQuery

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
  ::oSQLEmpresas:Open()
  ::cNombreComercial:= ::oSQLEmpresas:NOMBRE_COMERCIAL

  ::super:New( ::cFilePDF )

RETURN Self

*********************************************************************
METHOD ImprimeFactura() CLASS TFacturaPDF
*********************************************************************

  ::lExisteXML:= ::XmlExists()

  HB_CDPSELECT( "UTF8EX" )
  IF ::lExisteXML
     ::LoadXmlData()
  ELSE
     ::LoadSQLData()
  ENDIF
  IF ::cEsComplemento=="BUDGET"
     ::Head_Arrendamiento()
  ELSE
     ::Head_Factura()
  ENDIF
  ::Body_Factura()
  IF ::cEsComplemento=="NO"
     ::Foot_Factura()
  ELSEIF ::cEsComplemento=="BUDGET"
     ::Foot_Arrendamiento()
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

  IF ::cEsComplemento=="NO"
     IF ::lExisteXML
        ::Rows_Factura()
     ELSE
        ::Rows_Detalle()
     ENDIF
  ELSEIF ::cEsComplemento=="BUDGET"
     ::Rows_Arrendamiento()
  ELSE
     IF ::lExisteXML
        ::Rows_ComplePagos()
     ENDIF
  ENDIF

RETURN Nil

*******************************************************************************
// Lineas de Albaran Cliente
*******************************************************************************
METHOD Rows_Factura() CLASS TFacturaPDF
  LOCAL hNode, hIndex, nReglon, nLenDetalle, nn, nLinea, nStart, nWidth, cDescrip
  LOCAL cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio,cID_Importe
  LOCAL cID_ClaveSAT, cID_UnidadSAT,cID_NombreSAT,cSQLQuery,aConceptos
  LOCAL hConceptos,hImpuesto,hTraslado,hRetencion,cNombreUnidad,cRetorno,lPijama
  LOCAL aTraslados,aRetencion,xImpuestos,cBase,cNombre,lPrimero,cID_Descto

  lPijama:= .F.
  ::nLinea:= 6.8
  nLinea:= ::nLinea
  hNode:= xml_node( ::hXML,"cfdi:Conceptos")
  IF hb_isPointer( hNode )
     nLenDetalle:= xml_node_children_number(hNode)
     nReglon:= 0
     FOR nn=1 to nLenDetalle
         hIndex:= xml_node_by_index(hNode,nn)
         if hb_isPointer(hIndex)
            IF !Empty(xml_node_attribute(hIndex,"Descripcion"))
               ++nReglon
               IF nReglon > 53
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
               UTILPDF ::oUtil nLinea, 0.60 SAY cID_ClaveSAT FONT ::aFonts[2] SIZE 6
               UTILPDF ::oUtil nLinea, 1.75 SAY cID_Clave FONT ::aFonts[2] SIZE 6
               IF ::hCFD["cfdi_rfc_empresa"]=="ZEFA550613D51" .OR. ;
                  ::hCFD["cfdi_rfc_empresa"]=="ZEQK7811074PA" .OR. ;
                  ::hCFD["cfdi_rfc_empresa"]=="QURR600110TN6"
                  UTILPDF ::oUtil nLinea, 3.40 SAY cID_UnidadSAT FONT ::aFonts[2] SIZE 7
               ELSE
                  UTILPDF ::oUtil nLinea, 3.75 SAY cID_UnidadSAT FONT ::aFonts[2] SIZE 7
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
                  IF nReglon > 53
                     UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                     UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                     ::AddPage() // Nueva Pagina
                     ::nLinea:= 6.8
                     ::Head_Factura()
                     nLinea:= ::nLinea
                     nReglon:= 0
                     lPijama:= .F.
                  ENDIF
               ELSE
                  UTILPDF ::oUtil nLinea, 5.0 SAY Left(cID_Descrip,35) FONT ::aFonts[2] SIZE 7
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
               IF ::hCFD["cfdi_rfc_cliente"]!="XAXX010101000"
                  UTILPDF ::oUtil nLinea, 5.00 SAY AllTrim(cID_NombreSAT) FONT ::aFonts[2] SIZE 7
               ENDIF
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
               IF ::cFolioTicket!=NIL
                  IF !Empty(::cFolioTicket)
                     nLinea += 0.25
                     UTILPDF ::oUtil nLinea, 5.00 SAY "Folio de Venta: "+AllTrim(::cFolioTicket) FONT ::aFonts[2] SIZE 7
                  ENDIF
               ENDIF
               nLinea += 0.4
               ::nLinea:= nLinea
               ++nReglon
               IF nReglon > 53
                  UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
                  UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
                  ::AddPage() // Nueva Pagina
                  ::Head_Factura()
                  ::nLinea:= 6.8
                  nLinea:= ::nLinea
                  nReglon:= 0
                  lPijama:= .F.
               ENDIF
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
        IF hb_isPointer( hNode )
           nLenDetalle:= xml_node_children_number(hNode)
           FOR nn=1 to nLenDetalle
               hIndex:= xml_node_by_index(hNode,nn)
               if hb_isPointer(hIndex)
                  cID_Clave:= xml_node_attribute(hIndex,"UUID")
                  UTILPDF ::oUtil nLinea, 7.00 SAY cID_Clave FONT ::aFonts[2] SIZE 7
                  nLinea += 0.25
               ENDIF
           NEXT
        ENDIF
     ENDIF
     nLinea += 0.25
     IF ::hCFD["cfdi_rfc_empresa"]=="MOLG630220BI9"
        UTILPDF ::oUtil nLinea,  1.00 SAY "Favor de realizar su pago poniendo como referencia su Número de Cliente" ;
                FONT ::aFonts[2] SIZE 7 COLOR RGB 86/255,86/255,86/255
        UTILPDF ::oUtil nLinea+0.25, 1.00 SAY "B A N C O M E R:" FONT ::aFonts[2] SIZE 7 COLOR RGB 86/255,86/255,86/255
        UTILPDF ::oUtil nLinea+0.25, 3.50 SAY "NOMBRE" FONT ::aFonts[2] SIZE 7 COLOR RGB 86/255,86/255,86/255
        UTILPDF ::oUtil nLinea+0.50, 3.50 SAY "CUENTA:" FONT ::aFonts[2] SIZE 7 COLOR RGB 86/255,86/255,86/255
        UTILPDF ::oUtil nLinea+0.75, 3.50 SAY "CLABE.:" FONT ::aFonts[2] SIZE 7 COLOR RGB 86/255,86/255,86/255

        UTILPDF ::oUtil nLinea+0.25, 4.50 SAY "GUTEMBER MORENO LAZARO" FONT ::aFonts[2] SIZE 8 COLOR RGB 50/255,50/255,50/255
        UTILPDF ::oUtil nLinea+0.50, 4.50 SAY "0108217351" FONT ::aFonts[2] SIZE 8 COLOR RGB 50/255,50/255,50/255
        UTILPDF ::oUtil nLinea+0.75, 4.50 SAY "012100001082173512" FONT ::aFonts[2] SIZE 8 COLOR RGB 50/255,50/255,50/255
     ENDIF
  ENDIF
RETURN NIL

*********************************************************************
METHOD Head_Factura() CLASS TFacturaPDF
*********************************************************************
  LOCAL cDomEmpresa,cTelefono,cColEmpresa,cMunEmpresa,cEdoEmpresa,cNombre
  LOCAL cMunCliente,cEdoCliente,cDomCliente,cColCliente,cSQLQuery,cFileBMP

  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AllTrim(AppData:oMySQLMain:QueryValue( cSQLQuery ))

  cDomEmpresa:= ""
  cColEmpresa:=""
  cMunCliente:=""
  cEdoCliente:=""
  cDomCliente:=""
  cColCliente:=""
  cEdoEmpresa:=""
  IF ::cNotasObs!=NIL
     IF !Empty(::cNotasObs)
        cDomCliente:= AllTrim(::cNotasObs)
     ENDIF
  ELSE
     cDomCliente:= ::hCFD["cfdi_nombre_cliente"]
     IF cDomCliente==NIL
        cDomCliente:= ""
     ENDIF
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

  UTILPDF ::oUtil 1.70,15.00 SAY "Folio No." FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 1.70, 16.50 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[2] SIZE 9 COLOR RGB (150/255),(0/255),(0/255)

  UTILPDF ::oUtil 1.45,3.8 SAY ::cNombreComercial FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 1.73,3.8 SAY ::hCFD["cfdi_nombre_empresa"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.00,3.8 SAY "RFC EMISOR:" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.00,5.8 SAY ::hCFD["cfdi_rfc_empresa"] FONT ::aFonts[6] SIZE 8

  UTILPDF ::oUtil 3.7,3.0 SAY "Régimen fiscal" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.7,4.80 SAY ::hCFD["cfdi_regimen"] FONT ::aFonts[6] SIZE 7
  IF ::oSQLEmpresas:FieldExist("domicilio")
     UTILPDF ::oUtil 2.40,5.5 SAY AllTrim(::oSQLEmpresas:domicilio) FONT ::aFonts[5] SIZE 7
  ELSE
     UTILPDF ::oUtil 2.40,5.5 SAY AllTrim(::oSQLEmpresas:calle) FONT ::aFonts[5] SIZE 7
  ENDIF
  UTILPDF ::oUtil 2.70,5.5 SAY AllTrim(::oSQLEmpresas:colonia)+ " CP: "+::oSQLEmpresas:codpos  FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.00,5.5 SAY AllTrim(::oSQLEmpresas:municipio)+ " " +AllTrim(::oSQLEmpresas:estado) FONT ::aFonts[5] SIZE 7
  cTelefono:= ""
  IF !Empty(::oSQLEmpresas:email)
     IF ::oSQLEmpresas:email!=NIL
        cTelefono:= AllTrim(::oSQLEmpresas:email)
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono1)
     IF ::oSQLEmpresas:telefono1!=NIL
        cTelefono+=  " Tels: "+AllTrim(::oSQLEmpresas:telefono1)
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono2)
     IF ::oSQLEmpresas:telefono2!=NIL
        cTelefono+=  ",  "+AllTrim(::oSQLEmpresas:telefono2)
     ENDIF
  ENDIF
  UTILPDF ::oUtil 3.30,5.5 SAY cTelefono FONT ::aFonts[5] SIZE 8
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
  UTILPDF ::oUtil 5.30,14.60 SAY "Certificación" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 5.65,14.60 SAY "Uso de CFDI" FONT ::aFonts[5] SIZE 7

  IF ::oSQLFacturas:FieldExist("ID_VENDEDOR")
     UTILPDF ::oUtil 5.65,0.90 SAY "Vendedor" FONT ::aFonts[6] SIZE 7
     cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados WHERE "+;
                 "id_empleado='"+AllTrim(::oSQLFacturas:ID_VENDEDOR)+"'"
     cNombre:= AppData:oMySQLMain:QueryValue(cSQLQuery)
     IF cNombre!=NIL .and. !Empty(cNombre)
        UTILPDF ::oUtil 5.65,2.25 SAY cNombre FONT ::aFonts[6] SIZE 7
     ENDIF
  ENDIF
  IF ::oSQLFacturas:DIAS_CREDITO!=NIL
     IF ::oSQLFacturas:DIAS_CREDITO>0
        UTILPDF ::oUtil 5.65,8.00 SAY "Días crédito: "+AllTrim(Str(::oSQLFacturas:DIAS_CREDITO))+ ;
                                      " Días. Vencimiento:"+;
                                      DToC(::oSQLFacturas:FECHA_FACTURA+::oSQLFacturas:DIAS_CREDITO) ;
                                      FONT ::aFonts[6] SIZE 7
     ENDIF
  ENDIF
  ::CMSAYRECT(4.35, 0.8, cDomCliente, ::aFonts[5], 7,,,,,4.35,0.80,5.45,14.00,1)

  UTILPDF ::oUtil 4.12, 3.0 SAY ::hCFD["cfdi_rfc_cliente"] FONT ::aFonts[6] SIZE 9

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

  IF ::hCFD["cfdi_rfc_empresa"]=="ZEFA550613D51" .OR. ;
     ::hCFD["cfdi_rfc_empresa"]=="ZEQK7811074PA"  .OR. ;
     ::hCFD["cfdi_rfc_empresa"]=="QURR600110TN6"
     UTILPDF ::oUtil 6.05, 3.25 SAY "Clave" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil  6.3, 3.25 SAY "Unidad" FONT ::aFonts[6] SIZE 6
  ELSE
     UTILPDF ::oUtil 6.05, 3.75 SAY "Clave" FONT ::aFonts[6] SIZE 6
     UTILPDF ::oUtil  6.3, 3.75 SAY "Unidad" FONT ::aFonts[6] SIZE 6
  ENDIF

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

*******************************************************************************
// Lineas de Albaran Cliente
*******************************************************************************
METHOD Rows_Arrendamiento() CLASS TFacturaPDF
  LOCAL hNode, hIndex, nReglon, nLenDetalle, nn, nLinea, nStart, nWidth, cDescrip
  LOCAL cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio,cID_Importe,nTop
  LOCAL cID_ClaveSAT, cID_UnidadSAT,cID_NombreSAT,cSQLQuery,aConceptos,cImpuesto
  LOCAL hConceptos,hImpuesto,hTraslado,hRetencion,cNombreUnidad,cRetorno,lPijama
  LOCAL aTraslados,aRetencion,xImpuestos,cBase,cNombre,lPrimero,cID_Descto,nRet,nCol

  xImpuestos:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Impuestos","TotalImpuestosTrasladados" )
  IF !Empty(xImpuestos)
     aTraslados:= {}
     aRetencion:= {}
     for each hConceptos in ::hHash["cfdi:Comprobante"][1]["cfdi:Conceptos"][1]["cfdi:Concepto"][1]["cfdi:Impuestos"][1]
         do case
             case hConceptos:__enumKey == "cfdi:Traslados"
                 hTraslado:= hConceptos[1]["cfdi:Traslado"]
                 for each hImpuesto in hTraslado
                     AAdd( aTraslados, { hImpuesto["Base"],;
                                         hImpuesto["Impuesto"], ;
                                         hImpuesto["TipoFactor"], ;
                                         hImpuesto["TasaOCuota"], ;
                                         hImpuesto["Importe"] } )
                 next
             case hConceptos:__enumKey == "cfdi:Retenciones"
                 hRetencion:= hConceptos[1]["cfdi:Retencion"]
                 for each hImpuesto in hRetencion
                     AAdd( aRetencion, { hImpuesto["Base"],;
                                         hImpuesto["Impuesto"], ;
                                         hImpuesto["TipoFactor"], ;
                                         hImpuesto["TasaOCuota"], ;
                                         hImpuesto["Importe"] } )
                 next
         end case
     next
  ENDIF
  lPijama:= .F.
  ::nLinea:= 6.8
  nLinea:= ::nLinea

  hNode:= xml_node( ::hXML,"cfdi:Conceptos")
  IF hb_isPointer( hNode )
     nLenDetalle:= xml_node_children_number(hNode)
     nReglon:= 0
     FOR nn=1 to nLenDetalle
         hIndex:= xml_node_by_index(hNode,nn)
         if hb_isPointer(hIndex)
            IF !Empty(xml_node_attribute(hIndex,"Descripcion"))
               ++nReglon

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
               cSQLQuery:= "SELECT nombre_producto FROM cat_productos_sat WHERE "+;
                           "id_producto='" + cID_ClaveSAT + "'"
               cID_NombreSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)

               UTILPDF ::oUtil nLinea, 0.60 SAY cID_ClaveSAT FONT ::aFonts[2] SIZE 6
               UTILPDF ::oUtil nLinea, 1.75 SAY cID_Clave FONT ::aFonts[2] SIZE 6
               UTILPDF ::oUtil nLinea, 3.30 SAY cID_UnidadSAT FONT ::aFonts[2] SIZE 7

               IF !Empty(aTraslados[1,1])
                  aTraslados[1,1]:= Val(aTraslados[1,1])
               ENDIF

               ::CMSAYRECT(nLinea-0.2, 11.70, Transform(cID_Cantidad,'9999'), ;
                                    ::aFonts[2], 7,,,,,nLinea-0.2,11.70,nLinea-0.2,12.5,2)

               ::CMSAYRECT(nLinea-0.2, 12.5, Transform(cID_Precio,'999,999.99'), ;
                                 ::aFonts[2], 7,,,,,nLinea-0.2,12.5,nLinea-0.2,14.25,2)

               ::CMSAYRECT(nLinea-0.2, 14.50, AllTrim(Transform(cID_Importe,'999,999.99')), ;
                                 ::aFonts[2], 7,,,,,nLinea-0.2,14.50,nLinea-0.2,16.00,2)

               IF !Empty(aTraslados[1,5])
                  aTraslados[1,5]:= Val(aTraslados[1,5])
                  ::CMSAYRECT(nLinea-0.2, 16.50, Transform(aTraslados[1,5],'99,999.99'), ;
                                ::aFonts[2], 7,,,,,nLinea-0.2,16.50,nLinea-0.2,18.00,2)
               ENDIF
               IF !Empty(aTraslados[1,5]) .AND. !Empty(aTraslados[1,1])
                  ::CMSAYRECT(nLinea-0.2, 17.60, Transform(aTraslados[1,5]+aTraslados[1,1],'999,999.99'), ;
                                ::aFonts[2], 7,,,,,nLinea-0.2,17.60,nLinea-0.2,19.70,2)
               ENDIF
               UTILPDF ::oUtil nLinea, 4.50 SAY Left(cID_Descrip,35) FONT ::aFonts[2] SIZE 7
               nLinea += 0.25
               UTILPDF ::oUtil nLinea, 3.30 SAY cNombreUnidad FONT ::aFonts[2] SIZE 7
               nLinea += 0.25
               UTILPDF ::oUtil nLinea, 3.30 SAY Alltrim(cID_NombreSAT) FONT ::aFonts[2] SIZE 7
               nLinea += 0.25
               ::nLinea:= nLinea
            ENDIF
         ENDIF
     NEXT
     nTop:= nLinea
     UTILPDF ::oUtil LINEA nLinea,1.5 TO nLinea,19.00 WITDH 0.35 COLOR (65/255),(65/255),(65/255)
     UTILPDF ::oUtil nLinea+0.25, 2.25 SAY "Traslados" FONT ::aFonts[2] SIZE 7
     UTILPDF ::oUtil nLinea+0.25, 11 SAY "Retenciones" FONT ::aFonts[2] SIZE 7
     nLinea += 0.35
     UTILPDF ::oUtil LINEA nLinea,1.5 TO nLinea,19.00 WITDH 0.35 COLOR (65/255),(65/255),(65/255)
     IF Len( aTraslados ) > 0
        nCol:= 2.25
        FOR nn:= 1 TO Len( aTraslados[1] )
            DO CASE
               CASE nn==1;cImpuesto:= "Base"
               CASE nn==2;cImpuesto:= "Impuesto"
               CASE nn==3;cImpuesto:= "TipoFactor"
               CASE nn==4;cImpuesto:= "TasaOCuota"
               CASE nn==5;cImpuesto:= "Importe"
               nCol+= 0.30
            END CASE
            UTILPDF ::oUtil nLinea+0.25, nCol SAY cImpuesto FONT ::aFonts[6] SIZE 6
            nCol+= 1.5
        NEXT
     ENDIF
     IF Len( aRetencion ) > 0
        nCol:= 11
        FOR nn:= 1 TO Len( aRetencion[1] )
            DO CASE
               CASE nn==1;cImpuesto:= "Base"
               CASE nn==2;cImpuesto:= "Impuesto"
               CASE nn==3;cImpuesto:= "TipoFactor"
               CASE nn==4;cImpuesto:= "TasaOCuota"
               CASE nn==5;cImpuesto:= "Importe"
               nCol+= 0.30
            END CASE
            UTILPDF ::oUtil nLinea+0.25, nCol SAY cImpuesto FONT ::aFonts[6] SIZE 6
            nCol+= 1.5
        NEXT
     ENDIF
     nLinea += 0.35
     UTILPDF ::oUtil LINEA nLinea,1.5 TO nLinea,19.00 WITDH 0.35 COLOR (65/255),(65/255),(65/255)
     nLinea += 0.05
     ::nISR_Ret:= 0
     ::nIVA_Ret:= 0
     IF Len( aTraslados ) > 0
        ::CMSAYRECT(nLinea+0.05, 1.00, Transform(aTraslados[1,1],'999,999.99'), ;
                    ::aFonts[2], 6,,,,,nLinea+0.05,1.00,nLinea-0.2,3.00,2)

        UTILPDF ::oUtil nLinea+0.25, 4.0 SAY aTraslados[1,2] FONT ::aFonts[6] SIZE 6

        UTILPDF ::oUtil nLinea+0.25, 5.5 SAY aTraslados[1,3] FONT ::aFonts[6] SIZE 6

        ::CMSAYRECT(nLinea+0.05, 6.50, Transform(aTraslados[1,4],'9.9999'), ;
                    ::aFonts[2], 6,,,,,nLinea+0.05,6.50,nLinea-0.2,8.00,2)

        ::CMSAYRECT(nLinea+0.05, 8.00, Transform(aTraslados[1,5],'999,999.99'), ;
                    ::aFonts[2], 6,,,,,nLinea+0.05,8.00,nLinea-0.2,9.50,2)
     ENDIF

     IF Len( aRetencion ) > 0
        FOR nn:= 1 TO Len(aRetencion)
            IF aRetencion[nn,2]=="001"
               ::nISR_Ret:= Val(aRetencion[nn,5])
            ELSEIF aRetencion[nn,2]=="002"
               ::nIVA_Ret:= Val(aRetencion[nn,5])
            ENDIF
           ::CMSAYRECT(nLinea+0.05, 10.00, Transform(Val(aRetencion[nn,1]),'999,999.99'), ;
                       ::aFonts[2], 6,,,,,nLinea+0.05,10.00,nLinea-0.2,12.00,2)

           UTILPDF ::oUtil nLinea+0.25, 12.75 SAY aRetencion[nn,2] FONT ::aFonts[6] SIZE 6

           UTILPDF ::oUtil nLinea+0.25, 14.25 SAY aRetencion[nn,3] FONT ::aFonts[6] SIZE 6

           ::CMSAYRECT(nLinea+0.05, 15.50, Transform(aRetencion[nn,4],'9.9999'), ;
                       ::aFonts[2], 6,,,,,nLinea+0.05,15.50,nLinea-0.2,16.45,2)

           ::CMSAYRECT(nLinea+0.05, 16.50, Transform(Val(aRetencion[nn,5]),'999,999.99'), ;
                       ::aFonts[2], 6,,,,,nLinea+0.05,16.50,nLinea-0.2,18.00,2)
           nLinea += 0.40
        NEXT
        UTILPDF ::oUtil LINEA nLinea,1.5 TO nLinea,19.00 WITDH 0.35 COLOR (65/255),(65/255),(65/255)
     ENDIF
     UTILPDF ::oUtil LINEA nTop,10.5 TO nLinea,10.50 WITDH 0.35 COLOR (65/255),(65/255),(65/255)

  ENDIF
RETURN NIL

*********************************************************************
METHOD Head_Arrendamiento() CLASS TFacturaPDF
*********************************************************************
  LOCAL cDomEmpresa, cTelefono, cColEmpresa, cMunEmpresa, cEdoEmpresa
  LOCAL cMunCliente, cEdoCliente,cDomCliente, cColCliente,cSQLQuery,cFileBMP

  cSQLQuery:= "SELECT path_logo FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cFileBMP:= AllTrim(AppData:oMySQLMain:QueryValue( cSQLQuery ))

  cDomEmpresa:= ""
  cColEmpresa:=""
  cMunCliente:=""
  cEdoCliente:=""
  cDomCliente:=""
  cColCliente:=""

  cEdoEmpresa:=""

  cDomCliente:= ::hCFD["cfdi_nombre_cliente"]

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
  cFileBMP:= STRTRAN( cFileBMP, "\", "/" )

  IF Hb_FileExists( cFileBMP )
     UTILPDF ::oUtil 1,1 IMAGE (cFileBMP) SIZE 2.5,2.5 JPG
  ELSE
     UTILPDF ::oUtil 1,1 IMAGE "./Bitmaps/"+AllTrim(cFileBMP)+".jpg" SIZE 4,3 JPG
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

  UTILPDF ::oUtil 1.70, 16.50 SAY ::hCFD["cfdi_folio_factura"] FONT ::aFonts[2] SIZE 9 COLOR RGB (150/255),(0/255),(0/255)

  UTILPDF ::oUtil 1.45,3.8 SAY ::cNombreComercial FONT ::aFonts[6] SIZE 9
  UTILPDF ::oUtil 1.73,3.8 SAY ::hCFD["cfdi_nombre_empresa"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.00,3.8 SAY "RFC EMISOR:" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 2.00,5.8 SAY ::hCFD["cfdi_rfc_empresa"] FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 3.7,3.0 SAY "Régimen fiscal" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.7,4.80 SAY ::hCFD["cfdi_regimen"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 2.40,5.5 SAY AllTrim(::oSQLEmpresas:domicilio) FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 2.70,5.5 SAY AllTrim(::oSQLEmpresas:colonia)+ " CP: "+::oSQLEmpresas:codpos  FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.00,5.5 SAY AllTrim(::oSQLEmpresas:municipio)+ " " +AllTrim(::oSQLEmpresas:estado) FONT ::aFonts[5] SIZE 7
  cTelefono:= ""
  IF !Empty(::oSQLEmpresas:email)
     IF ::oSQLEmpresas:email!=NIL
        cTelefono:= AllTrim(::oSQLEmpresas:email)
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono1)
     IF ::oSQLEmpresas:telefono1!=NIL
        cTelefono+=  " Tels: "+AllTrim(::oSQLEmpresas:telefono1)
     ENDIF
  ENDIF
  IF !Empty(::oSQLEmpresas:telefono2)
     IF ::oSQLEmpresas:telefono2!=NIL
        cTelefono+=  ",  "+AllTrim(::oSQLEmpresas:telefono2)
     ENDIF
  ENDIF
  UTILPDF ::oUtil 3.30,5.5 SAY cTelefono FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 1.32,16.7 SAY "Factura No." FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 2.10,14.7 SAY "Comprobante Fiscal Digital a Través de Internet" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 2.9,14.7 SAY "Serie del Certificado del Sello Digital del SAT" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 3.7,14.7 SAY "Serie del Certificado del Sello Digital del Emisor" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.50,15.3 SAY "Fecha,Hora de Emisión y Certificación" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 4.12,0.8 SAY "Facturado a: " FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 4.95,14.60 SAY "Emisión" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 5.30,14.60 SAY "Certificación" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 5.65,14.60 SAY "Uso de CFDI" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 4.45, 0.8 SAY cDomCliente FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 5.50,1.00 SAY "CFDI versión 4.0    RFC del PAC: LSO1306189R5" FONT ::aFonts[5] SIZE 6
  UTILPDF ::oUtil 5.72,3.15 SAY "http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" FONT ::aFonts[5] SIZE 6


  UTILPDF ::oUtil 4.12, 3.0 SAY ::hCFD["cfdi_rfc_cliente"] FONT ::aFonts[5] SIZE 7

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
  UTILPDF ::oUtil 6.05, 3.25 SAY "Clave" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil  6.3, 3.25 SAY "Unidad" FONT ::aFonts[6] SIZE 6
  UTILPDF ::oUtil 6.2, 4.50 SAY "Descripción del Concepto" FONT ::aFonts[6] SIZE 7

  UTILPDF ::oUtil 6.2, 11.50 SAY "Cantidad" FONT ::aFonts[6] SIZE 7

  UTILPDF ::oUtil 6.05, 13.30 SAY "Valor" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.3, 13.30 SAY "Unitario" FONT ::aFonts[6] SIZE 7

  UTILPDF ::oUtil 6.2, 15.00 SAY "SubTotal" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.2, 16.60 SAY "Importe IVA" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 6.2, 18.70 SAY "T o t a l" FONT ::aFonts[6] SIZE 7

RETURN NIL

*********************************************************************
METHOD Foot_Arrendamiento CLASS TFacturaPDF
*********************************************************************
  LOCAL nLineaHorz, nLinea, cLetras, cTexto, cSello, nStart, cCadenaQR,nMenos,nSellos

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
  nMenos:= 10
  nSellos:= 9
  cLetras:= Num2Letras( ::hCFD["cfdi_total"] )

  UTILPDF ::oUtil 21.00-nMenos, 2.0 SAY "CFDI versión 4.0  RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)
  UTILPDF ::oUtil 21.80-nMenos, 4.3 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)

  UTILPDF ::oUtil LINEA 21.85-nMenos,0.5 TO 21.91-nMenos,21.2 WITDH 0.1

  UTILPDF ::oUtil BOX 22-nMenos   ,  0.5 TO 22.5-nMenos ,18.15 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 22-nMenos   ,18.20 TO 22.5-nMenos ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 22.55-nMenos,18.20 TO 23-nMenos   ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 23.05-nMenos,18.20 TO 23.55-nMenos,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 23.6-nMenos ,18.20 TO 24.1-nMenos ,21.20 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 24.15-nMenos ,18.20 TO 24.65-nMenos ,21.20 FILLRGB (201/255),(201/255),(201/255)

  ::CMSAYRECT(22.07-nMenos, 17.5, ;
             Transform(::hCFD["cfdi_subtotal"],'9,999,999.99'),;
             ::aFonts[2],11,,,,,22.07-nMenos,17.5,22.50-nMenos,21,2)
  ::CMSAYRECT(22.57-nMenos, 17.5, ;
             Transform(::hCFD["cfdi_importe_iva"],'9,999,999.99'),;
             ::aFonts[2],11,,,,,22.57-nMenos,17.5,23.00-nMenos,21,2)
  ::CMSAYRECT(23.10-nMenos, 17.5, ;
             Transform(::nISR_Ret,'99,999,999.99'),;
             ::aFonts[2],11,,,,,23.10-nMenos,17.5,23.57-nMenos,21,2)
  ::CMSAYRECT(23.62-nMenos, 17.5, ;
             Transform(::nIVA_Ret,'99,999,999.99'),;
             ::aFonts[2],11,,,,,23.62-nMenos,17.5,24.00-nMenos,21,2)
  ::CMSAYRECT(24.15-nMenos, 17.5, ;
             Transform(::hCFD["cfdi_total"],'99,999,999.99'),;
             ::aFonts[2],11,,,,,24.15-nMenos,17.5,24.57-nMenos,21,2)

  UTILPDF ::oUtil 22.80-nMenos, 1 SAY "Método de pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.10-nMenos, 1 SAY "Forma de pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.42-nMenos, 1 SAY "Condiciones pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.75-nMenos, 1 SAY "Tipo de moneda" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 22.80-nMenos, 3.30 SAY ::hCFD["cfdi_metodo_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.10-nMenos, 3.30 SAY ::hCFD["cfdi_forma_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.42-nMenos, 3.30 SAY ::hCFD["cfdi_condicion_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.75-nMenos, 3.30 SAY "MXN" FONT ::aFonts[6] SIZE 7

  UTILPDF ::oUtil 22.35-nMenos, 16.50 SAY "Sumatoria" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 22.90-nMenos, 15.40 SAY "002 <iva> Tasa 0.16000" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.40-nMenos, 15.40 SAY "001 <isr> Tasa 0.1000" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.95-nMenos, 15.40 SAY "002 <iva> Tasa 0.1066" FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 24.45-nMenos, 16.50 SAY "T O T A L" FONT ::aFonts[6] SIZE 8

  UTILPDF ::oUtil 22.35-nMenos, 0.7 SAY cLetras FONT ::aFonts[2] SIZE 8

  UTILPDF ::oUtil 23.23-nSellos, 0.7 SAY "Sello Digital CFDI" FONT ::aFonts[6] SIZE 7
  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_sello_cfd"],nStart,100)
  nLinea:= 23.50-nSellos
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 7
     nStart+= 100
     cSello:= SUBSTR(::hCFD["cfdi_sello_cfd"], nStart,100)
     nLinea+= 0.30
  ENDDO
  UTILPDF ::oUtil 24.75-nSellos, 0.7 SAY "Sello Digital SAT" FONT ::aFonts[6] SIZE 7

  UTILPDF ::oUtil 26.25-nSellos, 0.7 SAY "Cadena original del complemento de certificacion digital del sat" FONT ::aFonts[6] SIZE 7
  nStart:= 1
  cSello:= SUBSTR(::hCFD["cfdi_sello_sat"],nStart,100)
  nLinea:= 24.95-nSellos
  DO WHILE ! EMPTY(cSello)
     UTILPDF ::oUtil nLinea,0.7 SAY cSello FONT ::aFonts[1] SIZE 7
     nStart+= 100
     cSello:= SUBSTR(::hCFD["cfdi_sello_sat"], nStart,100)
     nLinea+= 0.30
  ENDDO
  // UTILPDF ::oUtil 23.23-nSellos, 0.7 SAY "Sello Digital CFDI" FONT ::aFonts[6] SIZE 6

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


*********************************************************************
METHOD Foot_Factura CLASS TFacturaPDF
*********************************************************************
  LOCAL nLineaHorz, nLinea, cLetras, cTexto, cSello, nStart, cCadenaQR,nMenos,nSellos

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
  IF ::oSQLEmpresas:tipo_factura!="OG" .and. ::oSQLEmpresas:tipo_factura!="OT"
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

  UTILPDF ::oUtil 21.55-nMenos, 2.0 SAY "CFDI versión 4.0 RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)
  UTILPDF ::oUtil 21.80-nMenos, 4.3 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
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

  UTILPDF ::oUtil 22.80-nMenos, 1 SAY "Método de pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.10-nMenos, 1 SAY "Forma de pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.42-nMenos, 1 SAY "Condiciones pago" FONT ::aFonts[5] SIZE 7
  UTILPDF ::oUtil 23.75-nMenos, 1 SAY "Tipo de moneda" FONT ::aFonts[5] SIZE 7

  UTILPDF ::oUtil 22.80-nMenos, 3.30 SAY ::hCFD["cfdi_metodo_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.10-nMenos, 3.30 SAY ::hCFD["cfdi_forma_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.42-nMenos, 3.30 SAY ::hCFD["cfdi_condicion_pago"] FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 23.75-nMenos, 3.30 SAY "MXN" FONT ::aFonts[6] SIZE 7

  UTILPDF ::oUtil  22.35-nMenos, 16.50 SAY "SubTotal" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil  22.90-nMenos, 16.25 SAY "Descuento" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil  23.40-nMenos, 14.90 SAY "002 <IVA> Tasa 0.16000" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil  23.95-nMenos, 16.50 SAY "T o t a l" FONT ::aFonts[6] SIZE 8
  UTILPDF ::oUtil 22.35-nMenos, 0.7 SAY cLetras FONT ::aFonts[2] SIZE 8
  IF ::oSQLEmpresas:tipo_factura=="OG" .OR. ::oSQLEmpresas:tipo_factura=="OT"
     UTILPDF ::oUtil 23.23-nSellos, 0.7 SAY "Sello Digital CFDI" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 24.65-nSellos, 0.7 SAY "Sello Digital SAT" FONT ::aFonts[6] SIZE 8
     UTILPDF ::oUtil 26.25-nSellos, 0.7 SAY "Cadena original del complemento de certificacion digital del sat" FONT ::aFonts[6] SIZE 8

     UTILPDF ::oUtil 27.80-nSellos, 2.0 SAY "CFDI versión 4.0  RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)
     UTILPDF ::oUtil 28.15-nSellos, 2.0 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
             FONT ::aFonts[6] SIZE 10 COLOR RGB (128/255),(128/255),(128/255)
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
  // Generar_QR( ::cFileQR, cCadenaQR )

  ::DrawQR( cCadenaQR, 26-nMenos,17.00, 28.5-nMenos, 20.5 )

RETURN Nil

*******************************************************************************
// Lineas de Albaran Cliente
*******************************************************************************
METHOD Rows_Detalle() CLASS TFacturaPDF
  LOCAL hNode, hIndex, nReglon, nLenDetalle, nn, nLinea, nStart, nWidth, cDescrip
  LOCAL cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio,cID_Importe
  LOCAL cID_ClaveSAT, cID_UnidadSAT,cID_NombreSAT,cSQLQuery,aConceptos
  LOCAL hConceptos,hImpuesto,hTraslado,hRetencion,cNombreUnidad,cRetorno
  LOCAL aTraslados,aRetencion,xImpuestos,cBase,cNombre,lPrimero,oSQLItems

  aTraslados:= {}
  aRetencion:= {}
  ::nLinea:= 6.8
  nReglon:= 0
  nLinea:= ::nLinea
  ::oSQLDetalle:GoTop()
  DO WHILE !::oSQLDetalle:EOF()
      IF !Empty(::oSQLDetalle:nombre_item)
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
         cID_Descrip:= oSQLItems:nombre_item
         cID_Cantidad:= ::oSQLDetalle:cantidad
         cID_Unidad:= oSQLItems:unidad
         cID_Precio:= ::oSQLDetalle:precio
         cID_Importe:= ::oSQLDetalle:total

         cSQLQuery:= "SELECT nombre_unidad FROM cat_unidades_sat "+;
                     "WHERE id_unidad='"+AllTrim(cID_UnidadSAT)+"'"
         cNombreUnidad:= AppData:oMySQLMain:QueryValue(cSQLQuery)
         IF cNombreUnidad=NIL
            cNombreUnidad:= ""
         ENDIF
         cSQLQuery:= "SELECT nombre_producto FROM cat_productos_sat WHERE "+;
                     "id_producto='" + cID_ClaveSAT + "'"
         cID_NombreSAT:= AppData:oMySQLMain:QueryValue(cSQLQuery)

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
         UTILPDF ::oUtil nLinea, 3.85 SAY cNombreUnidad FONT ::aFonts[2] SIZE 7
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

RETURN NIL

*******************************************************************************
// Lineas de Albaran Cliente
*******************************************************************************
METHOD Rows_ComplePagos() CLASS TFacturaPDF
  LOCAL hNode,hIndex,nReglon,nLenDetalle,ww,nn,nLinea,nStart,nWidth,cDescrip
  LOCAL cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio,cID_Importe,cFolioDR
  LOCAL cID_ClaveSAT, cID_UnidadSAT,cID_NombreSAT,cSQLQuery,aConceptos,cSaldoAnterior
  LOCAL hConceptos,hImpuesto,hTraslado,hRetencion,cNombreUnidad,cRetorno,cParcialidadDR
  LOCAL xImpuestos,cBase,cNombre,lPrimero,cDocumentoR,cMonedaDR,cMetodoPagoDR,cSaldoInsoluto
  LOCAL nLenPagos,cMontoDePago,cFechaPago,cFormaDePagoP,cMonedaP,cMontoP
  LOCAL hDoctos,hPagos,hComple,cMonedaPago,aFormaPago

  aFormaPago := {"01 Efectivo", ;
                 "02 Cheque nominativo", ;
                 "03 Transferencia electrónica de fondos", ;
                 "04 Tarjeta de crédito", ;
                 "05 Monedero electrónico", ;
                 "06 Dinero electrónico", ;
                 "08 Vales de despensa", ;
                 "12 Dación en pago", ;
                 "13 Pago por subrogación", ;
                 "14 Pago por consignación", ;
                 "15 Condonación", ;
                 "17 Compensación", ;
                 "23 Novación", ;
                 "24 Confusión", ;
                 "25 Remisión de deuda", ;
                 "26 Prescripción o caducidad", ;
                 "27 A satisfacción del acreedor", ;
                 "28 Tarjeta de débito", ;
                 "29 Tarjeta de servicios", ;
                 "99 Por definir"}

  ::nLinea:= 6.8
  nLinea:= ::nLinea
  hNode:= xml_node( ::hXML,"cfdi:Conceptos")

  IF hb_isPointer( hNode )
     nLenDetalle:= xml_node_children_number(hNode)
     nReglon:= 0
     FOR nn=1 to nLenDetalle
         hIndex:= xml_node_by_index(hNode,nn)
         if hb_isPointer(hIndex)
            IF !Empty(xml_node_attribute(hIndex,"Descripcion"))
               ++nReglon
               cID_ClaveSAT:= xml_node_attribute(hIndex,"ClaveProdServ")
               cID_UnidadSAT:= xml_node_attribute(hIndex,"ClaveUnidad")
               cID_Clave:= xml_node_attribute(hIndex,"NoIdentificacion")
               cID_Descrip:= xml_node_attribute(hIndex,"Descripcion")
               cID_Cantidad:= xml_node_attribute(hIndex,"Cantidad")
               cID_Unidad:= xml_node_attribute(hIndex,"Unidad")
               cID_Precio:= xml_node_attribute(hIndex,"ValorUnitario")
               cID_Importe:= xml_node_attribute(hIndex,"Importe")

               cID_ClaveSAT:= IF(cID_ClaveSAT!=NIL,cID_ClaveSAT, "")
               cID_UnidadSAT:= IF(cID_UnidadSAT!=NIL,cID_UnidadSAT, "")
               cID_Clave:= IF(cID_Clave!=NIL,cID_Clave, "")
               cID_Descrip:= IF(cID_Descrip!=NIL,cID_Descrip,"")
               cID_Cantidad:= IF(cID_Cantidad!=NIL,Val(cID_Cantidad),0)
               cID_Unidad:= IF(cID_Unidad!=NIL,cID_Unidad,"")
               cID_Precio:= IF(cID_Precio!=NIL,Val(cID_Precio),0)
               cID_Importe:= IF(cID_Importe!=NIL,Val(cID_Importe),0)
               cNombreUnidad:= ""
               cID_NombreSAT:= "Pago"

               cID_Importe:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/pago10:Pagos/pago10:Pago","Monto" )
               cMonedaPago:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/pago10:Pagos/pago10:Pago","MonedaP" )
               cMetodoPagoDR:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/pago10:Pagos/pago10:Pago","FormaDePagoP" )
               cFechaPago:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/pago10:Pagos/pago10:Pago","FechaPago" )

               nLenPagos:= Len(aFormaPago)
               FOR ww:=1 TO nLenPagos
                   IF Left(aFormaPago[ww],2)==cMetodoPagoDR
                      cFormaDePagoP:= aFormaPago[ww]
                      EXIT
                   ENDIF
               NEXT ww
               cMetodoPagoDR:= ""
               IF ValType(cID_Importe)=="C"
                  cID_Importe:= Val(cID_Importe)
               ENDIF
               UTILPDF ::oUtil nLinea, 1.95 SAY cID_ClaveSAT FONT ::aFonts[2] SIZE 7
               UTILPDF ::oUtil nLinea, 3.85 SAY cID_UnidadSAT FONT ::aFonts[2] SIZE 7
               UTILPDF ::oUtil nLinea, 5.00 SAY Left(cID_Descrip,35) FONT ::aFonts[2] SIZE 7
               UTILPDF ::oUtil nLinea, 6.35 SAY cFormaDePagoP FONT ::aFonts[2] SIZE 7
               UTILPDF ::oUtil nLinea, 15.90 SAY cMonedaPago FONT ::aFonts[2] SIZE 7
               UTILPDF ::oUtil nLinea, 17.00 SAY cFechaPago FONT ::aFonts[2] SIZE 7

               ::CMSAYRECT(nLinea-0.2, 11.75, Transform(cID_Cantidad,'9999.99'), ;
                                 ::aFonts[2], 7,,,,,nLinea-0.2,11.75,nLinea-0.2,13,2)

               ::CMSAYRECT(nLinea-0.2, 11.00, AllTrim(Transform(cID_Importe,'9,999,999.99')), ;
                                 ::aFonts[2], 7,,,,,nLinea-0.2,11.00,nLinea-0.2,15.00,2)

               nLinea += 0.4
               ::nLinea:= nLinea
            ENDIF
         ENDIF
     NEXT
     nLinea += 0.5
     ::nLinea:= nLinea

     UTILPDF ::oUtil LINEA nLinea-0.05,0.5 TO nLinea-0.05,21.2 WITDH 0.1
     UTILPDF ::oUtil BOX nLinea,0.5 TO nLinea+0.40,21.20 FILLRGB (201/255),(201/255),(201/255)
     UTILPDF ::oUtil LINEA nLinea+0.41,0.5 TO nLinea+0.41,21.2 WITDH 0.1

     UTILPDF ::oUtil nLinea+0.30,  1.80 SAY "U U I D" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil nLinea+0.30,  6.35 SAY "Folio Factura" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil nLinea+0.30,  8.15 SAY "Moneda" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil nLinea+0.30,  9.35 SAY "Método Pago" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil nLinea+0.30, 11.25 SAY "Parcialidad" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil nLinea+0.30, 13.25 SAY "Saldo Anterior" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil nLinea+0.30, 15.50 SAY "Monto de Pago" FONT ::aFonts[6] SIZE 7
     UTILPDF ::oUtil nLinea+0.30, 18.00 SAY "Saldo Pendiente" FONT ::aFonts[6] SIZE 7

     cMontoDePago:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/pago10:Pagos/pago10:Pago","Monto" )
     nLinea += 0.70
     /*
     hNode:= xml_node( ::hXML,"cfdi:Comprobante/cfdi:Complemento/pago10:Pagos/pago10:Pago")
     IF hb_isPointer( hNode )
        nLinea += 0.70
        ::nLinea:= nLinea
        cFechaPago:= cfdi_xml_atributo(hNode,"FechaPago")
        cFormaDePagoP:= cfdi_xml_atributo(hNode,"FormaDePagoP")
        cMonedaP:= cfdi_xml_atributo(hNode,"MonedaP")
        cMontoDePago:= cfdi_xml_atributo(hNode, "Monto" )
        nLenDetalle:= xml_node_children_number(hNode)
        nReglon:= 0
        FOR nn=1 to nLenDetalle
            hIndex:= xml_node_by_index(hNode,nn)
            if hb_isPointer(hIndex)
               UTILPDF ::oUtil nLinea,  0.80 SAY cfdi_xml_atributo(hIndex,"IdDocumento") FONT ::aFonts[6] SIZE 7
               UTILPDF ::oUtil nLinea,  6.50 SAY cfdi_xml_atributo(hIndex,"Folio") FONT ::aFonts[6] SIZE 7
               UTILPDF ::oUtil nLinea,  8.25 SAY cfdi_xml_atributo(hIndex,"MonedaDR") FONT ::aFonts[6] SIZE 7
               UTILPDF ::oUtil nLinea,  9.80 SAY cfdi_xml_atributo(hIndex,"MetodoDePagoDR") FONT ::aFonts[6] SIZE 7
               UTILPDF ::oUtil nLinea, 12.00 SAY cfdi_xml_atributo(hIndex,"NumParcialidad") FONT ::aFonts[6] SIZE 7
               cMontoDePago:= Val(cMontoDePago)
               cMontoDePago:= Transform(cMontoDePago,'999,999.99')

               cMontoP:= Val(cfdi_xml_atributo(hIndex,"ImpSaldoAnt"))
               cMontoP:= Transform(cMontoP,'999,999.99')

               cSaldoInsoluto:= Val(cfdi_xml_atributo(hIndex,"ImpSaldoInsoluto"))

               ::CMSAYRECT(nLinea-0.2, 12.50,cMontoP, ;
                                 ::aFonts[2], 7,,,,,nLinea-0.2,12.50,nLinea-0.2,15.00,2)

               ::CMSAYRECT(nLinea-0.2, 15.55, Transform(cMontoDePago,'999,999.99'), ;
                              ::aFonts[2], 7,,,,,nLinea-0.2,15.55,nLinea-0.2,17.35,2)

               ::CMSAYRECT(nLinea-0.2, 18.00, Transform(Val(hPagos["ImpSaldoInsoluto"]),'999,999.99'), ;
                              ::aFonts[2], 7,,,,,nLinea-0.2,18.00,nLinea-0.2,20.00,2)

            ENDIF
        NEXT
     ENDIF
     */
     FOR EACH hComple IN ::hHash["cfdi:Comprobante"][1]["cfdi:Complemento"][1]["pago10:Pagos"][1]
         IF hComple:__enumKey == "pago10:Pago"
            hDoctos:= hComple[1]["pago10:DoctoRelacionado"]
            FOR EACH hPagos IN hDoctos
                nLinea += 0.25
                ::nLinea:= nLinea
                UTILPDF ::oUtil nLinea,  0.80 SAY hPagos["IdDocumento"] FONT ::aFonts[6] SIZE 7
                UTILPDF ::oUtil nLinea,  6.50 SAY hPagos["Folio"]  FONT ::aFonts[6] SIZE 7
                UTILPDF ::oUtil nLinea,  8.25 SAY hPagos["MonedaDR"]  FONT ::aFonts[6] SIZE 7
                UTILPDF ::oUtil nLinea,  9.80 SAY hPagos["MetodoDePagoDR"]  FONT ::aFonts[6] SIZE 7
                UTILPDF ::oUtil nLinea, 12.00 SAY hPagos["NumParcialidad"]  FONT ::aFonts[6] SIZE 7
                cMontoDePago:= Val(cMontoDePago)
                cMontoDePago:= Transform(cMontoDePago,'999,999.99')

                cMontoP:= Val(hPagos["ImpSaldoAnt"])
                cMontoP:= Transform(cMontoP,'999,999.99')

                ::CMSAYRECT(nLinea-0.2, 12.50,cMontoP, ;
                                 ::aFonts[2], 7,,,,,nLinea-0.2,12.50,nLinea-0.2,15.00,2)

                ::CMSAYRECT(nLinea-0.2, 15.55, Transform(cMontoP,'999,999.99'), ;
                              ::aFonts[2], 7,,,,,nLinea-0.2,15.55,nLinea-0.2,17.35,2)

                ::CMSAYRECT(nLinea-0.2, 18.00, Transform(Val(hPagos["ImpSaldoInsoluto"]),'999,999.99'), ;
                              ::aFonts[2], 7,,,,,nLinea-0.2,18.00,nLinea-0.2,20.00,2)

            NEXT
         ENDIF
      NEXT
  ENDIF

RETURN NIL

*********************************************************************
METHOD Foot_ComplePagos CLASS TFacturaPDF
*********************************************************************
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

  nLinea:= ::nLinea+0.5
  cMontoDePago:= cfdi_xml_atributo( ::hXML, "cfdi:Comprobante/cfdi:Complemento/pago10:Pagos/pago10:Pago","Monto" )
  cLetras:= Num2Letras(Val(cMontoDePago))

  UTILPDF ::oUtil BOX nLinea,  0.5 TO nLinea+0.5,18.15 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX nLinea,18.20 TO nLinea+0.5,21.20 FILLRGB (201/255),(201/255),(201/255)

  UTILPDF ::oUtil nLinea+0.35, 0.7 SAY cLetras FONT ::aFonts[2] SIZE 8

  ::CMSAYRECT(nLinea+0.03, 17.5, Transform(Val(cMontoDePago),'9,999,999.99'), ;
            ::aFonts[2],11,,,,,nLinea+0.03,17.5,nLinea+0.03,21,2)

  nLinea:= nLinea+1

  cCadenaQR:= "https://verificacfdi.facturaelectronica.sat.gob.mx/default.aspx"+;
              "?id=" + AllTrim( ::hCFD["cfdi_uuid"] ) + ;
              "&re=" + AllTrim( ::hCFD["cfdi_rfc_empresa"])         + ;
              "&rr=" + ALLTRIM( ::hCFD["cfdi_rfc_cliente"])  + ;
              "&tt=" + AllTrim( Str(::hCFD["cfdi_total"]) ) + ;
              "&fe=" + Right(AllTrim(::hCFD["cfdi_sello_sat"]),8)
  IF File( ::cFileQR )
     FErase( ::cFileQR )
  ENDIF

  ::DrawQR( cCadenaQR, nLinea+2.5,17.00, nLinea+4, 20.5 )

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

  UTILPDF ::oUtil nLinea-0.25, 2.50 SAY "CFDI versión 4.0  RFC del PAC: LSO1306189R5 http://www.sat.gob.mx/informacion_fiscal/factura_electronica/paginas/pac_smartweb.aspx" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)
  UTILPDF ::oUtil nLinea, 4.3 SAY "Este documento es una representación impresa de un Comprobante Fiscal Digital a través de Internet" ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (128/255),(128/255),(128/255)

RETURN Nil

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
  LOCAL hH,pRoot

  hH:= 0
  IF !hb_FileExists( ::cFileXML )
     RETURN .F.
  ENDIF
  ::hXML:= cfdi_xml_cargar( hH, ::cFileXML )
  if ! hb_isPointer( ::hXML )
     MsgStop( "ERROR! No es posible abrir el archivo XML" + CRLF + ::cFileXML )
     RETURN .F.
  ENDIF
  if ! hb_isPointer( ::hXML )
     MsgStop( "ERROR! No es posible abrir el archivo XML" + CRLF + ::cFileXML )
     RETURN .F.
  ENDIF
  pRoot := mxmlLoadString( NIL, hb_MemoRead( ::cFileXML ),  @type_cb() )

  ::hHash := XMLtoHash( pRoot )

  ::InitHASH()

RETURN .T.

*******************************************************************************
/* Validamos si el XML existe en disco */
*******************************************************************************
METHOD LoadSQLData() CLASS TFacturaPDF
  LOCAL xVarAuxiliar,nn,nLenPagos,aUsoCFD,aFormaPago,aMetodoPago,aRegimen,cSQLQuery

  ::InitHASH()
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
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_subtotal"]:= xVarAuxiliar
  ENDIF

  xVarAuxiliar:= ::oSQLFacturas:iva
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_importe_iva"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ::oSQLFacturas:descuentos
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_descuento"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ::oSQLFacturas:total
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_total"]:= xVarAuxiliar
  ENDIF
  xVarAuxiliar:= ::oSQLFacturas:fecha_factura
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_fecha"]:= xVarAuxiliar
  ENDIF

  nLenPagos:= Len(aFormaPago)
  xVarAuxiliar:= ::oSQLFacturas:forma_pago
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_forma_pago"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aFormaPago[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_forma_pago"]:= aFormaPago[nn,1]+ " " +aFormaPago[nn,2]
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
            ::hCFD["cfdi_regimen"]:= aRegimen[nn,1]+" " +aRegimen[nn,2]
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
  xVarAuxiliar:= AllTrim(::oSQLFacturas:uso_cfdi)
  IF !Empty( xVarAuxiliar )
     ::hCFD["cfdi_uso_cliente"]:= xVarAuxiliar
     FOR nn:= 1 TO nLenPagos
         IF aUsoCFD[nn,1]==xVarAuxiliar
            ::hCFD["cfdi_uso_cliente"]:= aUsoCFD[nn,1]+ " " +aUsoCFD[nn,2]
         ENDIF
     NEXT nn
  ENDIF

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

  RETURN NIL

*******************************************************************************
METHOD InitHASH() CLASS TFacturaPDF
*******************************************************************************

  ::hCFD:= {=>}

  ::hCFD["cfdi_subtotal"]:= ""
  ::hCFD["cfdi_descuento"]:= ""
  ::hCFD["cfdi_importe_iva"]:= ""
  ::hCFD["cfdi_total"]:= ""
  ::hCFD["cfdi_fecha"]:= ""
  ::hCFD["cfdi_forma_pago"]:= ""
  ::hCFD["cfdi_metodo_pago"]:= ""
  ::hCFD["cfdi_condicion_pago"]:= ""
  ::hCFD["cfdi_cuenta_pago"]:= ""
  ::hCFD["cfdi_folio_factura"]:= ""
  ::hCFD["cfdi_uso"]:= ""
  ::hCFD["cfdi_comprobante"]:= ""
  ::hCFD["cfdi_tiporelacion"]:= ""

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

  RETURN NIL

*******************************************************************************
/* Cargamos el HASH con los datos del XML */
*******************************************************************************
METHOD LoadXmlData() CLASS TFacturaPDF
  LOCAL xVarAuxiliar,aFormaPago,aMetodoPago,nn,nLenPagos,aRegimen,aUsoCFD,aRelacion
  LOCAL nLenRelacion,cSQLQuery

  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat"
  aUsoCFD:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_regimen,nombre_regimen FROM cat_regimenfiscal"
  aRegimen:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
  aFormaPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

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
            ::hCFD["cfdi_forma_pago"]:= aFormaPago[nn,1]+ " " +aFormaPago[nn,2]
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
            ::hCFD["cfdi_regimen"]:= aRegimen[nn,1]+ " " +aRegimen[nn,2]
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
STATIC FUNCTION type_cb( node ) ;  RETURN MXML_OPAQUE