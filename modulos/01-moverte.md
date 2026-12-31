# 01 · Moverte entre carpetas

> Cinturón blanco · Kata 01

## Objetivos

- Saber siempre en qué carpeta estás.
- Entrar, salir y volver con `cd`.
- Distinguir rutas absolutas y relativas.

## 1. Los tres comandos

| Comando | Significa | Qué hace |
|---|---|---|
| `pwd` | *print working directory* | Dice en qué carpeta estás |
| `ls` | *list* | Muestra qué hay |
| `cd carpeta` | *change directory* | Te mueve |

La terminal siempre está parada en alguna carpeta y casi todo lo que haces ocurre ahí. Ante la duda: `pwd`.

## 2. Moverte

```bash
cd Documents        # entra a una carpeta que está aquí
cd Documents/fotos  # entra a dos niveles de una vez
cd ..               # sube un nivel
cd ../..            # sube dos
cd                  # vuelve a tu carpeta personal
cd -                # regresa a donde estabas antes
```

| Símbolo | Significa |
|---|---|
| `.` | La carpeta actual |
| `..` | La carpeta de arriba |
| `~` | Tu carpeta personal |
| `/` al principio | La raíz del disco |

## 3. Rutas absolutas y relativas

- **Absoluta:** empieza con `/` o con `~`. Funciona desde cualquier lugar: `~/Documents/fotos`.
- **Relativa:** empieza desde donde estás: `fotos` o `../musica`.

```text
mapa/
├── norte/
│   └── cueva/     estás aquí
└── este/
```

Desde `cueva`, la carpeta `este` queda en `../../este`: subes a `norte`, subes a `mapa` y bajas a `este`.

**Por qué importa:** las herramientas de IA suelen usar rutas absolutas para no perderse. Cuando veas `cd /ruta/larga && …`, solo se está asegurando de trabajar en la carpeta correcta.

## 4. Opciones de `ls`

Las **opciones** cambian lo que hace un comando y empiezan con `-`. Se pueden juntar: `ls -l -a` es `ls -la`.

| Opción | Qué agrega |
|---|---|
| `ls -l` | Detalle: permisos, tamaño y fecha |
| `ls -a` | Archivos ocultos (los que empiezan con `.`) |
| `ls -h` | Tamaños legibles, junto con `-l`: `ls -lh` |
| `ls -t` | Lo más reciente primero |
| `ls -R` | También lo que hay dentro de cada carpeta |

Hay muchos archivos ocultos importantes: `.git`, `.env`, `.gitignore`.

## 5. Nombres con espacios

El espacio separa palabras. `cd Mis Documentos` falla porque la terminal entiende dos cosas: `Mis` y `Documentos`. Tres formas de resolverlo:

```bash
cd "Mis Documentos"     # comillas: la más clara
cd Mis\ Documentos      # diagonal invertida antes del espacio
cd Mis<Tab>             # escribe el inicio y deja que Tab lo complete
```

## Errores comunes

| Mensaje | Qué pasó |
|---|---|
| `no such file or directory` | No existe ahí, o está mal escrito. Mira con `ls` |
| `not a directory` | Es un archivo, no una carpeta |
| `permission denied` | No tienes permiso para entrar |

## Traduce este comando

`cd ~/proyectos/tienda && ls -la`

<details><summary>Respuesta</summary>

Entra a la carpeta `proyectos/tienda` de tu carpeta personal y, si lo logró, muestra todo su contenido con detalle, incluidos los archivos ocultos. Solo mira: no cambia nada.

</details>

`ls -lht ../logs`

<details><summary>Respuesta</summary>

Muestra la carpeta `logs`, que está junto a la carpeta actual: con detalle, tamaños legibles y lo más reciente primero.

</details>

## Kata

```bash
dojo empezar 01
```

## Autoevaluación

1. Estás en `/a/b/c`. ¿A dónde te lleva `cd ../../d`?
2. ¿Qué diferencia hay entre `cd /tmp` y `cd tmp`?
3. ¿Por qué no ves `.env` con `ls`? ¿Cómo lo ves?
4. ¿Qué hace `cd -`?

**Listo cuando:** puedes ir a cualquier carpeta y volver sin usar el ratón.

Siguiente: [02 · Crear, copiar, mover y borrar](02-crear-copiar-mover-borrar.md)
