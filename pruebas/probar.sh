#!/bin/bash
# Prueba el dojo completo sin tocar el avance del alumno.
#
#   ./pruebas/probar.sh          todas las katas
#   ./pruebas/probar.sh 02 05    solo esas
#
# Por cada kata comprueba que:
#   1. recién preparada queda en rojo, con todos sus ejercicios sin resolver;
#   2. con la solución de referencia queda en verde (en Bash y, si existe, en zsh);
#   3. reiniciar la devuelve al rojo;
#   4. cada ejercicio tiene pistas y ninguna revisión deja archivos temporales.
set -u

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)" || exit 1
# El espacio en la ruta es a propósito: el dojo debe funcionar aunque lo clones en «Mis Cosas».
TRABAJO="$(mktemp -d "${TMPDIR:-/tmp}/dojo pruebas.XXXXXX")" || exit 1
trap 'rm -rf "$TRABAJO"' EXIT
export NO_COLOR=1

probar_kata() {
  local k="$1" shell="$2" base="$TRABAJO/$1-$2" salida rojos total n
  export DOJO_ZONA="$base/zona" DOJO_ESTADO="$base/estado" TMPDIR="$base/tmp"
  mkdir -p "$TMPDIR"
  error() { printf 'FALLA %s (%s): %s\n%s\n' "$k" "$shell" "$1" "${salida:-}"; echo s | "$RAIZ/dojo" reiniciar "$k" > /dev/null 2>&1; exit 1; }

  salida="$("$RAIZ/dojo" empezar "$k" 2>&1)" || error "no se pudo preparar"
  salida="$("$RAIZ/dojo" revisar 2>&1)" && error "recién preparada ya está en verde"
  printf '%s\n' "$salida" | grep -q '✓' && error "un ejercicio está en verde sin resolverlo"
  printf '%s\n' "$salida" | grep -q '  ! ' && error "un cuidado falla sin haber tocado nada"
  total="$(printf '%s\n' "$salida" | grep -c '✗')"
  for ((n = 1; n <= total; n++)); do
    salida="$("$RAIZ/dojo" pista "$k" "$n" 2>&1)" || error "el ejercicio $n no tiene pistas"
  done
  salida="$("$RAIZ/dojo" pista "$k" $((n)) 2>&1)" && error "hay pistas de un ejercicio que no existe"

  # A un archivo, no a $( ): si la solución deja un programa prendido, $( ) esperaría por siempre.
  (cd "$DOJO_ZONA/$k" && perl -e 'alarm 60; exec @ARGV' "$shell" "$RAIZ/soluciones/$k.sh") > "$base/solucion.txt" 2>&1 < /dev/null ||
    { salida="$(cat "$base/solucion.txt")"; error "la solución terminó con error o tardó más de 60 segundos"; }
  salida="$("$RAIZ/dojo" revisar 2>&1)" || error "la solución no pasa"
  rojos="$(printf '%s\n' "$salida" | grep -c '✓')"
  [ "$rojos" -eq "$total" ] || error "se esperaban $total ejercicios en verde y hay $rojos"
  [ -f "$DOJO_ESTADO/hechas/$k" ] || error "no quedó marcada como hecha"

  salida="$(echo s | "$RAIZ/dojo" reiniciar 2>&1)" || error "no se pudo reiniciar"
  salida="$("$RAIZ/dojo" revisar 2>&1)" && error "después de reiniciar sigue en verde"
  salida="$(ls -A "$TMPDIR")"
  [ -z "$salida" ] || error "quedaron archivos temporales"
  printf 'bien  %s (%s): %s ejercicios\n' "$k" "$shell" "$total"
}

shells=(bash)
command -v zsh > /dev/null && shells+=(zsh)
katas=("$@")
if [ $# -eq 0 ]; then
  for archivo in "$RAIZ"/practica/katas/[0-9][0-9].sh; do katas+=("$(basename "$archivo" .sh)"); done
fi

# Cada kata corre aparte y al mismo tiempo. La 08 usa un puerto fijo, así que
# sus dos shells van una después de la otra.
procesos=()
for k in "${katas[@]}"; do
  (
    codigo=0
    for shell in "${shells[@]}"; do
      (probar_kata "$k" "$shell") || codigo=1
    done
    exit "$codigo"
  ) > "$TRABAJO/$k.txt" 2>&1 &
  procesos+=("$!")
done
fallas=0
for i in "${!procesos[@]}"; do
  wait "${procesos[$i]}" || fallas=$((fallas + 1))
  cat "$TRABAJO/${katas[$i]}.txt"
done

if [ "$fallas" -eq 0 ]; then
  printf '\nTodo en verde: %s katas.\n' "${#katas[@]}"
else
  printf '\n%s katas con fallas.\n' "$fallas"
  exit 1
fi
