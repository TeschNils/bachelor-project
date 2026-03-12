class_name InputController extends Node

@export var interaction_manager: InteractionManager

func _input(event):
	if event.is_action_pressed("interact"):
		interaction_manager.interact()
