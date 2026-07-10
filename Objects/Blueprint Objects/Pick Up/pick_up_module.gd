extends Node

@export var interactable: InteractablePickUpModule

func _ready() -> void:
	InteractionManager.pickup_interaction_requested.connect(_on_pickup_interaction_requested)

func interact(target: Interactable):
	if AIManager.current_held_module == "":
		interactable.pick_up(self)
	elif AIManager.current_held_module != "" and AIManager.current_held_module == target.type:
		interactable.put_down(self)

func _on_pickup_interaction_requested(target: Interactable):
	if target == interactable:
		interact(target)
