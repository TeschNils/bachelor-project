class_name RequirementsController extends Node

@export var requirements_display: Node2D

@onready var pl_instruction_image_text = preload("res://Assets/UI/Icons/display_instruction_text.png")
@onready var pl_instruction_image_image = preload("res://Assets/UI/Icons/display_instruction_image.png")
@onready var pl_instruction_image_video = preload("res://Assets/UI/Icons/display_instruction_video.png")
@onready var pl_module_small_image = preload("res://Assets/UI/Icons/module_small_icon.png")
@onready var pl_module_middle_image = preload("res://Assets/UI/Icons/module_middle_icon.png")
@onready var pl_module_big_image = preload("res://Assets/UI/Icons/module_big_icon.png")

@onready var instruction_image: TextureRect = requirements_display.get_node("VBoxContainer/TextureRect/VBoxContainer/MarginContainer2/InstructionImage")
@onready var module_image: TextureRect = requirements_display.get_node("VBoxContainer/TextureRect2/MarginContainer/HBoxContainer/MarginContainer3/ModulImage")
@onready var module_count: RichTextLabel = requirements_display.get_node("VBoxContainer/TextureRect2/MarginContainer/HBoxContainer/MarginContainer/ModulNumber")

func _ready() -> void:
	_setup_display()

func _setup_display():
	_set_format()
	_set_module_image()
	_set_module_count()

func _set_format():
	var format = AIManager.get_format()
	match format:
		"text":
			instruction_image.texture = pl_instruction_image_text
		"image":
			instruction_image.texture = pl_instruction_image_image
		"video":
			instruction_image.texture = pl_instruction_image_video

func _set_module_image():
	var format = AIManager.get_format()
	match format:
		"text":
			module_image.texture = pl_module_small_image
		"image":
			module_image.texture = pl_module_middle_image
		"video":
			module_image.texture = pl_module_big_image

func _set_module_count():
	module_count.text = str(AIManager.get_modules()) + "x"
