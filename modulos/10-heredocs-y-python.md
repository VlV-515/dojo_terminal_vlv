# 10 · Heredocs y Python incrustado

> Cinturón verde · Kata 10

## Objetivos

- Entender `<<EOF … EOF`.
- Saber cuándo la marca lleva comillas.
- Leer con calma un programa de Python metido en un comando.

## 1. Qué es un heredoc

Es una forma de darle **varios renglones** a un comando sin crear un archivo:

```bash
cat <<EOF
Primer renglón
Segundo renglón
EOF
```

- `<<` significa «lo que sigue es tu entrada».
- `EOF` es una **marca** que tú eliges. Viene de *end of file*, pero puede ser `FIN` o `SQL`.
- Termina cuando aparece un renglón que tiene **solo** la marca, sin espacios antes ni después.

Si escribes la primera línea y ves `heredoc>` (zsh) o `>` (Bash), el shell espera la marca de cierre. Escríbela o cancela con `Ctrl + C`.

## 2. Crear archivos

```bash
cat > config.env <<EOF
APP=dojo
CARPETA=$HOME
EOF
```

Se lee: «`cat`, toma este texto y guárdalo en `config.env`». Las IA lo usan todo el tiempo para escribir archivos. Con `>>` en vez de `>`, agrega al final.

## 3. Con comillas o sin comillas

| Marca | Qué hace con `$HOME` y `$(date)` |
|---|---|
| `<<EOF` | Los cambia por su valor |
| `<<'EOF'` | Los deja tal cual |

```bash
cat <<EOF
Vivo en $HOME y debo \$100
EOF

cat <<'EOF'
Vivo en $HOME y debo $100
EOF
```

Regla: **si adentro hay código, usa `<<'EOF'`**. Sin comillas, el shell cambiaría los `$` del código, y algo como `$(rm …)` se ejecutaría antes de llegar al programa.

La marca de cierre nunca lleva comillas.

> Con `<<-EOF` se permiten **tabuladores** antes del texto y de la marca. Con espacios no funciona.

## 4. Python incrustado

Esto es lo que ves en los permisos de una IA:

```bash
python3 - <<'EOF'
import json

datos = json.load(open("datos.json"))
print(len(datos))
EOF
```

- `python3 -` ejecuta el programa que recibe por la entrada.
- El heredoc es ese programa.

¿Por qué no usan solo comandos de shell? Porque para JSON, cálculos o cambios delicados, Python es más claro. El mismo truco sirve con `node - <<'EOF'` o `psql base <<'SQL'`.

### Cómo leerlo antes de aprobar

El permiso dice «python3», pero lo importante está **adentro**. Busca:

| Si ves | Significa |
|---|---|
| `open("x")`, `.read()`, `print` | Lee y muestra |
| `open("x", "w")`, `write_text`, `json.dump` | **Escribe** un archivo |
| `os.remove`, `unlink`, `shutil.rmtree` | **Borra** |
| `requests.`, `urllib`, `socket` | **Usa la red** |
| `subprocess`, `os.system` | **Corre otros comandos** |

## 5. `<<<`, el pariente corto

Para un solo texto:

```bash
wc -w <<< "cuenta estas cuatro palabras"
```

Funciona en Bash y zsh, no en `sh`.

## Traduce este comando

```bash
python3 - <<'EOF'
from pathlib import Path

p = Path("src/config.js")
p.write_text(p.read_text().replace("http:", "https:"))
EOF
```

<details><summary>Respuesta</summary>

Lee `src/config.js`, cambia `http:` por `https:` y **guarda el archivo**. Es un cambio esperado y, si el proyecto está en git, reversible. No es solo lectura.

</details>

```bash
cat >> ~/.zshrc <<'EOF'
alias ll='ls -la'
EOF
```

<details><summary>Respuesta</summary>

Agrega un atajo al final de la configuración de tu terminal. Afecta a todas las ventanas nuevas, no solo al proyecto. Fíjate en `>>`: con un solo `>` borraría tu configuración.

</details>

## Kata

```bash
dojo empezar 10
```

## Autoevaluación

1. ¿Qué pasa si la marca de cierre tiene un espacio antes?
2. ¿Cuándo usas `<<'EOF'` y cuándo `<<EOF`?
3. ¿Qué significa el `-` en `python3 -`?
4. ¿Qué palabras buscarías en un heredoc de Python para saber si borra algo?

**Listo cuando:** un `python3 - <<'EOF'` ya no te asusta: lo lees por dentro y decides.

Siguiente: [11 · Automatizar](11-automatizar.md)
