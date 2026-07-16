extends CanvasLayer

@export var text_label: RichTextLabel
@export var move_keys: VBoxContainer
@export var skip_keys: VBoxContainer
@export var pickup_keys: VBoxContainer
@export var add_keys: VBoxContainer
@export var remove_keys: VBoxContainer

@export var previous_button: TextureButton
@export var next_button: TextureButton
@export var close_button: TextureButton

var current_hint: int = 0

func _ready() -> void:
	hide()
	InteractionManager.show_hints_requested.connect(_on_show_hints_requested)
	InteractionManager.reset_game_requested.connect(_on_reset_game_requested)
	move_keys.hide()
	skip_keys.hide()
	pickup_keys.hide()
	add_keys.hide()
	remove_keys.hide()

func _on_reset_game_requested():
	current_hint = 0
	move_keys.hide()
	skip_keys.hide()
	pickup_keys.hide()
	add_keys.hide()
	remove_keys.hide()
	hide()

func _on_show_hints_requested():
	GameState.show_hints = true
	show()
	match GameState.is_serverroom:
		true:
			match current_hint:
				0:
					text_label.text = "Add Module"
					move_keys.hide()
					pickup_keys.hide()
					add_keys.show()
					remove_keys.hide()
					skip_keys.hide()
				1:
					text_label.text = "Remove Module"
					move_keys.hide()
					pickup_keys.hide()
					add_keys.hide()
					remove_keys.show()
					skip_keys.hide()
				2:
					text_label.text = "Move"
					move_keys.show()
					pickup_keys.hide()
					add_keys.hide()
					remove_keys.hide()
					skip_keys.hide()
				3:
					text_label.text = "Pick Up"
					move_keys.hide()
					skip_keys.hide()
					pickup_keys.show()
					add_keys.hide()
					remove_keys.hide()
		false:
			match current_hint:
				0:
					text_label.text = "Move"
					move_keys.show()
					skip_keys.hide()
					pickup_keys.hide()
					add_keys.hide()
					remove_keys.hide()
				1:
					text_label.text = "Skip Dialog"
					move_keys.hide()
					skip_keys.show()
					pickup_keys.hide()
					add_keys.hide()
					remove_keys.hide()
				2:
					text_label.text = "Pick Up"
					move_keys.hide()
					skip_keys.hide()
					pickup_keys.show()
					add_keys.hide()
					remove_keys.hide()

func _on_close_button_pressed() -> void:
	hide()
	current_hint = 0
	GameState.show_hints = false

func _on_previous_button_pressed() -> void:
	current_hint -= 1
	match GameState.is_serverroom:
		true:
			current_hint = (current_hint % 4 + 4) % 4
		false:
			current_hint = (current_hint % 3 + 3) % 3
	_on_show_hints_requested()

func _on_next_button_pressed() -> void:
	current_hint += 1
	match GameState.is_serverroom:
		true:
			current_hint = current_hint % 4
		false:
			current_hint = current_hint % 3
	_on_show_hints_requested()
