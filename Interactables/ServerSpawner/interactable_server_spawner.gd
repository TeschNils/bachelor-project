class_name InteractableServerSpawner extends Interactable

@export_enum("text", "image", "video") var server_type: String

func spawn_server():
	if AIManager.current_held_module.is_empty():
		AIManager.current_held_module = server_type
		InteractionManager.module_picked.emit(AIManager.current_held_module)
	else:
		print("Hand voll")
