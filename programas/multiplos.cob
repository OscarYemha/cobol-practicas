      * MULTIPLOS: recorre los numeros del 1 al 20, muestra los que son
      * multiplos de WS-NUMERO (3) y al final informa cuantos hay y
      * cuanto suman.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. MULTIPLOS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NUMERO          PIC 9(2)    VALUE 3.
       01 WS-I               PIC 9(2)    VALUE 0.
       01 WS-COCIENTE        PIC 9(4)    VALUE 0.
       01 WS-RESTO           PIC 9(2)    VALUE 0.
           88 ES-MULTIPLO                VALUE 0.
       01 WS-CANT-MULTIPLOS  PIC 9(2)    VALUE 0.
       01 WS-SUMA            PIC 9(4)    VALUE 0.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
           PERFORM 1000-CALCULAR
              VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 20.
           DISPLAY "Cantidad: " WS-CANT-MULTIPLOS.
           DISPLAY "Suma: " WS-SUMA.
           STOP RUN.

       1000-CALCULAR.
           DIVIDE WS-I BY WS-NUMERO
              GIVING WS-COCIENTE
              REMAINDER WS-RESTO.

           IF ES-MULTIPLO
              DISPLAY "Multiplo de " WS-NUMERO ": " WS-I
              ADD 1 TO WS-CANT-MULTIPLOS
              ADD WS-I TO WS-SUMA
           END-IF.
