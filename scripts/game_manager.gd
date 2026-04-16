extends Node

var coins_count = 0
@onready var coins_hud: Control = $"../CanvasLayer/Control/HBoxContainer/CoinsHud/Label"

func add_coins():
	coins_count+=1
	coins_hud.text = str(coins_count)
