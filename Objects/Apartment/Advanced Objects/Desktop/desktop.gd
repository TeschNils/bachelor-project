extends Node

@export var interactable: InteractableDesktop

func _ready() -> void:
	InteractionManager.player_interaction_started.connect(_on_interaction_started_requested)

func show_ai_interface():
	interactable.show_ai_interface()

func _on_interaction_started_requested(target: Interactable):
	if target == interactable:
		show_ai_interface()
