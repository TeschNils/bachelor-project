extends Node

@onready var apartment = preload("res://Objects/Apartment/apartment.tscn")
@onready var serverroom = preload("res://Scenes/server_room.tscn")
@onready var node_2d = preload("res://Scenes/node_2d.tscn")
@onready var req = preload("res://Objects/Serverroom/requirements_display.tscn")

@onready var scenes: Dictionary[String, PackedScene] = {
	"Apartment": apartment,
	"Serverroom": serverroom,
	"Node2D": node_2d,
	"Req": req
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
	for child in scene_root.get_children():
		child.queue_free()
	_instantiate_scene(to_scene)
