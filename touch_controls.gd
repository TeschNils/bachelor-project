extends CanvasLayer

func _ready() -> void:
	hide()
	if DisplayServer.is_touchscreen_available():
		show()

func _on_f_key_pressed() -> void:
	var interact = InputEventAction.new()
	interact.action = "interact"
	interact.pressed = true
	Input.parse_input_event(interact)

func _on_q_key_pressed() -> void:
	var remove = InputEventAction.new()
	remove.action = "remove"
	remove.pressed = true
	Input.parse_input_event(remove)

func _on_e_key_pressed() -> void:
	var add = InputEventAction.new()
	add.action = "add"
	add.pressed = true
	Input.parse_input_event(add)

func _on_x_key_pressed() -> void:
	var pickup = InputEventAction.new()
	pickup.action = "pickup"
	pickup.pressed = true
	Input.parse_input_event(pickup)
