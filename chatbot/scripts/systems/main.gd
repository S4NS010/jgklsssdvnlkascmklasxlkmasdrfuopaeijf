extends Node
class_name Main

# Orquestador del M¾dulo 1: El Refugio.
# Controla la secuencia: INTRO -> JUGANDO -> TRANSICION -> TITULO -> FINALIZADO.
# No hay autoloads innecesarios: todo vive en esta escena.

@onready var player: Player = $Player
@onready var hud: HUD = $HUD
@onready var fade: ColorRect = $Fade

@export var fade_duration: float = 1.0
@export var intro_hold_duration: float = 1.0

enum GameState { INTRO, PLAYING, TRANSITIONING, TITLE, FINISHED }
var game_state: GameState = GameState.INTRO

var _current_interactable: Object = null

func _ready() -> void:
	# Se~ales del jugador (no hay referencias frßgiles a nodos de nivel)
	player.interaction_available.connect(_on_interaction_available)
	player.interaction_unavailable.connect(_on_interaction_unavailable)

	# Inscripci¾n: se busca por grupo y se conecta su se~al de dißlogo
	var inscription: Object = get_tree().get_first_node_in_group("inscription")
	if inscription:
		inscription.show_inscription.connect(_on_show_inscription)

	# Salida: al entrar el jugador, iniciar transici¾n final
	var exit_node: Object = get_tree().get_first_node_in_group("exit")
	if exit_node:
		exit_node.body_entered.connect(_on_exit_entered)

	# Pantalla negra inicial
	fade.modulate = Color.BLACK
	_start_intro()

func _process(delta: float) -> void:
	match game_state:
		GameState.PLAYING:
			# Interacci¾n con E (Input Map: interact)
			if Input.is_action_just_pressed("interact") and _current_interactable:
				if _current_interactable.has_method("interact"):
					var interactable: Interactable = _current_interactable
					interactable.interact(player)
		GameState.TITLE:
			# La pantalla de tĒtulo se muestra hasta que el jugador cierra el juego.
			pass
		_:
			pass

func _on_interaction_available(interactable: Object) -> void:
	_current_interactable = interactable
	var text: String = interactable.get_interaction_text() if interactable.has_method("get_interaction_text") else "Interactuar"
	hud.show_interaction_indicator(text)

func _on_interaction_unavailable(interactable: Object) -> void:
	if _current_interactable == interactable:
		_current_interactable = null
	hud.hide_interaction_indicator()

func _on_show_inscription(text: String, title: String) -> void:
	hud.show_dialog(title, text)

func _on_exit_entered(_body: Node2D) -> void:
	start_exit_transition()

# ---------------------------------------------------------------------------
# Introducci¾n
# ---------------------------------------------------------------------------
func _start_intro() -> void:
	game_state = GameState.INTRO
	player.set_physics_process(false)
	animated_sprite_pause_player()

	# Fade in: de negro a transparente para revelar la cueva y al protagonista
	_tween_fade(fade, 1.0, 0.0, fade_duration, "_on_intro_fade_in_done")

func animated_sprite_pause_player() -> void:
	if player.animated_sprite:
		player.animated_sprite.stop()
		player.animated_sprite.frame = 0

func _on_intro_fade_in_done() -> void:
	# Pausa breve (atmosfera) antes de entregar el control
	var t := get_tree().create_timer(intro_hold_duration)
	t.timeout.connect(func() -> void:
		_on_intro_hold_done()
	)

func _on_intro_hold_done() -> void:
	# El protagonista se levanta y el jugador recupera el control
	game_state = GameState.PLAYING
	player.set_physics_process(true)
	player.animated_sprite.play("idle")

# ---------------------------------------------------------------------------
# Salida y transici¾n final
# ---------------------------------------------------------------------------
func start_exit_transition() -> void:
	if game_state == GameState.TRANSITIONING or game_state == GameState.TITLE:
		return
	game_state = GameState.TRANSITIONING
	player.set_physics_process(false)
	_tween_fade(fade, 0.0, 1.0, fade_duration, "_on_exit_fade_done")

func _on_exit_fade_done() -> void:
	# Pantalla de tĒtulo: "EL REINO QUE OLVIDÆ A DIOS"
	game_state = GameState.TITLE
	hud.show_dialog("EL REINO QUE OLVIDÆ A DIOS", "MÛdulo 1 — El Refugio")

# Helper: tween de opacidad del fade
func _tween_fade(target: ColorRect, from: float, to: float, duration: float, callback_name: String) -> void:
	var tween: Tween = create_tween()
	tween.tween_property(target, "modulate:a", to, duration)
	tween.tween_callback(func(): call_deferred("_emit_callback", callback_name))
	tween.play()

func _emit_callback(name: String) -> void:
	call_deferred(name)
