extends Node

enum Apartment {MAIN_MENU, ALARMCLOCK, TUTORIAL, MAIN, SERVERROOM, HALLWAY}
var current_scene = 0
var is_player_talking: bool = false
var is_serverroom: bool = false
var is_first_time_serverroom: bool = true
var tutorial_skipped: bool = false
var show_hints: bool = false
var show_pause_menu: bool = false
var tasks: Array = ["Toaster", "Washingmachine", "DryingRack", "Dishwasher", "Cupboard", "Plant"]
var speechbubble_marker_mum: Marker2D = null
var speechbubble_marker_dad: Marker2D = null

signal next_scene_requested
signal talking_ended
signal next_line_requested
signal start_dialog_requested
signal dialog_jump_requested(line: int)

func _ready() -> void:
	self.next_scene_requested.connect(_play_next_scene)
	self.start_dialog_requested.connect(_dialog)
	InteractionManager.reset_game_requested.connect(_on_reset_game_requested)
	InteractionManager.skip_button_pressed.connect(_on_skip_button_pressed)
	InteractionManager.task_crossed_out.connect(_on_task_crossed_out)
	InteractionManager.intercom_answered.connect(_end)
	InteractionManager.main_menu_button_pressed.connect(_main_menu)
	await get_tree().process_frame
	if SceneManager.scene_root == null:
		await SceneManager.root_registered
	_run_game(Apartment.MAIN_MENU)
	#_run_game(Apartment.ALARMCLOCK)
	#_run_game(Apartment.TUTORIAL)
	#_run_game(Apartment.SERVERROOM)
	#_run_game(Apartment.MAIN)
	#_run_game(Apartment.HALLWAY)

func _on_reset_game_requested():
	current_scene = 0
	is_player_talking = false
	is_serverroom = false
	is_first_time_serverroom = true
	tutorial_skipped = false
	show_hints = false
	tasks = ["Toaster", "Washingmachine", "DryingRack", "Dishwasher", "Cupboard", "Plant"]
	speechbubble_marker_mum = null
	speechbubble_marker_dad = null

func _run_game(scene: int = 0):
	current_scene = scene
	match scene:
		Apartment.MAIN_MENU:
			_main_menu()
		Apartment.ALARMCLOCK:
			_apartment_alarm_clock()
		Apartment.TUTORIAL:
			_apartment_tutorial()
		Apartment.HALLWAY:
			_hallway()
		Apartment.MAIN:
			_main()
		Apartment.SERVERROOM:
			_serverroom()

func _on_task_crossed_out(task: String):
	tasks.erase(task)
	if tasks.is_empty():
		InteractionManager.show_doorbell_popup_requested.emit()
		InteractionManager.enable_interactable_requested.emit("Intercom")

func _activate_task(task: String):
	InteractionManager.instantiate_task_requested.emit(task)

func _await_task_completion(task: String):
	var task_from_signal = ""
	while task_from_signal.replace(" ", "") != task:
		task_from_signal = await InteractionManager.interaction_ended
		if tutorial_skipped:
			return
	if task_from_signal.replace(" ", "") == task:
		InteractionManager.cross_out_task_requested.emit(task)
		return

func _play_next_scene():
	current_scene += 1
	var next_scene = current_scene
	_run_game(next_scene)

func _dialog():
	is_player_talking = true
	InteractionManager.player_talking_enabled.emit()

func _on_skip_button_pressed(context: String):
	if context == "tutorial":
		tutorial_skipped = true
		_skip_tutorial()

func _skip_tutorial():
	for i in ["Dresser", "ToyBox", "Bookshelf", "DrawingTable"]:
		InteractionManager.disable_interactable_requested.emit(i)
	
	for p in ["FirefighterTruck", "Wand", "Castle", "WoodenSword", "Dragon", "Books"]:
		InteractionManager.remove_pickup_from_floor_requested.emit(p)
	
	for t in ["Dresser", "ToyBox", "Bookshelf", "DrawingTable"]:
		InteractionManager.cross_out_task_requested.emit(t)

	GameState.dialog_jump_requested.emit(28)
	await InteractionManager.hide_tasklist_interface_requested

	InteractionManager.freeze_player_requested.emit()
	_dialog()
	await self.talking_ended
	
	InteractionManager.fill_tasklist_requested.emit("Main")
	InteractionManager.show_tasklist_interface_requested.emit()
	await InteractionManager.hide_tasklist_interface_requested
	
	_dialog()
	await self.talking_ended	
	InteractionManager.unfreeze_player_requested.emit()

	InteractionManager.enable_interactable_requested.emit("ChildsDoor")
	InteractionManager.show_global_consumption_container_requested.emit()

# Apartment Scenes
func _main_menu():
	InteractionManager.reset_game_requested.emit()
	InteractionManager.hide_game_hud_requested.emit()
	SceneManager.remove_scene_requested.emit("Apartment")
	SceneManager.instantiate_scene_requested.emit("MainMenu")

func _apartment_alarm_clock():
	InteractionManager.hide_game_hud_requested.emit()
	SceneManager.remove_scene_requested.emit("MainMenu")
	SceneManager.instantiate_scene_requested.emit("AlarmClock")

func _apartment_tutorial():
	SceneManager.instantiate_scene_requested.emit("Apartment")
	SceneManager.remove_scene_requested.emit("AlarmClock")
	InteractionManager.fill_tasklist_requested.emit("Tutorial")
	InteractionManager.hide_global_consumption_container_requested.emit()
	InteractionManager.hide_tasklist_button_requested.emit()
	InteractionManager.show_game_hud_requested.emit()
	InteractionManager.show_hints_requested.emit()
	
	InteractionManager.freeze_player_requested.emit()
	await get_tree().create_timer(1).timeout #await blinzel animation finished 
	_dialog()
	await self.talking_ended
	InteractionManager.unfreeze_player_requested.emit()
	await self.talking_ended
	InteractionManager.show_tasklist_interface_requested.emit()
	await InteractionManager.hide_tasklist_interface_requested
	InteractionManager.show_tasklist_button_requested.emit()
	_dialog()
	await self.talking_ended
	InteractionManager.unfreeze_player_requested.emit()
	
	InteractionManager.enable_interactable_requested.emit("Dresser")
	await _await_task_completion("Dresser")
	await InteractionManager.hide_tasklist_interface_requested
	InteractionManager.freeze_player_requested.emit()
	_dialog()
	await self.talking_ended
	InteractionManager.unfreeze_player_requested.emit()
	
	InteractionManager.skip_button_requested.emit("tutorial")
	
	InteractionManager.enable_interactable_requested.emit("ToyBox")
	InteractionManager.enable_interactable_requested.emit("FirefighterTruck")
	InteractionManager.enable_interactable_requested.emit("MagicWand")
	InteractionManager.enable_interactable_requested.emit("Castle")
	InteractionManager.enable_interactable_requested.emit("WoodenSword")
	InteractionManager.enable_interactable_requested.emit("Dragon")
	await _await_task_completion("ToyBox")
	if tutorial_skipped: return
	await InteractionManager.hide_tasklist_interface_requested
	InteractionManager.freeze_player_requested.emit()
	_dialog()
	await self.talking_ended
	InteractionManager.unfreeze_player_requested.emit()
	if tutorial_skipped: return
	
	InteractionManager.enable_interactable_requested.emit("Bookshelf")
	InteractionManager.enable_interactable_requested.emit("Books")
	await _await_task_completion("Bookshelf")
	if tutorial_skipped: return
	await InteractionManager.hide_tasklist_interface_requested
	InteractionManager.freeze_player_requested.emit()
	_dialog()
	await self.talking_ended
	InteractionManager.unfreeze_player_requested.emit()
	if tutorial_skipped: return
	
	InteractionManager.enable_interactable_requested.emit("DrawingTable")
	await _await_task_completion("DrawingTable")
	if tutorial_skipped: return
	await InteractionManager.hide_tasklist_interface_requested
	InteractionManager.hide_skip_button_requested.emit()
	InteractionManager.freeze_player_requested.emit()
	_dialog()
	await self.talking_ended
	InteractionManager.unfreeze_player_requested.emit()
	
	InteractionManager.fill_tasklist_requested.emit("Main")
	InteractionManager.show_tasklist_interface_requested.emit()
	await InteractionManager.hide_tasklist_interface_requested
	
	_dialog()
	await self.talking_ended
	
	InteractionManager.enable_interactable_requested.emit("ChildsDoor")
	InteractionManager.show_global_consumption_container_requested.emit()

func _serverroom():
	GameState.is_serverroom = true
	SceneManager.instantiate_scene_requested.emit("Serverroom")

func _main():
	SceneManager.instantiate_scene_requested.emit("Apartment")
	SceneManager.swap_scene_requested.emit("Childsroom", "Office")

func _hallway():
	SceneManager.instantiate_scene_requested.emit("Apartment")
	SceneManager.swap_scene_requested.emit("Childsroom", "Hallway")
	InteractionManager.fill_tasklist_requested.emit("Main")
	
	InteractionManager.enable_interactable_requested.emit("Cupboard")
	InteractionManager.enable_interactable_requested.emit("Dishwasher")
	InteractionManager.enable_interactable_requested.emit("DryingRack")
	InteractionManager.enable_interactable_requested.emit("Plant")
	InteractionManager.enable_interactable_requested.emit("Toaster")
	InteractionManager.enable_interactable_requested.emit("Washingmachine")
	
	InteractionManager.cross_out_task_requested.emit("Cupboard")
	InteractionManager.cross_out_task_requested.emit("Dishwasher")
	InteractionManager.cross_out_task_requested.emit("DryingRack")
	InteractionManager.cross_out_task_requested.emit("Plant")
	InteractionManager.cross_out_task_requested.emit("Toaster")
	InteractionManager.cross_out_task_requested.emit("Washingmachine")
	
	self.dialog_jump_requested.emit(39)

func _end():
	InteractionManager.freeze_player_requested.emit()
	InteractionManager.hide_global_consumption_container_requested.emit()
	InteractionManager.hide_tasklist_button_requested.emit()
	self.dialog_jump_requested.emit(39)
	
	_dialog()
	await self.talking_ended
	InteractionManager.change_speechbubble_position_requested.emit(speechbubble_marker_mum.get_global_position(), true)
	
	_dialog()
	await self.talking_ended
	InteractionManager.change_speechbubble_position_requested.emit(speechbubble_marker_mum.get_global_position(), true, true)
	
	_dialog()
	await self.talking_ended
	InteractionManager.change_speechbubble_position_requested.emit(speechbubble_marker_mum.get_global_position(), true)
	
	_dialog()
	await self.talking_ended
	InteractionManager.change_speechbubble_position_requested.emit(speechbubble_marker_mum.get_global_position(), true, true)
	
	_dialog()
	await self.talking_ended
	InteractionManager.change_speechbubble_position_requested.emit(speechbubble_marker_dad.get_global_position(), true)
	
	_dialog()
	await self.talking_ended
	InteractionManager.change_speechbubble_position_requested.emit(speechbubble_marker_mum.get_global_position(), true, true)
	
	_dialog()
	await self.talking_ended
	InteractionManager.change_speechbubble_position_requested.emit(speechbubble_marker_dad.get_global_position(), true)
	
	_dialog()
	await self.talking_ended
	InteractionManager.change_speechbubble_position_requested.emit(speechbubble_marker_mum.get_global_position(), true, true)
	
	_dialog()
	await self.talking_ended
	
	_credits()

func _credits():
	SceneManager.swap_scene_requested.emit("Hallway", "Credits")
	await get_tree().create_timer(20).timeout
	InteractionManager.reset_game_requested.emit()
	SceneManager.remove_scene_requested.emit("Apartment")
	SceneManager.remove_scene_requested.emit("Credits")
	_run_game(Apartment.MAIN_MENU)
