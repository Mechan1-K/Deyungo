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
		if items[i] != null:
			if items[i].count <= 0:
				items[i] = null

func deposit_to_slot(itemstack: ItemStack, slot_id: int, try_swap: bool = false):
	if itemstack == null:
		return null
	
	var item = items[slot_id]
	if item == null:
		items[slot_id] = itemstack
		return null
	else:
		var max_count = Resources.get_item_by_id(item.item_id).max_count
		if item.item_id == itemstack.item_id and item.item_data == itemstack.item_data and item.count < max_count:
			if item.count + itemstack.count <= max_count:
				item.count += itemstack.count
				return null
			else:
				var rest = ItemStack.new(item.item_id, item.count + itemstack.count - max_count)
				item.count = max_count
				return rest
		elif try_swap:
			var temp = item.clone()
			items[slot_id] = itemstack
			return temp
	return itemstack.clone()

func deposit_item(itemstack: ItemStack, try_swap: bool = false) -> ItemStack:
	if itemstack == null:
		return null
	
	var rest = itemstack
	for i in items:
		rest = deposit_to_slot(rest, i, try_swap)
		#if rest != itemstack:
			#return rest
	
	return rest

func withdraw_from_slot(slot_id, count: int = 1) -> ItemStack:
	if items[slot_id] == null or slot_id == -1:
		return null
	
	var withdrawn = items[slot_id].clone()
	if count == -1:
			count = Resources.get_item_by_id(withdrawn.item_id).max_count
	elif count == -2:
		count = int(items[slot_id].count/2)
		
	if items[slot_id].count >= count:
		withdrawn.count = count
		items[slot_id].count -= count
	else:
		withdrawn.count = items[slot_id].count
		items[slot_id].count = 0
	
	confirm_counts()
	
	return withdrawn

func withdraw_items(count: int = 1, strict: bool = false) -> ItemStack:
	var first_occupied := get_first_occupied(count if strict else 1)
	
	return withdraw_from_slot(first_occupied, count)

func withdraw_item_id(item_id, count: int = 1, strict: bool = false) -> ItemStack:
	var first_occupied := get_first_item_id(item_id, count if strict else 1)
	
	return withdraw_from_slot(first_occupied, count)
