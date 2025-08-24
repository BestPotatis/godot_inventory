extends Control

var inventory : Inventory = Inventory.new(10)
var sword : Item = preload("res://Resources/Items/sword.tres")
var mushroom : Item = preload("res://Resources/Items/mushroom.tres")
@export var inventory_container : GridContainer 
@export var info_container : InfoDisplay

func _ready() -> void:
	inventory.add_item(sword)
	inventory.add_item(mushroom)
	inventory.add_item(sword)
	inventory.add_item(mushroom)
	inventory.add_item(sword)
	for item : Item in inventory.items:
		var display_texture = TextureRect.new()
		display_texture.texture = item.texture
		display_texture.mouse_entered.connect(func(): info_container.display_item(item))
		inventory_container.add_child(display_texture)
