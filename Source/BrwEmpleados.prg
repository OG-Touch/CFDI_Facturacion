/*
 * Proyecto: OreganoGourmet
 * Fichero: BrwEmpleados.prg
 * Descripción:
 * Autor:
 * Fecha: 07/12/2011
 */

#include "Xailer.ch"

CLASS TFormEmpleados FROM TForm

   COMPONENT oBrwEmpleadosColumn2
   COMPONENT oSQLEmpleados
   COMPONENT oBevelTop
   COMPONENT oFolderMain
   COMPONENT oFPEmpleado
   COMPONENT oBrwEmpleados
   COMPONENT oFPAbc
   COMPONENT oGroupBox1
   COMPONENT oLabel7
   COMPONENT oLabel8
   COMPONENT oLabel9
   COMPONENT oLabel10
   COMPONENT oLabel11
   COMPONENT oLabel12
   COMPONENT oLabel13
   COMPONENT oLabel14
   COMPONENT oLabel15
   COMPONENT oLabel16
   COMPONENT oLabel17
   COMPONENT oLabel18
   COMPONENT oClave
   COMPONENT oBtnAuto
   COMPONENT oNombre
   COMPONENT oPaterno
   COMPONENT oMaterno
   COMPONENT oDomicilio
   COMPONENT oColonia
   COMPONENT oMunicipio
   COMPONENT oCiudad
   COMPONENT oEstado
   COMPONENT oCP
   COMPONENT oRFC
   COMPONENT oCURP
   COMPONENT oGroupBox2
   COMPONENT oLabel19
   COMPONENT oTelefono
   COMPONENT oMovil
   COMPONENT oLabel20
   COMPONENT oLabel21
   COMPONENT oEmail
   COMPONENT oGroupBox3
   COMPONENT oImage2
   COMPONENT oBtnFoto
   COMPONENT oGroupBox4
   COMPONENT oBrwEmpleadosColumn1
   COMPONENT oSplitter4
   COMPONENT oSQLEmpresas
   COMPONENT oLabel22
   COMPONENT oLabel23
   COMPONENT oLabel24
   COMPONENT oLabel25
   COMPONENT oLabel26
   COMPONENT oGroupBox5
   COMPONENT oLabel27
   COMPONENT oLabel28
   COMPONENT oLabel30
   COMPONENT oDateEdit1
   COMPONENT oMaskEdit1
   COMPONENT oMaskEdit2
   COMPONENT oMaskEdit3
   COMPONENT oMaskEdit4
   COMPONENT oCbxContrato
   COMPONENT oCbxJornada
   COMPONENT oCbxJornada
   COMPONENT oLabel34
   COMPONENT oCbxSexo
   COMPONENT oCbxEdoCivil
   COMPONENT oLabel35
   COMPONENT oLabel36
   COMPONENT oCbxTipoSueldo
   COMPONENT oLabel33
   COMPONENT oED_NumeroIMSS
   COMPONENT oLabel37
   COMPONENT oCbxTipoNomina
   COMPONENT oBevel4
   COMPONENT oFolderDatos
   COMPONENT oFPDatosGen
   COMPONENT oFPDatosWork
   COMPONENT oBevel5
   COMPONENT oBVRecords
   COMPONENT oBVMenu
   COMPONENT oBtnSave
   COMPONENT oBtnCancel
   COMPONENT oBVDelete
   COMPONENT oLabel38
   COMPONENT oBtnOkDel
   COMPONENT oBtnCancelDel
   COMPONENT oBtnTop
   COMPONENT oBtnPrevius
   COMPONENT oBtnNext
   COMPONENT oBtnBottom
   COMPONENT oOptionList1
   COMPONENT oLabel31
   COMPONENT oCbxPuestos
   COMPONENT oLabel32
   COMPONENT oCbxDeptos
   COMPONENT oLabel39
   COMPONENT oCbxRegimen
   COMPONENT oLabel40
   COMPONENT oDBComboBox2
   COMPONENT oGroupBox6
   COMPONENT oLabel41
   COMPONENT oED_CreditoInfonavit
   COMPONENT oLabel42
   COMPONENT oCbxMovInfonavit
   COMPONENT oLabel43
   COMPONENT oCbxCalInfonavit
   COMPONENT oED_ValorInfonavit
   COMPONENT oLabel44
   COMPONENT oLabel45
   COMPONENT oED_FechaInfonavit

   DATA oSayNombre
   DATA oSayPaterno
   DATA oSayMaterno
   DATA hBmpEBar
   DATA oBrush, lBorrar

   METHOD CreateForm()
   METHOD FormInitialize( oSender )

   METHOD FormPaint( oSender, hDC, @cPaintStruct )
   METHOD BrwEmpleadosDblClick( oSender, nKeys, nCol, nRow )
   METHOD CreateDataSource( oSender )
   METHOD BtnAutoClick( oSender )

   METHOD EditWorker( oSender )
   METHOD EnableCtrls( lEnable )
   METHOD FolderMainChange( oSender, nIndex, nFromTab )

   METHOD BtnSaveClick( oSender )
   METHOD BtnCancelClick( oSender )
   METHOD BtnOkDelClick( oSender )
   METHOD BtnTopClick( oSender )
   METHOD BtnPreviusClick( oSender )
   METHOD BtnNextClick( oSender )
   METHOD BtnBottomClick( oSender )

ENDCLASS

#include "BrwEmpleados.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormEmpleados

  ::oBVDelete:Hide()

  WITH OBJECT ::oSQLEmpleados
      :oDataSource    := AppData:oSQLiteMain
      :cSelect        := "SELECT * FROM empleados ORDER BY id_empleado"
      IF :lOpen
         :Close()
      ENDIF
      :Open()
      IF !:lOpen
         MsgStop( "ERROR: NO ES POSIBLE ABRIR LA TABLA DE EMPLEADOS", "ERROR DE CONEXION.." )
         RETURN NIL
      ENDIF
  END
  WITH OBJECT ::oCbxContrato
       :aItems:= { "Permanente", ;
                   "Eventual", ;
                   "Construcción", ;
                   "Campo"}
       :aItemsBound:= { "Permanente", ;
                        "Eventual", ;
                        "Construcción", ;
                        "Campo" }
  END WITH
  WITH OBJECT ::oCbxEdoCivil
       ::oCbxEdoCivil:aItems     := { "Soltero", ;
                                      "Casado", ;
                                      "Divorciado", ;
                                      "Viudo", ;
                                      "Union libre" }
       ::oCbxEdoCivil:aItemsBound:= { "Soltero", ;
                                      "Casado", ;
                                      "Divorciado", ;
                                      "Viudo", ;
                                      "Union libre" }
  END WITH
  WITH OBJECT ::oCbxSexo
       ::oCbxSexo:aItems     := { "Masculino", ;
                                  "Femenino" }
       ::oCbxSexo:aItemsBound:= { "Masculino", ;
                                  "Femenino" }
  END WITH
  WITH OBJECT ::oCbxRegimen
       :aItems:= { "Sueldos y Salarios", ;
                   "Jubilados", ;
                   "Pensionados", ;
                   "Cooperativista", ;
                   "Integrante de AC", ;
                   "Miembro de consejo", ;
                   "Comisionista", ;
                   "Honorarios", ;
                   "Accionista" }
       :aItemsBound:= { "Sueldos y Salarios", ;
                        "Jubilados", ;
                        "Pensionados", ;
                        "Cooperativista", ;
                        "Integrante de AC", ;
                        "Miembro de consejo", ;
                        "Comisionista", ;
                        "Honorarios", ;
                        "Accionista" }
  END WITH
  WITH OBJECT ::oCbxTipoSueldo
       :aItems     := { "Fijo",;
                        "Variable", ;
                        "Mixto" }
       :aItemsBound:= { "Fijo", ;
                        "Variable", ;
                        "Mixto" }
  END WITH


  ::lBorrar:= .F.

  ::oBVMenu:lEnabled:= .F.
  ::oBtnAuto:Cargo:= .T.

  ::EnableCtrls(.F.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD EditWorker( oSender ) CLASS TFormEmpleados
RETURN Nil

//------------------------------------------------------------------------------
STATIC FUNCTION UpperToLower( oField, xValue )
  LOCAL cLower
  LOCAL cStrLines:= ""
  LOCAL nCommaPos := 0

  cLower:= Lower( xValue )

  DO WHILE Len( cLower ) > 0
     nCommaPos := at( " ", cLower )
     IF nCommaPos > 0
        cStrLines+= Upper( Left( cLower, 1 )) + SUBSTR( cLower, 2, nCommaPos - 1 ) + ""
        cLower   := SubStr( cLower, nCommaPos + 2 )
     ELSE
        cStrLines+= cLower
        cLower := ''
     ENDIF
  ENDDO

  xValue:= cStrLines

  RETURN NIL

//------------------------------------------------------------------------------
METHOD FormPaint( oSender, hDC, cPaintStruct ) CLASS TFormEmpleados

  ::oFolderMain:nIndex:= 1
  ::oBrwEmpleados:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwEmpleadosDblClick( oSender, nKeys, nCol, nRow ) CLASS TFormEmpleados

   ::EditEmpleados()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CreateDataSource( oSender ) CLASS TFormEmpleados
   oSender:oDataSet:= ::oSQLEmpleados
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAutoClick( oSender ) CLASS TFormEmpleados

  IF ::oClave:cargo
     ::oClave:value:= PADR("<Automatico>",12)
     ::oClave:lEnabled:= .F.
     ::oNombre:SetFocus()
     ::oClave:cargo:= .F.
  ELSE
     ::oClave:lEnabled:= .T.
     ::oClave:value:= Space(5)
     ::oClave:SetFocus()
     ::oClave:cargo:= .T.
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD EnableCtrls( lEnable ) CLASS TFormEmpleados

  ::oBtnFoto:lEnabled  := lEnable
  ::oGroupBox1:lEnabled:= lEnable
  ::oGroupBox2:lEnabled:= lEnable
  ::oGroupBox3:lEnabled:= lEnable
  ::oGroupBox4:lEnabled:= lEnable
  ::oGroupBox5:lEnabled:= lEnable

RETURN NIL

//------------------------------------------------------------------------------
METHOD FolderMainChange( oSender, nIndex, nFromTab ) CLASS TFormEmpleados

  IF ::oSQLEmpleados:lOnAppend() .OR. ::oSQLEmpleados:lOnEdit()
     ::oSQLEmpleados:Cancel()
     ::EnableCtrls(.F.)
  ENDIF
  IF nIndex=1
     IF ::lBorrar
        ::oBVDelete:lEnabled:= .F.
        ::oBVDelete:Hide()
        ::oBVRecords:Show()
        ::oBVMenu:Show()
        ::lBorrar:= .F.
     ENDIF
  ENDIF

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnSaveClick( oSender ) CLASS TFormEmpleados
   LOCAL cPrecio

   IF ::oSQLEmpleados:lOnAppend() .OR. ::oSQLEmpleados:lOnEdit()
      ::oSQLEmpleados:Update()
   ENDIF
  ::oBVMenu:lEnabled:= .F.
  ::oGroupBox1:lEnabled:= .F.
  ::oGroupBox2:lEnabled:= .F.
  ::oGroupBox3:lEnabled:= .F.
  ::oGroupBox4:lEnabled:= .F.
  ::oGroupBox5:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelClick( oSender ) CLASS TFormEmpleados

  IF ::oSQLEmpleados:lOnAppend() .OR. ::oSQLEmpleados:lOnEdit()
     ::oSQLEmpleados:Cancel()
  ENDIF

  ::oBVMenu:lEnabled:= .F.
  ::oGroupBox1:lEnabled:= .F.
  ::oGroupBox2:lEnabled:= .F.
  ::oGroupBox3:lEnabled:= .F.
  ::oGroupBox4:lEnabled:= .F.
  ::oGroupBox5:lEnabled:= .F.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkDelClick( oSender ) CLASS TFormEmpleados

  ::oSQLEmpleados:Delete()

  ::lBorrar:= .F.
  ::oBVRecords:Show()
  ::oBVMenu:Show()

  ::oFolder:nIndex:= 1
  ::oBVDelete:Hide()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnTopClick( oSender ) CLASS TFormEmpleados
   IF ::oSQLEmpleados:RecCount() > 0
      ::oSQLEmpleados:GoTop()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnPreviusClick( oSender ) CLASS TFormEmpleados
   IF ::oSQLEmpleados:RecCount() > 0
      ::oSQLEmpleados:Skip(-1)
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnNextClick( oSender ) CLASS TFormEmpleados
   IF ::oSQLEmpleados:RecCount() > 0
      ::oSQLEmpleados:Skip()
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnBottomClick( oSender ) CLASS TFormEmpleados
  IF ::oSQLEmpleados:RecCount() > 0
     ::oSQLEmpleados:GoBottom()
  ENDIF
RETURN Nil

//------------------------------------------------------------------------------
