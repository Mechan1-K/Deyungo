extends Resource
class_name ItemStack

@export var item_id: String = ""
@export var count: int = 0
@export var item_data: Dictionary = {}

func _init(id = "", amount = 0) -> void:
	if amount != 0:
		item_id = id
		count = amount
		item_data = Resources.get_item_by_id(id).base_data.duplicate(true)

func clone() -> ItemStack:
	var cloned := new(item_id, count)
	cloned.item_data = item_data
	return cloned
