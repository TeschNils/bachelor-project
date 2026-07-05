extends CanvasLayer

func _ready() -> void:
	hide()
	InteractionManager.show_ai_interface_requested.connect(_on_show_ai_interface_requested)
	InteractionManager.disable_crt_shader.connect(_on_disable_crt_shader)

func _on_show_ai_interface_requested(_pseudo = null):
	show()

func _on_disable_crt_shader():
	hide()
