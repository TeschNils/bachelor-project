class_name InteractableInput extends Interactable

signal player_interaction_ended

func end_interaction():
	player_interaction_ended.emit()

func start_visual_interaction():
	super()
	popup_controller.set_button_text(text_to_end_interaction)
	#hier muss evtl noch popup.hide()
	
func end_visual_interaction():
	popup_controller.set_button_text(text_to_start_interaction)
	super()
	#hier muss evtl noch popup.show()

func calculate_operational_costs():
	if object_energy > 0 or object_water > 0:
		operactional_costs_controller.show_oc_label()
		var energy: int = 0
		var water: int = 0
		var timer = Timer.new()
		add_child(timer)
		while is_busy:
			energy += object_energy
			water += object_water
			timer.start(calculation_timer) #Berechnung muss genau so lange dauern, wie eine neue AI Nachricht bearbeitet wird evtl signal an animation controller
			await timer.timeout
			operactional_costs_controller.set_operational_costs_text(str(energy), str(water)) #hier müsste man evtl noch logik einbauen, dass das label sofort nach Input verschwindet und nicht erst nachdem  der timer abgelaufen ist
		timer.queue_free()
		interaction_manager.update_operational_costs_requested.emit(str(energy), str(water))
		operactional_costs_controller.hide_oc_label()
		operactional_costs_controller.reset_oc_label()
	
