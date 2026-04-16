extends Node

var score = 0
@onready var coins_hud: Control = $"../CanvasLayer/Control/HBoxContainer/CoinsHud/Label"

func add_point():
	score+=1
	coins_hud.text = str(score)
