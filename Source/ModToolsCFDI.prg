/*
 * Proyecto: CFDI_OREGANO
 * Fichero: ModToolsCFDI.prg
 * Descripción:
 * Autor:
 * Fecha: 12/02/2022
 */

#include "Xailer.ch"

//------------------------------------------------------------------------------
FUNCTION EnviarCorreo( Self AS CLASS TFormFacturasOG )
//------------------------------------------------------------------------------

   nCuantos := 0
   IF ::oDBBrowse2:nLen > 0
      nRecNo:= ::oSQLHistorico:Recno()
      cMes_Anio := Upper( CMonth( ::oSQLHistorico:FECHA_FACTURA ) ) + "_" + ;
                   StrZero( Year( ::oSQLHistorico:FECHA_FACTURA ), 4 )

      cDirXML:= SetGetDirXML( cMes_Anio )
      cDirPDF:= SetGetDirPDF( cMes_Anio )

      cFilePDF := cDirPDF + "\" + ;
         AllTrim( ::oSQLEmpresas:NIF ) + ;
         AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".PDF"

      cFileXML:= cDirXML + "\" +;
                  AllTrim( ::oSQLEmpresas:NIF ) + ;
                  AllTrim( ::oSQLHistorico:FOLIO_FACTURA ) + ".XML"
      IF !File( cFilePDF )
         ::Generar_PDF(55,.F.)
      ENDIF

      nCuantos := 0
      IF ::oSQLHistorico:rfc_cliente!="XAXX010101000"
         IF ::oSQLHistorico:id_cliente!=NIL
            IF !Empty(::oSQLHistorico:id_cliente)
               cSQLQuery:= "SELECT email FROM cat_clientes WHERE "+;
                           "id_cliente='"+::oSQLHistorico:id_cliente+"' AND "+;
                           "nif='"+::oSQLHistorico:rfc_cliente+"'"
            ELSE
               cSQLQuery:= "SELECT email FROM cat_clientes WHERE "+;
                           "nif='"+::oSQLHistorico:rfc_cliente+"'"
            ENDIF
         ELSE
            cSQLQuery:= "SELECT email FROM cat_clientes WHERE "+;
                       "nif='"+::oSQLHistorico:rfc_cliente+"'"
         ENDIF
         cCorreos:= AppData:oMySqlMain:QueryValue(cSQLQuery)
      ELSE
         cCorreos:= ""
      ENDIF
      IF cCorreos!=NIL
         IF !Empty(cCorreos)
            aCorreos := hb_ATokens(cCorreos, "," )
            nCuantos := Len( aCorreos )
         ENDIF
      ENDIF
   ENDIF

   WITH OBJECT TFormBlatNew():New(Self)
      :cImgEmpresa:= AllTrim(::oSQLEmpresas:logo_cloud)
      :cNOM_Cliente:= ::oSQLHistorico:NOM_CLIENTE
      :cFolioFactura:= AllTrim( ::oSQLHistorico:FOLIO_FACTURA )
      :oED_FromName:Value:= ::oSQLEmpresas:NOMBRE_COMERCIAL
      :cTEL_Empresa:= ::oSQLEmpresas:telefono1
      :dFAC_FechaHora:= DateString(::oSQLHistorico:fecha_factura, .t. )
      :oSMTP_Server:value:= ::oSQLEmpresas:SMTP_SERVER
      :oSMTP_Port:value:= ::oSQLEmpresas:SMTP_PORT
      :oSMTP_UserName:value:= ::oSQLEmpresas:SMTP_USER
      :oSMTP_Password:value:= ::oSQLEmpresas:SMTP_PASSWORD
      :oRM_Auntenticar:nIndex:= ::oSQLEmpresas:SMTP_AUNTENTICAR
      :oRM_SSL:nIndex:= ::oSQLEmpresas:SMTP_SSL
      :oED_Remitente:value:= ::oSQLEmpresas:SMTP_USER
      :oED_Asunto:value:= "ENVIO CFDI Folio interno de la empresa: " + ::oSQLHistorico:FOLIO_FACTURA
      IF nCuantos > 0
         FOR nCorreo := 1 TO nCuantos
            IF !Empty( AllTrim( aCorreos[ nCorreo ] ) )
               :oLsB_Destinatarios:AddItem( AllTrim( aCorreos[ nCorreo ] ) )
            ENDIF
         NEXT nCorreo
      ENDIF
      IF File( cFileXML )
         :oLsB_Adjuntos:AddItem( cFileXML )
      ENDIF
      IF File( cFilePDF )
         :oLsB_Adjuntos:AddItem( cFilePDF )
      ENDIF
      cBodyEmail:= hb_utf8tostr(hb_oemtoansi(AllTrim(::oSQLEmpresas:SMTP_BODY)))
      // :oMEMO_Body:Value := StrTran( cBodyEmail, "#FOLIO_FACTURA#", ::oSQLHistorico:FOLIO_FACTURA )
      :oED_Destinatario:SetFocus()
      :ShowModal()
      lEnviado := :lSending
      IF lEnviado
         nCuantos := Len( :oLsB_Destinatarios:aItems )
         cCorreoEnviado:= :oNE_Seleccionado:Value
         cCorreoSeleccionado:= :oNE_Seleccionado:Value
         IF nCuantos > 0
            cCorreos := ""
            IF nCuantos > 1
               FOR nCorreo := 1 TO nCuantos
                  cCorreos += :oLsB_Destinatarios:aItems[ nCorreo ] + ","
               NEXT nCorreo
               cCorreoEnviado:= cCorreos
            ELSE
               cCorreos += :oLsB_Destinatarios:aItems[ nCuantos ]
            ENDIF
            cCorreoSeleccionado:= cCorreos
         ENDIF

         cSQLQuery:= "UPDATE facturas_historico SET send_email='S',"+;
                     "correo='"+cCorreoSeleccionado+"' WHERE "+;
                     "id_empresa='"+::oSQLEmpresas:id_empresa+"' AND "+ ;
                     "folio_factura='"+::oSQLHistorico:folio_factura+"' AND "+ ;
                     "fecha_factura='"+DToS(::oSQLHistorico:fecha_factura)+"'"
         AppData:oMySqlMain:Execute(cSQLQuery)
         ::oSQLHistorico:Refresh()
         MsgAlert( "Se ha enviado la factura al correo: "+cCorreoEnviado )
      ENDIF
      :Close()
   END WITH

   IF lEnviado
      IF ::oSQLHistorico:rfc_cliente!="XAXX010101000"
         IF ::oSQLHistorico:id_cliente!=NIL
            IF !Empty(::oSQLHistorico:id_cliente)
               cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                           "id_cliente='"+::oSQLHistorico:id_cliente+"' AND "+;
                           "nif='"+::oSQLHistorico:rfc_cliente+"'"
            ELSE
               cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                           "nif='"+::oSQLHistorico:rfc_cliente+"'"
            ENDIF
         ELSE
            cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                       "nif='"+::oSQLHistorico:rfc_cliente+"'"
         ENDIF
      ELSE
         cSQLQuery:= "SELECT * FROM cat_clientes WHERE "+;
                     "nif='XAXX010101000'"
      ENDIF
      oClientes:= AppData:oMySqlMain:Query(cSQLQuery)
      oClientes:nCursorLocation:= adUseClient
      oClientes:nCursorType:= adOpenDynamic
      oClientes:nLockType:= adLockOptimistic
      oClientes:Open()
      oClientes:Edit()
      oClientes:EMAIL:= cCorreos
      oClientes:Update()

      ::oSQLHistorico:GoTo(nRecNo)
      ::oSQLHistorico:RefreshCurrent()

   ENDIF
