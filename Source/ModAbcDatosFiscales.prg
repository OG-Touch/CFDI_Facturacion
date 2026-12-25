/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModAbcDatosFiscales.prg
 * Descripción:
 * Autor:
 * Fecha: 13/02/2023
 */

#include "Xailer.ch"

CLASS TFormABCDatosFiscales FROM TDarkForm

   COMPONENT oBevel3
   COMPONENT oBtnCancel
   COMPONENT oBtnSaveFactura
   COMPONENT oTF_Fiscal
   COMPONENT oTabsFolderPage1
   COMPONENT oTabsFolderPage2
   COMPONENT oGroupBox5
   COMPONENT oBevel107
   COMPONENT oLabel93
   COMPONENT oLabel94
   COMPONENT oLabel96
   COMPONENT oLabel387
   COMPONENT oLabel147
   COMPONENT oLabel98
   COMPONENT oLabel97
   COMPONENT oLabel148
   COMPONENT oLabel149
   COMPONENT oLabel386
   COMPONENT oLabel415
   COMPONENT oBevel113
   COMPONENT oBevel108
   COMPONENT oNE_FolioFacturaCre
   COMPONENT oBevel109
   COMPONENT oED_FechaFactura
   COMPONENT oNE_HoraFactura
   COMPONENT oBevel111
   COMPONENT oED_RFCliente
   COMPONENT oBV_Generico
   COMPONENT oBV_RFCGenerico
   COMPONENT oBevel178
   COMPONENT oLabel412
   COMPONENT oLabel413
   COMPONENT oLabel414
   COMPONENT oCbxPeriocidadGenerico
   COMPONENT oCbxMesGenerico
   COMPONENT oED_YearGenerico
   COMPONENT oBevel110
   COMPONENT oCbxTipoComprobante
   COMPONENT oBevel176
   COMPONENT oED_FormaDePago
   COMPONENT oNE_FormaDePago
   COMPONENT oBevel114
   COMPONENT oED_MetodoDePago
   COMPONENT oNE_MetodoDePago
   COMPONENT oBevel115
   COMPONENT oED_TipoImpuesto
   COMPONENT oNE_TipoDeImpuesto
   COMPONENT oBevel116
   COMPONENT oED_UsoCFDI
   COMPONENT oNE_UsoCFDI
   COMPONENT oBevel129
   COMPONENT oED_Regimen
   COMPONENT oNE_RegimenReceptor
   COMPONENT oBevel179
   COMPONENT oED_IVA
   COMPONENT oGroupBox6
   COMPONENT oBevel180
   COMPONENT oLabel416
   COMPONENT oLabel417
   COMPONENT oLabel418
   COMPONENT oLabel419
   COMPONENT oBevel181
   COMPONENT oNE_FolioFactura
   COMPONENT oBevel182
   COMPONENT oBevel183
   COMPONENT oNE_RfcCredito
   COMPONENT oBevel184
   COMPONENT oBevel185
   COMPONENT oBevel186
   COMPONENT oLabel427
   COMPONENT oLabel428
   COMPONENT oLabel429
   COMPONENT oED_DiasCredito
   COMPONENT oNE_FechaDePago
   COMPONENT oED_Vendedor
   COMPONENT oNE_NombreVendedor
   COMPONENT oNE_FechaFacturaCre

   DATA cTipoComprobante,cPeriodoGlobal,cMesGlobal,cAnioGlobal

   METHOD CreateForm()
   METHOD BtnSaveFacturaClick( oSender )
   METHOD FormShow( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD CbxTipoComprobanteExit( oSender, oNextCtl )
   METHOD CbxTipoComprobanteChange( oSender, nIndex, nOldIndex )
   METHOD ED_FormaDePagoaBtnClick( oSender, Value )
   METHOD ED_FormaDePagoaExit( oSender, oNextCtl )
   METHOD ED_MetodoDePagoBtnClick( oSender, Value )
   METHOD ED_MetodoDePagoExit( oSender, oNextCtl )
   METHOD ED_TipoImpuestoBtnClick( oSender, Value )
   METHOD ED_TipoImpuestoExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD ED_RegimenExit( oSender, oNextCtl )

ENDCLASS

#include "ModAbcDatosFiscales.xfm"

//------------------------------------------------------------------------------
METHOD BtnSaveFacturaClick( oSender ) CLASS TFormABCDatosFiscales
  LOCAL cSQLQuery,cClave,nn

  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='" + ::oED_Regimen:value + "'"
  ::oNE_RegimenReceptor:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  FOR nn:= 1 TO Len(::oCbxMesGenerico:aItems)
      IF Left(::oCbxMesGenerico:aItems[nn],2)==StrZero( Month(Date()),2)
         ::oCbxMesGenerico:nIndex:= nn
      ENDIF
  NEXT
  ::cMesGlobal:= SubStr( ::oCbxMesGenerico:cText, 1,2 )
  ::cAnioGlobal:= ::oED_YearGenerico:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormABCDatosFiscales
   LOCAL cSQLQuery,nItem

   ::oBV_Generico:lEnabled:= .F.
   ::oCbxPeriocidadGenerico:lEnabled:= .F.
   ::oCbxMesGenerico:lEnabled:= .F.
   ::oED_YearGenerico:lEnabled:= .F.
   IF ::oParent:oParent:oSQLHistorico:rfc_cliente=="XAXX010101000"
      ::oBV_Generico:lEnabled:= .T.
      ::oCbxPeriocidadGenerico:lEnabled:= .T.
      ::oCbxMesGenerico:lEnabled:= .T.
      ::oED_YearGenerico:lEnabled:= .T.
       FOR nItem:= 1 TO Len(::oCbxPeriocidadGenerico:aitems )
           IF Left(::oCbxPeriocidadGenerico:aItems[nItem],2)==::oParent:oParent:oSQLHistorico:periocidad
              ::oCbxPeriocidadGenerico:nIndex:= nItem
           ENDIF
       NEXT
       FOR nItem:= 1 TO Len(::oCbxMesGenerico:aitems )
           IF Left(::oCbxMesGenerico:aItems[nItem],2)==::oParent:oParent:oSQLHistorico:numero_mes
              ::oCbxMesGenerico:nIndex:= nItem
           ENDIF
       NEXT
       ::oED_YearGenerico:Value:= ::oParent:oParent:oSQLHistorico:numero_anio
   ENDIF

   WITH OBJECT ::oCbxTipoComprobante
        :aItems:= { "<I> Ingreso", "<E> Egreso", "<T> Traslado", ;
                    "<N> Nómina", "<P> Pago" }
   END WITH
   IF ::oCbxTipoComprobante:Cargo!=NIL
      FOR nItem:= 1 TO Len( ::oCbxTipoComprobante:aItems )
          IF SubStr(::oCbxTipoComprobante:aItems[nItem],2,1)==::oCbxTipoComprobante:Cargo
             ::oCbxTipoComprobante:nIndex:= nItem
          ENDIF
      NEXT
   ENDIF

   cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
               "id_formaspago='"+::oED_FormaDePago:value+"'"
   ::oNE_FormaDePago:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)

   IF ::oED_MetodoDePago:value=="PUE"
      ::oNE_MetodoDePago:Value:= "Pago en una sola exhibición"
   ELSEIF ::oED_MetodoDePago:value=="PIP"
      ::oNE_MetodoDePago:Value:= "Pago inicial y parcialidades"
   ELSEIF ::oED_MetodoDePago:value=="PPD"
      ::oNE_MetodoDePago:Value:= "Pago en parcialidades o diferido"
   ELSE
      ::oNE_MetodoDePago:Value:= ""
   ENDIF

   IF ::oED_TipoImpuesto:value=="001"
      ::oNE_TipoDeImpuesto:Value:= "ISR"
   ELSEIF ::oED_TipoImpuesto:value=="002"
      ::oNE_TipoDeImpuesto:Value:= "IVA"
   ELSEIF ::oED_TipoImpuesto:value=="003"
      ::oNE_TipoDeImpuesto:Value:= "IEPS"
   ELSE
      ::oNE_TipoDeImpuesto:Value:= ""
   ENDIF

   cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
               "id_usocfdi='"+::oED_UsoCFDI:value+"'"
   ::oNE_UsoCFDI:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)

   cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
               "id_regimen='"+::oED_Regimen:value+"'"
   ::oNE_RegimenReceptor:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)

   ::oED_RFCliente:Value:= ::oParent:oParent:oSQLHistorico:rfc_cliente
   ::oED_IVA:Value:= ::oParent:oParent:oSQLHistorico:iva_porciento


RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormABCDatosFiscales
   ::oParent:Close()
RETURN Nil

//------------------------------------------------------------------------------

METHOD CbxTipoComprobanteExit( oSender, oNextCtl ) CLASS TFormABCDatosFiscales
  LOCAL nPosINI,nPosFIN

  nPosINI:= At( "<", oSender:aItems[oSender:nIndex] )
  nPosFIN:= At( ">", oSender:aItems[oSender:nIndex] )

  ::cTipoComprobante:= SubStr( oSender:aItems[oSender:nIndex], nPosINI+1, 1 )

  IF ::cTipoComprobante=="E"
      ::oED_UsoCFDI:Value:= "G02"
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD CbxTipoComprobanteChange( oSender, nIndex, nOldIndex ) CLASS TFormABCDatosFiscales
  LOCAL nPosINI,nPosFIN

  nPosINI:= At( "<", oSender:aItems[oSender:nIndex] )
  nPosFIN:= At( ">", oSender:aItems[oSender:nIndex] )

  ::cTipoComprobante:= SubStr( oSender:aItems[oSender:nIndex], nPosINI+1, 1 )

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_FormaDePagoaBtnClick( oSender, Value ) CLASS TFormABCDatosFiscales
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_formaspago ORDER BY id_formaspago"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:=  "FORMAS_PAGO"
  oCata:cText:= "Catálogo Formas de Pagos"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_formaspago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_pago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_FormaDePago:Value:= oCata:cID_Codigo
     ::oNE_FormaDePago:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_FormaDePagoaExit( oSender, oNextCtl ) CLASS TFormABCDatosFiscales
  LOCAL cValor,cSQLQuery

  cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
              "id_formaspago='"+oSender:value+"'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF cValor==NIL
     AvisoGrande("No existe la forma de pago en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_FormaDePago:Value:= cValor

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_MetodoDePagoBtnClick( oSender, Value ) CLASS TFormABCDatosFiscales
  LOCAL cSQLQuery,oCata,oSQLTabla,nn,aMetodos

   aMetodos:= { "PUE Pago en una sola exhibición", ;
                "PIP Pago inicial y parcialidades", ;
                "PPD Pago en parcialidades o diferido"}

   WITH OBJECT oSQLTabla:= TMemDataSet():New( Self )
       :lAbortOnErrors:= .F.
       :lDisplayErrors:= .T.
       :lReadOnly:= .F.
       :Create()
       WITH OBJECT :AddField( "id_metodopago" )
            :cType:= "C"
            :nLen := 3
       END WITH
       WITH OBJECT :AddField( "nombre_metodopago" )
            :cType:= "C"
            :nLen := 30
       END WITH
       :Open()
       FOR nn:= 1 TO 3
          :AddNew()
          :id_metodopago:= Left( aMetodos[nn], 3 )
          :nombre_metodopago:= SubStr( aMetodos[nn], 5 )
          :Update()
       NEXT
       :GoTop()
   END WITH

  oCata:= TFormHelpTablas():New( Self )
  oCata:cTableName:=  "METODO_PAGO"
  oCata:cText:= "Catálogo de Método de Pago"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_metodopago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_metodopago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla:Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_MetodoDePago:Value:= oCata:cID_Codigo
     ::oNE_MetodoDePago:Value:= oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_MetodoDePagoExit( oSender, oNextCtl ) CLASS TFormABCDatosFiscales

   IF ::oED_MetodoDePago:value=="PUE"
      ::oNE_MetodoDePago:Value:= "Pago en una sola exhibición"
   ELSEIF ::oED_MetodoDePago:value=="PIP"
      ::oNE_MetodoDePago:Value:= "Pago inicial y parcialidades"
   ELSEIF ::oED_MetodoDePago:value=="PPD"
      ::oNE_MetodoDePago:Value:= "Pago en parcialidades o diferido"
   ELSE
      ::oNE_MetodoDePago:Value:= ""
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_TipoImpuestoBtnClick( oSender, Value ) CLASS TFormABCDatosFiscales
  LOCAL cSQLQuery,oCata,oSQLTabla,nn,aMetodos

   aMetodos:= { "001 ISR", "002 IVA", "003 IEPS" }

   WITH OBJECT oSQLTabla:= TMemDataSet():New( Self )
       :lAbortOnErrors:= .F.
       :lDisplayErrors:= .T.
       :lReadOnly:= .F.
       :Create()
       WITH OBJECT :AddField( "id_impuesto" )
            :cType:= "C"
            :nLen := 3
       END WITH
       WITH OBJECT :AddField( "nombre_impuesto" )
            :cType:= "C"
            :nLen := 30
       END WITH
       :Open()
       FOR nn:= 1 TO 3
          :AddNew()
          :id_impuesto:= Left( aMetodos[nn], 3 )
          :nombre_impuesto:= SubStr( aMetodos[nn], 5 )
          :Update()
       NEXT
       :GoTop()
   END WITH

  oCata:= TFormHelpTablas():New( Self )
  oCata:cTableName:=  "TIPOS_IVA"
  oCata:cText:= "Catálogo Tipos de Impuestos"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_impuesto"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 150
            :oDataField := "nombre_impuesto"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla:Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_TipoDeImpuesto:Value:= oCata:cID_Codigo
     ::oNE_TipoDeImpuesto:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_TipoImpuestoExit( oSender, oNextCtl ) CLASS TFormABCDatosFiscales

  IF oSender:value=="001"
     ::oNE_TipoDeImpuesto:Value:= "ISR"
  ELSEIF oSender:value=="002"
     ::oNE_TipoDeImpuesto:Value:= "IVA"
  ELSEIF oSender:value=="003"
     ::oNE_TipoDeImpuesto:Value:= "IEPS"
  ELSE
     AvisoGrande("No existe el tipo de impuresto en el catalog del SAT" )
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormABCDatosFiscales
  LOCAL cSQLQuery,cUsoCFDI

  cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='"+oSender:value+"'"
  ::oNE_UsoCFDI:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)

RETURN .T.

//------------------------------------------------------------------------------

METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormABCDatosFiscales
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_usocfdi_sat ORDER BY id_usocfdi"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:= "USO_CFDI"
  oCata:cText:= "Catálogo Usos de CFDI"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_usocfdi"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_usocfdi"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_UsoCFDI:Value:= oCata:cID_Codigo
     ::oNE_UsoCFDI:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormABCDatosFiscales
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_regimenfiscal ORDER BY id_regimen"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:= "REGIMEN_FISCAL"
  oCata:cText:= "Catálogo Régimen Fiscal"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_regimen"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_regimen"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_Regimen:Value:= oCata:cID_Codigo
     ::oNE_RegimenReceptor:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormABCDatosFiscales
  LOCAL cSQLQuery,cRegimen

  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='"+oSender:value+"'"
  cRegimen:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  IF Empty(cRegimen)
     AvisoGrande("No existe el REGIMEN en el catalog del SAT" )
     oSender:SetFocus(.T.)
     RETURN .F.
  ENDIF
  ::oNE_RegimenReceptor:Value:= cRegimen

RETURN Nil

//------------------------------------------------------------------------------
