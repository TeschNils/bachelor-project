extends Node

func _process(_delta: float) -> void:
	var direction = Input.get_vector("left", "right", "up", "down")
	if direction.x != 0 and direction.y != 0:
		if abs(direction.x) > abs(direction.y):
			direction.y = 0
		else:
			direction.x = 0

	InteractionManager.player_direction_changed.emit(direction.normalized() if direction.length() > 0 else Vector2.ZERO)

func _input(event):
	if event.is_action_pressed("interact"):
		InteractionManager.interact()
	elif event.is_action_pressed("add"):
		InteractionManager.add_module()
	elif event.is_action_pressed("remove"):
		InteractionManager.remove_module()

func _direction_to_iso(direction: Vector2):
	var iso_direction = Vector2(direction.x - direction.y, (direction.x + direction.y) * 0.5).normalized()
	return iso_direction
