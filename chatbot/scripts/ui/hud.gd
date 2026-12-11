extends CanvasLayer
class_name HUD

# Interfaz de usuario mÌnima del M¾dulo 1:
# - Indicador contextual de interacci¾n (tecla E)
# - Panel de dißlogo para la inscripci¾n

@onready var interaction_indicator: Control = $InteractionIndicator
@onready var interaction_label: Label = $InteractionIndicator/InteractionLabel
@onready var dialog_panel: Control = $DialogPanel
@onready var dialog_title_label: Label = $DialogPanel/TitleLabel
@onready var dialog_label: Label = $DialogPanel/DialogLabel

func _ready() -> void:
	interaction_indicator.hide()
	dialog_panel.hide()

func show_interaction_indicator(text: String) -> void:
	interaction_indicator.show()
	interaction_label.text = text

func hide_interaction_indicator() -> void:
	interaction_indicator.hide()

func show_dialog(title: String, text: String) -> void:
	dialog_title_label.text = title
	dialog_label.text = text
	dialog_panel.show()

func hide_dialog() -> void:
	dialog_panel.hide()
