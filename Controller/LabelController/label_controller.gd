class_name LabelController extends Node

@export var label: Label
@export var text_to_start_interaction: String = ""
@export var text_to_end_interaction: String = ""

func _ready() -> void:
	if label == null:
		return
	hide_label()
	_set_labeltext(text_to_start_interaction)
	
func _set_labeltext(label_text: String):
	label.text = "Press [F] " + label_text
	
func set_starttext():
	_set_labeltext(text_to_start_interaction)
	
func set_endtext():
	_set_labeltext(text_to_end_interaction)

func show_label():
	label.show()
	
func hide_label():
	label.hide()
