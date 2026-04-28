extends Node2D

@onready var scene_root = $CurrentScene

func _ready() -> void:
	SceneManager.register_as_root(scene_root)
	SceneManager.root_registered.emit()
