class_name InteractableDryingRack extends InteractableAnimation

@export var required_pickup: String = ""
@export var remove_pickup_on_interaction: bool = false
@export var timer: float = 0.0

var current_state: int = 0

func interact():
	match current_state:
		0:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == required_pickup:
				current_state += 1
				if remove_pickup_on_interaction:
					InteractionManager.remove_pickup_requested.emit()
					animation_controller.play(str(current_state))
					if crossout_task:
						InteractionManager.cross_out_task_requested.emit(object_name)
					is_interactable = false
			elif InteractionManager.current_held_object == null:
				self.get_parent().queue_free()
				InteractionManager.give_player_pickup_requested.emit("DryingRack")

func _update_hud_container(_argument = null):
	match current_state:
		0:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == required_pickup:
				InteractionManager.show_interaction_container_requested.emit("[F] Hang Laundry", "main")
				InteractionManager.hide_interaction_container_requested.emit("second")
			elif InteractionManager.current_held_object == null:
				InteractionManager.show_interaction_container_requested.emit("Wet Laundry Required", "main", true)
				InteractionManager.show_interaction_container_requested.emit("[F] Pick Up " + object_name,"second")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.register(self)
		if show_popup:
			popup_controller.show_popup()
		if show_speech_bubble:
			speech_bubble_controller.show_speech_bubble()
		InteractionManager.evaluate_highest_priority_interaction()
