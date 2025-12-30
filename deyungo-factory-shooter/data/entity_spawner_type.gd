extends Node
class_name EntitySpawner

var entity_container: Node

func _init() -> void:
	entity_container = get_tree().get_first_node_in_group("entity_container")

func spawn(scene: PackedScene, position: Vector2, instance_data: Dictionary):
	var entity = scene.instantiate()
	entity.global_position = position
	entity.create(instance_data)
	
	entity_container.add_child(entity)
