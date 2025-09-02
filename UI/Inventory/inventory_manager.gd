extends Control

@export var initial_inventory : Inventory
@export var inventory_container : VBoxContainer 
@export var info_container : InfoDisplay
@export var inventory_scene : PackedScene
@export var item_drop_down_menu : Control

var inventories: Array[Inventory] 
var hovered_item_id: int
var hovered_inventory: Inventory

func _ready() -> void:
	add_inventory(initial_inventory)
	render_inventories()

func add_inventory(inventory : Inventory) -> void:
	inventories.append(inventory)

func render_inventories() -> void:
	for inventory in inventories:
		var inventoryInstance = inventory_scene.instantiate()
		inventory_container.add_child(inventoryInstance)
		var slots = inventoryInstance.get_node("InventorySlots")
		for i in range (inventory.items.size()):
			var item = inventory.items[i]
			var display_texture = TextureRect.new()
			display_texture.custom_minimum_size = Vector2(32, 32)
			display_texture.texture = item.texture
			display_texture.mouse_entered.connect(func(): hover_item(i, inventory, item))
			slots.add_child(display_texture)


func hover_item(item_id: int, inventory: Inventory, item: Item) -> void:
	hovered_item_id = item_id
	hovered_inventory = inventory
	info_container.display_item(item)

func remove_item(inventory: Inventory, item_id: int) -> void:
	inventory.items.remove_at(item_id)

func remove_hovered_item() -> void:
	remove_item(hovered_inventory, hovered_item_id)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_RIGHT:
		var mouse_event : InputEventMouseButton = event
		item_drop_down_menu.position = mouse_event.position
		item_drop_down_menu.visible = true
