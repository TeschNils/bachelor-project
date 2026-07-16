class_name DoorbellPopUpController extends Node

@export var doorbell_canvaslayer: CanvasLayer
@onready var popup: TextureRect = doorbell_canvaslayer.get_node("HBoxContainer/TextureRect")
@export var anchor_offset: Vector2 = Vector2(-28, -272)

@export var max_rotation_degrees: float = 4.0
@export var ring_speed: float = 100.0
@export var cycle_speed: float = 2.0
@export var ring_threshold: float = 0.85
@export var max_scale_offset: float = 0.15
@export var play_ring: bool = false

@export var settle_start_distance: float = 600.0
@export var settle_end_distance: float = 150.0

var time: float = 0.0
var current_intercom: Node2D = null
var popup_rest_position: Vector2
var is_doorbell_anchored = false

func _ready() -> void:
	doorbell_canvaslayer.hide()
	process_mode = Node.PROCESS_MODE_DISABLED
	InteractionManager.show_doorbell_popup_requested.connect(_on_show_doorbell_popup_requested)
	InteractionManager.intercom_answered.connect(_on_intercom_answered)
	InteractionManager.intercom_registered.connect(_on_intercom_registered)
	InteractionManager.intercom_unregistered.connect(_on_intercom_unregistered)
	InteractionManager.doorbell_popup_anchored.connect(_on_doorbell_popup_anchored)
	InteractionManager.doorbell_popup_released.connect(_on_doorbell_popup_released)
	InteractionManager.reset_game_requested.connect(_on_reset_game_requested)

func _process(delta: float) -> void:
	_update_ring(delta)
	_update_position()

func _on_reset_game_requested():
	time = 0.0
	current_intercom = null
	popup_rest_position = Vector2.ZERO
	is_doorbell_anchored = false
	doorbell_canvaslayer.hide()
	process_mode = Node.PROCESS_MODE_DISABLED

func _update_ring(delta: float) -> void:
	if not play_ring:
		popup.offset_transform_rotation = 0.0
		popup.offset_transform_scale = Vector2.ONE
		return

	time += delta
	var envelope = sin(time * cycle_speed)

	if envelope <= ring_threshold:
		popup.offset_transform_rotation = 0.0
		popup.offset_transform_scale = Vector2.ONE
		return

	var ring_strength = (envelope - ring_threshold) / (1.0 - ring_threshold)
	var shake = sin(time * ring_speed)
	popup.offset_transform_rotation = shake * ring_strength * deg_to_rad(max_rotation_degrees)
	var pulse = abs(sin(time * ring_speed))
	popup.offset_transform_scale = Vector2.ONE + Vector2.ONE * pulse * ring_strength * max_scale_offset

func _update_position() -> void:
	if not is_instance_valid(current_intercom):
		return
	var intercom_screen := current_intercom.get_global_transform_with_canvas().origin
	var target_pos := (intercom_screen - popup_rest_position) + anchor_offset
	var distance := popup_rest_position.distance_to(intercom_screen)
	var settle_progress := inverse_lerp(settle_start_distance, settle_end_distance, distance)
	
	settle_progress = clamp(settle_progress, 0.0, 1.0)
	if intercom_screen.x < popup_rest_position.x:
		settle_progress = 1.0
	popup.offset_transform_position.y = lerp(0.0, target_pos.y, settle_progress)
	if is_doorbell_anchored:
		popup.offset_transform_position.x = target_pos.x
	else:
		popup.offset_transform_position.x = lerp(popup.offset_transform_position.x, 0.0, 0.15)

func _on_intercom_registered(intercom: Node2D):
	current_intercom = intercom
	popup.offset_transform_position = Vector2.ZERO
	await get_tree().process_frame
	popup_rest_position = popup.get_global_transform_with_canvas().origin

func _on_intercom_unregistered():
	current_intercom = null
	popup.offset_transform_position = Vector2.ZERO

func _on_doorbell_popup_anchored():
	is_doorbell_anchored = true

func _on_doorbell_popup_released():
	is_doorbell_anchored = false

func _on_show_doorbell_popup_requested():
	doorbell_canvaslayer.show()
	process_mode = Node.PROCESS_MODE_INHERIT

func _on_intercom_answered():
	doorbell_canvaslayer.hide()
	process_mode = Node.PROCESS_MODE_DISABLED
