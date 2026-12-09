/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModDatosFiscales.prg
 * Descripción:
 * Autor:
 * Fecha: 02/05/2022
 */

#include "Xailer.ch"

CLASS TFormDatosFiscales FROM TForm

   COMPONENT oBevel1
   COMPONENT oBtnCancelar
   COMPONENT oBtnAceptar
   COMPONENT oGroupBox1
   COMPONENT oBevel70
   COMPONENT oLabel131
   COMPONENT oLabel132
   COMPONENT oLabel139
   COMPONENT oLabel150
   COMPONENT oLabel140
   COMPONENT oNE_FolioFiscal
   COMPONENT oNE_MetodoPago
   COMPONENT oNE_FormaPago
   COMPONENT oNE_UsoCFDIMain
   COMPONENT oBevel71
   COMPONENT oNE_FechaEmision
   COMPONENT oLabel151
   COMPONENT oNE_FechaTimbrado
   COMPONENT oLabel152
   COMPONENT oNE_RegimenFiscal

   METHOD CreateForm()
   METHOD FormShow( oSender )

ENDCLASS

#include "ModDatosFiscales.xfm"

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormDatosFiscales
  LOCAL cSQLQuery,aUsoCFD,aRegimen,aFormaPago,aMetodoPago,nLenArray,nn
	
  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat"
  aUsoCFD:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_regimen,nombre_regimen FROM cat_regimenfiscal"
  aRegimen:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago"
  aFormaPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  aMetodoPago:= { "PUE Pago en una sola exhibición", ;
                  "PIP Pago inicial y parcialidades", ;
                  "PPD Pago en parcialidades o diferido"}
  nLenArray:= Len(aFormaPago)
  FOR nn:= 1 TO nLenArray
      IF aFormaPago[nn,1]==::oParent:oSQLHistorico:forma_pago
         ::oNE_FormaPago:Value:= aFormaPago[nn,1]+ " " + aFormaPago[nn,2]
      ENDIF
  NEXT nn
  nLenArray:= Len(aMetodoPago)
  FOR nn:= 1 TO nLenArray
      IF Left(aMetodoPago[nn],2)==::oParent:oSQLHistorico:metodo_pago
         ::oNE_MetodoPago:Value:= aMetodoPago[nn]
      ENDIF
  NEXT nn
  nLenArray:= Len(aUsoCFD)
  FOR nn:= 1 TO nLenArray
      IF aUsoCFD[nn,1]==::oParent:oSQLHistorico:uso_cfdi
         ::oNE_UsoCFDIMain:Value:= aUsoCFD[nn,1]+ " " + aUsoCFD[nn,2]
      ENDIF
  NEXT nn
  ::oNE_FechaEmision:Value:= DToS(::oParent:oSQLHistorico:fecha_factura)+" T "+::oParent:oSQLHistorico:hora_factura
  IF ::oParent:oSQLHistorico:fecha_timbrado!= NIL .OR. !Empty(::oParent:oSQLHistorico:fecha_timbrado)
     ::oNE_FechaTimbrado:Value:= HexToString(::oParent:oSQLHistorico:fecha_timbrado)
  ENDIF
  ::oNE_FolioFiscal:Value:= ::oParent:oSQLHistorico:uuid
	

RETURN Nil

//------------------------------------------------------------------------------
