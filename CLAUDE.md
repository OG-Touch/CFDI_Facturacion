# CFDI_OREGANO — Facturación electrónica CFDI 4.0 + Cuentas por Cobrar

Proyecto Xailer 9.2.3 + Harbour + MariaDB 10.10 (InnoDB). Ejecutable: `CFDI_OREGANO.exe`.
Proyecto del IDE: `CFDI_OREGANO.xpj`. Fuentes en `Source\`.

## Reglas de codificación (OBLIGATORIAS)
- Todos los fuentes (.prg, .xfm, .ch, .xpj, .rc) son **Windows-1252 con CRLF**. Nunca guardarlos en UTF-8.
- Al editar: conservar acentos y ñ tal como están; no cambiar líneas que no forman parte del cambio.
- Este archivo (CLAUDE.md) sí es UTF-8.

## Cómo compilar
- Solo desde el IDE de Xailer (no hay compilación por línea de comandos). El usuario compila y pega los errores.
- Si se agrega un .prg nuevo, avisar que hay que añadirlo al proyecto en el IDE (Proyecto → Añadir archivo).

## Convenciones de Harbour/Xailer
- Errores: `TRY / CATCH / END TRY`. `BEGIN SEQUENCE` solo atrapa `BREAK`.
- SQL con parámetros: `AppData:oMySQLMain:BuildSQLSt( "... WHERE id=?", xValor )`.
  También `QueryValue`, `QueryArrayHash`, `nAffectedRows`.
- `STATIC` de archivo antes de la primera función. Código C dentro de `#pragma BEGINDUMP`.
- Empresa activa: `AppData:cIDCompany`.

## Timbrado y cancelación
- `cat_empresas.proveedor_pac` = `usuario@produccion` o `usuario@pruebas`.
  Separar SIEMPRE así: primero el ambiente (después de la `@`), luego el usuario.
- **SW Sapiens** (`sw-sapiens@...`, token en `cat_empresas.sw_token`):
  `Mod_Cfdi40.prg` → `SW_Sapiens_Cfdi40( Self, lPruebas )`, XML con `TOreganoXML.prg`, envío con `swsapien.prg`.
- **VirtualXML** (otros PAC): `Mod_VirtualXML_*.prg`, `VXML_CFDI`.
- **Cancelación**: siempre con `CancelarCFDI_SAT()` de `OreganoCancelar.prg`; los flujos propios (SIA, CxC)
  usan `CancelarUUID_PAC()`, que elige SW o VirtualXML con `EsPacSW()`. Nunca llamar `VXML_CancelaCFDI2022` directo.
  Solo se marca cancelada con 202 confirmado. Con SW, 201 = solicitud recibida: se confirma con la consulta de estatus;
  si sigue pendiente se marca `por_cancelar='S'` sin tocar estatus ni CxC.
- La DLL FacturistaLib ya NO se usa. `TOreganoXML.prg` tiene la capa de compatibilidad
  (`cfdi_*`, `xml_node_*`). No volver a agregar la librería `facturista` al .xpj.

## Estructura de la base de datos (OBLIGATORIO)
- Todo cambio de estructura (columnas, índices, tablas) se aplica **desde código**, nunca con scripts a mano.
- Va en un solo módulo (`ModEstructuraBD.prg`, `ActualizarEstructuraBD()`), que se ejecuta al entrar al sistema,
  después de conectar y antes de abrir pantallas. Cada cambio es un paso numerado, registrado en la tabla `version_bd`.
- Cada paso debe poder repetirse sin error: `ADD COLUMN IF NOT EXISTS`, `CREATE INDEX IF NOT EXISTS`,
  `CREATE TABLE IF NOT EXISTS`; si algo no lo soporta, revisar antes en `information_schema`.
- Bloqueo con `GET_LOCK('oregano_estructura',30)` / `RELEASE_LOCK`. Sin el bloqueo, el sistema sigue sin aplicar.
- Solo cambios que no destruyen datos: agregar columnas, índices y tablas. **Nunca** `DROP`, cambios de tipo que
  pierdan datos ni cambios de collation desde aquí; eso se hace aparte, con respaldo y con autorización del usuario.
- Si un paso falla: no detener el sistema, registrarlo en un log (fecha, paso, SQL, mensaje), avisar de forma discreta
  y no marcar esa versión como aplicada. Si el usuario de MariaDB no tiene permiso ALTER, avisarlo claramente.

## Formularios de facturación por cliente
OG (restaurantes), SIA, SOS, Rozep, General, Budget, Honorarios dentro de este .xpj.
FyV se compila en otro ejecutable (MenuCFDI abre Rozep para tipo FYV en este).

## Cuentas por cobrar (CxC)
Tablas: `mov_clientes_detalle` (CARGO/ABONO, saldo_documento, clave_movimiento única,
id_fila_relacionada), `mov_clientes_maestro`, `mov_clientes_pagos`
(PENDIENTE → COMPLEMENTO GENERADO → TIMBRADO / CANCELADO), `det_complemento_pagos`, `facturas_historico`.
- Solo pesos mexicanos. Una factura PPD puede tener varios pagos.
- Facturas PPD generan CARGO; notas de crédito (tipo "E") restan saldo al timbrarse.
- Los REP generados desde CxC solo se graban en `facturas_historico`; el usuario los timbra a mano.
- REP: plazo hasta el día 5 del mes siguiente.

### Pendientes CxC — Fase 1 (en este orden)
C3 abonos con id_fila_relacionada → C2 regla única de ActualizarMaestroCxC → C4 buscar cargo por id_fila →
C5 clave_movimiento única para remisiones → C1 llamar CancelarFacturaCxC al cancelar →
restaurar AplicarNotaCreditoCxC (está en BrwFacturasSIA-original.prg).

## Pendientes actuales
Ver [PENDIENTES.md](PENDIENTES.md) (corte de saldos MOEL, Agregar a CxC, Liquidar sin complemento,
Remisiones, SOS a SW). Actualizarlo al terminar o cambiar un pendiente.

## Forma de trabajar
- Un cambio a la vez, explicar qué se cambia y por qué, y esperar a que el usuario compile.
- Nunca enviar, timbrar ni cancelar en producción para probar: usar el ambiente de pruebas.
- Hacer commit en Git después de cada cambio que compile.
