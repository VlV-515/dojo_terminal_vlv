python3 servidor.py &
# Reintenta mientras el servidor termina de prender.
curl -s --retry 20 --retry-delay 1 --retry-connrefused localhost:8765 > respuesta.txt
curl -s -o /dev/null -w '%{http_code}' localhost:8765/nada > codigo.txt
lsof -ti :8765 > pid.txt
kill "$(cat pid.txt)"
sleep 1
