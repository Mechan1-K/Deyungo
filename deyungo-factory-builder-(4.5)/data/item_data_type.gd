extends Resource
class_name ItemType

@export var texture: Texture2D
@export var id: String = ""
@export var max_count: int = 128
@export var placeable: bool = false
@export var base_data: Dictionary = {}
@export var tool: Array = ["", 0] # ["tool_type", mining_level]
@export var logic: Script
