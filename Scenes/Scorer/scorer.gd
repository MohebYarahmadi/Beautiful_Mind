extends Node

class_name Scorer

@onready var sound: AudioStreamPlayer = $Sound

static var selection_enabled: bool = true
var _selections: Array[MemoryTile]



func _enter_tree() -> void:
	SignalHub.on_tile_selected.connect(tile_selected)
	

func tile_selected(tile: MemoryTile) -> void:
	if tile in _selections:
		return
	
	_selections.append(tile)
	SoundManager.play_tile_click(sound)
