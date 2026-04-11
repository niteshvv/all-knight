extends Node2D

const SPEED = 60
var direction = 1

@onready var raycast_right: RayCast2D = $RayCast2DRight
@onready var raycast_left: RayCast2D = $RayCast2DLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var killzone: Area2D = $Killzone

var is_dead = false
var can_die = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if is_dead:
		return
	
	position.x += SPEED * direction * delta
	
	if raycast_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	
	if raycast_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
		
func killed():
	is_dead = true
	can_die = false
	animated_sprite.play("dead")
	
func _can_die():
	return can_die
	
