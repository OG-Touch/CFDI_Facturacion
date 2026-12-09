/*
 * Proyecto: CFDI_OREGANO
 * Fichero: BrwFoliosDeVenta.prg
 * Descripción:
 * Autor:
 * Fecha: 11/02/2023
 */

#include "Xailer.ch"

CLASS TFormAddFolios FROM TForm

   COMPONENT oLabel1
   COMPONENT oBevel1
   COMPONENT oBtnAddFolio
   COMPONENT oBtnDelFolio
   COMPONENT oBrwFolios
   COMPONENT oBrwPedidosFoliosColumn1
   COMPONENT oBrwPedidosFoliosColumn2
   COMPONENT oBevel2
   COMPONENT oBtnOkTablas
   COMPONENT oBtnCancelTablas
   COMPONENT oBevel3
   COMPONENT oLabel2
   COMPONENT oED_FechaFolio
   COMPONENT oLabel3
   COMPONENT oED_FolioVenta
   COMPONENT oFlatBtn1

   METHOD CreateForm()
   METHOD BtnOkTablasClick( oSender )

ENDCLASS

#include "BrwFoliosDeVenta.xfm"

//------------------------------------------------------------------------------

METHOD BtnOkTablasClick( oSender ) CLASS TFormAddFolios

    DO CASE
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
    ENDCASE

RETURN Nil

//------------------------------------------------------------------------------
