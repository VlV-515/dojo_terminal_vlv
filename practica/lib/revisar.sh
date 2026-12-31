# shellcheck shell=bash
# Funciones comunes para revisar katas. El comando dojo carga este archivo.
#
# Una kata (practica/katas/NN.sh) define:
#   TITULO     nombre corto
#   mision     muestra las instrucciones
#   preparar   crea los archivos en la carpeta actual; con VARIANTE=2 usa otros datos
#   pistas N   una pista por línea, de la más general a la más concreta
#   revisar    llama a prueba y cuidar
#   limpiar    (opcional) apaga lo que la kata haya dejado corriendo

NEGRITA='' VERDE='' ROJO='' NORMAL=''
if [ -t 1 ] && [ -z "${NO_COLOR:-}" ]; then
  NEGRITA=$'\033[1m' VERDE=$'\033[32m' ROJO=$'\033[31m' NORMAL=$'\033[0m'
fi

SEGUNDOS_MAXIMOS="${DOJO_SEGUNDOS:-10}"
FALLOS=0
TEMPORAL=''
ORIGINAL=''

limpiar() { :; }

borrar_temporal() {
  [ -n "$TEMPORAL" ] && rm -rf "$TEMPORAL"
}

# Crea una copia intacta de la kata: ORIGINAL sirve para calcular lo esperado
# aunque el alumno haya cambiado sus archivos.
preparar_revision() {
  [ -n "$TEMPORAL" ] && return 0
  TEMPORAL="$(mktemp -d "${TMPDIR:-/tmp}/dojo.XXXXXX")" || exit 1
  trap borrar_temporal EXIT
  ORIGINAL="$TEMPORAL/original"
  preparar_en "$ORIGINAL"
}

entre_comillas() {
  case "$1" in
    *[!A-Za-z0-9_./-]*) printf "'%s'" "$(printf '%s' "$1" | sed "s/'/'\\\\''/g")" ;;
    *) printf '%s' "$1" ;;
  esac
}

# prueba N "qué debe cumplirse" "ayuda si falla" comando [argumentos]
prueba() {
  local numero="$1" descripcion="$2" consejo="$3"
  shift 3
  if "$@" > /dev/null 2>&1; then
    printf '  %s✓%s %s. %s\n' "$VERDE" "$NORMAL" "$numero" "$descripcion"
  else
    printf '  %s✗%s %s. %s\n      %s\n' "$ROJO" "$NORMAL" "$numero" "$descripcion" "$consejo"
    [ "$FALLOS" -eq 0 ] && printf '%s\n' "$numero" > "$TEMPORAL/primer_fallo"
    FALLOS=$((FALLOS + 1))
  fi
}

# Igual que prueba, pero solo habla si algo que no debías tocar se rompió.
cuidar() {
  local numero="$1" consejo="$2"
  shift 2
  if ! "$@" > /dev/null 2>&1; then
    printf '  %s!%s %s. %s\n' "$ROJO" "$NORMAL" "$numero" "$consejo"
    [ "$FALLOS" -eq 0 ] && printf '%s\n' "$numero" > "$TEMPORAL/primer_fallo"
    FALLOS=$((FALLOS + 1))
  fi
}

terminar_revision() {
  [ "$FALLOS" -eq 0 ]
}

# ---- Comparaciones -------------------------------------------------------

# Quita espacios de los extremos, junta los repetidos y borra renglones vacíos.
limpio() {
  sed -e 's/[[:space:]][[:space:]]*/ /g' -e 's/^ //' -e 's/ $//' -e '/^$/d'
}

# archivo_dice ARCHIVO TEXTO: mismo contenido, sin fijarse en espacios de más.
archivo_dice() {
  [ -f "$1" ] && [ "$(limpio < "$1")" = "$(printf '%s\n' "$2" | limpio)" ]
}

# Compara listas de rutas sin importar el orden ni el ./ del principio.
rutas_iguales() {
  [ -f "$1" ] && [ "$(ordenar_rutas < "$1")" = "$(printf '%s\n' "$2" | ordenar_rutas)" ]
}

ordenar_rutas() {
  limpio | sed -e 's|//*|/|g' -e 's|^\./||' | LC_ALL=C sort
}

intacto() {
  local archivo
  for archivo in "$@"; do
    cmp -s "$archivo" "$ORIGINAL/$archivo" || return 1
  done
}

# Permisos en octal: stat cambia entre macOS (BSD) y Linux (GNU).
permisos() {
  if stat -c '%a' "$1" > /dev/null 2>&1; then
    stat -c '%a' "$1"
  else
    stat -f '%Lp' "$1"
  fi
}

# ---- Correr los scripts del alumno ---------------------------------------

# laboratorio VARIANTE: carpeta temporal nueva con los datos de esa variante. Deja LAB.
laboratorio() {
  LAB="$(mktemp -d "$TEMPORAL/lab.XXXXXX")" || return 1
  (
    cd "$LAB" || exit 1
    VARIANTE="$1"
    cargar
    preparar
  )
}

# correr SCRIPT [argumentos]: lo copia a LAB y lo corre ahí, con límite de tiempo.
# Deja SALIDA, ERRORES y CODIGO.
correr() {
  local script="$1"
  shift
  [ -s "$script" ] || {
    SALIDA='' ERRORES='' CODIGO=127
    return 1
  }
  cp "$script" "$LAB/$script"
  (
    cd "$LAB" || exit 1
    perl -e 'alarm shift; exec @ARGV or exit 127' "$SEGUNDOS_MAXIMOS" bash "./$script" "$@"
  ) > "$TEMPORAL/salida" 2> "$TEMPORAL/errores" < /dev/null
  CODIGO=$?
  SALIDA="$(cat "$TEMPORAL/salida")"
  ERRORES="$(cat "$TEMPORAL/errores")"
}

# imprime SCRIPT FUNCION: la salida debe ser la que calcula FUNCION, con los
# datos originales y con otros distintos (así no vale escribir la respuesta a mano).
imprime() {
  local variante esperado
  for variante in 1 2; do
    laboratorio "$variante" || return 1
    esperado="$(cd "$LAB" && "$2")"
    correr "$1" || return 1
    [ "$CODIGO" -eq 0 ] || return 1
    [ "$(printf '%s\n' "$SALIDA" | limpio)" = "$(printf '%s\n' "$esperado" | limpio)" ] || return 1
  done
}
