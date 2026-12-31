# shellcheck shell=bash
TITULO="Procesos, puertos y curl"

mision() {
  cat <<'FIN'
Vas a prender un servidor web de juguete, hablar con él y apagarlo.

  1. Préndelo en segundo plano (nota el & del final) y pídele la página:
         python3 servidor.py &
         curl localhost:8765
     Guarda esa respuesta en respuesta.txt
  2. Pide una página que no existe, localhost:8765/nada, y guarda en
     codigo.txt solo el código HTTP que responde
  3. Averigua qué proceso usa el puerto 8765 y guarda su número (PID) en
     pid.txt
  4. Apaga el servidor con kill y ese número

Si el puerto 8765 está ocupado, usa otro:  python3 servidor.py 9000 &
FIN
}

preparar() {
  cat > servidor.py <<'FIN'
"""Servidor de juguete de la kata 08. Solo escucha en tu propia computadora."""
import http.server
import os
import socketserver
import sys

puerto = int(sys.argv[1]) if len(sys.argv) > 1 else 8765


class Pagina(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        existe = self.path == "/"
        self.send_response(200 if existe else 404)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.end_headers()
        texto = "Hola desde el servidor del dojo" if existe else "Aquí no hay nada"
        self.wfile.write((texto + "\n").encode())

    def log_message(self, *args):
        pass


# TCPServer y no HTTPServer: ese busca el nombre del equipo en la red y en
# algunas Mac tarda muchos segundos en arrancar.
socketserver.TCPServer.allow_reuse_address = True
try:
    servidor = socketserver.TCPServer(("127.0.0.1", puerto), Pagina)
except OSError:
    sys.exit(f"El puerto {puerto} está ocupado. Prueba con: python3 servidor.py 9000 &")

with open(".servidor.pid", "w") as archivo:
    archivo.write(str(os.getpid()))
print(f"Servidor listo en http://localhost:{puerto}", flush=True)
servidor.serve_forever()
FIN
}

servidor_vivo() {
  [ -f .servidor.pid ] && ps -p "$(cat .servidor.pid)" -o command= | grep -q 'servidor\.py'
}

limpiar() {
  if servidor_vivo; then kill "$(cat .servidor.pid)"; fi
}

pistas() {
  case "$1" in
    1) printf '%s\n' "El & deja el programa corriendo y te devuelve la terminal." \
      "Espera a que diga «Servidor listo». Luego usa curl con > para guardar." \
      "curl -s localhost:8765 > respuesta.txt" ;;
    2) printf '%s\n' "curl -i muestra el código en el primer renglón. Míralo primero." \
      "curl puede imprimir solo el código con -w '%{http_code}' y tirar lo demás con -o /dev/null" \
      "También vale verlo con -i y guardarlo con echo. Es el código famoso de «no encontrado»." ;;
    3) printf '%s\n' "lsof lista qué procesos usan archivos y puertos." \
      "lsof -i :8765 muestra una tabla; busca la columna PID." \
      "Con -t imprime solo el número: lsof -ti :8765 > pid.txt" ;;
    4) printf '%s\n' "kill recibe el PID." 'Puedes leerlo del archivo: kill "$(cat pid.txt)"' ;;
  esac
}

revisar() {
  prueba 1 "respuesta.txt tiene lo que dijo el servidor" "Prende el servidor y guarda la respuesta de curl." archivo_dice respuesta.txt "Hola desde el servidor del dojo"
  prueba 2 "codigo.txt tiene el código HTTP de una página que no existe" "Mira el primer renglón de: curl -i localhost:8765/nada" archivo_dice codigo.txt 404
  prueba 3 "pid.txt tiene el PID del servidor" "lsof dice quién usa un puerto." pid_correcto
  prueba 4 "El servidor está apagado" "Usa kill con el PID." apagado
}

pid_correcto() { [ -f .servidor.pid ] && archivo_dice pid.txt "$(cat .servidor.pid)"; }
apagado() { [ -f .servidor.pid ] && ! servidor_vivo; }
