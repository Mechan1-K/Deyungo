extends PanelContainer

var shop_items: Array[Dictionary] = [
	{
		"id": "iron_axe",
		"name": "Gooder axe",
		"cost": 1000,
		"image": preload("res://assets/Netherite_Axe.png")
	}
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var shop_item
	for item in shop_items:
		shop_item = preload("res://GUI/shop_item.tscn").instantiate()
		shop_item.find_child("item").texture = item["image"]
		shop_item.find_child("name").text = item["name"]
		shop_item.find_child("cost").text = str(item["cost"])
		shop_item.item_id = item["id"]
		add_child(shop_item)
