class_name InteractableAnimation extends Interactable

func start_visual_interaction():
	label_controller.hide_label()
	super()
	
func end_visual_interaction():
	super()
	if interaction_manager.current_interactable != null:
		label_controller.show_label()
