extends CharacterBody2D
class_name Entity

@export var entity_data: EntityData
var runtime_data := {}

var initialized := false

func _ready() -> void:
	if entity_data:
		runtime_data = entity_data.entity_data.duplicate(true)
		runtime_data["id"] = entity_data.id
		runtime_data["health"] = entity_data.health

func create(data: Dictionary):
	for key in data:
		runtime_data[key] = data[key]

func damage(amount):
	if entity_data.health != -1:
		runtime_data["health"] -= amount
