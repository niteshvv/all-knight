extends Area2D

var is_interactable = false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact") && is_interactable:
		print("Interacting")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		is_interactable = true
		
func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		is_interactable = false
