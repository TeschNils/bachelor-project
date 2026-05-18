extends Node

@export var interactable: InteractablePickUpObject

func _ready() -> void:
	InteractionManager.player_interaction_started.connect(_on_interaction_started_requested)

func interact():
	if InteractionManager.current_held_object == null:
		interactable.pick_up(self)
	elif InteractionManager.current_held_object != null and InteractionManager.current_interactable_list.size() == 1:
		interactable.put_down(self)

func _on_interaction_started_requested(target: Interactable):
	if target == interactable:
		interact()
