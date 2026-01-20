extends CharacterBody2D
class_name Entity

@export var entity_data: EntityData
var runtime_data := {}

var initialized := false

func _ready() -> void:
	print(self)
	if entity_data:
		runtime_data = entity_data.base_data.duplicate(true)
		runtime_data["id"] = entity_data.id
		runtime_data["health"] = entity_data.health
	
	set_collision_mask_value(2, false)
	await get_tree().physics_frame
	await get_tree().physics_frame
	set_collision_mask_value(2, true)

func create(data: Dictionary):
	for key in data:
		runtime_data[key] = data[key]

func damage(amount):
	if entity_data.health != -1:
		runtime_data["health"] -= amount
