extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		sprite.modulate.a = 0.2

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		sprite.modulate.a = 1.0
