extends GridContainer

var inventory: Inventory

const tile = preload("res://GUI/inventory_tile.tscn")

func interact_with_slot(slot_id: int):
	var item_holding = get_tree().get_first_node_in_group("item_holding")
	if item_holding.get_holding() == null:
		item_holding.holding.deposit_item(inventory.withdraw_from_slot(slot_id, -1))
	else:
		item_holding.holding.items[0] = inventory.deposit_to_slot(item_holding.get_holding(), slot_id, true)
	
	item_holding.holding.confirm_counts()

func alt_interact_with_slot(slot_id: int):
	var item_holding = get_tree().get_first_node_in_group("item_holding")
	var item = item_holding.get_holding()
	if item == null:
		item_holding.holding.deposit_item(inventory.withdraw_from_slot(slot_id, -2))
	elif inventory.items[slot_id] == null or inventory.items[slot_id].get("item_id") == item.item_id:
		var withdrawn = item_holding.holding.withdraw_items(1)
		if inventory.deposit_to_slot(withdrawn, slot_id) != null:
			item.count += 1
	
	item_holding.holding.confirm_counts()

func set_slot_textures():
	for slot in get_children():
		var inv_item = inventory.items[int(slot.name)]
		if inv_item != null:
			slot.find_child("item").texture = Resources.get_item_by_id(inv_item.item_id).texture
			slot.find_child("count").text = str(inv_item.count)
		else:
			slot.find_child("item").texture = null
			slot.find_child("count").text = ""

func _ready():
	inventory = get_tree().get_first_node_in_group("player").inventory
	
	for i in range(inventory.slot_amount):
		var slot := preload("res://GUI/inventory_tile.tscn").instantiate()
		slot.name = str(i)
		add_child(slot)
	
	get_parent().get_parent().find_child("name").text = inventory.name

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("inventory"):
		var inv_gui_container = find_parent("Inventory")
		inv_gui_container.visible = not inv_gui_container.visible
	
	set_slot_textures()
