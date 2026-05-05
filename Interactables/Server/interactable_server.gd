class_name InteractableServer extends Interactable

@export_enum("text", "image", "video") var server_type: String
@export var max_modules: int
var current_modules: int = 0

func add_module():
	if current_modules < max_modules and AIManager.current_held_module == server_type:
		current_modules += 1
		print("current_modules: " + str(current_modules))					#NOTE
		AIManager.update_module_count_requested.emit(server_type, 1)
		AIManager.current_held_module = ""
		InteractionManager.module_placed.emit()
		print(AIManager.current_held_module)								#NOTE
		_update_sprite()
		_update_hud_container()
		AIManager.enable_buzzer_requested.emit()
	else:
		print("kein Modul in der Hand")

func remove_module():
	if current_modules > 0 and AIManager.current_held_module.is_empty():
		current_modules -= 1
		print("current_modules: " + str(current_modules))					#NOTE
		AIManager.update_module_count_requested.emit(server_type, -1)
		AIManager.current_held_module = server_type
		InteractionManager.module_picked.emit(AIManager.current_held_module)
		print(AIManager.current_held_module)								#NOTE
		_update_sprite()
		_update_hud_container()
		AIManager.enable_buzzer_requested.emit()
	elif current_modules > 0 and not AIManager.current_held_module.is_empty():
		print("Hand voll")
	else:
		print("Kein Modul in Serverrack")

func _update_sprite():
	if current_modules == 0:
		animation_controller.play("empty")
	elif current_modules > 0 and current_modules < max_modules:
		animation_controller.play("filled")
	elif current_modules == max_modules:
		animation_controller.play("full")

func _update_hud_container():
	if current_modules == 0:
		InteractionManager.show_interaction_container_requested.emit("[E] Add Module", "main")
		InteractionManager.hide_interaction_container_requested.emit("second")
	elif current_modules > 0 and current_modules < max_modules:
		InteractionManager.show_interaction_container_requested.emit("[E] Add Module", "main")
		InteractionManager.show_interaction_container_requested.emit("[Q] Remove Module", "second")
	elif current_modules == max_modules:
		InteractionManager.show_interaction_container_requested.emit("[Q] Remove Module", "second")
		InteractionManager.hide_interaction_container_requested.emit("main")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.register(self)
		if show_speech_bubble:
			speech_bubble_controller.show_speech_bubble()
		_update_hud_container()

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.unregister(self)
		if show_speech_bubble:
			speech_bubble_controller.hide_speech_bubble()
		if not InteractionManager.current_interactable_list.is_empty():
			for interactable in InteractionManager.current_interactable_list:
				if not interactable.is_interactable and interactable is not InteractableServer:
					InteractionManager.hide_interaction_container_requested.emit("all")
		else:
			InteractionManager.hide_interaction_container_requested.emit("all")
