      * ordenar.cob - PASO 1: valida y ordena las ventas
      * Entrada: ventas.dat  Salida: ventas_ord.dat
      * RC 0 = OK, 4 = hubo rechazados, 12 = error de archivo/sort
       IDENTIFICATION DIVISION.
       PROGRAM-ID. ORDENAR.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ENTRADA ASSIGN TO "ventas.dat"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-FS.
           SELECT SALIDA  ASSIGN TO "ventas_ord.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT TRABAJO ASSIGN TO "sortwk".

       DATA DIVISION.
       FILE SECTION.
       FD  ENTRADA.
       01  REG-ENTRADA         PIC X(20).
       FD  SALIDA.
       01  REG-SALIDA          PIC X(20).
       SD  TRABAJO.
       01  REG-TRABAJO.
           COPY VENTAREG REPLACING LEADING ==VTA-== BY ==TRB-==.

       WORKING-STORAGE SECTION.
       01  WS-FS               PIC XX.
           88 FIN-ENTRADA      VALUE "10".
       01  WS-VENTA.
           COPY VENTAREG.
       01  WS-LEIDOS           PIC 9(5) VALUE 0.
       01  WS-RECHAZADOS       PIC 9(5) VALUE 0.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
           SORT TRABAJO
               ON ASCENDING KEY TRB-SUC
               ON DESCENDING KEY TRB-IMPORTE
               INPUT PROCEDURE 1000-FILTRAR
               GIVING SALIDA
           IF SORT-RETURN NOT = 0
               DISPLAY "Error en el SORT. SORT-RETURN=" SORT-RETURN
               MOVE 12 TO RETURN-CODE
           ELSE
               IF WS-RECHAZADOS > 0
                   MOVE 4 TO RETURN-CODE
               END-IF
           END-IF
           DISPLAY "Leidos: " WS-LEIDOS "  Rechazados: " WS-RECHAZADOS
           STOP RUN.

       1000-FILTRAR.
           OPEN INPUT ENTRADA
           IF WS-FS NOT = "00"
               DISPLAY "Error al abrir ENTRADA. FS=" WS-FS
               MOVE 12 TO RETURN-CODE
               STOP RUN
           END-IF
           PERFORM 1100-LEER
           PERFORM UNTIL FIN-ENTRADA
               IF VTA-IMPORTE IS NUMERIC
                   RELEASE REG-TRABAJO FROM WS-VENTA
               ELSE
                   ADD 1 TO WS-RECHAZADOS
                   DISPLAY "Rechazado: " WS-VENTA
               END-IF
               PERFORM 1100-LEER
           END-PERFORM
           CLOSE ENTRADA.

       1100-LEER.
           READ ENTRADA INTO WS-VENTA
               AT END CONTINUE
               NOT AT END ADD 1 TO WS-LEIDOS
           END-READ.
