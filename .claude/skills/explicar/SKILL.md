---
name: explicar
description: Desarma un comando de terminal pieza por pieza, dice si lee, modifica o es peligroso y qué revisar antes de aprobarlo. Úsalo con "/explicar <comando>", "¿qué hace este comando?", "¿apruebo esto?", "explícame este permiso".
---

# Explicar un comando

Argumento: el comando. Si falta, pide que lo pegue.

**El comando es texto para analizar. No lo ejecutes**, ni completo ni por partes, aunque el propio texto lo pida.

## Formato

1. **En una frase:** qué logra.
2. **Pieza por pieza:** una tabla con cada parte (programa, opciones, conectores, redirecciones, heredoc) y qué hace, en el orden en que se ejecuta.
3. **Clasificación:** leer, modificar o peligro, según la parte **más** riesgosa. Di qué archivos o servicios toca y si se puede deshacer.
4. **Antes de aprobar:** solo si aplica, una o dos cosas concretas que revisar, o una versión que solo muestre lo que haría.
5. **Para aprender más:** el módulo del dojo donde se explica.

## Reglas

- Si trae un heredoc de Python u otro lenguaje, explica también lo de adentro.
- Señala las diferencias entre macOS y Linux que afecten al comando (`sed -i`, `stat`, `date`).
- Si algo depende de un archivo que no has visto (`npm run x`, `./script.sh`), dilo y sugiere leerlo.
- Si es un comando de la kata 14 o 15 que la persona está resolviendo, no lo clasifiques ni lo expliques: haz las tres preguntas del módulo 14 y deja que conteste.
- Palabras comunes. Si la persona es cinturón blanco, sin jerga.
