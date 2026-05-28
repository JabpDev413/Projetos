       IDENTIFICATION                   DIVISION.
       PROGRAM-ID.                      SES2373I.
       AUTHOR.                          SUPERVISOR.
       DATE-WRITTEN.                    25/10/21 - 14:02.
      ******************************************************************
      *                                                                *
      *   este programa foi criado pela H&S                            *
      *                                                                *
      ******************************************************************
       REMARKS.
           Levantamento de Balanco (C)
       ENVIRONMENT                      DIVISION.
       INPUT-OUTPUT                     SECTION.
       FILE-CONTROL.
      *
            COPY "SES-FILI.SL".
            COPY "CTB-EMPR.SL".
       DATA                             DIVISION.
       FILE                             SECTION.
      *
            COPY "SES-FILI.FD".
            COPY "CTB-EMPR.FD".
       WORKING-STORAGE                  SECTION.
       01 TEMP-OUTPUT PIC X(50).
       01 EDITOR      PIC X(80).
       copy "acugui.def".
       copy "acucobol.def".
       01  STATUS-DATA.
           05 FS-SES-FILI               PIC X(02).
              88 VALID-SES-FILI         VALUE "00" THRU "09".
           05 FS-CTB-EMPR               PIC X(02).
              88 VALID-CTB-EMPR         VALUE "00" THRU "09".
       01  CA-WINDOW-DATA.
           05 WINDOW-SES2373I       PIC X(10).
           05 CA-MESSAGE-BAR-WINDOW     PIC X(10).
           05 WINDOW-01                 PIC X(10).
       01 WORKING-DATA.
           05 CA-FIELD-ID                  PIC 9(03).
           05 CA-FIELD-BOTTOM              PIC 9(03).
           05 CA-TBL-CURRENT-REC           PIC 9(03).
           05 CA-TBL-OFFSET-REC            PIC 9(03).
           05 CA-TBL-ACTUAL-REC            PIC 9(03).
           05 CA-PROTECT-STRING-G.
              10 CA-PROTECT-STRING OCCURS 002 TIMES PIC X.
                 88 CA-FIELD-PROTECT VALUE "Y" FALSE SPACE.
       copy "mainrtn.dat".
       copy "mainrtn.msg".
       copy "mainrtn.civ".
           05 SPC-LINE-NO               PIC 9(3).
       copy "mainrtn.ivr".
       copy "mainrtn.wfv".
       01  EXT-NM-USUARIO                 PIC X(15) EXTERNAL.
       01  EXT-NM-PROGRAMA                PIC X(08) EXTERNAL.
       01  EXT-CD-RETORNO                 PIC 9(01) EXTERNAL.
       01  EXT-CD-FILIAL-TRABALHO         PIC 9(04) EXTERNAL.
       01  EXT-NR-LOTE-INVE               PIC 9(03) EXTERNAL.
       01  EXT-ID-PROD-BARR               PIC X(01) EXTERNAL.
       01  WSS-CD-FILIAL                  PIC 9(04).
       01  WSS-NR-LOTE-INVE               PIC 9(03).
       01  WSS-FL-INICIO                  PIC 9(01) VALUE ZEROS.
       01  TELA-SCREEN-DATA.
           05 SA03.
              10 FILLER                         PIC X(008) VALUE
           "FILIAL: ".
              10 SA001-WSS-CD-FILIAL            PIC ZZZ9.
              10 FILLER                         PIC X(010) VALUE
           "    LOTE: ".
              10 SA002-WSS-NR-LOTE-INVE         PIC ZZ9.
       copy "mainrtn.cfd".
       01  CA-KEY-ENTERED               PIC 9(3).
           88  ABORT-KEY                VALUE 27.
       copy "mainrtn.key".
       01  CA-OLD-KEY-ENTERED           PIC 9(3).
*
       PROCEDURE DIVISION.
       copy "mainrtn.dcl".
       MAIN SECTION.
       0000-MAIN-ROUTINE.
            PERFORM 1000-INITIALIZE-OPEN.
            PERFORM 2000-SCREENPROC-TELA.
  ******> Embedded COBOL entry point for BEFORE CLOSE FILE
            PERFORM 3000-CLOSE-ALL-FILES.
  ******> Embedded COBOL entry point for AFTER CLOSE FILE
            PERFORM 4000-EMB-ACF-SES2373I.
      * ------- *
       5000-EXIT-STOP.
            CLOSE WINDOW WINDOW-01.
            MOVE CA-OLD-HELP-FILE-NAME TO CA-HELP-FILE-NAME.
            MOVE CA-OLD-HELP-KEYWORD   TO CA-HELP-KEYWORD.
            CLOSE WINDOW WINDOW-SES2373I.
            EXIT PROGRAM.
            STOP RUN.
       1000-INITIALIZE-OPEN.
            ACCEPT   CA-DATE  FROM    DATE.
            ACCEPT   CA-TIME  FROM    TIME.
            ACCEPT   SPC-CENTURY-DATE FROM CENTURY-DATE.
            MOVE CA-HELP-FILE-NAME TO CA-OLD-HELP-FILE-NAME.
            MOVE CA-HELP-KEYWORD   TO CA-OLD-HELP-KEYWORD.
            MOVE     SPC-HOUR TO   CA-HOUR-R.
            MOVE     SPC-MIN  TO   CA-MIN-R.
            MOVE     SPC-SEC  TO   CA-SEC-R.
            SET ENVIRONMENT "SCREEN" TO "SHADOW-STYLE=DIM".
            PERFORM 1100-SET-HELP-LINK.
            SET ENVIRONMENT "KEYSTROKE" TO "EXCEPTION=111 kB".
            SET ENVIRONMENT "KEYSTROKE" TO "EXCEPTION=413 K3".
            SET ENVIRONMENT "KEYSTROKE" TO "TERMINATE=52 ku".
            SET ENVIRONMENT "KEYSTROKE" TO "TERMINATE=53 kd".
            MOVE "SES2373I.hlp"
               TO CA-HELP-FILE-NAME.
            MOVE "SES2373I" TO SPC-PROGRAM-ID.
            DISPLAY WINDOW
      *       LINE 1 COLUMN 1 LINES 24 SIZE 80
               POP-UP AREA WINDOW-SES2373I.
  ******> Embedded COBOL entry point for BEFORE OPEN FILE
            PERFORM 1200-EMB-BOF-SES2373I.
      * ------- *
            PERFORM     1300-OPEN-FILES.
  ******> Embedded COBOL entry point for AFTER OPEN FILE
       1300-OPEN-FILES.
            IF CA-STAT-OK
                PERFORM 1310-OPENI-SES-FILI.
            IF CA-STAT-OK
                PERFORM 1320-OPENI-CTB-EMPR.
            IF NOT CA-STAT-OK
               MOVE CA-STAT TO CA-MESSAGE-ID CONVERT
               PERFORM 9000-DISPLAY-ERROR-MESSAGE
               GO TO 5000-EXIT-STOP
            END-IF.
       1310-OPENI-SES-FILI.
            OPEN INPUT SES-FILI
            MOVE FS-SES-FILI TO CA-STAT.
            IF NOT CA-STAT-OK
                MOVE "SES-FILI" TO CA-ERR-FILE.
       1320-OPENI-CTB-EMPR.
            OPEN INPUT CTB-EMPR
            MOVE FS-CTB-EMPR TO CA-STAT.
            IF NOT CA-STAT-OK
                MOVE "CTB-EMPR" TO CA-ERR-FILE.
       2000-SCREENPROC-TELA.
            SET CA-ON-TRIG-SCRN-FUNCTION TO TRUE.
            PERFORM 2100-INITIALIZE-SCRN-TELA.
            PERFORM 2200-DISPLAY-SCREEN-TELA.
      *--- retrieve ca-function-code
            SET CA-ON-TRIG-SCRN-FUNCTION TO TRUE
            PERFORM 2300-DISPLAY-FUNCTION-TELA.
  ******> Embedded COBOL entry point for BEFORE ACCEPT DATA
            PERFORM 2400-ACCEPT-FIELDS-TELA TEST AFTER UNTIL
               ABORT-KEY.
  ******> Embedded COBOL entry point for AFTER ACCEPT DATA
            IF ABORT-KEY
               SET CA-USER-ABORT TO TRUE
            ELSE
               SET CA-USER-ABORT TO FALSE
            END-IF.
            CLOSE WINDOW WINDOW-01.
            MOVE 0 TO CA-KEY-ENTERED.
       2100-INITIALIZE-SCRN-TELA.
            MOVE 1 TO CA-FIELD-ID.
            INITIALIZE SA001-WSS-CD-FILIAL
                       SA002-WSS-NR-LOTE-INVE.
       2110-INITIALIZE-FIELD-TELA.
            INITIALIZE WSS-CD-FILIAL
                       WSS-NR-LOTE-INVE.
       2200-DISPLAY-SCREEN-TELA.
  ******> Embedded COBOL entry point for BEFORE DISPLAY SCREEN
            DISPLAY WINDOW LINE 003 COL 001 SIZE 040 LINES  17.00
               ERASE NO WRAP NO SCROLL COLOR 0257
               POP-UP AREA WINDOW-01.
            DISPLAY SA03 LINE 03 POSITION 07.
            PERFORM 2210-DISPLAY-FIELDS-TELA.
  ******> Embedded COBOL entry point for AFTER DISPLAY SCREEN
            PERFORM 2220-EMB-ADS-TELA.
      * ------- *
       2210-DISPLAY-FIELDS-TELA.
            DISPLAY SA001-WSS-CD-FILIAL
                    LINE 03 POSITION 15 COLOR 0258.
            DISPLAY SA002-WSS-NR-LOTE-INVE
                    LINE 03 POSITION 29 COLOR 0258.
       2300-DISPLAY-FUNCTION-TELA.
            DISPLAY WINDOW LINE 24 COL 1 SIZE 80 LINES 1
               ERASE NO WRAP NO SCROLL COLOR 0143
               POP-UP AREA CA-MESSAGE-BAR-WINDOW.
            CLOSE WINDOW CA-MESSAGE-BAR-WINDOW NO DISPLAY.
       2400-ACCEPT-FIELDS-TELA.
            IF CA-FIELD-ID > 002
               MOVE 1 TO CA-FIELD-ID
            ELSE IF CA-FIELD-ID < 1
               MOVE 002 TO CA-FIELD-ID
            END-IF.
            EVALUATE CA-FIELD-ID ALSO NOT CA-FIELD-PROTECT(CA-FIELD-ID)
              WHEN 001 ALSO TRUE
                   PERFORM 2410-ACCEPT-001-TELA
              WHEN 002 ALSO TRUE
                   PERFORM 2420-ACCEPT-002-TELA
            END-EVALUATE.
  ******> Embedded COBOL entry point for BEFORE ACCEPT FUNCTION
            PERFORM 2430-MAIN-FUNCTION-TELA.
            MOVE 0 TO CA-FUNCTION-CODE.
  ******> Embedded COBOL entry point for AFTER ACCEPT FUNCTION
       2430-MAIN-FUNCTION-TELA.
            EVALUATE TRUE
               WHEN SF10-KEY
                    SET CA-ON-QUIT-FUNCTION TO TRUE
                    SET ABORT-KEY TO TRUE
               WHEN SHIFT-TAB
               WHEN UP-KEY
                    SUBTRACT 1 FROM CA-FIELD-ID
               WHEN OTHER
                    ADD 1 TO CA-FIELD-ID
            END-EVALUATE.
            IF NOT (SHIFT-TAB OR UP-KEY OR ABORT-KEY)
               MOVE 99 TO CA-KEY-ENTERED
            END-IF.
       2410-ACCEPT-001-TELA.
            PERFORM 2411-BEFORE-PROC-001-TELA.
            MOVE WSS-CD-FILIAL TO SA001-WSS-CD-FILIAL.
            DISPLAY SA001-WSS-CD-FILIAL
                LINE 03 POSITION 15 COLOR 0258.
       2411-BEFORE-PROC-001-TELA.
            MOVE EXT-CD-FILIAL-TRABALHO TO WSS-CD-FILIAL.
       2420-ACCEPT-002-TELA.
            MOVE WSS-NR-LOTE-INVE TO SA002-WSS-NR-LOTE-INVE.
            MOVE "Informe o nr do Lote(folha) - Veja help"
                 TO CA-HINT-LINE.
            PERFORM 9200-DISPLAY-HINT-MESSAGE.
            MOVE "SA002" TO CA-HELP-KEYWORD.
            ACCEPT SA002-WSS-NR-LOTE-INVE
                LINE 03 POSITION 29 UPDATE NO BEEP
                SIZE 003 COLOR 0139
                CONTROL KEY IN CA-KEY-ENTERED.
            DISPLAY SA002-WSS-NR-LOTE-INVE
                LINE 03 POSITION 29 COLOR 0258.
            MOVE SA002-WSS-NR-LOTE-INVE TO WSS-NR-LOTE-INVE.
            MOVE SPACES TO CA-HELP-KEYWORD.
            PERFORM 2421-AFTER-PROC-002-TELA.
            PERFORM 9300-CLEAR-HINT-MESSAGE.
       2421-AFTER-PROC-002-TELA.
            IF NOT (ABORT-KEY OR UP-KEY)
             IF WSS-NR-LOTE-INVE EQUAL ZEROS
                INITIALIZE CA-MESSAGE-LINK
                MOVE "Lote nao pode ser zeros!" TO CA-MESSAGE-1
                MOVE 1 TO CA-MESSAGE-RESP CA-MESSAGE-TYPE
                CALL "CAMESSAG"
                CANCEL "CAMESSAG"
                SUBTRACT 1 FROM CA-FIELD-ID
             ELSE
              MOVE "B"              TO EXT-ID-PROD-BARR
              MOVE WSS-NR-LOTE-INVE TO EXT-NR-LOTE-INVE
              CALL "SES2374I"
              CANCEL "SES2374I"
             END-IF
            END-IF.
       2422-FIELD-VALIDATION-TELA.
            MOVE 0 TO CA-KEY-ENTERED.
            SET CA-VALID-ANSWER TO TRUE.
       2423-MOVE-FIELDS-IN-TELA.
            MOVE SA001-WSS-CD-FILIAL TO WSS-CD-FILIAL.
            MOVE SA002-WSS-NR-LOTE-INVE TO WSS-NR-LOTE-INVE.
       2424-MOVE-FIELDS-OUT-TELA.
            MOVE WSS-CD-FILIAL TO SA001-WSS-CD-FILIAL.
            MOVE WSS-NR-LOTE-INVE TO SA002-WSS-NR-LOTE-INVE.
       2220-EMB-ADS-TELA.
            MOVE SPC-PROGRAM-ID          TO EXT-NM-PROGRAMA.
      *     CALL "RBORDA" USING "S 0101164088"
      *     CANCEL "RBORDA"
            DISPLAY "        B A L A N C O      " at 0107.
            CALL "SAC4001".
            CANCEL "SAC4001".
            IF  EXT-CD-RETORNO NOT EQUAL 1
                INITIALIZE CA-MESSAGE-LINK
                MOVE "Acesso Nao Permitido!" TO CA-MESSAGE-1
                MOVE 1 TO CA-MESSAGE-TYPE CA-MESSAGE-RESP
                CALL "camessag" USING CA-MESSAGE-LINK
                CANCEL "camessag"
                MOVE ALL "Y"          TO CA-PROTECT-STRING-G
                SET ABORT-KEY         TO TRUE
            END-IF.
            MOVE ZEROS                TO EXT-NR-LOTE-INVE.
            READ CTB-EMPR NEXT WITH NO LOCK.
       3000-CLOSE-ALL-FILES.
            CLOSE SES-FILI.
            CLOSE CTB-EMPR.
       1100-SET-HELP-LINK.
            SET ENVIRONMENT "KEYSTROKE" TO 'HOT-KEY="causrhlp" k1'.
  ******> Embedded COBOL entry point for EXTENDED ROUTINE
       4000-EMB-ACF-SES2373I.
            SET ENVIRONMENT "WAIT_FOR_LOCKS" TO "2".
       1200-EMB-BOF-SES2373I.
            SET ENVIRONMENT "WAIT_FOR_LOCKS" TO "0".
            INITIALIZE CA-MESSAGE-LINK.
       9000-DISPLAY-ERROR-MESSAGE.
            MOVE SPACES TO CA-MESSAGE-1 CA-MESSAGE-2 CA-MESSAGE-3.
            call "camessag"
            cancel "camessag" .
       9100-CALL-OVERFLOW.
            CALL "C$CALLERR" USING CA-CALL-FAIL-CODE.
            INITIALIZE CA-MESSAGE-1 CA-MESSAGE-2 CA-MESSAGE-3.
            STRING "X" CA-CALL-FAIL-CODE DELIMITED BY SIZE
                       INTO CA-MESSAGE-ID
            call "camessag"
            cancel "camessag".
            PERFORM 3000-CLOSE-ALL-FILES
            PERFORM 5000-EXIT-STOP.
       9200-DISPLAY-HINT-MESSAGE.
            call "camessag"
            cancel "camessag".
       9300-CLEAR-HINT-MESSAGE.
            MOVE "CLEAR-HINT-WINDOW" TO CA-HINT-LINE
            call "camessag"
            cancel "camessag".
