# 03 · Leer archivos

> Cinturón blanco · Kata 03

## Objetivos

- Ver un archivo completo o solo una parte.
- Buscar dentro de un archivo largo.
- Guardar resultados con `>` y editar con `nano`.

## 1. Elegir cómo leer

| Comando | Cuándo usarlo |
|---|---|
| `cat archivo` | Es corto: lo muestra completo |
| `less archivo` | Es largo: lo recorres por páginas |
| `head -n 20 archivo` | Solo el principio |
| `tail -n 20 archivo` | Solo el final |
| `tail -f archivo` | Se queda mirando y muestra lo nuevo. Se sale con `Ctrl + C` |
| `wc -l archivo` | Cuántos renglones tiene |
| `open archivo` | Lo abre con su aplicación de macOS |

**Por qué las IA usan tanto `head` y `tail`:** un archivo puede tener miles de renglones y leerlo entero cuesta tiempo y espacio. `head -n 40` da una muestra; `tail -n 20` da el final, que es donde suelen estar los errores.

## 2. Moverte en `less`

| Tecla | Qué hace |
|---|---|
| Espacio / `b` | Avanza / retrocede una página |
| `/palabra` y Enter | Busca hacia adelante |
| `n` / `N` | Resultado siguiente / anterior |
| `g` / `G` | Principio / final |
| `q` | Salir |

Son las mismas teclas de `man`, porque `man` usa `less`.

## 3. Guardar en un archivo con `>`

Lo que un comando muestra en pantalla se puede mandar a un archivo:

```bash
head -n 5 bitacora.log > inicio.txt
cat parte-1.txt parte-2.txt > completo.txt
```

`cat` viene de *concatenar*: muestra uno o varios archivos, uno tras otro.

> **Cuidado:** `>` reemplaza el archivo completo. Y nunca uses el mismo archivo de los dos lados: `cat notas.txt > notas.txt` lo deja vacío, porque el shell lo vacía antes de leerlo.

## 4. Editar con `nano`

Para escribir archivos sin salir de la terminal:

```bash
nano saludo.txt
```

Escribe normalmente. Abajo aparecen los atajos; `^` significa `Ctrl`:

1. `Ctrl + O` guarda. Confirma el nombre con Enter.
2. `Ctrl + X` sale.

También puedes usar tu editor de siempre, por ejemplo `code saludo.txt` si tienes configurado VS Code.

> ¿Se abrió un editor raro del que no puedes salir? Quizá es `vim`. Presiona `Esc`, escribe `:q!` y Enter: sale sin guardar.

## Traduce este comando

`tail -n 50 -f servidor.log`

<details><summary>Respuesta</summary>

Muestra los últimos 50 renglones del registro y se queda esperando para mostrar los nuevos. Se detiene con `Ctrl + C`.

</details>

`wc -l src/app.js && head -n 40 src/app.js`

<details><summary>Respuesta</summary>

Dice cuántos renglones tiene el archivo y luego muestra los primeros 40. Es lo típico para conocer un archivo sin leerlo todo. Solo lee.

</details>

## Kata

```bash
dojo empezar 03
```

## Autoevaluación

1. ¿Cuándo prefieres `less` en vez de `cat`?
2. ¿Qué hace `tail -f` y cómo lo detienes?
3. ¿Qué queda en `a.txt` después de `echo 1 > a.txt` y `echo 2 > a.txt`?
4. ¿Por qué `cat a.txt > a.txt` pierde el contenido?

**Listo cuando:** puedes encontrar una palabra en un archivo de mil renglones sin abrir una aplicación.

Siguiente: [04 · Comillas, comodines y variables](04-comillas-comodines-variables.md)
