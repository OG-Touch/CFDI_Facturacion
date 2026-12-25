/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModProcesarTotales.prg
 * Descripción:
 * Autor:
 * Fecha: 14/07/2025
 */

#include "Xailer.ch"

CLASS TFomrProcesarTotales FROM TForm

   COMPONENT oBevel1
   COMPONENT oBtnCancelar
   COMPONENT oBtnAceptar
   COMPONENT oGroupBox1
   COMPONENT oBevel2
   COMPONENT oLabel1
   COMPONENT oBevel3
   COMPONENT oED_FechaInicial
   COMPONENT oLabel5
   COMPONENT oBevel4
   COMPONENT oLabel2
   COMPONENT oBevel5
   COMPONENT oED_FechaFinal

   METHOD CreateForm()
   METHOD BtnAceptarClick( oSender )
   METHOD FormShow( oSender )
   METHOD ED_FechaFinalExit( oSender, oNextCtl )

ENDCLASS

#include "ModProcesarTotales.xfm"

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFomrProcesarTotales
  LOCAL oSQLFacturas,oSQLDetalle,cSQLQuery
  LOCAL nIva,nSumatoria,nImporteIVA,nSubTotal,nDescuentos,nISR,nImporte,nImporteConDescto

  Wait_On("Abriendo Histórico de Facturas...")
  cSQLQuery:= "SELECT * FROM facturas_historico WHERE "+;
              "fecha_factura>='"+DToS(::oED_FechaInicial:Value)+ "' AND "+;
              "fecha_factura<='"+DToS(::oED_FechaFinal:Value)  + "' AND sumatoria='0'"
  oSQLFacturas:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLFacturas:nCursorLocation:= adUseClient
  oSQLFacturas:nCursorType:= adOpenDynamic
  oSQLFacturas:nLockType:= adLockOptimistic
  oSQLFacturas:Open()
  Wait_Off()

  WaitOnMeter("Procesando totales..del "+DToC(::oED_FechaInicial:Value)+ " Al "+DToC(::oED_FechaFinal:Value),"Conectando..", oSQLFacturas:RecCount() )

  oSQLFacturas:GoTop()
  DO WHILE !oSQLFacturas:EoF()
     ++Appdata:oWaitOnMeter:nValue    // 1

     /* ---------------------------------------------------------------------*/
      cSQLQuery := "SELECT * FROM facturas_detalle WHERE "+;
                   "id_empresa='"    + oSQLFacturas:id_empresa + "' AND " + ;
                   "folio_factura='" + oSQLFacturas:folio_factura + "' AND "+;
                   "fecha_factura='" + DToS(oSQLFacturas:fecha_factura) + "'"
      oSQLDetalle:= AppData:oMySQLMain:Query(cSQLQuery)
      oSQLDetalle:nCursorLocation:= adUseClient
      oSQLDetalle:nCursorType:= adOpenDynamic
      oSQLDetalle:nLockType:= adLockOptimistic
      oSQLDetalle:Open()

      nIva := 0
      nSumatoria:= 0
      nImporteIVA:= 0
      nSubTotal:= 0
      nDescuentos:= 0
      nISR:= 0
      nImporte:= 0
      nImporteConDescto:= 0

      oSQLDetalle:GoTop()
      DO WHILE !oSQLDetalle:Eof()
         nIva := 0
         IF oSQLDetalle:iva_importe!=NIL
            IF oSQLDetalle:iva_importe > 0
               nIva := oSQLDetalle:iva_importe
            ENDIF
         ENDIF
         IF oSQLDetalle:isr_retenido!=NIL
            IF oSQLDetalle:isr_retenido>0
               nISR+= oSQLDetalle:isr_retenido
            ENDIF
         ENDIF
         IF oSQLDetalle:cantidad!=NIL .AND. oSQLDetalle:precio!=NIL
            nImporte +=  ( oSQLDetalle:cantidad * oSQLDetalle:precio)
            nImporteConDescto+= ( oSQLDetalle:cantidad * oSQLDetalle:precio) - oSQLDetalle:descuento
         ENDIF
         IF oSQLDetalle:iva_importe != NIL
            IF oSQLDetalle:iva_importe > 0
               IF oSQLDetalle:descuento>0
                  nSumatoria += oSQLDetalle:subtotal // _coniva
                  nDescuentos+= oSQLDetalle:descuento
                  nSubTotal  += oSQLDetalle:total
                  nImporteIVA+= oSQLDetalle:iva_importe
               ELSE
                  nSumatoria += oSQLDetalle:subtotal_coniva
                  nSubTotal  += oSQLDetalle:total
                  nImporteIVA+= oSQLDetalle:iva_importe
               ENDIF
            ELSE
               nSumatoria += oSQLDetalle:subtotal
               nDescuentos+= oSQLDetalle:descuento
               nSubTotal  += oSQLDetalle:total
               nImporteIVA+= oSQLDetalle:iva_importe
            ENDIF
         ELSE
            IF oSQLDetalle:subtotal!=NIL
               nSumatoria += oSQLDetalle:subtotal
               nDescuentos+= oSQLDetalle:descuento
               nSubTotal  += oSQLDetalle:total
               nImporteIVA+= oSQLDetalle:iva_importe
            ENDIF
         ENDIF
         oSQLDetalle:Skip()
      ENDDO

      IF nSumatoria!= oSQLFacturas:sumatoria
         TEXT INTO cSQLQuery
            UPDATE facturas_historico SET
            sumatoria=?,iva=?,total=?,descuentos=?,isr_retenido=? WHERE folio_factura=? AND fecha_factura=? AND id_empresa=?
         ENDTEXT
         cSQLQuery:= AppData:oMySQLMain:BuildSQLSt(cSQLQuery, ;
                                 AllTrim(Str(nSumatoria)), ;
                                 AllTrim(Str(nImporteIVA)), ;
                                 AllTrim(Str(nSubTotal)), ;
                                 AllTrim(Str(nDescuentos)), ;
                                 AllTrim(Str(nISR)), ;
                                 oSQLFacturas:folio_factura, ;
                                 DToS(oSQLFacturas:fecha_factura), ;
                                 oSQLFacturas:id_empresa )
         AppData:oMySQLMain:Execute( cSQLQuery )
      ENDIF
      oSQLDetalle:= NIL
      oSQLFacturas:Skip()
  ENDDO

  Wait_Off()
  AvisoGrande("PROCESO TERMINADO!!")

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFomrProcesarTotales
   ::oED_FechaInicial:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaFinalExit( oSender, oNextCtl ) CLASS TFomrProcesarTotales
  ::oBtnAceptar:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
