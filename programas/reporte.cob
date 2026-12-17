       IDENTIFICATION DIVISION.
       PROGRAM-ID. REPORTE.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.

           SELECT CLIENTES ASSIGN TO "clientes_prueba.dat"
              ORGANIZATION IS LINE SEQUENTIAL
              FILE STATUS IS WS-FS-CLIENTES.
           SELECT REPORTE ASSIGN TO "reporte.txt"
              ORGANIZATION IS LINE SEQUENTIAL
              FILE STATUS IS WS-FS-REPORTE.

       DATA DIVISION.
       FILE SECTION.
       FD  CLIENTES.
       01  REG-CLIENTE.
           05 CLI-ID            PIC 9(5).
           05 CLI-NOMBRE        PIC X(15).
           05 CLI-SALDO         PIC 9(8)V99.
           05 CLI-SIGNO         PIC X.
              88 SIGNO-VALIDO                     VALUE "+" "-".

       FD  REPORTE.
       01  REG-REPORTE          PIC X(60).

       WORKING-STORAGE SECTION.
       01  WS-FS-CLIENTES       PIC XX.
       01  WS-FS-REPORTE        PIC XX.
       01  WS-FIN               PIC X             VALUE "N".
           88 FIN-ARCHIVO                         VALUE "S".

       01  WS-CONTADORES.
           05 WS-LEIDOS         PIC 9(5)          VALUE 0.
           05 WS-VALIDOS        PIC 9(5)          VALUE 0.
           05 WS-RECHAZADOS     PIC 9(5)          VALUE 0.
       01  WS-SALDO             PIC S9(8)V99      VALUE 0.
       01  WS-TOTAL             PIC S9(9)V99      VALUE 0.

       01  WS-ENCABEZADO.
           05 FILLER            PIC X(6)          VALUE "ID".
           05 FILLER            PIC X(16)         VALUE "CLIENTE".
           05 FILLER            PIC X(14)        VALUE "         SALDO".
       01  WS-LINEA-DETALLE.
           05 DET-ID            PIC 9(5).
           05 FILLER            PIC X             VALUE SPACE.
           05 DET-NOMBRE        PIC X(15).
           05 FILLER            PIC X             VALUE SPACE.
           05 DET-SALDO         PIC ---,---,--9.99.
       01  WS-LINEA-TOTAL.
           05 FILLER            PIC X(20)         VALUE "TOTAL CARTERA".
           05 TOT-SALDO         PIC -,---,---,--9.99.
       01  WS-LINEA-CONTROL.
           05 FILLER            PIC X(12)         VALUE "Leidos:".
           05 CTL-LEIDOS        PIC ZZZZ9.
           05 FILLER            PIC X(13)         VALUE "  Validos:".
           05 CTL-VALIDOS       PIC ZZZZ9.
           05 FILLER            PIC X(13)         VALUE "  Rechazados:".
           05 CTL-RECHAZADOS    PIC ZZZZ9.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
           PERFORM 1000-INICIO.
           PERFORM 2000-PROCESO UNTIL FIN-ARCHIVO.
           PERFORM 3000-FIN.
           STOP RUN.

       1000-INICIO.
           OPEN INPUT CLIENTES.
           IF WS-FS-CLIENTES NOT = "00"
               DISPLAY "Error al abrir CLIENTES. FS=" WS-FS-CLIENTES
               MOVE 12 TO RETURN-CODE
               STOP RUN
           END-IF.
           OPEN OUTPUT REPORTE.
           IF WS-FS-REPORTE NOT = "00"
               DISPLAY"Error al abrir REPORTE. FS=" WS-FS-REPORTE
               MOVE 12 TO RETURN-CODE
               STOP RUN
           END-IF.
           WRITE REG-REPORTE FROM WS-ENCABEZADO.
           PERFORM 2100-LEER.

       2000-PROCESO.
           IF CLI-ID IS NUMERIC AND CLI-SALDO IS NUMERIC
              AND SIGNO-VALIDO
                 PERFORM 2200-PROCESAR-VALIDO
           ELSE
              ADD 1 TO WS-RECHAZADOS
              DISPLAY "Rechazado (registro " WS-LEIDOS "): ["
                 REG-CLIENTE "]"
           END-IF.
           PERFORM 2100-LEER.

       2100-LEER.
           READ CLIENTES
              AT END
                 SET FIN-ARCHIVO TO TRUE
              NOT AT END
                 ADD 1 TO WS-LEIDOS
           END-READ.

       2200-PROCESAR-VALIDO.
           ADD 1 TO WS-VALIDOS.
           MOVE CLI-SALDO TO WS-SALDO.
           IF CLI-SIGNO = "-"
              COMPUTE WS-SALDO = WS-SALDO * -1
           END-IF.
           ADD WS-SALDO TO WS-TOTAL.
           MOVE CLI-ID TO DET-ID.
           MOVE CLI-NOMBRE TO DET-NOMBRE.
           MOVE WS-SALDO TO DET-SALDO.
           WRITE REG-REPORTE FROM WS-LINEA-DETALLE.

       3000-FIN.
           MOVE WS-TOTAL TO TOT-SALDO.
           WRITE REG-REPORTE FROM WS-LINEA-TOTAL.
           MOVE WS-LEIDOS TO CTL-LEIDOS.
           MOVE WS-VALIDOS TO CTL-VALIDOS.
           MOVE WS-RECHAZADOS TO CTL-RECHAZADOS.
           WRITE REG-REPORTE FROM WS-LINEA-CONTROL.
           CLOSE CLIENTES REPORTE.
           DISPLAY "Proceso terminado. Ver reporte.txt".
