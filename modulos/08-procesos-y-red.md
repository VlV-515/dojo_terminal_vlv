# 08 · Procesos, puertos y curl

> Cinturón amarillo · Kata 08

## Objetivos

- Ver qué está corriendo y detenerlo.
- Resolver «el puerto ya está en uso».
- Hablar con un servidor desde la terminal.

## 1. Procesos

Un **proceso** es un programa corriendo. Cada uno tiene un número, el **PID**.

| Comando | Qué hace |
|---|---|
| `ps aux` | Lista todos los procesos |
| `ps aux \| grep node` | Busca uno |
| `pgrep -fl node` | Lo mismo, más directo |
| `top` | Los muestra en vivo. Se sale con `q` |
| `kill 1234` | Le pide al proceso 1234 que termine |
| `kill -9 1234` | Lo termina a la fuerza, sin dejarlo guardar |

Empieza siempre con `kill` a secas. `-9` es el último recurso. `pkill node` termina **todos** los que se llamen así, también los que no querías.

## 2. Segundo plano

```bash
python3 -m http.server 8000 &     # el & te devuelve la terminal
jobs                              # qué dejaste corriendo aquí
fg                                # lo trae al frente; Ctrl + C lo detiene
```

Las IA lo usan para prender un servidor y probarlo enseguida. A veces lo olvidan prendido, y entonces aparece la siguiente sección.

`sleep 2` espera dos segundos: sirve para darle tiempo de arrancar.

## 3. Puertos

Un servidor escucha en un **puerto**, un número de tu computadora: `localhost:3000`. Solo un proceso puede usar cada puerto. Si ves `EADDRINUSE` o `address already in use`:

```bash
lsof -i :3000        # quién lo usa: mira la columna PID
kill 1234            # ese PID
```

`lsof -ti :3000` da solo el número. Por eso existe la receta `lsof -ti :3000 | xargs kill`: apaga lo que use el puerto, **sea lo que sea**. Mira primero qué es.

`localhost` y `127.0.0.1` son tu propia computadora: nada sale a internet.

## 4. `curl`

Hace peticiones web y muestra la respuesta:

| Comando | Qué hace |
|---|---|
| `curl URL` | Pide la página y la muestra |
| `curl -i URL` | Incluye el código y los encabezados |
| `curl -s URL` | Sin barra de progreso |
| `curl -L URL` | Sigue redirecciones |
| `curl -o archivo URL` | Guarda en un archivo |
| `curl -s -o /dev/null -w '%{http_code}' URL` | Solo el código |
| `curl -X POST -d '{"a":1}' URL` | **Envía** datos |

| Código | Significa |
|---|---|
| 200 | Bien |
| 301, 302 | Está en otra dirección |
| 401, 403 | Sin permiso |
| 404 | No existe |
| 500 | Falló el servidor |

> **Fíjate en la dirección de los datos.** `curl URL` trae algo. Con `-d`, `-F`, `-T` o `--data`, tu computadora **manda** algo. Y `curl … | sh` descarga un programa y lo ejecuta sin que nadie lo lea: descárgalo con `-o`, léelo y después decide.

## Traduce este comando

`npm run dev & sleep 3 && curl -s -o /dev/null -w '%{http_code}' localhost:5173`

<details><summary>Respuesta</summary>

Prende el servidor de desarrollo en segundo plano, espera 3 segundos y pregunta a la página su código HTTP. Si sale 200, funciona. El servidor se queda prendido.

</details>

`ps aux | grep '[v]ite'`

<details><summary>Respuesta</summary>

Busca procesos de `vite`. Los corchetes son un truco: evitan que `grep` se encuentre a sí mismo en la lista.

</details>

## Kata

```bash
dojo empezar 08
```

## Autoevaluación

1. ¿Qué diferencia hay entre `kill` y `kill -9`?
2. Tu servidor dice que el puerto está ocupado. ¿Qué dos comandos usas?
3. ¿Qué te dice un 404? ¿Y un 500?
4. ¿Cómo sabes si un `curl` envía datos tuyos?

**Listo cuando:** liberas un puerto ocupado sin reiniciar la computadora. **¡Cinturón amarillo terminado!**

Siguiente: [09 · Transformar texto y JSON](09-transformar.md)
