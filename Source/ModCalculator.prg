/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModCalculator.prg
 * Descripción:
 * Autor:
 * Fecha: 26/01/2021
 */

#include "Xailer.ch"

#xtranslate redondear(<nVal>,<nDec>) => val(str(<nVal>,20,<nDec>))

CLASS TFormCaculator FROM TForm

   COMPONENT oBevel88
   COMPONENT oLabel1
   COMPONENT oGroupBox1
   COMPONENT oBevel2
   COMPONENT oBevel89
   COMPONENT oLabel2
   COMPONENT oLabel3
   COMPONENT oBevel90
   COMPONENT oLabel4
   COMPONENT oBevel91
   COMPONENT oMaskEdit1
   COMPONENT oGlassBtn1
   COMPONENT oBevel92
   COMPONENT oLabel5
   COMPONENT oLabel6
   COMPONENT oLabel7
   COMPONENT oLabel8
   COMPONENT oLabel9
   COMPONENT oLabel10
   COMPONENT oMaskEdit2
   COMPONENT oBevel93
   COMPONENT oMaskEdit3
   COMPONENT oMaskEdit4
   COMPONENT oMaskEdit5
   COMPONENT oMaskEdit6
   COMPONENT oBevel94
   COMPONENT oBevel95
   COMPONENT oBevel96
   COMPONENT oBevel97
   COMPONENT oMaskEdit7
   COMPONENT oBevel98
   COMPONENT oRadioMenu1
   COMPONENT oBevel99
   COMPONENT oBtnCancel
   COMPONENT oBtnSave
   COMPONENT oRadioMenu2
   COMPONENT oBevel100
   COMPONENT oRadioMenu3

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD GlassBtn1Click( oSender )
   METHOD CalcularISRpm()
   METHOD RadioMenu1Change( oSender, nIndex, nOldIndex )
   METHOD RadioMenu2Change( oSender, nIndex, nOldIndex )

ENDCLASS

#include "ModCalculator.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormCaculator
   ::oRadioMenu1:nIndex:= 1
   ::oMaskEdit1:Value:= 0.00
   ::oMaskEdit1:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD GlassBtn1Click( oSender ) CLASS TFormCaculator
   LOCAL nImporteIVA,nTotalISR,cImporte,cEntero,cDecimal,nRetenIVA

   IF ::oRadioMenu1:nIndex==0
      AvisoGrande("SELECCIONE UNA OPCION PARA CALCULAR")
      ::oRadioMenu1:SetFocus(.T.)
      RETURN .F.
   ENDIF


   IF ::oRadioMenu1:nIndex== 3
      ::CalcularISRpm()
      RETURN NIL
   ENDIF

   SET DECIMAL TO 2

   ::oMaskEdit2:Value:= ::oMaskEdit1:Value
   ::oMaskEdit2:Value:= ::oMaskEdit1:Value * 1.04895

   nImporteIVA:= ::oMaskEdit2:Value * ( 16 / 100 )

   ::oMaskEdit3:Value:= nImporteIVA

   ::oMaskEdit4:Value:= ::oMaskEdit2:Value + nImporteIVA

   nTotalISR:= ::oMaskEdit2:Value * 0.10000
   cImporte:= AllTrim(Str(nTotalISR))
   cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
   cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )

   ::oMaskEdit5:Value:= Val( cEntero+"."+cDecimal) +  0.01

      nRetenIVA:= ::oMaskEdit2:Value * 0.1066
      cImporte:= AllTrim(Str(nRetenIVA))
      cEntero:= SubStr( cImporte, 1, At( ".", cImporte )-1 )
      cDecimal:= SubStr( cImporte,At( ".", cImporte )+1,2 )
      ::oMaskEdit6:Value:= Val( cEntero+"."+cDecimal) +  0.01

   ::oMaskEdit7:Value:= ( ::oMaskEdit4:Value - ::oMaskEdit5:Value ) - ::oMaskEdit6:Value
   ::oMaskEdit7:Value:= ::oMaskEdit7:Value

   SET DECIMAL TO 3
   ::oMaskEdit3:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD CalcularISRpm()
  LOCAL nSubTotal

  /*
   280 / 1.1475  = 296.29
    41.38 * .16  =  47.40
                   ---------
                    343.69
   343.69 * 0.0125    4.29
                   -------
                    343.69
              Menos   4.29
                   -------
            Total   340.00
  */

   nSubTotal:= ::oMaskEdit1:Value / 1.1475
   ::oMaskEdit2:Value:=  nSubTotal
   ::oMaskEdit3:Value:= ::oMaskEdit2:Value * 0.16
   ::oMaskEdit4:Value:= ::oMaskEdit2:Value + ::oMaskEdit3:Value
   ::oMaskEdit5:Value:= ::oMaskEdit2:Value * 0.0125
   ::oMaskEdit7:Value:= ::oMaskEdit4:Value - ::oMaskEdit5:Value

   RETURN NIL

//------------------------------------------------------------------------------
FUNCTION CalculoImponible( nValor, nPorcentaje )
  nPorcentaje:= nPorcentaje / 100
  RETURN AjusteParaIva( ( nValor / ( 1 + nPorcentaje ) ) )

//------------------------------------------------------------------------------
FUNCTION AjusteParaIva( nValor )
RETURN DosDecimales( nValor ) + 0.01

//------------------------------------------------------------------------------
FUNCTION DosDecimales( nTotal )
  nTotal = Int ( nTotal * 100 )
  nTotal = nTotal / 100
RETURN nTotal

//------------------------------------------------------------------------------
METHOD RadioMenu1Change( oSender, nIndex, nOldIndex ) CLASS TFormCaculator
   ::oMaskEdit1:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD RadioMenu2Change( oSender, nIndex, nOldIndex ) CLASS TFormCaculator
   LOCAL cMascara

   IF nIndex== 1
      cMascara:= "@Z 99,999,999.99"
   ELSE
      cMascara:= "@Z 99,999,999.999"
   ENDIF

   ::oMaskEdit1:cPicture:= cMascara
   ::oMaskEdit2:cPicture:= cMascara
   ::oMaskEdit3:cPicture:= cMascara
   ::oMaskEdit4:cPicture:= cMascara
   ::oMaskEdit5:cPicture:= cMascara
   ::oMaskEdit7:cPicture:= cMascara

   ::oMaskEdit2:Refresh()
   ::oMaskEdit3:Refresh()
   ::oMaskEdit4:Refresh()
   ::oMaskEdit5:Refresh()
   ::oMaskEdit7:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
