extends TextureButton

@export var max_rotation_degrees: float = 15.0
@export var speed: float = 5.0
@export var max_position_offset: float = 10.0
@export var offset_speed: float = 5.0
@export var play_rotation: bool = false
@export var play_movement: bool = false

var time: float = 0.0
var start_position: Vector2

func _ready() -> void:
	self.pressed.connect(_on_button_pressed)
	_calculate_pivot_center()
	start_position = position

func _process(delta: float) -> void:
	if play_rotation or play_movement:
		time += delta
	if play_rotation:
		var shake = sign(sin(time * speed))
		rotation = shake * deg_to_rad(max_rotation_degrees)
	else:
		rotation = 0.0
	if play_movement:
		var movement = sign(sin(time * offset_speed))
		position.y = start_position.y + (movement * max_position_offset)
	else:
		position.y = start_position.y

func _calculate_pivot_center():
	pivot_offset = size / 2

func _on_button_pressed():
	GameState.next_scene_requested.emit()
