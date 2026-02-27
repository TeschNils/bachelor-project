class_name SimpleInteractableObject extends Node

@onready var interaction_label: Label = $Label
@export var interaction_text: String = ""
@export var interaction_animation_name: String = ""
@export var visual_node: Node2D

func _ready() -> void:
	visual_node.frame = 0
	interaction_label.hide()
	interaction_label.text = "Press [F] " + interaction_text #TODO #7

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if body.name == "Player":
		body.current_interactable = self
		interaction_label.show()

func _on_area_2d_body_exited(body: CharacterBody2D) -> void:
	if body.name == "Player":
		body.current_interactable = null
		interaction_label.hide()
		
