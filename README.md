# 🥋 Dojo Terminal VlV

**Aprende la terminal desde cero, hasta entender (y poder rechazar) los comandos que te pide una IA.**

[![Pruebas](https://github.com/VlV-515/dojo_terminal_vlv/actions/workflows/pruebas.yml/badge.svg)](https://github.com/VlV-515/dojo_terminal_vlv/actions/workflows/pruebas.yml)
[![Licencia MIT](https://img.shields.io/badge/licencia-MIT-yellow.svg)](LICENSE)
![Bash y zsh](https://img.shields.io/badge/shell-Bash%20%7C%20zsh-4eaa25)

Curso práctico, gratuito y en español. Empiezas con `cd` y `ls`; terminas leyendo cosas como esta sin asustarte:

```bash
cd ~/tienda && npm test 2>&1 | grep -A 5 "FAIL" | head -n 40
```

**Para quién:** quien nunca ha usado la terminal, y quien ya programa con herramientas de IA y aprueba permisos sin saber bien qué dicen.

**Cómo se aprende:** en tu terminal de verdad. Cada módulo trae teoría corta y una **kata**: una carpeta con archivos inventados, una misión y un comando que revisa tu trabajo.

```text
$ dojo empezar 02
02 · Crear, copiar, mover y borrar

  1. Crea la carpeta respaldo y copia ahí notas.txt (el original se queda)
  2. Cambia el nombre de foto1.txt a playa.txt
  …

$ dojo revisar
  ✓ 1. notas.txt está en respaldo y también en su lugar
  ✗ 2. foto1.txt ahora se llama playa.txt
      Renombrar es mover: mv
```

Si rompes algo, `dojo reiniciar` y como nuevo.

## Empezar

Necesitas macOS o Linux (en Windows, WSL2).

```bash
git clone https://github.com/VlV-515/dojo_terminal_vlv.git
cd dojo_terminal_vlv
export PATH="$PWD:$PATH"
dojo empezar 00
```

Después lee [`modulos/00-bienvenida.md`](modulos/00-bienvenida.md). El `export` te deja escribir `dojo` desde cualquier carpeta mientras esa ventana siga abierta.

- **`git` y `python3`:** en macOS vienen con las herramientas de Apple; si faltan, el primer `git` te ofrece instalarlas. Python se usa en las katas 08 y 10, y git en la 13.
- **`jq`:** se usa en la kata 09. Ya viene en macOS reciente; si falta, `brew install jq`.

| Comando | Qué hace |
|---|---|
| `dojo lista` | Las katas y cuáles terminaste |
| `dojo empezar 02` | Prepara una kata y muestra la misión |
| `dojo mision` | Repite la misión |
| `dojo revisar` | Dice qué está bien y qué falta |
| `dojo pista` | Ayuda con el primer ejercicio que falla, poco a poco |
| `dojo reiniciar` | Deja la kata como nueva (pregunta antes) |

Ten a la mano el **[cheatsheet en PDF](recursos/cheatsheet-terminal.pdf)** y el [glosario](recursos/glosario.md).

## Ruta

| # | Módulo | Comandos |
|---|---|---|
| | **⚪ Cinturón blanco: lo básico** | |
| 00 | [Bienvenida](modulos/00-bienvenida.md) | `man`, `echo`, Tab, Ctrl+C |
| 01 | [Moverte entre carpetas](modulos/01-moverte.md) | `pwd`, `ls`, `cd` |
| 02 | [Crear, copiar, mover y borrar](modulos/02-crear-copiar-mover-borrar.md) | `mkdir`, `touch`, `cp`, `mv`, `rm` |
| 03 | [Leer archivos](modulos/03-leer-archivos.md) | `cat`, `less`, `head`, `tail`, `wc`, `nano` |
| 04 | [Comillas, comodines y variables](modulos/04-comillas-comodines-variables.md) | `*`, `?`, `"…"`, `'…'`, `$HOME` |
| | **🟡 Cinturón amarillo: el día a día** | |
| 05 | [Buscar](modulos/05-buscar.md) | `grep`, `find` |
| 06 | [Conectar comandos](modulos/06-conectar-comandos.md) | `&&`, <code>&#124;</code>, `>`, `>>`, `2>&1` |
| 07 | [Permisos y PATH](modulos/07-permisos-y-path.md) | `chmod`, `sudo`, `which`, `brew` |
| 08 | [Procesos y red](modulos/08-procesos-y-red.md) | `ps`, `kill`, `lsof`, `curl` |
| | **🟢 Cinturón verde: avanzado** | |
| 09 | [Transformar texto y JSON](modulos/09-transformar.md) | `sort`, `uniq`, `sed`, `awk`, `jq` |
| 10 | [Heredocs y Python incrustado](modulos/10-heredocs-y-python.md) | `<<'EOF'`, `python3 -`, `<<<` |
| 11 | [Automatizar](modulos/11-automatizar.md) | `$( )`, `if`, `for`, `while`, `xargs` |
| 12 | [Tus propios scripts](modulos/12-scripts.md) | `#!/bin/bash`, `set -euo pipefail` |
| | **⚫ Cinturón negro: entender a la IA** | |
| 13 | [Git y las herramientas de la IA](modulos/13-herramientas-de-la-ia.md) | `git`, `gh`, `npm`, `node` |
| 14 | [¿Apruebo este permiso?](modulos/14-apruebo-este-permiso.md) | Leer, modificar o peligro |
| 15 | [Proyecto final](modulos/15-proyecto-final.md) | Corregir los scripts de una IA |

## Con Claude Code como sensei (opcional)

Abre [Claude Code](https://claude.com/claude-code) en la carpeta del dojo y tendrás un sensei que explica y da pistas, pero **no te resuelve las katas**:

| Comando | Qué hace |
|---|---|
| `/explicar` | Pegas un comando y lo desarma pieza por pieza, sin ejecutarlo |
| `/pista` | Pista en tres niveles |
| `/revisar-reto` | Comenta tu solución: seguridad, claridad y qué falta |
| `/examen` | Autoevaluación, una pregunta a la vez |
| `/progreso` | Tu bitácora y qué sigue |

Sin Claude el dojo funciona igual: cada kata trae sus propias pistas.

## Seguridad y privacidad

- `dojo` solo escribe en `zona/` y `.dojo/`, dentro de esta carpeta, y en archivos temporales que borra al terminar.
- El comando `dojo` no usa internet ni envía datos. La kata 08 prende un servidor que solo se ve en tu computadora.
- Tu avance (`zona/`, `.dojo/`, `progreso.local.md`) no se sube a git.
- Tus comandos son reales: un `rm` mal escrito borra de verdad. Practica dentro de `zona/`. `dojo revisar` también ejecuta los scripts que tú escribiste, en una carpeta temporal.

## Qué hay aquí

```text
dojo                 el comando de práctica
modulos/             16 módulos
practica/            las katas y las funciones que las revisan
recursos/            cheatsheet y glosario
soluciones/          para comparar DESPUÉS de intentar
pruebas/             pruebas del propio dojo
```

## La familia

- [Dojo Backend Go](https://github.com/VlV-515/dojo_backend_go)
- [Dojo Frontend Angular](https://github.com/VlV-515/dojo_frontend_angular)
- [Angular Dojo VlV](https://github.com/VlV-515/Angular-Dojo-VlV)

## Contribuir

Erratas, katas nuevas y mejores explicaciones son bienvenidas. Lee [`soluciones/README.md`](soluciones/README.md) y corre `./pruebas/probar.sh` y `./pruebas/errores-comunes.sh` antes de abrir un pull request.

## Licencia

[MIT](LICENSE)
