class_name InteractableToDoList extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.freeze_player_requested.emit()
		GameState.start_dialog_requested.emit()
		if get_parent():
			await GameState.talking_ended
			get_parent().queue_free()
