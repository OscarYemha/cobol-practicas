      * TABLAS: practica de OCCURS. Recorre las ventas de 4 trimestres
      * (total y mayor venta) y busca sucursales por codigo con SEARCH
      * sobre una tabla INDEXED BY.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. TABLAS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-VENTAS.
           05 WS-VENTA          PIC 9(5) OCCURS 4 TIMES.

       01 WS-SUCURSALES.
           05 WS-SUCURSAL       OCCURS 3 TIMES INDEXED BY IX.
              10 WS-COD         PIC X(3).
              10 WS-CIUDAD      PIC X(12).

       01 WS-I                  PIC 9(2)    VALUE 0.
       01 WS-TOTAL              PIC 9(6)    VALUE 0.
       01 WS-MAYOR              PIC 9(5)    VALUE 0.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
           MOVE 1500 TO WS-VENTA(1).
           MOVE 13200 TO WS-VENTA(2).
           MOVE 800 TO WS-VENTA(3).
           MOVE 2700 TO WS-VENTA(4).

           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 4
              DISPLAY "Trimestre " WS-I ": " WS-VENTA(WS-I)
              ADD WS-VENTA(WS-I) TO WS-TOTAL
              IF WS-VENTA(WS-I) > WS-MAYOR
                 MOVE WS-VENTA(WS-I) TO WS-MAYOR
              END-IF
           END-PERFORM.
           DISPLAY "Total: " WS-TOTAL.
           DISPLAY "Mayor: " WS-MAYOR.

           MOVE "BUE"           TO WS-COD(1).
           MOVE "Buenos Aires"  TO WS-CIUDAD(1).
           MOVE "ROS"           TO WS-COD(2).
           MOVE "Rosario"       TO WS-CIUDAD(2).
           MOVE "COR"           TO WS-COD(3).
           MOVE "Cordoba"       TO WS-CIUDAD(3).

           SET IX TO 1.
           SEARCH WS-SUCURSAL
              AT END
                 DISPLAY "ROS: codigo no encontrado"
              WHEN WS-COD(IX) = "ROS"
                 DISPLAY "ROS es " WS-CIUDAD(IX)
           END-SEARCH.

           SET IX TO 1.
           SEARCH WS-SUCURSAL
              AT END
                 DISPLAY "MDZ: codigo no encontrado"
              WHEN WS-COD(IX) = "MDZ"
                 DISPLAY "MDZ es " WS-CIUDAD(IX)
           END-SEARCH.

           STOP RUN.
