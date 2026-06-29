class_name ServerbotOccluderController extends Node

@export var animated_sprite: AnimatedSprite2D

@export var occ_idle: LightOccluder2D
@export var occ_right: LightOccluder2D
@export var occ_left: LightOccluder2D

func _ready():
	animated_sprite.frame_changed.connect(_on_frame_changed)
	animated_sprite.animation_changed.connect(_on_frame_changed)
	occ_idle.hide()
	occ_right.hide()
	occ_left.hide()
	_on_frame_changed()

func _on_frame_changed():
	var current_animation = animated_sprite.animation
	var current_frame = animated_sprite.frame
	
	if current_animation == "idle":
		occ_idle.show()
		occ_right.hide()
		occ_left.hide()
	elif current_animation == "walk_right" and current_frame == 1:
		occ_idle.hide()
		occ_right.show()
		occ_left.hide()
	elif current_animation == "walk_right" and current_frame == 2:
		occ_idle.hide()
		occ_right.show()
		occ_left.hide()
	elif current_animation == "walking_right":
		occ_idle.hide()
		occ_right.show()
		occ_left.hide()
	elif current_animation == "walk_left" and current_frame == 1:
		occ_idle.hide()
		occ_right.hide()
		occ_left.show()
	elif current_animation == "walk_left" and current_frame == 2:
		occ_idle.hide()
		occ_right.hide()
		occ_left.show()
	elif current_animation == "walking_left":
		occ_idle.hide()
		occ_right.hide()
		occ_left.show()
