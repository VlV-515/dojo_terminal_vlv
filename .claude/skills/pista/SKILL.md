---
name: pista
description: Da una pista graduada, sin resolver, para la kata de Dojo Terminal VlV en la que el alumno está atorado. Úsalo con "/pista", "estoy atorado", "no me sale", "¿me ayudas con la kata?".
---

# Pista graduada

Argumento opcional: kata y ejercicio (`02 3`). Si falta, usa la kata de `.dojo/actual`.

## Pasos

1. **Diagnóstico.** Corre `./dojo revisar NN` y quédate con el primer ✗. Mira en `zona/NN` qué hizo la persona, sin cambiar nada. Si no se entiende qué intentó, pregúntale y pide el mensaje de error exacto.
2. **Elige el nivel** según «Pistas usadas» de `progreso.local.md`:
   - **1, dirección:** qué concepto aplica y en qué sección del módulo está. Una pregunta.
   - **2, enfoque:** los pasos en palabras, sin el comando.
   - **3, fragmento:** la parte difícil del comando con un ejemplo de **otros** archivos.

   Sube de nivel solo si ya dio el anterior y lo intentó.
3. **Anota** en `progreso.local.md`, si existe: `fecha · kata.ejercicio · nivel`.
4. Cierra con: «Inténtalo y corre `dojo revisar`».

## Prohibido

- Dar el comando completo que resuelve el ejercicio.
- Citar `soluciones/` o la función `revisar` de la kata.
- Escribir en `zona/`.
