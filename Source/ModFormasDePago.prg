/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModFormasDePago.prg
 * Descripción:
 * Autor:
 * Fecha: 07/09/2017
 */

#include "Xailer.ch"

CLASS TFormPagosMixto FROM TDarkForm

   COMPONENT oBevel1
   COMPONENT oBrwPagosTiques
   COMPONENT oBevel2
   COMPONENT oBrwPagosColumn1
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oBrwPagosTiquesColumn4
   COMPONENT oLabel2
   COMPONENT oBrwPagosTiquesColumn5
   COMPONENT oBevel3
   COMPONENT oLabel1
   COMPONENT oBrwPagosTiquesColumn8
   COMPONENT oBrwPagosTiquesColumn10
   COMPONENT oBrwPagosTiquesColumn9

   DATA oSQLPagoMixto,aFacturado

   METHOD CreateForm()
   METHOD BrwPagosTiquesColumn6GetData( oSender, @Value, @nImage )
   METHOD FormShow( oSender )
   METHOD BtnAceptarClick( oSender )
   METHOD BrwPagosTiquesColumn5PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwPagosTiquesChange( oSender, lBookMarkChanged )
   METHOD BrwPagosTiquesKeyDown( oSender, nKey, nFlags )
   METHOD FormInitialize( oSender )

ENDCLASS

#include "ModFormasDePago.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormPagosMixto

  ::oBrwPagosTiques:aCols[6]:oGridEdit:oFont:= TFont():Create( "Consolas", 12, 0, 580 )
  ::oBrwPagosTiques:nColSel:= 6

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormPagosMixto
  LOCAL nEfectivo,nTarjeta,nn

  FOR nn:= 1 TO Len( ::oBrwPagosTiques:aArrayData )
      ::oBrwPagosTiques:aArrayData[nn,7]:= "N"
  NEXT

  FOR nn:= 1 TO Len( ::oBrwPagosTiques:aArrayData )
      IF ValType( ::oBrwPagosTiques:aArrayData[nn,9] ) == "C"
         IF Empty( ::oBrwPagosTiques:aArrayData[nn,9] ) .OR.  ;
                   ::oBrwPagosTiques:aArrayData[nn,9]==NIL
            ::oBrwPagosTiques:aArrayData[nn,9]:= 0
         ELSE
            ::oBrwPagosTiques:aArrayData[nn,9]:= Val( ::oBrwPagosTiques:aArrayData[nn,9] )
         ENDIF
      ENDIF
  NEXT

  ::oBrwPagosTiques:Refresh(.t.)
  ::oBrwPagosTiques:SetFocus(.T.)
  ::oBrwPagosTiques:nColSel:= 7

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPagosTiquesColumn6GetData( oSender, Value, nImage ) CLASS TFormPagosMixto
  LOCAL nLenRows

  nLenRows:= Len( ::oBrwPagosTiques:aArrayData )
  IF nLenRows > 0
     nImage:= If( ::oBrwPagosTiques:aArrayData[::oBrwPagosTiques:nArrayAt,7] == "S", 1, 2 )
     Value:= ""
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormPagosMixto
   LOCAL nReglon,lExisteOK,nTarjetas,nEfectivos,nn

   lExisteOK:= .F.
   nn:= 0
   FOR nReglon:= 1 TO ::oBrwPagosTiques:nLen
       IF ::oBrwPagosTiques:aArrayData[nReglon,7]=="S"
          lExisteOK:= .T.
          ++nn
       ENDIF
   NEXT
   IF !lExisteOK
      AvisoGrande("ES NECESARIO QUE SELECCIONE UNA FORMA DE PAGO", "Forma de Pago")
      RETURN .F.
   ENDIF
   IF nn > 1
      AvisoGrande("NO PUEDE SELECCIONAR 2 FORMAS DE PAGO", "Forma de Pago")
      RETURN .F.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPagosTiquesColumn5PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormPagosMixto
 LOCAL nEle,nImporte,nTotColumna,nPorFacturar

 nEle:= ::oBrwPagosTiques:nArrayAt
 IF !::oBrwPagosTiques:IsMultipleEdit() .and. !lCanceled
    ::oBrwPagosTiques:SetValue(6,Value )
    nTotColumna:= ::oBrwPagosTiques:GetValue(6,nEle)
    IF ::oBrwPagosTiques:aArrayData[nEle,3]>0
       nImporte:= ::oBrwPagosTiques:aArrayData[nEle,3]
    ELSEIF ::oBrwPagosTiques:aArrayData[nEle,4]>0
       nImporte:= ::oBrwPagosTiques:aArrayData[nEle,4]
    ELSEIF ::oBrwPagosTiques:aArrayData[nEle,5]>nImporte
       nImporte:= ::oBrwPagosTiques:aArrayData[nEle,5]
    ENDIF
    IF nTotColumna > nImporte
       ::oBrwPagosTiques:SetValue(6,nImporte)
    ENDIF
 ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPagosTiquesChange( oSender, lBookMarkChanged ) CLASS TFormPagosMixto
  LOCAL nArrayAt

  nArrayAt:= ::oBrwPagosTiques:nArrayAt
  IF lBookMarkChanged .or. ::oBrwPagosTiques:nLen=1
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPagosTiquesKeyDown( oSender, nKey, nFlags ) CLASS TFormPagosMixto
  LOCAL nEle,nn,nLen,nCuantos

  IF nKey == VK_SPACE
      nEle:= ::oBrwPagosTiques:nArrayAt
      IF ::oBrwPagosTiques:aArrayData[nEle,7]==NIL
         ::oBrwPagosTiques:aArrayData[nEle,7]:= "N"
      ENDIF
      IF ::oBrwPagosTiques:aArrayData[nEle,7]=="S"
         ::oBrwPagosTiques:aArrayData[nEle,7]:= "N"
         ::oBrwPagosTiques:aArrayData[nEle,6]:= ::oBrwPagosTiques:aArrayData[nEle,9]
      ELSE
         ::oBrwPagosTiques:aArrayData[nEle,7]:= "S"
         IF ::oBrwPagosTiques:aArrayData[nEle,3]>0
            ::oBrwPagosTiques:aArrayData[nEle,6]:= ::oBrwPagosTiques:aArrayData[nEle,3]- ;
                                                   ::oBrwPagosTiques:aArrayData[nEle,9]
         ENDIF
         IF ::oBrwPagosTiques:aArrayData[nEle,4]>0
            ::oBrwPagosTiques:aArrayData[nEle,6]:= ::oBrwPagosTiques:aArrayData[nEle,4]- ;
                                                   ::oBrwPagosTiques:aArrayData[nEle,9]
         ENDIF
         IF ::oBrwPagosTiques:aArrayData[nEle,5]>0
            ::oBrwPagosTiques:aArrayData[nEle,6]:= ::oBrwPagosTiques:aArrayData[nEle,5]- ;
                                                   ::oBrwPagosTiques:aArrayData[nEle,9]
         ENDIF
      ENDIF
      ::oBrwPagosTiques:Refresh()
      ::oBrwPagosTiques:SetFocus(.T.)
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
