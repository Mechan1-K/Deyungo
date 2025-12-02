extends TileMapLayer

var timer := 0.0

func _input(event) -> void:
	if event is InputEventMouseButton and event.pressed:
		set_cell(local_to_map(to_local(get_global_mouse_position())), 0, Vector2(1, 1))

func _process(delta: float) -> void:
	timer += delta
	
	if timer >= 1.0:
		for coords in get_used_cells():
			print(str(coords) + "changing")
			set_cell(coords, 0, get_cell_atlas_coords(coords) + Vector2i(1,0))
		timer = 0.0
