/*-----------------------------------------------------------------------------
 Print Preview Window State
-----------------------------------------------------------------------------*/
#define PWS_MINIMIZED       0     // Minimized
#define PWS_MAXIMIZED       1     // Maximized - Default
#define PWS_NORMAL          2     // Normal
#define PWS_NORMALCENTERED  3     // Normal centered (Only Width and Height required)
#define PWS_AUTO            4     // Saves and reuses the size and pos automaticaly

/*-----------------------------------------------------------------------------
 Coordinate system
-----------------------------------------------------------------------------*/
#define APS_LEFTTOP         0     // Left/Top coordinate system
#define APS_TOPLEFT         1     // Top/Left coordinate system

/*-----------------------------------------------------------------------------
 Watermark type
-----------------------------------------------------------------------------*/
#define AWM_NONE            0     // No Watermark
#define AWM_FOREGROUND      1     // Watermark is printed in foreground
#define AWM_BACKGROUND      2     // Watermark is printed in background

/*-----------------------------------------------------------------------------
 Devices
-----------------------------------------------------------------------------*/
#define DEV_PRINTER         1     // Printer
#define DEV_PREVIEW         2     // Printer with Print preview
#define DEV_PDFFILE         3     // Print to a PDF File
#define DEV_RESERVED        4     // Reserved for future use
#define DEV_EMFFILE         5     // Print to a serie of EMF files

/*-----------------------------------------------------------------------------
Possible error codes
-----------------------------------------------------------------------------*/
#define PSE_NOERROR          0         // No error
#define PSE_NOPRINTER        1         // No printer installed
#define PSE_DLLNOTLOADED     2         // Could not load DLL
#define PSE_NOTINITIALIZED   3         // Library not initialized
#define PSE_TIMEDOUT         5         // Beta version timed out

/*-----------------------------------------------------------------------------
 Misc. definitions
-----------------------------------------------------------------------------*/
#define APS_DEFAULT      -999          // Default value for Integer and Double parameters

/*-----------------------------------------------------------------------------
 Basic fonts definitions. Any other valid font is accepted
-----------------------------------------------------------------------------*/
#define APS_SYSTEM          "Courier New"     // System font
#define APS_COURIER         "Courier New"     // Courier new
#define APS_ARIAL           "Arial"           // Arial
#define APS_TIMES           "Times New Roman" // Times new roman
#define APS_DINGBATS        "WingDings"       // WingDings
#define APS_VERDANA         "Verdana"         // Verdana

/*-----------------------------------------------------------------------------
 Supported font styles definitions.
-----------------------------------------------------------------------------*/
#define APS_PLAIN           0     // Plain
#define APS_BOLD            1     // Bold
#define APS_ITALIC          2     // Italic
#define APS_UNDERLINE       4     // UnderLine
#define APS_STRIKEOUT       8     // StrikeOut
#define APS_BOLDITALIC      APS_BOLD + APS_ITALIC   // BoldItalic (Compatibility)

/*-----------------------------------------------------------------------------
 Text justification definitions                                         X,Y
-------------------------------------------------------------------------|---*/
#define APS_LEFT            0     // Text is left justified              PageScript
#define APS_RIGHT           1     // Text is right justified    PageScript
#define APS_CENTER          2     // Text is centered                PageScript
#define APS_DECIMAL         3     // Text is aligned on the decimal 9,999.99

/*-----------------------------------------------------------------------------
 Units of mesurement used to calculate position on the document
-----------------------------------------------------------------------------*/
#define APS_TEXT            0     // Unit is text coordinates (Row, Col)
#define APS_MILL            1     // Unit is millimeter
#define APS_CENT            2     // Unit is centimeter
#define APS_INCH            3     // Unit is inch
#define APS_PIXEL           4     // Unit is pixel
#define APS_PICA            5     // Unit is pica (6 picas per inch)
#define APS_POINT           6     // Unit is point (72 points per inch)
#define APS_TWIPS           7     // Unit is twips (1440 twips per inch)
#define APS_CLIP            8     // Unit is text coordinates (Row, Col) but compatible with PageScript for Clipper

/*-----------------------------------------------------------------------------
 Page orientation
-----------------------------------------------------------------------------*/
#define APS_PORTRAIT        1     // Print in portrait
#define APS_LANDSCAPE       2     // Print in landscape

/*-----------------------------------------------------------------------------
 BarCode types
-----------------------------------------------------------------------------*/
#define APS_BC39            1     // Code 3 of 9
#define APS_BC128           2     // Code 128 B

/*-----------------------------------------------------------------------------
 Basic colors supported. Corresponds to Clipper's. We're using negative
 values because we don't want to interfere with RGS values that are
 represented by a positive integer.
-----------------------------------------------------------------------------*/
#define APS_BLACK          -1     // Black
#define APS_BLUE           -2     // Dark blue
#define APS_GREEN          -3     // Dark green
#define APS_CYAN           -4     // Dark cyan
#define APS_RED            -5     // Dark red
#define APS_MAGENTA        -6     // Dark magenta
#define APS_BROWN          -7     // Brown (more orange than brown)
#define APS_PALEGRAY       -8     // Pale gray
#define APS_GRAY           -9     // Dark gray
#define APS_BBLUE         -10     // Bright blue
#define APS_BGREEN        -11     // Bright green
#define APS_BCYAN         -12     // Bright cyan
#define APS_BRED          -13     // Bright red
#define APS_BMAGENTA      -14     // Bright magenta
#define APS_YELLOW        -15     // Yellow
#define APS_WHITE         -16     // White
#define APS_NONE         -255     // Transparent (No color)

/*-----------------------------------------------------------------------------
 Supported patterns used in conjunction with the filling color
-----------------------------------------------------------------------------*/
#define APS_SOLID           0     // Û  Solid
#define APS_CLEAR           1     //    Clear (no color / transparent)
#define APS_BDIAGONAL       2     // \\ Backward diagonal
#define APS_FDIAGONAL       3     // // Forward diagonal
#define APS_CROSS           4     // ++ Cross
#define APS_DIAGCROSS       5     // XX Diagonal cross
#define APS_HORIZONTAL      6     // ÍÍ Horizontal
#define APS_VERTICAL        7     // ³³ Vertical


#xcommand @ <x1>, <y1>   [TO <x2>, <y2>]                   ;
                         BITMAP <bitmap>                   ;
                         [COLOR <color>]                   ;
                         [<del: DELETE>]                   ;
                         [<kr: KEEPRATIO>]                 ;
                         OF <oBmp>                         ;
                                                           ;
      => <oBmp>:Bitmap(<x1>, <y1>, <x2>, <y2>,                  ;
                  <bitmap>, <color>, <.del.>, <.kr.>)

#xcommand @ <x1>, <y1> [, <x2>, <y2>]                      ;
                         BITMAP <bitmap>                   ;
                         [COLOR <color>]                   ;
                         [<del: DELETE>]                   ;
                         [<kr: KEEPRATIO>]                 ;
                         OF <oBmp>                         ;
                                                           ;
      => <oBmp>:Bitmap(<x1>, <y1>, <x2>, <y2>,                  ;
                  <bitmap>, <color>, <.del.>, <.kr.>)


#xcommand @ <x1> ,<y1>   ELLIPSE [TO] <x2>, <y2>           ;
                         [THICKNESS <thick>]               ;
                         [COLOR <border>[,<fill>]]         ;
                         [PATTERN <pattern>]               ;
                         OF <oEllipse>                         ;
                                                           ;
      => <oEllipse>:Ellipse(<x1>, <y1>, <x2>, <y2>,                 ;
                   <thick>, <border>, <fill>, <pattern>)


#xcommand @ <x1>, <y1>   FRAME [TO] <x2>, <y2>             ;
                         [THICKNESS <thick>]               ;
                         [COLOR <border>[,<fill>]]         ;
                         [PATTERN <pattern>]               ;
                         OF <oFrame>                         ;
                                                           ;
      => <oFrame>:Frame(<x1>, <y1>, <x2>, <y2>,                   ;
                 <thick>, <border>, <fill>, <pattern>)


#xcommand @ <x1>, <y1>   LINE [TO] <x2>, <y2>              ;
                         [THICKNESS <thick>]               ;
                         [COLOR <color>]                   ;
                         OF <oLine>                         ;
                                                           ;
      => <oLine>:Line(<x1>, <y1>, <x2>, <y2>, <thick>, <color>)



#xcommand @ <x1>, <y1> TO <x2>, <y2>                       ;
                         TEXTBOX <Text>                    ;
                         [JUSTIFY <just>]                  ;
                         [FONT <font>]                     ;
                         [<point: POINT,SIZE> <psize>]     ;
                         [STYLE <style>]                   ;
                         [COLOR <textcol>[,<fillcol>]]     ;
                         [THICKNESS <thick>]               ;
                         OF <oTB>                         ;
                                                           ;
      => <oTB>:TextBox(<x1>, <y1>, <x2>, <y2>, <Text>, <just>, ;
                   <font>, <psize>, <style>, <textcol>,    ;
                   <fillcol>, <thick>)


#xcommand @ <x1>, <y1>, <x2>, <y2>                         ;
                         TEXTBOX <Text>                    ;
                         [JUSTIFY <just>]                  ;
                         [FONT <font>]                     ;
                         [<point: POINT,SIZE> <psize>]     ;
                         [STYLE <style>]                   ;
                         [COLOR <textcol>[,<fillcol>]]     ;
                         [THICKNESS <thick>]               ;
                         OF <oTB>                         ;
                                                           ;
      => <oTB>:TextBox(<x1>, <y1>, <x2>, <y2>, <Text>, <just>, ;
                   <font>, <psize>, <style>, <textcol>,    ;
                   <fillcol>, <thick>)


#xcommand @ <row>, <col> TEXTOUT <txtxpr>                  ;
                         [PICTURE <pic>]                   ;
                         [JUSTIFY <just>]                  ;
                         [FONT <font>]                     ;
                         [<point: POINT,SIZE> <psize>]     ;
                         [STYLE <style>]                   ;
                         [COLOR <color>[,<fill>]]          ;
                         [<rot: ANGLE, ROTATE> <angle>]    ;
                         OF <oTO>                         ;
                                                           ;
      => <oTO>:TextOut(<row>, <col>, <txtxpr>, <pic>, <just>,  ;
                   <font>, <psize>, <style>, <color>, <fill>, <angle>)
