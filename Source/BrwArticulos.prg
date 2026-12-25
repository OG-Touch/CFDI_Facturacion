/*
 * Proyecto: FacturaCFDI
 * Fichero: BrwClientes.prg
 * Descripción:
 * Autor:
 * Fecha: 28/11/2013
 */

#include "Xailer.ch"

CLASS TFormItems FROM TForm

   DATA lBorrar

   COMPONENT oBTool
   COMPONENT oTabsFolder
   COMPONENT oTabsFolderPage1
   COMPONENT oBrwItems
   COMPONENT oSQLItems
   COMPONENT oBrwClientesColumn1
   COMPONENT oBrwClientesColumn2
   COMPONENT oBrwItemsColumn3
   COMPONENT oBrwItemsColumn4
   COMPONENT oBrwItemsColumn9
   COMPONENT oSplitter1
   COMPONENT oBevel1
   COMPONENT oBVDelete
   COMPONENT oBtnOkDel
   COMPONENT oBtnCancelDel
   COMPONENT oLabel19
   COMPONENT oLabel65
   COMPONENT oTimerBlink
   COMPONENT oBevel2
   COMPONENT oGroupBox1
   COMPONENT oBV_Bottom
   COMPONENT oBVRecords
   COMPONENT oBtnTop
   COMPONENT oBtnPrevius
   COMPONENT oBtnNext
   COMPONENT oBtnBottom
   COMPONENT oBVMenu
   COMPONENT oBtnSave
   COMPONENT oBtnCancel
   COMPONENT oBevel3
   COMPONENT oLabel69
   COMPONENT oLabel1
   COMPONENT oLabel3
   COMPONENT oLabel67
   COMPONENT oLabel68
   COMPONENT oLabel45
   COMPONENT oLabel70
   COMPONENT oBevel4
   COMPONENT oNomItem
   COMPONENT oBevel5
   COMPONENT oCbxTipoProducto
   COMPONENT oBevel6
   COMPONENT oCveItem
   COMPONENT oBtnClaveManual
   COMPONENT oBevel7
   COMPONENT oED_Unidad
   COMPONENT oBevel8
   COMPONENT oED_ClaveSAT
   COMPONENT oNE_NombreSAT
   COMPONENT oBevel9
   COMPONENT oED_UnidadSAT
   COMPONENT oNE_NombreUnidad
   COMPONENT oBevel10
   COMPONENT oED_ClaveLiverpool
   COMPONENT oGroupBox3
   COMPONENT oBevel11
   COMPONENT oLabel39
   COMPONENT oDBMaskEdit1
   COMPONENT oLabel40
   COMPONENT oDBMaskEdit2
   COMPONENT oLabel41
   COMPONENT oDBMaskEdit3
   COMPONENT oLabel66
   COMPONENT oLabel71
   COMPONENT oBrwItemsColumn1
   COMPONENT oBevel12
   COMPONENT oLabel42
   COMPONENT oDBMaskEdit4
   COMPONENT oLabel60
   COMPONENT oDBMaskEdit7
   COMPONENT oLabel72
   COMPONENT oDescripItem
   COMPONENT oBV_Menu
   COMPONENT oBtnReturn
   COMPONENT oBtnAddItems
   COMPONENT oBtnEditItems
   COMPONENT oBtnDelItems
   COMPONENT oBtnFindItems
   COMPONENT oBtnTodos
   COMPONENT oTabsFolderPage2
   COMPONENT oBevel13
   COMPONENT oLabel73
   COMPONENT oDbEditMod1
   COMPONENT oChkConceptoNC

   DATA lCargandoNC INIT .F.

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BrwItemsDblClick( oSender, nKeys, nCol, nRow )
   METHOD FolderChange( oSender, nIndex, nFromTab )
   METHOD EditarItems( oSender )

   METHOD BrwItemsSeek( oSender, cSeek )
   METHOD BrwItemsColumn9GetData( oSender, @Value, @nImage )
   METHOD FormClose( oSender, @lClose )

   METHOD BtnOkDelClick( oSender )
   METHOD BtnCancelDelClick( oSender )
   METHOD TimerBlinkTimer( oSender )
   METHOD BrwItemsClick( oSender, nKeys, nCol, nRow )
   METHOD BrwItemsChange( oSender, lBookMarkChanged )
   METHOD BtnTopClick( oSender )
   METHOD BtnPreviusClick( oSender )
   METHOD BtnNextClick( oSender )
   METHOD BtnBottomClick( oSender )
   METHOD BtnSaveClick( oSender )
   METHOD BtnCancelClick( oSender )
   METHOD nLastItems()
   METHOD CbxTipoProductoChange( oSender, nIndex, nOldIndex )
   METHOD CbxTipoProductoExit( oSender, oNextCtl )
   METHOD CveItemExit( oSender, oNextCtl )
   METHOD BtnBmpAutorClick( oSender )
   METHOD ED_ClaveSATBtnClick( oSender, Value )
   METHOD ED_ClaveSATExit( oSender, oNextCtl )
   METHOD ED_UnidadSATBtnClick( oSender, Value )
   METHOD ED_UnidadSATExit( oSender, oNextCtl )
   METHOD BtnReturnClick( oSender )
   METHOD BtnTodosClick( oSender )
   METHOD BtnAddItemsClick( oSender )
   METHOD BtnEditItemsClick( oSender )
   METHOD BtnDelItemsClick( oSender )
   METHOD BtnFindItemsClick( oSender )
   METHOD ChkConceptoNCChange( oSender )
   METHOD MostrarConceptoNC()

ENDCLASS

#include "BrwArticulos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormItems
  LOCAL cSQLQuery,cTipoSoftware

  ::oBVDelete:Hide()

  DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )
  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
              "id_empresa='" + AppData:cIDCompany + "'"
  cTipoSoftware:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  WITH OBJECT ::oSQLItems
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM cat_articulos"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          AvisoGrande( "ERROR: NO ES POSIBLE ABRIR ARCHIVO DE ARTICULOS", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END
  ::lBorrar:= .F.
  Wait_Off()
  ::oBVMenu:lEnabled:= .F.
  ::oGroupBox1:lEnabled:= .F.
  ::oGroupBox3:lEnabled:= .F.

  ::oCveItem:value:= "<Automatico>"
  ::oCveItem:lEnabled:= .F.
  ::oCveItem:cargo:= .F.

  ::oBrwItems:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwItemsDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormItems
  ::EditarItems()
RETURN Nil

//------------------------------------------------------------------------------
METHOD EditarItems( oSender ) CLASS TFormItems

  IF ::oBrwItems:nLen > 0
     ::oBVMenu:lEnabled:= .T.
     ::oGroupBox1:lEnabled:= .T.
     ::oGroupBox3:lEnabled:= .T.
     ::oSQLItems:Edit()
     ::oCveItem:Value:= ::oSQLItems:id_item
     ::oCveItem:lEnabled:= .T.
     ::oCveItem:lReadOnly:= .T.
     ::oNomItem:SetFocus(.T.)
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FolderChange( oSender, nIndex, nFromTab ) CLASS TFormItems

  IF ::oSQLItems:lOnAppend() .OR. ::oSQLItems:lOnEdit()
     ::oSQLItems:Cancel()
  ENDIF
  IF nIndex == 1
     IF ::lBorrar
        ::oBVDelete:lEnabled:= .F.
        ::oBVDelete:Hide()
        ::oBVRecords:Show()
        ::oBVMenu:Show()
        ::lBorrar:= .F.
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwItemsSeek( oSender, cSeek ) CLASS TFormItems
RETURN IF( ::oCbxBuscar:nIndex == 1, ;
           oSender:oDataSet:Locate( "id_item LIKE '%" + cSeek + "%'"  ), ;
           oSender:oDataSet:Locate( "nombre_item LIKE '%" + cSeek + "%'"  ) )

//------------------------------------------------------------------------------
METHOD BrwItemsColumn9GetData( oSender, Value, nImage ) CLASS TFormItems

   IF Value
      Value:= "SI"
   ELSE
      Value:= ""
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
STATIC FUNCTION ReadXls()
  LOCAL oExcel, oPage, nRows, nCols, nFilas, nColumnas, oWorkBook, nPos
  LOCAL cItem, cDescrip, cLinea, cMarca, cDepto, cPrecio, cCmdQuery, cExiste


   TRY
      oExcel := GetActiveObject( "Excel.Application" )
   CATCH
      TRY
         oExcel := CreateObject( "Excel.Application" )
      CATCH
         Alert( "ERROR! Excel not available. [" + Ole2TxtError()+ "]" )
         RETURN .F.
      END
   END

   TRY
      oWorkBook := oExcel:WorkBooks:Open( Application:CurrentDir() + "EXCEL\inventario.xlsx" )
      oPage     := oWorkBook:WorkSheets( 1 )
   CATCH
      Alert( "ERROR! Excel worksheet not available. [" + Ole2TxtError()+ "]" )
      oExcel := NIL
      RETURN .F.
   END

  Wait_On( "Importando datos de excel")

  nRows := oPage:UsedRange:Rows:Count()
  FOR nFilas:= 3 TO nRows
      cItem   := oPage:Cells( nFilas, 1 ):Value
      cDescrip:= oPage:Cells( nFilas, 2 ):Value
      cPrecio := oPage:Cells( nFilas, 5 ):Value

      IF cPrecio == NIL
         cPrecio:= 0
      ENDIF
      IF cDescrip == NIL
         cDescrip:= ""
      ENDIF
      IF cItem == NIL
         cItem:= ""
         LOOP
      ENDIF
      IF ValType( cPrecio ) == "C"
         IF Empty( cPrecio )
            cPrecio:= 0
         ELSE
            cPrecio:= Val( cPrecio )
         ENDIF
      ENDIF
      IF ValType( cItem ) == "N"
         cItem:= AllTrim(Str( cItem ))
      ENDIF
      nPos:= At( ".", cItem )
      IF  nPos > 0
         cItem:= SubStr( cItem, 1, nPos-1 )
      ENDIF
      IF !EMPTY( ALLTRIM(cItem ) )
         cCmdQuery:= "INSERT INTO articulos " + ;
                                        "(id_item," + ;
                                         "nombre_item,"  + ;
                                         "unidad," + ;
                                         "precio1," + ;
                                         "id_depto," + ;
                                         "id_linea," + ;
                                         "id_marca )"

         cCmdQuery+= " VALUES('" + cItem    + "','" + ;
                                   cDescrip + "','" + ;
                                   "PIEZA"  + "','" + ;
                                   alltrim(str(cPrecio)) + "', '', '', '' )"

         AppData:oMySQLMain:Execute( cCmdQuery )
      ENDIF
  NEXT nFilas
  oWorkBook := NIL
  oPage     := NIL

  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormItems
 ::oParent:oTabsMenu:lEnabled:= .T.
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkDelClick( oSender ) CLASS TFormItems

  ::oTimerBlink:Stop()
  ::oSQLItems:Delete()
  ::lBorrar:= .F.
  ::oBVRecords:Show()
  ::oBVMenu:Show()
  ::oBVDelete:Hide()
  ::oBrwItems:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelDelClick( oSender ) CLASS TFormItems

  ::oTimerBlink:Stop()
  ::lBorrar:= .F.
  ::oBVDelete:Hide()
  ::oBVRecords:Show()
  ::oBVMenu:Show()
  ::oBrwItems:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerBlinkTimer( oSender ) CLASS TFormItems
   STATIC lBorrar

   IF lBorrar==NIL
      lBorrar:= .T.
   ENDIF
   IF lBorrar
      ::oLabel65:nClrText:= 0x40D9FF
   ELSE
      ::oLabel65:nClrText:= 0xC10000
   ENDIF
   lBorrar:= !lBorrar

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwItemsClick( oSender, nKeys, nCol, nRow ) CLASS TFormItems
   IF ::oSQLItems:lOnAppend() .OR. ::oSQLItems:lOnEdit()
      ::oSQLItems:Cancel()
      ::oGroupBox1:lEnabled:= .F.
      ::oGroupBox3:lEnabled:= .F.
      ::oBVMenu:lEnabled:= .F.
      ::oBTool:lEnabled:= .T.
      ::oBrwItems:SetFocus()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwItemsChange( oSender, lBookMarkChanged ) CLASS TFormItems
  LOCAL cSQLQuery

  ::MostrarConceptoNC()

  IF ::oSQLItems:clave_sat!=NIL
     cSQLQuery:= "SELECT nombre_producto FROM cat_productos_sat WHERE "+;
                 "id_producto='"+::oSQLItems:clave_sat+"'"
     ::oNE_NombreSAT:Value:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  ELSE
     ::oNE_NombreSAT:Value:= ""
  ENDIF
  IF ::oSQLItems:unidad_sat!=NIL
     cSQLQuery:= "SELECT nombre_unidad FROM cat_unidades_sat WHERE "+;
                 "id_unidad='"+::oSQLItems:unidad_sat+"'"
     ::oNE_NombreUnidad:Value:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  ELSE
     ::oNE_NombreUnidad:Value:= ""
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnTopClick( oSender ) CLASS TFormItems
   ::oSQLItems:GoTop()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnPreviusClick( oSender ) CLASS TFormItems
   ::oSQLItems:Skip(-1)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNextClick( oSender ) CLASS TFormItems
  ::oSQLItems:Skip()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBottomClick( oSender ) CLASS TFormItems
  ::oSQLItems:GoBottom()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveClick( oSender ) CLASS TFormItems
  LOCAL oSQLItems,cSQLQuery

  IF Empty(::oED_ClaveSAT:Value)
     AvisoGrande( "LA <CLAVE> DEL SAT, ES OBLIGATORIO!")
     ::oED_ClaveSAT:SetFocus(.T.)
     RETURN .F.
  ENDIF
  IF Empty(::oED_UnidadSAT:Value)
     AvisoGrande( "LA <UNIDAD> DEL SAT, ES OBLIGATORIO!")
     ::oED_UnidadSAT:SetFocus(.T.)
     RETURN .F.
  ENDIF
  IF Empty(::oNomItem:Value)
     AvisoGrande( "EL NOMBRE O DESCRIPCION, ES OBLIGATORIO!")
     ::oNomItem:SetFocus(.T.)
     RETURN .F.
  ENDIF
  cSQLQuery:= "SELECT * FROM cat_productos_sat WHERE id_producto='" + ::oED_ClaveSAT:Value + "'"
  oSQLItems:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLItems:nCursorLocation:= adUseClient
  oSQLItems:nCursorType:= adOpenDynamic
  oSQLItems:nLockType:= adLockOptimistic
  oSQLItems:Open()
  IF ( oSQLItems == NIL ) .OR. ( oSQLItems:RecCount() = 0 )
     AvisoGrande("Producto o Servicio: " + AllTrim(::oED_ClaveSAT:Value) + " NO existe en la tabla del SAT. Por favor verifique")
     ::oED_ClaveSAT:SetFocus(.T.)
     RETURN .F.
  ENDIF
  IF ::oSQLItems:FieldExist( "concepto_nc" )
     ::oSQLItems:concepto_nc:= IIF( ::oChkConceptoNC:lChecked, "S", "N" )
  ENDIF
  IF ::oSQLItems:lOnAppend()
     ::oSQLItems:id_item:= ::oCveItem:Value
     ::oSQLItems:Update()
  ENDIF
  IF ::oSQLItems:lOnEdit()
     ::oSQLItems:Update()
  ENDIF
  ::oSQLItems:UpDate()
  ::oBVMenu:lEnabled:= .F.
  ::oGroupBox1:lEnabled:= .F.
  ::oGroupBox3:lEnabled:= .F.
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelClick( oSender ) CLASS TFormItems

  ::oGroupBox1:lEnabled:= .F.
  ::oGroupBox3:lEnabled:= .F.
  ::oBVMenu:lEnabled:= .F.
  IF ::oSQLItems:lOnAppend()
     ::oSQLItems:Cancel()
  ELSE
     IF ::oSQLItems:lOnEdit()
        ::oSQLItems:Cancel()
     ENDIF
  ENDIF
  ::MostrarConceptoNC()

RETURN Nil

//------------------------------------------------------------------------------
METHOD nLastItems( oSender ) CLASS TFormItems
  LOCAL cSQLQuery, cClave, nRecNo, oRecNo

  nRecNo:= 0
  DO WHILE .T.
     nRecNo:= nRecNo+1
     IF ::oCbxTipoProducto:cText=="Producto"
        cClave:= "PR" + StrZero( nRecNo, 5 )
     ELSEIF ::oCbxTipoProducto:cText=="Servicio"
        cClave:= "SV" + StrZero( nRecNo, 5 )
     ELSEIF ::oCbxTipoProducto:cText=="Medicos y Hospitales"
        cClave:= "MH" + StrZero( nRecNo, 5 )
     ELSE
        cClave:= StrZero( nRecNo, 5 )
     ENDIF
     cSQLQuery:= "SELECT id_item FROM cat_articulos WHERE "+;
                 "id_item='"+  cClave + "' ORDER BY id_item"
     oRecNo:= AppData:oMySQLMain:Query( cSQLQuery )
     oRecNo:Open()
     IF oRecNo:RecCount()=0
        EXIT
     ENDIF
  ENDDO
  IF nRecNo = 0
     IF ::oCbxTipoProducto:cText=="Producto"
        cClave:= "PR" + StrZero( nRecNo, 5 )
     ELSEIF ::oCbxTipoProducto:cText=="Servicio"
        cClave:= "SV" + StrZero( nRecNo, 5 )
     ELSEIF ::oCbxTipoProducto:cText=="Medicos y Hospitales"
        cClave:= "MH" + StrZero( nRecNo, 5 )
     ELSE
        cClave:= StrZero( nRecNo, 5 )
     ENDIF
  ENDIF
  RETURN cClave

//------------------------------------------------------------------------------
METHOD CbxTipoProductoChange( oSender, nIndex, nOldIndex ) CLASS TFormItems
  ::oCveItem:Value:= ::nLastItems()
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTipoProductoExit( oSender, oNextCtl ) CLASS TFormItems
  ::oCveItem:Value:= ::nLastItems()
  ::oChkConceptoNC:SetFocus(.T.)   // antes iba directo al nombre
RETURN Nil

//------------------------------------------------------------------------------
METHOD CveItemExit( oSender, oNextCtl ) CLASS TFormItems
  LOCAL cQuery

  IF ( oNextCtl == ::oNomItem  ) .OR. ;
     ( oNextCtl == ::oDBMaskEdit1 ) .OR. ;
     ( oNextCtl == ::oDBMaskEdit2 ) .OR. ;
     ( oNextCtl == ::oDBMaskEdit3 ) .OR. ;
     ( oNextCtl == ::oDBMaskEdit4 ) .OR. ;
     ( oNextCtl == ::oDBMaskEdit7 ) .OR. ;
     ( oNextCtl == ::oDBMaskEdit7 )
     cQuery:= "SELECT id_producto FROM cat_productos_sat WHERE "+;
              "id_producto='" + oSender:value + "'"
     cQuery:= AppData:oMySQLMain:QueryValue(cQuery)
     IF cQuery == oSender:value
        wapi_messagebox(,"CLAVE DEL ARTÍCULO YA EXISTE EN LA TABLA... POR FAVOR VERIFIQUE", "FACTURA CFDI")
        RETURN .F.
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBmpAutorClick( oSender ) CLASS TFormItems
  IF ::oCveItem:cargo
     ::oCveItem:value:= PADR("<Automatico>",12)
     ::oCveItem:lEnabled:= .F.
     ::oNomItem:SetFocus()
     ::oCveItem:cargo:= .F.
  ELSE
     ::oCveItem:lEnabled:= .T.
     ::oCveItem:value:= Space(25)
     ::oCveItem:SetFocus()
     ::oCveItem:cargo:= .T.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ClaveSATBtnClick( oSender, Value ) CLASS TFormItems
  WITH OBJECT TFormHlpArticulos():New(Self)
       :oFP_Items:lEnabled:= .F.
       :oFolderItems:nIndex:= 2
       :lDoctores:= .F.
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_item
          ::oNE_NombreSAT:Value:= :cNOM_Item
       ENDIF
  END WITH
  ::SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ClaveSATExit( oSender, oNextCtl ) CLASS TFormItems
  LOCAL cSQLQuery, aItem, oSQLItems

  IF oNextCtl == ::oNomItem .OR. ;
     oNextCtl == ::oED_Unidad .OR. ;
     oNextCtl == ::oED_UnidadSAT .OR. ;
     oNextCtl == ::oED_ClaveLiverpool .OR. ;
     oNextCtl == ::oDBMaskEdit1 .OR. ;
     oNextCtl == ::oDBMaskEdit2 .OR. ;
     oNextCtl == ::oDBMaskEdit3 .OR.;
     oNextCtl == ::oDBMaskEdit4 .OR.;
     oNextCtl == ::oDBMaskEdit7 .OR.;
     oNextCtl == ::oBtnCancel
     RETURN .T.
  ENDIF
  oSender:Value:= PadR( AllTrim(oSender:Value), 20 )
  cSQLQuery:= "SELECT * FROM cat_productos_sat WHERE id_producto='" + oSender:Value + "'"
  oSQLItems:= AppData:oMySQLMain:Query(cSQLQuery)
        oSQLItems:nCursorLocation:= adUseClient
        oSQLItems:nCursorType:= adOpenDynamic
        oSQLItems:nLockType:= adLockOptimistic
  oSQLItems:Open()
  IF ( oSQLItems == NIL ) .OR. ( oSQLItems:RecCount() = 0 )
     AvisoGrande("Producto o Servicio: " + AllTrim(oSender:Value) + " NO existe en la tabla del SAT. Por favor verifique")
     RETURN .F.
  ENDIF
  ::oNE_NombreSAT:Value:= oSQLItems:nombre_producto
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UnidadSATBtnClick( oSender, Value ) CLASS TFormItems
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
METHOD ED_UnidadSATExit( oSender, oNextCtl ) CLASS TFormItems
  LOCAL cSQLQuery,aUnidades

  IF oNextCtl == ::oNomItem .OR. ;
     oNextCtl == ::oED_Unidad .OR. ;
     oNextCtl == ::oED_UnidadSAT .OR. ;
     oNextCtl == ::oED_ClaveLiverpool .OR. ;
     oNextCtl == ::oDBMaskEdit1 .OR. ;
     oNextCtl == ::oDBMaskEdit2 .OR. ;
     oNextCtl == ::oDBMaskEdit3 .OR.;
     oNextCtl == ::oDBMaskEdit4 .OR.;
     oNextCtl == ::oDBMaskEdit7 .OR.;
     oNextCtl == ::oBtnCancel
     RETURN .T.
  ENDIF
  ::oNE_NombreUnidad:Value:= ""
  cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
              "id_unidad='"+oSender:value+ "'"
  aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
 IF ValType(aUnidades)="A"
    IF Len( aUnidades ) > 0
       ::oNE_NombreUnidad:Value:= aUnidades[1,1]
    ENDIF
 ENDIF
 IF Empty(AllTrim(::oNE_NombreUnidad:Value))
    AvisoGrande( "Es necesario seleccionar una <Unidad> del sat", "Atributos SAT")
 ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnReturnClick( oSender ) CLASS TFormItems

 ::Close()
 ::oParent:oTabsMenu:lEnabled:= .T.
 ::oParent:oTabsMenu:Show()


RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddItemsClick( oSender ) CLASS TFormItems

  ::oBVMenu:lEnabled:= .T.
  ::oGroupBox1:lEnabled:= .T.
  ::oGroupBox3:lEnabled:= .T.
  ::oSQLItems:AddNew()
  ::MostrarConceptoNC()
  ::oCbxTipoProducto:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditItemsClick( oSender ) CLASS TFormItems

  IF ::oBrwItems:nLen > 0
     ::oBVMenu:lEnabled:= .T.
     ::oGroupBox1:lEnabled:= .T.
     ::oGroupBox3:lEnabled:= .T.
     ::oSQLItems:Edit()
     ::oCveItem:Value:= ::oSQLItems:id_item
     ::oCveItem:lEnabled:= .T.
     ::oCveItem:lReadOnly:= .T.
     ::oNomItem:SetFocus()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelItemsClick( oSender ) CLASS TFormItems

  IF ::oBrwItems:nLen > 0
     ::oTimerBlink:Enable()
     ::lBorrar:= .T.
     ::oBVRecords:Hide()
     ::oBVMenu:Hide()
     ::oBVDelete:Show()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFindItemsClick( oSender ) CLASS TFormItems

  ::oBrwItems:lFilterBar:= !::oBrwItems:lFilterBar

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnTodosClick( oSender ) CLASS TFormItems

RETURN Nil

//------------------------------------------------------------------------------

//------------------------------------------------------------------------------
// Casilla "Es concepto de nota de crédito" (cat_articulos.concepto_nc = 'S').
//------------------------------------------------------------------------------
METHOD MostrarConceptoNC() CLASS TFormItems
  LOCAL xNC := NIL

  IF ::oSQLItems:FieldExist( "concepto_nc" )
     xNC := ::oSQLItems:concepto_nc
  ENDIF
  ::lCargandoNC := .T.
  ::oChkConceptoNC:lChecked := ( HB_ISCHAR( xNC ) .AND. Upper( AllTrim( xNC ) ) == "S" )
  ::lCargandoNC := .F.

RETURN Nil

//------------------------------------------------------------------------------
// Al marcarla sugiere clave SAT 84111506 y unidad ACT si estan vacias.
//------------------------------------------------------------------------------
METHOD ChkConceptoNCChange( oSender ) CLASS TFormItems

  IF ::lCargandoNC .OR. !( ::oSQLItems:lOnAppend() .OR. ::oSQLItems:lOnEdit() )
     RETURN Nil
  ENDIF
  IF !oSender:lChecked
     RETURN Nil
  ENDIF
  IF ::oED_ClaveSAT:Value == NIL .OR. Empty( AllTrim( hb_ValToStr( ::oED_ClaveSAT:Value ) ) )
     ::oED_ClaveSAT:Value := "84111506"
     ::oNE_NombreSAT:Value := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
        "SELECT nombre_producto FROM cat_productos_sat WHERE id_producto=?", "84111506" ) )
  ENDIF
  IF ::oED_UnidadSAT:Value == NIL .OR. Empty( AllTrim( hb_ValToStr( ::oED_UnidadSAT:Value ) ) )
     ::oED_UnidadSAT:Value := "ACT"
     ::oNE_NombreUnidad:Value := AppData:oMySQLMain:QueryValue( AppData:oMySQLMain:BuildSQLSt( ;
        "SELECT nombre_unidad FROM cat_unidades_sat WHERE id_unidad=?", "ACT" ) )
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
