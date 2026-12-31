# 02 · Crear, copiar, mover y borrar

> Cinturón blanco · Kata 02

## Objetivos

- Crear archivos y carpetas.
- Copiar, mover y renombrar sin perder nada.
- Borrar con cuidado y entender `rm -rf`.

## 1. La tabla de todos los días

| Comando | Significa | Qué hace |
|---|---|---|
| `mkdir carpeta` | *make directory* | Crea una carpeta |
| `mkdir -p a/b/c` | *parents* | Crea también las carpetas intermedias; si ya existen, no se queja |
| `touch archivo` | | Crea un archivo vacío |
| `cp origen destino` | *copy* | Copia un archivo |
| `cp -R carpeta copia` | *recursive* | Copia una carpeta con todo |
| `mv origen destino` | *move* | Mueve **o renombra** |
| `rm archivo` | *remove* | Borra un archivo |
| `rm -r carpeta` | *recursive* | Borra una carpeta con todo |
| `rmdir carpeta` | | Borra una carpeta solo si está vacía |

Siempre es **primero el origen y después el destino**.

## 2. Copiar

```bash
cp notas.txt notas-copia.txt     # copia con otro nombre
cp notas.txt respaldo/           # copia dentro de una carpeta
cp -R proyecto proyecto-copia    # carpeta completa
```

Si `proyecto-copia` ya existe, la segunda copia queda **adentro** de ella (`proyecto-copia/proyecto`). Es una sorpresa frecuente: revisa con `ls` antes de repetir.

## 3. Mover y renombrar

```bash
mv foto.txt playa.txt            # renombra
mv playa.txt fotos/              # mueve
mv fotos/playa.txt ./sol.txt     # mueve y renombra a la vez
```

> **Cuidado:** `cp` y `mv` reemplazan el destino sin avisar si ya existe un archivo con ese nombre. Con `-i` preguntan antes: `mv -i a.txt b.txt`. Con `-n` nunca reemplazan.

## 4. Borrar

**`rm` no usa la Papelera.** Lo borrado no se recupera con `Cmd + Z` ni abriendo una carpeta.

| Forma | Qué hace |
|---|---|
| `rm -i archivo` | Pregunta antes. Empieza por esta |
| `rm -r carpeta` | Borra la carpeta y todo su contenido |
| `rm -f archivo` | No pregunta ni se queja si no existe |
| `rm -rf carpeta` | Las dos juntas: borra todo, sin preguntar |

`rm -rf` no es malo en sí. Se usa a diario para borrar carpetas que se regeneran solas, como `node_modules` o `dist`. Lo peligroso es **a qué apunta**. Tres hábitos:

1. **Mira antes de borrar.** Corre `ls` con la misma ruta y después cambia `ls` por `rm`.
2. **Desconfía de `/`, `~`, `*` y las variables** junto a `rm -rf`. Un espacio de más cambia todo: `rm -rf ./dist` borra `dist`; `rm -rf . /dist` intenta borrar la carpeta actual completa.
3. **Si importa, muévelo en vez de borrarlo:** `mv carpeta ~/.Trash/` lo manda a la Papelera de macOS.

## Errores comunes

| Mensaje | Qué pasó |
|---|---|
| `is a directory` | Usaste `rm` o `cp` con una carpeta. Falta `-r` o `-R` |
| `No such file or directory` | El origen no existe, o falta crear la carpeta de destino |
| `File exists` | `mkdir` de algo que ya existe. Con `-p` no falla |

## Traduce este comando

`mkdir -p src/utils && cp plantilla.js src/utils/`

<details><summary>Respuesta</summary>

Crea `src/utils` (y `src` si hace falta) y, si salió bien, copia ahí `plantilla.js`. Agrega archivos; reemplazaría un `plantilla.js` que ya estuviera en esa carpeta.

</details>

`rm -rf node_modules && npm install`

<details><summary>Respuesta</summary>

Borra la carpeta de dependencias y las instala de nuevo. Se ve fuerte, pero es normal: `node_modules` se regenera.

</details>

## Kata

```bash
dojo empezar 02
```

## Autoevaluación

1. ¿Por qué no existe un comando «rename» aparte? ¿Qué se usa?
2. ¿Qué diferencia hay entre `rm -r` y `rm -rf`?
3. Corriste `cp -R web web2` dos veces. ¿Qué hay dentro de `web2`?
4. ¿Cómo revisas qué borrará `rm *.log` antes de correrlo?

**Listo cuando:** antes de cada `rm` miras primero, sin que nadie te lo recuerde.

Siguiente: [03 · Leer archivos](03-leer-archivos.md)
