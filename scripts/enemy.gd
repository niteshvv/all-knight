extends Node2D

const SPEED = 60
var direction = 1

@onready var raycast_right: RayCast2D = $RayCast2DRight
@onready var raycast_left: RayCast2D = $RayCast2DLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var killzone: Area2D = $Killzone
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var game_manager: Node = %GameManager

var is_dead = false
var can_die = true

func _ready():
	for enemy in get_tree().get_nodes_in_group("Attackable"):
		if enemy != self:
			raycast_right.add_exception(enemy)
			raycast_left.add_exception(enemy)
	if animated_sprite.flip_h == true:
		direction = -1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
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
	game_manager.killed_enemy()
	animated_sprite.play("dead")
	collision_shape.set_deferred("disabled", true)
	killzone.set_deferred("monitoring", false)
	killzone.set_deferred("monitorable", false)
	
func _can_die():
	return can_die
	
