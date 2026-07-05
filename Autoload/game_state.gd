extends Node

enum Apartment {MAIN_MENU, ALARMCLOCK, TUTORIAL, MAIN, SERVERROOM, HALLWAY}
var current_scene = 0
var is_player_talking: bool = false

signal next_scene_requested
signal talking_ended
signal next_line_requested
signal start_dialog_requested

func _ready() -> void:
	self.next_scene_requested.connect(_play_next_scene)
	self.start_dialog_requested.connect(_dialog)
	await get_tree().process_frame
	if SceneManager.scene_root == null:
		await SceneManager.root_registered
	_run_game(Apartment.ALARMCLOCK)
	#_run_game(Apartment.TUTORIAL)
	#_run_game(Apartment.SERVERROOM)
	#_run_game(Apartment.MAIN)
	_run_game(Apartment.HALLWAY)

func _run_game(scene: int = 0):
	current_scene = scene
	match scene:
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

func _activate_task(task: String):
	InteractionManager.instantiate_task_requested.emit(task)

func _await_task_completion(task: String):
	var task_from_signal = ""
	while task_from_signal.replace(" ", "") != task:
		task_from_signal = await InteractionManager.interaction_ended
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

# Apartment Scenes
func _apartment_alarm_clock():
	InteractionManager.hide_game_hud_requested.emit()
	SceneManager.instantiate_scene_requested.emit("AlarmClock")

func _apartment_tutorial():
	SceneManager.instantiate_scene_requested.emit("Apartment")
	SceneManager.remove_scene_requested.emit("AlarmClock")
	InteractionManager.fill_tasklist_requested.emit("Tutorial")
	InteractionManager.hide_global_consumption_container_requested.emit()
	InteractionManager.hide_tasklist_button_requested.emit()
	InteractionManager.show_game_hud_requested.emit()
	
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
	
	InteractionManager.enable_interactable_requested.emit("ToyBox")
	InteractionManager.enable_interactable_requested.emit("FirefighterTruck")
	InteractionManager.enable_interactable_requested.emit("Wand")
	InteractionManager.enable_interactable_requested.emit("Castle")
	InteractionManager.enable_interactable_requested.emit("WoodenSword")
	InteractionManager.enable_interactable_requested.emit("Dragon")
	await _await_task_completion("ToyBox")
	await InteractionManager.hide_tasklist_interface_requested
	InteractionManager.freeze_player_requested.emit()
	_dialog()
	await self.talking_ended
	InteractionManager.unfreeze_player_requested.emit()
	
	InteractionManager.enable_interactable_requested.emit("Bookshelf")
	InteractionManager.enable_interactable_requested.emit("Books")
	await _await_task_completion("Bookshelf")
	await InteractionManager.hide_tasklist_interface_requested
	InteractionManager.freeze_player_requested.emit()
	_dialog()
	await self.talking_ended
	InteractionManager.unfreeze_player_requested.emit()
	
	InteractionManager.enable_interactable_requested.emit("DrawingTable")
	await _await_task_completion("DrawingTable")
	await InteractionManager.hide_tasklist_interface_requested
	InteractionManager.freeze_player_requested.emit()
	_dialog()
	await self.talking_ended
	InteractionManager.unfreeze_player_requested.emit()
	
	_dialog()
	await self.talking_ended
	
	InteractionManager.enable_interactable_requested.emit("ChildsDoor")

func _serverroom():
	SceneManager.instantiate_scene_requested.emit("Serverroom")

func _main():
	SceneManager.instantiate_scene_requested.emit("Apartment")
	SceneManager.swap_scene_requested.emit("Childsroom", "Office")

func _hallway():
	SceneManager.instantiate_scene_requested.emit("Apartment")
	SceneManager.swap_scene_requested.emit("Childsroom", "Hallway")
