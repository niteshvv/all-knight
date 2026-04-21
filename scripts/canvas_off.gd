extends Area2D
@onready var canvas_layer: CanvasLayer = $"../CanvasLayer"

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		canvas_layer.visible = false
		

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		canvas_layer.visible = true
