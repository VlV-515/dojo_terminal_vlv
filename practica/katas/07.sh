# shellcheck shell=bash
TITULO="Permisos y PATH"

mision() {
  cat <<'FIN'
Mira los permisos con: ls -l

  1. saludo.sh no se puede ejecutar. Dale permiso y córrelo con ./saludo.sh
  2. Protege secreto.txt: solo tú puedes leerlo y escribirlo, nadie más
  3. Un archivo aparece como -rw-r--r-- en ls -l. ¿Qué número es en chmod?
     Guarda los tres dígitos en numero.txt
  4. Guarda en donde-curl.txt la ruta donde está instalado el programa curl
  5. En la carpeta bin hay un programa llamado mi-herramienta. Agrega esa
     carpeta a tu PATH y córrelo escribiendo solo su nombre:
         mi-herramienta > resultado.txt
FIN
}

preparar() {
  printf '%s\n' '#!/bin/bash' 'echo "¡Hola desde tu primer script!"' > saludo.sh
  chmod 644 saludo.sh
  printf 'clave de mentira\n' > secreto.txt
  chmod 644 secreto.txt
  mkdir -p bin
  # shellcheck disable=SC2016
  printf '%s\n' '#!/bin/bash' \
    'if command -v mi-herramienta > /dev/null; then' \
    '  echo "encontrada en el PATH"' \
    'else' \
    '  echo "me corriste con mi ruta; falta agregar bin al PATH" >&2' \
    '  exit 1' \
    'fi' > bin/mi-herramienta
  chmod +x bin/mi-herramienta
}

pistas() {
  case "$1" in
    1) printf '%s\n' "chmod cambia permisos. La letra x es la de ejecutar." "chmod +x archivo" ;;
    2) printf '%s\n' "Son tres dígitos: tú, tu grupo y los demás. Leer vale 4 y escribir vale 2." \
      "Tú: leer y escribir (4+2). Los otros dos: nada (0)." "chmod 600" ;;
    3) printf '%s\n' "Quita el primer guion y parte el resto en grupos de tres: rw-  r--  r--" \
      "Suma cada grupo: r=4, w=2, x=1" ;;
    4) printf '%s\n' "which dice qué archivo se ejecuta cuando escribes el nombre de un programa." \
      "which curl > donde-curl.txt" ;;
    5) printf '%s\n' "PATH es la lista de carpetas donde la terminal busca programas, separadas por dos puntos." \
      "Se agrega una carpeta al principio y se conserva lo demás." \
      'Desde tu carpeta de práctica: export PATH="$PWD/bin:$PATH"' ;;
  esac
}

revisar() {
  prueba 1 "saludo.sh se puede ejecutar" "chmod con la letra de ejecutar" test -x saludo.sh
  prueba 2 "secreto.txt es solo tuyo" "Lectura y escritura para ti, nada para los demás." privado
  prueba 3 "numero.txt traduce -rw-r--r--" "r=4, w=2, x=1; se suma por grupos de tres." archivo_dice numero.txt 644
  prueba 4 "donde-curl.txt tiene la ruta de curl" "Pregúntale a which." ruta_de_curl
  prueba 5 "mi-herramienta corrió desde el PATH" "Agrega la carpeta bin a tu PATH con export." archivo_dice resultado.txt "encontrada en el PATH"
}

privado() { [ "$(permisos secreto.txt)" = 600 ]; }
ruta_de_curl() {
  local ruta
  ruta="$(limpio < donde-curl.txt)"
  [ -x "$ruta" ] && [ "$(basename "$ruta")" = curl ]
}
