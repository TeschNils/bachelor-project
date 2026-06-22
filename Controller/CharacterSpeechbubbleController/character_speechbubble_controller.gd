class_name CharacterSpeechbubbleController extends Node

@export var character_speechbubble: Control
@export var text_speed: float = 0.08

@onready var text_label = character_speechbubble.get_node("TextureMarginContainer/TextLabel")
@onready var texture_margin_container = character_speechbubble.get_node("TextureMarginContainer")

@onready var texture_speechbubble_small: CompressedTexture2D = preload("res://Assets/UI/Panels/Speechbubble_Small.png")
@onready var texture_speechbubble_middle: CompressedTexture2D = preload("res://Assets/UI/Panels/Speechbubble_Middle.png")
@onready var texture_speechbubble_big: CompressedTexture2D = preload("res://Assets/UI/Panels/Speechbubble_Big.png")

var textlines: Dictionary[int, String] = {
	0: "[shake rate=20.0 level=5 connected=1]*yawn*[/shake] ... Mum? Dad?",
	1: "It's so quiet here ...",
	2: "Oh, right ... They must be at work already.",
	3: "It's okay! I can stay home alone.",
	4: "break",
	5: "Wait ... what's that colorful paper doing on my bed?",
	6: "Did Mum leave a secret note for me?",
	7: "break",
	8: "[shake rate=40.0 level=20 connected=1]No, Fair![/shake] ... A to-do list? I thought I could play all day!",
	9: "Cleaning is so boring...",
	10: "Wait! A real princess always keeps her kingdom clean.",
	11: "If I'm going to do royal chores, I need my royal outfit first!",
	12: "Let's get dressed at the dresser!",
	13: "break",
	14: "Ta-daaa! Princess Klara is ready to save the kingdom!",
	15: "First royal decree: The toys must return to their castle!"
}
var tween: Tween
var current_line: int = 0
var is_processing_dialog: bool = false

func _ready() -> void:
	InteractionManager.player_talking_enabled.connect(_start_speech)
	GameState.next_line_requested.connect(_start_speech)
	hide_speechbubble()

func _play_next_line(line: int = current_line):
	current_line = line
	if textlines.get(current_line) != "break":
		_set_textline(textlines.get(current_line))
		current_line += 1
	elif textlines.get(current_line) == "break":
		current_line += 1
		GameState.is_player_talking = false
		hide_speechbubble()
		GameState.talking_ended.emit()

func _start_speech(line: int = current_line):
	if get_parent().get_parent().process_mode != PROCESS_MODE_DISABLED:
		if current_line + 1 > textlines.size():
			GameState.is_player_talking = false
			hide_speechbubble()
			GameState.talking_ended.emit()
			return
		elif current_line + 1 <= textlines.size():
			_play_next_line(line)

func _set_textline(textline: String):
	if tween and tween.is_valid():
		tween.kill()
	text_label.visible_ratio = 0.0
	text_label.text = textline
	var speechbubble_breakpoint_small: int = 110
	var speechbubble_breakpoint_big: int = 138
	if texture_margin_container.get_combined_minimum_size().y < speechbubble_breakpoint_small:
		texture_margin_container.texture = texture_speechbubble_small
	elif texture_margin_container.get_combined_minimum_size().y >= speechbubble_breakpoint_small and texture_margin_container.size.y < speechbubble_breakpoint_big:
		texture_margin_container.texture = texture_speechbubble_middle
	elif texture_margin_container.get_combined_minimum_size().y >= speechbubble_breakpoint_big:
		texture_margin_container.texture = texture_speechbubble_big
	show_speechbubble()
	tween = get_tree().create_tween()
	var duration = text_label.text.length() * text_speed
	tween.tween_property(text_label, "visible_ratio", 1, duration)

func show_speechbubble():
	character_speechbubble.show()

func hide_speechbubble():
	character_speechbubble.hide()
