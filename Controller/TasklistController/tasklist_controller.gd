class_name TasklistController extends Node

@onready var task_item = preload("res://UI/task_item.tscn")
@onready var checkbox_checked = preload("res://Assets/UI/Icons/checkbox_checked.svg")
@export var task_list: PanelContainer

func _ready() -> void:
	InteractionManager.instantiate_task_requested.connect(_instantiate_task)
	InteractionManager.cross_out_task_requested.connect(_cross_out_task)
	InteractionManager.remove_task_requested.connect(_remove_task)
	AIManager.tasklist_with_prompts_requested.emit(task_dict)

var task_dict: Dictionary[String, Array] = {
	"Shower": ["Take a shower", "take a shower"],
	"Dresser": ["Get dressed", "get dressed properly"],
	"Dishwasher": ["Turn on the dishwasher", "turn on the dishwasher"],
	"Kettle": ["Boil some water", "boil some water"]
}

func _instantiate_task(key: String, index: int = -1):
	var instance = task_item.instantiate()
	var instance_label = instance.get_node("MarginContainer/HBoxContainer/Control/TaskLabel")
	var text = task_dict[key.replace(" ", "")]
	instance.name = key.replace(" ", "")
	instance_label.text = text
	task_list.add_child(instance)
	var instantiated_task = task_list.get_node(key.replace(" ",""))
	task_list.move_child(instantiated_task, index)

func _cross_out_task(key: String):
	var instance = task_list.get_node(key.replace(" ", ""))
	var instance_label = instance.get_node("MarginContainer/HBoxContainer/Control/TaskLabel")
	var instance_icon = instance.get_node("MarginContainer/HBoxContainer/AspectRatioContainer/CheckBox")
	var current_text = instance_label.text
	var new_text = "[s]" + current_text + "[/s]"
	instance_label.text = new_text
	instance_icon.texture = checkbox_checked

func _remove_task(key: String):
	var instance = task_list.get_node(key.replace(" ", ""))
	instance.queue_free()
