extends CharacterBody2D
class_name Player

# ---------------------------------------------------------------------------
# Movimiento del protag­onista (solo lo necesario para el Módulo 1: El Refugio)
# ---------------------------------------------------------------------------
@export_range(0, 1000) var movement_speed: float = 200.0
@export_range(-1000, 0) var jump_velocity: float = -360.0
@export_range(0, 2000) var gravity: float = 1000.0
@export_range(1.0, 3.0) var fall_gravity_multiplier: float = 1.5
@export_range(0.0, 1.0) var air_control: float = 0.8
@export var landing_animation_duration: float = 0.15

# Nodos
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var body_placeholder: ColorRect = $BodyPlaceholder
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var interaction_area: Area2D = $InteractionArea

# Estado
enum State { IDLE, WALK, JUMP, FALL, LAND }
var state: State = State.IDLE
var facing_right: bool = true
var _on_floor: bool = false
var _input_direction: float = 0.0
var _land_timer: float = 0.0

# Interactable actual dentro del ·rea de interacci¾n
var current_interactable: Object = null

# Se~ales
signal interaction_available(interactable: Object)
signal interaction_unavailable(interactable: Object)
signal landed

func _ready() -> void:
	interaction_area.area_entered.connect(_on_interaction_area_entered)
	interaction_area.area_exited.connect(_on_interaction_area_exited)
	animated_sprite.animation_finished.connect(_on_animation_finished)

func _physics_process(delta: float) -> void:
	var was_on_floor: bool = _on_floor
	_on_floor = is_on_floor()

	# Detecci¾n de aterrizaje
	if _on_floor and not was_on_floor:
		_land_timer = landing_animation_duration
		emit_signal("landed")

	# Gravedad
	if not _on_floor:
		var gravity_scale: float = 1.0
		if velocity.y > 0:
			gravity_scale = fall_gravity_multiplier
		velocity.y += gravity * delta * gravity_scale

	# Entrada horizontal (Input Map: move_left / move_right)
	_input_direction = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")

	if _input_direction != 0:
		facing_right = _input_direction > 0
		animated_sprite.flip_h = not facing_right

	var target_velocity_x: float = _input_direction * movement_speed
	var acceleration: float = movement_speed * 8.0
	if not _on_floor:
		acceleration *= air_control
	velocity.x = move_toward(velocity.x, target_velocity_x, acceleration * delta)

	# Salto (Input Map: jump)
	if Input.is_action_just_pressed("jump") and _on_floor:
		velocity.y = jump_velocity

	velocity = move_and_slide()
	_update_animation(delta)

func _update_animation(delta: float) -> void:
	var previous_state: State = state

	if _on_floor:
		if _land_timer > 0:
			_land_timer -= delta
			state = State.LAND
		elif _input_direction != 0:
			state = State.WALK
		else:
			state = State.IDLE
	else:
		if velocity.y < 0:
			state = State.JUMP
		else:
			state = State.FALL

	if state != previous_state:
		_play_state_animation(state)

func _play_state_animation(state: State) -> void:
	match state:
		State.IDLE:
			animated_sprite.play("idle")
		State.WALK:
			animated_sprite.play("walk")
		State.JUMP:
			animated_sprite.play("jump")
		State.FALL:
			animated_sprite.play("fall")
		State.LAND:
			animated_sprite.play("land")

func _on_animation_finished() -> void:
	if state == State.LAND:
		state = State.IDLE
		_play_state_animation(State.IDLE)

func _on_interaction_area_entered(area: Area2D) -> void:
	if area.is_in_group("interactable"):
		current_interactable = area
		emit_signal("interaction_available", area)

func _on_interaction_area_exited(area: Area2D) -> void:
	if area.is_in_group("interactable") and current_interactable == area:
		current_interactable = null
		emit_signal("interaction_unavailable", area)

# Ejecutar la interacci¾n del interactable actual (llamado por Main al presionar E)
func interact_current() -> void:
	if current_interactable and current_interactable.has_method("interact"):
		var interactable: Interactable = current_interactable
		interactable.interact(self)
