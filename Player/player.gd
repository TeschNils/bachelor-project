extends CharacterBody2D

@export var speed: int = 300
var input_axis: Vector2 = Vector2.ZERO
var current_direction_name: String = ""

func _ready() -> void:
	$AnimatedSprite2D.play("idle")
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

func _get_direction_name(vector: Vector2) -> String:
	if vector.x > 0:
		return "right"
	if vector.x < 0:
		return "left"
	return current_direction_name

func _play_animation(state: String) -> void:
	if state == "idle":
		$AnimatedSprite2D.play("idle")
		return
	var anim_name = state + "_" + current_direction_name
	$AnimatedSprite2D.play(anim_name)
