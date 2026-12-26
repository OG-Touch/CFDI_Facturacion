/*
 * Proyecto: FacturaCFDI
 * Fichero: BrwPedidos.prg
 * Descripción:
 * Autor:
 * Fecha: 12/03/13
 */

#include "Xailer.ch"
#include "FastRepH.ch"

CLASS TFormPedidos FROM TForm

   DATA lAddChg, lAddItem, lClosed INIT .F.
   DATA cPrecioCliente INIT "0"
   DATA nCapturaItem INIT 0

   COMPONENT oEB_ReBar
   COMPONENT oFolder
   COMPONENT oFolderPage1
   COMPONENT oSQLPedidos
   COMPONENT oSQLDetalle
   COMPONENT oSQLEmpresas
   COMPONENT oSQLClientes
   COMPONENT oBrwDetalleColumn3
   COMPONENT oBrwDetalleColumn6
   COMPONENT oBrwDetalleMainColumn4
   COMPONENT oBrwPedidosColumn3
   COMPONENT oBrwPedidosColumn10
   COMPONENT oBrwDetalleColumn1
   COMPONENT oBV_Pedidos
   COMPONENT oBV_Master
   COMPONENT oLabel81
   COMPONENT oED_Folio
   COMPONENT oLabel82
   COMPONENT oED_Fecha
   COMPONENT oLabel83
   COMPONENT oCbxTipoPago
   COMPONENT oLabel84
   COMPONENT oED_RFC
   COMPONENT oLabel85
   COMPONENT oED_DiasCredito
   COMPONENT oLabel86
   COMPONENT oED_PorCienDescto
   COMPONENT oLabelIva
   COMPONENT oED_PorCienIVA
   COMPONENT oNE_PrecioCliente
   COMPONENT oNE_ClaveCliente
   COMPONENT oBV_Items
   COMPONENT oBrwDetalleMainColumn1
   COMPONENT oBrwDetalleMainColumn3
   COMPONENT oBrwDetalleMainColumn5
   COMPONENT oBrwDetalleMainColumn6
   COMPONENT oBrwDetalleMainColumn7
   COMPONENT oBrwDetalleMainColumn8
   COMPONENT oBrwDetalleMainColumn9
   COMPONENT oBrwDetalleMainColumn10
   COMPONENT oToolBar1
   COMPONENT oBevel11
   COMPONENT oBevel17
   COMPONENT oLabel164
   COMPONENT oBevel18
   COMPONENT oLabel165
   COMPONENT oLabel166
   COMPONENT oNE_Sumatoria
   COMPONENT oNE_PorCienDescto
   COMPONENT oNE_ImporteDescuento
   COMPONENT oNE_SubDescuento
   COMPONENT oNE_ImporteIVA
   COMPONENT oNE_TotalGeneral
   COMPONENT oLabel167
   COMPONENT oLabel168
   COMPONENT oLabel169
   COMPONENT oBrwDetalle
   COMPONENT oBrwDetalleColumn2
   COMPONENT oMEM_DatosCliente
   COMPONENT oBV_MenuDetalle
   COMPONENT oBtnBrowseDetalle
   COMPONENT oBtnAddItem
   COMPONENT oBtnDelItem
   COMPONENT oBtnNotasItem
   COMPONENT oBtnEditItem
   COMPONENT oBtnCerrarCaptura
   COMPONENT oSQLItems
   COMPONENT oNE_PorCienIVA
   COMPONENT oBtnOkPedidos
   COMPONENT oFolderPedidos
   COMPONENT oFolderPagePedido
   COMPONENT oLabel328
   COMPONENT oED_NumeroOrden
   COMPONENT oLabel330
   COMPONENT oED_NumeroRecibo
   COMPONENT oLabel334
   COMPONENT oED_FechaOrden
   COMPONENT oDBDateEdit1
   COMPONENT oLabel331
   COMPONENT oLabel20
   COMPONENT oLabel26
   COMPONENT oLabel22
   COMPONENT oLabel159
   COMPONENT oLabel163
   COMPONENT oED_ClaveSAT
   COMPONENT oCbxTipoIvaPartida
   COMPONENT oED_CostoItem
   COMPONENT oED_CantidadItem
   COMPONENT oED_IdItem
   COMPONENT oLabel155
   COMPONENT oLabel23
   COMPONENT oED_DesctoItem
   COMPONENT oED_PrecioIVA
   COMPONENT oLabel160
   COMPONENT oLabel161
   COMPONENT oLabel154
   COMPONENT oED_PrecioDescto
   COMPONENT oLabel162
   COMPONENT oNE_NombreSAT
   COMPONENT oED_ImportePartida
   COMPONENT oED_UnidadSat
   COMPONENT oNE_NombreUnidad
   COMPONENT oED_Unidad
   COMPONENT oED_NombreItem
   COMPONENT oBevel19
   COMPONENT oBtnOkPartida
   COMPONENT oBtnUndoPartida
   COMPONENT oBevel20
   COMPONENT oBrwPedidos
   COMPONENT oBrwPedidosColumn1
   COMPONENT oBrwPedidosColumn2
   COMPONENT oBrwPedidosColumn4
   COMPONENT oBrwPedidosColumn5
   COMPONENT oBevel21
   COMPONENT oLabel141
   COMPONENT oED_FechaUnoFiltro
   COMPONENT oLabel314
   COMPONENT oED_FechaDosFiltro
   COMPONENT oBtnEjecutar
   COMPONENT oTimerPedidos

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD AgregarPedido( oSender )
   METHOD EditClienteBtnClick( oSender, Value )
   METHOD EditClienteExit( oSender, oNextCtl )

   METHOD CalculaTotal()

   METHOD FolderChange( oSender, nIndex, nFromTab )

   METHOD PrnFormato_DOS()
   METHOD Head_DOS()
   METHOD PrnFormatoMatrix(oSender)

   METHOD EditarPedido( oSender )
   METHOD ImprimirLaser( oSender )
   METHOD CerrarVentana( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD BrwDetalleDblClick( oSender, nKeys, nCol, nRow )
   METHOD BtnBrowseItems( oSender )
   METHOD BtnNewClick( oSender )
   METHOD BtnDelClick( oSender )
   METHOD BtnNotasItemClick( oSender )
   METHOD CbxTipoPagoExit( oSender, oNextCtl )
   METHOD BrwDetalleCheckState( oSender )
   METHOD BtnCerrarCapturaClick( oSender )
   METHOD BtnEditItemClick( oSender )
   METHOD BtnOkPedidosClick( oSender )
   METHOD CbxTipoIvaExit( oSender, oNextCtl )
   METHOD ED_CostoItemExit( oSender, oNextCtl )
   METHOD ED_CantidadItemExit( oSender, oNextCtl )
   METHOD ED_IdItemExit( oSender, oNextCtl )
   METHOD ED_IdItemKeyDown( oSender, nKey, nFlags )
   METHOD ED_IdItemBtnClick( oSender, Value )
   METHOD ED_DesctoItemExit( oSender, oNextCtl )
   METHOD ED_UnidadSatBtnClick( oSender, Value )
   METHOD ED_UnidadSatExit( oSender, oNextCtl )
   METHOD ED_NombreItemBtnClick( oSender, Value )
   METHOD BtnCapturaClick( oSender )
   METHOD BtnCancelCapturaClick( oSender )
   METHOD BrwPedidosChange( oSender, lBookMarkChanged )
   METHOD BrwPedidosDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwPedidosClick( oSender, nKeys, nCol, nRow )
   METHOD BtnEjecutarClick( oSender )
   METHOD TimerPedidosTimer( oSender )
   METHOD PedidoEnCaptura()

ENDCLASS

#include "BrwPedidos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormPedidos
  LOCAL nTop, nLeft, nWidth, nHeight, nEle, oSQLPagos
  LOCAL dFecha, dFechaUno, dFechaDos, aMeses, nMes, nMesActual, cMes, cFechaUno, cFechaDos

  DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )

  ::oED_FechaUnoFiltro:Value:= Date()-5
  ::oED_FechaDosFiltro:Value:= Date()

  Wait_On( "Recuperando información del servidor","Conectandose...", "Recuperando_48" )

  WITH OBJECT ::oSQLEmpresas
    :oDataSource:= AppData:oMySQLMain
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
  END WITH
  WITH OBJECT ::oSQLPedidos
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT master.*,catclien.* FROM pedidos_historico AS master "+ ;
                   "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente"+;
                   " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
                   " AND master.fecha_pedido>='" + DToS(::oED_FechaUnoFiltro:Value) + "'" + ;
                   " AND master.fecha_pedido<='" + DToS(::oED_FechaDosFiltro:Value) + "'" + ;
                   " ORDER BY master.fecha_pedido,master.folio_pedido"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir el archivo de Pedidos"+ HB_EOL() + ;
                   :cLastError, ;
                   "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END WITH
  WITH OBJECT ::oSQLClientes
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM cat_clientes ORDER BY id_cliente"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir el catalogo de clientes", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END WITH
  WITH OBJECT ::oSQLItems
      :oDataSource := AppData:oMySQLMain
      :cSelect:= "SELECT * FROM cat_articulos WHERE '0'"
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         AvisoGrande( "ERROR: No es posible abrir el catalogo de Items", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
  END WITH
  Wait_Off()
  WITH OBJECT ::oCbxTipoPago
       :aItems:= { "Contado", "Crédito" }
       :aItemsBound:= { "Contado", "Crédito" }
  END WITH
  WITH OBJECT ::oCbxTipoIvaPartida
       :aItems:= { "IVA Incluido", "Mas IVA", "Sin IVA" }
  END WITH
  ::lAddChg:= .F.
  ::lAddItem:= .F.
  ::oBV_Master:lEnabled:= .F.
  ::oBV_Items:lEnabled:= .F.
  ::oBtnBrowseDetalle:lEnabled:= .F.
  ::oBtnAddItem:lEnabled:= .F.
  ::oBtnDelItem:lEnabled:= .F.
  ::oBtnNotasItem:lEnabled:= .F.
  ::oBtnEditItem:lEnabled:= .F.
  ::oED_NombreItem:lEnabled:= .F.
  ::oED_UnidadSat:lEnabled:= .F.
  ::oED_DesctoItem:lEnabled:= .F.
  ::oCbxTipoIvaPartida:lEnabled:= .F.
  ::oBtnCerrarCaptura:lEnabled:= .T.
  ::oNE_Sumatoria:Value:= 0
  ::oNE_PorCienDescto:Value:= 0
  ::oNE_ImporteDescuento:Value  := 0
  ::oNE_SubDescuento:Value:= 0
  ::oNE_ImporteIVA:Value  := 0
  ::oNE_TotalGeneral:Value:= 0
  ::oBrwPedidos:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD AgregarPedido( oSender ) CLASS TFormPedidos
  LOCAL nTotRecord, nFolioPedido

  nFolioPedido:= ::oSQLEmpresas:fol_pedidos + 1 //::oEditFolio:Value
  ::oToolBar1:lEnabled:= .F.
  ::oBV_Master:lEnabled:= .T.
  ::oBV_Items:lEnabled:= .T.
  ::lAddChg:= .T.
  ::oED_Folio:lEnabled:= .F.
  ::oED_Folio:Value:= ::oSQLEmpresas:fol_pedidos + 1
  ::oED_PorCienIVA:Value   := ::oSQLEmpresas:iva
  ::oLabelIva:cText := AllTrim( Str( ::oSQLEmpresas:iva, 5, 2 ) ) + "% I.V.A."

  ::oSQLPedidos:AddNew()
  ::oSQLPedidos:ID_EMPRESA  := AppData:cIDCompany
  ::oSQLPedidos:FOLIO_PEDIDO:= nFolioPedido
  ::oSQLPedidos:FECHA_PEDIDO:= Date()

  ::oSQLPedidos:IVA_PORCIENTO:= 0
  IF ::oSQLEmpresas:iva != NIL
     IF ValType( ::oSQLEmpresas:iva ) = "N"
        IF ::oSQLEmpresas:iva > 0
           ::oSQLPedidos:IVA_PORCIENTO:= ::oSQLEmpresas:iva
        ENDIF
     ENDIF
  ENDIF
  WITH OBJECT ::oSQLDetalle
       :oDataSource:= AppData:oMySQLMain
       :cSelect    := "SELECT detalle.*,items.nombre_item "+;
                      "FROM pedidos_detalle AS detalle " + ;
                      "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                      "WHERE detalle.id_empresa='"  + ::oSQLPedidos:id_empresa + "' AND '0'"
       IF :lOpen
          :Close()
       ENDIF
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Pedidos"+ HB_EOL() + ;
                      :cLastError, "Error de conexion.." )
             RETURN NIL
          ENDIF
       ENDIF
  END WITH
  ::nCapturaItem:= 0
  ::oED_Fecha:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD EditClienteBtnClick( oSender, Value ) CLASS TFormPedidos

  WITH OBJECT TFormHelpClientes():New(Self)
       // :oFolderPage2:lEnabled:= .F.
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cRFC_Cliente
          ::oNE_ClaveCliente:Value:= :cID_Cliente
          ::oNE_PrecioCliente:Value := AllTrim(Str(Val(:cPrecioVenta)))
          ::oMEM_DatosCliente:Value:= :cNOM_Cliente
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD EditClienteExit( oSender, oNextCtl ) CLASS TFormPedidos
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  IF Empty(AllTrim( oSender:value ))
     RETURN .T.
  ENDIF
  nLenRFC:= Len( AllTrim(oSender:value) )
  cRFC   := AllTrim( oSender:value )
  IF cRFC != "XAXX010101000"
     // OEMG680314RR7
     DO CASE
       CASE nLenRFC == 13
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 5
                    IF !HB_IsChar( cChar )
                        AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 7, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                AvisoGrande( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 7, 2 ) )
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 9, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 9, 2 ) )
                RETURN .F.
             ENDIF
       CASE nLenRFC == 12
             FOR EACH cChar IN cRFC
                 IF cChar:__EnumIndex() < 4
                    IF !HB_IsChar( cChar )
                        AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                        RETURN .F.
                    ENDIF
                 ENDIF
             NEXT
             nMes:= SubStr( cRFC, 6, 2 )
             IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
                AvisoGrande( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 6, 2 ) )
                RETURN .F.
             ENDIF
             nDia:= SubStr( cRFC, 8, 2 )
             IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
                AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 8, 2 ) )
                RETURN .F.
             ENDIF
        OTHER
          AvisoGrande( "R.F.C. MAL FORMADO POR FAVOR VERIFIQUE.." )
          RETURN .F.
     ENDCASE
     cSQLQuery:= "SELECT id_cliente," + ;          // 1
                        "nif,"        +  ;         // 2
                        "nombre_cliente,"  + ;     // 3
                        "domicilio,"  + ;          // 4
                        "no_interior,"+ ;          // 5
                        "no_exterior," + ;          // 6
                        "colonia,"    + ;          // 7
                        "cod_postal," + ;          // 8
                        "localidad,"  + ;          // 9
                        "municipio,"  + ;          // 10
                        "estado," + ;              // 11
                        "precio FROM cat_clientes " + ;
                        "WHERE nif='" + oSender:value + ;
                        "' AND id_cliente='" + ::oNE_ClaveCliente:Value + "'"
     aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
  ELSE
     aClientes:= { { "GENERICO", "XAXX010101000", ;
                     "COMPROBANTE GLOBAL DE OPERACIONES CON PUBLICO EN GENERAL", ;
                     ::oSQLEmpresas:CALLE, ;
                     ::oSQLEmpresas:NO_INT, ;
                     ::oSQLEmpresas:NO_EXT, ;
                     ::oSQLEmpresas:COLONIA, ;
                     ::oSQLEmpresas:CODPOS, ;
                     ::oSQLEmpresas:LOCALIDAD, ;
                     "", ;
                     ::oSQLEmpresas:ESTADO, ;
                     ::oSQLEmpresas:PAIS } }
  ENDIF
  IF Len( aClientes ) > 0
     IF aClientes[1,2] == NIL
        aClientes[1,2]:= ""
     ENDIF
     IF aClientes[1,3] == NIL
        aClientes[1,3]:= ""
     ENDIF
     IF aClientes[1,4] == NIL
        aClientes[1,4]:= ""
     ENDIF
     IF aClientes[1,5] == NIL
        aClientes[1,5]:= ""
     ENDIF
     IF aClientes[1,6] == NIL
        aClientes[1,6]:= ""
     ENDIF
     IF aClientes[1,7] == NIL
        aClientes[1,7]:= ""
     ENDIF
     IF aClientes[1,8] == NIL
        aClientes[1,8]:= 0
     ENDIF
     IF aClientes[1,9] == NIL
        aClientes[1,9]:= ""
     ENDIF
     IF aClientes[1,10] == NIL
        aClientes[1,10]:= ""
     ENDIF
     IF aClientes[1,11] == NIL
        aClientes[1,11]:= ""
     ENDIF
     IF aClientes[1,12] == NIL
        aClientes[1,12]:= "1"
     ENDIF
     ::oMEM_DatosCliente:Value:= aClientes[1,3]
     ::cPrecioCliente:= aClientes[1,12]
  ELSE
     AvisoGrande( "EL R.F.C. NO SE ENCUENTRA EN EL CATALOGO DE CLIENTES.."+ HB_EOL() + ;
              "POR FAVOR VERIFIQUE..", "RFC NO ENCONTRADO" )
     RETURN .F.
  ENDIF
  ::oBtnBrowseDetalle:lEnabled:= .T.
  ::oBtnAddItem:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD FolderChange( oSender, nIndex, nFromTab ) CLASS TFormPedidos

  IF nIndex == 1
     IF ::oSQLPedidos:lOnAppend() .OR. ::oSQLPedidos:lOnEdit()
        ::oSQLPedidos:Cancel()
     ENDIF
     ::lAddChg:= .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CalculaTotal( lGrabarTotales ) CLASS TFormPedidos
   LOCAL nRecNo, nSubTotal, nIva, cSQLQuery, aClientes

   DEFAULT lGrabarTotales TO .F.

   nRecNo := ::oSQLDetalle:RecNo()

   ::oNE_PorCienDescto:Value := ::oSQLPedidos:DESCTO1
   ::oNE_PorCienIVA:Value:= ::oSQLPedidos:IVA_PORCIENTO
   ::oNE_Sumatoria:Value:= 0
   ::oNE_ImporteDescuento:Value := 0
   ::oNE_SubDescuento:Value:= 0
   ::oNE_ImporteIVA:Value:= 0
   ::oNE_TotalGeneral:Value:= 0
   nIva := 0
   WITH OBJECT ::oSQLDetalle
      :GoTop()
      DO WHILE ! :Eof()
         IF ::oSQLDetalle:iva_importe > 0
            nIva := ::oSQLDetalle:iva_importe
         ELSE
            nIva := 0
         ENDIF
         ::oNE_Sumatoria:Value += ::oSQLDetalle:subtotal
         ::oNE_TotalGeneral:Value += ::oSQLDetalle:total
         :Skip()
      ENDDO
   END WITH
   ::oNE_TotalGeneral:Value := ::oNE_Sumatoria:Value + ::oNE_ImporteIVA:Value
   IF ::oSQLPedidos:sumatoria==0
      lGrabarTotales:= .T.
   ENDIF
   IF lGrabarTotales
      cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente FROM cat_clientes WHERE "+;
                  "nif='"  + ::oED_RFC:value + "' AND "+;
                  "id_cliente='" + AllTrim(::oNE_ClaveCliente:Value ) + "'"
      aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )

      cSQLQuery:= "UPDATE pedidos_historico SET "+;
                  "nom_cliente='"+aClientes[1,3]+"', "+;
                  "sumatoria='"+ AllTrim(Str(::oNE_Sumatoria:Value))+"',"+;
                  "iva='"+ AllTrim(Str(::oNE_ImporteIVA:Value))+"',"+;
                  "total='"+ AllTrim(Str(::oNE_TotalGeneral:Value))+"',"+;
                  "descuentos='"+ AllTrim(Str(::oNE_ImporteDescuento:Value))+"' "+;
                  "WHERE "+;
                  "folio_pedido='"+::oSQLPedidos:folio_pedido+"' AND "+;
                  "fecha_pedido='"+DToS(::oSQLPedidos:fecha_pedido)+"' AND "+;
                  "id_empresa='"+::oSQLPedidos:id_empresa+"'"
      AppData:oMySQLMain:Execute( cSQLQuery )
      ::oSQLPedidos:RefreshCurrent()
   ENDIF
   ::oNE_ImporteIVA:nClrPane      := IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteDescuento:nClrPane := IF( ::oNE_ImporteDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_SubDescuento:nClrPane    := IF( ::oNE_SubDescuento:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_PorCienIVA:nClrPane      := IF( ::oNE_PorCienIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_ImporteIVA:nClrPane      := IF( ::oNE_ImporteIVA:Value > 0, clWhite, 0xEBEBEB )
   ::oNE_TotalGeneral:Value:= ::oNE_TotalGeneral:Value

   ::oSQLDetalle:GoTo( nRecNo )

RETURN NIL

//------------------------------------------------------------------------------
METHOD PrnFormato_DOS( hVars ) CLASS TFormPedidos
/*-----------------------------------------------------------------------------------------------*/
  LOCAL nTotal,lTotal,cString,nLinea,nFila,cNameDir,cFileTemp

  IF !PreguntaGrandeNo("IMPRIMIR PEDIDO EN IMPRESORA DE MATRIZ DE PUNTO", "CFDI 4.0")
     RETURN .F.
  ENDIF

  BEGIN SEQUENCE
     cNameDir:= Application:cDirectory + "SPOOL"
     IF !hb_DirExists( cNameDir )
        MAKEDIR( cNameDir )
     ENDIF
  RECOVER
     AvisoGrande( "HA OCURRIDO UN ERROR, AL CREAR LA CARPETA TEMPORAL.."+ CRLF +;
              "DE IMPRESION..VUELVA A INTENTARLO", "Error de Escritura en Disco" )
     RETURN .F.
  END SEQUENCE
  Wait_On( "Imprimiendo pedido..")
  WITH OBJECT ::oSQLDetalle
       :oDataSource:= AppData:oMySQLMain
       :cSelect    := "SELECT * FROM pedidos_detalle WHERE id_empresa='" + ::oSQLPedidos:id_empresa + "'" +;
                       " AND folio_pedido='" + ::oSQLPedidos:folio_pedido + "'"
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Pedidos"+ HB_EOL() + ;
                   :cLastError, "Error de conexion.." )
          RETURN NIL
       ENDIF
  END WITH
  cFileTemp:= cNameDir +"\F"+ AllTrim(::oSQLPedidos:folio_pedido)+".prn"
  cString:= ""
  nLinea:= 13
  nTotal:= 0
  lTotal:= .T.
  cString:= ::Head_DOS(cString)
  ::oSQLDetalle:GoTop()
  DO WHILE !::oSQLDetalle:Eof()
     ++nLinea
     IF ::oSQLDetalle:cantidad == 0 .OR. ::oSQLDetalle:precio == 0
        lTotal:= .F.
        IF ::oSQLDetalle:cantidad > 0
           cString+= Transform( ::oSQLDetalle:cantidad, '9,999.999' ) + " "+ ;
                     SubStr(AllTrim(::oSQLDetalle:unidad),1,5) + " "+;
                     SubStr(AllTrim(::oSQLDetalle:nombre_item),1,38) + ;
                     " ___________" + " ___________" + Hb_OsNewLine()
        ELSE
           IF ::oSQLDetalle:precio>0
              cString+= "___________" + " "+ ;
                        Pad(::oSQLDetalle:unidad,6) + " "+;
                        Pad(AllTrim(::oSQLDetalle:nombre_item),38) + ;
                        Transform(::oSQLDetalle:precio, "9999,999.99" ) + ;
                         " ___________" + Hb_OsNewLine()
           ELSE
              cString+= "___________" + " "+ ;
                        Pad(::oSQLDetalle:unidad,6) + " "+;
                        Pad(AllTrim(::oSQLDetalle:nombre_item),38) + ;
                        "___________  ___________" + Hb_OsNewLine()
           ENDIF
        ENDIF
     ELSE
        cString+= Transform( ::oSQLDetalle:cantidad, '9,999.999' ) + " "+ ;
                  Pad(AllTrim(::oSQLDetalle:unidad),6) + " " + ;
                  Pad(AllTrim(::oSQLDetalle:nombre_item),38) + " " +;
                  Transform(::oSQLDetalle:precio, "9999,999.99" ) + " " + ;
                  Transform( ::oSQLDetalle:cantidad * ::oSQLDetalle:precio, "9999,999.99" ) + Hb_OsNewLine()
     ENDIF
     IF nLinea >= 51
        cString+=REPLI("-",79)+Hb_OsNewLine()
        cString+=" SALIDA LA MERCANCIA, NO SE ACEPTAN DEVOLUCIONES. POR    "+chr(27)+"!"+ chr(10)+"T O T A L $ "+ Transform( nTotal, '999,999.99' )+chr(27)+"!"+Chr(3)+Hb_OsNewLine()
        cString+=" TRATARSE DE PRODUCTOS PERECEDEROS."+Hb_OsNewLine()
        cString+=" MERCANCIA RECIBIDA A MI ENTERA SATISFACCION"+Hb_OsNewLine()
        cString+=""+Hb_OsNewLine()
        cString+=" __________________________________"+Chr(12)+Hb_OsNewLine()
        ::Head_DOS()
        nLinea:= 13
     ENDIF
     nTotal+= ( ::oSQLDetalle:cantidad * ::oSQLDetalle:precio )
     ::oSQLDetalle:Skip()
  ENDDO
  cString+=Hb_OsNewLine()
  FOR nFila:= nLinea TO 51
      cString+=""+Hb_OsNewLine()
  NEXT nFila
  cString+=REPLI("-",79)+Hb_OsNewLine()
  IF lTotal
     cString+=" SALIDA LA MERCANCIA, NO SE ACEPTAN DEVOLUCIONES. POR    "+chr(27)+"!"+ chr(10)+"T O T A L $ "+ Transform( nTotal, '999,999.99' )+chr(27)+"!"+Chr(3)+Hb_OsNewLine()
  ELSE
     cString+=" SALIDA LA MERCANCIA, NO SE ACEPTAN DEVOLUCIONES. POR    "+chr(27)+"!"+ chr(10)+"T O T A L $ "+ '____________'+chr(27)+"!"+Chr(3)+Hb_OsNewLine()
  ENDIF
  cString+=" TRATARSE DE PRODUCTOS PERECEDEROS."+Hb_OsNewLine()
  cString+=" MERCANCIA RECIBIDA A MI ENTERA SATISFACCION"+Hb_OsNewLine()
  cString+=""+Hb_OsNewLine()
  cString+=" __________________________________"+Hb_OsNewLine()+Chr(12)
  IF WriteStream( cFileTemp, cString )
     Wait_Off()
     WIN_PrintFileRaw( "EPSON LX-300+II ESC/P", cFileTemp, "FOLIO: " + AllTrim(::oSQLPedidos:folio_pedido) )
  ENDIF
  Wait_Off()

  RETURN NIL

/*-----------------------------------------------------------------------------------------------*/
METHOD Head_DOS(cString) CLASS TFormPedidos
/*-----------------------------------------------------------------------------------------------*/
  LOCAL cFileTemp,cSQLQuery,oMatriz,cNumero

  cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"

  oMatriz:= AppData:oMySQLMain:Query(cSQLQuery)
  oMatriz:Open()

  cString+= chr(27)+ "!" + chr(24) + ;
            PadC( AllTrim(AllTrim(hb_oemtoansi(oMatriz:nombre_comercial))),79) + Hb_OsNewLine()
  cString+= chr(27)+"!"+ chr(10)+PadC(AllTrim(oMatriz:nombre),79) + Hb_OsNewLine()
  cString+= PadC( "R.F.C. "+ AllTrim( oMatriz:nif),79) + chr(27)+"!"+Chr(3) +  Hb_OsNewLine()
  cNumero:= ""
  cString+= PadC(AllTrim(oMatriz:DOMICILIO)+cNumero,79) + Hb_OsNewLine()
  cString+= PadC( "COL. " +AllTrim(oMatriz:COLONIA) + " C.P. " + oMatriz:codpos,78) + Hb_OsNewLine()
  cString+= PadC( AllTrim(oMatriz:MUNICIPIO) + ", " + AllTrim(oMatriz:ESTADO) + ". " + AllTrim(oMatriz:PAIS),78) + Hb_OsNewLine()
  IF !Empty(AllTrim(oMatriz:TELEFONO1) )
     cString+= PadC( "TELS: "+AllTrim(oMatriz:TELEFONO1), 79 ) + Hb_OsNewLine()
  ENDIF
  cString+= chr(27)+ "!" + chr(24) + "FECHA: "+DToC(::oSQLPedidos:fecha_pedido)+Space(50)+;
                                     "FOLIO:"+ ::oSQLPedidos:folio_pedido+chr(27)+"!"+Chr(3) +  Hb_OsNewLine()
  cString+= Repli("-",79) + Hb_OsNewLine()
  cString+= "  Cliente: " + chr(27)+ "!" + chr(24)+AllTrim(::oSQLPedidos:nom_cliente)+chr(27)+"!"+Chr(3)+Hb_OsNewLine()
  cString+= "   R.F.C.: " + chr(27)+ "!" + chr(24)+AllTrim(::oSQLPedidos:rfc_cliente)+chr(27)+"!"+Chr(3)+Hb_OsNewLine()
  cString+= "Domicilio: " + AllTrim(::oSQLPedidos:dom_cliente)+" COL. "+;
                            AllTrim(::oSQLPedidos:col_cliente)+" CP: "+;
                            AllTrim(::oSQLPedidos:codpos_cliente)+Hb_OsNewLine()
  cString+= "   Ciudad: " + AllTrim(::oSQLPedidos:mun_cliente)+" "+;
                            AllTrim(::oSQLPedidos:edo_cliente)+Hb_OsNewLine()
  cString+= Repli("-",79) + Hb_OsNewLine()
  cString+= "CANTIDAD UNIDAD DESCRIPCION DEL PRODUCTO                    PRECIO       IMPORTE" + Hb_OsNewLine()
  cString+= Repli("-",79) + chr(27)+"!"+ chr(0) + Chr(8) + Hb_OsNewLine()

  RETURN cString

/*-----------------------------------------------------------------------------------------------*/
METHOD PrnFormatoMatrix(oSender) CLASS TFormPedidos
/*-----------------------------------------------------------------------------------------------*/
  LOCAL oFR

  IF !PreguntaGrandeNo("IMPRIMIR PEDIDO EN IMPRESORA DE MATRIZ DE PUNTO", "CFDI 4.0")
     RETURN .F.
  ENDIF
  Wait_On( "Imprimiendo pedido..")
  WITH OBJECT ::oSQLDetalle
       :oDataSource:= AppData:oMySQLMain
       :cSelect:= "SELECT * FROM pedidos_detalle WHERE "+;
                  "id_empresa='" + ::oSQLPedidos:id_empresa + "' AND " +;
                  "folio_pedido='" + ::oSQLPedidos:folio_pedido + "'"
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Pedidos"+ HB_EOL() + ;
                   :cLastError, "Error de conexion.." )
          RETURN NIL
       ENDIF
  END WITH
  oFR := frReportManager():New()

  SetXailerDS( oFR, "SETUPS", ::oSQLEmpresas )
  SetXailerDS( oFR, "DETALLE", ::oSQLDetalle )

  oFR:SetTitle( "Pedidos" )
  oFR:LoadFromFile( "Reportes\ReciboMatriz.FR3" )
  Wait_Off()

  oFR:SetProperty( "PDFExport", "Compressed", .T. )
  oFR:SetProperty( "PDFExport", "EmbeddedFonts", .T. )
  oFR:SetProperty( "PDFExport" ,"PrintOptimized",.T.)
  oFR:SetProperty( "PDFExport", "OpenAfterExport", .T. )
  oFR:SetProperty( "PDFExport", "Outline", .T. )
  oFR:SetProperty( "PDFExport", "Author", AllTrim(::oSQLEmpresas:nombre) )
  oFR:SetProperty( "PDFExport", "Subject", "Recibo de Ventas" )
  oFR:SetProperty( "PDFExport", "Creator", AllTrim(::oSQLEmpresas:nombre_comercial) )
  oFR:PreviewOptions:SetAllowEdit(.F.)
  oFR:PreviewOptions:SetButtons(FR_PB_PRINT + FR_PB_EXPORT + FR_PB_ZOOM + FR_PB_FIND + FR_PB_OUTLINE + FR_PB_PAGESETUP + FR_PB_TOOLS + FR_PB_EDIT +FR_PB_NAVIGATOR + 2048)
  oFR:PreviewOptions:SetZoomMode(FR_ZM_WHOLEPAGE)
  oFR:PrepareReport()
  oFR:PrintOptions:SetShowDialog(.F.)
  oFR:PrintOptions:SetPrinter()
  oFR:Print(.F.)
  oFR:DesignReport()
  oFR:ClearDataSets()
  oFR:DestroyFr()

  RETURN NIL

//------------------------------------------------------------------------------
METHOD EditarPedido( oSender ) CLASS TFormPedidos
  LOCAL aDetalle, nSubTotal, nIVA, nTotal, nImporteIVA, lTieneIVA, lMasIVA, nPerIVA
  LOCAL cSQLQuery, aSQLQuery, aClientes

  IF ::oBrwPedidos:nLen == 0
     MsgBeep()
     RETURN NIL
  ENDIF
  IF !Empty( AllTrim( ::oSQLPedidos:ID_CLIENTE ) )
     cSQLQuery:= "SELECT id_cliente," + ;          // 1
                        "nif,"        +  ;         // 2
                        "nombre_cliente,"  + ;     // 3
                        "domicilio,"  + ;          // 4
                        "no_interior,"+ ;          // 5
                        "no_exterior," + ;         // 6
                        "colonia,"    + ;          // 7
                        "cod_postal," + ;          // 8
                        "localidad,"  + ;          // 9
                        "municipio,"  + ;          // 10
                        "estado," + ;              // 11
                        "precio FROM cat_clientes " + ;
                        "WHERE nif='" + ::oSQLPedidos:RFC_CLIENTE + ;
                        "' AND id_cliente='"+ AllTrim(::oSQLPedidos:ID_CLIENTE ) + "'"
  ELSE
     cSQLQuery:= "SELECT id_cliente," + ;          // 1
                        "nif,"        +  ;         // 2
                        "nombre_cliente,"  + ;     // 3
                        "domicilio,"  + ;          // 4
                        "no_interior,"+ ;          // 5
                        "no_exterior," + ;         // 6
                        "colonia,"    + ;          // 7
                        "cod_postal," + ;          // 8
                        "localidad,"  + ;          // 9
                        "municipio,"  + ;          // 10
                        "estado," + ;              // 11
                        "precio FROM cat_clientes WHERE nif='" + ::oSQLPedidos:RFC_CLIENTE + "'"
  ENDIF
  aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
  IF Len( aClientes ) > 0
     IF aClientes[1,2] == NIL
        aClientes[1,2]:= ""
     ENDIF
     IF aClientes[1,3] == NIL
        aClientes[1,3]:= ""
     ENDIF
     IF aClientes[1,4] == NIL
        aClientes[1,4]:= ""
     ENDIF
     IF aClientes[1,5] == NIL
        aClientes[1,5]:= ""
     ENDIF
     IF aClientes[1,6] == NIL
        aClientes[1,6]:= ""
     ENDIF
     IF aClientes[1,7] == NIL
        aClientes[1,7]:= ""
     ENDIF
     IF aClientes[1,8] == NIL
        aClientes[1,8]:= 0
     ENDIF
     IF aClientes[1,9] == NIL
        aClientes[1,9]:= ""
     ENDIF
     IF aClientes[1,10] == NIL
        aClientes[1,10]:= ""
     ENDIF
     IF aClientes[1,11] == NIL
        aClientes[1,11]:= ""
     ENDIF
     ::oNE_ClaveCliente:Value:= "<" + aClientes[1,2] + "> "
     ::oMEM_DatosCliente:Value:= aClientes[1,1]+CRLF+ ;
                                 aClientes[1,3]+CRLF+ ;
                                 AllTrim( aClientes[1,4] ) + "  " + AllTrim( aClientes[1,5] ) + " " + AllTrim( aClientes[1,6] )+CRLF+ ;
                                 AllTrim( aClientes[1,7] ) +CRLF+ ;
                                 aClientes[1,8] +CRLF+ ;
                                 AllTrim( aClientes[1,9] ) + " " + AllTrim( aClientes[1,10] ) + " " + AllTrim( aClientes[1,11] )
     ::cPrecioCliente:= AllTrim(Str(Val(aClientes[1,12])))
  ELSE
     ::oMEM_DatosCliente:Value:= ""
  ENDIF
  WITH OBJECT ::oSQLDetalle
       :oDataSource:= AppData:oMySQLMain
       :cSelect    := "SELECT detalle.*,items.nombre_item "+;
                      "FROM pedidos_detalle AS detalle " + ;
                      "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item WHERE " + ;
                      "detalle.id_empresa='"  + ::oSQLPedidos:id_empresa + "' AND " + ;
                      "detalle.folio_pedido='" + ::oSQLPedidos:folio_pedido + "'"
       :Close()
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Pedidos"+ HB_EOL() + ;
                      :cLastError, "Error de conexion.." )
             RETURN NIL
          ENDIF
       ENDIF
  END WITH
  IF ( ::oSQLPedidos:PRECIO_CLIENTE != NIL )
     IF !Empty( AllTrim(::oSQLPedidos:PRECIO_CLIENTE) )
        IF AllTrim(::oSQLPedidos:PRECIO_CLIENTE) != "0"
           ::cPrecioCliente:= AllTrim(Str(Val(::oSQLPedidos:PRECIO_CLIENTE)))
        ELSE
           ::cPrecioCliente:= AllTrim(Str(Val(aClientes[1,12])))
        ENDIF
     ELSE
        ::cPrecioCliente:= AllTrim(Str(Val(aClientes[1,12])))
     ENDIF
  ELSE
     ::cPrecioCliente:= AllTrim(Str(Val(aClientes[1,12])))
  ENDIF
  ::oNE_PrecioCliente:Value:=  ::cPrecioCliente
  ::oNE_ClaveCliente:Value:= ::oSQLPedidos:ID_CLIENTE
  ::oNE_Sumatoria:Value:= ::oSQLPedidos:SUBTOTAL
  ::oNE_TotalGeneral:Value:= ::oSQLPedidos:TOTAL

  ::oToolBar1:lEnabled:= .F.
  ::oBV_Master:lEnabled:= .T.
  ::oBV_Items:lEnabled:= .T.
  ::oBtnOkPedidos:lEnabled:= .T.
  ::oBtnCerrarCaptura:lEnabled:= .T.

  ::lAddChg:= .F.
  ::nCapturaItem:= 0
  nIVA:= 0

  ::oSQLPedidos:Edit()
  ::oED_Fecha:SetFocus()
  ::oSQLPedidos:PRECIO_CLIENTE:= ::cPrecioCliente

  IF ValType( ::oSQLPedidos:iva_porciento ) != "N"
     IF ::oSQLEmpresas:iva != NIL
        IF ::oSQLEmpresas:iva > 0
           nIVA:= 1 + ( ::oSQLEmpresas:iva / 100 )
        ELSE
           nIVA:= 0
        ENDIF
     ENDIF
     ::oSQLPedidos:iva_porciento:= nIVA
  ENDIF
  ::CalculaTotal(.F.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ImprimirLaser( oSender ) CLASS TFormPedidos

   ::PrnFormatoMatrix()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CerrarVentana( oSender ) CLASS TFormPedidos
   ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormPedidos
 ::oParent:oTabsMenu:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormPedidos
   ::oBtnEditItem:Click()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBrowseItems( oSender ) CLASS TFormPedidos
   /*
   WITH OBJECT TFormItemsDetalle():New( Self )
      :ShowModal()
   END WITH
   */

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormPedidos
  LOCAL cSQLQuery, aItems

  ::lAddItem:= .T.
  ::oBV_Items:lEnabled:= .T.
  ::oBtnDelItem:lEnabled  := .F.
  ::oBtnNotasItem:lEnabled:= .F.
  ::oBtnEditItem:lEnabled:=.F.

  ::oED_IdItem:Value  := Space(20)
  ::oED_CantidadItem:Value:= 1
  ::oED_CostoItem:value:= 0
  ::oED_DesctoItem:value:= 0
  ::oED_UnidadSat:Value:= "EA"
  ::oED_Unidad:Value:= "No Aplica"
  ::oCbxTipoIvaPartida:cText:= "IVA Incluido"
  ::oCbxTipoIvaPartida:nIndex:= 1
  ::oED_NombreItem:Value:= Space(50)
  ::oED_PrecioDescto:Value:= 0.00
  ::oED_PrecioIVA:Value:= 0.00
  ::oED_ImportePartida:Value:= 0.00

  ::oED_IdItem:SetFocus()
  ::RequestState()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnDelClick( oSender ) CLASS TFormPedidos

   IF ::oBrwdetalle:nLen == 0
      MsgBeep()
      RETURN NIL
   ENDIF
   ::oSQLDetalle:Delete()

RETURN NIL

//------------------------------------------------------------------------------
METHOD BtnNotasItemClick( oSender ) CLASS TFormPedidos

   WITH OBJECT TFormDescripItems():New()
      :oMEMO_Nombre:value := ::oSQLDetalle:nom_item
      :oMEMO_Descripcion:value := ::oSQLDetalle:descripcion_item
      :ShowModal()
      IF :nModalResult == mrOK
         IF !Empty( AllTrim( :oMEMO_Nombre:value ) )
            IF ! ::oSQLDetalle:lOnEdit()
               ::oSQLDetalle:Edit()
            ENDIF
            ::oSQLDetalle:nom_item := AllTrim( :oMEMO_Nombre:value )
            ::oSQLDetalle:descripcion_item := AllTrim( :oMEMO_Descripcion:value )
            IF ::oSQLDetalle:lOnEdit()
               ::oSQLDetalle:Update()
            ENDIF
         ENDIF
      ELSE
         IF ::oSQLDetalle:lOnEdit()
            ::oSQLDetalle:Cancel()
         ENDIF
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD CbxTipoPagoExit( oSender, oNextCtl ) CLASS TFormPedidos
   IF oSender:nIndex==1
      ::oED_DiasCredito:lEnabled:= .F.
   ELSE
      ::oED_DiasCredito:lEnabled:= .T.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwDetalleCheckState( oSender ) CLASS TFormPedidos
   IF oSender:lFocused .AND. oSender:nLen > 0
      ::oBtnBrowseDetalle:lEnabled:=.T.
      ::oBtnAddItem:lEnabled:= .T.
      ::oBtnDelItem:lEnabled:= .T.
      ::oBtnNotasItem:lEnabled:= .T.
      ::oBtnEditItem:lEnabled:= .T.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCerrarCapturaClick( oSender ) CLASS TFormPedidos

  IF ::oSQLPedidos:lOnAppend() .OR. ::oSQLPedidos:lOnEdit()
     ::oSQLPedidos:Cancel()
  ENDIF

  ::lAddChg:= .F.
  ::lAddItem:= .F.
  ::oBV_Master:lEnabled:= .F.
  ::oBV_Items:lEnabled:= .F.
  ::oBtnBrowseDetalle:lEnabled:= .F.
  ::oBtnCerrarCaptura:lEnabled:= .F.
  ::oBtnOkPedidos:lEnabled:= .F.
  ::oBtnAddItem:lEnabled:= .F.
  ::oBtnDelItem:lEnabled:= .F.
  ::oBtnNotasItem:lEnabled:= .F.
  ::oBtnEditItem:lEnabled:= .F.
  ::oNE_Sumatoria:Value:= 0
  ::oNE_PorCienDescto:Value:= 0
  ::oNE_ImporteDescuento:Value  := 0
  ::oNE_SubDescuento:Value:= 0
  ::oNE_ImporteIVA:Value  := 0
  ::oNE_TotalGeneral:Value:= 0
  ::oToolBar1:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditItemClick( oSender ) CLASS TFormPedidos
  LOCAL cSQLQuery, aItems

  ::oBV_Items:lEnabled:= .T.
  ::oBtnDelItem:lEnabled  := .F.
  ::oBtnNotasItem:lEnabled:= .F.
  ::oBtnAddItem:lEnabled:=.F.
  ::oED_IdItem:lEnabled:= .F.

  ::oED_IdItem:Value:= ::oSQLDetalle:id_item
  ::oED_CantidadItem:Value:= ::oSQLDetalle:cantidad
  ::oED_CostoItem:value:= ::oSQLDetalle:precio
  ::oED_DesctoItem:value:= ::oSQLDetalle:descto1
  ::oED_UnidadSat:Value:= ::oSQLDetalle:unidad_sat
  ::oED_Unidad:Value:= ::oSQLDetalle:unidad
  ::oCbxTipoIvaPartida:cText:= ::oSQLDetalle:tipo_iva
  ::oED_NombreItem:Value:= ::oSQLDetalle:nombre_item
  ::oED_PrecioDescto:Value:= ::oSQLDetalle:precio_descto
  ::oED_PrecioIVA:Value:= ::oSQLDetalle:precio_iva
  ::oED_ImportePartida:Value:= ::oSQLDetalle:total
  ::oED_NombreItem:SetFocus()
  ::RequestState()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkPedidosClick( oSender ) CLASS TFormPedidos

  IF ::oSQLPedidos:lOnAppend() .OR. ::oSQLPedidos:lOnEdit()
     ::oSQLPedidos:Cancel()
  ENDIF
  ::lAddChg:= .F.
  ::lAddItem:= .F.
  ::oBV_Master:lEnabled:= .F.
  ::oBV_Items:lEnabled:= .F.
  ::oBtnBrowseDetalle:lEnabled:= .F.
  ::oBtnAddItem:lEnabled:= .F.
  ::oBtnDelItem:lEnabled:= .F.
  ::oBtnNotasItem:lEnabled:= .F.
  ::oBtnEditItem:lEnabled:= .F.
  ::oBtnCerrarCaptura:lEnabled:= .T.
  ::oNE_Sumatoria:Value:= 0
  ::oNE_PorCienDescto:Value:= 0
  ::oNE_ImporteDescuento:Value  := 0
  ::oNE_SubDescuento:Value:= 0
  ::oNE_ImporteIVA:Value  := 0
  ::oNE_TotalGeneral:Value:= 0
  ::oToolBar1:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
STATIC FUNCTION WriteStream( cFile, cStream )
//------------------------------------------------------------------------------
  LOCAL nHandle

  nHandle := FCreate( cFile )
  IF FError() <> 0
     RETURN( .F. )
  ENDIF
  FWrite( nHandle, cStream, Len(cStream) )
  FClose( nHandle )

RETURN ( FError() == 0 )

//------------------------------------------------------------------------------
METHOD CbxTipoIvaExit( oSender, oNextCtl ) CLASS TFormPedidos
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte

   IF ::oED_PorCienIVA:Value>0
   ELSE
      ::oCbxTipoIvaPartida:nIndex:= 3
   ENDIF
   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
        IF oSender:nIndex == 1
            nIVA:=  1 + ( ::oED_PorCienIVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF oSender:nIndex == 2
            nIVA:=  ::oED_PrecioDescto:Value * ( ::oED_PorCienIVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value + nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF oSender:nIndex == 3
            ::oED_PrecioIVA:Value:= ::oED_PrecioDescto:Value
         ENDIF
         ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
      ENDIF
   ELSE
      ::oED_PrecioDescto:Value:= 0
      nImporte:= 0
      IF oSender:nIndex == 1
         nIVA:=  1 + ( ::oED_PorCienIVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIVA
      ELSEIF oSender:nIndex == 2
         nIVA:=  ::oED_CostoItem:Value * ( ::oED_PorCienIVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value + nIVA
      ELSEIF oSender:nIndex == 3
         nImporte:= ::oED_CostoItem:Value
      ENDIF
      ::oED_PrecioIVA:Value:= nImporte
      ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
   ::oBtnOkPartida:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CostoItemExit( oSender, oNextCtl ) CLASS TFormPedidos
   LOCAL nImpDescto,nPrecioDescto,nIva,nImporte

   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  oSender:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= oSender:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oED_PorCienIVA:Value>0
         ELSE
            ::oCbxTipoIvaPartida:nIndex:= 3
         ENDIF
         IF ::oCbxTipoIvaPartida:nIndex == 2
            nIva:=  1 + ( ::oED_PorCienIVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIva
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
            nIva:=  ::oED_PrecioDescto:Value * ( ::oED_PorCienIVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value + nIva
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
            ::oED_PrecioIVA:Value:= ::oED_PrecioDescto:Value
         ENDIF
      ENDIF
   ELSE
      IF ::oED_PorCienIVA:Value>0
      ELSE
         ::oCbxTipoIvaPartida:nIndex:= 3
      ENDIF
      ::oED_PrecioDescto:Value:= 0
      IF ::oCbxTipoIvaPartida:nIndex == 1
         nIva:=  1 + ( ::oED_PorCienIVA:Value / 100 )
         nImporte:= oSender:Value / nIva
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
         nIva:=  oSender:Value * ( ::oED_PorCienIVA:Value / 100 )
         nImporte:= oSender:Value + nIva
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
         ::oED_PrecioIVA:Value:= ::oED_CostoItem:Value
      ENDIF
      ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_CantidadItemExit( oSender, oNextCtl ) CLASS TFormPedidos
   LOCAL nImpDescto,nPrecioDescto,nTotal,nIVA,nImporte

   nTotal:= oSender:value * ::oED_CostoItem:Value
   IF ::oED_DesctoItem:Value > 0
      IF ::oED_CostoItem:Value > 0
         nImpDescto:=  ::oED_CostoItem:Value * (::oED_DesctoItem:Value/100)
         nPrecioDescto:= ::oED_CostoItem:Value - nImpDescto
         ::oED_PrecioDescto:Value:= nPrecioDescto
         IF ::oED_PorCienIVA:Value>0
         ELSE
            ::oCbxTipoIvaPartida:nIndex:= 3
         ENDIF
         IF ::oCbxTipoIvaPartida:nIndex == 1
            nIVA:=  1 + ( ::oED_PorCienIVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value / nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
            nIVA:=  ::oED_PrecioDescto:Value * ( ::oED_PorCienIVA:Value / 100 )
            nImporte:= ::oED_PrecioDescto:Value + nIVA
            ::oED_PrecioIVA:Value:= nImporte
         ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
            ::oED_PrecioIVA:Value:= ::oED_PrecioDescto:Value
         ENDIF
      ENDIF
   ELSE
      IF ::oED_PorCienIVA:Value>0
      ELSE
         ::oCbxTipoIvaPartida:nIndex:= 3
      ENDIF
      ::oED_PrecioDescto:Value:= 0
      IF ::oCbxTipoIvaPartida:nIndex == 1
         nIVA:=  1 + ( ::oED_PorCienIVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value / nIVA
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 2
         nIVA:=  ::oED_CostoItem:Value * ( ::oED_PorCienIVA:Value / 100 )
         nImporte:= ::oED_CostoItem:Value + nIVA
         ::oED_PrecioIVA:Value:= nImporte
      ELSEIF ::oCbxTipoIvaPartida:nIndex == 3
         ::oED_PrecioIVA:Value:= ::oED_CostoItem:Value
      ENDIF
   ENDIF
   ::oED_ImportePartida:Value:= ::oED_CantidadItem:value * ::oED_CostoItem:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemExit( oSender, oNextCtl ) CLASS TFormPedidos
  LOCAL oWait,cID_Item,oSQLItems,cSQLQuery,nFieldPos,cMedida,aUnidades,lSinUnidad

  IF !EMPTY( Alltrim(oSender:value) )
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_DesctoItem .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_NombreItem
      ELSE
         IF oNextCtl == ::oBtnCerrarCaptura .OR. ;
            oNextCtl == ::oBrwPedidos
            RETURN NIL
         ENDIF
         ::oBtnUndoPartida:Click()
         oNextCtl:SetFocus()
         RETURN NIL
      ENDIF
      Wait_On("Buscando coincidencias de conceptos..","Conexión")
      oSender:value:= AllTrim(Upper( oSender:value ))
      cSQLQuery:= "SELECT * FROM cat_articulos WHERE "+;
                  "id_item='" + AllTrim(oSender:value) + "'"
      WITH OBJECT ::oSQLItems
           :Close()
           :cSelect:= cSQLQuery
           :lOpen:= .T.
      END
      Wait_Off()
      IF ::oSQLItems:RecCount()== 0
         WITH OBJECT TFormHlpArticulos():New()
              :oFP_Unidades:lEnabled:= .F.
              :oFP_Sat:lEnabled:= .F.
              :oFP_Unidades:lEnabled:= .F.
              // :oFP_SIA:lEnabled:= .F.
              :oFolderItems:nIndex:= 1
              IF !Empty( oSender:Value )
                 :oEditBuscar:Value:= AllTrim(oSender:Value)
                 :oBrwArticulos:SetFocus(.T.)
              ENDIF
              :ShowModal()
              IF :nModalResult = mrOK
                 oSender:Value:= PadR( :cID_Item ,20)
                 ::oED_NombreItem:Value:= :cNOM_Item
                 ::oED_CostoItem:Value:= :nPU_Item
                 cSQLQuery:= "SELECT * FROM cat_articulos WHERE "+;
                              "id_item='" + AllTrim(oSender:value) + "'"
                 WITH OBJECT ::oSQLItems
                      :Close()
                      :cSelect:= cSQLQuery
                      :lOpen:= .T.
                 END WITH
              ELSE
                 RETURN .F.
              ENDIF
              :Close()
         END WITH
      ENDIF
      Wait_Off()
      lSinUnidad:=.F.
      IF ::oSQLItems:unidad_sat==NIL
         lSinUnidad:=.T.
      ELSEIF Empty(AllTrim(::oSQLItems:unidad_sat))
         lSinUnidad:=.T.
      ENDIF
      IF lSinUnidad
         AvisoGrande( "El artículo,producto o servicio no tiene unidad del SAT","CFDI 4.0")
         RETURN .F.
      ENDIF
      cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
                  "id_unidad='"+::oSQLItems:unidad_sat+ "'"
      aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
      ::oED_NombreItem:value:= ::oSQLItems:nombre_item
      ::oED_Unidad:Value:= ::oSQLItems:uni_entrada
      ::oED_CostoItem:Value:= ::oSQLItems:precio1
      ::oED_UnidadSat:Value:= ::oSQLItems:unidad_sat
      ::oED_ClaveSAT:Value:= ::oSQLItems:clave_sat
      IF ValType(aUnidades)="A"
         IF Len( aUnidades ) > 0
            ::oNE_NombreUnidad:Value:= aUnidades[1,1]
            ::oED_UnidadSat:cTooltipTitle:=aUnidades[1,1]
            ::oED_UnidadSat:cTooltip:=aUnidades[1,2]
         ENDIF
      ENDIF
  ELSE
      IF oNextCtl == ::oED_CantidadItem .OR. ;
         oNextCtl == ::oED_DesctoItem .OR. ;
         oNextCtl == ::oED_UnidadSat .OR. ;
         oNextCtl == ::oED_Unidad .OR. ;
         oNextCtl == ::oED_NombreItem
         AvisoGrande( "ES NECESARIO CAPTURAR UN CODIGO DE CONCEPTO... ONEXIT")
         RETURN .F.
     ENDIF
  ENDIF

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_IdItemKeyDown( oSender, nKey, nFlags ) CLASS TFormPedidos
  IF nKey == VK_ESCAPE
     ::oBtnUndoPartida:Click()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_IdItemBtnClick( oSender, Value ) CLASS TFormPedidos
   LOCAL lEnterCancel

   lEnterCancel:= .F.
   WITH OBJECT TFormHlpArticulos():New()
        :oFP_Unidades:lEnabled:= .F.
        :oFP_Sat:lEnabled:= .F.
        :oFP_Unidades:lEnabled:= .F.
        // :oFP_SIA:lEnabled:= .F.
        :oFolderItems:nIndex:= 1
        IF !Empty(AllTrim(oSender:Value))
           :oEditBuscar:= AllTrim(oSender:Value)
        ENDIF
        :ShowModal()
        IF :nModalResult = mrOK
           oSender:Value:= PadR(:cID_item,20)
           ::oED_NombreItem:Value:= :cNOM_Item
           ::oED_CostoItem:Value:= :nPU_Item
           ::oED_Unidad:Value:= :cUNI_Item
           lEnterCancel:= .T.
        ENDIF
   END WITH
   IF !lEnterCancel
      RETURN .F.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_DesctoItemExit( oSender, oNextCtl ) CLASS TFormPedidos
   ::oED_PrecioDescto:Value:=  (oSender:value/100) * ::oED_CostoItem:Value
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatBtnClick( oSender, Value ) CLASS TFormPedidos

   WITH OBJECT TFormHlpArticulos():New()
        :oFP_Items:lEnabled:= .F.
        :oFP_Sat:lEnabled:= .F.
        :oFolderItems:nIndex:= 3
        :oBtnNew:lEnabled:= .F.
        :oBtnEdit:lEnabled:= .F.
        :oBtnErase:lEnabled:= .F.
        :ShowModal()
        IF :nModalResult = mrOK
           oSender:Value:= PadR(:cID_item,20)
        ENDIF
        :Close()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSatExit( oSender, oNextCtl ) CLASS TFormPedidos
  LOCAL cSQLQuery,cUnidad

  IF !EMPTY( Alltrim(oSender:value) )
     IF oNextCtl == ::oBtnCerrarCaptura
        RETURN NIL
     ENDIF
     cSQLQuery:= "SELECT id_unidad FROM cat_unidades_sat "+;
                 "WHERE id_unidad='"+AllTrim(oSender:value)+"'"
     cUnidad:= AppData:oMySQLMain:QueryValue(cSQLQuery)
     IF cUnidad=NIL
        AvisoGrande( "UNIDAD NO EXISTE EN EL CATALOGO DE SAT", "No existe Unidad" )
        RETURN .F.
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_NombreItemBtnClick( oSender, Value ) CLASS TFormPedidos

   IF oSender:cargo==NIL .or. Empty(oSender:cargo)
      oSender:cargo:= Space(500)
   ENDIF
   WITH OBJECT TFormDescripItems():New()
      :oMEMO_Nombre:Value := oSender:Value
      :oMEMO_Descripcion:Value:= oSender:cargo
      :ShowModal()
      IF :nModalResult == mrOK
         IF !Empty( AllTrim( :oMEMO_Nombre:Value ) )
            oSender:Value:= AllTrim( :oMEMO_Nombre:Value )
            oSender:cargo:= AllTrim( :oMEMO_Descripcion:Value )
         ENDIF
      ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCapturaClick( oSender ) CLASS TFormPedidos
  LOCAL nFolCompra, nSubTotal, nImpTotal, nImpAuxi, nDescto1, nDescto2
  LOCAL nDescuentos, nNumCuenta, cNumCompra, nCostoReal
  LOCAL nFolioFactura, cSQLQuery, aItem, aClientes, nIVA, oEmpresa
  LOCAL aLastFolios, nFolio, nLen, aFolios, nLastFolio,nImporte

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
  IF EMPTY( ::oED_IdItem:value )
     Wait_Off()
     AvisoGrande( "Es necesario que capture la Clave del Artículo..." )
     ::oED_IdItem:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_UnidadSat:Value)
     Wait_Off()
     AvisoGrande( "Es necesario que capture la Unidad según el Catalogo del SAT..." )
     ::oED_UnidadSat:SetFocus()
     RETURN NIL
  ENDIF
  IF Empty(::oED_NombreItem:Value)
     Wait_Off()
     AvisoGrande( "Es necesario que capture el nombre o descripción del Concepto..." )
     ::oED_NombreItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CostoItem:Value=0
     Wait_Off()
     AvisoGrande( "El precio del Concepto es <CERO>,por favor verifique..." )
     ::oED_CostoItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oED_CantidadItem:Value=0
     Wait_Off()
     AvisoGrande( "El campo <Cantidad> del Concepto es <CERO>,por favor verifique..." )
     ::oED_CantidadItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oCbxTipoIvaPartida:nIndex=0
     Wait_Off()
     AvisoGrande( "Es necesario que capture el Tipo de Iva para el concepto..." )
     ::oED_NombreItem:SetFocus()
     RETURN NIL
  ENDIF
  IF ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit()
     ::oSQLDetalle:Cancel()
  ENDIF
  cSQLQuery:= "SELECT id_item,nombre_item FROM cat_articulos "+ ;
               "WHERE id_item='" + ::oED_IdItem:value + "'"
  aItem:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  IF ( aItem == NIL ) .OR. ( Len( aItem ) = 0 )
     Wait_Off()
     AvisoGrande("Artículo NO existe en la tabla... por favor verifique")
     RETURN .F.
  ENDIF
  IF !Empty( AllTrim(::oNE_ClaveCliente:Value) )
     cSQLQuery:= "SELECT id_cliente," + ;          // 1
                 "nif,"        +  ;         // 2
                 "nombre_cliente,"  + ;     // 3
                 "domicilio,"  + ;          // 4
                 "no_interior,"+ ;          // 5
                 "no_exterior," + ;         // 6
                 "colonia,"    + ;          // 7
                 "cod_postal," + ;          // 8
                 "localidad,"  + ;          // 9
                 "municipio,"  + ;          // 10
                 "estado," + ;              // 11
                 "precio FROM cat_clientes " + ;
                 "WHERE nif='" + ::oED_RFC:Value + "' AND "   + ;
                 "id_cliente='"+ AllTrim(::oNE_ClaveCliente:Value) + "'"
  ELSE
     cSQLQuery:= "SELECT id_cliente," + ;          // 1
                 "nif,"        +  ;         // 2
                 "nombre_cliente,"  + ;     // 3
                 "domicilio,"  + ;          // 4
                 "no_interior,"+ ;          // 5
                 "no_exterior," + ;         // 6
                 "colonia,"    + ;          // 7
                 "cod_postal," + ;          // 8
                 "localidad,"  + ;          // 9
                 "municipio,"  + ;          // 10
                 "estado," + ;              // 11
                 "precio FROM cat_clientes WHERE nif='" + ::oED_RFC:Value + "'"
  ENDIF
  aClientes:= AppData:oMySQLMain:QueryArray( cSQLQuery )
  IF aClientes != NIL
      IF Len(aClientes) > 0
         IF aClientes[1,2] == NIL
            aClientes[1,2]:= ""
         ENDIF
         IF aClientes[1,3] == NIL
            aClientes[1,3]:= ""
         ENDIF
         IF aClientes[1,4] == NIL
            aClientes[1,4]:= ""
         ENDIF
         IF aClientes[1,5] == NIL
            aClientes[1,5]:= ""
         ENDIF
         IF aClientes[1,6] == NIL
            aClientes[1,6]:= ""
         ENDIF
         IF aClientes[1,7] == NIL
            aClientes[1,7]:= ""
         ENDIF
         IF aClientes[1,8] == NIL
            aClientes[1,8]:= 0
         ENDIF
         IF aClientes[1,9] == NIL
            aClientes[1,9]:= ""
         ENDIF
         IF aClientes[1,10] == NIL
            aClientes[1,10]:= ""
         ENDIF
         IF aClientes[1,11] == NIL
            aClientes[1,11]:= ""
         ENDIF
         IF aClientes[1,12] == NIL
            aClientes[1,12]:= "1"
         ENDIF
      ENDIF
   ELSE
      aClientes:= { {"","","","","","","",0,"","","","1"} }
   ENDIF
   cSQLQuery:= "SELECT * FROM cat_empresas WHERE id_empresa='"+AppData:cIDCompany+"'"
   oEmpresa:= AppData:oMySQLMain:Query(cSQLQuery)
   oEmpresa:Open()
   IF ::nCapturaItem == 0
      ::oSQLEmpresas:refresh()
      IF ::oSQLPedidos:lOnAppend()
         nFolioFactura:= ::oSQLEmpresas:FOL_PEDIDOS + 1
         nLastFolio:= 0
         cSQLQuery:= "SELECT id_empresa,folio_pedido FROM pedidos_historico "+;
                     "WHERE id_empresa='"+AppData:cIDCompany+"' "+;
                     "ORDER BY id_empresa,folio_pedido"
         aLastFolios:= AppData:oMySQLMain:QueryArray( cSQLQuery )
         nLen:= Len( aLastFolios)
         IF nLen > 0
            FOR EACH aFolios IN aLastFolios
                aFolios[2]:= Val(aFolios[2])
            NEXT
            aLastFolios:= ASORT( aLastFolios,, , { | a1,a2 | a1[2] < a2[2] } )
            FOR EACH aFolios IN aLastFolios
                nLastFolio:= aFolios[2]
            NEXT
            IF nLastFolio > nFolioFactura
               nFolioFactura:= nLastFolio
            ELSE
               IF nLastFolio==nFolioFactura
                  nFolioFactura:= nLastFolio+1
               ENDIF
            ENDIF
         ENDIF
         ::oSQLEmpresas:Edit()
         ::oSQLEmpresas:FOL_PEDIDOS:= nFolioFactura
         ::oSQLEmpresas:Update()

         ::oSQLPedidos:id_empresa:= AppData:cIDCompany
         ::oSQLPedidos:folio_pedido:= "P"+StrZero(nFolioFactura,6)
         ::oSQLPedidos:fecha_pedido:= ::oED_Fecha:Value
         ::oSQLPedidos:hora_pedido:= Time()
         ::oSQLPedidos:id_cliente := ::oNE_ClaveCliente:Value
         ::oSQLPedidos:rfc_cliente:= ::oED_RFC:Value
         ::oSQLPedidos:precio_cliente:= ::oNE_PrecioCliente:Value
         IF ::oCbxTipoIvaPartida:nIndex=3 .OR. ::oCbxTipoIvaPartida:cText= "Sin IVA"
            ::oSQLPedidos:IVA_PORCIENTO:= 0
            ::oSQLPedidos:IVA:= 0
         ENDIF
         IF aClientes != NIL
            IF Len(aClientes) > 0
               ::oSQLPedidos:nom_cliente:= aClientes[1, 3]
               ::oSQLPedidos:dom_cliente:= aClientes[1, 4]
               ::oSQLPedidos:num_int_cliente:= aClientes[1, 5]
               ::oSQLPedidos:num_ext_cliente:= aClientes[1, 6]
               ::oSQLPedidos:col_cliente:= aClientes[1, 7]
               ::oSQLPedidos:codpos_cliente:= aClientes[1, 8]
               ::oSQLPedidos:loc_cliente:= aClientes[1, 9]
               ::oSQLPedidos:mun_cliente:= aClientes[1,10]
               ::oSQLPedidos:edo_cliente:= aClientes[1,11]
            ENDIF
         ENDIF
         ::oSQLPedidos:Update()
      ENDIF
      WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                      "FROM pedidos_detalle AS detalle " + ;
                      "LEFT JOIN cat_articulos AS items ON detalle.id_item = items.id_item " + ;
                      "WHERE detalle.id_empresa='"  + ::oSQLPedidos:id_empresa + "' " + ;
                      "AND detalle.folio_pedido='" + ::oSQLPedidos:folio_pedido + "' ORDER BY id_empresa,folio_pedido"
           :Close()
           IF !:lOpen
              :lOpen:= .T.
              IF !:lOpen
                 Wait_Off()
                 AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Pedidos"+ HB_EOL() + ;
                          :cLastError, "Error de conexion.." )
                 RETURN NIL
              ENDIF
           ENDIF
      END WITH
   ENDIF
   ::oSQLDetalle:AddNew()
   ::oSQLDetalle:id_empresa:= ::oSQLPedidos:id_empresa
   ::oSQLDetalle:folio_pedido:= ::oSQLPedidos:folio_pedido
   ::oSQLDetalle:fecha_pedido:= ::oSQLPedidos:fecha_pedido
   ::oSQLDetalle:id_item:= ::oED_IdItem:Value
   ::oSQLDetalle:nombre_item:= ::oED_NombreItem:Value
   IF ::oED_NombreItem:Cargo!=NIL .or. !Empty(::oED_NombreItem:Cargo)
      ::oSQLDetalle:descripcion_item:= ::oED_NombreItem:Cargo
   ENDIF
   ::oSQLDetalle:unidad:= ::oED_Unidad:cText
   ::oSQLDetalle:unidad_sat:= ::oED_UnidadSat:Value
   ::oSQLDetalle:clave_sat:= ::oED_ClaveSAT:Value
   ::oSQLDetalle:tipo_iva:= ::oCbxTipoIvaPartida:cText
   ::oSQLDetalle:cantidad:= ::oED_CantidadItem:Value
   ::oSQLDetalle:precio:= ::oED_CostoItem:Value
   ::oSQLDetalle:precio_iva:= ::oED_PrecioIVA:Value
   ::oSQLDetalle:precio_descto:= ::oED_PrecioDescto:Value
   ::oSQLDetalle:subtotal:= ::oED_CostoItem:Value * ::oED_CantidadItem:Value
   ::oSQLDetalle:total:= ::oED_CostoItem:Value * ::oED_CantidadItem:Value
   IF ::oED_DesctoItem:Value>0
      ::oSQLDetalle:descto1:= ::oED_DesctoItem:Value
      ::oSQLDetalle:descuento:= ::oED_CostoItem:Value-::oED_PrecioDescto:Value
      ::oSQLDetalle:subtotal_descuentos:= ::oED_PrecioDescto:Value * ::oED_CantidadItem:Value
   ELSE
      ::oSQLDetalle:descto1:= 0
      ::oSQLDetalle:descuento:= 0
      ::oSQLDetalle:subtotal_descuentos:= 0
   ENDIF
   IF ::oCbxTipoIvaPartida:cText= "Sin IVA"
      ::oSQLDetalle:subtotal_coniva:= 0
      ::oSQLDetalle:iva_importe:= 0
   ELSEIF ::oCbxTipoIvaPartida:cText= "IVA Incluido"
      nIVA:= (::oED_CostoItem:Value*::oED_CantidadItem:Value)-(::oED_PrecioIVA:Value*::oED_CantidadItem:Value)
      ::oSQLDetalle:subtotal_coniva:= ::oED_PrecioIVA:Value * ::oED_CantidadItem:Value
      ::oSQLDetalle:iva_importe:= nIVA
      ::oSQLDetalle:iva_porciento:= ::oED_PorCienIVA:Value
   ELSE
   ENDIF
   ::oSQLDetalle:Update()
   ::oSQLDetalle:Refresh()

   ::CalculaTotal(.T.)

   Wait_Off()
   ::nCapturaItem:= ::nCapturaItem + 1
   ::lAddItem:= .T.
   ::oBtnDelItem:lEnabled  := .F.
   ::oBtnNotasItem:lEnabled:= .F.
   ::oBtnEditItem:lEnabled:=.F.
   ::oBtnCerrarCaptura:lEnabled:= .T.
   ::oBtnOkPedidos:lEnabled:= .T.
   ::oED_IdItem:Value  := Space(20)
   ::oED_CantidadItem:Value:= 1
   ::oED_CostoItem:value:= 0
   ::oED_DesctoItem:value:= 0
   ::oED_UnidadSat:Value:= ""
   ::oED_ClaveSAT:Value:= ""
   ::oED_Unidad:Value:= "No Aplica"
   ::oCbxTipoIvaPartida:cText:= "IVA Incluido"
   ::oCbxTipoIvaPartida:nIndex:= 1
   ::oED_NombreItem:Value:= Space(50)
   ::oED_PrecioDescto:Value:= 0.00
   ::oED_PrecioIVA:Value:= 0.00
   ::oED_ImportePartida:Value:= 0.00

   ::oED_IdItem:SetFocus()

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnCancelCapturaClick( oSender ) CLASS TFormPedidos
  LOCAL nSuma, nSubTotal, nDescuentos, nIva, nTotal, aItems, aDetalle, cQuery, nTotFlete, nIvaFlete
  LOCAL nFactorFlete, nFactorUtilidad, nCostoReal, nPrecioSugerido, nUtilidad

  Wait_On( "Actualizando datos en el servidor... por favor espere un momento" )
  IF ! ConnectSesionBD()
      Wait_Off()
      AvisoGrande( "LA CONEXION CON EL SERVIDOR SE PERDIO..(MySQL)", "SoftAdmin" )
      RETURN .F.
  ENDIF
  IF ::oSqlDetalle:lOnAppend()
     ::oSqlDetalle:Cancel()
  ENDIF
  IF ::oSqlDetalle:lOnEdit()
     ::oSqlDetalle:Cancel()
  ENDIF
  ::oNE_Sumatoria:Value:= 0
  ::oNE_PorCienDescto:Value:= 0
  ::oNE_ImporteDescuento:Value  := 0
  ::oNE_SubDescuento:Value:= 0
  ::oNE_ImporteIVA:Value  := 0
  ::oNE_TotalGeneral:Value:= 0

  ::CalculaTotal(.T.)

  ::lAddChg:= .F.
  ::lAddItem:= .F.
  ::oBV_Items:lEnabled:= .F.
  ::oBrwDetalle:SetFocus()

  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPedidosChange( oSender, lBookMarkChanged ) CLASS TFormPedidos
  // En captura (pedido o articulo nuevo/en edicion) no se recarga el detalle;
  // ver TimerPedidosTimer.
  IF ::PedidoEnCaptura()
     RETURN Nil
  ENDIF
  ::oTimerPedidos:Enable()
RETURN Nil

//------------------------------------------------------------------------------
// .T. con el pedido o un articulo pendiente de grabar (AddNew/Edit).
METHOD PedidoEnCaptura() CLASS TFormPedidos
RETURN ::oSQLPedidos:lOnAppend() .OR. ::oSQLPedidos:lOnEdit() .OR. ;
       ( ::oSQLDetalle:lOpen .AND. ( ::oSQLDetalle:lOnAppend() .OR. ::oSQLDetalle:lOnEdit() ) )

//------------------------------------------------------------------------------
METHOD BrwPedidosDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormPedidos

   ::oToolBar1:lEnabled:= .F.
   IF ::oSQLPedidos:lOnEdit()
      ::oSQLPedidos:Cancel()
   ENDIF
   ::EditarPedido()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwPedidosClick( oSender, nKeys, nCol, nRow ) CLASS TFormPedidos
   IF ::oSQLPedidos:lOnEdit() .OR. ::oSQLPedidos:lOnAppend()
      ::oSQLPedidos:Cancel()
   ENDIF
   IF ::oSQLDetalle:lOnEdit() .OR. ::oSQLDetalle:lOnAppend()
      ::oSQLDetalle:Cancel()
   ENDIF
   ::oBtnCerrarCaptura:Click()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEjecutarClick( oSender ) CLASS TFormPedidos

   WITH OBJECT ::oSQLPedidos
        :oDataSource:= AppData:oMySQLMain
        :Close()
        :cSelect:= "SELECT master.*,catclien.* FROM pedidos_historico AS master "+ ;
                   "LEFT JOIN cat_clientes catclien ON master.id_cliente=catclien.id_cliente"+;
                   " WHERE master.id_empresa='"   + AppData:cIDCompany + "'" + ;
                   " AND master.fecha_pedido>='" + DToS(::oED_FechaUnoFiltro:Value) + "'" + ;
                   " AND master.fecha_pedido<='" + DToS(::oED_FechaDosFiltro:Value) + "'" + ;
                   " ORDER BY master.fecha_pedido,master.folio_pedido"
        :lOpen := .T.
        IF !:lOpen
           AvisoGrande( "ERROR: No es posible abrir el archivo de Pedidos" + hb_eol() + ;
              :cLastError, ;
              "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
   END WITH
   WITH OBJECT ::oSQLDetalle
        :oDataSource:= AppData:oMySQLMain
        :Close()
        :cSelect:= "SELECT * FROM pedidos_detalle WHERE 0 ORDER BY folio_pedido"
        :lOpen := .T.
        IF !:lOpen
           Wait_Off()
           AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Pedidos" + hb_eol() + ;
           :cLastError, "Error de conexion.." )
           ::Close()
           RETURN NIL
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerPedidosTimer( oSender ) CLASS TFormPedidos

  ::oTimerPedidos:Stop()
  // El timer cierra y reabre oSQLDetalle, que es el mismo de la captura: con un
  // pedido o articulo sin grabar se perdia (mismo caso que la NC B00048125 en
  // Facturas SIA, 24-dic-2026). Al mover la lista despues se vuelve a encender.
  IF ::PedidoEnCaptura()
     RETURN Nil
  ENDIF
  Application:lBusy :=.T.
      WITH OBJECT ::oSQLDetalle
          :oDataSource:= AppData:oMySQLMain
          :cSelect    := "SELECT * FROM pedidos_detalle " + ;
                         "WHERE id_empresa='"  + ::oSQLPedidos:id_empresa + "'" + ;
                         " AND folio_pedido='" + ::oSQLPedidos:folio_pedido + "'"
          :Close()
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                AvisoGrande( "ERROR: No es posible abrir archivo de Pedidos", "Error de conexion.." )
                RETURN .F.
             ENDIF
          ENDIF
      END WITH
      ::oNE_ClaveCliente:Value:= AllTrim(::oSQLPedidos:id_cliente)
      ::oNE_PrecioCliente:Value:= AllTrim(Str(Val(::oSQLPedidos:precio_cliente)))
      ::oSQLDetalle:Refresh()
      ::CalculaTotal(.F.)
  Application:lBusy:=.F.


RETURN Nil

//------------------------------------------------------------------------------
