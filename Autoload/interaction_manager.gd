extends Node

var current_interactable: Interactable = null

signal player_interaction_started(target: Interactable)
signal player_interaction_ended(target: Interactable)
@warning_ignore("unused_signal")
signal player_start_interaction_requested(interactable: Interactable)
@warning_ignore("unused_signal")
signal player_end_interaction_requested
@warning_ignore("unused_signal")
signal update_operational_costs_requested(energy: int, water: int)
@warning_ignore("unused_signal")
signal show_interaction_container_requested(text: String)
@warning_ignore("unused_signal")
signal hide_interaction_container_requested
@warning_ignore("unused_signal")
signal popup_text_requested
@warning_ignore("unused_signal")
signal hide_popup_button_requested(target: PopupController)
@warning_ignore("unused_signal")
signal instantiate_task_requested(key: String)
@warning_ignore("unused_signal")
signal cross_out_task_requested(key: String)
@warning_ignore("unused_signal")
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
		
