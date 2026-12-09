/*
* Proyecto: FacturaCFDI
 * Fichero: BrwClientes.prg
 * Descripción:
 * Autor:
 * Fecha: 28/11/2013
 */

#include "Xailer.ch"

CLASS TFormClientes FROM TForm

   DATA lBorrar

   COMPONENT oBTool
   COMPONENT oFolder
   COMPONENT oFolderPage1
   COMPONENT oBrwClientes
   COMPONENT oSQLClientes
   COMPONENT oLabel62
   COMPONENT oCbxBuscar
   COMPONENT oLBSeek
   COMPONENT oSplitter1
   COMPONENT oOptionList1
   COMPONENT oSQLEmpresas
   COMPONENT oBevel1
   COMPONENT oBevel2
   COMPONENT oGroupBox1
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oLabel3
   COMPONENT oLabel5
   COMPONENT oLabel8
   COMPONENT oLabel10
   COMPONENT oLabel11
   COMPONENT oLabel13
   COMPONENT oLabel16
   COMPONENT oLabel17
   COMPONENT oLabel18
   COMPONENT oLabel20
   COMPONENT oLabel21
   COMPONENT oClave
   COMPONENT oNombre
   COMPONENT oDomicilio
   COMPONENT oNoInterior
   COMPONENT oNoExterior
   COMPONENT oCP
   COMPONENT oColonia
   COMPONENT oLocalidad
   COMPONENT oMunicipio
   COMPONENT oRFC
   COMPONENT oEmail
   COMPONENT oDBEdit2
   COMPONENT oLabel63
   COMPONENT oED_Pais
   COMPONENT oGroupBox4
   COMPONENT oLabel14
   COMPONENT oDias
   COMPONENT oLabel15
   COMPONENT oDescto
   COMPONENT oBVMenu
   COMPONENT oBtnSave
   COMPONENT oBtnCancel
   COMPONENT oBVRecords
   COMPONENT oBtnTop
   COMPONENT oBtnPrevius
   COMPONENT oBtnNext
   COMPONENT oBtnBottom
   COMPONENT oBVDelete
   COMPONENT oBtnOkDel
   COMPONENT oBtnCancelDel
   COMPONENT oLabel19
   COMPONENT oBV_Titulo
   COMPONENT oLabel64
   COMPONENT oBrwClientesColumn1
   COMPONENT oTimerDelete
   COMPONENT oLabel65
   COMPONENT oChkChgPais
   COMPONENT oLabel66
   COMPONENT oCbxPrecio
   COMPONENT oCbxEstado

   METHOD CreateForm()
   METHOD CreateDataSource( oSender )
   METHOD FormInitialize( oSender )
   METHOD BrwClientesDblClick( oSender, nKeys, nCol, nRow )
   METHOD DelCliente( oSender )
   METHOD EditarClientes( oSender )
   METHOD AddClientes( oSender )
   METHOD CbxBuscarChange( oSender, nIndex, nOldIndex )
   METHOD BrwClientesSeek( oSender, cSeek )
   METHOD FormClose( oSender, @lClose )
   METHOD CerrarVentana( oSender )
   METHOD BuscarClientes( oSender )
   METHOD BrwClientesColumn2HeaderClick( oSender, nFlags, nPosX, nPosY )
   METHOD BrwClientesColumn3HeaderClick( oSender, nFlags, nPosX, nPosY )
   METHOD BtnSaveClick( oSender )
   METHOD BtnCancelClick( oSender )
   METHOD BtnTopClick( oSender )
   METHOD BtnPreviusClick( oSender )
   METHOD BtnNextClick( oSender )
   METHOD BtnBottomClick( oSender )
   METHOD BtnOkDelClick( oSender )
   METHOD BrwClientesClick( oSender, nKeys, nCol, nRow )
   METHOD BtnCancelDelClick( oSender )
   METHOD TimerDeleteTimer( oSender )
   METHOD ChkChgPaisChange( oSender )
   METHOD ClearFilter( oSender )
   METHOD ModImportarSQLite()

ENDCLASS

#include "BrwClientes.xfm"

//------------------------------------------------------------------------------
METHOD CreateDataSource( oSender ) CLASS TFormClientes
  oSender:oDataSet:= ::oSQLClientes
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormClientes
  LOCAL cSQLQuery,cField

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='constancia_fiscal' AND "+;
              "TABLE_NAME='cat_clientes' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySqlMain:cDataBase+"'"
  cField:= AppData:oMySqlMain:QueryValue(cSQLQuery)
  IF cField==NIL
     cSQLQuery:= "ALTER TABLE cat_clientes "+ ;
                 "ADD COLUMN constancia_fiscal VARCHAR(30) DEFAULT 'Rechazado' COLLATE 'utf8_spanish_ci' "+;
                 "AFTER nif"
      AppData:oMySqlMain:Execute( cSQLQuery )
  ENDIF
  ::oBVDelete:Hide()
  DeleteMenu( GetSystemMenu( ::Handle, .F. ), 0, MF_BYPOSITION )
  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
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
          MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END
  WITH OBJECT ::oSQLClientes
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM cat_clientes ORDER BY nif"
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
  END
  Wait_Off()
  ::lBorrar:= .F.
  ::oED_Pais:lEnabled:= .F.
  ::oBVMenu:lEnabled:= .F.
  ::oGroupBox1:lEnabled:= .F.
  ::oGroupBox4:lEnabled:= .F.
  ::oCbxPrecio:nIndex:= 1
  ::oBrwClientes:oSeek:= ::oLBSeek
  ::oBrwClientes:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormClientes

  ::EditarClientes()

RETURN Nil

//------------------------------------------------------------------------------
METHOD DelCliente( oSender ) CLASS TFormClientes

  IF ::oBrwClientes:nLen > 0
     ::lBorrar:= .T.
     ::oBtnTop:Hide()
     ::oBtnBottom:Hide()
     ::oBtnPrevius:Hide()
     ::oBtnNext:Hide()
     ::oTimerDelete:Enable()
     ::oBVDelete:Show()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD EditarClientes( oSender ) CLASS TFormClientes

  ::oOptionList1:lEnabled:= .F.
  ::oBVMenu:lEnabled:= .T.
  ::oGroupBox1:lEnabled:= .T.
  ::oGroupBox4:lEnabled:= .T.
  ::oSQLClientes:Edit()
  ::oNombre:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD AddClientes( oSender ) CLASS TFormClientes
  LOCAL cSQLQuery,aEstados

  cSQLQuery:= "SELECT id_estado,nombre_estado FROM cat_estados"
  aEstados:= AppData:oMySQLMain:QueryArray(cSQLQuery)
  WITH OBJECT ::oCbxEstado
       :aItems:= ArrayCol( aEstados, 2 )
       :aItemsBound := ArrayCol( aEstados, 1 )
  END WITH
  ::oOptionList1:lEnabled:= .F.
  ::oBVMenu:lEnabled   := .T.
  ::oGroupBox1:lEnabled:= .T.
  ::oGroupBox4:lEnabled:= .T.
  ::oSQLClientes:AddNew()
  ::oClave:Value:= nLastClientes()
  ::oClave:lEnabled:= .T.
  ::oClave:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxBuscarChange( oSender, nIndex, nOldIndex ) CLASS TFormClientes
  LOCAL cSelect

  Wait_On("Aperturando tablas del sistema..", "Oregano, Software")
  IF nIndex == 1 .OR. nIndex == 0
     cSelect:= "SELECT * FROM cat_clientes ORDER BY nif"
  ELSE
     cSelect:= "SELECT * FROM cat_clientes ORDER BY nombre_cliente"
  ENDIF
  WITH OBJECT ::oSQLClientes
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := cSelect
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
  END
          Wait_Off()
  ::oSQLClientes:Refresh()
  ::oBrwClientes:SetFocus()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesSeek( oSender, cSeek ) CLASS TFormClientes
RETURN IF( ::oCbxBuscar:nIndex == 1, ;
           oSender:oDataSet:Locate( "nif LIKE '%" + cSeek + "%'"  ), ;
           oSender:oDataSet:Locate( "nombre_cliente LIKE '%" + cSeek + "%'"  ) )

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormClientes
   ::oParent:oBV_ToolBar:lEnabled:= .T.
RETURN Nil

//------------------------------------------------------------------------------
METHOD CerrarVentana( oSender ) CLASS TFormClientes
   ::Close()
RETURN Nil

//------------------------------------------------------------------------------
STATIC FUNCTION ChkRfc( cRFC )
   LOCAL nLenRFC, cChar, nMes, nDia

   nLenRFC:= Len( AllTrim(cRFC) )
   cRFC   := AllTrim(cRFC)

   // OEMG680314RR7
   DO CASE
    CASE nLenRFC == 13
          FOR EACH cChar IN cRFC
              IF cChar:__EnumIndex() < 5
                 IF !HB_IsChar( cChar )
                     RETURN .F.
                 ENDIF
              ENDIF
          NEXT
          nMes:= SubStr( cRFC, 7, 2 )
          IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
             RETURN .F.
          ENDIF
          nDia:= SubStr( cRFC, 9, 2 )
          IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
             RETURN .F.
          ENDIF
    CASE nLenRFC == 12
          FOR EACH cChar IN cRFC
              IF cChar:__EnumIndex() < 4
                 IF !HB_IsChar( cChar )
                     RETURN .F.
                 ENDIF
              ENDIF
          NEXT
          nMes:= SubStr( cRFC, 6, 2 )
          IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
             RETURN .F.
          ENDIF
          nDia:= SubStr( cRFC, 8, 2 )
          IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
             RETURN .F.
          ENDIF
     OTHER
       RETURN .F.
   ENDCASE

   RETURN .T.

//------------------------------------------------------------------------------
METHOD BuscarClientes( oSender ) CLASS TFormClientes
  LOCAL cSQLQuery

  WITH OBJECT TFormBuscarCliente():New(self)
       :oED_Clave:Value:= Space(20)
       :oED_NombreCliente:value:= Space(5)
       :RequestState()
       :ShowModal()
       IF :nModalResult == mrOK
          cSQLQuery:=""
          IF !EMPTY( ALLTRIM( :oED_Clave:value ) )
             cSQLQuery+= "SELECT * FROM cat_clientes WHERE nif='"+ ALLTRIM( :oED_Clave:Value )  + "' ORDER BY nif"
          ENDIF
          IF !EMPTY( ALLTRIM( :oED_NombreCliente:value ) )
             IF LEN( cSQLQuery ) > 0
                cSQLQuery+= " AND nombre_cliente LIKE '%" + ALLTRIM(:oED_NombreCliente:value) + "%'"
             ELSE
                cSQLQuery+= "SELECT * FROM cat_clientes WHERE nombre_cliente LIKE '%" + ALLTRIM(:oED_NombreCliente:value) + "%' ORDER BY nombre_cliente"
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
          :Close()
       ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesColumn2HeaderClick( oSender, nFlags, nPosX, nPosY ) CLASS TFormClientes

  WITH OBJECT ::oSQLClientes
    :Close()
    :cSelect:= "SELECT * FROM cat_clientes ORDER BY nombre_cliente"
    :lOpen:= .T.
  END
  ::oBrwClientes:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesColumn3HeaderClick( oSender, nFlags, nPosX, nPosY ) CLASS TFormClientes

  WITH OBJECT ::oSQLClientes
    :Close()
    :cSelect:= "SELECT * FROM cat_clientes ORDER BY nif"
    :lOpen:= .T.
  END
  ::oBrwClientes:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveClick( oSender ) CLASS TFormClientes
  LOCAL cPrecio

  IF ::oSQLClientes:lOnAppend() .OR. ::oSQLClientes:lOnEdit()
     IF ::oSQLClientes:lOnAppend()
        ::oSQLClientes:id_empresa:= AppData:cIDCompany
        ::oSQLClientes:id_cliente:= ::oClave:Value
     ENDIF
     ::oSQLClientes:precio:= AllTrim(::oCbxPrecio:cText)
     ::oSQLClientes:Update()
  ENDIF
  ::oOptionList1:lEnabled:= .T.
  ::oBVMenu:lEnabled:= .F.
  ::oGroupBox1:lEnabled:= .F.
  ::oGroupBox4:lEnabled:= .F.
  ::oBrwClientes:RefreshCurrent()
  ::oBrwClientes:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelClick( oSender ) CLASS TFormClientes

  IF ::oSQLClientes:lOnAppend() .OR. ::oSQLClientes:lOnEdit()
     ::oSQLClientes:Cancel()
  ENDIF
  ::oOptionList1:lEnabled:= .T.
  ::oBVMenu:lEnabled:= .F.
  ::oGroupBox1:lEnabled:= .F.
  ::oGroupBox4:lEnabled:= .F.
  ::oBrwClientes:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnTopClick( oSender ) CLASS TFormClientes
   ::oSQLClientes:GoTop()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnPreviusClick( oSender ) CLASS TFormClientes
   ::oSQLClientes:Skip(-1)
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNextClick( oSender ) CLASS TFormClientes
  ::oSQLClientes:Skip()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBottomClick( oSender ) CLASS TFormClientes
  ::oSQLClientes:GoBottom()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkDelClick( oSender ) CLASS TFormClientes

  ::oTimerDelete:Stop()
  ::oSQLClientes:Delete()
  ::lBorrar:= .F.
  ::oBVDelete:Hide()
  ::oBtnTop:Show()
  ::oBtnBottom:Show()
  ::oBtnPrevius:Show()
  ::oBtnNext:Show()
  ::oBrwClientes:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesClick( oSender, nKeys, nCol, nRow ) CLASS TFormClientes
   IF ::oSQLClientes:lOnAppend() .OR. ::oSQLClientes:lOnEdit()
      ::oSQLClientes:Cancel()
      ::oBVMenu:lEnabled:= .F.
      ::oGroupBox1:lEnabled:= .F.
      ::oGroupBox4:lEnabled:= .F.
      ::oOptionList1:lEnabled:= .T.
      ::oBrwClientes:oSeek:= ::oLBSeek
      ::oBrwClientes:SetFocus()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelDelClick( oSender ) CLASS TFormClientes

  ::oTimerDelete:Stop()
  IF ::oSQLClientes:lOnAppend() .OR. ::oSQLClientes:lOnEdit()
     ::oSQLClientes:Cancel()
  ENDIF
  ::lBorrar:= .F.
  ::oBVDelete:Hide()
  ::oBtnTop:Show()
  ::oBtnBottom:Show()
  ::oBtnPrevius:Show()
  ::oBtnNext:Show()
  ::oBrwClientes:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD TimerDeleteTimer( oSender ) CLASS TFormClientes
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
METHOD ChkChgPaisChange( oSender ) CLASS TFormClientes
  ::oED_Pais:lEnabled:= !::oED_Pais:lEnabled
  IF ::oED_Pais:lEnabled
     ::oED_Pais:SetFocus(.T.)
  ENDIF
RETURN Nil


//------------------------------------------------------------------------------
METHOD ClearFilter( oSender ) CLASS TFormClientes

  Wait_On("Limpiando filtro por busqueda...","Filter clear" )
  WITH OBJECT ::oSQLClientes
    :oDataSource:= AppData:oMySQLMain
    :cSelect:= "SELECT * FROM cat_clientes ORDER BY nif"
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
METHOD ModImportarSQLite( oSender ) CLASS TFormClientes
  LOCAL cSQLQuery, cCliente,nCliente

  Wait_On("Borrando Clientes de CFDI...","Clientes OG" )
  cSQLQuery:= "DELETE FROM cat_clientes WHERE id_empresa='"+AppData:cIDCompany+"'"
  AppData:oMySQLMain:Execute(cSQLQuery)
  Wait_Off()

  nCliente:= 0
  DBSelectArea( "clientes" ); DBGoTop()
  DO WHILE !Eof()
     IF ! ChkRfc(clientes->RFC)
        DBSelectArea( "clientes" )
        DbSkip()
        LOOP
     ENDIF
     cSQLQuery:= "SELECT nif FROM clientes WHERE "+;
                 "id_empresa='" + AppData:cIdCompany + "' AND " + ;
                 "id_cliente='" + AllTrim(clientes->RFC)+"'"

     cCliente:= AppData:oSQLiteMain:QueryValue( cSQLQuery )
     IF cCliente != NIL
        IF AllTrim(cCliente) = AllTrim(clientes->RFC)
           DBSelectArea( "clientes" )
           DbSkip()
           LOOP
        ENDIF
     ENDIF
     nCliente:= nCliente + 1
     cSQLQuery:= "SELECT id_cliente FROM cat_clientes WHERE "+;
                 "id_empresa='" + AppData:cIdCompany + "' AND " + ;
                 "id_cliente='" + AllTrim(Str(nCliente))+"'"

     cCliente:= AppData:oSQLiteMain:QueryValue( cSQLQuery )
     IF cCliente != NIL
        IF AllTrim(cCliente) == AllTrim(Str(nCliente))
           cCliente:= AllTrim(Str(nCliente)) + "-" + AllTrim(Str(clientes->(RecNo())))
        ELSE
           cCliente:= AllTrim(Str(nCliente))
        ENDIF
     ELSE
        cCliente:= AllTrim(Str(nCliente))
     ENDIF
     ::oSQLClientes:AddNew()
     ::oSQLClientes:id_empresa:= AppData:cIdCompany
     ::oSQLClientes:id_cliente:= cCliente
     ::oSQLClientes:nombre_cliente:= hb_oemtoansi( AllTrim(clientes->NOMBRE)) + " "+;
                                     hb_oemtoansi( AllTrim(clientes->NOMBRE1) )
     ::oSQLClientes:nif        := clientes->RFC
     ::oSQLClientes:domicilio  := clientes->CALLE
     ::oSQLClientes:no_exterior:= clientes->NUM_EXT
     ::oSQLClientes:no_interior:= clientes->NUM_INT
     ::oSQLClientes:colonia    := clientes->COLONIA
     ::oSQLClientes:cod_postal := clientes->CP
     ::oSQLClientes:localidad  := clientes->LOCALIDAD
     ::oSQLClientes:municipio  := clientes->MUNICIPIO
     ::oSQLClientes:estado     := clientes->ESTADO
     ::oSQLClientes:pais       := clientes->PAIS
     ::oSQLClientes:municipio  := clientes->MUNICIPIO
     IF !Empty( AllTrim(clientes->EMAIL) )
        ::oSQLClientes:email:= AllTrim(clientes->EMAIL)
     ENDIF
     ::oSQLClientes:Update()
     DBSelectArea( "clientes" ); DBSkip()
  ENDDO
  clientes->( DBCloseArea() )

RETURN Nil

//------------------------------------------------------------------------------
