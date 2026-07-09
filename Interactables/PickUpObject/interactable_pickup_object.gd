class_name InteractablePickUpObject extends Interactable

func _ready() -> void:
	InteractionManager.object_picked.connect(_update_hud_container)
	InteractionManager.update_hud.connect(_update_hud_container)
	InteractionManager.enable_interactable_requested.connect(_on_enable_interactable_requested)
	InteractionManager.remove_pickup_from_floor_requested.connect(_on_remove_pickup_from_floor_requested)

func pick_up(object: Node):
	InteractionManager.object_picked.emit(object)

func put_down(object: Node):
	InteractionManager.object_put_down.emit(object)

func _on_remove_pickup_from_floor_requested(interactable: String):
	if object_name.replace(" ", "") == interactable:
		get_parent().queue_free()

func _update_hud_container(_argument = null):
	if InteractionManager.current_held_object == null:
		InteractionManager.show_interaction_container_requested.emit("[F] Pick Up " + object_name, "main")
		InteractionManager.hide_interaction_container_requested.emit("second")
	elif InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == self.get_parent().name:
		InteractionManager.show_interaction_container_requested.emit("[F] Put Down " + object_name, "main")
		InteractionManager.hide_interaction_container_requested.emit("second")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.register(self)
		if show_speech_bubble:
			speech_bubble_controller.show_speech_bubble()
		InteractionManager.evaluate_highest_priority_interaction()
