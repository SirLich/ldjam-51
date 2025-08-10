extends Control

@export var title = "MISSING TITLE"
@export var subtitle = "MISSING SUBTITLE"
@export var texture : CompressedTexture2D

func _ready():
	$VBoxContainer/ColorRect/Title.text = title
	$VBoxContainer/ColorRect2/VBoxContainer/Subtitle.text = subtitle
	$VBoxContainer/ColorRect2/VBoxContainer/TextureRect.texture = texture
	
func set_selected(is_selected: bool):
	var sel : ColorRect = $Selected
	if is_selected:
		sel.hide()
	else:
		sel.show()
