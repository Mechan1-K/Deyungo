extends Node

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("test_spawn"):
		EntitySpawner.spawn(preload("res://entities/item.tscn"), Vector2(0, 0), {"item_stack": ItemStack.new("apple", 10)})
