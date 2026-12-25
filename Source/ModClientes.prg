/*
 * Proyecto: CFDI_OREGANO40
 * Fichero: ModClientes.prg
 * Descripción:
 * Autor:
 * Fecha: 12/12/2021
 */

#include "Xailer.ch"

CLASS TFormModClientes FROM TForm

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
   COMPONENT oSQLEmpresas
   COMPONENT oBtnReturn
   COMPONENT oBtnAddCustom
   COMPONENT oBtnEditCustom
   COMPONENT oBtnDelCustom
   COMPONENT oBtnFindCustom
   COMPONENT oBevel15
   COMPONENT oED_Regimen
   COMPONENT oLabel68
   COMPONENT oTF_Clientes
   COMPONENT oTFP_Browse
   COMPONENT oTFP_Datos
   COMPONENT oBrwClientes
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
   COMPONENT oBrwSaldos
   COMPONENT oBevel18
   COMPONENT oBrwDetalleSaldo
   COMPONENT oBevel19
   COMPONENT oLabel72
   COMPONENT oDbEditMod1
   COMPONENT oBtnProcesar
   COMPONENT oNE_RfcCliente
   COMPONENT oNE_NombreCliente
   COMPONENT oNE_ClaveCliente
   COMPONENT oLabel73
   COMPONENT oBevel20
   COMPONENT oLB_NombreVendedor
   COMPONENT oED_Vendedor

   METHOD CreateForm()
   METHOD CreateDataSource( oSender )
   METHOD BtnSaveClick( oSender )
   METHOD BtnCancelClick( oSender )
   METHOD FormInitialize( oSender )
   METHOD BtnReturnClick( oSender )
   METHOD BtnAddCustomClick( oSender )
   METHOD ED_RegimenBtnClick( oSender, nX, nY )
   METHOD ED_UsoCFDIBtnClick( oSender, nX, nY )
   METHOD ED_RegimenExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD BrwClientesDblClick( oSender, nKeys, nCol, nRow )
   METHOD BtnEditCustomClick( oSender )
   METHOD FormShow( oSender )
   METHOD BtnDelCustomClick( oSender )
   METHOD ED_RFCExit( oSender, oNextCtl )
   METHOD BtnFindCustomClick( oSender )
   METHOD BtnTodosClick( oSender )
   METHOD TF_ClientesChange( oSender, nIndex, nFromTab )
   METHOD TF_ClientesClick( oSender, nIndex, nX, nY )
   METHOD ED_VendedorBtnClick( oSender, Value )
   METHOD ED_VendedorExit( oSender, oNextCtl )
   METHOD FormClose( oSender, @lClose )
   METHOD BtnProcesarClick( oSender )

ENDCLASS

#include "ModClientes.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormModClientes

  Wait_On("Abriendo Catalogo de clientes..","Oregano CFDI")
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
          AvisoGrande( "ERROR: NO ES POSIBLE ABRIR ARCHIVO DE CLIENTES", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END
  ::oTFP_Datos:lEnabled:= .F.
  ::oTF_Clientes:nIndex:= 1
  ::oBrwClientes:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormModClientes
  LOCAL cSQLQuery

  Wait_Off()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CreateDataSource( oSender ) CLASS TFormModClientes
  oSender:oDataSet:= ::oSQLClientes
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveClick( oSender ) CLASS TFormModClientes
  LOCAL cPrecio,cSQLQuery,cValor

  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='" + ::oED_Regimen:value + "'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  IF cValor=NIL
     AvisoGrande( "EL REGIMEN FISCAL NO ES VALIDO.. POR FAVOR VERIFIQUE","Oregano CFI")
     ::oED_Regimen:SetFocus()
     RETURN .F.
  ENDIF

  cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='" + ::oED_UsoCFDI:value + "'"
  cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  IF cValor=NIL
     AvisoGrande( "EL USO DEL CFDI NO ES VALIDO.. POR FAVOR VERIFIQUE","Oregano CFI")
     ::oED_UsoCFDI:SetFocus()
     RETURN .F.
  ENDIF

  IF ::oSQLClientes:lOnAppend()
     ::oSQLClientes:id_empresa:= AppData:cIDCompany
     ::oSQLClientes:id_cliente:= nLastClientes()
     ::oClave:Value:= ::oSQLClientes:id_cliente
  ENDIF

  ::oSQLClientes:precio:= AllTrim(::oCbxPrecio:cText)
  ::oSQLClientes:Update()
  ::oBtnAddCustom:lEnabled:= .T.
  ::oBtnEditCustom:lEnabled:= .T.
  ::oBtnDelCustom:lEnabled:= .T.
  ::oBtnFindCustom:lEnabled:= .T.
  ::oTFP_Datos:lEnabled:= .F.
  ::oTF_Clientes:nIndex:= 1
  ::oBrwClientes:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelClick( oSender ) CLASS TFormModClientes

  IF ::oSQLClientes:lOnAppend() .OR. ::oSQLClientes:lOnEdit()
     ::oSQLClientes:Cancel()
  ENDIF
  ::oBtnAddCustom:lEnabled:= .T.
  ::oBtnEditCustom:lEnabled:= .T.
  ::oBtnDelCustom:lEnabled:= .T.
  ::oBtnFindCustom:lEnabled:= .T.
  ::oTFP_Datos:lEnabled:= .F.
  ::oTF_Clientes:nIndex:= 1
  ::oBrwClientes:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnReturnClick( oSender ) CLASS TFormModClientes

 ::Close()
 ::End()
 ::oParent:oTabsMenu:lEnabled:= .T.
 ::oParent:oTabsMenu:Show()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddCustomClick( oSender ) CLASS TFormModClientes

  ::oBtnAddCustom:lEnabled:= .F.
  ::oBtnEditCustom:lEnabled:= .F.
  ::oBtnDelCustom:lEnabled:= .F.
  ::oBtnFindCustom:lEnabled:= .F.

  ::oSQLClientes:AddNew()
  ::oTFP_Datos:lEnabled:= .T.
  ::oTF_Clientes:nIndex:= 2

  ::oClave:Value:= nLastClientes()
  ::oED_RFC:lEnabled:= .T.
  ::oED_RFC:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenBtnClick( oSender, nX, nY ) CLASS TFormModClientes
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_regimenfiscal ORDER BY id_regimen"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:= "REGIMEN_FISCAL"
  oCata:cText:= "Catálogo Régimen Fiscal"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_regimen"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_regimen"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_Regimen:Value:= oCata:cID_Codigo
     ::oLB_NombreRegimen:cText := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF
  oSender:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormModClientes
  LOCAL cSQLQuery,cRegimenReceptor

  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='" + ::oED_Regimen:value + "'"
  cRegimenReceptor:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cRegimenReceptor=NIL
     cRegimenReceptor:= ""
  ENDIF
  ::oLB_NombreRegimen:cText:= cRegimenReceptor

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIBtnClick( oSender, nX, nY ) CLASS TFormModClientes
  LOCAL cSQLQuery,oCata,oSQLTabla

  cSQLQuery:= "SELECT * FROM cat_usocfdi_sat ORDER BY id_usocfdi"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:= "USO_CFDI"
  oCata:cText:= "Catálogo Usos de CFDI"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_usocfdi"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_usocfdi"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_UsoCFDI:Value:= oCata:cID_Codigo
     ::oLB_UsoDeCFDI:cText := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF
  oSender:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormModClientes
  LOCAL cSQLQuery,cUsoCFDI

  cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='" + ::oED_UsoCFDI:value + "'"
  cUsoCFDI:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cUsoCFDI=NIL
     cUsoCFDI:= ""
  ENDIF
  ::oLB_UsoDeCFDI:cText:= cUsoCFDI

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwClientesDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormModClientes
  LOCAL cSQLQuery

  ::oBtnAddCustom:lEnabled:= .F.
  ::oBtnEditCustom:lEnabled:= .F.
  ::oBtnDelCustom:lEnabled:= .F.
  ::oBtnFindCustom:lEnabled:= .F.

  ::oTFP_Datos:lEnabled:= .T.
  ::oTF_Clientes:nIndex:= 2

  IF ::oSQLClientes:USO_CFDI!=NIL .OR. !Empty(::oSQLClientes:USO_CFDI)
     cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
                 "id_usocfdi='"+::oSQLClientes:USO_CFDI+"'"
     ::oLB_UsoDeCFDI:cText:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  ENDIF
  IF ::oSQLClientes:regimen_fiscal!=NIL .OR. !Empty(::oSQLClientes:regimen_fiscal)
     cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                   "id_regimen='"+::oSQLClientes:regimen_fiscal+"'"
     ::oLB_NombreRegimen:cText:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  ENDIF

  ::oSQLClientes:Edit()
  ::oClave:Value:= ::oSQLClientes:id_cliente
  ::oED_RFC:lEnabled:= .F.
  ::oED_Nombre:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditCustomClick( oSender ) CLASS TFormModClientes
  LOCAL cSQLQuery

  ::oBtnAddCustom:lEnabled:= .F.
  ::oBtnEditCustom:lEnabled:= .F.
  ::oBtnDelCustom:lEnabled:= .F.
  ::oBtnFindCustom:lEnabled:= .F.

  ::oTFP_Datos:lEnabled:= .T.
  ::oTF_Clientes:nIndex:= 2

  IF ::oSQLClientes:USO_CFDI!=NIL .OR. !Empty(::oSQLClientes:USO_CFDI)
     cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
                 "id_usocfdi='"+::oSQLClientes:USO_CFDI+"'"
     ::oLB_UsoDeCFDI:cText:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  ENDIF
  IF ::oSQLClientes:regimen_fiscal!=NIL .OR. !Empty(::oSQLClientes:regimen_fiscal)
     cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                   "id_regimen='"+::oSQLClientes:regimen_fiscal+"'"
     ::oLB_NombreRegimen:cText:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  ENDIF

  ::oSQLClientes:Edit()
  ::oClave:Value:= ::oSQLClientes:id_cliente
  ::oED_RFC:lEnabled:= .F.
  ::oED_Nombre:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnDelCustomClick( oSender ) CLASS TFormModClientes

  IF PreguntaGrandeNo("Está seguro de Eliminar/Borrar del catálogo"+CRLF+"el cliente seleccionado.."+CRLF+;
              ::oSQLClientes:NIF + "  " + ::oSQLClientes:NOMBRE_CLIENTE,"Oregano CFDI")
     ::oSQLClientes:Delete()
  ENDIF
  ::oBrwClientes:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RFCExit( oSender, oNextCtl ) CLASS TFormModClientes
  LOCAL cSQLQuery,oSQLCliente,cRFC,cChar,nLenRFC,nMes,nDia

  IF ( oNextCtl == ::oBtnCancel ) .OR. ;
     ( oNextCtl == ::oTFP_Browse ) .OR. ;
     ( oNextCtl == ::oBtnReturn )
     RETURN .T.
  ENDIF
  IF Empty(AllTrim( oSender:value ))
     oSender:SetFocus()
     RETURN .F.
  ENDIF
  nLenRFC:= Len( AllTrim(oSender:value) )
  cRFC   := AllTrim(oSender:value )
  DO CASE
     CASE cRFC == "XAXX010101000"
     CASE nLenRFC == 13
          FOR EACH cChar IN cRFC
              IF cChar:__EnumIndex() < 5
                 IF !HB_IsChar( cChar )
                     AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                     oSender:SetFocus()
                     RETURN .F.
                 ENDIF
              ENDIF
          NEXT
          nMes:= SubStr( cRFC, 7, 2 )
          IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
             AvisoGrande( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 7, 2 ) )
             oSender:SetFocus()
             RETURN .F.
          ENDIF
          nDia:= SubStr( cRFC, 9, 2 )
          IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
             AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 9, 2 ) )
             oSender:SetFocus()
             RETURN .F.
          ENDIF
    CASE nLenRFC == 12
          FOR EACH cChar IN cRFC
              IF cChar:__EnumIndex() < 4
                 IF !HB_IsChar( cChar )
                     AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                     oSender:SetFocus()
                     RETURN .F.
                 ENDIF
              ENDIF
          NEXT
          nMes:= SubStr( cRFC, 6, 2 )
          IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
             AvisoGrande( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 6, 2 ) )
             oSender:SetFocus()
             RETURN .F.
          ENDIF
          nDia:= SubStr( cRFC, 8, 2 )
          IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
             AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 8, 2 ) )
             oSender:SetFocus()
             ::lRfcOk:= .F.
             RETURN .F.
          ENDIF
  ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnFindCustomClick( oSender ) CLASS TFormModClientes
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
                     AvisoGrande( "ERROR: No es posible abrir el catalogo de Clientes", "Error de conexion.." )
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
METHOD BtnTodosClick( oSender ) CLASS TFormModClientes

  Wait_On("Limpiando filtro por busqueda...","Filter clear" )
  WITH OBJECT ::oSQLClientes
    :oDataSource:= AppData:oMySQLMain
    :cSelect:= "SELECT * FROM cat_clientes ORDER BY nif"
    :Close()
    :lOpen:= .T.
    IF !:lOpen
       Wait_Off()
       AvisoGrande( "ERROR: NO ES POSIBLE ABRIR ARCHIVO DE CLIENTES", "Error de conexion.." )
       ::Close()
       RETURN NIL
    ENDIF
  END
  Wait_Off()
  ::oBrwClientes:Refresh()
  ::oBrwClientes:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
FUNCTION nLastClientes()
  LOCAL cSQLQuery,cID_Cliente,nRecNo,oRecNo,cNewCliente,aClientes,nScan
  LOCAL lExiste,aCustom,nResult,cLastID,lHayNumero,nChar

  Wait_On("Obteniendo clave consecutivo del cliente...","CFDI Oregano-Gourmet" )
  nResult:= MySQLPingSesionBD()
  IF AppData:oDSOreGTouch!=NIL
     IF AppData:oDSOreGTouch:cHost!=NIL
        IF AppData:oMySQLMain:cHost!=AppData:oDSOreGTouch:cHost
           nResult:= MYSQL_PING( AppData:oDSOreGTouch:Handle )
        ENDIF
     ENDIF
  ENDIF
  IF nResult!=0
     Wait_Off()
     AvisoGrande( "La conexión con el Sevidor MySQL se perdio..", "SoftAdmin" )
     RETURN .F.
  ENDIF
  nRecNo:= 0
  cSQLQuery:= "SELECT MAX(id_cliente) AS id FROM cat_clientes ORDER BY id_cliente"
  cLastID:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  lHayNumero:= .F.
  IF cLastID==NIL
     Wait_Off()
     cID_Cliente:= "CTE00001"
     RETURN cID_Cliente
  ENDIF
  IF SubStr(cLastID,1,3)=="CTE"
     nRecNo:= SubStr( cLastID, 4 )
     nRecNo:= Val( nRecNo )
     cID_Cliente:= "CTE" + StrZero( nRecNo+1, 5 )
  ELSE
     cSQLQuery:= "SELECT COUNT(*) FROM cat_clientes"
     cLastID:= AppData:oMySQLMain:QueryValue( cSQLQuery )
     nRecNo:= cLastID
     DO WHILE .T.
        ++nRecNo
        cID_Cliente:= "CTE" + StrZero( nRecNo, 5 )
        cSQLQuery:= "SELECT id_empresa,id_cliente FROM cat_clientes WHERE "+;
                    "id_empresa='"+ AppData:cIdCompany + "' AND "+;
                    "id_cliente='"+ cID_Cliente+"'"
        oRecNo:= AppData:oMySQLMain:Query( cSQLQuery )
        oRecNo:Open()
        IF oRecNo:RecCount()==0
           cSQLQuery:= "SELECT id_empresa,id_cliente FROM cat_clientes WHERE "+;
                       "id_cliente='"+ cID_Cliente+"'"
           oRecNo:= AppData:oMySQLMain:Query( cSQLQuery )
           oRecNo:nCursorLocation:= adUseClient
           oRecNo:nCursorType:= adOpenDynamic
           oRecNo:nLockType:= adLockOptimistic
           oRecNo:Open()
           IF oRecNo:RecCount()==0
              EXIT
           ENDIF
        ENDIF
     ENDDO
  ENDIF
  Wait_Off()
  RETURN cID_Cliente

//------------------------------------------------------------------------------
METHOD TF_ClientesChange( oSender, nIndex, nFromTab ) CLASS TFormModClientes

RETURN Nil

//------------------------------------------------------------------------------
METHOD TF_ClientesClick( oSender, nIndex, nX, nY ) CLASS TFormModClientes

  IF nIndex==1
     IF ::oSQLClientes:lOnAppend() .OR. ::oSQLClientes:lOnEdit()
        ::oSQLClientes:Cancel()
     ENDIF
     ::oBtnAddCustom:lEnabled:= .T.
     ::oBtnEditCustom:lEnabled:= .T.
     ::oBtnDelCustom:lEnabled:= .T.
     ::oBtnFindCustom:lEnabled:= .T.
     ::oTFP_Datos:lEnabled:= .F.
     ::oTF_Clientes:nIndex:= 1
     ::oBrwClientes:SetFocus(.T.)
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_VendedorBtnClick( oSender, Value ) CLASS TFormModClientes

   ::oLB_NombreVendedor:cText:= ""
   WITH OBJECT TFormHlpEmpleados():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_Empleado
          ::oLB_NombreVendedor:cText:= :cNAME_Empleado
       ENDIF
   END WITH
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_VendedorExit( oSender, oNextCtl ) CLASS TFormModClientes
   LOCAL cSQLQuery, cNombre

   ::oLB_NombreVendedor:cText:= ""
   IF !Empty(oSender:value)
      cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados WHERE "+;
                  "id_empleado='"+AllTrim(oSender:value)+"'"
      cNombre:= AppData:oMySQLMain:QueryValue(cSQLQuery)
      IF cNombre==NIL .OR. Empty(cNombre)
         cNombre:= "NO EXISTE VENDEDOR EN EL CATALOGO"
         IF !PreguntaGrande(cNombre,"Oregano-SoftWare")
            RETURN .F.
         ENDIF
      ENDIF
      ::oLB_NombreVendedor:cText:= cNombre
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormModClientes

 ::End()
 ::oParent:oTabsMenu:lEnabled:= .T.
 ::oParent:oTabsMenu:Show()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnProcesarClick( oSender ) CLASS TFormModClientes

   WITH OBJECT TFormEnvioDeCorreo():New(Self)
        :ShowModal()
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
