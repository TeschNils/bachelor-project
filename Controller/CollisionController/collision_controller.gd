class_name CollisionController extends Node

@export var collision_shape: Node2D

func enable_collision():
	collision_shape.disabled = false
	
func disable_collision():
	collision_shape.disabled = true
