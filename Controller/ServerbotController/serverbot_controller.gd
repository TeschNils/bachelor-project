class_name ServerbotController extends Node

@export var player: CharacterBody2D

@onready var marker = player.get_node("Marker")

func _ready() -> void:
	InteractionManager.module_picked.connect(_on_module_picked)
	InteractionManager.module_placed.connect(_on_module_placed)
	InteractionManager.object_picked.connect(_on_object_picked)
	InteractionManager.object_put_down.connect(_on_object_put_down)
	InteractionManager.remove_pickup_requested.connect(_on_remove_pickup_requested)
	InteractionManager.give_player_pickup_requested.connect(_on_give_player_pickup_requested)
	InteractionManager.skip_button_pressed.connect(_on_skip_button_pressed)

func hide():
	player.hide()

func show():
	player.show()

func _on_skip_button_pressed(context: String):
	if context == "serverroom":
		player.speed = 700
		await get_tree().create_timer(2).timeout
		if AIManager.current_held_module == "video":
			player.speed = 200
			await get_tree().create_timer(2).timeout
			if AIManager.current_held_module == "video":
				InteractionManager.skip_button_requested.emit("serverroom")
		else:
			player.speed = 960

func _on_module_picked(module: String):
	if module == "text":
		player.speed = 900
	elif module == "image":
		player.speed = 600
	elif module == "video":
		player.speed = 200
		InteractionManager.skip_button_requested.emit("serverroom")

func _on_module_placed():
	player.speed = 960

func _on_give_player_pickup_requested(pickup: String):
	if get_parent().process_mode != PROCESS_MODE_DISABLED:
		var format_path = "res://Objects/Serverroom/PickUps/%s_module.tscn"
		var actual_path = format_path %pickup
		var blueprint_object = load(actual_path)
		marker.add_child(blueprint_object.instantiate())
		var instantiated_object = null
		for child in marker.get_children():
			if child.name == pickup.to_pascal_case() + "Module":
				instantiated_object = child
		if instantiated_object:
			instantiated_object.global_position = marker.global_position
			AIManager.current_held_module = instantiated_object.get_node("PickUpObject").type
			_on_module_picked(instantiated_object.get_node("PickUpObject").type)

func _on_object_picked(object: Node):
	if get_parent().process_mode != PROCESS_MODE_DISABLED:
		object.reparent(marker)
		object.global_position = marker.global_position
		AIManager.current_held_module = object.get_node("PickUpObject").type
		_on_module_picked(object.get_node("PickUpObject").type)

func _on_object_put_down(object: Node):
	if get_parent().process_mode != PROCESS_MODE_DISABLED:
		AIManager.current_held_module = ""
		var current_walking_direction = player.get_current_direction()
		object.reparent(self.get_parent())
		match current_walking_direction:
			"right":
				object.set_global_position(player.get_node("MarkerPutDownRight").global_position)
			"left":
				object.set_global_position(player.get_node("MarkerPutDownLeft").global_position)
			"":
				object.set_global_position(player.get_node("MarkerPutDownRight").global_position)
		InteractionManager.module_placed.emit()

func _on_remove_pickup_requested():
	for child in marker.get_children():
		AIManager.current_held_module = ""
		InteractionManager.module_placed.emit()
		child.queue_free()
