      * BUCLES: practica de parrafos y de las formas de PERFORM:
      * simple, TIMES, UNTIL y VARYING.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. BUCLES.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-CONTADOR     PIC 9(2)    VALUE 0.
       01 WS-I            PIC 9(2)    VALUE 0.
       01 WS-TOTAL        PIC 9(4)    VALUE 0.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
           DISPLAY "--- Inicio ---".
           PERFORM 1000-SALUDAR.
           PERFORM 1000-SALUDAR 2 TIMES.

           PERFORM 2000-CONTAR UNTIL WS-CONTADOR >= 3.

           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 4
              ADD WS-I TO WS-TOTAL
           END-PERFORM.
           DISPLAY "Total: " WS-TOTAL.

           DISPLAY "--- Fin ---".
           STOP RUN.

       1000-SALUDAR.
           DISPLAY "Hola desde un parrafo".

       2000-CONTAR.
           ADD 1 TO WS-CONTADOR.
           DISPLAY "Contador: " WS-CONTADOR.
