/*
 * Proyecto: FacturaCFDI
 * Fichero: ModNominas.prg
 * Descripción:
 * Autor:
 * Fecha: 29/01/2014
 */

#include "Xailer.ch"

CLASS TFormNomina FROM TForm

   COMPONENT oBV_Top
   COMPONENT oBevel1
   COMPONENT oFolder
   COMPONENT oFolderPage1
   COMPONENT oFolderPage2
   COMPONENT oFolderPage3
   COMPONENT oBV_Bottom
   COMPONENT oFolderPyD
   COMPONENT oFolderPage4
   COMPONENT oBevel2
   COMPONENT oSplitter1
   COMPONENT oBevel3
   COMPONENT oBevel4
   COMPONENT oCbxTiposDeConceptos
   COMPONENT oBevel5
   COMPONENT oBevel6
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oDBEdit1
   COMPONENT oDBEdit2
   COMPONENT oBtnAdd
   COMPONENT oBtnDel
   COMPONENT oBtnEdit
   COMPONENT oLabel3
   COMPONENT oDBComboBox1
   COMPONENT oBtnCancel
   COMPONENT oBtnSave
   COMPONENT oSplitter3
   COMPONENT oSQLConceptos
   COMPONENT oSQLEmpresas
   COMPONENT oSQLEmpleados
   COMPONENT oBrwConceptosColumn3
   COMPONENT oBevel10
   COMPONENT oFolderTablas
   COMPONENT oFolderPage5
   COMPONENT oFolderPage6
   COMPONENT oFolderPage7
   COMPONENT oFolderPage8
   COMPONENT oFolderPage9
   COMPONENT oSQLArticulosISR
   COMPONENT oBevel11
   COMPONENT oBevel12
   COMPONENT oSplitter5
   COMPONENT oDBBrowse5
   COMPONENT oCbxTablasISR
   COMPONENT oBevel13
   COMPONENT oBevel14
   COMPONENT oBtnAddLimite
   COMPONENT oBtnDelLimite
   COMPONENT oBtnEditLimite
   COMPONENT oLabel4
   COMPONENT oLabel5
   COMPONENT oLabel6
   COMPONENT oLabel7
   COMPONENT oLabel8
   COMPONENT oEditLI
   COMPONENT oEditLS
   COMPONENT oEditCF
   COMPONENT oEditEx
   COMPONENT oEditSu
   COMPONENT oBtnAddISR
   COMPONENT oBtnDelISR
   COMPONENT oBtnEditISR
   COMPONENT oLabel9
   COMPONENT oEdit_ID
   COMPONENT oLabel10
   COMPONENT oEdit_NAME
   COMPONENT oBtnOkISR
   COMPONENT oBtnCancelISR
   COMPONENT oSQLLimites
   COMPONENT oBtnCancelLimite
   COMPONENT oBtnSaveLimite
   COMPONENT oBevel15
   COMPONENT oBevel16
   COMPONENT oBevel17
   COMPONENT oBevel18
   COMPONENT oBevel19
   COMPONENT oLabel11
   COMPONENT oCbxCatSAT
   COMPONENT oTBNomina
   COMPONENT oBevel20
   COMPONENT oBevel21
   COMPONENT oSplitter6
   COMPONENT oBevel22
   COMPONENT oBrwNominas
   COMPONENT oSplitter7
   COMPONENT oBrwEmpleados
   COMPONENT oBrwConceptos
   COMPONENT oBevel23
   COMPONENT oLabel12
   COMPONENT oCbxEjercicios
   COMPONENT oSQLNominas
   COMPONENT oBrwNominasColumn3
   COMPONENT oBVEmpleados
   COMPONENT oBVConceptos
   COMPONENT oLabel13
   COMPONENT oLabel14
   COMPONENT oLabel15
   COMPONENT oDBEdit3
   COMPONENT oDBEdit4
   COMPONENT oDBEdit5
   COMPONENT oBtnBmp7
   COMPONENT oBtnBmp8
   COMPONENT oToolBar1
   COMPONENT oNoEdit1
   COMPONENT oToolBar2
   COMPONENT oBrwMovtos
   COMPONENT oBrwConceptos

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD CbxTiposDeConceptosChange( oSender, nIndex, nOldIndex )
   METHOD BrwConceptosColumn3GetData( oSender, @Value, @nImage )
   METHOD BrwConceptosColumn4GetData( oSender, @Value, @nImage )
   METHOD BtnAddISRClick( oSender )
   METHOD BtnOkISRClick( oSender )
   METHOD BtnCancelISRClick( oSender )
   METHOD AddNewNomina( oSender )

ENDCLASS

#include "ModNominas.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormNomina
  LOCAL aIsr, aRec, aMeses, dFechaUno, dFechaDos, cFechaUno, cFechaDos, nMes, nMesActual

  aMeses:= { "Enero","Febrero","Marzo","Abril","Mayo","Junio","Julio","Agosto",;
             "Septiembre","Octubre","Noviembre","Diciembre","" }

  dFechaUno:= BoM( Date() )
  dFechaDos:= EoM( Date() )
  cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero(Month( dFechaUno ),2) + "-" + StrZero( Day( dFechaUno ), 2 )
  cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero(Month( dFechaDos ),2) + "-" + StrZero( Day( dFechaDos ), 2 )

  ::oCbxTiposDeConceptos:aItems:= { "Percepciones", "Deducciones", "Incidencias", "Cuotas Obrero/Patronal"}

  WITH OBJECT ::oSQLEmpresas
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM empresas WHERE id_empresa='" + AppData:cIDCompany + "'"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          WaitOff()
          MsgStop( "ERROR: No es posible abrir archivo de empresas", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END

  WITH OBJECT ::oSQLArticulosISR
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM tabla_isr"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          WaitOff()
          MsgStop( "ERROR: No es posible abrir archivo de articulos de ISR", "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END

  WITH OBJECT ::oSQLConceptos
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM tabla_conceptos WHERE tipo_concepto='P'"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          WaitOff()
          MsgStop( "ERROR: No es posible abrir el archivo de Pedidos"+ HB_EOL() + ;
                   :cLastError, ;
                   "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END

  WITH OBJECT ::oSQLNominas
    :oDataSource:= AppData:oMySQLMain
    :cSelect    := "SELECT * FROM mov_nominas WHERE id_empresa='" + AppData:cIDCompany + "' " +;
                   "AND fecha_inicial>='" + cFechaUno + "' " + ;
                   "AND fecha_inicial<='" + cFechaDos + "'"
    IF :lOpen
       :Close()
    ENDIF
    IF !:lOpen
       :lOpen:= .T.
       IF !:lOpen
          WaitOff()
          MsgStop( "ERROR: No es posible abrir el archivo de Pedidos"+ HB_EOL() + ;
                   :cLastError, ;
                   "Error de conexion.." )
          ::Close()
          RETURN NIL
       ENDIF
    ENDIF
  END

  ::oCbxTablasISR:aItems:= {}
  aIsr:= AppData:oMySQLMain:QueryArray( "SELECT nombre_art FROM tabla_isr" )
  // MsgStop( ValToPrg( aItems ) )
  FOR EACH aRec IN aIsr
      ::oCbxTablasISR:AddItem( aRec[ 1 ] )
  NEXT

  nMesActual:= Month( Date() )
  FOR nMes:= 1 TO nMesActual
      // cMes:= Upper( Left( aMeses[nMes], 3 ) ) + "_24"
      // ::oTabMeses:AddItem( aMeses[nMes] )
  NEXT nMes
  // ::oTabMeses:nIndex:= nMesActual

  ::oLabel9:lEnabled:= .F.
  ::oLabel10:lEnabled:= .F.
  ::oEdit_ID:lEnabled:= .F.
  ::oEdit_NAME:lEnabled:= .F.
  ::oBtnOkISR:lEnabled:= .F.
  ::oBtnCancelISR:lEnabled:= .F.

  ::oFolder:nIndex:= 1

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxTiposDeConceptosChange( oSender, nIndex, nOldIndex ) CLASS TFormNomina
  LOCAL cIdConcepto

  DO CASE
     CASE nIndex == 1; cIdConcepto:= 'P'
     CASE nIndex == 2; cIdConcepto:= 'D'
     CASE nIndex == 3; cIdConcepto:= 'I'
     CASE nIndex == 4; cIdConcepto:= 'C'
  ENDCASE
  WITH OBJECT ::oSQLConceptos
       :Close()
       :cSelect    := "SELECT * FROM tabla_conceptos WHERE tipo_concepto='" + cIdConcepto + "'"
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             WaitOff()
             MsgStop( "ERROR: No es posible abrir el archivo de Pedidos"+ HB_EOL() + ;
                      :cLastError, ;
                      "Error de conexion.." )
             ::Close()
             RETURN NIL
          ENDIF
       ENDIF
  END
  ::oBrwConceptos:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwConceptosColumn3GetData( oSender, Value, nImage ) CLASS TFormNomina

  // nImage:= If( Value, 1, 2 )
  Value := If( Value, "Si", "No" )

RETURN Nil

//------------------------------------------------------------------------------
METHOD BrwConceptosColumn4GetData( oSender, Value, nImage ) CLASS TFormNomina

  // nImage:= If( Value, 1, 2 )
  Value := If( Value, "Si", "No" )
  // Value := ""

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAddISRClick( oSender ) CLASS TFormNomina

   ::oBtnAddISR:lEnabled:= .F.
   ::oBtnDelISR:lEnabled:= .F.
   ::oBtnEditISR:lEnabled:= .F.

   ::oLabel9:lEnabled:= .T.
   ::oLabel10:lEnabled:= .T.
   ::oEdit_ID:lEnabled:= .T.
   ::oEdit_NAME:lEnabled:= .T.
   ::oBtnOkISR:lEnabled:= .T.
   ::oBtnCancelISR:lEnabled:= .T.

   ::oSQLArticulosISR:AddNew()

   ::oEdit_ID:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnOkISRClick( oSender ) CLASS TFormNomina

  IF ::oSQLArticulosISR:lOnAppend() .OR. ::oSQLArticulosISR:lOnEdit()
     ::oSQLArticulosISR:Update()
     ::oCbxTablasISR:aItems:= AppData:oMySQLMain:QueryArray( "SELECT nombre_art FROM tabla_isr" )
     ::oCbxTablasISR:Refresh()
  ENDIF

  ::oLabel9:lEnabled:= .F.
  ::oLabel10:lEnabled:= .F.
  ::oEdit_ID:lEnabled:= .F.
  ::oEdit_NAME:lEnabled:= .F.
  ::oBtnOkISR:lEnabled:= .F.
  ::oBtnCancelISR:lEnabled:= .F.

  ::oBtnAddISR:lEnabled:= .T.
  ::oBtnDelISR:lEnabled:= .T.
  ::oBtnEditISR:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnCancelISRClick( oSender ) CLASS TFormNomina

  IF ::oSQLArticulosISR:lOnAppend() .OR. ::oSQLArticulosISR:lOnEdit()
     ::oSQLArticulosISR:Cancel()
  ENDIF

  ::oLabel9:lEnabled:= .F.
  ::oLabel10:lEnabled:= .F.
  ::oEdit_ID:lEnabled:= .F.
  ::oEdit_NAME:lEnabled:= .F.
  ::oBtnOkISR:lEnabled:= .F.
  ::oBtnCancelISR:lEnabled:= .F.

  ::oBtnAddISR:lEnabled:= .T.
  ::oBtnDelISR:lEnabled:= .T.
  ::oBtnEditISR:lEnabled:= .T.

RETURN Nil

//------------------------------------------------------------------------------
METHOD AddNewNomina( oSender ) CLASS TFormNomina

  WITH OBJECT TFormAbcNominas()
     :oSQLData:= ::oSQLNominas
     :New()
     IF ::oSQLNominas:lOnAppend() .OR. ::oSQLNominas:lOnEdit()
        ::oSQLNominas:Cancel()
     ENDIF
     ::oSQLNominas:AddNew()
     ::oSQLNominas:ID_EMPRESA:= AppData:cIDCompany
     ::oSQLNominas:FECHA_ELABORACION:= Date()
     ::oSQLNominas:HORA_ELABORACION:= Time()
     ::oSQLNominas:TIMBRADO         := "N"
     :ShowModal()
     IF :nModalResult == mrOK
        IF ::oSQLNominas:lOnAppend() .OR. ::oSQLNominas:lOnEdit()
           ::oSQLNominas:UpDate()
        ENDIF
     ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
