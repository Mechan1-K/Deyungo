extends Control

var item_id: String = ""

func _ready() -> void:
	find_child("buy").pressed.connect(buy_pressed)

func buy_pressed():
	print(item_id)
