      * ORDENAMIENTO: practica de SORT dentro del programa. Primero
      * ordena unas ventas por sucursal con INPUT PROCEDURE (filtrando
      * las invalidas) y despues reordena el resultado por importe con
      * USING / GIVING. sistema-ventas/ordenar.cob usa lo mismo.
      *
      * SD: el SORT necesita un archivo de trabajo. Se declara con
      * SELECT como cualquier archivo, pero en la FILE SECTION va SD
      * en lugar de FD. Las claves del SORT son campos de ese registro.
      *
      * USING / GIVING: la forma mas simple. El SORT abre el archivo
      * de USING, lo lee entero, lo ordena y lo escribe en el de
      * GIVING. No hay que hacer OPEN, READ, WRITE ni CLOSE: los hace
      * el SORT. Los archivos de USING y GIVING no tienen que estar
      * abiertos cuando se ejecuta.
      *
      * INPUT PROCEDURE: en lugar de USING, un parrafo propio entrega
      * los registros al SORT con RELEASE (como un WRITE al archivo
      * de trabajo). Sirve para filtrar o transformar antes de
      * ordenar: aca se descartan los importes no numericos. Del otro
      * lado existe OUTPUT PROCEDURE, que recibe los registros ya
      * ordenados con RETURN (como un READ). Se pueden combinar:
      * INPUT PROCEDURE con GIVING, USING con OUTPUT PROCEDURE, etc.
      *
      * CLAVES: ON ASCENDING KEY / ON DESCENDING KEY, en orden de
      * importancia. Aca: sucursal ascendente y, dentro de cada
      * sucursal, importe descendente. Es lo mismo que en el JCL:
      *
      *   SORT FIELDS=(1,3,CH,A,14,5,ZD,D)
      *
      * SORT-RETURN: registro especial que queda en 0 si el SORT
      * anduvo bien. Si no es 0, conviene avisar y terminar con
      * RETURN-CODE 12, como cuando falla un OPEN.
      *
      * Los archivos .tmp que genera quedan en la carpeta actual; se
      * pueden borrar despues de ejecutar.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. ORDENAMIENTO.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT POR-SUC     ASSIGN TO "por_sucursal.tmp"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT POR-IMPORTE ASSIGN TO "por_importe.tmp"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS WS-FS.
           SELECT TRABAJO     ASSIGN TO "sortwk".

       DATA DIVISION.
       FILE SECTION.
       FD  POR-SUC.
       01  REG-POR-SUC          PIC X(18).
       FD  POR-IMPORTE.
       01  REG-POR-IMPORTE.
           05 IMP-SUC           PIC X(3).
           05 IMP-VENDEDOR      PIC X(10).
           05 IMP-IMPORTE       PIC 9(5).
       SD  TRABAJO.
       01  REG-TRABAJO.
           05 TRB-SUC           PIC X(3).
           05 TRB-VENDEDOR      PIC X(10).
           05 TRB-IMPORTE       PIC 9(5).

       WORKING-STORAGE SECTION.
      * Ventas desordenadas: sucursal (3), vendedor (10), importe (5).
      * La de Mora tiene letras en el importe y se descarta.
       01 WS-DATOS.
           05 FILLER   PIC X(18) VALUE "002Lopez     00050".
           05 FILLER   PIC X(18) VALUE "001Perez     00100".
           05 FILLER   PIC X(18) VALUE "003Sosa      01000".
           05 FILLER   PIC X(18) VALUE "002Mora      00A30".
           05 FILLER   PIC X(18) VALUE "001Gomez     00250".
           05 FILLER   PIC X(18) VALUE "002Ruiz      00125".
       01 WS-VENTAS REDEFINES WS-DATOS.
           05 WS-VENTA          OCCURS 6 TIMES.
              10 WS-SUC         PIC X(3).
              10 WS-VENDEDOR    PIC X(10).
              10 WS-IMPORTE     PIC 9(5).

       01 WS-I                  PIC 9(2)    VALUE 0.
       01 WS-FS                 PIC XX.
           88 FIN-ARCHIVO                   VALUE "10".

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
      * 1) INPUT PROCEDURE: el parrafo 1000 decide que entra al SORT.
           SORT TRABAJO
               ON ASCENDING KEY TRB-SUC
               ON DESCENDING KEY TRB-IMPORTE
               INPUT PROCEDURE 1000-CARGAR
               GIVING POR-SUC.
           IF SORT-RETURN NOT = 0
               DISPLAY "Error en el primer SORT"
               MOVE 12 TO RETURN-CODE
               STOP RUN
           END-IF.

      * 2) USING / GIVING: reordena el archivo anterior por importe,
      *    sin escribir ni una lectura a mano.
           SORT TRABAJO
               ON DESCENDING KEY TRB-IMPORTE
               USING POR-SUC
               GIVING POR-IMPORTE.
           IF SORT-RETURN NOT = 0
               DISPLAY "Error en el segundo SORT"
               MOVE 12 TO RETURN-CODE
               STOP RUN
           END-IF.

           DISPLAY "Ventas de mayor a menor importe:".
           OPEN INPUT POR-IMPORTE.
           PERFORM 2000-LEER.
           PERFORM UNTIL FIN-ARCHIVO
               DISPLAY "   " IMP-SUC " " IMP-VENDEDOR IMP-IMPORTE
               PERFORM 2000-LEER
           END-PERFORM.
           CLOSE POR-IMPORTE.
           STOP RUN.

       1000-CARGAR.
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 6
               IF WS-IMPORTE(WS-I) IS NUMERIC
                   RELEASE REG-TRABAJO FROM WS-VENTA(WS-I)
               ELSE
                   DISPLAY "Descartada: " WS-VENTA(WS-I)
               END-IF
           END-PERFORM.

       2000-LEER.
           READ POR-IMPORTE
               AT END CONTINUE
           END-READ.
