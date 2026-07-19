@tool
extends MarginContainer
class_name TextureMarginContainer

@export var texture: Texture2D:
	set(value):
		texture = value
		queue_redraw()

@export var flip_h: bool = false:
	set(value):
		flip_h = value
		queue_redraw()

@export var flip_v: bool = false:
	set(value):
		flip_v = value
		queue_redraw()

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_PASS

func _draw() -> void:
	if not texture:
		return

	var draw_scale := Vector2(
		-1.0 if flip_h else 1.0,
		-1.0 if flip_v else 1.0
	)
	var origin := Vector2(
		size.x if flip_h else 0.0,
		size.y if flip_v else 0.0
	)

	draw_set_transform(origin, 0.0, draw_scale)
	draw_texture_rect(texture, Rect2(Vector2.ZERO, size), false)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func _notification(what):
	match what:
		NOTIFICATION_RESIZED:
			queue_redraw()
