class_name PopupController extends Node

@export var popup: Control

@onready var object_name = popup.get_node("ContentMargin/Content/Header/Name")
@onready var object_description = popup.get_node("ContentMargin/Content/Header/Description")
@onready var object_energy = popup.get_node("ContentMargin/Content/Panel/MarginContainer/OperationalCosts/OCLabels/Energy/EnergyLabel")
@onready var object_water = popup.get_node("ContentMargin/Content/Panel/MarginContainer/OperationalCosts/OCLabels/Water/WaterLabel")
@onready var object_button = popup.get_node("ContentMargin/Content/Button")

signal popup_text_requested

func _ready() -> void:
	popup.hide()
	popup_text_requested.emit()
	
#func _assign_nodes_to_var():
	#object_name 
	#object_description 
	#object_energy 
	#object_water 
	#object_button 

func set_popup_labels(object: String, description: String, energy: String, water: String, button: String):
	object_name.text = object
	object_description.text = description
	object_energy.text = energy
	object_water.text = water
	object_button.text = button
	
func set_button_text(button_text: String):
	object_button.text = button_text
	
func show_popup():
	popup.show()
	
func hide_popup():
	popup.hide()
