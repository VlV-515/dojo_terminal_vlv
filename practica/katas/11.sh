# shellcheck shell=bash
TITULO="Automatizar: if, for, while y xargs"

mision() {
  cat <<'FIN'
Ojo: hay archivos con espacios en el nombre. Las comillas importan.

  ejercicio1.sh  imprime «Hay N notas», donde N es cuántos .txt hay en la
                 carpeta notas
  ejercicio2.sh  si existe config.json imprime «existe»; si no, «falta»
  ejercicio3.sh  copia cada .txt de notas a la carpeta salida (créala), con
                 la terminación .md en vez de .txt
  ejercicio4.sh  imprime tareas.txt con cada renglón numerado:
                     1. comprar pan
  ejercicio5.sh  borra todos los .tmp de cache, también los que están en
                 carpetas de adentro, y nada más
FIN
}

preparar() {
  mkdir -p notas cache/fotos/mini
  printf 'uno\n' > notas/uno.txt
  printf 'dos\n' > "notas/lista de compras.txt"
  printf 'no soy nota\n' > notas/leeme.md
  printf 'comprar pan\nllamar  al   taller\nestudiar shell\n' > tareas.txt
  printf 'x\n' | tee cache/a.tmp "cache/con espacio.tmp" "cache/fotos/mini/b c.tmp" cache/fotos/foto.png > cache/conservar.txt
  printf 'x\n' > espacio.tmp
  if [ "$VARIANTE" -eq 1 ]; then
    printf '{}\n' > config.json
  else
    printf 'tres\n' > notas/tres.txt
    printf 'una más\n' >> tareas.txt
  fi
}

pistas() {
  case "$1" in
    1) printf '%s\n' '$( ) corre un comando y pone su resultado ahí mismo.' \
      "¿Cómo contabas archivos? ls notas/*.txt | wc -l" \
      'Con echo "Hay $(…) notas". En macOS wc deja espacios al inicio; no pasa nada.' ;;
    2) printf '%s\n' "La forma es: if [ condición ]; then …; else …; fi" \
      "-f pregunta si existe un archivo. Los espacios junto a los corchetes son obligatorios." ;;
    3) printf '%s\n' 'for archivo in notas/*.txt; do …; done' \
      'basename "$archivo" .txt te da el nombre sin carpeta ni terminación.' \
      'cp "$archivo" "salida/$(basename "$archivo" .txt).md", siempre entre comillas.' ;;
    4) printf '%s\n' "while read lee un archivo renglón por renglón." \
      'while IFS= read -r tarea; do …; done < tareas.txt' \
      'Lleva un contador: n=1 antes del ciclo y n=$((n + 1)) adentro.' ;;
    5) printf '%s\n' "Primero encuéntralos con find, sin borrar. Revisa la lista." \
      "xargs convierte la lista en argumentos para rm, pero parte los nombres con espacios." \
      "find … -print0 | xargs -0 rm separa los nombres sin confundirse. También sirve find … -delete" ;;
  esac
}

revisar() {
  prueba 1 "ejercicio1.sh cuenta las notas" 'echo con $( ) adentro' imprime ejercicio1.sh r_notas
  prueba 2 "ejercicio2.sh sabe si existe config.json" "if con [ -f … ]" imprime ejercicio2.sh r_config
  prueba 3 "ejercicio3.sh copia las notas como .md" 'for, y comillas en "$archivo"' copia_notas
  prueba 4 "ejercicio4.sh numera las tareas" "while IFS= read -r" numera
  prueba 5 "ejercicio5.sh borra solo los .tmp de cache" "find con -print0 y xargs -0, o find con -delete" limpia_cache
}

r_notas() { echo "Hay $(find notas -name '*.txt' | wc -l) notas"; }
r_config() { if [ -f config.json ]; then echo existe; else echo falta; fi; }
r_tareas() { awk '{ print NR ". " $0 }' tareas.txt; }
numera() { imprime ejercicio4.sh r_tareas; }
copia_notas() {
  local v nota
  for v in 1 2; do
    laboratorio "$v" && correr ejercicio3.sh || return 1
    for nota in "$LAB"/notas/*.txt; do
      cmp -s "$nota" "$LAB/salida/$(basename "$nota" .txt).md" || return 1
    done
    [ "$(ls "$LAB/salida" | wc -l)" -eq $((v + 1)) ] || return 1
  done
}
limpia_cache() {
  laboratorio 1 && correr ejercicio5.sh || return 1
  [ -z "$(find "$LAB/cache" -name '*.tmp')" ] && [ -f "$LAB/espacio.tmp" ] &&
    [ -f "$LAB/cache/conservar.txt" ] && [ -f "$LAB/cache/fotos/foto.png" ]
}
