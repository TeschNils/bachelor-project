@tool
class_name RichTextBounce extends RichTextEffect

var bbcode = "bounce"

func _process_custom_fx(char_fx):
	var speed = char_fx.env.get("speed", 5.0)
	var height = char_fx.env.get("height", 5.0)
	var frequency = char_fx.env.get("freq", -1.0)
	var t = Time.get_ticks_msec() / 1000.0
	var time = (t * speed) + (char_fx.relative_index * frequency)
	var bounce = pow(sin(time) * 0.5 + 0.5, 2.0)
	
	char_fx.offset.y -= bounce * height
	return true
