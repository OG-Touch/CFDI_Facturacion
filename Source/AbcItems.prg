/*
 * Proyecto: CFDI
 * Fichero: Form1.prg
 * Descripción:
 * Autor:
 * Fecha: 21/10/2014
 */

#include "Xailer.ch"

CLASS TFormAbcItems FROM TForm

   METHOD CreateForm()

   COMPONENT oBevel3
   COMPONENT oBtnSaveEnd
   COMPONENT oBtnCancel
   COMPONENT oBevel4
   COMPONENT oFolder1
   COMPONENT oFolderPage1
   COMPONENT oGroupBox1
   COMPONENT oED_Nombre
   COMPONENT oGroupBox3
   COMPONENT oBevel5
   COMPONENT oGroupBox4
   COMPONENT oNE_NombreSAT
   COMPONENT oBevel6
   COMPONENT oLabel1
   COMPONENT oLabel3
   COMPONENT oLabel63
   COMPONENT oBevel8
   COMPONENT oED_Clave
   COMPONENT oBevel9
   COMPONENT oED_Unidad
   COMPONENT oED_Descrip
   COMPONENT oLabel70
   COMPONENT oBevel10
   COMPONENT oLabel39
   COMPONENT oED_Precio1
   COMPONENT oLabel40
   COMPONENT oED_Precio2
   COMPONENT oLabel41
   COMPONENT oED_Precio3
   COMPONENT oLabel42
   COMPONENT oED_Precio4
   COMPONENT oLabel60
   COMPONENT oED_Precio5
   COMPONENT oBevel11
   COMPONENT oLabel62
   COMPONENT oLabel64
   COMPONENT oLabel61
   COMPONENT oBevel12
   COMPONENT oED_ClaveSAT
   COMPONENT oBevel13
   COMPONENT oED_UnidadSAT
   COMPONENT oNE_DescripUnidad

   METHOD CreateDS( oSender )
   METHOD FormInitialize( oSender )
   METHOD BtnSaveEndClick( oSender )
   METHOD ED_ClaveSATBtnClick( oSender, Value )
   METHOD ED_ClaveSATExit( oSender, oNextCtl )
   METHOD ED_UnidadSATExit( oSender, oNextCtl )
   METHOD ED_UnidadSATBtnClick( oSender, Value )

ENDCLASS

#include "AbcItems.xfm"

//------------------------------------------------------------------------------
METHOD CreateDS( oSender ) CLASS TFormAbcItems
   oSender:oDataSet:= ::oParent:oSQLItems
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormAbcItems

  ::oED_Precio1:Value:= 10.00
  ::oED_Precio2:Value:= 0.00
  ::oED_Precio3:Value:= 0.00
  ::oED_Precio4:Value:= 0.00
  ::oED_Precio5:Value:= 0.00

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveEndClick( oSender ) CLASS TFormAbcItems

   IF Empty(AllTrim(::oED_ClaveSAT:Value))
      AvisoGrande( "Es necesario poner una clave de sat", "Atributos SAT")
      ::oED_ClaveSAT:SetFocus()
      RETURN .F.
   ENDIF
   IF Empty(AllTrim(::oED_Clave:Value))
      ::oED_Clave:Value:= nLastItems("Producto")
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
STATIC FUNCTION nLastItems(cTipoProducto)
  LOCAL cSQLQuery, cClave, nRecNo, oRecNo

  nRecNo:= 0
  DO WHILE .T.
     ++nRecNo
     IF cTipoProducto=="Producto"
        cClave:= "PR" + StrZero( nRecNo, 5 )
     ELSE
        cClave:= "SV" + StrZero( nRecNo, 5 )
     ENDIF
     cSQLQuery:= "SELECT id_item FROM cat_articulos WHERE "+;
                 "id_item='"+  cClave + "' ORDER BY tipo_articulo,id_item"
     oRecNo:= AppData:oMySQLMain:Query( cSQLQuery )
     oRecNo:Open()
     IF oRecNo:RecCount()=0
        EXIT
     ENDIF
     oRecNo:= NIL
     nRecNo:= nRecNo + 1
  ENDDO
  IF nRecNo = 0
     IF cTipoProducto="Producto"
        cClave:= "PR" + StrZero( nRecNo, 5 )
     ELSE
        cClave:= "SV" + StrZero( nRecNo, 5 )
     ENDIF
  ENDIF
  RETURN cClave

//------------------------------------------------------------------------------

METHOD ED_ClaveSATBtnClick( oSender, Value ) CLASS TFormAbcItems
  WITH OBJECT TFormHlpArticulos():New(Self)
       :oFP_Items:lEnabled:= .F.
       :oFolderItems:nIndex:= 2
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_item
          ::oNE_NombreSAT:Value:= :cNOM_Item
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_ClaveSATExit( oSender, oNextCtl ) CLASS TFormAbcItems
  LOCAL cSQLQuery, aItem, oSQLItems

  IF oNextCtl==::oBtnCancel
     RETURN .F.
  ENDIF
  oSender:Value:= PadR( AllTrim(oSender:Value), 20 )
  cSQLQuery:= "SELECT * FROM cat_productos_sat WHERE id_producto='" + oSender:Value + "'"
  oSQLItems:= AppData:oMySQLMain:Query(cSQLQuery)
  oSQLItems:Open()

  IF ( oSQLItems == NIL ) .OR. ( oSQLItems:RecCount() = 0 )
     AvisoGrande("Producto o Servicio: " + AllTrim(oSender:Value) + " NO existe en la tabla del SAT. Por favor verifique")
     RETURN .F.
  ENDIF
  ::oNE_NombreSAT:Value:= oSQLItems:nombre_producto

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_UnidadSATExit( oSender, oNextCtl ) CLASS TFormAbcItems
  LOCAL cSQLQuery,aUnidades

  IF oNextCtl == ::oBtnCancel
     RETURN NIL
  ENDIF
  ::oNE_DescripUnidad:Value:= ""
  cSQLQuery:= "SELECT nombre_unidad,descrip_unidad FROM cat_unidades_sat WHERE "+;
              "id_unidad='"+oSender:value+ "'"
  aUnidades:= AppData:oMySqlMain:QueryArray(cSQLQuery)
 IF ValType(aUnidades)="A"
    IF Len( aUnidades ) > 0
       ::oNE_DescripUnidad:Value:= aUnidades[1,1]
    ENDIF
 ENDIF
 IF Empty(AllTrim(::oNE_DescripUnidad:Value))
    AvisoGrande( "Es necesario seleccionar una <Unidad> del sat", "Atributos SAT")
    RETURN .F.
 ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_UnidadSATBtnClick( oSender, Value ) CLASS TFormAbcItems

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
