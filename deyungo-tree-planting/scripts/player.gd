extends CharacterBody2D

const ITEM_ENTITY_PATH := "res://entities/item.tscn"

@export var movement_speed: float = 100
var character_direction: Vector2

@export var inventory: Inventory = Inventory.new(36, "Player Inventory")
var slot_selected: int = 0

@export var build_layer_name: String = "foreground"
@export var drop_strength: int = 5

func get_selected_item() -> ItemStack:
	return inventory.items[slot_selected]

func get_tile_world_rect(tilemap: TileMapLayer, cell: Vector2i) -> Rect2:
	var world_pos = tilemap.to_global(tilemap.map_to_local(cell))
	var source_id := tilemap.get_cell_source_id(cell)
	var atlas_coords := tilemap.get_cell_atlas_coords(cell)
	var source := tilemap.tile_set.get_source(source_id)
	
	if source is TileSetAtlasSource:
		var texture_region = source.get_tile_texture_region(atlas_coords, 0)
		return Rect2(Vector2i(world_pos) + texture_region.position, texture_region.size)
		
	return Rect2(world_pos, tilemap.tile_set.tile_size)

func get_tiles_covering_position(tilemap: TileMapLayer, world_pos: Vector2, radius := 1) -> Array[Vector2i]:
	var result: Array[Vector2i] = []

	var local_pos = tilemap.to_local(world_pos)
	var center = tilemap.local_to_map(local_pos)

	for x in range(center.x - radius, center.x + radius + 1):
		for y in range(center.y - radius, center.y + radius + 1):
			var cell = Vector2i(x, y)
			if tilemap.get_cell_source_id(cell) == -1:
				continue

			var rect = get_tile_world_rect(tilemap, cell)
			if rect.has_point(world_pos):
				result.append(cell)

	return result

func _ready() -> void:
	inventory.deposit_item(ItemStack.new("pickaxe", 1))
	inventory.deposit_to_slot(ItemStack.new("test_building", 10), 1)
	inventory.deposit_item(ItemStack.new("sapling", 1000))
	inventory.deposit_item(ItemStack.new("axe", 1))

func _physics_process(_delta: float) -> void:
	character_direction.x = Input.get_axis("move_left", "move_right")
	character_direction.y = Input.get_axis("move_up", "move_down")
	character_direction = character_direction.normalized()
	
	if character_direction.x > 0:
		%sprite.flip_h = false
	elif character_direction.x < 0:
		%sprite.flip_h = true
	
	if character_direction:
		velocity = character_direction * movement_speed
		if %sprite.animation != "walking":
			%sprite.animation = "walking"
	else:
		velocity = velocity.move_toward(Vector2.ZERO, movement_speed)
		if %sprite.animation != "idle":
			%sprite.animation = "idle"
	move_and_slide()

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		for i in range(9):
			if event.is_action("hotbar_" + str(i + 1)):
				slot_selected = i
				break
		if event.is_action("drop"):
			if get_selected_item() != null:
				var entity = EntitySpawner.spawn(preload(ITEM_ENTITY_PATH), position, {"item_stack": inventory.withdraw_from_slot(slot_selected, -1)})
				while not entity.is_node_ready():
					pass
				if %sprite.flip_h:
					entity.velocity = velocity + Vector2(-drop_strength, 0)
				else:
					entity.velocity = velocity + Vector2(drop_strength, 0)
				
	elif event is InputEventMouseButton and event.pressed:
		if event.is_action("hotbar_up"):
			slot_selected += 1
			if slot_selected > 8:
				slot_selected = 0
		elif event.is_action("hotbar_down"):
			slot_selected -= 1
			if slot_selected < 0:
				slot_selected = 8
