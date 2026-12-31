---
name: progreso
description: Muestra y actualiza el avance del alumno en Dojo Terminal VlV (bitácora progreso.local.md). Úsalo con "/progreso", "¿en qué voy?", "¿qué sigue?", "ya terminé el módulo X" o al empezar el dojo por primera vez.
---

# Progreso del dojo

Argumento opcional: lo que la persona terminó («terminé la kata 02»).

## Pasos

1. **¿Existe `progreso.local.md`?**
   - No: confirma que git lo ignora (`git check-ignore -v progreso.local.md`). Pregunta cómo quiere que le llames, copia `PROGRESO.plantilla.md` a `progreso.local.md` y llena nombre y fecha de inicio.
   - Sí: léelo.
2. **Compara con la realidad.** Corre `./dojo lista`: una kata está hecha solo si aparece con ✓. Copia esas marcas a la tabla, con la fecha que hay en `.dojo/hechas/NN`.
3. **Autoevaluación:** márcala solo si la hizo con `/examen` o contesta bien una pregunta corta tuya.
4. **Muestra el estado** en pocas líneas:
   - Cinturón: blanco 00–04, amarillo 05–08, verde 09–12, negro 13–15.
   - Qué le falta al módulo actual.
   - Un solo siguiente paso, con el comando o el archivo exacto.

## Reglas

- Nunca marques algo sin evidencia.
- Edita únicamente `progreso.local.md`.
- No escribas contraseñas ni datos personales más allá del nombre que te dio.
