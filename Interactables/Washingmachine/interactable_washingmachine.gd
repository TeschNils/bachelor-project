class_name InteractableWashingmachine extends InteractableAnimation

@export var required_pickup: String = ""
@export var remove_pickup_on_interaction: bool = false
@export var timer: float = 0.0

var current_state: int = 0

func interact():
	match current_state:
		0:
			current_state += 1
			animation_controller.play(str(current_state))
			InteractionManager.evaluate_highest_priority_interaction()
		1:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == required_pickup:
				current_state += 1
				if remove_pickup_on_interaction:
					InteractionManager.remove_pickup_requested.emit()
					animation_controller.play(str(current_state))
				elif not remove_pickup_on_interaction:
					pass #gießkanne in hand von player + richtige animation
			InteractionManager.evaluate_highest_priority_interaction()
		2:
			current_state += 1
			animation_controller.play(str(current_state))
			InteractionManager.evaluate_highest_priority_interaction()
		3:
			current_state += 1
			animation_controller.play(str(current_state))
			start_visual_interaction()
			await _calculate_operational_costs()
			_end_visual_interaction()
			animation_controller.play(str(current_state) + ".1")
			InteractionManager.evaluate_highest_priority_interaction()
		4:
			if not InteractionManager.current_interactable_list.is_empty() and show_popup:
				popup_controller.show_popup()
			current_state += 1
			animation_controller.play(str(current_state))
			InteractionManager.update_operational_costs_requested.emit(object_energy + ai_energy, object_water + ai_water)
			if show_popup:
				operational_costs_controller.hide_oc_label()
				operational_costs_controller.reset_oc_label()
			InteractionManager.evaluate_highest_priority_interaction()
		5:
			current_state += 1
			animation_controller.play(str(current_state))
			InteractionManager.give_player_pickup_requested.emit("WetLaundry")
			if crossout_task:
				InteractionManager.cross_out_task_requested.emit(object_name)
			is_interactable = false
			InteractionManager.evaluate_highest_priority_interaction()

func _end_visual_interaction():
	InteractionManager.player_end_interaction_requested.emit()
	is_busy = false

func _calculate_operational_costs():
	if object_energy > 0 or object_water > 0:
		operational_costs_controller.show_oc_label()
		var tween = create_tween()
		var duration = timer
		
		tween.tween_method(
			func(progress: float):
				var current_energy = int(lerp(0.0, float(object_energy + ai_energy), progress))
				var current_water = int(lerp(0.0, float(object_water + ai_water), progress))
				var current_energy_to_str = str(current_energy)
				var current_water_to_str = str(current_water)
				operational_costs_controller.set_operational_costs_text(current_energy_to_str.lpad(5, "0") + " Wh", current_water_to_str.lpad(5, "0") + " ml"),
			0.0,
			1.0,
			duration
		)
		await tween.finished

func _update_hud_container(_argument = null):
	match current_state:
		0:
			InteractionManager.show_interaction_container_requested.emit("[F] Open Door", "main")
			if not _check_for_pickup():
				InteractionManager.hide_interaction_container_requested.emit("second")
		1:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == required_pickup:
				InteractionManager.show_interaction_container_requested.emit("[F] Insert Laundry", "main")
				InteractionManager.hide_interaction_container_requested.emit("second")
			else:
				InteractionManager.show_interaction_container_requested.emit("Laundry Required", "main", true)
				if not _check_for_pickup():
					InteractionManager.hide_interaction_container_requested.emit("second")
		2:
			InteractionManager.show_interaction_container_requested.emit("[F] Close Door", "main")
			if not _check_for_pickup():
				InteractionManager.hide_interaction_container_requested.emit("second")
		3:
			InteractionManager.show_interaction_container_requested.emit("[F] Start Washer", "main")
			if not _check_for_pickup():
				InteractionManager.hide_interaction_container_requested.emit("second")
		4:
			InteractionManager.show_interaction_container_requested.emit("[F] Open Door", "main")
			if not _check_for_pickup():
				InteractionManager.hide_interaction_container_requested.emit("second")
		5:
			InteractionManager.show_interaction_container_requested.emit("[F] Take Out Laundry", "main")
			if not _check_for_pickup():
				InteractionManager.hide_interaction_container_requested.emit("second")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.register(self)
		if show_popup:
			popup_controller.show_popup()
		if show_speech_bubble:
			speech_bubble_controller.show_speech_bubble()
		InteractionManager.evaluate_highest_priority_interaction()
