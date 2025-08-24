extends Resource

class_name Item

@export var name : String
@export var texture : Texture2D
@export var weight : float

func get_info() -> Dictionary:
	return {};
