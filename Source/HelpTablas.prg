/*
 * Proyecto: SoftAdmin
 * Fichero: HelpTablas.prg
 * Descripción:
 * Autor:
 * Fecha: 22/07/2009
 */

#include "Xailer.ch"

CLASS TFormHelpTablas FROM TForm

   COMPONENT oBrwTabla
   COMPONENT oBevel1
   COMPONENT oBtnOkTablas
   COMPONENT oBtnCancelTablas
   COMPONENT oBtnAgregar
   COMPONENT oBtnEditar
   COMPONENT oBtnBorrar
   COMPONENT oBevel2
   COMPONENT oLB_Seek

   PROPERTY oSQLTable WRITE INLINE ::SetTableSQL( Value )
   DATA     aFields   INIT {}
   DATA     cID_Codigo,cDES_Nombre,cTableName

   METHOD CreateForm()

   METHOD BrwTablaDblClick( oSender, nKeys, nCol, nRow )
   METHOD BtnAgregarClick( oSender )
   METHOD BtnEditarClick( oSender )
   METHOD FormInitialize( oSender )
   METHOD SetTableSQL( oSQLTable )
   METHOD BrwTablaSeek( oSender, cSeek )
   METHOD BtnOkTablasClick( oSender )
   METHOD BtnBorrarClick( oSender )

ENDCLASS

#include "HelpTablas.xfm"

//------------------------------------------------------------------------------
METHOD SetTableSQL( oSQLTable ) CLASS TFormHelpTablas
   Local oCol, xField, cHeader, cField, nFor

   oSQLTable:GoTop()
   IF Len( ::aFields ) > 0
      WITH OBJECT ::oBrwTabla
         :aCols := {}
         FOR nFor := 1 to Len( ::aFields )
             xField:= ::aFields[ nFor ]
             if Valtype( xField ) == "A"
                cField  := xField[ 1 ]
                cHeader := xField[ 2 ]
             else
                cField  := xField
                cHeader := xField
             endif
             WITH OBJECT oCol:= TDBBrwColumn():New( ::oBrwTabla )
                :oFont:= TFont():Create( "Consolas", 12, 0, 500 )
                :cHeader:= cHeader
                :oDataField:= oSQLTable:oFieldByName( cField )
                IF nFor==2
                   :nWidth:= 300
                ENDIF
             END
             :AddCol( oCol )
         NEXT
      END OBJECT
   endif
   ::oBrwTabla:oDataSet:= oSQLTable

RETURN NIL

//------------------------------------------------------------------------------
METHOD BrwTablaDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormHelpTablas
    ::oBtnOkTablas:Click()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAgregarClick( oSender ) CLASS TFormHelpTablas
  LOCAL nLastRec, cSQLQuery

    DO CASE
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_pago")
          cSQLQuery:= "SELECT id_formaspago FROM cat_formaspago WHERE id_formaspago='"
          WITH OBJECT TFormAbcTablas():New()
                :cText:= "Agregar forma de pago"
                :nTabla:= 1
                :oED_Clave:oDataSet := ::oBrwTabla:oDataSet
                :oED_Nombre:oDataSet:= ::oBrwTabla:oDataSet
                :oED_Clave:oDataField := "id_formaspago"
                :oED_Nombre:oDataField:= "nombre_pago"
                ::oBrwTabla:oDataSet:AddNew()
                :oED_Clave:Value:= nLastRec
                :ShowModal()
                IF :nModalResult = mrOK
                   ::oBrwTabla:oDataSet:Update()
                ELSE
                   ::oBrwTabla:oDataSet:Cancel()
                ENDIF
                :Close()
          END WITH
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_relacion")
          cSQLQuery:= "SELECT id_relacion FROM cat_tiporelacion_sat WHERE id_formaspago='"
          WITH OBJECT TFormAbcTablas():New()
                :cText:= "Agregar tipo de relación"
                :nTabla:= 1
                :oED_Clave:oDataSet := ::oBrwTabla:oDataSet
                :oED_Nombre:oDataSet:= ::oBrwTabla:oDataSet
                :oED_Clave:oDataField := "id_relacion"
                :oED_Nombre:oDataField:= "nombre_relacion"
                ::oBrwTabla:oDataSet:AddNew()
                :oED_Clave:Value:= nLastRec
                :ShowModal()
                IF :nModalResult = mrOK
                   ::oBrwTabla:oDataSet:Update()
                ELSE
                   ::oBrwTabla:oDataSet:Cancel()
                ENDIF
                :Close()
          END WITH
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_usocfdi")
            WITH OBJECT TFormAbcTablas():New()
                 :cText:= "Agregar usos de cfdi"
                 :nTabla:= 2
                 :oED_Clave:oDataSet := ::oBrwTabla:oDataSet
                 :oED_Nombre:oDataSet:= ::oBrwTabla:oDataSet
                 :oED_Clave:oDataField := "id_usocfdi"
                 :oED_Nombre:oDataField:= "nombre_usocfdi"
                 ::oBrwTabla:oDataSet:AddNew()
                 :ShowModal()
                 IF :nModalResult = mrOK
                    ::oBrwTabla:oDataSet:Update()
                 ELSE
                    ::oBrwTabla:oDataSet:Cancel()
                 ENDIF
            END WITH
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_regimen")
            WITH OBJECT TFormAbcTablas():New()
                 :cText:= "Agregar usos de cfdi"
                 :nTabla:= 3
                 :oED_Clave:oDataSet := ::oBrwTabla:oDataSet
                 :oED_Nombre:oDataSet:= ::oBrwTabla:oDataSet
                 :oED_Clave:oDataField := "id_regimen"
                 :oED_Nombre:oDataField:= "nombre_regimen"
                 ::oBrwTabla:oDataSet:AddNew()
                 :ShowModal()
                 IF :nModalResult = mrOK
                    ::oBrwTabla:oDataSet:Update()
                 ELSE
                    ::oBrwTabla:oDataSet:Cancel()
                 ENDIF
            END WITH
    ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnEditarClick( oSender ) CLASS TFormHelpTablas

    DO CASE
     CASE ::oBrwTabla:oDataSet:FieldExist("nombre_pago")
            WITH OBJECT TFormAbcTablas():New()
                 :cText:= "Editar forma de pago"
                 :nTabla:= 1
                 :oED_Clave:oDataSet := ::oBrwTabla:oDataSet
                 :oED_Nombre:oDataSet:= ::oBrwTabla:oDataSet
                 :oED_Clave:oDataField := "id_formaspago"
                 :oED_Nombre:oDataField:= "nombre_pago"
                 ::oBrwTabla:oDataSet:Edit()
                 :oED_Clave:lEnabled:= .F.
                 :ShowModal()
                 IF :nModalResult = mrOK
                    ::oBrwTabla:oDataSet:Update()
                 ELSE
                    ::oBrwTabla:oDataSet:Cancel()
                 ENDIF
            END WITH
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_relacion")
          WITH OBJECT TFormAbcTablas():New()
                :cText:= "Agregar tipo de relación"
                :nTabla:= 1
                :oED_Clave:oDataSet := ::oBrwTabla:oDataSet
                :oED_Nombre:oDataSet:= ::oBrwTabla:oDataSet
                :oED_Clave:oDataField := "id_relacion"
                :oED_Nombre:oDataField:= "nombre_relacion"
                ::oBrwTabla:oDataSet:Edit()
                :oED_Clave:lEnabled:= .F.
                :ShowModal()
                IF :nModalResult = mrOK
                   ::oBrwTabla:oDataSet:Update()
                ELSE
                   ::oBrwTabla:oDataSet:Cancel()
                ENDIF
                :Close()
          END WITH

     CASE ::oBrwTabla:oDataSet:FieldExist("nombre_usocfdi")
            WITH OBJECT TFormAbcTablas():New()
                 :cText:= "Editar uso de cfdi"
                 :nTabla:= 1
                 :oED_Clave:oDataSet := ::oBrwTabla:oDataSet
                 :oED_Nombre:oDataSet:= ::oBrwTabla:oDataSet
                 :oED_Clave:oDataField := "id_usocfdi"
                 :oED_Nombre:oDataField:= "nombre_usocfdi"
                 ::oBrwTabla:oDataSet:Edit()
                 :oED_Clave:lEnabled:= .F.
                 :ShowModal()
                 IF :nModalResult = mrOK
                    ::oBrwTabla:oDataSet:Update()
                 ELSE
                    ::oBrwTabla:oDataSet:Cancel()
                 ENDIF
            END WITH
     CASE ::oBrwTabla:oDataSet:FieldExist("nombre_regimen")
            WITH OBJECT TFormAbcTablas():New()
                 :cText:= "Editar régimen fiscal"
                 :nTabla:= 1
                 :oED_Clave:oDataSet := ::oBrwTabla:oDataSet
                 :oED_Nombre:oDataSet:= ::oBrwTabla:oDataSet
                 :oED_Clave:oDataField := "id_regimen"
                 :oED_Nombre:oDataField:= "nombre_regimen"
                 ::oBrwTabla:oDataSet:Edit()
                 :oED_Clave:lEnabled:= .F.
                 :ShowModal()
                 IF :nModalResult = mrOK
                    ::oBrwTabla:oDataSet:Update()
                 ELSE
                    ::oBrwTabla:oDataSet:Cancel()
                 ENDIF
            END WITH
    ENDCASE
RETURN Nil

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormHelpTablas
   ::oBrwTabla:oSeek:= ::oLB_Seek
   ::oBrwTabla:GoTop()
   ::oBrwTabla:SetFocus()
RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwTablaSeek( oSender, cSeek ) CLASS TFormHelpTablas
  LOCAL cSearch

  IF oSender:oDataSet:FieldExist("nombre_formapago")
     cSearch:= oSender:oDataSet:Locate( "nombre_formapago LIKE '%"+cSeek+"%'" )
  ENDIF
  IF oSender:oDataSet:FieldExist("nombre_relacion")
     cSearch:= oSender:oDataSet:Locate( "nombre_relacion LIKE '%"+cSeek+"%'" )
  ENDIF
  IF oSender:oDataSet:FieldExist("nombre_usocfdi")
     cSearch:= oSender:oDataSet:Locate( "nombre_usocfdi LIKE '%"+cSeek+"%'" )
  ENDIF
  IF oSender:oDataSet:FieldExist("nombre_regimen")
     cSearch:= oSender:oDataSet:Locate( "nombre_regimen LIKE '%"+cSeek+"%'" )
  ENDIF

RETURN cSearch

//------------------------------------------------------------------------------
METHOD BtnOkTablasClick( oSender ) CLASS TFormHelpTablas

    DO CASE
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_relacion")
            ::cID_Codigo:= ::oBrwTabla:oDataSet:id_relacion
            ::cDES_Nombre:= ::oBrwTabla:oDataSet:nombre_relacion
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_pago")
            ::cID_Codigo:= ::oBrwTabla:oDataSet:id_formaspago
            ::cDES_Nombre:= ::oBrwTabla:oDataSet:nombre_pago
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_metodopago")
            ::cID_Codigo:= ::oBrwTabla:oDataSet:id_metodopago
            ::cDES_Nombre:= ::oBrwTabla:oDataSet:nombre_metodopago
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_impuesto")
            ::cID_Codigo:= ::oBrwTabla:oDataSet:id_impuesto
            ::cDES_Nombre:= ::oBrwTabla:oDataSet:nombre_impuesto
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_usocfdi")
            ::cID_Codigo:= ::oBrwTabla:oDataSet:id_usocfdi
            ::cDES_Nombre:= ::oBrwTabla:oDataSet:nombre_usocfdi
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_regimen")
            ::cID_Codigo:= ::oBrwTabla:oDataSet:id_regimen
            ::cDES_Nombre:= ::oBrwTabla:oDataSet:nombre_regimen
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_mes")
            ::cID_Codigo:= ::oBrwTabla:oDataSet:id_mes
            ::cDES_Nombre:= ::oBrwTabla:oDataSet:nombre_mes
       CASE ::oBrwTabla:oDataSet:FieldExist("nombre_periodo")
            ::cID_Codigo:= ::oBrwTabla:oDataSet:id_periodo
            ::cDES_Nombre:= ::oBrwTabla:oDataSet:nombre_periodo
    ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBorrarClick( oSender ) CLASS TFormHelpTablas
  LOCAL cMsg

  DO CASE
     CASE ::oBrwTabla:oDataSet:FieldExist("nombre_relacion")
        cMsg:= "ESTA SEGURO DE ELIMINAR LA <TIPO DE RELACIION> SELECCIONADO"
        IF PreguntaGrande(cMsg, "Oregano Software, CFDI")
           Wait_On("Eliminando del servidor..." )
           ::oBrwTabla:oDataSet:Delete()
           Wait_Off()
        ENDIF
     CASE ::oBrwTabla:oDataSet:FieldExist("nombre_formapago")
        cMsg:= "ESTA SEGURO DE ELIMINAR LA <FORMA DE PAGO> SELECCIONADA"
        IF PreguntaGrande(cMsg, "Oregano Software, CFDI")
           Wait_On("Eliminando del servidor..." )
           ::oBrwTabla:oDataSet:Delete()
           Wait_Off()
        ENDIF
     CASE ::oBrwTabla:oDataSet:FieldExist("nombre_usocfdi")
        cMsg:= "ESTA SEGURO DE ELIMINAR EL <USO DE CFDI> SELECCIONADO"
        IF PreguntaGrande(cMsg, "Oregano Software, CFDI")
           Wait_On("Eliminando del servidor..." )
           ::oBrwTabla:oDataSet:Delete()
           Wait_Off()
        ENDIF
     CASE ::oBrwTabla:oDataSet:FieldExist("nombre_regimen")
        cMsg:= "ESTA SEGURO DE ELIMINAR EL <REGIMEN FISCAL> SELECCIONADO"
        IF PreguntaGrande(cMsg, "Oregano Software, CFDI")
           Wait_On("Eliminando del servidor..." )
           ::oBrwTabla:oDataSet:Delete()
           Wait_Off()
        ENDIF

  ENDCASE
RETURN Nil
