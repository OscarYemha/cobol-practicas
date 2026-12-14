      * PLAZO-FIJO: simula un plazo fijo de $100.000 con interes
      * compuesto mensual del 2,5% durante WS-MESES meses. Muestra el
      * interes y el capital de cada mes y el interes total ganado.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. PLAZO-FIJO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-CAPITAL           PIC 9(7)V99    VALUE 100000.00.
       01  WS-TASA              PIC 9V999      VALUE 0.025.
       01  WS-INTERES           PIC 9(7)V99    VALUE 0.
       01  WS-INTERES-TOTAL     PIC 9(7)V99    VALUE 0.
       01  WS-I                 PIC 9(3)       VALUE 0.
       01  WS-TOTAL             PIC 9(7)V99    VALUE 0.
       01  WS-MESES             PIC 9(2)       VALUE 6.

       01  WS-ED-MES            PIC ZZ9.
       01  WS-ED-INTERES        PIC $$,$$$,$$9.99.
       01  WS-ED-TOTAL          PIC $$,$$$,$$9.99.
       01  WS-ED-INTERES-TOTAL  PIC $$,$$$,$$9.99.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
           MOVE WS-CAPITAL TO WS-TOTAL.
           PERFORM 1000-CALCULAR
              VARYING WS-I FROM 1 BY 1 UNTIL WS-I > WS-MESES.

           DISPLAY "Interes total ganado: " WS-ED-INTERES-TOTAL.
           STOP RUN.

       1000-CALCULAR.
           COMPUTE WS-INTERES ROUNDED = WS-TOTAL * WS-TASA.
           MOVE WS-INTERES TO WS-ED-INTERES.

           ADD WS-INTERES TO WS-INTERES-TOTAL.
           MOVE WS-INTERES-TOTAL TO WS-ED-INTERES-TOTAL.

           ADD WS-INTERES TO WS-TOTAL.
           MOVE WS-TOTAL TO WS-ED-TOTAL.
           MOVE WS-I TO WS-ED-MES.

           DISPLAY "Mes " FUNCTION TRIM(WS-ED-MES) " interes "
              WS-ED-INTERES " - capital   " WS-ED-TOTAL.
