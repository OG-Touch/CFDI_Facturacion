/*
 * Proyecto: FacturaCFDI
 * Fichero: AbcSucursales.prg
 * Descripción:
 * Autor:
 * Fecha: 11/29/13
 */

#include "Xailer.ch"

CLASS TFormSucursales FROM TForm


   COMPONENT oBevel1
   COMPONENT oFolder
   COMPONENT oFolderPage1
   COMPONENT oFolderPage2
   COMPONENT oGroupBox1

   COMPONENT oGroupBox2
   COMPONENT oSQLEmpresas
   COMPONENT oFolderPage3
   COMPONENT oGroupBox3
   COMPONENT oPathPDF

   COMPONENT oFileCER
   COMPONENT oFileKEY
   COMPONENT oPathXML
   COMPONENT oBrwForFolderXML
   COMPONENT oBrwForFolderPDF
   COMPONENT oBrwForFolderSQLite
   COMPONENT oFileOpenImageDlg
   COMPONENT oChooseColorDlg
   COMPONENT oFileOpenCER
   COMPONENT oFileOpenKEY
   COMPONENT oBrowseForFolderDBF
   COMPONENT oBrowseForFolderNTX
   COMPONENT oFolderPage4
   COMPONENT oGroupBox4
   COMPONENT oLabel45
   COMPONENT oSMTP_Server
   COMPONENT oLabel46
   COMPONENT oSMTP_Port
   COMPONENT oEmailUser
   COMPONENT oSMTP_UserName
   COMPONENT oLabel47
   COMPONENT oSMTP_Password

   COMPONENT oGroupBox5
   COMPONENT oDBMemo2
   COMPONENT oSplitter1
   COMPONENT oOptionList1
   COMPONENT oED_StringADS
   COMPONENT oCbxServerADS
   COMPONENT oGroupBox6
   COMPONENT oGroupBox7
   COMPONENT oRM_Auntenticar
   COMPONENT oRM_SSL
   COMPONENT oBevel4
   COMPONENT oBV_Titulo
   COMPONENT oLabel65
   COMPONENT oLB_NombreEmpresa
   COMPONENT oBevel5
   COMPONENT oBevel2
   COMPONENT oBtnTop
   COMPONENT oBtnPrevius
   COMPONENT oBtnNext
   COMPONENT oBtnBottom
   COMPONENT oBVMenu
   COMPONENT oBtnSave
   COMPONENT oBtnCancel
   COMPONENT oPath_DBFSIA
   COMPONENT oPath_NtxSIA
   COMPONENT oCHK_Password
   COMPONENT oBevel6
   COMPONENT oLabel37
   COMPONENT oLabel54
   COMPONENT oLabel59
   COMPONENT oLabel58
   COMPONENT oLabel71
   COMPONENT oLabel41
   COMPONENT oLabel42
   COMPONENT oLabel61
   COMPONENT oLabel62
   COMPONENT oLabel43
   COMPONENT oLabel44
   COMPONENT oBevel7
   COMPONENT oEditFolios
   COMPONENT oLabel63
   COMPONENT oDBMaskEdit1
   COMPONENT oBevel8
   COMPONENT oFoliosPedidos
   COMPONENT oBevel9
   COMPONENT oCbxTipoFactura
   COMPONENT oBevel10
   COMPONENT oCbxMetodoPago
   COMPONENT oBevel12
   COMPONENT oCbxPedirFecha
   COMPONENT oChkGoogle
   COMPONENT oLabel76
   COMPONENT oDBMemo3
   COMPONENT oDBMemo4
   COMPONENT oDBMemo5
   COMPONENT oLabel77
   COMPONENT oLabel78
   COMPONENT oBevel13
   COMPONENT oLabel8
   COMPONENT oLabel1
   COMPONENT oLabel51
   COMPONENT oLabel2
   COMPONENT oLabel4
   COMPONENT oLabel72
   COMPONENT oLabel73
   COMPONENT oLabel74
   COMPONENT oLabel27
   COMPONENT oLabel7
   COMPONENT oLabel55
   COMPONENT oLabel30
   COMPONENT oLabel52
   COMPONENT oLabel69
   COMPONENT oLabel70
   COMPONENT oLabel75
   COMPONENT oBevel14
   COMPONENT oID_Empresa
   COMPONENT oBevel15
   COMPONENT oNombre
   COMPONENT oBevel16
   COMPONENT oComercial
   COMPONENT oBevel17
   COMPONENT oRFC
   COMPONENT oBevel18
   COMPONENT oCalle
   COMPONENT oBevel19
   COMPONENT oED_Colonia
   COMPONENT oBevel20
   COMPONENT oED_Municipio
   COMPONENT oBevel21
   COMPONENT oED_Estado
   COMPONENT oBevel22
   COMPONENT oPais
   COMPONENT oNE_Pais
   COMPONENT oBevel23
   COMPONENT oTelefono1
   COMPONENT oTelefono2
   COMPONENT oBevel24
   COMPONENT oEmail
   COMPONENT oBevel25
   COMPONENT oEditISR
   COMPONENT oLabel53
   COMPONENT oEditIvaRetenido
   COMPONENT oBevel26
   COMPONENT oEditIVA
   COMPONENT oLabel50
   COMPONENT oEditISH
   COMPONENT oBevel27
   COMPONENT oED_NoProveedor
   COMPONENT oBevel28
   COMPONENT oED_GLN
   COMPONENT oBevel29
   COMPONENT oED_NoPredial
   COMPONENT oLabel79
   COMPONENT oBevel30
   COMPONENT oED_Sucursal
   COMPONENT oBevel31
   COMPONENT oLabel31
   COMPONENT oLabel32
   COMPONENT oLabel33
   COMPONENT oLabel35
   COMPONENT oLabel36
   COMPONENT oLabel67
   COMPONENT oLabel66
   COMPONENT oBevel32
   COMPONENT oPassword
   COMPONENT oCheckbox1
   COMPONENT oBevel33
   COMPONENT oSerieFactura
   COMPONENT oBevel34
   COMPONENT oBevel35
   COMPONENT oED_LugarExpedicion
   COMPONENT oBevel36
   COMPONENT oED_UsoCFDI
   COMPONENT oNE_UsoCFDI
   COMPONENT oED_PathLogoLocal
   COMPONENT oLabel80
   COMPONENT oLabel81
   COMPONENT oED_PathLogoCloud
   COMPONENT oLabel82
   COMPONENT oCbxPropinas
   COMPONENT oLabel83
   COMPONENT oCbxComision
   COMPONENT oLabel84
   COMPONENT oCbxPapelRolloCarta
   COMPONENT oLabel85
   COMPONENT oCbxCambiarFormaPago
   COMPONENT oLabel86
   COMPONENT oCbxFacturaManual
   COMPONENT oLabel87
   COMPONENT oBevel37
   COMPONENT oED_CodPos
   COMPONENT oLabel88
   COMPONENT oBevel38
   COMPONENT oDBComboBox2
   COMPONENT oED_Regimen
   COMPONENT oNE_RegimenReceptor
   COMPONENT oED_KeyFacturalo
   COMPONENT oLabel89
   COMPONENT oED_Token

   METHOD CreateForm()
   METHOD FileCERBtnClick( oSender, Value )
   METHOD FileKEYBtnClick( oSender, Value )
   METHOD FormInitialize( oSender )
   METHOD AddEmpresas( oSender )
   METHOD EditEmpresa( oSender )
   METHOD PathXMLBtnClick( oSender, Value )
   METHOD PathPDFBtnClick( oSender, Value )

   METHOD CerrarVentana( oSender )
   METHOD FormShow( oSender )
   METHOD BtnTopClick( oSender )
   METHOD BtnPreviusClick( oSender )
   METHOD BtnNextClick( oSender )
   METHOD BtnBottomClick( oSender )
   METHOD BtnSaveClick( oSender )
   METHOD BtnCancelClick( oSender )
   METHOD FormClose( oSender, @lClose )
   METHOD Path_DBFSIABtnClick( oSender, Value )
   METHOD Path_NtxSIABtnClick( oSender, Value )
   METHOD CHK_PasswordChange( oSender )
   METHOD ChkGoogleChange( oSender )
   METHOD Checkbox1Change( oSender )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD ED_PathLogoLocalBtnClick( oSender, Value )
   METHOD ED_CodPosExit( oSender, oNextCtl )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD ED_RegimenExit( oSender, oNextCtl )
   METHOD DBComboBox2Change( oSender, nIndex, nOldIndex )
   METHOD DBComboBox2Exit( oSender, oNextCtl )

ENDCLASS

#include "AbcSucursales.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormSucursales
  LOCAL cSQLQuery,aEstados,aRegimen,cFieldName

  Wait_On()
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='leyenda' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cFieldName:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cFieldName=NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN leyenda VARCHAR(100) " +;
                 "AFTER rvoe"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='banco_deposito' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cFieldName:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cFieldName=NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN banco_deposito VARCHAR(100) " +;
                 "AFTER leyenda"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF
  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='campos_leyenda' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cFieldName:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cFieldName=NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN campos_leyenda VARCHAR(100) " +;
                 "AFTER banco_deposito"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  cSQLQuery:= "SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS "+ ;
              "WHERE COLUMN_NAME='valores_leyenda' AND "+;
              "TABLE_NAME='cat_empresas' AND "+;
              "TABLE_SCHEMA='"+AppData:oMySQLMain:cDataBase+"'"
  cFieldName:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cFieldName=NIL
     cSQLQuery:= "ALTER TABLE cat_empresas "+ ;
                 "ADD COLUMN valores_leyenda VARCHAR(100) " +;
                 "AFTER campos_leyenda"
      AppData:oMySQLMain:Execute( cSQLQuery )
  ENDIF

  WITH OBJECT ::oSQLEmpresas
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM cat_empresas"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          MsgStop( "ERROR: No es posible abrir el archivo de empresas", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END
  ::oSQLEmpresas:GoTop()
  WITH OBJECT ::oCbxPedirFecha
       :aItems:= {"Si", "No" }
       :aItemsBound:= {"S","N"}
  END WITH
  WITH OBJECT ::oCbxMetodoPago
        :aItems := {"01 Efectivo", ;
                    "02 Cheque nominativo", ;
                    "03 Transferencia electrónica de fondos", ;
                    "04 Tarjeta de crédito", ;
                    "05 Monedero electrónico", ;
                    "06 Dinero electrónico", ;
                    "08 Vales de despensa", ;
                    "12 Dación en pago", ;
                    "13 Pago por subrogación", ;
                    "14 Pago por consignación", ;
                    "15 Condonación", ;
                    "17 Compensación", ;
                    "23 Novación", ;
                    "24 Confusión", ;
                    "25 Remisión de deuda", ;
                    "26 Prescripción o caducidad", ;
                    "27 A satisfacción del acreedor", ;
                    "28 Tarjeta de débito", ;
                    "29 Tarjeta de servicios", ;
                    "99 Por definir"}
      :aItemsBound :={ "01", ;
                       "02", ;
                       "03", ;
                       "04", ;
                       "05", ;
                       "06", ;
                       "08", ;
                       "12", ;
                       "13", ;
                       "14", ;
                       "15", ;
                       "17", ;
                       "23", ;
                       "24", ;
                       "25", ;
                       "26", ;
                       "27", ;
                       "28", ;
                       "29", ;
                       "99"}
  END WITH
  WITH OBJECT ::oCbxTipoFactura
      :aItems:= { "Oregano Touch", ;
                  "Oregano Gourmet", ;
                  "Sistemas SIA", ;
                  "Frutas y Legumbres", ;
                  "Normal directa", ;
                  "Ventas por Pedidos", ;
                  "Hoteles", ;
                  "Arrendamientos", ;
                  "Servicios médicos", ;
                  "Recibos de Honorarios", ;
                  "Laboratorios o Clinicas" }
      :aItemsBound:= { "OT", ;
                       "OG", ;
                       "SIA", ;
                       "ROZEP", ;
                       "GEN", ;
                       "Pedidos", ;
                       "Hoteles", ;
                       "BUDGET", ;
                       "Medicos", ;
                       "Honorarios", ;
                       "SOS" }
  END WITH
  WITH OBJECT ::oCbxServerADS
       :aItems:= { "ADS_LOCAL_SERVER", "ADS_REMOTE_SERVER", "ADS_AIS_SERVER" }
       :aItemsBound:= { "1", "2", "4" }
  END WITH
  WITH OBJECT ::oCbxPropinas
       :aItems:= {"SI", "NO" }
       :aItemsBound:= {"SI", "NO" }
       // :Value:= ::oSQLCajas:reaperturar_mesas
  END WITH
  WITH OBJECT ::oCbxFacturaManual
       :aItems:= {"SI", "NO" }
       :aItemsBound:= {"SI", "NO" }
       // :Value:= ::oSQLCajas:reaperturar_mesas
  END WITH
  WITH OBJECT ::oCbxComision
       :aItems:= {"SI", "NO" }
       :aItemsBound:= {"SI", "NO" }
       // :Value:= ::oSQLCajas:prn_bilingue
  END WITH
  WITH OBJECT ::oCbxPapelRolloCarta
       :aItems:= {"Rollo", "Carta" }
       :aItemsBound:= {"Rollo", "Carta" }
       // :Value:= ::oSQLCajas:prn_bilingue
  END WITH

  Wait_Off()
  ::oBVMenu:lEnabled:= .F.
  ::oGroupBox1:lEnabled:= .F.
  ::oGroupBox2:lEnabled:= .F.
  ::oGroupBox3:lEnabled:= .F.
  ::oGroupBox4:lEnabled:= .F.
  ::oFolder:nIndex:= 1

RETURN Nil

//------------------------------------------------------------------------------
METHOD FileCERBtnClick( oSender, Value ) CLASS TFormSucursales

   WITH OBJECT ::oFileOpenCER
        :cInitialDir:= GetFolderPersonal()
        :cFilter:= "Certificado Digital de SAT (*.cer)|*.cer|"
        IF :Run()
           ::oFileCER:Value:= :cFileName
           ::oSQLEmpresas:file_cer:= ::oFileCER:Value
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD FileKEYBtnClick( oSender, Value ) CLASS TFormSucursales

   WITH OBJECT ::oFileOpenKEY
        :cInitialDir:= GetFolderPersonal()
        :cFilter    := "Llave de Certificado Digital de SAT (*.key)|*.key|"
        IF :Run()
           ::oFileKEY:Value:= :cFileName
           ::oSQLEmpresas:file_key:= ::oFileKEY:Value
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD AddEmpresas( oSender ) CLASS TFormSucursales

   ::oGroupBox1:lEnabled:= .T.
   ::oGroupBox2:lEnabled:= .T.
   ::oGroupBox3:lEnabled:= .T.
   ::oGroupBox4:lEnabled:= .T.
   ::oBVMenu:lEnabled:= .T.
   ::oSQLEmpresas:AddNew()
   ::oID_Empresa:SetFocus()
   ::oBVMenu:lEnabled:= .T.
   ::oED_StringADS:Value:= "" // "\\el_nombre_del_host.no-ip.net:2001:D:\OreganoGourmet\DataRemote\OreganoGourmet.add"

RETURN Nil

//------------------------------------------------------------------------------
METHOD EditEmpresa( oSender ) CLASS TFormSucursales

   ::oGroupBox1:lEnabled:= .T.
   ::oGroupBox2:lEnabled:= .T.
   ::oGroupBox3:lEnabled:= .T.
   ::oGroupBox4:lEnabled:= .T.
   ::oBVMenu:lEnabled:= .T.
   ::oID_Empresa:lEnabled:= .F.
   ::oSQLEmpresas:Edit()
   ::oFolder:aItems[ ::oFolder:nIndex ]:SetFocus()
   // ::oNombre:SetFocus()
   ::oSQLEmpresas:pais:= "MEX"
   ::oBVMenu:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD PathXMLBtnClick( oSender, Value ) CLASS TFormSucursales

   WITH OBJECT ::oBrwForFolderXML
        :cRoot:= GetFolderPersonal()
        IF :Run()
           oSender:Value:= :cRoot
           ::oSQLEmpresas:PATH_FILEXML:= oSender:Value
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD PathPDFBtnClick( oSender, Value ) CLASS TFormSucursales

   WITH OBJECT ::oBrwForFolderPDF
        :cRoot:= GetFolderPersonal()
        IF :Run()
           oSender:Value:= :cRoot
           ::oSQLEmpresas:PATH_FILEPDF:= oSender:Value
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD CerrarVentana( oSender ) CLASS TFormSucursales
   ::Close()
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormSucursales
  LOCAL nn

  FOR nn:=1 TO Len(::oCbxMetodoPago:aItemsBound)
      IF ::oSQLEmpresas:FORMA_PAGO!=NIL
         IF ::oCbxMetodoPago:aItemsBound[nn]==AllTrim(::oSQLEmpresas:FORMA_PAGO)
            ::oCbxMetodoPago:nIndex:= nn
         ENDIF
      ENDIF
  NEXT
  ::oLB_NombreEmpresa:cText:= ::oSQLEmpresas:NOMBRE_COMERCIAL
  IF ::oSQLEmpresas:TIPO_FACTURA!=NIL
     ::oCbxTipoFactura:value:= AllTrim(::oSQLEmpresas:TIPO_FACTURA)
  ENDIF
  ::oCbxServerADS:Value:= ::oSQLEmpresas:ADS_SERVERTYPE
  ::oCbxComision:Value:= ::oSQLEmpresas:facturar_comision
  ::oCbxPropinas:Value:= ::oSQLEmpresas:facturar_propinas
  ::oCbxFacturaManual:Value:= ::oSQLEmpresas:factura_manual
  ::oCbxPapelRolloCarta:Value:= ::oSQLEmpresas:tipo_papel
  ::oFileCER:Value:= ::oSQLEmpresas:FILE_CER
  ::oFileKEY:Value:= ::oSQLEmpresas:FILE_KEY

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnTopClick( oSender ) CLASS TFormSucursales

  ::oSQLEmpresas:GoTop()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnPreviusClick( oSender ) CLASS TFormSucursales

  IF ! ::oSQLEmpresas:Bof()
     ::oSQLEmpresas:Skip(-1)
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD BtnNextClick( oSender ) CLASS TFormSucursales

  ::oSQLEmpresas:Skip()
  IF ::oSQLEmpresas:Eof()
     ::oSQLEmpresas:Skip(-1)
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBottomClick( oSender ) CLASS TFormSucursales

   ::oSQLEmpresas:GoBottom()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveClick( oSender ) CLASS TFormSucursales
  LOCAL cNameDir, cDirXML, cDirPDF, xDirTMP, cMES_ANIO, cDirTMP

  cMES_ANIO:= Upper( CMonth( Date() ) ) + "_" + ;
              StrZero( YEAR( Date() ), 4 )

  IF ::oSQLEmpresas:lOnAppend() .OR. ::oSQLEmpresas:lOnEdit()
     ::oSQLEmpresas:Update()

     cNameDir:= Application:cDirectory + "EMPRESAS"
     IF !hb_DirExists( cNameDir )
        MAKEDIR( cNameDir )
     ENDIF

     IF ( ::oSQLEmpresas:PATH_DBF == NIL ) .OR. AllTrim( ::oSQLEmpresas:PATH_DBF )

     ENDIF

     cNameDir:= cNameDir + "\" + AllTrim( ::oSQLEmpresas:NIF )
     IF !hb_DirExists( cNameDir )
        MAKEDIR( cNameDir )
     ENDIF

     cDirXML:= cNameDir + "\SAT"
     IF !hb_DirExists( cDirXML )
        MAKEDIR( cDirXML )
     ENDIF

     cDirXML:= cNameDir + "\SAT\XML"
     IF !hb_DirExists( cDirXML )
        MAKEDIR( cDirXML )
     ENDIF

     cDirXML:= cNameDir + "\SAT\XML\" + cMES_ANIO
     IF !hb_DirExists( cDirXML )
        MAKEDIR( cDirXML )
     ENDIF

     cDirPDF:= cNameDir + "\SAT\PDF"
     IF !hb_DirExists( cDirPDF )
        MAKEDIR( cDirPDF )
     ENDIF
     cDirPDF:= cNameDir + "\SAT\PDF\" + cMES_ANIO
     IF !hb_DirExists( cDirPDF )
        MAKEDIR( cDirPDF )
     ENDIF

     cDirTMP:= cNameDir + "\SAT\TMP"
     IF !hb_DirExists( cDirTMP )
        MAKEDIR( cDirTMP )
     ENDIF
     cDirTMP:= cNameDir + "\SAT\TMP\" + cMES_ANIO
     IF !hb_DirExists( cDirTMP )
        MAKEDIR( cDirTMP )
     ENDIF

  ENDIF

  ::oGroupBox1:lEnabled:= .F.
  ::oGroupBox2:lEnabled:= .F.
  ::oGroupBox3:lEnabled:= .F.
  ::oGroupBox4:lEnabled:= .F.
  ::oBVMenu:lEnabled   := .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelClick( oSender ) CLASS TFormSucursales

  IF ::oSQLEmpresas:lOnAppend() .OR. ::oSQLEmpresas:lOnEdit()
     ::oSQLEmpresas:Cancel()
  ENDIF

  ::oGroupBox1:lEnabled:= .F.
  ::oGroupBox2:lEnabled:= .F.
  ::oGroupBox3:lEnabled:= .F.
  ::oGroupBox4:lEnabled:= .F.
  ::oBVMenu:lEnabled   := .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormClose( oSender, lClose ) CLASS TFormSucursales
 ::oParent:oTabsMenu:lEnabled:= .T.
RETURN Nil

//------------------------------------------------------------------------------

METHOD Path_DBFSIABtnClick( oSender, Value ) CLASS TFormSucursales

   WITH OBJECT ::oBrowseForFolderDBF
        :cRoot:= GetFolderPersonal()
        IF :Run()
           oSender:Value:= :cRoot
           ::oSQLEmpresas:SIA_DBF:= oSender:Value
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD Path_NtxSIABtnClick( oSender, Value ) CLASS TFormSucursales

   WITH OBJECT ::oBrowseForFolderNTX
        :cRoot:= GetFolderPersonal()
        IF :Run()
           oSender:Value:= :cRoot
           ::oSQLEmpresas:SIA_NTX= oSender:Value
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD CHK_PasswordChange( oSender ) CLASS TFormSucursales
  ::oSMTP_Password:lPassword:= ! oSender:lChecked
  ::oSMTP_Password:Refresh()
RETURN Nil

//------------------------------------------------------------------------------

METHOD ChkGoogleChange( oSender ) CLASS TFormSucursales
  LOCAL cNameDir, cDirXML, cDirPDF

  IF oSender:lChecked
     cNameDir:= StrTran( GetFolderPersonal(), "Documents", "Google Drive" )
     cNameDir:= cNameDir + "\EMPRESAS"
     cNameDir:= cNameDir + "\" + AllTrim( ::oSQLEmpresas:NIF )
     cDirXML := cNameDir + "\SAT\XML"
     cDirPDF := cNameDir + "\SAT\PDF"
     ::oPathXML:Value:= cDirXML
     ::oPathPDF:Value:= cDirPDF
  ELSE
     cNameDir:= Application:cDirectory + "EMPRESAS"
     cNameDir:= cNameDir + "\" + AllTrim( ::oSQLEmpresas:NIF )
     cDirXML := cNameDir + "\SAT\XML"
     cDirPDF := cNameDir + "\SAT\PDF"
     ::oPathXML:Value:= cDirXML
     ::oPathPDF:Value:= cDirPDF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------

METHOD Checkbox1Change( oSender ) CLASS TFormSucursales

   ::oPassword:lPassword:= ! ::oPassword:lPassword
   ::oPassword:Refresh()

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TFormSucursales
  LOCAL cSQLQuery,oSQLUsoCFDI

  cSQLQuery:= "SELECT id_usocfdi,nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='"+oSender:value+"'"
  oSQLUsoCFDI:= AppData:oMySQLMain:Query( cSQLQuery)
        oSQLUsoCFDI:nCursorLocation:= adUseClient
        oSQLUsoCFDI:nCursorType:= adOpenDynamic
        oSQLUsoCFDI:nLockType:= adLockOptimistic
  oSQLUsoCFDI:Open()
  IF oSQLUsoCFDI:reccount() = 0
     MsgStop("No existe el USO de CFDI en el catalog del SAT" )
     RETURN .F.
  ENDIF
  ::oNE_UsoCFDI:Value:= oSQLUsoCFDI:nombre_usocfdi

RETURN .T.

//------------------------------------------------------------------------------

METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TFormSucursales
  WITH OBJECT TFormTablaSAT():New()
       :oFolderSAT:nIndex:= 1
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_item
          ::oNE_UsoCFDI:Value:= :cNOM_Item
       ENDIF
  END WITH
RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_PathLogoLocalBtnClick( oSender, Value ) CLASS TFormSucursales

   WITH OBJECT ::oFileOpenImageDlg
        :cInitialDir:= GetFolderPersonal()
        IF :Run()
           oSender:Value:= :cFileName
           ::oSQLEmpresas:PATH_LOGO:= oSender:Value
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_CodPosExit( oSender, oNextCtl ) CLASS TFormSucursales
   LOCAL cSQLQuery,oSQLcp,cColonia,cLocalidad,cMunicipio,cCiudad,cEstado

   cSQLQuery:= "SELECT * FROM cat_codpos WHERE id_codpos='"+oSender:value+"'"
   oSQLcp:= AppData:oMySQLMain:Query(cSQLQuery)
        oSQLcp:nCursorLocation:= adUseClient
        oSQLcp:nCursorType:= adOpenDynamic
        oSQLcp:nLockType:= adLockOptimistic
   oSQLcp:Open()
   IF oSQLcp:RecCount() > 0
      cSQLQuery:= "SELECT nombre_estado FROM cat_estados WHERE "+;
                  "id_estado='"+oSQLcp:id_estado+"'"
      ::oED_Estado:Value:= AppData:oMySQLMain:QueryValue(cSQLQuery)
      cSQLQuery:= "SELECT nombre_municipio FROM cat_municipios WHERE "+;
                  "id_estado='"+oSQLcp:id_estado+"' AND "+;
                  "id_municipio='"+oSQLcp:id_municipio+"'"
      cMunicipio:= AppData:oMySQLMain:QueryValue(cSQLQuery)
      IF cMunicipio=NIL
         cMunicipio:= ""
      ENDIF
      ::oED_Municipio:Value:= cMunicipio
   ELSE
      MsgStop("El Código Postal no se encuenta registrado", "CFDI-Oregano")
      RETURN .F.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------

METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TFormSucursales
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
     ::oNE_RegimenReceptor:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TFormSucursales
  LOCAL cSQLQuery,cRegimen

  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='"+oSender:value+"'"
  cRegimen:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  ::oNE_RegimenReceptor:Value:= cRegimen

RETURN Nil

//------------------------------------------------------------------------------
METHOD DBComboBox2Change( oSender, nIndex, nOldIndex ) CLASS TFormSucursales
  IF nIndex== 3
     ::oSQLEmpresas:licencia_cibersat:= "67996bca77754d1eafe47f7e7351d31c"
  ELSE
     ::oSQLEmpresas:licencia_cibersat:= ""
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD DBComboBox2Exit( oSender, oNextCtl ) CLASS TFormSucursales
  IF oSender:nIndex== 3
     ::oSQLEmpresas:licencia_cibersat:= "67996bca77754d1eafe47f7e7351d31c"
  ELSE
     ::oSQLEmpresas:licencia_cibersat:= ""
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
