class_name RequirementsController extends Node

@export var requirements_display: Node2D

@onready var pl_instruction_image_text = preload("res://Assets/UI/Icons/Preview_Text.png")
@onready var pl_instruction_image_image = preload("res://Assets/UI/Icons/Preview_Image.png")
@onready var pl_instruction_image_video = preload("res://Assets/UI/Icons/Preview_Video.png")
@onready var pl_text_module = preload("res://Assets/Objects/Serverroom/Text_Serverrack/Text_Module.png")
@onready var pl_image_module = preload("res://Assets/Objects/Serverroom/Image_Serverrack/Image_Module.png")
@onready var pl_video_module = preload("res://Assets/Objects/Serverroom/Video_Serverrack/Video_Module.png")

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
			module_image.texture = pl_text_module
		"image":
			module_image.texture = pl_image_module
		"video":
			module_image.texture = pl_video_module

func _set_module_count():
	module_count.text = str(AIManager.get_modules()) + "x"
