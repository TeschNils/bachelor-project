class_name InputController extends Node

func _input(event):
	if event.is_action_pressed("interact"):
		InteractionManager.interact()
