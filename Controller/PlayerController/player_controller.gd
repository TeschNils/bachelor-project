class_name PlayerController extends Node

@export var player: CharacterBody2D

func _ready() -> void:
	InteractionManager.player_start_interaction_requested.connect(_on_start_interaction_requested)
	InteractionManager.player_end_interaction_requested.connect(_on_end_interaction_requested)
	
func _on_start_interaction_requested(interactable: Interactable):
	if interactable.freeze_player:
		freeze()
	if interactable.hide_player:
		hide()
	_play_idle_animation()

func _on_end_interaction_requested():
	show()
	unfreeze()

func freeze():
	player.set_physics_process(false)
	
func unfreeze():
	player.set_physics_process(true)
	
func hide():
	player.hide()
	
func show():
	player.show()
	
func _play_idle_animation():
	var player_animation = player.get_node("AnimatedSprite2D")
	player_animation.play("idle_" + player.current_direction)
