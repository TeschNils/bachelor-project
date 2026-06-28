class_name InteractableDresser extends InteractableAnimation

@export var required_pickup: String = ""
@export var remove_pickup_on_interaction: bool = false
@export var timer: float = 0.0

var current_state: int = 0

func interact():
	match current_state:
		0:
			current_state += 1
			animation_controller.play(str(current_state))
			_update_hud_container()
		1:
			current_state += 1
			InteractionManager.player_change_cloth_requested.emit()
			animation_controller.play(str(current_state))
			InteractionManager.hide_interaction_container_requested.emit("all")
			await InteractionManager.change_cloth_finished
			animation_controller.play(str(current_state) + ".1")
			_update_hud_container()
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
				operational_costs_controller.set_operational_costs_text(current_energy_to_str.lpad(5, "0") + "WH", current_water_to_str.lpad(5, "0") + "ML"),
			0.0,
			1.0,
			duration
		)
		await tween.finished

func _update_hud_container(_argument = null):
	match current_state:
		0:
			InteractionManager.show_interaction_container_requested.emit("[F] Open Dresser", "main")
			InteractionManager.hide_interaction_container_requested.emit("second")
		1:
			InteractionManager.show_interaction_container_requested.emit("[F] Put On Princess Dress", "main")
			InteractionManager.hide_interaction_container_requested.emit("second")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.register(self)
		if show_popup:
			popup_controller.show_popup()
		if show_speech_bubble:
			speech_bubble_controller.show_speech_bubble()
		InteractionManager.evaluate_highest_priority_interaction()
