class_name TaskListInterfaceController extends Node

@onready var close_button = tasklist_interface.get_node("MarginContainer/VBoxContainer/HBoxContainer/Button")

@export var tasklist_interface: CanvasLayer

func _ready() -> void:
	InteractionManager.show_tasklist_interface_requested.connect(_on_show_tasklist_interface_requested)
	InteractionManager.hide_tasklist_interface_requested.connect(_on_hide_tasklist_interface_requested)
	close_button.pressed.connect(_on_close_button_pressed)
	_on_hide_tasklist_interface_requested()

func _on_show_tasklist_interface_requested():
	tasklist_interface.show()

func _on_hide_tasklist_interface_requested():
	tasklist_interface.hide()

func _on_close_button_pressed():
	InteractionManager.hide_tasklist_interface_requested.emit()
