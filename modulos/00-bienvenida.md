# 00 · Bienvenida: qué es la terminal y cómo pedir ayuda

> Cinturón blanco · Kata 00

## Objetivos

- Saber qué son la terminal, el shell, Bash y zsh.
- Leer el prompt y escribir tu primer comando.
- Pedir ayuda sin salir de la terminal.
- Preparar el comando `dojo` para practicar.

## 1. Terminal, shell, Bash y zsh

| Palabra | Qué es |
|---|---|
| **Terminal** | La ventana donde escribes: Terminal de macOS, iTerm, la de VS Code |
| **Shell** | El programa que lee lo que escribes y lo ejecuta |
| **zsh** y **Bash** | Dos shells concretos. macOS usa zsh; la mayoría de los servidores Linux usa Bash |
| **Comando** | Lo que escribes. A veces es parte del shell (`cd`) y a veces es un programa aparte (`git`, `python3`) |

zsh y Bash se parecen tanto que casi todo este dojo sirve igual en los dos. Donde cambian, lo decimos.

**Y las herramientas de IA, ¿qué usan?** Lo mismo. Cuando Claude Code te pide permiso para correr algo, te muestra un comando de shell igual a los que vas a escribir tú. Al terminar el dojo podrás leerlos y decidir.

## 2. Abre la terminal

En macOS: `Cmd + espacio`, escribe *Terminal* y presiona Enter. Verás algo así:

```text
ana@mac ~ %
```

Es el **prompt**: te dice quién eres, en qué carpeta estás (`~` es tu carpeta personal) y que está lista. En zsh termina en `%`; en Bash, en `$`. En los tutoriales verás comandos que empiezan con `$`: ese signo **no se escribe**.

Prueba estos, uno por uno, con Enter al final:

```bash
whoami
date
echo hola
```

Dos cosas que sorprenden al principio:

- **Si no dice nada, salió bien.** Muchos comandos solo hablan cuando hay un error.
- **Las mayúsculas cuentan.** `Date` no es `date`.

## 3. Teclas que te ahorran horas

| Tecla | Qué hace |
|---|---|
| `Tab` | Completa nombres de archivos y comandos |
| `↑` y `↓` | Recorre lo que ya escribiste |
| `Ctrl + C` | Cancela lo que está corriendo o lo que ibas a escribir |
| `Ctrl + R` | Busca en tu historial |
| `Ctrl + A` / `Ctrl + E` | Va al principio o al final del renglón |
| `Ctrl + L` o `clear` | Limpia la pantalla |

Si la terminal parece trabada, casi siempre está esperando algo. `Ctrl + C` te saca. Si estás en un manual, se sale con `q`.

## 4. Pedir ayuda

```bash
man ls          # el manual completo; se sale con q
git --help      # muchos programas explican sus opciones así
```

Dentro de `man`: baja con espacio, busca con `/palabra` y Enter, pasa al siguiente resultado con `n`. Nadie memoriza todas las opciones; la habilidad es encontrarlas.

> En macOS algunos programas del sistema, como `ls`, no aceptan `--help`. Usa `man`.

## 5. Prepara el dojo

Abre la terminal en la carpeta del dojo. Si lo clonaste en tu carpeta personal:

```bash
cd ~/dojo_terminal_vlv
export PATH="$PWD:$PATH"
dojo lista
```

El segundo renglón te deja escribir `dojo` desde cualquier carpeta. Solo dura mientras esa ventana esté abierta: si abres otra, repite los dos primeros renglones. El módulo 07 explica por qué funciona.

El ciclo de trabajo siempre es el mismo:

```text
dojo empezar 00     prepara la carpeta de práctica y te da la misión
cd …                entras a la carpeta que te indica
(practicas)
dojo revisar        te dice qué está bien y qué falta
dojo pista          te ayuda con el primer ejercicio que falla
dojo reiniciar      deja la kata como nueva
```

Todo pasa dentro de `zona/`, con archivos inventados. Si rompes algo, reinicias.

## Traduce este comando

Antes de abrir la respuesta, dila en voz alta.

`man grep`

<details><summary>Respuesta</summary>

Abre el manual del programa `grep`. Se sale con `q`.

</details>

`echo hola > saludo.txt`

<details><summary>Respuesta</summary>

Escribe «hola», pero en vez de mostrarlo en pantalla lo guarda en `saludo.txt`. Si el archivo ya tenía algo, lo reemplaza.

</details>

## Kata

```bash
dojo empezar 00
```

## Autoevaluación

1. ¿Qué diferencia hay entre la terminal y el shell?
2. Escribiste un comando y no apareció nada. ¿Qué significa, casi siempre?
3. ¿Cómo sales de `man`? ¿Y de un comando que no termina?
4. ¿Por qué `dojo` deja de funcionar si abres otra ventana?

**Listo cuando:** `dojo revisar` está en verde y puedes encontrar una opción en `man` sin ayuda.

Siguiente: [01 · Moverte entre carpetas](01-moverte.md)
