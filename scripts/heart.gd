extends Area2D

@onready var game_manager: Node = %GameManager
@onready var heart: AudioStreamPlayer = $Heart
@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") && GlobalScript.lives < 5:
		heart.play()
		game_manager.add_life()
		sprite.visible = false
		collision_shape.disabled = true
		await heart.finished
		queue_free()
