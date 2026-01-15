extends "res://scripts/inventory.gd"

@export var hotbar_slots: int = 9

func _ready():
	inventory = get_tree().get_first_node_in_group("player").inventory
	
	for i in range(hotbar_slots):
		var slot := preload("res://GUI/inventory_tile.tscn").instantiate()
		slot.name = str(i)
		add_child(slot)

func get_slot_selected():
	return get_tree().get_first_node_in_group("player").slot_selected

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("inventory"):
		var inv_gui_container = find_parent("Hotbar")
		inv_gui_container.visible = not inv_gui_container.visible
	
	set_slot_textures()
