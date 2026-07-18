extends Node

@onready var scenes: Dictionary[String, PackedScene] = {
	"MainMenu": preload("res://Scenes/title_screen.tscn"),
	"AlarmClock": preload("res://Scenes/alarm_clock.tscn"),
	"Apartment": preload("res://Scenes/apartment.tscn"),
	"Office": preload("res://Scenes/office.tscn"),
	"Serverroom": preload("res://Scenes/server_room.tscn"),
	"Kitchen": preload("res://Scenes/kitchen.tscn"),
	"Childsroom": preload("res://Scenes/childrens_room.tscn"),
	"Livingroom": preload("res://Scenes/living_room.tscn"),
	"Bathroom": preload("res://Scenes/bathroom.tscn"),
	"Hallway": preload("res://Scenes/hallway.tscn"),
	"Credits": preload("res://Scenes/credits.tscn")
}

var scene_root: Node

signal instantiate_scene_requested(scene: String)
signal remove_scene_requested(scene: String)
signal swap_scene_requested(from_scene: String, to_scene: String)
signal root_registered
signal scene_switched(from_scene: String, to_scene: String)

func _ready() -> void:
	self.instantiate_scene_requested.connect(_instantiate_scene)
	self.remove_scene_requested.connect(_remove_scene)
	self.swap_scene_requested.connect(_swap_scene)
	InteractionManager.disable_apartment_process_requested.connect(_on_disable_apartment_process_requested)
	InteractionManager.enabale_apartment_process_requested.connect(_on_enabale_apartment_process_requested)

func register_as_root(node: Node):
	scene_root = node

func _instantiate_scene(requested_scene: String):
	var blueprint = scenes.get(requested_scene)
	if blueprint:
		scene_root.add_child(blueprint.instantiate())

func _remove_scene(requested_scene: String):
	if scene_root.get_node(requested_scene):
		scene_root.get_node(requested_scene).queue_free()

func _swap_scene(from_scene: String, to_scene: String):
	var apartment = scene_root.get_node("Apartment")
	if to_scene == "Serverroom":
		GameState.is_serverroom = true
		if GameState.is_first_time_serverroom:
			GameState.is_first_time_serverroom = false
			InteractionManager.show_hints_requested.emit()
		AIManager.current_held_module = ""
		_instantiate_scene(to_scene)
		apartment.get_node(from_scene).hide()
		apartment.get_node(from_scene).process_mode = Node.PROCESS_MODE_DISABLED
	elif to_scene == "Office" and from_scene == "Serverroom":
		GameState.is_serverroom = false
		for child in scene_root.get_children():
			if child.name == "Serverroom":
				child.process_mode = Node.PROCESS_MODE_DISABLED
				child.queue_free()
		apartment.get_node("Office").show()
		apartment.get_node("Office").process_mode = Node.PROCESS_MODE_INHERIT
	elif to_scene == "Credits":
		_instantiate_scene(to_scene)
		apartment.get_node(from_scene).hide()
		apartment.get_node(from_scene).process_mode = Node.PROCESS_MODE_DISABLED
	else:
		apartment.get_node(from_scene).hide()
		apartment.get_node(from_scene).process_mode = Node.PROCESS_MODE_DISABLED
		apartment.get_node(to_scene).show()
		apartment.get_node(to_scene).process_mode = Node.PROCESS_MODE_INHERIT
	await get_tree().process_frame
	self.scene_switched.emit(from_scene, to_scene)

func _on_disable_apartment_process_requested():
	var apartment = scene_root.get_node("Apartment")
	if apartment:
		apartment.process_mode = Node.PROCESS_MODE_DISABLED

func _on_enabale_apartment_process_requested():
	var apartment = scene_root.get_node("Apartment")
	if apartment:
		apartment.process_mode = Node.PROCESS_MODE_INHERIT
