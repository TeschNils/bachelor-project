class_name InteractionManager extends Resource

var current_interactable: Interactable = null

@warning_ignore("unused_signal")
signal player_start_interaction_requested(interactable: Interactable)
@warning_ignore("unused_signal")
signal player_end_interaction_requested
@warning_ignore("unused_signal")
signal update_operational_costs_requested(energy: String, water: String)

func register(interactable: Interactable):
	current_interactable = interactable
	
func unregister():
	current_interactable = null

func interact():
	if current_interactable != null:
		if current_interactable.is_interactable and current_interactable.is_busy:
			if current_interactable.has_method("end_interaction"):
				current_interactable.end_interaction()
				return
			else:
				return
		
		if current_interactable.is_interactable and not current_interactable.is_busy:
			current_interactable.start_interaction()
			
		
