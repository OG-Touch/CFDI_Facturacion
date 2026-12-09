/*
 * Proyecto: FacTronic
 * Fichero: ModPAC.prg
 * Descripción:
 * Autor:
 * Fecha: 11/28/12
 */

#include "Xailer.ch"
#include "pscript.ch"

/*-----------------------------------------------------------------------------------------------*/
FUNCTION Generar_CFDI_32( cFolioFactura )
  LOCAL oCFDI_SAT, oSQLEmpresa, oSQLFactura, oSQLDetalle, nPrecio, nSubTotal
  LOCAL cXMLTmp, cVersion, cFechaFactura, cFormaDePago, cConcepto, cConceptoTmp, cConceptoList, cStrError
  LOCAL nPos1, nPos2, cFileXMLTmp, cFileTMP, cFileXML, cFile_LOG, cErrorLOG, cItemsList
  LOCAL cNameDir, cDirXML, cDirPDF, cDirTMP, cMES_ANIO, lRetorna, cLugarExpedicion, nHandle
  LOCAL nSumatoria, nImporte, nEnteros, nDecimales, nEntero, nDescuento, nIVA, nTotal

  IF FILE( Application:cDirectory + "SAT\Plantillas\SEFacturaOG.xml" )
     cXMLTmp := MemoRead( Application:cDirectory + "SAT\Plantillas\SEFacturaOG.xml" ) // leemos el formato del XML vacío
  ELSE
     MsgStop( "NO SE ENCUENTRA LA PLANTILLA " + HB_EOL()+ Application:cDirectory + ;
              "SAT\Plantillas\SEFacturaOG.xml" )
     RETURN .F.
  ENDIF

  WaitOn( "Generando y Timbrando CFDI con SEFactura..")

  WITH OBJECT oSQLFactura:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END
  WITH OBJECT oSQLDetalle:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END
  WITH OBJECT oSQLEmpresa:= TSQLQuery():New()
       :nCursorType:= adOpenDynamic
       :nLockType  := adLockOptimistic
       :Create()
  END

     WITH OBJECT oSQLEmpresa
          :oDataSource:= AppData:oSQLiteMain
          :cSelect    := "SELECT * FROM empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
          IF :lOpen
             :Close()
          ENDIF
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
                RETURN .F.
             ENDIF
          ENDIF
     END WITH

     WITH OBJECT oSQLFactura
          :oDataSource:= AppData:oSQLiteMain
          :cSelect    := "SELECT * FROM mov_facturas WHERE "+ ;
                         "folio_factura='" + cFolioFactura + "' AND id_empresa='" + AppData:cIDCompany + "'"
          IF :lOpen
             :Close()
          ENDIF
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                MsgStop( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
                RETURN .F.
             ENDIF
          ENDIF
     END WITH
     WITH OBJECT oSQLDetalle
          :oDataSource:= AppData:oSQLiteMain
          :cSelect    := "SELECT * FROM det_facturas WHERE "+ ;
                        "folio_factura='" + cFolioFactura + "' AND id_empresa='" + AppData:cIDCompany + "'" + ;
                        " ORDER BY folio_factura"
          IF :lOpen
             :Close()
          ENDIF
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                MsgStop( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
                RETURN .F.
             ENDIF
          ENDIF
       END WITH

  oSQLFactura:GoTop()
  oSQLDetalle:GoTop()

  IF oSQLFactura:TIPO_FACTURA == "4"
  ELSE
  ENDIF

  cVersion:= "3.2"

  /* datos generales de la factura */

  cXMLTmp := STRTRAN(cXMLTmp,"[EmisorRfc]",    AllTrim( oSQLEmpresa:NIF) )
  cXMLTmp := STRTRAN(cXMLTmp,"[EmisorNombre]", AllTrim( oSQLEmpresa:NOMBRE ) )

  IF !Empty( AllTrim( oSQLEmpresa:CALLE ) )
    cXMLTmp := STRTRAN(cXMLTmp,"[EmisorCalle]",AllTrim( oSQLEmpresa:CALLE ) )
  ENDIF
  IF !Empty( AllTrim( oSQLEmpresa:NO_EXT) )
    cXMLTmp := STRTRAN(cXMLTmp,"[EmisorNoExterior]", AllTrim( oSQLEmpresa:NO_EXT ) )
  ENDIF
  IF !Empty( AllTrim( oSQLEmpresa:NO_INT) )
    cXMLTmp := STRTRAN(cXMLTmp,"[EmisorNoInterior]", AllTrim( oSQLEmpresa:NO_INT) )
  ENDIF
  IF !Empty( AllTrim( oSQLEmpresa:COLONIA) )
    cXMLTmp := STRTRAN(cXMLTmp,"[EmisorColonia]", AllTrim( oSQLEmpresa:COLONIA) )
  ENDIF
  IF !Empty( AllTrim( oSQLEmpresa:LOCALIDAD ) )
     cXMLTmp := STRTRAN(cXMLTmp,"[EmisorLocalidad]", AllTrim( oSQLEmpresa:LOCALIDAD ) )
  ENDIF
  IF !Empty( AllTrim( oSQLEmpresa:MUNICIPIO ) )
    cXMLTmp := STRTRAN(cXMLTmp,"[EmisorMunicipio]", AllTrim(oSQLEmpresa:MUNICIPIO) )
  ENDIF
  IF !Empty( AllTrim( oSQLEmpresa:ESTADO ) )
    cXMLTmp := STRTRAN(cXMLTmp,"[EmisorEstado]", AllTrim(oSQLEmpresa:ESTADO) )
  ENDIF
  IF !Empty( AllTrim(oSQLEmpresa:PAIS) )
    cXMLTmp := STRTRAN(cXMLTmp,"[EmisorPais]", AllTrim(oSQLEmpresa:PAIS) )
  ENDIF
  IF !Empty( oSQLEmpresa:CODPOS )
    cXMLTmp := STRTRAN(cXMLTmp,"[EmisorCodigoPostal]", AllTrim(oSQLEmpresa:CODPOS) )
  ENDIF

/*-----------------------------------------------------------------------------------------------*/

  cFechaFactura:= DToC( oSQLFactura:FECHA_FACTURA )
  cFormaDePago := ""
  cLugarExpedicion:= ""

  IF oSQLFactura:SERIE != NIL
     IF !Empty( AllTrim(oSQLFactura:SERIE) )
        cXMLTmp := STRTRAN(cXMLTmp,"[Serie]", AllTrim( oSQLFactura:SERIE) )  // SERIE DE LA FACTURA
     ENDIF
  ENDIF
  cXMLTmp := STRTRAN(cXMLTmp,"[Folio]", AllTrim( oSQLFactura:FOLIO_FACTURA ) ) // FOLIO INTERNO DE LA FACTURA
  cXMLTmp := STRTRAN(cXMLTmp,"[RegimenFiscal]", AllTrim(oSQLEmpresa:REGIMEN_FISCAL) ) // OJO FALTA
  cXMLTmp := STRTRAN(cXMLTmp,"[TipoComprobante]","ingreso")

  cXMLTmp := STRTRAN(cXMLTmp,"[fecha]",SubStr(cFechaFactura,7,4)+"-"+;
                                       SUBSTR(cFechaFactura,4,2)+"-"+;
                                       SubStr(cFechaFactura,1,2) + "T"+ Time() )

  cXMLTmp := STRTRAN(cXMLTmp,"[FormaDePago]", "PAGO EN UNA SOLA EXHIBICION" )
  cXMLTmp := STRTRAN(cXMLTmp,"[MetodoDePago]", AllTrim( oSQLFactura:METODO_PAGO ) )

  IF Empty( AllTrim( oSQLFactura:CUENTA_PAGO ) )
     cXMLTmp:= STRTRAN(cXMLTmp,"[NumeroCuentaDePago]", "No identificado" )
  ELSE
     cXMLTmp:= STRTRAN(cXMLTmp,"[NumeroCuentaDePago]", AllTrim( oSQLFactura:CUENTA_PAGO ) )
  ENDIF


/*-----------------------------------------------------------------------------------------------*/
/*-----------------------------------------------------------------------------------------------*/

  /* datos del lugar de expedición */
  cXMLTmp := STRTRAN(cXMLTmp,"[ExpedidoCalle]", ALLTRIM(oSQLEmpresa:CALLE) )

  IF !Empty( ALLTRIM(oSQLEmpresa:NO_INT) )
    cXMLTmp := STRTRAN(cXMLTmp,"[ExpedidoNoInterior]",AllTrim(oSQLEmpresa:NO_INT) )
  ENDIF
  IF !Empty( ALLTRIM(oSQLEmpresa:NO_EXT) )
    cXMLTmp := STRTRAN(cXMLTmp,"[ExpedidoNoExterior]",AllTrim( oSQLEmpresa:NO_EXT ) )
  ENDIF
  IF !Empty( ALLTRIM(oSQLEmpresa:COLONIA) )
    cXMLTmp := STRTRAN(cXMLTmp,"[ExpedidoColonia]", ALLTRIM( oSQLEmpresa:COLONIA) )
  ENDIF
  IF !Empty( AllTrim( oSQLEmpresa:CODPOS ) )
    cXMLTmp := STRTRAN(cXMLTmp,"[ExpedidoCodigoPostal]", AllTrim( oSQLEmpresa:CODPOS ) )
  ENDIF
  IF !Empty( ALLTRIM(oSQLEmpresa:ESTADO) )
    cXMLTmp := STRTRAN(cXMLTmp,"[ExpedidoEstado]", ALLTRIM(oSQLEmpresa:ESTADO) )
  ENDIF
  IF !Empty( ALLTRIM(oSQLEmpresa:LOCALIDAD) )
       cXMLTmp := STRTRAN(cXMLTmp,"[ExpedidoLocalidad]", ALLTRIM(oSQLEmpresa:LOCALIDAD) )
  ENDIF
  IF !Empty( ALLTRIM(oSQLEmpresa:MUNICIPIO) )
    cXMLTmp := STRTRAN(cXMLTmp,"[ExpedidoMunicipio]", ALLTRIM(oSQLEmpresa:MUNICIPIO) )
  ENDIF
  IF !Empty( ALLTRIM(oSQLEmpresa:PAIS) )
    cXMLTmp := STRTRAN(cXMLTmp,"[ExpedidoPais]", ALLTRIM(oSQLEmpresa:PAIS) )
  ENDIF

  IF !Empty( ALLTRIM(oSQLEmpresa:MUNICIPIO) )
     cLugarExpedicion:= ALLTRIM(oSQLEmpresa:MUNICIPIO)+ ", "
  ENDIF
  IF !Empty( ALLTRIM(oSQLEmpresa:ESTADO) )
     cLugarExpedicion+= ALLTRIM(oSQLEmpresa:ESTADO) + ", " + AllTrim(oSQLEmpresa:PAIS)
  ENDIF
  cXMLTmp := STRTRAN(cXMLTmp,"[LugarExpedicion]", cLugarExpedicion )

  /* dato obligatorio del receptor */
  cXMLTmp := STRTRAN(cXMLTmp,"[ReceptorRfc]",ALLTRIM( oSQLFactura:RFC_CLIENTE ))
  IF ! EMPTY(AllTrim(oSQLFactura:NOM_CLIENTE))
       cXMLTmp := STRTRAN(cXMLTmp,"[ReceptorNombre]",ALLTRIM(oSQLFactura:NOM_CLIENTE) )
  ENDIF
  IF ! EMPTY(AllTrim(oSQLFactura:DOM_CLIENTE))
       cXMLTmp := STRTRAN(cXMLTmp,"[ReceptorCalle]", ALLTRIM( oSQLFactura:DOM_CLIENTE) )
  ENDIF
  IF oSQLFactura:NUM_EXT_CLIENTE != NIL
     IF ! EMPTY( AllTrim( oSQLFactura:NUM_EXT_CLIENTE) )
        cXMLTmp:= STRTRAN(cXMLTmp,"[ReceptorNoExterior]", ALLTRIM(oSQLFactura:NUM_EXT_CLIENTE) )
     ENDIF
  ENDIF
  IF oSQLFactura:NUM_INT_CLIENTE != NIL
     IF ! EMPTY(AllTrim(oSQLFactura:NUM_INT_CLIENTE))
        cXMLTmp:= STRTRAN(cXMLTmp,"[ReceptorNoInterior]", ALLTRIM(oSQLFactura:NUM_INT_CLIENTE) )
     ENDIF
  ENDIF
     IF ! EMPTY(AllTrim(oSQLFactura:COL_CLIENTE))
        cXMLTmp := STRTRAN(cXMLTmp,"[ReceptorColonia]", ALLTRIM( oSQLFactura:COL_CLIENTE) )
     ENDIF
     IF !Empty(oSQLFactura:CODPOS_CLIENTE)
        cXMLTmp := STRTRAN(cXMLTmp,"[ReceptorCodigoPostal]",oSQLFactura:CODPOS_CLIENTE )
     ENDIF
  IF oSQLFactura:LOC_CLIENTE != NIL
     IF ! EMPTY(AllTrim(oSQLFactura:LOC_CLIENTE))
        cXMLTmp := STRTRAN(cXMLTmp,"[ReceptorLocalidad]", ALLTRIM(oSQLFactura:LOC_CLIENTE) )
     ENDIF
  ENDIF
  IF ! EMPTY(AllTrim(oSQLFactura:MUN_CLIENTE))
     cXMLTmp := STRTRAN(cXMLTmp,"[ReceptorMunicipio]", ALLTRIM(oSQLFactura:MUN_CLIENTE) )
  ENDIF
  IF ! EMPTY(AllTrim(oSQLFactura:EDO_CLIENTE))
     cXMLTmp := STRTRAN(cXMLTmp,"[ReceptorEstado]", ALLTRIM(oSQLFactura:EDO_CLIENTE) )
  ENDIF
  IF ! EMPTY(AllTrim(oSQLFactura:PAIS_CLIENTE))
     cXMLTmp := STRTRAN(cXMLTmp,"[ReceptorPais]",ALLTRIM(oSQLFactura:PAIS_CLIENTE))
  ELSE
     cXMLTmp := STRTRAN(cXMLTmp,"[ReceptorPais]","MEXICO")
  ENDIF

   /* ubicamos la secci¢n de conceptos y creamos una subplantilla en la variable cConcepto */
   cConcepto := SubStr(cXMLTmp, AT("<cfdi:Concepto ",cXMLTmp) )
   cConcepto := SUBSTR(cConcepto,1,AT("</cfdi:Concepto>",cConcepto)+16)
   cConceptoTmp := cConcepto // sobre esta subplantilla trabajaremos
   cConceptoList:=""
   nSumatoria:= 0
   nTotal    := 0
   nDescuento:= 0
   nIVA      := 0

   oSQLDetalle:GoTop()
   DO WHILE ! oSQLDetalle:EOF()
      nPrecio   := oSQLDetalle:PRECIO
      nImporte  := oSQLDetalle:CANTIDAD*oSQLDetalle:PRECIO
      nEnteros  := Int( nImporte )
      nDecimales:= nImporte - nEnteros
      nImporte  := nEnteros + nDecimales
      cConceptoTmp := STRTRAN(cConceptoTmp,"[cantidad]",ALLTRIM(STR(oSQLDetalle:CANTIDAD)))
      IF ! EMPTY(oSQLDetalle:UNIDAD)
         cConceptoTmp := STRTRAN(cConceptoTmp,"[unidad]",ALLTRIM(oSQLDetalle:UNIDAD))
      ENDIF
      IF ! EMPTY(oSQLDetalle:ID_ITEM)
         cConceptoTmp := STRTRAN(cConceptoTmp,"[noidentificacion]",ALLTRIM(oSQLDetalle:ID_ITEM))
      ENDIF
      cConceptoTmp := STRTRAN(cConceptoTmp,"[descripcion]",ALLTRIM(oSQLDetalle:NOM_ITEM))
      cConceptoTmp := STRTRAN(cConceptoTmp,"[valorunitario]", ALLTRIM(STR(nPrecio)))
      cConceptoTmp := STRTRAN(cConceptoTmp,"[importe]", AllTrim(Str(nImporte)) )
      cConceptoList += cConceptoTmp + HB_EOL()
      cConceptoTmp := cConcepto
      nSumatoria+= nImporte
      oSQLDetalle:Skip()
   ENDDO
   /* Sustituimos la plantilla de conceptos por la suma de las lineas creadas anteriormente */

   cXMLTmp := STRTRAN(cXMLTmp,cConcepto,cConceptoList)

  /* obtenemos los datos del traslado de IVA del archivo de cabecera de las facturas */

  cXMLTmp := STRTRAN(cXMLTmp,"[SubTotal]",ALLTRIM(STR(nSumatoria)) )

  cXMLTmp := STRTRAN(cXMLTmp,"[TrasladoImpuesto]","IVA")

  IF oSQLFactura:IVA_PORCIENTO != NIL
     IF oSQLFactura:IVA != NIL
        nIVA:= oSQLFactura:IVA
        cXMLTmp := STRTRAN(cXMLTmp,"[TrasladoTasa]",ALLTRIM(Str(oSQLFactura:IVA_PORCIENTO,14,4)))
        cXMLTmp := STRTRAN(cXMLTmp,"[TrasladoImporte]",AllTrim(Str(nIVA)) )
     ELSE
        cXMLTmp := STRTRAN(cXMLTmp,"[TrasladoTasa]",ALLTRIM(Str(oSQLFactura:IVA_PORCIENTO,14,4)))
        cXMLTmp := STRTRAN(cXMLTmp,"[TrasladoImporte]","0.00")
     ENDIF
  ELSE
     cXMLTmp := STRTRAN(cXMLTmp,"[TrasladoTasa]","0.00" )
     cXMLTmp := STRTRAN(cXMLTmp,"[TrasladoImporte]","0.00")
  ENDIF

  IF oSQLFactura:DESCUENTOS != NIL
     IF oSQLFactura:DESCUENTOS > 0
        nDescuento:= oSQLFactura:DESCUENTOS
        // nEntero   := Int( nDescuento )
        // nDecimales:= nDescuento - nEntero
        // nDescuento:= nEntero + nDecimales
     ENDIF
     cXMLTmp := STRTRAN(cXMLTmp,"[Descuento]",ALLTRIM(STR(nDescuento)))
  ENDIF

  nTotal:= ( nSumatoria - nDescuento ) + nIVA
  // nEnteros:= Int(nTotal)
  // nDecimales:= nEnteros - nTotal
  // nTotal    := nEnteros + nDecimales

  cXMLTmp := STRTRAN(cXMLTmp,"[Total]",ALLTRIM(STR(nTotal)))

   /* eliminamos los valores opcionales que pudieran no haber sido reemplazados */
   cXMLTmp := STRTRAN(cXMLTmp,'serie="[Serie]"')
   cXMLTmp := STRTRAN(cXMLTmp,'folio="[Folio]"')
   cXMLTmp := STRTRAN(cXMLTmp,'condicionesDePago="[CondicionesDePago]"')
   cXMLTmp := STRTRAN(cXMLTmp,'descuento="[Descuento]"')
   cXMLTmp := STRTRAN(cXMLTmp,'motivoDescuento="[MotivoDescuento]"')
   cXMLTmp := STRTRAN(cXMLTmp,'TipoCambio="[TipoCambio]"')
   cXMLTmp := STRTRAN(cXMLTmp,'Moneda="[moneda]"')
   cXMLTmp := STRTRAN(cXMLTmp,'metodoDePago="[MetodoDePago]"')

   /* datos opcionales del recepto */
   cXMLTmp:= STRTRAN(cXMLTmp,'noExterior="[ReceptorNoExterior]"' )
   cXMLTmp:= STRTRAN(cXMLTmp,'noInterior="[ReceptorNoInterior]"' )
   cXMLTmp := STRTRAN(cXMLTmp,'colonia="[ReceptorColonia]"' )
   cXMLTmp := STRTRAN(cXMLTmp,'codigoPostal="[ReceptorCodigoPostal]"' )
   cXMLTmp := STRTRAN(cXMLTmp,'localidad="[ReceptorLocalidad]"' )
   cXMLTmp := STRTRAN(cXMLTmp,'referencia="[ReceptorReferencia]"')

   /* datos opcionales del emisor */
   cXMLTmp := STRTRAN(cXMLTmp,'noExterior="[EmisorNoExterior]"')
   cXMLTmp := STRTRAN(cXMLTmp,'noInterior="[EmisorNoInterior]"')
   cXMLTmp := STRTRAN(cXMLTmp,'colonia="[EmisorColonia]"')
   cXMLTmp := STRTRAN(cXMLTmp,'localidad="[EmisorLocalidad]"')
   cXMLTmp := STRTRAN(cXMLTmp,'referencia="[EmisorReferencia]"')

   /* datos opcionales de Expedido en....*/
   cXMLTmp := STRTRAN(cXMLTmp,'calle="[ExpedidoCalle]"')
   cXMLTmp := STRTRAN(cXMLTmp,'noExterior="[ExpedidoNoExterior]"')
   cXMLTmp := STRTRAN(cXMLTmp,'noInterior="[ExpedidoNoInterior]"')
   cXMLTmp := STRTRAN(cXMLTmp,'colonia="[ExpedidoColonia]"')
   cXMLTmp := STRTRAN(cXMLTmp,'localidad="[ExpedidoLocalidad]"')
   cXMLTmp := STRTRAN(cXMLTmp,'referencia="[ExpedidoReferencia]"')
   cXMLTmp := STRTRAN(cXMLTmp,'municipio="[ExpedidoMunicipio]"')
   cXMLTmp := STRTRAN(cXMLTmp,'estado="[ExpedidoEstado]"')
   cXMLTmp := STRTRAN(cXMLTmp,'pais="[ExpedidoPais]"')
   cXMLTmp := STRTRAN(cXMLTmp,'codigoPostal="[ExpedidoCodigoPostal]"')
   cXMLTmp := STRTRAN(cXMLTmp,"<ExpedidoEn  />") // si el nodo Expedido se queda vac¡o lo eliminamos

   /* datos opcionales para Receptor */
   cXMLTmp := STRTRAN(cXMLTmp,'nombre="[ReceptorNombre]"')
   cXMLTmp := STRTRAN(cXMLTmp,'calle="[ReceptorCalle]"')
   cXMLTmp := STRTRAN(cXMLTmp,'noExterior="[ReceptorNoExterior]"')
   cXMLTmp := STRTRAN(cXMLTmp,'noInterior="[ReceptorNoInterior]"')
   cXMLTmp := STRTRAN(cXMLTmp,'colonia="[ReceptorColonia]"')
   cXMLTmp := STRTRAN(cXMLTmp,'localidad="[ReceptorLocalidad]"')
   cXMLTmp := STRTRAN(cXMLTmp,'referencia="[ReceptorReferencia]"')
   cXMLTmp := STRTRAN(cXMLTmp,'municipio="[ReceptorMunicipio]"')
   cXMLTmp := STRTRAN(cXMLTmp,'estado="[ReceptorEstado]"')
   cXMLTmp := STRTRAN(cXMLTmp,'codigoPostal="[ReceptorCodigoPostal]"')

   /* datos opcionales de la secci¢n concepto */
   cXMLTmp := STRTRAN(cXMLTmp,'noIdentificacion="[noidentificacion]"')

   /* datos opcionales de impuestos, ojo con el espacio al principio del texto tiene que ir forzosamente*/
   cXMLTmp := STRTRAN(cXMLTmp,' totalImpuestosTrasladados="[totalimpuestostrasladados]"')

  /* Quitamos ampersan */
  cXMLTmp := STRTRAN(cXMLTmp,'&',"&amp;")
  // cXMLTmp := STRTRAN(cXMLTmp,'Ñ',"&Ntilde;")
  // cXMLTmp := STRTRAN(cXMLTmp,'ñ',"&ntilde;")

  cStrError:= ""
  cMES_ANIO:= Upper( CMonth(oSQLFactura:FECHA_FACTURA) ) + "_" + ;
              StrZero( YEAR(oSQLFactura:FECHA_FACTURA), 4 )  // Ejemplo NOVIEMBRE_2012

  IF "[" $ cXMLTmp .OR. "]" $ cXMLTmp

     nPos1:= At( "[", cXMLTmp )
     IF nPos1 > 0
        cStrError:= SubStr( cXMLTmp, 1, nPos1 )
     ENDIF

     nPos2:= At( "]", cXMLTmp )
     IF nPos2 > 0
        IF nPos1 > nPos2
          cStrError:= SubStr( cXMLTmp, 1, nPos1 )
        ELSE
          cStrError:= SubStr( cXMLTmp, 1, nPos2 )
        ENDIF
     ENDIF

     cNameDir:= Application:cDirectory + "EMPRESAS"
     IF !hb_DirExists( cNameDir )
        MAKEDIR( cNameDir )
     ENDIF

     cNameDir:= cNameDir + "\" + AllTrim( oSQLEmpresa:NIF)
     IF !hb_DirExists( cNameDir )
        MAKEDIR( cNameDir )
     ENDIF

     cDirXML:= cNameDir + "\SAT"
     IF !hb_DirExists( cDirXML )
        MAKEDIR( cDirXML )
     ENDIF

     cDirXML:= cNameDir + "\SAT\XML"
     IF !hb_DirExists( cDirXML )
        MAKEDIR( cDirXML )
     ENDIF

     cDirXML:= cNameDir + "\SAT\XML\" + cMES_ANIO
     IF !hb_DirExists( cDirXML )
        MAKEDIR( cDirXML )
     ENDIF

     cDirPDF:= cNameDir + "\SAT\PDF"
     IF !hb_DirExists( cDirPDF )
        MAKEDIR( cDirPDF )
     ENDIF
     cDirPDF:= cNameDir + "\SAT\PDF\" + cMES_ANIO
     IF !hb_DirExists( cDirPDF )
        MAKEDIR( cDirPDF )
     ENDIF

     cDirTMP:= cNameDir + "\SAT\TMP"
     IF !hb_DirExists( cDirTMP )
        MAKEDIR( cDirTMP )
     ENDIF
     cDirTMP:= cNameDir + "\SAT\TMP\" + cMES_ANIO
     IF !hb_DirExists( cDirTMP )
        MAKEDIR( cDirTMP )
     ENDIF

     cFileXMLTmp:= cDirTMP+ "\" + AllTrim(oSQLEmpresa:NIF)   + ;
                                  AllTrim(oSQLEmpresa:SERIE_FACTURA)         + ;
                                  AllTrim(oSQLFactura:FOLIO_FACTURA) + ".TMP"

     nHandle := FCreate( cFileXMLTmp )
     IF FError() <> 0
        MsgAlert( "ERROR AL CREAR EL ARCHIVO EN DISCO" )
     ENDIF

     FWrite( nHandle, cStrError, Len(cStrError) )
     FClose( nHandle )

     WAITOFF()

     MsgAlert( cStrError )

     RETURN .F.

 ELSE
     cNameDir:= Application:cDirectory + "EMPRESAS"
     IF !hb_DirExists( cNameDir )
        MAKEDIR( cNameDir )
     ENDIF

     cNameDir:= cNameDir + "\" + AllTrim( oSQLEmpresa:NIF )
     IF !hb_DirExists( cNameDir )
        MAKEDIR( cNameDir )
     ENDIF

     cDirXML:= cNameDir + "\SAT"
     IF !hb_DirExists( cDirXML )
        MAKEDIR( cDirXML )
     ENDIF

     cDirXML:= cNameDir + "\SAT\XML"
     IF !hb_DirExists( cDirXML )
        MAKEDIR( cDirXML )
     ENDIF

     cDirXML:= cNameDir + "\SAT\XML\" + cMES_ANIO
     IF !hb_DirExists( cDirXML )
        MAKEDIR( cDirXML )
     ENDIF

     cDirPDF:= cNameDir + "\SAT\PDF"
     IF !hb_DirExists( cDirPDF )
        MAKEDIR( cDirPDF )
     ENDIF
     cDirPDF:= cNameDir + "\SAT\PDF\" + cMES_ANIO
     IF !hb_DirExists( cDirPDF )
        MAKEDIR( cDirPDF )
     ENDIF

     cDirTMP:= cNameDir + "\SAT\TMP"
     IF !hb_DirExists( cDirTMP )
        MAKEDIR( cDirTMP )
     ENDIF
     cDirTMP:= cNameDir + "\SAT\TMP\" + cMES_ANIO
     IF !hb_DirExists( cDirTMP )
        MAKEDIR( cDirTMP )
     ENDIF

     cFileXML:= cDirXML + "\" + AllTrim(oSQLEmpresa:NIF)    + ;
                                AllTrim(oSQLFactura:SERIE)  + ;
                                AllTrim(oSQLFactura:FOLIO_FACTURA) + ".XML"

     cFileTMP:= cDirTMP + "\" + AllTrim(oSQLEmpresa:NIF)    + ;
                                AllTrim(oSQLFactura:SERIE)  + ;
                                AllTrim(oSQLFactura:FOLIO_FACTURA) + ".TMP"

     nHandle := FCreate( cFileTMP )
     IF FError() <> 0
        WAITOFF()
        MsgAlert( "ERROR AL CREAR EL ARCHIVO EN DISCO" )
     ENDIF

     FWrite( nHandle, cXMLTmp, Len(cXMLTmp) )
     FClose( nHandle )

     IF !Empty( AllTrim(oSQLEmpresa:SIA_DBF) )
           oCFDI_SAT:= TCfdi():New( cFileTMP, cFileXML,;
                              AllTrim( oSQLEmpresa:FILE_CER),;
                              AllTrim( oSQLEmpresa:FILE_KEY),;
                              AllTrim( oSQLEmpresa:PASSWORD_CER),;
                              "OEMG680314RR7",;
                              AllTrim( oSQLEmpresa:LICENCIA_CIBERSAT), 256 ) // 49
     ELSE
           oCFDI_SAT:= TCfdi():New( cFileTMP, cFileXML,;
                              AllTrim( oSQLEmpresa:FILE_CER),;
                              AllTrim( oSQLEmpresa:FILE_KEY),;
                              AllTrim( oSQLEmpresa:PASSWORD_CER),;
                              "OEMG680314RR7",;
                              AllTrim( oSQLEmpresa:LICENCIA_CIBERSAT), 64 ) // 49
     ENDIF
     IF oCFDI_SAT:nError == 0
        WAITOFF()

        MsgStop( "FIRMADO Y SELLADO CON EXITO !!!" )

        oSQLFactura:Edit()
        oSQLFactura:cadena_original:= oCFDI_SAT:cCadenaOriginalImprimible
        oSQLFactura:cadena_timbre  := oCFDI_SAT:cCadenaTimbre
        oSQLFactura:sello_cfdi     := oCFDI_SAT:cSello
        oSQLFactura:sello_timbre   := oCFDI_SAT:cSelloSAT
        oSQLFactura:certificado_cfdi:= oCFDI_SAT:cCertNumber
        oSQLFactura:certificado_sat:= oCFDI_SAT:cCertSAT
        oSQLFactura:fecha_timbrado := oCFDI_SAT:cFechaTimbre
        oSQLFactura:uuid           := oCFDI_SAT:uuid
        oSQLFactura:estatus        := "T"
        oSQLFactura:UpDate()
        oSQLFactura:Refresh()
        lRetorna:= .T.
     ELSE
        WAITOFF()

        FErase( cFileXML )
        lRetorna:= .F.

        cFile_LOG:= cDirTMP + "\LOG_CFDI.LOG"
        cErrorLOG:= oCFDI_SAT:cLog

        MemoWrit( cFile_LOG, cErrorLOG )
        // ReadLine( cErrorLOG,,"CIBERSAT_ERROR_XML" )
        MsgStop( "NO SE PUDO TIMBRAR" )

     ENDIF
  ENDIF

  RETURN lRetorna

/*-----------------------------------------------------------------------------------------------*/
FUNCTION Generar_PDF_32( cFolioFactura, nDevice )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL nLinea, cDIrPDF, cMES_ANIO, cFilePDF, nWidth, cDomicilio, cFechaFactura, cMetodoDePago
  LOCAL cFileQR, cDirQR, cNameDir, cDirXML, oSQLDetalle, oSQLFactura, oSQLEmpresa

     WITH OBJECT oSQLEmpresa:= TSQLQuery():New()
          :nCursorType:= adOpenDynamic
          :nLockType  := adLockOptimistic
          :Create()
     END WITH
     WITH OBJECT oSQLEmpresa
          :oDataSource:= AppData:oSQLiteMain
          :cSelect    := "SELECT * FROM empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
          IF :lOpen
             :Close()
          ENDIF
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
                RETURN .F.
             ENDIF
          ENDIF
     END WITH

     WITH OBJECT oSQLFactura:= TSQLQuery():New()
          :nCursorType:= adOpenDynamic
          :nLockType  := adLockOptimistic
          :Create()
     END WITH
     WITH OBJECT oSQLFactura
          :oDataSource:= AppData:oSQLiteMain
          :cSelect    := "SELECT * FROM mov_facturas WHERE "+ ;
                         "folio_factura='" + cFolioFactura + "' AND id_empresa='" + AppData:cIDCompany + "'"
          IF :lOpen
             :Close()
          ENDIF
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                MsgStop( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
                RETURN .F.
             ENDIF
          ENDIF
     END WITH


     WITH OBJECT oSQLDetalle:= TSQLQuery():New()
          :nCursorType:= adOpenDynamic
          :nLockType  := adLockOptimistic
          :Create()
     END
     WITH OBJECT oSQLDetalle
          :oDataSource:= AppData:oSQLiteMain
          :cSelect    := "SELECT * FROM det_facturas WHERE "+ ;
                        "folio_factura='" + cFolioFactura + "' AND id_empresa='" + AppData:cIDCompany + "'" + ;
                        " ORDER BY folio_factura"
          IF :lOpen
             :Close()
          ENDIF
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                MsgStop( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
                RETURN .F.
             ENDIF
          ENDIF
       END WITH

  oSQLEmpresa:GoTop()
  oSQLFactura:GoTop()
  oSQLDetalle:GoTop()

  cMES_ANIO:= Upper( CMonth(oSQLFactura:FECHA_FACTURA) ) + "_" + ;
              StrZero( YEAR(oSQLFactura:FECHA_FACTURA), 4 )

     cNameDir:= Application:cDirectory + "EMPRESAS"
     cNameDir:= cNameDir + "\" + AllTrim( oSQLEmpresa:NIF )
     cDirXML:= cNameDir + "\SAT"
     cDirXML:= cNameDir + "\SAT\XML"
     cDirXML:= cNameDir + "\SAT\XML\" + cMES_ANIO
     cDIrPDF:= cNameDir + "\SAT\PDF"
     cDIrPDF:= cNameDir + "\SAT\PDF\" + cMES_ANIO

  cFilePDF:= cDIrPDF + "\" + AllTrim(oSQLEmpresa:NIF)    + ;
                             AllTrim(oSQLFactura:SERIE)  + ;
                             AllTrim(oSQLFactura:FOLIO_FACTURA) + ".PDF"

  cFileQR:= cDirXML + "\" + AllTrim(oSQLEmpresa:NIF) + ;
                            AllTrim(oSQLFactura:SERIE) +  ;
                            AllTrim(oSQLFactura:FOLIO_FACTURA) + ".XML.BMP"

  PSInit()
  // IF nDevice == 1
     PSSetFileName( cFilePDF  )
     PSSetDevice( DEV_PDFFILE )
  // ELSE
  //   PSSetDevice( DEV_PREVIEW )
  // ENDIF
  PSBeginDoc( 0, "FACTURA ELECTRONICA NO.: " + oSQLFactura:FOLIO_FACTURA,,,DMPAPER_LETTER )
  PsSetUnit(APS_MILL)

  //IF File( AllTrim(oSQLEmpresa:PATH_LOGO) )
     PSBitmap(3, 2, 28, 64, AllTrim(oSQLEmpresa:PATH_LOGO), , .T.)
  //ELSE
  //   PSBitmap(3, 2, 28, 64, Application:cDirectory + "Bitmaps\logo.jpg", , .T.)
  //ENDIF
                     // 64,67,191
  PSFrame( 36,7.9, 61,149.2, 0.7, RGB(200,200,200), APS_NONE ) // CUADRO DEL CLIENTE
  PSFrame( 12,150, 61,207.2, 0.7, RGB(200,200,200), APS_NONE ) // CUADRO DE LA FACTURA

  PSFrame( 62, 8, 67, 207, 0, , RGB(64,67,191) ) // CUADRO DEL TITULO
  PSFrame( 56.8, 8, 60.8, 149, 0,,RGB(200,200,200) ) // LUGAR DE EXPEDICION

  @ 12, 65 TEXTOUT AllTrim(oSQLEmpresa:NOMBRE) JUSTIFY APS_LEFT POINT 9

  @ 15.3, 65 TEXTOUT "R.F.C.:"+AllTrim(oSQLEmpresa:NIF) POINT 8

  @ 18.3, 65 TEXTOUT AllTrim(oSQLEmpresa:CALLE)  POINT 8
  @ 21.3, 65 TEXTOUT AllTrim(oSQLEmpresa:NO_EXT) + " " + AllTrim(oSQLEmpresa:NO_INT)  POINT 8

  @ 24.3, 65 TEXTOUT ALLTRIM(oSQLEmpresa:COLONIA) + " C.P.: " + ;
                     AllTrim(oSQLEmpresa:CODPOS) POINT 8

  IF !Empty( AllTrim(oSQLEmpresa:LOCALIDAD) )
     @ 27.3, 65 TEXTOUT AllTrim(oSQLEmpresa:LOCALIDAD) + " " + ;
                        AllTrim(oSQLEmpresa:MUNICIPIO) + " " + ;
                        AllTrim(oSQLEmpresa:ESTADO)    + " " + ;
                        AllTrim(oSQLEmpresa:PAIS) POINT 8
  ELSE
     @ 27.3, 65 TEXTOUT AllTrim(oSQLEmpresa:MUNICIPIO) + " " + ;
                        AllTrim(oSQLEmpresa:ESTADO)    + " " + ;
                        AllTrim(oSQLEmpresa:PAIS) POINT 8
  ENDIF
  @ 30.3, 10 TEXTOUT AllTrim(oSQLEmpresa:REGIMEN_FISCAL) POINT 8


  PSFrame( 36, 8, 40, 50, 0,,RGB(64,67,191) )   // CLIENTE
  PSFrame( 36,50.5, 40,149, 0,,RGB(200,200,200) ) // RFC
  @ 36.5, 10 TextOut "CLIENTE (RECEPTOR)" JUSTIFY APS_LEFT POINT 8 COLOR APS_WHITE STYLE APS_BOLD
  @ 36.5, 52 TextOut "R.F.C." JUSTIFY APS_LEFT FONT APS_ARIAL POINT 8

  @ 36.5,120 TextOut "FACTURA: " + AllTrim(oSQLFactura:FOLIO_FACTURA) JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD

  PSFrame( 12, 150, 16, 207, 0,, RGB(64,67,191) )  //
  @ 12.7, 160 TextOut "CERTIFICACION DEL PAC" JUSTIFY APS_LEFT POINT 7 COLOR APS_WHITE STYLE APS_BOLD

  @ 17, 151 TextOut "FECHA Y HORA"  JUSTIFY APS_LEFT POINT 5

  @ 16.5, 165 TextOut AllTrim(oSQLFactura:fecha_timbrado)  JUSTIFY APS_LEFT POINT 8

  PSFrame( 20, 150, 24, 207, 0, , RGB(200,200,200) )
  @ 20.5, 165 TextOut "FOLIO FISCAL DIGITAL" JUSTIFY APS_LEFT POINT 7 STYLE APS_BOLD

  @ 24.5, 151 TextOut AllTrim(oSQLFactura:UUID)   JUSTIFY APS_LEFT POINT 7 STYLE APS_BOLD

  PSFrame( 28, 150,32, 207, 0, , RGB(200,200,200) )
  @ 28.5, 160 TextOut "No. CERTIFICADO DIGITAL" JUSTIFY APS_LEFT POINT 7 STYLE APS_BOLD

  @ 32.5, 160 TextOut AllTrim(oSQLFactura:certificado_cfdi) JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD

  PSFrame( 36, 150, 40, 207, 0, , RGB(200,200,200) )
  @ 36.5, 160 TextOut "SERIE CERTIFICADO SAT" JUSTIFY APS_LEFT POINT 7 STYLE APS_BOLD
  @ 40.5, 160 TextOut AllTrim(oSQLFactura:certificado_sat) JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD

  PSFrame( 44, 150, 48, 207, 0, , RGB(64,67,191) )  //
  @ 44.5, 163 TextOut "FORMAS Y TIPO DE PAGO"  JUSTIFY APS_LEFT POINT 7 COLOR APS_WHITE STYLE APS_BOLD

  @ 48.8, 151 TextOut "EMISION"                JUSTIFY APS_LEFT POINT 5
  @ 51.8, 151 TextOut "TIPO DE COMPROBANTE"    JUSTIFY APS_LEFT POINT 5
  @ 54.8, 151 TextOut "FORMA DE PAGO"          JUSTIFY APS_LEFT POINT 5
  @ 57.8, 151 TextOut "NO. CUENTA DE PAGO" JUSTIFY APS_LEFT POINT 5

  cFechaFactura:= SUBSTR( DToC(oSQLFactura:FECHA_FACTURA),7,4) +"-" + ;
                  SUBSTR( DToC(oSQLFactura:FECHA_FACTURA),4,2) + "-"+ ;
                  SubStr( DToC(oSQLFactura:FECHA_FACTURA),1,2) + "T" + oSQLFactura:HORA_FACTURA

  @ 48.5, 173 TextOut cFechaFactura JUSTIFY APS_LEFT POINT 7 STYLE APS_BOLD
  @ 51.5, 173 TextOut "INGRESO"     JUSTIFY APS_LEFT POINT 7 STYLE APS_BOLD
  @ 54.5, 173 TextOut oSQLFactura:METODO_PAGO JUSTIFY APS_LEFT POINT 7 STYLE APS_BOLD

  @ 57.5, 173 TextOut IF( !Empty(AllTrim(oSQLFactura:CUENTA_PAGO)),;
                           AllTrim(oSQLFactura:CUENTA_PAGO), "NO APLICA" ) JUSTIFY APS_LEFT POINT 7 STYLE APS_BOLD

  @ 36.1, 67 TextOut AllTrim(oSQLFactura:RFC_CLIENTE) JUSTIFY APS_LEFT FONT APS_ARIAL POINT 10 STYLE APS_BOLD

  @ 40.5, 10 TO 48.5, 140 TEXTBOX AllTrim( oSQLFactura:NOM_CLIENTE)  JUSTIFY APS_LEFT SIZE 7 THICKNESS 0

  cDomicilio:=  AllTrim( oSQLFactura:DOM_CLIENTE)
  IF !Empty( AllTrim(oSQLFactura:NUM_INT_CLIENTE) )
     cDomicilio+= " No. INT: "+ AllTrim(oSQLFactura:NUM_INT_CLIENTE) + " "
  ENDIF
  IF oSQLFactura:NUM_EXT_CLIENTE != NIL
     IF !Empty( AllTrim(oSQLFactura:NUM_EXT_CLIENTE) )
        cDomicilio+= "No EXT: " + AllTrim(oSQLFactura:NUM_EXT_CLIENTE) + " "
     ENDIF
  ENDIF
  @ 45, 10 TEXTOUT cDomicilio JUSTIFY APS_LEFT SIZE 7

  cDomicilio:=""
  IF oSQLFactura:COL_CLIENTE != NIL
     IF !Empty( AllTrim(oSQLFactura:COL_CLIENTE) )
        IF oSQLFactura:CODPOS_CLIENTE != NIL
           IF !Empty(oSQLFactura:CODPOS_CLIENTE)
              cDomicilio:= AllTrim(oSQLFactura:COL_CLIENTE) + " C.P. " + oSQLFactura:CODPOS_CLIENTE + " "
           ENDIF
        ELSE
           cDomicilio:= AllTrim(oSQLFactura:COL_CLIENTE) + " "
        ENDIF
     ENDIF
  ENDIF
  IF oSQLFactura:LOC_CLIENTE != NIL
     IF !Empty( AllTrim(oSQLFactura:LOC_CLIENTE) )
        cDomicilio+= AllTrim(oSQLFactura:LOC_CLIENTE) + " "
     ENDIF
  ENDIF
  IF !Empty( AllTrim(oSQLFactura:MUN_CLIENTE) )
     cDomicilio+= AllTrim(oSQLFactura:MUN_CLIENTE) + " "
  ENDIF
  @ 48, 10 TEXTOUT cDomicilio JUSTIFY APS_LEFT SIZE 7

  cDomicilio:=""
  IF !Empty( AllTrim(oSQLFactura:EDO_CLIENTE) )
     cDomicilio+= AllTrim(oSQLFactura:EDO_CLIENTE) + ", "
  ENDIF
  IF !Empty( AllTrim(oSQLFactura:PAIS_CLIENTE) )
     cDomicilio+= AllTrim(oSQLFactura:PAIS_CLIENTE)
  ENDIF
  @ 51, 10 TEXTOUT cDomicilio JUSTIFY APS_LEFT SIZE 7

  @ 57.4, 10 TextOut "LUGAR DE EXPEDICION: " JUSTIFY APS_LEFT POINT 8

  @ 57.4, 45 TextOut AllTrim(oSQLEmpresa:MUN_EXPEDICION) + ". " + AllTrim(oSQLEmpresa:EDO_EXPEDICION) JUSTIFY APS_LEFT POINT 8

  @ 57.4, 95 TextOut "PAGO EN UNA SOLA EXHIBICION" JUSTIFY APS_LEFT POINT 8

  @ 63, 10 TEXTOUT "CLAVE"     JUSTIFY APS_LEFT POINT 7 COLOR APS_WHITE STYLE APS_BOLD
  @ 63, 25 TEXTOUT "UNIDAD"    JUSTIFY APS_LEFT POINT 7 COLOR APS_WHITE
  @ 63, 40 TEXTOUT "DESCRIPCION DEL CONCEPTO" JUSTIFY APS_LEFT POINT 7 COLOR APS_WHITE STYLE APS_BOLD
  @ 63,145 TEXTOUT "CANTIDAD"  JUSTIFY APS_LEFT POINT 7 COLOR APS_WHITE STYLE APS_BOLD
  @ 63,162 TEXTOUT "PRECIO"    JUSTIFY APS_LEFT POINT 7 COLOR APS_WHITE STYLE APS_BOLD
  @ 63,178 TEXTOUT "DESC"      JUSTIFY APS_LEFT POINT 7 COLOR APS_WHITE STYLE APS_BOLD
  @ 63,193 TEXTOUT "IMPORTE"   JUSTIFY APS_LEFT POINT 7 COLOR APS_WHITE STYLE APS_BOLD
  nLinea:= 70
  oSQLDetalle:GoTop()
  DO WHILE ! oSQLDetalle:EOF()
     @ nLinea, 09 TEXTOUT oSQLDetalle:ID_ITEM   JUSTIFY APS_LEFT POINT 8
     @ nLinea, 25 TEXTOUT oSQLDetalle:UNIDAD    JUSTIFY APS_LEFT POINT 8
     @ nLinea, 40 TEXTOUT oSQLDetalle:NOM_ITEM  JUSTIFY APS_LEFT POINT 8
     @ nLinea,158 TEXTOUT oSQLDetalle:CANTIDAD  JUSTIFY APS_RIGHT   PICTURE '999,999.999'   POINT 8
     @ nLinea,171 TEXTOUT oSQLDetalle:PRECIO    JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 8
     @ nLinea,183 TEXTOUT oSQLDetalle:DESCUENTO JUSTIFY APS_DECIMAL PICTURE '@Z 99,999,999.99' POINT 8
     @ nLinea,203 TEXTOUT oSQLDetalle:TOTAL     JUSTIFY APS_DECIMAL PICTURE '999,999,999.99' POINT 8
     IF oSQLFactura:tipo_factura == "4"
        nLinea += 2.8
        @ nLinea, 40 TEXTOUT "Clave Alumno: " + AllTrim(oSQLDetalle:MATRICULA_ALUMNO) + ;
                             "  Nombre: "+ AllTrim(oSQLDetalle:NOMBRE_ALUMNO)  JUSTIFY APS_LEFT POINT 7
        nLinea += 2.8
        @ nLinea, 40 TEXTOUT "CURP: " + AllTrim(oSQLDetalle:CURP_ALUMNO) + ;
                             "R.F.C.: " + AllTrim(oSQLDetalle:RFC_ALUMNO) JUSTIFY APS_LEFT POINT 7
        nLinea += 2.8
        @ nLinea, 40 TEXTOUT "GRADO / CURSO: " + AllTrim(oSQLDetalle:GRADO_ALUMNO)  JUSTIFY APS_LEFT POINT 7

        nLinea += 2.8
        @ nLinea, 40 TEXTOUT "REGISTRO DE VALIDEZ OFICIAL A LOS PROGRAMAS DE ESTUDIOS: " + AllTrim(oSQLEmpresa:RVOE)  JUSTIFY APS_LEFT POINT 7

     ENDIF
     nLinea += 2.8
     oSQLDetalle:SKIP()
  ENDDO

  LinesBodyCFDI()
  LastFootCFDI( oSQLFactura, cFileQR, oSQLEmpresa )
  PSEndDoc()

 RETURN NIL

#include "hbxml.ch"

/*-----------------------------------------------------------------------------------------------*/
FUNCTION PDF_de_XML( cFileXML, cFilePDF, cFileJPG, cEmail, cFileQR1, ;
                           cFileQR2, cCadenaOriginal, cRegimenFiscal, nDevice )
/*-----------------------------------------------------------------------------------------------*/
  LOCAL nLinea, cDirPDF, cMES_ANIO, oNodoItem, oXmlFactura, cConcepto, oXmlNodo, cFechaFactura
  LOCAL hWndAdobe, cFolioDeXML, cFolioFactura, cSerieFactura, oFolioDeXML, cSQLQuery, aHabitacion
  LOCAL cISH, nImporteRetencion, nFound, oISH, nImporte, aItems, cFecha, cNotas, lHayISH
  LOCAL nSumatoria

  IF ! FILE( cFileXML )
     MsgStop( "EL ARCHIVO XML NO EXISTE" + Hb_OsNewLine() + cFileXML,;
              "Factura Electrónica...ERROR AL CREAR XML" )
     RETURN .F.
  ENDIF

  oXmlFactura:= TXmlDocument():New( cFileXML )

  IF oXmlFactura:nStatus != HBXML_STATUS_OK
     MsgStop( "ERROR AL ABRIR EL XML" + Hb_OsNewLine() + cFileXML,;
              "Factura Electrónica...ERROR AL CREAR XML" )
      RETURN .F.
  ENDIF

  PSInit()

  IF nDevice == 1
     PSSetFileName( cFilePDF  )
     PSSetDevice( DEV_PDFFILE )
  ELSE
     PSSetPageSize( DMPAPER_LETTER )
     PSSetDevice( DEV_PREVIEW )
  ENDIF

  PSSetFontName("Consolas")
  PSBeginDoc( 0, "FACTURA ELECTRONICA", APS_PORTRAIT )
  PsSetUnit(APS_MILL)

  Head_PDFdeXML( oXmlFactura, cFileJPG, cEmail, cRegimenFiscal )

  nLinea:= 90
  cConcepto:= ""
  cFechaFactura:= ""
  cISH:= ""
  nImporteRetencion:= 0
  lHayISH:= .F.
  oISH:= oXmlFactura:FindFirst( "implocal:ImpuestosLocales" )

  IF ValType( oISH ) == "O"
     lHayISH:= .T.
     nFound:= HB_HPos(oISH:oChild:aAttributes, "Importe" )
     IF nFound > 0
        IF oISH:oChild:aAttributes["Importe"] != NIL
           nImporteRetencion:= Val(oISH:oChild:aAttributes["Importe"])
        ENDIF
     ENDIF

     oFolioDeXML:= oXmlFactura:FindFirst( "cfdi:Comprobante" )
     nFound:= HB_HPos(oFolioDeXML:aAttributes, "serie" )
     IF nFound > 0
        IF oFolioDeXML:aAttributes["serie"] != NIL
           cSerieFactura:= oFolioDeXML:aAttributes["serie"]
        ENDIF
     ENDIF
     nFound:= HB_HPos(oFolioDeXML:aAttributes, "folio" )
     IF nFound > 0
        IF oFolioDeXML:aAttributes["folio"] != NIL
           cFolioFactura:= oFolioDeXML:aAttributes["folio"]
        ENDIF
     ENDIF
     nFound:= HB_HPos(oFolioDeXML:aAttributes, "fecha" )
     IF nFound > 0
        IF oFolioDeXML:aAttributes["fecha"] != NIL
           cFechaFactura:= SubStr(oFolioDeXML:aAttributes["fecha"],1,10)
           cFechaFactura:= SubStr( cFechaFactura, 9, 2 ) + "/" + ;
                           SubStr( cFechaFactura, 6, 2 ) + "/" + ;
                           SubStr( cFechaFactura, 1, 4 )
        ENDIF
     ENDIF

  ENDIF

  oXmlNodo := oXmlFactura:FindFirst("cfdi:Conceptos")
  oNodoItem:= oXmlNodo:NextInTree()
  nSumatoria:= 0
  DO WHILE oNodoItem <> NIL
     IF oNodoItem:cName == "cfdi:Concepto"
        @ nLinea, 09 TEXTOUT oNodoItem:aAttributes["noIdentificacion"] JUSTIFY APS_LEFT POINT 8 FONT APS_COURIER
        @ nLinea, 25 TEXTOUT oNodoItem:aAttributes["unidad"] JUSTIFY APS_LEFT POINT 8 FONT APS_COURIER
        @ nLinea, 41 TO nLinea+20, 140 TEXTBOX HB_AnsiToOEm(AllTrim(oNodoItem:aAttributes["descripcion"])) JUSTIFY APS_LEFT SIZE 8 THICKNESS 0 FONT APS_COURIER
        @ nLinea,155 TEXTOUT Val(oNodoItem:aAttributes["cantidad"])  JUSTIFY APS_RIGHT   PICTURE '999,999.99'   POINT 8 FONT APS_COURIER
        @ nLinea,171 TEXTOUT VAL(oNodoItem:aAttributes["valorUnitario"])    JUSTIFY APS_DECIMAL PICTURE '99,999,999.99' POINT 8 FONT APS_COURIER
        @ nLinea,203 TEXTOUT VAL(oNodoItem:aAttributes["importe"])   JUSTIFY APS_DECIMAL PICTURE '999,999,999.99' POINT 8 FONT APS_COURIER
       IF lHayISH
          /*
          IF nImporteRetencion > 0
             cSQLQuery  := "SELECT habitacion,fecha_entrada,fecha_salida,cantidad,precio,folio_factura,fecha_factura FROM det_facturas "+ ;
                           "WHERE id_empresa='" + AppData:cIDCompany + "' AND " + ;
                           "folio_factura='" + cFolioFactura + "'"
             aHabitacion:= AppData:oSQLiteMain:QueryArray( cSQLQuery )
             cNotas:= ""
             FOR EACH aItems IN aHabitacion
                 MsgStop( AllTrim( Str( aItems[4] ) ) + "==" + AllTrim( oNodoItem:aAttributes["cantidad"] ) + CRLF +;
                          AllTrim( Str( aItems[5] ) ) + "==" +  AllTrim( oNodoItem:aAttributes["valorUnitario"] )  + CRLF +;
                          AllTrim( Str( aItems[4]*aItems[5] ) ) + "==" + AllTrim( oNodoItem:aAttributes["importe"] )   + CRLF +;
                          DToC(aItems[7]) + "=="+ cFechaFactura + CRLF + cFolioFactura )

                 IF AllTrim( Str( aItems[4] ) ) ==  AllTrim( oNodoItem:aAttributes["cantidad"] ) .AND. ;
                    AllTrim( Str( aItems[5] ) ) ==  AllTrim( oNodoItem:aAttributes["valorUnitario"] ) .AND. ;
                    DToC(aItems[6])== cFechaFactura
                    nLinea += 3
                    IF aItems[1] != NIL
                       cNotas:= "HAB: "+ AllTrim(aItems[1]) + " "
                    ENDIF
                    IF aItems[2] != NIL
                       cFecha:= AllTrim( Str( Day(aItems[2]) ) )
                       cFecha:= cFecha + "/" + Left( CMonth(aItems[2]),3) + "/"
                       cFecha:= cFecha + AllTrim( Str(Year(aItems[2]) ) )
                       cNotas+= "FECHA ENTRADA: "+ cFecha
                    ENDIF
                    IF aItems[3] != NIL
                       cFecha:= AllTrim( Str( Day(aItems[3]) ) )
                       cFecha:= cFecha + "/" + Left( CMonth(aItems[3]),3) + "/"
                       cFecha:= cFecha + AllTrim( Str(Year(aItems[3]) ) )
                       cNotas+= "  FECHA SALIDA: "+ cFecha
                    ENDIF
                    @ nLinea, 42 TEXTOUT cNotas  JUSTIFY APS_LEFT POINT 8 FONT APS_COURIER
                    nLinea += 2
                 ENDIF
             NEXT
          ENDIF
          */
       ENDIF
     ELSE
       EXIT
     ENDIF
     oNodoItem:= oNodoItem:NextInTree()
     nLinea += 2.7
  ENDDO

  Foot_PDFdeXML( oXmlFactura, cFileQR1, cFileQR2, cCadenaOriginal )

  PSEndDoc()

  RETURN .T.

//------------------------------------------------------------------------------
PROCEDURE Head_PDFdeXML( oXMLFactura, cFileJPG, cEmail, cRegimenFiscal )
//------------------------------------------------------------------------------
  LOCAL cDomicilio, cTelefono, cSQLQuery, aTelefonos
  LOCAL cFechaFactura, cFechaTimbrado, cLugarExpedicion, cSerieFactura
  LOCAL cUUID, cCertificadoSAT, cCertificado,cSelloCFDI,cSelloSAT, aCliente, oIterator, oNode
  LOCAL cXML, nFound, aNombre, cFolioFactura, cFormaPago, cMetodoPago, cNumeroCuenta

  IF !Empty( cFileJPG )
     PSBitmap(6, 10, 36,50, cFileJPG,,.T.)
  ENDIF

  cSQLQuery:= "SELECT telefono1,telefono2,smtp_user FROM empresas WHERE id_empresa='" + AppData:cIDCompany + "'"

  aTelefonos:= AppData:oSQLiteMain:QueryArray( cSQLQuery )

  aNombre         := { "", "", "" }
  aCliente        := { "", "", "" }
  cDomicilio      := ""
  cFechaFactura   := ""
  cFechaTimbrado  := ""
  cLugarExpedicion:= ""
  cSerieFactura   := ""
  cFolioFactura   := ""
  cUUID           := ""
  cCertificadoSAT := ""
  cCertificado    := ""
  cSelloCFDI      := ""
  cSelloSAT       := ""
  cFormaPago      := ""
  cMetodoPago     := ""
  cNumeroCuenta   := ""

  oIterator:= oXMLFactura:FindFirst( "cfdi:Emisor")

  nFound:= HB_HPos(oIterator:aAttributes, "nombre" )
  IF nFound > 0
     IF oIterator:aAttributes["nombre"] != NIL
        aNombre[1]:= AllTrim(oIterator:aAttributes["nombre"])
     ENDIF
  ENDIF

  aNombre[2]:= ""
  nFound:= HB_HPos(oIterator:aAttributes, "rfc" )
  IF nFound > 0
     IF oIterator:aAttributes["rfc"] != NIL
       aNombre[3]:= AllTrim(oIterator:aAttributes["rfc"])
     ENDIF
  ENDIF

  cDomicilio:= ""
  IF !Empty( AllTrim( oIterator:oChild:aAttributes["calle"] ) )
     cDomicilio:= AllTrim( oIterator:oChild:aAttributes["calle"] )
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "noInterior" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["noInterior"] != NIL
        cDomicilio+= " " + AllTrim(oIterator:oChild:aAttributes["noInterior"])
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "noExterior" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["noExterior"] != NIL
        cDomicilio+= " " + AllTrim(oIterator:oChild:aAttributes["noExterior"])
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "colonia" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["colonia"] != NIL
        cDomicilio+= " " + AllTrim(oIterator:oChild:aAttributes["colonia"])
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "codigoPostal" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["codigoPostal"] != NIL
        cDomicilio+= " C.P.: " + oIterator:oChild:aAttributes["codigoPostal"]
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "municipio" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["municipio"] != NIL
        cDomicilio+= " " + oIterator:oChild:aAttributes["municipio"]
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "estado" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["estado"] != NIL
        cDomicilio+= ", " + oIterator:oChild:aAttributes["estado"]
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "pais" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["pais"] != NIL
        cDomicilio+= ". " + oIterator:oChild:aAttributes["pais"]
     ENDIF
  ENDIF

  @ 10, 60 TO 19,140 TEXTBOX aNombre[1]  JUSTIFY APS_LEFT SIZE 10 THICKNESS 0 STYLE APS_BOLD
  @ 18.5, 60 TEXTOUT "R.F.C.:"+aNombre[3] POINT 8 STYLE APS_BOLD

  IF aTelefonos != NIL
     IF Len( aTelefonos ) > 0
        IF aTelefonos[1,1] != NIL
           IF !Empty( aTelefonos[1,1] )
              IF aTelefonos[1,2] != NIL
                 IF !Empty( aTelefonos[1,2] )
                    cDomicilio+=  CRLF + AllTrim(aTelefonos[1,1]) + " Y " + AllTrim(aTelefonos[1,2])
                 ELSE
                    cDomicilio+=  CRLF + AllTrim(aTelefonos[1,1])
                 ENDIF
              ELSE
                 cDomicilio+=  CRLF + AllTrim(aTelefonos[1,1])
              ENDIF
           ENDIF
        ENDIF
     ENDIF
  ENDIF
  IF aTelefonos != NIL
     IF Len( aTelefonos ) > 0
        IF aTelefonos[1,3] != NIL
           IF !Empty( aTelefonos[1,3] )
              cDomicilio+= CRLF + AllTrim(aTelefonos[1,3])
           ENDIF
        ENDIF
     ENDIF
  ENDIF

  @ 22, 60 TO 36,130 TEXTBOX cDomicilio  JUSTIFY APS_LEFT SIZE 8 THICKNESS 0

  // @  9, 60 TO 13,140 TEXTBOX aNombre[1]  JUSTIFY APS_LEFT SIZE 10 THICKNESS 0 STYLE APS_BOLD
  // @ 15, 60 TEXTOUT "R.F.C.:"+aNombre[3] POINT 10 STYLE APS_BOLD
  // @ 07, 60 TO 14.5,130 TEXTBOX aNombre[1]  JUSTIFY APS_LEFT SIZE 12 THICKNESS 0
  // @ 15, 60 TEXTOUT "R.F.C.:"+aNombre[3] POINT 10 STYLE APS_BOLD
  // @ 19, 60 TO 33,130 TEXTBOX cDomicilio  JUSTIFY APS_LEFT SIZE 10 THICKNESS 0

  @ 35.5, 10 TextOut "REGIMEN: " + cRegimenFiscal JUSTIFY APS_LEFT POINT 9

  cDomicilio:=""

  oIterator:= oXMLFactura:FindFirst( "cfdi:Comprobante" )

  nFound:= HB_HPos(oIterator:aAttributes, "fecha" )
  IF nFound > 0
     IF oIterator:aAttributes["fecha"] != NIL
        cFechaFactura:= oIterator:aAttributes["fecha"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "serie" )
  IF nFound > 0
     IF oIterator:aAttributes["serie"] != NIL
        cSerieFactura:= oIterator:aAttributes["serie"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "folio" )
  IF nFound > 0
     IF oIterator:aAttributes["folio"] != NIL
        cFolioFactura:= oIterator:aAttributes["folio"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "noCertificado" )
  IF nFound > 0
     IF oIterator:aAttributes["noCertificado"] != NIL
        cCertificado:= oIterator:aAttributes["noCertificado"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "formaDePago" )
  IF nFound > 0
     IF oIterator:aAttributes["formaDePago"] != NIL
        cFormaPago:= oIterator:aAttributes["formaDePago"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "metodoDePago" )
  IF nFound > 0
     IF oIterator:aAttributes["metodoDePago"] != NIL
        cMetodoPago:= HB_AnsiToOem(oIterator:aAttributes["metodoDePago"])
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "NumCtaPago" )
  IF nFound > 0
     IF oIterator:aAttributes["NumCtaPago"] != NIL
        cNumeroCuenta:= oIterator:aAttributes["NumCtaPago"]
     ENDIF
  ENDIF

  oIterator:= oXMLFactura:FindFirst( "tfd:TimbreFiscalDigital" )

  nFound:= HB_HPos(oIterator:aAttributes, "FechaTimbrado" )
  IF nFound > 0
     IF oIterator:aAttributes["FechaTimbrado"] != NIL
        cFechaTimbrado:= oIterator:aAttributes["FechaTimbrado"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "UUID" )
  IF nFound > 0
     IF oIterator:aAttributes["UUID"] != NIL
        cUUID:= oIterator:aAttributes["UUID"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "noCertificadoSAT" )
  IF nFound > 0
     IF oIterator:aAttributes["noCertificadoSAT"] != NIL
        cCertificadoSAT:= oIterator:aAttributes["noCertificadoSAT"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "selloCFD" )
  IF nFound > 0
     IF oIterator:aAttributes["selloCFD"] != NIL
        cSelloCFDI:= oIterator:aAttributes["selloCFD"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "selloSAT" )
  IF nFound > 0
     IF oIterator:aAttributes["selloSAT"] != NIL
        cSelloSAT:= oIterator:aAttributes["selloSAT"]
     ENDIF
  ENDIF

  oIterator:= oXMLFactura:FindFirst( "cfdi:ExpedidoEn" )

  nFound:= HB_HPos(oIterator:aAttributes, "municipio" )
  IF nFound > 0
     IF oIterator:aAttributes["municipio"] != NIL
        cLugarExpedicion+= oIterator:aAttributes["municipio"]
      ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "estado" )
  IF nFound > 0
     IF oIterator:aAttributes["estado"] != NIL
        cLugarExpedicion+= ", " + oIterator:aAttributes["estado"]
      ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "pais" )
  IF nFound > 0
     IF oIterator:aAttributes["pais"] != NIL
        cLugarExpedicion+= ". " + oIterator:aAttributes["pais"]
      ENDIF
  ENDIF

  oIterator:= oXMLFactura:FindFirst( "cfdi:Receptor" )

  nFound:= HB_HPos(oIterator:aAttributes, "rfc" )
  IF nFound > 0
     IF oIterator:aAttributes["rfc"] != NIL
        aCliente[1]:= oIterator:aAttributes["rfc"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "nombre" )
  IF nFound > 0
     IF oIterator:aAttributes["nombre"] != NIL
        aCliente[2]:= AllTrim(oIterator:aAttributes["nombre"])
        // aCliente[2]:= HB_AnsiToOemaCliente[2] )
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "calle" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["calle"] != NIL
        aCliente[3]:= oIterator:oChild:aAttributes["calle"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:oChild:aAttributes, "noExterior" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["noExterior"] != NIL
        aCliente[3]+= " " + AllTrim(oIterator:oChild:aAttributes["noExterior"])
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "noInterior" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["noInterior"] != NIL
        aCliente[3]+= " " + AllTrim(oIterator:oChild:aAttributes["noInterior"])
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:oChild:aAttributes, "colonia" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["colonia"] != NIL
        aCliente[3]+= CRLF + oIterator:oChild:aAttributes["colonia"]
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:oChild:aAttributes, "codigoPostal" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["codigoPostal"] != NIL
        aCliente[3]+= " CP." + oIterator:oChild:aAttributes["codigoPostal"]
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "localidad" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["localidad"] != NIL
        aCliente[3]+= CRLF + oIterator:oChild:aAttributes["localidad"]
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "municipio" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["municipio"] != NIL
        aCliente[3]+= " " + oIterator:oChild:aAttributes["municipio"]
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "estado" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["estado"] != NIL
        aCliente[3]+= ", " + oIterator:oChild:aAttributes["estado"]
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:oChild:aAttributes, "pais" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["pais"] != NIL
        aCliente[3]+= ". " + oIterator:oChild:aAttributes["pais"]
     ENDIF
  ENDIF

  PSFrame( 10, 140, 16, 207, 0.3,RGB(0,0,0),RGB(50,60,180),,10 )   // COMPROBANTE FISCAL DIGITAL A TRAVES DE INTERNET
  PSFrame( 22, 140, 28, 207, 0.3,RGB(0,0,0),RGB(50,60,180),,10 )   // FOLIO FISCAL
  PSFrame( 34, 140, 40, 207, 0.3,RGB(0,0,0),RGB(50,60,180),,10 )   // No. de Serie del Certificado del Sello Digital del SAT
  PSFrame( 46, 140, 52, 207, 0.3,RGB(0,0,0),RGB(50,60,180),,10 )   // No. de Serie del Certificado del Sello Digital del Emisor
  PSFrame( 58, 140, 64, 207, 0.3,RGB(0,0,0),RGB(50,60,180),,10 )   // Fecha y hora de emisión del CFDI:

  PSFrame( 40, 8, 46, 50, 0.3,RGB(0,0,0),RGB(50,60,180),,10 )      // CLIENTE
  PSFrame( 40,50.5, 46,139.5, 0.3,RGB(0,0,0),RGB(255,255,164),,10 ) // RFC

  PSFrame( 70, 8, 81.5, 139, 0.3,RGB(0,0,0),RGB(255,255,164),,10 )   // LUGAR DE EXPEDICION
  PSFrame( 82, 8, 88, 207, 0.3, RGB(0,0,0), RGB(190,190,190),,10 )   // CUADRO DEL TITULO DEL ARTICULO

  @ 10.3, 145 TextOut "COMPROBANTE FISCAL DIGITAL A TRAVES" JUSTIFY APS_LEFT POINT 9 STYLE APS_BOLD COLOR APS_WHITE
  @ 12.7, 165 TextOut "DE INTERNET" JUSTIFY APS_LEFT POINT 9 STYLE APS_BOLD COLOR APS_WHITE

  @ 23, 160 TextOut "FOLIO FISCAL" JUSTIFY APS_LEFT POINT 9 STYLE APS_BOLD COLOR APS_WHITE

  @ 34.3, 145 TextOut "No. de Serie del Certificado del Sello"    JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD COLOR APS_WHITE
  @ 36.7, 160 TextOut "Digital del SAT"    JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD COLOR APS_WHITE

  @ 46.3, 145 TextOut "No. de Serie del Certificado del Sello" JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD COLOR APS_WHITE
  @ 48.7, 160 TextOut "Digital del Emisor" JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD COLOR APS_WHITE

  @ 59, 160 TextOut "FECHA Y HORA DEL CFDI" JUSTIFY APS_LEFT POINT 9 STYLE APS_BOLD COLOR APS_WHITE

  @ 41, 10 TextOut "CLIENTE (RECEPTOR)" JUSTIFY APS_LEFT POINT 11 COLOR APS_WHITE
  @ 40.5, 52 TextOut "R.F.C." JUSTIFY APS_LEFT POINT 12

  @ 65, 142 TextOut "EMISION" JUSTIFY APS_LEFT POINT 9
  @ 69, 142 TextOut "CERTIFICACION" JUSTIFY APS_LEFT POINT 9
  @ 73, 142 TextOut "FORMA DE PAGO:" JUSTIFY APS_LEFT POINT 9
  @ 77,142 TextOut cFormaPago JUSTIFY APS_LEFT POINT 9

  @ 74.5, 10 TextOut "LUGAR DE EMISION: " + cLugarExpedicion JUSTIFY APS_LEFT POINT 9
  @ 78,   10 TextOut "METODO DE PAGO:" JUSTIFY APS_LEFT POINT 9
  @ 78,   37 TextOut cMetodoPago JUSTIFY APS_LEFT POINT 8
  @ 78,   92 TextOut "CUENTA DE PAGO:" JUSTIFY APS_LEFT POINT 9
  @ 78,  118 TextOut cNumeroCuenta JUSTIFY APS_LEFT POINT 8

  @ 65, 167 TextOut cFechaFactura  JUSTIFY APS_LEFT POINT 9
  @ 69, 167 TextOut cFechaTimbrado JUSTIFY APS_LEFT POINT 9

  // @ 70.5, 47 TextOut cLugarExpedicion JUSTIFY APS_LEFT POINT 10

  @ 16.5, 165 TextOut cSerieFactura + " " + cFolioFactura JUSTIFY APS_LEFT POINT 12 COLOR APS_RED STYLE APS_BOLD
  @   29, 138 TextOut cUUID           JUSTIFY APS_LEFT POINT 10
  @   41, 154 TextOut cCertificado    JUSTIFY APS_LEFT POINT 10
  @   53, 154 TextOut cCertificadoSAT JUSTIFY APS_LEFT POINT 10

  @  40.5, 68 TextOut aCliente[1] JUSTIFY APS_LEFT POINT 12 STYLE APS_BOLD

  @ 47, 10 TO 55.5, 138 TEXTBOX aCliente[2] JUSTIFY APS_LEFT SIZE 10 THICKNESS 0
  @ 56, 10 TO   69, 138 TEXTBOX aCliente[3] JUSTIFY APS_LEFT SIZE 10 THICKNESS 0

  @ 83, 10 TEXTOUT "CLAVE"     JUSTIFY APS_LEFT POINT 10
  @ 83, 25 TEXTOUT "UNIDAD"    JUSTIFY APS_LEFT POINT 10
  @ 83, 40 TEXTOUT "DESCRIPCION DEL CONCEPTO" JUSTIFY APS_LEFT POINT 10
  @ 83,145 TEXTOUT "CANTIDAD"  JUSTIFY APS_LEFT POINT  7
  @ 83,162 TEXTOUT "PRECIO"    JUSTIFY APS_LEFT POINT 10
  @ 83,178 TEXTOUT "DESC"      JUSTIFY APS_LEFT POINT 10
  @ 83,193 TEXTOUT "IMPORTE"   JUSTIFY APS_LEFT POINT 10

 RETURN

//------------------------------------------------------------------------------
STATIC PROCEDURE Foot_PDFdeXML( oXML, cFileQR1, cFileQR2, cCadenaOriginal )
//------------------------------------------------------------------------------
  LOCAL oIterator, nFound, cISH, cTasaRetencion, cImporteRetencion
  LOCAL xStringSAT, cSelloCFDI, cSelloSAT, nTotal, nSubTotal, nIVA, nDescuento

  cSelloCFDI:= ""
  cSelloSAT := ""
  cISH:= ""
  cImporteRetencion:= ""
  cTasaRetencion:= ""

  nTotal   := 0
  nSubTotal:= 0
  nIVA     := 0
  nDescuento:= 0

  oIterator:= oXML:FindFirst( "cfdi:Traslados")
  nFound:= HB_HPos(oIterator:oChild:aAttributes, "importe" )
  IF nFound > 0
     IF oIterator:oChild:aAttributes["importe"] != NIL
        nIVA:= Val(AllTrim(oIterator:oChild:aAttributes["importe"]))
     ENDIF
  ENDIF

  oIterator:= oXML:FindFirst( "cfdi:Comprobante")

  nFound:= HB_HPos(oIterator:aAttributes, "total" )
  IF nFound > 0
     IF oIterator:aAttributes["total"] != NIL
        nTotal:= Val(AllTrim(oIterator:aAttributes["total"]))
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "descuento" )
  IF nFound > 0
     IF oIterator:aAttributes["descuento"] != NIL
        nDescuento:= Val(AllTrim(oIterator:aAttributes["descuento"]))
     ENDIF
  ENDIF
  nFound:= HB_HPos(oIterator:aAttributes, "subTotal" )
  IF nFound > 0
     IF oIterator:aAttributes["subTotal"] != NIL
        nSubTotal:= Val(AllTrim(oIterator:aAttributes["subTotal"]))
     ENDIF
  ENDIF

  oIterator:= oXML:FindFirst( "tfd:TimbreFiscalDigital")

  nFound:= HB_HPos(oIterator:aAttributes, "selloSAT" )
  IF nFound > 0
     IF oIterator:aAttributes["selloSAT"] != NIL
        cSelloSAT:= AllTrim(oIterator:aAttributes["selloSAT"])
     ENDIF
  ENDIF

  nFound:= HB_HPos(oIterator:aAttributes, "selloCFD" )
  IF nFound > 0
     IF oIterator:aAttributes["selloCFD"] != NIL
        cSelloCFDI:= AllTrim(oIterator:aAttributes["selloCFD"])
     ENDIF
  ENDIF

  oIterator:= oXML:FindFirst( "implocal:ImpuestosLocales" )

  IF ValType( oIterator ) == "O"
     nFound:= HB_HPos(oIterator:oChild:aAttributes, "ImpLocRetenido" )
     IF nFound > 0
        IF oIterator:oChild:aAttributes["ImpLocRetenido"] != NIL
           cISH:= oIterator:oChild:aAttributes["ImpLocRetenido"]
        ENDIF
     ENDIF
     nFound:= HB_HPos(oIterator:oChild:aAttributes, "TasadeRetencion" )
     IF nFound > 0
        IF oIterator:oChild:aAttributes["TasadeRetencion"] != NIL
           cTasaRetencion:= oIterator:oChild:aAttributes["TasadeRetencion"]
        ENDIF
     ENDIF
     nFound:= HB_HPos(oIterator:oChild:aAttributes, "Importe" )
     IF nFound > 0
        IF oIterator:oChild:aAttributes["Importe"] != NIL
           cImporteRetencion:= Val(oIterator:oChild:aAttributes["Importe"])
        ENDIF
     ENDIF
  ENDIF

  PSFrame( 190, 7.9,196,175, 0,APS_NONE,RGB(50,60,180),,10 )     // TOTAL EN LETRAS AZUL

  PSFrame( 190,175.5,196,207,0,APS_NONE, RGB(255,255,160),,10 )      // SUBTOTAL EN NUMEROS

  PSFrame( 196.4,175.5,202.4,207,0,APS_NONE, RGB(255,255,160),,10 )    // DESCUENTOS EN NUMEROS

  PSFrame( 202.8,175.5,208.8,207,0,APS_NONE, RGB(255,255,160),,10 )    // IVA EN NUMEROS

  PSFrame( 209.2,175.5,215.2,207, 0,APS_NONE,RGB(50,60,180),,10 )        // TOTAL DE LA FACTURA

  PSFrame( 218,  39,224, 175, 0, APS_NONE, RGB(255,255,164) )      // SELLO DEL SAT
  PSFrame( 235, 7.9,239, 207, 0, APS_NONE, RGB(255,255,164) )     // CADENA ORIGIANL
  PSFrame( 264, 7.9,268, 207, 0, APS_NONE, RGB(255,255,164) )     // REPRESENTACION IMPRESA CFDI

  @ 196.5,40 TEXTOUT "Sello Digital del CFDI"  JUSTIFY APS_LEFT POINT 10
  @   219,45 TEXTOUT "Sello del SAT"           JUSTIFY APS_LEFT POINT 10
  @ 236.2,15 TEXTOUT "Cadena Original del complemento de certificación digital del SAT" JUSTIFY APS_LEFT POINT 10

  @ 264.7, 50 TEXTOUT "ESTE DOCUMENTO ES UNA REPRESENTACION IMPRESA DE UN CFDI" JUSTIFY APS_LEFT POINT 12

  @ 200.5, 40 TO 217, 145 TEXTBOX cSelloSAT JUSTIFY APS_LEFT POINT 9 FONT APS_COURIER
  @ 225, 40 TO 234,205 TEXTBOX cSelloCFDI JUSTIFY APS_LEFT POINT 9 FONT APS_COURIER
  @ 240, 10 TO 265,205 TEXTBOX cCadenaOriginal JUSTIFY APS_LEFT POINT 5 FONT APS_COURIER

  @ 191.5, 10 TEXTOUT Num2Letras( nTotal ) JUSTIFY APS_LEFT POINT 8 COLOR APS_WHITE STYLE APS_BOLD

  @ 191  ,155.5 TEXTOUT "SUBTOTAL"   JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD COLOR APS_WHITE
  IF cISH == "ISH"
     @ 197.5,155.5 TEXTOUT "I.V.A" JUSTIFY APS_LEFT POINT 10
     @ 203.5,155.5 TEXTOUT "2% ISH"  JUSTIFY APS_LEFT POINT 10
     @ 210.5,155.5 TEXTOUT "T O T A L"  JUSTIFY APS_LEFT POINT 10
  ELSE
     @ 197.5,155.5 TEXTOUT "DESCUENTOS" JUSTIFY APS_LEFT POINT 10
     @ 203.5,155.5 TEXTOUT "I.V.A"  JUSTIFY APS_LEFT POINT 10
     @ 210.5,155.5 TEXTOUT "T O T A L"  JUSTIFY APS_LEFT POINT 10
  ENDIF

  IF cISH == "ISH"
     @ 191  ,204 TEXTOUT nSubTotal  JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 11 STYLE APS_BOLD
     @ 197.5,204 TEXTOUT nIVA       JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 11 STYLE APS_BOLD
     @ 203.5,204 TEXTOUT cImporteRetencion JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 11 STYLE APS_BOLD
     @ 210  ,204 TEXTOUT nTotal     JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 11 STYLE APS_BOLD COLOR APS_WHITE
  ELSE
     @ 191  ,204 TEXTOUT nSubTotal  JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 11 STYLE APS_BOLD
     @ 197.5,204 TEXTOUT nDescuento JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 11 STYLE APS_BOLD
     @ 203.5,204 TEXTOUT nIVA       JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 11 STYLE APS_BOLD
     @ 210  ,204 TEXTOUT nTotal     JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 11 STYLE APS_BOLD COLOR APS_WHITE
  ENDIF

  IF FILE( cFileQR1 )
     PSBitmap(198, 8, 226.5, 39, cFileQR1, , .T.)
  ELSE
     IF FILE( cFileQR2 )
        PSBitmap(198, 8, 226.5, 39, cFileQR2, , .T.)
     ENDIF
  ENDIF

  RETURN

//------------------------------------------------------------------------------
STATIC PROCEDURE LinesBodyCFDI( nFilas )
//------------------------------------------------------------------------------

  PSLine(62, 08, 200, 08, .5, RGB(200,200,200), 0.5 )

  PSLine(62, 24, 200, 24, .5, RGB(200,200,200), 0.5 )
  PSLine(62, 39, 200, 39, .5, RGB(200,200,200), 0.5 )

  PSLine(62,144, 200,144, .5, RGB(200,200,200), 0.5 )
  PSLine(62,160, 200,160, .5, RGB(200,200,200), 0.5 )

  PSLine(62,175, 200,175, .5, RGB(200,200,200), 0.5 )
  PSLine(62,187, 200,187, .5, RGB(200,200,200), 0.5 )

  PSLine(62,207, 200,207, 0.5, RGB(200,200,200), 0.5 )

  PSLine( 200, 07, 200,207,.5, RGB(200,200,200), 0.5 )

  RETURN


//------------------------------------------------------------------------------
STATIC PROCEDURE LastFootCFDI( oSQLFactura, cFileQR, oSQLEmpresa )
//------------------------------------------------------------------------------
  LOCAL nSubTotal, nIVA, nTotal, nDescuento, nISH

  nSubTotal:= 0
  nIVA:= 0
  nISH:= 0
  nTotal   := 0
  nDescuento:= 0

  IF oSQLFactura:SUBTOTAL  != NIL
     nSubTotal:= oSQLFactura:SUBTOTAL
  ENDIF
  IF oSQLFactura:ISH  != NIL
     nISH:= oSQLFactura:ISH
  ENDIF
  IF oSQLFactura:DESCUENTOS  != NIL
     nDescuento:= oSQLFactura:DESCUENTOS
  ENDIF
  IF oSQLFactura:IVA != NIL
     nIVA:= oSQLFactura:IVA
  ENDIF
  IF oSQLFactura:TOTAL != NIL
     nTotal:= oSQLFactura:TOTAL
  ENDIF

  PSFrame( 200, 39, 217.7, 175, 0.7, RGB(200,200,200), APS_NONE ) // MARCO DE TOTAL EN LETRAS Y TOTAL GENERAL

  PSFrame( 200, 7.9,204,175, 0,,RGB(64,67,191) )      // TOTAL EN LETRAS AZUL
  PSFrame( 200,175.5,204,207, 0,,RGB(200,200,200) )   // SUBTOTAL EN NUMEROS

  PSFrame( 204.3,175.2,213,207, 0,,RGB(200,200,200) ) // IVA y DESCUENTOS EN NUMEROS

  PSFrame( 213.3,175.2,217.7,207, 0,,RGB(64,67,191) )           // TOTAL DE LA FACTURA

  PSFrame( 218.5, 39,222,207, 0,,RGB(200,200,200) )             // SELLO DEL SAT
  PSFrame( 218.5, 39,233,207, 0.7, RGB(200,200,200), APS_NONE ) // MARCO DEL SELLO DEL SAT

  PSFrame( 233.8, 7.9,237.2,207, 0,,RGB(200,200,200) )          // CADENA ORIGIANL
  PSFrame( 236, 7.9,265,207, 0.7, RGB(200,200,200), APS_NONE )  // MARCO DE TOTAL EN LETRAS Y TOTAL GENERAL
  PSFrame( 260, 7.9,264.8,207, 0,,RGB(200,200,200) )            // REPRESENTACION IMPRESA CFDI

  @ 204, 40 TEXTOUT "Sello Digital del CFDI"  JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD
  @ 222, 40 TEXTOUT "Sello del SAT"           JUSTIFY APS_LEFT POINT 8 STYLE APS_BOLD
  @ 237, 10 TEXTOUT "Cadena Original del complemento de certificación digital del SAT" JUSTIFY APS_LEFT POINT 8  STYLE APS_BOLD

  @ 260.5, 50 TEXTOUT "ESTE DOCUMENTO ES UNA REPRESENTACION IMPRESA DE UN CFDI" JUSTIFY APS_LEFT POINT 10  STYLE APS_BOLD

  @ 206.5, 40 TO 217,174 TEXTBOX AllTrim(oSQLFactura:SELLO_CFDI) JUSTIFY APS_LEFT POINT 6

  @ 224.5, 40 TO 232,205 TEXTBOX AllTrim(oSQLFactura:SELLO_TIMBRE) JUSTIFY APS_LEFT POINT 6

  @ 240, 10 TO 264,205 TEXTBOX  AllTrim(oSQLFactura:CADENA_ORIGINAL) JUSTIFY APS_LEFT POINT 5

  @ 200  ,155.5 TEXTOUT "SUBTOTAL"   JUSTIFY APS_LEFT POINT 10 STYLE APS_BOLD COLOR APS_WHITE
  IF nDescuento > 0
     @ 205,155.5 TEXTOUT "DESCUENTOS" JUSTIFY APS_LEFT POINT 10
  ENDIF
  @ 205,155.5 TEXTOUT "I.V.A"  JUSTIFY APS_LEFT POINT 10
  IF nISH > 0
     @ 209,155.5 TEXTOUT "2% ISH" JUSTIFY APS_LEFT POINT 10
  ENDIF

  @ 214,155.5 TEXTOUT "T O T A L"  JUSTIFY APS_LEFT POINT 10

  @ 201, 10 TEXTOUT Num2Letras(oSQLFactura:TOTAL) JUSTIFY APS_LEFT POINT 7 COLOR APS_WHITE STYLE APS_BOLD

  @ 200.5,204 TEXTOUT nSubTotal  JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 8 STYLE APS_BOLD
  IF nDescuento > 0
     @ 205.5,204 TEXTOUT nDescuento JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 8 STYLE APS_BOLD
  ENDIF
  @ 205.5,204 TEXTOUT nIVA       JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 8 STYLE APS_BOLD
  IF nISH > 0
     @ 209.5,204 TEXTOUT nISH JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 8 STYLE APS_BOLD
  ENDIF
  @ 214.3,204 TEXTOUT nTotal     JUSTIFY APS_RIGHT PICTURE '999,999,999.99' POINT 8 STYLE APS_BOLD COLOR APS_WHITE

  PSBitmap(204.5, 8, 233, 39, cFileQR, , .T.)

  RETURN

//------------------------------------------------------------------------------
FUNCTION HexToRgb( cHTMLHex )
//------------------------------------------------------------------------------
   LOCAL cHexString, nR, nG, nB

   IF cHTMLHex == NIL
      cHTMLHex := "#0000FF"
   ENDIF

   cHexString:= StrTran( cHTMLHex, "#", "" )

   nR:= HexToDec( SubStr( cHexString, 1, 2 ) )
   nG:= HexToDec( SubStr( cHexString, 3, 2 ) )
   nB:= HexToDec( SubStr( cHexString, 5, 2 ) )


   RETURN RGB( nR, nG, nB )