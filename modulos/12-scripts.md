# 12 · Tus propios scripts

> Cinturón verde · Kata 12

## Objetivos

- Guardar comandos en un script que otros puedan usar.
- Recibir argumentos y avisar cuando algo sale mal.
- Evitar que un script siga después de un error.

## 1. La forma básica

```bash
#!/bin/bash
set -euo pipefail

nombre="${1:-mundo}"
echo "Hola, $nombre"
```

Guárdalo como `saludo.sh`, dale permiso con `chmod +x saludo.sh` y córrelo con `./saludo.sh Ana`.

`#!/bin/bash` se llama *shebang*: dice qué programa ejecuta el archivo. Aunque tu terminal sea zsh, este script corre en Bash.

> macOS incluye Bash 3.2, de 2007. Si un script usa algo más nuevo (como `declare -A`), instala uno reciente con `brew install bash` y empieza con `#!/usr/bin/env bash`.

## 2. `set -euo pipefail`

Un script normal **sigue aunque un comando falle**. Este renglón lo cambia:

| Parte | Qué hace |
|---|---|
| `-e` | Se detiene si un comando falla |
| `-u` | Se detiene si usas una variable que no existe |
| `-o pipefail` | Una tubería falla si falla cualquiera de sus partes |

Mira por qué importa:

```bash
#!/bin/bash
cd "$1"
rm -f *.tmp
```

Si la carpeta no existe, `cd` falla y el `rm` borra los `.tmp` **de donde estés**. Con `cd "$1" || exit 1`, o con `set -e`, el script se detiene a tiempo.

`set -e` no es magia: no actúa dentro de un `if`, ni en lo que va antes de `&&` o `||`. En lo importante, revisa tú.

## 3. Argumentos

| Variable | Qué es |
|---|---|
| `$0` | El nombre del script |
| `$1`, `$2` | Primer y segundo argumento |
| `$#` | Cuántos llegaron |
| `"$@"` | Todos, respetando espacios |
| `${1:-valor}` | El primero, o `valor` si no llegó |
| `${1:?mensaje}` | El primero, o termina con un error |

```bash
if [ $# -ne 1 ]; then
  echo "Uso: $0 carpeta" >&2
  exit 1
fi
```

- `>&2` manda el mensaje a la salida de errores, donde debe ir.
- `exit 1` avisa que falló. `exit 0`, o llegar al final, significa que salió bien. Eso es lo que revisan `&&` y `||`.

`${VAR:?}` es un buen seguro para borrar: `rm -rf "${CARPETA:?}/cache"` se niega a correr si `CARPETA` está vacía.

## 4. Funciones

```bash
avisar() {
  local mensaje="$1"
  echo "[$(date +%H:%M)] $mensaje"
}

avisar "empezando"
```

Dentro de una función, `$1` es **su** primer argumento. `local` evita que la variable se escape.

## 5. Limpiar al salir

```bash
temporal="$(mktemp -d)"
trap 'rm -rf "$temporal"' EXIT
```

`mktemp -d` crea una carpeta temporal única y `trap … EXIT` la borra al terminar, incluso si hubo un error.

## 6. Encontrar errores

| Comando | Qué hace |
|---|---|
| `bash -n script.sh` | Revisa la escritura sin ejecutar |
| `bash -x script.sh` | Muestra cada comando antes de correrlo |
| `shellcheck script.sh` | Encuentra errores comunes. Se instala con `brew install shellcheck` |

## Traduce este comando

`bash -n deploy.sh && ./deploy.sh staging 2>&1 | tee deploy.log`

<details><summary>Respuesta</summary>

Revisa que `deploy.sh` esté bien escrito y, si lo está, lo ejecuta con el argumento `staging`. Muestra la salida y también la guarda en `deploy.log`. Hace un despliegue: no es una revisión.

</details>

`rm -rf "${BUILD_DIR:?}"/*`

<details><summary>Respuesta</summary>

Borra lo que hay dentro de la carpeta `BUILD_DIR`. Si la variable está vacía, se detiene en vez de convertirse en `rm -rf /*`.

</details>

## Kata

```bash
dojo empezar 12
```

## Autoevaluación

1. ¿Qué protege cada parte de `set -euo pipefail`?
2. ¿Por qué `"$@"` lleva comillas?
3. ¿Para qué sirve terminar con `exit 1`?
4. ¿Qué hace `bash -n`?

**Listo cuando:** tu script falla con un mensaje claro cuando alguien lo usa mal. **¡Cinturón verde terminado!**

Siguiente: [13 · Git y las herramientas de la IA](13-herramientas-de-la-ia.md)
