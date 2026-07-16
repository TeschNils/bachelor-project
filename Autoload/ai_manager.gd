extends Node

var current_instruction: Dictionary = {
	"task": {},
	"format": "",
	"modules": 0
}
var current_server_modules: Dictionary = {
	"text": 0,
	"image": 0,
	"video": 0
}
var current_held_module: String = ""

signal tasklist_with_prompts_requested(dict: Dictionary[String, Array])
signal ai_instructions_requested(format: String, dict: Dictionary)
signal update_module_count_requested(format: String, count: int)
signal enable_buzzer_requested
signal show_generated_instruction_requested(interface: String)
signal remove_task_requested(key: String)
signal reset_current_server_modules

func _ready() -> void:
	InteractionManager.reset_game_requested.connect(_on_reset_game_requested)
	self.ai_instructions_requested.connect(_on_ai_instructions_requested)
	self.update_module_count_requested.connect(_update_module_count)
	self.reset_current_server_modules.connect(_on_reset_current_server_modules)

func _on_reset_game_requested():
	current_instruction = {
		"task": {},
		"format": "",
		"modules": 0
	}
	current_server_modules = {
		"text": 0,
		"image": 0,
		"video": 0
	}
	current_held_module = ""

func get_task_key():
	var sub_dict = current_instruction["task"]
	return sub_dict.keys()[0]

func get_task_value():
	var sub_dict = current_instruction["task"]
	return sub_dict.values()[0]

func get_format():
	return current_instruction["format"]

func get_modules():
	return current_instruction["modules"]

func _update_module_count(format: String, count: int):
	current_server_modules[format] += count
	print(current_server_modules)							#NOTE

func _on_ai_instructions_requested(format: String, dict: Dictionary):
	current_instruction["format"] = format
	current_instruction["task"] = dict
	match format:
		"text":
			current_instruction["modules"] = 2
		"image":
			current_instruction["modules"] = 3
		"video":
			current_instruction["modules"] = 3

func _on_reset_current_server_modules():
	for key in current_server_modules:
		current_server_modules[key] = 0
