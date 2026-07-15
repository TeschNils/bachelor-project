extends AnimatedSprite2D

@onready var marker: Marker2D = get_node("Marker")

func _ready() -> void:
	hide()
	InteractionManager.intercom_answered.connect(_on_intercom_answered)

func _on_intercom_answered():
	GameState.speechbubble_marker_dad = marker
	await GameState.talking_ended
	show()
