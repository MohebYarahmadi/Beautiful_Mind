extends TextureButton

@export var level_number: int = 1

@onready var label: Label = $Label
@onready var sound: AudioStreamPlayer = $Sound


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var levelSetting: LevelSettingResource = LevelDataSelector.get_level_setting(level_number)
	if levelSetting == null:
		queue_free()
	else:
		label.text = "%dx%d" % [levelSetting.get_cols(), levelSetting.get_rows()]


func _on_pressed() -> void:
	sound.play()
