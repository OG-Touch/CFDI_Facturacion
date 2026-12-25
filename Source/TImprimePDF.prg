#include "hbclass.ch"
#include "harupdf.ch"
#include "common.ch"
#include "tutilpdf.ch"
#include "hbzebra.ch"
#include "Xailer.ch"

/*
******************************************************************************
Clase TIMPRIMEPDF
Nos permite generar ficheros pdf a traves de la libreria Hairu.
Esta clase nos provee la facilidad de trabajar con cms.
******************************************************************************
*/
CLASS TImprimePDF

     DATA pPdf                  // Pointer
     DATA aPages                // Array Pages creates
     DATA Page_Active           // Page active
     DATA PointToInch INIT 72
     DATA Font_Active           // Font Active
     DATA nSpace_Separator   INIT 0.5
     DATA nEndLine              // Fin de la ultima linea
     DATA nLinea INIT 1
     DATA nFila  INIT 1
     DATA oUtil
     DATA cFontDefault INIT "Helvetica"
     DATA cFileName    INIT "tgtk.pdf"
     DATA aFonts
     DATA aEncodings
     DATA cEncoding   INIT "ISO8859-15"
     DATA lUTF8toISO  INIT .F.     // Esta versi√≥n de HARU no tiene soporte de UTF8, hacemos conversion automaticamente del texto a imprimir
     DATA def_font

     METHOD New( cFile ) CONSTRUCTOR
     METHOD Init( cFile ) INLINE ::New( cFile )

     MESSAGE Date      METHOD _DateTime( nLinea, nFila )
     MESSAGE MesFecha  METHOD _MesFecha_( dDate )

     METHOD SaveAs( cFileToSave )  INLINE HPDF_SaveToFile( ::pPdf, cFileToSave )
     METHOD SetCompresion( cMode ) INLINE HPDF_SetCompressionMode( ::pPdf, cMode )

     METHOD AddPage()
     METHOD PageSetSize( nSize, nDirection ) INLINE HPDF_Page_SetSize( ::Page_Active, nSize, nDirection )
     METHOD GetPageHeight() INLINE HPDF_Page_GetHeight( ::Page_Active )
     METHOD GetPageWidth()  INLINE HPDF_Page_GetWidth( ::Page_Active )
     METHOD GetFontSize()   INLINE HPDF_PAGE_GETCURRENTFONTSIZE( ::Page_Active )
     METHOD GetFontName()   INLINE HPDF_Font_GetFontName( ::Font_Active )

     METHOD SetFontSize( nSize )
     METHOD SetFont( cFontName, nSize, cEncoding  )

     METHOD CMSAY( nRowCms, nColCms, cText, nSize )
     METHOD CMS2POINTS( nCms )
     METHOD POINTS2CMS( nPoints )
     METHOD Rectangle( nTop, nLeft, nRight, nBottom )
     METHOD SetRgbStroke( nRed, nGreen, nBlue ) INLINE HPDF_Page_SetRGBStroke( ::page_active, nRed, nGreen, nBlue)
     METHOD SetRgbFill( nRed, nGreen, nBlue  )  INLINE HPDF_Page_SetRGBFill( ::Page_Active, nRed, nGreen, nBlue) // 0 ... 1
     METHOD PageFill()                          INLINE HPDF_Page_Fill( ::Page_Active )
     METHOD PageFillStroke()                    INLINE HPDF_Page_FillStroke( ::Page_Active )
     METHOD PageStroke()                        INLINE HPDF_Page_Stroke( ::Page_Active )

     METHOD Separator( nJump )
     METHOD CompLinea( nSuma )
     METHOD SetPortrait()  INLINE ( ::PageSetSize( HPDF_PAGE_SIZE_A4, HPDF_PAGE_PORTRAIT ),;
                                    ::nEndLine := ::POINTS2CMS( ::GetPageHeight() ) )
     METHOD SetLandScape()  INLINE ( ::PageSetSize( HPDF_PAGE_SIZE_A4, HPDF_PAGE_LANDSCAPE ),;
                                    ::nEndLine := ::POINTS2CMS( ::GetPageHeight() ) )

     //Methods Destructores
     METHOD End( lPageCount )

     METHOD PageCount()
     MESSAGE Eject     METHOD __Eject()
     METHOD SetLineWidth( nWidth ) INLINE HPDF_Page_SetLineWidth( ::Page_Active, nWidth )

     METHOD GSave()    INLINE  HPDF_Page_GSave( ::Page_Active )  // Save the current graphic state
     METHOD GRestore() INLINE  HPDF_Page_GRestore( ::Page_Active )  // Restore graphic state

     METHOD LoadImagePng( cFileImage ) INLINE HPDF_LoadPngImageFromFile( ::pPdf, cFileImage )
     METHOD LoadImageJpg( cFileImage ) INLINE HPDF_LoadJpegImageFromFile( ::pPdf, cFileImage )
     METHOD ImageGetWidth( pImage )  INLINE HPDF_Image_GetWidth( pImage )
     METHOD ImageGetHeight( pImage ) INLINE HPDF_Image_GetHeight( pImage )
     METHOD DrawImage( pImage, x, y, nWidth, nHeight )
     METHOD DrawQR( cCodeQR, x, y, nWidth, nHeight )
     METHOD UseUTF() INLINE HPDF_UseUTFEncodings( ::pPdf )
     METHOD Line( nTop, nLeft, nBottom, nRight, nWitdh, nRed, nGreen, nBlue )
     METHOD SetEncoder( cEncoding ) INLINE HPDF_SetCurrentEncoder  ( ::pPdf, cEncoding )
     Method LoadTTF( cFont )  INLINE HPDF_LoadTTFontFromFile ( ::pPdf, "/home/rafa/pol/fonts/"+cFont +".ttf", HPDF_TRUE)
     METHOD CMSAYRECT(nRowCms, nColCms, cText, cFont, nSize, nRed, nGreen, nBlue, nAngle, nTop, nLeft, nBottom, nRight, nJustify)
     METHOD CreateFonts()

   END CLASS

//------------------------------------------------------------------------------
METHOD New( cFile ) CLASS TImprimePDF

    ::CreateFonts()

    ::pPdf := HPDF_New()
    IF !hb_isPointer( ::pPdf )
       AvisoGrande( "EL Documento PDF no puede ser creado!")
       RETURN NIL
    ENDIF
    HPDF_UseUTFEncodings( ::pPdf )
    ::aPages := {}
    ::AddPage()         // Crea pagina para imprimir
    ::oUtil:= TUtilPdf():New( Self )
    ::cFileName := cFile

    IF Hb_fileExists( ::cFileName )
       FErase( ::cFileName )
    ENDIF

RETURN Self

//------------------------------------------------------------------------------
METHOD CreateFonts() CLASS TImprimePDF

    ::aFonts  := { ;
                     "Courier",                  ; // 1
                     "Courier-Bold",             ; // 2
                     "Courier-Oblique",          ; // 3
                     "Courier-BoldOblique",      ; // 4
                     "Helvetica",                ; // 5
                     "Helvetica-Bold",           ; // 6
                     "Helvetica-Oblique",        ; // 7
                     "Helvetica-BoldOblique",    ; // 8
                     "Times-Roman",              ; // 9
                     "Times-Bold",               ; // 10
                     "Times-Italic",             ; // 11
                     "Times-BoldItalic",         ; // 12
                     "Symbol",                   ; // 13
                     "ZapfDingbats" ;
                   }

   ::aEncodings := { ;
                      "StandardEncoding",;
                      "MacRomanEncoding",;
                      "WinAnsiEncoding", ;
                      "ISO8859-2",       ;
                      "ISO8859-3",       ;
                      "ISO8859-4",       ;
                      "ISO8859-5",       ;
                      "ISO8859-9",       ;
                      "ISO8859-10",      ;
                      "ISO8859-13",      ;
                      "ISO8859-14",      ;
                      "ISO8859-15",      ;
                      "ISO8859-16",      ;
                      "CP1250",          ;
                      "CP1251",          ;
                      "CP1252",          ;
                      "CP1254",          ;
                      "CP1257",          ;
                      "KOI8-R",          ;
                      "Symbol-Set",      ;
                      "ZapfDingbats-Set" }

RETURN NIL

//------------------------------------------------------------------------------
METHOD End( lPageCount ) CLASS TIMPRIMEPDF
   LOCAL cErrorMsg,cPath,cName,cExt,cDrive

   DEFAULT lPageCount TO .F.

   if lPageCount
      ::PageCount(  )
   endif
   hb_FNameSplit( RTrim(::cFileName), @cPath, @cName, @cExt, @cDrive )
   /*
   AvisoGrande( "cPath: "+cPath+CRLF+ ;
            "cName: "+cName+CRLF+ ;
            "cExt: " +cExt +CRLF+;
            "cDrive: "+cDrive+CRLF+;
            ::cFileName )
   */
   IF HPDF_SaveToFile( ::pPdf, ::cFileName ) != 0
      cErrorMsg:= hb_HPDF_GetErrorString( HPDF_GetError( ::pPdf ) ) + CRLF + ;
                  "Verifique la ruta: "+cPath + CRLF+::cFileName + CRLF+ ;
                  "Û que el Logotipo de la empresa exista! <bitmaps\logo.jpg>"
      AvisoGrande(cErrorMsg)
   ENDIF
   HPDF_Free( ::pPdf )

RETURN NIL

//------------------------------------------------------------------------------
METHOD AddPage() CLASS TIMPRIMEPDF
    LOCAL font_name, hFont

    ::Page_Active := HPDF_AddPage( ::pPdf )

    HPDF_Page_SetSize( ::Page_Active, HPDF_PAGE_SIZE_LETTER, HPDF_PAGE_PORTRAIT )
    HPDF_Page_SetFontAndSize( ::Page_Active, HPDF_GetFont( ::pPdf, "Helvetica" ), 10 )

    AADD( ::aPages, ::Page_Active )

    ::nEndLine := ::POINTS2CMS( ::GetPageHeight() )

RETURN ::Page_Active

//------------------------------------------------------------------------------
METHOD CMSAY( nRowCms, nColCms, cText, cFont, nSize, nRed, nGreen, nBlue, nAngle ) CLASS TIMPRIMEPDF
    Local uFont := ::GetFontName()
    Local uSize := ::GetFontSize()
    Local nRad1

    DEFAULT nRed TO 0 , nGreen TO 0 , nBlue TO 0

    if ::lUTF8toISO
       cText := hb_UTF8ToStr( cText )
    endif

    ::GSave()

    if !empty( cFont  ) .OR. !empty( nSize )
       ::SetFont( cFont, nSize )
    endif

    HPDF_Page_BeginText( ::Page_Active )

     if !empty( nAngle  )
        nRad1 := nAngle / 180 * 3.141592
        HPDF_Page_SetTextMatrix( ::Page_Active, cos(nRad1), sin(nRad1), -sin(nRad1), cos(nRad1), ::CMS2POINTS( nColCms ), ::GetPageHeight() - ::CMS2POINTS( nRowCms ) )
     else
        HPDF_Page_MoveTextPos(::Page_Active , ::CMS2POINTS( nColCms ), ::GetPageHeight() - ::CMS2POINTS( nRowCms ))
     endif

     HPDF_Page_SetRGBFill( ::Page_Active, nRed, nGreen, nBlue) // 0 ... 1
     HPDF_Page_ShowText(::Page_Active, cText )
     HPDF_Page_EndText( ::Page_Active )
     ::GRestore()

RETURN NIL

//------------------------------------------------------------------------------
METHOD CMSAYRECT(nRowCms, nColCms, cText, cFont, nSize, nRed, nGreen, nBlue, nAngle, nTop, nLeft, nBottom, nRight, nJustify) CLASS TIMPRIMEPDF
    Local uFont := ::GetFontName()
    Local uSize := ::GetFontSize()
    Local nRad1
    Local rect := Array( 4 )

    rect[ rLEFT   ] := ::CMS2POINTS( nLeft )
    rect[ rTOP    ] := ::GetPageHeight() - ::CMS2POINTS( nTop )
    rect[ rRIGHT  ] := ::CMS2POINTS( nRight )
    rect[ rBOTTOM ] := ::GetPageHeight() - ::CMS2POINTS( nBottom )

    DEFAULT nRed TO 0 , nGreen TO 0 , nBlue TO 0

    if ::lUTF8toISO
       cText :=hb_UTF8ToStr( cText )
    endif

    ::GSave()
    if !empty( cFont  ) .OR. !empty( nSize )
       ::SetFont( cFont, nSize )
    endif

    HPDF_Page_BeginText( ::Page_Active )

     if !empty( nAngle  )
        nRad1 := nAngle / 180 * 3.141592
        HPDF_Page_SetTextMatrix( ::Page_Active, ;
                                 cos(nRad1), sin(nRad1), -sin(nRad1), cos(nRad1), ;
                                 ::CMS2POINTS( nColCms ), ;
                                 ::GetPageHeight() - ::CMS2POINTS( nRowCms ) )
     else
        HPDF_Page_MoveTextPos(::Page_Active , ::CMS2POINTS( nColCms ), ::GetPageHeight() - ::CMS2POINTS( nRowCms ))
     endif

     HPDF_Page_SetRGBFill( ::Page_Active, nRed, nGreen, nBlue) // 0 ... 1
     DO CASE
        CASE nJustify == 1 // LEFT
              HPDF_Page_TextRect( ::Page_Active, rect[ rLEFT ], rect[ rTOP ], rect[ rRIGHT ], ;
                                  rect[ rBOTTOM ], cText,HPDF_TALIGN_LEFT, NIL)
        CASE nJustify == 2 // RIGHT
              HPDF_Page_TextRect( ::Page_Active, rect[ rLEFT ], rect[ rTOP ], rect[ rRIGHT ], ;
                                  rect[ rBOTTOM ], cText, HPDF_TALIGN_RIGHT, NIL)
        CASE nJustify == 3 // CENTER
              HPDF_Page_TextRect( ::Page_Active, rect[ rLEFT ], rect[ rTOP ], rect[ rRIGHT ], ;
                                  rect[ rBOTTOM ], cText, HPDF_TALIGN_CENTER, NIL)
     ENDCASE
     HPDF_Page_EndText( ::Page_Active )
     ::GRestore()

RETURN NIL

//------------------------------------------------------------------------------
METHOD Rectangle( nTop, nLeft, nBottom, nRight ) CLASS TIMPRIMEPDF
    Local rect := Array( 4 )

    rect[ rLEFT   ] := ::CMS2POINTS( nLeft )
    rect[ rTOP    ] := ::GetPageHeight() - ::CMS2POINTS( nTop )
    rect[ rRIGHT  ] := ::CMS2POINTS( nRight )
    rect[ rBOTTOM ] := ::GetPageHeight() - ::CMS2POINTS( nBottom )

    HPDF_Page_SetLineCap( ::Page_Active, HPDF_ROUND_END)
    HPDF_Page_Rectangle( ::Page_Active, rect[ rLEFT ], rect[ rBOTTOM ], rect[ rRIGHT ] - rect[ rLEFT ], ;
                                        rect[ rTOP ] - rect[ rBOTTOM ] )

   RETURN NIL

//------------------------------------------------------------------------------
METHOD Line( nTop, nLeft, nBottom, nRight, nWitdh, nRed, nGreen, nBlue ) CLASS TIMPRIMEPDF
    Local rect := Array( 4 )

    rect[ rLEFT   ] := ::CMS2POINTS( nLeft )
    rect[ rTOP    ] := ::GetPageHeight() - ::CMS2POINTS( nTop )
    rect[ rRIGHT  ] := ::CMS2POINTS( nRight )
    rect[ rBOTTOM ] := ::GetPageHeight() - ::CMS2POINTS( nBottom )

    HPDF_Page_MoveTo( ::Page_Active, rect[ rLEFT   ] , rect[ rTOP ] )
    HPDF_Page_LineTo( ::Page_Active, rect[ rRIGHT  ],  rect[ rBOTTOM ])

    ::PageStroke()

   RETURN NIL

//------------------------------------------------------------------------------
METHOD DrawImage( pImage, x, y, nWidth, nHeight )  CLASS TIMPRIMEPDF

    x := ::GetPageHeight() - ::CMS2POINTS( x )
    y := ::CMS2POINTS( y )

    if empty( nWidth )
       nWidth := ::ImageGetWidth( pImage )
    else
       nWidth := ::CMS2POINTS( nWidth )
    endif

    if empty( nHeight )
       nHeight := ::ImageGetHeight( pImage )
    else
       nHeight := ::CMS2POINTS( nHeight  )
    endif

    //Nota: Restamos la mitad del alto para obtener la posicion real de X
    x -= nHeight

    HPDF_Page_DrawImage( ::Page_Active, pImage, y, x, nWidth, nHeight )

RETURN NIL


//------------------------------------------------------------------------------
METHOD DrawQR( cCodeQR,  nTop, nLeft, nBottom, nRight  )  CLASS TIMPRIMEPDF
   LOCAL rect := Array( 4 )
   LOCAL hZebra

   rect[ rLEFT   ] := ::CMS2POINTS( nLeft )
   rect[ rTOP    ] := ::GetPageHeight() - ::CMS2POINTS( nTop )
   rect[ rRIGHT  ] := ::CMS2POINTS( nRight )
   rect[ rBOTTOM ] := ::GetPageHeight() - ::CMS2POINTS( nBottom )

   hZebra:= hb_zebra_create_qrcode( cCodeQR, NIL )

   IF hb_isPointer(hZebra)
      IF hb_zebra_geterror( hZebra ) == 0
         IF hb_zebra_geterror( hZebra ) != 0
            AvisoGrande( "ERROR ZEBRA: "+AllTrim(Str(HB_ZEBRA_ERROR_INVALIDZEBRA)) )
            RETURN NIL
         ENDIF
         hb_zebra_draw( hZebra, ;
                  {| x, y, w, h | HPDF_Page_Rectangle( ::Page_Active, x, y, w, h ) }, ;
                                   rect[ rLEFT ], rect[ rBOTTOM ], 2.25, 2.25 )
         HPDF_Page_Fill( ::Page_Active )
      ELSE
         AvisoGrande( hb_zebra_geterror( hZebra ), "hb_zebra_geterror" )
      ENDIF
      hb_zebra_destroy( hZebra )
   ELSE
      AvisoGrande( "CÛdigo QR invalido", "hb_zebra_create_qrcode" )
   ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD SetFont( cFontName, nSize, cEncoding  ) CLASS TIMPRIMEPDF
    LOCAL font_name, hFont

    DEFAULT cEncoding  TO ::cEncoding , nSize TO 10

    IF At( ".ttf", cFontName ) > 0
       cFontName:= StrTran( cFontName, "\", "/" )
       ::Font_Active := HPDF_LoadTTFontFromFile( ::pPdf, cFontName, HPDF_TRUE )
    ELSE
       ::Font_Active := HPDF_GetFont( ::pPdf, cFontName, cEncoding  )
    ENDIF
    if !empty( nSize )
       ::SetFontSize( nSize )
    endif

   RETURN NIL

//------------------------------------------------------------------------------
METHOD SetFontSize( nSize ) CLASS TIMPRIMEPDF
    HPDF_Page_SetFontAndSize( ::Page_Active, ::Font_Active, nSize )
   RETURN NIL

//------------------------------------------------------------------------------
METHOD CMS2POINTS( nCms ) CLASS TIMPRIMEPDF
   RETURN ( nCms/2.54*::PointToInch )

//------------------------------------------------------------------------------
METHOD POINTS2CMS( nPoints ) CLASS TIMPRIMEPDF
   RETURN ( nPoints / ::PointToInch * 2.54 )

*******************************************************************************
/* Funcion que nos comprueba si tenemos que realizar una pagina nueva
El salto de pagina se produce cuando la Linea sobrepasa la dimension
fisica de la hoja en vertical.
Esto nos da como resultado usar cualquier tipo de papel sin complicaciones.
Si salta pagina devuelve .T. , sino .F.
*/
*******************************************************************************
METHOD CompLinea( nSuma ) CLASS TIMPRIMEPDF
        Static nPage := 1

        DEFAULT nSuma TO 0

        IF ::nLinea > ( ::nEndLine + nSuma  )
           ::Addpage()  // Add page to document
           ::nLinea := 1
           Return .T.
        ENDIF

   Return .F.

//------------------------------------------------------------------------------
METHOD Separator( nSpace , nSuma ) CLASS TIMPRIMEPDF
   Local lRet

   if Empty( nSpace ) /* Si no paso espacio, por defecto */
       nSpace := ::nSpace_Separator
   endif

   ::nLinea += nSpace
   lRet := ::CompLinea( nSuma )  // Retorna si se ha producido salto de pagina

   Return lRet

//------------------------------------------------------------------------------
METHOD PageCount( )  CLASS TIMPRIMEPDF
    Local x
    Local nFilesLong := Len( ::aPages )
    Local nHojas := nFilesLong
    Local nEndCol
    Local nEndLine
    Local cInfo_Page

    if nFilesLong <= 1  // Solamente una pagina, Si hay copia son X Copias
       Return Nil
    endif

    FOR x := 1 TO  nFilesLong
       ::Page_Active := ::aPages[ x ]
       nEndCol   := ::Points2Cms( ::GetPageWidth() )  - 3
       nEndLine  := ::POINTS2CMS( ::GetPageHeight() ) - 1
       cInfo_Page := "Hoja " + Alltrim( Str( x ) ) +" de " + Alltrim( Str( nFilesLong ) )
       ::CMSAY( nEndLine +.5, nEndCol, cInfo_Page, "Courier" )
    NEXT

   Return NIl

//------------------------------------------------------------------------------
METHOD __Eject() CLASS TIMPRIMEPDF
      ::AddPage()
   RETURN NIL

//------------------------------------------------------------------------------
METHOD _DateTime( nLinea, nFila ) CLASS TIMPRIMEPDF

   DEFAULT nLinea TO 0.5
   DEFAULT nFila  TO 15

   UTILPDF Self:oUtil nLinea,nFila SAY "Fecha: " + DTOC( Date() )+" Hora: "+ Time() FONT ::aFonts[2] SIZE 8

   Return Self

//------------------------------------------------------------------------------
METHOD _MesFecha_( dDate ) CLASS TIMPRIMEPDF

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
      OTHERWISE
        cMes := "Incorrecto"
   ENDCASE
   Return  cMes