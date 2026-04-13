extends Area2D
@onready var sorry_label: Label = $"../Label/sorry_label"
@onready var timer: Timer = $Timer
var player_body = null

signal killed_by_slime
signal killed_by_lava

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") && body._can_die():
		body._dead()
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
	if GlobalScript.checkpoint_pos != Vector2(-999,-999) && player != null:
		player.position = GlobalScript.checkpoint_pos
		player._is_alive()
