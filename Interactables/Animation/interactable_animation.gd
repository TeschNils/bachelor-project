class_name InteractableAnimation extends Interactable

func start_visual_interaction():
	popup_controller.hide_popup()
	super()
	
func end_visual_interaction():
	super()
	if interaction_manager.current_interactable != null and is_interactable:
		popup_controller.show_popup()

func calculate_operational_costs():
	if object_energy > 0 or object_water > 0:
		operactional_costs_controller.show_oc_label()
		var energy: int = 0
		var water: int = 0
		var timer = Timer.new()
		add_child(timer)
		while energy != object_energy or water != object_water:
			if energy != object_energy:
				energy += 1
			if water != object_water:
				water += 1
			timer.start(calculation_timer)
			await timer.timeout
			operactional_costs_controller.set_operational_costs_text(str(energy), str(water))
		timer.queue_free()
		interaction_manager.update_operational_costs_requested.emit(str(object_energy), str(object_water))
		operactional_costs_controller.hide_oc_label()
		operactional_costs_controller.reset_oc_label()
