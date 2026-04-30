extends Node

@onready var scenes: Dictionary[String, PackedScene] = {
	"Apartment": preload("res://Objects/Apartment/apartment.tscn"),
	"Serverroom": preload("res://Scenes/server_room.tscn"),
	"Node2D": preload("res://Scenes/node_2d.tscn"),
	"Req": preload("res://Objects/Serverroom/requirements_display.tscn")
}

var scene_root: Node

signal instantiate_scene_requested(scene: String)
signal remove_scene_requested(scene: String)
signal swap_scene_requested(to_scene: String)
signal root_registered

func _ready() -> void:
	self.instantiate_scene_requested.connect(_instantiate_scene)
	self.remove_scene_requested.connect(_remove_scene)
	self.swap_scene_requested.connect(_swap_scene)

func register_as_root(node: Node):
	scene_root = node

func _instantiate_scene(requested_scene: String):
	var blueprint = scenes.get(requested_scene)
	if blueprint:
		scene_root.add_child(blueprint.instantiate())

func _remove_scene(requested_scene: String):
	scene_root.get_node(requested_scene).queue_free()

func _swap_scene(to_scene: String):
	var apartment = scene_root.get_node("Node2D")
	for child in scene_root.get_children():
		if child.name != "Node2D":
			child.queue_free()
	if to_scene != "Node2D":
		_instantiate_scene(to_scene)
		apartment.hide()
		apartment.process_mode = Node.PROCESS_MODE_DISABLED
	elif to_scene == "Node2D":
		apartment.show()
		apartment.process_mode = Node.PROCESS_MODE_INHERIT
