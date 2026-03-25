extends TextureButton


class_name MemoryTile

@onready var frame_rect: TextureRect = $FrameRect
@onready var item_rect: TextureRect = $ItemRect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	

func setup(image: Texture2D, frame: Texture2D) -> void:
	frame_rect.texture = frame
	item_rect.texture = image


func _on_pressed() -> void:
	pass # Replace with function body.
