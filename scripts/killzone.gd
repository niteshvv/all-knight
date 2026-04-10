extends Area2D

@onready var timer: Timer = $Timer
var player = null

func _on_body_entered(body: Node2D) -> void:
	Engine.time_scale = 0.5
	player = body
	timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	if player.is_in_group("Player"):
		killPlayer(player)
	
func killPlayer(player: Node2D):
	if GlobalScript.checkpoint_pos != Vector2(-999,-999):
		player.position = GlobalScript.checkpoint_pos
