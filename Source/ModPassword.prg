/*
 * Proyecto: OreganoGourmet, Software para Restaurantes. OreganoGourmet
 * Fichero: ModPassword.prg
 * Descripción: Modulo para establecer o definir contraseñas
 * Autor: Gabriel Ornelas Mendoza
 * Fecha: 16/10/2012
 */

#include "Xailer.ch"
#include "Metro.ch"

CLASS TFormPassword FROM TForm
      // 0x729E9A    0x538C85
   COMPONENT oBevel3
   COMPONENT oBVBottom
   COMPONENT oBVLeft
   COMPONENT oBVTop
   COMPONENT oLabel1
   COMPONENT oLB_Empleado
   COMPONENT oLabel5
   COMPONENT oLabel6
   COMPONENT oSQLEmpresas
   COMPONENT oSQLUsuarios
   COMPONENT oBVSplitBottom
   COMPONENT oBVSplitLeft
   COMPONENT oBVSplitTop
   COMPONENT oBtnCancelar
   COMPONENT oBtnOk
   COMPONENT oBevel7
   COMPONENT oLabel3
   COMPONENT oED_Password1
   COMPONENT oBevel8
   COMPONENT oLabel4
   COMPONENT oED_Password2
   COMPONENT oCircularImage1
   COMPONENT oBevel9
   COMPONENT oLabel7
   COMPONENT oED_PasswordActual

   PROPERTY oTeclado

   METHOD CreateForm()
   METHOD FormInitialize( oSender )
   METHOD FormShow( oSender )
   METHOD BtnAceptarClick( oSender )
   METHOD ED_Password2Exit( oSender, oNextCtl )

ENDCLASS

#include "ModPassword.xfm"

//------------------------------------------------------------------------------
METHOD FormInitialize( oSender ) CLASS TFormPassword
  LOCAL oPicture

  ::oED_Password1:SetFocus()

  oPicture:= TPicture()
  oPicture:LoadFromFile(Application:cDirectory + "Bitmaps\Oregano.jpg",,.T.)
  ::oCircularImage1:oPicture:= oPicture

RETURN Nil

//------------------------------------------------------------------------------
METHOD FormShow( oSender ) CLASS TFormPassword
   IF GetKeyBoardState( VK_CAPITAL ) == 1
      ::oED_Password1:ShowTooltip(,,"","",)
      ::oED_Password2:ShowTooltip(,,"","",)
      ::oED_Password1:ShowBalloon(,,"","",)
      ::oED_Password2:ShowBalloon(,,"","",)
   ENDIF
RETURN Nil

//------------------------------------------------------------------------------
METHOD BtnAceptarClick( oSender ) CLASS TFormPassword
   LOCAL cSQLQuery, oSQLClaves, cPassword

   IF AllTrim(::oED_Password1:Value)!= AllTrim(::oED_Password2:Value)
      MsgStop( "LA CONTRASEÑAS NO COINCIDEN, POR FAVOR RECTIFIQUE", "Oregano Gourmet" )
      ::oED_Password1:Value:= Space(30)
      ::oED_Password2:Value:= Space(30)
      ::oED_Password1:SetFocus()
      RETURN .F.
   ENDIF
   cSQLQuery:= "SELECT id_empresa,id_empleado,nip,nip_detectado FROM empleados "+;
               "WHERE id_empresa='"+AppData:cIDCompany+"'"
   oSQLClaves:= AppData:oMySQLDS:Query( cSQLQuery )
   oSQLClaves:nCursorLocation:= adUseClient
   oSQLClaves:nCursorType:= adOpenDynamic
   oSQLClaves:nLockType:= adLockOptimistic
   oSQLClaves:Open()
   oSQLClaves:GoTop()
   DO WHILE !oSQLClaves:EoF()
      IF oSQLClaves:nip!=NIL
         cPassword:= AllTrim(oSQLClaves:nip)
         IF AllTrim(::oED_Password1:Value)==AllTrim(cPassword)
            MsgStop("LA CONTRASEÑA NO ES VALIDA, INTENTE CON OTRA", "Oregano Gourmet" )
            cSQLQuery:= "UPDATE empleados SET nip_detectado='S' WHERE "+;
                        "id_empresa='" + oSQLClaves:id_empresa + "' AND "+;
                        "id_empleado='" + oSQLClaves:id_empleado + "'"
            AppData:oMySQLDS:Execute( cSQLQuery )
            ::oED_Password1:Value:= Space(30)
            ::oED_Password2:Value:= Space(30)
            ::oED_Password1:SetFocus()
            RETURN .F.
         ENDIF
      ENDIF
      oSQLClaves:Skip()
   ENDDO
   oSQLClaves:End()
   oSQLClaves:= NIL

RETURN Nil

//------------------------------------------------------------------------------
METHOD ED_Password2Exit( oSender, oNextCtl ) CLASS TFormPassword
   ::oBtnOk:SetFocus(.T.)
RETURN Nil

//------------------------------------------------------------------------------
