extends MarginContainer

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		get_parent().interact_with_slot(int(self.name))
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
		get_parent().alt_interact_with_slot(int(self.name))

@onready var stylebox: StyleBox = $Panel.get_theme_stylebox("panel").duplicate()
var hotbar := false

func _ready():
	if find_parent("Hotbar") != null:
		hotbar = true
		$Panel.add_theme_stylebox_override("panel", stylebox)

func _process(_delta: float) -> void:
	if hotbar:
		if str(find_parent("inventory").get_slot_selected()) == name:
			stylebox.border_width_left = 1
			stylebox.border_width_right = 1
			stylebox.border_width_bottom = 1
			stylebox.border_width_top = 1
		else:
			stylebox.border_width_left = 0
			stylebox.border_width_right = 0
			stylebox.border_width_bottom = 0
			stylebox.border_width_top = 0
