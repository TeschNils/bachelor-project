class_name OperationalCostsController extends Node

@export var oc_label: Control

@onready var energy_label = oc_label.get_node("MarginContainer/OCLabels/Energy/EnergyLabel")
@onready var water_label = oc_label.get_node("MarginContainer/OCLabels/Water/WaterLabel")

func _ready() -> void:
	oc_label.hide()
	reset_oc_label()

func set_operational_costs_text(energy: String, water: String):
	energy_label.text = energy
	water_label.text = water
	
func reset_oc_label():
	energy_label.text = "00000"
	water_label.text = "00000"
	
func show_oc_label():
	oc_label.show()
	
func hide_oc_label():
	oc_label.hide()
