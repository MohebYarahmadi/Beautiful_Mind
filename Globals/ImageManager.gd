extends Node

# Description:
	#- Load files from the new resource
	#- get a random image
	#- get a specific image
	#- shuffle images
	#- get a random frame image

const FRAME_IMAGES: Array[Texture2D] = [
	preload("uid://dam86qkbbrwtc"),
	preload("uid://ktgqku21u1v0"),
	preload("uid://0xq27xuosjcl"),
	preload("uid://s14bk6tcek72")
]

var _image_list: Array[Texture2D]

func _enter_tree() -> void:
	var ifl: ImageFilesListResource = load("res://Resources/image_files_list.tres")
	for file in ifl.file_names:
		_image_list.append(load(file))
	
	# Code to test - delete after
	#var tx = get_image(0)
	#print(tx.resource_path)
	#shuffle_images()
	#tx = get_image(0)
	#print(tx.resource_path)
	#pass


func get_random_item_image() -> Texture2D:
	return _image_list.pick_random()


func get_random_frame_image() -> Texture2D:
	return FRAME_IMAGES.pick_random()


func get_image(index: int) -> Texture2D:
	return _image_list[index]


func shuffle_images() -> void:
	_image_list.shuffle()
