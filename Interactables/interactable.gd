class_name Interactable extends Area2D

@export_group("Controller")
@export var animation_controller: AnimationController
@export var popup_controller: PopupController
@export var speech_bubble_controller: SpeechBubbleController
@export var operational_costs_controller: OperationalCostsController
@export var collision_controller: CollisionController

@export_group("Object")
@export var object_name: String
@export var object_description: String
@export var is_interactable: bool = false
@export var is_oneshot_interaction: bool
@export var show_popup: bool = false
@export var show_speech_bubble: bool = false
@export var crossout_task: bool = false
@export var hud_interaction_text: String

@export_group("Player Behavior")
@export var freeze_player: bool = false
@export var hide_player: bool = false

@export_group("PopUp")
@export_range(0, 1000, 1, "or_greater") var object_energy: int = 0
@export_range(0, 1000, 1, "or_greater") var object_water: int = 0
var ai_energy: int = 0
var ai_water: int = 0

var is_busy: bool = false

func _ready() -> void:
	InteractionManager.enable_interactable_requested.connect(_on_enable_interactable_requested)
	InteractionManager.disable_interactable_requested.connect(_on_disable_interactable_requested)
	if popup_controller != null:
		await popup_controller.ready
		InteractionManager.popup_labels_sent.emit(popup_controller, object_name, object_description, str(object_energy), str(object_water))
		InteractionManager.generated_instruction_costs_requested.connect(_on_generated_instruction_costs_requested)
	if speech_bubble_controller != null:
		await speech_bubble_controller.ready
		InteractionManager.speech_bubble_name_sent.emit(speech_bubble_controller, object_name)

func start_visual_interaction():
	is_busy = true
	InteractionManager.player_start_interaction_requested.emit(self)

func end_visual_interaction():
	_disable_interaction_check()
	InteractionManager.player_end_interaction_requested.emit()
	is_busy = false
	await get_tree().create_timer(0.5).timeout
	if show_popup:
		operational_costs_controller.hide_oc_label()
		operational_costs_controller.reset_oc_label()

func _on_enable_interactable_requested(interactable: String):
	if object_name.replace(" ", "") == interactable:
		is_interactable = true

func _on_disable_interactable_requested(interactable: String):
	if object_name.replace(" ", "") == interactable:
		is_interactable = false
		if not GameState.is_serverroom:
			var animation_array = animation_controller.sprite.sprite_frames.get_animation_names()
			animation_controller.play(animation_array[animation_array.size() - 1])

func _on_generated_instruction_costs_requested(interactable: String, format: String):
	if object_name == interactable:
		popup_controller.set_generated_instruction_costs(format)
		match format:
			"text":
				ai_energy = 1
				ai_water = 5
			"image":
				ai_energy = 3
				ai_water = 15
			"video":
				ai_energy = 400
				ai_water = 1500

func _disable_interaction_check():
	if is_oneshot_interaction:
		is_interactable = false
		InteractionManager.hide_interaction_container_requested.emit("all")

func _check_for_pickup():
	for i in InteractionManager.current_interactable_list:
		if i is InteractablePickUpObject and i.is_interactable:
			return true
	return false

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.register(self)
		if is_interactable:
			if hud_interaction_text.strip_edges().is_empty():
				InteractionManager.show_interaction_container_requested.emit("[F] Interact", "main")
			else:
				InteractionManager.show_interaction_container_requested.emit(hud_interaction_text, "main")
		if show_popup:
			popup_controller.show_popup()
		if show_speech_bubble:
			speech_bubble_controller.show_speech_bubble()
	
func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		InteractionManager.unregister(self)
	if show_popup:
		popup_controller.hide_popup()
	if show_speech_bubble:
		speech_bubble_controller.hide_speech_bubble()
	InteractionManager.evaluate_highest_priority_interaction()
