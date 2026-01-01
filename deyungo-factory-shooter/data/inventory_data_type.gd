extends Resource
class_name Inventory

@export var name: String = "Inventory"
@export var slot_amount: int = 1
@export var output_slots: Array[int] = []

@export var items: Dictionary = {}

func _init(slots: int, inv_name: String = "Inventory", output: Array[int] = []) -> void:
	name = inv_name
	slot_amount = slots
	output_slots = output
	for i in range(slot_amount):
		items[i] = null

func get_slot_occupied_count() -> int:
	var count := 0
	for i in items.values():
		if i != null:
			count += 1
	return count

func get_first_occupied(count: int = 1) -> int:
	for i in items:
		if items[i] != null:
			if items[i].count >= count:
				return i
	return -1

func get_first_item_id(item_id, count: int = 1) -> int:
	for i in items:
		if items[i] != null:
			if items[i].count >= count and items[i].item_id == item_id:
				return i
	return -1

func confirm_counts():
	for i in items:
		if items[i].count <= 0:
			items[i] = null

func deposit_item(itemstack: ItemStack, try_swap: bool = false) -> ItemStack:
	for i in items:
		var item = items[i]
		if item == null:
			items[i] = itemstack
		else:
			if item.item_id == itemstack.item_id and item.item_data == itemstack.item_data:
				var max_count = Resources.get_item_by_id(item.item_id).max_count
				if item.count + itemstack.count <= max_count:
					item.count += itemstack.count
					return null
				else:
					item.count = max_count
					return ItemStack.new(item.item_id, item.count + itemstack.count - max_count)
			elif try_swap:
				var temp = item.duplicate(true)
				items[i] = itemstack
				return temp
	
	return itemstack.duplicate(true)

func withdraw_from_slot(slot_id, count: int = 1) -> ItemStack:
	if items[slot_id] == null or slot_id == -1:
		return null
	
	var withdrawn = items[slot_id].duplicate(true)
	if items[slot_id].count >= count:
		withdrawn.count = count
		items[slot_id] -= count
	else:
		withdrawn.count = items[slot_id].count
		items[slot_id] = 0
	
	confirm_counts()
	
	return withdrawn

func withdraw_items(count: int = 1, strict: bool = false) -> ItemStack:
	var first_occupied := get_first_occupied(count if strict else 1)
	
	return withdraw_from_slot(first_occupied, count)

func withdraw_item_id(item_id, count: int = 1, strict: bool = false) -> ItemStack:
	var first_occupied := get_first_item_id(item_id, count if strict else 1)
	
	return withdraw_from_slot(first_occupied, count)
