extends PanelContainer

var item_scene = preload("res://entities/item.tscn")

func _gui_input(event: InputEvent) -> void:
	var held = get_tree().get_first_node_in_group("item_holding")
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if held.get_holding() != null:
			EntitySpawner.spawn(item_scene, get_tree().get_first_node_in_group("player").position, {"item_stack": held.holding.withdraw_items(-1)})
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
		if held.get_holding() != null:
			EntitySpawner.spawn(item_scene, get_tree().get_first_node_in_group("player").position, {"item_stack": held.holding.withdraw_items(1)})
		

func _process(_delta: float) -> void:
	if get_tree().get_first_node_in_group("item_holding").get_holding() == null:
		mouse_filter = Control.MOUSE_FILTER_PASS
	else:
		mouse_filter = Control.MOUSE_FILTER_STOP
