class_name SimpleInteractableObject extends Node

@onready var interaction_label: Label = $Label
@export var text_interaction_start: String = ""
@export var text_interaction_exit: String = ""
@export var interaction_animation_name: String = ""
@export var visual_node: Node2D

@export_group("Player Interaction with Object")
@export var freeze_player: bool = false
@export var hide_player: bool = false
@export_enum("Animation Finished", "Input") var interactions_ends_on: String

var is_interactable: bool = true
var is_busy: bool = false

func _ready() -> void:
	visual_node.frame = 0
	interaction_label.hide()
	interaction_label.text = "Press [F] " + text_interaction_start #TODO #7

func play_animation(animation_name: String):
	if visual_node is AnimatedSprite2D:
		visual_node.play(animation_name)
	else:
		return

func start_interaction(player: CharacterBody2D):
	if freeze_player:
		player.set_physics_process(false)
	if hide_player:
		player.hide()
	var player_animation = player.get_node("AnimatedSprite2D")
	player_animation.play("idle_" + player.current_direction)
	
func exit_interaction(player: CharacterBody2D):
	if hide_player:
		player.show()
	if freeze_player:
		player.set_physics_process(true)
	is_busy = false
	interaction_label.text = "Press [F] " + text_interaction_start

func interact(player: CharacterBody2D):
	if is_busy and  interactions_ends_on == "Input":
		if visual_node is AnimatedSprite2D:
			visual_node.stop()
		exit_interaction(player)
		return
	
	if is_interactable:
		is_busy = true
		start_interaction(player)
		play_animation(interaction_animation_name)
		
		if interactions_ends_on == "Animation Finished":
			if visual_node is AnimatedSprite2D:
				await visual_node.animation_finished
				exit_interaction(player)
		elif interactions_ends_on == "Input":
			interaction_label.text = "Press [F] " + text_interaction_exit

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if body.name == "Player":
		body.current_interactable = self
		interaction_label.show()

func _on_area_2d_body_exited(body: CharacterBody2D) -> void:
	if body.name == "Player":
		body.current_interactable = null
		interaction_label.hide()
		
