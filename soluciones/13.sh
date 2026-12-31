cd proyecto
git restore config.txt
git switch -c feature/saludo
echo .env >> .gitignore
echo "Hola, dojo" > saludo.txt
git add .gitignore saludo.txt
git commit -m "feat: agrega saludo"
git log --oneline > ../historial.txt
echo "node --test pruebas/" > ../prueba.txt
