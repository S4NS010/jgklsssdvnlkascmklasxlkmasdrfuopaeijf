extends Interactable
class_name Inscription

# Inscripci¾n antigua del refugio.
# Texto: "Que nadie vuelva a encontrarme."
# No se explica quiķn la escribi¾ ni por quķ (regla del m¾dulo 1).

@export var inscription_text: String = "Que nadie vuelva a encontrarme."
@export var dialog_title: String = "Inscripci¾n antigua"

# Se~al para que la UI muestre el dißlogo (evita acoplar esta escena a la UI).
signal show_inscription(text: String, title: String)

func interact(interactor: Object) -> void:
	super(interactor)
	emit_signal("show_inscription", inscription_text, dialog_title)
