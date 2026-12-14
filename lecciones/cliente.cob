      * CLIENTE: practica de registros con niveles 01/05/10. Muestra
      * campos sueltos, un grupo (la fecha) y el registro completo.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CLIENTE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-CLIENTE.
          05 WS-ID             PIC 9(5)       VALUE 123.
          05 WS-NOMBRE         PIC X(15)      VALUE "Oscar Yemha".
          05 WS-FECHA-ALTA.
             10 WS-ANIO        PIC 9(4)       VALUE 2026.
             10 WS-MES         PIC 9(2)       VALUE 12.
             10 WS-DIA         PIC 9(2)       VALUE 9.
          05 WS-SALDO          PIC 9(7)V99    VALUE 1500.50.

       PROCEDURE DIVISION.
           DISPLAY "Nombre: " WS-NOMBRE.
           DISPLAY "Anio de alta: " WS-ANIO.
           DISPLAY "Fecha completa: " WS-FECHA-ALTA.
           DISPLAY "Registro: [" WS-CLIENTE "]".
           STOP RUN.
