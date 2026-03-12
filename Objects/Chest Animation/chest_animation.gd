extends Node2D

@export var interactable: InteractableAnimation

func _ready() -> void:
	interactable.player_interaction_started.connect(open)

func open():
	interactable.start_visual_interaction()
	interactable.animation_controller.play_start()
	interactable.calculate_operational_costs()
	await interactable.animation_controller.wait_on_finished() #Animation muss lang genug sein, um max Verbrauch anzuzeigen
	interactable.end_visual_interaction()
