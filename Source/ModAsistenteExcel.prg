/*
 * Proyecto: OreganoGourmet
 * Fichero: ModInicio.prg
 * Descripción:
 * Autor:
 * Fecha: 16/10/2012
 */

#include "Xailer.ch"

CLASS TFormImportarExcel FROM TForm

   COMPONENT oBevel1
   COMPONENT oBevel2
   COMPONENT oBevel3
   COMPONENT oBevel4
   COMPONENT oBevel5
   COMPONENT oBevel6
   COMPONENT oLabel1
   COMPONENT oLabel6
   COMPONENT oLabel2
   COMPONENT oLabel7
   COMPONENT oLabel8
   COMPONENT oLabel9
   COMPONENT oLabel10
   COMPONENT oLabel11
   COMPONENT oLabel12
   COMPONENT oLabel14
   COMPONENT oLabel15
   COMPONENT oLabel19
   COMPONENT oLabel20

   COMPONENT oBtnCancel
   COMPONENT oGroupBox1
   COMPONENT oPagePath
   COMPONENT oPagesInicio

   COMPONENT oFecha
   COMPONENT oNotas

   COMPONENT oLabel22
   COMPONENT oImage1
   COMPONENT oCbxTipoAjuste
   COMPONENT oCbxAlmacen
   COMPONENT oPath
   COMPONENT oBtnRun
   COMPONENT oCbxElabora
   COMPONENT oCbxAutoriza
   COMPONENT oCbxRecibe
   COMPONENT oLabel27
   COMPONENT oIDEmpresa
   COMPONENT oNombreEmpresa
   COMPONENT oFileOpenDlg
   COMPONENT oLabel23
   COMPONENT oLabel24
   COMPONENT oLabel25
   COMPONENT oLabel26
   COMPONENT oMaskEdit1
   COMPONENT oMaskEdit2
   COMPONENT oMaskEdit3
   COMPONENT oMaskEdit4
   COMPONENT oMaskEdit5
   COMPONENT oGroupBox2
   COMPONENT oRM_TipoDeIVA
   COMPONENT oGroupBox3
   COMPONENT oProgressBar
   COMPONENT oArrayBrowse

   DATA oSQLEmpresas, oSQLFacturas, oSQLDetalle, oNE_Cliente, oNE_RFC
   DATA nCaptura, nIVA_Empresa, oNE_PUCliente, lAddEdit

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnCancelClick( oSender )
   METHOD PathBtnClick( oSender, Value )
   METHOD BtnRunClick( oSender )

ENDCLASS

#include "ModAsistenteExcel.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormImportarExcel
  ::oFileOpenDlg:cInitialDir:= GetFolderMyDocuments(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelClick( oSender ) CLASS TFormImportarExcel

  ::Close()

RETURN .T.

//------------------------------------------------------------------------------
METHOD PathBtnClick( oSender, Value ) CLASS TFormImportarExcel

   IF ::oFileOpenDlg:Run()
      ::oPath:Value:= ::oFileOpenDlg:cFileName
   ENDIF
   IF !Empty( AllTrim(::oPath:Value) )
      ::oBtnRun:lEnabled := .T.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnRunClick( oSender ) CLASS TFormImportarExcel
  LOCAL cIDItems, cItem, cPrecio, cImporte, cCantidad, cDescrip, nPrecio, nImporte, nCantidad
  LOCAL nPrecioIVA, nImporteIVA, cTipoIVA, nIVA, nSubTotal, lPrimeraFila, aClientes, nFolioFactura
  LOCAL oExcel, oWorkBook, oSheet, nRows, nCols, nFilas, oPage, aFolios, aLastFolios, cSQLQuery
  LOCAL nLastFolio, nLen, cIvaRadio

  IF Empty( AllTrim(::oPath:Value) )
     oSender:lEnabled:= .F.
     ::oPath:SetFocus()
     RETURN .F.
  ENDIF
  cIvaRadio:= ::oRM_TipoDeIVA:aItems[::oRM_TipoDeIVA:nIndex]
  IF !PreguntaGrandeNo( "ESTA SELECCIONANDO: "+ cIvaRadio, "Tipo de IVA")
     ::oRM_TipoDeIVA:SetFocus()
     RETURN .F.
  ENDIF

  TRY
     oExcel := GetActiveObject( "Excel.Application" )
  CATCH
     TRY
        oExcel := CreateObject( "Excel.Application" )
     CATCH
        Alert( "ERROR! Excel not available. [" + Ole2TxtError()+ "]" )
        ::Close()
        RETURN .F.
     END
  END
  TRY
     oWorkBook:= oExcel:WorkBooks:Open( ::oPath:Value )
     oPage:= oWorkBook:WorkSheets( 1 )
  CATCH
     Alert( "ERROR! Excel worksheet not available. [" + Ole2TxtError()+ "]" )
     oExcel := NIL
     ::Close()
     RETURN .F.
  END
  nRows := oPage:UsedRange:Rows:Count()
  WITH OBJECT ::oProgressBar
      :nMin   := 0
      :nValue := 0
      :nStep  := 1
      :nMax := nRows
  END WITH

  nRows := oPage:UsedRange:Rows:Count()
  IF nRows = 0
     oWorkBook:Close()
     oSheet    := NIL
     oWorkBook := NIL
     oExcel    := NIL
     AvisoGrande( "NO HAY REGLONES EN LA HOJA DE EXCEL" )
     ::Close()
  ENDIF
  IF ::oSQLFacturas:lOnAppend()
     IF !Empty( AllTrim(::oNE_Cliente) )
        cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente,domicilio,no_interior,"+ ;          // 5
                    "no_exterior,colonia,cod_postal,localidad,municipio,estado," + ;              // 11
                    "precio FROM cat_clientes " + ;
                    "WHERE nif='" + ::oNE_RFC + "' AND "   + ;
                    "id_cliente='"+ AllTrim(::oNE_Cliente) + "'"
     ELSE
        cSQLQuery:= "SELECT id_cliente,nif,nombre_cliente,domicilio,no_interior,"+ ;          // 5
                    "no_exterior,colonia,cod_postal,localidad,municipio,estado," + ;              // 11
                    "precio FROM cat_clientes WHERE nif='" + ::oNE_RFC + "'"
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
      ::oSQLEmpresas:refresh()

      nFolioFactura:= ::oSQLEmpresas:FOL_FACTURAS + 1
      nLastFolio:= 0
      cSQLQuery:= "SELECT id_empresa,folio_factura FROM facturas_historico "+;
                  "ORDER BY id_empresa,folio_factura"
      aLastFolios:= AppData:oMySQLMain:QueryArray( cSQLQuery )
      nLen:= Len( aLastFolios)
      IF nLen > 0
         FOR EACH aFolios IN aLastFolios
             IF aFolios[1]==AppData:cIDCompany
                aFolios[2]:= Val(aFolios[2])
             ENDIF
         NEXT
         aLastFolios:= ASORT( aLastFolios,, , { | a1,a2 | a1[2] < a2[2] } )
         FOR EACH aFolios IN aLastFolios
             IF aFolios[1] == AppData:cIDCompany
                nLastFolio:= aFolios[2]
             ENDIF
         NEXT
         IF nLastFolio > nFolioFactura
            nFolioFactura:= nLastFolio
         ENDIF
     ENDIF
     ::oSQLEmpresas:Edit()
     ::oSQLEmpresas:FOL_FACTURAS:= nFolioFactura
     ::oSQLEmpresas:Update()
     ::oSQLFacturas:ID_CLIENTE := ::oNE_Cliente
     ::oSQLFacturas:RFC_CLIENTE:= ::oNE_RFC
     ::oSQLFacturas:FOLIO_FACTURA:= StrZero(nFolioFactura,8)
     IF Len(aClientes) > 0
         ::oSQLFacturas:nom_cliente:= aClientes[1, 3]
         ::oSQLFacturas:dom_cliente:= aClientes[1, 4]
         ::oSQLFacturas:num_int_cliente:= aClientes[1, 5]
         ::oSQLFacturas:num_ext_cliente:= aClientes[1, 6]
         ::oSQLFacturas:col_cliente:= aClientes[1, 7]
         ::oSQLFacturas:codpos_cliente:= aClientes[1, 8]
         ::oSQLFacturas:loc_cliente:= aClientes[1, 9]
         ::oSQLFacturas:mun_cliente:= aClientes[1,10]
         ::oSQLFacturas:edo_cliente:= aClientes[1,11]
      ENDIF
     ::oSQLFacturas:Update()

     WITH OBJECT ::oSQLDetalle
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= "SELECT detalle.*,items.nombre_item "+;
                      "FROM facturas_detalle AS detalle " + ;
                      "LEFT JOIN cat_productos_sat AS items ON detalle.id_item = items.id_item " + ;
                      "WHERE detalle.id_empresa='"  + ::oSQLFacturas:id_empresa + "' " + ;
                      "AND detalle.folio_factura='" + ::oSQLFacturas:folio_factura + "' ORDER BY id_empresa,folio_factura"
           IF :lOpen
              :Close()
           ENDIF
           IF !:lOpen
              :lOpen:= .T.
              IF !:lOpen
                 Wait_Off()
                 AvisoGrande( "ERROR: No es posible abrir el archivo de Detalle de Facturas"+ HB_EOL() + ;
                          :cLastError, "Error de conexion.." )
                 RETURN NIL
              ENDIF
           ENDIF
     END WITH
  ENDIF
  lPrimeraFila:= .T.
  nRows:= nRows+2
  FOR nFilas:= 5 TO nRows
      ::oProgressBar:nValue += 1
      IF lPrimeraFila
         cItem:= oPage:Cells( nFilas, 2 ):Value
         cDescrip:= oPage:Cells( nFilas, 4 ):Value
         cCantidad:= oPage:Cells( nFilas, 5 ):Value
         cPrecio:= oPage:Cells( nFilas, 6 ):Value
         cImporte:= oPage:Cells( nFilas, 7 ):Value
         IF ValType( cPrecio ) == "C"
            IF Empty( cPrecio )
               nPrecio:= 0
            ELSE
               nPrecio:= Val( cPrecio )
            ENDIF
         ELSEIF ValType( cPrecio ) == "N"
            nPrecio:= cPrecio
         ENDIF
         IF ValType( cCantidad ) == "C"
            IF Empty( cCantidad )
               nCantidad:= 0
            ELSE
               nCantidad:= Val( cCantidad )
            ENDIF
         ELSEIF ValType( cCantidad ) == "N"
               nCantidad:= cCantidad
         ENDIF
         IF ValType( cImporte ) == "C"
            IF Empty( cImporte )
               nImporte:= 0
            ELSE
               nImporte:= Val( cImporte )
            ENDIF
         ELSEIF ValType( cImporte ) == "N"
            nImporte:= cImporte
         ENDIF
         IF ::oRM_TipoDeIVA:nIndex == 1 // IVA INCLUIDO
            nPrecioIVA:= nPrecio / 1.16
            nIVA:= nPrecio - nPrecioIVA
            cTipoIVA:= "IVA Incluido"

         ELSEIF ::oRM_TipoDeIVA:nIndex == 2 // PRECIO MAS IVA
            nIVA:=  nPrecio * 0.16
            nPrecioIVA:= nPrecio+nIVA
            cTipoIVA:= "Mas IVA"

         ELSEIF ::oRM_TipoDeIVA:nIndex == 3 // PRECIO SIN IVA
            nPrecioIVA:= nPrecio
            cTipoIVA:= "Sin IVA"
            nIVA:= 0

         ELSE // PRECIO IVA INCLUIDO
            nPrecioIVA:= nPrecio / 1.16
            nIVA:= nPrecio - nPrecioIVA
            cTipoIVA:= "IVA Incluido"

         ENDIF
      ELSE
         cDescrip+= " " + AllTrim( oPage:Cells( nFilas, 4 ):Value )
         ::oSQLDetalle:AddNew()
         ::oSQLDetalle:id_empresa:= ::oSQLFacturas:id_empresa
         ::oSQLDetalle:folio_factura:= ::oSQLFacturas:folio_factura
         ::oSQLDetalle:fecha_factura:= ::oSQLFacturas:fecha_factura
         ::oSQLDetalle:id_item:= cItem
         ::oSQLDetalle:nom_item:= cDescrip
         ::oSQLDetalle:unidad:= "NO APLICA"
         ::oSQLDetalle:tipo_iva:= cTipoIVA
         ::oSQLDetalle:cantidad:= nCantidad
         ::oSQLDetalle:precio:= nPrecio
         ::oSQLDetalle:precio_iva:= nPrecioIVA
         ::oSQLDetalle:precio_descto:= 0
         ::oSQLDetalle:descto1:= 0
         ::oSQLDetalle:descuento:= 0
         ::oSQLDetalle:subtotal:= nPrecio * nCantidad
         ::oSQLDetalle:subtotal_coniva:= nPrecioIVA * nCantidad
         ::oSQLDetalle:iva_importe:= nIVA * nCantidad
         ::oSQLDetalle:total:= nPrecioIVA * nCantidad
         ::oSQLDetalle:Update()
         cItem:= oPage:Cells( nFilas, 2 ):Value
         cDescrip:= oPage:Cells( nFilas, 4 ):Value
         cCantidad:= oPage:Cells( nFilas, 5 ):Value
         cPrecio:= oPage:Cells( nFilas, 6 ):Value
         cImporte:= oPage:Cells( nFilas, 7 ):Value
      ENDIF
      IF cItem=NIL .AND. cDescrip=NIL .AND. cCantidad=NIL
         EXIT
      ENDIF
      lPrimeraFila:= !lPrimeraFila
      ProcessMessages()
  NEXT nFilas

  oWorkBook:Close()
  oSheet    := NIL
  oWorkBook := NIL
  oExcel    := NIL

  ::Close()

RETURN Nil

//------------------------------------------------------------------------------
