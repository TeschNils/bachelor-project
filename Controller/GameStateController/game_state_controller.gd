class_name GameStateController extends Node

@export var current_game_hud: CanvasLayer

@onready var conversion_energy_label = current_game_hud.get_node("MarginContainer/TopUI/GlobalConsumptionContainer/EnergyVBox/ConversionEnergy/EnergyPanelContainer/EnergyMarginContainer/EnergyLabel")
@onready var conversion_water_label = current_game_hud.get_node("MarginContainer/TopUI/GlobalConsumptionContainer/WaterVBox/ConversionWater/WaterPanelContainer/WaterMarginContainer/WaterLabel")
@onready var energy_label = current_game_hud.get_node("MarginContainer/TopUI/GlobalConsumptionContainer/EnergyVBox/Energy/EnergyPanelContainer2/EnergyMarginContainer/EnergyLabel")
@onready var energy_hbox = current_game_hud.get_node("MarginContainer/TopUI/GlobalConsumptionContainer/EnergyVBox/Energy")
@onready var water_label = current_game_hud.get_node("MarginContainer/TopUI/GlobalConsumptionContainer/WaterVBox/Water/WaterPanelContainer2/WaterMarginContainer/WaterLabel")
@onready var water_hbox = current_game_hud.get_node("MarginContainer/TopUI/GlobalConsumptionContainer/WaterVBox/Water")
@onready var interaction_label = current_game_hud.get_node("MarginContainer/BottomUI/InteractionPanelContainer/InteractionMarginContainer/InteractionLabel")
@onready var interaction_container = current_game_hud.get_node("MarginContainer/BottomUI/InteractionPanelContainer")
@onready var energy_button = current_game_hud.get_node("MarginContainer/TopUI/GlobalConsumptionContainer/EnergyVBox/ConversionEnergy/Control/EnergyButton")
@onready var water_button = current_game_hud.get_node("MarginContainer/TopUI/GlobalConsumptionContainer/WaterVBox/ConversionWater/Control/WaterButton")

var current_energy: int = 0
var current_water: int = 0
var current_energy_button_index: int = 0
var current_water_button_index: int = 0
var last_energy_conversion_value: int = 0
var last_water_conversion_value: int = 0

func _ready():
	InteractionManager.update_operational_costs_requested.connect(_calculate_operational_costs)
	InteractionManager.show_interaction_container_requested.connect(_show_interaction_container)
	InteractionManager.hide_interaction_container_requested.connect(_hide_interaction_container)
	energy_button.pressed.connect(_cycle_energy_button)
	water_button.pressed.connect(_cycle_water_button)
	_hide_interaction_container()
	energy_hbox.hide()
	water_hbox.hide()

func _calculate_operational_costs(energy: int, water: int):
	_update_energy(energy)
	_update_water(water)

func _set_text(label: RichTextLabel, label_text: String):
	label.text = label_text

func _update_energy(value: int = 0):
	var old_conversion_energy = last_energy_conversion_value
	var new_conversion_energy: int
	var old_energy = current_energy
	current_energy += value
	var new_energy = current_energy
	
	if current_energy_button_index == 0:
		new_conversion_energy = current_energy
		last_energy_conversion_value = current_energy
		energy_hbox.hide()
	elif current_energy_button_index == 1:
		new_conversion_energy = _convert_wh_to_kwh(current_energy)
		last_energy_conversion_value = new_conversion_energy
		energy_hbox.show()
	elif current_energy_button_index == 2:
		new_conversion_energy = _convert_wh_to_cellphone_charges(current_energy)
		last_energy_conversion_value = new_conversion_energy
		energy_hbox.show()
	elif current_energy_button_index == 3:
		new_conversion_energy = _convert_wh_to_ten_cycling_hours(current_energy)
		last_energy_conversion_value = new_conversion_energy
		energy_hbox.show()
	
	_tween_animation(old_conversion_energy, new_conversion_energy, conversion_energy_label)
	_tween_animation(old_energy, new_energy, energy_label)

func _update_water(value: int = 0):
	var old_conversion_water = last_water_conversion_value
	var new_conversion_water: int
	var old_water = current_water
	current_water += value
	var new_water = current_water
	
	if current_water_button_index == 0:
		new_conversion_water = current_water
		last_water_conversion_value = current_water
		water_hbox.hide()
	elif current_water_button_index == 1:
		new_conversion_water = _convert_ml_to_l(current_water)
		last_water_conversion_value = new_conversion_water
		water_hbox.show()
	elif current_water_button_index == 2:
		new_conversion_water = _convert_ml_to_cup_of_tea(current_water)
		last_water_conversion_value = new_conversion_water
		water_hbox.show()
	elif current_water_button_index == 3:
		new_conversion_water = _convert_ml_to_drinking_water_days(current_water)
		last_water_conversion_value = new_conversion_water
		water_hbox.show()
	
	_tween_animation(old_conversion_water, new_conversion_water, conversion_water_label)
	_tween_animation(old_water, new_water, water_label)

func _tween_animation(old_energy: int, new_energy: int, label):
	var tween = create_tween()
	tween.tween_method(
		func(progress: float):
			var anim_label = int(lerp(float(old_energy), float(new_energy), progress))
			var anim_label_to_str = str(anim_label)
			_set_text(label, anim_label_to_str.lpad(5,"0")),
		0.0,
		1.0,
		0.25
	)

func _update_interaction_text(interaction_text: String):
	_set_text(interaction_label, interaction_text)

func _show_interaction_container(interaction_text: String):
	_update_interaction_text(interaction_text)
	interaction_container.show()

func _hide_interaction_container():
	interaction_container.hide()

func _convert_wh_to_kwh(wh: int):
	@warning_ignore("integer_division")
	return wh / 1000

func _convert_wh_to_cellphone_charges(wh: int):
	@warning_ignore("integer_division")
	return wh / 20

func _convert_wh_to_ten_cycling_hours(wh: int):
	@warning_ignore("integer_division")
	return wh / 100

func _convert_ml_to_l(ml: int):
	@warning_ignore("integer_division")
	return ml / 1000

func _convert_ml_to_cup_of_tea(ml: int):
	@warning_ignore("integer_division")
	return ml / 250

func _convert_ml_to_drinking_water_days(ml: int):
	@warning_ignore("integer_division")
	return ml / 2500
	
func _cycle_energy_button():
	current_energy_button_index = (current_energy_button_index + 1) % 4
	_update_energy()
	
func _cycle_water_button():
	current_water_button_index = (current_water_button_index + 1) % 4
	_update_water()
