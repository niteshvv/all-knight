extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body._is_in_water()
		WaterLoop.play()

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		WaterLoop.stop()
		body._is_not_in_water()
