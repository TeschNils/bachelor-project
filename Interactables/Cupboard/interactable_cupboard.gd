class_name InteractableCupboard extends InteractableAnimation

@export var required_pickup: String = ""
@export var remove_pickup_on_interaction: bool = false
@export var timer: float = 0.0

var current_state: int = 0

func interact():
	match current_state:
		0:
			current_state += 1
			animation_controller.play(str(current_state))
			InteractionManager.evaluate_highest_priority_interaction()
		1:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == required_pickup:
				current_state += 1
				if remove_pickup_on_interaction:
					InteractionManager.remove_pickup_requested.emit()
				animation_controller.play(str(current_state))
				InteractionManager.evaluate_highest_priority_interaction()
				is_interactable = false
				await get_tree().create_timer(1).timeout
				animation_controller.play(str(current_state) + ".1")
				if crossout_task:
					InteractionManager.cross_out_task_requested.emit(object_name)

func _update_hud_container(_argument = null):
	match current_state:
		0:
			InteractionManager.show_interaction_container_requested.emit("[F] Open Cupboard", "main")
			if not _check_for_pickup():
				InteractionManager.hide_interaction_container_requested.emit("second")
		1:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == required_pickup:
				InteractionManager.show_interaction_container_requested.emit("[F] Insert Clean Dishes", "main")
				InteractionManager.hide_interaction_container_requested.emit("second")
			else:
				InteractionManager.show_interaction_container_requested.emit("Clean Dishes Required", "main", true)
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
