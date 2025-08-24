extends Item

class_name Weapon 

@export var damage : float
@export var durability : float

func get_info() -> Dictionary:
	var info = super.get_info()
	info.set("damage", str(damage))
	info.set("durability", str(durability))
	return info

