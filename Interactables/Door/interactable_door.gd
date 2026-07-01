class_name InteractableDoor extends Interactable

@export_enum("Office", "Childsroom", "Kitchen", "Livingroom", "Hallway", "Bathroom") var from_room: String
@export_enum("Office", "Childsroom", "Kitchen", "Livingroom", "Hallway", "Bathroom") var to_room: String

func exit_room():
	SceneManager.swap_scene_requested.emit(from_room, to_room)
