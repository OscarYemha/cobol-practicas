      * CUENTA: practica de IF, condiciones combinadas, niveles 88 y
      * EVALUATE sobre los datos de una cuenta bancaria.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CUENTA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-CUENTA.
          05 WS-NUMERO         PIC 9(6)       VALUE 100234.
          05 WS-SALDO          PIC 9(7)V99    VALUE 2500.00.
          05 WS-ESTADO         PIC X          VALUE "A".
             88 CUENTA-ACTIVA                 VALUE "A".
             88 CUENTA-BLOQUEADA              VALUE "B".
             88 CUENTA-CERRADA                VALUE "C".
          05 WS-TIPO           PIC 9          VALUE 2.
       01 WS-RETIRO            PIC 9(7)V99    VALUE 3000.00.

       PROCEDURE DIVISION.
           *> --- IF simple ---
           IF WS-SALDO > 1000
              DISPLAY "Saldo mayor a 1000"
           ELSE
              DISPLAY "Saldo bajo"
           END-IF.

           *> --- Niveles 88 ---
           IF CUENTA-ACTIVA
              DISPLAY "La cuenta esta activa"
           END-IF.

           SET CUENTA-BLOQUEADA TO TRUE.
           DISPLAY "Estado ahora: " WS-ESTADO.

           *> --- Condiciones combinadas ---
           IF CUENTA-ACTIVA AND WS-RETIRO <= WS-SALDO
              DISPLAY "Retiro aprobado"
           ELSE
              DISPLAY "Retiro rechazado"
           END-IF.

           *> --- EVALUATE ---
           EVALUATE WS-TIPO
              WHEN 1
                 DISPLAY "Caja de ahorro"
              WHEN 2
                 DISPLAY "Cuenta corriente"
              WHEN OTHER
                 DISPLAY "Tipo desconocido"
           END-EVALUATE.

           EVALUATE TRUE
              WHEN CUENTA-ACTIVA
                 DISPLAY "Operar normalmente"
              WHEN CUENTA-BLOQUEADA
                 DISPLAY "Contactar al cliente"
              WHEN CUENTA-CERRADA
                 DISPLAY "No operar"
           END-EVALUATE.

           STOP RUN.
