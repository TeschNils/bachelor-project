class_name AnimationController extends Node

@export var sprite: AnimatedSprite2D

var start_animation: StringName = &"start"
var end_animation: StringName = &"end"

func _ready() -> void:
	sprite.animation = start_animation
	sprite.frame = 0

func play_start():
	sprite.play(start_animation)
	
func play_end():
	sprite.play(end_animation)
	
func stop():
	sprite.stop()
	
func wait_on_finished():
	if sprite.is_playing():
		await sprite.animation_finished
