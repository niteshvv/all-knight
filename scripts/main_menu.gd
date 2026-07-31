extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Music.stop()
	StartMusic.play()
	GlobalScript.reset()
	SaveManager.load_game()

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/LevelSelect.tscn")
	StartMusic.stop()

func _on_exit_button_pressed() -> void:
	get_tree().quit()
