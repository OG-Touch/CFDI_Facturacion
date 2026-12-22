/*
 * Proyecto: XaCfdi40
 * Fichero: XaCfdi40.prg
 * Descripción: Módulo de entrada a la aplicación
 * Autor:
 * Fecha: 24/01/2022
 */

#include "Xailer.ch"

#pragma begindump

#include "hbapi.h"
#include "hbapierr.h"
#include "windows.h"

typedef long  ( __cdecl * __VXML_New )                                                           ( LPSTR szVersion );
typedef void  ( __cdecl * __VXML_Free )                                                          ( long p );
typedef long  ( __cdecl * __VXML_NewWithLog )                                                    ( LPSTR szVersion, LPSTR cNombreLog );
typedef void  ( __cdecl * __VXML_SetUserInfo )                                                   ( long hXml, LPSTR szUser, LPSTR servidor );
typedef long  ( __cdecl * __VXML_ProcesaDocumento )                                              ( long hXml, LPSTR csd, LPSTR key, LPSTR keypwd, LPSTR outfile );
typedef long  ( __cdecl * __VXML_ProcesaDocumentoSSL )                                           ( long hXml, LPSTR csd, LPSTR key, LPSTR keypwd, LPSTR outfile );
typedef void  ( __cdecl * __VXML_AddCfdiRelacionados_cfdi40 )                                    ( long p, LPSTR TipoRelacion, LPSTR UUID1, LPSTR UUID2, LPSTR UUID3, LPSTR UUID4, LPSTR UUID5, LPSTR UUID6, LPSTR UUID7, LPSTR UUID8, LPSTR UUID9, LPSTR UUID10 );
typedef void  ( __cdecl * __VXML_AddCfdiRelacionado_cfdi40 )                                     ( long p, LPSTR UUID );
typedef void  ( __cdecl * __VXML_SetComprobanteInfo_cfdi40 )                                     ( long p, LPSTR Serie, LPSTR Folio, LPSTR Fecha, LPSTR FormaDePago, LPSTR CondicionesDePago, LPSTR SubTotal, LPSTR Descuento, LPSTR Moneda, LPSTR TipoCambio, LPSTR Total, LPSTR TipoDeComprobante, LPSTR MetodoDePago, LPSTR LugarExpedicion, LPSTR Confirmacion, LPSTR Exportacion );
typedef void  ( __cdecl * __VXML_SetEmisorInfo_cfdi40 )                                          ( long p, LPSTR RFC, LPSTR Nombre, LPSTR RegimenFiscal, LPSTR FacAtrAdquirente );
typedef void  ( __cdecl * __VXML_SetReceptorInfo_cfdi40 )                                        ( long p, LPSTR RFC, LPSTR Nombre, LPSTR ResidenciaFiscal, LPSTR NumRegIdTrib, LPSTR UsoCFDI, LPSTR DomicilioFiscalReceptor, LPSTR RegimenFiscalReceptor );
typedef void  ( __cdecl * __VXML_AddConceptoTraslado_cfdi40 )                                    ( long p, LPSTR Base, LPSTR Impuesto, LPSTR Tipofactor, LPSTR TasaOCuota, LPSTR Importe );
typedef void  ( __cdecl * __VXML_AddConcepto_cfdi40 )                                            ( long p, LPSTR ClaveProdServ, LPSTR NoIdentificacion, LPSTR Cantidad, LPSTR ClaveUnidad, LPSTR Unidad, LPSTR Descripcion, LPSTR ValorUnitario, LPSTR Importe, LPSTR Descuento, LPSTR ObjetoImp );
typedef void  ( __cdecl * __VXML_SetImpuestosInfo_cfdi40 )                                       ( long p, LPSTR totalImpuestosTrasladados, LPSTR totalImpuestosRetenidos );
typedef void  ( __cdecl * __VXML_AddTraslado_cfdi40 )                                            ( long p, LPSTR Impuesto, LPSTR TipoFactor, LPSTR TasaOCuota, LPSTR Importe, LPSTR Base );
typedef LPSTR ( __cdecl * __VXML_GetValue )                                                      ( long hXml, long value );
typedef void  ( __cdecl * __VXML_SetLogFile )                                                    ( long p, LPSTR NombreLog );
typedef void  ( __cdecl * __VXML_SetInformacionGlobal_cfdi40 )                                   ( long p, LPSTR Periodicidad, LPSTR Meses, LPSTR year );
typedef void  ( __cdecl * __VXML_SetPagos20 )                                                    ( long p, LPSTR TotalRetencionesIVA, LPSTR TotalRetencionesISR, LPSTR TotalRetencionesIEPS, LPSTR TotalTrasladosBaseIVA16, LPSTR TotalTrasladosImpuestoIVA16, LPSTR TotalTrasladosBaseIVA8, LPSTR TotalTrasladosImpuestoIVA8, LPSTR TotalTrasladosBaseIVA0, LPSTR TotalTrasladosImpuestoIVA0, LPSTR TotalTrasladosBaseIVAExento, LPSTR MontoTotalPagos );
typedef void  ( __cdecl * __VXML_Pagos20AddPago )                                                ( long p, LPSTR FechaPago, LPSTR FormaDePagoP, LPSTR MonedaP, LPSTR TipoCambioP, LPSTR Monto, LPSTR NumOperacion, LPSTR RfcEmisorCtaOrd, LPSTR NomBancoOrdExt, LPSTR CtaOrdenante, LPSTR RfcEmisorCtaBen, LPSTR CtaBeneficiario, LPSTR TipoCadPago, LPSTR CertPago, LPSTR CadPago, LPSTR SelloPago );
typedef void  ( __cdecl * __VXML_Pagos20AddPagoDoctoRelacionado )                                ( long p, LPSTR idDocumento, LPSTR Serie, LPSTR Folio, LPSTR MonedadDR, LPSTR EquivalenciaDR, LPSTR NumParcialidad, LPSTR ImpSaldoAnt, LPSTR ImpPagado, LPSTR ImpSaldoInsoluto, LPSTR ObjetoImpDR );
typedef void  ( __cdecl * __VXML_Pagos20AddPagoDoctoRelacionadoRetencionDR )                     ( long p, LPSTR BaseDR, LPSTR ImpuestoDR, LPSTR TipoFactorDR, LPSTR TasaOCuotaDR, LPSTR ImporteDR );
typedef void  ( __cdecl * __VXML_Pagos20AddPagoDoctoRelacionadoTrasladoDR )                      ( long p, LPSTR BaseDR, LPSTR ImpuestoDR, LPSTR TipoFactorDR, LPSTR TasaOCuotaDR, LPSTR ImporteDR );
typedef void  ( __cdecl * __VXML_Pagos20AddPagoImpuestosPRetencionP )                            ( long p, LPSTR ImpuestoP, LPSTR ImporteP );
typedef void  ( __cdecl * __VXML_Pagos20AddPagoImpuestosPTrasladoP )                             ( long p, LPSTR BaseP, LPSTR ImpuestoP, LPSTR TipoFactorP, LPSTR TasaOCuotaP, LPSTR ImporteP );
typedef void  ( __cdecl * __VXML_SetNomina12 )                                                   ( long p, LPSTR TipoNomina, LPSTR FechaPago, LPSTR FechaInicialPago, LPSTR FechaFinalPago, LPSTR NumDiasPagados, LPSTR TotalPercepciones, LPSTR TotalDeduciones, LPSTR TotalOtrosPagos );
typedef void  ( __cdecl * __VXML_Nomina12SetEmisor )                                             ( long p, LPSTR Curp, LPSTR RegistroPatronal, LPSTR RfcPatronOrigen, LPSTR OrigenRecurso, LPSTR MontoRecursoPropio );
typedef void  ( __cdecl * __VXML_Nomina12SetReceptor )                                           ( long p, LPSTR Curp, LPSTR NumSeguridadSocial, LPSTR FechaInicioRelLaboral, LPSTR Antiguedad, LPSTR TipoContrato, LPSTR Sindicalizado, LPSTR TipoJornada, LPSTR TipoRegimen, LPSTR NumEmpleado, LPSTR Departamento, LPSTR Puesto, LPSTR RiesgoPuesto, LPSTR PeriodicidadPago, LPSTR Banco, LPSTR CuentaBancaria, LPSTR SalarioBaseCotApor, LPSTR SalarioDiarioIntegrado, LPSTR ClaveEntFec );
typedef void  ( __cdecl * __VXML_Nomina12SetPercepciones )                                       ( long p, LPSTR TotalSueldos, LPSTR TotalSeparacionIndeminizacion, LPSTR TotalJubilacionPensionRetiro, LPSTR TotalGravado, LPSTR TotalExento );typedef void ( __cdecl * __VXML_Nomina12AddPercepcion ) ( long p, LPSTR TipoPercepcion, LPSTR Clave, LPSTR Concepto, LPSTR ImporteGravado, LPSTR ImporteExento, LPSTR Dias, LPSTR TipoHoras, LPSTR HorasExtra, LPSTR ImportePagado, LPSTR ValorMercado, LPSTR PrecioAlOtorgarse );
typedef void  ( __cdecl * __VXML_Nomina12AddPercepcion )                                         ( long p, LPSTR TipoPercepcion, LPSTR Clave, LPSTR Concepto, LPSTR ImporteGravado, LPSTR ImporteExento, LPSTR Dias, LPSTR TipoHoras, LPSTR HorasExtra, LPSTR ImportePagado, LPSTR ValorMercado, LPSTR PrecioAlOtorgarse );
typedef void  ( __cdecl * __VXML_Nomina12SetDeducciones )                                        ( long p, LPSTR TotalOtrasDeducciones, LPSTR TotalImpuestosRetenidos );
typedef void  ( __cdecl * __VXML_Nomina12AddDeduccion )                                          ( long p, LPSTR TipoDeduccion, LPSTR Clave, LPSTR Concepto, LPSTR Importe );
typedef void  ( __cdecl * __VXML_Nomina12AddOtroPago )                                           ( long p, LPSTR TipoOtroPago, LPSTR Clave, LPSTR Concepto, LPSTR Importe, LPSTR SubsidioCausado, LPSTR SaldoAFavor, LPSTR Year, LPSTR RemanenteSalFav );
typedef void  ( __cdecl * __VXML_Nomina12AddIncapacidad )                                        ( long p, LPSTR DiasIncapacidad, LPSTR TipoIncapacidad, LPSTR Importe );
typedef void  ( __cdecl * __VXML_Nomina12AddSubContratacion )                                    ( long p, LPSTR RfcLabora, LPSTR PorcentajeTiempo );
typedef void  ( __cdecl * __VXML_Nomina12SetJubilacionPensionRetiro )                            ( long p, LPSTR TotalUnaExhibicion, LPSTR TotalParcialidad, LPSTR MontoDiario, LPSTR IngresoAcumulable, LPSTR IngresoNoAcumulable );
typedef void  ( __cdecl * __VXML_Nomina12SetSeparacionIndemnizacion )                            ( long p, LPSTR TotalPagado, LPSTR NumAnosServicio, LPSTR UltimoSueldoMensOrd, LPSTR IngresoAcumulable, LPSTR IngresoNoAcumulable );
typedef long  ( __cdecl * __VXML_SetCartaPorte31 )                                               ( long p, LPSTR IdCCP, LPSTR TranspInternac, LPSTR EntradaSalidaMerc, LPSTR PaisOrigenDestino, LPSTR ViaEntradaSalida, LPSTR TotalDistRec, LPSTR RegistroITSMO, LPSTR UbicacionPoloOrigen, LPSTR UbicacionPoloDestino );
typedef void  ( __cdecl * __VXML_CartaPorte31AddRegimenAduanero )                                ( long p, LPSTR RegimenAduanero01, LPSTR RegimenAduanero02, LPSTR RegimenAduanero03, LPSTR RegimenAduanero04, LPSTR RegimenAduanero05, LPSTR RegimenAduanero06, LPSTR RegimenAduanero07, LPSTR RegimenAduanero08, LPSTR RegimenAduanero09, LPSTR RegimenAduanero10 );
typedef void  ( __cdecl * __VXML_CartaPorte31AddUbicacion )                                      ( long p, LPSTR TipoUbicacion, LPSTR IDUbicacion, LPSTR RFCRemitenteDestinatario, LPSTR NombreRemitenteDestinatario, LPSTR NumRegIdTrib, LPSTR ResidenciaFiscal, LPSTR NumEstacion, LPSTR NombreEstacion, LPSTR NavegacionTrafico, LPSTR FechaHoraSalidaLlegada, LPSTR TipoEstacion, LPSTR DistanciaRecorrida, LPSTR Calle, LPSTR NumeroExterior, LPSTR NumeroInterior, LPSTR Colonia, LPSTR Localidad, LPSTR Referencia, LPSTR Municipio, LPSTR Estado, LPSTR Pais, LPSTR CodigoPostal );
typedef void  ( __cdecl * __VXML_CartaPorte31SetMercancias )                                     ( long p, LPSTR PesoBrutoTotal, LPSTR UnidadPeso, LPSTR PesoNetoTotal, LPSTR NumTotalMercancias, LPSTR CargoPorTasacion, LPSTR LogisticaInversaRecoleccionDevolucion );
typedef void  ( __cdecl * __VXML_CartaPorte31AddMercancia )                                      ( long p, LPSTR BienesTransp, LPSTR ClaveSTCC, LPSTR Descripcion, LPSTR Cantidad, LPSTR ClaveUnidad, LPSTR Unidad, LPSTR Dimensiones, LPSTR MaterialPeligroso, LPSTR CveMaterialPeligroso, LPSTR Embalaje, LPSTR DescripEmbalaje, LPSTR SectorCOFEPRIS, LPSTR NombreIngredienteActivo, LPSTR NomQuimico, LPSTR DenominacionGenericaProd, LPSTR DenominacionDistintivaProd, LPSTR Fabricante, LPSTR FechaCaducidad, LPSTR LoteMedicamento, LPSTR FormaFarmaceutica, LPSTR CondicionesEspTransp, LPSTR RegistroSanitarioFolioAutorizacion, LPSTR PermisoImportacion, LPSTR FolioImpoVUCEM, LPSTR NumCAS, LPSTR RazonSocialEmpImp, LPSTR NumRegSanPlagCOFEPRIS, LPSTR DatosFabricante, LPSTR DatosFormulador, LPSTR DatosMaquilador, LPSTR UsoAutorizado, LPSTR PesoEnKg, LPSTR ValorMercancia, LPSTR Moneda, LPSTR FraccionArancelaria, LPSTR UUIDComercioExt, LPSTR TipoMateria, LPSTR DescripcionMateria );
typedef void  ( __cdecl * __VXML_CartaPorte31AddMercanciaParcial1 )                              ( long p, LPSTR BienesTransp, LPSTR ClaveSTCC, LPSTR Descripcion, LPSTR Cantidad, LPSTR ClaveUnidad, LPSTR Unidad, LPSTR Dimensiones, LPSTR MaterialPeligroso, LPSTR CveMaterialPeligroso, LPSTR Embalaje, LPSTR DescripEmbalaje, LPSTR PesoEnKg, LPSTR ValorMercancia, LPSTR Moneda, LPSTR FraccionArancelaria, LPSTR UUIDComercioExt, LPSTR TipoMateria, LPSTR DescripcionMateria );
typedef void  ( __cdecl * __VXML_CartaPorte31AddMercanciaParcial2 )                              ( long p, LPSTR SectorCOFEPRIS, LPSTR NombreIngredienteActivo, LPSTR NomQuimico, LPSTR DenominacionGenericaProd, LPSTR DenominacionDistintivaProd, LPSTR Fabricante, LPSTR FechaCaducidad, LPSTR LoteMedicamento, LPSTR FormaFarmaceutica, LPSTR CondicionesEspTransp, LPSTR RegistroSanitarioFolioAutorizacion, LPSTR PermisoImportacion, LPSTR FolioImpoVUCEM, LPSTR NumCAS, LPSTR RazonSocialEmpImp, LPSTR NumRegSanPlagCOFEPRIS, LPSTR DatosFabricante, LPSTR DatosFormulador, LPSTR DatosMaquilador, LPSTR UsoAutorizado );
typedef void  ( __cdecl * __VXML_CartaPorte31AddMercanciaDocumentacionAduanera )                 ( long p, LPSTR TipoDocumento, LPSTR NumPedimento, LPSTR IdentDocAduanero, LPSTR RFCImpo );
typedef void  ( __cdecl * __VXML_CartaPorte31AddMercanciaGuiasIdentificacion )                   ( long p, LPSTR NumeroGuiaIdentificacion, LPSTR DescripGuiaIdentificacion, LPSTR PesoGuiaIdentificacion );
typedef void  ( __cdecl * __VXML_CartaPorte31AddMercanciaCantidadTransporta )                    ( long p, LPSTR Cantidad, LPSTR IDOrigen, LPSTR IDDestino, LPSTR CvesTransporte );
typedef void  ( __cdecl * __VXML_CartaPorte31SetDetalleMercancia )                               ( long p, LPSTR UnidadPesoMerc, LPSTR PesoBruto, LPSTR PesoNeto, LPSTR PesoTara, LPSTR NumPiezas );
typedef void  ( __cdecl * __VXML_CartaPorte31SetMercanciasAutotransporte )                       ( long p, LPSTR PermSCT, LPSTR NumPermisoSCT, LPSTR ConfigVehicular, LPSTR PesoBrutoVehicular, LPSTR PlacaVM, LPSTR AnioModeloVM, LPSTR AseguraRespCivil, LPSTR PolizaRespCivil, LPSTR AseguraMedAmbiente, LPSTR PolizaMedAmbiente, LPSTR AseguraCarga, LPSTR PolizaCarga, LPSTR PrimaSeguro, LPSTR SubTipoRem1, LPSTR Placa1, LPSTR SubTipoRem2, LPSTR Placa2 );
typedef void  ( __cdecl * __VXML_CartaPorte31SetMercanciasTransporteMaritimo )                   ( long p, LPSTR PermSCT, LPSTR NumPermisoSCT, LPSTR NombreAseg, LPSTR NumPolizaSeguro, LPSTR TipoEmbarcacion, LPSTR Matricula, LPSTR NumeroOMI, LPSTR AnioEmbarcacion, LPSTR NombreEmbarc, LPSTR NacionalidadEmbarc, LPSTR UnidadesDeArqBruto, LPSTR TipoCarga, LPSTR Eslora, LPSTR Manga, LPSTR Calado, LPSTR Puntal, LPSTR LineaNaviera, LPSTR NombreAgenteNaviero, LPSTR NumAutorizacionNaviero, LPSTR NumViaje, LPSTR NumConocEmbarc, LPSTR PermisoTempNavegacion );
typedef void  ( __cdecl * __VXML_CartaPorte31AddMercanciasTransporteMaritimoContenedor )         ( long p, LPSTR TipoContenedor, LPSTR MatriculaContenedor, LPSTR NumPrecinto, LPSTR IdCCPRelacionado, LPSTR PlacaVMCCP, LPSTR FechaCertificacionCCP, LPSTR SubTipoRemCCP1, LPSTR PlacaCCP1, LPSTR SubTipoRemCCP2, LPSTR PlacaCCP2 );
typedef void  ( __cdecl * __VXML_CartaPorte30SetMercanciasTransporteAereo )                      ( long p, LPSTR PermSCT, LPSTR NumPermisoSCT, LPSTR MatriculaAeronave, LPSTR NombreAseg, LPSTR NumPolizaSeguro, LPSTR NumeroGuia, LPSTR LugarContrato, LPSTR CodigoTransportista, LPSTR RFCEmbarcador, LPSTR NumRegIdTribEmbarc, LPSTR ResidenciaFiscalEmbarc, LPSTR NombreEmbarcador );
typedef void  ( __cdecl * __VXML_CartaPorte31SetMercanciasTransporteFerroviario )                ( long p, LPSTR TipoDeServicio, LPSTR TipoDeTrafico, LPSTR NombreAseg, LPSTR NumPolizaSeguro, LPSTR TipoDerechoDePaso, LPSTR KilometrajePagado, LPSTR TipoCarro, LPSTR MatriculaCarro, LPSTR GuiaCarro, LPSTR ToneladasNetasCarro, LPSTR TipoContenedor, LPSTR PesoContenedorVacio, LPSTR PesoNetoMercancia );
typedef void  ( __cdecl * __VXML_CartaPorte31AddMercanciasTransporteFerroviarioDerechosDePaso )  ( long p, LPSTR TipoDerechoDePaso, LPSTR KilometrajePagado );
typedef void  ( __cdecl * __VXML_CartaPorte31AddMercanciasTransporteFerroviarioCarro )           ( long p, LPSTR TipoCarro, LPSTR MatriculaCarro, LPSTR GuiaCarro, LPSTR ToneladasNetasCarro, LPSTR TipoContenedor, LPSTR PesoContenedorVacio, LPSTR PesoNetoMercancia );
typedef void  ( __cdecl * __VXML_CartaPorte30AddMercanciasTransporteFerroviarioCarroContenedor ) ( long p, LPSTR TipoContenedor, LPSTR PesoContenedorVacio, LPSTR PesoNetoMercancia );
typedef void  ( __cdecl * __VXML_CartaPorte31AddFiguraTransporteTiposFigura )                    ( long p, LPSTR TipoFigura, LPSTR RFCFigura, LPSTR NumLicencia, LPSTR NombreFigura, LPSTR NumRegIdTribFigura, LPSTR ResidenciaFiscalFigura, LPSTR ParteTransporte, LPSTR Calle, LPSTR NumeroExterior, LPSTR NumeroInterior, LPSTR Colonia, LPSTR Localidad, LPSTR Referencia, LPSTR Municipio, LPSTR Estado, LPSTR Pais, LPSTR CodigoPostal );
typedef void  ( __cdecl * __VXML_CartaPorte31AddFiguraTransporteTiposFiguraPartesTransporte )    ( long p, LPSTR ParteTransporte );

typedef void ( __cdecl * __VXML_ConsultaEstadoCFDI ) ( LPSTR RFCEmisor, LPSTR RFCReceptor, LPSTR Total, LPSTR UUID, LPSTR OutLog );
typedef long ( __cdecl * __VXML_CancelaCFDI2022 ) ( LPSTR szUsuario, LPSTR szRfcEmisor, LPSTR szMotivo, LPSTR szUuid, LPSTR szFolioSust, LPSTR szCert, LPSTR szKey, LPSTR szPwd, LPSTR szServer, LPSTR szResult, LPSTR szLog );
typedef long ( __cdecl * __VXML_RecuperaAcuseCancelacion ) ( LPSTR szUsuario, LPSTR szRfcEmisor, LPSTR szUuid, LPSTR szResult, LPSTR szXMLAcuse, LPSTR szLog, LPSTR szReserved );
typedef void ( __cdecl * __VXML_AddConceptoRetencion_Cfdi40 ) ( long hXml, LPSTR Base, LPSTR Impuesto, LPSTR TipoFactor, LPSTR TasaOCuota, LPSTR Importe );
typedef void ( __cdecl * __VXML_SetLeyendasFiscales10 ) ( long hXml, LPSTR DisposicionFiscal, LPSTR Norma, LPSTR TextoLeyenda );
typedef void ( __cdecl * __VXML_ConsultaEstadoCFDI ) ( LPSTR RFCEmisor, LPSTR RFCReceptor, LPSTR Total, LPSTR UUID, LPSTR OutLog );
typedef void ( __cdecl * __VXML_AddRetencion_Cfdi40 ) ( long hXml, LPSTR Impuesto, LPSTR Importe );
typedef void ( __cdecl * __VXML_AddConceptoCuentaPredial_cfdi40 ) ( long hXml, LPSTR numero );
typedef void ( __cdecl * __VXML_AddComplemento_cfdi40 ) ( long hXml, LPSTR complementoXml );


HB_FUNC ( VXML_ADDCOMPLEMENTO_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_AddComplemento_cfdi40 VXML_AddComplemento_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_AddComplemento_cfdi40 = (__VXML_AddComplemento_cfdi40) GetProcAddress(hLib, "VXML_AddComplemento_cfdi40");
   VXML_AddComplemento_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2));
}

HB_FUNC ( VXML_CONSULTAESTADOCFDI )
{
   HINSTANCE hLib;
   __VXML_ConsultaEstadoCFDI VXML_ConsultaEstadoCFDI;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_ConsultaEstadoCFDI = (__VXML_ConsultaEstadoCFDI) GetProcAddress(hLib, "VXML_ConsultaEstadoCFDI");
   VXML_ConsultaEstadoCFDI((LPSTR) hb_parc(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5));
}

HB_FUNC ( VXML_ADDCONCEPTOCUENTAPREDIAL_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_AddConceptoCuentaPredial_cfdi40 VXML_AddConceptoCuentaPredial_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_AddConceptoCuentaPredial_cfdi40 = (__VXML_AddConceptoCuentaPredial_cfdi40) GetProcAddress(hLib, "VXML_AddConceptoCuentaPredial_cfdi40");
   VXML_AddConceptoCuentaPredial_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2));
}

HB_FUNC ( VXML_ADDRETENCION_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_AddRetencion_Cfdi40 VXML_AddRetencion_Cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_AddRetencion_Cfdi40 = (__VXML_AddRetencion_Cfdi40) GetProcAddress(hLib, "VXML_AddRetencion_cfdi40");
   if( VXML_AddRetencion_Cfdi40 == NULL )
   {
      hb_errRT_BASE( EG_ARG, 3012, "VXML_x86.dll no tiene VXML_AddRetencion_cfdi40", HB_ERR_FUNCNAME, 0 );
      return;
   }
   VXML_AddRetencion_Cfdi40(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3));
}

HB_FUNC ( VXML_ADDCONCEPTORETENCION_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_AddConceptoRetencion_Cfdi40 VXML_AddConceptoRetencion_Cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_AddConceptoRetencion_Cfdi40 = (__VXML_AddConceptoRetencion_Cfdi40) GetProcAddress(hLib, "VXML_AddConceptoRetencion_cfdi40");
   // La DLL exporta "_cfdi40" (minuscula); con "_Cfdi40" GetProcAddress daba NULL y GPF.
   if( VXML_AddConceptoRetencion_Cfdi40 == NULL )
   {
      hb_errRT_BASE( EG_ARG, 3012, "VXML_x86.dll no tiene VXML_AddConceptoRetencion_cfdi40", HB_ERR_FUNCNAME, 0 );
      return;
   }
   VXML_AddConceptoRetencion_Cfdi40(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6));
}

HB_FUNC ( VXML_CANCELACFDI2022 )
{
   HINSTANCE hLib;
   __VXML_CancelaCFDI2022 VXML_CancelaCFDI2022;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CancelaCFDI2022 = (__VXML_CancelaCFDI2022) GetProcAddress(hLib, "VXML_CancelaCFDI2022");
   hb_retnl( VXML_CancelaCFDI2022((LPSTR) hb_parc(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11)));
}

// Descarga el acuse de una cancelacion ya hecha (despues del 202) y lo deja en szXMLAcuse.
// Parametros: usuario PAC, RFC emisor, UUID, archivo de resultado (.INI), archivo del acuse (.XML),
// bitacora, reservado (""). Si la DLL no trae la funcion regresa -1 (no truena: el acuse es opcional).
HB_FUNC ( VXML_RECUPERAACUSECANCELACION )
{
   HINSTANCE hLib;
   __VXML_RecuperaAcuseCancelacion VXML_RecuperaAcuseCancelacion;
   hLib = LoadLibrary( "VXML_x86.dll" );
   if( hLib == NULL )
   {
      hb_retnl( -1 );
      return;
   }
   VXML_RecuperaAcuseCancelacion = (__VXML_RecuperaAcuseCancelacion) GetProcAddress(hLib, "VXML_RecuperaAcuseCancelacion");
   if( VXML_RecuperaAcuseCancelacion == NULL )
   {
      hb_retnl( -1 );
      return;
   }
   hb_retnl( VXML_RecuperaAcuseCancelacion((LPSTR) hb_parcx(1), (LPSTR) hb_parcx(2), (LPSTR) hb_parcx(3), (LPSTR) hb_parcx(4), (LPSTR) hb_parcx(5), (LPSTR) hb_parcx(6), (LPSTR) hb_parcx(7)) );
}

HB_FUNC ( VXML_SETLEYENDASFISCALES10 )
{
   HINSTANCE hLib;
   __VXML_SetLeyendasFiscales10 VXML_SetLeyendasFiscales10;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_SetLeyendasFiscales10 = (__VXML_SetLeyendasFiscales10) GetProcAddress(hLib, "VXML_SetLeyendasFiscales10");
   VXML_SetLeyendasFiscales10(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4));
}


HB_FUNC ( VXML_CARTAPORTE31ADDFIGURATRANSPORTETIPOSFIGURAPARTESTRANSPORTE )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddFiguraTransporteTiposFiguraPartesTransporte VXML_CartaPorte31AddFiguraTransporteTiposFiguraPartesTransporte;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddFiguraTransporteTiposFiguraPartesTransporte = (__VXML_CartaPorte31AddFiguraTransporteTiposFiguraPartesTransporte) GetProcAddress(hLib, "VXML_CartaPorte31AddFiguraTransporteTiposFiguraPartesTransporte");
   VXML_CartaPorte31AddFiguraTransporteTiposFiguraPartesTransporte(hb_parnl(1), (LPSTR) hb_parc(2));
}

HB_FUNC ( VXML_CARTAPORTE31ADDFIGURATRANSPORTETIPOSFIGURA )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddFiguraTransporteTiposFigura VXML_CartaPorte31AddFiguraTransporteTiposFigura;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddFiguraTransporteTiposFigura = (__VXML_CartaPorte31AddFiguraTransporteTiposFigura) GetProcAddress(hLib, "VXML_CartaPorte31AddFiguraTransporteTiposFigura");
   VXML_CartaPorte31AddFiguraTransporteTiposFigura(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13), (LPSTR) hb_parc(14), (LPSTR) hb_parc(15), (LPSTR) hb_parc(16), (LPSTR) hb_parc(17), (LPSTR) hb_parc(18));
}

HB_FUNC ( VXML_CARTAPORTE30ADDMERCANCIASTRANSPORTEFERROVIARIOCARROCONTENEDOR )
{
   HINSTANCE hLib;
   __VXML_CartaPorte30AddMercanciasTransporteFerroviarioCarroContenedor VXML_CartaPorte30AddMercanciasTransporteFerroviarioCarroContenedor;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte30AddMercanciasTransporteFerroviarioCarroContenedor = (__VXML_CartaPorte30AddMercanciasTransporteFerroviarioCarroContenedor) GetProcAddress(hLib, "VXML_CartaPorte30AddMercanciasTransporteFerroviarioCarroContenedor");
   VXML_CartaPorte30AddMercanciasTransporteFerroviarioCarroContenedor(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4));
}
HB_FUNC ( VXML_CARTAPORTE31ADDMERCANCIASTRANSPORTEFERROVIARIOCARRO )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddMercanciasTransporteFerroviarioCarro VXML_CartaPorte31AddMercanciasTransporteFerroviarioCarro;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddMercanciasTransporteFerroviarioCarro = (__VXML_CartaPorte31AddMercanciasTransporteFerroviarioCarro) GetProcAddress(hLib, "VXML_CartaPorte31AddMercanciasTransporteFerroviarioCarro");
   VXML_CartaPorte31AddMercanciasTransporteFerroviarioCarro(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8));
}

HB_FUNC ( VXML_CARTAPORTE31ADDMERCANCIASTRANSPORTEFERROVIARIODERECHOSDEPASO )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddMercanciasTransporteFerroviarioDerechosDePaso VXML_CartaPorte31AddMercanciasTransporteFerroviarioDerechosDePaso;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddMercanciasTransporteFerroviarioDerechosDePaso = (__VXML_CartaPorte31AddMercanciasTransporteFerroviarioDerechosDePaso) GetProcAddress(hLib, "VXML_CartaPorte31AddMercanciasTransporteFerroviarioDerechosDePaso");
   VXML_CartaPorte31AddMercanciasTransporteFerroviarioDerechosDePaso(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3));
}

HB_FUNC ( VXML_CARTAPORTE31SETMERCANCIASTRANSPORTEFERROVIARIO )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31SetMercanciasTransporteFerroviario VXML_CartaPorte31SetMercanciasTransporteFerroviario;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31SetMercanciasTransporteFerroviario = (__VXML_CartaPorte31SetMercanciasTransporteFerroviario) GetProcAddress(hLib, "VXML_CartaPorte31SetMercanciasTransporteFerroviario");
   VXML_CartaPorte31SetMercanciasTransporteFerroviario(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13), (LPSTR) hb_parc(14));
}

HB_FUNC ( VXML_CARTAPORTE30SETMERCANCIASTRANSPORTEAEREO )
{
   HINSTANCE hLib;
   __VXML_CartaPorte30SetMercanciasTransporteAereo VXML_CartaPorte30SetMercanciasTransporteAereo;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte30SetMercanciasTransporteAereo = (__VXML_CartaPorte30SetMercanciasTransporteAereo) GetProcAddress(hLib, "VXML_CartaPorte30SetMercanciasTransporteAereo");
   VXML_CartaPorte30SetMercanciasTransporteAereo(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13));
}

HB_FUNC ( VXML_CARTAPORTE31ADDMERCANCIASTRANSPORTEMARITIMOCONTENEDOR )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddMercanciasTransporteMaritimoContenedor VXML_CartaPorte31AddMercanciasTransporteMaritimoContenedor;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddMercanciasTransporteMaritimoContenedor = (__VXML_CartaPorte31AddMercanciasTransporteMaritimoContenedor) GetProcAddress(hLib, "VXML_CartaPorte31AddMercanciasTransporteMaritimoContenedor");
   VXML_CartaPorte31AddMercanciasTransporteMaritimoContenedor(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11));
}

HB_FUNC ( VXML_CARTAPORTE31SETMERCANCIASTRANSPORTEMARITIMO )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31SetMercanciasTransporteMaritimo VXML_CartaPorte31SetMercanciasTransporteMaritimo;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31SetMercanciasTransporteMaritimo = (__VXML_CartaPorte31SetMercanciasTransporteMaritimo) GetProcAddress(hLib, "VXML_CartaPorte31SetMercanciasTransporteMaritimo");
   VXML_CartaPorte31SetMercanciasTransporteMaritimo(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13), (LPSTR) hb_parc(14), (LPSTR) hb_parc(15), (LPSTR) hb_parc(16), (LPSTR) hb_parc(17), (LPSTR) hb_parc(18), (LPSTR) hb_parc(19), (LPSTR) hb_parc(20), (LPSTR) hb_parc(21), (LPSTR) hb_parc(22), (LPSTR) hb_parc(23));
}

HB_FUNC ( VXML_CARTAPORTE31SETMERCANCIASAUTOTRANSPORTE )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31SetMercanciasAutotransporte VXML_CartaPorte31SetMercanciasAutotransporte;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31SetMercanciasAutotransporte = (__VXML_CartaPorte31SetMercanciasAutotransporte) GetProcAddress(hLib, "VXML_CartaPorte31SetMercanciasAutotransporte");
   VXML_CartaPorte31SetMercanciasAutotransporte(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13), (LPSTR) hb_parc(14), (LPSTR) hb_parc(15), (LPSTR) hb_parc(16), (LPSTR) hb_parc(17), (LPSTR) hb_parc(18));
}

HB_FUNC ( VXML_CARTAPORTE31SETDETALLEMERCANCIA )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31SetDetalleMercancia VXML_CartaPorte31SetDetalleMercancia;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31SetDetalleMercancia = (__VXML_CartaPorte31SetDetalleMercancia) GetProcAddress(hLib, "VXML_CartaPorte31SetDetalleMercancia");
   VXML_CartaPorte31SetDetalleMercancia(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6));
}

HB_FUNC ( VXML_CARTAPORTE31ADDMERCANCIACANTIDADTRANSPORTA )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddMercanciaCantidadTransporta VXML_CartaPorte31AddMercanciaCantidadTransporta;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddMercanciaCantidadTransporta = (__VXML_CartaPorte31AddMercanciaCantidadTransporta) GetProcAddress(hLib, "VXML_CartaPorte31AddMercanciaCantidadTransporta");
   VXML_CartaPorte31AddMercanciaCantidadTransporta(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5));
}

HB_FUNC ( VXML_CARTAPORTE31ADDMERCANCIAGUIASIDENTIFICACION )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddMercanciaGuiasIdentificacion VXML_CartaPorte31AddMercanciaGuiasIdentificacion;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddMercanciaGuiasIdentificacion = (__VXML_CartaPorte31AddMercanciaGuiasIdentificacion) GetProcAddress(hLib, "VXML_CartaPorte31AddMercanciaGuiasIdentificacion");
   VXML_CartaPorte31AddMercanciaGuiasIdentificacion(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4));
}

HB_FUNC ( VXML_CARTAPORTE31ADDMERCANCIADOCUMENTACIONADUANERA )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddMercanciaDocumentacionAduanera VXML_CartaPorte31AddMercanciaDocumentacionAduanera;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddMercanciaDocumentacionAduanera = (__VXML_CartaPorte31AddMercanciaDocumentacionAduanera) GetProcAddress(hLib, "VXML_CartaPorte31AddMercanciaDocumentacionAduanera");
   VXML_CartaPorte31AddMercanciaDocumentacionAduanera(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5));
}

HB_FUNC ( VXML_CARTAPORTE31ADDMERCANCIAPARCIAL2 )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddMercanciaParcial2 VXML_CartaPorte31AddMercanciaParcial2;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddMercanciaParcial2 = (__VXML_CartaPorte31AddMercanciaParcial2) GetProcAddress(hLib, "VXML_CartaPorte31AddMercanciaParcial2");
   VXML_CartaPorte31AddMercanciaParcial2(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13), (LPSTR) hb_parc(14), (LPSTR) hb_parc(15), (LPSTR) hb_parc(16), (LPSTR) hb_parc(17), (LPSTR) hb_parc(18), (LPSTR) hb_parc(19), (LPSTR) hb_parc(20), (LPSTR) hb_parc(21));
}

HB_FUNC ( VXML_CARTAPORTE31ADDMERCANCIAPARCIAL1 )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddMercanciaParcial1 VXML_CartaPorte31AddMercanciaParcial1;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddMercanciaParcial1 = (__VXML_CartaPorte31AddMercanciaParcial1) GetProcAddress(hLib, "VXML_CartaPorte31AddMercanciaParcial1");
   VXML_CartaPorte31AddMercanciaParcial1(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13), (LPSTR) hb_parc(14), (LPSTR) hb_parc(15), (LPSTR) hb_parc(16), (LPSTR) hb_parc(17), (LPSTR) hb_parc(18), (LPSTR) hb_parc(19));
}
HB_FUNC ( VXML_CARTAPORTE31ADDMERCANCIA )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddMercancia VXML_CartaPorte31AddMercancia;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddMercancia = (__VXML_CartaPorte31AddMercancia) GetProcAddress(hLib, "VXML_CartaPorte31AddMercancia");
   VXML_CartaPorte31AddMercancia(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13), (LPSTR) hb_parc(14), (LPSTR) hb_parc(15), (LPSTR) hb_parc(16), (LPSTR) hb_parc(17), (LPSTR) hb_parc(18), (LPSTR) hb_parc(19), (LPSTR) hb_parc(20), (LPSTR) hb_parc(21), (LPSTR) hb_parc(22), (LPSTR) hb_parc(23), (LPSTR) hb_parc(24), (LPSTR) hb_parc(25), (LPSTR) hb_parc(26), (LPSTR) hb_parc(27), (LPSTR) hb_parc(28), (LPSTR) hb_parc(29), (LPSTR) hb_parc(30), (LPSTR) hb_parc(31), (LPSTR) hb_parc(32), (LPSTR) hb_parc(33), (LPSTR) hb_parc(34), (LPSTR) hb_parc(35), (LPSTR) hb_parc(36), (LPSTR) hb_parc(37), (LPSTR) hb_parc(38), (LPSTR) hb_parc(39));
}

HB_FUNC ( VXML_CARTAPORTE31SETMERCANCIAS )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31SetMercancias VXML_CartaPorte31SetMercancias;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31SetMercancias = (__VXML_CartaPorte31SetMercancias) GetProcAddress(hLib, "VXML_CartaPorte31SetMercancias");
   VXML_CartaPorte31SetMercancias(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7));
}

HB_FUNC ( VXML_CARTAPORTE31ADDUBICACION )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddUbicacion VXML_CartaPorte31AddUbicacion;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddUbicacion = (__VXML_CartaPorte31AddUbicacion) GetProcAddress(hLib, "VXML_CartaPorte31AddUbicacion");
   VXML_CartaPorte31AddUbicacion(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13), (LPSTR) hb_parc(14), (LPSTR) hb_parc(15), (LPSTR) hb_parc(16), (LPSTR) hb_parc(17), (LPSTR) hb_parc(18), (LPSTR) hb_parc(19), (LPSTR) hb_parc(20), (LPSTR) hb_parc(21), (LPSTR) hb_parc(22), (LPSTR) hb_parc(23));
}

HB_FUNC ( VXML_CARTAPORTE31ADDREGIMENADUANERO )
{
   HINSTANCE hLib;
   __VXML_CartaPorte31AddRegimenAduanero VXML_CartaPorte31AddRegimenAduanero;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_CartaPorte31AddRegimenAduanero = (__VXML_CartaPorte31AddRegimenAduanero) GetProcAddress(hLib, "VXML_CartaPorte31AddRegimenAduanero");
   VXML_CartaPorte31AddRegimenAduanero(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11));
}

HB_FUNC ( VXML_SETCARTAPORTE31 )
{
   HINSTANCE hLib;
   __VXML_SetCartaPorte31 VXML_SetCartaPorte31;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_SetCartaPorte31 = (__VXML_SetCartaPorte31) GetProcAddress(hLib, "VXML_SetCartaPorte31");
   hb_retnl( VXML_SetCartaPorte31(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10)));
}

HB_FUNC ( VXML_NOMINA12SETSEPARACIONINDEMNIZACION )
{
   HINSTANCE hLib;
   __VXML_Nomina12SetSeparacionIndemnizacion VXML_Nomina12SetSeparacionIndemnizacion;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Nomina12SetSeparacionIndemnizacion = (__VXML_Nomina12SetSeparacionIndemnizacion) GetProcAddress(hLib, "VXML_Nomina12SetSeparacionIndemnizacion");
   VXML_Nomina12SetSeparacionIndemnizacion(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6));
}

HB_FUNC ( VXML_NOMINA12SETJUBILACIONPENSIONRETIRO )
{
   HINSTANCE hLib;
   __VXML_Nomina12SetJubilacionPensionRetiro VXML_Nomina12SetJubilacionPensionRetiro;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Nomina12SetJubilacionPensionRetiro = (__VXML_Nomina12SetJubilacionPensionRetiro) GetProcAddress(hLib, "VXML_Nomina12SetJubilacionPensionRetiro");
   VXML_Nomina12SetJubilacionPensionRetiro(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6));
}

HB_FUNC ( VXML_NOMINA12ADDSUBCONTRATACION )
{
   HINSTANCE hLib;
   __VXML_Nomina12AddSubContratacion VXML_Nomina12AddSubContratacion;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Nomina12AddSubContratacion = (__VXML_Nomina12AddSubContratacion) GetProcAddress(hLib, "VXML_Nomina12AddSubContratacion");
   VXML_Nomina12AddSubContratacion(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3));
}

HB_FUNC ( VXML_NOMINA12ADDINCAPACIDAD )
{
   HINSTANCE hLib;
   __VXML_Nomina12AddIncapacidad VXML_Nomina12AddIncapacidad;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Nomina12AddIncapacidad = (__VXML_Nomina12AddIncapacidad) GetProcAddress(hLib, "VXML_Nomina12AddIncapacidad");
   VXML_Nomina12AddIncapacidad(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4));
}

HB_FUNC ( VXML_NOMINA12ADDOTROPAGO )
{
   HINSTANCE hLib;
   __VXML_Nomina12AddOtroPago VXML_Nomina12AddOtroPago;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Nomina12AddOtroPago = (__VXML_Nomina12AddOtroPago) GetProcAddress(hLib, "VXML_Nomina12AddOtroPago");
   VXML_Nomina12AddOtroPago(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9));
}

HB_FUNC ( VXML_NOMINA12ADDDEDUCCION )
{
   HINSTANCE hLib;
   __VXML_Nomina12AddDeduccion VXML_Nomina12AddDeduccion;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Nomina12AddDeduccion = (__VXML_Nomina12AddDeduccion) GetProcAddress(hLib, "VXML_Nomina12AddDeduccion");
   VXML_Nomina12AddDeduccion(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5));
}

HB_FUNC ( VXML_NOMINA12SETDEDUCCIONES )
{
   HINSTANCE hLib;
   __VXML_Nomina12SetDeducciones VXML_Nomina12SetDeducciones;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Nomina12SetDeducciones = (__VXML_Nomina12SetDeducciones) GetProcAddress(hLib, "VXML_Nomina12SetDeducciones");
   VXML_Nomina12SetDeducciones(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3));
}

HB_FUNC ( VXML_NOMINA12ADDPERCEPCION )
{
   HINSTANCE hLib;
   __VXML_Nomina12AddPercepcion VXML_Nomina12AddPercepcion;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Nomina12AddPercepcion = (__VXML_Nomina12AddPercepcion) GetProcAddress(hLib, "VXML_Nomina12AddPercepcion");
   VXML_Nomina12AddPercepcion(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12));
}


HB_FUNC ( VXML_NOMINA12SETPERCEPCIONES )
{
   HINSTANCE hLib;
   __VXML_Nomina12SetPercepciones VXML_Nomina12SetPercepciones;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Nomina12SetPercepciones = (__VXML_Nomina12SetPercepciones) GetProcAddress(hLib, "VXML_Nomina12SetPercepciones");
   VXML_Nomina12SetPercepciones(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6));
}

HB_FUNC ( VXML_NOMINA12SETRECEPTOR )
{
   HINSTANCE hLib;
   __VXML_Nomina12SetReceptor VXML_Nomina12SetReceptor;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Nomina12SetReceptor = (__VXML_Nomina12SetReceptor) GetProcAddress(hLib, "VXML_Nomina12SetReceptor");
   VXML_Nomina12SetReceptor(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13), (LPSTR) hb_parc(14), (LPSTR) hb_parc(15), (LPSTR) hb_parc(16), (LPSTR) hb_parc(17), (LPSTR) hb_parc(18), (LPSTR) hb_parc(19));
}

HB_FUNC ( VXML_NOMINA12SETEMISOR )
{
   HINSTANCE hLib;
   __VXML_Nomina12SetEmisor VXML_Nomina12SetEmisor;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Nomina12SetEmisor = (__VXML_Nomina12SetEmisor) GetProcAddress(hLib, "VXML_Nomina12SetEmisor");
   VXML_Nomina12SetEmisor(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6));
}

HB_FUNC ( VXML_SETNOMINA12 )
{
   HINSTANCE hLib;
   __VXML_SetNomina12 VXML_SetNomina12;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_SetNomina12 = (__VXML_SetNomina12) GetProcAddress(hLib, "VXML_SetNomina12");
   VXML_SetNomina12(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9));
}

HB_FUNC ( VXML_PAGOS20ADDPAGOIMPUESTOSPTRASLADOP )
{
   HINSTANCE hLib;
   __VXML_Pagos20AddPagoImpuestosPTrasladoP VXML_Pagos20AddPagoImpuestosPTrasladoP;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Pagos20AddPagoImpuestosPTrasladoP = (__VXML_Pagos20AddPagoImpuestosPTrasladoP) GetProcAddress(hLib, "VXML_Pagos20AddPagoImpuestosPTrasladoP");
   VXML_Pagos20AddPagoImpuestosPTrasladoP(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6));
}

HB_FUNC ( VXML_PAGOS20ADDPAGOIMPUESTOSPRETENCIONP )
{
   HINSTANCE hLib;
   __VXML_Pagos20AddPagoImpuestosPRetencionP VXML_Pagos20AddPagoImpuestosPRetencionP;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Pagos20AddPagoImpuestosPRetencionP = (__VXML_Pagos20AddPagoImpuestosPRetencionP) GetProcAddress(hLib, "VXML_Pagos20AddPagoImpuestosPRetencionP");
   VXML_Pagos20AddPagoImpuestosPRetencionP(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3));
}

HB_FUNC ( VXML_PAGOS20ADDPAGODOCTORELACIONADOTRASLADODR )
{
   HINSTANCE hLib;
   __VXML_Pagos20AddPagoDoctoRelacionadoTrasladoDR VXML_Pagos20AddPagoDoctoRelacionadoTrasladoDR;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Pagos20AddPagoDoctoRelacionadoTrasladoDR = (__VXML_Pagos20AddPagoDoctoRelacionadoTrasladoDR) GetProcAddress(hLib, "VXML_Pagos20AddPagoDoctoRelacionadoTrasladoDR");
   VXML_Pagos20AddPagoDoctoRelacionadoTrasladoDR(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6));
}

HB_FUNC ( VXML_PAGOS20ADDPAGODOCTORELACIONADORETENCIONDR )
{
   HINSTANCE hLib;
   __VXML_Pagos20AddPagoDoctoRelacionadoRetencionDR VXML_Pagos20AddPagoDoctoRelacionadoRetencionDR;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Pagos20AddPagoDoctoRelacionadoRetencionDR = (__VXML_Pagos20AddPagoDoctoRelacionadoRetencionDR) GetProcAddress(hLib, "VXML_Pagos20AddPagoDoctoRelacionadoRetencionDR");
   VXML_Pagos20AddPagoDoctoRelacionadoRetencionDR(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6));
}
HB_FUNC ( VXML_PAGOS20ADDPAGODOCTORELACIONADO )
{
   HINSTANCE hLib;
   __VXML_Pagos20AddPagoDoctoRelacionado VXML_Pagos20AddPagoDoctoRelacionado;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Pagos20AddPagoDoctoRelacionado = (__VXML_Pagos20AddPagoDoctoRelacionado) GetProcAddress(hLib, "VXML_Pagos20AddPagoDoctoRelacionado");
   VXML_Pagos20AddPagoDoctoRelacionado(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11));
}

HB_FUNC ( VXML_PAGOS20ADDPAGO )
{
   HINSTANCE hLib;
   __VXML_Pagos20AddPago VXML_Pagos20AddPago;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Pagos20AddPago = (__VXML_Pagos20AddPago) GetProcAddress(hLib, "VXML_Pagos20AddPago");
   VXML_Pagos20AddPago(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13), (LPSTR) hb_parc(14), (LPSTR) hb_parc(15), (LPSTR) hb_parc(16));
}

HB_FUNC ( VXML_SETPAGOS20 )
{
   HINSTANCE hLib;
   __VXML_SetPagos20 VXML_SetPagos20;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_SetPagos20 = (__VXML_SetPagos20) GetProcAddress(hLib, "VXML_SetPagos20");
   VXML_SetPagos20(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12));
}

HB_FUNC ( VXML_SETINFORMACIONGLOBAL_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_SetInformacionGlobal_cfdi40 VXML_SetInformacionGlobal_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_SetInformacionGlobal_cfdi40 = (__VXML_SetInformacionGlobal_cfdi40) GetProcAddress(hLib, "VXML_SetInformacionGlobal_cfdi40");
   VXML_SetInformacionGlobal_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4));
}

HB_FUNC ( VXML_SETLOGFILE )
{
   HINSTANCE hLib;
   __VXML_SetLogFile VXML_SetLogFile;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_SetLogFile = (__VXML_SetLogFile) GetProcAddress(hLib, "VXML_SetLogFile");
   VXML_SetLogFile(hb_parnl(1), (LPSTR) hb_parc(2));
}

HB_FUNC ( VXML_GETVALUE )
{
   HINSTANCE hLib;
   __VXML_GetValue VXML_GetValue;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_GetValue = (__VXML_GetValue) GetProcAddress(hLib, "VXML_GetValue");
   hb_retc( VXML_GetValue(hb_parnl(1), hb_parnl(2)));
}

HB_FUNC ( VXML_ADDTRASLADO_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_AddTraslado_cfdi40 VXML_AddTraslado_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_AddTraslado_cfdi40 = (__VXML_AddTraslado_cfdi40) GetProcAddress(hLib, "VXML_AddTraslado_cfdi40");
   VXML_AddTraslado_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6));
}

HB_FUNC ( VXML_SETIMPUESTOSINFO_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_SetImpuestosInfo_cfdi40 VXML_SetImpuestosInfo_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_SetImpuestosInfo_cfdi40 = (__VXML_SetImpuestosInfo_cfdi40) GetProcAddress(hLib, "VXML_SetImpuestosInfo_cfdi40");
   VXML_SetImpuestosInfo_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3));
}

HB_FUNC ( VXML_ADDCONCEPTO_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_AddConcepto_cfdi40 VXML_AddConcepto_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_AddConcepto_cfdi40 = (__VXML_AddConcepto_cfdi40) GetProcAddress(hLib, "VXML_AddConcepto_cfdi40");
   VXML_AddConcepto_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11));
}

HB_FUNC ( VXML_ADDCONCEPTOTRASLADO_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_AddConceptoTraslado_cfdi40 VXML_AddConceptoTraslado_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_AddConceptoTraslado_cfdi40 = (__VXML_AddConceptoTraslado_cfdi40) GetProcAddress(hLib, "VXML_AddConceptoTraslado_cfdi40");
   VXML_AddConceptoTraslado_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6));
}

HB_FUNC ( VXML_SETRECEPTORINFO_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_SetReceptorInfo_cfdi40 VXML_SetReceptorInfo_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_SetReceptorInfo_cfdi40 = (__VXML_SetReceptorInfo_cfdi40) GetProcAddress(hLib, "VXML_SetReceptorInfo_cfdi40");
   VXML_SetReceptorInfo_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8));
}

HB_FUNC ( VXML_SETEMISORINFO_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_SetEmisorInfo_cfdi40 VXML_SetEmisorInfo_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_SetEmisorInfo_cfdi40 = (__VXML_SetEmisorInfo_cfdi40) GetProcAddress(hLib, "VXML_SetEmisorInfo_cfdi40");
   VXML_SetEmisorInfo_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5));
}

HB_FUNC ( VXML_SETCOMPROBANTEINFO_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_SetComprobanteInfo_cfdi40 VXML_SetComprobanteInfo_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_SetComprobanteInfo_cfdi40 = (__VXML_SetComprobanteInfo_cfdi40) GetProcAddress(hLib, "VXML_SetComprobanteInfo_cfdi40");
   VXML_SetComprobanteInfo_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12), (LPSTR) hb_parc(13), (LPSTR) hb_parc(14), (LPSTR) hb_parc(15), (LPSTR) hb_parc(16));
}

HB_FUNC ( VXML_ADDCFDIRELACIONADO_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_AddCfdiRelacionado_cfdi40 VXML_AddCfdiRelacionado_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_AddCfdiRelacionado_cfdi40 = (__VXML_AddCfdiRelacionado_cfdi40) GetProcAddress(hLib, "VXML_AddCfdiRelacionado_cfdi40");
   VXML_AddCfdiRelacionado_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2));
}

HB_FUNC ( VXML_ADDCFDIRELACIONADOS_CFDI40 )
{
   HINSTANCE hLib;
   __VXML_AddCfdiRelacionados_cfdi40 VXML_AddCfdiRelacionados_cfdi40;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_AddCfdiRelacionados_cfdi40 = (__VXML_AddCfdiRelacionados_cfdi40) GetProcAddress(hLib, "VXML_AddCfdiRelacionados_cfdi40");
   VXML_AddCfdiRelacionados_cfdi40(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5), (LPSTR) hb_parc(6), (LPSTR) hb_parc(7), (LPSTR) hb_parc(8), (LPSTR) hb_parc(9), (LPSTR) hb_parc(10), (LPSTR) hb_parc(11), (LPSTR) hb_parc(12));
}

HB_FUNC ( VXML_PROCESADOCUMENTOSSL )
{
   HINSTANCE hLib;
   __VXML_ProcesaDocumentoSSL VXML_ProcesaDocumentoSSL;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_ProcesaDocumentoSSL = (__VXML_ProcesaDocumentoSSL) GetProcAddress(hLib, "VXML_ProcesaDocumentoSSL");
   hb_retnl( VXML_ProcesaDocumentoSSL(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5)));
}

HB_FUNC ( VXML_PROCESADOCUMENTO )
{
   HINSTANCE hLib;
   __VXML_ProcesaDocumento VXML_ProcesaDocumento;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_ProcesaDocumento = (__VXML_ProcesaDocumento) GetProcAddress(hLib, "VXML_ProcesaDocumento");
   hb_retnl( VXML_ProcesaDocumento(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3), (LPSTR) hb_parc(4), (LPSTR) hb_parc(5)));
}

HB_FUNC ( VXML_SETUSERINFO )
{
   HINSTANCE hLib;
   __VXML_SetUserInfo VXML_SetUserInfo;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_SetUserInfo = (__VXML_SetUserInfo) GetProcAddress(hLib, "VXML_SetUserInfo");
   VXML_SetUserInfo(hb_parnl(1), (LPSTR) hb_parc(2), (LPSTR) hb_parc(3));
}

HB_FUNC ( VXML_NEWWITHLOG )
{
   HINSTANCE hLib;
   __VXML_NewWithLog VXML_NewWithLog;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_NewWithLog = (__VXML_NewWithLog) GetProcAddress(hLib, "VXML_NewWithLog");
   hb_retnl( VXML_NewWithLog((LPSTR) hb_parc(1), (LPSTR) hb_parc(2)));
}

HB_FUNC ( VXML_FREE )
{
   HINSTANCE hLib;
   __VXML_Free VXML_Free;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_Free = (__VXML_Free) GetProcAddress(hLib, "VXML_Free");
   VXML_Free(hb_parnl(1));
}

HB_FUNC ( VXML_NEW )
{
   HINSTANCE hLib;
   __VXML_New VXML_New;
   hLib = LoadLibrary( "VXML_x86.dll" );
   VXML_New = (__VXML_New) GetProcAddress(hLib, "VXML_New");
   hb_retnl( VXML_New((LPSTR) hb_parc(1)));
}


#pragma enddump

