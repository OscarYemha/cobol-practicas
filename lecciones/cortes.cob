      * CORTES: practica de corte de control. Suma las ventas de cada
      * sucursal y muestra un subtotal cada vez que cambia el codigo.
      * Usa una tabla en memoria; programas/ventas.cob hace lo mismo
      * leyendo un archivo.
      *
      * CONCEPTO: se guarda la clave anterior (WS-SUC-ANT) y se compara
      * con la actual. Si cambio, hay un corte: se muestra el subtotal,
      * se lo suma al total general y se vuelve a cero.
      *
      * ERROR CLASICO: olvidar el ultimo corte. El corte se dispara
      * cuando aparece una clave distinta, y despues de la ultima
      * sucursal no viene ninguna. Hay que hacerlo a mano al terminar
      * el bucle; si no, falta el ultimo subtotal y el total general
      * da de menos.
      *
      * ORDEN: los datos tienen que venir ordenados por la clave. Si la
      * sucursal 001 reaparece despues de la 003, saldria con dos
      * subtotales parciales. En el mainframe se ordena antes, con un
      * paso de SORT en el JCL (posicion 1, largo 3, caracter,
      * ascendente):
      *
      *   //ORDENAR  EXEC PGM=SORT
      *   //SYSOUT   DD SYSOUT=*
      *   //SORTIN   DD DSN=MI.VENTAS,DISP=SHR
      *   //SORTOUT  DD DSN=MI.VENTAS.ORDEN,DISP=(NEW,CATLG,DELETE),
      *   //            SPACE=(TRK,(1,1))
      *   //SYSIN    DD *
      *     SORT FIELDS=(1,3,CH,A)
      *   /*
      *
      * Igual conviene controlar la secuencia en el programa, por si el
      * paso de SORT falta o esta mal.
      *
      * RETURN-CODE: es el numero con que el programa avisa como
      * termino. Por convencion: 0 = bien, 4 = advertencia, 8 = error,
      * 12 o 16 = error grave. El JCL lo consulta con COND o IF para
      * decidir si corre los pasos que siguen. En Linux se ve con
      * echo $? despues de ejecutar.
      *
      * FILE STATUS: al leer de un archivo hay que controlarlo despues
      * del OPEN. Si el SELECT tiene FILE STATUS, un OPEN fallido no
      * corta el programa: queda el codigo (35 = no existe) y sigue.
      * Los READ tambien fallan, pero no por fin de archivo, asi que
      * AT END no se ejecuta nunca y el bucle de lectura es infinito.
      * Si no es "00", avisar, poner RETURN-CODE 12 y terminar.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CORTES.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
      * Cada venta: sucursal (3) e importe entero (4).
      * Para probar el error de secuencia, cambiar la ultima a "001".
       01 WS-DATOS.
           05 FILLER            PIC X(7)    VALUE "0010100".
           05 FILLER            PIC X(7)    VALUE "0010250".
           05 FILLER            PIC X(7)    VALUE "0020050".
           05 FILLER            PIC X(7)    VALUE "0020125".
           05 FILLER            PIC X(7)    VALUE "0031000".
       01 WS-VENTAS REDEFINES WS-DATOS.
           05 WS-VENTA          OCCURS 5 TIMES.
              10 WS-SUC         PIC X(3).
              10 WS-IMPORTE     PIC 9(4).

       01 WS-I                  PIC 9(2)    VALUE 0.
       01 WS-SUC-ANT            PIC X(3).
       01 WS-SUBTOTAL           PIC 9(6)    VALUE 0.
       01 WS-TOTAL              PIC 9(7)    VALUE 0.
       01 WS-ERROR              PIC X       VALUE "N".
           88 ERROR-SECUENCIA               VALUE "S".

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
      * La primera clave se guarda antes de empezar, para que la
      * primera venta no dispare un corte vacio.
           MOVE WS-SUC(1) TO WS-SUC-ANT.
           PERFORM 1000-PROCESAR
              VARYING WS-I FROM 1 BY 1
              UNTIL WS-I > 5 OR ERROR-SECUENCIA.

           IF ERROR-SECUENCIA
              DISPLAY "Error: datos desordenados"
              MOVE 8 TO RETURN-CODE
           ELSE
      * El ultimo corte: sin este PERFORM se pierde la sucursal 003.
              PERFORM 2000-CORTE
              DISPLAY "Total general: " WS-TOTAL
           END-IF.
           STOP RUN.

       1000-PROCESAR.
           IF WS-SUC(WS-I) < WS-SUC-ANT
              SET ERROR-SECUENCIA TO TRUE
           ELSE
              IF WS-SUC(WS-I) NOT = WS-SUC-ANT
                 PERFORM 2000-CORTE
                 MOVE WS-SUC(WS-I) TO WS-SUC-ANT
              END-IF
              ADD WS-IMPORTE(WS-I) TO WS-SUBTOTAL
           END-IF.

       2000-CORTE.
           DISPLAY "Sucursal " WS-SUC-ANT " subtotal: " WS-SUBTOTAL.
           ADD WS-SUBTOTAL TO WS-TOTAL.
           MOVE 0 TO WS-SUBTOTAL.
