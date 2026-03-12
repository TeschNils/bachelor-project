class_name Interactable extends Area2D

@export_group("Controller")
@export var interaction_manager: InteractionManager
@export var animation_controller: AnimationController
@export var popup_controller: PopupController
@export var operactional_costs_controller: OperationalCostsController

@export_group("Player Behavior")
@export var freeze_player: bool = false
@export var hide_player: bool = false

var is_interactable: bool = true
var is_busy: bool = false

signal player_interaction_started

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

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		interaction_manager.register(self)
	if is_interactable:
		popup_controller.show_popup()

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		interaction_manager.unregister()
	popup_controller.hide_popup()
