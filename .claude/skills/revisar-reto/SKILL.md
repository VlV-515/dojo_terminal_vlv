---
name: revisar-reto
description: Revisa una kata de Dojo Terminal VlV - corre la revisión automática y comenta seguridad, claridad y comprensión sin reescribir el trabajo del alumno. Úsalo con "/revisar-reto", "revisa mi kata", "¿está bien mi script?", "terminé".
---

# Revisar una kata

Argumento opcional: número de kata. Si falta, usa `.dojo/actual`.

## 1. Revisión automática

Corre `./dojo revisar NN`. Si hay scripts en `zona/NN`, agrega `bash -n` a cada uno y `shellcheck` si está instalado. Resume; no pegues salidas largas.

## 2. Lectura

Lee lo que escribió la persona. Busca:

- Variables sin comillas y nombres con espacios.
- `rm` que pueda apuntar a otro lado si una variable está vacía o un `cd` falla.
- Errores escondidos: `2>/dev/null` de más, tuberías sin `pipefail`, `exit 0` al final.
- Mensajes de uso claros, en `>&2`, y códigos de salida correctos.
- Pasos que sobran.

En la kata 15 lee también `explicaciones.txt`: ¿cada respuesta dice qué hace cada pieza, qué cambia y qué riesgo tiene? Usa la rúbrica de `modulos/15-proyecto-final.md`.

## 3. Respuesta

1. **Veredicto:** aprobado, casi o falta. Una línea.
2. **Bien hecho:** uno o dos puntos concretos.
3. **Por mejorar**, de lo más grave a lo menor: `archivo:renglón`, qué pasa, cuándo fallaría y una pregunta que lleve a corregirlo.
4. Si está aprobado, ofrece `/progreso`.

## Reglas

- No escribas la versión corregida ni edites `zona/`.
- Si la revisión automática parece equivocada, dilo aparte: es un problema del dojo, no de la persona.
