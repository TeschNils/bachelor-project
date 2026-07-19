class_name InteractableServerSpawner extends Interactable

@export_enum("text", "image", "video") var server_type: String

func spawn_server():
	if AIManager.current_held_module.is_empty():
		InteractionManager.give_player_pickup_requested.emit(server_type)
		_update_hud_container()
	else:
		print("Hand voll")

func _update_hud_container():
	if AIManager.current_held_module == "":
		InteractionManager.show_interaction_container_requested.emit("[F] Pick Up " + server_type.to_pascal_case() + " Module", "main")
		if not _check_for_pickup():
			InteractionManager.hide_interaction_container_requested.emit("second")
	elif AIManager.current_held_module != "":
		InteractionManager.show_interaction_container_requested.emit("Unload current module first", "main", true)
		if not _check_for_pickup():
			InteractionManager.hide_interaction_container_requested.emit("second")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.register(self)
		if show_popup:
			popup_controller.show_popup()
		if show_speech_bubble:
			speech_bubble_controller.show_speech_bubble()
		InteractionManager.evaluate_highest_priority_interaction()
