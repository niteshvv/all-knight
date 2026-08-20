extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		GlobalScript.level = 2
		GlobalScript.current_level = 2
		SaveManager.save_game()
		Music.stop()
		FinishMusic.play()
		await FinishMusic.finished
		#goto level2
		get_tree().change_scene_to_file("res://scenes/level2.tscn")
		Music2.play()
