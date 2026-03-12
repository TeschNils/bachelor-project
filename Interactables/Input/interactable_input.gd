class_name InteractableInput extends Interactable

signal player_interaction_ended

func end_interaction():
	player_interaction_ended.emit()

func start_visual_interaction():
	super()
	label_controller.set_endtext()
	
func end_visual_interaction():
	label_controller.set_starttext()
	super()
