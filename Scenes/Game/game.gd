extends Control


const MEMORY_TILE = preload("uid://jsvw71d0m5dl")
@onready var tile_grid: GridContainer = $HBMain/TileGrid
@onready var sound: AudioStreamPlayer = $Sound
@onready var scorer: Scorer = $Scorer
@onready var moves_value: Label = $HBMain/MC/VBoxContainer/HB_1/MovesValue
@onready var pairs_value: Label = $HBMain/MC/VBoxContainer/HB_2/PairsValue

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	

func _enter_tree() -> void:
	SignalHub.on_level_selected.connect(go_to_level)


func _process(_delta: float) -> void:
	# Updating ui using _process is not a good practice, use signals instead
	# it's just an example to learn how to do something like this
	moves_value.text = scorer.get_moves_made_str()
	pairs_value.text = scorer.get_pairs_made_str()


func _on_exit_btn_pressed() -> void:
	for tile in tile_grid.get_children():
		tile.queue_free()
	SoundManager.play_button_click(sound)
	SignalHub.emit_on_game_exit_pressed()


func add_memory_tile(image: Texture2D, frame: Texture2D) -> void:
	var mt: MemoryTile = MEMORY_TILE.instantiate()
	tile_grid.add_child(mt)
	mt.setup(image, frame)


func go_to_level(level_number: int) -> void:
	var lds: LevelDataSelector = LevelDataSelector.get_level_selection(level_number)
	var fi: Texture2D = ImageManager.get_random_frame_image()
	tile_grid.columns = lds.get_num_cols()
	for im in lds.get_selected_images():
		add_memory_tile(im, fi)
	scorer.clear_new_game(lds.get_target_pairs())
		
	
	
	
