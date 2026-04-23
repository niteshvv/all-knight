extends Button
@onready var left: TouchScreenButton = $"../Left"
@onready var right: TouchScreenButton = $"../Right"
@onready var space: TouchScreenButton = $"../Space"
@onready var e: TouchScreenButton = $"../E"
@onready var f: TouchScreenButton = $"../F"
@onready var esc: TouchScreenButton = $"../Esc"


func _on_pressed() -> void:
	left.visible = !left.visible
	right.visible = !right.visible
	space.visible = !space.visible
	e.visible = !e.visible
	f.visible = !f.visible
	esc.visible = !esc.visible
