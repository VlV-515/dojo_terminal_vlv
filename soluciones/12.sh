cat > respaldar.sh <<'FIN'
#!/bin/bash
set -euo pipefail

if [ $# -ne 2 ]; then
  echo "Uso: $0 carpeta destino" >&2
  exit 1
fi

origen="$1"
destino="$2"

if [ ! -d "$origen" ]; then
  echo "No existe la carpeta: $origen" >&2
  exit 2
fi

copia="$destino/$(basename "$origen")-respaldo"
mkdir -p "$destino"
cp -R "$origen" "$copia"

total="$(find "$copia" -type f | wc -l | tr -d ' ')"
echo "Respaldo listo: $total archivos"
FIN
chmod +x respaldar.sh

cat > limpiar.sh <<'FIN'
#!/bin/bash
# Borra los .tmp de la carpeta que recibe.
cd "$1" || exit 1
rm -f *.tmp
echo "Limpieza lista"
FIN
