class_name PlayerController extends Node

@export var player: CharacterBody2D

@onready var marker = player.get_node("Marker")

func _ready() -> void:
	InteractionManager.player_start_interaction_requested.connect(_on_start_interaction_requested)
	InteractionManager.player_end_interaction_requested.connect(_on_end_interaction_requested)
	InteractionManager.freeze_player_requested.connect(freeze)
	InteractionManager.unfreeze_player_requested.connect(unfreeze)
	InteractionManager.object_picked.connect(_on_object_picked)
	InteractionManager.object_put_down.connect(_on_object_put_down)
	SceneManager.scene_switched.connect(_on_scene_switched)
	InteractionManager.remove_pickup_requested.connect(_on_remove_pickup_requested)
	InteractionManager.give_player_pickup_requested.connect(_on_give_player_pickup_requested)
	InteractionManager.instantiate_interactable_requested.connect(_on_instantiate_interactable_requested)

func freeze():
	player._play_animation("idle")
	player.set_physics_process(false)

func unfreeze():
	player.set_physics_process(true)

func hide():
	player.hide()

func show():
	player.show()

func _on_start_interaction_requested(interactable: Interactable):
	if interactable.freeze_player:
		freeze()
	if interactable.hide_player:
		hide()
	player.stop_movement()

func _on_end_interaction_requested():
	show()
	unfreeze()

func _play_idle_animation():
	var player_animation = player.get_node("AnimatedSprite2D")
	player_animation.play("idle")

func _on_scene_switched(from_scene : String, to_scene : String):
	if from_scene == "Office" and to_scene == "Serverroom":
		return
	elif from_scene == "Serverroom" and to_scene == "Office":
		return
	elif InteractionManager.current_held_object != null and get_parent().process_mode != PROCESS_MODE_DISABLED and get_parent().name != "Serverroom":
		var object_to_be_spawned = InteractionManager.current_held_object.name
		var format_path = "res://Objects/Apartment/PickUps/%s.tscn"
		var actual_path = format_path %object_to_be_spawned
		var blueprint_object = load(actual_path)
		marker.add_child(blueprint_object.instantiate())
		var instantiated_object = null
		for child in marker.get_children():
			if child.name == object_to_be_spawned:
				instantiated_object = child
		if instantiated_object:
			instantiated_object.global_position = marker.global_position
			InteractionManager.current_held_object = instantiated_object
	elif get_parent().process_mode == PROCESS_MODE_DISABLED:
		for child in marker.get_children():
			child.queue_free()

func _on_give_player_pickup_requested(pickup: String):
	if get_parent().process_mode != PROCESS_MODE_DISABLED:
		if InteractionManager.current_held_object != null:
			_on_object_put_down(InteractionManager.current_held_object)
		var format_path = "res://Objects/Apartment/PickUps/%s.tscn"
		var actual_path = format_path %pickup
		var blueprint_object = load(actual_path)
		marker.add_child(blueprint_object.instantiate())
		var instantiated_object = null
		for child in marker.get_children():
			if child.name == pickup:
				instantiated_object = child
		if instantiated_object:
			instantiated_object.global_position = marker.global_position
			InteractionManager.current_held_object = instantiated_object

func _on_object_picked(object: Node):
	if get_parent().process_mode != PROCESS_MODE_DISABLED:
		InteractionManager.current_held_object = object
		object.reparent(marker)
		object.global_position = marker.global_position

func _on_object_put_down(object: Node):
	if get_parent().process_mode != PROCESS_MODE_DISABLED:
		InteractionManager.current_held_object = null
		var current_walking_direction = player.get_current_direction()
		object.reparent(self.get_parent())
		match current_walking_direction:
			"right":
				if abs(player.get_node("Camera2D").limit_right - player.get_node("MarkerPutDownRight").global_position.x) <= 100:
					object.set_global_position(player.get_node("MarkerPutDownLeft").global_position)
					return
				object.set_global_position(player.get_node("MarkerPutDownRight").global_position)
			"left":
				if abs(player.get_node("Camera2D").limit_left - player.get_node("MarkerPutDownLeft").global_position.x) <= 100:
					object.set_global_position(player.get_node("MarkerPutDownRight").global_position)
					return
				object.set_global_position(player.get_node("MarkerPutDownLeft").global_position)
			"":
				object.set_global_position(player.get_node("MarkerPutDownRight").global_position)

func _on_remove_pickup_requested():
	if get_parent().process_mode != PROCESS_MODE_DISABLED:
		for child in marker.get_children():
			InteractionManager.current_held_object = null
			child.queue_free()

func _on_instantiate_interactable_requested(object: Node, to_instantiate: String):
	if self.get_parent().process_mode != PROCESS_MODE_DISABLED:
		InteractionManager.current_held_object = null
		object.queue_free()
		var format_path = "res://Objects/Apartment/Advanced Objects/%s.tscn"
		var actual_path = format_path %to_instantiate
		var blueprint_object = load(actual_path)
		self.get_parent().add_child(blueprint_object.instantiate())
		var instantiated_object = null
		for child in self.get_parent().get_children():
			if child.name == to_instantiate:
				instantiated_object = child
		if instantiated_object:
			var current_walking_direction = player.get_current_direction()
			match current_walking_direction:
				"right":
					if abs(player.get_node("Camera2D").limit_right - player.get_node("MarkerPutDownRight").global_position.x) <= 100:
						instantiated_object.set_global_position(player.get_node("MarkerPutDownLeft").global_position)
						return
					instantiated_object.set_global_position(player.get_node("MarkerPutDownRight").global_position)
				"left":
					if abs(player.get_node("Camera2D").limit_left - player.get_node("MarkerPutDownLeft").global_position.x) <= 100:
						instantiated_object.set_global_position(player.get_node("MarkerPutDownRight").global_position)
						return
					instantiated_object.set_global_position(player.get_node("MarkerPutDownLeft").global_position)
