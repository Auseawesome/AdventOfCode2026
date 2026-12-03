       IDENTIFICATION DIVISION.
       PROGRAM-ID. SQUARES.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 Counter PIC 9(3) VALUE 0.
       01 XCount  PIC 9(3) VALUE 0.
       01 YCount  PIC 9(3) VALUE 0.
       01 SqSize  PIC 9(3) VALUE 0.
       01 YPlus   PIC 9(3) VALUE 0.
       01 SqCount PIC 9(5) VALUE 0.
       01 ReadLines VALUE SPACES.
           02 ReadLine OCCURS 999 TIMES.
               03 ReadChar OCCURS 999 TIMES PIC A.
       PROCEDURE DIVISION.
           PERFORM VARYING Counter FROM 1 BY 1 UNTIL Counter > 998
               ACCEPT ReadLine(Counter)
           END-PERFORM.
           PERFORM VARYING YCount FROM 1 BY 1
           UNTIL ReadChar(YCount, 1) = " "
               PERFORM VARYING XCount FROM 1 BY 1
               UNTIL ReadChar(YCount, XCount) = " "
                   IF ReadChar(YCount, XCount) = "#"
                       PERFORM VARYING Counter FROM XCount BY 1
                       UNTIL ReadChar(YCount, Counter) = " "
                           MOVE Counter TO SqSize
                           SUBTRACT XCount FROM SqSize
                           MOVE YCount TO YPlus
                           ADD SqSize TO YPlus
                           IF SqSize > 0 AND
                           ReadChar(YCount, Counter) = "#" AND
                           ReadChar(YPlus, XCount) = "#" AND
                           ReadChar(YPlus, Counter) = "#" THEN
                               ADD 1 TO SqCount
                           END-IF
                       END-PERFORM
                   END-IF
               END-PERFORM
           END-PERFORM.
           DISPLAY SqCount.
           STOP RUN.