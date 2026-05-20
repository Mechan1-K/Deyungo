extends Node

var entity_container: Node = null

func spawn(scene: PackedScene, position: Vector2, instance_data: Dictionary) -> CharacterBody2D:
	if entity_container == null:
		push_warning("Tried to spawn entity when container was null")
		return
	var entity = scene.instantiate()
	entity.global_position = position
	entity_container.add_child(entity)
	entity.create(instance_data)
	
	return entity
