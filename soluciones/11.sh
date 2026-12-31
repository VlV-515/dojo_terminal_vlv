cat > ejercicio1.sh <<'FIN'
echo "Hay $(ls notas/*.txt | wc -l) notas"
FIN
cat > ejercicio2.sh <<'FIN'
if [ -f config.json ]; then
  echo "existe"
else
  echo "falta"
fi
FIN
cat > ejercicio3.sh <<'FIN'
mkdir -p salida
for archivo in notas/*.txt; do
  cp "$archivo" "salida/$(basename "$archivo" .txt).md"
done
FIN
cat > ejercicio4.sh <<'FIN'
n=1
while IFS= read -r tarea; do
  echo "$n. $tarea"
  n=$((n + 1))
done < tareas.txt
FIN
cat > ejercicio5.sh <<'FIN'
find cache -name '*.tmp' -print0 | xargs -0 rm
FIN
