class_name HUDController extends Node

@export var current_game_hud: CanvasLayer

@onready var conversion_energy_label = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/GlobalConsumptionContainer/EnergyVBox/ConversionEnergyHBox/EnergyPanelContainer/EnergyMarginContainer/ConversionEnergyLabel")
@onready var conversion_water_label = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/GlobalConsumptionContainer/WaterVBox/ConversionWater/WaterPanelContainer/WaterMarginContainer/ConversionWaterLabel")
@onready var energy_label = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/GlobalConsumptionContainer/EnergyVBox/EnergyHBox/EnergyPanelContainer/EnergyMarginContainer/EnergyLabel")
@onready var energy_hbox = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/GlobalConsumptionContainer/EnergyVBox/EnergyHBox")
@onready var water_label = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/GlobalConsumptionContainer/WaterVBox/WaterHBox/WaterPanelContainer/WaterMarginContainer/WaterLabel")
@onready var water_hbox = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/GlobalConsumptionContainer/WaterVBox/WaterHBox")
@onready var main_interaction_label = current_game_hud.get_node("MarginContainer/VBoxContainer/BottomUI/HBoxContainer/Main/InteractionLabel")
@onready var main_interaction_container = current_game_hud.get_node("MarginContainer/VBoxContainer/BottomUI/HBoxContainer/Main")
@onready var second_interaction_label = current_game_hud.get_node("MarginContainer/VBoxContainer/BottomUI/HBoxContainer/Second/InteractionLabel")
@onready var second_interaction_container = current_game_hud.get_node("MarginContainer/VBoxContainer/BottomUI/HBoxContainer/Second")
@onready var energy_button = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/GlobalConsumptionContainer/EnergyVBox/ConversionEnergyHBox/Control/EnergyButton")
@onready var water_button = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/GlobalConsumptionContainer/WaterVBox/ConversionWater/Control/WaterButton")
@onready var global_consumption_container = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/GlobalConsumptionContainer")

@onready var controls_button = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/ControlsButton")
@onready var tasklist_button = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/TasklistButton")
@onready var settings_button = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/SettingsButton")

@onready var clock_hour_label = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/ClockContainer/HBoxContainer/HourPanelContainer/HourMarginContainer/HourLabel")
@onready var clock_minute_label = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/ClockContainer/HBoxContainer/MinutePanelContainer/MinuteMarginContainer/MinuteLabel")
@onready var clock_suffix_label = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/ClockContainer/TimeSuffixPanelContainer2/TimeSuffixMarginContainer/TimeSuffixLabel")
@onready var clock_container = current_game_hud.get_node("MarginContainer/VBoxContainer/TopUI/ClockContainer")

@onready var texture_interaction_label_short: AnimatedTexture = preload("res://Assets/UI/Panels/IL_Animated/Interaction_Label_Short_Animated.tres")
@onready var texture_error_interaction_label_short: AnimatedTexture = preload("res://Assets/UI/Panels/IL_Animated/Error_Interaction_Label_Short_Animated.tres")
@onready var texture_interaction_label_long: AnimatedTexture = preload("res://Assets/UI/Panels/IL_Animated/Interaction_Label_Long_Animated.tres")
@onready var texture_error_interaction_label_long: AnimatedTexture = preload("res://Assets/UI/Panels/IL_Animated/Error_Interaction_Label_Long_Animated.tres")

var current_energy: int = 0
var current_water: int = 0
var current_energy_button_index: int = 0
var current_water_button_index: int = 0
var last_energy_conversion_value: int = 0
var last_water_conversion_value: int = 0

var clock_hour: int = 7
var clock_minute_index: int = 0
var clock_minute: int = 0
var is_am: bool = true

func _ready():
	InteractionManager.update_operational_costs_requested.connect(_calculate_operational_costs)
	InteractionManager.show_interaction_container_requested.connect(_show_interaction_container)
	InteractionManager.hide_interaction_container_requested.connect(_hide_interaction_container)
	InteractionManager.show_game_hud_requested.connect(_show_game_hud)
	InteractionManager.hide_game_hud_requested.connect(_hide_game_hud)
	InteractionManager.show_global_consumption_container_requested.connect(_on_show_global_consumption_container_requested)
	InteractionManager.hide_global_consumption_container_requested.connect(_on_hide_global_consumption_container_requsted)
	InteractionManager.show_tasklist_button_requested.connect(_on_show_tasklist_button_requested)
	InteractionManager.hide_tasklist_button_requested.connect(_on_hide_tasklist_button_requested)
	InteractionManager.hide_tasklist_interface_requested.connect(_reset_tasklist_button_texture_normal)
	InteractionManager.reset_game_requested.connect(_on_reset_game_requested)
	energy_button.pressed.connect(_cycle_energy_button)
	water_button.pressed.connect(_cycle_water_button)
	controls_button.pressed.connect(_on_controls_button_pressed)
	tasklist_button.pressed.connect(_on_tasklist_button_pressed)
	settings_button.pressed.connect(_on_settings_button_pressed)
	_hide_interaction_container("all")
	energy_hbox.hide()
	water_hbox.hide()

func _on_reset_game_requested():
	current_energy = 0
	current_water = 0
	current_energy_button_index = 0
	current_water_button_index = 0
	last_energy_conversion_value = 0
	last_water_conversion_value = 0

	clock_hour = 7
	clock_minute_index = 0
	clock_minute = 0
	is_am = true
	_hide_interaction_container("all")
	energy_hbox.hide()
	water_hbox.hide()
	conversion_energy_label.text = "00000"
	conversion_water_label.text = "00000"
	energy_button.texture_normal = load("res://Assets/UI/Icons/Wh_Energy_Icon.png")
	energy_button.texture_hover = load("res://Assets/UI/Icons/Wh_Energy_Icon_Pressed.png")
	energy_button.texture_pressed = load("res://Assets/UI/Icons/Wh_Energy_Icon_Pressed.png")
	water_button.texture_normal = load("res://Assets/UI/Icons/Ml_Water_Icon.png")
	water_button.texture_hover = load("res://Assets/UI/Icons/Ml_Water_Icon_Pressed.png")
	water_button.texture_pressed = load("res://Assets/UI/Icons/Ml_Water_Icon_Pressed.png")

func _calculate_operational_costs(energy: int, water: int):
	_update_energy(energy)
	_update_water(water)

func _set_text(label: RichTextLabel, label_text: String):
	label.text = label_text
	
func _start_clock():
	_calculate_clock_minute()

func _calculate_clock_hour():
	clock_hour += 1
	if clock_hour == 12:
		_calculate_clock_suffix()
	if clock_hour > 12:
		clock_hour = 1
	_set_text(clock_hour_label, str(clock_hour).lpad(2, "0"))

func _calculate_clock_minute():
	clock_minute_index = (clock_minute_index + 1) % 4
	var minutes_map = ["00", "15", "30", "45"]
	_set_text(clock_minute_label, minutes_map[clock_minute_index])
	if clock_minute_index == 0:
		_calculate_clock_hour()

func _calculate_clock_suffix():
	if is_am:
		_set_text(clock_suffix_label, "pm")
		is_am = false
	else:
		_set_text(clock_suffix_label, "am")
		is_am = true

func _update_energy(value: int = 0):
	var old_conversion_energy = last_energy_conversion_value
	var new_conversion_energy: int
	var old_energy = current_energy
	current_energy += value
	var new_energy = current_energy
	
	if current_energy_button_index == 0:
		energy_button.texture_normal = load("res://Assets/UI/Icons/Wh_Energy_Icon.png")
		energy_button.texture_hover = load("res://Assets/UI/Icons/Wh_Energy_Icon_Pressed.png")
		energy_button.texture_pressed = load("res://Assets/UI/Icons/Wh_Energy_Icon_Pressed.png")
		new_conversion_energy = current_energy
		last_energy_conversion_value = current_energy
		energy_hbox.hide()
	elif current_energy_button_index == 1:
		energy_button.texture_normal = load("res://Assets/UI/Icons/1x_Charge_Cellphone_Icon.png")
		energy_button.texture_hover = load("res://Assets/UI/Icons/1x_Charge_Cellphone_Icon_Pressed.png")
		energy_button.texture_pressed = load("res://Assets/UI/Icons/1x_Charge_Cellphone_Icon_Pressed.png")
		new_conversion_energy = _convert_wh_to_cellphone_charges(current_energy)
		last_energy_conversion_value = new_conversion_energy
		energy_hbox.show()
	elif current_energy_button_index == 2:
		energy_button.texture_normal = load("res://Assets/UI/Icons/1_Hour_Cycling_Icon.png")
		energy_button.texture_hover = load("res://Assets/UI/Icons/1_Hour_Cycling_Icon_Pressed.png")
		energy_button.texture_pressed = load("res://Assets/UI/Icons/1_Hour_Cycling_Icon_Pressed.png")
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
		water_button.texture_normal = load("res://Assets/UI/Icons/Ml_Water_Icon.png")
		water_button.texture_hover = load("res://Assets/UI/Icons/Ml_Water_Icon_Pressed.png")
		water_button.texture_pressed = load("res://Assets/UI/Icons/Ml_Water_Icon_Pressed.png")
		new_conversion_water = current_water
		last_water_conversion_value = current_water
		water_hbox.hide()
	elif current_water_button_index == 1:
		water_button.texture_normal = load("res://Assets/UI/Icons/1_Bottle_Icon.png")
		water_button.texture_hover = load("res://Assets/UI/Icons/1_Bottle_Icon_Pressed.png")
		water_button.texture_pressed = load("res://Assets/UI/Icons/1_Bottle_Icon_Pressed.png")
		new_conversion_water = _convert_ml_to_water_bottle(current_water)
		last_water_conversion_value = new_conversion_water
		water_hbox.show()
	elif current_water_button_index == 2:
		water_button.texture_normal = load("res://Assets/UI/Icons/1x_Handwash_Icon.png")
		water_button.texture_hover = load("res://Assets/UI/Icons/1x_Handwash_Icon_Pressed.png")
		water_button.texture_pressed = load("res://Assets/UI/Icons/1x_Handwash_Icon_Pressed.png")
		new_conversion_water = _convert_ml_to_handwash(current_water)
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

func _update_interaction_text(interaction_text: String, node: String):
	match node:
		"main":
			_set_text(main_interaction_label, interaction_text)
		"second":
			_set_text(second_interaction_label, interaction_text)

func _show_game_hud():
	current_game_hud.show()
	current_game_hud.process_mode = Node.PROCESS_MODE_INHERIT
	if InteractionManager.current_interactable_list.is_empty():
		InteractionManager.hide_interaction_container_requested.emit("all")

func _hide_game_hud():
	_hide_interaction_container("all")
	current_game_hud.hide()
	current_game_hud.process_mode = Node.PROCESS_MODE_DISABLED

func _show_interaction_container(interaction_text: String, node: String, is_error: bool = false):
	var container_size = 500
	match node:
		"main":
			_update_interaction_text(interaction_text, node)
			main_interaction_container.reset_size()
			match is_error:
				true:
					if main_interaction_container.size.x >= container_size:
						main_interaction_container.texture = texture_error_interaction_label_long
					else:
						main_interaction_container.texture = texture_error_interaction_label_short
					main_interaction_label.add_theme_color_override("default_color", Color(1.0, 1.0, 1.0, 1.0))
				false:
					if main_interaction_container.size.x >= container_size:
						main_interaction_container.texture = texture_interaction_label_long
					else:
						main_interaction_container.texture = texture_interaction_label_short
					main_interaction_label.add_theme_color_override("default_color", Color(0.275, 0.125, 0.094, 1.0))
			main_interaction_container.show()
		"second":
			_update_interaction_text(interaction_text, node)
			second_interaction_container.reset_size()
			match is_error:
				true:
					if second_interaction_container.size.x >= container_size:
						second_interaction_container.texture = texture_error_interaction_label_long
					else:
						second_interaction_container.texture = texture_error_interaction_label_short
					second_interaction_label.add_theme_color_override("default_color", Color(1.0, 1.0, 1.0, 1.0))
				false:
					if second_interaction_container.size.x >= container_size:
						second_interaction_container.texture = texture_interaction_label_long
					else:
						second_interaction_container.texture = texture_interaction_label_short
					second_interaction_label.add_theme_color_override("default_color", Color(0.275, 0.125, 0.094, 1.0))
			second_interaction_container.show()

func _hide_interaction_container(node: String):
	match node:
		"main":
			main_interaction_container.hide()
		"second":
			second_interaction_container.hide()
		"all":
			main_interaction_container.hide()
			second_interaction_container.hide()

func _on_show_global_consumption_container_requested():
	global_consumption_container.show()

func _on_hide_global_consumption_container_requsted():
	global_consumption_container.hide()

func _on_show_tasklist_button_requested():
	tasklist_button.show()

func _on_hide_tasklist_button_requested():
	tasklist_button.hide()

func _convert_wh_to_cellphone_charges(wh: int):
	@warning_ignore("integer_division")
	return wh / 20

func _convert_wh_to_ten_cycling_hours(wh: int):
	@warning_ignore("integer_division")
	return wh / 100

func _convert_ml_to_water_bottle(ml: int):
	@warning_ignore("integer_division")
	return ml / 500

func _convert_ml_to_handwash(ml: int):
	@warning_ignore("integer_division")
	return ml / 2500
	
func _cycle_energy_button():
	current_energy_button_index = (current_energy_button_index + 1) % 3
	_update_energy()
	
func _cycle_water_button():
	current_water_button_index = (current_water_button_index + 1) % 3
	_update_water()

func _on_controls_button_pressed():
	InteractionManager.show_hints_requested.emit()

func _on_tasklist_button_pressed():
	tasklist_button.texture_normal = load("res://Assets/UI/Icons/Tasklist_Icon_Activated.png")
	InteractionManager.show_tasklist_interface_requested.emit()

func _on_settings_button_pressed():
	InteractionManager.show_pause_menu_requested.emit()

func _reset_tasklist_button_texture_normal():
	tasklist_button.texture_normal = load("res://Assets/UI/Icons/Tasklist_Icon_Normal.png")

func _on_timer_timeout() -> void:
	_start_clock()
