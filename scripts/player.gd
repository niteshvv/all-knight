extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var sword_weapon: Node2D = $SwordWeapon
@onready var sword_pos_right: Marker2D = $SwordPosRight
@onready var sword_pos_left: Marker2D = $SwordPosLeft
@onready var sword_collision: CollisionShape2D = $SwordWeapon/AnimatedSprite2D/Area2D/CollisionShape2D
@onready var dead_sound: AudioStreamPlayer2D = $DeadSound


var is_dead = false
var can_die = true

signal sword_equipped

func _physics_process(delta: float) -> void:
	if is_dead:
		return
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	
	#player flip
	if direction > 0:
		animated_sprite.flip_h = true
		sword_weapon.position = sword_pos_right.position
		sword_weapon.scale.x = 1
	elif direction < 0:
		animated_sprite.flip_h = false
		sword_weapon.position = sword_pos_left.position
		sword_weapon.scale.x = -1
	
	#player animations
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		if velocity.y > 0 :
			animated_sprite.play("fall")
		else:
			animated_sprite.play("jump")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func equip_sword():
	emit_signal("sword_equipped")
	

func _dead():
	is_dead = true
	can_die = false
	animated_sprite.play("dead")
	dead_sound.play()

func _is_alive():
	is_dead = false
	can_die = true
	
func _can_die():
	return can_die
