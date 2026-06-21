class_name InteractableBuzzer extends Interactable

@export var static_body_collision_controller: CollisionController
@export var text_label: RichTextLabel

func _ready() -> void:
	AIManager.enable_buzzer_requested.connect(_on_enable_buzzer_requested)
	text_label.hide()
	static_body_collision_controller.disable_collision()

func _on_enable_buzzer_requested():
	for key in AIManager.current_server_modules:
		if key == AIManager.current_instruction["format"] and AIManager.current_server_modules[key] == AIManager.current_instruction["modules"]:
			is_interactable = true
			await animation_controller.play("start")
			text_label.show()
			collision_controller.enable_collision()
			static_body_collision_controller.enable_collision()

func send_instruction():
	SceneManager.swap_scene_requested.emit("Serverroom", "Office")
	InteractionManager.show_ai_interface_requested.emit("generated")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" and is_interactable:
		is_interactable = false
		text_label.text = "Loading"
		await animation_controller.play("push")
		text_label.hide()
		await animation_controller.play("retract")
		send_instruction()
