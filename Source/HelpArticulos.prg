/*
 * Proyecto: SoftAdmin
 * Fichero: HelpArticulos.prg
 * Descripción:
 * Autor:
 * Fecha: 04/12/2009
 */

#include "Xailer.ch"

CLASS TFormHlpArticulos FROM TForm

   COMPONENT oBrwArticulosColumn1
   COMPONENT oSQLItems
   COMPONENT oBevel2
   COMPONENT oBtnNew
   COMPONENT oBtnEdit
   COMPONENT oBtnErase
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oBevel3
   COMPONENT oBrwArticulosColumn2
   COMPONENT oBrwArticulosColumn3
   COMPONENT oRadioBuscar
   COMPONENT oEditBuscar
   COMPONENT oBtnBuscar
   COMPONENT oBrwArticulosColumn6
   COMPONENT oFolderItems
   COMPONENT oFP_Items
   COMPONENT oFP_Sat
   COMPONENT oBrwArticulos
   COMPONENT oBrwArticulosColumn4
   COMPONENT oBrwArticulosColumn5
   COMPONENT oBrwItemsSAT
   COMPONENT oDBBrowse1Column1
   COMPONENT oDBBrowse1Column2
   COMPONENT oDBBrowse1Column3
   COMPONENT oDBBrowse1Column4
   COMPONENT oDBBrowse1Column5
   COMPONENT oDBBrowse1Column6
   COMPONENT oSQLSat
   COMPONENT oBrwItemsSATColumn1
   COMPONENT oFP_Unidades
   COMPONENT oBrwUnidades
   COMPONENT oBrwUnidadesColumn1
   COMPONENT oSQLUnidades
   COMPONENT oSQLItemsCFDI
   COMPONENT oBrwItemSIAColumn2

   DATA cID_item,cNOM_Item,nPU_Item,cUNI_Item,lLiverPool,cInterfaz,lDoctores
   DATA cDescrip_item,cUNI_SAT,cID_SAT
   // .T.: ayuda de conceptos de nota de credito (cat_articulos.concepto_nc='S').
   DATA lSoloNC INIT .F.

   METHOD CreateForm()
   METHOD BtnAceptarClick( oSender )
   METHOD BtnCancelarClick( oSender )
   METHOD FormInitialize( oSender )

   METHOD BtnBuscarClick( oSender )
   METHOD BtnNewClick( oSender )
   METHOD BrwArticulosDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwArticulosKeyDown( oSender, nKey, nFlags )
   METHOD BrwItemsSATColumn2HeaderClick( oSender, nFlags, nPosX, nPosY )
   METHOD BrwItemsSATColumn1HeaderClick( oSender, nFlags, nPosX, nPosY )
   METHOD FolderItemsChange( oSender, nIndex, nFromTab )
   METHOD BrwItemsSATDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwUnidadesDblClick( oSender, nKeys, nCol, nRow )
   METHOD BtnEditClick( oSender )
   METHOD FormShow( oSender )
   METHOD FormKeyDown( oSender, nKey, nFlags )

ENDCLASS

#include "HelpArticulos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormHlpArticulos
  LOCAL cSQLQuery

  Wait_On("Abriendo Catalogo del SAT")
  WITH OBJECT ::oSQLUnidades
       :oDataSource:= AppData:oMySQLMain
       :cSelect    := "SELECT * FROM cat_unidades_sat ORDER BY id_unidad"
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir archivo de Unidades", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
  END WITH
  cSQLQuery:= "SELECT tipo_factura FROM cat_empresas WHERE "+;
              "id_empresa='" + AppData:cIDCompany + "'"
  ::cInterfaz:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  ::oEditBuscar:Value:= ""
  ::lLiverPool:= .F.
  ::lDoctores:= .F.
  ::oRadioBuscar:nIndex:= 2
  ::oEditBuscar:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormHlpArticulos
  LOCAL cSQLQuery,cPathDBF,oNtxDS,cStrFind,cSQLQueryCFDI

  Wait_On("Abriendo tablas de artículos")
  WITH OBJECT ::oSQLSat
       :oDataSource:= AppData:oMySQLMain
       IF ::lDoctores
          :cSelect:= "SELECT * FROM cat_productos_sat "+;
                     "WHERE area_perfil='Medicina' ORDER BY nombre_producto"
       ELSE
          :cSelect:= "SELECT * FROM cat_productos_sat ORDER BY nombre_producto"
       ENDIF
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          AvisoGrande( "ERROR: No es posible abrir archivo de Productos y Servicios SAT", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
  END WITH
  WITH OBJECT ::oSQLItems
       :oDataSource:= AppData:oMySQLMain
       IF ::lSoloNC .AND. ::cInterfaz != "SOS" .AND. ::cInterfaz != "OT"
          IF ConceptosNC() > 0
             :cSelect:= "SELECT * FROM cat_articulos WHERE concepto_nc='S' ORDER BY nombre_item"
          ELSE
             ::lSoloNC:= .F.
             :cSelect:= "SELECT * FROM cat_articulos ORDER BY nombre_item"
             Wait_Off()
             InfoGrande( "No hay conceptos de nota de crédito en el catálogo." + CRLF + CRLF + ;
                      "Se muestran todos los artículos. Para limitar esta lista, marque " + ;
                      "'Es concepto de nota de crédito' en el catálogo de artículos.", ;
                      "Conceptos de nota de crédito" )
             Wait_On("Abriendo tablas de artículos")
          ENDIF
       ELSE
          :cSelect:= "SELECT * FROM cat_articulos ORDER BY nombre_item"
       ENDIF
       :lOpen:= .T.
  END WITH

  cStrFind:= ::oEditBuscar:Value
  IF ::cInterfaz=="OT"
     WITH OBJECT ::oBrwArticulos
          :aCols[1]:oDataField:= "id_producto"
          :aCols[2]:oDataField:= "nombre_producto"
          :aCols[3]:oDataField:= "pu_comedor"
          :aCols[4]:oDataField:= "pu_pedido"
          :aCols[3]:cHeader   := "PU Comedor"
          :aCols[4]:cHeader   := "PU Domicilio"
          :aCols[5]:cHeader   := "..."
    END WITH
  ENDIF
  Wait_Off()
  IF !Empty(AllTrim(::oEditBuscar:Value))
     // ::oBrwArticulos:SetFocus(.T.)
     ::oBtnBuscar:Click()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormHlpArticulos

   IF ::oFolderItems:nIndex==1
      IF ::cInterfaz=="SOS"
         ::cID_Item := ::oSQLItems:id_estudio
         ::cNOM_Item:= ::oSQLItems:nombre_estudio
         ::cDescrip_item:= ::oSQLItems:descripcion
         ::nPU_Item := ::oSQLItems:precio_publico
         ::cUNI_Item:= "Servicio"
      ELSEIF ::cInterfaz=="SOS"
         ::cID_Item := ::oSQLItems:id_producto
         ::cNOM_Item:= ::oSQLItems:nombre_producto
         ::cDescrip_item:= ::oSQLItems:descripcion
         ::nPU_Item := ::oSQLItems:pu_comedor
         ::cUNI_Item:= ::oSQLItems:unidad
      ELSEIF ::cInterfaz=="OT"
         IF ::oFolderItems:nIndex==1
            ::cID_Item := ::oSQLItems:id_producto
            ::cNOM_Item:= ::oSQLItems:nombre_producto
            ::cDescrip_item:= ::oSQLItems:descrip_producto
            ::nPU_Item := ::oSQLItems:pu_comedor
            ::cUNI_Item:= ::oSQLItems:unidad
         ELSEIF ::oFolderItems:nIndex==5
            ::cID_Item := ::oSQLItemsCFDI:id_item
            ::cNOM_Item:= ::oSQLItemsCFDI:nombre_item
            ::cDescrip_item:= ::oSQLItemsCFDI:descripcion
            ::nPU_Item := ::oSQLItemsCFDI:precio1
            ::cUNI_Item:= ::oSQLItemsCFDI:unidad
         ENDIF
      ELSE
         ::cID_Item := ::oSQLItems:id_item
         ::cNOM_Item:= ::oSQLItems:nombre_item
         ::cDescrip_item:= ::oSQLItems:descripcion
         ::nPU_Item := ::oSQLItems:precio1
         ::cUNI_Item:= ::oSQLItems:uni_entrada
      ENDIF
      ::cUNI_SAT:= ::oSQLItems:unidad_sat
      ::cID_SAT := ::oSQLItems:clave_sat
   ELSEIF ::oFolderItems:nIndex==2
      ::cID_Item := ::oSQLSat:id_producto
      ::cNOM_Item:= ::oSQLSat:nombre_producto
      ::cDescrip_item:= ::oSQLSat:nombre_producto
      ::nPU_Item := 0
      ::cUNI_Item:= ""
   ELSEIF ::oFolderItems:nIndex==3
      ::cID_Item := ::oSQLUnidades:id_unidad
      ::cNOM_Item:= ::oSQLUnidades:nombre_unidad
      ::cDescrip_item:= ::oSQLUnidades:nombre_unidad
      ::nPU_Item := 0
      ::cUNI_Item:= ""
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelarClick( oSender ) CLASS TFormHlpArticulos
  ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBuscarClick( oSender ) CLASS TFormHlpArticulos
  LOCAL cSQLQuery

  Wait_On("Buscando artículo... por favor espere un momento" )
  IF ::oFolderItems:nIndex=1
     IF ::cInterfaz=="SOS"
        IF ::oRadioBuscar:nIndex = 1
           cSQLQuery:= "SELECT * FROM cat_estudios WHERE "+;
                      "id_estudio LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY id_estudio"
        ELSE
           cSQLQuery:= "SELECT * FROM cat_estudios WHERE "+;
                       "nombre_estudio LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY nombre_estudio"
        ENDIF
     ELSEIF ::cInterfaz=="OT"
        IF ::oRadioBuscar:nIndex = 1
           cSQLQuery:= "SELECT * FROM productos_carta WHERE "+;
                      "id_producto LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY id_producto"
        ELSE
           cSQLQuery:= "SELECT * FROM productos_carta WHERE "+;
                       "nombre_producto LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY nombre_producto"
        ENDIF
     ELSEIF ::lSoloNC
        // Conceptos de nota de credito: por clave o por nombre.
        IF ::oRadioBuscar:nIndex = 1
           cSQLQuery:= "SELECT * FROM cat_articulos WHERE concepto_nc='S' AND "+;
                       "id_item LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY id_item"
        ELSE
           cSQLQuery:= "SELECT * FROM cat_articulos WHERE concepto_nc='S' AND "+;
                       "nombre_item LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY nombre_item"
        ENDIF
     ELSE
        IF ::oRadioBuscar:nIndex = 1
           cSQLQuery:= "SELECT * FROM productos_carta WHERE "+;
                       "id_producto LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY id_producto"
        ELSE
           cSQLQuery:= "SELECT * FROM cat_articulos WHERE "+;
                       "nombre_item LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY nombre_item"
        ENDIF
     ENDIF
     WITH OBJECT ::oSQLItems
          IF ::cInterfaz=="SOS" .OR. ::cInterfaz=="OT"
             :oDataSource:= AppData:oDSOreGTouch
          ELSE
             :oDataSource:= AppData:oMySQLMain
          ENDIF
          :cSelect:= cSQLQuery
          :Close()
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                AvisoGrande( "ERROR: No es posible abrir el archivo de articulos", "Error de conexion.." )
             ENDIF
          ENDIF
     END WITH
  ELSEIF ::oFolderItems:nIndex=2
     WITH OBJECT ::oSQLSat
          :oDataSource:= AppData:oMySQLMain
          IF ::oRadioBuscar:nIndex = 1
             :cSelect:= "SELECT * FROM cat_productos_sat "+;
                        "WHERE id_producto LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY id_producto"
          ELSE
             :cSelect:= "SELECT * FROM cat_productos_sat "+;
                        "WHERE nombre_producto LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY id_producto"
          ENDIF
          :Close()
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                AvisoGrande( "ERROR: No es posible abrir el archivo de Productos y Servicios SAT", "Error de conexion.." )
             ENDIF
          ENDIF
     END WITH
  ELSEIF ::oFolderItems:nIndex==3
     WITH OBJECT ::oSQLUnidades
          :oDataSource:= AppData:oMySQLMain
          IF ::oRadioBuscar:nIndex = 1
             :cSelect:= "SELECT * FROM cat_unidades_sat "+;
                        "WHERE id_unidad LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY id_unidad"
          ELSE
             :cSelect:= "SELECT * FROM cat_unidades_sat "+;
                        "WHERE nombre_unidad LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY nombre_unidad"
          ENDIF
          :Close()
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                AvisoGrande( "ERROR: No es posible abrir el archivo de Productos y Servicios SAT", "Error de conexion.." )
             ENDIF
          ENDIF
     END WITH
  ENDIF
  Wait_Off()
  ::oBrwArticulos:Refresh()
  ::oBrwArticulos:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormHlpArticulos
   LOCAL nClave, nLen

   IF ::cInterfaz=="SOS" .OR. ::cInterfaz=="OT"
      RETURN .F.
   ENDIF
   WITH OBJECT TFormAbcItems():New(Self)
        ::oSQLItems:AddNew()
        IF ::lSoloNC .AND. ::oSQLItems:FieldExist( "concepto_nc" )
           ::oSQLItems:concepto_nc:= "S"
           ::oSQLItems:clave_sat  := "84111506"
           ::oSQLItems:unidad_sat := "ACT"
        ENDIF
        :oED_Clave:Value:= AllTrim(::oEditBuscar:Value)
        :oED_Clave:lEnabled:= .T.
        :oED_Nombre:SetFocus(.T.)
        :ShowModal()
        IF :nModalResult == mrOK
           IF ::oSQLItems:lOnAppend()
              ::oSQLItems:Update()
           ENDIF
        ELSE
           IF ::oSQLItems:lOnAppend()
              ::oSQLItems:Cancel()
           ENDIF
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwArticulosDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormHlpArticulos
    ::oBtnAceptar:Click()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwArticulosKeyDown( oSender, nKey, nFlags ) CLASS TFormHlpArticulos

   IF nKey == VK_RETURN
      PostMessage( ::oBtnAceptar:Handle, WM_KEYDOWN, VK_RETURN, 0 )
   ENDIF
  // megadisco.xyz
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwItemsSATColumn2HeaderClick( oSender, nFlags, nPosX, nPosY ) CLASS TFormHlpArticulos

  Wait_On("Ordenando por nombre de producto..", "CFDI 4.0" )
  WITH OBJECT ::oSQLSat
       :oDataSource:= AppData:oMySQLMain
       IF ::lDoctores
          :cSelect:= "SELECT * FROM cat_productos_sat WHERE "+;
                     "area_perfil='Medicina' ORDER BY nombre_producto"
       ELSE
          :cSelect:= "SELECT * FROM cat_productos_sat ORDER BY nombre_producto"
       ENDIF
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          ::Close()
          RETURN NIL
       ENDIF
  END WITH
  Wait_Off()
  ::oBrwItemsSAT:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwItemsSATColumn1HeaderClick( oSender, nFlags, nPosX, nPosY ) CLASS TFormHlpArticulos

  Wait_On("Ordenando por clave de producto..", "CFDI 4.0" )
  WITH OBJECT ::oSQLSat
       :oDataSource:= AppData:oMySQLMain
       IF ::lDoctores
          :cSelect:= "SELECT * FROM cat_productos_sat WHERE "+;
                     "area_perfil='Medicina' ORDER BY id_producto"
       ELSE
          :cSelect:= "SELECT * FROM cat_productos_sat ORDER BY id_producto"
       ENDIF
       :Close()
       :lOpen:= .T.
       IF !:lOpen
          Wait_Off()
          ::Close()
          RETURN NIL
       ENDIF
  END WITH
  ::oBrwItemsSAT:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD FolderItemsChange( oSender, nIndex, nFromTab ) CLASS TFormHlpArticulos
   IF nIndex==2
      ::oBtnAceptar:lEnabled:= .F.
      ::oBtnNew:lEnabled:= .F.
      ::oBtnEdit:lEnabled:= .F.
      ::oBtnErase:lEnabled:= .F.
   ELSEIF nIndex==3
      ::oBtnAceptar:lEnabled:= .T.
      ::oBtnNew:lEnabled:= .F.
      ::oBtnEdit:lEnabled:= .F.
      ::oBtnErase:lEnabled:= .F.
   ELSE
      ::oBtnAceptar:lEnabled:= .T.
      ::oBtnNew:lEnabled:= .T.
      ::oBtnEdit:lEnabled:= .T.
      ::oBtnErase:lEnabled:= .T.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwItemsSATDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormHlpArticulos
    ::oBtnAceptar:Click()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwUnidadesDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormHlpArticulos
    ::oBtnAceptar:Click()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditClick( oSender ) CLASS TFormHlpArticulos
   LOCAL nClave, nLen

   IF ::cInterfaz=="SOS"
      RETURN .F.
   ENDIF
   WITH OBJECT TFormAbcItems():New(Self)
        ::oSQLItems:Edit()
        :oED_Clave:lEnabled:= .F.
        :oCbxTipoProducto:lEnabled:= .F.
        :ShowModal()
        IF :nModalResult == mrOK
           IF ::oSQLItems:lOnEdit()
              ::oSQLItems:Update()
           ENDIF
        ELSE
           IF ::oSQLItems:lOnAppend() .OR. ::oSQLItems:lOnEdit()
              ::oSQLItems:Cancel()
           ENDIF
        ENDIF
   END WITH
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormKeyDown( oSender, nKey, nFlags ) CLASS TFormHlpArticulos
   IF nKey == VK_ESCAPE
      ::nModalResult:= mrCANCEL
      ::Close()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
// Cuantos conceptos de nota de credito hay (0 si no existe la columna).
//------------------------------------------------------------------------------
STATIC FUNCTION ConceptosNC()
  LOCAL xN := NIL

  TRY
     xN := AppData:oMySQLMain:QueryValue( "SELECT COUNT(*) FROM cat_articulos WHERE concepto_nc='S'" )
  CATCH
     xN := 0
  END TRY
  IF !HB_ISNUMERIC( xN )
     xN := Val( hb_ValToStr( xN ) )
  ENDIF

RETURN xN
