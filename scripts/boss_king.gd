extends CharacterBody2D

var speed = 60
var direction = 1

@onready var raycast_right: RayCast2D = $RayCast2DRight
@onready var raycast_left: RayCast2D = $RayCast2DLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var killzone: Area2D = $Killzone
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var label: Label = $Label
@onready var interactable: Area2D = $Interactable
@onready var secret_label: Label = $"../Label/secret_label"

var is_dead = false
var can_die = true
var is_idle = true
var hit = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interactable.interacted.connect(_on_interacted)
	killzone.set_deferred("monitoring", false)
	killzone.set_deferred("monitorable", false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	if is_dead || is_idle:
		return
	animated_sprite.play("run")
	position.x += speed * direction * delta
	
	if raycast_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = false
	
	if raycast_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = true
		

func _on_interacted():
	label.visible = !label.visible

func killed():
	
	if hit >= 0 && hit <= 3:
		hit+=1
		speed = speed + 30
		label.visible = true
		label.text = "Hey! That is my sword!"
		is_idle = true
		animated_sprite.play("hit")
		await animated_sprite.animation_finished
		is_idle = false
		killzone.set_deferred("monitoring", true)
		killzone.set_deferred("monitorable", true)
	elif hit > 3:
		is_dead = true
		can_die = false
		label.visible = false
		secret_label.visible = true
		animated_sprite.play("dead")
		collision_shape.set_deferred("disabled", true)
		killzone.set_deferred("monitoring", false)
		killzone.set_deferred("monitorable", false)
		interactable.set_deferred("monitoring", false)
		interactable.set_deferred("monitorable", false)
	
func _can_die():
	return can_die
