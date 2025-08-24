extends Control

class_name InfoDisplay
@export var titleLabel : RichTextLabel
var infoContainers : Array[Node]

func _ready() -> void:
	infoContainers = find_children("", "HBoxContainer")
	hide_info_containers()

func display_item(item : Item):
	titleLabel.text = item.name
	var info = item.get_info()
	hide_info_containers()
	var i = 0
	for key in info:
		var container = infoContainers[i]
		container.visible = true
		var labels = container.get_children()
		labels[0].text = key
		labels[1].text = info[key]
		i += 1

func hide_info_containers():
	for container in infoContainers:
		container.visible = false
