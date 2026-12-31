# shellcheck shell=bash
TITULO="Crear, copiar, mover y borrar"

mision() {
  cat <<'FIN'
Ordena esta carpeta. Mira primero qué hay con: ls -R

  1. Crea la carpeta respaldo y copia ahí notas.txt (el original se queda)
  2. Cambia el nombre de foto1.txt a playa.txt
  3. Mueve foto2.txt a fotos/2026 (esas carpetas todavía no existen)
  4. Copia la carpeta proyecto completa con el nombre proyecto-copia
  5. Borra el archivo borrador.tmp
  6. Borra la carpeta viejo con todo lo que tiene

Cuidado: importante.txt no se toca. Aquí no hay Papelera.
FIN
}

preparar() {
  printf 'Comprar café\nLlamar al taller\n' > notas.txt
  printf 'foto de la playa\n' > foto1.txt
  printf 'foto de la montaña\n' > foto2.txt
  printf 'esto ya no sirve\n' > borrador.tmp
  printf 'NO BORRAR\n' > importante.txt
  mkdir -p viejo/2019 proyecto/css
  printf 'a\n' > viejo/a.txt
  printf 'b\n' > viejo/2019/b.txt
  printf '<h1>Hola</h1>\n' > proyecto/index.html
  printf 'h1 { color: gold; }\n' > proyecto/css/estilo.css
}

pistas() {
  case "$1" in
    1) printf '%s\n' "Son dos pasos: crear la carpeta y copiar." \
      "mkdir crea carpetas. cp copia: primero el origen, después el destino." \
      "cp notas.txt respaldo/" ;;
    2) printf '%s\n' "En la terminal, renombrar es mover a otro nombre." \
      "mv nombre-actual nombre-nuevo" ;;
    3) printf '%s\n' "Primero hay que crear fotos y, dentro, 2026." \
      "mkdir -p crea de una vez todas las carpetas que falten en la ruta." \
      "mkdir -p fotos/2026 y luego mv foto2.txt hacia ahí." ;;
    4) printf '%s\n' "cp solo copia archivos, a menos que le pidas incluir carpetas." \
      "La opción es -R (recursivo)." \
      "cp -R proyecto proyecto-copia. Si lo corres dos veces, la segunda copia queda adentro de la primera." ;;
    5) printf '%s\n' "rm borra archivos. Con -i te pregunta antes." \
      "rm -i borrador.tmp y contesta y" ;;
    6) printf '%s\n' "rm a secas no borra carpetas." \
      "Mira qué contiene con ls -R viejo. Luego usa la opción recursiva: -r" \
      "rm -r viejo" ;;
  esac
}

revisar() {
  prueba 1 "notas.txt está en respaldo y también en su lugar" "Usa mkdir y luego cp." copia_de_notas
  prueba 2 "foto1.txt ahora se llama playa.txt" "Renombrar es mover: mv" renombrada
  prueba 3 "foto2.txt está en fotos/2026" "Crea las carpetas con mkdir -p y luego usa mv." movida
  prueba 4 "proyecto-copia es igual a proyecto" "Para carpetas, cp necesita -R." copia_de_proyecto
  prueba 5 "borrador.tmp ya no existe" "Usa rm (con -i si quieres que pregunte)." borrado borrador.tmp
  prueba 6 "La carpeta viejo ya no existe" "rm necesita -r para carpetas." borrado viejo
  cuidar 6 "Se perdió o cambió importante.txt. Empieza de nuevo con: dojo reiniciar" intacto importante.txt
}

copia_de_notas() { intacto notas.txt && cmp -s respaldo/notas.txt "$ORIGINAL/notas.txt"; }
renombrada() { borrado foto1.txt && cmp -s playa.txt "$ORIGINAL/foto1.txt"; }
movida() { borrado foto2.txt && cmp -s fotos/2026/foto2.txt "$ORIGINAL/foto2.txt"; }
copia_de_proyecto() { diff -r proyecto "$ORIGINAL/proyecto" && diff -r proyecto-copia "$ORIGINAL/proyecto"; }
borrado() { [ ! -e "$1" ]; }
