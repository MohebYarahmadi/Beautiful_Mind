extends Control

@onready var music: AudioStreamPlayer = $Music
@onready var main: Control = $Main
@onready var game: Control = $Game

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	exit_game()


func _enter_tree() -> void:
	SignalHub.on_level_selected.connect(go_to_level)
	SignalHub.on_game_exit_pressed.connect(exit_game)

func show_game(s: bool) -> void:
	game.visible = s
	main.visible = !s
	

func go_to_level(level_number: int) -> void:
	SoundManager.play_sound(music, SoundManager.SOUND_IN_GAME)
	show_game(true)


func exit_game() -> void:
	SoundManager.play_sound(music, SoundManager.SOUND_MAIN_MENU)
	show_game(false)
