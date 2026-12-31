# shellcheck shell=bash
TITULO="Leer archivos"

mision() {
  cat <<'FIN'
Lee archivos sin abrir ningún programa. Recuerda: comando > archivo guarda
en un archivo lo que saldría en pantalla.

  1. Guarda los primeros 5 renglones de bitacora.log en inicio.txt
  2. Guarda los últimos 3 renglones de bitacora.log en final.txt
  3. Guarda en total.txt cuántos renglones tiene bitacora.log
  4. Une receta-1.txt y receta-2.txt, en ese orden, en receta.txt
  5. Abre libro.txt con less, busca la palabra CLAVE y escribe en clave.txt
     la palabra que está justo después de los dos puntos
  6. Crea con nano un archivo saludo.txt que diga: hola dojo
FIN
}

preparar() {
  local i
  for i in {1..240}; do
    printf '2026-01-15 %02d:%02d evento número %d\n' $((i / 60 + 8)) $((i % 60)) "$i"
  done > bitacora.log
  printf 'Receta de café de olla\n1. Hervir agua con canela\n' > receta-1.txt
  printf '2. Agregar piloncillo\n3. Agregar café y colar\n' > receta-2.txt
  for i in {1..400}; do
    if [ "$i" -eq 287 ]; then
      printf 'Renglón %d: CLAVE: colibrí\n' "$i"
    else
      printf 'Renglón %d: aquí no hay nada que ver\n' "$i"
    fi
  done > libro.txt
}

pistas() {
  case "$1" in
    1) printf '%s\n' "head muestra el inicio de un archivo (10 renglones si no dices cuántos)." \
      "La opción -n dice cuántos: head -n 5" "head -n 5 archivo > destino" ;;
    2) printf '%s\n' "tail es lo contrario de head." "tail -n 3 y guarda con >" ;;
    3) printf '%s\n' "wc cuenta. Una de sus opciones cuenta solo renglones (lines)." \
      "wc -l bitacora.log y guarda el resultado con >" ;;
    4) printf '%s\n' "cat viene de concatenar: puede recibir varios archivos." \
      "cat primero segundo > union" ;;
    5) printf '%s\n' "Dentro de less, la tecla / sirve para buscar." \
      "less libro.txt, luego /CLAVE y Enter. Se sale con q." \
      "Guarda la palabra con echo y >. Es un ave; no olvides el acento." ;;
    6) printf '%s\n' "nano saludo.txt abre el editor; si el archivo no existe, lo crea." \
      "Escribe el texto. Ctrl+O guarda (confirma con Enter) y Ctrl+X sale." ;;
  esac
}

revisar() {
  cuidar 1 "Cambió bitacora.log. Recupérala con: dojo reiniciar" intacto bitacora.log
  prueba 1 "inicio.txt tiene los primeros 5 renglones" "head con la opción -n" archivo_dice inicio.txt "$(head -n 5 "$ORIGINAL/bitacora.log")"
  prueba 2 "final.txt tiene los últimos 3 renglones" "tail con la opción -n" archivo_dice final.txt "$(tail -n 3 "$ORIGINAL/bitacora.log")"
  prueba 3 "total.txt dice cuántos renglones hay" "wc con la opción que cuenta renglones" total_correcto
  prueba 4 "receta.txt une las dos partes en orden" "cat acepta varios archivos." archivo_dice receta.txt "$(cat "$ORIGINAL/receta-1.txt" "$ORIGINAL/receta-2.txt")"
  prueba 5 "clave.txt tiene la palabra secreta" "En less, busca con /CLAVE" archivo_dice clave.txt colibrí
  prueba 6 "saludo.txt dice hola dojo" "Créalo con nano: Ctrl+O guarda, Ctrl+X sale." archivo_dice saludo.txt "hola dojo"
}

# Vale tanto «240» como «240 bitacora.log», que es lo que imprime wc -l con un archivo.
total_correcto() {
  archivo_dice total.txt 240 || archivo_dice total.txt "240 bitacora.log"
}
