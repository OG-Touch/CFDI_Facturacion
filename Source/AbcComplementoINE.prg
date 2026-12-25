/*
 * Proyecto: CFDI
 * Fichero: AbcComplementoINE.prg
 * Descripción:
 * Autor:
 * Fecha: 16/06/2016
 */

#include "Xailer.ch"

CLASS TFormINE FROM TForm

   COMPONENT oGroupBox1
   COMPONENT oLabel1
   COMPONENT oCbxProceso
   COMPONENT oLabel2
   COMPONENT oCbxComite
   COMPONENT oLabel3
   COMPONENT oED_ContaProceso
   COMPONENT oGroupBox2
   COMPONENT oBevel1
   COMPONENT oBrwEntidades
   COMPONENT oBtnNuevo
   COMPONENT oBtnBorrar
   COMPONENT oBevel3
   COMPONENT oSQLComplemento
   COMPONENT oSQL_INE
   COMPONENT oBtnCloseAll
   COMPONENT oBtnEditarProceso
   COMPONENT oBtnSaveProceso
   COMPONENT oBevel4
   COMPONENT oBtnGrabar
   COMPONENT oBtnUndo
   COMPONENT oBevel5
   COMPONENT oLabel4
   COMPONENT oCbxEntidad
   COMPONENT oLabel5
   COMPONENT oCbxAmbito
   COMPONENT oLabel6
   COMPONENT oED_ContaEntidad

   DATA cID_FACTURA

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD BtnNuevoClick( oSender )
   METHOD BtnBorrarClick( oSender )
   METHOD CbxProcesoChange( oSender, nIndex, nOldIndex )
   METHOD CbxComiteExit( oSender, oNextCtl )
   METHOD BtnGrabarClick( oSender )
   METHOD BtnUndoClick( oSender )
   METHOD BtnSaveProcesoClick( oSender )
   METHOD BtnEditarProcesoClick( oSender )

ENDCLASS

#include "AbcComplementoINE.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormINE
   LOCAL cSQLQuery, aEntidad

   WITH OBJECT ::oSQLComplemento
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT * FROM det_complemento WHERE "+;
                 "id_empresa='"+AppData:cIDCompany+"' AND "+;
                 "folio_factura='"+::cID_FACTURA+"'"
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         AvisoGrande( "ERROR: No es posible abrir archivo de articulos", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END
   WITH OBJECT ::oSQL_INE
      :oDataSource:= AppData:oMySQLMain
      :cSelect:= "SELECT * FROM det_complemento_ine WHERE "+;
                 "id_empresa='"+AppData:cIDCompany+"' AND "+;
                 "folio_factura='"+::cID_FACTURA+"'"
      :lOpen := .T.
      IF !:lOpen
         Wait_Off()
         AvisoGrande( "ERROR: No es posible abrir archivo de articulos", "Error de conexion.." )
         ::Close()
         RETURN NIL
      ENDIF
   END
   cSQLQuery:= "SELECT id_entidad,nombre_entidad FROM cat_entidades"
   aEntidad:= AppData:oMySQLMain:QueryArray(cSQLQuery)
   WITH OBJECT ::oCbxEntidad
        :aItems:= ArrayCol( aEntidad, 2 )
        :aItemsBound := ArrayCol( aEntidad, 1 )
   END WITH
   WITH OBJECT ::oCbxAmbito
        :aItems:= {"Local","Federal"}
        :aItemsBound:= {"Local","Federal"}
   END WITH
   WITH OBJECT ::oCbxComite
        :aItems:= {"Ejecutivo Nacional", "Ejecutivo Estatal"}
        :aItemsBound:= {"Ejecutivo Nacional", "Ejecutivo Estatal"}
   END WITH
   WITH OBJECT ::oCbxProceso
        :aItems:= {"Ordinario","Precampaña","Campaña"}
        :aItemsBound:= {"Ordinario","Precampaña","Campaña"}
   END WITH
   ::oED_ContaProceso:lEnabled:= .F.
   ::oBevel1:lEnabled:= .F.
   ::oBevel4:lEnabled:= .F.
   ::oGroupBox2:lEnabled:= .F.
   ::oBevel5:lEnabled:= .F.
   ::oBtnSaveProceso:lEnabled:= .F.
   ::oBtnEditarProceso:lEnabled:= .F.

   IF ::oSQLComplemento:RecCount() = 0
      ::oSQLComplemento:AddNew()
      ::oCbxProceso:SetFocus()
      ::oBtnSaveProceso:lEnabled:= .T.
   ELSE
      ::oBtnEditarProceso:lEnabled:= .T.
      ::oCbxProceso:Value:= ::oSQLComplemento:tipo_proceso
      ::oCbxComite:Value:= ::oSQLComplemento:tipo_comite
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNuevoClick( oSender ) CLASS TFormINE
   ::oSQL_INE:AddNew()
   ::oCbxEntidad:SetFocus()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBorrarClick( oSender ) CLASS TFormINE
   ::oBrwEntidades:Delete()
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxProcesoChange( oSender, nIndex, nOldIndex ) CLASS TFormINE
  IF oSender:value="Ordinario"
     ::oGroupBox2:lEnabled:= .F.
  ELSEIF oSender:value="Precampaña"
     // ::oCbxComite:lEnabled:= .F.
     // ::oED_ContaProceso:lEnabled:= .F.
  ELSEIF oSender:value="Campaña"
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxComiteExit( oSender, oNextCtl ) CLASS TFormINE

   IF oSender:value= "Ejecutivo Nacional"
      IF ::oCbxProceso:Value="Ordinario"
         ::oED_ContaProceso:lEnabled:= .T.
      ELSE
         ::oED_ContaProceso:lEnabled:= .F.
      ENDIF
   ELSE
      ::oED_ContaProceso:lEnabled:= .F.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnGrabarClick( oSender ) CLASS TFormINE
   IF ::oSQL_INE:lOnAppend()
      IF ::oSQLComplemento:RecCount()=0
         IF ::oSQLComplemento:lOnAppend()
            ::oSQLComplemento:ID_EMPRESA:= AppData:cIDCompany
            ::oSQLComplemento:FOLIO_FACTURA:= ::cID_FACTURA
            ::oSQLComplemento:Update()
         ENDIF
      ENDIF
   ENDIF
   IF ::oSQL_INE:lOnAppend() .OR. ::oSQL_INE:lOnEdit()
      ::oSQL_INE:ID_EMPRESA:= AppData:cIDCompany
      ::oSQL_INE:FOLIO_FACTURA:= ::cID_FACTURA
      ::oSQL_INE:Update()
   ENDIF
   ::oBevel4:lEnabled:= .F.
   ::oCbxEntidad:lEnabled:= .F.
   ::oCbxAmbito:lEnabled:= .F.
   ::oED_ContaEntidad:lEnabled:= .F.
   ::oBrwEntidades:SetFocus()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnUndoClick( oSender ) CLASS TFormINE
   IF ::oSQL_INE:lOnAppend() .OR. ::oSQL_INE:lOnEdit()
      ::oSQL_INE:Cancel()
   ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveProcesoClick( oSender ) CLASS TFormINE

   IF ::oCbxProceso:Value="Ordinario"
      IF ::oCbxComite:Value="Ejecutivo Nacional"
         IF Empty( AllTrim(::oED_ContaProceso:Value) )
            AvisoGrande("NO TIENE VALOR EL CAMPO DE CONTABILIDAD")
            ::oED_ContaProceso:SetFocus()
            RETURN .T.
         ENDIF
         IF ::oSQLComplemento:lOnAppend() .OR. ::oSQLComplemento:lOnEdit()
            ::oSQLComplemento:Update()
         ENDIF
         oSender:lEnabled:= .F.
         ::oBtnCloseAll:SetFocus()
         RETURN .T.
      ELSE
         ::oGroupBox2:lEnabled:= .T.
         ::oBevel1:lEnabled:= .T.
         ::oBevel4:lEnabled:= .F.
      ENDIF
   ELSE
      ::oGroupBox2:lEnabled:= .T.
      ::oBevel1:lEnabled:= .T.
      ::oBevel4:lEnabled:= .F.
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditarProcesoClick( oSender ) CLASS TFormINE
   ::oSQLComplemento:Edit()
   oSender:lEnabled:= .F.
   ::oBtnSaveProceso:lEnabled:= .T.
   ::oCbxProceso:SetFocus()
RETURN Nil

//------------------------------------------------------------------------------
