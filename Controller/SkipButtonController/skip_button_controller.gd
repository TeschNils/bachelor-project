extends CanvasLayer

@export var skip_button: TextureButton

var boost_texture_normal = preload("res://Assets/UI/Panels/Boost_Button_Normal.png")
var boost_texture_pressed = preload("res://Assets/UI/Panels/Boost_Button_Pressed.png")
var skip_texture_normal = preload("res://icon.svg")
var skip_texture_pressed = preload("res://icon.svg")

var current_scene: String = ""

func _ready() -> void:
	hide()
	InteractionManager.skip_button_requested.connect(_on_skip_button_requested)
	InteractionManager.module_placed.connect(_on_module_placed)

func _on_skip_button_requested(context: String):
	current_scene = context
	match context:
		"tutorial":
			skip_button.texture_normal = skip_texture_normal
			skip_button.texture_hover = skip_texture_pressed
			skip_button.texture_pressed = skip_texture_pressed
		"serverroom":
			skip_button.texture_normal = boost_texture_normal
			skip_button.texture_hover = boost_texture_pressed
			skip_button.texture_pressed = boost_texture_pressed
	show()

func _on_texture_button_pressed() -> void:
	InteractionManager.skip_button_pressed.emit(current_scene)
	hide()

func _on_module_placed():
	hide()
