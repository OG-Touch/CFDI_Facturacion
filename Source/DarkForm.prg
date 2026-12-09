/*
 * Proyecto: OreganoGourmet, Software para Restaurantes. ControlesMetro
 * Fichero: DarkForm.prg
 * Descripción: Efectio especial de sombra estilo windows 10
 * Autor: Gabriel Ornelas Mendoza
 * Fecha: 26/06/2012
 */

/*
 * ACTUALIZACION -- 02/09/2026 (Claude)
 *
 * Se agregan DOS propiedades nuevas para poder personalizar el "scrim"
 * (la capa oscura que se ve detras de un TDarkForm) SIN tocar el
 * comportamiento de nadie mas que ya usa esta clase base (por ejemplo
 * TFormGetPassword en TpvGetPasswordNew.prg):
 *
 *   PROPERTY nClrFondoOscuro   INIT clBlack   -- color de esa capa
 *   PROPERTY nAlphaFondoOscuro INIT 160       -- opacidad (0=invisible,
 *                                                255=solido/opaco)
 *
 * Los valores INIT son EXACTAMENTE los que ya estaban escritos a mano en
 * el Create() original (clBlack y 160), asi que cualquier form que ya
 * hereda de TDarkForm y no toca estas propiedades se ve identico a antes.
 * Un form nuevo (o uno existente) puede sobreescribirlas ANTES de que se
 * llame a ::Create() -- normalmente en su CreateForm(), justo antes de la
 * linea "::Create()" -- para cambiar el color y, con nAlphaFondoOscuro
 * := 255, volver la capa totalmente OPACA: como es un BitBlt en vivo del
 * escritorio real (ver CaptureBackground en el dump C de abajo) puesto
 * detras de un TForm con WS_EX_LAYERED, subir el alpha a 255 hace que
 * NO se vea nada de lo que hay detras (ni la ventana que estaba abierta,
 * ni el escritorio de Windows) -- se ve solo el color solido elegido.
 */

#include "Xailer.ch"
#include "Metro.ch"

CLASS TDarkForm FROM TForm

   PROPERTY nSlide         INIT 0
   PROPERTY nSlideTime     INIT 100
   PROPERTY oParentForm
   PROPERTY oFormFondo
   PROPERTY nClrFondoOscuro   INIT clBlack
   PROPERTY nAlphaFondoOscuro INIT 160

   DATA hBackground
   DATA lDesktop INIT .F.

   METHOD Create( oParent )
   METHOD Free()  INLINE IIF( !Empty( ::hBackground ), DeleteObject( ::hBackground ), ), ::Super:Free()
   METHOD Show()
   METHOD Close()
   METHOD SetFocus()
   METHOD CaptureBackground( nDark, nLeft, nTop, nWidth, nHeight )
   METHOD AnimateClose( nTime )

ENDCLASS

//------------------------------------------------------------------------------
METHOD Create( oParent ) CLASS TDarkForm

   UPDATE ::oParent TO oParent

   ::oParentForm := ::oParent
   WITH OBJECT ::oFormFondo := TForm()
      :OnCreate := {| oSender | oSender:ChangeExStyle( WS_EX_LAYERED, .T. ) }
      :OnLButtonDown := {|| ::Close() }
      :New( ::oParent )
      :nBorderStyle := bsNONE
      :nClrPane := ::nClrFondoOscuro
      :SetBounds( 0, 0, 0, 0 )
      :Show()
      SetLayeredWindowAttributes( :Handle, 0xffffff, ::nAlphaFondoOscuro, nOr( LWA_COLORKEY, LWA_ALPHA ) )
      MoveWindow( :Handle, 0, 0, :GetMonitor():nWidth, 0, .T. )
      :Redraw()
   END
   ::Super:Create( ::oFormFondo )

RETURN Self

//------------------------------------------------------------------------------
METHOD Show() CLASS TDarkForm
   LOCAL nDir := 0, oParent,lCenter,nDifW,nDifH,oScr

   DEFAULT lCenter TO ::lCentered

   oParent:= Application:oMainForm

   IF ::nSlide == aniCENTER
      nDir := AW_CENTER
   ELSE
      IF lAnd( ::nSlide, aniLEFT )
         nDir += AW_HOR_POSITIVE
      ENDIF
      IF lAnd( ::nSlide, aniRIGHT )
         nDir += AW_HOR_NEGATIVE
      ENDIF
      IF lAnd( ::nSlide, aniTOP )
         nDir += AW_VER_POSITIVE
      ENDIF
      IF lAnd( ::nSlide, aniBOTTOM )
         nDir += AW_VER_NEGATIVE
      ENDIF
   ENDIF
   IF ::lDesktop
      ::CaptureBackground(,1,2,3)
      MoveWindow( ::oFormFondo:Handle, 0, 0, ::GetMonitor():nWidth, ::GetMonitor():nHeight-25, .T. )
   ELSE
      ::CaptureBackground()
      MoveWindow( ::oFormFondo:Handle, 0, 0, ::GetMonitor():nWidth, ::GetMonitor():nHeight-25, .T. )
   ENDIF
   IF Empty( nDir ) .OR. !AnimateWindow( ::Handle, ::nSlideTime, nDir + AW_ACTIVATE )
      ::Super:Show()
   ENDIF
   IF lCenter
      nDifW := Max( (Application:oMainForm:nWidth - ::nWidth) / 2, 0 )
      nDifH := Max( (Application:oMainForm:nHeight - ::nHeight) / 2, 0 )
      ::nLeft := Application:oMainForm:nLeft + nDifW
      ::nTop := Application:oMainForm:nTop + nDifH
   ENDIF
   ::Redraw()
   ::Super:OnShow()

RETURN .T.

//------------------------------------------------------------------------------
METHOD Close() CLASS TDarkForm

   ::AnimateClose( ::nSlideTime, ::nSlide )
   ::OnClose()
   ::oFormFondo:Close()

RETURN ::Super:Close()

//------------------------------------------------------------------------------
METHOD SetFocus() CLASS TDarkForm
RETURN ::Super:SetFocus()


//------------------------------------------------------------------------------
#pragma BEGINDUMP

#define WINVER 0x0500

#include "Windows.h"
#include "Xailer.h"
#include "Gdip.h"

//------------------------------------------------------------------------------
XA_FUNC( ANIMATEWINDOW )
{
   hb_retl( AnimateWindow( (HWND) hb_parnl( 1 ), hb_parnl( 2 ), hb_parnl( 3 ) ) );
}

//------------------------------------------------------------------------------
HB_FUNC_STATIC( TDARKFORM_CAPTUREBACKGROUND )
{
   PHB_ITEM Self = hb_stackSelfItem();
   HWND hDesktop = GetDesktopWindow();
   HBITMAP hBmp, hOldBmp;
   HDC hdc, hdc1;
   RECT rect;
   GpGraphics *g;
   GpBrush *gBrush;
   int nAlpha = HB_ISNIL( 1 ) ? 160 : hb_parnl( 1 );

   if( hb_pcount() >= 2 )
      {
      rect.left = 0;
      rect.top = 0;
      rect.right = GetSystemMetrics(SM_CXSCREEN);
      rect.bottom = GetSystemMetrics(SM_CYSCREEN);
      }
   else
      {
      rect.left = XA_ObjGetNL( Self, "nLeft" );
      rect.top = XA_ObjGetNL( Self, "nTop" );
      rect.right = rect.left + XA_ObjGetNL( Self, "nWidth" );
      rect.bottom = rect.top + XA_ObjGetNL( Self, "nHeight" );
      }
   hdc = GetWindowDC( hDesktop );
   hdc1 = CreateCompatibleDC( hdc );
   hBmp = CreateCompatibleBitmap( hdc, rect.right - rect.left, rect.bottom - rect.top );
   hOldBmp = SelectObject( hdc1, hBmp );
   BitBlt( hdc1, 0, 0, rect.right - rect.left + 1, rect.bottom - rect.top + 1, hdc, rect.left, rect.top, SRCCOPY );
   ReleaseDC( hDesktop, hdc );

   if( GdipCreateFromHDC( hdc1, &g ) == Ok )
      {
      GdipCreateSolidFill( MAKEARGB( nAlpha, 0, 0, 0 ), &gBrush );
      GdipFillRectangleI( g, gBrush, 0, 0, rect.right - rect.left + 1, rect.bottom - rect.top + 1 );
      GdipDeleteBrush( gBrush );
      GdipDeleteGraphics( g );
      }
   SelectObject( hdc1, hOldBmp );
   DeleteDC( hdc1 );
   XA_ObjSendNL( Self, "_hBackground", (long) hBmp );
}

//------------------------------------------------------------------------------

#define aniNONE         0
#define aniLEFT         1
#define aniTOP          2
#define aniRIGHT        4
#define aniBOTTOM       8
#define aniCENTER       15

HB_FUNC_STATIC( TDARKFORM_ANIMATECLOSE )
{
   PHB_ITEM Self = hb_stackSelfItem();
   HWND hWnd = GetHandleOf( Self );
   HBITMAP hBmp = (HBITMAP) XA_ObjGetNL( Self, "hBackground" );
   long nTicks;
   HBITMAP hOldBmp;
   HDC hdc, hdc1;
   HRGN hrgn;
   RECT rect, rect1;
   int nTime = hb_parnl( 1 );
   int nDirection = hb_parnl( 2 );
   int nDeltaX, nDeltaY;

   GetWindowRect( hWnd, &rect );
   hdc = GetWindowDC( hWnd );
   hdc1 = CreateCompatibleDC( hdc );
   hOldBmp = SelectObject( hdc1, hBmp );

   rect.right -= rect.left;
   rect.bottom -= rect.top;
   rect.left = 0;
   rect.top = 0;

   nDeltaX = MulDiv( rect.right - rect.left, ( nDirection & ( aniLEFT | aniRIGHT ) ) == ( aniLEFT | aniRIGHT ) ? 5: 10, nTime ) + 1;
   nDeltaY = MulDiv( rect.bottom - rect.top, ( nDirection & ( aniTOP | aniBOTTOM ) ) == ( aniTOP | aniBOTTOM ) ? 5: 10, nTime ) + 1;
   nTicks = GetTickCount() + 10;
   if( nDirection )
      while( ( rect.left < rect.right ) && ( rect.top < rect.bottom ) )
         {
         CopyRect( &rect1, &rect );
         if( nDirection & aniRIGHT )  rect1.left += nDeltaX;
         if( nDirection & aniBOTTOM ) rect1.top += nDeltaY;
         if( nDirection & aniLEFT )   rect1.right -= nDeltaX;
         if( nDirection & aniTOP )    rect1.bottom -= nDeltaY;
         hrgn = CreateRectRgnIndirect( &rect1 );
         ExtSelectClipRgn( hdc, hrgn, RGN_DIFF );
         BitBlt( hdc, rect.left, rect.top, rect.right - rect.left, rect.bottom - rect.top, hdc1, rect.left, rect.top, SRCCOPY );
         ExtSelectClipRgn( hdc, hrgn, RGN_OR );
         DeleteObject( hrgn );
         if( nDirection & aniRIGHT )  rect.left += nDeltaX;
         if( nDirection & aniBOTTOM ) rect.top += nDeltaY;
         if( nDirection & aniLEFT )   rect.right -= nDeltaX;
         if( nDirection & aniTOP )    rect.bottom -= nDeltaY;
         if ( ( rect.left < rect.right ) && ( rect.top < rect.bottom ) )
            while( (long) GetTickCount() < nTicks );
         nTicks += 10;
         }
   ReleaseDC( hWnd, hdc );

   SelectObject( hdc1, hOldBmp );
   DeleteDC( hdc1 );
}

#pragma ENDDUMP

//------------------------------------------------------------------------------
