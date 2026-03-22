extends Object


class_name LevelDataSelector

const LEVELS_DATA: LevelDataResource = preload("uid://mhos6dxfbtg1")


static func get_level_setting(level: int) -> LevelSettingResource:
	return LEVELS_DATA.get_level_data(level)
