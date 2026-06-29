class_name ServerbotLightController extends Node

@export var animated_sprite : AnimatedSprite2D
@export var light_right: PointLight2D
@export var light_left: PointLight2D
@export var light_idle: PointLight2D
@export var light_idle_right: PointLight2D
@export var light_idle_left: PointLight2D
@export var light_idle_transition_both: PointLight2D
@export var light_idle_transition_right: PointLight2D

func _ready():
	animated_sprite.frame_changed.connect(_on_frame_changed)
	animated_sprite.animation_changed.connect(_on_frame_changed)
	light_right.enabled = false
	light_left.enabled = false
	light_idle.enabled = false
	light_idle_right.enabled = false
	light_idle_left.enabled = false
	light_idle_transition_both.enabled = false
	light_idle_transition_right.enabled = false
	_on_frame_changed()

func _on_frame_changed():
	var current_animation = animated_sprite.animation
	var current_frame = animated_sprite.frame
	
	if current_animation == "walk_left" and current_frame == 1:
		light_left.enabled = true
		light_right.enabled = false
		light_idle.enabled = false
		light_idle_right.enabled = false
		light_idle_left.enabled = false
		light_idle_transition_both.enabled = false
		light_idle_transition_right.enabled = false
	elif current_animation == "walk_right" and current_frame == 1:
		light_right.enabled = true
		light_left.enabled = false
		light_idle.enabled = false
		light_idle_right.enabled = false
		light_idle_left.enabled = false
		light_idle_transition_both.enabled = false
		light_idle_transition_right.enabled = false
	elif current_animation == "idle" and current_frame == 0:
		light_idle.enabled = true
		light_right.enabled = false
		light_left.enabled = false
		light_idle_right.enabled = false
		light_idle_left.enabled = false
		light_idle_transition_both.enabled = false
		light_idle_transition_right.enabled = false
	elif current_animation == "idle" and current_frame == 1 or current_frame == 7:
		light_idle_transition_right.enabled = true
		light_right.enabled = false
		light_left.enabled = false
		light_idle.enabled = false
		light_idle_right.enabled = false
		light_idle_left.enabled = false
		light_idle_transition_both.enabled = false
	elif current_animation == "idle" and current_frame == 2 or current_frame == 6:
		light_right.enabled = false
		light_left.enabled = false
		light_idle.enabled = false
		light_idle_right.enabled = true
		light_idle_left.enabled = false
		light_idle_transition_both.enabled = false
		light_idle_transition_right.enabled = false
	elif current_animation == "idle" and current_frame == 3 or current_frame == 5:
		light_right.enabled = false
		light_left.enabled = false
		light_idle.enabled = false
		light_idle_right.enabled = false
		light_idle_left.enabled = false
		light_idle_transition_both.enabled = true
		light_idle_transition_right.enabled = false
	elif current_animation == "idle" and current_frame == 4:
		light_right.enabled = false
		light_left.enabled = false
		light_idle.enabled = false
		light_idle_right.enabled = false
		light_idle_left.enabled = true
		light_idle_transition_both.enabled = false
		light_idle_transition_right.enabled = false
