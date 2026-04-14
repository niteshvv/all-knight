extends Area2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

var collected = false

func _on_body_entered(body: Node2D) -> void:
	
	if collected:
		return
	
	collected = true
	
	animated_sprite.visible = false
	collision_shape.disabled = true
