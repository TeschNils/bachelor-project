extends Node

var current_interactable_list: Array[Interactable] = []
var current_held_object: Node = null

#Interactable
signal player_interaction_started(target: Interactable)
signal player_interaction_ended(target: Interactable)
signal interaction_ended(object: String)
signal enable_interactable_requested(target: String)
signal disable_interactable_requested(target: String)
signal generated_instruction_costs_requested(target: String, type: String)
signal intercom_answered
signal intercom_registered(object: Node2D)
signal intercom_unregistered
signal doorbell_popup_anchored
signal doorbell_popup_released
#Server
signal add_module_requested(target: Interactable)
signal remove_module_requested(target: Interactable)
signal module_picked(module: String)
signal module_placed
#Player
signal player_direction_changed(direction: Vector2)
signal player_start_interaction_requested(interactable: Interactable)
signal player_end_interaction_requested
signal freeze_player_requested
signal unfreeze_player_requested
signal player_talking_enabled(line: int)
signal player_change_cloth_requested
signal change_cloth_finished
signal change_speechbubble_position_requested(position: Vector2, is_flipped_h: bool, reset_position: bool)
#HUD
signal update_operational_costs_requested(energy: int, water: int)
signal show_interaction_container_requested(text: String, node: String, is_error: bool)
signal hide_interaction_container_requested(node: String)
signal show_tasklist_interface_requested
signal hide_tasklist_interface_requested
signal show_tasklist_button_requested
signal hide_tasklist_button_requested
signal show_game_hud_requested
signal hide_game_hud_requested
signal show_global_consumption_container_requested
signal hide_global_consumption_container_requested
signal skip_button_requested(context: String)
signal hide_skip_button_requested
signal skip_button_pressed(context: String)
signal show_hints_requested
signal show_doorbell_popup_requested
signal show_pause_menu_requested
#AIInterface
signal show_ai_interface_requested(interface: String)
signal hide_ai_interface_requested
signal disable_crt_shader
#PopUp
signal popup_labels_sent(target: PopupController, object_name: String, object_description: String, object_energy: String, object_water: String)
#SpeechBubble
signal speech_bubble_name_sent(target: SpeechBubbleController, object_name: String)
#Tasklist
signal instantiate_task_requested(key: String, list: String, index: int)
signal cross_out_task_requested(key: String)
signal task_crossed_out(key: String)
signal remove_task_requested(key: String)
signal fill_tasklist_requested(list: String)
#Apartment
signal disable_apartment_process_requested
signal enabale_apartment_process_requested
#PickUp Object
signal object_picked(object: Node)
signal object_put_down(object: Node)
signal instantiate_interactable_requested(current_object: Node, to_instantiate: String)
signal update_hud
signal remove_pickup_requested
signal remove_pickup_from_floor_requested(interactable: String)
signal give_player_pickup_requested(pickup: String)
signal pickup_interaction_requested(target: Interactable)
#Game
signal reset_game_requested
signal main_menu_button_pressed

func _ready() -> void:
	self.reset_game_requested.connect(_on_reset_game_requested)

func register(interactable: Interactable):
	if current_held_object != null:
		var first_pickup := _find_first_pickup_index()
		if first_pickup != -1:
			if first_pickup == 0:
				current_interactable_list.insert(0, interactable)
			else:
				current_interactable_list.insert(first_pickup - 1, interactable)
		else:
			current_interactable_list.append(interactable)
	elif AIManager.current_held_module != null:
		var first_pickup := _find_first_pickup_index()
		if first_pickup != -1:
			if first_pickup == 0:
				current_interactable_list.insert(0, interactable)
			else:
				current_interactable_list.insert(first_pickup - 1, interactable)
		else:
			current_interactable_list.append(interactable)
	else:
		current_interactable_list.append(interactable)

func _find_first_pickup_index() -> int:
	for i in current_interactable_list.size():
		if current_interactable_list[i] is InteractablePickUpObject:
			return i
	return -1

func unregister(interactable: Interactable):
	current_interactable_list.erase(interactable)

func interact():
	if not current_interactable_list.is_empty():
		for interactable in current_interactable_list:
			if interactable.is_interactable and interactable.is_busy:
				if interactable is InteractableInput:
					self.player_interaction_ended.emit(interactable)
					return
				else:
					return
			elif interactable.is_interactable and not interactable.is_busy:
				self.player_interaction_started.emit(interactable)
			elif not interactable.is_interactable and InteractionManager.current_interactable_list.size() == 1:
				return

func add_module():
	if not current_interactable_list.is_empty():
		for interactable in current_interactable_list:
			if interactable is InteractableServer and interactable.is_interactable:
				self.add_module_requested.emit(interactable)

func remove_module():
	if not current_interactable_list.is_empty():
		for interactable in current_interactable_list:
			if interactable is InteractableServer and interactable.is_interactable:
				self.remove_module_requested.emit(interactable)

func interact_with_pickup():
	if not current_interactable_list.is_empty():
		for interactable in current_interactable_list:
			if interactable is InteractablePickUpObject and interactable.is_interactable:
				self.pickup_interaction_requested.emit(interactable)

func evaluate_highest_priority_interaction():
	if current_interactable_list.is_empty():
		hide_interaction_container_requested.emit("all")
		return

	var best_io = null
	var best_pickup = null

	for interactable in current_interactable_list:
		if interactable.is_in_group("AdvancedObject"):
			if interactable.is_interactable:
				best_io = interactable
		elif interactable.is_in_group("Pickup"):
			if interactable.is_interactable:
				best_pickup = interactable
				break

	if best_io and best_pickup:
		_show_hud_for(best_io)
		_show_hud_for(best_pickup)
	elif best_io:
		_show_hud_for(best_io)
	elif best_pickup:
		_show_hud_for(best_pickup)
	else:
		hide_interaction_container_requested.emit("all")

func _show_hud_for(interactable):
	if interactable.has_method("_update_hud_container"):
		interactable._update_hud_container()
	else:
		if interactable.hud_interaction_text.strip_edges().is_empty():
			InteractionManager.show_interaction_container_requested.emit("[F] Interact", "main")
			if InteractionManager.current_interactable_list.size() == 1:
				InteractionManager.hide_interaction_container_requested.emit("second")
		else:
			InteractionManager.show_interaction_container_requested.emit(interactable.hud_interaction_text, "main")
			if InteractionManager.current_interactable_list.size() == 1:
				InteractionManager.hide_interaction_container_requested.emit("second")

func _on_reset_game_requested():
	current_interactable_list = []
	current_held_object = null
