/*
 * Proyecto: FacturaCFDI
 * Fichero: RepMensual.prg
 * Descripción:
 * Autor:
 * Fecha: 22/02/2014
 */

#include "Xailer.ch"
#INCLUDE "FastRepH.ch"

STATIC lShowCustName:=.F.

CLASS TFormRepMensual FROM TForm

   COMPONENT oBevel1
   COMPONENT oLabel1
   COMPONENT oSQLFacturas
   COMPONENT oSQLEmpresas
   COMPONENT oFolder1
   COMPONENT oFolderPage1
   COMPONENT oFolderPage2
   COMPONENT oLabel6
   COMPONENT oLabel7
   COMPONENT oLabel8
   COMPONENT oCbxTipoPago
   COMPONENT oChkRfcGenerico
   COMPONENT oFolderPage3
   COMPONENT oLabel9
   COMPONENT oLabel10
   COMPONENT oED_FechaDosVende
   COMPONENT oED_FechaUnoVende
   COMPONENT oLabel11
   COMPONENT oED_Vendedor
   COMPONENT oNE_Vendedor
   COMPONENT oFolderPage4
   COMPONENT oLabel12
   COMPONENT oLabel13
   COMPONENT oBevel3
   COMPONENT oBevel5
   COMPONENT oGB_Cliente
   COMPONENT oED_RFC
   COMPONENT oNE_NombreCliente
   COMPONENT oBevel6
   COMPONENT oLabel5
   COMPONENT oBevel7
   COMPONENT oBevel8
   COMPONENT oBevel9
   COMPONENT oLabel14
   COMPONENT oBevel10
   COMPONENT oCbxTipoPago
   COMPONENT oBevel4
   COMPONENT oLabel2
   COMPONENT oBevel11
   COMPONENT oED_FechaDesde
   COMPONENT oLabel3
   COMPONENT oED_FechaHasta
   COMPONENT oED_Vendedor
   COMPONENT oLabel15
   COMPONENT oNE_NombreVendedor
   COMPONENT oLabel16
   COMPONENT oTabsFolderPage1
   COMPONENT oBevel13
   COMPONENT oBevel14
   COMPONENT oLabel17
   COMPONENT oBevel15
   COMPONENT oDE_Inicio
   COMPONENT oLabel18
   COMPONENT oDE_Final
   COMPONENT oBevel2
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oBevel16
   COMPONENT oBtnOkResumen
   COMPONENT oBtnCancelResumen
   COMPONENT oRMTipoCFDI

   DATA aClientes,lPorCliente,lFacsCanceladas,cTipoCFDI,aConsumoKilos

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD ED_VendedorBtnClick( oSender, Value )
   METHOD ED_VendedorExit( oSender, oNextCtl )
   METHOD FormShow( oSender )
   METHOD ED_RFCBtnClick( oSender, Value )
   METHOD ED_RFCExit( oSender, oNextCtl )
   METHOD BtnAceptarClick( oSender )
   METHOD BtnCancelarClick( oSender )
   METHOD BtnOkResumenClick( oSender )
   METHOD ED_FechaHastaExit( oSender, oNextCtl )
   METHOD ED_FechaDesdeExit( oSender, oNextCtl )

ENDCLASS

#include "RepMensual.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormRepMensual

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
  WITH OBJECT ::oSQLEmpresas
    :oDataSource:= AppData:oMySqlMain
    :cSelect    := "SELECT * FROM cat_empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END
  ::oCbxTipoPago:nIndex:= 1
  ::oRMTipoCFDI:nIndex:= 1
  ::cTipoCFDI:= ::oSQLEmpresas:tipo_factura
  ::lPorCliente:= .F.
  ::lFacsCanceladas:= .F.
  ::oFolder1:nIndex:= 1
  ::oED_FechaHasta:Value:= Date()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormRepMensual
  Wait_Off()
  IF ::oSQLEmpresas:nif == "MOEC900220Q87" .OR. ;
     ::oSQLEmpresas:nif == "MOEL950228RS9" .OR. ;
     ::oSQLEmpresas:nif == "RRU250415769"
     ::oRMTipoCFDI:aItems:= { "<Todos>",;
                             "Ingresos (PUE-PPD)",;
                             "Ingresos Un Solo Pago (PUE)",;
                             "Ingresos en Parcialidades (PPD)",;
                             "Egresos (Nota de Crédito)", ;
                             "Recepción de Pagos",;
                             "Ventas al Público en General XAXX-010101000",;
                             "Facturas Sin IVA (Kilos)",;
                             "Facturas <CANCELADAS>" }
  ELSE
     ::oRMTipoCFDI:aItems:= { "<Todos>",;
                             "..","..","..","..", "..",;
                             "Ventas al Público en General XAXX-010101000",;
                             "Facturas Sin IVA (Kilos)",;
                             "Facturas <CANCELADAS>", ;
                             "Acumulado por Día"}
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
STATIC FUNCTION CrearHojaExcel( dFechaUno, dFechaDos, Self )
//------------------------------------------------------------------------------
  LOCAL oXML,oSheet,nCols,lMesas,nLineas,cEmpresa,aItems,cSQLQuery
  LOCAL cFile,lPrimero,hDatos,nLenArray,cProducto,nn,lTotales,aTotales,cNombreSuc,nDesctos
  LOCAL dFechaTit,oExcel,nLenPagos,nSubTotal,nIva,nTotal,aFormasPago,nISR,cTipoComprobante

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
  aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cFile:= "\Facturas_del_"+StrTran(DToC(dFechaUno),"/","_")+"_al_"+StrTran(DToC(dFechaDos),"/","_")+".xml"

  cFile:= GetFolderPersonal() + cFile

  oXML:= ExcelWriterXML():New(cFile)
  oXML:setOverwriteFile(.t.)
  oXML:showErrorSheet( .T. )

  oSheet:= oXML:addSheet('Facturas por Periodo')
  nLineas:= 0

  WITH OBJECT oXML:addStyle( 'totales' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(12)
       :bgColor('#AEAAAA')
  END WITH
  WITH OBJECT oXML:addStyle( 'numberCan' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('numberx')
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
       :bgColor('#FF4500') // ROJO
  END WITH
  WITH OBJECT oXML:addStyle('Heads')
      :alignHorizontal('Center')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#AEAAAA')
  END WITH
  WITH OBJECT oXML:addStyle('Celdas')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('celdasx')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#FF4500') // ROJO
  END WITH
  oSheet:writeString(++nLineas,1,"REPORTE DE VENTAS")
  oSheet:writeString(++nLineas,1,"POR FECHA DEL:"+DToC(dFechaUno)+" AL "+DToC(dFechaDos) )
  oSheet:writeString(++nLineas,1,DToC( Date() ) + " " + Time() )
  oSheet:writeString(++nLineas,1,Application:oMainForm:oLBExEmpresa:cText )
  IF ::oED_Vendedor:Value!=NIL
     IF !Empty(::oED_Vendedor:Value)
        oSheet:writeString(++nLineas,1,::oED_Vendedor:Value + " " + ::oNE_Vendedor:Value  )
     ENDIF
  ENDIF
  FOR nCols:= 1 TO 2
      oSheet:columnWidth( nCols, 80 )
  NEXT
  oSheet:columnWidth( 3, 90 )
  oSheet:columnWidth( 4, 200 )

  FOR nCols:= 5 TO 7
      oSheet:columnWidth( nCols, 80 )
  NEXT
  FOR nCols:= 8 TO 9
      oSheet:columnWidth( nCols, 80 )
  NEXT
  FOR nCols:= 11 TO 14
      oSheet:columnWidth( nCols, 110 )
  NEXT
  aItems:= { "TIPO FACTURA",;     // 1
             "FECHA", ;           // 2
             "FOLIO", ;           // 3
             "RFC", ;             // 4
             "CLIENTE", ;         // 5
             "SUBTOTAL", ;        // 6
             "DESCUENTOS", ;      // 7
             "IVA",;              // 8    7
             "ISR",;              // 9    8
             "TOTAL", ;           // 10   9
             "FORMA PAGO",;       // 11  10
             "PROPINA",;          // 12  11
             "DETALLADO",;        // 13  12
             "CUENTA",;           // 14  13
             "EMISION",;          // 15  14
             "UUID", ;            // 16  15
             "METODO PAGO",;      // 17  16
             "CUENTA PAGO",;      // 18  17
             "FOLIO VENTA",;      // 19  18
             "FECHA VENTA", ;     // 20  19
             "TOTAL VENTA"}       // 21  20
  ++nLineas
  ++nLineas
  FOR nCols:= 1 TO 20
      oSheet:writeString( nLineas, nCols, aItems[nCols], 'Heads' )
  NEXT
  nSubTotal:= 0
  nIva:= 0
  nTotal:= 0
  nISR:= 0
  nDesctos:= 0
  // 04-tarjeta credito
  // 28-Tarjeta debito
  ::oSQLFacturas:GoTop()
  DO WHILE !::oSQLFacturas:EOF()
     ++nLineas
     cTipoComprobante:= IF(::oSQLFacturas:tipo_comprobante=="I", "I-ngreso", ;
                        IF(::oSQLFacturas:tipo_comprobante=="E", "E-greso", ;
                        IF(::oSQLFacturas:tipo_comprobante=="T", "T-raslado", ;
                        IF(::oSQLFacturas:tipo_comprobante=="N", "T-ómina", ;
                        IF(::oSQLFacturas:tipo_comprobante=="P", "P-Complemento de pago",""))))) ;

     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:tipo_comprobante!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas, 1, cTipoComprobante, 'celdasx' )
           ELSE
              oSheet:writeString( nLineas, 1, cTipoComprobante, 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:tipo_comprobante!=NIL
           oSheet:writeString( nLineas, 1, cTipoComprobante, 'Celdas' )
        ENDIF
     ENDIF

     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:fecha_factura!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas, 2, DToC(::oSQLFacturas:fecha_factura), 'celdasx' )
           ELSE
              oSheet:writeString( nLineas, 2, DToC(::oSQLFacturas:fecha_factura), 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:fecha_factura!=NIL
           oSheet:writeString( nLineas, 2, DToC(::oSQLFacturas:fecha_factura), 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:folio_factura!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas, 3, ::oSQLFacturas:folio_factura, 'celdasx' )
           ELSE
              oSheet:writeString( nLineas, 3, ::oSQLFacturas:folio_factura, 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:folio_factura!=NIL
           oSheet:writeString( nLineas, 3, ::oSQLFacturas:folio_factura, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:rfc_cliente!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas, 4, ::oSQLFacturas:rfc_cliente, 'celdasx' )
           ELSE
              oSheet:writeString( nLineas, 4, ::oSQLFacturas:rfc_cliente, 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:rfc_cliente!=NIL
           oSheet:writeString( nLineas, 4, ::oSQLFacturas:rfc_cliente, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:rfc_cliente!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas, 5, ::oSQLFacturas:nom_cliente, 'celdasx' )
           ELSE
              oSheet:writeString( nLineas, 5, ::oSQLFacturas:nom_cliente, 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:rfc_cliente!=NIL
           oSheet:writeString( nLineas, 5, ::oSQLFacturas:nom_cliente, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:sumatoria > 0
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas, 6, ::oSQLFacturas:sumatoria, 'numberx' )
           ELSE
              oSheet:writeNumber( nLineas, 6, ::oSQLFacturas:sumatoria, 'numberCan' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:sumatoria > 0
           oSheet:writeNumber( nLineas, 6, ::oSQLFacturas:sumatoria, 'numberCan' )
           nSubTotal:= nSubTotal + ::oSQLFacturas:sumatoria
        ENDIF
     ENDIF

     // DESCUENTOS
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:descuentos > 0
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas, 7, ::oSQLFacturas:descuentos, 'numberx' )
           ELSE
             oSheet:writeNumber( nLineas, 7, ::oSQLFacturas:descuentos, 'numberCan' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:descuentos > 0
           oSheet:writeNumber( nLineas, 7, ::oSQLFacturas:descuentos, 'numberCan' )
           nDesctos:= nDesctos + ::oSQLFacturas:descuentos
        ENDIF
     ENDIF

     // IVA
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:iva > 0
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas, 8, ::oSQLFacturas:iva, 'numberx' )
           ELSE
             oSheet:writeNumber( nLineas, 8, ::oSQLFacturas:iva, 'numberCan' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:iva > 0
           oSheet:writeNumber( nLineas, 8, ::oSQLFacturas:iva, 'numberCan' )
           nIva:= nIva + ::oSQLFacturas:iva
        ENDIF
     ENDIF

     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:isr_retenido > 0
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas,9, ::oSQLFacturas:isr_retenido, 'numberx' )
           ELSE
              oSheet:writeNumber( nLineas,9, ::oSQLFacturas:isr_retenido, 'numberCan' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:isr_retenido > 0
           oSheet:writeNumber( nLineas,9, ::oSQLFacturas:isr_retenido, 'numberCan' )
           nISR:= nISR + ::oSQLFacturas:isr_retenido
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:total > 0
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas,10, ::oSQLFacturas:total, 'numberx' )
           ELSE
              oSheet:writeNumber( nLineas,10, ::oSQLFacturas:total, 'numberCan' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:total > 0
           nTotal:= nTotal + ::oSQLFacturas:total
           oSheet:writeNumber( nLineas,10, ::oSQLFacturas:total, 'numberCan' )
        ENDIF
     ENDIF
     nLenArray:= Len(aFormasPago)
     FOR nn:= 1 TO nLenArray
         IF aFormasPago[nn,1]==::oSQLFacturas:forma_pago
            IF ::oSQLFacturas:estatus=="X"
               IF ! ::lFacsCanceladas
                  oSheet:writeNumber( nLineas,11, ::oSQLFacturas:forma_pago+" "+HB_AnsiToOem(aFormasPago[nn,2]), 'celdasx' )
               ELSE
                 oSheet:writeNumber( nLineas,11, ::oSQLFacturas:forma_pago+" "+HB_AnsiToOem(aFormasPago[nn,2]), 'Celdas' )
               ENDIF
            ELSE
               oSheet:writeNumber( nLineas,11, ::oSQLFacturas:forma_pago+" "+HB_AnsiToOem(aFormasPago[nn,2]), 'Celdas' )
            ENDIF
         ENDIF
     NEXT nn
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:tipo_consumo=="Global" .AND. ;
           At( "PROPINAS",::oSQLFacturas:notas ) > 0
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas,12, ::oSQLFacturas:total, 'numberx' )
           ELSE
              oSheet:writeNumber( nLineas,12, ::oSQLFacturas:total, 'numberCan' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:tipo_consumo=="Global" .AND. ;
           At( "PROPINAS",::oSQLFacturas:notas ) > 0
           oSheet:writeNumber( nLineas,12, ::oSQLFacturas:total, 'numberCan' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:tipo_consumo=="Detallado"
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas,13, ::oSQLFacturas:total, 'numberx' )
           ELSE
              oSheet:writeNumber( nLineas, 13, ::oSQLFacturas:total, 'numberCan' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:tipo_consumo=="Detallado"
           oSheet:writeNumber( nLineas, 13, ::oSQLFacturas:total, 'numberCan' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:cuenta_pago!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas,14, ::oSQLFacturas:cuenta_pago, 'celdasx' )
           ELSE
              oSheet:writeNumber( nLineas,14, ::oSQLFacturas:cuenta_pago, 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:cuenta_pago!=NIL
           oSheet:writeNumber( nLineas,14, ::oSQLFacturas:cuenta_pago, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:fecha_timbrado!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas,15, ::oSQLFacturas:fecha_timbrado, 'celdasx' )
           ELSE
             oSheet:writeString( nLineas,15, ::oSQLFacturas:fecha_timbrado, 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:fecha_timbrado!=NIL
           oSheet:writeString( nLineas,15, ::oSQLFacturas:fecha_timbrado, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:uuid!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas,16, ::oSQLFacturas:uuid, 'celdasx' )
           ELSE
              oSheet:writeString( nLineas,16, ::oSQLFacturas:uuid, 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:uuid!=NIL
           oSheet:writeString( nLineas,16, ::oSQLFacturas:uuid, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:metodo_pago!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas,17, ::oSQLFacturas:metodo_pago, 'celdasx' )
           ELSE
              oSheet:writeString( nLineas,17, ::oSQLFacturas:metodo_pago, 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:metodo_pago!=NIL
           oSheet:writeString( nLineas,17, ::oSQLFacturas:metodo_pago, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:cuenta_pago!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas,18, ::oSQLFacturas:cuenta_pago, 'celdasx' )
           ELSE
              oSheet:writeString( nLineas,18, ::oSQLFacturas:cuenta_pago, 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:cuenta_pago!=NIL
           oSheet:writeString( nLineas,18, ::oSQLFacturas:cuenta_pago, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:folio_venta!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas,19, ::oSQLFacturas:folio_venta, 'celdasx' )
           ELSE
              oSheet:writeString( nLineas,19, ::oSQLFacturas:folio_venta, 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:folio_venta!=NIL
           oSheet:writeString( nLineas,19, ::oSQLFacturas:folio_venta, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:fecha_venta!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas,20, DToC(::oSQLFacturas:fecha_venta), 'celdasx' )
           ELSE
              oSheet:writeString( nLineas,20, DToC(::oSQLFacturas:fecha_venta), 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:fecha_venta!=NIL
           oSheet:writeString( nLineas,20, DToC(::oSQLFacturas:fecha_venta), 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:total_venta > 0
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas,21, ::oSQLFacturas:total_venta, 'numberx' )
           ELSE
              oSheet:writeNumber( nLineas,21, ::oSQLFacturas:total_venta, 'numberCan' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:total_venta > 0
           oSheet:writeNumber( nLineas,21, ::oSQLFacturas:total_venta, 'numberCan' )
        ENDIF
     ENDIF
     ::oSQLFacturas:skip()
  ENDDO
  ++nLineas
  oSheet:writeString( nLineas, 4, "TOTALES (Solo Facturas Vigentes)", 'Heads' )
  oSheet:writeNumber( nLineas, 6, nSubTotal, 'totales' )

  oSheet:writeNumber( nLineas, 7, nDesctos, 'totales' )

  oSheet:writeNumber( nLineas, 8, nIva, 'totales' )
  oSheet:writeNumber( nLineas, 9, nISR, 'totales' )
  oSheet:writeNumber( nLineas,10, nTotal, 'totales' )
  aTotales := { 0, 0, 0, 0 }
  Wait_Off()
  ::Enable()
  ::SetFocus(.T.)
  oXML:writeData( cFile )
  TRY
      oExcel:= GetActiveObject( "Excel.Application" )
  CATCH
     TRY
        oExcel:= CreateObject( "Excel.Application" )
     CATCH
        Alert( "ERROR! Excel not available. [" + Ole2TxtError()+ "]" )
        RETURN .F.
     END
  END
  oExcel:WorkBooks:Open( cFile )
  oExcel:visible:= .T.
  oExcel:= NIL

 RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION CrearHojaExcelKilos( dFechaUno, dFechaDos, Self )
//------------------------------------------------------------------------------
  LOCAL oXML,oSheet,nCols,lMesas,nLineas,cEmpresa,aItems,cSQLQuery,aFolios,nTotalTasaCero,nTransfer
  LOCAL cFile,lPrimero,hDatos,nLenArray,cProducto,nn,lTotales,aTotales,cNombreSuc,nPropinas,nTarjetas
  LOCAL dFechaTit,oExcel,nLenPagos,nSubTotal,nIva,nTotal,aFormasPago,nISR,cFormaDePago,xValue,oSQLPropinas

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
  aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cFile:= "\Facturas kilos_"+StrTran(DToC(dFechaUno),"/","_")+"_al_"+StrTran(DToC(dFechaDos),"/","_")+".xml"

  cFile:= GetFolderPersonal() + cFile

  oXML:= ExcelWriterXML():New(cFile)
  oXML:setOverwriteFile(.t.)
  oXML:showErrorSheet( .T. )

  oSheet:= oXML:addSheet('Facturas por Periodo')
  nLineas:= 0

  WITH OBJECT oXML:addStyle( 'totales' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(12)
       :bgColor('#AEAAAA')
  END WITH
  WITH OBJECT oXML:addStyle( 'numberCan' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('numberx')
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
       :bgColor('#FF4500') // ROJO
  END WITH
  WITH OBJECT oXML:addStyle('Heads')
      :alignHorizontal('Center')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#AEAAAA')
  END WITH
  WITH OBJECT oXML:addStyle('Celdas')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('celdasx')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#FF4500') // ROJO
  END WITH

  oSheet:writeString(++nLineas,1,::oSQLEmpresas:nombre_comercial )
  oSheet:writeString(++nLineas,1,"REPORTE DE VENTAS")
  oSheet:writeString(++nLineas,1,"POR FECHA DEL:"+DToC(dFechaUno)+" AL "+DToC(dFechaDos) )
  oSheet:writeString(++nLineas,1,DToC( Date() ) + " " + Time() )

  oSheet:columnWidth( 1, 80 )
  oSheet:columnWidth( 2, 80 )
  oSheet:columnWidth( 3, 90 )
  oSheet:columnWidth( 4,200 )
  oSheet:columnWidth( 5, 80 )
  oSheet:columnWidth( 6, 80 )
  oSheet:columnWidth( 7, 80 )
  oSheet:columnWidth( 8, 80 )
  oSheet:columnWidth( 9, 80 )
  oSheet:columnWidth(10, 80 )
  oSheet:columnWidth(11, 80 )
  oSheet:columnWidth(12,120 )

  aItems:= { "FECHA",;              // 1
             "FOLIO",;              // 2
             "RFC",;                // 3
             "CLIENTE",;            // 4
             "SUBTOTAL", ;          // 5
             "IVA",;                // 6
             "TOTAL",;              // 7
             "Tasa CERO",;          // 8
             "TARJETAS", ;          // 9
             "PROPINAS",  ;         // 10
             "TRANSFERENCIAS",;     // 11
             "FORMA PAGO" }         // 12
  ++nLineas
  ++nLineas

  FOR nCols:= 1 TO 11
      oSheet:writeString( nLineas, nCols, aItems[nCols], 'Heads' )
  NEXT

  nSubTotal:= 0
  nIva:= 0
  nTotal:= 0
  nISR:= 0
  nTotalTasaCero:= 0
  nPropinas:= 0
  nTarjetas:= 0
  nTransfer:= 0

  ::oSQLFacturas:GoTop()
  DO WHILE !::oSQLFacturas:EOF()
     ++nLineas
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:fecha_factura!=NIL
           oSheet:writeString( nLineas, 1, DToC(::oSQLFacturas:fecha_factura), 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:fecha_factura!=NIL
           oSheet:writeString( nLineas, 1, DToC(::oSQLFacturas:fecha_factura), 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:folio_factura!=NIL
           oSheet:writeString( nLineas, 2, ::oSQLFacturas:folio_factura, 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:folio_factura!=NIL
           oSheet:writeString( nLineas, 2, ::oSQLFacturas:folio_factura, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:rfc_cliente!=NIL
           oSheet:writeString( nLineas, 3, ::oSQLFacturas:rfc_cliente, 'celdasx' )
           oSheet:writeString( nLineas, 4, ::oSQLFacturas:nom_cliente, 'Celdas' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:rfc_cliente!=NIL
           oSheet:writeString( nLineas, 3, ::oSQLFacturas:rfc_cliente, 'Celdas' )
           oSheet:writeString( nLineas, 4, ::oSQLFacturas:nom_cliente, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:sumatoria > 0
           oSheet:writeNumber( nLineas, 5, ::oSQLFacturas:sumatoria, 'numberx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:sumatoria > 0
           oSheet:writeNumber( nLineas, 5, ::oSQLFacturas:sumatoria, 'numberCan' )
           nSubTotal:= nSubTotal + ::oSQLFacturas:sumatoria
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:iva > 0
           oSheet:writeNumber( nLineas, 6, ::oSQLFacturas:iva, 'numberx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:iva > 0
           oSheet:writeNumber( nLineas, 6, ::oSQLFacturas:iva, 'numberCan' )
           nIva:= nIva + ::oSQLFacturas:iva
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:total > 0
           oSheet:writeNumber( nLineas,7, ::oSQLFacturas:total, 'numberx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:total > 0
           nTotal:= nTotal + ::oSQLFacturas:total
           oSheet:writeNumber( nLineas,7, ::oSQLFacturas:total, 'numberCan' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:FieldExist("factura_kilos")
           IF ::oSQLFacturas:factura_kilos=="S"
              IF ::oSQLFacturas:total > 0
                  oSheet:writeNumber( nLineas,8, ::oSQLFacturas:total, 'numberx' )
              ENDIF
           ELSE
              FOR EACH aFolios IN ::aConsumoKilos
                  IF aFolios[1]==::oSQLFacturas:folio_factura
                     IF ::oSQLFacturas:total > 0
                         oSheet:writeNumber( nLineas,8, ::oSQLFacturas:total, 'numberx' )
                     ENDIF
                  ENDIF
              NEXT
           ENDIF
        ELSE
           FOR EACH aFolios IN ::aConsumoKilos
               IF aFolios[1]==::oSQLFacturas:folio_factura
                  IF ::oSQLFacturas:total > 0
                      oSheet:writeNumber( nLineas,8, ::oSQLFacturas:total, 'numberx' )
                  ENDIF
               ENDIF
           NEXT
        ENDIF
     ELSE
        IF ::oSQLFacturas:FieldExist("factura_kilos")
           IF ::oSQLFacturas:factura_kilos=="S"
              IF ::oSQLFacturas:total > 0
                 oSheet:writeNumber( nLineas,8, ::oSQLFacturas:total, 'numberCan' )
                  nTotalTasaCero:= nTotalTasaCero + ::oSQLFacturas:total
              ENDIF
           ELSE
              FOR EACH aFolios IN ::aConsumoKilos
                  IF aFolios[1]==::oSQLFacturas:folio_factura
                     IF ::oSQLFacturas:total > 0
                        oSheet:writeNumber( nLineas,8, ::oSQLFacturas:total, 'numberCan' )
                        nTotalTasaCero:= nTotalTasaCero + ::oSQLFacturas:total
                     ENDIF
                  ENDIF
              NEXT
           ENDIF
        ELSE
           FOR EACH aFolios IN ::aConsumoKilos
               IF aFolios[1]==::oSQLFacturas:folio_factura
                  IF ::oSQLFacturas:total > 0
                     oSheet:writeNumber( nLineas,8, ::oSQLFacturas:total, 'numberCan' )
                  ENDIF
               ENDIF
           NEXT
        ENDIF
     ENDIF

     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:forma_pago=="28" .OR. ::oSQLFacturas:forma_pago=="04"
           IF ::oSQLFacturas:total > 0
              oSheet:writeNumber( nLineas,9, ::oSQLFacturas:total, 'numberx' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:forma_pago=="28" .OR. ::oSQLFacturas:forma_pago=="04"
           IF ::oSQLFacturas:total > 0
              nTarjetas+=::oSQLFacturas:total
              oSheet:writeNumber( nLineas,9, ::oSQLFacturas:total, 'numberCan' )
           ENDIF
        ENDIF
     ENDIF

     cSQLQuery:= "SELECT SUM(propina_tarjeta) AS total_propinas FROM mesas_historico WHERE " + ;
                 "fecha_venta='" + DToS(::oSQLFacturas:fecha_factura) + "' AND "+ ;
                 "folio_factura='"+::oSQLFacturas:folio_factura+"'"
     oSQLPropinas:= AppData:oDSOreGTouch:Query( cSQLQuery )
     oSQLPropinas:nCursorLocation:= adUseClient
     oSQLPropinas:nCursorType:= adOpenDynamic
     oSQLPropinas:nLockType:= adLockOptimistic
     oSQLPropinas:Open()
     IF oSQLPropinas:total_propinas!=NIL
        IF oSQLPropinas:total_propinas > 0
           nPropinas:= nPropinas + oSQLPropinas:total_propinas
           IF ::oSQLFacturas:estatus=="X"
              oSheet:writeNumber( nLineas,10,oSQLPropinas:total_propinas, 'numberx' )
           ELSE
              oSheet:writeNumber( nLineas,10,oSQLPropinas:total_propinas, 'numberCan' )
           ENDIF
        ENDIF
     ENDIF

     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:forma_pago=="03"
           IF ::oSQLFacturas:total > 0
              oSheet:writeNumber( nLineas,11, ::oSQLFacturas:total, 'numberx' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:forma_pago=="03"
           IF ::oSQLFacturas:total > 0
              nTransfer+=::oSQLFacturas:total
              oSheet:writeNumber( nLineas,11, ::oSQLFacturas:total, 'numberCan' )
           ENDIF
        ENDIF
     ENDIF


     nLenArray:= Len(aFormasPago)
     IF ::oSQLFacturas:estatus=="X"
        FOR nn:= 1 TO nLenArray
            IF aFormasPago[nn,1]==::oSQLFacturas:forma_pago
               cFormaDePago:= aFormasPago[nn,2]
               oSheet:writeNumber( nLineas,12, ::oSQLFacturas:forma_pago+" "+cFormaDePago, 'celdasx' )
            ENDIF
         NEXT nn
     ELSE
        FOR nn:= 1 TO nLenArray
            IF aFormasPago[nn,1]==::oSQLFacturas:forma_pago
               cFormaDePago:= aFormasPago[nn,2]
               oSheet:writeNumber( nLineas,12, ::oSQLFacturas:forma_pago+" "+cFormaDePago, 'Celdas' )
            ENDIF
         NEXT nn
     ENDIF
     ::oSQLFacturas:skip()
  ENDDO

  ++nLineas
  oSheet:writeString( nLineas, 4, "TOTALES (Solo Facturas Vigentes)", 'Heads' )
  oSheet:writeNumber( nLineas, 5, nSubTotal, 'totales' )
  oSheet:writeNumber( nLineas, 6, nIva, 'totales' )
  oSheet:writeNumber( nLineas, 7, nTotal, 'totales' )
  oSheet:writeNumber( nLineas, 8, nTotalTasaCero, 'totales' )
  oSheet:writeNumber( nLineas, 9, nTarjetas, 'totales' )
  oSheet:writeNumber( nLineas,10, nPropinas, 'totales' )
  oSheet:writeNumber( nLineas,11, nTransfer, 'totales' )

  aTotales := { 0, 0, 0, 0 }

  oXML:writeData( cFile )

  TRY
      oExcel:= GetActiveObject( "Excel.Application" )
  CATCH
     TRY
        oExcel:= CreateObject( "Excel.Application" )
     CATCH
        Alert( "ERROR! Excel not available. [" + Ole2TxtError()+ "]" )
        RETURN .F.
     END
  END
  Wait_Off()
  ::Enable()
  ::SetFocus(.T.)
  oExcel:WorkBooks:Open( cFile )

  oExcel:visible:= .T.
  oExcel:= NIL

 RETURN NIL

//------------------------------------------------------------------------------
STATIC FUNCTION CreaRemisionesExcel( dFechaUno, dFechaDos, Self )
//------------------------------------------------------------------------------
  LOCAL oXML, oSheet, nCols, lMesas, nLineas, cEmpresa, aItems, cSQLQuery
  LOCAL cFile, lPrimero, hDatos, nLenArray, cProducto, nn, lTotales, aTotales, cNombreSuc
  LOCAL dFechaTit, oExcel,nLenPagos, nSubTotal,nIva,nTotal,aFormasDePagos

  Wait_On("generando hoja de excel" )

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
  aFormasDePagos:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  nLenPagos:= Len(aFormasDePagos)

  cFile:= "\Ventas_del_"+StrTran(DToC(dFechaUno),"/","_")+"_al_"+StrTran(DToC(dFechaDos),"/","_")+".xml"

  cFile:= GetFolderPersonal() + cFile

  oXML:= ExcelWriterXML():New(cFile)
  oXML:setOverwriteFile(.t.)
  oXML:showErrorSheet( .T. )

  oSheet:= oXML:addSheet('Remisiones por Periodo')
  nLineas:= 0

  WITH OBJECT oXML:addStyle( 'totales' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(12)
       :bgColor('#AEAAAA')
  END WITH
  WITH OBJECT oXML:addStyle( 'numberCan' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('numberx')
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
       :bgColor('#FF4500') // ROJO
  END WITH

  WITH OBJECT oXML:addStyle('Heads')
      :alignHorizontal('Center')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#AEAAAA')
  END WITH
  WITH OBJECT oXML:addStyle('Celdas')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('celdasx')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#FF4500') // ROJO
  END WITH

  oSheet:writeString(++nLineas,1,"REPORTE DE VENTAS POR VENDEDOR")
  oSheet:writeString(++nLineas,1,"POR FECHA DEL:"+DToC(dFechaUno)+" AL "+DToC(dFechaDos) )
  oSheet:writeString(++nLineas,1,DToC( Date() ) + " " + Time() )
  oSheet:writeString(++nLineas,1,::oED_Vendedor:Value + " " + ::oNE_Vendedor:Value  )

  FOR nCols:= 1 TO 2
      oSheet:columnWidth( nCols, 70 )
  NEXT

  oSheet:columnWidth( 3, 90 )
  oSheet:columnWidth( 4, 200 )

  FOR nCols:= 5 TO 7
      oSheet:columnWidth( nCols, 80 )
  NEXT
  FOR nCols:= 8 TO 9
      oSheet:columnWidth( nCols, 80 )
  NEXT
  FOR nCols:= 11 TO 14
      oSheet:columnWidth( nCols, 110 )
  NEXT
  aItems:= { "FECHA", "FOLIO", "RFC", "CLIENTE", "SUBTOTAL", "IVA", "TOTAL", ;
             "FORMA PAGO", "PROPINA", "DETALLADO", "CUENTA", "EMISION", "UUID", ;
             "METODO PAGO", "CUENTA PAGO", "FOLIO VENTA", "FECHA VENTA", ;
             "TOTAL VENTA" }
  ++nLineas
  ++nLineas
  FOR nCols:= 1 TO 14
      oSheet:writeString( nLineas, nCols, aItems[nCols], 'Heads' )
  NEXT
  nSubTotal:= 0
  nIva:= 0
  nTotal:= 0

  ::oSQLFacturas:GoTop()
  DO WHILE !::oSQLFacturas:EOF()
     ++nLineas
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:fecha_remision!=NIL
           oSheet:writeString( nLineas, 1, DToC(::oSQLFacturas:fecha_remision), 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:folio_remision!=NIL
           oSheet:writeString( nLineas, 2, ::oSQLFacturas:folio_remision, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:rfc_cliente!=NIL
           oSheet:writeString( nLineas, 3, ::oSQLFacturas:rfc_cliente, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:rfc_cliente!=NIL
           IF ! ::lFacsCanceladas
              oSheet:writeString( nLineas, 4, ::oSQLFacturas:nom_cliente, 'celdasx' )
           ELSE
              oSheet:writeString( nLineas, 4, ::oSQLFacturas:nom_cliente, 'Celdas' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:rfc_cliente!=NIL
           oSheet:writeString( nLineas, 4, ::oSQLFacturas:nom_cliente, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:sumatoria > 0
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas, 5, ::oSQLFacturas:sumatoria, 'numberx' )
           ELSE
              oSheet:writeNumber( nLineas, 5, ::oSQLFacturas:sumatoria, 'numberCan' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:sumatoria > 0
           oSheet:writeNumber( nLineas, 5, ::oSQLFacturas:sumatoria, 'numberCan' )
           nSubTotal:= nSubTotal + ::oSQLFacturas:sumatoria
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:iva > 0
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas, 6, ::oSQLFacturas:iva, 'numberx' )
           ELSE
             oSheet:writeNumber( nLineas, 6, ::oSQLFacturas:iva, 'numberCan' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:iva > 0
           oSheet:writeNumber( nLineas, 6, ::oSQLFacturas:iva, 'numberCan' )
           nIva:= nIva + ::oSQLFacturas:iva
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:total > 0
           IF ! ::lFacsCanceladas
              oSheet:writeNumber( nLineas, 7, ::oSQLFacturas:total, 'numberx' )
           ELSE
              oSheet:writeNumber( nLineas, 7, ::oSQLFacturas:total, 'numberCan' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:total > 0
           nTotal:= nTotal + ::oSQLFacturas:total
           oSheet:writeNumber( nLineas, 7, ::oSQLFacturas:total, 'numberCan' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:folio_venta!=NIL
           oSheet:writeString( nLineas,16, ::oSQLFacturas:folio_venta, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:fecha_venta!=NIL
           oSheet:writeString( nLineas,17, DToC(::oSQLFacturas:fecha_venta), 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:total_venta > 0
           oSheet:writeNumber( nLineas,18, ::oSQLFacturas:total_venta, 'numberCan' )
        ENDIF
     ENDIF
     ::oSQLFacturas:skip()
  ENDDO
  ++nLineas
  oSheet:writeString( nLineas, 4, "TOTALES (Solo Facturas Vigentes)", 'Heads' )
  oSheet:writeNumber( nLineas, 5, nSubTotal, 'totales' )
  oSheet:writeNumber( nLineas, 6, nIva, 'totales' )
  oSheet:writeNumber( nLineas, 7, nTotal, 'totales' )

  aTotales := { 0, 0, 0, 0 }


  oXML:writeData( cFile )

  TRY
      oExcel:= GetActiveObject( "Excel.Application" )
  CATCH
     TRY
        oExcel:= CreateObject( "Excel.Application" )
     CATCH
        Alert( "ERROR! Excel not available. [" + Ole2TxtError()+ "]" )
        RETURN .F.
     END
  END
  Wait_Off()
  ::Enable()
  ::SetFocus(.T.)
  oExcel:WorkBooks:Open( cFile )
  oExcel:visible:= .T.
  oExcel:= NIL

 RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_VendedorBtnClick( oSender, Value ) CLASS TFormRepMensual

   WITH OBJECT TFormHlpEmpleados():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_Empleado
          ::oNE_Vendedor:Value:= :cNAME_Empleado
       ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_VendedorExit( oSender, oNextCtl ) CLASS TFormRepMensual
   LOCAL cSQLQuery, cNombre

   cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados "+;
               "WHERE id_empleado='"+AllTrim(oSender:value)+"'"
   cNombre:= AppData:oMySQLMain:QueryValue(cSQLQuery)
   IF cNombre!=NIL .and. !Empty(cNombre)
      ::oNE_Vendedor:Value:= cNombre
   ELSE
      ::oNE_Vendedor:Value:= ""
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RFCBtnClick( oSender, Value ) CLASS TFormRepMensual
   WITH OBJECT TFormHelpClientes():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cRFC_Cliente
       ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RFCExit( oSender, oNextCtl ) CLASS TFormRepMensual
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  IF Empty(oSender:value)
     RETURN .T.
  ENDIF
  nLenRFC:= Len( AllTrim(oSender:value) )
  cRFC   := AllTrim(oSender:value )
  // OEMG680314RR7
  DO CASE
    CASE nLenRFC == 13
          FOR EACH cChar IN cRFC
              IF cChar:__EnumIndex() < 5
                 IF !HB_IsChar( cChar )
                     AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                     oSender:SetFocus()
                     RETURN .F.
                 ENDIF
              ENDIF
          NEXT
          nMes:= SubStr( cRFC, 7, 2 )
          IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
             AvisoGrande( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 7, 2 ) )
             oSender:SetFocus()
             RETURN .F.
          ENDIF
          nDia:= SubStr( cRFC, 9, 2 )
          IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
             AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 9, 2 ) )
             oSender:SetFocus()
             RETURN .F.
          ENDIF
    CASE nLenRFC == 12
          FOR EACH cChar IN cRFC
              IF cChar:__EnumIndex() < 4
                 IF !HB_IsChar( cChar )
                     AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                     oSender:SetFocus()
                     RETURN .F.
                 ENDIF
              ENDIF
          NEXT
          nMes:= SubStr( cRFC, 6, 2 )
          IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
             AvisoGrande( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 6, 2 ) )
             oSender:SetFocus()
             RETURN .F.
          ENDIF
          nDia:= SubStr( cRFC, 8, 2 )
          IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
             AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 8, 2 ) )
             oSender:SetFocus()
             RETURN .F.
          ENDIF
     OTHER
          AvisoGrande( "R.F.C. MAL FORMADO POR FAVOR VERIFIQUE.." )
          oSender:SetFocus()
          RETURN .F.
  ENDCASE
  cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente FROM cat_clientes "+;
              "WHERE nif='"+ ::oED_RFC:Value + "'"
  aClientes:= AppData:oMySqlMain:QueryArray( cSQLQuery )
  ::oNE_NombreCliente:Value:= aClientes[1,3]

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormRepMensual
  LOCAL cSQLQuery,cFechaUno,cFechaDos,cTipoDePago,cTipoDeCFDI,cSQLKilos

  IF ::oFolder1:nIndex==2
     ::GenerarResumenPorDia()
     RETURN NIL
  ENDIF

  IF ::oRMTipoCFDI:nIndex==10
     ::BtnOkResumenClick(oSender)
     RETURN .T.
  ENDIF
  cFechaUno:= DToS( ::oED_FechaDesde:Value )
  cFechaDos:= DToS( ::oED_FechaHasta:Value )

  cSQLQuery:= "SELECT * FROM facturas_historico WHERE"

  IF !Empty( ::oED_FechaDesde:Value ) .AND. !Empty( ::oED_FechaHasta:Value)
     cSQLQuery+= " fecha_factura>='" + cFechaUno + "' AND fecha_factura<='" + cFechaDos + "'"
     IF !Empty( ::oED_RFC:Value )
        cSQLQuery+= " AND rfc_cliente='"+::oED_RFC:Value+"'"
     ENDIF
     IF !Empty( ::oED_Vendedor:Value )
        cSQLQuery+= " AND id_vendedor='"+::oED_Vendedor:Value+"'"
     ENDIF
     IF ::oCbxTipoPago:nIndex!=0
        cTipoDePago:= ::oCbxTipoPago:cText
        DO CASE
           CASE cTipoDePago=="Efectivo"
                cTipoDePago:="01"
           CASE cTipoDePago=="Tarjeta de Crédito"
                cTipoDePago:="04"
           CASE cTipoDePago=="Tarjeta de Débito"
                cTipoDePago:="28"
           CASE cTipoDePago=="Solo Tarjetas"
                cTipoDePago:="888"
           CASE cTipoDePago=="<Todos>"
                cTipoDePago:=""
           OTHER
                cTipoDePago:=""
        ENDCASE
        IF !Empty(cTipoDePago)
           IF cTipoDePago:="888"
              cSQLQuery+= " AND forma_pago='04' OR forma_pago='28'"
           ELSE
              cSQLQuery+= " AND forma_pago='"+cTipoDePago+"'"
           ENDIF
        ENDIF
     ENDIF
     cTipoDeCFDI:= ""
     IF ::oRMTipoCFDI:nIndex==1
        cSQLQuery+= " AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"
     ELSEIF ::oRMTipoCFDI:nIndex==2
        IF ::oSQLEmpresas:nif == "MOEC900220Q87" .OR. ;
           ::oSQLEmpresas:nif == "MOEL950228RS9" .OR. ;
           ::oSQLEmpresas:nif == "RRU250415769"

           cSQLQuery+= " AND tipo_comprobante='I' AND (metodo_pago='PUE' OR metodo_pago='PPD') AND NOT (uuid IS NULL OR uuid = '')"+;
                       " ORDER BY fecha_factura,folio_factura"
        ELSE
           AvisoGrande("Opción invalidad..")
           RETURN .F.
        ENDIF
     ELSEIF ::oRMTipoCFDI:nIndex==3
        IF ::oSQLEmpresas:nif == "MOEC900220Q87" .OR. ;
           ::oSQLEmpresas:nif == "MOEL950228RS9" .OR. ;
           ::oSQLEmpresas:nif == "RRU250415769"
           cSQLQuery+= " AND tipo_comprobante='I' AND metodo_pago='PUE' AND NOT (uuid IS NULL OR uuid = '')"+;
                       " ORDER BY fecha_factura,folio_factura"
        ELSE
           AvisoGrande("Opción invalidad..")
           RETURN .F.
        ENDIF
     ELSEIF ::oRMTipoCFDI:nIndex==4
        IF ::oSQLEmpresas:nif == "MOEC900220Q87" .OR. ;
           ::oSQLEmpresas:nif == "MOEL950228RS9" .OR. ;
           ::oSQLEmpresas:nif == "RRU250415769"
           cSQLQuery+= " AND tipo_comprobante='I' AND metodo_pago='PPD' AND NOT (uuid IS NULL OR uuid = '')"+;
                       " ORDER BY fecha_factura,folio_factura"
        ELSE
           AvisoGrande("Opción invalidad..")
           RETURN .F.
        ENDIF
     ELSEIF ::oRMTipoCFDI:nIndex==5
        IF ::oSQLEmpresas:nif == "MOEC900220Q87" .OR. ;
           ::oSQLEmpresas:nif == "MOEL950228RS9" .OR. ;
           ::oSQLEmpresas:nif == "RRU250415769"
           cSQLQuery+= " AND tipo_comprobante='E'  AND NOT (uuid IS NULL OR uuid = '')"+;
                       " ORDER BY fecha_factura,folio_factura"
        ELSE
           AvisoGrande("Opción invalidad..")
           RETURN .F.
        ENDIF
     ELSEIF ::oRMTipoCFDI:nIndex==6
        IF ::oSQLEmpresas:nif == "MOEC900220Q87" .OR. ;
           ::oSQLEmpresas:nif == "MOEL950228RS9" .OR. ;
           ::oSQLEmpresas:nif == "RRU250415769"
           cSQLQuery+= " AND tipo_comprobante='P' AND NOT (uuid IS NULL OR uuid = '')"+;
                       " ORDER BY fecha_factura,folio_factura"
        ELSE
           AvisoGrande("Opción invalidad..")
           RETURN .F.
        ENDIF
     ELSEIF ::oRMTipoCFDI:nIndex==7
           cSQLQuery:= "SELECT * FROM facturas_historico "+;
                       "WHERE id_empresa='"   + AppData:cIDCompany + "' AND "+;
                       "fecha_factura>='" + cFechaUno + "' AND " + ;
                       "fecha_factura<='" + cFechaDos + "' AND " + ;
                       "rfc_cliente='XAXX010101000' AND "+ ;
                       "vigente='S' AND estatus='T' AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"
     ELSEIF ::oRMTipoCFDI:nIndex==8
        cSQLQuery:= "SELECT * FROM facturas_historico "+;
                    "WHERE id_empresa='"   + AppData:cIDCompany + "' AND "+;
                    "fecha_factura>='" + cFechaUno + "' AND " + ;
                    "fecha_factura<='" + cFechaDos + "' AND " + ;
                    "vigente='S' AND estatus='T' AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"

        cSQLKilos:= "SELECT folio_factura,nom_item FROM facturas_detalle "+;
                    "WHERE id_empresa='"   + AppData:cIDCompany + "' AND "+;
                    "fecha_factura>='" + cFechaUno + "' AND " + ;
                    "fecha_factura<='" + cFechaDos + "' AND " + ;
                    "unidad_sat='KGM'"

         ::aConsumoKilos:= AppData:oMySqlMain:QueryArray(cSQLKilos)
     ELSEIF ::oRMTipoCFDI:nIndex==9
         cSQLQuery:= "SELECT * FROM facturas_historico WHERE fecha_factura>='" + cFechaUno + "' AND " + ;
                     "fecha_factura<='" + cFechaDos + "' AND " + ;
                     "estatus='X' AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"
     ELSEIF ::oRMTipoCFDI:nIndex==10
         cSQLQuery:= "SELECT * FROM facturas_historico WHERE fecha_factura>='" + cFechaUno + "' AND " + ;
                     "fecha_factura<='" + cFechaDos + "' " + ;
                     "AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"

     ENDIF
  ELSE
     IF !Empty( ::oED_RFC:Value )
        cSQLQuery:= "SELECT * FROM facturas_historico WHERE "
        cSQLQuery+= "rfc_cliente='"+::oED_RFC:Value+"'"
        IF !Empty( ::oED_Vendedor:Value )
           cSQLQuery+= " AND id_vendedor='"+::oED_Vendedor:Value+"' ORDER BY fecha_factura,folio_factura"
        ENDIF
     ELSE
        cSQLQuery:= "SELECT * FROM facturas_historico WHERE "
        IF !Empty( ::oED_Vendedor:Value )
           cSQLQuery+= "id_vendedor='"+::oED_Vendedor:Value+"' ORDER BY fecha_factura,folio_factura"
        ENDIF
     ENDIF
     IF ::oCbxTipoPago:nIndex!=0
        cTipoDePago:= ::oCbxTipoPago:cText
        DO CASE
           CASE cTipoDePago=="Efectivo"
                cTipoDePago:="01"
           CASE cTipoDePago=="Tarjeta de Crédito"
                cTipoDePago:="04"
           CASE cTipoDePago=="Tarjeta de Débito"
                cTipoDePago:="28"
          CASE cTipoDePago=="Solo Tarjetas"
                cTipoDePago:="888"
           OTHER
                cTipoDePago:=""
        ENDCASE
        IF !Empty(cTipoDePago)
           IF cTipoDePago:="888"
              IF At( "rfc_cliente",cSQLQuery)>0 .OR. At( "id_vendedor",cSQLQuery)>0
                 cSQLQuery+= " AND forma_pago='04' AND forma_pago='28'"
              ELSE
                 cSQLQuery+= "forma_pago='"+cTipoDePago+"'"
              ENDIF
           ELSE
              IF At( "rfc_cliente",cSQLQuery)>0 .OR. At( "id_vendedor",cSQLQuery)>0
                 cSQLQuery+= " AND forma_pago='"+cTipoDePago+"'"
              ELSE
                 cSQLQuery+= "forma_pago='"+cTipoDePago+"'"
              ENDIF
           ENDIF
        ENDIF
     ENDIF
     IF ::oRMTipoCFDI:nIndex==1
        cSQLQuery+= " AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"
     ELSEIF ::oRMTipoCFDI:nIndex==2
        cSQLQuery+= " AND tipo_comprobante='I' AND metodo_pago='PUE' AND metodo_pago='PPD' AND NOT (uuid IS NULL OR uuid = '')" +;
                    " ORDER BY fecha_factura,folio_factura"
     ELSEIF ::oRMTipoCFDI:nIndex==3
        cSQLQuery+= " AND tipo_comprobante='I' AND metodo_pago='PUE' AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"
     ELSEIF ::oRMTipoCFDI:nIndex==4
        cSQLQuery+= " AND tipo_comprobante='I' AND metodo_pago='PPD' AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"
     ELSEIF ::oRMTipoCFDI:nIndex==5
        cSQLQuery+= " AND tipo_comprobante='E' AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"
     ELSEIF ::oRMTipoCFDI:nIndex==6
        cSQLQuery+= " AND tipo_comprobante='P' AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"
     ELSEIF ::oRMTipoCFDI:nIndex==7
        cSQLQuery:= "SELECT * FROM facturas_historico "+;
                    "WHERE id_empresa='"   + AppData:cIDCompany + "' AND "+;
                    "fecha_factura>='" + cFechaUno + "' AND " + ;
                    "fecha_factura<='" + cFechaDos + "' AND " + ;
                    "rfc_cliente='XAXX010101000' AND "+ ;
                    "vigente='S' AND estatus='T' AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"
     ELSEIF ::oRMTipoCFDI:nIndex==8
        cSQLQuery:= "SELECT * FROM facturas_historico "+;
                       "WHERE id_empresa='"   + AppData:cIDCompany + "' AND "+;
                       "fecha_factura>='" + cFechaUno + "' AND " + ;
                       "fecha_factura<='" + cFechaDos + "' AND " + ;
                       "vigente='S' AND estatus='T' AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"

        cSQLKilos:= "SELECT folio_factura,nom_item FROM facturas_detalle "+;
                    "WHERE id_empresa='"   + AppData:cIDCompany + "' AND "+;
                    "fecha_factura>='" + cFechaUno + "' AND " + ;
                    "fecha_factura<='" + cFechaDos + "' AND " + ;
                    "unidad_sat='KGM'"
         ::aConsumoKilos:= AppData:oMySqlMain:QueryArray( cSQLKilos )
     ELSEIF ::oRMTipoCFDI:nIndex==9
         cSQLQuery:= "SELECT * FROM facturas_historico WHERE fecha_factura>='" + cFechaUno + "' AND " + ;
                     "fecha_factura<='" + cFechaDos + "' AND " + ;
                     "estatus='X' AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"
     ELSEIF ::oRMTipoCFDI:nIndex==10
         cSQLQuery:= "SELECT * FROM facturas_historico WHERE fecha_factura>='" + cFechaUno + "' AND " + ;
                     "fecha_factura<='" + cFechaDos + "' " + ;
                     "AND NOT (uuid IS NULL OR uuid = '') ORDER BY fecha_factura,folio_factura"
     ENDIF
  ENDIF
  WITH OBJECT ::oSQLFacturas
      :oDataSource:= AppData:oMySqlMain
      :cSelect:= cSQLQuery
      :lOpen:= .T.
  END
  ::oSQLFacturas:GoTop()
  ::lFacsCanceladas:= .T.
  Wait_On("Generando reporte en Excel.. por favor espere, esto puedo tomar unos minutos")
  IF ::oRMTipoCFDI:nIndex==8
     CrearHojaExcelKilos( ::oED_FechaDesde:Value,::oED_FechaHasta:Value, Self )
  ELSE
     IF ::oSQLEmpresas:nif == "MOEC900220Q87" .OR. ;
        ::oSQLEmpresas:nif == "MOEL950228RS9" .OR. ;
        ::oSQLEmpresas:nif == "RRU250415769"
        CrearHojaExcelRubiGML( ::oED_FechaDesde:Value,::oED_FechaHasta:Value, Self )
     ELSE
        CrearHojaExcel( ::oED_FechaDesde:Value,::oED_FechaHasta:Value, Self )
     ENDIF
  ENDIF
  ::Enable()
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelarClick( oSender ) CLASS TFormRepMensual
   ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkResumenClick( oSender ) CLASS TFormRepMensual
  LOCAL oXML,oSheet,nCols,lMesas,nLineas,cEmpresa,aItems,cSQLQuery,aFolios,nTotalTasaCero
  LOCAL cFile,lPrimero,hDatos,nLenArray,cProducto,nn,lTotales,aTotales,cNombreSuc,dFechaActual
  LOCAL dFechaTit,oExcel,nLenPagos,nSubTotal,nIva,nTotal,aFormasPago,nISR,nTarjetas,nTransfer
  LOCAL nPropinas,oSQLVentas,xValue,oSQLPropinas
  LOCAL nSumatoria,nSumaIVA,nSumaTotal,nSumaCero,nSumaVisa,nSumaPropi,nSumaTrans

  Wait_On("generando hoja de excel" )

  cSQLQuery:= "SELECT folio_factura,nom_item FROM facturas_detalle "+;
              "WHERE id_empresa='"   + AppData:cIDCompany + "' AND "+;
              "fecha_factura>='" + DToS(::oED_FechaDesde:Value) + "' AND " + ;
              "fecha_factura<='" + DToS(::oED_FechaHasta:Value) + "' AND " + ;
              "unidad_sat='KGM'"

  ::aConsumoKilos:= AppData:oMySqlMain:QueryArray( cSQLQuery )

  cSQLQuery:= "SELECT * FROM facturas_historico "+;
              "WHERE id_empresa='"   + AppData:cIDCompany + "' AND "+;
              "fecha_factura>='" + DToS(::oED_FechaDesde:Value) + "' AND " + ;
              "fecha_factura<='" + DToS(::oED_FechaHasta:Value) + "' AND " + ;
              "vigente='S' AND estatus='T' ORDER BY fecha_factura,folio_factura"

  WITH OBJECT ::oSQLFacturas
      :Close()
      :oDataSource:= AppData:oMySqlMain
      :cSelect:= cSQLQuery
      :lOpen:= .T.
  END
  ::oSQLFacturas:GoTop()


  cFile:= "\Resumen de Facturas_"+StrTran(DToC(::oED_FechaDesde:Value),"/","_")+"_al_"+StrTran(DToC(::oED_FechaHasta:Value),"/","_")+".xml"

  cFile:= GetFolderPersonal() + cFile

  oXML:= ExcelWriterXML():New(cFile)
  oXML:setOverwriteFile(.t.)
  oXML:showErrorSheet( .T. )

  oSheet:= oXML:addSheet('Resumen de Facturas por Periodo')
  nLineas:= 0

  WITH OBJECT oXML:addStyle( 'totales' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(12)
       :bgColor('#AEAAAA')
  END WITH

  WITH OBJECT oXML:addStyle( 'numberCan' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('numberx')
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
       :bgColor('#FF4500') // ROJO
  END WITH
  WITH OBJECT oXML:addStyle('Heads')
      :alignHorizontal('Center')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#AEAAAA')
  END WITH
  WITH OBJECT oXML:addStyle('Celdas')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('celdasx')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#FF4500') // ROJO
  END WITH

  oSheet:writeString(++nLineas,1,::oSQLEmpresas:nombre_comercial )
  oSheet:writeString(++nLineas,1,"REPORTE DE VENTAS")
  oSheet:writeString(++nLineas,1,"POR FECHA DEL:"+DToC(::oDE_Inicio:Value)+" AL "+DToC(::oDE_Final:Value) )
  oSheet:writeString(++nLineas,1,DToC( Date() ) + " " + Time() )

  oSheet:columnWidth( 1, 80 )

  // oSheet:columnWidth( 2, 80 )  FOLIO
  // oSheet:columnWidth( 3, 90 )  RFC
  // oSheet:columnWidth( 4,200 )  CLIENTE

  oSheet:columnWidth( 5, 80 )
  oSheet:columnWidth( 6, 80 )
  oSheet:columnWidth( 7, 80 )
  oSheet:columnWidth( 8, 80 )

  aItems:= { "FECHA",;/* "FOLIO","RFC","CLIENTE",*/
             "SUBTOTAL", ;
             "IVA",;
             "TOTAL",;
             "TASA CERO", ;
             "TARJETAS",;
             "PROPINAS", ;
             "TRANSFERENCIAS"}
  ++nLineas
  ++nLineas

  FOR nCols:= 1 TO 8
      oSheet:writeString( nLineas, nCols, aItems[nCols], 'Heads' )
  NEXT

  nTotalTasaCero:= 0
  nSubTotal:= 0
  nTarjetas:= 0
  nTransfer:= 0
  nIva     := 0
  nTotal   := 0
  nISR     := 0
  nPropinas:= 0

  nSumatoria:= 0
  nSumaIVA:= 0
  nSumaTotal:= 0
  nSumaCero:= 0
  nSumaVisa:= 0
  nSumaPropi:= 0
  nSumaTrans:= 0

  ::oSQLFacturas:GoTop()
  dFechaActual:= ::oSQLFacturas:fecha_factura

  DO WHILE !::oSQLFacturas:Eof()
     IF ::oSQLFacturas:fecha_factura!= dFechaActual
        ++nLineas
        oSheet:writeString( nLineas, 1, DToC(dFechaActual), 'Celdas' )
        oSheet:writeNumber( nLineas, 2, nSubTotal, 'numberCan' )
        oSheet:writeNumber( nLineas, 3, nIva, 'numberCan' )
        oSheet:writeNumber( nLineas, 4, nTotal, 'numberCan' )
        oSheet:writeNumber( nLineas, 5, nTotalTasaCero, 'numberCan' )
        oSheet:writeNumber( nLineas, 6, nTarjetas, 'numberCan' )
        oSheet:writeNumber( nLineas, 7, nPropinas, 'numberCan' )
        oSheet:writeNumber( nLineas, 8, nTransfer, 'numberCan' )

        nSumatoria+= nSubTotal
        nSumaIVA  += nIva
        nSumaTotal+= nTotal
        nSumaCero += nTotalTasaCero
        nSumaVisa += nTarjetas
        nSumaPropi+= nPropinas
        nSumaTrans+= nTransfer

        nSubTotal:= 0
        nIva     := 0
        nTotal   := 0
        nISR     := 0
        nTotalTasaCero:= 0
        nTarjetas:= 0
        nTransfer:= 0
        nPropinas:= 0
        dFechaActual:= ::oSQLFacturas:fecha_factura
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:forma_pago=="28" .OR. ::oSQLFacturas:forma_pago=="04"
           nTarjetas+=::oSQLFacturas:total
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:forma_pago=="03"
           nTransfer+=::oSQLFacturas:total
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:sumatoria > 0
           nSubTotal:= nSubTotal + ::oSQLFacturas:sumatoria
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:iva > 0
           nIva:= nIva + ::oSQLFacturas:iva
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:total > 0
           nTotal:= nTotal + ::oSQLFacturas:total
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
     ELSE
        IF ::oSQLFacturas:FieldExist("factura_kilos")
           IF ::oSQLFacturas:factura_kilos=="S"
              IF ::oSQLFacturas:total > 0
                 nTotalTasaCero:= nTotalTasaCero + ::oSQLFacturas:total
              ENDIF
           ELSE
              FOR EACH aFolios IN ::aConsumoKilos
                  IF aFolios[1]==::oSQLFacturas:folio_factura
                     IF ::oSQLFacturas:total > 0
                        nTotalTasaCero:= nTotalTasaCero + ::oSQLFacturas:total
                     ENDIF
                  ENDIF
              NEXT
           ENDIF
        ENDIF
     ENDIF
     cSQLQuery:= "SELECT SUM(propina_tarjeta) AS total_propinas FROM mesas_historico WHERE " + ;
                 "fecha_venta='" + DToS(::oSQLFacturas:fecha_factura) + "' AND "+ ;
                 "folio_factura='"+::oSQLFacturas:folio_factura+"'"
     oSQLPropinas:= AppData:oDSOreGTouch:Query( cSQLQuery )
     oSQLPropinas:nCursorLocation:= adUseClient
     oSQLPropinas:nCursorType:= adOpenDynamic
     oSQLPropinas:nLockType:= adLockOptimistic
     oSQLPropinas:Open()
     IF oSQLPropinas:RecCount() > 0
        IF oSQLPropinas:total_propinas!=NIL
           IF oSQLPropinas:total_propinas > 0
              nPropinas:= nPropinas + oSQLPropinas:total_propinas
           ENDIF
        ENDIF
     ENDIF
     ::oSQLFacturas:skip()
  ENDDO
  ++nLineas
  IF valtyp(dFechaActual)!="D"
     RETURN .F.
  ENDIF
  IF ::oSQLFacturas:fecha_factura!= dFechaActual
     nSumatoria+= nSubTotal
     nSumaIVA  += nIva
     nSumaTotal+= nTotal
     nSumaCero += nTotalTasaCero
     nSumaVisa += nTarjetas
     nSumaPropi+= nPropinas
     nSumaTrans+= nTransfer
  ENDIF

  oSheet:writeString( nLineas, 1, DToC(dFechaActual), 'Celdas' )
  oSheet:writeNumber( nLineas, 2, nSubTotal, 'numberCan' )
  oSheet:writeNumber( nLineas, 3, nIva, 'numberCan' )
  oSheet:writeNumber( nLineas, 4, nTotal, 'numberCan' )
  oSheet:writeNumber( nLineas, 5, nTotalTasaCero, 'numberCan' )
  oSheet:writeNumber( nLineas, 6, nTarjetas, 'numberCan' )
  oSheet:writeNumber( nLineas, 7, nPropinas, 'numberCan' )
  oSheet:writeNumber( nLineas, 8, nTransfer, 'numberCan' )

  ++nLineas
  oSheet:writeNumber( nLineas, 2, nSumatoria, 'totales' )
  oSheet:writeNumber( nLineas, 3, nSumaIVA, 'totales' )
  oSheet:writeNumber( nLineas, 4, nSumaTotal, 'totales' )
  oSheet:writeNumber( nLineas, 5, nSumaCero, 'totales' )
  oSheet:writeNumber( nLineas, 6, nSumaVisa, 'totales' )
  oSheet:writeNumber( nLineas, 7, nSumaPropi, 'totales' )
  oSheet:writeNumber( nLineas, 8, nSumaTrans, 'totales' )

  oXML:writeData( cFile )
  TRY
      oExcel:= GetActiveObject( "Excel.Application" )
  CATCH
     TRY
        oExcel:= CreateObject( "Excel.Application" )
     CATCH
        Alert( "ERROR! Excel not available. [" + Ole2TxtError()+ "]" )
        RETURN .F.
     END
  END
  oSQLVentas:= NIL
  Wait_Off()
  oExcel:WorkBooks:Open( cFile )
  oExcel:visible:= .T.
  oExcel:= NIL

RETURN Nil

//------------------------------------------------------------------------------
STATIC FUNCTION CrearHojaExcelRubiGML( dFechaUno, dFechaDos, Self )
  LOCAL oXML,oSheet,nCols,lMesas,nLineas,cEmpresa,aItems,cSQLQuery,nSubDesctos,cTitulo
  LOCAL cFile,lPrimero,hDatos,nLenArray,cProducto,nn,lTotales,aTotales,cNombreSuc,nDesctos
  LOCAL dFechaTit,oExcel,nLenPagos,nSubTotal,nIva,nTotal,aFormasPago,nISR,cTipoComprobante,nSumatoria

  cSQLQuery:= "SELECT id_formaspago,nombre_pago FROM cat_formaspago "
  aFormasPago:= AppData:oMySQLMain:QueryArray(cSQLQuery)

  cFile:= "\Facturas_del_"+StrTran(DToC(dFechaUno),"/","_")+"_al_"+StrTran(DToC(dFechaDos),"/","_")+".xml"

  cFile:= GetFolderPersonal() + cFile

  oXML:= ExcelWriterXML():New(cFile)
  oXML:setOverwriteFile(.t.)
  oXML:showErrorSheet( .T. )

  oSheet:= oXML:addSheet('Facturas por Periodo')
  nLineas:= 0

  WITH OBJECT oXML:addStyle( 'totales' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(12)
       :bgColor('#AEAAAA')
  END WITH
  WITH OBJECT oXML:addStyle( 'numberCan' )
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('numberx')
       :alignHorizontal( "Right" )
       :alignVertical( "Center" )
       :setNumberFormat( "#,##0.00" )
       :setFontName('Consolas')
       :setFontSize(10)
       :bgColor('#FF4500') // ROJO
  END WITH
  WITH OBJECT oXML:addStyle('Heads')
      :alignHorizontal('Center')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#AEAAAA')
  END WITH
  WITH OBJECT oXML:addStyle('Celdas')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
  END WITH
  WITH OBJECT oXML:addStyle('celdasx')
      :alignHorizontal('Left')
      :alignVertical('Center')
      :setFontName('Consolas')
      :setFontSize(10)
      :bgColor('#FF4500') // ROJO
  END WITH
  oSheet:writeString(++nLineas,1,"REPORTE DE VENTAS")
  oSheet:writeString(++nLineas,1,"POR FECHA DEL:"+DToC(dFechaUno)+" AL "+DToC(dFechaDos) )
  oSheet:writeString(++nLineas,1,DToC( Date() ) + " " + Time() )
  oSheet:writeString(++nLineas,1,Application:oMainForm:oLBExEmpresa:cText )

  IF ::oRMTipoCFDI:nIndex==1
     cTitulo:= "REPORTE DE FACTURACION"
  ELSEIF ::oRMTipoCFDI:nIndex==2
     cTitulo:= "REPORTE DE FACTURACION INGRESOS (PUE-PPD)"
  ELSEIF ::oRMTipoCFDI:nIndex==3
     cTitulo:= "REPORTE DE FACTURACION INGRESOS <PUE>"
  ELSEIF ::oRMTipoCFDI:nIndex==4
     cTitulo:= "REPORTE DE FACTURACION INGRESOS <PPD>"
  ELSEIF ::oRMTipoCFDI:nIndex==5
     cTitulo:= "REPORTE DE FACTURACION INGRESOS NOTAS DE CREDITO"
  ELSEIF ::oRMTipoCFDI:nIndex==6
     cTitulo:= "REPORTE DE FACTURACION RECEPCION DE PAGOS"
  ELSEIF ::oRMTipoCFDI:nIndex==7
     cTitulo:= "REPORTE DE FACTURACION VENTAS AL PUBLICO EN GENERAL (XAXX-010101000)"
  ELSEIF ::oRMTipoCFDI:nIndex==8
     cTitulo:= "REPORTE DE FACTURACION VENTAS DE PRODUCTOS KILIEADOS"
  ELSEIF ::oRMTipoCFDI:nIndex==9
     cTitulo:= "REPORTE DE FACTURAS <CANCELADAS>"
  ELSEIF ::oRMTipoCFDI:nIndex==9
     cTitulo:= "REPORTE DE FACTURAS CON <DESCUENTOS> APLICADOS"
  ENDIF
  oSheet:writeString(++nLineas,1,cTitulo )

  IF ::oED_Vendedor:Value!=NIL
     IF !Empty(::oED_Vendedor:Value)
        oSheet:writeString(++nLineas,1,::oED_Vendedor:Value + " " + ::oNE_Vendedor:Value  )
     ENDIF
  ENDIF

  FOR nCols:= 1 TO 43
      oSheet:columnWidth( nCols, 80 )
  NEXT

  oSheet:columnWidth( 1, 150 )
  oSheet:columnWidth( 4, 90 )
  oSheet:columnWidth( 5, 200 )
  oSheet:columnWidth(11, 150 )
  oSheet:columnWidth(12,120 )
  oSheet:columnWidth(13,120 )

  FOR nCols:= 6 TO 10
      oSheet:columnWidth( nCols, 100 )
  NEXT
  FOR nCols:= 14 TO 17
      oSheet:columnWidth( nCols, 90 )
  NEXT
  aItems:= { "TIPO FACTURA",;             // 1
             "FECHA", ;                   // 2
             "FOLIO", ;                   // 3
             "RFC", ;                     // 4
             "CLIENTE", ;                 // 5
             "SUBTOTAL", ;                // 6
             "DESCUENTO", ;               // 7
             "SUBTOTAL CON DESCUENTO", ;  // 8
             "IVA",;                      // 9
             "TOTAL", ;                   // 10
             "FORMA PAGO",;               // 11
             "METODO DE PAGO",;           // 12
             "EMISION",;                  // 13
             "UUID", ;                    // 14
             "FOLIO VENTA",;              // 15
             "FECHA VENTA", ;             // 16
             "TOTAL VENTA"}               // 17
  ++nLineas
  ++nLineas
  FOR nCols:= 1 TO 17
      oSheet:writeString( nLineas, nCols, aItems[nCols], 'Heads' )
  NEXT
  nSumatoria:= 0
  nSubTotal:= 0
  nIva:= 0
  nTotal:= 0
  nISR:= 0
  nDesctos:= 0
  nSubDesctos:= 0
  // 04-tarjeta credito
  // 28-Tarjeta debito
  ::oSQLFacturas:GoTop()
  DO WHILE !::oSQLFacturas:EOF()
     ++nLineas
     cTipoComprobante:= IF(::oSQLFacturas:tipo_comprobante=="I", "I-ngreso", ;
                        IF(::oSQLFacturas:tipo_comprobante=="E", "E-greso", ;
                        IF(::oSQLFacturas:tipo_comprobante=="T", "T-raslado", ;
                        IF(::oSQLFacturas:tipo_comprobante=="N", "T-ómina", ;
                        IF(::oSQLFacturas:tipo_comprobante=="P", "P-Complemento de pago",""))))) ;

     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:tipo_comprobante!=NIL
           oSheet:writeString( nLineas, 1, cTipoComprobante, 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:tipo_comprobante!=NIL
           oSheet:writeString( nLineas, 1, cTipoComprobante, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:fecha_factura!=NIL
           oSheet:writeString( nLineas, 2, DToC(::oSQLFacturas:fecha_factura), 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:fecha_factura!=NIL
           oSheet:writeString( nLineas, 2, DToC(::oSQLFacturas:fecha_factura), 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:folio_factura!=NIL
           oSheet:writeString( nLineas, 3, ::oSQLFacturas:folio_factura, 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:folio_factura!=NIL
           oSheet:writeString( nLineas, 3, ::oSQLFacturas:folio_factura, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:rfc_cliente!=NIL
           oSheet:writeString( nLineas, 4, ::oSQLFacturas:rfc_cliente, 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:rfc_cliente!=NIL
           oSheet:writeString( nLineas, 4, ::oSQLFacturas:rfc_cliente, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:rfc_cliente!=NIL
           oSheet:writeString( nLineas, 5, ::oSQLFacturas:nom_cliente, 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:rfc_cliente!=NIL
           oSheet:writeString( nLineas, 5, ::oSQLFacturas:nom_cliente, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:sumatoria!=NIL
           IF ::oSQLFacturas:sumatoria > 0
              oSheet:writeNumber( nLineas, 6, ::oSQLFacturas:sumatoria, 'numberx' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:sumatoria!=NIL
           IF ::oSQLFacturas:sumatoria > 0
              oSheet:writeNumber( nLineas, 6, ::oSQLFacturas:sumatoria, 'numberCan' )
              nSumatoria:= nSumatoria+ ::oSQLFacturas:sumatoria
           ENDIF
        ENDIF
     ENDIF
     // DESCUENTOS
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:descuentos!=NIL
           IF ::oSQLFacturas:descuentos > 0
              oSheet:writeNumber( nLineas, 7, ::oSQLFacturas:descuentos, 'numberx' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:descuentos!=NIL
           IF ::oSQLFacturas:descuentos > 0
              oSheet:writeNumber( nLineas, 7, ::oSQLFacturas:descuentos, 'numberCan' )
              nDesctos:= nDesctos + ::oSQLFacturas:descuentos
           ENDIF
        ENDIF
     ENDIF
     // SUBTOTAL MENOS DESCUENTOS
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:descuentos!=NIL
           IF ::oSQLFacturas:descuentos > 0
              oSheet:writeNumber( nLineas, 8,::oSQLFacturas:sumatoria- ::oSQLFacturas:descuentos, 'numberx' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:descuentos!=NIL
           IF ::oSQLFacturas:descuentos > 0
              oSheet:writeNumber( nLineas, 8,::oSQLFacturas:sumatoria- ::oSQLFacturas:descuentos, 'numberCan' )
              nSubDesctos:= nSubDesctos + (::oSQLFacturas:sumatoria-::oSQLFacturas:descuentos)
           ELSE
              oSheet:writeNumber( nLineas, 8,::oSQLFacturas:sumatoria, 'numberCan' )
              nSubDesctos+= ::oSQLFacturas:sumatoria
           ENDIF
        ENDIF
     ENDIF
     // IVA
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:iva!=NIL
           IF ::oSQLFacturas:iva > 0
              oSheet:writeNumber( nLineas, 9, ::oSQLFacturas:iva, 'numberx' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:iva!=NIL
           IF ::oSQLFacturas:iva > 0
              oSheet:writeNumber( nLineas, 9, ::oSQLFacturas:iva, 'numberCan' )
              nIva:= nIva + ::oSQLFacturas:iva
           ENDIF
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:total!=NIL
           IF ::oSQLFacturas:total > 0
              oSheet:writeNumber( nLineas,10, ::oSQLFacturas:total, 'numberx' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:total!=NIL
           IF ::oSQLFacturas:total > 0
              nTotal:= nTotal + ::oSQLFacturas:total
              oSheet:writeNumber( nLineas,10, ::oSQLFacturas:total, 'numberCan' )
           ENDIF
        ENDIF
     ENDIF
     nLenArray:= Len(aFormasPago)
     FOR nn:= 1 TO nLenArray
         IF ::oSQLFacturas:forma_pago!=NIL
            IF aFormasPago[nn,1]==::oSQLFacturas:forma_pago
               IF ::oSQLFacturas:estatus=="X"
                  oSheet:writeNumber( nLineas,11, ::oSQLFacturas:forma_pago+" "+HB_AnsiToOem(aFormasPago[nn,2]), 'celdasx' )
               ELSE
                  oSheet:writeNumber( nLineas,11, ::oSQLFacturas:forma_pago+" "+HB_AnsiToOem(aFormasPago[nn,2]), 'Celdas' )
               ENDIF
            ENDIF
         ENDIF
     NEXT nn
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:metodo_pago!=NIL
           oSheet:writeString( nLineas,12, ::oSQLFacturas:metodo_pago, 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:metodo_pago!=NIL
           oSheet:writeString( nLineas,12, ::oSQLFacturas:metodo_pago, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:fecha_timbrado!=NIL
           oSheet:writeString( nLineas,13, ::oSQLFacturas:fecha_timbrado, 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:fecha_timbrado!=NIL
           oSheet:writeString( nLineas,13, ::oSQLFacturas:fecha_timbrado, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:uuid!=NIL
           oSheet:writeString( nLineas,14, ::oSQLFacturas:uuid, 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:uuid!=NIL
           oSheet:writeString( nLineas,14, ::oSQLFacturas:uuid, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:folio_venta!=NIL
           oSheet:writeString( nLineas,15, ::oSQLFacturas:folio_venta, 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:folio_venta!=NIL
           oSheet:writeString( nLineas,15, ::oSQLFacturas:folio_venta, 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:fecha_venta!=NIL
           oSheet:writeString( nLineas,16, DToC(::oSQLFacturas:fecha_venta), 'celdasx' )
        ENDIF
     ELSE
        IF ::oSQLFacturas:fecha_venta!=NIL
           oSheet:writeString( nLineas,16, DToC(::oSQLFacturas:fecha_venta), 'Celdas' )
        ENDIF
     ENDIF
     IF ::oSQLFacturas:estatus=="X"
        IF ::oSQLFacturas:total_venta!=NIL
           IF ::oSQLFacturas:total_venta > 0
              oSheet:writeNumber( nLineas,17, ::oSQLFacturas:total_venta, 'numberx' )
           ENDIF
        ENDIF
     ELSE
        IF ::oSQLFacturas:total_venta!=NIL
           IF ::oSQLFacturas:total_venta > 0
              oSheet:writeNumber( nLineas,17, ::oSQLFacturas:total_venta, 'numberCan' )
           ENDIF
        ENDIF
     ENDIF
     ::oSQLFacturas:skip()
  ENDDO
  ++nLineas
  oSheet:writeString( nLineas, 4, "TOTALES (Solo Facturas Vigentes)", 'Heads' )

  oSheet:writeNumber( nLineas, 6, nSumatoria, 'totales' )
  oSheet:writeNumber( nLineas, 7, nDesctos, 'totales' )
  oSheet:writeNumber( nLineas, 8, nSubDesctos, 'totales' )
  oSheet:writeNumber( nLineas, 9, nIva, 'totales' )
  oSheet:writeNumber( nLineas,10, nTotal, 'totales' )
  aTotales := { 0, 0, 0, 0 }
  oXML:writeData( cFile )
  TRY
      oExcel:= GetActiveObject( "Excel.Application" )
  CATCH
     TRY
        oExcel:= CreateObject( "Excel.Application" )
     CATCH
        Alert( "ERROR! Excel not available. [" + Ole2TxtError()+ "]" )
        RETURN .F.
     END
  END
  Wait_Off()
  LogFile( cFile )
  oExcel:WorkBooks:Open( cFile )
  oExcel:visible:= .T.
  oExcel:= NIL
RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_FechaHastaExit( oSender, oNextCtl ) CLASS TFormRepMensual

  IF oNextCtl==::oBtnCancelar
     RETURN .T.
  ENDIF
  IF oSender:value < ::oED_FechaDesde:Value
     AvisoGrande("La Fecha FINAL no debe de ser MENOR a la Fecha INICIAL")
     RETURN .F.
  ENDIF
  IF Empty(oSender:value)
     AvisoGrande("Es NECESARIO poner una Fecha Final.. aunque sea igual a la Fecha Inicial")
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FechaDesdeExit( oSender, oNextCtl ) CLASS TFormRepMensual

  IF oNextCtl==::oBtnCancelar .OR. oNextCtl==::oTabsFolderPage1
     RETURN .T.
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------