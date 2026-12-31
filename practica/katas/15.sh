# shellcheck shell=bash
TITULO="Proyecto final: revisa a la IA"

mision() {
  cat <<'FIN'
Una IA te dejó un proyecto «terminado». Tiene fallas que solo aparecen en
la vida real. Lee pedido.txt y revisa sus scripts antes de confiar.

  1. juntar.sh debe reunir en errores.txt los ERROR de todos los archivos de
     logs. Solo quedan los del último. Además, correrlo dos veces no debe
     duplicarlos
  2. limpiar.sh debe borrar los .tmp de la carpeta que recibe. No funciona
     si un nombre tiene espacios
  3. publicar.sh publica aunque las pruebas fallen. Debe publicar solo si
     pasan, terminar con error si no, y seguir guardando pruebas.log
  4. Escribe informe.sh, que recibe una carpeta de logs e imprime:
         Archivos: 3
         Errores: 12
         Más fallas: pagos
     (el módulo es la cuarta palabra de cada renglón). Sin argumentos o si
     la carpeta no existe, avisa en la salida de errores y termina con 1
  5. Abre explicaciones.txt y explica con tus palabras cada comando, en al
     menos 8 palabras por respuesta. Aquí se revisa que esté completo; pide
     a tu sensei /revisar-reto o a otra persona que lea tus explicaciones
FIN
}

preparar() {
  local i modulos archivo
  mkdir -p logs "temporales viejos/adentro"
  if [ "$VARIANTE" -eq 1 ]; then modulos=(envios pagos pagos); else modulos=(carrito carrito envios); fi
  for archivo in lunes martes "miércoles tarde"; do
    for i in {1..12}; do
      if [ $((i % 3)) -eq 0 ]; then
        printf '2026-03-01 10:%02d ERROR %s falló el paso %d del %s\n' "$i" "${modulos[i / 3 % 3]}" "$i" "$archivo"
      else
        printf '2026-03-01 10:%02d INFO inventario sin novedad\n' "$i"
      fi
    done > "logs/$archivo.log"
  done
  if [ "$VARIANTE" -eq 2 ]; then
    printf '2026-03-01 11:00 ERROR carrito extra\n' > logs/jueves.log
  fi
  printf 'x\n' | tee "temporales viejos/a.tmp" "temporales viejos/adentro/b c.tmp" "temporales viejos/guardar.txt" > importante.txt
  cat > pedido.txt <<'FIN'
Lo que se le pidió a la IA:
- juntar.sh:   reunir los errores de todos los logs en errores.txt
- limpiar.sh:  borrar los .tmp de una carpeta. Uso: ./limpiar.sh carpeta
- publicar.sh: correr las pruebas, guardar su salida en pruebas.log y
               publicar solo si pasaron
FIN
  cat > juntar.sh <<'FIN'
#!/bin/bash
for archivo in logs/*.log; do
  grep ERROR "$archivo" > errores.txt
done
FIN
  cat > limpiar.sh <<'FIN'
#!/bin/bash
for archivo in $(find "$1" -name '*.tmp'); do
  rm -f $archivo
done
FIN
  cat > publicar.sh <<'FIN'
#!/bin/bash
./pruebas.sh 2>&1 | tee pruebas.log && ./subir.sh
FIN
  printf '%s\n' '#!/bin/bash' 'echo "corriendo pruebas"' "exit $((VARIANTE - 1))" > pruebas.sh
  printf '%s\n' '#!/bin/bash' 'echo publicado > publicado.txt' > subir.sh
  chmod +x ./*.sh
  cat > explicaciones.txt <<'FIN'
Escribe tu respuesta debajo de cada comando.

A) npm test 2>&1 | tail -n 20

B) git log --oneline -10 && git diff --stat

C) grep -rln "usuario" src | xargs sed -i '' 's/usuario/cliente/g'

D) lsof -ti :3000 | xargs kill

E) for f in *.png; do cp "$f" "respaldo/$f"; done
FIN
}

pistas() {
  case "$1" in
    1) printf '%s\n' "¿Qué le hace > a errores.txt en cada vuelta del ciclo?" \
      "Con >> se acumulan, pero la segunda corrida duplica. ¿Dónde vaciarías el archivo?" \
      "También puedes redirigir el ciclo completo: done > errores.txt. O sin ciclo: grep -h" ;;
    2) printf '%s\n' "for … in \$(…) parte la lista en cada espacio. Con nombres reales no sirve." \
      "find puede borrar por sí mismo, o pasar la lista separada con -print0 a xargs -0." ;;
    3) printf '%s\n' "En una tubería, el resultado que cuenta es el del último comando. ¿Quién es el último?" \
      "tee siempre sale bien. Hay una opción de set que hace fallar la tubería si falla cualquiera." \
      "set -o pipefail, y revisa que el script termine con error cuando no publica." ;;
    4) printf '%s\n' "Resuélvelo por partes: primero contar archivos, luego errores, luego el módulo." \
      "Junta los errores con cat \"\$1\"/*.log | grep ERROR. El módulo es el campo 4 para cut -d' ' o awk." \
      "Para el módulo: … | sort | uniq -c | sort -rn | head -n 1 | awk '{ print \$2 }'" ;;
    5) printf '%s\n' "Parte cada comando en piezas: programa, opciones y conectores." \
      "Usa /explicar con un comando parecido, no con estos. O man para cada opción." ;;
  esac
}

revisar() {
  prueba 1 "juntar.sh reúne los errores de todos los logs" "> dentro de un ciclo borra lo anterior." junta
  prueba 2 "limpiar.sh funciona con espacios y no borra de más" "Evita for con \$(find …)" limpia
  prueba 3 "publicar.sh publica solo si las pruebas pasan" "La tubería esconde la falla de pruebas.sh" publica
  prueba 4 "informe.sh da los tres datos y avisa si lo usas mal" "Pruébalo con: bash informe.sh logs" informa
  prueba 5 "explicaciones.txt está completo" "Al menos 8 palabras tuyas en cada respuesta." explica
}

r_errores() { cat logs/*.log | grep ERROR | LC_ALL=C sort; }
junta() {
  local v vez esperado
  for v in 1 2; do
    laboratorio "$v" || return 1
    esperado="$(cd "$LAB" && r_errores)"
    for vez in 1 2; do
      correr juntar.sh || return 1
      [ "$(LC_ALL=C sort "$LAB/errores.txt")" = "$esperado" ] || return 1
    done
  done
}
limpia() {
  laboratorio 1 && correr limpiar.sh "temporales viejos" || return 1
  [ -z "$(find "$LAB/temporales viejos" -name '*.tmp')" ] &&
    [ -f "$LAB/temporales viejos/guardar.txt" ] && [ -f "$LAB/importante.txt" ]
}
publica() {
  laboratorio 1 || return 1
  correr publicar.sh
  [ "$CODIGO" -eq 0 ] && [ -f "$LAB/publicado.txt" ] && grep -q pruebas "$LAB/pruebas.log" || return 1
  laboratorio 2 || return 1
  correr publicar.sh
  [ "$CODIGO" -ne 0 ] && [ ! -e "$LAB/publicado.txt" ] && grep -q pruebas "$LAB/pruebas.log"
}
r_informe() {
  echo "Archivos: $(find logs -name '*.log' | wc -l)"
  echo "Errores: $(r_errores | wc -l)"
  r_errores | awk '{ n[$4]++ } END { for (m in n) if (n[m] > n[x]) x = m; print "Más fallas: " x }'
}
informa() {
  local v
  for v in 1 2; do
    laboratorio "$v" || return 1
    correr informe.sh logs && [ "$CODIGO" -eq 0 ] || return 1
    [ "$(printf '%s\n' "$SALIDA" | limpio)" = "$(cd "$LAB" && r_informe | limpio)" ] || return 1
  done
  correr informe.sh
  [ "$CODIGO" -eq 1 ] && [ -n "$ERRORES" ] || return 1
  correr informe.sh no-existe
  [ "$CODIGO" -eq 1 ] && [ -n "$ERRORES" ]
}
explica() {
  local letra palabras
  for letra in A B C D E; do
    palabras="$(awk -v l="$letra" '/^[A-E]\) / { dentro = (substr($0, 1, 1) == l); next } dentro { n += NF } END { print n + 0 }' explicaciones.txt)"
    [ "$palabras" -ge 8 ] || return 1
  done
}
