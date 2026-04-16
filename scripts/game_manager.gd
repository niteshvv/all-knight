extends Node

var coins_count = 0
var score = 0
@onready var coins_hud: Control = $"../CanvasLayer/Control/HBoxContainer/CoinsHud/Label"
@onready var score_hud: Control = $"../CanvasLayer/Control2/HBoxContainer/ScoreHud/Label"

func add_coins():
	coins_count+=1
	score+=200
	coins_hud.text = str(coins_count)
	score_hud.text = "Score: "+str(score)
	
func killed_enemy():
	score+=500
	score_hud.text = "Score: "+str(score)
	
func freed_knight():
	score+=500
	score_hud.text = "Score: "+str(score)

func freed_prince():
	score+=1000
	score_hud.text = "Score: "+str(score)

func killed_boss():
	score+=1000
	score_hud.text = "Score: "+str(score)
