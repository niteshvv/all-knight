extends Node2D

const SPEED = 60
var direction = 1

@onready var raycast_right: RayCast2D = $RayCast2DRight
@onready var raycast_left: RayCast2D = $RayCast2DLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var killzone: Area2D = $Killzone


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += SPEED * direction * delta
	
	if raycast_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	
	if raycast_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
