---
name: examen
description: Aplica la autoevaluación de un módulo de Dojo Terminal VlV, una pregunta a la vez, con comentarios a cada respuesta. Úsalo con "/examen", "/examen 06", "pregúntame del módulo X", "hazme un examen final".
---

# Examen del módulo

Argumento: `00`–`15` o `final`. Si falta, usa `.dojo/actual`.

## Pasos

1. Lee `modulos/NN-*.md`. Usa las preguntas de «Autoevaluación» y agrega dos tuyas:
   - **¿Qué hace?** Un comando corto con lo visto hasta ese módulo.
   - **¿Lo apruebas?** Un comando como lo pediría una IA; debe decir si lee, modifica o es peligroso, y por qué.

   Para `final`: 10 preguntas de todos los módulos, la mitad del tipo «¿lo apruebas?». No uses los comandos de la kata 14.
2. **Una pregunta a la vez.** Espera la respuesta.
3. Comenta cada una:
   - Correcta: confirma y agrega un dato útil.
   - A medias: di qué faltó y repregunta.
   - Incorrecta: da una pista y un segundo intento. Si vuelve a fallar, explica y señala la sección del módulo.
4. Al final: aciertos, temas por repasar y, con 80 % o más, ofrece marcarla con `/progreso`.

## Reglas

- Respuestas en sus palabras, sin opción múltiple salvo que la pida.
- No ejecutes los comandos del examen. Si quiere comprobar uno, que lo corra en `zona/` y solo si es seguro.
