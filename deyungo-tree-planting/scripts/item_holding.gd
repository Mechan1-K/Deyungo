extends PanelContainer

var holding := Inventory.new(1)

func get_holding() -> ItemStack:
	return holding.items[0]

func _ready() -> void:
	visible = true

func _process(_delta: float) -> void:
	if get_holding() != null:
		var item_texture = Resources.get_item_by_id(get_holding().item_id).texture
		$icon.texture = item_texture
		$icon.size = get_tree().get_first_node_in_group("inv_item").get_size()
		size = get_tree().get_first_node_in_group("inv_item").get_size()
		$count.text = str(get_holding().count)
	else:
		$icon.texture = null
		$count.text = ""
	
	position = get_global_mouse_position()
