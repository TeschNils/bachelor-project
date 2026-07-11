extends CharacterBody2D

@export var speed: int = 960
var input_axis: Vector2 = Vector2.ZERO
var current_direction_name: String = ""
var last_direction_name: String = ""
var is_walking: bool = false

func _ready() -> void:
	$AnimatedSprite2D.play("idle")
	InteractionManager.player_direction_changed.connect(_on_direction_changed)

func _on_direction_changed(direction: Vector2) -> void:
	input_axis = direction

func _physics_process(_delta: float) -> void:
	if not GameState.show_hints:
		velocity = input_axis * speed
		if input_axis.length() > 0:
			current_direction_name = _get_direction_name(input_axis)
			if not is_walking or last_direction_name != current_direction_name:
				last_direction_name = current_direction_name
				_play_animation("walk")
		else:
			_play_animation("idle")
	move_and_slide()

func get_current_direction():
	return current_direction_name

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
		is_walking = false
		if $AnimatedSprite2D.animation == "idle":
			return
		$AnimatedSprite2D.stop()
		$AnimatedSprite2D.play("idle")
		return
	elif state == "walk":
		var animation_name = "walk_" + current_direction_name
		$AnimatedSprite2D.play(animation_name)
		await $AnimatedSprite2D.animation_finished
		is_walking = true
		animation_name = "walking_" + current_direction_name
		$AnimatedSprite2D.play(animation_name)
