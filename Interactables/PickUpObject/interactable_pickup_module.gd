class_name InteractablePickUpModule extends InteractablePickUpObject

@export_enum("text", "image", "video") var type: String

func _update_hud_container(_argument = null):
	if AIManager.current_held_module == "":
		InteractionManager.show_interaction_container_requested.emit("[F] Pick Up " + object_name, "main")
		InteractionManager.hide_interaction_container_requested.emit("second")
	elif AIManager.current_held_module != "" and AIManager.current_held_module == type:
		InteractionManager.show_interaction_container_requested.emit("[F] Put Down " + object_name, "main")
		InteractionManager.hide_interaction_container_requested.emit("second")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.register(self)
		if show_speech_bubble:
			speech_bubble_controller.show_speech_bubble()
		#var server_in_list = false
		#for interactable in InteractionManager.current_interactable_list:
			#if interactable is InteractableServer:
				#server_in_list = true
				#break
		if InteractionManager.current_interactable_list.size() == 1:
			_update_hud_container()
