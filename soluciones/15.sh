cat > juntar.sh <<'FIN'
#!/bin/bash
for archivo in logs/*.log; do
  grep ERROR "$archivo"
done > errores.txt
FIN

cat > limpiar.sh <<'FIN'
#!/bin/bash
find "$1" -type f -name '*.tmp' -delete
FIN

cat > publicar.sh <<'FIN'
#!/bin/bash
set -o pipefail
./pruebas.sh 2>&1 | tee pruebas.log && ./subir.sh
FIN

cat > informe.sh <<'FIN'
#!/bin/bash
set -euo pipefail

if [ $# -ne 1 ] || [ ! -d "$1" ]; then
  echo "Uso: $0 carpeta-de-logs" >&2
  exit 1
fi

echo "Archivos: $(find "$1" -name '*.log' | wc -l | tr -d ' ')"
echo "Errores: $(cat "$1"/*.log | grep -c ERROR)"
peor="$(cat "$1"/*.log | grep ERROR | cut -d' ' -f4 | sort | uniq -c | sort -rn | head -n 1 | awk '{ print $2 }')"
echo "Más fallas: $peor"
FIN

cat > explicaciones.txt <<'FIN'
A) npm test 2>&1 | tail -n 20
Corre las pruebas, junta los errores con la salida normal y muestra solo los últimos 20 renglones.

B) git log --oneline -10 && git diff --stat
Muestra los últimos 10 commits, uno por renglón, y si eso sale bien resume qué archivos cambiaron sin confirmar.

C) grep -rln "usuario" src | xargs sed -i '' 's/usuario/cliente/g'
Busca qué archivos de src dicen usuario y en cada uno lo cambia por cliente. Modifica los archivos.

D) lsof -ti :3000 | xargs kill
Averigua el número del proceso que usa el puerto 3000 y le pide que termine.

E) for f in *.png; do cp "$f" "respaldo/$f"; done
Copia una por una todas las imágenes png de esta carpeta a la carpeta respaldo, con el mismo nombre.
FIN
