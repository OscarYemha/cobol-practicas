      * TEXTO: practica de manejo de cadenas: STRING para unir,
      * UNSTRING para separar, INSPECT para contar y reemplazar, y
      * referencia por posicion (inicio:largo).
       IDENTIFICATION DIVISION.
       PROGRAM-ID. TEXTO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NOMBRE       PIC X(15)      VALUE "Oscar".
       01 WS-APELLIDO     PIC X(15)      VALUE "Yemha".
       01 WS-COMPLETO     PIC X(40)      VALUE SPACES.

       01 WS-FECHA-TXT    PIC X(10)      VALUE "09/12/2026".
       01 WS-DIA          PIC X(2).
       01 WS-MES          PIC X(2).
       01 WS-ANIO         PIC X(4).

       01 WS-CUIT         PIC X(13)      VALUE "20-12345678-9".
       01 WS-GUIONES      PIC 9(2)       VALUE 0.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.
           *> STRING: unir textos
           STRING   WS-APELLIDO DELIMITED BY SPACE
                    ", "        DELIMITED BY SIZE
                    WS-NOMBRE   DELIMITED BY SPACE
                 INTO WS-COMPLETO
           END-STRING.
           DISPLAY "1. [" WS-COMPLETO "]".

           *> UNSTRING: separar un texto
           UNSTRING WS-FECHA-TXT DELIMITED BY "/"
              INTO WS-DIA WS-MES WS-ANIO
           END-UNSTRING.
           DISPLAY "2. Dia=" WS-DIA " Mes=" WS-MES " Anio=" WS-ANIO.

           *> INSPECT: contar y reemplazar
           INSPECT WS-CUIT TALLYING WS-GUIONES FOR ALL "-".
           DISPLAY "3. Guiones: " WS-GUIONES.
           INSPECT WS-CUIT REPLACING ALL "-" BY SPACE.
           DISPLAY "4. [" WS-CUIT "]".

           *> Referencia por posicion: (inicio:largo)
           DISPLAY "5. Iniciales: " WS-NOMBRE(1:1) WS-APELLIDO(1:1).
           DISPLAY "6. DNI: " WS-CUIT(4:8).

           STOP RUN.
