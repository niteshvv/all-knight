extends Area2D

@onready var game_manager: Node = %GameManager


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		#play sound
		game_manager.add_life()
		queue_free()
