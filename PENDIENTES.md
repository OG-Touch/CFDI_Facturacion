# Pendientes — CFDI_OREGANO

Actualizado: 2026-12-30. Reglas generales en [CLAUDE.md](CLAUDE.md).
Un cambio a la vez; nada en producción sin respaldo y sin revisión del diagnóstico.

**Validado por uso (30-dic):** las "faltan pruebas" de MOEL que las contadoras no han reportado se toman como buenas
(decisión del usuario). Solo se retoma un pendiente si reportan un problema.

## 0r. 2026-12-26 — Barras con el estilo de CxC, mensaje de cancelaciones (exe instalado en MOEL 26-dic)
- **Estilo CxC** (colores de TFormModCxC; Xailer usa BGR; TPanel necesita `lXPLook := .F.`): Facturas SIA, barra con
  iconos y botón del filtro por fecha (96ccfac); Remisiones, barra, periodos, Filtrar, Buscar (lupa cxc_buscar) y panel
  (e09bc01). En 96ccfac también: Documentos relacionados con la pestaña activa (solo consulta si está timbrada, importe
  pagado en REP) y procesos sobre Facturas filtradas sin cambiar de pestaña. Ver Doctos: "Lo relacionan" sin JOIN y resumen NC/pagos (0edcb3f). Faltan pruebas en MOEL (1024 x 768).
- **Revisión de cancelaciones al entrar** (0efa9b5): aviso de espera mientras consulta; el mensaje solo sale si alguna quedó
  cancelada o rechazada. Antes salía en todas las sucursales aunque todas siguieran en proceso.
- **Estilo CxC en las demás pantallas:** pestañas SIA/Remisiones (1af0a69, 30c3d3f), Cobranza PPD (37ba808), OG (f821920,
  9ff592f: verdes al beige de Windows XP 0xD8E9EC), Rozep (aed6868; sus TFolder no admiten color) y SOS (76e83ff).
- **SIA 29-dic** (852c5c1): si la unidad Z: quedó desconectada se reconecta sola (RutaSIADisponible en MenuCFDI);
  al grabar artículos de SIA se reaplica latin1 (error Incorrect string value con 'º') y se escapan comillas. Instalar exe.
- **Impresión en rollo** sin truene si la clave no está en el catálogo (c87b7fd); paso 32 agrega S01 a cat_usocfdi_sat (4cdb933).
- **NC sobre factura PUE o liquidada** (61f4120): tope = total menos NC timbradas anteriores; aviso con el disponible. Falta probar
  en pruebas (PUE 1,000, NC 600 timbrada, otra NC → disponible 400).
- **30-dic también:** Abonos pide escribir el importe del depósito cuando salió de la suma (ba274b8); lista de facturas de la NC con
  el disponible en PUE/liquidadas (3c9690f); Ver Doctos avisa en rojo si no coincide con CxC (ef1ef09). Instalar exe en MOEL 31-dic.
- **Contadoras (30-dic):** informan que todo fluye bien, sin problemas (timbrado y encabezados).
- **Cartera por vendedor** (1bd8c76, pedido de MOEL 30-dic): botón en Antigüedad de saldos; Excel con vendedor, nombre, RFC,
  dirección y teléfono de todos los clientes. Vendedor del cliente o, si no tiene, el de su última venta (columna "Vendedor tomado de").
  OG botones crema (f542438). Opción "Dirección y teléfono", sin RFC genéricos y con Cancelar (5fe6398).
- **Facturas SIA al público** (2cc3785): XAXX sin vendedor ni días de crédito; no pregunta al importar. Instalado en MOEL.
- **Remisiones sin código muerto** (24bb55f). **Documentos relacionados** (cfdd3e6): no se relaciona consigo mismo ni dos veces
  el mismo CFDI; en OG timbrada solo consulta (caso restaurante 30-dic: 263 relacionada consigo misma 7 veces; la 262 se cancela con motivo 02).

## 0q. 2026-12-23/25 — Saldo a favor, NC sobre factura timbrada, botones visibles (exe instalado en MOEL 25-dic)
- **NC B00048125 grabada sobre la B00047913 timbrada (24-dic 14:36).** El renglón de facturas_historico de la B00047913
  (I, 2,351.50, FEZA761123F30, UUID 542ed121-...) quedó con folio, fecha, cliente y totales de la NC; conservó uuid, sellos
  y xml_pac. Timbrar la NC decía "FACTURA TIMBRADA..". Scripts 37-40 (solo lectura) y 41 (recuperación, COMMIT 25-dic)
  en Scripts/Auditoria_CxC (7528cfe). B00047913 ya aparece timbrada; su folio_venta/clave_caja se perdieron (NULL).
  **Candado** (852f324): GrabarVentasDeSIA y GB_AceptarClick no graban el encabezado si el registro trae UUID.
  **Causa corregida (98f4866):** el timer de la lista seguía encendido durante la captura (BrwFacturasModChange lo
  reencendía tras el AddNew) y podía cerrar/reabrir la lista; ahora no la toca mientras hay captura.
  Script 42: B00048124 es encabezado vacío (total 0, sin conceptos): descartar, no timbrar. Script 43 (COMMIT 25-dic): ticket
  A-66374 quitado de B00048125. **TERMINADO 25-dic:** B00048125 timbrada (B00046740 saldo 17,400.45), B00048124 descartada.
  Al timbrar se trabó: la ventana grande quedaba atrás del Wait_On (de90b5f, ya instalado); la recarga de CxC en segundo
  plano ya no muestra avisos de búsqueda (1977611). Revisar con las contadoras el 26-dic que no se trabe.
  **Mismo arreglo del timer** en Remisiones (34159c2), OG, Rozep, SOS y Pedidos (30aa45e); candado CandadoUUID()
  (Mod_ToolsCFDI) antes de grabar el encabezado en OG, Rozep (incluye importar pedidos) y SOS. Vigilar si vuelven
  encabezados vacíos (B00048124, remisiones sin serie).
- **Saldo a favor, Etapa 1 completa:** tablas cxc_saldo_favor / cxc_saldo_favor_aplicacion (paso 31, e048135); Registrar
  pago deja el excedente (3814452); cancelar el pago cancela su saldo (c600b1b); modo aplicar en Abonos con fecha, forma y
  referencia del depósito original (93d8c74); Cobranza PPD: clic derecho y botón verde con importe (a073bcc); cancelar un
  pago hecho con saldo regresa lo aplicado (2218f03). **Faltan pruebas**: primera vez con "Solo registrar el abono".
- **Botones visibles:** Cobranza PPD "Saldo a favor" y "Más opciones..." (a073bcc); Facturas SIA, barra con texto debajo de
  las fechas con los 10 botones de ícono y "Más opciones..." (852f324). Faltan pruebas (que quepan en el monitor de MOEL).
- **Manual:** Partes 2 y 3 actualizadas 25-dic (saldo a favor, Más opciones) en Entregables_MOEL.

## 0e. MOEL 2026-12-11 — contadora (GML): Agregar a CxC, REP sin xml_pac, error al abrir Facturas
- **Error al abrir Facturas SIA** (BASE/1004 NIL:NVALUE en FormInitialize 769): el Wait_Off del PIN quitaba la barra
  de avance; se vuelve a crear antes de la ventana (5ebc389). Exe nuevo ya copiado a MOEL.
- **Editar datos/fecha/copiar RFC** en Facturas SIA tomaban la fila de otra pestaña (fc93edb).
- **Agregar a CxC con REP sin xml_pac** (B00044570): los REP se leen del XML físico en disco y, si no está, de
  det_complemento_pagos (21ed7f9); consultas simples porque en MariaDB 5.5 de MOEL la subconsulta se trababa (796f210);
  Wait_On mientras busca (7399d98). Factura con cargo completo y sin abonos ofrece registrar los pagos previos
  (SIA_CompletarPagosPrevios, edeba40). **Confirmado en MOEL:** cargo 1274 saldo 1,618.66, abono REP_PREVIO 1283
  (5,618.65, parcialidad 2).
- **Hecho (14-dic, revisado en el servidor):** abono 1,618.66 a B00044570 (pago 77, 30/11/2026, parcialidad 3);
  REP B00047703 timbrado (283f353e-…) con saldo anterior 1,618.66 e insoluto 0.00; cargo 1274 en 0 LIQUIDADA.
- **También con la contadora (14-dic):** confirmar el reparto del pago 11 de B00047395 y recordarle que no cancele
  B00047392 ni B00047395 hasta tener el REP sustituto (sección 1c).
- **Después, parcialidad:** `MAX(num_parcialidad)+1` cuenta los abonos CANCELADOS (ModAbonosCxC.prg:1019, ModCxC.prg,
  ModCxCDashBoard.prg): agregar `AND estatus <> 'CANCELADO'`. GML: pago 72 timbrado con parcialidad 3 (debió ser 1);
  se deja así. Luego actualizar el exe de MOEL.
  **Hecho (14-dic, compila):** `AND COALESCE(estatus,'') <> 'CANCELADO'` en las 3 consultas; falta
  probar (abono, cancelar el pago, otro abono → parcialidad 1).
- **GML resuelto:** pagos 30 y 71 CANCELADOS; pago 72 (12,524.69) timbrado 2026-12-11, B00046082 y B00046245 LIQUIDADAS.
- Opcional si sigue lento: limitar la búsqueda `xml_pac LIKE` de SIA_RepsDeFactura al RFC del cliente.

## 0f. 2026-12-12 — otros clientes
- **OG Erika:** factura nueva por captura manual dejaba forma/método de pago en NIL (02243bb). Decisión: Erika ya no
  debe capturar manual → poner `cat_empresas.factura_manual='NO'` en su base (revisar antes sus facturas `Manual`).
- **VirtualXML público en general:** RegimenFiscalReceptor 616, S01, CP de expedición si falta (0587735). Tasa real en
  traslados de CrearConceptos (0587735). Factura global con tickets sin IVA: traslado 0% en el comprobante (50c3eb5;
  papelería CAGM740110178, 00016981 timbrada).
- **MySQL 32 bits (clientes SIA):** sw_token/mail_token como TEXT NULL (7aba88b). Actualizar exe en la papelería.
- **SIA cosméticos:** la caja Z ya no aparece en "No. de Caja" (se lee de SIACCAJA.DBF/NTX; el código no cambió).
  Probable índice desactualizado: revisar el lunes si la Z está en el DBF y reindexar en el SIA.
  **2026-12-14:** el ticket Z 2877 sale con un total al jalarlo y otro al timbrar. Se ve el total del encabezado
  (SIAMVENT.TOTAL) y la factura se arma con la suma de los renglones de SIADVENT que recorre el índice
  (BrwFacturasSIA.prg:8515): con el índice desactualizado faltan renglones. Se les pidió reindexar todo en el SIA y
  probar con una factura nueva sin timbrar. Si sigue: pedir total del ticket, total en pantalla, total del PDF y si
  hay artículos sin IVA o descuento general (el descuento del encabezado no pasa a la factura). Preguntar si ya se
  timbró alguna mal (cancelar con 01 y sustituir).
  **Hecho (f7c9571):** el panel del ticket en Facturas SIA muestra la caja junto al folio ("Z  2877"). Actualizar el
  exe en cosméticos.
- **SIA "LA CASE DEL HERRERO" (ZUCG7708254U5), 2026-12-14:** factura global falló con `Incorrect string value '\xDABLICO'`
  en `facturas_historico.nom_cliente` ("PÚBLICO EN GENERAL"). Causa: `lAutoReconnect` reconecta solo y la sesión nueva
  pierde el `SET NAMES 'latin1'` de ModAcceso (queda utf8; los fuentes mandan Windows-1252). Decisión: servidor en
  utf8mb4 como lo instala MariaDB, conexión en latin1; no tocar my.ini ni collations.
  **Hecho:** `SesionBDLatin1()` en ModEstructuraBD (revisa `@@character_set_client`, reaplica los ajustes de ModAcceso,
  log `EMPRESAS\RECONEXION_BD.log`); en SIA (a2a360d) y en todo el sistema (a0226f2): `PingSesionBD`,
  `MySQLPingSesionBD` y `ConnectSesionBD` reemplazan las revisiones de conexión de las pantallas, más llamadas directas
  en AplicarAbono, AplicarRemision y liquidar/revertir de Cobranza PPD. Fuera: archivos que no están en
  CFDI_OREGANO.xpj (FyV, Médicos, TPV, Hotels, BrwFacturasGlobal, BrwFacturaGlobalManual, BrwDetalleConceptos,
  BrwSIACreditos).
  **Faltan:** prueba con `KILL` de la conexión en pruebas (ver el renglón en el log); actualizar el exe en ese cliente
  (cerrar y abrir el sistema mientras); revisar renglones huérfanos `SELECT * FROM facturas_detalle WHERE
  folio_factura='00009053'` (folio 9053 brincado).
  **Paso 2 hecho (12b5e79):** si el encabezado de la factura global no se graba, se detiene con aviso (folio reservado
  sin usar, cerrar y abrir el sistema) y no graba el detalle.
  **Prueba con el cliente: 2026-12-15** (exe nuevo con SesionBDLatin1 + paso 2; grabar una global y revisar el log).

## 0i. 2026-12-15 — Facturas OG: global por kilos y folios
- **Captura manual con ticket ya facturado (024cdc4, compila, 17-dic, gringoscentro):** con la contraseña de supervisor
  no liberaba el ticket (usaba folio 0 y fecha de hoy); ahora libera con el ticket leído y sigue con el total.
  Falta probar: ticket facturado + contraseña llena el total; al grabar se vuelve a marcar; contraseña mala no
  libera; dos formas de pago preguntan una vez. "NO EXISTE" ya dice la causa (otra fecha, no cobrado, no existe), 25-dic compila; falta probar.
- **Global por kilos: tema cerrado (16-dic).** El código queda como en 96fef0e, sin más cambios. Antes de timbrar B00009068 de
  El Mesón (venta 18430, 400.00), el contador debe revisar el IVA: si fue consumo, causa 16%.
- **Factura vacía por lotes de kilos** (25bddfc): con ventas solo de débito creaba también la de crédito vacía (y al revés).
- **Jalar ventas por kilos con rango** de fechas o folios (ffee907): faltaban paréntesis en el OR de cuenta_conkilos.
- **Folio repetido** (014af0f, a7c9ec1): `OG_SiguienteFolio()` = mayor entre el contador y el último folio de la
  misma serie, más 1. En kilos, global normal, lotes, propinas y captura de facturas.
- **Con el cliente (16-dic):** timbrar las globales que se corrigieron a mano. Antes: mismo folio en facturas_historico,
  facturas_detalle y mesas_historico; cat_empresas.fol_facturas igual al último folio; fecha y hora dentro de 72 horas.
- **Falta probar** (sin timbrar): solo débito, solo crédito y ambas; crédito sin kilos con débito con kilos; rango de fechas y de folios; contador 2 folios abajo.
- **Renglones en cero en lotes de kilos** (56e20f2, compila): solo cuentan y se graban las ventas con kilos e importe
  (`OG_VentaPorKilos`); avisa las que quedan fuera y, si se responde No, no crea nada y deja la lista.
- **Timbrar varias** (991a278, compila): tronaba al abrir la ventana de avance (ProcessMessages) y luego solo timbraba una,
  porque aSelected del browse se vuelve a armar en cada lectura; ahora se copia antes de confirmar. Sin barras en la ventana.
  Kabuki (16-dic): E00004482 timbrada; faltaban E00004478 a 4481.
- **Ventana de avance siempre a la vista** (120ff25, compila): depende de Facturas y no del menú, sin avisos amarillos por
  factura (Mod_Cfdi40.prg con TimbrarSilencioso) y Facturas bloqueada hasta dar Cerrar.
- **Resultado con VirtualXML** (7d56b05, compila): mostraba certificado y cadena original en lugar de UUID y fecha (solo pantalla).
- **Icono de Venta Café** (f56d7e4, probado). Sin icono en la misma pantalla: `Kileado_24` (el .bmp existe, falta en CFDI.rc),
  `GrabarKIlos_48` y `Deli_32` (no están en el proyecto).
- **30 intentos de reconexión al entrar** (d7390b1): era la conexión OGTOUCH de Parametros.db con el nombre del servidor;
  con la IP entró. La ventana ahora dice servidor, base y número de error.
- **Falta probar timbrar varias** (en pruebas): Regresar no timbra; 3 facturas; una ya timbrada; una que falle; botón Cerrar; la ventana se ve todo
  el timbrado y el mensaje de error sale encima; timbrar una sola sigue igual; con VirtualXML, UUID y fecha en el resultado.
- **El Mesón (SUC03), antes de timbrar B00009068 a 9071** (límite 18-dic): borrar los 2 renglones en cero de B00009070 y
  corregir el folio de 7 ventas en mesas_historico (SQL entregado; falta el resultado).

## 0h. 2026-12-14 — MOEL, peticiones vistas con la contadora
- **Búsqueda por folio sin la "B":** ellos escriben solo el número (35678) y no encuentra. Idea: si el texto son
  solo dígitos, buscar como "B" + StrZero(n, 8) → B00035678 (mismo formato con el que se graban facturas y
  remisiones, BrwRemisiones.prg:1736). En todas las búsquedas por folio: Remisiones, Facturas SIA y CxC.
  **Remisiones hecho (d8e0cda):** la causa real era el periodo (7 días) y los combos; un folio ahora se busca
  exacto en todas las fechas. Faltan: pruebas, Facturas SIA y CxC.
  **Facturas SIA:** el filtro ya encontraba el folio sin la B (LIKE, fechas vacías); no se cambió (otros clientes
  usan otra serie). De paso: cancelar el filtro no cambia de pestaña (91e8e11), el panel se limpia con la pestaña
  vacía y se actualiza al cambiar (ce3f86c), filtro por fechas regresa a Últimas facturas (3c9368b).
  **CxC hecho (2750aa1):** folio con cualquier serie (REGEXP `^[A-Za-z]*0*N$`), sin filtro de antigüedad, cursor en
  el documento, aviso si no tiene saldo o no está en CxC. Probado en pruebas (44247).
  **Cobranza PPD (a2fd198):** un folio se busca en todas las facturas PPD sin importar el filtro; aviso si no está.
- **Botón "Abonos" en Remisiones:** hoy hay que salir de Remisiones para aplicar un abono. Agregar un botón que abra
  el abono de CxC del cliente/remisión seleccionada. Decidir si pide autorización (PIN) como las demás operaciones
  de cobranza.
  **Hecho (bbfa382):** botón Abonos (queda después de "Ver resumen"), contraseña de CxC con 10 min por ventana,
  TFormAbonosCxC con el cliente del cargo; avisos si no está en CxC o sin saldo. Faltan pruebas.
  **Cursor en la remisión (716f8e6):** desde Remisiones la ventana de abonos abre en esa remisión (cFolioInicial).
- **Abonos sumando (6339923, probado en pruebas):** con el importe recibido vacío, la barra espaciadora marca con todo
  el saldo y la columna Aplicar también suma; el importe recibido es la suma. Si se captura el importe primero,
  funciona como antes. Cuando el importe salió de la suma, la confirmación avisa que se verifique contra el
  depósito, Enter = Regresar y el botón tarda 1 s. Opcional: pedir que se vuelva a escribir el importe del depósito.
- **Visto en la prueba (2026-12-14):** B00028583 sale "VENCIDA" (rojo) con CxC "LIQUIDADA": Rem_EstadoRemision
  (BrwRemisiones.prg:8248) marca VENCIDA por fecha_vigencia sin ver si ya se pagó. Y al buscar por folio la
  etiqueta sigue diciendo "Del 01/12 al 14/12 · 1 remisión" aunque la búsqueda ignora las fechas.
  **Hechos:** vencida y liquidada en CxC → PAGADA verde, fuera de Vencidas (3f26380; pagada sin vencer sigue
  PENDIENTE = pendiente de facturar); línea "Folio B00028583 · todas las fechas" (8616a16). Probados en pruebas.
- **Agregados al exe (17-dic, compilan):** ventana de abonos con "Aplicar y timbrar" / "Aplicar sin timbrar" (d842422);
  Cobranza PPD se queda en el complemento timbrado (411d5e1); la lista de facturas de la NC incluye PUE y liquidadas,
  saldo 0.00, las 500 más recientes (c66a271). NC a factura PUE: con el exe anterior se puede escribiendo el folio.
  No resta las NC anteriores de la misma factura PUE.
  Caso B00047376 (PUE, 02/12/2026, 53,767.96, sin cargo en CxC): la contadora ya hizo la NC (17-dic).
- **Pago 94 (Carlos Gutemberg, 49,417.12, 17-dic):** NC B00047791 (2,600.90, pronto pago) a B00047313/25/26 grabada
  antes que los abonos; complemento B00047796 generado con saldo anterior = pagado e insoluto 0 (correcto). Se le
  dijo que ya lo puede timbrar; **TIMBRADO** (20a86860-…, visto en el servidor el 21-dic). Ella creía que la NC no se restaba.
- **NC después del pago (d4c51bf, compila):** con MENOS_NC el complemento resta las NC aplicadas después de registrar
  el pago (antes solo el sustituto). Falta probar en pruebas: factura 1,000, pago 900 sin timbrar, NC 100, generar
  complemento → anterior 900, pagado 900, insoluto 0; y un pago sin NC igual que antes.
- **Letras blancas (17-dic):** Generar complemento (4352f41) y Registrar pago (c09e187) con commit; segunda vuelta
  (letra negra en todas las celdas del renglón con fondo de color, también Cargos y Abonos) y Detalle del pago sin
  abonos cancelados + encabezado en negro: sin compilar. Era Cargos y Abonos (observación del script 32). Antes:
- **Pendiente:** letras blancas en el renglón seleccionado (la contadora no veía el pago). Posibles: lista de pagos
  de Generar complemento (rosa, ModComplementosCxC BrwPagosDrawCell) y Registrar pago (verde/naranja,
  ModAbonosCxC BrwDetallePagosDrawCell): cambian el fondo sin poner letra negra. Falta saber la ventana.
- **Preguntar a la contadora:** qué necesita con B00047396.
- **Exe nuevo para MOEL — LISTO para instalar** (B00044570 liquidada y parcialidad 8890f2e ya hechos). Lleva:
  búsqueda por folio (Remisiones, CxC, Cobranza PPD), botón Abonos con cursor en la remisión, abonos sumando,
  PAGADA y línea de folio en Remisiones, SesionBDLatin1 en todo el sistema, la parcialidad sin cancelados y
  el aviso de actualización con la fecha del exe en el título (9813728) y F2 en Remisiones (50b45aa).
  Antes: probar en pruebas la parcialidad (abono, cancelar el pago, otro abono → parcialidad 1). Instalar: copiar a
  `\\Winserver\cfdi_moel950228rs9`; las PCs se actualizan solas al entrar.
- **F2 no abría la nueva remisión** (reporte MOEL 15-dic; 50b45aa, compila): al abrir Remisiones, el menú principal se
  quedaba con el cursor y F2/Enter no hacían nada hasta dar clic en la lista. También: F2 desde los filtros; en la
  captura, F2 en RFC busca cliente y en Vendedor busca vendedor (en los demás campos agrega artículo).
  Mientras se instala el exe: dar un clic en la lista y luego F2.
  Falta probar: F2 y Enter al entrar sin tocar el mouse; F2 después de Cancelar, de un botón de periodo y al volver de
  otro programa; F2 en RFC (vacío y con parte del nombre) y en Vendedor. Confirmar con MOEL ya con el exe nuevo.
- **`:Valuea` corregido** (1decbe1, compila): cliente sin lista de precio toma la lista 1 (BrwRemisiones.prg:2461).
  Falta probar: elegir un cliente sin lista de precio; sin error y "Precio cliente" en 1.
- **Acuse de cancelación con VirtualXML (visto 15-dic; HECHO 6bf0503, ver 0n):** CancelarVXML no recibe ni guarda el acuse, pero
  MostrarResultadoCancelacion dice "Acuse guardado en: ..." con un 202. La DLL VXML_x86.dll (sep-2026) sí trae
  `VXML_RecuperaAcuseCancelacion` (7 parámetros); falta el wrapper en Mod_VirtualXML_API.prg y llamarla tras el 202.
- **Actualización automática en la PC de la contadora (visto 14-dic):** sale "Hay una versión nueva del sistema. Se
  actualizará y volverá a abrirse." solo con Aceptar (así está hecho: la actualización es obligatoria, no pregunta) y al
  dar Aceptar "no pasa nada, se cierra y continúa". Por revisar en su PC:
  1. `ACTUALIZAR_EXE.log` junto al exe (ModActualizarExe.prg): si dice "Actualizado; se abre la version nueva", sí se
     actualizó y lo que vio fue el reinicio; si dice "No se pudo renombrar" o "Fallo la copia", no se actualizó.
  2. Si el aviso sale otra vez al volver a entrar (no debería: la copia conserva la fecha del servidor).
  3. "Destino" del ícono (exe local en `C:\...` o el del servidor) y fecha del exe local contra el del servidor.
  **Hecho (9813728, compila, 15-dic):** fecha del exe en el título de la ventana principal; aviso grande y barra de 1 a 10
  al actualizar; "Actualización realizada" (versión nueva y anterior) al entrar con la versión nueva, si encuentra y
  borra el `CFDI_OREGANO_*.old`. En la primera actualización MOEL todavía ve el aviso viejo sin barra (la hace el exe
  anterior), pero sí "Actualización realizada" y la fecha en el título; la barra sale desde la siguiente.
  Falta: probar en la PC de desarrollo (un `CFDI_OREGANO_prueba.old` junto al exe; y dos exes para ver la barra).

## 0g. 2026-12-14 — Facturas OG: timbrar varias con ventana de avance
- **Hecho (3a64ba1, compila):** en lugar del resumen al final, una ventana con un renglón por factura (folio,
  cliente, forma de pago, importe y estado: EN ESPERA → TIMBRANDO azul → TIMBRADO verde con palomita / SIN TIMBRAR
  rojo con X; YA TIMBRADA en gris). Al final, resumen y botón Cerrar; con "Timbrar y apagar" se cierra sola a los
  5 s (`AppData:lApagarPC`). Si el RecNo ya no trae el folio esperado, la busca por folio (OG_IrAFactura).
  Registro en `OG_TIMBRAR_VARIAS.log` junto al exe.
- **Falta probar** (en @pruebas): varias con una ya timbrada; una que falle (p. ej. sin CP) y que las demás sí se
  timbren; "Timbrar y apagar"; revisar el log.

## 0d. MOEL 2026-12-07 — pago mal registrado, cancelar y devolución de remisiones
- **Pago CxC No. 30** (CTE01622, 12,524.69, REP B00047507 SIN timbrar). **Eliminar pago no timbrado** (2544dff):
  en el detalle del pago, botón "Eliminar pago (REP sin timbrar)" en COMPLEMENTO GENERADO; AutorizarOperacion
  ELIMINAR_PAGO_SIN_TIMBRAR; CancelarPagoCxC( ..., lSinTimbrar ) cancela abonos, recalcula facturas, pago CANCELADO
  y REP a 'C'. Falta: probarlo en copia y eliminar el pago 30 desde el sistema (el script 25 queda de respaldo);
  la contadora vuelve a capturar el pago. No reactivar B00047507 en SIA.
- **Cancelar remisión** (a34c0ae): botón de la pantalla nueva, motivo, sustituta, AutorizarOperacion, bitácora en
  bitacora_autorizaciones; no deja si está facturada, con NC o con abonos. Falta: pruebas en copia. Primer caso B00030705.
- **Devolución / ajuste de remisión** (771cd9c, compiló): no fiscal, en "Más" en lugar de "Nueva nota de crédito"
  (N C toma el cliente del panel y en la lista llega vacío; su NC nunca se aplica). Abono DEVOLUCION_REMISION con el
  folio de la remisión e id_fila_relacionada al cargo, sin pago; folio del punto de venta obligatorio y único por remisión.
  Falta: pruebas en copia. Primer caso B00030100 (pago 3,134.20 del 12/11 por CxC → Abonos, devolución 133.37 nota FA 4660).
- **Cancelar devolución** (a30610f): Más > Cancelar devolución; abono CANCELADO, clave DEVREMX|id (se puede recapturar
  el folio PV), saldo recalculado = cargo − abonos activos. Falta: pruebas en copia.
- **Aplicar a CxC al guardar** (254111f): al guardar una remisión a crédito pregunta si se aplica; sigue el botón manual;
  no duplica. Sin cargo generado (días de crédito 0) ya no se marca APLICADA.
- **Ventana grande** (09a4188): AvisoGrande / InfoGrande / PreguntaGrande en ModConfirmarAccion; todos los mensajes de
  Remisiones. Otras pantallas siguen con Msg*: cambiar una a la vez si el usuario lo pide.
- **Columna CxC y filtro "Sin aplicar a CxC"** (4d3e0d7, 67fff11): SIN APLICAR / saldo en gris / LIQUIDADA / REVISAR,
  desde el cargo real. Falta: pruebas en copia y revisar ancho en 1024x768; consulta de diagnóstico de remisiones a
  crédito sin cargo o con marca distinta (en la conversación del 2026-12-07).
- **CxC: remisiones identificadas** (27ac13a, a4135c5): Estado de cuenta sin amarillo por la nota del corte de saldos
  (y el renglón seleccionado ya no queda blanco sobre amarillo); clientes con cargos de remisión en azul en el maestro;
  columna "Tipo" REMISION/FACTURA en el detalle (Fecha, Folio y Tipo en azul para remisiones). Falta: pruebas en copia.
- **NC: Importar artículos desde folio SIA** (pedido de la contadora 2026-12-08). Paso 1 hecho (790fdda): botón en la
  barra de conceptos, caja + folio, reemplaza las partidas de la NC no timbrada (rfc_alumno='SIANC',
  matricula_alumno = folio SIA); no marca nada en SIA. Paso 2 hecho (b8f8c68): borrar artículos importados,
  AjustarAplicadoNC (una factura: aplicado = total; varias: aviso; aviso si pasa del saldo CxC) y Documentos relacionados ya no
  regenera las partidas importadas. Varios folios (c74d56e): si la NC ya tiene artículos de SIA pregunta Sumar folio /
  Reemplazar (no suma el mismo folio dos veces); ventana del folio con foco en el folio, caja A y sin folio vacío.
  Paso 3: pruebas en ambiente de pruebas.
  Falta un folio de devolución real de MOEL para confirmar que las devoluciones están en SIAMVENT/SIADVENT.
- Revisión 2026-12-08 (script 16 en vista previa): nada que aplicar. NC B00047466 (16,590.73 → B00047219) en estatus P,
  falta timbrarla; luego cancelar B00047123 (motivo 02, sin abono). Preguntar si B00047492 duplica a B00047391 (B00046131).
- **Liga remisión–factura por ticket** (018f86f, ModRemisionFactura.prg): al timbrar una factura de ingreso, las
  remisiones de sus tickets (matricula_alumno) quedan FACTURADAS; cargo REMISION sin abonos se cierra con bitácora
  (cxc_bitacora_ajustes, origen FACTURA DE REMISION); con abonos solo aviso. Al cancelar la factura se revierte y se
  vuelve a ligar a la sustituta. Script 26 (diagnóstico) en producción 2026-12-08: 36 remisiones con cargo, 0 con ticket
  facturado (sin doble cargo). Script 27 (carga inicial, 6d38802) aplicado en producción 2026-12-08, lote
  REM27-20261208-140647: 40 remisiones sin cargo quedaron FACTURADAS (544,373.13). Quedan 22 para la contadora:
  cliente distinto (7 de Edgar Magdiel → Clara Luz Pérez Méndez, etc.), solo facturas P viejas (¿eliminarlas?),
  B00029157/B00029160/B00029161 comparten tickets (B00029160 parece duplicada).
  Falta: pruebas en pruebas (cerrar cargo, cancelar factura, remisión con abono).
- **Reporte de ventas de Remisiones** (2026-12-08): ya no suma canceladas; NC de remisión restan; facturas solo timbradas
  (4e972c9). Sección opcional de remisiones canceladas en PDF y Excel + filtro sin bloqueo (c24b252). Noviembre MOEL:
  remisiones 2,744,165.94 → 2,566,451.70; facturas 7,036,592.41 → 6,229,822.78 (script 28). Falta: copiar
  Reportes\RepMensualRemisiones.fr3 a MOEL con el exe; revisar B00030095 (cancelada con estatus_cxc PENDIENTE).
- **Facturas no timbradas** (pedido MOEL 2026-12-08): descartar (estado DESCARTADA, no borrar) con autorización,
  motivo y bitácora; validar sin UUID/XML/PAC/CxC; aviso si el ticket SIA quedó marcado. Hecho: script 29 (diagnóstico),
  paso 25 (columnas descarte_*), script 30 aplicado (lote CXC30-20261208-200120: cargos 29 B00046521 y 34 B00046527
  cancelados). Pantalla ModFacturasNoTimbradas (paso 2, 2fc0f30: clic derecho en Facturas SIA). Paso 3 (0a99803):
  Últimas facturas y Facturas filtradas ocultan estatus D (en filtradas sí salen buscando por folio); Timbrar y
  Editar avisan y no hacen nada con D. Faltan pruebas en ambiente de pruebas (descartar, vista Descartadas, ticket SIA).
- **Antigüedad de saldos** (Etapa 1, para el 18-dic; ModAntiguedadSaldos.prg, botón en Cobranza PPD). Hecho: paso 1
  resumen por cliente con filtros y totales (3ecbc90), paso 2 detalle por cliente (2067538), filtros más grandes y
  botones de Cobranza PPD en dos renglones (e9ca799), paso 3 Excel resumen/detalle y PDF resumen (2f86b6d). Estado de cuenta del cliente (d59c9c8), filtro por situación con
  colores (0c1cbe4), Excel sin acentos (0c269eb), ordenar por columna (4378515, probado). Estado de cuenta revisado con
  GLADIS ZERDA (XIA): cuadra. Botón "Ver en Cobranza PPD" (filtra por el cliente, 2026-12-10). Etapa 1 completa;
  falta: pruebas de Excel/PDF con filtros y de Ver en Cobranza PPD.
- **Remisiones: encabezados vacíos** (2026-12-10): 30 en la copia de MOEL (folio sin serie, total 0, sin cliente ni
  partidas; el último del 01/12/2026). Hacían tronar el timer (BASE/2022, corregido bf8f52c) y ya no se ven en lista ni
  tarjetas (019aa0b). En pruebas no se reproduce (Nuevo + cerrar / pestaña / otra ventana): probablemente de versiones
  anteriores a de2c3dc. Decisión del usuario: dejar los 30 así. Solo vigilar en producción (fecha_remision >= 2026-12-08).
- **Facturas OG: cancelación 201 y timbrado ADS** (e11b984, 2026-12-10): reloj/naranja, Consultar estatus de cancelación
  (clic derecho) y no reenvía si ya hay una en proceso (SOS ya lo tenía). Timbrar ya no truena sin conexión a Orégano Touch
  (restaurante con OG viejo en ADS: la factura sí se timbró, faltó el PDF). Falta: pruebas.
- **Facturas OG: editar cliente** (2026-12-10, 941b078): Editar datos/domicilio del cliente sin cliente elegido tronaba
  con BASE/1081 (reporte de un cliente). Ahora valida clave y RFC. Falta prueba del usuario.
- Correcciones 2026-12-08: fuentes de ventanas y folio grande (2f12b52), Aceptar relee el encabezado (2f12b52),
  Editar/doble click en Facturas filtradas (32389e5), búsqueda rápida al editar desde Facturas filtradas (c74d56e). Ventana de Facturas SIA y Remisiones "se desajusta"
  al cambiar de programa: se vuelve a maximizar al activarse (feb08b0); falta confirmar en MOEL.
- **NC mismo concepto** (2026-12-09, 53f3c01): BrwDetalleDR deja repetir concepto en la misma factura; solo pregunta si
  el renglón es idéntico. REP B00047578 revisado con script 31: correcto (criterio b, insolutos 0, cargos liquidados).
- **Remisiones: ocultar resumen** (pedido MOEL 2026-12-09), por pasos: 1) parámetro por empresa
  ocultar_resumen_remisiones (MOEL=SI) y tarjetas ocultas; 2) botón "Ver resumen" con AutorizarOperacion, se oculta al
  cerrar o tras 10 min sin uso; 3) importe oculto en la línea "Del … al … · N remisiones"; 4) Reporte de ventas pide
  AutorizarOperacion (todas sus variantes); 5) consulta de la lista preparada para filtrar por vendedor.
  Hecho: pasos 1-4 (b4a0f74, 7ef4b53, feb08b0); paso 27 deja el resumen oculto por omisión en todas las empresas;
  además botón Aplicar en Del/Al, lista sin congelarse (LEFT JOIN agrupado) y orden ascendente por fecha. Paso 5 hecho: Rem_VendedorDelUsuario()
  (hoy devuelve "") filtra lista, tarjetas y reporte de ventas; en la Etapa 2 solo se llena esa función.
  Etapa 2 (no ahora): con PIN/roles el encargado ve el resumen sin contraseña y el vendedor nunca; el vendedor solo ve
  sus remisiones en lista y reportes; encargado y contadora ven todas.
- **Editar remisión aplicada** (d253d78, 2026-12-10): con abonos solo consulta; sin abonos pide AutorizarOperacion
  EDITAR_REMISION_APLICADA y al terminar (Aceptar, Cancelar o cerrar) el cargo toma el nuevo total, con bitácora
  CARGO_AJUSTADO (lote REMEDIT-folio) y maestro recalculado. Botón del rango Del/Al ahora dice "Filtrar".
  Falta: pruebas en copia (sin abonos, con abonos, pendiente).

## 0l. 2026-12-19 — ventana de OG, centavo en NC y documentos relacionados (compila)
- **OG, Timbrar varias no cerraba** (b386932): botón Cerrar propio, Esc o Alt+F4. NO instalar en El Mesón ni Galerías un exe
  anterior a este commit. Falta: confirmar las pruebas en `sw-sapiens@pruebas` (Cerrar, Esc, Regresar).
- **NC no timbraba por 0.01** (071d713): 416.91 contra 416.90 (facturas 46745 a 46749). Importes a centavos; 1 centavo ya no bloquea.
  La contadora la puede corregir con el exe actual: Editar → Documentos relacionados → Salir (no desde la lista). Falta su respuesta.
- **Documentos relacionados desde la lista** (bf5434a): tronaba en CalculaTotal y podía cambiar la fecha de los conceptos, el IVA
  o el total. Falta: revisar en MOEL si hay conceptos con fecha distinta a la de su factura.
- **Columna "Rel." en Facturas SIA**: cuántos CFDI relacionados tiene cada factura (últimas facturas y filtradas) (7befd7e). Falta probar
  y medir la carga con la base de MOEL.
- **Botón "Ver Doctos"** (antes no hacía nada): ventana de consulta con folio, relación, importe, total, cancelada y UUID. El panel de
  abajo en Facturas filtradas mostraba los relacionados de la otra pestaña; corregido. Falta compilar y probar.
  Después, si se quiere: qué NC/REP afectan a una factura.
- **Remisiones con total distinto en la lista y en el PDF** (contadora, B00029908: lista 9,468.68, PDF 8,253.13): 262 en MOEL,
  del 02-ene al 21-nov-2026. La lista usa `remisiones_historico.total`; el PDF suma las partidas. Al menos 60 traen el total de
  otra remisión cercana: causa probable, la mezcla con varias PCs corregida en de2c3dc (2026-12-05). Ninguna después del 21-nov.
  Comparadas con el ticket: 226 son seguras (PDF = ticket al centavo) y van en `33_CORREGIR_TOTAL_REMISIONES.sql` (vista previa,
  bitacora y reversa; probado con datos simulados, falta correrlo en la copia y en MOEL). 36 por revisar: 18 traen articulos que no
  cuadran con su ticket (en 13 parecen ser de la remision siguiente, con varios tickets o sin folio de venta) y 18 apartadas
  (varios tickets, sin folio, canceladas o aplicadas). Copia: 225 y 37. SERVIDOR (33_34_SOLO_LECTURA, 19-dic): 223 y 39, revisado, visto bueno; el usuario los aplica el domingo 2026-12-20 (avisa antes).
  Cargos CxC (datos del servidor, 19-dic): 6 con importe equivocado (B00029488, B00029826, B00029902, B00030106, B00030117,
  B00030125); saldo 19,868.41 debe ser 50,157.31; B00030117 debe 20,379.19 y esta LIQUIDADA en 0. `34_CORREGIR_CARGOS_REMISIONES.sql`
  con reversa, probado con datos simulados. Lectura siempre en el servidor. Para aplicar: todos fuera, respaldo, 33 y COMMIT, 34 y COMMIT (33 = 223, 34 = 6).
  APLICADOS en el servidor el 2026-12-20: 33 = 223/223/223 y 34 (6 cargos); la lectura posterior da 0 CORREGIR y 33 REVISAR. Resultado 4 recibido.
  Script 35 (12 pares: mueve 134 articulos, borra 61 repetidos de B00030431) con lectura y reversa, probado con respaldo de agosto mas datos simulados.
  APLICADO en el servidor el 2026-12-20 (bitacora segun el usuario: 33 = 223, 34 = 6 + 1 abono, 35 = 134 + 61 + 24). Fuera del 35, esperan a la contadora: B00028938/40/41/42, B00030442, B00030360 y B00028903.
- **Remisiones, lista: totales de la seleccionada** (subtotal, descuento, IVA, TOTAL) debajo del detalle (TNoEdit), sumados de los articulos;
  TOTAL en rojo si no es igual al Importe. Compila; falta probar en monitor de 1024.
- **Remisiones, Subtotal = el de SIA** (RemisionSubtotalLinea, ModImprimeRemision.prg): lista, edicion y PDF suman la columna SUBTOTAL del ticket en
  vez de cantidad * precio; 1,466 de 5,140 remisiones de MOEL mostraban hasta 3.21 de diferencia contra el Total. Total e IVA no cambian. Compila; falta probar (B00030825 = 6,515.32).
- **Remisiones, eliminar/modificar un artículo y Cancelar** dejaba el total anterior: ahora se graba en el momento. Otra falla, no la
  causa de las 262. F3 ya no borra en solo consulta. Compila; falta probar.

## 0p. 2026-12-22 — Correo, folio interno y vendedor
- **OG: Gmail 400 "Invalid To header"** (gringoschicken, Jacqueline Peña): carácter invisible en el correo del
  cliente. `CorreoLimpio` en ModEnvioDeCorreo (8168260). Mientras llega el exe: borrar el correo y escribirlo a mano.
- **ModZipSendEmail** (ZIP al contador) ya usa el módulo nuevo (c09d173). Una sucursal de OG no puede enviar: actualizar
  el exe, revisar `cacert.pem` y la cuenta de correo de esa base; límites 8 MB por archivo (Correo Orégano) y 20 MB (SMTP).
- **Cancelar/Reactivar folio interno** (d635645): ventana grande, Enter = No. **Hecho (2026-12-23, compila):** en facturas timbradas
  (UUID con guion) ya no se puede cancelar el folio interno: aviso grande → usar Cancelar CFDI. Reactivar una C timbrada
  sigue permitido con advertencia (SIA, OG, Rozep, SOS).
- **Cobranza PPD por vendedor** (07bbecc) y **Antigüedad de saldos** (f98ff79, combo fijo; ya filtraba por el vendedor del cargo).
  Reportes CxC: decidir A (PIN al abrir CxC) o B (CxC sin vendedores).
- **MOEL NC con artículos de SIA sumaba dos veces la devolución** (2026-12-22): con "Conservar y agregar" quedaban el
  concepto de Documentos relacionados y los artículos. Ahora la pregunta muestra los dos importes y ofrece "Quitar
  concepto"; Reemplazar también pregunta (ebec20b). Falta: la contadora corrige su NC (Importar → mismo folio →
  Reemplazar → Quitar concepto; total esperado 861.31) y revisar la pantalla antes de timbrar.
- **OG ISR automático**: aviso visible al aplicarlo (31a207c). Erika (OG) usaba el botón Manual; sus sucursales quedaron con
  `factura_manual='NO'` (2026-12-22). Renglón con descuento: usa el total neto (cea0187); las importaciones de ticket
  graban descuento 0, así que no pasaba.
- **MOEL NC B00048041 (CFDI40108)**: artículos de SIA con descuento; SIA da el SUBTOTAL ya neto y se restaba otra vez
  (157.68 en vez de 165.17). Corregido en ImportarArticulosNC (15e62b4). Falta: con el exe nuevo, Importar → mismo folio →
  Reemplazar; revisar vista previa (Subtotal 149.88, Descuento 7.49, IVA 22.78, Total 165.17) y timbrar.
  Revisado: las facturas importadas de ticket no tienen el error (usan subtotal bruto y base neta).
- **MOEL NC B00048050 (861.31)**: Cambiar devolución por el artículo del folio 66283; XML correcto; SW CFDI40999 por
  CondicionesDePago="" porque MOEL tenía exe anterior a 73e1b43 → poner CONTADO y copiar el exe nuevo a MOEL.
- **NC de facturas PUE**: igual que PPD; no mueven CxC (explicado a la contadora 2026-12-23).
- **B00048047 (NC 165.17, artículo 1303016)**: SW CFDI40999 por CondicionesDePago=""; corregido (73e1b43). XML correcto
  (Subtotal 149.88, Descuento 7.49, IVA 22.78, Total 165.17). Revisar que B00048041 (mismo artículo) no se timbre también.
  La NC de 861.31 quedó solo con sus conceptos (la contadora no agregó los artículos).
- **NC importar artículos, varios conceptos y selección** (bb331cc, 2026-12-23): con varios conceptos (pronto pago +
  devolución) solo se cambia el renglón DEVOLUCIÓN por los artículos ("Cambiar devolución" / "Sumar sin quitar");
  folio con varios artículos abre lista con casillas (Todos/Ninguno) y pide piezas a devolver (importes en proporción).
  Falta: probar en pruebas. Mientras, la contadora usa ticket de devolución en SIA. Pendiente la NC de 861.31
  (10 pronto pago + devolución 66.50) y B00048041 (Reemplazar con el folio original, no el 66467).
  Importes en cero NO sirven (CFDI40166). Si el ticket no cuadra con la devolución: opción de poner los artículos
  en la descripción del concepto: HECHA (da65d0c; solo con un renglón de devolución). Falta probar.

## 0o. 2026-12-22 — OG: Timbrar y apagar desatendido (e9a0959)
- Con "Timbrar y apagar" ningún mensaje espera Aceptar: siempre va por Timbrar varias (también con una factura), la ventana
  grande / MsgBoxOG / MsgMemo se anotan en `OG_TIMBRAR_VARIAS.log`, y un timer cierra los MsgStop/MsgYesNo de Windows
  (las preguntas quedan en No: p. ej. fecha de más de 70 h → no se timbra). Error a media corrida: al log y se apaga igual.
- En ambiente de pruebas del PAC no apaga la PC (aviso al final).
- **El usuario lo pone en producción la noche del 22-dic** (globales). Falta: su comentario; revisar el log al día siguiente
  si hubo rojos.

## 0n. 2026-12-21 — MOEL timbra con SW Sapiens; precio cero; acuse VirtualXML
- **MOEL se quedó sin timbres de VirtualPAC** (no los ha comprado) y **ya timbra con SW**: la primera factura timbró bien.
  La lista de paquetes de timbres es el artifact "Paquetes de timbres CFDI — Orégano Software" (claude.ai, 24-nov), no una tabla.
- **B00047793 (Carlos Gutemberg, 26,043.74): CFDI40174** por SKO-10295 con precio $0.00 (Traslado con Base 0). El precio cero
  viene del ticket de SIA (el programador de SIA confirma que hay artículos con precio cero). Corregido (9e1fcf0): renglón en 0
  va con ObjetoImp 01 sin traslado (no bastó: el SAT respondió CFDI40166, ValorUnitario debe ser > 0). Corrección final
  (f389aa1): el renglón sin IVA con importe 0 **no va en el XML** (SW y VirtualXML); los totales no cambian, el PDF sí lo
  muestra. **B00047793 timbrada 2026-12-22.**
- **Aviso de precio cero** al importar un ticket de SIA a la factura (9784096). Falta probar con el ticket de B00047793 sin timbrar.
- **Acuse de cancelación con VirtualXML** (6bf0503): `VXML_RecuperaAcuseCancelacion` después del 202; el mensaje solo dice
  "Acuse guardado" si el archivo existe. Con SW ya se guardaba (salvo 201 confirmado después). Falta probar en pruebas.

## 0m. 2026-12-21 — OG: CFDI40218 al timbrar la global de tickets (2b293d0)
- La global con tickets con y sin IVA no llevaba el traslado 0% en el comprobante (mismo defecto de la papelería, 50c3eb5).
  Corregido en Mod_Cfdi40 (SW) y Mod_VirtualXML_OG. **El cliente ya timbró con la corrección.**
- Falta: saber por qué hay tickets sin IVA en esa global (¿tasa 0 real o ticket mal grabado?) y llevar el exe a los demás OG.

## 0j. 2026-12-18 — El Mesón: tickets de clientes también en la factura global (fce6267, compila)
- **Causa:** "Timbrar varias" no marcaba el ticket en `mesas_historico` (tot_facturado); además facturas en partes, centavos
  y público en general con ticket. Ahora una y varias lo marcan (`ActualizaMesasTimbrado`), con aviso si no se pudo, y la
  global (normal y kilos) deja fuera los tickets con factura de cliente timbrada completa (`OG_TicketsFacturados`).
- **Sin cambio:** un ticket capturado sin timbrar sí entra: timbrar primero a los clientes y al final la global.
- **19-dic:** 1) correr la consulta de tickets en las dos facturas (entregada en el chat; solo lee) y guardar el resultado;
  2) respaldo de la base y del exe; instalar el exe nuevo con todos fuera. Mientras tanto, timbrar de una por una.
- **Falta probar** (en pruebas): varias con 2 tickets → no aparecen en las ventas del día; ticket facturado en parte → entra
  solo lo que falta; lo mismo en kilos; revisar `OG_TIMBRAR_VARIAS.log`.
- **Globales ya timbradas con duplicados:** decide su contador; no cancelar antes.
- **Timbrar varias en una sola ventana** (4b93943, compila, 18-dic): la lista con forma de pago e importe sale desde antes de
  timbrar (Regresar / Esc / Timbrar) y el estado se llena ahí mismo; si no caben todas, la lista avanza sola. Falta probar:
  Regresar y Esc, una ya timbrada, más de 30, Timbrar y apagar. Se prueba primero en una sucursal abierta, antes que El Mesón.

## 0k. 2026-12-18 — MOEL: pronto pago, ticket en NC (compila, faltan pruebas)
- **Remisiones, Devolución / ajuste** (d8d996f): combo "¿Qué va a registrar?" devolución o descuento por pronto pago; se
  registran por separado, un descuento por fecha y remisión. Probar: descuento, devolución y cancelar cada uno.
- **NC que se congelaba al jalar el ticket** (5ca7be5; causa probable, sin confirmar con la contadora): busca por índice en las
  demás cajas y dice en cuál está; búsqueda sin índice máximo 5 s. Falta saber folio y caja que usó, y si era venta o devolución.
- **NC con artículos y descuento juntos** (f5e87fb): al importar pregunta "Conservar y agregar" o "Solo artículos". Probar que
  el total de la nota y lo aplicado a CxC coincidan antes de timbrar. Preguntar a la contadora la relación, 01 o 03.

## 0. Instalar el exe nuevo en MOEL
**Plan 18-dic (exe compilado después de f5e87fb; no usar los anteriores), en este orden:**
1. Antes, en pruebas: pago sin complemento → Generar complemento desde el panel de pagos → Timbrar ahora; y NC después del
   pago (factura 1,000, pago 900 sin timbrar, NC 100: anterior 900, pagado 900, insoluto 0).
2. Con todos fuera del sistema: respaldo de la base y del exe anterior; abrir el exe nuevo primero en el servidor (pasos de
   estructura); después copiarlo a la carpeta compartida junto con RepMensualRemisiones.fr3.
3. Script 32 (vista previa, aplicar, COMMIT) y enseguida el sustituto de B00047395 (Cobranza PPD, B00046224, pago 11).
4. Sustituto de B00047392 (Cobranza PPD, B00046730): anterior 7,081.82, insoluto 0.00.
5. Ya timbrados los sustitutos, cancelar B00047395 y B00047392 con motivo 01. Si quedan en proceso, solo consultar.
**Hecho 2026-12-20 en el servidor de MOEL (exe nuevo):** script 32 aplicado con COMMIT (pago 11: abono 990 CANCELADO,
B00046475 regresa a 3,454.22, B00046224 en 0). Sustituto **B00047946** (21eab885-9f2b-47da-abfe-01dab2f55254) timbrado
y **B00047395 cancelado** motivo 01. Sustituto **B00047947** (9c370744-c341-459f-814a-da467c313b05, pago 9, B00046730 7,081.82 → 0.00) timbrado y
**B00047392 cancelado** motivo 01 (20:50, verificado: X/X en facturas_historico). El PAC respondió "Cancelado ante el SAT"; la consulta de estatus no respondió
(la ventana ahora lo dice como cancelado confirmado por el PAC, 026eb8a). Confirmar en el verificador del SAT.
Pendiente: la tarjeta "Complementos sin timbrar" es el **pago 3** (FREEMAN NEPHTALI NUCAMENDI AVENDAÑO, 05/11/2026, 4,045.37,
REP B00046844 del 18/11 sin timbrar, factura B00046819), no el de Carlos Gutemberg. Revisado 21-dic: no hay otro REP en el
sistema; la factura es del 17/11 y el pago dice 05/11 (antes de la factura). **No timbrar** hasta que la contadora confirme
si se pagó y en qué fecha.
Búsqueda de remisiones sin el folio del ticket de SIA (c56a422): compila, va en el siguiente exe.
Regresar a la versión anterior NO es automático: la actualización nunca baja de versión; hay que copiar el exe viejo en cada PC.

**Servidor hecho** (exe copiado por el usuario; paso 22 aplicado en WINSERVER el 2026-12-05 05:58).
**2026-12-07:** exe nuevo en el servidor, paso 24 aplicado, `ruta_actualizacion` = `\\Winserver\cfdi_moel950228rs9`,
modo de crédito AVISO con 0 días de tolerancia.
Revisión del 2026-12-06, todo OK:
- `rep_saldo_anterior` = `MENOS_NC`.
- Script 02 con COMMIT: cargo 439 (B00047374, $10,160.37) CANCELADO, saldo 0. Consulta C vacía.
- Consulta B: sin diferencias reales (B00047123 cuadra: 15,055.12 − desc. 752.76 + IVA 2,288.37 = 16,590.73).
- Consulta A: partidas huérfanas `47448` (NC B00047448 a medias, sin timbrar; se rehízo como B00047452
  timbrada por 5,432.96) y dos con folio `0` de 2025 → DELETE de las 3 con COMMIT (confirmado 2026-12-07).
Falta:
- Ver si las PC tienen copia propia del exe (los pasos 20 y 21 los aplicó la PC "CAJA"): revisar "Destino"
  del ícono; si es `C:\...`, reemplazar el exe en cada PC el lunes temprano.
- (Ya resuelto el 2026-12-07) El exe anterior no llevaba: concurrencia Remisiones (de2c3dc) y Facturas (1d21190), actualización
  automática (15fb426, paso 23), avisos de espera (ab0e273) ni control de crédito (paso 24, 6571c8a, 34669ea).
- **Paso 24 en MariaDB 5.5 copia facturas_historico (ALTER lento):** abrir el exe nuevo primero en el servidor,
  fuera de horario, y hasta después dejarlo en la carpeta compartida.
- Actualización automática: después del paso 23,
  `UPDATE cat_empresas SET ruta_actualizacion='\\\\Winserver\\cfdi_moel950228rs9';` (diagonales dobles).
  Cada PC necesita UNA copia manual del exe nuevo; desde ahí se actualiza sola.
Recordar: los scripts de auditoría dejan la transacción ABIERTA; `COMMIT` en la misma pestaña de HeidiSQL.

## 0c. Control de crédito — MOEL (fecha 18-dic) — Etapa 1 con commit, faltan pruebas
Paso 24 (913f866), ModAutorizaciones.prg (ca82f61, 5feb259, 6571c8a), Remisiones (34669ea).
- `cat_empresas.modo_control_credito` APAGADO | AVISO | BLOQUEO (MOEL arranca en AVISO) y
  `dias_tolerancia_vencido`. Límite = `cat_clientes.limite` (0 = sin límite); `bloqueado`='SI' siempre.
- Facturas SIA: Ingreso PPD al Aceptar; antes de timbrar solo en BLOQUEO.
- Remisiones: a crédito al Aceptar; en Aplicar Remisión solo en BLOQUEO.
- Autorizar = contraseña de CxC → `autorizado_por`='CxC' (ya no vuelve a pedir) y `bitacora_autorizaciones`.
- Se configura en Empresas, pestaña "Cuentas por cobrar" (pantalla de Empresas en 6 pestañas, d324f35;
  correo con botón a Configurar correo; campos SMTP viejos quitados de esa pantalla).
Etapa 2 escrita 2026-12-11: paso 30 tabla usuarios_cfdi (dbe12ca); PIN y roles en AutorizarOperacion (39adace);
  pantalla Usuarios y PIN en Empresas > Cuentas por cobrar (3dd7913); Remisiones PIN al abrir/grabar, vendedor ve lo suyo,
  capturado_por, cambio de vendedor a bitácora (e7de0cf); Facturas SIA igual (8303e0a).
  NO dar de alta usuarios en MOEL hasta probar en copia. Cobranza PPD (07bbecc) y Antigüedad de saldos (f98ff79) ya filtran por vendedor. Reportes CxC: el menú de CxC no pide PIN;
  propuesta B (CxC solo administración/contadoras), espera decisión del usuario.
Falta: probar en copia AVISO / BLOQUEO / APAGADO y la Etapa 2 completa (usuarios, PIN, roles, filtros).

## 0b. Abono de 289,738.93 de CARLOS GUTEMBERG MORENO (MOEC900220Q87) — contadora
La NC B00047123 (25/11, 16,590.73, devolución) se timbró SIN relación y antes que la factura B00047219
(27/11), por eso no resta. Pasos que se le mandaron: NC nueva por 16,590.73 relacionada con B00047219
(03 devolución), timbrar → saldo 53,681.34; cancelar B00047123 motivo 02; aplicar el abono; timbrar REP.
Hallazgos para revisar con MOEL: B00046901 y B00046904 (116,299.11 c/u) y B00046903 (232,598.22 = suma,
sin ticket) ¿duplicadas?; NC repetidas sobre las mismas facturas (B00046707/712, B00046222/233/235,
B00044082/084/120/122, B00044126/127/128): verificar estatus en el SAT.

## 1. NC sin abono en CxC — MOEL
Hecho: 1a58112 (la NC timbrada crea su abono), d0429f6 (al cancelar la NC se revierte su abono),
8dbf526 (saldo anterior del REP por empresa, paso 20; MOEL en MENOS_NC), 59313fc (scripts 16).
- **Script 16 ya corrió en producción** (2026-12-04, con COMMIT): B00046730 quedó en saldo 0 con el abono
  de la NC B00047390 (372.73); B00046131 con la NC B00047391 (138.60).
- **REP B00047392**: se sustituye con relación 04 (sección 1c). No tocarlo hasta tener el sustituto.

**Pruebas del usuario**:
1. NC con relación 01/03 a una factura con cargo: baja el saldo.
2. Cancelar esa NC: el saldo regresa.
3. REP en MOEL: el saldo anterior ya trae restada la NC.
4. REP en otra empresa: el saldo anterior es el total.
5. Después de una NC, "Pagos sin complemento" no sube.
6. El abono de la NC no cuenta como parcialidad ni entra a `det_complemento_pagos`.
7. NC a una factura sin cargo: se timbra normal y avisa "no afecta CxC".

- **Futuro**: NC sustituta (motivo 01) después de cancelar la original, limitada al saldo.

## 1b. Cancelar factura no cancelaba su cargo en CxC — MOEL (595c403)
La observación "cancelación" (con acento) hacía fallar el UPDATE del cargo: desde el 18-nov toda factura PPD
con cargo cancelada ante el SAT dejaba el cargo vivo. Caso único: B00047374 (id_fila 439, $10,160.37), que era
toda la diferencia entre Cobranza PPD y el diagnóstico 13. Ahora las observaciones de CxC se graban sin acentos.
- Falta: probar en pruebas la cancelación de una PPD con cargo sin abonos (cargo CANCELADO, saldo 0).
- Falta: instalar y correr el script 02 (sección 0).
- Remisiones con cargo REMISION: 36 (2-4 nov, saldo $265,455.28), ninguna con ticket facturado (no hay
  doble cargo). Revisar con MOEL posibles duplicados entre cajas: B00030105/B00030106 y B00030123/B00030125.

## 1c. REP sustituto con relación 04 — MOEL (B00047392, Catalina Gálvez, factura B00046730)
**TERMINADO 2026-12-20:** B00047946 sustituye a B00047395 y B00047947 a B00047392; los dos originales cancelados (sección 0).
Mismo pago y mismos abonos de CxC (no se crea otro pago); saldo anterior 7,081.82, insoluto 0.00;
después cancelar B00047392 con motivo 01 y el UUID del nuevo.
1. Paso 22 de ModEstructuraBD: `facturas_historico.cfdi_sustituye` — hecho (ff35c40).
2. Generar el sustituto desde el detalle del pago (pago TIMBRADO: el botón dice "Generar REP sustituto") — hecho y
   probado en la copia de MOEL (679712c). Un sustituto sin timbrar se puede descartar.
   B00047395 (pago 11): la contadora confirmó (17-dic) que los 3,499.45 son de B00046224 y que B00046475 se debe.
   Script 32_REAPLICAR_PAGO_11.sql (2d0f644) probado en la copia; sustituto B00047777 timbrado en pruebas
   (04 con 84581c0b-…, B00046224 parcialidad 1, 3,499.45 → 0.00). Falta ver uuid_pago del pago 11 = UUID nuevo.
   En MOEL: correr el 32 justo antes de generar el sustituto.
3. XML con CfdiRelacionados 04 (VirtualXML y SW) — hecho (7e9b395), timbrado en pruebas con VirtualXML (B00047774).
4. Al timbrar, el pago pasa al UUID nuevo; "Cancelar complemento" del pago se niega y nombra el folio original; motivo 01
   encuentra el sustituto por `cfdi_sustituye` y no revierte abonos — hecho, compila (7dd241c).
5. **Prueba en curso (18-dic, pruebas):** factura B00046595, pago 96 (300.00): REP B00047778 → sustituto B00047782
   timbrado; el pago ya tiene el UUID nuevo, `cfdi_sustituye` correcto y al cancelar B00047778 con motivo 01 el sistema
   propuso B00047782. Resultado: B00047778 con `por_cancelar='S'` (solicitud en proceso), B00047782 vigente, los 4 pagos
   timbrados y saldo 0.00: **pasó**. Solo falta ver B00047778 pasar a cancelado al consultar el estatus (en pruebas puede no pasar).
   Confirmar el resultado de la prueba del paso 4 (pago nuevo → sustituto → timbrar → cancelar el original con motivo 01,
   el saldo no cambia). El bloqueo de producción ya se quitó
   (17-dic). La prueba pasó el 18-dic: ya se puede instalar en MOEL (sección 0).
6. Hecho (f40e584): la pregunta del sustituto dice "saldos corregidos por las NC" solo con MENOS_NC; con TOTAL, "los mismos saldos".
7. **Cobranza PPD — hecho (3878ea1, 103a9f7, 18-dic):** botón "REP sustituto" y botones en dos renglones; panel "Pagos de la
   factura" abajo de la lista (pago, forma, aplicado, estado del complemento, REP y UUID) con Generar complemento, Timbrar
   complemento, REP sustituto, Ver REP y Detalle del pago sobre el pago elegido. La generación está en
   GenerarSustitutoREPCxC (ModCxCUtilidades). Visto con los 4 pagos de B00046595. Faltan pruebas: Generar, Timbrar, Ver REP
   y Detalle desde el panel, y un pago aplicado a varias facturas.
8. **Cancelar el sustituto por error — hecho (4946682):** con motivo 01 sobre el sustituto, el mensaje dice cuál es el original
   que se cancela. Falta probar (B00047777, sin cancelar B00047395).

**REP B00047395 (KAREN JAZMIN ROMERO MORALES)** — OPCIÓN B elegida por la contadora (2026-12-05):
el pago 11 (01/12, 3,499.45 = total de B00046224) se aplicó 3,454.22 a B00046475 y 45.23 a B00046224.
El REP refleja bien ese reparto; el reparto parece equivocado (registrado con el "Registrar abono" anterior
a c3bddf8). Se hará un REP sustituto (04) con el pago reaplicado y después se cancelará B00047395 con motivo 01
apuntando al nuevo. Por eso el paso 2 incluye corregir los abonos del pago 11 antes de generar el sustituto.
- **Falta confirmar con la contadora (14-dic):** ¿los 3,499.45 completos a B00046224? ¿B00046475 sigue
  debiendo sus 3,454.22?
- Ni B00047392 ni B00047395 se han cancelado (notas de la contadora en los impresos). Que no los cancele ni
  los rehaga a mano hasta tener los pasos 2-5.
- Un solo nodo Pago por depósito: HECHO en SW (73e1b43, agrupa por id_pago_cxc; sin pago CxC un Pago por renglón).
  Falta: probar en sw-sapiens@pruebas (un abono a dos facturas → 1 Pago, 2 DoctoRelacionado; PDF "Pago 1 de 1").
  VirtualXML sin cambio.

## 1d. NC de SIA: error BASE/1081 y totales en pantalla — MOEL (3e4b7e2, ad9a3c0)
- BrwDetallePartidas: el folio de la partida siempre como texto (era 47448 en vez de B00047448).
- BrwFacturasSIA CalculaTotal: en NC la base sin IVA sale de subtotal_coniva (antes conceptos + IVA otra vez).
- Falta: probar en pruebas una NC con varios conceptos (total correcto en pantalla y captura sin error con
  el encabezado ya grabado).
- Falta, en MOEL: consulta A (partidas grabadas con folio sin serie, p. ej. `47448`: borrar con autorización)
  y consulta B (NC cuyo total no cuadra con sus partidas: CalculaTotal grababa el total inflado; si alguna
  está timbrada, revisar el XML antes de corregir).

## 2. REP sin RegimenFiscalReceptor (ceec3f2)
`CompletarReceptorCFDI`: antes de armar el XML completa régimen, CP y nombre. Los toma del catálogo y, en un REP, de la factura relacionada. Si aún falta algo, avisa y no timbra.

- **Caso**: B00047405, DERLI TRUJILLO, cliente 0000000110.
- **Falta**: reintentar el timbrado en pruebas.
- **Falta**: confirmar si el régimen se capturó hoy o si se editó el complemento.
- **Por revisar**: 13 CFDI viejos sin timbrar a los que también les faltan datos del receptor.

## 3. Registrar abono (c3bddf8, 2cbc6f2)
Ventana ConfirmarAccion (ModConfirmarAccion.prg, d0f6158): una confirmación con el detalle y la casilla
"Generar y timbrar el complemento al terminar" (si hay PPD y se abrió desde SIA o Cobranza PPD), y una
ventana de resultado. Antes eran cinco mensajes.
- Falta probar en pruebas: con la casilla, sin la casilla, "Regresar", y abono desde la pantalla de CxC.
- Hecho (2026-12-11): Timbrar y Cancelar CFDI con ventana grande en SIA, OG (una y varias), Rozep y SOS; cancelar
  ante el SAT (CancelarCFDI_SAT) para todas las pantallas; resultado del timbrado (SW y VirtualXML) con
  ResultadoTimbradoCFDI; OG timbrar varias da un resumen al final, ahora ventana de avance, ver 0g (226a3bf, 3037a41, 9f3d26d, ab6f792, 2a16ec7, 2d31ec2).
  Falta: pruebas en sw-sapiens@pruebas y con VirtualXML de pruebas. Cancelar/Reactivar folio interno con ventana grande
  (d635645); "CANCELACION EXITOSA" solo está en pantallas fuera del .xpj (nada que hacer).

Las validaciones se hacen antes de "¿Desea continuar?".

- **Con una sola factura**: Aplicar = MIN(recibido, saldo).
- **Barra espaciadora**: reparte en el orden en que se marcan las facturas. Las marcadas se ven en verde y la última parcial en naranja.

**Falta probar**:
- espacio sobre la columna Aplicar, porque podría abrir la edición;
- color del cursor sobre una fila marcada.

## 4. Corte de saldos CxC — MOEL (commit 63dbb24)
Los saldos se calculan desde la BD; los contadores no llenan el Excel (scripts 23/24).
Scripts en `Scripts/Auditoria_CxC/` (ver `LEEME.txt`).

**Prueba en la COPIA** (en cada script: `SET @rfc := 'XIA190128J61';`):
1. Entrar al sistema con el exe nuevo para que se aplique el **paso 19** de `ModEstructuraBD`
   (tablas `cxc_bitacora_ajustes` y `cxc_historico_sin_rep`).
2. Correr `13_DIAGNOSTICO_SALDOS` y `15_DIAGNOSTICO_NEGATIVOS`, guardar resultados "antes".
3. Correr `14_APLICAR_SALDOS` con `@aplicar = 0` y `@fecha_corte = '2026-09-01'` (vista previa).
   Esperado aprox.: 494 facturas, $2.32 M, 121 clientes.
4. Correr el 14 con `@aplicar = 1` → revisar → `COMMIT` (o `ROLLBACK`).
5. Volver a correr el 13 y comparar.
6. Si hace falta: `14_REVERSA_SALDOS` con `@lote`.

**Resultado en la copia (2026-12-11, vista previa)**: 0 cargos por crear y 0 ajustes; desde 1-sep todo cuadra
(857 facturas, $4.07 M). Antes del 1-sep: 1,097 facturas con saldo y sin REP, $4.94 M, 130 clientes
(29 clientes nunca recibieron REP, $2.0 M). El 14 con `@aplicar = 1` solo llenaría `cxc_historico_sin_rep`.
Excel para la contadora (fuera del repo, tiene datos de clientes):
`E:\Claude-Proyectos\Entregables_MOEL\MOEL_Corte_Saldos_CxC_para_Contadora.xlsx` (escenarios de fecha, por cliente,
por mes, detalle, 18 casos especiales). Esperando su decisión: A) dejar 1-sep, B) fecha más atrás, C) por cliente
(C requiere ajustar el 14).

**Decisiones abiertas**
- `@fecha_corte`: la confirma la contadora (propuesta 1-sep-2026).
- `@usar_insoluto_rep = 1` (por omisión): si el último REP vigente tiene insoluto 0, saldo 0
  (descuento por pronto pago). Si no: total − REP vigentes − NC con importe.
- Negativos (15): con `@usar_insoluto_rep = 1` quedan en 0 (REP duplicados); solo 8 NC sin importe después del corte.

**Producción**: fuera de horario, con respaldo y después de revisar el diagnóstico de la copia.
Ojo: en producción ya corrió el 16; las NC aplicadas por el 16 no deben restarse otra vez en el 14.

## 5. Código CxC (después del corte, un cambio a la vez)
- **Agregar a Cuentas por Cobrar** (1c664b8): saldo = total − REP vigentes − NC vigentes, desglose
  en la confirmación, abono REP_PREVIO con la parcialidad correcta y, con saldo 0, no crea el cargo.
  Falta: probar en pruebas (con REP, con NC, saldo 0).
- **Liquidar sin complemento** (cba9f01, reversa c99e7de, 2026-12-10): Cobranza PPD, clic derecho; siempre el saldo completo;
  abono `LIQUIDACION_SIN_REP` sin pago, AutorizarOperacion, bitácora LIQSINREP-/LIQREV-. Falta: pruebas. Diseño original:
  Requiere la contraseña (`CxCOperacionPermitida`), fecha y forma de pago, observación obligatoria,
  registro en `cxc_bitacora_ajustes` y reversa con la misma contraseña.

## 6. Remisiones — MOEL (ef2a369, 58f25f4, 4f6facf, 734fe3d, e0abbb1, 81508d4)
Hecho: vigencia = días de crédito, Tab/foco, vendedor (`'NO'` = sin vendedor), folio de ticket SIA,
Nuevo limpia la remisión anterior.
- Falta: pruebas del usuario en la copia.
- Falta: probar la búsqueda de folio en Factura después de reindexar.
- Velocidad (29770c5): menos consultas al moverse entre remisiones y al abrir.
  Falta: probar que el detalle y los datos del cliente salgan bien.
- **Nueva pantalla** (b40819d, f57a9d4, 48fc5d4, fd6f788, 9b36a4e, ee96e1d, 9d3d8b3, 2012316), pasos 1-4 hechos:
  una lista con filtros (periodo, estado, vendedor, búsqueda) y tarjetas por estado (mismo criterio que el filtro).
  Estado después de Folio, divisor e importe del periodo.
  Botones: Nueva (F2), Abrir (Enter), Aplicar a CxC, Imprimir, Reportes (incluye ventas por vendedor),
  menú "Más »" (también con clic derecho: PDF, correo, nueva nota de crédito, bloquear cliente) y Salir.
  FastReport ya no se abre desde la pantalla.
  Facturar deshabilitado; Cancelar remisión activo (a34c0ae). Al aceptar la captura queda seleccionada la remisión.
  Panel derecho solo con artículos (sin totales). Paso 21 de ModEstructuraBD (folio/uuid de factura relacionada e índice por fecha).
  Acomodada para 1024 x 768 (monitores de MOEL): sin la barra de arriba (la empresa sale abajo en la
  ventana principal), textos y anchos más cortos, lista 70% / artículos 30%; fechas del filtro más anchas.
  - Falta: pruebas en la copia: filtros, tarjetas, F2/Enter, los botones nuevos, que el menú "Más »" salga pegado al botón,
    y que quede seleccionada la remisión nueva. En MOEL (1024): que quepan los botones, el resumen y los artículos.
  - Falta: revisar la pestaña "Crear Remisión" (captura) en 1024 x 768.
  - "Aplicar nota de crédito" se quitó del menú: llamaba a BtnAplicarNC, que nunca existió (error 1004).
    La NC de remisión se crea PENDIENTE y no afecta CxC. Por definir con MOEL si hace NC a remisiones
    sin facturar; si sí, terminar el aplicar (abono en CxC ligado a la remisión) después de la Etapa 2.
    Si la remisión ya está facturada, la NC va como CFDI de egreso en Facturas SIA.
  - Opcional: quitar del código la barra de herramientas oculta y ModFiltraFacturas ("Filtrar" viejo).
  - Etapa 2: Facturar.
  - Por definir con MOEL: remisiones de CONTADO con vigencia 0 salen VENCIDA; no cambiar todavía.
- **FACTURADA por ticket** (propuesta, sin implementar; la decide el usuario con MOEL): la única liga
  remisión-factura es el ticket de SIA (`facturas_historico.folio_venta`, tickets separados por "-", y
  `clave_caja`). Al timbrar la factura llenar `folio_factura_rel`/`uuid_factura_rel` de las remisiones con
  esos tickets y vaciarlos si la factura se cancela; llenado inicial con consulta; aviso de ticket ya
  facturado en `SIA_BuscarTicket`; corregir la búsqueda por texto (`At`) que pierde tickets (796 vs 7962);
  si la remisión tenía cargo REMISION, abono de traspaso. Falta la consulta nov-dic (facturado vs sin facturar).

## 6b. Facturas SIA: últimos días de crédito y vendedor en el cliente — MOEL (7da9385)
Al grabar la factura, `cat_clientes.plazo_credito` e `id_vendedor` quedan con los de la factura
(si la factura va sin vendedor, no se cambia el del cliente; el RFC genérico no se toca). Remisiones sin cambio.
- Falta: instalar en MOEL y probar: factura con otros días/vendedor → catálogo de clientes → la siguiente factura los trae.

## 6c. Cobranza PPD en 1024 x 768 — MOEL (1e835d4)
Registrar pago y Generar complemento se centran en la ventana principal (antes sobre la de SIA, salían desfasadas).
- Hecho 2026-12-10: Abonos y Complementos se ajustan al tamaño de la ventana principal si no caben (Abonos: panel
  central alCLIENT; Complementos: clientes 300 de ancho). Falta: probar en 1024 x 768.

## 7. SOS a SW Sapiens — producción jueves 2026-12-03
MariaDB 10.11; pasos 1-17 de `ModEstructuraBD` aplicados el 2026-12-01.
Falta probar en `sw-sapiens@pruebas`:
- PUE
- PPD + REP
- ISR retenido
- factura global
- notas de venta
- correo
- cancelación 02
- cancelación pendiente / consulta de estatus

## 8. Otros
- **Mensajes en ventana grande (18-dic):** MsgInfo → InfoGrande y MsgStop → AvisoGrande. Compilado: Cobranza PPD, Cancelación,
  Generar complemento, Detalle del pago, Registrar abono, ModCxCUtilidades (6b7e3e6), Facturas SIA (f309b10; si el texto no
  cabe en el monitor sale el mensaje normal), Remisiones, captura de remisiones y contraseña/PIN (c674f76). Preguntas Sí/No en
  esas mismas ventanas (60782bc). ModCxC, tablero, Movimientos, Seguridad y Selección de documentos CxC (4dd5ed4, 401e683, f88acb9). Complementos (073a7f4), correo (b1e756e), OG (d59ee17; en Timbrar y apagar no espera Aceptar), Rozep (1a973b3), SOS (8ec9eaa), pedidos/Mod_Cfdi40/partidas/DR (54c3e95), 43 secundarios (compilado). Sin cambiar a propósito: arranque (ModAcceso, TSplash, CFDI_OREGANO, ModActualizarExe, ModPrimeraVez, ModEstructuraBD, ModAdvantageDS), librerías (Messages, ModConfirmarAccion, TOreganoXML), métodos de prueba de CxC y General/Hanasho/Budget (obsoletas). Mod_VirtualXML_OG va con su pausa.
  FyV se compila en otro exe: su proyecto necesita ModConfirmarAccion.prg (lo usan OreganoCancelar y ModCxCUtilidades).
- **Pausa antes del PDF (18-dic, 231b2ad, medida y probada en pruebas):** eran 4 s de `VXml_Free` (DLL de VirtualXML) después de
  "Timbrado exitoso", sin aviso. Ahora va antes de esa ventana con aviso naranja (SIA, Cobranza PPD; también SOS y Rozep con
  VirtualXML). En SIA la ventana pregunta "¿Quiere ver el PDF?" (Ver PDF / Cerrar); el archivo se genera siempre.
  **OG hecho (25-dic, compila):** Mod_VirtualXML_OG libera la DLL con aviso antes del resultado (sin aviso en Timbrar varias). Falta probar en pruebas.
- **Bitácora de correo (paso 6)** (a69d8e5): cada envío (Gmail, SMTP, Correo Oregano) graba en `correo_envios`;
  paso 28 crea la tabla compatible con MariaDB 5.5. Falta: probar un envío OK y uno con error. Paso 7: Rozep y SOS ya usaban la ventana nueva; Remisiones migrada (866360e, tipo remisión, solo PDF), falta probar. ZIPs al contador migrado (c09d173, se abre en el menú de herramientas de facturación); falta probar. General, Budget y Hanasho están obsoletas, no se migran. Con esto el paso 7 queda completo.
- **oFolderPage2 inexistente** (d1f787e, 75ed03e, 727b0e0): quitado en la ayuda de clientes y el reporte mensual
  de todos los fuentes. Falta: abrir ambas pantallas desde OG, Hanasho, Budget y el menú.
- **NC con varios conceptos (MOEL)**: faltan pruebas del usuario.
  No tocar claves SAT ni el tipo descuento/devolución hasta que se definan con la contadora.
- **Control de crédito**: para el 18 de diciembre.
- **Futuro**:
  - "Aplicar descuento por pronto pago" con NC automática.
  - Comprobantes por WhatsApp (feb-2027).
  - CxC Fase 1 CERRADA 2026-12-25: C3 y C5 ya estaban; C2 Remisiones usa la regla única y C4 Detalle del pago por id_fila_relacionada (ver commit siguiente a da65d0c).
