class_name InteractablePickUpModule extends InteractablePickUpObject

@export_enum("text", "image", "video") var type: String

func _update_hud_container(_argument = null):
	if AIManager.current_held_module == "":
		InteractionManager.show_interaction_container_requested.emit("[X] Pick Up " + object_name, "second")
		if not _check_for_io():
			InteractionManager.hide_interaction_container_requested.emit("main")
	elif AIManager.current_held_module != "" and AIManager.current_held_module == type:
		InteractionManager.show_interaction_container_requested.emit("[X] Put Down " + object_name, "second")
		if not _check_for_io():
			InteractionManager.hide_interaction_container_requested.emit("main")

func _check_for_io():
	for i in InteractionManager.current_interactable_list:
		if i is InteractableServer and i.is_interactable:
			return true
		elif i is InteractableServerSpawner and i.is_interactable:
			return true
	return false
