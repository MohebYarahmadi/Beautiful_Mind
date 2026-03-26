extends TextureButton


class_name MemoryTile

@onready var frame_rect: TextureRect = $FrameRect
@onready var item_rect: TextureRect = $ItemRect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reveal(false)
	

func setup(image: Texture2D, frame: Texture2D) -> void:
	frame_rect.texture = frame
	item_rect.texture = image


func reveal(r: bool) -> void:
	frame_rect.visible = r
	item_rect.visible = r


func matches_other_tile(other: MemoryTile) -> bool:
	return other != self and other.item_rect.texture == item_rect.texture


func kill_on_success() -> void:
	z_index = 1
	var tween: Tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "disabled", true, 0)
	tween.tween_property(self, "rotation_degrees", 720, 0.5)
	tween.tween_property(self, "scale", Vector2(1.5, 1.5), 0.5)
	tween.set_parallel(false)
	tween.tween_interval(0.6)
	tween.tween_property(self, "scale", Vector2.ZERO, 0)
	


func _on_pressed() -> void:
	if Scorer.selection_enabled == true:
		reveal(true)
		SignalHub.emit_on_tile_selected(self)
