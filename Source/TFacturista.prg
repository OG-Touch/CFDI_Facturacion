/*
 * Proyecto: FacturaCFDI
 * Fichero: TFacturista.prg
 * Descripción:
 * Autor:
 * Fecha: 20/01/2014
 */

#include "hbclass.ch"
#include "xailer.ch"
#include "Dll.ch"


//-----------------------------------------------------------------------------------------------//
CLASS TFacturistaLib

   DATA hDLL, hHandle, hCFDI, hEmisor, hDomEmisor, hReceptor, hIVA
   DATA s_hDLL
   DATA s_mutex

   DATA cEmisor_Calle
   DATA cEmisor_NoExt
   DATA cEmisor_NoInt
   DATA cEmisor_Colonia
   DATA cEmisor_Localidad
   DATA cEmisor_Municipio
   DATA cEmisor_Estado
   DATA cEmisor_Pais
   DATA cEmisor_CP
   DATA cEmisor_Ref
   DATA cEmisor_Regimen
   DATA cEmisor_RFC
   DATA cEmisor_Nombre
   DATA cEmisor_IVA

   DATA cRecep_Calle
   DATA cRecep_NoExt
   DATA cRecep_NoInt
   DATA cRecep_Colonia
   DATA cRecep_Localidad
   DATA cRecep_Municipio
   DATA cRecep_Estado
   DATA cRecep_Pais
   DATA cRecep_CP
   DATA cRecep_Ref
   DATA cRecep_RFC
   DATA cRecep_Nombre

   DATA cLugarEmision

   DATA cFechaFactura
   DATA cSerieFactura
   DATA cFolioFactura
   DATA cFormaPago
   DATA cMetodoPago
   DATA cCuentaPago
   DATA cTipoComprobante

   DATA cTotal_Factura
   DATA cIva_Factura
   DATA cSubTotal_Factura

   DATA cItem_Cantidad, cItem_Unidad, cItem_Clave, cItem_Nombre, cItem_Precio, cItem_Importe

   DATA cXmlSinSello, cXmlConSello, cFileKEY, cFileCER, cFilePASSWORD

   DATA nError                              // guarda el no de error devuelto por CiberPAC
   DATA cXmlError                           // descripción del error en el XML
   DATA cError                              // constante que define el error de CiberPAC
   DATA cCadenaOriginal
   DATA cCadenaOriginalImprimible           // Cadena original en ANSI (no en UTF8) necesaria para el documento impreso
   DATA cDigesto                            // Digesto SHA-1
   DATA cCertificadoNumber                  // No. de Certificado (archivo .CER) del CSD (Certificado de Sello Digital)
   DATA cCertificadoString                  // Certificado (archivo .CER) expresado como Base64
   DATA cCertificadoDateNotBefore           // Fecha de inicio de vigencia del certificado en el formato aammddhhmmssZ
   DATA cCertificadoDateNotAfter            // Fecha de finalización de la vigencia del certificado en el formato aammddhhmmssZ
   DATA cXmlFirmado                         // Devuelve el XML firmado y sellado en formato ANSI (no utf8) util para el documento impreso
   DATA cLog                                // Texto con la bitácora de ejecución de CiberSAT
   DATA cUUID                               // UUID del timbre fiscal digital
   DATA cCertificadoSAT                            // No. del certificado del SAT usado para timbrar el CFDI
   DATA cSello                              // Sello digital del CFD (no del timbre fiscal digital)
   DATA cSelloCFD
   DATA cSelloSAT                           // Sello digital del timbre fiscal digital
   DATA cFechaTimbrado                      // Fecha del timbrado
   DATA cFechaCFDI
   DATA cCadenaTimbre                       // Cadena original del timbre fiscal digital

   METHOD New() CONSTRUCTOR

   METHOD Crear_CFDI()
   METHOD cfdi_emisor()
   METHOD cfdi_emisor_domicilio()
   METHOD cfdi_emisor_regimen()
   METHOD cfdi_emisor_expedido_en()
   METHOD cfdi_receptor()
   METHOD cfdi_receptor_domicilio()
   METHOD cfdi_concepto()
   METHOD cfdi_impuestos()
   METHOD cfdi_impuestos_retencion() CLASS TFacturistaLib
   METHOD cfdi_impuestos_traslado()
   METHOD cfdi_cadena_original()
   METHOD cfdi_xml_guardar()
   METHOD cfdi_sellar_pkcs8()
   METHOD cfdi_error()

ENDCLASS

//-----------------------------------------------------------------------------------------------//
METHOD New() CLASS TFacturistaLib
  LOCAL cLibrary

  cLibrary:= "_libfacturista.dll"

  ::nError := 0
  ::s_hDLL := { => }
  ::s_mutex:= hb_mutexCreate()

   hb_mutexLock( ::s_mutex )

   IF !( cLibrary $ s_hDLL )
      ::s_hDLL[ cLibrary ]:= hb_libLoad( cLibrary )
   ENDIF

   ::hDLL:= ::s_hDLL[ cLibrary ]

   hb_mutexUnlock( ::s_mutex )

  IF Empty( ::hDll )
     MsgStop( "NO ES POSIBLE CARGAR LA DLL DE TIMBRADO..", "Error en DLL" )
     ::nError:= 1
  ENDIF

  RETURN SELF

/*-----------------------------------------------------------------------------------------------*/
METHOD libfacturista_version() CLASS TFacturistaLib
  LOCAL cVersion

  cVersion:= hb_DynCall( { "libfacturista_version", ::hDLL, ;
                           hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), HB_DYN_CTYPE_CHAR } )
  RETURN cVersion


/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_crear() CLASS TFacturistaLib

  ::hHandle:= hb_DynCall( { "cfdi_crear", ::hDLL, ;
                          hb_bitOr( HB_DYN_CTYPE_VOID, HB_DYN_CALLCONV_CDECL), HB_DYN_CTYPE_VOID } )

  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_comprobante_ex() CLASS TFacturistaLib
  LOCAL aParams

  aParams:= { ::hHandle, ;
              ::cSerieFactura, ;
              ::cFolioFactura, ;
              ::cFormaPago, ;
              ::cSubTotal_Factura, "", "", ;
              ::cTotal_Factura,;
              ::cMetodoPago,
              ::cTipoComprobante, ;
              ::cLugarEmision, ;
              ::cCuentaPago, "", "",  "", "" }

  ::hCFDI:= hb_DynCall( { "cfdi_comprobante_ex" , ::hDLL, ;
                        hb_bitOr( HB_DYN_CTYPE_VOID,HB_DYN_CALLCONV_CDECL ), HB_DYN_CTYPE_VOID }, ;
                        Hb_ArrayToParams( aParams ) )

  RETURN hCFDI

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_emisor() CLASS TFacturistaLib

  ::hEMISOR:= hb_DynCall( { "cfdi_emisor", ::hDLL, ;
                          hb_bitOr( HB_DYN_CTYPE_VOID,HB_DYN_CALLCONV_CDECL), HB_DYN_CTYPE_VOID }, ;
                          ::hCFDI, ::cEmisor_RFC, ::cEmisor_Nombre )

  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_emisor_regimen() CLASS TFacturistaLib
  LOCAL hRegimen

  hRegimen := hb_DynCall( { "cfdi_emisor_regimen", ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT_UNSIGNED,HB_DYN_CALLCONV_CDECL ), HB_DYN_CTYPE_INT_UNSIGNED }, ;
                            ::hEmisor, ::cEmisor_RFC, ::cEmisor_Nombre )
  RETURN hRegimen

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_emisor_domicilio() CLASS TFacturistaLib
  LOCAL hDOMI, aParams

  aParams:= {  ::hEmisor, ;
               ::cEmisor_Calle, ;
               ::cEmisor_NoExt, ;
               ::cEmisor_NoInt, ;
               ::cEmisor_Colonia,
               ::cEmisor_Localidad,
               ::cEmisor_Municipio,
               ::cEmisor_Estado, ;
               ::cEmisor_Pais,
               ::cEmisor_CP,
               ::cEmisor_Ref }

  hDOMI:= hb_DynCall( { "cfdi_emisor_domicilio", ::hDLL, ;
                        hb_bitOr( HB_DYN_CTYPE_INT_UNSIGNED,HB_DYN_CALLCONV_CDECL), ;
                        HB_DYN_CTYPE_INT_UNSIGNED }, Hb_ArrayToParams( aParams ) )

  RETURN hDOMI

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_emisor_expedido_en() CLASS TFacturistaLib
  LOCAL aParams, hExpedido

  aParams:= { ::hEmisor, ;
              "", ;
              "", ;
              "",
              "",
              ::cEmisor_Localidad, ;
              ::cEmisor_Municipio, ;
              ::cEmisor_Estado, ;
              ::cEmisor_Pais, ;
              "",
              "" }

  hExpedido:= hb_DynCall( { "cfdi_emisor_expedido_en", ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT_UNSIGNED,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT_UNSIGNED }, Hb_ArrayToParams( aParams ) )

  RETURN hExpedido


/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_receptor() CLASS TFacturistaLib
  LOCAL hReceptor

  hReceptor:= hb_DynCall( { "cfdi_receptor" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_VOID,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_VOID }, ::hCFDI, ::cReceptor_RFC, ::cReceptor_Nombre )

  RETURN hReceptor

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_receptor_domicilio() CLASS TFacturistaLib
  LOCAL hReceptor, aParams

  aParams:= ( ::hReceptor, ;
              ::cRecep_Calle, ;
              ::cRecep_NoExt, ;
              ::cRecep_NoInt, ;
              ::cRecep_Colonia, ;
              ::cRecep_Localidad, ;
              ::cRecep_Municipio, ;
              ::cRecep_Estado, ;
              ::cRecep_Pais, ;
              ::cRecep_CP, ;
              ::cRecep_Ref }

  hReceptor:= hb_DynCall( { "cfdi_receptor_domicilio", ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT_UNSIGNED,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT_UNSIGNED }, Hb_ArrayToParams( aParams ) )

  RETURN hReceptor

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_impuestos() CLASS TFacturistaLib
  LOCAL aParams, cTotalImpuestosRetenidos

  cTotalImpuestosRetenidos:= ""

  ::hIVA:= hb_DynCall( { "cfdi_impuestos", ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_VOID,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_VOID }, ::hCFDI, cTotalImpuestosRetenidos, ::cIva_Factura )

  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_impuestos_retencion() CLASS TFacturistaLib
  LOCAL hRetencion

  hRetencion:= hb_DynCall( { "cfdi_impuestos_retencion", ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT_UNSIGNED,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT_UNSIGNED } )
  RETURN hRetencion

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_impuestos_traslado() CLASS TFacturistaLib
  LOCAL hTraslado, aParams

  aParams:= { ::hIVA, "IVA", ::cIva_Factura, ::cEmisor_IVA }

  hTraslado:= hb_DynCall( { "cfdi_impuestos_traslado", ::hDLL, ;
                           hb_bitOr( HB_DYN_CTYPE_INT_UNSIGNED,HB_DYN_CALLCONV_CDECL ), ;
                           HB_DYN_CTYPE_INT_UNSIGNED }, Hb_ArrayToParams( aParams ) )

  RETURN hTraslado

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_concepto() CLASS TFacturistaLib
  LOCAL aParams, hConcepto

  aParams:= { ::hCFDI, ;
              ::cItem_Cantidad, ;
              ::cItem_Unidad, ;
              ::cItem_Clave, ;
              ::cItem_Nombre,
              ::cItem_Precio, ;
              ::cItem_Importe }

  hConcepto:= hb_DynCall( { "cfdi_concepto" , ::hDLL, ;
                           hb_bitOr( HB_DYN_CTYPE_VOID,HB_DYN_CALLCONV_CDECL ), ;
                           HB_DYN_CTYPE_VOID }, Hb_ArrayToParams( aParams ) )

  RETURN hConcepto

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_concepto_informacionaduanera() CLASS TFacturistaLib
  LOCAL hAduana

  hAduana:= hb_DynCall( { "cfdi_concepto_informacionaduanera", ::hDLL, ;
                          hb_bitOr( HB_DYN_CTYPE_INT_UNSIGNED,HB_DYN_CALLCONV_CDECL ), ;
                          HB_DYN_CTYPE_INT_UNSIGNED } )

  RETURN hAduana

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_concepto_parte() CLASS TFacturistaLib
  LOCAL hConcepto

  hConcepto:= hb_DynCall( { "cfdi_concepto_parte", ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT_UNSIGNED,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT_UNSIGNED } )

  RETURN hConcepto

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_concepto_ComplementoConcepto() CLASS TFacturistaLib
  LOCAL hConcepto

  hConcepto:= hb_DynCall( { "cfdi_concepto_ComplementoConcepto", ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT_UNSIGNED,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT_UNSIGNED } )

  RETURN hConcepto

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_xml_cargar( cFileXML ) CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "cfdi_xml_cargar" , ::hDLL, ;
                       hb_bitOr( HB_DYN_CTYPE_VOID,HB_DYN_CALLCONV_CDECL ), ;
                       HB_DYN_CTYPE_VOID }, ::hHandle, cFileXML )

  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_xml_guardar() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "cfdi_xml_guardar" , ::hDLL, ;
                       hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                       HB_DYN_CTYPE_INT}, ::hHandle, ::cXmlSinSello )

  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_xml_validar() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "cfdi_xml_validar" , ::hDLL, ;
                       hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                       HB_DYN_CTYPE_INT} )

  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_xml_atributo() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "cfdi_xml_atributo" , ::hDLL, ;
                        hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                        HB_DYN_CTYPE_CHAR} )

  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_xml_atributo_agregar() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "cfdi_xml_atributo_agregar" , ::hDLL, ;
                       hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                       HB_DYN_CTYPE_INT} )

  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_xml_atributo_borrar() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "cfdi_xml_atributo_borrar" , ::hDLL, ;
                       hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                       HB_DYN_CTYPE_INT} )

  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD xml_node() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "xml_node" , ::hDLL, ;
                       hb_bitOr( HB_DYN_CTYPE_VOID,HB_DYN_CALLCONV_CDECL ), ;
                       HB_DYN_CTYPE_VOID } )

  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD xml_node_by_index() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "xml_node_by_index" , ::hDLL, ;
                       hb_bitOr( HB_DYN_CTYPE_VOID,HB_DYN_CALLCONV_CDECL ), ;
                       HB_DYN_CTYPE_VOID } )

  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD xml_node_by_name() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "xml_node_by_name" , ::hDLL, ;
                       hb_bitOr( HB_DYN_CTYPE_VOID,HB_DYN_CALLCONV_CDECL ), ;
                       HB_DYN_CTYPE_VOID } )

  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD xml_caller_charset() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "xml_caller_charset" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT} )
  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD xml_node_children_number() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "xml_node_children_number" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT} )
  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD xml_node_name() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "xml_node_name" , ::hDLL, ;
                       hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                       HB_DYN_CTYPE_CHAR} )
  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD xml_node_attribute() CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "xml_node_attribute" , ::hDLL, ;
                       hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                       HB_DYN_CTYPE_CHAR } )
  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_usar_cadena_original_basica( aParams ) CLASS TFacturistaLib
  LOCAL hXML

  hXML:= hb_DynCall( { "cfdi_usar_cadena_original_basica" , ::hDLL, ;
                        hb_bitOr( HB_DYN_CTYPE_VOID,HB_DYN_CALLCONV_CDECL ), ;
                        HB_DYN_CTYPE_VOID } )

  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_sellar_pkcs8() CLASS TFacturistaLib
  LOCAL hSellado, aParams

  aParams:= { ::hCFDI, ::aFileKEY, ::cFilePASSWORD, ::cFileCER, ::cXmlConSello, 0 }

  hSellado:= hb_DynCall( { "cfdi_sellar_pkcs8", ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT}, Hb_ArrayToParams(aParams) )
  RETURN hSellado

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_sellar_pem() CLASS TFacturistaLib
  LOCAL hSellado

  hSellado:= hb_DynCall( { "cfdi_sellar_pem" , ::hDLL, ;
                        hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                        HB_DYN_CTYPE_INT} )

  RETURN hSellado

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_sellar() CLASS TFacturistaLib
  LOCAL hSellado

  hSellado:= hb_DynCall( { "cfdi_sellar" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT} )
  RETURN hSellado

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_timbrar( aParams ) CLASS TFacturistaLib
  LOCAL hTimbrado

  hTimbrado:= hb_DynCall( { "cfdi_timbrar" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT} )
  RETURN hTimbrado

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_cancelar( aParams ) CLASS TFacturistaLib
  LOCAL hCancelado

  hCancelado:= hb_DynCall( { "cfdi_cancelar" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT} )

  RETURN hCancelado

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_recuperar() CLASS TFacturistaLib
  LOCAL hRecovery

  hRecovery:= hb_DynCall( { "cfdi_recuperar" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_INT,HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_INT} )

  RETURN hRecovery

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_estado_cuenta() CLASS TFacturistaLib
  LOCAL hCuenta

  hCuenta:= hb_DynCall( { "cfdi_estado_cuenta" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_CHAR } )

  RETURN hCuenta

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_error() CLASS TFacturistaLib

  ::nError := hb_DynCall( { "cfdi_error" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_CHAR} )

  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_resultado() CLASS TFacturistaLib
  LOCAL hResultado

  hResultado:= hb_DynCall( { "cfdi_resultado" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_CHAR } )

  RETURN hResultado

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_cadena_original_basica() CLASS TFacturistaLib
  LOCAL cCadenaBasica

  cCadenaBasica:= hb_DynCall( { "cfdi_cadena_original_basica" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_CHAR}, ::hCFDI )

  RETURN cCadenaBasica

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_cadena_original() CLASS TFacturistaLib

  ::cCadenaOriginal:= hb_DynCall( { "cfdi_cadena_original" , ::hDLL, ;
                                     hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                                     HB_DYN_CTYPE_CHAR}, ::hCFDI )
  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_cadena_original_sat() CLASS TFacturistaLib

  ::cCadenaTimbre:= hb_DynCall( { "cfdi_cadena_original_sat" , ::hDLL, ;
                                  hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                                  HB_DYN_CTYPE_CHAR}, ::hCFDI )

  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_uuid() CLASS TFacturistaLib

  ::cUUID:= hb_DynCall( { "cfdi_uuid" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_CHAR}, ::hCFDI )
  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_fecha_timbrado() CLASS TFacturistaLib

  ::cFechaTimbrado:= hb_DynCall( { "cfdi_fecha_timbrado" , ::hDLL, ;
                                   hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                                   HB_DYN_CTYPE_CHAR}, ::hCFDI )

  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_numero_certificado_sat() CLASS TFacturistaLib
  LOCAL cVersion, ::hDLL, hXML

  ::cCertificadoSAT:= hb_DynCall( { "cfdi_numero_certificado_sat" , ::hDLL, ;
                                    hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                                    HB_DYN_CTYPE_CHAR }, ::hCFDI )
  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_sello_cfd() CLASS TFacturistaLib

  ::cSelloCFD:= hb_DynCall( { "cfdi_sello_cfd" , ::hDLL, ;
                              hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                              HB_DYN_CTYPE_CHAR}, ::hCFDI )

  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_sello_sat() CLASS TFacturistaLib

  ::cSelloSAT:= hb_DynCall( { "cfdi_sello_sat" , ::hDLL, ;
                              hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                              HB_DYN_CTYPE_CHAR}, ::hCFDI )
  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_sello() CLASS TFacturistaLib

  ::cSello:= hb_DynCall( { "cfdi_sello" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_CHAR}, ::hCFDI )
  RETURN hXML

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_fecha() CLASS TFacturistaLib

  ::cFechaCFDI:= hb_DynCall( { "cfdi_fecha" , ::hDLL, ;
                            hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                            HB_DYN_CTYPE_CHAR }, ::hCFDI)
  RETURN Self

/*-----------------------------------------------------------------------------------------------*/
METHOD cfdi_numero_certificado() CLASS TFacturistaLib
  LOCAL cVersion, ::hDLL, hXML

  ::cCertificadoNumber:= hb_DynCall( { "cfdi_numero_certificado" , ::hDLL, ;
                                       hb_bitOr( HB_DYN_CTYPE_CHAR, HB_DYN_CALLCONV_CDECL ), ;
                                       HB_DYN_CTYPE_CHAR}, ::hCFDI )
  RETURN Self