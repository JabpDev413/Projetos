       IDENTIFICATION                   DIVISION.
       PROGRAM-ID.                      SES5006.
       AUTHOR.                          SUPERVISOR.
       DATE-WRITTEN.                    16/06/27 - 11:55.
      ******************************************************************
      *                                                                *
      *   este programa foi criado pela H&S                            *
      *                                                                *
      ******************************************************************
       REMARKS.
           Operacoes
       ENVIRONMENT                      DIVISION.
       INPUT-OUTPUT                     SECTION.
       FILE-CONTROL.
      *
            COPY "SES-OPER.SL".
       DATA                             DIVISION.
       FILE                             SECTION.
      *
            COPY "SES-OPER.FD".
       WORKING-STORAGE                  SECTION.
       01 TEMP-OUTPUT PIC X(50).
       01 EDITOR      PIC X(80).
       copy "acugui.def".
       copy "acucobol.def".
       01  STATUS-DATA.
           05 FS-SES-OPER               PIC X(02).
              88 VALID-SES-OPER         VALUE "00" THRU "09".
       01  CA-WINDOW-DATA.
           05 WINDOW-SES5006       PIC X(10).
           05 CA-MESSAGE-BAR-WINDOW     PIC X(10).
           05 WINDOW-01                 PIC X(10).
       01 WORKING-DATA.
           05 CA-MAX-RECORD-TELA          PIC 9(5) VALUE 0.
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
       01  I                              PIC 9(02).
       01  EXT-CD-OPERACAO                PIC 9(04) EXTERNAL.
       01  TELA-SCREEN-DATA.
           05 SA03.
              10 FILLER                         PIC X(051) VALUE
           "ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿".
           05 SA04.
              10 FILLER                         PIC X(051) VALUE
           "³      ³                                          ³".
           05 SA04-G.
              10 SA04-ITEM                         OCCURS 006 TIMES.
                 15 SA001-OPER-CD-OPERACAO         PIC 9999.
                 15 SA002-OPER-NM-OPERACAO         PIC X(40).
           05 SA09.
              10 FILLER                         PIC X(051) VALUE
           "ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ".
       01 FROM-OPER-CHAVE-1.
          05 FROM-OPER-NM-OPERACAO
                             PIC X(40) VALUE LOW-VALUE.
       01 TO-OPER-CHAVE-1.
          05 TO-OPER-NM-OPERACAO
                             PIC X(40) VALUE HIGH-VALUE.
       copy "mainrtn.cfd".
       01  CA-KEY-ENTERED               PIC 9(3).
           88  ABORT-KEY                VALUE 27.
       copy "mainrtn.key".
       01  CA-OLD-KEY-ENTERED           PIC 9(3).
*
       LINKAGE SECTION.
       01  LINK-CD-OPERACAO               PIC 9(04).
       PROCEDURE DIVISION USING LINK-CD-OPERACAO.
       copy "mainrtn.dcl".
       MAIN SECTION.
       0000-MAIN-ROUTINE.
            PERFORM 1000-INITIALIZE-OPEN.
            PERFORM 2000-SCREENPROC-TELA.
  ******> Embedded COBOL entry point for BEFORE CLOSE FILE
            PERFORM 3000-EMB-BCF-SES5006.
      * ------- *
            PERFORM 4000-CLOSE-ALL-FILES.
  ******> Embedded COBOL entry point for AFTER CLOSE FILE
       5000-EXIT-STOP.
            CLOSE WINDOW WINDOW-01.
            MOVE CA-OLD-HELP-FILE-NAME TO CA-HELP-FILE-NAME.
            MOVE CA-OLD-HELP-KEYWORD   TO CA-HELP-KEYWORD.
            CLOSE WINDOW WINDOW-SES5006.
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
            MOVE "SES5006.hlp"
               TO CA-HELP-FILE-NAME.
            MOVE "SES5006" TO SPC-PROGRAM-ID.
            DISPLAY WINDOW
      *       LINE 1 COLUMN 1 LINES 24 SIZE 80
               POP-UP AREA WINDOW-SES5006.
  ******> Embedded COBOL entry point for BEFORE OPEN FILE
            PERFORM     1200-OPEN-FILES.
  ******> Embedded COBOL entry point for AFTER OPEN FILE
       1200-OPEN-FILES.
            IF CA-STAT-OK
                PERFORM 1210-OPENI-SES-OPER.
            IF NOT CA-STAT-OK
               MOVE CA-STAT TO CA-MESSAGE-ID CONVERT
               PERFORM 9000-DISPLAY-ERROR-MESSAGE
               GO TO 5000-EXIT-STOP
            END-IF.
       1210-OPENI-SES-OPER.
            OPEN INPUT SES-OPER
            MOVE FS-SES-OPER TO CA-STAT.
            IF NOT CA-STAT-OK
                MOVE "SES-OPER" TO CA-ERR-FILE.
       2000-SCREENPROC-TELA.
            SET CA-ON-TRIG-SCRN-FUNCTION TO TRUE.
            PERFORM 2100-INITIALIZE-SCRN-TELA.
            INITIALIZE FROM-OPER-CHAVE-1
            MOVE HIGH-VALUE TO TO-OPER-CHAVE-1
            MOVE 0 TO CA-TBL-CURRENT-REC.
            SET CA-HAS-PREVIOUS-RECORD TO FALSE.
            SET CA-HAS-NEXT-RECORD TO FALSE.
            PERFORM 2200-DISPLAY-SCREEN-TELA.
            PERFORM 2300-FRSTREC-TELA.
      *--- retrieve ca-function-code
            SET CA-ON-TRIG-SCRN-FUNCTION TO TRUE
            PERFORM 2400-DISPLAY-FUNCTION-TELA.
            MOVE 1 TO CA-TBL-CURRENT-REC.
            MOVE 1 TO CA-COUNTER.
            PERFORM 2500-MOVE-RECORD-IN-TELA.
  ******> Embedded COBOL entry point for BEFORE ACCEPT DATA
            PERFORM 2600-ACCEPT-FIELDS-TELA TEST AFTER UNTIL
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
            INITIALIZE SA04-G.
       2110-INITIALIZE-FIELD-TELA.
            INITIALIZE OPER-CD-OPERACAO
                       OPER-NM-OPERACAO.
       2200-DISPLAY-SCREEN-TELA.
  ******> Embedded COBOL entry point for BEFORE DISPLAY SCREEN
            DISPLAY WINDOW LINE 012 COL 022 SIZE 057 LINES  11.00
               ERASE NO WRAP NO SCROLL COLOR 0208
               SHADOW
               POP-UP AREA WINDOW-01.
            DISPLAY SA03 LINE 03 POSITION 04
                    SA04 LINE 04 POSITION 04
                    SA04 LINE 05 POSITION 04
                    SA04 LINE 06 POSITION 04
                    SA04 LINE 07 POSITION 04
                    SA04 LINE 08 POSITION 04
                    SA09 LINE 09 POSITION 04.
            PERFORM 2210-DISPLAY-FIELDS-TELA.
  ******> Embedded COBOL entry point for AFTER DISPLAY SCREEN
            PERFORM 2220-EMB-ADS-TELA.
      * ------- *
       2210-DISPLAY-FIELDS-TELA.
       2400-DISPLAY-FUNCTION-TELA.
            DISPLAY WINDOW LINE 24 COL 1 SIZE 80 LINES 1
               ERASE NO WRAP NO SCROLL COLOR 0129
               POP-UP AREA CA-MESSAGE-BAR-WINDOW.
            DISPLAY " <F2> Instrucao "
               LINE 1 COL 1.
            CLOSE WINDOW CA-MESSAGE-BAR-WINDOW NO DISPLAY.
       2300-FRSTREC-TELA.
            SET CA-ON-FIRST-REC-FUNCTION TO TRUE.
            MOVE " " TO SPC-FUNCTION-LABEL.
            INITIALIZE OPER-CHAVE-1
            MOVE FROM-OPER-CHAVE-1
               TO OPER-CHAVE-1
  ******> Embedded COBOL entry point for BEFORE READ ARRAY RECORD
  ******> Embedded COBOL entry point for BEFORE READ RECORD
            START SES-OPER KEY NOT < OPER-CHAVE-1
            NOT INVALID
               MOVE 1 TO CA-TBL-CURRENT-REC
               READ SES-OPER NEXT WITH NO LOCK
  ******> Embedded COBOL entry point for AFTER READ RECORD
  ******> Embedded COBOL entry point for AFTER READ ARRAY RECORD
               SET CA-HAS-PREVIOUS-RECORD TO FALSE
               SET CA-REPEAT-LOAD-TABLE TO FALSE
               PERFORM 2310-LOAD-TABLE-NEXT-TELA
               PERFORM 2320-MOVE-FIELDS-OUT-TELA
               PERFORM 2210-DISPLAY-FIELDS-TELA
               PERFORM 2330-DISPLAY-ARRAY-TELA
            END-START.
            MOVE 1 TO CA-FIELD-ID.
            MOVE 0 TO CA-FUNCTION-CODE.
       2600-ACCEPT-FIELDS-TELA.
            IF CA-FIELD-ID > 002
               MOVE 1 TO CA-FIELD-ID
            ELSE IF CA-FIELD-ID < 1
               MOVE 002 TO CA-FIELD-ID
            END-IF.
            PERFORM 2610-DISPLAY-RECORD-TELA.
            EVALUATE CA-FIELD-ID ALSO NOT CA-FIELD-PROTECT(CA-FIELD-ID)
              WHEN 001 ALSO TRUE
                   PERFORM 2620-ACCEPT-001-TELA
              WHEN 002 ALSO TRUE
                   PERFORM 2630-ACCEPT-002-TELA
            END-EVALUATE.
  ******> Embedded COBOL entry point for BEFORE ACCEPT FUNCTION
            PERFORM 2640-MAIN-FUNCTION-TELA.
            MOVE 0 TO CA-FUNCTION-CODE.
  ******> Embedded COBOL entry point for AFTER ACCEPT FUNCTION
       2640-MAIN-FUNCTION-TELA.
            EVALUATE TRUE
               WHEN SF10-KEY
                    SET CA-ON-QUIT-FUNCTION TO TRUE
                    SET ABORT-KEY TO TRUE
               WHEN F2-KEY
                    SET CA-ON-USER-DEFINED-FUNCTION TO TRUE
                    PERFORM 2641-USERCODE-TELA-02
                    PERFORM 2400-DISPLAY-FUNCTION-TELA
               WHEN UP-KEY
                    IF CA-TBL-CURRENT-REC > 0
                       PERFORM 2642-RECORD-LOOP-TELA
                       SUBTRACT 1 FROM CA-TBL-CURRENT-REC
                    END-IF
                    MOVE CA-TBL-CURRENT-REC TO
                        CA-COUNTER
                    PERFORM 2500-MOVE-RECORD-IN-TELA
               WHEN DOWN-KEY
                    IF CA-TBL-CURRENT-REC > 0
                       PERFORM 2642-RECORD-LOOP-TELA
                       ADD 1 TO CA-TBL-CURRENT-REC
                       MOVE CA-TBL-CURRENT-REC TO
                           CA-COUNTER
                       PERFORM 2500-MOVE-RECORD-IN-TELA
                    END-IF
               WHEN SHIFT-TAB
                    SUBTRACT 1 FROM CA-FIELD-ID
               WHEN PAGE-UP
                    IF CA-HAS-PREVIOUS-RECORD
                       PERFORM 2643-PAGE-UP-TELA
                    END-IF
               WHEN PAGE-DOWN
                    IF CA-HAS-NEXT-RECORD
                       PERFORM 2644-PAGE-DOWN-TELA
                    END-IF
               WHEN OTHER
                    ADD 1 TO CA-FIELD-ID
            END-EVALUATE.
       2620-ACCEPT-001-TELA.
            MOVE OPER-CD-OPERACAO TO SA001-OPER-CD-OPERACAO(CA-COUNTER).
            DISPLAY SA001-OPER-CD-OPERACAO(CA-COUNTER)
                LINE CA-COUNTER-1 POSITION 06 COLOR 0208.
       2630-ACCEPT-002-TELA.
            MOVE OPER-NM-OPERACAO TO SA002-OPER-NM-OPERACAO(CA-COUNTER).
            MOVE "Nome da Operacao"
                 TO CA-HINT-LINE.
            PERFORM 9200-DISPLAY-HINT-MESSAGE.
            MOVE "SA002" TO CA-HELP-KEYWORD.
            ACCEPT SA002-OPER-NM-OPERACAO(CA-COUNTER)
                LINE CA-COUNTER-1 POSITION 13 UPDATE UPPER NO BEEP
                SIZE 040 COLOR 0257
                CONTROL KEY IN CA-KEY-ENTERED.
            DISPLAY SA002-OPER-NM-OPERACAO(CA-COUNTER)
                LINE CA-COUNTER-1 POSITION 13 COLOR 0208.
            MOVE SA002-OPER-NM-OPERACAO(CA-COUNTER) TO OPER-NM-OPERACAO.
            MOVE SPACES TO CA-HELP-KEYWORD.
            PERFORM 2631-AFTER-PROC-002-TELA.
            PERFORM 9300-CLEAR-HINT-MESSAGE.
       2631-AFTER-PROC-002-TELA.
            IF  RETURN-KEY
                MOVE SA001-OPER-CD-OPERACAO(CA-COUNTER)
                        TO OPER-CD-OPERACAO
                READ SES-OPER WITH NO LOCK
                IF  SA002-OPER-NM-OPERACAO(CA-COUNTER)
                    EQUAL OPER-NM-OPERACAO
                    SET ABORT-KEY       TO TRUE
                ELSE
                    MOVE SA002-OPER-NM-OPERACAO(CA-COUNTER)
                            TO OPER-NM-OPERACAO
                    START SES-OPER KEY < OPER-CHAVE-1
                    READ SES-OPER PREVIOUS WITH NO LOCK
                    MOVE OPER-NM-OPERACAO TO SA002-OPER-NM-OPERACAO(05)
                    MOVE 1            TO CA-FIELD-ID
                    MOVE 1            TO CA-TBL-CURRENT-REC
                    MOVE 1            TO CA-COUNTER
                    MOVE 1            TO CA-COUNTER-1
                    PERFORM 2644-PAGE-DOWN-TELA
                END-IF
            END-IF.
       2632-FIELD-VALIDATION-TELA.
            MOVE 0 TO CA-KEY-ENTERED.
            SET CA-VALID-ANSWER TO TRUE.
       2633-DISPLAY-CURREC-TELA.
            DISPLAY SA001-OPER-CD-OPERACAO(CA-COUNTER)
                LINE CA-COUNTER-1 POSITION 06 COLOR 0257.
            DISPLAY SA002-OPER-NM-OPERACAO(CA-COUNTER)
                LINE CA-COUNTER-1 POSITION 13 COLOR 0257.
       2642-RECORD-LOOP-TELA.
            DISPLAY SA001-OPER-CD-OPERACAO(CA-COUNTER)
                LINE CA-COUNTER-1 POSITION 06 COLOR 0208.
            DISPLAY SA002-OPER-NM-OPERACAO(CA-COUNTER)
                LINE CA-COUNTER-1 POSITION 13 COLOR 0208.
       2643-CLEAR-ARRAY-CELL-TELA.
            DISPLAY SPACE SIZE 004
                  LINE CA-COUNTER-1 POSITION 06 COLOR 0208.
            DISPLAY SPACE SIZE 040
                  LINE CA-COUNTER-1 POSITION 13 COLOR 0208.
       2644-ARRAY-INIT-VALUE-TELA.
       2645-INITIALIZE-TABLE-TELA.
            INITIALIZE SA04-G.
       2310-LOAD-TABLE-NEXT-TELA.
            PERFORM 2645-INITIALIZE-TABLE-TELA.
            MOVE 0 TO CA-COUNTER CA-MAX-RECORD-TELA.
            PERFORM UNTIL NOT VALID-SES-OPER OR CA-COUNTER >= 005
               OR OPER-CHAVE-1 > TO-OPER-CHAVE-1
               ADD 1 TO CA-COUNTER CA-MAX-RECORD-TELA
               MOVE OPER-CD-OPERACAO TO
                  SA001-OPER-CD-OPERACAO(CA-COUNTER)
               MOVE OPER-NM-OPERACAO TO
                  SA002-OPER-NM-OPERACAO(CA-COUNTER)
  ******> Embedded COBOL entry point for BEFORE READ RECORD
  ******> Embedded COBOL entry point for BEFORE READ ARRAY RECORD
               READ SES-OPER NEXT WITH NO LOCK
  ******> Embedded COBOL entry point for AFTER READ RECORD
  ******> Embedded COBOL entry point for AFTER READ ARRAY RECORD
            END-PERFORM.
            IF VALID-SES-OPER AND OPER-CHAVE-1
                 NOT > TO-OPER-CHAVE-1
               SET CA-HAS-NEXT-RECORD TO TRUE
            ELSE
               SET CA-HAS-NEXT-RECORD TO FALSE
            END-IF.
            IF CA-COUNTER < 05 - 1 AND CA-HAS-PREVIOUS-RECORD
               AND NOT CA-REPEAT-LOAD-TABLE
               SET CA-REPEAT-LOAD-TABLE TO TRUE
               MOVE SA002-OPER-NM-OPERACAO(CA-MAX-RECORD-TELA)
                     TO OPER-NM-OPERACAO
  ******> Embedded COBOL entry point for BEFORE READ RECORD
  ******> Embedded COBOL entry point for BEFORE READ ARRAY RECORD
               START SES-OPER KEY NOT < OPER-CHAVE-1
               READ SES-OPER PREVIOUS WITH NO LOCK
  ******> Embedded COBOL entry point for AFTER READ RECORD
  ******> Embedded COBOL entry point for AFTER READ ARRAY RECORD
               PERFORM 2311-LOAD-TABLE-PREV-TELA
            END-IF.
       2311-LOAD-TABLE-PREV-TELA.
            PERFORM 2645-INITIALIZE-TABLE-TELA.
            MOVE 05 TO CA-COUNTER.
            MOVE 0 TO CA-MAX-RECORD-TELA.
            PERFORM UNTIL NOT VALID-SES-OPER OR CA-COUNTER < 1
               OR OPER-CHAVE-1 < FROM-OPER-CHAVE-1
               ADD 1 TO CA-MAX-RECORD-TELA
               MOVE OPER-CD-OPERACAO TO
                  SA001-OPER-CD-OPERACAO(CA-COUNTER)
               MOVE OPER-NM-OPERACAO TO
                  SA002-OPER-NM-OPERACAO(CA-COUNTER)
  ******> Embedded COBOL entry point for BEFORE READ RECORD
  ******> Embedded COBOL entry point for BEFORE READ ARRAY RECORD
               SUBTRACT 1 FROM CA-COUNTER
               READ SES-OPER PREVIOUS WITH NO LOCK
  ******> Embedded COBOL entry point for AFTER READ RECORD
  ******> Embedded COBOL entry point for AFTER READ ARRAY RECORD
            END-PERFORM.
            IF VALID-SES-OPER AND OPER-CHAVE-1
                 NOT < FROM-OPER-CHAVE-1
               SET CA-HAS-PREVIOUS-RECORD TO TRUE
            ELSE
               SET CA-HAS-PREVIOUS-RECORD TO FALSE
            END-IF.
            IF CA-COUNTER > 1 AND NOT CA-REPEAT-LOAD-TABLE
               SET CA-REPEAT-LOAD-TABLE TO TRUE
               MOVE FROM-OPER-CHAVE-1
                  TO OPER-CHAVE-1
  ******> Embedded COBOL entry point for BEFORE READ RECORD
  ******> Embedded COBOL entry point for BEFORE READ ARRAY RECORD
               START SES-OPER KEY NOT < OPER-CHAVE-1
               READ SES-OPER NEXT WITH NO LOCK
  ******> Embedded COBOL entry point for AFTER READ RECORD
  ******> Embedded COBOL entry point for AFTER READ ARRAY RECORD
               PERFORM 2310-LOAD-TABLE-NEXT-TELA
            END-IF.
       2330-DISPLAY-ARRAY-TELA.
            PERFORM VARYING CA-COUNTER FROM 1 BY 1
                 UNTIL CA-COUNTER > 05
               COMPUTE CA-COUNTER-1 = (CA-COUNTER - 1) * 01 + 004
               IF CA-COUNTER NOT > CA-MAX-RECORD-TELA
                  PERFORM 2642-RECORD-LOOP-TELA
               ELSE
                  PERFORM 2643-CLEAR-ARRAY-CELL-TELA
               END-IF
            END-PERFORM.
            MOVE CA-TBL-CURRENT-REC TO CA-COUNTER.
            PERFORM 2500-MOVE-RECORD-IN-TELA.
       2610-DISPLAY-RECORD-TELA.
            EVALUATE TRUE
               WHEN CA-TBL-CURRENT-REC < 1
                    IF CA-HAS-PREVIOUS-RECORD
                       PERFORM 2611-SCROLL-DOWN-TELA
                    END-IF
                    ADD 1 TO CA-TBL-CURRENT-REC
                    MOVE CA-TBL-CURRENT-REC TO
                        CA-COUNTER
                    PERFORM 2500-MOVE-RECORD-IN-TELA
               WHEN CA-TBL-CURRENT-REC > CA-MAX-RECORD-TELA + 1
                    SUBTRACT 1 FROM CA-TBL-CURRENT-REC
                    MOVE CA-TBL-CURRENT-REC TO
                        CA-COUNTER
                    PERFORM 2500-MOVE-RECORD-IN-TELA
               WHEN CA-TBL-CURRENT-REC > 05
                    IF CA-HAS-NEXT-RECORD OR
                       CA-TBL-CURRENT-REC = 05 + 1
                       PERFORM 2612-SCROLL-UP-TELA
                    END-IF
                    SUBTRACT 1 FROM CA-TBL-CURRENT-REC
                    MOVE CA-TBL-CURRENT-REC TO
                        CA-COUNTER
                    IF NOT CA-HAS-NEXT-RECORD
                       PERFORM 2644-ARRAY-INIT-VALUE-TELA
                    END-IF
                    PERFORM 2500-MOVE-RECORD-IN-TELA
               WHEN CA-TBL-CURRENT-REC = CA-MAX-RECORD-TELA + 1
                       AND CA-FIELD-ID = 1
                    MOVE CA-TBL-CURRENT-REC TO
                        CA-COUNTER
                    PERFORM 2644-ARRAY-INIT-VALUE-TELA
            END-EVALUATE.
            MOVE CA-TBL-CURRENT-REC TO CA-COUNTER.
            COMPUTE CA-COUNTER-1 = (CA-TBL-CURRENT-REC - 1) *
                                01 + 004.
            PERFORM 2633-DISPLAY-CURREC-TELA.
       2612-SCROLL-UP-TELA.
            MOVE SA002-OPER-NM-OPERACAO(1)
                  TO OPER-NM-OPERACAO
  ******> Embedded COBOL entry point for BEFORE READ RECORD
  ******> Embedded COBOL entry point for BEFORE READ ARRAY RECORD
            START SES-OPER KEY > OPER-CHAVE-1
            INVALID
                SET CA-HAS-NEXT-RECORD TO FALSE
            NOT INVALID
                READ SES-OPER NEXT WITH NO LOCK
  ******> Embedded COBOL entry point for AFTER READ RECORD
  ******> Embedded COBOL entry point for AFTER READ ARRAY RECORD
                SET CA-HAS-PREVIOUS-RECORD TO TRUE
                SET CA-REPEAT-LOAD-TABLE TO FALSE
                PERFORM 2310-LOAD-TABLE-NEXT-TELA
                PERFORM 2320-MOVE-FIELDS-OUT-TELA
                PERFORM 2210-DISPLAY-FIELDS-TELA
                PERFORM 2330-DISPLAY-ARRAY-TELA
            END-START.
       2611-SCROLL-DOWN-TELA.
            MOVE SA002-OPER-NM-OPERACAO(CA-MAX-RECORD-TELA)
                  TO OPER-NM-OPERACAO
  ******> Embedded COBOL entry point for BEFORE READ RECORD
  ******> Embedded COBOL entry point for BEFORE READ ARRAY RECORD
            START SES-OPER KEY < OPER-CHAVE-1
            INVALID
                SET CA-HAS-PREVIOUS-RECORD TO FALSE
            NOT INVALID
                READ SES-OPER PREVIOUS WITH NO LOCK
  ******> Embedded COBOL entry point for AFTER READ RECORD
  ******> Embedded COBOL entry point for AFTER READ ARRAY RECORD
                SET CA-HAS-NEXT-RECORD TO TRUE
                SET CA-REPEAT-LOAD-TABLE TO FALSE
                PERFORM 2311-LOAD-TABLE-PREV-TELA
                PERFORM 2320-MOVE-FIELDS-OUT-TELA
                PERFORM 2210-DISPLAY-FIELDS-TELA
                PERFORM 2330-DISPLAY-ARRAY-TELA
            END-START.
       2643-PAGE-UP-TELA.
            MOVE SA002-OPER-NM-OPERACAO(1)
                  TO OPER-NM-OPERACAO
  ******> Embedded COBOL entry point for BEFORE READ RECORD
  ******> Embedded COBOL entry point for BEFORE READ ARRAY RECORD
            START SES-OPER KEY < OPER-CHAVE-1
            INVALID
                SET CA-HAS-PREVIOUS-RECORD TO FALSE
            NOT INVALID
                READ SES-OPER PREVIOUS WITH NO LOCK
  ******> Embedded COBOL entry point for AFTER READ RECORD
  ******> Embedded COBOL entry point for AFTER READ ARRAY RECORD
                SET CA-HAS-NEXT-RECORD TO TRUE
                SET CA-REPEAT-LOAD-TABLE TO FALSE
                PERFORM 2311-LOAD-TABLE-PREV-TELA
                PERFORM 2320-MOVE-FIELDS-OUT-TELA
                PERFORM 2210-DISPLAY-FIELDS-TELA
                PERFORM 2330-DISPLAY-ARRAY-TELA
            END-START.
       2644-PAGE-DOWN-TELA.
            MOVE SA002-OPER-NM-OPERACAO(05)
                  TO OPER-NM-OPERACAO
  ******> Embedded COBOL entry point for BEFORE READ RECORD
  ******> Embedded COBOL entry point for BEFORE READ ARRAY RECORD
            START SES-OPER KEY > OPER-CHAVE-1
            INVALID
                SET CA-HAS-NEXT-RECORD TO FALSE
            NOT INVALID
                READ SES-OPER NEXT WITH NO LOCK
  ******> Embedded COBOL entry point for AFTER READ RECORD
  ******> Embedded COBOL entry point for AFTER READ ARRAY RECORD
                SET CA-HAS-PREVIOUS-RECORD TO TRUE
                SET CA-REPEAT-LOAD-TABLE TO FALSE
                PERFORM 2310-LOAD-TABLE-NEXT-TELA
                PERFORM 2320-MOVE-FIELDS-OUT-TELA
                PERFORM 2210-DISPLAY-FIELDS-TELA
                PERFORM 2330-DISPLAY-ARRAY-TELA
            END-START.
       2645-REDRAW-TELA.
            MOVE SA002-OPER-NM-OPERACAO(1)
                  TO OPER-NM-OPERACAO
  ******> Embedded COBOL entry point for BEFORE READ RECORD
  ******> Embedded COBOL entry point for BEFORE READ ARRAY RECORD
            START SES-OPER KEY NOT < OPER-CHAVE-1
            INVALID
                PERFORM 2645-INITIALIZE-TABLE-TELA
                PERFORM 2320-MOVE-FIELDS-OUT-TELA
                PERFORM 2210-DISPLAY-FIELDS-TELA
                PERFORM 2330-DISPLAY-ARRAY-TELA
                MOVE 0 TO CA-TBL-CURRENT-REC
            NOT INVALID
                READ SES-OPER NEXT WITH NO LOCK
  ******> Embedded COBOL entry point for AFTER READ RECORD
  ******> Embedded COBOL entry point for AFTER READ ARRAY RECORD
                SET CA-REPEAT-LOAD-TABLE TO FALSE
                PERFORM 2310-LOAD-TABLE-NEXT-TELA
                PERFORM 2320-MOVE-FIELDS-OUT-TELA
                PERFORM 2210-DISPLAY-FIELDS-TELA
                PERFORM 2330-DISPLAY-ARRAY-TELA
            END-START.
       2641-USERCODE-TELA-02.
            SET CA-ON-USER-DEFINED-FUNCTION TO TRUE.
            move ca-tbl-current-rec        to i
            move SA001-OPER-CD-OPERACAO(I) TO EXT-CD-OPERACAO.
            CALL "SES5062" ON OVERFLOW
                  PERFORM 9100-CALL-OVERFLOW
            END-CALL
            CANCEL "SES5062".
       2642-MOVE-FIELDS-IN-TELA.
       2320-MOVE-FIELDS-OUT-TELA.
       2500-MOVE-RECORD-IN-TELA.
            MOVE SA001-OPER-CD-OPERACAO(CA-COUNTER) TO OPER-CD-OPERACAO.
            MOVE SA002-OPER-NM-OPERACAO(CA-COUNTER) TO OPER-NM-OPERACAO.
       2510-MOVE-RECORD-OUT-TELA.
            MOVE OPER-CD-OPERACAO TO SA001-OPER-CD-OPERACAO(CA-COUNTER).
            MOVE OPER-NM-OPERACAO TO SA002-OPER-NM-OPERACAO(CA-COUNTER).
       2220-EMB-ADS-TELA.
            CALL "RBORDA" USING "D 0203105566".
            CANCEL "RBORDA".
            DISPLAY " O p e r a c o e s " AT 0219.
       4000-CLOSE-ALL-FILES.
            CLOSE SES-OPER.
       1100-SET-HELP-LINK.
            SET ENVIRONMENT "KEYSTROKE" TO 'HOT-KEY="causrhlp" k1'.
  ******> Embedded COBOL entry point for EXTENDED ROUTINE
       3000-EMB-BCF-SES5006.
            move ca-tbl-current-rec        to i
            move SA001-OPER-CD-OPERACAO(I) TO LINK-CD-OPERACAO.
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
            PERFORM 4000-CLOSE-ALL-FILES
            PERFORM 5000-EXIT-STOP.
       9200-DISPLAY-HINT-MESSAGE.
            call "camessag"
            cancel "camessag".
       9300-CLEAR-HINT-MESSAGE.
            MOVE "CLEAR-HINT-WINDOW" TO CA-HINT-LINE
            call "camessag"
            cancel "camessag".
