# 13 · Git y las herramientas de la IA

> Cinturón negro · Kata 13

## Objetivos

- Usar git para revisar y deshacer lo que hizo una IA.
- Reconocer los comandos de `gh`, `npm` y `node`.
- Saber qué cambia solo en tu computadora y qué llega a otras personas.

## 1. Git en diez comandos

Git guarda fotos de tu proyecto, los **commits**. Es tu mejor red de seguridad: con todo guardado, casi cualquier cambio de una IA se puede deshacer.

| Comando | Qué hace | Toca |
|---|---|---|
| `git status` | Qué cambió | Nada |
| `git diff` | Los cambios, renglón por renglón | Nada |
| `git diff --staged` | Lo que entrará en el commit | Nada |
| `git log --oneline -10` | Últimos 10 commits | Nada |
| `git add archivo` | Lo prepara para el commit | Tu copia |
| `git commit -m "feat: …"` | Guarda la foto | Tu copia |
| `git switch -c rama` | Crea una rama y se cambia a ella | Tu copia |
| `git restore archivo` | **Descarta** cambios sin guardar | Tu copia |
| `git pull` | Trae commits del servidor | Tu copia |
| `git push` | **Publica** tus commits | A los demás |

Costumbre recomendada: **haz un commit antes de pedirle algo grande a una IA**, y al terminar lee `git diff`.

## 2. Los que hay que leer dos veces

| Comando | Riesgo |
|---|---|
| `git restore .` | Pierdes todos los cambios sin commit |
| `git reset --hard` | Igual, y además puede mover la rama a otro commit |
| `git clean -fd` | Borra archivos que git no conoce |
| `git push --force` | Reemplaza la historia del servidor; puede borrar trabajo ajeno |
| `git add -A` o `git add .` | Puede incluir algo que no querías, como un `.env` |
| `--no-verify` | Salta las revisiones automáticas |

Un commit perdido suele recuperarse con `git reflog`. Un cambio que nunca tuvo commit, no.

## 3. `.gitignore` y los secretos

Las claves van en archivos como `.env`, que git debe ignorar:

```bash
echo .env >> .gitignore
git check-ignore -v .env     # confirma que se ignora
```

Si una clave llegó a un repositorio público, borrarla en otro commit **no basta**: queda en la historia. Hay que cambiarla.

## 4. GitHub desde la terminal: `gh`

| Comando | Qué hace |
|---|---|
| `gh repo view` / `gh pr list` / `gh issue list` | Consulta |
| `gh pr diff 12` | Muestra los cambios de un pull request |
| `gh pr create` | **Publica** un pull request con tu cuenta |
| `gh pr merge` | **Integra** los cambios |

## 5. `npm`, `npx` y `node`

| Comando | Qué hace |
|---|---|
| `npm install` | Instala las dependencias en `node_modules` |
| `npm install paquete` | Agrega una dependencia y cambia `package.json` |
| `npm run nombre` | Corre lo que diga `scripts.nombre` en `package.json` |
| `npm test` | Atajo de `npm run test` |
| `npx paquete` | Descarga (si hace falta) y ejecuta un programa |
| `node archivo.js` | Ejecuta JavaScript |

`npm run build` no te dice qué hace: eso está en `package.json`. Antes de aprobar uno que no conozcas:

```bash
jq .scripts package.json
```

`npm install` y `npx` descargan código de otras personas, y ese código puede ejecutarse al instalarse. Revisa que el nombre del paquete sea el correcto.

## Traduce este comando

`git stash && git pull --rebase && git stash pop`

<details><summary>Respuesta</summary>

Guarda aparte tus cambios sin commit, trae lo nuevo del servidor poniendo tus commits encima, y recupera tus cambios. Todo en tu copia; no publica nada. Puede haber conflictos.

</details>

`git add -A && git commit -m "fix: ajustes" && git push`

<details><summary>Respuesta</summary>

Agrega **todo** lo que cambió, hace el commit y lo **publica**. Antes de aprobarlo, mira `git status`: podría llevar archivos de más.

</details>

## Kata

```bash
dojo empezar 13
```

## Autoevaluación

1. ¿Cuáles de estos llegan a otras personas: `commit`, `push`, `switch`, `gh pr create`?
2. ¿Qué pierdes con `git restore .`?
3. ¿Cómo sabes qué hace `npm run deploy` antes de correrlo?
4. Subiste una clave por error. ¿Qué haces primero?

**Listo cuando:** puedes revisar y deshacer un cambio de una IA sin ayuda.

Siguiente: [14 · ¿Apruebo este permiso?](14-apruebo-este-permiso.md)
