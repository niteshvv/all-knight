extends Node2D

const SPEED = 60
var direction = 1
var kill_count = 0

@onready var raycast_right: RayCast2D = $RayCast2DRight
@onready var raycast_left: RayCast2D = $RayCast2DLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var lol_label: Label = $"../Label/lol_label"
@onready var sorry_label: Label = $"../Label/sorry_label"
@onready var killzone: Area2D = $Killzone
@onready var game_manager: Node = %GameManager
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var spawn_coin: Array = $"../SpawnCoin".get_children()

var is_dead = false
var can_die = true

func _ready() -> void:
	killzone.killed_by_slime.connect(_on_kill)
	disable_coins()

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
	lol_label.text = "Legendary!"
	sorry_label.visible = false
	spawn_coins()
	SpawningCoins.play()
	game_manager.killed_enemy()
	animated_sprite.play("dead")
	collision_shape.set_deferred("disabled", true)
	killzone.set_deferred("monitoring", false)
	killzone.set_deferred("monitorable", false)

func _can_die():
	return can_die

func _on_kill():
	kill_count += 1
	lol_label.text = "lol, you don't have a sword yet"
	sorry_label.visible = true
	if kill_count == 1:
		game_manager.add_life()
	elif kill_count > 1:
		sorry_label.text = "That one's not on me.\nBye bye life"

func disable_coins():
	for coin in spawn_coin:
		coin.visible = false
		coin.monitoring = false
		coin.get_node("CollisionShape2D").set_deferred("disabled", true)

func spawn_coins():
	for coin in spawn_coin:
		coin.visible = true
		coin.monitoring = true
		coin.get_node("CollisionShape2D").set_deferred("disabled", false)
