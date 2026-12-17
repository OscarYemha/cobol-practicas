      * SUBPROGRAMAS: practica de COPY, CALL y LINKAGE SECTION. Un
      * programa principal llama dos veces a un subprograma que esta
      * en este mismo archivo, para ver la diferencia entre pasar un
      * dato BY REFERENCE y BY CONTENT. sistema-ventas/ usa lo mismo
      * con un copybook (VENTAREG.cpy) y un subprograma (calccom.cob).
      *
      * COPY: copia un archivo de texto (copybook) dentro del fuente
      * antes de compilar, como si estuviera escrito ahi. Se usa para
      * que todos los programas que leen un archivo describan el
      * registro igual, desde un solo lugar. En GnuCOBOL se busca
      * NOMBRE.cpy en la carpeta actual o en la que se pase con -I;
      * en el mainframe, en la biblioteca del DD SYSLIB. Con
      * REPLACING se cambian nombres al copiar, por ejemplo
      * COPY VENTAREG REPLACING LEADING ==VTA-== BY ==TRB-==.
      * Este programa lo usa: se compila desde lecciones/ con
      *
      *   cobc -x -I ../sistema-ventas subprogramas.cob
      *
      * CALL "NOMBRE" USING a b: ejecuta otro programa y le pasa los
      * datos a y b. El subprograma los recibe en su LINKAGE SECTION
      * y en el PROCEDURE DIVISION USING, en el mismo orden (los
      * nombres pueden ser distintos; importa la posicion y que el
      * tamanio coincida). La LINKAGE SECTION no reserva memoria: los
      * campos apuntan a los datos del que llama.
      *
      * BY REFERENCE (el modo por defecto): el subprograma trabaja
      * sobre el mismo campo del que llama. Si lo modifica, el cambio
      * se ve al volver. Se usa para los resultados.
      * BY CONTENT: el subprograma recibe una copia. Puede modificarla
      * sin afectar el original. Se usa para proteger los datos de
      * entrada.
      *
      * GOBACK y STOP RUN: STOP RUN termina toda la ejecucion (la
      * "run unit"), aunque se ejecute en un subprograma: el que llamo
      * no sigue nunca. GOBACK vuelve al que llamo, y si se ejecuta en
      * el programa principal termina igual que STOP RUN. Por eso en
      * los subprogramas se usa siempre GOBACK.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. SUBPROGRAMAS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
      * El registro sale del copybook: VTA-SUC, VTA-VENDEDOR y
      * VTA-IMPORTE (PIC 9(5)V99).
       01 WS-VENTA.
           COPY VENTAREG.
       01 WS-RECARGO            PIC 9(5)V99 VALUE 0.
       01 WS-ED                 PIC ZZ,ZZ9.99.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
           MOVE "001"     TO VTA-SUC.
           MOVE "Perez"   TO VTA-VENDEDOR.
           MOVE 200       TO VTA-IMPORTE.

      * 1) El importe va BY CONTENT: el subprograma lo pone en cero,
      *    pero solo en su copia.
           CALL "RECARGO" USING BY CONTENT VTA-IMPORTE
                                BY REFERENCE WS-RECARGO.
           MOVE VTA-IMPORTE TO WS-ED.
           DISPLAY "BY CONTENT:   importe " WS-ED.
           MOVE WS-RECARGO TO WS-ED.
           DISPLAY "              recargo " WS-ED.

      * 2) El importe va BY REFERENCE: el cambio a cero llega aca.
           CALL "RECARGO" USING BY REFERENCE VTA-IMPORTE
                                BY REFERENCE WS-RECARGO.
           MOVE VTA-IMPORTE TO WS-ED.
           DISPLAY "BY REFERENCE: importe " WS-ED.
           MOVE WS-RECARGO TO WS-ED.
           DISPLAY "              recargo " WS-ED.

      * Si RECARGO terminara con STOP RUN en lugar de GOBACK, esta
      * linea no se mostraria.
           DISPLAY "Volvi del subprograma".
           STOP RUN.
       END PROGRAM SUBPROGRAMAS.

      * Subprograma: calcula un recargo del 10% sobre el importe y
      * despues pone el importe en cero, para mostrar quien ve el
      * cambio.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. RECARGO.

       DATA DIVISION.
       LINKAGE SECTION.
       01 LK-IMPORTE            PIC 9(5)V99.
       01 LK-RECARGO            PIC 9(5)V99.

       PROCEDURE DIVISION USING LK-IMPORTE LK-RECARGO.
       0000-CALCULAR.
           COMPUTE LK-RECARGO ROUNDED = LK-IMPORTE * 0.10.
           MOVE 0 TO LK-IMPORTE.
           GOBACK.
       END PROGRAM RECARGO.
