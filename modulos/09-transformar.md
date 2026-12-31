# 09 · Transformar texto y JSON

> Cinturón verde · Kata 09

## Objetivos

- Ordenar, contar y recortar con `sort`, `uniq` y `cut`.
- Reemplazar con `sed` y calcular con `awk`.
- Sacar datos de un JSON con `jq`.

Ninguno de estos programas cambia tus archivos, salvo `sed -i`: leen, transforman y muestran.

## 1. Ordenar, contar y recortar

| Comando | Qué hace |
|---|---|
| `sort` | Ordena. `-n` por número, `-r` al revés, `-u` sin repetidos |
| `uniq` | Quita repetidos **seguidos**. `-c` los cuenta |
| `cut -d, -f2` | Corta por comas y deja el campo 2 |
| `tr 'a-z' 'A-Z'` | Cambia caracteres. `tr -d ' '` los borra |
| `tail -n +2` | Desde el renglón 2: quita el encabezado |

Una receta que vas a ver mucho, «los más repetidos»:

```bash
cut -d, -f3 ventas.csv | sort | uniq -c | sort -rn | head -n 5
```

El primer `sort` es obligatorio porque `uniq` solo compara renglones vecinos.

## 2. `sed`: ver renglones y reemplazar

```bash
sed -n '10,20p' app.js             # muestra los renglones 10 a 20
sed 's/viejo/nuevo/' notas.txt     # cambia el primero de cada renglón
sed 's/viejo/nuevo/g' notas.txt    # cambia todos
sed 's|/tmp|/var|g' rutas.txt      # con | cuando el texto tiene diagonales
sed '/borrame/d' notas.txt         # quita renglones
```

Con `-i` **modifica el archivo**, y aquí macOS y Linux no se entienden:

| Sistema | Forma |
|---|---|
| macOS | `sed -i '' 's/a/b/g' archivo` |
| Linux | `sed -i 's/a/b/g' archivo` |
| Los dos | `sed -i.bak 's/a/b/g' archivo` (deja una copia `.bak`) |

> Antes de un `sed -i`, corre el mismo comando sin `-i` y mira el resultado.

## 3. `awk`: columnas y cuentas

`awk` parte cada renglón en campos: `$1`, `$2`… y `$0` es el renglón completo. `NR` es el número de renglón.

```bash
awk '{ print $1 }' archivo                              # primera columna
awk -F, '$4 > 100 { print $3 }' ventas.csv              # con condición
awk -F, 'NR > 1 { s += $4 } END { print s }' ventas.csv # sumar
```

La forma es `condición { acción }`; `END { … }` corre al terminar. Va entre comillas simples para que el shell no toque los `$`.

> `cut` y `awk -F,` no entienden CSV con comas dentro de comillas (`"Pérez, Ana"`). Para esos usa Python (módulo 10).

## 4. `jq`: JSON

macOS reciente lo incluye. Compruébalo con `jq --version`; si falta, `brew install jq`.

Con este `usuarios.json`:

```json
[{ "nombre": "Ana", "activo": true }, { "nombre": "Luis", "activo": false }]
```

| Comando | Resultado |
|---|---|
| `jq . usuarios.json` | Todo, ordenado y con sangría |
| `jq 'length' usuarios.json` | `2` |
| `jq '.[0].nombre' usuarios.json` | `"Ana"` |
| `jq -r '.[].nombre' usuarios.json` | `Ana` y `Luis`, sin comillas |
| `jq -r '.[] \| select(.activo) \| .nombre' usuarios.json` | `Ana` |

La `|` de adentro es de `jq`, no del shell: por eso todo va entre comillas simples.

## Traduce este comando

`sed -n '1,80p' src/app.js`

<details><summary>Respuesta</summary>

Muestra los primeros 80 renglones. Es la forma en que las IA leen una parte de un archivo. Solo mira: lo que modifica es `-i`, no `-n`.

</details>

`git log --format='%an' | sort | uniq -c | sort -rn`

<details><summary>Respuesta</summary>

Saca el autor de cada commit y cuenta cuántos tiene cada persona, de más a menos.

</details>

## Kata

```bash
dojo empezar 09
```

## Autoevaluación

1. ¿Por qué hay que ordenar antes de `uniq`?
2. ¿Qué diferencia hay entre `sed -n` y `sed -i`?
3. ¿Qué es `$3` en `awk`? ¿Y `$3` en el shell?
4. ¿Qué hace `-r` en `jq`?

**Listo cuando:** armas «los 5 más repetidos» de cualquier archivo sin copiar la receta.

Siguiente: [10 · Heredocs y Python incrustado](10-heredocs-y-python.md)
