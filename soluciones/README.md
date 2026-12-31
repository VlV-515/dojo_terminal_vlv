# Soluciones

**Si estás aprendiendo, vuelve aquí después de intentarlo.** Copiar la respuesta pone la kata en verde, pero no te enseña nada.

Cada archivo resuelve la kata del mismo número. Los comandos se corren dentro de la carpeta de práctica (`zona/NN`). Casi siempre hay más de una respuesta correcta: `dojo revisar` mira el resultado, no el comando que usaste.

## Para quien mantiene el dojo

```bash
./pruebas/probar.sh            # las 16 katas: rojo al empezar, verde con la solución
./pruebas/probar.sh 05 09      # solo algunas
./pruebas/errores-comunes.sh   # respuestas equivocadas que no deben pasar
```

Las dos usan carpetas temporales y no tocan el avance de nadie. La kata 08 necesita libre el puerto 8765.

### Agregar una kata

1. Crea `practica/katas/NN.sh` con `TITULO`, `mision`, `preparar`, `pistas` y `revisar`. La cabecera de `practica/lib/revisar.sh` explica cada una.
2. `preparar` debe dar siempre los mismos archivos. Si revisas un script del alumno, usa `VARIANTE` para tener dos juegos de datos: así no sirve escribir la respuesta a mano.
3. Agrega `soluciones/NN.sh`, el módulo en `modulos/` y su renglón en el `README.md`.
4. Corre `./pruebas/probar.sh NN`.
