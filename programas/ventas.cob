       IDENTIFICATION DIVISION.
       PROGRAM-ID. VENTAS.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT VENTAS ASSIGN TO "ventas.dat"
              ORGANIZATION IS LINE SEQUENTIAL
              FILE STATUS IS WS-FS.

       DATA DIVISION.
       FILE SECTION.
       FD  VENTAS.
       01  REG-VENTA.
           05 VTA-SUC        PIC X(3).
           05 VTA-VENDEDOR   PIC X(10).
           05 VTA-IMPORTE    PIC 9(5)V99.

       WORKING-STORAGE SECTION.
       01  WS-FS             PIC XX.
           88 FIN-ARCHIVO    VALUE "10".
       01  WS-SUC-ANT        PIC X(3).
       01  WS-TOT-SUC        PIC 9(7)V99    VALUE 0.
       01  WS-TOT-GRAL       PIC 9(8)V99    VALUE 0.
       01  WS-LEIDOS         PIC 9(5)       VALUE 0.
       01  WS-CANT-VENTAS    PIC 9(5)       VALUE 0.
       01  WS-ERROR          PIC X          VALUE "N".
           88 ERROR-SECUENCIA               VALUE "S".
       01  WS-ED-IMP         PIC ZZ,ZZ9.99.
       01  WS-ED-TOT         PIC ZZ,ZZZ,ZZ9.99.
       01  WS-ED-CANT-TOT    PIC ZZZZ9.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
           PERFORM 1000-INICIO
           PERFORM 2000-PROCESO UNTIL FIN-ARCHIVO OR ERROR-SECUENCIA
           PERFORM 3000-FIN
           STOP RUN.

       1000-INICIO.
           OPEN INPUT VENTAS
           IF WS-FS NOT = "00"
              DISPLAY "Error al abrir VENTAS. FS=" WS-FS
              MOVE 12 TO RETURN-CODE
              STOP RUN
           END-IF
           PERFORM 8000-LEER
           IF NOT FIN-ARCHIVO
              MOVE VTA-SUC TO WS-SUC-ANT
              DISPLAY "SUCURSAL " WS-SUC-ANT
           END-IF.

       2000-PROCESO.
           IF VTA-SUC < WS-SUC-ANT
              DISPLAY "ERROR DE SECUENCIA: " REG-VENTA
              SET ERROR-SECUENCIA TO TRUE
           ELSE 
              IF
                 VTA-SUC NOT = WS-SUC-ANT
                 PERFORM 2100-CORTE-SUC
                 MOVE VTA-SUC TO WS-SUC-ANT
                 DISPLAY "SUCURSAL " WS-SUC-ANT
              END-IF 
              ADD 1 TO WS-CANT-VENTAS
              ADD VTA-IMPORTE TO WS-TOT-SUC
              MOVE VTA-IMPORTE TO WS-ED-IMP
              DISPLAY "   " VTA-VENDEDOR WS-ED-IMP
              PERFORM 8000-LEER
           END-IF.

       2100-CORTE-SUC.
           MOVE WS-TOT-SUC TO WS-ED-TOT
           MOVE WS-CANT-VENTAS TO WS-ED-CANT-TOT
           DISPLAY "   SUBTOTAL " WS-SUC-ANT ": " WS-ED-TOT
           DISPLAY "   CANTIDAD VENTAS: " 
              FUNCTION TRIM(WS-ED-CANT-TOT)
           ADD WS-TOT-SUC TO WS-TOT-GRAL
           MOVE 0 TO WS-TOT-SUC
           MOVE 0 TO WS-CANT-VENTAS.

       3000-FIN.
           IF ERROR-SECUENCIA
              DISPLAY "PROCESO CANCELADO: ARCHIVO DESORDENADO"
              MOVE 8 TO RETURN-CODE
           ELSE
              IF WS-LEIDOS > 0
                 PERFORM 2100-CORTE-SUC
              END-IF
              MOVE WS-TOT-GRAL TO WS-ED-TOT
              DISPLAY "TOTAL GENERAL: " WS-ED-TOT
           END-IF
           DISPLAY "Registros leidos: " WS-LEIDOS
           CLOSE VENTAS.

       8000-LEER.
           READ VENTAS 
              AT END CONTINUE
              NOT AT END ADD 1 TO WS-LEIDOS
           END-READ.
           