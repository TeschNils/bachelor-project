class_name InteractableServer extends Interactable

@export_enum("text", "image", "video") var server_type: String
@export var max_modules: int
var current_modules: int = 0
var player_near: bool = false
var added: bool = false
var removed: bool = false

func add_module():
	if current_modules < max_modules and AIManager.current_held_module == server_type:
		current_modules += 1
		added = true
		print("current_modules: " + str(current_modules))					#NOTE
		AIManager.update_module_count_requested.emit(server_type, 1)
		InteractionManager.remove_pickup_requested.emit()
		print(AIManager.current_held_module)								#NOTE
		_update_sprite()
		_update_hud_container()
		AIManager.enable_buzzer_requested.emit()
	else:
		print("kein Modul in der Hand")

func remove_module():
	if current_modules > 0 and AIManager.current_held_module.is_empty():
		current_modules -= 1
		removed = true
		print("current_modules: " + str(current_modules))					#NOTE
		AIManager.update_module_count_requested.emit(server_type, -1)
		InteractionManager.give_player_pickup_requested.emit(server_type)
		print(AIManager.current_held_module)								#NOTE
		_update_sprite()
		_update_hud_container()
		AIManager.enable_buzzer_requested.emit()
	elif current_modules > 0 and not AIManager.current_held_module.is_empty():
		print("Hand voll")
	else:
		print("Kein Modul in Serverrack")

func _update_sprite():
	var was_added = added
	var was_removed = removed
	added = false
	removed = false
	
	if was_added:
		if current_modules > 0 and current_modules < max_modules:
			await animation_controller.play("filled_add")
		elif current_modules == max_modules:
			await animation_controller.play("full_add")
		added = false
	elif was_removed:
		if current_modules == 0:
			await animation_controller.play("empty_remove")
		elif current_modules > 0 and current_modules < max_modules:
			await animation_controller.play("filled_remove")
		removed = false
	else:
		if current_modules == 0 and not player_near:
			await animation_controller.play("empty_leave")
		elif current_modules == 0 and player_near:
			await animation_controller.play("empty_enter")
		elif current_modules > 0 and current_modules < max_modules and not player_near:
			await animation_controller.play("filled_leave")
		elif current_modules > 0 and current_modules < max_modules and player_near:
			await animation_controller.play("filled_enter")
		elif current_modules == max_modules and not player_near:
			await animation_controller.play("full_leave")
		elif current_modules == max_modules and player_near:
			await animation_controller.play("full_enter")

func _update_hud_container():
	var format_string = "%s Module Required"
	var actual_string = format_string % server_type.to_pascal_case()
	if current_modules == 0 and AIManager.current_held_module == server_type:
		InteractionManager.show_interaction_container_requested.emit("[E] Add Module", "main")
		InteractionManager.hide_interaction_container_requested.emit("second")
	elif current_modules > 0 and current_modules < max_modules and AIManager.current_held_module == server_type:
		InteractionManager.show_interaction_container_requested.emit("[E] Add Module", "main")
		InteractionManager.hide_interaction_container_requested.emit("second")
	elif current_modules > 0 and current_modules < max_modules and AIManager.current_held_module.is_empty():
		InteractionManager.show_interaction_container_requested.emit(actual_string, "main", true)
		InteractionManager.show_interaction_container_requested.emit("[Q] Remove Module", "second")
	elif current_modules == max_modules and AIManager.current_held_module.is_empty():
		InteractionManager.show_interaction_container_requested.emit("Server Full", "main", true)
		InteractionManager.show_interaction_container_requested.emit("[Q] Remove Module", "second")
	elif current_modules == max_modules and AIManager.current_held_module == server_type:
		InteractionManager.show_interaction_container_requested.emit("Server Full", "main", true)
		InteractionManager.hide_interaction_container_requested.emit("second")
	else:
		InteractionManager.show_interaction_container_requested.emit(actual_string, "main", true)
		InteractionManager.hide_interaction_container_requested.emit("second")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.register(self)
		player_near = true
		if show_speech_bubble:
			speech_bubble_controller.show_speech_bubble()
		_update_hud_container()
		_update_sprite()

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.unregister(self)
		player_near = false
		if show_speech_bubble:
			speech_bubble_controller.hide_speech_bubble()
		if not InteractionManager.current_interactable_list.is_empty():
			for interactable in InteractionManager.current_interactable_list:
				if not interactable.is_interactable and interactable is not InteractableServer:
					InteractionManager.hide_interaction_container_requested.emit("all")
				elif interactable is InteractablePickUpModule and not AIManager.current_held_module.is_empty():
					InteractionManager.update_hud.emit()
				elif interactable is InteractablePickUpModule and AIManager.current_held_module.is_empty():
					InteractionManager.update_hud.emit()
		else:
			InteractionManager.hide_interaction_container_requested.emit("all")
		_update_sprite()
