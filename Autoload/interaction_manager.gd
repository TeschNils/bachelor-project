extends Node

var current_interactable: Interactable = null

#Interactable
signal player_interaction_started(target: Interactable)
signal player_interaction_ended(target: Interactable)
#Player
signal player_direction_changed(direction: Vector2)
signal player_start_interaction_requested(interactable: Interactable)
signal player_end_interaction_requested
#HUD
signal update_operational_costs_requested(energy: int, water: int)
signal show_interaction_container_requested(text: String)
signal hide_interaction_container_requested
#PopUp
signal popup_text_requested
signal hide_popup_button_requested(target: PopupController)
#Tasklist
signal instantiate_task_requested(key: String, index: int)
signal cross_out_task_requested(key: String)
signal task_crossed_out(key: String)
signal remove_task_requested(key: String)

func register(interactable: Interactable):
	current_interactable = interactable
	
func unregister():
	current_interactable = null

func interact():
	if current_interactable != null:
		if current_interactable.is_interactable and current_interactable.is_busy:
			if current_interactable is InteractableInput:
				self.player_interaction_ended.emit(current_interactable)
				return
			else:
				return
		elif current_interactable.is_interactable and not current_interactable.is_busy:
			self.player_interaction_started.emit(current_interactable)
		elif not current_interactable.is_interactable:
			return
		
