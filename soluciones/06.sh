grep ERROR app.log | grep pago | wc -l > conteo.txt
echo "fin del día" >> diario.txt
./ruidoso.sh > salida.txt 2> fallas.txt
./ruidoso.sh > todo.txt 2>&1
echo './probar.sh && ./publicar.sh || echo "no publicado"' > encadenar.sh
