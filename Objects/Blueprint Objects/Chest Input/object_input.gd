extends Node2D

@export var interactable: InteractableInput

func _ready() -> void:
	InteractionManager.player_interaction_started.connect(_on_player_interaction_started)
	InteractionManager.player_interaction_ended.connect(_on_player_interaction_ended)
	
func open():
	interactable.start_visual_interaction()
	interactable.animation_controller.play_start()
	interactable.calculate_operational_costs()
	
func close():
	interactable.animation_controller.play_end()
	await interactable.animation_controller.wait_on_finished()
	interactable.end_visual_interaction()

func _on_player_interaction_started(target: Interactable):
	if target == interactable:
		open()
		
func _on_player_interaction_ended(target: Interactable):
	if target == interactable:
		close()
