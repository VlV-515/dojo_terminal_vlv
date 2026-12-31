# shellcheck shell=bash
TITULO="Git y las herramientas de la IA"

mision() {
  cat <<'FIN'
En la carpeta proyecto hay un repositorio de git, solo de práctica y sin
conexión a internet. Entra ahí (cd proyecto) y mira: git status

  1. Alguien arruinó config.txt sin querer. Regrésalo a como estaba en el
     último commit
  2. Crea y usa una rama llamada feature/saludo
  3. Hay un .env con claves (de mentira). Haz que git lo ignore
  4. Crea saludo.txt con el texto que quieras y haz un commit con él y con
     el .gitignore. El mensaje debe empezar con feat:
     El .env no debe entrar en el commit
  5. Guarda la lista corta de commits en ../historial.txt
  6. Mira package.json: ¿qué comando corre realmente «npm test»? Guárdalo
     en ../prueba.txt
FIN
}

preparar() {
  mkdir -p proyecto && cd proyecto || return 1
  git init -q
  git symbolic-ref HEAD refs/heads/main
  git config user.name "Alumno del dojo"
  git config user.email "alumno@ejemplo.test"
  git config commit.gpgsign false
  git config core.hooksPath .git/hooks
  printf 'color=dorado\nidioma=es\n' > config.txt
  printf '%s\n' '{' '  "name": "proyecto-dojo",' '  "scripts": {' '    "start": "node servidor.js",' \
    '    "test": "node --test pruebas/"' '  }' '}' > package.json
  git add config.txt package.json
  git commit -q -m "chore: inicio del proyecto"
  printf '# Proyecto de práctica\n' > README.md
  git add README.md
  git commit -q -m "docs: agrega README"
  printf 'color=???\n' > config.txt
  printf 'CLAVE=esto-es-de-mentira\n' > .env
  cd ..
}

pistas() {
  case "$1" in
    1) printf '%s\n' "git status te dice qué cambió y también cómo descartarlo." "git restore archivo" ;;
    2) printf '%s\n' "git switch cambia de rama; tiene una opción para crearla." "git switch -c nombre" ;;
    3) printf '%s\n' "git lee qué ignorar de un archivo llamado .gitignore, un nombre por renglón." \
      "echo .env >> .gitignore y comprueba con git status que .env ya no aparece." ;;
    4) printf '%s\n' "Primero git add con los dos archivos, por su nombre. Después git commit -m" \
      "Revisa antes de confirmar: git diff --staged" 'git commit -m "feat: agrega saludo"' ;;
    5) printf '%s\n' "git log tiene una opción para mostrar un commit por renglón." "git log --oneline > ../historial.txt" ;;
    6) printf '%s\n' "npm test es un atajo a lo que diga la sección scripts." \
      'Busca el renglón "test" y guarda el comando con echo, sin las comillas de afuera.' ;;
  esac
}

revisar() {
  prueba 1 "config.txt volvió a su última versión" "git restore" cmp -s proyecto/config.txt <(printf 'color=dorado\nidioma=es\n')
  prueba 2 "Existe la rama feature/saludo y estás en ella" "git switch -c" en_la_rama
  prueba 3 "git ignora .env" "Agrega .env a .gitignore" ignora_env
  prueba 4 "El commit feat: tiene saludo.txt y .gitignore, sin .env" "git add con nombres y git commit -m \"feat: …\"" commit_correcto
  prueba 5 "historial.txt tiene la lista de commits" "git log --oneline, después del commit" historial_correcto
  prueba 6 "prueba.txt dice qué corre npm test" "Lee la sección scripts de package.json" archivo_dice prueba.txt "node --test pruebas/"
}

# Siempre dentro del repositorio de práctica: si no existe, no se consulta el del dojo.
g() { [ -d proyecto/.git ] && git -C proyecto "$@"; }
en_la_rama() { [ "$(g branch --show-current)" = feature/saludo ]; }
ignora_env() { [ -f proyecto/.env ] && g check-ignore -q .env; }
commit_correcto() {
  g log --format=%s main..feature/saludo | grep -Eq '^feat(\([^)]*\))?: .' || return 1
  g cat-file -e feature/saludo:saludo.txt && g cat-file -e feature/saludo:.gitignore &&
    ! g log --all --name-only --format= | grep -qx '\.env'
}
historial_correcto() { commit_correcto && archivo_dice historial.txt "$(g log --oneline)"; }
