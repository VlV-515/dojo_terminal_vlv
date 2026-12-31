cat > ejercicio1.sh <<'FIN'
cat > config.env <<EOF
APP=dojo
USUARIO=$NOMBRE
PRECIO=\$100
EOF
FIN
cat > ejercicio2.sh <<'FIN'
cat > plantilla.txt <<'EOF'
Hola $NOMBRE, hoy es $(date)
EOF
FIN
cat > ejercicio3.sh <<'FIN'
python3 - <<'EOF'
import json

datos = json.load(open("datos.json"))
print(sum(d["cantidad"] for d in datos))
EOF
FIN
cat > ejercicio4.sh <<'FIN'
wc -w <<< "$FRASE"
FIN
