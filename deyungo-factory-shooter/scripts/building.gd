extends TileMapLayer



func get_occupied_tiles() -> Array:
	var occupied := []
	
	for resource in Resources.get_buildings():
		for tile in get_used_cells_by_id(resource.get("source_id"), resource.get("atlas_coords")):
			for width in range(resource.get("tile_size").x):
				for height in range(resource.get("tile_size").y):
					occupied.append(Vector2i(tile) + Vector2i(width, height))
	
	return occupied

func get_origin_tile_data(coords: Vector2i) -> Dictionary:
	for resource in Resources.get_buildings():
		for tile in get_used_cells_by_id(resource.source_id, resource.atlas_coords):
			for width in range(resource.tile_size.x):
				for height in range(resource.tile_size.y):
					if tile + Vector2i(width, height) == coords:
						return {"pos": tile, "offset": Vector2i(width, height), "building": resource}
	return {}

func can_place_tile(tile_pos) -> bool:
	var can_place := true
	for width in range(selected.tile_size.x):
		for height in range(selected.tile_size.y):
			if tile_pos + Vector2i(width, height) in get_occupied_tiles():
				can_place = false
	return can_place

var mode = "build"
var selected: BuildingData = load("res://buildings/test_building.tres")

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("mode_build"):
		mode = "build"
		print("Building!")
	if Input.is_action_just_pressed("mode_destroy"):
		mode = "destroy"
		print("Destroying!")
	
	if Input.is_action_just_pressed("building_1"):
		selected = load("res://buildings/test_building.tres")
	if Input.is_action_just_pressed("building_2"):
		selected = load("res://buildings/toast_building.tres")
	
	var tile_pos = local_to_map(to_local(get_global_mouse_position()))
	
	var hovered = selected
	if get_origin_tile_data(tile_pos) != {} and mode == "destroy":
		hovered = get_origin_tile_data(tile_pos)["building"]
	
	var atlas := tile_set.get_source(hovered.source_id) as TileSetAtlasSource
	
	var texture := AtlasTexture.new()
	texture.atlas = atlas.texture
	texture.region = atlas.get_tile_texture_region(hovered.atlas_coords)
	
	$preview.texture = texture
	$preview.position = map_to_local(tile_pos) - Vector2(atlas.get_tile_data(hovered.atlas_coords, 0).texture_origin)
	
	if mode == "build":
		if can_place_tile(tile_pos):
			$preview.modulate = Color(1, 1, 1, 0.5)
		else:
			$preview.modulate = Color(1, 0.1, 0.1, 0.5)
	elif mode == "destroy":
		if get_origin_tile_data(tile_pos) != {}:
			$preview.modulate = Color(1, 0.5, 0.1, 0.6)
			$preview.position = map_to_local(tile_pos) - Vector2(atlas.get_tile_data(hovered.atlas_coords, 0).texture_origin) - (Vector2(get_origin_tile_data(tile_pos)["offset"]) * Vector2(tile_set.tile_size))
		else:
			$preview.modulate = Color(0, 0, 0, 0)

func _input(event) -> void:
	if event is InputEventMouseButton and event.pressed:
		var tile_pos := local_to_map(to_local(get_global_mouse_position()))
		if mode == "build":
			if can_place_tile(tile_pos):
				set_cell(tile_pos, selected.source_id, selected.atlas_coords)
				print("Placed building")
			else:
				print("Tiles occupied!")
		elif mode == "destroy":
			if get_origin_tile_data(tile_pos) != {}:
				set_cell(get_origin_tile_data(tile_pos)["pos"])
				print("Destroyed building")
			else:
				print("No building here!")
				
			
		print(get_occupied_tiles())
