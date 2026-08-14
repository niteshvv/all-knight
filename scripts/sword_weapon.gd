extends AnimatedSprite2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var collision_shape: CollisionShape2D = $Area2D/CollisionShape2D
@onready var tilemap_layer: TileMapLayer = $"../../../TileMapLayer_mid"
@onready var player: CharacterBody2D = $"../.."
@onready var slash_sound: AudioStreamPlayer2D = $"../SlashSound"
@onready var kill_sound: AudioStreamPlayer2D = $"../KillSound"
@onready var break_sound: AudioStreamPlayer2D = $"../BreakSound"

var have_sword = false #toggle here if sword needed to test

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	collision_shape.disabled = true
	player.sword_equipped.connect(_sword_on)
	if GlobalScript.current_level > 1:
		have_sword = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("sword") && have_sword:
		slash_sound.play()
		visible = true
		collision_shape.disabled = false
		animation_player.play("slash_right")
		await animation_player.animation_finished
		visible = false
		collision_shape.disabled = true

func _sword_on():
	have_sword = true

func _on_area_2d_body_entered(body: Node2D) -> void:
	var hit_position = global_position
	try_break_tile(hit_position)
	kill_enemy(body)
	
func kill_enemy(body):
	if body.is_in_group("Attackable") && body._can_die():
		kill_sound.play()
		body.killed()

func try_break_tile(hit_position: Vector2):
	var local_pos = tilemap_layer.to_local(hit_position)
	var coords = tilemap_layer.local_to_map(local_pos)
	
	var tile_data = tilemap_layer.get_cell_tile_data(coords)
	if tile_data and tile_data.get_custom_data("breakable"):
		break_sound.play()
		tilemap_layer.set_cell(coords, -1)
