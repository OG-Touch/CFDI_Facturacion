/*
 * Proyecto: FacturaCFDI
 * Fichero: AbcSucursales.prg
 * Descripción: Configuración de la empresa (6 pestañas: Empresa, SAT y timbrado,
 *              Facturación, Rutas y enlaces, Cuentas por cobrar, Correo).
 * Autor:
 * Fecha: 11/29/13
 */

#include "Xailer.ch"

CLASS TFormSucursales FROM TForm

   COMPONENT oSQLEmpresas
   COMPONENT oFileOpenCER
   COMPONENT oFileOpenKEY
   COMPONENT oFileOpenImageDlg
   COMPONENT oBrwForFolderXML
   COMPONENT oBrwForFolderPDF
   COMPONENT oBrwForFolderSQLite
   COMPONENT oChooseColorDlg
   COMPONENT oBrowseForFolderDBF
   COMPONENT oBrowseForFolderNTX

   // Panel izquierdo, encabezado y barra inferior
   COMPONENT oBevel1
   COMPONENT oBV_Titulo
   COMPONENT oLabel65
   COMPONENT oOptionList1
   COMPONENT oSplitter1
   COMPONENT oBevel4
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

   // Carpeta
   COMPONENT oFolder
   COMPONENT oFolderPage1
   COMPONENT oFolderPage2
   COMPONENT oFolderPage3
   COMPONENT oFolderPage4
   COMPONENT oFolderPage5
   COMPONENT oFolderPage6

   // 1. Empresa
   COMPONENT oGroupBox1
   COMPONENT oLB_Sec1
   COMPONENT oLabel8
   COMPONENT oID_Empresa
   COMPONENT oLabel2
   COMPONENT oRFC
   COMPONENT oLabel1
   COMPONENT oNombre
   COMPONENT oLabel51
   COMPONENT oComercial
   COMPONENT oLabel79
   COMPONENT oED_Sucursal
   COMPONENT oLB_Sec2
   COMPONENT oLabel4
   COMPONENT oCalle
   COMPONENT oLabel72
   COMPONENT oED_Colonia
   COMPONENT oLabel87
   COMPONENT oED_CodPos
   COMPONENT oLabel73
   COMPONENT oED_Municipio
   COMPONENT oLabel74
   COMPONENT oED_Estado
   COMPONENT oLabel27
   COMPONENT oPais
   COMPONENT oNE_Pais
   COMPONENT oLB_Sec3
   COMPONENT oLabel7
   COMPONENT oTelefono1
   COMPONENT oTelefono2
   COMPONENT oLabel55
   COMPONENT oEmail
   COMPONENT oLabel69
   COMPONENT oED_NoProveedor
   COMPONENT oLabel70
   COMPONENT oED_GLN
   COMPONENT oLabel75
   COMPONENT oED_NoPredial

   // 2. SAT y timbrado
   COMPONENT oGroupBox2
   COMPONENT oLB_Sec4
   COMPONENT oLabel36
   COMPONENT oED_Regimen
   COMPONENT oNE_RegimenReceptor
   COMPONENT oLabel66
   COMPONENT oED_UsoCFDI
   COMPONENT oNE_UsoCFDI
   COMPONENT oLabel67
   COMPONENT oED_LugarExpedicion
   COMPONENT oLB_Sec5
   COMPONENT oLabel30
   COMPONENT oEditISR
   COMPONENT oLabel53
   COMPONENT oEditIvaRetenido
   COMPONENT oLabel52
   COMPONENT oEditIVA
   COMPONENT oLabel50
   COMPONENT oEditISH
   COMPONENT oLB_Sec6
   COMPONENT oLabel31
   COMPONENT oFileCER
   COMPONENT oLabel32
   COMPONENT oFileKEY
   COMPONENT oLabel33
   COMPONENT oPassword
   COMPONENT oCheckbox1
   COMPONENT oLabel35
   COMPONENT oSerieFactura
   COMPONENT oLB_Sec7
   COMPONENT oLabel88
   COMPONENT oDBComboBox2
   COMPONENT oLabel93
   COMPONENT oLabel89
   COMPONENT oED_Token

   // 3. Facturación
   COMPONENT oGroupBox3
   COMPONENT oLB_Sec8
   COMPONENT oLabel37
   COMPONENT oEditFolios
   COMPONENT oLabel63
   COMPONENT oDBMaskEdit1
   COMPONENT oLabel54
   COMPONENT oFoliosPedidos
   COMPONENT oLabel59
   COMPONENT oCbxTipoFactura
   COMPONENT oLabel58
   COMPONENT oCbxMetodoPago
   COMPONENT oLabel84
   COMPONENT oCbxPapelRolloCarta
   COMPONENT oLB_Sec9
   COMPONENT oLabel86
   COMPONENT oCbxFacturaManual
   COMPONENT oLabel82
   COMPONENT oCbxPropinas
   COMPONENT oLabel83
   COMPONENT oCbxComision
   COMPONENT oLabel71
   COMPONENT oCbxPedirFecha
   COMPONENT oLabel85
   COMPONENT oCbxCambiarFormaPago
   COMPONENT oLB_Sec10
   COMPONENT oLabel76
   COMPONENT oDBMemo3
   COMPONENT oLabel77
   COMPONENT oDBMemo4
   COMPONENT oLabel78
   COMPONENT oDBMemo5
   COMPONENT oLB_Sec11
   COMPONENT oLabel80
   COMPONENT oED_PathLogoLocal
   COMPONENT oLabel81
   COMPONENT oED_PathLogoCloud

   // 4. Rutas y enlaces
   COMPONENT oGroupBox4
   COMPONENT oLB_Sec12
   COMPONENT oLabel41
   COMPONENT oPathXML
   COMPONENT oLabel42
   COMPONENT oPathPDF
   COMPONENT oChkGoogle
   COMPONENT oLB_Sec13
   COMPONENT oLabel61
   COMPONENT oED_StringADS
   COMPONENT oLabel62
   COMPONENT oCbxServerADS
   COMPONENT oLB_Sec14
   COMPONENT oLabel43
   COMPONENT oPath_DBFSIA
   COMPONENT oLabel44
   COMPONENT oPath_NtxSIA

   // 6. Correo
   COMPONENT oGB_Correo
   COMPONENT oLB_Sec15
   COMPONENT oLabel90
   COMPONENT oLB_CuentaCorreo
   COMPONENT oLabel91
   COMPONENT oLB_ProveedorCorreo
   COMPONENT oBtnConfigCorreo
   COMPONENT oLabel92

   DATA oGB_Credito                  // 5. control de credito (creado en codigo, no en el .xfm)
   METHOD CrearControlCredito()
   METHOD HabilitarEdicion( lEditar )
   METHOD MostrarCuentaCorreo()
   METHOD BtnConfigCorreoClick( oSender )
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
   METHOD ChkGoogleChange( oSender )
   METHOD Checkbox1Change( oSender )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD ED_PathLogoLocalBtnClick( oSender, Value )
   METHOD ED_CodPosExit( oSender, oNextCtl )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD ED_RegimenExit( oSender, oNextCtl )
   METHOD MostrarPacActual()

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
          AvisoGrande( "ERROR: No es posible abrir el archivo de empresas", "Error de conexion.." )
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
  WITH OBJECT ::oCbxCambiarFormaPago
       :aItems:= {"SI", "NO" }
       :aItemsBound:= {"SI", "NO" }
  END WITH

  Wait_Off()
  ::CrearControlCredito()
  ::HabilitarEdicion( .F. )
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

   ::HabilitarEdicion( .T. )
   ::oID_Empresa:lEnabled:= .T.
   ::oSQLEmpresas:AddNew()
   ::oFolder:nIndex:= 1
   ::oID_Empresa:SetFocus()
   ::oED_StringADS:Value:= "" // "\\el_nombre_del_host.no-ip.net:2001:D:\OreganoGourmet\DataRemote\OreganoGourmet.add"

RETURN Nil

//------------------------------------------------------------------------------
METHOD EditEmpresa( oSender ) CLASS TFormSucursales

   ::HabilitarEdicion( .T. )
   ::oID_Empresa:lEnabled:= .F.
   ::oSQLEmpresas:Edit()
   ::oFolder:aItems[ ::oFolder:nIndex ]:SetFocus()
   // ::oNombre:SetFocus()
   ::oSQLEmpresas:pais:= "MEX"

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
  ::oCbxCambiarFormaPago:Value:= ::oSQLEmpresas:cambiar_forma_pago
  ::oFileCER:Value:= ::oSQLEmpresas:FILE_CER
  ::oFileKEY:Value:= ::oSQLEmpresas:FILE_KEY
  ::MostrarCuentaCorreo()
  ::MostrarPacActual()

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

  ::HabilitarEdicion( .F. )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelClick( oSender ) CLASS TFormSucursales

  IF ::oSQLEmpresas:lOnAppend() .OR. ::oSQLEmpresas:lOnEdit()
     ::oSQLEmpresas:Cancel()
  ENDIF

  ::HabilitarEdicion( .F. )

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
     AvisoGrande("No existe el USO de CFDI en el catalog del SAT" )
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
      AvisoGrande("El Código Postal no se encuenta registrado", "CFDI-Oregano")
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
// Combo del PAC (proveedor_pac = "usuario@ambiente"). Si la empresa tiene un valor
// que no esta en la lista (por ejemplo "sw-sapiens@test"), se agrega para que se
// vea y no se pierda al grabar.
//------------------------------------------------------------------------------
METHOD MostrarPacActual() CLASS TFormSucursales
   LOCAL cPac := IIF( ValType( ::oSQLEmpresas:proveedor_pac ) == "C", AllTrim( ::oSQLEmpresas:proveedor_pac ), "" )
   LOCAL aLista

   IF ! Empty( cPac ) .AND. AScan( ::oDBComboBox2:aItemsBound, {|c| c == cPac } ) == 0
      aLista := AClone( ::oDBComboBox2:aItems )
      AAdd( aLista, cPac )
      ::oDBComboBox2:aItems := aLista
      aLista := AClone( ::oDBComboBox2:aItemsBound )
      AAdd( aLista, cPac )
      ::oDBComboBox2:aItemsBound := aLista
   ENDIF
   ::oDBComboBox2:Value := cPac

RETURN Nil


//------------------------------------------------------------------------------
// Habilita o bloquea la captura de todas las pestañas. Mientras se edita la
// empresa no se puede abrir "Configurar correo" (esa ventana graba aparte).
//------------------------------------------------------------------------------
METHOD HabilitarEdicion( lEditar ) CLASS TFormSucursales

   ::oGroupBox1:lEnabled := lEditar
   ::oGroupBox2:lEnabled := lEditar
   ::oGroupBox3:lEnabled := lEditar
   ::oGroupBox4:lEnabled := lEditar
   IF ::oGB_Credito != NIL
      ::oGB_Credito:lEnabled := lEditar
   ENDIF
   ::oBVMenu:lEnabled := lEditar
   ::oBtnConfigCorreo:lEnabled := ! lEditar

RETURN Nil

//------------------------------------------------------------------------------
// Pestaña Correo: muestra la cuenta configurada (columnas de cat_empresas que
// graba TFormConfigCorreo). Solo lectura.
//------------------------------------------------------------------------------
METHOD MostrarCuentaCorreo() CLASS TFormSucursales
   LOCAL cCuenta := "", cProveedor := "", cServidor := ""

   IF ::oSQLEmpresas:FieldExist( "user_mail" ) .AND. ValType( ::oSQLEmpresas:user_mail ) == "C"
      cCuenta := AllTrim( ::oSQLEmpresas:user_mail )
   ENDIF
   IF ::oSQLEmpresas:FieldExist( "mail_proveedor" ) .AND. ValType( ::oSQLEmpresas:mail_proveedor ) == "C"
      cProveedor := AllTrim( ::oSQLEmpresas:mail_proveedor )
   ENDIF
   IF ValType( ::oSQLEmpresas:smtp_server ) == "C"
      cServidor := AllTrim( ::oSQLEmpresas:smtp_server )
   ENDIF

   ::oLB_CuentaCorreo:cText := IIF( Empty( cCuenta ), "(sin configurar)", cCuenta )
   ::oLB_ProveedorCorreo:cText := IIF( Empty( cProveedor ), "", cProveedor ) + ;
                                  IIF( Empty( cServidor ), "", IIF( Empty( cProveedor ), "", " - " ) + cServidor )

RETURN Nil

//------------------------------------------------------------------------------
// Abre la configuración de correo nueva (TFormConfigCorreo). Esa ventana trabaja
// con la empresa activa (AppData:cIDCompany) y graba directo en cat_empresas;
// al cerrar se vuelve a leer la empresa para no quedarse con datos viejos.
//------------------------------------------------------------------------------
METHOD BtnConfigCorreoClick( oSender ) CLASS TFormSucursales
   LOCAL cId

   IF ::oSQLEmpresas:lOnAppend() .OR. ::oSQLEmpresas:lOnEdit()
      InfoGrande( "Primero grabe o cancele los cambios de la empresa.", "Configurar correo" )
      RETURN Nil
   ENDIF

   cId := IIF( ValType( ::oSQLEmpresas:id_empresa ) == "C", AllTrim( ::oSQLEmpresas:id_empresa ), "" )
   IF ! Empty( cId ) .AND. ! ( cId == AllTrim( AppData:cIDCompany ) )
      InfoGrande( "La configuración de correo se aplica a la empresa activa del sistema (" + ;
               AllTrim( AppData:cIDCompany ) + ")." + CRLF + ;
               "Entre al sistema con la empresa " + cId + " para configurar su correo.", ;
               "Configurar correo" )
      RETURN Nil
   ENDIF

   WITH OBJECT TFormConfigCorreo():New( Self )
      :ShowModal()
   END WITH

   // Volver a leer la empresa: la ventana de correo grabó directo en la tabla.
   ::oSQLEmpresas:Close()
   ::oSQLEmpresas:lOpen := .T.
   IF ::oSQLEmpresas:lOpen
      ::oSQLEmpresas:GoTop()
      DO WHILE ! ::oSQLEmpresas:Eof() .AND. ;
               ! ( AllTrim( hb_ValToStr( ::oSQLEmpresas:id_empresa ) ) == cId )
         ::oSQLEmpresas:Skip()
      ENDDO
      IF ::oSQLEmpresas:Eof()
         ::oSQLEmpresas:GoTop()
      ENDIF
      ::FormShow()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
// Control de credito (paso 24 de ModEstructuraBD): modo y dias de tolerancia,
// en la pestaña "Cuentas por cobrar". Se crea en codigo. Sin el paso 24
// (columnas inexistentes) se muestra solo un aviso.
//   APAGADO = no revisa; AVISO = avisa y deja grabar; BLOQUEO = pide autorizacion.
//------------------------------------------------------------------------------
METHOD CrearControlCredito() CLASS TFormSucursales
   LOCAL oFont, oFontB

   oFont  := TFont():Create( "Segoe UI", 9, 0, 400 )
   oFontB := TFont():Create( "Segoe UI Semibold", 10, 0, 400 )

   IF ! ::oSQLEmpresas:FieldExist( "modo_control_credito" ) .OR. ;
      ! ::oSQLEmpresas:FieldExist( "dias_tolerancia_vencido" )
      WITH OBJECT TLabel():New( ::oFolderPage5 )
         :SetBounds( 20, 20, 600, 40 )
         :cText := "El control de crédito no está disponible: falta actualizar la estructura de la base de datos (paso 24)."
         :lParentFont := .F.
         :oFont := oFont
         :lMultiLine := .T.
         :Create()
      END
      RETURN Nil
   ENDIF

   WITH OBJECT ::oGB_Credito := TGroupBox():New( ::oFolderPage5 )
      :SetBounds( 10, 10, 820, 260 )
      :Create()
   END

   WITH OBJECT TLabel():New( ::oGB_Credito )
      :SetBounds( 10, 12, 500, 22 )
      :cText := "Control de crédito"
      :lParentFont := .F.
      :oFont := oFontB
      :nClrText := 0x7B764A
      :Create()
   END

   WITH OBJECT TLabel():New( ::oGB_Credito )
      :SetBounds( 10, 38, 190, 24 )
      :cText := "Al grabar a crédito"
      :lParentFont := .F.
      :oFont := oFont
      :nAlignment := taRIGHT
      :nVAlignment := vaCENTER
      :lAutoSize := .F.
      :Create()
   END
   WITH OBJECT TDBComboBox():New( ::oGB_Credito )
      :SetBounds( 205, 38, 255, 24 )
      :lParentFont := .F.
      :oFont := oFont
      :nStyle := csDROPDOWNLIST
      :nDataType := dtBOUND
      :aItems := { "APAGADO (no revisa)", "AVISO (avisa y deja grabar)", "BLOQUEO (pide autorización)" }
      :aItemsBound := { "APAGADO", "AVISO", "BLOQUEO" }
      :oDataSet := ::oSQLEmpresas
      :oDataField := "modo_control_credito"
      :Create()
   END

   WITH OBJECT TLabel():New( ::oGB_Credito )
      :SetBounds( 10, 66, 190, 24 )
      :cText := "Días de gracia de vencido"
      :lParentFont := .F.
      :oFont := oFont
      :nAlignment := taRIGHT
      :nVAlignment := vaCENTER
      :lAutoSize := .F.
      :Create()
   END
   WITH OBJECT TDbMaskEdit():New( ::oGB_Credito )
      :SetBounds( 205, 66, 60, 24 )
      :lParentFont := .F.
      :oFont := oFont
      :nMaxLength := 3
      :cPicture := "999"
      :oDataSet := ::oSQLEmpresas
      :oDataField := "dias_tolerancia_vencido"
      :Create()
   END

   WITH OBJECT TLabel():New( ::oGB_Credito )
      :SetBounds( 205, 104, 590, 140 )
      :cText := "Se revisa al grabar facturas PPD y remisiones a crédito. El cliente no pasa si está " + ;
                "bloqueado, si excede su límite de crédito o si tiene documentos vencidos " + ;
                "(después de los días de gracia)." + CRLF + CRLF + ;
                "APAGADO: no revisa nada." + CRLF + ;
                "AVISO: muestra el motivo y deja grabar." + CRLF + ;
                "BLOQUEO: no deja grabar sin la autorización de un supervisor."
      :lParentFont := .F.
      :oFont := oFont
      :nClrText := RGB( 90, 90, 90 )
      :lMultiLine := .T.
      :Create()
   END

   // Usuarios con PIN (control de credito, etapa 2): ModAutorizaciones.prg, UsuariosCFDI().
   // Fuera del grupo para que funcione sin entrar a editar la empresa.
   WITH OBJECT TButton():New( ::oFolderPage5 )
      :SetBounds( 10, 282, 200, 34 )
      :cText := "Usuarios y PIN..."
      :lParentFont := .F.
      :oFont := oFontB
      :OnClick := {|| UsuariosCFDI() }
      :Create()
   END
   WITH OBJECT TLabel():New( ::oFolderPage5 )
      :SetBounds( 220, 282, 600, 34 )
      :cText := "Alta de usuarios, rol y PIN para autorizar. Sin usuarios, se usa la contraseña de Cuentas por Cobrar."
      :lParentFont := .F.
      :oFont := oFont
      :nClrText := RGB( 90, 90, 90 )
      :nVAlignment := vaCENTER
      :lAutoSize := .F.
      :Create()
   END

RETURN Nil
