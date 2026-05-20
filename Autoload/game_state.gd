extends Node

enum Apartment {MAIN_MENU, ALARMCLOCK, TUTORIAL, MAIN}
var current_scene = 0
var is_player_talking: bool = false

signal next_scene_requested
signal talking_ended

func _ready() -> void:
	self.next_scene_requested.connect(_play_next_scene)
	await get_tree().process_frame
	if SceneManager.scene_root == null:
		await SceneManager.root_registered
	_run_game(Apartment.ALARMCLOCK)

func _run_game(scene: int = 0):
	current_scene = scene
	match scene:
		Apartment.ALARMCLOCK:
			_apartment_alarm_clock()
		Apartment.TUTORIAL:
			_apartment_tutorial()

func _activate_task(task: String):
	InteractionManager.instantiate_task_requested.emit(task)

func _await_task_completion(task: String):
	var task_from_signal = ""
	while task_from_signal != task:
		task_from_signal = await InteractionManager.interaction_ended

func _play_next_scene():
	current_scene += 1
	var next_scene = current_scene
	_run_game(next_scene)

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
	is_player_talking = true
	#hier fehlt die sprechblase
	await self.talking_ended
	print("Jetzt kann es weitergehen")
	is_player_talking = false
	InteractionManager.unfreeze_player_requested.emit()
	InteractionManager.show_tasklist_interface_requested.emit()
	await InteractionManager.hide_tasklist_interface_requested
	InteractionManager.show_tasklist_button_requested.emit()
	#hier jetzt alle interactables freischalten
