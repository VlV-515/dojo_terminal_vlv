# 07 · Permisos, programas y PATH

> Cinturón amarillo · Kata 07

## Objetivos

- Leer y cambiar permisos.
- Saber qué hace `sudo` y cuándo desconfiar.
- Entender `PATH` y el error `command not found`.

## 1. Leer permisos

```text
-rwxr-xr--  1 ana  staff  120 ene 5 10:00 saludo.sh
│└┬┘└┬┘└┬┘
│ │  │  └ los demás: leer
│ │  └ el grupo: leer y ejecutar
│ └ el dueño: leer, escribir y ejecutar
└ tipo: - archivo, d carpeta
```

| Letra | En un archivo | Valor |
|---|---|---|
| `r` | Leer | 4 |
| `w` | Escribir | 2 |
| `x` | Ejecutar (en una carpeta: entrar) | 1 |

El número de `chmod` es la suma por grupo: `rwx` = 7, `rw-` = 6, `r-x` = 5, `r--` = 4.

## 2. Cambiar permisos

| Comando | Para qué |
|---|---|
| `chmod +x script.sh` | Que se pueda ejecutar |
| `chmod 600 llave.txt` | Solo tú lees y escribes. Para llaves y secretos |
| `chmod 644 pagina.html` | Tú escribes, todos leen. Lo normal en archivos |
| `chmod 755 programa` | Tú escribes, todos ejecutan. Lo normal en programas |

> **Desconfía de `chmod 777`.** Deja que cualquiera modifique el archivo. Suele aparecer como solución rápida a un `Permission denied`, y casi nunca es la correcta.

## 3. `sudo`

`sudo comando` lo ejecuta como administrador, sin las protecciones normales. Te pide tu contraseña y no muestra nada mientras la escribes.

Antes de usarlo, pregunta: **¿por qué esto necesita ser administrador?** Instalar algo del sistema, quizá. Borrar un archivo de tu proyecto o correr `npm install`, no.

## 4. Dónde viven los programas

Cuando escribes `curl`, el shell busca un archivo con ese nombre en las carpetas de la variable `PATH`, de izquierda a derecha:

```bash
echo "$PATH"
which curl        # cuál va a usar
```

- **`command not found`** significa: no está en ninguna de esas carpetas. O no está instalado, o su carpeta no está en `PATH`.
- Para ejecutar algo de la carpeta actual escribes `./saludo.sh`. El `./` hace falta porque la carpeta actual no está en `PATH`, por seguridad.

Agregar una carpeta:

```bash
export PATH="$PWD/bin:$PATH"
```

Se lee: «PATH es esta carpeta, dos puntos, y lo que ya tenía». Olvidar `:$PATH` te deja sin comandos en esa ventana; se arregla abriendo otra. Para que sea permanente, el renglón va en `~/.zshrc` (zsh) o `~/.bashrc` (Bash), con la ruta completa en vez de `$PWD`.

Así funciona el comando `dojo` que preparaste en el módulo 00.

## 5. Instalar programas

En macOS lo usual es [Homebrew](https://brew.sh/es/):

| Comando | Qué hace |
|---|---|
| `brew install jq` | Instala |
| `brew list` | Muestra lo instalado |
| `brew upgrade jq` | Actualiza |
| `brew uninstall jq` | Quita |

En Ubuntu y Debian el equivalente es `sudo apt install jq`.

## Traduce este comando

`chmod +x scripts/*.sh && ./scripts/preparar.sh`

<details><summary>Respuesta</summary>

Da permiso de ejecución a todos los `.sh` de `scripts` y corre `preparar.sh`. La primera parte es inofensiva; la segunda ejecuta código, así que conviene leer antes `preparar.sh`.

</details>

`which python3 && python3 --version`

<details><summary>Respuesta</summary>

Dice dónde está `python3` y qué versión es. Solo mira.

</details>

## Kata

```bash
dojo empezar 07
```

## Autoevaluación

1. ¿Qué permisos da `chmod 750`?
2. ¿Por qué escribes `./script.sh` y no `script.sh`?
3. Instalaste un programa y dice `command not found`. ¿Qué revisas?
4. Un tutorial dice `sudo chmod -R 777 .` ¿Qué te preocupa?

**Listo cuando:** ante un `Permission denied` miras `ls -l` antes de pensar en `sudo`.

Siguiente: [08 · Procesos y red](08-procesos-y-red.md)
