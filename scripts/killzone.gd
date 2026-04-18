extends Area2D
@onready var sorry_label: Label = $"../Label/sorry_label"
@onready var timer: Timer = $Timer

@onready var game_manager: Node = %GameManager
@onready var game_manager1: Node = $"../../GameManager"
@onready var game_manager2: Node = $"../../../GameManager"

var player_body = null

signal killed_by_slime
signal killed_by_lava

func _ready() -> void:
	if(game_manager == null && game_manager1 != null):
		game_manager = game_manager1
	elif(game_manager1 == null && game_manager2 != null):
		game_manager = game_manager2

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") && body._can_die():
		body._dead()
		game_manager.player_killed()
		player_body = body
		if get_parent().name == "Slime":
			emit_signal("killed_by_slime")
		if get_parent().name == "Lava":
			emit_signal("killed_by_lava")
		elif sorry_label != null:
			sorry_label.visible = false;
		Engine.time_scale = 0.3
		timer.start()

func _on_timer_timeout() -> void:
	killPlayer(player_body)
	Engine.time_scale = 1
	
func killPlayer(player: Node2D):
	if GlobalScript.checkpoint_pos != Vector2(-999,-999) && GlobalScript.lives > 0:
		player.position = GlobalScript.checkpoint_pos
		player._is_alive()
	elif GlobalScript.lives <= 0:
		game_manager.player_dead()
