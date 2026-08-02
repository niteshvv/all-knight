extends Node

var save_path = "user://savegame_test1.json"
var level = 1
var data = {
	}

func save_game():
	data["level"] = GlobalScript.level
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(data)
	file.close()
	
func load_game():
	if not FileAccess.file_exists(save_path):
		return
	
	var file = FileAccess.open(save_path, FileAccess.READ)
	var data = file.get_var()
	file.close()
	GlobalScript.level = data["level"]
