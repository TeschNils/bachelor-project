class_name PopupController extends Node

@export var popup: Control

@onready var object_name = popup.get_node("ContentMargin/Content/Header/Name")
@onready var object_description = popup.get_node("ContentMargin/Content/Header/Description")
@onready var object_energy = popup.get_node("ContentMargin/Content/Panel/MarginContainer/OperationalCosts/OCLabels/Energy/EnergyLabel")
@onready var object_water = popup.get_node("ContentMargin/Content/Panel/MarginContainer/OperationalCosts/OCLabels/Water/WaterLabel")
@onready var object_button = popup.get_node("ContentMargin/Content/Button")

func _ready() -> void:
	popup.hide()
	InteractionManager.hide_popup_button_requested.connect(_hide_button)
	InteractionManager.popup_labels_sent.connect(_on_popup_labels_sent)

func _on_popup_labels_sent(popup_controller: PopupController, object: String, description: String, energy: String, water: String, button: String):
	if popup_controller == self:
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
	
func _hide_button(target: PopupController):
	if target == self:
		object_button.hide()
		popup.size = Vector2.ZERO
