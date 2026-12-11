extends Area2D
class_name Interactable

# Base para cualquier objeto con el que el jugador pueda interactuar (tecla E).
# Reutilizable y se~alizada: no hay referencias frßgiles a nodos concretos.

@export var interaction_text: String = "Interactuar"
@export var enabled: bool = true

signal interacted(interactor: Object)

func _ready() -> void:
	add_to_group("interactable")
	set_physics_process(enabled)
	monitoring = enabled

# Ejecutar la interacci¾n. Las subclases sobrescriben este mÚtodo.
func interact(interactor: Object) -> void:
	if not enabled:
		return
	emit_signal("interacted", interactor)

func get_interaction_text() -> String:
	return interaction_text

func set_enabled(value: bool) -> void:
	enabled = value
	set_physics_process(enabled)
	monitoring = enabled
