extends Control


const MEMORY_TILE = preload("uid://jsvw71d0m5dl")
@onready var tile_grid: GridContainer = $HBMain/TileGrid
@onready var sound: AudioStreamPlayer = $Sound
@onready var scorer: Scorer = $Scorer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	

func _enter_tree() -> void:
	SignalHub.on_level_selected.connect(go_to_level)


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
		
	
	
	
