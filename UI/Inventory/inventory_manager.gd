extends Control

@export var initial_inventory : Inventory
@export var inventory_container : VBoxContainer 
@export var info_container : InfoDisplay
@export var inventory_scene : PackedScene

func _ready() -> void:
	add_inventory(initial_inventory)

func add_inventory(inventory : Inventory) -> void:
	var inventoryInstance = inventory_scene.instantiate()
	inventory_container.add_child(inventoryInstance)
	for item : Item in inventory.items:
		var display_texture = TextureRect.new()
		display_texture.custom_minimum_size = Vector2(32, 32)
		display_texture.texture = item.texture
		display_texture.mouse_entered.connect(func(): info_container.display_item(item))
		var slots = inventoryInstance.get_node("InventorySlots")
		slots.add_child(display_texture)
