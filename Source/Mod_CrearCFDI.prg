/*
 * Proyecto: FacTronic
 * Fichero: ModPAC.prg
 * Descripción:
 * Autor:
 * Fecha: 11/28/12
 */

#include "Xailer.ch"
#include "hbdyn.ch"

/*-----------------------------------------------------------------------------------------------*/
FUNCTION Create_CFDI_32( oSQLFactura, oSQLDetalle, oSQLEmpresa )
  LOCAL cLugarExpedicion, cError, cSerie, cCuentaPago, aParams
  LOCAL cNameDIR, cDirXML, cDirPDF, cFileXML, cFileTMP, cMES_ANIO, cDirTMP, cFechaFactura
  LOCAL cCalle, cNoExterior, cNoInterior, cColonia, cLocalidad, cMunicipio, cEstado, cPais, cCodigoPostal, cReferencia
  LOCAL cCantidad, cUnidad, cNoIdentificacion, cDescripcion, cValorUnitario, cImporte, cCadenaOriginal
  LOCAL hHandle, hCFDI, hIMPUESTO, hRECEPTOR, hREGIMEN, hEMISOR, hDOM_EMISOR, hCONCEPTO, hDOM_RECEPTOR

  WaitOn( "Generando y Sellando CFDI..")

  cMES_ANIO:= Upper( CMonth(oSQLFactura:FECHA_FACTURA) ) + "_" + ;
              StrZero( YEAR(oSQLFactura:FECHA_FACTURA), 4 )

  cNameDIR:= Application:cDirectory + "EMPRESAS"
  IF !hb_DirExists( cNameDIR )
     MAKEDIR( cNameDIR )
  ENDIF

  cNameDIR:= cNameDIR + "\" + AllTrim( oSQLEmpresa:NIF )
  IF !hb_DirExists( cNameDIR )
     MAKEDIR( cNameDIR )
  ENDIF

  cDirXML:= cNameDIR + "\SAT"
  IF !hb_DirExists( cDirXML )
     MAKEDIR( cDirXML )
  ENDIF

  cDirXML:= cNameDIR + "\SAT\XML"
  IF !hb_DirExists( cDirXML )
     MAKEDIR( cDirXML )
  ENDIF

  cDirXML:= cNameDIR + "\SAT\XML\" + cMES_ANIO
  IF !hb_DirExists( cDirXML )
     MAKEDIR( cDirXML )
  ENDIF

  cDirPDF:= cNameDIR + "\SAT\PDF"
  IF !hb_DirExists( cDirPDF )
     MAKEDIR( cDirPDF )
  ENDIF
  cDirPDF:= cNameDIR + "\SAT\PDF\" + cMES_ANIO
  IF !hb_DirExists( cDirPDF )
     MAKEDIR( cDirPDF )
  ENDIF

  cDirTMP:= cNameDIR + "\SAT\TMP"
  IF !hb_DirExists( cDirTMP )
     MAKEDIR( cDirTMP )
  ENDIF
  cDirTMP:= cNameDIR + "\SAT\TMP\" + cMES_ANIO
  IF !hb_DirExists( cDirTMP )
     MAKEDIR( cDirTMP )
  ENDIF

  cFileTMP:= cDirTMP + "\" + AllTrim(oSQLEmpresa:NIF)    + ;
                             AllTrim(oSQLFactura:SERIE)  + ;
                             AllTrim(oSQLFactura:FOLIO_FACTURA) + ".XML"

  cFechaFactura:= DToC( oSQLFactura:FECHA_FACTURA )
  cFechaFactura:= SubStr(cFechaFactura,7,4)+"-"+ SUBSTr(cFechaFactura,4,2)+"-"+ SubStr(cFechaFactura,1,2) + "T"+ Time()

  cLugarExpedicion:= AllTrim(oSQLEmpresa:MUNICIPIO) + " " + AllTrim(oSQLEmpresa:ESTADO)


  cSerie:= ""
  IF oSQLFactura:SERIE != NIL
     IF !Empty(oSQLFactura:SERIE)
        cSerie:= oSQLFactura:SERIE
     ENDIF
  ENDIF

  cCuentaPago:= ""
  IF oSQLFactura:CUENTA_PAGO != NIL
     IF !Empty(oSQLFactura:CUENTA_PAGO)
        cCuentaPago:= oSQLFactura:CUENTA_PAGO
     ENDIF
  ENDIF

  hHandle:= cfdi_crear()

  MsgStop( "SERIE: "+ cSerie  )
  MsgStop( "FOLIO: "+ AllTrim(oSQLFactura:FOLIO_FACTURA) )
  MsgStop( "FECHA: "+ cFechaFactura )
  MsgStop( "FPAGO: "+ oSQLFactura:FORMA_PAGO )
  MsgStop( "SUBTOTAL: "+ AllTrim(Str(oSQLFactura:SUBTOTAL,14,2)) )
  MsgStop( "TOTAL: "+ AllTrim(Str(oSQLFactura:total,14,2)) )
  MsgStop( "MPAGO: "+ oSQLFactura:METODO_PAGO )
  MsgStop( "EXPEDI: "+ cLugarExpedicion )
  MsgStop( "CUENTA: "+ cCuentaPago)

  hCFDI:= cfdi_comprobante_ex( hHandle, "3.2", ;
                               cSerie, ;
                               AllTrim(oSQLFactura:FOLIO_FACTURA), ;
                               cFechaFactura, ;
                               oSQLFactura:FORMA_PAGO, ;
                               AllTrim(Str(oSQLFactura:SUBTOTAL)), ;
                               "", ;
                               "", ;
                               AllTrim(Str(oSQLFactura:total)),;
                               oSQLFactura:METODO_PAGO, ;
                               "Ingreso", ;
                               cLugarExpedicion, ;
                               cCuentaPago, ;
                               "", ;
                               "", ;
                               "", ;
                               "");

  hEMISOR:= cfdi_emisor(hCFDI, AllTrim(oSQLEmpresa:NIF), AllTrim(oSQLEmpresa:NOMBRE) )

  cCalle     := oSQLEmpresa:CALLE
  cNoExterior:= oSQLEmpresa:NO_EXT
  cNoInterior:= oSQLEmpresa:NO_INT
  cColonia   := oSQLEmpresa:COLONIA
  cLocalidad := oSQLEmpresa:LOCALIDAD
  cMunicipio := oSQLEmpresa:MUNICIPIO
  cEstado    := oSQLEmpresa:ESTADO
  cPais      := oSQLEmpresa:PAIS
  cCodigoPostal:= oSQLEmpresa:CODPOS
  cReferencia:= ""

  hDOM   := cfdi_emisor_domicilio( hEMISOR, cCalle, cNoExterior, cNoInterior, ;
                                   cColonia, cLocalidad, cMunicipio, cEstado, ;
                                   cPais, cCodigoPostal, cReferencia);

  hREGIMEN:= cfdi_emisor_regimen(hEMISOR,oSQLEmpresa:REGIMEN_FISCAL)

  hRECEPTOR:= cfdi_receptor( hCFDI, AllTrim(oSQLFactura:RFC_CLIENTE), AllTrim(oSQLFactura:NOM_CLIENTE) )

  cCalle     := oSQLFactura:DOM_CLIENTE
  cNoExterior:= oSQLFactura:NUM_EXT_CLIENTE
  cNoInterior:= oSQLFactura:NUM_INT_CLIENTE
  cColonia   := oSQLFactura:COL_CLIENTE
  cLocalidad := oSQLFactura:LOC_CLIENTE
  cMunicipio := oSQLFactura:MUN_CLIENTE
  cEstado    := oSQLFactura:EDO_CLIENTE
  cPais      := oSQLFactura:PAIS_CLIENTE
  cCodigoPostal:= oSQLFactura:CODPOS_CLIENTE
  cReferencia:= ""

  cfdi_receptor_domicilio(hRECEPTOR, cCalle, cNoExterior, cNoInterior, ;
                                     cColonia, cLocalidad, cMunicipio, cEstado, cPais, ;
                                     cCodigoPostal, cReferencia)

  oSQLDetalle:GoTop()
  DO WHILE ! oSQLDetalle:EOF()
      cCantidad        := ALLTRIM(STR(oSQLDetalle:CANTIDAD))
      cUnidad          := ALLTRIM(oSQLDetalle:UNIDAD)
      cNoIdentificacion:= ALLTRIM(oSQLDetalle:ID_ITEM)
      cDescripcion     := ALLTRIM(oSQLDetalle:NOM_ITEM)
      cValorUnitario   := ALLTRIM(STR(oSQLDetalle:PRECIO))
      cImporte         := ALLTRIM(STR(oSQLDetalle:SUBTOTAL))

      hCONCEPTO        := cfdi_concepto( hCFDI, cCantidad, cUnidad, cNoIdentificacion, ;
                                         cDescripcion, cValorUnitario, cImporte)
      oSQLDetalle:Skip()
  ENDDO

  hIMPUESTO:= cfdi_impuestos(hCFDI,,oSQLFactura:IVA)

  cfdi_impuestos_traslado( hIMPUESTO, "IVA", AllTrim(Str(oSQLFactura:IVA)), AllTrim(Str(oSQLEmpresa:IVA)) );

  cCadenaOriginal:= cfdi_cadena_original( hCFDI )

  cfdi_xml_guardar(hCFDI, cFileTMP, 0 )

  cfdi_sellar_pkcs8(hCFDI, AllTrim( oSQLEmpresa:FILE_KEY), ;
                           AllTrim( oSQLEmpresa:PASSWORD_CER), ;
                           AllTrim( oSQLEmpresa:FILE_CER), cFileXML, 0)

  cError:= cfdi_error( hCFDI )

  WaitOff()

  IF !Empty( cError )
     MsgStop( cError )
  ENDIF

  RETURN .T.


/*-----------------------------------------------------------------------------------------------*/
FUNCTION SellarFactura()
  LOCAL hFactura, cFechaFactura

  hFactura:= TFacturistaLib:New()

  IF hFactura:nError != 0
     MsgStop( "NO SE PUDO CARGAR LA DLL DE TIMBRADO.." )
     RETURN NIL
  ENDIF

  cFechaFactura:= DToC( oSQLFactura:FECHA_FACTURA )
  cFechaFactura:= SubStr(cFechaFactura,7,4) + "-" + ;
                  SUBSTr(cFechaFactura,4,2) + "-" + ;
                  SubStr(cFechaFactura,1,2) + "T" + oSQLFactura:HORA_FACTURA

  hFactura:cEmisor_Calle    := AllTrim(oSQLEmpresa:CALLE)
  hFactura:cEmisor_NoExt    := AllTrim(oSQLEmpresa:NO_EXT)
  hFactura:cEmisor_NoInt    := AllTrim(oSQLEmpresa:NO_INT)
  hFactura:cEmisor_Colonia  := AllTrim(oSQLEmpresa:COLONIA)
  hFactura:cEmisor_Localidad:= AllTrim(oSQLEmpresa:LOCALIDAD)
  hFactura:cEmisor_Municipio:= AllTrim(oSQLEmpresa:MUNICIPIO)
  hFactura:cEmisor_Estado   := AllTrim(oSQLEmpresa:ESTADO)
  hFactura:cEmisor_Pais     := AllTrim(oSQLEmpresa:PAIS )
  hFactura:cEmisor_CP       := AllTrim(oSQLEmpresa:CODPOS )
  hFactura:cEmisor_Ref      := ""
  hFactura:cEmisor_Regimen  := AllTrim(oSQLEmpresa:REGIMEN_FISCAL)
  hFactura:cEmisor_RFC      := AllTrim(oSQLEmpresa:NIF)
  hFactura:cEmisor_Nombre   := AllTrim(oSQLEmpresa:NOMBRE)
  hFactura:cEmisor_IVA      := AllTrim(Str(oSQLEmpresa:IVA))

  hFactura:cRecep_Calle    :=  AllTrim(oSQLFactura:DOM_CLIENTE)
  hFactura:cRecep_NoExt    :=  AllTrim(oSQLFactura:NUM_EXT_CLIENTE)
  hFactura:cRecep_NoInt    :=  AllTrim(oSQLFactura:NUM_INT_CLIENTE)
  hFactura:cRecep_Colonia  :=  AllTrim(oSQLFactura:COL_CLIENTE)
  hFactura:cRecep_Localidad:=  AllTrim(oSQLFactura:LOC_CLIENTE)
  hFactura:cRecep_Municipio:=  AllTrim(oSQLFactura:MUN_CLIENTE)
  hFactura:cRecep_Estado   :=  AllTrim(oSQLFactura:EDO_CLIENTE)
  hFactura:cRecep_Pais     :=  AllTrim(oSQLFactura:PAIS_CLIENTE)
  hFactura:cRecep_CP       :=  AllTrim(oSQLFactura:CODPOS_CLIENTE)
  hFactura:cRecep_Ref      := ""
  hFactura:cRecep_RFC      := AllTrim(oSQLFactura:RFC_CLIENTE)
  hFactura:cRecep_Nombre   := AllTrim(oSQLFactura:NOM_CLIENTE)

  hFactura:cLugarEmision   := AllTrim(oSQLEmpresa:MUNICIPIO) + " " + ;
                              AllTrim(oSQLEmpresa:ESTADO) + " " + ;
                              AllTrim(oSQLEmpresa:PAIS )
  hFactura:cFechaFactura   := cFechaFactura
  hFactura:cSerieFactura   := AllTrim(oSQLFactura:SERIE)
  hFactura:cFolioFactura   := AllTrim(Str(Val(oSQLFactura:FOLIO_FACTURA)))
  hFactura:cFormaPago      := AllTrim(oSQLFactura:FORMA_PAGO)
  hFactura:cMetodoPago     := AllTrim(oSQLFactura:METODO_PAGO)
  hFactura:cCuentaPago     := AllTrim(oSQLFactura:CUENTA_PAGO)
  hFactura:cTipoComprobante:= "Ingreso"

  hFactura:cTotal_Factura   := AllTrim(Str(oSQLFactura:TOTAL))
  hFactura:cIva_Factura     := AllTrim(Str(oSQLFactura:IVA))
  hFactura:cSubTotal_Factura:= AllTrim(Str(oSQLFactura:SUBTOTAL))

  RETURN NIL