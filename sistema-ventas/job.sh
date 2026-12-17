#!/bin/bash
# job.sh - Simula un job batch de 2 pasos, como un JCL:
#   PASO 1 (ORDENAR): valida y ordena ventas.dat -> ventas_ord.dat
#   PASO 2 (RESUMEN): corte de control con comisiones
# Si un paso termina con RC mayor a 4, el job se cancela
# (en JCL esto se hace con COND o con IF/THEN).
cd "$(dirname "$0")" || exit 16

cobc -x -o ordenar ordenar.cob || exit 16
cobc -x -o resumen resumen.cob calccom.cob || exit 16

echo "=== PASO 1: ORDENAR ==="
./ordenar
RC=$?
echo "--- RC paso 1 = $RC"
MAXRC=$RC
if [ "$RC" -gt 4 ]; then
    echo "=== JOB CANCELADO EN PASO 1 ==="
    exit "$RC"
fi

echo "=== PASO 2: RESUMEN ==="
./resumen
RC=$?
echo "--- RC paso 2 = $RC"
[ "$RC" -gt "$MAXRC" ] && MAXRC=$RC
echo "=== FIN DEL JOB: RC MAXIMO = $MAXRC ==="
exit "$MAXRC"
