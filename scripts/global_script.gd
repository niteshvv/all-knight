extends Node

var checkpoint_pos: Vector2 = Vector2(-999, -999)
var lives = 5
var level = 1
var current_level = 0

func reset():
	checkpoint_pos = Vector2(-999, -999)
	lives = 5
