/*
 * Proyecto: FacturaCFDI
 * Fichero: AbmPedidos.prg
 * Descripción:
 * Autor:
 * Fecha: 26/11/2013
 */

#include "Xailer.ch"

CLASS TFormAbcPedidos FROM TForm

   DATA oSQLMaster
   DATA lAgregar INIT .F.
   DATA lClosed  INIT .F.

   COMPONENT oBevel1
   COMPONENT oFolder
   COMPONENT oFolderPage
   COMPONENT oBevel2
   COMPONENT oBevel3
   COMPONENT oSplitter1
   COMPONENT oSplitter2
   COMPONENT oDBBrowse1
   COMPONENT oLabel1
   COMPONENT oLabel2
   COMPONENT oLabel3
   COMPONENT oLabel4
   COMPONENT oEditFolio
   COMPONENT oEditFecha
   COMPONENT oCbxTipoPago
   COMPONENT oLabel5
   COMPONENT oLabel6
   COMPONENT oLabel7
   COMPONENT oEditCliente
   COMPONENT oEditCredito
   COMPONENT oEditDescuento
   COMPONENT oEditIVA
   COMPONENT oBevel4
   COMPONENT oBevel5
   COMPONENT oBtnBmp1
   COMPONENT oBtnBmp2
   COMPONENT oBevel7
   COMPONENT oBtnBmp3
   COMPONENT oBtnBmp4
   COMPONENT oLabel8
   COMPONENT oLabel9
   COMPONENT oLabel10
   COMPONENT oLabel11
   COMPONENT oDBMaskEdit2
   COMPONENT oDBMaskEdit3
   COMPONENT oDBMaskEdit4
   COMPONENT oDBMaskEdit5
   COMPONENT oSQLReglon

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD CreateDataSet( oSender )

ENDCLASS

#include "AbcPedidos.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormAbcPedidos
  LOCAL aDetalle

  WITH OBJECT ::oSQLReglon
       :oDataSource:= AppData:oSQLiteMain
       IF !::lAgregar
          :cSelect:= "SELECT * FROM det_pedidos WHERE "+ ;
                        "folio_pedido='" + ::oSQLMaster:folio_pedido + "' ORDER BY folio_pedido"
       ELSE
          :cSelect:= "SELECT * FROM det_pedidos WHERE "+ ;
                     "folio_pedido='" + "9999999999" + "' AND 0 ORDER BY folio_pedido"
       ENDIF
       IF :lOpen
          :Close()
       ENDIF
       IF !:lOpen
          :lOpen:= .T.
          IF !:lOpen
             MsgStop( "ERROR: No es posible abrir archivo de facturas", "Error de conexion.." )
             RETURN .F.
          ENDIF
       ENDIF
  END WITH

  WITH OBJECT ::oCbxTipoPago
       :aItems     := { "CONTADO", "CREDITO" }
       :aItemsBound:= { "1", "2" }
  END WITH

  ::RequestState()

RETURN Nil

//------------------------------------------------------------------------------
METHOD CreateDataSet( oSender ) CLASS TFormAbcPedidos

   oSender:oDataSet:= ::oSQLMaster

RETURN Nil

//------------------------------------------------------------------------------
