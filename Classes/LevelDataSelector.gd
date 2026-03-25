extends Object


class_name LevelDataSelector


const LEVELS_DATA: LevelDataResource = preload("uid://mhos6dxfbtg1")
var _selected_images: Array[Texture2D]
var _level_setting: LevelSettingResource


func _init(level_setting: LevelSettingResource, selected_images: Array[Texture2D]) -> void:
	_level_setting = level_setting
	_selected_images = selected_images


#region ============== Utils
func get_selected_images() -> Array[Texture2D]:
	return _selected_images

func get_target_pairs() -> int:
	return _level_setting.get_target_pairs()

func get_num_cols() -> int:
	return _level_setting.get_cols()
#endregion

#region ============== Statics
static func get_level_setting(level: int) -> LevelSettingResource:
	return LEVELS_DATA.get_level_data(level)


static func get_level_selection(level_num: int) -> LevelDataSelector:
	# 1st: get our level setting resource which has the col and rows and the levelNumber
	var l_setting: LevelSettingResource = get_level_setting(level_num)
	
	# 2nd: check for null
	if l_setting == null:
		return
	
	# 3rd: not null, we shuffle the images (the all images)
	ImageManager.shuffle_images()
	
	# 4th: create an array for selecting images
	var selected_images: Array[Texture2D]
	
	# 5th: going for i in range level setting get target pairs (row*col)/2
	for i in range(l_setting.get_target_pairs()):
		# 6th: for each iteration append an image two images for same index, we need two for each
		selected_images.append(ImageManager.get_image(i))
		selected_images.append(ImageManager.get_image(i))
	
	# 7th: shuffle the selected image array
	selected_images.shuffle()
	
	# 8th: return an instance of this level data selector
	return LevelDataSelector.new(
		l_setting,
		selected_images
	)
#endregion
