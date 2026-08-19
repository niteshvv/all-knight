extends Area2D



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body._can_jump_in_water()


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body._cant_jump_in_water()
