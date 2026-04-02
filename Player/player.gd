extends CharacterBody2D

@export var speed: int = 160
var input_axis: Vector2 = Vector2.ZERO
var current_direction_name: String = "south_west"

func _ready() -> void:
	InteractionManager.player_direction_changed.connect(_on_direction_changed)

func _on_direction_changed(direction: Vector2) -> void:
	input_axis = direction

func _physics_process(_delta: float) -> void:
	velocity = input_axis * speed
	if input_axis.length() > 0:
		current_direction_name = _get_direction_name(input_axis)
		_play_animation("walk")
	else:
		_play_animation("idle")
	move_and_slide()

func stop_movement():
	input_axis = Vector2.ZERO
	velocity = Vector2.ZERO
	_play_animation("idle")

func _get_direction_name(v: Vector2) -> String:
	if v.x > 0 and v.y < 0: return "north_east"
	if v.x > 0 and v.y > 0: return "south_east"
	if v.x < 0 and v.y > 0: return "south_west"
	if v.x < 0 and v.y < 0: return "north_west"
	return current_direction_name

func _play_animation(state: String) -> void:
	var anim_name = state + "_" + current_direction_name
	$AnimatedSprite2D.play(anim_name)
