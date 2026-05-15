extends Camera2D

func _ready() -> void:
	if get_parent().get_parent().process_mode != PROCESS_MODE_DISABLED:
		self.make_current()
	SceneManager.scene_switched.connect(_on_scene_switched)

func _on_scene_switched():
	print(get_parent().get_parent().process_mode)
	if get_parent().get_parent().process_mode != PROCESS_MODE_DISABLED:
		self.make_current()
