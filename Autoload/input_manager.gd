extends Node

func _process(_delta: float) -> void:
	var direction = Input.get_axis("left", "right")
	InteractionManager.player_direction_changed.emit(Vector2(direction, 0) if direction != 0 else Vector2.ZERO)

func _input(event):
	if not GameState.show_hints and not GameState.show_pause_menu:
		if not GameState.is_player_talking:
			if event.is_action_pressed("interact"):
				InteractionManager.interact()
		elif GameState.is_player_talking:
			if event.is_action_pressed("interact"):
				GameState.next_line_requested.emit()

		if event.is_action_pressed("pickup"):
			InteractionManager.interact_with_pickup()
		elif event.is_action_pressed("add"):
			InteractionManager.add_module()
		elif event.is_action_pressed("remove"):
			InteractionManager.remove_module()

func disable_all_processing():
	self.set_process(false)
	self.set_process_input(false)

func enable_all_processing():
	self.set_process(true)
	self.set_process_input(true)
