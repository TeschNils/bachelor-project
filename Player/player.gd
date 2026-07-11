extends CharacterBody2D

@export var speed: int = 300
var input_axis: Vector2 = Vector2.ZERO
var current_direction_name: String = ""
var is_princess: bool = false

func _ready() -> void:
	if is_princess:
		$AnimatedSprite2D.play("idle_princess")
	else:
		$AnimatedSprite2D.play("idle_pajamas")
	InteractionManager.player_direction_changed.connect(_on_direction_changed)
	InteractionManager.player_change_cloth_requested.connect(_on_player_change_cloth_requested)
	SceneManager.scene_switched.connect(_on_scene_switched)

func stop_movement():
	input_axis = Vector2.ZERO
	velocity = Vector2.ZERO
	_play_animation("idle")

func get_current_direction():
	return current_direction_name

func _on_player_change_cloth_requested():
	if self.get_parent().process_mode != PROCESS_MODE_DISABLED and self.get_parent().name == "Childsroom":
		InteractionManager.freeze_player_requested.emit()
		$AnimatedSprite2D.play("changing_cloth")
		await $AnimatedSprite2D.animation_finished
		InteractionManager.change_cloth_finished.emit()
		is_princess = true
		_play_animation("idle")
		InteractionManager.unfreeze_player_requested.emit()
	else:
		is_princess = true

func _on_direction_changed(direction: Vector2) -> void:
	input_axis = direction

func _physics_process(_delta: float) -> void:
	if not GameState.show_hints:
		velocity = input_axis * speed
		if input_axis.length() > 0:
			current_direction_name = _get_direction_name(input_axis)
			_play_animation("walk")
		else:
			_play_animation("idle")
	move_and_slide()

func _get_direction_name(vector: Vector2) -> String:
	if vector.x > 0:
		return "right"
	if vector.x < 0:
		return "left"
	return current_direction_name

func _play_animation(state: String) -> void:
	if is_princess:
		if state == "idle":
			$AnimatedSprite2D.play("idle_princess")
			return
		elif state == "walk":
			var anim_name = "walk_" + current_direction_name + "_princess"
			$AnimatedSprite2D.play(anim_name)
	else:
		if state == "idle":
			$AnimatedSprite2D.play("idle_pajamas")
			return
		elif state == "walk":
			var anim_name = "walk_" + current_direction_name + "_pajamas"
			$AnimatedSprite2D.play(anim_name)

func _on_scene_switched(from_scene, to_scene):
	if self.get_parent().process_mode != PROCESS_MODE_DISABLED:
		var doors = self.get_parent().get_node("Background")
		if self.get_parent().name == "Hallway" and to_scene == "Hallway" and self.get_parent().process_mode != PROCESS_MODE_DISABLED:
			match from_scene:
				"Childsroom":
					self.global_position.x = doors.get_node("Childsroom").global_position.x
				"Kitchen":
					self.global_position.x = doors.get_node("Kitchen").global_position.x
				"Livingroom":
					self.global_position.x = doors.get_node("Livingroom").global_position.x
				"Office":
					self.global_position.x = doors.get_node("Office").global_position.x
				"Bathroom":
					self.global_position.x = doors.get_node("Bathroom").global_position.x
		elif from_scene == "Serverroom" and to_scene == "Office":
			return
		else:
			self.global_position.x = doors.get_node(to_scene).global_position.x
