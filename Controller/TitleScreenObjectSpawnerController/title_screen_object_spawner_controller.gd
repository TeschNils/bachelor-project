extends Node2D

@onready var base_object_scene: PackedScene = preload("res://Objects/title_screen_object.tscn")

@export var textures: Array[Texture2D] = []
@export var spawn_timer: Timer

func _ready() -> void:
	randomize()
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	spawn_timer.start()

func _on_spawn_timer_timeout() -> void:
	if not base_object_scene or textures.is_empty():
		return
		
	var new_object = base_object_scene.instantiate() as RigidBody2D
	if not new_object:
		return
		
	var random_index = randi() % textures.size()
	var random_texture = textures[random_index]
	
	var sprite = new_object.get_node("Sprite2D") as Sprite2D
	if sprite:
		sprite.texture = random_texture
		var random_scale = randf_range(0.5, 1.0)
		sprite.scale = Vector2(random_scale, random_scale)
	
	var random_x = randf_range(0.0, 1920.0)
	new_object.global_position = Vector2(random_x, global_position.y)
	
	add_child(new_object)
	
	var random_angle = randf_range(PI / 4.0, 3.0 * PI / 4.0)
	var random_speed = randf_range(300.0, 600.0)
	
	new_object.linear_velocity = Vector2.from_angle(random_angle) * random_speed
	new_object.angular_velocity = randf_range(-5.0, 5.0)
