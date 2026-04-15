extends Area2D

@onready var interact_sound: AudioStreamPlayer2D = $InteractSound

var is_interactable = false
signal interacted

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact") and is_interactable:
		emit_signal("interacted")
		interact_sound.play()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		is_interactable = true
		
func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		is_interactable = false
