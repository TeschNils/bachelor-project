class_name PlayerController extends Node

@export var player: CharacterBody2D

func _ready() -> void:
	InteractionManager.player_start_interaction_requested.connect(_on_start_interaction_requested)
	InteractionManager.player_end_interaction_requested.connect(_on_end_interaction_requested)
	InteractionManager.module_picked.connect(_on_module_picked)
	InteractionManager.module_placed.connect(_on_module_placed)

func freeze():
	player.set_physics_process(false)

func unfreeze():
	player.set_physics_process(true)

func hide():
	player.hide()

func show():
	player.show()

func _on_start_interaction_requested(interactable: Interactable):
	if interactable.freeze_player:
		freeze()
	if interactable.hide_player:
		hide()
	player.stop_movement()

func _on_end_interaction_requested():
	show()
	unfreeze()

func _play_idle_animation():
	var player_animation = player.get_node("AnimatedSprite2D")
	player_animation.play("idle_" + player.current_direction)

func _on_module_picked(module: String):
	if module == "text":
		player.speed = 280
	elif module == "image":
		player.speed = 200
	elif module == "video":
		player.speed = 50

func _on_module_placed():
	player.speed = 300
