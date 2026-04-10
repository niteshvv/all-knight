extends AnimatedSprite2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("sword"):
		visible = true
		animation_player.play("slash_right")
		await animation_player.animation_finished
		visible = false
