RECURSOS PROVISIONALES — SPRITES
================================

Esta carpeta contiene solo un archivo de animaci¾n (player_frames.tres) que
define las animaciones del protagonista pero SIN texturas asignadas.

Animaciones definidas (frames sin textura, lugar para el sprite sheet real):
  - idle      (loop, 1 frame)
  - walk      (loop, 2 frames)
  - jump      (no loop, 1 frame)
  - fall      (no loop, 1 frame)
  - land      (no loop, 2 frames)

Formato esperado del sprite sheet del protagonista:
  - Un PNG con frames dispuestos en una fila (o grilla) por animaci¾n.
  - Tama±o sugerido por frame: 24x32 px (ajustar al arte final).
  - Separar por animaci¾n o usar AnimationPlayer/SpriteFrames con recortes.

Sustituir:
  - Asignar texturas reales a cada [frame] en
    res://assets/sprites/player_frames.tres, o bien
  - Reemplazar el nodo ColorRect "BodyPlaceholder" del protagonista por un
    AnimatedSprite2D con el sprite sheet definitivo.

Nota: el protagonista se ve actualmente como un rectÃngulo de color
(ColorRect) mientras no se aþadan los grÃficos pixel art. Eso es intencional:
no se simula arte profesional.
