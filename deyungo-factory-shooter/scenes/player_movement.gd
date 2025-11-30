extends CharacterBody2D

@export var movement_speed : float = 500
var character_direction : Vector2

var block = preload("res://scenes/test_block.tscn")

func _physics_process(_delta: float) -> void:
	character_direction.x = Input.get_axis("move_left", "move_right")
	character_direction.y = Input.get_axis("move_up", "move_down")
	character_direction = character_direction.normalized()
	
	if character_direction.x > 0:
		%sprite.flip_h = false
	elif character_direction.x < 0:
		%sprite.flip_h = true
	
	if character_direction:
		velocity = character_direction * movement_speed
		if %sprite.animation != "walking":
			%sprite.animation = "walking"
	else:
		velocity = velocity.move_toward(Vector2.ZERO, movement_speed)
		if %sprite.animation != "idle":
			%sprite.animation = "idle"
	move_and_slide()

func _process(_delta) -> void:
	if Input.is_action_just_pressed("place_test_block"):
		var instance = block.instantiate()
		instance.global_position = global_position
		add_sibling(instance)
