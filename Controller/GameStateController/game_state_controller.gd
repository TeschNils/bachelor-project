class_name GameStateController extends Node

@export var interaction_manager: InteractionManager
@export var current_game_hud: CanvasLayer

@onready var energy_label = current_game_hud.get_node("MarginContainer/TopUI/GlobalConsumptionContainer/Energy/EnergyPanelContainer/EnergyMarginContainer/EnergyLabel")
@onready var water_label = current_game_hud.get_node("MarginContainer/TopUI/GlobalConsumptionContainer/Water/WaterPanelContainer/WaterMarginContainer/WaterLabel")
@onready var interaction_label = current_game_hud.get_node("MarginContainer/BottomUI/InteractionPanelContainer/InteractionMarginContainer/InteractionLabel")

var current_energy: int = 0
var current_water: int = 0

func _ready():
	interaction_manager.update_operational_costs_requested.connect(calculate_operational_costs)

func calculate_operational_costs(energy: int, water: int):
	_update_energy(energy)
	_update_water(water)

func _set_text(label: RichTextLabel, label_text: String):
	label.text = label_text
	
func _update_energy(value: int):
	var old_energy = current_energy
	current_energy += value
	
	var tween = create_tween()
	tween.tween_method(
		func(progress: float):
			var anim_energy = int(lerp(float(old_energy), float(current_energy), progress))
			var anim_energy_to_str = str(anim_energy)
			_set_text(energy_label, anim_energy_to_str.lpad(5,"0")),
		0.0,
		1.0,
		0.25
	)

func _update_water(value: int):
	var old_water = current_water
	current_water += value
	
	var tween = create_tween()
	tween.tween_method(
		func(progress: float):
			var anim_water = int(lerp(float(old_water), float(current_water), progress))
			var anim_water_to_str = str(anim_water)
			_set_text(water_label, anim_water_to_str.lpad(5,"0")),
		0.0,
		1.0,
		0.25
	)
