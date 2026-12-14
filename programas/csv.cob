      * CSV: separa un registro delimitado por ";" en sus campos, arma
      * el nombre completo, formatea el CUIT como NN-NNNNNNNN-N y cuenta
      * cuantas letras "a" minusculas tiene la linea.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CSV.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-LINEA        PIC X(50)
           VALUE "Yemha;Oscar;20123456789;CABA".

       01 WS-NOMBRE       PIC X(15)   VALUE SPACES.
       01 WS-APELLIDO     PIC X(15)   VALUE SPACES.
       01 WS-COMPLETO     PIC X(40)   VALUE SPACES.

       01 WS-ZONA         PIC X(15)   VALUE SPACES.

       01 WS-CUIT         PIC X(11)   VALUE SPACES.
       01 WS-CUIT-FINAL   PIC X(13)   VALUE SPACES.

       01 WS-LETRAS-A     PIC 9(2)    VALUE 0.

       PROCEDURE DIVISION.
       0000-PRINCIPAL.

           UNSTRING WS-LINEA DELIMITED BY ";"
               INTO WS-APELLIDO WS-NOMBRE WS-CUIT WS-ZONA
           END-UNSTRING.

           STRING WS-NOMBRE     DELIMITED BY SPACE
                  " "           DELIMITED BY SIZE
                  WS-APELLIDO   DELIMITED BY SPACE
              INTO WS-COMPLETO
           END-STRING.

           INSPECT WS-LINEA TALLYING WS-LETRAS-A FOR ALL "a".

           STRING   WS-CUIT(1:2)   DELIMITED BY SPACE
                    "-"            DELIMITED BY SIZE
                    WS-CUIT(3:8)   DELIMITED BY SPACE
                    "-"            DELIMITED BY SIZE
                    WS-CUIT(11:1)  DELIMITED BY SPACE
              INTO WS-CUIT-FINAL
           END-STRING.

           DISPLAY "Apellido:   " WS-APELLIDO.
           DISPLAY "Nombre:     " WS-NOMBRE.
           DISPLAY "CUIT:       " WS-CUIT-FINAL.
           DISPLAY "Zona:       " WS-ZONA.
           DISPLAY "Nombre completo:  " WS-COMPLETO.
           DISPLAY "Letras 'a' en la linea: " WS-LETRAS-A.

           STOP RUN.
