      * CLIENTES: recorre una cartera de clientes cargada en una tabla.
      * Muestra cada cuenta, el saldo total, cuantas estan en rojo y
      * quien tiene el mayor saldo, y busca clientes por codigo.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CLIENTES.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       78 CANTIDAD-CLIENTES        VALUE 5.

       01 WS-CLIENTES.
           05 WS-CLIENTE           OCCURS CANTIDAD-CLIENTES
                                      TIMES INDEXED BY IX.
              10 WS-CODIGO         PIC X(3)       VALUE SPACES.
              10 WS-APELLIDO       PIC X(15)      VALUE SPACES.
              10 WS-SALDO          PIC S9(7)V99   VALUE 0.

       01 WS-ED-SALDO              PIC --,---,--9.99.
       01 WS-I                     PIC 9(2)       VALUE 0.
       01 WS-SALDO-TOTAL           PIC S9(7)V99   VALUE 0.
       01 WS-ED-SALDO-TOTAL        PIC --,---,--9.99.
       01 WS-CANT-SALDO-NEG        PIC 9(2)       VALUE 0.
       01 WS-MAYOR-SALDO           PIC S9(7)V99   VALUE 0.
       01 WS-FLAG-SALDO            PIC 9          VALUE 0.
       01 WS-POS-MAYOR-SALDO       PIC 9(2)       VALUE 0.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.

           MOVE "C01" TO WS-CODIGO(1).
           MOVE "Perez" TO WS-APELLIDO(1).
           MOVE 1500.00 TO WS-SALDO(1).

           MOVE "C02" TO WS-CODIGO(2).
           MOVE "Gomez" TO WS-APELLIDO(2).
           MOVE -320.50 TO WS-SALDO(2).

           MOVE "C03" TO WS-CODIGO(3).
           MOVE "Lopez" TO WS-APELLIDO(3).
           MOVE 8200.75 TO WS-SALDO(3).

           MOVE "C04" TO WS-CODIGO(4).
           MOVE "Diaz" TO WS-APELLIDO(4).
           MOVE -45.00 TO WS-SALDO(4).

           MOVE "C05" TO WS-CODIGO(5).
           MOVE "Ruiz" TO WS-APELLIDO(5).
           MOVE 2300.00 TO WS-SALDO(5).

           PERFORM VARYING WS-I FROM 1 BY 1
              UNTIL WS-I > CANTIDAD-CLIENTES
                 MOVE WS-SALDO(WS-I) TO WS-ED-SALDO
                 ADD WS-SALDO(WS-I) TO WS-SALDO-TOTAL

                 IF WS-SALDO(WS-I) < 0
                    ADD 1 TO WS-CANT-SALDO-NEG
                 END-IF

                 IF WS-FLAG-SALDO = 0 OR WS-SALDO(WS-I) > WS-MAYOR-SALDO
                    MOVE 1 TO WS-FLAG-SALDO
                    MOVE WS-SALDO(WS-I) TO WS-MAYOR-SALDO
                    MOVE WS-I TO WS-POS-MAYOR-SALDO
                 END-IF

                 DISPLAY WS-CODIGO(WS-I) " " WS-APELLIDO(WS-I)
                    WS-ED-SALDO
           END-PERFORM.

           MOVE WS-SALDO-TOTAL TO WS-ED-SALDO-TOTAL.
           DISPLAY "Saldo total: " WS-ED-SALDO-TOTAL.
           DISPLAY "Cuentas en rojo: " WS-CANT-SALDO-NEG.
           DISPLAY "Mayor saldo:   " WS-APELLIDO(WS-POS-MAYOR-SALDO).

           SET IX TO 1.
           SEARCH WS-CLIENTE
              AT END
                 DISPLAY "Cliente C04: no encontrado"
              WHEN WS-CODIGO(IX) = "C04"
                 DISPLAY "Cliente C04: " WS-APELLIDO(IX)
           END-SEARCH.

           SET IX TO 1.
           SEARCH WS-CLIENTE
              AT END
                 DISPLAY "C09: no encontrado"
              WHEN WS-CODIGO(IX) = "C09"
                 DISPLAY "Cliente C09: " WS-APELLIDO(IX)
           END-SEARCH.

           STOP RUN.
