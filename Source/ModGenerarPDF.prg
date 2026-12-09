/*
 * Proyecto: CFDI_SIA
 * Fichero: ModGenerarPDF.prg
 * Descripción:
 * Autor:
 * Fecha: 05/01/2016
 */

#include "Xailer.ch"
#include "FastRepH.ch"

CLASS TFormPathXML FROM TDarkForm

   COMPONENT oGroupBox1
   COMPONENT oEditXMLFolder
   COMPONENT oGroupBox2
   COMPONENT oEditXPDFsFolder
   COMPONENT oProgressBar
   COMPONENT oBevel1
   COMPONENT oBtnAceptar
   COMPONENT oBtnCancelar
   COMPONENT oFolderXML
   COMPONENT oFolderPDF
   COMPONENT oGroupBox3
   COMPONENT oED_ArchivoTxt
   COMPONENT oFileOpenDlg

   DATA hCFD

   METHOD CreateForm()
   METHOD EditXMLFolderBtnClick( oSender, Value )
   METHOD FormInitialize( oSender )
   METHOD EditXPDFsFolderBtnClick( oSender, Value )
   METHOD ED_ArchivoTxtBtnClick( oSender, Value )

ENDCLASS

#include "ModGenerarPDF.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormPathXML
  LOCAL cDirXML,cDirPDF,cNameDIR,cRFC_Emisor,cSQLQuery

  cSQLQuery  := "SELECT nif FROM cat_empresas WHERE id_empresa='" + AppData:cIdCompany + "'"
  cRFC_Emisor:= AppData:oMySQLMain:QueryValue( cSQLQuery )

  cNameDIR:= Application:cDirectory + "EMPRESAS"
  cNameDIR:= cNameDIR + "\" + AllTrim( cRFC_Emisor )
  cNameDIR:= cNameDIR + "\SAT"

  cDirXML:= cNameDIR + "\XML"
  cDirPDF:= cNameDIR + "\PDF"

  ::oEditXMLFolder:Value:= cDirXML
  ::oEditXPDFsFolder:Value:= cDirPDF

  ::oEditXMLFolder:SetFocus(.T.)

RETURN Nil

//------------------------------------------------------------------------------
METHOD EditXMLFolderBtnClick( oSender, Value ) CLASS TFormPathXML
  LOCAL cMes_Anio,cDirXML

   cMes_Anio := Upper( CMonth( Date() ) ) + "_" + ;
                StrZero( Year( Date() ), 4 )

   cDirXML:= SetGetDirXML( cMes_Anio )
   WITH OBJECT ::oFolderXML
        :cText:= "Seleccione la carpeta donde estan los archivos XML"
        :cRoot:= cDirXML
        :lExtendedUI:= .T.
        :lReturnFSDirs:= .T.
        IF :Run()
           oSender:Value:= :cRoot
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD EditXPDFsFolderBtnClick( oSender, Value ) CLASS TFormPathXML
  LOCAL cMes_Anio, cDirPDF

  cMes_Anio := Upper( CMonth( Date() ) ) + "_" + ;
               StrZero( Year( Date() ), 4 )

  cDirPDF := SetGetDirPDF( cMes_Anio )

  WITH OBJECT ::oFolderPDF
        :cText:= "Seleccione la carpeta donde se van a guardar los archivos PDF generados"
        :cRoot:= cDirPDF
        :lExtendedUI:= .T.
        :lReturnFSDirs:= .T.
        IF :Run()
           oSender:Value:= :cRoot
        ENDIF
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_ArchivoTxtBtnClick( oSender, Value ) CLASS TFormPathXML

   WITH OBJECT ::oFileOpenDlg
        :cInitialDir:= GetFolderPersonal()
        IF :Run()
           oSender:Value:= :cFileName
        ENDIF
   END WITH

RETURN Nil

//------------------------------------------------------------------------------
