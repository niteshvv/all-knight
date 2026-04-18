extends Node

var checkpoint_pos: Vector2 = Vector2(-999, -999)
var lives = 5

func reset():
	checkpoint_pos = Vector2(-999, -999)
	lives = 5
