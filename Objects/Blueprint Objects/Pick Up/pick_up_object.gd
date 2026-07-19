extends Node

@export var interactable: InteractablePickUpObject

func _ready() -> void:
	InteractionManager.pickup_interaction_requested.connect(_on_pickup_interaction_requested)

func interact(target: Interactable):
	if InteractionManager.current_held_object == null:
		interactable.pick_up(self)
	elif InteractionManager.current_held_object != null and InteractionManager.current_held_object.interactable == target:
		interactable.put_down(self)

func _on_pickup_interaction_requested(target: Interactable):
	if target == interactable:
		interact(target)
