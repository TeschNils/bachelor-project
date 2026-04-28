extends Node

@export var interactable: InteractableServer

func _ready() -> void:
	InteractionManager.add_module_requested.connect(_on_add_module_requested)
	InteractionManager.remove_module_requested.connect(_on_remove_module_requested)

func add_module():
	interactable.add_module()

func remove_module():
	interactable.remove_module()

func _on_add_module_requested(target: InteractableServer):
	if target == interactable:
		add_module()

func _on_remove_module_requested(target: InteractableServer):
	if target == interactable:
		remove_module()
