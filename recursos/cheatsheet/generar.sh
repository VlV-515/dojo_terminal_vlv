#!/bin/bash
# Crea recursos/cheatsheet-terminal.pdf a partir de cheatsheet.html.
# Necesita Google Chrome, Chromium o Brave. Otra ruta: NAVEGADOR=/ruta ./generar.sh
set -euo pipefail

aqui="$(cd "$(dirname "$0")" && pwd)"
navegador="${NAVEGADOR:-}"
for ruta in "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  "/Applications/Chromium.app/Contents/MacOS/Chromium" \
  "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
  "$(command -v google-chrome || true)" "$(command -v chromium || true)"; do
  if [ -z "$navegador" ] && [ -x "$ruta" ]; then navegador="$ruta"; fi
done
if [ -z "$navegador" ]; then
  echo "No encontré un navegador. Indica su ruta con NAVEGADOR=…" >&2
  exit 1
fi

# Perfil temporal: no usa ni toca tu sesión del navegador.
perfil="$(mktemp -d)"
trap 'rm -rf "$perfil"' EXIT
"$navegador" --headless --disable-gpu --no-first-run --user-data-dir="$perfil" \
  --no-pdf-header-footer --print-to-pdf="$aqui/../cheatsheet-terminal.pdf" \
  "file://$aqui/cheatsheet.html" 2> /dev/null
echo "Listo: recursos/cheatsheet-terminal.pdf"
