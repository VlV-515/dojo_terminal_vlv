# shellcheck shell=bash
TITULO="Buscar con grep y find"

mision() {
  cat <<'FIN'
Esta es la carpeta de una tienda en línea. Guarda cada resultado con >

  1. errores.txt     los renglones de logs/app.log que dicen ERROR
  2. cuantos.txt     cuántos renglones de logs/app.log dicen «pago», sin
                     importar mayúsculas (Pago, PAGO…)
  3. pendientes.txt  qué archivos de src contienen TODO (solo los nombres)
  4. logs.txt        todos los archivos que terminan en .log, estén donde estén
  5. grandes.txt     los archivos que pesan más de 1 MB
  6. limpia.ini      config.ini sin sus comentarios (los renglones que
                     empiezan con #)
FIN
}

preparar() {
  local i
  mkdir -p logs/viejos src/pagos src/carrito fotos
  for i in {1..60}; do
    case $((i % 12)) in
      0) printf '10:%02d ERROR Pago rechazado, orden %d\n' "$i" "$i" ;;
      5) printf '10:%02d INFO PAGO aprobado, orden %d\n' "$i" "$i" ;;
      7) printf '10:%02d ERROR sin conexión a inventario\n' "$i" ;;
      9) printf '10:%02d INFO pago pendiente, orden %d\n' "$i" "$i" ;;
      *) printf '10:%02d INFO visita a la página %d\n' "$i" "$i" ;;
    esac
  done > logs/app.log
  printf 'nada\n' > logs/viejos/2025.log
  printf 'nada\n' > src/pagos/debug.log
  printf '// TODO: validar tarjeta\nfunction cobrar() {}\n' > src/pagos/cobrar.js
  printf 'function sumar() {}\n' > src/carrito/sumar.js
  printf '// TODO: quitar esto\n// TODO: y esto\n' > src/carrito/vaciar.js
  printf '# Base de datos\nhost=localhost\n# Puerto\npuerto=5432\ncolor=#ffcc00\n' > config.ini
  head -c 2500000 /dev/zero > fotos/portada.png
  head -c 1000 /dev/zero > fotos/icono.png
}

pistas() {
  case "$1" in
    1) printf '%s\n' "grep busca un texto dentro de un archivo y muestra los renglones que lo tienen." \
      'grep "texto" archivo > destino' ;;
    2) printf '%s\n' "grep tiene una opción para ignorar mayúsculas y otra para contar en vez de mostrar." \
      "Son -i (ignore) y -c (count). Se pueden juntar: -ic" ;;
    3) printf '%s\n' "grep puede entrar a todas las carpetas (recursivo) y mostrar solo nombres de archivo." \
      "Son -r y -l. Al final va la carpeta donde buscar." "grep -rl TODO src > pendientes.txt" ;;
    4) printf '%s\n' "grep busca dentro de los archivos; para buscar por nombre se usa find." \
      'find . -name "patrón". El punto es «desde aquí».' \
      'El patrón es "*.log", con comillas para que lo lea find y no la terminal.' ;;
    5) printf '%s\n' "find también filtra por tamaño, con -size." \
      "+1M significa más de un mega. Agrega -type f para que solo cuente archivos." ;;
    6) printf '%s\n' "grep tiene una opción que invierte la búsqueda: muestra lo que NO coincide." \
      "Es -v. Y ^ significa «al principio del renglón»." \
      "Con '#' a secas se perdería color=#ffcc00. Usa '^#'" ;;
  esac
}

revisar() {
  prueba 1 "errores.txt tiene los renglones con ERROR" "grep con el texto y el archivo" archivo_dice errores.txt "$(grep ERROR "$ORIGINAL/logs/app.log")"
  prueba 2 "cuantos.txt cuenta los pagos" "Combina las opciones de contar y de ignorar mayúsculas." archivo_dice cuantos.txt "$(grep -ic pago "$ORIGINAL/logs/app.log")"
  prueba 3 "pendientes.txt lista los archivos con TODO" "grep recursivo que muestre solo nombres" pendientes
  prueba 4 "logs.txt lista todos los .log" 'find con -name y el patrón entre comillas' rutas_iguales logs.txt "$(cd "$ORIGINAL" && find . -name '*.log')"
  prueba 5 "grandes.txt lista lo que pesa más de 1 MB" "find con -type f y -size" rutas_iguales grandes.txt ./fotos/portada.png
  prueba 6 "limpia.ini no tiene comentarios, pero conserva el color" "grep invertido, y solo si el # está al principio" archivo_dice limpia.ini "$(grep -v '^#' "$ORIGINAL/config.ini")"
}

pendientes() {
  rutas_iguales pendientes.txt "$(printf 'src/pagos/cobrar.js\nsrc/carrito/vaciar.js\n')" ||
    rutas_iguales pendientes.txt "$(printf 'pagos/cobrar.js\ncarrito/vaciar.js\n')"
}
