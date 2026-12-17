# Prácticas de COBOL

Programas COBOL que escribí mientras aprendía el lenguaje, compilados y probados con **GnuCOBOL 3.2** en Linux (Fedora).
En paralelo trabajé sobre un mainframe IBM real con **IBM Z Xplore**, donde compilé y ejecuté COBOL en z/OS usando JCL.

🏅 Insignia: [IBM Z Xplore – Concepts](https://www.credly.com/badges/a29aea2e-804b-4857-a81d-ab3f6f59399b) (IBM, diciembre 2026)

## Programas propios

Ejercicios que resolví por mi cuenta, a partir de un enunciado.

| Programa | Qué hace | Conceptos |
|---|---|---|
| [`multiplos.cob`](programas/multiplos.cob) | Recorre del 1 al 20, muestra los múltiplos de 3, cuántos hay y su suma | `PERFORM VARYING`, `DIVIDE ... REMAINDER`, niveles 88, acumuladores |
| [`plazofijo.cob`](programas/plazofijo.cob) | Simula un plazo fijo con interés compuesto mensual durante 6 meses | `COMPUTE ... ROUNDED`, PIC de edición, control de totales |
| [`csv.cob`](programas/csv.cob) | Separa un registro con formato CSV, formatea un CUIT y arma el nombre completo | `UNSTRING`, `STRING`, `INSPECT`, referencia por posición |
| [`clientes.cob`](programas/clientes.cob) | Recorre una cartera de clientes: saldo total, cuentas en rojo, mayor saldo y búsqueda por código | Tablas con `OCCURS`, `SEARCH`, saldos con signo, constantes (nivel 78) |
| [`reporte.cob`](programas/reporte.cob) | Batch completo: lee un archivo de clientes, valida cada registro, calcula el total de la cartera y escribe un reporte con totales de control | Archivos (`SELECT`, `FD`), `FILE STATUS`, `IS NUMERIC`, `WRITE ... FROM`, líneas de reporte con `FILLER`, cuadre de totales |
| [`ventas.cob`](programas/ventas.cob) | Corte de control: lee las ventas ordenadas por sucursal, muestra subtotal y cantidad de cada una y el total general; si el archivo viene desordenado, cancela | Corte de control, control de secuencia, `RETURN-CODE`, `FILE STATUS` con nivel 88 |

### Ejemplo de salida: `clientes.cob`

```
C01 Perez               1,500.00
C02 Gomez                -320.50
C03 Lopez               8,200.75
C04 Diaz                  -45.00
C05 Ruiz                2,300.00
Saldo total:     11,635.25
Cuentas en rojo: 02
Mayor saldo:   Lopez
Cliente C04: Diaz
C09: no encontrado
```

### Ejemplo de salida: `plazofijo.cob`

```
Mes 1 interes     $2,500.00 - capital     $102,500.00
Mes 2 interes     $2,562.50 - capital     $105,062.50
Mes 3 interes     $2,626.56 - capital     $107,689.06
Mes 4 interes     $2,692.23 - capital     $110,381.29
Mes 5 interes     $2,759.53 - capital     $113,140.82
Mes 6 interes     $2,828.52 - capital     $115,969.34
Interes total ganado:    $15,969.34
```

El total de intereses coincide al centavo con el capital final menos el inicial. Una primera versión no cuadraba por un campo sin decimales que truncaba los centavos en cada vuelta; encontrarlo y corregirlo fue parte del ejercicio.

### Ejemplo de salida: `reporte.cob` (batch con validación)

El archivo de entrada [`clientes_prueba.dat`](programas/clientes_prueba.dat) trae **tres registros inválidos a propósito**: un ID con letras, un saldo con letras y una línea vacía. El programa los detecta con `IS NUMERIC` y los descarta en lugar de procesarlos. Sin esa validación, el saldo con letras se sumaría como basura al total; en un mainframe, el job terminaría con un ABEND S0C7.

Salida en la terminal:

```
Rechazado (registro 00004): [XXXX4Diaz           0000004500-]
Rechazado (registro 00006): [00006Sosa           00000ABC00+]
Rechazado (registro 00007): [                               ]
Proceso terminado. Ver reporte.txt
```

Archivo `reporte.txt` generado:

```
ID    CLIENTE                  SALDO
00001 Perez                 1,500.00
00002 Gomez                  -320.50
00003 Lopez                 8,200.75
00005 Ruiz                  2,300.00
TOTAL CARTERA              11,680.25
Leidos:         7  Validos:       4  Rechazados:    3
```

Los totales de control cuadran: leídos = válidos + rechazados.

### Ejemplo de salida: `ventas.cob` (corte de control)

El programa lee `ventas.dat` desde la carpeta actual. Hay dos archivos de prueba, y cada uno se copia con ese nombre antes de ejecutar:

```bash
cd programas
cobc -x ventas.cob
```

**Caso 1: archivo ordenado** ([`ventas_ok.dat`](programas/ventas_ok.dat))

```bash
cp ventas_ok.dat ventas.dat
./ventas; echo "RC=$?"
```

```
SUCURSAL 001
   Perez        100.00
   Gomez        250.50
   SUBTOTAL 001:        350.50
   CANTIDAD VENTAS: 2
SUCURSAL 002
   Lopez         50.00
   Ruiz         125.25
   Diaz          30.00
   SUBTOTAL 002:        205.25
   CANTIDAD VENTAS: 3
SUCURSAL 003
   Sosa       1,000.00
   SUBTOTAL 003:      1,000.00
   CANTIDAD VENTAS: 1
TOTAL GENERAL:      1,555.75
Registros leidos: 00006
RC=0
```

**Caso 2: archivo desordenado** ([`ventas_desordenado.dat`](programas/ventas_desordenado.dat)). La última venta es de la sucursal 001, después de la 003:

```bash
cp ventas_desordenado.dat ventas.dat
./ventas; echo "RC=$?"
```

```
SUCURSAL 001
   Perez        100.00
   Gomez        250.50
   SUBTOTAL 001:        350.50
   CANTIDAD VENTAS: 2
SUCURSAL 002
   Lopez         50.00
   Ruiz         125.25
   Diaz          30.00
   SUBTOTAL 002:        205.25
   CANTIDAD VENTAS: 3
SUCURSAL 003
   Sosa       1,000.00
ERROR DE SECUENCIA: 001Vega      0001000
PROCESO CANCELADO: ARCHIVO DESORDENADO
Registros leidos: 00007
RC=8
```

El programa detecta el error de secuencia, no muestra un total general que sería engañoso y termina con `RETURN-CODE` 8. En un mainframe, el JCL puede usar ese código para no ejecutar los pasos siguientes.

**Caso 3: archivo inexistente**

```bash
rm -f ventas.dat
./ventas; echo "RC=$?"
```

```
Error al abrir VENTAS. FS=35
RC=12
```

El programa controla el `FILE STATUS` después del `OPEN`: 35 significa que el archivo no existe. Sin ese control seguiría de largo y quedaría en un bucle infinito, porque la lectura falla sin llegar nunca al fin de archivo.

## Sistema batch de ventas

En [`sistema-ventas/`](sistema-ventas/) hay un mini sistema batch de dos pasos, armado como se haría en un mainframe: un paso valida y ordena, otro hace el corte de control, y un script hace de JCL.

| Archivo | Qué hace |
|---|---|
| [`VENTAREG.cpy`](sistema-ventas/VENTAREG.cpy) | Copybook con el registro de ventas (20 bytes: sucursal, vendedor, importe). Lo usan los dos programas con `COPY`, así el registro se define en un solo lugar |
| [`ordenar.cob`](sistema-ventas/ordenar.cob) | **Paso 1.** Lee `ventas.dat`, descarta los registros con importe no numérico y ordena el resto por sucursal (ascendente) e importe (descendente) con `SORT ... INPUT PROCEDURE ... GIVING`. Escribe `ventas_ord.dat` |
| [`resumen.cob`](sistema-ventas/resumen.cob) | **Paso 2.** Corte de control por sucursal sobre `ventas_ord.dat`: subtotal, cantidad de ventas y comisiones de cada sucursal, y totales generales. Controla la secuencia |
| [`calccom.cob`](sistema-ventas/calccom.cob) | Subprograma que calcula la comisión de una venta: 5% si el importe es menor a 100, 8% si es 100 o más. Lo llama `resumen.cob` con `CALL` (importe `BY CONTENT`, comisión `BY REFERENCE`) y vuelve con `GOBACK` |
| [`job.sh`](sistema-ventas/job.sh) | Simula el JCL: compila, ejecuta los dos pasos en orden, muestra el RC de cada uno y cancela el job si un paso termina con RC mayor a 4 |
| [`ventas.dat`](sistema-ventas/ventas.dat) | Datos de prueba: 8 ventas desordenadas, una de ellas (Mora) con letras en el importe |

### Flujo

```
ventas.dat ──► PASO 1: ordenar ──► ventas_ord.dat ──► PASO 2: resumen (+ CALL CALCCOM) ──► reporte en pantalla
               valida y ordena                        corte de control y comisiones
```

Si el paso 1 termina con RC mayor a 4, el paso 2 no se ejecuta: es lo que en JCL se hace con `COND` o con `IF/THEN`.

### Convención de return codes

| RC | Significado | Dónde se usa |
|---|---|---|
| 0 | Terminó bien | Los dos pasos |
| 4 | Advertencia: terminó, pero hubo registros rechazados | `ordenar.cob` |
| 8 | Error: archivo desordenado, el resumen se cancela sin mostrar totales | `resumen.cob` |
| 12 | Error grave: no se pudo abrir un archivo o falló el `SORT` | Los dos pasos |

El job termina con el RC más alto de los pasos que se ejecutaron.

### Cómo correrlo

```bash
cd sistema-ventas
./job.sh; echo "RC del job=$?"
```

`job.sh` compila los programas (`cobc -x`), así que hace falta GnuCOBOL instalado. Los ejecutables y `ventas_ord.dat` se generan en la misma carpeta.

### Salida real de `job.sh`

**Caso 1: con `ventas.dat`**

```
=== PASO 1: ORDENAR ===
Rechazado: 002Mora      00AB000
Leidos: 00008  Rechazados: 00001
--- RC paso 1 = 4
=== PASO 2: RESUMEN ===
SUCURSAL 001
   Gomez        250.50   com:    20.04
   Perez        100.00   com:     8.00
   Vega          10.00   com:     0.50
   SUBTOTAL 001:        360.50 (3 ventas)
   COMISIONES 001:        28.54
SUCURSAL 002
   Ruiz         125.25   com:    10.02
   Lopez         50.00   com:     2.50
   Diaz          30.00   com:     1.50
   SUBTOTAL 002:        205.25 (3 ventas)
   COMISIONES 002:        14.02
SUCURSAL 003
   Sosa       1,000.00   com:    80.00
   SUBTOTAL 003:      1,000.00 (1 ventas)
   COMISIONES 003:        80.00
TOTAL VENTAS:          1,565.75
TOTAL COMISIONES:        122.56
Registros leidos: 00007
--- RC paso 2 = 0
=== FIN DEL JOB: RC MAXIMO = 4 ===
RC del job=4
```

El paso 1 rechaza la venta de Mora y termina con RC 4; como es solo una advertencia, el paso 2 se ejecuta. Los totales cuadran: 8 leídos en el paso 1 = 7 procesados en el paso 2 + 1 rechazado. La venta de Vega, que en `ventas.dat` venía al final, aparece en la sucursal 001 porque el `SORT` la ordenó.

**Caso 2: sin `ventas.dat`**

```
=== PASO 1: ORDENAR ===
Error al abrir ENTRADA. FS=35
--- RC paso 1 = 12
=== JOB CANCELADO EN PASO 1 ===
RC del job=12
```

El paso 1 no encuentra el archivo (FS 35), termina con RC 12 y el job se cancela sin ejecutar el resumen.

## Lecciones

Programas de práctica de cada tema, en orden:

| Archivo | Tema |
|---|---|
| [`hola.cob`](lecciones/hola.cob) | Estructura de un programa, `PIC X` y `PIC 9`, coma implícita (`V`) |
| [`cliente.cob`](lecciones/cliente.cob) | Registros con niveles 01/05/10 |
| [`mover.cob`](lecciones/mover.cob) | Reglas de `MOVE`: alineación, relleno y truncamiento |
| [`cuenta.cob`](lecciones/cuenta.cob) | `IF`, `EVALUATE` y niveles 88 |
| [`bucles.cob`](lecciones/bucles.cob) | Párrafos y `PERFORM` (`TIMES`, `UNTIL`, `VARYING`) |
| [`tabla.cob`](lecciones/tabla.cob) | Tabla de multiplicar con `MULTIPLY` y `DIVIDE` |
| [`interes.cob`](lecciones/interes.cob) | `COMPUTE`, `ROUNDED`, números con signo y PIC de edición |
| [`texto.cob`](lecciones/texto.cob) | `STRING`, `UNSTRING`, `INSPECT` y `(inicio:largo)` |
| [`tablas.cob`](lecciones/tablas.cob) | `OCCURS`, `INDEXED BY` y `SEARCH` |
| [`cortes.cob`](lecciones/cortes.cob) | Cortes de control: subtotales, último corte, datos ordenados (`SORT` en JCL) y `RETURN-CODE` |
| [`ordenamiento.cob`](lecciones/ordenamiento.cob) | `SORT` en COBOL: `SD`, claves, `USING`/`GIVING`, `INPUT PROCEDURE` con `RELEASE` y `SORT-RETURN` |
| [`subprogramas.cob`](lecciones/subprogramas.cob) | `COPY`, `CALL`, `LINKAGE SECTION`, `BY REFERENCE` y `BY CONTENT`, `GOBACK` y `STOP RUN` (se compila con `-I ../sistema-ventas`) |

## Cómo compilar y ejecutar

Con [GnuCOBOL](https://gnucobol.sourceforge.io/) instalado:

```bash
# Fedora
sudo dnf install gnucobol
# Debian / Ubuntu
sudo apt install gnucobol

cobc -x programas/clientes.cob -o clientes
./clientes
```

`reporte.cob` lee su archivo de entrada desde la carpeta actual, así que se ejecuta desde `programas/`:

```bash
cd programas
cobc -x reporte.cob && ./reporte
```

Los programas usan el formato fijo tradicional (columnas 8 a 72).
`clientes.cob` usa una constante de nivel 78, que es una extensión de GnuCOBOL; en IBM Enterprise COBOL se reemplazaría por un número fijo en el `OCCURS`.

## Mainframe (IBM Z Xplore)

Además de GnuCOBOL, completé los desafíos de **IBM Z Xplore Fundamentals** sobre un sistema z/OS real:

- **JCL y JES**: envío de jobs, lectura de logs (JESMSGLG, JESYSMSG), return codes y ABENDs
- **Compilación de COBOL con JCL** y vinculación de archivos (`ASSIGN TO` en COBOL ↔ sentencias `DD` en JCL)
- **Data sets** particionados y secuenciales, disposiciones (`DISP`) e IEBGENER
- **USS**, **REXX/TSO** y **Python con ZOAU**
- **VS Code + Zowe Explorer** y **Zowe CLI**
