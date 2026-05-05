class_name SpeechBubbleController extends Node

@export var speech_bubble: MarginContainer

@onready var name_label = speech_bubble.get_node("MarginContainer/RichTextLabel")

func _ready() -> void:
	speech_bubble.hide()
	InteractionManager.speech_bubble_name_sent.connect(_on_speech_bubble_name_sent)

func show_speech_bubble():
	speech_bubble.show()

func hide_speech_bubble():
	speech_bubble.hide()

func _calculate_position():
	speech_bubble.size = Vector2.ZERO
	var bubble_width = speech_bubble.size.x
	print(bubble_width)
	print(speech_bubble.position)
	speech_bubble.position.x -= (bubble_width / 2) * speech_bubble.scale.x
	print(speech_bubble.position)

func _on_speech_bubble_name_sent(target: SpeechBubbleController, object_name: String):
	if target == self:
		name_label.text = object_name
	_calculate_position()
