extends Control

class_name InfoDisplay
@export var itemTitle : RichTextLabel
@export var itemTexture : TextureRect
var infoContainers : Array[Node]

func _ready() -> void:
	infoContainers = find_children("", "HBoxContainer")
	hide_info_containers()

func display_item(item : Item):
	itemTitle.text = item.name
	itemTexture.texture = item.texture
	var info = item.get_info()
	var i = 0
	for key in info:
		var container = infoContainers[i]
		container.visible = true
		var labels = container.get_children()
		labels[0].text = key
		labels[1].text = info[key]
		i += 1
	hide_info_containers(i)

# Hides all info containers after i
func hide_info_containers(i : int = 0):
	while i < infoContainers.size():
		var container = infoContainers[i]
		container.visible = false
		i += 1
