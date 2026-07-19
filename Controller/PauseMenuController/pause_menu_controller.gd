class_name PauseMenuController extends Node

@export var pause_menu: CanvasLayer

@onready var continue_button: TextureButton = pause_menu.get_node("MarginContainer/VBoxContainer2/VBoxContainer/ContinueButton")
@onready var main_menu_button: TextureButton = pause_menu.get_node("MarginContainer/VBoxContainer2/VBoxContainer/MainMenuButton")

func _ready() -> void:
	pause_menu.hide()
	InteractionManager.show_pause_menu_requested.connect(_on_show_pause_menu_requested)
	continue_button.pressed.connect(_on_continue_button_pressed)
	main_menu_button.pressed.connect(_on_main_menu_button_pressed)
	main_menu_button.mouse_entered.connect(_on_main_menu_button_mouse_entered)
	main_menu_button.mouse_exited.connect(_on_main_menu_button_mouse_exited)

func _on_show_pause_menu_requested():
	GameState.show_pause_menu = true
	pause_menu.show()

func _on_continue_button_pressed() -> void:
	GameState.show_pause_menu = false
	pause_menu.hide()

func _on_main_menu_button_pressed():
	GameState.show_pause_menu = false
	pause_menu.hide()
	InteractionManager.main_menu_button_pressed.emit()

func _on_main_menu_button_mouse_entered():
	main_menu_button.get_node("RichTextLabel").add_theme_color_override("default_color", Color(1.0, 1.0, 1.0, 1.0))

func _on_main_menu_button_mouse_exited():
	main_menu_button.get_node("RichTextLabel").add_theme_color_override("default_color", Color(0.298, 0.114, 0.082, 1.0))
