class_name LabelController extends Node

@export var label: Label
@export var text_to_start_interaction: String = ""
@export var text_to_end_interaction: String = ""
@export var label_y_position: float = 20
@export var font_size: int = 32
@export var font_scale: float = 0.2

func _ready() -> void:
	if label == null:
		return
	_set_label_properties()
	hide_label()
	_set_labeltext(text_to_start_interaction)

func _set_labeltext(label_text: String):
	label.text = "Press [F] " + label_text
	_calculate_label_position()

func _set_label_properties():
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.scale = Vector2(font_scale, font_scale)
	label.add_theme_font_size_override("font_size", font_size)
	
func _calculate_label_position():
	label.reset_size()
	var scale = label.scale
	var size = label.size
	label.position = Vector2((size.x / 2) * -scale.x, -label_y_position)

func set_starttext():
	_set_labeltext(text_to_start_interaction)
	
func set_endtext():
	_set_labeltext(text_to_end_interaction)

func show_label():
	label.show()
	
func hide_label():
	label.hide()
	
