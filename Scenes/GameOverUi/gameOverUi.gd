extends Control

@onready var message_label: Label = $NinePatchRect/VB/MessageLabel
@onready var moves_label: Label = $NinePatchRect/VB/MovesLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalHub.on_game_over.connect(game_over)
	SignalHub.on_game_exit_pressed.connect(exit_pressed)


func game_over(moves_made: int) -> void:
	moves_label.text = "You took %d moves" % moves_made
	show()


func exit_pressed() -> void:
	hide()
