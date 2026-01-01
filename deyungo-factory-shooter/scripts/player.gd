extends CharacterBody2D

@export var movement_speed: float = 100
var character_direction: Vector2

@export var inventory: Inventory = Inventory.new(36)

func _ready() -> void:
	inventory.deposit_item(ItemStack.new("apple", 10))
	
	var gui_inventory = get_tree().get_first_node_in_group("inventory")
	await gui_inventory.ready
	gui_inventory.link_inventory(inventory)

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
