class_name InteractableLaundryBasket extends InteractableAnimation

@export var required_pickup: String = ""
@export var remove_pickup_on_interaction: bool = false
@export var timer: float = 0.0

var current_state: int = 0

func interact():
	match current_state:
		0:
			current_state += 1
			animation_controller.play(str(current_state))
			InteractionManager.give_player_pickup_requested.emit("Laundry")
			is_interactable = false
			InteractionManager.evaluate_highest_priority_interaction()

func _update_hud_container(_argument = null):
	match current_state:
		0:
			InteractionManager.show_interaction_container_requested.emit("[F] Take Laundry", "main")
			if not _check_for_pickup():
				InteractionManager.hide_interaction_container_requested.emit("second")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.register(self)
		if show_popup:
			popup_controller.show_popup()
		if show_speech_bubble:
			speech_bubble_controller.show_speech_bubble()
		InteractionManager.evaluate_highest_priority_interaction()
