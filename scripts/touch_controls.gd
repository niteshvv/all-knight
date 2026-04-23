extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Input.get_connected_joypads().size() == 0 && DisplayServer.is_touchscreen_available():
		visible = true
