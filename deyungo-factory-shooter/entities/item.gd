extends Entity
class_name Item

func _ready() -> void:
	super._ready()
	$Area2D.body_entered.connect(on_body_entered)

func _process(delta: float) -> void:
	if runtime_data.has("item_stack"):
		if runtime_data["item_stack"] != null:
			$sprite.texture = Resources.get_item_by_id(runtime_data["item_stack"].item_id).texture
	
	if runtime_data["pickup_time"] > 0:
		runtime_data["pickup_time"] -= delta*1000
	
	if runtime_data["pickup_time"] < 0:
		runtime_data["pickup_time"] = 0

func _physics_process(delta: float) -> void:
	if move_and_collide(velocity * delta):
		velocity = Vector2.ZERO
	
	if velocity.length() > 0:
		velocity *= 0.95

func on_body_entered(body):
	if body.is_in_group("player") and runtime_data["pickup_time"] == 0:
		runtime_data["item_stack"] = get_tree().get_first_node_in_group("player").inventory.deposit_item(runtime_data["item_stack"])
		if runtime_data["item_stack"] == null:
			queue_free()
		elif runtime_data["item_stack"].count <= 0:
			queue_free()
