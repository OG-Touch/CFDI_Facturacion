/*
 * Proyecto: SoftAdmin
 * Fichero: CatClientes.prg
 * Descripción:
 * Autor:
 * Fecha: 20/03/2009
 */
#include "Xailer.ch"

CLASS TAbcClientes FROM TDarkForm

   DATA oSQLCustomer
   DATA lOnAppend,lClienteSIA,lBuscarCliente,lAddCliente,lEditCliente,lVieneDeSIA INIT .F.

   COMPONENT oBrwClientes
   COMPONENT oBevel3
   COMPONENT oBtnSaveEnd
   COMPONENT oBtnCancel
   COMPONENT oGroupBox5
   COMPONENT oED_Localidad
   COMPONENT oED_Ciudad
   COMPONENT oED_Email
   COMPONENT oED_Municipio
   COMPONENT oED_Domicilio
   COMPONENT oBevel4
   COMPONENT oLabel19
   COMPONENT oLabel22
   COMPONENT oLabel20
   COMPONENT oLabel36
   COMPONENT oLabel318
   COMPONENT oLabel23
   COMPONENT oLabel317
   COMPONENT oLabel28
   COMPONENT oLabel27
   COMPONENT oLabel25
   COMPONENT oLabel31
   COMPONENT oBevel5
   COMPONENT oClave
   COMPONENT oBevel6
   COMPONENT oED_RFC
   COMPONENT oBevel7
   COMPONENT oED_UsoCFDI
   COMPONENT oNE_UsoCFDI
   COMPONENT oBevel8
   COMPONENT oED_Colonia
   COMPONENT oLabel24
   COMPONENT oED_CodPos
   COMPONENT oBtnBuscarCliente
   COMPONENT oLabel319
   COMPONENT oBevel9
   COMPONENT oED_Regimen
   COMPONENT oNE_Regimen
   COMPONENT oBevel10
   COMPONENT oED_Entidad
   COMPONENT oLabel320
   COMPONENT oED_Pais
   COMPONENT oSQLiteDSCatSat
   COMPONENT oBtnSaveFactura
   COMPONENT oLabel321
   COMPONENT oLabel322
   COMPONENT oRichEdit1
   COMPONENT oBevel11
   COMPONENT oED_FormaPago
   COMPONENT oNE_FormaDePago
   COMPONENT oLabel323
   COMPONENT oBevel12
   COMPONENT oLabel324
   COMPONENT oDBEdit1
   COMPONENT oLabel325
   COMPONENT oED_CuentaPredial
   COMPONENT oBevel13
   COMPONENT oED_Nombre
   COMPONENT oBtnMayMin

   PROPERTY nSlide INIT aniCENTER

   METHOD CreateForm()
   METHOD CreateDataSource( oSender )
   METHOD FormInitialize( oSender )
   METHOD BtnSaveEndClick( oSender )
   METHOD ED_RFCExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIExit( oSender, oNextCtl )
   METHOD BtnBuscarClienteClick( oSender )
   METHOD ED_RegimenExit( oSender, oNextCtl )
   METHOD ED_UsoCFDIBtnClick( oSender, Value )
   METHOD ED_RegimenBtnClick( oSender, Value )
   METHOD BtnSaveFacturaClick( oSender )
   METHOD DspDataSet()
   METHOD ED_FormaPagoBtnClick( oSender, Value )
   METHOD ED_FormaPagoExit( oSender, oNextCtl )
   METHOD FormShow( oSender )
   METHOD BtnMayMinClick( oSender )

ENDCLASS

#include "AbcClientes.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TAbcClientes

  WITH OBJECT ::oSQLiteDSCatSat
       :cConnect:= "DataBase\catalogos_sat.db"
       :lConnected:= .T.
  END WITH
  IF ::lAddCliente
     ::oClave:Value:= nLastClientes() // ::oParent:oSQLClientes:RecNo() + 1
     ::oED_UsoCFDI:Value:= "G03"
     ::oNE_UsoCFDI:Value:= "Gastos en general"
  ELSE
     ::oClave:Value:= ::oParent:oParent:oSQLClientes:id_cliente
  ENDIF
  ::oBtnSaveFactura:lEnabled:= .F.
  ::oClave:lEnabled:= .F.
  ::oED_CodPos:Value:= 0
  ::oED_RFC:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TAbcClientes

  IF ::lClienteSIA
     ::oED_FormaPago:lEnabled:= .T.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD CreateDataSource( oSender ) CLASS TAbcClientes

  oSender:oDataSet:= ::oParent:oParent:oSQLClientes

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveEndClick( oSender ) CLASS TAbcClientes
   LOCAL nLenRFC, cRFC, cChar, nMes, nDia, cClave, cSQLQuery

   ::oED_Nombre:Value:= AllTrim( ::oED_Nombre:Value )
   nLenRFC:= Len( AllTrim(::oED_RFC:value) )
   cRFC   := AllTrim(::oED_RFC:value )
   // OEMG680314RR7
   DO CASE
    CASE nLenRFC == 13
          FOR EACH cChar IN cRFC
              IF cChar:__EnumIndex() < 5
                 IF !HB_IsChar( cChar )
                     AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                     ::oED_RFC:SetFocus()
                     RETURN .F.
                 ENDIF
              ENDIF
          NEXT
          nMes:= SubStr( cRFC, 7, 2 )
          IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
             AvisoGrande( "ERROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 7, 2 ) )
             ::oED_RFC:SetFocus()
             RETURN .F.
          ENDIF
          nDia:= SubStr( cRFC, 9, 2 )
          IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
             AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 9, 2 ) )
             ::oED_RFC:SetFocus()
             RETURN .F.
          ENDIF
    CASE nLenRFC == 12
          FOR EACH cChar IN cRFC
              IF cChar:__EnumIndex() < 4
                 IF !HB_IsChar( cChar )
                     AvisoGrande( "ERROR EN LOS CARACTERES DEL R.F.C." )
                     ::oED_RFC:SetFocus()
                     RETURN .F.
                 ENDIF
              ENDIF
          NEXT
          nMes:= SubStr( cRFC, 6, 2 )
          IF Val( nMes ) < 1 .OR. Val( nMes ) > 12
             AvisoGrande( "ER|ROR EN EL MES DEL R.F.C. "+SubStr( cRFC, 6, 2 ) )
             ::oED_RFC:SetFocus()
             RETURN .F.
          ENDIF
          nDia:= SubStr( cRFC, 8, 2 )
          IF Val( nDia ) < 1 .OR. Val( nDia ) > 31
             AvisoGrande( "ERROR EN EL DIA DEL R.F.C. "+ SubStr( cRFC, 8, 2 ) )
             ::oED_RFC:SetFocus()
             RETURN .F.
          ENDIF
     OTHER
       AvisoGrande( "R.F.C. MAL FORMADO POR FAVOR VERIFIQUE.." )
       ::oED_RFC:SetFocus()
       RETURN .F.
   ENDCASE
  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='" + ::oED_Regimen:value + "'"
  cClave:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cClave=NIL
     AvisoGrande( "EL REGIMEN FISCAL DEL CLIENTE NO ES VALIDO..VERIFIQUE POR FAVOR","Oregano Software" )
     ::oED_Regimen:SetFocus(.T.)
     RETURN .F.
  ENDIF

  IF ::lAddCliente .AND. !::lEditCliente
     ::oParent:oParent:oSQLClientes:id_empresa:= AppData:cIDCompany
     ::oParent:oParent:oSQLClientes:id_cliente:= nLastClientes()
  ENDIF

  IF ::oParent:oParent:oSQLClientes:lOnEdit() .OR. ;
     ::oParent:oParent:oSQLClientes:lOnAppend()
     ::oParent:oParent:oSQLClientes:UPDate()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RFCExit( oSender, oNextCtl ) CLASS TAbcClientes
  LOCAL cSQLQuery,oSQLCliente,cRFC,cChar,nLenRFC,nMes,nDia

  IF ::lBuscarCliente
     IF ( oNextCtl == ::oED_Nombre  ) .OR. ;
        ( oNextCtl == ::oED_UsoCFDI    ) .OR. ;
        ( oNextCtl == ::oED_Regimen ) .OR. ;
        ( oNextCtl == ::oED_Domicilio ) .OR. ;
        ( oNextCtl == ::oED_Colonia ) .OR. ;
        ( oNextCtl == ::oED_Localidad ) .OR. ;
        ( oNextCtl == ::oED_CodPos ) .OR. ;
        ( oNextCtl == ::oED_Municipio ) .OR. ;
        ( oNextCtl == ::oED_Entidad ) .OR. ;
        ( oNextCtl == ::oED_Pais ) .OR. ;
        ( oNextCtl == ::oED_Email ) .OR. ;
        ( oNextCtl == ::oED_Ciudad )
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
          OTHER
              WITH OBJECT TFormHelpClientes():New(Self)
                   :oFolderClientes:nIndex:= 1
                   :ShowModal()
                   IF :nModalResult == mrOK
                      oSender:Value:= :cRFC_Cliente
                      ::oED_Email:Value:= :cID_Email
                      ::oClave:Value:= :cID_Cliente
                      ::oED_Nombre:Value:= AllTrim( :cNOM_Cliente )
                   ENDIF
              END WITH
              oSender:SetFocus()
              RETURN .F.
        ENDCASE
        cSQLQuery:= "SELECT * FROM cat_clientes WHERE nif='" + AllTrim(oSender:value) + "'"
        WITH OBJECT ::oParent:oParent:oSQLClientes
           :oDataSource:= AppData:oMySQLMain
           :cSelect:= cSQLQuery
           :Close()
           :lOpen := .T.
           :GoTop()
        END WITH
        IF ::oParent:oParent:oSQLClientes:RecCount()>0
           ::oED_Email:Value:= ::oParent:oParent:oSQLClientes:email
           ::oClave:Value:= ::oParent:oParent:oSQLClientes:id_cliente
           ::oED_Nombre:Value:= AllTrim(::oParent:oParent:oSQLClientes:nombre_cliente)

           oSender:SetFocus()
           oSender:lFocused:= .F.
           oSender:Refresh()

           ::DspDataSet()
           ::oED_Nombre:SetFocus(.T.)
           RETURN .T.
        ELSE
           RETURN .F.
        ENDIF
     ENDIF
  ENDIF
  ::oED_Nombre:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIExit( oSender, oNextCtl ) CLASS TAbcClientes
  LOCAL cSQLQuery,cUsoCFDI

  cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
              "id_usocfdi='" + oSender:value + "'"
  cUsoCFDI:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cUsoCFDI=NIL
     cUsoCFDI:= ""
  ENDIF
  ::oNE_UsoCFDI:Value:= cUsoCFDI

RETURN .T.

//------------------------------------------------------------------------------
METHOD BtnBuscarClienteClick( oSender ) CLASS TAbcClientes
   LOCAL lOkCliente,cID_Cliente,cRFC_Cliente,cSQLQuery

   // Judith1526   Tramite SAT 161000145412
   lOkCliente:= .F.
   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value:= AllTrim( ::oED_RFC:Value )
      ENDIF
      :oFolderClientes:nIndex:= 1
      :ShowModal()
      IF :nModalResult == mrOK
         cID_Cliente:= :cID_Cliente
         cRFC_Cliente:= :cRFC_Cliente
         lOkCliente:= .T.
      ENDIF
   END WITH
   IF cRFC_Cliente==NIL .OR. cID_Cliente==NIL
      lOkCliente:= .F.
   ENDIF
   IF lOkCliente
      IF ::oParent:oParent:oSQLClientes:lOnEdit()
         ::oParent:oParent:oSQLClientes:Cancel()
      ENDIF
      cSQLQuery := "SELECT * FROM cat_clientes WHERE " + ;
                   "nif='" + cRFC_Cliente + "' AND "+;
                   "id_cliente='" + cID_Cliente + "'"
      WITH OBJECT ::oParent:oParent:oSQLClientes
         :oDataSource:= AppData:oMySQLMain
         :cSelect:= cSQLQuery
         :Close()
         :lOpen := .T.
         :GoTop()
      END WITH
      ::oParent:oParent:oSQLClientes:Edit()
      ::DspDataSet()
      ::lBuscarCliente:= .F.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenExit( oSender, oNextCtl ) CLASS TAbcClientes
  LOCAL cSQLQuery,cRegimenReceptor

  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='" + oSender:value + "'"
  cRegimenReceptor:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cRegimenReceptor=NIL
     cRegimenReceptor:= ""
  ENDIF
  ::oNE_Regimen:Value:= cRegimenReceptor

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_UsoCFDIBtnClick( oSender, Value ) CLASS TAbcClientes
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
     ::oNE_UsoCFDI:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF
  oSender:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RegimenBtnClick( oSender, Value ) CLASS TAbcClientes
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
     ::oNE_Regimen:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF
  oSender:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveFacturaClick( oSender ) CLASS TAbcClientes
  LOCAL cSQLQuery,cClave

  cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
              "id_regimen='" + ::oED_Regimen:value + "'"
  cClave:= AppData:oMySQLMain:QueryValue( cSQLQuery )
  IF cClave=NIL
     AvisoGrande( "EL REGIMEN FISCAL DEL CLIENTE NO ES VALIDO..VERIFIQUE POR FAVOR","Oregano Software" )
     ::oED_Regimen:SetFocus(.T.)
     RETURN .F.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD DspDataSet() CLASS TAbcClientes
  LOCAL cSQLQuery

  ::oClave:Value:= ::oParent:oParent:oSQLClientes:id_cliente
  ::oED_Nombre:Value:= ::oParent:oParent:oSQLClientes:nombre_cliente
  ::oED_Domicilio:Value:= ::oParent:oParent:oSQLClientes:domicilio
  ::oED_Colonia:Value:= ::oParent:oParent:oSQLClientes:colonia
  ::oED_CodPos:Value:= ::oParent:oParent:oSQLClientes:cod_postal
  ::oED_Localidad:Value:= ::oParent:oParent:oSQLClientes:localidad
  ::oED_Municipio:Value:= ::oParent:oParent:oSQLClientes:municipio
  ::oED_Ciudad:Value:= ::oParent:oParent:oSQLClientes:ciudad
  ::oED_Entidad:Value:= ::oParent:oParent:oSQLClientes:estado
  ::oED_Pais:Value:= ::oParent:oParent:oSQLClientes:pais
  ::oED_UsoCFDI:Value:= ""
  ::oED_Regimen:value:= ""
  IF ::oParent:oParent:oSQLClientes:uso_cfdi!= NIL .OR. ;
     !Empty(::oParent:oParent:oSQLClientes:uso_cfdi)
     ::oED_UsoCFDI:Value:= ::oParent:oParent:oSQLClientes:uso_cfdi
     cSQLQuery:= "SELECT nombre_usocfdi FROM cat_usocfdi_sat WHERE "+;
                  "id_usocfdi='"+::oParent:oParent:oSQLClientes:uso_cfdi+"'"
     ::oNE_UsoCFDI:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  ENDIF
  IF ::oParent:oParent:oSQLClientes:regimen_fiscal!=NIL .OR. ;
     !Empty(::oParent:oParent:oSQLClientes:regimen_fiscal)
     ::oED_Regimen:value:= ::oParent:oParent:oSQLClientes:regimen_fiscal
     cSQLQuery:= "SELECT nombre_regimen FROM cat_regimenfiscal WHERE "+;
                 "id_regimen='"+::oParent:oParent:oSQLClientes:regimen_fiscal+"'"
     ::oNE_Regimen:Value:= AppData:oMySQLMain:QueryValue( cSQLQuery)
  ENDIF

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_FormaPagoBtnClick( oSender, Value ) CLASS TAbcClientes
  LOCAL cSQLQuery,oCata,oSQLTabla

  IF Empty( Value )
     RETURN .T.
  ENDIF
  cSQLQuery:= "SELECT * FROM cat_formaspago ORDER BY id_formaspago"
  oSQLTabla:= AppData:oMySQLMain:Query( cSQLQuery )
  oSQLTabla:nCursorLocation:= adUseClient
  oSQLTabla:nCursorType:= adOpenDynamic
  oSQLTabla:nLockType:= adLockOptimistic
  oSQLTabla:OPen()

  oCata:= TFormHelpTablas():New( Self )

  oCata:cTableName:=  "FORMAS_PAGO"
  oCata:cText:= "Catálogo Formas de Pagos"
  WITH OBJECT oCata:oBrwTabla
       :nColDividerStyle:= blDARKGRAY
       :nHeaderHeight   := 22
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Clave"
            :nWidth     := 60
            :oDataField := "id_formaspago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :nAlignment:= taCENTER
            :Create()
       END
       WITH OBJECT TDBBrwColumn():New( oCata:oBrwTabla )
            :cHeader    := "Descricpión"
            :nWidth     := 350
            :oDataField := "nombre_pago"
            :oFont := TFont():Create( "Consolas", 12, 0, 450 )
            :Create()
       END
       :oDataSet:= oSQLTabla // :Clone()
  END
  oCata:oBrwTabla:SetFocus()
  IF oCata:ShowModal() == mrOK
     ::oED_FormaPago:Value:= oCata:cID_Codigo
     ::oNE_FormaDePago:Value := oCata:cDES_Nombre
  ELSE
     oCata:Close()
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_FormaPagoExit( oSender, oNextCtl ) CLASS TAbcClientes
  LOCAL cValor,cSQLQuery

  ::oNE_FormaDePago:Value:= ""
  IF !Empty(::oED_FormaPago:Value)
     cSQLQuery:= "SELECT nombre_pago FROM cat_formaspago WHERE "+;
                 "id_formaspago='"+oSender:value+"'"
     cValor:= AppData:oMySQLMain:QueryValue( cSQLQuery)
     IF cValor==NIL
        AvisoGrande("No existe la forma de pago en el catalog del SAT" )
        RETURN .F.
     ENDIF
     ::oNE_FormaDePago:Value:= cValor
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnMayMinClick( oSender ) CLASS TAbcClientes
   ::oED_Nombre:Value:= Upper( AllTrim(::oED_Nombre:Value) )
RETURN Nil

//------------------------------------------------------------------------------
