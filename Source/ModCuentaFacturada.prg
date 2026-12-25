/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModFormasDePago.prg
 * Descripción:
 * Autor:
 * Fecha: 07/09/2017
 */

#include "Xailer.ch"

CLASS TFormCuentaFacturada FROM TDarkForm

   COMPONENT oBevel1
   COMPONENT oBevel2
   COMPONENT oBrwPagosColumn1
   COMPONENT oLabel1
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oBrwPagosTiquesColumn4
   COMPONENT oBrwPagosTiquesColumn5
   COMPONENT oBevel3
   COMPONENT oBevel5
   COMPONENT oLabel3
   COMPONENT oBrwFacturasEmitidas
   COMPONENT oArrayBrowse1Column1
   COMPONENT oArrayBrowse1Column2
   COMPONENT oArrayBrowse1Column3
   COMPONENT oArrayBrowse1Column4
   COMPONENT oArrayBrowse1Column5
   COMPONENT oArrayBrowse1Column6
   COMPONENT oLB_NombreCliente
   COMPONENT oBrwFacturasEmitidasColumn1
   COMPONENT oArrayBrowse1Column7
   COMPONENT oBrwPagosTiquesColumn1
   COMPONENT oBrwPagosTiquesColumn2
   COMPONENT oBrwPagosTiquesColumn3
   COMPONENT oBrwPagosTiquesColumn6
   COMPONENT oBrwPagosTiquesColumn7
   COMPONENT oBrwPagosTiquesColumn8
   COMPONENT oBrwPagosTiquesColumn9
   COMPONENT oBrwPagosTiquesColumn10
   COMPONENT oBevel6
   COMPONENT oBrwFacturasEmitidasColumn7
   COMPONENT oBrwPagosTiquesColumn11
   COMPONENT oBrwPagosTiques
   COMPONENT oLabel4
   COMPONENT oBtnMarcaDesmarca
   COMPONENT oBtnReFacturar

   DATA cRFC_EMISOR,oSQLFacturas,aFormaPago,nLenPagos,oSQLPagos,nFOL_Venta,dFEC_Venta

   METHOD CreateForm()
   METHOD FormShow( oSender )
   METHOD FormInitialize( oSender )
   METHOD BrwFacturasEmitidasChange( oSender, lBookMarkChanged )
   METHOD BrwFacturasEmitidasColumn7GetData( oSender, @Value, @nImage )
   METHOD GetDataFormasDePago( oSender, @Value, @nImage )
   METHOD BtnAceptarClick( oSender )
   METHOD BrwPagosTiquesChange( oSender, lBookMarkChanged )
   METHOD BrwPagosTiquesKeyDown( oSender, nKey, nFlags )
   METHOD BrwPagosTiquesColumn5PostEdit( oSender, Value, lCanceled, nKey )
   METHOD BrwPagosTiquesColumn6GetData( oSender, Value, nImage )
   METHOD BtnMarcaDesmarcaClick( oSender )
   METHOD BtnReFacturarClick( oSender )

ENDCLASS

#include "ModCuentaFacturada.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormCuentaFacturada
   LOCAL cSQLQuery

  cSQLQuery := "SELECT * FROM facturas_historico WHERE " + ;
               "folio_venta='" + AllTrim( Str(::nFOL_Venta) ) + "' AND " + ;
               "fecha_venta='" + DToS( ::dFEC_Venta ) + "'"
  ::oSQLFacturas:= AppData:oMySQLMain:Query( cSQLQuery )
  ::oSQLFacturas:nCursorLocation:= adUseClient
  ::oSQLFacturas:nCursorType:= adOpenDynamic
  ::oSQLFacturas:nLockType:= adLockOptimistic
  ::oSQLFacturas:Open()

   cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
  ::aFormaPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  ::nLenPagos:= Len( ::aFormaPago )
  ::oBrwPagosTiques:aCols[6]:oGridEdit:oFont:= TFont():Create( "Consolas", 14, 0, 580 )
  ::oBrwPagosTiques:aCols[6]:oGridEdit:cPicture:= "9,999,999.99"
  ::oBrwPagosTiques:nColSel:= 6

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormCuentaFacturada
  LOCAL nEfectivo,nTarjeta,nPorFacturar,nImportePago,nEle,cSQLQuery

  ::oBrwFacturasEmitidas:oDataSet:= ::oSQLFacturas
  Wait_Off()
  ::oBrwFacturasEmitidas:Refresh()
  ::oBrwFacturasEmitidas:GoRight()
  ::oBrwPagosTiques:Refresh(.t.)
  ::oBrwPagosTiques:nColSel:= 6
  ::oBrwPagosTiques:SetFocus(.T.)

  nEle:= ::oBrwPagosTiques:nArrayAt

  FOR nEle:= 1 TO ::nLenPagos
     // ::oBrwPagosTiques:aArrayData[nEle,7]:= "N"
  NEXT nEle

  // ::oBrwPagosTiques:PostMsg( WM_KEYDOWN, VK_SPACE, 0 )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasEmitidasChange( oSender, lBookMarkChanged ) CLASS TFormCuentaFacturada
   IF lBookMarkChanged .OR. ::oSQLFacturas:RecCount()==1
      ::oLB_NombreCliente:cText:= ::oSQLFacturas:nom_cliente
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFacturasEmitidasColumn7GetData( oSender, Value, nImage ) CLASS TFormCuentaFacturada
   DO CASE
   CASE Value == "P"; nImage := 1; Value := ""
   CASE Value == "T"; nImage := 2; Value := ""
   CASE Value == "X"; nImage := 3; Value := ""
   ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD GetDataFormasDePago( oSender, Value, nImage ) CLASS TFormCuentaFacturada
   LOCAL nn

   FOR nn:= 1 TO ::nLenPagos
       IF ::aFormaPago[nn,1]==Left(Value,2)
          Value:= ::aFormaPago[nn,1]+ " " + ::aFormaPago[nn,2]
       ENDIF
   NEXT nn

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormCuentaFacturada
  LOCAL aPagos,nFacturar,lMarcado,nn

  nFacturar:= 0
  lMarcado:= .F.
  nn:= 0
  FOR EACH aPagos IN ::oBrwPagosTiques:aArrayData
      nFacturar+= aPagos[6]
      IF aPagos[7]=="S"
         ++nn
         lMarcado:= .T.
      ENDIF
  NEXT
  IF nFacturar>0 .AND. !lMarcado
     AvisoGrande("ES NECESARIO QUE SELECCIONE o MARQUE UN REGLON PARA FACTURAR"+CRLF+;
              "PUEDE HACERLO CON LA <Barra Espaciadora> ó EL BOTON <Marcar/Desmarcar>",;
              "Oregano CFDI")
     RETURN .F.
  ENDIF
  IF nn > 1
     AvisoGrande("SELECCIONE SOLO UNA FORMA DE PAGO PARA FACTURAR","Oregano CFDI")
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPagosTiquesChange( oSender, lBookMarkChanged ) CLASS TFormCuentaFacturada
  LOCAL nArrayAt

  nArrayAt:= ::oBrwPagosTiques:nArrayAt
  IF lBookMarkChanged .or. ::oBrwPagosTiques:nLen=1
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPagosTiquesKeyDown( oSender, nKey, nFlags ) CLASS TFormCuentaFacturada
  LOCAL nEle,nn,nLen,nCuantos

  IF nKey == VK_SPACE
      nEle:= ::oBrwPagosTiques:nArrayAt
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
METHOD BrwPagosTiquesColumn5PostEdit( oSender, Value, lCanceled, nKey ) CLASS TFormCuentaFacturada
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
METHOD BrwPagosTiquesColumn6GetData( oSender, Value, nImage ) CLASS TFormCuentaFacturada
  LOCAL nLenRows

  nLenRows:= Len( ::oBrwPagosTiques:aArrayData )
  IF nLenRows > 0
     nImage:= If( ::oBrwPagosTiques:aArrayData[::oBrwPagosTiques:nArrayAt,7] == "S", 1, 2 )
     Value:= ""
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnMarcaDesmarcaClick( oSender ) CLASS TFormCuentaFacturada
  LOCAL nEle

  ::oBrwPagosTiques:nColSel:= 6
  nEle:= ::oBrwPagosTiques:nArrayAt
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

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnReFacturarClick( oSender ) CLASS TFormCuentaFacturada
  LOCAL nEle

  ::oBrwPagosTiques:aArrayData:= {}
  ::oSQLPagos:GoTop()
  DO WHILE !::oSQLPagos:EoF()
     AAdd( ::oBrwPagosTiques:aArrayData, ;
           { ::oSQLPagos:id_mesa,;
             ::oSQLPagos:folio_venta, ;
             ::oSQLPagos:tot_efectivo, ;
             ::oSQLPagos:tot_tarjetas, ;
             ::oSQLPagos:tot_transfer, ;
             0, ;
             "N", ;
             IF( !Empty(::oSQLPagos:tipo_tarjeta),;
                  ::oSQLPagos:tipo_tarjeta, ;
                  ::oSQLPagos:forma_pago), ;
             0, ;
             ::oSQLPagos:numero_cuenta, ;
             ::oSQLPagos:id_pago } )
     ::oSQLPagos:Skip()
  ENDDO
  ::oBrwPagosTiques:SetFocus(.T.)
  ::oBrwPagosTiques:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
