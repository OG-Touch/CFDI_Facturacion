/*
 * Proyecto: SoftAdmin
 * Fichero: CatArticulos.prg
 * Descripción:
 * Autor:
 * Fecha: 04/03/2009
 */

#include "Xailer.ch"

CLASS TFormItems FROM TForm

   DATA lOnAppend INIT .F.
   DATA lClosed   INIT .f.
   DATA oSQLArticu, oSQLLineas, oSQLMarcas, oSQLSubLinea

   COMPONENT oFoldItems
   COMPONENT oFolderPage1
   COMPONENT oGroupBox1
   COMPONENT oLabel1
   COMPONENT oLabel3
   COMPONENT oLabel4
   COMPONENT oCveItem
   COMPONENT oDesItem
   COMPONENT oGroupBox7


   COMPONENT oNomItem
   COMPONENT oGroupBox8
   COMPONENT oLabel18
   COMPONENT oPrecio1
   COMPONENT oLabel23
   COMPONENT oLabel24
   COMPONENT oCantMin1
   COMPONENT oCantMax1
   COMPONENT oLabel25
   COMPONENT oDescto1
   COMPONENT oLabel26
   COMPONENT oPrecio2
   COMPONENT oCantMin4
   COMPONENT oCantMax2
   COMPONENT oDescto2
   COMPONENT oPrecio3
   COMPONENT oCantMin2
   COMPONENT oCantMax3
   COMPONENT oDescto3
   COMPONENT oPrecio4
   COMPONENT oCantMin3
   COMPONENT oCantMax4
   COMPONENT oDescto4
   COMPONENT oLabel27
   COMPONENT oLabel28
   COMPONENT oLabel29
   COMPONENT oLabel30
   COMPONENT oPrecio5
   COMPONENT oCantMin5
   COMPONENT oCantMax5
   COMPONENT oDescto5
   COMPONENT oBrwTallas
   COMPONENT oPanel1
   COMPONENT oBtnBmp1
   COMPONENT oBtnBmp2
   COMPONENT oBtnBmp3
   COMPONENT oDBBrowse2
   COMPONENT oNomProducto
   COMPONENT oFolderPage2
   COMPONENT oBevel1
   COMPONENT oBtnTop
   COMPONENT oBtnPrevius
   COMPONENT oBtnNext
   COMPONENT oBtnBottom
   COMPONENT oBtnSaveContinue
   COMPONENT oBtnSaveEnd
   COMPONENT oBtnCancel
   COMPONENT oGroupBox3
   COMPONENT oDBRadioTipo
   COMPONENT oLabel45
   COMPONENT oCbxUnidad
   COMPONENT oGroupBox2
   COMPONENT oLabel5
   COMPONENT oCveMarca
   COMPONENT oNomMarca
   COMPONENT oLabel17
   COMPONENT oCveDepto
   COMPONENT oNomDepto
   COMPONENT oLabel56
   COMPONENT oCveLinea
   COMPONENT oNomLinea
   COMPONENT oLabel6
   COMPONENT oModelo
   COMPONENT oLabel31
   COMPONENT oColor
   COMPONENT oGroupBox11
   COMPONENT oLabel39
   COMPONENT oDBMaskEdit1
   COMPONENT oLabel40
   COMPONENT oDBMaskEdit2
   COMPONENT oLabel41
   COMPONENT oDBMaskEdit3
   COMPONENT oLabel42
   COMPONENT oDBMaskEdit4
   COMPONENT oGroupBox12
   COMPONENT oDBMaskEdit5
   COMPONENT oLabel43
   COMPONENT oDBCheckBox1
   COMPONENT oLabel57

   DATA lChgImage

   METHOD CreateForm()
   METHOD FormInitialize( oSender )

   METHOD DisableCtrls()
   METHOD CveItemExit( oSender, oNextCtl )
   METHOD FoldItemsChange( oSender, nIndex, nFromTab )
   METHOD CreateDataSet( oSender )
   METHOD BtnTopClick( oSender )
   METHOD BtnPreviusClick( oSender )
   METHOD BtnNextClick( oSender )
   METHOD BtnBottomClick( oSender )
   METHOD BtnSaveContinueClick( oSender )
   METHOD BtnSaveEndClick( oSender )
   METHOD BtnCancelDblClick( oSender, nKeyFlags, nPosX, nPosY )
   METHOD FormShow( oSender )
   METHOD FormCreate( oSender )
   METHOD CveMarcaBtnClick( oSender, Value )
   METHOD CveMarcaExit( oSender, oNextCtl )
   METHOD CveDeptoBtnClick( oSender, Value )
   METHOD CveDeptoExit( oSender, oNextCtl )
   METHOD CveLineaBtnClick( oSender, Value )
   METHOD CveLineaExit( oSender, oNextCtl )
   METHOD ModeloExit( oSender, oNextCtl )
   METHOD FormClose( oSender, @lClose )

ENDCLASS

#include "AbcArticulos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormItems
  LOCAL aCtrls, aSubCtrl, aLineas, aMarcas, aModelos, aColores, aAromas
  LOCAL aCveLineas, aCveModelos, aCveMarcas, aCveColores, aCveAromas
  LOCAL aNomLineas, aNomModelos, aNomMarcas, aNomColores, aNomAromas, oWait

  WITH OBJECT ::oFolderPage1
       FOR EACH aCtrls IN :aControls
           FOR EACH aSubCtrl IN aCtrls:aControls
               IF aSubCtrl:IsKindOf( "TEdit" )
                  aSubCtrl:nClrPaneDisabled:= 0xE9F3F1
                  aSubCtrl:nClrTextDisabled:= 0x515151
               ENDIF
           NEXT
       NEXT
  END

  ::oFoldItems:SetIndex(1)
  ::oCveItem:cargo:= .F.
  ::lOnAppend:= .F.

  Application:oMainForm:oOLArchivos:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD DisableCtrls( oSender, lDisable ) CLASS TFormItems

  IF lDisable == NIL
     lDisable:= .F.
  ENDIF

  IF lDisable
     ::oCveItem:lEnabled    := .T.
     ::oCodeBar:lEnabled    := .T.
     ::oNomItem:lEnabled    := .T.
     ::oDesItem:lEnabled    := .T.
     ::oCveLinea:lEnabled   := .T.
     ::oCveMarca:lEnabled   := .T.
     ::oCveModelo:lEnabled  := .T.
     ::oCveColor:lEnabled   := .T.
     ::oCveAroma:lEnabled   := .T.
     ::oUniEntrada:lEnabled := .T.
     ::oUniEstandar:lEnabled:= .T.
     ::oUniSalida:lEnabled  := .T.
     ::oCostoPieza:lEnabled := .T.
     ::oCostoUnidad:lEnabled:= .T.
     ::oPUnitario:lEnabled  := .T.
     ::oMinimo:lEnabled     := .T.
     ::oMaximo:lEnabled     := .T.
     ::oInventariable:lEnabled:= .T.

     ::oPrecio1:lEnabled    := .T.
     ::oPrecio2:lEnabled    := .T.
     ::oPrecio3:lEnabled    := .T.
     ::oPrecio4:lEnabled    := .T.
     ::oPrecio5:lEnabled    := .T.

     ::oCantMin1:lEnabled:= .T.
     ::oCantMin2:lEnabled:= .T.
     ::oCantMin3:lEnabled:= .T.
     ::oCantMin4:lEnabled:= .T.
     ::oCantMin5:lEnabled:= .T.

     ::oCantMax1:lEnabled:= .T.
     ::oCantMax2:lEnabled:= .T.
     ::oCantMax3:lEnabled:= .T.
     ::oCantMax4:lEnabled:= .T.
     ::oCantMax5:lEnabled:= .T.

     ::oDescto1:lEnabled:= .T.
     ::oDescto2:lEnabled:= .T.
     ::oDescto3:lEnabled:= .T.
     ::oDescto4:lEnabled:= .T.
     ::oDescto5:lEnabled:= .T.

     ::oBtnAuto:lEnabled := .T.
     ::oBtnSaveEnd:lEnabled:= .T.
     ::oBtnCancel:lEnabled := .T.
     ::oBtnSaveContinue:lEnabled:= .T.
     ::oCveItem:cargo    := .T.
     ::oImgItems:lEnabled:= .T.
  ELSE
     ::oCveItem:lEnabled    := .F.
     ::oCodeBar:lEnabled    := .F.
     ::oNomItem:lEnabled    := .F.
     ::oDesItem:lEnabled    := .F.
     ::oCveLinea:lEnabled   := .F.
     ::oCveMarca:lEnabled   := .F.
     ::oCveModelo:lEnabled  := .F.
     ::oCveColor:lEnabled   := .F.
     ::oCveAroma:lEnabled   := .F.
     ::oUniEntrada:lEnabled := .F.
     ::oUniEstandar:lEnabled:= .F.
     ::oUniSalida:lEnabled  := .F.
     ::oCostoPieza:lEnabled := .F.
     ::oCostoUnidad:lEnabled:= .F.
     ::oPUnitario:lEnabled  := .F.
     ::oMinimo:lEnabled     := .F.
     ::oMaximo:lEnabled     := .F.
     ::oInventariable:lEnabled:= .F.

     ::oPrecio1:lEnabled    := .F.
     ::oPrecio2:lEnabled    := .F.
     ::oPrecio3:lEnabled    := .F.
     ::oPrecio4:lEnabled    := .F.
     ::oPrecio5:lEnabled    := .F.

     ::oCantMin1:lEnabled:= .F.
     ::oCantMin2:lEnabled:= .F.
     ::oCantMin3:lEnabled:= .F.
     ::oCantMin4:lEnabled:= .F.
     ::oCantMin5:lEnabled:= .F.

     ::oCantMax1:lEnabled:= .F.
     ::oCantMax2:lEnabled:= .F.
     ::oCantMax3:lEnabled:= .F.
     ::oCantMax4:lEnabled:= .F.
     ::oCantMax5:lEnabled:= .F.

     ::oDescto1:lEnabled:= .F.
     ::oDescto2:lEnabled:= .F.
     ::oDescto3:lEnabled:= .F.
     ::oDescto4:lEnabled:= .F.
     ::oDescto5:lEnabled:= .F.

     ::oBtnBmp1:lEnabled:= .F.
     ::oBtnBmp2:lEnabled:= .F.
     ::oBtnBmp3:lEnabled:= .F.

     ::oCveItem:cargo:= .F.
     ::oBtnAuto:lEnabled:= .F.
     ::oBtnSaveEnd:lEnabled := .F.
     ::oBtnCancel:lEnabled  := .F.
     ::oBtnSaveContinue:lEnabled:= .F.
     ::oImgItems:lEnabled:= .F.
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD CveItemExit( oSender, oNextCtl ) CLASS TFormItems
  LOCAL cQuery

  cQuery:= AppData:oSQLiteMain:QueryValue( "SELECT id_item FROM articulos WHERE id_item='" + oSender:value + "'" )

  IF cQuery == oSender:value
     MsgAlert("Clave del artículo ya existe en la tabla... por favor verifique")
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FoldItemsChange( oSender, nIndex, nFromTab ) CLASS TFormItems

IF nIndex == 3
ENDIF

RETURN Nil

//-----------------------------------------------------------------------------
METHOD CreateDataSet( oSender ) CLASS TFormItems

   oSender:oDataSet:= ::oSQLArticu

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnTopClick( oSender ) CLASS TFormItems

 ::oParent:oSqlItems:GoTop()
 ::Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnPreviusClick( oSender ) CLASS TFormItems

  ::oParent:oSqlItems:Skip(-1)
  ::Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNextClick( oSender ) CLASS TFormItems

  ::oParent:oSqlItems:Skip()
  ::Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBottomClick( oSender ) CLASS TFormItems

 ::oParent:oSqlItems:GoBottom()
 ::Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveContinueClick( oSender ) CLASS TFormItems
  LOCAL xQuery, cClaveItem, nUltimoNum

  IF EMPTY( ::oCveItem:value )
     MsgAlert( "La Clave del articulo no puede quedar vacío...", "Datos inconpletos..." )
     ::oCveItem:SetFocus()
     RETURN .F.
  ENDIF
  IF Empty( ::oNomItem:value )
     MsgAlert( "El Nombre del articulo no puede estar vacío...", "Datos inconpletos..." )
     ::oNomItem:SetFocus()
     RETURN .F.
  ENDIF

  /*
  IF Empty( ::oCveLinea:value )
     MsgAlert( "La clave de la Linea no puede quedar vacío", ;
               "Datos incompletos..." )
     ::oCveLinea:SetFocus()
     RETURN .F.
  ENDIF
  IF Empty( ::oCveMarca:value )
     MsgAlert( "La clave de la Marca no puede quedar vacío", ;
               "Datos incompletos..." )
     ::oCveLinea:SetFocus()
     RETURN .F.
  ENDIF
  IF Empty( ::oCveDepto:value )
     MsgAlert( "La clave del Departamento no puede quedar vacío", ;
               "Datos incompletos..." )
     ::oCveLinea:SetFocus()
     RETURN .F.
  ENDIF
  */

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveEndClick( oSender ) CLASS TFormItems

  IF EMPTY( ::oCveItem:value )
     MsgAlert( "La Clave del articulo no puede quedar vacío...", "Datos inconpletos..." )
     ::oCveItem:SetFocus()
     RETURN .F.
  ENDIF
  IF Empty( ::oNomItem:value )
     MsgAlert( "El Nombre del articulo no puede estar vacío...", "Datos inconpletos..." )
     ::oNomItem:SetFocus()
     RETURN .F.
  ENDIF
  IF Empty( ::oCbxUnidad:cText )
     MsgAlert( "El concepto de UNIDAD no puede estar vacío...", "Datos inconpletos..." )
     ::oCbxUnidad:SetFocus()
     RETURN .F.
  ENDIF
  /*
  IF Empty( ::oCveLinea:value )
     MsgAlert( "La clave de la Linea no puede quedar vacío", ;
               "Datos incompletos..." )
     ::oCveLinea:SetFocus()
     RETURN .F.
  ENDIF
  IF Empty( ::oCveMarca:value )
     MsgAlert( "La clave de la Marca no puede quedar vacío", ;
               "Datos incompletos..." )
     ::oCveLinea:SetFocus()
     RETURN .F.
  ENDIF
  IF Empty( ::oCveDepto:value )
     MsgAlert( "La clave del Departamento no puede quedar vacío", ;
               "Datos incompletos..." )
     ::oCveLinea:SetFocus()
     RETURN .F.
  ENDIF
  */

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelDblClick( oSender, nKeyFlags, nPosX, nPosY ) CLASS TFormItems
  ::Close()
RETURN Nil

//------------------------------------------------------------------------------

METHOD FormShow( oSender ) CLASS TFormItems
   ::lChgImage:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormCreate( oSender ) CLASS TFormItems

   WITH OBJECT Application:oMainForm:oTabItems
        ::oSQLArticu  := :oSQLItems
        ::oSQLMarcas  := :oSQLMarks
        ::oSQLLineas  := :oSQLLines
        ::oSQLSubLinea:= :oSQLDeptos
   END WITH

RETURN Nil

//------------------------------------------------------------------------------

METHOD CveMarcaBtnClick( oSender, Value ) CLASS TFormItems
  LOCAL  oCata

  oCata:= THelpTablas():New( Self )
  oCata:cText:= "CATALOGO DE MARCAS"
  oCata:cNomTabla:=  "MARCAS"

  WITH OBJECT oCata:oBrwTabla
       :nRowDividerStyle:= blDARKGRAY
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22

       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 80
            :oDataField := "id_marca"
            :Create()
       END

       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión de la marca"
            :nWidth     := 350
            :oDataField := "nombre_marca"
            :Create()
       END
       :oDataSet      := ::oSQLMarcas
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     oSender:Value:= ::oSqlMarcas:id_marca
     ::oNomMarca:Value:= ::oSqlMarcas:nombre_marca
  ELSE
     oCata:Close()
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------

METHOD CveMarcaExit( oSender, oNextCtl ) CLASS TFormItems
   ::oNomMarca:value:= AppData:oSQLiteMain:QueryValue( "SELECT nombre_marca FROM marcas WHERE id_marca='"+ oSender:value + "'" )
RETURN .T.

//------------------------------------------------------------------------------

METHOD CveDeptoBtnClick( oSender, Value ) CLASS TFormItems
  LOCAL  oCata

  oCata:= THelpTablas():New( Self )

  oCata:cText:= "CATALOGO DE DEPARTAMENTOS"
  oCata:cNomTabla:=  "DEPTOS"

  WITH OBJECT oCata:oBrwTabla
       :nRowDividerStyle:= blDARKGRAY
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22

       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 80
            :oDataField := "id_depto"
            :Create()
       END

       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión del departamento"
            :nWidth     := 350
            :oDataField := "nombre_depto"
            :Create()
        END
        :oDataSet      := ::oSQLSubLinea
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     oSender:Value:= ::oSQLSubLinea:id_depto
     ::oNomDepto:Value:= ::oSQLSubLinea:nombre_depto
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD CveDeptoExit( oSender, oNextCtl ) CLASS TFormItems

   ::oNomDepto:value:= AppData:oSQLiteMain:QueryValue( "SELECT nombre_depto FROM departamentos WHERE id_depto='"+ oSender:value + "'" )

RETURN .T.

//------------------------------------------------------------------------------
METHOD CveLineaBtnClick( oSender, Value ) CLASS TFormItems
  LOCAL  oCata

  oCata:= THelpTablas():New( Self )

  oCata:cText:= "CATALOGO DE LINEAS"
  oCata:cNomTabla:=  "LINEAS"

  WITH OBJECT oCata:oBrwTabla
       :nRowDividerStyle:= blDARKGRAY
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 80
            :oDataField := "id_linea"
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión de la linea"
            :nWidth     := 350
            :oDataField := "nombre_linea"
            :Create()
       END
       :oDataSet      := ::oSQLLineas
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     oSender:Value:= ::oSqlLineas:id_Linea
     ::oNomLinea:Value:= ::oSqlLineas:nombre_linea
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD CveLineaExit( oSender, oNextCtl ) CLASS TFormItems
   ::oNomLinea:value:= AppData:oSQLiteMain:QueryValue( "SELECT nombre_linea FROM lineas WHERE id_linea='"+ oSender:value + "'" )
RETURN .T.

//------------------------------------------------------------------------------

METHOD ModeloExit( oSender, oNextCtl ) CLASS TFormItems

  IF ::oCveItem:cargo
     ::oCveItem:value:= ::oCveMarca:value + ::oCveDepto:value + ::oCveLinea + ::oModelo
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormItems

  Application:oMainForm:oOLArchivos:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
