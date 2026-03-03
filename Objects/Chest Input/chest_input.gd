extends Node2D

@export var interactable: Interactable

func _ready() -> void:
	interactable.player_interaction_started.connect(open)
	interactable.player_interaction_ended.connect(close)
	
func open():
	interactable.start_visual_interaction()
	interactable.animation_controller.play_start()
	
func close():
	interactable.animation_controller.play_end()
	interactable.end_visual_interaction()
