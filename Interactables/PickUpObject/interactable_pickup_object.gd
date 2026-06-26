class_name InteractablePickUpObject extends Interactable

func _ready() -> void:
	InteractionManager.object_picked.connect(_update_hud_container)
	InteractionManager.update_hud.connect(_update_hud_container)
	InteractionManager.enable_interactable_requested.connect(_on_enable_interaction_requested)

func pick_up(object: Node):
	InteractionManager.object_picked.emit(object)

func put_down(object: Node):
	InteractionManager.object_put_down.emit(object)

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
		var door_in_list = false
		for interactable in InteractionManager.current_interactable_list:
			if interactable is InteractableDoor:
				door_in_list = true
				break
		if not door_in_list and is_interactable:
			_update_hud_container()
