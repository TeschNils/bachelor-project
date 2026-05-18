class_name PopupController extends Node

@export var popup: Control

@onready var object_name = popup.get_node("ContentMargin/Content/Header/Name")
@onready var object_description = popup.get_node("ContentMargin/Content/Header/Description")
@onready var object_energy = popup.get_node("ContentMargin/Content/VBoxContainer/ObjectCosts/MarginContainer/OperationalCosts/OCLabels/Energy/EnergyLabel")
@onready var object_water = popup.get_node("ContentMargin/Content/VBoxContainer/ObjectCosts/MarginContainer/OperationalCosts/OCLabels/Water/WaterLabel")

@onready var ai_costs_container = popup.get_node("ContentMargin/Content/VBoxContainer/AICosts")
@onready var ai_energy = popup.get_node("ContentMargin/Content/VBoxContainer/AICosts/TextureRect/MarginContainer/OCLabels/Energy/EnergyLabel")
@onready var ai_water = popup.get_node("ContentMargin/Content/VBoxContainer/AICosts/TextureRect/MarginContainer/OCLabels/Water/WaterLabel")

func _ready() -> void:
	hide_popup()
	_hide_ai_costs_container()
	InteractionManager.popup_labels_sent.connect(_on_popup_labels_sent)

func show_popup():
	popup.show()

func hide_popup():
	popup.hide()

func set_generated_instruction_costs(format: String):
	match format:
		"text":
			ai_energy.text = "1 wH"
			ai_water.text = "text ml"
		"image":
			ai_energy.text = "60 wH"
			ai_water.text = "image ml"
		"video":
			ai_energy.text = "19400 wH"
			ai_water.text = "video ml"
	_show_ai_costs_container()
	_calculate_popup_size()

func _on_popup_labels_sent(popup_controller: PopupController, object: String, description: String, energy: String, water: String):
	if popup_controller == self:
		object_name.text = object
		object_description.text = description
		object_energy.text = energy + " wH"
		object_water.text = water + " ml"
	_calculate_popup_size()

func _calculate_popup_size():
	popup.size = popup.get_node("ContentMargin").get_combined_minimum_size()

func _show_ai_costs_container():
	ai_costs_container.show()

func _hide_ai_costs_container():
	ai_costs_container.hide()
