# shellcheck shell=bash
TITULO="Primeros comandos"

mision() {
  cat <<'FIN'
Tu primera práctica. Entra a tu carpeta con el comando cd de abajo y haz esto:

  1. Crea un archivo vacío llamado listo.txt
         touch listo.txt
  2. Guarda la fecha de hoy en fecha.txt
         date > fecha.txt
  3. Abre el manual con:  man ls   (se sale con la tecla q)
     Busca qué letra ordena los archivos por tamaño y guárdala en opcion.txt.
     Si creyeras que es la Z, escribirías:
         echo Z > opcion.txt
FIN
}

preparar() { :; }

pistas() {
  case "$1" in
    1) printf '%s\n' "Copia el comando tal como está en la misión y presiona Enter." \
      "Si no pasa nada, ¡funcionó! touch no imprime nada. Compruébalo con: ls" ;;
    2) printf '%s\n' "date muestra la fecha; el signo > la manda a un archivo en vez de a la pantalla." \
      "Escribe: date > fecha.txt y luego mira el resultado con: cat fecha.txt" ;;
    3) printf '%s\n' "Dentro del manual escribe /size y presiona Enter para buscar. Con n pasas al siguiente resultado." \
      "Busca «Sort by size» (o «sort by file size»). Es una letra mayúscula." \
      "Es la inicial de size, en mayúscula. Guárdala con echo y >" ;;
  esac
}

revisar() {
  prueba 1 "Existe listo.txt" "Escribe: touch listo.txt" test -f listo.txt
  prueba 2 "fecha.txt tiene la fecha" "Usa date con > para guardar su salida." test -s fecha.txt
  prueba 3 "opcion.txt tiene la letra correcta" "Busca en man ls la opción que ordena por tamaño (size)." opcion_correcta
}

opcion_correcta() {
  [ "$(tr -d ' "-' < opcion.txt)" = S ]
}
