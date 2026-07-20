class_name MainMenuController extends Node

@export var play_button: TextureButton
@export var quit_game_button: TextureButton

func _ready() -> void:
	if OS.get_name() == "macOC" or OS.get_name() == "Web":
		quit_game_button.hide()
	play_button.pressed.connect(_on_play_button_pressed)
	quit_game_button.pressed.connect(_on_quit_game_button_pressed)
	quit_game_button.mouse_entered.connect(_on_quit_game_button_mouse_entered)
	quit_game_button.mouse_exited.connect(_on_quit_game_button_mouse_exited)

func _on_play_button_pressed() -> void:
	GameState.next_scene_requested.emit()

func _on_quit_game_button_pressed():
	get_tree().quit()

func _on_quit_game_button_mouse_entered():
	quit_game_button.get_node("RichTextLabel").add_theme_color_override("default_color", Color(1.0, 1.0, 1.0, 1.0))

func _on_quit_game_button_mouse_exited():
	quit_game_button.get_node("RichTextLabel").add_theme_color_override("default_color", Color(0.298, 0.114, 0.082, 1.0))
