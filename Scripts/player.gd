extends CharacterBody2D

@export var speed: int = 80
var current_direction: String = "none"
var current_interactable = null

func _ready() -> void:
	$AnimatedSprite2D.play("idle_north")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and current_interactable != null:
		current_interactable.interact(self)

func _physics_process(delta: float) -> void:
	player_movement(delta)

func player_movement(delta: float) -> void:
	if Input.is_action_pressed("walk_north"):
		current_direction = "north_east"
		velocity.x = speed * 0.707
		velocity.y = -speed * 0.707
		movement_animation(true)
	elif Input.is_action_pressed("walk_east"):
		current_direction = "south_east"
		velocity.x = speed * 0.707
		velocity.y = speed * 0.707
		movement_animation(true)
	elif Input.is_action_pressed("walk_south"):
		current_direction = "south_west"
		velocity.x = -speed * 0.707
		velocity.y = speed * 0.707
		movement_animation(true)
	elif Input.is_action_pressed("walk_west"):
		current_direction = "north_west"
		velocity.x = -speed * 0.707
		velocity.y = -speed * 0.707
		movement_animation(true)
	else:
		velocity.x = 0
		velocity.y = 0
		movement_animation(false)
		
	move_and_slide()


func movement_animation(movement: bool) -> void:
	var dir = current_direction
	var animation = $AnimatedSprite2D
	
	if dir == "north_east":
		if movement == true:
			animation.play("walk_north_east")
		elif movement == false:
			animation.play("idle_north_east")
	elif dir == "south_east":
		if movement == true:
			animation.play("walk_south_east")
		elif movement == false:
			animation.play("idle_south_east")
	elif dir == "south_west":
		if movement == true:
			animation.play("walk_south_west")
		elif movement == false:
			animation.play("idle_south_west")
	elif dir == "north_west":
		if movement == true:
			animation.play("walk_north_west")
		elif movement == false:
			animation.play("idle_north_west")
