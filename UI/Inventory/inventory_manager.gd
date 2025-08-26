extends Control

@export var initial_inventory : Inventory
@export var inventory_container : GridContainer 
@export var info_container : InfoDisplay

func _ready() -> void:
	for item : Item in initial_inventory.items:
		var display_texture = TextureRect.new()
		display_texture.texture = item.texture
		display_texture.mouse_entered.connect(func(): info_container.display_item(item))
		inventory_container.add_child(display_texture)
