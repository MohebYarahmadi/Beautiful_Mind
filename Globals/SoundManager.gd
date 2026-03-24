extends Node


const SOUND_MAIN_MENU: String = "main"
const SOUND_IN_GAME: String = "ingame"
const SOUND_SUCCESS: String = "success"
const SOUND_GAME_OVER: String = "gameover"
const SOUND_SELECT_TILE: String = "tile"
const SOUND_SELECT_BUTTON: String = "button"
const SOUND_LEVEL: String = "level"


const SOUNDS: Dictionary[String, AudioStream] = {
	SOUND_MAIN_MENU: preload("uid://dmx785f7icyxn"),
	SOUND_IN_GAME: preload("uid://chaglbeypste"),
	SOUND_SUCCESS: preload("uid://dhqucltpbi4np"),
	SOUND_GAME_OVER: preload("uid://be16v5gv630lp"),
	SOUND_SELECT_TILE: preload("uid://cis18rvnmedar"),
	SOUND_SELECT_BUTTON: preload("uid://iemxvydxgjy2"),
	SOUND_LEVEL: preload("uid://cwxpd4q4nbo2l")
}


func play_sound(player: AudioStreamPlayer, key: String) -> void:
	if SOUNDS.has(key) == false:
		return
		
	player.stop()
	player.stream = SOUNDS[key]
	player.play()


func play_button_click(player: AudioStreamPlayer) -> void:
	play_sound(player, SOUND_SELECT_BUTTON)


func play_tile_click(player: AudioStreamPlayer) -> void:
	play_sound(player, SOUND_SELECT_TILE)
