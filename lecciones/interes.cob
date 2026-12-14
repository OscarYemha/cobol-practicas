      * INTERES: practica de COMPUTE con y sin ROUNDED, numeros con
      * signo (S) y PIC de edicion para mostrar montos y saldos.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. INTERES.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-CAPITAL         PIC 9(7)V99    VALUE 123456.78.
       01 WS-TASA            PIC 9V9999     VALUE 0.0375.
       01 WS-INTERES         PIC 9(7)V99.
       01 WS-INTERES-TRUNC   PIC 9(7)V99.
       01 WS-TOTAL           PIC 9(7)V99.
       01 WS-SALDO           PIC S9(7)V99   VALUE 1000.00.
       01 WS-RETIRO          PIC 9(7)V99    VALUE 1250.50.

       01 WS-ED-MONTO        PIC $$,$$$,$$9.99.
       01 WS-ED-SALDO        PIC --,---,--9.99.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
           COMPUTE WS-INTERES-TRUNC = WS-CAPITAL * WS-TASA.
           COMPUTE WS-INTERES ROUNDED = WS-CAPITAL * WS-TASA.
           DISPLAY "Interes truncado:    "  WS-INTERES-TRUNC.
           DISPLAY "Interes redondeado:  "  WS-INTERES.

           COMPUTE WS-TOTAL = WS-CAPITAL + WS-INTERES.
           MOVE WS-TOTAL TO WS-ED-MONTO.
           DISPLAY "Total crudo:   "  WS-TOTAL.
           DISPLAY "Total editado: "  WS-ED-MONTO.

           SUBTRACT WS-RETIRO FROM WS-SALDO.
           MOVE WS-SALDO TO WS-ED-SALDO.
           DISPLAY "Saldo crudo:   "  WS-SALDO.
           DISPLAY "Saldo editado: "  WS-ED-SALDO.
           STOP RUN.
