grep ERROR logs/app.log > errores.txt
grep -ic pago logs/app.log > cuantos.txt
grep -rl TODO src > pendientes.txt
find . -name "*.log" > logs.txt
find . -type f -size +1M > grandes.txt
grep -v '^#' config.ini > limpia.ini
