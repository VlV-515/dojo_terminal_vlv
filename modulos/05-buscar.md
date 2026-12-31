# 05 · Buscar con grep y find

> Cinturón amarillo · Kata 05

## Objetivos

- Buscar texto **dentro** de los archivos con `grep`.
- Buscar archivos **por nombre, tamaño o fecha** con `find`.

## 1. Dos preguntas distintas

| Pregunta | Herramienta |
|---|---|
| ¿En qué archivo dice «total»? | `grep` |
| ¿Dónde está el archivo `total.js`? | `find` |

`grep` es de los comandos que más usan las IA: es como exploran un proyecto antes de cambiarlo.

## 2. `grep`

```bash
grep "ERROR" app.log          # renglones que contienen ERROR
grep -rn "TODO" src           # en toda la carpeta, con número de renglón
```

| Opción | Qué hace |
|---|---|
| `-i` | Ignora mayúsculas y minúsculas |
| `-r` | Entra a las carpetas (*recursive*) |
| `-n` | Muestra el número de renglón |
| `-l` | Solo los nombres de archivo |
| `-c` | Cuenta renglones |
| `-v` | Invierte: los que **no** coinciden |
| `-E` | Permite patrones avanzados: `grep -E "error\|fallo"` |
| `-A 3` / `-B 3` / `-C 3` | Agrega 3 renglones después / antes / alrededor |

### Patrones mínimos

| Patrón | Significa |
|---|---|
| `^texto` | Al principio del renglón |
| `texto$` | Al final |
| `.` | Cualquier carácter |
| `[0-9]` | Un dígito |
| `a.*b` | `a`, lo que sea, y luego `b` |

En los patrones, `*` **no** es el comodín del módulo 04: significa «cero o más de lo anterior». Pon el patrón entre comillas simples para que el shell no lo toque. Si buscas texto exacto con símbolos, usa `grep -F "precio[0]"`.

> También verás `rg` (ripgrep), una versión más rápida que ya es recursiva: `rg "TODO" src`.

## 3. `find`

```text
find   .        -name "*.log"   -size +10M
       └ dónde   └ condiciones: deben cumplirse todas
```

| Condición | Encuentra |
|---|---|
| `-name "*.js"` | Por nombre (`-iname` ignora mayúsculas) |
| `-type f` / `-type d` | Solo archivos / solo carpetas |
| `-size +10M` | Más de 10 MB |
| `-mtime -7` | Modificados en los últimos 7 días |
| `-not -path "*/node_modules/*"` | Sin entrar en esa ruta |

El patrón va **entre comillas**. Sin ellas, el shell cambia `*.log` por los archivos de la carpeta actual y `find` busca otra cosa.

> **Cuidado:** `find` también puede actuar. `-delete` borra todo lo que encontró y `-exec` corre un comando con cada resultado. Un `find` que termina en `-delete` ya no es una búsqueda. Corre primero sin esa parte y mira la lista.

## Traduce este comando

`grep -rln "usuario" src --include="*.js"`

<details><summary>Respuesta</summary>

Busca «usuario» en los archivos `.js` de `src` y muestra solo qué archivos lo tienen. Con `-l`, la `-n` no agrega nada; verás esa combinación seguido.

</details>

`find . -type f -name "*.png" -size +2M -not -path "*/node_modules/*"`

<details><summary>Respuesta</summary>

Lista las imágenes PNG de más de 2 MB desde la carpeta actual, sin contar las de `node_modules`. Solo mira.

</details>

## Kata

```bash
dojo empezar 05
```

## Autoevaluación

1. ¿Qué buscas con `grep` y qué con `find`?
2. ¿Qué diferencia hay entre `grep -c` y `grep -l`?
3. ¿Por qué `"*.log"` lleva comillas en `find` pero no en `ls`?
4. ¿Qué parte de `find . -name "*.tmp" -delete` te haría detenerte?

**Listo cuando:** encuentras dónde se usa una palabra en un proyecto que no conoces.

Siguiente: [06 · Conectar comandos](06-conectar-comandos.md)
