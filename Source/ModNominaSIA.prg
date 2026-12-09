/*
 * Proyecto: FacturaCFDI
 * Fichero: ModNominas.prg
 * Descripción:
 * Autor:
 * Fecha: 29/01/2014
 */

#include "Xailer.ch"

CLASS TFormNominaSIA FROM TForm

   COMPONENT oBV_Top
   COMPONENT oBevel1
   COMPONENT oFolder
   COMPONENT oFolderPage1
   COMPONENT oTabMeses
   COMPONENT oBV_Bottom
   COMPONENT oDBBrowse1
   COMPONENT oSplitter2
   COMPONENT oDBBrowse2
   COMPONENT oSplitter3
   COMPONENT oDBBrowse3
   COMPONENT oBrwConceptosColumn3
   COMPONENT oNtxDataSource
   COMPONENT oDbfNominas
   COMPONENT oDBBrowse1Column1
   COMPONENT oSQLEmpresas
   COMPONENT oLabel11
   COMPONENT oCbxEjercicio
   COMPONENT oBtnBmp1
   COMPONENT oMemNomina
   COMPONENT oMemDeptos
   COMPONENT oDbfDeptos

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD MemNominaCreate( oSender )
   METHOD TabMesesChange( oSender, nIndex, nFromTab )
   METHOD CbxEjercicioChange( oSender, nIndex, nOldIndex )
   METHOD MemDeptosCreate( oSender )

ENDCLASS

#include "ModNominaSIA.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormNominaSIA
  LOCAL aIsr, aRec, nPos, aYears
  LOCAL aMeses, dFechaUno, dFechaDos, cFechaUno, cFechaDos, nMes, nMesActual

  aMeses:= { "Enero","Febrero","Marzo","Abril","Mayo","Junio","Julio","Agosto",;
             "Septiembre","Octubre","Noviembre","Diciembre","" }

  dFechaUno:= BoM( Date() )
  dFechaDos:= EoM( Date() )
  cFechaUno:= StrZero( Year( dFechaUno ), 4 ) + "-" + StrZero(Month( dFechaUno ),2) + "-" + StrZero( Day( dFechaUno ), 2 )
  cFechaDos:= StrZero( Year( dFechaDos ), 4 ) + "-" + StrZero(Month( dFechaDos ),2) + "-" + StrZero( Day( dFechaDos ), 2 )

  WITH OBJECT ::oSQLEmpresas
    :oDataSource:= AppData:oSQLiteMain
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

  IF Empty( AllTrim(::oSQLEmpresas:SIA_DBF) )
     MsgStop( "ERROR: NO ESTA DEFINIDO LA RUTA DE LAS DBF's", "Error de conexion.." )
     ::Close()
     RETURN NIL
  ENDIF

  ::oNtxDataSource:cConnect:=AllTrim(::oSQLEmpresas:SIA_DBF)

  WITH OBJECT ::oDbfNominas
       :oDataSource:= ::oNtxDataSource
       :cName      := "SIACNOCO.DBF"
       :AddIdxFile( AllTrim(::oSQLEmpresas:SIA_NTX) + "\SIACNOCO.NTX" )
       :AddIdxFile( AllTrim(::oSQLEmpresas:SIA_NTX) + "\SIACNOC1.NTX" )
       :lOpen      := .T.
  END WITH
  WITH OBJECT ::oDbfDeptos
       :oDataSource:= ::oNtxDataSource
       :cName      := "SIACDEUN.DBF"
       :AddIdxFile( AllTrim(::oSQLEmpresas:SIA_NTX) + "\SIACDEUN.NTX" )
       :AddIdxFile( AllTrim(::oSQLEmpresas:SIA_NTX) + "\SIACDEU2.NTX" )
       :lOpen      := .T.
  END WITH

  ::oDbfDeptos:OrdSetFocus(1)
  ::oDbfDeptos:GoTop()

  ::oDbfNominas:OrdSetFocus(1)
  ::oDbfNominas:GoTop()
  ::oCbxEjercicio:aItems:= {}

  DO WHILE ! ::oDbfDeptos:Eof()
     WITH OBJECT ::oMemDeptos
          :AddNew()
          :ID_DEPTO   := ::oDbfDeptos:CLAVE
          :DESCRIPCION:= ::oDbfDeptos:DEPTO
          :Update()
     END WITH
     ::oDbfDeptos:Skip()
  ENDDO
  ::oMemDeptos:GoTop()

  aYears:= {}
  DO WHILE ! ::oDbfNominas:Eof()
     nPos:= AScan( aYears, { |xEle| xEle == ::oDbfNominas:nYear } )
     IF nPos == 0
        AAdd( aYears, ::oDbfNominas:nYear )
        ::oCbxEjercicio:AddItem( Transform(::oDbfNominas:nYear,"9999" ) )
     ENDIF
     WITH OBJECT ::oMemNomina
          :AddNew()
          :ID_NOMINA  := Str(::oDbfNominas:NOMINA,4)
          :PERIODO    := ::oDbfNominas:PERIODO
          :DESCRIPCION:= ::oDbfNominas:TEXTO
          :NUM_PERIODO:= Str(::oDbfNominas:QUINCENA,1)
          :TOT_DIAS   := Str(::oDbfNominas:DIAS,3)
          :TOT_PERCEP := ::oDbfNominas:PERCEP
          :TOT_DEDUCC := ::oDbfNominas:DEDUCC
          :CERRADA    := ::oDbfNominas:CERRADA
          :ANIO       := Str(::oDbfNominas:NYEAR,4)
          :NUM_MES    := Str(::oDbfNominas:MES,2)
          :Update()
      END WITH
      ::oDbfNominas:Skip()
  ENDDO
  ::oDbfNominas:GoTop()
  ::oCbxEjercicio:nIndex:= Len( aYears )

  ::oTabMeses:AddItem( "<Todas>" )
  nMesActual:= Month( Date() )

  FOR nMes:= 1 TO nMesActual
      ::oTabMeses:AddItem( aMeses[nMes] )
  NEXT nMes
  ::oTabMeses:nIndex:= nMesActual+1

  ::oFolder:nIndex:= 1

  ::oMemNomina:SetFilter( "ANIO == '" + Str( Year( Date() ), 4) +  "' .AND. "+;
                          "NUM_MES == '" + Transform(nMesActual,"99" ) + "'" )

  ::oMemNomina:Refresh()
  ::oDBBrowse1:SetFocus()

RETURN Nil

//------------------------------------------------------------------------------
METHOD MemNominaCreate( oSender ) CLASS TFormNominaSIA
  LOCAL aData, aHeaders

  WITH OBJECT oSender
       WITH OBJECT :AddField( "ID_NOMINA" )
            :cType:= "C"
            :nLen := 3
       END WITH
       WITH OBJECT :AddField( "PERIODO" )
            :cType:= "C"
            :nLen := 35
       END WITH
       WITH OBJECT :AddField( "DESCRIPCION" )
            :cType:= "C"
            :nLen := 35
       END WITH
       WITH OBJECT :AddField( "NUM_PERIODO" )
            :cType:= "C"
            :nLen := 1
       END WITH
       WITH OBJECT :AddField( "TOT_DIAS" )
            :cType:= "C"
            :nLen := 3
       END WITH
       WITH OBJECT :AddField( "TOT_PERCEP" )
            :cType:= "N"
            :nLen := 13
       END WITH
       WITH OBJECT :AddField( "TOT_DEDUCC" )
            :cType:= "N"
            :nLen := 13
       END WITH
       WITH OBJECT :AddField( "CERRADA" )
            :cType:= "C"
            :nLen := 1
       END WITH
       WITH OBJECT :AddField( "ANIO" )
            :cType:= "C"
            :nLen := 4
       END WITH
       WITH OBJECT :AddField( "NUM_MES" )
            :cType:= "C"
            :nLen := 2
       END WITH
       :Open()
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
METHOD TabMesesChange( oSender, nIndex, nFromTab ) CLASS TFormNominaSIA
  LOCAL aMeses, nIndexTab

  aMeses:= { " 1", " 2", " 3", " 5", " 6", " 7", " 8", " 9", "10", "11", "12" }

  nIndexTab:= ::oTabMeses:nIndex

  IF nIndexTab == 1
     ::oMemNomina:SetFilter( "ANIO == '" + ::oCbxEjercicio:aItems[nIndex] +  "'" )
  ELSE
     nIndexTab:= nIndexTab - 1
     ::oMemNomina:SetFilter( "ANIO == '" + ::oCbxEjercicio:aItems[nIndex] +  "' .AND. "+;
                             "NUM_MES == '" + aMeses[ nIndexTab ] + "'" )
  ENDIF
  ::oMemNomina:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CbxEjercicioChange( oSender, nIndex, nOldIndex ) CLASS TFormNominaSIA
  LOCAL aMeses, nIndexTab

  aMeses:= { " 1", " 2", " 3", " 5", " 6", " 7", " 8", " 9", "10", "11", "12" }

  nIndexTab:= ::oTabMeses:nIndex

  IF nIndexTab == 1
     ::oMemNomina:SetFilter( "ANIO == '" + ::oCbxEjercicio:aItems[nIndex] +  "'" )
  ELSE
     nIndexTab:= nIndexTab - 1
     ::oMemNomina:SetFilter( "ANIO == '" + ::oCbxEjercicio:aItems[nIndex] +  "' .AND. "+;
                             "NUM_MES == '" + aMeses[ nIndexTab ] + "'" )
  ENDIF
  ::oMemNomina:Refresh()

RETURN Nil

//------------------------------------------------------------------------------
METHOD MemDeptosCreate( oSender ) CLASS TFormNominaSIA

  WITH OBJECT oSender
       WITH OBJECT :AddField( "ID_DEPTO" )
            :cType:= "C"
            :nLen := 5
       END WITH
       WITH OBJECT :AddField( "DESCRIPCION" )
            :cType:= "C"
            :nLen := 40
       END WITH
       :Open()
  END WITH

RETURN Nil

//------------------------------------------------------------------------------
