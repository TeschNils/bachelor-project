@tool
extends MarginContainer
class_name TextureMarginContainer

@export var texture: Texture2D:
	set(value):
		texture = value
		queue_redraw()

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_PASS

func _draw() -> void:
	if texture:
		var control_rect = Rect2(Vector2.ZERO, size)
		draw_texture_rect(texture, control_rect, false)

func _notification(what):
	match what:
		NOTIFICATION_RESIZED:
			queue_redraw()
