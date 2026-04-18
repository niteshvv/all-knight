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
@onready var tilemap: TileMapLayer = $"../TileMapLayer_mid"
@onready var timer: Timer = $Timer
@onready var game_manager: Node = %GameManager
@onready var anti_climate: Label = $"../Label/anti_climate"

var is_dead = false
var can_die = true
var is_idle = true
var hit = 0

var conditional_tiles = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interactable.interacted.connect(_on_interacted)
	killzone.set_deferred("monitoring", false)
	killzone.set_deferred("monitorable", false)
	
	for cell in tilemap.get_used_cells():
		var tile_data = tilemap.get_cell_tile_data(cell)
		if tile_data == null:
			continue

		var condition = tile_data.get_custom_data("visible_when")

		if condition == "alive":
			conditional_tiles[cell] = {
				"source_id": tilemap.get_cell_source_id(cell),
				"atlas_coords": tilemap.get_cell_atlas_coords(cell)
			}
	
	update_alive_tiles(false)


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
	Strange.play()

func killed():
	
	if hit >= 0 && hit <= 2:
		hit+=1
		Music.stop()
		BossFightMusic.play()
		speed = speed + 30
		label.visible = true
		label.text = "Hey! That is my sword!"
		update_alive_tiles(true)
		is_idle = true
		animated_sprite.play("hit")
		if (hit == 1):
			Engine.time_scale = 0.5
			timer.start()
		await animated_sprite.animation_finished
		is_idle = false
		killzone.set_deferred("monitoring", true)
		killzone.set_deferred("monitorable", true)
	elif hit > 2:
		is_dead = true
		can_die = false
		label.visible = false
		secret_label.visible = true
		anti_climate.text = "That was intense!"
		update_alive_tiles(false)
		game_manager.killed_boss()
		animated_sprite.play("dead")
		collision_shape.set_deferred("disabled", true)
		killzone.set_deferred("monitoring", false)
		killzone.set_deferred("monitorable", false)
		interactable.set_deferred("monitoring", false)
		interactable.set_deferred("monitorable", false)
		BossFightMusic.stop()
		VictoryMusic.play()
		await VictoryMusic.finished
		Music.play()
	

func _on_timer_timeout() -> void:
	Engine.time_scale = 1

func _can_die():
	return can_die

func update_alive_tiles(is_alive: bool):
	for cell in conditional_tiles.keys():
		if is_alive:
			_restore_tile(cell)
		else:
			_hide_tile(cell)

func _hide_tile(cell):
	tilemap.set_cell(cell, -1)

func _restore_tile(cell):
	var data = conditional_tiles[cell]
	tilemap.set_cell(cell, data.source_id, data.atlas_coords)
