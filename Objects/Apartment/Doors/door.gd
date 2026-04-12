extends Node2D

@export var interactable: Interactable

func _ready() -> void:
	InteractionManager.player_interaction_started.connect(_on_player_interaction_started)	

func open():
	interactable.start_visual_interaction()
	interactable.animation_controller.play_start()
	interactable.collision_controller.disable_collision()
	await interactable.animation_controller.wait_on_finished()
	interactable.collision_controller.enable_collision()
	interactable.end_visual_interaction()

func _on_player_interaction_started(target: Interactable):
	if target == interactable:
		open()
