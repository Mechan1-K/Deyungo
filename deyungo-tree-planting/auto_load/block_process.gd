extends Node

@export var tps: int = 20

var block_data: Dictionary = {}
var time_offset: int

func _ready() -> void:
	time_offset = Time.get_ticks_msec()

func _process(_delta: float) -> void:
	if Time.get_ticks_msec() - time_offset >= 1000/tps:
		time_offset = Time.get_ticks_msec()
		
		var foreground = get_tree().get_first_node_in_group("build_foreground")
		
		if foreground != null:
			for building in Resources.get_buildings():
				if building.logic != null:
					for block in foreground.get_used_cells_by_id(building.source_id, building.atlas_coords):
						building.logic.duplicate(true).tick(Vector2i(block), block_data, foreground)
