class_name TasklistController extends Node

@onready var task_item = preload("res://UI/task_item.tscn")
@onready var checkbox_checked = preload("res://Assets/UI/Icons/Checkbox_Checked.png")
@export var task_list: PanelContainer
var list_with_taskitems: VBoxContainer

var main_dict: Dictionary[String, Array] = {
	"Toaster": ["Toast bread for breakfast", "toast bread for breakfast"],
	"Washingmachine": ["Wash the dirty laundry", "wash dirty laundry"],
	"DryingRack": ["Hang up the wet laundry to dry", "hang up wet laundry to dry"],
	"Dishwasher": ["Load the dirty dishes and turn on the dishwasher", "load and turn on a dishwasher"],
	"Cupboard": ["Empty the dishwasher and put the clean dishes into the cupboard", "put dishes into a cupboard"],
	"Plant": ["Water the ponytail palm in the living room", "water a ponytail palm"]
}

var tutorial_dict: Dictionary[String, Array] = {
	"Dresser": ["Get dressed"],
	"ToyBox": ["Put the toys in the toybox"],
	"Bookshelf": ["Put books back on the shelf"],
	"DrawingTable": ["Put the chair back up"]
}

func _ready() -> void:
	InteractionManager.instantiate_task_requested.connect(_instantiate_task)
	InteractionManager.cross_out_task_requested.connect(_cross_out_task)
	InteractionManager.remove_task_requested.connect(_remove_task)
	InteractionManager.fill_tasklist_requested.connect(_on_fill_tasklist_requested)
	InteractionManager.reset_game_requested.connect(_on_reset_game_requested)
	AIManager.tasklist_with_prompts_requested.emit(main_dict)
	list_with_taskitems = task_list.get_node("MarginContainer/VBoxContainer/TaskListItems")

func _on_reset_game_requested():
	AIManager.tasklist_with_prompts_requested.emit(main_dict)

func _on_fill_tasklist_requested(tasklist: String):
	if list_with_taskitems.get_children().size() != 0:
		_remove_all_tasks()
	match tasklist:
		"Tutorial":
			for key in tutorial_dict:
				_instantiate_task(key, tasklist)
		"Main":
			for key in main_dict:
				_instantiate_task(key, tasklist)

func _instantiate_task(key: String, list: String, index: int = -1):
	var instance = task_item.instantiate()
	var instance_label = instance.get_node("MarginContainer/HBoxContainer/Control/TaskLabel")
	var instance_texture_container: TextureMarginContainer = instance.get_node("MarginContainer")
	var text
	match list:
		"Tutorial":
			text = tutorial_dict[key.replace(" ", "")]
		"Main":
			text = main_dict[key.replace(" ", "")]
	instance.name = key.replace(" ", "")
	instance_label.text = text[0]

	list_with_taskitems.add_child(instance)
	var instantiated_task = list_with_taskitems.get_node(key.replace(" ",""))
	list_with_taskitems.move_child(instantiated_task, index)
	
	await get_tree().process_frame
	
	if instance_texture_container.get_combined_minimum_size().y >= 96 and instance_texture_container.get_combined_minimum_size().y < 132:
		instance_texture_container.texture = load("res://Assets/UI/Panels/Task_Item_Panel00.png")
	elif instance_texture_container.get_combined_minimum_size().y >= 132:
		instance_texture_container.texture = load("res://Assets/UI/Panels/Task_Item_Panel01.png")

func _cross_out_task(key: String):
	await get_tree().create_timer(0.6).timeout
	InteractionManager.show_tasklist_interface_requested.emit()
	await get_tree().create_timer(1).timeout
	var instance = list_with_taskitems.get_node(key.replace(" ", ""))
	if instance != null:
		var instance_label = instance.get_node("MarginContainer/HBoxContainer/Control/TaskLabel")
		var instance_icon = instance.get_node("MarginContainer/HBoxContainer/AspectRatioContainer/CheckBox")
		var current_text = instance_label.text
		var new_text = "[s]" + current_text + "[/s]"
		instance_label.text = new_text
		instance_icon.texture = checkbox_checked
		InteractionManager.task_crossed_out.emit(key.replace(" ", ""))
		InteractionManager.interaction_ended.emit(key.replace(" ", ""))

func _remove_task(key: String):
	var instance = list_with_taskitems.get_node(key.replace(" ", ""))
	instance.queue_free()

func _remove_all_tasks():
	for task in list_with_taskitems.get_children():
		task.queue_free()
