class_name AnimationController extends Node

@export var sprite: AnimatedSprite2D
@export_enum("start", "empty_enter", "0") var animation_on_ready: String

var start_animation: StringName = &"start"
var end_animation: StringName = &"end"

func _ready() -> void:
	sprite.animation = StringName(animation_on_ready)					#NOTE
	sprite.frame = 0

func play(animation_name: String):
	sprite.play(StringName(animation_name))
	await sprite.animation_finished

func play_start():
	sprite.play(start_animation)
	
func play_end():
	sprite.play(end_animation)
	
func stop():
	sprite.stop()
	
func wait_on_finished():
	if sprite.is_playing():
		await sprite.animation_finished

func get_animation_duration():
	var animations: SpriteFrames = sprite.sprite_frames
	var frame_count = animations.get_frame_count(start_animation)
	var fps = animations.get_animation_speed(start_animation)
	
	if fps > 0:
		return (float(frame_count) / fps) / sprite.speed_scale
	return 0.0
