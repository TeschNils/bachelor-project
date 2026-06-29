class_name BuzzerDisplayLightController extends Node

@export var animated_sprite : AnimatedSprite2D
@export var light_glare: PointLight2D
@export var light_cone: PointLight2D

func _ready():
	animated_sprite.frame_changed.connect(_on_frame_changed)
	animated_sprite.animation_changed.connect(_on_frame_changed)
	light_cone.enabled = false
	light_glare.enabled = false

func _on_frame_changed():
	var current_animation = animated_sprite.animation
	var current_frame = animated_sprite.frame
	
	if current_animation == "retract" and current_frame == 0:
		light_cone.enabled = true
		light_glare.enabled = true
	elif current_animation == "retract" and current_frame == 1:
		light_cone.enabled = false
		light_glare.enabled = false
	elif current_animation == "start" and current_frame == 3:
		light_cone.enabled = false
		light_glare.enabled = false
	elif current_animation == "start" and current_frame == 4:
		light_cone.enabled = true
		light_glare.enabled = true
	elif current_animation == "push":
		light_cone.enabled = true
		light_glare.enabled = true
	else:
		light_cone.enabled = false
		light_glare.enabled = false
