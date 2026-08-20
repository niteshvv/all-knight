extends Node2D
@onready var level2_button: Button = $CanvasLayer/Level2_Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	LevelSelectMusic.play()
	if GlobalScript.level > 1:
		level2_button.visible = true
		if GlobalScript.level > 2:
			pass #display level3 button
			if GlobalScript.level > 3:
				pass #display level4 button


func _on_level_1_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")
	GlobalScript.current_level = 1
	LevelSelectMusic.stop()
	Music.play()


func _on_level_2_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level2.tscn")
	GlobalScript.current_level = 2
	LevelSelectMusic.stop()
	Music2.play()
