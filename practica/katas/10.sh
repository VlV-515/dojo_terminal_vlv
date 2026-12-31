# shellcheck shell=bash
TITULO="Heredocs y Python incrustado"

mision() {
  cat <<'FIN'
Lo que tanto se ve en las herramientas de IA: <<EOF … EOF
Escribe cada ejercicio en su archivo y pruébalo con: bash ejercicio1.sh

  ejercicio1.sh  con cat y un heredoc, crea config.env con estos renglones:
                     APP=dojo
                     USUARIO=<el valor de la variable NOMBRE>
                     PRECIO=$100
                 Pruébalo con: NOMBRE=ana bash ejercicio1.sh
  ejercicio2.sh  con un heredoc que no cambie nada, crea plantilla.txt con
                 este renglón, tal cual:
                     Hola $NOMBRE, hoy es $(date)
  ejercicio3.sh  con python3 y un heredoc, lee datos.json e imprime la suma
                 de todas las «cantidad»
  ejercicio4.sh  con <<< (una sola línea), cuenta con wc -w las palabras de
                 la variable FRASE
                 Pruébalo con: FRASE="uno dos tres" bash ejercicio4.sh
FIN
}

preparar() {
  if [ "$VARIANTE" -eq 1 ]; then
    printf '[{"cantidad": 3}, {"cantidad": 4}, {"cantidad": 5}]\n' > datos.json
  else
    printf '[{"cantidad": 10}, {"cantidad": 25}]\n' > datos.json
  fi
}

pistas() {
  case "$1" in
    1) printf '%s\n' "La forma es: cat > config.env <<EOF, los renglones, y EOF solo en el último renglón." \
      "Sin comillas en EOF, \$NOMBRE se cambia por su valor. Pero \$100 también se intenta cambiar." \
      'Una diagonal invertida antes del signo lo protege: \$100' ;;
    2) printf '%s\n' "¿Qué cambia si escribes la marca entre comillas?" \
      "Con <<'EOF' la terminal no toca nada de lo que hay adentro. La marca de cierre va sin comillas." ;;
    3) printf '%s\n' "python3 - lee el programa de la entrada; el heredoc se lo manda." \
      "Empieza con: python3 - <<'EOF'  y adentro: import json" \
      "json.load(open('datos.json')) te da una lista; súmala con sum(d['cantidad'] for d in …)" ;;
    4) printf '%s\n' "<<< manda un texto corto como entrada, sin marca de cierre." 'comando <<< "$VARIABLE"' ;;
  esac
}

revisar() {
  prueba 1 "ejercicio1.sh crea config.env con el nombre y el precio" "Marca sin comillas, y protege el signo de \$100." config_correcta
  prueba 2 "ejercicio2.sh crea plantilla.txt sin cambiar nada" "Pon la marca entre comillas: <<'EOF'" plantilla_correcta
  prueba 3 "ejercicio3.sh suma con Python" "python3 - <<'EOF'" suma_con_python
  prueba 4 "ejercicio4.sh cuenta las palabras de FRASE" 'wc -w <<< "$FRASE"' cuenta_palabras
}

config_correcta() {
  local persona
  grep -q '<<' ejercicio1.sh || return 1
  for persona in ana "luis pérez"; do
    laboratorio 1 || return 1
    export NOMBRE="$persona"
    correr ejercicio1.sh || return 1
    archivo_dice "$LAB/config.env" "$(printf 'APP=dojo\nUSUARIO=%s\nPRECIO=$100' "$persona")" || return 1
  done
}
plantilla_correcta() {
  grep -q '<<' ejercicio2.sh || return 1
  laboratorio 1 || return 1
  export NOMBRE=ana
  correr ejercicio2.sh
  archivo_dice "$LAB/plantilla.txt" 'Hola $NOMBRE, hoy es $(date)'
}
suma_con_python() { grep -q 'python3.*<<' ejercicio3.sh && imprime ejercicio3.sh r_suma; }
r_suma() { tr -c '0-9\n' ' ' < datos.json | awk '{ for (i = 1; i <= NF; i++) s += $i } END { print s }'; }
cuenta_palabras() {
  local frase
  grep -q '<<<' ejercicio4.sh || return 1
  for frase in "uno dos tres" "el que no arriesga no gana"; do
    laboratorio 1 || return 1
    export FRASE="$frase"
    correr ejercicio4.sh || return 1
    [ "$(printf '%s' "$SALIDA" | limpio)" = "$(printf '%s' "$frase" | awk '{ print NF }')" ] || return 1
  done
}
