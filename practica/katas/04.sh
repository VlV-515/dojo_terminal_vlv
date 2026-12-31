# shellcheck shell=bash
TITULO="Comillas, comodines y variables"

mision() {
  cat <<'FIN'
  1. Renombra «mi archivo.txt» a mi-archivo.txt
  2. Crea la carpeta imagenes y mueve ahí todos los .jpg con un solo comando
  3. Guarda en casa.txt el valor de la variable HOME
  4. Guarda en precio.txt este texto tal cual:  Cuesta $100
  5. Crea de un jalón dia-1.txt, dia-2.txt, dia-3.txt, dia-4.txt y dia-5.txt
  6. Crea la carpeta cortos y copia ahí los informes de un solo dígito
     (informe-1.txt, informe-2.txt…), pero no los de dos (informe-10.txt…)
FIN
}

preparar() {
  local i
  printf 'texto\n' > "mi archivo.txt"
  for i in playa sol "dia de campo"; do printf 'imagen\n' > "$i.jpg"; done
  printf 'no soy imagen\n' > lista-jpg.txt
  for i in 1 2 3 10 11 12; do printf 'informe %s\n' "$i" > "informe-$i.txt"; done
}

pistas() {
  case "$1" in
    1) printf '%s\n' "El espacio separa argumentos. ¿Cómo le dices a la terminal que es un solo nombre?" \
      'Con comillas: "mi archivo.txt"' 'mv "mi archivo.txt" mi-archivo.txt' ;;
    2) printf '%s\n' "Un comodín reemplaza cualquier texto en un nombre." \
      "*.jpg significa: todo lo que termine en .jpg" "mkdir imagenes y luego mv *.jpg imagenes/" ;;
    3) printf '%s\n' "Una variable se lee poniendo \$ antes de su nombre." \
      'echo "$HOME" la muestra. Guárdala con >' ;;
    4) printf '%s\n' "Con comillas dobles, la terminal intenta leer \$1 como variable. Haz la prueba." \
      "Hay unas comillas que no cambian nada de lo que tienen dentro." \
      "Usa comillas simples: echo '...' > precio.txt" ;;
    5) printf '%s\n' "Las llaves generan listas: echo {1..5}" \
      "Se pueden pegar a otro texto: echo dia-{1..5}" "touch dia-{1..5}.txt" ;;
    6) printf '%s\n' "* vale por cualquier cantidad de caracteres. Hay otro comodín que vale por uno solo." \
      "El signo ? vale exactamente por un carácter. Compruébalo con ls informe-?.txt" \
      "cp informe-?.txt cortos/" ;;
  esac
}

revisar() {
  prueba 1 "mi archivo.txt ahora es mi-archivo.txt" "Las comillas hacen que el espacio sea parte del nombre." sin_espacio
  prueba 2 "Las imágenes están en su carpeta" "El comodín *.jpg las toma todas." imagenes_movidas
  cuidar 2 "lista-jpg.txt no era una imagen: devuélvela a su lugar" test -f lista-jpg.txt
  prueba 3 "casa.txt tiene el valor de HOME" 'Lee la variable con "$HOME"' archivo_dice casa.txt "$HOME"
  prueba 4 "precio.txt conserva el signo de pesos" "¿Qué comillas dejan el texto tal cual?" archivo_dice precio.txt 'Cuesta $100'
  prueba 5 "Existen los cinco días" "Prueba primero: echo dia-{1..5}.txt" cinco_dias
  prueba 6 "cortos tiene solo los informes de un dígito" "El comodín ? vale por un solo carácter." solo_cortos
}

sin_espacio() { [ ! -e "mi archivo.txt" ] && cmp -s mi-archivo.txt "$ORIGINAL/mi archivo.txt"; }
imagenes_movidas() {
  [ "$(ls imagenes)" = "$(cd "$ORIGINAL" && ls -- *.jpg)" ] && ! ls -- *.jpg
}
cinco_dias() {
  local i
  for i in 1 2 3 4 5; do [ -f "dia-$i.txt" ] || return 1; done
}
solo_cortos() {
  [ "$(ls cortos)" = "$(printf 'informe-%s.txt\n' 1 2 3)" ] && [ -f informe-1.txt ]
}
