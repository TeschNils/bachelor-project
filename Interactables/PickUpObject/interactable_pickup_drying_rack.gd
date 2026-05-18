class_name InteractablePickUpDryingRack extends InteractablePickUpObject

func put_down(object: Node):
	InteractionManager.instantiate_interactable_requested.emit(object, "DryingRack")
