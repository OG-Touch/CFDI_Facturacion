/*
 * Proyecto: CFDI
 * Fichero: TImprimePDF.prg
 * Descripción:
 * Autor:
 * Fecha: 24/11/2014
 */

#include "hbclass.ch"
#include "harupdf.ch"
#include "tutilpdf.ch"

#include "Xailer.ch"

MEMVAR oServer, oEmpresa, p_LectorPDF

FUNCTION Factura_Pdf( nId )
 Local oFactura

 p_LectorPDF:= ""

 WITH OBJECT oFactura := TFacturaPDF():Create()
      :New( nId, NIL, .F. )
      :Print()
      :End( .T. )
      /*
      if !empty( p_LectorPDF )
         hb_ProcessRun( p_LectorPDF + " "+ :Directory + :cFile + ".pdf" )
      else
        if "WINDOWS" $  Upper( Os()  )
            hb_ProcessRun( getEnv( "COMSPEC" ) + " /c " + " start " + :Directory + :cFile + ".pdf" )
        endif
      endif
      */
 END WITH

return nil

/*********************************************************************
Ejemplo de impresion de una factura.
*********************************************************************/
CLASS TFacturaPDF FROM TIMPRIMEPDF

    DATA nEndBody  INIT 23            // Limite donde tiene que llegar las lineas de la factura
    DATA lCabecera INIT .T.          // Cabecera en todas las paginas
    DATA lCopia,nVeces               // Si queremos copias
    DATA nCopies INIT 1              // y cuantas copias quiero del original
    DATA nID                         // ID que identifica a un albaran, factura, o compra
    DATA Directory   INIT "pdfs\"  // "./pdfs/"
    DATA cFile
    DATA nTotal INIT 0

    DATA oData
    DATA oSlave
    DATA oCliente

    METHOD Create( ) INLINE Self
    METHOD New( cFile )
    METHOD Reset()
    METHOD Print()
    METHOD Body()
    METHOD Plantilla( nLinea )

    METHOD Separator( nSpace, lBody )
    METHOD Headers()
    METHOD Footers() VIRTUAL
    METHOD CompLinea( nSuma )
    METHOD Lineas( nIdAlbaran )
    METHOD LineasFac()          VIRTUAL
    METHOD Copia()
    METHOD MEMO()
    METHOD CajaTotal()

ENDCLASS

*********************************************************************
METHOD New( nID, cFile, lCopia ) CLASS TFacturaPDF

  DEFAULT lCopia TO .F.

  ::lCopia := lCopia
  if ::lCopia
     ::nCopies += 1  // ::nCopies + 1 := El + 1 es por el original + nCopies
  endif
  if empty( cFile )
     cFile := "Factura_"+alltrim( hb_CStr(nID ) )
  endif
  ::cFile:= cFile
  ::nID  := nID

  // Super:New( ::Directory + ::cFile + ".pdf" )
  Super:New( cFile + ".pdf" )

RETURN Self

*********************************************************************
METHOD Print() CLASS TFacturaPDF

    ::Reset()
    ::Headers()
    ::Body()
    ::Footers()
    if ::lCopia
       ::Copia()
    endif

RETURN NIL

*********************************************************************
METHOD Headers() CLASS TFacturaPDF
*********************************************************************
  Local ctexto

  ::Plantilla()

  UTILPDF ::oUtil 0.5,14.6 IMAGE "./Bitmaps/logotipo.jpg" SIZE 6.5,2.55 JPG

  UTILPDF ::oUtil LINEA 4.75,0.5 TO 4.75,14.5
  UTILPDF ::oUtil LINEA 5.15,0.5 TO 5.15,14.5
  UTILPDF ::oUtil LINEA 5.55,0.5 TO 5.55,14.5  // up der hor
  UTILPDF ::oUtil LINEA 5.95,19.50 TO 5.95,14.50  // up der vert
  UTILPDF ::oUtil LINEA 6.35,10.54 TO 6.35,14.50
  UTILPDF ::oUtil LINEA 6.75,10.54 TO 6.75,14.50

RETURN NIL

*********************************************************************
METHOD Body() CLASS TFacturaPDF
*********************************************************************
   Local oAlbaran, oError, cQry

   ::nLinea := 10.5    // Comenzamos de nuevo lineas de albaran

   // Lineas de albaranes
   /*
   cQry := [ select id_albaran as idalbaran  from albaran  ] +;
           [ where  fk_idempresa=]  + hb_CStr( oEmpresa:IdEmpresa  ) + [ and  fk_factura = ]

   try
     oAlbaran    := oServer:Query()
   catch oError
     MsgAlert( oError:Description + hb_osnewline() + cQry, "Alerta" )
   end
   WHILE !oAlbaran:Eof()
         ::Lineas( oAlbaran:idalbaran )
         oAlbaran:Skip()
   END WHILE
   */

RETURN Nil

*********************************************************************
METHOD Plantilla( nLinea ) CLASS TFacturaPDF
*********************************************************************
   Local nFila := 1
   Local cTexto

   UTILPDF ::oUtil BOX 3.1,14.6 TO 3.6,21 STROKE SIZE 0.1 FILLRGB (171/255),(218/255),(248/255)
   UTILPDF ::oUtil BOX 3.85, 0.5 TO 4.35,14.3 STROKE SIZE 0.1 FILLRGB (171/255),(218/255),(248/255)

   UTILPDF ::oUtil BOX 6.9, 0.5  TO 7.35,2.4  STROKE SIZE 0.1 FILLRGB (171/255),(218/255),(248/255)
   UTILPDF ::oUtil BOX 6.9, 2.5  TO 7.35,4.25 STROKE SIZE 0.1 FILLRGB (171/255),(218/255),(248/255)
   UTILPDF ::oUtil BOX 6.9, 4.35 TO 7.35,14.4 STROKE SIZE 0.1 FILLRGB (171/255),(218/255),(248/255)
   UTILPDF ::oUtil BOX 6.9,14.55 TO 7.35,16.6 STROKE SIZE 0.1 FILLRGB (171/255),(218/255),(248/255)
   UTILPDF ::oUtil BOX 6.9,16.75 TO 7.35,18.85 STROKE SIZE 0.1 FILLRGB (171/255),(218/255),(248/255)
   UTILPDF ::oUtil BOX 6.9,18.95 TO 7.35,21.15 STROKE SIZE 0.1 FILLRGB (171/255),(218/255),(248/255)

Return nil

**********************************************************************************
METHOD Separator( nSpace, lBody ) CLASS TFacturaPDF
**********************************************************************************

   IF ::nLinea >= ::nEndBody
      ::Eject()
      ::nLinea := 10.5
      ::Headers()
      ::Footers()
   ELSEIF Super:Separator( nSpace )
      ::Headers()
      ::Footers()
   ENDIF

Return NIL

*******************************************************************************
   /* Funcion que nos comprueba si tenemos que realizar una pagina nueva
   nLinea > 26 Si es mayor de 26 cms ( A4 )
   nSuma  := La caja de total tiene el final de linea en la linea 27*/
*******************************************************************************
METHOD CompLinea( nSuma ) CLASS TFACTURAPDF

  DEFAULT nSuma TO 0

  IF ::nLinea >= ( 23.5 + nSuma )  .OR. ::nLinea < 5 // nLinea < 4 para la caja del total
     ::nLinea := 10.5
     ::AddPage()      // Nueva Pagina
     if ::lCabecera   // Si queremos cabecera en todas las paginas
        ::nLinea := 10.5
        ::Headers( )
        ::Footers()
     endif
     return .t.
  ENDIF

  Return .F.

*******************************************************************************
   /* Reseteamos valores */
*******************************************************************************
METHOD Reset() CLASS TFACTURAPDF

   ::nLinea := 10.5 // Comenzamos de nuevo lineas de albaran
   ::nTotal := 0  // Empezamos a totalizar

   Return Nil

*******************************************************************************
   /* Cuando es una copia Rev2 */
*******************************************************************************
METHOD Copia()  CLASS TFACTURAPDF
   Local oFont
   Local cCopia := "ALBARAN ES COPIA"

   if ::lCopia  //.AND. ::nVeces >= 2
      cCopia := "FACTURA ES COPIA"
      UTILPDF ::oUtil 28.5,1.5 ;    //.5,1
              SAY cCopia FONT ::aFonts[10] SIZE 52  COLOR RGB (200/255),(200/255),(200/255)
   endif

   return NIL

*******************************************************************************
   // Lineas de Albaran Cliente
*******************************************************************************
METHOD Lineas( nIdAlbaran ) CLASS TFACTURAPDF
   Local cQry
   static nAlbaran := 0

   cQry   := [ SELECT descripcion,cantidad,precio_u,precio_t FROM lineas_albaran where fk_idalbaran = ] + hb_CStr( nIdAlbaran ) +;
             [ and fk_idempresa=]  + hb_CStr( oEmpresa:IdEmpresa  )  + [ and seleccion=] // + ClipValue2SQL( ::lSeleccion ) + [ order by idlinea ]

   ::oSlave  := oServer:Query( cQry  )
   while !::oSlave:Eof()
         UTILPDF ::oUtil Self:nLinea,3.1 SAY ::oSlave:Descripcion FONT ::aFonts[1] SIZE 9
         if !Empty( ::oSlave:Cantidad )
             UTILPDF ::oUtil Self:nLinea,::nFila+9.4 SAY Str( ::oSlave:Cantidad,5 ) FONT ::aFonts[1] SIZE 9
         endif
         if !Empty( ::oSlave:Precio_U )
            UTILPDF ::oUtil Self:nLinea,Self:nFila+10.65 SAY Str( ::oSlave:Precio_U,10,2 ) FONT ::aFonts[1] SIZE 9
         endif
         if !Empty( ::oSlave:Precio_T )
             UTILPDF ::oUtil Self:nLinea,::nFila+12.9 SAY Str( ::oSlave:Precio_T,11,2 ) FONT ::aFonts[1] SIZE 9
            ::nTotal += ::oSlave:Precio_T
         endif
         ::nLinea += .5 ; ::CompLinea()
         ::oSlave:Skip()
   end while
   // La ultima linea no debe de ser visualizada.!!! Para factura( albaranes) Mirar
   // METHOD LineasFac()
   //17/06/2002
   ::nLinea += 0.25 ; ::CompLinea( )
   nAlbaran := 0 //11-07-02 Reinicializamos para el siguiente albaran.

RETURN NIL

*******************************************************************************
// Dibujamos caja del Total
*******************************************************************************
METHOD CajaTotal() CLASS TFACTURAPDF

  ::CompLinea( 1 )
  UTILPDF ::oUtil BOX ::nLinea,13.25 TO ::nLinea + 1,14.8
  UTILPDF ::oUtil BOX ::nLinea,14.8  TO ::nLinea + 1,19.5
  UTILPDF ::oUtil Self:nLinea+.6,13.4  SAY "Total"              FONT ::aFonts[2] SIZE 12
  UTILPDF ::oUtil Self:nLinea+.6,15.62 SAY Str( ::nTotal,11,2 ) FONT ::aFonts[2] SIZE 14

Return Nil

*******************************************************************************
* Impresion del MEMO de las descripciones ALbaran/ Factura
*******************************************************************************
METHOD MEMO( cText ) CLASS TFACTURAPDF

  Local cLinea,nLineas,oFont

  FOR nLineas := 1 TO  MLCOUNT( cText, 56 )  //53
      cLinea := MEMOLINE( cText, 56, nLineas )
      if ::lAlbaran
          UTILPDF ::oUtil Self:nLinea,2 SAY cLinea FONT ::aFonts[1]
      else
          UTILPDF ::oUtil Self:nLinea,3.2 SAY cLinea FONT ::aFonts[1]
      endif

      ::nLinea += .5 ; ::CompLinea( .5 )
  NEXT

Return NIL

*******************************************************************************
/* Fecha en Spanish para clipper 5.3 English */
*******************************************************************************
Static Func Fecha( dDate )
Local cMes
DO CASE
 CASE Month(dDate) == 1 ; cMes := "Enero"
 CASE Month(dDate) == 2 ; cMes := "Febrero"
 CASE Month(dDate) == 3 ; cMes := "Marzo"
 CASE Month(dDate) == 4 ; cMes := "Abril"
 CASE Month(dDate) == 5 ; cMes := "Mayo"
 CASE Month(dDate) == 6 ; cMes := "Junio"
 CASE Month(dDate) == 7 ; cMes := "Julio"
 CASE Month(dDate) == 8 ; cMes := "Agosto"
 CASE Month(dDate) == 9 ; cMes := "Septiembre"
 CASE Month(dDate) == 10; cMes := "Octubre"
 CASE Month(dDate) == 11; cMes := "Noviembre"
 CASE Month(dDate) == 12; cMes := "Diciembre"
ENDCASE
Return ( Str(Day(dDate),2)+" "+ cMes +" del "+Str(Year(dDate),4) )

*******************************************************************************
/* cValToChar( xVal ) */
*******************************************************************************
FUNCTION cValToChar( xVal )

   IF HB_ISSTRING( xVal )
      RETURN xVal
   ENDIF

   RETURN LTrim( HB_CStr( xVal ) )