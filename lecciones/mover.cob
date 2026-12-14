      * MOVER: practica de las reglas de MOVE. Muestra truncamiento y
      * relleno en alfanumericos, alineacion por la coma en numericos y
      * MOVE sobre un grupo y sobre uno de sus campos.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. MOVER.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-CORTO       PIC X(5).
       01 WS-LARGO       PIC X(10).
       01 WS-NUM         PIC 9(3)V99.
       01 WS-FECHA.
          05 WS-ANIO     PIC 9(4).
          05 WS-MES      PIC 9(2).
          05 WS-DIA      PIC 9(2).

       PROCEDURE DIVISION.
           MOVE "Buenos Aires" TO WS-CORTO.
           DISPLAY "1. [" WS-CORTO "]".

           MOVE "Hola" TO WS-LARGO.
           DISPLAY "2. [" WS-LARGO "]".

           MOVE 1234.567 TO WS-NUM.
           DISPLAY "3. [" WS-NUM "]".

           MOVE 7 TO WS-NUM.
           DISPLAY "4. [" WS-NUM "]".

           MOVE "20251231" TO WS-FECHA.
           DISPLAY "5. Anio=" WS-ANIO " Mes=" WS-MES " Dia=" WS-DIA.

           MOVE 3 TO WS-MES.
           DISPLAY "6. [" WS-FECHA "]".

           STOP RUN.
