extends Node

@export var interactable: InteractableWashingmachine

func _ready() -> void:
	InteractionManager.player_interaction_started.connect(_on_interaction_started_requested)

func interact():
	interactable.interact()

func _on_interaction_started_requested(target: Interactable):
	if target == interactable:
		interact()
