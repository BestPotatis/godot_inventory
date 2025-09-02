extends Control

class_name InfoDisplay
@export var itemTitle : RichTextLabel
@export var itemTexture : TextureRect
var infoContainers : Array[Node]

func _ready() -> void:
	infoContainers = find_children("", "HBoxContainer")
	visible = false

func display_item(item : Item):
	visible = true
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

	# Hides the unused info containers
	while i < infoContainers.size():
		var container = infoContainers[i]
		container.visible = false
		i += 1

