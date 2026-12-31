# 06 · Conectar y encadenar comandos

> Cinturón amarillo · Kata 06

## Objetivos

- Pasar la salida de un comando a otro.
- Separar resultados y errores.
- Leer los comandos largos de una IA por partes.

## 1. Encadenar: `;`, `&&` y `||`

Cada comando termina con un **código de salida**: `0` si salió bien y otro número si falló. Puedes verlo con `echo $?` justo después.

| Símbolo | Cuándo corre lo siguiente |
|---|---|
| `a ; b` | Siempre |
| `a && b` | Solo si `a` salió bien |
| `a \|\| b` | Solo si `a` falló |

```bash
cd proyecto && rm -rf dist      # si cd falla, no borra nada
cd proyecto ; rm -rf dist       # si cd falla, borra el dist de donde estés
```

Esa diferencia es la razón de que las IA usen `&&` casi siempre.

> `a && b || c` se lee «si `a` sale bien haz `b`; si no, `c`». Pero ojo: `c` también corre si `b` falla. Para algo importante usa `if` (módulo 11).

## 2. Tuberías: `|`

La tubería conecta la salida de un comando con la entrada del siguiente:

```bash
grep ERROR app.log | grep pago | wc -l
```

1. `grep ERROR app.log` saca los errores.
2. `grep pago` deja solo los de pagos.
3. `wc -l` los cuenta.

Para entender una tubería larga, **corre la primera parte sola, luego agrega la segunda**, y así.

## 3. Redirigir: `>`, `>>` y `2>`

Cada programa tiene tres canales:

| Número | Nombre | Para qué |
|---|---|---|
| 0 | entrada (*stdin*) | Lo que recibe |
| 1 | salida (*stdout*) | Resultados |
| 2 | errores (*stderr*) | Avisos y errores |

| Escribes | Qué pasa |
|---|---|
| `cmd > a.txt` | Los resultados van al archivo. **Lo reemplaza** |
| `cmd >> a.txt` | Los resultados se agregan al final |
| `cmd 2> e.txt` | Los errores van al archivo |
| `cmd > a.txt 2>&1` | Todo va al mismo archivo |
| `cmd 2> /dev/null` | Los errores se tiran a la basura |
| `cmd < a.txt` | Lee el archivo como entrada |
| `cmd \| tee a.txt` | Lo guarda y también lo muestra |

### `2>&1`, sin misterio

Se lee «el canal 2 va a donde va el 1». El orden importa:

```bash
npm test > todo.txt 2>&1     # bien: los dos al archivo
npm test 2>&1 > todo.txt     # mal: los errores siguen en pantalla
```

Y `npm test 2>&1 | tail -n 20` es un clásico de las IA: junta todo y muestra solo el final. Sin `2>&1`, los errores no pasarían por la tubería.

> `/dev/null` es un agujero negro: todo lo que mandes ahí desaparece. `2>/dev/null` es normal en una búsqueda, pero en un comando que cambia cosas puede esconder el error que necesitabas ver.

## 4. Cómo leer un comando largo

```bash
cd ~/tienda && npm test 2>&1 | grep -A 5 "FAIL" | head -n 40
```

Córtalo en los conectores y tradúcelo pieza por pieza:

1. `cd ~/tienda` — entra al proyecto; `&&` — si pudo…
2. `npm test 2>&1` — corre las pruebas y junta errores y resultados
3. `| grep -A 5 "FAIL"` — deja las fallas y 5 renglones más de cada una
4. `| head -n 40` — muestra como máximo 40 renglones

No modifica tu código, aunque sí ejecuta las pruebas del proyecto.

## Traduce este comando

`git pull 2>&1 | tail -n 3 ; echo "código: $?"`

<details><summary>Respuesta</summary>

Trae cambios del servidor, muestra los últimos 3 renglones y luego un código. Trampa: ese `$?` es el de `tail`, no el de `git`. Podría decir 0 aunque `git pull` fallara. En el módulo 12 verás `pipefail`, que lo arregla.

</details>

## Kata

```bash
dojo empezar 06
```

## Autoevaluación

1. ¿Qué imprime `false && echo A || echo B`?
2. ¿Por qué `cd x && rm -rf y` es más seguro que con `;`?
3. ¿Qué diferencia hay entre `>` y `>>`?
4. ¿Qué ves en pantalla con `cmd > /dev/null 2>&1`?

**Listo cuando:** puedes partir un comando de cuatro tuberías y explicar cada pedazo.

Siguiente: [07 · Permisos y PATH](07-permisos-y-path.md)
