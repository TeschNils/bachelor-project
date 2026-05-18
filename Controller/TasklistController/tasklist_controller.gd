class_name TasklistController extends Node

@onready var task_item = preload("res://UI/task_item.tscn")
@onready var checkbox_checked = preload("res://Assets/UI/Icons/checkbox_checked.svg")
@export var task_list: PanelContainer
var list_with_taskitems

func _ready() -> void:
	InteractionManager.instantiate_task_requested.connect(_instantiate_task)
	InteractionManager.cross_out_task_requested.connect(_cross_out_task)
	InteractionManager.remove_task_requested.connect(_remove_task)
	AIManager.tasklist_with_prompts_requested.emit(task_dict)
	list_with_taskitems = task_list.get_node("MarginContainer/VBoxContainer/TaskListItems")
	_fill_tasklist()

var task_dict: Dictionary[String, Array] = {
	"Shower": ["Take a shower", "take a shower"],
	"Dresser": ["Get dressed", "get dressed properly"],
	"Dishwasher": ["Turn on the dishwasher", "turn on the dishwasher"],
	"Kettle": ["Boil some water", "boil some water"]
}

func _fill_tasklist():
	for key in task_dict:
		_instantiate_task(key)

func _instantiate_task(key: String, index: int = -1):
	var instance = task_item.instantiate()
	var instance_label = instance.get_node("MarginContainer/HBoxContainer/Control/TaskLabel")
	var text = task_dict[key.replace(" ", "")]
	instance.name = key.replace(" ", "")
	instance_label.text = text[0]
	list_with_taskitems.add_child(instance)
	var instantiated_task = list_with_taskitems.get_node(key.replace(" ",""))
	list_with_taskitems.move_child(instantiated_task, index)

func _cross_out_task(key: String):
	var instance = list_with_taskitems.get_node(key.replace(" ", ""))
	var instance_label = instance.get_node("MarginContainer/HBoxContainer/Control/TaskLabel")
	var instance_icon = instance.get_node("MarginContainer/HBoxContainer/AspectRatioContainer/CheckBox")
	var current_text = instance_label.text
	var new_text = "[s]" + current_text + "[/s]"
	instance_label.text = new_text
	instance_icon.texture = checkbox_checked
	InteractionManager.task_crossed_out.emit(key)

func _remove_task(key: String):
	var instance = list_with_taskitems.get_node(key.replace(" ", ""))
	instance.queue_free()
