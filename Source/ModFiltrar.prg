/*
 * Proyecto: FacturaCFDI
 * Fichero: ModFiltrar.prg
 * Descripción:
 * Autor:
 * Fecha: 12/01/13
 */

#include "Xailer.ch"

CLASS TFormFilter FROM TDarkForm


   COMPONENT oBVBottom

   COMPONENT oBtnOk
   COMPONENT oBtnCancel
   COMPONENT oNE_NombreCliente
   COMPONENT oBevel1
   COMPONENT oED_FechaInicial
   COMPONENT oLabel3
   COMPONENT oED_FechaFinal
   COMPONENT oBevel2
   COMPONENT oED_RFC
   COMPONENT oBevel3
   COMPONENT oLabel2
   COMPONENT oLabel6
   COMPONENT oLabel7
   COMPONENT oLabel8
   COMPONENT oLabel9
   COMPONENT oED_ClaveCliente
   COMPONENT oRadioMenu
   COMPONENT oBevel5
   COMPONENT oED_Vendedor
   COMPONENT oNE_Vendedor
   COMPONENT oRM_TipoReporte

   DATA aClientes

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD ClaveRFCBtnClick( oSender, Value )
   METHOD ED_RFCExit( oSender, oNextCtl )
   METHOD ED_ClaveClienteBtnClick( oSender, Value )
   METHOD ED_ClaveClienteExit( oSender, oNextCtl )
   METHOD ED_VendedorExit( oSender, oNextCtl )
   METHOD ED_VendedorBtnClick( oSender, nX, nY )

ENDCLASS

#include "ModFiltrar.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormFilter

    ::oRadioMenu:nIndex:= 1
    ::oED_FechaInicial:SetFocus(.T.)
    ::oED_RFC:Value:= ""
    ::oED_ClaveCliente:Value:= ""
    ::oED_Vendedor:Value:= ""

RETURN Nil

//------------------------------------------------------------------------------
FUNCTION ValidarRangosDeFolios(oSQLVentas)
   LOCAL nFolioActual,nSigue,lRetorno

   lRetorno:= .T.
   oSQLVentas:GoTop()
   nFolioActual:= oSQLVentas:folio_venta
   nSigue:= oSQLVentas:folio_venta
   DO WHILE !oSQLVentas:EOF()
      IF nFolioActual != nSigue
         lRetorno:= .F.
         EXIT
      ENDIF
      nFolioActual:= oSQLVentas:folio_venta
      ++nSigue
      oSQLVentas:Skip()
   ENDDO

   RETURN .T.


//------------------------------------------------------------------------------
METHOD ClaveRFCBtnClick( oSender, Value ) CLASS TFormFilter

   WITH OBJECT TFormHelpClientes():New( Self )
      IF !Empty( AllTrim( ::oED_RFC:Value ) )
         :oEditBuscar:Value := AllTrim( ::oED_RFC:Value )
      ENDIF
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::oNE_NombreCliente:Value:= :cNOM_Cliente
      ENDIF
   END WITH

RETURN NIL

//------------------------------------------------------------------------------
METHOD ED_RFCExit( oSender, oNextCtl ) CLASS TFormFilter
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  IF oNextCtl == ::oRadioMenu .OR. ;
     oNextCtl == ::oRM_TipoReporte .OR. ;
     oNextCtl == ::oED_ClaveCliente .OR. ;
     oNextCtl == ::oED_Vendedor
     RETURN .T.
  ENDIF

  aClientes:= {}
  // Vacio = todos los clientes (el filtro es opcional): se puede salir.
  IF Empty(AllTrim( oSender:value ))
     ::oNE_NombreCliente:Value:= ""
     RETURN .T.
  ENDIF
  nLenRFC:= Len( AllTrim(oSender:value) )
  cRFC:= AllTrim(oSender:value )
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
    OTHER
        WITH OBJECT TFormHelpClientes():New(Self)
             IF !Empty( AllTrim(::oED_RFC:Value) )
                :oEditBuscar:Value:= AllTrim(::oED_RFC:Value)
             ENDIF
             :ShowModal()
             IF :nModalResult == mrOK
                oSender:Value:= :cRFC_Cliente
                ::oNE_NombreCliente:Value:= :cNOM_Cliente
             ENDIF
        END WITH
        oSender:SetFocus()
        RETURN .F.
  ENDCASE

RETURN .T.

//------------------------------------------------------------------------------
METHOD ED_ClaveClienteBtnClick( oSender, Value ) CLASS TFormFilter

   WITH OBJECT TFormHelpClientes():New( Self )
      :oRadioBuscar:nIndex:= 1
      IF !Empty( AllTrim( ::oSender:Value ) )
         :oEditBuscar:Value := AllTrim( ::oSender:Value )
      ENDIF
      :ShowModal()
      IF :nModalResult == mrOK
         oSender:Value := :cRFC_Cliente
         ::oNE_NombreCliente:Value:= :cNOM_Cliente
      ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ClaveClienteExit( oSender, oNextCtl ) CLASS TFormFilter
  LOCAL cSQLQuery, aClientes, cRFC, cChar, nLenRFC, nMes, nDia

  IF oNextCtl == ::oRadioMenu .OR. ;
     oNextCtl == ::oRM_TipoReporte .OR. ;
     oNextCtl == ::oED_RFC .OR. ;
     oNextCtl == ::oED_Vendedor
     RETURN .T.
  ENDIF
  // Vacio = todos los clientes (el filtro es opcional): se puede salir.
  IF Empty(AllTrim( oSender:value ))
     RETURN .T.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_VendedorBtnClick( oSender, Value ) CLASS TFormFilter

   WITH OBJECT TFormHlpEmpleados():New(Self)
       :ShowModal()
       IF :nModalResult == mrOK
          oSender:Value:= :cID_Empleado
          ::oNE_Vendedor:Value:= :cNAME_Empleado
       ENDIF
   END WITH
   ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_VendedorExit( oSender, oNextCtl ) CLASS TFormFilter
  LOCAL cSQLQuery, cNombre

  cSQLQuery:= "SELECT nombre_empleado FROM cat_empleados WHERE id_empleado='"+AllTrim(oSender:value)+"'"
  cNombre:= AppData:oMySQLMain:QueryValue(cSQLQuery)
  IF cNombre!=NIL .and. !Empty(cNombre)
     ::oNE_Vendedor:Value:= cNombre
  ELSE
     ::oNE_Vendedor:Value:= "EMPLEADO NO * EXISTE *"
  ENDIF
  ::SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
