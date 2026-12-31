cat > ejercicio1.sh <<'FIN'
tail -n +2 ventas.csv | cut -d, -f2 | sort -u
FIN
cat > ejercicio2.sh <<'FIN'
tail -n +2 ventas.csv | cut -d, -f3 | sort | uniq -c | sort -rn | head -n 1
FIN
cat > ejercicio3.sh <<'FIN'
awk -F, 'NR > 1 { suma += $4 } END { print suma }' ventas.csv
FIN
cat > ejercicio4.sh <<'FIN'
sed 's/Centro/Matriz/g' ventas.csv
FIN
cat > ejercicio5.sh <<'FIN'
sed -n '10,15p' ventas.csv
FIN
cat > ejercicio6.sh <<'FIN'
jq -r '.[] | select(.activo) | .nombre' usuarios.json
FIN
