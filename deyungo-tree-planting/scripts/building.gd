extends TileMapLayer

@export var build_distance: float = 70
@export var mine_distance: float = 70
@export var interact_distance: float = 70

var mode = "build"
var selected: BuildingData = null
var mine_progress: int = 0
var cell_damage := {}

func distance_to_player(tile_pos: Vector2i):
	var player = get_tree().get_first_node_in_group("player")
	return (player.position - to_global(map_to_local(tile_pos))).length()

func get_occupied_tiles() -> Array:
	var occupied := []
	
	for resource in Resources.get_buildings():
		for tile in get_used_cells_by_id(resource.get("source_id"), resource.get("atlas_coords")):
			for width in range(resource.get("tile_size").x):
				for height in range(resource.get("tile_size").y):
					occupied.append(Vector2i(tile) + Vector2i(width, -height))
	
	return occupied

func get_origin_tile_data(coords: Vector2i) -> Dictionary:
	for resource in Resources.get_buildings():
		for tile in get_used_cells_by_id(resource.source_id, resource.atlas_coords):
			for width in range(resource.tile_size.x):
				for height in range(resource.tile_size.y):
					if tile + Vector2i(width, -height) == coords:
						return {"pos": tile, "offset": Vector2i(width, -height), "building": resource}
	return {}

func can_place_tile(tile_pos) -> bool:
	var can_place := true
	var occupied_tiles := get_occupied_tiles()
	var ground = get_tree().get_first_node_in_group("ground")
	
	for width in range(selected.tile_size.x):
		for height in range(selected.tile_size.y):
			if tile_pos + Vector2i(width, -height) in occupied_tiles or ground.get_cell_source_id(tile_pos + Vector2i(width, -height)) in [-1, 1]:
				can_place = false
	return can_place


func _process(_delta: float) -> void:
	var player = get_tree().get_first_node_in_group("player")
	var tile_pos = local_to_map(to_local(get_global_mouse_position()))
	var origin_tile_data = get_origin_tile_data(tile_pos)
	
	# set mode depending on item selected
	var selected_item = player.get_selected_item()
	
	if selected_item != null:
			if Resources.get_item_by_id(selected_item.item_id).placeable:
				selected = Resources.get_building_by_id(selected_item.item_id)
				mode = "build"
			elif Resources.get_item_by_id(selected_item.item_id).tool[0] != "":
				selected = null
				mode = "mine"
			else:
				selected = null
				mode = "none"
	else:
		selected = null
		mode = "none"
	
	# set proper preview texture
	if selected != null or mode == "mine":
		var hovered = selected
		if origin_tile_data != {} and mode == "mine":
			hovered = origin_tile_data["building"]
		
		var atlas
		if hovered != null:
			atlas = tile_set.get_source(hovered.source_id) as TileSetAtlasSource
			var texture := AtlasTexture.new()
			texture.atlas = atlas.texture
			texture.region = atlas.get_tile_texture_region(hovered.atlas_coords)
		
			$preview.texture = texture
			$preview.position = map_to_local(tile_pos) - Vector2(atlas.get_tile_data(hovered.atlas_coords, 0).texture_origin)
		
		# change preview modulate based on conditions
		if mode == "build":
			if can_place_tile(tile_pos) and distance_to_player(tile_pos) <= build_distance:
				$preview.modulate = Color(1, 1, 1, 0.5)
			else:
				$preview.modulate = Color(1, 0.1, 0.1, 0.5)
		elif mode == "mine":
			if origin_tile_data != {} and distance_to_player(tile_pos) <= mine_distance:
				$preview.modulate = Color(0.7, 0.7, 0.7, 1)
				$preview.position = map_to_local(tile_pos) - Vector2(atlas.get_tile_data(hovered.atlas_coords, 0).texture_origin) - (Vector2(origin_tile_data["offset"]) * Vector2(tile_set.tile_size))
			else:
				$preview.modulate = Color(0, 0, 0, 0)
	if mode == "none":
		$preview.modulate = Color(0, 0, 0, 0)
	
	# set selection box size and position
	if origin_tile_data != {}:
		if origin_tile_data["building"].can_interact and distance_to_player(tile_pos) <= interact_distance:
			$selection_box.visible = true
			$selection_box.size = Vector2(rendering_quadrant_size, rendering_quadrant_size) * Vector2(origin_tile_data["building"].tile_size)
			$selection_box.position = map_to_local(origin_tile_data["pos"]) - (Vector2(rendering_quadrant_size, rendering_quadrant_size) / 2) - Vector2(0, rendering_quadrant_size * (origin_tile_data["building"].tile_size.y - 1))
		else:
			$selection_box.visible = false
	else:
		$selection_box.visible = false


func _unhandled_input(event: InputEvent) -> void:
	var player = get_tree().get_first_node_in_group("player")
	var tile_pos := local_to_map(to_local(get_global_mouse_position()))
	var tile_data = get_origin_tile_data(tile_pos)
	var selected_item = player.get_selected_item()
	
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if selected_item != null and selected_item.get("item_id") != null:
			if mode == "build":
				if Resources.get_item_by_id(selected_item.item_id).placeable:
					if can_place_tile(tile_pos) and distance_to_player(tile_pos) <= build_distance:
						player.inventory.withdraw_from_slot(player.slot_selected)
						set_cell(tile_pos, selected.source_id, selected.atlas_coords)
						if selected.logic != null:
							selected.logic.duplicate(true).on_place(tile_pos, BlockProcess.block_data, self, player)
			elif mode == "mine":
				if tile_data != {}:
					var item_type = Resources.get_item_by_id(selected_item.item_id)
					if item_type.tool[0] == tile_data["building"].mined_with and item_type.tool[1] >= tile_data["building"].mining_level and distance_to_player(tile_pos) <= mine_distance:
						var damage = item_type.tool[1] + 1 - tile_data["building"].mining_level
						if cell_damage.has(tile_data["pos"]):
							cell_damage[tile_data["pos"]] += damage
						else:
							cell_damage[tile_data["pos"]] = damage
						
						if cell_damage[tile_data["pos"]] >= tile_data["building"].durability:
							set_cell(tile_data["pos"])
							cell_damage[tile_data["pos"]] = 0
							
							if tile_data["building"].drops_self:
								if Resources.get_item_by_id(tile_data["building"].building_id) != null:
									EntitySpawner.spawn(preload("res://entities/item.tscn"), to_global(map_to_local(tile_pos)) - Vector2(0, 1), {"item_stack": ItemStack.new(tile_data["building"].building_id, 1)})
							else:
								if tile_data["building"].custom_drops != null:
									for i in range(len(tile_data["building"].custom_drops)):
										EntitySpawner.spawn(preload("res://entities/item.tscn"), to_global(map_to_local(tile_pos)) - Vector2(0, 1 + (0.1 * i)), {"item_stack": tile_data["building"].custom_drops[i].clone()})
										
							if tile_data["building"].logic != null:
								tile_data["building"].logic.duplicate(true).on_break(tile_pos, BlockProcess.block_data, self, player)
	elif event is InputEventKey and event.pressed and event.is_action("interact") and distance_to_player(tile_pos) <= interact_distance and tile_data != {} and tile_data["building"].logic != null:
		tile_data["building"].logic.duplicate(true).interact(tile_pos, BlockProcess.block_data, self, player, selected_item)
