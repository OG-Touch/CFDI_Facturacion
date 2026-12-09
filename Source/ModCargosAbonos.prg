/*
 * Proyecto: CFDI_OREGANO40
 * Fichero: ModClientes.prg
 * Descripción:
 * Autor:
 * Fecha: 12/12/2021
 */

#include "Xailer.ch"

CLASS TFormSaldos FROM TForm

   COMPONENT oFontBrw AS TFont
   COMPONENT oFontCve AS TFont
   COMPONENT oFontDet AS TFont

   COMPONENT oBV_Menu
   COMPONENT oSB_Main
   COMPONENT oGroupBox1
   COMPONENT oED_Nombre
   COMPONENT oDomicilio
   COMPONENT oED_Localidad
   COMPONENT oMunicipio
   COMPONENT oEmail
   COMPONENT oDBEdit2
   COMPONENT oGroupBox4
   COMPONENT oBevel10
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oLabel3
   COMPONENT oLabel8
   COMPONENT oLabel16
   COMPONENT oLabel13
   COMPONENT oLabel11
   COMPONENT oLabel20
   COMPONENT oLabel21
   COMPONENT oBevel11
   COMPONENT oClave
   COMPONENT oED_RFC
   COMPONENT oBevel12
   COMPONENT oED_Colonia
   COMPONENT oLabel10
   COMPONENT oED_CodigoPostal
   COMPONENT oBevel13
   COMPONENT oLabel63
   COMPONENT oED_Pais
   COMPONENT oLabel67
   COMPONENT oBevel14
   COMPONENT oLabel14
   COMPONENT oDias
   COMPONENT oLabel15
   COMPONENT oDescto
   COMPONENT oLabel66
   COMPONENT oCbxPrecio
   COMPONENT oBV_OkCancel
   COMPONENT oBtnSave
   COMPONENT oBtnCancel
   COMPONENT oSQLClientes
   COMPONENT oBtnReturn
   COMPONENT oBtnFindCustom
   COMPONENT oBevel15
   COMPONENT oED_Regimen
   COMPONENT oLabel68
   COMPONENT oTFP_Datos
   COMPONENT oLB_NombreRegimen
   COMPONENT oED_Estado
   COMPONENT oLabel69
   COMPONENT oED_Ciudad
   COMPONENT oLabel70
   COMPONENT oBevel16
   COMPONENT oED_UsoCFDI
   COMPONENT oLB_UsoDeCFDI
   COMPONENT oBtnTodos
   COMPONENT oTFP_CargosAbonos
   COMPONENT oTabsFolderPage1
   COMPONENT oBevel17
   COMPONENT oBevel18
   COMPONENT oBevel19
   COMPONENT oLabel71
   COMPONENT oED_Tolerancia
   COMPONENT oLabel72
   COMPONENT oDbEditMod1
   COMPONENT oBtnProcesar
   COMPONENT oNE_RfcCliente
   COMPONENT oNE_NombreCliente
   COMPONENT oNE_ClaveCliente
   COMPONENT oBrwClientesColumn2
   COMPONENT oTimerDetalle
   COMPONENT oSQLMovtos
   COMPONENT oWebView

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnReturnClick( oSender )
   METHOD FormShow( oSender )
   METHOD BtnFindCustomClick( oSender )
   METHOD BtnTodosClick( oSender )
   METHOD TimerDetalleTimer( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD GetHtmlContent(cHTML)

   METHOD WebViewNavigationCompleted( oSender, nError )
   METHOD WebViewNavigationStarting( oSender, cUrl )
   METHOD WebViewDocumentTitleChanged( oSender )

ENDCLASS

#include "ModCargosAbonos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormSaldos

  Wait_On("Abriendo Catalogo de clientes..","Oregano CFDI")
  WITH OBJECT ::oSQLClientes
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM mov_clientes_maestro ORDER BY rfc_cliente"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          MsgStop( "ERROR: NO ES POSIBLE ABRIR ARCHIVO DE CLIENTES", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
    ::oSQLClientes:GoTop()
  END WITH
  WITH OBJECT ::oWebView
      :SetContent( ::GetHtmlContent() )
  END

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormSaldos
  LOCAL cError

  Wait_Off()
  IF Empty( ::oWebView:cEdgeVersion )
      cError := "Check that the latest version of WebView2Loader.dll is available on you application path."
  ELSEIF !::oWebView:IsInstalled()
      cError := "Check that WebView2 is intalled on your system. Download from https://go.microsoft.com/fwlink/p/?LinkId=2124703"
  ENDIF
  if !Empty( cError )
      LogDebug( "Error:", cError )
      MsgStop( cError )
  endif


RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnReturnClick( oSender ) CLASS TFormSaldos

 ::End()
 ::oParent:oTabsMenu:lEnabled:= .T.
 ::oParent:oTabsMenu:Show()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFindCustomClick( oSender ) CLASS TFormSaldos
  LOCAL cSQLQuery

  WITH OBJECT TFormBuscarCliente():New(self)
       :oED_Clave:Value:= Space(20)
       :oED_NombreCliente:value:= Space(5)
       :oRM_TipoFactura:lEnabled:= .F.
       :oRM_TipoFactura:Hide()
       :RequestState()
       :ShowModal()
       IF :nModalResult == mrOK
          cSQLQuery:=""
          IF !EMPTY( ALLTRIM( :oED_Clave:value ) )
             cSQLQuery+= "SELECT * FROM mov_clientes_maestro WHERE rfc_cliente='"+ ALLTRIM( :oED_Clave:Value )  + "' ORDER BY rfc_cliente"
          ENDIF
          IF !EMPTY( ALLTRIM( :oED_NombreCliente:value ) )
             IF LEN( cSQLQuery ) > 0
                cSQLQuery+= " AND nombre_cliente LIKE '%" + ALLTRIM(:oED_NombreCliente:value) + "%'"
             ELSE
                cSQLQuery+= "SELECT * FROM mov_clientes_maestro WHERE nombre_cliente LIKE '%" + ALLTRIM(:oED_NombreCliente:value) + "%' ORDER BY nombre_cliente"
             ENDIF
          ENDIF
          :Close()
          IF Len( cSQLQuery ) > 0
             Wait_On( "EJECUTANDO BUSQUEDA.. POR FAVOR ESPERE" )
             WITH OBJECT ::oSQLClientes
                  :oDataSource:= AppData:oMySQLMain
                  :cSelect:= cSQLQuery // + " ORDER BY id_item"
                  :Close()
                  :lOpen:= .T.
                  IF !:lOpen
                     Wait_Off()
                     MsgStop( "ERROR: No es posible abrir el catalogo de Clientes", "Error de conexion.." )
                     ::Close()
                     RETURN NIL
                  ENDIF
              END
              Wait_Off()
              ::oBrwClientes:SetFocus()
          ENDIF
       ELSE
          :RequestState()
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnTodosClick( oSender ) CLASS TFormSaldos

  Wait_On("Limpiando filtro por busqueda...","Filter clear" )
  WITH OBJECT ::oSQLClientes
    :oDataSource:= AppData:oMySQLMain
    :cSelect:= "SELECT * FROM mov_clientes_maestro ORDER BY rfc_cliente"
    :Close()
    :lOpen:= .T.
    IF !:lOpen
       Wait_Off()
       MsgStop( "ERROR: NO ES POSIBLE ABRIR ARCHIVO DE CLIENTES", "Error de conexion.." )
       ::Close()
       RETURN NIL
    ENDIF
  END
  Wait_Off()
  ::oBrwClientes:Refresh()
  ::oBrwClientes:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerDetalleTimer( oSender ) CLASS TFormSaldos
   LOCAL oSQLSaldos,cSQLQuery

   ::oTimerDetalle:Stop()
   WITH OBJECT ::oSQLMovtos
     :oDataSource:= AppData:oMySQLMain
     :cSelect    := "SELECT * FROM mov_clientes_detalle WHERE "+;
                    "rfc_cliente='"+::oSQLClientes:rfc_cliente+"' ORDER BY folio_factura"
     IF :lOpen
        :Close()
     ENDIF
     IF !:lOpen
        :lOpen:= .T.
        IF !:lOpen
           Wait_Off()
           MsgStop( "ERROR: NO ES POSIBLE ABRIR ARCHIVO DE CLIENTES", "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
     ENDIF
     ::oSQLMovtos:GoTop()
   END WITH
   ::oMemo1:Value:= ::oSQLMovtos:cSelect

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormSaldos
   ::oFontBrw:End()
   ::oFontCve:End()
   ::oFontDet:End()
RETURN Nil

//------------------------------------------------------------------------------
// Función auxiliar para definir el HTML con los botones adaptados
METHOD GetHtmlContent() CLASS TFormSaldos
   LOCAL cHtml

   TEXT INTO cHtml
      <!DOCTYPE html>
      <html lang="es">
      <head>
          <meta charset="UTF-8">
          <meta name="viewport" content="width=device-width, initial-scale=1.0">
          <title>Dashboard CxC</title>
          <style>
              * { margin: 0; padding: 0; box-sizing: border-box; }
            html, body {
                width: 100%;
                min-height: 100%;
            }

            body {
                font-family: "Segoe UI", Arial, sans-serif;
                background: #f5f5f5;
                padding: 20px;
                overflow-x: hidden;
            }
              .dashboard-header {
                  background: #2c3e50;
                  color: white;
                  padding: 20px;
                  border-radius: 8px;
                  margin-bottom: 20px;
              }

              .dashboard-header h1 { font-size: 24px; }
              .dashboard-header p { opacity: 0.8; margin-top: 5px; }

               .metrics-grid {
                   display: grid;
                   grid-template-columns: repeat(4, minmax(0, 1fr));
                   gap: 20px;
                   margin-bottom: 30px;
               }

              .metric-card {
                  background: white;
                  padding: 20px;
                  border-radius: 8px;
                  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
                  border-left: 4px solid #3498db;
              }

              .metric-card.warning { border-left-color: #f39c12; }
              .metric-card.danger { border-left-color: #e74c3c; }
              .metric-card.success { border-left-color: #27ae60; }

              .metric-label {
                  font-size: 12px;
                  color: #7f8c8d;
                  text-transform: uppercase;
                  margin-bottom: 8px;
              }

              .metric-value {
                  font-size: 28px;
                  font-weight: bold;
                  color: #2c3e50;
              }

              .metric-change {
                  font-size: 12px;
                  margin-top: 8px;
                  color: #27ae60;
              }

              .metric-change.negative { color: #e74c3c; }

              .charts-section {
                  display: grid;
                  grid-template-columns: 2fr 1fr;
                  gap: 20px;
                  margin-bottom: 20px;
              }

              .chart-container {
                  background: white;
                  padding: 20px;
                  border-radius: 8px;
                  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
              }

              .chart-title {
                  font-size: 16px;
                  font-weight: bold;
                  margin-bottom: 15px;
                  color: #2c3e50;
              }

              .aging-table {
                  width: 100%;
                  border-collapse: collapse;
              }

              .aging-table th, .aging-table td {
                  padding: 10px;
                  text-align: left;
                  border-bottom: 1px solid #ecf0f1;
              }

              .aging-table th {
                  background: #f8f9fa;
                  font-weight: bold;
                  color: #7f8c8d;
                  font-size: 12px;
                  text-transform: uppercase;
              }

              .top-debtors {
                  list-style: none;
              }

              .top-debtors li {
                  padding: 12px 0;
                  border-bottom: 1px solid #ecf0f1;
                  display: flex;
                  justify-content: space-between;
                  align-items: center;
              }

              .debtor-name { font-weight: 500; }
              .debtor-amount {
                  font-weight: bold;
                  color: #e74c3c;
              }

              .quick-actions {
                  background: white;
                  padding: 20px;
                  border-radius: 8px;
                  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
              }

              .action-buttons {
                  display: flex;
                  gap: 10px;
                  margin-top: 15px;
                  flex-wrap: wrap;
              }

              .btn {
                  padding: 10px 20px;
                  border: none;
                  border-radius: 5px;
                  cursor: pointer;
                  font-size: 14px;
                  transition: all 0.3s;
              }

              .btn-primary {
                  background: #3498db;
                  color: white;
              }

              .btn-primary:hover { background: #2980b9; }

              .btn-success {
                  background: #27ae60;
                  color: white;
              }

              .btn-success:hover { background: #229954; }

            @media (max-width: 1100px) {

                .metrics-grid {
                    grid-template-columns: repeat(2, minmax(0, 1fr));
                }

                .charts-section {
                    grid-template-columns: 1fr;
                }
            }

            @media (max-width: 650px) {

                body {
                    padding: 10px;
                }

                .metrics-grid {
                    grid-template-columns: 1fr;
                }
            }

          </style>
      </head>
      <body>
          <div class="dashboard-header">
              <h1>?? Dashboard Cuentas por Cobrar</h1>
              <p>Resumen al 20 de Octubre, 2026</p>
          </div>

          <div class="metrics-grid">
              <div class="metric-card">
                  <div class="metric-label">Total por Cobrar</div>
                  <div class="metric-value">$1,245,680</div>
                  <div class="metric-change">? 5.2% vs mes anterior</div>
              </div>

              <div class="metric-card warning">
                  <div class="metric-label">Facturas Vencidas</div>
                  <div class="metric-value">$387,420</div>
                  <div class="metric-change negative">? 12.3% vs mes anterior</div>
              </div>

              <div class="metric-card danger">
                  <div class="metric-label">Clientes en Riesgo</div>
                  <div class="metric-value">23</div>
                  <div class="metric-change negative">? 3 nuevos esta semana</div>
              </div>

              <div class="metric-card success">
                  <div class="metric-label">Cobrado este Mes</div>
                  <div class="metric-value">$456,890</div>
                  <div class="metric-change">? 8.7% vs mes anterior</div>
              </div>
          </div>

          <div class="charts-section">
              <div class="chart-container">
                  <div class="chart-title">Antigüedad de Saldos</div>
                  <table class="aging-table">
                      <thead>
                          <tr>
                              <th>Rango</th>
                              <th>Monto</th>
                              <th>% del Total</th>
                              <th>Facturas</th>
                          </tr>
                      </thead>
                      <tbody>
                          <tr>
                              <td>0-30 días</td>
                              <td>$523,450</td>
                              <td>42%</td>
                              <td>145</td>
                          </tr>
                          <tr>
                              <td>31-60 días</td>
                              <td>$298,760</td>
                              <td>24%</td>
                              <td>87</td>
                          </tr>
                          <tr>
                              <td>61-90 días</td>
                              <td>$187,320</td>
                              <td>15%</td>
                              <td>52</td>
                          </tr>
                          <tr>
                              <td>91-120 días</td>
                              <td>$145,890</td>
                              <td>12%</td>
                              <td>34</td>
                          </tr>
                          <tr>
                              <td>Más de 120 días</td>
                              <td>$90,260</td>
                              <td>7%</td>
                              <td>18</td>
                          </tr>
                      </tbody>
                  </table>
              </div>

              <div class="chart-container">
                  <div class="chart-title">Top 5 Deudores</div>
                  <ul class="top-debtors">
                      <li>
                          <span class="debtor-name">Cliente ABC SA</span>
                          <span class="debtor-amount">$125,400</span>
                      </li>
                      <li>
                          <span class="debtor-name">Distribuidora XYZ</span>
                          <span class="debtor-amount">$98,750</span>
                      </li>
                      <li>
                          <span class="debtor-name">Comercial del Norte</span>
                          <span class="debtor-amount">$87,320</span>
                      </li>
                      <li>
                          <span class="debtor-name">Importadora Sur</span>
                          <span class="debtor-amount">$76,890</span>
                      </li>
                      <li>
                          <span class="debtor-name">Mayoreo Central</span>
                          <span class="debtor-amount">$65,430</span>
                      </li>
                  </ul>
              </div>
          </div>

          <div class="quick-actions">
              <div class="chart-title">Acciones Rápidas</div>
              <div class="action-buttons">
                  <button class="btn btn-primary"> Enviar Recordatorios</button>
                  <button class="btn btn-primary">?? Reporte Detallado</button>
                  <button class="btn btn-success">?? Registrar Cobro</button>
                  <button class="btn btn-primary">?? Llamar Clientes</button>
              </div>
          </div>
         <script>
             document.title =
                 "Viewport: " +
                 window.innerWidth + " x " +
                 window.innerHeight;
         </script>
      </body>
      </html>
   ENDTEXT

RETURN cHtml

//------------------------------------------------------------------------------
METHOD WebViewNavigationCompleted( oSender, nError ) CLASS TFormSaldos

RETURN Nil

//------------------------------------------------------------------------------
METHOD WebViewNavigationStarting( oSender, cUrl ) CLASS TFormSaldos

RETURN Nil

//------------------------------------------------------------------------------
METHOD WebViewDocumentTitleChanged( oSender ) CLASS TFormSaldos

RETURN Nil

//------------------------------------------------------------------------------
