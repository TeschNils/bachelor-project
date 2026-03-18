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
		operational_costs_controller.show_oc_label()
		var tween = create_tween()
		var duration = animation_controller.get_animation_duration()
		
		tween.tween_method(
			func(progress: float):
				var current_energy = int(lerp(0.0, float(object_energy), progress))
				var current_water = int(lerp(0.0, float(object_water), progress))
				var current_energy_to_str = str(current_energy)
				var current_water_to_str = str(current_water)
				operational_costs_controller.set_operational_costs_text(current_energy_to_str.lpad(5, "0"), current_water_to_str.lpad(5, "0")),
			0.0,
			1.0,
			duration
		)
		await tween.finished
		interaction_manager.update_operational_costs_requested.emit(object_energy, object_water)
		await get_tree().create_timer(0.5).timeout
		operational_costs_controller.hide_oc_label()
		operational_costs_controller.reset_oc_label()
