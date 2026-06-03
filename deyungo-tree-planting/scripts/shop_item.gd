extends Control

var item_id: String
var cost: int

func _ready() -> void:
	find_child("buy").pressed.connect(buy_pressed)

func buy_pressed():
	var player = get_tree().get_first_node_in_group("player")
	
	if player.money >= cost:
		player.money -= cost
		player.inventory.deposit_item(ItemStack.new(item_id, 1))
	else:
		var poor = find_parent("GUI").find_child("poor")
		poor.visible = true
		await get_tree().create_timer(1).timeout
		poor.visible = false
