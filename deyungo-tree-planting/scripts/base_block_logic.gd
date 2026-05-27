extends Resource
class_name BaseBlock

func on_place(pos: Vector2i, block_data: Dictionary, foreground: TileMapLayer, player: CharacterBody2D):
	pass

func on_break(pos: Vector2i, block_data: Dictionary, foreground: TileMapLayer, player: CharacterBody2D):
	pass

func tick(pos: Vector2i, block_data: Dictionary, foreground: TileMapLayer):
	pass

func interact(pos: Vector2i, block_data: Dictionary, foreground: TileMapLayer, player: CharacterBody2D, selected_item: ItemStack):
	pass
