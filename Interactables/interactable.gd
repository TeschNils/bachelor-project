class_name Interactable extends Area2D

@export_group("Controller")
@export var interaction_manager: InteractionManager
@export var animation_controller: AnimationController
@export var popup_controller: PopupController
@export var operational_costs_controller: OperationalCostsController

@export_group("Player Behavior")
@export var freeze_player: bool = false
@export var hide_player: bool = false

@export_group("PopUp")
@export var object_name: String
@export var object_description: String
@export_range(0, 1000, 1, "or_greater") var object_energy: int = 0
@export_range(0, 1000, 1, "or_greater") var object_water: int = 0
@export var text_to_start_interaction: String
@export var text_to_end_interaction: String
@export var hud_interaction_text: String

var is_interactable: bool = true
var is_busy: bool = false

signal player_interaction_started

func _ready() -> void:
	if popup_controller != null:
		popup_controller.popup_text_requested.connect(_set_popup_labels)

func disable_interaction():
	is_interactable = false

func start_interaction():
	player_interaction_started.emit()
	
func start_visual_interaction():
	is_busy = true
	interaction_manager.player_start_interaction_requested.emit(self)

func end_visual_interaction():
	interaction_manager.player_end_interaction_requested.emit()
	is_busy = false

func _set_popup_labels():
	popup_controller.set_popup_labels(object_name, object_description, str(object_energy), str(object_water), text_to_start_interaction)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		interaction_manager.register(self)
	if is_interactable:
		popup_controller.show_popup()
		if hud_interaction_text.strip_edges().is_empty():
			interaction_manager.show_interaction_container_requested.emit("[F] To Interact")
		else:
			interaction_manager.show_interaction_container_requested.emit(hud_interaction_text)

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		interaction_manager.unregister()
	popup_controller.hide_popup()
	interaction_manager.hide_interaction_container_requested.emit()
