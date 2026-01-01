extends Entity
class_name Item

func _process(_delta: float) -> void:
	if runtime_data.has("item_stack"):
		$sprite.texture = Resources.get_item_by_id(runtime_data["item_stack"].item_id).texture

func _physics_process(_delta: float) -> void:
	move_and_collide(Vector2(0, 0))
