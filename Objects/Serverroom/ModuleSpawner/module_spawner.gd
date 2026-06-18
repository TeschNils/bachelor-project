extends Node

@export var interactable: InteractableServerSpawner

func _ready() -> void:
	InteractionManager.player_interaction_started.connect(_on_interaction_started_requested)

func _spawn_server():
	interactable.spawn_server()

func _on_interaction_started_requested(target: Interactable):
	if target == interactable:
		_spawn_server()
