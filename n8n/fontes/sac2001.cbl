       IDENTIFICATION                   DIVISION.
       PROGRAM-ID.                      SAC2001.
       AUTHOR.                          SUPERVISOR.
       DATE-WRITTEN.                    15/05/04 - 08:01.
      ******************************************************************
      *                                                                *
      *   este programa foi criado pela H&S                            *
      *                                                                *
      ******************************************************************
       REMARKS.
           Separa movimento de saidas operacao 149
       ENVIRONMENT                      DIVISION.
       INPUT-OUTPUT                     SECTION.
       FILE-CONTROL.
      *
            COPY "SAC-PRSM.SL".
       DATA                             DIVISION.
       FILE                             SECTION.
      *
            COPY "SAC-PRSM.FD".
       WORKING-STORAGE                  SECTION.
       01 TEMP-OUTPUT PIC X(50).
       01 EDITOR      PIC X(80).
       copy "acugui.def".
       copy "acucobol.def".
       01  STATUS-DATA.
           05 FS-SAC-PRSM               PIC X(02).
              88 VALID-SAC-PRSM         VALUE "00" THRU "09".
       01  CA-WINDOW-DATA.
           05 WINDOW-SAC2001       PIC X(10).
           05 CA-MESSAGE-BAR-WINDOW     PIC X(10).
           05 WINDOW-01                 PIC X(10).
       01 WORKING-DATA.
           05 CA-FIELD-ID                  PIC 9(03).
           05 CA-FIELD-BOTTOM              PIC 9(03).
           05 CA-TBL-CURRENT-REC           PIC 9(03).
           05 CA-TBL-OFFSET-REC            PIC 9(03).
           05 CA-TBL-ACTUAL-REC            PIC 9(03).
           05 CA-PROTECT-STRING-G.
              10 CA-PROTECT-STRING OCCURS 005 TIMES PIC X.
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
       01  WSS-PARAMETROS.
           03  WSS-ANO-INICIAL            PIC 9(04).
           03  WSS-MES-INICIAL            PIC 9(02).
           03  WSS-ANO-FINAL              PIC 9(04).
           03  WSS-MES-FINAL              PIC 9(02).
       01  WSS-CONFIRMA                   PIC X(01).
       01  TELA-SCREEN-DATA.
           05 SA06.
              10 FILLER                         PIC X(019) VALUE
           "Periodo a Separar: ".
              10 SA001-WSS-MES-INICIAL          PIC 9(02).
              10 FILLER                         PIC X(001) VALUE
           "/".
              10 SA002-WSS-ANO-INICIAL          PIC 9(04).
              10 FILLER                         PIC X(003) VALUE
           " a ".
              10 SA003-WSS-MES-FINAL            PIC 9(02).
              10 FILLER                         PIC X(001) VALUE
           "/".
              10 SA004-WSS-ANO-FINAL            PIC 9(04).
           05 SA09.
              10 FILLER                         PIC X(010) VALUE
           "Confirma: ".
              10 SA005-WSS-CONFIRMA             PIC X(01).
                 88 VALID-SA005-WSS-CONFIRMA VALUE
           "S" "N".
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
       4000-EXIT-STOP.
            CLOSE WINDOW WINDOW-01.
            MOVE CA-OLD-HELP-FILE-NAME TO CA-HELP-FILE-NAME.
            MOVE CA-OLD-HELP-KEYWORD   TO CA-HELP-KEYWORD.
            CLOSE WINDOW WINDOW-SAC2001.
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
            MOVE "SAC2001.hlp"
               TO CA-HELP-FILE-NAME.
            MOVE "SAC2001" TO SPC-PROGRAM-ID.
            DISPLAY WINDOW
      *       LINE 1 COLUMN 1 LINES 24 SIZE 80
               POP-UP AREA WINDOW-SAC2001.
  ******> Embedded COBOL entry point for BEFORE OPEN FILE
            PERFORM 1200-EMB-BOF-SAC2001.
      * ------- *
            PERFORM     1300-OPEN-FILES.
  ******> Embedded COBOL entry point for AFTER OPEN FILE
            PERFORM 1400-EMB-AOF-SAC2001.
      * ------- *
       1300-OPEN-FILES.
            IF CA-STAT-OK
                PERFORM 1310-OPENI-SAC-PRSM.
            IF NOT CA-STAT-OK
               MOVE CA-STAT TO CA-MESSAGE-ID CONVERT
               PERFORM 9000-DISPLAY-ERROR-MESSAGE
               GO TO 4000-EXIT-STOP
            END-IF.
       1310-OPENI-SAC-PRSM.
            OPEN INPUT SAC-PRSM
            MOVE FS-SAC-PRSM TO CA-STAT.
            IF NOT CA-STAT-OK
                MOVE "SAC-PRSM" TO CA-ERR-FILE.
       2000-SCREENPROC-TELA.
            SET CA-ON-TRIG-SCRN-FUNCTION TO TRUE.
            PERFORM 2100-INITIALIZE-SCRN-TELA.
            PERFORM 2200-DISPLAY-SCREEN-TELA.
      *--- retrieve ca-function-code
            SET CA-ON-TRIG-SCRN-FUNCTION TO TRUE
            PERFORM 2300-DISPLAY-FUNCTION-TELA.
  ******> Embedded COBOL entry point for BEFORE ACCEPT DATA
            PERFORM 2400-ACCEPT-FIELDS-TELA TEST AFTER UNTIL
               CA-FIELD-ID > 005 OR ABORT-KEY.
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
            INITIALIZE SA001-WSS-MES-INICIAL
                       SA002-WSS-ANO-INICIAL
                       SA003-WSS-MES-FINAL
                       SA004-WSS-ANO-FINAL
                       SA005-WSS-CONFIRMA.
            MOVE "N" TO SA005-WSS-CONFIRMA
                 WSS-CONFIRMA.
       2110-INITIALIZE-FIELD-TELA.
            INITIALIZE WSS-MES-INICIAL
                       WSS-ANO-INICIAL
                       WSS-MES-FINAL
                       WSS-ANO-FINAL
                       WSS-CONFIRMA.
       2200-DISPLAY-SCREEN-TELA.
  ******> Embedded COBOL entry point for BEFORE DISPLAY SCREEN
            DISPLAY WINDOW LINE 003 COL 003 SIZE 076 LINES  19.00
               ERASE NO WRAP NO SCROLL COLOR 0257
               SHADOW
               POP-UP AREA WINDOW-01.
            DISPLAY SA06 LINE 06 POSITION 12
                    SA09 LINE 09 POSITION 21.
            PERFORM 2210-DISPLAY-FIELDS-TELA.
  ******> Embedded COBOL entry point for AFTER DISPLAY SCREEN
            PERFORM 2220-EMB-ADS-TELA.
      * ------- *
       2210-DISPLAY-FIELDS-TELA.
            DISPLAY SA001-WSS-MES-INICIAL
                    LINE 06 POSITION 31 COLOR 0258.
            DISPLAY SA002-WSS-ANO-INICIAL
                    LINE 06 POSITION 34 COLOR 0258.
            DISPLAY SA003-WSS-MES-FINAL
                    LINE 06 POSITION 41 COLOR 0258.
            DISPLAY SA004-WSS-ANO-FINAL
                    LINE 06 POSITION 44 COLOR 0258.
            DISPLAY SA005-WSS-CONFIRMA
                    LINE 09 POSITION 31 COLOR 0258.
       2300-DISPLAY-FUNCTION-TELA.
            DISPLAY WINDOW LINE 24 COL 1 SIZE 80 LINES 1
               ERASE NO WRAP NO SCROLL COLOR 0129
               POP-UP AREA CA-MESSAGE-BAR-WINDOW.
            CLOSE WINDOW CA-MESSAGE-BAR-WINDOW NO DISPLAY.
       2400-ACCEPT-FIELDS-TELA.
            IF CA-FIELD-ID > 005
               MOVE 1 TO CA-FIELD-ID
            ELSE IF CA-FIELD-ID < 1
               MOVE 005 TO CA-FIELD-ID
            END-IF.
            EVALUATE CA-FIELD-ID ALSO NOT CA-FIELD-PROTECT(CA-FIELD-ID)
              WHEN 001 ALSO TRUE
                   PERFORM 2410-ACCEPT-001-TELA
              WHEN 002 ALSO TRUE
                   PERFORM 2420-ACCEPT-002-TELA
              WHEN 003 ALSO TRUE
                   PERFORM 2430-ACCEPT-003-TELA
              WHEN 004 ALSO TRUE
                   PERFORM 2440-ACCEPT-004-TELA
              WHEN 005 ALSO TRUE
                   SET CA-VALID-ANSWER TO FALSE
                   PERFORM TEST AFTER UNTIL CA-VALID-ANSWER
                   PERFORM 2450-ACCEPT-005-TELA
                   PERFORM 2460-CHECK-005-TELA
                   END-PERFORM
            END-EVALUATE.
  ******> Embedded COBOL entry point for BEFORE ACCEPT FUNCTION
            PERFORM 2470-MAIN-FUNCTION-TELA.
            MOVE 0 TO CA-FUNCTION-CODE.
  ******> Embedded COBOL entry point for AFTER ACCEPT FUNCTION
       2470-MAIN-FUNCTION-TELA.
            EVALUATE TRUE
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
            MOVE WSS-MES-INICIAL TO SA001-WSS-MES-INICIAL.
            MOVE "SA001" TO CA-HELP-KEYWORD.
            ACCEPT SA001-WSS-MES-INICIAL
                LINE 06 POSITION 31 UPDATE NO BEEP
                SIZE 002 COLOR 0143
                CONTROL KEY IN CA-KEY-ENTERED.
            DISPLAY SA001-WSS-MES-INICIAL
                LINE 06 POSITION 31 COLOR 0258.
            MOVE SA001-WSS-MES-INICIAL TO WSS-MES-INICIAL.
            MOVE SPACES TO CA-HELP-KEYWORD.
       2420-ACCEPT-002-TELA.
            MOVE WSS-ANO-INICIAL TO SA002-WSS-ANO-INICIAL.
            MOVE "SA002" TO CA-HELP-KEYWORD.
            ACCEPT SA002-WSS-ANO-INICIAL
                LINE 06 POSITION 34 UPDATE NO BEEP
                SIZE 004 COLOR 0143
                CONTROL KEY IN CA-KEY-ENTERED.
            DISPLAY SA002-WSS-ANO-INICIAL
                LINE 06 POSITION 34 COLOR 0258.
            MOVE SA002-WSS-ANO-INICIAL TO WSS-ANO-INICIAL.
            MOVE SPACES TO CA-HELP-KEYWORD.
       2430-ACCEPT-003-TELA.
            MOVE WSS-MES-FINAL TO SA003-WSS-MES-FINAL.
            MOVE "SA003" TO CA-HELP-KEYWORD.
            ACCEPT SA003-WSS-MES-FINAL
                LINE 06 POSITION 41 UPDATE NO BEEP
                SIZE 002 COLOR 0143
                CONTROL KEY IN CA-KEY-ENTERED.
            DISPLAY SA003-WSS-MES-FINAL
                LINE 06 POSITION 41 COLOR 0258.
            MOVE SA003-WSS-MES-FINAL TO WSS-MES-FINAL.
            MOVE SPACES TO CA-HELP-KEYWORD.
       2440-ACCEPT-004-TELA.
            MOVE WSS-ANO-FINAL TO SA004-WSS-ANO-FINAL.
            MOVE "SA004" TO CA-HELP-KEYWORD.
            ACCEPT SA004-WSS-ANO-FINAL
                LINE 06 POSITION 44 UPDATE NO BEEP
                SIZE 004 COLOR 0143
                CONTROL KEY IN CA-KEY-ENTERED.
            DISPLAY SA004-WSS-ANO-FINAL
                LINE 06 POSITION 44 COLOR 0258.
            MOVE SA004-WSS-ANO-FINAL TO WSS-ANO-FINAL.
            MOVE SPACES TO CA-HELP-KEYWORD.
       2450-ACCEPT-005-TELA.
            PERFORM 2451-BEFORE-PROC-005-TELA.
            MOVE WSS-CONFIRMA TO SA005-WSS-CONFIRMA.
            MOVE "Confirma (S-Sim / N-Nao)"
                 TO CA-HINT-LINE.
            PERFORM 9200-DISPLAY-HINT-MESSAGE.
            MOVE "SA005" TO CA-HELP-KEYWORD.
            ACCEPT SA005-WSS-CONFIRMA
                LINE 09 POSITION 31 UPDATE UPPER NO BEEP
                SIZE 001 COLOR 0143
                CONTROL KEY IN CA-KEY-ENTERED.
            DISPLAY SA005-WSS-CONFIRMA
                LINE 09 POSITION 31 COLOR 0258.
            MOVE SA005-WSS-CONFIRMA TO WSS-CONFIRMA.
            MOVE SPACES TO CA-HELP-KEYWORD.
            PERFORM 2452-AFTER-PROC-005-TELA.
            PERFORM 9300-CLEAR-HINT-MESSAGE.
       2460-CHECK-005-TELA.
            IF ABORT-KEY OR UP-KEY
               SET CA-VALID-ANSWER TO TRUE
            ELSE
            IF NOT VALID-SA005-WSS-CONFIRMA
               MOVE SPACES TO CA-MESSAGE-1 CA-MESSAGE-2 CA-MESSAGE-3
               MOVE "Confirma (S-Sim / N-Nao)"
                  TO CA-MESSAGE-1
               MOVE 1 TO CA-MESSAGE-TYPE CA-MESSAGE-RESP
               CALL "camsgbox" USING CA-MESSAGE-LINK
               CANCEL "camsgbox"
              ELSE
               SET CA-VALID-ANSWER TO TRUE
            END-IF.
       2451-BEFORE-PROC-005-TELA.
            MOVE "N" TO WSS-CONFIRMA.
       2452-AFTER-PROC-005-TELA.
            IF NOT (ABORT-KEY OR UP-KEY) AND
               WSS-CONFIRMA = "S"
               CALL "SAC2001R" USING WSS-PARAMETROS
               CANCEL "SAC2001R"
               SET ABORT-KEY TO TRUE
            END-IF.
       2453-FIELD-VALIDATION-TELA.
            MOVE 0 TO CA-KEY-ENTERED.
            SET CA-VALID-ANSWER TO FALSE
            PERFORM 2460-CHECK-005-TELA
            IF NOT CA-VALID-ANSWER
               MOVE 005 TO CA-FIELD-ID
            END-IF.
       2454-MOVE-FIELDS-IN-TELA.
            MOVE SA001-WSS-MES-INICIAL TO WSS-MES-INICIAL.
            MOVE SA002-WSS-ANO-INICIAL TO WSS-ANO-INICIAL.
            MOVE SA003-WSS-MES-FINAL TO WSS-MES-FINAL.
            MOVE SA004-WSS-ANO-FINAL TO WSS-ANO-FINAL.
            MOVE SA005-WSS-CONFIRMA TO WSS-CONFIRMA.
       2455-MOVE-FIELDS-OUT-TELA.
            MOVE WSS-MES-INICIAL TO SA001-WSS-MES-INICIAL.
            MOVE WSS-ANO-INICIAL TO SA002-WSS-ANO-INICIAL.
            MOVE WSS-MES-FINAL TO SA003-WSS-MES-FINAL.
            MOVE WSS-ANO-FINAL TO SA004-WSS-ANO-FINAL.
            MOVE WSS-CONFIRMA TO SA005-WSS-CONFIRMA.
       2220-EMB-ADS-TELA.
            MOVE SPC-PROGRAM-ID        TO EXT-NM-PROGRAMA
            CALL "RBORDA" USING "D 0203187488".
            CANCEL "RBORDA".
            DISPLAY " Separa movimento " AT 0215.
            CALL   "SAC4001".
            CANCEL "SAC4001".
            IF  EXT-CD-RETORNO NOT EQUAL 1
                INITIALIZE CA-MESSAGE-LINK
                MOVE "Acesso Nao Permitido!" TO CA-MESSAGE-1
                MOVE 1 TO CA-MESSAGE-TYPE CA-MESSAGE-RESP
                CALL "CAMESSAG"
                CANCEL "CAMESSAG"
                MOVE ALL "Y"       TO CA-PROTECT-STRING-G
                SET ABORT-KEY      TO TRUE
            END-IF.
       3000-CLOSE-ALL-FILES.
            CLOSE SAC-PRSM.
       1100-SET-HELP-LINK.
            SET ENVIRONMENT "KEYSTROKE" TO 'HOT-KEY="causrhlp" k1'.
  ******> Embedded COBOL entry point for EXTENDED ROUTINE
       1400-EMB-AOF-SAC2001.
            INITIALIZE REG-PRSM
            MOVE "SES-SAID" TO PRSM-NM-ARQUIVO
            READ SAC-PRSM WITH NO LOCK.
            IF VALID-SAC-PRSM
               MOVE PRSM-ANO TO WSS-ANO-INICIAL
               MOVE PRSM-MES TO WSS-MES-INICIAL
               IF WSS-MES-INICIAL = 12
                  ADD  1 TO WSS-ANO-INICIAL
                  MOVE 1 TO WSS-MES-INICIAL
               ELSE
                  ADD  1 TO WSS-MES-INICIAL
               END-IF
               MOVE WSS-ANO-INICIAL TO WSS-ANO-FINAL
               MOVE WSS-MES-INICIAL TO WSS-MES-FINAL
            END-IF.
       1200-EMB-BOF-SAC2001.
            INITIALIZE CA-MESSAGE-LINK.
            INITIALIZE WSS-PARAMETROS.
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
            PERFORM 4000-EXIT-STOP.
       9200-DISPLAY-HINT-MESSAGE.
            call "camessag"
            cancel "camessag".
       9300-CLEAR-HINT-MESSAGE.
            MOVE "CLEAR-HINT-WINDOW" TO CA-HINT-LINE
            call "camessag"
            cancel "camessag".
