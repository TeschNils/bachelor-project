extends PointLight2D

@export var animated_sprite : AnimatedSprite2D

func _ready():
	animated_sprite.frame_changed.connect(_on_frame_changed)
	animated_sprite.animation_changed.connect(_on_frame_changed)
	enabled = false

func _on_frame_changed():
	var current_animation = animated_sprite.animation
	var current_frame = animated_sprite.frame
	
	if current_animation == "empty_enter" and current_frame == 2:
		enabled = true
	elif current_animation == "filled_enter" and current_frame == 2:
		enabled = true
	elif current_animation == "filled_leave" and current_frame == 2:
		enabled = false
	elif current_animation == "empty_leave" and current_frame == 2:
		enabled = false
	else:
		enabled = true
