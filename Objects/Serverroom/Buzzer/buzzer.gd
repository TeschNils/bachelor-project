extends Node

@export var interactable: InteractableBuzzer

func _ready() -> void:
	InteractionManager.player_interaction_started.connect(_on_interaction_started_requested)

func send_instruction():
	interactable.send_instruction()

func _on_interaction_started_requested(target: InteractableBuzzer):
	if target == interactable:
		send_instruction()
