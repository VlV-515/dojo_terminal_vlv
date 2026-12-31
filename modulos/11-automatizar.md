# 11 · Automatizar: `$( )`, if, for, while y xargs

> Cinturón verde · Kata 11

## Objetivos

- Usar el resultado de un comando dentro de otro.
- Decidir y repetir.
- Trabajar bien con nombres que tienen espacios.

Todo esto se puede escribir directo en la terminal o guardar en un archivo y correr con `bash archivo.sh`.

## 1. `$( )`: el resultado de un comando

```bash
hoy=$(date +%Y-%m-%d)
echo "Respaldo del $hoy"
mkdir "respaldo-$(date +%Y-%m-%d)"
```

El shell corre lo de adentro primero y pone su resultado ahí. La forma antigua, con acentos graves (`` `date` ``), hace lo mismo.

`$(( ))`, con dos paréntesis, hace cuentas: `echo $((3 + 4))`.

## 2. `if`: decidir

```bash
if [ -f config.json ]; then
  echo "existe"
else
  echo "falta"
fi
```

| Condición | Es verdad si |
|---|---|
| `[ -f x ]` / `[ -d x ]` | Existe el archivo / la carpeta |
| `[ -z "$x" ]` / `[ -n "$x" ]` | El texto está vacío / no está vacío |
| `[ "$a" = "$b" ]` | Son el mismo texto |
| `[ "$n" -gt 5 ]` | Número mayor (`-lt` menor, `-eq` igual) |
| `! condición` | Lo contrario |

Los espacios junto a los corchetes son obligatorios. `[[ … ]]` es la versión moderna de Bash y zsh. También puedes usar cualquier comando: `if grep -q ERROR app.log; then …`

## 3. `for`: repetir con una lista

```bash
for foto in *.png; do
  cp "$foto" "respaldo/$foto"
done
```

En un renglón: `for f in *.png; do cp "$f" "respaldo/$f"; done`. Es exactamente lo mismo.

> **No uses `for x in $(ls)` ni `for x in $(find …)`.** Parten los nombres en cada espacio: `mi foto.png` se vuelve `mi` y `foto.png`. Usa comodines, o `find` como en la sección 5.

## 4. `while read`: renglón por renglón

```bash
while IFS= read -r renglon; do
  echo "- $renglon"
done < tareas.txt
```

`IFS=` conserva los espacios y `-r` conserva las diagonales. Apréndelo como una sola pieza.

`until` es lo contrario de `while`: repite hasta que algo salga bien. Las IA lo usan para esperar a un servidor:

```bash
until curl -s localhost:3000 > /dev/null; do sleep 1; done
```

Si el servidor nunca prende, no termina nunca. `Ctrl + C`.

## 5. `xargs`: de lista a argumentos

Algunos comandos, como `rm` o `kill`, no leen la entrada: quieren argumentos. `xargs` hace la conversión:

```bash
lsof -ti :3000 | xargs kill
```

Con archivos, usa siempre la pareja `-print0` y `-0`, que separa bien los nombres con espacios:

```bash
find . -name "*.tmp" -print0 | xargs -0 rm
```

`find` también puede hacerlo solo: `find . -name "*.tmp" -exec rm {} +`. El `{}` se cambia por los archivos encontrados.

Para ensayar, pon `echo` antes del comando: `… | xargs -0 echo rm`.

## Traduce este comando

`for d in */; do (cd "$d" && git status --short); done`

<details><summary>Respuesta</summary>

Entra a cada carpeta de aquí y muestra qué cambios tiene en git. Los paréntesis abren un shell aparte, así que el `cd` no afecta a la siguiente vuelta. Solo mira.

</details>

`grep -rl "http:" src | xargs sed -i '' 's/http:/https:/g'`

<details><summary>Respuesta</summary>

Encuentra los archivos de `src` que dicen `http:` y los **modifica** todos. La primera mitad solo busca; el cambio está al final. Falla con nombres que tengan espacios.

</details>

## Kata

```bash
dojo empezar 11
```

## Autoevaluación

1. ¿Qué diferencia hay entre `$( )` y `$(( ))`?
2. ¿Por qué falla `if [-f x]`?
3. ¿Qué problema tiene `for f in $(find . -name "*.jpg")`?
4. ¿Cómo ensayas un `xargs rm` sin borrar?

**Listo cuando:** renombras cien archivos con un ciclo, y lo ensayaste antes con `echo`.

Siguiente: [12 · Tus propios scripts](12-scripts.md)
