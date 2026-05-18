class_name InteractableDesktop extends Interactable

func show_ai_interface():
	InteractionManager.show_ai_interface_requested.emit()
