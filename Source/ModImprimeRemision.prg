/*
 * Proyecto: CFDI
 * Fichero: ModImprime.prg
 * Descripción:
 * Autor:
 * Fecha: 09/06/2015
 */

#include "hbclass.ch"
#include "harupdf.ch"
#include "tutilpdf.ch"
#include "Xailer.ch"

/*********************************************************************
GENERA PDF
*********************************************************************/
CLASS TRemisionPDF FROM TImprimePDF

    DATA nEndBody INIT 23   // Limite donde tiene que llegar las lineas de la factura
    DATA cFilePDF, cFileXML, cFileQR, cFileBMP,cFolioTicket
    DATA hCFD, hXML, hRaiz, cFolioFactura, cNombreComercial
    DATA oSQLEmpresas, oSQLFacturas, oSQLDetalle
    DATA nTotDescuento,nTotGeneral,nTotSumatoria,nTotIva

    METHOD Create( ) INLINE Self
    METHOD New( cFile )

    METHOD ReseteaLinea()
    METHOD ImprimeRemision()

    METHOD Head_Remision()
    METHOD Body_Remision()
    METHOD Foot_Remision()
    METHOD Rows_Remision()

ENDCLASS

*********************************************************************
METHOD New( oEmpresa, oFacturas, oDetalle ) CLASS TRemisionPDF
  LOCAL cMes_Anio, cDirPDF

  ::oSQLEmpresas:= oEmpresa
  ::oSQLFacturas:= oFacturas
  ::oSQLDetalle:= oDetalle

  cMes_Anio:= Upper( CMonth( ::oSQLFacturas:FECHA_REMISION) ) + "_" + ;
              StrZero( YEAR( ::oSQLFacturas:FECHA_REMISION), 4 )

  cDirPDF:= SetGetDirPDFRemis(cMes_Anio)
  ::cFilePDF:= cDirPDF + "\" + ;
            AllTrim(::oSQLEmpresas:NIF) + "-NR" + ;
            AllTrim(::oSQLFacturas:FOLIO_REMISION) + ".PDF"
  ::cFileQR:= cDirPDF + "\" + ;
            AllTrim(::oSQLEmpresas:NIF) + "-NR"+;
            AllTrim(::oSQLFacturas:FOLIO_REMISION) + ".BMP"

  ::cNombreComercial:= ::oSQLEmpresas:nombre_comercial

  ::super:New( ::cFilePDF )

RETURN Self

*********************************************************************
METHOD ImprimeRemision() CLASS TRemisionPDF
*********************************************************************

  Application:lBusy:= .T.
  ::Head_Remision()
  ::Body_Remision()
  ::Foot_Remision()
  Application:lBusy:= .F.

RETURN .T.

*********************************************************************
METHOD Body_Remision() CLASS TRemisionPDF
*********************************************************************
  LOCAL hNode, hIndex, nLenDetalle

  ::nLinea:= 6.45

  UTILPDF ::oUtil 18, 5.50 SAY "DISTRIBUIDORA &" FONT ::aFonts[5] SIZE 36;
          COLOR RGB 240/255,240/255,240/255 ROTATE 42.5

  UTILPDF ::oUtil 18, 8.00 SAY "IMPORTACIONES" FONT ::aFonts[5] SIZE 36;
          COLOR RGB 240/255,240/255,240/255 ROTATE 42.5

  ::Rows_Remision()

RETURN Nil

#define rh_LEFT   1
#define rh_TOP    2
#define rh_RIGHT  3
#define rh_BOTTOM 4

*******************************************************************************
// Lineas de Albaran Cliente
*******************************************************************************
METHOD Rows_Remision() CLASS TRemisionPDF
  LOCAL hNode,hIndex,nReglon,nLenDetalle,nn,nLinea,nStart,nWidth,cDescrip
  LOCAL cID_Clave,cID_Descrip,cID_Cantidad,cID_Unidad,cID_Precio,cID_Importe,nReglones
  LOCAL nSubTotal,nDescuento,oSQLComplePagos,cSQLQuery

  ::nLinea:= 7.10-0.42
  nLinea:= ::nLinea
  nReglones:= 0

  ::nTotDescuento:= 0
  ::nTotGeneral:= 0
  ::nTotSumatoria:= 0
  ::nTotIva:= 0

  ::oSQLDetalle:GoTop()
  DO WHILE !::oSQLDetalle:EoF()
     ++nReglones
     IF nReglones > 45
        UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
        UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
        ::AddPage() // Nueva Pagina
        ::nLinea:= 7.10-0.42
        ::Head_Remision()
        UTILPDF ::oUtil 18, 5.50 SAY "DISTRIBUIDORA &" FONT ::aFonts[5] SIZE 36;
                COLOR RGB 240/255,240/255,240/255 ROTATE 42.5

        UTILPDF ::oUtil 18, 8.00 SAY "IMPORTACIONES" FONT ::aFonts[5] SIZE 36;
                COLOR RGB 240/255,240/255,240/255 ROTATE 42.5
        nLinea:= ::nLinea
        nReglones:= 0
     ENDIF
     UTILPDF ::oUtil nLinea, 0.65 SAY ::oSQLDetalle:ID_ITEM FONT ::aFonts[1] SIZE 7
     UTILPDF ::oUtil nLinea, 2.80 SAY ::oSQLDetalle:UNIDAD  FONT ::aFonts[1] SIZE 7
     UTILPDF ::oUtil nLinea, 3.75 SAY Left(::oSQLDetalle:NOM_ITEM,50)  FONT ::aFonts[1] SIZE 9

     ::CMSAYRECT(nLinea-0.25, 12.80, Transform(::oSQLDetalle:CANTIDAD,'99,999.99'), ;
                     ::aFonts[1], 9,,,,,nLinea-0.25,12.80,nLinea-0.3,14.90,2)
     ::CMSAYRECT(nLinea-0.25, 14.95, Transform(::oSQLDetalle:PRECIO,'999,999.99'), ;
                     ::aFonts[1], 9,,,,,nLinea-0.25,14.95,nLinea-0.3,16.90,2)
     ::CMSAYRECT(nLinea-0.25, 16.95, Transform(::oSQLDetalle:descuento,'999.99'), ;
                        ::aFonts[1], 9,,,,,nLinea-0.25,16.95,nLinea-0.3,18.68,2)
     ::CMSAYRECT(nLinea-0.25, 18.73, Transform(::oSQLDetalle:total,'999,999.99'), ;
                     ::aFonts[1], 9,,,,,nLinea-0.25,18.73,nLinea-0.3,20.70,2)

     UTILPDF ::oUtil LINEA nLinea+0.1,0.50 TO nLinea+0.1,20.95 WITDH 0.15 COLOR 192/255,192/255,192/255
     ::nTotSumatoria+= RemisionSubtotalLinea( ::oSQLDetalle )
     ::nTotDescuento+= ::oSQLDetalle:descuento
     ::nTotIva+= ::oSQLDetalle:iva_importe
     ::nTotGeneral+= ::oSQLDetalle:total

     nLinea += 0.38
     ::nLinea:= nLinea
     ::oSQLDetalle:Skip()
  ENDDO
  IF nReglones > 45
     UTILPDF ::oUtil BOX nLinea+0.05,0.5 TO nLinea+0.40,21.20 STROKE SIZE 0.1 FILLRGB (210/255),(210/255),(210/255)
     UTILPDF ::oUtil nLinea+0.30,14.0 SAY "Continúa en la siguiente hoja..." FONT ::aFonts[10] SIZE 8
     ::AddPage() // Nueva Pagina
     ::nLinea:= 7.10-0.42
     ::Head_Remision()
     UTILPDF ::oUtil 18, 5.50 SAY "DISTRIBUIDORA &" FONT ::aFonts[5] SIZE 36;
             COLOR RGB 240/255,240/255,240/255 ROTATE 42.5

     UTILPDF ::oUtil 18, 8.00 SAY "IMPORTACIONES" FONT ::aFonts[5] SIZE 36;
             COLOR RGB 240/255,240/255,240/255 ROTATE 42.5
     nLinea:= ::nLinea
     nReglones:= 0
  ENDIF
  cSQLQuery:= "SELECT * FROM det_complemento_pagos WHERE "+;
              "fecha_factura='"+DToS(::oSQLFacturas:fecha_remision)+"' AND "+;
              "folio_factura='"+::oSQLFacturas:folio_remision+"' AND "+;
              "id_empresa='"+::oSQLFacturas:id_empresa+"'"

  oSQLComplePagos:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLComplePagos:Open()
  oSQLComplePagos:GoTop()

  IF oSQLComplePagos:RecCount() > 0
     UTILPDF ::oUtil nLinea, 3.80 SAY "Documentos vinculados a la Nota de Crédito: " FONT ::aFonts[2] SIZE 8
     DO WHILE !oSQLComplePagos:EOF()
        nLinea += 0.30
        UTILPDF ::oUtil nLinea, 3.80 SAY "Remisión folio: " FONT ::aFonts[2] SIZE 7
        UTILPDF ::oUtil nLinea, 6.50 SAY oSQLComplePagos:folio_interno FONT ::aFonts[2] SIZE 7
        oSQLComplePagos:Skip()
     ENDDO
  ENDIF
  oSQLComplePagos:End()
  oSQLComplePagos:= NIL

  nLinea += 0.25
  IF AllTrim(::oSQLEmpresas:NIF)=="MOLG630220BI9"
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

RETURN NIL

*********************************************************************
METHOD Head_Remision() CLASS TRemisionPDF
*********************************************************************
  LOCAL cDomEmpresa, cTelefono, cColEmpresa, cMunEmpresa, cEdoEmpresa,cNombreVendedor
  LOCAL cMunCliente, cEdoCliente,cDomCliente, cColCliente,cFileBMP,cSQLQuery

  cDomEmpresa:= ::oSQLEmpresas:domicilio
  cColEmpresa:= ""
  cMunEmpresa:= ""
  cEdoEmpresa:=""
  IF ::oSQLEmpresas:COLONIA != NIL
     IF !Empty( AllTrim(::oSQLEmpresas:COLONIA) )
        cColEmpresa+= ::oSQLEmpresas:COLONIA+ " CP." + ::oSQLEmpresas:CODPOS
     ENDIF
  ENDIF
  IF ::oSQLEmpresas:MUNICIPIO != NIL
     IF !Empty( AllTrim(::oSQLEmpresas:MUNICIPIO) )
        cMunEmpresa+= AllTrim(::oSQLEmpresas:MUNICIPIO)
     ENDIF
  ELSE
     cMunEmpresa+= AllTrim(::oSQLEmpresas:MUNICIPIO)
  ENDIF
  cEdoEmpresa+= cMunEmpresa+ " " + ;
                ::oSQLEmpresas:ESTADO+" "+::oSQLEmpresas:PAIS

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

  cMunCliente:=""
  cEdoCliente:=""
  cDomCliente:=""
  cColCliente:=""
  cDomCliente+= IF( ::oSQLFacturas:DOM_CLIENTE!=NIL,::oSQLFacturas:DOM_CLIENTE,"")
  IF !Empty(::oSQLFacturas:num_int_cliente)
     IF !Empty(::oSQLFacturas:num_ext_cliente)
        cDomCliente+= " " + AllTrim(::oSQLFacturas:num_int_cliente) +  " " + ;
                      AllTrim(::oSQLFacturas:num_ext_cliente)
     ELSE
        cDomCliente+= " " + AllTrim(::oSQLFacturas:num_int_cliente)
     ENDIF
  ELSE
     IF ::oSQLFacturas:num_ext_cliente!=NIL
        IF !Empty( AllTrim(::oSQLFacturas:num_ext_cliente) )
           cDomCliente+=  " " + AllTrim(::oSQLFacturas:num_ext_cliente)
        ENDIF
     ENDIF
  ENDIF
  cColCliente:= ""
  IF ::oSQLFacturas:COL_CLIENTE!=NIL
     IF !Empty( AllTrim(::oSQLFacturas:COL_CLIENTE) )
        cColCliente+= ::oSQLFacturas:COL_CLIENTE + " " + ::oSQLFacturas:codpos_cliente
     ENDIF
  ENDIF
  cMunCliente:= ""
  IF ::oSQLFacturas:LOC_CLIENTE!=NIL
     IF !Empty(::oSQLFacturas:LOC_CLIENTE)
        cMunCliente+=  AllTrim(::oSQLFacturas:LOC_CLIENTE)
     ENDIF
  ENDIF
  IF ::oSQLFacturas:MUN_CLIENTE!=NIL
     IF !Empty( AllTrim(::oSQLFacturas:MUN_CLIENTE) )
        cMunCliente+= " "+AllTrim(::oSQLFacturas:MUN_CLIENTE)
     ENDIF
  ENDIF

  cEdoCliente:= ""
  IF ::oSQLFacturas:EDO_CLIENTE!=NIL
     IF !Empty( ::oSQLFacturas:EDO_CLIENTE )
        cEdoCliente:= ::oSQLFacturas:EDO_CLIENTE
     ENDIF
  ENDIF
  IF ::oSQLFacturas:PAIS_CLIENTE!=NIL
     IF !Empty( ::oSQLFacturas:PAIS_CLIENTE )
        cEdoCliente+= " "+::oSQLFacturas:PAIS_CLIENTE
     ENDIF
  ENDIF
  cNombreVendedor:= ""
  IF ::oSQLFacturas:ID_VENDEDOR!=NIL
     IF !Empty(::oSQLFacturas:ID_VENDEDOR)
        cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados WHERE "+;
                    "id_empleado='"+ AllTrim(::oSQLFacturas:ID_VENDEDOR) +"'"
        cNombreVendedor:= AppData:oMySQLMain:QueryValue(cSQLQuery)
     ENDIF
  ENDIF
  cFileBMP:= "./Bitmaps/logo.jpg"

  UTILPDF ::oUtil 0.5,0.5 IMAGE (cFileBMP) SIZE 4.5,3.0 JPG

  UTILPDF ::oUtil BOX 1.20,15.00 TO 1.70,20.70 FILLRGB (132/255),(160/255),(176/255)
  UTILPDF ::oUtil BOX 3.60,0.80 TO 4.10,6.00 FILLRGB (132/255),(160/255),(176/255)
  UTILPDF ::oUtil BOX 3.60,6.05 TO 4.10,20.70 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX 6.20-0.42,0.50 TO 6.70-0.42,21.00 FILLRGB (132/255),(160/255),(176/255)

  UTILPDF ::oUtil LINEA 1.15,15.00 TO 1.15,20.70 WITDH 0.2
  UTILPDF ::oUtil LINEA 1.75,15.00 TO 1.75,20.70 WITDH 0.2
  UTILPDF ::oUtil LINEA 3.55, 0.80 TO 3.55,20.70 WITDH 0.1
  UTILPDF ::oUtil LINEA 4.15, 0.80 TO 4.15,20.70 WITDH 0.1
  UTILPDF ::oUtil LINEA 6.15-0.42, 0.80 TO 6.15-0.42,20.70 WITDH 0.2
  UTILPDF ::oUtil LINEA 6.75-0.42, 0.80 TO 6.75-0.42,20.70 WITDH 0.2

  UTILPDF ::oUtil LINEA 2.20,15.00 TO 2.20,20.70 WITDH 0.2
  UTILPDF ::oUtil LINEA 2.65,15.00 TO 2.65,20.70 WITDH 0.2
  UTILPDF ::oUtil LINEA 3.10,15.00 TO 3.10,20.70 WITDH 0.2

  IF ::oSQLFacturas:tipo_comprobante=="NC"
     UTILPDF ::oUtil 1.55,16.00 SAY "NOTA DE CRÉDITO" FONT ::aFonts[2] SIZE 11
  ELSE
     UTILPDF ::oUtil 1.55,16.00 SAY "R E M I S I O N" FONT ::aFonts[2] SIZE 11
  ENDIF
  UTILPDF ::oUtil 2.10,15.00 SAY "Folio" FONT ::aFonts[2] SIZE 8 COLOR RGB (72/255),(112/255),(140/255)
  UTILPDF ::oUtil 2.10,17.50 SAY "Fecha" FONT ::aFonts[2] SIZE 8 COLOR RGB (72/255),(112/255),(140/255)
  UTILPDF ::oUtil 2.55,15.00 SAY "Vence" FONT ::aFonts[2] SIZE 8 COLOR RGB (72/255),(112/255),(140/255)
  UTILPDF ::oUtil 2.55,18.00 SAY "Vendedor" FONT ::aFonts[2] SIZE 8 COLOR RGB (72/255),(112/255),(140/255)

  UTILPDF ::oUtil 2.97,15.00 SAY cNombreVendedor FONT ::aFonts[6] SIZE 7
  UTILPDF ::oUtil 3.40,15.00 SAY "Condición"    FONT ::aFonts[6] SIZE 8 COLOR RGB (72/255),(112/255),(140/255)
  UTILPDF ::oUtil 3.40,17.80 SAY "Días Crédito" FONT ::aFonts[6] SIZE 8 COLOR RGB (72/255),(112/255),(140/255)

  UTILPDF ::oUtil 2.10,16.00 SAY AllTrim(::oSQLFacturas:FOLIO_REMISION) ;
          FONT ::aFonts[6] SIZE 7 COLOR RGB (170/255),(0/255),(0/255)
  UTILPDF ::oUtil 2.10,18.55 SAY DToC(::oSQLFacturas:FECHA_REMISION) FONT ::aFonts[2] SIZE 9
  IF ::oSQLFacturas:FECHA_VIGENCIA!=NIL
     IF !Empty( ::oSQLFacturas:FECHA_VIGENCIA )
        UTILPDF ::oUtil 2.55,16.00 SAY DToC(::oSQLFacturas:FECHA_VIGENCIA) FONT ::aFonts[2] SIZE 8
     ENDIF
  ENDIF
  IF ::oSQLFacturas:ID_VENDEDOR!=NIL
     IF !Empty(::oSQLFacturas:ID_VENDEDOR)
        UTILPDF ::oUtil 2.55,19.50 SAY AllTrim(::oSQLFacturas:ID_VENDEDOR) FONT ::aFonts[2] SIZE 8
     ENDIF
  ENDIF

  UTILPDF ::oUtil 3.40,16.50 SAY ::oSQLFacturas:CONDICIONES_PAGO FONT ::aFonts[2] SIZE 8
  UTILPDF ::oUtil 3.40,19.50 SAY AllTrim(Transform(::oSQLFacturas:DIAS_CREDITO,'999'))+ " Días" FONT ::aFonts[2] SIZE 8

  UTILPDF ::oUtil 1.05,18.15 SAY "HORA:" FONT ::aFonts[2] SIZE 8 COLOR RGB (72/255),(112/255),(140/255)
  UTILPDF ::oUtil 1.05,19.00 SAY ::oSQLFacturas:hora_remision FONT ::aFonts[2] SIZE 9

  UTILPDF ::oUtil 0.85,6.50 SAY AllTrim(::oSQLEmpresas:NOMBRE_COMERCIAL) FONT ::aFonts[5] SIZE 13
  UTILPDF ::oUtil 1.20,6.50 SAY AllTrim(::oSQLEmpresas:NOMBRE) FONT ::aFonts[5] SIZE 9
  UTILPDF ::oUtil 1.50,6.50 SAY AllTrim(::oSQLEmpresas:NIF) FONT ::aFonts[5] SIZE 9

  UTILPDF ::oUtil 1.80,6.50 SAY SubStr(AllTrim(cDomEmpresa),1,23) FONT ::aFonts[1] SIZE 8
  UTILPDF ::oUtil 2.10,6.50 SAY SubStr(AllTrim(cDomEmpresa),25) FONT ::aFonts[1] SIZE 8

  UTILPDF ::oUtil 2.40,6.50 SAY AllTrim(cColEmpresa) FONT ::aFonts[1] SIZE 8
  UTILPDF ::oUtil 2.70,6.50 SAY AllTrim(cEdoEmpresa) FONT ::aFonts[1] SIZE 8
  UTILPDF ::oUtil 3.00,6.50 SAY "Tels. "+AllTrim(::oSQLEmpresas:telefono1) FONT ::aFonts[1] SIZE 8
  UTILPDF ::oUtil 3.30,6.50 SAY allTrim(::oSQLEmpresas:email) FONT ::aFonts[1] SIZE 8

  UTILPDF ::oUtil 3.97,1.10 SAY "R.F.C. "+AllTrim(::oSQLFacturas:RFC_CLIENTE) FONT ::aFonts[2] SIZE 11
  UTILPDF ::oUtil 3.97,6.20 SAY AllTrim(::oSQLFacturas:NOM_CLIENTE) FONT ::aFonts[5] SIZE 10

  UTILPDF ::oUtil 4.50,1.20 SAY AllTrim(cDomCliente) FONT ::aFonts[1] SIZE 10
  UTILPDF ::oUtil 4.85,1.20 SAY AllTrim(cColCliente) FONT ::aFonts[1] SIZE 10
  UTILPDF ::oUtil 5.20,1.20 SAY AllTrim(cMunCliente) FONT ::aFonts[1] SIZE 10
  UTILPDF ::oUtil 5.55,1.20 SAY AllTrim(cEdoCliente) FONT ::aFonts[1] SIZE 10

  IF ::cFolioTicket!=NIL
     IF !Empty(::cFolioTicket)
        UTILPDF ::oUtil 5.65, 12.00 SAY "FOLIO:" FONT ::aFonts[6] SIZE 7
        UTILPDF ::oUtil 5.65, 13.30 SAY ::cFolioTicket FONT ::aFonts[6] SIZE 7
     ENDIF
  ENDIF

  UTILPDF ::oUtil 6.55-0.42, 0.60 SAY "CLAVE" FONT ::aFonts[2] SIZE 8
  UTILPDF ::oUtil 6.55-0.42, 2.80 SAY "UNID" FONT ::aFonts[2] SIZE 8
  UTILPDF ::oUtil 6.55-0.42, 4.10 SAY "DESCRIPCION DEL CONCEPTO" FONT ::aFonts[2] SIZE 10
  UTILPDF ::oUtil 6.55-0.42,13.65 SAY "CANTID" FONT ::aFonts[2] SIZE 9
  UTILPDF ::oUtil 6.55-0.42,15.70 SAY "PRECIO" FONT ::aFonts[2] SIZE 10
  UTILPDF ::oUtil 6.55-0.42,17.55 SAY "DESCTO" FONT ::aFonts[2] SIZE 9
  UTILPDF ::oUtil 6.55-0.42,19.20 SAY "IMPORTE" FONT ::aFonts[2] SIZE 10

RETURN NIL

*********************************************************************
METHOD Foot_Remision CLASS TRemisionPDF
*********************************************************************
  LOCAL nLineaHorz,nLinea,cLetras,cTexto,cSello,nStart,nSubTotal,nDescuento

  cLetras:= Num2Letras( ::oSQLFacturas:TOTAL )
  nLinea:= 23.5

  nStart:= nLinea
  UTILPDF ::oUtil BOX nLinea,0.50 TO nLinea+0.5,18.45 FILLRGB (201/255),(201/255),(201/255)
  UTILPDF ::oUtil BOX nLinea,18.50 TO nLinea+0.5,21 FILLRGB (132/255),(160/255),(176/255)

  nLinea:= nLinea+0.35

  UTILPDF ::oUtil nLinea,  0.60 SAY cLetras FONT ::aFonts[2] SIZE 7
  UTILPDF ::oUtil nLinea, 16.70 SAY "Sumatoria" FONT ::aFonts[2] SIZE 9

  ::CMSAYRECT(nLinea-0.27, 18.00, Transform(::nTotSumatoria,'9,999,999.99'), ;
                  ::aFonts[2],10,,,,,nLinea-0.27,18.00,nLinea-0.3,20.90,2)

  nLinea:= nLinea+0.65
  UTILPDF ::oUtil nLinea-0.18, 16.70 SAY "Descuento" FONT ::aFonts[2] SIZE 9
  IF ::oSQLFacturas:tipo_comprobante!='NC'
     UTILPDF ::oUtil nLinea,  1.00 SAY "Favor de realizar su pago poniendo como referencia su Número de Cliente" ;
             FONT ::aFonts[2] SIZE 7 COLOR RGB 86/255,86/255,86/255
     UTILPDF ::oUtil nLinea+0.30, 1.00 SAY "BANCOMER:" FONT ::aFonts[2] SIZE 7 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil nLinea+0.30, 3.50 SAY "NOMBRE" FONT ::aFonts[2] SIZE 8 COLOR RGB 137/255,58/255,39/255
     UTILPDF ::oUtil nLinea+0.60, 3.50 SAY "CUENTA:" FONT ::aFonts[2] SIZE 8 COLOR RGB 137/255,58/255,39/255
     UTILPDF ::oUtil nLinea+0.90, 3.50 SAY "CLABE:" FONT ::aFonts[2] SIZE 8 COLOR RGB 137/255,58/255,39/255

     UTILPDF ::oUtil nLinea+0.30, 4.75 SAY "LUIS DONALDO MORENO ESQUINCA" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil nLinea+0.60, 4.75 SAY "047 265 8917  SUC 4785" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255
     UTILPDF ::oUtil nLinea+0.90, 4.75 SAY "0121 0000 4726 5891 71" FONT ::aFonts[2] SIZE 8 COLOR RGB 0/255,0/255,0/255
  ENDIF

  /*
  UTILPDF ::oUtil nLinea,  1.00 SAY "Favor de realizar su pago a nombre de GUTEMBER MORENO LAZARO" ;
          FONT ::aFonts[5] SIZE 10 COLOR RGB 86/255,86/255,86/255

  UTILPDF ::oUtil nLinea+0.38, 1.00 SAY "poniendo como referencia su Número de Cliente" ;
          FONT ::aFonts[5] SIZE 10 COLOR RGB 86/255,86/255,86/255
  UTILPDF ::oUtil nLinea+0.80, 1.00 SAY "B A N C O M E R" FONT ::aFonts[5] SIZE 9 COLOR RGB 86/255,86/255,86/255
  UTILPDF ::oUtil nLinea+1.20, 1.00 SAY "CUENTA:" FONT ::aFonts[5] SIZE 9 COLOR RGB 86/255,86/255,86/255
  UTILPDF ::oUtil nLinea+1.60, 1.00 SAY "CLABE.:" FONT ::aFonts[5] SIZE 9 COLOR RGB 86/255,86/255,86/255
  UTILPDF ::oUtil nLinea+1.20, 2.80 SAY "0108217351" FONT ::aFonts[2] SIZE 11 COLOR RGB 50/255,50/255,50/255
  UTILPDF ::oUtil nLinea+1.60, 2.80 SAY "012100001082173512" FONT ::aFonts[2] SIZE 11 COLOR RGB 50/255,50/255,50/255
  */
  UTILPDF ::oUtil LINEA nLinea,16.50 TO nLinea,21 WITDH 0.3

  ::CMSAYRECT(nLinea-0.40, 18.00, Transform(::nTotDescuento,'9,999,999.99'), ;
                  ::aFonts[2],10,,,,,nLinea-0.40,18.00,nLinea-0.3,20.90,2)

  nLinea:= nLinea+0.47
  UTILPDF ::oUtil nLinea-0.15, 16.70 SAY "I.V.A." FONT ::aFonts[2] SIZE 9
  UTILPDF ::oUtil LINEA nLinea,16.50 TO nLinea,21 WITDH 0.3

  ::CMSAYRECT(nLinea-0.40, 18.00, Transform(::nTotIva,'9,999,999.99'), ;
                  ::aFonts[2],10,,,,,nLinea-0.40,18.00,nLinea-0.3,20.90,2)

  UTILPDF ::oUtil BOX nLinea+0.03,16.60 TO nLinea+0.48,21.00 FILLRGB (201/255),(201/255),(201/255)

  nLinea:= nLinea+0.47

  UTILPDF ::oUtil nLinea-0.15, 16.70 SAY "T o t a l" FONT ::aFonts[2] SIZE 9
  UTILPDF ::oUtil LINEA nLinea,16.50 TO nLinea,21 WITDH 0.5

  ::CMSAYRECT(nLinea-0.40, 18.00, Transform(::nTotGeneral,'9,999,999.99'), ;
                  ::aFonts[2],10,,,,,nLinea-0.40,18.00,nLinea-0.3,20.90,2)

  UTILPDF ::oUtil LINEA nStart,18.50 TO nLinea,18.50 WITDH 0.5

RETURN Nil

*******************************************************************************
/* Reseteamos valores */
*******************************************************************************
METHOD ReseteaLinea() CLASS TRemisionPDF
   ::nLinea:= 10.5 // Comenzamos de nuevo lineas de factura
Return Nil

//------------------------------------------------------------------------------
// Subtotal (sin IVA, antes de descuento) de una partida de remision. Lo usan el
// PDF, la lista y la edicion de remisiones.
// Ticket de SIA: el SUBTOTAL que mando SIA, tal cual. Volver a multiplicar
// cantidad * precio (ya redondeado) daba centavos de diferencia contra el total
// (5,140 remisiones de MOEL revisadas 2026-12-19: con SUBTOTAL cuadran todas).
// Descuento capturado a mano (descto1 > 0; SIA graba 0): ahi el subtotal puede
// venir ya con el descuento restado, se usa cantidad * precio.
//------------------------------------------------------------------------------
FUNCTION RemisionSubtotalLinea( oDS )

   LOCAL nSubtotal := oDS:subtotal
   LOCAL nDescto1  := oDS:descto1

   IF HB_ISNUMERIC( nSubtotal ) .AND. nSubtotal <> 0 .AND. ;
      ! ( HB_ISNUMERIC( nDescto1 ) .AND. nDescto1 > 0 )
      RETURN nSubtotal
   ENDIF

   IF HB_ISNUMERIC( oDS:cantidad ) .AND. HB_ISNUMERIC( oDS:precio )
      RETURN oDS:cantidad * oDS:precio
   ENDIF

RETURN 0
