/*
 * Proyecto: TpvSoftAdmin
 * Fichero: ModImportarRemisiones.prg
 * Descripción:
 * Autor:
 * Fecha: 27/11/2012
 */

#include "Xailer.ch"

CLASS TFormImportarVentas FROM TForm

   COMPONENT oBevel1
   COMPONENT oBevel3
   COMPONENT oLabel20
   COMPONENT oLabel6
   COMPONENT oLabel22
   COMPONENT oImage1
   COMPONENT oBevel4
   COMPONENT oBevel5
   COMPONENT oLabel1
   COMPONENT oBevel6
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oBrwVentasColumn1
   COMPONENT oBrwFiltroColumn2
   COMPONENT oBevel7
   COMPONENT oLabel23
   COMPONENT oFechaVentas
   COMPONENT oBtnRun
   COMPONENT oChkFolios
   COMPONENT oLB_QueSoftware
   COMPONENT oLB_TipoDeFactura
   COMPONENT oFolder
   COMPONENT oFP_Ventas
   COMPONENT oFP_Propinas
   COMPONENT oBrwVentas
   COMPONENT oBrwFiltroColumn1
   COMPONENT oBrwFiltroColumn3
   COMPONENT oBrwFiltroColumn4
   COMPONENT oBrwFiltroColumn5
   COMPONENT oBrwFiltroColumn6
   COMPONENT oArrayBrowse1Column1
   COMPONENT oBrwPropinas
   COMPONENT oArrayBrowse1Column2
   COMPONENT oArrayBrowse1Column3
   COMPONENT oArrayBrowse1Column4
   COMPONENT oArrayBrowse1Column5
   COMPONENT oArrayBrowse1Column6
   COMPONENT oBrwVentasColumn4
   COMPONENT oCbxTipoDeVentas
   COMPONENT oLabel24
   COMPONENT oLabel25
   COMPONENT oLabel26
   COMPONENT oLabel27
   COMPONENT oNE_SubTotal
   COMPONENT oNE_IVA
   COMPONENT oNE_Total
   COMPONENT oChkActivar
   COMPONENT oCbxTipoDeIva
   COMPONENT oLabel112
   COMPONENT oBrwPropinasColumn4

   DATA aSales,aPropinas,aTotales INIT {}
   DATA cRFC_Cliente,cStringPedidos,cCVE_cliente,oSQLRegistros,cTipoDeFacturacion

   METHOD CreateForm()
   METHOD BtnAceptarClick( oSender )
   METHOD FormInitialize( oSender )
   METHOD BtnRunClick( oSender )
   METHOD FormShow( oSender )
   METHOD GetSales(oSender)
   METHOD BrwFiltroKeyDown( oSender, nKey, nFlags )
   METHOD BrwFiltroColumn5GetData( oSender, Value, nImage )
   METHOD BrwPropinasColumn5GetData( oSender, @Value, @nImage )
   METHOD BrwPropinasKeyDown( oSender, nKey, nFlags )
   METHOD CbxTipoDeVentasChange( oSender, nIndex, nOldIndex )
   METHOD ChkActivarChange( oSender )
   METHOD CbxTipoDeIvaChange( oSender, nIndex, nOldIndex )
   METHOD FolderChange( oSender, nIndex, nFromTab )

ENDCLASS

#include "TFormImportarVentas.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormImportarVentas
      ::oBtnAceptar:lEnabled:= .F.
      ::oFolder:nIndex:= 1
      ::cTipoDeFacturacion:= ""
      WITH OBJECT ::oCbxTipoDeIva
           :aItems:= { "IVA Incluido", "Más IVA", "Sin IVA" }
      END WITH

   // ::oBrwFiltro:aArrayData:= ::aPedidos
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormImportarVentas

  IF ::oLB_QueSoftware:cText!="OG"
     IF VALTYPE(::oSQLRegistros)=="O"
        IF ::oLB_TipoDeFactura:cText=="Propinas Tarjetas"
           ::oFP_Ventas:lEnabled:= .F.
           ::oFolder:nIndex:= 2
        ELSEIF ::oLB_TipoDeFactura:cText=="Ventas Tarjetas"
        ::oFP_Propinas:lEnabled:= .F.
        ::oFolder:nIndex:= 1
        ENDIF
        ::GetSales()
     ENDIF
  ELSE
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormImportarVentas
   LOCAL cFolio, aReglon

   IF (::oBrwPropinas:nArrayAt > 0 ) .OR. ( ::oBrwVentas:nArrayAt > 0 )
      ::aSales:= ::oBrwVentas:aArrayData
      ::aPropinas:= ::oBrwPropinas:aArrayData
   ELSE
      MsgStop( "NO HAY QUE FACTURAR")
      RETURN .F.
   ENDIF
   IF ::cTipoDeFacturacion==""
      MsgStop( "ES NECESARIO QUE SELECCIONE UN TIPO DE FACTURACION")
      RETURN .F.
   ENDIF
   IF ::cTipoDeFacturacion=="Propinas"
      ::oBrwVentas:aArrayData:= {}
   ENDIF
   ::Close()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnRunClick( oSender ) CLASS TFormImportarVentas
  LOCAL cSQLQuery

  IF ::oLB_QueSoftware:cText=="OT"
      cSQLQuery:= "SELECT * FROM mesas_historico WHERE " + ;
                  "fecha_venta='" + DToS( ::oFechaVentas:Value ) + "' " +;
                  "ORDER BY fecha_venta,folio_venta"
      ::oSQLRegistros:= AppData:oDSOreGTouch:Query( cSQLQuery )
      ::oSQLRegistros:Open()
      ::GetSales()
  ELSE
    cSQLQuery := "SELECT * FROM VTAXMESH WHERE FECHA=%1"
    IF ! ADSRunSQL( "VENTASFAC", cSQLQuery, {::oFechaVentas:Value}, AppData:oAdsDSMain:hConnect )
       WaitOff()
       MsgStop( "NO EXISTE VENTAS EN LA FECHA DE VENTAS..", "Oregano-Goourmet" )
       RETURN .F.
    ENDIF
    dbSelectArea( "VENTASFAC" )
    IF RecCount() = 0
       WaitOff()
       MsgStop( "NO EXISTE VENTAS EN LA FECHA DE FACTURACION..", "Oregano-Goourmet" )
       RETURN .F.
    ENDIF
    DBSelectArea( "ventasfac" );DBGoTop()
    DO WHILE !Eof()
       IF ( ventasfac->EFECTIVO > 0 .OR. ventasfac->TARJETA>0 ) .AND. ;
          ( ventasfac->CIERRE == "N" .AND. ventasfac->CAJAS = "01" )
          IF ventasfac->FACTURADO==" "
             AAdd( ::oBrwVentas:aArrayData, ;
                   { DToC(::oFechaVentas:Value),;
                      ventasfac->CUENTA, ;
                      ventasfac->TOTAL, ;
                      ventasfac->EFECTIVO, ;
                      ventasfac->TARJETA, ;
                      "", ;
                      ventasfac->TOTAL-ventasfac->SALDOFAC, ;
                      ventasfac->SALDOFAC, " "} )
          ELSE
             IF ventasfac->SALDO_FAC > 0
                AAdd( ::oBrwVentas:aArrayData, ;
                      { DToC(::oFechaVentas:Value),;
                         ventasfac->CUENTA, ;
                         ventasfac->TOTAL, ;
                         ventasfac->EFECTIVO, ;
                         ventasfac->TARJETA, ;
                         "", ;
                         ventasfac->TOTAL-ventasfac->SALDOFAC, ;
                         ventasfac->SALDOFAC, " "} )
             ENDIF
          ENDIF
       ENDIF
       DbSelectArea("ventasfac");DbSkip()
    ENDDO
 ENDIF
 RETURN NIL

//------------------------------------------------------------------------------
METHOD GetSales( oSender ) CLASS TFormImportarVentas
    LOCAL nTotalFacturado,nTotalTarjeta,nTotalEfectivo

     ::oSQLRegistros:GoTop()
     DO WHILE !::oSQLRegistros:EOF()
        nTotalFacturado:= 0
        nTotalTarjeta:= 0
        nTotalEfectivo:= 0
        IF ::oSQLRegistros:sta_venta == "CANCELADA"
          ::oSQLRegistros:skip()
          LOOP
        ENDIF
        IF ::oSQLRegistros:PROPINA_TARJETA > 0
           AAdd( ::oBrwPropinas:aArrayData, ;
                 { DToC(::oSQLRegistros:FECHA_VENTA),;
                   ::oSQLRegistros:FOLIO_VENTA, ;
                   ::oSQLRegistros:TOT_VENTA, ;
                   ::oSQLRegistros:PROPINA_TARJETA, ;
                   ::oSQLRegistros:TIPO_TARJETA, " "} )
        ENDIF
        IF ::oSQLRegistros:TOT_FACTURADO == ::oSQLRegistros:TOT_VENTA
           ::oSQLRegistros:skip()
           LOOP
        ENDIF
        DO CASE
           CASE ::oSQLRegistros:tot_tarjeta > 0 .AND. ::oSQLRegistros:tot_efectivo = 0
                IF ::oSQLRegistros:TOT_FACTURADO > 0
                   nTotalFacturado:= ::oSQLRegistros:TOT_FACTURADO
                   nTotalTarjeta:= ::oSQLRegistros:tot_tarjeta
                ELSE
                   nTotalTarjeta:= ::oSQLRegistros:tot_tarjeta
                ENDIF
           CASE ::oSQLRegistros:tot_tarjeta > 0 .AND. ::oSQLRegistros:tot_efectivo > 0
                IF ::oSQLRegistros:TOT_FACTURADO > 0
                   nTotalFacturado:= ::oSQLRegistros:TOT_FACTURADO
                   DO CASE
                      CASE ::oSQLRegistros:tot_tarjeta >= ::oSQLRegistros:TOT_FACTURADO
                           nTotalTarjeta:= 0
                           nTotalEfectivo:= ::oSQLRegistros:tot_efectivo

                      CASE ::oSQLRegistros:tot_efectivo >= ::oSQLRegistros:TOT_FACTURADO
                           nTotalTarjeta:= ::oSQLRegistros:tot_tarjeta
                           nTotalEfectivo:= ::oSQLRegistros:tot_efectivo - ( ::oSQLRegistros:TOT_FACTURADO-::oSQLRegistros:tot_tarjeta)

                      CASE ::oSQLRegistros:tot_efectivo < ::oSQLRegistros:TOT_FACTURADO .AND. ::oSQLRegistros:tot_tarjeta < ::oSQLRegistros:TOT_FACTURADO
                           nTotalTarjeta:= ::oSQLRegistros:tot_tarjeta
                           nTotalEfectivo:= ::oSQLRegistros:tot_efectivo
                   ENDCASE
                ELSE
                   nTotalTarjeta:= ::oSQLRegistros:tot_tarjeta
                   nTotalEfectivo:= ::oSQLRegistros:tot_efectivo
                ENDIF
           CASE ::oSQLRegistros:tot_tarjeta=0 .AND. ::oSQLRegistros:tot_efectivo>0
                IF ::oSQLRegistros:TOT_FACTURADO > 0
                   nTotalFacturado:= ::oSQLRegistros:TOT_FACTURADO
                   nTotalEfectivo:= ::oSQLRegistros:tot_efectivo-::oSQLRegistros:TOT_FACTURADO
                ELSE
                   nTotalEfectivo:= ::oSQLRegistros:tot_efectivo
                ENDIF
        END CASE
        AAdd( ::oBrwVentas:aArrayData, ;
              { DToC(::oSQLRegistros:FECHA_VENTA),;
                ::oSQLRegistros:FOLIO_VENTA, ;
                IF(::oSQLRegistros:TOT_VENTA==0,::oSQLRegistros:SUBTOTAL,::oSQLRegistros:TOT_VENTA), ;
                nTotalEfectivo, ;
                nTotalTarjeta, ;
                ::oSQLRegistros:TIPO_TARJETA, ;
                ::oSQLRegistros:TOT_FACTURADO, ;
                nTotalFacturado, " "} )
        ::oSQLRegistros:Skip()
     ENDDO
     ::oBrwPropinas:Refresh(.T.)
     ::oBrwVentas:Refresh(.T.)
     ::aSales:= AClone( ::oBrwVentas:aArrayData )
     ::aPropinas:= AClone( ::oBrwPropinas:aArrayData )

   RETURN NIL

//------------------------------------------------------------------------------
*  TimeAsSeconds( <cTime> ) --> nSeconds
*  Convert a time string to number of seconds from midnight
FUNCTION TimeAsSeconds( cTime )
//------------------------------------------------------------------------------
   RETURN VAL(cTime) * 3600 + VAL(SUBSTR(cTime, 4)) * 60 +;
          VAL(SUBSTR(cTime, 7))

//------------------------------------------------------------------------------
*  TimeAsString( <nSeconds> ) --> cTime
*  Convert numeric seconds to a time string
FUNCTION TimeAsString( nSeconds )
//------------------------------------------------------------------------------
   RETURN StrZero(INT(Mod(nSeconds / 3600, 24)), 2, 0) + ":" +;
      StrZero(INT(Mod(nSeconds / 60, 60)), 2, 0) + ":" +;
      StrZero(INT(Mod(nSeconds, 60)), 2, 0)

//------------------------------------------------------------------------------
*  TimeDiff( <cStartTime>, <cEndTime> ) --> cDiffTime
*  Return the difference between two time strings in the form hh:mm:ss
FUNCTION TimeDiff( cStartTime, cEndTime )
//------------------------------------------------------------------------------
   RETURN TimeAsString(IF(cEndTime < cStartTime, 86400 , 0) +;
          TimeAsSeconds(cEndTime) - TimeAsSeconds(cStartTime))

//------------------------------------------------------------------------------
* GetUsers()
* Recoge el usuario actual que esta en el sistema.
FUNCTION GetUsers( cUsers   )
//------------------------------------------------------------------------------
 STATIC cUserSys:= " "
 RETURN IF( cUsers!=NIL, cUserSys:= cUsers, cUserSys )

//------------------------------------------------------------------------------
* PideAutor()
* Solicita y verifica las condiciones de la contrase¤a del usuario, para el
* sistema.
*/
//------------------------------------------------------------------------------
FUNCTION PideSupervisor( nColor )
 LOCAL aValReturn
 RETURN aValReturn

//------------------------------------------------------------------------------
METHOD BrwFiltroKeyDown( oSender, nKey, nFlags ) CLASS TFormImportarVentas

  DO CASE
    CASE nKey == VK_SPACE
         IF ::oBrwVentas:aArrayData[::oBrwVentas:nArrayAt,9] == "S"
            ::oBrwVentas:aArrayData[::oBrwVentas:nArrayAt,9]:= "N"
         ELSE
            ::oBrwVentas:aArrayData[::oBrwVentas:nArrayAt,9]:= "S"
         ENDIF
         ::oBrwVentas:Refresh()
         ::oBrwVentas:SetFocus()
  ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwFiltroColumn5GetData( oSender, Value, nImage ) CLASS TFormImportarVentas
  LOCAL nLenRows

  nLenRows:= Len( ::oBrwVentas:aArrayData )
  IF nLenRows > 0
     nImage:= If( ::oBrwVentas:aArrayData[::oBrwVentas:nArrayAt,9] == "S", 1, 2 )
     Value := ""
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPropinasColumn5GetData( oSender, Value, nImage ) CLASS TFormImportarVentas
  LOCAL nLenRows

  nLenRows:= Len( ::oBrwPropinas:aArrayData )
  IF nLenRows > 0
     nImage:= If( ::oBrwPropinas:aArrayData[::oBrwPropinas:nArrayAt,6] == "S", 1, 2 )
     Value := ""
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPropinasKeyDown( oSender, nKey, nFlags ) CLASS TFormImportarVentas
  DO CASE
    CASE nKey == VK_SPACE
         IF ::oBrwPropinas:aArrayData[::oBrwPropinas:nArrayAt,6] == "S"
            ::oBrwPropinas:aArrayData[::oBrwPropinas:nArrayAt,6]:= "N"
         ELSE
            ::oBrwPropinas:aArrayData[::oBrwPropinas:nArrayAt,6]:= "S"
         ENDIF
         ::oBrwPropinas:Refresh()
         ::oBrwPropinas:SetFocus()
  ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoDeVentasChange( oSender, nIndex, nOldIndex ) CLASS TFormImportarVentas
  LOCAL nn,nLenArray

  DO CASE
     CASE oSender:nIndex==1
           ::cTipoDeFacturacion:= oSender:cText
           ::oFolder:nIndex:= 1
           ::oCbxTipoDeIva:nIndex:= 1
           nLenArray:= Len( ::aSales )
           ::oBrwVentas:aArrayData:= {}
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,4]>0
                 AAdd( ::oBrwVentas:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
     CASE oSender:nIndex==2
           ::cTipoDeFacturacion:= oSender:cText
           ::oFolder:nIndex:= 1
           ::oCbxTipoDeIva:nIndex:= 1
           nLenArray:= Len( ::aSales )
           ::oBrwVentas:aArrayData:= {}
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,6]="Debito"
                  AAdd( ::oBrwVentas:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
     CASE oSender:nIndex==3
           ::cTipoDeFacturacion:= oSender:cText
          ::oFolder:nIndex:= 1
           ::oCbxTipoDeIva:nIndex:= 1
           nLenArray:= Len( ::aSales )
           ::oBrwVentas:aArrayData:= {}
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,6]="Credito"
                 AAdd( ::oBrwVentas:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
     CASE oSender:nIndex==4
           ::cTipoDeFacturacion:= oSender:cText
           ::oFolder:nIndex:= 1
           ::oCbxTipoDeIva:nIndex:= 1
           nLenArray:= Len( ::aSales )
           ::oBrwVentas:aArrayData:= {}
           FOR nn:= 1 TO nLenArray
               IF ::aSales[nn,5] > 0
                 AAdd( ::oBrwVentas:aArrayData, ::aSales[nn] )
               ENDIF
           NEXT
     CASE oSender:nIndex==5
           ::cTipoDeFacturacion:= oSender:cText
          ::oFolder:nIndex:= 2
  END CASE
  ::oBrwVentas:Refresh(.T.)
  ::aTotales:= {0,0,0,0}
  nLenArray:= Len(::oBrwVentas:aArrayData)
  FOR nn:= 1 TO nLenArray
      ::aTotales[1]+= ::oBrwVentas:aArrayData[nn,4] //EFECTIVO
      ::aTotales[2]+= ::oBrwVentas:aArrayData[nn,5] //Tarjetas
      ::oBrwVentas:aCols[2]:cFooter := "Totales-:"
      ::oBrwVentas:aCols[4]:cFooter := Transform( ::aTotales[1],"999,999.99")
      ::oBrwVentas:aCols[5]:cFooter := Transform( ::aTotales[2],"999,999.99")
  NEXT nn
  DO CASE
     CASE oSender:nIndex==1
          ::oNE_SubTotal:Value:= ::aTotales[1] / 1.16
          ::oNE_IVA:Value:= ::oNE_SubTotal:Value *.16
          ::oNE_Total:Value:= ::aTotales[1]
     CASE oSender:nIndex==2
          ::oNE_SubTotal:Value:= ::aTotales[2]  / 1.16
          ::oNE_IVA:Value:= ::oNE_SubTotal:Value *.16
          ::oNE_Total:Value:= ::aTotales[2]
     CASE oSender:nIndex==3
          ::oNE_SubTotal:Value:= ::aTotales[2] / 1.16
          ::oNE_IVA:Value:= ::oNE_SubTotal:Value *.16
          ::oNE_Total:Value:= ::aTotales[2]
     CASE oSender:nIndex==4
          ::oNE_SubTotal:Value:= ::aTotales[2] / 1.16
          ::oNE_IVA:Value:= ::oNE_SubTotal:Value *.16
          ::oNE_Total:Value:= ::aTotales[2]
     CASE oSender:nIndex==5
          nLenArray:= Len(::oBrwPropinas:aArrayData)
          FOR nn:= 1 TO nLenArray
              ::aTotales[3]+= ::oBrwPropinas:aArrayData[nn,3] // TARJETAS
              ::aTotales[4]+= ::oBrwPropinas:aArrayData[nn,4] // PROPINAS
              ::oBrwPropinas:aCols[2]:cFooter := "Totales-:"
              ::oBrwPropinas:aCols[3]:cFooter := Transform( ::aTotales[3],"999,999.99")
              ::oBrwPropinas:aCols[4]:cFooter := Transform( ::aTotales[4],"999,999.99")
          NEXT nn
          ::oNE_SubTotal:Value:= ::aTotales[4]
          ::oNE_IVA:Value:= 0
          ::oNE_Total:Value:= ::aTotales[4]
  END CASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD ChkActivarChange( oSender ) CLASS TFormImportarVentas
   IF oSender:lChecked
      ::oBtnAceptar:lEnabled:= .T.
   ELSE
      ::oBtnAceptar:lEnabled:= .F.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoDeIvaChange( oSender, nIndex, nOldIndex ) CLASS TFormImportarVentas

   DO CASE
   CASE oSender:nIndex==1
        IF ::oCbxTipoDeVentas:nIndex==1
           ::oNE_SubTotal:Value:= ::aTotales[1] / 1.16
           ::oNE_IVA:Value:= ::oNE_SubTotal:Value *.16
           ::oNE_Total:Value:= ::aTotales[1]
        ELSEIF ::oCbxTipoDeVentas:nIndex==5
           ::oNE_SubTotal:Value:= ::aTotales[4]
           ::oNE_IVA:Value:= ::oNE_SubTotal:Value
           ::oNE_Total:Value:= ::aTotales[4]
        ELSE
           ::oNE_SubTotal:Value:= ::aTotales[2] / 1.16
           ::oNE_IVA:Value:= ::oNE_SubTotal:Value *.16
           ::oNE_Total:Value:= ::aTotales[2]
        ENDIF
   CASE oSender:nIndex==2
        IF ::oCbxTipoDeVentas:nIndex==1
           ::oNE_SubTotal:Value:= ::aTotales[1]
           ::oNE_IVA:Value:= ::oNE_SubTotal:Value *.16
           ::oNE_Total:Value:= ::aTotales[1] + ::oNE_IVA:Value
        ELSEIF ::oCbxTipoDeVentas:nIndex==5
           ::oNE_SubTotal:Value:= ::aTotales[4]
           ::oNE_IVA:Value:= ::oNE_SubTotal:Value *.16
           ::oNE_Total:Value:= ::aTotales[4] + ::oNE_IVA:Value
        ELSE
           ::oNE_SubTotal:Value:= ::aTotales[2]
           ::oNE_IVA:Value:= ::oNE_SubTotal:Value *.16
           ::oNE_Total:Value:= ::aTotales[2] + ::oNE_IVA:Value
        ENDIF
   CASE oSender:nIndex==3
        IF ::oCbxTipoDeVentas:nIndex==1
           ::oNE_SubTotal:Value:= ::aTotales[1]
           ::oNE_IVA:Value:= 0
           ::oNE_Total:Value:= ::aTotales[1]
        ELSEIF ::oCbxTipoDeVentas:nIndex==5
           ::oNE_SubTotal:Value:= ::aTotales[4]
           ::oNE_IVA:Value:= 0
           ::oNE_Total:Value:= ::aTotales[4]
        ELSE
           ::oNE_SubTotal:Value:= ::aTotales[2]
           ::oNE_IVA:Value:= 0
           ::oNE_Total:Value:= ::aTotales[2]
        ENDIF
   ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD FolderChange( oSender, nIndex, nFromTab ) CLASS TFormImportarVentas
  LOCAL nLenArray,nn

  IF nIndex==2
     ::oCbxTipoDeIva:nIndex:= 3
     ::aTotales:= {0,0,0,0}
     nLenArray:= Len(::oBrwPropinas:aArrayData)
     FOR nn:= 1 TO nLenArray
        ::aTotales[3]+= ::oBrwPropinas:aArrayData[nn,3] // TARJETAS
        ::aTotales[4]+= ::oBrwPropinas:aArrayData[nn,4] // PROPINAS
        ::oBrwPropinas:aCols[2]:cFooter := "Totales-:"
        ::oBrwPropinas:aCols[3]:cFooter := Transform( ::aTotales[3],"999,999.99")
        ::oBrwPropinas:aCols[4]:cFooter := Transform( ::aTotales[4],"999,999.99")
     NEXT nn
     ::oNE_SubTotal:Value:= ::aTotales[4]
     ::oNE_IVA:Value:= 0
     ::oNE_Total:Value:= ::aTotales[4]
  ELSEIF nIndex==1
     ::oCbxTipoDeIva:nIndex:= 1
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
