class_name InteractableBuzzer extends Interactable

func _ready() -> void:
	AIManager.enable_buzzer_requested.connect(_on_enable_buzzer_requested)

func _on_enable_buzzer_requested():
	for key in AIManager.current_server_modules:
		if key == AIManager.current_instruction["format"] and key.get() == AIManager.current_instruction["modules"]:
			is_interactable = true #aktuell sind alle Interactables standardmäßig true 

func send_instruction():
	SceneManager.swap_scene_requested.emit("Node2D")
	AIManager.show_generated_instruction_requested.emit("generated")
	#interactable der Anleitung wird freigeschaltet
