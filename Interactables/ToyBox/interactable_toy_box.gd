class_name InteractableToyChest extends InteractableAnimation

@export var required_pickup: String = ""
@export var remove_pickup_on_interaction: bool = false
@export var timer: float = 0.0

var current_state: int = 0

func interact():
	match current_state:
		0:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == "FirefighterTruck":
				current_state += 1
				if remove_pickup_on_interaction:
					InteractionManager.remove_pickup_requested.emit()
				animation_controller.play(str(current_state))
			InteractionManager.evaluate_highest_priority_interaction()
		1:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == "Wand":
				current_state += 1
				if remove_pickup_on_interaction:
					InteractionManager.remove_pickup_requested.emit()
				animation_controller.play(str(current_state))
			InteractionManager.evaluate_highest_priority_interaction()
		2:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == "Castle":
				current_state += 1
				if remove_pickup_on_interaction:
					InteractionManager.remove_pickup_requested.emit()
				animation_controller.play(str(current_state))
			InteractionManager.evaluate_highest_priority_interaction()
		3:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == "WoodenSword":
				current_state += 1
				if remove_pickup_on_interaction:
					InteractionManager.remove_pickup_requested.emit()
				animation_controller.play(str(current_state))
			InteractionManager.evaluate_highest_priority_interaction()
		4:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == "Dragon":
				current_state += 1
				if remove_pickup_on_interaction:
					InteractionManager.remove_pickup_requested.emit()
				animation_controller.play(str(current_state))
			InteractionManager.evaluate_highest_priority_interaction()
			is_interactable = false
			InteractionManager.interaction_ended.emit(object_name)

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
				operational_costs_controller.set_operational_costs_text(current_energy_to_str.lpad(5, "0"), current_water_to_str.lpad(5, "0")),
			0.0,
			1.0,
			duration
		)
		await tween.finished

func _update_hud_container(_argument = null):
	match current_state:
		0:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == "FirefighterTruck":
				InteractionManager.show_interaction_container_requested.emit("[F] Put Away", "main")
				InteractionManager.hide_interaction_container_requested.emit("second")
			else:
				InteractionManager.show_interaction_container_requested.emit("Firefighter Truck Required", "main", true)
				if not _check_for_pickup():
					InteractionManager.hide_interaction_container_requested.emit("second")
		1:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == "Wand":
				InteractionManager.show_interaction_container_requested.emit("[F] Put Away", "main")
				InteractionManager.hide_interaction_container_requested.emit("second")
			else:
				InteractionManager.show_interaction_container_requested.emit("Magic Wand Required", "main", true)
				if not _check_for_pickup():
					InteractionManager.hide_interaction_container_requested.emit("second")
		2:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == "Castle":
				InteractionManager.show_interaction_container_requested.emit("[F] Put Away", "main")
				InteractionManager.hide_interaction_container_requested.emit("second")
			else:
				InteractionManager.show_interaction_container_requested.emit("Castle Required", "main", true)
				if not _check_for_pickup():
					InteractionManager.hide_interaction_container_requested.emit("second")
		3:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == "WoodenSword":
				InteractionManager.show_interaction_container_requested.emit("[F] Put Away", "main")
				InteractionManager.hide_interaction_container_requested.emit("second")
			else:
				InteractionManager.show_interaction_container_requested.emit("Wooden Sword Required", "main", true)
				if not _check_for_pickup():
					InteractionManager.hide_interaction_container_requested.emit("second")
		4:
			if InteractionManager.current_held_object != null and InteractionManager.current_held_object.name == "Dragon":
				InteractionManager.show_interaction_container_requested.emit("[F] Put Away", "main")
				InteractionManager.hide_interaction_container_requested.emit("second")
			else:
				InteractionManager.show_interaction_container_requested.emit("Dragon Required", "main", true)
				if not _check_for_pickup():
					InteractionManager.hide_interaction_container_requested.emit("second")
		5:
			InteractionManager.hide_interaction_container_requested.emit("all")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.register(self)
		if show_popup:
			popup_controller.show_popup()
		if show_speech_bubble:
			speech_bubble_controller.show_speech_bubble()
		InteractionManager.evaluate_highest_priority_interaction()
