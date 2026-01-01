extends Resource
class_name ItemStack

@export var item_id: String = ""
@export var count: int = 0
@export var item_data: Dictionary = {}

func _init(id, amount) -> void:
	item_id = id
	count = amount
	item_data = Resources.get_item_by_id(id).base_data.duplicate(true)
