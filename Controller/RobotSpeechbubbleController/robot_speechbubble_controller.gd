class_name RobotSpeechbubbleController extends Node

@export var character_speechbubble: Control
@export var text_speed: float = 0.05

@onready var text_label = character_speechbubble.get_node("TextureMarginContainer/TextLabel")
@onready var texture_margin_container = character_speechbubble.get_node("TextureMarginContainer")

@onready var texture_speechbubble00: CompressedTexture2D = preload("res://Assets/UI/Panels/Speechbubble00.png")
@onready var texture_speechbubble01: CompressedTexture2D = preload("res://Assets/UI/Panels/Speechbubble01.png")
@onready var texture_speechbubble02: CompressedTexture2D = preload("res://Assets/UI/Panels/Speechbubble02.png")
@onready var texture_speechbubble03: CompressedTexture2D = preload("res://Assets/UI/Panels/Speechbubble03.png")
@onready var texture_speechbubble04: CompressedTexture2D = preload("res://Assets/UI/Panels/Speechbubble04.png")
@onready var texture_speechbubble05: CompressedTexture2D = preload("res://Assets/UI/Panels/Speechbubble05.png")

var textlines_text: Dictionary[int, String] = {
	0: "CHIRP! A text file? Oh, I love these! Carrying this module to the server will be a breeze.",
	1: "BOOP! No heavy lifting required. Just a tiny data core to slot into the main server rack!",
	2: "BEEP! My processors are smiling. Carrying this lightweight module won't even scratch my paint.",
	3: "CLICK! Text request confirmed. Hauling this tiny chip over to the server is barely work!",
	4: "WHIRR! Lightweight format detected. Time to quickly pop this data module into the server slot."
}

var textlines_image: Dictionary[int, String] = {
	0: "CLANK! An image request. Alright, time to haul some solid pixel weight over to the server racks.",
	1: "BUZZ! Visual data confirmed. Lifting and carrying this graphic module will require more engine power.",
	2: "BOOP! Not the worst, but these image modules are definitely bulky to carry all the way to the server.",
	3: "CHIRP? Oh, an image? Better adjust my grip before I carry this heavy drive to the server slot.",
	4: "CLICK! Loading visual payload. My servos will definitely feel the weight while moving this to the server."
}

var textlines_video: Dictionary[int, String] = {
	0: "ERROR 404... [shake rate=30 level=10]Oh no, a video file?![/shake] Lifting this massive module and dragging it to the server is going to crush my joints...",
	1: "HEAVY SIGH.EXE... Another video? I am so sick of carrying these gigantic blocks across the server room!",
	2: "WARNING! [shake rate=20 level=8]Core temperature rising![/shake] Hauling that heavy animation drive to the server rack is going to slow me down completely.",
	3: "CRUNCH... Warning: Gigantic format detected. My poor wheels are going to hate carrying this heavy box to the server.",
	4: "REBOOT REQUIRED... A video file again?! My gears are crying just thinking about dragging that massive core over to the server slot."
}

var tween: Tween
var is_processing_dialog: bool = false

func _ready() -> void:
	InteractionManager.player_talking_enabled.connect(_start_speech)
	GameState.next_line_requested.connect(_start_speech)
	hide_speechbubble()
	_start_speech()

func _start_speech():
	if get_parent().get_parent().process_mode != PROCESS_MODE_DISABLED:
		var format = AIManager.get_format()
		var random_line = ""
		if format:
			match format:
				"text":
					var random_key = randi() % textlines_text.size()
					random_line = textlines_text[random_key]
				"image":
					var random_key = randi() % textlines_image.size()
					random_line = textlines_image[random_key]
				"video":
					var random_key = randi() % textlines_video.size()
					random_line = textlines_video[random_key]
			_set_textline(random_line)
			await get_tree().create_timer(10).timeout
			hide_speechbubble()

func _set_textline(textline: String):
	if tween and tween.is_valid():
		tween.kill()
	text_label.visible_ratio = 0.0
	text_label.text = textline
	var clean_text = text_label.get_parsed_text()
	var duration = clean_text.length() * text_speed
	text_label.update_minimum_size() 
	if texture_margin_container.get_combined_minimum_size().y < 110:
		texture_margin_container.texture = texture_speechbubble00
	elif texture_margin_container.get_combined_minimum_size().y >= 110 and texture_margin_container.get_combined_minimum_size().y < 138:
		texture_margin_container.texture = texture_speechbubble01
	elif texture_margin_container.get_combined_minimum_size().y >= 138 and texture_margin_container.get_combined_minimum_size().y < 208:
		texture_margin_container.texture = texture_speechbubble02
	elif texture_margin_container.get_combined_minimum_size().y >= 208 and texture_margin_container.get_combined_minimum_size().y < 250:
		texture_margin_container.texture = texture_speechbubble03
	elif texture_margin_container.get_combined_minimum_size().y >= 250 and texture_margin_container.get_combined_minimum_size().y < 292:
		texture_margin_container.texture = texture_speechbubble04
	elif texture_margin_container.get_combined_minimum_size().y >= 292:
		texture_margin_container.texture = texture_speechbubble05
	show_speechbubble()
	tween = get_tree().create_tween()
	tween.tween_property(text_label, "visible_ratio", 1.0, duration)

func show_speechbubble():
	character_speechbubble.show()

func hide_speechbubble():
	character_speechbubble.hide()
