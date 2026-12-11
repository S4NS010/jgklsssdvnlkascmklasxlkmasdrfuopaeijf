# El Reino Que Olvidó a Dios — Módulo 1: El Refugio

Proyecto Godot 4.7 — Metroidvania 2D de fantasía oscura, pixel art.
Este módulo es exclusivamente la primera área jugable: **El Refugio**, la cueva
abandonada donde despierta el protagonista. Duración estimada 5–10 minutos.

## Estructura del proyecto

```
res://
├── project.godot                # Configuración del proyecto (640x360, filtro nearest)
├── README.md                    # Este archivo
├── assets/
│   ├── sprites/
│   │   ├── player_frames.tres   # SpriteFrames (animaciones sin textura definitiva)
│   │   └── README_placeholder.txt
│   ├── backgrounds/             # (vacío) capas de fondo definitivas
│   ├── audio/                   # (vacío) SFX y música del módulo
│   ├── fonts/                   # (vacío) fuentes
│   └── effects/                 # (vacío) partículas/efectos
├── scenes/
│   ├── main.tscn                # Orquestador (intro → juego → transición → título)
│   ├── player/
│   │   └── player.tscn          # Protagonista (CharacterBody2D)
│   ├── levels/
│   │   └── refuge/
│   │       └── refuge.tscn      # Cueva: suelo, plataformas, agua, inscripción, salida
│   ├── interactions/            # (vacío base lógica en scripts/)
│   └── ui/
│       └── hud.tscn             # Indicador de interacción y panel de diálogo
├── scripts/
│   ├── player/
│   │   └── player.gd            # Movimiento, colisiones, animaciones, orientación
│   ├── interactions/
│   │   ├── interactable.gd      # Base de objetos interactuables (tecla E)
│   │   └── inscription.gd       # Inscripción antigua ("Que nadie vuelva a encontrarme")
│   ├── systems/
│   │   └── main.gd              # Estados INTRO / PLAYING / TRANSITIONING / TITLE
│   └── ui/
│       └── hud.gd               # UI mínima: indicador E + diálogo
└── resources/                   # (vacío) recursos adicionales
```

## Cómo ejecutar el juego

1. Instalar **Godot 4.7** (o superior de la rama 4.x).
2. Abrir Godot y seleccionar "Importar / Abrir proyecto", eligiendo la carpeta
   que contiene `project.godot`.
3. Presionar **Ejecutar proyecto** (F5) o ejecutar desde terminal:

   ```bash
   godot --path .
   ```

4. La escena principal es `res://scenes/main.tscn` (configurada en
   `project.godot` como `run/main_scene`).

## Controles

| Acción | Tecla | Notas |
|--------|-------|-------|
| Mover izquierda | A / Flecha izquierda | Input Map: `move_left` |
| Mover derecha | D / Flecha derecha | Input Map: `move_right` |
| Saltar | W / Espacio | Input Map: `jump` |
| Interactuar | E | Input Map: `interact` (cerca de un interactable) |

Los controles son configurables desde **Proyecto → Ajustes del proyecto → Mapa de entrada**.

## Sistemas implementados

1. **Protagonista** (`scripts/player/player.gd`)
   - Movimiento lateral con aceleración y desaceleración suaves.
   - Salto, gravedad consistente y control aéreo moderado.
   - Orientación automática según dirección de movimiento (`flip_h`).
   - Colisiones fiables mediante `CharacterBody2D` + `CollisionShape2D` y `move_and_slide()`.
   - Detección de suelo (`is_on_floor()`).
   - Máquina de estados de animación: `IDLE`, `WALK`, `JUMP`, `FALL`, `LAND`, cambiando según el estado real del personaje.
   - Área de interacción frontal que detecta objetos del grupo `"interactable"`.

2. **Sistema de interacción** (`scripts/interactions/`)
   - `Interactable`: base reutilizable (Area2D, grupo `"interactable"`, señal `interacted`).
   - `Inscription`: muestra su texto mediante señal `show_inscription` (sin acoplar a la UI).
   - Tecla **E** para interactuar; indicador visual contextual en el HUD.

3. **Nivel "El Refugio"** (`scenes/levels/refuge/refuge.tscn`)
   - Suelo, plataformas flotantes, estanque de agua.
   - Capas de fondo con `ParallaxBackground` / `ParallaxLayer` para sensación de profundidad.
   - Inscripción antigua interactuable.
   - Salida de la cueva que activa la transición final.

4. **Intro y transición** (`scripts/systems/main.gd`)
   - Pantalla negra → fade in que revela la cueva y al protagonista.
   - Pausa breve (atmósfera) antes de entregar el control.
   - Al llegar a la salida: fade a negro → pantalla de título "EL REINO QUE OLVIDÓ A DIOS".
   - Estados: INTRO → PLAYING → TRANSITIONING → TITLE → FINISHED.

5. **UI** (`scripts/ui/hud.gd`, `scenes/ui/hud.tscn`)
   - Indicador contextual "E Interactuar" cuando hay un interactable cerca.
   - Panel de diálogo para la inscripción.

## Recursos provisionales

- El protagonista se representa actualmente con un **ColorRect** (rectángulo de color) como cuerpo temporal y un `AnimatedSprite2D` sin texturas asignadas.
- No se incluyen sprites de pixel art reales, audio ni fuentes. Todo se marca claramente como placeholder.
- **Qué debe sustituirse después:**
  - `assets/sprites/player_frames.tres`: asignar texturas reales a los frames de cada animación.
  - Añadir sprite sheets del protagonista (armadura gótica, cabello blanco, ojos rojos, capa, espada con energía azul).
  - Añadir fondos de cueva, velas, símbolos, altar y efectos de iluminación localizada.
  - Añadir audio: gotas de agua, viento lejano, ecos (introducción).

## Problemas conocidos

- Sin texturas de sprite sheet: el `AnimatedSprite2D` reproduce las animaciones pero no muestra imagen; el cuerpo visible es el `ColorRect` provisional.
- No hay partículas, luces dinámicas ni paleta de colores definitiva aplicada a los placeholders.
- El módulo no incluye combate, jefes, inventario, progresión global ni NPC (fuera del alcance del Módulo 1 por diseño).

## Qué debería desarrollarse en el siguiente módulo

- Sistema de combate base (ataque ligero/pesado, detección de impactos) — dejar la estructura modular ya preparada pero no vacía.
- Esquiva.
- Primera habilidad de progresión que desbloquee acceso a la siguiente región.
- Segunda región del reino (fuera del alcance de este módulo).
- Música y SFX definitivos.
- Reemplazar placeholders por arte pixel art final.

## Criterios de finalización del Módulo 1

- El proyecto abre correctamente.
- La escena principal carga sin errores.
- El protagonista aparece y se mueve.
- Salto y colisiones funcionan.
- Las animaciones cambian según el estado.
- La interacción con la inscripción (tecla E) funciona.
- La introducción se reproduce correctamente.
- La cueva es explorable.
- La salida y la transición final funcionan.
- No hay errores críticos en la consola de Godot.
