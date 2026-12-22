/*
 * Proyecto: OreganoGourmet, Software para Restaurantes. OreganoGourmet
 * Fichero: MessageBoxOG.prg
 * Descripción:
 * Autor: Gabriel Ornelas Mendoza
 * Fecha: 28/11/2016
 */

#include "Xailer.ch"
#include "Metro.ch"

//------------------------------------------------------------------------------
FUNCTION MsgBoxOG( cTexto, cMessage, cTitulo, cYesNoOk, lDesktop, lTemporizador)
  LOCAL oMsgForm, lValor, lTimer

  lValor:= .F.
  IF cYesNoOk=NIl
     cYesNoOk:= "OK"
  ENDIF
  IF lDesktop==NIL
     lDesktop:= .F.
  ENDIF
  IF cTexto==NIL
     cTexto:= "Oregano Gourmet, Software"
  ENDIF
  IF lTemporizador==NIL
     lTimer:= .F.
  ELSE
     lTimer:= lTemporizador
  ENDIF
  // Timbrado desatendido ("Timbrar y apagar" de OG): sin ventana, al log.
  IF TimbrarDesatendido()
     LogDesatendido( cTitulo, { cTexto, cMessage } )
     RETURN .F.
  ENDIF
  WITH OBJECT oMsgForm:= TFormMessageBox():New()
       :oTimerDlg:lEnabled:= .F.
       IF cTitulo==NIL
          :oLB_Titulo:Hide()
       ELSE
          :oLB_Titulo:cText:= cTitulo
       ENDIF
       :lDesktop:= lDesktop
       :oLB_Texto:cText:= cTexto
       :oMemoMessage:Value:= cMessage
       IF cYesNoOk=="YESNO"
          :oPages:nIndex:= 1
       ELSE
          :oPages:nIndex:= 2
       ENDIF
       IF lTimer
           :oTimerDlg:lEnabled:= .T.
       ENDIF
       :ShowModal()
       IF :nModalResult==mrYES .OR. :nModalResult==mrOK
          lValor:= .T.
       ENDIF
  END WITH
  oMsgForm:End()
  oMsgForm:oParent:End()

  RETURN lValor

//------------------------------------------------------------------------------
CLASS TFormMessageBox FROM TDarkForm

   COMPONENT oBV_Top
   COMPONENT OBV_Bottom
   COMPONENT oPages
   COMPONENT oPageYesNo
   COMPONENT oPageOk
   COMPONENT oLB_Texto
   COMPONENT oBevel2
   COMPONENT oBtnOk
   COMPONENT oBtnYes
   COMPONENT oBtnNo
   COMPONENT oMemoMessage
   COMPONENT oLB_Titulo
   COMPONENT oTimerDlg
   COMPONENT oLB_Timer

   DATA nTypeMessage, nContador

   METHOD CreateForm()
   METHOD TimerDlgTimer( oSender )
   METHOD FormInitialize( oSender )

ENDCLASS

#include "MessageBoxOG.xfm"

//------------------------------------------------------------------------------
METHOD TimerDlgTimer( oSender ) CLASS TFormMessageBox
  ++::nContador
  ::oLB_Timer:cText:= AllTrim(Str(::nContador))
  IF ::nContador>=10
     ::Close()
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------

METHOD FormInitialize( oSender ) CLASS TFormMessageBox
   ::nContador:= 0
RETURN Nil

//------------------------------------------------------------------------------
