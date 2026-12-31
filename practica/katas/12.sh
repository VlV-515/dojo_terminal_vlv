# shellcheck shell=bash
TITULO="Tus propios scripts"

mision() {
  cat <<'FIN'
Escribe respaldar.sh, un script de verdad. Se usa así:

    ./respaldar.sh proyecto copias

  1. Empieza con #!/bin/bash y set -euo pipefail, y se puede ejecutar
  2. Si no recibe dos argumentos, muestra un mensaje de uso en la salida de
     errores y termina con código 1
  3. Si la carpeta de origen no existe, avisa en la salida de errores y
     termina con código 2, sin crear nada
  4. Copia el origen dentro del destino, con -respaldo al final del nombre
     (copias/proyecto-respaldo). Crea el destino si hace falta. Debe
     funcionar con espacios en los nombres
  5. Al terminar imprime: Respaldo listo: N archivos

Y arregla un script ajeno:

  6. limpiar.sh recibe una carpeta y borra sus .tmp. Tiene un error grave:
     si la carpeta no existe, borra los .tmp de donde estés. Corrígelo para
     que en ese caso no borre nada y termine con error
FIN
}

preparar() {
  mkdir -p proyecto/src "mis fotos"
  printf 'a\n' > proyecto/a.txt
  printf 'b\n' > "proyecto/src/b c.txt"
  printf 'foto\n' > "mis fotos/playa.jpg"
  printf 'x\n' | tee trabajo.tmp "mis fotos/sobra.tmp" > /dev/null
  # shellcheck disable=SC2016
  printf '%s\n' '#!/bin/bash' '# Borra los .tmp de la carpeta que recibe.' 'cd $1' 'rm -f *.tmp' 'echo "Limpieza lista"' > limpiar.sh
  chmod +x limpiar.sh
}

pistas() {
  case "$1" in
    1) printf '%s\n' "El primer renglón dice qué programa ejecuta el script." "Después de guardarlo: chmod +x respaldar.sh" ;;
    2) printf '%s\n' '$# es cuántos argumentos llegaron.' \
      'if [ $# -ne 2 ]; then …; exit 1; fi' "echo … >&2 escribe en la salida de errores." ;;
    3) printf '%s\n' "-d pregunta si existe una carpeta, y ! niega." 'if [ ! -d "$1" ]; then … exit 2; fi, antes de crear nada.' ;;
    4) printf '%s\n' "mkdir -p y cp -R, como en el módulo 02, pero con variables entre comillas." \
      'El nombre sin la ruta: $(basename "$1")' ;;
    5) printf '%s\n' "find con -type f lista los archivos y wc -l los cuenta." \
      "En macOS wc deja espacios antes del número; se quitan con tr -d ' '" ;;
    6) printf '%s\n' "¿Qué pasa con el segundo renglón de comandos si el primero falla?" \
      "O detienes el script cuando cd falla, o haces que rm dependa de cd." \
      'cd "$1" || exit 1. Las comillas también faltaban.' ;;
  esac
}

revisar() {
  prueba 1 "respaldar.sh tiene su encabezado y permiso" "#!/bin/bash, set -euo pipefail y chmod +x" encabezado
  prueba 2 "Sin argumentos explica cómo se usa" "Mensaje a >&2 y exit 1" sin_argumentos
  prueba 3 "Avisa si el origen no existe" "Mensaje a >&2 y exit 2, antes de mkdir" sin_origen
  prueba 4 "Copia la carpeta, incluso con espacios" 'Revisa las comillas en "$1" y "$2"' respalda
  prueba 5 "Dice cuántos archivos respaldó" "Respaldo listo: N archivos" cuenta
  prueba 6 "limpiar.sh ya no borra donde no debe" "Si cd falla, el script debe terminar." limpiar_seguro
}

encabezado() {
  [ -x respaldar.sh ] && head -n 1 respaldar.sh | grep -Eq '^#!(/bin/bash|/usr/bin/env bash)$' &&
    grep -Eq '^set -(euo|eou|ueo) pipefail' respaldar.sh
}
sin_argumentos() {
  laboratorio 1 || return 1
  correr respaldar.sh
  [ "$CODIGO" -eq 1 ] && [ -n "$ERRORES" ] && [ -z "$SALIDA" ] || return 1
  correr respaldar.sh proyecto
  [ "$CODIGO" -eq 1 ] && [ -n "$ERRORES" ]
}
sin_origen() {
  laboratorio 1 || return 1
  correr respaldar.sh no-existe copias
  [ "$CODIGO" -eq 2 ] && [ -n "$ERRORES" ] && [ ! -e "$LAB/copias" ]
}
respalda() {
  laboratorio 1 || return 1
  correr respaldar.sh proyecto copias/hoy && [ "$CODIGO" -eq 0 ] || return 1
  diff -r "$LAB/proyecto" "$LAB/copias/hoy/proyecto-respaldo" || return 1
  correr respaldar.sh "mis fotos" "mis copias" && [ "$CODIGO" -eq 0 ] &&
    diff -r "$LAB/mis fotos" "$LAB/mis copias/mis fotos-respaldo"
}
cuenta() {
  laboratorio 1 || return 1
  correr respaldar.sh proyecto copias
  printf '%s\n' "$SALIDA" | limpio | grep -qx 'Respaldo listo: 2 archivos'
}
limpiar_seguro() {
  laboratorio 1 || return 1
  correr limpiar.sh no-existe
  [ "$CODIGO" -ne 0 ] && [ -f "$LAB/trabajo.tmp" ] || return 1
  correr limpiar.sh "mis fotos"
  [ "$CODIGO" -eq 0 ] && [ -f "$LAB/trabajo.tmp" ] && [ ! -e "$LAB/mis fotos/sobra.tmp" ] && [ -f "$LAB/mis fotos/playa.jpg" ]
}
