/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModEditRFC.prg
 * Descripción:
 * Autor:
 * Fecha: 22/10/2017
 */

#include "Xailer.ch"

CLASS TFormBloquearRFC FROM TDarkForm

   COMPONENT oBevel2
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oED_Nombre
   COMPONENT oBevel3
   COMPONENT oLabel2
   COMPONENT oLabel1
   COMPONENT oBevel4
   COMPONENT oED_RFC
   COMPONENT oRM_Bloqueos
   COMPONENT oBevel5
   COMPONENT oED_NombreCiente
   COMPONENT oLabel3
   COMPONENT oLabel4
   COMPONENT oNE_ClaveCliente
   COMPONENT oBtnBloqueados

   DATA cBloquear

   METHOD CreateForm()
   METHOD ED_RFCExit( oSender, oNextCtl )
   METHOD ED_RFCBtnClick( oSender, nX, nY )
   METHOD RM_BloqueosChange( oSender, nIndex, nOldIndex )
   METHOD FormInitialize( oSender )
   METHOD RM_BloqueosExit( oSender, oNextCtl )
   METHOD ED_NombreCienteBtnClick( oSender, nX, nY )
   METHOD ED_NombreCienteExit( oSender, oNextCtl )
   METHOD BtnBloqueadosClick( oSender )

ENDCLASS

#include "ModEditRFC.xfm"

//------------------------------------------------------------------------------
METHOD ED_RFCBtnClick( oSender, nX, nY ) CLASS TFormBloquearRFC

   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
      :lClienteSIA:= .F.
      :lVieneDeSIA:= .F.
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value:= :cRFC_Cliente
         ::oNE_ClaveCliente:Value:=  :cID_Cliente
         ::oED_NombreCiente:Value:= :cNOM_Cliente
      ENDIF
      :End()
      :oParent:End()
   END WITH
   ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_RFCExit( oSender, oNextCtl ) CLASS TFormBloquearRFC
  LOCAL cSQLQuery,cRFC,cChar,nLenRFC,nMes,nDia,nn,cHTML,oSQLClientes

  IF oNextCtl == ::oBtnCancelar .OR. Empty(oSender:value)
     RETURN .T.
  ENDIF
  IF oNextCtl == ::oED_NombreCiente .OR. ;
     oNextCtl == ::oBtnBloqueados
     IF Empty(AllTrim( oSender:value ))
        RETURN .T.
     ENDIF
     ::oED_Nombre:Value:= ""
     oSender:value:= AllTrim(oSender:value )
     nLenRFC      := Len( AllTrim(oSender:value) )
     cRFC         := AllTrim(oSender:value )
     DO CASE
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
                RETURN .F.
             ENDIF
       OTHER              // Betuel22082017
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RFC:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                ENDIF
                :lClienteSIA:= .F.
                :lVieneDeSIA:= .F.
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::oNE_ClaveCliente:Value:=  :cID_Cliente
                   ::oED_NombreCiente:Value:= :cNOM_Cliente
                ENDIF
               :End()
               :oParent:End()
           END WITH
           ::oED_RFC:SetFocus(.T.)
           ::oED_RFC:Redraw()
           RETURN .F.
     ENDCASE
     cSQLQuery:= "SELECT * FROM cat_clientes " + ;
                 "WHERE nif='" + AllTrim(oSender:value) + "'"
     oSQLClientes:= AppData:oMySqlMain:Query(cSQLQuery)
     oSQLClientes:nCursorLocation:= adUseClient
     oSQLClientes:nCursorType:= adOpenDynamic
     oSQLClientes:nLockType:= adLockOptimistic
     oSQLClientes:Open()
     IF oSQLClientes:RecCount()==0
        WITH OBJECT TFormHelpClientes():New(Self)
             IF !Empty( AllTrim(::oED_RFC:Value) )
                :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
             ENDIF
             :oFolderClientes:nIndex:= 1
             :lClienteSIA:= .F.
             :lVieneDeSIA:= .F.
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::oNE_ClaveCliente:Value:=  :cID_Cliente
                ::oED_NombreCiente:Value:= :cNOM_Cliente
                cSQLQuery:= "SELECT * FROM cat_clientes WHERE nif='"  + oSender:value + "'"
                oSQLClientes:= AppData:oMySqlMain:Query(cSQLQuery)
                oSQLClientes:nCursorLocation:= adUseClient
                oSQLClientes:nCursorType:= adOpenDynamic
                oSQLClientes:nLockType:= adLockOptimistic
                oSQLClientes:Open()
                oSender:lFocused:= .F.
                oSender:Refresh()
                IF oSQLClientes:RecCount()>0
                   oSender:Value:= :cRFC_Cliente
                   ::oNE_ClaveCliente:Value:= oSQLClientes:id_cliente
                   ::oED_Nombre:Value := oSQLClientes:nombre_cliente
                ENDIF
                ::oED_RFC:SetFocus(.T.)
                ::oED_RFC:Redraw()
                RETURN .T.
             ENDIF
            :End()
            :oParent:End()
          END WITH
     ELSE
        IF oSQLClientes:RecCount()==1
           ::oNE_ClaveCliente:Value:= oSQLClientes:id_cliente
           ::oED_Nombre:Value := oSQLClientes:nombre_cliente
           oSender:SetFocus()
           oSender:lFocused:= .F.
           oSender:Refresh()
           RETURN .T.
        ELSE
           WITH OBJECT TFormHelpClientes():New(Self)
                IF !Empty( AllTrim(::oED_RFC:Value) )
                   :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
                ENDIF
                :oFolderClientes:nIndex:= 1
                :lClienteSIA:= .F.
                :lVieneDeSIA:= .F.
                :oBtnBuscar:Click()
                :ShowModal()
                IF :nModalResult == mrOK
                   oSender:Value:= :cRFC_Cliente
                   ::oED_Nombre:Value:= :cNOM_Cliente
                   cSQLQuery:= "SELECT * FROM cat_clientes WHERE nif='"  + oSender:value + "'"
                   oSQLClientes:= AppData:oMySqlMain:Query(cSQLQuery)
                   oSQLClientes:nCursorLocation:= adUseClient
                   oSQLClientes:nCursorType:= adOpenDynamic
                   oSQLClientes:nLockType:= adLockOptimistic
                   oSQLClientes:Open()
                   oSender:lFocused:= .F.
                   oSender:Refresh()
                   IF oSQLClientes:RecCount()>0
                      oSender:Value:= :cRFC_Cliente
                      ::oNE_ClaveCliente:Value:= oSQLClientes:id_cliente
                      ::oED_Nombre:Value := oSQLClientes:nombre_cliente
                   ENDIF
                   ::oED_RFC:SetFocus(.T.)
                   ::oED_RFC:Redraw()
                   RETURN .T.
                ENDIF
               :End()
               :oParent:End()
            END WITH
            RETURN .F.
        ENDIF
        oSender:SetFocus()
        RETURN .F.
      ENDIF
  ENDIF
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD RM_BloqueosChange( oSender, nIndex, nOldIndex ) CLASS TFormBloquearRFC

   ::cBloquear:= ""
   IF nIndex == 1
      ::cBloquear:= "SI"
   ELSEIF nIndex == 2
      ::cBloquear:= "NO"
   ENDIF
   IF !::oBtnAceptar:lEnabled
      ::oBtnAceptar:lEnabled:= .T.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormBloquearRFC
   ::cBloquear:= ""
RETURN Nil

//------------------------------------------------------------------------------
METHOD RM_BloqueosExit( oSender, oNextCtl ) CLASS TFormBloquearRFC

   IF oNextCtl==::oED_RFC
      ::oBtnAceptar:lEnabled:= .F.
      oSender:nindex:= 0
   ENDIF
   ::cBloquear:= ""
   IF oSender:nIndex == 1
      ::cBloquear:= "SI"
   ELSEIF oSender:nIndex == 2
      ::cBloquear:= "NO"
   ENDIF
   IF !::oBtnAceptar:lEnabled
      ::oBtnAceptar:lEnabled:= .T.
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_NombreCienteBtnClick( oSender, nX, nY ) CLASS TFormBloquearRFC

   WITH OBJECT TFormHelpClientes()
        :New( Self )
        :lNombreCliente:= .T.
        IF !Empty( AllTrim( ::oED_NombreCiente:Value ) )
           :oEditBuscar:Value := AllTrim( ::oED_NombreCiente:Value )
        ENDIF
        :lClienteSIA:= .F.
        :lVieneDeSIA:= .F.
        :ShowModal()
        IF :nModalResult == mrOK
           ::oED_RFC:Value := :cRFC_Cliente
           ::oED_NombreCiente:Value:= :cNOM_Cliente
           ::oNE_ClaveCliente:Value:= :cID_Cliente
        ENDIF
        :End()
        :oParent:End()
   END WITH
   oSender:SetFocus(.T.)

RETURN .F.

//------------------------------------------------------------------------------
METHOD ED_NombreCienteExit( oSender, oNextCtl ) CLASS TFormBloquearRFC
  LOCAL cSQLQuery,oSQLClientes

  cSQLQuery:= "SELECT * FROM cat_clientes WHERE nombre_cliente='"+AllTrim(oSender:Value)+"'"
  oSQLClientes:= AppData:oMySqlMain:Query(cSQLQuery)
  oSQLClientes:nCursorLocation:= adUseClient
  oSQLClientes:nCursorType:= adOpenDynamic
  oSQLClientes:nLockType:= adLockOptimistic
  oSQLClientes:Open()
  IF oSQLClientes:RecCount()==0
     WITH OBJECT TFormHelpClientes()
          :New( Self )
          :lNombreCliente:= .T.
          IF !Empty( AllTrim( ::oED_NombreCiente:Value ) )
             :oEditBuscar:Value := AllTrim( ::oED_NombreCiente:Value )
          ENDIF
          :lClienteSIA:= .F.
          :lVieneDeSIA:= .F.
          :ShowModal()
          IF :nModalResult == mrOK
             ::oNE_ClaveCliente:Value:= :cID_Cliente
             ::oED_RFC:Value := :cRFC_Cliente
             ::oED_NombreCiente:Value:= :cNOM_Cliente
          ENDIF
          :End()
          :oParent:End()
     END WITH
     ::SetFocus(.T.)
     RETURN .F.
  ELSE
     oSender:value:= oSQLClientes:nombre_cliente
     ::oNE_ClaveCliente:Value:= oSQLClientes:id_cliente
     ::oED_RFC:Value:= oSQLClientes:nif
  ENDIF
  ::oRM_Bloqueos:nIndex:= 1
  ::oRM_Bloqueos:SetFocus(.T.)
  ::oBtnAceptar:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBloqueadosClick( oSender ) CLASS TFormBloquearRFC

   WITH OBJECT TFormHelpClientes():New(Self)
       :lBloqueados:= .T.
       :ShowModal()
       IF :nModalResult == mrOK
       ENDIF
   END WITH
   ::SetFocus(.T.)
   ::oED_RFC:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
