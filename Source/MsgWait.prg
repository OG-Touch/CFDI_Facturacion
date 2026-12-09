/*
 * Proyecto: SoftAdmin
 * Fichero: MsgWait.prg
 * Descripción:
 * Autor:
 * Fecha: 13/06/2012
 */

#include "Xailer.ch"

CLASS TFormMsgWait FROM TForm

   COMPONENT oImgWait
   COMPONENT oTextWait

   METHOD CreateForm()

   METHOD WaitOn( cText, cImage )
   METHOD WaitOff()

ENDCLASS

#include "MsgWait.xfm"


//------------------------------------------------------------------------------
METHOD WaitOn( cText, cImage ) CLASS tFormMsgWait

 IF cText = NIL
    cText:= "Procesando, por favor espere... un momento"
 ENDIF
 IF cImage = NIL
    cImage:= "Connect_48"
 ENDIF
 ::oTextWait:cText  := cText
 ::oImgWait:oPicture:= cImage

 Application:lBusy :=.T.

 ::Show()

 RETURN Self

//------------------------------------------------------------------------------
METHOD WaitOff() CLASS tFormMsgWait

 Application:lBusy :=.F.
 ::Close()

 RETURN NIL