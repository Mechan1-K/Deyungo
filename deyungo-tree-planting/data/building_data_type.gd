class_name BuildingData
extends Resource

@export var building_id: String = "Unnamed Building"
@export var tile_size: Vector2i = Vector2i(1, 1)

@export var source_id: int = 0
@export var atlas_coords: Vector2i = Vector2i(0, 0)

@export var durability: int = 10
@export var mined_with: String = "pickaxe" # pickaxe, axe, sword (item tags)
@export var mining_level: int = 1

@export var drops_self: bool = true
@export var custom_drops: Array[ItemStack]

@export var can_interact: bool = false
@export var logic: BaseBlock
