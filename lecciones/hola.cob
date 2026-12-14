      * HOLA: primer programa. Estructura basica de las divisiones,
      * campos PIC X y PIC 9, y numeros con coma implicita (V).
       IDENTIFICATION DIVISION.
       PROGRAM-ID. HOLA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NOMBRE    PIC X(20) VALUE "Oscar".
       01 WS-EDAD      PIC 9(3)  VALUE 30.
      * A proposito, el valor tiene 6 digitos enteros y el campo solo
      * 5: COBOL trunca los digitos de la izquierda sin dar error, asi
      * que se guarda 23456.78 (el compilador solo emite un aviso).
       01 WS-PRECIO    PIC 9(5)V99  VALUE 123456.78.

       PROCEDURE DIVISION.
           DISPLAY "Hola, " WS-NOMBRE.
           DISPLAY "Edad: " WS-EDAD.
           DISPLAY "Precio: " WS-PRECIO.
           STOP RUN.
