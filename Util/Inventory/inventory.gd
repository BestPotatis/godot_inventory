extends Resource 

class_name Inventory

@export var capacity : float
@export var items : Array[Item] = []
@export var name : String

func add_item(item : Item) -> void:
	items.append(item)

func remove_item(item_index : int) -> void:
	items.remove_at(item_index)
