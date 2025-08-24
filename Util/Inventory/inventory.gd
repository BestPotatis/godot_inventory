class_name Inventory

var capacity : float
var items : Array[Item] = []

func _init(_capacity : float) -> void:
	capacity = _capacity

func add_item(item : Item) -> void:
	items.append(item)

func remove_item(item_index : int) -> void:
	items.remove_at(item_index)
