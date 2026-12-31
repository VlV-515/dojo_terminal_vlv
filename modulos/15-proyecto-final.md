# 15 · Proyecto final: revisa a la IA

> Cinturón negro · Kata 15

## La situación

Le pediste a una IA tres scripts. Los corriste una vez y parecían funcionar. Pero los nombres de archivo de la vida real tienen espacios, las pruebas a veces fallan y los scripts se corren más de una vez.

Tu trabajo es encontrar qué está mal, corregirlo, escribir una herramienta propia y demostrar que entiendes comandos reales.

```bash
dojo empezar 15
```

## Cómo atacarlo

1. **Lee antes de correr.** `cat pedido.txt` y después cada script.
2. **Reproduce la falla.** Un error que no puedes repetir no lo puedes corregir.
3. **Cambia una cosa a la vez** y vuelve a probar.
4. **Prueba lo incómodo:** sin argumentos, con una carpeta que no existe, con espacios, dos veces seguidas.

Para ver qué hace un script paso a paso: `bash -x juntar.sh`.

Si dejas la carpeta en un estado raro, `dojo reiniciar` la deja como nueva, pero **también borra tus respuestas**. Copia antes lo que quieras conservar.

## Qué repasa cada parte

| Parte | Módulos |
|---|---|
| 1. `juntar.sh` | 06 (`>` y `>>`), 11 (`for`) |
| 2. `limpiar.sh` | 04 (comillas), 11 (`find` y `xargs`) |
| 3. `publicar.sh` | 06 (`&&`, tuberías), 12 (`pipefail`) |
| 4. `informe.sh` | 09 (`sort`, `uniq`, `awk`), 12 (argumentos y errores) |
| 5. `explicaciones.txt` | Todos |

## Rúbrica

`dojo revisar` comprueba que funcione. Para obtener el cinturón, que alguien más (o tu sensei con `/revisar-reto`) lea tu trabajo:

| Criterio | Se nota en |
|---|---|
| **Correcto** | `dojo revisar` en verde |
| **Seguro** | Variables entre comillas; se detiene ante un error; no borra fuera de su carpeta |
| **Claro** | Nombres que se entienden, mensajes de uso útiles, sin trucos innecesarios |
| **Entendido** | Tus explicaciones dicen qué cambia cada comando y qué riesgo tiene |

## Extensiones

Para seguir practicando, en una carpeta tuya:

1. Que `informe.sh` acepte `--json` y entregue un JSON válido. Compruébalo con `jq`.
2. Un script que ordene tu carpeta de descargas por tipo de archivo. Primero que solo **muestre** lo que haría, y que lo haga de verdad con `--aplicar`.
3. Durante una semana, copia en una nota cada comando que te pida una IA y clasifícalo. ¿Cuántos eran solo de lectura?

## Autoevaluación final

Sin ver los módulos:

1. Explica `cd app && npm test 2>&1 | tail -n 20`, pieza por pieza.
2. ¿Qué es `python3 - <<'EOF'` y por qué lleva comillas?
3. ¿Por qué `./pruebas.sh | tee log && ./publicar.sh` es una trampa?
4. ¿Qué tres preguntas haces antes de aprobar un comando?
5. Dile a alguien que nunca usó la terminal por qué `rm` no es como tirar a la Papelera.

**Listo cuando:** la próxima vez que una IA te pida permiso, lo lees, lo entiendes y decides tú.

🥋 **Cinturón negro.** Vuelve a la [ruta](../README.md#ruta) o ayuda a mejorar el dojo.
