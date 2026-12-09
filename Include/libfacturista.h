
#ifndef __CFDIXML_H
	#define __CFDIXML_H

#ifdef __cplusplus

#ifdef _WIN32
	#define DllExport   __declspec( dllexport )
#else
	#define DllExport
#endif

typedef void * hcfdi;
typedef const char *scfdi;
typedef unsigned int cfdires;
typedef void * hconcepto;
typedef void * himpuesto;
typedef void * hnode;
//**************

// dll funcs

extern "C"	{

DllExport
const char *libfacturista_version();

DllExport
hcfdi cfdi_crear();

DllExport
int cfdi_destruir(hcfdi h);

DllExport
int cfdi_validar(hcfdi h, scfdi archivoXML, scfdi parametros);

DllExport
hcfdi cfdi_raiz(hnode h);

DllExport
scfdi cfdi_numero(hcfdi h);

DllExport
int cfdis_activos();

DllExport
hcfdi cfdi_comprobante(scfdi version, scfdi serie, scfdi folio, scfdi fecha,
scfdi formaDePago, scfdi subTotal, scfdi TipoCambio, scfdi Moneda, scfdi total,
scfdi metodoDePago, scfdi tipoDeComprobante, scfdi LugarExpedicion, scfdi NumCtaPago,
scfdi FolioFiscalOrig, scfdi SerieFolioFiscalOrig, scfdi FechaFolioFiscalOrig, scfdi MontoFolioFiscalOrig);

DllExport
hcfdi cfdi_comprobante_ex(hcfdi h, scfdi version, scfdi serie, scfdi folio, scfdi fecha,
scfdi formaDePago, scfdi subTotal, scfdi TipoCambio, scfdi Moneda, scfdi total,
scfdi metodoDePago, scfdi tipoDeComprobante, scfdi LugarExpedicion, scfdi NumCtaPago,
scfdi condicionesDePago, scfdi descuento, scfdi motivoDescuento, scfdi atributosExtra);

DllExport
hcfdi cfdi_emisor(hcfdi pcfdi, scfdi rfc, scfdi nombre);

DllExport
cfdires cfdi_emisor_regimen(hcfdi pcfdi, scfdi Regimen);

DllExport
cfdires cfdi_emisor_domicilio(hcfdi pcfdi, scfdi calle, scfdi noExterior, scfdi noInterior,
scfdi colonia, scfdi localidad, scfdi municipio, scfdi estado, scfdi pais, scfdi codigoPostal, scfdi referencia);

DllExport
cfdires cfdi_emisor_expedido_en(hcfdi pcfdi, scfdi calle, scfdi noExterior, scfdi noInterior,
scfdi colonia, scfdi localidad, scfdi municipio, scfdi estado, scfdi pais, scfdi codigoPostal, scfdi referencia);

DllExport
hcfdi cfdi_receptor(hcfdi pcfdi, scfdi rfc, scfdi nombre);

DllExport
cfdires cfdi_receptor_domicilio(hcfdi pcfdi, scfdi calle, scfdi noExterior, scfdi noInterior,
scfdi colonia, scfdi localidad, scfdi municipio, scfdi estado, scfdi pais, scfdi codigoPostal, scfdi referencia);

DllExport
himpuesto cfdi_impuestos(hcfdi pcfdi, scfdi totalImpuestosRetenidos, scfdi totalImpuestosTrasladados);

DllExport
cfdires cfdi_impuestos_retencion(hcfdi pcfdi, scfdi impuesto, scfdi importe);

DllExport
cfdires cfdi_impuestos_traslado(hcfdi pcfdi, scfdi impuesto, scfdi importe, scfdi tasa);

DllExport
hconcepto cfdi_concepto(hcfdi pcfdi, scfdi cantidad, scfdi unidad, scfdi noIdentificacion,
scfdi descripcion, scfdi valorUnitario, scfdi importe);

DllExport
cfdires cfdi_concepto_informacionaduanera(hconcepto hc, scfdi numero, scfdi fecha, scfdi aduana);

DllExport
cfdires cfdi_concepto_cuentapredial(hconcepto hc, scfdi numero);

DllExport
cfdires cfdi_concepto_parte(hconcepto hc, scfdi cantidad, scfdi unidad, scfdi noIdentificacion,
scfdi descripcion, scfdi valorUnitario, scfdi importe);

DllExport
cfdires cfdi_concepto_ComplementoConcepto(hconcepto hc);

DllExport
hnode cfdi_implocal(hcfdi h, scfdi version, scfdi TotaldeRetenciones, scfdi TotaldeTraslados, scfdi atributosExtra);

DllExport
hnode cfdi_implocal_retenciones_locales(hcfdi h, scfdi ImpLocRetenido, scfdi TasadeRetencion, scfdi Importe, scfdi atributosExtra);

DllExport
hnode cfdi_implocal_traslados_locales(hcfdi h, scfdi ImpLocTrasladado, scfdi TasadeTraslado, scfdi Importe, scfdi atributosExtra);

DllExport
hnode cfdi_iedu(hcfdi h, scfdi version, scfdi nombreAlumno, scfdi CURP, scfdi nivelEducativo, scfdi autRVOE, scfdi rfcPago, scfdi atributosExtra);

DllExport
int cfdi_sellar_pkcs8(hcfdi h, scfdi rutaLlavePrivada, scfdi contrasena, scfdi rutaCertificado, scfdi rutaDestino, int decorar);

DllExport
int cfdi_sellar_pem(hcfdi h, scfdi rutaLlavePrivada, scfdi contrasena, scfdi rutaCertificado, scfdi rutaDestino, int decorar);

DllExport
int cfdi_sellar(hcfdi h, scfdi rutaLlavePrivada, scfdi rutaCertificado, scfdi rutaDestino, int decorar);

DllExport
int cfdi_timbrar(hcfdi h, scfdi rutaFuente, scfdi rutaDestino, int numeroPAC, scfdi parametros);

DllExport
long cfdi_timbrar_lote(hcfdi h, scfdi rutaFuente, scfdi rutaDestino, scfdi parametrosLote, int numeroPAC, scfdi parametrosPAC);

// Inserta en cfdi:Comprobante/cfdi:Complemento el XML contenido en cadenaXML
DllExport
int cfdi_complemento(hcfdi h, scfdi cadenaXML, scfdi parametros);

DllExport
int cfdi_cancelar(hcfdi h, int numeroPAC, scfdi parametros);

DllExport
int cfdi_recuperar(hcfdi h, scfdi rutaDestino, int numeroPAC, scfdi parametros);

DllExport
const char *cfdi_estado_cuenta(hcfdi h, int numeroPAC, scfdi parametros);

DllExport
const char *cfdi_error(hcfdi h);

DllExport
const char *cfdi_resultado(hcfdi h);

// Calcula la cadena original de un CFDI sin complementos, sin usar los archivos XSLT
DllExport
const char *cfdi_cadena_original_basica(hcfdi h);

// Indica si las funciones de sellado usaran la cadena original basica (usar==1)
// o la calculada con archivos XSLT (usar==0)
DllExport
void cfdi_usar_cadena_original_basica(hcfdi h, int usar);

// Calcula la cadena original de un CFDI con o sin complementos, usando los archivso XSLT
DllExport
const char *cfdi_cadena_original(hcfdi h);

DllExport
const char *cfdi_cadena_original_sat(hcfdi h);

DllExport
const char *cfdi_uuid(hcfdi h);

DllExport
const char *cfdi_fecha_timbrado(hcfdi h);

DllExport
const char *cfdi_numero_certificado_sat(hcfdi h);

DllExport
const char *cfdi_sello_cfd(hcfdi h);

DllExport
const char *cfdi_sello_sat(hcfdi h);

DllExport
const char *cfdi_sello(hcfdi h);

DllExport
const char *cfdi_fecha(hcfdi h);

// si no damos rutaCertificado, lo toma del XML
DllExport
const char *cfdi_numero_certificado(hcfdi h, scfdi rutaCertificado);

DllExport
hnode cfdi_nomina(hcfdi h, scfdi Version, scfdi RegistroPatronal, scfdi NumEmpleado, scfdi CURP, scfdi TipoRegimen, scfdi NumSeguridadSocial, scfdi FechaPago, scfdi FechaInicialPago, scfdi FechaFinalPago, scfdi NumDiasPagados, scfdi Departamento, scfdi CLABE, scfdi Banco, scfdi FechaInicioRelLaboral, scfdi Antiguedad, scfdi Puesto, scfdi TipoContrato, scfdi TipoJornada, scfdi PeriodicidadPago, scfdi SalarioBaseCotApor, scfdi RiesgoPuesto, scfdi SalarioDiarioIntegrado, scfdi atributosExtra);

DllExport
hnode cfdi_nomina_percepciones(hcfdi h, scfdi TotalGravado, scfdi TotalExento, scfdi atributosExtra);

DllExport
hnode cfdi_nomina_percepcion(hcfdi h, scfdi TipoPercepcion, scfdi Clave, scfdi Concepto, scfdi ImporteGravado, scfdi ImporteExento, scfdi atributosExtra);

DllExport
hnode cfdi_nomina_deducciones(hcfdi h, scfdi TotalGravado, scfdi TotalExento, scfdi atributosExtra);

DllExport
hnode cfdi_nomina_deduccion(hcfdi h, scfdi TipoDeduccion, scfdi Clave, scfdi Concepto, scfdi ImporteGravado, scfdi ImporteExento, scfdi atributosExtra);

DllExport
hnode cfdi_nomina_incapacidad(hcfdi h, scfdi DiasIncapacidad, scfdi TipoIncapacidad, scfdi Descuento, scfdi atributosExtra);

DllExport
hnode cfdi_nomina_horas_extra(hcfdi h, scfdi Dias, scfdi TipoHoras, scfdi HorasExtra, scfdi ImportePagado, scfdi atributosExtra);

DllExport
hnode cfdi_xml_insertar(hnode h, scfdi rutaNodo, scfdi nombreNodo, scfdi atributos, scfdi atrsep, scfdi valsep);

DllExport
hcfdi cfdi_xml_cargar(hcfdi h, scfdi rutaFuente);

DllExport
int cfdi_xml_guardar(hcfdi h, scfdi rutaDestino, int decorar);

DllExport
int cfdi_xml_validar(hcfdi h, scfdi archivoXML, scfdi archivoXSD, scfdi parametros);

DllExport
const char *cfdi_xml_atributo(hcfdi h, scfdi ruta, scfdi nombre);

DllExport
int cfdi_xml_atributo_agregar(hcfdi h, scfdi ruta, scfdi nombre, scfdi valor);

DllExport
int cfdi_xml_atributo_borrar(hcfdi h, scfdi ruta, scfdi nombre);

// Return the node handler for the path specified, if h==0 it will return the root node
DllExport
hnode xml_node(hnode h, scfdi path);

DllExport
hnode xml_node_create(hnode h, scfdi path, scfdi values, scfdi params);

DllExport
hnode xml_node_father(hnode h);

// Return the number of children nodes
DllExport
int xml_node_children_number(hnode h);

// Return a node handler for the index-th child, it is 1-based
DllExport
hnode xml_node_by_index(hnode h, int index);

// Return a node handler for the child with the asked name
DllExport
hnode xml_node_by_name(hnode h, scfdi name);

DllExport
hnode xml_insert(hnode h, scfdi path, scfdi XMLstring, int indexFather, int indexChildren);

DllExport
int xml_node_set_attribute(hnode h, scfdi nombre, scfdi valor);

// Return the node name
DllExport
const char *xml_node_name(hnode h);

// Return the value of the asked attribute, empty if it does not exist
DllExport
const char *xml_node_attribute(hnode h, scfdi name);

DllExport
int xml_save(hcfdi h, scfdi destination, int decorate);

DllExport
hcfdi xml_create();

DllExport
hcfdi xml_load(hcfdi h, scfdi source);

DllExport
int xml_destroy(hcfdi h);

DllExport
hcfdi xml_root(hnode h);

DllExport
int xml_caller_charset(hnode h, scfdi charset);

DllExport
int xml_actives();

DllExport
const char *xml_serialize(hnode h, int decorate);

DllExport
bool startLibraryLicense();

// returned string memory management: "", no allocation; "c", malloc(); "bstr", SysAllocString(); "com", CoTaskMemAlloc()
DllExport
int set_rsmm(scfdi rsmm);

// 0: utf8, 1: ansi, 2: utf16le
DllExport
int set_client_charset(int charsetNumber);

// Manejo multihilo, permite que cfdi_comprobante entregue distintos objetos
// Necesario llamarla para COM, que se puede usar en webservers
// Si no se llama, se comporta como siempre, usando un objeto global
DllExport
int set_mt(int mt);

DllExport
int set_gc(int enable);

DllExport
int exec(scfdi command, int wait, long visible);

DllExport
long procesar_lote(hcfdi h, scfdi rutaFuente, scfdi rutaDestino, scfdi parametrosLote, scfdi parametrosExtra);

DllExport
const char *tcprequest(void *h, const char *server, int port, const char *s, int nbytes, const char *extraParams);

DllExport
int ini_start(hcfdi h);

DllExport
scfdi ini_finish(hcfdi h);

DllExport
int ini_value(hcfdi h, scfdi atributo, scfdi valor);

DllExport
int ini_section(hcfdi h, scfdi seccion);

DllExport
int ini_comment(hcfdi h, scfdi comentario);

DllExport
int ini_save(hcfdi h, scfdi rutaDestino);

DllExport
int lf_firmar_p12(hcfdi h, scfdi rutaP12, scfdi contrasena, scfdi parametros, scfdi rutaDestino, int decorar);

DllExport
int lf_firmar(hcfdi h, scfdi rutaP12, scfdi contrasena, scfdi rutaDestino, int decorar);

DllExport
int lf_enviar(hcfdi h, scfdi rutaFuente, scfdi rutaDestino, int numeroReservado, scfdi parametros);

DllExport
const char *lf_get_tree_value(scfdi rutaFuente, scfdi rutaNodo, scfdi parametrosExtra);

DllExport
hcfdi lf_xml_cargar(hcfdi h, scfdi rutaFuente);

DllExport
int lf_xml_guardar(hcfdi h, scfdi rutaDestino, int decorar);

DllExport
const char *lf_error(hcfdi h);

DllExport
const char *lf_resultado(hcfdi h);

DllExport
hcfdi lf_xml_crear();

DllExport
int lf_xml_destruir(hcfdi h);

DllExport
hcfdi lf_xml_raiz(hnode h);

DllExport
int lf_xml_activos();

DllExport
const char *lf_result(hcfdi h);

DllExport
int lf_setcom(hcfdi h, scfdi s);

DllExport
const char *lf_config(hcfdi h, scfdi params);

}
#endif



#endif
