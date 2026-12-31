# shellcheck shell=bash
TITULO="Moverte entre carpetas"

mision() {
  cat <<'FIN'
Hay un mapa de carpetas para explorar. Muévete con cd y mira con ls.

  1. Entra a mapa/norte/cueva y, estando adentro, guarda dónde estás:
         pwd > aqui.txt
  2. Dentro de mapa/sur hay una carpeta oculta. Encuéntrala y crea dentro de
     ella un archivo vacío llamado encontrado.txt
  3. Entra a la carpeta «mapa/Mis Documentos» (ojo: tiene un espacio) y crea
     ahí un archivo vacío llamado estuve-aqui.txt
  4. Vuelve a mapa/norte/cueva. Desde ahí, sin moverte y usando .. para subir,
     crea el archivo mapa/este/señal.txt
FIN
}

preparar() {
  mkdir -p mapa/norte/cueva mapa/norte/bosque mapa/sur/.escondite mapa/sur/playa mapa/este "mapa/Mis Documentos"
  printf 'Aquí no hay nada. ¿Ya probaste con ls -a?\n' > mapa/sur/playa/nota.txt
}

pistas() {
  case "$1" in
    1) printf '%s\n' "cd acepta rutas con varias carpetas separadas por /." \
      "Desde tu carpeta de práctica: cd mapa/norte/cueva" \
      "Ya adentro, escribe: pwd > aqui.txt" ;;
    2) printf '%s\n' "Los nombres que empiezan con punto no se ven con ls a secas." \
      "Entra a mapa/sur y usa ls -a" \
      "Entra a la carpeta que empieza con punto, igual que a cualquier otra, y usa touch." ;;
    3) printf '%s\n' "Para la terminal, un espacio separa palabras: cree que son dos carpetas." \
      "Pon el nombre entre comillas, o escribe las primeras letras y presiona Tab." \
      'cd "mapa/Mis Documentos" desde tu carpeta de práctica.' ;;
    4) printf '%s\n' "Cada .. sube un nivel. Prueba con ls .. y ls ../.. hasta ver la carpeta este." \
      "De cueva a norte es .. y de norte a mapa es ../.." \
      "touch acepta una ruta completa: touch ../../este/..." ;;
  esac
}

revisar() {
  prueba 1 "Guardaste tu ubicación desde la cueva" "Entra a mapa/norte/cueva y escribe: pwd > aqui.txt" ubicacion_correcta
  prueba 2 "Encontraste la carpeta oculta" "Entra a mapa/sur y mira también lo oculto con ls -a" test -f mapa/sur/.escondite/encontrado.txt
  prueba 3 "Entraste a una carpeta con espacio" "Escribe el nombre entre comillas." test -f "mapa/Mis Documentos/estuve-aqui.txt"
  prueba 4 "Creaste la señal en el este" "Desde la cueva, sube con .. y baja a este." test -f mapa/este/señal.txt
}

ubicacion_correcta() {
  [ "$(cat mapa/norte/cueva/aqui.txt)" -ef mapa/norte/cueva ]
}
