class_name InputController extends Node

@export var interactionManager: InteractionManager

func _input(event):
	if event.is_action_pressed("interact"):
		interactionManager.interact()
