extends Area2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var pickup_sound: AudioStreamPlayer2D = $PickUpSound
@onready var game_manager: Node = %GameManager

var collected = false

func _on_body_entered(body: Node2D) -> void:
	
	if collected:
		return
	
	collected = true
	
	pickup_sound.play()
	game_manager.add_point()
	animated_sprite.visible = false
	collision_shape.disabled = true
	await pickup_sound.finished
	queue_free()
