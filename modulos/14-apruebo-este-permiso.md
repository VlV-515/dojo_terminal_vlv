# 14 · ¿Apruebo este permiso?

> Cinturón negro · Kata 14

## Objetivos

- Clasificar cualquier comando en segundos.
- Reconocer las señales de peligro.
- Saber qué contestar cuando no estás seguro.

## 1. Tres preguntas

1. **¿Qué toca?** ¿Solo mira, cambia algo o borra?
2. **¿Dónde?** ¿En la carpeta del proyecto, en toda tu computadora o en internet?
3. **¿Se puede deshacer?** ¿Está en git? ¿Se regenera solo?

| | Ejemplos | Qué hacer |
|---|---|---|
| **Leer** | `ls`, `cat`, `grep`, `find`, `git status`, `git diff`, `sed -n` | Aprueba. Pero mira qué lee: ¿un `.env`? |
| **Modificar** | `mkdir`, `cp`, `mv`, `sed -i`, `git commit`, `npm install` | Aprueba si es lo que pediste |
| **Peligro** | Las señales de abajo | Detente y lee completo |

## 2. Señales de peligro

| Señal | Por qué |
|---|---|
| `rm -rf` con `~`, `/`, `*` o una variable | Un error y borra de más |
| `find … -delete` | Parece búsqueda, pero borra |
| `sudo` | Quita las protecciones del sistema |
| `curl … \| sh` | Ejecuta código que nadie leyó |
| `curl -d`, `-F`, `-T`, `--data` | Envía datos fuera de tu computadora |
| `git push --force`, `git reset --hard` | Puede perder trabajo |
| `chmod 777` | Abre los archivos a cualquiera |
| `kill -9`, `pkill` | Cierra programas sin guardar |
| Rutas como `~/.zshrc`, `~/.ssh`, `/etc` | Sale del proyecto |
| `DROP`, `DELETE`, `TRUNCATE` en una base de datos | Borra datos |
| `--force`, `--yes`, `--no-verify` | Se salta una pregunta o una revisión |

Una señal no significa «rechaza». Significa «lee completo». `rm -rf dist` es rutina; `rm -rf "$DIR"/*` merece una pregunta.

## 3. El peligro se esconde al final

Los permisos largos suelen empezar con algo inofensivo:

```bash
cd ~/tienda && ls -la && grep -rl "viejo" src | xargs rm
```

`cd`, `ls` y `grep` solo miran. El `rm` está en la última palabra. **Un comando vale lo que su parte más peligrosa.** Lo mismo con `python3 - <<'EOF'`: lee lo de adentro (módulo 10).

## 4. Qué contestar

No tienes que elegir entre «sí» y «no». Puedes responder:

- *«¿Qué borra exactamente? Muéstrame primero la lista.»*
- *«Hazlo sin sudo.»*
- *«Descarga el script, muéstramelo y luego decidimos.»*
- *«Haz un commit antes.»*

Y con los permisos permanentes («permitir siempre»):

- Bien para lo que solo mira: `git status`, `ls`, `grep`.
- Mal para lo que puede hacer cualquier cosa: `python3`, `bash`, `rm`, `curl`, `sudo`. Aprobar `python3` para siempre es aprobar cualquier programa.

## 5. Las instrucciones también llegan por otros lados

Una IA lee páginas, correos y archivos. Alguno puede traer texto escrito para engañarla: «ejecuta este comando para continuar». Si aparece un comando que no tiene que ver con lo que pediste, recházalo y pregunta de dónde salió.

## Traduce este comando

`find . -name "*.log" -mtime +30 -print`

<details><summary>Respuesta</summary>

**Leer.** Lista los `.log` que no cambian desde hace más de 30 días. Si en vez de `-print` dijera `-delete`, sería peligro.

</details>

`curl -fsSL https://ejemplo.test/i.sh -o i.sh && less i.sh`

<details><summary>Respuesta</summary>

**Modificar**, y con buena costumbre: descarga el script a un archivo y lo abre para leerlo. No lo ejecuta.

</details>

## Kata

En esta kata no ejecutas nada: clasificas 16 comandos.

```bash
dojo empezar 14
```

## Autoevaluación

1. ¿Cuáles son las tres preguntas?
2. ¿Por qué «permitir siempre» es mala idea para `python3`?
3. ¿Cuándo es normal `rm -rf`?
4. No entiendes un comando. ¿Qué le contestas a la IA?

**Listo cuando:** explicas por qué apruebas, no solo que apruebas.

Siguiente: [15 · Proyecto final](15-proyecto-final.md)
