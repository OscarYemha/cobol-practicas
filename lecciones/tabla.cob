      * TABLA: muestra la tabla de multiplicar de WS-NUMERO (7) del 1
      * al 10 con MULTIPLY y cuenta cuantos resultados son pares usando
      * el resto de DIVIDE.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. TABLA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NUMERO       PIC 9(2)     VALUE 7.
       01 WS-I            PIC 9(2)     VALUE 0.
       01 WS-RESULTADO    PIC 9(4)     VALUE 0.
       01 WS-COCIENTE     PIC 9(4)     VALUE 0.
       01 WS-RESTO        PIC 9        VALUE 0.
           88 ES-PAR                  VALUE 0.
       01 WS-PARES        PIC 9(2)     VALUE 0.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
           PERFORM 1000-CALCULAR
              VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 10.
           DISPLAY "Resultados pares: " WS-PARES.
           STOP RUN.

       1000-CALCULAR.
           MULTIPLY WS-NUMERO BY WS-I GIVING WS-RESULTADO.
           DISPLAY WS-NUMERO " X " WS-I " = " WS-RESULTADO.

           DIVIDE WS-RESULTADO BY 2
              GIVING WS-COCIENTE
              REMAINDER WS-RESTO.

           IF ES-PAR
              ADD 1 TO WS-PARES
           END-IF.
