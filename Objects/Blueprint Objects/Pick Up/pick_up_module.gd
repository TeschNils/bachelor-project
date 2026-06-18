extends Node

@export var interactable: InteractablePickUpModule

func _ready() -> void:
	InteractionManager.player_interaction_started.connect(_on_interaction_started_requested)

func interact():
	if AIManager.current_held_module == "":
		interactable.pick_up(self)
	elif AIManager.current_held_module != "" and InteractionManager.current_interactable_list.size() == 1:
		interactable.put_down(self)

func _on_interaction_started_requested(target: Interactable):
	if target == interactable:
		interact()
