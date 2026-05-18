extends Node

func _process(_delta: float) -> void:
	var direction = Input.get_axis("left", "right")
	InteractionManager.player_direction_changed.emit(Vector2(direction, 0) if direction != 0 else Vector2.ZERO)

func _input(event):
	if event.is_action_pressed("interact"):
		InteractionManager.interact()
	elif event.is_action_pressed("add"):
		InteractionManager.add_module()
	elif event.is_action_pressed("remove"):
		InteractionManager.remove_module()
