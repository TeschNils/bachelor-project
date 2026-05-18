extends Node2D

@export var interactable: InteractableDoor

func _ready() -> void:
	InteractionManager.player_interaction_started.connect(_on_player_interaction_started)	

func exit_room():
	interactable.exit_room()

func _on_player_interaction_started(target: Interactable):
	if target == interactable:
		exit_room()
