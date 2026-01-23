extends Node

func get_resources_from_folder(path: String) -> Array[Resource]:
	var resources: Array[Resource] = []

	var dir = DirAccess.open(path)
	if dir == null:
		push_error("Cannot open folder: " + path)
		return resources

	dir.list_dir_begin()
	var file_name = dir.get_next()
	while file_name != "":
		if not dir.current_is_dir():
			if file_name.ends_with(".tres") or file_name.ends_with(".res"):
				var res = load(path + "/" + file_name)
				if res:
					resources.append(res)
		file_name = dir.get_next()
	dir.list_dir_end()

	return resources

var buildings := []
var items := []

func _ready() -> void:
	buildings = get_resources_from_folder("res://buildings/")
	items = get_resources_from_folder("res://items/")

func get_item_by_id(item_id: String) -> ItemType:
	for item in items:
		if item.id == item_id:
			return item
	return null

func get_items() -> Array[Resource]:
	return items

func get_building_by_id(building_id: String) -> BuildingData:
	for building in buildings:
		if building.building_id == building_id:
			return building
	return null

func get_buildings() -> Array[Resource]:
	return buildings
