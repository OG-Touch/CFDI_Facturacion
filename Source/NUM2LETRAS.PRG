FUNCTION Num2Letras( liquido )
 LOCAL cStrNum, cNumChar, ww
 LOCAL aUnidad, aDecena, aCentena, aOtros

 aUnidad :=Array(9)
 aDecena :=Array(9)
 aCentena:=Array(9)
 aOtros  :=Array(15)

 aUnidad[1]="UNO";    aDecena[1]="DIEZ";      aCentena[1]="CIENTO";        aOtros[1]="UN "
 aUnidad[2]="DOS";    aDecena[2]="VEINTE";    aCentena[2]="DOSCIENTOS";    aOtros[2]="VEINTI"
 aUnidad[3]="TRES";   aDecena[3]="TREINTA";   aCentena[3]="TRESCIENTOS";   aOtros[11]="ONCE"
 aUnidad[4]="CUATRO"; aDecena[4]="CUARENTA";  aCentena[4]="CUATROCIENTOS"; aOtros[12]="DOCE"
 aUnidad[5]="CINCO";  aDecena[5]="CINCUENTA"; aCentena[5]="QUINIENTOS";    aOtros[13]="TRECE"
 aUnidad[6]="SEIS";   aDecena[6]="SESENTA";   aCentena[6]="SEISCIENTOS";   aOtros[14]="CATORCE"
 aUnidad[7]="SIETE";  aDecena[7]="SETENTA";   aCentena[7]="SETECIENTOS";   aOtros[15]="QUINCE"
 aUnidad[8]="OCHO";   aDecena[8]="OCHENTA";   aCentena[8]="OCHOCIENTOS"
 aUnidad[9]="NUEVE";  aDecena[9]="NOVENTA";   aCentena[9]="NOVECIENTOS"

 ww      :=0
 cStrNum :=''
 cNumChar:= STR(LIQUIDO,13,2)

**------------ MILES DE MILLONES --------------**
 IF SUBSTR(cNumChar,1,1) = SPACE(1) .OR. SUBSTR(cNumChar,1,1) = '0'
    ww:= VAL(SUBS(cNumChar,1,1))
    cStrNum:= cStrNum + ''
 ELSE
    ww:= VAL(SUBS(cNumChar,1,1))
    IF ww == 1
       cStrNum:= cStrNum + 'MIL '
    ELSE
       cStrNum:= cStrNum + aUnidad[ww] + ' MIL '
    ENDIF
 ENDIF

**---------- CIENTOS DE MILLONES ---------------**
 IF SUBS(cNumChar,2,1) = SPACE(1) .OR. SUBS(cNumChar,2,1) = '0'
    ww:= VAL(SUBS(cNumChar,2,1))
    cStrNum:= cStrNum + ''
 ELSE
    ww:= VAL(SUBS(cNumChar,2,1))
    IF SUBS(cNumChar,3,2) == '00'.AND. ww == 1
       cStrNum:= cStrNum + 'CIEN '
    ELSE
       cStrNum:= cStrNum + aCentena[ww] + ' '
    ENDIF
 ENDIF

**---------- DECENAS DE MILLONES ---------------**
 IF SUBSTR(cNumChar,3,2) == '11' .OR. SUBSTR(cNumChar,3,2) == '12' .OR.;
    SUBSTR(cNumChar,3,2) == '13' .OR. SUBSTR(cNumChar,3,2) == '14' .OR.;
    SUBSTR(cNumChar,3,2) == '15'

    ww:= VAL(SUBS(cNumChar,3,2))
    cStrNum:= cStrNum + aOtros[ww] + ' '
 ELSE
    IF SUBS(cNumChar,3,1) == '0' .OR. SUBS(cNumChar,3,1) == SPACE(1)
       ww:= VAL(SUBS(cNumChar,3,1))
       cStrNum:= cStrNum+''
    ELSE
       IF SUBS(cNumChar,3,1) = '2' .AND. SUBSTR(cNumChar,4,1) # '0'
          ww:= VAL(SUBS(cNumChar,3,1))
          cStrNum:= cStrNum + aOtros[ww]
       ELSE
          ww:= VAL(SUBS(cNumChar,3,1))
          cStrNum:= cStrNum + aDecena[ww] + ' '
       ENDIF
    ENDIF
 ENDIF

** ------------------ UNIDADES DE MILLON -----------***
 IF SUBSTR(cNumChar,3,2) # '11' .AND. SUBSTR(cNumChar,3,2) # '12' .AND.;
    SUBSTR(cNumChar,3,2) # '13' .AND. SUBSTR(cNumChar,3,2) # '14' .AND.;
    SUBSTR(cNumChar,3,2) # '15'

    IF SUBS(cNumChar,4,1) == '0' .OR. SUBS(cNumChar,4,1) == SPACE(1)
       ww:= VAL(SUBS(cNumChar,4,1))
       cStrNum:= cStrNum+''
    ELSE
       IF SUBS(cNumChar,4,1) == '1'
          ww = VAL(SUBSTR(cNumChar,4,1))
          IF SUBSTR(cNumChar,3,1) == '2' .OR. SUBSTR(cNumChar,3,1) == '0' .OR.;
             SUBSTR(cNumChar,3,1) == ' '
             cStrNum:= cStrNum + aOtros[ww]
          ELSE
             cStrNum:= cStrNum + 'Y ' + aOtros[ww]
          ENDIF
       ELSE
          ww:= VAL(SUBS(cNumChar,4,1))
          IF SUBSTR(cNumChar,3,1) == '2' .OR. SUBSTR(cNumChar,3,1) == '0' .OR.;
             SUBSTR(cNumChar,3,1) == ' '
             cStrNum:= cStrNum + aUnidad[ww]
          ELSE
             cStrNum:= cStrNum + 'Y ' + aUnidad[ww]
          ENDIF
       ENDIF
    ENDIF
 ENDIF

 IF SUBSTR(cNumChar,1,4) # '0000' .AND. SUBSTR(cNumChar,1,4) # '    '
    IF SUBSTR(cNumChar,4,1) == '1'.AND. SUBSTR(cNumChar,1,3) == '000' .OR.;
       SUBSTR(cNumChar,1,3) == '   '
       cStrNum:= cStrNum + 'MILLON '
    ELSE
       cStrNum:= cStrNum + ' MILLONES '
    ENDIF
 ENDIF

**---------- CIENTOS DE MILES ---------------**
 IF SUBS(cNumChar,5,1) == SPACE(1) .OR. SUBS(cNumChar,5,1) == '0'
    ww:= VAL(SUBS(cNumChar,5,1))
    cStrNum:= cStrNum + ''
 ELSE
    ww = VAL(SUBS(cNumChar,5,1))
    IF SUBS(cNumChar,6,2) == '00' .AND. ww == 1
       cStrNum:= cStrNum + 'CIEN '
    ELSE
       cStrNum:= cStrNum + aCentena[ww] + ' '
    ENDIF
 ENDIF

**---------- DECENAS DE MILES ---------------**
 IF SUBSTR(cNumChar,6,2) == '11' .OR. SUBSTR(cNumChar,6,2) == '12' .OR.;
    SUBSTR(cNumChar,6,2) == '13' .OR. SUBSTR(cNumChar,6,2) == '14' .OR.;
    SUBSTR(cNumChar,6,2) == '15'
    ww:= VAL(SUBS(cNumChar,6,2))
    cStrNum:= cStrNum + aOtros[ww] + ' '
 ELSE
    IF SUBS(cNumChar,6,1) == '0' .OR. SUBS(cNumChar,6,1) == SPACE(1)
       ww:= VAL(SUBS(cNumChar,6,1))
       cStrNum:= cStrNum+''
    ELSE
       IF SUBS(cNumChar,6,1) == '2' .AND. SUBSTR(cNumChar,7,1) # '0'
          ww:= VAL(SUBS(cNumChar,6,1))
          cStrNum:= cStrNum + aOtros[ww]
       ELSE
          ww:= VAL(SUBS(cNumChar,6,1))
          cStrNum:= cStrNum + aDecena[ww] + ' '
       ENDIF
    ENDIF
 ENDIF

** ------------------ UNIDADES DE MILES -----------***
 IF SUBSTR(cNumChar,6,2) # '11' .AND. SUBSTR(cNumChar,6,2) # '12' .AND.;
    SUBSTR(cNumChar,6,2) # '13' .AND. SUBSTR(cNumChar,6,2) # '14' .AND.;
    SUBSTR(cNumChar,6,2) # '15'
    IF SUBS(cNumChar,7,1) == '0' .OR. SUBS(cNumChar,7,1) == SPACE(1)
       ww:= VAL(SUBS(cNumChar,7,1))
       cStrNum:= cStrNum+''
    ELSE
       IF SUBS(cNumChar,7,1) == '1'
          ww:= VAL(SUBSTR(cNumChar,7,1))
          IF SUBSTR(cNumChar,6,1) == '2' .OR. SUBSTR(cNumChar,6,1) == '0' .OR.;
             SUBSTR(cNumChar,6,1) == ' '
             cStrNum:= cStrNum + aOtros[ww] + ' '
          ELSE
             cStrNum:= cStrNum + 'Y ' + aOtros[ww] + ' '
          ENDIF
       ELSE
          ww:= VAL(SUBS(cNumChar,7,1))
          IF SUBSTR(cNumChar,6,1) == '2' .OR. SUBSTR(cNumChar,6,1) == '0' .OR.;
             SUBSTR(cNumChar,6,1) == ' '
             cStrNum:= cStrNum + aUnidad[ww] + ' '
          ELSE
             cStrNum:= cStrNum + 'Y ' + aUnidad[ww] + ' '
          ENDIF
       ENDIF
    ENDIF
 ENDIF

 IF SUBSTR(cNumChar,5,3) # '000' .AND. SUBSTR(cNumChar,5,3) # '   '
    cStrNum:= cStrNum + 'MIL '
 ENDIF

**---------- CIENTOS ---------------**
 IF SUBS(cNumChar,8,1) == SPACE(1) .OR. SUBS(cNumChar,8,1) == '0'
    ww:= VAL(SUBS(cNumChar,8,1))
    cStrNum:= cStrNum + ''
 ELSE
    ww:= VAL(SUBS(cNumChar,8,1))
    IF SUBS(cNumChar,9,2) == '00' .AND. ww == 1
       cStrNum:= cStrNum + 'CIEN '
    ELSE
       cStrNum:= cStrNum + aCentena[ww] + ' '
    ENDIF
 ENDIF

**---------- DECENAS ---------------**
 IF SUBSTR(cNumChar,9,2) == '11' .OR. SUBSTR(cNumChar,9,2) == '12' .OR.;
    SUBSTR(cNumChar,9,2) == '13' .OR. SUBSTR(cNumChar,9,2) == '14' .OR.;
    SUBSTR(cNumChar,9,2) == '15'
    ww:= VAL(SUBS(cNumChar,9,2))
    cStrNum:= cStrNum + aOtros[ww] + ' '
 ELSE
    IF SUBS(cNumChar,9,1) == '0' .OR. SUBS(cNumChar,9,1) == SPACE(1)
       ww:= VAL(SUBS(cNumChar,9,1))
       cStrNum:= cStrNum+''
    ELSE
       IF SUBS(cNumChar,9,1) == '2' .AND. SUBSTR(cNumChar,10,1) # '0'
          ww:= VAL(SUBS(cNumChar,9,1))
          cStrNum:= cStrNum + aOtros[ww]
       ELSE
          ww:= VAL(SUBS(cNumChar,9,1))
          cStrNum:= cStrNum + aDecena[ww] + ' '
       ENDIF
    ENDIF
 ENDIF

** ------------------ UNIDADES -----------***
 IF SUBSTR(cNumChar,9,2) # '11' .AND. SUBSTR(cNumChar,9,2) # '12' .AND.;
    SUBSTR(cNumChar,9,2) # '13' .AND. SUBSTR(cNumChar,9,2) # '14' .AND.;
    SUBSTR(cNumChar,9,2) # '15'
    IF SUBS(cNumChar,10,1) == '0' .OR. SUBS(cNumChar,10,1) == SPACE(1)
       ww:= VAL(SUBS(cNumChar,10,1))
       cStrNum:= cStrNum+''
    ELSE
       IF SUBS(cNumChar,10,1) = '1'
          ww:= VAL(SUBSTR(cNumChar,10,1))
          IF SUBSTR(cNumChar,9,1) == '2' .OR. SUBSTR(cNumChar,9,1) == '0' .OR.;
             SUBSTR(cNumChar,9,1) == ' '
             cStrNum:= cStrNum + aOtros[ww] + ' '
          ELSE
             cStrNum:= cStrNum + 'Y ' + aOtros[ww] + ' '
          ENDIF
       ELSE
          ww:= VAL(SUBS(cNumChar,10,1))
          IF SUBSTR(cNumChar,9,1) == '2' .OR. SUBSTR(cNumChar,9,1) == '0' .OR.;
             SUBSTR(cNumChar,9,1) == ' '
             cStrNum:= cStrNum + aUnidad[ww]
          ELSE
             cStrNum:= cStrNum + 'Y ' + aUnidad[ww]
          ENDIF
       ENDIF
    ENDIF
 ENDIF

 IF SUBSTR(cNumChar,1,4) # '0000' .AND. SUBSTR(cNumChar,1,4) # '    ' .AND.;
    SUBSTR(cNumChar,5,6) == '000000'
    cStrNum:= cStrNum + ' DE PESOS, ' + SUBS(cNumChar,12,2) + '/100 M.N.'
 ELSE
    IF SUBSTR(cNumChar,5,6) # '000000'
       cStrNum:= cStrNum + ' PESOS, ' + SUBS(cNumChar,12,2) + '/100 M.N.'
    ELSE
       IF SUBSTR(cNumChar,1,9) == '000000000'.OR.;
          SUBSTR(cNumChar,1,9) == '         '.AND. ww == 1
          cStrNum:= cStrNum + ' PESO, ' + SUBS(cNumChar,12,2) + '/100 M.N.'
       ENDIF
    ENDIF
 ENDIF

 RETURN(cStrNum)