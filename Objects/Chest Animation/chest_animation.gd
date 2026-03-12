extends Node2D

@export var interactable: InteractableAnimation

func _ready() -> void:
	interactable.player_interaction_started.connect(open)

func open():
	interactable.start_visual_interaction()
	interactable.animation_controller.play_start()
	await interactable.animation_controller.wait_on_finished()
	interactable.end_visual_interaction()
