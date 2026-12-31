# 04 · Comillas, comodines y variables

> Cinturón blanco · Kata 04

## Objetivos

- Entender las partes de un comando.
- Actuar sobre muchos archivos con comodines.
- Leer variables y elegir bien las comillas.

## 1. Anatomía de un comando

```text
grep   -n     "hola mundo"   notas.txt
└─┬┘   └┬┘    └────┬─────┘   └───┬───┘
programa opción  argumento    argumento
```

El shell parte el renglón **por espacios**, reemplaza comodines y variables, y hasta entonces llama al programa. Si entiendes ese orden, entiendes casi todos los errores raros.

## 2. Comodines

El shell los cambia por los nombres que coinciden **antes** de correr el comando.

| Comodín | Vale por | Ejemplo |
|---|---|---|
| `*` | Cualquier texto, incluso nada | `*.jpg` |
| `?` | Exactamente un carácter | `informe-?.txt` |
| `[abc]` | Uno de esos caracteres | `foto-[123].png` |
| `{a,b}` | Genera una lista (no mira si existen) | `touch dia-{1..5}.txt` |

Usa `echo` para ver en qué se convierte, sin riesgo:

```bash
echo rm *.tmp
```

Muestra el `rm` completo con los nombres, pero no borra nada. Es el mejor seguro que existe.

> Si nada coincide, zsh se detiene con `no matches found`. Bash deja el `*` tal cual y se lo pasa al programa.

## 3. Variables

Una variable guarda un texto con nombre. Se crea **sin espacios** junto al `=` y se lee con `$`:

```bash
nombre="Ana"
echo "Hola, $nombre"
echo "${nombre}_respaldo"     # las llaves marcan dónde termina el nombre
```

Algunas ya existen: `$HOME` (tu carpeta personal), `$USER`, `$PWD` (dónde estás), `$PATH` (módulo 07).

```bash
export MODO=prueba            # la heredan los programas que abras desde aquí
MODO=prueba npm start         # solo para ese comando
```

Una variable vive en su ventana. Si abres otra terminal, no existe.

## 4. Las comillas

| Escribes | El shell entiende |
|---|---|
| `echo $HOME *` | Cambia la variable **y** el comodín |
| `echo "$HOME *"` | Cambia la variable; el `*` queda como texto |
| `echo '$HOME *'` | No cambia nada |

- **Dobles `"…"`:** un solo argumento, pero `$` sigue funcionando.
- **Simples `'…'`:** texto exacto.
- **Diagonal `\`:** protege solo el carácter que sigue: `"\$100"`.

**La regla de oro: pon tus variables entre comillas dobles.** Si `archivo="mi foto.jpg"`, entonces `rm $archivo` en Bash intenta borrar dos cosas: `mi` y `foto.jpg`. Con `rm "$archivo"` borra la correcta. zsh perdona este caso, pero tus scripts correrán en Bash.

## Traduce este comando

`cp "$HOME/Downloads/"*.pdf facturas/`

<details><summary>Respuesta</summary>

Copia a `facturas` todos los PDF de tu carpeta de descargas. El `*` va **fuera** de las comillas para que siga siendo comodín.

</details>

`NODE_ENV=production npm run build`

<details><summary>Respuesta</summary>

Corre el comando de construcción del proyecto con la variable `NODE_ENV` en `production`, solo para esa ejecución.

</details>

## Kata

```bash
dojo empezar 04
```

## Autoevaluación

1. ¿Qué diferencia hay entre `"$HOME"` y `'$HOME'`?
2. ¿Cómo ves qué archivos tomará `*.log` antes de borrarlos?
3. ¿Por qué falla `nombre = Ana`?
4. ¿Cuándo necesitas `${nombre}` en vez de `$nombre`?

**Listo cuando:** pones comillas en las variables sin pensarlo. **¡Cinturón blanco terminado!**

Siguiente: [05 · Buscar con grep y find](05-buscar.md)
