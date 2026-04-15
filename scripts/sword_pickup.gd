extends Area2D

@onready var pickup: AudioStreamPlayer2D = $Pickup
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

var player_body = null

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_body = body

func _on_body_exited(body: Node2D) -> void:
	player_body = null
	
func _process(_delta):
	if player_body!=null && Input.is_action_just_pressed("interact"):
		player_body.equip_sword()
		pickup.play()
		animated_sprite.visible = false
		collision_shape.disabled = true
		await pickup.finished
		queue_free()
