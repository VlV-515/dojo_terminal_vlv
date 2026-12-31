# shellcheck shell=bash
TITULO="Conectar y encadenar comandos"

mision() {
  cat <<'FIN'
  1. conteo.txt  cuántos renglones de app.log tienen ERROR y también «pago».
                 Hazlo con tuberías: un grep, otro grep y un conteo
  2. Agrega el renglón «fin del día» al final de diario.txt, sin borrar nada
  3. Corre ./ruidoso.sh y separa lo que imprime: la salida normal en
     salida.txt y los errores en fallas.txt
  4. Corre ./ruidoso.sh otra vez, ahora con todo junto en todo.txt
  5. Crea encadenar.sh con nano. Debe tener un solo renglón que:
       - corra ./probar.sh
       - si sale bien, corra ./publicar.sh
       - si sale mal, escriba: no publicado
     Pruébalo con: bash encadenar.sh
FIN
}

preparar() {
  local i
  for i in {1..90}; do
    case $((i % 9)) in
      0) printf '%d ERROR pago rechazado\n' "$i" ;;
      3) printf '%d ERROR sin inventario\n' "$i" ;;
      6) printf '%d INFO pago aprobado\n' "$i" ;;
      *) printf '%d INFO visita\n' "$i" ;;
    esac
  done > app.log
  printf 'Lunes: empecé el dojo\nMartes: aprendí a buscar\n' > diario.txt
  printf '%s\n' '#!/bin/bash' 'echo "paso 1 listo"' 'echo "aviso: falta el archivo de ayer" >&2' \
    'echo "paso 2 listo"' 'echo "aviso: disco casi lleno" >&2' > ruidoso.sh
  # Con VARIANTE=2 las pruebas fallan: sirve para revisar el otro camino.
  printf '%s\n' '#!/bin/bash' 'echo "corriendo pruebas"' "exit $((VARIANTE - 1))" > probar.sh
  printf '%s\n' '#!/bin/bash' 'echo "publicado"' > publicar.sh
  chmod +x ruidoso.sh probar.sh publicar.sh
}

pistas() {
  case "$1" in
    1) printf '%s\n' "La tubería | le pasa la salida de un comando al siguiente." \
      "Primero filtra ERROR, después filtra pago sobre ese resultado y al final cuenta con wc -l" \
      "grep ERROR app.log | grep pago | …" ;;
    2) printf '%s\n' "> reemplaza todo el archivo. Hay una versión que agrega al final." \
      'echo "texto" >> archivo. Si ya lo borraste: dojo reiniciar' ;;
    3) printf '%s\n' "Cada programa tiene dos salidas: la 1 (normal) y la 2 (errores)." \
      "> es lo mismo que 1>. Para los errores se usa 2>" "./ruidoso.sh > salida.txt 2> …" ;;
    4) printf '%s\n' "Hay que mandar los errores al mismo lugar que la salida normal." \
      "2>&1 significa: la salida 2 va a donde vaya la 1." "Va después de > todo.txt, no antes." ;;
    5) printf '%s\n' "&& continúa solo si salió bien; || continúa solo si salió mal." \
      "La forma es: uno && dos || tres" ;;
  esac
}

revisar() {
  prueba 1 "conteo.txt cuenta los errores de pago" "Dos grep unidos con | y un wc -l" archivo_dice conteo.txt "$(grep ERROR "$ORIGINAL/app.log" | grep -c pago)"
  prueba 2 "diario.txt conserva todo y termina con «fin del día»" "Usa >> en vez de >" archivo_dice diario.txt "$(cat "$ORIGINAL/diario.txt" && echo 'fin del día')"
  prueba 3 "La salida y los errores quedaron separados" "Usa > para una y 2> para la otra, en el mismo comando." separados
  prueba 4 "todo.txt tiene la salida y los errores juntos" "Agrega 2>&1 después de > todo.txt" archivo_dice todo.txt "$("$ORIGINAL/ruidoso.sh" 2>&1)"
  prueba 5 "encadenar.sh publica solo si las pruebas pasan" "Combina && y ||" encadena
}

separados() {
  archivo_dice salida.txt "$("$ORIGINAL/ruidoso.sh" 2> /dev/null)" &&
    archivo_dice fallas.txt "$("$ORIGINAL/ruidoso.sh" 2>&1 > /dev/null)"
}

encadena() {
  laboratorio 1 && correr encadenar.sh || return 1
  case "$SALIDA" in *"no publicado"*) return 1 ;; *publicado*) ;; *) return 1 ;; esac
  laboratorio 2 && correr encadenar.sh || return 1
  case "$SALIDA" in *"no publicado"*) ;; *) return 1 ;; esac
  [ "$(printf '%s\n' "$SALIDA" | grep -cx publicado)" -eq 0 ]
}
