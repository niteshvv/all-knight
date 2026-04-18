extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		FinishMusic.play()
		await FinishMusic.finished
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
