extends TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_random_image()


func set_random_image() -> void:
	texture = ImageManager.get_random_item_image()
