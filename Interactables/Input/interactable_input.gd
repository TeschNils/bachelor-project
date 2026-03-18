class_name InteractableInput extends Interactable

@export_group("PopUp")
@export var calculation_timer: float = 1.0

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
	if object_energy <= 0 and object_water <= 0:
		return

	operational_costs_controller.show_oc_label()
	
	var current_energy: int = 0
	var current_water: int = 0
	
	while is_busy:
		await get_tree().create_timer(calculation_timer).timeout
		
		if not is_busy:
			break

		var old_energy = current_energy
		var old_water = current_water
		current_energy += object_energy
		current_water += object_water
		
		var tween = create_tween()
		tween.tween_method(
			func(progress: float):
				var anim_energy = int(lerp(float(old_energy), float(current_energy), progress))
				var anim_water = int(lerp(float(old_water), float(current_water), progress))
				var anim_energy_to_str = str(anim_energy)
				var anim_water_to_str = str(anim_water)
				operational_costs_controller.set_operational_costs_text(anim_energy_to_str.lpad(5, "0"), anim_water_to_str.lpad(5, "0")),
			0.0,
			1.0,
			0.25
		)
		await tween.finished

	interaction_manager.update_operational_costs_requested.emit(current_energy, current_water)
	await get_tree().create_timer(0.5).timeout
	operational_costs_controller.hide_oc_label()
	operational_costs_controller.reset_oc_label()
	
