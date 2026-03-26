extends Node

class_name Scorer

@onready var sound: AudioStreamPlayer = $Sound
@onready var reveal_timer: Timer = $RevealTimer

static var selection_enabled: bool = true
var _selections: Array[MemoryTile]



func _enter_tree() -> void:
	SignalHub.on_tile_selected.connect(tile_selected)
	

func tile_selected(tile: MemoryTile) -> void:
	if tile in _selections:
		return
	
	_selections.append(tile)
	SoundManager.play_tile_click(sound)
	process_pair()


func check_for_pair() -> void:
	if _selections[0].matches_other_tile(_selections[1]) == true:
		_selections[0].kill_on_success()
		_selections[1].kill_on_success()
		SoundManager.play_sound(sound, SoundManager.SOUND_SUCCESS)

func process_pair() -> void:
	if _selections.size() != 2:
		return
	selection_enabled = false
	reveal_timer.start()
	check_for_pair()
		


func _on_reveal_timer_timeout() -> void:
	for s in _selections:
		s.reveal(false)
	_selections.clear()
	selection_enabled = true
