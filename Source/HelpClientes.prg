/*
 * Proyecto: SoftAdmin
 * Fichero: HelpClientes.prg
 * Descripción:
 * Autor:   263
 * Fecha: 15/06/2012
 */

#include "Xailer.ch"

CLASS TFormHelpClientes FROM TDarkForm

   COMPONENT oBevel1
   COMPONENT oSQLClientes
   COMPONENT oSQLEmpresas
   COMPONENT oBevel2
   COMPONENT oBtnNew
   COMPONENT oBtnEdit
   COMPONENT oBtnErase
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oBevel3
   COMPONENT oGBBuscar
   COMPONENT oRadioBuscar
   COMPONENT oEditBuscar
   COMPONENT oBtnBuscar
   COMPONENT oDireccion
   COMPONENT oNE_NombreCliente
   COMPONENT oBrwClientesColumn3
   COMPONENT oFolderClientes
   COMPONENT oFolderPage1
   COMPONENT oBrwClientes
   COMPONENT oBrwClientesColumn1
   COMPONENT oBrwClientesColumn2
   COMPONENT oBrwClientesColumn4
   COMPONENT oDBBrowse1Column1
   COMPONENT oDBBrowse1Column2
   COMPONENT oDBBrowse1Column3
   COMPONENT oDBBrowse1Column4
   COMPONENT oBrwClientesColumn5
   COMPONENT oBevel4
   COMPONENT oLabel18
   COMPONENT oLabel17
   COMPONENT oLabel20
   COMPONENT oLabel8
   COMPONENT oLabel16
   COMPONENT oLabel11
   COMPONENT oBevel5
   COMPONENT oED_RFC
   COMPONENT oLabel21
   COMPONENT oBevel6
   COMPONENT oED_Colonia
   COMPONENT oLabel10
   COMPONENT oCP
   COMPONENT oBevel7
   COMPONENT oED_Localidad
   COMPONENT oLabel13
   COMPONENT oED_Municipio
   COMPONENT oBevel8
   COMPONENT oED_Estado
   COMPONENT oLabel19
   COMPONENT oED_Pais
   COMPONENT oLabel22
   COMPONENT oED_Ciudad
   COMPONENT oED_Constancia
   COMPONENT oLabel23
   COMPONENT oED_Bloqueado
   COMPONENT oLabel24
   COMPONENT oBrwClientesColumn6

   DATA cID_Cliente,cNOM_Cliente,cID_Empresa,cRFC_Cliente,cPrecioVenta,lClienteSIA
   DATA cID_UsoCFDI,cID_Regimen,lSeEdito,cCondicionPago,cFormaDePago,lVieneDeSIA,cID_Email
   DATA cID_Predial,lNombreCliente,lBloqueados

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnNewClick( oSender )
   METHOD BtnAceptarClick( oSender )
   METHOD BtnCancelarClick( oSender )
   METHOD BtnBuscarClick( oSender )
   METHOD RadioBuscarChange( oSender, nIndex, nOldIndex )
   METHOD BtnEditClick( oSender )
   METHOD FormShow( oSender )
   METHOD BtnEraseClick( oSender )
   METHOD BrwClientesDblClick( oSender, nKeys, nCol, nRow )
   METHOD BrwClientesChar( oSender, nKey, nFlags )
   METHOD BrwClientesChange( oSender, lBookMarkChanged )
   METHOD BrwClientesDrawCell( oSender, @cText, @nClrText, @nClrPane, lHighLite, hDC, aRect )
   METHOD BrwClientesKeyDown( oSender, nKey, nFlags )
   METHOD BrwClientesCheckState( oSender )

ENDCLASS

#include "HelpClientes.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormHelpClientes
  LOCAL oWait,cSQLQuery,cField

//------------------------------------------------------------------------------
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='bloqueado' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN bloqueado VARCHAR(2) DEFAULT 'NO' COLLATE 'utf8_spanish_ci' "+;
                 "AFTER tipo_cliente"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='ciudad' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN ciudad VARCHAR(30) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER municipio"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='regimen_fiscal' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN regimen_fiscal VARCHAR(3) DEFAULT NULL COLLATE 'utf8_spanish_ci' "+;
                 "AFTER uso_cfdi"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  WITH OBJECT ::oSQLClientes
       :oDataSource:= AppData:oMySqlMain
       // :cSelect:= "SELECT * FROM cat_clientes WHERE id_empresa='"+AppData:cIDCompany+"'"
       :cSelect:= "SELECT * FROM cat_clientes WHERE '0'"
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
  END
  ::oFolderClientes:nIndex:= 1
  ::lClienteSIA:= .F.
  ::lVieneDeSIA:= .F.
  ::lNombreCliente:= .F.
  ::lBloqueados:= .F.
  ::oBrwClientes:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormHelpClientes
  LOCAL cSQLQuery

  ::lSeEdito:= .F.
  IF ::lBloqueados
     cSQLQuery:= "SELECT *  FROM cat_clientes WHERE bloqueado='SI' ORDER BY id_cliente"
     WITH OBJECT ::oSQLClientes
          :oDataSource:= AppData:oMySqlMain
          :cSelect:= cSQLQuery
          IF :lOpen
             :Close()
          ENDIF
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                AvisoGrande( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
                ::Close()
                RETURN NIL
             ENDIF
          ENDIF
     END WITH
     ::oBrwClientes:SetFocus()
     ::oRadioBuscar:nIndex:= 2
  ELSE
     IF ::lNombreCliente
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE nombre_cliente "+;
                    "LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY nif"
     ELSE
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE nif "+;
                    "LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY nif"
     ENDIF
     IF !Empty( ::oEditBuscar:Value )
        WITH OBJECT ::oSQLClientes
             :oDataSource:= AppData:oMySqlMain
             :cSelect:= cSQLQuery
             IF :lOpen
                :Close()
             ENDIF
             IF !:lOpen
                :lOpen:= .T.
                IF !:lOpen
                   AvisoGrande( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
                   ::Close()
                   RETURN NIL
                ENDIF
             ENDIF
        END WITH
        ::oBrwClientes:SetFocus()
     ENDIF
     ::oRadioBuscar:nIndex:= 3
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNewClick( oSender ) CLASS TFormHelpClientes
   LOCAL nClave, nLen, cNombre

   WITH OBJECT TAbcClientes():New(Self)
        IF ::oSQLClientes:lOnAppend() .OR. ::oSQLClientes:lOnEdit()
           ::oSQLClientes:Cancel()
        ENDIF
        ::oSQLClientes:AddNew()
        :lAddCliente:= .T.
        :lEditCliente:= .F.
        :oClave:lEnabled:= .F.
        :oClave:Value:= nLastClientes()
        :oED_UsoCFDI:Value:= "G03"
        :oNE_UsoCFDI:Value:= "Gastos en general"
        :oED_RFC:Value:= AllTrim( ::oEditBuscar:Value )
        :oED_RFC:SetFocus(.T.)
        :lClienteSIA:= ::lClienteSIA
        :ShowModal()
        IF :nModalResult == mrOK
           cNombre:= :oED_Nombre:Value
        ENDIF
   END WITH
   ::oBrwClientes:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormHelpClientes

      ::cID_Cliente := ::oSQLClientes:id_cliente
      ::cRFC_Cliente:= ::oSQLClientes:nif
      ::cNOM_Cliente:= ::oSQLClientes:nombre_cliente
      ::cPrecioVenta:= ::oSQLClientes:precio
      ::cID_UsoCFDI:= ::oSQLClientes:uso_cfdi
      ::cID_Regimen:= ::oSQLClientes:regimen_fiscal
      ::cCondicionPago:= ::oSQLClientes:condicion_pago
      ::cFormaDePago:= ::oSQLClientes:forma_pago
      ::cID_Email:= ::oSQLClientes:email
      IF ::oSQLClientes:FieldExist("cuenta_predial")
         ::cID_Predial:= ::oSQLClientes:cuenta_predial
      ENDIF
      IF ::cID_Cliente==NIL .OR. Empty( ::cID_Cliente)
         AvisoGrande("ES NECESARIO QUE SELECCIONE UN CLIENTE...","Oregano-CFDI")
         RETURN .F.
      ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelarClick( oSender ) CLASS TFormHelpClientes
  ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBuscarClick( oSender ) CLASS TFormHelpClientes
  LOCAL cOrden, oWait

     WITH OBJECT ::oSQLClientes
          :oDataSource:= AppData:oMySqlMain
          IF ::oRadioBuscar:nIndex = 1
             :cSelect:= "SELECT * FROM cat_clientes WHERE "+;
                        "id_cliente LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY id_cliente"
          ELSEIF ::oRadioBuscar:nIndex = 2
             :cSelect:= "SELECT * FROM cat_clientes WHERE "+;
                        "nombre_cliente LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY nombre_cliente"
          ELSE
             :cSelect:= "SELECT * FROM cat_clientes WHERE "+;
                        "nif LIKE '%" + AllTrim(::oEditBuscar:Value) + "%' ORDER BY nif"
          ENDIF
          :Close()
          IF !:lOpen
             :lOpen:= .T.
             IF !:lOpen
                AvisoGrande( "ERROR: No es posible abrir el archivo de clientes", "Error de conexion.." )
             ENDIF
          ENDIF
     END

  ::oBrwClientes:Refresh()
  ::oBrwClientes:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD RadioBuscarChange( oSender, nIndex, nOldIndex ) CLASS TFormHelpClientes

  ::oBrwClientes:Refresh()
  ::oEditBuscar:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditClick( oSender ) CLASS TFormHelpClientes
  LOCAL lSeEdito

  IF ::oBrwClientes:nlen== 0
     RETURN .F.
  ENDIF
  lSeEdito:= .F.
  WITH OBJECT TAbcClientes():New(Self)
       IF ::oSQLClientes:lOnAppend() .OR. ::oSQLClientes:lOnEdit()
          ::oSQLClientes:Cancel()
       ENDIF
       ::oSQLClientes:Edit()
       :lAddCliente:= .F.
       :lEditCliente:= .T.
       :oClave:lEnabled:= .F.
       :oED_UsoCFDI:Value:= ::oSQLClientes:uso_cfdi
       :oED_Nombre:SetFocus()
       :ShowModal()
       IF :nModalResult == mrOK
          lSeEdito:= .T.
       ELSE
          lSeEdito:= .F.
       ENDIF
  END WITH
  ::lSeEdito:= lSeEdito
  ::oBrwClientes:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEraseClick( oSender ) CLASS TFormHelpClientes

  IF ::oBrwClientes:nLen > 0
     IF PreguntaGrande("Eliminar registro", ;
        "Desea Eliminar el Cliente Seleccionado"+CRLF+;
        ::oSQLClientes:id_cliente+" "+AllTrim(::oSQLClientes:nombre_cliente) )
        BEGIN SEQUENCE
               AppData:oMySQLMain:BeginTrans()
               ::oSQLClientes:Delete()
        RECOVER
               AvisoGrande( "Borrar Registros",;
                         "Ha ocurrido un Error en el Servidor, Al borrar el Cliente.."+ CRLF +;
                         "Vuelva aplicar en unos momentos.." )
               AppData:oMySQLMain:RollBackTrans()
               RETURN .F.
        END SEQUENCE
        AppData:oMySQLMain:CommitTrans()
      ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormHelpClientes

   ::oBtnAceptar:Click()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesChar( oSender, nKey, nFlags ) CLASS TFormHelpClientes

    IF nKey == VK_RETURN
       ::oBtnAceptar:Click()
    ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesChange( oSender, lBookMarkChanged ) CLASS TFormHelpClientes

  IF ::oSQLClientes:constancia_fiscal=="Aprobado"
     ::oED_Constancia:nClrTextDisabled:= clBlue
  ELSE
     ::oED_Constancia:nClrTextDisabled:= clBlue
  ENDIF
  IF ::oSQLClientes:bloqueado=="SI"
     ::oED_Bloqueado:nClrTextDisabled:= clRed
  ELSE
     ::oED_Bloqueado:nClrTextDisabled:= clBlue
  ENDIF
  ::oED_Bloqueado:Redraw()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesDrawCell( oSender, cText, nClrText, nClrPane, lHighLite, hDC, aRect ) CLASS TFormHelpClientes

  IF ::oBrwClientes:oDataSet:bloqueado == "SI"
     IF lHighLite
        nClrPane:= clRed
        nClrText:= clBlack
     ELSE
        nClrPane:= 0xB9CBD2
        nClrText:= clRed
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesKeyDown( oSender, nKey, nFlags ) CLASS TFormHelpClientes
  LOCAL cSQLQuery

  IF nKey == VK_SPACE
     IF ::oSQLClientes:bloqueado=="SI"
        cSQLQuery:= "UPDATE cat_clientes SET "+;
                    "bloqueado='NO',referencia='"+GetComputerName()+"' WHERE nif='" + ::oSQLClientes:nif +"'"
        AppData:oMySqlMain:Execute(cSQLQuery)
        ::oSQLClientes:RefreshCurrent()
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesCheckState( oSender ) CLASS TFormHelpClientes

  IF ::oSQLClientes:bloqueado=="SI"
     ::oED_Bloqueado:nClrTextDisabled:= clRed
  ELSE
     ::oED_Bloqueado:nClrTextDisabled:= clBlue
  ENDIF
  ::oED_Bloqueado:Redraw()

RETURN Nil

//------------------------------------------------------------------------------
