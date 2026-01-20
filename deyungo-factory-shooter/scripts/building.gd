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
var selected: BuildingData = null
var mine_progress: int = 0
var cell_damage := {}

func _process(_delta: float) -> void:
	var selected_item = get_tree().get_first_node_in_group("player").get_selected_item()
	if selected_item != null:
		if Resources.get_item_by_id(selected_item.item_id).placeable:
			selected = Resources.get_building_by_id(selected_item.item_id)
			mode = "build"
		elif Resources.get_item_by_id(selected_item.item_id).tool[0] != "":
			selected = null
			mode = "mine"
		else:
			selected = null
	
	if selected != null or mode == "mine":
		var tile_pos = local_to_map(to_local(get_global_mouse_position()))
		
		var hovered = selected
		if get_origin_tile_data(tile_pos) != {} and mode == "mine":
			hovered = get_origin_tile_data(tile_pos)["building"]
		
		var atlas
		if hovered != null:
			atlas = tile_set.get_source(hovered.source_id) as TileSetAtlasSource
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
		elif mode == "mine":
			if get_origin_tile_data(tile_pos) != {}:
				$preview.modulate = Color(0.7, 0.7, 0.7, 1)
				$preview.position = map_to_local(tile_pos) - Vector2(atlas.get_tile_data(hovered.atlas_coords, 0).texture_origin) - (Vector2(get_origin_tile_data(tile_pos)["offset"]) * Vector2(tile_set.tile_size))
			else:
				$preview.modulate = Color(0, 0, 0, 0)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var tile_pos := local_to_map(to_local(get_global_mouse_position()))
		var tile_data = get_origin_tile_data(tile_pos)
		
		var player = get_tree().get_first_node_in_group("player")
		var selected_item = player.get_selected_item()
		if selected_item != null and selected_item.get("item_id") != null:
			if mode == "build":
				if Resources.get_item_by_id(selected_item.item_id).placeable:
					if can_place_tile(tile_pos):
						player.inventory.withdraw_from_slot(player.slot_selected)
						set_cell(tile_pos, selected.source_id, selected.atlas_coords)
			elif mode == "mine":
				if tile_data != {}:
					var item_type = Resources.get_item_by_id(selected_item.item_id)
					if item_type.tool[0] == tile_data["building"].mined_with and item_type.tool[1] >= tile_data["building"].mining_level:
						var damage = item_type.tool[1] + 1 - tile_data["building"].mining_level
						if cell_damage.has(tile_data["pos"]):
							cell_damage[tile_data["pos"]] += damage
						else:
							cell_damage[tile_data["pos"]] = damage
						
						if cell_damage[tile_data["pos"]] >= tile_data["building"].durability:
							set_cell(tile_data["pos"])
							cell_damage[tile_data["pos"]] = 0
							EntitySpawner.spawn(preload("res://entities/item.tscn"), to_global(map_to_local(tile_pos)), {"item_stack": ItemStack.new(tile_data["building"].building_id, 1)})
