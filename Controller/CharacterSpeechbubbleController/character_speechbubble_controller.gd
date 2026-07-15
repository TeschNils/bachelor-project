class_name CharacterSpeechbubbleController extends Node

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

var textlines: Dictionary[int, String] = {
	0: "[shake rate=20.0 level=5 connected=1]*yawn*[/shake] [bounce]...[/bounce] Mum? Dad?",
	1: "It's so quiet here [bounce]...[/bounce]",
	2: "Oh, right [bounce]...[/bounce] They must be at work already.",
	3: "It's okay! I can stay home alone.",
	4: "break",

	5: "Wait [bounce]...[/bounce] what's that colorful paper doing on my bed?",
	6: "Did Mum leave a secret note for me?",
	7: "break",

	8: "[shake rate=40.0 level=20 connected=1]No, Fair![/shake] [bounce]...[/bounce] A to-do list? I thought I could play all day!",
	9: "Cleaning is so boring[bounce]...[/bounce]",
	10: "Wait! A real princess always keeps her kingdom clean.",
	11: "If I'm going to do royal chores, I need my royal outfit first!",
	12: "Let's get dressed at the dresser!",
	13: "break",
	
	14: "Ta-daaa! Princess Klara is ready to save the kingdom!",
	15: "First royal decree: The toys must return to their castle!",
	16: "break",
	
	17: "Yay! The toys are back in their castle! Safe and sound.",
	18: "But look at those poor books scattered all over the floor.",
	19: "They must be feeling so lonely away from their home!",
	20: "Next royal mission: Let's put the books back on the shelf!",
	21: "break",
	
	22: "Wow, the bookshelf looks so beautiful now! Just like a royal library.",
	23: "Oh, wait[bounce]...[/bounce] there is still one more thing.",
	24: "The chair at the drawing table is tipped over!",
	25: "A real princess always keeps her throne standing tall. Let's put the chair back up!",
	26: "break",
	
	27: "Phew! The chair is back up where it belongs.",
	28: "That means[bounce]...[/bounce] all my royal chores are officially done! [bounce speed=12.0 height=15.0 freq=0.5]Yay![/bounce]",
	29: "Wait, there's something written on the back of the paper?",
	30: "break",
	
	31: "Huh? [shake rate=40.0 level=15.0 connected=1]'More chores'?![/shake] Wash the dirty laundry[bounce]...[/bounce] hang it up to dry[bounce]...[/bounce]",
	32: "But[bounce]...[/bounce] I don't know how to use the big washing machine! [shake rate=20.0 level=5.0 connected=1]I'm too little![/shake]",
	33: "How am I supposed to do this all by myself?",
	34: "Hmm[bounce]...[/bounce] Dad always talks about that smart AI helper on his computer.",
	35: "He uses it to learn complicated computer stuff he doesn't know yet.",
	36: "Maybe the computer in the office can help me too!",
	37: "Yes! Let's go to the office and ask the Computer how to do the laundry!",
	38: "break",
	
	39: "Mum? Dad? Is that you?",
	40: "break",
	
	41: "We're home, sweetheart! We... wait, what is this?",
	42: "[shake rate=30.0 level=10 connected=1]Has everything... already been taken care of?[/shake] The dishes are put away, the plant is watered...",
	43: "And the laundry is washed and hanging up to dry! How on earth did you do all of this?",
	44: "break",
	
	45: "[bounce speed=8.0 height=12.0 freq=0.3]Ta-daaa![/bounce] Princess Klara successfully saved the kingdom from the chaos! I finished all my royal chores!",
	46: "break",
	
	47: "But how did you know how to do all of this?",
	48: "break",
	
	49: "I didn't know how everything worked at first, so I asked the smart helper on Dad's computer! Just like you always do.",
	50: "break",
	
	51: "[bounce]Haha[/bounce] That is very clever of you, but next time you should ask us first before talking to the AI.",
	52: "Generating those smart answers actually consumes a huge amount of energy and water, especially when you ask for videos.",
	53: "That is why we always need to think carefully if we really need an AI, or if a simple search on the internet is already enough.",
	54: "break",
	
	55: "Oh, Dad... I didn't know that. I'm so sorry! I hope I didn't waste too much water and energy.",
	56: "break",
	
	57: "Don't worry, sweetie, it is not that bad. Next time, I can explain to you exactly how much resources different tasks use.",
	58: "I believe that anyone who uses AI should also understand the environmental footprint of their usage.",
	59: "break",
	
	60: "Alright! But can we please play royal family now? You can be the brave knight, Mum is the queen, and I am the princess!",
	61: "break"
}

var tween: Tween
var current_line: int = 0
var is_processing_dialog: bool = false

func _ready() -> void:
	InteractionManager.player_talking_enabled.connect(_start_speech)
	InteractionManager.change_speechbubble_position_requested.connect(_on_change_speechbubble_position_requested)
	GameState.next_line_requested.connect(_start_speech)
	GameState.dialog_jump_requested.connect(_jump_to_line)
	hide_speechbubble()

func _start_speech(line: int = current_line):
	if get_parent().get_parent().process_mode != PROCESS_MODE_DISABLED:
		if current_line + 1 > textlines.size():
			GameState.is_player_talking = false
			hide_speechbubble()
			GameState.talking_ended.emit()
			return
		elif current_line + 1 <= textlines.size():
			_play_next_line(line)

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

func _set_textline(textline: String):
	if tween and tween.is_valid():
		tween.kill()
	text_label.visible_ratio = 0.0
	text_label.text = textline
	var clean_text = text_label.get_parsed_text()
	var duration = clean_text.length() * text_speed
	if texture_margin_container.get_combined_minimum_size().y >= 82 and texture_margin_container.get_combined_minimum_size().y < 124:
		texture_margin_container.texture = texture_speechbubble00
	elif texture_margin_container.get_combined_minimum_size().y >= 124 and texture_margin_container.get_combined_minimum_size().y < 166:
		texture_margin_container.texture = texture_speechbubble01
	elif texture_margin_container.get_combined_minimum_size().y >= 166 and texture_margin_container.get_combined_minimum_size().y < 208:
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

func _jump_to_line(line: int):
	if tween and tween.is_valid():
		tween.kill()
	hide_speechbubble()
	GameState.is_player_talking = false
	current_line = line

func _on_change_speechbubble_position_requested(position: Vector2, is_flipped_h: bool, reset_position: bool = false):
	character_speechbubble.set_global_position(position)
	if is_flipped_h:
		character_speechbubble.get_node("TextureMarginContainer").flip_h = true
		character_speechbubble.get_node("TextureRect").flip_h = true
	if not reset_position:
		character_speechbubble.set_global_position(position)
	else:
		character_speechbubble.position = Vector2(-580.0, -496.0)
