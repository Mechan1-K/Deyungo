extends GridContainer

var inventory: Inventory

const tile = preload("res://scenes/inventory_tile.tscn")

func link_inventory(inv: Inventory):
	inventory = inv
	
	for i in range(inventory.slot_amount):
		var slot := preload("res://scenes/inventory_tile.tscn").instantiate()
		slot.name = str(i)
		add_child(slot)

func _process(_delta: float) -> void:
	for slot in get_children():
		var inv_item = inventory.items[int(slot.name)]
		if inv_item != null:
			slot.find_child("item").texture = Resources.get_item_by_id(inv_item.item_id).texture
			slot.find_child("count").text = str(inv_item.count)
		else:
			slot.find_child("item").texture = null
			slot.find_child("count").text = ""
