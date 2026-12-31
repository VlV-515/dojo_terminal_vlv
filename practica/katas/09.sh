# shellcheck shell=bash
TITULO="Transformar texto y JSON"

mision() {
  cat <<'FIN'
Desde esta kata guardas comandos, no resultados. Crea con nano un archivo
ejercicio1.sh con el comando adentro y pruébalo con: bash ejercicio1.sh
Se revisa también con otros datos, así que no sirve escribir la respuesta.

  ejercicio1.sh  las sucursales de ventas.csv, sin repetir y en orden
                 alfabético (sin el encabezado)
  ejercicio2.sh  el producto que aparece en más renglones, con su conteo
                 (por ejemplo:  7 pan)
  ejercicio3.sh  la suma de la columna cantidad
  ejercicio4.sh  todo ventas.csv con «Centro» cambiado por «Matriz», sin
                 modificar el archivo
  ejercicio5.sh  solo los renglones 10 a 15 de ventas.csv
  ejercicio6.sh  los nombres de los usuarios activos de usuarios.json,
                 sin comillas (necesita jq)
FIN
}

preparar() {
  local i sucursales productos activo
  if [ "$VARIANTE" -eq 1 ]; then
    sucursales=(Norte Centro Sur) productos=(café pan café té café)
  else
    sucursales=(Sur Oriente Centro Bosque) productos=(té pan té pan té té leche)
  fi
  {
    echo 'fecha,sucursal,producto,cantidad'
    for i in {1..40}; do
      printf '2026-02-%02d,%s,%s,%d\n' $((i % 28 + 1)) "${sucursales[i % ${#sucursales[@]}]}" \
        "${productos[i % ${#productos[@]}]}" $((i * VARIANTE % 9 + 1))
    done
  } > ventas.csv
  {
    echo '['
    for i in 1 2 3 4; do
      activo=false
      [ $(((i + VARIANTE) % 2)) -eq 0 ] && activo=true
      printf '  { "nombre": "Persona %d", "activo": %s }' "$i" "$activo"
      [ "$i" -lt 4 ] && printf ','
      printf '\n'
    done
    echo ']'
  } > usuarios.json
}

pistas() {
  case "$1" in
    1) printf '%s\n' "Tres pasos: quitar el encabezado, quedarte con la columna 2 y quitar repetidos." \
      "tail -n +2 empieza en el renglón 2. cut -d, -f2 corta por comas y toma el campo 2." \
      "sort -u ordena y quita repetidos. Únelos con |" ;;
    2) printf '%s\n' "uniq -c cuenta renglones repetidos, pero solo si están juntos: antes hay que ordenar." \
      "La receta clásica: … | sort | uniq -c | sort -rn | head -n 1" \
      "El producto es el campo 3 y sobra el encabezado." ;;
    3) printf '%s\n' "awk puede sumar: guarda un total y lo imprime al final." \
      "Con -F, el separador es la coma, y \$4 es la cuarta columna." \
      "awk -F, 'NR > 1 { suma += \$4 } END { … }' ventas.csv" ;;
    4) printf '%s\n' "sed reemplaza texto y muestra el resultado; el archivo no cambia si no usas -i." \
      "sed 's/viejo/nuevo/g' archivo" ;;
    5) printf '%s\n' "sed -n con p imprime solo los renglones que le pides." "La forma es: sed -n 'inicio,finp' archivo" ;;
    6) printf '%s\n' "jq recorre una lista con .[] y se queda con algunos con select(…)." \
      "jq -r quita las comillas. El campo activo ya es verdadero o falso." \
      "jq -r '.[] | select(.activo) | …' usuarios.json" ;;
  esac
}

revisar() {
  prueba 1 "ejercicio1.sh lista las sucursales" "tail, cut y sort unidos con |" imprime ejercicio1.sh r_sucursales
  prueba 2 "ejercicio2.sh encuentra el producto más repetido" "sort, uniq -c y otra vez sort" imprime ejercicio2.sh r_producto
  prueba 3 "ejercicio3.sh suma las cantidades" "awk con -F," imprime ejercicio3.sh r_suma
  prueba 4 "ejercicio4.sh cambia Centro por Matriz sin tocar el archivo" "sed sin -i" sin_tocar_ventas
  prueba 5 "ejercicio5.sh muestra los renglones 10 a 15" "sed -n con p" imprime ejercicio5.sh r_renglones
  prueba 6 "ejercicio6.sh lista a los usuarios activos" "jq -r con select. ¿Tienes jq? Compruébalo con: jq --version" imprime ejercicio6.sh r_activos
}

r_sucursales() { awk -F, 'NR > 1 && !visto[$2]++ { print $2 }' ventas.csv | sort; }
r_producto() { awk -F, 'NR > 1 { n[$3]++ } END { for (p in n) if (n[p] > n[m]) m = p; print n[m], m }' ventas.csv; }
r_suma() { awk -F, 'NR > 1 { s += $4 } END { print s }' ventas.csv; }
r_matriz() { awk '{ gsub(/Centro/, "Matriz"); print }' ventas.csv; }
r_renglones() { awk 'NR >= 10 && NR <= 15' ventas.csv; }
r_activos() { awk -F'"' '/true/ { print $4 }' usuarios.json; }
sin_tocar_ventas() { imprime ejercicio4.sh r_matriz && grep -q Centro "$LAB/ventas.csv"; }
