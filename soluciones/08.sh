python3 servidor.py &
sleep 2
curl -s localhost:8765 > respuesta.txt
curl -s -o /dev/null -w '%{http_code}' localhost:8765/nada > codigo.txt
lsof -ti :8765 > pid.txt
kill "$(cat pid.txt)"
sleep 1
