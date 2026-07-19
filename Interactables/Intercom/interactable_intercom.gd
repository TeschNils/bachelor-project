class_name InteractableIntercom extends InteractableAnimation

var current_state: int = 0

func interact():
	match current_state:
		0:
			current_state += 1
			is_interactable = false
			InteractionManager.intercom_answered.emit()
			InteractionManager.evaluate_highest_priority_interaction()

func _update_hud_container(_argument = null):
	match current_state:
		0:
			InteractionManager.show_interaction_container_requested.emit("[F] Let Parents In", "main")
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

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	InteractionManager.intercom_registered.emit(get_parent())

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	InteractionManager.intercom_unregistered.emit()

func _on_door_bell_fully_visible_screen_entered() -> void:
	InteractionManager.doorbell_popup_anchored.emit()

func _on_door_bell_fully_visible_screen_exited() -> void:
	InteractionManager.doorbell_popup_released.emit()
