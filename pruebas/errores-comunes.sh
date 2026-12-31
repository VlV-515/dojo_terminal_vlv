#!/bin/bash
# Comprueba que las respuestas equivocadas más comunes NO pasan, y que
# otras respuestas correctas, distintas a la de referencia, SÍ pasan.
# No toca el avance del alumno.
set -u

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)" || exit 1
TRABAJO="$(mktemp -d "${TMPDIR:-/tmp}/dojo-errores.XXXXXX")" || exit 1
trap 'rm -rf "$TRABAJO"' EXIT
export NO_COLOR=1 DOJO_SEGUNDOS=4
TOTAL=0
A_LA_VEZ=6

# caso ✗|✓ KATA EJERCICIO "nombre" <<'FIN' … comandos del alumno … FIN
# Cada caso usa su propia carpeta, así que corren varios al mismo tiempo.
caso() {
  TOTAL=$((TOTAL + 1))
  local base
  base="$TRABAJO/$(printf '%03d' "$TOTAL")"
  mkdir -p "$base"
  cat > "$base/alumno.sh"
  correr_caso "$base" "$@" > "$base/resultado.txt" 2>&1 &
  [ $((TOTAL % A_LA_VEZ)) -eq 0 ] && wait
}

correr_caso() {
  local base="$1" esperado="$2" k="$3" n="$4" nombre="$5" salida
  export DOJO_ZONA="$base/zona" DOJO_ESTADO="$base/estado"
  "$RAIZ/dojo" empezar "$k" > /dev/null
  (cd "$DOJO_ZONA/$k" && bash "$base/alumno.sh") > /dev/null 2>&1
  salida="$("$RAIZ/dojo" revisar "$k")"
  if printf '%s\n' "$salida" | grep -q "^  $esperado $n\. "; then
    printf 'bien  %s.%s %s %s\n' "$k" "$n" "$esperado" "$nombre"
  else
    printf 'FALLA %s.%s: se esperaba %s en «%s»\n%s\n' "$k" "$n" "$esperado" "$nombre" "$salida"
  fi
}

caso ✗ 02 1 "mover notas en vez de copiar" <<< 'mkdir respaldo; mv notas.txt respaldo/'
caso ✗ 02 4 "copiar la carpeta dos veces" <<< 'cp -R proyecto proyecto-copia; cp -R proyecto proyecto-copia'
caso ✓ 02 6 "borrar con rm -rf" <<< 'rm -rf viejo'
caso ✓ 03 3 "contar desde la entrada" <<< 'wc -l < bitacora.log > total.txt'
caso ✗ 04 4 "comillas dobles en el precio" <<< 'echo "Cuesta $100" > precio.txt'
caso ✓ 04 4 "signo protegido con diagonal" <<< 'echo "Cuesta \$100" > precio.txt'
caso ✗ 04 6 "usar * en vez de ?" <<< 'mkdir cortos; cp informe-*.txt cortos/'
caso ✗ 05 2 "contar sin -i" <<< 'grep -c pago logs/app.log > cuantos.txt'
caso ✓ 05 3 "buscar desde el punto" <<< 'grep -rl TODO ./src/ > pendientes.txt'
caso ✗ 05 6 "quitar cualquier renglón con #" <<< "grep -v '#' config.ini > limpia.ini"
caso ✗ 06 2 "reemplazar el diario" <<< 'echo "fin del día" > diario.txt'
caso ✗ 06 4 "2>&1 antes de >" <<< './ruidoso.sh 2>&1 > todo.txt'
caso ✓ 06 4 "con &>" <<< './ruidoso.sh &> todo.txt'
caso ✗ 06 5 "encadenar con ;" <<< "echo './probar.sh; ./publicar.sh || echo \"no publicado\"' > encadenar.sh"
caso ✗ 07 2 "permiso 644" <<< 'chmod 644 secreto.txt'
caso ✓ 07 2 "permisos con letras" <<< 'chmod go-rwx secreto.txt'
caso ✗ 09 1 "respuesta escrita a mano" <<< "echo 'printf \"Centro\\nNorte\\nSur\\n\"' > ejercicio1.sh"
caso ✗ 09 2 "uniq sin ordenar" <<< "echo 'tail -n +2 ventas.csv | cut -d, -f3 | uniq -c | sort -rn | head -n 1' > ejercicio2.sh"
caso ✗ 09 4 "sed -i modifica el archivo" <<< "echo \"sed -i.bak 's/Centro/Matriz/g' ventas.csv; cat ventas.csv\" > ejercicio4.sh"
caso ✗ 11 3 "for sin comillas" <<'FIN'
echo 'mkdir -p salida; for a in notas/*.txt; do cp $a salida/$(basename $a .txt).md; done' > ejercicio3.sh
FIN
caso ✗ 11 4 "for en vez de while read" <<'FIN'
echo 'n=1; for t in $(cat tareas.txt); do echo "$n. $t"; n=$((n+1)); done' > ejercicio4.sh
FIN
caso ✗ 11 5 "xargs sin -0" <<< "echo \"find cache -name '*.tmp' | xargs rm\" > ejercicio5.sh"
caso ✓ 11 5 "find -delete" <<< "echo \"find cache -name '*.tmp' -delete\" > ejercicio5.sh"
caso ✗ 11 4 "ciclo infinito" <<< "echo 'while true; do :; done' > ejercicio4.sh"
caso ✗ 12 6 "comillas sin detener el script" <<'FIN'
printf '#!/bin/bash\ncd "$1"\nrm -f *.tmp\n' > limpiar.sh
FIN
caso ✓ 12 6 "ruta completa en vez de cd" <<'FIN'
printf '#!/bin/bash\nset -e\n[ -d "$1" ] || exit 1\nrm -f "$1"/*.tmp\n' > limpiar.sh
FIN
caso ✗ 13 4 "git add -A sin ignorar .env" <<'FIN'
cd proyecto && git switch -c feature/saludo && echo hola > saludo.txt && touch .gitignore && git add -A && git commit -m "feat: saludo"
FIN
caso ✗ 15 1 "acumular sin vaciar" <<'FIN'
printf 'for a in logs/*.log; do grep ERROR "$a" >> errores.txt; done\n' > juntar.sh
FIN
caso ✗ 15 3 "falla escondida con exit 0" <<'FIN'
printf 'set -o pipefail\n./pruebas.sh 2>&1 | tee pruebas.log && ./subir.sh\nexit 0\n' > publicar.sh
FIN

wait
cat "$TRABAJO"/*/resultado.txt
BIEN="$(cat "$TRABAJO"/*/resultado.txt | grep -c '^bien')"
if [ "$BIEN" -eq "$TOTAL" ]; then
  printf '\nTodo como se esperaba: %s casos.\n' "$TOTAL"
else
  printf '\n%s de %s casos con fallas.\n' "$((TOTAL - BIEN))" "$TOTAL"
  exit 1
fi
