class_name AIInterfaceController extends Node

@export var ai_interface: CanvasLayer

@onready var si_container = ai_interface.get_node("MarginContainer/SelectionInstructionContainer")
@onready var task_text_label = ai_interface.get_node("MarginContainer/SelectionInstructionContainer/MarginContainer/TaskSelection/HBoxContainer/PanelContainer/MarginContainer/TaskRichText")
@onready var button_q = ai_interface.get_node("MarginContainer/SelectionInstructionContainer/MarginContainer/TaskSelection/HBoxContainer/QButton/TextureButton")
@onready var button_r = ai_interface.get_node("MarginContainer/SelectionInstructionContainer/MarginContainer/TaskSelection/HBoxContainer/RButton/TextureButton")
@onready var button_text = ai_interface.get_node("MarginContainer/SelectionInstructionContainer/HBoxContainer/ButtonText")
@onready var button_image = ai_interface.get_node("MarginContainer/SelectionInstructionContainer/HBoxContainer/ButtonImage")
@onready var button_video = ai_interface.get_node("MarginContainer/SelectionInstructionContainer/HBoxContainer/ButtonVideo")

@onready var gi_container = ai_interface.get_node("MarginContainer/GeneratedInstructionContainer")
@onready var gi_headline = ai_interface.get_node("MarginContainer/GeneratedInstructionContainer/GeneratedInstructionHeadlineContainer/MarginContainer/GeneratedInstructionHeadline")
@onready var gi_image = ai_interface.get_node("MarginContainer/GeneratedInstructionContainer/GeneratedInstructionImageContainer/GeneratedInstructionImage")
@onready var gi_video = ai_interface.get_node("MarginContainer/GeneratedInstructionContainer/GeneratedInstructionImageContainer/HBoxContainer/GeneratedInstructionVideo")
@onready var gi_button = ai_interface.get_node("MarginContainer/GeneratedInstructionContainer/ReadInstructionButton")

var tasklist_with_prompts: Dictionary[String, String] = {}
var instruction_images: Dictionary = {
	"Toaster": {
		"text": preload("res://Assets/UI/Icons/Output_Text/Output_Text_Toaster.png"),
		"image": preload("res://Assets/UI/Icons/Output_Image/Output_Image_Toaster.png"),
		"video": preload("res://Assets/UI/Icons/Output_Video/Output_Video_Toaster.ogv")
	},
	"Washingmachine": {
		"text": preload("res://Assets/UI/Icons/Output_Text/Output_Text_Washingmachine.png"),
		"image": preload("res://Assets/UI/Icons/Output_Image/Output_Image_Washingmachine.png"),
		"video": preload("res://Assets/UI/Icons/Output_Video/Output_Video_Washingmachine.ogv")
	},
	"DryingRack": {
		"text": preload("res://Assets/UI/Icons/Output_Text/Output_Text_DryingRack.png"),
		"image": preload("res://Assets/UI/Icons/Output_Image/Output_Image_DryingRack.png"),
		"video": preload("res://Assets/UI/Icons/Output_Video/Output_Video_DryingRack.ogv")
	},
	"Dishwasher": {
		"text": preload("res://Assets/UI/Icons/Output_Text/Output_Text_Dishwasher.png"),
		"image": preload("res://Assets/UI/Icons/Output_Image/Output_Image_Dishwasher.png"),
		"video": preload("res://Assets/UI/Icons/Output_Video/Output_Video_Dishwasher.ogv")
	},
	"Cupboard": {
		"text": preload("res://Assets/UI/Icons/Output_Text/Output_Text_Cupboard.png"),
		"image": preload("res://Assets/UI/Icons/Output_Image/Output_Image_Cupboard.png"),
		"video": preload("res://Assets/UI/Icons/Output_Video/Output_Video_Cupboard.ogv")
	},
	"Plant": {
		"text": preload("res://Assets/UI/Icons/Output_Text/Output_Text_PonytailPalm.png"),
		"image": preload("res://Assets/UI/Icons/Output_Image/Output_Image_PonytailPalm.png"),
		"video": preload("res://Assets/UI/Icons/Output_Video/Output_Video_PonytailPalm.ogv")
	}
}
var current_task: int = 0

func _ready() -> void:
	_on_hide_ai_interface_requested()
	AIManager.tasklist_with_prompts_requested.connect(_set_tasklist_with_prompts)
	await AIManager.tasklist_with_prompts_requested
	button_q.pressed.connect(_button_q_pressed)
	button_r.pressed.connect(_button_r_pressed)
	button_text.pressed.connect(_button_text_pressed)
	button_image.pressed.connect(_button_image_pressed)
	button_video.pressed.connect(_button_video_pressed)
	gi_button.pressed.connect(_on_gi_button_pressed)
	AIManager.remove_task_requested.connect(_on_remove_task_requested)
	InteractionManager.show_ai_interface_requested.connect(_on_show_ai_interface_requested)
	InteractionManager.hide_ai_interface_requested.connect(_on_hide_ai_interface_requested)
	InteractionManager.reset_game_requested.connect(_on_reset_game_requested)

func _on_reset_game_requested():
	tasklist_with_prompts = {}
	current_task = 0
	_on_hide_ai_interface_requested()
	var new_tasklist: Dictionary[String, Array] = {
		"Toaster": ["Toast bread for breakfast", "toast bread for breakfast"],
		"Washingmachine": ["Wash the dirty laundry", "wash dirty laundry"],
		"DryingRack": ["Hang up the wet laundry to dry", "hang up wet laundry to dry"],
		"Dishwasher": ["Load the dirty dishes and turn on the dishwasher", "load and turn on a dishwasher"],
		"Cupboard": ["Empty the dishwasher and put the clean dishes into the cupboard", "put dishes into a cupboard"],
		"Plant": ["Water the ponytail palm in the living room", "water a ponytail palm"]
	}
	_set_tasklist_with_prompts(new_tasklist)

func _on_show_ai_interface_requested(interface: String = "default"):
	match interface:
		"default":
			gi_container.hide()
			si_container.show()
			_set_task_text(tasklist_with_prompts.values()[current_task])
		"generated":
			si_container.hide()
			gi_container.show()
			_set_generated_instruction()
	InteractionManager.hide_game_hud_requested.emit()
	InteractionManager.disable_apartment_process_requested.emit()
	ai_interface.show()

func _on_hide_ai_interface_requested():
	ai_interface.hide()
	if SceneManager.scene_root != null:
		InteractionManager.enabale_apartment_process_requested.emit()

func _button_q_pressed():
	current_task -= 1
	current_task = ((current_task % tasklist_with_prompts.size()) + tasklist_with_prompts.size()) % tasklist_with_prompts.size()
	_set_task_text(tasklist_with_prompts.values()[current_task])

func _button_r_pressed():
	current_task +=1
	current_task = current_task % tasklist_with_prompts.size()
	_set_task_text(tasklist_with_prompts.values()[current_task])

func _button_text_pressed():
	AIManager.ai_instructions_requested.emit("text", {tasklist_with_prompts.keys()[current_task]: tasklist_with_prompts.values()[current_task]})
	current_task = 0
	_on_hide_ai_interface_requested()
	SceneManager.swap_scene_requested.emit("Office", "Serverroom")
	InteractionManager.show_game_hud_requested.emit()

func _button_image_pressed():
	AIManager.ai_instructions_requested.emit("image", {tasklist_with_prompts.keys()[current_task]: tasklist_with_prompts.values()[current_task]})
	current_task = 0
	_on_hide_ai_interface_requested()
	SceneManager.swap_scene_requested.emit("Office", "Serverroom")
	InteractionManager.show_game_hud_requested.emit()

func _button_video_pressed():
	AIManager.ai_instructions_requested.emit("video", {tasklist_with_prompts.keys()[current_task]: tasklist_with_prompts.values()[current_task]})
	current_task = 0
	_on_hide_ai_interface_requested()
	SceneManager.swap_scene_requested.emit("Office", "Serverroom")
	InteractionManager.show_game_hud_requested.emit()

func _set_tasklist_with_prompts(dict: Dictionary[String, Array]):
	var new_prompt_dict: Dictionary[String, String] = {}
	for key in dict:
		new_prompt_dict[key] = dict[key][1]
	tasklist_with_prompts = new_prompt_dict

func _set_task_text(task_text: String):
	task_text_label.text = "How to " + task_text

func _set_generated_instruction():
	gi_headline.text = "Generated Instruction: How To " + AIManager.get_task_value()
	for key in instruction_images:
		if key == AIManager.get_task_key():
			var current_format = AIManager.get_format()
			if current_format == "video":
				gi_image.visible = false
				gi_video.visible = true
				gi_video.stream = instruction_images[key]["video"]
				gi_video.play()
			else:
				gi_image.texture = instruction_images[key][current_format]

func _on_gi_button_pressed():
	InteractionManager.enable_interactable_requested.emit(AIManager.get_task_key())
	_on_hide_ai_interface_requested()
	InteractionManager.show_game_hud_requested.emit()
	InteractionManager.generated_instruction_costs_requested.emit(AIManager.get_task_key(), AIManager.get_format())
	AIManager.remove_task_requested.emit(AIManager.get_task_key())
	AIManager.reset_current_server_modules.emit()
	InteractionManager.disable_crt_shader.emit()
	gi_video.stop()
	gi_video.visible = false
	gi_image.visible = true

func _on_remove_task_requested(task: String):
	for key in tasklist_with_prompts.keys():
		if key == task:
			tasklist_with_prompts.erase(key)
	if tasklist_with_prompts.size() == 0:
		InteractionManager.disable_interactable_requested.emit("Desktop")
