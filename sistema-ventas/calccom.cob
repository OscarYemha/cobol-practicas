      * calccom.cob - Subprograma: comision de una venta
      * 5% si el importe es menor a 100, 8% si es 100 o mas
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CALCCOM.

       DATA DIVISION.
       LINKAGE SECTION.
       01  LK-IMPORTE          PIC 9(5)V99.
       01  LK-COMISION         PIC 9(5)V99.

       PROCEDURE DIVISION USING LK-IMPORTE LK-COMISION.
       0000-CALCULAR.
           IF LK-IMPORTE < 100
               COMPUTE LK-COMISION ROUNDED = LK-IMPORTE * 0.05
           ELSE
               COMPUTE LK-COMISION ROUNDED = LK-IMPORTE * 0.08
           END-IF
           GOBACK.
