extends Node2D

@export var interactable: InteractableAnimation

func _ready() -> void:
	InteractionManager.player_interaction_started.connect(_on_player_interaction_started)

func open():
	interactable.start_visual_interaction()
	interactable.animation_controller.play_start()
	interactable.calculate_operational_costs()
	await interactable.animation_controller.wait_on_finished()
	interactable.end_visual_interaction()

func _on_player_interaction_started(target: Interactable):
	if target == interactable:
		print("anim")
		open()
